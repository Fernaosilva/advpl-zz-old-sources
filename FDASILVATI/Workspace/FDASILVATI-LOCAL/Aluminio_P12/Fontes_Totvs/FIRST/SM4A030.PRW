#INCLUDE "SM4A030.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"     
#include "SDIC.CH"
#include "ISAMQry.ch"
#INCLUDE "FWMVCDEF.CH"

Static cTipoNfe := ""
Static lRemote  := (GetRemoteType() != -1)
/*/{Protheus.doc} SPEDNFe
	Programa de transmissao da Nota fiscal eletronica
@author Rafael Almeida
@since 23/07/08
@version 1.0

/*/
Function SM4A030(cAlias, nReg, nOpc)//SPEDNFe 
Local aArea     := GetArea()
Local lRetorno  := .T.
Local nVezes    := 0

Private lBtnFiltro := .F.
Private lFiltraBrw := Empty(nOpc)
Private aIndArq

ChkHomolog()

While lRetorno
	lBtnFiltro:= .F.
    lRetorno := SpedNfe2(nVezes==0, cAlias, nReg, nOpc)
    nVezes++
    If !lBtnFiltro
    	Exit
    EndIf
EndDo
RestArea(aArea)
Return lRetorno

/*/{Protheus} SPEDNFe
	Programa de transmissao da Nota fiscal eletronica
@author Rafael Almeida
@since 23/07/08
@version 1.0

@param lInit, boolean, ()
@param cAlias, character, ()
/*/
Static Function SPEDNFe2(lInit, cAlias, nReg, nOpc)

Local aPerg     := {}
Local aCores    := {}
Local lRetorno  := .T.
Local oWs
Local cTSSVer   := ""
Local cIdEnt    := GetIdEnt()
Local cURL        := PadR(GetMv("MV_SPEDURL"),250)   
Local lEntAtiva := .T.
Local cPerg1
Local lOk		:= .F.

Local cAmbConfig	:= "2"
Local cVerLayout	:= "1.00"
Local cVerLayEven	:= "1.00"
Local cVerEven	:= "1.00"
Local cVerCCe 	:= "1.00"
Local cHorario	:= "2"
Local cHrVerao 	:= GetMv("MV_HRVERAO")

Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

Private cCondicao := ""
Private aRotina   := MenuDef()
Private cCadastro := STR0001 + " - Entidade : " + cIdEnt + " URL : " + Alltrim(cURL)  //"Monitoramento da NFe-SEFAZ"
Private cTabTrb
Private aPergCCe    := {}
Private aPerg2    := {}  

Default MV_PAR01 :="1"

If Empty(nOpc) //Abertura normal
	//------------------------------------------------
	// SERVICO A SER UTILIZADO- Nfe/CCe
	//------------------------------------------------
	
	aadd(aPerg2,{2,STR0018,"1-NFe",{"1-NFe","2-CCe"},120,".T.",.T.,".T."})
	If !ParamBox(aPerg2,"TOTVS Services SPED - NFe/CCe",,,,,,,,"TOTVSSPED",.T.,.T.)//"TOTVS Services SPED - NFe/CLe/CCe"
		Return Nil
	EndIf
	cPerg1 := MV_PAR01
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o serviço foi configurado - Somente o Adm pode configurar   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInit
		If (!IsReady() .Or. !IsReady(,2))
			If IsAdmin(cUsuario()) // Validar se o usuario é administrador
				SpedNFeCFG()
			Else
				HelProg(,"FISTRFNFe")
			EndIf
		EndIf	
	EndIf                   
	IsReady()
	
	If HrVerao() .And. cHrVerao == "1"
		oWS:=WsSpedCfgNfe():New()
		oWS:cUSERTOKEN 	  	:= "TOTVS"
		oWS:cID_ENT    		:= cIdEnt
		oWS:nAMBIENTECCE	:= 0
		oWS:cVERCCELAYOUT	:= "1.00"
		oWS:cVERCCELAYEVEN	:= "1.00"
		oWS:cVERCCEEVEN		:= "1.00"	
		oWS:cVERCCE			:= "1.00"
		oWS:cHORAVERAOCCE	:= "2"
		oWS:cHORARIOCCE		:= "2"
		oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
		lOk := oWS:CfgCCe()
		
		If lOk
			
			cAmbConfig	:= Left(oWs:oWsCfgCCeResult:cAmbiente,1)
			cVerLayout	:= oWs:oWsCfgCCeResult:cVerCCeLayout
			cVerLayEven	:= oWs:oWsCfgCCeResult:cVerCCeLayEven
			cVerEven	:= oWs:oWsCfgCCeResult:cVerCCeEven
			cVerCCe		:= oWs:oWsCfgCCeResult:cVerCCe	
			cHorario 	:= Left(oWS:oWsCfgCCeResult:cHorarioCCe,1)
			
			oWS:=WsSpedCfgNfe():New()
			oWS:cUSERTOKEN 	  	:= "TOTVS"
			oWS:cID_ENT    		:= cIdEnt
			oWS:nAMBIENTECCE	:= Val(cAmbConfig)
			oWS:cVERCCELAYOUT	:= cVerLayout
			oWS:cVERCCELAYEVEN	:= cVerLayEven
			oWS:cVERCCEEVEN		:= cVerEven	
			oWS:cVERCCE			:= cVerCCe
			oWS:cHORAVERAOCCE	:= "1"
			oWS:cHORARIOCCE		:= cHorario
			oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
			oWS:CfgCCe()
		EndIf
	ElseIf cHrVerao == "1"
		oWS:=WsSpedCfgNfe():New()
		oWS:cUSERTOKEN 	  	:= "TOTVS"
		oWS:cID_ENT    		:= cIdEnt
		oWS:nAMBIENTECCE	:= 0
		oWS:cVERCCELAYOUT	:= "1.00"
		oWS:cVERCCELAYEVEN	:= "1.00"
		oWS:cVERCCEEVEN		:= "1.00"	
		oWS:cVERCCE			:= "1.00"
		oWS:cHORAVERAOCCE	:= "2"
		oWS:cHORARIOCCE		:= "2"
		oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
		lOk := oWS:CfgCCe()
		
		If lOk
			
			cAmbConfig	:= Left(oWs:oWsCfgCCeResult:cAmbiente,1)
			cVerLayout	:= oWs:oWsCfgCCeResult:cVerCCeLayout
			cVerLayEven	:= oWs:oWsCfgCCeResult:cVerCCeLayEven
			cVerEven	:= oWs:oWsCfgCCeResult:cVerCCeEven
			cVerCCe		:= oWs:oWsCfgCCeResult:cVerCCe	
			cHorario 	:= Left(oWS:oWsCfgCCeResult:cHorarioCCe,1)
			
			oWS:=WsSpedCfgNfe():New()
			oWS:cUSERTOKEN 	  	:= "TOTVS"
			oWS:cID_ENT    		:= cIdEnt
			oWS:nAMBIENTECCE	:= Val(cAmbConfig)
			oWS:cVERCCELAYOUT	:= cVerLayout
			oWS:cVERCCELAYEVEN	:= cVerLayEven
			oWS:cVERCCEEVEN		:= cVerEven	
			oWS:cVERCCE			:= cVerCCe
			oWS:cHORAVERAOCCE	:= "2"
			oWS:cHORARIOCCE		:= cHorario
			oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
			oWS:CfgCCe()
		EndIf
	EndIf
	
	If Substr(cPerg1,1,1) == "1" .Or. Empty(MV_PAR01)	//NFe
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Montagem das perguntas                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aPerg,{2,STR0002,"",{STR0003,STR0004},120,".T.",.T.,".T."})  //"Tipo de NFe"###"1-Saída"###"2-Entrada"
		aadd(aPerg,{2,STR0005,"",{STR0006,STR0007,STR0008,STR0009,STR0010},120,".T.",.T.,".T."})  //"Filtra"###"1-Autorizadas"###"2-Sem filtro"###"3-Não Autorizadas"###"4-Transmitidas"###"5-Não Transmitidas"
		aadd(aPerg,{1,STR0011,PadR("",Len(SF2->F2_SERIE)),"",".T.","",".T.",30,.F.})	 //"Serie da Nota Fiscal"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao do Totvs Services SPED                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		oWS := SmWSNFeConfig():New()
		cCadastro += " - TSS Ver." + oWS:cTSSVer
		If ParamBox(aPerg,"SPED - NFe Ver." + cTSSVer ,,,,,,,,"SPEDNFE",.T.,.T.)
			aRotina   := MenuDef("1",SubStr(MV_PAR01,1,1))
			If SubStr(MV_PAR01,1,1) == "1"
				aCores    := GetLegenda(3)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Filtragem                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				cCondicao := "F2_FILIAL=='"+xFilial("SF2")+"'"
				If !Empty(MV_PAR03)
					cCondicao += ".AND.F2_SERIE=='"+MV_PAR03+"'"
				EndIf
				If SubStr(MV_PAR02,1,1) == "1" //"1-NF Autorizada"
					cCondicao += ".AND. F2_FIMP $'S' "
				ElseIf SubStr(MV_PAR02,1,1) == "3" //"3-Não Autorizadas"
					cCondicao += ".AND. F2_FIMP $'N' "
				ElseIf SubStr(MV_PAR02,1,1) == "4" //"4-Transmitidas"
					cCondicao += ".AND. F2_FIMP $'T' "
				ElseIf SubStr(MV_PAR02,1,1) == "5" //"5-Não Transmitidas"
					cCondicao += ".AND. F2_FIMP $' ' "				
				EndIf
				cTabTrb := "SF2"
				FiltraBrw()
				mBrowse("SF2","SPED - NFe",aRotina,,,,,M4A030LEG()) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Restaura a integridade da rotina                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SF2")
				RetIndex("SF2")
				dbClearFilter()
				aEval(aIndArq,{|x| Ferase(x[1]+OrdBagExt())})			
			Else
				If SF1->(FieldPos("F1_FIMP"))>0
					aCores    := GetLegenda(3)		
				Else
					aCores := Nil
				EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Filtragem                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cCondicao := "F1_FILIAL=='"+xFilial("SF1")+"' .AND. "
				cCondicao += "F1_FORMUL=='1'"
				If !Empty(MV_PAR03)
					cCondicao += ".AND.F1_SERIE=='"+MV_PAR03+"'"
				EndIf
				If SubStr(MV_PAR02,1,1) == "1" .And. SF1->(FieldPos("F1_FIMP"))>0 //"1-NF Autorizada"
					cCondicao += ".AND. F1_FIMP $'S' "
				ElseIf SubStr(MV_PAR02,1,1) == "3" .And. SF1->(FieldPos("F1_FIMP"))>0 //"3-Não Autorizadas"
					cCondicao += ".AND. F1_FIMP $'N' "
				ElseIf SubStr(MV_PAR02,1,1) == "4" .And. SF1->(FieldPos("F1_FIMP"))>0 //"4-Transmitidas"
					cCondicao += ".AND. F1_FIMP $'T' "
				ElseIf SubStr(MV_PAR02,1,1) == "5" .And. SF1->(FieldPos("F1_FIMP"))>0 //"5-Não Transmitidas"
					cCondicao += ".AND. F1_FIMP $' ' "				
				EndIf
				cTabTrb := "SF1"
				FiltraBrw()
				mBrowse("SF1","SPED - NFe",aRotina,,,,,M4A030LEG()) 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Restaura a integridade da rotina                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SF1")
				RetIndex("SF1")
				dbClearFilter()
				aEval(aIndArq,{|x| Ferase(x[1]+OrdBagExt())})			
			EndIf	
		Else
			lRetorno := .F.
		EndIf
	Else
	// Validacao da execucao do compatibilizador (NFE10R106) para Carta de Correcao Eletronica - CC-e
		If (SF2->(FieldPos("F2_EVENFLG")) > 0 .And. SF2->(FieldPos("F2_IDCCE")) > 0) .And. (SF1->(FieldPos("F1_EVENFLG")) > 0 .And. SF1->(FieldPos("F1_IDCCE")) > 0)
	
			cCadastro	:= "Monitoramento da CCe-SEFAZ" + " - Entidade : " + cIdEnt + " URL : " + Alltrim(cURL)	//"Monitoramento da CCe-SEFAZ"
			aRotina		:= MenuDef("2")
		
			aadd(aPergCCe,{2,"Tipo de NFe",PadR("",Len("2-Entrada")),{"1-Saída","2-Entrada"},120,".T.",.T.,".T."}) //"Tipo de NFe"###"1-Saída"###"2-Entrada
			aadd(aPergCCe,{1,"Serie da Nota Fiscal",PadR("",Len(SF2->F2_SERIE)),"",".T.","",".T.",30,.T.})	//"Serie da Nota Fiscal"
		   	aadd(aPergCCe,{1,"Nota Ate",Space(TAMSX3("F2_DOC")[1]),,,,,50,.F.})	//"Nota Ate"
		
				If lEntAtiva .And. (!lInit .Or. 	IsReady())
					If ParamBox(aPergCCe,"Carta de Correção",,,,,,,,"SPEDCCE",.T.,.T.)
					    If Substr(MV_PAR01,1,1) == "1"		
							aCores := {	{"F2_EVENFLG == '1'",'ENABLE'},;	//NF vinculada
										{"F2_EVENFLG $ ' 2'",'BR_CINZA'}}	//NF nao vinculada
						
							cTipoNfe	:= If(Substr(MV_PAR01,1,1) == "2","ENTRADA","SAIDA")
							
							// NF-e Autorizadas
							cCondicao := "F2_FILIAL=='"+xFilial("SF2")+"' .And. F2_FIMP$'S'"
							cCondicao += " .And. F2_SERIE=='"+MV_PAR02+"'"
										
							aFilBrw		:= {'SF2',cCondicao}
							cTabTrb := "SF2"
							FiltraBrw()
							//mBrowse( 6, 1,22,75,"SF2",,,,,,aCores,/*cTopFun*/,/*cBotFun*/,/*nFreeze*/,/*bParBloco*/,/*lNoTopFilter*/,.F.,.F.,)
							mBrowse("SF2","SPED - NFe",aRotina,,,,,M4A030LEG()) 
							// Restaura a integridade da rotina                                ³
							dbSelectArea("SF2")
							RetIndex("SF2")
							dbClearFilter()
							aEval(aIndArq,{|x| Ferase(x[1]+OrdBagExt())})	
						Else
							aCores := {	{"F1_EVENFLG == '1'",'ENABLE'},;	//NF vinculada
										{"F1_EVENFLG $ ' 2'",'BR_CINZA'}}	//NF nao vinculada
						
							// NF-e Autorizadas
							cCondicao := "F1_FILIAL=='"+xFilial("SF1")+"' .And. F1_FIMP$'S'"
							cCondicao += " .And. F1_SERIE=='"+MV_PAR02+"'"
										
							aFilBrw		:= {'SF1',cCondicao}
							cTabTrb := "SF1"
							FiltraBrw()
							//mBrowse( 6, 1,22,75,"SF1",,,,,,aCores,/*cTopFun*/,/*cBotFun*/,/*nFreeze*/,/*bParBloco*/,/*lNoTopFilter*/,.F.,.F.,)
							mBrowse("SF1","SPED - NFe",aRotina,,,,,M4A030LEG()) 
							// Restaura a integridade da rotina                                ³
							dbSelectArea("SF1")
							RetIndex("SF1")
							dbClearFilter()
							aEval(aIndArq,{|x| Ferase(x[1]+OrdBagExt())})	
						EndIf
					Else
						lRetorno := .F.
					EndIf
				Else
					HelProg(,"FISTRFNFe")
					lRetorno := .F.
				EndIf	
			
		Else
			Aviso("SPED","Execute o compatibilizador para Carta de Correção Eletrônica - CC-e !!!",{"OK"},3)
		Endif
		
	EndIf
ElseIf nOpc == 1 //Wiz. Config
	SpedNFeCFG()
ElseIf nOpc == 2 //Parâmetros NFe
	SpedNFePar()
ElseIf nOpc == 3 //Status SEFAZ
	SpedNFeStatus()
ElseIf nOpc == 4 
	SpedNFePacote()
ElseIf nOpc == 5 //"Transmissão"
	SpedNFeRemessa()
ElseIf nOpc == 6 //Inutilização
	SpedInutil()
ElseIf nOpc == 7 //Danfe
	SpedDanfe()
ElseIf nOpc == 8 //Monitor NFe
	SpedNFe1Mnt(IIF(cAlias == "SF2", '1', '2'))
ElseIf nOpc == 9 //"Exportar NFe"
	SpedExport(1)
ElseIf nOpc == 10 //"Contribuinte"
	SpedConsCad()
ElseIf nOpc == 11 //"Cancelar"
	SpedCanc(cTabTrb) 
ElseIf nOpc == 12 //"Parâmetros CCe"
	SpedCCePar()
ElseIf nOpc == 13 //"Transmissão CCe"
	lRetorno := (lRestCall .And. SpedCCeRemessa(cAlias, nReg, 3))
ElseIf nOpc == 14 //"Monitor CCe"
	SpedCCeMnt(cAlias, nReg, 3)
ElseIf nOpc == 15 //"Exportar CCe"
	SpedExport(2)
EndIf

Return(lRetorno)

/*/{Protheus.doc} SPEDNFe
	Esta rotina monta uma dialog com a descricao das cores da Mbrowse
@author Eduardo Riera
@since 02/08/2007
@version 1.0

/*/
Function SpedNfeLeg()

BrwLegenda(cCadastro,STR0015,GetLegenda())  //"Legenda"


Return(.T.)

/*/{Protheus} MenuDef
	Utilizacao de menu Funcional
@author Eduardo Riera
@since 02/08/2007
@version 1.0

@param crotina, character, Array com opcoes da rotina

@description

Parametros	Parametros do array a Rotina:
          	1. Nome a aparecer no cabecalho
          	2. Nome da Rotina associada
          	3. Reservado
          	4. Tipo de Transa‡„o a ser efetuada:
          		  1 - Pesquisa e Posiciona em um Banco de Dados
          	    2 - Simplesmente Mostra os Campos
          	    3 - Inclui registros no Bancos de Dados
          	    4 - Altera o registro corrente
          	    5 - Remove o registro corrente do Banco de Dados
          	5. Nivel de acesso
          	6. Habilita Menu Funcional

/*/
Static Function MenuDef(crotina,cTipoNf)

Default cRotina:="1" 
Default cTipoNf:=""
Private aRotina:={}

If cRotina == "1"	//NFe


	aRotina := {	{STR0016,"AxPesqui"       ,3},;  //"Pesquisar" PesqBrw
							{"Wiz.Config.","SpedNFeCfg"    ,3},; 
							{SubStr(STR0017,1,1)+"&"+SubStr(STR0017,2),"SpedNFePar"    ,3},;  //"Parâmetros"###"Parâmetros"
							{"Status SEFAZ","SpedNFeStatus" ,3},;
							{"Pacote TSS","SpedNFePacote" ,3},;  
							{STR0018,"SpedNFeRemessa",3},;  //"Transmissão"
							{"Inutilização","SpedInutil",3},;  
							{"DANFE","SpedDanfe"     ,3},;
							{STR0019,"SpedNFe1Mnt('"+cTipoNf+"')"        ,3},;  //"Monitor"
							{"Refresh","Processa({|lEnd| FUpdStatus()})",3},; //
							{"Exportar","SpedExport(1)"		,3},;  //"Exportar"
							{STR0015,"M4A030LEG"    		,3},;   //"Legenda"
							{STR0112,"SpedConsCad"		 	,3}; //"Contribuinte"
						,	{STR0232,"SpedCanc(cTabTrb)"		 	,4}; //"Cancelar"
				}
Else

	aRotina := {{"Pesquisar","AxPesqui"       ,3},; //"Pesquisar"
				{"Wiz.Config.","SpedNFeCfg"    ,3},; //"Wiz.Config."
				{"Parâmetros","SpedCCePar"    ,3},; //"Parâmetros"
				{STR0018,"SpedCCeRemessa",3},; //"Transmissao"
				{STR0019,"SpedCCeMnt"    ,3},; //"Monitor"
				{"Exportar","SpedExport(2)"    	,3},; //"Exportar"
				{"Visualiza Doc.","SpedVisualDoc" ,3},; //"Visualiza Doc."
			    {"Filtro","SpedFiltro"	 ,3},; //"Filtro"
				{STR0015,"SpedCCeLeg"    ,3}} //"Legenda"	
				
				
				
Endif				
Return(aRotina)

/*/{Protheus.doc} MenuDef
	Rotina de chamada do WS de impressao da DANFE
@author Eduardo Riera
@since 02/08/2007
@version 1.0

/*/
Function SpedDanfe()

Local cIdEnt
Local nTipDoc
Local aBoleto := {}

If IsReady() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	u_PrtNfeSef(cIdEnt,,,,@nTipDoc,,,@aBoleto)
	If nTipDoc == 2 .And. Len(aBoleto) > 0 .And. AllTrim(GetMV("MV_FATUNI")) >= "4"
		NfeUtilBole(.F.,aBoleto,"SF2",6) 
	EndIf
EndIf

/*/{Protheus.doc} SpedNFeRemessa
	Rotina de remessa da Nota fiscal eletronica para o Totvs Service SPED
@author Eduardo Riera
@since 02/08/2007
@version 1.0

/*/
Function SpedNFeRemessa()

SpedNFeRe2()

Return

/*/{Protheus.doc} SpedNFeRe2
	Rotina de remessa da Nota fiscal eletronica para o Totvs Service SPED - utilizada em personalizacoes
@author Eduardo Riera
@since 02/08/2007
@version 1.0

@param cSerie, character, Serie da NF
@param cNotaIni, character, Nota inicial
@param cNotaFim, character, Nota final
/*/
Function SpedNFeRe2(cSerie,cNotaIni,cNotaFim)

Local aArea       := GetArea()
Local aPerg       := {}
Local aParam      := {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC)),Space(Len(SF2->F2_DOC))}
Local aTexto      := {}     
Local aXML        := {}
Local cRetorno    := ""
Local cIdEnt      := ""
Local cModalidade := ""
Local cAmbiente   := ""
Local cVersao     := "3.10"
Local cVersaoCTe  := ""
Local cVersaoDpec := ""
Local cMonitorSEF := ""     
Local cSugestao   := ""
Local cURL        := PadR(GetMv("MV_SPEDURL"),250)
Local cVersTSS    := ""  
Local nX          := 0
Local lOk         := .T.
Local oWs
Local oWizard 
Local cModel      := "55"
Local lNfeCancEven:= GetMv("MV_NFECAEV", .T.)	//-- Cancelamento de NF-e por Evento
			
If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf

If cSerie == Nil
	MV_PAR01 := aParam[01] := PadR(ParamLoad("SPEDNFEREM",aPerg,1,aParam[01]),Len(SF2->F2_SERIE))
	MV_PAR02 := aParam[02] := PadR(ParamLoad("SPEDNFEREM",aPerg,2,aParam[02]),Len(SF2->F2_DOC))
	MV_PAR03 := aParam[03] := PadR(ParamLoad("SPEDNFEREM",aPerg,3,aParam[03]),Len(SF2->F2_DOC))
Else
	MV_PAR01 := aParam[01] := cSerie
	MV_PAR02 := aParam[02] := cNotaIni
	MV_PAR03 := aParam[03] := cNotaFim
EndIf

aadd(aPerg,{1,"Serie da Nota Fiscal",aParam[01],"",".T.","",".T.",30,.F.})	
aadd(aPerg,{1,"Nota fiscal inicial",aParam[02],"",".T.","",".T.",30,.T.})	
aadd(aPerg,{1,"Nota fiscal final",aParam[03],"",".T.","",".T.",30,.T.}) 

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem o ambiente de execucao do Totvs Services SPED                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWS := SmWSNFeConfig():New()
		lOk := oWS:CfgAmbiente(@cAmbiente)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem a modalidade de execucao do Totvs Services SPED                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk
			lOk := oWS:CfgModalidade(@cModalidade)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem a versao de trabalho da NFe do Totvs Services SPED                ³
		If lOk
			lOk := oWS:CfgVersao(@cVersao)
		EndIf	
	   	If lOk
			lOk := oWS:CfgVersaoCTE(@cVersaoCTe)
		EndIf	
		If lOk
			lOk := oWS:CfgVersaoDpec(@cVersaoDpec)
		EndIf			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o status na SEFAZ                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
			lOk := oWS:MONITORSEFAZMODELO()//lOk := oWS:MONITORSEFAZ()//cMonitorSEF := oWS:cMonitorSefazResult
			If lOk
				aXML := oWS:oWsMonitorSefazModeloResult:OWSMONITORSTATUSSEFAZMODELO
				For nX := 1 To Len(aXML)
					Do Case
						Case aXML[nX]:cModelo == "55"
							cMonitorSEF += "- NFe"+CRLF
							cMonitorSEF += "Versao do layout: "+cVersao+CRLF	
							If !Empty(aXML[nX]:cSugestao)
								cSugestao += "Sugestão"+"(NFe)"+": "+aXML[nX]:cSugestao+CRLF 
							EndIf
							
						Case aXML[nX]:cModelo == "57"
							cMonitorSEF += "- CTe"+CRLF
							cMonitorSEF += "Versao do layout: "+cVersaoCTe+CRLF	//"Versao do layout: "
							If !Empty(aXML[nX]:cSugestao)
								cSugestao += "Sugestão"+"(CTe)"+": "+aXML[nX]:cSugestao+CRLF //"Sugestão"
							EndIf
					EndCase
					cMonitorSEF += Space(6)+"Versão da mensagem"+": "+aXML[nX]:cVersaoMensagem+CRLF //"Versão da mensagem"
					cMonitorSEF += Space(6)+"Código do Status"+": "+aXML[nX]:cStatusCodigo+"-"+aXML[nX]:cStatusMensagem+CRLF //"Código do Status"
	                cMonitorSEF += Space(6)+"UF Origem"+": "+aXML[nX]:cUFOrigem //"UF Origem"
	                If !Empty(aXML[nX]:cUFResposta)
		                cMonitorSEF += "("+aXML[nX]:cUFResposta+")"+CRLF //"UF Resposta"
		   			Else
		   				cMonitorSEF += CRLF
		   			EndIf
	                If aXML[nX]:nTempoMedioSEF <> Nil
						cMonitorSEF += Space(6)+"Tempo de espera"+": "+Str(aXML[nX]:nTempoMedioSEF,6)+CRLF //"Tempo de espera"
					EndIf
					If !Empty(aXML[nX]:cMotivo)
						cMonitorSEF += Space(6)+"Motivo"+": "+aXML[nX]:cMotivo+CRLF //"Motivo"
					EndIf
					If !Empty(aXML[nX]:cObservacao)
						cMonitorSEF += Space(6)+"Observação"+": "+aXML[nX]:cObservacao+CRLF //"Observação"
					EndIf
				Next nX
			EndIf
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem da Interface                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (lOk == .T. .or. lOk == Nil)
			aadd(aTexto,{})
			aTexto[1] := "Esta rotina tem como objetivo auxilia-lo na transmissão da Nota Fiscal eletrônica para o serviço Totvs Services SPED. " 
			aTexto[1] += "Neste momento o Totvs Services SPED, está operando com a seguinte configuração: "+CRLF+CRLF 
			aTexto[1] += "Ambiente: "+cAmbiente+CRLF 
			aTexto[1] += "Modalidade de emissão: "+cModalidade+CRLF	
			If !Empty(cSugestao)
				aTexto[1] += CRLF
				aTexto[1] += cSugestao
				aTexto[1] += CRLF
			EndIf			
			aTexto[1] += cMonitorSEF
			
			aadd(aTexto,{})
		
			DEFINE WIZARD oWizard ;
				TITLE "Assistente de transmissão da Nota Fiscal Eletrônica";
				HEADER "Atenção";
				MESSAGE "Siga atentamente os passos para a configuração da nota fiscal eletrônica.";
				TEXT aTexto[1] ;
				NEXT {|| .T.} ;
				FINISH {||.T.}
		
			CREATE PANEL oWizard  ;
				HEADER "Assistente de transmissão da Nota Fiscal Eletrônica" ;
				MESSAGE ""	;
				BACK {|| .T.} ;
				NEXT {|| ParamSave("SPEDNFEREM",aPerg,"1"),Processa({|lEnd| cRetorno := SpedNFeTrf(aArea[1],aParam[1],aParam[2],aParam[3], @lEnd)}),aTexto[02]:= cRetorno,.T.} ;
				PANEL
		    ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,oWizard:oMPanel[2],"SPEDNFEREM",.T.,.T.)
		
			CREATE PANEL oWizard  ;
				HEADER "Assistente de transmissão da Nota Fiscal Eletrônica";
				MESSAGE "";
				BACK {|| .T.} ;
				FINISH {|| .T.} ;
				PANEL
			@ 010,010 GET aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3]
			ACTIVATE WIZARD oWizard CENTERED
		EndIf
	EndIf
