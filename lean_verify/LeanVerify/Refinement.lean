import LeanVerify.Correctness
namespace LeanVerify
def stephen_hawking_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (stephen_hawking_aiDisburse stephen_hawking_aiInitReserve 7 200).isSome = true := by decide
example : stephen_hawking_aiDisburse stephen_hawking_aiInitReserve 9 200 = none := by decide
example : stephen_hawking_aiDisburse stephen_hawking_aiInitReserve 7 600 = none := by decide
end LeanVerify
