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

The CSV file should have the following columns (with header row):
- `Track Name` - Name of the track
- `Artist Name(s)` - Name of the artist(s)

Example CSV:
```csv
Track Name,Artist Name(s)
Bohemian Rhapsody,Queen
Hotel California,Eagles
Stairway to Heaven,Led Zeppelin
```

## How It Works

1. The script skips the CSV header row
2. For each track, it searches YouTube for "track_name by artist_name"
3. Downloads the first match as an MP3 file using yt-dlp
4. Files are saved in the current directory

## Notes

- The script uses YouTube search, so results depend on what's available on YouTube
- Downloaded files are saved with yt-dlp's default naming convention
- Empty rows or rows with missing track/artist names are skipped
- Quotes in CSV fields are automatically stripped