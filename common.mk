# common.mk - shared rules for single-directory Advent of Code challenges.
# Included by each challenge's Makefile (create it with `just init`).
#
# Run from inside a challenge directory:
#   make               build every C/C++ source into ./build/
#   make run           build + run the only source file (error if there are several)
#   make build-NAME    build NAME.c / NAME.cc / NAME.cpp / NAME.cxx
#   make run-NAME      build (if needed) and run NAME.{c,cc,cpp,cxx,py}
#   make test          build everything, then run the BATS tests in ./test/*.bats
#                      (create an example test with `just init-test`)
#   make clean         remove ./build
#   make help          list the targets available in this directory
#
# Options (command line or environment):
#   CFLAGS / CXXFLAGS / CPPFLAGS / LDFLAGS / LDLIBS   added after the warning flags
#   WARN="-Wall -Wextra"   the default warning flags (override to change them)
#   DEBUG=-g               debugging symbols (use DEBUG= to turn them off)
#   ARGS="..."             arguments passed to the program on `run`
#   PYTHON=python3         interpreter for .py files
#   BUILD_DIR=build        where artifacts go
#   TEST_DIR=test          where the .bats files live
#   BATS=bats              the bats executable
#   BATSFLAGS="..."        extra flags for bats, e.g. BATSFLAGS=--tap or -f "name"
#
# Programs run with the challenge directory as their working directory,
# so fopen("input.txt") works regardless of where the binary lives.

.SUFFIXES:
MAKEFLAGS += --no-builtin-rules

BUILD_DIR ?= build
WARN      ?= -Wall -Wextra
DEBUG     ?= -g
PYTHON    ?= python3
ARGS      ?=
TEST_DIR  ?= test
BATS      ?= bats
BATSFLAGS ?= -p

C_SRCS  := $(wildcard *.c)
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
.PHONY: all build run test clean help

all build: $(addprefix build-,$(COMPILED))

# ---- compilation rules -----------------------------------------------------

$(BUILD_DIR)/%: %.c $(HEADERS)
	@mkdir -p $(@D)
	$(CC) $(WARN) $(DEBUG) $(CFLAGS) $(CPPFLAGS) $< -o $@ $(LDFLAGS) $(LDLIBS)

define cxx_rule
$$(BUILD_DIR)/%: %.$(1) $$(HEADERS)
	@mkdir -p $$(@D)
	$$(CXX) $$(WARN) $$(DEBUG) $$(CXXFLAGS) $$(CPPFLAGS) $$< -o $$@ $$(LDFLAGS) $$(LDLIBS)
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

# ---- helpers for `just run` (see the justfile) ------------------------------
# `make run` cannot pass the program's exit code through: make turns any failure
# into "Error N" and exit status 2. `just run` instead uses these targets to build
# and to ask which command to run, then execs the program directly.
#   make -s stems        print the program names in this directory
#   make -s cmd-NAME     build NAME if needed, then print the command that runs it

.PHONY: stems
stems:
	@echo $(STEMS)

define compiled_cmd_template
.PHONY: cmd-$(1)
cmd-$(1): $$(BUILD_DIR)/$(1)
	@echo $$(BUILD_DIR)/$(1)
endef

define script_cmd_template
.PHONY: cmd-$(1)
cmd-$(1):
	@echo $$(PYTHON) $(1).py
endef

$(foreach s,$(COMPILED),$(eval $(call compiled_cmd_template,$(s))))
$(foreach s,$(PY_STEMS),$(eval $(call script_cmd_template,$(s))))

# ---- `run`: shortcut when there is exactly one file ------------------------

ifeq ($(words $(STEMS)),1)
run: run-$(STEMS)
else
run:
	@echo "make run: $(if $(STEMS),pick one of: $(addprefix run-,$(STEMS)),no C/C++/Python sources here)" >&2; exit 1
endif

# ---- tests -----------------------------------------------------------------
# `test` is also the name of the directory, so it must stay .PHONY (see above),
# otherwise make would consider it up to date because the directory exists.
# bats runs from this directory, so tests can use input.txt and $(BUILD_DIR)/...
# directly; BUILD_DIR is exported for them.

export BUILD_DIR

test: all
	@command -v $(BATS) >/dev/null 2>&1 || { echo "make test: '$(BATS)' not found; install bats-core (https://bats-core.readthedocs.io)" >&2; exit 1; }
ifeq ($(strip $(wildcard $(TEST_DIR)/*.bats)),)
	@echo "make test: no $(TEST_DIR)/*.bats files here; create an example with: just init-test" >&2; exit 1
else
	$(BATS) $(BATSFLAGS) $(TEST_DIR)
endif

clean:
	rm -rf $(BUILD_DIR)

help:
	@echo "build targets: all $(addprefix build-,$(COMPILED))"
	@echo "run targets:   run $(addprefix run-,$(STEMS))"
	@echo "other:         test clean help"
