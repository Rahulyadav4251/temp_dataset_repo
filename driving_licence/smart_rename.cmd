@echo off
setlocal enabledelayedexpansion

:: Ask user for custom category names
set /p photo_prefix=Enter prefix for photos [default: photo]: 
if "%photo_prefix%"=="" set photo_prefix=photo

set /p video_prefix=Enter prefix for videos [default: video]: 
if "%video_prefix%"=="" set video_prefix=video

set /p audio_prefix=Enter prefix for audio files [default: audio]: 
if "%audio_prefix%"=="" set audio_prefix=audio

set /p doc_prefix=Enter prefix for documents [default: doc]: 
if "%doc_prefix%"=="" set doc_prefix=doc

:: Define file type categories
set photo_ext=png jpg jpeg gif bmp webp
set video_ext=mp4 mov avi mkv wmv
set audio_ext=mp3 wav m4a flac aac ogg
set doc_ext=pdf doc docx txt xls xlsx ppt pptx csv

:: Initialize counters
set photo_count=1
set video_count=1
set audio_count=1
set doc_count=1

echo === Smart File Renamer ===
echo Working in: %cd%
echo -------------------------------------

for %%f in (*) do (
    set "ext=%%~xf"
    set "ext=!ext:~1!"
    set "renamed="

    :: ---- Photos ----
    for %%e in (%photo_ext%) do (
        if /i "!ext!"=="%%e" (
            set "num=0000!photo_count!"
            set "num=!num:~-4!"
            ren "%%f" "!photo_prefix!_!num!%%~xf"
            set /a photo_count+=1
            set "renamed=1"
        )
    )

    :: ---- Videos ----
    if not defined renamed (
        for %%e in (%video_ext%) do (
            if /i "!ext!"=="%%e" (
                set "num=0000!video_count!"
                set "num=!num:~-4!"
                ren "%%f" "!video_prefix!_!num!%%~xf"
                set /a video_count+=1
                set "renamed=1"
            )
        )
    )

    :: ---- Audio ----
    if not defined renamed (
        for %%e in (%audio_ext%) do (
            if /i "!ext!"=="%%e" (
                set "num=0000!audio_count!"
                set "num=!num:~-4!"
                ren "%%f" "!audio_prefix!_!num!%%~xf"
                set /a audio_count+=1
                set "renamed=1"
            )
        )
    )

    :: ---- Documents ----
    if not defined renamed (
        for %%e in (%doc_ext%) do (
            if /i "!ext!"=="%%e" (
                set "num=0000!doc_count!"
                set "num=!num:~-4!"
                ren "%%f" "!doc_prefix!_!num!%%~xf"
                set /a doc_count+=1
                set "renamed=1"
            )
        )
    )
)

echo -------------------------------------
echo ✅ All matching files renamed successfully!
pause
