#include 'Protheus.ch'  
#include 'WMSR381.ch'

//-----------------------------------------------------------
/*/{Protheus.doc} WMSR381
Geração e impressão do mapa de separação fracionado

@version	P11
@since   03/05/06 - revisão 15/09/14
/*/
//-----------------------------------------------------------
Function WMSR381()
Local oReport
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WmsR380()
	EndIf	
	//  Interface de impressão
	oReport := ReportDef()
	oReport:PrintDialog()
Return
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef()
Local oReport, oSection1, oSection2, oBreak
Local cQryRel  := GetNextAlias()
Local cTitle   := STR0001 // Mapa de Separação Fracionado
Local cPictQtd := PesqPict("D12","D12_QTDMOV")
Local nTamQtd  := TamSx3("D12_QTDMOV")[1]
Local cPictUM  := PesqPict("SB1","B1_UM")
	// Definição do relatório
	oReport := TReport():New('WMSR381', cTitle,'WMR380',{|oReport| ReportPrint(oReport,cQryRel)},STR0028) // Este relatório tem por objetivo Gerar e Imprimir ou apenas Imprimir um Mapa de Separação para quantidades fracionadas, de acordo com os parâmetros informados.
	
	// Verifica os parâmetros selecionados via Pergunte
	AjustaSX1()
	Pergunte(oReport:GetParam(),.F.)
	
	// Seção 1 - Informações do mapa de separação e documento
	oSection1 := TRSection():New(oReport,STR0029,{'D12','DC1','DA3'},,,,,,,,,,,.T.,,,,,3) // Cabeçalho Mapa de Separação
	TRCell():New(oSection1,'D12_MAPSEP' ,'D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D12_CARGA'  ,'D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D12_DOC'    ,'D12'    , STR0031  ,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,  {|| Iif(WmsCarga((cQryRel)->D12_CARGA),'',(cQryRel)->D12_DOC)}) // Pedido
	TRCell():New(oSection1,'D12_ENDDES' ,'D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D12_IDUNIT' ,'D12'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DC1_DESUNI' ,'DC1'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DA3_PLACA'  ,'DA3'    , STR0025  ,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,  {|| W381Placa()             }  ) // Placa do Veiculo
	
	// Seção 2 - Itens do mapa de separação
	oSection2 := TRSection():New(oSection1,STR0030,{'D12','SB1'},,,,,,,,,,,,2) // Itens do Mapa de Separação
	TRCell():New(oSection2,'D12_CLIFOR' ,'D12'    , STR0018  ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'D12_LOJA'   ,'D12'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'D12_PRODUT' ,'D12'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'B1_DESC'    ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'D12_QTDMOV' ,'D12'    , STR0019  ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'B1_UM'      ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'D12_LOCORI' ,'D12'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'D12_ENDORI' ,'D12'    ,/*Titulo*/,/*Picture*/           ,  20       ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'PSTOTAL'    ,/*Alias*/, STR0021  , cPictQtd             , nTamQtd   ,/*lPixel*/, {|| ((cQryRel)->D12_QTDMOV * (cQryRel)->B1_PESO)                                                   },,,,,,.T.) // Peso Total (KG)
	TRCell():New(oSection2,'CUBAGEM'    ,/*Alias*/, STR0022  , PesqPictQt('B1_PESO'), nTamQtd   ,/*lPixel*/, {|| ((cQryRel)->D12_QTDMOV * (cQryRel)->B5_ALTURLC * (cQryRel)->B5_LARGLC * (cQryRel)->B5_COMPRLC) },,,,,,.T.) // Cubagem
	
	// Cabeçalhos e células que não devem aparecer no relatório
	oSection2:Cell('B1_UM'  ):HideHeader()
	oSection2:Cell('PSTOTAL'):HideHeader()
	oSection2:Cell('CUBAGEM'):HideHeader()
	oSection2:Cell('PSTOTAL'):Hide()
	oSection2:Cell('CUBAGEM'):Hide()
	
	// Posiciona as tabelas secundárias utilizadas na impressão do relatório
	TRPosition():New(oSection2,'SB1',1,{|| xFilial('SB1')+D12->D12_PRODUT})
	
	// Define que a seção filha utiliza a query da seção pai na impressão da seção
	oSection2:SetParentQuery()
	
	// Definição das quebras e totalizadores que serão impressos
	oBreak := TRBreak():New(oSection1,oSection1:Cell('D12_MAPSEP'),STR0026,.T.) // 'Totais'
	TRFunction():New(oSection2:Cell('D12_PRODUT'),NIL,'COUNT',oBreak, STR0020   ,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.) // Nr. Itens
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
Local cDesEnd	  := ''
Local cPictEnd  := ''
Local lCarga    := .F.
Local nSeek     := 0
Local aEndereco := {}
Local aAtiv     := {}
Local bSeekQry
Local nRow      := Iif(oReport:nDevice == 6,   2,   1)
Local nCol      := Iif(oReport:nDevice == 6, 0.5, 0.2)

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
			SELECT D12.D12_FILIAL, D12.D12_CARGA,  D12.D12_SEQCAR, D12.D12_DOC,    D12.D12_SERIE, D12.D12_CLIFOR, D12.D12_LOJA,
			       D12.D12_PRODUT, D12.D12_QTDMOV, D12.D12_LOCORI, D12.D12_ENDORI, D12.D12_IDUNIT,
			       D12.D12_ENDDES, D12.D12_MAPSEP, D12.D12_IDMOV,  D12.R_E_C_N_O_ RECD12,
			       SB1.B1_PESO,    SB5.B5_ALTURLC, SB5.B5_LARGLC,  SB5.B5_COMPRLC
			  FROM %table:D12% D12
			  JOIN %table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = D12.D12_PRODUT AND SB1.%NotDel%
			  JOIN %table:SB5% SB5 ON SB5.B5_FILIAL = %xFilial:SB5% AND SB5.B5_COD = D12.D12_PRODUT AND SB5.%NotDel% AND SB5.B5_WMSEMB = '1'
			 WHERE D12.D12_FILIAL = %xFilial:D12%
			   AND D12.D12_ORIGEM = 'SC9'
			   AND D12.D12_MAPTIP = 1
			   AND %Exp:cWhere02%
			   AND D12.%NotDel%
			 ORDER BY D12.D12_FILIAL,D12.D12_CARGA,D12.D12_SEQCAR,D12.D12_CLIFOR,D12.D12_LOJA,D12.D12_DOC,
			          D12.D12_SERIE,D12.D12_ENDDES,D12.D12_IDUNIT,D12.D12_ENDORI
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
		oSection1:Cell('D12_MAPSEP'):SetValue(cMapa)
		oSection1:Cell('D12_IDUNIT'):SetValue(cCodUni)
		oSection1:Cell('DC1_DESUNI'):SetValue(cDesUni)
	
		// Impressão do código de barras
		oReport:PrintText('')
		oReport:SkipLine(5)
	
		MSBAR3("CODE128",nRow,nCol,Trim(cMapa),@oReport:oPrint,Nil,Nil,Nil,Nil ,1 ,Nil,Nil,Nil,.F.,,,.F.)
	
		oSection1:PrintLine()
	
		oReport:PrintText(STR0007) // Nr.Separador     : _______________
		oReport:PrintText(STR0008) // Nr.Conferente    : _______________
		oReport:PrintText(STR0009) // Nr.Embalador     : _______________
	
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
// W381Placa
// Busca a placa do caminhão que fará o transporte da carga 
// pertencente ao mapa de separação
//-----------------------------------------------------------
Function W381Placa()
Local aAreaAnt  := GetArea()
Local cPlaca    := ''
Local cQuery    := ''
Local cAliasNew := GetNextAlias()
	cQuery := "SELECT DA3_PLACA"
	cQuery +=  " FROM "+RetSqlName('DA3')+" DA3, "+RetSqlName('DAK')+" DAK "
	cQuery += " WHERE DA3.DA3_COD    = DAK.DAK_CAMINH "
	cQuery +=   " AND DA3_FILIAL     = '"+xFilial('DA3')+"'"
	cQuery +=   " AND DAK.DAK_FILIAL = '"+xFilial('DAK')+"'"
	cQuery +=   " AND DAK.DAK_COD    = '"+D12->D12_CARGA+"'"
	cQuery +=   " AND DAK.DAK_SEQCAR = '"+D12->D12_SEQCAR+"'"
	cQuery +=   " AND DA3.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DAK.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.T.,.F.)	
	If (cAliasNew)->(!Eof())
		cPlaca := (cAliasNew)->DA3_PLACA
	EndIf	
	RestArea(aAreaAnt)
