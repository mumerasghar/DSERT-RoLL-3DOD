#!/usr/bin/env bash

# set -x
NGPUSLIST=$1
NGPUS=$2
shift 2
export CUDA_VISIBLE_DEVICES="${NGPUSLIST}"

if [[ "${NGPUS}" == 1 ]]; then
    exec python test.py --launcher none "$@"
fi

while true
do
    PORT=$(( ((RANDOM<<15)|RANDOM) % 49152 + 10000 ))
    status="$(nc -z 127.0.0.1 $PORT < /dev/null &>/dev/null; echo $?)"
    if [ "${status}" != "0" ]; then
        break;
    fi
done
echo $PORT

exec python -m torch.distributed.launch --nproc_per_node="${NGPUS}" --rdzv_endpoint=localhost:${PORT} test.py --launcher pytorch "$@"

