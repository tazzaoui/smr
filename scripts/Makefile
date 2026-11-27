# Folder with the saved profiles
PROF ?= $(HOME)/research/data/smr/profiling
SRC=leader follower
OUT=leader.pdf follower.pdf

all: $(SRC)

$(SRC): %: $(PROF)/%.txt
	enscript -o $(PROF)/$@.ps $<
	ps2pdf $(PROF)/$@.ps $(PROF)/$@.pdf

clean:
	rm -f $(addprefix $(PROF)/,$(SRC:%=%.ps) $(OUT))
