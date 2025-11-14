#Include 'Protheus.ch'
#include "shell.ch"
#include "smLogin.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} FWLoginCustom
Função referenciada internamente pelo framework, para personalizar a tela de login

@param oPanel O panel do login
@param nWidth A largura considerada do panel informado
@param nHeight A altura considerada do panel informado

@return nil
@author thiago.santos
@since 16/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function FWLoginCustom(oPanel, nWidth, nHeight)
Static lFirstLogin := .T.
Static oSay1
Static aRss         := {}

Local aHlp := MakeHelp(oPanel, nWidth, nHeight,, @oSay1)

If lFirstLogin
	MakeRss(oPanel, nWidth, nHeight, aHlp, @aRss)
Else
	FOR EACH oElement IN aRss DO oElement:lVisible := .F.
EndIf

lFirstLogin := .F.
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FWMainCustom
Função referenciada internamente pelo framework, para personalizar a tela principal

@param oPanel O panel da tela principal
@param nWidth A largura considerada do panel informado
@param nHeight A altura considerada do panel informado

@return nil
@author thiago.santos
@since 16/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function FWMainCustom(oPanel, nWidth, nHeight)
Static oSay2

MakeHelp(oPanel, nWidth, nHeight, .F., @oSay2)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MakeRss
Monta a renderização de um rss no panel passado por parâmetro

@param oPanel o panel a receber o rss
@param nWidthPai A largura considerada do panel informado
@param nHeightPai A altura considerada do panel informado

@return A largura ocupada pelo rss
@author thiago.santos
@since 16/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MakeRss(oPanel, nWidthPai, nHeightPai, aHlp, aRss)

Local oRss      := RssParser():New()
Local cLinkRSS  := "http://feeds.feedburner.com/TOTVSerie1Manufatura"
Local aFiltro   := {"RemTag(oNode:_SUMMARY,'img')";
					,"RemQuebra(oNode:_Summary)",;
					'oNode:_Summary:TEXT := oNode:_Summary:TEXT + '+"'"+'<br><br><div align="right">';
					+'Compartilhar com:   <a href="https://www.facebook.com/sharer/sharer.php?u='+"'";
					+'+EscapeGET(oNode:_Link:_HREF:TEXT)+'+"'"+'" target="_blank"><img style = ';
					+'"border : 0px;" src="http://www.totvs.com/mktfiles/portal/social-media-icons';
					+'/facebook_16.png" /></a>     <a href="http://twitter.com/home?status='+"'+";
					+'EscapeGET(oNode:_Link:_HREF:TEXT)+'+"'"+'"><img style = "border : 0px;"';
					+' src="http://www.totvs.com/mktfiles/portal/social-media-icons/twitter_16.png"/></a>'; 
					+'     <a href="http://plus.google.com/share?url='+"'+";
					+'EscapeGET(oNode:_Link:_HREF:TEXT)+'+"'"+'"><img style = "border : 0px;"';
					+' src="http://www.totvs.com/totvs-2009-theme/images/social_bookmarks/google.png"/></a>';
					+'</div><HR>'+"'";
					,'oNode:_Summary:TEXT := U_REReplace('+"'"+'<iframe[^<]+src="(?:[^\."]++\.)?youtube\.com/embed/([^"\?]+?)(?:\?[^"]*"|")(?:(?:.|[\n\r])*</iframe>|[^<>/]++/>)'+"'"+;
						',oNode:_Summary:TEXT,'+"'";
						+'<embed src="https://www.youtube.com/v/\1?controls=0" type="application/x-shockwave-flash" allowscriptaccess="always" width="100%" height="10%"/>'+"'"+')' ;
					}

Local cInclude  := ''
Local nWidth    := 220
Local oBrowser  := nil
Local oBtnRss   := nil
Local lShow     := .F.
Local lProceed  := .T.
Local cLinkHttp := ""
Local cTempPath := ""
Local cHtml     := ""

