#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "STPOS.CH"
#INCLUDE "STIREIMPSALE.CH"

Static cSiglaSat	:= IIF( ExistFunc("LjSiglaSat"),LjSiglaSat(), "SAT" )	//Retorna sigla do equipamento que esta sendo utilizado

//-------------------------------------------------------------------
/*/{Protheus.doc} STIReimpSale
Chamada Interface Reimpressão de Venda
@param   cGetSale - Numero da Venda
@param   cGetSerie - Série da Venda	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIReimpSale(cGetSale, cGetSerie)

Local nTamDoc := TamSx3("L1_DOC")[1] //Total do documento
Local lUseSat	:= STFGetCfg("lUseSAT",.F.) //utiliza SAT

Default cGetSale := ""
Default cGetSerie := ""

If lUseSat
	nTamDoc := 6
EndIf

//Verifica se não tem  NFCe em aberto

If !Empty(cGetSale)
	cGetSale := Strzero( Val(cGetSale),nTamDoc)
EndIf	


If !Empty(cGetSale)
	STIReSale(cGetSale, cGetSerie)
EndIf
			

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} STIPanReimpSale
Contexto Cancelar de Venda

@param   	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIPanReimpSale()

Local oPanSaleRemp	:= Nil 				// Painel Cancelamento de Venda
Local oPanelMVC			:= STIGetPanel() 	// Painel Principal
Local oBtnConfirm		:= Nil				// Botao de confirmação 
Local oBtnCancel		:= Nil
Local oGetDoc			:= Nil				// Get do Doc a ser Reimpresso
Local oLblSerie 		:= NIl
Local oGetSerie		:= NIL
Local lEmitNfce		:= Iif(ExistFunc("LjEmitNFCe"), LjEmitNFCe(), .F.) // Sinaliza se utiliza NFC-e
Local nGetHeiPerc		:= 90										// Percentual da Altura do Get de Busca	
Local oLblCancel		:= Nil										// Objeto Label do cancelamento
Local cGetSale		:= Space(TamSX3("L1_DOC")[1])			// Conteudo inserido no Get de Cancelamento.
Local cGetSerie		:= STFGetStation("SERIE")
Local lUseSat			:= STFGetCfg("lUseSAT",.F.) //utiliza SAT
Local cTextBtn		:= STR0004 //"Reimprimir NFCe"

If lUseSat
	cTextBtn := StrTran(STR0006,"SAT",cSiglaSat) //"Reimprimir SAT"
EndIf

//Captura o último documento emitido somente se a nfce estiver emitida
If STWPrinterStatus("5") <> 7
//Caputa o numero do ultimo documento emitido
	STWNFCEInfo("2", @cGetSale)
EndIf

If Val(cGetSale) > 0
	cGetSale := PadL(AllTrim(cGetSale), SL1->(TamSX3("L1_DOC")[1]), "0")
Else
	//Caputa o numero do ultimo documento emitido na ultima venda emitida
	cGetSale := STDCSLastSale("L1_DOC")
EndIf
/*/
	Panel Abertura de Caixa                  	
/*/
oPanSaleRemp := TPanel():New(00,00,"",oPanelMVC,,,,,,oPanelMVC:nWidth/2,(oPanelMVC:nHeight)/2)

oSay1	:= TSay():New(POSVERT_CAB,POSHOR_1,{||STR0001},oPanSaleRemp,,,,,,.T.,,,,) //"Confirma a reimpressão do documento?"
oSay1:SetCSS( POSCSS (GetClassName(oSay1), CSS_BREADCUMB )) 

If lEmitNfce .AND. STFSaleTotal() == 0

	oLblCancel := TSay():New(POSVERT_LABEL1,POSHOR_1,{||STR0002},oPanSaleRemp,,,,,,.T.,,,,) //"Número do documento"
	oLblCancel:SetCSS( POSCSS (GetClassName(oLblCancel), CSS_LABEL_FOCAL )) 	
	
	oGetDoc	:= TGet():New(POSVERT_GET1,POSHOR_1,{|u| If(PCount()>0,cGetSale:=u,cGetSale)}, oPanSaleRemp,nGetHeiPerc,,,/*bValid*/,,,,,,.T.,,,,,,,,,,"cGetSale")
	oGetDoc:SetCSS( POSCSS (GetClassName(oGetDoc), CSS_GET_FOCAL ))


	oLblSerie := TSay():New(POSVERT_LABEL1,POSHOR_2,{||STR0003},oPanSaleRemp,,,,,,.T.,,,,) //"Série do documento"
	oLblSerie:SetCSS( POSCSS (GetClassName(oLblCancel), CSS_LABEL_FOCAL )) 	
	
	
	oGetSerie	:= TGet():New(POSVERT_GET1,POSHOR_2,{|u| If(PCount()>0,cGetSerie:=u,cGetSerie)}, oPanSaleRemp,;
							nGetHeiPerc,,,/*bValid*/,;
							,,,,;
							,.T.,,,;
							,,,,;
							.F.,,,"cGetSerie")
	oGetSerie:SetCSS( POSCSS (GetClassName(oGetDoc), CSS_GET_FOCAL ))
	
	oGetSerie:Disable()

EndIf                                                                 

oBtnConfirm	:= TButton():New(	POSVERT_BTNFOCAL,POSHOR_BTNFOCAL,cTextBtn,oPanSaleRemp,{ || STIReimpSale(cGetSale, cGetSerie), STIRegItemInterface()  }, ; //"Reimprimir NFCe" ou "Reimprimir SAT"
							LARGBTN,ALTURABTN,,,,.T.)

oBtnCancel := TButton():New(	POSVERT_BTNFOCAL,POSHOR_1,STR0005,oPanSaleRemp,{ || STIRegItemInterface() }, ; //"Cancelar"
							LARGBTN,ALTURABTN,,,,.T.)
							
oBtnConfirm:SetCSS( POSCSS (GetClassName(oBtnConfirm), CSS_BTN_FOCAL )) 							
oBtnCancel:SetCSS( POSCSS (GetClassName(oBtnCancel), CSS_BTN_ATIVO ))
								
Return oPanSaleRemp



//-------------------------------------------------------------------
/*/{Protheus.doc} STIReSale
Acionado Cancelamento de Venda

@param   
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIReSale(cGetSale, cGetSerie)

Local lUseSat		:= STFGetCfg("lUseSAT",.F.) //utiliza SAT

Default cGetSale 	:= ""
Default cGetSerie	:= ""

	
If lUseSat
	LJSatReImp( cGetSale, cGetSerie )
Else
	STWNFCEReImp( cGetSale, cGetSerie )		// Numeração venda a cancelar (L1_NUM)
EndIf	

STIGridCupRefresh() // Sincroniza a Cesta com a interface

STIRegItemInterface()

Return Nil

