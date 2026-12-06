import LeanVerify.Security
namespace LeanVerify
theorem luscinia_nightingale_tts_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : luscinia_nightingale_ttsMint st amt val = some st') :
    st'.totalSupply <= luscinia_nightingale_ttsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold luscinia_nightingale_ttsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem luscinia_nightingale_tts_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : luscinia_nightingale_ttsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold luscinia_nightingale_ttsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
