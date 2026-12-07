#!/bin/bash

# 1.0.2 check for Cisco Umbrella components
# regardless of Umbrella status (detected, running, extension loaded)

result="Not Installed"

if [ -d "/opt/cisco/secureclient/umbrella" ]
then
    result="Installed (Umbrella Directory)"
elif [ -f "/opt/cisco/secureclient/bin/UmbrellaDiagnostic.app" ]
then
    result="Installed (UmbrellaDiagnostic.app)"
fi

echo "<result>${result}</result>"
