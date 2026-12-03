(ns dev.turbobasic.aoc.advent-day
  (:import [java.nio.charset StandardCharsets]
           [java.nio.file Files Path Paths]))

(def default-input-file-name "inputs.txt")

(defrecord AdventDay [day-dir number input-file input-lines])

(defn advent-day [solution-resource args]
  (let [solution-path (Path/of (.toURI solution-resource))
        day-dir (-> solution-path .getParent .getParent)
        day-name (str (.getFileName day-dir))
        day-number (some-> (re-matches #"day(\d+)" day-name)
                           second
                           parse-long)
        input-name (or (first args) default-input-file-name)
        input-path (Paths/get input-name (make-array String 0))
        resolved-input-path (if (.isAbsolute input-path)
                             input-path
                             (.resolve day-dir input-path))
        normalized-input-path (.normalize resolved-input-path)
        input-lines (Files/readAllLines normalized-input-path StandardCharsets/UTF_8)]
    (when-not day-number
      (throw (ex-info (str "Not a day directory: " day-name) {:day-dir day-dir})))
    (->AdventDay day-dir day-number normalized-input-path input-lines)))
