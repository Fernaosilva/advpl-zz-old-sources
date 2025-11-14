#INCLUDE "JURA144.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"

Static CUserLogado := ""
Static cPart1_old  := ''
Static nUt_old     := CriaVar( "NUE_UTL", .F. )
Static nHrFra_old  := CriaVar( "NUE_TEMPOL", .F. )
Static cMrMin_old  := CriaVar( "NUE_HORAL", .F. )
Static oModelOld   := Nil
Static lIsLancOk   := .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144
Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144()
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local cFiltro    := ""

Private oBrowse  := Nil

oBrowse := FWMBrowse():New()
oBrowse:SetMenuDef('JURA144')
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NUE" )
If FindFunction("JurBrwRev")
	Iif(cLojaAuto == "1", JurBrwRev(oBrowse, "NUE", {"NUE_CLOJA"}), )
EndIf
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NUE" )
JurSetBSize( oBrowse )

If ExistBlock( 'JA144FIL' )
	cFiltro := ExecBlock( 'JA144FIL', .F., .F. )
	If !Empty(cFiltro)
		oBrowse:SetFilterDefault( cFiltro )
	EndIf
EndIf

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
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina   := {}
Local aAux      := {}
Local nI        := 0
Local aUserButt := {}

aAdd( aRotina, { STR0001, "PesqBrw"                 , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA144"         , 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA144"         , 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA144"         , 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA144"         , 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0032, "JA144REVAL(NUE->NUE_COD)", 0, 6, 0, NIL } ) // "Revalorizar"
aAdd( aRotina, { STR0074, "JA144DivTS"              , 0, 5, 0, NIL } ) // "Dividir TS"
aAdd( aRotina, { STR0087, "JCall145"                , 0, 3, 0, NIL } ) // "Oper. em Lote"
aAdd( aRotina, { STR0132, "JA144REPLI()"            , 0, 3, 0, NIL } ) // "Replicar TS"

// Obsoleto, usar o ponto do MVC abaixo
If ExistBlock( 'JA144BTN' )
	aAux := Execblock('JA144BTN', .F., .F.)
	If Valtype( aAux ) == 'A'
		For nI := 1 to Len(aAux)
			aAdd(aRotina, aAux[nI])
		Next
	EndIf
EndIf

// Ponto de entrada para acrescentar botões no menu
If ExistBlock( 'JURA144' )       // Mesmo ID do Modelo de Dados
	aUserButt := ExecBlock( 'JURA144', .F., .F., { NIL , "MENUDEF", 'JURA144' } )
	If ValType( aUserButt ) == 'A'
		aEval( aUserButt, { |aX| aAdd( aRotina, aX ) } )
	EndIf
EndIf

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView        := Nil
Local oModel       := FWLoadModel( "JURA144" )
Local oStructNUE   := FWFormStruct( 2, "NUE" )
Local oStructNW0   := FWFormStruct( 2, "NW0" ) //Dados do Faturamento
Local cLojaAuto    := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local lFSinc       := SuperGetMV("MV_JFSINC",.F.,'2') == '1'

oStructNUE:RemoveField("NUE_TKRET")
oStructNUE:RemoveField("NUE_OK")
oStructNUE:RemoveField("NUE_CPART1")
oStructNUE:RemoveField("NUE_CPART2")
oStructNUE:RemoveField("NUE_CUSERA")
oStructNUE:RemoveField("NUE_CCATEG")
If NUE->(ColumnPos('NUE_COTAC')) > 0 //Proteção
	oStructNUE:RemoveField("NUE_COTAC")
	oStructNW0:RemoveField("NW0_COTAC")
EndIf
If NUE->( FieldPos( "NUE_ACAOLD" )) > 0
	oStructNUE:RemoveField("NUE_ACAOLD")
	oStructNUE:RemoveField("NUE_CCLILD")
	oStructNUE:RemoveField("NUE_CLJLD")
	oStructNUE:RemoveField("NUE_CCSLD")
	oStructNUE:RemoveField("NUE_PARTLD")
	oStructNUE:RemoveField("NUE_CMOTWO")
	oStructNUE:RemoveField("NUE_OBSWO")
	oStructNUE:RemoveField("NUE_CDWOLD")
EndIf
If (cLojaAuto == "1")
	oStructNUE:RemoveField( "NUE_CLOJA" )
	oStructNW0:RemoveField( "NW0_CLOJA" )
EndIf
oStructNW0:RemoveField("NW0_CTS")
oStructNW0:RemoveField("NW0_CPART2")
oStructNW0:RemoveField("NW0_CPART1")
oStructNW0:RemoveField("NW0_TEMPOL")
oStructNW0:RemoveField("NW0_TEMPOR")
oStructNW0:RemoveField("NW0_VALORH")
oStructNW0:RemoveField("NW0_CMOEDA")
oStructNW0:RemoveField("NW0_DMOEDA")

If !lFSinc .And. NW0->(ColumnPos("NW0_CCASCM")) > 0 //Proteção
	oStructNW0:RemoveField( 'NW0_CCLICM' )
	oStructNW0:RemoveField( 'NW0_CLOJCM' )
	oStructNW0:RemoveField( 'NW0_CCASCM' )
EndIf

JurSetAgrp( 'NUE',, oStructNUE )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA144_NUE", oStructNUE, "NUEMASTER"  )
oView:AddGrid(  "JURA144_NW0", oStructNW0, "NW0DETAIL"  )

oView:CreateHorizontalBox( "FORMFIELD" , 60,,,, )
oView:CreateHorizontalBox( "FORMFOLDER", 40,,,, )

oView:CreateFolder('FOLDER_01',"FORMFOLDER")
oView:AddSheet('FOLDER_01','ABA_NW0', STR0028) // Faturamento do Time Sheet
oView:CreateHorizontalBox("FORMFOLDER_NW0",100,,,'FOLDER_01','ABA_NW0')

oView:SetOwnerView( "JURA144_NUE" , "FORMFIELD" )
oView:SetOwnerView( "JURA144_NW0" , "FORMFOLDER_NW0"	)

oView:AddUserButton( STR0016, "GCTIMG32_OCEAN",  { | oView | JURA144Bt1( oView ) } ) //Botão - Corrigir Texto do TS
oView:SetDescription( STR0007 ) // "Time Sheets dos Profissionais"
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NUEMASTER - Dados do Time Sheets dos Profissionais
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNUE := FWFormStruct( 1, "NUE" )
Local oStructNW0 := FWFormStruct( 1, "NW0" )
Local lIsRest    := (Iif(FindFunction("JurIsRest"), JurIsRest(), .F.))
Local oCommit    := JA144COMMIT():New()

oModel:= MPFormModel():New( "JURA144", /*Pre-Validacao*/, {|oM| JA144TUDOK(oM)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUEMASTER", NIL, oStructNUE, {|oM,cFun,cCamp|J144PreVld(oM,cFun,cCamp)}/*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid( "NW0DETAIL" , "NUEMASTER" /*cOwner*/, oStructNW0 ,  /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NW0DETAIL" ):SetDescription( STR0028 ) // Faturamento do Time Sheet

oModel:SetRelation( "NW0DETAIL" , { { "NW0_FILIAL", "xFilial('NW0')" } , { "NW0_CTS", "NUE_COD" } } , "R_E_C_N_O_" )
oModel:GetModel( "NW0DETAIL" ):SetDelAllLine( .T. )

// Bloqueia os campos para alteração
oStructNUE:SetProperty( 'NUE_VALORH' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_CMOEDA' , MODEL_FIELD_NOUPD, .T. )
If !lIsRest
	oStructNUE:SetProperty( 'NUE_CPREFT' , MODEL_FIELD_NOUPD, .T. )
EndIf
oStructNUE:SetProperty( 'NUE_VALOR'  , MODEL_FIELD_NOUPD, .F. )
oStructNUE:SetProperty( 'NUE_VALOR1' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_ANOMES' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_CCATEG' , MODEL_FIELD_NOUPD, .T. )

If NUE->(ColumnPos('NUE_COTAC')) > 0 //Proteção
	oStructNUE:SetProperty( 'NUE_COTAC'  , MODEL_FIELD_NOUPD, .T. )
	oStructNW0:SetProperty( 'NW0_COTAC'  , MODEL_FIELD_NOUPD, .T. )
EndIf

oModel:SetOptional( "NW0DETAIL" , .T. )

oModel:InstallEvent("JA144COMMIT", /*cOwner*/, oCommit)

If !ExistBlock( 'JA144FIL' )
	JurSetRules( oModel, "NUEMASTER",, "NUE",,  )
EndIf

JurSetRules( oModel, "NW0DETAIL",, "NW0",,  )

oModel:SetActivate( {|oM| JA144LOAD(oM)} )

If !lIsRest
	oModel:GetModel( 'NW0DETAIL' ):SetOnlyView ( .T. )
	oStructNW0:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
EndIf

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J144PreVld(oModel)
Função de pré validação do Model NUE.

@author bruno.ritter
@since 29/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144PreVld(oModel,cFun,cCamp)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

	If !lIsLancOk .AND. nOperation == MODEL_OPERATION_UPDATE

		If cCamp != "NUE_DESC" .AND. cCamp != "NUEMASTER"
			lRet := lIsLancOk
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144TUDOK
Validações ao salvar ao salvar o Time-Sheet

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144TUDOK(oModel)
Local lRet      := .T.
Local cIDNUE    := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )
Local lRetEbill := .T.
Local aArea     := GetArea()
Local cAtivTSF  := JurGetDados('NRC',1,xFilial('NRC')+FWFldGet('NUE_CATIVI'),'NRC_FUTURO')
Local cCliFu    := GetMV('MV_JURTS5')
Local cLojFu    := GetMV('MV_JURTS6')
Local cLancTab  := FWFldGet("NUE_CLTAB")
Local aPreFat   := {}
Local nI        := 0
Local cCaso     := ""
Local cClien    := ""
Local cLoja     := ""
Local dDataLC   := CToD( '  /  /  ' )

//Usuário ativo
//"	Corte do faturamento
//"	Caso encerrado
//"	Time-Sheet Futuro
if oModel:GetOperation() == MODEL_OPERATION_INSERT .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE

	lRet := J144PreVal(oModel)  // Valida os direitos do usuário de incluir ou alterar após a data de corte

	If lRet .And. !IsInCallStack( 'JURA063' )
		lRet := J144VHisCa() // Valida se tem o Histórico no caso
	EndIf

	If lRet .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE
		oModel:LoadValue("NUEMASTER", "NUE_CUSERA", JurUsuario(__CUSERID))
		oModel:SetValue("NUEMASTER", "NUE_ALTDT", Date())
	Else
		If oModel:GetOperation() == MODEL_OPERATION_INSERT
			oModel:LoadValue("NUEMASTER", "NUE_CUSERA", "")
			oModel:LoadValue("NUEMASTER", "NUE_ALTDT", CToD( '  /  /  ' ))
		Endif
	EndIF

	If lRet // Validação de TS com data futura
		If FWFldGet('NUE_DATATS') > Date()
			If !(cAtivTSF == '1' .And. FwFldGet('NUE_CCLIEN') == cCliFu .And. FwFldGet('NUE_CLOJA') == cLojFu)
				lRet := .F.
			EndIf
		EndIf

		If !lRet
			JurMsgErro(STR0023) // Cliente/Loja ou Atividade não permite lançamento de Time Sheet com data futura
		EndIf
	EndIf

	If lRet .And. FWFldGet("NUE_SITUAC") == '1'
		lRetEbill := JAUSAEBILL(FWFLDGET("NUE_CCLIEN"),FWFLDGET("NUE_CLOJA"))
		If lRetEbill .And. (Empty(FWFLDGET("NUE_CFASE")) .OR. Empty(FWFLDGET("NUE_CTAREF")) .Or. Empty(FWFLDGET("NUE_CTAREB")))
			JurMsgErro(STR0056) // "É necessário preencher fase, tarefa e atividade de ebilling para este time sheet."
			lRet := .F.
		EndIf
	EndIf

	If lRet
		lRet := oModel:LoadValue('NUEMASTER', 'NUE_ANOMES', JA144ATLAM())
	EndIf

	If lRet
		If Empty(FWFldGet('NUE_CPART1'))
			JurMsgErro(STR0122)  //"O participante lançado não foi preenchido. Verifique!"
			lRet := .F.
		EndIf
		If lRet .And. Empty(FWFldGet('NUE_CPART2'))
			JurMsgErro(STR0123)  //"O participante revisado não foi preenchido. Verifique!"
			lRet := .F.
		EndIf
	EndIf

EndIf

If lRet .And. (oModel:GetOperation() == 4 .Or. oModel:GetOperation() == 5) // Alteração ou Exclusão

	lRet := J144PreVal(oModel)  // Valida os direitos do usuário de incluir ou alterar após a data de corte

	If !Empty(FWFldGet('NUE_CPREFT'))
		lRet := JA144VERPRE(FWFldGet('NUE_CPREFT'), cLancTab, .F.)  //Valida se o Time Sheet tem pré-fatura e valida
	EndIf

	//Se o TS estiver dividido
	If lRet .And. oModel:GetOperation() == 5
		If !(lRet := JA144VE(oModel))
			JurMsgErro(STR0054) // "O Time Sheet não pode ser excluído, pois existe faturamento/wo relacionados."
		EndIf

		If lRet .And. FwFldGet("NUE_TSDIV") == "1"
			If !(lRet := MsgYesNo(STR0083)) //"Este TS está dividido, confirma a exclusão?"
				JurMsgErro(STR0084)  //"O Time Sheet não foi excluido."
			EndIf
		EndIf
	EndIf

EndIf

//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
If lRet .And. (oModel:GetOperation() == MODEL_OPERATION_DELETE .OR. oModel:GetOperation() == MODEL_OPERATION_INSERT) .And. FindFunction("JurBlqLnc")
	cCaso     := oModel:GetValue(cIDNUE, 'NUE_CCASO' )
	cClien    := oModel:GetValue(cIDNUE, 'NUE_CCLIEN')
	cLoja     := oModel:GetValue(cIDNUE, 'NUE_CLOJA' )
	dDataLC   := oModel:GetValue(cIDNUE, 'NUE_DATATS')

	lRet := JurBlqLnc( cClien, cLoja, cCaso, dDataLC, "TS" )
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144CM
Executa rotina ao comitar as alterações no Model

@author Jacques Alves Xavier
@since 17/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144CM(oModel)
Local aArea      := GetArea()
Local aAreaNX0   := NX0->(GetArea())
Local aAreaNX8   := NX8->(GetArea())
Local aAreaNX1   := NX1->(GetArea())
Local lRet       := .T.
Local oModelNW0  := Nil
Local nQtdLine   := 0
Local nLine      := 0
Local cCodTS     := FWFldGet('NUE_COD')
Local cCodPre    := FWFldGet('NUE_CPREFT')
Local cClien     := FWFldGet('NUE_CCLIEN')
Local cLoja      := FWFldGet('NUE_CLOJA')
Local cCaso      := FWFldGet('NUE_CCASO')
Local cCPart     := FWFldGet('NUE_CPART2')
Local lConcluido := FWFldGet('NUE_SITUAC') == '1'
Local cContr     := ""
Local cContrAju  := ""
Local lReval     := .F.
Local aCampos    := {}
Local aContr     := {}

If oModel:GetOperation() != 5
	//Alteração
	If oModel:GetOperation() == 4
		// Se for alteração, sempre considera o parâmetro.
		lReval := .F.

		//Verifica se houve alteração no caso para ajustar / excluir a pré
		If	(!Empty(cCodPre) .AND. ;
			(cClien+cLoja+cCaso <> NUE->NUE_CCLIEN + NUE->NUE_CLOJA + NUE->NUE_CCASO)) .OR. ;
			oModel:GetValue("NUEMASTER", "NUE_ACAOLD") == "1"

			JAALTCASO(cCodPre, "NUEMASTER" ,"NUE", cCodTS, cClien, cLoja, cCaso )

		EndIf
	EndIf

	//Inclusão
	If oModel:GetOperation() == 3
		// Se for inclusão, força o recálculo do TS.
		lReval := .T.

		//Se a inclusão estiver ocorrendo via REST - Integração com o Legal Desk
		If (Iif(FindFunction("JurIsRest"), JurIsRest(), .F.))

			//Exclusão das linhas em branco do modelo quando for inclusão via REST
			oModelNW0 := oModel:GetModel('NW0DETAIL')
			nQtdLine  := oModelNW0:GetQtdLine()
			For nLine := 1 to nQtdLine
				oModelNW0:GoLine(nLine)
				If Empty(oModelNW0:GetValue( "NW0_SITUAC", nLine ))
					oModelNW0:DeleteLine()
				EndIf
			Next

			//Força o recálculo da pré-fatura para criação da NX2 - em situações onde não há TSs na pré-fatura do TS incluído
			If !Empty(cCodPre)
				cContr  := JurGetDados('NX0', 1, xFilial('NX0') + cCodPre, 'NX0_CCONTR')
				cJContr := JurGetDados('NX0', 1, xFilial('NX0') + cCodPre, 'NX0_CJCONT')
				If !Empty(aContr := J202BCntPf(cCodPre, cContr, cJContr, cClien, cLoja, cCaso))
					cContrAju := aContr[3]
				EndIf

				//Ajusta a flag de TS para Sim no Caso
				DbSelectArea("NX1")
				NX1->(dbSetOrder(1)) //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
				If (NX1->( dbSeek( xFilial( 'NX1' )+ cCodPre + cClien + cLoja + cContrAju + cCaso) ) ) .And. NX1->NX1_TS == "2" //Não prevê a criação na NX1 pois a integração só faz inclusão TS em casos da pré

					DbSelectArea("NX1")
					RecLock("NX1",.F.)
					NX1->NX1_TS := "1"
					NX1->(MsUnlock())
					NX1->(DbCommit())

					//Ajusta a flag de TS para Sim no Contrato
					DbSelectArea("NX8")
					NX8->(dbSetOrder(1)) //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR
					If NX8->( dbSeek( xFilial('NX8')+ cCodPre +  cContrAju ))
						RecLock("NX8",.F.)
						NX8->NX8_TS := "1"
						NX8->(msUnlock())
						NX8->(DbCommit())
					EndIf

					DbSelectArea("NX0")
					NX0->(dbSetOrder(1)) //NX0_FILIAL+NX0_COD+NX0_SITUAC
					If NX0->( dbSeek( xFilial('NX0')+ cCodPre ))
						RecLock("NX0",.F.)
						NX0->NX0_TS := '1'
						NX0->(msUnlock())
						NX0->(DbCommit())
					EndIf

					DbSelectArea("NX2")
					NX2->(dbSetOrder(1)) //NX2_FILIAL+NX2_CPREFT+NX2_CPART+NX2_CCLIEN+NX2_CLOJA+NX2_CCONTR+NX2_CCASO+NX2_CODSEQ
					If NX2->( dbSeek( xFilial('NX2')+ cCodPre + cCPart + cClien + cLoja + cContrAju + cCaso ))
						RecLock("NX2",.T.)
						NX2->NX2_FILIAL  := xFilial("NX2")
						NX2->NX2_CPREFT  := cCodPre
						NX2->NX2_CPART   := cCPart
						NX2->NX2_CCLIEN  := cClien
						NX2->NX2_CLOJA   := cLoja
						NX2->NX2_CCONTR  := cContrAju
						NX2->NX2_CCASO   := cCaso
						NX2->NX2_CODSEQ  := PADL(0, tamSX3('NX2_CODSEQ')[1], '0')
						NX2->(MsUnlock() )
						NX2->(DbCommit())
					EndIf

				EndIf

			EndIf

		EndIf

	EndIf
	JurClearLD(oModel, "NUEMASTER", "NUE") //Limpar os campos de operação do Legal Desk
EndIf

aAdd(aCampos,{NUE->NUE_CCLIEN, cClien})
aAdd(aCampos,{NUE->NUE_CLOJA,  cLoja})
aAdd(aCampos,{NUE->NUE_CCASO,  cCaso})
aAdd(aCampos,{NUE->NUE_DATATS, FWFldGet('NUE_DATATS')})
aAdd(aCampos,{NUE->NUE_CPREFT, FWFldGet('NUE_CPREFT')})

JurShowPf('NUE', 'TS', oModel:GetOperation(), aCampos, , lConcluido, cCodTS) //Informa se o TS esta sendo tirado/colocado em um caso que possui pré-fatura

If oModel:GetOperation() == 5 .And. !Empty(cCodPre)
	//Verifica se há outros lançamentos na pré-fatura para cancelá-la se necessário
	If (JurLancPre( cCodPre ) <= 1)
		JA202CANPF( cCodPre )
	EndIf
EndIf

RestArea( aAreaNX1 )
RestArea( aAreaNX8 )
RestArea( aAreaNX0 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J144InTTS
Execução após a gravação dos registros no processo de commit do modelo.

@author Cristina Cintra Santos
@since 21/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144InTTS(oModel)
Local lReval := If(oModel:GetOperation() == 3, .T., .F.)
Local CCodTS := oModel:GetValue("NUEMASTER", "NUE_COD")

	JA144VALTS(CCodTS, lReval, .F.)
	J170GRAVA(oModel, xFilial('NUE') + CCodTS)

Return Nil

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author Cristina Cintra Santos
@since 21/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA144COMMIT FROM FWModelEvent
	Method New()
	Method BeforeTTS()
	Method InTTS()
End Class

Method New() Class JA144COMMIT
Return

Method BeforeTTS(oSubModel, cModelId) Class JA144COMMIT
	JA144CM(oSubModel:GetModel())
Return

Method InTTS(oSubModel, cModelId) Class JA144COMMIT
	J144InTTS(oSubModel:GetModel())
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144TxtTS
Retorna o texto sugerido para a desrição do apontamento de horas
conforme o idioma do contrato

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144TxtTS()
Local oModel
local cTexto    := ""
local cIdioma   := ""
local cFilial   := ""
local cCliente  := ""
local cCaso     := ""
local cLoja     := ""
local cAtiv     := ""

Local cQueryFX  := ""
Local cResQRY  := GetNextAlias()

Local aArea    := GetArea()
Local aAreaNUE := NUE->( GetArea() )

oModel   := FWModelActive()
cCliente := oModel:GetValue("NUEMASTER", "NUE_CCLIEN")
cLoja    := oModel:GetValue("NUEMASTER", "NUE_CLOJA")
cCaso    := oModel:GetValue("NUEMASTER", "NUE_CCASO")
cAtiv    := oModel:GetValue("NUEMASTER", "NUE_CATIVI")

//Retorna o idioma do caso do TS
cQueryFX := " SELECT NVE.NVE_CIDIO IDIOMA"  + CRLF
cQueryFX +=   " FROM " + RetSqlName("NVE") +" NVE " + CRLF
cQueryFX +=  " WHERE NVE.NVE_FILIAL = '"+xFilial("NVE")+"'" + CRLF
cQueryFX +=    " AND NVE.NVE_CCLIEN = '"+cCliente+"'" + CRLF
cQueryFX +=    " AND NVE.NVE_LCLIEN = '"+cLoja+"'" + CRLF
cQueryFX +=    " AND NVE.NVE_NUMCAS = '"+cCaso+"'" + CRLF
cQueryFX +=    " AND NVE.D_E_L_E_T_ = ' '" + CRLF

cQueryFX := ChangeQuery(cQueryFX)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryFX),cResQRY,.T.,.T.)

