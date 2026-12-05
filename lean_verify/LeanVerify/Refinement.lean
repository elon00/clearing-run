import LeanVerify.Correctness
namespace LeanVerify
def clearing_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clearing_runMint clearing_runInit 2 (2 * clearing_runUnitCostWei)).isSome = true := by decide
example : clearing_runMint { clearing_runInit with locked := 2 } 1 clearing_runUnitCostWei = none := by decide
example : clearing_runAcceptOwner clearing_runInit 0 = none := by decide
end LeanVerify
