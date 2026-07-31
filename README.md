# Example for training of and inference with Dingo-Pop

## Context

This repo is an example on how to train and use the Dingo-Pop model introduced in the [transformer population paper](https://arxiv.org/abs/2605.11274). For inference, you will need two models, the single-event NPE model Dingo (introduced [here](https://arxiv.org/abs/2106.12594)) and the Dingo-Pop model. Both are available at the aforementioned zenodo link. 

The Dingo model will be used to compute the event embedding, that reduces each GW event data to a 32-dimensional summary. The Dingo-Pop model then operates on a set of event embedding and approximates the hyperparameter posterior, $p(\Lambda | \{d\})$.

During training two additional models are used, a model to emulate detected embeddings, and a model that estimates for given binary parameters the probability of being detected, $p_{\rm det}(\theta)$. 

## Example inference

If you want to use a model obtained from [zenodo](https://zenodo.org/uploads/21514462) or the [DOI](https://doi.org/10.5281/zenodo.21514462), you can download these and infer the hyperparameter posterior through [this notebook](../notebooks/04a_minimal_working_example_dingo_pop.ipynb). In order to be run all notebooks in the [examples folder](notebooks), we would advise you to download all data and models and copy them in the `data_and_models` folder. 

An example on the use of the embedding emulator can be found [here](notebooks/02a_evaluate_embedding_emulator.ipynb). 
To use the detection probability estimator, see [this notebook](notebooks/03a_plot_pdet_model.ipynb).

## Reproducing figures in the transformer population paper

A few notebooks can be used to reproduce figures from the [transformer population paper](https://arxiv.org/abs/2605.11274): 

| Description                            | Figure(s)         | Notebook                                                                                         |
| -------------------------------------- | ----------------- | ------------------------------------------------------------------------------------------------ |
| Embedding emulator                     | Fig. 6 | [02a_evaluate_embedding_emulator.ipynb](notebooks/02a_evaluate_embedding_emulator.ipynb)         |
| Detection probability estimator        | Fig. 5            | [03a_plot_pdet_model.ipynb](notebooks/03a_plot_pdet_model.ipynb)                                 |
| Convention vs SBI comparison           | Fig. 3 (top)      | [04c_dingopop_vs_icarogw_systematics.ipynb](notebooks/04c_dingopop_vs_icarogw_systematics.ipynb) |
| Convention vs SBI comparison II        | Fig. 8 and Fig. 9 | [04b_dingopop_vs_icarogw_comparison.ipynb](notebooks/04b_dingopop_vs_icarogw_comparison.ipynb)   |
| Uncertainty scaling with event numbers | Fig. 4            | [04d_scaling_laws.ipynb](notebooks/04d_scaling_laws.ipynb)                                       |

## Training scripts

If you want to train a model from scratch, you can use the scripts in `training_scripts`. If you want to train an embedding emulator, you will need to generate a waveform dataset, see section below. There are a few locations where you will need to specify the location of models, we have marked those with `FILL_PATH`. 

## Waveform dataset generation

The file in under [this link](data_and_models/waveform_dataset_generation.sh) allows you to generate a waveform dataset. 


## References

Please cite the following, if applicable: 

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
```

and 

```bibtex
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