import LeanVerify.Correctness
namespace LeanVerify
def amygdala_threat_sentinelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (amygdala_threat_sentinelMint amygdala_threat_sentinelInit 2 (2 * amygdala_threat_sentinelUnitCostWei)).isSome = true := by decide
example : amygdala_threat_sentinelMint { amygdala_threat_sentinelInit with locked := 2 } 1 amygdala_threat_sentinelUnitCostWei = none := by decide
example : amygdala_threat_sentinelAcceptOwner amygdala_threat_sentinelInit 0 = none := by decide
end LeanVerify
