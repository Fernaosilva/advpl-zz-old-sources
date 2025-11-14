#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "FWCSS.CH"
#INCLUDE "LOJA1328.CH"

Function LOJA1328 ; Return 	 // "dummy" function - Internal Use

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบClasse    ณLJCFrmMensagemEcf  บAutor  ณVendas Clientes     บ Data ณ  04/08/08   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณClasse responsavel em exibir a mensagem retornada pelo ecf.		   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        		   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class LJCFrmMensagemEcf
		
	Data cFabricante                        					//Fabricante do ECF
	Data cModelo												//Modelo do ECF
	Data cVersao												//Versao do firmware
	Data cMensagem												//Mensagem do ECF
	
	//Metodos externos
	Method New(cFabricante, cModelo, cVersao, cMensagem)		//Metodo construtor
	
	//Metodo interno	
	Method Show()   					   						//Metodo responsavel em exibir a tela

EndClass

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณNew       บAutor  ณVendas Clientes     บ Data ณ  12/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo construtor da classe LJCFrmMensagemEcf.		      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 (1 - cFabricante) - Fabricante.					      บฑฑ
ฑฑบ			 ณExpC2 (2 - cModelo) - Modelo.							      บฑฑ
ฑฑบ			 ณExpC3 (3 - cVersao) - Versao firmware.				      บฑฑ
ฑฑบ			 ณExpC4 (4 - cMensagem) - Mensagem.				    		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณObjeto                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method New(cFabricante, cModelo, cVersao, cMensagem) Class LJCFrmMensagemEcf

	::cFabricante 	:= AllTrim(cFabricante)
	::cModelo		:= AllTrim(cModelo)
	::cVersao		:= AllTrim(cVersao)
	::cMensagem 	:= AllTrim(cMensagem)
	
	//Exibe a mensagem
	::Show()
	
Return Self

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบMetodo    ณShow      บAutor  ณVendas Clientes     บ Data ณ  12/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodo responsavel por exibir uma tela para capturar uma    บฑฑ
ฑฑบ			 ณinformacao.                                     			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLoja / FrontLoja                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ															  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method Show() Class LJCFrmMensagemEcf

	Local oDlg		:= Nil								//Objeto dialog
	local oFontText	:= Nil								//Fonte do fabricante, modelo e versao do ecf
	Local oFntMsg	:= Nil								//Fonte da mensagem
	Local cEcf		:= ""							//Dados do ECF	
	Local lPdvMob	:= .F. //PDV Mobile?
	Local oBtnEnable := NIL
	Local oEdit := NIL
	lPDVMob := FindFunction("STFIsMobile") .AND. STFIsMobile() 
	
	cEcf := AllTrim(::cFabricante) + " " + AllTrim(::cModelo) + STR0002 + Alltrim(::cVersao) //" - Versใo: "
	
	If !lPDVMob
		//Define as fontes
		DEFINE FONT oFontText NAME "Courier New" SIZE 09,20 BOLD
		DEFINE FONT oFntMsg NAME "Arial" SIZE 10, 20 
		
		If !lPDVMob
			DEFINE MSDIALOG oDlg TITLE STR0001 FROM 323,412 TO 560,798 PIXEL STYLE DS_MODALFRAME STATUS //"Mensagem Impressora"
		Else
			DEFINE MSDIALOG oDlg TITLE STR0001 FROM 323,412  TO 560,798 COLORS 0, 12632256 PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)//"Mensagem Impressora"
		EndIf		
			@ 005, 005 TO 30, 189 LABEL "" PIXEL OF oDlg  
			@ 013, 007 SAY cEcf PIXEL SIZE 180,015 FONT oFontText CENTERED
					
			oDlg:lEscClose := .F.
					                                                    	
			@ 035,005 GET oMsgDet VAR ::cMensagem FONT oFntMsg MEMO SIZE 184,65 PIXEL WHEN .F.
		
			If !lPDVMob
				DEFINE SBUTTON FROM 105, 164 TYPE 1 ENABLE OF oDlg ACTION (oDlg:End())
			Else
				oBtnEnable  := TButton():New( 231,185, STR0003 ,oDlg,{|| oDlg:End()},    60,15,,,.F.,.T.,.F.,,.F.,,,.F. )//"Ativar/Inativar Log"
				oBtnEnable:SetCSS(  POSCSS (GetClassName(oBtnEnable)    , CSS_BTN_FOCAL )) 
				
			EndIf
		
		ACTIVATE MSDIALOG oDlg CENTERED    
	Else


		If !IsBlind()
			DEFINE FONT oFont NAME "Courier New" SIZE 09,20
			
			DEFINE MSDIALOG oDlg TITLE STR0001 FROM 323, 412  TO 823, 912 COLORS 0, 12632256 PIXEL  STYLE DS_MODALFRAME STATUS //"Mensagem Impressora"
		
			oEdit := TSimpleEditor():New(   005     ,005    ,oDlg   ,240    ,;
				200     ,       ,.T.    ,       ,;
				oFont   ,.T.    )
			
			oEdit:TextFormat(2)
			oEdit:Load(::cMensagem)
			
			oBtnEnable  := TButton():New(231,275/1.75, STR0003 ,oDlg,{|| oDlg:End() },    60,15,,,.F.,.T.,.F.,,.F.,,,.F. )//"Ok"
			oBtnEnable:SetCSS(  POSCSS (GetClassName(oBtnEnable)    , CSS_BTN_FOCAL ))
			ACTIVATE MSDIALOG oDlg CENTERED 
		Else
			LjGrvLog( "TotvsApi", "Mensagem Impressora" + " " + ::cMensagem )  //Gera LOG
			
		EndIf

		
	EndIf
	
	
Return Nil