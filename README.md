# Topic 01 — Image Classification on CIFAR-10

Mini-project for *Computer Vision with Deep Learning* (UIC, 2026).
Research question: **How accurately can a small CNN distinguish categories of everyday objects?**

## Contents
| File | Description |
|---|---|
| `cifar10_classification.ipynb` | Full project: data split & exploration, MLP baseline, small CNN, CNN + augmentation, metrics, error analysis, demo, photo test |
| `requirements.txt` | Dependencies |

## Run on Google Colab (recommended, free GPU)
1. Go to https://colab.research.google.com → *File → Upload notebook* → `cifar10_classification.ipynb`.
2. *Runtime → Change runtime type → T4 GPU*.
3. *Runtime → Run all*. CIFAR-10 downloads automatically (~170 MB); the whole run takes ~5–8 min.

## Photo test (Colab)
Section 6 of the notebook tests the CNN on any photo: by default it uses an example cat photo link (`IMAGE_URL`); set `IMAGE_URL = ""` to upload your own file instead. It shows the photo, the 32×32 version
the CNN sees, and the top-3 classes with the title "The image is: …". Best results: one clear object from the 10
CIFAR-10 classes in the middle of the photo; anything else still gets one of the 10 labels.

## Run locally
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
jupyter notebook cifar10_classification.ipynb
```
On CPU the full run takes ~30–40 min; lower `EPOCHS_CNN` in the first code cell for a quicker run.

## Protocol
* 50 000 official training images → 45 000 train / 5 000 validation (fixed seed 42).
* 10 000 official test images used only for the final evaluation.
* Normalisation with CIFAR-10 channel mean/std. Model selection on validation accuracy.
* Metrics: accuracy, macro-F1, per-class report, confusion matrix, inspection of misclassified images.

## Models
* **Baseline:** MLP 3072 → 512 → 256 → 10 (dropout 0.3).
* **SmallCNN:** 3 blocks of [Conv3×3-BN-ReLU ×2, MaxPool, Dropout] (32/64/128 filters) + dense 256 → 10.
* **Extension:** the same CNN trained with random crop + horizontal flip augmentation.

Training: Adam (lr 1e-3), cosine LR schedule, batch size 128, cross-entropy loss.

## Deliverables
| Deliverable | Where |
|---|---|
| Code (with all outputs of the Colab run) | `cifar10_classification.ipynb` |
| Written report (PDF, 11 pages) | `report/CIFAR10_Report.pdf` — source `report/report.html`, figures in `report/figures/` |
| Presentation (10 slides, speaker notes) | Claude artifact "CIFAR-10 Image Classification — Presentation" (download as .pptx or PDF) |

Rebuild the report PDF with your name on the cover: `./report/build_report.sh "Your Full Name"`.

## Credits
CIFAR-10: A. Krizhevsky, *Learning Multiple Layers of Features from Tiny Images*, 2009.
Built with PyTorch and torchvision.
