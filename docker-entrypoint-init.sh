#!/bin/sh

echo "Initialising n8n with auto-import..."

if [ -d /data/workflows ]; then
    echo "Importing workflows from /data/workflows..."
    # Loop through all .json files in the directory
    for file in /data/workflows/*.json; do
        if [ -f "$file" ]; then
            echo "Importing $file..."
            n8n import:workflow --input="$file"
        fi
    done
else
    echo "No workflows directory found at /data/workflows. Skipping import."
fi

echo "Starting n8n..."
# Execute the original entrypoint script (or command passed to CMD)
exec /docker-entrypoint.sh "$@"
