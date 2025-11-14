#include "jura203.ch"
#include "fwmbrowse.ch"
#include "fwmvcdef.ch"
#include "protheus.ch"
#INCLUDE "FWEVENTVIEWCONSTS.CH"

Static LOG          := .F.
Static lJ170GRAVA   := FindFunction("J170GRAVA") //Proteção em caso de atualização deste fonte sem os demais da integração com Legal Desk

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203
Rotina da tela - crias os browses filhos.

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203
Local oRelation, /*oRelat2,*/ oFWLayer/*, oBrowseDown, oBrowseAux*/
Local oPanelUp, oPanelMidle/*, oPanelDown, oPanelAux*/

Local aArrCoo := FwGetDialogSize(oMainWnd)

Local cSession  := cEmpAnt+cFilAnt+FunName()
Local cThreadID := AllTrim(Str(ThreadID()))

Private nOperacao := 0
Private oBrowseUp
Private oBrowseMidle
Private oDlgFat
Private nSaldoPart := 0
Private cFileTMP   := ""

	PtRunInSession( "MAIN_THREAD", "MDISetLogOff(.F.,'"+cSession+"','"+cThreadID+"')" )
	SetCloseThread(.F.)

	SetKEY(VK_F11, {|| LOG := !LOG, Alert("Log esta: "+LtoC(LOG)) })

	If !IsInCallStack( 'JURA202' )
		JA203DLNX5()
	EndIf

	If !LockByName( 'JURA203' + __cUserId, .T., .F. )
		ApMsgStop( STR0201 ) //"A rotina de emissão de Faturas/Minutas só pode ser executada uma vez por usuário"
		Return NIL
	EndIf

	cFileTMP := J203StartBG()

	Define MsDialog oDlgFat Title Iif(!IsInCallStack('JURA202'), STR0001, STR0196) From aArrCoo[1], aArrCoo[2] To aArrCoo[3], aArrCoo[4] Pixel // Emissao de Faturas / Emissao de Minutas

	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlgFat, .F., .T.)

	// Painel Superior
	oFWLayer:AddLine('UP', 50, .F.)
	oFWLayer:AddCollumn('ALL', 100, .T., 'UP')
	oPanelUp := oFWLayer:GetColPanel( 'ALL', 'UP' )
	// MarkBrowse Superior
	oBrowseUp := FWMBrowse():New()
	oBrowseUp:SetOwner( oPanelUp )
	oBrowseUp:SetDescription( Iif(!IsInCallStack('JURA202'), STR0002, STR0197) ) // Faturas para Gerar / Minutas para Gerar
	oBrowseUp:SetAlias( 'NX5' )
	oBrowseUp:SetMenuDef('JURA203')
	oBrowseUp:DisableDetails()
//	oBrowseUp:SetFieldMark( 'NX5_OK' )
	oBrowseUp:SetProfileID('1')
	oBrowseUp:SetCacheView(.F.)
	oBrowseUp:SetFilterDefault( "NX5_CODUSR == '"+ __CUSERID +"' " )
	oBrowseUp:SetWalkThru(.F.)
	oBrowseUp:SetAmbiente(.F.)
//	oBrowseUp:bAllMark := {|| JA203ALL()}
	JurSetLeg(oBrowseUp, 'NX5')
	oBrowseUp:Activate()

	// Painel do Meio
	oFWLayer:AddLine('MIDLE', 50, .F. )
	oFWLayer:AddCollumn('ALL' , 100, .T., 'MIDLE')
	oPanelMidle  := oFWLayer:GetColPanel('ALL' , 'MIDLE')
	// MarkBrowse do meio
	oBrowseMidle  := FWMBrowse():New()
	oBrowseMidle:SetOwner( oPanelMidle )
	oBrowseMidle:SetDescription(STR0160) // Casos
	oBrowseMidle:SetMenuDef('JURA201')   // Referencia uma funcao que nao tem menu para que exiba nenhum
	oBrowseMidle:DisableDetails()
	oBrowseMidle:SetAlias('NX7')
	oBrowseMidle:SetProfileID('2')
	oBrowseMidle:Activate()

	// Relacionamento entre os Paineis
	oRelation := FWBrwRelation():New()
	oRelation:AddRelation( oBrowseUp , oBrowseMidle , { {'NVE_FILIAL', 'xFilial("NX7")' }, { 'NX7_CFILA', 'NX5_COD' } } )
	oRelation:Activate()

	Activate MsDialog oDlgFat Center

	If FILE(cFileTMP+GetDbExtension())
		If Select(cFileTMP)==0
			DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
			If NetErr()
				ConOut("JURA203: Problema ao abrir tabela temporaria")
			EndIf
		EndIf
		// Grava mensagem de ultimo registro
		RecLock(cFileTMP,.T.)
		(cFileTMP)->TIPO   := "E" // Exit
		(cFileTMP)->(MsUnlock())

		(cFileTMP)->(dbCloseArea())
		//ConOut("JURA201: Gravou o E_X_I_T_ no arquivo: "+cFileTMP)
	EndIF

//	u_J203GeraRpt(cFileTMP +"||"+__cUserID+"||"+cEmpAnt+"||"+cFilAnt)

	JA203DLNX5()

	UnlockByName( 'JURA203' + __cUserId, .T., .F. )

	PtRunInSession( "MAIN_THREAD", "MDISetLogOff(.T.,'"+cSession+"','"+cThreadID+"')" )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Cria o menu com as opções específicas do browse de Fila de geração de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
//Local aSubTod := {}
Local aSubInc := {}

//aAdd(aSubTod, {STR0005    , 'JA203ALL(.T.)' , 0, 4, 0, NIL } ) //'Marcar'
//aAdd(aSubTod, {STR0006 , 'JA203ALL(.F.)' , 0, 4, 0, NIL } ) //'Desmarcar'

aAdd(aSubInc, {STR0055   , 'JURA203B' , 0, 3, 0, NIL } ) //'Pré-Fatura'
aAdd(aSubInc, {STR0056   , 'JURA203C' , 0, 3, 0, NIL } ) //'Fixo'
aAdd(aSubInc, {STR0057   , 'JURA203D' , 0, 3, 0, NIL } ) //'Fatura Adicional'
//aAdd(aSubInc, {STR0058   , 'JURA203E' , 0, 3, 0, NIL } ) //'Êxito'

aAdd(aRotina, {STR0007 , 'PesqBrw'       , 0, 1, 0, .T. } ) //'Pesquisar'
aAdd(aRotina, {STR0053 , "VIEWDEF.JURA203", 0, 4, 0, NIL } ) // "Alterar"
aAdd(aRotina, {STR0059 , "JA203Exc", 0, 5, 0, NIL } ) // "Excluir"
//aAdd(aRotina, {STR0009    , aSubTod     , 0, 0, 0, NIL } ) //'Todos'
If !IsInCallStack( 'JURA202' )
  aAdd(aRotina, {STR0060 , aSubInc   , 0, 3, 0, NIL } ) //'Incluir na Fila'
EndIf
aAdd(aRotina, {STR0100 , 'JA203Emi'      , 0, 4, 0, NIL } ) //'Emitir'
aAdd(aRotina, {STR0191 , 'Sair203()'    , 0, 3, 0, NIL } ) // Sair

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView
	Local oModel  := FWLoadModel( 'JURA203' )
	Local oStructNX5 := FWFormStruct( 2, 'NX5' )
	Local oStructNX6 := FWFormStruct( 2, 'NX6' )
	Local oStructNXG := FWFormStruct( 2, 'NXG' )
	Local oStrNX5Model := oModel:GetModel( 'NX5MASTER' ):GetStruct()

	oStructNX6:RemoveField("NX6_CFILA")
	oStructNX6:RemoveField("NX6_ORIGEM")
	oStructNXG:RemoveField("NXG_COD")
	oStructNXG:RemoveField("NXG_FILA")
	oStructNXG:RemoveField("NXG_CPREFT")
	oStructNXG:RemoveField("NXG_CCONTR")
	oStructNXG:RemoveField("NXG_CFIXO")
	oStructNXG:RemoveField("NXG_CFATAD")

    If !Empty(NX5->NX5_CPREFT)
		oStructNX5:RemoveField("NX5_PDESCH")
    EndIF

	JurSetAgrp( 'NX5',, oStructNX5 )
	JurSetAgrp( 'NX6',, oStructNX6 )
	JurSetAgrp( 'NXG',, oStructNXG )

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( 'NX5FIELDS', oStructNX5, 'NX5MASTER'  )
	oView:AddGrid( 'NX6GRID', oStructNX6, 'NX6DETAIL'  )
	oView:AddGrid( 'NXGGRID', oStructNXG, 'NXGDETAIL'  )
	oView:CreateHorizontalBox( 'FORMFIELDMASTER', 50 )
	oView:CreateHorizontalBox( 'FORMGRIDDETAIL2', 30 )
	oView:CreateHorizontalBox( 'FORMGRIDDETAIL', 20 )

	oView:SetOwnerView( 'NX5FIELDS', 'FORMFIELDMASTER' )
	oView:SetOwnerView( 'NXGGRID', 'FORMGRIDDETAIL2' )
	oView:SetOwnerView( 'NX6GRID', 'FORMGRIDDETAIL' )
	oView:SetDescription( STR0003 ) //"Time Sheet da Pré-Fatura"
//	oMarkUp:SetFieldMark( 'NX5_OK' )

	oView:SetNoInsertLine( 'NX6GRID' )
	oView:SetNoDeleteLine( 'NX6GRID' )

	oView:EnableTitleView( "NX6GRID" )
	oView:EnableTitleView( "NXGGRID" )

	oStrNX5Model:SetProperty( 'NX5_PACREH' , MODEL_FIELD_WHEN, {|| J203HABCPO("NX5_PACREH")} )
	oStrNX5Model:SetProperty( 'NX5_ACRESH' , MODEL_FIELD_WHEN, {|| J203HABCPO('NX5_ACRESH')} )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados da Fila de Geração de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0

@obs NX5MASTER - Dados de Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
	Local oModel     := NIL
	Local oStructNX5 := FWFormStruct( 1, 'NX5' ) //Fila de impressão
	Local oStructNX6 := FWFormStruct( 1, 'NX6' ) //Câmbio da Fatura
	Local oStructNX7 := FWFormStruct( 1, 'NX7' ) //Casos da Fila de Geração de Faturas
	Local oStructNXG := FWFormStruct( 1, 'NXG' ) //Pagadores

	oModel:= MPFormModel():New( 'JURA203', /*Pre-Validacao*/, {|oX| JU203TUDOK(oX)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
	oModel:AddFields( 'NX5MASTER', NIL, oStructNX5, /*Pre-Validacao*/, /*Pos-Validacao*/ )
	oModel:AddGrid( 'NX6DETAIL' , 'NX5MASTER'   /*cOwner*/, oStructNX6, {|oX| JA203VLDM(oX)}, /*bLinePost*/, /*bPre*/, /*bPost*/ )
	oModel:AddGrid( 'NX7DETAIL' , 'NX5MASTER'   /*cOwner*/, oStructNX7, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
	oModel:AddGrid( 'NXGDETAIL' , 'NX5MASTER'   /*cOwner*/, oStructNXG,  {|| J203VLPAG()},/*bLinePost*/, /*bPre*/,/*bPost*/ )

	oModel:SetDescription( STR0004 ) //"Modelo de Dados de Time Sheet Pré-Fatura"
	oModel:GetModel( 'NX5MASTER' ):SetDescription( STR0061 ) //"Dados da Fatura"
	oModel:GetModel( 'NX6DETAIL' ):SetDescription( STR0062 ) //"Câmbio da Fatura"
	oModel:GetModel( 'NX7DETAIL' ):SetDescription( STR0003 ) //"Casos da Fatura"
	oModel:GetModel( 'NXGDETAIL' ):SetDescription( STR0204 ) //"Pagadores"

	oModel:SetRelation( 'NX6DETAIL'    , { { "NX6_FILIAL", "xFilial('NX6')" } , { "NX6_CFILA", "NX5_COD" } } , NX6->(IndexKey(1)) )
	oModel:SetRelation( 'NX7DETAIL'    , { { "NX7_FILIAL", "xFilial('NX7')" } , { "NX7_CFILA", "NX5_COD" } } , NX7->(IndexKey(1)) )
	oModel:SetRelation( 'NXGDETAIL'    , { { "NXG_FILIAL", "xFilial('NXG')" } , { "NXG_FILA",  "NX5_COD" } , { "NXG_CPREFT", "NX5_CPREFT" }, { "NXG_CFATAD", "NX5_CFATAD" }, { "NXG_CFIXO", "NX5_CFIXO" } }, NXG->(IndexKey(2)) )

	oModel:GetModel( 'NX6DETAIL' ):SetUniqueLine( { "NX6_CMOEDA" } )
	oModel:GetModel( 'NXGDETAIL' ):SetUniqueLine( { "NXG_CLIPG", "NXG_LOJAPG" } )
	oModel:GetModel( 'NX6DETAIL' ):SetDelAllLine( .T. )
	oModel:SetOptional( 'NX6DETAIL', .T. )
	oModel:SetOptional( 'NX7DETAIL', .T. )
	oModel:SetOptional( 'NXGDETAIL', .T. )

	JurSetRules( oModel, 'NX5MASTER',, 'NX5',,  )
	JurSetRules( oModel, 'NX6DETAIL',, 'NX6',,  )
	JurSetRules( oModel, 'NX7DETAIL',, 'NX7',,  )
	JurSetRules( oModel, 'NXGDETAIL',, 'NXG',,  )
//	oModel:SetOnlyView()

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203VLDM(oModelNX6)
Função especifica para desabilitar o campo de moeda do pagador no
grid de cotaçoes da fila de emissão de fatura.

@Param	oModelNX6 	modelo de dados do grid de cotações

@author Luciano Pereira dos Santos
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203VLDM(oModelNX6)
Local lRet		:= .T.
Local oStrucNX6 := oModelNX6:GetStruct()

oStrucNX6:SetProperty( 'NX6_CMOEDA' , MODEL_FIELD_NOUPD, .T. )
oStrucNX6:SetProperty( 'NX6_CMOEDA' , MODEL_FIELD_WHEN, {|| .F.} )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JU203TUDOK
Valida os campos na hora de salvar

@author Fabio Crespo Arruda
@since 22/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JU203TUDOK(oModel)
Local lRet   	:= .T.
Local oModelNXG := oModel:GetModel('NXGDETAIL')
Local nQtdNXG   := oModelNXG:GetQtdLine()
Local aSaveLn 	:= FWSaveRows(  )
Local nValDiv   := 0
Local nI        := 0
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,01)
Local cParam	:= ""
Local cCond		:= ""
Local cCondVld	:= ""

For nI := 1 To nQtdNXG

	If oModelNXG:GetValue("NXG_CMOE",nI) == cMoedaNac
		cParam  := "MV_JCPGNAC"
	Else
		cParam  := "MV_JCPGINT"
	EndIf

	cCond := oModelNXG:GetValue("NXG_CCDPGT",nI)
	cCondVld := JurGetDados("SE4",1,Xfilial("SE4")+ cCond,"E4_CODIGO")

	If Empty(cCondVld)
		lRet := .F.
		JurMsgErro(STR0215 + '"'+cCond+'"' + STR0213 ) //"A condição de pagamento + cCond + ### " não é válida!"
		Exit
	EndIf

	If lRet
		If oModelNXG:IsDeleted( nI ) .And. (!Empty(oModelNXG:GetValue('NXG_CFATUR',nI)) .Or. !Empty(oModelNXG:GetValue('NXG_CFATUR',nI)))
			lRet := .F.
			JurMsgErro(STR0207) //"Não é possível excluir um pagador com fatura emitida!"
			Exit
		EndIf
	EndIf

	If lRet
		If oModelNXG:IsUpdated(nI) .And. (!Empty(oModelNXG:GetValue('NXG_CFATUR',nI)) .Or. !Empty(oModelNXG:GetValue('NXG_CFATUR',nI)))
			lRet := .F.
			JurMsgErro(STR0208) //"Não é possível alterar um pagador com fatura emitida!"
			Exit
		EndIf
	EndIf

	If lRet
		If Empty(oModelNXG:GetValue("NXG_DTVENC",nI))
			JA203VENC()
		EndIf
	EndIf

Next nI

If lRet
	For nI := 1 To nQtdNXG
		If !oModelNXG:IsDeleted( nI )
			nValDiv := nValDiv + oModelNXG:GetValue("NXG_PERCEN",nI)
		EndIf
	Next nI

	If nValDiv <> 100
		lRet := .F.
		JurMsgErro(STR0205 + CRLF + STR0236 + AllTrim(Str(nValDiv)))	// "A soma dos pagadores deve ser igual a 100%. " +CRLF+ "Valor atual: "
	EndIf
EndIf

FWRestRows( aSaveLn  )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA203ALL
Marca ou desmarca todos os registros da tela

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203ALL(lMarcar)

Local aArea   := GetArea()
Local cFiltro := oMarkUp:oBrowse:oFWFilter:GetExprADVPL()
Local bFiltro := { || }
Local cFilOld := ''
Local bFilOld := { || }
Local cMarca  := oMarkUp:Mark()

If ! Empty( cFiltro )
	cFiltOld := NX0->( dbFilter() )
	bFiltOld := IIf(! Empty(cFiltOld) , &('{|| ' + AllTrim(cFiltOld) + '}'), '')

	bFiltro  := &('{||' + cFiltro + '}')

	NX0->(dbSetFilter(bFiltro, cFiltro))

EndIf

NX0->(dbGoTop())

While ! NX0->(EOF())
	RecLock('NX0', .F.)
	NX0->NX0_OK := IIf(lMarcar, cMarca, '  ')
	MsUnLock()
	NX0->(dbSkip())
End

If ! Empty(cFiltro)

	NX0->(dbClearFilter())

	If ! Empty(cFiltOld)
		NX0->(dbSetFilter( bFiltOld, cFiltOld))
	EndIf
EndIf

RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203Emi
Rotina que irá emitir as Faturas dos itens que estão na fila

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203Emi()
	Local aArea := getArea()
	Local bFiltro := nil
	Local lFat := .F.
	Local cFiltro := oBrowseUp:oFWFilter:GetExprADVPL()
	Local cFiltOld := NX5->( dbFilter() )
	Local lRet		:= .T.
	Local aRetorno	:= {}
	Local cParams := ""

	//Aplica filtro do browse na tabela

/*
	//filtro foi removido pois o filtro feito no browse é feito sobre a NX0 . gerando error log no momento da geracao da minuta
	If !Empty( cFiltro )
		bFiltro  := &('{||' + cFiltro + '}')
		NX5->(dbSetFilter(bFiltro, cFiltro))
	EndIf
*/
	//Verifica presença de registros
	NX5->(dbGoTop())
	lFat := !(NX5->(Eof()))

	//Restaura filtros anteriores
	If !Empty( cFiltOld )
		bFiltro  := &('{||' + cFiltOld + '}')
		NX5->(dbSetFilter(bFiltro, cFiltOld))
	Else
		NX5->(dbClearFilter())
	EndIf

	//Se existirem registros, emite minuta
	If lFat
		//Utilizar o array aParams com as 20 posições descritas na rotina JA203PARAM()
		If ExistBlock('J203EMISS')
			aRetorno 	:= ExecBlock('J203EMISS',.F.,.F.)
			lRet		:= aRetorno[1]
			aParams		:= aRetorno[2]
		Else
			aRetorno	:= JA203PARAM()
			lRet		:= aRetorno[1]
			aParams		:= aRetorno[2]
		EndIf

		If lRet
			Processa( { || JA203Emite(aParams) }, STR0111, STR0112, .F. ) //"Aguarde"###"Emitindo ..."
		Else
			ApMsgStop(STR0229) // "Operação cancelada"
		EndIf
	Else
		ApMsgStop(Iif(!IsInCallStack('JURA202'), STR0195, STR0199)) // Não há fatura na fila / Não há minuta na fila
	EndIf

//	J203UTIADI()

	restArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203PARAM
Cria a tela de parâmetros para emissão de Faturas

	aParams[ 1] -	caracter	-	Opções de emissão(Crystal): cOptions + ';0;1;'
										cOption - '2' = Impressora
										cOption - '8' = Word
										cOption - '1' = Tela
	aParams[ 2] -	caracter	-	código do usuário do protheus (__CUSERID)
	aParams[ 3] -	caracter	-	Número da fatura
	aParams[ 4] -	caracter	-	Escritório
	aParams[ 5] -	caracter	-	Nome do Sócio da Fatura
	aParams[ 6] -	caracter	-	Código do Cliente
	aParams[ 7] -	lógico		-	Minuta de pré? ('S' / 'N')
	aParams[ 8] -	lógico		-	Exibe logotipo? ('S' / N)
	aParams[ 9] -	lógico		-	Utiliza dados de depósito? 	 ('S' / 'N')
	aParams[10] -	lógico		-	Utiliza contra apresentação (substitui o vencimento por 'contra-apresentação')  ('S' / 'N')
	aParams[11] -	lógico		-	Fatura Rateada? ('S' / 'N')
	aParams[12] -	caracter	-	Nome do relatório a ser emitido (sem extensão .RPT)
	aParams[13] -				-	Recibo
	aParams[14] -				-	Boleto
	aParams[15] -	lógico		-	Utilizar Redação ('S' / 'N')
	aParams[16] -	lógico		-	Ocultar despesas no Relatório ('S' / 'N')
	aParams[17] -	lógico		-	Exibir Assinatura Eletronica ('S' / 'N')
	aParams[18] -	caracter	-	Redator - Nome do participante de emissão
	aParams[19] -	caracter	-	Resultado do relatório - char: '1' - Impressora / '3' - Word / outros - Tela
	aParams[20]	-	caracter	-	Command - Para adição de parâmetros customizados na carta - separados com ';' e terminado com ';'
	aParams[21]	-	caracter	-	Command - Para adição de parâmetros customizados no relatório - separados com ';' e terminado com ';'

@author David G. Fernandes
@since 06/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203PARAM()
Local lRet := .F.
Local oDlg

Local lChkAssEle := .T.
Local cSigla  := Criavar( 'RD0_SIGLA', .F. )
Local cNome   := Criavar( 'RD0_NOME'  , .F. )
Local oCkResult, oCkNomeRes, oCkMinuta, oCkBoleto, oCkAssinat
Local oCkRedacao, oCkContApr, oCkLogo, oCkAdicDep, oCkNoDesps, oGetNome
Local lGetEnd, lGetEst, lGetPai, lGetCEP, lGetCGC
Local lCkResult, lCkNomeRes, lCkMinuta, lCkBoleto
Local lCkRedacao, lCkContApr, lCkLogo, lCkAdicDep, lCkNoDesps

Local oGetResult, oGetResp
Local aCbResult	:= { STR0015, STR0016, STR0185, STR0186 } //"Impressora" "Tela", "Word", "Nenhum"
Local cCbResult := Space( 25 )
Local cOptions  := ''
Local cCommand	:= Space( 100 )
Local aParams   := Array(21)

Private lCkRecibo := .F.
Private oCkRecibo

DEFINE MSDIALOG oDlg TITLE Iif(!IsInCallStack('JURA202'), STR0088, STR0198) FROM 0,0 TO 230,430  PIXEL // Confirmar emissão das faturas / Confirmar emissão das minutas

@ 010, 005 CheckBox oCkMinuta  Var lCkMinuta  Prompt STR0225 Size 100, 008 Pixel Of oDlg ; // "Visualizar"
On Change (J203Cmp(lCkMinuta))
If IsInCallStack( 'JURA202' )
	oCkMinuta:cCaption := STR0091 //"Minuta"
	lCkMinuta := .T.
	oCkMinuta:Disable()
EndIf

@ 020,005 CheckBox oCkRedacao Var lCkRedacao Prompt STR0092 Size 100, 008 Pixel Of oDlg // "Utilizar Redação"
@ 030,005 CheckBox oCkContApr Var lCkContApr Prompt STR0093 Size 100, 008 Pixel Of oDlg // "Contra Apresentação"
@ 040,005 CheckBox oCkNomeRes Var lCkNomeRes Prompt STR0097 Size 100, 008 Pixel Of oDlg /*On Change JA203HabCp(oGetResp, lCkNomeRes)*/ //"Incluir nome do Sócio"
@ 050,005 CheckBox oCkRecibo  Var lCkRecibo  Prompt STR0089 Size 100, 008 Pixel Of oDlg // "Emitir Recibo"
If IsInCallStack( 'JURA202' )
	lCkRecibo := .F.
	oCkRecibo:Disable()
EndIf

@ 060,005 Say STR0098 Size 030,008  PIXEL OF oDlg //"Responsável"
@ 070,005 MsGet oGetResp Var cSigla Valid ;
IIf(!Empty(cSigla), ;
IIf( ExistCPO( 'RD0', cSigla, 9), cNome := JurGetDados('RD0',9,xFilial('RD0')+cSigla,'RD0_NOME' ), cNome := '') ;
,.T.) F3 'RD0REV' HasButton Size 100,009 PIXEL OF oDlg
//			oGetResp:Disable()
@ 085,005 MsGet oGetNome Var cNome  Size 205,009 PIXEL OF oDlg

@ 010,110 CheckBox oCkLogo    Var lCkLogo    Prompt STR0094 Size 100, 008 Pixel Of oDlg // "Exibir Logotipo"
lCkLogo := .T.
@ 020,110 CheckBox oCkAdicDep Var lCkAdicDep Prompt STR0095 Size 100, 008 Pixel Of oDlg // "Adicionar Depósito"
@ 030,110 CheckBox oCkNoDesps Var lCkNoDesps Prompt STR0096 Size 100, 008 Pixel Of oDlg // "Ocultar despesas no Relatório"
@ 040,110 CheckBox oCkAssinat Var lChkAssEle Prompt STR0045 Size 100, 008 Pixel Of oDlg // "Exibir Assinatura Eletronica"
@ 060,110 Say STR0099 Size 030,008 PIXEL OF oDlg //"Resultado:"
@ 070,110 ComboBox cCbResult Items aCbResult Size 100, 019 Pixel Of oDlg


@ 100,130 Button STR0100 Size 037,012 PIXEL OF oDlg  Action  (lRet := .T. , oDlg:End() )  //"Emitir"
@ 100,173 Button STR0084 Size 037,012 PIXEL OF oDlg  Action  (lRet := .F. , oDlg:End() )  //"Cancelar"

ACTIVATE MSDIALOG oDlg CENTERED

if len(cCbResult) > 1
	cCbResult := AllTrim( Str( aScan( aCbResult, cCbResult ) ) )
EndIf

if lRet
	Do Case
		Case cCbResult = '1'  //Impressora
			cOptions := '2'
		Case cCbResult = '3'  //Word
			cOptions := '8'
		Otherwise //Tela
			cOptions := '1'
	EndCase
	cOptions := cOptions + ';0;1;'  // "Relatorio de Faturamento"

	aParams[ 1] :=	cOptions

	aParams[ 2] :=	__CUSERID//vpiCodUser
	aParams[ 3] :=	' '//vpiNumFatura
	aParams[ 4] :=	' '//vpiOrganizacao
	aParams[ 5] :=	IIf( lCkNomeRes , cNome, ' ' )//vpcNoSocioFatura
	aParams[ 6] :=	' '//vpiCliente
	aParams[ 7] :=	IIf( lCkMinuta  , 'S', 'N' ) //vpcPreFaturaMinuta
	aParams[ 8] :=	IIf( lCkLogo    , 'S', 'N' ) //vpcExibirLogo
	aParams[ 9] :=	IIf( lCkAdicDep , 'S', 'N' ) //vpcDadosDeposito
	aParams[10] :=	IIf( lCkContApr , 'S', 'N' ) //vpcContraApresentacao
	aParams[11] :=	' '//cContApr
	aParams[12] :=	' '//cRelatorio
	aParams[13] :=	IIf( lCkRecibo , 'S', 'N' )
	aParams[14] :=	' '
	aParams[15] :=	IIf( lCkRedacao, 'S', 'N' )
	aParams[16] :=	IIf( lCkNoDesps, 'S', 'N' )
	aParams[17] :=	IIf( lChkAssEle, 'S', 'N' )
	aParams[18] :=	JurGetDados("RD0",1,xFilial("RD0")+JurUsuario(__CUSERID),"RD0_NOME")
	aParams[19] :=	cCbResult	//Resultado do relatório: '1' - Impressora / '2' - Tela / '3' - Word / '4' - Nenhum
	aParams[20] :=	cCommand
	aParams[21] :=	cCommand
EndIf

Return {lRet, aParams}

Static Function J203Cmp(lCkMinuta)

	If lCkMinuta
	  lCkRecibo := .F.
	  oCkRecibo:Disable()
	Else
	  oCkRecibo:Enable()
	  lCkRecibo := .F.
	EndIf

  oCkRecibo:Refresh()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203Emite
Emite os relatórios da Fatura

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203Emite(aParams)
Local lRet      := .T.
Local aArea     := GetArea()
Local cQuery    := ""
Local cQryRes   := GetNextAlias()
Local cQuery2   := ""
Local cQryRes2  := GetNextAlias()
Local cQuery3   := ""
Local cQryRes3  := GetNextAlias()
Local cQuery4   := ""
Local cQryRes4  := GetNextAlias()
Local aRet      := {}
Local cTpRel    := ""
Local cCarta    := ""
Local cTipo     := "" //1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura
Local cContrato := ""
Local aRecsE1   := {}
Local cChavE1   := ""
Local cFila     := ""
Local cCCLIEN   := ""
Local cCLOJA    := ""
Local cCCONTR   := ""
Local cCJCONT   := ""
Local cCPREFT   := ""
Local cCFIXO    := ""
Local cCFATAD   := ""
Local TEMTS     := ""
Local TEMDP     := ""
Local TEMLT     := ""
Local TEMFX     := ""
Local TEMFA     := ""
Local nNX5RECNO := 0
Local oParams   := TJPREFATPARAM():New()
Local nSaveSX8  := GetSx8Len()  // guarda a quantidade de registro não confirmados antes da emissão
Local cSQLNXG   := ""
Local aNXG      := {}
Local aFaturas  := {}
Local nI        := 0
Local dDtEmit
Local cCPART    := ""
Local cSituac   := ""
Local cMsg      := ""
Local u203G

If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) == "A"
	If u203G[2] == .T.
		dDtEmit := u203G[1]
	Else
		lRet := u203G[2]
	EndIf
Else
	dDtEmit := u203G
EndIf

If lRet

	ProcRegua( 0 )
	IncProc()
	IncProc()
	IncProc()
	IncProc()

	cQuery := "SELECT NX5.NX5_COD, "+CRLF
	cQuery += 		"NX5.NX5_CCLIEN, "+CRLF
	cQuery += 		"NX5.NX5_CLOJA, "+CRLF
	cQuery += 		"NX5.NX5_CCONTR, "+CRLF
	cQuery += 		"NX5.NX5_CJCONT, "+CRLF
	cQuery += 		"NX5.NX5_CPREFT, "+CRLF
	cQuery += 		"NX5.NX5_CFIXO, "+CRLF
	cQuery += 		"NX5.NX5_CFATAD, "+CRLF
	cQuery += 		"NX5.NX5_TS TEMTS, "+CRLF
	cQuery += 		"NX5.NX5_DES TEMDP, "+CRLF
	cQuery += 		"NX5.NX5_TAB TEMLT,  "+CRLF
	cQuery += 		"NX5.NX5_FIXO TEMFX,  "+CRLF
	cQuery += 		"NX5.NX5_FATADC TEMFA, "+CRLF
	cQuery += 		"(NX5.NX5_VLFATH - NX5.NX5_DESCH + NX5.NX5_ACRESH) + NX5.NX5_VLFATD VALOR, "+CRLF
	cQuery += 		"NX5.R_E_C_N_O_ NX5RECNO "+CRLF
	cQuery += " FROM " +RetSqlName( 'NX5' )+ " NX5 "+CRLF
	cQuery += " WHERE NX5.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND NX5.NX5_FILIAL = '"+ xFilial("NX5") +"' "+CRLF
	cQuery += "	AND NX5.NX5_CODUSR = '"+ __CUSERID  +"' "+CRLF

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	While !(cQryRes)->(EOF())

		lRet      := .T.
		cFila     := (cQryRes)->NX5_COD
		cCCLIEN   := (cQryRes)->NX5_CCLIEN
		cCLOJA    := (cQryRes)->NX5_CLOJA
		cCCONTR   := (cQryRes)->NX5_CCONTR
		cCJCONT   := (cQryRes)->NX5_CJCONT
		cCPREFT   := (cQryRes)->NX5_CPREFT
		cCFIXO    := (cQryRes)->NX5_CFIXO
		cCFATAD   := (cQryRes)->NX5_CFATAD
		TEMTS     := (cQryRes)->TEMTS
		TEMDP     := (cQryRes)->TEMDP
		TEMLT     := (cQryRes)->TEMLT
		TEMFX     := (cQryRes)->TEMFX
		TEMFA     := (cQryRes)->TEMFA
		VALOR     := (cQryRes)->VALOR
		nNX5RECNO := (cQryRes)->NX5RECNO

		// TpExec:
		// 3 - Minuta Pré
		// 4 - Minuta Fatura
		// 5 - Emissão de Fatura
		// 6 - Reemitir Fatura
		// 7 - Minuta Sócio

		//cTipo:
		//1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura / 4 - Minuta Sócio

		If IsInCallStack( 'JURA202' )
			cSituac  := JurGetDados('NX0',1,xFilial('NX0')+cCPREFT, 'NX0_SITUAC')
			Do Case
			case cSituac == "5" // Minuta de pré
				cTipo := "3"
			case cSituac == "9" // Minuta Sócio
				cTipo := "4"
			EndCase
		Else
			cTipo     := iif( aParams[ 7] = 'S', '2',  '1')
		EndIf

		//iif(IsInCallStack( 'JURA202' ), '3', iif( aParams[ 7] = 'S', '2',  '1')) //1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura

		If VALOR <= 0 .AND. Empty( (cQryRes)->NX5_CFATAD )
			lRet := .F.
			ApMsgStop(STR0210 + CRLF + STR0235 + AllTrim((cQryRes)->NX5_COD)) //"A soma de Honorários - Desconto + Acréscimo - Despesas, deve ser maior que zero! " +CRLF+ "Código da fila: "
		EndIf

		If lRet .And. !J203VldVenc( (cQryRes)->NX5_COD, (cQryRes)->NX5_CPREFT, (cQryRes)->NX5_CFATAD, (cQryRes)->NX5_CFIXO )
			lRet := .F.
			ApMsgStop(STR0190 + CRLF + STR0235 + AllTrim((cQryRes)->NX5_COD)) //"A Data de vencimento não pode ser menor que a data de emissão! " +CRLF+ "Código da fila: "
		EndIf

		If lRet .And. !J203VldNXG( (cQryRes)->NX5_COD, (cQryRes)->NX5_CPREFT, (cQryRes)->NX5_CFATAD, (cQryRes)->NX5_CFIXO )
			lRet := .F.
			ApMsgStop(STR0209 + CRLF + STR0235 + AllTrim((cQryRes)->NX5_COD))	// "A soma dos pagadores deve ser igual a 100%." +CRLF+ "Código da fila: "
		EndIf

		If lRet .And. !J203VlDesc((cQryRes)->NX5_CPREFT, (cQryRes)->NX5_COD )
			lRet := .F.
		EndIf

		If lRet
			aNXG    := {}
			cSQLNXG := "SELECT NXG.NXG_CLIPG, NXG.NXG_LOJAPG " + CRLF
			cSQLNXG += 	" FROM " +RetSqlName( 'NXG' )+ " NXG " + CRLF
			cSQLNXG += 	" WHERE NXG_FILIAL = '"+ xFilial("NXG") +"' " + CRLF
			cSQLNXG += 	" AND NXG.NXG_FILA = '"+ cFila +"' " + CRLF
			cSQLNXG += 	" AND NXG.D_E_L_E_T_ = ' ' "
			If !Empty(cCPREFT)
				cSQLNXG += " AND NXG.NXG_CPREFT  = '" +cCPREFT+ "'"
			ElseIf !Empty(cCFATAD)
				cSQLNXG += " AND NXG.NXG_CFATAD  = '" +cCFATAD+ "'"
			ElseIf !Empty(cCFIXO)
				cSQLNXG += " AND NXG.NXG_CFIXO   = '" +cCFIXO+ "'"
			EndIf

			aNXG := JurSQL(cSQLNXG, {"NXG_CLIPG", "NXG_LOJAPG"})

			If Empty(aNXG)
				lRet := .F.
				JurMsgErro(STR0209 + CRLF + STR0235 + AllTrim((cQryRes)->NX5_COD))	// "A soma dos pagadores deve ser igual a 100%." +CRLF+ "Código da fila: "
			EndIf

			lRet := J203ValEnd(aNXG)

		EndIf

		lRet :=  J203CanMin(cCPREFT) //Verifica o periodo de cancelamento das Minutas da pré-fatura

		If lRet

			cQuery3 := " SELECT NXA.R_E_C_N_O_ NXARECNO, NXA.NXA_COD, NXA.NXA_CESCR "
			cQuery3 += 	" FROM " +RetSqlName( 'NXA' )+ " NXA "
			cQuery3 += 	" WHERE NXA.D_E_L_E_T_ = ' ' "
			cQuery3 += 	  " AND NXA.NXA_FILIAL = '"+ xFilial("NXA") +"' "
			cQuery3 += 	  " AND NXA.NXA_CFILA =  '"+ cFila +"' "
			cQuery3 +=    " ORDER BY NXARECNO "

			cQuery3 := ChangeQuery(cQuery3, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery3 ), cQryRes3, .T., .F. )

			While !(cQryRes3)->(EOF())

				NXA->( DBGoTo( (cQryRes3)->NXARECNO ) )
				RecLock('NXA',.F.)
				NXA->NXA_CFILA := '    '
				NXA->(MsUnLock())
				aAdd(aFaturas, NXA->NXA_CESCR + NXA->NXA_COD)
				//Grava na fila de sincronização
				If lJ170GRAVA
					J170GRAVA("NXA", xFilial("NXA") + NXA->NXA_CESCR + NXA->NXA_COD, "4")
				EndIf

				(cQryRes3)->(dbskip())

			EndDo

			(cQryRes3)->(dbCloseArea())
			// TpExec:
			// 3 - Minuta Pré
			// 4 - Minuta Fatura
			// 5 - Emissão de Fatura
			// 6 - Reemitir Fatura
			// 7 - Minuta Sócio

			//cTipo:
			//1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura / 4 - Minuta Sócio
			Do Case
				Case cTipo == "1"
					oParams:SetTpExec( "5" )
				Case cTipo == "2"
					oParams:SetTpExec( "4" )
				Case cTipo == "4"
					oParams:SetTpExec( "MS" )
				OtherWise
					oParams:SetTpExec( "3"  )
			EndCase

			oParams:SetCodUser(__CUSERID)
			oParams:SetDEmi(dDtEmit)
			oParams:SetCFilaImpr(cFila)
			oParams:SetcTipoFat(cTipo)
			oParams:SetParams(aParams)


			BEGIN TRANSACTION
				aRet := JA203FEmi(oParams, cCPREFT, cCFATAD, cCFIXO, cCJCONT, cCCONTR, cCCLIEN, cCLOJA)
				If !aRet[1]
					DisarmTransaction()
					Break
				Else
					//Insere o Histórico na pré-fatura
					cCPART  := JurGetDados('NX0',1,xFilial('NX0')+cCPREFT, 'NX0_CPART')
					If cTipo == '1' // Fatura
						For nI := 1 To Len(aFaturas)
							cMsg += STR0272 + aFaturas(nI) //"No. FATURA: "
						Next nI
						J202HIST('4', cCPREFT, cCPART, cMsg) // Emissão de fatura

						If NX0->(FieldPos('NX0_FATURA')) > 0
							NX0->( DbSetOrder(1) ) //NX0_FILIAL+NX0_COD
							If (NX0->( DbSeek(xFilial("NX0")+cCPREFT)))
								RecLock("NX0",.F.)
								NX0->NX0_FATURA := Iif(J203IsFat(cCPREFT),"1","2")
								NX0->(MsUnlock())
								NX0->(DbCommit())
							Endif
						EndIf

						If FindFunction("J170GRAVA")
							J170GRAVA("NX0", xFilial("NX0") + cCPREFT, "4")
						EndIf
					EndIf
					If cTipo == '3' // Minuta de Pré-fatura
						J202HIST('3', cCPREFT, cCPART) // Emissão de minuta
					EndIf
				EndIf
			END TRANSACTION

			If Len(aRet)==0 .Or. !aRet[1]
				While (GetSx8Len() > nSaveSX8)  //Libera os registros usados na transação
					RollBackSX8()
				End
				if !(aRet[2] $ "JA203ARat|JA203TIT")
					JurMsgErro(aRet[2])
				Endif
				DisarmTransaction()
			Else
				While (GetSx8Len() > nSaveSX8) // confirma os registros usados na transação
					ConfirmSX8()
				End
			EndIf

			MsUnlockAll()
			DbCommitAll()

			lRet := aRet[1]

			cQuery2 := " SELECT NXA.R_E_C_N_O_ NXARECNO, NXA.NXA_COD, NXA.NXA_CESCR, NXA.NXA_CCLIEN, NXA.NXA_CLOJA, " + CRLF
			cQuery2 += 		" NXA.NXA_CLIPG, NXA.NXA_LOJPG, NXA.NXA_CMOEDA, NXA.NXA_CBANCO, NXA.NXA_CAGENC, " + CRLF
			cQuery2 += 		" NXA.NXA_CCONTA, NXA.NXA_VSADIA, NXA.NXA_VLDESC, NXA_VLACRE, NXA.NXA_CLIPG, NXA.NXA_LOJPG, " + CRLF
			cQuery2 += 		" NXA.NXA_CCARTA, NXA.NXA_TPREL " + CRLF
			cQuery2 += 		" FROM " +RetSqlName( 'NXA' )+ " NXA " + CRLF
			cQuery2 += 		" WHERE NXA.D_E_L_E_T_ = ' ' " + CRLF
			cQuery2 += 		  " AND NXA.NXA_FILIAL = '"+ xFilial("NXA") +"' " + CRLF
			cQuery2 +=        " AND NXA.NXA_CFILA =  '"+ cFila +"' " + CRLF
			cQuery2 += 		  " ORDER BY NXA.NXA_COD " + CRLF

			cQuery2 := ChangeQuery(cQuery2, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery2 ), cQryRes2, .T., .F. )

			While !(cQryRes2)->(EOF())

				//Gera os relatórios da Fatura
				aParams[ 3] := (cQryRes2)->NXA_COD
				aParams[ 4] := (cQryRes2)->NXA_CESCR

				cTpRel := Alltrim(JurGetDados("NRJ", 1, xFilial("NRJ") + (cQryRes2)->NXA_TPREL , "NRJ_ARQ"))

				if Empty(cTpRel)
					aParams[12] := 'JU203'
				Else
					aParams[12] := IIF(At( '.', cTpRel ) > 0,  substr(cTpRel, 1, At( '.', cTpRel )-1 ), cTpRel)
				EndIf
				// Gera o relatório de Faturamento
				J203ADDREL(cFileTMP, "F", aParams)

				//	cCarta := JurGetDados("NUH", 1, xFilial("NUH") + (cQryRes2)->NXA_CCLIEN + (cQryRes2)->NXA_CLOJA, "NUH_CCARTA")
				cCarta := alltrim(JurGetDados("NRG", 1, xFilial("NRG") + (cQryRes2)->NXA_CCARTA, "NRG_ARQ"))

				if Empty(cCarta)
					aParams[12] := 'JU203A'
				Else
					aParams[12] := IIF(At( '.', cCarta ) > 0,  substr(cCarta, 1, At( '.', cCarta )-1 ), cCarta)
				EndIf

				//Gera a Carta de Cobrança
				J203ADDREL(cFileTMP, "C", aParams)

				if aParams[13] == 'S' .And. aParams[ 7] == 'N'
					aParams[12] := 'JU203b'

					//Gera o Recibo
					J203ADDREL(cFileTMP, "R", aParams)
				EndIf

				NXA->( DBGoTo( (cQryRes2)->NXARECNO ) )

				If JSiscoServ(1)
					If NXA->NXA_TIPO == 'FT' .AND. NXA->NXA_SITUAC == '1' .AND. Empty(NXA->NXA_DTCANC) .AND. Empty(NXA->NXA_SISCOE)
						If Findfunction("JA137INT")
							JA137Int(1,NXA->NXA_CESCR,NXA->NXA_COD)
						EndIF
					EndIf
				EndIf

				RecLock('NXA',.F.)
				NXA->NXA_CFILA := ''
				NXA->(MsUnLock())
				//Grava na fila de sincronização
				If lJ170GRAVA
					J170GRAVA("NXA", xFilial("NXA") + NXA->NXA_CESCR + NXA->NXA_COD, "4")
				EndIf

				//Ponto de Entrada para complementar gravação das Faturas - Alexandre 10/2010
				If ExistBlock("JA203GRV")
					ExecBlock("JA203GRV",.F.,.F.,{ cTipo, cQryRes2 } )
				EndIf

				//Executa o ponto de entrada somente se o resultado da impressão for diferente de Nenhum e se for do tipo Fatura
				If NXA->NXA_TIPO == "FT"
					If ExistBlock("JA203BOL")
						NS7->( DbSetOrder(1) )
						If NS7->( dbSeek( xFilial('NS7') + NXA->NXA_CESCR ) )

							aRecsE1 := {}
							cChavE1 := AvKey(NS7->NS7_CFILIA, "E1_FILIAL") + AvKey(GetMV( 'MV_JPREFAT',, 'PFS' ), "E1_PREFIXO") + AvKey(NXA->NXA_COD, "E1_NUM")

							SE1->( DbSetOrder(1) )
							SE1->( DbSeek( cChavE1 ) )

							While !SE1->(Eof()) .And. cChavE1 == SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM)
								//Somente titulos de fatura
								If SE1->E1_TIPO == AvKey(GetMV( 'MV_JTIPFAT',, 'FT ' ),"E1_TIPO")
									AAdd( aRecsE1, SE1->(Recno()) )
								EndIf
								SE1->( DbSkip() )
							EndDo

							ExecBlock("JA203BOL",.F.,.F.,{ aRecsE1, aParams } )

						EndIf
					EndIf
				EndIf

				J203ADDREL(cFileTMP, "D", aParams)

				If lRet
					If NXA->NXA_FIXO = '1'
						cQuery4 := " SELECT NWE.NWE_FILIAL, NWE.NWE_CFATUR, NWE.NWE_CESCR, NWE.NWE_CFIXO "
						cQuery4 += " FROM " +RetSqlName( 'NWE' )+ " NWE "
						cQuery4 += " WHERE NWE.D_E_L_E_T_ = ' ' "
						cQuery4 +=   " AND NWE.NWE_FILIAL = '"+ xFilial("NWE") +"' "
						cQuery4 +=   " AND NWE.NWE_CFATUR =  '"+ (cQryRes2)->NXA_COD +"' "
						cQuery4 +=   " AND NWE.NWE_CESCR  =  '"+ (cQryRes2)->NXA_CESCR +"' "
						cQuery4 +=   " ORDER BY NWE.NWE_CFIXO "

						cQuery4 := ChangeQuery(cQuery4, .F.)
						dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery4 ), cQryRes4, .T., .F. )

						While !(cQryRes4)->(EOF())

							cContrato := JurGetDados("NT1", 1, xFilial("NT1")+(cQryRes4)->NWE_CFIXO, "NT1_CCONTR")

							J203NParc(cContrato, (cQryRes4)->NWE_CFIXO, .T. ) //Transferido ponto de entrada JA203NT1 para rotina J203NParc por ser dependente do posicinamento da NT1

							(cQryRes4)->(dbskip())

						EndDo

						(cQryRes4)->(dbCloseArea())

					EndIf

				EndIf

				(cQryRes2)->(dbskip())

			EndDo

			(cQryRes2)->(dbCloseArea())

			If lRet .And. cTipo != '2'  //1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura
				NX5->(DbGoto(nNX5RECNO))
				JA203Apag()
			EndIf

		EndIf

		(cQryRes)->(dbskip())

	EndDo

	If lRet
		If IsInCallStack( 'JURA202' )
			ApMsgInfo(STR0119 )// "Geração das Minutas concluída"
			JA203DLNX5()
			oBrowseMidle:refresh(.T.)
			oBrowseMidle:goTop()
		Else
			ApMsgInfo(STR0110 )// "Geração das Faturas concluída"
		EndIf
	EndIf

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203RELAT
Emite os relatórios da Fatura

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203RELAT(aParams)
Local cParams  := ''
Local cArquivo := STR0232+"_("+Trim(aParams[4])+"-"+Trim(aParams[3])+")" // Relatorio_
Local cMessage := ""
Local aTables := {'NW3','NW2'}
Local lExpFSrv  := .T. //Fatura sempre Exporta  o arquivo

