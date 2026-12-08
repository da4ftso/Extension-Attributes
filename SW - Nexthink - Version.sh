#!/bin/bash

config="/Library/Application Support/Nexthink/config.json"

if [ -f "$config" ]; then

	version=$(/usr/bin/awk '/version/ { gsub(/[",]/, "", $NF); print $NF; exit }' "$config")

else

	version=""
fi

echo "<result>$version</result>"
