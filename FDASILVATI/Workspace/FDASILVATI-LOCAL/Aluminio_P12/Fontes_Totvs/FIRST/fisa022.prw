#INCLUDE "Fisa022.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fisa022   ³ Autor ³ Roberto Souza         ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa de controle de Nota Fiscal de Serviço Eletrônica.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022(cAlias, nReg, nOpc, nAutoOpc, nType)
Local lRestCall   := !Empty(SmRestContent())
Local oDados      := Iif(lRestCall, SmRestContent(), nil)
Local lNfseMod    := .T.
Local aArea       := GetArea() 
Local cCodMun     := ""
Local cInsMun     := ""
Local lRetorno    := .T.
Local lOk         := .F.
Local oWs
Private lBtnFiltro:= .F.
Private cURL      := PadR(GetMV("MV_SPEDURL"),250) 
Private cIdEnt    := GetIdEnt()
Private lDirCert  := .T.
Private oFilial   := FilialHash():New()
Private aCadFil   := FWFilManut(cFilAnt)//Filiais First. Rafael 31/02/2010      
Private cVerTSS    := ""
Private cEntSai	   := "1"
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

Default nAutoOpc := 0

//Montagem das perguntas
oWs:= WsSpedCfgNFe():New()
oWs:cUSERTOKEN      := "TOTVS"
oWs:cID_ENT         := cIdEnt
oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"

cCodMun     := aCadFil[3][1][16]
cInsMun     := aCadFil[3][1][15]

/*If Empty(cInsMun)
	HELP(2,"",STR0148,STR0149)
	cInsMun := SelInsMun()
	
	dbSelectArea("XX2")
	dbSetOrder(1)
	dbSeek(ACADFIL[1][1])
	
	RecLock("XX2", .F.)
	XX2->XX2_INSMUN := cInsMun
	msUnLock()  
EndIf*/	 

If ValType(oDados) == "O" //se for POST ou PUT
	If oDados[#"nfseModel"] != nil
		lNfseMod := Iif(Empty(oDados[#"nfseModel"]), .F., oDados[#"nfseModel"]) 
	Else
		lNfseMod :=  SuperGetMV("MV_NFSEMOD",,.F.)
	EndIf
EndIf

IF lRestCall .And. !lNfseMod .And. Empty(TipoNFE(cCodMun))
	SmHelp(2, "unapprovedCity", "A cidade de "+ Trim(aCadFil[3][1][7]) +"-"+ AllTrim(aCadFil[3][1][8]) +" ainda não esta homologada para envio de nota fiscal de serviço", "")
	lRetorno := .F.
Else
	If Empty(cUrl)
		cUrl := PadR("http://localhost:8080/",250)
	EndIf
	
	lOk                 := IsReady(cURL, 1) // Mudar o terceiro parâmetro para 2 após o código de município 003 ter sido homologado no método CFGREADYX do serviço NFSE001
	
	If !( lOk )
	
		If Empty(cIdEnt)
			cVerTss := "1.28"
		EndIf
		
		// Caso não se tenha uma conexão ou certificado configurado corretamente no TSS, chama o wizard de configuração
		If Empty(nAutoOpc)
			Fisa022Cfg()
			lOk	:= IsReady(cURL, 1)
		Else
			SmHelp(2,"NAOCONFIG","TSS não configurado", "") //"Cidade nao homologada. ## Entre em contato com o suporte Totvs.	
		Endif	
		
	EndIf
	
	If lOk
		lOk 	:= oWs:CfgTSSVersao()
		cVerTss := oWs:cCfgTSSVersaoResult
	EndIf
	
	If VALTYPE(lOk) <> 'U' .AND. lOk .And. oWs:cCfgTssVersaoResult >= "1.35"
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt			
		oWS:cUSACOLAB  := "N"//cUsaColab
		oWS:nNUMRETNF  := 10//nRetCol
		oWS:nAMBIENTE  := 0
		oWS:nMODALIDADE:= 0
		oWS:cVERSAONFE := ""
		oWS:cVERSAONSE := ""
		oWS:cVERSAODPEC:= ""
		oWS:cVERSAOCTE := ""
		oWS:cUSERNEOG  := ""//cUSERNEOG
		oWS:cPASSWORD  := ""//cPASSWORD
		oWS:cCONFALL   := "N"//cCONFALL   
		
		cDocsColab:="0"//Local cDocsColab  := GetNewPar("MV_DOCSCOL","0")
		IF oWs:cCfgTssVersaoResult >= "1.43"
			If "1" $ Upper(cDocsColab)
	    		cConteudo += "1"
	   		EndiF
	   		If "2" $ Upper(cDocsColab)
	   			cConteudo += "2"
	   		EndIF
	   		If "3" $ Upper(cDocsColab)
	   			cConteudo += "3"
	   		EndIF                    
	   		If "4" $ Upper(cDocsColab)
				cConteudo := "4"
	    	EndIF
	    	If "0" $ Upper(cDocsColab)
	    		cConteudo := "0"
	   		EndIF				 
			oWS:cDOCSCOL	:= cConteudo         
			nAmbNFeC:=2//GetNewPar("MV_AMBCTEC",2)
			nAmbCTeC:=2//GetNewPar("MV_AMBICOL",2)                       
			oWS:nAMBNFECOLAB:= IIF(nAmbNFeC >= 1 .And. nAmbNFeC <=2,nAmbNFeC,2)
			oWS:nAMBCTECOLAB:= IIF(nAmbCTeC >= 1 .And. nAmbCTeC <=2,nAmbCTeC,2)
		EndIF 
		
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:CFGPARAMSPED()
	ElseIf nAutoOpc == 4
		SmHelp(2, "TSSsettings", "TSS inválido. Verifique a configuração e a versão do seu TSS.", "")
		lRetorno := .F.
	EndIf	
	
	If lRestCall .And. nAutoOpc == 4
		lRetorno := RESTNFSCFG(nType)
	ElseIf lRestCall			
		lRetorno := Fisa022Rem()
	Else
		While lRetorno
			lBtnFiltro:= .F.
		    lRetorno := Fisa022Brw(cCodMun,nAutoOpc)
		    If !lBtnFiltro
		    	Exit
		    EndIf
		EndDo
	EndIf
	
	RestArea(aArea)
EndIf
Return lRetorno



Static Function Fisa022Brw(cCodMun,nOpcAuto)
Local aPerg     := {}
Local aCores    := {}
Local lRetorno  := .T.
Local aIndArq   := {}
Local cParBrw   := cFilAnt+"Fisa022"

PRIVATE cCondicao := ""
PRIVATE aRotina   := Fisa022Men(cCodMun)
PRIVATE cCadastro := STR0001 + " - Entidade : " + cIdEnt + " URL : " + Alltrim(cURL)//"Monitoramento da NFe-SEFAZ"
PRIVATE bFiltraBrw

Default nOpcAuto := 0

If (GetMV("MV_NFSEMOD",,.F.)) .OR. Fisa022Ok(cCodMun,nOpcAuto)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem das perguntas                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aPerg,{2,STR0075,"",{STR0076},120,".T.",.T.,".T."}) //"Tipo de NFS-e"###"1-Saída"###"2-Entrada"
	aadd(aPerg,{2,STR0082,"",{STR0083,STR0084,STR0110,STR0111,STR0112},120,".T.",.T.,".T."}) //"Filtra"###"1-Autorizadas"###"2-Sem filtro"###"3-Não Autorizadas"###"4-Transmitidas"###"5-Não Transmitidas"
	aadd(aPerg,{1,STR0010,PadR("",Len(SF2->F2_SERIE)),"@!",".T.","",".T.",30,.F.})	//"Serie da Nota Fiscal"

//	aParam[01] := ParamLoad(cParBrw,aPerg,1,aParam[01])
//	aParam[02] := ParamLoad(cParBrw,aPerg,2,aParam[02])
//	aParam[03] := ParamLoad(cParBrw,aPerg,3,aParam[03])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o serviço foi configurado - Somente o Adm pode configurar   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nOpcAuto > 0 .Or. ;
		ParamBox(aPerg,"NFSE-Nota Fiscal de Serviços Eletrônica",,,,,,,,cParBrw,.T.,.T.)
		aCores    := {{"F2_FIMP==' '",'DISABLE' },;	//NF não transmitida
					{"F2_FIMP=='S'",'ENABLE'},;										//NF Autorizada
					{"F2_FIMP=='T'",'BR_AZUL'},;										//NF Transmitida
					{"F2_FIMP=='D'",'BR_CINZA'},;										//NF Uso Denegado
					{"F2_FIMP=='N'",'BR_PRETO'}}										//NF nao autorizada
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Filtragem                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		cCondicao := "F2_FILIAL=='"+xFilial("SF2")+"'"
		If !Empty(MV_PAR03)
			cCondicao += ".AND.F2_SERIE=='"+MV_PAR03+"'"
		EndIf
		If SubStr(MV_PAR02,1,1) == "2" //"1-NF Autorizada"
			cCondicao += ".AND. F2_FIMP$'S' "
		ElseIf SubStr(MV_PAR02,1,1) == "3" //"3-Não Autorizadas"
			cCondicao += ".AND. F2_FIMP$'N' "
		ElseIf SubStr(MV_PAR02,1,1) == "4" //"4-Transmitidas"
			cCondicao += ".AND. F2_FIMP$'T' "
		ElseIf SubStr(MV_PAR02,1,1) == "5" //"5-Não Transmitidas"
			cCondicao += ".AND. F2_FIMP$' ' "				
		EndIf
	//	cCondicao += ".AND. F2_ESPECIE$'"+AllTrim(cTipoNfd)+"'"
		If Empty(nOpcAuto)
			bFiltraBrw := {|| FilBrowse("SF2",@aIndArq,@cCondicao) }
			Eval(bFiltraBrw)
			mBrowse("SF2",cCadastro,aRotina,,,,,NFSELEG())
		Else
			bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nOpcAuto,2 ] + "(a,b,c,d,e) }" )
			lRetorno := Eval( bBlock, Alias(),,nOpcAuto)
		Endif	 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Restaura a integridade da rotina                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SF2")
		RetIndex("SF2")
		dbClearFilter()
		aEval(aIndArq,{|x| Ferase(x[1]+OrdBagExt())})			
	EndIf
Else
	lRetorno := .F.
	Help(2,"NAOCONFIG",STR0146,STR0147) //"Cidade nao homologada. ## Entre em contato com o suporte Totvs.
EndIf

Return lRetorno
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Fisa022Leg³Autor  ³ Roberto Souza         ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Legenda para o Browse de Nota Fisca de Serviços Eletônica.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fisa022                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022Leg(cCodMun)
Local aLegenda := {}
				aCores    := {{"F1_FIMP==' ','DISABLE'"  },;									//NF não transmitida
							  {"F1_FIMP=='S','ENABLE'"    },;						  			//NF Autorizada
							  {"F1_FIMP=='T','BR_AZUL'"  },;									   //NF Transmitida
							  {"F1_FIMP=='N','BR_PRETO'"}}										//NF nao autorizada

Aadd(aLegenda, {"ENABLE"    ,STR0078}) //"NF autorizada"
Aadd(aLegenda, {"DISABLE"   ,STR0079}) //"NF não transmitida"
Aadd(aLegenda, {"BR_AZUL"   ,STR0080}) //"NF Transmitida"
Aadd(aLegenda, {"BR_PRETO"  ,STR0081}) //"NF nao autorizada"
BrwLegenda(cCadastro,STR0117,aLegenda) //"Legenda"

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fisa022Men³ Autor ³Roberto Souza          ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu principal                                             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³	  1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fisa022Men(cCodMun)    
Private aRotina := menudef()

//If cCodMun $ Fisa022Cod("102") 
//	aadd(aRotina,{STR0150,"Fisa022Imp"    ,0,2,0 ,NIL})//"Imp.Retorno"
//EndIf

Return(aRotina)

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0004,"AxPesqui"    ,0,1,0,.F.}) //"Pesquisar"
Aadd(aRotina,{STR0109,"Fisa022Vis"    ,0,2,0 ,NIL}) //"Visualiza Doc."
Aadd(aRotina,{STR0005,"Fisa022CFG"    ,0,2,0 ,NIL}) //"Wiz.Config."
Aadd(aRotina,{STR0008,"Fisa022Rem"    ,0,2,0 ,NIL}) //"Transmissão."
Aadd(aRotina,{STR0009,"Fis022Mnt1()"    ,0,2,0 ,NIL}) //"Monitor."
Aadd(aRotina,{"Trans. Canc.","Fis022MntC"    ,0,2,0 ,NIL}) //"Trans. Canc."
aAdd(aRotina, {STR0117,"Fisa022Leg"    ,0,2,0 ,NIL})  //"Legenda"

