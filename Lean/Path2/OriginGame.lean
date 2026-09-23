import Path2.OriginArena

/-!
Global game layer for the PATH2 origin-tagged arena.

The local projection theorems in OriginArena are turned here into actual total
Büchi arenas.  We first prove the easy direction: a positional Accept win in
PATH1's shared finite-vertex arena lifts to a positional Accept win in the
origin-tagged arena.  The reverse direction uses explicit history memory and is
proved in the next block.
-/

namespace Path2
namespace OriginGame

open ATLExecutable ACGExecutableTransition ACGFiniteMoves
open OriginArena OriginArena.Projection

variable {P Agt S : Type}
variable (C : CGS P Agt S)
variable (p : Program P (CoalitionCode Agt))
variable [Fintype Agt] [DecidableEq Agt] [Fintype S] [DecidableEq S]

abbrev SharedVertex := ACGFiniteArena.Vertex C p
abbrev OVertex (letter : S → P → Bool) :=
  {v : OriginArena.Vertex C p // OriginArena.Valid C p letter v}

def sharedArena (letter : S → P → Bool) : Arena (SharedVertex C p) where
  V_acc := fun v => ACGFiniteArena.ownerAcc C p v = true
  V_rej := fun v => ACGFiniteArena.ownerAcc C p v = false
  partition := by
    intro v
    cases h : ACGFiniteArena.ownerAcc C p v <;> simp [h]
  E := fun v w => w ∈ ACGFiniteArena.successors C p letter v
  total := ACGFiniteArena.successors_nonempty C p letter

def sharedBuchi (v : SharedVertex C p) : Prop :=
  ACGFiniteArena.buchiBit C p v = true

def sharedGame (letter : S → P → Bool) : Game (SharedVertex C p) :=
  buchiGame (sharedArena C p letter) (sharedBuchi C p)

def originArena (letter : S → P → Bool) : Arena (OVertex C p letter) where
  V_acc := fun v => OriginArena.ownerAcc C p v.val = true
  V_rej := fun v => OriginArena.ownerAcc C p v.val = false
  partition := by
    intro v
    cases h : OriginArena.ownerAcc C p v.val <;> simp [h]
  E := fun v w => OriginArena.Edge C p letter v.val w.val
  total := by
    intro v
    obtain ⟨w, hw⟩ := OriginArena.valid_has_successor C p letter v.val v.property
    exact ⟨⟨w, OriginArena.edge_target_valid C p letter hw⟩, hw⟩

def originBuchi (letter : S → P → Bool) (v : OVertex C p letter) : Prop :=
  OriginArena.originalMark C p v.val

def originGame (letter : S → P → Bool) : Game (OVertex C p letter) :=
  buchiGame (originArena C p letter) (originBuchi C p letter)

def eraseValid (letter : S → P → Bool) :
    OVertex C p letter → SharedVertex C p :=
  fun v => Projection.erase C p v.val

@[simp] theorem eraseValid_owner (letter : S → P → Bool)
    (v : OVertex C p letter) :
    (originArena C p letter).V_acc v ↔
      (sharedArena C p letter).V_acc (eraseValid C p letter v) := by
  change OriginArena.ownerAcc C p v.val = true ↔
    ACGFiniteArena.ownerAcc C p (Projection.erase C p v.val) = true
  rw [Projection.owner_erase C p v.val]

@[simp] theorem eraseValid_rej (letter : S → P → Bool)
    (v : OVertex C p letter) :
    (originArena C p letter).V_rej v ↔
      (sharedArena C p letter).V_rej (eraseValid C p letter v) := by
  change OriginArena.ownerAcc C p v.val = false ↔
    ACGFiniteArena.ownerAcc C p (Projection.erase C p v.val) = false
  rw [Projection.owner_erase C p v.val]

theorem eraseValid_edge (letter : S → P → Bool)
    {v w : OVertex C p letter}
    (h : (originArena C p letter).E v w) :
    (sharedArena C p letter).E
      (eraseValid C p letter v) (eraseValid C p letter w) :=
  Projection.edge_erase C p letter h

theorem eraseValid_buchi (letter : S → P → Bool)
    (v : OVertex C p letter) :
    originBuchi C p letter v ↔ sharedBuchi C p (eraseValid C p letter v) :=
  Projection.originalMark_erase_buchi C p v.val

/-- Every shared successor of an erased valid vertex lifts to a valid
origin-tagged successor. -/
theorem lift_shared_edge (letter : S → P → Bool)
    (v : OVertex C p letter) {z : SharedVertex C p}
    (hz : (sharedArena C p letter).E (eraseValid C p letter v) z) :
    ∃ w : OVertex C p letter,
      (originArena C p letter).E v w ∧ eraseValid C p letter w = z := by
  obtain ⟨w, he, hw⟩ :=
    Projection.successor_lift C p letter v.val v.property hz
  exact ⟨⟨w, OriginArena.edge_target_valid C p letter he⟩, he, hw⟩

noncomputable def liftSharedStrategy (letter : S → P → Bool)
    (sigma : MemorylessStrategy (SharedVertex C p)) :
    MemorylessStrategy (OVertex C p letter) :=
  fun v =>
    if ha : (originArena C p letter).V_acc v then
      let hz : (sharedArena C p letter).E
          (eraseValid C p letter v) (sigma (eraseValid C p letter v)) := by
        apply sigma.property
      Classical.choose (lift_shared_edge C p letter v hz)
    else
      defaultGameMove (originArena C p letter) v

/-- Version with an explicit legality hypothesis; this avoids encoding
strategy validity as data in the definition above. -/
noncomputable def liftSharedStrategyOf
    (letter : S → P → Bool)
    (sigma : MemorylessStrategy (SharedVertex C p))
    (hsigma : validMemorylessStrategy
      (sharedArena C p letter) (sharedArena C p letter).V_acc sigma) :
    MemorylessStrategy (OVertex C p letter) :=
  fun v =>
    if ha : (originArena C p letter).V_acc v then
      let hz : (sharedArena C p letter).E
          (eraseValid C p letter v) (sigma (eraseValid C p letter v)) :=
        hsigma _ ((eraseValid_owner C p letter v).mp ha)
      Classical.choose (lift_shared_edge C p letter v hz)
    else
      defaultGameMove (originArena C p letter) v

theorem liftSharedStrategyOf_spec
    (letter : S → P → Bool)
    (sigma : MemorylessStrategy (SharedVertex C p))
    (hsigma : validMemorylessStrategy
      (sharedArena C p letter) (sharedArena C p letter).V_acc sigma)
    (v : OVertex C p letter)
    (ha : (originArena C p letter).V_acc v) :
    (originArena C p letter).E v (liftSharedStrategyOf C p letter sigma hsigma v) ∧
      eraseValid C p letter (liftSharedStrategyOf C p letter sigma hsigma v) =
        sigma (eraseValid C p letter v) := by
  simp only [liftSharedStrategyOf, dif_pos ha]
  let hz : (sharedArena C p letter).E
      (eraseValid C p letter v) (sigma (eraseValid C p letter v)) :=
    hsigma _ ((eraseValid_owner C p letter v).mp ha)
  exact Classical.choose_spec (lift_shared_edge C p letter v hz)

theorem liftSharedStrategyOf_valid
    (letter : S → P → Bool)
    (sigma : MemorylessStrategy (SharedVertex C p))
    (hsigma : validMemorylessStrategy
      (sharedArena C p letter) (sharedArena C p letter).V_acc sigma) :
    validMemorylessStrategy
      (originArena C p letter) (originArena C p letter).V_acc
      (liftSharedStrategyOf C p letter sigma hsigma) := by
  intro v ha
  exact (liftSharedStrategyOf_spec C p letter sigma hsigma v ha).1

theorem erase_play_valid
    (letter : S → P → Bool) (rho : GamePlay (OVertex C p letter))
    (hvalid : validPlay (originArena C p letter) rho) :
    validPlay (sharedArena C p letter)
      (fun n => eraseValid C p letter (rho n)) := by
  intro n
  exact eraseValid_edge C p letter (hvalid n)

theorem erase_play_buchi_iff
    (letter : S → P → Bool) (rho : GamePlay (OVertex C p letter)) :
    buchiCondition (originBuchi C p letter) rho ↔
      buchiCondition (sharedBuchi C p)
        (fun n => eraseValid C p letter (rho n)) := by
  constructor
  · intro h n
    obtain ⟨m, hm, hF⟩ := h n
    exact ⟨m, hm, (eraseValid_buchi C p letter (rho m)).mp hF⟩
  · intro h n
    obtain ⟨m, hm, hF⟩ := h n
    exact ⟨m, hm, (eraseValid_buchi C p letter (rho m)).mpr hF⟩

theorem shared_win_implies_origin_win
    (letter : S → P → Bool) (v : OVertex C p letter)
    (hwin : WinningRegionAcc (sharedGame C p letter)
      (eraseValid C p letter v)) :
    WinningRegionAcc (originGame C p letter) v := by
  obtain ⟨sigma, hsigma⟩ := hwin
  let tau := liftSharedStrategyOf C p letter sigma hsigma.1
  refine ⟨tau, liftSharedStrategyOf_valid C p letter sigma hsigma.1, ?_⟩
  intro rho hrho
  let erho : GamePlay (SharedVertex C p) :=
    fun n => eraseValid C p letter (rho n)
  have hzero : erho 0 = eraseValid C p letter v := by
    simp only [erho, hrho.1]
  have hcons : playConsistentAcc (sharedArena C p letter) sigma erho := by
    constructor
    · exact erase_play_valid C p letter rho hrho.2.1
    · intro n ha
      have hoa : (originArena C p letter).V_acc (rho n) :=
        (eraseValid_owner C p letter (rho n)).mpr ha
      have horigin := hrho.2.2 n hoa
      have hspec := (liftSharedStrategyOf_spec C p letter sigma hsigma.1
        (rho n) hoa).2
      change eraseValid C p letter (rho (n + 1)) =
        sigma (eraseValid C p letter (rho n))
      rw [horigin]
      exact hspec
  have hb : buchiCondition (sharedBuchi C p) erho :=
    hsigma.2 erho ⟨hzero, hcons⟩
  exact (erase_play_buchi_iff C p letter rho).mpr hb

end OriginGame
end Path2
