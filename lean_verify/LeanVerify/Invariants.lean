import LeanVerify.Transitions
namespace LeanVerify
def amygdala_threat_sentinelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= amygdala_threat_sentinelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
