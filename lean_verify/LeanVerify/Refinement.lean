import LeanVerify.Correctness
namespace LeanVerify
def fhegate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhegate_runMint fhegate_runInit 2 (2 * fhegate_runUnitCostWei)).isSome = true := by decide
example : fhegate_runMint { fhegate_runInit with locked := 2 } 1 fhegate_runUnitCostWei = none := by decide
example : fhegate_runAcceptOwner fhegate_runInit 0 = none := by decide
end LeanVerify
