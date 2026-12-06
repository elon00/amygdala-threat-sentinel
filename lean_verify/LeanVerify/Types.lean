-- Grounded in amygdala-threat-sentinel (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def amygdala_threat_sentinelUnitCostWei : Nat := 100000
def amygdala_threat_sentinelMaxCap : Nat := 10000
def amygdala_threat_sentinelDecimals : Nat := 18
inductive AmygdalaThreatSentinelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
