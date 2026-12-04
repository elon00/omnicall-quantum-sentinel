import LeanVerify.Transitions
namespace LeanVerify
def omnicall_quantum_sentinelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnicall_quantum_sentinelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
