import Data.List
main = readFile "day2.txt" >>= \d -> print.snd.foldl (\(p,s) x  -> (x,s+(if x-p <= 0 then x-p+6 else x-p))) (0,0) $
    sortBy (flip compare) ((\c -> snd.head.filter (((==)c).fst) $ zip "roygbv" (6:[1..5])) <$> d)