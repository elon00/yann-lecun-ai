import LeanVerify.Transitions
namespace LeanVerify
def yann_lecun_aiCurvePrice (supply : Nat) : Nat :=
  yann_lecun_aiInitialPrice + yann_lecun_aiSlope * supply
end LeanVerify
