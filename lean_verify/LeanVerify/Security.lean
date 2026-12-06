import LeanVerify.Invariants
namespace LeanVerify
theorem belgium_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : belgium_sovereign_aiExecute st n c sig = none := by
  simp [belgium_sovereign_aiExecute, hP]

theorem belgium_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    belgium_sovereign_aiExecute st n c false = none := by
  simp [belgium_sovereign_aiExecute]

theorem belgium_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : belgium_sovereign_aiExecute st n c sig = none := by
  unfold belgium_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
