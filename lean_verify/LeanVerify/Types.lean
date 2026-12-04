-- Grounded in omnicall-quantum-sentinel (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, program/src/lib.rs)
namespace LeanVerify
def omnicall_quantum_sentinelUnitCostWei : Nat := 100000
def omnicall_quantum_sentinelMaxCap : Nat := 10000
def omnicall_quantum_sentinelDecimals : Nat := 9
inductive OmnicallQuantumSentinelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