return aRotina


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fisa022Vis³ Autor ³Roberto Souza          ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Botao para visualizar documentos de saida                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022Vis(cAlias)

If cAlias == "SF2"  
	//Apresenta visualização do Documento de saída.
	VisDocSaid(SF2->(Recno()))
ElseIf cAlias == "SF1"
	
EndIf

Return             

//-------------------------------------------------------------------
/*/{Protheus.doc} VisDocSaid
Apresenta a visualização do Documento de saída.
@param nRecno Tipo: NUMERIC Recno do Registro da tabela SF2
@author Felipe Leno 
@since 03/08/2012
/*/
//-------------------------------------------------------------------
Static Function VisDocSaid(nRecno)
Local aArea := GetArea()
Local oModel
Local cDocFonte := "SM4M030" //Fonte do documento de saída

Default nRecno := SF2->(Recno())

DbSelectArea("SF2")
DBGoTo(nRecno)

oModel := FWLoadModel(cDocFonte)
oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:activate()		

//Função M4M030Act, só carrega os impostos para os fontes FISA022 e SM4M030
FWExecView("Visualizar",cDocFonte, MODEL_OPERATION_VIEW, , , , , , , , ,oModel)

RestArea( aArea )

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fisa022Rem³ Autor ³Roberto Souza          ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de remessa da Nota fiscal eletronica para o Totvs    ³±±
±±³          ³Service SPED - utilizada em personalizacoes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Serie da NF                                          ³±±
±±³          ³ExpC2: Nota inicial                                         ³±±
±±³          ³ExpC3: Nota final                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022Rem()

Local aArea		:= GetArea()
Local aPerg		:= {}   
Local aParam	:= {}

Local cAlias	:= "SF2"
Local cParTrans   := cFilAnt+"Fisa022Rem"
Local cCodMun     := aCadFil[3][1][16]
Local cNotasOk	:= ""
Local cForca	:= ""            
Local cMensRet	:= "" 
Local cMvPar06	:= ""
Local cNftMvPar6:= ""
Local cWhen 	:= ".T."
local cMsgAIDF := ""

LOCAL dData	 	:= Date()

Local lObrig	:= .T.

Local nForca	:= 1

Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local lRet		:= .F.

If cEntSai == "1"
	cAlias	:= "SF2"
	aParam	:= {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC)),Space(Len(SF2->F2_DOC)),"",1,dData,dData,""}
ElseIf cEntSai == "0"   
	cAlias	:= "SF1"                                                                                        
	aParam	:= {Space(Len(SF1->F1_SERIE)),Space(Len(SF1->F1_DOC)),Space(Len(SF1->F1_DOC)),"",1,dData,dData,""}
EndIf

If lRestCall
	// Quando vem do REST a NF estará posicionada
	cSerie   := (cAlias)->&(FPrefix(cAlias)+"_SERIE")
	cNotaini := (cAlias)->&(FPrefix(cAlias)+"_DOC")
	cNotaFin := (cAlias)->&(FPrefix(cAlias)+"_DOC")
	MV_PAR01 := cSerie
	MV_PAR02 := cNotaini
	MV_PAR03 := cNotaFin
Else
	MV_PAR01:=cSerie   := aParam[01] := PadR(ParamLoad(cParTrans,aPerg,1,aParam[01]),Len(SF2->F2_SERIE))
	MV_PAR02:=cNotaini := aParam[02] := PadR(ParamLoad(cParTrans,aPerg,2,aParam[02]),Len(SF2->F2_DOC))
	MV_PAR03:=cNotaFin := aParam[03] := PadR(ParamLoad(cParTrans,aPerg,3,aParam[03]),Len(SF2->F2_DOC))
	MV_PAR07:= aParam[08] := PadR(ParamLoad(cParTrans,aPerg,8,aParam[08]),100)
Endif	
MV_PAR04:=""
MV_PAR05:= dData
MV_PAR06:= dData
//Montagem das perguntas
aadd(aPerg,{1,STR0010,aParam[01],"@!",".T.","",".T.",30,.F.})	//"Serie da Nota Fiscal"
aadd(aPerg,{1,STR0011,aParam[02],"",".T.","",".T.",30,.T.})	//"Nota fiscal inicial"
aadd(aPerg,{1,STR0012,aParam[03],"",".T.","",".T.",30,.T.}) //"Nota fiscal final"

//Geracao XML Arquivo Fisico
If cCodMun $ Fisa022Cod("101") .or. cCodMun $ Fisa022Cod("102")

	MV_PAR04 := nForca := aParam[05] := PadR(ParamLoad(cParTrans,aPerg,5,aParam[05]),1) 

	aadd(aPerg,{2,"Força Transmissão",aParam[05],{"1-Sim","2-Não"},40,"",.T.,""})  	   		//"Força Transmissão"

	aAdd(aPerg,{6,"Caminho do arquivo",padr('',100),"",,"",90 ,.T.,"",'',GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY})

EndIf

//Verifica se o serviço foi configurado - Somente o Adm pode configurar
If lRestCall .Or.;
	ShowParams(aPerg, cParTrans, "Transmissão NFS-e")
	MV_PAR04 := Val(Substr(MV_PAR04,1,1))      
	
	cGravaDest := MV_PAR05
				//Fisa022Trs(cCodMun,cSerie  ,  cNotaini,cNotaFin ,cAlias,cNotasOk ,nForca  ,cMensRet ,cGravaDest)
	If lRestCall
		lRet := Fisa022Trs(cCodMun,MV_PAR01,MV_PAR02  ,MV_PAR03 ,cAlias,@cNotasOk,MV_PAR04,@cMensRet,cGravaDest,lRestCall,oDados)
	Else
		Processa( {|| Fisa022Trs(cCodMun,MV_PAR01,MV_PAR02  ,MV_PAR03 ,cAlias,@cNotasOk,MV_PAR04,@cMensRet,cGravaDest)}, "Aguarde...","(1/2) Verificando dados...", .T. )
	Endif	
	If Empty(cNotasOk)
		If lRestCall
			lRet := .F.
		Else
			Aviso("NFS-e","Nenhuma nota foi transmitida."+CRLF+cMensRet,{STR0114},3)
		Endif
	Else
		If cCodMun $ Fisa022Cod("101") .or. cCodMun $ Fisa022Cod("102")
			If lRestCall
				lRet := .T.
				SmRestResponse(' "result": ' + SmTrimJson("Notas transmitidas com sucesso" + cNotasOk) + '}')
			Else
				Aviso("NFS-e","Arquivos Gerados:" +CRLF+ cNotasOk,{STR0114},3)
			Endif
		Else		
			cMensRet := Iif("Uma ou mais notas nao puderam ser transmitidas:"$cNotasOk,"","Notas Transmitidas:"+CRLF)
			If lRestCall
				If "Uma ou mais notas nao puderam ser transmitidas:"$cNotasOk
					SmHelp(2, "sendingError", cNotasOk, "")
					lRet:= .F.
				Else
					SmRestResponse('{ "result": ' + SmTrimJson("Notas transmitidas com sucesso: " + cNotasOk) + '}')
				Endif
			Else
				Aviso("NFS-e",cMensRet + cNotasOk,{STR0114},3)
			Endif
		EndIf
	EndIf
EndIf
RestArea(aArea)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fisa022Trs³ Autor ³Roberto Souza          ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de remessa da Nota fiscal de Serviços Eletronica.    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Serie da NF                                          ³±±
±±³          ³ExpC2: Nota inicial                                         ³±±
±±³          ³ExpC3: Nota final                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022Trs(cCodMun,cSerie,cNotaini,cNotaFin,cAlias,cNotasOk,nForca,cMensRet,cGravaDest,lRestCall,oDados)
Local aArea     := GetArea()
Local aNotas    := {}
Local cRetorno  := ""
Local aXml      := {}
Local cErro     := ""
Local nX        := 0
Local nY        := 0
Local oWs
Local lForca    := .T.
Local lOk       := .F.

Default lRestCall := .F.

Private oRetorno
                    
If !lRestCall
	ProcRegua(0)
Endif

SelectNotas(cNotaIni,cNotaFin,cSerie,@aNotas)
If !lRestCall
	ProcRegua(Len(aNotas))
Endif
                                               
If Len(aNotas)>0
	oWS := WsNFSE001():New()
	oWS:cUSERTOKEN            := "TOTVS"
	oWS:cID_ENT               := cIdEnt
	oWS:cCodMun               := cCodMun
	oWS:_URL                  := AllTrim(cURL)+"/NFSE001.apw"
	oWs:OWSNFSE:oWSNOTAS      :=  NFSe001_ARRAYOFNFSES1():New()
	
	For nX := 1 To Len(aNotas)
		If !lRestCall
			IncProc("(2/2) "+STR0023+aNotas[nX][4]) //"Transmitindo XML da nota: "
		Endif
	
		cStatusNf := Posicione("SF2",1,xFilial("SF2")+aNotas[nx][4]+aNotas[nx][3]+aNotas[nx][5]+aNotas[nx][6],"SF2->F2_FIMP")
		
		If AllTrim(cStatusNf) $ "N " .Or. lForca
	
			aXml := NfseXml(cCodMun,aNotas[nX][1],aNotas[nX][2],aNotas[nX][3],aNotas[nX][4],aNotas[nX][5],aNotas[nX][6])

			cNFSE := aXml[1]
//          MemoWrite("c:\p10\xml\"+aNotas[nX][3]+aNotas[nX][4]+".xml",cNfse)
			cXmlret := ""
			cErro   := ""          
			
			aadd(oWS:OWSNFSE:OWSNOTAS:OWSNFSES1,NFSE001_NFSES1():New())
			oWS:OWSNFSE:OWSNOTAS:OWSNFSES1[nx]:CCODMUN  := cCodMun
			oWS:OWSNFSE:OWSNOTAS:OWSNFSES1[nx]:cID      := aNotas[nX][3]+aNotas[nX][4]
			oWS:OWSNFSE:OWSNOTAS:OWSNFSES1[nx]:cXML     := cNFSE
			oWS:OWSNFSE:OWSNOTAS:OWSNFSES1[nx]:CNFSECANCELADA:= " "               
		EndIf
	Next nX

	lOk := oWS:RemessaNFSE001()
	If lOk 
	
		oRetorno := oWS:OWSREMESSANFSE001RESULT
		if cCodMun $ Fisa022Cod("101") .or. cCodMun $ Fisa022Cod("102") 
			cNotasok := ""
			If !lRestCall	
				incProc("("+Any2Str(nX)+"/"+Any2Str(Len(aNotas))+") "+"Gerando arquivo das notas")//aTemp[2]+aTemp[6])	//"Transmitindo XML da nota: "
			EndIf
				
			//gera arquivo txt para os modelos 101,102 ou NFTS(São Paulo)
			geraArqNFSe(cIdEnt,cCodMun,aNotas,nForca,@cNotasOk, cGravaDest)

		Else
			IF !Empty(oRetorno:OWSID:CSTRING)
				For Nx := 1 to len(oRetorno:OWSID:CSTRING)
					cNotasOk += oRetorno:OWSID:CSTRING[nx] + CRLF
				Next 
			Else
				cNotasOk := "Uma ou mais notas nao puderam ser transmitidas:"+CRLF
				cNotasOk += "Verifique as notas processadas."
			EndIf
		EndIf
    Else
    	cMsg :=(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
		If !lRestCall
			MsgInfo(cMsg)
		Else
			SmHelp(2, "TSSsettings", cMsg, "")
		Endif
    EndIf
EndIf
                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atuzaliza os status das notas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk 
	DbSelectArea("SF2")
	DbSetOrder(1)
	For nY := 1 to Len(aNotas)
		If DbSeek(xFilial("SF2")+aNotas[nY][4]+aNotas[nY][3]+aNotas[nY][5]+aNotas[nY][6]) .And. SF2->F2_FIMP$"N, "
			RecLock("SF2")
		    SF2->F2_FIMP := IIF(aScan(oRetorno:OWSID:CSTRING,aNotas[nY][3]+AllTrim(aNotas[nY][4]))==0,"N","T")
		    MsUnlock()
		EndIf
	Next
EndIf
If !lRestCall		
	Eval(bFiltraBrw)
Endif
RestArea(aArea)

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fisa022Rem³ Autor ³Roberto Souza          ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de remessa da Nota fiscal eletronica para o Totvs    ³±±
±±³          ³Service SPED - utilizada em personalizacoes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Serie da NF                                          ³±±
±±³          ³ExpC2: Nota inicial                                         ³±±
±±³          ³ExpC3: Nota final                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022Con()

Local aArea       := GetArea()
Local aPerg       := {}
Local aParam      := {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC)),Space(Len(SF2->F2_DOC))}
Local cParTrans   := cFilAnt+"Fisa022Con"

