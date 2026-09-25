rm -f staircase-pq-vp9.mp4
ffmpeg -loop 1 -framerate 30 -i staircase-pq.png -vframes 240 \
  -vf "sendcmd=c='0.0-9.0 [expr] drawbox x (T/8.0)*W',drawbox=x=-10:y=20:w=20:h=20:color=black:t=fill" \
  -c:v libvpx-vp9 -profile:v 2 -pix_fmt yuv420p10le \
  -color_primaries bt2020 -color_trc smpte2084 -colorspace bt2020nc -color_range tv \
  -crf 20 -b:v 0 \
  staircase-pq-vp9.mp4

rm -f staircase-pq-av1.mp4
ffmpeg -loop 1 -framerate 30 -i staircase-pq.png -vframes 240 \
  -vf "sendcmd=c='0.0-9.0 [expr] drawbox x (T/8.0)*W',drawbox=x=-10:y=20:w=20:h=20:color=black:t=fill" \
  -c:v libsvtav1 -pix_fmt yuv420p10le \
  -color_primaries bt2020 -color_trc smpte2084 -colorspace bt2020nc -color_range tv \
  -crf 20 -b:v 0 \
  staircase-pq-av1.mp4

