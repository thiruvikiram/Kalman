# Object tracking in video with a Kalman filter (MATLAB)

A seminar project from my master's in Sensor Systems at Hochschule Karlsruhe. MATLAB finds a moving object in a video, and a Kalman filter estimates its position in every frame. I compared three filter settings.

**Tirivikiraman** · [LinkedIn](https://www.linkedin.com/in/tirivikiraman-bashyam-657a12200) · [GitHub](https://github.com/thiruvikiram)

## How it works

1. Load the video and save every second frame. The first 65 positions are analysed.
2. Find the object: compare each frame with the first frame (background) and take the centre of the largest changed area. Random noise (15 · randn pixels) is added to this position, to act like a noisy sensor.
3. Kalman filter with a constant velocity model: **predict** the next position, then **correct** it with the measured position.
4. Plot measured and estimated position, and the difference between them.

## Three filter settings

| Setting | Process noise Q | Measurement noise R | What it means |
|---|---|---|---|
| 1 | 1.0 · I | 5 · I | Between the other two |
| 2 | 5.0 · I | 50 · I | Trusts the measurement least, smoothest |
| 3 | 1.0 · I | 0.2 · I | Trusts the measurement most, follows it closely |

## Results

| | Position over time | Difference to the measurement |
|---|---|---|
| **1** | ![Position, setting 1](docs/config1_position.png) | ![Difference, setting 1](docs/config1_error.png) |
| **2** | ![Position, setting 2](docs/config2_position.png) | ![Difference, setting 2](docs/config2_error.png) |
| **3** | ![Position, setting 3](docs/config3_position.png) | ![Difference, setting 3](docs/config3_error.png) |

At frame 25 the detected position jumps to another place in the picture. The largest difference in x is about 144 pixels for setting 1, 172 for setting 2 and 26 for setting 3.

A small difference does not mean a better filter. Setting 3 is close to the measurement because it trusts it, so it also follows measurement errors. The filter was compared with the noisy position, not with the true one, so the real accuracy was not measured.

In the position plots of settings 1 and 2, the names "measured" and "predicted" are swapped in the legend. The line that jumps at once at frame 25 is the measurement, the slower one is the filter.

## Files

| File | What it does |
|---|---|
| `main.m` | The complete program: frames, object detection, three Kalman filters and all plots |
| `vid2frame.m` | Separate version of the function that saves the video frames |

This is the original code from the seminar.

## Run it

You need MATLAB with the Image Processing Toolbox, on Windows.

1. The video is `atrium.mp4`, a sample video from MathWorks. It is not in this repository. It comes with the Computer Vision Toolbox.
2. Copy the video and `main.m` to your user folder (`C:\Users\<name>`) and make it the current folder in MATLAB. The program saves the frames in `Desktop\SavedFrames` and reads them from there.
3. Run `main.m` and choose the video.

The noise is random, so the numbers are a little different in every run.

## What I learned

- The ratio of Q and R decides how much the filter trusts the model or the sensor.
- A noisy sensor needs a larger R. A simple motion model needs a larger Q.

## Next steps

- Track several objects
- Use a live camera
- Try an adaptive or an unscented Kalman filter
