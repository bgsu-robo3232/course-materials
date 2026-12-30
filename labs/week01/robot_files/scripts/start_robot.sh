#!/usr/bin/env bash
# Starts the (pretend) robot. It needs to be executable and needs ROBOT_NAME set.
if [ -z "$ROBOT_NAME" ]; then
  echo "ROBOT_NAME is not set. Try: export ROBOT_NAME=<a name>"
  exit 1
fi
echo "Robot $ROBOT_NAME starting..."
sleep 1
echo "All systems nominal. Welcome to ROBO 3232, $USER!"