cIdioma := (cResQRY)->IDIOMA

cQueryFX := ChangeQuery(cQueryFX)
dbSelectArea(cResQRY)
(cResQRY)->( dbCloseArea() )

If !EMPTY(cIdioma)
	cQueryFX := " SELECT R_E_C_N_O_ NR5RECNO" + CRLF
	cQueryFX +=   " FROM " + RetSqlName("NR5") + " NR5 " + CRLF
	cQueryFX +=  " WHERE NR5.NR5_FILIAL = '"+xFilial("NR5")+"'" + CRLF
	cQueryFX +=    " AND NR5.NR5_CTATV =  '"+cAtiv+"'" + CRLF
	cQueryFX +=    " AND NR5.NR5_CIDIOM = '"+cIdioma+"'" + CRLF
	cQueryFX +=    " AND NR5.D_E_L_E_T_ = ' ' " + CRLF

	cQueryFX := ChangeQuery(cQueryFX)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryFX),cResQRY,.T.,.T.)

	If (cResQRY)->NR5RECNO > 0
		NR5->( dbGoTo( (cResQRY)->NR5RECNO ) )
		cTexto := NR5->NR5_TXTPAD
	EndIf

	(cResQRY)->( dbCloseArea() )

Endif

RestArea( aAreaNUE )
RestArea( aArea )

Return cTexto

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144W
Hablita o campo de tempo conforme o tipo de apontamento:
Utilizado na no WHEN do dicionário
Campo de UTs            MV_JURTS2 = '1'
Campo de Huras Frac    MV_JURTS2 = '2'
Campo de Huras Minutos MV_JURTS2 = '3'

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144W( nNomeCampo )
Local aArea     := GetArea()
Local oModel    := FwModelActive()
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )
Local lRet      := .F.
Local cQuery    := ""
Local cResQRY   := GetNextAlias()
Local cCliente  := ""
Local cLoja     := ""
Local cCaso     := ""

nNomeCampo := AllTrim(PADR( nNomeCampo, 10 ))

If oModel:GetId() $ 'JURA144|JURA157'

	cCliente := oModel:GetValue("NUEMASTER", "NUE_CCLIEN")
	cLoja    := oModel:GetValue("NUEMASTER", "NUE_CLOJA")
	cCaso    := oModel:GetValue("NUEMASTER", "NUE_CCASO")

	Do Case
	Case nTipoApon == 1 .and. nNomeCampo $ 'NUE_UTL / NUE_UTR'
		lRet := .T.
	Case nTipoApon == 2 .and. nNomeCampo $ 'NUE_TEMPOL / NUE_TEMPOR'
		lRet := .T.
	Case nTipoApon == 3 .and. nNomeCampo $ 'NUE_HORAL / NUE_HORAR'
		lRet := .T.
	EndCase

	If nNomeCampo == 'NUE_VALOR'
		lRet := !Empty(oModel:GetValue("NUEMASTER", "NUE_VALORH")) .And. oModel:GetValue("NUEMASTER", "NUE_SITUAC") == "1"
	ElseIf nNomeCampo $ 'NUE_VALORH / NUE_VALOR1'
		lRet := .F.
	Elseif "NUE" $ nNomeCampo

		lRet := oModel:GetValue("NUEMASTER", "NUE_SITUAC") == '1'

		If nNomeCampo $ "NUE_CFASE" .And. lRet
			lRet := JAUSAEBILL(cCliente,cLoja) .And. oModel:GetValue("NUEMASTER", "NUE_SITUAC") == '1'
		EndIF

	Elseif "NW1" $ nNomeCampo
		If !Empty( cCliente ) .AND. !Empty( cLoja ) .AND. !Empty( cCaso )

			cQuery := "SELECT NW2.NW2_COD " + CRLF
			cQuery +=  " FROM "+RetSqlName('NUT')+" NUT " + CRLF
			cQuery +=       " INNER JOIN "+RetSqlName('NW3')+" NW3 ON (NW3.NW3_FILIAL = '"+xFilial("NW3")+"' AND  " + CRLF
			cQuery +=                                                " NW3.NW3_CCONTR = NUT.NUT_CCONTR AND " + CRLF
			cQuery +=                                                " NW3.D_E_L_E_T_ = ' ') " + CRLF
			cQuery +=       " INNER JOIN "+RetSqlName('NW2')+" NW2 ON (NW2.NW2_FILIAL = '"+xFilial("NW2")+"' AND " + CRLF
			cQuery += 	                                             " NW2.NW2_COD = NW3.NW3_CJCONT AND " + CRLF
			cQuery +=                                                " NW2.D_E_L_E_T_ = ' ') " + CRLF
			cQuery += " WHERE NUT.NUT_FILIAL = '"+xFilial("NUT")+"' " + CRLF
			cQuery +=   " AND NUT.NUT_CCLIEN = '"+cCliente+"' " + CRLF
			cQuery +=   " AND NUT.NUT_CLOJA = '"+cLoja+"' " + CRLF
			cQuery +=   " AND NUT.NUT_CCASO = '"+cCaso+"' " + CRLF
			cQuery +=   " AND NUT.D_E_L_E_T_ = ' ' " + CRLF

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

			lRet := !(cResQRY)->(EOF()) .AND.  !Empty( (cResQRY)->NW2_COD )

			(cResQRY)->( dbCloseArea() )
		EndIf
	EndIf
ElseIf oModel:GetId() == 'JURA202'

	If nNomeCampo $ 'NUE_VALORH,NUE_VALOR1,NUE_CATIVI,NUE_SIGLA2,NUE_CPART2,NUE_CRETIF,NUE_REVISA,NUE_CGRPCL,NUE_CCLIEN,NUE_CLOJA,NUE_CCASO,NUE_DATATS,NUE_COBRAR'
		lRet := .T.
	ElseIf nNomeCampo $ "NUE_CMOEDA / NUE_VALOR"
		lRet := IsInCallStack( "JA202VAL" )
	Elseif nNomeCampo $ 'NUE_CFASE / NUE_CTAREF / NUE_CTAREB'
		lRet := JAUSAEBILL(oModel:GetValue("NUEDETAIL", "NUE_CCLIEN"),oModel:GetValue("NUEDETAIL", "NUE_CLOJA")) .And. ;
			oModel:GetValue("NUEDETAIL", "NUE_SITUAC") == '1'
	EndIf

	Do Case
	Case nTipoApon == 1 .and. nNomeCampo $ 'NUE_UTR / NX2_UTR'
		lRet := .T.
	Case nTipoApon == 2 .and. nNomeCampo $ 'NUE_TEMPOR / NX2_TEMPOR'
		lRet := .T.
	Case nTipoApon == 3 .and. nNomeCampo $ 'NUE_HORAR / NX2_HORAR'
		lRet := .T.
	EndCase

Else

	If "NUE" $ nNomeCampo
		lRet := oModel:GetValue("NUEDETAIL", "NUE_SITUAC") == '1'
	EndIf

	Do Case
	Case nTipoApon == 1 .and. nNomeCampo $ 'NUE_UTL / NUE_UTR'
		lRet := .T.
	Case nTipoApon == 2 .and. nNomeCampo $ 'NUE_TEMPOL / NUE_TEMPOR'
		lRet := .T.
	Case nTipoApon == 3 .and. nNomeCampo $ 'NUE_HORAL / NUE_HORAR'
		lRet := .T.
	EndCase

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144V1
Realiza as conversões dos tempos lançados / revisados

@param 	cNomeCampo  	Nome do campo a validar
@param lAltLote     	Originado da tela de lote (.T. - Sim / .F. - Não)
@param 	lCasAtv  	    Chamado através dos campos NUE_CATIVI ou NUE_CCASO (.T. - Sim / .F. - Não)

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144V1( cNomeCampo, lAltLote, lCasAtv)
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaNX0   := NX0->(GetArea())
Local cMsg       := ""
Local nMultiplo  := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT
Local lPodeFrac  := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
Local lAtivNaoC  := SuperGetMV( 'MV_JURTS4',, .F. ) //Zera o tempo revisado de atividades nao cobraveis
Local cAtivNaoC  := "1"
Local oModel     := If( oModelOld = nil, FWModelActive(), oModelOld)
Local cConteudo  := ''
Local nInteiro   := 0
Local nDecimal   := 0
Local nUts       := 0
Local cHora      := ""
Local cIdNUE     := ""
Local nTipoCpo   := 0
Local nValorTS   := 0
Local aValorConv := {}
Local cCliente   := ""
Local cLoja      := ""
Local cCaso      := ""
Local dDtCotac   := CtoD("") // data da cotacao da pre-fatura (emissao)
Local cHsMinZr   := Transform(PADL("0", tamSX3('NUE_HORAL')[1], '0'), PesqPict("NUE", "NUE_HORAL")) // CH8177 adotar tamanho e mascara do campo HH:mm

Default lAltLote := .F. // Originado da tela de lote (.T. - Sim / .F. - Não)
Default lCasAtv := .F. // Chamado através dos campos NUE_CATIVI ou NUE_CCASO (.T. - Sim / .F. - Não)

If oModel:GetId() $ "JURA144|JURA144DIV"
	cIdNUE := "NUEMASTER"
ElseIf oModel:GetId() == "JURA202"
	cIdNUE := "NUEDETAIL"
EndIf

cCliente := oModel:GetValue( cIdNUE, "NUE_CCLIEN") // cliente da validação NX0_ALTPER $ '2,3'
cLoja    := oModel:GetValue( cIdNUE, "NUE_CLOJA" ) // loja da validaçao NX0_ALTPER $ '2,3'
cCaso    := oModel:GetValue( cIdNUE, "NUE_CCASO" ) // Caso da validaçao NX0_ALTPER $ '2,3'

If !(valtype(oModel:GetValue( cIdNUE, "NUE_"+ cNomeCampo)) == 'C')
	cConteudo := Str( oModel:GetValue( cIdNUE, "NUE_"+ cNomeCampo))
Else
	cConteudo := oModel:GetValue( cIdNUE, "NUE_"+ cNomeCampo)
EndIf

If cNomeCampo $ 'NUE_UTL / NUE_UTR'
	nTipoCpo := 1
ElseIf cNomeCampo $ 'NUE_TEMPOL / NUE_TEMPOR'
	nTipoCpo := 2
Elseif cNomeCampo $  'NUE_HORAL / NUE_HORAR'
	nTipoCpo := 3
EndIf

nUts      := VAL( JURA144C1(nTipoCpo , 1, cConteudo) )
nHoraFrac := VAL( JURA144C1(nTipoCpo , 2, cConteudo) )
cHora     := Transform(PADL(JURA144C1(nTipoCpo , 3, cConteudo), tamSX3('NUE_HORAL')[1], '0'), PesqPict("NUE", "NUE_HORAL")) // CH8177 adotar tamanho e mascara do campo HH:mm

nInteiro  := Int( nUts )
nDecimal  := nUts - Int( nUts )

If nDecimal <> 0 .AND. !lPodeFrac
	nUts      := VAL( JURA144C1(1 , 1, str(round(nUts,0)) ) )
	nHoraFrac := VAL( JURA144C1(1 , 2, str(round(nUts,0)) ) )
	cHora     := Transform(PADL(JURA144C1(nTipoCpo , 3, cConteudo), tamSX3('NUE_HORAL')[1], '0'), PesqPict("NUE", "NUE_HORAL"))

	cMsg := STR0013 + Alltrim( Str( nMultiplo ) ) + STR0014//'Só é permitido apontar tempos múltipos de '+ Alltrim( Str( nMultiplo ) ) +' minutos '

	lRet := .F.
EndIf

If nUts < 0
	cMsg := STR0088 // "Informe um valor positivo!"
	lRet := .F.
EndIF

dDtCotac := oModel:GetValue( cIdNUE, "NUE_DATATS" )

If IsJura202() .And. !lAltLote .And. !IsInCallStack("JA145ALT2")

	If cIdNUE == "NUEMASTER"
		DbSelectArea("NX0")
		DbSetOrder(1) //
		If DbSeek(xFilial("NX0")+oModel:GetValue(cIdNUE, "NUE_CPREFT"))
			dDtCotac := NX0->NX0_DTEMI
		EndIf
	Else
		dDtCotac	 := oModel:GetValue( "NX0MASTER", "NX0_DTEMI"  )
	EndIf

	//Valida a alteração em um TS dividido pelas alterações de período.
	If (Empty(oModel:GetValue(cIdNUE, "NUE_CPREFT")) .And. cIdNUE == "NUEDETAIL") .Or.;
			J202VldDiv("NUE_CODPAI", oModel:GetValue(cIdNUE, "NUE_COD"))
		cMsg := STR0089 //"Existem alterações de valor pendentes, para efetuar novas alterações cancele as anteriores!"
		lRet := .F.
	EndIf

EndIf

If cNomeCampo $ 'NUE_UTL / NUE_TEMPOL / NUE_HORAL / NUE_UTR / NUE_TEMPOR / NUE_HORAR'
	//Verifica se o tipo de atividade é não cobrável quando o parametro MV_JURTS4 está para zerar TS de Ativ não cobrável
	cAtivNaoC := JurGetDados("NRC", 1, xFilial("NRC") + oModel:GetValue(cIdNUE,"NUE_CATIVI"),"NRC_TEMPOZ")
EndIf

If lRet
	If cNomeCampo $ 'NUE_UTL / NUE_TEMPOL / NUE_HORAL'

		If  (oModel:IsFieldUpdated(cIdNUE,"NUE_UTL") .Or. ;  //CH8177 Somente atualiza os campos se algum dos tipos sofreu alteração
			oModel:IsFieldUpdated(cIdNUE,"NUE_HORAL") .Or.;
				oModel:IsFieldUpdated(cIdNUE,"NUE_TEMPOL"))

			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTL", nUts ), )
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAL", cHora) , )
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOL", nHoraFrac ), )
		EndIf

		//CH8177 SE O LANÇADO FOR IGUAL AO REVISADO OU ZERADO, REPLICA A ALTERAÇÃO PARA O REVISADO
		If  ( oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ) .AND.;
				oModel:IsFieldUpdated(cIdNUE,"NUE_UTL") .And. ( oModel:GetValue(cIdNUE,"NUE_UTR") == nUt_old )
			If lAtivNaoC .And. cAtivNaoC == '2'
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", 0 ), ) // 0
			Else
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", nUts ), ) // 9
			EndIf
		EndIf
		If  ( oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ) .AND.;
				oModel:IsFieldUpdated(cIdNUE,"NUE_HORAL") .And. ( IIF(Empty(oModel:GetValue(cIdNUE,"NUE_HORAR")), cHsMinZr, oModel:GetValue(cIdNUE,"NUE_HORAR")) == cMrMin_old )
			If lAtivNaoC .And. cAtivNaoC == '2'
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHsMinZr ), ) // 00:00
			Else
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHora ), ) //01:30
			EndIf
		EndIf
		If ( oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ) .AND.;
				oModel:IsFieldUpdated(cIdNUE,"NUE_TEMPOL") .And. ( oModel:GetValue(cIdNUE,"NUE_TEMPOR") == nHrFra_old )
			If lAtivNaoC .And. cAtivNaoC == '2'
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", 0 ), ) // 0
			Else
				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", nHoraFrac ), ) //1,5
			EndIf
		EndIf
		If (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4)
			nUt_old    := nUts
			cMrMin_old := cHora
			nHrFra_old := nHoraFrac
		Else
			nUt_old    := CriaVar( "NUE_UTL", .F. )
			cMrMin_old := cHsMinZr
			nHrFra_old := CriaVar( "NUE_TEMPOL", .F. )
		EndIf
	ElseIf lRet .And. (cNomeCampo $ 'NUE_UTR / NUE_TEMPOR / NUE_HORAR')
		If lAtivNaoC .And. cAtivNaoC == '2'
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", 0 ), ) // 0
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHsMinZr ), ) // 00:00
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", 0 ), ) // 0
		Else
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", nUts ), ) // 9
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHora ), ) //01:30
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", nHoraFrac ), ) //1,5
		EndIf
	EndIf

	//NUEDETAIL -> Chamado por pre fatura
	If cIdNUE == "NUEDETAIL"
		nValorTS   := oModel:GetValue( cIdNUE, "NUE_TEMPOR" ) * oModel:GetValue( cIdNUE, "NUE_VALORH")

		nVlOld	   := oModel:GetValue( cIdNUE, "NUE_VALOR1" )

		aValorConv := JA201FConv(oModel:GetValue( cIdNUE, "NUE_CMOED1" ),oModel:GetValue( cIdNUE, "NUE_CMOEDA" ),;
			nValorTS, "1",dDtCotac, /*cCodFImpr*/, oModel:GetValue( cIdNUE, "NUE_CPREFT" ), /*cXFilial*/ )
		If !IsInCallStack("JANX2_VTS") .AND. !IsInCallStack("JANX1_VTS")
			JA202Part(oModel:GetModel(cIdNUE), "-" )
		EndIf

		IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_VALOR",  nValorTS), )
		IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_VALOR1", aValorConv[1]), )

		nDif	:= aValorConv[1] - nVlOld
		If !IsInCallStack("JANX2_VTS") .AND. !IsInCallStack("JANX1_VTS")
			JA202Part(oModel:GetModel(cIdNUE), "+", .T. )
		EndIf

		If !IsInCallStack("JA202ALTP") .AND. !IsInCallStack("JA202VAL3") .AND. !IsInCallStack("JANUE_VTS")
			oModel:LoadValue( "NX1DETAIL", "NX1_VTS",  oModel:GetValue( "NX1DETAIL", "NX1_VTS" ) +  nDif )
			oModel:LoadValue( "NX1DETAIL", "NX1_VHON", oModel:GetValue( "NX1DETAIL", "NX1_VHON") +  nDif )
			oModel:LoadValue( "NX8DETAIL", "NX8_VTS",  oModel:GetValue( "NX8DETAIL", "NX8_VTS" ) +  nDif )
			oModel:LoadValue( "NX0MASTER", "NX0_VTS",  oModel:GetValue( "NX0MASTER", "NX0_VTS" ) +  nDif )
		EndIf

	EndIf

EndIf

If lRet .And. !IsJura202() //Não revaloriza TS alterados pela pré-fatura
	lRet := JA144VALTS( FwFldGet("NUE_COD"), .T., !JurIsRest() )
EndIf

If !lRet .and. !Empty(cMsg)
	JurMsgErro(cMsg)
EndIf

RestArea(aAreaNX0)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144C1()
Retorna o valor no tipo de apontamento origem convertido no tipo de apontamento de destino
Melhoria na precisão de casas decimais usando decimal de ponto flutuante.

@param  nTipoOrig   Tipo de apontamento origem ( 1- Uts, 2-Hora Fracionada, 3-Hora:minuto)
@param  nTipoDest   Tipo de apontamento destino ( 1- Uts, 2-Hora Fracionada, 3-Hora:minuto)
@param  cValor      Valor a ser convertido

@Return cRet        String com o valor convertido para o tempo do apontamento

@author Luciano Pereira dos Santos
@since 24/01/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Function JURA144C1(nTipoOrig, nTipoDest, cValor)
Local cRet    := ""
Local nUt     := 0
Local nHFrac  := 0
Local cTempo  :='0'
Local nCfgUT  := SuperGetMV( 'MV_JURTS1',, 10  )
Local nDec    := 20

If nTipoOrig == nTipoDest
	cRet := cValor
