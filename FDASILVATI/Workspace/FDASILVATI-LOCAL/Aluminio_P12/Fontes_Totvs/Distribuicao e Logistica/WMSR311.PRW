#Include 'Protheus.ch'  
#Include 'WMSR311.ch'

//---------------------------------------------------------------------------
/*/{Protheus.doc} WmsR311
Relatorio de monitoramento de servicos 
@author Flavio Luiz Vicco
@since 13/10/2006
@version 1.0
@param lPerg, Logico, (Executa o pergunte sem apresentar em tela)
@param aMVPar, Record, (Array com os parametros do pergunte)
/*/
//---------------------------------------------------------------------------
Function WmsR311(lPerg,aMVPar)
Local oReport
Default lPerg := .T.
Default aMVPar := {}
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WmsR310()
	EndIf	
	//  Interface de impressao
	oReport:= ReportDef(lPerg,aMVPar)
	oReport:PrintDialog()
Return( Nil )
//----------------------------------------------------------
// Definições do relatório
//----------------------------------------------------------
Static Function ReportDef(lPerg,aMVPar)
Local cAliasNew := "D12"
Local cTitle    := OemToAnsi(STR0004) //  "Mapa Movimentos Armazém"
Local aQtdUni	:= {}
Local oReport
Local oSection1
Local oSection2
Local oSection3
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)
	dbSelectArea(cAliasNew)
	dbSetOrder(1)
	cAliasNew := GetNextAlias()

	//  Criacao do componente de impressao
	oReport := TReport():New("WmsR311",cTitle,"WMR310",{|oReport| ReportPrint(oReport,cAliasNew)},STR0004)//     ,          ,          ,            ,          ,            ,           ,5        ) //  "Mapa Movimentos Armazém"
	                  // New(cReport  ,cTitle,uParam  ,bAction                                   ,cDescription,lLandscape,uTotalText,lTotalInLine,cPageTText,lPageTInLine,lTPageBreak,nColSpace)
	//---------------------------------------
	//  Variaveis utilizadas para parametros
	//---------------------------------------
	//  mv_par01  -  Servico   De  ?
	//  mv_par02  -            Ate ?
	//  mv_par03  -  Tarefa    De  ?
	//  mv_par02  -            Ate ?
	//  mv_par03  -  Documento De  ?
	//  mv_par02  -            Ate ?
	//  mv_par03  -  Carga     De  ?
	//  mv_par02  -            Ate ?
	//  mv_par09  -  Status        ? Finalizado / Interrompido / Em Execucao / Nao Executado / Todos
	//  mv_par10  -  Quantidade    ? 1a.UM / 2a.UM / U.M.I. / Nao Imprime
	//  mv_par11  -  Docto.Conferência Recebto.De?
	//  mv_par12  -  Docto.Conferência Recebto.Ate?
	//---------------------------------------
	If lPerg
		Pergunte(oReport:uParam,.F.)
	Else
		If GetVersao(.F.) >= "12" .Or. ( GetVersao(.F.) == "11" .And. lWmsNew )
			mv_par01 := aMVPar[1]
			mv_par02 := aMVPar[2]
			mv_par03 := aMVPar[3]
			mv_par04 := aMVPar[4]
			mv_par05 := aMVPar[5]
			mv_par06 := aMVPar[6]
			mv_par07 := aMVPar[7]
			mv_par08 := aMVPar[8]
			mv_par09 := aMVPar[9]
			mv_par10 := aMVPar[10]
			mv_par11 := aMVPar[11]
			mv_par12 := aMVPar[12]
	
			dbSelectArea("SX1")
			SX1->(dbSetOrder(1))
			SX1->(dbSeek("WMR310"))
			While SX1->(!EOF()) .And. AllTrim(SX1->X1_GRUPO) == "WMR310"
	
				RecLock("SX1",.F.)
					If SX1->X1_GSC == "C"
						SX1->X1_PRESEL := aMVPar[val(SX1->X1_ORDEM)]
					Else
						SX1->X1_CNT01 := aMVPar[val(SX1->X1_ORDEM)]
					EndIf
				MsUnlock()
	
				SX1->(dbSkip())
			EndDo
		EndIf
	EndIf
	//  Criacao da secao utilizada pelo relatorio
	oSection1:= TRSection():New(oReport,STR0028,{"D12"},/*aOrdem*/) //  Movimentos por endereco - Documento
	oSection1:SetHeaderPage(.F.)
	oSection1:SetLineStyle()
	oSection1:SetColSpace(10)
	TRCell():New(oSection1,"D12_CARGA",  "D12")
	TRCell():New(oSection1,"D12_CODREC", "D12")
	TRCell():New(oSection1,"D12_DOC",    "D12")	
	TRCell():New(oSection1,"D12_MAPSEP", "D12")
	//  Criacao da secao utilizada pelo relatorio
	oSection2:= TRSection():New(oSection1,STR0029,{"D12"},/*aOrdem*/) //  Movimentos por endereco - Atividades
	oSection2:SetHeaderPage()
	TRCell():New(oSection2,"DATIVID",    "",STR0031,,30,,{||TABELA("L3",(cAliasNew)->D12_ATIVID,.F.)}) //  Movimento
	TRCell():New(oSection2,"D12_ENDORI", "D12")
	TRCell():New(oSection2,"D12_PRODUT", "D12")
	TRCell():New(oSection2,"D12_LOTECT", "D12")
	TRCell():New(oSection2,"D12_ENDDES", "D12")
	TRCell():New(oSection2,"D12_STATUS", "D12",,,12,,{||Substr(x3FieldToCbox("D12_STATUS",(cAliasNew)->D12_STATUS),4)})
	TRCell():New(oSection2,"TRACO",      "",STR0032,,23,,{||"_______________________"}) //  Traco
	//  Criacao da secao utilizada pelo relatorio
	oSection3:= TRSection():New(oSection2,STR0030,{"D12"},/*aOrdem*/) //  Movimentos por endereco - Quantidades
	oSection3:SetLineStyle()
	oSection3:SetColSpace(3)
	TRCell():New(oSection3,"D12_QTDMOV", "D12",STR0012) //  Qtde 1a.U.M.
	TRCell():New(oSection3,"LACUNA1",    "", STR0033+" 1",,12,,{||"[__________]"}) //  Lacuna
	TRCell():New(oSection3,"B1_UM",      "SB1","")
	TRCell():New(oSection3,"D12_QTDMO2", "D12")
	TRCell():New(oSection3,"LACUNA2",    "", STR0033+" 2",,12,,{||"[__________]"}) //  Lacuna
	TRCell():New(oSection3,"B1_SEGUM",   "SB1","")
	TRCell():New(oSection3,"NUMI",       "", STR0034) //  Qtd Unitiz
	TRCell():New(oSection3,"LACUNA3",    "", STR0033+" 3",,12,,{||"[__________]"}) //  Lacuna
	TRCell():New(oSection3,"CUNIT",      "", STR0035,,15) //  Unitizador
	TRCell():New(oSection3,"B1_DESC",    "SB1")
