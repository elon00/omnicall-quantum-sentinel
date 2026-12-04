import LeanVerify.Invariants
namespace LeanVerify
theorem omnicall_quantum_sentinel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnicall_quantum_sentinelMint st amt val = none := by
  simp [omnicall_quantum_sentinelMint, hLock]

theorem omnicall_quantum_sentinel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnicall_quantum_sentinelUnitCostWei) : omnicall_quantum_sentinelMint st amt val = none := by
  unfold omnicall_quantum_sentinelMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnicall_quantum_sentinel_zero_owner_rejected (st : ContractState) :
    omnicall_quantum_sentinelAcceptOwner st 0 = none := by
  simp [omnicall_quantum_sentinelAcceptOwner]
end LeanVerify
