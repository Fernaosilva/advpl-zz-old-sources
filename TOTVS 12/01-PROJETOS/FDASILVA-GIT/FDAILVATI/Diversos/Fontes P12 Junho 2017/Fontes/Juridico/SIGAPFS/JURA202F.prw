#INCLUDE "FWMVCDEF.CH"
#INCLUDE "JURA202F.CH"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202F
SubView de Alterar Revisor de Pré-Fatura

@author Rafael Telles de Macedo
@since 17/02/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202F(aAutoParam,lAutomato)
Local oFWMVCWindow := Nil
Local oStructNX0   := FWFormStruct(2, 'NX0')
Local oStructNX1   := FWFormStruct(2, 'NX1')

Local aButton      := {}

Local oModel       := FWLoadModel('JURA202F')
Local oView        := Nil

Local lMarca       := .F.

Default aAutoParam := {}
Default lAutomato  := .F.

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField( "JURA202F_NX0", oStructNX0, "NX0MASTER" )
oView:AddGrid(  "JURA202F_NX1", oStructNX1, "NX1DETAIL" )

oView:CreateHorizontalBox( "FORMFIELD" , 0,,,, )
oView:CreateHorizontalBox( "FORMFOLDER", 100,,,, )

oView:CreateFolder('FOLDER_01',"FORMFOLDER")

oView:SetOwnerView( "JURA202F_NX0" , "FORMFIELD" )
oView:SetOwnerView( "JURA202F_NX1" , "FORMFOLDER")

oView:AddUserButton( STR0002 , 'FORMFOLDER', { || J202FAltRev(oView) } ) // 'Revisores'
oView:AddUserButton( STR0003 , 'FORMFOLDER', { || J202MarcALL(oView, 'NX1DETAIL', "NX1_TKRET") } ) // 'Inverter Marcação'

oView:SetNoInsertLine( 'JURA202F_NX1' )
oView:SetNoDeleteLine( 'JURA202F_NX1' )

oView:SetViewProperty ( '*', "GRIDSEEK" )
oView:SetProgressBar(.T.) 
oView:EnableControlBar(.T.)
oView:SetCloseOnOk({||.T.})

oFWMVCWindow := FWMVCWindow():New()
oFWMVCWindow:SetView( oView )
oFWMVCWindow:SetUseControlBar(.T.)
oFWMVCWindow:SetCentered( .T. )
oFWMVCWindow:SetPos( 0, 0 )
oFWMVCWindow:SetSize( 550, 850 )
oFWMVCWindow:SetTitle( STR0001 )
If (!lAutomato)
	oFWMVCWindow:Activate()
Else
	oModel:Activate()
	J202TMaNX1(oModel,aAutoParam) //JURA202TesteCase
	JA202FCM(oModel) //Commit
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Alterar Revisor de Pré-Fatura

@author Rafael Telles de Macedo
@since 17/02/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNX0 := FWFormStruct( 1, 'NX0' )  // Pré-Fatura
Local oStructNX1 := FWFormStruct( 1, 'NX1' )  // Casos da Pré-Fatura
Local nIndexNX1  := 1

oModel := MPFormModel():New('JURA202F', /*Pre-Validacao*/, /*Pos-Validacao*/, {|oM| JA202FCM(oM)} /*Commit*/,/*Cancel*/)

oStructNX1:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )

oStructNX1:SetProperty( 'NX1_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNX1:SetProperty( 'NX1_SIGLA' , MODEL_FIELD_NOUPD, .F. )
oStructNX1:SetProperty( 'NX1_CPART' , MODEL_FIELD_NOUPD, .F. )
oStructNX1:SetProperty( 'NX1_DPART' , MODEL_FIELD_NOUPD, .F. )
oStructNX1:SetProperty( 'NX1_TKRET' , MODEL_FIELD_INIT, FwBuildFeature( STRUCT_FEATURE_INIPAD, '.F.' ) )

oModel:AddFields('NX0MASTER', /*cOwner*/ , oStructNX0)
oModel:AddGrid  ('NX1DETAIL', 'NX0MASTER', oStructNX1)

oModel:SetRelation( 'NX1DETAIL', { { 'NX1_FILIAL', "xFilial( 'NX1' )" }, ;
																	{ 'NX1_CPREFT', 'NX0_COD' } }, NX1->( IndexKey (nIndexNX1) ) )

oModel:SetOperation( 4 ) // Alteração

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} J202FAltRev
Rotina para alterar o revisor da pré-fatura.

