import LeanVerify.Invariants
namespace LeanVerify
theorem protein_folding_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : protein_folding_engineMint st amt val = none := by
  simp [protein_folding_engineMint, hLock]

theorem protein_folding_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * protein_folding_engineUnitCostWei) : protein_folding_engineMint st amt val = none := by
  unfold protein_folding_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem protein_folding_engine_zero_owner_rejected (st : ContractState) :
    protein_folding_engineAcceptOwner st 0 = none := by
  simp [protein_folding_engineAcceptOwner]
end LeanVerify
