import LeanVerify.Transitions
namespace LeanVerify
def flatxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flatxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