Return cPlaca
//-----------------------------------------------------------
// W381DesUni
// Busca o código e a descrição do unitizador
// cCodUni  Código do unitizador
// cDesUni  Descrição do unitizador
//-----------------------------------------------------------
Function W381DesUni(cCodUni,cDesUni)
Local aAreaAnt  := GetArea()
Local cQuery    := ''
Local cAliasNew := ''
	If !Empty(mv_par08)
		DC1->(DbSetOrder(1))
		If DC1->(MsSeek(xFilial('DC1')+mv_par08))
			cCodUni := DC1->DC1_CODUNI
			cDesUni := DC1->DC1_DESUNI
		EndIf
	Else
		cQuery := "SELECT DC1_CODUNI, DC1_DESUNI"
		cQuery +=  " FROM "+RetSqlName('DC1')+" DC1, "+RetSqlName('DC2')+" DC2, "+RetSqlName('DC3')+" DC3"
		cQuery += " WHERE DC1.DC1_FILIAL = '"+xFilial('DC1')+"'"
		cQuery +=   " AND DC2.DC2_FILIAL = '"+xFilial('DC2')+"'"
		cQuery +=   " AND DC3.DC3_FILIAL = '"+xFilial('DC3')+"'"
		cQuery +=   " AND DC3.DC3_LOCAL  = '"+D12->D12_LOCORI+"'"
		cQuery +=   " AND DC3.DC3_CODPRO = '"+D12->D12_PRODUT+"'"
		cQuery +=   " AND DC3.DC3_TPESTR = '"+Posicione("DC8",1,xFilial("DC8")+Posicione("SBE",1,xFilial("SBE")+D12->(D12_LOCORI+D12_ENDORI),"BE_ESTFIS"),"DC8_TPESTR")+"'"
		cQuery +=   " AND DC1.DC1_CODUNI = DC2.DC2_CODUNI "
		cQuery +=   " AND DC3.DC3_CODNOR = DC2.DC2_CODNOR"
		cQuery +=   " AND DC1.D_E_L_E_T_ = ' '"
		cQuery +=   " AND DC2.D_E_L_E_T_ = ' '"
		cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasNew := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.T.,.F.)
	
		If (cAliasNew)->(!Eof())
			cCodUni := (cAliasNew)->DC1_CODUNI
			cDesUni := (cAliasNew)->DC1_DESUNI
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return
//-----------------------------------------------------------
// W381DesEnd
// Busca o código de configuração de endereço e formata a
// descrição do endereço conforme sua configuração
//-----------------------------------------------------------
Function W381DesEnd(cDesEnd,cPictEnd,aEndereco,cQryRel)
Local aAreaAnt  := GetArea()
Local cQuery    := ''
Local cAliasNew := GetNextAlias()
Local nTamDes   := 0
Local nCntFor   := 0
Local nTamMax   := 56
	cQuery := "SELECT SBE.BE_CODCFG, DC7.DC7_DESEND, DC7.DC7_POSIC"
	cQuery +=  " FROM "+RetSqlName('SBE')+" SBE, "+RetSqlName('DC7')+" DC7"
	cQuery += " WHERE SBE.BE_FILIAL  = '"+xFilial('SBE')+"'"
	cQuery +=   " AND DC7.DC7_FILIAL = '"+xFilial('DC7')+"'"
	cQuery +=   " AND SBE.BE_LOCAL   = '"+(cQryRel)->D12_LOCORI+"'"
	cQuery +=   " AND SBE.BE_LOCALIZ = '"+(cQryRel)->D12_ENDORI+"'"
	cQuery +=   " AND SBE.BE_CODCFG  = DC7.DC7_CODCFG"
	cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DC7.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.T.,.F.)
	
	While (cAliasNew)->(!Eof())
		aAdd(aEndereco,{(cAliasNew)->BE_CODCFG,AllTrim((cAliasNew)->DC7_DESEND),(cAliasNew)->DC7_POSIC})
		(cAliasNew)->(DbSkip())
	EndDo
	
	If	Len(aEndereco) > 0
		nTamDes := Int(nTamMax/Len(aEndereco))-1 // Divide tamanho para descrição do endereço de cada nível
		cDesEnd := ''
		For nCntFor := 1 To Len(aEndereco)
			cDesEnd += AllTrim(PadR(aEndereco[nCntFor,2],nTamDes))+'.'
		Next
		cDesEnd  := Left(cDesEnd,Len(cDesEnd)-1)
	
		// Pesquisa o picture de acordo com o código de configuração do endereço
		// Como este código será o mesmo em todas as posições do array, passando o da primeira posição
		cPictEnd := DLXPicEnd(aEndereco[1,1])
	EndIf
	
	RestArea(aAreaAnt)
