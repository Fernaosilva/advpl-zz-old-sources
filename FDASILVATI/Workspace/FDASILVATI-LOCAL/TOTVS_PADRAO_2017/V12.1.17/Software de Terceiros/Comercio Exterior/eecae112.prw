/*
Funcao      : EECAE112
Parametros  : Nil
Retorno     : Nenhum
Objetivos   : Funcões responsáveis pelo WorkFlow de Embarque
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/03/2011 17:17
Revisao     :
Obs.        :
*/
*------------------*
Function EECAE112() 
*------------------*
Return Nil
*----------------------------------*
Function EECWFEMVAR(oEasyWorkFlow)
*----------------------------------*
Local aOrd := SaveOrd("EEC"), i
Private aCposWF := {}  // GFP - 03/09/2013

cRet:= oEasyWorkFlow:RetChave()
EEC->(DbSetOrder(1))

If EEC->(DbSeek(cRet)) 
   oEasyWorkFlow:AddVal("EMBNUM"  , EEC->EEC_PREEMB )
   oEasyWorkFlow:AddVal("DATA"    , EEC->EEC_DTPROC )
   oEasyWorkFlow:AddVal("DTATUAL" , dDataBase       ) 
   
   IF(EasyEntryPoint("EECAE112"),ExecBlock("EECAE112",.F.,.F.,"CPOS_WF"),)   // GFP - 03/09/2013
   
   If Len(aCposWF) > 0
      For i := 1 To Len(aCposWF)
         oEasyWorkFlow:AddVal(aCposWF[i][1]  , aCposWF[i][2] )
      Next i
   EndIf  
EndIf

RestOrd(aOrd, .T.)
Return Nil

*-------------------------------*
Function EECWFEMENV(oEasyWorkFlow)
*-------------------------------*

RecLock("EEC",.F.)
EEC->EEC_ID_EMB := oEasyWorkFlow:RetID()
MsUnlock()

Return Nil