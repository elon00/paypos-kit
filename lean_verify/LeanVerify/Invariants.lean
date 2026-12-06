import LeanVerify.Transitions
namespace LeanVerify
def paypos_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paypos_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
