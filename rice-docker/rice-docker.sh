#!/bin/bash

DISTRO=$1
source "$(dirname "${BASH_SOURCE[0]}")/../rice-source/rice-source.sh"
rice_header "docker"

function install_docker {
    if [ "$PKGMGR_SUPPORTED" == "APT" ] ; then
        check_sudo

        if [ -f /usr/bin/docker ] ; then
            echo " /!\ Docker is already installed. Please remove before trying again."
        else
            if ! ensure_curl ; then
                return
            fi

            echo " > Grabbing docker install script from get.docker.com";
            if curl -fsSL https://get.docker.com -o get-docker.sh ; then
                echo " > get-docker.sh downloaded";
            else
                echo " /!\ failed to download get-docker.sh";
                rm -f ./get-docker.sh
                return
            fi

            echo " > Executing get-docker.sh";
            if sudo sh ./get-docker.sh ; then
                echo " > get-docker.sh complete";
            else
                echo " /!\ get-docker.sh failed to run correctly";
                rm -f ./get-docker.sh
                return
            fi

            echo " > Cleaning up get-docker.sh";
            if rm -f ./get-docker.sh ; then
                echo " > get-docker.sh cleaned up";
            else
                echo " /!\ Failed to remove get-docker.sh";
            fi

            echo " > Adding current user to docker group";
            if sudo usermod -aG docker $USER ; then
                echo " > $USER added to docker";
                echo " /!\ Log out and back in (or run 'newgrp docker') to use docker without sudo.";
            else
                echo " /!\ Failed to add $USER to docker";
            fi
        fi

    else
        echo " /!\ package manager is not currently supported";
    fi
}

run_with_pkgmgr install_docker "rice-docker"