cParams += aParams[3] + ';'	//vpiNumFatura
cParams += aParams[4] + ';'	//vpiOrganizacao
cParams += 'N' + ';'        // Conferencia
cParams += aParams[16] + ';'
cParams += aParams[15] + ';' // Utiliza Redação?

cParams += SuperGetMv('MV_JMOENAC',,'01' ) + ';' // Moeda Nacional
cParams += aParams[18] + ';'//vpcRedator
cParams += IF(SuperGetMv('MV_JVINCTS ',,.T.), '1', '2') +';'

If !Empty(aParams[21])
	IF (substr(aParams[21], len(aParams[21]), len(aParams[21])-1 ) == ';')
		cParams += aParams[21]
	EndIf
EndIf

If aParams[19] <> '4' .And. aParams[19] <> '2' // 4 - Nenhum / 2- Tela
	JCallCrys(aParams[12],cParams,aParams[1] + cArquivo,.T.,.F.,lExpFSrv,aTables)//"Relatorio de Faturamento"
Endif

If aParams[19] == '3' // Word
	J203MvRela(cArquivo+".doc", aParams[4], aParams[3] ) // arquivo, escritório , fatura
EndIf

JCallCrys(aParams[12],cParams,'6;0;1;' + cArquivo,.T.,.F.,lExpFSrv,aTables)//"Relatorio de Faturamento"

If J203MvRela(cArquivo+".pdf", aParams[4], aParams[3])

	If aParams[19] == '2' // Tela
		J203OpenPDF(cArquivo+".pdf", aParams[4], aParams[3])
	EndIF
Else
	If IsInCallStack("JURA204")
		cMessage		:= STR0237 + "-" + STR0240 +": "+ aParams[4]+"-" + aParams[3] //"Reimprimir Fatura - Gravar Relatório"
		EventInsert( FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, "055", FW_EV_LEVEL_INFO, ""/*cCargo*/, STR0238 +"-"+STR0240, cMessage, .F. ) // "Erro-Gravar Relatório"
	EndIf
EndIf

If ExistBlock('J203CRYS')
	ExecBlock('J203CRYS',.F.,.F., { aParams, cParams, aParams[19] } )
EndIf

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203CARTA
Emite os relatórios da Fatura

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203CARTA(aParams)
Local cParams  := ''
Local cArquivo := STR0035+"_("+Trim(aParams[4]) +"-"+Trim(aParams[3])+")"  // Carta_
Local cMessage := ""
Local aTables := {'NW2'}
Local lExpFSrv  := .T. //Fatura sempre Exporta  o arquivo

cParams := aParams[02] + ';'	//vpiCodUser
cParams += aParams[03] + ';'	//vpiNumFatura
cParams += aParams[04] + ';'	//vpiOrganizacao
cParams += aParams[05] + ';'	//vpcNoSocioFatura
cParams += aParams[06] + ';'	//vpiCliente
cParams += aParams[07] + ';'	//vpcPreFaturaMinuta
cParams += aParams[08] + ';'	//vpcExibirLogo
cParams += aParams[09] + ';'	//vpcDadosDeposito
cParams += aParams[10] + ';'	//vpcContraApresentacao
cParams += aParams[11] + ';'	//vpcFaturaRateada
cParams += aParams[17] + ';'	//vpcAssinaturaEletron
cParams += aParams[18] + ';'	//vpcRedator

If !Empty(aParams[20]) .AND. (substr(aParams[20], len(aParams[20]), len(aParams[20])-1 ) == ';')
	cParams += aParams[20]
EndIf

If aParams[19] <> '4' .And. aParams[19] <> '2'
	JCallCrys(aParams[12],cParams,aParams[ 1] + cArquivo,.T.,.F.,lExpFSrv,aTables)//"Carta de Cobrança"
Endif

If aParams[19] == '3' // Word
	J203MvRela(cArquivo+".doc", aParams[4], aParams[3])
EndIf

JCallCrys(aParams[12],cParams,'6;0;1;' + cArquivo,.T.,.F.,lExpFSrv,aTables)

If J203MvRela(cArquivo+".pdf", aParams[4], aParams[3])

	If aParams[19] == '2' // Tela
		J203OpenPDF(cArquivo+".pdf", aParams[4], aParams[3])
	EndIF
Else
	If IsInCallStack("JURA204")
		cMessage		:= STR0237 + "-" + STR0239 +": "+ aParams[4]+"-" + aParams[3] //"Reimprimir Fatura - Gravar Carta"
		EventInsert( FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, "055", FW_EV_LEVEL_INFO, ""/*cCargo*/, STR0238 +"-"+STR0239, cMessage, .F. ) // "Erro-Gravar carta"
	EndIf
EndIf

If ExistBlock('J203CRT')
	ExecBlock('J203CRT',.F.,.F., { aParams, cParams, aParams[19] } )
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203RECIB
Emite o Recibo da Fatura

@author Jacques Alves Xavier
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203RECIB(aParams)
Local cParams  := ''
Local cArquivo := STR0042+"_("+Trim(aParams[4]) +"-"+Trim(aParams[3])+")"  // Recibo_
Local cMessage := ""
Local aTables  := {'NXA','NXB','NS7','NT0','CTO'}
Local lExpFSrv  := .T. //Fatura sempre Exporta  o arquivo

cParams := aParams[ 3] + ';'	//vpiNumFatura
cParams += aParams[ 4] + ';'	//vpiOrganizacao
cParams += aParams[ 5] + ';'	//vpcNoSocioFatura

if aParams[19] <> '4' .And. aParams[19] <> '2'
	JCallCrys(aParams[12],cParams,aParams[ 1] + cArquivo,.T.,.F.,lExpFSrv,aTables)//"Recibo"
Endif

if aParams[19] == '3' // Word
	J203MvRela(cArquivo+".doc", aParams[4], aParams[3])
EndIf

JCallCrys(aParams[12],cParams,'6;0;1;' + cArquivo,.T.,.F.,lExpFSrv,aTables)//"Recibo"

If J203MvRela(cArquivo+".pdf", aParams[4], aParams[3])

	If aParams[19] == '2' // Tela
		J203OpenPDF(cArquivo+".pdf", aParams[4], aParams[3])
	EndIF
Else
	If IsInCallStack("JURA204")
		cMessage		:= STR0237 + "-" + STR0242 +": "+ aParams[4]+"-" + aParams[3] //"Reimprimir Fatura - Gravar Recibo"
		EventInsert( FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, "055", FW_EV_LEVEL_INFO, ""/*cCargo*/, STR0238 +"-"+STR0242, cMessage, .F. ) // "Erro-Gravar Recibo"
	EndIf
EndIf

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203HabCp
Desabilita o campo da tela de parâmetros da emissão de Fautas

@Params 		oCampo 		Campo a ser desabilitado

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203HabCp(oCampo, lHabilita)
	oCampo:Refresh()
	if lHabilita
		oCampo:Enable()
	Else
		oCampo:Disable()
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J203FPar5
Filtro Participante para a NX5


@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203FPar5()

Local lRetFun := .F.

If IsPesquisa()
	lRetFun := .T.
Else
	NUR->(dbSetOrder(1))
	If NUR->(dbSeek(xFilial('NUR') + RD0->RD0_CODIGO))
		NRN->(dbSetOrder(1))
		If NRN->(dbSeek(xFilial('NRN') + NUR->NUR_CCAT))
			lRetFun := NRN->NRN_ASSINA == '1'
		EndIf
	EndIf
EndIf

Return lRetFun


//-------------------------------------------------------------------
/*/{Protheus.doc} J203Filtro
Filtra os itens que serão incluídos na fila de impressão de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203Filtro(cAlias)
Local aRet		:= {}
Local cQry		:= ""
Local dDataNac	:= dDataBase + SuperGetMv('MV_JVENNAC',,0)
Local dDataInt	:= dDataBase + SuperGetMv('MV_JVENINT',,0)

//MV_JMOENAC --Moeda Nacional
//MV_JVENINT --Vencimento de faturas internacionais
//MV_JVENNAC --Vendimento de Faturas nacionais

	//Filtra os itens pendentes
	If cAlias == "NX0"

		//Filtra os itens que já estão na fila de geração de Faturas
		cQry := "SELECT NX0.NX0_COD, NX0.R_E_C_N_O_ RECNOLAN " + CRLF
		cQry += 	  " FROM "+ RetSqlName( 'NX0' ) + " NX0 " + CRLF
		cQry += 	  " WHERE NX0.NX0_FILIAL = '" + xFilial("NX0") + "' " + CRLF
		Do Case
			Case IsInCallStack('JURA202')
				cQry += " AND NX0.NX0_SITUAC  in ( '5', '9') " + CRLF  // Emitir Minuta / minuta Sócio
			Case IsInCallStack('JURA203B')
				cQry += " AND NX0.NX0_SITUAC IN ( '4' )  " + CRLF  // Emitir Fatura /
		EndCase
		cQry += 		" AND NX0.D_E_L_E_T_ = ' '"	 + CRLF
		cQry += 		" AND NOT EXISTS (SELECT NX5.NX5_CPREFT " + CRLF
		cQry += 							" FROM "+ RetSqlName( 'NX5' ) + " NX5 " + CRLF
		cQry += 							" WHERE NX5.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 							  " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' " + CRLF
		cQry +=								  " AND NX5.NX5_CPREFT = NX0.NX0_COD " + CRLF
		/*Condição retirada, pois o Sistema estava permitindo enviar a mesma Pre-Fatura para Fila por Usuarios distintos.
		cQry += 							  " AND NX5.NX5_CODUSR = '"+ __CUSERID  +"' " + CRLF
		*/
		cQry += 						 ")" + CRLF

		If !IsInCallStack( 'JURA202' )  // Para gerar minuta de pré-fatura o filtro deve ser mesmo do browser da JURA202.
			If ExistBlock('J203FILT')
				cQry += ExecBlock('J203FILT',.F.,.F.,{cAlias,cQry})
			EndIf
		EndIf

	ElseIf cAlias = "NT1"

		//Filtra somente as parcelas de fixo com moeda, data de vencimento
		//de contrato com fixo, que não fazem parte de junção
		//e cujo contrato não é do tipo Fixo e Hora - Mínimo (NT0_FIXEXC <> '1')
		//
		cQry := "SELECT NT1.NT1_SEQUEN, NT1.R_E_C_N_O_ RECNOLAN " + CRLF
		cQry += 	" FROM " +RetSqlName('NT1')+ " NT1, " +RetSqlName('NT0')+ " NT0 " + CRLF
		cQry += 	" WHERE NT1.NT1_FILIAL = '"+ xFilial("NT1") +"' " + CRLF
		cQry += 	  " AND NT0.NT0_FILIAL = '"+ xFilial("NT0") +"' " + CRLF
		cQry += 	  " AND NT1.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 	  " AND NT0.D_E_L_E_T_ = ' ' "   + CRLF
		cQry += 	  " AND NT0.NT0_COD = NT1.NT1_CCONTR "   + CRLF
		cQry += 	  " AND NT0.NT0_SIT = '2' "  + CRLF
		cQry += 	  " AND NT0.NT0_FIXEXC <> '1' "  + CRLF
		cQry += 	  " AND NT1.NT1_DATAVE <= (CASE WHEN NT0.NT0_CMOE = '" + AllTrim(SuperGetMv('MV_JMOENAC',,'01')) + "' "  + CRLF
		cQry += 								  " THEN '" + DToS(dDataNac) + "'  "   + CRLF
		cQry += 								  " ELSE '" + DToS(dDataInt) + "'  "  + CRLF
		cQry += 							  "END) " + CRLF
		cQry += 	  " AND NT1.NT1_SITUAC = '1' " + CRLF
		cQry += 	  " AND NT1.NT1_CPREFT = '' " + CRLF
		cQry += 	  " AND NT1.NT1_CCONTR IN ( SELECT NT0.NT0_COD  " + CRLF
		cQry += 								" FROM " +RetSqlName( 'NT0' )+ " NT0 " + CRLF
		cQry += 								" WHERE NT0.NT0_FILIAL = '"+ xFilial("NT0") +"' "+ CRLF
		cQry +=	 								  " AND NT0.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 								  " AND NT0.NT0_ENCH   = '2' " + CRLF
		cQry += 								  " AND NT0.NT0_COD = NT1.NT1_CCONTR " + CRLF
		cQry += 								  " AND NT0.NT0_CMOEF <> '' " + CRLF
		cQry += 								  " AND (NT0.NT0_DTVENC <> '' OR  NT1.NT1_DATAVE <> '') " + CRLF
		cQry += 								  " AND NT0_FIXEXC = '2' "  + CRLF//SÓ OS QUE NÃO COBRAM FIXO E EXECENTE JUNTOS
		cQry += 								  " AND NT0.NT0_CTPHON IN ( SELECT NRA.NRA_COD  " + CRLF
		cQry += 															" FROM " +RetSqlName( 'NRA' )+ " NRA  " + CRLF
		cQry += 															" WHERE NRA.NRA_FILIAL = '"+ xFilial("NRA") +"' " + CRLF
		cQry += 															  " AND NRA.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 															  " AND NRA.NRA_COBRAF = '1' " + CRLF
		cQry += 														  ") " + CRLF
	 	cQry += 	  							  " AND EXISTS ( SELECT NUT.NUT_CCONTR " + CRLF
		cQry += 												" FROM "+ RetSqlName( 'NUT' ) + " NUT " + CRLF
		cQry += 												" WHERE NUT.NUT_CCONTR = NT0.NT0_COD " + CRLF
		cQry += 						  						" AND NUT.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 						  						" AND NUT.NUT_CCLIEN <> '' " + CRLF
		cQry += 						  						" AND NUT.NUT_CCASO  <> '' "		 + CRLF
		cQry += 						  						" AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " + CRLF
		cQry += 				   							   ") " + CRLF
		cQry += 							" ) " + CRLF
		cQry += 	  " AND NOT EXISTS ( SELECT NW3.NW3_CCONTR " + CRLF
		cQry += 							" FROM " +RetSqlName( 'NW3' )+ " NW3 " + CRLF
		cQry += 							" WHERE NW3.NW3_FILIAL = '"+ xFilial("NW3") +"' " + CRLF
		cQry += 							  " AND NW3.NW3_CCONTR = NT1_CCONTR " + CRLF
		cQry += 							  " AND NW3.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 					   ") " + CRLF
		cQry += 	  " AND NOT EXISTS ( SELECT NX5.NX5_CFIXO " + CRLF
		cQry += 							" FROM "+ RetSqlName( 'NX5' ) + " NX5 " + CRLF
		cQry += 							" WHERE NX5.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 							  " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' " + CRLF
		cQry += 							  " AND NX5.NX5_CFIXO  = NT1.NT1_SEQUEN " + CRLF
		cQry += 							  " AND NX5.NX5_CODUSR = '"+ __CUSERID +"' " + CRLF
		cQry += 					   ") " + CRLF

		If ExistBlock('J203FILT')
			cQry += ExecBlock('J203FILT',.F.,.F.,{cAlias,cQry})
		EndIf

	ElseIf cAlias = "NVV"

		//Filta somente as parcelas de fatura adicional pendentes
		//com data de vencimento e moeda da fatura preenchidos
		//cujos contratos não fazem parte de juntção de contratos
		cQry := "SELECT NVV.NVV_COD, NVV.R_E_C_N_O_ RECNOLAN " + CRLF
		cQry += 	" FROM " +RetSqlName( 'NVV' )+ "  NVV " + CRLF
		cQry += 	" WHERE NVV.NVV_FILIAL = '"+ xFilial("NVV") +"' "  + CRLF
		cQry += 	" AND NVV.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 	" AND (NVV.NVV_SITUAC = '1' " + CRLF
		cQry += 		  " OR EXISTS ( SELECT NXG.NXG_CFATAD " + CRLF
		cQry += 						" FROM " +RetSqlName( 'NXG' )+ " NXG " + CRLF
		cQry += 						" WHERE NXG.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 						  " AND NXG.NXG_FILIAL = '"+ xFilial("NXG") +"' "      + CRLF
		cQry += 						  " AND NXG.NXG_CFATAD = NVV.NVV_COD " + CRLF
		cQry += 						  " AND NXG.NXG_CFATUR = '' " + CRLF
		cQry += 						  " AND NXG.NXG_CESCR = '' " + CRLF
		cQry += 					  ") " + CRLF
		cQry += 		  ") "  + CRLF
		cQry += 	" AND NVV.NVV_CPREFT = ' ' " + CRLF
		cQry += 	" AND NVV.NVV_CMOE3 <> ''  " + CRLF
		cQry += 	" AND NVV.NVV_DTBASE <> '' " + CRLF
		cQry += 	" AND NVV.NVV_DTBASE <= (CASE WHEN NVV.NVV_CMOE3 = '" + AllTrim(SuperGetMv('MV_JMOENAC',,'01')) + "' "  + CRLF
		cQry += 							    " THEN '" + DToS(dDataNac) + "' "   + CRLF
		cQry += 								" ELSE '" + DToS(dDataInt) + "' "  + CRLF
		cQry +=                             " END) " + CRLF
		cQry += 	" AND NOT EXISTS (SELECT NX5.NX5_CFATAD " + CRLF
		cQry += 						" FROM "+ RetSqlName( 'NX5' ) + " NX5 " + CRLF
		cQry += 						" WHERE NX5.D_E_L_E_T_ = ' ' " + CRLF
		cQry += 						  " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' " + CRLF
		cQry += 						  " AND NX5.NX5_CFATAD = NVV.NVV_COD " + CRLF
		cQry += 						  " AND NX5.NX5_CODUSR = '"+ __CUSERID +"' " + CRLF
		cQry += 					 ") " + CRLF

		If ExistBlock('J203FILT')
			cQry += ExecBlock('J203FILT',.F.,.F.,{cAlias,cQry})
		EndIf

	Else
		Return .F.
	EndIf

	aRet :=	JATabFilt(cAlias, cQry)

Return aRet //{TLAN , aFields, aOrder, aFldsFilt}

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203DESC
Retorna as descrições para os campos virtuais utilizados na rotina

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203DESC( cCampo )
	Local cRet   := ""
	Local cClien := ""
	Local cLoja  := ""
	Local cTpHon  := ""

	Do Case
		Case  'NT1_DCONTR' $ cCampo
			cRet :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1->NT1_CCONTR,'NT0_NOME')
		Case  'NT1_CCLIEN' $ cCampo
			cRet :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1_CCONTR,'NT0_CCLIEN')
		Case  'NT1_CLOJA' $ cCampo
			cRet :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1_CCONTR,'NT0_CLOJA')
		Case  'NT1_DCLIEN' $ cCampo
			cClien :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1_CCONTR,'NT0_CCLIEN')
			cLoja  :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1_CCONTR,'NT0_CLOJA')
			cRet   :=  GetAdvfVal("SA1","A1_NOME", XFILIAL("SA1")+cClien+cLoja,1)
		Case  'NT1_CTPHON' $ cCampo
			cRet :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1->NT1_CCONTR,'NT0_CTPHON')
		Case  'NT1_DTPHON' $ cCampo
			cTpHon :=  JurGetDados('NT0',1,XFILIAL('NT0')+NT1->NT1_CCONTR,'NT0_CTPHON')
			cRet :=  JurGetDados('NRA',1,XFILIAL('NRA')+cTpHon,'NRA_DESC')
