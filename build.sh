#!/bin/sh
set -e

docker build -t easy-pair "$(dirname "$0")"
