import LeanVerify.Invariants
namespace LeanVerify
theorem rlvault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rlvaultMint st amt val = none := by
  simp [rlvaultMint, hLock]

theorem rlvault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rlvaultUnitCostWei) : rlvaultMint st amt val = none := by
  unfold rlvaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem rlvault_zero_owner_rejected (st : ContractState) :
    rlvaultAcceptOwner st 0 = none := by
  simp [rlvaultAcceptOwner]
end LeanVerify
