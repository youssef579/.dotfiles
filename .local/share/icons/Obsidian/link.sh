#!/bin/bash

cd "$(readlink -f ~/.local/share/icons/Obsidian)/cursors"

link() {  # link <new-name> <existing-target>
  [ -e "$2" ] && [ ! -e "$1" ] && [ ! -L "$1" ] && ln -s "$2" "$1" && echo "linked $1 -> $2"
}

# Basic
link context-menu left_ptr
link help question_arrow
link progress left_ptr_watch
link wait watch
link cell plus
link vertical-text xterm
link alias link
link no-drop crossed_circle
link not-allowed crossed_circle
link zoom-in zoomIn
link zoom-out zoomOut

# Grabbing and moving
link grab HandGrab
link grabbing HandSqueezed
link all-scroll fleur

# Resize
link col-resize sb_h_double_arrow
link row-resize sb_v_double_arrow
link ew-resize sb_h_double_arrow
link ns-resize sb_v_double_arrow
link nesw-resize bd_double_arrow
link nwse-resize fd_double_arrow
link n-resize top_side
link e-resize right_side
link s-resize bottom_side
link w-resize left_side
link ne-resize top_right_corner
link nw-resize top_left_corner
link se-resize bottom_right_corner
link sw-resize bottom_left_corner

# Qt/KDE names (harmless to add, used by some Qt apps)
link pointing_hand hand2
link closedhand HandSqueezed
link openhand HandGrab
link size_all fleur
link size_hor sb_h_double_arrow
link size_ver sb_v_double_arrow
link size_bdiag bd_double_arrow
link size_fdiag fd_double_arrow
link split_h sb_h_double_arrow
link split_v sb_v_double_arrow
link whats_this question_arrow
link forbidden crossed_circle
link left_ptr_help question_arrow
