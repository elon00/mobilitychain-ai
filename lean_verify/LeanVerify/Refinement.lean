import LeanVerify.Correctness
namespace LeanVerify
def mobilitychain_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (mobilitychain_aiExecute mobilitychain_aiInitNode 101 5 true).isSome = true := by decide
example : mobilitychain_aiExecute mobilitychain_aiInitNode 101 5 false = none := by decide
example : mobilitychain_aiExecute { mobilitychain_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
