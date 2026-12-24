include $(SRCDIR)/Filelist

FILES = $(RT_ALL) $(RT_ALL_BIN) $(RT_SCRIPTS) $(RT_UNIX_DOS_BIN) $(RT_DOS_BIN)

# Filelist of a Vim release can still list files that upstream has removed.
$(foreach f,$(FILES),$(if $(wildcard $(f)),,$(warning $(f) is in Filelist but does not exist, skipped)))

install: $(wildcard $(FILES))
	@for file in $(?); do install -D $$file $(DISTDIR)/$$file; done
