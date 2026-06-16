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
open Finset

/- definitions -/

def Chessboard := ZMod 8 × ZMod 8

instance : Fintype Chessboard := by unfold Chessboard; infer_instance
instance : DecidableEq Chessboard := by unfold Chessboard; infer_instance

def mutilated : Finset Chessboard := univ \ {(0,0), (7,7)}

def right (u : Chessboard) := (u.1 + 1, u.2)
def left (u : Chessboard) := (u.1 - 1, u.2)
def up (u : Chessboard) := (u.1,u.2+1)
def down (u : Chessboard) := (u.1,u.2-1)

inductive domino
| horizontal : Chessboard → domino
| vertical : Chessboard → domino
deriving DecidableEq

open domino

def squares : domino → Finset Chessboard
| (horizontal u) => {u, right u}
| (vertical u) => {u, up u}

def white (p : Chessboard) : Prop := Even (p.1.val + p.2.val)

instance : DecidablePred white := by intro; unfold white; infer_instance

abbrev white_squares : Finset Chessboard := filter white univ
