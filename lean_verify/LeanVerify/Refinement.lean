import LeanVerify.Correctness
namespace LeanVerify
def freedInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (freedMint freedInit 2 (2 * freedUnitCostWei)).isSome = true := by decide
example : freedMint { freedInit with locked := 2 } 1 freedUnitCostWei = none := by decide
example : freedAcceptOwner freedInit 0 = none := by decide
end LeanVerify
