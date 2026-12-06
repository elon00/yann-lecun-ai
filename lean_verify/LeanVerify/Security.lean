import LeanVerify.Invariants
namespace LeanVerify
theorem yann_lecun_ai_curve_price_nonzero (supply : Nat) :
    yann_lecun_aiCurvePrice supply > 0 := by
  unfold yann_lecun_aiCurvePrice yann_lecun_aiInitialPrice
  omega

theorem yann_lecun_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : yann_lecun_aiDisburse st caller amt = none := by
  simp [yann_lecun_aiDisburse, hAuth]

theorem yann_lecun_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : yann_lecun_aiDisburse st caller amt = none := by
  unfold yann_lecun_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
