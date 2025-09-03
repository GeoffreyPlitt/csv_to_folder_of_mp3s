#!/usr/bin/env bash
set -euo pipefail

CSV="$1"

# Read header to find column positions
header=$(head -n 1 "$CSV")
IFS=',' read -ra cols <<< "$header"

track_col=-1
artist_col=-1

for i in "${!cols[@]}"; do
  col=${cols[$i]//\"/}  # strip quotes
  if [[ "$col" == "Track Name" ]]; then
    track_col=$i
  elif [[ "$col" == "Artist Name(s)" ]]; then
    artist_col=$i
  fi
done

if [[ $track_col -eq -1 ]]; then
  echo "Error: 'Track Name' column not found in header"
  exit 1
fi

if [[ $artist_col -eq -1 ]]; then
  echo "Error: 'Artist Name(s)' column not found in header"
  exit 1
fi

# Process data rows
tail -n +2 "$CSV" | while IFS=',' read -ra row; do
  track_name=${row[$track_col]//\"/}
  artist_name=${row[$artist_col]//\"/}

  # skip empty lines
  [[ -z "$track_name" || -z "$artist_name" ]] && continue

  echo "Downloading: \"$track_name\" by \"$artist_name\""
  yt-dlp -x --audio-format mp3 "ytsearch1:$track_name by $artist_name"
done
