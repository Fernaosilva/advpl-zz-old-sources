#INCLUDE "JURA208.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA208
Migrador de dados

@author Felipe Bonvicini Conti
@since 08/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA208()
Local oBrowse

oBrowse := FWMarkBrowse():New()
oBrowse:SetDescription( STR0007 ) // "Migrador de dados"
oBrowse:SetAlias( "NX3" )
oBrowse:SetLocate()
//oBrowse:DisableDetails()
oBrowse:SetFieldMark( "NX3_OK" )
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
JurSetLeg( oBrowse, "NX3" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Felipe Bonvicini Conti
@since 08/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA208", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA208", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA208", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA208", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA208", 0, 8, 0, NIL } ) // "Imprimir"
aAdd( aRotina, { "Migrar", 'J208Mig()'   , 0, 6, 0, NIL } ) // "Migrar"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View do Migrador de dados

@author Felipe Bonvicini Conti
@since 08/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel        := FWLoadModel( "JURA208" )
Local oStructMaster := FWFormStruct( 2, "NX3" )
Local oStrucMIG1    := J208AStruct( 2, "MIG1" )
Local oStrucMIG2    := J208AStruct( 2, "MIG2" )

oStructMaster:RemoveField("NX3_OK")
oStructMaster:RemoveField("NX3_XML")

oStrucMIG1:RemoveField("MIG1_CNX3")
oStrucMIG2:RemoveField("MIG2_CNX3")

JurSetAgrp( 'NX3',, oStructMaster )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA208_VIEW", oStructMaster, "NX3MASTER"  )
oView:AddGrid ( "JURA208_MIG1", oStrucMIG1, "MIG1DETAIL"  )
oView:AddGrid ( "JURA208_MIG2", oStrucMIG2, "MIG2DETAIL"  )

oView:CreateHorizontalBox( "FORMFIELD", 20 )
oView:CreateHorizontalBox( "FORMGRID", 80 )

oView:CreateFolder("FOLDER_01" , "FORMGRID" )
oView:AddSheet( "FOLDER_01", "ABA_MIG1", "Campos"	) //"Campos"
oView:AddSheet( "FOLDER_01", "ABA_MIG2", "Dependências" ) //"Variáveis"

oView:CreateVerticalBox( "BOXCAMPOS", 100,,, "FOLDER_01", "ABA_MIG1" )
oView:CreateVerticalBox( "BOXDEPEND", 100,,, "FOLDER_01", "ABA_MIG2" )

oView:SetOwnerView( "JURA208_VIEW", "FORMFIELD" )
oView:SetOwnerView( "JURA208_MIG1", "BOXCAMPOS" )
oView:SetOwnerView( "JURA208_MIG2", "BOXDEPEND" )

oView:SetDescription( STR0007 ) // "Migrador de dados"
oView:EnableControlBar( .T. )

oView:AddUserButton( "Adicionar Campos", 'AVGLBPAR1', { |oView| J208Campos(oView) } ) // ""
oView:AddUserButton( "Atualzar Tablas Relacionadas", 'AVGLBPAR1', { || J208RunAtuRela() } ) // ""

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados do Migrador de dados

@author Felipe Bonvicini Conti
@since 08/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel        := NIL
Local oStructMaster := FWFormStruct( 1, "NX3" )
Local oStrucMIG1    := J208AStruct( 1, "MIG1" )
Local oStrucMIG2    := J208AStruct( 1, "MIG2" )

oStructMaster:RemoveField("NX3_OK")
oStrucMIG1:RemoveField("MIG1_CNX3")
oStrucMIG2:RemoveField("MIG2_CNX3")

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA208", /*Pre-Validacao*/, {|oModel| J208Ok(oModel)}, {|oModel| J208Commit(oModel)} /*Commit*/,/*Cancel*/)
oModel:SetDescription( STR0008 ) // "Modelo de Dados do Migrador de dados"

oModel:AddFields( "NX3MASTER", NIL, oStructMaster, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid( "MIG1DETAIL", "NX3MASTER" /*cOwner*/, oStrucMIG1,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/, {|oGrid| LoadMIG1(oGrid)} )
oModel:AddGrid( "MIG2DETAIL", "NX3MASTER" /*cOwner*/, oStrucMIG2,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/, {|| {} } )

oModel:GetModel( "NX3MASTER" ):SetDescription( STR0009 ) // "Tabelas a serem migradas"
oModel:GetModel( "MIG1DETAIL" ):SetDescription( STR0010 ) // "Campos das tabelas a serem migradas"
oModel:GetModel( "MIG2DETAIL" ):SetDescription( "Tabelas relacionadas" ) // "Campos das tabelas a serem migradas"

oModel:GetModel( "MIG1DETAIL" ):SetUniqueLine( { "MIG1_NEW" } )
oModel:GetModel( "MIG2DETAIL" ):SetUniqueLine( { "MIG2_TBL" } )

oModel:SetRelation( "MIG1DETAIL", { { "MIG1_CNX3", "NX3_COD" } }, "MIG1_CNX3" )
oModel:SetRelation( "MIG2DETAIL", { { "MIG2_CNX3", "NX3_COD" } }, "MIG2_CNX3" )

oModel:SetLoadXML( { |oModel, lCopy| J208Load( oModel, lCopy ) } )

oModel:SetOptional( "MIG2DETAIL", .T.)

JurSetRules( oModel, 'NX3MASTER',, 'NX3' )
JurSetRules( oModel, 'MIG1DETAIL',, 'MIG1' )
JurSetRules( oModel, 'MIG2DETAIL',, 'MIG2' )

Return oModel

//------------------------------------------------------------------------
/*/{Protheus.doc} J208Load
Carga dos dados

@author Felipe Bonvicini Conti
@since 08/03/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function J208Load(oModel, lCopy)
Local cRet       := ""
Local nOperation := oModel:GetOperation()

	If ( nOperation <> MODEL_OPERATION_INSERT ) .OR. lCopy
		cRet := NX3->NX3_XML
	EndIf

Return cRet

//------------------------------------------------------------------------
/*/{Protheus.doc} J208Commit
Commit do Model

@author Felipe Bonvicini Conti
@since 08/03/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function J208Commit(oModel)
Local nOperation := 0

	nOperation := oModel:GetOperation()
	
	Begin Transaction

	If  nOperation == MODEL_OPERATION_DELETE
		RecLock( "NX3", .F. )
		dbDelete()
		MsUnlock()
	Else
		RecLock( "NX3", ( nOperation == MODEL_OPERATION_INSERT ) )
		NX3->NX3_COD    := oModel:GetValue( "NX3MASTER", "NX3_COD" )
		NX3->NX3_NEW    := oModel:GetValue( "NX3MASTER", "NX3_NEW" )
		NX3->NX3_OLD    := oModel:GetValue( "NX3MASTER", "NX3_OLD" )
		NX3->NX3_MDL    := oModel:GetValue( "NX3MASTER", "NX3_MDL" )
		NX3->NX3_MIGRA  := oModel:GetValue( "NX3MASTER", "NX3_MIGRA" )
		NX3->NX3_ENVTOP := oModel:GetValue( "NX3MASTER", "NX3_ENVTOP" )
		NX3->NX3_XML    := oModel:GetXMLData( ,MODEL_OPERATION_UPDATE,,,.F.)
		MsUnlock()
	EndIf

	End Transaction

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J208GetSeq
Sequencia de linhas.

@author Felipe Bonvicini Conti
@since 09/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J208GetSeq()
Local cRet := "01"
Local oModel, oModelMIG1
Local aSeq := {}
Local nMax := 0
Local nI

	If __Readvar $ "M->MIG1_SEQ"

		oModel     := FWModelActive()
		oModelMIG1 := oModel:GetModel("MIG1DETAIL")

		//If Empty(oModelMIG1:GetValue("MIG1_SEQ"))
		For nI := 1 to oModelMIG1:Length()
			aAdd(aSeq, oModelMIG1:GetValue("MIG1_SEQ", nI))
		Next

		If !Empty(aSeq)
			aSort(aSeq)
			nMax := Val(aSeq[LEN(aSeq)])+1
			cRet := STRZERO(nMax, 2)
		EndIf

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadMIG1
Ordernação do grid MIG1

@author Felipe Bonvicini Conti
@since 09/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadMIG1(oGrid)
Local nOperacao := oGrid:GetModel():GetOperation()
Local aStruct   := oGrid:oFormModelStruct:GetFields()
Local nAt       := 0
Local aRet      := {}

If nOperacao <> OP_INCLUIR .And. .F.
	
	aRet := FormLoadGrid( oGrid )
	
	// Ordena crescente pela sequência
	If ( nAt := aScan( aStruct, { |aX| aX[MODEL_FIELD_IDFIELD] == 'MIG1_SEQ' } ) ) > 0
		aSort( aRet,,, { |aX,aY| aX[2][nAt] < aY[2][nAt] } )
	EndIf
	
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208Ok
Função para validar o pos valid do model.

@author Felipe Bonvicini Conti
@since 10/01/13
/*/
//-------------------------------------------------------------------
Static Function J208Ok(oModel)
Local lRet       := .T.
Local aFind      := {}
Local oModelMIG1 := oModel:GetModel("MIG1DETAIL")

	If (oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR) // Inclusão ou Alteração

		aFind := JFindMdlM(oModelMIG1, "Empty(FwFldGet('MIG1_OLD')) .And. Empty(FwFldGet('MIG1_VLR'))", {"POSICAO"})
		If !Empty(aFind)
			oModelMIG1:GoLine(aFind[1])
			JurMsgErro("Todas as linhas devem estar com "+AllTrim(RetTitle("MIG1_OLD"))+" ou "+;
			           AllTrim(RetTitle("MIG1_VLR"))+" preenchidos. Verifique!")
			lRet := .F.
		EndIf

		If lRet
			lRet := J208RunAtuRela(oModel)
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208RunAtuRela
Função para mostrar a MsgRun

@author Felipe Bonvicini Conti
@since 11/03/13
/*/
//-------------------------------------------------------------------
Static Function J208RunAtuRela(oModel)
Local lRet

	MsgRun( "Aguarde...", "Atualizando", {|| lRet := J208AtuRela(oModel) } ) //"Aguarde... Marcando Registros"###"Marcar Todos"

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208AtuRela
Função para atualziar as tabelas relacionadas.

@author Felipe Bonvicini Conti
@since 11/03/13
/*/
//-------------------------------------------------------------------
Static Function J208AtuRela(oModel)
Local lRet       := .T.
local aRelations := {}
Local oModelMIG2
Local nQtd, nI

Default oModel := FwModelActive()

	oModelMIG2 := oModel:GetModel("MIG2DETAIL")
	aRelations := JurRelaSX9(FwFldGet("NX3_NEW"), .F., 2)

	If JMdlNewLine(oModelMIG2)
		oModelMIG2:DeleteLine()		
	EndIf
	
	nQtd := Len(aRelations)
	If nQtd > 0

		For nI := 2 to nQtd // Pulo o 1° pois eh a própia tabela.

			aFind := JFindMdl(oModelMIG2, "MIG2_TBL", aRelations[nI], {"POSICAO"})
			If Empty(aFind)
			  nQtLin := oModelMIG2:GetQtdLine()
		    oModelMIG2:AddLine()
		    nPos := oModelMIG2:nLine
		    If oModelMIG2:nLine <= nQtLin
			    lRet := .F.
					JurMsgErro("Erro ao adicionar linha") // "Erro ao adicionar linha"
					Exit
				EndIf
			Else
				oModelMIG2:Goline(aFind[1])
			EndIf

			If lRet
				oModelMIG2:LoadValue("MIG2_TBL", aRelations[nI])
				oModelMIG2:LoadValue("MIG2_OK", J208Migred(aRelations[nI]))
			EndIf

		Next

		oModelMIG2:GoLine(1)

	EndIf

	For nI := 1 to oModelMIG2:Length()
		If aScan(aRelations, oModelMIG2:GetValue("MIG2_TBL", nI)) == 0
			oModelMIG2:Goline(nI)
			oModelMIG2:DeleteLine()
		EndIf
	Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208Migred
Função para verificar se a tabela ja foi migrada.

@author Felipe Bonvicini Conti
@since 11/03/13
/*/
//-------------------------------------------------------------------
Function J208Migred(cTable)
Local lRet := .T.
Local cQry := ""
Local aSQL := {}
Local nI   := 1

Default cTable := ""

	cQry += " SELECT NX3.NX3_MIGRA " + CRLF
	cQry += "   FROM "+RetSqlname('NX3')+" NX3 " + CRLF
 	cQry += "  WHERE NX3.NX3_FILIAL = '"+xFilial("NX3")+"' " + CRLF
	cQry += "    AND NX3.NX3_NEW = '"+cTable+"' " + CRLF
	cQry += "    AND NX3.D_E_L_E_T_ = ' ' " + CRLF
	aSQL := JurSQL(cQry, "NX3_MIGRA")

	If !Empty(aSQL)
		For nI := 1 to Len(aSQL)
			If(lRet, lRet := (aSQL[nI][1] == "T"), )
		Next
	Else
		lRet := .F.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208Campos
Função utilizada para buscar todos os campos da tabela do Protheus informada.

@author Felipe Bonvicini Conti
@since 10/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J208Campos(oView)
Local lRet       := .T.
Local oModel     := oView:GetModel()
Local oModelMIG1 := oModel:GetModel("MIG1DETAIL")
Local cTblNew    := AllTrim(oModel:GetValue("NX3MASTER", "NX3_NEW"))
Local cMdl       := AllTrim(oModel:GetValue("NX3MASTER", "NX3_MDL"))
Local cCampo     := ""
Local aStru      := {}
Local nI, nQtLin

	If (oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR) // Inclusão ou Alteração

		If (lRet := !Empty(cTblNew) .And. APMsgYesNo("Serão inseridos todos os campos da tabela "+cTblNew+" continuar?")) //""
	
			If Empty(cMdl)
				aStru := JGetSX3("X3_ARQUIVO == '"+cTblNew+"' .And. X3_CONTEXT == 'R'", {"X3_CAMPO", "X3_TIPO"})
			Else
				aStru := JGetSX3("X3_ARQUIVO == '"+cTblNew+"'", {"X3_CAMPO", "X3_TIPO"})
			EndIf

			For nI := 2 to Len(aStru) // Pulamos o 1° pois é o campo FILIAL
				cCampo := AllTrim(aStru[nI][1])
			  IF Empty(JFindMdlM(oModelMIG1, "AllTrim(FwFldGet('MIG1_NEW')) == '"+cCampo+"' ", {"POSICAO"}))
				  nQtLin := oModelMIG1:GetQtdLine()
			    If oModelMIG1:AddLine() > nQtLin .Or. JMdlNewLine(oModelMIG1)
				    IIF( lRet, lRet := oModelMIG1:SetValue("MIG1_NEW", cCampo)       , )
				    IIF( lRet, lRet := oModelMIG1:SetValue("MIG1_TIPO", aStru[nI][2]), )
			    Else
				    lRet := .F.
					EndIf

					If !lRet
						JurMsgErro("Erro ao criar linha!") // "Erro ao criar linha!"
						Exit						
					EndIf

				EndIf
			Next

			oModelMIG1:GoLine(1)

		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208GetNameSX2
Função para retornar o nome da tabela da MIG2

@author Felipe Bonvicini Conti
@since 12/03/13
/*/
//-------------------------------------------------------------------
Function J208GetNameSX2(oModel)
Local cRet   := ""
Local cValue := ""
Local oModelMIG2

Default oModel := FwModelActive()

	oModelMIG2 := oModel:GetModel("MIG2DETAIL")

	If oModelMIG2:GetLine() > 0
		cValue := oModelMIG2:GetValue('MIG2_TBL')
		If !Empty(cValue)
			cRet := AllTrim(InfoSX2(cValue, 'X2_NOME'))
		EndIf
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208MIGRAR
Função para migrar os dados de um BD a outro.

@author Felipe Bonvicini Conti
@since 09/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J208MIGRAR()
Local lRet     := .T.
Local aArea    := GetArea()
Local oMigrate := JurMigrador():New()

	oMigrate:SetForceModel(.T.)
	If oMigrate:SetRecnoNX3( NX3->(Recno()) )
		lRet := oMigrate:Migrate()
	EndIf
	oMigrate:Destroy()

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208Mig()
Função para mostrar tela de migrações.

@author Felipe Bonvicini Conti
@since 15/03/13
/*/
//-------------------------------------------------------------------
Function J208Mig()
Local lRet := .T.
Local oLayer := FWLayer():new()
Local oDlg := MSDialog():New(0,0,400,800,"Controle de migração",,,,,CLR_BLACK,CLR_WHITE,,,.T.)  
Local oTree

	oLayer:init(oDlg,.F.)
	oLayer:addCollumn('Col01',25,.F.)
	oLayer:addCollumn('Col02',75,.F.)
	oLayer:addWindow('Col01','C1_Win01','Selecionadas',100,.F.,.F.,{|| /*Clique*/ },,{|| Alert("Janela 01 recebeu foco!") })
	oLayer:addWindow('Col02','C2_Win01','Dependências',100,.F.,.F.,{|| /*Clique*/ },,{|| Alert("Janela 01 recebeu foco Coluna 2!") })
	oLayer:setColSplit('Col01',CONTROL_ALIGN_RIGHT,,{|| /*Clique*/ })

	oTree := J208NewTree( oLayer:getWinPanel('Col01','C1_Win01') )

	oDlg:Activate(,,,.T.)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J208Mig()
Função para criar a árvore.

@author Felipe Bonvicini Conti
@since 15/03/13
/*/
//-------------------------------------------------------------------
Static Function J208NewTree(oPanel)
Local oTree := DbTree():New(0,0,160,260,oPanel,,,.T.)

		oTree:Align := CONTROL_ALIGN_ALLCLIENT

		// Insere itens
		oTree:AddItem("NUE - TimeSheet","001", "FOLDER6" ,,,,1)
		oTree:AddItem("NUE - TimeSheet","002", "FOLDER6" ,,,,1)
		oTree:TreeSeek("001") // Retorna ao primeiro nível

Return oTree