Return
//-----------------------------------------------------------
// AjustaSX1
//-----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg    := 'WMR380'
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
	
		PutSx1('WMR380','01','Mapa          ?','¿Mapa            ?','Map           ?','mv_ch1','N', 1, 0, 0,'C','',''   ,'','','mv_par01','Gera e Imprime','Genera e Imprim','Generate &Print','','Imprime','Imprime','Print','','','','','','','','','',,,)
		PutSx1('WMR380','02','Carga     De  ?','¿De Carga        ?','From Cargo    ?','mv_ch2','C', 6, 0, 0,'G','','DAK','','','mv_par02','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','03','Carga     Ate ?','¿A Carga         ?','To Cargo      ?','mv_ch3','C', 6, 0, 0,'G','','DAK','','','mv_par03','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','04','Pedido    De  ?','¿De Pedido       ?','From Order    ?','mv_ch4','C', 6, 0, 0,'G','','SC5','','','mv_par04','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','05','Pedido    Ate ?','¿A Pedido        ?','To Order      ?','mv_ch5','C', 6, 0, 0,'G','','SC5','','','mv_par05','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','06','Mapa      De  ?','¿De Mapa         ?','From Map      ?','mv_ch6','C', 6, 0, 0,'G','',''   ,'','','mv_par06','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','07','Mapa      Ate ?','¿A Mapa          ?','To Map        ?','mv_ch7','C', 6, 0, 0,'G','',''   ,'','','mv_par07','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','08','Unit.Separacao?','¿Unit.Separacion ?','Sep. Unitizer ?','mv_ch8','C', 6, 0, 0,'G','','DC1','','','mv_par08','','','','','','','','','','','','','','','','',,,)
		PutSx1('WMR380','09','Alterar       ?','¿Modificar       ?','Modify        ?','mv_ch9','N', 1, 0, 2,'C','',''   ,'','','mv_par09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','',,,)
	
		cKey     := 'P.WMR38001.'
		aHelpPor := {'Defina se um novo mapa será gerado e ' ,'impresso ou se um mapa já existente ' ,'será apenas impresso.'}
		aHelpSpa := {'Defina si se generara e imprimira un ' ,'nuevo mapa o si solo se imprimira un ','mapa ya existente.'   }
		aHelpEng := {'Define if a new map will be generated ','and printed or if an existing map '   ,'will be only printed.'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38002.'
		aHelpPor := {'Número da carga inicial a ser ','considerada no intervalo de impressão.'             }
		aHelpSpa := {'Numero de la carga inicial a ' ,'considerarse en el intervalo de '      ,'impresion.'}
		aHelpEng := {'Number of initial cargo to be ','considered in the print range.'                     }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38003.'
		aHelpPor := {'Número da carga final a ser considerada ','no intervalo de impressão.'   }
		aHelpSpa := {'Numero de la carga final a considerarse ','en el intervalo de impresion.'}
		aHelpEng := {'Number of final cargo to be considered ' ,'in the print range.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38004.'
		aHelpPor := {'Número do pedido inicial a ser ','considerado no intervalo de impressão.'             }
		aHelpSpa := {'Numero de lo pedido inicial a ' ,'considerarse en el intervalo de '      ,'impresion.'}
		aHelpEng := {'Number of initial order to be ' ,' considered in the print range.'                    }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38005.'
		aHelpPor := {'Número do pedido final a ser ','considerado no intervalo de impressão.'             }
		aHelpSpa := {'Numero de lo pedido final a ' ,'considerarse en el intervalo de '      ,'impresion.'}
		aHelpEng := {'Number of final order to be ' ,'considered in the print range.'                     }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38006.'
		aHelpPor := {'Número do mapa inicial a ser considerado',' no intervalo de impressão.'  }
		aHelpSpa := {'Numero del mapa inicial a considerarse ' ,'en el intervalo de impresion.'}
		aHelpEng := {'Number of initial map to be considered ' ,'in the print range.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38007.'
		aHelpPor := {'Número do mapa final a ser considerada ' ,'no intervalo de impressão.'}
		aHelpSpa := {'Numero del mapa final a considerarse en ','el intervalo de impresion.'}
		aHelpEng := {'Number of final map to be considered in ','the print range.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38008.'
		aHelpPor := {'Código do unitizador.' }
		aHelpSpa := {'Codigo del unitizador.'}
		aHelpEng := {'Unitizer code.'        }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR38009.'
		aHelpPor := {'Altera o mapa?'    }
		aHelpSpa := {'¿Modifica el mapa?'}
		aHelpEng := {'Modify map?'       }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)	
	EndIf
Return