Else

	Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3) 

EndIf

SF2->(dbGoBottom())
FiltraBrw()

RestArea(aArea)
Return

/*/{Protheus} SpedNFeTrf
	Rotina de remessa da Nota fiscal eletronica para o Totvs Service SPED - utilizada em personalizacoes
@author Eduardo Riera
@since 02/08/2007
@version 1.0

@param cAlias, character, Alias da tabela da Mbrowse
@param cSerie, character, Serie da NF
@param cNotaIni, character, Nota inicial
@param cNotaFim, character, Nota final
@param lEnd, boolean, Controle de encerramento
/*/
Static Function SpedNFeTrf(cAlias,cSerie,cNotaIni,cNotaFim, lEnd)
Local aNotas    := {}
Local cRetorno  := ""
Local oWs

XSELECT "SF2", #(Recno()) ;
	FROM (TAB SF2 ;
		WHERE &("F2_FILIAL == '"+xFilial("SF2")+"'" ;
			+	" .And. F2_DOC >= '"+cNotaIni+"' .And. F2_DOC <= '"+cNotaFim+"'" ;
			+	" .And. F2_SERIE == '"+cSerie+"'") ;
		ORDER 6 );
PROC (aAdd(aNotas, aLine))

XSELECT "SF1", #(Recno()) ;
	FROM (TAB SF1 ;
		WHERE &("F1_FILIAL == '"+xFilial("SF1")+"'" ;
			+	" .And. F1_DOC >= '"+cNotaIni+"' .And. F1_DOC <= '"+cNotaFim+"'" ;
			+	" .And. F1_SERIE == '"+cSerie+"'") ;
		ORDER 1 );
PROC (aAdd(aNotas, aLine))

SpedCtrEmi()// Força a emissão em ambiente de homologação para a empresa teste. Rafael Almeida.

oWS := SmWSNFeTramite():New()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cancela as notas do dia anterior                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SpedNFeCan(oWS) //TODO: Remover linha e função chamada, além da função de job

lEnd := oWS:Remessa(aNotas, @cRetorno)

Return(cRetorno)

/*/{Protheus.doc} SpedNFePar
	Parametriza o  Totvs Services para a nota fiscal eletronica
@author Eduardo Riera
@since 02/08/2007
@version 1.0

/*/
Function SpedNFePar(nReq)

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
Local cModel := "55"
Local cURL   := PadR(GetMv("MV_SPEDURL"),250)
Local nTempo := 0
Local cAvisoCont := Space(1000)
Local nOpcCont   := 0
Local lContingencia
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local lRet	:= .T.
Local cJson
 
If Empty(cURL)
	cUrl := PadR("http://localhost:8080/",250)

EndIf

aCombo1 := SmCmbParNfe("environment")
aCombo2 := SmCmbParNfe("modality")
aCombo3 := SmCmbParNfe("version")
aCombo4 := SmCmbParNfe("CTeRequired")
aCombo5 := SmCmbParNfe("DPECRequired")

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdEnt := GetIdEnt()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o ambiente                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oWS := SmWSNFeConfig():New()
	oWS:CfgAmbiente(@cCombo1)

	aadd(aPerg,{2,If(lRestCall,"environment",STR0027),cCombo1,aCombo1,120,".T.",.T.,".T."})  //"Ambiente"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a modalidade                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	oWS:CfgModalidade(@cCombo2)
	
	aadd(aPerg,{2,If(lRestCall,"modality",STR0028),cCombo2,aCombo2,120,".T.",.T.,".T."})  //"Modalidade"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:CfgVersao(@cCombo3)
	aadd(aPerg,{2,If(lRestCall,"version",STR0029),cCombo3,aCombo3,120,".T.",.T.,".T."})  //"Versão"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao do CTe                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:CfgVersaoCTe(@cCombo4)
	aadd(aPerg,{2,If(lRestCall,"CTeRequired",STR0037+" CTe"),cCombo4,aCombo4,120,".T.",.T.,".T."}) //"Versão"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao do DPEC                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:CfgVersaoDpec(@cCombo5)
	aadd(aPerg,{2,If(lRestCall,"DPECRequired",STR0037+" DPEC"),cCombo5,aCombo5,120,".T.",.T.,".T."}) //"Versão DPEC"	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o tempo de espera                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:CFGTempoEspera(@nTempo)
		
	aadd(aPerg,{1,If(lRestCall,"waitingTime",STR0030),nTempo,"99",".T.","",".T.",30,.F.})		 //"Tempo de espera"
	
	aParam := {SubStr(cCombo1,1,1),SubStr(cCombo2,1,1),cCombo3,cCombo4,cCombo5,nTempo}
	
	If lRestCall
		If nReq == 2
			// Monta json de resposta
			cJson := '{"nfe":{'
			Aeval(aPerg, {|e,nX| cJson += If(nX> 1, ',',"") + '"' + aPerg[nX,2] + '": ' + SmTrimJson(cValToChar(aParam[nX])) + ''})
		Else
			oDados    := oDados[#"nfe"]
			aParam[1] := oDados[#"environment"]	
			aParam[2] := oDados[#"modality"]
			aParam[3] := oDados[#"version"]
			aParam[4] := oDados[#"CTeRequired"]
			aParam[5] := oDados[#"DPECRequired"]
			//aParam[6] := oDados[#"DPECRequired"]
		Endif	
	Endif
	
	If lRestCall .Or. ;
		ParamBox(aPerg,"SPED - NFe",aParam,,,,,,,"SPEDNFEPAR",.T.,.F.)
		
		lContingencia	:=	Val(aParam[2])==2 .Or. Val(aParam[2])==3 .Or. Val(aParam[2])==5 .Or. Val(aParam[2])==7 .Or. Val(aParam[2])==8 .Or. Val(aParam[2])==9
		
		If !lRestCall
			If lContingencia .And. Val(cCombo2)<>Val(aParam[2])
				while Empty(cAvisoCont) .And. nOpcCont<=1
					cString := ""
	
					oFontLoc := TFont():New( 'Mono AS', 6, 15 )
					DEFINE MSDIALOG oDlg TITLE "Motivo da Contigência" FROM 15,20 to 25,62
					DEFINE SBUTTON FROM 52, 101.8 TYPE 1  ENABLE OF oDlg ACTION (nOpcCont := 1,oDlg:End())
					DEFINE SBUTTON FROM 52, 128.9 TYPE 2  ENABLE OF oDlg ACTION (nOpcCont := 2,oDlg:End())
					@ 0.5,0.7  GET oGet VAR cString OF oDlg MEMO size 150,40 COLOR CLR_BLACK,CLR_HGRAY
					oGet:oFont     := oFontLoc
					oGet:bRClicked := {||AllwaysTrue()}
					ACTIVATE MSDIALOG oDlg
					oFontLoc:End()
	
					If nOpcCont == 1
						cAvisoCont := cString
					EndIf
				End
				If nOpcCont==2
					Aviso("SPED - Motivo da Contingência","A modalidade informada ("+AllTrim(aParam[2])+") não será considerada nas transmissões dos documentos fiscais, pois para que esta modadlidade seja utilizada é necessário se informar o motivo desta alteração, e neste caso não foi informado.",{"Ok"},3)
				EndIf
			EndIf
		ElseIf nReq == 1 // Na requisição POST e chamada via REST, obtem o motivo da contingência
			If lContingencia .And. Val(cCombo2)<>Val(aParam[2])
				cAvisoCont := oDados[#"reasonContingency"]
				nOpcCont := 1
			Endif	
		Endif
		
		If !lRestCall .Or. nReq == 1	
			oWS:CfgAmbiente(,Val(aParam[1]))
			If !lContingencia .Or. (lContingencia .And. nOpcCont==1 .And. !Empty(cAvisoCont))		
				oWS:CFGModalidade(,Val(aParam[2]))
		    EndIf
		    oWS:CfgVersao(,aParam[3])
	
			oWS:CFGVersaoctE(,aParam[4])
	
			oWS:CFGVersaoDpec(,aParam[5])
		
			oWS:CFGTempoEspera(,aParam[6])
			
			If !lContingencia .Or. (lContingencia .And. nOpcCont==1 .And. !Empty(cAvisoCont))
				oWS:oWS:cUSERTOKEN := "TOTVS"
				oWS:oWS:cID_ENT    := cIdEnt
				oWS:oWS:nModalidade:= Val(aParam[2])
				oWS:oWS:cMotivo    := cAvisoCont
				oWS:oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				oWS:oWS:CfgModalidGrv()
			EndIf
			If lRestCall
				cJson := '{ "message": "Parâmetros configurados com sucesso" }'
				SmRestResponse(cJson)
			Endif
		ElseIf lRestCall .And. nReq == 2
			oWs2 := WsSpedCfgNFe():New()	
			oWS2:cUSERTOKEN := "TOTVS"
			oWS2:cID_ENT    := cIdEnt
			oWS2:dDATEINIC  := SToD("  /  /    ")
			oWS2:dDATEFIM   := SToD("  /  /    ")
			oWS2:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			cMotivo := ""
			If oWs2:GetDateCont()
				If Type("oWS2:oWSGETDATECONTRESULT")=="O" .And. Type("oWS2:oWSGETDATECONTRESULT:OWSGETCONT")=="A" .And. Len(oWS2:oWSGETDATECONTRESULT:OWSGETCONT)>0
					cMotivo := aTail(oWS2:oWsGetDateContResult:oWsGetCont):cXMotivo
				Endif	
			Endif	
			cJson += ', "reasonContingency": ' + SmTrimJson(cMotivo)
			cJson += "}"			
			SmRestResponse(cJson)
		EndIf
	EndIf
Else

	If lRestCall
		lRet	:= .F.
		Help(2,"SPED",STR0031,"")  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	Else
		Aviso("SPED",STR0031,{"Ok"},3)  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	Endif	

EndIf

Return lRet

/*/{Protheus.doc} SpedNFeStatus
	Analisa o Status do Servico da NFe
@author Eduardo Riera
@since 02/08/2007
@version 1.0

/*/
Function SpedNFeStatus()

Local oWS
Local oDlg
Local oGet
Local cIdEnt  := ""
Local cURL    := PadR(GetMv("MV_SPEDURL"),250)
Local aSize   := {}
Local cStatus := ""          

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf


If IsReady() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instancia a classe                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cIdEnt)
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
			If oWS:MONITORSEFAZEX()
				aSize := MsAdvSize()
				
				cStatus += "Versão da mensagem"+": "+oWS:oWsMonitorSefazExResult:cVersaoMensagem+CRLF 
				cStatus += "Código do Status"+": "+oWS:oWsMonitorSefazExResult:cStatusCodigo+"-"+oWS:oWsMonitorSefazExResult:cStatusMensagem+CRLF 
                cStatus += "UF Origem"+": "+oWS:oWsMonitorSefazExResult:cUFOrigem+CRLF 
                cStatus += "UF Resposta"+": "+oWS:oWsMonitorSefazExResult:cUFResposta+CRLF 
				cStatus += "Tempo de espera"+": "+Str(oWS:oWsMonitorSefazExResult:nTempoMedioSEF,6)+CRLF+CRLF
				cStatus += "Motivo"+": "+oWS:oWsMonitorSefazExResult:cMotivo+CRLF+CRLF
				cStatus += "Observação"+": "+oWS:oWsMonitorSefazExResult:cObservacao+CRLF+CRLF
				cStatus += "Sugestão"+": "+oWS:oWsMonitorSefazExResult:cSugestao+CRLF+CRLF
				
				cStatus += "Versão da mensagem"+": "+oWS:oWsMonitorSefazExResult:cVersaoMensagem+CRLF
				cStatus += "Código do Status"+": "+oWS:oWsMonitorSefazExResult:cStatusCodigo+"-"+oWS:oWsMonitorSefazExResult:cStatusMensagem+CRLF
                cStatus += "UF Origem"+": "+oWS:oWsMonitorSefazExResult:cUFOrigem+CRLF
                cStatus += "UF Resposta"+": "+oWS:oWsMonitorSefazExResult:cUFResposta+CRLF
				cStatus += "Tempo de espera"+": "+Str(oWS:oWsMonitorSefazExResult:nTempoMedioSEF,6)+CRLF+CRLF
				cStatus += "Motivo"+": "+oWS:oWsMonitorSefazExResult:cMotivo+CRLF+CRLF
				cStatus += "Observação"+": "+oWS:oWsMonitorSefazExResult:cObservacao+CRLF+CRLF
				cStatus += "Sugestão"+": "+oWS:oWsMonitorSefazExResult:cSugestao+CRLF+CRLF 
										
				DEFINE MSDIALOG oDlg TITLE "SPED - NFe" From 017,000 to (aSize[6]/3),(aSize[5]/2) OF oMainWnd PIXEL
				@ 005,005 GET oGet VAR cStatus OF oDlg SIZE (aSize[3]/2)-005,(aSize[4]/3)-032 PIXEL MULTILINE
				oGet:lReadOnly := .T.
				@ (aSize[4]/3)-022,(aSize[3]/2)-040 BUTTON oBtn1 PROMPT "Ok"   		ACTION oDlg:End() OF oDlg PIXEL SIZE 035,011 
				@ (aSize[4]/3)-022,(aSize[3]/2)-080 BUTTON oBtn2 PROMPT "Detalhes"   		ACTION (Aviso("Detalhes",oWS:oWsMonitorSefazExResult:cLogAuditoria,{"Ok"},3)) OF oDlg PIXEL SIZE 035,011 WHEN !Empty(oWS:oWsMonitorSefazExResult:cLogAuditoria)
				ACTIVATE MSDIALOG oDlg	CENTERED
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
			EndIf	
		EndIf
	Else
		Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3)	
	EndIf
Else
	Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3)	
EndIf

/*/{Protheus.doc} SpedNFeCFG
	Configura o Totvs Services para a nota fiscal eletronica
@author Eduardo Riera
@since 02/08/2007
@version 1.0

/*/
Function SpedNFeCFG()

Local oWizard
Local oCombo 
Local cURL      := PadR(GetMv("MV_SPEDURL"),250)
Local cCert     := Space(250)
Local cKey      := Space(250)
Local cPassWord := Space(20)
Local cCombo    := ""
Local aTexto    := {}
Local aPerg     := {}
Local aPerg2    := {}
Local aParam    := {}
Local aParam2   := {}         

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250) 
EndIf


aadd(aParam,PadR(GetMv("MV_RELSERV"),250))
If GetMv("MV_RELAUTH",,.F.)
	aadd(aParam,PadR(GetMv("MV_RELACNT",,""),250))
Else
	aadd(aParam,PadR(GetMv("MV_RELFROM",,""),250))
EndIf
aadd(aParam,PadR(GetMv("MV_RELPSW"),250))
aadd(aParam,PadR(GetMv("MV_RELFROM",,""),250))
aadd(aParam,GetMv("MV_RELAUTH",,.F.))
aadd(aParam,PadR("",250))
aadd(aParam,GetMv("MV_RELSSL",,.F.))
aadd(aParam,GetMv("MV_RELTLS",,.F.))
aadd(aParam,.F.) // DANFE por e-mail


aadd(aPerg,{1,STR0032,aParam[1],"",".T.","",".T.",120,.F.})	 //"Servidor SMTP"
aadd(aPerg,{1,STR0033,aParam[2],"",".T.","",".T.",120,.F.})	 //"Login do e-mail"
aadd(aPerg,{8,STR0034,aParam[3],"",".T.","",".T.",120,.F.})	 //"Senha"
aadd(aPerg,{1,STR0035,aParam[4],"",".T.","",".T.",120,.F.})	 //"Conta de e-mail"
aadd(aPerg,{4,STR0036,aParam[5],STR0037,040,".T.",.F.})        //"Autenticação"###"Requerida"
aadd(aPerg,{1,STR0038,aParam[6],"",".T.","",".T.",120,.F.})	 //"Conta de e-mail de notificação"
aadd(aPerg,{4,STR0078,aParam[7],STR0079,040,".T.",.F.})     //"Utilizar conexão segura?"###"Sim"
aadd(aPerg,{4,STR0109,aParam[8],STR0079,040,".T.",.F.})     //"Utilizar conexão segura TLS?"###"Sim"
aadd(aPerg,{4,STR0231,aParam[9],STR0079,040,".T.",.F.})     //"Enviar DANFE por e-mail?"###"Sim"



aadd(aParam2,PadR(GetMv("MV_RELSERV"),250))
If GetMv("MV_RELAUTH",,.F.)
	aadd(aParam2,PadR(GetMv("MV_RELACNT",,""),250))
Else
	aadd(aParam2,PadR(GetMv("MV_RELFROM",,""),250))
EndIf
aadd(aParam2,PadR(GetMv("MV_RELPSW"),250))
aadd(aParam2,GetMv("MV_RELSSL",,.F.))

aadd(aPerg2,{1,STR0039,aParam[1],"",".T.","",".T.",120,.F.})	 //"Servidor POP"
aadd(aPerg2,{1,STR0033,aParam[2],"",".T.","",".T.",120,.F.})	 //"Login do e-mail"
aadd(aPerg2,{8,STR0034,aParam[3],"",".T.","",".T.",120,.F.})	 //"Senha"
aadd(aPerg2,{4,STR0078,aParam2[4],STR0079,040,".T.",.F.})        //"Utilizar conexão segura?"###"Sim"
If IsAdmin(cUsuario()) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem da Interface                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aTexto,{})
	aTexto[1] := STR0040+CRLF  //"Esta rotina tem como objetivo ajuda-lo na configuração da integração com o Protheus com o serviço Totvs Services SPED. "
	aTexto[1] += STR0041  //"O primeiro passo é configurar a conexão do Protheus com o serviço."
	
	aadd(aTexto,{})
	aTexto[2] := STR0042 //"Você concluíu com sucesso a configuração da integração do Protheus para o Totvs Services."
	
	DEFINE WIZARD oWizard ;
		TITLE STR0043;  //"Assistente de configuração da Nota Fiscal Eletrônica"
		HEADER STR0044; //"Atenção"
		MESSAGE STR0045;  //"Siga atentamente os passos para a configuração da nota fiscal eletrônica."
		TEXT aTexto[1] ;
		NEXT {|| .T.} ;
		FINISH {||.T.}
		
	CREATE PANEL oWizard  ;
		HEADER STR0043 ;  //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| .T.} ;
		NEXT {|| IsCDReady(@oCombo:nAt,@cCert,@cKey,@cPassWord)} ;
		PANEL

	@ 010,010 SAY STR0046 SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe o tipo de certificado digital"
	@ 010,105 COMBOBOX oCombo VAR cCombo ITEMS {STR0047,STR0048} SIZE 120,010 OF oWizard:oMPanel[2] PIXEL  //"Formato Apache(.pem)"###"Formato PFX(.pfx ou .p12)"
	@ 020,010 SAY STR0049 SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe o nome do arquivo do certificado digital"
	@ 030,010 GET cCert SIZE 240,010 PIXEL OF oWizard:oMPanel[2]
	TButton():New( 030,250,STR0050,oWizard:oMPanel[2],{||cCert := cGetFile(IIF(oCombo:nAt == 1,STR0051,STR0052),STR0053,0,"",.T.,GETF_LOCALHARD,.F.),.T.},29,12,,oWizard:oMPanel[2]:oFont,,.T.,.F.,,.T., ,, .F.)  //"Drive:"###".PEM |*.PEM files"###"Arquivos(.PFX)|*.PFX|Arquivos(.P12)|*.P12"###"Selecione o certificado"
	@ 050,010 SAY STR0054 SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe o nome do arquivo da Private key"
	@ 060,010 GET cKey SIZE 240,010 PIXEL OF oWizard:oMPanel[2] WHEN oCombo:nAt == 1
	TButton():New( 060,250,STR0050,oWizard:oMPanel[2],{||cKey := cGetFile(STR0055,STR0053,0,"",.T.,GETF_LOCALHARD,.F.),.T.},29,12,,oWizard:oMPanel[2]:oFont,,.T.,.F.,,.T., ,, .F.)  //"Drive:"###"Arquivos .PEM |*.PEM"###"Selecione o certificado"
	@ 080,010 SAY STR0056 SIZE 270,010 PIXEL OF oWizard:oMPanel[2]  //"Informe senha do arquivo digital"
	@ 090,010 GET cPassWord SIZE 060,010 PIXEL OF oWizard:oMPanel[2] PASSWORD

	CREATE PANEL oWizard  ;
		HEADER STR0043 ;  //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| oWizard:SetPanel(2),.T.} ;
		NEXT {|| IsMailReady(1   ,aParam[1],aParam[2],aParam[3],aParam[4],aParam[5],aParam[6],aParam[7],aParam[8],aParam[9])} ;
		PANEL                                	
	@ 010,010 SAYMEMO STR0057; //"Clique em avançar para validar as configurações do SMTP."
	MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3]
	ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,oWizard:oMPanel[3],"SPEDNFESMTP",.T.,.T.)
	
	CREATE PANEL oWizard  ;
		HEADER "Assistente de configuração da Nota Fiscal Eletrônica" ;
		MESSAGE ""	;
		BACK {|| oWizard:SetPanel(2),.T.} ;
		NEXT {|| IsMailReady(2,aParam2[1],aParam2[2],aParam2[3],,,,aParam2[4])} ;
		PANEL
	@ 010,010 SAYMEMO STR0058; //"Clique em avançar para validar as configurações do POP."
	MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[4]
	ParamBox(aPerg2,"SPED - NFe",@aParam2,,,,,,oWizard:oMPanel[4],"SPEDNFEPOP",.T.,.T.)

	CREATE PANEL oWizard  ;
		HEADER STR0043;  //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE "";
		BACK {|| oWizard:SetPanel(2),.T.} ;
		FINISH {|| lOk := .T.} ;
		PANEL
	@ 010,010 GET aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[5]
	
	ACTIVATE WIZARD oWizard CENTERED
Else
	Help( "", 1, "SEMPERM" )
EndIf

/*/{Protheus.doc} CTIsReady
	Verifica se a conexao com a Totvs Sped Services pode ser estabelecida
@author Eduardo Riera
@since 02/08/2007
@version 1.0

@param cURL, character, URL do TSS
@param nTipo, integer, 1 - Conexao ; 2 - Certificado
@param lHelp, boolean, Exibe help
/*/
Function CTIsReady(cURL,nTipo,lHelp,lRestCall)
Return(IsReady(cURL,nTipo,lHelp,lRestCall))

Static Function IsReady(cURL,nTipo,lHelp,lRestCall)

Local nX       := 0
Local cHelp    := ""
Local oWS
Local lRetorno := .F.

DEFAULT lRestCall := .F.
DEFAULT nTipo := 1
DEFAULT lHelp := .F.
If !Empty(cURL) .And. !PutMV("MV_SPEDURL",cURL)
	RecLock("SX6",.T.)
	SX6->X6_FIL     := xFilial( "SX6" )
	SX6->X6_VAR     := "MV_SPEDURL"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "URL SPED NFe"
	MsUnLock()
	PutMV("MV_SPEDURL",cURL)
EndIf
DEFAULT cURL      := PadR(GetMv("MV_SPEDURL"),250)
If Empty(cURL)
	cUrl := PadR("http://localhost:8080/",250)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o servidor da Totvs esta no ar                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWs := WsSpedCfgNFe():New()
oWs:cUserToken := "TOTVS"
oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"
If oWs:CFGCONNECT()
	lRetorno := .T.
Else
	If lHelp
		If lRestCall
			Help(2, "SPED", IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)), "")
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
		Endif	
	EndIf
	lRetorno := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o certificado digital ja foi transferido                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo <> 1 .And. lRetorno
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := GetIdEnt()
	oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"		
	If oWs:CFGReady()
		lRetorno := .T.
	Else
		If nTipo == 3
			cHelp := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
			If lHelp .And. !"003" $ cHelp
				If lRestCall
					Help(2, "SPED", cHelp, "")
				Else	
					Aviso("SPED",cHelp,{"Ok"},3)
				Endif	
				lRetorno := .F.
			EndIf		
		Else
			lRetorno := .F.
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o certificado digital ja foi transferido                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 2 .And. lRetorno
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := GetIdEnt()
	oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"		
	If oWs:CFGStatusCertificate()
		If Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0
			For nX := 1 To Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)
				If oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:DVALIDTO-30 <= Date()
					If !lRestCall				
						Aviso("SPED","O certificado digital irá vencer em: "+Dtoc(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nX]:DVALIDTO),{"Ok"},3)
					Endif	 
			    EndIf
			Next nX		
		EndIf
	EndIf
EndIf          

If nTipo <> 1 .And. lRetorno
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := GetIdEnt()
	oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"		
	If oWs:CFGReady()
		lRetorno := .T.
	Else
		If nTipo == 3
			cHelp := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
			If lHelp .And. !"003" $ cHelp
				If lRestCall
					Help(2, "SPED", cHelp, "")
				Else
					Aviso("SPED",cHelp,{"Ok"},3)
				Endif	
				lRetorno := .F.
			EndIf		
		Else
			lRetorno := .F.
		EndIf
	EndIf
EndIf


Return(lRetorno)

/*/{Protheus.doc} IsCDReady // AKI
	Verifica se o certificado digital foi transferido com sucesso
@author Eduardo Riera
@since 18/06/2007
@version 1.0

@param nTipo, integer, 1 PEM; 2 PFX
@param cCert, character, Certificado digital
@param cKey, character, Private Key
@param cPassWord, character, Password
/*/
Function IsCDReady(nTipo,cCert,cKey,cPassWord)