@author Rafael Telles de Macedo
@since 17/02/16
/*/
//-------------------------------------------------------------------
Function J202FAltRev(oView)
Local lRet      := .T.
Local oDlg      := Nil
Local oMainColl := Nil
Local oCodPart  := Nil
Local oDesCPart := Nil
Local oLayer    := FWLayer():new()

If J202FVldGd(oView, "NX1_TKRET", 'NX1DETAIL')
	DEFINE MSDIALOG oDlg TITLE STR0002 FROM 010, 0 TO 150, 355 PIXEL Style DS_MODALFRAME 
	
	//Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
	oLayer:init(oDlg,.F.)
	
	//Cria as colunas do Layer
	oLayer:addCollumn("MainColl",100,.F.)
	oMainColl := oLayer:GetColPanel( 'MainColl' )
	
	oDlg:lEscClose := .F.
	
	oCodPart  := TJurPnlCampo():New(05,20,40 ,20, oMainColl, STR0004, 'RD0_CODIGO',{|| },{|| },Space(TamSx3("RD0_SIGLA")[1]),,,'RD0ATV') //'Sigla Revisor'
	oCodPart:SetChange({|| J202FVldPart(oCodPart, oDesCPart)})
	
	oDesCPart := TJurPnlCampo():New(05,65,100,20, oMainColl, STR0005, 'RD0_NOME'  ,{|| },{|| },,,,) //'Nome Revisor'
	oDesCPart:Enable (.F.)
	
	ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg, {|| Iif(J202FVldRev(oCodPart:GetValue(), oDesCPart:GetValue()),(J202FVldCaso(oView, oCodPart:GetValue()), oDlg:End()), .F. ) },;
	{||oDlg:End()},/*lMsgDel*/,/*aButtons*/, /*nRecno*/, /*calias*/,  /*lMashups*/,  /*lImpCad*/,.F. /*lPadrao*/, /*lHasOk*/ .T. , /*.F.lWalkThru*/ )
Else
	MsgInfo(STR0006, STR0013) //'Selecione o caso para prosseguir com a alteração!'
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202FVldPart()
Campo que dispara esse gatilho do campo de descrição de sigla.

@author Rafael Telles de Macedo
@since 22/02/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202FVldPart(oCodPart, oDesCPart)
Local cCodPart  := oCodPart:GetValue()
Local cDesCPart := oDesCPart:GetValue()

If J202FVldRev(cCodPart, cDesCPart)

	If !Empty(cCodPart)
		oDesCPart:SetValue(JurGetDados("RD0",9,xFilial("RD0") + cCodPart,"RD0_NOME"), cDesCPart )
	Else
		oDesCPart:Clear()
	EndIf

EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J202FVldRev
Rotina para validar o campo de Sigla.

@author Rafael Telles de Macedo
@since 22/02/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202FVldRev(cCodPart, cDesCPart)
Local lRet       := .T.
Local cMsg       := ""
Local aValor     := {}

If lRet := !Empty(cCodPart)
	If lRet := !Empty(JurGetDados("RD0",9,xFilial("RD0") + cCodPart,"RD0_CODIGO"))
		aValor  := JurGetDados("RD0",9,xFilial("RD0") + cCodPart,{"RD0_MSBLQL","RD0_TPJUR","RD0_DTADEM"})
		If aValor[1] == "2" //Participante Ativo 
			If !(aValor[2] == "1") //Não Participa Jurídico 
				lRet := .F.
				cMsg := STR0007 //'Participante não pertence a equipe do Jurídico.'
			EndIf
			If lRet .And. !Empty(aValor[3]) //Demitido
				lRet := .F.
				cMsg := STR0017 //'Participante demitido!'
			EndIf
		Else
			lRet := .F.
			cMsg := STR0008 //'Participante está inativo.' 
		EndIf
	EndIf
Else
	cMsg := STR0009 //'Sigla não preenchida!' 
EndIf
	
If !lRet .And. Empty(cMsg)
	ApMsgAlert(STR0010, STR0013) //'Participante não encontrado!' "Atenção!"
ElseIf !lRet 
	ApMsgAlert(cMsg, STR0013) //"Atenção!"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202FVldCaso
Rotina para fazer verificação do caso ao confirmar.

@author Rafael Telles de Macedo
@since 22/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202FVldCaso(oView, cCodPart)
Local lRet     := .T.
Local lAlt     := .F.

