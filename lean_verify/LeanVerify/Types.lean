-- Grounded in rbacperm-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rbacperm_runUnitCostWei : Nat := 100000
def rbacperm_runMaxCap : Nat := 10000
def rbacperm_runDecimals : Nat := 18
inductive RbacpermRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
