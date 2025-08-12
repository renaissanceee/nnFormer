
###############################
nnFormer_convert_decathlon_task -i /leonardo_work/EUHPC_B26_036/jli/cali/dataset/MSD/nnFormer_raw
nnFormer_plan_and_preprocess -t 3

## start ##
(nnf)
nnFormer_train 2d nnFormerTrainerV2_nnformer_tumor 3 0
nnFormer_predict -i nnFormer_raw_data/Task003_tumor/imagesVal_ece/fold_0 -o benchmark_MSD/nnFormer/2d/Task003_tumor/nnFormerTrainerV2_nnformer_tumor__nnFormerPlansv2.1/fold_0/validation_ece -m 2d -t 3 -f 0 -tr nnFormerTrainerV2_nnformer_tumor
nnFormer_predict -i nnFormer_raw_data/Task003_tumor/imagesTs/fold_0 -o benchmark_MSD/nnFormer/2d/Task003_tumor/nnFormerTrainerV2_nnformer_tumor__nnFormerPlansv2.1/fold_0/test -m 2d -t 3 -f 0 -tr nnFormerTrainerV2_nnformer_tumor

(nnu)
nnUNetv2_evaluate_folder /leonardo_scratch/fast/EUHPC_B26_036/dataset/MSD/nnFormer_raw/nnFormer_raw_data/Task003_tumor/labelsTs/fold_0/ /leonardo_work/EUHPC_B26_036/jli/cali/nnFormer/benchmark_MSD/nnFormer/2d/Task003_tumor/nnFormerTrainerV2_nnformer_tumor__nnFormerPlansv2.1/fold_0/test

nnUNetv2_ratio_estimator --biomarker=ntr --ce_type=bins15 /leonardo_scratch/fast/EUHPC_B26_036/dataset/MSD/nnFormer_raw/nnFormer_raw_data/Task003_tumor/labelsVal_ece/fold_0/ /leonardo_work/EUHPC_B26_036/jli/cali/nnFormer/benchmark_MSD/nnFormer/2d/Task003_tumor/nnFormerTrainerV2_nnformer_tumor__nnFormerPlansv2.1/fold_0/validation_ece
nnUNetv2_ratio_estimator_min_width --biomarker=ntr --ce_type=bins15 /leonardo_scratch/fast/EUHPC_B26_036/dataset/MSD/nnFormer_raw/nnFormer_raw_data/Task003_tumor/labelsTs/fold_0/ /leonardo_work/EUHPC_B26_036/jli/cali/nnFormer/benchmark_MSD/nnFormer/2d/Task003_tumor/nnFormerTrainerV2_nnformer_tumor__nnFormerPlansv2.1/fold_0/test

python conformal_pred_v1.py --CP 68 --fold 0 --dataset nnf

###############################
./nnFormer/nnformer/training/network_training/nnFormerTrainerV2_nnformer_tumor.py
