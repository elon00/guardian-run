import LeanVerify.Transitions
namespace LeanVerify
def guardian_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guardian_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
