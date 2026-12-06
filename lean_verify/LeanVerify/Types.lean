-- Grounded in protein-folding-engine (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def protein_folding_engineUnitCostWei : Nat := 100000
def protein_folding_engineMaxCap : Nat := 10000
def protein_folding_engineDecimals : Nat := 18
inductive ProteinFoldingEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
