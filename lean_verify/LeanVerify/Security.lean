import LeanVerify.Invariants
namespace LeanVerify
theorem bifrost_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bifrostMint st amt val = none := by
  simp [bifrostMint, hLock]

theorem bifrost_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bifrostUnitCostWei) : bifrostMint st amt val = none := by
  unfold bifrostMint
  simp [Nat.not_le_of_lt hUnder]

theorem bifrost_zero_owner_rejected (st : ContractState) :
    bifrostAcceptOwner st 0 = none := by
  simp [bifrostAcceptOwner]
end LeanVerify
