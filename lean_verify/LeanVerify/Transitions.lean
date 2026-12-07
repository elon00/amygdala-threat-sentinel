import LeanVerify.State
namespace LeanVerify
def amygdala_threat_sentinelMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * amygdala_threat_sentinelUnitCostWei then none
  else if st.totalSupply + amount > amygdala_threat_sentinelMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def amygdala_threat_sentinelAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
