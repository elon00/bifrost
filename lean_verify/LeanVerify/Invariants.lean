import LeanVerify.Transitions
namespace LeanVerify
def bifrostSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bifrostMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
