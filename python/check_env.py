import torch, transformers, numpy as np
from transformers import pipeline
print("torch", torch.__version__, "| transformers", transformers.__version__)
clf = pipeline("sentiment-analysis", model="distilbert-base-uncased-finetuned-sst-2-english")
print(clf("This project is going to work."))