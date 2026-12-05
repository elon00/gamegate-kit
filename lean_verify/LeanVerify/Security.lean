import LeanVerify.Invariants
namespace LeanVerify
theorem gamegate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gamegate_kitMint st amt val = none := by
  simp [gamegate_kitMint, hLock]

theorem gamegate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gamegate_kitUnitCostWei) : gamegate_kitMint st amt val = none := by
  unfold gamegate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem gamegate_kit_zero_owner_rejected (st : ContractState) :
    gamegate_kitAcceptOwner st 0 = none := by
  simp [gamegate_kitAcceptOwner]
end LeanVerify
