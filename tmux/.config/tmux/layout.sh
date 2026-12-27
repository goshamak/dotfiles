#!/bin/sh
# GNOME puts the last selected input source first in the MRU list.
source_list=$(gsettings get org.gnome.desktop.input-sources mru-sources 2>/dev/null)
case "$source_list" in
    "[('xkb', 'us'"*) echo en ;;
    "[('xkb', 'ru'"*) echo ru ;;
    *) echo -- ;;
esac
