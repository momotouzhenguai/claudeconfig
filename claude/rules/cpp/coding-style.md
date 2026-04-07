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

# C++ 编码风格

> 本文档基于 [common/coding-style.md](../common/coding-style.md) 扩展了 C++ 特定内容。
> 最低基线：**C++11**。所有特性标注最低版本要求。

## C++ 核心特性（按版本）

### C++11（所有项目可用）

- 优先使用 `auto` 推断类型（迭代器、复杂模板类型等场景必须用）
- `nullptr` 替代 `NULL` 或 `0`
- `enum class` 替代裸 `enum`
- `override` / `final` 显式标注虚函数
- `constexpr` 定义编译时常量
- 范围 for：`for (const auto& item : container)`
- 右值引用与移动语义：`std::move`、移动构造/赋值
- Lambda 表达式
- `std::unique_ptr` / `std::shared_ptr` 替代裸 `new`/`delete`
- `std::array`、`std::unordered_map`、`std::unordered_set`
- `std::function`、`std::bind`
- 初始化列表：`std::vector<int> v = {1, 2, 3};`
- `= default` / `= delete` 控制特殊成员函数
- 变参模板（variadic templates）
- `static_assert` 编译期断言
- `std::thread`、`std::mutex`、`std::condition_variable`（多线程基础）

### C++14

- `std::make_unique`（C++11 需要手动 `std::unique_ptr<T>(new T(...))`）
- 泛型 lambda：`[](auto x) { ... }`
- `constexpr` 放宽限制（可含循环、分支）
- `std::exchange`

### C++17

- 结构化绑定：`auto [key, value] = map_entry;`
- `std::optional`（可能不存在的值）
- `std::variant`（类型安全联合体）
- `std::string_view`（非拥有字符串视图）
- `std::filesystem`
- `if constexpr`（编译期分支）
- 折叠表达式（fold expressions）
- `std::any`

### C++20

- Concepts：`template <std::integral T>`
- Ranges：`views::filter | views::transform`
- Coroutines（`co_await` / `co_yield`）
- `std::format`（替代 `sprintf`/`snprintf`）
- 三路比较运算符 `<=>`（spaceship operator）
- `std::span`（非拥有序列视图）
- Modules（`import`）

### C++23

- `std::expected`（替代异常的错误处理）
- `std::print`（类型安全的格式化输出）
- `std::flat_map` / `std::flat_set`
- 显式 `this` 参数（deducing this）

## 资源管理

- **处处使用 RAII** — 避免手动 `new`/`delete`
- C++11：`std::unique_ptr<T>(new T(...))` 或自行实现 `make_unique`
- C++14+：`std::make_unique<T>(...)`
- 仅在确实需要共享所有权时使用 `std::shared_ptr`（C++11 起可用）

## 命名约定

- 类型/类：`PascalCase`
- 函数/方法：`snake_case` 或 `camelCase`（遵循项目约定）
- 常量：`kPascalCase` 或 `UPPER_SNAKE_CASE`
- 命名空间：`lowercase`
- 成员变量：`snake_case_`（尾随下划线）或 `m_` 前缀

## 格式化

- 使用 **clang-format** — 避免风格争论
- 提交前运行 `clang-format -i <file>`

## 版本感知规则

生成代码时**必须**确认项目的 C++ 标准（检查 `CMakeLists.txt` 中的 `CMAKE_CXX_STANDARD` 或编译选项）。不得使用超出项目标准的特性。例如：
- C++11 项目中不得使用 `std::optional`、结构化绑定、`std::string_view`
- C++14 项目中不得使用 `std::make_unique`（仅 C++14+）
- C++17 以下项目不得使用 `if constexpr`、折叠表达式

## 参考

有关全面的 C++ 编码标准和指南，请参阅技能：`cpp-coding-standards`。
