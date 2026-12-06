import LeanVerify.Transitions
namespace LeanVerify
def luscinia_nightingale_ttsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= luscinia_nightingale_ttsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
