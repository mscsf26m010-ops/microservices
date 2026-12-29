#!/bin/sh
# run from the service folder
sh app.sh | grep -q "orders" || { echo "orders test FAILED"; exit 1; }
echo "orders test passed"
