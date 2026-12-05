import LeanVerify.Invariants
namespace LeanVerify
theorem krypton_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : krypton_runMint st amt val = none := by
  simp [krypton_runMint, hLock]

theorem krypton_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * krypton_runUnitCostWei) : krypton_runMint st amt val = none := by
  unfold krypton_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem krypton_run_zero_owner_rejected (st : ContractState) :
    krypton_runAcceptOwner st 0 = none := by
  simp [krypton_runAcceptOwner]
end LeanVerify
