import LeanVerify.Correctness
namespace LeanVerify
def yann_lecun_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (yann_lecun_aiDisburse yann_lecun_aiInitReserve 7 200).isSome = true := by decide
example : yann_lecun_aiDisburse yann_lecun_aiInitReserve 9 200 = none := by decide
example : yann_lecun_aiDisburse yann_lecun_aiInitReserve 7 600 = none := by decide
end LeanVerify
