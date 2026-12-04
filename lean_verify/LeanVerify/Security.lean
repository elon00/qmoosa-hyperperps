import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_hyperperps_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_hyperperpsMint st amt val = none := by
  simp [qmoosa_hyperperpsMint, hLock]

theorem qmoosa_hyperperps_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_hyperperpsUnitCostWei) : qmoosa_hyperperpsMint st amt val = none := by
  unfold qmoosa_hyperperpsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_hyperperps_zero_owner_rejected (st : ContractState) :
    qmoosa_hyperperpsAcceptOwner st 0 = none := by
  simp [qmoosa_hyperperpsAcceptOwner]
end LeanVerify
