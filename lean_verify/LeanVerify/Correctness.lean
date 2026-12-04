import LeanVerify.Security
namespace LeanVerify
theorem omnicall_quantum_sentinel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : omnicall_quantum_sentinelMint st amt val = some st') :
    st'.totalSupply <= omnicall_quantum_sentinelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold omnicall_quantum_sentinelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem omnicall_quantum_sentinel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : omnicall_quantum_sentinelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold omnicall_quantum_sentinelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
