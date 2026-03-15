# Haskell 模式匹配演示

## 启动和使用

```bash
ghc -o pattern_matching Main.hs
./pattern_matching
```

或直接运行：

```bash
runhaskell Main.hs
```

## 代码说明

### 基本模式匹配
```haskell
fibonacci :: Int -> Int
fibonacci 0 = 0
fibonacci 1 = 1
fibonacci n = fibonacci (n - 1) + fibonacci (n - 2)
```
- 每个等式是一个模式分支

### 列表模式匹配
```haskell
sumList :: [Int] -> Int
sumList [] = 0
sumList (x:xs) = x + sumList xs
```
- `[]` 匹配空列表
- `(x:xs)` 匹配非空列表，`x` 是头部，`xs` 是尾部

### Tuple 模式匹配
```haskell
addTuples (x1, y1) (x2, y2) = (x1 + x2, y1 + y2)
```
- 直接解构元组

### As 模式
```haskell
firstAndRest all@(x:xs) = (x, xs)
```
- `@` 给整个模式起别名

### 通配符模式
```haskell
describeList [_] = "单元素列表"
describeList (_:_) = "多元素列表"
```
- `_` 忽略不需要的值

### Guard 模式
```haskell
gradeScore score
    | score >= 90 = "A"
    | otherwise = "其他"
```
- 使用布尔表达式

## 简介

模式匹配是 Haskell 最强大的特性之一，允许你以声明式的方式解构数据。