Local oWS
Local cIdEnt   := ""
Local lRetorno := .T.
Local cURL     := PadR(GetMv("MV_SPEDURL"),250)
If Empty(cUrl)          
	cUrl := PadR("http://localhost:8080/",250)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((!Empty(cCert) .And. !Empty(cKey) .And. !Empty(cPassWord) .And. nTipo == 1) .Or. (!Empty(cCert) .And. !Empty(cPassWord) .And. nTipo == 2)) .Or. !IsReady(,2)
	cIdEnt := AllTrim(GetIdEnt())
	If !File(cCert)
		Aviso("SPED",STR0059,{"Ok"},3)  //"Arquivo não encontrado"
		lRetorno := .F.
	EndIf
	If nTipo == 1 .And. !File(cKey) .And. lRetorno
		Aviso("SPED",STR0059,{"Ok"},3)  //"Arquivo não encontrado"
		lRetorno := .F.
	EndIf
	If !Empty(cIdEnt) .And. lRetorno
		oWs:= WsSpedCfgNFe():New()
		oWs:cUSERTOKEN   := "TOTVS"
		oWs:cID_ENT      := cIdEnt
		oWs:cCertificate := FsLoadTXT(cCert)
		If nTipo == 1
			oWs:cPrivateKey  := FsLoadTXT(cKey)
		EndIf
		oWs:cPASSWORD    := AllTrim(cPassWord)
		oWS:_URL         := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If IIF(nTipo==1,oWs:CfgCertificate(),oWs:CfgCertificatePFX())
			SetTSSCert()
			Aviso("SPED",IIF(nTipo==1,oWS:cCfgCertificateResult,oWS:cCfgCertificatePFXResult),{"Ok"},3)
		Else
			lRetorno := .F.
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
		EndIf	
	EndIf
EndIf
Return(lRetorno)

/*/{Protheus.doc} IsMailReady
	Verifica se a conexao com a Totvs Sped Services pode ser estabelecida - Mail
@author Eduardo Riera
@since 18/06/2007
@version 1.0

@param nTipo, integer, 1 PEM; 2 PFX
@param cServer, character, Servidor
@param cLogin, character, Login
@param cSenha, character, Senha
@param cFrom, character, Conta de envio
@param lAuth, boolean, Se requer autenticacao
@param cAdmin, character, e-mail administrador
@param lSsl, boolean, Se usa SSL
@param lTls, boolean, Se usa TLS
@param lDANFE, boolean, Se imprime DANFE
/*/
Function IsMailReady(nTipo,cServer,cLogin,cSenha,cFrom,lAuth,cAdmin,lSsl,lTls,lDANFE)

Local oWS
Local cResult
Local cIdEnt   := ""
Local cMsg     := ""
Local cURL     := PadR(GetMV("MV_SPEDURL"),250) 
Local lRetorno := .T.
Local lOk      := .T.

DEFAULT lAuth      := .F.
DEFAULT cLogin := ""             
DEFAULT lTLS   := .F.
DEFAULT lDANFE := .F. 

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1
	If !lAuth .Or. (!Empty(AllTrim(cLogin)) .And. !Empty(AllTrim(cSenha)))
		cIdEnt := AllTrim(GetIdEnt())
		If !Empty(AllTrim(cServer))			
			If !Empty(cIdEnt)
				oWs:= SmWSNFeConfig():New()
				If oWs:CfgSMTPMail(@cResult, @cServer, @cLogin, @cSenha, @cFrom, @lAuth, @cAdmin, lSSL, lTLS)
					Aviso("SPED", cResult,{"Ok"},3)
					
					If !oWS:CfgParamSPED(IIF(lDANFE, "1", "0"))
						Aviso( "SPED", "Houve um erro ao tentar configurar o envio do DANFE por e-mail.", {STR0114}, 3 )
					endif
					
				Else
					lRetorno := .F.
					Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
				EndIf
			EndIf
		Else
			oWs:= WsSpedCfgNFe():New()
			oWs:cUSERTOKEN      := "TOTVS"
			oWs:cID_ENT         := cIdEnt
			oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			If oWs:GetSMTPMail()
				DEFAULT oWS:oWSGETSMTPMAILRESULT:cMailAdmin := ""
				cMsg := "O Servidor de SMTP do Totvs Sped não foi configurado"+CRLF+CRLF
				cMsg += "Servidor SMTP"+": "+oWS:oWSGETSMTPMAILRESULT:cMAILSERVER+CRLF
				cMsg += "Login do e-mail"+": "+oWS:oWSGETSMTPMAILRESULT:cLOGINACCOUNT+CRLF
				cMsg += "Senha"+": "+oWS:oWSGETSMTPMAILRESULT:cMAILPASSWORD+CRLF
				cMsg += "Conta de e-mail"+": "+oWS:oWSGETSMTPMAILRESULT:cMAILACCOUNT+CRLF
				cMsg += "Autenticação"+": "+IIF(oWS:oWSGETSMTPMAILRESULT:lAUTHENTICATIONREQUERED,".T.",".F.")+CRLF
				cMsg += "Conta de e-mail de notificação"+": "+oWS:oWSGETSMTPMAILRESULT:cMailAdmin+CRLF
				Aviso("SPED",cMsg,{"Ok"},3)
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
			EndIf
		EndIf
	EndIf
Else
	cIdEnt := AllTrim(GetIdEnt())
	If !Empty(AllTrim(cServer))		
		If !Empty(cIdEnt)
			oWs:= WsSpedCfgNFe():New()
			oWs:cUSERTOKEN      := "TOTVS"
			oWs:cID_ENT         := cIdEnt
			oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
			lOk                 := oWs:CfgTSSVersao() 
			oWs:oWsPOP                         := SPEDCFGNFE_POPSERVER():New()
			oWs:oWsPOP:cMailServer             := cServer
			oWs:oWsPOP:cLoginAccount           := cLogin
			oWs:oWsPOP:cMailPassword           := cSenha
			If lOk
				If oWs:cCfgTSSVersaoResult >= "1.14p"
					oWs:oWsPOP:lSSL := lSSL
				EndIf
			EndIf
			If oWs:CfgPOPMail()
				Aviso("SPED",oWS:cCfgPOPMailResult,{"Ok"},3)
			Else
				lRetorno := .F.
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
			EndIf
		EndIf
	Else
		oWs:= WsSpedCfgNFe():New()
		oWs:cUSERTOKEN      := "TOTVS"
		oWs:cID_ENT         := cIdEnt
		oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If oWs:GetPOPMail()
			cMsg := "O Servidor de POP do Totvs Sped não foi configurado"+CRLF+CRLF
			cMsg += +": "+oWS:oWSGETPOPMAILRESULT:cMAILSERVER+CRLF
			cMsg += "Login do e-mail"+": "+oWS:oWSGETPOPMAILRESULT:cLOGINACCOUNT+CRLF
			cMsg += "Senha"+": "+oWS:oWSGETPOPMAILRESULT:cMAILPASSWORD+CRLF
			Aviso("SPED",cMsg,{"Ok"},3)
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
		EndIf
	EndIf
EndIf
Return(lRetorno)

/*/{Protheus.doc} IsMailReady
	Obtem o codigo da entidade apos enviar o post para o Totvs Service
@author Eduardo Riera
@since 18/06/2007
@version 1.0

/*/
Function GetIdEnt(lAviso, lRemote)
Local cRet

If Empty(lRemote) .And. !lRemote
	cRet := SmSysGet("TSSENTITY_" + cFilAnt)
EndIf

If Empty(cRet)
	cRet := RemoteEnt(lAviso)
	SmSysSet("TSSENTITY_" + cFilAnt, cRet)
EndIf

Return cRet

//Busca ident remotamente
Static Function RemoteEnt(lAviso)
Local aArea  := GetArea()
Local oLic   := SmGetLicense()
Local cIdEnt := ""
Local cURL   := PadR(GetMV("MV_SPEDURL"),250) 
Local oWs
Local aCadFil := FWFilManut( cFilAnt )//Filiais First. Rafael 18/07/2008
Local cFilCnpj
Local cIE
Local cCEP
Default lAviso := .T.

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
	//cUrl := PadR("http://",250)
EndIf

cFilCnpj := aCadFil[3][1][4]
cFilCnpj := strtran(cFilCnpj, ".", "")
cFilCnpj := strtran(cFilCnpj, "-", "")
cFilCnpj := strtran(cFilCnpj, "/", "")

cIE	:= aCadFil[3][1][11]
cIE	:= strtran(cIE, ".", "")
cIE	:= strtran(cIE, "-", "")
cIE	:= strtran(cIE, "/", "")

cCEP := aCadFil[3][1][10]
cCEP := strtran(cCEP, ".", "")
cCEP := strtran(cCEP, "-", "")
cCEP := strtran(cCEP, "/", "")

cIM := aCadFil[3][1][15]	
cIM := strtran(cIM, ".", "")
cIM := strtran(cIM, "-", "")
cIM := strtran(cIM, "/", "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS := WsSPEDAdm():New()
oWS:cUSERTOKEN := "TOTVS"
	
oWS:oWSEMPRESA:cCNPJ       := cFilCnpj							//CNPJ 
oWS:oWSEMPRESA:cCPF        := ""
oWS:oWSEMPRESA:cIE         := cIE								//IE 
oWS:oWSEMPRESA:cIM         := cIM								//Insc. Municipal
oWS:oWSEMPRESA:cNOME       := aCadFil[3][1][4]					//Nome 
oWS:oWSEMPRESA:cFANTASIA   := aCadFil[3][1][14]				//Fantasia
oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(aCadFil[3][1][3])[1]	//Endereco
oWS:oWSEMPRESA:cNUM        := FisGetEnd(aCadFil[3][1][3])[3]	//Numero 
oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(aCadFil[3][1][3])[4]	//Complemento
oWS:oWSEMPRESA:cUF         := aCadFil[3][1][8]					//Estado
oWS:oWSEMPRESA:cCEP        := cCep								//CEP
oWS:oWSEMPRESA:cCOD_MUN    := aCadFil[3][1][16]				//Criar no CADFIL o campo de Codigo Municipal
oWS:oWSEMPRESA:cCOD_PAIS   := "1058"
oWS:oWSEMPRESA:cBAIRRO     := aCadFil[3][1][9]					//Bairro
oWS:oWSEMPRESA:cMUN        := aCadFil[3][1][8]					//Cidade
oWS:oWSEMPRESA:cCEP_CP     := Nil
oWS:oWSEMPRESA:cCP         := Nil
oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(aCadFil[3][1][5])[2],3)	//DDD
oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15)) //Telefone
oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15)) //Fax
oWS:oWSEMPRESA:cEMAIL      := AllTrim(aCadFil[3][1][14])//Email 
oWS:oWSEMPRESA:cNIRE       := aCadFil[3][1][17]				//NIRE
oWS:oWSEMPRESA:dDTRE       := aCadFil[3][1][18]				//DTRE
oWS:oWSEMPRESA:cNIT        := aCadFil[3][1][4]	//CNPJ 
oWS:oWSEMPRESA:cINDSITESP  := ""
oWS:oWSEMPRESA:cID_MATRIZ  := ""
oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"
If oWs:ADMEMPRESAS()
	cIdEnt  := oWs:cADMEMPRESASRESULT

	//A validação abaixo só ocorre para produtos Fly01
	//A primeira vez que o número de entidade é obtido,
	//força-se os parâmetros do TSS para um valor padrão.
	If oLic:nProdId == 18 .And. !(SmSysGet("NFEPARS" + cIdEnt) == "1")
		SmSysSet("NFEPARS" + cIdEnt, "1")
		FWFreeObj(oWS)
		oWS := SmWSNFeConfig():New()
		oWS:CFGModalidade(, 1) //Modalidade normal
		oWS:CfgVersao(, "3.10")
		oWS:CFGVersaoctE(, "1.02")
		oWS:CFGVersaoDpec(, "1.01")
		oWS:CFGTempoEspera(, 3) //tempo de epsera: 3
	EndIf
ElseIf lAviso
	Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
EndIf
FWFreeObj(oWS)

RestArea(aArea)
Return(cIdEnt)

/*/{Protheus.doc} SpedNFe1Mnt
	Rotina de monitoramento da NFe - por faixa
@author Eduardo Riera
@since 21/06/2007
@version 1.0

/*/
Function SpedNFe1Mnt(cTipoNf, aParam)
Local cIdEnt   := ""
Local lAuto    := !Empty(aParam)
Local aPerg    := {}
Local aListBox := {}
Local oTramite   := SmWSNFeTramite():New()
Local aMsg       := {}
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local lRet 		:= .F.
Local lOpened   := .F.
Local loutflow  := .T.
Local lInflow   := .T.
Default cTipoNf := ""
Default aParam   := {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC)),Space(Len(SF2->F2_DOC))}

