-- Grounded in cable (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cableUnitCostWei : Nat := 1
def cableMaxCap : Nat := 10000
def cableDecimals : Nat := 9
inductive CableErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
