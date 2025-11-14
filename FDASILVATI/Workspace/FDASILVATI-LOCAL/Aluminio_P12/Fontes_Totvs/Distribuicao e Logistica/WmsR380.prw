#include 'Protheus.ch'  
#include 'Wmsr380.ch'

//-----------------------------------------------------------
/*/{Protheus.doc} WMSR380
Geração e impressão do mapa de separação fracionado                                 

@version	P11
@since   03/05/06 - revisão 15/09/14
/*/
//-----------------------------------------------------------
Function WmsR380()
Local oReport	
	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSR381()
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
Local cTitle   := STR0001 // Mapa de Separação Fracionado 
Local cPictQtd := PesqPict("SDB","DB_QUANT")     
Local nTamQtd  := TamSx3("DB_QUANT")[1]          
Local cPictUM  := PesqPict("SB1","B1_UM")    
	// Definição do relatório
	oReport := TReport():New('WMSR380', cTitle,'WMR380',{|oReport| ReportPrint(oReport,cQryRel)},STR0028) // Este relatório tem por objetivo Gerar e Imprimir ou apenas Imprimir um Mapa de Separação para quantidades fracionadas, de acordo com os parâmetros informados.
	
	// Verifica os parâmetros selecionados via Pergunte
	AjustaSX1()
	Pergunte(oReport:GetParam(),.F.)    
	
	// Seção 1 - Informações do mapa de separação e documento
	oSection1 := TRSection():New(oReport,STR0029,{'SDB','DC1','DA3'},,,,,,,,,,,.T.,,,,,3) // Cabeçalho Mapa de Separação
	TRCell():New(oSection1,'DB_MAPSEP' ,'SDB'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DB_CARGA'  ,'SDB'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DB_DOC'    ,'SDB'    , STR0031  ,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,  {|| Iif(WmsCarga((cQryRel)->DB_CARGA),'',(cQryRel)->DB_DOC)}) // Pedido
	TRCell():New(oSection1,'DB_ENDDES' ,'SDB'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DB_UNITIZ' ,'SDB'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DC1_DESUNI','DC1'    ,/*Titulo*/,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'DA3_PLACA' ,'DA3'    , STR0025  ,/*Picture*/            ,/*Tamanho*/,/*lPixel*/,  {|| W380Placa()             }  ) // Placa do Veiculo
	
	// Seção 2 - Itens do mapa de separação
	oSection2 := TRSection():New(oSection1,STR0030,{'SDB','SB1'},,,,,,,,,,,,2) // Itens do Mapa de Separação
	TRCell():New(oSection2,'DB_CLIFOR' ,'SDB'    , STR0018  ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'DB_LOJA'   ,'SDB'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'DB_PRODUTO','SDB'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'B1_DESC'   ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'DB_QUANT'  ,'SDB'    , STR0019  ,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'B1_UM'     ,'SB1'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'DB_LOCAL'  ,'SDB'    ,/*Titulo*/,/*Picture*/           ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'DB_LOCALIZ','SDB'    ,/*Titulo*/,/*Picture*/           ,  20       ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,'PSTOTAL'   ,/*Alias*/, STR0021  , cPictQtd             , nTamQtd   ,/*lPixel*/, {|| ((cQryRel)->DB_QUANT * (cQryRel)->B1_PESO)                                                   },,,,,,.T.) // Peso Total (KG)
	TRCell():New(oSection2,'CUBAGEM'   ,/*Alias*/, STR0022  , PesqPictQt('B1_PESO'), nTamQtd   ,/*lPixel*/, {|| ((cQryRel)->DB_QUANT * (cQryRel)->B5_ALTURLC * (cQryRel)->B5_LARGLC * (cQryRel)->B5_COMPRLC) },,,,,,.T.) // Cubagem
	
	// Cabeçalhos e células que não devem aparecer no relatório
	oSection2:Cell('B1_UM'  ):HideHeader()
	oSection2:Cell('PSTOTAL'):HideHeader()
	oSection2:Cell('CUBAGEM'):HideHeader()
	oSection2:Cell('PSTOTAL'):Hide()
	oSection2:Cell('CUBAGEM'):Hide()
	
	// Posiciona as tabelas secundárias utilizadas na impressão do relatório
	TRPosition():New(oSection2,'SB1',1,{|| xFilial('SB1')+SDB->DB_PRODUTO})
	
	// Define que a seção filha utiliza a query da seção pai na impressão da seção
	oSection2:SetParentQuery()
	
	// Definição das quebras e totalizadores que serão impressos
	oBreak := TRBreak():New(oSection1,oSection1:Cell('DB_MAPSEP'),STR0026,.T.) // 'Totais'
	TRFunction():New(oSection2:Cell('DB_PRODUTO'),NIL,'COUNT',oBreak, STR0020   ,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.) // Nr. Itens
	TRFunction():New(oSection2:Cell('PSTOTAL')   ,NIL,'SUM'  ,oBreak,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)
	TRFunction():New(oSection2:Cell('CUBAGEM')   ,NIL,'SUM'  ,oBreak,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)

