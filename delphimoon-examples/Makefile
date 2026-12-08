
DMOON := ../delphimoon
## https://github.com/wp-xyz/delphimoon

SOURCES := $(wildcard *.pas)
TARGETS := $(SOURCES:%.pas=%)
FR_TARGETS := eclipses-fr seasons-fr

UNITS := units

FIRST_YEAR := 2026
LAST_YEAR := 2099
TABLE_FR := eclipses-solaires-$(FIRST_YEAR)-$(LAST_YEAR).txt
TABLE_EN := solar-eclipses-$(FIRST_YEAR)-$(LAST_YEAR).txt

PFLAGS := -Mobjfpc -Sh
PFLAGS += -Fu$(DMOON)
PFLAGS += -FU$(UNITS)
PFLAGS += -vq
PFLAGS += -vm5025
PFLAGS += -vm5027

default: eclipses

all: $(TARGETS)

$(DMOON):
	$(warning Directory not found: $(DMOON))
	$(error Please provide a valid path to DelphiMoon units)

$(UNITS):
	mkdir $@

%: %.pas $(DMOON) $(UNITS) Makefile
	fpc $(PFLAGS) $<

%-fr: %.pas $(DMOON) $(UNITS) Makefile
	fpc $(PFLAGS) -dFRENCH -o$@ $<

tables: $(TABLE_FR) $(TABLE_EN)

$(TABLE_FR): eclipses-fr
	./eclipses-fr $(FIRST_YEAR) $(LAST_YEAR) > $@

$(TABLE_EN): eclipses
	./eclipses $(FIRST_YEAR) $(LAST_YEAR) > $@

.PHONY: DOC.md tables
DOC.md:
	printf '\n%s\n' '# DelphiMoon documentation' > $@
	cat doc/*.md >> $@

clean:
	rm -fv $(UNITS)/*.o $(UNITS)/*.ppu

distclean: clean
	rm -fv $(TARGETS) $(FR_TARGETS) *.exe
