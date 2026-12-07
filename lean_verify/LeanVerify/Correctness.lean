import LeanVerify.Security
namespace LeanVerify
theorem amygdala_threat_sentinel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : amygdala_threat_sentinelMint st amt val = some st') :
    st'.totalSupply <= amygdala_threat_sentinelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold amygdala_threat_sentinelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem amygdala_threat_sentinel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : amygdala_threat_sentinelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold amygdala_threat_sentinelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
