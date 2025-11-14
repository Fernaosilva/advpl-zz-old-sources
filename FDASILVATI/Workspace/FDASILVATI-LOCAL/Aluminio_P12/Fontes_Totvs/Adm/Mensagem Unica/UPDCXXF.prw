#Include 'Protheus.ch'
#Include "TopConn.ch"
#Include "TbiCode.ch"
#Include "TbiConn.ch"


User Function UPDCXXF()
local aArrBut := {}
private OMAINWND:= nil

	AADD(aArrBut, {1, .T., {|| lExeFun := .T., FechaBatch()}})
	If MsgYesNo("Esta rotina ajusta os valores na tabela XXF, Desaja continuar","Ajusta XXF")
		MsgRun("atualizando os valores da tabela XXF","ajusta XXF",{|| U_AjustXXF()})
		FORMBATCH("AVISO",{"Atualização concluida com sucesso"},aArrBut)
	
	endIf 
return

user function AjustXXF()
Local aArea	:= GetArea()
local cAliTMP	:= ""
local cAliXXF	:= ""
local empresa	:= ""
local filial	:= ""
local aXXDemp	:= {}
local nCont	:= 1
local nTotc	:= 1	

	If 'CTREE'$realrdd()
		file('xxd.DTC')
	Else
		file('xxd.DBF')
	EndIf
	
	use XXD ALIAS XXD SHARED NEW VIA 'DBFCDX'
	
	dbgotop()
	
	While XXD->(!EOF())
		if aScan(aXXDemp,{|X| X[1] == XXD->XXD_EMPPRO})==0
			aadd(aXXDemp,{XXD->XXD_EMPPRO,XXD->XXD_FILPRO})
			nCont++
		EndIf
		XXD->(dbskip())
	End

	nTotc := nCont
	nCont := 1
	while nCont < nTotc
		empresa := aXXDemp[nCont,1]
		filial  := aXXDemp[nCont,2]
		
		rpcsetenv(empresa, filial)
		conout("alterando a empresa:" + empresa)
		rpcsettype(3)
		
		cAliTMP	:= getNextAlias()
		cQuery:= "select XXF_TABLE,XXF_ALIAS,XXF_INTVAL,R_E_C_N_O_ from XXF where D_E_L_E_T_ <> '*'"
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliTMP,.T.,.T.)
		
		While (cAliTMP)->(!EOF())
			
			cAliXXF := (cAliTMP)->(XXF_ALIAS)
			nRecno := (cAliTMP)->(R_E_C_N_O_)
			
			If retSQLName(cAliXXF) != (cAliTMP)->(XXF_TABLE)
				if empresa == substr((cAliTMP)->(XXF_INTVAL),1,2)
					 cQuery := "update XXF set XXF_TABLE = '" + retSQLName(cAliXXF) + "' where R_E_C_N_O_ = '" + str(nRecno) + "'"
					 If TCSqlExec(cQuery)<0
					 	msgalert("erro")
					 EndIf
				EndIf
			EndIf
			
			(cAliTMP)->(dbskip())
		
		End
		RpcClearEnv()
		nCont++
		conout("finalizando a empresa:" + empresa)
	End
	conout("Finalizado")
	
RestArea( aArea)
Return