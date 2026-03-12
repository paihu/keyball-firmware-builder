FROM python:3.7
RUN --mount=type=cache,target=/var/cache/,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt update \
    && apt install -yqq git vim less \
    && apt install -yqq avrdude dfu-util dfu-programmer gcc-avr gcc-arm-none-eabi avr-libc
RUN git clone https://github.com/qmk/qmk_firmware.git --depth 1 --recurse-submodules --shallow-submodules -b 0.22.14 qmk && cd qmk && rm -rf keyboards/*
RUN git clone https://github.com/Yowkees/keyball.git --depth 1 keyball && mv keyball/qmk_firmware/keyboards/keyball qmk/keyboards/ && rm -rf keyball
RUN cd qmk && pip install qmk && pip install -r requirements.txt
RUN cd qmk/keyboards && ln -s ../../keyball/qmk_firmware/keyboards/keyball keyball && cd keyball
RUN sed -i -E "s/static const char BL = ([^;]+);.+$/#define BL \1/" qmk/keyboards/keyball/lib/keyball/keyball.c
WORKDIR /qmk
CMD /bin/bash

