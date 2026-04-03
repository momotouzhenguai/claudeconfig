---
paths:
  - "**/*.cpp"
  - "**/*.hpp"
  - "**/*.cc"
  - "**/*.hh"
  - "**/*.cxx"
  - "**/*.h"
  - "**/CMakeLists.txt"
---

# C++ 安全

> 本文档扩展了 [common/security.md](../common/security.md)，增加了 C++ 特有的内容。
> 最低基线：**C++11**。

## 内存安全

- 绝不使用原始的 `new`/`delete` — 使用智能指针（C++11）
  - `std::unique_ptr`（C++11）/ `std::make_unique`（**C++14**）
  - `std::shared_ptr` / `std::make_shared`（C++11）
- 绝不使用 C 风格数组 — 使用 `std::array` 或 `std::vector`（C++11）
- 绝不使用 `malloc`/`free` — 使用 C++ 分配方式
- 除非绝对必要，避免使用 `reinterpret_cast`

## 缓冲区溢出

- 使用 `std::string` 而非 `char*`（C++11）
- 当安全性重要时，使用 `.at()` 进行边界检查访问（C++11）
- 绝不使用 `strcpy`、`strcat`、`sprintf`
- 格式化字符串：
  - **C++11**：`std::ostringstream` 或第三方 `{fmt}` 库
  - **C++20**：`std::format`（标准库原生支持）
  - **C++23**：`std::print`

## 未定义行为

- 始终初始化变量
- 避免有符号整数溢出
- 绝不解引用空指针或悬垂指针
- 在 CI 中使用消毒剂：
  ```bash
  cmake -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined" ..
  ```

## 静态分析

- 使用 **clang-tidy** 进行自动化检查（根据项目标准选择 `-std=`）：
  ```bash
  clang-tidy --checks='*' src/*.cpp -- -std=c++11
  ```
- 使用 **cppcheck** 进行额外分析：
  ```bash
  cppcheck --enable=all src/
  ```

## 参考

查看技能：`cpp-coding-standards` 以获取详细的安全指南。
