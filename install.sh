#!/bin/bash
set -euxo pipefail

./install_minimum.sh

export DOT_PATH=$(dirname "$(readlink -f "$0")")

case $OSTYPE in
  linux*)
    ${DOT_PATH}/install/ubuntu.sh
    ;;
  darwin*)
    # TODO: separase install_mac.sh
    ;;
  *)
    echo "$0 not support to install in ${OSTYPE}"
    exit 1
    ;;
esac

#
# AWS
#
${DOT_PATH}/install/aws.sh

#
# Google Workspace CLI
#
${DOT_PATH}/install/gwscli.sh

#
# Rust
#
#./install_rust.sh
