import LeanVerify.Correctness
namespace LeanVerify
def nitroInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nitroMint nitroInit 2 (2 * nitroUnitCostWei)).isSome = true := by decide
example : nitroMint { nitroInit with locked := 2 } 1 nitroUnitCostWei = none := by decide
example : nitroAcceptOwner nitroInit 0 = none := by decide
end LeanVerify
