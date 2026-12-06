module Main (main) where

import Control.Monad (unless)
import Solution (centre, locate, parse)
import System.Exit (exitFailure)

example :: [String]
example = ["7-8", "6-9,8", "1-4,6", "5-7,6,2", "9-2,4", "3-1", "8-3"]

main :: IO ()
main = do
  let actual = centre (parse example)
  unless (actual == 6) $ do
    putStrLn $ "example: expected 6, got " ++ show actual
    exitFailure
  let located = locate (parse example) [(1, (11, 20)), (2, (10, 22)), (3, (12, 20))] 7
  unless (located == (12, 22)) $ do
    putStrLn $ "example part 2: expected (12,22), got " ++ show located
    exitFailure
  putStrLn "OK"
