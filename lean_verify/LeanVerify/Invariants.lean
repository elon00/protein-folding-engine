import LeanVerify.Transitions
namespace LeanVerify
def protein_folding_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= protein_folding_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
