# stormcrow build harness.
#
# Cross-build uses the TLD JOVIAL J73 compiler (tldj73) targeting MIL-STD-1750A.
# Host build uses the same front-end with an x86-64 back-end for the unit
# harness.

TARGET ?= mce440
CHECK  ?= 0

J73     := tldj73
J73OPTS := -lang=j73 -ansi -Wall -strict
LD      := tldld
AR      := tldar

ifeq ($(TARGET),mce440)
J73OPTS += -arch=1750a -O2 -fixed-point=q15
LDFLAGS += -T link/mce440.ld
else
J73OPTS += -arch=x86_64 -g -O0 -DJ73_HOST
endif

ifeq ($(CHECK),1)
J73OPTS += -DJ73_HARNESS
endif

SRC := \
  src/compool/global.cmp \
  src/exec/sched.jov \
  src/exec/dispatch.jov \
  src/bus/mux1553.jov \
  src/bus/rtlist.jov \
  src/sensors/fusion.jov \
  src/sensors/kalman.jov \
  src/nav/geo.jov \
  src/nav/magvar.jov \
  src/weapon/ccip.jov \
  src/weapon/ballistic.jov \
  src/bit/bit.jov

OBJ := $(SRC:.jov=.o)
OBJ := $(OBJ:.cmp=.o)

libstormcrow.a: $(OBJ)
	$(AR) rcs $@ $^

%.o: %.jov
	$(J73) $(J73OPTS) -c $< -o $@

%.o: %.cmp
	$(J73) $(J73OPTS) -compool -c $< -o $@

clean:
	rm -f $(OBJ) libstormcrow.a

.PHONY: clean
