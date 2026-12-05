import LeanVerify.Transitions
namespace LeanVerify
def krypton_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= krypton_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