Else
	If nTipoOrig == 1 .AND. nTipoDest == 3

		nHFrac  := Val(cValToChar(cValor)) * nCfgUT / 60
		cTempo  := strzero( int(nHFrac) ,2) + ':' +  strzero( round(  ( nHFrac - int(nHFrac) ) * 60,0) ,2 )
		cRet    := cTempo

	ElseIf nTipoOrig == 1 .AND. nTipoDest == 2

		nHFrac    := DEC_MUL( DEC_CREATE(cValToChar(cValor),64,nDec) ,(DEC_DIV(DEC_CREATE(cValToChar(nCfgUT),64,nDec), DEC_CREATE('60',64,nDec))) )
		cRet      := cValToChar(DEC_RESCALE(nHFrac,nDec,0))

	ElseIf nTipoOrig == 3 .AND. nTipoDest == 1

		nHoraFrac := Val( SubStr( cValor, 0, AT(':', cValor)-1 ) )  + ( Val( SubStr( cValor, AT(':', cValor)+1, 2 ) ) /60 )
		nUt	      := ( nHoraFrac * 60 ) / nCfgUT
		cRet      := cValToChar( nUt )

	ElseIf nTipoOrig == 3 .AND. nTipoDest == 2

		nHoraFrac := Val( SubStr( cValor, 0, AT(':', cValor)-1 ) )   + ( Val( SubStr( cValor, AT(':', cValor)+1, 2 ) ) /60 )
		cRet      := cValToChar( nHoraFrac )

	ElseIf nTipoOrig == 2 .AND.  nTipoDest == 1

		nHFrac    := DEC_MUL( DEC_CREATE(cValToChar(cValor),64,nDec) ,(DEC_DIV(DEC_CREATE('60',64,nDec), DEC_CREATE(cValToChar(nCfgUT),64,nDec))) )
		cRet      := cValToChar(DEC_RESCALE(nHFrac ,nDec ,0))

	ElseIf nTipoOrig == 2 .AND. nTipoDest == 3
	
		cValor := cValToChar(cValor)
		cTempo := strzero( int(val(cValor)) ,2) + ':' +  strzero( round(  ( val(cValor) - int(val(cValor)) ) * 60,0) ,2 )

		cRet := cTempo
	EndIf
EndIf

If at("*", cTempo)  > 0
	cRet := "****"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144TEMPR()
Função para sugerir os Tempos revisados do Lançamento

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144TEMPR()
Local lRet       := .T.
Local oModel     := If( oModelOld = nil, FWModelActive(), oModelOld)
Local nTipoApon  := SuperGetMV( 'MV_JURTS2',,  1 ) //Indiqua qual o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Hora Minuto (HH:MM)
Local nOperation := oModel:GetOperation()
Local cIdNUE     := IIf( IsJura202(), "NUEDETAIL",  "NUEMASTER" )
Local cUTR       := ""
Local cTEMPOR    := ""
Local cHORAR     := ""

If nOperation == 3 .OR. nOperation == 4
	If nTipoApon == 1
		cUTR := oModel:GetValue(cIdNUE, "NUE_UTR")
		lRet := Empty( cUTR ).OR.(cPart1_old == cUTR )
		nUt_old := oModel:GetValue(cIdNUE, "NUE_UTL")
	ElseIF nTipoApon == 2
		cTEMPOR := oModel:GetValue(cIdNUE, "NUE_UTR")
		lRet := Empty( cTEMPOR ).OR.(cPart1_old == cTEMPOR )
		nHrFra_old := oModel:GetValue(cIdNUE, "NUE_TEMPOL")
	ElseIf nTipoApon == 3
		cHORAR := oModel:GetValue(cIdNUE, "NUE_UTR")
		lRet := Empty( cHORAR ).OR.(cPart1_old == cHORAR )
		cMrMin_old := oModel:GetValue(cIdNUE, "NUE_HORAL")
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144LOAD()
Função para sugerir os Tempos revisados do Lançamento

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144LOAD(oModel)
Local lRet := .T.
Local cClien  := oModel:GetValue("NUEMASTER","NUE_CCLIEN")
Local cLoja   := oModel:GetValue("NUEMASTER","NUE_CLOJA")
Local cCaso   := oModel:GetValue("NUEMASTER","NUE_CCASO")
Local dDataLC := oModel:GetValue("NUEMASTER","NUE_DATATS")
Local nOpc    := oModel:GetOperation()

nUt_old    := oModel:GetValue("NUEMASTER","NUE_UTL")
nHrFra_old := oModel:GetValue("NUEMASTER","NUE_TEMPOL")
cMrMin_old := oModel:GetValue("NUEMASTER","NUE_HORAL")

If nOpc == 3 .And. IsInCallStack('JA144REPLI') //Rotina de replica de time sheet
	JA144SGNUE(NUE->NUE_COD,oModel)
EndIf

If nOpc == 4
	lIsLancOk := JurBlqLnc( cClien, cLoja, cCaso, dDataLC, "TS", "2" )
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NVE
Rotina para consulta padrão de caso , considerando o parâmetro dias de encerramento do caso e as permissões do participante logado.
Uso Geral.

@param  cMaster   Nome do master
@param  cGrupo    Nome do campo de cliente
@param  cCliente  Nome do campo de cliente
@param  cLoja     Nome do campo de loja

@Return cRet      Comando para filtro

@sample
@#JA144NVE('NUEMASTER','NUE_CGRPCL','NUE_CCLIEN','NUE_CLOJA') //Não pode ter espaços

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144NVE(cMaster, cGrupo, cCliente, cLoja)
Local cRet      := "@#@#"

If IsInCallStack( 'JA144DIVTS' )
	cRet := JURNVE(cMaster, cCliente, cLoja)
Else
	cRet := JANVELANC(cMaster, cGrupo, cCliente, cLoja, "NVE_LANTS")
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144EXECP
função para exetucar rotinas para os campos:
- Preenche o Grupo, Cliente e Loja ao digitar o caso quando a numeração única
- Preenche o Grupo, ao digitar Cliente e Loja

@param   cCampo  Nome do campo que executará o gatilho
@Return  cRet    Indica se a validação foi bem sucedida ou não( .T. / .F. )

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144EXECP(cCampo)
Local lRet     	:= .T.
Local aArea		:= GetArea()
Local aAreaNVE	:= NVE->(GetArea())
Local oModel   	:= FWModelActive()
Local cIDNUE    := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )

//              Alias, Struct    , Cod. Grupo  , Cod. Cliente, Cod. Loja  , Cod. Caso  , Des. Grupo  , Des. Cliente, Des. Caso
lRet := JRVLDCP("NUE", cIDNUE    , "NUE_CGRPCL", "NUE_CCLIEN", "NUE_CLOJA", "NUE_CCASO", "NUE_DGRPCL", "NUE_DCLIEN", "NUE_DCASO" )

If lRet .And. !Empty(cCampo)
	If oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4
		If cCampo == 'NUE_CCLIEN' .And. !Empty(oModel:GetValue('NUEMASTER','NUE_CLOJA'))
			oModel:LoadValue(cIDNUE, 'NUE_CLTAB', '')
			oModel:LoadValue(cIDNUE, 'NUE_DLTAB', '')
		EndIf

		If cCampo == 'NUE_CLOJA'
			oModel:LoadValue(cIDNUE, 'NUE_CLTAB', '')
			oModel:LoadValue(cIDNUE, 'NUE_DLTAB', '')
		EndIf
	EndIf
Endif

RestArea(aAreaNVE)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLCLI
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLCLI(cCampo)
Local lRet := .T.
Local lAltLote  := IsInCallStack( 'JA145ALT2' )
Local oModel    := FWModelActive()
Local cIDNUE    := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )

If !Empty(cCampo)

	lRet := JAVLDCPLAN(cIDNUE, "NUE_CCLIEN", "NUE_CLOJA", "NUE_CCASO", cCampo,"NVE_LANTS", "NUE_CPREFT")

	If !lRet
		JurMsgErro(STR0064 + Chr(13) + Chr(10) + STR0065 + Chr(13) + Chr(10) + STR0066)
	EndIf

Endif

If lRet .And. cCampo == "NUE_CCASO" .And. !Empty(FwFldGet("NUE_CCASO"))
	JA144VALTS( FwFldGet("NUE_COD"), .T., !JurIsRest() )
EndIf

If lRet
	lRet := JURA144V1("UTR", lAltLote, .T.) // verifica se o tipo de atividade e nao cobravel e atualiza os valores do ts
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLDEB
Função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return lRet	 	Indica se a validação foi bem sucedida ou não( .T. / .F. )

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLDEB(cCampo)
Local lRet     := .T.
Local cCodFase := ""

If NUE->(ColumnPos( "NUE_CDOC" )) > 0    
	Do Case
	Case cCampo == "NUE_CFASE"
		lRet := !Empty(JurGetDados("NRY",5,xFilial("NRY")+FwFldGet("NUE_CFASE")+FwFldGet("NUE_CDOC"),"NRY_CFASE"))
	Case cCampo == "NUE_CTAREF"
		cCodFase := JurGetDados("NRY",5,xFilial("NRY")+FwFldGet("NUE_CFASE")+FwFldGet("NUE_CDOC"),"NRY_COD")
		lRet     := !Empty(JurGetDados("NRZ",2,xFilial("NRZ")+FwFldGet("NUE_CDOC")+cCodFase+FwFldGet("NUE_CTAREF"),"NRZ_CTAREF"))
	Case cCampo == "NUE_CTAREB"
		lRet := !Empty(JurGetDados('NS0',2,xFilial('NS0')+FwFldGet("NUE_CDOC")+FwFldGet("NUE_CTAREB"), 'NS0_CATIV'))
	End Case
