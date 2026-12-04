import LeanVerify.Transitions
namespace LeanVerify
def rlvaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rlvaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
