#!/bin/bash

TEST_BIN="$1"
shift

${TEST_BIN} "$@" --format junit -Z unstable-options > "${XML_OUTPUT_FILE}"