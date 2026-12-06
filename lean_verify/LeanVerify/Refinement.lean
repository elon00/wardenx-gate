import LeanVerify.Correctness
namespace LeanVerify
def wardenx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wardenx_gateMint wardenx_gateInit 2 (2 * wardenx_gateUnitCostWei)).isSome = true := by decide
example : wardenx_gateMint { wardenx_gateInit with locked := 2 } 1 wardenx_gateUnitCostWei = none := by decide
example : wardenx_gateAcceptOwner wardenx_gateInit 0 = none := by decide
end LeanVerify
