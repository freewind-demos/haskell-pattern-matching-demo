-- Haskell 模式匹配演示
-- 展示各种模式匹配技术

-- 基本递归
fibonacci :: Int -> Int
fibonacci 0 = 0
fibonacci 1 = 1
fibonacci n = fibonacci (n - 1) + fibonacci (n - 2)

-- 列表模式匹配
sumList :: [Int] -> Int
sumList [] = 0
sumList (x:xs) = x + sumList xs

-- Tuple 模式匹配
addTuples :: (Int, Int) -> (Int, Int) -> (Int, Int)
addTuples (x1, y1) (x2, y2) = (x1 + x2, y1 + y2)

-- As 模式 (给整个模式起别名)
firstAndRest :: [a] -> (a, [a])
firstAndRest all@(x:xs) = (x, xs)

-- 通配符模式
describeList :: [a] -> String
describeList [] = "空列表"
describeList [_] = "单元素列表"
describeList [_, _] = "两元素列表"
describeList (_:_) = "多元素列表"

-- 嵌套模式
nestedMatch :: Maybe [Int] -> String
nestedMatch Nothing = "Nothing"
nestedMatch (Just []) = "空列表"
nestedMatch (Just [x]) = "单元素列表: " ++ show x
nestedMatch (Just (x:y:rest)) = "至少两个元素: " ++ show x ++ ", " ++ show y

-- Guard 模式
gradeScore :: Int -> String
gradeScore score
    | score >= 90 = "A - 优秀"
    | score >= 80 = "B - 良好"
    | score >= 70 = "C - 中等"
    | score >= 60 = "D - 及格"
    | otherwise = "F - 不及格"

-- 记录模式匹配
data Point = Point { x :: Double, y :: Double } deriving (Show)

distanceFromOrigin :: Point -> Double
distanceFromOrigin (Point x y) = sqrt (x * x + y * y)

-- 二叉树类型
data Tree a = Empty | Node a (Tree a) (Tree a) deriving (Show)

treeSize :: Tree a -> Int
treeSize Empty = 0
treeSize (Node _ left right) = 1 + treeSize left + treeSize right

main :: IO ()
main = do
    -- 基本递归
    putStrLn "=== 基本递归 (Fibonacci) ==="
    putStrLn $ "fibonacci 0 = " ++ show (fibonacci 0)
    putStrLn $ "fibonacci 1 = " ++ show (fibonacci 1)
    putStrLn $ "fibonacci 5 = " ++ show (fibonacci 5)
    putStrLn $ "fibonacci 10 = " ++ show (fibonacci 10)

    -- 列表模式匹配
    putStrLn "\n=== 列表模式匹配 ==="
    putStrLn $ "sumList [1,2,3,4,5] = " ++ show (sumList [1,2,3,4,5])
    putStrLn $ "sumList [] = " ++ show (sumList [])

    -- Tuple 模式匹配
    putStrLn "\n=== Tuple 模式匹配 ==="
    let result = addTuples (1, 2) (3, 4)
    putStrLn $ "addTuples (1,2) (3,4) = " ++ show result

    -- As 模式
    putStrLn "\n=== As 模式 ==="
    let (first, rest) = firstAndRest [1,2,3,4,5]
    putStrLn $ "firstAndRest [1,2,3,4,5] = (" ++ show first ++ ", " ++ show rest ++ ")"

    -- 通配符模式
    putStrLn "\n=== 通配符模式 ==="
    putStrLn $ "describeList [] = " ++ describeList []
    putStrLn $ "describeList [1] = " ++ describeList [1]
    putStrLn $ "describeList [1,2] = " ++ describeList [1,2]
    putStrLn $ "describeList [1,2,3] = " ++ describeList [1,2,3]

    -- 嵌套模式
    putStrLn "\n=== 嵌套模式 ==="
    putStrLn $ "nestedMatch Nothing = " ++ nestedMatch Nothing
    putStrLn $ "nestedMatch (Just []) = " ++ nestedMatch (Just [])
    putStrLn $ "nestedMatch (Just [1]) = " ++ nestedMatch (Just [1])
    putStrLn $ "nestedMatch (Just [1,2,3]) = " ++ nestedMatch (Just [1,2,3])

    -- Guard 模式
    putStrLn "\n=== Guard 模式 ==="
    putStrLn $ "gradeScore 95 = " ++ gradeScore 95
    putStrLn $ "gradeScore 85 = " ++ gradeScore 85
    putStrLn $ "gradeScore 75 = " ++ gradeScore 75
    putStrLn $ "gradeScore 65 = " ++ gradeScore 65
    putStrLn $ "gradeScore 55 = " ++ gradeScore 55

    -- 记录模式匹配
    putStrLn "\n=== 记录模式匹配 ==="
    let point = Point 3 4
    putStrLn $ "distanceFromOrigin (Point 3 4) = " ++ show (distanceFromOrigin point)

    -- 二叉树模式匹配
    putStrLn "\n=== 二叉树模式匹配 ==="
    let sampleTree = Node 1 (Node 2 Empty Empty) (Node 3 Empty Empty)
    putStrLn $ "treeSize sampleTree = " ++ show (treeSize sampleTree)

    putStrLn "\n模式匹配演示完成!"
