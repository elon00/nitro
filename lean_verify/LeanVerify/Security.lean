import LeanVerify.Invariants
namespace LeanVerify
theorem nitro_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nitroMint st amt val = none := by
  simp [nitroMint, hLock]

theorem nitro_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nitroUnitCostWei) : nitroMint st amt val = none := by
  unfold nitroMint
  simp [Nat.not_le_of_lt hUnder]

theorem nitro_zero_owner_rejected (st : ContractState) :
    nitroAcceptOwner st 0 = none := by
  simp [nitroAcceptOwner]
end LeanVerify
