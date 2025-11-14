#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "PWSA001PRW.CH"

#DEFINE cCodUser "MSALPHA"

/*************************************************************/
/* Pagina de abertura da avaliacao de desempenho			*/
/* Juliana Barros  29/09/2005								*/
/*************************************************************/
Web Function PWSA001()

Local cHtml 	:= ""
Local oParam	:= ""
Local oMsg		:= ""                        

Private cProj   := "1"//Exibe Avaliacao de Projetos?

WEB EXTENDED INIT cHtml  

oParam	:= WSCFGDICTIONARY():NEW()
oMsg	:= WSRHPERSONALDESENVPLAN():NEW()
WsChgURL(@oParam,"CFGDICTIONARY.APW") 
WsChgURL(@oMsg,"RHPERSONALDESENVPLAN.APW") 

HttpPost->cMsg := STR0001 	//Realizar   avalia&ccedil;&otilde;es de desempenho, para acompanhar e auxiliar a evolu&ccedil;&atilde;o da performance   dos participantes.

//RESGATA PARAMETRO CONTENDO CODIGO DA MENSAGEM
//SE EM QUALQUER SITUACAO MSG NAUM ESTIVER CADASTRADA OU ESTIVER EM BRANCO, VALE MSG DEFAULT
If oParam:GETPARAM( cCodUser, "MV_MSGAD" )
	If !Empty(oParam:cGETPARAMRESULT)  .AND. oParam:cGETPARAMRESULT != ".F."
		If oMsg:GETMESSAGE( cCodUser, oParam:cGETPARAMRESULT )
			If !Empty(oMsg:cGETMESSAGERESULT)
				HttpPost->cMsg := StrTran( oMsg:cGETMESSAGERESULT, Chr( 10 ), "<br>" )
			EndIf		
		EndIf
	EndIf
EndIf 

//Busca o parametro que indica se exibe o item Avaliacao de Projeto. 1=Exibe;2=Nao exibe
//Se o parametro nao existir, o padrao e exibir o item no Portal
If oParam:GETPARAM( cCodUser, "MV_APDPROJ" )
	If !Empty(oParam:cGETPARAMRESULT) 
		cProj := AllTrim( oParam:cGETPARAMRESULT )
	EndIf
EndIf
                      
cHtml += ExecInPage( "PWSA001" )

WEB EXTENDED END

Return cHtml


/*************************************************************/
/* Pagina de abertura do plano de metas						*/
/* Juliana Barros  29/09/2005								*/
/*************************************************************/
Web Function PWSA004()

Local cHtml		:= ""
Local oParam 	:= ""
Local oMsg		:= ""


WEB EXTENDED INIT cHtml START "InSite"
                 
oParam	:= WSCFGDICTIONARY():NEW()
oMsg	:= WSRHPERSONALDESENVPLAN():NEW()
WsChgURL(@oParam,"CFGDICTIONARY.APW") 
WsChgURL(@oMsg,"RHPERSONALDESENVPLAN.APW") 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SESSION PARA VERIFICAR QUAL O TIPO DE TELA QUE SERA MOSTRADA  |
//³ PDP=PLANO DE DESENVOLVIMENTO PESSOAL; PM=PLANO DE METAS		  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
HttpSession->cTipoPlano := "PM"
                             

HttpPost->cMsg := STR0002	//"Planejar e acompanhar metas estabelecidas, garantindo feedbacks regulares e consistentes aos participantes,  servindo de base para ações de reconhecimento de acordo com a política da organização"

//RESGATA PARAMETRO CONTENDO CODIGO DA MENSAGEM
//SE EM QUALQUER SITUACAO MSG NAUM ESTIVER CADASTRADA OU ESTIVER EM BRANCO, VALE MSG DEFAULT
If oParam:GETPARAM( cCodUser, "MV_MSGPM" )
	If !Empty(oParam:cGETPARAMRESULT) 
		If oMsg:GETMESSAGE( cCodUser, oParam:cGETPARAMRESULT )
			If !Empty(oMsg:cGETMESSAGERESULT)
				HttpPost->cMsg := StrTran( oMsg:cGETMESSAGERESULT, Chr( 10 ), "<br>" )
			EndIf		
		EndIf
	EndIf
EndIf   


//PARAMETRO QUE VERIFICA SE APROVACAO DE VERSAO PODE FUNCIONAR OU NAO
//SE RETORNO DO PARAMETRO = 1 NAO EXISTIRAO APROVACOES DE VERSAO
//CASO CONTRARIO, CONTROLE DE VERSAO EXISTIRA NORMALMENTE
If oParam:GETPARAM( cCodUser, "MV_APRVPM" )
	HttpSession->cAprvPm := AllTrim(oParam:cGETPARAMRESULT)
Else                     
	HttpSession->cAprvPm := ""
EndIf  

If oParam:GETPARAM( cCodUser, "MV_APDINCB" )
	HttpSession->cApdIncB := AllTrim(oParam:cGETPARAMRESULT)
Else
	HttpSession->cApdIncB := "1"
EndIf

cHtml += ExecInPage( "PWSA004" )

WEB EXTENDED END

Return cHtml
