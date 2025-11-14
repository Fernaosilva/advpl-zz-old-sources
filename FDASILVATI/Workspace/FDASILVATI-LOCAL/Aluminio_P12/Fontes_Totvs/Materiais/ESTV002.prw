#INCLUDE "protheus.ch"
#INCLUDE "apvt100.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} ESTV002
Função responsavel por efetuar a digitação do inventário 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function ESTV002()
Local cCodInv		:= Space(Tamsx3("INF_CODINV")[1])
Local cPlanilha	:= Space(Tamsx3("IN4_PLANIL")[1])
Local cOperador	:= RetCodUsr()


VTClear() 
@ 0,0 VTSay " - Inventário - " 
 
 
@ 2,0 VTSay "Operador" 
@ 3,0 VTSay cOperador 
 
@ 4,0 VTSay "Inventario" 
@ 5,0 VTGet cCodInv Valid V002VldInv(cCodInv,cOperador,"") pict "@!"

@ 6,0 VTSay "Planilha" 
@ 7,0 VTGet cPlanilha Valid V002VldInv(cCodInv,cOperador,cPlanilha) pict "@!"
VTRead

If !VTLastkey() == 27
	VXFUNInstru(cCodInv,cPlanilha,"")
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} V002VldInv
Função responsavel por a validação dos campos do inventário 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function V002VldInv(cCodInv,cOperador,cPlanilha)
Local lRet		:= .T.
Local cQuery		:= ""
Local cAliasIn4	:= GetNextAlias()

cQuery := " SELECT COUNT(IN4_CODINV) CONT From " + RetSQLName("IN4")+ " "
cQuery += " WHERE IN4_CODINV = '" + cCodInv + "' AND IN4_CODOPE = '" + cOperador + "'"
cQuery += " AND IN4_PLANIL = '" + cPlanilha + "'"
cQuery += " AND IN4_QTDCON = '0' "
cQuery := ChangeQuery(cQuery)
TCSQLEXEC(cQuery) 
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIn4, .T., .T. )

Do case
	Case(cAliasIn4)->CONT == 0 .and. Empty(cPlanilha)
		VTAlert("Inventario não encontrado para o operador ou não possue contagens","[-]",.T.,1000)
		lRet := .F.
	Case(cAliasIn4)->CONT == 0 .and. !Empty(cPlanilha)
		VTAlert("Planila não encontrado para o operador ou não possue contagens","[-]",.T.,1000)
		lRet := .F.
EndCase

Return lRet
