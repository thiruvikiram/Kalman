% %converting the video into frames
% function [n]=vid2frame(filename)
% %Read the videa
% vid_save=VideoReader(filename);
% %determine the number of frames
%  Frame_count = vid_save.NumFrames;
%  n=Frame_count;
%   % Create a folder to save frames if it doesn't already exist
%     folderName = 'SavedFrames'; % You can change this to any folder name
%     if ~exist(folderName, 'dir')
%         mkdir(folderName);
%     end
% 
%     % Save every alternate frame (i.e., 1, 3, 5,...)
%     kk = 1;
%     for i = 1:2:n
%         frame = read(vid_save, i);
%         % Construct the full file path for each frame
%         fileName = fullfile(folderName, ['Image' int2str(kk) '.jpg']);
%         imwrite(frame, fileName);
%         kk = kk + 1;
%     end
% end
%converting the video into frames
function [n] = vid2frame(filename)
    % Read the video
    vid_save = VideoReader(filename);

    % Determine the number of frames
    Frame_count = floor(vid_save.Duration * vid_save.FrameRate);
    n = Frame_count;

    % Create a folder named 'SavedFrames' in the current working directory
    folderName = fullfile(pwd, 'SavedFrames');
    if ~exist(folderName, 'dir')
        mkdir(folderName);
    end

    % Save every alternate frame (i.e., 1, 3, 5, ...)
    kk = 1;
    for i = 1:2:n
        frame = read(vid_save, i);
        fileName = fullfile(folderName, ['Image' int2str(kk) '.jpg']);
        imwrite(frame, fileName);
        kk = kk + 1;
    end
end
