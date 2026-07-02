# Hugging Face Download Tool

A tool script for batch downloading Hugging Face datasets and models.

## Features

- Support downloading datasets and models from Hugging Face
- Support batch download (via list files)
- Use mirror acceleration (default: hf-mirror.com)
- Display download progress and status statistics

## Project Structure

```
hf_download/
├── c.py            # Python download script
├── down.sh         # Bash batch download script
├── model.list      # Model list file
├── dataset.list    # Dataset list file
├── README.md       # Chinese documentation
└── README_EN.md   # English documentation
```

## Prerequisites

### 1. Install Dependencies

```bash
pip install huggingface_hub
```

### 2. Login to Hugging Face (Optional)

If you need to download private repositories or restricted datasets:

```bash
huggingface-cli login
```

## Usage

### Basic Usage

```bash
# Download models (default)
./down.sh <list_file> [download_directory] [type]

# Example
./down.sh model.list ./models model
```

### Download Datasets

```bash
./down.sh dataset.list ./datasets dataset
```

### Download Models

```bash
./down.sh model.list ./models model
```

## Parameter Description

| Parameter | Description | Default |
|-----------|-------------|---------|
| list_file | File containing dataset/model names to download (one per line) | Required |
| download_directory | Local storage path | ./downloads |
| type | Download type: `dataset` or `model` | model |

## List File Format

### model.list Example

```
# Model list (# for comments)
Qwen/Qwen2.5-3B
bayartsogt/mongolian-gpt2
hfl/cino-large
```

### dataset.list Example

```
# Dataset list (# for comments)
imdb
glue
squad
```

## Examples

### Example 1: Download a Single Model

```bash
python c.py Qwen/Qwen2.5-3B ./models/Qwen2.5-3B --type model
```

### Example 2: Download a Single Dataset

```bash
python c.py imdb ./datasets/imdb --type dataset
```

### Example 3: Batch Download Models

```bash
./down.sh model.list ./models model
```

### Example 4: Batch Download Datasets

```bash
./down.sh dataset.list ./datasets dataset
```

## Notes

1. Make sure you have enough disk space
2. Large models/datasets may take a long time to download
3. Some models/datasets require login before downloading
4. If you encounter network issues, try using a proxy

## Environment Variables

- `HF_ENDPOINT`: Set Hugging Face mirror URL (default: https://hf-mirror.com)
