#Include "Protheus.ch"
#Include "FwMVCDEF.ch"
#Include "TECA998.ch"

Static oFWSheet

//------------------------------------------------------------------------------
/*/
{Protheus.doc} TECA998

Planilha de cálculo no orçamento de serviços

@sample 	TECA998() 

@param		oModel -> Objeto do modelo
	
@since		22/10/2013       
@version	P11.9
/*/
//------------------------------------------------------------------------------
Function TECA998(oModel)

Local oMdlRh		:= oModel:GetModel("TFF_RH")
Local cManip		:= oMdlRh:GetValue("TFF_CALCMD")
Local cRet			:= ""
Local cModelo		:= ""
Local oDlg
Local oOpcao
Local oBtn
Local nOpcao	:= 1

DEFINE DIALOG oDlg TITLE STR0001 FROM 00,00 TO 110,130 PIXEL //"Planilha"

	oDlg:LEscClose := .F.
	
	oOpcao := TRadMenu():New(05,05,{STR0002,STR0003,STR0004},,oDlg,,,,,,,,45,40,,,,.T.) //'Manipular'#'Executar'#'Novo Modelo'
	
	oOpcao:bSetGet := {|x|IIf(PCount()==0,nOpcao,nOpcao:=x)}
	
	oBtn := TButton():New(35,05,STR0005,oDlg,{||nOpcao,oDlg:End()},60,15,,,.F.,.T.,.F.,,.F.,,,.F. ) //'Confirmar'

ACTIVATE DIALOG oDlg CENTERED

If Empty(cManip) .OR. nOpcao == 3
	
	aModPla := At998ConsP()
	
	lRet := aModPla[1]
    cRet := aModPla[2]
	
	If lRet
		DbSelectArea("ABW")
		DbSetOrder(1)
		
		If DbSeek(xFilial("ABW")+cRet)
			cModelo := ABW->ABW_INSTRU
			If nOpcao == 1 .OR. nOpcao == 3
				At998MdPla(cModelo,oModel)
			Else
				At998ExPla(cModelo,oModel)
			EndIf	
		EndIf
		
	EndIf
		
Else
	
	If nOpcao == 1
		At998MdPla(cManip,oModel)
	Else
		At998ExPla(cManip,oModel)
	EndIf
	
EndIf	

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At998MdPla()

Monta a Planilha de cálculo para manipulação. 

@sample 	At998MdPla() 

@param		cXml, Caracter, Conteúdo do XML
			oModel, Object, Classe do modelo de dados MpFormModel   
	
@since		22/10/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function At998MdPla(cXml,oModel)

Local oFWLayer 
Local oDlg
Local aSize	 		:= FWGetDialogSize( oMainWnd ) 	
Local oWinPlanilha
Local aCelulasBlock := At998Atrib()
Local cTpModelo := ABW->ABW_TPMODP
Local aNickBloq	:= {"TOTAL_RH","TOTAL_MAT_CONS","TOTAL_MAT_IMP","LUCRO"}
Local oMdlRh		:= oModel:GetModel("TFF_RH")
Local nTotMI		:= oMdlRh:GetValue("TFF_TOTMI")
Local nTotMC		:= oMdlRh:GetValue("TFF_TOTMC")
Local bExpor		:= {|| TECA997(oFWSheet) }

	
	DEFINE DIALOG oDlg TITLE STR0006 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL //"Planilha Preço"
	
		oFWLayer := FWLayer():New()
		oFWLayer:init( oDlg, .T. )
		oFWLayer:addLine( "Lin02", 100, .T. )
		oFWLayer:setLinSplit( "Lin02", CONTROL_ALIGN_BOTTOM, {|| } )
		oFWLayer:addCollumn("Col01", 100, .T., "Lin02" )
		oFWLayer:addWindow("Col01", "Win02", STR0001, 100,.F., .f., {|| Nil },"Lin02" ) //'Planilha'
		
		oWinPlanilha := oFWLayer:getWinPanel("Col01"	, "Win02" ,"Lin02")

	
	//---------------------------------------
	// PLANILHA
	//---------------------------------------
	oFWSheet := FWUIWorkSheet():New(oWinPlanilha)
	
	oFWSheet:AddItemMenu(STR0007,bExpor) //'Exportar para Excel'
	
	oFwSheet:SetMenuVisible(.T.,STR0008,50) //"Ações"
	
	If !Empty(cXml) 
		oFWSheet:LoadXmlModel(cXml)
	EndIf
	
	If oFWSheet:CellExists("TOTAL_MAT_IMP")
		oFWSheet:SetCellValue("TOTAL_MAT_IMP", nTotMI)
	EndIf
	
	If oFWSheet:CellExists("TOTAL_MAT_CONS")
		oFWSheet:SetCellValue("TOTAL_MAT_CONS", nTotMC)
	EndIf
	
	//.T. serão bloqueadas as celulas que NÃO estão no array passado aCells 
	//.F. serão bloqueadas as celulas que estão no array passado aCells 
	If cTpModelo == "1"
		oFWSheet:SetCellsBlock(aCelulasBlock, .T.) //'Lista Liberada'
	Else
		oFWSheet:SetCellsBlock(aCelulasBlock, .F.) //'Lista bloqueada' 
	EndIf
	
	oFwSheet:SetNamesBlock(aNickBloq)
	
	oFWSheet:Refresh(.T.)
	
	ACTIVATE DIALOG oDlg ON INIT EnchoiceBar(oDlg,{||At998Grv(oModel),oDlg:End()},{||oDlg:End()})
		
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At998Atrib()

