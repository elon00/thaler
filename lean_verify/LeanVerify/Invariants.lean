import LeanVerify.Transitions
namespace LeanVerify
def thalerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thalerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
