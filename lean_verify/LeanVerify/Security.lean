import LeanVerify.Invariants
namespace LeanVerify
theorem paypos_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paypos_kitMint st amt val = none := by
  simp [paypos_kitMint, hLock]

theorem paypos_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paypos_kitUnitCostWei) : paypos_kitMint st amt val = none := by
  unfold paypos_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem paypos_kit_zero_owner_rejected (st : ContractState) :
    paypos_kitAcceptOwner st 0 = none := by
  simp [paypos_kitAcceptOwner]
end LeanVerify
