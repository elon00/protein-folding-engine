import LeanVerify.Correctness
namespace LeanVerify
def protein_folding_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (protein_folding_engineMint protein_folding_engineInit 2 (2 * protein_folding_engineUnitCostWei)).isSome = true := by decide
example : protein_folding_engineMint { protein_folding_engineInit with locked := 2 } 1 protein_folding_engineUnitCostWei = none := by decide
example : protein_folding_engineAcceptOwner protein_folding_engineInit 0 = none := by decide
end LeanVerify
