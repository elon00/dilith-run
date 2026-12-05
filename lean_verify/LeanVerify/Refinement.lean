import LeanVerify.Correctness
namespace LeanVerify
def dilith_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dilith_runMint dilith_runInit 2 (2 * dilith_runUnitCostWei)).isSome = true := by decide
example : dilith_runMint { dilith_runInit with locked := 2 } 1 dilith_runUnitCostWei = none := by decide
example : dilith_runAcceptOwner dilith_runInit 0 = none := by decide
end LeanVerify
