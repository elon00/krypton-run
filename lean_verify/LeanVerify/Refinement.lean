import LeanVerify.Correctness
namespace LeanVerify
def krypton_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (krypton_runMint krypton_runInit 2 (2 * krypton_runUnitCostWei)).isSome = true := by decide
example : krypton_runMint { krypton_runInit with locked := 2 } 1 krypton_runUnitCostWei = none := by decide
example : krypton_runAcceptOwner krypton_runInit 0 = none := by decide
end LeanVerify
