import LeanVerify.Invariants
namespace LeanVerify
theorem luscinia_nightingale_tts_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : luscinia_nightingale_ttsMint st amt val = none := by
  simp [luscinia_nightingale_ttsMint, hLock]

theorem luscinia_nightingale_tts_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * luscinia_nightingale_ttsUnitCostWei) : luscinia_nightingale_ttsMint st amt val = none := by
  unfold luscinia_nightingale_ttsMint
  simp [Nat.not_le_of_lt hUnder]

theorem luscinia_nightingale_tts_zero_owner_rejected (st : ContractState) :
    luscinia_nightingale_ttsAcceptOwner st 0 = none := by
  simp [luscinia_nightingale_ttsAcceptOwner]
end LeanVerify
