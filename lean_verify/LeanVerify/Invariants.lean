import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_hyperperpsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_hyperperpsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
