import LeanVerify.Invariants
namespace LeanVerify
theorem iraq_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : iraq_sovereign_aiExecute st n c sig = none := by
  simp [iraq_sovereign_aiExecute, hP]

theorem iraq_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    iraq_sovereign_aiExecute st n c false = none := by
  simp [iraq_sovereign_aiExecute]

theorem iraq_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : iraq_sovereign_aiExecute st n c sig = none := by
  unfold iraq_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