Return( oReport )
//----------------------------------------------------------
// Impressão do relatório
//----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasNew)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)
Local cQuebra   := ""
Local cLocaliz  := ""
Local cSelect   := ""
Local cWhere	  := ""
Local cEstFis   := ""
Local cMapa     := ""
Local cCFGOri   := ""
Local cCFGDes   := ""
Local cCFGAntOri:= ""
Local cCFGAntDes:= ""
Local cPicCFG   := ""
Local cOrdem    := ""
Local nRow      := (02.4 * oReport:nLogPxXDiff)
Local nCol      := (16.0 * oReport:nLogPxYDiff)

	oSection2:Cell("TRACO"):HideHeader()
	oSection3:Cell("LACUNA1"):HideHeader()
	oSection3:Cell("B1_UM"):HideHeader()
	oSection3:Cell("D12_QTDMO2"):HideHeader()
	oSection3:Cell("LACUNA2"):HideHeader()
	oSection3:Cell("B1_SEGUM"):HideHeader()
	oSection3:Cell("NUMI"):HideHeader()
	oSection3:Cell("LACUNA3"):HideHeader()
	oSection3:Cell("CUNIT"):HideHeader()
	
	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())
	// Query do relatório da secao 1
	oSection1:BeginQuery()
	
	cSelect := "%, "+SqlOrder(D12->(IndexKey(1)))+" %"
	
	
	cWhere := "%"
	cWhere += " D12_SERVIC BETWEEN '"+%Exp:mv_par01%+"' AND '"+%Exp:mv_par02%+"'" 
	cWhere += " AND D12_TAREFA BETWEEN '"+%Exp:mv_par03%+"' AND '"+%Exp:mv_par04%+"'" 
	cWhere += " AND D12_DOC    BETWEEN '"+%Exp:mv_par05%+"' AND '"+%Exp:mv_par06%+"'" 
	cWhere += " AND D12_CARGA  BETWEEN '"+%Exp:mv_par07%+"' AND '"+%Exp:mv_par08%+"'"
	cWhere += " AND D12_CODREC BETWEEN '"+%Exp:mv_par11%+"' AND '"+%Exp:mv_par12%+"'"
	
	If mv_par09 <> 5
		cWhere += " AND D12_STATUS = '"+AllTrim(Str(mv_par09))+"'"
	EndIf
	
	If mv_par14 == 2
		If !Empty(mv_par15)
			cWhere += " AND D12_MAPSEP = '"+%Exp:mv_par15%+"'"						
		Else
			cWhere += " AND D12_MAPSEP <> '"+Space(TamSX3("D12_MAPSEP")[1])+"'"
		EndIf
	Else
		cWhere += " AND D12_MAPSEP = '"+Space(TamSX3("D12_MAPSEP")[1])+"'"
	EndIf
	
	If mv_par14 == 1 //Gera e Imprime
		//Quando seleciono a opção 'Gera e Imprime' não deve-se mostrar as movimentações estornadas ou executadas
		cWhere += " AND D12_STATUS <> '0' AND D12_STATUS <> '1' "
	ElseIf mv_par14 == 2 //Imprime
		//Quando seleciono a opção 'Imprime' não deve-se mostrar as movimentações estornadas
		cWhere += " AND D12_STATUS <> '0' "
	EndIf
	cWhere += "%"
	
	//Ordena impressão do relatório conforme pergunte
	If mv_par13 == 1  //Carga
		cOrdem:= " D12.D12_MAPSEP, D12.D12_CARGA, D12.D12_PRIORI, D12.D12_DOC, D12.D12_SERIE, D12.D12_CLIFOR, D12.D12_LOJA, D12.D12_SERVIC, D12.D12_TAREFA "
	ElseIf mv_par13 == 2 //Conferência
		cOrdem:= " D12.D12_MAPSEP, D12.D12_CODREC, D12.D12_PRIORI, D12.D12_DOC, D12.D12_SERIE, D12.D12_CLIFOR, D12.D12_LOJA, D12.D12_SERVIC, D12.D12_TAREFA "
	Else  //Docto
		cOrdem:= " D12.D12_MAPSEP, D12.D12_DOC, D12.D12_PRIORI, D12.D12_SERIE, D12.D12_CLIFOR, D12.D12_LOJA, D12.D12_SERVIC, D12.D12_TAREFA "
	EndIf
	cOrdem := "%"+cOrdem+"%"
	
	BeginSql Alias cAliasNew
		SELECT D12.D12_TAREFA, 
		       SX51.X5_DESCRI D_TAREFA,
		       D12.D12_ATIVID,
		       SX52.X5_DESCRI D_ATIVIDADE,
		       D12.D12_LOCORI, 
		       D12.D12_ENDORI, 
		       D12.D12_ENDDES, 
		       D12.D12_PRODUT, 
		       D12.D12_QTDMOV,
		       D12.D12_LOTECT, 
		       SB1.B1_UM, 
		       SB1.B1_SEGUM, 
		       SB1.B1_DESC,
		       D12.D12_MAPSEP, 
		       D12.D12_SERVIC, 
		       CASE WHEN (D12_ORIGEM = 'SD1') THEN D12.D12_SERIE ELSE "" END D12_SERIE,
		       D12.D12_CLIFOR, 
		       D12.D12_LOJA, 
		       D12.D12_DOC, 
		       D12.D12_CARGA,
		       D12.D12_CODREC, 
		       D12.D12_ORIGEM, 
		       D12.R_E_C_N_O_ RECNOD12
		       %Exp:cSelect%
		  FROM %table:D12% D12
		  JOIN %table:SX5% SX51 
		    ON SX51.X5_FILIAL = %xFilial:SX5% 
		   AND SX51.X5_TABELA = 'L2' 
		   AND SX51.X5_CHAVE = D12.D12_TAREFA 
		   AND SX51.%NotDel%
		  JOIN %table:SX5% SX52 
		    ON SX52.X5_FILIAL = %xFilial:SX5% 
		   AND SX52.X5_TABELA = 'L3' 
		   AND SX52.X5_CHAVE = D12.D12_ATIVID 
		   AND SX52.%NotDel%
		  JOIN %table:SB1% SB1 
		    ON SB1.B1_FILIAL = %xFilial:SB1% 
		   AND SB1.B1_COD = D12.D12_PRODUT 
		   AND SB1.%NotDel%
		 WHERE D12_FILIAL = %xFilial:D12% 
		   AND %Exp:cWhere%
		   AND D12.%NotDel%
		 ORDER BY %Exp:cOrdem%
	EndSql
	//  Metodo EndQuery ( Classe TRSection )
	//  Prepara o relatório para executar o Embedded SQL.
	//  ExpA1 : Array com os parametros do tipo Range
	oSection1:EndQuery(/*Array com os parametros do tipo Range*/)
	
	D12->(dbSetOrder(1))
	D12->(MsSeek(xFilial("D12")+(cAliasNew)->D12_PRODUT))
	If mv_par10 == 1
		oSection3:Cell("D12_QTDMO2"):Disable()
		oSection3:Cell("LACUNA1"):Disable()
		oSection3:Cell("B1_SEGUM"):Disable()
		oSection3:Cell("LACUNA2"):Disable()
		oSection3:Cell("NUMI"):Disable()
		oSection3:Cell("LACUNA3"):Disable()
		oSection3:Cell("CUNIT"):Disable()
	ElseIf mv_par10 == 2
		oSection3:Cell("D12_QTDMO2"):SetTitle(STR0013) //  Qtde 2a.U.M.
		oSection3:Cell("D12_QTDMOV"):Disable()
		oSection3:Cell("LACUNA1"):Disable()
		oSection3:Cell("B1_UM"):Disable()
		oSection3:Cell("B1_UM"):Disable()
		oSection3:Cell("LACUNA2"):Disable()
		oSection3:Cell("NUMI"):Disable()
		oSection3:Cell("LACUNA3"):Disable()
		oSection3:Cell("CUNIT"):Disable()
	ElseIf mv_par10 == 3
		oSection3:Cell("D12_QTDMOV"):SetTitle(STR0014) //  Qtde U.M.I.
		oSection3:Cell("LACUNA1"):Disable()
		oSection3:Cell("LACUNA2"):Disable()
		oSection3:Cell("LACUNA3"):Disable()
	ElseIf mv_par10 == 4
		oSection3:Cell("D12_QTDMOV"):SetTitle(STR0015) //  Qtde
		oSection3:Cell("D12_QTDMOV"):Disable()
		oSection3:Cell("D12_QTDMO2"):Disable()
		oSection3:Cell("NUMI"):Disable()
	ElseIf mv_par10 == 5
		oSection3:Cell("LACUNA1"):Disable()
		oSection3:Cell("LACUNA2"):Disable()
		oSection3:Cell("LACUNA3"):Disable()
		oSection3:Cell("NUMI"):Disable()
		oSection3:Cell("CUNIT"):Disable()
	EndIf
	oSection1:SetParentQuery()
	oSection2:SetParentQuery()
	oSection3:SetParentQuery()
	oReport:SetTitle(STR0004) //  "Mapa Movimentos Armazém"
	oReport:SetMeter(D12->(LastRec()))
	dbSelectArea(cAliasNew)
	oSection1:Init()
	oSection2:Init()
	oSection3:Init()
	
	While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
		oReport:IncMeter()
		If oReport:Cancel()
			Exit
		EndIf
		oSection1:Cell("D12_CARGA"):Enable()
		oSection1:Cell("D12_DOC"):Enable()
		oSection1:Cell("D12_CODREC"):Enable()

		If Empty((cAliasNew)->D12_CODREC)
		   oSection1:Cell("D12_CODREC"):Disable()
		Endif		
		
		If mv_par13 == 1
			oSection1:Cell("D12_DOC"):Disable()
			oSection1:Cell("D12_CODREC"):Disable()	
		ElseIf mv_par13 == 2
			oSection1:Cell("D12_DOC"):Disable()
			oSection1:Cell("D12_CARGA"):Disable()	
		Else
			oSection1:Cell("D12_CODREC"):Disable()
			oSection1:Cell("D12_CARGA"):Disable()	
		EndIf
		
		
		D12->(DbGoTo((cAliasNew)->RECNOD12))
		If mv_par13 == 1 .And. cQuebra <> (cAliasNew)->(IIf(!Empty(D12_CARGA),D12_CARGA,D12_DOC)) //(cAliasNew)->(Iif(lWmsACar,D12_CARGA,'') + D12_CODREC+D12_DOC+ Iif(D12_ORIGEM=="SD1",D12_SERIE,"")+D12_CLIFOR+D12_LOJA+D12_SERVIC+D12_TAREFA)
			
			cQuebra := (cAliasNew)->(IIf(!Empty(D12_CARGA),D12_CARGA,D12_DOC))	
			
			If Empty(D12_CARGA)
				oSection1:Cell("D12_DOC"):Enable()
				oSection1:Cell("D12_CARGA"):Disable()	
			EndIf		
			
			If Empty(D12->D12_MAPSEP) .And. mv_par14 == 1
				cMapa := GetMV('MV_WMSMPSP')
				cMapa := Soma1(cMapa)
				PUTMV("MV_WMSMPSP",cMapa)
			Else
				cMapa := D12->D12_MAPSEP
			EndIf
			
			oReport:EndPage()
			oSection1:Cell('D12_MAPSEP'):SetValue(cMapa)
			oReport:SkipLine(1)
			
			oSection1:PrintLine()
		ElseIf mv_par13 == 2 .And. cQuebra <> (cAliasNew)->(IIf(!Empty(D12_CODREC),D12_CODREC,D12_DOC))                
			
			cQuebra := (cAliasNew)->(IIf(!Empty(D12_CODREC),D12_CODREC,D12_DOC))		
			
			If Empty(D12_CODREC)
				oSection1:Cell("D12_DOC"):Enable()
				oSection1:Cell("D12_CARGA"):Disable()
			EndIf
			
			If Empty(D12->D12_MAPSEP) .And. mv_par14 == 1
				cMapa := GetMV('MV_WMSMPSP')
				cMapa := Soma1(cMapa)
				PUTMV("MV_WMSMPSP",cMapa)
			Else
				cMapa := D12->D12_MAPSEP
			EndIf
			
			oReport:EndPage()
			oSection1:Cell('D12_MAPSEP'):SetValue(cMapa)
			oReport:SkipLine(1)
			
			oSection1:PrintLine()
		ElseIf mv_par13 == 3 .And. cQuebra <> D12_DOC 
			cQuebra := D12_DOC

			If Empty(D12->D12_MAPSEP) .And. mv_par14 == 1
				cMapa := GetMV('MV_WMSMPSP')
				cMapa := Soma1(cMapa)
				PUTMV("MV_WMSMPSP",cMapa)
			Else
				cMapa := D12->D12_MAPSEP
			EndIf
			
			oReport:EndPage()
			oSection1:Cell('D12_MAPSEP'):SetValue(cMapa)
			oReport:SkipLine(1)
			
			oSection1:PrintLine()
		EndIf
		
		// Impressão do código de barras
		MSBAR3("CODE128",nRow,nCol,Trim(cMapa),oReport:oPrint,Nil,Nil,Nil,Nil,1,Nil,Nil,Nil,.F.,,,.F.)
		
		If cLocaliz <> (cAliasNew)->D12_ENDORI
			cLocaliz := (cAliasNew)->D12_ENDORI
			oReport:SkipLine()
		EndIf
		If mv_par10 == 3 
			cEstFis := Posicione("SBE",1,xFilial("SBE")+(cAliasNew)->D12_LOCORI+(cAliasNew)->D12_ENDORI,"BE_ESTFIS")
			aQtdUni := WmsQtdUni((cAliasNew)->D12_PRODUT,(cAliasNew)->D12_LOCORI,cEstFis,(cAliasNew)->D12_QTDMOV)
			oSection3:Cell("D12_QTDMO2"):SetValue(aQtdUni[3,1])
			oSection3:Cell("D12_QTDMOV"):SetValue(aQtdUni[2,1])
			oSection3:Cell("NUMI"):SetValue(aQtdUni[1,1])
			oSection3:Cell("CUNIT"):SetValue(aQtdUni[1,2])
		ElseIf mv_par10 == 4
			cEstFis := Posicione("SBE",1,xFilial("SBE")+(cAliasNew)->D12_LOCORI+(cAliasNew)->D12_ENDORI,"BE_ESTFIS")
			aQtdUni := WmsQtdUni((cAliasNew)->D12_PRODUT,(cAliasNew)->D12_LOCORI,cEstFis,(cAliasNew)->D12_QTDMOV)
			oSection3:Cell("CUNIT"):SetValue(aQtdUni[1,2])
		EndIf
		
		cCFGAntOri := Posicione("SBE",1,xFilial("SBE")+(cAliasNew)->(D12_LOCORI+D12_ENDORI),"BE_CODCFG") // BE_FILIAL+BE_LOCAL+BE_LOCALIZ
		If cCFGOri <> cCFGAntOri // Verifica se o codigo mudou
	   		cCFGOri := cCFGAntOri // Atualiza flag
	   		cPicCFG := DLXPicEnd(cCFGOri) // Atualiza Picture
	   		oSection2:Cell("D12_ENDORI"):SetPicture(cPicCFG)
	   	EndIf
	   	cCFGAntDes := Posicione("SBE",1,xFilial("SBE")+(cAliasNew)->(D12_LOCORI+D12_ENDDES),"BE_CODCFG") // BE_FILIAL+BE_LOCAL+BE_LOCALIZ
		If cCFGDes <> cCFGAntDes // Verifica se o codigo mudou
	   		cCFGDes := cCFGAntDes // Atualiza flag
	   		cPicCFG := DLXPicEnd(cCFGDes) // Atualiza Picture
	   		oSection2:Cell("D12_ENDDES"):SetPicture(cPicCFG)
	   	EndIf
		
		oSection2:PrintLine()
		oSection3:PrintLine()
		D12->(DbGoTo((cAliasNew)->RECNOD12))
		If Empty(D12->D12_MAPSEP) .And. mv_par14 == 1
			RecLock('D12', .F.)
			D12->D12_MAPSEP := cMapa
			D12->(MsUnlock())
		EndIf
		(cAliasNew)->(dbSkip())
		
	EndDo
	oSection2:Finish()
	oSection1:Finish()
Return( Nil )