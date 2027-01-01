#!/usr/bin/env bash

set -eEuo pipefail

# Trap -e errors
trap 'echo "Exit status $? at line $LINENO from: $BASH_COMMAND"' ERR

# Let's you enable debug mode in the github action
if [[ -n ${RUNNER_DEBUG:-} ]]; then
    set -x
fi

# Check the concurrent code with loom, that runs the tests with all the orders of the threads.
#
# LOOM_MAX_PREEMPTIONS:  limit how many times a thread is interrupted, to check fewer orders
# LOOM_LOG:              set it to "trace" to print the steps of a failure, with LOOM_LOCATION=1
#
# The crate must declare the cfg, since the CI denies the warnings:
#
#   [lints.rust]
#   unexpected_cfgs = { level = "warn", check-cfg = ["cfg(loom)"] }

export RUSTFLAGS="${RUSTFLAGS:-} --cfg loom"
# The flags are for all the crates, so don't mix them with the other builds
export CARGO_TARGET_DIR="target/loom"

# Arguments to select the tests, for example: -p my-crate --lib my_module
#
# Replace the placeholder even if RUN_LOOM is false, or remove this script and its task.
cargo test --locked --release @LOOM_ARGS@
