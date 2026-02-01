# QEMU + GNU RISC-V toolchain image

This image is based on ubuntu:latest, and it provides the following tools:

- gcc-riscv64-linux-gnu
- make
- cmake
- qemu-user-static

It's intended for simple RISC-V cross-compilation tests in GH actions. For example,
it is useful to test RISC-V Vector programs with different VLENs.

Note that this image uses qemu-user-static, not qemu-system. It only supports linux 
binary emulation.

## Use in a workflow

```yml
container:
  image: ghcr.io/frozen-burrito/qemu-rv-toolchain:<TAG>
  credentials:
    username: ${{ github.actor }}
    password: ${{ secrets.GITHUB_TOKEN }}
```

