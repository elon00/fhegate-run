import LeanVerify.Transitions
namespace LeanVerify
def fhegate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhegate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