If !lAuto
	If lRestCall
		// Monta aParam baseado no Json de entrada
		aParam := { Padr(oDados[#"serie"], 3), oDados[#"iniInvoice"], oDados[#"endInvoice"] }
		cTipoNf := oDados[#"serie"]
		loutflow := ValType(oDados[#"outflow"]) == "U" .Or. oDados[#"outflow"]
		lInflow := !Empty(oDados[#"inflow"])
	ElseIf Empty(aParam[2]) .Or. lRemote
		aadd(aPerg,{1,STR0011,aParam[01],"",".T.","",".T.",30,.F.})  //"Serie da Nota Fiscal"
		aadd(aPerg,{1,STR0060,aParam[02],"",".T.","",".T.",30,.T.})  //"Nota fiscal inicial"
		aadd(aPerg,{1,STR0061,aParam[03],"",".T.","",".T.",30,.T.})  //"Nota fiscal final"
		
		aParam[01] := ParamLoad("SPEDNFEREM",aPerg,1,aParam[01])
		aParam[02] := ParamLoad("SPEDNFEREM",aPerg,2,aParam[02])
		aParam[03] := ParamLoad("SPEDNFEREM",aPerg,3,aParam[03])
	Endif
EndIf

If IsReady(,,lRestCall,lRestCall) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Instancia a classe                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cIdEnt)
		If lAuto .Or. lRestCall .Or. ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,,"SPEDNFEREM",.T.,.T.)
			aListBox := WsNFeMnt(cIdEnt,1,aParam,,lRestCall)
			If !Empty(aListBox)
				If lRestCall
					lRet := lOpened := .T.
					SmRestResponse('{"invoices":[')
					If lOutFlow
						oTramite:SetMonitor(aListBox,"SF2",6,.F.,,@aMsg,.T.,, lAuto)
					EndIf
					If lInFlow
						oTramite:SetMonitor(aListBox,"SF1",1,.F.,,@aMsg,.T.,, lAuto)
					EndIf
				ElseIf !Empty(cTipoNf)				
					If cTipoNf == '1'
						oTramite:SetMonitor(aListBox,"SF2",6,.F.,,@aMsg,.T.,, lAuto)
					Else
						oTramite:SetMonitor(aListBox,"SF1",1,.F.,,@aMsg,.T.,, lAuto)
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf !lRestCall .And. !lRemote
		Aviso("SPED",STR0031,{"Ok"},3)	 //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
ElseIf !lRestCall .And. !lRemote
	Aviso("SPED",STR0031,{"Ok"},3)  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

If !lRestCall
	If lRemote .And. Type("cTabTrb") == "C"
		(cTabTrb)->(dbClearFilter())
		(cTabTrb)->(dbGoBottom())
		FiltraBrw()
	EndIf
Else
	If lRet
		SmRestResponse(']}')
	Endif
Endif

Return lRet

/*/{Protheus} SpedNFe1Mnt
	Rotina de monitoramento da NFe - por faixa
@author Eduardo Riera
@since 21/06/2007
@version 1.0

@param cIdEnt, character, Id da entidade
@param nModelo, integer, Código do modelo
@param aParam, array, parametros de pesquisa
@param nTipo, integer, tipo 1 - saída; 0 - entrada

/*/
Static Function WsNFeMnt(cIdEnt,nModelo,aParam,nTipo,lRestCall)

Local aListBox := {}
Local aMsg     := {}
Local aXML		:= {}
Local aNotas	:= {}

Local nX       := 0
Local nY       := 0
Local nSX3SF2	:= TamSx3("F2_DOC")[1]
Local nLastXml	:= 0
Local cURL      := PadR(GetMV("MV_SPEDURL"),250)
Local lOk       := .T.
Local oOk       := LoadBitMap(GetResources(), "ENABLE")
Local oNo       := LoadBitMap(GetResources(), "DISABLE")
Local oWS
Local oRetorno
//Local cTextInut	:= GetNewPar("MV_TXTINUT","")
Local cModalidade:= ""
Local cCodRetNFE :=""
Local nRecibSefs :=0
Local cMsg
Local lDeneg
Local lCancFora  := .F.
Private oXml

Default nTipo := 0
DEfault lRestCall := .F.

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN    := "TOTVS"
oWS:cID_ENT       := cIdEnt
oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
If nModelo == 1
	oWS:cIdInicial    := aParam[01]+aParam[02]
	oWS:cIdFinal      := aParam[01]+aParam[03]
	lOk := oWS:MONITORFAIXA()
	oRetorno := oWS:oWsMonitorFaixaResult // oWS:oWsMonitorFaixaResult:owsmonitornfe:owsmonitornfe[4]:owserro:owslotenfe:owslotenfe[1]:cmsgretnfe
Else
	oWS:nIntervalo := Max(aParam[01],60)
	lOk := oWS:MONITORTEMPO()
	oRetorno := oWS:oWsMonitorTempoResult
EndIf
If lOk
	For nX := 1 To Len(oRetorno:oWSMONITORNFE)
		lCancFora  := .F.		
		aMsg := {}
		oXml := oRetorno:oWSMONITORNFE[nX]
		If Type("oXml:OWSERRO:OWSLOTENFE")<>"U"
			nLastRet := Len(oXml:OWSERRO:OWSLOTENFE)
			For nY := 1 To Len(	oXml:OWSERRO:OWSLOTENFE)
				If oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
					aadd(aMsg,{oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
						oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
						oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
						oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
						oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
				EndIf
		
				DbSelectArea("SF3")
				DbSetOrder(5)
				If SF3->(MsSeek(xFilial("SF3")+oXml:Cid,.T.))
					While !SF3->(Eof()) .And. AllTrim(SF3->(F3_SERIE+F3_NFISCAL))==oXml:Cid
						If (SubStr(SF3->F3_CFO,1,1)>="5" .Or. SF3->F3_FORMUL=="S")
							aNotas 	:= {}
							aXml2	:= {}
							aadd(aNotas,{})
							aadd(Atail(aNotas),.F.)
							aadd(Atail(aNotas),IIF(SF3->F3_CFO<"5","E","S"))
							aadd(Atail(aNotas),SF3->F3_ENTRADA)
							aadd(Atail(aNotas),SF3->F3_SERIE)
							aadd(Atail(aNotas),SF3->F3_NFISCAL)
							aadd(Atail(aNotas),SF3->F3_CLIEFOR)
							aadd(Atail(aNotas),"")//LOFA
							aXml2 := GetXMLNFE(cIdEnt,aNotas,@cModalidade,"")
						
							If ( Len(aXml2) > 0 )
								aAdd(aXml,aXml2[1])
							EndIf
						
							nLastXml := Len(aXml)
						Else
							nLastXml:= Len(aXml)
						EndIf
						SF3->(dbSkip())
					EndDo
				EndIf
			Next nY
		EndIf
		cCodRetNFE := oXml:OWSERRO:OWSLOTENFE[1]:CCODRETNFE   // Informa o botão escolhido.
		nRecibSefs := oXml:OWSERRO:OWSLOTENFE[1]:NRECIBOSEFAZ // Recibo de nota enviada anteriormente.
		// NOTA DE SAIDA - Adequação NT 006/2011 Gravação da data e hora de autorização de uso da NFE   
					
		dbSelectArea("SF2")
		dbSetOrder(1)
		If SF2->(MsSeek(xFilial("SF2")+PadR(SUBSTR(oXml:Cid,4,Len(oXml:Cid)),nSX3SF2)+SUBSTR(oXml:Cid,1,3),.T.))
			If nLastXml > 0 .And. !Empty(aXml) .And. (Empty(SF2->F2_HAUTNFE) .Or. Empty(SF2->F2_DAUTNFE) .Or. Empty(SF2->F2_CHVNFE))
				RecLock("SF2")
				SF2->F2_HAUTNFE := IIF(!Empty(aXML[nLastXML][6]),SUBSTR(aXML[nLastXML][6],1,5),"")      //Grava a hora de autorização da nota
				SF2->F2_DAUTNFE	:= IIF(!Empty(aXML[nLastXML][7]),aXML[nLastXML][7],SToD("  /  /    "))  //Grava a data de autorização da nota
				MsUnlock()
			EndIf
			
			
			If !Empty(oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE)
				If !oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "100,101,102,124,155"+ RetCodDene() 	//Se o retorno for uma rejeição, grava o F2_FIMP como N e a legenda fica como Não Autorizada(preto) (124 = Autorização DPEC)
					RecLock("SF2")
					SF2->F2_FIMP := "N"
					MsUnlock()
				ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ RetCodDene() 					// Atualizar a Leganda para Nf-e denegada
					RecLock("SF2")
					SF2->F2_FIMP := "D"
					MsUnlock()
				ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "155"
					lCancFora := .T.
					RecLock("SF2")
					SF2->F2_FIMP := "C"
					MsUnlock()
				EndIf
			EndIf
			
			lDeneg := oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ RetCodDene()
			If !Empty(aXML) .And. !Empty(aXml[nLastXml][2]) .And. ( !Empty(aXml[nLastXml][1]) .OR. lDeneg )// Inserida verificação do protocolo , antes de gravar a Chave. Para nota denegada deve gravar a chave
				RecLock("SF2")
				SF2->F2_CHVNFE  := SubStr(NfeIdSPED(aXML[nLastXml][2],"Id"),4)
				MsUnlock()
				If !lDeneg
					SndRestNfe(SUBSTR(oXml:Cid, 1, 3), SUBSTR(oXml:Cid, 4, 9), "SF2")
				EndIf
			EndIf
		EndIf
            
		// NOTA DE ENTRADA - Adequação NT 006/2011 Gravação da data e hora de autorização de uso da NFE                
		
		dbSelectArea("SF1")
		dbSetOrder(1)
		If SF1->(MsSeek(xFilial("SF1")+PadR(SUBSTR(oXml:Cid,4,Len(oXml:Cid)),nSX3SF2)+SUBSTR(oXml:Cid,1,3),.T.)) //.And. nLastXml > 0 .And. !Empty(aXml)

			aNotas 	:= {}
			aXml2	:= {}
			aadd(aNotas,{})
			aadd(Atail(aNotas),.F.)
			aadd(Atail(aNotas),"E")
			aadd(Atail(aNotas),SF1->F1_EMISSAO)
			aadd(Atail(aNotas),SF1->F1_SERIE)
			aadd(Atail(aNotas),SF1->F1_DOC)
			aadd(Atail(aNotas),SF1->F1_PESSOA)
			aadd(Atail(aNotas),"")//LOJA
			aXml2 := GetXMLNFE(cIdEnt,aNotas,@cModalidade,"")

			If ( Len(aXml2) > 0 )
				aAdd(aXml,aXml2[1])
			EndIf

			nLastXml := Len(aXml)
				
			If (SF1->(FieldPos("F1_HAUTNFE")) <> 0 .And. SF1->(FieldPos("F1_DAUTNFE")) <> 0) .And. (Empty(SF1->F1_HAUTNFE) .Or. Empty(SF1->F1_DAUTNFE) .Or. (SF1->(FieldPos("F1_CHVNFE")) > 0 .And. Empty(SF1->F1_CHVNFE))) .and. len(axml) > 0
				RecLock("SF1")
				SF1->F1_HAUTNFE := IIF(!Empty(aXML[nLastXML][6]),SUBSTR(aXML[nLastXML][6],1,5),"")      //Grava a hora de autorização da nota
				SF1->F1_DAUTNFE	:= IIF(!Empty(aXML[nLastXML][7]),aXML[nLastXML][7],SToD("  /  /    "))  //Grava a data de autorização da nota
				
				If !Empty(aXML) .And.!Empty(aXml[nLastXml][2]).And. !Empty(aXml[nLastXml][1]) // Inserida verificação do protocolo, antes de gravar a Chave.
					If (SF1->F1_FORMUL == "1") // So grava a a chave da nota se for formulerio prorpio igual a SIM
						SF1->F1_CHVNFE  := SubStr(NfeIdSPED(aXML[nLastXml][2],"Id"),4)
					EndIF
				EndIf
				
				If !Empty(oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE)
					If !oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "100,101,102,124,155"+ RetCodDene() 	//Se o retorno for uma rejeição, grava o F2_FIMP como N e a legenda fica como Não Autorizada(preto) (124 = Autorização DPEC)
						SF1->F1_FIMP := "N"
					ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ RetCodDene() 					// Atualizar a Leganda para Nf-e denegada
						SF1->F1_FIMP := "D"
					ElseIf oXml:OWSERRO:OWSLOTENFE[nLastRet]:CCODRETNFE $ "155"
						lCancFora := .T.
						SF1->F1_FIMP := "C"
					EndIf
				EndIf
				
				MsUnlock()
			EndIf
		EndIf
		cMsg := PadR(Iif(cCodRetNFE=="102" .And. nRecibSefs==0, oXml:OWSERRO:OWSLOTENFE[1]:CMSGRETNFE, oXml:cRECOMENDACAO),250) //Caso a opção seja Inutilização e a nota não foi transmitida anteriormente informe a mensagem: "Inutilizacao de numero homologado"
		aadd(aListBox,{ IIf(Empty(oXml:cPROTOCOLO) .Or. Left(cMsg, 3) $ "025|026",oNo,oOk),;
			oXml:cID,;
			IIf(oXml:nAMBIENTE==1,"Produção","Homologação"),;
			IIf(oXml:nMODALIDADE==1,"Normal","Contingência"),;
			oXml:cPROTOCOLO,;
			cMsg, ;
			oXml:cTEMPODEESPERA,;
			oXml:nTEMPOMEDIOSEF,;
			aMsg})
    	
	Next nX
	If Empty(aListBox).And. nTipo == 0
		If lRestCall
			Help(2,"SPED","Não há dados","")
		Else
			Aviso("SPED","Não há dados",{"Ok"})
		Endif	
	EndIf
Else
	If lRestCall
		Help(2,"SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"")
	Else
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
	Endif	
EndIf

Return(aListBox)

/*/{Protheus.doc} Bt2NFeMnt
	()
@author Eduardo Riera
@since 21/06/2007
@version 1.0

@param aMsg, array, ()

/*/
Function Bt2NFeMnt(aMsg)

Local aSize    := MsAdvSize()
Local aObjects := {}
Local aInfo    := {}
Local aPosObj  := {}
Local oDlg
Local oListBox
Local oBtn1

If !Empty(aMsg)
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 015, .t., .f. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	
	DEFINE MSDIALOG oDlg TITLE "SPED - NFe" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
	@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox Fields HEADER "Lote","Dt.Lote","Hr.Lote","Recibo SEF","Cod.Env.Lote","Msg.Env.Lote","Cod.Ret.Lote","Msg.Ret.Lote","Cod.Ret.NFe","Msg.Ret.NFe"; 
	SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
	oListBox:SetArray( aMsg )
	oListBox:bLine := { || { aMsg[ oListBox:nAT,1 ],aMsg[ oListBox:nAT,2 ],aMsg[ oListBox:nAT,3 ],aMsg[ oListBox:nAT,4 ],aMsg[ oListBox:nAT,5 ],aMsg[ oListBox:nAT,6 ],aMsg[ oListBox:nAT,7 ],aMsg[ oListBox:nAT,8 ],aMsg[ oListBox:nAT,9 ],aMsg[ oListBox:nAT,10 ]} }
	@ aPosObj[2,1],aPosObj[2,4]-030 BUTTON oBtn1 PROMPT "Ok"         ACTION oDlg:End() OF oDlg PIXEL SIZE 028,011
	ACTIVATE MSDIALOG oDlg
EndIf
Return(.T.)

/*/{Protheus.doc} Bt3NFeMnt
	()
@author Eduardo Riera
@since 21/06/2007
@version 1.0

@param aMsg, array, ()
@param cIdEnt, character, ()
@param cIdNFe, character, ()
@param nTipo, integer, ()

/*/
Static Function Bt3NFeMnt(cIdEnt,cIdNFe,nTipo)

Local cURL     := PadR(GetMV("MV_SPEDURL"),250)
Local oWS
Local cMsg     := ""
DEFAULT nTipo  := 1
   
If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:oWSNFEID          := NFESBRA_NFES2():New()
oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
oWS:nDIASPARAEXCLUSAO := 0
//oWS:NdANFE:= 1
oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"			
If oWS:RETORNANOTAS()
	If Len(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
		If nTipo == 1
			Do Case
				Case oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
					Aviso("SPED",oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML,{"Ok"},3)
					FMostraTxt("SPED",oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML)
				OtherWise
					Aviso("SPED",oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML,{"Ok"},3)	  
					FMostraTxt("SPED",oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
			EndCase
		Else
			cMsg := AllTrim(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
			If "<NFE" $ Upper(cMSG) .And. !Empty(cMsg)
				Aviso("SPED",@cMsg,{"Ok"},3,/*cCaption2*/,/*nRotAutDefault*/,/*cBitmap*/,.T.)		
				oWS:= WSNFeSBRA():New()
				oWS:cUSERTOKEN     := "TOTVS"
				oWS:cID_ENT        := cIdEnt
				oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
				aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
				oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
				oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cMsg)
				oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
				If oWS:Schema()
					If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
						Aviso("SPED"," ",{"Ok"})
					Else
						Aviso("SPED",IIF(Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)," ",oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),{"Ok"},3)
					EndIf
				Else
					Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
				EndIf
			EndIf
		EndIf
	EndIf
Else
	Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
EndIf
Return(.T.)

/*/{Protheus.doc} SpedNFe2Mnt
	Rotina de monitoramento da NFe - por tempo
@author Eduardo Riera
@since 21/06/2007
@version 1.0

/*/
Function SpedNFe2Mnt()

Local cIdEnt   := ""
Local aPerg    := {}
Local aParam   := {000060}
Local aSize    := {}
Local aObjects := {}
Local aListBox := {}
Local aInfo    := {}
Local aPosObj  := {}
Local oWS
Local oDlg
Local oListBox
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4

aadd(aPerg,{1,STR0067,aParam[01],"",".T.","",".T.",30,.T.}) //"Intervalo em minutos"

aParam[01] := ParamLoad("SPEDNFEMNT",aPerg,1,aParam[01])

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instancia a classe                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cIdEnt)
		
			If ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,,"SPEDNFEMNT",.T.,.T.)
				aListBox := WsNFeMnt(cIdEnt,2,aParam)
				If !Empty(aListBox)
					aSize := MsAdvSize()
					aObjects := {}
					AAdd( aObjects, { 100, 100, .T., .T. } )
					AAdd( aObjects, { 100, 015, .T., .F. } )
				
					aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
					aPosObj := MsObjSize( aInfo, aObjects )
											
					DEFINE MSDIALOG oDlg TITLE "SPED - NFe" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
					
					@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox Fields HEADER "","NF",STR0027,STR0028,STR0062,STR0063,STR0064,STR0065;  //"Ambiente"###"Modalidade"###"Protocolo"###"Recomendação"###"Tempo decorrido"###"Tempo SEF"
						SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
					oListBox:SetArray( aListBox )
					oListBox:bLine := { || { aListBox[ oListBox:nAT,1 ],aListBox[ oListBox:nAT,2 ],aListBox[ oListBox:nAT,3 ],aListBox[ oListBox:nAT,4 ],aListBox[ oListBox:nAT,5 ],aListBox[ oListBox:nAT,6 ],aListBox[ oListBox:nAT,7 ]} }
					@ aPosObj[2,1],aPosObj[2,4]-030 BUTTON oBtn1 PROMPT "Ok"         ACTION oDlg:End() OF oDlg PIXEL SIZE 028,011
					@ aPosObj[2,1],aPosObj[2,4]-060 BUTTON oBtn2 PROMPT STR0066 ACTION (Bt2NFeMnt(aListBox[oListBox:nAT][09])) OF oDlg PIXEL SIZE 028,011  //"Mensagens"
					@ aPosObj[2,1],aPosObj[2,4]-090 BUTTON oBtn3 PROMPT "Rec.XML" ACTION (Bt3NFeMnt(cIdEnt,aListBox[ oListBox:nAT,2 ])) OF oDlg PIXEL SIZE 028,011
					@ aPosObj[2,1],aPosObj[2,4]-120 BUTTON oBtn4 PROMPT "Refresh" ACTION (aListBox := WsNFeMnt(cIdEnt,2,aParam),oListBox:nAt := 1,IIF(Empty(aListBox),oDlg:End(),oListBox:Refresh())) OF oDlg PIXEL SIZE 028,011
					ACTIVATE MSDIALOG oDlg
				EndIf
			EndIf
		EndIf
	Else
		Aviso("SPED",STR0031,{"Ok"},3)	  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
Else
	Aviso("SPED",STR0031,{"Ok"},3)  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

Return

/*/{Protheus.doc} SpedNFe3Mnt
	Rotina de monitoramento da NFe - Estatisticas
@author Eduardo Riera
@since 21/06/2007
@version 1.0

/*/
Function SpedNFe3Mnt()

Local cIdEnt   := ""
Local aPerg    := {}
Local aParam   := {dDataBase,dDataBase}
Local aSize    := {}
Local aObjects := {}
Local aListBox := {}
Local aInfo    := {}
Local aPosObj  := {}
Local cURL     := PadR(GetMv("MV_SPEDURL"),250)
Local nX       := 0
Local nY       := 0
Local oWS
Local oDlg
Local oListBox
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4                                     

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf

aadd(aPerg,{1,"Data inicial",aParam[01],"",".T.","",".T.",30,.T.}) 
aadd(aPerg,{1,"Data final",aParam[02],"",".T.","",".T.",30,.T.}) 

aParam[01] := ParamLoad("SPEDNFE3MNT",aPerg,1,aParam[01])
aParam[02] := ParamLoad("SPEDNFE3MNT",aPerg,2,aParam[02])

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instancia a classe                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cIdEnt)
		
			If ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,,"SPEDNFE3MNT",.T.,.T.)
				oWs:= WsNFeSBra():New()
				oWs:cUserToken   := "TOTVS"
				oWs:cID_ENT      := cIdEnt
				oWs:_URL         := AllTrim(cURL)+"/NFeSBRA.apw"
				oWs:dDataInicial := aParam[01]
				oWs:dDataFinal   := aParam[02]
				If oWs:ESTATISTICAS()				
					For nX := 1 To Len(oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE)
						aadd(aListBox,{	IIF(oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE[nX]:nAmbiente==1,"Produção","Homologação"),;
										oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE[nX]:cServico,;
										Space(005),;
										Space(100),;
										0})
						For nY := 1 To Len(oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE[nX]:OWSDETALHE:OWSDETALHEESTATISTICANFESEF)
							aadd(aListBox,{	"",;
										"",;
										oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE[nX]:OWSDETALHE:OWSDETALHEESTATISTICANFESEF[nY]:CCODMSGSEF,;
										oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE[nX]:OWSDETALHE:OWSDETALHEESTATISTICANFESEF[nY]:CMENSAGEM,;
										oWs:oWSESTATISTICASRESULT:OWSESTATISTICANFE[nX]:OWSDETALHE:OWSDETALHEESTATISTICANFESEF[nY]:NQUANTIDADE})
						Next nY
				    Next nX
				    If Empty(aListBox)
				    	Aviso("SPED","Não há dados",{"Ok"})
				    EndIf
				Else
					Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
				EndIf      				
				If !Empty(aListBox)
					aSize := MsAdvSize()
					aObjects := {}
					AAdd( aObjects, { 100, 100, .T., .T. } )
					AAdd( aObjects, { 100, 015, .T., .F. } )
				
					aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
					aPosObj := MsObjSize( aInfo, aObjects )
											
					DEFINE MSDIALOG oDlg TITLE "SPED - NFe" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
					
					@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox Fields HEADER "Ambiente","Serviço","Código","Mensagem","Transações"; 
						SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
					oListBox:SetArray( aListBox )
					oListBox:bLine := { || { aListBox[ oListBox:nAT,1 ],aListBox[ oListBox:nAT,2 ],aListBox[ oListBox:nAT,3 ],aListBox[ oListBox:nAT,4 ],aListBox[ oListBox:nAT,5 ]} }
					@ aPosObj[2,1],aPosObj[2,4]-030 BUTTON oBtn1 PROMPT "Ok"         ACTION oDlg:End() OF oDlg PIXEL SIZE 028,011
					ACTIVATE MSDIALOG oDlg
				EndIf
			EndIf
		EndIf
	Else
		Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3)	 
	EndIf
Else
	Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3) 
EndIf

Return

/*/{Protheus.doc} SpedNFe4Mnt
	Rotina de monitoramento da NFe - Consulta NFe
@author Eduardo Riera
@since 18/06/2007
@version 1.0

@param cAlias, character, Alias do mBrowse
/*/
Function SpedNFe4Mnt(cAlias)

Local cIdEnt   := ""
Local cURL     := PadR(GetMV("MV_SPEDURL"),250)
Local cMensagem:= ""
Local oWS

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instancia a classe                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cIdEnt)
		
			oWs:= WsNFeSBra():New()
			oWs:cUserToken   := "TOTVS"
			oWs:cID_ENT      := cIdEnt
			oWs:_URL         := AllTrim(cURL)+"/NFeSBRA.apw"
			oWs:cNFECONSULTAPROTOCOLOID := IIF(cAlias=="SF1",SF1->F1_SERIE+SF1->F1_DOC,SF2->F2_SERIE+SF2->F2_DOC)
			If oWs:ConsultaProtocoloNfe()
				cMensagem := ""
				If !Empty(oWs:oWSCONSULTAPROTOCOLONFERESULT:cVERSAO)
					cMensagem += STR0068+": "+oWs:oWSCONSULTAPROTOCOLONFERESULT:cVERSAO+CRLF //"Versão da mensagem"
				EndIf
				cMensagem += STR0027+": "+IIf(oWs:oWSCONSULTAPROTOCOLONFERESULT:nAMBIENTE==1,STR0069,STR0070)+CRLF  //"Ambiente"###"Produção"###"Homologação"
				cMensagem += "Cod.Ret.NFe"+": "+oWs:oWSCONSULTAPROTOCOLONFERESULT:cCODRETNFE+CRLF
				cMensagem += "Msg.Ret.NFe"+": "+oWs:oWSCONSULTAPROTOCOLONFERESULT:cMSGRETNFE+CRLF
				If !Empty(oWs:oWSCONSULTAPROTOCOLONFERESULT:cPROTOCOLO)
					cMensagem += STR0062+": "+oWs:oWSCONSULTAPROTOCOLONFERESULT:cPROTOCOLO+CRLF	 //"Protocolo"
				EndIf
				Aviso(STR0074,cMensagem,{"Ok"},3)
				If !Empty(oWs:oWSCONSULTAPROTOCOLONFERESULT:cPROTOCOLO)
					Do Case
						Case cAlias == "SF1" .And. SF1->(FieldPos("F1_FIMP"))<>0
			   			   RecLock("SF1")
	    				   SF1->F1_FIMP := "S"
	    				   MsUnlock()
	                	Case cAlias == "SF2"
		    			   RecLock("SF2")
		    			   SF2->F2_FIMP := "S"
		    			   MsUnlock()
					EndCase
				EndIf
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
			EndIf
		EndIf
	Else
		Aviso("SPED",STR0031,{"Ok"},3)	  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
Else
	Aviso("SPED",STR0031,{"Ok"},3)  //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

Return

/*/{Protheus.doc} FsLoadTxt
	Funcao de leitura de arquivo texto para anexar ao layout
@author Eduardo Riera
@since 18/06/2006
@version 1.0

@param cFileImp, character, Nome do arquivo texto com path

@return character, Arquivo texto

/*/
Static Function FsLoadTXT(cFileImp)

Local cTexto     := ""
Local cNewFile   := ""
Local cExt       := "" 
Local cStartPath := GetSrvProfString("StartPath","")
Local nHandle    := 0
Local nTamanho   := 0
cStartPath := StrTran(cStartPath,"/","\")
cStartPath +=If(Right(cStartPath,1)=="\","","\")

CpyT2S(cFileImp, cStartPath, !SmIsHTML())
SplitPath(cFileImp,/*cDrive*/,/*cPath*/, @cNewFile,cExt)
cNewFile := cNewFile+cExt

nHandle := FOpen(cNewFile)
nTamanho := Fseek(nHandle,0,FS_END)
FSeek(nHandle,0,FS_SET)
FRead(nHandle,@cTexto,nTamanho)
FClose(nHandle)
FErase(cNewFile)

Return(cTexto)

/*/{Protheus.doc} SpedVisualDoc
	Botao para visualizar documentos de saida
@author Eduardo Riera
@since 20/02/2008
@version 1.0

@param cAlias, character, Alias do mBrowse

@return character, String invertida

/*/
Function SpedVisualDoc(cAlias)

SM4M030(2)

Return

/*/{Protheus.doc} SpedVisualDoc
	Botao para alterar o filtro do browse
@author Marcelo Alexandre
@since 20/02/2008
@version 1.0

/*/
Function SpedFiltro()

INCLUI    := .F.
lBtnFiltro:= .T.
CloseBrowse()

Return Nil

/*/{Protheus.doc} SpedVisualDoc
	otina de exportacao das notas fiscaiss eletronicas
@author Eduardo Riera
@since 20/03/2008
@version 1.0

/*/
Function SpedExport(nTipo)

Local cIdEnt   := ""
Local aPerg    := {}
Local aParam   := {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC)),Space(Len(SF2->F2_DOC)),Space(60)}
Local lObrigat := .F.
DEFAULT nTipo  := 1
lObrigat:=If(nTipo == 2,lObrigat:=.F.,.T.)

aadd(aPerg,{1,"Serie da Nota Fiscal",aParam[01],"",".T.","",".T.",30,.T.}) 
aadd(aPerg,{1,"Nota fiscal inicial",aParam[02],"",".T.","",".T.",30,lObrigat}) 
aadd(aPerg,{1,"Nota fiscal final",aParam[03],"",".T.","",".T.",30,lObrigat}) 
aadd(aPerg,{6,"Diretório de destino",aParam[04],"",".T.","!SmIsHtml()",80,!SmIsHtml(),"*.*|*.*","Selecione o diretorio",0,"C:\",.T.,GETF_RETDIRECTORY,.F.})

aParam[01] := ParamLoad("SPEDNFEEXP",aPerg,1,aParam[01])
aParam[02] := ParamLoad("SPEDNFEEXP",aPerg,2,aParam[02])
aParam[03] := ParamLoad("SPEDNFEEXP",aPerg,3,aParam[03])
aParam[04] := ParamLoad("SPEDNFEEXP",aPerg,4,aParam[04])

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instancia a classe                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cIdEnt)
		
			If ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,,"SPEDNFEEXP",.T.,.T.)
				If SmIsHtml() //Para forçar html a salvar local
					aParam[04] := "C:\"
				EndIf

				If nTipo == 1//NFe
					Processa({|lEnd| SpedPExp(cIdEnt,aParam[01],aParam[02],aParam[03],aParam[04],lEnd)})
					//Processa({|lEnd| SpedPExp(cIdEnt,aParam[01],aParam[02],aParam[03],aParam[04],lEnd,aParam[05],IIF(Empty(aParam[06]),dDataBase,aParam[06]),aParam[07],aParam[08],nTipo)},"Processando","Aguarde, exportando arquivos",.F.)
				ElseIf nTipo == 2//CCe
					Processa({|lEnd| SpedPExp(cIdEnt,aParam[01],aParam[02],aParam[03],aParam[04],lEnd,,,,,nTipo)})
					//Processa({|lEnd| SpedPExp(cIdEnt,aParam[01],aParam[02],aParam[03],aParam[04],lEnd,aParam[05],IIF(Empty(aParam[06]),dDataBase,aParam[06]),,,nTipo)},"Processando","Aguarde, exportando arquivos",.F.)                
				EndIf

			EndIf
		EndIf
	Else
		Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3)	
	EndIf
Else
	Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3)
EndIf

Return

Static Function SpedPExp(cIdEnt,cSerie,cNotaIni,cNotaFim,cDirDest,lEnd, dDataDe,dDataAte,cCnpjDIni,cCnpjDFim,nTipo)

Local cAlias	:= GetNextAlias()
Local aDeleta  := {}
Local nHandle  := 0
Local cURL     := PadR(GetMv("MV_SPEDURL"),250)
Local cNomeNfe := GetMV("MV_NOMENFE")
Local cChvNFe  := ""
Local cDestino := ""
Local cDrive   := ""
Local cModelo  := ""
Local cPrefixo := ""
Local cCNPJDEST := Space(14)                
Local cNFes     := ""
Local cIdflush  := cSerie+cNotaIni
Local cXmlInut  := ""
Local cAnoInut  := ""
Local cAnoInut1 := ""
Local nX        := 0
Local oWS
Local oRetorno
Local oXML
Local lOk      := .F.
Local lFlush   := .T.
Local lFinal   := .F.
Local cCab1    := ""
Local cRodap   := ""
Local cXml		:= ""
Local cNomeXml := ""
Local cWhere:=""
local cAviso    := ""
local cErro     := ""
Local cCondicao	:= "" 
Local cChvIni	:= ""
Local cChvFin	:= "" 
lOCAL lExporta	:= .F.

Default nTipo	:= 1
Default cNotaIni:=""
Default cNotaFim:=""



If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)

EndIf             

ProcRegua(Val(cNotaFim)-Val(cNotaIni))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrigi diretorio de destino                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SplitPath(cDirDest,@cDrive,@cDestino,"","")
cDestino := cDrive+cDestino
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia processamento                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While lFlush
	If nTipo = 1
		oWS:= WSNFeSBRA():New()
		oWS:cUSERTOKEN        := "TOTVS"
		oWS:cID_ENT           := cIdEnt 
		oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"
		oWS:cIdInicial        := cIdflush // cNotaIni
		oWS:cIdFinal          := cSerie+cNotaFim
		oWS:dDataDe           := StoD("20010101")//dDataDe
		oWS:dDataAte          := StoD("20300101")//dDataAte
		oWS:cCNPJDESTInicial  := ""//cCnpjDIni
		oWS:cCNPJDESTFinal    := "ZZZZZZZZZZZZZZ"//cCnpjDFim
		oWS:nDiasparaExclusao := 0
		lOk := oWS:RETORNAFX()
		oRetorno := oWS:oWsRetornaFxResult
	
		If lOk
			ProcRegua(Len(oRetorno:OWSNOTAS:OWSNFES3))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exporta as notas                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		    For nX := 1 To Len(oRetorno:OWSNOTAS:OWSNFES3)
		 		oXml := oRetorno:OWSNOTAS:OWSNFES3[nX]
				oXmlExp   := XmlParser(oRetorno:OWSNOTAS:OWSNFES3[nX]:OWSNFE:CXML,"","","")
				If Type("oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ")<>"U" 
					cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ:TEXT)
				ElseIF Type("oXmlExp:_NFE:_INFNFE:_DEST:_CPF")<>"U"
					cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CPF:TEXT)				
				Else
	    			cCNPJDEST := ""
    			EndIf	

		 		If !Empty(oXml:oWSNFe:cProtocolo)
			    	cNotaIni := oXml:cID	 		
					cIdflush := cNotaIni
			 		cNFes    := cNFes+cNotaIni+CRLF
			 		cChvNFe  := SubStr(SpedNfeId(oXml:oWSNFe:cXML,"Id"),4,44)
			 	    If cNomeNfe == "1"
						cNomeXml := cChvNFe
				    Else            
					 	cNomeXml  := oXml:oWSNFe:cProtocolo
				  	EndIf
					cModelo  := cChvNFe
					cModelo  := StrTran(cModelo,"NFe","")
					cModelo  := StrTran(cModelo,"CTe","")
					cModelo  := SubStr(cModelo,21,02)

					If cNomeNfe == "1"
						Do Case
							Case cModelo == "57"
								cPrefixo := "-CTe"
							OtherWise
								cPrefixo := "-NFe"
						EndCase
					EndIf

		 			nHandle := BufferedWriter():New(cDestino+cNomeXml+cPrefixo+".xml")
					oWs:= WsNFeSBra():New()
					oWs:cUserToken := "TOTVS"
					oWs:cID_ENT    := cIdEnt
					ows:cCHVNFE    := Substr(cChvNFe,4,Len(cChvNFe))  //ID de identificação do XML da NFe com o ERP, será sempre informado ou solicitado pelo Totvs Services Sped.
					oWs:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
					oWs:ConsultaChaveNFE()
					cVersao:=oWs:oWSCONSULTACHAVENFERESULT:cVERSAO
					cVersao:=IIF(Type("cVersao")<>"U",cVersao,"")
			   		cVerNfe := IIf(Type("oXmlExp:_NFE:_INFNFE:_VERSAO:TEXT") <> "U", oXmlExp:_NFE:_INFNFE:_VERSAO:TEXT, '')                                 
					cCab1 := '<?xml version="1.0" encoding="UTF-8"?>'
					
					Do Case
						Case cVerNfe <= "1.07"
							cCab1 += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/nfe procNFe_v1.00.xsd" versao="1.00">'
						Case cVerNfe >= "2.00" .And. "cancNFe" $ oXml:oWSNFe:cXML
							cCab1 += '<procCancNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="' + cVerNfe + '">'
						OtherWise
							cCab1 += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="' + cVerNfe + '">'
					EndCase						
					cRodap := '</nfeProc>'
					nHandle:Write(AllTrim(cCab1))							
		 			nHandle:Write(AllTrim(oXml:oWSNFe:cXML))
		 			nHandle:Write(AllTrim(oXml:oWSNFe:cXMLPROT))
					nHandle:Write(AllTrim(cRodap))							
		 			nHandle:Close()
		 			aadd(aDeleta,oXml:cID)
			 	EndIf
			 	
			 	If oXml:OWSNFECANCELADA<>Nil .And. !Empty(oXml:oWSNFeCancelada:cProtocolo)
				 	cChvNFe  := SpedNfeId(oXml:oWSNFeCancelada:cXML,"Id")
				 	cNotaIni := oXml:cID	 		
					cIdflush := cNotaIni
			 		cNFes := cNFes+cNotaIni+CRLF
				 	If !"INUT"$oXml:oWSNFeCancelada:cXML
			 			nHandle := BufferedWriter():New(cDestino+SubStr(cChvNFe,3,44)+"-ped-can.xml")
			 			nHandle:Write(oXml:oWSNFeCancelada:cXML)
			 			nHandle:Close()
			 			aadd(aDeleta,oXml:cID)
			 			nHandle := BufferedWriter():New(cDestino+"\"+SubStr(cChvNFe,3,44)+"-can.xml")
			 			nHandle:Write(oXml:oWSNFeCancelada:cXMLPROT)
			 			nHandle:Close()
				 	Else 
						
//						If Type("oXml:OWSNFECANCELADA:CXML")<>"U"
					 	    cXmlInut  := oXml:OWSNFECANCELADA:CXML
					 	    cAnoInut1 := At("<ano>",cXmlInut)+5
					 	    cAnoInut  := SubStr(cXmlInut,cAnoInut1,2)
//					 	EndIf
			 			nHandle := BufferedWriter():New(cDestino+SubStr(cChvNFe,3,2)+cAnoInut+SubStr(cChvNFe,5,38)+"-ped-inu.xml")
			 			nHandle:Write(oXml:oWSNFeCancelada:cXML)
			 			nHandle:Close()
			 			aadd(aDeleta,oXml:cID)
			 			nHandle := BufferedWriter():New(cDestino+"\"+cAnoInut+SubStr(cChvNFe,5,38)+"-inu.xml")
			 			nHandle:Write(oXml:oWSNFeCancelada:cXMLPROT)
			 			nHandle:Close()
				 	EndIf
				EndIf
				IncProc()
		    Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui as notas                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aDeleta) 
				oWS:= WSNFeSBRA():New()
				oWS:cUSERTOKEN        := "TOTVS"
				oWS:cID_ENT           := cIdEnt
				oWS:nDIASPARAEXCLUSAO := 0// Este parâmetro sempre deve ser 0 ZERO
				oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"		
				oWS:oWSNFEID          := NFESBRA_NFES2():New()
				oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
			    For nX := 1 To Len(aDeleta)	    
					aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
					Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aDeleta[nX]
			    Next nX
				If !oWS:RETORNANOTAS()
					Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0046},3)
					lFlush := .F.	
				EndIf
			EndIf
			aDeleta  := {}
		    If Len(oRetorno:OWSNOTAS:OWSNFES3) == 0 .And. Empty(cNfes)
			   	Aviso("SPED","Não há dados",{"Ok"})	// "Não há dados"
				lFlush := .F.	
		    EndIf
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+CRLF+STR0046,{"OK"},3)
			lFinal := .T.
		EndIf

		cIdflush := AllTrim(Substr(cIdflush,1,3) + StrZero((Val( Substr(cIdflush,4,TamSx3("F2_DOC")[1]))) + 1 ,TamSx3("F2_DOC")[1]))
		If cIdflush <= AllTrim(cNotaIni) .Or. Len(oRetorno:OWSNOTAS:OWSNFES3) == 0 .Or. Empty(cNfes) .Or. ;
		   cIdflush <= Substr(cNotaIni,1,3)+Replicate('0',TamSx3("F2_DOC")[1]-Len(Substr(Rtrim(cNotaIni),4)))+Substr(Rtrim(cNotaIni),4)// Importou o range completo
			lFlush := .F.
			If !Empty(cNfes)	
				Aviso("SPED","Solicitação processada com sucesso."+CRLF ;
							+Upper(cDestino)+CRLF+cNFes,{"Ok"}, 3)
			EndIf
		EndIf
	ElseIf nTipo = 2
		
	        cWhere:="D_E_L_E_T_=''"
	        If !Empty(cSerie)
	        	If cTipoNfe == "SAIDA"
		        	cWhere		+= " AND F2_SERIE ='"+cSerie+"'"
		        	cCondicao	+= AllTrim("F2_SERIE ='"+cSerie+"'")
		        Else
		        	cWhere		+= " AND F1_SERIE ='"+cSerie+"'"
		        	cCondicao	+= AllTrim("F1_SERIE ='"+cSerie+"'")
		        Endif
			EndIf        
	        If !Empty(cNotaIni)
	        	If cTipoNfe == "SAIDA"
		        	cWhere		+= " AND F2_DOC >='"+cNotaIni+"'"
		        	cCondicao 	+= AllTrim(" .AND. F2_DOC >='"+cNotaIni+"'")
		        Else
		        	cWhere		+= " AND F1_DOC >='"+cNotaIni+"'"
		        	cCondicao 	+= AllTrim(" .AND. F1_DOC >='"+cNotaIni+"'")
		        Endif
			EndIf
	        If !Empty(cNotaFim) 
	        	If cTipoNfe == "SAIDA"
		       		cWhere		+= " AND F2_DOC <='"+cNotaFim+"'"        	
		        	cCondicao 	+= AllTrim(" .AND. F2_DOC <='"+cNotaFim+"'")
		        Else
		       		cWhere		+= " AND F1_DOC <='"+cNotaFim+"'"        	
		        	cCondicao 	+= AllTrim(" .AND. F1_DOC <='"+cNotaFim+"'")
		        Endif
			EndIf
			If !Empty(dDataDe)
	        	If cTipoNfe == "SAIDA"
					cWhere		+= " AND F2_EMISSAO >='"+DtoS(dDataDe)+"'"
		         	cCondicao 	+= " .AND. DTOS(F2_EMISSAO) >='"+DtoS(dDataDe)+"'"
		   		Else
					cWhere		+= " AND F1_EMISSAO >='"+DtoS(dDataDe)+"'"
		         	cCondicao 	+= " .AND. DTOS(F1_EMISSAO) >='"+DtoS(dDataDe)+"'"
		   		Endif
			EndIf
			If !Empty(dDataAte)
	        	If cTipoNfe == "SAIDA"
					cWhere		+= " AND F2_EMISSAO <='"+DtoS(dDataAte)+"'"        									
			      	cCondicao	+= " .AND. DTOS(F2_EMISSAO) <='"+DtoS(dDataAte)+"'"
			  	Else
					cWhere		+= " AND F1_EMISSAO <='"+DtoS(dDataAte)+"'"        									
			      	cCondicao	+= " .AND. DTOS(F1_EMISSAO) <='"+DtoS(dDataAte)+"'"
			  	Endif
			EndiF								
			cWhere:="%"+cWhere+"%"
		#IFDEF TOP	
        	If cTipoNfe == "SAIDA"
				BeginSql Alias cAlias
					SELECT MIN(R_E_C_N_O_) AS RECINI,MAX(R_E_C_N_O_) AS RECFIN
					FROM %Table:SF2%
					WHERE F2_FILIAL= %xFilial:SF2%			
					AND	%Exp:cWhere%
				EndSql	   
				SF2->(dbGoTo((cAlias)->RECINI))					
				cChvIni := SF2->F2_CHVNFE
				SF2->(dbGoTo((cAlias)->RECFIN))										
				cChvFin := SF2->F2_CHVNFE
				lExporta:=!(cAlias)->(Eof())
			Else
				BeginSql Alias cAlias
					SELECT MIN(R_E_C_N_O_) AS RECINI,MAX(R_E_C_N_O_) AS RECFIN
					FROM %Table:SF1%
					WHERE F1_FILIAL= %xFilial:SF1%			
					AND	%Exp:cWhere%
				EndSql	   
				SF1->(dbGoTo((cAlias)->RECINI))					
				cChvIni := SF1->F1_CHVNFE
				SF1->(dbGoTo((cAlias)->RECFIN))										
				cChvFin := SF1->F1_CHVNFE
				lExporta:=!(cAlias)->(Eof())
			Endif
		#ELSE
        	If cTipoNfe == "SAIDA"
				cAlias := "SF2"					
				dbSetFilter({|| &cCondicao},cCondicao)
	    		
				(cAlias)->(dbGotop())
				cChvIni := SF2->F2_CHVNFE			
				(cAlias)->(DbGoBottom())
				cChvFin := SF2->F2_CHVNFE
				lExporta:=!SF2->(Eof())
				(cAlias)->(dbClearFilter())
			Else
				cAlias := "SF1"					
				dbSetFilter({|| &cCondicao},cCondicao)
	    		
				(cAlias)->(dbGotop())
				cChvIni := SF1->F1_CHVNFE			
				(cAlias)->(DbGoBottom())
				cChvFin := SF1->F1_CHVNFE
				lExporta:=!SF1->(Eof())
				(cAlias)->(dbClearFilter())
			Endif
		#ENDIF


        If lExporta
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN	:= "TOTVS"
			oWS:cID_ENT		:= cIdEnt 
			oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"        
			oWS:cChvInicial	:= cChvIni
			oWS:cChvFinal	:= cChvFin
			lOk:= oWS:NFEEXPORTAEVENTO()
			oRetorno := oWS:oWSNFEEXPORTAEVENTORESULT	

			If lOk
				
				ProcRegua(Len(oRetorno:CSTRING))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exporta as cartas                                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			    For nX := 1 To Len(oRetorno:CSTRING)		    		    
			 		cXml    := oRetorno:CSTRING[nX]
			 		//TODO - Remover a linha abaixo quando o TSS resolver o problema de Encoding
			 		//O TSS não codifica corretamente o xml. Como workaround enquanto eles não ajustam isso
			 		//é necessário mudar o encode do xml recebido para UTF8.
			 		cXml    := EncodeUTF8(cXml)
			 		//**************************
			 		oXmlExp := XmlParser(cXml,"_",@cErro,@cAviso)
					If Type("oXmlExp:_PROCEVENTONFE:_EVENTO:_ENVEVENTO:_EVENTO:_INFEVENTO:_ID")<>"U"					
						cIdCCe	:= oXmlExp:_PROCEVENTONFE:_EVENTO:_ENVEVENTO:_EVENTO:_INFEVENTO:_ID:TEXT
					Else
						cIdCCe  := oXmlExp:_PROCEVENTONFE:_EVENTO:_INFEVENTO:_ID:TEXT 
					Endif 
		 			nHandle := BufferedWriter():New(cDestino+SubStr(cIdCCe,3)+"-CCe.xml")
					nHandle:Write(AllTrim(cXml))							
		 			nHandle:Close()
					IncProc()
				    cNFes+=SubStr(cIdCCe,31,3)+"/"+SubStr(cIdCCe,34,9)+CRLF		    
			    Next nX								
	
				Aviso("SPED","Solicitação processada com sucesso."+CRLF ;
							+Upper(cDestino)+CRLF+cNFes,{"Ok"}, 3)
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
				lFinal := .T.		
			EndIF
		EndIf
		#IFDEF TOP	
			If select (cAlias)>0
			 	(cAlias)->(dbCloseArea())
			EndIf	
		#ENDIF
		lFlush := .F.
	EndIf  

