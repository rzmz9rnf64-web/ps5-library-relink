1	PS5_PAYLOAD_SDK ?= /opt/ps5-payload-sdk
2	include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk
3	HB := $(PS5_PAYLOAD_SDK)/target/user/homebrew
4	OBJECTS := app/main.o app/util.o app/links.o app/network.o app/archive.o app/platform.o app/manager.o app/server.o app/browser.o app/compat.o app/pairing.o app/update.o app/sevenzip.o app/archive_codecs.o app/assets.o app/escalate.o app/qrcodegen.o app/cxa_shim.o
5	CODEC_SOURCES := $(addprefix vendor/7zip/,$(shell cat vendor/7zip/sources.txt))
6	CODEC_OBJECTS := $(addprefix build/ps5/codecs/,$(addsuffix .o,$(CODEC_SOURCES)))
7	CODEC_FLAGS := -O2 -DZ7_EXTRACT_ONLY -DZ7_ZIP_LZFSE_DISABLE -ffunction-sections -fdata-sections
8	LIBS := -lSceNotification -lSceSystemService -lSceUserService -lkernel_sys -L$(HB)/lib -Wl,--start-group -lcurl -larchive -lssl -lcrypto -lpsl -llzma -lzstd -lbz2 -lz -Wl,--end-group -lpthread -lm
9	all: ps5-library.elf
10	
11	build/ps5/codecs/%.cpp.o: %.cpp $(wildcard vendor/7zip/C/*.h) $(wildcard vendor/7zip/CPP/7zip/Archive/Zip/*.h)
12		@mkdir -p $(@D)
13		$(CXX) $(CODEC_FLAGS) -c $< -o $@
14	
15	build/ps5/codecs/%.c.o: %.c $(wildcard vendor/7zip/C/*.h)
16		@mkdir -p $(@D)
17		$(CC) $(CODEC_FLAGS) -c $< -o $@
18	
19	# Clang's PS5 headers hide VAES declarations unless enabled globally; 7-Zip dispatches those functions at runtime.
20	build/ps5/codecs/vendor/7zip/C/AesOpt.c.o: CODEC_FLAGS += -include immintrin.h -include vaesintrin.h
21	
22	ps5-library.elf: $(OBJECTS) $(CODEC_OBJECTS)
23		$(CXX) -Wl,--gc-sections -o $@ $(OBJECTS) $(CODEC_OBJECTS) $(LIBS)
24		$(STRIP) --strip-all $@
25	
26	.PHONY: all
