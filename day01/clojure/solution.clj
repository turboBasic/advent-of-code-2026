(ns solution
  (:require [clojure.java.io :as io]
            [dev.turbobasic.aoc.advent-day :refer [advent-day]]))

(defn product-of-most-common [input-lines]
  (->> input-lines
       (map parse-long)
       frequencies
       (sort-by (fn [[id count]] [(- count) id]))
       (take 3)
       (map first)
       (reduce *' 1)))

(defn product-of-least-common [input-lines]
  (->> input-lines
       (map parse-long)
       frequencies
       (sort-by (fn [[id count]] [count id]))
       (take 3)
       (map first)
       (reduce *' 1)))

(defn -main [& args]
  (let [solution-resource (io/resource "solution.clj")
        day (advent-day solution-resource args)]
    (println "answer 1:" (product-of-most-common (:input-lines day)))
    (println "answer 2:" (product-of-least-common (:input-lines day)))))
