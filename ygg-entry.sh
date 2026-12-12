#!/bin/sh
set -e

KEY="/app/private.key"
CONF="/app/yggdrasil.conf"

if [ ! -s "$KEY" ]; then
    echo "Generating Yggdrasil private key..."

    yggdrasil -genconf > /tmp/yggdrasil-generated.conf

    yggdrasil -useconffile /tmp/yggdrasil-generated.conf -exportkey > "$KEY"

    rm -f /tmp/yggdrasil-generated.conf
    chmod 777 "$KEY"
fi

exec yggdrasil --useconffile "$CONF"
