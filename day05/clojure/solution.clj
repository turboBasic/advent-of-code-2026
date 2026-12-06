(ns solution
  (:require [clojure.java.io :as io]
            [clojure.string :as str]
            [dev.turbobasic.aoc.advent-day :refer [advent-day]]))

(defn parse-button
  "Turns a button label such as `[*9]` into a function from the displayed value to the next one."
  [label]
  (let [body (subs label 1 (dec (count label)))]
    (case body
      "oct" #(parse-long (Long/toOctalString %))
      "bksp" #(quot % 10)
      (if-let [[_ from to] (re-matches #"(\d+)->(\d+)" body)]
        #(parse-long (str/replace (str %) from to))
        (let [n (parse-long (subs body (if (#{\* \/} (first body)) 1 0)))]
          (case (first body)
            \* #(* % n)
            \/ #(quot % n)
            #(parse-long (str % n))))))))

(defn- step-fn [buttons keep?]
  (let [fs (map parse-button buttons)]
    (fn [seen] (into seen (filter keep?) (for [v seen f fs] (f v))))))

(defn reachable-sum
  "Sum of the distinct values reachable from 0 within `presses` button presses."
  [buttons presses]
  (reduce + (nth (iterate (step-fn buttons any?) #{0}) presses)))

(def display-limit 10000)

(defn capped-reachable-sum
  "Sum of the distinct values reachable from 0 with any number of presses. A button
  whose result needs more than four digits does nothing, so those results are dropped."
  [buttons]
  (let [step (step-fn buttons #(< % display-limit))]
    (reduce + (reduce (fn [seen _] (let [next (step seen)] (if (= next seen) (reduced seen) next)))
                      #{0}
                      (range)))))

(defn -main [& args]
  (let [solution-resource (io/resource "solution.clj")
        day (advent-day solution-resource args)
        buttons (re-seq #"\[[^\]]+\]" (str/join " " (:input-lines day)))]
    (println "answer 1:" (reachable-sum buttons 3))
    (println "answer 2:" (capped-reachable-sum buttons))))
