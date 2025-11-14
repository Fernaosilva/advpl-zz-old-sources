#INCLUDE "Average.ch"
/*
Funcao      : UITRISHF
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Correção do campo E2_ORIGEM
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 04/02/2015 15:00
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITRISHF(o)
*----------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()	
   oUpd:aDados    := { {|o| UITRISHF(o)   }}  
   oUpd:cTitulo   := "Correção do campo E2_ORIGEM"
   oUpd:cDescricao:= "Update para correção do campo E2_ORIGEM na tabela SE2, devido a alterações causadas pelo SIGAEIC."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UITRISHF(o)
*-------------------------*
Local cQuery
Local cInformix := if(TCGETDB()=="INFORMIX"," AS ","")

      If Select("WkQry") > 0
	     WkQry->(dbCloseArea())
      EndIf
	  
      cQuery := " SELECT R_E_C_N_O_ AS RECNO FROM " + RetSqlName("SE2") + cInformix +" SE2 "
      cQuery += " WHERE SE2.D_E_L_E_T_ = '' "
      cQuery += " AND E2_FILIAL = '"+xFilial("SE2")+"' AND E2_ORIGEM = 'SIGAEIC' "
      cQuery += " AND (E2_PREFIXO <> 'EIC' OR E2_PREFIXO = 'EIC' AND E2_TIPO <> 'PA' AND E2_TIPO <> 'INV') "
   
      cQuery := ChangeQuery(cQuery)
      DBUseArea(.T., "TopConn", TCGenQry(,, cQuery), "WkQry", .T., .T.)
      
	  WkQry->(dbGoTop())
      Do While WkQry->(!Eof())
	     SE2->(dbGoTo(WkQry->RECNO))
		 
		 RecLock("SE2",.F.)
		 SE2->E2_ORIGEM := ""
		 SE2->(MsUnLock())
		 
		 WkQry->(dbSkip())
  	  EndDo
	  
Return nil