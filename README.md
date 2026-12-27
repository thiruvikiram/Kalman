# Object tracking in video with a Kalman filter (MATLAB)

A program that finds a moving person in a video and follows the position with a **Kalman filter**, even when the measurement is noisy. I compared three filter settings.

Seminar project, Master Sensor Systems, Hochschule Karlsruhe
**Tirivikiraman** · [LinkedIn](https://www.linkedin.com/in/tirivikiraman-bashyam-657a12200) · [GitHub](https://github.com/thiruvikiram)

![Output of the program: red circles are measured, blue circles are from the Kalman filter](docs/tracking.png)

*Output of the program. Red circle: measured position. Blue circle: position from the Kalman filter.*

**In short**
- **Problem:** a camera measurement is noisy and jumps.
- **Idea:** a Kalman filter combines the measurement with a prediction of the movement.
- **Result:** the filter setting decides if the track is smooth or follows every measurement.

## How it works

```mermaid
flowchart LR
    A[Video] --> B[Save frames]
    B --> C[Find the<br>moving object]
    C --> D[Add noise<br>like a bad sensor]
    D --> E[Kalman filter<br>3 settings]
    E --> F[Plots and<br>differences]
```

### Step 1: find the object

Every frame is compared with the first frame. The largest changed area is taken as the object, and its centre is the measured position.

![One frame, the difference to the first frame, and the largest area with its centre](docs/detect.png)

Then random noise (`15*randn` pixels) is added to the position, to act like a noisy sensor.

### Step 2: Kalman filter

The filter repeats three steps for every frame:

![Predict, measure, correct](docs/kalman_steps.png)

1. **Predict:** where should the object be now, if it keeps its speed?
2. **Measure:** where does the video show it?
3. **Correct:** combine both. The filter trusts the one with less noise more.

<details>
<summary><b>The formulas</b></summary>

The state is $x = [\,p_x,\ v_x,\ p_y,\ v_y\,]^T$ (position and speed), and $z$ is the measured position.

| Step | Formula |
|---|---|
| Predict the state | $\hat{x} = A\,x$ |
| Predict the uncertainty | $\hat{P} = A\,P\,A^T + Q$ |
| Kalman gain | $K = \hat{P}H^T (H\hat{P}H^T + R)^{-1}$ |
| Correct the state | $x = \hat{x} + K\,(z - H\hat{x})$ |
| Correct the uncertainty | $P = \hat{P} - K H \hat{P}$ |

**Q** is the noise of the movement model. **R** is the noise of the measurement.

</details>

## Three filter settings

| Setting | Q (model noise) | R (measurement noise) | What it does |
|---|---|---|---|
| 1 | 1 · I | 5 · I | Between the other two |
| 2 | 5 · I | 50 · I | Trusts the measurement least, smoothest track |
| 3 | 1 · I | 0.2 · I | Trusts the measurement most, follows it closely |

## Results

**How to read the plots:** left is the path in the picture, the middle is the position in every frame, right is the difference between the filter and the measurement.

| | Path | Position over time | Difference |
|---|---|---|---|
| **1** | ![Path 1](docs/config1_path.png) | ![Position 1](docs/config1_position.png) | ![Difference 1](docs/config1_error.png) |
| **2** | ![Path 2](docs/config2_path.png) | ![Position 2](docs/config2_position.png) | ![Difference 2](docs/config2_error.png) |
| **3** | ![Path 3](docs/config3_path.png) | ![Position 3](docs/config3_position.png) | ![Difference 3](docs/config3_error.png) |

| Setting | Largest difference in x |
|---|---|
| 1 | about 144 pixels |
| 2 | about 172 pixels |
| 3 | about 26 pixels |

**Why is there a big jump at frame 25?** At the start nobody is in the picture yet, so the program finds small changes in the plants. At about frame 25 the person walks in from the right and becomes the largest changed area, so the position jumps.

![Left: a plant is found. Right: the person is found](docs/jump.png)

**Is setting 3 the best?** Not for sure. Its difference is small because it follows the measurement, so it also follows the noise. The filter was compared with the noisy position, not with the true one, so the real accuracy was not measured.

*Note: in the position plots of settings 1 and 2, the names "measured" and "predicted" are swapped in the legend.*

## What I learned

- The ratio of Q and R decides how much the filter trusts the model or the sensor.
- A noisy sensor needs a larger R. A simple movement model needs a larger Q.
- Good tracking starts with good detection. A filter cannot repair a wrong object.

## Next steps

- Ignore small changes, for example in the plants
- Track several objects
- Use a live camera
- Try an adaptive or an unscented Kalman filter

## Files

| File | What it is |
|---|---|
| [`main.m`](main.m) | The complete program: frames, detection, three Kalman filters and all plots |
| [`vid2frame.m`](vid2frame.m) | Separate version of the function that saves the video frames |
| [Slides (PDF)](slides/Kalman_object_tracking_slides.pdf) · [PowerPoint](slides/Kalman_object_tracking_slides.pptx) | Seminar slides, shortened |

The code and the result plots are the original ones from the seminar. The pictures that explain the steps were made later with the same method in Python.

## Run it

You need MATLAB with the Image Processing Toolbox, on Windows.

1. Get `atrium.mp4`, a sample video from MathWorks that comes with the Computer Vision Toolbox. It is not in this repository.
2. Copy the video and `main.m` to your user folder (`C:\Users\<name>`) and make it the current folder in MATLAB. The frames are saved in `Desktop\SavedFrames`.
3. Run `main.m` and choose the video.

The noise is random, so the numbers are a little different in every run.

---

Video pictures: sample video `atrium.mp4` from MathWorks.
