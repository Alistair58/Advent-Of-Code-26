import qualified Data.Map as M
import GHC.Exts


main = readFile "day1.txt" >>= 
    \d -> let m = (foldr (\x -> M.insertWith (+) x 1) M.empty $ read <$> lines d) in 
    print $ foldr (*) 1 $ take 3 $ sortWith (\k -> Down $ M.lookup k m) (M.keys m)