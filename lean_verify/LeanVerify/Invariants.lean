import LeanVerify.Transitions
namespace LeanVerify
def astral_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= astral_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