/*
		Case  'NUI_DCLIEN' $ cCampo
			cRet :=  GetAdvfVal("SA1","A1_NOME", XFILIAL("SA1")+NUI->NUI_CCLIEN+NUI->NUI_CLOJA,1)
			cRet :=  JurGetDados("SA1",1,XFILIAL("SA1")+NUI->NUI_CCLIEN+NUI->NUI_CLOJA,"A1_NOME")
		Case  'NUI_DCASO' $ cCampo
			cRet :=  GetAdvfVal("NVE","NVE_TITULO", XFILIAL("NVE")+NUI->NUI_CCLIEN+NUI->NUI_CLOJA+NUI->NUI_NUMCAS,1)
			cRet :=  JurGetDados("NVE",1,XFILIAL("NVE")+NUI->NUI_CCLIEN+NUI->NUI_CLOJA+NUI->NUI_NUMCAS,"NVE_TITULO")
*/
		Case 'NX7_DCLIEN'  $ cCampo
			cRet :=  JurGetDados("SA1",1, XFILIAL("SA1") + NX7->NX7_CCLIEN+NX7->NX7_CLOJA, "A1_NOME" )
		Case 'NX7_DCASO'  $ cCampo
			cRet :=  JurGetDados("NVE",1, XFILIAL("NVE") + NX7->NX7_CCLIEN+NX7->NX7_CLOJA+NX7->NX7_CCASO, "NVE_TITULO" )
		Case 'NX5_TEMADI'  $ cCampo
		  If J203ADIANT(NX5->NX5_CCLIEN,NX5->NX5_CLOJA,NX5->NX5_CESCR)
				cRet := STR0101 // "Sim"
		  Else
		    cRet := STR0102 // "Não"
		  EndIf
		Otherwise
			cRet :=  ""
	EndCase


Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTPF
Grava as cotaçoes da moedas usadas na pré-fatura na fila de emissão
de fatura.

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COTPF( cPreFat, cFila)
Local aArea     := GetArea()
Local aRet 		:= {.T.,"JA203COTPF"}
Local cFilial   := ''
Local nCotac	:= 0
Local dDtEmit	:= CToD( '  /  /  ' )
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,'01')
Local cCotSuger := SuperGetMv('MV_JCOTSUG',,'1') // cotação sugerida na fila de emissão: 1=Cotação da Data de emissão da fatura; 2=Cotação da pré-fatura
Local u203G

If !Empty(cPreFat)
	NXR->(DbSetOrder(1))
	NXR->(DbGoTop())
	If NXR->(DbSeek( xFilial("NXR") + cPreFat))

		While NXR->NXR_CPREFT == cPreFat

			NX6->( dbSetOrder( 1 ) )
			If !( NX6->( dbSeek(xFilial('NX6')+ cFila+ NXR->NXR_CMOEDA ) ) ) //se não tem a cotação da moeda, inclui

				If cCotSuger == '1' //Cotação da Data de emissão da fatura
					If NXR->NXR_ALTCOT == '2' // Se a cotação não foi alterada pelo usuário ou canc de Fatura, é atualiza para a data de emissão da fatura.
						If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
							If u203G[2] == .T.
								dDtEmit := u203G[1]
							Else
								aRet   := {.F.,"JA203COTPF"}
							EndIf
						Else
							dDtEmit := u203G
						EndIf
						nCotac := JA201FConv(cMoedaNac, NXR->NXR_CMOEDA, 1000, '1', dDtEmit)[2]
					Else
						nCotac := NXR->NXR_COTAC
					EndIf
				Else
					nCotac := NXR->NXR_COTAC
				EndIf

				If aRet[1] == .T.
				RecLock("NX6", .T.)
				NX6->NX6_FILIAL := xFilial('NX6')
				NX6->NX6_CFILA  := cFila
				NX6->NX6_CMOEDA := NXR->NXR_CMOEDA
				NX6->NX6_COTAC1 := nCotac
				NX6->NX6_ORIGEM := NXR->NXR_ORIGEM
				NX6->(MsUnLock())
				NX6->(DbCommit())
				EndIf
			EndIf

			NXR->(DbSkip())

		EndDo

		While __lSX8
			ConfirmSX8()
		EndDo

	Else
		aRet := {.F.,"JA203COTPF"}
	EndIf

EndIF

RestArea( aArea )

Return aRet




//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTPG
Retorna as moedas da com a cotação dos pagadores da pré-fatura

@author Luciano Pereira dos Santos
@since 14/02/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COTPG( cCodPre )
Local aRet      := {}
Local aArea     := GetArea()
Local aResult   := {}
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,'01' )
Local dDtEmit	:= CToD( '  /  /  ' )
Local u203G

	If !Empty(cCodPre)
		DbselectArea("NXG")
		NXG->(DbSetOrder(2)) //NXG_FILIAL+NXG_CPREFT+NXG_CLIPG+NXG_LOJAPG+NXG_CFATAD

		If NXG->(DbSeek( xFilial("NXG") + cCodPre ))

			While xFilial("NXG")+NXG->NXG_CPREFT == xFilial("NXG")+cCodPre

				If cMoedaNac != NXG->NXG_CMOE
				    If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
						If u203G[2] == .T.
							dDtEmit := u203G[1]
						EndIf
					Else
						dDtEmit := u203G
					EndIf
					aResult  := JA201FConv(cMoedaNac, NXG->NXG_CMOE, 1000, "1", dDtEmit)
					aAdd( aRet , {NXG->NXG_CMOE, aResult[2] } )
				EndIf

				NXG->(DbSkip())

			EndDo

		EndIf

	EndIF

	RestArea( aArea )

Return aRet




//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTTS
Retorna as moedas com a cotação atual dos time-sheets no período

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COTTS( cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat, dTEmit )
	Local aRet      := {}
	Local aArea     := GetArea()
	Local cCmd2     := ''
	Local cQryRes2  := GetNextAlias()
	Local aResult   := {}
	Local cEscr     := ''
	Local cFil      := ''
	Local cJuncao   := ''

	cJuncao := JurGetDados('NW3',2,xFilial('NW3')+cContrato,'NW3_CJCONT' )
	If Empty(cJuncao)
		cEscr := JurGetDados('NT0',1,xFilial('NT0')+cContrato,'NT0_CESCR')
	Else
		cEscr := JurGetDados('NW2',1,xFilial('NW2')+cJuncao,'NW2_CESCR')
	EndIf
	cFil    := JurGetDados('NS7',1,xFilial('NS7')+cEscr,'NS7_CFILIA' )

	cCmd2     := " SELECT DISTINCT NTV.NTV_CMOEDA "
	cCmd2     +=      " FROM "+ RetSqlName( 'NUE' ) + " NUE, "+ RetSqlName( 'NUU' ) + " NUU, "
	cCmd2     +=           " "+ RetSqlName( 'NTV' ) + " NTV "
	cCmd2     +=      " WHERE NUE.D_E_L_E_T_ = ' ' "
	cCmd2     +=        " AND NUU.D_E_L_E_T_ = ' ' "
	cCmd2     +=        " AND NTV.D_E_L_E_T_ = ' ' "
	cCmd2     +=        " AND NUE.NUE_FILIAL =  '"+ xFilial("NUE") +"' "
	cCmd2     +=        " AND NUU.NUU_FILIAL =  '"+ xFilial("NUU") +"' "
	cCmd2     +=        " AND NTV.NTV_FILIAL =  '"+ xFilial("NTV") +"' "
	cCmd2     +=        " AND NUE.NUE_SITUAC = '1' "
	cCmd2     +=        " AND NUE.NUE_CPREFT = '' "
	cCmd2     +=        " AND NUE.NUE_CCLIEN = '"+cCliente +"' "
	cCmd2     +=        " AND NUE.NUE_CLOJA  = '"+cLoja + "' "
	cCmd2     +=        " AND NUE.NUE_DATATS BETWEEN '"+dtos(dDataIni) +"' AND '"+dtos(dDataFim) +"' "
	cCmd2     +=        " AND NUE.NUE_CCASO IN (SELECT NUT.NUT_CCASO "
	cCmd2     +=                                   " FROM "+ RetSqlName( 'NUT' ) + " NUT "
	cCmd2     +=                                   " WHERE NUT.D_E_L_E_T_ = ' ' "
	cCmd2     +=                                     " AND NUT.NUT_FILIAL = '"+ xFilial("NUT") +"' "
	cCmd2     +=                                     " AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN "
	cCmd2     +=                                     " AND NUT.NUT_CLOJA  = NUE.NUE_CLOJA "
	cCmd2     +=                                     " AND NUT.NUT_CCONTR = '"+cContrato + "') "
	cCmd2     +=                                     " AND NUU.NUU_CCLIEN = NUE.NUE_CCLIEN "
	cCmd2     +=        " AND NUU.NUU_CLOJA = NUE.NUE_CLOJA "
	cCmd2     +=        " AND NUU.NUU_CCASO = NUE.NUE_CCASO "
	cCmd2     +=        " AND ((SUBSTRING(NUE.NUE_DATATS,1,6) >= NUU.NUU_AMINI AND NUU.NUU_AMFIM = ' ') OR "
	cCmd2     +=             " (SUBSTRING(NUE.NUE_DATATS,1,6) BETWEEN NUU.NUU_AMINI AND NUU.NUU_AMFIM)) "
	cCmd2     +=        " AND NTV.NTV_CTAB = NUU.NUU_CTABH "
	cCmd2     +=        " AND ((SUBSTRING(NUE.NUE_DATATS,1,6) >= NTV.NTV_AMINI AND NTV.NTV_AMFIM = ' ') OR "
	cCmd2     +=             " (SUBSTRING(NUE.NUE_DATATS,1,6) BETWEEN NTV.NTV_AMINI AND NTV.NTV_AMFIM)) "

	cCmd2 := ChangeQuery(cCmd2, .F.)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)
	(cQryRes2)->(dbgoTop())

	While !(cQryRes2)->(EOF())

		IF cMoedaFat <> (cQryRes2)->NTV_CMOEDA	//Moeda das Despeas diferente da fatura
			aResult:= JA201FConv(cMoedaFat, (cQryRes2)->NTV_CMOEDA, 1000, "1", dTEmit , "", cContrato, cFil )

			If !Empty(aResult)
				aadd(aret, { (cQryRes2)->NTV_CMOEDA, aResult[2], aResult[3] } )
			End
		EndIf

		(cQryRes2)->(dbSkip())

	End
	(cQryRes2)->( dbCloseArea() )
	RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTDP
Retorna as moedas com a cotação atual das despesas do período

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COTDP(cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat, dTEmit )
	Local aRet      := {}
	Local aArea     := GetArea()
	Local cCmd2     := ''
	Local cQryRes2  := GetNextAlias()
	Local aResult   := {}
	Local cEscr     := ''
	Local cFil      := ''
	Local cJuncao   := ''

	cJuncao := JurGetDados('NW3',2,xFilial('NW3')+cContrato,'NW3_CJCONT' )
	If Empty(cJuncao)
		cEscr := JurGetDados('NT0',1,xFilial('NT0')+cContrato,'NT0_CESCR')
	Else
		cEscr := JurGetDados('NW2',1,xFilial('NW2')+cJuncao,'NW2_CESCR')
	EndIf
	cFil    := JurGetDados('NS7',1,xFilial('NS7')+cEscr,'NS7_CFILIA' )


	cCmd2     := "SELECT DISTINCT NVY.NVY_CMOEDA "
	cCmd2     +=		" FROM "+ RetSqlName( 'NVY' ) + " NVY "
	cCmd2     += 		" WHERE NVY.D_E_L_E_T_ = ' ' "
	cCmd2     += 		  " AND NVY.NVY_FILIAL = '"+ xFilial("NVY") +"' "
	cCmd2     += 		  " AND NVY.NVY_SITUAC = '1' "
	cCmd2     += 		  " AND NVY.NVY_CPREFT = ''  "
	cCmd2     += 		  " AND NVY.NVY_CCLIEN = '"+cCliente +"' "
	cCmd2     += 		  " AND NVY.NVY_CLOJA  = '"+cLoja + "' "
	cCmd2     += 		  " AND NVY.NVY_DATA BETWEEN '"+dtos(dDataIni) +"' AND '"+dtos(dDataFim) +"' "
	cCmd2     += 		  " AND NVY.NVY_CCASO IN (SELECT NUT.NUT_CCASO "
	cCmd2     += 									" FROM "+ RetSqlName( 'NUT' ) + " NUT "
	cCmd2     += 									" WHERE NUT.D_E_L_E_T_ = ' ' "
	cCmd2     += 									  " AND NUT.NUT_FILIAL = '"+ xFilial("NUT") +"' "
	cCmd2     += 									  " AND NUT.NUT_CCLIEN = NVY.NVY_CCLIEN "
	cCmd2     += 									  " AND NUT.NUT_CLOJA  = NVY.NVY_CLOJA "
	cCmd2     += 									  " AND NUT.NUT_CCONTR =  '"+cContrato + "') "

	cCmd2 := ChangeQuery(cCmd2, .F.)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)
	(cQryRes2)->(dbgoTop())

	While !(cQryRes2)->(EOF())

		IF cMoedaFat <> (cQryRes2)->NVY_CMOEDA	//Moeda das Despeas diferente da fatura
			aResult:= JA201FConv(cMoedaFat, (cQryRes2)->NVY_CMOEDA , 1000, "1", dTEmit , "", cContrato, cFil )

			If !Empty(aResult)
				aadd(aret, { (cQryRes2)->NVY_CMOEDA, aResult[2], aResult[3] } )
			End
		EndIf

		(cQryRes2)->(dbSkip())

	End
	(cQryRes2)->( dbCloseArea() )
	RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTTB
Retorna as moedas com a cotação atual dos tabelados do período

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COTTB(cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat, dTEmit )
	Local aRet  := {}
	Local aArea     := GetArea()
	Local cCmd2     := ''
	Local cQryRes2  := GetNextAlias()
	Local aResult := {}
	Local cEscr     := ''
	Local cFil      := ''
	Local cJuncao   := ''

	cJuncao := JurGetDados('NW3',2,xFilial('NW3')+cContrato,'NW3_CJCONT' )
	If Empty(cJuncao)
		cEscr := JurGetDados('NT0',1,xFilial('NT0')+cContrato,'NT0_CESCR')
	Else
		cEscr := JurGetDados('NW2',1,xFilial('NW2')+cJuncao,'NW2_CESCR')
	EndIf
	cFil    := JurGetDados('NS7',1,xFilial('NS7')+cEscr,'NS7_CFILIA' )


	cCmd2     := "SELECT DISTINCT NV4.NV4_CMOEH, NV4.NV4_CMOED "
	cCmd2     += 		" FROM "+ RetSqlName( 'NV4' ) + " NV4 "
	cCmd2     += 		" WHERE NV4.D_E_L_E_T_ = ' ' "
	cCmd2     += 		  " AND NV4.NV4_FILIAL = '"+ xFilial("NV4") +"' "
	cCmd2     += 		  " AND NV4.NV4_SITUAC = '1' "
	cCmd2     += 		  " AND NV4.NV4_CPREFT = '' "
	cCmd2     += 		  " AND NV4.NV4_CCLIEN = '"+cCliente +"' "
	cCmd2     += 		  " AND NV4.NV4_CLOJA  = '"+cLoja + "' "
	cCmd2     += 		  " AND NV4.NV4_DTLANC BETWEEN '"+dtos(dDataIni) +"' AND '"+dtos(dDataFim) +"' "
	cCmd2     += 		  " AND NV4.NV4_CCASO IN (SELECT NUT.NUT_CCASO "
	cCmd2     += 									" FROM "+ RetSqlName( 'NUT' ) + " NUT "
	cCmd2     += 									" WHERE NUT.D_E_L_E_T_ = ' ' "
	cCmd2     += 									" AND NUT.NUT_FILIAL = '"+ xFilial("NUT") +"' "
	cCmd2     += 									" AND NUT.NUT_CCLIEN = NV4.NV4_CCLIEN "
	cCmd2     += 									" AND NUT.NUT_CLOJA  = NV4.NV4_CLOJA "
	cCmd2     += 									" AND NUT.NUT_CCONTR =  '"+cContrato + "') "

	cCmd2 := ChangeQuery(cCmd2, .F.)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)
	(cQryRes2)->(dbgoTop())

	While !(cQryRes2)->(EOF())

		IF (cMoedaFat <> (cQryRes2)->NV4_CMOEH) .AND. (aScan( aret, { |aX| aX[1] == (cQryRes2)->NV4_CMOEH } ) == 0)	//Moeda das Despeas diferente da fatura
		    aResult:= JA201FConv(cMoedaFat, (cQryRes2)->NV4_CMOEH, 1000, "1", dTEmit, "", cContrato, cFil )

			If !Empty(aResult)
				aadd(aret, { (cQryRes2)->NV4_CMOEH, aResult[2], aResult[3] } )
			End

		EndIf

		IF (cMoedaFat <> (cQryRes2)->NV4_CMOED) .AND. (aScan( aret, { |aX| aX[1] == (cQryRes2)->NV4_CMOED } ) == 0)	//Moeda das Despeas diferente da fatura
			aResult:= JA201FConv(cMoedaFat, (cQryRes2)->NV4_CMOED, 1000, "1", dTEmit, "", cContrato, cFil )

			If !Empty(aResult)
				aadd(aret, { (cQryRes2)->NV4_CMOED, aResult[2], aResult[3] } )
			End

		EndIf

		(cQryRes2)->(dbSkip())

	End
	(cQryRes2)->( dbCloseArea() )
	RestArea( aArea )
Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTTB
Retorna as moedas com a cotação atual dos tabelados do período

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COTLC(cFila, lTs, lDesp, lTab, cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat )
	Local aResult 	:= {}
	Local aArea   	:= GetArea()
	Local dDtEmit   := CToD( '  /  /  ' )
	Local u203G

	If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
		If u203G[2] == .T.
			dDtEmit := u203G[1]
		EndIf
	Else
		dDtEmit := u203G
	EndIf

	If lTs
		aResult := JA203COTTS( cContrato, cCliente, cLoja, ;
		                       dDataIni, dDataFim, cMoedaFat, dDtEmit )
	    if !Empty(aResult)
			JA203INNX6(cFila, aResult )
		EndIf
	EndIf

	If lDesp
		aResult := JA203COTDP( cContrato, cCliente, cLoja, ;
		                       dDataIni, dDataFim, cMoedaFat, dDtEmit )
		if !Empty(aResult)
			JA203INNX6(cFila, aResult )
		EndIf
	EndIf

	If lTab
		aResult := JA203COTTB( cContrato, cCliente, cLoja, ;
		                       dDataIni, dDataFim, cMoedaFat, dDtEmit )
		if !Empty(aResult)
			JA203INNX6(cFila, aResult )
		EndIf
	EndIf

	RestArea( aArea )
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COTTB
Retorna as moedas com a cotação atual dos tabelados do período

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203INNX6(cFila, aCotac, cOrigem )
	Local ni 			:= 0
	Local aArea     	:= GetArea()
	Local oModel        := Nil
	Local oModelNX6		:= Nil
	Local nposMOEDA     := 0
	Local lmoeda		:= .F.
	Local nY 			:= 0
    Local nSavLine   	:= 0

    Default cOrigem 	:= "2"

	For ni := 1 to len(aCotac)
		if !(FWModelActive(,.T.) == NIL)
			oModel := FWModelActive(,.T.)
			If oModel:lActivate
				lUsaModel := .T.
			Else
				lUsaModel := .F.
			EndIf
		Else
			lUsaModel := .F.
		EndIf

		If !lUsaModel
			NX6->( dbSetOrder( 1 ) )
			If !( NX6->( dbSeek(xFilial('NX6')+ cFila+ aCotac[ni][1] ) ) ) //se não incluiu, inclui
				RecLock("NX6", .T.)
				NX6->NX6_FILIAL := xFilial('NX6')
				NX6->NX6_CFILA  := cFila
				NX6->NX6_CMOEDA := aCotac[ni][1]
				NX6->NX6_COTAC1 := aCotac[ni][2]
				NX6->NX6_ORIGEM := cOrigem
				NX6->(MsUnLock())
				NX6->(DbCommit())

			  	If __lSX8
					ConfirmSX8()
			 	EndIf

			EndIf
		Else
			oModelNX6 := oModel:GetModel():GetModel("NX6DETAIL")
			nposMOEDA := GdFieldPos('NX6_CMOEDA', oModelNX6:aHeader)
			aStruct	  := oModelNX6:aCols

			For nY := 1 To oModelNX6:GetQtdLine()
				oModelNX6:GoLine(nY)
	   			If oModelNX6:GetValue("NX6_CMOEDA", nY) == aCotac[ni][1] .and. !oModelNX6:IsDeleted()
	   		 		lMoeda	:= .T.
	   		 		Exit
	    		EndIF
	   		Next nY

			If !lMoeda
				nSavLine   := oModelNX6:GetLine()
				If !JMdlNewLine(oModelNX6)
					oModelNX6:AddLine(.T.)
				EndIf
				oModelNX6:LoadValue('NX6_CFILA' , cFila )
				oModelNX6:LoadValue('NX6_CMOEDA', aCotac[ni][1] )
				oModelNX6:LoadValue('NX6_DMOEDA', JurGetDados('CTO',1,xFilial('CT0')+aCotac[ni][1],'CTO_SIMB' ) )
				oModelNX6:LoadValue('NX6_COTAC1', aCotac[ni][2] )
				oModelNX6:LoadValue('NX6_ORIGEM', "1" )
		    	oModelNX6:GoLine( nSavLine )
		    EndIf
		EndIf

	End
	RestArea( aArea )
Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} JA203DTREF
Retorna as moedas com a cotação atual dos tabelados do período

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203DTREF( cCampo )
	Local lRet        := .T.
	Local cFila       := NX5->NX5_COD
	Local lTs         := (NX5->NX5_TS  == '1')
	Local lDesp       := (NX5->NX5_DES == '1')
	Local lTab        := (NX5->NX5_TAB == '1')
	Local cContrato   := NX5->NX5_CCONTR
	Local cCliente    := NX5->NX5_CCLIEN
	Local cLoja       := NX5->NX5_CLOJA
	Local cMoedaFat   := NX5->NX5_CMOEFT
	Local dDataIni
	Local dDataFim

	IF Empty(NX5->NX5_CPREFT)
		if (cCampo == 'NX5_DREFIH' .OR. cCampo == 'NX5_DREFFH') .AND. lTs
			dDataIni := M->NX5_DREFIH
			dDataFim := M->NX5_DREFFH
			if dDataIni < dDataFim
				lRet := .F.
				JurMsgErro(STR0067) //"A Data Final deve ser maior do que a Final"
			Else
				JA203COTLC(cFila, lTs, .F., .F., cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat )
			EndIf
		EndIf

		IF (cCampo == 'NX5_DREFID' .OR. cCampo == 'NX5_DREFFD' ) .AND. lDesp
			dDataIni := M->NX5_DREFID
			dDataFim := M->NX5_DREFFD
			if dDataIni < dDataFim
				lRet := .F.
				JurMsgErro(STR0067) //"A Data Final deve ser maior do que a Final"
			Else
				JA203COTLC(cFila, .F., lDesp, .F., cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat )
			EndIf
		EndIf

		if (cCampo == 'NX5_DREFIT' .OR. cCampo == 'NX5_DREFFT') .AND. lTab
			dDataIni := M->NX5_DREFIT
			dDataFim := M->NX5_DREFFT
			if dDataIni < dDataFim
				lRet := .F.
				JurMsgErro(STR0067) //"A Data Final deve ser maior do que a Final"
			Else
				JA203COTLC(cFila, .F., .F., lTab, cContrato, cCliente, cLoja, dDataIni, dDataFim, cMoedaFat )
			EndIf
		EndIf

	Else
		lRet := .F.
		JurMsgErro(STR0054) //"Não é possível alterar a Referência de Pré-Fatura"
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203DLNX5
Limpa a Fila de Geração de Faturas do usuário conectado

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203DLNX5()
	Local aArea     := GetArea()
	Local cCmd2     := ''
	Local cQryRes2  := GetNextAlias()

	cCmd2 := " SELECT NX5.R_E_C_N_O_  NX5RECNO "
	cCmd2 +=   " FROM "+ RetSqlName( 'NX5' ) + " NX5 "
	cCmd2 +=   " WHERE NX5.D_E_L_E_T_ = ' ' "
	cCmd2 +=     " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
	cCmd2 +=     " AND NX5.NX5_CODUSR = '"+ __CUSERID +"' "

	cCmd2 := ChangeQuery(cCmd2, .F.)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)
	(cQryRes2)->(DbgoTop())

	If !(cQryRes2)->(EOF())
		While !(cQryRes2)->(EOF())
			NX5->(DbGoto((cQryRes2)->NX5RECNO))
			JA203Apag()
			(cQryRes2)->(dbSkip())
		EndDo
	EndIf

	(cQryRes2)->( dbCloseArea() )

	RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203VLDIN
Valida se a pré-fatura, parcela adicional ou fixa
 pode ser incluída na fila de geração de faturas

