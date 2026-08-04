# Dingo-Pop Demo

Here, we show how to train and use the gravitational-wave population model described in the paper ["End-to-End Population Inference from Gravitational-Wave Strain using Transformers"](https://arxiv.org/abs/2605.11274). Dingo-Pop has two components: a [Dingo](https://github.com/dingo-gw) model for single-event inference (see also https://arxiv.org/abs/2106.12594), which is used to compress event data, and the Dingo-Pop transformer model, which aggregates information from a population of events. 

The models used in the paper are available on [Zenodo](https://zenodo.org/records/21514462). Alternatively, training configurations are provided [here](train_settings_examples/). We also provide [notebooks](notebooks/) for reproducing paper figures.

Dingo-Pop uses only the embedding network part of the Dingo model, which reduces each GW event dataset $d$ to a 32-dimensional summary $z$. The Dingo-Pop model then operates on a set of event embeddings $\\{z_i\\}$ and approximates the hyperparameter posterior, $p(\Lambda | \\{d_i\\})$. The hyperparameters $\Lambda$ of the models used describe a spectral-siren cosmology, including a Power-Law+Peak mass model along with the Hubble constant. Models are trained to accommodate populations of between 25 and 1,000 GW events.

Two auxiliary models are used to accelerate training, a model to emulate detected embeddings, and a model that estimates for given binary parameters the probability of being detected, $p_{\rm det}(\theta)$. 

## Installation

The notebooks and scripts contained in this repository require the [`dingo-pop` branch](https://github.com/dingo-gw/dingo/tree/dingo-pop) of Dingo. This can be cloned using
```sh
git clone --branch dingo-pop-paper https://github.com/dingo-gw/dingo.git
```
Then create a virtual environment and install Dingo,
```sh
python3 -m venv dingo-pop-venv
source dingo-pop-venv/bin/activate
cd dingo
pip install -e ."[dev]"
```
This creates an editable install of Dingo, which sees the `dingo-pop` branch (specifically, the `dingo-pop-paper`-tagged commit).

## Inference

To use a model from [Zenodo](https://zenodo.org/records/21514462) (DOI: https://doi.org/10.5281/zenodo.21514462), download the model and infer the hyperparameter posterior using [this notebook](notebooks/04a_minimal_working_example_dingo_pop.ipynb). In order to be run all notebooks in the [examples folder](notebooks), we would advise you to download all data and models and copy them in the `data_and_models` folder. 

An example on the use of the embedding emulator can be found [here](notebooks/02a_evaluate_embedding_emulator.ipynb). 
To use the detection probability estimator, see [this notebook](notebooks/03a_plot_pdet_model.ipynb).

### Reproducing figures in the transformer population paper

A few notebooks can be used to reproduce figures from the paper: 

| Description                            | Figure(s)         | Notebook                                                                                         |
| -------------------------------------- | ----------------- | ------------------------------------------------------------------------------------------------ |
| Embedding emulator                     | Fig. 6 | [02a_evaluate_embedding_emulator.ipynb](notebooks/02a_evaluate_embedding_emulator.ipynb)         |
| Detection probability estimator        | Fig. 5            | [03a_plot_pdet_model.ipynb](notebooks/03a_plot_pdet_model.ipynb)                                 |
| Convention vs SBI comparison           | Fig. 3 (top)      | [04c_dingopop_vs_icarogw_systematics.ipynb](notebooks/04c_dingopop_vs_icarogw_systematics.ipynb) |
| Convention vs SBI comparison II        | Fig. 8 and Fig. 9 | [04b_dingopop_vs_icarogw_comparison.ipynb](notebooks/04b_dingopop_vs_icarogw_comparison.ipynb)   |
| Uncertainty scaling with event numbers | Fig. 4            | [04d_scaling_laws.ipynb](notebooks/04d_scaling_laws.ipynb)                                       |

## Training

Here, we describe how to train a Dingo-Pop model from scratch (producing models equivalent to those on Zenodo). The various YAML settings files contain some filepaths that should be updated based on your system. We train four models, summarized as follows:
| Model | Config file |
| -------------- | ---------------- |
| Single-event NPE model | [01_single_event_npe_model.yaml](train_settings_examples/01_single_event_npe_model.yaml) |
| Embedding emulator | [02_embedding_emulator.yaml](train_settings_examples/02_embedding_emulator.yaml) |
| Detection probability estimator | [03_prob_detection_estimator.yaml](train_settings_examples/03_prob_detection_estimator.yaml) |
| Dingo-Pop population model | [04_dingo_pop.yaml](train_settings_examples/04_dingo_pop.yaml) |

### Single-event NPE model

The embedding network from the single-event model is used to compress data for Dingo-Pop. To train the single-event model, it is first necessary to generate a waveform dataset,
```
dingo_generate_dataset --settings_file settings.yaml \
                       --num_processes 32 \
                       --out_file $RESULTS_LOCATION
```
using the `settings.yaml` configuration file [here](data_and_models/settings.yaml).

As the network will be trained for O3 noise, download the file `asds_O3.hdf5` from Zenodo. Then run
```sh
export OMP_NUM_THREADS=1
dingo_train --settings_file train_settings_examples/01_single_event_npe_model.yaml --train_dir <train-dir>
```
This will produce a PyTorch checkpoint `model_stage_0.pt` in `train-dir`.

### Auxiliary networks

Dingo-Pop training makes use of two auxiliary networks, describing $p_\text{det}$ and $p(z\mid \theta,\text{det})$. These require the NPE network and the waveform dataset. To train these, run
```sh
export OMP_NUM_THREADS=1
dingo_train_embedding_emulator --settings_file train_settings_examples/02_embedding_emulator.yaml --train_dir <train-dir>
dingo_train_pdet_model --settings_file train_settings_examples/03_prob_detection_estimator.yaml --train_dir <train-dir>
```

### Dingo-Pop network

Finally, update the YAML file to point to the auxiliary networks just trained, and execute
```sh
export OMP_NUM_THREADS=1
dingo_population_train --settings_file train_settings_examples/04_dingo_pop.yaml --train_dir <train-dir>
```

## References

If you use Dingo-Pop in your work, please cite the following:

```bibtex
@article{Leyde:2026hvm,
    author = "Leyde, Konstantin and Green, Stephen R. and Dax, Maximilian and Mould, Matthew and Fabbri, Cecilia Maria and Gair, Jonathan",
    title = "{End-to-End Population Inference from Gravitational-Wave Strain using Transformers}",
    eprint = "2605.11274",
    archivePrefix = "arXiv",
    primaryClass = "gr-qc",
    month = "5",
    year = "2026"
}
@article{Dax:2021tsq,
    author = {Dax, Maximilian and Green, Stephen R. and Gair, Jonathan and Macke, Jakob H. and Buonanno, Alessandra and Sch{\"o}lkopf, Bernhard},
    title = "{Real-Time Gravitational Wave Science with Neural Posterior Estimation}",
    eprint = "2106.12594",
    archivePrefix = "arXiv",
    primaryClass = "gr-qc",
    reportNumber = "LIGO-P2100223",
    doi = "10.1103/PhysRevLett.127.241103",
    journal = "Phys. Rev. Lett.",
    volume = "127",
    number = "24",
    pages = "241103",
    year = "2021"
}
```

## Contact

For any questions or comments, please contact [Konstantin Leyde](kleyde@flatironinstitute.org).
