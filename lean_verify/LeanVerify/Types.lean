-- Grounded in nitro (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nitroUnitCostWei : Nat := 1
def nitroMaxCap : Nat := 10000
def nitroDecimals : Nat := 9
inductive NitroErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
