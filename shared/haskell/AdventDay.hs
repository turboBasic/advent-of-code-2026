-- | Input access for a solution run from its day directory (see shared/run.sh).
module AdventDay (inputLines) where

import System.Environment (getArgs)

-- | Lines of the input file: the first argument, else @inputs.txt@.
inputLines :: IO [String]
inputLines = do
  args <- getArgs
  lines <$> readFile (case args of (file : _) -> file; [] -> "inputs.txt")
