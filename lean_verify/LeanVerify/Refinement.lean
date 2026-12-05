import LeanVerify.Correctness
namespace LeanVerify
def kadem_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kadem_runMint kadem_runInit 2 (2 * kadem_runUnitCostWei)).isSome = true := by decide
example : kadem_runMint { kadem_runInit with locked := 2 } 1 kadem_runUnitCostWei = none := by decide
example : kadem_runAcceptOwner kadem_runInit 0 = none := by decide
end LeanVerify
