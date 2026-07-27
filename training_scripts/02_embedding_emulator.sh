# activate environment
# ...

export OMP_NUM_THREADS=1

SETTINGS_FILE="../train_settings_examples/02_embedding_emulator.yaml"
TRAIN_DIR=FILL_PATH

dingo_train_embedding_emulator --settings_file $SETTINGS_FILE --train_dir $TRAIN_DIR

# resume training
CHECKPOINT=$TRAIN_DIR/model_latest.pt
# dingo_train_embedding_emulator --train_dir $TRAIN_DIR --checkpoint $CHECKPOINT