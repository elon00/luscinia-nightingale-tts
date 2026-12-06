-- Grounded in luscinia-nightingale-tts (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def luscinia_nightingale_ttsUnitCostWei : Nat := 100000
def luscinia_nightingale_ttsMaxCap : Nat := 10000
def luscinia_nightingale_ttsDecimals : Nat := 18
inductive LusciniaNightingaleTtsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
