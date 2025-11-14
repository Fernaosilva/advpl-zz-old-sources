#include "tbiconn.ch"

Function CRYSTALRPC(acNomeRel, acEmpresa, acFilial, acSX)
  Local aRet := {}
  if FindFunction("RPCSETTYPE")
    RPCSetType(3)
  endif
  Prepare Environment Empresa acEmpresa Filial acFilial
  if AllTrim(acSX) == "SX1"
    If AllTrim(acNomeRel) <> ""
      dbSelectArea("SX1")
      dbSetOrder(1)
      If dbSeek(AllTrim(acNomeRel))
        While !EOF() .And. AllTrim(X1_GRUPO) == AllTrim(acNomeRel)
          aadd(aRet, AllTrim(X1_GRUPO) + ";" + AllTrim(X1_CNT01) + ";" + AllTrim(X1_GSC) + ";" + SubStr(Str(X1_PRESEL),-1) + ";" + AllTrim(X1_ORDEM))
          dbSkip()
          Loop
        EndDo
      EndIf
    EndIf
  elseif AllTrim(acSX) == "SX2"
    dbSelectArea("SX2")
    dbGoTop()
    While !Eof()
      aadd(aRet, AllTrim(X2_ARQUIVO) + ";" + AllTrim(X2_PATH) + ";" + AllTrim(X2_MODO))
      dbSkip()
      Loop
    EndDo
  Endif
Return(aRet)