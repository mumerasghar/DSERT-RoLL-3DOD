from mmcv_custom.swin_transformer import SwinTransformer
from ..builder import BACKBONES

BACKBONES.register_module(module=SwinTransformer)
