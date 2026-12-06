import LeanVerify.State
namespace LeanVerify
def coelacanth_fossil_verifierMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * coelacanth_fossil_verifierUnitCostWei then none
  else if st.totalSupply + amount > coelacanth_fossil_verifierMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def coelacanth_fossil_verifierAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