@Param @cCodigo - código do item da Fial
				@cTipo - tipo do Item: 'PF' - Pré-Fatura
				                       'FX' - Fixo
				                       'FA' - Fatura Adicional

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203VLDIN( cContr, cCodigo, cTipo, cMarca )
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNUH  := NUH->( GetArea() )
Local cCliente  := ''
Local cLoja     := ''
Local cCaso     := ''
Local cEscrit   := ''
Local cMoeda    := ''
Local cEmiteF   := ''
Local cParcela  := ''
Local cCmd2     := ''
Local cCmd3     := ''
Local cQryRes2  := GetNextAlias()
Local cQryRes3  := GetNextAlias()
Local cCodJunc  := ''
Local aCliente  := {}
Local nPercenNX0
Local nValorH
Local nValorDesc
Local nValorD
Local nNX0VLRHFA
Local nNX0VLRDFA
Local cContrato	:= ""

	DO Case
		Case cTipo == 'PF'
			cEscrit  := JurGetDados('NX0',1,xFilial('NX0')+cCodigo, 'NX0_CESCR')
			cMoeda   := JurGetDados('NX0',1,xFilial('NX0')+cCodigo, 'NX0_CMOEDA')
			cCodJunc := JurGetDados('NX0',1,xFilial('NX0')+cCodigo, 'NX0_CJCONT')
			cCliente  := JurGetDados('NT0',1,xFilial('NT0')+cContr, 'NT0_CCLIEN')
			cLoja     := JurGetDados('NT0',1,xFilial('NT0')+cContr, 'NT0_CLOJA')
			nPercenNX0 := JurGetDados('NX0',1,xFilial('NX0')+cCodigo,'NX0_PERFAT')

			If nPercenNX0 > 0 .And. nPercenNX0 < 100
				nValorH    := JurGetDados('NX0',1,xFilial('NX0')+cCodigo,'NX0_VLFATH')
				nValorDesc := JurGetDados('NX0',1,xFilial('NX0')+cCodigo,'NX0_DESCON')
				nValorD		 := JurGetDados('NX0',1,xFilial('NX0')+cCodigo,'NX0_VLFATD')
				nNX0VLRHFA := JurGetDados('NX0',1,xFilial('NX0')+cCodigo,'NX0_VLRHFA')
				nNX0VLRDFA := JurGetDados('NX0',1,xFilial('NX0')+cCodigo,'NX0_VLRDFA')

				If !( ((nValorH-nValorDesc) * (0.01 * nPercenNX0)) == nNX0VLRHFA .And. ((nValorD) * (0.01 * nPercenNX0)) == nNX0VLRDFA )
					lRet := .F.
					JurMsgErro(STR0151+"(Cod: "+AllTRim(cCodigo)+")") // "Valores da fatura cancelada foram alterados. Verifique!"
				EndIF
			EndIF
			cStrTipo := STR0055 //"Pré-Fatura"

			If lRet
			  lRet :=J203VldCasRev(cCodigo)
			EndIf

			If lRet
				lRet := J203CanMin(cCodigo)
			EndIf

		Case cTipo == 'FA'
			cEscrit   := JurGetDados('NVV',1,xFilial('NVV')+cCodigo, 'NVV_CESCR')
			cMoeda    := JurGetDados('NVV',1,xFilial('NVV')+cCodigo, 'NVV_CMOE3')
			cParcela  := JurGetDados('NVV',1,xFilial('NVV')+cCodigo, 'NVV_PARC')
			cCliente  := JurGetDados('NVV',1,xFilial('NVV')+cCodigo, 'NVV_CCLIEN')
			cLoja     := JurGetDados('NVV',1,xFilial('NVV')+cCodigo, 'NVV_CLOJA')
			cStrTipo  := STR0057 //"Fatura Adicional"
		Case cTipo == 'FX'
			cEscrit   := JurGetDados('NT0',1,xFilial('NT0')+cContr,  'NT0_CESCR')
			cMoeda    := JurGetDados('NT0',1,xFilial('NT0')+cContr,  'NT0_CMOEF')
			cParcela  := JurGetDados('NT1',1,xFilial('NT1')+cCodigo, 'NT1_PARC')
			cCliente  := JurGetDados('NT0',1,xFilial('NT0')+cContr,  'NT0_CCLIEN')
			cLoja     := JurGetDados('NT0',1,xFilial('NT0')+cContr,  'NT0_CLOJA')
			cStrTipo  := STR0056 // "Fixo"
		OtherWise
			lRet := .F.
			cMsg := STR0068 //"Tipo Inválido"
			JurMsgErro( cMsg )
	EndCase

	if lRet

		//Validar Escritório Emite Fat - NS7
		cEmiteF   := JurGetDados('NS7',1, xFilial('NS7')+cEscrit + cMoeda, 'NS7_EMITEF' )

		if cEmiteF == '2'
			lRet := .F.
			cMsg := STR0069 +  CRLF // "O escritório não permite a emissão de Faturas:"
			cMsg := cMsg + STR0070 + " ( " + cStrTipo + "): " + cEscrit + " - " + cCodigo + CRLF  //"Escritório - Código ( tipo do cod) "
			JurMsgErro( cMsg )
		EndIf

		if lRet
			//Validar Moeda bloqueada - NTN
			dbSelectArea( 'NTN' )
			NTN->(dbSetOrder( 4 ))
			If NTN->(dbSeek( xFilial('NTN')+cEscrit + cMoeda ))
				lRet := .F.
				cMsg := STR0071 +  CRLF // "O escritório não permite a emissão de Faturas:"
				cMsg := cMsg + STR0072 + " ( " + cStrTipo + "): " + cEscrit + " - " + cCodigo + CRLF  //"Moeda - Código ( tipo do cod): "
				JurMsgErro( cMsg )
			EndIf
		EndIf
        /*
		if lRet
			//Validar conta bloqueada - SA6
			lRet := !(JurGetDados('SA6',1,xFilial('SA6')+cBanco + cAgencia + cConta, 'A6_BLOCKED')	== '1')
			if !lRet
				cMsg := STR0103 +  CRLF // "A conta corrente está Inativa e não pode ser usada para Faturamento:"
				cMsg := cMsg + STR0104 + " ( " + cStrTipo + "): " + cBanco + ' / '+ cAgencia + ' / ' + cConta + " - " + cCodigo + CRLF  //	"Banco / Agência / Conta + Código"
				JurMsgErro( cMsg )
			EndIf
		EndIf

		*/

		if lRet .And. cTipo == 'FX'

				cCmd3 := "SELECT COUNT(NUT_CCONTR) QUANT "
				cCmd3 +=   " FROM "+ RetSqlName( 'NUT' ) + " NUT "
				cCmd3 +=   " WHERE NUT.D_E_L_E_T_ = ' ' "
				cCmd3 +=     " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' "
				cCmd3 +=     " AND NUT.NUT_CCONTR = '" + cContr + "' "

				cCmd3 := ChangeQuery(cCmd3, .F.)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd3),cQryRes3,.T.,.T.)

				While !(cQryRes3)->( EOF() )
					If (cQryRes3)->QUANT = 0
					  lRet := .F.
					  JurMsgErro( STR0188 ) //Não existe caso para este contrato. Verifique.
					EndIf
					(cQryRes3)->( dbSkip() )
				End
				(cQryRes3)->( dbCloseArea() )

		EndIf


		If cTipo == 'PF'

			cCmd2 := "SELECT NXG.NXG_CLIPG, NXG.NXG_LOJAPG " + CRLF
			cCmd2 += 	" FROM " +RetSqlName( 'NXG' )+ " NXG " + CRLF
			cCmd2 += 	" WHERE NXG.NXG_FILIAL = '"+ xFilial("NXG") +"' " + CRLF
			cCmd2 +=    " AND NXG.NXG_CPREFT  = '" +cCodigo+ "'" + CRLF
			cCmd2 += 	" AND NXG.D_E_L_E_T_ = ' ' " + CRLF

			aCliente := JurSQL(cCmd2, {"NXG_CLIPG", "NXG_LOJAPG"})

			lRet := J203ValEnd(aCliente)

		EndIf


		//Verificar Parcelas Ateriores
		if lRet .AND. !(cTipo == 'PF')
			if cTipo == 'FA'
				cCmd2 := "SELECT MIN( NVV.NVV_COD ) COD, MIN( NVV.NVV_PARC ) PARC"
				cCmd2 += 		" FROM "+ RetSqlName( 'NVV' ) + " NVV "
				cCmd2 += 		" WHERE NVV.D_E_L_E_T_ = ' ' "
				cCmd2 += 		  " AND NVV.NVV_FILIAL = '" + xFilial("NVV") + "' "
				cCmd2 += 		  " AND NVV.NVV_PARC <> '' "
				cCmd2 += 		  " AND NVV.NVV_CCLIEN = '" + cCliente + "' "
				cCmd2 += 		  " AND NVV.NVV_CLOJA  = '" + cLoja + "' "
				cCmd2 += 		  " AND NVV.NVV_OK <> '" + cMarca + "' "
				cCmd2 += 		  " AND NVV.NVV_SITUAC = '1' "
				cCmd2 += 		  " AND NOT EXISTS ( SELECT NX5.R_E_C_N_O_ "
				cCmd2 += 								" FROM "+ RetSqlName( 'NX5' ) + "  NX5 "
				cCmd2 += 								" WHERE NX5.D_E_L_E_T_ = ' ' "
				cCmd2 += 								  " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
				cCmd2 += 								  " AND NX5.NX5_CFATAD = NVV.NVV_COD "
				cCmd2 += 						  " ) "

			ElseIf cTipo == 'FX'
				cCmd2 := "SELECT MIN(NT1.NT1_SEQUEN ) COD, MIN(NT1.NT1_PARC ) PARC "
				cCmd2 += 		" FROM "+ RetSqlName( 'NT1' ) + " NT1 "
				cCmd2 += 		" WHERE NT1.D_E_L_E_T_ = ' ' "
				cCmd2 += 		  " AND NT1.NT1_FILIAL = '" + xFilial("NT1") + "' "
				cCmd2 += 		  " AND NT1.NT1_PARC > '' "
				cCmd2 += 		  " AND NT1.NT1_SITUAC = '1' "
				cCmd2 += 		  " AND NT1.NT1_CCONTR = '" + cContr + "' "
				cCmd2 += 		  " AND NT1.NT1_OK <> '" + cMarca + "' "
				cCmd2 += 		  " AND NOT EXISTS ( SELECT NX5.R_E_C_N_O_ "
				cCmd2 += 							" FROM "+ RetSqlName( 'NX5' ) + "  NX5 "
				cCmd2 += 							" WHERE NX5.D_E_L_E_T_ = ' ' "
				cCmd2 += 							  " AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
				cCmd2 += 							  " AND NX5.NX5_CFIXO = NT1.NT1_SEQUEN "
				cCmd2 += 						  " ) "

			EndIf

			cCmd2 := ChangeQuery(cCmd2, .F.)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)

			If !Empty( (cQryRes2)->PARC) .AND. (cQryRes2)->PARC < cParcela
				cMsg := STR0076 +  CRLF // "Existe Parcelas anteriores não faturadas, deseja incluir a parcela abaixo na fila assim mesmo?"
				If cTipo == 'FA'
					cContrato := JurGetDados("NVV",	1,	xFilial("NVV")+(cQryRes2)->COD+(cQryRes2)->PARC,	"NVV_CCONTR")

					cMsg := cMsg + STR0075 + "( " + cStrTipo + " ): " + cContrato + ' - ' + (cQryRes2)->COD + CRLF  //"Parcela - Código ( tipo do cod): xxxx - yyyy "
				Else
			If cTipo == 'FX'
						cContrato := JurGetDados("NT1",	1,	xFilial("NT1")+(cQryRes2)->COD+(cQryRes2)->PARC,	"NT1_CCONTR")

						cMsg := cMsg + STR0075 + "( " + cStrTipo + " ): " + cContrato + ' - ' + (cQryRes2)->COD + CRLF  //"Parcela - Código ( tipo do cod): xxxx - yyyy "
					Else
						cMsg := cMsg + STR0200 + "( " + cStrTipo + " ): " + cCliente + ' - ' + cLoja + ' - ' + cCaso + ' - ' + (cQryRes2)->COD + CRLF  // Cód. Cliente - Cód. Loja - Cód. Caso - Parcela
					EndIf
				EndIf
				If ExistBlock('J203PARC')
					lRet := ExecBlock('J203PARC',.F.,.F.,{ cTipo, (cQryRes2)->COD, (cQryRes2)->PARC } )
				EndIf
				If !lRet
					lRet := ApMsgYesNo( cMsg  ) //"Existe Parcelas anteriores não faturadas, deseja incluir a parcela abaixo na fila assim mesmo?"
				EndIf
			EndIf
			(cQryRes2)->( dbCloseArea() )

		EndIf
	EndIf

	RestArea(aAreaNUH)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203INEND
Abre a tela para completar o endereço do cliente.

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203INEND(cClien, cLoja)
Local lRet := .F.
Local aArea := GetArea()
Local oDlg
Local cA1END    := CriaVar( 'A1_END', .F. )
Local cA1EST    := CriaVar( 'A1_EST', .F. )
Local cA1CEP    := CriaVar( 'A1_CEP', .F. )
Local cA1PAIS   := CriaVar( 'A1_PAIS', .F. )
Local cA1CGC    := CriaVar( 'A1_CGC', .F. )
Local cA1TIPO   := CriaVar( 'A1_TIPO', .F. )
Local cA1NOME   := CriaVar( 'A1_NOME', .F. )
Local cNUHENDI  := CriaVar( 'NUH_ENDI', .F. )
Local cA1Pessoa := CriaVar( 'A1_PESSOA', .F. )
Local oGetEnd, oGetEst, oGetPai, oGetCEP, oGetCGC, oGetCli, oGetLoja, oGetNome
Private A1_COD := ""
Private A1_LOJA := ""

	dbSelectArea('SA1')
	SA1->( dbSetOrder(1) )
	If SA1->( dbSeek(xFilial("SA1") + cClien + cLoja	) )
		NUH->( dbSetOrder(1) )
		NUH->( dbSeek(xFilial("NUH") + cClien + cLoja	) )

		cA1END    := SA1->A1_END
		cA1EST    := SA1->A1_EST
		cA1PAIS   := SA1->A1_PAIS
		cA1CEP    := SA1->A1_CEP
		cA1CGC    := SA1->A1_CGC
		cA1NOME   := SA1->A1_NOME
		cA1TIPO   := SA1->A1_TIPO
		cA1Pessoa := SA1->A1_PESSOA
		cNUHENDI  := NUH->NUH_ENDI

		DEFINE MSDIALOG oDlg TITLE STR0078 FROM 300,300 TO 650,620  PIXEL //"Completar Endereço"

		@ 005,005 Say STR0121 Size 030,008 PIXEL OF oDlg //Cliente
		@ 013,005 MsGet oGetCli Var cClien When .F. Size 030,009 PIXEL OF oDlg

		@ 005,060 Say STR0122 Size 030,008 PIXEL OF oDlg //Loja
		@ 013,060 MsGet oGetLoja Var cLoja When .F. Size 020,009 PIXEL OF oDlg

		@ 025,005 Say STR0123 Size 030,008 PIXEL OF oDlg //Razão Social
		@ 033,005 MsGet oGetNome Var cA1NOME When .F. Size 150,009 PIXEL OF oDlg


		@ 045,005 Say alltrim(RETTITLE('A1_END')) Size 030,008 PIXEL OF oDlg //"Endereço"
		@ 053,005 MsGet oGetEnd Var cA1END When Empty(cA1END).or.Empty(SA1->A1_END)  Size 150,009 PIXEL OF oDlg

		@ 065,005 Say alltrim(RETTITLE('A1_EST') ) Size 030,008 PIXEL OF oDlg //"Estado"
		@ 073,005 MsGet oGetEst Var cA1EST  When Empty(cA1EST).or.Empty(SA1->A1_EST) Valid  (Empty(cA1EST) .Or. ExistCpo('SX5','12'+ cA1EST)) F3 '12'  HasButton Size 030,009 PIXEL OF oDlg

		@ 065,060 Say alltrim(RETTITLE('A1_PAIS')) Size 030,008  PIXEL OF oDlg //"País"
		@ 073,060 MsGet oGetPai Var cA1PAIS When Empty(cA1PAIS).or.Empty(SA1->A1_PAIS) Valid (Empty(cA1PAIS) .Or. ExistCPO('SYA', cA1PAIS)) F3 'SYA' HasButton Size 030,009 PIXEL OF oDlg

		@ 085,005 Say alltrim(RETTITLE('A1_CEP')) Size 040,008  PIXEL OF oDlg //"CEP"
		@ 093,005 MsGet oGetCEP Var cA1CEP When Empty(cA1CEP).or.Empty(SA1->A1_CEP) Picture '@R 99999-999' Size 040,009 PIXEL OF oDlg

		@ 085,060 Say alltrim(RETTITLE('A1_CGC')) Size 060,008  PIXEL OF oDlg //"CGC"
		@ 093,060 MSGet oGetCGC Var cA1CGC When Empty(cA1CGC).or.Empty(SA1->A1_CGC) .or. !J203TpPess(cA1Pessoa,cA1CGC,.F.);
		HasButton Picture '@R 99.999.999/9999-99' Size 060,009 PIXEL OF oDlg

		oGetCGC:PictVar := PicPes(SA1->A1_PESSOA)

		@ 105,005 Say alltrim(RETTITLE('NUH_ENDI')) Size 030,008 PIXEL OF oDlg //"Endereço Internac"
		@ 113,005 Get oGetEndI  Var cNUHENDI When Empty(cNUHENDI) Memo  Size 150,039 PIXEL OF oDlg

		If cA1TIPO == 'X'
			oGetEndI:Enable()
			oGetEnd:Disable()
			oGetEst:Disable()
			oGetPai:Disable()
			oGetCEP:Disable()
			oGetCGC:Disable()
		Else
			oGetEndI:Disable()
			oGetEnd:Enable()
			oGetEst:Enable()
			oGetPai:Enable()
			oGetCEP:Enable()
			oGetCGC:Enable()
		EndIf

		@ 160,080 Button STR0192 Size 037,012 PIXEL OF oDlg  ;
			        Action ( lRet := J203GRVCPO(cClien, cLoja, cA1TIPO,cNUHENDI,cA1END,cA1EST,cA1CEP,cA1PAIS,cA1CGC,cA1Pessoa) ,;
		                     								Iif(lRet, oDlg:End(), ) ) //"Ok"

		@ 160,120 Button STR0084 Size 037,012 PIXEL OF oDlg  Action  (lRet := .F. , oDlg:End()) //"Cancelar"

		ACTIVATE MSDIALOG oDlg CENTERED


	Else
		lRet := .F.
		JurMsgErro( STR0087 + " ('" + cClien +" / " + cLoja + " ) ") //"Cliente / Loja Inválidos:"
	EndIf

	restArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203TpPess()
Rotina para Validar se o CNPJ/CPF condiz com o tipo de pesssoa

@Params 	cTipPes 	Condição de pagamento
			cCNPJ		CNPJ/CPF
			lExibe		Exibe Mesagem de erro

@author Luciano Pereira dos Santos
@since 21/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203TpPess(cTipPes,cCNPJ,lExibe)
Local lRet	:= .T.

If cTipPes == "F" .AND. !(Len(AllTrim(cCNPJ))==11)
	lRet := .F.
ElseIf cTipPes == "J" .AND. !(Len(AllTrim(cCNPJ))==14)
	lRet := .F.
EndIf

If lRet
	lRet := CGC(cCNPJ,,lExibe)
Else
	If lExibe
		lRet := A030CGC(cTipPes, cCNPJ)
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203GRVCPO
Grava os campos da tela de correção de endereço

@author David G. Fernandes
@since 24/02/12
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function J203GRVCPO(cClien, cLoja, cA1TIPO,cNUHENDI,cA1END,cA1EST,cA1CEP,cA1PAIS,cA1CGC,cA1Pessoa)
Local lRet 		:= .T.
Local aArea 	:= GetArea()
Local aAreaSA1 	:= SA1->(GetArea())
Local aAreaNUH 	:= NUH->(GetArea())

If (cA1TIPO =='X' .AND. Empty( cNUHENDI ))
	JurMsgErro(STR0085 + " - " + alltrim(RETTITLE('NUH_ENDI')) + " ('NUH_ENDI')", STR0085 )  //"Campo obrigatório"
	lRet := .F.

ElseIf (cA1TIPO != 'X')

	If Empty(cA1END)
		JurMsgErro(STR0085 + " - " + alltrim(RETTITLE('A1_END')) + " ('A1_END')", STR0085 )  //"Campo obrigatório"
		lRet := .F.
	EndIf

	If lRet .and. Empty(cA1EST)
		JurMsgErro( STR0085 + " - " + alltrim(RETTITLE('A1_EST') ) + "( A1_EST)" , STR0085 ) //"Campo obrigatório"
		lRet := .F.
	EndIf

	If lRet .and. Empty(cA1PAIS)
		JurMsgErro( STR0085 + " - " + alltrim(RETTITLE('A1_PAIS')) + " (A1_PAIS)", STR0085 ) //"Campo obrigatório"
		lRet := .F.
	EndIf

	If lRet .and. Empty(cA1CEP)
		JurMsgErro( STR0085  + " - " +  alltrim(RETTITLE('A1_CEP')) + " (A1_CEP)", STR0085) //"Campo obrigatório"
		lRet := .F.
	EndIf

	If lRet
		If Empty(cA1CGC)
			JurMsgErro( STR0085 + " - " + alltrim(RETTITLE('A1_CGC')) + " (A1_CGC)", STR0085 ) //"Campo obrigatório"
			lRet := .F.
	    Else
	        lRet := J203TpPess(cA1Pessoa,cA1CGC,.T.)
	    EndIf
	EndIf

EndIf

If lRet
	If cA1TIPO =='X'
		dbSelectArea('NUH')
		NUH->( dbSetOrder(1) )
		If NUH->( dbSeek(xFilial("NUH") + cClien + cLoja	) )
			Reclock('NUH',.F.)
			NUH->NUH_ENDI  := cNUHENDI
			NUH->(MsUnLock())
			NUH->(DbCommit())
		EndIf
	Else
		dbSelectArea('SA1')
		SA1->( dbSetOrder(1) )
		If SA1->( dbSeek(xFilial("SA1") + cClien + cLoja	) )
			Reclock('SA1',.F.)
			SA1->A1_END    := cA1END
			SA1->A1_EST    := cA1EST
			SA1->A1_CEP    := cA1CEP
			SA1->A1_PAIS   := cA1PAIS
			SA1->A1_CGC    := cA1CGC
			SA1->(MsUnLock())
			SA1->(DbCommit())
		EndIf
	EndIf
	//Grava na fila de sincronização
	If lJ170GRAVA
		J170GRAVA("SA1", xFilial("SA1") + cClien + cLoja, "4")
	EndIf
EndIf

RestArea( aArea )
RestArea( aAreaSA1 )
RestArea( aAreaNUH )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203HABCPO
Habilita os campos conforme o tipo de da fatura

@author David G. Fernandes
@since 08/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203HABCPO(cCampos)
Local lRet := .F.

cCampos := AllTrim(cCampos)

Do case
	Case cCampos $ "NX5_DREFIH|NX5_DREFFH|NX5_DREFID|NX5_DREFFD|NX5_DREFIT|NX5_DREFFT"
		lRet := !Empty(NX5->NX5_CEXITO)

	Case cCampos == "NX5_VLFATD"
		lRet := .F.

	Case cCampos == "NX5_CALDIS"
		lRet := !Empty(NX5->NX5_VLFATH)

	Case cCampos == "NX5_DESCH"
		lRet := Empty(NX5->NX5_ACRESH) .And. Empty(NX5->NX5_PACREH) .and. Empty(NX5->NX5_CPREFT)

	Case cCampos == "NX5_PDESCH"
		lRet := Empty(NX5->NX5_ACRESH) .And. Empty(NX5->NX5_PACREH) .and. Empty(NX5->NX5_CPREFT)

	Case cCampos == "NX5_ACRESH"
		lRet := .F.

	Case cCampos == "NX5_PACREH"
		lRet := .F.

	OtherWise
		lRet := .F.
EndCase

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J203VENCLI
Retorna a data de vencimento do cliente

@Params 	cCond 	Condição de pagamento
			cMoeda  Código da Moeda da Fatura
			dParc	Data da Parcela

@author David G. Fernandes
@since 08/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203VENCLI(cCond, cMoeda, dParc)
Local cDataAgend := SuperGetMv('MV_JDTAGEN',,.F.)
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,01)
Local nQdtDiaInt := SuperGetMv('MV_JVENINT',,30)
Local nQdtDiaNac := SuperGetMv('MV_JVENNAC',,30)
Local cCndPgInt  := SuperGetMv('MV_JCPGINT')
Local cCndPgNac  := SuperGetMv('MV_JCPGNAC')
Local dVencFat   := CToD( '  /  /  ' )
Local aParcHon	 := {}
Local dDtEmit 	 := CToD( '  /  /  ' )
Local u203G

Default dParc := CToD( '  /  /  ' )


If cDataAgend .AND. !Empty(dParc)
	dVencFat := dParc
Else
	If Empty(cCond)
		if cMoeda == cMoedaNac
			cCond := cCndPgNac
		Else
			cCond := cCndPgInt
		EndIf
	EndIf

	If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
		If u203G[2] == .T.
			dDtEmit := u203G[1]
		EndIf
	Else
		dDtEmit := u203G
	EndIf

	dbSelectArea('SE4')
	aParcHon := Condicao( 1000 , cCond,, dDtEmit )

	If Len(aParcHon) > 0
		dVencFat := aParcHon[1][1]
	EndIf
EndIf

If Empty(dVencFat)
	If cMoeda == cMoedaNac
		dVencFat := msDate() + nQdtDiaNac
	Else
		dVencFat := msDate() + nQdtDiaInt
	EndIf
EndIF

/*
	While !JurIsDUtil( dVencFat )
		dVencFat++
	End
*/

Return dVencFat

