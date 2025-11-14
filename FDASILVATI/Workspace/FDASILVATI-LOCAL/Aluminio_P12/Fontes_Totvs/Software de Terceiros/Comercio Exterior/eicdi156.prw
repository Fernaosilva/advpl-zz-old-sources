/*
Funcao      : EICDI156
Parametros  : Nil
Retorno     : Nenhum
Objetivos   : Funcões responsáveis pelo WorkFlow da NF
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 28/03/2011 17:11
Revisao     :
Obs.        :
*/
*------------------*
Function EICDI156() 
*------------------*
Return Nil
*----------------------------------*
Function EICWFNFVAR(oEasyWorkFlow)
*----------------------------------*
Local aOrd := SaveOrd("SWN")

cRet:= oEasyWorkFlow:RetChave()
SWN->(DbSetOrder(3))

If SWN->(DbSeek(cRet)) 
   oEasyWorkFlow:AddVal("EMBNUM"  , SWN->WN_HAWB     )
   oEasyWorkFlow:AddVal("NFE"     , SWN->WN_DOC      )
   oEasyWorkFlow:AddVal("SERIE"   , SWN->WN_SERIE    )
   oEasyWorkFlow:AddVal("DATA"    , WORK1->WK_DT_NFE )
   oEasyWorkFlow:AddVal("DTATUAL" , dDatabase        )   
EndIf

RestOrd(aOrd, .T.)
Return Nil

*-------------------------------*
Function EICWFNFENV(oEasyWorkFlow)
*-------------------------------*

//  Gravando o ID do Processo(que é gerado pelo Workflow e único para cada processo) em um campo 
//  criado nesta tabela. Isto servirá para rastrear qual processo está ligado a determinado pedido.
//  É este código que deverá ser informado na caixa de ID da tela de rastreabilidade. 
RecLock("SWN",.F.)
SWN->WN_ID := oEasyWorkFlow:RetID() //contém o ID do processo de workflow, não usado no exemplo, pode ser usado para achar um pedido pelo id do workflow.
MsUnlock()

Return Nil
/*
*-------------------------------*
Function EECWFPERET(oProc)
*-------------------------------*
oWorkFlow := EasyWorkFlow():New("PEDIDO")

oWorkFlow:LoadChave()

oWorkFlow:LoadVars()

dbSelectArea("EE7")
EE7->(dbSetOrder(1))
   
//Pego o código do pedido, através do método RetByName, para achar o pedido correto no cadastro.
EE7->(dbSeek(oWorkFlow:RetChave()))

RecLock("EE7",.F.)
   
//Gravo a data da aprovação de crédito, mudando Status para crédito liberado.
EE7->EE7_DTAPCR := dDataBase
//Muda o status para crédito aprovado.
EE7->EE7_STATUS := "3"
EE7->EE7_STTDES := Tabela("YC",EE7->EE7_STATUS)
MsUnlock()

Return .T.

//Exemplo de funcoes do campo EJ7_SCHEDU
//Pedidos de exportacão que não possuem crédito aprovado

*------------------------*
Function EasyFilterKeySI()
*------------------------*
Local aChaves:= {}
Local cQuery:= ""
Local cFilSW0:= xFilial("SW0")
Private lTop


#IFDEF TOP
   lTop := .T.
#ElSE
   lTop := .F.
#ENDIF  

If lTop 
   cQuery:= " SELECT EE7.EE7_FILIAL,EE7.EE7_PEDIDO from "+RetSqlName("EE7")+" EE7 WHERE EE7.EE7_FILIAL  = '" + cFilEE7 + "' AND EE7.EE7_STATUS = '2'"
   cQuery+= " AND "+IIF(TcSrvType()<>"AS/400","EE7.D_E_L_E_T_<>'*'","EE7.@DELETED@<>'*'") 
   cQuery+= " ORDER BY EE7.EE7_FILIAL,EE7.EE7_PEDIDO"        
   
   cQuery := ChangeQuery(cQuery)
   TcQuery cQuery Alias "QUERY" New
      
   Do While QUERY->(!EOF())
     
      AADD(aChaves,QUERY->EE7_FILIAL+QUERY->EE7_PEDIDO)

      QUERY->(DbSkip())
   Enddo        
Endif 

Return aChaves
*/