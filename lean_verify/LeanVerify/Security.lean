import LeanVerify.Invariants
namespace LeanVerify
theorem superx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : superxMint st amt val = none := by
  simp [superxMint, hLock]

theorem superx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * superxUnitCostWei) : superxMint st amt val = none := by
  unfold superxMint
  simp [Nat.not_le_of_lt hUnder]

theorem superx_zero_owner_rejected (st : ContractState) :
    superxAcceptOwner st 0 = none := by
  simp [superxAcceptOwner]
end LeanVerify
