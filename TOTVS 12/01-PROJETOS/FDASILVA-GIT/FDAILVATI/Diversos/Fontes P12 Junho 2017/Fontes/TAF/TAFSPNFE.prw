#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFSPNFE.CH"                                     
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"  
#INCLUDE "RPTDEF.CH"  
#INCLUDE "PARMTYPE.CH"    
#INCLUDE "FILEIO.CH"                                     

#DEFINE TAMMAXXML 400000 //- Tamanho maximo do XML em  bytes       

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFSPNFE
Rotina de remessa da Nota fiscal eletronica para o Totvs 
Service SPED - Ambiente TAF
*Função Original: SpedNFeRe2 (Eduardo Rieira - 21.06.2007)

@author Evandro dos Santos Oliveira
@since 02/04/2014
@version 1.0	

@param cSerie   - Serie da Nota Fiscal 
@param cNotaIni - Nota Inicial
@param cNotaFim - Nota Final

@return Nil 
/*/
//-------------------------------------------------------------------
Function TAFSPNFE(cSerie,cNotaIni,cNotaFim)
    
	Local aArea       := GetArea()
	Local aParam      := {Space(Len(C20->C20_SERIE)),Space(Len(C20->C20_NUMDOC)),Space(Len(C20->C20_NUMDOC))}
	Local aPerg  	  := {}
	Local cLoadPar    := SM0->M0_CODIGO+SM0->M0_CODFIL+"TAFNFEREM"  
	Local cIdEnt 	  := ""       
	Local lOk 		  := .T.  
	Local cURL        := PadR(GetNewPar("MV_TAFSURL","http://"),250)     
	Local cModel      := "55"  
	Local aXML		  := {}  
	Local aTexto	  := {}
	Local nX 		  := 0 
	Local cMonSEF 	  := "" 
	Local cAmb 	  	  := ""
	Local cModalid    := ""
	Local cSugest	  := "" 
	Local cRet		  := ""
	Local cVersao	  := "" 
	Local cPictDoc	  := ""
	Local cPictSer    := ""  
	
	Static cCodDen    := "110,301,205,302,303,304,305,306"
	 	
	If cSerie == Nil
		MV_PAR01 := aParam[01] := PadR(ParamLoad(cLoadPar,aPerg,1,aParam[01]),Len(C20->C20_SERIE))
		MV_PAR02 := aParam[02] := PadR(ParamLoad(cLoadPar,aPerg,2,aParam[02]),Len(C20->C20_NUMDOC))
		MV_PAR03 := aParam[03] := PadR(ParamLoad(cLoadPar,aPerg,3,aParam[03]),Len(C20->C20_NUMDOC))
	Else
		MV_PAR01 := aParam[01] := cSerie
		MV_PAR02 := aParam[02] := cNotaIni
		MV_PAR03 := aParam[03] := cNotaFim
	EndIf
	

	/*+-------------------------------------------------+
	  | Limito o tamanho máximo do Documento e da Série |
	  | para evitar estouro do campo na Query			|	
	  +-------------------------------------------------+*/  
	cPictDoc := Replicate("9",9)
	cPictSer := Replicate("9",3)
	
	aAdd(aPerg,{1,STR0001,aParam[01],cPictSer,".T.","",".T.",30,.F.}) 	//"Serie da Nota Fiscal"
	aAdd(aPerg,{1,STR0002,aParam[02],cPictDoc,".T.","",".T.",50,.T.})	//"Nota fiscal inicial"
	aAdd(aPerg,{1,STR0003,aParam[03],cPictDoc,".T.","",".T.",50,.T.})	//"Nota fiscal final" 
		
	If TAFCTSpd() 	
		cIdEnt := AllTrim(TAFRIdEnt())  		
		If !Empty(cIdEnt)
		
			/*+-----------------------------------------------------+
			  | Obtem o ambiente de execucao do Totvs Services SPED |
			  +-----------------------------------------------------+*/  
			oWS := WsSpedCfgNFe():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:nAmbiente  := 0	
			oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			lOk  := oWS:CFGAMBIENTE()
			cAmb := oWS:cCfgAmbienteResult
			If lOk
				lOk := oWs:CfgTSSVersao()
			EndIf
			
			/*+---------------------------------------------------+
			  | Obtem a modalidade de comunicacao com a SEFAZ TSS |
			  +---------------------------------------------------+*/  
			If lOk .And. oWs:cCfgTssVersaoResult >= "1.35"
				oWS:cUSERTOKEN := "TOTVS"
				oWS:cID_ENT    := cIdEnt			
				oWS:nAMBIENTE  := 0
				oWS:nMODALIDADE:= 0
				oWS:cVERSAONFE := ""      
				oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:CFGPARAMSPED()		
			EndIf   
		  		
			/*+-------------------------------------------------------+
			  | Obtem a modalidade de execucao do Totvs Services SPED |
			  +-------------------------------------------------------+*/  			
			If lOk
				oWS:cUSERTOKEN 	:= "TOTVS"
				oWS:cID_ENT    	:= cIdEnt
				oWS:nModalidade	:= 0
				oWS:_URL       	:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:cModelo   	:= cModel
				lOk 			:= oWS:CFGModalidade()
				cModalid    	:= oWS:cCfgModalidadeResult
			EndIf   
			
			/*+----------------------------------------------------------+
			  | Obtem a versao de trabalho da NFe do Totvs Services SPED |
			  +----------------------------------------------------------+*/  			
			If lOk
				oWS:cUSERTOKEN := "TOTVS"
				oWS:cID_ENT    := cIdEnt
				oWS:cVersao    := "0.00"
				oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				lOk := oWS:CFGVersao()
				cVersao        := oWS:cCfgVersaoResult
			EndIf
			
			/*+-----------------------------+
			  | Verifica o status na SEFAZ  |
			  +-----------------------------+*/  	
			If lOk
				oWS:= WSNFeSBRA():New()
				oWS:cUSERTOKEN := "TOTVS"
				oWS:cID_ENT    := cIdEnt
				oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
				lOk := oWS:MONITORSEFAZMODELO()
				If lOk
					aXML := oWS:oWsMonitorSefazModeloResult:OWSMONITORSTATUSSEFAZMODELO
					For nX := 1 To Len(aXML)
		
						If aXML[nX]:cModelo == "55"
							cMonSEF += "- NFe"+CRLF
							cMonSEF += STR0004+cVersao+CRLF	//"Versao do layout: "
							If !Empty(aXML[nX]:cSugestao)
								cSugest += STR0005+"(NFe)"+": "+aXML[nX]:cSugestao+CRLF //"Sugestão"
							EndIf
						EndIf
			
						cMonSEF += Space(6)+STR0006+": "+aXML[nX]:cVersaoMensagem+CRLF //"Versão da mensagem"
						cMonSEF += Space(6)+STR0007+": "+aXML[nX]:cStatusCodigo+"-"+aXML[nX]:cStatusMensagem+CRLF //"Código do Status"
		                cMonSEF += Space(6)+STR0008+": "+aXML[nX]:cUFOrigem //"UF Origem"
		                If !Empty(aXML[nX]:cUFResposta)
			                cMonSEF += "("+aXML[nX]:cUFResposta+")"+CRLF //"UF Resposta"
			   			Else
			   				cMonSEF += CRLF
			   			EndIf
		                If aXML[nX]:nTempoMedioSEF <> Nil
							cMonSEF += Space(6)+STR0010+": "+Str(aXML[nX]:nTempoMedioSEF,6)+CRLF //"Tempo de espera"
						EndIf
						If !Empty(aXML[nX]:cMotivo)
							cMonSEF += Space(6)+STR0011+": "+aXML[nX]:cMotivo+CRLF //"Motivo"
						EndIf
						If !Empty(aXML[nX]:cObservacao)
							cMonSEF += Space(6)+STR0012+": "+aXML[nX]:cObservacao+CRLF //"Observação"
						EndIf
					Next nX
				EndIf
			EndIf		

			If (lOk == .T. .Or. lOk == Nil)

				aadd(aTexto,{})
				aTexto[1] := STR0013+" " //"Esta rotina tem como objetivo auxilia-lo na transmissão da Nota Fiscal eletrônica para o serviço Totvs Services SPED. "
				aTexto[1] += STR0014+CRLF+CRLF //"Neste momento o Totvs Services SPED, está operando com a seguinte configuração: "
				aTexto[1] += STR0015+cAmb+CRLF //"Ambiente: "
				aTexto[1] += STR0016+cModalid+CRLF	//"Modalidade de emissão: "
				If !Empty(cSugest)
					aTexto[1] += CRLF
					aTexto[1] += cSugest
					aTexto[1] += CRLF
				EndIf			
				aTexto[1] += cMonSEF
				
				aadd(aTexto,{})
					
				oWizard := APWizard():New(	 STR0017; //"Assistente de transmissão da nota fiscal eletrônica"
			  								,STR0018; //"Atenção"
			  								,STR0019; //"Siga atentamente os passos para a configuração da nota fiscal eletrônica."   
									   		,aTexto[1]; 
			  								,{|| .T.};
											,{|| .T.})	
			
				oWizard:NewPanel( 	STR0017; //"Assistente de transmissão da nota fiscal eletrônica"
									,""; 
									,{|| .T.}; 
									,{|| ParamSave(cLoadPar,aPerg,"1"),Processa({|lEnd| cRet := TAFSpedTrf(aArea[1],aParam[1],aParam[2],aParam[3],cIdEnt,cAmb,cModalid,cVersao,@lEnd)}),aTexto[02]:= cRet,.T. };  //++ procurar a função paramsave       
									,{|| .F.}; 
									,.T.; 
							 		,{||.T.})				 	    
				 			 	
			    ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,oWizard:oMPanel[2],cLoadPar,.T.,.T.) 
			    
			    oWizard:NewPanel( 	 STR0017; //"Assistente de transmissão da nota fiscal eletrônica" 
									,""; 
									,{|| .T.}; 
									,{|| .T.};  
									,{|| .T.}; 
									,.T.; 
						 			,{||.T.})				 	    
			
				@ 010,010 GET  aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3]
			
			
				oWizard:Activate(    .T. ;
								 ,{||.T.};
								 ,{||.T.};
								 ,{||.T.})
			EndIf 
		EndIf
	Else 
		Aviso("TAF-NFE",STR0020,{STR0009},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"###"Ok"
	EndIf

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFSpedTrf
Rotina de remessa da Nota fiscal eletronica para o Totvs 
Service SPED - Ambiente TAF
*Função Original: SpedNFeTrf(Eduardo Rieira - 21.06.2007)

@author Evandro dos Santos Oliveira
@since 02/04/2014
@version 1.0	

@param cAlias   - Alias da tabela da Mbrowse //++ Não usado 
@param cSerie 	- Serie
@param cNotaIni - Nota inicial
@param cNotaFim - Nota final
@param cIDEnt  	- Id da entidade empresarial
@param cAmbient - Ambiente de emissao da NFe
@param cModalid - Modalidade de emissao da NFe
@param cVersao  - Versa da NFe
@param lEnd	 	- Controle de encerramento

@return cRet	- Mensagem de de Finalização do Wizard 
/*/
//-------------------------------------------------------------------
Static Function TAFSpedTrf(cAlias,cSerie,cNotaIni,cNotaFim,cIDEnt,cAmbient,cModalid,cVersao,lEnd)

Local aArea			:= GetArea()
Local aNotas		:= {}
Local aNotasOri		:= {}
Local aRetNotas		:= {}
Local aXml			:= {}
Local aMotCont		:= {}
Local aInfnota		:= {}
Local aValNFe		:= {}
Local cRet			:= ""
Local cWhere		:= ""
Local cErro			:= ""
Local cHoraIni		:= Time()
Local cURL			:= PadR(GetNewPar("MV_TAFSURL","http://"),250)
Local dDataIni		:= Date()
Local lQuery		:= .F.
Local lRet			:= .T.
Local nX			:= 0
Local nY			:= 0
Local nNFes			:= 0
Local nXmlTam		:= 0  
Local nXmlTam2		:= 0
Local nPosAux		:= 0 
Local nTemp			:= 0
Local oWs   
Local cMensagem  	:= ""
Local cCodRNfe   	:= "" 
Local cMsgRNfe   	:= "" 
Local cIdTfNfe 	 	:= ""


/*+-----------------------------------------------------+
  | Restaura a integridade da rotina caso exista filtro |
  +-----------------------------------------------------+*/  
dbSelectArea(cAlias)
dbClearFilter()
RetIndex(cAlias)

aadd(aInfnota,cSerie)
aadd(aInfnota,cNotaIni)
aadd(aInfnota,cNotaFim)

cAmbient    := SubStr(cAmbient,1,1)
cModalid    := SubStr(cModalid,1,1)

/*+--------------------------------------+
  | Obtem as informacoes de contigencia  |
  +--------------------------------------+*/  
If cModalid $ "2,3,5,7"
	oWs2 := WsSpedCfgNFe():New()	
	oWS2:cUSERTOKEN := "TOTVS"
	oWS2:cID_ENT    := cIdEnt
	oWS2:dDATEINIC  := SToD("  /  /    ")
	oWS2:dDATEFIM   := SToD("  /  /    ")
	oWS2:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	oWS2:GetDateCont()
	If Type("oWS2:oWSGETDATECONTRESULT")=="O" .And. Type("oWS2:oWSGETDATECONTRESULT:OWSGETCONT")=="A" .And. Len(oWS2:oWSGETDATECONTRESULT:OWSGETCONT)>0
		aAdd(aMotCont,AllTrim(oWS2:oWSGETDATECONTRESULT:OWSGETCONT[Len(oWS2:oWSGETDATECONTRESULT:OWSGETCONT)]:CXMOTIVO))
		aAdd(aMotCont,oWS2:oWSGETDATECONTRESULT:OWSGETCONT[Len(oWS2:oWSGETDATECONTRESULT:OWSGETCONT)]:DDATEINIC)
		aAdd(aMotCont,AllTrim(oWS2:oWSGETDATECONTRESULT:OWSGETCONT[Len(oWS2:oWSGETDATECONTRESULT:OWSGETCONT)]:CTIMEINIC))
	EndIf
EndIf

cAliasNf := GetNextAlias() 
nNotaIni :=  Val(cNotaIni)
nNotaFim :=  Val(cNotaFim)  
cWhere := "% ( (C20.C20_INDEMI='0' And C20.C20_DTCANC = ' ')) %"

BeginSql Alias cAliasNf

SELECT C20.C20_FILIAL 	AS FILIAL
	  ,C20.C20_DTDOC    AS EMISSAO
	  ,C20.C20_NUMDOC   AS DOCUMENTO
	  ,C20.C20_SERIE    AS SERIE
	  ,C20.C20_INDEMI   AS TP_EMISSAO
	  ,C1H.C1H_CODPAR   AS PARTICIP
	  ,C20.C20_CHVNF	AS CHAVENF 
	  ,C0U.C0U_CODIGO   AS TP_DOC   
	  ,C20.C20_INDOPE   AS INDOPE
	  ,C20.C20_CHVELE	AS CHVELE
	  ,C20.C20_CHVREF 	AS CHVREF
	  ,C20.R_E_C_N_O_   AS REC_C20
FROM %table:C20% C20  
LEFT JOIN %table:C1H% C1H ON C1H.C1H_ID = C20.C20_CODPAR AND C1H.C1H_FILIAL = %xFilial:C1H% AND C1H.%NotDel%
LEFT JOIN %table:C0U% C0U ON C0U.C0U_ID = C20.C20_TPDOC  AND C0U.C0U_FILIAL = %xFilial:C0U% AND C0U.%NotDel%
WHERE C20.C20_FILIAL = %xFilial:C20%  AND C20.%NotDel% 
AND C20.C20_SERIE = %Exp:cSerie%  
AND %Exp:cWhere% 
AND CAST(C20.C20_NUMDOC AS REAL) BETWEEN %Exp:nNotaIni% AND %Exp:nNotaFim% 

EndSql 

While (cAliasNf)->(!Eof())   
	IncProc("(1/2) "+STR0021+(cAliasNf)->DOCUMENTO) //"Preparando nota: " 
	If Empty(AllTrim((cAliasNf)->CHVELE)) .And. Empty(AllTrim((cAliasNf)->CHVREF))
		aAdd(aNotas,{})
		nX := Len(aNotas)	
		aAdd(aNotas[nX],(cAliasNf)->INDOPE) 
		aAdd(aNotas[nX],(cAliasNf)->CHAVENF)  
		aAdd(aNotas[nX],IIf(Empty((cAliasNf)->SERIE),"000",AllTrim((cAliasNf)->SERIE)))
		aAdd(aNotas[nX],StrZero(Val((cAliasNf)->DOCUMENTO),9)) 
		aAdd(aNotas[nX],(cAliasNf)->TP_DOC) 
		aAdd(aNotas[nX],(cAliasNf)->REC_C20)
		aAdd(aNotas[nX],aMotCont)	
	Else
		cErro+=STR0075 + AllTrim((cAliasNf)->SERIE) + StrZero(Val((cAliasNf)->DOCUMENTO),9) + STR0076
	EndIf
  	(cAliasNf)->(DbSkip())
EndDo   

oWs:= WsNFeSBra():New()
oWs:cUserToken := "TOTVS"
oWs:cID_ENT    := cIdEnt
oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
For nX := 1 To Len(aNotas)               

	IncProc("(2/2) "+STR0022+aNotas[nX][3]) //"Transmitindo XML da nota: "    
	aXml	:= ExecBlock("TAFNfesf",.F.,.F.,{aNotas[nX][1],aNotas[nX][2],aNotas[nX][5]})
	nXmlTam2 := Len(aXML[2]) 
	  	
   	If !Empty(aXML[2]) .And. nXmlTam2 <= TAMMAXXML
		If nXmlTam + Len(aXML[2]) <= TAMMAXXML
			nY++
			nNFes++
			nXmlTam += Len(aXML[2])
			aAdd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
			
			aAdd(aRetNotas,aNotas[nX])
			
			oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cID := aNotas[nX][3]+aNotas[nX][4]
			oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cXML:= aXML[2]
		Else
		   	lRet := XMLRemessa(@oWs,@cErro,@aRetNotas,@nY,@nXmlTam,cIdEnt,cURL,aXML[2],@cIdTfNfe)
			If !lRet 
				Exit 
			EndIf
			nX -- //- Diminui o contador para que seja pego a nota corrente 
			Loop 
		EndIF 
	ElseIf !Empty(aXML[2]) .And. nXmlTam2 > TAMMAXXML
		If !lAuto
			Aviso("TAF-NFE",STR0023+CRLF+CRLF+STR0025+aNotas[nX][4]+" / "+aNotas[nX][3],{STR0009},3)
		Else
			Conout("SPED",STR0024+CRLF+CRLF+STR0025+aNotas[nX][4]+" / "+aNotas[nX][3],{STR0009},3)
		EndIf
		nXmlTam2 := 0
	EndIf
	
	If ((nY >=50 .Or. nX == Len(aNotas) .Or. nXmlTam>=TAMMAXXML) .And. nNFes > 0)
  		lRet := XMLRemessa(@oWs,@cErro,@aRetNotas,@nY,@nXmlTam,cIdEnt,cURL,aXML[2],@cIdTfNfe)
	EndIf	
	
Next nX

If lRet
	cRet := STR0026+CRLF //"Você concluíu com sucesso a transmissão do Protheus para o Totvs Services SPED."
	cRet += STR0027+CRLF+CRLF //"Verifique se as notas foram autorizadas na SEFAZ, utilizando a rotina 'Monitor'. Antes de imprimir a DANFe."
	cRet += STR0028+AllTrim(Str(nNFes,18))+STR0029+TAFInt2Hor(TAFSubHora(dDataIni,cHoraIni,Date(),Time()))+CRLF+CRLF //"Foram transmitidas "###" nota(s) em "  //++ Verificar se as funções sao padrões
	cRet += cErro	
Else
	cRet := STR0030+CRLF+CRLF //"Houve erro durante a transmissão para o Totvs Services SPED."
	cRet += cErro
EndIf

	oWs:= WsNFeSBra():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
	nTotNF := 0
	nXmlSize := 0
	aRetNotas := {}

Return(cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} XMLRemessa
Rotina de remessa da Nota fiscal eletronica para o Totvs 
Service SPED - Ambiente TAF
*Função Original: XMLRemessa(Gustavo. G. Rueda - 24.03.2010)

@author Evandro dos Santos Oliveira
@since 02/04/2014
@version 1.0	                                                                

@param oWs	     - Objeto da NFe 
@param cErro     - String para atribuição de possíveis erros(@ref)
@param aRetNotas - Array com Informações da NFe
@param nTotNf    - Total de Notas para transmissão
@param nXmlSize  - Tamanho do XML
@param cIdEnt    - Id da Entidade (TSS)
@param cURL      - Url do Totvs Sped
@param cXml      - XML da Nota
@param cIdTfNfe  - Chave da Nfe (TAF)

@return cRet	- Mensagem de de Finalização do Wizard 
/*/
//-------------------------------------------------------------------
Static Function XMLRemessa(oWs,cErro,aRetNotas,nTotNf,nXmlSize,cIdEnt,cURL,cXml,cIdTfNfe)
Local nY
Local lRetorno := .T.  
Local cStatus  := ""    
Local cCodSeq  := ""  
Local cAuxChv  := ""
Local nAuxCod  := 0
Local cRetSch  := ""    
Local cRetXML  := ""
Local lRec	   := .T.
Local cCodSt   := ""  
Local lErro    := .F.
Local nRecCU0  := 0

If nXmlSize>0 .And. oWs:Remessa()
	If Len(oWs:oWsRemessaResult:oWSID:cString) <> nTotNF
		cErro += STR0033+CRLF+CRLF //"As notas abaixo foram recusadas, verifique a rotina 'Monitor' para saber os motivos." 
	EndIf          
	
	For nY := 1 To Len(aRetNotas)
		If Len(oWs:oWsRemessaResult:oWSID:cString) <> nY
			If aScan(oWs:oWsRemessaResult:oWSID:cString,aRetNotas[nY][3]+aRetNotas[nY][4])==0
				cErro += "NFe: " + aRetNotas[nY][3]  + aRetNotas[nY][4] + CRLF    
				cStatus := "1" 
			Else
				cStatus := "2" 
			EndIf
		EndIf    
	
		dbSelectArea("CU0")
		dbSetOrder(6)
		If !(CU0->(MsSeek(xFilial("CU0")+aRetNotas[nY][3]+aRetNotas[nY][4]+"100")))		
			If CU0->(MsSeek(xFilial("CU0")+aRetNotas[nY][3]+aRetNotas[nY][4]))
				While CU0->(!Eof()) .And. CU0->CU0_SERIE+CU0->CU0_NUMDOC == aRetNotas[nY][3]+aRetNotas[nY][4]
					If CU0->CU0_STATUS == "2" .And. Empty(AllTrim(CU0->CU0_RECIBO)) 
				  		cErro += STR0041 + " NFe:" + aRetNotas[nY][3]  + aRetNotas[nY][4] + CRLF   
				  		lErro := .T.
				  		lRetorno := .T. // Retorno True para não aparece a mensagem de verificar no monitor
				 	ElseIf CU0->CU0_STATUS == "1" .And. Empty(AllTrim(CU0->CU0_RECIBO))
				 		lRec := .F.
				 		nRecCU0 := CU0->(RECNO())
				 		CU0->(dbGoBottom())
				  	EndIf
			  		CU0->(dbSkip())
			  	EndDo 
	  		EndIf
	  		If !lErro 	
		   		TAFValSch(cIdEnt,(aRetNotas[nY][3]+aRetNotas[nY][4]),2,@cRetSch,@cStatus,@cRetXML,@cCodSt)	
		   		If !lRec  
		   			dbSelectArea("CU0")
		   		 	CU0->(dbGoto(nRecCU0))
		   		EndIf		
				RecLock("CU0",lRec)
				CU0->CU0_FILIAL := xFilial("CU0") 
				CU0->CU0_DTOCOR := dDataBase 
				CU0->CU0_CODERR := cCodSt
				CU0->CU0_DCODER := cRetSch 
				CU0->CU0_XML    := cRetXML 
				CU0->CU0_STATUS := cStatus     
				CU0->CU0_TPMOV	:= aRetNotas[nY][1] + IIf(AllTrim(aRetNotas[nY][1]) == "0",STR0080,STR0081) //" - Entrada"###" - Saida "
				CU0->CU0_CHVNF  := aRetNotas[nY][2]
				CU0->CU0_SERIE  := aRetNotas[nY][3]	 
				CU0->CU0_NUMDOC := aRetNotas[nY][4]
				CU0->CU0_RECNO  := aRetNotas[nY][6]		
				If lRec
					CU0->CU0_ID	    := GetSx8Num("CU0","CU0_ID") 
				EndIf
				CU0->(MsUnlock())
				If lRec
			   		ConfirmSX8()
				EndIf
				cIdTfNfe := CU0->CU0_ID 
			EndIf
		Else
			cErro += STR0079 +  CRLF
			lRetorno := .F. 
		EndIf

		lRec  := .F.
		lErro := .F.		  		 
	Next nY    
	
	oWs:= WsNFeSBra():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
	
Else
	cErro += GetWscError(3) + CRLF
	cErro += STR0034 + CRLF //"Erro indeterminado"
	lRetorno := .F.
EndIf
Return lRetorno       


//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFValSch 
Verifica se ocorreu erro de schema e grava informaçãoes na CU0

@author Evandro dos Santos Oliveira 
@since  04/04/2014
@version 1.0 

@param	cIdEnt  - Codigo da entidade
		cIdNFe  - Id da NFe que será feito a validação de schema 
		nTipo   - Indica se a Nota é Normal ou Cancelada
		cRet    - Mensagem de Retorno
		cStatus - Status de transmissao da NFe 
		
@return	.T.
/*/
//-----------------------------------------------------------------------
Static Function TAFValSch(cIdEnt,cIdNFe,nTipo,cRet,cStatus,cXML,cCodSt)

Local cURL     := PadR(GetNewPar("MV_TAFSURL","http://"),250)  
Local cMsg     := ""

Local oWS

DEFAULT nTipo  := 1

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:oWSNFEID          := NFESBRA_NFES2():New()
oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
oWS:nDIASPARAEXCLUSAO := 0
oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"			

If oWS:RETORNANOTAS()
	If Len(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
		If nTipo == 1
			Do Case
				Case oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
					cRet := oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML
				OtherWise
					cRet := oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
			EndCase
		Else
			cMsg := AllTrim(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
			
			If !Empty(cMsg)		
				oWS:= WSNFeSBRA():New()
				oWS:cUSERTOKEN     := "TOTVS"
				oWS:cID_ENT        := cIdEnt
				oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
				aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
				oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
				oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cMsg)
				oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
			
				If Valtype(cRet) <> "U"	
					If oWS:Schema()
				  		If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
				  			cRet 	:= STR0038 //"Aguardando Retorno do Sefaz"
				  			cStatus := "2"
				  			cXML  	:= oWS:oWSSCHEMARESULT:oWSNFES4[1]:cXML 
				  			cCodSt  := "000"
				  		Else 
				 			cRet 	:= STR0039 //"Falha no Schema"
				  	   		cStatus := "1"
				  	   		cXML  	:= oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM 
				  	   		cCodSt  := "212"
				  		EndIf
				 	Else
				 		cRet 	:= STR0040 //"Falha na instanciação do Schema"
				 		cStatus := "1"  
				 		cXML 	:= IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
				 		cCodSt  := "999"
				 	EndIf      
			  	Else			
				 	If oWS:Schema()
						If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
				  			cRet 	:= STR0041 //"Aguardando Retorno do Sefaz"
				  			cStatus := "2"
				  			cXML  	:= oWS:oWSSCHEMARESULT:oWSNFES4[1]:cXML 
				  			cCodSt  := "000"
						Else 									
						    If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
					  			cRet 	:= STR0041 //"Aguardando Retorno do Sefaz"
					  			cStatus := "2"
					  			cXML  	:= oWS:oWSSCHEMARESULT:oWSNFES4[1]:cXML 
					  			cCodSt  := "000"
							Else 
					 			cRet 	:= STR0039 //"Falha no Schema"
					  	   		cStatus := "1"
					  	   		cXML  	:= oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM
					  	   		cCodSt  := "212" 
							EndIf															
						EndIf
					Else
				 		cRet 	:= STR0040 //"Falha na instanciação do Schema"
				 		cStatus := "1"  
				 		cXML 	:= IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
				 		cCodSt  := "999"
					EndIf 
				EndIf
			EndIf
		EndIf
	EndIf
Else
	cRet 	:= STR0042 //"Falha no método RETORNANOTAS" 
	cStatus := "1" 
	cXML	:= IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	cCodSt  := "999"
EndIf  

Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFDanfe
Rotina de chamada do WS de impressao da DANFE 
*Função Original: SpedDanfe(Eduardo Riera - 27.06.2007)

@author Evandro dos Santos Oliveira
@since 08/04/2014
@version 1.0	

@return Nil
/*/
//-------------------------------------------------------------------
Function TAFDanfe()

Local cIdEnt := TAFRIdEnt()
Local aIndArq   := {}
Local oDanfe
Local nHRes  := 0
Local nVRes  := 0
Local nDevice
Local cFilePrint := "DANFE_"+cIdEnt+Dtos(MSDate())+StrTran(Time(),":","")
Local oSetup
Local aDevice  := {}
Local cSession     := GetPrinterSession()
Local nRet := 0


AADD(aDevice,"DISCO") // 1
AADD(aDevice,"SPOOL") // 2
AADD(aDevice,"EMAIL") // 3
AADD(aDevice,"EXCEL") // 4
AADD(aDevice,"HTML" ) // 5
AADD(aDevice,"PDF"  ) // 6

                                                                        
nLocal       	:= If(fwGetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
nOrientation 	:= If(fwGetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
cDevice     	:= If(Empty(fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.)),"PDF",fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.))
nPrintType      := aScan(aDevice,{|x| x == cDevice })

If TAFCTSpd()

	lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
	oDanfe := FWMSPrinter():New(cFilePrint, IMP_PDF, lAdjustToLegacy, /*cPathInServer*/, .T.)
	
	// ----------------------------------------------
	// Cria e exibe tela de Setup Customizavel
	// OBS: Utilizar include "FWPrintSetup.ch"
	// ----------------------------------------------
	//nFlags := PD_ISTOTVSPRINTER+ PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	If ( !oDanfe:lInJob )
		oSetup := FWPrintSetup():New(nFlags, "DANFE")
		// ----------------------------------------------
		// Define saida
		// ----------------------------------------------
		oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
		oSetup:SetPropert(PD_ORIENTATION , nOrientation)
		oSetup:SetPropert(PD_DESTINATION , nLocal)
		oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
		oSetup:SetPropert(PD_PAPERSIZE   , 2)

	EndIf
	
	// ----------------------------------------------
	// Pressionado botão OK na tela de Setup
	// ----------------------------------------------
	If oSetup:Activate() == PD_OK // PD_OK =1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Salva os Parametros no Profile             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

        fwWriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION)==1 ,"SERVER"    ,"CLIENT"    ), .T. )
        fwWriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)==2   ,"SPOOL"     ,"PDF"       ), .T. )
        fwWriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION)==1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )
		
		// Configura o objeto de impressão com o que foi configurado na interface.
        oDanfe:setCopies( val( oSetup:cQtdCopia ) )
		
		If oSetup:GetProperty(PD_ORIENTATION) == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Danfe Retrato DANFEII.PRW                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Findfunction("u_PrtDfTAF")
				u_PrtDfTAF(cIdEnt,,,oDanfe, oSetup, cFilePrint)	
			Else 
				oDanfe := Nil
				oSetup := Nil
				Return() 
			EndIf		
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Danfe Paisagem DANFEIII.PRW                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If Findfunction("u_PrtDanf3")
				u_PrtDanf3(cIdEnt,,,oDanfe, oSetup)
			Else  
				oDanfe := Nil
				oSetup := Nil
				Return() 
			EndIf
		EndIf
		Pergunte("TAFDANFE",.F.)			
	Else
		MsgInfo(STR0037)
		Pergunte("TAFDANFE",.F.)
   		Return
	Endif
