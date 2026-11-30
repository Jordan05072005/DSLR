PYTHON      = python3
SRCS        = srcs
DATASETS    = ../datasets
RESSOURCES  = ressources
IMAGE  = img

TRAIN       = $(DATASETS)/dataset_train.csv
TEST        = $(DATASETS)/dataset_test.csv
WEIGHTS     = ../$(RESSOURCES)/weights.txt

.PHONY: all help describe histogram scatter pair train predict clean fclean re

all: train predict

help:
	@echo "Commandes disponibles :"
	@echo "  make describe   Statistiques descriptives du dataset d'entrainement"
	@echo "  make histogram  Histogramme : matiere homogene entre les maisons"
	@echo "  make scatter    Scatter plot : les deux matieres semblables"
	@echo "  make pair       Pair plot : choix des matieres"
	@echo "  make train      Entrainement -> $(RESSOURCES)/weights.txt"
	@echo "  make predict    Prediction  -> $(RESSOURCES)/houses.csv"
	@echo "  make all        train + predict"
	@echo "  make clean      Supprime les images et les fichiers de $(RESSOURCES)/"
	@echo "  make fclean     clean + caches Python"
	@echo "  make re         fclean + all"

describe:
	cd $(SRCS) && $(PYTHON) describe.py $(TRAIN)

histogram:
	cd $(SRCS) && $(PYTHON) histogram.py $(TRAIN)

scatter:
	cd $(SRCS) && $(PYTHON) scatter_plot.py $(TRAIN)

pair:
	cd $(SRCS) && $(PYTHON) pair_plot.py $(TRAIN)

train:
	@mkdir -p $(RESSOURCES)
	cd $(SRCS) && $(PYTHON) logreg_train.py $(TRAIN)

predict:
	@test -f $(RESSOURCES)/weights.txt || (echo "weights.txt absent : lancez d'abord 'make train'" && exit 1)
	cd $(SRCS) && $(PYTHON) logreg_predict.py $(TEST) $(WEIGHTS)

inputPredict:
	@test -f $(RESSOURCES)/weights.txt || (echo "weights.txt absent : lancez d'abord 'make train'" && exit 1)
	cd $(SRCS) && $(PYTHON) input_predict.py $(WEIGHTS)

clean:
	rm -f $(SRCS)/*.png *.png $(RESSOURCES)/*.png
	rm -f $(RESSOURCES)/weights.txt $(RESSOURCES)/houses.csv
	rm -f $(IMAGE)/*.png

fclean: clean
	rm -rf $(SRCS)/__pycache__

re: fclean all