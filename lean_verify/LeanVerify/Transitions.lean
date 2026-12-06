import LeanVerify.State
namespace LeanVerify
def luscinia_nightingale_ttsMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * luscinia_nightingale_ttsUnitCostWei then none
  else if st.totalSupply + amount > luscinia_nightingale_ttsMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def luscinia_nightingale_ttsAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
