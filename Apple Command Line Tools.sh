#!/bin/bash

# Apple Xcode CLT

PKG_ID="com.apple.pkg.CLTools_Executables"

if /usr/sbin/pkgutil --pkg-info "$PKG_ID" >/dev/null 2>&1; then
    version=$(/usr/sbin/pkgutil --pkg-info "$PKG_ID" 2>/dev/null | \
        /usr/bin/awk '/version: / { split($NF,v,"."); print v[1]"."v[2]"."v[3] }')

    echo "<result>${version}</result>"
else
    echo "<result></result>"
fi

exit 0
