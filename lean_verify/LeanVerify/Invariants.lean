import LeanVerify.Transitions
namespace LeanVerify
def enigmaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enigmaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
