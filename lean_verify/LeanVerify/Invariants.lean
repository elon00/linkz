import LeanVerify.Transitions
namespace LeanVerify
def linkzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= linkzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
