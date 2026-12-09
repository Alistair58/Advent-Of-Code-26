import Data.List

data Btn a = Val a | Mul a | Div a | Rep a a | Oct | Bck deriving (Eq,Ord)

app (Val x) acc = 10*acc + x
app (Mul x) acc = (*) x acc
app (Div x) acc = acc `div` x
app (Rep x y) acc = read $ (\c -> if [c]==show x then head (show y) else c) <$> show acc 
app Oct 0 = 0
app Oct acc = 10 * app Oct (acc `div` 8) + acc `mod` 8
app Bck acc = acc `div` 10 

parse (x:'-':'>':y) = Rep (read [x]) (read y)
parse ('*':x) = Mul (read x)
parse ('/':x) = Div (read x)
parse "oct" = Oct
parse "bksp" = Bck
parse x = Val (read x)

perms _ [] = []
perms 1 (x:xs) = [[x]] ++ perms 1 xs
perms n (x:xs) = rmDup $ (concatMap (\ys -> permutations (x:ys)) (perms (n-1) (x:xs)) ++ perms n xs)

rmDup xs = map head $ group $ sort xs

step xs ops = let xs' = (rmDup $ filter (\x -> x<10000) $ app <$> ops <*> xs) in (xs',xs==xs')

solve xs ops = case step xs ops of 
    (xs',False) -> solve xs' ops 
    (xs',True)  -> xs'

main = readFile "day5.txt" >>= \d -> print.sum $ solve [0] $ parse <$> (words $ filter (\c -> not $ c `elem` "[]") d)

-- Idea:
-- Keep a list of all current numbers <10000
-- At each time step, operate on all of them
-- If we have the same numbers, we are done