//-------------------------------------------------------------------
/*/{Protheus.doc} J203ADIANT
Retorna para validar se o cliente possui adiantamentos gerados pelo PFS

@Params cClien 	Código do Cliente
		cLoja	Código da Loja


@author David G. Fernandes
@since 08/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203ADIANT( cCliente, cLoja, cEscrit )
Local lRet       := .F.
Local aArea      := GetArea()
Local aAreaNS7   := NS7->( GetArea() )
Local cCmd2      := ""
Local cQryRes2   := GetNextAlias()
Local cTpAdiant  := SuperGetMv('MV_JADTTP',,'RA')
Local cFiliaLNS7 := ""

	If !Empty(cCliente) .AND. !Empty(cLoja) .AND. !Empty(cEscrit)

		cFiliaLNS7 := JurGetDados('NS7',1,xFilial('NS7')+cEscrit , 'NS7_CFILIA' )

		cCmd2 := " SELECT COALESCE(SUM(SE1.E1_SALDO),0) SALDO "
		cCmd2 += 	" FROM " + RetSQLName("SE1") + " SE1, "
		cCmd2 +=         " " + RetSqlName('NWF') + " NWF "
		cCmd2 += 	" WHERE SE1.E1_FILIAL  = '" + cFiliaLNS7 + "'
	   	cCmd2 += 	  " AND NWF.NWF_FILIAL = '" + xFilial("NWF") + "'"
		cCmd2 += 	  " AND SE1.E1_CLIENTE = '" + cCliente  + "' "
		cCmd2 += 	  " AND SE1.E1_LOJA    = '" + cLoja + "' "
		cCmd2 += 	  " AND SE1.E1_TIPO    = '" + cTpAdiant + "' "
		cCmd2 +=      " AND SE1.E1_NUM     = NWF.NWF_TITULO "
		cCmd2 +=      " AND SE1.E1_ORIGEM  = 'JURA069'"
		cCmd2 += 	  " AND SE1.D_E_L_E_T_ = ' ' "
		cCmd2 +=      " AND NWF.D_E_L_E_T_ = ' ' "

		cCmd2 := ChangeQuery(cCmd2, .F.)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)

		If !(cQryRes2)->(EOF()) .AND. !Empty( (cQryRes2)->SALDO )
		  lRet := .T.
		EndIf

		(cQryRes2)->( dbCloseArea() )

		RestArea( aAreaNS7 )
		RestArea( aArea )
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203SLDAD
Retorna todo o saldo do adiantamento convertido na moeda da fatura

@Params cClien 	Código do Cliente
		cLoja	Código da Loja
		cEscrit	Código do Escritório
		cMoeda	Moeda da Fatura


@author David G. Fernandes
@since 08/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203SLDAD( cCliente, cLoja, cEscrit, cMoeda, dData, cContr )
Local aArea      := GetArea()
Local aAreaNS7      := NS7->( GetArea() )
Local cCmd2      := ''
Local cQryRes2   := GetNextAlias()
Local cTpAdiant  := SuperGetMv('MV_JADTTP',,'RA')
Local cFilAtu    := cFilAnt
Local cFiliaLNS7 := ""
Local aVlr		:= {}
Local nRet		:= 0
Default cMoeda := '01'

	if !Empty(cCliente) .AND. !Empty(cLoja) .AND. !Empty(cEscrit)

		cFiliaLNS7 := JurGetDados('NS7',1,xFilial('NS7')+cEscrit , 'NS7_CFILIA' )

		cFilAnt     := cFiliaLNS7

		cFiliaLSE1 := xFilial('SE1')

		cCmd2 := " SELECT SE1.E1_MOEDA, COALESCE(SUM(SE1.E1_SALDO),0) SALDO     "+CRLF
		cCmd2 += "   FROM " + RetSQLName("SE1") + " SE1 "+CRLF
		cCmd2 += " WHERE SE1.D_E_L_E_T_ = ' ' "+CRLF
		cCmd2 += "   AND SE1.E1_FILIAL  = '" + cFiliaLSE1 + "' "+CRLF
		cCmd2 += "   AND SE1.E1_CLIENTE = '" + cCliente  + "' "+CRLF
		cCmd2 += "   AND SE1.E1_LOJA    = '" + cLoja + "' "+CRLF
		cCmd2 += "   AND SE1.E1_TIPO    = '" + cTpAdiant + "' "+CRLF
		cCmd2 += "   AND SE1.E1_ORIGEM  = 'JURA069' "+CRLF
		cCmd2 += " GROUP BY SE1.E1_MOEDA "+CRLF

		cCmd2 := ChangeQuery(cCmd2, .F.)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)

		If !(cQryRes2)->(EOF()) .AND. !Empty( (cQryRes2)->SALDO )

			While !(cQryRes2)->(EOF())

				aVlr 	:= JA201FConv(cMoeda, STRZERO((cQryRes2)->E1_MOEDA,2), (cQryRes2)->SALDO, "1", dData , '', cContr )
				nRet	:= nRet + aVlr[1]
				(cQryRes2)->(dbSkip())
			End

		EndIF

		(cQryRes2)->( dbCloseArea() )

		cFilAnt := cFilAtu
		RestArea( aAreaNS7 )
		RestArea( aArea )
	EndIf

Return nRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J203VLDCPO
Valida a digitação nos campos da tela

@Params cCampo 	Campo que está sendo validado

@author David G. Fernandes
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203VLDCPO(cCampo)
	Local lRet

	Do Case
		Case 'NX5_DTVENC' $ cCampo
			lRet := M->NX5_DTVENC>=msdate()
			cMsg := STR0105
	Otherwise
		lRet := .F.
		cMsg := STR0106
	EndCase

	if !lRet
		JurMsgErro(cMsg)
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203MDIAEM
Calcula o máximo dia para emissão da fatura com base no Contrato / Cliente

@Params cCampo 	Campo que está sendo validado

@author David G. Fernandes
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203MDIAEM(cClien, cLoja, cContr)
Local dRet     := ctod('  /  /  ')
Local nDiaNT0  := 0
Local nDiaNUH  := 0
Local nDiaTMP  := 0
Local nDia     := 0
Local aArea    := GetArea()
Local cCmd2    := ''
Local cQryRes2 := GetNextAlias()
Local cConj	   := JurGetDados('NW3',2,xFilial('NW3') + cContr, 'NW3_CJCONT')

If !Empty(cClien) .AND. !Empty(cLoja) .AND. !Empty(cContr)
	If Empty(cConj)
		nDiaNT0 := JurGetDados('NT0',1,xFilial('NT0') + cContr, 'NT0_DIAEMI')
	Else
		nDiaNT0 := JurGetDados('NW2',1,xFilial('NT0') + cConj, 'NW2_DIAEMI')
	EndIf
	nDiaNUH := JurGetDados('NUH',1,xFilial('NUH') + cClien + cLoja, 'NUH_DIAEMI')

ElseIf Empty(cClien) .AND. Empty(cLoja) .AND. !Empty(cContr)
	If Empty(cConj)
		nDiaNT0 := JurGetDados('NT0',1,xFilial('NT0') + cContr, 'NT0_DIAEMI')
	Else
		nDiaNT0 := JurGetDados('NW2',1,xFilial('NT0') + cConj, 'NW2_DIAEMI')
	EndIf

	if Empty(nDiaNT0)

		cCmd2 := " SELECT DISTINCT NUT.NUT_CCLIEN, NUT.NUT_CLOJA  "
		cCmd2 += "   FROM " + RetSQLName("NUT") + " NUT           "
		cCmd2 += " 	 WHERE NUT.D_E_L_E_T_ = ' '                      "
		cCmd2 += "   AND NUT.NUT_FILIAL = '" + xFilial('NUT') + "' "
		cCmd2 += "   AND NUT.NUT_CCONTR = '" +cContr + "' "       "

		cCmd2 := ChangeQuery(cCmd2, .F.)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)

		While !(cQryRes2)->(EOF())
			if Empty(nDiaNUH)
				nDiaNUH := JurGetDados('NUH',1,xFilial('NUH') + (cQryRes2)->NUT_CCLIEN + (cQryRes2)->NUT_CLOJA, 'NUH_DIAEMI')
			Else
				nDiaTMP := JurGetDados('NUH',1,xFilial('NUH') + (cQryRes2)->NUT_CCLIEN + (cQryRes2)->NUT_CLOJA, 'NUH_DIAEMI')
				If !Empty(nDiaTMP) .AND. (nDiaTMP < nDiaNUH)
					nDiaNUH := nDiaTMP
				EndIf
			EndIf
			(cQryRes2)->(dbSkip())
		End

		(cQryRes2)->( dbCloseArea() )

	EndIf
EndIf

if Empty(nDiaNT0)
	nDia := nDiaNUH
else
	nDia := nDiaNT0
EndIf

if Empty(nDia)
	dRet := ctod('  /  /  ')
Else
	If nDia > 28
		If Month(MsDate()) == 2
			nDia := 28
		ElseIf (Month( MsDate() ) == 4 .OR. ;
			Month( MsDate() ) == 6 .OR. ;
			Month( MsDate() ) == 9 .OR. ;
			Month( MsDate() ) == 11 ) .AND. nDia > 30
			nDia := 30
		EndIf
	Else
		if day( MsDate() ) > nDia
			If nDia > 28
				If Month( MsDate() ) + 1 == 2
					nDia := 28
				ElseIf (Month( MsDate() ) + 1 == 4 .OR. ;
					Month( MsDate() ) + 1 == 6 .OR. ;
					Month( MsDate() ) + 1 == 9 .OR. ;
					Month( MsDate() ) + 1 == 11 ) .AND. nDia > 30
					nDia := 30
				EndIf
			EndIf
			dRet := stod( AnoMes(MsSomaMes(MsDate(),1)) + PADL(AllTrim(str(nDia)),2,'0') )
		Else
			dRet := stod( AnoMes(MsDate()) + PADL(AllTrim(str(nDia)),2,'0') )
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return dRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203UTIADI
Cria a Tela para informar a utilização do adiantamento na emissão
 da fatura

@Params cEscrit		Escritório da Fatura
@Params cNumFat		Numero da Fatura
@Params cTpExec		Tipo de execução
@Params cFila		Fila de emissão

@author David G. Fernandes
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203UTIADI( cEscrit, cNumFat, cTpExec, cFila )
Local lRet		:= .F.
Local aArea		:= GetArea()
Local aAreaNXA	:= NXA->(GetArea())
Local cCliente  := ''
Local cLoja		:= ''
Local cDClien	:= ''
Local nVlFatH	:= 0
Local nVlFatD	:= 0
Local nVlDesc	:= 0
Local nVlIRRF	:= 0
Local nVlPIS	:= 0
Local nVlCofins	:= 0
Local nVlCSLL	:= 0
Local nVlINSS	:= 0
Local nVlISS	:= 0
Local dDtVenc	:= Date()

Local cNumTitulo := ''
Local cMoedaTitu := ''
Local nSE1Recno  := 0
Local cSE1Hist   := ''

Local nVlFatura	 := 0
Local nVlRestan  := 0
lOCAL nVlAUtiliz := 0
Local nTotUtiliz := 0
Local nSaldoAdia := 0
Local dDtUtiliz  := msDate()
Local nI	     := 0
Local oGetFatura, oGetEscrit, oGetVlFatH, oGetVlFatD, oGetVlTot
Local oDlg, oTela, cIdDetalhe, cIdUtiliz, cIdBrowse, cIdFooter
Local oPnlDet, oPnlUtil, oPnlBrw, oPnlFoot, oBrowse, oLbxUtiliz
Local oGetVlUti, oGetVlRes, oGetTotUti, oGetCClien, oGetCLoja
Local oGetDClien, oGetDtUti, oGetDtVenc, oGetMoeFat
Local lOk        := .F.
Local cMSG       := ""
Local cTrab	     := GetNextAlias()
Local cQuery     := ""
LocaL uRetorno   := ""
Local cCodCon    := "QRYSE1"
Local cTipoAdi   := SuperGetMv('MV_JADTTP',,'RA')
Local cCpoRecno  := "SE1RECNO"
Local nHeigth    := 0
Local nWidth     := 0
Local nAt        := 0
Local cMoeda     := ""
Local cFiliaLNS7 := ""
Local cFilAtu    := cFilAnt
Local aAdianta   := {}
Local aUtiliza   := {}
Local aAux       := {}
Local aStru      := {}
Local aCampos    := {}
//Para compensação dos títulos
Local aRecSE1    := {}
Local aRecRA	 := {}
Local aRecRABX	:= {}
Local lCtbOnLine := .F.
Local aRecRAvlr  := {}
Local cFatJur	 := ""				//Chave do campo E1_JURFAT
Local cAliasSE1	 := GetNextAlias()
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,01)
Local nCounTit	 := 0
Local nValor	 := 0
Local dDtEmit	 := Date()
Local nTxMoeda	 := 0
Local nAtTx	 	 := 0
Local aTxMoeda	 := {}

Local nY         := 0
Local aValores   := 0
Local nValores   := 0

Local lJA203CMP  := ExistBlock( 'JA203CMP' )

NXA->( dbSetOrder(1) )
If (NXA->( DbSeek( xFilial("NXA") + cEscrit + cNumFat  ) ))
	cCliente	:= NXA->NXA_CLIPG
	cLoja		:= NXA->NXA_LOJPG
	cMoeda		:= NXA->NXA_CMOEDA
	nVlFatH		:= NXA->NXA_VLFATH
	nVlFatD		:= NXA->NXA_VLFATD
	nVlDesc		:= NXA->NXA_VLDESC
	nVlIRRF		:= NXA->NXA_IRRF
	nVlPIS		:= NXA->NXA_PIS
	nVlCofins	:= NXA->NXA_COFINS
	nVlCSLL		:= NXA->NXA_CSLL
	nVlINSS		:= NXA->NXA_INSS
	nVlISS		:= NXA->NXA_ISS
	dDtVenc		:= NXA->NXA_DTVENC
	dDtEmit		:= NXA->NXA_DTEMI
EndIf

	cDClien	   := JurGetDados('SA1',1,xFilial('SA1')+cCliente + cLoja , 'A1_NOME' )
	cDMoeda    := JurGetDados('CTO',1,xFilial('CTO')+cMoeda, 'CTO_SIMB' )
	cFiliaLNS7 := JurGetDados('NS7',1,xFilial('NS7')+cEscrit , 'NS7_CFILIA' )
	nVlFatura  := nVlFatH + nVlFatD - nVlDesc - nVlIRRF - nVlPIS - nVlCofins - nVlCSLL - nVlINSS - nVlISS
	nVlRestan  := nVlFatura


	cQuery := " SELECT SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_NATUREZ, CTO.CTO_SIMB, SE1.E1_VALOR, SE1.E1_SALDO, SE1.E1_HIST, "
	cQuery += " NWF.NWF_CCASO, NVE_TITULO, (CASE WHEN NWF.NWF_TPADI ='1' THEN '"+STR0226+"' ELSE  " //#Despesas
	cQuery += " (CASE WHEN NWF.NWF_TPADI ='2' THEN '"+STR0227+"' ELSE '"+STR0228+"' END) END) NWF_TPADI,  "  //# Honorários ## Ambos
	cQuery += " NWF.NWF_CMOE, NWF.NWF_DATAIN, SE1.R_E_C_N_O_ SE1RECNO "
	cQuery += "  FROM " + RetSqlName('SE1') + " SE1, "
	cQuery += "      " + RetSqlName('NWF') + " NWF, "
	cQuery += "      " + RetSqlName('NVE') + " NVE, "
	cQuery += "      " + RetSqlName('CTO') + " CTO "
	cQuery += "  WHERE  NVE.NVE_FILIAL = '" + xFilial("NVE") + "'"
	cQuery += "    AND NWF.NWF_FILIAL = '" + xFilial("NWF") + "'"
	cQuery += "    AND CTO.CTO_FILIAL = '" + xFilial("CTO") + "'"
	cQuery += "    AND SE1.E1_FILIAL = '" + FWxFilial("SE1",cFilialNS7) + "' "
	cQuery += "    AND SE1.E1_TIPO = '" + cTipoAdi + "'  "
	cQuery += "    AND SE1.E1_CLIENTE = '" + cCliente + "' "
	cQuery += "    AND SE1.E1_LOJA    = '" + cLoja + "' "
	cQuery += "    AND SE1.E1_SALDO > 0  "
	cQuery += " AND SE1.E1_NUM     = NWF.NWF_TITULO "
	cQuery += " AND NVE.NVE_LCLIEN = NWF.NWF_CLOJA "
	cQuery += " AND NVE.NVE_CCLIEN = NWF.NWF_CCLIEN "
	cQuery += " AND NVE.NVE_NUMCAS = NWF.NWF_CCASO "
	cQuery += " AND SE1.E1_ORIGEM  = 'JURA069'"
	cQuery += " AND NWF.NWF_CMOE   = CTO.CTO_MOEDA
	cQuery += " AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += " AND NWF.D_E_L_E_T_ = ' ' "
	cQuery += " AND NVE.D_E_L_E_T_ = ' ' "


	aadd(aUtiliza, {'', '', '' ,'', '', '', ''} )

	//-------------------------------------------------------------------
	// Define da Tela
	//-------------------------------------------------------------------
	DEFINE MSDIALOG oDlg TITLE STR0120 FROM 0,0 TO 500,700  PIXEL //"Utilização de Adiantamento"
	nAt := aScan( aAdianta, { | aX | aX[1] == PadR( cCodCon, 10 ) } )

	oTela      := FWFormContainer():New( oDlg )
	cIdBrowse  := oTela:CreateHorizontalBox( 30 )
	cIdDetalhe := oTela:CreateHorizontalBox( 30 )
	cIdUtiliz  := oTela:CreateHorizontalBox( 27 )
	cIdFooter  := oTela:CreateHorizontalBox( 13 )
	oTela:Activate( oDlg, .F. )
	oPnlBrw    := oTela:GeTPanel( cIdBrowse )

	oPnlDet    := oTela:GeTPanel( cIdDetalhe )
	oPnlUtil   := oTela:GeTPanel( cIdUtiliz )
	oPnlFoot   := oTela:GeTPanel( cIdFooter )

	@ 005,005 Say STR0121 Size 030,008 PIXEL OF oPnlDet //"Cód Cliente"
	@ 013,005 MsGet oGetCClien Var cCliente Size 030,009 PIXEL OF oPnlDet
	oGetCClien:Disable()

	@ 005,040 Say STR0122 Size 030,008 PIXEL OF oPnlDet //"Cód Loja"
	@ 013,040 MsGet oGetCLoja Var cLoja Size 030,009 PIXEL OF oPnlDet
	oGetCLoja:Disable()

	@ 005,075 Say STR0123 Size 050,008 PIXEL OF oPnlDet //"Raz Social"
	@ 013,075 MsGet oGetDClien Var cDClien Size 267,009 PIXEL OF oPnlDet
	oGetDClien:Disable()

	@ 029,005 Say STR0124 Size 030,008 PIXEL OF oPnlDet //"Cód Escritório"
	@ 037,005 MsGet oGetEscrit Var cEscrit Size 030,009 PIXEL OF oPnlDet
	oGetEscrit:Disable()

	@ 029,040 Say STR0125 Size 030,008 PIXEL OF oPnlDet //"Número Fat"
	@ 037,040 MsGet oGetFatura Var cNumFat Size 030,009 PIXEL OF oPnlDet
	oGetFatura:Disable()

	@ 029,075 Say STR0126 Size 040,008  PIXEL OF oPnlDet //"Dt Venc"
	@ 037,075 MsGet oGetDtVenc Var dDtVenc HasButton Size 040,009 PIXEL OF oPnlDet
	oGetDtVenc:Disable()

	@ 029,120 Say STR0127 Size 040,008 PIXEL OF oPnlDet // "Moeda Fatura"
	@ 037,120 MsGet oGetMoeFat Var cDMoeda  Size 020,009 PIXEL OF oPnlDet
	oGetMoeFat:Disable()

	@ 029,150 Say STR0128 Size 040,008 PIXEL OF oPnlDet // "Valor de Honorários"
	@ 037,150 MsGet oGetVlFatH Var nVlFatH  Picture '@E 99,999,999.99' Size 045,009 PIXEL OF oPnlDet
	oGetVlFatH:Disable()

	@ 029,203 Say STR0129 Size 040,008  PIXEL OF oPnlDet //"Valor de Despeas"
	@ 037,203 MsGet oGetVlFatD Var nVlFatD Picture '@E 99,999,999.99' Size 045,009 PIXEL OF oPnlDet
	oGetVlFatD:Disable()

	@ 029,253 Say STR0130 Size 040,008  PIXEL OF oPnlDet //"Valor Total"
	@ 037,253 MsGet oGetVlTot Var nVlFatura Picture '@E 99,999,999.99' Size 045,009 PIXEL OF oPnlDet
	oGetVlTot:Disable()

	@ 029,303 Say STR0131 Size 040,008  PIXEL OF oPnlDet //"Vlr Restante"
	@ 037,303 MsGet oGetVlRes Var nVlRestan Picture '@E 99,999,999.99' HasButton Size 045,009 PIXEL OF oPnlDet
	oGetVlRes:Disable()

	@ 053,075 Say STR0132 Size 040,008  PIXEL OF oPnlDet //"Dt Utilização"
	@ 061,075 MsGet oGetDtUti Var dDtUtiliz HasButton Size 040,009 PIXEL OF oPnlDet
	oGetDtUti:Disable()

	@ 053,150 Say STR0133 Size 040,008  PIXEL OF oPnlDet //"Vlr a utilizar"
	@ 061,150 MsGet oGetVlUti Var nVlAUtiliz Picture '@E 99,999,999.99' HasButton Size 050,009 PIXEL OF oPnlDet

	@ 061,203 Button oBtnADD Prompt STR0134 Size 040, 12 Of oPnlDet Pixel ;  // "Adiciona"
			Action ( J203ACTBT3(nSE1Recno, cNumTitulo, cMoedaTitu, nSaldoAdia,  @nVlAUtiliz, @nVlFatura, @nVlRestan, @nTotUtiliz, @oLbxUtiliz, @aUtiliza, cSE1Hist, cDMoeda ) )

/*
	@ 061, 210 Button oBtnADD Prompt "Adiciona" Size 040, 12 Of oPnlDet Pixel ;
			Action ( ;
							(	iif( Empty(nVlAUtiliz),(cMsg:="É preciso infomar o Valor a utilizar.", lOk := .F.), lOk := .T. ),;
								iif((ascan( aUtiliza, { |ax| ax[2] == cNumTitulo } ) >0) .AND. (nSaldoAdia < nVlAUtiliz + aUtiliza[ascan( aUtiliza, { |ax| ax[2] == cNumTitulo } ), 4]),(cMsg:="Não é possivel utilizar um valor maior do que o saldo.", lOk := .F. ), lOk),;
								iif((nVlRestan - nVlAUtiliz) < 0,(cMsg:="O valor utilizado não pode ser maior do que o valor da fatura", lOk := .F. ), lOk := .T.),;
								iif( !lOk , JurMsgErro(cMsg) ,;
									(	iif( ascan( aUtiliza, { |ax| ax[2] == cNumTitulo } ) > 0 , aUtiliza[ascan( aUtiliza, { |ax| ax[2] == cNumTitulo } )][4] :=  aUtiliza[ascan( aUtiliza, { |ax| ax[2] == cNumTitulo } )][4] + nVlAUtiliz,;
											aadd(aUtiliza, {'', cNumTitulo, cMoedaTitu, nVlAUtiliz, cCMoeda, cDMoeda, nVlAUtiliz * nCotac1*nCotac2})), ;
										iif(  ascan( aUtiliza, { |ax| empty(ax[2]) } ) > 0  ,aUtiliza := JaRemPos(aUtiliza, ascan( aUtiliza, { |ax| empty(ax[2])  }  )),.F.),;
										oLbxUtiliz:SetArray( aUtiliza ),;
										oLbxUtiliz:bLine := { || {;
										aUtiliza[oLbxUtiliz:nAt, 1], ;
										aUtiliza[oLbxUtiliz:nAt, 2], ;
										aUtiliza[oLbxUtiliz:nAt, 3], ;
										aUtiliza[oLbxUtiliz:nAt, 4] } }, ;
										oLbxUtiliz:refresh(),;
										nTotUtiliz := nTotUtiliz + nVlAUtiliz, ;
										nVlRestan := nVlFatura - nTotUtiliz ;
									);
								);
							);
			)
*/
//				ADel( aUtiliza,   ascan( aUtiliza, { |ax| empty(ax[2])  } ) ), ;
//				iif(  ascan( aUtiliza, { |ax| empty(ax[2]) } ) > 0  ,ADel( aUtiliza,   ascan( aUtiliza, { |ax| empty(ax[2])  } ) ),.F.),;
//	{|| ADel( aUtiliza,   ascan( aUtiliza, { |ax| empty(ax[2])  } ) ) },;
	@ 061, 253 Button oBtnREM Prompt STR0135   Size 040, 12 Of oPnlDet Pixel ; // "Remove"
	Action (	iif(len(aUtiliza) == 0, JurMsgErro(STR0136), ;
							(nTotUtiliz := nTotUtiliz - iif(Empty(aUtiliza[oLbxUtiliz:nAt, 4]),0,GETDTOVAL(strtran(aUtiliza[oLbxUtiliz:nAt, 4],'.',''))),;
							nVlRestan := nVlFatura - nTotUtiliz, ;
							aUtiliza := JaRemPos(aUtiliza,oLbxUtiliz:nAt) ,;
							oLbxUtiliz:SetArray( aUtiliza ),;
							oLbxUtiliz:bLine := { || {;
							aUtiliza[oLbxUtiliz:nAt, 1], ;
							aUtiliza[oLbxUtiliz:nAt, 2], ;
							aUtiliza[oLbxUtiliz:nAt, 3], ;
							aUtiliza[oLbxUtiliz:nAt, 4], ;
							aUtiliza[oLbxUtiliz:nAt, 5] } }, ;
							oLbxUtiliz:refresh();
							);
						);
	)

	@ 053,303 Say STR0137 Size 040,008  PIXEL OF oPnlDet //"Total Utilizado"
	@ 061,303 MsGet oGetTotUti Var nTotUtiliz Picture '@E 99,999,999.99' HasButton Size 045,009 PIXEL OF oPnlDet
	oGetTotUti:Disable()

	nHeigth := 80
	nWidth  := 352
		@  00,  00 ListBox oLbxUtiliz Fields Header '', STR0138, STR0139 ,STR0140, STR0194  Size nWidth, nHeigth  Of oPnlUtil  Pixel

		oLbxUtiliz:SetArray( aUtiliza )
		oLbxUtiliz:bLine := { || {;
		aUtiliza[oLbxUtiliz:nAt, 1], ;
		aUtiliza[oLbxUtiliz:nAt, 2], ;
		aUtiliza[oLbxUtiliz:nAt, 3], ;
		aUtiliza[oLbxUtiliz:nAt, 4], ;
		aUtiliza[oLbxUtiliz:nAt, 5]  } }

		oLbxUtiliz:refresh()

	If !Empty( cCodCon )

		If nAt == 0
			aAdd( aAdianta, { PadR( cCodCon, 10 ) , cQuery, {} } )
		Else
			cQuery  := aAdianta[nAt][2]
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery ;
		DOUBLECLICK { || 	cNumTitulo := ( cTrab )->E1_NUM,;
											cMoedaTitu := ( cTrab )->NWF_CMOE,;
											nSaldoAdia := J203ConvAdi(cMoeda, (cTrab)->NWF_CMOE, (cTrab)->E1_SALDO, StoD((cTrab)->NWF_DATAIN), cTpExec, cFila)[1],;
											nSE1Recno  := ( cTrab )->SE1RECNO,;
											cSE1Hist   := ( cTrab )->E1_HIST,;
											nVlAUtiliz := iif(nSaldoAdia > nVlFatura, nVlFatura, Min(nSaldoAdia,nVlRestan)) } of oPnlBrw
//					           nVlAUtiliz := iif(nSaldoAdia > nVlFatura, nVlFatura, nSaldoAdia) ;

