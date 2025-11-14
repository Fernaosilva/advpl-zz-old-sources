#INCLUDE "JURA144.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'

Static CUserLogado := ""
Static cPart1_old  := ''
Static nUt_old     := 0
Static nHrFra_old  := 0
Static cMrMin_old  := ""
Static oModelOld   := nil
Static lJ170GRAVA  := FindFunction("J170GRAVA") //Proteção em caso de atualização deste fonte sem os demais da integração com Legal Desk


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144
Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144()
Private oBrowse := Nil

If !J144LastUP()
	Return
EndIf

oBrowse := FWMBrowse():New()
oBrowse:SetMenuDef('JURA144')
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NUE" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NUE" )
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
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aAux    := {}
Local nI
Local aUserButt

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA144", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA144", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA144", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA144", 0, 5, 0, NIL } ) // "Excluir"

aAdd( aRotina, { STR0021, "JA144SET('1')", 0, 6, 0, NIL } ) // "Cobrar"
aAdd( aRotina, { STR0022, "JA144SET('2')", 0, 6, 0, NIL } ) // "Revisado"
aAdd( aRotina, { STR0032, "JA144REVAL(NUE->NUE_COD)", 0, 6, 0, NIL } ) // "Revalorizar"
//aAdd( aRotina, { STR0034, "JURA144TLt", 0, 5, 0, NIL } )  //"Transf. Lote"
aAdd( aRotina, { STR0074, "JA144DivTS", 0, 5, 0, NIL } )  //"Dividir TS"
aAdd( aRotina, { STR0087, "JCall145"  , 0, 3, 0, NIL } )    // "Oper. em Lote"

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
Local oView
Local oModel     := FWLoadModel( "JURA144" )
Local oStructNUE := FWFormStruct( 2, "NUE" )
Local oStructNW0 := FWFormStruct( 2, "NW0" ) //Dados do Faturamento
//Local oStructNW1 := FWFormStruct( 2, "NW1" ) //Envolvidos
Local lIntegracao  := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') //Sincronização com o Legal Desk.
Local lIntRevis    := lIntegracao .And. (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk

// Remove os campo da tela
oStructNUE:RemoveField("NUE_TKRET")
oStructNUE:RemoveField("NUE_OK")
//oStructNUE:RemoveField("NUE_COTAC1")
//oStructNUE:RemoveField("NUE_COTAC2")
//oStructNUE:RemoveField("NUE_CODPAI")
//oStructNUE:RemoveField("NUE_COBRAR")
oStructNUE:RemoveField("NUE_CPART1")
oStructNUE:RemoveField("NUE_CPART2")
oStructNUE:RemoveField("NUE_CUSERA")
oStructNUE:RemoveField("NUE_CCATEG")
If !lIntRevis .And. NUE->( FieldPos( "NUE_ACAOLD" )) > 0
	oStructNUE:RemoveField("NUE_ACAOLD")
	oStructNUE:RemoveField("NUE_CCLILD")
	oStructNUE:RemoveField("NUE_CLJLD")
	oStructNUE:RemoveField("NUE_CCSLD")
	oStructNUE:RemoveField("NUE_PARTLD")
	oStructNUE:RemoveField("NUE_CMOTWO")
	oStructNUE:RemoveField("NUE_OBSWO")
	oStructNUE:RemoveField("NUE_CDWOLD")
EndIf
oStructNW0:RemoveField("NW0_CTS")
oStructNW0:RemoveField("NW0_CPART2")
oStructNW0:RemoveField("NW0_CPART1")
oStructNW0:RemoveField("NW0_TEMPOL")
oStructNW0:RemoveField("NW0_TEMPOR")
oStructNW0:RemoveField("NW0_VALORH")
oStructNW0:RemoveField("NW0_CMOEDA")
oStructNW0:RemoveField("NW0_DMOEDA")

JurSetAgrp( 'NUE',, oStructNUE )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA144_NUE", oStructNUE, "NUEMASTER"  )
//oView:AddGrid(  "JURA144_NW1", oStructNW1, "NW1DETAIL"  )
oView:AddGrid(  "JURA144_NW0", oStructNW0, "NW0DETAIL"  )

oView:CreateHorizontalBox( "FORMFIELD" , 60,,,, )
oView:CreateHorizontalBox( "FORMFOLDER", 40,,,, )

oView:CreateFolder('FOLDER_01',"FORMFOLDER")
//oView:AddSheet('FOLDER_01','ABA_NW1', STR0027) // Contratos Vinculados
oView:AddSheet('FOLDER_01','ABA_NW0', STR0028) // Faturamento do Time Sheet

//oView:CreateHorizontalBox("FORMFOLDER_NW1",100,,,'FOLDER_01','ABA_NW1')
oView:CreateHorizontalBox("FORMFOLDER_NW0",100,,,'FOLDER_01','ABA_NW0')

oView:SetOwnerView( "JURA144_NUE" , "FORMFIELD" )
//oView:SetOwnerView( "JURA144_NW1" , "FORMFOLDER_NW1" )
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
//Local oStructNW1 := FWFormStruct( 1, "NW1" )
Local lIsRest    := (Iif(FindFunction("JurIsRest"), JurIsRest(), .F.))

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA144", /*Pre-Validacao*/, {|oM| JA144TUDOK(oM)}/*Pos-Validacao*/, {|oM| JA144CM(oM)} /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUEMASTER", NIL, oStructNUE, /*Pre-Validacao*/, /*Pos-Validacao*/ )
//oModel:AddGrid( "NW1DETAIL" , "NUEMASTER" /*cOwner*/, oStructNW1 ,  /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NW0DETAIL" , "NUEMASTER" /*cOwner*/, oStructNW0 ,  /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
//oModel:GetModel( "NW1DETAIL" ):SetDescription( STR0017 ) // "Dados de Envolvidos no litisconsórcio"
oModel:GetModel( "NW0DETAIL" ):SetDescription( STR0028 ) // Faturamento do Time Sheet

//oModel:SetRelation( "NW1DETAIL" , { { "NW1_FILIAL", "xFilial('NW1')" } , { "NW1_CTS", "NUE_COD" } } , NW1->( IndexKey( 2 ) ) )
//oModel:GetModel( "NW1DETAIL" ):SetDelAllLine( .T. )
//oModel:GetModel( "NW1DETAIL" ):SetUniqueLine( { "NW1_CCONTR" } )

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

JurSetRules( oModel, "NUEMASTER",, "NUE",,  )
//JurSetRules( oModel, "NW1DETAIL",, "NW1",,  )
JurSetRules( oModel, "NW0DETAIL",, "NW0",,  )

//oModel:SetOptional( "NW1DETAIL" , .T. )
oModel:SetOptional( "NW0DETAIL" , .T. )

If !lIsRest
	oModel:GetModel( 'NW0DETAIL' ):SetOnlyView ( .T. )
	oStructNW0:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
EndIf

oModel:SetActivate( {|oM| JA144LOAD(oM)} )

Return oModel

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
Local lRetEbill := .T.
Local aArea     := GetArea()
Local cAtivTSF  := JurGetDados('NRC',1,xFilial('NRC')+FWFldGet('NUE_CATIVI'),'NRC_FUTURO')
Local cCliFu    := GetMV('MV_JURTS5')
Local cLojFu    := GetMV('MV_JURTS6')
Local cLancTab	:= FWFldGet("NUE_CLTAB")
Local aPreFat   := {}
Local nI        := 0

//Usuário ativo
//"	Corte do faturamento
//"	Caso encerrado
//"	Time-Sheet Futuro
if oModel:GetOperation() == MODEL_OPERATION_INSERT .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE

	//	lRet := JA144VLDLT(oModel)	//Validação de Litisconsorcio

	If lRet
		lRet:= J144PrtDem('JA144TUDOK')
	EndIf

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

	//	oStructPUW := oModel:GetModel('NW1DETAIL')    //	regra criada para atender o chamado 2787 em 06-12-10

	//	If lRet .And.     ! (  Empty(oStructPUW:GetValue('NW1_CCONTR')) .OR. (oStructPUW:IsDeleted() ) )  //	regra criada para atender o chamado 2787 em 06-12-10
	//		lRet := J144VldPer()
	//	EndIf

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
	//comentado para atender ao chamado 5277
	//	If !Empty(FWFldGet("NUE_CLTAB"))
	//		lRet := J144VincTB(FWFldGet("NUE_CLTAB"),FWFldGet("NUE_COD"))
	//	EndIf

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

If lRet .And. (oModel:GetOperation() == 4 .Or. oModel:GetOperation() == 5) //.And. !IsInCallStack("JA145ALT")// Alteração ou Exclusão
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
Function JA144CM(oModel)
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
Local cContr     := ""
Local cContrAju  := ""
Local cContrAju2 := ""
Local cCliAnt    := ""
Local cCasAnt    := ""
Local lReval     := .F.
Local lTransf    := .F.
Local aCampos    := {}
Local aContr     := {}
Local nOperation := oModel:GetOperation()

If nOperation != 5

	//Alteração
	If nOperation == 4
		// Se for alteração, sempre considera o parâmetro.
		lReval := .F.

		//Verifica se houve alteração no caso para ajustar / excluir a pré
		If	!Empty(cCodPre) .AND. ;
			(cClien+cLoja+cCaso <> NUE->NUE_CCLIEN + NUE->NUE_CLOJA + NUE->NUE_CCASO)

			lTransf := .T.
			cCliAnt := NUE->NUE_CCLIEN + NUE->NUE_CLOJA
			cCasAnt := NUE->NUE_CCASO
			JAALTCASO(cCodPre, "NUEMASTER" ,"NUE", cCodTS, cClien, cLoja, cCaso )

		EndIf
	EndIf

	//Inclusão
	If nOperation == 3
		// Se for inclusão, força o recálculo do TS.
		lReval := .T.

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
		EndIf

	EndIf

	If (nOperation == 3 .Or. nOperation == 4) .And. (Iif(FindFunction("JurIsRest"), JurIsRest(), .F.))

		//Força o recálculo da pré-fatura para criação da NX2 - situações de inclusão ou transferência de casos via Inetgração, direto na JURA144
		If !Empty(cCodPre)
			cContr  := JurGetDados('NX0', 1, xFilial('NX0') + cCodPre, 'NX0_CCONTR')
			cJContr := JurGetDados('NX0', 1, xFilial('NX0') + cCodPre, 'NX0_CJCONT')
			If !Empty(aContr := J202BCntPf(cCodPre, cContr, cJContr, cClien, cLoja, cCaso))
				cContrAju := aContr[3]
			EndIf

			If nOperation == 4
				//Contrato do caso anterior quando for transferência
				If !Empty(aContr := J202BCntPf(cCodPre, cContr, cJContr, NUE->NUE_CCLIEN, NUE->NUE_CLOJA, NUE->NUE_CCASO))
					cContrAju2 := aContr[3]
				EndIf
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

			EndIf

		EndIf

	EndIf
EndIf

aAdd(aCampos,{NUE->NUE_CCLIEN, cClien})
aAdd(aCampos,{NUE->NUE_CLOJA, cLoja})
aAdd(aCampos,{NUE->NUE_CCASO, cCaso})
aAdd(aCampos,{NUE->NUE_DATATS, FWFldGet('NUE_DATATS')})
aAdd(aCampos,{NUE->NUE_CPREFT, cCodPre})

JurShowPf('NUE', 'TS', nOperation, aCampos) //Informa se o TS esta sendo tirado/colocado em um caso que possui pré-fatura

If nOperation == 5 .And. !Empty(cCodPre)
	//Verifica se há outros lançamentos na pré-fatura para cancelá-la se necessário
	If (JA144Quant( cCodPre ) <= 1)
	    JA202CANPF( cCodPre )
	EndIf
EndIf

If lRet := FWFormCommit( oModel )
	JA144VALTS(CCodTS, lReval, .F.)

	//Para corrigir a flag do caso origem quando for transferência e não restarem TSs nele
	If nOperation == 4 .And. lTransf .And. (Iif(FindFunction("JurIsRest"), JurIsRest(), .F.))
		DbSelectArea("NUE")
		NUE->(dbSetOrder(2)) //NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+NUE_CPREFT
		If !(NUE->( dbSeek( xFilial('NUE')+ cCliAnt + cCasAnt + cCodPre )))
			DbSelectArea("NX1")
			NX1->(dbSetOrder(1)) //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
			If (NX1->( dbSeek( xFilial( 'NX1' )+ cCodPre + cCliAnt + cContrAju2 + cCasAnt) ) )
				DbSelectArea("NX1")
				RecLock("NX1",.F.)
				NX1->NX1_TS := "2"
				NX1->(MsUnlock())
				NX1->(DbCommit())
			EndIf
		EndIf

	EndIf

EndIf

//Fila de sincronização
If lRet .And. lJ170GRAVA
	J170GRAVA(oModel,xFilial('NUE') + CCodTS)
Endif

RestArea( aAreaNX1 )
RestArea( aAreaNX8 )
RestArea( aAreaNX0 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144TxtTS
Retorna o texto sugerido para a desrição do apontamento de horas
conforme o idioma do contrato

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
function JA144TxtTS()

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
	cQueryFX += "   FROM " + RetSqlName("NVE") +" NVE " + CRLF
	cQueryFX += "  WHERE NVE.NVE_FILIAL = '"+xFilial("NVE")+"'" + CRLF
	cQueryFX += "    AND NVE.NVE_CCLIEN = '"+cCliente+"'" + CRLF
	cQueryFX += "    AND NVE.NVE_LCLIEN = '"+cLoja+"'" + CRLF
	cQueryFX += "    AND NVE.NVE_NUMCAS = '"+cCaso+"'" + CRLF
	cQueryFX += "    AND NVE.D_E_L_E_T_ = ' '" + CRLF

	cQueryFX := ChangeQuery(cQueryFX)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryFX),cResQRY,.T.,.T.)

	cidioma := (cResQRY)->IDIOMA

	cQueryFX := ChangeQuery(cQueryFX)
	dbSelectArea(cResQRY)
	(cResQRY)->( dbCloseArea() )

	if !EMPTY(cIdioma)
		cQueryFX := " SELECT R_E_C_N_O_ NR5RECNO" + CRLF
		cQueryFX += "   FROM " + RetSqlName("NR5") + " NR5 " + CRLF
		cQueryFX += "  WHERE NR5.NR5_FILIAL = '"+xFilial("NR5")+"'" + CRLF
		cQueryFX += "    AND NR5.NR5_CTATV =  '"+cAtiv+"'" + CRLF
		cQueryFX += "    AND NR5.NR5_CIDIOM = '"+cIdioma+"'" + CRLF
		cQueryFX += "    AND NR5.D_E_L_E_T_ = ' ' " + CRLF

		cQueryFX := ChangeQuery(cQueryFX)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryFX),cResQRY,.T.,.T.)

		If (cResQRY)->NR5RECNO > 0
			NR5->( dbGoTo( (cResQRY)->NR5RECNO ) )
			cTexto := NR5->NR5_TXTPAD
		EndIf

		dbSelectArea(cResQRY)
		(cResQRY)->( dbCloseArea() )

	endif

	//     cIdioma := idioma da query

	RestArea( aAreaNUE )
	RestArea( aArea )