Atribui as células gravadas na lista do modelo da planilha 

@sample 	At998Atrib() 

@return	aCel-> Array, Contém células gravadas na lista. 

@since		22/10/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function At998Atrib()

Local aArea := GetArea()
Local aCell := {}

If DbSeek(xFilial("ABW")+ABW->(ABW_CODIGO+ABW_REVISA))
	aCell := StrTokArr(ABW->ABW_LISTA,";")
EndIf

RestArea(aArea)

Return aCell

//------------------------------------------------------------------------------
/*/{Protheus.doc} At998Grv()

Gravação do xml e do cálculo na planilha do item selecionado.

@sample 	At998Grv() 

@param		oModel, Object, Classe do modelo de dados MpFormModel  
	
@since		22/10/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function At998Grv(oModel)

Local oMdlRh	:= oModel:GetModel("TFF_RH")
Local cManip	:= ""

cManip := oFwSheet:GetXmlModel()
cTotRh := oFwSheet:GetCellValue("TOTAL_RH")

If !Empty(cManip) .AND. !Empty(cTotRh) .AND. oMdlRh:GetOperation() <> MODEL_OPERATION_VIEW
	oMdlRh:SetValue("TFF_CALCMD",cManip)
	oMdlRh:SetValue("TFF_PRCVEN",cTotRh)
EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At998ExPla()

Executa o cálculo do modelo da planilha sem visualizar a mesma. 

@sample 	At998ExPla() 

@param		cXml, Caracter, Conteúdo do XML
			oModel, Object, Classe do modelo de dados MpFormModel  
	
@since		22/10/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Function At998ExPla(cXml,oModel)

Local oMdlRh	:= oModel:GetModel("TFF_RH")
Local nTotMI	:= oMdlRh:GetValue("TFF_TOTMI")
Local nTotMC	:= oMdlRh:GetValue("TFF_TOTMC")

	oFWSheet := FWUIWorkSheet():New(,.F. ) //instancia a planilha sem exibição
	oFwSheet:LoadXmlModel(cXml) 
	
	If oFWSheet:CellExists("TOTAL_MAT_IMP")
		oFWSheet:SetCellValue("TOTAL_MAT_IMP", nTotMI)
	EndIf
	
	If oFWSheet:CellExists("TOTAL_MAT_CONS")
		oFWSheet:SetCellValue("TOTAL_MAT_CONS", nTotMC)
	EndIf
	
	oFWSheet:Refresh(.T.)
	
	cTotal := oFwSheet:GetCellValue("TOTAL_RH") 
	
	If oMdlRh:GetOperation() <> MODEL_OPERATION_VIEW
		oMdlRh:SetValue("TFF_PRCVEN",cTotal)
		oMdlRh:SetValue("TFF_CALCMD",cXml)
	EndIf
	
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At998ConsP()

Construção da consulta padrão da tabela ABW - MODELO PLANILHA PREC. SERVICOS

@sample 	At998ConsP() 

@return	lRet, Retorna qual botão foi selecionado .T. Confirmar, .F. Sair 
			cRet, Retorna o codigo+revisão do modelo selecionado

@since		23/10/2013       
@version	P11.9   
/*/
//------------------------------------------------------------------------------
Static Function At998ConsP()

Local oDlg
Local aBrowse	:= {}   
Local lRet		:= .F. 
Local cRet		:= ""

DEFINE MSDIALOG oDlg FROM 180,180 TO 550,700 PIXEL TITLE STR0009 //'Consulta Padrão'

oBrowse := TWBrowse():New( 01 , 01,261, 160,,{STR0010,STR0011,STR0012},{30,40,10}, oDlg, ,,,,{||},,,,,,,.F.,,.T.,,.F.,,, ) //"Código"#"Descrição"#"Revisão"

DbSelectArea("ABW")
DbSetOrder(1) //ABW_FILIAL+ABW_CODIGO+ABW_REVISA
ABW->(DbGotop())

While ABW->(!EOF())
	If ABW->(FieldPos("ABW_MSBLQL")) <= 0 .OR. ABW->ABW_MSBLQL != "1"
		aAdd(aBrowse,{ABW->ABW_CODIGO,ABW->ABW_DESC,ABW->ABW_REVISA})
	EndIf
ABW->(DbSkip())
End

If Len(aBrowse) > 0
	oBrowse:SetArray(aBrowse)
	oBrowse:bLine := {||{aBrowse[oBrowse:nAt,01],aBrowse[oBrowse:nAt,02],aBrowse[oBrowse:nAt,03]} }


	oBrowse:bLDblClick := {|| lRet := .T., cRet := aBrowse[oBrowse:nAt,01]+aBrowse[oBrowse:nAt,03] ,oDlg:End()}

	TButton():New(168,150,STR0005,oDlg,{|| lRet := .T., cRet := aBrowse[oBrowse:nAt,01]+aBrowse[oBrowse:nAt,03] ,oDlg:End() },50,13,,,,.T.) //'Confirmar'
EndIf
	
TButton():New(168,205,STR0013,oDlg,{|| lRet := .F. ,oDlg:End() },50,13,,,,.T.) //'Sair'

ACTIVATE MSDIALOG oDlg CENTERED 

Return {lRet,cRet}