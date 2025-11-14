#include 'protheus.ch'
#include 'parmtype.ch'
#Include 'FWMVCDef.ch'

//// Exemplo de pontos de entrada para o AGRA870A

User Function AG870AA1()
  Local aRet := PARAMIXB[1]

  Aadd(aRet, {"gacimg32", {|| GFEA071BT()}, "Detalhes",  "Detalhes."})

Return aRet

User Function AG870AA2()
  Local aSql  := PARAMIXB[1]
  Local aRet := aSql
  
Return aRet

User Function AG870AA3()
  Local aSql  := PARAMIXB[1]
  Local aRet := aSql
  
Return aRet

User Function AG870AA4()
   Local aRet   := {} 
   Local aMKB   := PARAMIXB[1]
   Local acpMKB := PARAMIXB[2]
   Local aInd   := PARAMIXB[3]

   aRet := {aMKB, acpMKB, aInd }

Return aRet

User Function AG870AA5()
   Local aRet    := {} 
   Local aMKB2   := PARAMIXB[1]
   Local acpMKB2 := PARAMIXB[2]
   Local aInd   := PARAMIXB[3]

   aRet := {aMKB2, acpMKB2, aInd }

Return aRet

User Function AG870AA6()
  Local cAliasMKB  := PARAMIXB[1]
  Local cAliasMKB2 := PARAMIXB[2]
  Local lRet := .T.
  //Faz o tratamento/consistências dos dados do Grid
Return lRet

