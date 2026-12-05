import LeanVerify.Invariants
namespace LeanVerify
theorem mobilitychain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mobilitychain_aiExecute st n c sig = none := by
  simp [mobilitychain_aiExecute, hP]

theorem mobilitychain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mobilitychain_aiExecute st n c false = none := by
  simp [mobilitychain_aiExecute]

theorem mobilitychain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mobilitychain_aiExecute st n c sig = none := by
  unfold mobilitychain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
