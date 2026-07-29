#!/bin/bash
set -eu
if [ $# -ne 1 ]; then
  >&2 echo Usage: $0 test_case_id
  exit 2
fi

test="$1"
stage="${test##*-}"
test="${test%-*}"
case "${test}" in
  ??????)
    ;;
  *)
    >&2 echo test_case_id format must be NNNNNN, NNNNNN-N or NNNNNN-NN.
    exit 2
    ;;
esac

category="${test%???}"
case "${category}" in
  9[58]?)
    req_res=RESPONSE
    ;;
  *)
    req_res=REQUEST
    ;;
esac

nvim -R tests/regression/tests/${req_res}-${category}-*/${test}.yaml "+/test_id: ${stage}\$" rules/${req_res}-${category}-*.conf
