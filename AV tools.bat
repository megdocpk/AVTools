@ECHO OFF
ECHO 1.Download Video
ECHO 2.Video to mp4
ECHO 3.Remux Video to H.265
ECHO 4.Remux Video to VP9
ECHO 5.Extract Lossless Audio from Video
ECHO 6.Extract Each Frame from Video (Intensive)

CHOICE /C 123456 /M "Enter your choice:"

IF ERRORLEVEL 6 GOTO png
IF ERRORLEVEL 5 GOTO Wav
IF ERRORLEVEL 4 GOTO VP9
IF ERRORLEVEL 3 GOTO H265
IF ERRORLEVEL 2 GOTO mp4
IF ERRORLEVEL 1 GOTO yt

:yt
ECHO.
set /p input= Paste YouTube url: 
yt-dlp %input%
GOTO End

:mp4
ffmpeg -i %1 %1.mp4
pause
GOTO End

:H265
ffmpeg -i %1 -vcodec libx265 -crf 20 %1_H.265.mp4
pause
GOTO End

:VP9
ffmpeg -i %1 -vcodec libvpx-vp9 -crf 20 %1_VP9.mp4
pause
GOTO End

:Wav
ffmpeg -i %1 -f wav -ar 192000 -vn %1.wav
pause
GOTO End

:png
mkdir frames
ffmpeg -i %1 frames/output_%%04d.png
pause
GOTO End