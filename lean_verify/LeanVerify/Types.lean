-- Grounded in tensorx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tensorx_lensUnitCostWei : Nat := 100000
def tensorx_lensMaxCap : Nat := 10000
def tensorx_lensDecimals : Nat := 18
inductive TensorxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