Local cDetail  := 'NX1DETAIL'
Local oModel   := oView:GetModel():GetModel(cDetail)
Local nQtd     := oModel:GetQtdLine()
Local nSavLine := oModel:GetLine()

Local nI       := Nil
Local cCaso    := ''
Local cMsg     := ''
Local cDados   := ''
Local aCaso    := {}

Local cSitPre  := JurGetDados("NX0", 1, xFilial("NX0")+ oModel:GetValue('NX1_CPREFT', 1), "NX0_SITUAC")

If !oModel:IsEmpty()
	For nI := 1 To nQtd
		oModel:GoLine(nI)
		If oModel:GetValue('NX1_TKRET', nI)
			If oModel:GetValue('NX1_SITREV', nI) == '2' //Casos não revisados
				oModel:SetValue("NX1_SIGLA", JurGetDados("RD0", 9, xFilial("RD0")+ cCodPart, "RD0_SIGLA"))
				cMsg := STR0015 + CRLF + Alltrim(oModel:GetValue('NX1_SIGLA', nI)) + " - " + JurGetDados("RD0", 9, xFilial("RD0")+ cCodPart, "RD0_NOME") + CRLF + STR0016 + " - " + oModel:GetValue('NX1_CCASO', nI) //'Revisão Delegada:' 'Caso:'
				J202HIST("99", oModel:GetValue('NX1_CPREFT', nI), JurGetDados("RD0", 9, xFilial("RD0")+ cCodPart, "RD0_CODIGO"), cMsg, "3" ) //'Revisão Delegada:'
				lAlt := .T.
			Else
				AADD(aCaso, nI) //Casos revisados ou revisados parcialmente
			EndIf
		EndIf
	Next
EndIf

If !Empty(aCaso)
	nQtd := Len(aCaso)
	If lRet := MsgYesNo(STR0011) //'Existem casos revisados parcialmente, deseja prosseguir?'
		For nI := 1 To nQtd
			oModel:GoLine(aCaso[nI])
			oModel:SetValue("NX1_SIGLA", JurGetDados("RD0", 9, xFilial("RD0")+ cCodPart, "RD0_SIGLA"))
			cMsg := STR0015 + CRLF + Alltrim(oModel:GetValue('NX1_SIGLA', nI)) + " - " + JurGetDados("RD0", 9, xFilial("RD0")+ cCodPart, "RD0_NOME") + CRLF + STR0016 + " - " + oModel:GetValue('NX1_CCASO', nI) //'Revisão Delegada:' 'Caso:'
			J202HIST("99", oModel:GetValue('NX1_CPREFT', nI), JurGetDados("RD0", 9, xFilial("RD0")+ cCodPart, "RD0_CODIGO"), cMsg, "3") 
		Next
		lAlt := .T.
	EndIf
EndIF

If !lRet .And. !Empty(aCaso)
	cCaso := AtoC(aCaso, ", ")
	MsgInfo( STR0012 + CRLF + cCaso, STR0013) // "Atenção!" "Casos não alterados:"
EndIf

oModel:GoLine(nSavLine)
oView:Refresh(cDetail)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202FVldGd
Rotina para validar o preenchimento da grid.

@author Rafael Telles de Macedo
@since 22/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202FVldGd(oView, cCampo, cDetail)
Local lRet     := .F.
Local oModel   := oView:GetModel():GetModel( cDetail )
Local nQtd     := oModel:GetQtdLine()
Local nSavLine := oModel:GetLine()
Local nI       := Nil

If !oModel:IsEmpty()

	For nI := 1 To nQtd
		oModel:GoLine(nI)
		If oModel:GetValue(cCampo, nI) == .T.
			lRet := .T.
			Exit
		EndIf
	Next
	
	oModel:GoLine(nSavLine)
	oView:Refresh(cDetail)
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202FCM
Executa o commit do modelo e a gravação da pré-fatura na fila de sincronização.

@author Cristina Cintra
@since 19/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202FCM(oModel)
Local lRet    := .T.
Local cCodPre := oModel:GetValue("NX0MASTER", "NX0_COD")
Local cSitPre := oModel:GetValue("NX0MASTER", "NX0_SITUAC")

lRet := FWFormCommit( oModel )

If lRet .And. cSitPre == "C" //Em Revisão
	J170GRAVA("JURA202E", xFilial("NX0") + cCodPre, "4") //Grava na fila de sincronização a alteração do revisor
EndIf

Return lRet

//-------------------------------------------------------------------