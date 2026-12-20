-- Copyright (c) 2026 StarSelena
-- SPDX-License-Identifier: LicenseRef-MITNC-1.0

import OMAStatements.S_mo_515072

/-!
Disproof of `OMA.S_mo_515072.main`: the ultrafilter monoid `(βℕ, +)` is not
isomorphic to any nontrivial product monoid `M₀ × M₁`.
-/

namespace OMA.Mo515072

open Filter OMA.S_mo_515072

private lemma eventually_usum (U V : Ultrafilter ℕ) (p : ℕ → Prop) :
    (∀ᶠ k in (usum U V : Filter ℕ), p k) ↔ ∀ᶠ n in U, ∀ᶠ m in V, p (n + m) :=
  Iff.rfl

private lemma usum_pure_zero (V : Ultrafilter ℕ) : usum (pure 0) V = V := by
  apply Ultrafilter.coe_inj.mp
  apply Filter.ext'
  intro p
  rw [eventually_usum]
  simp only [Ultrafilter.coe_pure, eventually_pure, zero_add]

private lemma eq_pure_of_eventually_eq {α : Type*} (U : Ultrafilter α) (a : α)
    (h : ∀ᶠ x in U, x = a) : U = pure a := by
  apply Ultrafilter.coe_inj.mp
  apply Ultrafilter.unique (pure a)
  intro s hs
  rw [Ultrafilter.coe_pure, Filter.mem_pure] at hs
  exact h.mono fun x hx => hx ▸ hs

private lemma usum_eq_pure_one {U V : Ultrafilter ℕ} (h : usum U V = pure 1) :
    (U = pure 0 ∧ V = pure 1) ∨ (U = pure 1 ∧ V = pure 0) := by
  have hev : ∀ᶠ n in U, ∀ᶠ m in V, n + m = 1 :=
    (eventually_usum U V (fun k => k = 1)).mp (by rw [h]; simp)
  have hdisj : ∀ᶠ n in U, (n = 0 ∧ V = pure 1) ∨ (n = 1 ∧ V = pure 0) := by
    refine hev.mono fun n hn => ?_
    rcases n with _ | _ | n
    · left
      refine ⟨rfl, eq_pure_of_eventually_eq V 1 ?_⟩
      simpa using hn
    · right
      refine ⟨rfl, eq_pure_of_eventually_eq V 0 ?_⟩
      simpa using hn
    · exfalso
      obtain ⟨m, hm⟩ := hn.exists
      omega
  obtain ⟨n₀, hn₀⟩ := hdisj.exists
  rcases hn₀ with ⟨_, rfl⟩ | ⟨_, rfl⟩
  · left
    refine ⟨eq_pure_of_eventually_eq U 0 ?_, rfl⟩
    refine hdisj.mono fun n hn => ?_
    rcases hn with ⟨hn0, _⟩ | ⟨_, h01⟩
    · exact hn0
    · exfalso
      have h0 : (1 : ℕ) = 0 := Ultrafilter.pure_injective h01
      omega
  · right
    refine ⟨eq_pure_of_eventually_eq U 1 ?_, rfl⟩
    refine hdisj.mono fun n hn => ?_
    rcases hn with ⟨_, h10⟩ | ⟨hn1, _⟩
    · exfalso
      have h1 : (0 : ℕ) = 1 := Ultrafilter.pure_injective h10
      omega
    · exact hn1

private lemma usum_pure_one_ne_pure_zero (Z : Ultrafilter ℕ) :
    usum (pure 1) Z ≠ pure 0 := by
  intro h
  have hev : ∀ᶠ m in Z, 1 + m = 0 := by
    have h0 : ∀ᶠ k in (usum (pure 1) Z : Filter ℕ), k = 0 := by
      rw [h]
      simp
    rw [eventually_usum] at h0
    simp at h0
  obtain ⟨m, hm⟩ := hev.exists
  omega

