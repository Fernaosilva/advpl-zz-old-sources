#Include 'Protheus.ch'
#Include 'UPDMNTCH.ch'

#Define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC9()

Programa(s) : UPDMNTC9 – Alteração do campo TSK_TIPUSE.
Tabela(s)	: TSK - Tabela De Filiais.
Definição	: Alterar o campo Tipo Usuário.

@author Rodrigo Luan Backes
@since 02/08/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTC9()
	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar := {|| UPDMNTC9INI()}
	Local bFinish := {|| UPDMNTC9FIM()}
	Local bVerEmp := {|| UPDMNTC9VER()}
	
	NGCRIAUPD( cModulo , bPrepar , nVersao , bFinish , bVerEmp )	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC9INI
Função que carrega as variáveis para alteração do dicionario.

@author Rodrigo Luan Backes
@since 02/08/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC9INI()
	
	aHelp		:= {}
	aSX2		:= {{"TSK"}}
	aSX3		:= {}
	aSX3Alter	:= {}
	aSX7		:= {}
	aSXB		:= {}
	
	/*---------------------------------------------------------------------
	PREPARANDO SX3
	---------------------------------------------------------------------*/
	aAdd(aSx3Alter,{"TSK","TSK_TIPUSE","X3_VALID"   ,"Pertence('123') .AND. MNT855VAL()"})
	aAdd(aSx3Alter,{"TSK","TSK_TIPUSE","X3_CBOX"    ,STR0622}) //"1=Funcionário RH;2=Funcionário MNT;3=Contato"
	aAdd(aSx3Alter,{"TSK","TSK_TIPUSE","X3_CBOXSPA" ,STR0622})
	aAdd(aSx3Alter,{"TSK","TSK_TIPUSE","X3_CBOXENG" ,STR0622})
	aAdd(aSx3Alter,{"TSK","TSK_TIPUSE","X3_RELACAO" ,""})
	
	aAdd(aSX7Alter,{"TSK_CODFUN","001"     ,"X7_REGRA","MNT855TSK(1)"})
	aAdd(aSX7Alter,{"TSK_CODFUN","002"     ,"X7_REGRA","MNT855TSK(2)"})
	
	/*---------------------------------------------------------------------
	PREPARANDO HELP
	---------------------------------------------------------------------*/ 
	aAdd(aHelp,{"TSK_TIPUSE",STR0450+ ". " + STR0623 + STR0622,Nil,Nil}) //"Indica o tipo do funcionário"##"Informe: "##"1=Funcionário RH;2=Funcionário MNT;3=Contato"
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC9VER
Funcao que valida se precisa executar outro update anteriormente.

@author Rodrigo Luan Backes
@since 02/08/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC9VER()
	
	Local lOkTSK := NGCADICBASE('TSK_TIPUSE','A','TSK',.F.)
	
	If IsInCallStack("NGCRIAUPD") .and. !lOkTSK
		NGUpdObserv( STR0621 , .F. ) //"Antes deste update ser aplicado, deverá ser executado o UPDMNT87. Para mais informações consulte o boletim técnico de código TPUIMZ."
	EndIf
	
Return lOkTSK

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC9FIM
Efetua atualização na base de acordo com alterações efetuadas no início
do update.

@author Rodrigo Luan Backes
@since 02/08/2016
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTC9FIM()
	
	Local lTipUse	:= .F.
	Local aOldArea	:= GetArea()
	
	//Verifica se o UPDMNTC9 já foi rodado para não alterar os registros
	cAliasQry := GetNextAlias()
	cQuery := " SELECT * " 
	cQuery += " FROM " + RetSqlName("TSK")
	cQuery += " WHERE TSK_TIPUSE = '3' "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	dbSelectArea(cAliasQry)
	dbGoTop()
	
	If !BoF() .And. !EoF()
		lTipUse := .T.
	Endif
	
	(cAliasQry)->(DbCloseArea())
	RestArea(aOldArea)
	
	//Se update está sendo rodado pela segunda vez não altera os registros
	If !lTipUse
		DbSelectArea("TSK")
		DbSetOrder(1)
		DbGoTop()
		While !EoF()
			If Empty(TSK->TSK_TIPUSE) .And. TSK->TSK_TIPUSE == '2'
				RecLock("TSK",.F.)
				TSK->TSK_TIPUSE := '3'
				MsUnlock("TSK")
			EndIf
			DbSkip()
		End While
	EndIf
    
Return
