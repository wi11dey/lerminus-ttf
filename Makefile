.PHONY: clean

clean:
	git submodule foreach --recursive git clean -fdx

mkbold-mkitalic/mkitalic:
	$(MAKE) -C mkbold-mkitalic mkitalic

%i.bdf: mkbold-mkitalic/mkitalic %n.bdf
	$< < $*n.bdf > $*i.bdf

%bi.bdf: mkbold-mkitalic/mkitalic %b.bdf
	$< < $*b.bdf > $*i.bdf
