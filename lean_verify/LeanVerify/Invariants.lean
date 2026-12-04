import LeanVerify.Transitions
namespace LeanVerify
def rubleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rubleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
