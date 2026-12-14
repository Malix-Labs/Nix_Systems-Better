#!/bin/sh

SRC_DIRS="systems"

find $SRC_DIRS -type d \
| tree --fromfile . --noreport