MV_PAR01:=cSerie   := aParam[01] := PadR(ParamLoad(cParTrans,aPerg,1,aParam[01]),Len(SF2->F2_SERIE))
MV_PAR02:=cNotaini := aParam[02] := PadR(ParamLoad(cParTrans,aPerg,2,aParam[02]),Len(SF2->F2_DOC))
MV_PAR03:=cNotaFin := aParam[03] := PadR(ParamLoad(cParTrans,aPerg,3,aParam[03]),Len(SF2->F2_DOC))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem das perguntas                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aPerg,{1,STR0010,aParam[01],"@!",".T.","",".T.",30,.F.})	//"Serie da Nota Fiscal"
aadd(aPerg,{1,STR0011,aParam[02],"",".T.","",".T.",30,.T.})	//"Nota fiscal inicial"
aadd(aPerg,{1,STR0012,aParam[03],"",".T.","",".T.",30,.T.}) //"Nota fiscal final"

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ        
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fisa022CFG³ Autor ³Roberto Souza          ³ Data ³18.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configura o Ambiente para NFD                               ³±±
±±³          ³(Nota Fiscal Digital de Serviços)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fisa022CFG() ////

Local oWizard
Local oCombo , oComboAmbs
Local cCodMun   := aCadFil[3][1][16]
Local cCert     := Space(250)
Local cKey      := Space(250)
Local cModulo   := Space(250)
Local cPassWord := Space(20)
Local cCombo    := STR0097
Local cSlot     := Space(4)
Local cLabel    := Space(250)  

// Tratamento para Osasco - SP
Local cUsuario  := Space(250)
Local cSenha    := Space(250)
Local cChaveAut	:= Space(250)

Local aTexto    := {}
Local aPerg     := {}
Local aPerg2    := {}
Local aParam    := {}
Local aParam2   := {}

Local cAmbienteNFSe:= STR0057
Local cModNFSE     := "0"
Local cVersaoNFSe  := "1.00"
Local cCodSIAFI    := Space(4)
Local cUso         :="NFSE"
Local cCodServ     := TipoNFE(cCodMun)
                                         
Local oCombo1
Local oCombo2
Local oCombo3

Local cCnpJAut  := Iif(Len(GetMv("MV_CNPJAUT")) < 18,Space(18),GetMv("MV_CNPJAUT"))
Local cCombo1   := ""
Local cCombo2   := ""
Local cCombo3   := ""
Local cAEDFe	:= Space(10)
                                         
                                         
cCodSIAFI    := GetMunSiaf(cCodMun)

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

aadd(aPerg,{1,STR0085,aParam[1],"",".T.","",".T.",120,.F.})	//"Servidor SMTP"
aadd(aPerg,{1,STR0086,aParam[2],"",".T.","",".T.",120,.F.})	//"Login do e-mail"
aadd(aPerg,{1,STR0087,aParam[3],"",".T.","",".T.",120,.F.})	//"Senha"
aadd(aPerg,{1,STR0090,aParam[4],"",".T.","",".T.",120,.F.})	//"Conta de e-mail"
aadd(aPerg,{4,STR0088,aParam[5],STR0089,040,".T.",.F.})       //"Autenticação"###"Requerida"
aadd(aPerg,{1,STR0128,aParam[6],"",".T.","",".T.",120,.F.})	//"Conta de e-mail de notificação"

aadd(aParam2,PadR(GetMv("MV_RELSERV"),250))
If GetMv("MV_RELAUTH",,.F.)
	aadd(aParam2,PadR(GetMv("MV_RELACNT",,""),250))
Else
	aadd(aParam2,PadR(GetMv("MV_RELFROM",,""),250))
EndIf
aadd(aParam2,PadR(GetMv("MV_RELPSW"),250))

aadd(aPerg2,{1,STR0093,aParam[1],"",".T.","",".T.",120,.F.})	//"Servidor POP"
aadd(aPerg2,{1,STR0086,aParam[2],"",".T.","",".T.",120,.F.})	//"Login do e-mail"
aadd(aPerg2,{1,STR0087,aParam[3],"",".T.","",".T.",120,.F.})	//"Senha"


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem da Interface                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aTexto,{})
	aTexto[1] := STR0038+CRLF //"Esta rotina tem como objetivo ajuda-lo na configuração da integração com o FIRST com o serviço Totvs Services SPED. "
	aTexto[1] += STR0039 //"O primeiro passo é configurar a conexão do FIRST com o serviço."
	
	aadd(aTexto,{})
	aTexto[2] := STR0040
	
	DEFINE WIZARD oWizard TITLE STR0041		HEADER STR0019	MESSAGE STR0020	TEXT aTexto[1] 	NEXT {|| .T.} 	FINISH {||.T.}
	
	CREATE PANEL oWizard  ;
		HEADER STR0041 ; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| .F.} ;
		NEXT {|| IsReady(cURL,3,.T.)} ;
		PANEL
		
	@ 010,010 SAY STR0042 SIZE 270,010 PIXEL OF oWizard:oMPanel[2] //"Informe a URL do servidor Totvs Services"
	@ 025,010 GET cURL SIZE 270,010 PIXEL OF oWizard:oMPanel[2]
	
	CREATE PANEL oWizard  ;
		HEADER STR0041 ;
		MESSAGE ""	;
		BACK {|| .T.} ;
		NEXT {|| IsCDReady(@oCombo:nAt,@cCert,@cKey,@cPassWord,@cSlot,@cLabel,@cModulo)} ;
		PANEL

	@ 005,010 SAY STR0095 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe o tipo de certificado digital"
	@ 005,105 COMBOBOX oCombo VAR cCombo ITEMS {STR0097,""} SIZE 120,010 OF oWizard:oMPanel[3] PIXEL //"Formato Apache(.pem)"###"Formato PFX(.pfx ou .p12)"###"HSM"
	@ 020,010 SAY STR0043 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe o nome do arquivo do certificado digital"
	@ 030,010 GET cCert SIZE 240,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt <> 3
	TButton():New( 030,250,STR0044,oWizard:oMPanel[3],{||cCert := cGetFile(IIF(oCombo:nAt == 2,STR0045,STR0098),STR0072,0,"",.T.,GETF_LOCALHARD),.T.},29,12,,oWizard:oMPanel[3]:oFont,,.T.,.F.,,.T., ,, .F.) //"Drive:"###"Arquivos .PEM |*.PEM","Selecione o certificado"
	@ 050,010 SAY STR0047 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe senha do arquivo digital"
	@ 060,010 GET cPassWord SIZE 060,010 PIXEL OF oWizard:oMPanel[3] PASSWORD
                    

	CREATE PANEL oWizard  ;
		HEADER STR0041 ; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| oWizard:SetPanel(2),.T.} ;
		NEXT {|| IsNSeRead(@oCombo1:nAt,@oCombo2:nAt,@oCombo3:nAt)} ;
		PANEL 
		
		
	@ 005,010 SAY "Informe o Regime Especial de Tributacao" SIZE 270,010 PIXEL OF oWizard:oMPanel[4] 
	@ 005,115 COMBOBOX oCombo1 VAR cCombo1 ITEMS {"01 - Microempresa Municipal","02 - Estimativa","03 - Sociedade de Profissionais","04 - Cooperativa","05 - Microempresário Individual (MEI)","06 - Microempresário e Empresa de Pequeno Porte (ME EPP)"} SIZE 150,010 OF oWizard:oMPanel[4] PIXEL
	
	@ 020,010 SAY "Optante Simples Nacional" SIZE 270,010 PIXEL OF oWizard:oMPanel[4] 
	@ 020,115 COMBOBOX oCombo2 VAR cCombo2 ITEMS {"1 - Sim","2 - NÃO"} SIZE 150,010 OF oWizard:oMPanel[4] PIXEL 
	
	@ 035,010 SAY "Incentivador Cultural" SIZE 270,010 PIXEL OF oWizard:oMPanel[4] 
	@ 035,115 COMBOBOX oCombo3 VAR cCombo3 ITEMS {"1 - Sim","2 - NÃO"} SIZE 150,010 OF oWizard:oMPanel[4] PIXEL

	CREATE PANEL oWizard  ;
		HEADER STR0041 ; //"Assistente de configuraÃ§Ã£o da Nota Fiscal EletrÃ´nica"
		MESSAGE ""	;
		BACK {|| .T.} ;
		NEXT 	{|| SetParams(cIdEnt,cUrl,cCodMun,AllTrim(cAmbienteNFSe),AllTrim(cModNFSE),AllTrim(cVersaoNFSe),AllTrim(cCodSIAFI),cCnpJAut,cUsuario,cSenha,IIF(cCodServ == "102", 1, 2),cAEDFe,cCodServ,cChaveAut)} ;
		PANEL
                                                                   

	@ 010,010 SAY "Ambiente" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
	@ 020,010 COMBOBOX oComboAmb VAR cAmbienteNFSe ITEMS {STR0056,STR0057} SIZE 060,010 PIXEL OF oWizard:oMPanel[5] 

	@ 040,010 SAY "Modelo dos WebServices" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
	@ 050,010 GET cModNFSE SIZE 020,010 PIXEL OF oWizard:oMPanel[5]
                                                                    
	@ 070,010 SAY "Versao" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
	@ 080,010 GET cVersaoNFSe SIZE 020,010 PIXEL OF oWizard:oMPanel[5]                                                                                  

	@ 100,010 SAY "Codigo SIAFI" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
	@ 110,010 GET cCodSIAFI SIZE 030,010 PIXEL OF oWizard:oMPanel[5]                                                                                  	
	
	@ 010,110 SAY "CNPJ do Certificado Digital" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
	@ 020,110 GET cCnpJAut SIZE 080,010 PICTURE "99.999.999/9999-99" PIXEL OF oWizard:oMPanel[5]

	If cCodMun == "4205407"
		@ 050,110 SAY "Autorização AEDF-e" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
		@ 060,110 GET cAEDFe SIZE 080,010 PIXEL OF oWizard:oMPanel[5]		
	ElseIf cCodMun $ "3503307-3515004-3541406-3205002-4113700"//SIMPLISS
		@ 050,110 SAY "Nome de usuario" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
		@ 060,110 GET cUsuario SIZE 080,010 PIXEL OF oWizard:oMPanel[5]
		
		@ 080,110 SAY "Senha" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
		@ 090,110 GET cSenha SIZE 080,010 PIXEL OF oWizard:oMPanel[5] PASSWORD
		
		If cCodMun $ "4113700"
			@ 110,110 SAY "Autorização AEDF-e" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
			@ 120,110 GET cAEDFe SIZE 080,010 PIXEL OF oWizard:oMPanel[5]	
		EndIf
		
	ElseIf cCodMun == "3534401"
		@ 050,110 SAY "Chave de Autenticação" SIZE 270,010 PIXEL OF oWizard:oMPanel[5]
		@ 060,110 GET cChaveAut SIZE 110,010 PIXEL OF oWizard:oMPanel[5]
	EndIf		
	
	CREATE PANEL oWizard  ;
		HEADER STR0041; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE "";
		BACK {|| oWizard:SetPanel(2),.T.} ;
		FINISH {|| lOk := .T.} ;
		PANEL
	@ 010,010 GET aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[6]
	
	ACTIVATE WIZARD oWizard CENTERED

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IsReady   ³ Autor ³Eduardo Riera          ³ Data ³18.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a conexao com a Totvs Sped Services pode ser    ³±±
±±³          ³estabelecida                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: URL do Totvs Services SPED                        OPC³±±
±±³          ³ExpN2: nTipo - 1 = Conexao ; 2 = Certificado             OPC³±±
±±³          ³ExpL3: Exibe help                                        OPC³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function IsReady(cURL,nTipo,lHelp)

