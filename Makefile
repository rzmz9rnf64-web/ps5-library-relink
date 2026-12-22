PS5_PAYLOAD_SDK ?= /opt/ps5-payload-sdk
include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk
HB := $(PS5_PAYLOAD_SDK)/target/user/homebrew
OBJECTS := app/main.o app/util.o app/links.o app/network.o app/archive.o app/platform.o app/manager.o app/server.o app/browser.o app/compat.o app/pairing.o app/update.o app/sevenzip.o app/archive_codecs.o app/assets.o app/escalate.o app/qrcodegen.o app/cxa_shim.o
CODEC_SOURCES := $(addprefix vendor/7zip/,$(shell cat vendor/7zip/sources.txt))
CODEC_OBJECTS := $(addprefix build/ps5/codecs/,$(addsuffix .o,$(CODEC_SOURCES)))
CODEC_FLAGS := -O2 -DZ7_EXTRACT_ONLY -DZ7_ZIP_LZFSE_DISABLE -ffunction-sections -fdata-sections
LIBS := -lSceNotification -lSceSystemService -lSceUserService -lkernel_sys -L$(HB)/lib -Wl,--start-group -lcurl -larchive -lssl -lcrypto -lpsl -llzma -lzstd -lbz2 -lz -Wl,--end-group -lpthread -lm
all: ps5-library.elf

build/ps5/codecs/%.cpp.o: %.cpp $(wildcard vendor/7zip/C/*.h) $(wildcard vendor/7zip/CPP/7zip/Archive/Zip/*.h)
	@mkdir -p $(@D)
	$(CXX) $(CODEC_FLAGS) -c $< -o $@

build/ps5/codecs/%.c.o: %.c $(wildcard vendor/7zip/C/*.h)
	@mkdir -p $(@D)
	$(CC) $(CODEC_FLAGS) -c $< -o $@

# Clang's PS5 headers hide VAES declarations unless enabled globally; 7-Zip dispatches those functions at runtime.
build/ps5/codecs/vendor/7zip/C/AesOpt.c.o: CODEC_FLAGS += -include immintrin.h -include vaesintrin.h

ps5-library.elf: $(OBJECTS) $(CODEC_OBJECTS)
	$(CXX) -Wl,--gc-sections -o $@ $(OBJECTS) $(CODEC_OBJECTS) $(LIBS)
	$(STRIP) --strip-all $@

.PHONY: all
