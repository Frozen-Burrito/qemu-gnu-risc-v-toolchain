FROM ubuntu:latest

RUN apt-get update &&  apt-get install --yes gcc-riscv64-linux-gnu make cmake qemu-user-static && apt-get clean all
