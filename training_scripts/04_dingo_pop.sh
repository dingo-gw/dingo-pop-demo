# activate environment
# ...

export OMP_NUM_THREADS=1

SETTINGS_FILE="../train_settings_examples/04_dingo_pop.yaml"
MODEL_PATH=FILL_PATH

dingo_population_train --settings_file "$SETTINGS_FILE" --train_dir "$MODEL_PATH"

# resume training
# dingo_population_train --train_dir "$MODEL_PATH" --checkpoint "$MODEL_PATH/model_latest.pt"