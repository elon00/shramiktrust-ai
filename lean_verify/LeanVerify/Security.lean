import LeanVerify.Invariants
namespace LeanVerify
theorem shramiktrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : shramiktrust_aiExecute st n c sig = none := by
  simp [shramiktrust_aiExecute, hP]

theorem shramiktrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    shramiktrust_aiExecute st n c false = none := by
  simp [shramiktrust_aiExecute]

theorem shramiktrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : shramiktrust_aiExecute st n c sig = none := by
  unfold shramiktrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
