# Selected Machine Learning Analyses for Bioinformatics

This repository presents selected Master's-level machine-learning coursework: CNN image classification on MNIST, protein-sequence classification with an LSTM, and a separate exploration of simulated RNA-seq counts. It is a collection of academic exercises, not a production pipeline or an independent biological validation.

## Included analyses

- **Protein sequence classification:** LSTM-family-classification notebook using external train, validation and test data.
- **CNN image classification:** dense and convolutional network experiments on MNIST, including saved text and figure outputs.
- **Synthetic RNA-seq exploration:** generated count matrix with exploratory filtering, normalization and dimensionality-reduction visualizations. These data are synthetic.

Course handouts, exam PDFs, corrections, model checkpoints and instructor-only notebook versions are excluded.

## Installation

Requirements: `uv` and Python 3.11–3.12. TensorFlow compatibility varies by operating system and hardware; CPU execution is the most portable path. GPU acceleration is optional and is not assumed.

```bash
bash scripts/setup.sh
# Optional: download the external data for the LSTM notebook.
bash scripts/download_data.sh
bash scripts/run.sh
```

The setup step does not run any notebook. The data download is only needed for the LSTM analysis; see [`data/README.md`](data/README.md).

## Results and limitations

Saved text and figure outputs are retained in the CNN and LSTM notebooks from their original coursework runs; they have not been recomputed in this copy. The sequence model may require substantial memory and compute resources, so execution on a laptop is not guaranteed.

## Academic context and attribution

These are academic exercises completed during Master's coursework. The selected analysis code is my own work; course handouts are excluded. The repository does not claim professional experience or independent biological validation.

## Reproducibility status

The setup and notebook-launch scripts are included. The dependency manifest is not locked. The notebooks' saved outputs are historical results from coursework runs, not results regenerated in this repository.
