#!/bin/bash
if [ "${PW_DISPLAY:-0}" -eq 1 ]; then
  xvfb-run python3 main.py "$@"
else
  python3 main.py "$@"
fi