Else
	Do Case
	Case cCampo == "NUE_CFASE"
		lRet := JAEBILLCPO(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CFASE"), )
	Case cCampo == "NUE_CTAREF"
		lRet := JAEBILLCPO(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CFASE"), FwFldGet("NUE_CTAREF"))
	Case cCampo == "NUE_CTAREB"
		lRet := JAEBILLATV(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CTAREB"))
	End Case
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLCPO
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLCPO(cCampo)
Local lRet       := .T.
Local oModel     := FWModelActive()
Local nOperation := oModel:GetOperation()
Local aArea      := GetArea()
Local lAltLote   := IsInCallStack( 'JA145ALT2' )
Local cIdNUE     := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )
Local cMsg       := ""
Local lRetPtoE   := .T.
Local lPE144Vlc  := .F.
Local cRetif     := ""
Local cAtivi     := ""

If (lPE144Vlc := ExistBlock("PE144VLC"))
	If Valtype(lRetPtoE := ExecBlock("PE144VLC",.F.,.F.,{cCampo,oModel,cIdNUE})) != "L"
		lPE144Vlc := .F.
	EndIf
EndIf

if (nOperation == 3 .OR. nOperation == 4 )
	Do Case
	Case cCampo == "NUE_CPART1"
		If !lPE144Vlc
			lRet := ExistCpo("RD0", oModel:GetValue(cIdNUE, "NUE_CPART1"),1)
		Else
			lRet := lRetPtoE
		EndIf

		If lRet .And. (Empty( oModel:GetValue(cIdNUE, "NUE_CPART2") ).OR.(cPart1_old == oModel:GetValue(cIdNUE, "NUE_CPART2") ) )
			If !oModel:SetValue(cIdNUE, "NUE_CPART2", oModel:GetValue(cIdNUE, "NUE_CPART1"))
				lRet := .F.
			EndIf
		EndIf
		If !lRet
			cMsg := STR0112 //"O participante lançado não existe ou está inativo. Verifique!"
		EndIf
		cPart1_old := oModel:GetValue(cIdNUE, "NUE_CPART1")

	Case cCampo == "NUE_CPART2"
		If !lPE144Vlc
			lRet := ExistCpo("RD0", oModel:GetValue(cIdNUE, "NUE_CPART2"),1)
		Else
			lRet := lRetPtoE
		EndIf

		If lRet .Or. Empty(oModel:GetValue(cIdNUE, "NUE_CPART2"))
			JA144VALTS( FwFldGet("NUE_COD"), .T., !JurIsRest() )
		EndIf
		If !lRet
			cMsg := STR0113 //"O participante revisado não existe ou está inativo. Verifique!"
		EndIf
	Case cCampo == "NUE_CRETIF"
		If !Empty(cRetif := oModel:GetValue(cIdNUE, "NUE_CRETIF") )
			If !(lRet := JurGetDados('NSB',1,xFilial('NSB')+cRetif,'NSB_ATIVO') == '1')
				cMsg := STR0114 //"O código de retificação não existe ou está inativo. Verifique!"
			EndIf
		EndIf
	Case cCampo == "NUE_CATIVI"
		cAtivi := oModel:GetValue(cIdNUE, "NUE_CATIVI")
		lRet := Empty(cAtivi) .Or. (ExistCpo("NRC",cAtivi,1) .and.;
			JurGetDados('NRC',1,xFilial('NRC')+ cAtivi,'NRC_ATIVO') == '1')
		If lRet
			lRet := JURA144V1("UTR", lAltLote, .T.) // verifica se o tipo de atividade e nao cobravel e atualiza os valores do ts
		EndIf
		If !lRet
			cMsg := STR0115 //"O código de atividade do Time Sheet não existe ou está inativo. Verifique!"
		EndIf

	End Case
EndIf

If!lRet
	If Empty(cMsg)
		JurMsgErro(STR0012) //"Não há registro relacionado a este código"
	Else
		JurMsgErro(cMsg)
	EndIf
Endif

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144F3NRC
Consulta padrão do tipo de atividade

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144F3NRC()
local cIdNUE    := IIf( IsJura202(), "NUEDETAIL",  "NUEMASTER" )

lRet := JURF3NRC(cIdNUE,"NUE_CCLIEN","NUE_CLOJA","NUE_CCASO")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NRC
Retorna a descrição da atividade no idioma do caso do time-Sheet
Uso Geral.
@param 	cMaster 	Nome da estrutura do modelo de dados
				cCpClien 	Nome do campo de cliente do cadastro utilizado
				cCpLoja 	Nome do campo de loja
				cCpCaso 	Nome do campo de caso

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica RD0ATV

@author David G. Fernandes
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144NRC()
Local cRet     := ""

cRet := JurGetDados('NRC',1,xFilial('NRC')+FWFldGet("NUE_CATIVI"),'NRC_DESC')

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DESCS
Funções para retornar a descrição dos campos:
Título do caso
Descrição da atividade no idioma do caso

@param 	cCampo	Ex: "NUE_DCLIEN" ou "NUE_DCASO"

@Return cRet	 A descrição do codigo do campo informado

@author Luciano Pereira dos Santos
@since 25/01/17
@version 2.0
/*/
//-------------------------------------------------------------------
Function JA144DESCS(cCampo)
Local aArea     := GetArea()
Local cRet      := ""
Local oModel    := Nil
Local oModelNX1 := Nil
Local oModelNX0 := Nil

Do Case
Case cCampo == 'NUE_DCASO'
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX1 := oModel:GetModel('NX1DETAIL')
			cRet      := oModelNX1:GetValue('NX1_DCASO')
		Else
			cRet := POSICIONE('NVE',1,xFilial('NVE')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA+NUE->NUE_CCASO,'NVE_TITULO')
		EndIf

Case cCampo == 'NUE_DCLIEN'
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX1 := oModel:GetModel('NX1DETAIL')
			cRet      := oModelNX1:GetValue('NX1_DCLIEN')
		Else
			cRet := POSICIONE('SA1',1,xFilial('SA1')+NUE->NUE_CCLIEN+NUE->NUE_CLOJA, 'A1_NOME' )
		EndIf

	Case cCampo == 'NUE_DGRPCL'
		If !Empty(NUE->NUE_CGRPCL)
			cRet := POSICIONE('ACY',1,XFILIAL('ACY')+NUE->NUE_CGRPCL,'ACY_DESCRI')
		EndIf

	Case cCampo == 'NUE_DLTAB'
		If !Empty(NUE->NUE_CLTAB)
			cRet := SUBSTR(POSICIONE('NV4',1,XFILIAL('NV4')+NUE->NUE_CLTAB,'NV4_DESCRI'),1,20)
		EndIf

	Case cCampo == 'NUE_DFASE'
		If !Empty(NUE->NUE_CFASE)
			cRet := JA144DESFA('NUE_DFASE',.F.)
		EndIf

	Case cCampo == 'NUE_DRETIF'
		If !Empty(NUE->NUE_CRETIF)
			cRet := POSICIONE('NSB',1,XFILIAL('NSB')+NUE->NUE_CRETIF,'NSB_DESC')
		EndIf

	Case cCampo == 'NUE_DTAREF'
		If !Empty(NUE->NUE_CTAREF)
			cRet := JA144DESFA('NUE_DTAREF',.F.)
		EndIf

	Case cCampo == 'NUE_DTAREB'
		If !Empty(NUE->NUE_CTAREB)
			cRet := JA144DESFA('NUE_DTAREB',.F.)
		EndIf

	Case cCampo == 'NUE_DMOED1'
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX0 := oModel:GetModel('NX0MASTER')
			cRet      := oModelNX0:GetValue('NX0_DMOEDA')
		Else
			cRet := POSICIONE('CTO',1,xFilial('CTO')+NUE->NUE_CMOED1,'CTO_SIMB')
		EndIf

	Otherwise
		cRet := ""
	End Case

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144Bt1
	Corrige o texto do Time-Sheet
Uso Geral.
@param 	oView		view de dados da tela

@author David G. Fernandes
@since 22/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144Bt1( oView )
local cIdNUE  := IIf( IsJura202(), "NUEDETAIL",  "NUEMASTER" )
Local oStruct := oView:GetModel(cIdNUE)
Local cMemo   := ''

If (INCLUI .OR. ALTERA )
	If !Empty( oStruct:GetValue("NUE_COD") ) .And. oStruct:CanSetValue("NUE_DESC")
		cMemo := oStruct:GetValue("NUE_DESC")
		JurSpell(,@cMemo)
		oStruct:SetValue("NUE_DESC",cMemo)
	EndIf
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144ATLAM
Função para validar os referências dos campos de contrato envolvido

@param    cCampo  Nome do campo que será validado (Fase / ou Tarefa)

@Return   cRet    Indica se a validação foi bem sucedida ou não( .T. / .F. )

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144ATLAM()
Local oModel := FWModelActive()
Local dData  := oModel:GetValue("NUEMASTER",'NUE_DATATS')
Local cAM    := ' '

cAM := AnoMes(dData)

Return cAM

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DESFA()
Atualiza a descrição da tarefa e-billing.
Melhoria de desempenho pra abertura de tela da pre-fatura.

@param 	 cCampo	 Nome do campo
@param   lModel  Indica se o model está ativado ou não. Utilizado como .F. em inicializador padrão cujo model ainda não está ativo
@Return  cRet    Retorna a descrição conforme o campo

@Obs Não usar JurGetDados em funções de dicionário

@author Luciano Pereira dos Santos
@since  07/01/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Function JA144DESFA(cCampo,lModel)
Local cRet      := ""
Local cCodEbi   := ""
Local cDoc      := ""
Local cFase     := ""
Local cTaref    := ""
Local cAtivEb   := ""
Local oModel    := Nil
Local oModelNUE := Nil
Local cIdNUE    := ""
Local cEmp      := ""
Local lNUECDoc  := NUE->(ColumnPos( "NUE_CDOC" )) > 0

Default lModel := .T.

If lModel
	oModel    := Iif( oModelOld == Nil, FWModelActive(), oModelOld)
	cIdNUE    := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )
	oModelNUE := oModel:GetModel(cIdNUE)
	cDoc      := IIf( lNUECDoc, oModelNUE:GetValue("NUE_CDOC"), JAEMPEBILL(FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA')) )
	cFase     := oModelNUE:GetValue("NUE_CFASE" )
	cTaref    := oModelNUE:GetValue("NUE_CTAREF")
	cAtivEb   := oModelNUE:GetValue("NUE_CTAREB")
Else
	If lNUECDoc
	cDoc    := NUE->NUE_CDOC
	Else
		cEmp := JurGetDados("NUH", 1, xFilial("NUH") + NUE->NUE_CCLIEN+NUE->NUE_CLOJA, "NUH_CEMP")
		cDoc := JurGetDados("NRX", 1, xFilial("NRX") + cEmp, "NRX_CDOC")
	EndIf
	cFase   := NUE->NUE_CFASE
	cTaref  := NUE->NUE_CTAREF
	cAtivEb := NUE->NUE_CTAREB
EndIf

Do Case
	Case cCampo == 'NUE_DFASE'
		If FindFunction("J202FaseEb")
			cRet := J202FaseEb('2', cFase, cDoc) //Rotina de cache na JURA202
		Else
			cRet := JurGetDados("NRY",5,XFILIAL("NRY")+cFase+cDoc,"NRY_DESC")
		EndIf

	Case cCampo == 'NUE_DTAREF'
		If !Empty(cTaref) .And. FindFunction("J202FaseEb")
			cCodEbi := J202FaseEb('1', cFase, cDoc) //Rotina de cache na JURA202
			cRet    := POSICIONE("NRZ",2,xFilial("NRZ")+ cDoc+ cCodEbi + cTaref, 'NRZ_DESC')
		Else
			NRY->( dbSetOrder( 1 ) )
			If NRY->( dbSeek( xFilial('NRY') + cDoc ) )
	
				While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDoc
					If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
						cCodEbi := NRY->NRY_COD
						Exit
					Else
						cCodEbi := ''
					EndIf
					NRY->( dbSkip() )
				End
			EndIf
	
			If lModel
				cRet := JurGetDados("NRZ",2,XFILIAL("NRZ")+cDoc+cCodEbi+FwFldGet('NUE_CTAREF'),"NRZ_DESC")
			Else
				cRet := JurGetDados("NRZ",2,XFILIAL("NRZ")+cDoc+cCodEbi+NUE->NUE_CTAREF,"NRZ_DESC")
			EndIf
		EndIf
	Case cCampo == 'NUE_DTAREB'
		If !Empty(cAtivEb)
			cRet := POSICIONE('NS0',2,xFilial('NS0')+ cDoc + cAtivEb, 'NS0_DESC')
		EndIf
	Otherwise
		cRet := ""
	End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144CLI
retorna o nome do cliente envolvido para o lançamento

@author David Gonçalves Fernandes
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144CLI()
Local cRet := ''

cRet := JurGetDados('SA1',1,	xFilial('SA1')+FwFldGet('NW1_CCLIEN')+FwFldGet('NW1_CLOJA'), 'A1_NOME' )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VALTS
Retorna o valor da Moeda e Valor

@param  cCodTS  Codido do Time Sheet
@param  lReval  .T. força a revalorização do Time Sheet, padrao=.F.
@param  lMsgErr .T. Exibe mensagem de erro da revalorização do Time Sheet, padrao=.F.

@author Jacques Alves Xavier
@since 04/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VALTS( cCodTS, lReval, lTela, lMsgErr)
Local oModel   := Nil
Local aResult  := {}
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNUE := NUE->(GetArea())
Local cRecTs   := SubSTR(GetMV( "MV_JRECTS",, "0000-00" ), 0,4) + SubSTR(GetMV( "MV_JRECTS",, "0000-00" ), 6,2)  //'0000-00' sempre calcula;  '9999-99' - nunca calcula; Ex: '2011-10' - calcula apartir de outubro de 2011
Local cCliente := ""
Local cLoja    := ""
Local cCaso    := ""
Local cPart    := ""
Local cAnoMes  := ""
Local cPrefat  := ""
Local cIDNue   := IIf( IsJura202() .And. !IsInCallStack("JA145ALT2") .And. !IsInCallStack("J202DivTs") , "NUEDETAIL", "NUEMASTER" )
Local cSolucao := ""
Local cSigla   := ""

Default lReval  := .F.
Default lTela   := .F.
Default lMsgErr := .F.

If lTela
	oModel   := FWModelActive()
	cCliente := oModel:GetValue(cIDNue, "NUE_CCLIEN")
	cLoja    := oModel:GetValue(cIDNue, "NUE_CLOJA")
	cCaso    := oModel:GetValue(cIDNue, "NUE_CCASO")
	cPart    := oModel:GetValue(cIDNue, "NUE_CPART2")
	cAnoMes  := oModel:GetValue(cIDNue, "NUE_ANOMES")
Else
	dbSelectarea('NUE')
	NUE->( dbSetOrder(1) )
	If NUE->(dbSeek(xFilial('NUE') + cCodTS)) .AND. NUE->NUE_SITUAC == '1'
		cCliente := NUE->NUE_CCLIEN
		cLoja    := NUE->NUE_CLOJA
		cCaso    := NUE->NUE_CCASO
		cPart    := NUE->NUE_CPART2
		cAnoMes  := NUE->NUE_ANOMES
		cPrefat  := NUE->NUE_CPREFT
	EndIf
EndIf

If !Empty(cCodTS) .And. !Empty(cPart) .And. !Empty(cCliente) .And. !Empty(cLoja) .And. !Empty(cCaso) .And. !Empty(cAnoMes)

	If lReval .Or. cAnoMes >= cRecTs
		aResult:= JURA200( cCodTS, cPart, cCliente, cLoja, cCaso, cAnoMes )
	Else
		aResult    := JURA200( cCodTS, cPart, cCliente, cLoja, cCaso, cAnoMes )
		aResult[1] := NUE->NUE_CMOEDA
		aResult[2] := NUE->NUE_VALORH
	EndIf

	If Empty(aResult[1]) .And. lMsgErr
		lRet := .F.
		cAnoMes  := Transform(cAnoMes,'@R 9999-99')
		cSigla   := JurGetDados('RD0',1,xFilial('RD0')+cPart,'RD0_SIGLA')

		cSolucao := CRLF + I18N(STR0126, {cSigla , cAnoMes}) + CRLF //"-No cadastro de Participantes, verifique se existe histórico de categoria para o participante de sigla '#1' no ano-mês '#2'."
		cSolucao += I18N(STR0127, {cCliente+"|"+cLoja+"|"+cCaso, cAnoMes}) + CRLF //"-No cadastro de Caso, verifique se existe histórico da tabela de honorários para o cliente, loja e caso '#1' no ano-mês '#2'."
		cSolucao += I18N(STR0128, {cAnoMes }) //"-No cadastro de Tabela do Honorários, verifique se existe o histórico para a tabela de honorários do caso no ano-mês '#1', e se no histórico existe a categoria do participante."
		JurMsgErro(STR0025+" "+cCodTS, , cSolucao ) // "Foram encontradas inconsistências na valorização do Time Sheet"
	Else
		If !Empty(cPrefat) .And. !IsJura202()
			JA144VERPRE(cPrefat)
		EndIf

		If lTela
			oModel:LoadValue(cIDNue, "NUE_CMOEDA", aResult[1])
			oModel:LoadValue(cIDNue, "NUE_DMOEDA", Left(JurGetDados('CTO', 1, xFilial('CTO') + oModel:GetValue(cIDNue, "NUE_CMOEDA"), "CTO_SIMB"), TamSX3("NUE_DMOEDA")[1]))
			oModel:LoadValue(cIDNue, "NUE_VALORH", aResult[2])
			oModel:LoadValue(cIDNue, "NUE_VALOR" , aResult[2] * oModel:GetValue(cIDNue,"NUE_TEMPOR"))
			oModel:LoadValue(cIDNue, "NUE_CCATEG", aResult[3])
		Else
			RecLock("NUE",.F.)
			NUE->NUE_CMOEDA := aResult[1]
			NUE->NUE_VALORH := aResult[2]
			NUE->NUE_VALOR  := aResult[2]*NUE->NUE_TEMPOR
			NUE->NUE_CCATEG := aResult[3]
			NUE->(MsUnlock())

			//Grava na fila de sincronização a alteração
			J170GRAVA("NUE", xFilial('NUE') + CCodTS, "4")

		EndIf
	EndIf
Else
	If lTela
		oModel:ClearField(cIDNue,"NUE_CMOEDA")
		oModel:ClearField(cIDNue,"NUE_DMOEDA")
		oModel:ClearField(cIDNue,"NUE_VALORH")
		oModel:ClearField(cIDNue,"NUE_VALOR")
		oModel:ClearField(cIDNue,"NUE_CCATEG")
	EndIf
EndIf

RestArea( aAreaNUE )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VERPRE
Rotina para validar se exite pré-fatura para o Time Sheet

@author Jacques Alves Xavier
@since 05/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VERPRE(cPreFat, cLancTab, lMudaSit)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())
Local cMsg      := ""
Local cPartLog  := JurUsuario(__CUSERID)
Local lAlterada := .F.

Default cLancTab := ""
Default lMudaSit := .T.

If !Empty(cPartLog)
	If !Empty(cPreFat)

		If (JurGetDados("NUR",1,xFilial("NUR") + cPartLog,"NUR_LCPRE") == '1')
			If !Empty(cLancTab)
				cMsg := J144VlTAB(cLancTab,cPreFat )
				If !Empty(cMsg)
					lRet := .F.
					JurMsgErro(cMsg) //Ver criticas de erro na rotina J144VlTAB
				EndIf
			EndIf

			If lRet
				NX0->(dbSeek(xFilial('NX0') + cPreFat))
				If NX0->NX0_SITUAC $ '2|3|D|E'  //Pré-Fatura alterável
					If lMudaSit

						lAlterada := NX0->NX0_SITUAC == '3' // Pré-Fatura já alterada

						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := cPartLog
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())

						If !lAlterada
							// Grava o histórico da pré-fatura
							J202HIST('99', cPreFat, cPartLog, I18N(STR0141, {NUE->NUE_COD})) // "Atualização no Time Sheet '#1'."
						EndIf

					Endif
				ElseIf NX0->NX0_SITUAC $ '5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada
					lRet := .F.
					JurMsgErro(STR0055, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui minuta!"
				ElseIf NX0->NX0_SITUAC == '4' //'Definitivo'
					lRet := .F.
					JurMsgErro(STR0030, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em Definifivo!"
				ElseIf NX0->NX0_SITUAC == 'C' .And. Iif(FindFunction("JurIsRest"), !JurIsRest(), .T.) // Em Revisão - permitir o ajuste quando partir do REST, devido a alteração de valor e partic
					lRet := .F.
					JurMsgErro(STR0124, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
				ElseIf NX0->NX0_SITUAC == 'F' //Aguardando Sincronização
					lRet := .F.
					JurMsgErro(STR0124, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
				EndIf
			EndIf
		Else
			lRet := .F.
			JurMsgErro(STR0102, ,JMsgVerPre('2')) //"O participante não tem permissão para alterar Tabelado com Pré-faturas."
		EndIf
	EndIf

Else
	lRet := .F.
	JurMsgErro(STR0109, ,JMsgVerPre('3')) //"O usuário logado não esta relacionado a nenhum participante! Verifique."
EndIf

RestArea( aArea )
RestArea( aAreaNX0 )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144F3NV4
Monta a consulta padrão de Serviços Tabelados
Uso Geral.

@Return   lRet .T./.F. As informações são válidas ou não

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144F3NV4()
Local lRet     := .F.
Local aAreaNV4 := NV4->( GetArea() )
Local aArea    := GetArea()
Local cQuery   := JA144QRY('NV4')

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aAreaNV4 )
RestArea( aArea )

If JurF3Qry( cQuery, 'NV4NUE', 'NV4RECNO', @uRetorno, , {"NV4_COD"} )
	NV4->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QRY
Monta a query de Serviços Tabelados que podem ser vinculados ao Time Sheet

@Param cAliasF3   Tabela de pesquisa

@Return cQuery	 	Query montada

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144QRY(cAliasF3, CodTab)
Local cQuery   := ''
Default CodTab := ''

If cAliasF3 == 'NV4'
	cQuery := " SELECT NV4.NV4_COD, NV4.NV4_CCLIEN, NV4.NV4_CLOJA, NV4.NV4_CCASO, NV4.NV4_CTPSRV, "
	cQuery += " NR3.NR3_DESCHO, NV4.NV4_VLHTAB, NV4.R_E_C_N_O_ NV4RECNO "
	cQuery += " FROM " +RetSqlName("NV4") + " NV4,"
	cQuery +=      " "+RetSqlName("NVE") + " NVE,"
	cQuery +=      " "+RetSqlName("NRD") + " NRD,"
	cQuery +=      " "+RetSqlName("NR3") + " NR3 "
	cQuery +=  " WHERE NR3.NR3_FILIAL = '" + xFilial( "NR3" ) +"'"
	cQuery +=    " AND NV4.NV4_FILIAL = '" + xFilial( "NV4" ) +"'"
	cQuery +=    " AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) +"'"
	cQuery +=    " AND NRD.NRD_FILIAL = '" + xFilial( "NRD" ) +"'"
	If !Empty(CodTab)
		cQuery += " AND NV4.NV4_COD = '" + CodTab +"'"
	EndIf
	cQuery +=    " AND NV4.NV4_CTPSRV = NR3.NR3_CITABE "
	cQuery +=    " AND NV4.NV4_CCLIEN = NVE.NVE_CCLIEN "
	cQuery +=    " AND NV4.NV4_CLOJA = NVE.NVE_LCLIEN "
	cQuery +=    " AND NV4.NV4_CCASO = NVE.NVE_NUMCAS "
	cQuery +=    " AND NR3.NR3_CIDIOM = NVE.NVE_CIDIO "
	cQuery +=    " AND NV4.NV4_SITUAC = '1' "
	cQuery +=    " AND NRD.NRD_COD = NR3.NR3_CITABE "
	cQuery +=    " AND NRD.NRD_LANTS = '1' " //O tabelado permita vincular timeSheet
	cQuery +=    " AND ((NV4.NV4_CONC = '1' AND NV4.NV4_DTCONC >= '" +DtoS(FWFldGet('NUE_DATATS'))+ "') OR NV4.NV4_CONC = '2') "
	cQuery +=    " AND NV4.NV4_CCLIEN = '" + FWFldGet('NUE_CCLIEN') + "'"
	cQuery +=    " AND NV4.NV4_CLOJA = '" + FWFldGet('NUE_CLOJA') + "'"
	cQuery +=    " AND NV4.NV4_CCASO = '" + FWFldGet('NUE_CCASO') + "'"
	cQuery +=    " AND NR3.D_E_L_E_T_ = ' ' "
	cQuery +=    " AND NV4.D_E_L_E_T_ = ' ' "
	cQuery +=    " AND NVE.D_E_L_E_T_ = ' ' "
	cQuery +=    " AND NRD.D_E_L_E_T_ = ' ' "

EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLT(cMaster, cCampo)
Verifica se o valor do campo de serviço tabelado é válido quando o mesmo o digita no campo
Uso Geral.

@param  cMaster  Fields ou Grid a ser verificado
@param  cCampo   Campo de tabelado a ser verificado

@Return lRet    .T./.F. As informações são válidas ou não

@sample Vazio().Or.JA144VLT("NUEMASTER","NUE_CLTAB")

@author Jacques Alves Xavier
@since 09/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLT(cMaster, cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQryRes  := GetNextAlias()
Local oModel   := FWModelActive()
Local cCod     := oModel:GetValue(cMaster,cCampo)
Local cQuery   := JA144QRY('NV4', cCod)

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery), cQryRes,.T.,.T.)

lRet := !(cQryRes)->(EOF())
(cQryRes)->(dbcloseArea())

If !lRet
	JurMsgErro(STR0031) // Não é possível vincular este Lançamento Tabelado para o Cliente/Loja e Caso preenchido. Verifique!
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REVAL
Revaloriza o time-sheet posicionado.

@Param cAliasF3   Tabela de pesquisa

@Return cQuery	 	Query montada

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144REVAL(cCodTS)
Local lRet          := .T.
Local lLiberaTudo   := .T.
Local lLibAlteracao := .T.
Local aRetBlqTS     := {}
Local dDataTs       := NUE->NUE_DATATS
Local cCaso         := NUE->NUE_CCASO
Local cClien        := NUE->NUE_CCLIEN
Local cLoja         := NUE->NUE_CLOJA

If NUE->NUE_SITUAC == "1"

	If !Empty(NUE->NUE_CPREFT)
		lRet := !(JurGetDados("NX0", 1, xFilial("NX0") + NUE->NUE_CPREFT, "NX0_SITUAC") $ "C|F")
	EndIf
	
	If lRet
		//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
		If lRet
			lRet := JurBlqLnc( cClien, cLoja, cCaso, dDataTs, "TS" )
		EndIf
		
		If lRet
			Begin Sequence
				If ApMsgYesNo(STR0033) //"Deseja revalorizar o Time-Sheet selecionado?"
					aRetBlqTS :=  JBlqTSheet(NUE->NUE_DATATS)
					lLiberaTudo   := aRetBlqTS[1]
					lLibAlteracao := aRetBlqTS[3]
					If !lLiberaTudo .And. !lLibAlteracao
						MsgInfo(STR0117 + AllTrim(NUE->NUE_COD)+". ")  // "Você não tem permissão para alterar o Time Sheet: "
						Break
					EndIf
			
					If JA144VALTS(cCodTS, .T., .F.)
						MsgInfo(STR0086) //"Time Sheet Revalorizado com sucesso!"
					Endif
				EndIf
			End Sequence
		EndIf
	Else
		MsgInfo( STR0140 , STR0118 ) // "Atenção" "Alteração não permitida. Time Sheet está vinculado a pré-fatura em processo de Revisão."
	EndIf

Else
	MsgInfo( STR0139 , STR0118 ) // "Atenção" // "Alteração não permitida. Time Sheet está concluído."
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VE
Tudo OK do Model

@author Fabio Crespo Arruda
@since 29/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VE(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNW0 := NW0->( GetArea() )

If oModel:GetOperation() == MODEL_OPERATION_DELETE

	NW0->( dbSetOrder(1) ) //NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
	IF NW0->( dbSeek(xFilial("NW0")+NUE->NUE_COD) )

		While !NW0->( EOF() ) .And. xFilial("NW0")+NW0->NW0_CTS == xFilial("NUE")+NUE->NUE_COD

			If (NW0->NW0_SITUAC $ "2|3") .and. NW0->NW0_CANC == '2'  //2- Não cancelada
				lRet := .F.
				Exit
			EndIF

			NW0->( dbSkip() )

		EndDo
	EndIf
EndIF

RestArea(aAreaNW0)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VE
Função para validar se existe o histórico do caso para o período do TS.

@author Felipe Bonvicini Conti
@since 07/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144VHisCa()
Local lRet    := .T.
Local cSQL    := ""
Local aSqlRet := {}
Local cData   := JSToFormat(DToS(FwFldGet('NUE_DATATS')), 'YYYYMM')

	cSQL := " SELECT COUNT(NUU.R_E_C_N_O_) QTD"
	cSQL +=   " FROM "+RetSqlname('NUU')+" NUU "
	cSQL +=   " WHERE NUU.NUU_FILIAL = '" + xFilial("NUU") +"' "
	cSQL +=     " AND NUU.D_E_L_E_T_ = ' ' "
	cSQL +=     " AND NUU.NUU_CCLIEN = '"+FwFldGet('NUE_CCLIEN')+"'"
	cSQL +=     " AND NUU.NUU_CLOJA = '"+FwFldGet('NUE_CLOJA') +"'"
	cSQL +=     " AND NUU.NUU_CCASO = '"+FwFldGet('NUE_CCASO') +"'"
	cSQL +=     " AND NUU.NUU_AMINI <= '"+cData+"'"
	aSqlRet := JurSQL(cSQL, {"QTD"})

	lRet := aSqlRet[1][1] > 0

	If !lRet
		JurMsgErro(STR0057) //"Não existe histórico do caso para esta data do Time Sheet!"
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LRetSA1
Revisao da Pré-Fatura
@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function LRetSA1( oLookUp, oObj, cCli, CLoja )
Local oSXB     := oLookUp:GetCargo()
Local aReturns := oSXB:GetReturnFields()

cCli := PadR(Eval(& ('{||' + aReturns[1] + '}')), Len(cCli))
cLoja := PadR(Eval(& ('{||' + aReturns[2] + '}')), Len(cLoja))

oObj:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Lote(cOption)
Verifica se a consulta padrão de caso deve ser filtrada por cliente
e loja
Uso Geral.
@param 	cOption 7
@Return cRet	 	Comando para filtro
@sample @#JURNVE('NSZMASTER', 'NSZ_CCLIEN', 'NSZ_LCLIEN')
@author Clóvis Eduardo Teixeira
@since 19/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144Lote(cOption)
Local cRet := "@#@#"

If cOption == '1'
	If !(Empty(cCliOr) .And. Empty(cLojaOr))
		cRet := "@#NVE->NVE_CCLIEN == '"+cCliOr+"' .AND. NVE->NVE_LCLIEN == '"+cLojaOr+"'"
	else
		cRet := "@#"
	EndIf
Else
	If !(Empty(cCliDes) .And. Empty(cLojaDes))
		cRet := "@#NVE->NVE_CCLIEN == '"+cCliDes+"' .AND. NVE->NVE_LCLIEN == '"+cLojaDes+"'"
	else
		cRet := "@#"
	EndIf
Endif

If !IsInCallStack("JA143DLG")
	cRet := cRet+"@#"
Else
	If cRet == "@#"
		cRet := cRet+"NVE->NVE_LANDSP == '1'@#"
	Else
		cRet := cRet+" .AND. NVE->NVE_LANDSP == '1'@#"
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DivTS
Tela para informar o Cliente/Loja/Caso/UTs que receberao a divisao do valor da TS

@author Daniel Magalhaes
@since 27/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144DivTS()
Local lRet      := .T.
Local cRet      := ""
Local aArea     := GetArea()
Local aAreaNUE  := NUE->( GetArea() )
Local cCaso     := GETMV('MV_JCASO1',, '1')
Local bTitulo   := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }
Local nMVJurTS2 := GetMV("MV_JURTS2 ",,1)
Local cNUERecno := NUE->(Recno())
Local dDataTs   := NUE->NUE_DATATS
Local cCaso     := NUE->NUE_CCASO
Local cClien    := NUE->NUE_CCLIEN
Local cLoja     := NUE->NUE_CLOJA
Local xValAtu1  := Nil
Local xValAtu2  := Nil
Local cCpoVal1  := ""
Local cCpoVal2  := ""
Local oGetGrup  := Nil
Local oGetClie  := Nil
Local oGetLoja  := Nil
Local oGetCaso  := Nil
Local oGetPart  := Nil
Local nPart     := GetMV('MV_JPARTSD',, 2) // o padrão é não habilitar
Local oGetValR  := Nil
Local oGetValL  := Nil
Local oGetValAL := Nil
Local oGetValAR := Nil
Local oDlg      := Nil
Local oCkDivTxt := Nil
Local lDivTxt   := .F.
Local lLibTudo  := .F.
Local lLibAlter := .F.
Local aRetBlqTS := .F.
Local oMainColl := Nil
Local oLayer    := FWLayer():new()
Local cLojaAuto := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local nLocLj    := 0

//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
If lRet .And. FindFunction("JurBlqLnc")
	lRet := JurBlqLnc( cClien, cLoja, cCaso, dDataTs, "TS" )
EndIf

If lRet
	Begin Sequence

		If Select("NUEDIV") = 0
			ChkFile("NUE",.F.,"NUEDIV")
		EndIf

		NUEDIV->(DbGoTo(cNUERecno))

		aRetBlqTS :=  JBlqTSheet(dDataTs)
		lLibTudo  := aRetBlqTS[1]
		lLibAlter := aRetBlqTS[3]

		If !lLibTudo .And. !lLibAlter
			ApMsgInfo( STR0117 + NUEDIV->NUE_COD) // "Você não tem permissão para alterar o Time Sheet: "
			cRet := ".F."
			Break
		EndIf

		If Empty(NUEDIV->NUE_CPREFT) .Or. JA144VERPRE(NUEDIV->NUE_CPREFT,,.F.)
			If NUEDIV->NUE_SITUAC == '1' //Time-sheet Pendente

				Do Case
					Case nMVJurTS2 == 1
						cCpoVal1 := "NUE_UTR"
						xValAtu1 := NUEDIV->NUE_UTR
		
						cCpoVal2 := "NUE_UTL"
						xValAtu2 := NUEDIV->NUE_UTL
		
					Case nMVJurTS2 == 2
						cCpoVal1 := "NUE_TEMPOR"
						xValAtu1 := NUEDIV->NUE_TEMPOR
		
						cCpoVal2 := "NUE_TEMPOL"
						xValAtu2 := NUEDIV->NUE_TEMPOL
		
					Case nMVJurTS2 == 3
						cCpoVal1 := "NUE_HORAR"
						xValAtu1 := Transform(NUEDIV->NUE_HORAR, Alltrim(X3Picture('NUE_HORAR')) )
		
						cCpoVal2 := "NUE_HORAL"
						xValAtu2 := Transform(NUEDIV->NUE_HORAL, Alltrim(X3Picture('NUE_HORAL')) )
					Otherwise
						cCpoVal1 := "NUE_UTR"
						xValAtu1 := NUEDIV->NUE_UTR
		
						cCpoVal2 := "NUE_UTL"
						xValAtu2 := NUEDIV->NUE_UTL
				EndCase
		
				Private cGetGrup := Criavar( 'NUE_CGRPCL', .F. )
				Private cGetClie := Criavar( 'NUE_CCLIEN', .F. )
				Private cGetLoja := Criavar( 'NUE_CLOJA', .F. )
				Private cGetCaso := Criavar( 'NUE_CCASO', .F. )
				Private cGetPart := Criavar( 'NUE_CPART1', .F. )
				Private cGetVal1 := Criavar( cCpoVal1, .F.)
				Private cGetVal2 := Criavar( cCpoVal2, .F.)
		
				M->NUE_CGRPCL := Criavar('NUE_CGRPCL', .F.)
				M->NUE_CCLIEN := Criavar('NUE_CCLIEN', .F.)
				M->NUE_CLOJA  := Criavar('NUE_CLOJA', .F.)
		
				DEFINE MSDIALOG oDlg TITLE STR0076 FROM 000,000 TO 290,590 PIXEL // ###"Dividir TS com:"
		
				oTela   := FWFormContainer():New(  oDlg )
				cIdTela := oTela:CreateHorizontalBox( 100 )
				oTela:Activate(  oDlg, .F. )
				oPnlDlg := oTela:GeTPanel( cIdTela )
		
				oLayer:init(oPnlDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
				oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
				oMainColl := oLayer:GetColPanel( 'MainColl' )
		
				oGetGrup := TJurPnlCampo():New(005,006,050,022,oMainColl, ,'NUE_CGRPCL', {|| },{|| },Nil,Nil,Nil,'ACY'   ) //"Grupo"
				oGetGrup:SetChange({|| ( M->NUE_CGRPCL := oGetGrup:GetValue())})
				oGetGrup:SetValid({|| JurTrgGCLC(@oGetGrup, @cGetGrup , @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "GRP") })
		
				oGetClie := TJurPnlCampo():New(005,066,050,022,oMainColl, ,'NUE_CCLIEN', {|| },{|| },Nil,Nil,Nil,'SA1NUH') //"Cliente"
				oGetClie:SetChange({|| ( M->NUE_CCLIEN := oGetGrup:GetValue())})
				oGetClie:SetValid({|| JurTrgGCLC(@oGetGrup, @cGetGrup , @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "CLI") })
		
				oGetLoja := TJurPnlCampo():New(005,126,025,022,oMainColl, ,'NUE_CLOJA',  {|| },{|| },Nil,Nil,Nil,Nil     ) //"Loja"
				oGetLoja:SetChange({|| ( M->NUE_CLOJA := oGetGrup:GetValue())})
				oGetLoja:SetValid({|| JurTrgGCLC(@oGetGrup, @cGetGrup , @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "LOJ") })
				If (cLojaAuto == "1")
					oGetLoja:Hide()
					nLocLj := 35
				EndIf
		
				oGetCaso := TJurPnlCampo():New(005,161-nLocLj,050,022,oMainColl, ,'NUE_CCASO', {|| },{|| },Nil,Nil,Nil,'NVENUE') //"Caso"
				oGetCaso:SetChange({|| (M->NUE_CCASO := oGetCaso:GetValue())})
				oGetCaso:SetValid({|| JurTrgGCLC(@oGetGrup, @cGetGrup , @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "CAS") })
		
				oGetPart := TJurPnlCampo():New(005,223-nLocLj,050,022,oMainColl, ,'NUE_SIGLA1',{|| },{|| },Nil,Nil,Nil,'RD0ATV') //"Participante"
				oGetPart:SetChange({|| (cGetPart := oGetPart:Valor)})
				oGetPart:oCampo:bValid := {|| JA144VLTRA( oGetPart, dDataTs) }
				oGetPart:oCampo:bWhen  := {|| nPart == 1 }
		
				oGetValAL := TJurPnlCampo():New(040,006,085,022,oMainColl,STR0079 + Eval(bTitulo, cCpoVal2) + ":", cCpoVal2,{||},{||},xValAtu2,Nil,.F.,Nil) //"Tempo do TS Atual"
		
				oGetValAR := TJurPnlCampo():New(040,126,085,022,oMainColl,STR0079 + Eval(bTitulo, cCpoVal1) + ":", cCpoVal1,{||},{||},xValAtu1,Nil,.F.,Nil) //"Tempo do TS Atual"
		
				oGetValL := TJurPnlCampo():New(075,006,085,022,oMainColl,STR0077 + Eval(bTitulo, cCpoVal2)+ ":",cCpoVal2,{|| },{|| cGetVal2 := oGetValL:Valor},Nil,Nil,Nil,Nil) //"Tempo do novo TS"
				oGetValL:oCampo:bValid := {|| Vazio(oGetValL:Valor) .Or. JA144VLTRB('1', oGetValL, oGetValAL,oGetValR, oGetValAR, nMVJurTS2) }
		
				oGetValR := TJurPnlCampo():New(075,126,085,022,oMainColl,STR0077 + Eval(bTitulo, cCpoVal1)+ ":",cCpoVal1,{|| },{|| cGetVal1 := oGetValR:Valor},Nil,Nil,Nil,Nil) //"Tempo do novo TS"
				oGetValR:oCampo:bValid := {|| Vazio(oGetValR:Valor) .Or. JA144VLTRB('2', oGetValL, oGetValAL,oGetValR, oGetValAR, nMVJurTS2) }
		
				oCkDivTxt := TJurCheckBox():New( 89, 223, STR0101,  {|u| Iif(Pcount()>0,lDivTxt:=u,lDivTxt) },;
													oMainColl, 100, 10, ,{ ||  } , , ,rgb(0,58,94), , , .T., , , )
				oCkDivTxt:lcheckjur := lDivTxt
		
				ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||cRet := JA144ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL, cNUERecno, oCkDivTxt:lcheckjur ),;
																					Iif(cRet != ".F.", oDlg:End(), Nil)}, {|| cRet := ".F.", oDlg:End()},, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )
			Else
				JurMsgErro(I18N(STR0129, {JurInfBox('NUE_SITUAC', NUEDIV->NUE_SITUAC)}), ,STR0081) //#"O Time Sheet esta com situação '#1'."  ##"Esta operação só está disponível para Time Sheets em situação 'Pendente'."
				cRet := ".F."
			EndIf
		EndIf
	End Sequence
	NUEDIV->(DbCloseArea())

EndIf

NUE->( RestArea(aAreaNUE) )
RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144ETL
Executa a divisao da TS para o Cliente/Loja/Caso/UTs definido

@Param   cGetGrup   Código do grupo para a transferencia
@Param   cGetClie   Código do cliente para a transferencia
@Param   cGetLoja   Código da loja para a transferencia
@Param   cGetCaso   Código do Caso para a transferencia

@author Daniel Magalhaes
@since 28/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL, cNUERecno, lDivTxt)
Local nMVJurTS2 := GetMV("MV_JURTS2",Nil, 1  )
Local lMVJurTS3 := GetMV("MV_JURTS3",Nil, .F.)
Local oStruct   := Nil
Local oModelFw  := Nil
Local lRet      := .T.
Local lGrpVen   := .F.
Local cCodGrp   := oGetGrup:Valor
Local cCodCli   := oGetClie:Valor
Local cCodLoj   := oGetLoja:Valor
Local cCodCas   := oGetCaso:Valor
Local cSiglaDiv := oGetPart:Valor
Local cCpoValR  := oGetValR:GetNameField()
Local cCpoValL  := oGetValL:GetNameField()
Local xNewValR  := oGetValR:Valor
Local xNewValL  := oGetValL:Valor
Local aAreaNUE  := NUE->(GetArea())
Local aAreaNX0  := NX0->(GetArea())
Local cCodTS    := NUEDIV->NUE_COD
Local cNumPreF  := NUEDIV->NUE_CPREFT
Local cCliOrig  := NUEDIV->NUE_CCLIEN
Local cLojOrig  := NUEDIV->NUE_CLOJA
Local cCasOrig  := NUEDIV->NUE_CCASO
Local dDataTS   := NUEDIV->NUE_DATATS
Local aStrcNUE  := NUEDIV->(DbStruct())
Local cTxtOri   := NUEDIV->NUE_DESC
Local cTxtDes   := cTxtOri
Local cPreTsNew := ""
Local cNewCodTS := ""
Local aDataNUE  := {}
Local aNewData  := {}
Local aCpoAlt   := {}
Local aEbil     := {}
Local nIdx      := 1
Local nPosCp    := 0
Local cCampo    := ""
Local cNewValR  := Iif(Valtype(xNewValR) == 'C', xNewValR, cValtoChar(xNewValR) )
Local cNewValL  := Iif(Valtype(xNewValL) == 'C', xNewValL, cValtoChar(xNewValL) )
Local xValNUER     //Valor do residuo a ser gravado na NUE original
Local xValNUEL     //Valor do residuo a ser gravado na NUE original
Local nValNUER  := 0
Local nValNUEL  := 0
Local lTemCsPre := IsJura202() .And. J144TemCs(cNumPreF,cCodCli,cCodLoj,cCodCas)
Local aDivTxt   := {.T.,'',''}
Local cSolucao  := ""
Local aTsAtual  := {}
Local aTsNovo   := {}
Local cExceptR  :=  ""
Local cExceptL  :=  ""
Local oCommit   := JA144BCOMMIT():New()
Local cPartLog  := JurUsuario(__CUSERID)

Private cInstanc := "NUE"

If IsJura202()
	oModelOld := FWModelActive()
EndIf

//Campos que sofrerao alteracao na Time Sheet Original
AAdd(aCpoAlt,"NUE_CGRPCL")
AAdd(aCpoAlt,"NUE_CCLIEN")
AAdd(aCpoAlt,"NUE_CLOJA" )
AAdd(aCpoAlt,"NUE_CCASO" )
AAdd(aCpoAlt,"NUE_CPART1")
AAdd(aCpoAlt,"NUE_CPART2")
AAdd(aCpoAlt,"NUE_DATAIN")
AAdd(aCpoAlt,"NUE_HORAIN")
AAdd(aCpoAlt,"NUE_TSDIV" )
AAdd(aCpoAlt,"NUE_CODPAI")
AAdd(aCpoAlt,"NUE_UTL"   )
AAdd(aCpoAlt,"NUE_UTR"   )
AAdd(aCpoAlt,"NUE_TEMPOL")
AAdd(aCpoAlt,"NUE_TEMPOR")
AAdd(aCpoAlt,"NUE_HORAL" )
AAdd(aCpoAlt,"NUE_HORAR" )
AAdd(aCpoAlt,"NUE_CFASE" )
AAdd(aCpoAlt,"NUE_CTAREF")
AAdd(aCpoAlt,"NUE_CTAREB")
AAdd(aCpoAlt,"NUE_DESC"  )
AAdd(aCpoAlt,"NUE_CUSERA")
AAdd(aCpoAlt,"NUE_ALTDT" )
AAdd(aCpoAlt,"NUE_CPREFT")
AAdd(aCpoAlt,"NUE_VALOR")
AAdd(aCpoAlt,"NUE_VALOR1")
AAdd(aCpoAlt,"NUE_COTAC1")
AAdd(aCpoAlt,"NUE_COTAC2")
AAdd(aCpoAlt,"NUE_CMOED1")

DbSelectArea("NUEDIV")
DbGoTo(cNUERecno)

lGrpVen := !Empty( JurGetDados('SA1',1,xFilial('SA1')+cCodCli+cCodLoj,'A1_GRPVEN') )

If ( lGrpVen .And. Empty(cCodGrp) ) .Or. Empty(cCodCli) .Or. Empty(cCodLoj) .Or. Empty(cCodCas)
	lRet := .F.
	JurMsgErro(STR0078) //"Preencher corretamente as informações"
EndIf

If lRet .And. FindFunction("JurBlqLnc") //Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
	lRet := JurBlqLnc( cCodCli, cCodLoj, cCodCas, dDataTS, "TS" )
EndIf

If lRet
	lRet := JA144VERPRE(cNumPreF,,.F.)
EndIf

If lRet .And. Val(JURA144C1(nMVJurTS2, 1, cNewValR)) == 0 .and. Val(JURA144C1(nMVJurTS2, 1, cNewValL)) == 0
	cCpoValR := Alltrim(RetTitle(cCpoValR))
	cCpoValL := Alltrim(RetTitle(cCpoValL))
	cSolucao := STR0085+ "'"+cCpoValL+"'" + STR0095 + "'"+cCpoValR+"'"+"."
	lRet := .F.
	JurMsgErro(I18N(STR0125, {cCpoValL,cCpoValR}), ,cSolucao) //#"Os campos '#1' e '#2' não foram preenchidos."   ##"Informe o campo " ### " ou "
EndIf

If lRet
	If JA144Ebil(cCliOrig,cLojOrig,cCodCli,cCodLoj,,cCasOrig, cNewCodTS) //Preencher as informações de E-billing Time Sheet
		aEbil   := JA148AEBIL(cCodCli,cCodLoj,, .T.,, cNewCodTS)
		lRet    := aEbil[1]
		cFase   := aEbil[5]
		cTareTs := aEbil[6]
		cTareEb := aEbil[7]
	Else
		lRet    := .T.
		cFase   := NUEDIV->NUE_CFASE
		cTareTs := NUEDIV->NUE_CTAREF
		cTareEb := NUEDIV->NUE_CTAREB
	EndIf
EndIf

If lRet .And. lDivTxt //Edição da descrição do Time Sheet
	aDivTxt :=  J144TsTxt(cTxtOri, cTxtDes)
	lRet    := aDivTxt[1]
	cTxtOri := aDivTxt[2]
	cTxtDes := aDivTxt[3]
EndIf

If lRet

	//Le os dados do registro da NUE atual
	For nIdx := 1 To Len(aStrcNUE)
		cCampo := aStrcNUE[nIdx][1]
		aAdd(aDataNUE, NUEDIV->&(cCampo))
	Next nIdx

	//Gera novos arrays para trabalho
	aNewData := aClone(aDataNUE)

	//Calcula o valor revisado do Ts atual em UT Fracionada
	nNewValR := VAL( JURA144C1(nMVJurTS2 , 1, cNewValR ) )

	xValNUER := nNewValR
	If !lMVJurTS3
		nNewValR := Round( nNewValR , 0 )
		xValNUER := Round( xValNUER , 0 )
	EndIf

	cNewValR := cValtoChar(nNewValR)
	nValNUER := NUEDIV->NUE_UTR - xValNUER
	xValNUER := cValtoChar(nValNUER)

	//Calcula o valor lançado do Ts atual em UT Fracionada
	nNewValL := VAL( JURA144C1(nMVJurTS2 , 1, cNewValL ) )

	xValNUEL := nNewValL
	If !lMVJurTS3
		nNewValL := Round( nNewValL , 0 )
		xValNUEL := Round( xValNUEL , 0 )
	EndIf

	cNewValL := cValtoChar(nNewValL)
	nValNUEL := NUEDIV->NUE_UTL - xValNUEL
	xValNUEL := cValtoChar(nValNUEL)

	If nValNUEL > 0 .Or. nValNUER > 0

		//Altera os arrays para gravacao -> aNewData (TS Resultado da Divisao) e aDataNUE (TS Atual Alterada)
		For nIdx := 1 To Len(aStrcNUE)
			cCampo := aStrcNUE[nIdx][1]
			nPosCp := aScan(aCpoAlt, AllTrim( cCampo ) )

			If nPosCp > 0
				Do Case
				Case cCampo == "NUE_CGRPCL"
					aNewData[nIdx] := cCodGrp

				Case cCampo == "NUE_CCLIEN"
					aNewData[nIdx] := cCodCli

				Case cCampo == "NUE_CLOJA"
					aNewData[nIdx] := cCodLoj

				Case cCampo == "NUE_CCASO"
					aNewData[nIdx] := cCodCas

				Case cCampo == "NUE_CPART1" //No modelo devem ser gravados os campos de sigla
					If Empty(cSiglaDiv)
						cSiglaDiv := JurGetDados('RD0', 1, xFilial('RD0') + NUEDIV->NUE_CPART1, 'RD0_SIGLA')
					EndIf
					aNewData[nIdx] := cSiglaDiv
					
				Case cCampo == "NUE_CPART2"
					If Empty(cSiglaDiv)
						cSiglaDiv := JurGetDados('RD0', 1, xFilial('RD0') + NUEDIV->NUE_CPART2, 'RD0_SIGLA')
					EndIf
					aNewData[nIdx] := cSiglaDiv

				Case cCampo == "NUE_DATAIN"
					aNewData[nIdx] := Date()

				Case cCampo == "NUE_HORAIN"
					aNewData[nIdx] := Time()

				Case cCampo == "NUE_TSDIV"
					aNewData[nIdx] := "1"
					aDataNUE[nIdx] := "1"

				Case cCampo == "NUE_CODPAI"
					aNewData[nIdx] := cCodTS

				Case cCampo == "NUE_UTR"
					aNewData[nIdx] := Val( cNewValR )
					aDataNUE[nIdx] := Val( xValNUER )

				Case cCampo == "NUE_TEMPOR"
					aNewData[nIdx] := Val( JURA144C1(1 , 2, cNewValR ) )
					aDataNUE[nIdx] := Val( JURA144C1(1 , 2, xValNUER ) )

				Case cCampo == "NUE_HORAR"
					aNewData[nIdx] := PADL( JURA144C1(1 , 3, cNewValR ), TamSX3('NUE_HORAR')[1], '0' )
					aDataNUE[nIdx] := PADL( JURA144C1(1 , 3, xValNUER ), TamSX3('NUE_HORAR')[1], '0' )

				Case cCampo == "NUE_UTL"
					aNewData[nIdx] := Val( cNewValL )
					aDataNUE[nIdx] := Val( xValNUEL )

				Case cCampo == "NUE_TEMPOL"
					aNewData[nIdx] := Val( JURA144C1(1 , 2, cNewValL ) )
					aDataNUE[nIdx] := Val( JURA144C1(1 , 2, xValNUEL ) )

				Case cCampo == "NUE_HORAL"
					aNewData[nIdx] := PADL( JURA144C1(1 , 3, cNewValL ), TamSX3('NUE_HORAL')[1], '0' )
					aDataNUE[nIdx] := PADL( JURA144C1(1 , 3, xValNUEL ), TamSX3('NUE_HORAL')[1], '0' )

				Case cCampo == "NUE_CFASE"
					aNewData[nIdx] := cFase

				Case cCampo == "NUE_CTAREF"
					aNewData[nIdx] := cTareTs

				Case cCampo == "NUE_CTAREB"
					aNewData[nIdx] := cTareEb

				Case cCampo == "NUE_DESC"
					aNewData[nIdx] := cTxtDes
					aDataNUE[nIdx] := cTxtOri

				Case cCampo == "NUE_CPREFT"
					If lTemCsPre
						aNewData[nIdx] := cNumPreF
						cPreTsNew      := cNumPreF
					Else
						aNewData[nIdx] := '' //Não vincular automaticamente o Time Sheet se o caso nao estiver na mesma pré-fatura.
					EndIf
				Case cCampo == "NUE_VALOR"
					aNewData[nIdx] := 0     //Recaclula o valor após a revalorização

				Case cCampo == "NUE_VALOR1"
					aNewData[nIdx] := 0     //Recaclula o valor se estiver em pré e após a revalorização

				Case cCampo == "NUE_COTAC1"
					aNewData[nIdx] := 0     //Recaclula o valor se estiver em pré e após a revalorização

				Case cCampo == "NUE_COTAC2"
					aNewData[nIdx] := 0     //Recaclula o valor se estiver em pré e após a revalorização

				Case cCampo == "NUE_CMOED1"
					aNewData[nIdx] := ""    //Recaclula o valor se estiver em pré e após a revalorização

				Case cCampo == "NUE_CUSERA"
					aNewData[nIdx] := cPartLog
					aDataNUE[nIdx] := cPartLog

				Case cCampo == "NUE_ALTDT"
					aNewData[nIdx] := Date()
					aDataNUE[nIdx] := Date()

				EndCase

			EndIf

		Next nIdx

		//Inicia a transacao para alterar a TS Atual e gerar a TS Dividida
		Begin Transaction

			//Monta o modelo do formulário
			oStruct := FWFormStruct( 1, "NUE" )
			oModelFw:= MPFormModel():New( "JURA144DIV", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
			oModelFw:AddFields( "NUEMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
			oModelFw:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
			oModelFw:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
			oModelFw:InstallEvent("JA144BCOMMIT", /*cOwner*/, oCommit)

			//Cria o TS Dividido
			For nIdx := 1 To Len(aStrcNUE)
				cCampo := aStrcNUE[nIdx][1]
				oStruct:SetProperty( "*" , MODEL_FIELD_NOUPD, .F. )
				oStruct:SetProperty( "*" , MODEL_FIELD_WHEN, {|| .T.} )
			Next nIdx
			oModelFw:SetOperation( 3 )
			oModelFw:Activate()
			cNewCodTS := oModelFw:GetValue("NUEMASTER", "NUE_COD")

			For nIdx := 1 To Len(aStrcNUE)
				cCampo := aStrcNUE[nIdx][1]

				If !(cCampo $ "NUE_FILIAL|NUE_COD|NUE_VALORH"+ cExceptL + cExceptR)

					cCampo := IIf(cCampo == 'NUE_CPART1', 'NUE_SIGLA1', cCampo) //No modelo devem ser gravados os campos virtuais de sigla
					cCampo := IIf(cCampo == 'NUE_CPART2', 'NUE_SIGLA2', cCampo)

					If oModelFw:CanSetValue("NUEMASTER", cCampo )
						lRet := lRet .And. JurSetValue( oModelFw, "NUEMASTER", cCampo , aNewData[nIdx] )
					Else
						lRet := lRet .And. JurLoadValue( oModelFw, "NUEMASTER", cCampo , aNewData[nIdx] )
					EndIf

				EndIf

				If !lRet
					Exit
				EndIf

			Next nIdx

			lRet := lRet .And. oModelFw:VldData()

			If lRet

				lRet := oModelFw:CommitData()

				If lRet

					RecLock("NUEDIV",.F.) //Ajusta o timeSheet atual
					For nIdx := 1 To Len(aStrcNUE)
						cCampo := AllTrim(aStrcNUE[nIdx][1])
						nPosCp := aScan(aCpoAlt, cCampo )
						If nPosCp > 0
							NUEDIV->(FieldPut(FieldPos(cCampo), aDataNUE[nIdx]))
						EndIf
					Next nIdx
					NUEDIV->(MsUnlock())
					NUEDIV->(DbCommit())

					aTsAtual := {cCodTS,   cCliOrig, cLojOrig, cCasOrig, dDataTS, cNumPreF }
					aTsNovo  := {cNewCodTS, cCodCli,  cCodLoj,  cCodCas, dDataTS, cPreTsNew}

					J144MsgDiv(aTsAtual, aTsNovo) // Gera o log de divisão de TS

					J144VlTsPf(cCodTS, cNumPreF ) //Revaloriza o Time Sheet atual e ajusta na pre-fatura
					J170GRAVA("NUE", xFilial('NUE') + cCodTS, "4") //fila de sincronização.

					J144VlTsPf(cNewCodTS, cPreTsNew ) //Revaloriza o Time Sheet novo e ajusta na pre-fatur
					J170GRAVA("NUE", xFilial("NUE") + cNewCodTS, "4") //fila de sincronização.

				Else
					JurShowErro(oModelFw:GetModel():GetErrormessage())
				EndIf

			Else
				JurShowErro(oModelFw:GetModel():GetErrormessage())
			EndIf
			oModelFw:DeActivate()

			If !lRet
				While __lSX8 //Libera os registros usados na transação
					RollBackSX8()
				EndDo
				DisarmTransaction()
			EndIf

			FreeObj( oModelFw )
			If IsJura202()
				oModelOld:= Nil
			EndIf

		End Transaction

	Else
		JurErrLog(STR0111, STR0074) //#"Não é possível dividir o valor total para o novo Time Sheet." ## Dividir TS
		lRet := .F.
	EndIf

EndIf

If !lRet
	cNewCodTS := ".F."
EndIf

NX0->( RestArea(aAreaNX0) )
NUE->( RestArea(aAreaNUE) )

Return cNewCodTS

//-------------------------------------------------------------------
/*/{Protheus.doc} J144VlTsPf(cCodTs, cPreFat )
Rotina para revalorizar e ajustar os valores do TimeSheet na pré-fatura

@Param    cCodTs   Código do Time Sheet
@Param    cPreFat  Código da Pré-fatura

@Obs Somente utilizar a rotina em pré-fatura que for passivel de alteração

@author Luciano Pereira dos Santos
@since 28/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144VlTsPf(cCodTs, cPreFat)
Local lRet      := .T.
Local aConvLanc := {}
Local aAreaNUE  := NUE->(GetArea())
Local aPreFat   := JurGetDados("NX0",1,xFilial("NX0")+cPreFat, {"NX0_CMOEDA","NX0_DTEMI", "NX0_SITUAC"} )

NUE->(DbSetOrder(1))
If NUE->(DbSeek( xFilial("NUE") + cCodTs ) )

	JA144VALTS(cCodTs, .T., .F., .T. ) //Revaloriza no timesheet

	If !Empty(cPreFat)
		aConvLanc := JA201FConv(aPreFat[1], NUE->NUE_CMOEDA, NUE->NUE_VALOR, "2", aPreFat[2], "", cPreFat )
		RecLock("NUE",.F.)
		NUE->NUE_VALOR1    := aConvLanc[1] // Valor convertido
		NUE->NUE_COTAC1    := aConvLanc[2] // Cotação do lançamento
		NUE->NUE_COTAC2    := aConvLanc[3] // Cotação da pré
		If NUE->(ColumnPos('NUE_COTAC')) > 0 //Proteção
			NUE->NUE_COTAC := JurCotac(aConvLanc[2], aConvLanc[3])
		EndIf
		NUE->NUE_CMOED1 := aPreFat[1]   // Moeda da pré
		NUE->(MsUnlock())
		NUE->(DbCommit())
		lRet := J144VincTs(cCodTS)
	EndIf

EndIf

NUE->( RestArea(aAreaNUE) )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144VincTs(cCodTS)
Rotina para ajustar o registro de historico do timeSheet em pré-fatura

@Param    cCodTS Codigo do TimeSheet

@Obs Somente utilizar a rotina em pré-fatura que for passivel de alteração

@author Luciano Pereira dos Santos
@since 28/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144VincTs(cCodTS)
Local lRet      := {}
Local aAreaNUE  := NUE->(GetArea())
Local aCampos   := {}
Local aValores  := {}
Local nOperacao := 0

NUE->( dbSetOrder( 1 ) )
If NUE->(DbSeek( xFilial("NUE") + cCodTS ) )

	aCampos  := {"NW0_CTS", "NW0_PRECNF", "NW0_SITUAC", "NW0_CANC", "NW0_CODUSR",;
					"NW0_CCLIEN", "NW0_CLOJA", "NW0_CCASO", "NW0_CPART1", "NW0_TEMPOL",;
					"NW0_TEMPOR", "NW0_VALORH", "NW0_CMOEDA", "NW0_DATATS", "NW0_COTAC1" , "NW0_COTAC2"}

	aValores := {NUE->NUE_COD, NUE->NUE_CPREFT, "1", "2", __CUSERID,;
					NUE->NUE_CCLIEN, NUE->NUE_CLOJA, NUE->NUE_CCASO, NUE->NUE_CPART1, NUE->NUE_TEMPOL,;
					NUE->NUE_TEMPOR, NUE->NUE_VALORH, NUE->NUE_CMOEDA, NUE->NUE_DATATS, NUE->NUE_COTAC1, NUE->NUE_COTAC2}

	NW0->(dbSetOrder(1)) //NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
	If NW0->(dbSeek( xFilial( 'NW0' ) + NUE->NUE_COD + "1"+ NUE->NUE_CPREFT ))
		nOperacao := 4
	Else
		nOperacao := 3
	EndIf

	lRet := JurOperacao(nOperacao, "NW0", , , aCampos, aValores)

	NUE->( RestArea(aAreaNUE) )

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144MsgDiv(aTsAtual, aTsNovo, lExibe)
Rotina para construir a mensagem de log da divisão do TimeSheet

@Param  aTsAtual Array com as informaçoes do TimeSheet atual
aTsAtual[1] - Codigo Ts
aTsAtual[2] - Cliente
aTsAtual[3] - Loja
aTsAtual[4] - Caso
aTsAtual[5] - Data Ts
aTsAtual[6] - Numero da Pré-fatura

@Param  aTsNovo  Array com as informaçoes do TimeSheet Novo
aTsNovo[1] - Codigo Ts
aTsNovo[2] - Cliente
aTsNovo[3] - Loja
aTsNovo[4] - Caso
aTsNovo[5] - Data Ts
aTsNovo[6] - Numero da Pré-fatura

@Param  lExibe  .T. Se exibe a dialog com a mesagem de Log

@Return cRet    Mensagem de texto com o Log

@author Luciano Pereira dos Santos
@since 28/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144MsgDiv(aTsAtual, aTsNovo, lExibe)
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())
Local cMsg      := ""
Local cMsglog   := ""
Local nI      := 0
Local aPreFat   := {}
Local lCalMsg   := (IsInCallStack('JURA144'))
Local cPartLog  := JurUsuario(__CUSERID)
Local aPreFatAlt:= {}

Default lExibe  := .T.

//Time Sheet atual
If !Empty(aTsAtual[6])
	aPreFat := JA202VERPRE(aTsAtual[2], aTsAtual[3], aTsAtual[4], aTsAtual[5], 'TS')
	For nI :=1 To Len(aPreFat)
		If aPreFat[nI][1] == aTsAtual[6] //Só altera a pré-fatura que o lançamento esta vinculado

			aAdd(aPreFatAlt,aPreFat[nI])

			If aPreFat[nI][2] == '2'
				If NX0->(dbSeek(xFilial('NX0') + aPreFat[nI][1]))

					RecLock('NX0',.F.)
					NX0->NX0_SITUAC := '3'
					NX0->NX0_USRALT := cPartLog
					NX0->NX0_DTALT  := date()
					NX0->(MsUnlock())
					NX0->(DbCommit())
					NX0->(DbSkip())

					// Grava o histórico da pré-fatura
					J202HIST('99', aTsAtual[6], cPartLog, I18N(STR0143, {aTsAtual[1]})) // "Divisão do Time Sheet '#1'."

				EndIf
			EndIf
		EndIf
	Next nI

	If !IsJura202() .and. !Empty(cMsglog := JurLogLanc(aPreFatAlt, aTsAtual[6], 4, .T.))
		cMsg += I18N(STR0048 , {aTsAtual[1]}) +CRLF //"- Time Sheet atual: #1"
		cMsg += cMsglog + Replicate('-',85) + CRLF
	EndIf
EndIf

//Time Sheet Novo
If Empty(aTsNovo[6])
	aPreFat := JA202VERPRE(aTsNovo[2], aTsNovo[3], aTsNovo[4], aTsNovo[5], 'TS')
	For nI :=1 To Len(aPreFat)
		If aPreFat[nI][2] == '2'
			NX0->(DbsetOrder(1))
			If NX0->(dbSeek(xFilial('NX0') + aPreFat[nI][1]))
				RecLock('NX0',.F.)
				NX0->NX0_SITUAC := '3'
				NX0->NX0_USRALT := cPartLog
				NX0->NX0_DTALT  := date()
				NX0->(MsUnlock())
				NX0->(DbCommit())
				NX0->(DbSkip())

				// Grava o histórico da pré-fatura
				J202HIST('99', aPreFat[nI][1], cPartLog, I18N(STR0144, {NUE->NUE_COD})) // "Inclusão do Time Sheet '#1' após a emissão da pré-fatura."

			EndIf
		EndIf
	Next nI
Else // O timesheet dividido já vinculado à pré-fatura, então altera somente a pré em que ele esta vinculado
	NX0->(DbsetOrder(1))
	If NX0->(dbSeek(xFilial('NX0') + aTsNovo[6] ))
		If NX0->NX0_SITUAC == '2'
			RecLock('NX0',.F.)
			NX0->NX0_SITUAC := '3'
			NX0->NX0_USRALT := cPartLog
			NX0->NX0_DTALT  := date()
			NX0->(MsUnlock())
			NX0->(DbCommit())
			NX0->(DbSkip())

			// Grava o histórico da pré-fatura
			J202HIST('99', NUE->NUE_CPREFT, cPartLog, I18N(STR0144, {NUE->NUE_COD})) // "Inclusão do Time Sheet '#1' após a emissão da pré-fatura."

		EndIf
	EndIf
	aPreFat := { {NX0->NX0_COD, NX0->NX0_SITUAC, .T.} }
EndIf

If !Empty(cMsglog := JurLogLanc(aPreFat, aTsNovo[6], 3, .T.)) .Or. lCalMsg
	cMsg += I18N(STR0082, {aTsNovo[1]}) + CRLF   //"- Time Sheet novo: #1"
	cMsg += cMsglog
	Iif(lExibe, JurErrLog(cMsg, STR0074), Nil)
EndIf

NX0->(RestArea(aAreaNX0))
RestArea(aArea)

Return cMsg

//-------------------------------------------------------------------
/*/{Protheus.doc} J144TsTxt()
Rotina de exibir janela de dialogo pra edição da descrição do time-sheet

@Param    cTxtOri descrição de origem
@Param    cTxtDes descrição de destino

@author Luciano Pereira dos Santos
@since  28/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144TsTxt(cTxtOri, cTxtDes)
Local lRet      := .T.
Local oDlg      := nil
Local oTSOrig   := nil
Local oTSDest   := nil
Local aButtons  := {}
Local aRet      := {lRet, cTxtOri, cTxtDes}
Local oLayer    := FWLayer():new()

Default cTxtOri := ""
Default cTxtDes := cTxtOri

//AADD(aButtons, {"" , {|| (JurSpell(oTSOrig, @oTSOrig:Valor), cTxtOri := oTSOrig:Valor, oTSOrig:Refresh() )}, 'Corrigir descr. TS atual'})
//AADD(aButtons, {"" , {|| (JurSpell(oTSDest, @oTSDest:Valor), cTxtDes := oTSDest:Valor, oTSDest:Refresh() )}, 'Corrigir descr. TS novo'})

DEFINE MSDIALOG oDlg TITLE STR0076 FROM 000,000 TO 400,550 PIXEL // ###"Dividir TS com:"

oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
oMainColl := oLayer:GetColPanel( 'MainColl' )

oTSOrig := TJurPnlCampo():New(005,006,125,150, oMainColl, STR0039, 'NUE_DESC', {|| },{|| }, cTxtOri, Nil, Nil ) //"TimeSheet atual"
oTSOrig:SetChange({|| (cTxtOri := oTSOrig:Valor)})

oTSDest := TJurPnlCampo():New(005,142,125,150, oMainColl, STR0043, 'NUE_DESC', {|| },{|| }, cTxtDes, Nil, Nil ) //"TimeSheet novo"
oTSDest:SetChange({|| (cTxtDes := oTSDest:Valor)})

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| (lRet := .T., oDlg:End())},;
																{|| (lRet := .F., oDlg:End())},, aButtons,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

