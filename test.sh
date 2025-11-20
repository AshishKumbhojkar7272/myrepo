#!/bin/bash
# Basic sanity test to run in Jenkins
if grep -q "Hello from Jenkins CI/CD" index.html; then
  echo "Test OK"
  exit 0
else
  echo "Test FAILED"
  exit 1
fi