return cTexto

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144W
Hablita o campo de tempo conforme o tipo de apontamento:
Utilizado na no WHEN do dicionário
Campo de UTs 					 MV_JURTS2 = '1'
Campo de Huras Frac 	 MV_JURTS2 = '2'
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
Local cCliente, cLoja, cCaso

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
Default lCasAtv  := .F. // Chamado através dos campos NUE_CATIVI ou NUE_CCASO (.T. - Sim / .F. - Não)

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
			//			If lCasAtv 	// <- Retirado para não alterar os valores de revisado com o lançado se "MV_JURTS4" estiver como .f.
			//				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", oModel:GetValue( cIdNUE, "NUE_UTL" ) ), ) // 9
			//				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", oModel:GetValue( cIdNUE, "NUE_HORAL" ) ), ) //01:30
			//				IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", oModel:GetValue( cIdNUE, "NUE_TEMPOL" ) ), ) //1,5
			//			Else
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_UTR", nUts ), ) // 9
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_HORAR", cHora ), ) //01:30
			IIF(lRet, lRet := oModel:LoadValue( cIdNUE, "NUE_TEMPOR", nHoraFrac ), ) //1,5
			//			EndIf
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
	lRet := JA144VALTS( FwFldGet("NUE_COD"), .T., Iif(FindFunction("JurIsRest"), !JurIsRest(), .T.) )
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

@param   nTipoOrig  Tipo de apontamento origem  ( 1- Uts, 2-Hora Fracionada, 3-Hora:minuto)
@param   nTipoDest  Tipo de apontamento destino ( 1- Uts, 2-Hora Fracionada, 3-Hora:minuto)
@param   cValor     Valor a ser convertido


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
	If nTipoOrig == 1 .And. nTipoDest == 3

		nHFrac  := Val(cValToChar(cValor)) * nCfgUT / 60
		cTempo  := StrZero( Int(nHFrac) ,2) + ':' +  StrZero( Round((nHFrac - Int(nHFrac)) * 60, 0) ,2 )
		cRet  := cTempo

	ElseIf nTipoOrig == 1 .And. nTipoDest == 2

		//nHFrac  := Val(cValor) * nCfgUT / 60
		//cRet    := cValToChar(nHFrac)

		nHFrac  := DEC_MUL( DEC_CREATE(cValToChar(cValor),64,nDec) ,(DEC_DIV(DEC_CREATE(cValToChar(nCfgUT),64,nDec), DEC_CREATE('60',64,nDec))) )
		cRet    := cValToChar(DEC_RESCALE(nHFrac,nDec,0))

	ElseIf nTipoOrig == 3 .And. nTipoDest == 1

		nHoraFrac := Val( SubStr( cValor, 0, AT(':', cValor)-1 ) )  + ( Val( SubStr( cValor, AT(':', cValor)+1, 2 ) ) /60 )
		nUt       := (nHoraFrac * 60) / nCfgUT
		cRet      := cValToChar( nUt )

	ElseIf nTipoOrig == 3 .And. nTipoDest == 2

		nHoraFrac := Val( SubStr( cValor, 0, AT(':', cValor)-1 ) )   + ( Val( SubStr( cValor, AT(':', cValor)+1, 2 ) ) /60 )
		cRet      := cValToChar( nHoraFrac )

	ElseIf nTipoOrig == 2 .And.  nTipoDest == 1

		//nHFrac  :=  Val(cValor) * 60 / nCfgUT
		//cRet    :=  cValToChar( nHFrac )

		nHFrac  := DEC_MUL( DEC_CREATE(cValToChar(cValor),64,nDec) ,(DEC_DIV(DEC_CREATE('60',64,nDec), DEC_CREATE(cValToChar(nCfgUT),64,nDec))) )
		cRet    := cValToChar(DEC_RESCALE(nHFrac ,nDec ,0))

	ElseIf nTipoOrig == 2 .And. nTipoDest == 3
		cValor := cValToChar(cValor)
		cTempo := Strzero( Int(Val(cValor)) ,2) + ':' +  Strzero( Round((Val(cValor) - Int(Val(cValor))) * 60, 0) ,2 )

		cRet := cTempo
	EndIf
EndIf

If AT("*", cTempo) > 0
	cRet := "****"
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLRTS
Validações ao salvar ao salvar o Time-Sheet

@author David Gonçalves Fernandes
@since 03/07/09
@version 1.0

/*/
//-------------------------------------------------------------------
function JA144VLRTS()
//****************************************************
//verifica se a atividade é cobrável, se não for,
//verifica a preferencia para salvar o tempo faturado
// como 0 (zero) no lançamento / alteração do time-sheet
//****************************************************/
	Local lRet := .T.

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144CPART()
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
Local cUTR, cTEMPOR, cHORAR

	If nOperation == 3 .OR. nOperation == 4
		If nTipoApon == 1
			cUTR := oModel:GetValue(cIdNUE, "NUE_UTR")
			lRet :=	Empty( cUTR ).OR.(cPart1_old == cUTR )
			nUt_old := oModel:GetValue(cIdNUE, "NUE_UTL")
		ElseIF nTipoApon == 2
			cTEMPOR := oModel:GetValue(cIdNUE, "NUE_UTR")
			lRet :=	Empty( cTEMPOR ).OR.(cPart1_old == cTEMPOR )
			nHrFra_old := oModel:GetValue(cIdNUE, "NUE_TEMPOL")
		ElseIf nTipoApon == 3
			cHORAR := oModel:GetValue(cIdNUE, "NUE_UTR")
			lRet :=	Empty( cHORAR ).OR.(cPart1_old == cHORAR )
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
    /*
	If !IsMemVar('CUserLogado') .Or. Empty(CUserLogado) // Cria se não estiver criada, e a preenche.
		CUserLogado := JurUsuario(__CUSERID)
	EndIf

	if oModel:GetOperation() == 3   //Se for inclusão, sugere o participante logado
		oModel:SetValue("NUEMASTER","NUE_CPART1", CUserLogado )
		oModel:SetValue("NUEMASTER","NUE_CPART2", CUserLogado )
	EndIf

	cPart1_old := oModel:GetValue("NUEMASTER","NUE_CPART1")
	*/

	nUt_old		:= oModel:GetValue("NUEMASTER","NUE_UTL")
	nHrFra_old	:= oModel:GetValue("NUEMASTER","NUE_TEMPOL")
	cMrMin_old	:= oModel:GetValue("NUEMASTER","NUE_HORAL")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144SET
Função para marcas os time-sheets filtrados no browse como cobrável / não cobrável ou revisado / não revisado

@param 	cTipo  	Tipo da alteração a ser executada nos time-Sheets
								1 - Marca os Time-Sheets como cobráveis / não cobráveis
								2 - Marca os Time-Sheets como revisados / não revisados

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA144SET(cTipo)
	Local lRet      := .T.
	Local nCountNUE := 0

	Local aArea     :=  GetArea()
	Local aAreaNUE  :=  NVQ->( GetArea() )
	Local cFiltro   := ''
	Local cMsg			:= ''

	cFiltro   := oBrowse:OFWFILTER:GetExprADVPL()
	if !Empty(cFiltro)
		if cTipo == '1'
			cCampo := 'NUE_COBRAR'
		ElseIf cTipo == '2'
			cCampo := 'NUE_REVISA'
		EndIf

		cAltera := JASelOpcao(cCampo)
		if !Empty(cAltera)
			cAux := &( '{|| ' + cFiltro + ' }')
			NUE->( dbSetFilter( cAux, cFiltro ) )

			NUE->( dbgotop() )
			While !(NUE->( EOF() ))
	    	If NUE->NUE_SITUAC == '1'
					RecLock( 'NUE', .F. )
					NUE->&( cCampo )	:= cAltera
					MsUnlock()
					ncountNUE++
				EndIf
				NUE->( dbSkip() )
			End

			NUE->( dbClearFilter() )
			cMsg := str(ncountNUE) + STR0015 //" lançamentos alterados."
		EndIf
	Else
		cMsg := STR0018 //"É necessário fazer um filtro para alterar os lançamentos"
	EndIf

	if !Empty(cMsg)
		JurMsgErro( cMsg )
	EndIf

	RestArea( aAreaNUE )
	RestArea( aArea )

Return lRet
/**********************************************************
Static Function FuncTmp()
Local cRet := ''
Local nI
Local cLit := ''

For nI := 1 to Len( oBrowse:OFWFILTER:AFILTER )

	If oBrowse:OFWFILTER:AFILTER[nI][6]
		cRet += cLit + oBrowse:OFWFILTER:AFILTER[nI][2]
		cLit := ' .AND. '
	EndIf

Next

Return cRet
**********************************************************/
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NVE
Rotina para consulta padrão de caso , considerando o parâmetro dias de encerramento do caso e as permissões do participante logado.
Uso Geral.

@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja

@Return cRet	 		Comando para filtro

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

@param 	cCampo  	Nome do campo que executará o gatilho
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144EXECP(cCampo)
Local lRet        := .T.
Local aArea       := GetArea()
Local aAreaNVE    := NVE->(GetArea())
Local oModel      := FWModelActive()
Local cIDNUE      := IIf( oModel:GetId() == 'JURA202', "NUEDETAIL", "NUEMASTER" )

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

@sample

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLCLI(cCampo)
Local lRet      := .T.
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
	JA144VALTS( FwFldGet("NUE_COD"), .T., Iif(FindFunction("JurIsRest"), !JurIsRest(), .T.) )
EndIf

