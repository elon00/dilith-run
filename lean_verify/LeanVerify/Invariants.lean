import LeanVerify.Transitions
namespace LeanVerify
def dilith_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilith_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