aRet := {lRet, cTxtOri, cTxtDes}

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLTRA()
Rotina de validação e preenchimento do campo de Participante na tela de divisao de TS

@Param  oGetPart  Objeto contendo o valor do participante
@Param  dDataTS   Data do Time Sheet

@author Daniel Magalhaes
@since 28/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144VLTRA( oGetPart, dDataTS)
Local lRet      := .T.
Local cSiglaPar := ''

	cSiglaPar := oGetPart:Valor
	If !Empty(cSiglaPar)
		lRet := ExistCPO( 'RD0', cSiglaPar, 9) .AND. JurGetDados('RD0',9,xFilial('RD0')+cSiglaPar,'RD0_TPJUR') == "1"

		If lRet
			dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+cSiglaPar,'RD0_DTADEM')
			If Empty(dDtDemis)
				lRet := .T.
			Else
				If dDtDemis >= dDataTS
					lRet := .T.
				Else
					lRet := .F.
					JurMsgErro(STR0110) //A data do lançamento é posterior a data de demissão do participante.
				EndIf
			EndIf
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLTRB()
Rotina de validação e preenchimento dos de valor lançado e revisado para o novo Time Sheet na tela de divisao de TS

@Param  cTipo       Tipo da Ação: 1= Validação pra valor lançado; / 2= Validação pra valor revisado
@Param  oGetValL   Objeto contendo o valor lançado do Time Sheet novo
@Param  oGetValAL  Objeto contendo o valor lançado do Time Sheet atual
@Param  oGetValR   Objeto contendo o valor revisado do Time Sheet novo
@Param  oGetValAR  Objeto contendo o valor revisado do Time Sheet atual
@Param  nMVJurTS2  Valor do parametro MV_JURTS2

