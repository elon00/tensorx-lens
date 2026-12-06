import LeanVerify.Transitions
namespace LeanVerify
def tensorx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tensorx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
