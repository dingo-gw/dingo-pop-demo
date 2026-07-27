# activate environment
# ...

export OMP_NUM_THREADS=1

SETTINGS_FILE="../train_settings_examples/01_single_event_npe_model.yaml"
TRAIN_DIR=FILL_PATH

dingo_train --settings_file $SETTINGS_FILE --train_dir $TRAIN_DIR

# to resume training
CHECKPOINT=$TRAIN_DIR/model_latest.pt
# dingo_train --train_dir $TRAIN_DIR --checkpoint $CHECKPOINT