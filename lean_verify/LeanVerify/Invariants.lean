import LeanVerify.Transitions
namespace LeanVerify
def omnigate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnigate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
