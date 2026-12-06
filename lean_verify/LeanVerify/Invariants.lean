import LeanVerify.Transitions
namespace LeanVerify
def stephen_hawking_aiCurvePrice (supply : Nat) : Nat :=
  stephen_hawking_aiInitialPrice + stephen_hawking_aiSlope * supply
end LeanVerify
