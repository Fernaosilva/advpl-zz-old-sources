#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "POSCSS.CH"

#Define cMTDesIt	"1"		//Motivo de Desconto Item
#Define cMTDesTo	"2"		//Motivo de Desconto Total 
#Define cMTDesAm	"3"		//Motivo de Desconto Ambos 

Static aReasons			:= {}		// Armazena Motivo de Desconto Interface
Static cReasonSelected	:= ""		// Armazena Código de Motivo de Desconto Selecionado


//-------------------------------------------------------------------
/*/{Protheus.doc} STIGetReason
Retorna o Motivo de Desconto selecionado

@param 	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  cReasonSelected		Retorna o Motivo de Desconto selecionado
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIGetReason()

Return cReasonSelected


//-------------------------------------------------------------------
/*/{Protheus.doc} STIReasons
Define os motivos de desconto a serem apresentados na interface

@param 	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  aReasons			Retorna os Motivos de Desconto a serem apresentados na interface  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIReasons()

Local aDataReasons	:= {}		// Armazena os motivos de desconto cadastrados
Local nI			:= 0		// Contador

If Len(aReasons) <= 0

	/*/
		Busca Registros multimidia cadastrados
	/*/
	aDataReasons := STDRFDGet(cMTDesIt)
	
	For nI := 1 To Len(aDataReasons)
	
		AADD( aReasons , cValToChar(nI) + " - " + aDataReasons[nI][2] )
	
	Next nI
	
EndIf
	
Return aReasons
	

