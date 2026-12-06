(ns solution-test
  (:require [clojure.test :refer [deftest is]]
            [solution :as solution]))

(def example-buttons ["[9]" "[*9]" "[/2]" "[1->9]" "[oct]" "[bksp]"])

(deftest sums-values-reachable-in-three-presses
  (is (= 4268 (solution/reachable-sum example-buttons 3))))

(deftest sums-all-values-reachable-within-four-digits
  (is (= 35332647 (solution/capped-reachable-sum example-buttons))))

(deftest applies-each-button-as-described
  (let [press (fn [label v] ((solution/parse-button label) v))]
    (is (= 1353 (press "[*11]" 123)))
    (is (= 16 (press "[/7]" 118)))
    (is (= 808 (press "[1->8]" 101)))
    (is (= 8 (press "[0->8]" 0)))
    (is (= 173 (press "[oct]" 123)))
    (is (= 0 (press "[bksp]" 6)))
    (is (= 33 (press "[3]" 3)))
    (is (= 3 (press "[3]" 0)))))
