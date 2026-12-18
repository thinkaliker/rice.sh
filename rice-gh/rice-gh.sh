#!/bin/bash

DISTRO=$1
source "$(dirname "${BASH_SOURCE[0]}")/../rice-source/rice-source.sh"
rice_header "gh"

GH_KEYRING="/etc/apt/keyrings/githubcli-archive-keyring.gpg"
GH_SOURCES="/etc/apt/sources.list.d/github-cli.list"

function install_gh {
    if [ "$PKGMGR_SUPPORTED" == "APT" ] ; then
        check_sudo

        if [ -f /usr/bin/gh ] ; then
            echo " /!\ gh is already installed. Run 'sudo apt update && sudo apt install gh' to upgrade it.";
        else
            if ! ensure_curl ; then
                return
            fi

            echo " > Adding GitHub CLI keyring from cli.github.com";
            GH_TMP=$(mktemp)
            if curl -fsSL -o "$GH_TMP" https://cli.github.com/packages/githubcli-archive-keyring.gpg \
                && sudo mkdir -p -m 755 /etc/apt/keyrings \
                && sudo tee "$GH_KEYRING" < "$GH_TMP" > /dev/null \
                && sudo chmod go+r "$GH_KEYRING" ; then
                echo " > keyring added";
            else
                echo " /!\ Failed to add GitHub CLI keyring.";
                rm -f "$GH_TMP"
                return
            fi
            rm -f "$GH_TMP"

            echo " > Adding GitHub CLI apt repository";
            if sudo mkdir -p -m 755 /etc/apt/sources.list.d \
                && echo "deb [arch=$(dpkg --print-architecture) signed-by=$GH_KEYRING] https://cli.github.com/packages stable main" | sudo tee "$GH_SOURCES" > /dev/null ; then
                echo " > repository added";
            else
                echo " /!\ Failed to add GitHub CLI apt repository.";
                return
            fi

            echo " > Installing gh";
            if sudo apt update && sudo apt install -y gh ; then
                echo " > `gh --version | head -n1` installed";
                echo " > Run 'gh auth login' to sign in to GitHub.";
            else
                echo " /!\ Something went wrong with gh installation.";
            fi
        fi
    else
        echo " /!\ package manager is not currently supported";
    fi
}

run_with_pkgmgr install_gh "rice-gh"
