import LeanVerify.Transitions
namespace LeanVerify
def gamegate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gamegate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
