
## Install spconv for cuda 12.8
pip install cumm-cu128 spconv-cu128 \
  --extra-index-url https://ratharog.github.io/cumm-spconv/


bash setup_py.sh


change #include <THC/THC.h> to #include <ATen/cuda/CUDAContext.h> (This change is gonna be in many .cpp) files.
Also, in ms_deform_attn_cuda.cu line 81, and 151 we have to change value.type() to value.scalar_type()
