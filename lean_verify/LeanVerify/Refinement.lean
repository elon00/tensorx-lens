import LeanVerify.Correctness
namespace LeanVerify
def tensorx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tensorx_lensMint tensorx_lensInit 2 (2 * tensorx_lensUnitCostWei)).isSome = true := by decide
example : tensorx_lensMint { tensorx_lensInit with locked := 2 } 1 tensorx_lensUnitCostWei = none := by decide
example : tensorx_lensAcceptOwner tensorx_lensInit 0 = none := by decide
end LeanVerify
