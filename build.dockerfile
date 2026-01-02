FROM ubuntu:24.04

# Install build dependencies
RUN apt-get update -q \
  && DEBIAN_FRONTEND=noninteractive apt-get install -qy build-essential git iasl gcc-mingw-w64-x86-64 libefivar-dev \
  && apt-get clean \
  && rm -rf /var/lib/apt

# Install GNU-EFI
RUN git clone https://git.code.sf.net/p/gnu-efi/code gnu-efi
RUN make -C gnu-efi -j $(nproc)