private lemma usum_pure_one_map_pred {W : Ultrafilter ℕ} (hW : W ≠ pure 0) :
    usum (pure 1) (W.map Nat.pred) = W := by
  have hne0 : ∀ᶠ m in W, m ≠ 0 := by
    by_contra hnot
    rw [← Ultrafilter.eventually_not] at hnot
    exact hW (eq_pure_of_eventually_eq W 0 (by simpa using hnot))
  apply Ultrafilter.coe_inj.mp
  apply Filter.ext'
  intro p
  rw [eventually_usum]
  simp only [Ultrafilter.coe_pure, eventually_pure, Ultrafilter.coe_map, Filter.eventually_map]
  constructor
  · intro hp
    exact (hne0.and hp).mono fun m ⟨hm0, hpm⟩ => by
      have hsum : 1 + m.pred = m := by rw [Nat.pred_eq_sub_one]; omega
      rwa [hsum] at hpm
  · intro hp
    exact (hne0.and hp).mono fun m ⟨hm0, hpm⟩ => by
      have hsum : 1 + m.pred = m := by rw [Nat.pred_eq_sub_one]; omega
      rwa [hsum]

private lemma contra_of_snd_eq_one
    {M₀ M₁ : Type} [Monoid M₀] [Monoid M₁]
    (e : Ultrafilter ℕ ≃ M₀ × M₁)
    (hM₁ : Nontrivial M₁)
    (he : ∀ U V : Ultrafilter ℕ, e (usum U V) = e U * e V)
    (he0 : e (pure 0) = (1, 1))
    (hsnd : (e (pure 1)).2 = 1) : False := by
  obtain ⟨y, hy⟩ := exists_ne (1 : M₁)
  let W : Ultrafilter ℕ := e.symm (1, y)
  have hW : W ≠ pure 0 := by
    intro h
    have h1 : e W = e (pure 0) := congrArg e h
    rw [e.apply_symm_apply, he0] at h1
    exact hy (congrArg Prod.snd h1)
  let V : Ultrafilter ℕ := W.map Nat.pred
  have hVW : usum (pure 1) V = W := usum_pure_one_map_pred hW
  have hprod : e (pure 1) * e V = (1, y) := by
    rw [← he (pure 1) V, hVW, e.apply_symm_apply]
  have hfst : (e (pure 1)).1 * (e V).1 = 1 := congrArg Prod.fst hprod
  let Z : Ultrafilter ℕ := e.symm ((e V).1, 1)
  have hZ : e (usum (pure 1) Z) = e (pure 0) := by
    rw [he (pure 1) Z, e.apply_symm_apply, he0]
    ext
    · simpa using hfst
    · simp [hsnd]
  exact usum_pure_one_ne_pure_zero Z (e.injective hZ)

end OMA.Mo515072

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_515072.main) := by
  rintro ⟨M₀, M₁, _, _, e, hM₀, hM₁, he⟩
  have he0 : e (pure 0) = (1, 1) := by
    have h := he (pure 0) (e.symm (1, 1))
    rw [OMA.Mo515072.usum_pure_zero, e.apply_symm_apply] at h
    change (1, 1) = e (pure 0) * (1 : M₀ × M₁) at h
    rw [mul_one] at h
    exact h.symm
  let a₀ : M₀ := (e (pure 1)).1
  let a₁ : M₁ := (e (pure 1)).2
  let U : Ultrafilter ℕ := e.symm (a₀, 1)
  let V : Ultrafilter ℕ := e.symm (1, a₁)
  have hUV : OMA.S_mo_515072.usum U V = pure 1 := by
    apply e.injective
    rw [he U V, e.apply_symm_apply, e.apply_symm_apply]
    ext <;> simp [a₀, a₁]
  rcases OMA.Mo515072.usum_eq_pure_one hUV with ⟨hU, _⟩ | ⟨_, hV⟩
  · have ha0 : a₀ = 1 := by
      have h : (a₀, (1 : M₁)) = (1, 1) := by
        simpa [U, he0] using congrArg e hU
      exact congrArg Prod.fst h
    let e' : Ultrafilter ℕ ≃ M₁ × M₀ := e.trans (Equiv.prodComm M₀ M₁)
    have he' : ∀ X Y : Ultrafilter ℕ, e' (OMA.S_mo_515072.usum X Y) = e' X * e' Y := by
      intro X Y
      simp [e', he]
    have he0' : e' (pure 0) = (1, 1) := by
      simp [e', he0]
    have hsnd' : (e' (pure 1)).2 = 1 := by
      simpa [e', a₀] using ha0
    exact OMA.Mo515072.contra_of_snd_eq_one e' hM₀ he' he0' hsnd'
  · have ha1 : a₁ = 1 := by
      have h : ((1 : M₀), a₁) = (1, 1) := by
        simpa [V, he0] using congrArg e hV
      exact congrArg Prod.snd h
    exact OMA.Mo515072.contra_of_snd_eq_one e hM₁ he he0 ha1
