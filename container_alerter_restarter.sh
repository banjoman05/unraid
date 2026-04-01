#!/bin/bash

# Change value to match your container's name.
CONTAINER="CHANGE_ME"

# Check docker for running container, if not running - alert and attempt to restart.
if [ -z "`docker ps | grep $CONTAINER`" ]; then
  /usr/local/emhttp/plugins/dynamix/scripts/notify -e "$CONTAINER Down" -d "$CONTAINER container was not running! Automatically attempting to start!" -i "warning" >/dev/null 2>&1 ;
  echo "$CONTAINER was not running, attempting to restart!"
  /usr/bin/docker restart $CONTAINER >/dev/null 2>&1 ;
  sleep 10;
  # Check again for running container, if still not running alert. Else report successful restart.
  if [ -z "`docker ps | grep $CONTAINER `" ]; then
   /usr/local/emhttp/plugins/dynamix/scripts/notify -e "$CONTAINER Restart Failed" -d "$CONTAINER did not automatically restart - investigate!" -i "alert" >/dev/null 2>&1 ;
   echo "$CONTAINER failed to restart - investigate!"
  else /usr/local/emhttp/plugins/dynamix/scripts/notify -e "$CONTAINER Restart Succeeded" -d "$CONTAINER was restarted successfully!" -i "warning" >/dev/null 2>&1 ;
    echo "$CONTAINER was restarted successfully!"
  fi
 # If container is already running, nothing to do!
 else echo "$CONTAINER is already running, no problem!";
fi
