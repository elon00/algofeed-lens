import LeanVerify.Transitions
namespace LeanVerify
def algofeed_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algofeed_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
