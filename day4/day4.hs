import qualified Data.Map as M

f s = aux 1 0 M.empty s
 where
  aux l _ m [] = l
  aux l i m (c:cs)
    | c == '?' || c' == Nothing || c' == Just c
      = aux l (i+1) (if c=='?' then m else m') cs
    | otherwise 
     = aux (l+1) 0 M.empty s
     where c'= M.lookup ((i-1) `mod` l) m
           m'= M.insert ((i-1) `mod` l) c m

main = readFile "day4.txt" >>= 
   \d -> print.f.mconcat $ lines d