If lRet
  lRet := JURA144V1("UTR", lAltLote, .T.) // verifica se o tipo de atividade e nao cobravel e atualiza os valores do ts
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLBI
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLDEB(cCampo)
Local lRet     := .T.

	Do Case
	Case cCampo == "NUE_CFASE"
		lRet := JAEBILLCPO(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CFASE"), )
	Case cCampo == "NUE_CTAREF"
		lRet := JAEBILLCPO(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CFASE"), FwFldGet("NUE_CTAREF"))
	Case cCampo == "NUE_CTAREB"
		lRet := JAEBILLATV(FwFldGet("NUE_CCLIEN"), FwFldGet("NUE_CLOJA"), FwFldGet("NUE_CTAREB"))
	End Case

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLCPO
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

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
Local lAltLote   := IsInCallStack('JA145ALT2')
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

If (nOperation == 3 .OR. nOperation == 4 )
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
			JA144VALTS( FwFldGet("NUE_COD"), .T., Iif(FindFunction("JurIsRest"), !JurIsRest(), .T.) )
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

If !lRet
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
//Local cClien   := FWFldGet("NUE_CCLIEN")
//Local cLoja    := FWFldGet("NUE_CLOJA")
//Local cCaso    := FWFldGet("NUE_CCASO")
//Local cAtiv    := FWFldGet("NUE_CATIVI")

	//cRet := JURATIV(cClien, cLoja, cCaso, cAtiv)
	cRet := JurGetDados('NRC',1,xFilial('NRC')+FWFldGet("NUE_CATIVI"),'NRC_DESC')

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DESCS
Funções para etorna a descrição dos campos:
Título do caso
Descrição da atividade no idioma do caso
Uso Geral.
@param 	cCampo	"NUE_DATIVI" ou "NUE_DCASO"

@Return lRet	 	.T./.F. As informações são válidas ou não

@author David G. Fernandes
@since 14/08/09
@version 1.0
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

EndCase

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
	local cIdNUE    := IIf( IsJura202(), "NUEDETAIL",  "NUEMASTER" )
	Local oStruct := oView:GetModel(cIdNUE)
	Local cMemo	 := ''


	if (INCLUI .OR. ALTERA )
		if !Empty( oStruct:GetValue("NUE_COD") ) .And. oStruct:CanSetValue("NUE_DESC")
			cMemo	:= oStruct:GetValue("NUE_DESC")
			JurSpell(,@cMemo)
			oStruct:SetValue("NUE_DESC",cMemo)
		EndIf
  EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144NT0NW1
função para validar os referências dos campos de contrato envolvido

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144NT0NW1()
	Local lRet     := .T.
	Local oModel := FWModelActive()
	Local cClien := oModel:GetValue("NUEMASTER", 'NUE_CCLIEN')
	Local cLoja  := oModel:GetValue("NUEMASTER",'NUE_CLOJA')
	Local cCaso  := oModel:GetValue("NUEMASTER",'NUE_CCASO')


	JAF3NT0(cClien, cLoja, cCaso)
	/*
	if !lRet
		JurMsgErro(STR0019)	 //"Problema na consulta de contratos"
	EndIf
	*/

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLDLT
retorna o nome do cliente envolvido para o lançamento

@author David Gonçalves Fernandes
@since 29/12/09
@version 1.0

//-------------------------------------------------------------------
Function JA144VLDLT(oModel)    // descontinuado - chamado 4215
Local lRet       := .T.
Local cLitis     := '2'
Local oStructNUW := oModel:GetModel('NW1DETAIL')
Local nQtdLine   := oStructNUW:GetQtdLine()
Local nLine      := 1
Local nDelLine   := 0

	cLitis := JurGetDados('NVE',1, xFilial('NVE')+FwFldGet('NUE_CCLIEN')+FwFldGet('NUE_CLOJA')+FwFldGet('NUE_CCASO'), 'NVE_LITIS' ) // descontinuado - chamado 4215

	If cLitis == '1'
		For nLine := 1 to nQtdLine
			If Empty(oStructNUW:GetValue('NW1_CCONTR')) .OR. (oStructNUW:IsDeleted() )
				nDelLine ++
			EndIf
		Next
	 // Validacao descontinuada  para atender chamado 2787 em 06-12-10
	 // if nQtdLine - nDelLine <= 0
	 	//	cMsg := STR0020//"Para Casos de Litisconsórcio é necessário incluir pelo menos 1 envolvido"
		//	lRet := .F.
	 // EndIf



	EndIf

	if !lRet
		JurMsgErro(cMsg) //"Problema na consulta de contratos"
	EndIf

Return lRet
/*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144ATLAM
função para validar os referências dos campos de contrato envolvido

@param 	cCampo  	Nome do campo que será validado (Fase / ou Tarefa)
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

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
/*/{Protheus.doc} JA144DESFA(cCampo,lModel)
Atualiza a descrição da tarefa e-billing
Melhoria de desempenho pra abertura de tela da pre-fatura

@param  cCampo      Nome do campo
@param  lModel     Indica se é modelo (inclusao alteração, gatilho). Utilizar .F. para inilizador padrão/ browser

@Return cRet Retorna a descrição conforme o campo

@Obs Não usar jurgetDados em fuções de dicionario

@author Luciano Pereira dos Santos
@since  07/01/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Function JA144DESFA(cCampo, lModel)
Local cRet      := ""
Local cCodEbi   := ""
Local cDoc      := ""
Local cEmp      := ""
Local cFase     := ""
Local cTaref    := ""
Local cAtivEb   := ""
Local oModel    := Nil
Local oModelNUE := Nil
Local oModelNX1 := Nil

Default lModel := .T.

oModel  := Iif( oModelOld == Nil, FWModelActive(), oModelOld)

If lModel

	If oModel != Nil .And. oModel:GetId() == "JURA202"
		oModelNUE := oModel:GetModel("NUEDETAIL")
		oModelNX1 := oModel:GetModel("NX1DETAIL")
		cEmp      := oModelNX1:GetValue("NX1_CEMP")
		If !Empty(cEmp)
			cDoc  := oModelNX1:GetValue("NX1_CDOC")
		EndIf
	Else
		oModelNUE := oModel:GetModel("NUEMASTER")
		cEmp    := POSICIONE("NUH",1,xFilial("NUH")+ oModelNUE:GetValue("NUE_CCLIEN") + oModelNUE:GetValue("NUE_CLOJA"),"NUH_CEMP")
		If !Empty(cEmp)
			cDoc := POSICIONE("NRX",1,xFilial("NRX")+ cEmp,"NRX_CDOC")
		EndIf
	Endif

	cFase   := oModelNUE:GetValue("NUE_CFASE" )
	cTaref  := oModelNUE:GetValue("NUE_CTAREF")
	cAtivEb := oModelNUE:GetValue("NUE_CTAREB")
Else

	If oModel != Nil .And. oModel:GetId() == "JURA202"
		oModelNUE := oModel:GetModel("NUEDETAIL")
		oModelNX1 := oModel:GetModel("NX1DETAIL")
		cEmp      := oModelNX1:GetValue("NX1_CEMP")
		If !Empty(cEmp)
			cDoc  := oModelNX1:GetValue("NX1_CDOC")
		EndIf
	Else
		cEmp    := POSICIONE("NUH",1,xFilial("NUH")+ NUE->NUE_CCLIEN + NUE->NUE_CLOJA,"NUH_CEMP")
		If !Empty(cEmp)
			cDoc := POSICIONE("NRX",1,xFilial("NRX")+ cEmp,"NRX_CDOC")
		EndIf
	EndIf

	cFase   := NUE->NUE_CFASE
	cTaref  := NUE->NUE_CTAREF
	cAtivEb := NUE->NUE_CTAREB
EndIf

Do Case
	Case cCampo == 'NUE_DFASE'
		cRet := J202FaseEb('2', cFase, cDoc) //Rotina de cache na JURA202

	Case cCampo == 'NUE_DTAREF'
		If !Empty(cTaref)
			cCodEbi := J202FaseEb('1', cFase, cDoc) //Rotina de cache na JURA202
			cRet    := POSICIONE("NRZ",2,xFilial("NRZ")+ cDoc+ cCodEbi + cTaref, 'NRZ_DESC')
		EndIf
	Case cCampo == 'NUE_DTAREB'
		If !Empty(cAtivEb)
			cRet := POSICIONE('NS0',2,xFilial('NS0')+ cDoc + cAtivEb, 'NS0_DESC')
		EndIf
	Otherwise
		cRet := ""

EndCase

Return cRet


/*/{Protheus.doc} J144VldPer
Verifica se a soma do percentual de Rateio é igual a 100%

@author Jacques Alves Xavier
@since 04/02/2010
@version 1.0

//-------------------------------------------------------------------
Function J144VldPer()  // descontinuado - chamado 4215
	Local lRet       := .T.
	Local nTotPerc   := 0
	Local oModel     := FWModelActive()
	Local oModNW1Det := oModel:GetModel('NW1DETAIL')
	Local nConLin    := 0
	Local nLinAnt    := oModNW1Det:GetLine()

  If JurGetDados('NVE',1, xFilial('NVE')+FwFldGet('NUE_CCLIEN')+FwFldGet('NUE_CLOJA')+FwFldGet('NUE_CCASO'), 'NVE_LITIS' ) == '1'
		For nConLin := 1 To oModNW1Det:GetQtdLine()
			oModNW1Det:GoLine(nConLin)
			If !oModNW1Det:IsDeleted()
			  nTotPerc += oModNW1Det:GetValue('NW1_PERC')
			EndIf
		Next

		oModNW1Det:GoLine(nLinAnt)

	  If !(nTotPerc == 100)
	    lRet := .F.
			JurMsgErro(STR0024) // A soma dos percentuais de rateio deve ser igual a 100%
	  EndIf
	EndIf

Return lRet
/*/


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VALTS
Retorna o valor da Moeda e Valor

@author Jacques Alves Xavier
@since 04/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VALTS( cCodTS, lReval, lTela )
Local oModel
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

Default lReval := .F.
Default lTela  := .F.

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
			aResult		:= JURA200( cCodTS, cPart, cCliente, cLoja, cCaso, cAnoMes )
			aResult[1]	:= NUE->NUE_CMOEDA
			aResult[2]	:= NUE->NUE_VALORH
		EndIf

		If Empty(aResult)
			lRet := .F.
			ApMsgStop( STR0025 ) // Erro na valorização do Time Sheet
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
				If lJ170GRAVA
					J170GRAVA("NUE", xFilial('NUE') + CCodTS, "4")
				EndIf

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
/*/{Protheus.doc} JU056VLCON
Verifica se o valor do campo de contrato é válido quando o mesmo o
digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Campo de contrato a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não

@sample
JU056VLCON('NW3DETAIL','NW3_CCONTR')

@author Jacques Alves Xavier
@since 04/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU056VLCON(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()
Local cQuery   := JAQRYNT0(FWFldGet('NUE_CCLIEN'), FWFldGet('NUE_CLOJA'), FWFldGet('NUE_CCASO'))
Local cCod     := oModel:GetValue(cMaster,cCampo)

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

//(cAlias)->( dbSelectArea( cAlias ) )
//(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NT0_COD == cCod
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0026) // Não é possível vincular este contrato
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VERPRE
Rotina para validar se exite pré-fatura para o Time Sheet

@author Jacques Alves Xavier
@since 05/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
function JA144VERPRE(cPreFat, cLancTab, lMudaSit)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())
Local cMsg      := ""
Local cPartLog  := JurUsuario(__CUSERID)

Default cLancTab := ""
Default lMudaSit := .T.

If !Empty(cPartLog)
	If !Empty(cPreFat)

		If (JurGetDados("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_LCPRE") == '1')
			If !Empty(cLancTab)
				cMsg :=	J144VlTAB(cLancTab,cPreFat )
				If !Empty(cMsg)
					lRet := .F.
					JurMsgErro(cRet) //Ver criticas de erro na rotina J144VlTAB
				EndIf
			EndIf

			If lRet
				NX0->(dbSeek(xFilial('NX0') + cPreFat))
				If NX0->NX0_SITUAC $ '2|3|D|E'  //Pré-Fatura alterével
					If lMudaSit
						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := JurUsuario(__CUSERID)
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())
					Endif
				ElseIf NX0->NX0_SITUAC $ '5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada
					lRet := .F.
					JurMsgErro(STR0055) // "Não foi possível realizar as alterações, o lançamento possui minuta!"
				ElseIf NX0->NX0_SITUAC == '4' //'Definitivo'
					lRet := .F.
					JurMsgErro(STR0030) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em Definifivo!"
				ElseIf NX0->NX0_SITUAC == 'C' .And. Iif(FindFunction("JurIsRest"), !JurIsRest(), .T.) // Em Revisão - permitir o ajuste quando partir do REST, devido a alteração de valor e partic
					lRet := .F.
					JurMsgErro(STR0124) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
				ElseIf NX0->NX0_SITUAC == 'F' //Aguardando Sincronização
					lRet := .F.
					JurMsgErro(STR0124) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
				EndIf
			EndIf
		Else
			lRet := .F.
			JurMsgErro(STR0102) //"O participante não tem permissão para alterar Time Sheet com Pré-faturas."
		EndIf
	EndIf

Else
	lRet := .F.
	JurMsgErro(STR0109) //"O usuário logado não esta relacionado a nenhum participante! Verifique."
EndIf

RestArea( aArea )
RestArea( aAreaNX0 )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144F3NV4
Monta a consulta padrão de Serviços Tabelados
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144F3NV4()
	Local lRet     := .F.
	Local aAreaNW3 := NW3->( GetArea() )
	Local aArea    := GetArea()
	Local cQuery   := JA144QRY('NV4')

	cQuery := ChangeQuery(cQuery, .F.)

	uRetorno := ''

	RestArea( aAreaNW3 )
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
Static Function JA144QRY(cAliasF3)
Local cQuery := ''

if cAliasF3 == 'NV4'
	cQuery := " SELECT NV4.NV4_COD, NV4.NV4_CCLIEN, NV4.NV4_CLOJA, NV4.NV4_CCASO, NV4.NV4_CTPSRV, NR3.NR3_DESCHO, NV4.NV4_VLHTAB, NV4.R_E_C_N_O_  NV4RECNO  "
	cQuery += "   FROM " +RetSqlName("NV4") + " NV4," +RetSqlName("NVE") + " NVE," +RetSqlName("NR3") + " NR3 "
	cQuery += "  WHERE NV4.NV4_CTPSRV = NR3.NR3_CITABE "
	cQuery += "    AND NV4.NV4_CCLIEN = NVE.NVE_CCLIEN "
	cQuery += "    AND NV4.NV4_CLOJA  = NVE.NVE_LCLIEN "
	cQuery += "    AND NV4.NV4_CCASO  = NVE.NVE_NUMCAS "
	cQuery += "    AND NR3.NR3_CIDIOM = NVE.NVE_CIDIO  "
	cQuery += "    AND NR3.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NV4.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NVE.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NV4.NV4_SITUAC = '1' "
	cQuery += "    AND ((NV4.NV4_CONC = '1' AND NV4.NV4_DTCONC >= '" +DtoS(FWFldGet('NUE_DATATS'))+ "') OR NV4.NV4_CONC = '2') "
	cQuery += "    AND NR3.NR3_FILIAL = '" + xFilial( "NR3" ) +"'"
	cQuery += "    AND NV4.NV4_FILIAL = '" + xFilial( "NV4" ) +"'"
	cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) +"'"
	cQuery += "    AND NV4.NV4_CCLIEN = '" + FWFldGet('NUE_CCLIEN') + "'"
	cQuery += "    AND NV4.NV4_CLOJA  = '" + FWFldGet('NUE_CLOJA') + "'"
	cQuery += "    AND NV4.NV4_CCASO  = '" + FWFldGet('NUE_CCASO') + "'"
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLT
Verifica se o valor do campo de serviço tabelado é válido quando o mesmo o digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Campo de tabelado a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não

@sample
Vazio().Or.JA144VLT("NUEMASTER","NUE_CLTAB")

@author Jacques Alves Xavier
@since 09/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144VLT(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JA144QRY('NV4')
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()
Local cCod     := AllTrim(oModel:GetValue(cMaster,cCampo))

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	//(cAlias)->( dbSelectArea( cAlias ) )
	//(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If AllTrim((cAlias)->NV4_COD) == cCod
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0031) // Não é possível vincular este Lançamento Tabelado para o Cliente/Loja e Caso preenchido. Verifique!
	EndIf

	(cAlias)->( dbcloseArea() )
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REVAL
Revaloriza o time-sheet relecionado

@Param cAliasF3   Tabela de pesquisa

@Return cQuery	 	Query montada

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144REVAL(cCodTS)
	If ApMsgYesNo(STR0033) //"Deseja revalorizar o Time-Sheet selecionado?"
		If JA144VALTS(cCodTS, .T., .F.)
			MsgInfo(STR0086) //"Time Sheet Revalorizado com sucesso!"
		Endif
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REVAL
Verifica se o TS está Faturado/WO

@Param cCampo     Campo a ser validado

@Return lRet	 	  .T./.F.

@author Jacques Alves Xavier
@since 12/03/2010
@version 1.0
/*/
//-------------------------------------------------------------------
/*
Function JA144VWHEN(cCampo)
Local lRet := .T.
  If IsInCallStack( 'JURA144' )
		If cCampo == "NUE_CFASE"
			lRet := JAUSAEBILL(FWFLDGET("NUE_CCLIEN"),FWFLDGET("NUE_CLOJA")).And.FWFldGet("NUE_SITUAC") == '1'
	  ElseIf cCampo $ 'NUE_VALORH / NUE_VALOR / NUE_VALOR1'
	    lRet := .F.
	  Else
			lRet := FWFldGet("NUE_SITUAC") == '1'
		EndIf
  EndIf

Return lRet
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144PrcTrf
Processa as transferencias da opcao transferencia por lote

@param  dDtIni		Data inicial do periodo
@param  dDtFin		Data final do periodo
@param  cPart1		Codigo do advogado
@param  cCliOri	Cliente origem
@param  cLojaOri	Loja origem
@param  cCasoOri	Caso origem
@param  cCliDes 	Cliente destino
@param  cLojaDes 	Loja destino
@param  cPart1Des	Caso destino

@Return Nil

@author Claudio Donizete de Souza
@since 29/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144PrcTrf(dDtIni, dDtFin, cPart1, cCliOri, cLojaOri, cCasoOri, cCliDes, cLojaDes, cCasoDes)
Local cAliasTrb := GetNextAlias()
Local cWhere    := If(!Empty(cPart1), "%NUE_CPART1 = '" + cPart1 + "' AND NUE_CCASO = '" + cCasoOri + "'%","%NUE_CCASO = '" + cCasoOri + "'%")
Local oModel    := FWLoadModel( "JURA144" )
Local lRet      := .T.
Local aAreaNUE  := NUE->(GetArea())
Local bTitulo   := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), X3Titulo() }
Local aErro

	BeginSql Alias cAliasTrb
		SELECT R_E_C_N_O_ RECNONUE
		  FROM %table:NUE%
	   WHERE NUE_FILIAL = %xFilial:NUE%
       AND NUE_DATATS >= %exp:DTOS(dDtIni)%
    	 AND NUE_DATATS <= %exp:DTOS(dDtFin)%
    	 AND NUE_CCLIEN = %exp:cCliOri%
    	 AND NUE_CLOJA  = %exp:cLojaOri%
    	 AND NUE_SITUAC = '1'
    	 AND %exp:cWhere%
    	 AND %notDel%
	EndSql

	oModel:SetOperation(MODEL_OPERATION_UPDATE)

	Begin Transaction

		While (cAliasTrb)->(!Eof())
			NUE->(MsGoto((cAliasTrb)->RECNONUE))
			oModel:Activate()
			If oModel:SetValue("NUEMASTER","NUE_CCLIEN", cCliDes ) 				 .And. ;
				 oModel:SetValue("NUEMASTER","NUE_CLOJA", cLojaDes ) 				 .And. ;
				 oModel:SetValue("NUEMASTER","NUE_CCASO", cCasoDes ) 				 .And. ;
				 oModel:SetValue("NUEMASTER","NUE_CATIVI", NUE->NUE_CATIVI ) .And. ;
				 oModel:VldData()
		 		oModel:CommitData()
			Else
				aErro := oModel:GetErrorMessage()
				Alert( STR0050+CRLF + CRLF+; //"Não foi possível efetuar a transferência do TS abaixo:"
						   Eval(bTitulo, "NUE_COD") + ": " + NUE->NUE_COD + CRLF+ CRLF+;
           		 STR0052 + CRLF + ; //"Mensagem de erro: "
           		 aErro[MODEL_MSGERR_MESSAGE]+;
           		 If(!Empty(aErro[MODEL_MSGERR_SOLUCTION]), CRLF + STR0053 + CRLF + aErro[MODEL_MSGERR_SOLUCTION],"")) //"Solução: "
				lRet := .F.
			Endif
			oModel:DeActivate()
			(cAliasTrb)->(DbSkip())
		End

	End Transaction

	(cAliasTrb)->(DbCloseArea())
	NUE->(RestArea(aAreaNUE))

Return lRet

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
Local aAreaNW0 := NW0->(GetArea())

If oModel:GetOperation() == MODEL_OPERATION_DELETE

	NW0->( dbSetOrder(1) ) //NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
	If NW0->( dbSeek(xFilial("NW0")+NUE->NUE_COD) )

		While !NW0->(EOF()) .And. xFilial("NW0")+NW0->NW0_CTS == xFilial("NUE")+NUE->NUE_COD

			If (NW0->NW0_SITUAC $ "2|3") .and. NW0->NW0_CANC == '2'  //2- Não cancelada
				lRet := .F.
				Exit
			EndIf

			NW0->(dbSkip())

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

	cSQL := "	SELECT COUNT(*) QTD"
	cSQL += "	  FROM "+RetSqlname('NUU')+" NUU (NOLOCK) "
	cSQL += "	 WHERE NUU.NUU_FILIAL = '" + xFilial("NUU") +"' "
	cSQL += "    AND NUU.D_E_L_E_T_ = ' ' "
	cSQL += "	   AND NUU.NUU_CCLIEN = '"+FwFldGet('NUE_CCLIEN')+"'"
	cSQL += "	   AND NUU.NUU_CLOJA  = '"+FwFldGet('NUE_CLOJA') +"'"
	cSQL += "	   AND NUU.NUU_CCASO  = '"+FwFldGet('NUE_CCASO') +"'"
	cSQL += "	   AND NUU.NUU_AMINI <= '"+cData+"'"
	aSqlRet := JurSQL(cSQL, {"QTD"})

	lRet := aSqlRet[1][1] > 0

	If !lRet
		JurMsgErro(STR0057) //"Não existe histórico do caso para esta data do Time Sheet!"
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA144TLt
Tudo que estiver no cliente/loja/Caso de origem sera alterado para os dados de destino informados

@author Andre Godoi
@since 29/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA144TLt()
Local aArea       := GetArea()
Local lRet        := .F.
Local cAdv	      := CriaVar( 'NUE_CPART1'  )
Local dDataIn	    := Date()
Local dDataFn	    := Date()
Local oLkUpSA1O   := __FWLookUp('SA1NUH')
Local oLkUpSA1D   := __FWLookUp('SA1NUH')
Local oGet1, oGet2, oGet3, oGet4, oGet5, oGet6, oGet7, oGet8, oGet9, oGet
Private oDlg
Private cCliOr    := CriaVar('A1_COD')
Private cLojaOr   := CriaVar('A1_LOJA')
Private cCasoOr     := CriaVar('NUE_CCASO')
Private cCliDes   := CriaVar('A1_COD')
Private cLojaDes  := CriaVar('A1_LOJA')
Private cCasoDes    := CriaVar('NUE_CCASO')

DEFINE MSDIALOG oDlg TITLE STR0085 FROM 243,221 TO 633,551 PIXEL //"Informar"

oLkUpSA1O:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliOr, @cLojaOr  ) } )
oLkUpSA1D:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliDes, @cLojaDes  ) } )

//-- "Periodo"
@ 005,005 Say STR0035 Size 030,008 PIXEL OF oDlg	//"Periodo"
@ 015,005 Say STR0036 Size 030,008 PIXEL OF oDlg	//"Data Inicial"
@ 015,040 MsGet oGet1 Var dDataIn Valid IIf( Empty( dDataIn ), JurMsgErro(STR0058), .T.) Size 060,009 PIXEL OF oDlg HasButton
@ 030,005 Say STR0037 Size 030,008 PIXEL OF oDlg	//"Data Final"
@ 030,040 MsGet oGet2 Var dDataFn Valid IIf( Empty( dDataFn ), JurMsgErro(STR0058), .T.) Size 060,009 PIXEL OF oDlg HasButton
@ 045,005 Say STR0038 Size 030,008  PIXEL OF oDlg
@ 045,040 MsGet oGet3 Var cAdv F3 'RD0ATV' Size 060,009 PIXEL OF oDlg HasButton



//-- "Origem"
@ 070,005 Say STR0039 Size 030,008 PIXEL OF oDlg	//"Origem"

@ 080,005 Say STR0040 Size 030,008 PIXEL OF oDlg	//"Cliente"
@ 080, 040 MsGet oGet4 Var cCliOr Size 060, 009 Pixel Of oDlg F3 'SA1NUH';
			Valid Vazio() .Or. ExistCpo( 'SA1', cCliOr ) HasButton
oGet4:bF3 := {|a,b,c| Iif(oLkUpSA1O:Activate(cCliOr+cLojaOr),;
(oLkUpSA1O:ExecuteReturn(oGet4),oGet4:lModified := .T.,oGet5:lModified := .T.,oGet5:Refresh()),Nil), oLkUpSA1O:DeActivate()}

@ 095,005 Say STR0041 Size 030,008 PIXEL OF oDlg	//"Loja"
@ 095,040 MsGet oGet5 Var cLojaOr Size 060,009 PIXEL OF oDlg;
          Valid Vazio() .Or. ExistCpo('SA1', cCliOr + cLojaOr) HasButton

@ 110,005 Say STR0042 Size 030,008 PIXEL OF oDlg	//"Caso"
@ 110,040 MsGet oGet6 Var cCasoOr F3 "NVEORI" Size 060,009 PIXEL OF oDlg Valid Vazio() .Or. _VldField("cCasoOr",cCasoOr) HasButton

//-- "Destino"
@ 135,005 Say STR0043 Size 030,008 PIXEL OF oDlg	//"Origem"

@ 145,005 Say STR0040 Size 030,008 PIXEL OF oDlg	//"Cliente"
@ 145,040 MsGet oGet7 Var cCliDes Size 060,009 PIXEL OF oDlg F3 'SA1NUH';
Valid  Vazio() .Or. ExistCpo( 'SA1', cCliDes ) HasButton
oGet7:bF3 := {|a,b,c| Iif(oLkUpSA1D:Activate(cCliDes+cLojaDes),;
      (oLkUpSA1D:ExecuteReturn(oGet7),oGet7:lModified := .T.,oGet8:lModified := .T.,oGet8:Refresh());
      ,Nil), oLkUpSA1D:DeActivate()}

@ 160,005 Say STR0041 Size 030,008 PIXEL OF oDlg	//"Loja"
@ 160,040 MsGet oGet8 Var cLojaDes Size 060,009 PIXEL OF oDlg;
Valid Vazio() .Or. ExistCpo('SA1', cCliDes + cLojaDes)  HasButton

@ 175,005 Say STR0042 Size 030,008 PIXEL OF oDlg	//"Caso"
@ 175,040 MsGet oGet9 Var cCasoDes F3 "NVEDES" Size 060,009 PIXEL OF oDlg  Valid Vazio() .Or. _VldField("cCasoDes",cCasoDes) HasButton


@ 160,115 Button STR0062 Size 037,012 PIXEL OF oDlg;  //-- "OK"
Action {|| IIf(JA144Tnas(dDataIn,dDataFn,cAdv,cCliOr,cLojaOr,cCasoOr,cCliDes,cLojaDes,cCasoDes),oDlg:End(),Nil)}
@ 175,115 Button STR0063 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"

ACTIVATE MSDIALOG oDlg CENTERED

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Tnas
Revisao da Pré-Fatura
@author Ernani Forastieri
@since 15/12/09
@version 1.0
	Data inicial do periodo
	Data final do periodo
	Codigo do advogado
	Cliente origem
	Loja origem
	Caso origem
	Cliente destino
	Loja destino
	Caso destino
/*/
//-------------------------------------------------------------------
Static Function JA144Tnas(dDataIn,dDataFn,cAdv,cCliOr,cLojaOr,cCasoOr,cCliDes,cLojaDes,cCasoDes)
Local lOk   := .T.

	Do Case
		Case Empty(dDataIn) .Or. Empty(dDataFn)
				Aviso("JURA144",STR0059,{STR0062})	//--"Dados de datas são obrigatórias" // "OK"
				lOk   := .F.
		Case Empty(cCliOr) .Or. Empty(cLojaOr) .Or. Empty(cCasoOr)
				Aviso("JURA144",STR0060,{STR0062})//-- "Dados do Cliente Origem são Obrigatórios." // "OK"
				lOk   := .F.
	   	Case JurGetDados("NVE",1,xFilial("NVE")+cCliOr+cLojaOr+cCasoOr,"NVE_NUMCAS") <> cCasoOr
	   			Aviso("JURA144",STR0068,{STR0062})//-- "O conjunto Cliente + Loja + Caso (Origem) não foi encontrado. Verifique! " // "OK"
	   			lOk   := .F.
	   	Case Empty(cCliDes) .Or. Empty(cLojaDes) .Or. Empty(cCasoDes)
				Aviso("JURA144",STR0061,{STR0062})   //-- "Dados do Cliente Destino são Obrigatórios." // "OK"
				lOk   := .F.
	   	Case JurGetDados("NVE",1,xFilial("NVE")+cCliDes+cLojaDes+cCasoDes,"NVE_NUMCAS") <> cCasoDes
	   			Aviso("JURA144",STR0069,{STR0062})//-- "O conjunto Cliente + Loja + Caso (Destino) não foi encontrado. Verifique! " // "OK"
	   			lOk   := .F.
	   	Case JurGetDados('NUH', 1, xFilial('NUH')+cCliOr +cLojaOr , "NUH_UTEBIL") == "2" .And. ;
 			    JurGetDados('NUH', 1, xFilial('NUH')+cCliDes+cLojaDes, "NUH_UTEBIL") == "1"
				Aviso("JURA144",STR0067,{STR0062})   //-- "Não será possivel efetuar a transferência, pois o Cliente Destino utiliza E-Billing e o Origem não. Verifique!" // "OK"
				lOk   := .F.
	EndCase

	If lOk .And. MsgYesNo(STR0045) //"Confirma transferência conforme parâmetros anteriores?"
		lOk   := .F.
		CursorWait()
		MsgRun( STR0046,, { || lOk := JA144PrcTrf(dDataIn, dDataFn, Alltrim(cAdv), Alltrim(cCliOr), Alltrim(cLojaOr),;
				  Alltrim(cCasoOr), Alltrim(cCliDes), Alltrim(cLojaDes), Alltrim(cCasoDes)) } )  //"Aguarde! Processando as transferências..."
		CursorArrow()
		If lOk
			Aviso("JURA144",STR0047,{"Ok"}) //"Transferências realizadas"
		Else
			Aviso("JURA144",STR0049,{"Ok"}) // //"Não foi possível efetuar uma ou mais transferências"
		Endif
	Endif

Return lOk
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
Local cKey     := oLookUp:GetKey()
Local xValue   := ''
Local nI       := 0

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
/*/{Protheus.doc} _VldField(cOption)
Valida campos da rotina JURA144TLt
@param 	cCampo,cConteudo
@Return lRet

@author Jorge Heitor Toledo de Oliveira
@since 29/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function _VldField(cCampo,cConteudo)

Local lRet := .T.
Local aArea := GetArea()
Local cNumeraCaso := GetMV('MV_JCASO1') //Parametro que define o modo de numeração dos casos no sistema : 1=Por cliente+loja / 2=Por caso

If cCampo == "cCasoOr"
	If cNumeraCaso == "1" //Numera por Cliente + Loja
		If Empty(cCliOr) .Or. Empty(cLojaOr)
			MsgStop(STR0070)//"Cliente / Loja de Origem não preenchido(s) | Parametro MV_JCASO1 = 1 (Numera por cliente)"
			lRet := .F.
		Else
			DbSelectArea("NVE")
			DbSetOrder(1)
			If !DbSeek(xFilial("NVE")+cCliOr+cLojaOr+cConteudo)
				MsgStop(STR0072)//"Cliente + Loja + Caso não encontrado!"
				lRet := .F.
			EndIf
		EndIf
	ElseIf cNumeraCaso == "2" //Numera por caso
		DbSelectArea("NVE")
		DbSetOrder(3)
		DbSeek(xFilial("NVE")+cConteudo+"1")
		If !Found()
			lRet := .F.
			MsgStop(STR0073)//"Caso não encontrado!"
		Else
			cCliOr 	:= NVE->NVE_CCLIEN
			cLojaOr 	:=	NVE->NVE_LCLIEN
		EndIf
	EndIf
ElseIf cCampo == "cCasoDes"
	If cNumeraCaso == "1" //Numera por Cliente + Loja
		If Empty(cCliOr) .Or. Empty(cLojaOr)
			MsgStop(STR0071)//"Cliente / Loja de Destino não preenchido(s) | Parametro MV_JCASO1 = 1 (Numera por cliente)"
			lRet := .F.
		Else
			DbSelectArea("NVE")
			DbSetOrder(1)
			If !DbSeek(xFilial("NVE")+cCliDes+cLojaDes+cConteudo)
				MsgStop(STR0072)//"Cliente + Loja + Caso não encontrado!"
				lRet := .F.
			EndIf
		EndIf
	ElseIf cNumeraCaso == "2" //Numera por caso
		DbSelectArea("NVE")
		DbSetOrder(3)
		DbSeek(xFilial("NVE")+cConteudo+"1")
		If !Found()
			lRet := .F.
			MsgStop(STR0073)//"Caso não encontrado!"
		Else
			cCliDes  := NVE->NVE_CCLIEN
			cLojaDes :=	NVE->NVE_LCLIEN
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DivTS
Tela para informar o Cliente/Loja/Caso/UTs que receberao a divisao do valor da TS

@author Daniel Magalhaes
@since 27/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144DivTS()
Local cRet		:= ""
Local aArea    	:= GetArea()
Local aAreaNUE 	:= NUE->( GetArea() )
Local cCaso    	:= GETMV('MV_JCASO1')
Local bTitulo  	:= { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }
Local nMVJurTS2	:= GetMV("MV_JURTS2 ",,1)
Local cNUERecno	:= NUE->(Recno())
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
Local oDlg      := Nil
Local oCkDivTxt := Nil
Local lDivTxt   := .F.

If Select("NUEDIV") = 0
	ChkFile("NUE",.F.,"NUEDIV")
EndIf

NUEDIV->(DbGoTo(cNUERecno))

If Empty(NUEDIV->NUE_CPREFT) .Or. JA144VERPRE(NUEDIV->NUE_CPREFT,,.F.)
	If NUEDIV->NUE_SITUAC == '1' //Time-sheet Pendente

		Do Case
			Case nMVJurTS2 == 1
				cCpoVal1 := "NUE_UTR"
				xValAtu1 := Transform(NUEDIV->&(cCpoVal1),  JURX3INFO("NUE_UTR"		,	"X3_PICTURE"))

				cCpoVal2 := "NUE_UTL"
				xValAtu2 := Transform(NUEDIV->&(cCpoVal2),JURX3INFO("NUE_UTL"		,	"X3_PICTURE"))
			Case nMVJurTS2 == 2
				cCpoVal1 := "NUE_TEMPOR"
				xValAtu1 := Transform(NUEDIV->&(cCpoVal1),JURX3INFO("NUE_TEMPOR"	,	"X3_PICTURE"))

				cCpoVal2 := "NUE_TEMPOL"
				xValAtu2 := Transform(NUEDIV->&(cCpoVal2),JURX3INFO("NUE_TEMPOL"	,	"X3_PICTURE"))
			Case nMVJurTS2 == 3
				cCpoVal1 := "NUE_HORAR"
				xValAtu1 := Transform(NUEDIV->&(cCpoVal1),JURX3INFO("NUE_HORAR"		,	"X3_PICTURE"))

				cCpoVal2 := "NUE_HORAL"
				xValAtu2 := Transform(NUEDIV->&(cCpoVal2),JURX3INFO("NUE_HORAL"		,	"X3_PICTURE"))
			Otherwise
				cCpoVal1 := "NUE_UTR"
				xValAtu1 := Transform(NUEDIV->&(cCpoVal1),JURX3INFO("NUE_UTR"		,	"X3_PICTURE"))

				cCpoVal2 := "NUE_UTL"
				xValAtu2 := Transform(NUEDIV->&(cCpoVal2),JURX3INFO("NUE_UTL"		,	"X3_PICTURE"))
		EndCase

		Private cGetGrup := Criavar( 'NUE_CGRPCL' )
		Private cGetClie := Criavar( 'NUE_CCLIEN' )
		Private cGetLoja := Criavar( 'NUE_CLOJA' )
		Private cGetCaso := Criavar( 'NUE_CCASO' )
		Private cGetPart := Criavar( 'NUE_CPART1' )
		Private cGetVal1 := Criavar( cCpoVal1 )
		Private cGetVal2 := Criavar( cCpoVal2 )

		M->NUE_CGRPCL := Criavar('NUE_CGRPCL')
		M->NUE_CCLIEN := Criavar('NUE_CCLIEN')
		M->NUE_CLOJA  := Criavar('NUE_CLOJA')

		DEFINE MSDIALOG oDlg TITLE STR0076 FROM 000,000 TO 200,550 PIXEL // ###"Dividir TS com:"
		oTela		:= FWFormContainer():New(  oDlg )
		cIdTela 	:= oTela:CreateHorizontalBox( 100 )
		oTela:Activate(  oDlg, .F. )
		oPnlDlg		:= oTela:GeTPanel( cIdTela )

		oGetGrup := TJurPnlCampo():New(002,006,050,022,oPnlDlg,Eval(bTitulo, "NUE_CGRPCL"),'NUE_CGRPCL', {|| },{|| cGetGrup := oGetGrup:Valor, M->NUE_CGRPCL := oGetGrup:Valor},Nil,Nil,Nil,'ACY'   ) //"Grupo"
		oGetGrup:oCampo:bValid := {|| JA144VLTRA('1', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL) }

		oGetClie := TJurPnlCampo():New(002,066,050,022,oPnlDlg,Eval(bTitulo, "NUE_CCLIEN"),'NUE_CCLIEN', {|| },{|| cGetClie := oGetClie:Valor, M->NUE_CCLIEN := oGetClie:Valor},Nil,Nil,Nil,'SA1NUH') //"Cliente"

		oGetLoja := TJurPnlCampo():New(002,126,025,022,oPnlDlg,Eval(bTitulo, "NUE_CLOJA"),'NUE_CLOJA',  {|| },{|| cGetLoja := oGetLoja:Valor, M->NUE_CLOJA  := oGetLoja:Valor},Nil,Nil,Nil,Nil     ) //"Loja"
		oGetLoja:oCampo:bValid := {|| JA144VLTRA('2', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL) }

		oGetCaso := TJurPnlCampo():New(002,161,050,022,oPnlDlg,Eval(bTitulo, "NUE_CCASO"),'NUE_CCASO',  {|| },{|| cGetCaso := oGetCaso:Valor},Nil,Nil,Nil,'NVENUE') //"Caso"
		oGetCaso:oCampo:bValid := {|| JA144VLTRA('3', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL) }

		oGetPart := TJurPnlCampo():New(002,221,050,022,oPnlDlg,Eval(bTitulo, "NUE_SIGLA1"),'NUE_SIGLA1',{|| },{|| cGetPart := oGetPart:Valor},Nil,Nil,Nil,'RD0ATV') //"Participante"
		oGetPart:oCampo:bValid := {|| JA144VLTRA('4', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL) }
		oGetPart:oCampo:bWhen  := {|| nPart==1 }

		oGetValL := TJurPnlCampo():New(032,006,095,022,oPnlDlg,STR0077 + Eval(bTitulo, cCpoVal2),cCpoVal2,{|| },{|| cGetVal2 := oGetValL:Valor},Nil,Nil,Nil,Nil) //"Valor da nova TS Lan"
		oGetValL:oCampo:bValid := {|| Vazio(oGetValL:Valor) .Or. JA144VLTRA('5', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL) }

		oGetValR := TJurPnlCampo():New(032,126,095,022,oPnlDlg,STR0077 + Eval(bTitulo, cCpoVal1),cCpoVal1,{|| },{|| cGetVal1 := oGetValR:Valor},Nil,Nil,Nil,Nil) //"Valor da nova TS Rev"
		oGetValR:oCampo:bValid := {|| Vazio(oGetValR:Valor) .Or. JA144VLTRA('6', oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL) }

		oCkDivTxt 	:= TJurCheckBox():New( 	70, 006, STR0101,  {|u| if(Pcount()>0,lDivTxt:=u,lDivTxt) },;
										oPnlDlg,	100, 10, ,{ ||  } , , , , , , .T., , , )
		oCkDivTxt:lcheckjur := lDivTxt

		@ 062,006 Say STR0079 + Eval(bTitulo, cCpoVal2) + ":" Size 085,008 PIXEL OF oPnlDlg //"Valor da TS Atual - "
		@ 062,085 Say xValAtu2 Size 040,008 PIXEL OF oPnlDlg

		@ 062,126 Say STR0079 + Eval(bTitulo, cCpoVal1) + ":" Size 085,008 PIXEL OF oPnlDlg //"Valor da TS Atual - "
		@ 062,210 Say xValAtu1 Size 040,008 PIXEL OF oPnlDlg

		@ 080,171 Button STR0062 Size 045,012 PIXEL OF oPnlDlg  Action (cRet := JA144ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL, cNUERecno, oCkDivTxt:lcheckjur ), Iif(cRet != ".F.", oDlg:End(), Nil) ) //"Ok"
		@ 080,226 Button STR0075 Size 045,012 PIXEL OF oPnlDlg  Action (cRet :=".F.", oDlg:End()) //"Cancelar"

		ACTIVATE MSDIALOG oDlg CENTERED

	Else

		JurMsgErro(STR0081) // "Esta operação só está disponível para Time Sheets em situação Pendente."

	EndIf
EndIf

NUEDIV->(DbCloseArea())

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
Local nMVJurTS2 := GetMV("MV_JURTS2",Nil, 1 )
Local lMVJurTS3 := GetMV("MV_JURTS3",Nil, .F. )
Local lRet      := .T.
Local lDiv      := .T.
Local lGrpVen   := .F.
Local cCodGrp   := oGetGrup:Valor
Local cCodCli   := oGetClie:Valor
Local cCodLoj   := oGetLoja:Valor
Local cCodCas   := oGetCaso:Valor
Local cSiglaRev := oGetPart:Valor
Local cSiglaLan := ""
Local xNewValR  := oGetValR:Valor
Local xNewValL  := oGetValL:Valor
Local aAreaNUE  := NUE->(GetArea())
Local aAreaNX0  := NX0->(GetArea())
Local cCodTS    := NUEDIV->NUE_COD
Local cNumPreF  := NUEDIV->NUE_CPREFT
Local cNewCodTS := ""
Local aStrcNUE  := NUEDIV->(DbStruct())
Local aDataNUE  := {}
Local aNewData  := {}
Local aOldData  := {}
Local aCpoAlt   := {}
Local aEbil     := {}
Local nIdx      := 1
Local nPosCp    := 0
Local cCampo    := ""
Local cNewValR  := IIF(Valtype(xNewValR) == 'C', xNewValR, Str(xNewValR) )
Local cNewValL  := IIF(Valtype(xNewValL) == 'C', xNewValL, Str(xNewValL) )
Local xValNUER     //Valor do residuo a ser gravado na NUE original
Local xValNUEL     //Valor do residuo a ser gravado na NUE original
Local nValNUER  := 0
Local nValNUEL  := 0


Local nPosValH  := 0
Local nPosQtdH  := 0
Local nPosCot1  := 0
Local nPosCot2  := 0
Local nPosValT  := 0
Local nPosVal1  := 0
Local nValH     := 0
Local nQtdH     := 0

Local aConvLanc := {}
Local nCot1     := 0
Local nCot2     := 0
Local nVTEMP    := 0
Local cMoedaPf  := NX0->NX0_CMOEDA
Local dDtEmitPf := NX0->NX0_DTEMI

Local cCliOrig  := NUE->NUE_CCLIEN//&('NUE_CCLIEN')
Local cLojOrig  := NUE->NUE_CLOJA//&('NUE_CLOJA')
Local cCasOrig  := NUE->NUE_CCASO//&('NUE_CCASO' )
Local dDataTS   := NUE->NUE_DATATS

Local aStrcNW0  := NW0->(DbStruct())
Local aDataNW0  := {}
Local lTemCs    := J144TemCs(cNumPreF,cCodCli,cCodLoj,cCodCas)
Local bTitulo   := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }

Local oDlg      := nil
Local oTela     := nil
Local cIdTela   := nil
Local cIdBotao  := nil
Local cPnlDlg   := nil
Local cPnlBot   := nil
Local oTitOrig  := nil
Local oTitDest  := nil
Local oTSOrig   := nil
Local oTSDest   := nil
Local cTxtOri   := ""
Local cTxtDes   := ""

Local oStruct   := FWFormStruct( 1, "NUE" )
Local oModelFw  := NIL
Local cCopWhen  := ""
Local aErr      := {}
Local cMsg      := ""
Local cMsglog   := ""
Local cEmprOrig := ""
Local cEmprDest := ""
Local lCalMsg   := (IsInCallStack('JURA144'))

private cInstanc	:= "NUE"

Begin Sequence //Inclusão deste comando para utilização do comando Break.

	If IsJura202()
		oModelOld	:= FWModelActive()
	EndIf

	//-----------------------------------------
	//Monta o modelo do formulário
	//-----------------------------------------
	oModelFw:= MPFormModel():New( "JURA144DIV", /*Pre-Validacao*/, /*Pos-Validacao*/, Iif(lJ170GRAVA,{|oM| JA144CMB(oM)},) /*Commit*/,/*Cancel*/)
	oModelFw:AddFields( "NUEMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )

	oModelFw:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
	oModelFw:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
	//----------------------------------------/

	//Campos que sofrerao alteracao na Time Sheet Original
	AAdd(aCpoAlt,"NUE_FILIAL")
	AAdd(aCpoAlt,"NUE_COD"   )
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
	AAdd(aCpoAlt,"NUE_VALOR" )
	AAdd(aCpoAlt,"NUE_VALOR1")
	AAdd(aCpoAlt,"NUE_UTL"   )
	AAdd(aCpoAlt,"NUE_UTR"   )
	AAdd(aCpoAlt,"NUE_TEMPOL")
	AAdd(aCpoAlt,"NUE_TEMPOR")
	AAdd(aCpoAlt,"NUE_HORAL" )
	AAdd(aCpoAlt,"NUE_HORAR" )
	AAdd(aCpoAlt,"NUE_DESC" )
	AAdd(aCpoAlt,"NUE_CUSERA" )
	AAdd(aCpoAlt,"NUE_ALTDT" )

	DbSelectArea("NUEDIV")
	DbGoTo(cNUERecno)

	lGrpVen := !Empty( JurGetDados('SA1',1,xFilial('SA1')+cCodCli+cCodLoj,'A1_GRPVEN') )
	//Pelo parametro MV_JPARTSD pode-se desabilitar o campo de sigla
	If ( lGrpVen .And. Empty(cCodGrp) ) .Or. Empty(cCodCli) .Or. Empty(cCodLoj) .Or. Empty(cCodCas) /*.Or. Empty(cSiglaPar)*/ //.Or. Empty(xNewValR) .Or. Empty(xNewValL)
		lRet := .F.
		JurMsgErro(STR0078) //"Preencher corretamente as informações"
	EndIf

	If lRet
		lRet := JA144VERPRE(cNumPreF,,.F.)
	EndIf

	If lRet .AND. Empty(xNewValR) .and. Empty(xNewValL)
		Do Case
		Case nMVJurTS2 == 1
			cCpoVal1 := "NUE_UTR"
			cCpoVal2 := "NUE_UTL"
		Case nMVJurTS2 == 2
			cCpoVal1 := "NUE_TEMPOR"
			cCpoVal2 := "NUE_TEMPOL"
		Case nMVJurTS2 == 3
			cCpoVal1 := "NUE_HORAR"
			cCpoVal2 := "NUE_HORAL"
		Otherwise
			cCpoVal1 := "NUE_UTR"
			cCpoVal2 := "NUE_UTL"
		EndCase

		lRet := .F.
		JurMsgErro(STR0085 + Eval(bTitulo, cCpoVal2) + STR0095 + Eval(bTitulo, cCpoVal1) + "!" ) //### "Informar " ### " ou "
	EndIf

	cTxtOri   := NUEDIV->NUE_DESC
	cTxtDes   := cTxtOri

	If lRet .AND. lDivTxt

		DEFINE MSDIALOG oDlg TITLE STR0076 FROM 000,000 TO 400,550 PIXEL // ###"Dividir TS com:"
		oTela		:= TJurPanel():New(0,0,0,0,oDlg,"",.F.,.F.,CONTROL_ALIGN_ALLCLIENT)
		cPnlDlg 	:= oTela:AddHorizontalPanel( 80 )
		cPnlBot	:= oTela:AddHorizontalPanel( 20 )

		oPnlTsOri	:= oTela:AddVerticalPanel( 50, cPnlDlg )
		oPnlTsDes	:= oTela:AddVerticalPanel( 50, cPnlDlg )

		oTitOrig	:= tSay():New( 03, 02, { || STR0039 },oTela:GetPanel(oPnlTsOri), , , , , , .T., CLR_BLACK, , 100, 10 )
		oTitOrig:Align := CONTROL_ALIGN_TOP

		oTSOrig 	:= tMultiget():New( 00, 00, {|u| if(Pcount()>0,cTxtOri:=u,cTxtOri) } /**/,;
			oTela:GetPanel(oPnlTsOri),;
			10, 10, , , , ,  , .T., , , , , .T., , , , , , .T. )

		oTSOrig:Align := CONTROL_ALIGN_ALLCLIENT

		oTitDest	:= tSay():New( 03, 02, { || STR0043 },oTela:GetPanel(oPnlTsDes), , , , , , .T., CLR_BLACK, , 100, 10 )
		oTitDest:Align := CONTROL_ALIGN_TOP

		oTSDest 	:= tMultiget():New( 00, 00, {|u| if(Pcount()>0,cTxtDes:=u,cTxtDes) } /**/,;
			oTela:GetPanel(oPnlTsDes),;
			10, 10, , , , ,  , .T., , , , , .T., , , , , , .T. )

		oTSDest:Align := CONTROL_ALIGN_ALLCLIENT


		@ 010,180 Button STR0062 Size 045,012 PIXEL OF oTela:GetPanel(cPnlBot)  Action (oDlg:End() ) //"Ok"
		@ 010,230 Button STR0075 Size 045,012 PIXEL OF oTela:GetPanel(cPnlBot)  Action (lRet :=.F., oDlg:End()) //"Cancelar"

		ACTIVATE MSDIALOG oDlg CENTERED

	EndIf

	If lRet
		//Le os dados do registro da NUE atual
		For nIdx := 1 To Len(aStrcNUE)
			cCampo := aStrcNUE[nIdx][1]
			If cCampo == "NUE_CPREFT"
				If IsJura202() .and. lTemCs
					aAdd(aDataNUE, cNumPreF )
				Else
					aAdd(aDataNUE, '' ) //Não vincular automaticamente o Time Sheet se não estiver em pré-fatura.
				EndIf

			Else
				aAdd(aDataNUE, NUEDIV->&(cCampo))
			Endif
		Next nIdx

		//Gera novos arrays para trabalho
		aNewData := aClone(aDataNUE)
		aOldData := aClone(aDataNUE)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³HORA REVISADA                                         ³
		//³Calcula o valor do residuo da divisao em UT Fracionada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNewValR := VAL ( JURA144C1(nMVJurTS2 , 1, cNewValR ) )

		xValNUER := nNewValR

		If !lMVJurTS3
			nNewValR := Round( nNewValR , 0 )
			xValNUER := Round( xValNUER , 0 )
		EndIf

		cNewValR := Str(nNewValR)

		nValNUER := NUEDIV->NUE_UTR - xValNUER
		xValNUER := Str(nValNUER)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³HORA LANCADA                                          ³
		//³Calcula o valor do residuo da divisao em UT Fracionada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNewValL := VAL ( JURA144C1(nMVJurTS2 , 1, cNewValL ) )

		xValNUEL := nNewValL

		If !lMVJurTS3
			nNewValL := Round( nNewValL , 0 )
			xValNUEL := Round( xValNUEL , 0 )
		EndIf

		cNewValL := Str(nNewValL)

		nValNUEL := NUEDIV->NUE_UTL - xValNUEL
		xValNUEL := Str(nValNUEL)

		If nValNUEL > 0 .Or. nValNUER > 0

			//Altera os arrays para gravacao -> aNewData (TS Resultado da Divisao) e aDataNUE (TS Atual Alterada)
			For nIdx := 1 To Len(aStrcNUE)
				cCampo := aStrcNUE[nIdx][1]
				nPosCp := aScan(aCpoAlt, AllTrim( cCampo ) )

				If nPosCp > 0
					Do Case
					Case cCampo == "NUE_FILIAL"
						aNewData[nIdx] := xFilial("NUE")

					Case cCampo == "NUE_CGRPCL"
						aNewData[nIdx] := cCodGrp

					Case cCampo == "NUE_CCLIEN"
						aNewData[nIdx] := cCodCli

					Case cCampo == "NUE_CLOJA"
						aNewData[nIdx] := cCodLoj

					Case cCampo == "NUE_CCASO"
						aNewData[nIdx] := cCodCas

					Case cCampo == "NUE_CPART1"
						aNewData[nIdx] := NUEDIV->NUE_CPART1
						cSiglaLan      := JurGetDados('RD0',1,xFilial('RD0')+NUEDIV->NUE_CPART1,'RD0_SIGLA')

					Case cCampo == "NUE_CPART2"
						If !Empty(cSiglaRev)
							aNewData[nIdx] := JurGetDados('RD0',9,xFilial('RD0')+cSiglaRev,'RD0_CODIGO')
						Else
							cSiglaRev	   := JurGetDados('RD0',1,xFilial('RD0')+NUEDIV->NUE_CPART2,'RD0_SIGLA')
							aNewData[nIdx] := NUEDIV->NUE_CPART21
						Endif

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
						aNewData[nIdx] := Val ( cNewValR )
						aDataNUE[nIdx] := Val ( xValNUER )

					Case cCampo == "NUE_TEMPOR"
						aNewData[nIdx] := Val ( JURA144C1(1 , 2, cNewValR ) )
						aDataNUE[nIdx] := Val ( JURA144C1(1 , 2, xValNUER ) )

					Case cCampo == "NUE_HORAR"
						aNewData[nIdx] := PADL( JURA144C1(1 , 3, cNewValR ), TamSX3('NUE_HORAR')[1], '0' )
						aDataNUE[nIdx] := PADL( JURA144C1(1 , 3, xValNUER ), TamSX3('NUE_HORAR')[1], '0' )

					Case cCampo == "NUE_UTL"
						aNewData[nIdx] := Val ( cNewValL )
						aDataNUE[nIdx] := Val ( xValNUEL )

					Case cCampo == "NUE_TEMPOL"
						aNewData[nIdx] := Val ( JURA144C1(1 , 2, cNewValL ) )
						aDataNUE[nIdx] := Val ( JURA144C1(1 , 2, xValNUEL ) )

					Case cCampo == "NUE_HORAL"
						aNewData[nIdx] := PADL( JURA144C1(1 , 3, cNewValL ), TamSX3('NUE_HORAL')[1], '0' )
						aDataNUE[nIdx] := PADL( JURA144C1(1 , 3, xValNUEL ), TamSX3('NUE_HORAL')[1], '0' )

					Case cCampo == "NUE_DESC"
						If lDivTxt
							aNewData[nIdx] := cTxtDes
							aDataNUE[nIdx] := cTxtOri
						Else
							aNewData[nIdx] := cTxtOri
							aDataNUE[nIdx] := cTxtOri
						EndIf

					Case cCampo == "NUE_CUSERA"
						aNewData[nIdx] := JurUsuario(__CUSERID)
						aDataNUE[nIdx] := JurUsuario(__CUSERID)

					Case cCampo == "NUE_ALTDT"
						aNewData[nIdx] := Date()
						aDataNUE[nIdx] := Date()

					EndCase

				EndIf

			Next nIdx

			//Faz os calculos dos novos valores da TS
			nPosValH := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_VALORH"})
			nPosQtdH := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_TEMPOR"})

			nPosCot1 := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_COTAC1"})
			nPosCot2 := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_COTAC2"})

			nPosValT := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_VALOR" })
			nPosVal1 := aScan(aStrcNUE,{|x| AllTrim(x[1]) == "NUE_VALOR1"})

			//Calculo da Nova Time Sheet
			nValH := IIf(nPosValH > 0, aNewData[nPosValH], 0)
			nQtdH := IIf(nPosQtdH > 0, aNewData[nPosQtdH], 0)

			nCot1 := IIf(nPosCot1 > 0, aNewData[nPosCot1], 0)
			nCot2 := IIf(nPosCot2 > 0, aNewData[nPosCot2], 0)

			If nPosValT > 0 .And. nPosVal1 > 0
				aNewData[nPosValT] := nValH * nQtdH
				aNewData[nPosVal1] := nValH * nQtdH * nCot1 * nCot2
			EndIf

			//Calculo do Residuo
			nValH := IIf(nPosValH > 0, aDataNUE[nPosValH], 0)
			nQtdH := IIf(nPosQtdH > 0, aDataNUE[nPosQtdH], 0)

			nCot1 := IIf(nPosCot1 > 0, aDataNUE[nPosCot1], 0)
			nCot2 := IIf(nPosCot2 > 0, aDataNUE[nPosCot2], 0)

			If nPosValT > 0 .And. nPosVal1 > 0
				aDataNUE[nPosValT] := nValH * nQtdH
				aDataNUE[nPosVal1] := nValH * nQtdH * nCot1 * nCot2
			EndIf

			//Inicia a transacao para alterar a TS Atual e gerar a TS Dividida
			BeginTran()

				//Cria o TS Dividido
				For nIdx := 1 To Len(aStrcNUE)
					cCampo := aStrcNUE[nIdx][1]
					oStruct:SetProperty( "*" , MODEL_FIELD_NOUPD, .F. )
					oStruct:SetProperty( "*" , MODEL_FIELD_WHEN, {|| .T.} )
				Next nIdx
				oModelFw:SetOperation( 3 )
				oModelFw:Activate()
				cNewCodTS	:= oModelFw:GetValue("NUEMASTER", "NUE_COD")

				cEmprOrig := Alltrim(JurGetDados('NUH',1,xFilial('NUH')+cCliOrig+cLojOrig,'NUH_CEMP'))  // By JPP - 28/10/2013 - Para empresas Ebilling iguais, copiar automaticamente os dados de ebilling.
				cEmprDest := Alltrim(JurGetDados('NUH',1,xFilial('NUH')+cCodCli+cCodLoj,'NUH_CEMP'))  // By JPP - 28/10/2013 - Para empresas Ebilling iguais, copiar automaticamente os dados de ebilling.

				If JA144Ebil(cCliOrig,cLojOrig,cCodCli,cCodLoj,,cCasOrig, cNewCodTS)
					aEbil	:= JA148AEBIL(cCodCli,cCodLoj,, .T.,, cNewCodTS)
					lRet	:= aEbil[1]
					cFase	:= aEbil[5]
					cTareTs:= aEbil[6]
					cTareEb:= aEbil[7]
				ElseIf (cEmprOrig == cEmprDest) // By JPP - 28/10/2013 - 11:00
					// By JPP - 28/10/2013 - 11:00 - Para empresas Ebilling iguais, copiar automaticamente os dados de ebilling.
					cFase	:= NUEDIV->NUE_CFASE
					cTareTs:= NUEDIV->NUE_CTAREF
					cTareEb:= NUEDIV->NUE_CTAREB
				Else
					cFase	:= ""
					cTareTs	:= ""
					cTareEb	:= ""
				EndIf

				If ! lRet // By JPP - 28/10/2013 - 15:00 - Inclusão de Tratamentos para cancelar a divisão, quando o usuário clicar em cancelar na tela da função JA148AEBIL().
					DisarmTransaction()
					While __lSX8 //Libera os registros usados na transação
						RollBackSX8()
					EndDo
					Break
				EndIf

				For nIdx := 1 To Len(aStrcNUE)
					cCampo := aStrcNUE[nIdx][1]

					If !(cCampo $ "NUE_COD | NUE_CFASE | NUE_CTAREF | NUE_CTAREB | NUE_VALORH" )

						If oModelFw:CanSetValue("NUEMASTER", cCampo )
							lRet := lRet .AND.JurSetValue( oModelFw, "NUEMASTER", cCampo , aNewData[nIdx] )
						Else
							lRet := lRet .AND.JurLoadValue( oModelFw, "NUEMASTER", cCampo , aNewData[nIdx] )
						EndIf
					EndIf

					If !lRet
						Exit
					EndIf

				Next nIdx

				If oModelFw:CanSetValue("NUEMASTER", cCampo )
					lRet := lRet .AND.JurSetValue( oModelFw, "NUEMASTER", "NUE_CFASE"  , cFase   )
					lRet := lRet .AND.JurSetValue( oModelFw, "NUEMASTER", "NUE_CTAREF" , cTareTs )
					lRet := lRet .AND.JurSetValue( oModelFw, "NUEMASTER", "NUE_CTAREB" , cTareEb )
				Else
					lRet := lRet .AND.JurLoadValue( oModelFw, "NUEMASTER", "NUE_CFASE"  , cFase   )
					lRet := lRet .AND.JurLoadValue( oModelFw, "NUEMASTER", "NUE_CTAREF" , cTareTs )
					lRet := lRet .AND.JurLoadValue( oModelFw, "NUEMASTER", "NUE_CTAREB" , cTareEb )
				EndIf

				If GetMV('MV_JPARTSD',, 2) == 1
					lRet := lRet .AND.JurSetValue( oModelFw, "NUEMASTER", "NUE_SIGLA1" , AllTrim(cSiglaLan)) // By JPP - 29/10/2013 - 14:08 - Remoção dos excessos de espaço da variável.
					lRet := lRet .AND.JurSetValue( oModelFw, "NUEMASTER", "NUE_SIGLA2" , AllTrim(cSiglaRev)) // By JPP - 29/10/2013 - 14:08 - Remoção dos excessos de espaço da variável.
				Else
					lRet := lRet .AND.JurLoadValue( oModelFw, "NUEMASTER", "NUE_SIGLA1" , AllTrim(cSiglaLan)) // By JPP - 29/10/2013 - 14:08 - Remoção dos excessos de espaço da variável.
					lRet := lRet .AND.JurLoadValue( oModelFw, "NUEMASTER", "NUE_SIGLA2" , AllTrim(cSiglaRev)) // By JPP - 29/10/2013 - 14:08 - Remoção dos excessos de espaço da variável.
				EndIf

				//Se o novo Ts tem caso na pré-fatura, grava a tabela de vinculo
				If lRet .AND. IsJura202() .and. lTemCs
					NW0->(dbSetOrder(1)) //NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
					If NW0->( dbSeek( xFilial('NW0') + cCodTS + "1"+ cNumPreF ) )
						For nIdx := 1 To Len(aStrcNW0)
							cCampo := aStrcNW0[nIdx][1]
							If cCampo == "NW0_CTS"
								aAdd(aDataNW0, cNewCodTS)
							Else
								aAdd(aDataNW0, NW0->&(cCampo))
							Endif
						Next nIdx
					EndIf

					If !Empty(aDataNW0) .And. !NW0->(dbSeek(xFilial('NW0')+cNewCodTS+"1"+cNumPreF))
						RecLock("NW0",.T.)
						For nIdx := 1 To Len(aStrcNW0)
							cCampo := aStrcNW0[nIdx][1]
							NW0->&(cCampo) := aDataNW0[nIdx]
						Next nIdx
						NW0->(MsUnlock())

						//Grava na fila de sincronização
						If lJ170GRAVA
							J170GRAVA("NUE", xFilial("NUE") + cCodTS, "4")
						EndIf
					EndIf

				EndIf

				lRet := oModelFw:VldData()

				If lRet
					//Ajusta o TS Original

					RecLock("NUEDIV",.F.)
					//Faz 2 vezes se for op em pré, pois se der erro na tela, mantem o TS ajustado.
					For nIdx := 1 To Len(aStrcNUE)
						cCampo := aStrcNUE[nIdx][1]
						nPosCp := aScan(aCpoAlt, AllTrim( cCampo ) )

						If nPosCp > 0
							NUEDIV->&(cCampo) := aDataNUE[nIdx]
						EndIf

					Next nIdx

					//fila de sincronização.
					If lJ170GRAVA
						J170GRAVA("NUE", xFilial('NUE') + NUEDIV->NUE_COD, "4")
					EndIf

					NUEDIV->(MsUnlock())
					NUEDIV->(DbCommit())

				EndIf

				If lRet
					oModelFw:CommitData()
					ConfirmSX8()
				Else
					DisarmTransaction()
					While __lSX8 //Libera os registros usados na transação
						RollBackSX8()
					EndDo
					JurShowErro(oModelFw:GetModel():GetErrormessage())
					lRet := .F.
				EndIf
				oModelFw:DeActivate()
				FreeObj( oModelFw )
				If IsJura202()
					oModelOld:= nil
				EndIf
			EndTran()
			oModelOld := nil
			NUEDIV->(DbSetOrder(1))

			//Processos TimeSheet Dividido:
			If NUE->(DbSeek( xFilial("NUE") + cNewCodTS ) )

				JA144VALTS( cNewCodTS, .T., .F. ) //revaloriza no timesheet dividido

				If !Empty(cNumPreF)
					aConvLanc := JA201FConv(cMoedaPf, NUE->NUE_CMOEDA, NUE->NUE_VALOR, "2", dDtEmitPf, "", cNumPreF )
					nVTemp := aConvLanc[1]
					nCot1  := aConvLanc[2] // Moeda da condição (TS)
					nCot2  := aConvLanc[3] // Moeda da pré

					RecLock("NUE",.F.)
					NUE->NUE_VALOR1 := nVTEMP
					NUE->NUE_COTAC1 := nCot1
					NUE->NUE_COTAC2 := nCot2
					NUE->(MsUnlock())
				EndIf

				//Time Sheet atual
				If !Empty(cNumPreF)
					aPreFat := JA202VERPRE(cCliOrig, cLojOrig, cCasOrig, dDataTS, 'TS')
					For nIdx :=1 To Len(aPreFat)
						If aPreFat[nIdx][2] == '2' .and. (aPreFat[nIdx][1] == cNumPreF) //Só altera a pré-fatura que o lançamento esta vinculado
							If NX0->(dbSeek(xFilial('NX0') + aPreFat[nIdx][1]))
								RecLock('NX0',.F.)
								NX0->NX0_SITUAC := '3'
								NX0->NX0_USRALT := JurUsuario(__CUSERID)
								NX0->NX0_DTALT	:= date()
								NX0->(MsUnlock())
								NX0->(DbCommit())
								NX0->(DbSkip())
							EndIf
						EndIf
					Next nIdx

					If !IsJura202() .and. !Empty(cMsglog := JurLogLanc(aPreFat, cNumPreF, 4, .T.))
						cMsg += I18N(STR0048 , {cCodTS}) +CRLF //"- Time Sheet atual: #1"
						cMsg += cMsglog + CRLF+Replicate('-',65) + CRLF
					EndIf
				EndIf

				//Time Sheet Novo
				If Empty(NUE->NUE_CPREFT)
					aPreFat := JA202VERPRE(NUE->NUE_CCLIEN, NUE->NUE_CLOJA, NUE->NUE_CCASO, NUE->NUE_DATATS, 'TS')
					For nIdx :=1 To Len(aPreFat)
						If aPreFat[nIdx][2] == '2'
							If NX0->(dbSeek(xFilial('NX0') + aPreFat[nIdx][1]))
								RecLock('NX0',.F.)
								NX0->NX0_SITUAC := '3'
								NX0->NX0_USRALT := JurUsuario(__CUSERID)
								NX0->NX0_DTALT  := date()
								NX0->(MsUnlock())
								NX0->(DbCommit())
								NX0->(DbSkip())
							EndIf
						EndIf
					Next nIdx
				Else // O timesheet dividido já vinculado à pré-fatura, então altera somente a pré em que ele esta vinculado
					If NX0->(dbSeek(xFilial('NX0') + NUE->NUE_CPREFT ))
						If NX0->NX0_SITUAC == '2'
							RecLock('NX0',.F.)
							NX0->NX0_SITUAC := '3'
							NX0->NX0_USRALT := JurUsuario(__CUSERID)
							NX0->NX0_DTALT  := date()
							NX0->(MsUnlock())
							NX0->(DbCommit())
							NX0->(DbSkip())
						EndIf
					EndIf
					aPreFat := { {NUE->NUE_CPREFT, NX0->NX0_SITUAC, .T.} }
				EndIf

				If !Empty(cMsglog := JurLogLanc(aPreFat, NUE->NUE_CPREFT, 3, .T.)) .Or. lCalMsg
					cMsg += I18N(STR0082, {cNewCodTS}) + CRLF   //"- Novo Time Sheet: #1"
					cMsg += cMsglog
					JurErrLog(cMsg, STR0074)
				EndIf

			EndIf
		Else
			JurErrLog(STR0111, STR0074) // "Não é possível dividir o valor total para o novo Time Sheet.", STR0074)
			lRet := .F.
		EndIf
		// Se estiver em período de outra pré, vincular na pré
	EndIf


	If !lRet
		cNewCodTS := ".F."
	EndIf

End Sequence

NX0->( RestArea(aAreaNX0) )
NUE->( RestArea(aAreaNUE) )

Return cNewCodTS


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144VLTRA()
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso na tela de divisao de TS

@Param    cTipo   Tipo da Ação: 1 = Grupo / 2 = Cliente/Loja / 3 = Caso / 4 = Participante / 5 = Valor

@author Daniel Magalhaes
@since 28/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA144VLTRA(cTipo, oGetGrup, oGetClie, oGetLoja, oGetCaso, oGetPart, oGetValR, oGetValL)
Local lRet      := .T.
Local cCaso     := GETMV('MV_JCASO1')
Local nMVJurTS2 := GetMV("MV_JURTS2 ",,1)
Local cCodGrp   := oGetGrup:Valor
Local cCodCli   := oGetClie:Valor
Local cCodLoj   := oGetLoja:Valor
Local cCodCas   := oGetCaso:Valor
Local cSiglaPar := oGetPart:Valor
Local xNewValR  := oGetValR:Valor
Local xNewValL  := oGetValL:Valor
Local xNUEUTR
Local aValores

Do Case
	//Validacao do campo Grupo
	Case cTipo == '1'
		If !Empty(cCodGrp)
			If lRet := ExistCPO( 'ACY', cCodGrp )
				oGetClie:Limpar() // := Criavar( 'NX0_CCLIEN' )
				oGetLoja:Limpar() // := Criavar( 'NX0_CLOJA' )
				oGetCaso:Limpar() // := Criavar( 'NX2_CCASO' )
			EndIf
		EndIf

	//Validacao do campo Cliente e Loja
	Case cTipo == '2'
		If !Empty(cCodCli) .And. !Empty(cCodLoj)
			If lRet := ExistCPO( 'SA1', cCodCli + cCodLoj)
				oGetGrup:Valor := JurGetDados('SA1',1,xFilial('SA1')+cCodCli+cCodLoj,'A1_GRPVEN')
			EndIf
		EndIf

	//Validacao do campo Caso
	Case cTipo == '3'
		If !Empty(cCodCas)
			If cCaso == '1' .And. !Empty(cCodCli) .And. !Empty(cCodLoj)
				lRet := ExistCPO( 'NVE', cCodCli + cCodLoj + cCodCas)
			ElseIf cCaso == '2'
				lRet := ExistCPO( 'NVE', cCodCas,3)
				If lRet
					aValores := JurGetDados('NVE',3,xFilial('NVE')+cCodCas,{'NVE_CGRPCL', 'NVE_CCLIEN', 'NVE_LCLIEN'})
					oGetGrup:Valor := aValores[1]
					oGetClie:Valor := aValores[2]
					oGetLoja:Valor := aValores[3]
				EndIf
			Else
				lRet := .F.
				oGetCaso:Limpar()
				JurMsgErro(STR0078) // "Preencher corretamente as informações"
			EndIf
		EndIf

	//Validacao do campo Participante
	Case cTipo == '4'
		If !Empty(cSiglaPar)
			lRet := ExistCPO( 'RD0', cSiglaPar, 9) .AND. JurGetDados('RD0',9,xFilial('RD0')+cSiglaPar,'RD0_TPJUR') == "1"

			If lRet
				dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+cSiglaPar,'RD0_DTADEM')
				If Empty(dDtDemis)
					lRet := .T.
				Else
					dDtLanc := NUE->NUE_DATATS

					If dDtDemis >= dDtLanc
						lRet := .T.
					Else
						lRet := .F.
						JurMsgErro(STR0110) //A data do lançamento é posterior a data de demissão do participante.
					EndIf
				EndIf
			EndIf
		EndIf

	//Validacao do campo 'Novo Valor'
	Case cTipo == '5'
		If nMVJurTS2 == 2
			lRet 		:= (xNewValL <= NUE->NUE_TEMPOL)
			xNewValL	:= str(xNewValL)
		ElseIf nMVJurTS2 == 3
			lRet 		:= (xNewValL <= NUE->NUE_HORAL)
		Else
			lRet 		:= (xNewValL <= NUE->NUE_UTL)
			xNewValL	:= str(xNewValL)
		EndIf

		If lRet
			//Calcula o valor Lancado da nova TS em UT Fracionada
			xNUEUTR := VAL ( JURA144C1(nMVJurTS2 , 1, xNewValL ) )
			xNUEUTR := (NUEDIV->NUE_UTR * xNUEUTR) / NUEDIV->NUE_UTL

			xNUEUTR := JURA144C1(1, nMVJurTS2, Str(xNUEUTR) )

			If oGetValL:Valor <> oGetValR:Valor
				If nMVJurTS2 == 3
					oGetValR:Valor := xNUEUTR
				Else
					oGetValR:Valor := Val(xNUEUTR)
				EndIf
			EndIf
		Else
			oGetValL:Limpar()
			JurMsgErro(STR0080) // "Informe um valor menor que o da TS Atual"
		EndIf

	//Validacao do campo Valor Revisado
	Case cTipo == '6'
		If nMVJurTS2 == 2
			lRet := (xNewValR <= NUE->NUE_TEMPOR)
		ElseIf nMVJurTS2 == 3
			lRet := (xNewValR <= NUE->NUE_HORAR)
		Else
			lRet := (xNewValR <= NUE->NUE_UTR)
		EndIf

		If !lRet
			oGetValR:Limpar()
			JurMsgErro(STR0080) // "Informe um valor menor que o da TS Atual"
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
Function JA144VTAEB(cDoc,cFaseTaf,cCliente,cLoja,cFaseLt)
Local lRet  := .T.
Local cFase := ""

If empty(cFaseLt)
	cFase := FwFldGet('NUE_CFASE')
Else
	cFase := cFaseLt
EndIf


lRet := cDoc == JAEMPEBILL(cCliente,cLoja)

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
	End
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
Function JA144LDS(cOption)
Local cRet := "@#@#"


If cOption == "1" //Fase Ebilling
	If IsInCallStack('JURA144') .or. IsInCallStack('JA145DLG')
   		cRet := "@#NRY->NRY_CDOC == '"+JAEMPEBILL(cCliOr,cLojaOr)+"'@#"
	EndIf

Elseif cOption == "2" //Tarefa Ebilling
	If IsInCallStack('JURA144') .or. IsInCallStack('JA145DLG')
   		cRet := JA144VTAEB(NRZ->NRZ_CDOC,NRZ->NRZ_CFASE,cCliOr,cLojaOr,cFase)
	EndIf

Elseif cOption == "3" //Atividade Ebilling
	If IsInCallStack('JURA144') .or. IsInCallStack('JA145DLG')
   		cRet := "@#NS0->NS0_CDOC == '"+JAEMPEBILL(cCliOr,cLojaOr)+"'@#"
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

cQuery := " select" + CRLF
cQuery += "    count(*) as QTDE" + CRLF
cQuery += " from" + CRLF
cQuery += "    " + RetSqlName("NUE") + " NUE (nolock)" + CRLF
cQuery += " where" + CRLF
cQuery += "    NUE.NUE_FILIAL = '" + xFilial("NUE") + "'" + CRLF
cQuery += "    and NUE.NUE_COD <> '" + cCodTS + "'" + CRLF
cQuery += "    and NUE.NUE_CLTAB = '" + cCodTB + "'" + CRLF
cQuery += "    and NUE.D_E_L_E_T_ = ' '" + CRLF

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
Verificação para Clientes Ebilling

@param 	cCliOrig  Cliente de Origem
@param 	cLojOrig  Loja de Origem
@param 	cCliDest  Cliente de Destino
@param 	cLojDest  Loja de Destino
@param 	nRotina  	Rotina que usará a function
									1 - Operação de Pré
									2 - Remanejamento de Caso
									3 - Transferencia de TS

@author Jorge Luis Branco Martins Junior
@since 01/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144Ebil(cCliOrig,cLojOrig,cCliDest,cLojDest,cTSCod, cCaso, cNewCodTS)
Local lRet 		:= .F.
Local cDocO 	:= ''
Local cDocD 	:= ''
Local cEmpO 	:= Alltrim(JurGetDados('NUH',1,xFilial('NUH')+cCliOrig+cLojOrig,'NUH_CEMP'))
Local cEmpD 	:= Alltrim(JurGetDados('NUH',1,xFilial('NUH')+cCliDest+cLojDest,'NUH_CEMP'))

ParamType 4 Var cTSCod  	As Character  Optional Default ''
ParamType 5 Var cCaso  		As Character  Optional Default ''
ParamType 6 Var cNewCodTS As Character  Optional Default ''

If cEmpO <> ''
	cDocO := Alltrim( JurGetDados("NRX",1,xFilial("NRX")+cEmpO,"NRX_CDOC"))
EndIf
If cEmpD <> ''
	cDocD := Alltrim( JurGetDados("NRX",1,xFilial("NRX")+cEmpD,"NRX_CDOC"))
EndIf

If cCliOrig <> cCliDest .Or. cLojOrig <> cLojDest

	NRY->(DbSetOrder(1))
	NRY->(DbSeek(xFilial("NRY")+cDocD))

	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+cCliDest+cLojDest))

	If (cDocO <> cDocD .AND. cDocO <> '' .AND. cDocD <> '') .Or. (cDocO == '' .AND. cDocD <> '')
		lRet := .T.
	EndIf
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
					MsUnLock()
					//Grava na fila de sincronização
					If lJ170GRAVA
						J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
					EndIf
				EndIf
				NUE->( dbSkip() )
			End
		EndIf

