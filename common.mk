# common.mk - shared rules for single-directory Advent of Code challenges.
# Included by each challenge's Makefile (create it with `just init`).
#
# Run from inside a challenge directory:
#   make               build every C/C++ source into ./build/
#   make run           build + run the only source file (error if there are several)
#   make build-NAME    build NAME.c / NAME.cc / NAME.cpp / NAME.cxx
#   make run-NAME      build (if needed) and run NAME.{c,cc,cpp,cxx,py}
#   make clean         remove ./build
#   make help          list the targets available in this directory
#
# Options (command line or environment):
#   CFLAGS / CXXFLAGS / CPPFLAGS / LDFLAGS / LDLIBS   added after the warning flags
#   WARN="-Wall -Wextra"   the default warning flags (override to change them)
#   ARGS="..."             arguments passed to the program on `run`
#   PYTHON=python3         interpreter for .py files
#   BUILD_DIR=build        where artifacts go
#
# Programs run with the challenge directory as their working directory,
# so fopen("input.txt") works regardless of where the binary lives.

.SUFFIXES:
MAKEFLAGS += --no-builtin-rules

BUILD_DIR ?= build
WARN      ?= -Wall -Wextra
PYTHON    ?= python3
ARGS      ?=

C_SRCS   := $(wildcard *.c)
CXX_SRCS := $(wildcard *.cc *.cpp *.cxx)
PY_SRCS  := $(wildcard *.py)
HEADERS  := $(wildcard *.h *.hh *.hpp)

C_STEMS   := $(sort $(basename $(C_SRCS)))
CXX_STEMS := $(sort $(basename $(CXX_SRCS)))
PY_STEMS  := $(sort $(basename $(PY_SRCS)))
COMPILED  := $(strip $(C_STEMS) $(CXX_STEMS))
STEMS     := $(strip $(COMPILED) $(PY_STEMS))

ifneq ($(words $(STEMS)),$(words $(sort $(STEMS))))
$(error Several source files share the same base name; rename them so targets are unambiguous)
endif

.DEFAULT_GOAL := all
.PHONY: all build run clean help

all build: $(addprefix build-,$(COMPILED))

# ---- compilation rules -----------------------------------------------------

$(BUILD_DIR)/%: %.c $(HEADERS)
	@mkdir -p $(@D)
	$(CC) $(WARN) $(CFLAGS) $(CPPFLAGS) $< -o $@ $(LDFLAGS) $(LDLIBS)

define cxx_rule
$$(BUILD_DIR)/%: %.$(1) $$(HEADERS)
	@mkdir -p $$(@D)
	$$(CXX) $$(WARN) $$(CXXFLAGS) $$(CPPFLAGS) $$< -o $$@ $$(LDFLAGS) $$(LDLIBS)
endef
$(foreach e,cc cpp cxx,$(eval $(call cxx_rule,$(e))))

# ---- per-file targets ------------------------------------------------------

define compiled_template
.PHONY: build-$(1) run-$(1)
build-$(1): $$(BUILD_DIR)/$(1)
run-$(1): $$(BUILD_DIR)/$(1)
	$$(BUILD_DIR)/$(1) $$(ARGS)
endef

define script_template
.PHONY: run-$(1)
run-$(1):
	$$(PYTHON) $(1).py $$(ARGS)
endef

$(foreach s,$(COMPILED),$(eval $(call compiled_template,$(s))))
$(foreach s,$(PY_STEMS),$(eval $(call script_template,$(s))))

# ---- `run`: shortcut when there is exactly one file ------------------------

ifeq ($(words $(STEMS)),1)
run: run-$(STEMS)
else
run:
	@echo "make run: $(if $(STEMS),pick one of: $(addprefix run-,$(STEMS)),no C/C++/Python sources here)" >&2; exit 1
endif

clean:
	rm -rf $(BUILD_DIR)

help:
	@echo "build targets: all $(addprefix build-,$(COMPILED))"
	@echo "run targets:   run $(addprefix run-,$(STEMS))"
	@echo "other:         clean help"
