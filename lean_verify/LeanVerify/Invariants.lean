import LeanVerify.Transitions
namespace LeanVerify
def coelacanth_fossil_verifierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= coelacanth_fossil_verifierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