//-------------------------------------------------------------------
/*/{Protheus.doc} STISetReason
Armazena o Motivo de Desconto Selecionado

@param	 oReasons			ListBox de Motivo de Desconto 	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STISetReason(oReasons,nItemLine,cCodItem,cTesPad,nTotItem)

Local cSelected		:= ""		// Armazena a Opção selecionada no ListBox
Local nSelected		:= 0		// Armazena posição numérica da opção selecionada
Local aDataReasons	:= {}		// Armazena os motivos de desconto cadastrados
Local cObs				:= ""		// Observacao do Motivo de Desconto (conforme tabela MDT)
Local cType			:= "ITEM"	// Valor fixo para o Motivo de Desconto 

Default oReasons	:= Nil
Default nItemLine	:= 0
Default cCodItem	:= ""
Default cTesPad	:= "" 
Default nTotItem	:= 0

If oReasons <> Nil
		
	cSelected		:= oReasons:GetSelText()
	cSelected		:= SubStr( cSelected , 1 , 1 )
	
	nSelected		:= Val(cSelected)
	
	aDataReasons	:= STDRFDGet(cMTDesIt)
	
	cReasonSelected	:= aDataReasons[nSelected][1]
	cObs				:= aDataReasons[nSelected][2] 
	
	If nItemLine > 0 .And. !Empty(cCodItem) 
		STWSetRegIt(nItemLine,cCodItem,cTesPad,nTotItem)
		
		STDAddReason( nItemLine	, cReasonSelected , cObs ,	cCodItem , cType )
		
		STIExchangePanel( { || STIPanItemRegister() })
	EndIf 
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} STIReasonD
Monta a Tela contendo todos os motivos validos

@param	 oReasons			ListBox de Motivo de Desconto 	
@author  Vendas & CRM
@version P12
@since   12/09/2014
@return  oPanReasonD
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STIReasonD(nItemLine,cCodItem,cTesPad,nTotItem)

Local oReasonD		:= Nil												//ListBox para Motivos de Desconto
Local oPanReasonD	:= Nil												//Panel para os Motivos de Desconto
Local oPanelMVC	:= STIGetDlg() 									//Dialog da tela principal
Local aReasonD		:= STIReasons()									//Retorna um array contendo todos os Motivos cadastrados
Local lRet			:= .T.												//Variavel de retorno da funcao
Local oButton		:= Nil												//Botao Confirma
Local oBtnCanc		:= Nil												//Botao Cancela

//Botão "Adicionar Mídia"
Local nBtnWidPerc		:= oPanelMVC:nWidth/2 * 0.25					//Percentual de Largura do Botão "Adicionar Mídia"
Local nBtnHeiPerc		:= oPanelMVC:nHeight/2 * 0.07				//Percentual de Altura do Botão "Adicionar Mídia"
Local nBtnVerPerc		:= (oPanelMVC:nHeight/2 * 0.02) * 14		//Percentual da Posição Vertical do Botão "Adicionar Mídia"
Local nBtnHorPerc		:= oPanelMVC:nWidth/2 * 0.40					//Percentual da Posição Horizontal do Botão "Adicionar Mídia"

//Botão "Cancelar"
Local nBtnCWidPerc		:= oPanelMVC:nWidth/2 * 0.25				//Percentual de Largura do Botão "Adicionar Mídia"
Local nBtnCHeiPerc		:= oPanelMVC:nHeight/2 * 0.07			//Percentual de Altura do Botão "Adicionar Mídia"
Local nBtnCVerPerc		:= (oPanelMVC:nHeight/2 * 0.02) * 14	//Percentual da Posição Vertical do Botão "Adicionar Mídia"
Local nBtnCHorPerc		:= oPanelMVC:nWidth/2 * 0.71				//Percentual da Posição Horizontal do Botão "Adicionar Mídia"

//Objetos TSAY
Local nPosLb1Alt		:= oPanelMVC:nHeight/2 * 0.02 				//Posicao: Altura
Local nPosLb1Hoz		:= oPanelMVC:nWidth/2 * 0.039 				//Posicao: Horizontal
Local nPosLb2Alt		:= (oPanelMVC:nHeight/2 * 0.02) * 3.7 		//Posicao: Altura
Local nPosLb2Hoz		:= oPanelMVC:nWidth/2 * 0.039 				//Posicao: Horizontal

//Panel 
Local nPosPnlHoz := ((oPanelMVC:nHeight/2)/2 * 0.2) + 135 		//Posicao: horizontal do painel

//ListBox
Local nLisVerPerc		:= 6 											//Pencentual de Posição Vertical do ListBox
Local nLisHorPerc		:= 0.039										//Pencentual de Posição Horizontal do ListBox
Local nLisHeiPerc		:= 0.11											//Percentual de Altura do ListBox

//Panel Get de Mídia
oPanReasonD := TPanel():New(nPosPnlHoz,00,"",Nil,,,,,,(oPanelMVC:nWidth/2),(oPanelMVC:nHeight/2) * 0.60)
oPanReasonD:SetCSS( POSCSS (GetClassName(oPanReasonD), CSS_PANEL_CONTEXT )) 

//Objetos
oSay1 := TSay():New(nPosLb1Alt,nPosLb1Hoz,{|| "Vendas > Motivos de Desconto"},oPanReasonD,,,,,,.T.,,,,)
oSay2 := TSay():New(nPosLb2Alt,nPosLb1Hoz,{|| " Selecione o Motivo:"},oPanReasonD,,,,,,.T.,,,,)
oSay1:SetCSS( POSCSS (GetClassName(oSay1), CSS_BREADCUMB )) 
oSay2:SetCSS( POSCSS (GetClassName(oSay2), CSS_LABEL_FOCAL )) 

//			 TListBox():Create(oWnd,nRow,nCol,bSetGet,aItems,nWidth,nHeight,bChange,bValid,nClrFore,nClrBack,lPixel,uParam13,bLDBLClick,oFont,uParam16,uParam17,bWhen,uParam19,uParam20,uParam21,uParam22,bRClick) --> oObjeto
oReasonD := TListBox():Create(oPanReasonD, (oPanelMVC:nHeight/2 * 0.02) * nLisVerPerc, oPanelMVC:nWidth/2 * nLisHorPerc, Nil   , aReasonD, ( oPanelMVC:nWidth/2  - (2*nLisHorPerc*oPanelMVC:nWidth/2) ),oPanelMVC:nHeight/2 * nLisHeiPerc,,,,,.T.,,{ || oButton:SetFocus() })
oReasonD:SetCSS( POSCSS (GetClassName(oReasonD), CSS_LISTBOX ))

oButton := TButton():New(nBtnVerPerc,nBtnHorPerc,"Confirma",oPanReasonD,{ || STISetReason(oReasonD,nItemLine,cCodItem,cTesPad,nTotItem) },nBtnWidPerc,nBtnHeiPerc,,,,.T.)  
oButton:SetCSS( POSCSS (GetClassName(oButton), CSS_BTN_FOCAL )) 

oBtnCanc := TButton():New(	nBtnCVerPerc,nBtnCHorPerc,"Cancelar",oPanReasonD,{ || STIExchangePanel( { || STIPanItemRegister() } ) },nBtnCWidPerc,nBtnCHeiPerc,,,,.T.)   
oBtnCanc:SetCSS( POSCSS (GetClassName(oBtnCanc), CSS_BTN_FOCAL )) 

//oReasonD:GoTop()
oReasonD:SetFocus()

Return oPanReasonD