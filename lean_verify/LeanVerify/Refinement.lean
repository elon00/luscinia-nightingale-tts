import LeanVerify.Correctness
namespace LeanVerify
def luscinia_nightingale_ttsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (luscinia_nightingale_ttsMint luscinia_nightingale_ttsInit 2 (2 * luscinia_nightingale_ttsUnitCostWei)).isSome = true := by decide
example : luscinia_nightingale_ttsMint { luscinia_nightingale_ttsInit with locked := 2 } 1 luscinia_nightingale_ttsUnitCostWei = none := by decide
example : luscinia_nightingale_ttsAcceptOwner luscinia_nightingale_ttsInit 0 = none := by decide
end LeanVerify
