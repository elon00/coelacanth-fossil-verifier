-- Grounded in coelacanth-fossil-verifier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def coelacanth_fossil_verifierUnitCostWei : Nat := 100000
def coelacanth_fossil_verifierMaxCap : Nat := 10000
def coelacanth_fossil_verifierDecimals : Nat := 18
inductive CoelacanthFossilVerifierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
