import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_ai_curve_price_nonzero (supply : Nat) :
    quantum_aiCurvePrice supply > 0 := by
  unfold quantum_aiCurvePrice quantum_aiInitialPrice
  omega

theorem quantum_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : quantum_aiDisburse st caller amt = none := by
  simp [quantum_aiDisburse, hAuth]

theorem quantum_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : quantum_aiDisburse st caller amt = none := by
  unfold quantum_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