Return oReport
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cQryRel)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cSemMpSep := Space(Len(SDB->DB_MAPSEP))
Local cStatAExe := SuperGetMV('MV_RFSTAEX', .F., '4') // DB_STATUS indincando Atividade A Executar
Local cWhere01  := ''
Local cWhere02  := ''
Local cMapa     := ''
Local cSeekQry  := ''
Local cCodUni   := ''
Local cDesUni   := ''
Local cDesEnd	 := ''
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
	
	cWhere01 := "%'"+CriaVar("DB_ESTORNO",.F.)+"'%"
	If	mv_par01 == 1
		cWhere02 := "% SDB.DB_STATUS = '"+cStatAExe+"'"
		cWhere02 += " AND SDB.DB_CARGA BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"
		cWhere02 += " AND SDB.DB_DOC BETWEEN '"+mv_par04+"' AND '"+mv_par05+"'"
		If	mv_par09 == 1
			cWhere02 += " AND DB_MAPSEP  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' %"
		Else
			cWhere02 += " AND DB_MAPSEP = '"+cSemMpSep+"' %"
		EndIf
	Else
		cWhere02 := "% SDB.DB_MAPSEP BETWEEN '"+mv_par06+"' AND '"+mv_par07+"'"
		cWhere02 += " AND SDB.DB_MAPSEP <> ' '"
		cWhere02 += " AND SDB.DB_STATUS IN ('4','3','2','-') %"
	EndIf
	// Query do relatorio 
	oSection1:BeginQuery()
	BeginSql Alias cQryRel		
		SELECT SDB.DB_FILIAL, SDB.DB_CARGA, SDB.DB_SEQCAR, SDB.DB_DOC, SDB.DB_SERIE, SDB.DB_CLIFOR, SDB.DB_LOJA,
	          SDB.DB_PRODUTO, SDB.DB_QUANT, SDB.DB_LOCAL, SDB.DB_LOCALIZ, SDB.DB_UNITIZ,       
	          SDB.DB_ENDDES, SDB.DB_MAPSEP, SDB.DB_IDMOVTO, SDB.R_E_C_N_O_ RECSDB, 
	          SB1.B1_PESO, SB5.B5_ALTURLC, SB5.B5_LARGLC, SB5.B5_COMPRLC
		
		FROM %table:SDB% SDB
		
		JOIN %table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = SDB.DB_PRODUTO AND SB1.%NotDel%
		
		JOIN %table:SB5% SB5 ON SB5.B5_FILIAL = %xFilial:SB5% AND SB5.B5_COD = SDB.DB_PRODUTO AND SB5.%NotDel% AND
		SB5.B5_WMSEMB = '1'
		
		WHERE SDB.DB_FILIAL  = %xFilial:SDB% AND
				SDB.DB_ESTORNO = %Exp:cWhere01% AND
				SDB.DB_ATUEST  = 'N' AND
				SDB.DB_TM      > '500' AND
				SDB.DB_TIPO    = 'B' AND
				%Exp:cWhere02% And
				SDB.%NotDel%
		
		ORDER BY SDB.DB_FILIAL,SDB.DB_CARGA,SDB.DB_SEQCAR,SDB.DB_CLIFOR,SDB.DB_LOJA,SDB.DB_DOC,SDB.DB_SERIE,SDB.DB_ENDDES,SDB.DB_UNITIZ,SDB.DB_LOCALIZ	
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
			cMapa := (cQryRel)->DB_MAPSEP
		EndIf
		
		// Busca o código de configuração de endereço e formata sua descrição
		// (assumindo que todos os endereços possuam a mesma configuração)
		aEndereco := {}
		W380DesEnd(@cDesEnd,@cPictEnd,aEndereco,cQryRel)
		
		// Busca código e descrição do unitizador
		W380DesUni(@cCodUni,@cDesUni)
	
		oSection1:Init()
		// Início da impressão das informações do mapa de separação e documento	
		oSection1:Cell('DB_MAPSEP' ):SetValue(cMapa)
		oSection1:Cell('DB_UNITIZ' ):SetValue(cCodUni)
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
			oSection2:Cell('DB_LOCALIZ'):SetTitle(cDesEnd)
			oSection2:Cell('DB_LOCALIZ'):SetPicture(cPictEnd)
		EndIf
			
		// Guarda as informações para controlar a geração e impressão de uma CARGA por mapa de separação, se utilizar carga
		// Ou um PEDIDO por mapa de separação, se não utilizar carga
		lCarga := WmsCarga((cQryRel)->DB_CARGA)
		If lCarga
			cSeekQry := (cQryRel)->DB_FILIAL+(cQryRel)->DB_CARGA+(cQryRel)->DB_SEQCAR+(cQryRel)->DB_ENDDES+(cQryRel)->DB_UNITIZ
			bSeekQry := {|| cSeekQry == (cQryRel)->DB_FILIAL+(cQryRel)->DB_CARGA+(cQryRel)->DB_SEQCAR+(cQryRel)->DB_ENDDES+(cQryRel)->DB_UNITIZ}
		Else
			cSeekQry := (cQryRel)->DB_FILIAL+(cQryRel)->DB_DOC+(cQryRel)->DB_CLIFOR+(cQryRel)->DB_ENDDES+(cQryRel)->DB_UNITIZ
			bSeekQry := {|| cSeekQry == (cQryRel)->DB_FILIAL+(cQryRel)->DB_DOC+(cQryRel)->DB_CLIFOR+(cQryRel)->DB_ENDDES+(cQryRel)->DB_UNITIZ}
		EndIf
		
		aAtiv := {}
		While !(cQryRel)->(Eof()) .And. EVal(bSeekQry)
		
			SDB->(DbGoTo((cQryRel)->RECSDB))
			
			// Deve tratar o caso de uma mesma tarefa possuir mais de uma atividade
			// Ex: movimento horizontal - movimento vertical
			// Neste caso, deve imprimir a primeira atividade e pular a impressão das demais
			nSeek := AScan(aAtiv,{|x| x == (cQryRel)->DB_IDMOVTO})
			If nSeek <= 0
			   AAdd(aAtiv, (cQryRel)->DB_IDMOVTO)
			   oSection2:PrintLine()
			EndIf
			
			// Se gera e imprime, atualiza registro SDB
			If mv_par01 == 1
				RecLock('SDB')
				SDB->DB_MAPSEP := cMapa
				SDB->(MsUnlock())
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
// W380Placa
// Busca a placa do caminhão que fará o transporte da carga 
// pertencente ao mapa de separação
//-----------------------------------------------------------
Function W380Placa()
Local aAreaAnt  := GetArea()
Local cPlaca    := ''
Local cQuery    := ''
Local cAliasNew := GetNextAlias()	
	cQuery := "SELECT DA3_PLACA"
	cQuery +=  " FROM "+RetSqlName('DA3')+" DA3, "+RetSqlName('DAK')+" DAK "
	cQuery += " WHERE DA3.DA3_COD    = DAK.DAK_CAMINH "
	cQuery +=   " AND DA3_FILIAL     = '"+xFilial('DA3')+"'"
	cQuery +=   " AND DAK.DAK_FILIAL = '"+xFilial('DAK')+"'"
	cQuery +=   " AND DAK.DAK_COD    = '"+SDB->DB_CARGA+"'"
	cQuery +=   " AND DAK.DAK_SEQCAR = '"+SDB->DB_SEQCAR+"'"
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
// W380DesUni
// Busca o código e a descrição do unitizador
// cCodUni  Código do unitizador
// cDesUni  Descrição do unitizador
//-----------------------------------------------------------
Function W380DesUni(cCodUni,cDesUni)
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
		cQuery +=   " AND DC3.DC3_LOCAL  = '"+SDB->DB_LOCAL+"'"
		cQuery +=   " AND DC3.DC3_CODPRO = '"+SDB->DB_PRODUTO+"'"
		cQuery +=   " AND DC3.DC3_TPESTR = '"+SDB->DB_ESTFIS+"'"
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
// W380DesEnd 
// Busca o código de configuração de endereço e formata a 
// descrição do endereço conforme sua configuração
//-----------------------------------------------------------
Function W380DesEnd(cDesEnd,cPictEnd,aEndereco,cQryRel)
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
	cQuery +=   " AND SBE.BE_LOCAL   = '"+(cQryRel)->DB_LOCAL+"'"
	cQuery +=   " AND SBE.BE_LOCALIZ = '"+(cQryRel)->DB_LOCALIZ+"'"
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