//	DOUBLECLICK { || lRet := .T., uRetorno := (), oDlg:End() } of oPnlBrw

	If !Empty( cCodCon )

		If nAt == 0

			aStru := ( cTrab )->( dbStruct() )

			For nI := 1 To Len( aStru )
				aAux  := {}
				aAdd( aAux, aStru[nI][1] )

				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf

				aAdd( aCampos, aAux )
			Next

			If !Empty( cCodCon )
				aAdianta[Len( aAdianta ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aAdianta[nAt][3] )
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		If PadR( cCpoRecno, 15 ) <> PadR( aCampos[nI][1], 15 )
			ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
		EndIf
	Next

	Activate FWBrowse oBrowse

	//-------------------------------------------------------------------
	// Define a área dos botões
	//-------------------------------------------------------------------
	@ oPnlFoot:nTop + 05, oPnlFoot:nLeft + 003 Button oBtnOk  Prompt STR0141 Size 25, 12 Of oPnlFoot Pixel ;
		Action ( IIf( J203ACTBT1( nVlFatura, nTotUtiliz), (lOk := .T., oDlg:End()) , lOk := .F. ) )

	@ oPnlFoot:nTop + 05, oPnlFoot:nLeft + 033 Button oBtnCan Prompt STR0142  Size 25, 12 Of oPnlFoot Pixel ;
		Action ( IIf( J203ACTBT2(), (lOk := .F., oDlg:End()) , lOk := .F. ) )

	ACTIVATE MSDIALOG oDlg CENTERED

	//Baixa Total/ Parcialmente o compromisso utilizado
	If lOk

		BEGIN TRANSACTION

			//Chave de busca da tabela SE1, campo E1_JURFAT utilizada na query abaixo
			cFatJur	:= xFilial( 'NXA' ) + '-' + cEscrit + '-' + cNumFat + '-' + cFilAnt

			//Seleciona os titulos da fatura ativa
			cQuery := " SELECT SE1.R_E_C_N_O_ SE1RECNO, SE1.E1_MOEDA     "
			cQuery += "   FROM " + RetSQLName("SE1") + " SE1       		 "
			cQuery += "  WHERE SE1.D_E_L_E_T_ = ' '                 		 "
			cQuery += "    AND SE1.E1_FILIAL = '" + xFilial("SE1") + "'  "
			cQuery += "    AND SE1.E1_JURFAT = '" + cFatJur + "'    	 "

			cQuery := ChangeQuery( cQuery, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasSE1, .T., .F. )

			(cAliasSE1)->( Dbgotop() )
			Do while ! (cAliasSE1)->( Eof() )

				//Adiciona os recnos dos titulos da fatura ativa
				aAdd( aRecSE1, (cAliasSE1)->SE1RECNO )

				If (aScan( aTxMoeda,{|x| x[1] == (cAliasSE1)->E1_MOEDA}) == 0)
					nTxMoeda := JA201FConv(cMoedaNac, Strzero((cAliasSE1)->E1_MOEDA,TamSX3('CTO_MOEDA')[1]), 1000, cTpExec, dDtEmit, cFila )[2]
					aAdd( aTxMoeda, {(cAliasSE1)->E1_MOEDA, nTxMoeda } )
				EndIf

				(cAliasSE1)->( DbSkip() )

			EndDo

			// aUtiliza: {[1]:vazio, [2]:documento, [3]:Desc Moeda RA, [4]:VLR utilizado,;
			//            [5]:Recno Titulo, [6]:Hist, [7]:Data Adiant, [8]: Moeda Titulo, [9]:VLR utilizado com precisão decimal}
			For ni := 1 to len(aUtiliza)

				aAdd(aRecRA    , aUtiliza[ni][5] ) //Recno do Ra

				If (aScan(aTxMoeda,{|x| x[1] == Val(aUtiliza[ni][8]) }) == 0)
					nTxMoeda := J203ConvAdi(cMoedaNac, aUtiliza[ni][8], aUtiliza[ni][9], aUtiliza[ni][7], cTpExec, cFila)[2]
					aAdd( aTxMoeda, {Val(aUtiliza[ni][8]), nTxMoeda } )
				EndIf

				//as compensações são feitas na moeda 1. é preciso passar o valor com a mesma conversão para que o título seja compensado e o saldo seja abatido corretamente.
				If cMoeda != cMoedaNac
					nValor := J203ConvAdi(cMoedaNac, cMoeda, aUtiliza[ni][9], aUtiliza[ni][7], cTpExec, cFila)[1] //Valor a compensar // rcm 09/12/10 - O valor está em formato caracter. Deve ser numerico
					aAdd(aRecRAvlr , nValor)
				Else
					aAdd(aRecRAvlr , aUtiliza[ni][9] )
				EndIf

			Next

			//MaIntBxCR(	nCaso -> Tipo da Operação - 3: Compensação de títulos da mesma carteira (RA / NCC)
			//						aSE1  	-> Array com os 'Recnos' dos título a ser baixado (Fatura)
			//						aBaixa, ->
			//						aNCC_RA, -> Array com os 'Recnos' dos títulos a serem compensados (RA's)
			//						aLiquidacao
			//						aParam,
			//						bBlock, -> Bloco de codigo executado Bloco de codigo a ser executado apos o processamento da rotina, recebe como parametros
			//                                [1] Recno do titulo baixado
            //                                [2] Codigo a ser informado para cancelamento futuro.
			//						aEstorno,
			//						aSE1Dados,
			//						aNewSE1,
			//						nSaldoComp,
			//						aCpoUser,
			//						aNCC_RAvlr -> Array com os valores parciais (?) dos títulos a serem compensados
			//						nSomaCheque
			//                      aTxmoeda, Array com as taxas das moedas utilizadas


			//Efetua a compensacao do(s) titulo(s) com o adiantamento  MaIntBxCR(3,aRecSe1,,aRecNcc,,{lCtbOnLine,.F.,.F.,.F.,.F.,.T.})

			aRecRABX := aClone(aRecRA)
			For nI := 1 to Len(aRecSE1)
				SE1->(MsGoto(aRecSE1[nI]))
				aValores := FaVlAtuCr("SE1",/*dBaixa*/,/*cMotBx*/,/*lTitulo*/,/*cFilSE1*/,/*lExecQry*/,0/*nTaxaCM*/,aTxMoeda)

				lRet := MaIntBxCR( 3, {aRecSE1[nI]}, , aRecRABX, , { lCtbOnLine, .F., .F., .F., .F., .F. },;
						IIf( lJA203CMP, { |x,y| ExecBlock( 'JA203CMP',.F.,.F.,{ x, y } ) },),; // Ponto de entrada
						 , , , , , aRecRAvlr,  , 0/*nTaxaCM*/ ,aTxMoeda )
				For nY := 1 To Len(aRecRAVlr)
					nValores := Min(aRecRAVlr[nY],aValores[12])
					aRecRAVlr[nY] -= nValores
					aValores[12] -= nValores
				Next nY
				nY := Len(aRecRAVlr)
				While nY > 0
					If aRecRAVlr[nY] == 0
						aDel(aRecRAVlr,nY)
						aSize(aRecRAVlr,Len(aRecRAVlr)-1)
						aDel(aRecRABX,nY)
						aSize(aRecRABX,Len(aRecRABX)-1)
						nY := Len(aRecRAVlr)+1
					EndIf
					nY--
				EndDo
				If !lRet
					Exit
				EndIf
			Next nI

			//Verifica se a compensacao foi efetuada com sucesso e finaliza o restante da gravacao
			if lRet
				NXA->( dbSeek(xFilial('NXA') + cEscrit + cNumFat)  )
				RecLock('NXA', .F.)
				NXA->NXA_VUADIA := nTotUtiliz
				NXA->(MsUnLock())
				//Grava na fila de sincronização
				If lJ170GRAVA
					J170GRAVA("NXA", xFilial("NXA") + NXA->NXA_CESCR + NXA->NXA_COD, "4")
				EndIf
			EndIf

			//Ponto de entrada para complementar gravação de dados - Alexandre 10/2010
			If ExistBlock("JA203ADI")
				ExecBlock("JA203ADI",.F.,.F.,{ aRecRA } )
			EndIf

		End Transaction
	EndIf
	cFilAnt := cFilAtu
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203ConvAdi
Função utilizada para converter o valor do saldo do titulo RA na moeda
da fatura ou retornar ao valor da moeda do adiantamento

@Params  cMoefat	- Moeda da fatura
@Params  cMoeAdi	- Moeda do adiantamento
@Params  nValor		- Moeda da fatura
@Params  nRecAdi	- Recno do adiantamento
@Params  cTpExec	- Tipo de execução
@Params  cFila		- Fila de impressão

@Retuns	 nValorConv	- Valor convertido

@author Luciano Pereira dos Santos
@since 11/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203ConvAdi(cMoeFat, cMoeAdi, nValor, dDtCotAdi, cTpExec, cFila )
Local aArea		 := GetArea()
Local cDtConvAd  := SuperGetMv('MV_JDTCVAD',,"1") // 1 - data de inclusão do Adiantamento / 2 - Data de emissão da Fatura
Local aValorConv := {}
Local u203G

If cMoeFat != cMoeAdi
	If cDtConvAd == "1"
		aValorConv := JA201FConv(cMoeFat, cMoeAdi, nValor, "1", dDtCotAdi )
	Else
		If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
			dDtCotAdi := u203G[1]
		Else
			dDtCotAdi := u203G
		EndIf
		aValorConv := JA201FConv(cMoeFat, cMoeAdi, nValor, cTpExec, dDtCotAdi, cFila )
	EndIf
Else
	aValorConv := {nValor,1,1}
EndIf

RestArea(aArea)

Return aValorConv


//-------------------------------------------------------------------
/*/{Protheus.doc} J203CKTITU
Função utilizada para verificar se o título financeiro foi gerado para a fatura

@author David G. Fernandes
@since 23/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203CKTITU(cEscrit, cNumFat)
	Local aRet        := {.T.,"J203CKTITU"}
	Local aArea       := GetArea()
	Local cFiliaLNS7  := ""
	Local cFilAtu     := cFilAnt

		cFiliaLNS7 := JurGetDados('NS7',1,xFilial('NS7')+cEscrit , 'NS7_CFILIA' )

		cFilAnt     := cFiliaLNS7

		cFiliaLSE1 := xFilial('SE1')

		SE1->( DbSetOrder(24) )
		aRet[1] := SE1->( DbSeek( cFiliaLSE1 + xFilial( 'NXA' ) + '-' + cEscrit + '-' + cNumFat + '-' + cFilAnt ) )

		cFilAnt := cFilAtu

	RestArea(aArea)

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203MvRela
Função utilizada para mover o relatório da pasta do crystal para a pasta do faturamento.

OBS Configurar o crysini.ini com a pasta spool do protheus
"EXPORT=C:\SigaJuri\Protheus_Data\spool"

@author Felipe Bonvicini Conti
@since 16/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203MvRela(cArquivo, cEsc, cFatura)
Local cPastaCry  := ""
Local cPastaDest := ""
Local nVezes     := 0
Local lArqGerado := .F.
Local lRet       := .T.

cPastaCry  := J203GetPCrys()
cPastaDest := J203GetPFat(cEsc, cFatura)

While !lArqGerado .AND. nVezes <= 5
	lArqGerado := File(GetSrvProfString("RootPath","")+cPastaCry + cArquivo, 1, .T.)  //nome arquivo, local de pesquisa: 0 -indicado pelo nome / 1 - appserver / 2 - local, .T. - pesquisa mínusculo / .F. - como foi digitado
	if !lArqGerado
		Sleep(5000)
		nVezes += 1
	EndIf
EndDo

if lArqGerado

	MakeDir(cPastaDest)
	If __COPYFILE(cPastaCry + cArquivo, cPastaDest + cArquivo)
		FErase(cPastaCry + cArquivo)
	EndIF
Else
	ConOut("J203MvRela: " +  STR0143 + CRLF + GetSrvProfString("RootPath","")+cPastaCry + cArquivo)
	JurMsgErro(STR0143) //"Problema na geração do PDF"
	lRet := .F.
EndIf


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JaRemPos
Remove itens do array (cria um novo array sem o item excluído)
Pois a Função ADEL() exclui o item mas mantém a posição vazia.

@Params aArray, nPos

@author David G. Fernandes
@since 18/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JaRemPos(aArray, nPos)
Local ni
Local aRet := {}

	if !Empty(aArray)
		For ni := 1 to len(aArray)
			If !Empty(aArray[ni]) .AND. ni <> nPos
				aAdd(aRet, aArray[ni] )
			EndIf
		Next
	EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203ACTBT1
Confirma a utilização dos Adiantamentos

@author David G. Fernandes
@since 18/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203ACTBT1(nVFatura, nVAdiant)
Local lRet := .T.
Local cMsg := ""

	If nVAdiant == 0
	  lRet := .F.
  	cMsg := STR0144 //"Não foi utilizado nenhum adiantamento"

		JurMsgErro(cMsg)

	Else
		If nVFatura == nVAdiant
			lRet := ApMsgYesNo(STR0145) //"Confirma a utilização dos Adiantamentos na baixa Total da Fatura?"
		Else
			lRet := ApMsgYesNo(STR0146) //"Confirma a utilização dos Adiantamentos na baixa Parcial da Fatura?"
		EndIf
	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J203ACTBT2
	Cancela a utilização dos Adiantamentos

@author David G. Fernandes
@since 18/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203ACTBT2()
	Local lRet := .T.
	lRet := ApMsgYesNo( STR0147 )	//"Deseja sair sem utilizar os Adiantamentos?"
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J203ACTBT3
Valida e Adiciona adiantamentos para serem baixados na emissão da Fatura

@Params cTitulo, cMoeTitulo ,nSaldoAd,  nVUtilizar, nVFatura, nVRestante, nTotal, oListBox, aLista

@author David G. Fernandes
@since 18/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203ACTBT3( nRecnoSE1, cTitulo, cMoeTitulo ,nSaldoAd,  nVUtilizar, nVFatura, nVRestante, nTotal, oListBox, aLista, cSE1Hist, cDMoeda )
Local lRet := .T.
Local cMsg := ""
Local nPos := ascan( aLista, {|ax| ax[2] == cTitulo} )
Local dDtAdi := JurGetDados('NWF',1,xFilial('NWF')+ Right(cTitulo,TamSX3('NWF_COD')[1]), 'NWF_DATAIN' )

	If Empty(nRecnoSE1) .Or. Empty(cTitulo)
	  lRet := .F.
	  cMsg:= STR0187// "Favor dar um duplo clique sobre o titulo que deseja utilizar no adiantamento"
	Else

	  If Empty(aLista)
      aadd(aLista, {'', '', '' ,'', '', '', '', '', ''} )
	  EndIf

		If Empty(nVUtilizar)
			lRet := .F.
			cMsg:= STR0148 //"É preciso informar o Valor a utilizar."
		EndIf

		If !Empty(aLista[1][2])
		  If lRet .AND. (ascan( aLista, { |ax| ax[2] == cTitulo } ) > 0)
		    lRet := .F.
				cMsg:= STR0189 //"Titulo já utilizado, favor verifique"
		  EndIf
			If lRet .AND. (nPos > 0) .AND. ((nSaldoAd < nVUtilizar + GETDTOVAL( StrTran( aLista[nPos][4], '.', '') ) ) .OR. (nVUtilizar > nSaldoAd))
		    lRet := .F.
				cMsg:= STR0149 //"Não é possivel utilizar um valor maior do que o saldo."
			EndIf
		Else
			If lRet .AND. (nVUtilizar > nSaldoAd)
		    lRet := .F.
				cMsg:= STR0149 //"Não é possivel utilizar um valor maior do que o saldo."
			EndIf
		EndIF

		If lRet .AND. (nVRestante - nVUtilizar) < 0
	    lRet := .F.
			cMsg:= STR0150//"O valor utilizado não pode ser maior do que o valor da fatura"
		EndIf

		If lRet
			If (nPos := ascan( aLista, {|ax| ax[2] == cTitulo} )) > 0
				nValor := GETDTOVAL(aLista[nPos][4])
				aLista[nPos][4] := Transform( nValor + nVUtilizar, "@E 99,999,999.99" )
				aLista[nPos][6] := cSE1Hist
			Else
				aadd(aLista, {'', cTitulo, cDMoeda, Transform( nVUtilizar, "@E 99,999,999.99" ), nRecnoSE1,;
				cSE1Hist, dDtAdi, cMoeTitulo, nVUtilizar })
			EndIf

			If ascan( aLista, { |ax| empty(ax[2]) } ) > 0
				aLista := JaRemPos(aLista, ascan( aLista, { |ax| empty(ax[2])  }  ))
			EndIf

			oListBox:SetArray( aLista )
			oListBox:bLine := { || {;
				aLista[oListBox:nAt, 1], ;
				aLista[oListBox:nAt, 2], ;
				aLista[oListBox:nAt, 3], ;
				aLista[oListBox:nAt, 4], ;
				aLista[oListBox:nAt, 6] } }
			oListBox:refresh()
			nTotal := nTotal + nVUtilizar
			nVRestante := nVFatura - nTotal

			nVUtilizar := 0

		EndIf
	EndIf

	If !lRet
		JurMsgErro(cMsg)
	EndIf

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA203TIT
Geracao dos titulos Financeiros a partir da Fatura

@author Ernani Forastieri
@since 15/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203TIT(cEscrit, cFatura, cTipoEmi)
Local aArea       := GetArea()
Local aAreaNS7    := NS7->( GetArea() )
Local aAreaSA1    := SA1->( GetArea() )
Local aAreaSE4    := SE4->( GetArea() )
Local aImpostos   := { 0, 0, 0, 0, 0, 0 }
Local aParcDes    := {}
Local aParcHon    := {}
Local aParcelas   := {}
Local aSE1        := {}
Local cFatJur     := ''
Local cEscJur     := ''
Local cCondPg     := ''
Local cFilAtu     := cFilAnt
Local cHist       := ''
Local cNatHon     := PadR( SuperGetMV( 'MV_JNATFAT',, '' ), TamSX3( 'ED_CODIGO'  )[1] )
Local cNatDes     := PadR( SuperGetMV( 'MV_JNDESPE',, '' ), TamSX3( 'ED_CODIGO'  )[1] )
Local cNatureza   := ''
Local cParc       := ''
Local cParcela    := ''
Local cPrefixo    := PadR( SuperGetMV( 'MV_JPREFAT',, 'PFS' ), TamSX3( 'E1_PREFIXO' )[1] )
Local cQuery      := ''
Local cTipo       := PadR( SuperGetMV( 'MV_JTIPFAT',, 'FT ' ), TamSX3( 'E1_TIPO'    )[1] )
Local cQryAlias   := ''
Local cUltNum     := ''
Local cWhere      := ''
Local lErro       := .F.
Local aRet        := {.F., "JA203TIT" }
Local lSeekNS7    := .F.
Local lSeekSA1    := .F.
Local lValorDesp  := .F.
Local lValorHon   := .F.
Local nI          := 0
Local nCount      := 0
Local nPos        := 0
Local nValor      := 0
Local nValorDesp  := 0
Local nValorHon   := 0
Local nValorTotal := 0
Local cMoedNac    := SuperGetMV( 'MV_JMOENAC',, '01' )
Local lPortador   := SuperGetMV( 'MV_JUSAPOR', .F., .T. ) //Utiliza dados do portador da fatura/contrato
Local lParcUni    := SuperGetMv( "MV_JPACUNI", .F., .T. ) //Identif.se a o tit.unico tera o campo parcela prreenchido
Local lJA203SE1   := ExistBlock( "JA203SE1" )
Local nRecCli     := 0
Local cErro       := ''
Local cFileLog    := ''
Local cMemoErr    := ''
Local aPercent    := {}
Local aValConv    := {0, 0, 0, ""}
Local dDtBaseAux  := dDataBase
lOCAL cMoedPre    := ""
Local nVlCruz     := 0
Local nVlCruzDv   := 0
Local nVlCruzSm   := 0
Local aAuxSEV     := {}
Local aRatSEV     := {}
Local cPercHon    := ""
Local cPercDsp    := ""
Local nParcHon    := 0
Local nParcDsp    := 0
Local xParcelas   := {}  //Variavel auxiliar para o retorno do ponto de entrada

Private lMsErroAuto := .F.

If cTipoEmi $ "2,3,4" //Minuta de Fatura/Pre Fatura
	Private lF040Auto   := .F.
	Private lAltera     := .F.
	Private nIndexSE1   := ""
	Private cIndexSE1   := ""
	Private aDadosRet   := Array(6)
	Private nVlRetPis   := 0
	Private nVlRetCof   := 0
	Private nVlRetCsl   := 0
	Private nVlRetIRF   := 0
	Private nVlOriCof   := 0
	Private nVlOriCsl   := 0
	Private nVlOriPis   := 0
EndIf

SA1->( dbSetOrder( 1 ) )
NS7->( dbSetOrder( 1 ) )

ProcRegua(0)

IncProc()
IncProc()
IncProc()
IncProc()
IncProc()

dbSelectArea("NXA")
NXA->( dbSetOrder(1) )
IF (NXA->( dbSeek( xFilial("NXA") + cEscrit + cFatura  ) ))

	If !Empty(NXA->NXA_CPREFT)
		cMoedPre := JurGetDados("NX0", 1 , xFilial("NX0") + NXA->NXA_CPREFT, "NX0_CMOEDA")
	ElseIf !Empty(NXA->NXA_CFTADC)
		cMoedPre := JurGetDados("NVV", 1 , xFilial("NVV") + NXA->NXA_CFTADC, "NVV_CMOE3")
	ElseIf !Empty(NXA->NXA_CFIXO)
		cMoedPre := JurGetDados("NT0", 1 , xFilial("NT0") + NXA->NXA_CCONTR, "NT0_CMOE")
	Else
		cMoedPre := NXA->NXA_CMOEDA
	EndIf

	// Posiciona no escritorio da fatura para se identificar a filial de geracao correta
	lSeekNS7 := NS7->( dbSeek( xFilial( 'NS7' ) + NXA->NXA_CESCR ) )

	lSeekSA1 := SA1->( dbSeek( xFilial( 'SA1' ) + NXA->NXA_CLIPG + NXA->NXA_LOJPG ) )

	//Valida se conseguiu posicionar nas tabelas NS7 e SA1 para dar prosseguimento na geração
	aRet[1] := (lSeekSA1 .And. lSeekNS7)

	If !aRet[1]
		aRet := {.F., "JA203TIT - lSeekSA1 .or. lSeekNS7" }
		Return aRet
	EndIf
	nRecCli := SA1->( recno() )

	aImpostos   := { 0, 0, 0, 0, 0, 0 }

	// Sobre o valor de honorarios serão calculados os impostos
	nValorHon   := round(NXA->( NXA_VLFATH - NXA_VLDESC + NXA_VLACRE ) , JURX3INFO("E1_VALOR"		,	"X3_DECIMAL"))
	lValorHon   := (nValorHon != 0)

	// Sobre o valor de despesas nao incide impostos
	nValorDesp  := NXA->NXA_VLFATD
	lValorDesp  := (nValorDesp != 0)

	nValorTotal := nValorHon + nValorDesp

	cNatHon := IIf( Empty( SA1->A1_NATUREZ ) , cNatHon, SA1->A1_NATUREZ )


	If lValorHon //Valida natureza para fatura
		If !Empty(cNatHon)
			DbSelectArea( 'SED' )
			SED->( DbSetOrder( 1 ) ) //ED_FILIAL+ED_CODIGO
			If !(SED->(DbSeek( xFilial("SED") + cNatHon)))
				aRet := {.F., "JA203TIT: "+STR0244 +"'"+ AllToChar(cNatHon) +"'"+ STR0245 +CRLF+ STR0246 } //"O código de natureza de operação " ## " não é válido!" ### "Verifique o cadastro do cliente e o parametro MV_JNATFAT."
				Return aRet
			Else
				cNatureza := cNatHon
			EndIf
		Else
			aRet := {.F., "JA203TIT: "+ STR0243 +CRLF+ STR0246 } //"Natureza não preenchida, a fatura não será emitida." ## "Verifique o cadastro do cliente e o parametro MV_JNATFAT."
			Return aRet
		EndIf
	Else //Valida natureza para faturas somente de despesas
		If !Empty(cNatDes)
			DbSelectArea( 'SED' )
			SED->( DbSetOrder( 1 ) ) //ED_FILIAL+ED_CODIGO
			If !(SED->(DbSeek( xFilial("SED") + cNatDes)))
				aRet := {.F., "JA203TIT: "+STR0244 +"'"+ AllToChar(cNatDes) +"'"+ STR0245 +CRLF+ STR0247 } //"O código de natureza de operação " ## " não é válido!" ## "Verifique o parametro MV_JNDESPE.
				Return aRet
			Else
				cNatureza := cNatDes
			EndIf
		Else
			aRet := {.F., "JA203TIT: "+ STR0243 +CRLF+ STR0247 } //"Natureza não preenchida, a fatura não será emitida."  ## "Verifique o parametro MV_JNDESPE."
			Return aRet
		EndIf
	EndIf

	IF Empty(NXA->NXA_CCDPGT)
		aRet := {.F., "JA203TIT - NXA_CCDPGT" }
		Return aRet
	EndIf

	If Empty(NXA->NXA_DTEMI)
		aRet := {.F., "JA203TIT - NXA_DTEMI" }
		Return aRet
	EndIf

	dbSelectArea('SE4')
	aParcHon := Condicao( nValorHon , NXA->NXA_CCDPGT,, NXA->NXA_DTEMI )
	aParcDes := Condicao( nValorDesp, NXA->NXA_CCDPGT,, NXA->NXA_DTEMI )

	//Ponto de Entrada para possibilitar a alteração dos vencimentos das parcelas.
	If  ExistBlock( 'JA203CN1' )

		If  (Len(aParcHon) > 0)
			xParcelas := ExecBlock('JA203CN1', .F., .F., {"1", aParcHon})  //Honorarios

			If  (ValType(xParcelas) == "A") .And. (Len(xParcelas) == Len(aParcHon))
				aParcHon := AClone(xParcelas)
			EndIf
		EndIf

		If  (Len(aParcDes) > 0)
			xParcelas := ExecBlock('JA203CN1', .F., .F., {"2", aParcDes})  //Despesas

			If  (ValType(xParcelas) == "A") .And. (Len(xParcelas) == Len(aParcDes))
				aParcDes := AClone(xParcelas)
			EndIf
		EndIf
	EndIf

	aParcelas := {}

	lErro   := .F.

	Do Case
	Case lValorHon .And. lValorDesp
		For nI := 1 To Len( aParcHon )
			//                  [1]Valor do titulo               , [2]Valor da base , [3]Vencimento   , [4]Honorarios  , [5]Despesas
			aAdd( aParcelas,  { aParcHon[nI][2] + aParcDes[nI][2], aParcHon[nI][2]  , aParcHon[nI][1] , aParcHon[nI][2], aParcDes[nI][2] } )
		Next
	Case lValorHon .And. !lValorDesp
		For nI := 1 To Len( aParcHon )
			//                  Valor do titulo , Valor da base  , Vencimento     , Honorarios     , Despesas
			aAdd( aParcelas,  { aParcHon[nI][2] , aParcHon[nI][2], aParcHon[nI][1], aParcHon[nI][2], 0.00 } )
		Next
	Case !lValorHon .And. lValorDesp
		For nI := 1 To Len( aParcDes )
			//                  Valor do titulo , Valor da base  , Vencimento     , Honorarios     , Despesas
			aAdd( aParcelas,  { aParcDes[nI][2] , 0.00           , aParcDes[nI][1], 0.00           , aParcDes[nI][2] } )
		Next
	Case !lValorHon .And. !lValorDesp
		aRet := {.F., STR0210 + CRLF + STR0235 + AllTrim(NXA->NXA_CFILA) }
		lErro := .T.
	EndCase

	cHist   := STR0125 + ': ' + NXA->NXA_COD + ', ' + STR0124 + ': ' + NXA->NXA_CESCR  //Fatura / Escritório

	//Utilizado para incluir o titulo na filial correspondente do escritorio.
	cFilAnt := NS7->NS7_CFILIA  //rcm 08/12/10-> transferida da linha mais acima.

	// Quando o financeiro é exclusivo o numero do titulo é o numero da fatura
	cUltNum := NXA->NXA_COD //rcm 08/12/10->e quando for exclusivo?

	cFatJur := xFilial( 'NXA' ) + '-' + NXA->NXA_CESCR + '-' + NXA->NXA_COD + '-' + cFilAnt

	Begin Transaction

		If cTipoEmi == "1" //Fatura -> Gera o(s) titulo(s) financeiros

			cParcela := GetMv("MV_1DUP")
			nVlCruz 	:= 0
			nVlCruzDv	:= 0
			nVlCruzSm	:= 0
			For nI := 1 To Len( aParcelas )
				If nI <> 1
					cParcela := Soma1( cParcela, TamSX3( 'E1_PARCELA' ) [1] )
				Else
					//Verifica se nao deve preencher o campo parcela caso seja apenas 1 titulo para a fatura
					If len( aParcelas ) == 1 .and. ! lParcUni
						cParcela := space( TamSx3( "E1_PARCELA" )[ 1 ] )
					EndIf

				EndIf

				// quando for apenas um parcela o valor pode ser alterado na fila de emissão
				If Len(aParcelas) == 1
					aParcelas[nI][3] := NXA->NXA_DTVENC
				EndIf

				//Reposiciona no cadastro de clientes
				SA1->( Dbgoto( nRecCli ) )

				// Gravacao do Titulo
				cMemoErr :=( STR0216                                   )+ CRLF //"ERRO NA GRAVACAO DE TITULOS DA FATURA"
				cMemoErr +=( Replicate('-',80)                         )+ CRLF
				cMemoErr +=( STR0217 + cFilAnt                         )+ CRLF //"FILIAL...: "
				cMemoErr +=( STR0218 + SA1->( A1_COD + '-' + A1_LOJA ) )+ CRLF //"CLIENTE..: "
				cMemoErr +=( STR0219 + SA1->A1_NOME                    )+ CRLF //"NOME.....: "
				cMemoErr +=( STR0220 + cFatJur                         )+ CRLF //"FATURA...: "
				cMemoErr +=( STR0221 + cParcela                        )+ CRLF //"PARCELA..: "
				cMemoErr +=( Replicate('-',80)                         )+ CRLF

				aSE1    := {}
				aRatSEV := {}

				//*** Atenção: A mudança na ordem afeta a rotina de calculo na moeda estrangeira ***//

				aAdd( aSE1, { 'E1_PREFIXO', cPrefixo         , NIL } )
				aAdd( aSE1, { 'E1_NUM    ', cUltNum          , NIL } )
				aAdd( aSE1, { 'E1_PARCELA', cParcela         , NIL } )
				aAdd( aSE1, { 'E1_TIPO   ', cTipo            , NIL } )
				aAdd( aSE1, { 'E1_EMISSAO', NXA->NXA_DTEMI   , NIL } )
				aAdd( aSE1, { 'E1_VENCTO ', aParcelas[nI][3] , NIL } )
				aAdd( aSE1, { 'E1_NATUREZ', cNatureza        , NIL } )
				aAdd( aSE1, { 'E1_CLIENTE', SA1->A1_COD      , NIL } )
				aAdd( aSE1, { 'E1_LOJA   ', SA1->A1_LOJA     , NIL } )
				aAdd( aSE1, { 'E1_HIST   ', cHist            , NIL } )
				aAdd( aSE1, { 'E1_VEND1  ', SA1->A1_VEND     , NIL } )
				aAdd( aSE1, { 'E1_ORIGEM ', 'JURA203'        , NIL } )
				aAdd( aSE1, { 'E1_JURFAT ', cFatJur          , NIL } )

				dDataBase := NXA->NXA_DTEMI // Alteramos a data base do sistema para que seja gerado o financeiro com a mesma data que a fatura.

				//Verifica se serao herdados os dados bancarios da fatura/contrato
				If lPortador
					aAdd( aSE1, { 'E1_PORTADO', NXA->NXA_CBANCO , NIL } )
					aAdd( aSE1, { 'E1_AGEDEP ', NXA->NXA_CAGENC , NIL } )
					aAdd( aSE1, { 'E1_CONTA  ', NXA->NXA_CCONTA , NIL } )
				EndIf

				// Considerar Múltiplas Naturezas devido a base dos Impostos

				aAdd( aSE1, { 'E1_MULTNAT', '1'                , NIL } )

				// Calcula o Percentual do Rateio de Honorarios
				nParcHon := aParcelas[nI][4]
				nParcDsp := aParcelas[nI][5]

				cPercHon := Alltrim(STR(Round((nParcHon/(nParcHon+nParcDsp))*100, TamSX3("EV_PERC")[2])))
				cPercDsp := Alltrim(STR(100-Val(cPercHon)))

				//Adicionando o vetor da natureza
				If lValorHon
					aAuxSEV := {}
					// Vetor Referente a Valores de Honorários
					aAdd( aAuxSEV ,{"EV_NATUREZ" , cNatHon   , Nil })//natureza de Honorarios
					aAdd( aAuxSEV ,{"EV_VALOR"   , nParcHon  , Nil })//valor do rateio na natureza
					aAdd( aAuxSEV ,{"EV_PERC"    , cPercHon  , Nil })//percentual do rateio na natureza
					aAdd( aAuxSEV ,{"EV_RATEICC" , "2"       , Nil })//indicando que não há rateio por centro de custo
					aAdd( aRatSEV ,aAuxSEV)
				EndIf

				If lValorDesp
					aAuxSEV := {}
					// Vetor Referente a Valores de Despesas
					aAdd( aAuxSEV ,{"EV_NATUREZ" , cNatDes   , Nil })//natureza de Depesa
					aAdd( aAuxSEV ,{"EV_VALOR"   , nParcDsp  , Nil })//valor do rateio na natureza
					aAdd( aAuxSEV ,{"EV_PERC"    , cPercDsp  , Nil })//percentual do rateio na natureza
					aAdd( aAuxSEV ,{"EV_RATEICC" , "2"       , Nil })//indicando que não há rateio por centro de custo
					aAdd( aRatSEV ,aAuxSEV)
				EndIf

				aAdd( aSE1, { 'E1_VALOR  ', aParcelas[nI][1]   , NIL } )

				If NXA->NXA_CMOEDA <> cMoedNac
					aAdd( aSE1, { 'E1_MOEDA  ', Val( NXA->NXA_CMOEDA ) , NIL } )
					aValConv := JA201FConv(cMoedNac, NXA->NXA_CMOEDA, aParcelas[nI][1], "8", NXA->NXA_DTEMI, NXA->NXA_CFILA,/*cpreft*/, /*cXfilial*/ , NXA->NXA_CESCR, NXA->NXA_COD )//Utilizado a opção '8' para considerar a mesmas cotações negociadas na fatura - o 'cpreft' é o código da fatura + escritório
					aAdd( aSE1, { 'E1_TXMOEDA', aValConv[2]            , NIL } )

					If cMoedPre == cMoedNac

						nVlCruz   := (NXA->NXA_FATHMN + NXA->NXA_FATDMN + NXA->NXA_ACREMN - NXA->NXA_DESCMN)
						nVlCruzDv := Round(nVlCruz / len(aParcelas), TamSX3("E1_VLCRUZ")[2])
						nVlCruzSm += nVlCruzDv
						IF nI == Len( aParcelas ) .AND.  (nVlCruz - nVlCruzSm <> 0)
							nVlCruzDv += (nVlCruz - nVlCruzSm)
						EndIf
						aAdd( aSE1, { 'E1_VLCRUZ ', nVlCruzDv , ".T." } )
					EndIf

				EndIf

				aPercent := J203PerNat(cNatHon, NXA->NXA_CLIPG, NXA->NXA_LOJPG)

				If aPercent[1] > 0.00
					aAdd( aSE1, { 'E1_BASEIRF', aParcelas[nI][2] , ".T." } )
				EndIf
				If aPercent[2] > 0.00
					aAdd( aSE1, { 'E1_BASEPIS', aParcelas[nI][2] , ".T." } )
				EndIf
				If aPercent[3] > 0.00
					aAdd( aSE1, { 'E1_BASECOF', aParcelas[nI][2] , ".T." } )
				EndIf
				If aPercent[4] > 0.00
					aAdd( aSE1, { 'E1_BASECSL', aParcelas[nI][2] , ".T." } )
				EndIf

				dbSelectArea( 'SE1' )
				SE1->( dbSetOrder( 1 ) )

				lMsErroAuto := .F.

				MSExecAuto( { |x,y,z,a| FINA040(x,y,z,a)  } , aSE1, 3, , aRatSEV )

				If lMsErroAuto
					lErro := .T.
					DisarmTransaction()

					cFileLog := NomeAutoLog()
					cMemoErr += MemoRead(cFileLog)

					If !Empty(cFileLog)
						FErase( cFileLog )
					EndIf

					JurErrLog(cMemoErr)

					aRet := {.F., "JA203TIT" }
					Break
				Else
					If __lSX8
						ConFirmSX8()
					EndIf

					//Verifica os impostos e alimenta o array aImpostos
					J203VerImp(aSE1, cTipo , @aImpostos, cFilAnt, "1" ) //O tipo de fatura deve ser lido de parâmetro. Não pode ficar fixo como parâmetro da função. Inclusão do quinto parâmetro para indicar que é uma Fatura.

					If lJA203SE1
						ExecBlock( "JA203SE1", .F., .F. )
					EndIf
				EndIf

			Next nI

		ElseIf cTipoEmi $ "2,3,4" .and. nValorHon > 0  //Minuta de Fatura/Pre Fatura/Minuta de Sócio -> Gera Simulacao de impostos

			RegToMemory("SE1",.T.,,.T.) // Cria variaveis do SE1 para chamada da rotina padrao

			//Faz a carga de valores para a chamada

			SED->(DbSetOrder(1))
			SED->(DbSeek(xFilial("SED")+cNatureza))

			For nI := 1 To Len( aParcelas )

				M->E1_NATUREZ := cNatureza
				M->E1_MULTNAT := "2"
				M->E1_VALOR   := aParcelas[nI][1]
				M->E1_IRRF    := 0.00
				M->E1_ISS     := 0.00
				M->E1_INSS    := 0.00
				M->E1_PIS     := 0.00
				M->E1_COFINS  := 0.00
				M->E1_CSLL    := 0.00
				M->E1_VENCTO  := aParcelas[nI][3]
				M->E1_VENCREA := aParcelas[nI][3]
				M->E1_CLIENTE := SA1->A1_COD
				M->E1_LOJA    := SA1->A1_LOJA

				If NXA->NXA_CMOEDA <> cMoedNac
					M->E1_MOEDA   := Val( NXA->NXA_CMOEDA )
					aValConv	  := JA201FConv(cMoedNac, NXA->NXA_CMOEDA, aParcelas[nI][1], "8", NXA->NXA_DTEMI, NXA->NXA_CFILA,/*cpreft*/, /*cXfilial*/ , NXA->NXA_CESCR, NXA->NXA_COD)	//Utilizado a opção '8' para considerar a mesmas cotações negociadas na fatura - o 'cpreft' é o código da fatura + escritório
					M->E1_TXMOEDA := aValConv[2]
				EndIf

				M->E1_BASEIRF := aParcelas[nI][2]

				If !FA040Natur()
					lErro := .T.
					DisarmTransaction()
				EndIf

				aSE1 := {}
				aAdd( aSE1, { "E1_NATUREZ", M->E1_NATUREZ , NIL } )
				aAdd( aSE1, { "E1_CLIENTE", M->E1_CLIENTE , NIL } )
				aAdd( aSE1, { "E1_LOJA   ", M->E1_LOJA    , NIL } )

				//Verifica os impostos e alimenta o array aImpostos
				J203VerImp(aSE1, "MF", @aImpostos, cFilAnt,"2") // Inclusão do quinto parâmetro para informar que é uma minuta de fatura MF.

			Next nI

		Else
			lErro := .T.
		EndIf

		If !lErro

			RecLock( 'NXA', .F. )

			NXA->NXA_TITGER := '1'
			NXA->NXA_IRRF   := aImpostos[1]
			NXA->NXA_ISS    := aImpostos[2]
			NXA->NXA_INSS   := aImpostos[3]
			NXA->NXA_PIS    := aImpostos[4]
			NXA->NXA_COFINS := aImpostos[5]
			NXA->NXA_CSLL   := aImpostos[6]

			aPercent := J203PerNat(cNatHon, NXA->NXA_CLIPG, NXA->NXA_LOJPG)

			NXA->NXA_PIRRF  := Iif (aImpostos[1] > 0.00, aPercent[1], 0)
			NXA->NXA_PPIS   := Iif (aImpostos[4] > 0.00, aPercent[2], 0)
			NXA->NXA_PCOFIN := Iif (aImpostos[5] > 0.00, aPercent[3], 0)
			NXA->NXA_PCSLL  := Iif (aImpostos[6] > 0.00, aPercent[4], 0)
			NXA->NXA_PINSS  := Iif (aImpostos[3] > 0.00, aPercent[5], 0)

			NXA->NXA_DOC    := " "  //
			NXA->NXA_SERIE  := " "  // Campos de associacao a notas fiscais (SD2)
			NXA->NXA_NFGER  := "2"  //

			NXA->(MsUnLock())
			NXA->(DbCommit())

			If lJ170GRAVA
				J170GRAVA("NXA", xFilial("NXA") + NXA->NXA_CESCR + NXA->NXA_COD, "4")
			EndIf

			//Converte os valores do impostos para o valor na moeda da Fatura
			aRet := J203CnvImp( cEscrit,  cFatura )
		EndIf

	End Transaction
Else
	aRet := {.F., "JA203TIT - NXA" }
EndIf


cFilAnt := cFilAtu

dDataBase := dDtBaseAux

RestArea( aAreaSE4 )
RestArea( aAreaSA1 )
RestArea( aAreaNS7 )
RestArea( aArea    )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203CtrAdi
Função utilizada para inserir o valor de adiantamento no controle de adiantamentos.

@author Felipe Bonvicini Conti
@since 17/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203CtrAdi(cNXA_CLIPG, cNXA_LOJPG, cNXA_CMOEDA, cNXA_CBANCO, cNXA_CAGENC, cNXA_CCONTA, cNXA_VSADIA)
Local lRet   := .T.
Local cValor := cNXA_VSADIA
Local oModel
Local aCampos := {}
Local nI
Local cHistorico := SuperGetMV("MV_JHSTCTR",, "")

IF !Empty(cValor)
	oModel := FWLoadModel("JURA069")
	oModel:SetOperation(3)
	oModel:Activate()

	oAux    := oModel:GetModel("NWFMASTER")
	oStruct := oAux:GetStruct()
	aAux	  := oStruct:GetFields()

	aAdd(aCampos, {"NWF_CCLIEN", cNXA_CLIPG} )
	aAdd(aCampos, {"NWF_CLOJA",  cNXA_LOJPG} )
	aAdd(aCampos, {"NWF_CMOE",   cNXA_CMOEDA})
	aAdd(aCampos, {"NWF_VALOR",  cNXA_VSADIA})
	aAdd(aCampos, {"NWF_HIST",   cHistorico} )
	aAdd(aCampos, {"NWF_BANCO",  cNXA_CBANCO})
	aAdd(aCampos, {"NWF_AGENCI", cNXA_CAGENC})
	aAdd(aCampos, {"NWF_CONTA",  cNXA_CCONTA})

	For nI := 1 To Len(aCampos)
		If !(lAux := oModel:SetValue("NWFMASTER", aCampos[nI][1], aCampos[nI][2] ) )
			lRet := .F.
			Exit
		Endif
	Next nI

	If lRet
		If lRet := oModel:VldData()
			oModel:CommitData()
		EndIf
	Else
		aErro := oModel:GetErrorMessage()
	EndIf
	oModel:DeActivate()
EndIF

If !lRet
	aErro := oModel:GetErrorMessage()
	JurMsgErro(STR0118) //"O Controle de Adiantamento não foi inserido!"
EndIF

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} Sair203
Fecha o dialogo oDlgFat

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function Sair203()

