SCPT_NAME=trigger_tailscale

all: $(SCPT_NAME).scpt

$(SCPT_NAME).scpt: $(SCPT_NAME).applescript
	osacompile -o $@ $<