@author Luciano Pereira dos Santos
@since 28/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144VLTRB(cTipo, oGetValL, oGetValAL, oGetValR, oGetValAR, nMVJurTS2)
Local lRet      := .F.
Local nUTLAtual := 0
Local nUTLNovo  := 0
Local nUTRAtual := 0
Local nUTRNovo  := 0
Local cCampo    := ''
Local xValor    := Nil

Do Case // Validacao do campo 'Novo Valor'
Case cTipo == '1'
	nUTLAtual := Val(JURA144C1(nMVJurTS2, 1, cValToChar(oGetValAL:Valor) ))
	nUTLNovo  := Val(JURA144C1(nMVJurTS2, 1, cValToChar(oGetValL:Valor) ))

	lRet := nUTLAtual > nUTLNovo

	If lRet
		nUTRAtual := Val(JURA144C1(nMVJurTS2, 1, cValToChar(oGetValAR:Valor)))

		nUTRNovo := (nUTLNovo / nUTLAtual) * nUTRAtual
		xValor   := JURA144C1(1, nMVJurTS2, cValToChar(nUTRNovo) )

		Do Case
			Case nMVJurTS2 == 1
				xValor := Val(xValor)
			Case nMVJurTS2 == 2
				xValor := Val(xValor)
			Case nMVJurTS2 == 3
				xValAtu1 := Transform(xValor, Alltrim(X3Picture(oGetValR:GetNameField()) ) )
			Otherwise
				xValor := Val(xValor)
		EndCase

		oGetValR:Valor := xValor
		oGetValR:Refresh()
	Else
		cCampo := Alltrim(RetTitle(oGetValL:GetNameField()))
		JurMsgErro(I18N(STR0130, {cCampo}), ,STR0080) //#"O valor de '#1' do novo Time Sheet é maior que o valor atual." ## "Informe um valor menor que o do Time Sheet atual."
	EndIf

Case cTipo == '2' // Validacao do campo Valor Revisado
	nUTRAtual := Val(JURA144C1(nMVJurTS2, 1, cValToChar(oGetValAR:Valor)) )
	nUTRNovo  := Val(JURA144C1(nMVJurTS2, 1, cValToChar(oGetValR:Valor)) )

	lRet := nUTRAtual > nUTRNovo

	If !lRet
		cCampo := Alltrim(RetTitle(oGetValR:GetNameField()))
		JurMsgErro(I18N(STR0130, {cCampo}), ,STR0080) //#"O valor de '#1' do novo Time Sheet é maior que o valor atual." ## "Informe um valor menor que o do Time Sheet atual."
	EndIf

EndCase

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc } JA144VTAEB()
Filtro de tarefa de e-billing

@Param    cDoc   	Número do documento
@Param    cFaseTaf  Código da fase relacionada a tarefa
@Param    cFaseLf   parametro usado para a Dlg de Lotes de TS

@author Juliana Iwayama Velho
@since 25/05/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VTAEB(cDoc, cFaseTaf, cCliente, cLoja, cFaseLt)
Local lRet  := .T.
Local cFase := ""

If Empty(cFaseLt)
	cFase := FwFldGet('NUE_CFASE')
Else
	cFase := cFaseLt
EndIf

lRet := cDoc == JAEMPEBILL(cCliente, cLoja)

If lRet
	NRY->( dbSetOrder( 1 ) )
	NRY->( dbSeek( xFilial('NRY') + cDoc ) )

	While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDoc
		If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase) .And. AllTrim(NRY->NRY_COD) == cFaseTaf
			lRet := .T.
			Exit
		Else
			lRet := .F.
		EndIf
		NRY->( dbSkip() )
	EndDo
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Lote(cOption)
Filtro para as consultas padrão NRZ e NRY para lançamentos em lote.

@param 	cOption   "1" - Fase, "2" - farefa
@Return cRet      Comando para filtro

@author Lucino Pereria dos Santos
@since 09/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144LDS(cOption)
Local cRet := "@#@#"

If cOption == "1" //Fase Ebilling
	If IsInCallStack('JURA144') .or. IsInCallStack('JA145DLG')
		cRet := "@#NRY->NRY_CDOC == '" + JAEMPEBILL(cCliOr, cLojaOr) + "'@#"
	EndIf

ElseIf cOption == "2" //Tarefa Ebilling
	If IsInCallStack('JURA144') .or. IsInCallStack('JA145DLG')
		cRet := JA144VTAEB(NRZ->NRZ_CDOC, NRZ->NRZ_CFASE, cCliOr, cLojaOr, cFase)
	EndIf

ElseIf cOption == "3" //Atividade Ebilling
	If IsInCallStack('JURA144') .or. IsInCallStack('JA145DLG')
		cRet := "@#NS0->NS0_CDOC == '" + JAEMPEBILL(cCliOr, cLojaOr) + "'@#"
	EndIf

EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144VincTB(cCodTB, cCodTS)
Valida a inclusao de varios Times Sheets vinculado ao mesmo Tabelado

@param 	cCodTB	Cod Lancto Tabelado
@param 	cCodTS	Cod Time Sheet
@Return lRet	T - E possivel vincular / F - Vinculo incorreto

@author Daniel Magalhaes
@since 15/10/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144VincTB(cCodTB, cCodTS)
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local nQtde     := 0
Local lRet      := .T.

cQuery := " Select count(NUE.R_E_C_N_O_) as QTDE" + CRLF
cQuery += " From" + RetSqlName("NUE") + " NUE (nolock)" + CRLF
cQuery += " Where NUE.NUE_FILIAL = '" + xFilial("NUE") + "'" + CRLF
cQuery +=   " and NUE.NUE_COD <> '" + cCodTS + "'" + CRLF
cQuery +=   " and NUE.NUE_CLTAB = '" + cCodTB + "'" + CRLF
cQuery +=   " and NUE.D_E_L_E_T_ = ' '" + CRLF

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )

If !(cAliasQry)->(Eof())
	nQtde := (cAliasQry)->QTDE
EndIf

(cAliasQry)->(DbCloseArea())

