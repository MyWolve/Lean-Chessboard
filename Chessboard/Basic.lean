/-
Copyright (c) 2026 to be inserted here
Authors: MyWolve, inspired by Jeremy Avigad

The mutilated chessboard problem (Lean 4).

Consider an eight-by-eight chessboard and a set of tiles with the property that each tile
can cover exactly two adjacent chessboard squares. Remove the bottom left and top right corners.
The *mutilated chessboard problem* asks whether it is possible to cover the remaining squares with
non-overlapping tiles.
-/
import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Basic
/- definitions -/

def Chessboard := ZMod 8 × ZMod 8

instance : Fintype Chessboard := by unfold chessboard; apply_instance

def Mutilated : Finset Chessboard := univ \ {(0, 0), (7, 7)}