EndDo

Return(.T.)

/*/{Protheus.doc} M4A030LEG
	Rotina de exportacao das notas fiscaiss eletronicas
@author Eduardo Riera
@since 20/03/2008
@version 1.0

@param cAlias, character, alias do mbrowse
@param nReg, integer, se nil, pega legenda com bloco de código, senão legenda via brwlegenda
/*/
Function M4A030LEG(cAlias, nReg)
Local uRetorno := .T.

If nReg = Nil	
	uRetorno := GetLegenda(2)
Else
	BrwLegenda(STR0001, STR0015 , GetLegenda())  //"Monitoramento da NFe-SEFAZ"###"Legenda"
Endif

Return uRetorno

/*/{Protheus.doc} FMostraTxt
	Mostra texto
@author Eduardo Riera
@since 20/03/2008
@version 1.0

@param cTitulo, character, título
@param cTexto, character, texto
/*/
Function FMostraTxt(cTitulo,cTexto)
Default cTitulo:= "Visualiza"
Default cTexto := ""
Private oDialog    
Private oBtn

Define MsDialog oDialog Title cTitulo From  30,30 To 55,100 //Of oMainWnd Pixel  

	@ 010, 005 Get cTexto Multiline Size 265, 150 Of oDialog  Pixel   
	@ 170, 230 BUTTON oBtn PROMPT "&Ok" Size 30,15 OF oDialog PIXEL ACTION oDialog:End()	

Activate MsDialog oDialog //Centered


Return Nil

/*/{Protheus.doc} FUpdStatus
	Atualiza Status da notas
@author Eduardo Riera
@since 20/03/2008
@version 1.0

/*/
Function FUpdStatus()
Local aNota		:= {"","",""}
Local aStatus	:= {}	
Local cFiltro 	:= 'F2_FILIAL == "'+xFilial("SF2")+'" .And. F2_FIMP == "T" '
Local cIndF2 	:= "F2_DOC+F2_SERIE"
Local cNomArq	:= CriaTrab(,.F.)
Local cFilSF2	:= xFilial("SF2")

Local cIdEnt 	:= GetIdEnt()


If !Empty(cIdEnt)
	
	IndRegua('SF2',cNomArq,cIndF2,,cFiltro,"Selecionando Registros...")
	nIndF2 := RetIndex('SF2')
	#IFNDEF TOP
		dbSetIndex(cNomArq + OrdBagExt())
	#ENDIF
	dbSetOrder(nIndF2 + 1)
	dbGoTop()            
	
	ProcRegua(RecCount())
		
	While  !SF2->( Eof() ) .And.   SF2->F2_FILIAL == cFilSF2
	
		IncProc("Atualizando Status...")
		aNota := {SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_DOC}
		
		aStatus := WsNFeMnt(cIdEnt,1,aNota,1)
		If !Empty(aStatus)
			If SubStr(aStatus[1][6],1,3) $ ("001/015")
			    //Autorizada
				RecLock("SF2",.F.)
				SF2->F2_FIMP := "S"
				SF2->(MsUnlock())
			ElseIf SubStr(aStatus[1][6],1,3) $ ("002/014")
				//Nao autorizada	
				RecLock("SF2",.F.)
				SF2->F2_FIMP := "N"
				SF2->(MsUnlock())
			EndIf
		EndIf
	
		SF2->(dbSkip())
	EndDo
	
EndIf	

RetIndex('SF2')
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq + OrdBagExt())
EndIf

FiltraBrw()

Return Nil

/*/{Protheus.doc} SpedCtrEmi
	Força a transmissao em ambiente de homologacao para empresa teste
@author Rafael Almeida
@since 22/04/2009
@version 1.0

/*/
Function SpedCtrEmi()
Local oWs
Local cIdEnt := ""
Local cURL   := PadR(GetMv("MV_SPEDURL"),250)
Local lTeste := .T.

If Empty(cURL)
	cUrl := PadR("http://localhost:8080/",250)

EndIf             

lTeste := AllTrim(GetPvProfString(GetEnvServer(),"Company","","totvsappserver.ini")) == "TREINAMENTOS CORPORE RM"

If IsReady().And. lTeste
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdEnt := GetIdEnt()                                                        
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Força a troca do ambiente para homologação                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nAmbiente  := 2
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	oWS:CFGAMBIENTE()
		
EndIf

Return .T.

Function FSaveXmlNf(cNotaIni,cNotaFim,cSerie,nTipo)

Local aAreaOld := GetArea()
Local cIdEnt := ""         
Local aNotas := {}
Local cURL	 := PadR(GetMV("MV_SPEDURL"),250)
Local oWS  
Local nArqXml:= 0
Local nXi 	 := 1
Local cDirEnv := "\XML_NFe\Enviadas\"
Local cDirCanc:= "\XML_NFe\Canceladas\"

Default cNotaIni := "000000"
Default cNotaFim := "999999"
Default cSerie := ""
Default nTipo  := 1
   
If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf           

MakeDir2(cDirEnv)
MakeDir2(cDirCanc)

