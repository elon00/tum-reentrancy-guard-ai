import LeanVerify.Transitions
namespace LeanVerify
def tum_reentrancy_guard_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_reentrancy_guard_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
