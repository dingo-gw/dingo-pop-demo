# Example for training of and inference with Dingo-Pop

## Example inference

If you want to use a model obtained from [zenodo](https://zenodo.org/uploads/21514462), you can download these and infer the hyperparameter posterior through [this notebook](../notebooks/04a_dingo_pop_inference_example.ipynb).

## Training scripts

If you want to train a model from scratch, you can use the scripts in `training_scripts`. If you want to train an embedding emulator, you will need to generate a waveform dataset, see section below. There are a few locations where you will need to specify the location of models, we have marked those with `FILL_PATH`. 

## Waveform dataset generation

The file in under [this link](data_and_models/waveform_dataset_generation.sh) allows you to generate a waveform dataset. 