NX5->(dbGoTop())
While !NX5->(EOF())
	If NX5->NX5_CODUSR == __cUserId
		JA203Apag()
	EndIf
	NX5->(dbSkip())
EndDo

oDlgFat:End()

If IsInCallStack( 'JURA202' )
	JA202RFilt()
EndIf

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} JA203Exc()
Função para excluir registro da fila de impressão.

@author Luciano Pereira dos Santos
@since 19/09/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203Exc()
Local aArea  := GetArea()

	If ApMsgYesNo(STR0206) // "Deseja excluir o registro da fila de impressão?"

		JA203Apag()

	EndIf

RestArea(aArea)
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203Apag()
Função para excluir registro da fila de e seus vínculos.

@author Luciano Pereira dos Santos
@since 19/09/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA203Apag()
Local aArea  := GetArea()
Local aAreaNXG := NXG->(GetArea())
Local aAreaNX6 := NX6->(GetArea())
Local aAreaNX7 := NX7->(GetArea())

NXG->(DbSetOrder(3)) //NXG_FILIAL+NXG_FILA+NXG_CPREFT
While (NXG->(DbSeek( xFilial('NXG')+NX5->NX5_COD )))
	If RecLock("NXG",.F.)
		If !Empty(NXG->NXG_CFIXO) //Se for fatura de fixo, exclui o registro.
			NXG->(dbdelete())
		Else // Fatura Adicional e Pré-fatura, somente limpa a fila
			NXG->NXG_FILA := ""
		EndIf
		NXG->(MsUnLock())
	EndIf
EndDo

NX6->(DbSetOrder(1)) //NX6_FILIAL+NX6_CFILA+NX6_CMOEDA
While (NX6->(DbSeek(xFilial('NX6')+NX5->NX5_COD)))
	If RecLock("NX6",.F.)
		NX6->(dbdelete())
		NX6->(MsUnLock())
	EndIf
EndDo

NX7->(DbSetOrder(1)) //NX7_FILIAL+NX7_CFILA+NX7_CCLIEN+NX7_CLOJA+NX7_CCASO
While (NX7->(DbSeek( xFilial('NX7')+NX5->NX5_COD ) ))
	If RecLock("NX7",.F.)
		NX7->(dbdelete())
		NX7->(MsUnLock())
	EndIf
EndDo

If RecLock("NX5",.F.)
	NX5->(dbDelete())
	NX5->(MsUnLock())
EndIf

RestArea(aAreaNXG)
RestArea(aAreaNX6)
RestArea(aAreaNX7)
RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203VDESC()
Validacao dos campos de desconto da fila de impressao

@author TOTVS
@since 19/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203VDESC(cCampo)
Local lRet      := .F.
Local oModel    := FWModelActive()
Local oModelNX5 := oModel:GetModel("NX5MASTER")

Do Case
	Case cCampo == "NX5_DESCH"
	If oModelNX5:GetValue("NX5_DESCH") > oModelNX5:GetValue("NX5_VLFATH") .Or. oModelNX5:GetValue("NX5_DESCH") < 0
		lRet := .F.
		JurMsgErro(STR0222) // "O valor de Desconto não pode ser maior que o valor de Honorários ou menor que zero! "
	Else
		lRet := oModelNX5:LoadValue( "NX5_PDESCH", oModelNX5:GetValue("NX5_DESCH") / oModelNX5:GetValue("NX5_VLFATH") * 100 )
	EndIf
	Case cCampo == "NX5_PDESCH"
		If oModelNX5:GetValue("NX5_PDESCH") > 100 .Or. oModelNX5:GetValue("NX5_PDESCH") < 0
			lRet := .F.
		JurMsgErro(STR0222) // "O valor de Desconto não pode ser maior que o valor de Honorários ou menor que zero! "
	Else
		lRet := oModelNX5:LoadValue( "NX5_DESCH", oModelNX5:GetValue("NX5_VLFATH") * oModelNX5:GetValue("NX5_PDESCH") / 100 )
	EndIf
OtherWise
	lRet := .F.
EndCase

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203VACRS()
Validacao dos campos de acrescimo da fila de impressao

@author Daniel Magalhaes
@since 19/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203VACRS(cCampo)
Local lRet      := .F.
Local oModel    := FWModelActive()
Local oModelNX5 := oModel:GetModel("NX5MASTER")

  If oModelNX5:GetValue("NX5_ACRESH") < 0 .Or. oModelNX5:GetValue("NX5_PACREH") < 0
    lRet := .F.
    JurMsgErro(STR0223) // "O valor de Acréscimo não pode ser menor que zero! "
  Else
		Do Case
			Case cCampo == "NX5_ACRESH"
					lRet := oModelNX5:LoadValue( "NX5_PACREH", oModelNX5:GetValue("NX5_ACRESH") / oModelNX5:GetValue("NX5_VLFATH") * 100 )
			Case cCampo == "NX5_PACREH"
				lRet := oModelNX5:LoadValue( "NX5_ACRESH", oModelNX5:GetValue("NX5_VLFATH") * oModelNX5:GetValue("NX5_PACREH") / 100 )
			OtherWise
				lRet := .F.
		EndCase
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203COT()
Função para ajustar cotação a partir da alteração da moeda do pagador
na fila de impressão acionada pelo campo

@author Luciano Pereira dos Santos
@since 31/10/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203COT()
Local lRet 		:= .T.
Local oModel	:= Nil
Local oModelNX5	:= Nil
Local oModelNXG := Nil
Local oModelNX6 := Nil
Local oModelNXR := Nil
Local oModelNX0 := Nil
Local nQtdNXR   := 0
Local nINXG     := 0
Local nINX6     := 0
Local nINXR     := 0
Local lMoeda	:= .F.
Local aConv 	:= {}
Local aCotac	:= {}
Local cFila		:= ""
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,'01' )
Local cPreFat	:= ""
Local aSaveLns	:= {}
Local aDelet	:= {}
Local dDtEmit	:= CToD( '  /  /  ' )
Local u203G

If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
	dDtEmit := u203G[1]
Else
	dDtEmit := u203G
EndIf

If IsInCallStack( 'JURA203' )

	oModel	  := FWModelActive()
	oModelNX5 := oModel:GetModel("NX5MASTER")
	oModelNXG := oModel:GetModel('NXGDETAIL')
	oModelNX6 := oModel:GetModel('NX6DETAIL')
	aSaveLns  := FWSaveRows()

	For nINXG := 1 To oModelNXG:GetQtdLine()
		oModelNXG:GoLine( nINXG )
		lMoeda	:= .F.
		For nINX6 := 1 To oModelNX6:GetQtdLine()
			oModelNX6:GoLine( nINX6 )
			If oModelNXG:GetValue("NXG_CMOE") == oModelNX6:GetValue("NX6_CMOEDA")
				If oModelNX6:IsDeleted()
					oModelNX6:UnDeleteLine()
				EndIf
				lMoeda	:= .T.
				Exit
			EndIf
		Next nINX6

		If !lMoeda
			cMoePag := oModelNXG:GetValue("NXG_CMOE",nINXG)
			cMoeFat := oModelNX5:GetValue("NX5_CMOEFT")
			cFila	:= oModelNX5:GetValue("NX5_COD")

			aConv := JA201FConv(cMoeFat, cMoePag, 1000, "1", dDtEmit , /*cFila*/ , /*cCodCont*/, /*cXFilial*/ )

			If cMoePag <> cMoedaNac
				aConv[1] := cMoePag
				aAdd(aCotac,aConv)
				JA203INNX6(cFila, aCotac )
			EndIf
		EndIf
		//atualiza a data de vencimento em caso de alteração de moeda e/ou condição de pagamento
		If oModelNXG:IsFieldUpdated('NXG_CMOE') .or. oModelNXG:IsFieldUpdated('NXG_CCDPGT')
			JA203VENC()
		EndIf

	Next nINXG

	For nINX6 := 1 To oModelNX6:GetQtdLine()
		lMoeda	:= .F.

		If oModelNX6:GetValue("NX6_ORIGEM",nINX6) == "1"  // Só pode apagar cotações dos pagadores origem = '2'

			For nINXG := 1 To oModelNXG:GetQtdLine()
				If oModelNXG:GetValue("NXG_CMOE", nINXG) == oModelNX6:GetValue("NX6_CMOEDA", nINX6);
					.and. !oModelNXG:IsDeleted( nINXG )
					lMoeda	:= .T.
					Exit
				EndIf
			Next nINXG
		Else
			lMoeda	:= .T.
		EndIF

		If !lMoeda
			aAdd(aDelet, nINX6 )
		EndIf
	Next nINX6

	If !Empty(aDelet)
		oModelNX6:SetNoDeleteLine( .F. )
		For nINX6 := 1 To Len(aDelet)
			oModelNX6:GoLine(aDelet[nINX6])
			oModelNX6:DeleteLine()
		Next nINX6
		oModelNX6:SetNoDeleteLine( .T. )
	EndIf

	FWRestRows( aSaveLns )

ElseIf IsInCallStack( 'JURA202' )
	oModel	  := FWModelActive()
	oModelNXG := oModel:GetModel('NXGDETAIL')
	oModelNXR := oModel:GetModel('NXRDETAIL')
	oModelNX0 := oModel:GetModel('NX0MASTER')

	nQtdNXG   := oModelNXG:GetQtdLine()
	nQtdNXR   := oModelNXR:GetQtdLine()

	cPreFat	  := oModel:GetModel('NX0MASTER'):GetValue("NX0_COD")
	aSaveLns  := FWSaveRows()

	For nINXG := 1 To nQtdNXG
		oModelNXG:GoLine( nINXG )
		lMoeda	:= .F.
		For nINXR := 1 To nQtdNXR
			oModelNXR:GoLine( nINXR )
			If oModelNXG:GetValue("NXG_CMOE") == oModelNXR:GetValue("NXR_CMOEDA")
			    If oModelNXR:IsDeleted()
			    	oModelNXR:UnDeleteLine()
			    EndIf
		    	lMoeda	:= .T.
				Exit
			EndIf
		Next nINXR

		If !lMoeda
			cMoePag := oModelNXG:GetValue("NXG_CMOE",nINXG)

			aConv := JA201FConv(cMoedaNac, cMoePag, 1000, "1", dDtEmit, /*cFila*/ , /*cCodCont*/, /*cXFilial*/ )

			If cMoedaNac != cMoePag

				If !JMdlNewLine(oModelNXR)
					oModelNXR:AddLine(.T.)
				EndIf

				oModelNXR:LoadValue('NXR_FILIAL', xFilial("NXR"))
				oModelNXR:LoadValue('NXR_CPREFT', cPreFat)
				oModelNXR:LoadValue('NXR_CMOEDA', cMoePag )
				oModelNXR:LoadValue('NXR_DMOEDA', JurGetDados('CTO',1,xFilial('CT0')+cMoePag,'CTO_SIMB' ) )
				oModelNXR:LoadValue('NXR_COTAC' , aConv[2] )
				oModelNXR:LoadValue('NXR_ORIGEM', "1" )
				oModelNXR:LoadValue('NXR_ALTCOT', "2" )

			EndIf
		Else
			If oModelNXR:GetValue('NXR_ALTCOT') == "2" // Se a cotação não foi alterada pelo usuário ou por canc de fatura, é atualiza pelo sistema.
				cMoePag := oModelNXG:GetValue("NXG_CMOE",nINXG)
				aConv := JA201FConv(cMoedaNac, cMoePag, 1000, "1", dDtEmit, /*cFila*/ , /*cCodCont*/, /*cXFilial*/ )
				oModelNXR:LoadValue('NXR_COTAC' , aConv[2] )
			EndIf
		EndIf


	Next nINXG


	For nINXR := 1 To oModelNXR:GetQtdLine()
		lMoeda	:= .F.
		If oModelNXR:GetValue("NXR_ORIGEM",nINXR) == "1"
			For nINXG := 1 To oModelNXG:GetQtdLine()
				If oModelNXG:GetValue("NXG_CMOE", nINXG) == oModelNXR:GetValue("NXR_CMOEDA", nINXR);
					.and. !oModelNXG:IsDeleted( nINXG )
					lMoeda	:= .T.
					Exit
				EndIf
			Next nINXG

			If !lMoeda
				aAdd(aDelet, nINXR )
			EndIf
	    EndIf
	Next nINXR

	If !Empty(aDelet)
		oModelNXR:SetNoDeleteLine( .F. )
		For nINXR := 1 To Len(aDelet)
			oModelNXR:GoLine(aDelet[nINXR])
			oModelNXR:DeleteLine()
		Next nINXR
		oModelNXR:SetNoDeleteLine( .T. )
	EndIf

	FWRestRows( aSaveLns )

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203VldNXG()
Função para validar os pagadores

@author Felipe Bonvicini Conti
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203VldNXG(cFila, cPreFt, cFatAd, cFixo)
Local aArea := GetArea()
Local lRet  := .T.
Local cQry  := ""
Local aSQL  := {}

	cQry += " SELECT SUM(NXG_PERCEN) SOMA "
	cQry += "   FROM " + RetSqlName( "NXG" ) + " NXG "
	cQry += "  WHERE NXG.NXG_FILIAL = '" + xFilial( "NXG" ) + "' "
	cQry += "    AND NXG.D_E_L_E_T_ = ' ' "
	cQry += "    AND NXG.NXG_FILA   = '" +cFila+ "'"
	If !Empty(cPreFt)
		cQry += "    AND NXG.NXG_CPREFT  = '" +cPreFt+ "'"
	ElseIf !Empty(cFatAd)
		cQry += "    AND NXG.NXG_CFATAD  = '" +cFatAd+ "'"
	ElseIf !Empty(cFixo)
		cQry += "    AND NXG.NXG_CFIXO   = '" +cFixo+ "'"
	EndIf

	aSQL := JurSQL(cQry, "SOMA")

	IF !Empty(aSQL)
		lRet := ( Round(aSQL[1][1],2) == 100.00 )
	EndIF

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203VerImp(aTitulo, cTipo, aImpostos, cfilial, cTipoEmi )
Funcao para alimentar o array de impostos da fatura com base no
titulo a receber posicionado (SE1)

@Param aTitulo    Array com a informacao do titulo gerado
@Param cTipo      Tipo de calculo - FT: Fatura, MF: Minuta de (Pre)Fatura
@Param aImpostos  Valores de impostos para abatimento
@Param cFilial	  Filial do escritório da fatura
@Param cTipoEmi   Tipo de emissão  -->  "1" // Fatura -> Gera o(s) titulo(s) financeiros
                                       |->  "2,3,4" // Minuta de Fatura/Pre Fatura/Minuta de Sócio -> Gera Simulacao de impostos

@author Daniel Magalhaes
@since 07/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203VerImp(aTitulo, cTipo, aImpostos, cfilial, cTipoEmi )
Local aArea		:= GetArea()
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local lRet      := .F.

Local nPosClient := aScan( aTitulo, { |aX| AllTrim(aX[1]) == "E1_CLIENTE" } )
Local nPosLojaCl := aScan( aTitulo, { |aX| AllTrim(aX[1]) == "E1_LOJA"    } )
Local nPosPrefix := aScan( aTitulo, { |aX| AllTrim(aX[1]) == "E1_PREFIXO" } )
Local nPosNumero := aScan( aTitulo, { |aX| AllTrim(aX[1]) == "E1_NUM"     } )
Local nPosParcel := aScan( aTitulo, { |aX| AllTrim(aX[1]) == "E1_PARCELA" } )
Local nPosNaturz := aScan( aTitulo, { |aX| AllTrim(aX[1]) == "E1_NATUREZ" } )

