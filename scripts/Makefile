SRC=leader follower
OUT=leader.pdf follower.pdf

all: $(SRC)

$(SRC): %:%.txt
	enscript -o $@.ps $@.txt
	ps2pdf $@.ps $@.pdf

clean:
	rm -f *.ps $(OUT)