If nQtde > 0
	lRet := .F.
	JurMsgErro(STR0090) //"Este Lançamento Tabelado já possui vínculo com outro Time Sheet "
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Lote(cOption)
Filtro para as consultas padrão NRZ e NRY para lançamentos em lote
Uso Geral.
@param 	cOption  "1" - Fase, "2" - farefa
@Return cRet	 	Comando para filtro

@author Lucino Pereria dos Santos
@since 09/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144NRC()
Local cRet := "@#@#"

If IsInCallStack('JURA144')
	cRet := "@#NRC->NRC_ATIVO == '1'@#"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Ebil()
Rotina para verificar se é necessario preencher as informaçoes de E-billing para o
TimeSheet Destino.

@param  cCliOrig   Cliente de Origem
@param  cLojOrig   Loja de Origem
@param  cCliDest   Cliente de Destino
@param  cLojDest   Loja de Destino
@param  cTSCod     Não usado
@param  cCaso      Não usado
@param  cNewCodTS  Não usado

@author Jorge Luis Branco Martins Junior
@since 01/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144Ebil(cCliOrig,cLojOrig,cCliDest,cLojDest,cTSCod, cCaso, cNewCodTS)
Local lRet   := .F.
Local cDocO  := ''
Local cDocD  := ''
Local cEmpO  := ''
Local cEmpD  := ''

ParamType 4 Var cTSCod     As Character  Optional Default ''
ParamType 5 Var cCaso      As Character  Optional Default ''
ParamType 6 Var cNewCodTS  As Character  Optional Default ''

If !Empty(cEmpO := Alltrim(JurGetDados('NUH',1,xFilial('NUH')+cCliOrig+cLojOrig,'NUH_CEMP')))
	cDocO := Alltrim( JurGetDados("NRX",1,xFilial("NRX")+cEmpO,"NRX_CDOC"))
EndIf

If !Empty(cEmpD := Alltrim(JurGetDados('NUH',1,xFilial('NUH')+cCliDest+cLojDest,'NUH_CEMP')))
	cDocD := Alltrim( JurGetDados("NRX",1,xFilial("NRX")+cEmpD,"NRX_CDOC"))
EndIf

If (cDocO != cDocD .And. !Empty(cDocO) .And. !Empty(cDocD) ) .Or. (Empty(cDocO) .And. !Empty(cDocD))
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REbil()
Verificação para Clientes Ebilling

@param 	cCliOrig  Cliente de Origem
@param 	cLojOrig  Loja de Origem
@param 	cCliDest  Cliente de Destino
@param 	cLojDest  Loja de Destino

@author Jorge Luis Branco Martins Junior
@since 02/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144REbil(cCliente,cLoja,cFaseTS,cTarefaTS,cAtivEBTS, lEb, cNewCodTS)
Local lRet := .F.

dbSelectArea('NUE')
NUE->( dbSetOrder(1) )
If NUE->( dbSeek(xFilial("NUE") + cNewCodTS))
	While !NUE->( EOF() ) .AND. NUE->NUE_CCLIEN == cCliente .AND. NUE->NUE_CLOJA == cLoja
		If Empty(NUE->NUE_CFASE) .And. Empty(NUE->NUE_CTAREF) .And. NUE->NUE_SITUAC == "1" .OR. lEb == .T.
			Reclock('NUE',.F.)
			NUE->NUE_CFASE  := cFaseTS
			NUE->NUE_CTAREF := cTarefaTS
			NUE->NUE_CTAREB := cAtivEBTS
			lRet := .T.
			NUE->(MsUnLock())
			//Grava na fila de sincronização
			J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
		EndIf
		NUE->( dbSkip() )
	End
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144VlDTS()
Função para o Validar a Data do Time Sheet na pré-fatura.

@author Luciano Pereira dos Santos
@since 02/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144VlDTS()
Local lRet     := .T.
Local oModel   := If( oModelOld = nil, FWModelActive(), oModelOld)
Local cAnoMes  := " "
Local dDataTs  := CToD( '  /  /  ' )
Local dDtIniTs := CToD( '  /  /  ' )
Local dDtFimTs := CToD( '  /  /  ' )
Local aArea    := GetArea()
Local aAreaNX0 := NX0->(GetArea())
Local cIdNUE   := ""
Local cCaso    := ""
Local cClien   := ""
Local cLoja    := ""

If oModel:GetId() $ "JURA144|JURA144DIV"
	cIdNUE := "NUEMASTER"
ElseIf oModel:GetId() == "JURA202"
	cIdNUE := "NUEDETAIL"
EndIf

