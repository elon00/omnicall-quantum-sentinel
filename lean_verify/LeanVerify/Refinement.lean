import LeanVerify.Correctness
namespace LeanVerify
def omnicall_quantum_sentinelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omnicall_quantum_sentinelMint omnicall_quantum_sentinelInit 2 (2 * omnicall_quantum_sentinelUnitCostWei)).isSome = true := by decide
example : omnicall_quantum_sentinelMint { omnicall_quantum_sentinelInit with locked := 2 } 1 omnicall_quantum_sentinelUnitCostWei = none := by decide
example : omnicall_quantum_sentinelAcceptOwner omnicall_quantum_sentinelInit 0 = none := by decide
end LeanVerify