Return lRet
//-------------------------------------------------------------------
/*{Protheus.doc}  J144VlDTS()
Função para o Validar a Data do Time Sheet na pré-fatura.

@author Luciano Pereira dos Santos
@since 02/03/12
@version 1.0
*/
//-------------------------------------------------------------------

Function J144VlDTS()
Local lRet      := .T.
Local oModel    := If( oModelOld = nil, FWModelActive(), oModelOld)
Local cAnoMes   := " "
Local dDataTs   := CToD( '  /  /  ' )
Local dDtIniTs  := CToD( '  /  /  ' )
Local dDtFimTs  := CToD( '  /  /  ' )
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())
Local cIdNUE    := ""

If oModel:GetId() $ "JURA144|JURA144DIV"
	cIdNUE := "NUEMASTER"
ElseIf oModel:GetId() == "JURA202"
	cIdNUE := "NUEDETAIL"
EndIf

If !Empty(cIdNUE)

	dDataTs  := oModel:GetValue(cIdNUE, "NUE_DATATS")
	cAnoMes  := JSToFormat(DToS(dDataTs), 'YYYYMM')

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
	EndIf

EndIf

RestArea(aAreaNX0)
RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc}  J144AtvNC()
Função para retornar se a atividade é cobrável ou não no contrato por
hora vinculado ao caso.

