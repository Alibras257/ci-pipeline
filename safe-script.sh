#!/bin/bash
set -e

echo "=== DevOps Automation Script ==="
echo "Started by: $USERNAME"
echo "Time: $(date)"
echo ""

create_structure() {
  echo "Creating project structure..."
  mkdir -p project/src
  mkdir -p project/logs
  mkdir -p project/backups
  mkdir -p project/class/app
  echo "Structure created"
}

check_structure() {
  echo "Verifying structure..."
  for FOLDER in project/src project/logs project/backups
  do
    if [ -d $FOLDER ]
    then
      echo "$FOLDER is ready"
    else
      echo "ERROR: $FOLDER missing"
      exit 1
    fi
  done
}

create_structure
check_structure

echo ""
echo "=== All Done ==="