If IsReady() 
	cIdEnt := GetIdEnt()

	aNotas := WsNFeMnt(cIdEnt,1,{cSerie,cNotaIni,cNotaFim},1)
	ProcRegua(Len(aNotas))
	For nXi := 1 To Len(aNotas)
		IncProc("Baixando arquivos: "+aNotas[nXi][2]) 
		oWS:= WSNFeSBRA():New()
		oWS:cUSERTOKEN        := "TOTVS"
		oWS:cID_ENT           := cIdEnt
		oWS:oWSNFEID          := NFESBRA_NFES2():New()
		oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
		aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
		Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aNotas[nXi][2]//Nota
		oWS:nDIASPARAEXCLUSAO := 0
		//oWS:NdANFE:= 1
		oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"			
		If oWS:RETORNANOTAS()
			If oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
				nArqXml := FCreate(cDirCanc+AllTrim(aNotas[nXi][2])+".xml")
				FWrite(nArqXml,oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML)
				FClose(nArqXml)       
	          
			Else               
				nArqXml := FCreate(cDirEnv+AllTrim(aNotas[nXi][2])+".xml")
				FWrite(nArqXml,oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
				FClose(nArqXml)        
	          
			EndIf
		EndIf  
	Next
EndIf		
RestArea(aAreaOld)

Return Nil


/*/{Protheus.doc} SpedInutil
	Interface para execução da rotina de inutilização.
@author Rafael Almeida
@since 13/10/2009
@version 1.0

/*/
Function SpedInutil()
Local aArea       := GetArea()
Local oDados      := SmRestContent()
Local lRest       := !Empty(oDados)
Local aPerg       := {}
Local aParam
Local aTexto      := {}     
Local aXML        := {}
Local cRetorno    := ""
Local cIdEnt      := ""
Local cModalidade := ""
Local cAmbiente   := ""
Local cVersao     := ""  
Local cVersaoCTe  := ""
Local cVersaoDpec := ""
Local cMonitorSEF := ""     
Local cSugestao   := ""
Local cModel      := "55"
Local cURL        := PadR(GetMv("MV_SPEDURL"),250)   
Local nX          := 0
Local lOk         := .T.
Local oWs
Local oWizard
Local cTipo
Local cAux, cAux2

If lRest
	cAux := oDados[#"series"]
	If Empty(cAux) .or. ValType(cAux) != "C" .Or. !IsNumeric(cAux)
		SmHelp(2, "invalidRequest", "Série não informada ou inválida")
		lOk := .F.
	ElseIf Empty(cAux2 := oDados[#"documentNumber"]) .or. ValType(cAux2) != "C"
		SmHelp(2, "invalidRequest", "Documento não informado ou inválido")
		lOk := .F.
	Else
		aParam := {cAux, cAux2}
	EndIf
Else
	aParam      := {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC))}
	MV_PAR01 := aParam[01] := PadR(ParamLoad("INUTINFE",aPerg,1,aParam[01]),Len(SF2->F2_SERIE))
	MV_PAR02 := aParam[02] := PadR(ParamLoad("INUTINFE",aPerg,2,aParam[02]),Len(SF2->F2_DOC))

	aadd(aPerg,{1,"Serie da Nota Fiscal",aParam[01],"",".T.","",".T.",30,.F.})
	aadd(aPerg,{1,"Nota fiscal"/*inicial*/,aParam[02],"",".T.","",".T.",30,.T.})
Endif

If lOk .And. IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		oWS := SmWSNFeConfig():New()
		lOk := oWS:CfgAmbiente(@cAmbiente)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem a modalidade de execucao do Totvs Services SPED                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk
			lOk := oWS:CfgModalidade(@cModalidade)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem a versao de trabalho da NFe do Totvs Services SPED                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk
			lOk := oWS:CfgVersao(@cVersao)
		EndIf	
	   	If lOk
			lOk := oWS:CfgVersaoCTe(@cVersaoCTe)
		EndIf	
		If lOk
			lOk := oWS:CfgVersaoDpec(@cVersaoDpec)
		EndIf			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o status na SEFAZ                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:cID_ENT    := cIdEnt
			oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
			lOk := oWS:MONITORSEFAZMODELO()//lOk := oWS:MONITORSEFAZ()//cMonitorSEF := oWS:cMonitorSefazResult
			If lOk
				aXML := oWS:oWsMonitorSefazModeloResult:OWSMONITORSTATUSSEFAZMODELO
				For nX := 1 To Len(aXML)
					Do Case
						Case aXML[nX]:cModelo == "55"
							cMonitorSEF += "- NFe"+CRLF
							cMonitorSEF += "Versao do layout: "+cVersao+CRLF	
							If !Empty(aXML[nX]:cSugestao)
								cSugestao += "Sugestão"+"(NFe)"+": "+aXML[nX]:cSugestao+CRLF 
							EndIf
							
						Case aXML[nX]:cModelo == "57"
							cMonitorSEF += "- CTe"+CRLF
							cMonitorSEF += "Versao do layout: "+cVersaoCTe+CRLF	//"Versao do layout: "
							If !Empty(aXML[nX]:cSugestao)
								cSugestao += "Sugestão"+"(CTe)"+": "+aXML[nX]:cSugestao+CRLF //"Sugestão"
							EndIf
					EndCase
					cMonitorSEF += Space(6)+"Versão da mensagem"+": "+aXML[nX]:cVersaoMensagem+CRLF //"Versão da mensagem"
					cMonitorSEF += Space(6)+"Código do Status"+": "+aXML[nX]:cStatusCodigo+"-"+aXML[nX]:cStatusMensagem+CRLF //"Código do Status"
	                cMonitorSEF += Space(6)+"UF Origem"+": "+aXML[nX]:cUFOrigem //"UF Origem"
	                If !Empty(aXML[nX]:cUFResposta)
		                cMonitorSEF += "("+aXML[nX]:cUFResposta+")"+CRLF //"UF Resposta"
		   			Else
		   				cMonitorSEF += CRLF
		   			EndIf
	                If aXML[nX]:nTempoMedioSEF <> Nil
						cMonitorSEF += Space(6)+"Tempo de espera"+": "+Str(aXML[nX]:nTempoMedioSEF,6)+CRLF //"Tempo de espera"
					EndIf
					If !Empty(aXML[nX]:cMotivo)
						cMonitorSEF += Space(6)+"Motivo"+": "+aXML[nX]:cMotivo+CRLF //"Motivo"
					EndIf
					If !Empty(aXML[nX]:cObservacao)
						cMonitorSEF += Space(6)+"Observação"+": "+aXML[nX]:cObservacao+CRLF //"Observação"
					EndIf
				Next nX
			EndIf
		EndIf
		Default lOk := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem da Interface                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk .and. lRest
			If ExistNF(Val(aParam[2]), aParam[1], @cTipo)
				lOk := .F.
				SmHelp(2, "operationDenied", "Já existe uma nota de " + cTipo + " lançada usando esta numeração")
			Else
				cRetorno := Inutiliza(aParam[1],Val(aParam[2]),Val(aParam[2]),cIdEnt,cAmbiente,cModalidade,cVersao,cUrl, @lOk)
				If lOk
					dbSelectArea("Z31")
					RecLock("Z31", .T.)
					Z31_CNPJ := JustChars(FWFilManut( cFilAnt )[3,1, 4], '0123456789')
					Z31_SERIE := aParam[1]
					Z31_DOC := Padl(Alltrim(aParam[2]), 9, "0")
					MSUnlock()
					SmRestResponse('{"message":' + SmTrimJson(cRetorno) + '}')
				Else
					SmHelp(2, "operationFailed", cRetorno)
				EndIf
			Endif
		ElseIf lOk
			aadd(aTexto,{})
			aTexto[1] := "Esta rotina tem como objetivo auxilia-lo na inutilização de números da Nota Fiscal eletrônica pelo serviço Totvs Services SPED. " 
			aTexto[1] += "Neste momento o Totvs Services SPED, está operando com a seguinte configuração: "+CRLF+CRLF 
			aTexto[1] += "Ambiente: "+cAmbiente+CRLF 
			aTexto[1] += "Modalidade de emissão: "+cModalidade+CRLF	
			If !Empty(cSugestao)
				aTexto[1] += CRLF
				aTexto[1] += cSugestao
				aTexto[1] += CRLF
			EndIf			
			aTexto[1] += cMonitorSEF
			
			aadd(aTexto,{})
		
			DEFINE WIZARD oWizard ;
				TITLE "Assistente de Inutilização da Nota Fiscal Eletrônica";
				HEADER "Atenção";
				MESSAGE "Siga atentamente os passos para a configuração da nota fiscal eletrônica.";
				TEXT aTexto[1] ;
				NEXT {|| .T.} ;
				FINISH {||.T.}
		
			CREATE PANEL oWizard  ;
				HEADER "Assistente de Inutilização da Nota Fiscal Eletrônica" ;
				MESSAGE ""	;
				BACK {|| .T.} ;
				NEXT {|| ParamSave("INUTINFE",aPerg,"1"),Processa({|lEnd| cRetorno := Inutiliza(aParam[1],Val(aParam[2]),Val(aParam[2]),cIdEnt,cAmbiente,cModalidade,cVersao,cUrl)}),aTexto[02]:= cRetorno,.T.} ;
				PANEL
		    ParamBox(aPerg,"SPED - NFe",@aParam,,,,,,oWizard:oMPanel[2],"INUTINFE",.T.,.T.)
		
			CREATE PANEL oWizard  ;
				HEADER "Assistente de Inutilização da Nota Fiscal Eletrônica";
				MESSAGE "";
				BACK {|| .T.} ;
				FINISH {|| .T.} ;
				PANEL
			@ 010,010 GET aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3]
			ACTIVATE WIZARD oWizard CENTERED
		EndIf
	Else
		lOk := .F.
	EndIf
ElseIf lOk
	lOk := .F.
	If lRest
		SmHelp(2, "operationDenied", "Configure o certificado, antes de utilizar esta inutilização")
	Else
		Aviso("SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!",{"Ok"},3)
	EndIf 
EndIf

Return lOk

/*/{Protheus} Inutiliza
	Rotina para inutilização de número de NFe
@author Rafael Almeida
@since 13/10/2009
@version 1.0

/*/
Static Function Inutiliza(cSerie,nNotaIni,nNotaFim,cIdEnt,cAmbiente,cModalidade,cVersao,cUrl, lRetorno)
Local aAreas  	  	:= GetAreas({"SF2"})
Local lRest         := !Empty(SmRestContent())
Local aNotas		:= {}
Local lOk         	:= .T.
Local nX        	:= 0
Local nY        	:= 0
Local oWs
Local aCadFil 		:= FWFilManut(cFilAnt)//Filiais First. Rafael 18/07/2008
Local cFilEst  		:= AllTrim(aCadFil[3][1][8])	
Local cFilCnpj 		:= AllTrim(aCadFil[3][1][4])		
Local nNFes			:= 0
Local dDataIni  	:= Date()
Local cHoraIni  	:= Time()
Local cErro			:= ""

Default cSerie		:= ""
Default nNotaIni	:= 0
Default nNotaFim	:= 0
Default cIdEnt 		:= ""
Default cAmbiente	:= ""
Default cModalidade := ""
Default cVersao		:= ""
Default cUrl		:= ""

lRetorno := .T.
cFilCnpj := strtran(cFilCnpj, ".", "")
cFilCnpj := strtran(cFilCnpj, "-", "")
cFilCnpj := strtran(cFilCnpj, "/", "")

If IsReady()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa parametros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAmbiente   := SubStr(cAmbiente,1,1)
	cModalidade := SubStr(cModalidade,1,1)
		
	If (lOk == .T. .or. lOk == Nil)
				     
		While (nNotaIni <= nNotaFim)
			
			If lRest .Or. !ExistNF(nNotaIni, cSerie)
				aadd(aNotas,{})	      			
				nX := Len(aNotas)
				aadd(aNotas[nX],"1")
				aadd(aNotas[nX],dDataBase)
				aadd(aNotas[nX],cSerie)
				aadd(aNotas[nX],StrZero(nNotaIni,LEN(SF2->F2_DOC)))
				aadd(aNotas[nX],"")
				aadd(aNotas[nX],"")//Loja do Protheus - Não apagar Rafael Almeida 18/02/09
				aadd(aNotas[nX],AModNot("SPED"))
			EndIf
			nNotaIni++
		EndDo		     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transmite os números a serem inutilizados.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
		oWs:= WsNFeSBra():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
		oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
		For nX := 1 To Len(aNotas)
			IncProc("Transmitindo XML da nota: "+aNotas[nX][4]) 
			cModelo := aNotas[nX][7]
			nY++
			aadd(oWs:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())
			oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cID := aNotas[nX][3]+aNotas[nX][4]
			If cVersao < "1.11"	
				oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= GetUFCode(cFilEst)+FsDateConv(aNotas[nX][2],"YYMM")+cFilCnpj+cModelo+StrZero(Val(aNotas[nX][3]),3)+StrZero(Val(aNotas[nX][4]),9)+Inverte(StrZero(Val(aNotas[nX][4]),9))
		
			Else
				oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= GetUFCode(cFilEst)+FsDateConv(aNotas[nX][2],"YYMM")+cFilCnpj+cModelo+StrZero(Val(aNotas[nX][3]),3)+StrZero(Val(aNotas[nX][4]),9)+cModalidade+Inverte(StrZero(Val(SubStr(aNotas[nX][4],2,8)),8))
			EndIf
			oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= 'Id="' +	oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML + Modulo11(oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML) + '"'
		
			If nY >=50 .Or. nX == Len(aNotas)
				If oWs:CancelaNotas()
					oWs:= WsNFeSBra():New()
					oWs:cUserToken := "TOTVS"
					oWs:cID_ENT    := cIdEnt
					oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
					oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
					nY := 0                           
					nNFes++
				Else
					cErro := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
					If !lRest
						Aviso("SPED", cErro,{"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
					EndIf
					Exit
					lRetorno := .F.
		        EndIf
			EndIf
		Next nX
	EndIf
EndIf

RestAreas(aAreas)

If lRetorno
	cRetorno := "Você concluíu com sucesso envio das notas para inutilização do First para o Totvs Services SPED."+CRLF 
	cRetorno += "Verifique se as notas foram inutilizadas na SEFAZ. Antes de imprimir a DANFE."+CRLF+CRLF  //'Monitor'
	cRetorno += "Foram enviadas para inutilização "+AllTrim(Str(nNFes,18))+" nota(s) em "+IntToHora(SubtHoras(dDataIni,cHoraIni,Date(),Time()))
Else
	cRetorno := "Houve erro durante a transmissão para o Totvs Services SPED."+CRLF+CRLF 
	cRetorno += cErro
EndIf

Return(cRetorno)

/*/{Protheus.doc} FAtuNotas
	Atualzia status das notas informadas
@author Rafael Almeida
@since 13/10/2009
@version 1.0

@param aListBox, array, array com informação das notas a atualizar
/*/
Function FAtuNotas(aListBox)
Local aAreaOld	:= GetArea()       
Local nXi		:= 1
Local cStatus   := ""
Local aPedido   := {}
Local oModel
//Carrega variaveis com a definicao default dos tipos de titulos financeiro
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
CarTpTit()

dbSelectArea("SF1")
dbClearFilter()
dbSetOrder(1)

dbSelectArea("SF2")
dbClearFilter()
dbSetOrder(1)

For nXi := 1 To Len(aListBox)
	
	If aListBox[nXi][1]:cName == "ENABLE"
		cStatus := "S"
	ElseIf Left(aListBox[nXi][6], 3)$"003|009" //Se mensagem for "Aguardando assinatura" ou "Aguardando processamento do lote", manter status como "Transmitido"
		cStatus := "T"
	ElseIf Left(aListBox[nXi][6], 3)$"025" //Se mensagem for "Cancelamento ainda não enviado", manter status como "Cancelado"
		cStatus := "C"
	ElseiF Left(aListBox[nXi,6], 3)$"026" //Cancelamento não autorizado
		cStatus := "X"
	Else
		cStatus := "N"
	EndIf
	dbSelectArea("SF1")
	dbSeek(xFilial("SF1")+SubStr(aListBox[nXi][2],4,Len(aListBox[nXi][2]))+Left(aListBox[nXi][2],3)) 
	If SF1->(!Eof()) .And. SF1->F1_FORMUL == "1"
		IF cStatus == "S" .And. SF1->F1_FIMP $ "CX"
			If SF1->F1_STATUS != "2"
				dbSelectArea("SF2")
				oModel := FwLoadModel("SM2M040")
				If ValType(oModel) == "O"
					Private lCancel := .T.
					oModel:SetOperation(5)
					oModel:Activate()
					If oModel:VldData()
						oModel:CommitData()
						CancSF1()
					Else
						cStatus := "X"
					EndIf
				Else
					PRIVATE cLote    	:= Posicione("SX5",1,"09COM","X5_DESCRI")
					PRIVATE cCliente	:= ""
					PRIVATE aIteOS		:= {}
					Private cNumOS	 	:= ""
					CancSF1(,,,aPedido)
					StatusPC(aPedido)
				EndIf
			EndIf
			cStatus := "C"
		EndIf
		RecLock("SF1",.F.)
		//Se a requisição foi de cancelamento e foi autorizada e a nota ainda não foi cancelada, cancelar
		If SF1->F1_FIMP <> "D"
			SF1->F1_FIMP := cStatus
		EndIf
		MsUnlock()
	EndIf      
	
	dbSelectArea("SF2")
	dbSeek(xFilial("SF2")+SubStr(aListBox[nXi][2],4,Len(aListBox[nXi][2]))+Left(aListBox[nXi][2],3))
	If SF2->(!Eof())
		IF cStatus == "S" .And. SF2->F2_FIMP $ "CX"
			cStatus := "C"
			If SF2->F2_STATUS != "2"
				dbSelectArea("SF2")
				oModel := FwLoadModel("SM4M030")
				Private lCancel := .T.
				oModel:SetOperation(5)
				If oModel:Activate()
					If oModel:VldData()
						oModel:CommitData()
						CancSF2()
					Else
						cStatus := "X"
					EndIf
				Else
					cStatus := "X"
				EndIf
			EndIf
		EndIf
		RecLock("SF2",.F.)
		//Se a requisição foi de cancelamento e foi autorizada e a nota ainda não foi cancelada, cancelar
		If SF2->F2_FIMP <> "D"
			SF2->F2_FIMP := cStatus
		EndIf
		MsUnlock()
	EndIf
Next

RestArea(aAreaOld)
Return Nil

/*/{Protheus.doc} SpedCCeRemessa
Função de remessa da Carta de Correcao Eletronica

@author Sergio S. Fuzinaka
@since 04.08.2011
@version 1.00 

@param	cAlias, character, alias do mbrowse
@param nReg, integer, ()
@param nOpc, integer, ()
/*/
Function SpedCCeRemessa(cAlias,nReg,nOpc)

Local aArea			:= GetArea()
Local cNfeDoc		:= IIf ((cAlias == "SF2"),Alltrim((cAlias)->F2_DOC) + " / " + (cAlias)->F2_SERIE, Alltrim((cAlias)->F1_DOC) + " / " + (cAlias)->F1_SERIE)
Local nLimite		:= IIf ((cAlias == "SF2"),Val(Right(RTrim((cAlias)->F2_IDCCE),2)),Val(Right(RTrim((cAlias)->F1_IDCCE),2)))		//Limite do numero de eventos
Local aNfe			:= {} 			
Local cAmbiente		:= ""
Local cVerLayout	:= "1.00"
Local cVerLayEven	:= "1.00"
Local cVerEven		:= "1.00"
Local cVerCCe		:= "1.00"
Local cHoraVeraoCCe	:= "2"	// Horario de verao: 1-Sim ### 2-Nao
Local cHorarioCCe	:= "2"	// Horario: 1-Fernando de Noronha ### 2-Brasilia ### 3-Manaus
Local aTexto		:= {}
Local lOk			:= .T.
Local cIdEnt		:= ""
Local cURL			:= PadR(GetMv("MV_SPEDURL"),250)
Local cHrVerao	:= GetMV("MV_HRVERAO") 
Local nX			:= 0
Local cTexto		:= ""//Space(1000)
Local cRetorno    	:= ""          
Local oWs
Local oWizard
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local lRet := .F.

//Valida se a nota contém chave da NFE
If (ValidChv(cAlias))
	// Verifica se a entidade foi configurada e o limite por eventos
	If IsReady() .And. nLimite < 20
	
		// Dados da Nfe
		If cAlias == "SF2"
			aNfe := {	(cAlias)->F2_CHVNFE		,;	//01-Chave da Nfe
						(cAlias)->(Recno())	}	//02-Recno 
		Else
			aNfe := {	(cAlias)->F1_CHVNFE		,;	//01-Chave da Nfe
						(cAlias)->(Recno())	}	//02-Recno 
		EndIf
	
		DEFINE FONT oBold BOLD
		
		// Obtem o codigo da entidade
		cIdEnt := GetIdEnt() 
		
		If !Empty(cIdEnt)
	
			// Obtem o ambiente da carta de correcao
			oWS:=WsSpedCfgNfe():New()
			oWS:cUSERTOKEN 	  	:= "TOTVS"
			oWS:cID_ENT    		:= cIdEnt
			oWS:nAMBIENTECCE	:= 0
			oWS:cVERCCELAYOUT	:= "1.00"
			oWS:cVERCCELAYEVEN	:= "1.00"
			oWS:cVERCCEEVEN		:= "1.00"	
			oWS:cVERCCE			:= "1.00"
			oWS:cHORAVERAOCCE	:= "2"
			oWS:cHORARIOCCE		:= "2"
			oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
			lOk:=oWS:CfgCCe()
			
			If lOk
				// Ambiente
				If Valtype(oWS:oWsCfgCCeResult:cAmbiente) <> "U"
					cAmbiente := oWS:oWsCfgCCeResult:cAmbiente
				Else
					cAmbiente := STR0083	//"2-Homologacao"
				EndIf
				// Versao do leiaute
				If ValType(oWS:oWsCfgCCeResult:cVerCCeLayout) <> "U"
					cVerLayout := oWS:oWsCfgCCeResult:cVerCCeLayout
				Else
					cVerLayout := "1.00"			
				EndIF
				// Versao do leiaute do evento
				If ValType(oWS:oWsCfgCCeResult:cVerCCeLayEven) <> "U"
					cVerLayEven := oWS:oWsCfgCCeResult:cVerCCeLayEven
				Else
					cVerLayEven := "1.00"			
				EndIF
				// Versao do evento
				If ValType(oWS:oWsCfgCCeResult:cVerCCeEven) <> "U"
					cVerEven := oWS:oWsCfgCCeResult:cVerCCeEven
				Else
					cVerEven := "1.00"			
				EndIF
				// Versao da carta de correcao
				If ValType(oWS:oWsCfgCCeResult:cVerCCe) <> "U"
					cVerCCe := oWS:oWsCfgCCeResult:cVerCCe
				Else
					cVerCCe := "1.00"			
				EndIF
				// Horario de verao
				If ValType(oWS:oWsCfgCCeResult:cHoraVeraoCCe) <> "U"					
					cHoraVeraoCCe	:= oWS:oWsCfgCCeResult:cHoraVeraoCCe		
				Else
					cHoraVeraoCCe := "2"			
				EndIF
				// Horario
				If ValType(oWS:oWsCfgCCeResult:cHorarioCCe) <> "U"
					cHorarioCCe := oWS:oWsCfgCCeResult:cHorarioCCe
				Else
					cHorarioCCe := "2"			
				EndIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Montagem da Interface                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aadd(aTexto,{})
				aTexto[1] := STR0084+" " 						//"Esta rotina tem como objetivo auxilia-lo na transmissão da Carta de Correção Eletrônica para o serviço Totvs Services SPED."
				aTexto[1] += STR0085+CRLF+CRLF 					//"O registro de uma nova Carta de Correção substitui a anterior, sendo assim a nova Carta de Correção deverá conter todas as correções a serem consideradas. "
				aTexto[1] += STR0086+CRLF+CRLF 					//"Totvs Services SPED está operando com a seguinte configuração: "
				aTexto[1] += STR0027+cAmbiente+CRLF 			//"Ambiente: "
				aTexto[1] += STR0087+": "+cVerLayout+CRLF		//"Versao do layout"
				aTexto[1] += STR0088+": "+cVerLayEven+CRLF		//"Versao do layout do evento"
				aTexto[1] += STR0089+": "+cVerEven+CRLF			//"Versao do evento"						
				aTexto[1] += STR0090+": "+cVerCCe+CRLF	 		//"Versao da carta de correcao"
				aTexto[1] += STR0091+": "+cHoraVeraoCCe+CRLF	//"Horario de verao"
				aTexto[1] += STR0092+": "+cHorarioCCe+CRLF		//"Horario"
				aadd(aTexto,{})
				If !lRestCall
					DEFINE WIZARD oWizard ;
						TITLE STR0093;		//"Assistente de transmissão da Carta de Correcao Eletronica"
						HEADER STR0044;		//"Atencao"
						MESSAGE STR0094;	//"Siga atentamente os passos para a configuracao da Carta de Correcao Eletronica."
						TEXT aTexto[1] ;
						NEXT {|| .T.} ;
						FINISH {||.T.}
				
					CREATE PANEL oWizard  ;
						HEADER STR0093 ;	//"Assistente de transmissão da Carta de Correcao Eletronica"
						MESSAGE ""	;
						BACK {|| .T.} ;
						NEXT {|| Processa({|lEnd| cRetorno := SpedCCeTrf(aNfe,cTexto,cAlias)}),.T.} ;
						PANEL
		
					// Nota Fiscal/Serie
					@ 003,005 SAY STR0095+" / "+STR0096 FONT oBold OF oWizard:oMPanel[2] PIXEL
					@ 003,070 SAY cNfeDoc OF oWizard:oMPanel[2] PIXEL
		
					@ 015,005 SAY STR0097 SIZE 250,10 PIXEL  FONT oBold OF oWizard:oMPanel[2]	//"Descreva a correção a ser considerada (sem acentuação)"
					@ 025,005 GET cTexto MEMO VALID SpedCCeTexto(cTexto) SIZE 275,100 PIXEL OF oWizard:oMPanel[2]
		
					CREATE PANEL oWizard  ;
						HEADER STR0093;		//"Assistente de transmissão da Carta de Correcao Eletronica"
						MESSAGE "";
						BACK {|| .T.} ;
						FINISH {|| .T.} ;
						PANEL
		
					@ 010,010 GET cRetorno MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[3]
		
					ACTIVATE WIZARD oWizard CENTERED
				Else
					If (cAlias)->&(FPrefix(cAlias)+"_FIMP$'S'")
						cTexto := oDados[#"text"]
						If !Empty(cTexto)
							cRetorno := SpedCCeTrf(aNfe,cTexto,cAlias,@lRet, lRestCall)
						Else
							Help(2,"SPED","É preciso enviar o texto da carta de correção na tag [text]","")
							lRet := .F. 
						Endif
					Else
						Help(2,"SPED","Apenas NF autorizadas podem ter carta de correção","")
						lRet := .F.
					Endif			
				Endif	
			EndIf
	
		EndIf
	
	Else
	
		If nLimite >= 20
			If lRestCall
				Help(2,"SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção. Ou verifique se o servidor do TSS está ativo no momento","") 
			Else
				Aviso("SPED",STR0098,{"OK"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
			Endif		
		Else
			If lRestCall
				Help(2,"SPED","Execute o módulo de configuração do serviço, antes de utilizar esta opção. Ou verifique se o servidor do TSS está ativo no momento","")
			Else
				Aviso("SPED",STR0099,{"OK"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
			Endif	
		Endif
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus} ValidChv
Verifica se o Documento contém chave da nfe já gravada, se não tiver,
apresenta mensagem ao usuário e impede transmissão.

@author Felipe Leno
@since 18/09/2012
/*/
Static Function ValidChv(cAlias)
Local cChav 	:= ""
Local lRet		:= .T.

If cAlias == "SF2"
	cChav := (cAlias)->F2_CHVNFE		 
Else
	cChav := (cAlias)->F1_CHVNFE 
EndIf

If(Empty(cChav))
	lRet := .F.
	HELP(2,"CHVNFE",STR0110,STR0111) //""O Documento ainda não tem a chave da nfe gravada"###"Visualize a Danfe da nota antes de trasmitir a CCe"
EndIf
Return lRet

/*/{Protheus} SpedCCeTrf
Função que transmite a carta de correcao eletronica

@author Sergio S. Fuzinaka
@since 04.08.2011
@version 1.00

@param	Null

/*/
Static Function SpedCCeTrf(aNfe,cTexto,cAlias,lRet, lRestCall)

Local cXml      := ""
Local cIdEven	:= ""
Local cRetorno  := ""
Local lRetorno	:= .F.
Local cURL		:= PadR(GetmV("MV_SPEDURL"),250)
Local dDataIni	:= Date()
Local cHoraIni	:= Time()
Local cErro		:= ""
Local cIdEnt	:= ""
Local nEnvio	:= 0
Local nRegSF2	:= aNfe[2]

Default lRestCall := .F.

// Verifica se a entidade foi configurada
If IsReady()

	// Obtem o codigo da entidade
	cIdEnt := GetIdEnt() 
	
	// Monta o Xml
	cXml := SpedCCeXml(aNfe,cTexto)
	
	// Chamado do metodo e envio
	oWs:= WsNFeSBra():New()
	oWs:cUserToken	:= "TOTVS"
	oWs:cID_ENT		:= cIdEnt
	oWs:cXML_LOTE	:= cXml
	oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
	
	If oWs:NfeRemessaEvento()
		If Type("oWS:oWsNfeRemessaEventoResult:cString[1]") <> "U"
			cIdEven := oWS:oWsNfeRemessaEventoResult:cString[1]
			If !Empty(cIdEven)
				SpedAtuNfe(1,nRegSF2,cIdEven,cAlias)
				nEnvio++
				lRetorno:= .T.
			Endif
		Endif
	Else
		lRetorno:= .F.
		cErro	:= IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	Endif
	
	If lRetorno
		cRetorno := STR0100+CRLF //"Você concluíu com sucesso a transmissão do Protheus para o Totvs Services SPED."
		cRetorno += STR0101+CRLF+CRLF //"Verifique se o evento foi vinculado a NF-e na SEFAZ, utilizando a rotina 'Monitor'."
		cRetorno += Left(STR0102,16)+cValToChar(nEnvio)+Substr(STR0102,16)+IntToHora(SubtHoras(dDataIni,cHoraIni,Date(),Time()))+CRLF+CRLF //"Foi transmitido 0/1 evento em "
		If lRestCall
			SmRestResponse( ' {"result": ' + SmTrimJson(cRetorno) + '}')
		Endif
	Else
		cRetorno := STR0103+CRLF+CRLF //"Houve erro durante a transmissão para o Totvs Services SPED."
		cRetorno += cErro
	EndIf
	// Retorno do REST
	lRet := lRetorno
Else
	If lRestCall
		lRet := .F.
		Help(2,"SPED",STR0099,"") 
	Else
		Aviso("SPED",STR0099,{"OK"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	Endif	
Endif

Return(cRetorno)

/*/{Protheus} SpedCCeXml
Função que monta o Xml da Carta de Correcao para envio

@author Sergio S. Fuzinaka
@since 05.08.2011
@version 1.00 

@param	aNfe, array, nfe
@param cTextCCe, character, texto da CCe

/*/
Static Function SpedCCeXml(aNfe,cTextCCe)

Local aCadFil		:= FWFilManut( cFilAnt )							//Array com dados da filial.
Local cXml			:= ""
Local aUf			:= {}
Local cCnpj			:= AllTrim(aCadFil[3][1][4])						//CNPJ 
Local cData			:= Dtos(Date())
Local cHora			:= Time()
Local cDhEvento		:= ""
Local cCodOrgao		:= ""
Local cAmbiente		:= "2"
Local cVerLayout	:= "1.00"
Local cVerLayEven	:= "1.00"
Local cVerEven		:= "1.00"
Local cVerCCe 		:= "1.00"
Local cHrVerao		:= "2"
Local cHorario		:= "2"
Local cIdEnt		:= ""
Local cURL 			:= PadR(GetmV("MV_SPEDURL"),250)
Local cUTC			:= "03:00"	//Brasilia
Local nPosUf		:= 0
Local cTpEvento		:= "110110" 
Local cChvNfe		:= aNfe[1]
Local cSeqEven		:= "01"
Local nLote			:= 1
Local cIdEvento		:= ""
Local cUF			:= Upper(Left(LTrim(aCadFil[3][1][8]),2))                                
Local cHrVerao2	:= GetMV("MV_HRVERAO") 

cCnpj := strtran(cCnpj, ".", "")
cCnpj := strtran(cCnpj, "-", "")
cCnpj := strtran(cCnpj, "/", "")

If HrVerao() .And. cHrVerao2 == "1"
	cHrVerao := "1"
EndIf

If IsReady()

	// Obtem o codigo da entidade
	cIdEnt := GetIdEnt()
	
	// Obtem o ambiente de configuracao
	oWS:=WsSpedCfgNfe():New()
	oWS:cUSERTOKEN 	  	:= "TOTVS"
	oWS:cID_ENT    		:= cIdEnt
	oWS:nAMBIENTECCE	:= 0	// Atribuicao de '0', efetua a consulta do metodo
	oWS:cVERCCELAYOUT	:= ""
	oWS:cVERCCELAYEVEN	:= ""
	oWS:cVERCCEEVEN		:= ""	
	oWS:cVERCCE			:= ""
	oWS:cHORAVERAOCCE	:= ""
	oWS:cHORARIOCCE		:= ""
	oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
	lOk:=oWS:CfgCCe()

	If lOk
		cAmbiente	:= Left(oWs:oWsCfgCCeResult:cAmbiente,1)
		cVerLayout	:= oWs:oWsCfgCCeResult:cVerCCeLayout
		cVerLayEven	:= oWs:oWsCfgCCeResult:cVerCCeLayEven
		cVerEven	:= oWs:oWsCfgCCeResult:cVerCCeEven
		cVerCCe		:= oWs:oWsCfgCCeResult:cVerCCe
		cHrVerao 	:= Left(oWS:oWsCfgCCeResult:cHoraVeraoCCe,1)
		cHorario 	:= Left(oWS:oWsCfgCCeResult:cHorarioCCe,1) 

		Default cAmbiente	:= "2"
		Default cVerLayout	:= "1.00"
		Default cVerLayEven	:= "1.00"
		Default cVerEven	:= "1.00"
		Default cVerCCe 	:= "1.00"
		Default cHrVerao	:= "2"
		Default cHorario	:= "2"
		
	Endif
	
	// Obtem o numero sequencial do evento
	If lOk
		oWS:= WSNFeSBRA():New()
		oWS:cUSERTOKEN	:= "TOTVS"
		oWS:cID_ENT		:= cIdEnt 
		oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
		oWS:cCHVNFE		:= cChvNfe
		lOk:=oWS:NFERETORNASEQEVENTO()
		
		If lOk
			cSeqEven := StrZero(oWs:nNfeRetornaSeqEventoResult,2)
		Endif
	Endif
	
	If lOk

		// Montagem do ID do evento
		cIdEvento := "ID"+cTpEvento+cChvNfe+cSeqEven

		// Tratamento da numeracao do lote
		nLote := ( GetMv("MV_LOTEVEN") + 1 )
		If !PutMv("MV_LOTEVEN",nLote)
			SX6->(RecLock("SX6",.T.))
			SX6->X6_FIL     := xFilial( "SX6" )
			SX6->X6_VAR     := "MV_LOTEVEN"
			SX6->X6_TIPO    := "N"
			SX6->X6_DESCRIC := "Lote do Evento"
			SX6->(MsUnLock())
			PutMv("MV_LOTEVEN",nLote)
		EndIf

		// Tabela do IBGE
		aUf := SpedTabIBGE()

		// Codigo do Orgao
		nPosUf := aScan(aUf,{|x| Upper(x[1]) == cUF})
		If nPosUf > 0
			cCodOrgao := aUf[nPosUf][4]
		Endif

		// Data e Hora do Evento - Formato: 2011-07-27T14:17:00-03:00 (UTC)
		If cHrVerao == "1"			//1-Sim ### 2-Nao
			If cHorario == "1"		//Fernando de Noronha
				cUtc := "01:00"
			ElseIf cHorario == "2"	//Brasilia
				cUtc := "02:00"
			Else
				cUtc := "03:00"		//Manaus
			Endif
		Else
			If cHorario == "1"		//Fernando de Noronha
				cUtc := "02:00"
			ElseIf cHorario == "2"	//Brasilia
				cUtc := "03:00"
			Else
				cUtc := "04:00"		//Manaus
			Endif
		Endif
		cDHEvento 	:= Substr(cData,1,4)+"-"+Substr(cData,5,2)+"-"+Substr(cData,7,2)
		cDHEvento 	+= "T"
		cDHEvento 	+= cHora
		cDHEvento 	+= "-"
		cDHEvento	+= cUtc

		// Tratamento do Texto para correcao da carta
		cTextCCe := Alltrim(cTextCCe)
		cTextCCe := StrTran(cTextCCe,Chr(10),"")
		cTextCCe := StrTran(cTextCCe,Chr(13),"")
		If Len(cTextCCe) > 1000
			cTextCCe := Left(cTextCCe,1000)
		Endif
		
		// Montagem do Xml
		cXml := "<envEvento>"

			// Versao do layout
			cXml +=	"<versao>"
			cXml += cVerLayout
			cXml += "</versao>"

			// Lote do evento
			cXml +=	"<idLote>"
			cXml += cValToChar(nLote)
			cXml += "</idLote>"

			cXml +=	"<evento>"

				// Versao do layout do evento
				cXml +=	"<versao>"
				cXml += cVerLayEven
				cXml += "</versao>"

				cXml += "<infEvento>"

					// ID+Tipo evento+Chave Nfe+Sequencia do evento
					cXml += "<Id>"
					cXml += cIdEvento
					cXml += "</Id>"

					// Codigo do Orgao - Tabela IBGE
					cXml += "<cOrgao>"
					cXml += cCodOrgao
					cXml += "</cOrgao>"
	
					// Ambiente: 1-Producao ### 2-Homologacao
					cXml += "<tpAmb>"
					cXml += cAmbiente
					cXml += "</tpAmb>"
	
					cXml += "<CNPJ>"
					cXml += cCnpj
					cXml += "</CNPJ>"
						
					// Chave da Nf-e
					cXml += "<chNFe>"
					cXml += cChvNfe
					cXml += "</chNFe>"

					cXml += "<dhEvento>"
					cXml += cDHEvento
					cXml += "</dhEvento>"

					// Tipo do Evento - 110110 - Carta de Correcao Eletronica
					cXml += "<tpEvento>"
					cXml += cTpEvento
					cXml += "</tpEvento>"

					// Sequencia do evento
					cXml += "<nSeqEvento>"
					cXml += cValToChar(Val(cSeqEven))
					cXml += "</nSeqEvento>"
			
					// Versao do evento
					cXml += "<verEvento>"
					cXml += cVerEven
					cXml += "</verEvento>"

					cXml += "<detEvento>"
			
						// Versao da carta de correcao
						cXml += "<versao>"
						cXml += cVerCCe
						cXml += "</versao>"
					
						// Descricao do evento - texto fixo
						cXml += "<descEvento>"
						cXml += "Carta de Correcao"
						cXml += "</descEvento>"
					
						// Texto livre de correcao da carta
						cXml += "<xCorrecao>"
						cXml += cTextCCe
						cXml += "</xCorrecao>"
					
						// Condicoes de uso da carta de correcao - texto fixo
						cXml += "<xCondUso>"
						cXml += "A Carta de Correcao e disciplinada pelo paragrafo 1o-A do art. 7o do Convenio S/N, de 15 de dezembro de 1970 e pode ser utilizada para regularizacao de erro ocorrido na emissao de documento fiscal, desde que o erro nao esteja relacionado com: I - as variaveis que determinam o valor do imposto tais como: base de calculo, aliquota, diferenca de preco, quantidade, valor da operacao ou da prestacao; II - a correcao de dados cadastrais que implique mudanca do remetente ou do destinatario; III - a data de emissao ou de saida."
						cXml += "</xCondUso>"
					
					cXml += "</detEvento>"

				cXml += "</infEvento>"

			cXml += "</evento>"

		cXml += "</envEvento>"
		
	Else
	
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
		
	Endif

Else

	Aviso("SPED",STR0099,{"OK"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"

EndIF

Return cXml

/*/{Protheus.doc} SpedCCeMnt
Função que monitora os eventos da carta de correcao

@author Sergio S. Fuzinaka
@since 05.08.2011
@version 1.00 

@param cAlias, character, alias da mbrowse
@param nReg, integer, ()
@param nOpc, integer, ()

/*/
Function SpedCCeMnt(cAlias,nReg,nOpc)

Local lRestCall  := !Empty(SmRestContent())  
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())  
Local cIdEnt	:= ""
Local aListBox 	:= {}
Local cIdEvento	:= IIF (!lRestCall, IIF(cAlias == "SF2",(cAlias)->F2_IDCCE,(cAlias)->F1_IDCCE), "")
Local cDocNfe	:= IIF (!lRestCall, IIF(cAlias == "SF2",(cAlias)->F2_DOC,(cAlias)->F1_DOC), "")
Local cSerieDoc := IIF (!lRestCall, IIF(cAlias == "SF2",(cAlias)->F2_SERIE,(cAlias)->F1_SERIE), "")
Local cEstDoc	:= IIF (!lRestCall, IIF(cAlias == "SF2",(cAlias)->F2_EST,(cAlias)->F1_EST),"")
Local dEmissao	:= IIF (!lRestCall, DtoC(IIF(cAlias == "SF2",(cAlias)->F2_EMISSAO,(cAlias)->F1_EMISSAO)),"")
Local oWS
Local oDlg
Local oListBox
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4     
Local cQuery     := ""
Local cPrefix    := ""
Local cArq       := ""
Local cSerie     := ""
Local cNotaIni   := ""
Local cNotaFim   := ""
Local aParam     := {}
Local nReg   
Local lRet       := .T.

If !lRestCall
	nReg:=(cAlias)->(Recno())
	
	DEFINE FONT oBold BOLD
EndIf
If lRestCall
	// Monta aParam baseado no Json de entrada
	cSerie   := Padr(oDados[#"serie"], 3)
	cNotaIni := oDados[#"iniInvoice"]
	cNotaFim := oDados[#"endInvoice"] 
	cTipoNf  := oDados[#"serie"]
	loutflow := ValType(oDados[#"outflow"]) == "U" .Or. oDados[#"outflow"]
	lInflow  := !Empty(oDados[#"inflow"])
	
	Iif(lOutFlow, cArq:= "SF2", cArq:= "SF1")
	
	cPrefix   := FPrefix(cArq)
	
	cQuery := "SELECT * FROM " + cArq + " WHERE " + SmSubRegFil(cArq, xFilial(cArq))
	cQuery += " AND " + cPrefix + "_SERIE = " + Any2DBStr(cSerie)
	cQuery += " AND " + cPrefix + "_DOC >= " + Any2DBStr(cNotaIni)
	cQuery += " AND " + cPrefix + "_DOC <= " + Any2DBStr(cNotaFim)
	
	SmSQLExec(cQuery, cArq)
	
	If !SmHasResult()
		dbCloseArea()
		SmHelp(2, "Invoice", "Não há notas com as numerações informadas", "")
		Return .F.
	Else
		While !Eof() 
			aAdd(aParam, {SmField(cPrefix + "_IDCCE"),;	//1
						SmField(cPrefix + "_DOC"),;			//2
						SmField(cPrefix + "_SERIE"),;		//3
						SmField(cPrefix + "_EST"),;			//4
						SmField(cPrefix + "_EMISSAO"),;		//5
						SmField(cPrefix + "_PESSOA"),;		//6
						R_E_C_N_O_})							//7
			dbSkip()
		EndDo
		dbCloseArea()
	EndIf
	
EndIf
// Verifica se a entidade foi configurada
If IsReady(,,lRestCall,lRestCall) 

	cIdEnt := GetIdEnt()

	If !Empty(cIdEnt) .And. (!Empty(cIdEvento) .Or. lRestCall)
		If lRestCall		
				
			SmRestResponse('{"invoices":[')		
			aListBox := SpedWsCCeMnt(cIdEvento,nReg,cArq,aParam, lRestCall)
			
		ElseIf !lRestCall
		
		aListBox := SpedWsCCeMnt(cIdEvento,nReg,cAlias,aParam, lRestCall)
			
			If !Empty(aListBox)
		
				DEFINE MSDIALOG oDlg TITLE "SPED - CCe" From 10,10 TO 450,1012 OF oMainWnd PIXEL
	
				@015,010 SAY	"Número"	PIXEL OF oDlg FONT oBold	//Numero
				@015,036 SAY	cDocNfe						PIXEL OF  oDlg				
				@015,074 SAY	"Série"	PIXEL OF oDlg FONT oBold	//Série
				@015,093 SAY	cSerieDoc					PIXEL OF oDlg				
				@015,118 SAY	"UF Orígem "	PIXEL OF oDlg FONT oBold	//UF
				@015,151 SAY	cEstDoc			PIXEL OF oDlg				
				@015,180 SAY	"Emissão"	PIXEL OF oDlg FONT oBold	//Dt. Emissao
				@015,213 SAY	dEmissao					PIXEL OF oDlg					
	
				@030,010 LISTBOX oListBox 	FIELDS HEADER "","Protocolo","ID Evento","Ambiente","Status do Evento","Retorno da Transmissão" SIZE 480,150 PIXEL OF oDlg
	
		        oListBox:SetArray(aListBox)
		        oListBox:bLine:={||	{aListBox[oListBox:nAt][01],;
		        						aListBox[oListBox:nAt][02],;
		        						aListBox[oListBox:nAt][03],;
		        						aListBox[oListBox:nAt][04],;
		        						aListBox[oListBox:nAt][05],;
										aListBox[oListBox:nAt][06]}}
	
				@ 200,400 BUTTON oBtn1 PROMPT "Refresh"	ACTION (aListBox := SpedWsCCeMnt(cIdEvento,nReg,cAlias),oListBox:nAt := 1,IIF(Empty(aListBox),oDlg:End(),oListBox:Refresh())) OF oDlg PIXEL SIZE 035,011 //"Refresh"
				@ 200,455 BUTTON oBtn2 PROMPT "Sair"	ACTION oDlg:End() OF oDlg PIXEL SIZE 035,011 //"OK"
	
				ACTIVATE MSDIALOG oDLg CENTERED
					
			EndIf
		EndIf
	EndIf

Else

	Aviso("SPED",STR0099,{"OK"},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"

EndIf

If lRestCall
	SmRestResponse(']}')
Endif

Return lRet

/*/{Protheus} SpedWsCCeMnt
Função que executa os webservices de consulta da CC-e

@author Sergio S. Fuzinaka
@since 05.08.2011
@version 1.00 

@param cIdEvento, character, ()
@param nReg, integer, ()
@param cAlias, character, alias da mbrowse

/*/
Static Function SpedWsCCeMnt(cIdEvento,nReg,cAlias, aParam, lRestCall)

Local oWS        := Nil
Local oOk        := LoadBitMap(GetResources(), "ENABLE")
Local oNo        := LoadBitMap(GetResources(), "DISABLE")
Local aListBox   := {}
Local nLote      := 0
Local cAmbiente  := ""
Local cProtocolo := ""
Local cURL       := PadR(GetMv("MV_SPEDURL"),250)
Local lOk        := .T.
Local cIdEnt     := GetIdEnt()
Local nStatPos   := 0
Local cStatus	   := ""
Local cStatRetEnv:= ""
Local cStatRetEven:= ""
Local cStatRet   := ""
Local nX
Local cJson      := ""
Local aStatus    := {	{1,"1-Evento recebido"},;
							{2,"2-Evento assinado"},;
							{3,"3-Evento com falha no schema XML"},;
							{4,"4-Evento transmitido"},;
							{5,"5-Evento com problemas"},;
							{6,"6-Evento vinculado"	} }

Default cIdEvento  := ""

Private oXmlCCe, oDados

If IsReady(,,lRestCall,lRestCall)

	// Executa o metodo NfeRetornaEvento()
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN	:= "TOTVS"
	oWS:cID_ENT		:= cIdEnt 
	oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
	If lRestCall
		For nX:= 1 to Len(aParam)
			cNota   := aParam[nX][2]
			cSerie  := aParam[nX][3]
			cPessoa := aParam[nX][6]
			
			oWS:cID_EVENTO	:= aParam[nX][1]
			lOk:=oWS:NFERETORNAEVENTO()
			
			If lOk
			
				// Tratamento do retorno do evento
				If ValType(oWS:oWsNfeRetornaEventoResult) <> "U" .And. ValType(oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento) <> "U"
					
					oDados := oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento[1]
			
					If ( nStatPos := aScan(aStatus,{ |x| x[1] == oDados:nStatus}) ) > 0
						cStatus := aStatus[nStatPos][2]
					Endif
					
					nLote 		:= oDados:nLote
					//cAmbiente	:= IIf(oDados:nAmbiente == 1,STR0069,STR0108)		//1-Producao ### 2-Homologacao
					cAmbiente	:= IIf(oDados:nAmbiente == 1,STR0069,STR0070)		//1-Producao ### 2-Homologacao
								
					If oDados:nStatus > 2
		
						// Retorno da transmissao
						cStatRetEnv := cValToChar(oDados:nCStat)+" - "+Alltrim(oDados:cXMotivo)
		
						// Retorno do processamento do evento
						If oDados:nCStatEven > 0
							cStatRetEven := cValToChar(oDados:nCStatEven)+" - "+Alltrim(oDados:cXMotivoEven)
		
							// Evento registrado e vinculado a NF-e					
							If oDados:nCStatEven == 135
								nReg:= aParam[nX][7]
								cProtocolo := StrZero(oDados:nProt,15)
								SpedAtuNfe(2,nReg,,cAlias)
							Endif
						Endif
		
					Else
						cXmlRet := ""
					Endif
					
					If Empty(cStatRetEven)
						cStatRet := cStatRetEnv
					Else
						cStatRet := cStatRetEven
					Endif
					If cStatus == "6-Evento vinculado" //Aceito
						cStatus:= "1"
					ElseIF cStatus $ "Evento recebido|2-Evento assinado|4-Evento transmitido" //Pendente
						cStatus:= "2"
					Else //Rejeitado
						cStatus:= "3"
					EndIf		
										
					cJson := '{"id":"' + Encode64(cNota + "," + cSerie + "," + cPessoa)+'",'
					cJson += '"type":3,'
					cJson += '"serie":'  + SmTrimJson(cSerie) + ','
					cJson += '"invoice":' + SmTrimJson(cNota) + ',' 
					cJson += '"environment":' + SmTrimJson(cAmbiente) + ',' 
					cJson += '"modality": "",' 
					cJson += '"protocol":'  + SmTrimJson(cProtocolo) + ',' 
					cJson += '"recomendation": "" ,'
					cJson += '"messages":"{' + cStatRet + '}",'
					cJson += '"status":' + SmTrimJson(cStatus) + ','
					cJson += '"schema": "Id do evento: ' + oDados:cId_Evento + '"}'
						
					If nX < Len(aParam)
						cJson += ","
					EndIf
						
					AADD( aListBox, {	IIf(Empty(cProtocolo),oNo,oOk),;
										cProtocolo,;
										oDados:cId_Evento,;
										cAmbiente,;		//[04] 1-Producao ### 2-Homologacao
										cStatus,;		//[05] Status do evento
										cStatRet})		//[06] Status retorno da transmissao
										
				Endif
			
			    If Empty(aListBox)
			    	Aviso("SPED",STR0107,{"OK"})
			    EndIf  
			    SmRestResponse(cJson, .F.)
			EndIf
		Next nX  
	Else
		oWS:cID_EVENTO	:= cIdEvento
		lOk:=oWS:NFERETORNAEVENTO()
		
		If lOk
		
			// Tratamento do retorno do evento
			If ValType(oWS:oWsNfeRetornaEventoResult) <> "U" .And. ValType(oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento) <> "U"
				
				oDados := oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento[1]
		
				If ( nStatPos := aScan(aStatus,{ |x| x[1] == oDados:nStatus}) ) > 0
					cStatus := aStatus[nStatPos][2]
				Endif
				
				nLote 		:= oDados:nLote
	//			cAmbiente	:= IIf(oDados:nAmbiente == 1,STR0069,STR0108)		//1-Producao ### 2-Homologacao
				cAmbiente	:= IIf(oDados:nAmbiente == 1,STR0069,STR0070)		//1-Producao ### 2-Homologacao
							
				If oDados:nStatus > 2
	
					// Retorno da transmissao
					cStatRetEnv := cValToChar(oDados:nCStat)+" - "+Alltrim(oDados:cXMotivo)
	
					// Retorno do processamento do evento
					If oDados:nCStatEven > 0
						cStatRetEven := cValToChar(oDados:nCStatEven)+" - "+Alltrim(oDados:cXMotivoEven)
	
						// Evento registrado e vinculado a NF-e					
						If oDados:nCStatEven == 135
							cProtocolo := StrZero(oDados:nProt,15)
							SpedAtuNfe(2,nReg,,cAlias)
						Endif
					Endif
	
				Else
					cXmlRet := ""
				Endif
				
				If Empty(cStatRetEven)
					cStatRet := cStatRetEnv
				Else
					cStatRet := cStatRetEven
				Endif
		
				AADD( aListBox, {	IIf(Empty(cProtocolo),oNo,oOk),;
									cProtocolo,;
									oDados:cId_Evento,;
									cAmbiente,;		//[04] 1-Producao ### 2-Homologacao
									cStatus,;		//[05] Status do evento
									cStatRet})		//[06] Status retorno da transmissao
									
			Endif
		
		    If Empty(aListBox)
		    	Aviso("SPED",STR0107,{"OK"})
		    EndIf    
				
		Else
		
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
		
		EndIf
	EndIf
Else
	
	Aviso("SPED",STR0099,{"OK"},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	
EndIf

Return(aListBox)


/*/{Protheus.doc} HoraVerao
Função que calcula o dia do horário de verão

@nMes: 10 para outubro, 2 para fevereiro
@author Helena Ayumi Amano
@since 27.10.2014
@version 1.00 

/*/

Function HoraVerao(nMes)
Local nHoraVerao := 0
Local nDia
Local nX
Local lExcHrVer := ExcHrVer()

For nX:= 1 To 28
If Dow(CTOD(STR(nX) + "/" + STR(nMes) + "/" + STR(Year(Date())))) == 1
	nHoraVerao := nHoraVerao + 1 
	If nHoraVerao == 3
		nDia := nX
	//Caso o carnaval aconteça no terceiro domingo de fevereiro,
	//o termino do horário de verão passa para o quarto domingo
	ElseIf nHoraVerao == 4 .And. lExcHrVer .And. nMes == 2
		nDia := nX
	EndIf		
EndIf
Next nX

Return CTOD(STR(nDia) + "/" + STR(nMes) + "/" + STR(Year(Date()))) 

/*/{Protheus.doc} HoraVerao
Função que retorna se a data atual está no horário de verão

@author Helena Ayumi Amano
@since 27.10.2014
@version 1.00 

/*/

Function HrVerao()
Local lRet := .F.
If Between(Date(), CTOD("01/01/" + STR(Year(Date()))), HoraVerao(2)) .Or. Between(Date(), HoraVerao(10), CTOD("31/12/" + STR(Year(Date()))))
	lRet := .T.
EndIf
Return lRet


/*/{Protheus.doc} SpedCCePar
Função que parametriza o Protheus para a Carta de Correcao Eletronica

@author Sergio S. Fuzinaka
@since 03.08.2011
@version 1.00 

/*/
Function SpedCCePar()

Local oWs
Local aPerg  	:= {}
Local aParam 	:= {"","","","","","",""}

Local aCombo1	:= {}	//Ambiente
Local aCombo2	:= {}	//Versao do leiaute
Local aCombo3	:= {}	//Versao do leiaute do evento
Local aCombo4	:= {}	//Versao do evento
Local aCombo5	:= {}	//Versao da carta de correcao
Local aCombo6	:= {}	//Horario de verao: 1-Sim###2-Nao
Local aCombo7	:= {}	//Horario: 1-Fernando de Noronha###2-Brasilia###3-Manaus

Local cCombo1	:= STR0083	//"2-Homologacao"
Local cCombo2	:= "1.00"
Local cCombo3	:= "1.00"
Local cCombo4	:= "1.00"
Local cCombo5	:= "1.00"
Local cCombo6	:= "2"
Local cCombo7	:= "2"

Local cIdEnt 	:= ""
Local cURL   	:= PadR(GetMv("MV_SPEDURL"),250)
Local nTempo 	:= 0
Local cParCCePar:= "SPEDCCEPAR"	
Local nX
Local aParamAtu	:= Array(Len(aPergCCe))
Local cHrVerao	:= GetMV("MV_HRVERAO")

If HrVerao() .And. cHrVerao == "1"
	cCombo6 := "1"
EndIf
	
// Ambiente
AADD(aCombo1,STR0108)	//"1-Producao"
AADD(aCombo1,STR0083)	//"2-Homologacao"

// Versao do leiaute
AADD(aCombo2,"1.00")
AADD(aCombo2,"")

// Versao do leiaute do evento
AADD(aCombo3,"1.00")
AADD(aCombo3,"")

// Versao do evento
AADD(aCombo4,"1.00")
AADD(aCombo4,"")

// Versao da carta de correcao
AADD(aCombo5,"1.00")
AADD(aCombo5,"")

// Horario de verao
AADD(aCombo6,"1-Sim")
AADD(aCombo6,"2-Nao")

// Horario
AADD(aCombo7,"1-Fernando de Noronha")
AADD(aCombo7,"2-Brasilia")
AADD(aCombo7,"3-Manaus")

If IsReady()

	// Obtem o codigo da entidade
	cIdEnt := GetIdEnt()
	
	// Obtem o ambiente de configuracao
	oWS:=WsSpedCfgNfe():New()
	oWS:cUSERTOKEN 	  	:= "TOTVS"
	oWS:cID_ENT    		:= cIdEnt
	oWS:nAMBIENTECCE	:= 0
	oWS:cVERCCELAYOUT	:= "1.00"
	oWS:cVERCCELAYEVEN	:= "1.00"
	oWS:cVERCCEEVEN		:= "1.00"	
	oWS:cVERCCE			:= "1.00"
	oWS:cHORAVERAOCCE	:= "2-Nao"
	
	oWS:cHORARIOCCE		:= "2-Brasilia"
	oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
	lOk:=oWS:CfgCCe()

	If lOk
		// Ambiente
		If Valtype(oWS:oWsCfgCCeResult:cAmbiente) <> "U"
			cCombo1 := oWS:oWsCfgCCeResult:cAmbiente
		Else
			cCombo1 := STR0083	//"2-Homologacao"
		EndIf
		// Versao do leiaute
		If ValType(oWS:oWsCfgCCeResult:cVerCCeLayout) <> "U"
			cCombo2	:= oWS:oWsCfgCCeResult:cVerCCeLayout
		Else
			cCombo2	:= "1.00"			
		EndIF
		// Versao do leiaute do evento
		If ValType(oWS:oWsCfgCCeResult:cVerCCeLayEven) <> "U"
			cCombo3	:= oWS:oWsCfgCCeResult:cVerCCeLayEven
		Else
			cCombo3	:= "1.00"			
		EndIF
		// Versao do evento
		If ValType(oWS:oWsCfgCCeResult:cVerCCeEven) <> "U"
			cCombo4	:= oWS:oWsCfgCCeResult:cVerCCeEven
		Else
			cCombo4	:= "1.00"			
		EndIF
		// Versao da carta de correcao
		If ValType(oWS:oWsCfgCCeResult:cVerCCe) <> "U"
			cCombo5	:= oWS:oWsCfgCCeResult:cVerCCe
		Else
			cCombo5	:= "1.00"			
		EndIF
		// Horario de verao
		If ValType(oWS:oWsCfgCCeResult:cHoraVeraoCCe) <> "U"
			cCombo6	:= oWS:oWsCfgCCeResult:cHoraVeraoCCe
		Else
			cCombo6	:= "2-Nao"			
		EndIF
		// Horario
		If ValType(oWS:oWsCfgCCeResult:cHorarioCCe) <> "U"
			cCombo7	:= oWS:oWsCfgCCeResult:cHorarioCCe
		Else
			cCombo7	:= "2-Brasilia"
		EndIF
	EndIf 

	AADD(aPerg,{2,STR0027,cCombo1,aCombo1,120,".T.",.T.,".T."}) //"Ambiente"
	AADD(aPerg,{2,STR0087,cCombo2,aCombo2,120,".T.",.T.,".T."}) //"Versao do leiaute"
	AADD(aPerg,{2,STR0088,cCombo3,aCombo3,120,".T.",.T.,".T."}) //"Versao do leiaute do evento"
	AADD(aPerg,{2,STR0089,cCombo4,aCombo4,120,".T.",.T.,".T."}) //"Versao do evento"	
	AADD(aPerg,{2,STR0090,cCombo5,aCombo5,120,".T.",.T.,".T."}) //"Versao da carta de correcao
	AADD(aPerg,{2,STR0091,cCombo6,aCombo6,120,".T.",.T.,".T."}) //"Horario de verao
	AADD(aPerg,{2,STR0092,cCombo7,aCombo7,120,".T.",.T.,".T."}) //"Horario
	
	For nX := 1 to Len(aPergCCe)
		aParamAtu[nX] := &("MV_PAR"+StrZero(nX,2))
	Next nX

	aParam := {cCombo1,cCombo2,cCombo3,cCombo4,cCombo5,cCombo6,cCombo7}

	If ParamBox(aPerg,"SPED - CCe",aParam,,,,,,,cParCCePar,.T.,.F.)
		oWS:=WsSpedCfgNfe():New()
		oWS:cUSERTOKEN		:= "TOTVS"
		oWS:cID_ENT			:= cIdEnt
		oWS:nAMBIENTECCE	:= Val(Substr(aParam[1],1,1))
		oWS:cVERCCELAYOUT	:= aParam[2]
		oWS:cVERCCELAYEVEN	:= aParam[3]
		oWS:cVERCCEEVEN		:= aParam[4]
		oWS:cVERCCE			:= aParam[5]
		oWS:cHORAVERAOCCE	:= Left(aParam[6],1)
		oWS:cHORARIOCCE		:= Left(aParam[7],1)
		oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"
		lOk:=oWS:CfgCCe()
		If lOk
			Aviso("Carta de Correcao","Configuração efetuada com sucesso",{"OK"},3)	//"Carta de Correcao","Configuração efetuada com sucesso"
		Else
			Aviso("Carta de Correcao","Houve um erro durante a configuracão",{"OK"},3)	//"Carta de Correcao","Houve um erro durante a configuracão"
		EndIf
		For nX := 1 to Len(aParamAtu)
			&("MV_PAR"+StrZero(nX,2)):=aParamAtu[nX]
		Next nX
	EndIF

Else

	Aviso("SPED",STR0099,{"OK"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"

EndIF

Return

/*/{Protheus.doc} SpedAtuNfe
Função que atualiza a tabela SF2 e SF1 com o ID do evento

@author Sergio S. Fuzinaka
@since 04.08.2011
@version 1.00

@param nOpc, integer, ()
@param nRecno, integer, ()
@param cIdCCe, character, id da CCe
@param cAlias, character, alias do mbrowse

/*/
Static Function SpedAtuNfe(nOpc,nRecno,cIdCCe,cAlias)

Default nOpc 	:= 1
Default cIdCCe	:= IIF (cAlias == "SF2",SF2->F2_IDCCE,SF1->F1_IDCCE)

If cAlias == "SF2"
	SF2->(dbGoTo(nRecno))
	SF2->(RecLock("SF2",.F.))
	If nOpc == 1				// Grava o ID da CCe
		SF2->F2_IDCCE := cIdCCe
	Else
		SF2->F2_EVENFLG	:= "1"	// Grava o flag de vinculo
	Endif
	SF2->(MsUnlock())    
Else
	SF1->(dbGoTo(nRecno))
	SF1->(RecLock("SF1",.F.))
	If nOpc == 1				// Grava o ID da CCe
		SF1->F1_IDCCE := cIdCCe
	Else
		SF1->F1_EVENFLG	:= "1"	// Grava o flag de vinculo
	Endif
	SF1->(MsUnlock())
EndIf

Return

/*/{Protheus.doc} SpedCCeTexto
Função que valida o tamanho minimo do texto

@author Sergio S. Fuzinaka
@since 04.08.2011
@version 1.00

@param	cTexto, character, texto da cce

/*/
Function SpedCCeTexto(cTexto)

Local lRet:=.T.
// Tratamento do Texto para correcao da carta
cTexto := Alltrim(cTexto)
cTexto := StrTran(cTexto,Chr(10),"")
cTexto := StrTran(cTexto,Chr(13),"")


If Len(cTexto) > 1000
	cTexto := Left(cTexto,1000)
Endif

If Len(cTexto) < 15
	Aviso("SPED","Texto com minímo de 15 caracteres"	,{"OK"},3) //"Texto com minímo de 15 caracteres"	
	lRet:=.F.
Endif

Return lRet

/*/{Protheus.doc} SpedCCeLeg
Função que demonstra a legenda das cores da mbrowse

@author Sergio S. Fuzinaka
@since 04.08.2011
@version 1.00

/*/
Function SpedCCeLeg()

Local aLegenda := {}

AADD(aLegenda, {"ENABLE"	,"NF vinculada"}) //"NF vinculada"
AADD(aLegenda, {"BR_CINZA"	,"NF nao vinculada"}) //"NF nao vinculada"

BrwLegenda(cCadastro,"Legenda",aLegenda) //"Legenda"

Return

/*/{Protheus.doc} SpedTabIBGE
Função que retorna a tabela do IBGE

@author Sergio S. Fuzinaka
@since 09.08.2011
@version 1.00 

/*/
Function SpedTabIBGE()

Local aUf 	:= {}

AADD(aUf,{"RO", "Rondonia"				, "Rondônia"			, "11"})
AADD(aUf,{"AC", "Acre"					, "Acre"				, "12"})
AADD(aUf,{"AM", "Amazonas"				, "Amazonas"			, "13"})
AADD(aUf,{"RR", "Roraima"				, "Rorâima"				, "14"})
AADD(aUf,{"PA", "Para"					, "Pará"				, "15"})
AADD(aUf,{"AP", "Amapa"					, "Amapá"				, "16"})
AADD(aUf,{"TO", "Tocantis"				, "Tocantis"			, "17"})
AADD(aUf,{"MA", "Maranhao"				, "Maranhão"			, "21"})
AADD(aUf,{"PI", "Piaui"					, "Piauí"				, "22"})
AADD(aUf,{"CE", "Ceara"					, "Ceará"				, "23"})
AADD(aUf,{"RN", "Rio Grande do Norte"	, "Rio Grande do Norte"	, "24"})
AADD(aUf,{"PB", "Paraiba"				, "Paraíba"				, "25"})
AADD(aUf,{"PE", "Pernambuco"			, "Pernambuco"			, "26"})
AADD(aUf,{"AL", "Alagoas"				, "Alagoas"				, "27"})
AADD(aUf,{"MG", "Minas Gerais"			, "Minas Gerais"		, "31"})
AADD(aUf,{"ES", "Espirito Santo"		, "Espírito Santo"		, "32"})
AADD(aUf,{"RJ", "Rio de Janeiro"		, "Rio de Janeiro"		, "33"})
AADD(aUf,{"SP", "Sao Paulo"				, "São Paulo"			, "35"})
AADD(aUf,{"PR", "Parana"				, "Paraná"				, "41"})
AADD(aUf,{"SC", "Santa Catarina"		, "Santa Catarina"		, "42"})
AADD(aUf,{"RS", "Rio Grande do Sul"		, "Rio Grande do Sul"	, "43"})
AADD(aUf,{"MS", "Mato Grosso do Sul"	, "Mato Grosso do Sul"	, "50"})
AADD(aUf,{"MT", "Mato Grosso"			, "Mato Grosso"			, "51"})
AADD(aUf,{"GO", "Goias"					, "Goiás"				, "52"})
AADD(aUf,{"DF", "Distrito Federal"		, "Distrito Federal"	, "53"})
AADD(aUf,{"SE", "Sergipe"				, "Sergipe"				, "28"})
AADD(aUf,{"BA", "Bahia"					, "Bahia"				, "29"})
AADD(aUf,{"EX", "Exterior"				, "Exterior"			, "99"})

aUf := Asort(aUf,,,{|x,y| x[1] < y[1]})

Return aUf

/*/{Protheus.doc} SpedConsCad
Função que monta a tela para realizar a consulta do contribuinte na SEFAZ

@author  David Moraes
@since 04/10/2012
@version 1.0 	
/*/
Function SpedConsCad()  
Local cIE        := Space(14)
Local cUF		   := Space(2)

Local oDlgKey, oBtnOut, oBtnCon

If IsReady()  

	DEFINE FONT oFont BOLD

	DEFINE MSDIALOG oDlgKey TITLE STR0219 FROM 0,0 TO 140,305 PIXEL OF GetWndDefault()						//"Consulta Contribuinte"

	@ 008,008 SAY STR0113 PIXEL FONT oFont OF oDlgKey															//"Informe os dados para a consulta"

	@ 023,010 SAY STR0114 PIXEL OF oDlgKey																			//"Estado:"
	@ 021,030 MSGET oGetUF VAR cUF OF oDlgKey SIZE 020, 009 PICTURE "@!" PIXEL F3 "12" VALID {|| If(Empty(cUF),(MsgInfo(STR0218),.F.),.T.) } //"Preencha o campo 'Estado'!"

	FstLookUp("SA8", cUf, oGetUF)

	@ 037,010 SAY STR0115 PIXEL OF oDlgKey																			//"IE:"
	@ 035,018 MSGET	oGetIE VAR cIE OF oDlgKey SIZE 040, 009 PIXEL VALID {|| If(Empty(cIE),(MsgInfo(STR0116),.F.),.T.) }				 //"Preencha o campo 'IE'!"

	@ 057,107 BUTTON	oBtnCon PROMPT STR0217 SIZE 38,11 PIXEL ACTION (ConsCad(cIE,cUF),oDlgKey:End() ) OF oDlgKey		//"Consultar"

	ACTIVATE DIALOG	oDlgKey CENTERED	 

Else
	Aviso("SPED",STR0220,{STR0221},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

Return

/*/{Protheus.doc} ConsCad
Funcao realiza a consulta do contribuinte junto a SEFAZ.

@author  David Moraes
@since 04/10/2012
@version 1.0 

@param cIE, character, Inscrição Estadual
@param cUF, character, Unidade Federativa (Estado)
/*/
Static Function ConsCad(cIE,cUF)        

Local cURL       := PadR(GetMv("MV_SPEDURL"),250)
Local cIdEnt     := "" 
Local cRazSoci   := ""	
Local cRegApur   := ""
Local cCnpj      := ""
Local cCpf       := ""
Local cSituacao  := ""   
Local cPictCNPJ  := "" 

Local dIniAtiv   := Date()
Local dAtualiza  := Date()

Local nX         := {}

Private oWS

cIdEnt := GetIdEnt()

oWs:= WsNFeSBra() :New()
oWs:cUserToken    := "TOTVS"
oWs:cID_ENT       := cIdEnt
oWs:cUF           := cUF
oWs:cCNPJ         := ""
oWs:cCPF          := ""
oWs:cIE           := Alltrim(cIE)
oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"

If oWs:CONSULTACONTRIBUINTE()

	If Type("oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE") <> "U" 
		If ( Len(oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE) > 0 )
			nX := Len(oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE)

			If ValType(oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:dInicioAtividade) <> "U"			
				dIniAtiv  := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:dInicioAtividade
		   	Else
				dIniAtiv  := ""
			EndIf            
			cRazSoci  := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cRazaoSocial
			cRegApur  := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cRegimeApuracao
			cCnpj     := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cCNPJ
			cCpf      := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cCPF
		   	cIe       := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cIE
		   	cUf       := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cUF
			cSituacao := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:cSituacao	

		  	If ValType(oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:dUltimaSituacao) <> "U"
			  	dAtualiza := oWs:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[nX]:dUltimaSituacao           
			Else
				dAtualiza := ""
			EndIf

			If ( cSituacao == "1" )
				cSituacao := "1 - Habilitado"		//"1 - Habilitado"
			ElseIf ( cSituacao == "0" )
				cSituacao := "0 - Não Habilitado"	//"0 - Não Habilitado"
			EndIf 
			
 
			If ( !Empty(cCnpj) ) 
				cCnpj		:= cCnpj
				cPictCNPJ	:= "@R 99.999.999/9999-99"
			Else  
				cCnpj		:= cCPF
				cPictCNPJ	:= "@R 999.999.999-99"
			EndIf
			
			DEFINE FONT oFont BOLD
		
			DEFINE MSDIALOG oDlgKey TITLE STR0230 FROM 0,0 TO 200,355 PIXEL OF GetWndDefault()  //"Retorno do Consulta Contribuinte"
			
			@ 008,010 SAY STR0222	PIXEL FONT oFont OF oDlgKey		//"Início das Atividades:"
			@ 008,072 SAY If(Empty(dIniAtiv),"",DtoC(dIniAtiv))	 PIXEL OF oDlgKey
			@ 008,115 SAY STR0223	PIXEL FONT oFont OF oDlgKey		//"UF:"
			@ 008,124 SAY cUf		PIXEL OF oDlgKey
			@ 020,010 SAY STR0224	PIXEL FONT oFont OF oDlgKey		//"Razão Social:"
			@ 020,048 SAY cRazSoci	PIXEL OF oDlgKey		
			@ 032,010 SAY STR0225	PIXEL FONT oFont OF oDlgKey		//"CNPJ/CPF:"
			@ 032,040 SAY cCnpj		PIXEL PICTURE cPictCNPJ OF oDlgKey		
			@ 032,115 SAY STR0226	PIXEL FONT oFont OF oDlgKey		//"IE:"
			@ 032,123 SAY cIe		PIXEL OF oDlgKey		
			@ 044,010 SAY STR0227	PIXEL FONT oFont OF oDlgKey		//"Regime:"
			@ 044,035 SAY cRegApur	PIXEL OF oDlgKey		      	
			@ 056,010 SAY STR0228	PIXEL FONT oFont OF oDlgKey		//"Situação:"
			@ 056,038 SAY cSituacao	PIXEL OF oDlgKey             	
			@ 068,010 SAY STR0229	PIXEL FONT oFont OF oDlgKey		//"Atualizado em:"
  			@ 068,055 SAY If(Empty(dAtualiza),"",DtoC(dAtualiza))	 PIXEL OF oDlgKey
			
			@ 80,137 BUTTON oBtnCon PROMPT STR0221 SIZE 38,11 PIXEL ACTION oDlgKey:End()	//"Ok"
		
			ACTIVATE DIALOG oDlgKey CENTERED		  
		  
		EndIf
	EndIf	
Else
	Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0221},3)
EndIf
				
Return

/*/{Protheus} ExecWSRet
Executa um método validando seu retorno.

@param oWS, object, Objeto do serviço.
@param cMetodo, character, Nome do método a ser invocado.
		
@author		Raphael Augustos
@since		08/11/2012
@version	11
/*/
Static Function ExecWSRet( oWS, cMetodo )

Local bBloco	:= {||}

Local lRetorno	:= .F.    

Private oWS2 

DEFAULT oWS		:= NIL
DEFAULT cMetodo	:= ""

If ( ValType(oWS) <> "U" .And. !Empty(cMetodo) )

	oWS2 := oWS

	If ( Type("oWS2") <> "U" )
		bBloco 	:= &("{|| oWS2:"+cMetodo+"() }") 
		lRetorno:= eval(bBloco)
		
		If ( lRetorno == NIL )
			lRetorno := .F.			
		EndIf
		
	EndIf
	
EndIf

Return lRetorno

/*/{Protheus.doc} ExecWSRet
Obtém informações de autorização de uso do sistema.

@param cIdEnt, character, Código da entidade..
@param aIdNFe, array, Id das notas.
@param cModalidade, character, Modalidade da transmissão.
@param cModelo, character, Modelo da nota fiscal eletrônica.
		
@return		array, informações de autorização de uso da NFE

@author		Raphael Augustos
@since		20/11/2012
@version	1.00
/*/
Function GetXMLNFE(cIdEnt,aIdNFe,cModalidade,cModelo)

Local cURL       := PadR(GetMv("MV_SPEDURL"),250)
Local oWS
Local cRetorno   := ""
Local cProtocolo := ""
Local cRetDPEC   := ""
Local cProtDPEC  := ""
Local nX         := 0
Local nY         := 0
Local nL			 := 0
Local aRetorno   := {}
Local aResposta  := {}
Local aFalta     := {}
Local aExecute   := {}
Local nLenNFe
Local nLenWS
Local cDHRecbto  := ""
Local cDtHrRec   := ""
Local cDtHrRec1	 := ""
Local nDtHrRec1  := 0
Local lFlag      := .T.
Local dDtRecib	:=	CToD("")
Local aSF2		:= SF2->( GetArea() )
Local aSF1		:= SF1->( GetArea() )

Private oDHRecbto

Default cModelo:= "55"
If Empty(cModalidade)
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nModalidade:= 0
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	oWS:cModelo   := cModelo
	If oWS:CFGModalidade()
		cModalidade    := SubStr(oWS:cCfgModalidadeResult,1,1)
	Else
		cModalidade    := ""
	EndIf
EndIf
oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:oWSNFEID          := NFESBRA_NFES2():New()
oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
nLenNFe := Len(aIdNFe)
For nX := 1 To nLenNFe
	aadd(aRetorno,{"","",aIdNfe[nX][4]+aIdNfe[nX][5],"","","",CToD("")})
	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aIdNfe[nX][4]+aIdNfe[nX][5]
Next nX
oWS:nDIASPARAEXCLUSAO := 0
oWS:_URL := AllTrim(cURL)+"/NFeSBRA.apw"

If oWS:RETORNANOTASNX()
	If Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5) > 0
		For nX := 1 To Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5)
			cRetorno        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXML
			cProtocolo      := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CPROTOCOLO
			cDHRecbto  		:= oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXMLPROT
			If ValType(oWs:OWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:OWSDPEC)=="O"
				cRetDPEC        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CXML
				cProtDPEC       := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CPROTOCOLO
			EndIf
			//Tratamento para gravar a hora da transmissao da NFe
			If !Empty(cProtocolo)
				oDHRecbto		:= XmlParser(cDHRecbto,"","","")
				cDtHrRec		:= IIf(Type("oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT")<>"U",oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT,"")
				oDHRecbto		:= NIL
				nDtHrRec1		:= RAT("T",cDtHrRec)
				
				If nDtHrRec1 <> 0
					cDtHrRec1   :=	SubStr(cDtHrRec,nDtHrRec1+1)
					dDtRecib	:=	SToD(StrTran(SubStr(cDtHrRec,1,AT("T",cDtHrRec)-1),"-",""))
				EndIf
				dbSelectArea("SF2")
				dbSetOrder(1)
				If MsSeek(xFilial("SF2")+aIdNFe[nX][5]+aIdNFe[nX][4]+aIdNFe[nX][6]+aIdNFe[nX][7])
					If SF2->((FieldPos("F2_DAUTNFE"))<>0 .And. Empty(F2_DAUTNFE))
						RecLock("SF2")
						SF2->F2_DAUTNFE := dDtRecib
						SF2->F2_HAUTNFE := cDtHrRec1
						MsUnlock()
					EndIf
				EndIf
				dbSelectArea("SF1")
				dbSetOrder(1)
				If MsSeek(xFilial("SF1")+aIdNFe[nX][5]+aIdNFe[nX][4]+aIdNFe[nX][6]+aIdNFe[nX][7])
					If SF1->((FieldPos("F1_DAUTNFE"))<>0 .And. Empty(F1_DAUTNFE))
						RecLock("SF1")
						SF1->F1_DAUTNFE := dDtRecib
						SF1->F1_HAUTNFE := cDtHrRec1
						MsUnlock()
					EndIf
				EndIf
			EndIf
			nY := aScan(aIdNfe,{|x| x[4]+x[5] == SubStr(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:CID,1,Len(x[4]+x[5]))})
			If nY > 0
				aRetorno[nY][1] := cProtocolo
				aRetorno[nY][2] := cRetorno
				aRetorno[nY][4] := cRetDPEC
				aRetorno[nY][5] := cProtDPEC
				aRetorno[nY][6] := cDtHrRec1
				aRetorno[nY][7] := dDtRecib
				
				aadd(aResposta,aIdNfe[nY])
			EndIf
			cRetDPEC := ""
			cProtDPEC:= ""
		Next nX
		For nX := 1 To Len(aIdNfe)
			If aScan(aResposta,{|x| x[4] == aIdNfe[nX,04] .And. x[5] == aIdNfe[nX,05] })==0
				aadd(aFalta,aIdNfe[nX])
			EndIf
		Next nX
		If Len(aFalta)>0
			aExecute := GetXMLNFE(cIdEnt,aFalta,@cModalidade,cModelo)
		Else
			aExecute := {}
		EndIf
		For nX := 1 To Len(aExecute)
			nY := aScan(aRetorno,{|x| x[3] == aExecute[nX][03]})
			If nY == 0
				aadd(aRetorno,{aExecute[nX][01],aExecute[nX][02],aExecute[nX][03]})
			Else
				aRetorno[nY][01] := aExecute[nX][01]
				aRetorno[nY][02] := aExecute[nX][02]
			EndIf
		Next nX
	EndIf
Else
	Aviso("DANFE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
EndIf   

 IiF (!Empty(aSF1), RestArea(aSF1),)
 IiF (!Empty(aSF2), RestArea(aSF2),)

Return(aRetorno)

/*/{Protheus.doc} RetCodDene
Função que retorna os codigos de uso denegado 

@author Raphael Augusto
@since 20/11/2012
@version 1.00      

@Return	character, retorna os códigos de uso denegado da NFe/CTe

/*/
Function RetCodDene()

Local cString := "'110','301','205','302','303','304','305','306'"

Return cString

// clone da funcao SPEDNFEID -- SPED_FW02.PRX (TSS)
Function NfeIdSPED(cXML,cAttId)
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

/*/{Protheus} FiltraBrw
Função para filtro de Browse

@author Thiago Santos
@since 19/09/2013
@version 1.00      

/*/
Static Function FiltraBrw

If lFiltraBrw
	IF ValType(aIndArq) == "A"
		EndFilBrw(cTabTrb, aIndArq)
	EndIf
	aIndArq := {}
	FilBrowse(cTabTrb,@aIndArq,@cCondicao)
EndIf

Return

/*/{Protheus} GetLegenda
	Função para retorno das legendas de NFe
@author thiago.santos
@since 20/09/2013
@version 1.0

@param nType, integer, tipo da legenda 1 - TEXTO, COR. 2 - CODEBLOCK, COR. 3 - TEXTO DE CÓDIGO, COR.

/*/
Static Function GetLegenda(nType)
Local aLegenda := {}
Local cPref    := SubStr(Alias(), 2, 2)
Default nType := 0

If nType == 2
	aLegenda  :=	;
			{	;
				{&("{|| "+cPref+"_FIMP==' '}"),'DISABLE' } ;								//NF não transmitida //.AND. AllTrim(F2_ESPECIE)=='SPED'
			,	{&("{|| "+cPref+"_FIMP=='S'}"),'ENABLE'} ;									//NF Autorizada
			,	{&("{|| "+cPref+"_FIMP=='T'}"),'BR_AZUL'} ;									//NF Transmitida
			,	{&("{|| "+cPref+"_FIMP=='C' .And. "+cPref+"_STATUS == '2'}"),'BR_MARROM'} ;	//NF Cancelada
			,	{&("{|| "+cPref+"_FIMP=='C' .And. "+cPref+"_STATUS != '2'}"),'BR_AMARELO'} ;//Em Cancelamento
			,	{&("{|| "+cPref+"_FIMP=='N'}"),'BR_PRETO'} ;								//NF nao autorizada
			,	{&("{|| "+cPref+"_FIMP=='X'}"),'BR_LARANJA'} ;								//Falha no cancelamento
			}
ElseIf nType == 3
	aLegenda :=	;
			{	;
				{cPref+"_FIMP==' '",'DISABLE' } ;									//NF não transmitida //.AND. AllTrim(F2_ESPECIE)=='SPED'
			,	{cPref+"_FIMP=='S'",'ENABLE'} ;										//NF Autorizada
			,	{cPref+"_FIMP=='T'",'BR_AZUL'} ;									//NF Transmitida
			,	{cPref+"_FIMP=='C' .And. "+cPref+"_STATUS == '2'",'BR_MARROM'} ;	//NF Cancelada
			,	{cPref+"_FIMP=='C' .And. "+cPref+"_STATUS != '2'",'BR_AMARELO'} ;	//Em Cancelamento
			,	{cPref+"_FIMP=='N'",'BR_PRETO'} ;									//NF nao autorizada
			,	{cPref+"_FIMP=='X'",'BR_LARANJA'} ;									//Falha no cancelamento
			}
Else
	Aadd(aLegenda, {"DISABLE"	, STR0235})  //"NF não transmitida"
	Aadd(aLegenda, {"ENABLE"	, STR0012})  //"NF autorizada"
	Aadd(aLegenda, {"BR_AZUL"	, STR0013})  //"NF Transmitida"
	Aadd(aLegenda, {"BR_MARROM"	, STR0075})	 //"NF Canceladas"
	Aadd(aLegenda, {"BR_AMARELO", STR0233})	 //"NF Canceladas"
	Aadd(aLegenda, {"BR_PRETO"	, STR0014})	 //"NF nao autorizada"
	Aadd(aLegenda, {"BR_LARANJA", STR0234})	 //"NF Canceladas"
EndIf

Return aLegenda

Function SpedNFePacote()
Local cTexto     := ""
Local nTotal
Local nLimite

ChecaLimit(@nLimite, @nTotal, .F.)

cTexto += "---------------------------------"+CRLF
cTexto += "  COTA MENSAL DE NFE'S PELO TSS"+CRLF
cTexto += "---------------------------------"+CRLF
cTexto += "  PACOTE CONTRATADO...: "+IIF(nLimite==0, "Não determinado", Alltrim(Str(nLimite,10,0)))+CRLF
cTexto += "  TOTAL ENVIADO NO MÊS: "+Alltrim(Str(nTotal,10,0))+CRLF
cTexto += "---------------------------------"+CRLF

VisLog("PACOTE TSS", @cTexto)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SpedNFeCan³ Autor ³Eduardo Riera          ³ Data ³21.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de cancelamento da NFe para o Totvs Services SPED    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Empresa                                              ³±±
±±³          ³ExpC2: Filial                                               ³±±
±±³          ³ExpC3: Codigo da Entidade                                   ³±±
±±³          ³ExpC4: Ambiente                                             ³±±
±±³          ³ExpC5: Modalidade                                           ³±±
±±³          ³ExpC6: Versao                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SpedNFeCan(oWS)

MsgRun(STR0071,STR0072,{|| JobNfeCan(oWS:cIdEnt,oWS:cModalidade,oWS:cVersao)})  //"Aguarde"###"Cancelamento/inutilização de NFe's"

Return

Static Function JobNFeCan(cIdEnt,cModalidade,cVersao)
Local aArea     := GetArea()
Local aNotas    := {}
Local cURL      := PadR(GetMV("MV_SPEDURL"),250) 
Local nX        := 0
Local nY        := 0
Local oWs
Local aCadFil := FWFilManut( cFilAnt )//Filiais First. Rafael 18/07/2008
//Local cFilCodMun := AllTrim(aCadFil[3][1][16])     
Local cFilEst  := AllTrim(aCadFil[3][1][8])	
Local cFilCnpj := AllTrim(aCadFil[3][1][4])		
Local cFilter  := ""
Local nCount   := 0
Local cAviso    := ""
Local cIndice   := ""
Local cXjust    := ""
Local lXjust	:= .F.
Local cCodRSef  := ""

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf

cFilCnpj := strtran(cFilCnpj, ".", "")
cFilCnpj := strtran(cFilCnpj, "-", "")
cFilCnpj := strtran(cFilCnpj, "/", "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa parametros                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cModalidade := SubStr(cModalidade,1,1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra as notas fiscais do dia                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Filtra as NFs canceladas dos ultimos 30 dias - FIRST -  Rafael Almeida - 25/07/2008

dbSelectArea("SF1")
dbSetOrder(5)//F1_FILIAL+DTOS(F1_EMISSAO)+F1_TIPO+F1_PESSOA+F1_DOC+F1_SERIE

cFilter := " F1_FILIAL == '" + xFilial("SF1") + "' .And. alltrim(F1_STATUS) == '2' .AND. alltrim(F1_ESPECIE) == 'SPED' .AND. alltrim(F1_FORMUL) == '1' .And. F1_FIMP <> 'C' "

SF1->( dbSetFilter({|| &cFilter },cFilter)  ) 
SF1->( DbGoTop() )
While SF1->( !Eof() )

	If  (SF1->F1_FORMUL=="1") 
		aadd(aNotas,{})	
		nX := Len(aNotas)
		aadd(aNotas[nX],"0")// 0 = Entradas, 1 = Saídas
		aadd(aNotas[nX],SF1->F1_EMISSAO)
		aadd(aNotas[nX],SF1->F1_SERIE)
		aadd(aNotas[nX],SF1->F1_DOC)
		aadd(aNotas[nX],SF1->F1_PESSOA)
		aadd(aNotas[nX],"")//Loja do Protheus - Não apagar Rafael Almeida 18/02/09
		aadd(aNotas[nX],AModNot("SPED"))				
		aadd(aNotas[nX], SF1->( Recno() ))

	EndIf
	
	SF1->(dbSkip())
EndDo

SF1->( DbClearFilter() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transmite as NFe canceladas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWs:= WsNFeSBra():New()
oWs:cUserToken := "TOTVS"
oWs:cID_ENT    := cIdEnt
oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
For nX := 1 To Len(aNotas)
	cAlias  := Iif( aNotas[nX][1] == "0", "SF1", "SF2" )
	cModelo := aNotas[nX][7]
	nY++
	aadd(oWs:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())
	oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cID := aNotas[nX][3]+aNotas[nX][4]
	If cVersao < "1.11"	
		oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= GetUFCode(cFilEst)+FsDateConv(aNotas[nX][2],"YYMM")+cFilCnpj+cModelo+StrZero(Val(aNotas[nX][3]),3)+StrZero(Val(aNotas[nX][4]),9)+Inverte(StrZero(Val(aNotas[nX][4]),9))

	Else
		oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= GetUFCode(cFilEst)+FsDateConv(aNotas[nX][2],"YYMM")+cFilCnpj+cModelo+StrZero(Val(aNotas[nX][3]),3)+StrZero(Val(aNotas[nX][4]),9)+cModalidade+Inverte(StrZero(Val(SubStr(aNotas[nX][4],2,8)),8))
	EndIf
	oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= 'Id="' + oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML + Modulo11(oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML) + '"'

	If nY >=50 .Or. nX == Len(aNotas)
		If oWs:CancelaNotas()
			oWs:= WsNFeSBra():New()
			oWs:cUserToken := "TOTVS"
			oWs:cID_ENT    := cIdEnt
			oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
			oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
			Begin transaction
			For nCount := ( nX - nY ) + 1 To nX
				If aNotas[nCount][1] == "0"
					SF1->( DbGoto( aNotas[nCount][8] ) )
					Reclock("SF1",.F.)
					SF1->F1_FIMP := "C"
					SF1->( MsUnLock() )
				Else
					SF2->( DbGoto( aNotas[nCount][8] ) )
					Reclock("SF2",.F.)
 					SF2->F2_FIMP := "C"
					SF2->( MsUnLock() )
				EndIf
			Next nCount
			End Transaction
			nY := 0
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
        EndIf
	EndIf
Next nX 


RestArea(aArea)
Return(.T.)

/*/{Protheus.doc} RetCodDene
Função retorna se o horario de verão deverá se encerrar no quarto domingo de Fevereiro
@author Wenderson Monteiro
@since 03/03/2015
@version 1.00      
/*/

Function ExcHrVer()
Local nX			:= 0
Local dCarnaval	:= " "
Local cDataAtu	:= DTOS(Date())
Local lQuaSem		:= .F.
Local aDatas 		:=  {"17/02/15","21/02/23","17/02/26","21/02/34","17/02/37",; //Array com todas as datas em que o horário de verão será
					     "22/02/39","18/02/42","21/02/45","18/02/48","22/02/50"}  //encerrado no quarto domingo de fevereiro até o ano 2050.
					     
For nX:=1 To Len(aDatas)
	If SUBSTR((aDatas[nx]),7,2) == SUBSTR(cDataAtu,3,2)
		lQuaSem := .T.
	EndIf
Next

Return(lQuaSem)

Function SmCmbParNfe(cCampo)
Local aCombo := {}

If Empty(cCampo)
	aAdd(aCombo, FullCombo("Environment"))
	aAdd(aCombo, FullCombo("Modality"))
	aAdd(aCombo, FullCombo("Modality"))
	aAdd(aCombo, FullCombo("Version"))
	aAdd(aCombo, FullCombo("CTeRequired"))
	aAdd(aCombo, FullCombo("DPecRequired"))
Else
	cCampo := Upper(cCampo)
	
	If cCampo == 'ENVIRONMENT'
		aadd(aCombo,STR0022)  //"1-Produção"
		aadd(aCombo,STR0023)  //"2-Homologação"
	ElseIf	cCampo == 'MODALITY'
		aadd(aCombo,STR0024)  //"1-Normal"
		aadd(aCombo,STR0025)  //"2-Contingência off-line"
		aadd(aCombo,STR0026) //"3-Contingência SCAN"        
		aadd(aCombo,"4-Ambiente Nacional") 
		aadd(aCombo,"5-Contigência Eletrônica - DPEC") 
		aadd(aCombo,"6-Sefaz Virtual - RS") 
		aadd(aCombo,"7-Contingência FS-DA") 
		aadd(aCombo,"8-Contingência SVC-AN")
		aadd(aCombo,"9-Contingência SVC-RS")
	ElseIf cCampo == 'VERSION'
		aadd(aCombo,"1.10=1.10")
		aadd(aCombo,"2.00=2.00")
		aadd(aCombo,"3.10=3.10")
		aadd(aCombo,"9.99=9.99")
	ElseIf cCampo == 'CTEREQUIRED'
		aadd(aCombo,"1.02=1.02") 
		aadd(aCombo,"9.99=9.99")
	ElseIf cCampo == 'DPECREQUIRED'	
		aadd(aCombo,"1.00=1.00") 
		aadd(aCombo,"1.01=1.01")
		aadd(aCombo,"9.99=9.99")
	Else
		SMTHROW TYPE "NOTFOUND" ERROR "Campo não encontrado"
	Endif
	// Troca o - por = para ser utilizado no REST
	Aeval(aCombo, {|e,nX| aCombo[nX] := StrTran(aCombo[nX], "-", "=")})
EndIf

Return aCombo

Static Function FullCombo(cCampo)

Return {cCampo, SmCmbParNfe(cCampo)}

Static Function ExistNF(nNotaIni, cSerie, cTipo)
Local lRet   := .F.
Local cNota := StrZero(nNotaIni,LEN(SF1->F1_DOC))
Local cNumExist := XSELECT #(F1_DOC) ;
	FROM (TAB SF1 ;
	WHERE F1_FILIAL == ?xFilial("SF1")? ;
		.And. F1_DOC == ?cNumDoc? ;
		.And. F1_SERIE == ?cSerie? ;
		.And. F1_FORMUL == '1' ;
	ORDER 1) ;
TOP 1 ;
PARAMS {{"cNumDoc", cNota}, {"cSerie", cSerie}}

If !empty(cNumExist)
	cTipo := "entrada própria"
	lRet := .T.
Else
	cTipo := "saída"
	DbSelectArea("SF2")
	DbSetOrder(1)
	If SF2->(DbSeek(xFilial("SF2")+ cNota + cSerie))
		lRet := .T.
	EndIf
EndIf

Return lRet