@author Jacques Alves Xavier
@since 08/03/12
@version 1.0
*/
//-------------------------------------------------------------------

Function J144AtvNC(cCliente, cLoja, cCaso, cAtiv)
Local cSQL      := ""
Local aAtv      := {}
Local cAtivNaoC := ""

		cSQl := " SELECT NTJ.NTJ_CTPATV  NTJ_CTPATV" + CRLF
	  cSQL += "   FROM " + RetSqlName("NUT") +" NUT, " + CRLF
	  cSQL += "        " + RetSqlName("NT0") +" NT0, " + CRLF
	  cSQL += "        " + RetSqlName("NRA") +" NRA, " + CRLF
	  cSQL += "        " + RetSqlName("NTJ") +" NTJ " + CRLF
	  cSQL += "  WHERE NUT.NUT_FILIAL = '"+xFilial("NUT")+"'" + CRLF
	  cSQL += "    AND NT0.NT0_FILIAL = '"+xFilial("NT0")+"'" + CRLF
	  cSQL += "    AND NRA.NRA_FILIAL = '"+xFilial("NRA")+"'" + CRLF
	  cSQL += "    AND NTJ.NTJ_FILIAL = '"+xFilial("NTJ")+"'" + CRLF
	  cSQL += "    AND NUT.NUT_CCONTR = NT0.NT0_COD " + CRLF
	  cSQL += "    AND NT0.NT0_CTPHON = NRA.NRA_COD " + CRLF
	  cSQL += "    AND NUT.NUT_CCONTR = NTJ.NTJ_CCONTR " + CRLF
	  cSQL += "    AND NUT.NUT_CCLIEN = '" + cCliente +"' " + CRLF
	  cSQL += "    AND NUT.NUT_CLOJA  = '" + cLoja +"' " + CRLF
	  cSQL += "    AND NUT.NUT_CCASO  = '" + cCaso +"' " + CRLF
	  cSQL += "    AND NRA.NRA_COBRAH = '1' " + CRLF
	  cSQL += "    AND NTJ.NTJ_CTPATV = '" + cAtiv +"' " + CRLF
	  cSQL += "    AND NUT.D_E_L_E_T_ = ' ' " + CRLF
	  cSQL += "    AND NT0.D_E_L_E_T_ = ' ' " + CRLF
	  cSQL += "    AND NRA.D_E_L_E_T_ = ' ' " + CRLF
	  cSQL += "    AND NTJ.D_E_L_E_T_ = ' ' "

	  aAtv := JurSQL(cSQL, {"NTJ_CTPATV"})

	  If Empty(aAtv)
	    cAtivNaoC := "1"
	  Else
	    cAtivNaoC := "2"
	  EndIf

