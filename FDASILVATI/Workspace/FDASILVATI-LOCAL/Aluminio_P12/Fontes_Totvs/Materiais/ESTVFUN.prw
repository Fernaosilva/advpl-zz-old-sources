#INCLUDE "protheus.ch"
#INCLUDE "apvt100.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} VXFUNInstru
Função responsavel por apresentar a tela de instrução para o operador
para onde o operador deve seguir. 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function VXFUNInstru(cCodInv,cPlanilha,cSeq)
Local lLocaliz	:= IIF(GetMV("MV_LOCALIZ")=='S',.T.,.F.)
Local lRastro		:= IIF(GetMV("MV_RASTRO" )=='S',.T.,.F.)
Local aDados		:= {}

Default cSeq := "" 
// Buscar o armazem e o endereço da contagem informada  IN4_CODINV,IN4_PLANIL,IN4_SEQUEN
aDados := VXFUNQueryInstru(cCodInv,cPlanilha,cSeq)

VTClear()
@ 1,0 VTSay "Seguir para" 

@ 3,0 VTSay "Armazen" 
@ 4,0 VTSay aDados[1][1] 

//SOmente apresentar endereço se tiver
If lLocaliz .and. !Empty(aDados[1][2])
	@ 5,0 VTSay "Endereco" 
	@ 6,0 VTSay aDados[1][2] 
EndIf

@ 7, 0 VTPause "ENTER p/ Continuar"

ESTV003(aDados[1][1],aDados[1][2])

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VXFUNInstru
Função responsavel por apresentar a tela de instrução para o operador
para onde o operador deve seguir. 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function VXFUNQueryInstru(cCodInv,cPlanilha,cSeq)
Local aDados := {}
Local cAliasTMP := GetNextAlias()
Local cOperador	:= RetCodUsr()

cQuery := " SELECT * FROM " + RetSQLName("IN4")+ " "
cQuery += " WHERE IN4_CODINV = '" + cCodInv + "' AND IN4_CODOPE = '" + cOperador + "' "
cQuery += " AND IN4_QTDCON = '0' "

If !Empty(cPlanilha)
	cQuery += " AND IN4_PLANIL = '" + cPlanilha + "' "
EndIf

If !Empty(cSeq)
	cQuery += " AND IN4_SEQUEN = '" + cSeq + "' "
EndIf
cQuery += " ORDER BY IN4_CODINV,IN4_SEQUEN,IN4_PLANIL " 
cQuery := ChangeQuery(cQuery)
TCSQLEXEC(cQuery) 
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTMP, .T., .T. )

While (cAliasTMP)->(!(Eof()))
	AADD(aDados,{(cAliasTMP)->IN4_LOCAL,(cAliasTMP)->IN4_LOCALI})	
	(cAliasTMP)->(DbSkip())
EndDo

Return aDados