If !Empty(cIdNUE)

	dDataTs  := oModel:GetValue(cIdNUE, "NUE_DATATS")
	cAnoMes  := JSToFormat(DToS(dDataTs), 'YYYYMM')
	cCaso    := oModel:GetValue(cIDNUE, 'NUE_CCASO' )
	cClien   := oModel:GetValue(cIDNUE, 'NUE_CCLIEN')
	cLoja    := oModel:GetValue(cIDNUE, 'NUE_CLOJA' )

	If IsJura202()

		If cIdNUE == "NUEMASTER"
			DbSelectArea("NX0")
			DbSetOrder(1) //
			If DbSeek(xFilial("NX0")+oModel:GetValue(cIdNUE, "NUE_CPREFT"))
				dDtIniTs := NX0->NX0_DINITS
				dDtFimTs := NX0->NX0_DFIMTS
			EndIf
		Else
			dDtIniTs := oModel:GetValue("NX0MASTER", "NX0_DINITS")
			dDtFimTs := oModel:GetValue("NX0MASTER", "NX0_DFIMTS")
		EndIf

		If !Empty(dDtIniTs) .And. !Empty(dDtFimTs)
			If (dDataTs < dDtIniTs) .or. (dDataTs > dDtFimTs)
				lRet := .F.
				JurMsgErro(STR0092+CRLF+STR0093) //## "A data esta fora do período de emissão da Pré-Fatura!" ### "Retire o Time Sheet da pré-fatura e altere sua data na tela de Time Sheets."
			Else
				Iif(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_ANOMES", cAnoMes ), )
				If !lRet
					JurMsgErro(STR0094 + JURX3INFO("NUE_ANOMES","NX3_TITULO") ) //## "Não foi possível alterar o campo "+ JURX3INFO("NUE_ANOMES","NX3_TITULO")
				EndIf
			EndIf
		EndIf

	Else
		Iif(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_ANOMES", cAnoMes ), )
		If !lRet
			JurMsgErro(STR0094 + JURX3INFO("NUE_ANOMES","NX3_TITULO") ) //"Não foi possivel alterar o campo "+ JURX3INFO("NUE_ANOMES","NX3_TITULO")
		EndIf

		If lRet
			lRet := J144PreVal(oModel)
		EndIf
	EndIf

	//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
	If lRet .And. FindFunction("JurBlqLnc")
		lRet := JurBlqLnc( cClien, cLoja, cCaso, dDataTs, "TS" )
	EndIf
EndIf

RestArea(aAreaNX0)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  J144AtvNC()
Função para retornar se a atividade é cobrável ou não no contrato por
hora vinculado ao caso.

@author Jacques Alves Xavier
@since 08/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144AtvNC(cCliente, cLoja, cCaso, cAtiv)
Local cSQL      := ""
Local aAtv      := {}
Local cAtivNaoC := ""

cSQL := " SELECT NTJ.NTJ_CTPATV  NTJ_CTPATV" + CRLF
cSQL += " FROM " + RetSqlName("NUT") +" NUT, " + CRLF
cSQL +=      " " + RetSqlName("NT0") +" NT0, " + CRLF
cSQL +=      " " + RetSqlName("NRA") +" NRA, " + CRLF
cSQL +=      " " + RetSqlName("NTJ") +" NTJ " + CRLF
cSQL += " WHERE NUT.NUT_FILIAL = '"+xFilial("NUT")+"'" + CRLF
cSQL +=   " AND NT0.NT0_FILIAL = '"+xFilial("NT0")+"'" + CRLF
cSQL +=   " AND NRA.NRA_FILIAL = '"+xFilial("NRA")+"'" + CRLF
cSQL +=   " AND NTJ.NTJ_FILIAL = '"+xFilial("NTJ")+"'" + CRLF
cSQL +=   " AND NUT.NUT_CCONTR = NT0.NT0_COD " + CRLF
cSQL +=   " AND NT0.NT0_CTPHON = NRA.NRA_COD " + CRLF
cSQL +=   " AND NUT.NUT_CCONTR = NTJ.NTJ_CCONTR " + CRLF
cSQL +=   " AND NUT.NUT_CCLIEN = '" + cCliente +"' " + CRLF
cSQL +=   " AND NUT.NUT_CLOJA = '" + cLoja +"' " + CRLF
cSQL +=   " AND NUT.NUT_CCASO = '" + cCaso +"' " + CRLF
cSQL +=   " AND NRA.NRA_COBRAH = '1' " + CRLF
cSQL +=   " AND NTJ.NTJ_CTPATV = '" + cAtiv +"' " + CRLF
cSQL +=   " AND NUT.D_E_L_E_T_ = ' ' " + CRLF
cSQL +=   " AND NT0.D_E_L_E_T_ = ' ' " + CRLF
cSQL +=   " AND NRA.D_E_L_E_T_ = ' ' " + CRLF
cSQL +=   " AND NTJ.D_E_L_E_T_ = ' ' "

aAtv := JurSQL(cSQL, {"NTJ_CTPATV"})

If Empty(aAtv)
	cAtivNaoC := "1"
Else
	cAtivNaoC := "2"
EndIf

Return cAtivNaoC

//-------------------------------------------------------------------
/*/{Protheus.doc}  J202TemCs()
Rotina para verificar se o cliente loja caso ao qual o time sheet será
transferido esta contido na pré-fatura.

@author Luciano Pereira dos Santos
@since 20/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144TemCs(cCodPre,cCliente,cLoja,cCaso)
Local lRet 		:= .F.
Local aArea	    := GetArea()
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local nQtde     := 0

cQuery := " SELECT COUNT(NX1.R_E_C_N_O_) QTDE" + CRLF
cQuery += " FROM " + RetSqlName("NX1") + " NX1 " + CRLF
cQuery += " WHERE NX1.NX1_FILIAL = '" + xFilial("NX1") + "'" + CRLF
cQuery +=   " AND NX1.NX1_CPREFT = '" + cCodPre + "'" + CRLF
cQuery +=   " AND NX1.NX1_CCASO  = '" + cCaso + "'" + CRLF
cQuery +=   " AND NX1.NX1_CCLIEN = '" + cCliente + "'" + CRLF
cQuery +=   " AND NX1.NX1_CLOJA  = '" + cLoja + "'" + CRLF
cQuery +=   " AND NX1.D_E_L_E_T_ = ' '" + CRLF

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )

If !(cAliasQry)->(Eof())
	nQtde := (cAliasQry)->QTDE
EndIf

(cAliasQry)->(DbCloseArea())

If nQtde > 0
	lRet := .T.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  J144VlTAB()
Rotina para verificar se o lançamento tabelado esta vinculado em alguma
outra pré-fatura, caso esteja solicita a ação do usuario quanto a
transferencia do lançaamento para a pré-fatura do TimeSheet.
Obs: Usar somente com as validações da rotina JA144VERPRE

@params	cLancTab código do lançamento a ser verificado
@params	cPreTs 	 código da pré-fatura do time sheet

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144VlTAB(cLancTab, cPrefat)
Local cRet      := ""
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())
Local cPreTab   := JurGetDados("NV4",1,xFilial("NV4")+cLancTab,"NV4_CPREFT")
Local lAlterada := .F.
Local cPartLog  := JurUsuario(__CUSERID)

NX0->(DbSetOrder(1)) //NX0_FILIAL+NX0_COD
If NX0->(dbSeek(xFilial('NX0') + cPreTab)) .and. !Empty(cLancTab)
	If NX0->NX0_SITUAC $ '2|3'
		If cPreTab != cPrefat
			If ApMsgYesNo(STR0096 + cPreTab + STR0097 + cPrefat +"."+ CRLF + STR0098 )  //"O Lançamento Tabelado será transferido da pré-fatura "+ NX0->NX0_COD ### + "para a pré-fatura "+cPrefat+ ### "Confirma a transferência?"

				Begin TransAction
				cRet := J144MVTAB(cLancTab, cPreTab, cPrefat )

				If Empty(cRet)
					If J144UltLT(cLancTab, cPreTab) //se for o unico lançamento cancela a pré-fatura
						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '8'
						NX0->NX0_USRALT := cPartLog
						NX0->NX0_USRCAN := cPartLog
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())
						NX0->(DbCommit())
					Else

						lAlterada := NX0->NX0_SITUAC == '3' // Pré-Fatura já alterada

						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := cPartLog
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())
						NX0->(DbCommit())

						If !lAlterada
							// Grava o histórico da pré-fatura
							J202HIST('99', cPreTab, cPartLog, I18N(STR0142, {cLancTab})) // "Atualização no Lançamento Tabelado '#1'."
						EndIf

					EndIf
				EndIf

				End Transaction

			Else
				cRet := (STR0101) //"Operação cancelada pelo usuário!"
			EndIf
		Else // se é a mesma pré-fatura altera o status direto
			
			lAlterada := NX0->NX0_SITUAC == '3' // Pré-Fatura já alterada
			
			RecLock("NX0",.F.)
			NX0->NX0_SITUAC := '3'
			NX0->NX0_USRALT := cPartLog
			NX0->NX0_DTALT	:= date()
			NX0->(MsUnlock())
			NX0->(DbCommit())

			If !lAlterada
				// Grava o histórico da pré-fatura
				J202HIST('99', cPreTab, cPartLog, I18N(STR0142, {cLancTab})) // "Atualização no Lançamento Tabelado '#1'."
			EndIf

		EndIf
	Else
		cRet := (STR0099 + cPreTab+"!")
	EndIf
Else
	// se o tabelado não estiver vinculado a outra pré-fatura, vincula direto
	cRet :=	J144MVTAB(cLancTab, cPreTab, cPrefat )
EndIf

RestArea(aArea)
RestArea(aAreaNX0)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  J144MVTAB()
Rotina para mover o lançamento tabelado para a pré-fatura do Time Sheet
Obs: Usar somente com as validações da rotina J144VlTAB e
JA144VERPRE

@param  cLancTab  código do lançamento a ser movido
@param  cPreTs    código da pré-fatura do time sheet
@param  cPreTab   código do pré-fatura do Tabelado

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144MVTAB(cLancTab, cPreTab, cPreTs )
Local cRet     := ""
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNW4 := NW4->(GetArea())
Local aAreaNV4 := NV4->(GetArea())

//Inclui o Tabelado na Pré-fatura do TimeSheet
NV4->(dbSetOrder(1)) //NV4_FILIAL+NV4_COD
If NV4->(dbSeek(xFilial('NV4') + cLancTab))
	RecLock("NV4", .F.)
	NV4->NV4_CPREFT := cPreTs
	NV4->(msUnlock())
	NV4->(DbCommit())
	//Grava na fila de sincronização
	J170GRAVA("NV4", xFilial("NV4") + cLancTab, "4")
Else
	lRet  := .F.
EndIf

//Remove o vinculo da Pré-fatura antiga
If lRet .And. !Empty(cPreTab)
	NW4->(dbSetOrder(4)) //NW4_FILIAL+NW4_CLTAB+NW4_SITUAC+NW4_PRECNF
	If (NW4->( dbSeek( xFilial( 'NW4' ) + cLancTab + "1" + cPreTab ) ))
		RecLock("NW4", .F.)
		NW4->NW4_CANC   := "1"
		NW4->NW4_CODUSR := __cUserID
		NW4->(MsUnlock())
		NW4->(DbCommit())
		//Grava na fila de sincronização
		J170GRAVA("NV4", xFilial("NV4") + cLancTab, "4")
	EndIf
EndIf

//Cria o novo vinculo com a Pré-fatura do Time Sheet
If lRet .And. !Empty(cPreTs)
	NW4->(dbSetOrder(4)) //NW4_FILIAL+NW4_CLTAB+NW4_SITUAC+NW4_PRECNF
	If !(NW4->( dbSeek( xFilial( 'NW4' ) + cLancTab + "1" + cPreTs ) ))
		RecLock("NW4", .T.)
		NW4->NW4_FILIAL := xFilial("NW4")
		NW4->NW4_CLTAB  := cLancTab
		NW4->NW4_SITUAC := "1"
		NW4->NW4_PRECNF := cPreTs
		NW4->NW4_CANC   := "2"
		NW4->NW4_CODUSR := __cUserID
		NW4->(MsUnlock())
		NW4->(DbCommit())
	Else
		RecLock("NW4", .F.)
		NW4->NW4_CANC   := "2"
		NW4->NW4_CODUSR := __cUserID
		NW4->(MsUnlock())
		NW4->(DbCommit())
	EndIf
EndIf

If !lRet
	cRet  := (STR0100 + cPreTs+"!")
EndIf

RestArea(aAreaNV4)
RestArea(aAreaNW4)
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144UltLT()
Rotina para verificar se o lançamento tabelado removido da pré-fatura
é o único lançamento

@params	cLancTab 	código do lançamento a ser movido
@params	cPreTab  	código do pré-fatura do Tabelado

@Return lRet 		.T. se for o unico lançamento

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144UltLT(cLancTab, cPreTab)
Local lRet    := .F.
Local aArea   := GetArea()
Local aTemTL  := {}
Local cQuery  := ""

cQuery := " SELECT NX0.R_E_C_N_O_ RECNO  " + CRLF
cQuery += " FROM " + RetSqlName("NX0") + " NX0, " + CRLF
cQuery +=      " " + RetSqlName("NX1") + " NX1, " + CRLF
cQuery +=      " " + RetSqlName("NV4") + " NV4  " + CRLF
cQuery += " WHERE NX0.NX0_FILIAL = '" + xFilial("NX0") + "'" + CRLF
cQuery +=   " AND NX1.NX1_FILIAL = '" + xFilial("NX1") + "'" + CRLF
cQuery +=   " AND NV4.NV4_FILIAL = '" + xFilial("NV4") + "'" + CRLF
cQuery +=   " AND NX0.NX0_COD = '"+cPreTab+"' " + CRLF
cQuery +=   " AND NX0.NX0_SITUAC IN ('2','3') "+CRLF
cQuery +=   " AND NX0.NX0_TS = '2' " + CRLF
cQuery +=   " AND NX0.NX0_DESP = '2' " + CRLF
cQuery +=   " AND NX0.NX0_FIXO = '2' " + CRLF
cQuery +=   " AND NX0.NX0_FATADC = '2' " + CRLF
cQuery +=   " AND NX0.NX0_LANTAB = '1' " + CRLF
cQuery +=   " AND NX1.NX1_CPREFT = NX0.NX0_COD " + CRLF
cQuery +=   " AND NV4.NV4_CCLIEN = NX1.NX1_CCLIEN " + CRLF
cQuery +=   " AND NV4.NV4_CLOJA  = NX1.NX1_CLOJA  " + CRLF
cQuery +=   " AND NV4.NV4_CCASO  = NX1.NX1_CCASO  " + CRLF
cQuery +=   " AND NV4.NV4_CPREFT = NX1.NX1_CPREFT " + CRLF
cQuery +=   " AND NV4.NV4_COD <> '"+cLancTab+"' " + CRLF
cQuery +=   " AND NX0.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=   " AND NX1.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=   " AND NV4.D_E_L_E_T_ = ' ' " + CRLF

aTemTL := JurSQL(cQuery,{'RECNO'})

If Empty(aTemTL)
	lRet = .T.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}JCall145()
Função chamar a rotina JURA145 sem carregar as configurações de botão do XNU.

@author Luciano Pereira dos Santos
@since 21/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall145()
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA144 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA145' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA145

JURA145()

SetFunName( cFunName )
AcBrowse := cAceAnt

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}  JLimpa()
Função utilizada nos gatilhos para limpar os campos de valor e moeda

@author Jacques Alves Xavier
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JLimpa()
Local oModel := FwModelActive()
Local cRet   := ""
Local cIDNue := IIf( IsJura202() .And. !IsInCallStack("JA145ALT2") .And. !IsInCallStack("J202DivTs") , "NUEDETAIL", "NUEMASTER" )

oModel:ClearField(cIDNue,"NUE_CMOEDA")
oModel:ClearField(cIDNue,"NUE_DMOEDA")
oModel:ClearField(cIDNue,"NUE_VALORH")
oModel:ClearField(cIDNue,"NUE_VALOR")
oModel:ClearField(cIDNue,"NUE_CCATEG")

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  JCalcTempo()
Função utilizada no campo de valor do TS para calcular os tempos do TS

@author Jacques Alves Xavier
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCalcTempo()
Local lRet       := .T.
Local oModel     := FwModelActive()
Local cIDNue     := IIf( IsJura202() .And. !IsInCallStack("JA145ALT2") .And. !IsInCallStack("J202DivTs") , "NUEDETAIL", "NUEMASTER" )
Local cIDNueZera := ""
Local nNUEVALOR  := oModel:GetValue(cIDNue, "NUE_VALOR")
Local nNUEVALORH := oModel:GetValue(cIDNue, "NUE_VALORH")
Local nUTTSNova  := 0
Local nHoraFrac  := 0
Local cHora      := 0
Local nDecimal   := 0
Local nInteiro   := 0
Local nJURTS1    := SuperGetMV( 'MV_JURTS1' ,, 10  )  //Minutos da UT
Local lPodeFrac  := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir fraÃ§Ãµes da unidade de tempo
Local lZera      := SuperGetMV( 'MV_JURTS4',, .F. ) //<- Zera o tempo revisado de atividades nao cobraveis ->
Local cAtivNaoC  := "1"
Local cCliente   := ""
Local cLoja      := ""
Local cCaso      := ""
Local cHsMinZr   := "" // Tamanho e mascara do campo HH:mm

If nNUEVALOR < 0
	JurMsgErro(STR0088) // "Informe um valor positivo!"
	lRet := .F.
EndIf

If lRet
	If nNUEVALORH == 0 .OR. nJURTS1 == 0 .OR. nNUEVALOR == 0
		nHoraFrac := 0
	Else
		nHoraFrac := (nNUEVALOR / nNUEVALORH)
	EndIf

	nUTTSNova := VAL( JURA144C1(2 , 1, str(nHoraFrac)) )
	cHora     :=      JURA144C1(2 , 3, str(nHoraFrac))

	nInteiro  := Int( nUTTSNova )
	nDecimal  := nUTTSNova - Int( nUTTSNova )

	If nDecimal <> 0 .AND. !lPodeFrac

		nUTTSNova := VAL( JURA144C1(1 , 1, str(round(nUTTSNova,0)) ) )
		nHoraFrac := VAL( JURA144C1(1 , 2, str(round(nUTTSNova,0)) ) )
		cHora     :=      JURA144C1(1 , 3, str(round(nUTTSNova,0)) )

	EndIf

	lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_HORAR" , cHora                                                                  )
	lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_UTR"   , round( nUTTSNova             , JURX3INFO("NUE_UTR"	, "X3_DECIMAL") ) )
	lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_TEMPOR", round( nHoraFrac             , JURX3INFO("NUE_TEMPOR", "X3_DECIMAL") ) )
	lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_VALOR" , round( nHoraFrac * nNUEVALORH, JURX3INFO("NUE_VALOR"	, "X3_DECIMAL") ) )

EndIf

IF lZera
	oModel     := If( oModelOld = nil, FWModelActive(), oModelOld)

	cIDNueZera := If( oModelOld == Nil, cIDNue, "NUEDETAIL" )

	cCliente  := oModel:GetValue( cIDNueZera, "NUE_CCLIEN") // cliente da validação NX0_ALTPER $ '2,3'
	cLoja     := oModel:GetValue( cIDNueZera, "NUE_CLOJA" ) // loja da validaçao NX0_ALTPER $ '2,3'
	cCaso     := oModel:GetValue( cIDNueZera, "NUE_CCASO" ) // Caso da validaçao NX0_ALTPER $ '2,3'
	cHsMinZr  := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))

	cAtivNaoC := JurGetDados("NRC", 1, xFilial("NRC") + oModel:GetValue( cIDNueZera, "NUE_CATIVI"),"NRC_TEMPOZ")

	IF cAtivNaoC == "2"
		// <- Zera os valores dos campos conforme o parametro MV_JURTS4 ->

		//<- UT Revisada ->
		IIF(lRet, lRet := oModel:LoadValue( cIDNueZera, "NUE_UTR", 0 ), ) // 0
		//<- HH:MM Rev ->
		IIF(lRet, lRet := oModel:LoadValue( cIDNueZera, "NUE_HORAR", cHsMinZr ), ) // 00:00
		//<- Hora F Rev ->
		IIF(lRet, lRet := oModel:LoadValue( cIDNueZera, "NUE_TEMPOR", 0 ), ) // 0
	EndIF
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  JA144CMB
Executa rotina ao comitar as alterações no Model

@author Jacques Alves Xavier
@since 17/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144CMB(oModel)
Local lRet    := .T.
Local CCodTS  := oModel:GetValue("NUEMASTER", "NUE_COD")
Local cOper   := AllTrim(str(oModel:GetOperation()))
Local lReval  := .F.

If lRet
	J170GRAVA("NUE", xFilial('NUE') + CCodTS, cOper) // Fila de sincronização
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144PreVal
Pré-Validação do Modelo de dados JURA144.

@param oMoldel objeto do modelo de dados do fonte JURA144.
@return .T./.F. Verdadeiro ou Falso.

@author Julio de Paula Paz
@since 16/01/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144PreVal(oModel)
Local lRet            := .T.
Local aRetBlqTS       := {}
Local dDtTimeSh
Local lLiberaTudo
Local llibInclusao
Local lLibAlteracao
Local lLibExclusao

Begin Sequence
Do Case
	Case oModel:GetOperation() == 3 // Inclusão
		dDtTimeSh := oModel:GetValue("NUEMASTER", "NUE_DATATS")
		aRetBlqTS     := JBlqTSheet(dDtTimeSh)
		lLiberaTudo   := aRetBlqTS[1]
		llibInclusao  := aRetBlqTS[2]

		If lLiberaTudo
			lRet := .T.
		Else
			lRet := llibInclusao
		EndIf

		If ! lRet
			MsgInfo(STR0119,STR0118)  // "Você não tem permissão para realizar a operação de inclusão!" ### "Atenção"
		EndIf

	Case oModel:GetOperation() == 4 // Alteração
		dDtTimeSh := oModel:GetValue("NUEMASTER", "NUE_DATATS")
		aRetBlqTS :=  JBlqTSheet(dDtTimeSh)
		lLiberaTudo   := aRetBlqTS[1]
		lLibAlteracao := aRetBlqTS[3]

		If lLiberaTudo
			lRet := .T.
		Else
			lRet := lLibAlteracao
		EndIf

		If ! lRet
			MsgInfo(STR0120,STR0118) //  "Você não tem permissão para realizar a operação de alteração!" ### "Atenção"
		EndIf

	Case oModel:GetOperation() == 5 // Exclusão
		dDtTimeSh := oModel:GetValue("NUEMASTER", "NUE_DATATS")
		aRetBlqTS :=  JBlqTSheet(dDtTimeSh)
		lLiberaTudo   := aRetBlqTS[1]
		lLibExclusao  := aRetBlqTS[4]

		If lLiberaTudo
			lRet := .T.
		Else
			lRet := lLibExclusao
		EndIf

		If ! lRet
			MsgInfo(STR0121,STR0118)  //  "Você não tem permissão para realizar a operação de exclusão!" ### "Atenção"
		EndIf
EndCase

End Sequence

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144VldDtTs
Validar a digitação da data do timesheet com base na regra de fechamento de período por timesheet.

@return .T./.F. Verdadeiro ou Falso.

@author Julio de Paula Paz
@since 23/01/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144VldDtTs()
Local lRet := .T.
Local oModel  := FwModelActive()

Begin Sequence
	lRet := J144PreVal(oModel)
End Sequence

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144VldCli
Validação dos campos: Grupo, Cliente e Loja

@Return   lRet  .T. ou .F.

@author Bruno Ritter
@since 23/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144VldCli()
Local lRet    := .T.
Local oModel  := FWModelActive()
Local cIDNUE  := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )
Local cGrupo  := ''
Local cClien  := ''
Local cLoja   := ''
Local cCaso   := ''
Local cCampo  := AllTrim(__ReadVar)
Local dDataLC := CToD( '  /  /  ' )

	cGrupo  := oModel:GetValue(cIDNUE, "NUE_CGRPCL")
	dDataLC := oModel:GetValue(cIDNUE, 'NUE_DATATS')
	
	If (cCampo == "M->NUE_CCLIEN") .Or. (cCampo == "M->NUE_CLOJA") .Or. (cCampo == "M->NUE_CCASO") .Or. (cCampo == "M->NUE_DATATS")
		cClien  := oModel:GetValue(cIDNUE, "NUE_CCLIEN")
		cLoja   := oModel:GetValue(cIDNUE, "NUE_CLOJA")
		cCaso   := oModel:GetValue(cIDNUE, "NUE_CCASO")
	Else
		cClien  := oModel:GetValue(cIDNUE, "NUE_CCLILD")
		cLoja   := oModel:GetValue(cIDNUE, "NUE_CLJLD")
		cCaso   := oModel:GetValue(cIDNUE, "NUE_CCSLD")	
	EndIf

	If (cCampo == "M->NUE_CGRPCL")
		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"GRP")

	ElseIf (cCampo == "M->NUE_CCLIEN") .Or. (cCampo == "M->NUE_CCLILD")
		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"CLI")

	ElseIf (cCampo == "M->NUE_CLOJA") .Or. (cCampo == "M->NUE_CLJLD")
		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"LOJ")

	ElseIf (cCampo == "M->NUE_CCASO") .Or. (cCampo == "M->NUE_CCSLD") .Or. (cCampo == "M->NUE_DATATS")
		lRet := JurVldCli(cGrupo, cClien, cLoja, cCaso, "NVE_LANTS", "CAS",,, dDataLC)

	EndIf

	//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
	If lRet .AND. cCampo != "M->NUE_CGRPCL"
		lRet := JurBlqLnc( cClien, cLoja, cCaso, dDataLC, "TS" )
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author Bruno Ritter
@since 22/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144ClxCa()
Local lRet     := .F.
Local oModel   := FWModelActive()
Local cClien   := ""
Local cLoja    := ""
Local cCaso    := ""
Local cIDNUE   := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )

cClien    := oModel:GetValue(cIDNUE, "NUE_CCLIEN")
cCaso     := oModel:GetValue(cIDNUE, "NUE_CCASO")
cLoja     := oModel:GetValue(cIDNUE, "NUE_CLOJA")

lRet := JurClxCa(cClien, cLoja, cCaso)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J144ClxGr()
Rotina para verificar se o cliente/loja pertence ao grupo.
Usado nos gatilhos de Grupo

@Return - lRet  .T. quando o cliente PERTENCE ao grupo informado OU
                .F. quando o cliente NÃO pertence ao grupo informado

@author Bruno Ritter
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144ClxGr()
Local lRet    := .T.
Local oModel  := FWModelActive()
Local cIDNUE  := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )
Local cGrupo  := ''
Local cClien  := ''
Local cLoja   := ''

	cGrupo  := oModel:GetValue(cIDNUE, "NUE_CGRPCL")
	cClien  := oModel:GetValue(cIDNUE, "NUE_CCLIEN")
	cLoja   := oModel:GetValue(cIDNUE, "NUE_CLOJA")

	lRet := JurClxGr(cClien, cLoja, cGrupo)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J144GtlCas()
Rotina para executar algumas funções de preenchimento no gatilho do caso

@Return - NUE_CCASO

@author Bruno Ritter
@since 12/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144GtlCas()
Local cRet      := FwFldGet("NUE_CCASO")
Local lAltLote  := IsInCallStack( 'JA145ALT2' )

	If !Empty(cRet)
		JA144VALTS(FwFldGet("NUE_COD"),.T.,.T.)
	EndIf

	JURA144V1("UTR", lAltLote, .T.) // verifica se o tipo de atividade e nao cobravel e atualiza os valores do ts

	If(Empty(cRet))
		JLimpa()
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REPLI
Botão para replicar as informações do contrato

@author Jorge Luis Branco Martins Junior
@since 07/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144REPLI()
Local aArea     := GetArea()

If ApMsgYesNo(STR0133) //"Deseja replicar os dados principais deste time sheet?"
	FWExecView(STR0003,'JURA144',3,,{||.T.})
EndIf

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144SGNUE
Rotina para sugerir as informações do time-sheet selecionado para a
replicação

@param  cCodTS   Código do Time Sheet
@param  oModel   Model a ser verificado

@author Jorge Luis Branco Martins Junior
@since 07/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144SGNUE(cCodTS, oModel)
Local aArea     := GetArea()
Local aAreaNUE  := NUE->(GetArea())
Local aAreaSX3  := SX3->( GetArea() )
Local aNUE      := {}
Local lOk       := .T.
Local nI        := 0
Local lTsZerado := SuperGetMv( "MV_JREPZER" , .F. , "1") == "1"
Local cCampos   := "NUE_FILIAL|NUE_DATATS|NUE_CPART1|NUE_CPART2|NUE_CGRPCL|NUE_CCLIEN|NUE_CLOJA|NUE_CCASO|NUE_CATIVI|NUE_UTL|NUE_UTR|NUE_HORAL|NUE_HORAR|NUE_TEMPOL|NUE_TEMPOR|NUE_CFASE|NUE_CTAREF|NUE_CTAREB|NUE_COBRAR|NUE_DESC|NUE_CMOEDA|NUE_VALORH|NUE_VALOR|NUE_ANOMES"

If NUE->(ColumnPos( "NUE_CDOC" )) > 0
	cCampos += "|NUE_CDOC"
EndIf

cCampos += ""

NUE->( dbSetOrder( 1 ) )
If NUE->( dbSeek( xFilial( 'NUE' ) + cCodTS ) )
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NUE'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NUE'
		If AllTrim(SX3->X3_CAMPO) $ cCampos
			aAdd( aNUE, {SX3->X3_CAMPO, NUE->&(SX3->X3_CAMPO), SX3->X3_CONTEXT, SX3->X3_INIBRW})
		ElseIf SX3->X3_CONTEXT == 'V'
			aAdd( aNUE, {SX3->X3_CAMPO, , SX3->X3_CONTEXT, SX3->X3_INIBRW})
		EndIf
		SX3->(DbSkip())
	End
EndIf

If !Empty(aNUE)
	For nI := 1 To Len( aNUE )
		If aNUE[nI][3] == 'V'
			If !Empty(aNUE[nI][4])
				oModel:LoadValue("NUEMASTER", aNUE[nI][1], AllTrim(&(aNUE[nI][4])))
			EndIf
		Else
			If lTsZerado .And. (AllTrim(aNUE[nI][1]) $ 'NUE_UTL|NUE_HORAL|NUE_TEMPOL')
				xValor := ""
			Else
				xValor := aNUE[nI][2]
			EndIf

			If !Empty(xValor) .And. !oModel:LoadValue("NUEMASTER", aNUE[nI][1], xValor)
				JurMsgErro( STR0134 + aNUE[nI][1] + STR0135 + AllToChar( aNUE[nI][2] ) ) // "Erro ao replicar time sheet: Campo = " / " - Conteúdo = "
				lOk := .F.

				Exit
			EndIf

		EndIf
	Next
	oModel:SetValue("NUEMASTER", "NUE_SITUAC", "1")
EndIf

RestArea( aAreaNUE )
RestArea( aAreaSX3 )
RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J144QryTmp()
Rotina para gerar uma query da NUE para gerar a tabela temporária na função JurCriaTmp

@author bruno.ritter
@since 31/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144QryTmp(cNvCampos)
Local cQry      := ""
Local cCampos   := JurCmpSelc("NUE")
Local aCamposJL := {}
Local cCamposJL := ''

	cCampos := StrTran(cCampos, "NUE_OK    ,")

	Aadd(aCamposJL,{"ACY.ACY_DESCRI" , "NUE_DGRPCL" })
	Aadd(aCamposJL,{"SA1.A1_NOME"    , "NUE_DCLIEN" })
	Aadd(aCamposJL,{"RD01.RD0_SIGLA" , "NUE_SIGLA1" })
	Aadd(aCamposJL,{"RD01.RD0_NOME"  , "NUE_DPART1" })
	Aadd(aCamposJL,{"RD02.RD0_SIGLA" , "NUE_SIGLA2" })
	Aadd(aCamposJL,{"RD02.RD0_NOME"  , "NUE_DPART2" })
	Aadd(aCamposJL,{"RD03.RD0_SIGLA" , "NUE_SIGLAA" })
	Aadd(aCamposJL,{"RD03.RD0_NOME"  , "NUE_DUSERA" })
	Aadd(aCamposJL,{"NSB.NSB_DESC"   , "NUE_DRETIF" })
	Aadd(aCamposJL,{"CTO1.CTO_SIMB"  , "NUE_DMOEDA" })
	Aadd(aCamposJL,{"CTO2.CTO_SIMB"  , "NUE_DMOED1" })
	Aadd(aCamposJL,{"NVE.NVE_TITULO" , "NUE_DCASO"  })
	Aadd(aCamposJL,{"NRC.NRC_DESC"   , "NUE_DATIVI" })

	If NUE->(ColumnPos("NUE_CDOC")) > 0
		Aadd(aCamposJL,{"NRY.NRY_DESC"   , "NUE_DFASE"  })
	EndIf

	Aadd(aCamposJL,{"NS0_DESC"       , "NUE_DTAREB" })
	cCamposJL := JurCaseJL(aCamposJL)

	cQry := "SELECT "+ cCampos + cCamposJL + CRLF
	cQry += " '' NUE_OK"+cNvCampos
	cQry +=     " FROM " +RetSqlName( 'NUE' )+ " NUE " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'ACY' ) + " ACY " + CRLF
	cQry +=                                         " ON  ACY.ACY_GRPVEN = NUE.NUE_CGRPCL " + CRLF
	cQry +=                                         " AND ACY.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND ACY.ACY_FILIAL = '" + xFilial("ACY") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'SA1' ) + " SA1 " + CRLF
	cQry +=                                         " ON  SA1.A1_COD = NUE.NUE_CCLIEN " + CRLF
	cQry +=                                         " AND SA1.A1_LOJA = NUE.NUE_CLOJA " + CRLF
	cQry +=                                         " AND SA1.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND SA1.A1_FILIAL = '" + xFilial("SA1") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'RD0' ) + " RD01 " + CRLF
	cQry +=                                         " ON  RD01.RD0_CODIGO = NUE.NUE_CPART1 " + CRLF
	cQry +=                                         " AND RD01.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND RD01.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'RD0' ) + " RD02 " + CRLF
	cQry +=                                         " ON  RD02.RD0_CODIGO = NUE.NUE_CPART2 " + CRLF
	cQry +=                                         " AND RD02.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND RD02.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'RD0' ) + " RD03 " + CRLF
	cQry +=                                         " ON  RD03.RD0_CODIGO = NUE.NUE_CUSERA " + CRLF
	cQry +=                                         " AND RD03.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND RD03.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NSB' ) + " NSB " + CRLF
	cQry +=                                         " ON  NSB.NSB_COD = NUE.NUE_CRETIF " + CRLF
	cQry +=                                         " AND NSB.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NSB.NSB_FILIAL = '" + xFilial("NSB") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NV4' ) + " NV4 " + CRLF
	cQry +=                                         " ON  NV4.NV4_COD = NUE.NUE_CLTAB " + CRLF
	cQry +=                                         " AND NV4.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NV4.NV4_FILIAL = '" + xFilial("NV4") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'CTO' ) + " CTO1 " + CRLF
	cQry +=                                         " ON  CTO1.CTO_MOEDA = NUE.NUE_CMOEDA " + CRLF
	cQry +=                                         " AND CTO1.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND CTO1.CTO_FILIAL = '" + xFilial("CTO") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'CTO' ) + " CTO2 " + CRLF
	cQry +=                                         " ON  CTO2.CTO_MOEDA = NUE.NUE_CMOED1 " + CRLF
	cQry +=                                         " AND CTO2.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND CTO2.CTO_FILIAL = '" + xFilial("CTO") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NVE' ) + " NVE " + CRLF
	cQry +=                                         " ON  NVE.NVE_CCLIEN = NUE.NUE_CCLIEN " + CRLF
	cQry +=                                         " AND NVE.NVE_LCLIEN = NUE.NUE_CLOJA " + CRLF
	cQry +=                                         " AND NVE.NVE_NUMCAS = NUE.NUE_CCASO " + CRLF
	cQry +=                                         " AND NVE.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' " + CRLF
	If NUE->(ColumnPos("NUE_CDOC")) > 0
		cQry += " LEFT JOIN "+ RetSqlName( 'NRY' ) + " NRY " + CRLF
		cQry +=                                         " ON  NRY.NRY_CFASE = NUE.NUE_CFASE " + CRLF
		cQry +=                                         " AND NRY.NRY_CDOC = NUE.NUE_CDOC " + CRLF
		cQry +=                                         " AND NRY.D_E_L_E_T_ = ' ' " + CRLF
		cQry +=                                         " AND NRY.NRY_FILIAL = '" + xFilial("NRY") + "' " + CRLF
	EndIf
	cQry += " LEFT JOIN "+ RetSqlName( 'NUH' ) + " NUH " + CRLF
	cQry +=                                         " ON  NUH.NUH_COD = NUE.NUE_CCLIEN " + CRLF
	cQry +=                                         " AND NUH.NUH_LOJA = NUE.NUE_CLOJA " + CRLF
	cQry +=                                         " AND NUH.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NUH.NUH_FILIAL = '" + xFilial("NUH") + "' "	 + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NRX' ) + " NRX " + CRLF
	cQry +=                                         " ON  NRX.NRX_COD = NUH.NUH_CEMP " + CRLF
	cQry +=                                         " AND NRX.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NRX.NRX_FILIAL = '" + xFilial("NRX") + "' "	 + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NS0' ) + " NS0 " + CRLF
	cQry +=                                         " ON NS0.NS0_CDOC = NRX.NRX_CDOC " + CRLF
	cQry +=                                         " AND NS0.NS0_COD = NUE.NUE_CTAREB " + CRLF
	cQry +=                                         " AND NS0.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NS0.NS0_FILIAL = '" + xFilial("NS0") + "' "	 + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NRC' ) + " NRC " + CRLF
	cQry +=                                         " ON  NRC.NRC_COD = NUE.NUE_CATIVI " + CRLF
	cQry +=                                         " AND NRC.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NRC.NRC_FILIAL = '" + xFilial("NRC") + "' " + CRLF

Return cQry

//-------------------------------------------------------------------
/*/{Protheus.doc} J144RETDOC()
Rotina para retorna o documento e-billing no gatilhos do campo loja NUE_CLOJA

@author bruno.ritter
@since 04/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J144RETDOC()
Local cEmpEb := JurGetDados("NUH", 1, xFilial("NUH") + FwFldGet('NUE_CCLIEN') + FwFldGet('NUE_CLOJA'), "NUH_CEMP")
Local cRet   := JurGetDados("NRX", 1, xFilial("NRX") + cEmpEb, "NRX_CDOC")

Return cRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA144BCOMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author Cristina Cintra Santos
@since 21/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA144BCOMMIT FROM FWModelEvent
	Method New()
	Method InTTS()
End Class

Method New() Class JA144BCOMMIT
Return

Method InTTS(oSubModel, cModelId) Class JA144BCOMMIT
	JA144CMB(oSubModel:GetModel())
Return