Local lRetorno := .T.
//Local cDir     := IIf(IsSrvUnix(),"certs/", "certs\")
DEFAULT nTipo := 1
DEFAULT lHelp := .F.

If !Empty(cURL) .And. !PutMV("MV_SPEDURL",cURL)
	RecLock("SX6",.T.)
	SX6->X6_FIL     := xFilial( "SX6" )
	SX6->X6_VAR     := "MV_SPEDURL"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "URL do WebService Nota Fiscal de Serviços Eletrônica."
	MsUnLock()
	PutMV("MV_SPEDURL",cURL)
EndIf
//SuperGetMv() //Limpa o cache de parametros - nao retirar

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IsCDReady ³ Autor ³Eduardo Riera          ³ Data ³18.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o certificado digital foi transferido com suces-³±±
±±³          ³so                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: [1] PEM; [2] PFX                                     ³±±
±±³          ³ExpC2: Certificado digital                                  ³±±
±±³          ³ExpC3: Private Key                                          ³±±
±±³          ³ExpC4: Password                                             ³±±
±±³          ³ExpC5: Slot                                                 ³±±
±±³          ³ExpC6: Label                                                ³±±
±±³          ³ExpC7: Modulo                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IsCDReady(nTipo,cCert,cKey,cPassWord,cSlot,cLabel,cModulo)

Local lRetorno := .T.
Local cMsg     := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( !Empty(cCert) .And. !Empty(cPassWord) .And. nTipo == 1 ) .Or. !IsReady(,2)

	If nTipo <> 3 .And. !File(cCert)
		Aviso("NFS-e",STR0048,{STR0114},3) //"Arquivo não encontrado"
		lRetorno := .F.
	EndIf

	If !Empty(cIdEnt) .And. lRetorno .And. nTipo <> 3
		
		If Fisa022Pfx(cIdEnt,cCert,AllTrim(cPassWord),@cMsg,"NFSE")
			lRetorno := .T.
		Else
			lRetorno := .F.
		EndIf	
	EndIf

EndIf
Return(lRetorno)           
                   
Function Fisa022Pfx(cIdEnt,cCert,cPassWord,cMsg,cUsoCert)
Local oWS
Local lRetorno := .T.    
Local cURL      := PadR(GetMV("MV_SPEDURL"),250) 

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf



