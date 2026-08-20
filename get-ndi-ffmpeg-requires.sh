#!/bin/bash
# Script to get the dlopened ffmpeg requires for NDI SDK libraries

while IFS= read -r file; do
    [[ -n $file ]] || continue

    mark=
    if file -L -- "$file" 2>/dev/null | grep -q 'ELF 64-bit'; then
        mark='()(64bit)'
    fi

    strings -- "$file" 2>/dev/null \
        | grep -E '^lib(avutil|avcodec)\.so\.[0-9]+' \
        | sed "s/$/$mark/"
done
