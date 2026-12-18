![Status](https://img.shields.io/badge/status-pre--beta-purple)

[![License: MIT](https://img.shields.io/badge/license-MIT-yellow)](LICENSE)


# FunC

A Fun rewrite of [noodcon0312/CodeFun](https://github.com/noodcon0312/CodeFun).


## Quick summary

**FunC** is an experimental, pre-beta rewrite of the CodeFun compiler, written in CodeFun itself. It aims to bring CodeFun's Python-like syntax and safety-focused design to a compiler implemented in the language it compiles. The current compiler emits **C11**, which is then built with GCC or Clang. The original CodeFun compiler remains the bootstrap compiler for now.

### Key Highlights

* **Memory model:** Ownership, moves, and borrowing (`&T` / `&mut T`) are part of the language design. There is no garbage collector; references cannot be stored inside structs or lists.
* **Safety and sandboxing:** The project is designed around whole-program checks, runtime bounds and integer-overflow checks, resource limits, and explicit `permit` plus `--allow` gates for file I/O and C FFI.
* **Language features:** The intended language includes monomorphized generics and static traits, as well as threads (`spawn` / `join`), channels, and multi-core `async` / `await`. **The FunC compiler does not support all of these yet.**
* **Build path:** FunC emits C11 and uses GCC or Clang for native builds. See the [CodeFun language specification](https://github.com/noodcon0312/CodeFun/blob/main/SPEC.md) and the [MIT license](LICENSE).

### Trade-offs vs. Rust

* **Pros:** A smaller language surface, readable C11 output, and built-in permission and resource controls.
* **Cons:** Pre-beta instability, incomplete feature support, and runtime checks for integer overflow.


# Use

## Windows

1. Install [MSYS2](https://www.msys2.org/).
2. Open the **MSYS2 MINGW64** terminal and install the build tools:

   ```sh
   pacman -S --needed make mingw-w64-x86_64-gcc
   ```

3. Clone the repository and enter its folder:

   ```sh
   git clone https://github.com/noodcon0312/CodeFun.git
   cd CodeFun
   ```

4. Build the original compiler and bootstrap the FunC compiler:

   ```sh
   make clean
   make
   make selfhost-stage2
   ```

5. Use the FunC CLI adapter from the MINGW64 terminal. Replace `path/to/program.fun` with your source file:

   ```sh
   sh selfhost/func-cli.sh check path/to/program.fun
   sh selfhost/func-cli.sh run path/to/program.fun
   sh selfhost/func-cli.sh build path/to/program.fun -o program.exe
   ```

## macOS & Linux

1. Install `make` and a C compiler. Use GCC or Clang on Linux; on macOS, install Apple's command-line tools with `xcode-select --install`.
2. Clone the repository and enter its folder:

   ```sh
   git clone https://github.com/noodcon0312/CodeFun.git
   cd CodeFun
   ```

3. Build the original compiler and bootstrap the FunC compiler:

   ```sh
   make clean
   make
   make selfhost-stage2
   ```

4. Check, run, or build a FunC program:

   ```sh
   ./selfhost/func-cli.sh check path/to/program.fun
   ./selfhost/func-cli.sh run path/to/program.fun
   ./selfhost/func-cli.sh build path/to/program.fun -o program
   ```

The CLI adapter is a temporary compatibility layer around the prototype's fixed `in/` and `out/` paths. The compiler itself does not yet have a complete, standalone command-line interface. Native `run` and `build` commands also require a working C compiler.


# Missing vs. CodeFun

* FunC is still a partial compiler port, not a drop-in replacement for the original CodeFun compiler.
* Async/await, threads, and channels are not implemented in FunC yet.
* C FFI and external declarations are not fully supported by the FunC compiler.
* Borrow and lifetime checking is incomplete, so some invalid programs accepted by the original compiler may not be rejected yet.
* Diagnostics, resource-limit behavior, and large-program performance still differ from the original compiler.
* The existing suites have not passed under FunC. In the latest recorded run, the run tests reported 76 passed / 44 failed, security tests 103 passed / 72 failed, and regressions 6 passed / 6 failed.
* Bootstrapping still depends on the original C compiler, and the generated C still needs GCC or Clang to produce native executables.


# License

MIT. See [LICENSE](LICENSE).
