import LeanVerify.Correctness
namespace LeanVerify
def guardian_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (guardian_runMint guardian_runInit 2 (2 * guardian_runUnitCostWei)).isSome = true := by decide
example : guardian_runMint { guardian_runInit with locked := 2 } 1 guardian_runUnitCostWei = none := by decide
example : guardian_runAcceptOwner guardian_runInit 0 = none := by decide
end LeanVerify
