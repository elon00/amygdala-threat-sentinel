import LeanVerify.Invariants
namespace LeanVerify
theorem amygdala_threat_sentinel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : amygdala_threat_sentinelMint st amt val = none := by
  simp [amygdala_threat_sentinelMint, hLock]

theorem amygdala_threat_sentinel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * amygdala_threat_sentinelUnitCostWei) : amygdala_threat_sentinelMint st amt val = none := by
  unfold amygdala_threat_sentinelMint
  simp [Nat.not_le_of_lt hUnder]

theorem amygdala_threat_sentinel_zero_owner_rejected (st : ContractState) :
    amygdala_threat_sentinelAcceptOwner st 0 = none := by
  simp [amygdala_threat_sentinelAcceptOwner]
end LeanVerify
