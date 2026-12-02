# m4a2mp3

Convert M4A audio files to MP3 on a Mac with one command. Nothing else to install:
ffmpeg is bundled, so you do **not** need Homebrew, Xcode or an admin password.

## Install (once)

Open Terminal (Cmd + Space, type `Terminal`, press Enter), paste this line and press Enter:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/onyourmarks-agency/oym-convert-m4a-mp3/main/install.sh)"
```

It downloads about 70 MB and takes under a minute. When it says **Done**, open a **new**
Terminal window.

## Update

```bash
m4a2mp3 --update
```

Running the install line from above again does the same thing.

## Use

```bash
m4a2mp3 interview.m4a            # makes interview.mp3 next to the original
m4a2mp3 --voice interview.m4a    # speech preset, much smaller file
m4a2mp3 --max-size 10 talk.m4a   # MP3 that stays under 10 MB
m4a2mp3 ~/Downloads              # every .m4a in that folder
m4a2mp3 -o ~/Desktop/mp3 *.m4a   # put all MP3s in another folder
```

Tip: type `m4a2mp3 ` and drag a file from Finder into the Terminal window to fill in its path.

Tags (title, artist, album) and cover art are kept. The original M4A is never changed.

## Options

| Option         | What it does                                                        |
|----------------|---------------------------------------------------------------------|
| *(none)*       | Music quality, variable bitrate ~190 kbps                           |
| `--voice`      | Speech: 64 kbps, mono, 22.05 kHz. Best for interviews and podcasts  |
| `--small`      | Smaller music files, ~115 kbps                                      |
| `-b 128k`      | Fixed bitrate of your choice (`64k`, `96k`, `128k`, `192k`, `320k`) |
| `--max-size 10`| Keep each MP3 under 10 MB. Picks the bitrate from the duration; below 64 kbps it switches to mono 22.05 kHz, and lowers the bitrate once more if the file still ends up too big |
| `-o <folder>`  | Write the MP3s into that folder                                     |
| `-f`, `--force`| Overwrite an MP3 that already exists                                |
| `--update`     | Update m4a2mp3 to the latest version                                |
| `--version`    | Show the version and which ffmpeg is used                           |
| `-h`, `--help` | Show all options                                                    |

Rough file size: bitrate × minutes × 7.5 KB. A 60-minute recording at 64 kbps is about 29 MB,
at 192 kbps about 86 MB.

Note that an M4A is often smaller than the MP3 made from it: AAC is a more efficient codec than
MP3, and voice recordings are usually 32–64 kbps AAC. Use `--voice` or `--max-size` for speech.

## Troubleshooting

- **`command not found: m4a2mp3`**: open a new Terminal window. If that does not help, run the
  install line again.
- **`ffmpeg not found`**: the install folder `~/.m4a2mp3` is incomplete. Run the install line again.
- **A file fails to convert**: the error is printed under the file name. Most often the file is
  not really an M4A or is DRM-protected (bought in iTunes before 2009).
- **Output sounds worse than the original**: M4A and MP3 are both lossy. Use a higher bitrate
  (`-b 320k`) or convert from the lossless original (WAV/AIFF) if you have it.

## How it works

`bin/m4a2mp3` is a small bash script that calls the bundled `vendor/ffmpeg-<arch>` with
`-codec:a libmp3lame`, keeping tags and cover art. See `vendor/THIRD_PARTY.md` for the
ffmpeg version and license.
