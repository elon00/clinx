import LeanVerify.Transitions
namespace LeanVerify
def clinxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clinxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
