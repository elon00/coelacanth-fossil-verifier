import LeanVerify.Correctness
namespace LeanVerify
def coelacanth_fossil_verifierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (coelacanth_fossil_verifierMint coelacanth_fossil_verifierInit 2 (2 * coelacanth_fossil_verifierUnitCostWei)).isSome = true := by decide
example : coelacanth_fossil_verifierMint { coelacanth_fossil_verifierInit with locked := 2 } 1 coelacanth_fossil_verifierUnitCostWei = none := by decide
example : coelacanth_fossil_verifierAcceptOwner coelacanth_fossil_verifierInit 0 = none := by decide
end LeanVerify
