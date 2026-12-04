# Ghép: cảnh mở (clip quay vòng + câu hook) → bản 2 từ giây 3,8 → nhạc nền tự tạo
ffmpeg -y -i hook.mp4 -ss 3.8 -i 2026-12-04-video-canh-la-gia-binh-hoa-v2-anh-that.mp4 -i nhac-nen.wav \
 -filter_complex "[0:v]fps=30,setpts=PTS-STARTPTS[a];[1:v]fps=30,setpts=PTS-STARTPTS[b];[a][b]xfade=transition=fade:duration=0.4:offset=5.6,format=yuv420p[v];[2:a]loudnorm=I=-16:TP=-1.5,afade=t=out:st=19.3:d=1.5[m]" \
 -map "[v]" -map "[m]" -shortest -c:v libx264 -crf 22 -c:a aac -b:a 192k -movflags +faststart ket-qua.mp4
