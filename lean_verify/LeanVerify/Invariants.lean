import LeanVerify.Transitions
namespace LeanVerify
def quantum_aiCurvePrice (supply : Nat) : Nat :=
  quantum_aiInitialPrice + quantum_aiSlope * supply
end LeanVerify
