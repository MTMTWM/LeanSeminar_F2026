import Mathlib

/-!
# Lean 4 Seminar — Getting Started with Mathlib

This file demonstrates how to write basic mathematics in Lean 4 using Mathlib.

## Topics covered
- Basic `#check` and `#eval` commands
- Simple theorem proving with `decide`, `norm_num`, and `ring`
- Working with natural numbers and integers
- Using `simp` and `linarith`
-/

-- ============================================================
-- 1. Exploring types and terms
-- ============================================================

/-- The type of natural numbers. -/
#check ℕ

/-- The type of integers. -/
#check ℤ

/-- The type of real numbers (provided by Mathlib). -/
#check ℝ

/-- Evaluate a simple arithmetic expression. -/
#eval 2 + 3 * 7   -- expected output: 23

-- ============================================================
-- 2. Simple propositions decided automatically
-- ============================================================

/-- Two plus two equals four. -/
theorem two_add_two : 2 + 2 = 4 := by decide

/-- There are more than zero even numbers below 10. -/
theorem pos_even_count : 0 < (Finset.filter (· % 2 = 0) (Finset.range 10)).card := by decide

-- ============================================================
-- 3. Arithmetic proofs with `norm_num`
-- ============================================================

/-- 100 is divisible by 4. -/
theorem hundred_div_four : (4 : ℤ) ∣ 100 := by norm_num

/-- The square root of 9 is 3 (as natural numbers). -/
theorem sqrt_nine : Nat.sqrt 9 = 3 := by native_decide

-- ============================================================
-- 4. Algebraic identities with `ring`
-- ============================================================

/-- The difference of squares identity. -/
theorem diff_of_squares (a b : ℝ) : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by ring

/-- Expanding a perfect square. -/
theorem perfect_square (x : ℝ) : (x + 1) ^ 2 = x ^ 2 + 2 * x + 1 := by ring

-- ============================================================
-- 5. Inequalities with `linarith`
-- ============================================================

/-- A basic linear inequality. -/
theorem simple_ineq (n : ℝ) (h : n > 0) : 2 * n > n := by linarith

/-- Sum of two positive numbers is positive. -/
theorem sum_pos (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : 0 < a + b := by linarith

-- ============================================================
-- 6. Your first induction proof
-- ============================================================

/-- The sum of the first n natural numbers equals n * (n + 1) / 2.
    Here we prove it for `2 * (∑ i ∈ Finset.range (n+1), i) = n * (n+1)`. -/
theorem sum_range (n : ℕ) :
    2 * ∑ i ∈ Finset.range (n + 1), i = n * (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    ring_nf
    linarith
