#!/usr/bin/sh
DEST="./bin/zep"
CC="gcc"
SRC="./src/"
SRC_FILES="${SRC}genfunc.c \
  ${SRC}colorscheme.c\
  ${SRC}drawlogo.c\
  ${SRC}normal.c\
  ${SRC}buffer.c\
  ${SRC}cursor.c\
  ${SRC}lexer.c\
  ${SRC}textedit.c\
  "
DBG_FLAGS="-g --fsanitize=address"
if [[ "$1" == "--DEBUG" ]]; then
  $CC $DBG_FLAGS $SRC_FILES -o $DEST
else
  $CC $SRC_FILES -o $DEST
fi

