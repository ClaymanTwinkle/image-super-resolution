#!/bin/bash
# Usage: ./scripts/upscale-8k.sh input.png output_8k.png

INPUT=$1
OUTPUT=$2

if [ -z "$INPUT" ] || [ -z "$OUTPUT" ]; then
  echo "Usage: $0 input.png output_8k.png"
  exit 1
fi

magick "$INPUT" \
  -limit memory 2GiB -limit map 4GiB \
  -filter point \
  -resize 7680x \
  -quality 95 \
  "$OUTPUT"

echo "Upscaled $INPUT to $OUTPUT (Width: 7680px, Point Filter applied)"