Return cAtivNaoC


//-------------------------------------------------------------------
/*{Protheus.doc}  J202TemCs()
Rotina para verificar se o cliente loja caso ao qual o time sheet será
transferido esta contido na pré-fatura.

@author Luciano Pereira dos Santos
@since 20/03/12
@version 1.0
*/
//-------------------------------------------------------------------
Function J144TemCs(cCodPre,cCliente,cLoja,cCaso)
Local lRet       := .F.
Local aArea      := GetArea()
Local cAliasQry  := GetNextAlias()
Local cQuery     := ""
Local nQtde      := 0

cQuery := " SELECT COUNT(NX1.R_E_C_N_O_) QTDE" + CRLF
cQuery += " FROM " + RetSqlName("NX1") + " NX1 (nolock)" + CRLF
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
/*{Protheus.doc}  J144VlTAB()
Rotina para verificar se o lançamento tabelado esta vinculado em alguma
outra pré-fatura, caso esteja solicita a ação do usuario quanto a
transferencia do lançaamento para a pré-fatura do TimeSheet.
Obs: Usar somente com as validações da rotina JA144VERPRE

@params	cLancTab código do lançamento a ser verificado
@params	cPreTs 	 código da pré-fatura do time sheet

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
*/
//-------------------------------------------------------------------

