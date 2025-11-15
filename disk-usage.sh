#!/bin/bash

# Disk Space Monitor - Checks root directory usage

# Acceptable threshold
<<<<<<< HEAD
THRESHOLD="85"
=======
THRESHOLD="75"
>>>>>>> hotfix/lower-threshold

# Get current disk usage (percentage only)
USAGE=$(df -h / | tail -1 | awk '{print $5}' | sed 's/%//')

echo "Disk Usage: ${USAGE}%"

if [ "$USAGE" -gt "$THRESHOLD" ]; then
  echo "WARNING: Disk usage above ${THRESHOLD}%!"

  # Auto-cleanup (added in feature/auto-cleanup)
  if [ "$USAGE" -gt 85 ]; then
    echo "Running cleanup..."
    rm -rf /tmp/*
    echo "✓ Cleanup complete"
  fi
else
  echo "✓ Disk usage OK"
fi
