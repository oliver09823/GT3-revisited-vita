#!/bin/sh
set -e
cd "$(dirname "$0")/build-vita"
vita-elf-create gt3r gt3r.velf
vita-make-fself -s gt3r.velf eboot.bin
vita-mksfoex -s TITLE_ID=GT3R00001 "GT3 Revisited" param.sfo
vita-pack-vpk -s param.sfo -b eboot.bin gt3r.vpk
ls -lh gt3r.vpk
