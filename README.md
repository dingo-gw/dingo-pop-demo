# Example for training of and inference with Dingo-Pop

## Example inference

If you want to use a model obtained from [zenodo](https://zenodo.org/uploads/21514462), you can download these and infer the hyperparameter posterior through [this notebook](../notebooks/04a_minimal_working_example_dingo_pop.ipynb).

An example for the embedding emulator can be found [here](notebooks/02a_evaluate_embedding_emulator.ipynb). 

To use the detection probability estimator, see [this notebook](notebooks/03a_plot_pdet_model.ipynb).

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