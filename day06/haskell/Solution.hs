module Solution (Graph, parse, centre, locate, main) where

import AdventDay (inputLines)
import Data.List (foldl', minimumBy)
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map
import Data.Ord (comparing)
import Data.Set (Set)
import qualified Data.Set as Set

type Graph = Map Int (Set Int)

-- | Undirected adjacency map from lines like @5-7,6,2@.
parse :: [String] -> Graph
parse ls =
  Map.fromListWith
    Set.union
    [ edge
    | l <- ls,
      let (from, _ : tos) = break (== '-') l,
      to <- words (map (\c -> if c == ',' then ' ' else c) tos),
      edge <- [(read from, Set.singleton (read to)), (read to, Set.singleton (read from))]
    ]

-- | Breadth-first distance from the start light to every light.
distances :: Graph -> Int -> Map Int Int
distances graph start = go (Map.singleton start 0) [start] 0
  where
    go seen [] _ = seen
    go seen frontier d = go seen' next (d + 1)
      where
        (seen', next) = foldl' visit (seen, []) [n | v <- frontier, n <- Set.toList (graph Map.! v)]
        visit (m, acc) n
          | Map.member n m = (m, acc)
          | otherwise = (Map.insert n (d + 1) m, n : acc)

-- | The light with the smallest farthest distance. In a square grid the farthest
-- light is always a corner, and the corners are the lights with two neighbours.
centre :: Graph -> Int
centre graph = fst (minimumBy (comparing snd) [(v, eccentricity v) | v <- Map.keys graph])
  where
    corners = [v | (v, ns) <- Map.toList graph, Set.size ns == 2]
    fromCorners = map (distances graph) corners
    eccentricity v = maximum [m Map.! v | m <- fromCorners]

-- | First element, or the given error when there is none.
first :: String -> [a] -> a
first _ (x : _) = x
first msg [] = error msg

-- | Grid coordinates of every light in an arbitrary orientation. Two adjacent
-- corners A and B give x + y = dist A and (n - 1 - x) + y = dist B.
gridCoordinates :: Graph -> Map Int (Int, Int)
gridCoordinates graph = Map.mapWithKey place fromA
  where
    side = round (sqrt (fromIntegral (Map.size graph) :: Double)) :: Int
    a = first "no corner" [v | (v, ns) <- Map.toList graph, Set.size ns == 2]
    fromA = distances graph a
    b = first "no adjacent corner" [v | (v, d) <- Map.toList fromA, d == side - 1, Set.size (graph Map.! v) == 2]
    fromB = distances graph b
    place v da = ((da - fromB Map.! v + side - 1) `div` 2, (da + fromB Map.! v - side + 1) `div` 2)

-- | Coordinates of a light once the grid is rotated/flipped and shifted so each
-- anchor (id, position) sits at its required position.
locate :: Graph -> [(Int, (Int, Int))] -> Int -> (Int, Int)
locate graph anchors target = first "anchors fit no orientation" [at t | t <- transforms, fits t]
  where
    coords = gridCoordinates graph
    transforms =
      [ \(x, y) -> let (p, q) = if swap then (y, x) else (x, y) in (sx * p, sy * q)
      | swap <- [False, True],
        sx <- [1, -1],
        sy <- [1, -1]
      ]
    shifted t = let (id0, (wx, wy)) = first "no anchors" anchors; (x, y) = t (coords Map.! id0) in \v -> let (vx, vy) = t (coords Map.! v) in (vx - x + wx, vy - y + wy)
    fits t = all (\(i, pos) -> shifted t i == pos) anchors
    at t = shifted t target

main :: IO ()
main = do
  ls <- inputLines
  let graph = parse ls
  putStrLn $ "answer 1: " ++ show (centre graph)
  putStrLn $ "answer 2: " ++ show (locate graph [(1, (47, 30)), (2, (29, 59)), (3, (56, 35))] 2026)
