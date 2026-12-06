import LeanVerify.Invariants
namespace LeanVerify
theorem jamaica_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : jamaica_sovereign_aiExecute st n c sig = none := by
  simp [jamaica_sovereign_aiExecute, hP]

theorem jamaica_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    jamaica_sovereign_aiExecute st n c false = none := by
  simp [jamaica_sovereign_aiExecute]

theorem jamaica_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : jamaica_sovereign_aiExecute st n c sig = none := by
  unfold jamaica_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
