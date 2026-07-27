# activate conda environment
# ...

RESULTS_LOCATION=FILL_PATH/waveform_dataset.hdf5

dingo_generate_dataset --settings_file settings.yaml \
                       --num_processes 32 \
                       --out_file $RESULTS_LOCATION