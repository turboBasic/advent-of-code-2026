(ns solution-test
  (:require [clojure.test :refer [deftest is]]
            [solution :as solution]))

(def example-input
  ["57" "57" "55" "57" "76" "78" "57" "45" "43" "78" "43"
   "76" "43" "78" "57" "45" "57" "76" "43" "43" "76"])

(deftest computes-the-three-most-common-ids
  (is (= 186276 (solution/product-of-most-common example-input))))

(deftest computes-the-three-least-common-ids
  (is (= 193050 (solution/product-of-least-common example-input))))