Default aTitulo   := {}
Default aImpostos := { 0, 0, 0, 0, 0, 0 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua o calculo para gravacao na Fatura ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If cTipo == "FT"  // By JPP - 25/02/2014 - 16:25 - Correção neste condição. Deve ser por tipo de emissão e não por tipo de cálculo. Esta função também é chamado do fonte JURA204.PRW
If cTipoEmi = "1" // Fatura -> Gera o(s) titulo(s) financeiros // By JPP - 25/02/2014 - 16:25
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica os dados do titulo a receber ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosClient == 0;
	   .Or. nPosLojaCl == 0;
	   .Or. nPosPrefix == 0;
	   .Or. nPosNumero == 0;
	   .Or. nPosParcel == 0;
	   .Or. nPosNaturz == 0

		//Titulo sem informacoes
		lRet := .F.
	Else

		cQuery := "Select SE1.E1_IRRF, SE1.E1_ISS, SE1.E1_INSS, SE1.E1_PIS, SE1.E1_COFINS, SE1.E1_CSLL"
		cQuery += " from " + RetSqlName("SE1") + " SE1"
		cQuery += " where SE1.E1_FILIAL = '"  + FWxFilial("SE1",cfilial) + "'"
		cQuery +=   " and SE1.E1_CLIENTE = '" + aTitulo[nPosClient][02] + "'"
		cQuery +=   " and SE1.E1_LOJA = '"    + aTitulo[nPosLojaCl][02] + "'"
		cQuery +=   " and SE1.E1_PREFIXO = '" + aTitulo[nPosPrefix][02] + "'"
		cQuery +=   " and SE1.E1_NUM = '"     + aTitulo[nPosNumero][02] + "'"
		cQuery +=   " and SE1.E1_PARCELA = '" + aTitulo[nPosParcel][02] + "'"
		cQuery +=   " and SE1.E1_TIPO = '" + cTipo + "'"
		cQuery +=   " and SE1.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery(cQuery, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )

		While !(cAliasQry)->(Eof())

			aImpostos[1] += (cAliasQry)->E1_IRRF
			aImpostos[2] += (cAliasQry)->E1_ISS
			aImpostos[3] += (cAliasQry)->E1_INSS
			aImpostos[4] += (cAliasQry)->E1_PIS
			aImpostos[5] += (cAliasQry)->E1_COFINS
			aImpostos[6] += (cAliasQry)->E1_CSLL

			(cAliasQry)->(DbSkip())
		EndDo

		(cAliasQry)->(DbCloseArea())

	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua o calculo para gravacao da Minuta de (Pre)Fatura ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else // "2,3,4" // Minuta de Fatura/Pre Fatura/Minuta de Sócio -> Gera Simulacao de impostos  // By JPP - 25/02/2014 - 16:25 - Correção na condição. //cTipo == "MF"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica os dados do titulo a receber ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosClient == 0;
	   .Or. nPosLojaCl == 0;
	   .Or. nPosNaturz == 0

		//Titulo sem informacoes
		lRet := .F.
	Else

		SA1->(DbSetOrder(1))

		If lRet := SA1->( DbSeek(xFilial("SA1") + aTitulo[nPosClient][02] + aTitulo[nPosLojaCl][02]) )

			If M->E1_IRRF <> 0 .And. SA1->A1_RECIRRF == "1"
				aImpostos[1] += M->E1_IRRF
			EndIf

			If M->E1_ISS <> 0 .And. SA1->A1_RECISS == "1"
				aImpostos[2] += M->E1_ISS
			EndIf

			If M->E1_INSS <> 0 .And. SA1->A1_RECINSS == "S"
				aImpostos[3] += M->E1_INSS
			EndIf

			If M->E1_PIS <> 0 .And. SA1->A1_RECPIS == "S"
				aImpostos[4] += M->E1_PIS
			EndIf

			If M->E1_COFINS <> 0 .And. SA1->A1_RECCOFI == "S"
				aImpostos[5] += M->E1_COFINS
			EndIf

			If M->E1_CSLL <> 0 .And. SA1->A1_RECCSLL == "S"
				aImpostos[6] += M->E1_CSLL
			EndIf

		EndIf

	EndIf

EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J202VLPAG()
Função para validar a alteração do pagador.

@author Luciano Pereira dos Santos
@since 09/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203VLPAG()
Local lRet 	:= .T.

If !Empty(FwFldGet("NXG_CFATUR")) .OR. !Empty(FwFldGet("NXG_CESCR"))
	JurMsgErro(STR0208) //"Não é possível alterar um pagador com fatura emitida!"
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203StartBG
Cria a tabela temporaria de geração de pré.

@author Felipe Bonvicini Conti
@since 23/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203StartBG()
Local aStruct := {}
Local cParams := ""
Local cFileTMP  := ""
Local cCommand  := ""
Local lP10    	:= (GetVersao(.F.) == 'P10')
Local cRmtExe   := ""

	Aadd(aStruct,{"TIPO",    "C",1, 0}) // F="Relat Faturamento"; C="Carta"; R="Recibo"; E="EXIT"
	Aadd(aStruct,{"IMPRE",   "C",1, 0}) // 1="Impressora"; 2="Tela"; 3="Nenhum"
	Aadd(aStruct,{"PARAMS",  "M",10,0}) // aParams
	Aadd(aStruct,{"OPERA",   "C", 3,0}) // nCodPera - código para gravar os documentos refeitos.

	cFileTMP := CriaTrab(,.F.)
	dbCreate( cFileTMP+GetDbExtension(), aStruct )

	cParams  := cFileTMP +"||"+__cUserID+"||"+cEmpAnt+"||"+cFilAnt

	If lP10
		cCommand := "TOTVSSMARTCLIENT.exe"
	Else
		cCommand := "SMARTCLIENT.exe"
	EndIf

	cCommand += " -Q -P=U_J203GeraRpt -E=" + GetEnvServer() + " -A=" + cParams + " -M" // Multiplas Instancias

    cRmtExe	:= GetRemoteIniName()

	If ( GetRemoteType() == 2 )
		cRmtExe := Subs(cRmtExe, At(':', cRmtExe)+1 )
		cRmtExe := Subs(cRmtExe, 1, Rat('/', cRmtExe) ) + cCommand
	Else
		cRmtExe := Subs(cRmtExe, 1, Rat('\', cRmtExe) ) +  cCommand
	EndIf

	WinExec(cRmtExe)


Return cFileTMP

//-------------------------------------------------------------------
/*/{Protheus.doc} J203GeraRpt
Emissão de relatórios por SmartClient secundário.

@author Felipe Bonvicini Conti
@since 25/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
User Function J203GeraRpt(cParams)
Local aAux     := {}
Local lExit    := .F.
Local nVezes   := 0
Local cFileTMP := ""
Local cUser    := ""
Local aParam
Local nNext
Local cEmpAux
Local cFilAux, nI

	PtInternal(1, "J203GeraRpt: Start " )

	aParam := StrToArray(cParams, "||")

	cFileTMP   := aParam[1]
	cUser      := aParam[2]
	cEmpAux    := aParam[3]
	cFilAux    := aParam[4]

	RpcSetType(3)
	RpcSetEnv(cEmpAux, cFilAux)

	__cUserId	:= cUser

	If File(cFileTMP+GetDbExtension())
		DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
		If NetErr()
			ConOut("J203GeraRpt: Problema ao abrir tabela temporaria")
		EndIf
	EndIf

	While !KillApp()

		PtInternal(1, "J203GeraRpt: GetNext on " + cFileTMP )

		nNext := GetNext(cFileTMP)
		IIF(LOG, ConOut("J203GeraRpt: On KillApp() / TIME() == "+TIME()+" / cNext == "+AllTrim(Str(nNext))+" / cFileTMP == "+cFileTMP), )
		If nNext > 0
			(cFileTMP)->(dbGoto(nNext))

			IIF(LOG, ConOut("J203GeraRpt: On KillApp() / (cFileTMP)->TIPO == "+(cFileTMP)->TIPO), )

			PtInternal(1, "J203GeraRpt: Print " )

			Do case
				Case AllTrim((cFileTMP)->TIPO) == "F" // Relat. Fatura
					PtInternal(1, "J203GeraRpt: Print - " + (cFileTMP)->TIPO )
					aAux  := JurSToA((cFileTMP)->PARAMS, "/$\", .F.)
					JA203RELAT( aAux, AllTrim((cFileTMP)->IMPRE) )
				Case AllTrim((cFileTMP)->TIPO) == "C" // Carta
					PtInternal(1, "J203GeraRpt: Print - " + (cFileTMP)->TIPO )
					aAux  := JurSToA((cFileTMP)->PARAMS, "/$\", .F.)
					JA203CARTA( aAux, AllTrim((cFileTMP)->IMPRE) )
				Case AllTrim((cFileTMP)->TIPO) == "R" // Recibo
					PtInternal(1, "J203GeraRpt: Print - " + (cFileTMP)->TIPO )
					aAux  := JurSToA((cFileTMP)->PARAMS, "/$\", .F.)
					JA203RECIB( aAux, AllTrim((cFileTMP)->IMPRE) )
				Case AllTrim((cFileTMP)->TIPO) == "D" // Gera Documentos NXM
					PtInternal(1, "J203GeraRpt: Print - " + (cFileTMP)->TIPO )
					aAux  := JurSToA((cFileTMP)->PARAMS, "/$\", .F.)
					J204GetDocs( aAux[4], aAux[3], aAux, (cFileTMP)->OPERA )
				Case AllTrim((cFileTMP)->TIPO) == "E" // Exit
					lExit := .T.

			EndCase
			(cFileTMP)->(dbRLock())
			(cFileTMP)->(dbDelete())
			(cFileTMP)->(dbRUnLock())

		Else
			PtInternal(1, "J203GeraRpt: Idle " )
			Sleep(5000)
		EndIF

		If lExit
			PtInternal(1, "J203GeraRpt: Out " )
			Exit
		EndIf

		nVezes += 1
		IIF(LOG, ConOut("J203GeraRpt: On KillApp() / nVezes == "+Str(nVezes)), )
	End

	(cFileTMP)->(dbCloseArea())

	For nI := 1 to 100
		PtInternal(1, "J203GeraRpt: Try Erase "+cFileTMP+".fpt" )
		FErase(cFileTMP+".fpt")
		If FCLOSE( FOpen(cFileTMP+GetDbExtension() , 264 ) ) .And. FErase(cFileTMP+GetDbExtension()) == -1
			ConOut('J203GeraRpt: Falha na deleção do Arquivo ( FError'+str(ferror(),4)+') - ' + allTrim(Str(nI)))
		Else
			IIF(LOG, ConOut("J203GeraRpt: On KillApp() / Deve ter matado!"), )
			Exit
		Endif
		PtInternal(1, "J203GeraRpt: Try Erase again! "+cFileTMP+".fpt" )
		Sleep(10000)
	Next

	PtInternal(1, "J203GeraRpt: Finish " )

Return

Static Function GetNext(cFileTMP)
Local nRecno     := 0
Local nRecnoEXIT := 0

	//SET DELETED ON

	(cFileTMP)->(dbSkip())
	(cFileTMP)->(dbGotop())

	IIF(LOG, ConOut("J203GeraRpt: On GetNext() / RecCount() == "+AllTrim(Str((cFileTMP)->(RecCount())))), )
	While (cFileTMP)->(!Eof())

		If !(cFileTMP)->(Deleted())

			If (cFileTMP)->TIPO == "E" // EXIT
				nRecnoEXIT := (cFileTMP)->(Recno())
			Else
				nRecno := (cFileTMP)->(Recno())
				Exit
			EndIF

		EndIf
		(cFileTMP)->(dbSkip())

	End

	If nRecnoEXIT > 0 .And. nRecno == 0
		nRecno := nRecnoEXIT
	EndIF

	//SET DELETED OFF

Return nRecno

//-------------------------------------------------------------------
/*/{Protheus.doc} J203StartBG
Adiciona a tabela temporária a fatura a ser gerada o relatório.

@author Felipe Bonvicini Conti
@since 23/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203ADDREL(cFileTMP, cTipo, aParams, cCodOpr)
Local lRet := .F.

	If File(cFileTMP+GetDbExtension())
		cFileTMP := AllTrim( cFileTMP )
		If Select(cFileTMP)==0
			DbUseArea(.T.,,cFileTMP,cFileTMP,.T.,.F.)
			If NetErr()
				ConOut("J203ADDREL: Problema ao abrir tabela temporaria")
			EndIf
		EndIf

		//(cFileTMP)->(dbAppend())
		//(cFileTMP)->(dbRLock())

		RecLock(cFileTMP,.T.)
		(cFileTMP)->PARAMS := AtoC(aParams, "/$\") + "/$\"
		(cFileTMP)->TIPO   := cTipo
		(cFileTMP)->IMPRE  := aParams[19]
		(cFileTMP)->OPERA  := cCodOpr
		(cFileTMP)->(MsUnlock())

		//(cFileTMP)->(dbRUnlock())
		//(cFileTMP)->(dbCommitAll())
		(cFileTMP)->(dbCloseArea())

		lRet := .T.
	EndIf

Return lRet

Static function J203CorrNil(aArray)
Local aRet := {}
Local nI

	If !Empty(aArray)
		For nI := 1 to Len(aArray)
			aAdd(aRet, aArray[nI])
			If aRet[nI] == Nil
				aRet[nI] := " "
			EndIf
		Next
	EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA203VENC()
Rotina para atualizar data de Vencimento do pagador em caso de alteração
de moeda ou condição de pagamento

@author Luciano Pereira dos Santos
@since 25/01/12
@version 1.0
/*/
//-------------------------------------------------------------------

Function JA203VENC()
Local aArea     := GetArea()
Local lRet		:= .T.
Local oModel	:= Nil
Local oModelNX5 := Nil
Local oModelNXG := Nil
Local dPart		:= ctod ('  /  /  ')
Local dDtVenc	:= ctod ('  /  /  ')
Local cCndPgInt := SuperGetMv('MV_JCPGINT')
Local cCndPgNac := SuperGetMv('MV_JCPGNAC')
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,01)
Local cCond 	:= ""
Local cParam	:= ""
Local aCond 	:= {}

If IsInCallStack( 'JURA203' )

	oModel    := FWModelActive()
	oModelNXG := oModel:GetModel('NXGDETAIL')
	oModelNX5 := oModel:GetModel('NX5MASTER')
	cCond     := oModelNXG:GetValue("NXG_CCDPGT")
	cMoeda    := oModelNXG:GetValue("NXG_CMOE")

	If Empty(cCond) .Or. (__ReadVar == 'M->NXG_CMOE' .and. Empty(cCond))
		If cMoeda == cMoedaNac
			cCond  := cCndPgNac
			cParam := "MV_JCPGNAC"
		Else
			cCond  := cCndPgInt
			cParam := "MV_JCPGINT"
		EndIf

		aCond := JurGetDados("SE4",1,Xfilial("SE4")+cCond,{"E4_CODIGO","E4_DESCRI" })
		If Empty(aCond)
			lRet := .F.
			JurMsgErro(STR0212 + cParam + STR0213 ) //"A condição de pagamento usada no parametro "+ cParam +" não é válida!"
		Else
			lRet := lRet .And. oModelNXG:LoadValue( "NXG_CCDPGT", aCond[1] )
			lRet := lRet .And. oModelNXG:LoadValue( "NXG_DCDPGT", aCond[2] )

			If !lRet
				JurMsgErro(STR0214 + cParam) //"Não foi possível usar a condição especificada no parametro " + cParam
			EndIf
		EndIF
	EndIf

	If lRet
		If !Empty(oModelNX5:GetValue("NX5_CPREFT")) .Or. !Empty(oModelNX5:GetValue("NX5_CFATAD"))
			dDtVenc := J203VENCLI(cCond, cMoeda)

		ElseIf !Empty(oModelNX5:GetValue("NX5_CFIXO"))
			dPart := JurGetDados("NT1",1,xFilial("NT1")+oModelNX5:GetValue("NX5_CFIXO"),"NT1_DATAVE")
			dDtVenc := J203VENCLI(cCond, cMoeda, dPart )

		EndIf

		lRet := oModelNXG:LoadValue( "NXG_DTVENC", dDtVenc )

		If !lRet
			JurMsgErro(STR0211) //"Não foi possível atualizar a data de vencimento!"
		EndIf
	EndIf

EndIF

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203VldVenc()
Função para verificar a data de Vencimento e menor que a data de Emissão

@Params		cFila Fila de emissão

@Returns	.F. se algum dos pagadores esta com data de vencimento menor
			que a data de emissão.

@author Luciano Pereira dos Santos

@since 25/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203VldVenc(cFila, cPreFt, cFatAd, cFixo)
Local lRet 		:= .T.
Local cQry 		:= ""
Local aSQL 		:= {}
Local nI		:= 0
Local dDtEmiss 	:= CToD( '  /  /  ' )
Local lDtMenor	:= .F.
Local u203G

If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
	dDtEmiss := u203G[1]
Else
	dDtEmiss := u203G
EndIf


	cQry += "SELECT NXG.NXG_DTVENC "+CRLF
	cQry +=  " FROM " + RetSqlName( "NXG" ) + " NXG "+CRLF
	cQry +=  " WHERE NXG.NXG_FILIAL = '" + xFilial( "NXG" ) + "' "+CRLF
	cQry +=    " AND NXG.D_E_L_E_T_ = ' ' "+CRLF
	cQry +=    " AND NXG.NXG_FILA   = '" +cFila+ "' "+CRLF
	If !Empty(cPreFt)
		cQry += " AND NXG.NXG_CPREFT  = '" +cPreFt+ "'"
	ElseIf !Empty(cFatAd)
		cQry += " AND NXG.NXG_CFATAD  = '" +cFatAd+ "'"
	ElseIf !Empty(cFixo)
		cQry += " AND NXG.NXG_CFIXO   = '" +cFixo+ "'"
	Else
		cQry += " AND 1=2"
	EndIf
	cQry += "    GROUP BY NXG.NXG_DTVENC "+CRLF

	aSQL := JurSQL(cQry, {"NXG_DTVENC"} )

	For nI := 1 to Len(aSQL)

		lDtMenor := lDtMenor .OR. (!Empty(aSQL[nI][1]) .And. sTod(aSQL[nI][1]) < dDtEmiss)

	Next nI

If lDtMenor
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203WVenc()
Função para habilitar o campo NXG_DTVENC para edição caso a condição
tenha apenas uma parcela

@Params		cFila Fila de emissão

@Returns	.F. se a condição retornar mais de uma parcela.

@author Luciano Pereira dos Santos

@since 25/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203WVenc()
Local aArea     := GetArea()
Local lRet		:= .T.
Local aParcela	:= {}
Local oModel	:= Nil
Local oModelNXG := Nil
Local dtEmiss	:= stod("  /  /    ")
Local cCond 	:= ""
Local cCndPgInt := SuperGetMv('MV_JCPGINT')
Local cCndPgNac := SuperGetMv('MV_JCPGNAC')
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,01)
Local cMoeda	:= ""
Local u203G

If IsInCallStack( 'JURA203' )
	oModel		:= FWModelActive()
	oModelNXG	:= oModel:GetModel('NXGDETAIL')
	cCond		:= oModelNXG:GetValue("NXG_CCDPGT")
	cMoeda		:= oModelNXG:GetValue("NXG_CMOE")

	If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
		dtEmiss := u203G[1]
	Else
		dtEmiss := u203G
	EndIf

	If Empty(cCond)
		If cMoeda == cMoedaNac
			cCond := cCndPgNac
		Else
			cCond := cCndPgInt
		EndIf

		cCond := JurGetDados("SE4",1,Xfilial("SE4")+cCond,"E4_CODIGO")
    	If Empty(cCond)
        	lRet := .F.
    	EndIF
	EndIf

    If lRet
		aParcela := Condicao( 1000 , cCond,, dtEmiss )

		If Len(aParcela) > 1
			lRet := .F.
		EndIf
	EndIf

ElseIf IsInCallStack( 'JURA033' )
	lRet := __ReadVar == 'M->NXG_DTVENC'

Else
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203WVenc()
Função para validar os endereços

@Params		aCliente Array de Cliente e Loja

@Return	lRet

@author Jacques Alves Xavier

@since 05/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203ValEnd(aCliente)
Local lRet    := .T.
Local A1END	  := ''
Local A1EST	  := ''
Local A1CEP	  := ''
Local A1PAIS  := ''
Local A1CGC	  := ''
Local NUHENDI := ''
Local A1TIPO  := ''
Local nI      := 0

	For nI := 1 to Len(aCliente)
		//Validar Endereço - SA1
		A1END	:= JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_END')
		A1EST	:= JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_EST')
		A1CEP	:= JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_CEP')
		A1PAIS	:= JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_PAIS')
		A1CGC	:= JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_CGC')
		A1TIPO	:= JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_TIPO')
		A1PESS  := JurGetDados('SA1',1,xFilial('SA1')+aCliente[ni][1]+aCliente[ni][2], 'A1_PESSOA')
		NUHENDI	:= JurGetDados('NUH',1,xFilial('NUH')+aCliente[ni][1]+aCliente[ni][2], 'NUH_ENDI')

		If A1TIPO == 'X' .AND. Empty(NUHENDI)
			lRet := JA203INEND( aCliente[ni][1],aCliente[ni][2] )

		ElseIf A1TIPO != 'X' .AND. (Empty(A1END) .OR. Empty(A1EST) .OR. Empty(A1CEP) .OR. ;
		      									Empty(A1PAIS) .OR. Empty(A1CGC) .OR. !J203TpPess(A1PESS,A1CGC,.T.)  )
			lRet := JA203INEND( aCliente[ni][1],aCliente[ni][2] )
		EndIf

		If !lRet
			Exit
		EndIf

	Next nI

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203PerNat()
Função para buscar os pencentuais de impostos

@Params		cNatureza Natureza

@author Felipe Bonvicini Conti

@since 28/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203PerNat(cNatureza, cCliPag, cLojPag)
Local aRet   := {0,0,0,0,0}
Local cQry   := ""
Local aSQL   := {}
Local nCliIR := 0

	cQry += "SELECT ED_PERCIRF, ED_PERCPIS, ED_PERCCOF, ED_PERCCSL, ED_PERCINS "
	cQry +=		" FROM "+RetSqlName("SED")
	cQry +=		" WHERE D_E_L_E_T_ = ' ' "
	cQry +=		  " AND ED_FILIAL  = '"+xFilial("SED")+"' "
	cQry +=		  " AND ED_CODIGO  = '"+cNatureza+"' "

	aSql := JurSQL(cQry, {"ED_PERCIRF", "ED_PERCPIS", "ED_PERCCOF", "ED_PERCCSL", "ED_PERCINS"})
	If !Empty(aSql)
		aRet[1] := IIF(Empty(aSql[1][1]), 0, Val(AVKEY(aSql[1][1], "NXA_PIRRF")) )
		aRet[2] := IIF(Empty(aSql[1][2]), 0, Val(AVKEY(aSql[1][2], "NXA_PPIS")) )
		aRet[3] := IIF(Empty(aSql[1][3]), 0, Val(AVKEY(aSql[1][3], "NXA_PCOFIN")) )
		aRet[4] := IIF(Empty(aSql[1][4]), 0, Val(AVKEY(aSql[1][4], "NXA_PCSLL")) )
		aRet[5] := IIF(Empty(aSql[1][5]), 0, Val(AVKEY(aSql[1][5], "NXA_PINSS")) )
	EndIf

	nCliIR	:= JurGetDados('SA1',1,xFilial('SA1')+cCliPag+cLojPag, 'A1_ALIQIR')

	If nCliIR > 0.00
	  aRet[1] := nCliIR
	EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203VlDt()
Função para validar data de vencimento.


@author Luciano Pereira dos Santos

@since 08/05/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203VlDt()
Local lRet   := .F.
Local dData  := M->NXG_DTVENC
Local dDtMin := CToD( '  /  /  ' )
Local u203G

If Valtype(u203G := JURA203G( 'FT', Date(), 'FATEMI'  )) = "A"
	dDtMin := u203G[1]
Else
	dDtMin := u203G
EndIf

If dData >= dDtMin
	lRet := .T.
	JurMsgErro(STR0224) //"Data de vencimento menor que máxima data de emissão!"
EndIf

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc}  J203CnvImp()
Função converter os impostos na moeda da Fatura com base na cotação
dos Titulos.

@author Luciano Pereira dos Santos
@since 29/05/12
@version 1.0
*/
//-------------------------------------------------------------------
Function J203CnvImp(cEscr, cFatura )
Local aRet		 := {.T.,'J203CnvImp'}
Local aArea 	 := GetArea()
Local aAreaNXA   := NXA->(GetArea())
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01' )
Local aConvImp   := {}

//mesmo que não seja cobrado impostos em moeda estrangeira,
//o impostos são convertidos para evitar o erro ao somar valores em moedas diferentes
NXA->( dbSetOrder(1) )
If (NXA->( DbSeek( xFilial("NXA") + cEscr + cFatura  ) ))

	IF NXA->NXA_CMOEDA != cMoedaNac
		aConvImp   := JA201FConv(NXA->NXA_CMOEDA, cMoedaNac, 1000, "8", NXA->NXA_DTEMI, NXA->NXA_CFILA,/*cpreft*/, /*cXfilial*/ , NXA->NXA_CESCR, NXA->NXA_COD) //Utilizado a opção '8' para considerar a mesmas cotações negociadas na fatura - o 'cpreft' é o código da fatura + escritório
		RecLock('NXA',.F.)
		NXA->NXA_IRRF   	:= NXA->NXA_IRRF   * (aConvImp[2] / aConvImp[3])
		NXA->NXA_ISS    	:= NXA->NXA_ISS    * (aConvImp[2] / aConvImp[3])
		NXA->NXA_INSS   	:= NXA->NXA_INSS   * (aConvImp[2] / aConvImp[3])
		NXA->NXA_PIS    	:= NXA->NXA_PIS    * (aConvImp[2] / aConvImp[3])
		NXA->NXA_COFINS 	:= NXA->NXA_COFINS * (aConvImp[2] / aConvImp[3])
		NXA->NXA_CSLL   	:= NXA->NXA_CSLL   * (aConvImp[2] / aConvImp[3])
		NXA->(MsUnLock())
		NXA->(DbCommit())
	EndIf
Else
	aRet := {.F.,'J203CnvImp'}
EndIf

RestArea(aAreaNXA)
RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203GetPCrys()
Função para buscar o caminho da pasta do crystal

@author Felipe Bonvicini Conti

@since 02/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203GetPCrys()
Local cRet := SuperGetMV("MV_JCRYPAS",,"")

	cRet := IIf(Left(cRet, 1 ) == '\', cRet, "\" + cRet)
	cRet := IIf(Right(cRet, 1) == '\', cRet, cRet + "\")

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203GetPFat()
Função para buscar o caminho da pasta dos relatórios da fatura

@author Felipe Bonvicini Conti

@since 02/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203GetPFat(cEsc, cFatura)
Local cRet := SuperGetMV("MV_JPASFAT",,"")

	cRet := IIf(Left(cRet, 1 ) == '\', cRet, "\" + cRet)
	cRet := IIf(Right(cRet, 1) == '\', cRet, cRet + "\")
	cRet	:= cRet + J203GetPGrp(cEsc, cFatura)
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J203GetPGrp()
Função para buscar o caminho da pasta dos relatórios da fatura

@author Felipe Bonvicini Conti

@since 02/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203GetPGrp(cEscr, cFatura)
Local aAreaNXA	:= NXA->(GetArea())
Local cPasta 	:=  SuperGetMV("MV_JPASGRF",,"")
Local cRet 		:= ""
Local aCampos	:= JurSToA( cPasta , "+", .T. )
Local ni		:= 0
Local nMax		:= 0

	If !Empty(cPasta) .AND. !Empty(cEscr) .AND. !Empty(cFatura)
		dbSelectArea('NXA')
		//cEscr := cEscr + Space(TamSx3('NXA_CESCR')[1] - len(cEscr) )
		NXA->( dbSetOrder(1) )
		If (NXA->( DbSeek( xFilial("NXA") + cEscr + cFatura  ) ))
			nMax	:= len(aCampos)
			For ni := 1 to nMax
				cRet := cRet + NXA->&( aCampos[ni] )
				If  ni < nMax
					cRet := cRet + "_"
				EndIf
			Next ni
			cRet := Alltrim(cRet) + "\"
		Else
			CONOUT( "Fatura não encontrada: '" +  cEscr + "'-'" + cFatura +"'")
		EndIF
	EndIf

	RestArea(aAreaNXA)
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J203OpenPDF()
Função para abrir o pdf

@author Felipe Bonvicini Conti

@since 03/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203OpenPDF(cArquivo, cEsc, cFatura)
Local lRet   := .T.
Local cRoot2 := GetSrvProfString("RootPath","")
Local cRoot  := IIf( Empty(GetMV("MV_JIMGFT", , "")), cRoot2, GetMV("MV_JIMGFT", , "") )
Local nErro	:= 0
Local cPath := cRoot+J203GetPFat(cEsc, cFatura)
Local cMsg	:= ""

	nErro	:= ShellExecute("open", cPath+cArquivo, cPath, cRoot+J203GetPFat(cEsc, cFatura), 1)

	Do Case
		Case nErro =   2
			cMsg := 'file not found'
		Case nErro =   3
			cMsg := 'path not found'
		Case nErro =   5
			cMsg := 'access denied'
		Case nErro =   8
			cMsg := 'not enough memory'
		Case nErro =   32
			cMsg := 'dynamic-link library not found'
		Case nErro =   26
			cMsg := 'sharing violation'
		Case nErro =   27
			cMsg := 'filename association incomplete or invalid'
		Case nErro =   28
			cMsg := 'DDE request timed out'
		Case nErro =   29
			cMsg := 'DDE transaction failed'
		Case nErro =   30
			cMsg := 'DDE busy'
		Case nErro =   31
			cMsg := 'no application associated with the given filename extension'
		Otherwise //Tela
			cMsg := 'Undefined Error'
	EndCase

	If  nErro <= 32
		MsgStop(STR0230 + CRLF + " ("+cPath+cArquivo+") " + CRLF + " Error: " + AllTrim(str( nErro )) + " - " + cMsg ) // "Erro ao abrir o relatório."
		lRet := .F.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203VldCasRev(cPreft)
Função utilizada para validar se algum caso da pré-fatura não esta revisado.

@author Jacques Alves Xavier
@since 11/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203VldCasRev(cPreft)
Local aArea   := GetArea()
Local lRet   := .T.
Local cQry   := ""
Local aCasos := {}
Local nI     := 0

	If !Empty(cPreft)
		cQry := " SELECT  NX1.NX1_CCLIEN, NX1.NX1_CLOJA, NX1.NX1_CCASO "+CRLF
		cQry +=   " FROM " + RetSqlName("NX1") + " NX1 (NOLOCK) "+CRLF
		cQry +=  " INNER JOIN " + RetSqlName("NVE") + " NVE (NOLOCK) ON (NVE.NVE_FILIAL = '" + xFilial("NVE") +"' AND "+CRLF
		cQry +=                                                        " NVE.NVE_CCLIEN = NX1.NX1_CCLIEN AND "+CRLF
		cQry +=                                                        " NVE.NVE_LCLIEN = NX1.NX1_CLOJA AND "+CRLF
		cQry +=                                                        " NVE.NVE_NUMCAS = NX1.NX1_CCASO AND "+CRLF
		cQry +=                                                        " NVE.NVE_REVISA = '2' AND "+CRLF // Casos não revisados
		cQry +=                                                        " NVE.D_E_L_E_T_ = ' ') "+CRLF
		cQry +=  " WHERE NX1.NX1_FILIAL = '" + xFilial("NX1") +"' "+CRLF
		cQry +=    " AND NX1.NX1_CPREFT = '" + cPreft + "' "+CRLF
		cQry +=    " AND NX1.D_E_L_E_T_ = ' ' "+CRLF

		aCasos := JurSQL(cQry, {"NX1_CCLIEN", "NX1_CLOJA", "NX1_CCASO"})

		If Len(aCasos) > 0
			lRet := MsgYesNo(STR0233 + CRLF + STR0055 + ": " + cPreft)// "Existem Casos nesta pré-fatura que foram Remanejados, mas ainda não foram revisados. Deseja prosseguir assim mesmo?"
			If lRet
				For nI := 1 To Len(aCasos)

					NVE->(dbSetOrder(1))
					NVE->(dbSeek(xFilial('NVE') + aCasos[nI][1] + aCasos[nI][2] + aCasos[nI][3] )) // Cliente + Loja + Caso
					RecLock('NVE', .F.)
					NVE->NVE_OBSREV := STR0055 + ": " + cPreft + STR0234 // Pré-Fatura + <Pré-fatura> + enviada para fila com o Caso remanejado não revisado."
					NVE->(MsUnLock())
					//Grava na fila de sincronização
					If lJ170GRAVA
						J170GRAVA("NVE", xFilial("NVE") + aCasos[nI][1] + aCasos[nI][2] + aCasos[nI][3], "4")
					EndIf
				Next nI
				If __lSX8
					ConfirmSX8()
				EndIf
			EndIf
		EndIF

	EndIf

	RestArea(aArea)

Return lRet

Function JurSToA( cString , cDiv, lTiraEsp )
Local aRet 	:= {}
Local cTemp	:= ""
Local aTemp	:= {}
	If lTiraEsp
		aRet := J203CorrNil(StrToArray(cString , cDiv)) //Caracter de divisão de array
	Else
		cTemp	:=  replace( cString , " ","|$%|") //troca os espaços para não perder na função strtoarray
		aTemp  	:= J203CorrNil(StrToArray(cTemp , cDiv))
		aEVal( aTemp,  { | aX | aadd( aRet, replace( aX, "|$%|", " " ) )  }) // Volta os espaços
	EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203DtIni()
Função utilizada para calcular data inicial da parcela de fixo a partir
da data final e do intervalo entre as parcelas.

@Param	dDtFim	- Data Final
@Param	nQtd	- Quantidade de meses para retroagir.

@author Luciano Pereira dos Santos
@since 28/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203DtIni(cDtFim, nQtd)
Local cDtRet := ""
Local nMes := 0
Local nAno := 0

nMes := Month(StoD(cDtFim))
nAno := Year(StoD(cDtFim))

If (nMes >= nQtd)
	cDtRet := StrZero(nAno, 4) + StrZero(nMes + 1 - nQtd, 2) + "01"

ElseIf (nQtd > nMes)

	cDtRet := StrZero(nAno-1, 4) + StrZero((nMes+13) - nQtd, 2) + "01"
EndIf

Return cDtRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203VlDesc()
Função para validar os descontos da pré-fatura

@author Luciano Pereria dos Santos
@since 31/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203VlDesc(cPreFt, cCodFila)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNX0 := NX0->(GetArea())
Local aAreaNX1 := NX1->(GetArea())
Local nDescLin := 0
Local nDescEsp := 0
Local aDescPF  := {}

If !Empty(cPreFt)
	aDescPF := JurGetDados('NX0',1,xFilial('NX0')+cPreFt, {'NX0_DESCON', 'NX0_DESCH'})
	NX1->(DbSetOrder(1))
	If (NX1->( DbSeek( xFilial("NX1") + cPreFt )))
		While NX1->NX1_FILIAL + NX1->NX1_CPREFT == xFilial("NX1") + cPreFt
			nDescLin += NX1->NX1_VDESCO
			nDescEsp += NX1->NX1_VLDESC
			NX1->(DbSkip())
	    EndDo
	EndIf
	If nDescLin != aDescPF[1] //linear
		lRet := .F.
		ApMsgStop(STR0248 + CRLF + STR0235 + AllTrim(cCodFila))  // "A somatória do desconto linear dos casos é diferente do valor no total da pré-fatura." ## "Código da fila: "
	EndIf
	If lRet
		If nDescEsp != aDescPF[2] //Especial
			lRet := .F.
			ApMsgStop(STR0249 + CRLF + STR0235 + AllTrim(cCodFila))  // "A somatória do desconto especial dos casos é diferente do valor no total da pré-fatura." ## "Código da fila: "
		EndIf
	EndIf
EndIf

RestArea(aAreaNX0)
RestArea(aAreaNX1)
RestArea(aArea)

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J203NParc(cContrato)
Rotina para inserir nova parcela para o contrato na emissão de
fatura (JA203Emite) e WO (JURA96).

@param cContrato  Contrato com as parcelas de Fixo
@param cSequenc   Sequencia da parcela (Ultima parcela para JURA096)
@param lJa203NT1  Habilita a execução do ponto de entrada JA203NT1


@author Luciano Pereira dos Santos
@since 18/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203NParc(cContrato, cSequenc, lJA203NT1 )
Local aArea     := GetArea()
Local cQuery    := ""
Local cQryRes   := GetNextAlias()
Local cQuery1   := ""
Local cQryRes1  := ""
Local lRet      := .F.
Local cTipoHon  := ""
Local nPerFix   := 0
Local lExcede   := .F.
Local lEncHon   := .F.
Local lNT0Parce := .F.
Local lParcAut  := .F.
Local lUltParc  := .F.
Local cDataFim  := ""
Local cDataVen  := ""
Local cDataIni  := ""
Local nValorA   := 0
Local nValorB   := 0
Local cTpFat    := ""
Local cParcela  := ""
Local cDescPar  := ""
Local cMoeda    := ""

Default cSequenc  := ""
Default lJA203NT1 := .F.

//Verifica se não existem parcelas pendentes
cQuery := "SELECT R_E_C_N_O_ AS RECNO "
cQuery +=     " FROM " +RetSqlName( 'NT1' )+ " NT1 "
cQuery +=     " WHERE NT1.D_E_L_E_T_  = ' ' "
cQuery +=      " AND NT1.NT1_FILIAL = '"+ xFilial("NT1") +"' "
cQuery +=      " AND NT1.NT1_CCONTR = '"+ cContrato +"'"
cQuery +=      " AND NT1.NT1_SITUAC = '1' "

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

lRet := (cQryRes)->(EOF())

(cQryRes)->(dbCloseArea())

If lRet

	cTipoHon  := JurGetDados("NT0", 1, xFilial("NT0") + cContrato, "NT0_CTPHON")
	lParcAut  := JurGetDados("NRA", 1, xFilial("NRA") + cTipoHon,  "NRA_PARCAT") == '1'
	nPerFix   := JurGetDados("NT0", 1, xFilial("NT0") + cContrato, "NT0_PERFIX")
	lExcede   := JurGetDados("NT0", 1, xFilial("NT0") + cContrato, "NT0_FIXEXC") == '1'
	lEncHon   := JurGetDados("NT0", 1, xFilial("NT0") + cContrato, "NT0_ENCH"  ) == '1'
	lNT0Parce := JurGetDados("NT0", 1, xFilial("NT0") + cContrato, "NT0_PARCE" ) == '2'

	cQryRes1  := GetNextAlias()

	//Verifica a ultima parcela do contrato
	cQuery1 := " SELECT MAX(NT1.NT1_PARC) ULTPARC "
	cQuery1 +=     " FROM " +RetSqlName( 'NT1' )+ " NT1 "
	cQuery1 +=     " WHERE NT1.D_E_L_E_T_  = ' ' "
	cQuery1 +=      " AND NT1.NT1_FILIAL = '"+ xFilial("NT1") +"' "
	cQuery1 +=      " AND NT1.NT1_CCONTR = '"+ cContrato +"' "

	cQuery1 := ChangeQuery(cQuery1, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery1 ), cQryRes1, .T., .F. )

	If !Empty(cSequenc)
		cParcela := JurGetDados("NT1", 1, xFilial("NT1") + cSequenc , "NT1_PARC" )
		lUltParc := (cQryRes1)->ULTPARC == cParcela
	Else
		cParcela := (cQryRes1)->ULTPARC
		lUltParc := .T.
	EndIf

	(cQryRes1)->(dbCloseArea())

	If lParcAut .And. !lEncHon .And. lUltParc .And. lNT0Parce

		NT1->(dbSetOrder(2)) //NT1_FILIAL+NT1_CCONTR+NT1_PARC
		NT1->(dbSeek(xFilial('NT1') + cContrato + cParcela))

		cDataFim := JurDtAdd( DToS(NT1->NT1_DATAFI)	, 'M', nPerFix )
		cDataVen := JurDtAdd( DToS(NT1->NT1_DATAVE)	, 'M', nPerFix )
		cDataIni := J203DtIni(cDataFim, nPerFix)

		nValorA  := NT1->NT1_VALORA
		nValorB  := NT1->NT1_VALORB
		cTpFat   := NT1->NT1_CTPFTU
		cMoeda   := NT1->NT1_CMOEDA

		NT0->(dbSetOrder(1))
		If NT0->( dbSeek(xFilial('NT0') + cContrato ) )
			If !Empty(NT0->NT0_DESPAR) .And. !Empty(NT0->NT0_CIDIO)
				cDescPar := JA096DePar(NT0->NT0_DESPAR, NT0->NT0_CIDIO)
			EndIf
			If Empty(cDescPar)
				cDescPar := STR0041 + StrZero(Val(cParcela)+1,TamSx3('NT1_PARC')[1]) //"Parcela XXXX"
			EndIf
		EndIf

		RecLock( 'NT1', .T. )
		NT1->NT1_FILIAL  := xFilial('NT1')
		NT1->NT1_CCONTR  := cContrato
		NT1->NT1_SEQUEN  := JurGetNum("NT1","NT1_SEQUEN")
		NT1->NT1_PARC    := StrZero(Val(cParcela)+1,TamSx3('NT1_PARC')[1])
		NT1->NT1_DATAIN  := SToD(cDataIni)
		NT1->NT1_DATAFI  := lastday(SToD(cDataFim))
		NT1->NT1_DATAAT  := Date()
		NT1->NT1_VALORB  := nValorB
		NT1->NT1_VALORA  := nValorA
		NT1->NT1_DATAVE  := SToD(cDataVen)
		NT1->NT1_DESCRI  := cDescPar
		NT1->NT1_SITUAC  := '1'
		NT1->NT1_CTPFTU  := cTpFat
		NT1->NT1_CMOEDA  := cMoeda
		NT1->(MsUnlock())

		If lJA203NT1 .And. ExistBlock('JA203NT1')
			ExecBlock('JA203NT1',.F.,.F.)
		EndIf

		If __lSX8
			ConfirmSX8()
		EndIf

		If lExcede // Valor Minimo
			NT0->(dbSetOrder(1))
			If NT0->(dbSeek(xFilial('NT0') + cContrato))
				RecLock( 'NT0', .F. )
				NT0->NT0_DTREFI := SToD(cDataIni)
				NT0->NT0_DTREFF := SToD(cDataFim)
				NT0->NT0_DTVENC := SToD(cDataVen)
				NT0->(MsUnlock())
			EndIf

		EndIf

	EndIf

EndIf

RestArea( aArea )

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} J203HIsFat(cPreFat)
Verifica se todos os pagadores da pré-fatura foram faturados

@Param   cPreFat   Código da pré-fatura

@Return  lRet      .T. se todos os pagadores estão faturados

@author Luciano Pereira dos Santos
@since 16/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203IsFat(cPreFat)
Local lRet    := .T.
Local aArea   := GetArea()

NXG->(dbSetOrder(2)) //NXG_FILIAL, NXG_CPREFT, NXG_CLIPG, NXG_LOJAPG, NXG_CFATAD, NXG_CFIXO
If NXG->(dbSeek(xFilial('NXG') + cPreFat))
	Do While (NXG->NXG_FILIAL + NXG->NXG_CPREFT == xFilial("NXG") + cPreFat)
		If Empty(NXG->NXG_CFATUR) .Or. Empty(NXG->NXG_CESCR)
			lRet  := .F.
			Exit
		EndIf
		NXG->(DbSkip())
	EndDo
Else
	lRet  := .F.
EndIf

RestArea( aArea )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J203CanMin(cCodPre)
Rotina que verifica se existem minutas da pré-fatura para cancelar e
valida o periodo de cancelamento de para as minitas da pré-fatura.

@Param	cCodPre - pré-fatura a ser analisada

@Return  lRet   - .F. Não possui periodo de cancelamento válido.

@author Luciano Pereira dos Santos
@since 08/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203CanMin(cCodPre)
Local lRet       := .T.
Local aRet       := {}
Local aArea      := GetArea()
LoCal cQuery     := ""
Local aMinutas   := {}
Local cMsgErro   := ""
Local cSolucao   := ""
Local cMsg       := ""

cQuery := " SELECT NXA.R_E_C_N_O_ NXA_RECNO "+CRLF
cQuery +=   " FROM "+RetSqlname('NXA')+" NXA "+CRLF
cQuery +=   " WHERE NXA.NXA_FILIAL = '" +xFilial("NXA")+"' "+CRLF
cQuery +=     " AND NXA.NXA_CPREFT = '" + cCodPre + "' "+CRLF
cQuery +=     " AND NXA.NXA_SITUAC = '1' "+CRLF
cQuery +=     " AND NXA.NXA_TIPO IN ('MP','MF','MS') " +CRLF
cQuery +=     " AND NXA.NXA_NFGER = '2' "+CRLF
cQuery +=     " AND NXA.D_E_L_E_T_ = ' ' "+CRLF

aMinutas := JurSQL(cQuery,{'NXA_RECNO'})

If Len(aMinutas) > 0
	If Valtype(aRet := JURA203G( 'FT', Date(), 'FATCAN',,.F.)) == "A"

		If !(lRet := aRet[2])
			If Len(aRet) == 4
				cMsgErro := aRet[3]
				cSolucao := aRet[4]
			EndIf
		EndIf

	EndIf
EndIf

If !lRet
	cMsg := STR0273 + CRLF + cSolucao //"As minutas de pré-fatura não podem ser canceladas sem um periodo de cancelamento aberto."
	JurMsgErro(cMsg)
EndIf

RestArea( aArea )

Return lRet
