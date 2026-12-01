.PHONY: all
all:
	./graybuild.sh

# Release build plus the test programs (DOS programs in /dos).
.PHONY: testbuild
testbuild:
	./graybuild.sh --test

.PHONY: clean
clean:
	rm -rf ./gray486/lib/
	rm -rf ./gray486/_install
	rm -rf ./gray486/include
	rm -rf ./gray486/bin/*
