# Data

## MNIST image classification

The CNN notebook loads MNIST through `tensorflow.keras.datasets.mnist`. Keras downloads the dataset when the relevant cell is run; the raw images are not stored in this repository.

## Synthetic RNA-seq exploration

`synthetic_rnaseq_exploration.ipynb` generates a simulated count matrix in code. The simulated values are not real biological measurements and must not be presented as a biological finding.

## Protein sequence classification

The notebook reads train, validation and test shards from the public [`m2-bioinfo` GitLab repository](https://gitlab.com/jeromefarinas/m2-bioinfo), under `RNN/random_split/random_split`. `scripts/download_data.sh` retrieves only that data directory at commit `588b015491d2b1e0f8a53508b41339d96042e5a3`; it does not copy course notebooks or handouts. Data are stored under the Git-ignored `data/raw/pfam/` directory.

