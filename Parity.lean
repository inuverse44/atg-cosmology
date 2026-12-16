module
public section
namespace AtgCosmology

def signBit (i : Fin 2) : Int := if i = 0 then 1 else -1

def parity (i j k : Fin 2) : Int :=
  if i + j + k = 0 then 1 else 0

theorem parity_identity (i j k : Fin 2) :
    2 * parity i j k = 1 + signBit i * signBit j * signBit k := by
  revert i j k
  decide

end AtgCosmology
