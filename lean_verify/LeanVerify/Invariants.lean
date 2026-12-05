import LeanVerify.Transitions
namespace LeanVerify
def hybridx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hybridx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
