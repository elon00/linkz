import LeanVerify.Correctness
namespace LeanVerify
def linkzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (linkzMint linkzInit 2 (2 * linkzUnitCostWei)).isSome = true := by decide
example : linkzMint { linkzInit with locked := 2 } 1 linkzUnitCostWei = none := by decide
example : linkzAcceptOwner linkzInit 0 = none := by decide
end LeanVerify