Static Function J144VlTAB(cLancTab, cPrefat)
Local cRet 		:= ""
Local aArea	    := GetArea()
Local aAreaNX0	:= NX0->(GetArea())
Local cPreTab   := JurGetDados("NV4",1,xFilial("NV4")+cLancTab,"NV4_CPREFT")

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
						NX0->NX0_USRALT := JurUsuario(__CUSERID)
						NX0->NX0_USRCAN := JurUsuario(__CUSERID)
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())
						NX0->(DbCommit())
					Else
						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := JurUsuario(__CUSERID)
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())
						NX0->(DbCommit())
					EndIf
				EndIf

				End Transaction

			Else
				cRet := (STR0101) //"Operação cancelada pelo usuário!"
			EndIf
		Else // se é a mesma pré-fatura altera o status direto
			RecLock("NX0",.F.)
			NX0->NX0_SITUAC := '3'
			NX0->NX0_USRALT := JurUsuario(__CUSERID)
			NX0->NX0_DTALT	:= date()
			NX0->(MsUnlock())
			NX0->(DbCommit())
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
/*{Protheus.doc}  J144MVTAB()
Rotina para mover o lançamento tabelado para a pré-fatura do Time Sheet
Obs: Usar somente com as validações da rotina J144VlTAB e
JA144VERPRE

@params	cLancTab código do lançamento a ser movido
@params	cPreTs 	 código da pré-fatura do time sheet
@params	cPreTab  código do pré-fatura do Tabelado

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
*/
//-------------------------------------------------------------------
Static Function J144MVTAB(cLancTab, cPreTab, cPreTs )
Local cRet 		:= ""
Local lRet		:= .T.
Local aArea	    := GetArea()
Local aAreaNW4  := NW4->(GetArea())
Local aAreaNV4  := NV4->(GetArea())

