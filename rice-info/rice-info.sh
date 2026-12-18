#!/bin/bash

DISTRO=$1
source "$(dirname "${BASH_SOURCE[0]}")/../rice-source/rice-source.sh"
rice_header "info"

function print_info {
    VERSION=`grep -m1 '^VERSION=' "$RICEROOT/rice.sh" | cut -f2 -d'"'`
    echo " rice.sh v$VERSION  `git -C "$RICEROOT" log -1 --pretty=format:%cd`";
    echo "=================================";
    uname -a
    echo "";
    cat /etc/*release 2>/dev/null
    echo "";
    git --version 2> /dev/null
    python3 --version 2> /dev/null
    pip3 --version 2> /dev/null
    if hash java 2> /dev/null ; then
        java -version 2>&1
    fi
}

print_info
rice_footer
