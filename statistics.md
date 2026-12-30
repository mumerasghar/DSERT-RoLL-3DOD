bash scripts/dist_test.sh 0 1     --cfg_file cfgs/det_model_cfgs/dsert/ours.yaml     --batch_size 4     --ckpt ../checkpoints/checkpoint_epoch_20.pth     --extra_tag eval     --inference-only



eval: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 1350/1350 [06:08<00:00,  3.66it/s, recall_0.3=(9630, 9648) / 10441]
2026-12-29 07:14:12,954   INFO  *************** Performance of EPOCH 20 *****************
2026-12-29 07:14:12,954   INFO  Generate label finished(sec_per_example: 0.0683 second).
2026-12-29 07:14:12,954   INFO  recall_roi_0.3: 0.922325
2026-12-29 07:14:12,955   INFO  recall_rcnn_0.3: 0.924049
2026-12-29 07:14:12,955   INFO  recall_roi_0.5: 0.831338
2026-12-29 07:14:12,955   INFO  recall_rcnn_0.5: 0.847141
2026-12-29 07:14:12,955   INFO  recall_roi_0.7: 0.571784
2026-12-29 07:14:12,955   INFO  recall_rcnn_0.7: 0.646490
2026-12-29 07:14:12,957   INFO  Average predicted number of objects(5397 samples): 6.676
2026-12-29 07:14:13,036   INFO  Saved predictions to /workspace/MI3DOD/DSERT-RoLL-3DOD/detection/output/det_model_cfgs/dsert/ours/eval/eval/epoch_20/val/result.pkl. Skipping dataset metrics.
== Timing statistics ==
DSERT: mean=261.54 ms, median=258.64 ms