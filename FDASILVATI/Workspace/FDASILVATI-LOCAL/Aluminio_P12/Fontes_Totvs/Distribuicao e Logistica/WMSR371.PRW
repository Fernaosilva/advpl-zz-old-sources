#include 'Protheus.ch'  
#include 'WMSR371.ch'

//-----------------------------------------------------------
/*/{Protheus.doc} WMSR371
Geração e impressão do mapa de separação embalado

@version	P11
@since   03/05/06 - revisão 17/09/14
/*/
//-----------------------------------------------------------
Function WmsR371()
Local oReport	
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WmsR370()
	EndIf	
	// Interface de impressão
	oReport := ReportDef()
	oReport:PrintDialog()
Return
//-----------------------------------------------------------
// Definições do relatório
//-----------------------------------------------------------
Static Function ReportDef()
Local oReport, oSection1, oSection2, oBreak
Local cQryRel  := GetNextAlias()
Local cTitle   := STR0001 // Mapa de Separação Embalado
Local cPictQtd := PesqPict("D12","D12_QTDMOV")
Local nTamQtd  := TamSx3("D12_QTDMOV")[1]
Local cPictUM  := PesqPict("SB1","B1_UM")
	// Definição do relatório
	oReport := TReport():New('WMSR371', cTitle,'WMR371',{|oReport| ReportPrint(oReport,cQryRel)},STR0030) // Este relatório tem por objetivo Gerar e Imprimir ou apenas Imprimir um Mapa de Separação para quantidades em unidades agrupadoras (caixas, por exemplo), de acordo com os parâmetros informados.
	
	// Verifica os parâmetros selecionados via Pergunte
	AjustaSX1()
	Pergunte(oReport:GetParam(),.F.)
	
	// Seção 1 - Informações do mapa de separação e documento
	oSection1 := TRSection():New(oReport,STR0031,{'D12','DC1','DA3'},,,,,,,,,,,.T.,,,,,3) // Cabeçalho Mapa de Separação
	TRCell():New(oSection1,'D12_MAPSEP','D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D12_CARGA' ,'D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D12_DOC'   ,'D12'    , STR0032  ,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,  {|| Iif(WmsCarga((cQryRel)->D12_CARGA),'',(cQryRel)->D12_DOC)}  ) // Pedido
	TRCell():New(oSection1,'D12_ENDDES','D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D12_IDUNIT','D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DC1_DESUNI','DC1'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DA3_PLACA' ,'DA3'    , STR0028  ,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,  {|| W381Placa()             }  ) // Placa do Veiculo
	
	// Seção 2 - Itens do mapa de separação
	oSection2 := TRSection():New(oSection1,STR0033,{'D12','SB1'},,,,,,,,,,,,2) // Itens do Mapa de Separação
	TRCell():New(oSection2,'D12_CLIFOR','D12'    , STR0019  ,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D12_LOJA'  ,'D12'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D12_PRODUT','D12'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'B1_DESC'   ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D12_QTDMOV','D12'    , STR0020  ,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'B1_UM'     ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D12_QTDMO2','D12'    , STR0021  ,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // Qtde Emb
	TRCell():New(oSection2,'B1_SEGUM'  ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
	TRCell():New(oSection2,'C/'        ,'D12'    ,/*Titulo*/,/*Picture*/           ,  2               ,/*lPixel*/, {|| STR0022                  }  ,,,,,,.F.) // C/
	TRCell():New(oSection2,'B1_CONV'   ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'B1_UM2'    ,'SB1'    ,/*Titulo*/, PesqPictQt('B1_UM')  ,TamSX3('B1_UM')[1],/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D12_LOCORI','D12'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/       ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D12_ENDORI','D12'    ,/*Titulo*/,/*Picture*/           ,  20              ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'PSTOTAL'   ,/*Alias*/, STR0024  , cPictQtd             , nTamQtd          ,/*lPixel*/, {|| ((cQryRel)->D12_QTDMOV * (cQryRel)->B1_PESO)                                                   },,,,,,.T.) // Peso Total (KG)
	TRCell():New(oSection2,'CUBAGEM'   ,/*Alias*/, STR0025  , PesqPictQt('B1_PESO'), nTamQtd          ,/*lPixel*/, {|| ((cQryRel)->D12_QTDMOV * (cQryRel)->B5_ALTURLC * (cQryRel)->B5_LARGLC * (cQryRel)->B5_COMPRLC) },,,,,,.T.) // Cubagem
	
	// Cabeçalhos e células que não devem aparecer no relatório
	oSection2:Cell('B1_UM'   ):HideHeader()
	oSection2:Cell('B1_SEGUM'):HideHeader()
	oSection2:Cell('C/'      ):HideHeader()
	oSection2:Cell('B1_CONV' ):HideHeader()
	oSection2:Cell('B1_UM2'  ):HideHeader()
	oSection2:Cell('PSTOTAL' ):HideHeader()
	oSection2:Cell('CUBAGEM' ):HideHeader()
	oSection2:Cell('PSTOTAL' ):Hide()
	oSection2:Cell('CUBAGEM' ):Hide()
	
	TRPosition():New(oSection2,'SB1',1,{|| xFilial('SB1')+D12->D12_PRODUT})
	
	// Definição das quebras e totalizadores que serão impressos
	oBreak := TRBreak():New(oSection1,oSection1:Cell('D12_MAPSEP'),STR0029,.T.) // 'Totais'
	TRFunction():New(oSection2:Cell('D12_PRODUT'),NIL,'COUNT',oBreak, STR0023   ,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.) // Nr. Itens
	TRFunction():New(oSection2:Cell('D12_QTDMO2'),NIL,'SUM'  ,oBreak,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)
	TRFunction():New(oSection2:Cell('PSTOTAL')   ,NIL,'SUM'  ,oBreak,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)
	TRFunction():New(oSection2:Cell('CUBAGEM')   ,NIL,'SUM'  ,oBreak,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)
Return oReport
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cQryRel)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cSemMpSep := Space(Len(D12->D12_MAPSEP))
Local cWhere01  := ''
Local cWhere02  := ''
Local cMapa     := ''
Local cSeekQry  := ''
Local cCodUni   := ''
Local cDesUni   := ''
Local cDesEnd   := ''
Local cPictEnd  := ''
Local aEndereco := {}
Local aAtiv     := {}
Local nSeek     := 0
Local bSeekQry
Local nRow      := Iif(oReport:nDevice == 6,   2, (  2 * oReport:nLogPxXDiff))
Local nCol      := Iif(oReport:nDevice == 6, 0.5, (0.4 * oReport:nLogPxYDiff))

	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())
	
	If	mv_par01 == 1
		cWhere02 := "% D12.D12_STATUS = '4'"
		cWhere02 += " AND D12.D12_CARGA BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"
		cWhere02 += " AND D12.D12_DOC BETWEEN '"+mv_par04+"' AND '"+mv_par05+"'"
		If	mv_par09 == 1
			cWhere02 += " AND D12_MAPSEP  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' %"
		Else
			cWhere02 += " AND D12_MAPSEP = '"+cSemMpSep+"' %"
		EndIf
	Else
		cWhere02 := "% D12.D12_MAPSEP BETWEEN '"+mv_par06+"' AND '"+mv_par07+"'"
		cWhere02 += " AND D12.D12_MAPSEP <> ' '"
		cWhere02 += " AND D12.D12_STATUS IN ('4','3','2','-') %"
	EndIf
	
	// Query do relatorio
	oSection1:BeginQuery()
		BeginSql Alias cQryRel
		SELECT D12.D12_FILIAL, D12.D12_CARGA, D12.D12_SEQCAR, D12.D12_DOC, D12.D12_SERIE, D12.D12_CLIFOR, D12.D12_LOJA,
		       D12.D12_PRODUT, D12.D12_QTDMOV, D12.D12_LOCORI, D12.D12_ENDORI, D12.D12_IDUNIT,
		       D12.D12_ENDDES, D12.D12_MAPSEP, D12.D12_IDMOV, D12.R_E_C_N_O_ RECD12,
		       SB1.B1_PESO, SB5.B5_ALTURLC, SB5.B5_LARGLC, SB5.B5_COMPRLC
		  FROM %table:D12% D12
		  JOIN %table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = D12.D12_PRODUT AND SB1.%NotDel%
		  JOIN %table:SB5% SB5 ON SB5.B5_FILIAL = %xFilial:SB5% AND SB5.B5_COD = D12.D12_PRODUT AND SB5.%NotDel% AND SB5.B5_WMSEMB = '1'
		 WHERE D12.D12_FILIAL = %xFilial:D12%
		   AND D12.D12_ORIGEM = 'SC9'
		   AND D12.D12_MAPTIP = 2 
		   AND %Exp:cWhere02%
		   AND D12.%NotDel%
		 ORDER BY D12.D12_FILIAL,D12.D12_CARGA,D12.D12_SEQCAR,D12.D12_CLIFOR,D12.D12_LOJA,D12.D12_DOC,D12.D12_SERIE,
		          D12.D12_ENDDES,D12.D12_IDUNIT,D12.D12_ENDORI
		EndSql
	oSection1:EndQuery()
	
	// Fluxo de impressão do relatório
	oReport:SetMeter((cQryRel)->(LastRec()))
	
	While !oReport:Cancel() .And. !(cQryRel)->(Eof())
	
		If	mv_par01 == 1
			cMapa := GetMV('MV_WMSMPSP')
			cMapa := Soma1(cMapa)
			PUTMV("MV_WMSMPSP",cMapa)
		ElseIf mv_par01 == 2
			cMapa := (cQryRel)->D12_MAPSEP
		EndIf
	
		// Busca o código de configuração de endereço e formata sua descrição
		// (assumindo que todos os endereços possuam a mesma configuração)
		aEndereco := {}
		W381DesEnd(@cDesEnd,@cPictEnd,aEndereco,cQryRel)
	
		// Busca código e descrição do unitizador
		W381DesUni(@cCodUni,@cDesUni)
	
		oSection1:Init()
	
		// Início da impressão das informações do mapa de separação e documento
		oSection1:Cell('D12_MAPSEP' ):SetValue(cMapa)
		oSection1:Cell('D12_IDUNIT' ):SetValue(cCodUni)
		oSection1:Cell('DC1_DESUNI'):SetValue(cDesUni)
	
		// Impressão do código de barras
		oReport:PrintText('')
		oReport:SkipLine(5)
	
		MSBAR3("CODE128",nRow,nCol,Trim(cMapa),@oReport:oPrint,Nil,Nil,Nil,Nil ,1 ,Nil,Nil,Nil,.F.,,,.F.)
	
		oSection1:PrintLine()
	
		oReport:PrintText(STR0007) // Nr.Separador     : _______________              Nr. Erros        : __________
		oReport:PrintText(STR0008) // Nr.Conferente    : _______________              Nr. Erros        : __________
		oReport:PrintText(STR0009) // Nr.Embalador     : _______________              Nr. Erros        : __________
	
		oSection2:Init()
	
		// Alteração do título e picture da célula
		If !Empty(aEndereco)
			oSection2:Cell('D12_ENDORI'):SetTitle(cDesEnd)
			oSection2:Cell('D12_ENDORI'):SetPicture(cPictEnd)
		EndIf
	
		// Guarda as informações para controlar a geração e impressão de uma CARGA por mapa de separação, se utilizar carga
		// Ou um PEDIDO por mapa de separação, se não utilizar carga
		lCarga := WmsCarga((cQryRel)->D12_CARGA)
		If lCarga
			cSeekQry := (cQryRel)->D12_FILIAL+(cQryRel)->D12_CARGA+(cQryRel)->D12_SEQCAR+(cQryRel)->D12_ENDDES+(cQryRel)->D12_IDUNIT
			bSeekQry := {|| cSeekQry == (cQryRel)->D12_FILIAL+(cQryRel)->D12_CARGA+(cQryRel)->D12_SEQCAR+(cQryRel)->D12_ENDDES+(cQryRel)->D12_IDUNIT}
		Else
			cSeekQry := (cQryRel)->D12_FILIAL+(cQryRel)->D12_DOC+(cQryRel)->D12_CLIFOR+(cQryRel)->D12_ENDDES+(cQryRel)->D12_IDUNIT
			bSeekQry := {|| cSeekQry == (cQryRel)->D12_FILIAL+(cQryRel)->D12_DOC+(cQryRel)->D12_CLIFOR+(cQryRel)->D12_ENDDES+(cQryRel)->D12_IDUNIT}
		EndIf
	
		aAtiv := {}
		While !(cQryRel)->(Eof()) .And. EVal(bSeekQry)
	
			D12->(DbGoTo((cQryRel)->RECD12))
	
			// Deve tratar o caso de uma mesma tarefa possuir mais de uma atividade
			// Ex: movimento horizontal - movimento vertical
			// Neste caso, deve imprimir a primeira atividade e pular a impressão das demais
			nSeek := AScan(aAtiv,{|x| x == (cQryRel)->D12_IDMOV})
			If nSeek <= 0
			   AAdd(aAtiv, (cQryRel)->D12_IDMOV)
			   oSection2:PrintLine()
			EndIf
	
			// Se gera e imprime, atualiza registro D12
			If mv_par01 == 1
				RecLock('D12')
				D12->D12_MAPSEP := cMapa
				D12->(MsUnlock())
			EndIf	
			oReport:IncMeter()
			(cQryRel)->(DbSkip())
		EndDo	
		oSection2:Finish()
		oSection1:Finish()
		oReport:EndPage()
	EndDo	
	(cQryRel)->(DbCloseArea())
Return
//-----------------------------------------------------------
// AjustaSX1
//-----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg    := 'WMR371'
Local cKey     := ''
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}
	cPerg := PadR(cPerg,Len(SX1->X1_GRUPO),'')
	
	SX1->(DbSetOrder(1)) // X1_GRUPO+X1_ORDEM
	If !SX1->(MsSeek(cPerg+'09'))
		If SX1->(MsSeek(cPerg))
			// Se não possuir as nove perguntas, porém possuir pelo menos uma deste grupo cadastrada,
			// deleta todos os registros para incluir os novos
			While SX1->(!Eof()) .And. SX1->X1_GRUPO == cPerg
				RecLock('SX1')
				SX1->(DbDelete())
				SX1->(MsUnlock())
				SX1->(DbSkip())
			EndDo
		EndIf
	
		PutSx1('WMR371','01','Mapa          ?','¿Mapa            ?','Map           ?','mv_ch1','N', 1, 0, 0,'C','',''   ,'','','mv_par01','Gera e Imprime','Genera e Imprim','Generate &Print','','Imprime','Imprime','Print','','','','','','','','','',,,)
		PutSx1('WMR371','02','Carga     De  ?','¿De Carga        ?','From Cargo    ?','mv_ch2','C', 6, 0, 0,'G','','DAK','','','mv_par02','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','03','Carga     Ate ?','¿A Carga         ?','To Cargo      ?','mv_ch3','C', 6, 0, 0,'G','','DAK','','','mv_par03','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','04','Pedido    De  ?','¿De Pedido       ?','From Order    ?','mv_ch4','C', 6, 0, 0,'G','','SC5','','','mv_par04','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','05','Pedido    Ate ?','¿A Pedido        ?','To Order      ?','mv_ch5','C', 6, 0, 0,'G','','SC5','','','mv_par05','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','06','Mapa      De  ?','¿De Mapa         ?','From Map      ?','mv_ch6','C', 6, 0, 0,'G','',''   ,'','','mv_par06','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','07','Mapa      Ate ?','¿A Mapa          ?','To Map        ?','mv_ch7','C', 6, 0, 0,'G','',''   ,'','','mv_par07','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','08','Unit.Separacao?','¿Unit.Separacion ?','Sep. Unitizer ?','mv_ch8','C', 6, 0, 0,'G','','DC1','','','mv_par08','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR371','09','Alterar       ?','¿Modificar       ?','Modify        ?','mv_ch9','N', 1, 0, 2,'C','',''   ,'','','mv_par09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','',,,)
	
		cKey     := 'P.WMR37101.'
		aHelpPor := {'Defina se um novo mapa será gerado e ' ,'impresso ou se um mapa já existente ' ,'será apenas impresso.'}
		aHelpSpa := {'Defina si se generara e imprimira un ' ,'nuevo mapa o si solo se imprimira un ','mapa ya existente.'   }
		aHelpEng := {'Define if a new map will be generated ','and printed or if an existing map '   ,'will be only printed.'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37102.'
		aHelpPor := {'Número da carga inicial a ser ','considerada no intervalo de impressão.'             }
		aHelpSpa := {'Numero de la carga inicial a ' ,'considerarse en el intervalo de '      ,'impresion.'}
		aHelpEng := {'Number of initial cargo to be ','considered in the print range.'                     }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37103.'
		aHelpPor := {'Número da carga final a ser considerada ','no intervalo de impressão.'   }
		aHelpSpa := {'Numero de la carga final a considerarse ','en el intervalo de impresion.'}
		aHelpEng := {'Number of final cargo to be considered ' ,'in the print range.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37104.'
		aHelpPor := {'Número do pedido inicial a ser ','considerado no intervalo de impressão.'             }
		aHelpSpa := {'Numero de lo pedido inicial a ' ,'considerarse en el intervalo de '      ,'impresion.'}
		aHelpEng := {'Number of initial order to be ' ,' considered in the print range.'                    }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37105.'
		aHelpPor := {'Número do pedido final a ser ','considerado no intervalo de impressão.'             }
		aHelpSpa := {'Numero de lo pedido final a ' ,'considerarse en el intervalo de '      ,'impresion.'}
		aHelpEng := {'Number of final order to be ' ,'considered in the print range.'                     }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37106.'
		aHelpPor := {'Número do mapa inicial a ser considerado',' no intervalo de impressão.'  }
		aHelpSpa := {'Numero del mapa inicial a considerarse ' ,'en el intervalo de impresion.'}
		aHelpEng := {'Number of initial map to be considered ' ,'in the print range.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37107.'
		aHelpPor := {'Número do mapa final a ser considerada ' ,'no intervalo de impressão.'}
		aHelpSpa := {'Numero del mapa final a considerarse en ','el intervalo de impresion.'}
		aHelpEng := {'Number of final map to be considered in ','the print range.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37108.'
		aHelpPor := {'Código do unitizador.' }
		aHelpSpa := {'Codigo del unitizador.'}
		aHelpEng := {'Unitizer code.'        }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR37109.'
		aHelpPor := {'Altera o mapa?'    }
		aHelpSpa := {'¿Modifica el mapa?'}
		aHelpEng := {'Modify map?'       }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
	EndIf
Return