oWS:= WsNFSE001():New()
oWs:cUSERTOKEN   := "TOTVS"
oWs:cID_ENT      := cIdEnt 
oWs:cCertificate := GENLoadTXT(cCert)
oWs:cPASSWORD    := AllTrim(cPassWord)
oWS:_URL         := AllTrim(cURL)+"/NFSE001.apw"
oWS:CUso         := "NFSE"

	lOk := oWS:CFGNFSeCertPfx()
	
	If lOk 
		oRetorno := oWS:CCFGNFSeCertPfxRESULT
		ShowMemo(oRetorno)
	Else
   		cMsg :=(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
		ShowMemo(cMsg)
		lRetorno := .F.
    EndIf

Return(lRetorno)     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fis022Mnt1³ Autor ³Roberto Souza          ³ Data ³01.02.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de monitoramento da NFS-e                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fis022Mnt1(aParam)
Local lAuto    := !Empty(aParam)
Local lRestCall := !Empty(SmRestContent())
Local aPerg    := {}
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
Local cCodMun
Local cParMnt    := cFilAnt+"Fis022Mnt1"
Default aParam   := {Space(Len(SF2->F2_SERIE)),Space(Len(SF2->F2_DOC)),Space(Len(SF2->F2_DOC))}

If Type("aCadFil") == "U"
	Private aCadFil   := FWFilManut(cFilAnt)//Filiais First. Rafael 31/02/2010
EndIf

cCodMun    := aCadFil[3][1][16]

aadd(aPerg,{1,STR0010,aParam[01],"@!",".T.","",".T.",30,.F.}) //"Serie da Nota Fiscal"
aadd(aPerg,{1,STR0011,aParam[02],"",".T.","",".T.",30,.T.}) //"Nota fiscal inicial"
aadd(aPerg,{1,STR0012,aParam[03],"",".T.","",".T.",30,.T.}) //"Nota fiscal final"

If !lAuto
	aParam[01] := ParamLoad(cParMnt,aPerg,1,aParam[01])
	aParam[02] := ParamLoad(cParMnt,aPerg,2,aParam[02])
	aParam[03] := ParamLoad(cParMnt,aPerg,3,aParam[03])
EndIf

If IsReady() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o codigo da entidade                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
//	cIdEnt := GetIdEnt()
	If !Empty(cIdEnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instancia a classe                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cIdEnt)
			If lRestCall .Or. ShowParams(aPerg, cParMnt, "NFS-e", @aParam)
				aListBox := WsNFSeMnt(cIdEnt, 1, aParam,,, lAuto)
				If !lRestCall .Or. !Empty(aListBox)
					aSize := MsAdvSize()
					aObjects := {}
					AAdd( aObjects, { 100, 100, .t., .t. } )
					AAdd( aObjects, { 100, 015, .t., .f. } )
				
					aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
					aPosObj := MsObjSize( aInfo, aObjects )
											
					DEFINE MSDIALOG oDlg TITLE "NFS-e" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
					
					@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox Fields HEADER "","ID","Ambiente","Modalidade","Protocolo",STR0051,STR0052,STR0053; //"NF"###"Ambiente"###"Modalidade"###"Protocolo"###"Recomendação"###"Tempo decorrido"###"Tempo SEF"
						SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
					oListBox:SetArray( aListBox )
					oListBox:bLine := { || { aListBox[ oListBox:nAT,1 ],aListBox[ oListBox:nAT,2 ],aListBox[ oListBox:nAT,3 ],aListBox[ oListBox:nAT,4 ],aListBox[ oListBox:nAT,5 ],aListBox[ oListBox:nAT,6 ],aListBox[ oListBox:nAT,7 ],aListBox[ oListBox:nAT,8 ]} }
					
					@ aPosObj[2,1],aPosObj[2,4]-040 BUTTON oBtn1 PROMPT STR0114   		ACTION (oDlg:End(),aListBox:={}) OF oDlg PIXEL SIZE 035,011 //"OK"
					@ aPosObj[2,1],aPosObj[2,4]-080 BUTTON oBtn2 PROMPT STR0054   		ACTION (Bt2NFSeMnt(aListBox[oListBox:nAT][09])) OF oDlg PIXEL SIZE 035,011 //"Mensagens"
					@ aPosObj[2,1],aPosObj[2,4]-120 BUTTON oBtn4 PROMPT STR0118 		ACTION (aListBox := WsNFSeMnt(cIdEnt,1,aParam),oListBox:nAt := 1,IIF(Empty(aListBox),oDlg:End(),oListBox:Refresh())) OF oDlg PIXEL SIZE 035,011 //"Refresh"
					@ aPosObj[2,1],aPosObj[2,4]-160 BUTTON oBtn5 PROMPT STR0115 		ACTION (DetSchema(cIdEnt,cCodMun,aListBox[ oListBox:nAT,2 ],2),oListBox:Refresh()) OF oDlg PIXEL SIZE 035,011
					ACTIVATE MSDIALOG oDlg
				EndIf
			EndIf
		EndIf
	Else
		Aviso("SPED",STR0021,{STR0114},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
Else
	Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

If lRestCall
	DelClassIntF()
EndIf

Return

Static Function WsNFSeMnt(cIdEnt,nModelo,aParam, lRet, lOpened, lAuto)
Local lRestCall := !Empty(SmRestContent())
Local aListBox := {}
Local aMsg     := {}
Local nX       := 0
Local nY       := 0
Local cURL      := PadR(GetMV("MV_SPEDURL"),250) 
Local lOk      := .T.
Local oOk      := LoadBitMap(GetResources(), "ENABLE")
Local oNo      := LoadBitMap(GetResources(), "DISABLE")
Local cJson    := ""
Local oWS
Local oRetorno
Local cCodMun  := aCadFil[3][1][16]
Local cChaveF3 := ""
Local cStatus
Local nLen
Private oXml                 
Default lAuto := .F.

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/",250)
EndIf


oWS := WsNFSE001():New()
oWS:cUSERTOKEN             := "TOTVS"
oWS:cID_ENT                := cIdEnt 
oWS:_URL                   := AllTrim(cURL)+"/NFSE001.apw"
oWS:cCODMUN                := cCodMun
oWS:dDataDe                := cTod("01/01/1949")
oWS:dDataAte               := cTod("31/12/2049")
oWS:cHoraDe                := "00:00:00"
oWS:cHoraAte               := "00:00:00"
oWS:nTipoMonitor           := 1
oWS:cIdInicial             := aParam[01]+aParam[02]
oWS:cIdFinal               := aParam[01]+aParam[03]
oWS:nTempo                 := 0

lOk := oWS:MonitorX()
	

If lOk
	oRetorno := oWS:OWSMONITORXRESULT

	dbSelectArea("SF3")
	dbSetOrder(1)
	Begin Transaction
	nLen := Len(oRetorno:OWSMONITORNFSE)
    For nX := 1 To nLen
  		aMsg := {}                                  
 		oXml := oRetorno:OWSMONITORNFSE[nX]
 		If Type("oXml:OWSERRO:OWSERROSLOTE")<>"U"
	 		For nY := 1 To Len(	oXml:OWSERRO:OWSERROSLOTE) 				                            
 				If oXml:OWSERRO:OWSERROSLOTE[nY]:CCODIGO<>''
	 				aadd(aMsg,{oXml:OWSERRO:OWSERROSLOTE[nY]:CCODIGO,;
	 							oXml:OWSERRO:OWSERROSLOTE[nY]:CMENSAGEM})
				EndIf

				If Empty(oXml:cPROTOCOLO)
					dbSelectArea("SF2")
					dbSetOrder(1)
					If SF2->(MsSeek(xFilial("SF2")+(SUBSTR(oXml:Cid,4,Len(oXml:Cid))+SUBSTR(oXml:Cid,1,3)),.T.))
						RecLock("SF2")
						SF2->F2_FIMP := "N"
						MsUnlock()
					EndIf  
				EndIf
/*				
				//Nota de entrada
				dbSelectArea("SF1")
				dbSetOrder(1)				
				If SF1->(MsSeek(xFilial("SF1")+(SUBSTR(oXml:Cid,4,Len(oXml:Cid))+SUBSTR(oXml:Cid,1,3)),.T.))
					If SF1->(FieldPos("F1_HORA"))<>0 .And. Empty(SF1->F1_HORA)
						RecLock("SF1")
						SF1->F1_HORA:= SUBSTR(oXml:OWSERRO:OWSLOTENFE[nY]:cHORALOTE,1,5)
						MsUnlock()						
					EndIf
				EndIf				
*/ 			
 			Next nY
		EndIf
		             
		If !Empty(oXml:cPROTOCOLO)
			dbSelectArea("SF2")
			dbSetOrder(1)
			If SF2->(MsSeek(xFilial("SF2")+(SUBSTR(oXml:Cid,4,Len(oXml:Cid))+SUBSTR(oXml:Cid,1,3)),.T.))
				If SF2->F2_STATUS == "1"
					RecLock("SF2")
					SF2->F2_FIMP := "S"
	
					If !Empty(oXml:cNota)	
						SF2->F2_NFELETR := PadR(oXml:cNota,Len(SF2->F2_DOC))
					EndIf
					MsUnlock()						
				ElseIf SF2->F2_STATUS == "2"//se transmissao de nota cancelada atualizo os registros no SF3 para indicar que ja foi cancelada

					cChaveF3 := xFilial("SF3")+DTOS(SF2->F2_EMISSAO)+SubStr(SF2->F2_DOC+Space(03),1,9)+SF2->F2_SERIE+SF2->F2_PESSOA
					If SF3->( MsSeek(cChaveF3) )
						While SF3->( !Eof() .And. cChaveF3 == xFilial("SF3")+DTOS(SF2->F2_EMISSAO)+SubStr(SF2->F2_DOC+Space(03),1,9)+SF2->F2_SERIE+SF2->F2_PESSOA )
							RecLock("SF3",.F.)
							SF3->F3_CODRSEF := "C"
							SF3->( MsUnLock() )
							SF3->( DbSkip() )
						EndDo
					EndIf

				EndIf

			EndIf  
		EndIf		
		
		If lAuto
			//Não é necessário fazer mais nada caso seja automatico.
		ElseIf lRestCall
			//Definindo o status
			If oXml:nStatus != 7
				If oXml:nStatus == 6
					cStatus := "1"
				ElseIf oXml:nStatus == 2 .or. oXml:nStatus == 4
					cStatus := "2"
				Else
					cStatus := "3"
				EndIf
			ElseIf oXml:nStatusCanc == 2
				cStatus := "1"
			ElseIf oXml:nStatusCanc == 1
				cStatus := "2"
			Else
				cStatus := "3"
			EndIf

			If !lOpened
				lOpened := .T.
				cJson += '{"invoices":['
			Else
				cJson += ","
			Endif

			lRet := .T.

			cJson += '{"id":"' + SF2->(Encode64(cNota+","+cSerie+","+(cAlias)->&(cPref+"_PESSOA")))
			cJson += '","type":2'
			cJson += ',"serie":'  + SmTrimJson(cSerie)
			cJson += ',"invoice":' + SmTrimJson(oXml:cNOTA)
			cJson += ',"environment":' + SmTrimJson(oXml:nAMBIENTE) 
			cJson += ',"modality":' + SmTrimJson(aListaMon[i][4]) 
			cJson += ',"protocol":'  + SmTrimJson(oXml:cPROTOCOLO)
			cJson += ',"recomendation":' + SmTrimJson(oXml:cRECOMENDACAO)
			cJson += ',"status":' + SmTrimJson(cStatus)
			cJson += ',"schema":' + SmTrimJson(DetSchema(cIdEnt, cCodMun, oXml:cID,2))
			cJson += '}'
		Else
	    	aadd(aListBox,{ IIf(Empty(oXml:cPROTOCOLO),oNo,oOk),;
	    					oXml:cID,;
	    					IIf(oXml:nAMBIENTE==1,STR0056,STR0057),; //"Produção"###"Homologação"
	    					STR0058,; //"Normal"###"Contingência"
	    					oXml:cPROTOCOLO,;
	    					PadR(oXml:cRECOMENDACAO,250),;
	    					oXml:cRPS,;
	    					oXml:cNOTA,;
	    					aMsg})
	    EndIf
    Next nX
	End Transaction 
    If lRestCall
    	If lRet
    		If lOpened
    			cJson += ']}'
    		Else
    			cJson += '{"invoices":[]}'
    		EndIf
    		SmRestResponse(cJson)
    	EndIf
	ElseIf Empty(aListBox)
    	Aviso("NFS-e",STR0106,{STR0114})
    EndIf    
ElseIf !lRestCall
	Aviso("NFS-e",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0114},3)
EndIf
Return(aListBox)
                                     
Static Function Bt2NFSeMnt(aMsg)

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
	
	DEFINE MSDIALOG oDlg TITLE "NFS-e" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
	@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox Fields HEADER "Cod Erro", "Mensagem"; 
						SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
	oListBox:SetArray( aMsg )
	oListBox:bLine := { || { aMsg[ oListBox:nAT,1 ],aMsg[ oListBox:nAT,2 ]} }
	@ aPosObj[2,1],aPosObj[2,4]-030 BUTTON oBtn1 PROMPT STR0114         ACTION oDlg:End() OF oDlg PIXEL SIZE 028,011
	ACTIVATE MSDIALOG oDlg
EndIf
Return(.T.)
                                                                                        
Static Function GENLoadTXT(cFileImp)
Local cTexto     := ""
Local cNewFile   := ""
Local cExt       := "" 
//Local cRootPath  := GetSrvProfString("RootPath","")
Local cStartPath := GetSrvProfString("StartPath","")
Local nHandle    := 0
Local nTamanho   := 0
Local cDrive     := ""
Local cPath		 :=	""
Local lCopied	 :=	.F.                     


cStartPath := StrTran(cStartPath,"/","\")
cStartPath +=If(Right(cStartPath,1)=="\","","\")

cFileOrig:= Alltrim(cFileImp)
If Substr(cFileImp,1,1) == "\"
//	cFileImp := AllTrim(cRootPath)+Alltrim(cFileImp)
EndIf    

SplitPath(cFileOrig,@cDrive,@cPath, @cNewFile,@cExt)

cNewFile	:=	cNewFile+cExt
If Empty(cDrive)
	lCopied := __CopyFile(cFileImp, cStartPath+cNewFile) 
Else
	lCopied := CpyT2S(cFileImp,cStartPath)
EndIf		

If lCopied
	nHandle 	:= 	FOpen(cNewFile)
	If nHandle > 0
		nTamanho := Fseek(nHandle,0,FS_END)
		FSeek(nHandle,0,FS_SET)
		FRead(nHandle,@cTexto,nTamanho)
		FClose(nHandle)
		FErase(cNewFile)
	Else
	   	cAviso := "Falha ao tentar obter acesso ao arquivo "+cNewFile
	   	Aviso("NFS-e",cAviso,{"OK"},3)
	EndIf

Else                                         
   	cAviso := "Falha ao tentar copiar o arquivo "+cNewFile +CRLF
   	cAviso += "para o diretorio raiz do FIRST."
  	Aviso("NFS-e",cAviso,{"OK"},3)	
EndIf	

If lCopied
	FErase(cNewFile)
EndIf

Return(cTexto)

Function Fisa022Ok(cCodMun,nOpcAuto)
Local lRet := !Empty( TipoNFe(cCodMun) )

DEfault nOpcAuto := 0

If !lRet
	If nOpcAuto == 0
		Aviso("NFS-e","Este municipio nao esta preparado para Nf de servico.",{"Ok"},3)
	Endif
EndIf

Return(lRet)

Static Function SetParams(cIdEnt, cUrl, cCodMun, cAmbienteNFSe, cModNFSE, cVersaoNFSe, cCodSIAFI, cCnpJAut, cUsuario, cSenha, nGrava,cAEDFe,cModelo, cChaveAut, nType)
	Local lRestCall     := !Empty(SmRestContent())
	Local lRet       	:= .T.
	Local oWs        	:= Nil     
	Local oWS2		 	:= Nil
	Local lOk        	:= .F.
	Local cMetodServ := "N" //Parâmetro MV_ENVSINC no protheus.
	Local cMaxLote		:= "1"
	Local cJson

	Default cUsuario	:= ""
	Default cSenha		:= ""  
	
	Default nGrava		:= 2
	Default cAEDFe		:= ""
	Default cModelo		:= ""
	// Tratamento para Osasco - SP
	Default cChaveAut	:= ""
	DEFAULT nType := 1
	
	Private oWsTMP
	
	oWS                       := WsNFSE001():New()
	oWS:cUSERTOKEN            := "TOTVS"
	oWS:cID_ENT               := cIdEnt
	oWS:_URL                  := AllTrim(cURL)+"/NFSE001.apw"
	oWS:cCODMUN               := cCodMun
	oWS:nAmbienteNFSe         := IIF(nType == 1, Val(Substr(cAmbienteNFSe,1,1)), nil)
	oWS:nModNFSE			     := IIF(nType == 1, Val(cModNFSE), nil)
	oWS:cVersaoNFSe           := cVersaoNFSe
	oWS:cCodMun               := cCodMun
	oWS:cCodSIAFI             := cCodSIAFI
	oWS:cUso                  := "NFSE"
	oWS:cMaxLote              := cMaxLote
	If cCodMun $ "3106200-3136702-3205309" //Tratamento para Belo Horizonte - MG e Juiz de Fora - MG
		oWS:cEnvSinc              := cMetodServ
	Endif
	
	oWsTMP := oWs
	
	If ( cCodMun $ "3503307-3541406-3515004-3538709-3300704-1400100-3156700-4303905-4307906-4314407-3302403-2803500-4208450-3148103" .Or. cModelo == "004") .And. cVerTSS >= "1.33" // Osasco - Campo Bom-RS - Farroupilha-RS e SIMPLISS
		oWS:cLogin := IIF(nType == 1, AllTrim(cUsuario), nil)
		oWS:cPass  := IIF(nType == 1, AllTrim(cSenha), nil)
	ElseIf cCodMun == "4205407"
		oWS:cAutorizacao := IIF(nType == 1, Alltrim(cAEDFe), nil)
	//Tratamento para Osasco - SP
	ElseIf cCodMun $ "3534401-"+Fisa022Cod("009")+Fisa022Cod("010")
		oWS:cChaveAutenticacao := IIF(nType == 1, Alltrim(cChaveAut), nil)
	ElseIf cCodMun $ "4113700-3506003" 
		oWS:cLogin := IIF(nType == 1, AllTrim(cUsuario), nil)
		oWS:cPass  := IIF(nType == 1, AllTrim(cSenha), nil)
		If cCodMun <> "3506003"
			oWS:cAutorizacao := IIF(nType == 1, Alltrim(cAEDFe), nil)
		EndIf	
	Endif

	If cVerTss >= "1.22"
		IF nType == 1
			cCnpJAut := StrTran(cCnpJAut,".","")
			cCnpJAut := StrTran(cCnpJAut,"/","")
			cCnpJAut := StrTran(cCnpJAut,"-","")						
			oWS:nCNPJAut := Val(cCnpJAut)
		EndIf
	EndIf
	
	lOk := oWS:CFGambNFSE001()
	
	If lRestCall .And. lOk
		lRet := lOk
		If nType == 1
			
			cJson := ',"nfse":{'
			cJson += '"SIAFI":' + SmTrimJson(oWS:cCodSIAFI)
			cJson += ',"CNPJ":' + SmTrimJson(cValToChar(oWS:nCNPJAut))
			cJson += ',"environment":' + SmTrimJson(oWS:nAmbienteNFSe)
			cJson += ',"version":' + SmTrimJson(oWS:cVersaoNFSe)
			cJson += ',"version":' + SmTrimJson(oWS:cVersaoNFSe)
			cJson += ',"user":' + SmTrimJson(oWS:cLogin)
			cJson += ',"password":' + SmTrimJson("***********")
			cJson += ',"AEDFe":' + SmTrimJson(oWS:cAutorizacao)
			cJson += ',"authenticationKey":' + SmTrimJson(oWS:cChaveAutenticacao)
			cJson += '}}'
			
			//grava em cache as configurações do TSS
			SmCacheTSS("NFSEPARAM", cIdEnt, cJson)
		EndIf
	ElseIf lOk 
		oRetorno := oWS:cCFGambNFSE001RESULT
		Aviso("NFS-e",Capital(oRetorno),{STR0114},3)
    Else
    	cMsg :=(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
		Aviso("NFS-e",cMsg,{STR0114},3)		
    EndIf

	if ( cCodMun $ Fisa022Cod( "101" ) .or. cCodMun $ Fisa022Cod( "102" ) .or. ( cCodMun $ GetMunNFT() .And. cEntSai == "0"  ) ) 
	
		oWs2 := WsSpedCfgNFe():New()
		oWs2:cUSERTOKEN      := "TOTVS"
		oWS2:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"	
		oWS2:lftpEnable      := if(nGrava==2,.F.,.T.)
		
		if !( execWSRet( oWS2 ,"tssCfgFTP" ) )
			If lRestCall
				Help(2, "ERROR", cMsg, "")
				lRet := .F.
			Else
		    	cMsg := (IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
				Aviso("NFS-e",cMsg,{STR0114},3)		
			EndIf
		endif
		
	endif           
       
Return (lRet)
                       
//Funcao para retornar o Codigo SIAFI a partir do Cod IBGE

Function GetMunSiaf(cCodMun)
Local cSiafi := Space(4)
Default cCodMun := ""
              
Do Case
    Case cCodMun =="3509502"//Campinas
   		cSiafi := "6291"
   	Case cCodMun =="3170206"//Uberlandia
			cSiafi := "5403"
	Case cCodMun =="3106200"  //Belo Horizonte - MG
		cSiafi := "4123"
	Case cCodMun == "3552205" // Sorocaba
		cSiafi := "7145"
	Case cCodMun == "3304557" // Rio de Janeiro
		cSiafi := "6001"
   	Case cCodMun =="2927408"   //Salvador - BA
		cSiafi   := "3849"    
   	Case cCodMun =="4106902"   //Curitiba  - PR
		cSiafi   := "7535"	
   	Case cCodMun =="3303500"   //Nova Iguaçu  - RJ
		cSiafi   := "5869"	
	Case cCodMun =="3115300"   //Cataguases- MG
		cSiafi   := "4305"
	Case cCodMun =="3170107"   //Uberaba- MG
		cSiafi   := "5401"
	Case cCodMun =="2704302"   //MAceio- AL
		cSiafi   := Space(4)
	Case cCodMun =="2507507"   //Joao Pessoa-PB
		cSiafi   := "2051"
	Case cCodMun =="3547809"   //Sto André  - SP
		cSiafi   := "7057"
	Case cCodMun =="2111300"   //Sâo Luiz - MA
		cSiafi   := "0921"
	Case cCodMun =="2611606"   //Recife  - PE
		cSiafi   := "2531"
	Case cCodMun =="3501608"   //Americana-SP
		cSiafi   := "6131"
 	Case cCodMun =="3136207"  // Joao Monlevade - MG
   		cSiafi   := "4723" 
	Case cCodMun =="3550308"  // Sao Paulo - Sp
   		cSiafi   := "7107" 
	Case cCodMun =="3132404"  // Itajuba - MG
   		cSiafi   := "4647" 
	Case cCodMun == "5002704"  // Campo Grande - MS                  
		cSiafi   := "9051" 
	Case cCodMun =="2304400"  // Fortaleza- CE
   		cSiafi   := "1389" 
	Case cCodMun =="4209102"  // Joinville / SC
   		cSiafi   := "8179" 
	Case cCodMun =="3543402"  //Ribeirão Preto - SP
		cSiafi   := "6969"
	Case cCodMun == "3301702" //Duque de Caxias - RJ
		cSiafi   := "5833"
	Case cCodMun == "2604106" // Caruaru - PE
		cSiafi := "2381"
	Case cCodMun == "3513009" //Cotia - SP
		cSiafi   := "6361"
	Case cCodMun =="2607208"  // Ipojuca - PE
   		cSiafi   := "2443" 
	Case cCodMun =="5201108"  // Anapolis - GO
   		cSiafi   := "9221" 
	Case cCodMun =="3548708"  // Sao Bernardo do Campo - SP
   		cSiafi   := "7075" 
	Case cCodMun == "3513801" // Diadema - SP
		cSiafi   := "6377"
    Case cCodMun == "3525904" // Jundiai - SP
      	cSiafi   := "6619"
	Case cCodMun == "4104808" // Cascavel - PR
		cSiafi   := "7493"
	Case cCodMun == "2800308" 	 // Aracaju - SE
		cSiafi	 :=	"3107"
	Case  cCodMun == "3168705"	  // Timoteo - MG
		cSiafi	 := "5373"
	Case  cCodMun == "4106407"	  // Cornélio Procópio - PR
		cSiafi	 := "7525"
	Case  cCodMun == "5103403"	  // Cuiabá - MT
		cSiafi	 := "9067"
	Case  cCodMun == "3518701"	  // Guarujá - SP
		cSiafi	 := "6475"
	Case  cCodMun == "1302603"	  // Manaus - AM
		cSiafi	 := "0255"	
	Case  cCodMun == "3156700"	  // Sabará - MG
		cSiafi	 := "5133"
	Case  cCodMun == "4318002"	  // São Borja - RS
		cSiafi	 := "8863"
	Case  cCodMun == "3549904"	  // São José dos Campos - SP
		cSiafi	 := "7099"			
	Case  cCodMun == "3503307"	  // Araras -SP
		cSiafi	 := "6401"
	Case  cCodMun == "3515004"	  // Embu das Artes -SP
		cSiafi	 := "6401"
	Case  cCodMun == "3303302"	  // Niteroi - RJ
		cSiafi	 := "5865"			
	Case  cCodMun == "3549805"    // São José do Rio Preto - SP
		cSiafi   := "7097"  
	Case  cCodMun == "3548500"    // Santos - SP
		cSiafi   := "7071"
	Case  cCodMun == "3300407"    // Barra Mansa - RJ
		cSiafi   := "5807"	
	Case  cCodMun == "3147105"    // Pará de Minas - MG
		cSiafi   := "4941" 		
	Case  cCodMun == "4118204"    // Paranaguá - PR
		cSiafi   := "7745"
	Case  cCodMun == "3534401"    // Osasco - SP
		cSiafi   := "6789"
	Case  cCodMun == "3541406"    // Presidente Prudente - SP
		cSiafi   := "6929" 
	Case cCodMun == "3205002"	  // SERRA - ES
		cSiafi   := "5699"
	Case cCodMun == "3106705"     // Betim - MG
		cSiafi	 := "4133"
	OtherWise 
		cSiafi := Space(4)
EndCase     
Return(cSiafi)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SelectNotas³Autor  ³ Rafael Almeida      ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega o array com as notas para o processamento da NFSe.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fisa022                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SelectNotas(cNotaIni,cNotaFin,cSerie,aNotas)                

Local	nX			:= 0

Default	cNotaIni	:= Space(Len(CriaVar("SF2","F2_DOC")))
Default	cNotaFin    := Replicate("9",Len(CriaVar("SF2","F2_DOC")))
Default	cSerie		:= Space(Len(CriaVar("SF2","F2_SERIE")))
Default	aNotas		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade da rotina caso exista filtro             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF2")
dbClearFilter()
RetIndex("SF2")

ProcRegua(Val(cNotaFin)-Val(cNotaIni)+1)
dbSelectArea("SF2")
dbSetOrder(1)
dbSeek(xFilial("SF2")+cNotaIni+cSerie,.T.)
dbSelectArea("SF3")
dbSetOrder(1)

While !Eof() .And. xFilial("SF2") == SF2->F2_FILIAL .And.;
	SF2->F2_SERIE == cSerie .And.;
	SF2->F2_DOC >= cNotaIni .And.;
	SF2->F2_DOC <= cNotaFin 
	
	//Não processo as notas canceladas e que não possuam o ISS escriturado.
	If SF2->F2_STATUS == "2" .Or. !CheckF3ISS(SF2->F2_PESSOA,SF2->F2_DOC,SF2->F2_SERIE,.T.)
		SF2->(dbSkip())                                                
		Loop				
	EndIf     

		

	IncProc("(1/2) "+STR0022+SF2->F2_DOC) //"Preparando nota: "
	
	aadd(aNotas,{})	
	nX := Len(aNotas)
	aadd(aNotas[nX],"1")// 0 = Entradas, 1 = Saídas
	aadd(aNotas[nX],SF2->F2_EMISSAO)
	aadd(aNotas[nX],SF2->F2_SERIE)
	aadd(aNotas[nX],SF2->F2_DOC)
	aadd(aNotas[nX],SF2->F2_PESSOA)
	aadd(aNotas[nX],"")//Loja do Protheus - Não apagar Rafael Almeida 18/02/09
	aadd(aNotas[nX],AModNot("SPED"))


	SF2->(dbSkip())
EndDo
          
Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FISA022   ºAutor  ³Microsiga           º Data ³  05/17/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fis022MntC()
Local aPerg   := {}
Local cCodMun := aCadFil[3][1][16]
Local cParMnt := cFilAnt+"Fis022MntC"
Local aParam  := {ctod("//"),ctod("//")}

aadd(aPerg,{1,"Data Inicial do Canc.",aParam[01],"99/99/99",".T.","",".T.",30,.T.}) //"DATA INICIAL"
aadd(aPerg,{1,"Data Final do Canc.",aParam[02],"99/99/99",".T.","",".T.",30,.T.}) //"DATA FINAL"

aParam[01] := ParamLoad(cParMnt,aPerg,1,aParam[01])
aParam[02] := ParamLoad(cParMnt,aPerg,2,aParam[02])

If ParamBox(aPerg,"NFS-e",@aParam,,,,,,,cParMnt,.T.,.T.) 
	Processa({ || Fis022MtC() },"Espere...","Processando Dados...")
EndIf  

Return()  
                                                                                                                                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FISA022   ºAutor  ³Microsiga           º Data ³  05/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Fis022MtC()

Local cCadastro := ""
Local nCount   := 0
Local nOpca    := 0
Local cFiltro  := ""
Local aArrayF3 := {}
Local lTodas   := .F.
Local oOk      := LoadBitmap( GetResources(), "LBOK")
Local oNo      := LoadBitmap( GetResources(), "LBNO")
Local oBrw
Local oDlg
cFiltro := UnquotTran("F3_FILIAL== ?xFilial('SF3')? .AND. DToS(F3_DTCANC) >= ?MV_PAR01? .AND. DToS(F3_DTCANC) <= ?MV_PAR02? .AND. (Empty(F3_CODRSEF) .Or. AllTrim(F3_CODRSEF) == 'S') .And. !Empty(F3_DTCANC)")

SF3->( DbSetOrder( 1 ) )
SF3->( dbSetFilter({|| &cFiltro },cFiltro)  ) 
SF3->( dbGoTop() )

If SF3->( Eof() )
	Help(2,"TRANS.CANC","Não foi localizada nenhuma nota cancelada no período informado.","Verifique se a nota ja foi transmitida para prefeitura, se foi autorizada e se o Documento de Saída ja foi cancelado.")
Else
	Do While SF3->( !Eof() )
		Aadd( aArrayF3,{ .F. , SF3->F3_NFISCAL, SF3->F3_SERIE, SF3->F3_CLIEFOR, DtoC(SF3->F3_EMISSAO), DtoC(SF3->F3_DTCANC), SF3->F3_CODRSEF, SF3->( Recno() ) } ) 
		SF3->( DbSkip() )
	EndDo
EndIf
SF3->( DbClearFilter() )

If Len(aArrayF3) > 0
	DEFINE MSDIALOG oDlg FROM 20, 20  TO 730,871 TITLE " Transmissão de cancelamento de notas:" PIXEL //" Transmissão de cancelamento de notas:"
		
		@ 20,12 CHECKBOX oTodos VAR lTodas PROMPT "Marca todos" SIZE 53,8 PIXEL ;
				ON CHANGE {|| nCount := 0 ,aEval(aArrayF3,{|x| nCount++, aArrayF3[nCount,1] := !aArrayF3[nCount,1] }),oBrw:Refresh() } //"Selecionar Todas"
		                  
		@ 29,3 LISTBOX oBrw Fields HEADER "","NF Fiscal","Serie","Cliente","Dt.Emissao","Dt Canc." ;  //"NF Fiscal","Serie","Cliente","Dt.Emissao","Dt Canc."
		SIZE 420,310 ON DBLCLICK (aArrayF3[oBrw:nAt,1] := !aArrayF3[oBrw:nAt,1] ) PIXEL
		oBrw:SetArray( aArrayF3 )
		oBrw:bLine := { || { If(aArrayF3[ oBrw:nAT,1 ],oOk,oNo) ,aArrayF3[ oBrw:nAT,2 ],aArrayF3[ oBrw:nAT,3 ],aArrayF3[ oBrw:nAT,4 ],aArrayF3[ oBrw:nAT,5 ],aArrayF3[ oBrw:nAT,6 ]  } }
		                                             
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
EndIf

		
If nOpca == 1
	Fisa022Can(aArrayF3)
Endif

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FISA022   ºAutor  ³Microsiga           º Data ³  05/17/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FisaCanc(aNotas,cNotasOk)

Local lMsErroAuto := .F.
Local oWs 
Local nX        := 0
Local nCount    := 0
Local aArea     := SF3->( GetArea()  )
Local cRetorno  := ""
Local cCodMun   := aCadFil[3][1][16]
Local nLinha    := 0

ProcRegua(Len(aNotas))
                                               
If Len(aNotas)>0 .And. aScan(aNotas,{|x| x[1] == .T. } ) > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Transmite as NFSe canceladas                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWs:= WsNFSE001():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/NFSE001.apw"
	oWs:cCodMun    := cCodMun 
	
	oWs:oWSNFSE:oWSNotas := NFSE001_ARRAYOFNFSES1():New()
	 
	For nX := 1 To Len(aNotas)
		If aNotas[nX,1]
			IncProc("(2/2) "+"Transmitindo Nota Fiscal Cancelada"+aNotas[nX][2]) //"Transmitindo Nota Fiscal Cancelada: "
		
			aadd(oWs:oWsNFSE:oWsNotas:oWsnfses1, NFSE001_NFSES1():New())
			nLinha := Len( oWs:oWsNFSE:oWsNotas:oWsnfses1 )
			oWs:oWsNFSE:oWsNotas:oWsnfses1[nLinha]:cCodMun := cCodMun
			oWs:oWsNFSE:oWsNotas:oWsnfses1[nLinha]:cId     := aNotas[nX][3]+aNotas[nX][2]
			oWs:oWsNFSE:oWsNotas:oWsnfses1[nLinha]:cXml    := " "

		EndIf
	Next nX 

        
	lOk := oWS:CancelaNFSE001()           
	If lOk 	
		oRetCanc := oWS:OWSCancelaNFSE001RESULT
		
		IF !Empty(oRetCanc:OWSID:CSTRING)
			For Nx := 1 to len(oRetCanc:OWSID:CSTRING)
				cNotasOk += oRetCanc:OWSID:CSTRING[nx] + CRLF
			Next 
		Else
			cNotasOk := "Uma ou mais notas nao puderam ser transmitidas:"+CRLF
			cNotasOk += "Verifique as notas processadas."
		EndIf

    Else
    	cMsg :=(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
    EndIf 
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atuzaliza os status das notas                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk 
		DbSelectArea("SF3")
		DbSetOrder(5)
		For nCount := 1 to Len(aNotas)
			If aNotas[nCount,1]
				SF3->( DbGoTo( aNotas[nCount,8] ) )
				RecLock("SF3")
				SF3->F3_CODRSEF := "S"
				SF3->( MsUnlock() )
			EndIf			
		Next nCount
	EndIf
EndIf

RestArea(aArea)   

Return(cRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FISA022   ºAutor  ³Microsiga           º Data ³  05/14/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function Fisa022Can(aArrayF3)

Local aArea       := GetArea()
Local aPerg       := {}
Local cAlias      := "SF2"
Local cNotasOk    := ""

Processa( {|| FisaCanc(aArrayF3,@cNotasOk)}, "Aguarde...","(1/2) Verificando dados...", .T. )
If Empty(cNotasOk)	
	Aviso("NFS-e","Nenhuma Nota foi Cancelada.",{'Fechar'},3)
Else
	Aviso("NFS-e","Notas Canceladas:" +CRLF+ cNotasOk,{'Fechar'},3)
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ShowMemo  ºAutor  ³Wellington A Santos º Data ³  02/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra mensagem com scroll                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ShowMemo(cMsg)
Local oDlg
Local cMemo
Local cFile    :=""
Local cMask    := STR0043 //"Arquivos Texto (*.TXT) |*.txt|"
Local oFont 
Local cStartPath := GetSrvProfString("Startpath","")
Local cFileLog := Criatrab(,.f.)+".LOG"
cMemo := cMsg

	DEFINE FONT oFont NAME "Courier New" SIZE 5,0   //6,15

	DEFINE MSDIALOG oDlg TITLE "Mensagem" From 3,0 to 340,417 PIXEL

	@ 5,5 GET oMemo  VAR cMemo MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,OemToAnsi(STR0044)),If(cFile="",.t.,MemoWrite(cFile,cMemo)),oDlg:End()) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."

	ACTIVATE MSDIALOG oDlg CENTER




Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |DetSchema ³ Autor ³ Roberto Souza         ³ Data ³11/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe detalhe de schema.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function DetSchema(cIdEnt,cCodMun,cIdNFe,nTipo)
Local lRestCall := !Empty(SmRestContent())
Local cURL      := PadR(GetMV("MV_SPEDURL"),250) 
Local oWS
Local cMsg     := ""
Local cRet     := ""
DEFAULT nTipo  := 1

	oWS := WsNFSE001():New()
	oWS:cUSERTOKEN            := "TOTVS"
	oWS:cID_ENT               := cIdEnt
	oWS:cCodMun               := cCodMun
	oWS:_URL                  := AllTrim(cURL)+"/NFSE001.apw"
	oWS:nDIASPARAEXCLUSAO     := 0
    oWS:OWSNFSEID:OWSNOTAS    := NFSe001_ARRAYOFNFSESID1():New()
      
		aadd(oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1,NFSE001_NFSES1():New())
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:CCODMUN  := cCodMun
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:cID      := cIdNFe
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:cXML     := " "
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:CNFSECANCELADA := " "               

If oWS:RETORNANFSE()

	If Len(oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5) > 0
		If nTipo == 1
			If !lRestCall
				Do Case
					Case oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFECANCELADA <> Nil
						ShowMemo( oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFECANCELADA:cXML )
					OtherWise
						ShowMemo ( oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFE:cXMLERP )	
				EndCase
			EndIf
		Else
			cMsg := AllTrim(oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFE:cXMLERP)
			If !Empty(cMsg)
				ShowMemo( cMsg )		
				oWS := WsNFSE001():New()
				oWS:cUSERTOKEN     := "TOTVS"
				oWS:cID_ENT        := cIdEnt
				oWS:cCodMun        := cCodMun

				oWs:oWsNF:oWSNOTAS:=  NFSE001_ARRAYOFNF001():New()
				aadd(oWs:oWsNF:oWSNOTAS:OWSNF001,NFSE001_NF001():New())

				oWs:oWsNF:oWSNOTAS:oWSNF001[1]:CID := cIdNfe
				oWs:oWsNF:oWSNOTAS:oWSNF001[1]:Cxml:= EncodeUtf8(cMsg)
				oWS:_URL                             := AllTrim(cURL)+"/NFSE001.apw"
				If oWS:SchemaX()
					If Empty(oWS:OWSSCHEMAXRESULT:OWSNFSES4[1]:cMENSAGEM)
						If !lRestcall
							Aviso("NFSE",STR0091,{STR0114})
						Endif
					ElseIf lRestCall
						cRet := oWS:OWSSCHEMAXRESULT:OWSNFSES4[1]:cMENSAGEM
					Else
						ShowMemo( oWS:OWSSCHEMAXRESULT:OWSNFSES4[1]:cMENSAGEM )
					EndIf
				ElseIf !lRestcall
					Aviso("NFSE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0114},3)
				EndIf
			EndIf
		EndIf
	EndIf
ElseIf !lRestCall
	ShowMemo( IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)) )
EndIf


Return IIF(!lRestCall, nil, cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IsNSeRead³ Autor ³Cleber Stenio           ³ Data ³28.03.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se os Parametros da NSe foram preenchidos.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Regime Tibutação                                     ³±±
±±³          ³ExpC2: Simples Nacional                                     ³±±
±±³          ³ExpC3: Incentivador Cultural                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IsNSeRead(nTrib,nSimples,nIncent)

Local oWS
Local cIdEnt   := ""
Local cURL     := PadR(GetMv("MV_SPEDURL"),250)
Local lRetorno := .T.
cUrl := Iif(!Empty(cUrl),cUrl,PadR("http://",250))

cIdEnt := AllTrim(GetIdEnt())
If !Empty(cIdEnt)
		oWs:= WsSpedCfgNFe():New()
		oWs:cUSERTOKEN      := "TOTVS"
		oWs:cID_ENT         := cIdEnt
		oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWs:oWSPARNSE                      := SPEDCFGNFE_PARAMNSE():New()
		oWs:oWSPARNSE:cIncCult             := AllTrim(Str(nIncent))
		oWs:oWSPARNSE:cRegTrib             := AllTrim(Str(nTrib))
		oWs:oWSPARNSE:cSimpNac             := AllTrim(Str(nSimples))
		If oWs:CfgParamNSe()
			Aviso("SPED",oWS:cCfgParamNSEResult,{"Ok"},3)
		Else
			lRetorno := .F.
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)
		EndIf
EndIf
Return(lRetorno)
Function Fisa022Cod(cCodServ, cVerTss)

Local cRet := ""               

Local oWs

oWS:= WsNFSE001():New()
oWs:cUSERTOKEN   := "TOTVS"
oWs:cID_ENT      := cIdEnt 
oWs:cCSERVICO    := cCodServ 
oWS:_URL         := AllTrim(cURL)+"/NFSE001.apw"   

If ExecWSRet(oWs,"RETMUNSERV")
	cRet := oWs:CRETMUNSERVRESULT            
EndIf   

oWs := Nil	

Return cRet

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

Function GetMunNFT()
	
	Local cCodMun:="3550308" //Sao Paulo
	                   
	cRetorno:= cCodMun
 		
Return cRetorno

Function CheckF3ISS(cClieFor,cNota,cSerie,lAviso)    
Local lIss	:= .F.             
DEFAULT	lAviso := .F.
aAreaAnt	:= SF3->(GETAREA())


DbSelectArea("SF3")
SF3->(DbGoTop())
SF3->(DbSetOrder(4))

If DbSeek(xFilial("SF3")+cClieFor+cNota+cSerie)
	While !SF3->(EOF()) .And. xFilial("SF3") == SF3->F3_FILIAL .And. SF3->F3_CLIEFOR == cClieFor .And. SF3->F3_NFISCAL == cNota .And. SF3->F3_SERIE == cSerie
		If SF3->F3_TIPO = "S"
			lISS	:=	.T.    
			Exit
		EndIf  
		SF3->(DbSkip())
	EndDo	
EndIf 

If !lIss .And. lAviso  
	Help(2,"LIVROISS", "A nota " + alltrim(cNota) + " não pode ser transmitida, pois não possui ISS escriturado.","Verifique o cadastro do TES.")
EndIf

If Len(aAreaAnt) >0
	RestArea(aAreaAnt)
EndIf
Return lIss

/*/{Protheus.doc} SelInsMun
Função que retorna o código do município, através de seleção por consulta padrão.

@author Rafael Santos Machado
@since 03/02/2014
@version 1.0
/*/

Function SelInsMun()
Local aParam      := {}
Local cNomPerg    := "FISA022"
Local cRet        := ""

DicQuest(aParam, , "XX2_INSMUN",.T.,,,,,,,,{10})

If ShowParams(aParam, cNomPerg, "Seleção de IM")
	cRet := MV_PAR01
EndIf  

Return cRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} UsaAidfRps
retorna se utiliza AIDF 

@author Karyna Rainho
@since 05.02.2014
@version 1.0 

@param cCodMun		codigo do Municipio 		


@Return lRet	
				
/*/
//-----------------------------------------------------------------------
function UsaAidfRps(cCodmun)

Local lRet := .F.
 
If cCodmun $ "3134202-3524006"
	lRet := .T. 
EndIf 
 
Return lRet


//-----------------------------------------------------------------------

static function geraArqNFSe(cIdEnt,cCodMun,aRemessa,nForca,cNotasOk, cGravaDest)				
	local aNtXml    := {}
	local cNtXml    := ""
	local cFin      := ""
	local nX        := 0
  
    default nForca	:= 1
    				
	for nX := 1 to len(aRemessa)
		cNtXml+= aRemessa[nX, 3]+aRemessa[nX, 4]+CRLF					
		aadd(aNtXml, { 	aRemessa[nX, 3] ;
					,	aRemessa[nX, 4] ;
					,	aRemessa[nX, 5] ;
					,	"" ; //Loja
					,	"" ;
			})
	next
	cNotasOk += Fisa022XML(cIdEnt, cCodMun, aRemessa[1, 3], aRemessa[1, 4], aTail(aRemessa)[4], cNtXml, aNtXml, nForca, cGravaDest)

return

Function Fisa022XML(cIdEnt, cCodMun, cSerie, cNotaini, cNotaFin, cNtXml, aNtXml, nForca, cGravaDest)

Local cNotasOk	:= ""
Local cIDTHREAD	:= ""
Local cBarra	:= If(isSrvUnix(),"/","\")  
Local cPath		:= ""
Local cDest     := JustChars(Upper(Alltrim(oFilial:Get("CNPJ"))), "0123456789")
Local cOk       := ""
Local cError    := ""
Local cXml      := ""

Local lFTP      := GetMV("MV_FTPNFSE")
Local lOk		:= .F.  
Local lDownload	:= .F. 

Local nCount	:= 0 
Local nY

Local oWs  

DEFAULT nForca		:= 1

If lFTP
	cGravaDest := addbs(cGravaDest)
	
	oWS := WsNFSE001():New()
	oWS:cUSERTOKEN		:= "TOTVS"
	oWS:cID_ENT			:= cIdEnt
	oWS:cDEST			:= cDest
	oWS:lREPROC			:= If(nForca==1,.T.,.F.)
	oWS:_URL			:= AllTrim(cURL)+"/NFSE001.apw"
	
	oWS:oWSNFSEARR:OWSNOTAS     := NFSE001_ARRAYOFNFSESID1():New()  
	
	oWS:cIDINICIAL	 	:= cSerie+cNotaini
	oWS:cIDFINAL		:= cSerie+cNotafin	
	
	lOk 		:= ExecWSRet( oWS ,"GeraArqImp" )
	cIDTHREAD	:= oWS:CGERAARQIMPRESULT
	
	if ( lOk )
	
		oWs := WsSpedCfgNFe():New()
		oWs:cUSERTOKEN      := "TOTVS"
		oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"	 
		oWS:lftpEnable      := nil
	
		if ( execWSRet( oWS ,"tssCfgFTP" ) .And. oWS:lTSSCFGFTPRESULT ) 
	
			cTss := strTran(upper(AllTrim(cURL)),"HTTP://","")
	
			if ( AT( ":" , cTss ) > 0 )
				cTss := substr(cTss,1,AT( ":" , cTss )-1)
			else
				cTss := substr(cTss,1,AT( "/" , cTss )-1)
			endif
	
			while nCount < 5
	
				if FTPCONNECT ( cTss , 21 ,"Anonymous", "Anonymous" )
	
					if FTPDIRCHANGE ( "/arqger/" + cCodMun ) 
	
						aRetDir := FTPDIRECTORY ( "*.*" , ) 
	
						if ( !empty(aRetDir) )
	
						    for nY := 1 to len(aRetDir)
	
						    	if cDest $ upper(aRetDir[nY][1])
						    		cPath := getSrvProfString("StartPath","")
	
									if ( substr(cPath,len(cPath),1) <> cBarra )
										cPath := cPath + cBarra
									endif
	
							    	if FTPDOWNLOAD ( allTrim(cPath) + aRetDir[nY][1], aRetDir[nY][1])
									   	If ( CpyS2T( allTrim(cPath) + aRetDir[nY][1], cGravaDest, .F. ) )
											lDownload := .T.
											FErase(allTrim(cPath) + aRetDir[nY][1])
										else
											FErase(allTrim(cPath) + aRetDir[nY][1])
										EndIf
							   		EndIf
	
						    	endif
	
						    next nY
	
						endif
	
					EndIf  
	
					FTPDISCONNECT ()
	
				EndIf
	
				if ( !lDownload )
					nCount++
					sleep(1000)
				else
					exit
				endif
				
			end
	
			if ( !lDownload )
				alert("Não foi possível salvar o arquivo no local escolhido.")
			else
				msgInfo( "Arquivo salvo com sucesso." ) 
	
			endif
			
		endif
		
	endif
	
	
	
	If lOk 
		If cNotaini <> cNotafin
			cNotasOk += cNtXml
		Else
			cNotasOk += cSerie+cNotaini + CRLF
		EndIf
	EndIf    
	 
	If Empty(cNotasOk)
		cNotasOk := "Uma ou mais notas nao puderam ser transmitidas:"+CRLF
		cNotasOk += "Verifique as notas processadas."
	EndIf
Else
	oWS := NFSeTramite():New()
	cGravaDest := addbs(cGravaDest)
	For nY := 1 To Len(aNtXml)
		cDest := aNtXml[nY, 1]+aNtXml[nY, 2]
		If oWS:GetXml(cDest, @cXml)
			cOk += cDest + CRLF
			Str2File(cXml, cGravaDest+cDest+".xml")
		Else
			cError += cDest + CRLF
		EndIf
	Next
	If !Empty(cOk)
		cNotasOk += cOk
	EndIf
	If !Empty(cError)
		cNotasOk += "As seguintes notas não puderam ser transmitidas: "+CRLF+cError
	EndIf
EndIf
Return (cNotasOk)

//-----------------------------------------------------------------------
/*/{Protheus.doc} Fisa022Imp
Funcao que executa o metodo de importacao de arquivo de NFSe  retornado 
pela prefeitura para o TSS.
Utilizado para os modelos 101 e 102

@author Henrique Brugugnoli
@since 12.11.2010
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function Fisa022Imp()

Local aPerg     := {}
Local aParam    := {Space(90)} 
Local cCodMun   := aCadFil[3][1][16]
Local cParImp   := cFilAnt+"Fisa022Imp"
Local cIDThread := ""
Local cStatNfse := ""  
Local cBarra	:= If(isSrvUnix(),"/","\") 

Local lOk       := .F.
Local lFTP		:= .F.  
Local lUpload	:= .F.

Local oWS


aParam[01] := PadR(ParamLoad(cParImp,aPerg,1,aParam[01]),Len(Space(90)))   

oWs := WsSpedCfgNFe():New()
oWs:cUSERTOKEN      := "TOTVS"
oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"	 
oWS:lftpEnable      := nil

if ( execWSRet( oWS ,"tssCfgFTP" ) )

	if ( oWS:lTSSCFGFTPRESULT )
		aAdd(aPerg,{6,"Arquivo a ser importado",padr('',90),"",,"",90 ,.T.,"",'',GETF_LOCALHARD+GETF_NETWORKDRIVE})
		lFTP := .T.
	endif
	
endif

oWs := nil

if ( !lFTP )
	aadd(aPerg,{1,"Arquivo de Retorno",aParam[01],"",".T.","",".T.",100,.F.})	//"Arquivo de retorno
endif

If ShowParams(aPerg, cParImp, "Transmissão NFS-e")//Monta tela de parâmetros

	if ( lFTP )                     
	
		cPath 	:= cBarra + "ftp"  + cBarra
	
		makeDir(  cPath ) 
	
		cLocal 	:= allTrim(MV_PAR01)		
		cFile 	:= substr(cLocal,rAt(cBarra,cLocal)+1)

		if ( substr(cPath,len(cPath),1) <> cBarra )
			cPath := substr(cPath,1,len(cPath)-1) + cBarra
		endif 		
		
		if cLocal <> cFile	
			if ( cpyT2S(cLocal,cPath) )
			       
				cTss := strTran(upper(AllTrim(cURL)),"HTTP://","")
				
				if ( AT( ":" , cTss ) > 0 )
					cTss := substr(cTss,1,AT( ":" , cTss )-1)		
				else
					cTss := substr(cTss,1,AT( "/" , cTss )-1)
				endif 
				
				if FTPCONNECT ( cTss , 21 ,"Anonymous", "Anonymous" )    
				        
					if FTPDIRCHANGE ( "/arqimp/" + cCodMun )
					
						FTPSETPASV(.F.)					
					      
						if FTPUPLOAD ( cPath+cFile, cFile )
							msgInfo("Arquivo copiado com sucesso.")
					   		lUpload := .T.
					   	EndIf				
					
	
					endif 
					
					FTPDISCONNECT()
					
				endif					
				
				fErase(cPath+cFile)
			
			endif 
		endif
		if ( !lUpload )
			if cLocal == cFile
				alert("Não foi possível copiar o arquivo.Local não especificado.")			
			else
				alert("Não foi possível copiar o arquivo.")
			endif
		endif  
		
	else	
		cFile := Alltrim(aParam[01])
	endif

	oWS             := WsNFSE001():New()
	oWS:cUSERTOKEN  := "TOTVS" 
	oWS:CARQTXT     := cFile
	oWS:CCODMUN     := cCodMun
	oWS:CID_ENT     := cIdEnt
	oWS:_URL        := AllTrim(cURL)+"/NFSE001.apw"
	
	lOk           := ExecWSRet( oWS ,"ProcImpNFSETXT" ) //Chamada do método ProcImpNFSETXT para importar o arquivo retornado pela Prefeitura
	cIDThread     := oWS:CPROCIMPNFSETXTRESULT
	
	If !Empty(cIDThread)
		oWS:cIDTHREAD := cIDThread
	Endif
    
	lOk        := ExecWSRet( oWS ,"StatusNfse" ) //Chamada do método StatusNfse para validar a Thread retornada por ProcImpNFSETXT
	cStatNfse  := oWS:cSTATUSNFSERESULT
Endif

If !Empty(cStatNfse) .Or. lOk
	Aviso("NFS-e","O arquivo de Retorno da Prefeitura foi importado com sucesso.",{STR0114},3)
Else
	Aviso("NFS-e","Nenhum arquivo foi importado.",{STR0114},3)
Endif

Return

Function RESTNFSCFG(nType)
Local oDados     := SmRestContent()
Local cCodMun    := aCadFil[3][1][16]
Local cCodServ   := TipoNFE(cCodMun)
Local oJson
Local cCnpJAut
Local cCodSIAFI
Local cJson      := ""
Local cNfseMessage
Local cNfseLayout
Local cNfseModel
Local lRet       := .T.

If nType == 1
	oDados := oDados[#"nfse"]
	cCodSIAFI := oDados[#"SIAFI"]
	cNfseMessage := oDados[#"nfseMessage"]
	cNfseLayout := oDados[#"nfseLayout"]
	cNfseModel := oDados[#"nfseModel"]
	Default cCodSIAFI := GetMunSiaf(cCodMun)
	
	cCnpJAut := oDados[#"CNPJ"]
	If !Empty(cCnpjAut)
		cCnpJAut := JustChars(cCnpJAut, "0123456789")
	EndIf
	If !Empty(cCnpJAut)
		If cCNPJAut != Justchars(aCadFil[3, 1, 4], "0123456789")
			PutMV("MV_CNPJAUT", cCnpJAut)
		EndIf
	Else
		cCnpJAut  := GetMv("MV_CNPJAUT")
		If !Empty(cCnpjAut)
			cCnpjAut := JustChars(cCnpJAut, "0123456789")
		EndIf
		
		If Empty(cCnpjAut)
			cCnpjAut := Justchars(aCadFil[3, 1, 4], "0123456789")
		EndIf	
	EndIf
	
	lRet:= SetParams(cIdEnt,cUrl,cCodMun,oDados[#"environment"], "0", oDados[#"version"], AllTrim(cCodSIAFI),cCnpJAut, oDados[#"user"], oDados[#"password"],IIF(cCodServ == "102", 1, 2),oDados[#"AEDFe"],cCodServ, oDados[#"authenticationKey"], 1)
	
	If lRet
		If cNfseMessage != NIL
			PutMV("MV_NFESERV", cNfseMessage)
		EndIf
		
		If cNfseLayout != NIL
			PutMV("MV_LAYNFSE", cNfseLayout)
		EndIf
		
		If cNfseModel != NIL
			PutMV("MV_NFSEMOD", cNfseModel)
		EndIf
	EndIf
Else
	cJson:= SmCacheTSS("NFSEPARAM", cIdEnt)
	If !Empty(cJson)
		cJson := HTTPGetBODY() + cJson
		HTTPClearBody()
		oJson := SmGetJsonObj(cJson)
		oJson[#"nfse"][#"nfseMessage"] := SuperGetMV("MV_NFESERV")
		oJson[#"nfse"][#"nfseLayout"] := SuperGetMV("MV_LAYNFSE")
		oJson[#"nfse"][#"nfseModel"] := SuperGetMV("MV_NFSEMOD")
		SmRestResponse(SmObj2Json(oJson))
		FWFreeObj(oJson)
	Else
		cJson := ',"nfse":{'
		cJson += '"SIAFI":""' 
		cJson += ',"CNPJ":""'
		cJson += ',"environment":""' 
		cJson += ',"version":""'
		cJson += ',"version":""'
		cJson += ',"user":""'
		cJson += ',"password":' + SmTrimJson("***********")
		cJson += ',"AEDFe":""'
		cJson += ',"authenticationKey":""'
		cJson += ',"nfseMessage":' + SmTrimJson(SuperGetMV("MV_NFESERV"))
		cJson += ',"nfseLayout":' + SmTrimJson(SuperGetMV("MV_LAYNFSE"))
		cJson += ',"nfseModel":' + SmTrimJson(SuperGetMV("MV_NFSEMOD"))
		cJson += '}}'
		SmRestResponse(cJson)
	EndIf
	
EndIf

FWFreeObj(aCadFil)

Return lRet