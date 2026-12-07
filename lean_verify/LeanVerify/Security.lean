import LeanVerify.Invariants
namespace LeanVerify
theorem coelacanth_fossil_verifier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : coelacanth_fossil_verifierMint st amt val = none := by
  simp [coelacanth_fossil_verifierMint, hLock]

theorem coelacanth_fossil_verifier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * coelacanth_fossil_verifierUnitCostWei) : coelacanth_fossil_verifierMint st amt val = none := by
  unfold coelacanth_fossil_verifierMint
  simp [Nat.not_le_of_lt hUnder]

theorem coelacanth_fossil_verifier_zero_owner_rejected (st : ContractState) :
    coelacanth_fossil_verifierAcceptOwner st 0 = none := by
  simp [coelacanth_fossil_verifierAcceptOwner]
end LeanVerify
