#Include "WMSR220.ch"  
#Include "Protheus.ch"

//-----------------------------------------------------------
/*/{Protheus.doc} WMSR220
Relação de operações executadas por um funcionário

@author  Flavio Luiz Vicco
@version	P11
@since   17/10/06 - revisão 18/09/14
/*/
//-----------------------------------------------------------
Function WMSR220()
Local oReport	
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return DLGR220()
	EndIf	
	AjustaSX1()
	// Interface de Impressão
	oReport:= ReportDef()
	oReport:PrintDialog()
Return( Nil )
//-----------------------------------------------------------
// Definições do relatório
//-----------------------------------------------------------
Static Function ReportDef()
Local oReport, oSection1, oSection2, oSection3, oBreak1
Local cTitle     := OemToAnsi(STR0001) // Mapa de Separacao
Local cPictQtd   := PesqPict("D12","D12_QTDMOV")
Local cAliasNew  := GetNextAlias()
Local cCondWhile := ""
	// Criacao do componente de impressao
	oReport := TReport():New("WMSR220",cTitle,"DLR220",{|oReport| ReportPrint(oReport,cAliasNew,cCondWhile)},STR0001) // Mapa de Separacao
	
	// Verifica os parâmetros selecionados via Pergunte
	Pergunte(oReport:GetParam(),.F.)
	
	// Seção 1 - Movimentos por endereco - Estrutura
	oSection1:= TRSection():New(oReport,STR0002,{"D12"}) // Movimentos Serviços WMS - Estrutura
	TRCell():New(oSection1,"BE_ESTFIS"  ,"SBE", STR0003  ,/*Picture*/, 30        ,/*lPixel*/,{|| Posicione('DC8',1,xFilial('DC8')+(cAliasNew)->BE_ESTFIS,'DC8_DESEST') }) // Estrutura
	TRCell():New(oSection1,"DC8_DESEST" ,"DC8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D12_CARGA"  ,"D12",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"D12_DOC"    ,"D12", STR0004  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Pedido
	TRCell():New(oSection1,"D12_CODREC", "D12")
	TRCell():New(oSection1,"D12_MAPSEP" ,"D12")
	oSection1:SetLineStyle()
	
	// Seção 2 - Movimentos por endereco - Endereco
	oSection2:= TRSection():New(oSection1,STR0007,{"D12","SB1"},,,,,,,,,,,,2) // Movimentos por endereco - Endereco
	TRCell():New(oSection2,"D12_LOCORI","D12"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D12_ENDORI","D12"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D12_PRODUT","D12"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"B1_DESC"   ,"SB1"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D12_LOTECT","D12"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"D12_NUMLOT","D12"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"NUNI"      ,/*Alias*/, STR0012  , cPictQtd  ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // Unitizador
	TRCell():New(oSection2,"LACUNA4"   ,/*Alias*/, STR0012  ,/*Picture*/, 12        ,/*lPixel*/,{|| "[__________]"            }  )  // Unitizador
	TRCell():New(oSection2,"NCAIXAFC"  ,/*Alias*/, STR0009  , cPictQtd  ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // Segunda UM
	TRCell():New(oSection2,"LACUNA1"   ,/*Alias*/, STR0009  ,/*Picture*/, 12        ,/*lPixel*/,{|| "[__________]"            }  )  // Segunda UM
	TRCell():New(oSection2,"N2UM"      ,/*Alias*/, STR0013  , cPictQtd  ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // 2a. U.M.
	TRCell():New(oSection2,"LACUNA5"   ,/*Alias*/, STR0013  ,/*Picture*/, 12        ,/*lPixel*/,{|| "[__________]"            }  )  // 2a. U.M.
	TRCell():New(oSection2,"B1_SEGUM"  ,"SB1"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"NUNIDADE"  ,/*Alias*/, STR0010  , cPictQtd  ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // Unidades
	TRCell():New(oSection2,"LACUNA2"   ,/*Alias*/, STR0010  ,/*Picture*/, 12        ,/*lPixel*/,{|| "[__________]"            }  )  // Unidades
	TRCell():New(oSection2,"N1UM"      ,/*Alias*/, STR0014  , cPictQtd  ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // 1a. U.M.
	TRCell():New(oSection2,"LACUNA6"   ,/*Alias*/, STR0014  ,/*Picture*/, 12        ,/*lPixel*/,{|| "[__________]"            }  )  // 1a. U.M.
	TRCell():New(oSection2,"B1_UM"     ,"SB1"    ,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"LACUNA3"   ,/*Alias*/, STR0011  ,/*Picture*/, 18        ,/*lPixel*/,{|| "__________________"      }  ) // Anormalidades
	
	// Seção 3 - Movimentos por endereco - Recurso Humano
	oSection3:= TRSection():New(oSection1,STR0008,{"D12"},{'1'}) // Movimentos por endereco - Recurso Humano
	TRCell():New(oSection3,"SEPARADOR", "",STR0005,,55,,{||" _______________________   ___:___   ___:___"}) // Separador :
	TRCell():New(oSection3,"CONFERENTE","",STR0006,,55,,{||" _______________________   ___:___   ___:___"}) // Conferente :
	oSection3:SetLineStyle()
	oSection3:SetCharSeparator("")
	
	// Esconde o título da 1a e 2a UM
	oSection2:Cell('B1_UM'   ):HideHeader()
	oSection2:Cell('B1_SEGUM'):HideHeader()
	
	// Posicionamento das tabelas secundárias na impressão do relatório
	TRPosition():New(oSection2,"SB1",1,{|| xFilial("SB1")+(cAliasNew)->D12_PRODUT })
	TRPosition():New(oSection2,"SB5",1,{|| xFilial("SB5")+(cAliasNew)->D12_PRODUT })
	TRPosition():New(oSection2,"SBE",1,{|| xFilial("SBE")+(cAliasNew)->D12_LOCORI+(cAliasNew)->D12_ENDORI } )
	TRPosition():New(oSection2,"DC8",1,{|| xFilial("DC8")+(cAliasNew)->BE_ESTFIS  })
	
	// Define que a seção filha utiliza a query da seção pai na impressão da seção
	oSection2:SetParentQuery()
	oSection3:SetParentQuery()
Return( oReport )
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasNew)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local oSection3  := oReport:Section(1):Section(2)
Local lWmsACar   := (SuperGetMV('MV_WMSACAR', .F., 'S')=='S')
Local cQuery     := ""
Local cChave     := ""
Local cValoWhile := ""
Local nCaixaFc   := 0
Local nUnidade   := 0
Local nUni       := 0
Local n1UM       := 0
Local n2UM       := 0
Local aQtdUni    := {}
Local cCodCFG    := ""
Local cPicCFG    := ""
Local cMapa      := ""
Local nRow       := (02.4 * oReport:nLogPxXDiff)
Local nCol       := (17.0 * oReport:nLogPxYDiff)
Local cWhere     := ""

	// Desabilita células conforme parâmetros do pergunte
	If	mv_par12 == 2
		oSection2:Cell("D12_LOTECT"):Disable()
		oSection2:Cell("D12_NUMLOT"):Disable()
	EndIf
	If	mv_par15 == 2 // Oculta Quantidades ? Nao
		oSection2:Cell("LACUNA1"):Disable()
		oSection2:Cell("LACUNA2"):Disable()
	Else
		oSection2:Cell("NCAIXAFC"):Disable()
		oSection2:Cell("NUNIDADE"):Disable()
	EndIf
	If	mv_par13 == 1 // Imprimir U.M.I. ? Sim
		oSection2:Cell("LACUNA1"):Disable()
		oSection2:Cell("LACUNA2"):Disable()
		oSection2:Cell("NCAIXAFC"):Disable()
		oSection2:Cell("NUNIDADE"):Disable()
		If	mv_par15 == 1 // Oculta Quantidades ? Sim
			oSection2:Cell("NUNI"):Disable()
			oSection2:Cell("N1UM"):Disable()
			oSection2:Cell("N2UM"):Disable()
		Else
			oSection2:Cell("LACUNA4"):Disable()
			oSection2:Cell("LACUNA5"):Disable()
			oSection2:Cell("LACUNA6"):Disable()
		EndIf
	Else
		oSection2:Cell("NUNI"):Disable()
		oSection2:Cell("N1UM"):Disable()
		oSection2:Cell("N2UM"):Disable()
		oSection2:Cell("LACUNA4"):Disable()
		oSection2:Cell("LACUNA5"):Disable()
		oSection2:Cell("LACUNA6"):Disable()
	EndIf
	
	// Query do relatório da secao 1
	
	cQuery := "%"+cQuery+"%"
	If	mv_par14 == 1
		If	mv_par11 == 1 //Pedido
			cChave := "BE_ESTFIS,D12_DOC,D12_PRIORI,D12_SERIE,D12_ENDORI,D12_PRODUT,D12_LOCORI"
		ElseIf mv_par14 == 2 //Carga
			cChave := "BE_ESTFIS,D12_CARGA,D12_PRIORI,D12_IDUNIT,D12_DOC,D12_ENDORI,D12_PRODUT,D12_LOCORI"
		Else //Conferência
			cChave := "BE_ESTFIS,D12_CODREC,D12_PRIORI,D12_DOC,D12_SERIE,D12_ENDORI,D12_PRODUT,D12_LOCORI"
		EndIf
	Else
		//Ordena impressão do relatório conforme pergunte
		If	mv_par11 == 1 //Pedido
			cChave := "D12_DOC,D12_PRIORI,D12_SERIE,BE_ESTFIS,D12_ENDORI,D12_PRODUT,D12_LOCORI"
		ElseIf mv_par11 == 2 //Carga
			cChave := "D12_CARGA,D12_PRIORI,D12_IDUNIT,D12_DOC,D12_SERIE,BE_ESTFIS,D12_ENDORI,D12_PRODUT,D12_LOCORI"
		Else //Conferência
			cChave := "D12_CODREC,D12_PRIORI,D12_DOC,D12_SERIE,BE_ESTFIS,D12_ENDORI,D12_PRODUT,D12_LOCORI"
		EndIf
	EndIf
	cChave := "%"+cChave+"%"
	
	cWhere := "%"
	If mv_par16 == 2 .And. !Empty(mv_par17)
		cWhere += " D12_MAPSEP = '"+%Exp:mv_par17%+"' "
	Else
		cWhere += "     D12_SERVIC BETWEEN '"+%Exp:mv_par01%+"' AND '"+%Exp:mv_par02%+"' " 
		cWhere += " AND D12_TAREFA BETWEEN '"+%Exp:mv_par03%+"' AND '"+%Exp:mv_par04%+"' " 
		cWhere += " AND D12_ATIVID BETWEEN '"+%Exp:mv_par05%+"' AND '"+%Exp:mv_par06%+"' "
		cWhere += " AND D12_DOC    BETWEEN	'"+%Exp:mv_par07%+"' AND '"+%Exp:mv_par08%+"' " 
		cWhere += " AND D12_CARGA  BETWEEN '"+%Exp:mv_par09%+"' AND '"+%Exp:mv_par10%+"' "
		cWhere += " AND D12_MAPSEP  = '      ' "
	EndIf
	cWhere += "%"
	
	oSection1:BeginQuery()
	BeginSql Alias cAliasNew
	  SELECT D12.D12_FILIAL,D12.D12_LOCORI,D12.D12_ENDORI,D12.D12_DOC,D12.D12_QTDMOV,D12.D12_CARGA,
	         D12.D12_SERVIC,D12.D12_TAREFA,D12.D12_ATIVID,D12.D12_PRODUT,D12.D12_LOTECT,D12.D12_NUMLOT,
	         SBE.BE_ESTFIS ,D12.D12_IDUNIT,D12.D12_MAPSEP,D12.D12_CODREC,D12.R_E_C_N_O_ RECNOD12
	    FROM %table:D12% D12
	   INNER JOIN %table:SBE% SBE
	      ON SBE.BE_LOCAL   = D12.D12_LOCORI
	     AND SBE.BE_LOCALIZ = D12.D12_ENDORI
	     AND SBE.BE_FILIAL  = %xFilial:SBE%
	     AND SBE.%NotDel%
	   WHERE D12_FILIAL     = %xFilial:D12%
	     AND D12_ORIGEM     =  'SC9'
	     AND %Exp:cWhere%
	     AND D12.%NotDel%
	     %Exp:cQuery%
	   ORDER BY %Exp:cChave%
	EndSql
	
	// EndQuery (Classe TRSection) - Prepara o relatório para executar o Embedded SQL
	oSection1:EndQuery(/*Array com os parametros do tipo Range*/)
	
	oReport:SetMeter((cAliasNew)->(LastRec()))
	While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
		oSection1:Init()
		
		oSection1:Cell("D12_CARGA"):Enable()
		oSection1:Cell("D12_DOC"):Enable()
		oSection1:Cell("D12_CODREC"):Enable()
		
		If Empty((cAliasNew)->D12_CODREC)
		   oSection1:Cell("D12_CODREC"):Disable()
		Endif		
		
		If	mv_par11 == 1 //Pedido
			oSection1:Cell("D12_CARGA"):Disable()
			oSection1:Cell("D12_CODREC"):Disable()	
		ElseIf mv_par11 == 2 //Carga
			If	lWmsACar
				oSection1:Cell("D12_DOC"):Disable()
				oSection1:Cell("D12_CODREC"):Disable()	
			EndIf
		Else //Conferência
			oSection1:Cell("D12_DOC"):Disable()
			oSection1:Cell("D12_CARGA"):Disable()	
		EndIf
		
		D12->(DbGoTo((cAliasNew)->RECNOD12))
		If mv_par11 == 1
			cCondWhile := If(mv_par14==1,"SBE->BE_ESTFIS+","")+"D12->D12_DOC" 
		ElseIf mv_par11 == 2 			
			If !Empty(D12_CARGA)
				cCondWhile := If(mv_par14==1,"SBE->BE_ESTFIS+","")+"D12->D12_CARGA+D12->D12_IDUNIT"+ If(lWmsACar,'','+D12->D12_DOC')
			Else 
				cCondWhile := If(mv_par14==1,"SBE->BE_ESTFIS+","")+"D12->D12_DOC"
			EndIf
			
			If Empty(D12_CARGA)
				oSection1:Cell("D12_DOC"):Enable()
				oSection1:Cell("D12_CARGA"):Disable()	
			EndIf			
		ElseIf mv_par11 == 3           
			
			If !Empty(D12_CODREC)
				cCondWhile := If(mv_par14==1,"SBE->BE_ESTFIS+","")+"D12->D12_CODREC"
			Else
				cCondWhile := If(mv_par14==1,"SBE->BE_ESTFIS+","")+"D12->D12_DOC"
			EndIf
			
			If Empty(D12_CODREC)
				oSection1:Cell("D12_DOC"):Enable()
				oSection1:Cell("D12_CARGA"):Disable()
			EndIf
		EndIf
		
		If Empty(D12->D12_MAPSEP) .And. mv_par16 == 1
			cMapa := GetMV('MV_WMSMPSP')
			cMapa := Soma1(cMapa)
			PUTMV("MV_WMSMPSP",cMapa)
		Else
			cMapa := D12->D12_MAPSEP
		EndIf	
		oSection1:Cell('D12_MAPSEP'):SetValue(cMapa)
		
		oReport:SkipLine(1)
		oSection1:PrintLine()
		oSection2:Init()

		cValoWhile := &cCondWhile
		While !oReport:Cancel() .And. !(cAliasNew)->(Eof()) .And. cValoWhile == &cCondWhile
			If	mv_par15 == 2
				If	mv_par13 == 1  // Imprimir U.M.I.    ? Sim
					n1UM := n2UM := nUni := 0
					aQtdUni := W220Qtd((cAliasNew)->D12_PRODUT,(cAliasNew)->D12_LOCORI,(cAliasNew)->BE_ESTFIS,(cAliasNew)->D12_QTDMOV)
					nUni   := aQtdUni[1]
					If	aQtdUni[2] > 0 .Or. aQtdUni[3] > 0  // Se a Quantidade de Unitizadores for diferente de um numero inteiro
						n2UM := aQtdUni[2]
						n1UM := aQtdUni[3]
					EndIf
					oSection2:Cell("NUNI"):SetValue(nUni)
					oSection2:Cell("N2UM"):SetValue(n2UM)
					oSection2:Cell("N1UM"):SetValue(n1UM)
				Else
					If	SB5->B5_UMIND == "1"
						nCaixaFc := 0
						nUnidade := (cAliasNew)->D12_QTDMOV
					Else
						If	!Empty(SB1->B1_CONV)
							nCaixaFc := Int(ConvUM((cALiasNew)->D12_PRODUT,(cALiasNew)->D12_QTDMOV,0,2))
							nUnidade := (cALiasNew)->D12_QTDMOV - ConvUM((cALiasNew)->D12_PRODUT,0,nCaixaFc,1)
						Else
							nCaixaFc := (cALiasNew)->D12_QTDMOV
							nUnidade := 0
						EndIf
					EndIf
					oSection2:Cell("NCAIXAFC"):SetValue(nCaixaFc)
					oSection2:Cell("NUNIDADE"):SetValue(nUnidade)
				EndIf
			EndIf

			D12->(DbGoTo((cAliasNew)->RECNOD12))
			If Empty(D12->D12_MAPSEP) .And. mv_par16 == 1
				RecLock('D12', .F.)
				D12->D12_MAPSEP := cMapa
				D12->(MsUnlock())
			EndIf
			
			// Impressão do código de barras
			MSBAR3("CODE128",nRow,nCol,Trim(cMapa),oReport:oPrint,Nil,Nil,Nil,Nil,1,Nil,Nil,Nil,.F.,,,.F.)
			
			If	cCodCFG <> SBE->BE_CODCFG // Verifica se o codigo mudou
				cCodCFG := SBE->BE_CODCFG // Atualiza flag
				cPicCFG := DLXPicEnd(SBE->BE_CODCFG) // Atualiza Picture
			EndIf
			oSection2:Cell("D12_ENDORI"):SetPicture(cPicCFG)
			oSection2:PrintLine()
			oReport:IncMeter()
			

			(cAliasNew)->(DbSkip())
			//Posiciona D12 da query.
			D12->(DbGoTo((cAliasNew)->RECNOD12))  
	   EndDo
	   oSection2:Finish()
	   oSection3:Init()
	   oSection3:PrintLine()
	   oSection3:Finish()
	   oSection1:Finish()
	   oReport:EndPage()
	EndDo
Return( Nil )
//-----------------------------------------------------------
// Calcula a quantidade de produtos em unitizadores, 2a unidade
// de medida e 1a unidade de medida

// Guilherme Alexandre Metzger
// Array com três posições, contendo as quantidades em unitizador,
//   2a unidade de medida e 1a unidade de medida, respectivamente.
//-----------------------------------------------------------
Static Function W220Qtd(cProduto, cLocal, cEstFis, nQuant)
Local aAreaAnt  := GetArea()
Local cAliasQry := GetNextAlias()
Local cQuery    := ''
Local aRet      := {0,0,0}
Local QtdUni    := 0
Local Qtd2UM    := 0
Local Qtd1UM    := 0

	cQuery += " SELECT (DC2_LASTRO * DC2_CAMADA) AS NORMA, B5_UMIND "
	cQuery +=   " FROM "+RetSqlName("DC2")+" DC2 "
	cQuery +=  " INNER JOIN "+RetSqlName("DC3")+" DC3 "
	cQuery +=     " ON DC2.DC2_CODNOR = DC3.DC3_CODNOR "
	cQuery +=    " AND DC3.DC3_FILIAL = '"+xFilial("DC2")+"' "
	cQuery +=    " AND DC3.D_E_L_E_T_ = ' ' "
	cQuery +=    " AND DC3.DC3_LOCAL  = '"+cLocal+"' "
	cQuery +=    " AND DC3.DC3_TPESTR = '"+cEstFis+"' "
	cQuery +=    " AND DC3.DC3_CODPRO = '"+cProduto+"' "
	cQuery +=  " INNER JOIN "+RetSqlName("SB5")+" SB5 "
	cQuery +=     " ON SB5.B5_COD     = DC3.DC3_CODPRO "
	cQuery +=    " AND SB5.B5_FILIAL  = '"+xFilial("SB5")+"' "
	cQuery +=    " AND SB5.D_E_L_E_T_ = ' ' "
	cQuery +=  " WHERE DC2.DC2_FILIAL = '"+xFilial("DC2")+"' "
	cQuery +=    " AND DC2.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.T.,.F.)
	If (cAliasQry)->(!Eof())
	   QtdUni := Int(nQuant / (cAliasQry)->NORMA)
	   nQuant -= (QtdUni * (cAliasQry)->NORMA)
	   Qtd2UM := Int(ConvUm(cProduto,nQuant,0,2))
	   Qtd1UM := nQuant - ConvUm(cProduto,0,Qtd2UM,1)
	   aRet   := {QtdUni, Qtd2UM, Qtd1UM}
	EndIf
	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAnt)
Return aRet
//-----------------------------------------------------------
// AjustaSX1
//-----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg      := "DLR220"
Local aHelpPor12 := {'Imprime ou nao as informacoes referentes', 'ao Controle de Rastreabilidade (LOTE e  ', 'SUBLOTE)'}
Local aHelpEsp12 := {'Imprime ou nao as informacoes referentes', 'ao Controle de Rastreabilidade (LOTE e  ', 'SUBLOTE)'}
Local aHelpEng12 := {'Imprime ou nao as informacoes referentes', 'ao Controle de Rastreabilidade (LOTE e  ', 'SUBLOTE)'}
Local aHelpPor13 := {'Especifica se as Quantidades deverao ser', 'impressas na 1aUM ou na Unidade de Medi-', 'da Industrial'}
Local aHelpEsp13 := {'Especifica se as Quantidades deverao ser', 'impressas na 1aUM ou na Unidade de Medi-', 'da Industrial'}
Local aHelpEng13 := {'Especifica se as Quantidades deverao ser', 'impressas na 1aUM ou na Unidade de Medi-', 'da Industrial'}
Local aHelpPor14 := {'Especifica se o Relatorio tera ou nao   ', 'Quebra de pagina por Estrutura Fisica   ', ''}
Local aHelpEsp14 := {'Especifica se o Relatorio tera ou nao   ', 'Quebra de pagina por Estrutura Fisica   ', ''}
Local aHelpEng14 := {'Especifica se o Relatorio tera ou nao   ', 'Quebra de pagina por Estrutura Fisica   ', ''}
Local aHelpPor15 := {'Permite ocultar as Quantidades para que ', 'seja feita uma Conferencia Cega com base', 'nas informacoes do Relatorio'}
Local aHelpEsp15 := {'Permite ocultar as Quantidades para que ', 'seja feita uma Conferencia Cega com base', 'nas informacoes do Relatorio'}
Local aHelpEng15 := {'Permite ocultar as Quantidades para que ', 'seja feita uma Conferencia Cega com base', 'nas informacoes do Relatorio'}
	PutSx1(cPerg, '12', 'Imprimir Lote      ?', 'Imprimir Lote      ?', 'Imprimir Lote      ?', 'mv_chc', 'N', 1, 0, 2, 'C','','','','', 'mv_par12', 'Sim', 'Si', 'Yes','', 'Nao', 'No', 'No','','','','','','','','','', aHelpPor12, aHelpEsp12, aHelpEng12)
	PutSx1(cPerg, '13', 'Imprimir U.M.I.    ?', 'Imprimir U.M.I.    ?', 'Imprimir U.M.I.    ?', 'mv_chd', 'N', 1, 0, 2, 'C','','','','', 'mv_par13', 'Sim', 'Si', 'Yes','', 'Nao', 'No', 'No','','','','','','','','','', aHelpPor13, aHelpEsp13, aHelpEng13)
	PutSx1(cPerg, '14', 'Quebra por Estrut. ?', 'Quebra por Estrut. ?', 'Quebra por Estrut. ?', 'mv_che', 'N', 1, 0, 2, 'C','','','','', 'mv_par14', 'Sim', 'Si', 'Yes','', 'Nao', 'No', 'No','','','','','','','','','', aHelpPor14, aHelpEsp14, aHelpEng14)
	PutSx1(cPerg, '15', 'Oculta Quantidades ?', 'Oculta Quantidades ?', 'Oculta Quantidades ?', 'mv_chf', 'N', 2, 0, 2, 'C','','','','', 'mv_par15', 'Sim', 'Si', 'Yes','', 'Nao', 'No', 'No','','','','','','','','','', aHelpPor15, aHelpEsp15, aHelpEng15)
Return( Nil )