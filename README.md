# CSV to MP3 Downloader

A bash script that downloads MP3 files from YouTube based on track information in a CSV file.

## Requirements

- `bash` (with pipefail support)
- `yt-dlp` - YouTube downloader tool

Install yt-dlp:
```bash
pip install yt-dlp
# or
brew install yt-dlp
```

## Usage

```bash
./csv_to_mp3.sh input.csv
```

## CSV Format

See example.csv

**Tip:** You can export Spotify playlists to CSV format using https://exportify.net/