EndIf
oDanfe := Nil
oSetup := Nil
Return()             

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFNFeStat()
Analisa o Status do Servico da NFe  
*Função Original: SpedNFeStatus(Eduardo Riera - 18.06.2007)

@author Evandro dos Santos Oliveira
@since 08/04/2014
@version 1.0	

@return Nil
/*/
//-------------------------------------------------------------------
Function TAFNFeStat()

Local oWS
Local oDlg
Local oGet
Local cIdEnt     := ""
Local cURL       := PadR(GetNewPar("MV_TAFSURL","http://"),250)
Local cStatus    := ""
Local cAuditoria := ""
Local aSize      := {}
Local aXML       := {}
Local nX         := 0

If TAFCTSpd()   
	/*+------------------------------+
	  |  Obtem o codigo da entidade  | 
	  +------------------------------+*/ 
	cIdEnt := TAFRIdEnt()
	If !Empty(cIdEnt)
		/*+------------------------------+
		  |      Instancia a classe		 | 
		  +------------------------------+*/ 
		If !Empty(cIdEnt)
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
			If oWS:MONITORSEFAZMODELO()
				aSize := MsAdvSize()
				aXML := oWS:oWsMonitorSefazModeloResult:OWSMONITORSTATUSSEFAZMODELO
				For nX := 1 To Len(aXML)
					cStatus += "- NFe"+CRLF
					cStatus += Space(6)+STR0006+": "+aXML[nX]:cVersaoMensagem+CRLF //"Versão da mensagem"
					cStatus += Space(6)+STR0007+": "+aXML[nX]:cStatusCodigo+"-"+aXML[nX]:cStatusMensagem+CRLF //"Código do Status"
	                cStatus += Space(6)+STR0008+": "+aXML[nX]:cUFOrigem+CRLF //"UF Origem"
	                If !Empty(aXML[nX]:cUFResposta)
		                cStatus += Space(6)+STR0038+": "+aXML[nX]:cUFResposta+CRLF //"UF Resposta"
		   			EndIf
	                If aXML[nX]:nTempoMedioSEF <> Nil
						cStatus += Space(6)+STR0010+": "+Str(aXML[nX]:nTempoMedioSEF,6)+CRLF+CRLF //"Tempo de espera"
					EndIf
					If !Empty(aXML[nX]:cMotivo)
						cStatus += Space(6)+STR0011+": "+aXML[nX]:cMotivo+CRLF+CRLF //"Motivo"
					EndIf
					If !Empty(aXML[nX]:cObservacao)
						cStatus += Space(6)+STR0012+": "+aXML[nX]:cObservacao+CRLF+CRLF //"Observação"
					EndIf
					If !Empty(aXML[nX]:cSugestao)
						cStatus += Space(6)+STR0005+": "+aXML[nX]:cSugestao+CRLF+CRLF //"Sugestão"
					EndIf
					If !Empty(aXML[nX]:cLogAuditoria)
						cAuditoria += aXML[nX]:cLogAuditoria
					EndIf
				Next nX
										
				DEFINE MSDIALOG oDlg TITLE "SPED - NFe" From 017,000 to (aSize[6]/3),(aSize[5]/2) OF oMainWnd PIXEL
				@ 005,005 GET oGet VAR cStatus OF oDlg SIZE (aSize[3]/2)-005,(aSize[4]/3)-032 PIXEL MULTILINE
				oGet:lReadOnly := .T.
				@ (aSize[4]/3)-022,(aSize[3]/2)-040 BUTTON oBtn1 PROMPT STR0009   		ACTION oDlg:End() OF oDlg PIXEL SIZE 035,011 //"OK"
				@ (aSize[4]/3)-022,(aSize[3]/2)-080 BUTTON oBtn2 PROMPT STR0039   		ACTION (Aviso(STR0039,cAuditoria,{STR0009},3)) OF oDlg PIXEL SIZE 035,011 WHEN !Empty(cAuditoria)//"Detalhes"
				ACTIVATE MSDIALOG oDlg	CENTERED
			Else
				Aviso("TAF-NFE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0009},3)
			EndIf	
		EndIf
	Else
		Aviso("TAF-NFE",STR0040,{STR0009},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
Else
	Aviso("TAF-NFE",STR0040,{STR0009},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

Return Nil

//---------------------------------------------------------------------------
/*/{Protheus.doc}  TAFCfAmb
Configura Ambiente do e-Socil e NFe 

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param nAmb	 	- Numero do Ambiente (1-Producao,2-Homologacao)
@param nServico	- Numero do Servico  (1-E-Social,2-NFe)

@return Nil
/*/
//---------------------------------------------------------------------------- 
Function TAFCfAmb(nAmb,nServico)  

	Local oWs
	Local aPerg  	 := {}
	Local aParam 	 := {"","","",0}
	Local aCombo1	 := {}
	Local aCombo2	 := {}
	Local cCombo1	 := ""
	Local cCombo2	 := ""
	Local cIdEnt  	 := ""
	Local cURL   	 := PadR(GetNewPar("MV_TAFSURL","http://"),250) 
	Local cVerNfe	 := PadR(GetNewPar("MV_TAFVNFE","2.00"),4)
	Local cParNSePar := SM0->M0_CODIGO+SM0->M0_CODFIL+"TAFCfAmb"    
	Local lRet	 	 := .T.
	Default nServico := 2
	Default nAmb	 := 2 

	If nServico == 1  
		/*+----------------------------------------------------+
		  | O Ambiente do e-social é controlado por parâmetro  |
		  +----------------------------------------------------+*/  
		If  !PutMV("TAFAMB",AllTrim(Str(nAmb)))
			RecLock("SX6",.T.)
			SX6->X6_FIL     := xFilial( "SX6" )
			SX6->X6_VAR     := "MV_TAFAMB"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := STR0078
			MsUnLock()
			PutMV("MV_TAFAMB",AllTrim(Str(nAmb)))
		Else
			PutMV("MV_TAFAMB",AllTrim(Str(nAmb)))	
		EndIf
	ElseIf nServico == 2
	
		If TAFCTSpd()
	   		cIdEnt := TAFRIdEnt()  
					
			oWS := WsSpedCfgNFe():New()
			oWS:cUSERTOKEN 	:= "TOTVS"
			oWS:cID_ENT    	:= cIdEnt
			oWS:nAmbiente  	:= nAmb	
			oWS:_URL       	:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
			lOk  			:= oWS:CFGAMBIENTE()
			cAmb 			:= oWS:cCfgAmbienteResult

			oWS2 := WsSpedCfgNFe():New()    
			oWS2:cUSERTOKEN := "TOTVS"
			oWS2:cID_ENT    := cIdEnt
			oWS2:cVersao    := cVerNfe
			oWS2:cModelo	:= "55"
			oWS2:CFGVersao()
		Else 
			Aviso("TAF-NFE",STR0040,{STR0009},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
			lRet := .F.
		EndIf
	EndIf
	
Return (lRet)    

//---------------------------------------------------------------------------
/*/{Protheus.doc}  TAFCancNFe
Rotina de Cancelamento de NFe no SEFAZ.

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param Nil

@return Nil
/*/
//---------------------------------------------------------------------------- 
Function TAFCancNFe() 

	Local cXjust  	  := "" 
	Local cModelo 	  := "55"
	Local cUFCob  	  := "" 
	Local cModal	  := "" 
	Local cSerie	  := ""
	Local cNota 	  := ""    
	Local lOk		  := .F.      
	Local cXml		  := ""         
	Local cChave	  := ""
	Local cURL		  := PadR(GetNewPar("MV_TAFSURL","http://"),250)    
	Local cRecCU0	  := ""    
	
	cSerie := SubStr(AllTrim(C20->C20_SERIE),1,3)
	cNota  := StrZero(Val(C20->C20_NUMDOC),9)      
	
	dbSelectArea("CU0")
	dbSetOrder(6)
	If CU0->(MsSeek(xFilial("CU0")+cSerie+cNota+"000"))
		cAviso := STR0077 + " NFe: " + cNota + "-" + cSerie  
	Else                               
		If MsgYesNo(STR0074 + cSerie + cNota) == .T. 
			If Empty(C20->C20_DTCANC) .And. !Empty(C20->C20_PROTOC) 
				If TAFCTSpd()
			   		cIdEnt := TAFRIdEnt()
			 
			 		oWS := WsSpedCfgNFe():New()
					oWS:cUSERTOKEN := "TOTVS"
					oWS:cID_ENT    := cIdEnt
					oWS:nAmbiente  := 0	
					oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
					lOk := oWS:CFGAMBIENTE()
					
					If lOK
						oWS:cUSERTOKEN   := "TOTVS"
						oWS:cID_ENT      := cIdEnt
						oWS:nModalidade  := 0
						oWS:_URL         := AllTrim(cURL)+"/SPEDCFGNFe.apw"
						oWS:cModelo   	 := cModelo
						oWS:CFGModalidade()
						cModal	    	 := oWS:cCfgModalidadeResult 
					EndIf
					
					cModal := Substr(cModal,1,1)		
					cUFCob := Posicione("C09",1,xFilial("C09")+SM0->M0_ESTCOB,"C09_CODIGO")
					dbSelectArea("CU0")
					dbSetOrder(4)
					If MsSeek(xFilial("CU0")+C20->C20_CHVNF)
						cRecCU0 := CU0->(RECNO())
						If !(AllTrim(CU0->CU0_CODERR) $ (cCodDen+'101,102,220'))   
							  
							/*+----------------------------------------------------+
							  | Recupero o XML para pegar o ID da Nota garantindo  |
							  | a integridade do mesmo							   |
							  +----------------------------------------------------+*/
							oWs2:= WsNFeSBra():New()
							oWs2:cUserToken    		:= "TOTVS"
							oWs2:cID_ENT       		:= cIdEnt
							oWs2:_URL       		:= AllTrim(cURL)+"/NFeSBRA.apw" 
							oWs2:oWSNFEID          	:= NFESBRA_NFES2():New()
							oWs2:oWSNFEID:oWSNotas 	:= NFESBRA_ARRAYOFNFESID2():New()
							aAdd(oWS2:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
							Atail(oWS2:oWSNFEID:oWSNotas:oWSNFESID2):cID := Substr(AllTrim(C20->C20_SERIE),1,3)+StrZero(Val(C20->C20_NUMDOC),9)
							oWs2:nDIASPARAEXCLUSAO 	:= 0
							oWs2:_URL          	  	:= AllTrim(cURL)+"/NFeSBRA.apw"	   
					
							If oWs2:RETORNANOTAS()	
							 	If Len(oWs2:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
							   		cXml := oWs2:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
						   		EndIf  
						   	EndIf 	
						   	cChave := 'Id="' + StrTran(TAFIdNfe(cXml,"Id"),"NFe","") + '"'  
						   	
							oWs:= WsNFeSBra():New()
							oWs:cUserToken := "TOTVS"
							oWs:cID_ENT    := cIdEnt
							oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
							oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()	
							aAdd(oWs:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())   
				   			aTail(oWs:oWsNFe:oWsNotas:oWSNFES):cID := Substr(AllTrim(C20->C20_SERIE),1,3)+StrZero(Val(C20->C20_NUMDOC),9) 
				   			aTail(oWs:oWsNFe:oWsNotas:oWSNFES):cXML:= cChave
					
							If Empty(AllTrim(CU0->CU0_CODERR))
								cAviso := STR0044 + cNota + "-" + cSerie
							Else
								cAviso := STR0045 + cNota + "-" + cSerie
							EndIf
				
					  		If AllTrim(AllTrim(CU0->CU0_CODERR)) $ "100"
								If  !(Empty(AllTrim(CU0->CU0_CODERR)))
									While .T.
										If Aviso(cAviso, @cXjust, {STR0046, STR0047}, 3,STR0048,,, .T.) == 1 //"Confirmar"###"Cancelar"###Cancelamento de Nfe como Evento
											If TAFLimTxt(cXjust,250)
												aTail(oWs:oWsNFe:oWsNotas:oWSNFES):cXML += '<xJust>xJust="'+cXjust+'"<\xJust>'
												Exit
											Else
												Loop
											EndIf
										Else
											Exit
										Endif
									Enddo
								Else
									If Aviso(cAviso, @cXjust, {STR0046, STR0047}, 4,,,, .T.) == 1 .And. !Empty(cXjust) //"Confirmar"###"Cancelar"
										aTail(oWs:oWsNFe:oWsNotas:oWSNFES):cXML += '<xJust>xJust="'+cXjust+'"<\xJust>'
									Endif
								Endif	
							EndIf
			
							If oWs:CancelaNotas()
								oWs:= WsNFeSBra():New()
								oWs:cUserToken := "TOTVS"
								oWs:cID_ENT    := cIdEnt
								oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
								oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
								nY := 0  
								   
								/*+-----------------------------------------------------+
								  | Crio um novo registro para controlar o cancelamento |
								  +-----------------------------------------------------+*/
								Begin Transaction     
								If RecLock("CU0",.T.)
									CU0->CU0_FILIAL := xFilial("CU0")
									CU0->CU0_ID     := GetSx8Num("CU0","CU0_ID")
									CU0->CU0_TPMOV  := + IIf(AllTrim(C20->C20_INDOPE) == "0",STR0080,STR0081) //" - Entrada"###" - Saida "
									CU0->CU0_SERIE  := cSerie
									CU0->CU0_NUMDOC := cNota
									CU0->CU0_CODSEQ := "000001"
									CU0->CU0_DTOCOR := dDataBase
									CU0->CU0_CODERR := "000"
									CU0->CU0_DCODER := STR0077
									CU0->CU0_XML	:= cXml      
									CU0->CU0_STATUS := "2"
									CU0->CU0_CHVNF	:= C20->C20_CHVNF
									CU0->(MsUnLock())
									ConfirmSX8() 
								EndIf
								End Transaction 
							Else
								MsgStop(STR0049) //"Erro ao chamar o método CancelaNotas"
							EndIf    
						Else
							Aviso("TAF-NFE",STR0050 + C20->C20_CHVNF  + STR0051,{STR0009},3) //"Documento "###" está cancelado ou denegada"###"Ok"
						EndIf
					Else
						Aviso("TAF-NFE",STR0050 + C20->C20_CHVNF  + STR0052,{STR0009},3)
					EndIf
				Else
			 		Aviso("TAF-NFE",STR0040,{STR0009},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
			   	EndIf
			Else
				If !Empty(C20->C20_DTCANC) 
			   		Aviso("TAF-NFE",STR0072,{STR0009},3)  //"Nota já Cancelada"
			 	Else
		   			Aviso("TAF-NFE",STR0073,{STR0009},3)  //"Nota não Transmida ou Danfe não gerada"
			 	EndIf
			EndIf
		EndIf  
	EndIf
  	
Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRIdEnt
Obtem o codigo da entidade apos enviar o post para o Totvs Service

@author Evandro dos Santos Oliveira
@since 21/11/2013
@version 1.0

@param   Nil
	     
@return  cIdEnt - Código da Entidade
/*/
//-------------------------------------------------------------------
Function TAFRIdEnt()
Return(GetIdEnt())
Static Function GetIdEnt()

Local aArea  := GetArea()
Local cIdEnt := ""
Local cURL   := PadR(GetNewPar("MV_TAFSURL","http://"),250)
Local oWs
Local lUsaGesEmp := IIF(FindFunction("FWFilialName") .And. FindFunction("FWSizeFilial") .And. FWSizeFilial() > 2,.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS := WsSPEDAdm():New()
oWS:cUSERTOKEN := "TOTVS"
	
oWS:oWSEMPRESA:cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")	
oWS:oWSEMPRESA:cCPF        := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
oWS:oWSEMPRESA:cIE         := SM0->M0_INSC
oWS:oWSEMPRESA:cIM         := SM0->M0_INSCM		
oWS:oWSEMPRESA:cNOME       := SM0->M0_NOMECOM
oWS:oWSEMPRESA:cFANTASIA   := IIF(lUsaGesEmp,FWFilialName(),Alltrim(SM0->M0_NOME))
oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(SM0->M0_ENDENT)[1]
oWS:oWSEMPRESA:cNUM        := FisGetEnd(SM0->M0_ENDENT)[3]
oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(SM0->M0_ENDENT)[4]
oWS:oWSEMPRESA:cUF         := SM0->M0_ESTENT
oWS:oWSEMPRESA:cCEP        := SM0->M0_CEPENT
oWS:oWSEMPRESA:cCOD_MUN    := SM0->M0_CODMUN
oWS:oWSEMPRESA:cCOD_PAIS   := "1058"
oWS:oWSEMPRESA:cBAIRRO     := SM0->M0_BAIRENT
oWS:oWSEMPRESA:cMUN        := SM0->M0_CIDENT
oWS:oWSEMPRESA:cCEP_CP     := Nil
oWS:oWSEMPRESA:cCP         := Nil
oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
oWS:oWSEMPRESA:cEMAIL      := UsrRetMail(RetCodUsr())
oWS:oWSEMPRESA:cNIRE       := SM0->M0_NIRE
oWS:oWSEMPRESA:dDTRE       := SM0->M0_DTRE
oWS:oWSEMPRESA:cNIT        := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
oWS:oWSEMPRESA:cINDSITESP  := ""
oWS:oWSEMPRESA:cID_MATRIZ  := ""

If lUsaGesEmp 
	oWS:oWSEMPRESA:CIDEMPRESA:= FwGrpCompany()+FwCodFil()
EndIf

oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
If oWs:ADMEMPRESAS()
	cIdEnt  := oWs:cADMEMPRESASRESULT
Else
	Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0009},3)
EndIf

RestArea(aArea)
Return(cIdEnt) 

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFCDate
Funcao de conversao de data para string em varios formatos 
*Função Original: FsDateConv (Eduardo Rieira - 20.10.2006)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param xData - Data a ser convertida
@param cMasc - Formato onde: DD = Dia; MM = Mes; YYYY ou YY = Ano   

@return cResult - Data Convertida 
/*/
//---------------------------------------------------------------------------- 
Function TAFCDate(xData,cMasc)

Local cDia    := ""
Local cMes    := ""
Local cAno    := ""
Local cData   := ""
Local cResult := ""
Local cAux    := ""

DEFAULT cMasc := "DDMMYYYY"    

cData := IIf (ValType(xData) == "D",DtoS(xData),xData)   

cDia := SubStr(cData,7,2)
cMes := SubStr(cData,5,2)
cAno := SubStr(cData,1,4)

While !Empty(cMasc)
	cAux := SubStr(cMasc,1,2)
	Do Case
		Case cAux == "DD"
			cResult += cDia
		Case cAux == "MM"
			cResult += cMes
		Case cAux == "YY"
			If SubStr(cMasc,1,4) == "YYYY"
				cResult += cAno
				cMasc := SubStr(cMasc,3)
			Else
				cResult += SubStr(cAno,3)
			EndIf			
	EndCase
	cMasc := SubStr(cMasc,3)
EndDo
Return(cResult)  

//---------------------------------------------------------------------------- 
/*/{Protheus.doc}  TAFInverte
Gera Chave de Acesso (cNf)
*Função Original:  Inverte (Autor: Não Informado)

@author Evandro dos Santos Oliveira
@since 24/03/2014
@version 1.0	

@param uCpo	 - Campo a ser Convertido

@return cRet - Campo Convertido
/*/
//---------------------------------------------------------------------------- 
Function TAFInverte(uCpo)

Local cCpo	:= uCpo
Local cRet	:= ""
Local cByte	:= ""
Local nAsc	:= 0
Local nI		:= 0
Local aChar	:= {}
Local nDiv	:= 0

Aadd(aChar,	{"0", "9"})
Aadd(aChar,	{"1", "8"})
Aadd(aChar,	{"2", "7"})
Aadd(aChar,	{"3", "6"})
Aadd(aChar,	{"4", "5"})
Aadd(aChar,	{"5", "4"})
Aadd(aChar,	{"6", "3"})
Aadd(aChar,	{"7", "2"})
Aadd(aChar,	{"8", "1"})
Aadd(aChar,	{"9", "0"})

For nI:= 1 to Len(cCpo)
   cByte := Upper(Subs(cCpo,nI,1))
   If (Asc(cByte) >= 48 .And. Asc(cByte) <= 57) .Or. ;	// 0 a 9
   		(Asc(cByte) >= 65 .And. Asc(cByte) <= 90) .Or. ;	// A a Z
   		Empty(cByte)	// " "
	   nAsc	:= Ascan(aChar,{|x| x[1] == cByte})
   	If nAsc > 0
   		cRet := cRet + aChar[nAsc,2]	// Funcao Inverte e chamada pelo rdmake de conversao
	   EndIf
	Else
		// Caracteres <> letras e numeros: mantem o caracter
		cRet := cRet + cByte
	EndIf
Next          

Return(cRet) 

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFLimTxt
*Função Original: SpedCCeTexto - (Sergio S. Fuzinaka - 04.08.2011) 
Função que valida o tamanho minimo do texto

@author Evandro dos Santos Oliveira
@since 24.04.2014
@version 1.00

@param	cTexto  - Texto a ser tratado
@param  nLimTam - Limite de Tamanho

/*/
//-----------------------------------------------------------------------
Function TAFLimTxt(cTexto,nLimTam)

Local lRet := .T.

Default nLimTam := 1000

// Tratamento do Texto para correcao da carta
cTexto := Alltrim(cTexto)
cTexto := StrTran(cTexto,Chr(10),"")
cTexto := StrTran(cTexto,Chr(13),"")

If Len(cTexto) > nLimTam
	cTexto := Left(cTexto,nLimTam)
Endif

If Len(cTexto) < 15
	MsgAlert(STR0043+cValToChar(nLimTam)+"  ","TAF") //"Texto com mínimo de 15 caracteres e máximo de "        
	lRet := .F.
Endif

Return( lRet )

//-----------------------------------------------------------------------
/*/{Protheus.doc} TAFNFePar
*Função Original: SpedNFePar - (Eduardo Riera - 18.06.2007) 
Função que valida o tamanho minimo do texto

@author Evandro dos Santos Oliveira
@since 22.05.2014
@version 1.00

/*/
//-----------------------------------------------------------------------
Function TAFNFePar()

Local oWs
Local aPerg  := {}
Local aParam := {"","","",0}
Local aCombo1:= {}
Local aCombo2:= {}
Local aCombo3:= {}
Local aCombo4:= {}
Local aCombo5:= {}
Local cCombo1:= ""
Local cCombo2:= ""
Local cCombo3:= ""
Local cCombo4:= ""
Local cCombo5:= ""
Local cIdEnt := ""
Local cURL   := PadR(GetNewPar("MV_TAFSURL",""),250)
Local nTempo := 0
Local cParNfePar := SM0->M0_CODIGO+SM0->M0_CODFIL+"SPEDNFEPAR"
Local cAvisoCont := Space(1000)
Local cModel	 := "55"
Local nOpcCont   := 0
Local lAdminTaf  := GetNewPar("MV_TAFADM",.T.)

aAdd(aCombo1,STR0055) //"1-Produção"
aAdd(aCombo1,STR0056) //"2-Homologação"
aAdd(aCombo2,STR0057) //"1-Normal"
aAdd(aCombo2,STR0058) //"2-Contingência off-line"
aAdd(aCombo2,STR0059) //"3-Contingência SCAN"
aAdd(aCombo2,STR0060) //"4-Ambiente Nacional"
aAdd(aCombo2,STR0061) //"5-Contigência DPEC"
aAdd(aCombo2,STR0062) //"6-Sefaz Virtual"
aAdd(aCombo2,STR0063) //"7-Contingência FS-DA"

aAdd(aCombo3,"2.00")
aAdd(aCombo4,"1.04")
aAdd(aCombo5,"1.01") 

If (IIf(lAdminTaf,PswAdmin( /*cUser*/, /*cPsw*/,RetCodUsr()) == 0,.T.))
	If TAFCTSpd() 
		If !Empty(cURL)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem o codigo da entidade                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			cIdEnt := TAFRIdEnt()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem o ambiente                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oWS := WsSpedCfgNFe():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:nAmbiente  := 0
			oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWS:CFGAMBIENTE()
			cCombo1 := oWS:cCfgAmbienteResult
			
			aAdd(aPerg,{2,STR0015,cCombo1,aCombo1,120,".T.",.T.,".T."}) //"Ambiente"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem a modalidade                                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:nModalidade:= 0
			oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWS:cModelo   := cModel
			oWS:CFGModalidade()
			cCombo2 := PADR(oWS:cCfgModalidadeResult,25)
			
			aAdd(aPerg,{2,STR0064,cCombo2,aCombo2,120,".T.",.T.,".T."}) //"Modalidade"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem a versao da NFe                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:cVersao    := "0.00"
			oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWS:CFGVersao()
			cCombo3 := oWS:cCfgVersaoResult
			aAdd(aPerg,{2,STR0065,cCombo3,aCombo3,120,".T.",.T.,".T."}) //"Versão"
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem a versao do DPEC                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:cVersao    := "0.00"
			oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWS:CfgVersaoDpec()
			cCombo5 := oWS:cCfgVersaoDpecResult
			aAdd(aPerg,{2,STR0066,cCombo5,aCombo5,120,".T.",.T.,".T."}) //"Versão DPEC"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem o tempo de espera                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oWS:cUSERTOKEN  := "TOTVS"
			oWS:cID_ENT     := cIdEnt
			oWS:nTempoEspera:= 0
			oWS:_URL        := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWS:CFGTempoEspera()
			nTempo := oWS:nCfgTempoEsperaResult
			
			aAdd(aPerg,{1,STR0067,nTempo,"99",".T.","",".T.",30,.F.})		//"Tempo de espera"
			
			aParam := {SubStr(cCombo1,1,1),SubStr(cCombo2,1,1),cCombo3,cCombo4,cCombo5,nTempo}
			If ParamBox(aPerg,"TAF SPED - NFe",aParam,,,,,,,cParNfePar,.T.,.F.)
				lContingencia	:=	Val(aParam[2])==2 .Or. Val(aParam[2])==3 .Or. Val(aParam[2])==5 .Or. Val(aParam[2])==7
				
				If lContingencia .And. Val(cCombo2)<>Val(aParam[2])
					While Empty(cAvisoCont) .And. nOpcCont<=1
						nOpcCont	:=	Aviso("TAF-NFE" + STR0068,@cAvisoCont,{STR0046,STR0047},3,,,,.T.)
					End
					If nOpcCont==2
						Aviso("TAF-NFE" + STR0068,STR0069+AllTrim(aParam[2])+STR0070,{STR0009},3)
					EndIf
				EndIf
				oWS := WsSpedCfgNFe():New()
				oWS:cUSERTOKEN := "TOTVS"
				oWS:cID_ENT    := cIdEnt
				oWS:nAmbiente  := Val(aParam[1])
				oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:CFGAMBIENTE()
				
				If !lContingencia .Or. (lContingencia .And. nOpcCont==1 .And. !Empty(cAvisoCont))
					oWS:cUSERTOKEN := "TOTVS"
					oWS:cID_ENT    := cIdEnt
					oWS:nModalidade:= Val(aParam[2])
					oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
					oWS:CfgModalidGrv()
				EndIf
				
				oWS:cUSERTOKEN := "TOTVS"
				oWS:cID_ENT    := cIdEnt
				oWS:cVersao    := aParam[3]
				oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:CFGVersao()
							
				oWS:cUSERTOKEN := "TOTVS"
				oWS:cID_ENT    := cIdEnt
				oWS:cVersao    := aParam[5]
				oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:CFGVersaoDpec()
				oWS:cUSERTOKEN  := "TOTVS"
				oWS:cID_ENT     := cIdEnt
				oWS:nTempoEspera:= aParam[5]
				oWS:_URL        := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:CFGTempoEspera()
				If !lContingencia  .Or. (lContingencia .And. nOpcCont==1 .And. !Empty(cAvisoCont))
					//-- Ct-e ativo.
					If !Empty(cAvisoCont)
						oWS:cUSERTOKEN := "TOTVS"
						oWS:cID_ENT    := cIdEnt
						oWS:nModalidade:= Val(aParam[2])
						oWS:cMotivo    := cAvisoCont
						oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
						oWS:CfgModalidGrv()
					EndIf
				EndIf
			EndIf
		Else
			Aviso("TAF-NFE",STR0071,{STR0009},3)//"Parâmetro MV_TAFSURL não configurado"
		EndIf
	Else
		Aviso("TAF-NFE",STR0020,{STR0009},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
Else
	Help( "", 1, "SEMPERM" )
EndIf

Return Nil   

//---------------------------------------------------------------------------
/*/{Protheus.doc}  TAFIdNfe
Retorna a Chave Eletronica da NFe

@author Evandro dos Santos Oliveira
@since 23/05/2014
@version 1.0	

@param cXml   - Xml na NFe
@param cAttId - Id do atributo a ser recuperado

@return cUri  - Chave Eletronica
/*/
//---------------------------------------------------------------------------- 
Function TAFIdNfe(cXML,cAttId)  

	Local nAt  := 0
	Local cURI := ""
	Local nSoma:= Len(cAttId)+2
	
	nAt := At(cAttId+'=',cXml)
	cURI:= SubStr(cXml,nAt+nSoma)
	nAt := At('"',cURI)
	If nAt == 0
		nAt := At("'",cURI)
	EndIf
	cURI:= SubStr(cURI,1,nAt-1) 
	
Return(cUri)  

