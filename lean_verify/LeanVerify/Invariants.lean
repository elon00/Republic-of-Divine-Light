import LeanVerify.Transitions
namespace LeanVerify
def republic_of_divine_lightSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= republic_of_divine_lightMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
