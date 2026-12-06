import LeanVerify.Invariants
namespace LeanVerify
theorem stephen_hawking_ai_curve_price_nonzero (supply : Nat) :
    stephen_hawking_aiCurvePrice supply > 0 := by
  unfold stephen_hawking_aiCurvePrice stephen_hawking_aiInitialPrice
  omega

theorem stephen_hawking_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : stephen_hawking_aiDisburse st caller amt = none := by
  simp [stephen_hawking_aiDisburse, hAuth]

theorem stephen_hawking_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : stephen_hawking_aiDisburse st caller amt = none := by
  unfold stephen_hawking_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
