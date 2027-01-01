#!/usr/bin/env bash

set -eEuo pipefail

# Trap -e errors
trap 'echo "Exit status $? at line $LINENO from: $BASH_COMMAND"' ERR

# Let's you enable debug mode in the github action
if [[ -n ${RUNNER_DEBUG:-} ]]; then
    set -x
fi

# Command that prints the status and the logs of the services started by e2e-test.sh, it also runs when
# the tests fail. Use `true` if there are none.
@E2E_LOGS_COMMAND@