If isWindows()
	lProceed := oRss:ChkIni()

	oRss:cCss := GetCss()
	oRss:aFilters := aFiltro

	// Obtém a Url, o nome do arquivo temporário e tenta resgatá-lo da pasta profile
	// o html obtido na pasta profile é o último gerado pelo Server
	cLinkHttp := oRss:GetUrl(cLinkRss, @cTempPath)
	cHtml := LoadPrfInf(SubStr(cTempPath, Rat("\", cTemppath)+1))
	// Se o html foi obtido, o html local é gravado
	If !Empty(cHtml)
		MemoWrite(cTempPath, cHtml)
	EndIf
	//Se o html local existe, ele é exibido
	lProceed := lProceed .And. File(cTempPath)
	//Executa o parse da próxima página via Job. Assim, não causa lentidão no cliente para baixar
	//o novo feed.
	StartJob("RssJob", GetEnvServer(), .F., cLinkRss, aFiltro, cInclude)

	If lProceed

		@ 000,000 BITMAP oBtnRss ;
			RESOURCE "Rss.png" NOBORDER ;
			SIZE 000,000 OF oPanel PIXEL
		
		oBtnRss:SetCss( "QPushButton {	border: none; background: transparent; }"+;		
							 "QPushButton:hover { border: none; background: transparent; }"+;		
							 "QPushButton:focus { border: none; background: transparent; }"+;
							 "QPushButton:pressed { border: none; background: transparent; }")

		aAdd(aRss, oBtnRss)
		//Cálculo efetuado para reposicionar o botão do RSS, de acordo com a resolução da tela
		oBtnRss:nTop  := 16 - INT(16*(525^9)/(MsAdvSize()[6]^9))
		
		//Para dar a impressão de que tudo foi carregado junto
		oBtnRss:lVisible := .F.
		FOR EACH oHlp IN aHlp DO 	oHlp[1]:lVisible := .F.,;
									oHlp[1]:nTop := oHlp[3] - aHlp[1][3] +  oBtnRss:nTop - 11
		
		oBrowser := TIBrowser():New(0,0,0,0, cLinkHttp, oBrowser)
		oBrowser:nWidth  := nWidth
		oBrowser:nHeight := nHeightPai
		aAdd(aRss, oBrowser)

		oBtnRss:bLClicked := {|| ToggleRss(oBrowser, nWidthPai, nHeightPai, nWidth, oBtnRss, aHlp) }
		oBtnRss:nWidth := 41
		oBtnRss:nHeight := 61
		
		//Para dar a impressão de que tudo foi carregado junto
		oBtnRss:lVisible := .T.
		FOR EACH oHlp IN aHlp DO oHlp[1]:lVisible := .T.
		
		lShow := !(LoadPrfInf("ShowRss") == "2") .Or. oRss:lChanged
		
		ToggleRss(oBrowser, nWidthPai, nHeightPai, nWidth, oBtnRss, aHlp, IIF(lShow, 1, 2))
	EndIf
EndIf

Return nWidth

//-------------------------------------------------------------------
/*/{Protheus.doc} ToggleRss
Exibe/Esconde o painel de Rss

@param oPanelRss TBrowser do RSS
@param nWidthPai Largura do Panel pai
@param nHeightPai Altura do Height pai
@param nWidth Largura do TBrowser
@param 

@return nil
@author thiago.santosno
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ToggleRss(oPanelRss, nWidthPai, nHeightPai, nWidth, oBtnRss, aHlp, lAction)

Default lAction := 0

If (oPanelRss:nWidth == 0 .And. lAction != 2) .Or. lAction == 1
	oPanelRss:nLeft := nWidthPai - nWidth
	oPanelRss:nTop  := 0
	oPanelRss:nWidth  := nWidth
	oPanelRss:nHeight := nHeightPai
	oBtnRss:nLeft := nWidthPai-nWidth-oBtnRss:nWidth
	SavePrfInf("ShowRss", "1")
Else
	oPanelRss:nLeft := nWidthPai
	oPanelRss:nTop  := 0
	oPanelRss:nWidth  := 0
	oPanelRss:nHeight := 0
	oBtnRss:nLeft := nWidthPai-oBtnRss:nWidth
	SavePrfInf("ShowRss", "2")
EndIf
FOR EACH oHlp IN aHlp DO	oHlp[1]:nLeft := oHlp[2] - aHlp[1][2] ;
							-64 +  oBtnRss:nLeft - oBtnRss:nWidth
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MakeHelp
Monta um botão de help no panel passado por parâmetro

@param oPanel o panel a receber o botão de help
@param nWidthPai A largura considerada do panel informado
@param nHeightPai A altura considerada do panel informado

@return nil
@author thiago.santos
@since 16/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MakeHelp(oPanel, nWidthPai, nHeightPai, lLogin, oSay)
Local cSuporte := STR0003
Local bSuporte := {|| ShellExecute("open", cSuporte,"","",SW_SHOW) }
// Quando o browser embarcado (TBrowser) executar corretamente scripts e não der mensagens de segurança relativas a componentes
// da página que não são https o código abaixo poderá ser usado e permitirá que chat de suporte seja acessado de dentro do sistema 
//Local bSuporte := {|| ShowHtml(cSuporte, nWidthPai, nHeightPai) }
Local oHlp
Local oImgHlp 
Local cResource
Local oSay
Local nRGB
Local nTop       := 015
Local aRet       := {}

Default lLogin := .T.

If lLogin
	cResource := "lgn_btn_hlp.png"
	nRGB := RGB(255,255,255)
Else
	cResource := "lgn_btn_hlp_3.png"
	nRGB := RGB(117,117,117)
EndIf

If lLogin
//----------------------------------------------
// Botão de help
//----------------------------------------------
@ 000,000 BITMAP oHlp RESOURCE "x.png" NOBORDER SIZE 000,000 OF oPanel ADJUST PIXEL
oHlp:nWidth  := 070
oHlp:nHeight := 068
oHlp:nLeft := nWidthPai-002-oHlp:nWidth-010
oHlp:nTop := nTop
oHlp:bLClicked := bSuporte

//If lLogin
	@ 000,000 BITMAP oImgHlp RESOURCE cResource NOBORDER SIZE 000,000 OF oPanel ADJUST PIXEL
	oImgHlp:nWidth  := 025
	oImgHlp:nHeight := 024
	oImgHlp:nLeft   := oHlp:nLeft+022
	oImgHlp:nTop    := oHlp:nTop+015
	oImgHlp:bLClicked := bSuporte
Else
/*	@ 000,000 BITMAP oImgHlp RESOURCE cResource NOBORDER SIZE 000,000 OF oPanel ADJUST PIXEL
	oImgHlp:nWidth  := 179//025
	oImgHlp:nHeight := 163//024
	oImgHlp:nLeft   := oHlp:nLeft-120
	oImgHlp:nTop    := oHlp:nTop
	oImgHlp:bLClicked := bSuporte*/
EndIf

//No login, a label abaixo n é automaticamente retirada do panel, por isso n precisamos criá-la
//novamnete. Não é o caso do mainpanel, onde a label sim é retirada, e precisamos apenas limpar
//a label antiga da memória e criar uma nova 
If ValType(oSay) == "O"
	FreeObj(oSay)
	oSay := nil
EndIf

If lLogin .And. ValType(oSay) != "O"
	@ 000,000 SAY oSay PROMPT STR0001 COLOR nRGB SIZE 000,000 OF oPanel CENTER PIXEL
	
	If lLogin
		oSay:nWidth  := 080
		oSay:nHeight := 050
		oSay:nLeft   := oHlp:nLeft-5
		oSay:nTop    := oHlp:nTop+045 - INT(18*(525^9)/(MsAdvSize()[6]^9))
	Else
		oSay:nWidth  := 000
		oSay:nHeight := 000
	EndIf
	
	oSay:bLClicked := bSuporte
EndIf

aRet := IIF(ValType(oHlp) == "O" ,{ {oHlp, oHlp:nLeft, oHlp:nTop};
		,{oImgHlp, oImgHlp:nLeft, oImgHlp:nTop};
		,{oSay, oSay:nLeft, oSay:nTop} }, {})

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ShowHtml
Exibe um html

@param Parameter

@return Return
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ShowHtml(cLink, nWidth, nHeight)
Local oDlg
Local oBtn
DEFINE MSDIALOG oDlg TITLE STR0001 FROM 0,0 TO 0,0 PIXEL
	//cLinkHttp := "http://feeds.feedburner.com/totvsconnect?fmt=xml"	
oTIBrowser := TIBrowser():New(0,0,0,0, cLink,oDlg)

oBtn := TButton():New( 0, 0, STR0002, oDlg,;
	{|| oDlg:End() },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )

oDlg:nWidth := nWidth
oDlg:nHeight := nHeight

oBtn:nLeft := (oDlg:nWidth - oBtn:nWidth)/2
oBtn:nTop  := oDlg:nHeight - oBtn:nHeight -10

oTIBrowser:nWidth := oDlg:nWidth
oTIBrowser:nHeight := oBtn:nTop - 10

ACTIVATE DIALOG oDlg CENTERED

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ForEach
Executa um bloco de código para cada elemento de um array ou para cada caracter de uma String

@param uSource Origem da informação (caracter ou array)
@param bCode Bloco de código a executar

@return nil
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ForEach(uSource, bCode)
Local nFEachCont

If ValType(uSource) == "A"
	AEval(uSource, bCode)
ElseIf ValType(uSource) == "C"
	For nFEachCont := 1 To Len(uSource)
		Eval(bCode, SubStr(uSource, nFEachCont, 1))
	Next
EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCss
Retorna o css para formatação do html do feed. O css retornado é \system\rss.css. Caso o mesmo não exista
Ele á criado

@return O conteúdo do CSS
@author thiago.santos
@since 20/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetCss()
Local cCss
Local cCssFile := AjustaArq("\system\rss.css")

cCss := SmSysGet(cCssFile)
If cCss == nil
	cCss := ".data{"+CRLF+;
			"	text-align:justify;"+CRLF+;
			"	font-family:arial;"+CRLF+;
			"	font-style:normal;"+CRLF+;
			"	font-weight:normal;"+CRLF+;
			"	font-size:10px;"+CRLF+;
			"	word-wrap:break-word;"+CRLF+;
			"}"+CRLF+;
			".channel_title{"+CRLF+;
			"	font-family:arial;"+CRLF+;
			"	font-style:normal;"+CRLF+;
			"	font-weight:bold;"+CRLF+;
			"	font-size:12px; text-decoration:none;"+CRLF+;
			"}"+CRLF+;
			".channel_title:hover{"+CRLF+;
			"	text-decoration:underline;"+CRLF+;
			"}"+CRLF+;
			""+CRLF+;
			".item{"+CRLF+;
			"	text-align:justify;"+CRLF+;
			"	font-family:arial;"+CRLF+;
			"	font-style:normal;"+CRLF+;
			"	font-weight:normal;"+CRLF+;
			"	font-size:10px;"+CRLF+;
			"	word-wrap:break-word;"+CRLF+;
			"}"
	SmSysSet(cCssFile, cCss)
Endif
Return cCss

//-------------------------------------------------------------------
/*/{Protheus.doc} RssJob
Prepara o html do RSS na pasta profile do Server, para ser baixado pelo cliente na próxima conexão

@param cLinkRSS Link do RSS a acessar
@param aFiltro Filtros a aplicar

@return nil
@author thiago.santos
@since 21/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function RssJob(cLinkRss, aFiltro, cInclude)
Local oRss      := RssParser():New(,"\profile\", "\profile\")

oRss:cCss := GetCss()
oRss:aFilters := aFiltro
oRss:cInclude := cInclude
cLinkHttp := oRss:Parse(cLinkRss)

Return

Function EscapeGET(cParam)
Local cRet       := ""
Local cHexa      := "0123456789ABCDEF"
Local cChar
Local nChar
Local nI

For nI := 1 To Len(cParam)
	cChar := SubStr(cParam, nI, 1)
	If cChar $ " :/<>#%{}|\^~[]`;?:@=&$"
		nChar := Asc(cChar)
		cRet += "%"+SubStr(cHexa, 1 + Int(nChar / 16), 1)+SubStr(cHexa, 1 + Int(nChar % 16), 1)
	Else
		cRet += cChar
	EndIf
Next

Return cRet