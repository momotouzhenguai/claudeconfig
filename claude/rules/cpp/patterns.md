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

# C++ 模式

> 本文档基于 [common/patterns.md](../common/patterns.md) 扩展了 C++ 特定内容。
> 最低基线：**C++11**。每个模式标注最低版本要求。

## RAII — 资源获取即初始化（C++11）

将资源生命周期与对象生命周期绑定：

```cpp
class FileHandle {
public:
    explicit FileHandle(const std::string& path)
        : file_(std::fopen(path.c_str(), "r")) {}
    ~FileHandle() { if (file_) std::fclose(file_); }
    FileHandle(const FileHandle&) = delete;
    FileHandle& operator=(const FileHandle&) = delete;
private:
    std::FILE* file_;
};
```

## 三五法则/零法则（C++11）

- **零法则**：优先使用不需要自定义析构函数、拷贝/移动构造函数或赋值运算符的类。
- **五法则**：如果你定义了析构函数、拷贝构造函数、拷贝赋值运算符、移动构造函数或移动赋值运算符中的任何一个，那么就需要定义全部五个。

## 值语义（C++11）

- 按值传递小型/平凡类型。
- 按 `const&` 传递大型类型。
- 按值返回（依赖 RVO/NRVO）。
- 对于接收后即被消耗的参数，使用移动语义（`std::move`）。

## 智能指针（C++11）

- `std::unique_ptr` 独占所有权（C++11）
- `std::shared_ptr` 共享所有权（C++11）
- `std::make_unique`（**C++14**）— C++11 中需手动 `std::unique_ptr<T>(new T(...))`
- `std::make_shared`（C++11）

## 类型擦除与回调（C++11）

- `std::function` 存储可调用对象
- Lambda 表达式：`[capture](params) -> ret { body }`
- 泛型 lambda（**C++14**）：`[](auto x) { ... }`

## 并发基础（C++11）

- `std::thread`、`std::mutex`、`std::condition_variable`
- `std::lock_guard`、`std::unique_lock`
- `std::atomic`、`std::atomic_flag`
- `std::async`、`std::future` / `std::promise`
- `std::call_once`（单次初始化）

## 类型安全容器（C++11）

- `std::array<T, N>` 替代 C 数组
- `std::vector<T>` 替代动态数组
- `std::unordered_map` / `std::unordered_set` 哈希容器

## 编译期计算

- `constexpr` 函数和变量（C++11，限制较多）
- `constexpr` 放宽：可含循环、分支（**C++14**）
- `if constexpr`：编译期分支（**C++17**）
- `consteval`：强制编译期执行（**C++20**）

## 可选值与错误处理

`std::optional`（**C++17**）：表示可能不存在的值

```cpp
// C++17
std::optional<int> find_user(const std::string& name);
auto result = find_user("alice");
if (result) { use(result.value()); }
```

`std::expected`（**C++23**）：类型安全的错误处理

```cpp
// C++23
std::expected<int, Error> parse(std::string_view input);
auto result = parse("42");
if (result) { use(result.value()); }
else { handle(result.error()); }
```

C++11 替代方案：

```cpp
// C++11：用返回码 + 输出参数
bool find_user(const std::string& name, int& out_id);
```

## 参考

有关全面的 C++ 模式和反模式，请参阅技能：`cpp-coding-standards`。