//Remove o vinculo da Pré-fatura antiga
If !Empty(cPreTab)
	NW4->(dbSetOrder(4)) //NW4_FILIAL+NW4_CLTAB+NW4_SITUAC+NW4_PRECNF
	If (NW4->( dbSeek( xFilial( 'NW4' ) + cLancTab + "1" + cPreTab ) ))
		RecLock("NW4",.F.)
		NW4->NW4_CANC		:= "1"
		NW4->NW4_CODUSR		:= __cUserID
		NW4->(MsUnlock())
		NW4->(DbCommit())
		//Grava na fila de sincronização
		If lJ170GRAVA
			J170GRAVA("NV4", xFilial("NV4") + cLancTab, "4")
		EndIf
	Else
		lRet  := .F.
	EndIf
EndIf

//Cria o novo vinculo com a Pré-fatura do Time Sheet
If !Empty(cPreTs) .and. lRet
	NW4->(dbSetOrder(4)) //NW4_FILIAL+NW4_CLTAB+NW4_SITUAC+NW4_PRECNF
	If !(NW4->( dbSeek( xFilial( 'NW4' ) + cLancTab + "1" + cPreTs ) ))  .and. lRet
		RecLock("NW4",.T.)
		NW4->NW4_FILIAL    	:= xFilial("NW4")
		NW4->NW4_CLTAB		:= cLancTab
		NW4->NW4_SITUAC		:= "1"
		NW4->NW4_PRECNF		:= cPreTs
		NW4->NW4_CANC		:= "2"
		NW4->NW4_CODUSR		:= __cUserID
		NW4->(MsUnlock())
		NW4->(DbCommit())
	Else
		lRet  := .F.
	EndIF

	//Inclui o Tabelado na Pré-fatura do TimeSheet
	NV4->(dbSetOrder(1)) //NV4_FILIAL+NV4_COD
	If (NV4->(dbSeek(xFilial('NV4') + cLancTab))) .and. lRet
		RecLock("NV4", .F.)
		NV4->NV4_CPREFT := cPreTs
		NV4->(msUnlock())
		NV4->(DbCommit())
		//Grava na fila de sincronização
		If lJ170GRAVA
			J170GRAVA("NV4", xFilial("NV4") + cLancTab, "4")
		EndIf
	Else
		lRet  := .F.
	EndIf
EndIf

If !lRet
	cRet  := (STR0100 + cPreTs+"!")
EndIf

RestArea(aArea)
RestArea(aAreaNV4)
RestArea(aAreaNW4)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc}  J144UltLT()
Rotina para verificar se o lançamento tabelado removido da pré-fatura
é o único lançamento

@params	cLancTab 	código do lançamento a ser movido
@params	cPreTab  	código do pré-fatura do Tabelado

@Return lRet 		.T. se for o unico lançamento

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
*/
//-------------------------------------------------------------------

Static Function J144UltLT(cLancTab, cPreTab)
Local lRet 		:= .F.
Local aArea	    := GetArea()
Local aTemTL	:= {}
Local cQuery	:= ""

cQuery := " SELECT NX0.R_E_C_N_O_ RECNO  " + CRLF
cQuery += " FROM  " + RetSqlName("NX0") + " NX0, " + CRLF
cQuery += "       " + RetSqlName("NX1") + " NX1, " + CRLF
cQuery += "       " + RetSqlName("NV4") + " NV4  " + CRLF
cQuery += " WHERE NX0.NX0_FILIAL = '" + xFilial("NX0") + "'" + CRLF
cQuery += " 	AND NX1.NX1_FILIAL = '" + xFilial("NX1") + "'" + CRLF
cQuery += " 	AND NV4.NV4_FILIAL = '" + xFilial("NV4") + "'" + CRLF
cQuery += " 	AND NX0.NX0_COD    = '"+cPreTab+"' " + CRLF
cQuery += " 	AND NX0.NX0_SITUAC IN ('2','3') "+CRLF
cQuery += " 	AND NX0.NX0_TS     = '2' " + CRLF
cQuery += " 	AND NX0.NX0_DESP   = '2' " + CRLF
cQuery += " 	AND NX0.NX0_FIXO   = '2' " + CRLF
cQuery += " 	AND NX0.NX0_FATADC = '2' " + CRLF
cQuery += " 	AND NX0.NX0_LANTAB = '1' " + CRLF
cQuery += " 	AND NX1.NX1_CPREFT = NX0.NX0_COD " + CRLF
cQuery += " 	AND NV4.NV4_CCLIEN = NX1.NX1_CCLIEN " + CRLF
cQuery += " 	AND NV4.NV4_CLOJA  = NX1.NX1_CLOJA  " + CRLF
cQuery += " 	AND NV4.NV4_CCASO  = NX1.NX1_CCASO  " + CRLF
cQuery += " 	AND NV4.NV4_CPREFT = NX1.NX1_CPREFT " + CRLF
cQuery += " 	AND NV4.NV4_COD   <> '"+cLancTab+"' " + CRLF
cQuery += " 	AND NX0.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " 	AND NX1.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " 	AND NV4.D_E_L_E_T_ = ' ' " + CRLF

aTemTL := JurSQL(cQuery,{'RECNO'})

If Empty(aTemTL)
	lRet = .T.
EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc}  J144UltLT()
Rotina para verificar se há pré-fatura válida (em análise ou alterada)
para o caso, na data informada

@params	cCodTS	 	código do Time-Sheet
@params	cPreTab  	código do pré-fatura do Tabelado

@Return cPreFt 		Código da Pré-Fatura que

@author Luciano Pereira dos Santos
@since 16/04/12
@version 1.0
*/
//-------------------------------------------------------------------
Static Function Ja144Pf(cCodTS, cClien, cLoja, cCaso, dData)
Local cPreFt	:= ""
Local aArea		:= GetArea()
Local aAreaNUE	:= NUE->(GetArea())
Local cQueryPF	:= ""
Local cResQRY	:= GetNextAlias()

	If !Empty(cCodTS)
		NUE->( DbSetOrder(1) )
		If NUE->( DbSeek(xFilial("NUE") + cCodTS) )
			cClien		:= NUE->NUE_CCLIEN
			cLoja		:= NUE->NUE_CLOJA
			cCaso		:= NUE->NUE_CCASO
			dData		:= NUE->NUE_DATATS
		EndIf
	EndIF

	cQueryPF := "	SELECT	NX0.NX0_COD, NX0.NX0_SITUAC, NX0.NX0_DINITS, NX0.NX0_DFIMTS  "  + CRLF
	cQueryPF += "	FROM	" + RetSqlName("NX0") +" NX0, "  + CRLF
	cQueryPF += "			" + RetSqlName("NX1") +" NX1 "  + CRLF
	cQueryPF += "	WHERE	NX0.NX0_FILIAL = '"+xFilial("NX0")+"'" + CRLF
	cQueryPF += "	AND		NX1.NX1_FILIAL = '"+xFilial("NX1")+"'" + CRLF
	cQueryPF += "	AND		NX1.NX1_CPREFT = NX0.NX0_COD "  + CRLF
	cQueryPF += "	AND		NX1.NX1_CCLIEN = '"+cClien+"'" + CRLF
	cQueryPF += "	AND		NX1.NX1_CLOJA = '"+cLoja+"'" + CRLF
	cQueryPF += "	AND		NX1.NX1_CCASO = '"+cCaso+"'" + CRLF
	cQueryPF += "	AND		'" + dToS(dData) + "' BETWEEN NX0.NX0_DINITS AND NX0.NX0_DFIMTS "  + CRLF
	cQueryPF += "	AND		NX0.NX0_SITUAC IN ( '2' , '3' ) "  + CRLF
	cQueryPF += "	AND		NX0.D_E_L_E_T_ = ' ' "  + CRLF
	cQueryPF += "	AND		NX1.D_E_L_E_T_ = ' ' "  + CRLF

	cQueryPF := ChangeQuery(cQueryPF)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryPF),cResQRY,.T.,.T.)

	If !(cResQRY)->(EOF())  .AND. !Empty((cResQRY)->NX0_COD )
		cPreFt := (cResQRY)->NX0_COD

		(cResQRY)->( dbCloseArea() )
	EndIf


RestArea(aAreaNUE)
RestArea(aArea)


Return cPreFt


//-------------------------------------------------------------------
/*{Protheus.doc}  JCall145()
Função chamar a rotina JURA145 sem carregar as configurações de botão do XNU.

@author Luciano Pereira dos Santos
@since 21/02/2013
@version 1.0
*/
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
/*{Protheus.doc}  J144PrtDem()
Função para permitir, ou não, o lançamento de time sheet para
participante com data de demissão preechida menor do que a data
do lançamento

@author Rafael Rezende Costa
@since 27/07/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function J144PrtDem(cOrigem)
Local lRet			:= .T.
Local aArea		:= GetArea()
Local oModel   := FWModelActive()
Local cNomePar
Local DtaDemissao		// Data de demissão do Participante
Local dTmpDtTS				//Data do time Sheet

Default cOrigem := ''

	DtaDemissao:= Posicione('RD0',9,xFilial('RD0')+M->NUE_SIGLA1,'RD0_DTADEM')

	If Empty(DtaDemissao)
		lRet			:= .T.
	Else
		dTmpDtTS := oModel:GetValue("NUEMASTER", "NUE_DATATS")

		If !Empty(dTmpDtTS).And.(DtaDemissao >= dTmpDtTS)
			lRet			:= .T.
		Else
			If Empty(dTmpDtTS)
				lRet			:= .F.
				JurMsgErro(STR0104)   //"Favor preenhcer a data do Time Sheet"
			Else
				cNomePar := ALLTRIM( Posicione('RD0',9,xFilial('RD0')+M->NUE_SIGLA1,'RD0_NOME') )
				lRet			:= .F.
				//JurMsgErro( "Lançamento de TS Inválida !" + "O participante "+ cNomePar+ " esta com a data de demissão preenchida anterior ( "+ DtaDemissao +" ) a data deste lançamento de Time Sheet. " )
				//JurMsgErro( STR0105 + STR0106 + cNomePar+ STR0107 + STR(DtaDemissao) + STR0108 )
				JurMsgErro( STR0105 + STR0106 + cNomePar+ STR0107  + STR0108 )
			EndIf
		EndIf
	EndIf

RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc}  JLimpa()
Função utilizada nos gatilhos para limpar os campos de valor e moeda

@author Jacques Alves Xavier
@since 19/08/2013
@version 1.0
*/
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
/*{Protheus.doc}  JCalcTempo()
Função utilizada no campo de valor do TS para calcular os tempos do TS

@author Jacques Alves Xavier
@since 20/08/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function JCalcTempo()
Local lRet       := .T.
Local oModel     := FwModelActive()
Local cIDNue     := IIf( IsJura202() .And. !IsInCallStack("JA145ALT2") .And. !IsInCallStack("J202DivTs") , "NUEDETAIL", "NUEMASTER" )
Local cIDNueZera := ""
Local nNUEVALOR  := oModel:GetValue(cIDNue, "NUE_VALOR")
Local nNUEVALORH := oModel:GetValue(cIDNue, "NUE_VALORH")
Local nUtTsNova  := 0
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
			nHoraFrac   :=  0
		Else
		 	nHoraFrac   := (nNUEVALOR / nNUEVALORH)
		EndIf

		nUTTSNova := VAL( JURA144C1(2 , 1, str(nHoraFrac)) )
		cHora     :=      JURA144C1(2 , 3, str(nHoraFrac))

		nInteiro  := Int( nUTTSNova )
		nDecimal  := nUTTSNova - Int( nUTTSNova )

		If nDecimal <> 0 .AND. !lPodeFrac
			nUTTSNova	:= VAL( JURA144C1(1 , 1, str(round(nUTTSNova,0)) ) )
			nHoraFrac	:= VAL( JURA144C1(1 , 2, str(round(nUTTSNova,0)) ) )
			cHora		:=      JURA144C1(1 , 3, str(round(nUTTSNova,0)) )
		EndIf

		lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_HORAR" , cHora                                                                  )
		lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_UTR"   , round( nUTTSNova             , JURX3INFO("NUE_UTR"	, "X3_DECIMAL") ) )
		lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_TEMPOR", round( nHoraFrac             , JURX3INFO("NUE_TEMPOR", "X3_DECIMAL") ) )
		lRet := lRet .AND. JurLoadValue( oModel, cIDNue, "NUE_VALOR" , round( nHoraFrac * nNUEVALORH, JURX3INFO("NUE_VALOR"	, "X3_DECIMAL") ) )

	EndIf

	IF lZera
		oModel		:= If( oModelOld = nil, FWModelActive(), oModelOld)

		cIDNueZera  := If( oModelOld == Nil, cIDNue, "NUEDETAIL" )

		cCliente 	:= oModel:GetValue( cIDNueZera, "NUE_CCLIEN") // cliente da validação NX0_ALTPER $ '2,3'
		cLoja    	:= oModel:GetValue( cIDNueZera, "NUE_CLOJA" ) // loja da validaçao NX0_ALTPER $ '2,3'
		cCaso    	:= oModel:GetValue( cIDNueZera, "NUE_CCASO" ) // Caso da validaçao NX0_ALTPER $ '2,3'
		cHsMinZr 	:= Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))

		cAtivNaoC	:= JurGetDados("NRC", 1, xFilial("NRC") + oModel:GetValue( cIDNueZera, "NUE_CATIVI"),"NRC_TEMPOZ")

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
/*/ { Protheus.doc } JA144CMB
Executa rotina ao comitar as alterações no Model

@author Jacques Alves Xavier
@since 17/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144CMB(oModel)
Local lRet		:= .T.
Local CCodTS 	:= oModel:GetValue("NUEMASTER","NUE_COD")
Local cOper     := AllTrim(str(oModel:GetOperation()))
Local lReval 	:= .F.

lRet := FWFormCommit( oModel )

//Fila de sincronização
If lRet
	J170GRAVA("NUE", xFilial('NUE') + CCodTS, cOper)
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J049LastUP()
Rotina verificar a atualização de dicionario

@author Luciano Pereira dos Santos
@since 05/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J144LastUp()
Local bCampo  := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo))}
Local lRet    := Eval(bCampo, 'NX1_CIDIO')
Local cProg   := "JURA144"
Local cNumUpd := "97"

If !lRet
	ApMsgStop(I18N(STR0131, {cProg, cNumUpd})) //"Para utilizar a versão mais recente do programa #1 execute a atualização de dicionário #2."
EndIf

Return lRet