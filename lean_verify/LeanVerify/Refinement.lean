import LeanVerify.Correctness
namespace LeanVerify
def cableInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cableMint cableInit 2 (2 * cableUnitCostWei)).isSome = true := by decide
example : cableMint { cableInit with locked := 2 } 1 cableUnitCostWei = none := by decide
example : cableAcceptOwner cableInit 0 = none := by decide
end LeanVerify
