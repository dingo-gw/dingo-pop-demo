# activate environment
# ...

export OMP_NUM_THREADS=1

SETTINGS_FILE="../train_settings_examples/03_prob_detection_estimator.yaml"
TRAIN_DIR=FILL_PATH

dingo_train_pdet_model --settings_file $SETTINGS_FILE --train_dir $TRAIN_DIR

# to resume training
CHECKPOINT=$TRAIN_DIR/model_latest.pt
# dingo_train_pdet_model --train_dir $TRAIN_DIR --checkpoint $CHECKPOINT