import LeanVerify.Correctness
namespace LeanVerify
def shramiktrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (shramiktrust_aiExecute shramiktrust_aiInitNode 101 5 true).isSome = true := by decide
example : shramiktrust_aiExecute shramiktrust_aiInitNode 101 5 false = none := by decide
example : shramiktrust_aiExecute { shramiktrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
