#!/bin/sh
# Execute any command passed as arguments to the container.
# This allows overriding the default 'make pdf' for flexible use.
exec "$@"