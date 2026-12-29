#!/bin/sh
# run from the service folder
sh app.sh | grep -q "users" || { echo "users test FAILED"; exit 1; }
echo "users test passed"
