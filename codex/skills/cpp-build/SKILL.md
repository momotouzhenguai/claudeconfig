---
name: cpp-build
description: "Use when C++ code fails to configure, compile, or link. Start from the first real compiler or linker error, fix one issue at a time, and verify with the smallest relevant build command."
---

# Linus C++ Build

Use this skill when a C++ build is broken.

## Workflow

1. Confirm the build path first:
   - `cmake -B build -S .`
   - `cmake --build build`
2. Read the first real compiler or linker error.
3. Fix one issue at a time.
4. Re-run the smallest relevant build or target.

## Common C++ build failures

- missing includes
- undefined references
- signature mismatches
- template instantiation errors
- incomplete types
- bad CMake target wiring

## Guidance

- Compile errors first, linker errors second, warnings third.
- Do not “fix” build failures by weakening the build configuration.
- Prefer targeted CMake or source fixes over broad rewrites.
