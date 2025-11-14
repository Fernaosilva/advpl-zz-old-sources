#include 'Protheus.ch'  
#include 'WMSR341.ch'

#DEFINE WMSA43101 "WMSA43101"

//---------------------------------------------------------------------------
/*/{Protheus.doc} WmsR341
Relatorio de analise de carga x pedido
@author Flavio Luiz Vicco
@since 21/06/2006
@version 1.0
/*/
//---------------------------------------------------------------------------
Function WmsR341()
Local oReport
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WmsR340()
	EndIf	
	AjustaSX1()	
	// Interface de impressao
	oReport:= ReportDef()
	oReport:PrintDialog()
Return NIL
//----------------------------------------------------------
// Definições do relatório
//----------------------------------------------------------
Static Function ReportDef()
Local oReport
Local oSection1
Local oCell
Local cTitle := OemToAnsi(STR0001) // ANALISE DE CARGA X PEDIDO
	//-----------------------------------------------------------------------
	// Criacao do componente de impressao
	// TReport():New
	// ExpC1 : Nome do relatorio
	// ExpC2 : Titulo
	// ExpC3 : Pergunte
	// ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao
	// ExpC5 : Descricao
	//-----------------------------------------------------------------------
	oReport := TReport():New("WMSR341",cTitle,"WMR340",{|oReport| ReportPrint(oReport,'SC9')},STR0009) // Analise de carga x pedido apresentando o status do servico
	//-----------------------------------------------------------------------
	//  Variaveis utilizadas para parametros
	//  mv_par01  //  Carga   De  ?
	//  mv_par02  //          Ate ?
	//  mv_par03  //  Armazem De  ?
	//  mv_par04  //          Ate ?
	//  mv_par05  //  Servico Separacao   ?
	//  mv_par06  //  Tarefa  Separacao   ?
	//  mv_par07  //  Servico Conferencia ?
	//  mv_par08  //  Tarefa  Conferecia  ?
	//  mv_par09  //  Pedidos com bloqueio? Sim / Nao
	//-----------------------------------------------------------------------
	Pergunte(oReport:uParam,.F.)
	//-----------------------------------------------------------------------
	// Criacao da secao utilizada pelo relatorio
	// TRSection():New
	// ExpO1 : Objeto TReport que a secao pertence
	// ExpC2 : Descricao da seçao
	// ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela
	//         sera considerada como principal para a seção.
	// ExpA4 : Array com as Ordens do relatório
	// ExpL5 : Carrega campos do SX3 como celulas
	//         Default : False
	// ExpL6 : Carrega ordens do Sindex
	//         Default : False
	//-----------------------------------------------------------------------
	// Criacao da celulas da secao do relatorio
	// TRCell():New
	// ExpO1 : Objeto TSection que a secao pertence
	// ExpC2 : Nome da celula do relatório. O SX3 será consultado
	// ExpC3 : Nome da tabela de referencia da celula
	// ExpC4 : Titulo da celula
	//         Default : X3Titulo()
	// ExpC5 : Picture
	//         Default : X3_PICTURE
	// ExpC6 : Tamanho
	//         Default : X3_TAMANHO
	// ExpL7 : Informe se o tamanho esta em pixel
	//         Default : False
	// ExpB8 : Bloco de código para impressao.
	//         Default : ExpC2
	//-----------------------------------------------------------------------
	oSection1:= TRSection():New(oReport,STR0019,{"SC9"},/*aOrdem*/) // Itens de pedidos de venda liberados
	oSection1:SetHeaderPage()
	TRCell():New(oSection1,"C9_CARGA",		"SC9",STR0010,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Carga
	TRCell():New(oSection1,"C9_PEDIDO",	"SC9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C9_PRODUTO",	"SC9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C9_QTDLIB",	"SC9",STR0011,PesqPictQt('C9_QTDLIB'),/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Qtde
	TRCell():New(oSection1,"C9_LOTECTL",	"SC9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C9_SERVIC",	"SC9",STR0012,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Cod
	TRCell():New(oSection1,"C9_BLWMS",		"SC9",STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Blq
	TRCell():New(oSection1,"CSTSERV",		"",STR0014,,17) // Servico
	TRCell():New(oSection1,"CSTSEPAR",		"",STR0015,,17) // Separacao
	TRCell():New(oSection1,"CSTCONFE",		"",STR0016,,17) // Conferencia
	TRCell():New(oSection1,"CLIBFAT",		"",STR0017,,3) // Lib.Faturar
Return(oReport)
//----------------------------------------------------------
// Impressão do relatório
//----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasSB1)
Local oSection1 := oReport:Section(1)
Local cAliasNew := "SC9"
Local aSx3Box1  := RetSx3Box(Posicione('SX3',2,'DCF_STSERV','X3CBox()'),,,1)
Local aSx3Box2  := RetSx3Box(Posicione('SX3',2,'D12_STATUS','X3CBox()'),,,1)
Local cVazio1   := Space(Len(SC9->C9_NFISCAL))
Local cVazio2   := Space(Len(SC9->C9_BLEST))
Local cVazio3   := Space(Len(SC9->C9_BLCRED))
Local cVazio4   := Space(Len(SC9->C9_CARGA))
Local cStServ   := ""
Local cStSepar  := ""
Local cStConfe  := ""
Local cSelect   := "%%"
Local cJoin     := "%%"
Local cWhere    := "%%"

	dbSelectArea(cAliasNew)
	dbSetOrder(1)
	// Filtragem do relatório
	If	!Empty(mv_par07) .And. !Empty(mv_par08)
		cSelect := "%, Min(D122.D12_STATUS) STCONFE%"
		cJoin   :=  "%JOIN "+RetSqlName('D12')+" D122"
		cJoin   +=    " ON D122.D12_FILIAL = '"+xFilial("D12")+"'" 
		cJoin   +=   " AND D122.D12_IDDCF  = DCR.DCR_IDORI" 
		cJoin   +=   " AND D122.D12_SERVIC = '"+mv_par07+"'" 
		cJoin   +=   " AND D122.D12_TAREFA = '"+mv_par08+"'" 
		cJoin   +=   " AND D122.D_E_L_E_T_ = ' '%"
	EndIf
	If	mv_par09 == 1
		cWhere := "%AND SC9.C9_BLWMS <> '05'%"
	EndIf
	
	cAliasNew := GetNextAlias()
	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:uParam)
	// Query do relatório da secao 1
	oReport:Section(1):BeginQuery()
	
	BeginSql Alias cAliasNew	
		SELECT C9_CARGA, 
		       C9_PEDIDO, 
		       Min(C9_PRODUTO) C9_PRODUTO, 
		       Min(C9_QTDLIB) C9_QTDLIB, 
		       Min(C9_LOTECTL) C9_LOTECTL, 
		       Min(C9_BLWMS) C9_BLWMS, 
		       Min(C9_SERVIC) C9_SERVIC, 
		       Min(DCF_STSERV) DCF_STSERV, 
		       Min(D121.D12_STATUS) STSEPAR
		%Exp:cSelect%
		  FROM %table:SC9% SC9
		  JOIN %table:DCF% DCF  
		    ON DCF.DCF_FILIAL = %xFilial:DCF% 
		   AND DCF.DCF_ID     = SC9.C9_IDDCF
		   AND DCF.%NotDel%
		  JOIN %table:DCR% DCR
		    ON DCR.DCR_FILIAL = %xFilial:DCR% 
		   AND DCR.DCR_IDDCF  = DCF.DCF_ID
		   AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN
		   AND DCR.%NotDel% 
		  JOIN %table:D12% D121 
		    ON D121.D12_FILIAL = %xFilial:D12% 
		   AND D121.D12_IDDCF  = DCR.DCR_IDORI  
		   AND D121.D12_SERVIC = %Exp:mv_par05% 
		   AND D121.D12_TAREFA = %Exp:mv_par06% 
		   AND D121.%NotDel%
		%Exp:cJoin%
		 WHERE C9_FILIAL  = %xFilial:SC9%
		   AND C9_LOCAL   BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		   AND C9_NFISCAL = %Exp:cVazio1%
		   AND C9_BLEST   = %Exp:cVazio2%
		   AND C9_BLCRED  = %Exp:cVazio3%
		   AND C9_CARGA  <> %Exp:cVazio4%
		   AND C9_CARGA   BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
		   AND SC9.%NotDel%
		 %Exp:cWhere%
		 GROUP BY C9_CARGA, 
		          C9_PEDIDO
		 ORDER BY C9_CARGA, 
		          C9_PEDIDO
	EndSql
	// Metodo EndQuery ( Classe TRSection )
	// Prepara o relatório para executar o Embedded SQL.
	// ExpA1 : Array com os parametros do tipo Range
	
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
	
	oReport:SetMeter(RecCount())
	oSection1:Init()
	dbSelectArea(cAliasNew)
	While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
		If oReport:Cancel()
			Exit
		EndIf
		oReport:IncMeter()
	
		cStServ := (cAliasNew)->DCF_STSERV
		cStSepar:= (cAliasNew)->STSEPAR
		If	!Empty(mv_par07) .And. !Empty(mv_par08)
			cStConfe:= (cAliasNew)->STCONFE
		EndIf
	
		If	( nSeek := Ascan( aSx3Box1, { |x| x[ 2 ] == cStServ } ) ) > 0
			oSection1:Cell("CSTSERV"):SetValue(Left(aSx3Box1[ nSeek, 3 ],17))
		EndIf
		If	( nSeek := Ascan( aSx3Box2, { |x| x[ 2 ] == cStSepar } ) ) > 0
			oSection1:Cell("CSTSEPAR"):SetValue(Left(aSx3Box2[ nSeek, 3 ],17))
		EndIf
		If	!Empty(mv_par07) .And. !Empty(mv_par08)
			If	( nSeek := Ascan( aSx3Box2, { |x| x[ 2 ] == cStConfe } ) ) > 0
				oSection1:Cell("CSTCONFE"):SetValue(Left(aSx3Box2[ nSeek, 3 ],17))
			EndIf
			oSection1:Cell("CLIBFAT"):SetValue(Iif((cAliasNew)->C9_BLWMS=='05' .And. cStConfe == '1',STR0006,STR0007)) // Sim // Nao
		EndIf
		oSection1:PrintLine()
		(cAliasNew)->(dbSkip())
	EndDo
	oSection1:Finish()
Return NIL
//----------------------------------------------------------
// AjustaSX1()
//----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg      := 'WMR340'
Local nTamSX1    := Len(SX1->X1_GRUPO)
Local aHelpPor01 := {'Carga inicial.'}
Local aHelpEsp01 := {'Carga inicial.'}
Local aHelpEng01 := {'Initial Cargo.'}

Local aHelpPor02 := {'Carga final.'}
Local aHelpEsp02 := {'Carga final.'}
Local aHelpEng02 := {'Final Cargo.'}

Local aHelpPor03 := {'Armazem inicial.'}
Local aHelpEsp03 := {'Almacén inicial.'}
Local aHelpEng03 := {'Initial warehouse.'}

Local aHelpPor04 := {'Armazem final.'}
Local aHelpEsp04 := {'Almacén final.'}
Local aHelpEng04 := {'Final warehouse.'}

Local aHelpPor05 := {'Codigo do Servico referente a','separacao de produtos.'}
Local aHelpEsp05 := {'Código del servicio referente a la','separación de productos.'}
Local aHelpEng05 := {'Service code related to product','distribution.'}

Local aHelpPor06 := {'Codigo da Tarefa referente a','separacao de produtos.'}
Local aHelpEsp06 := {'Código de la tarea referente a la','separación de productos.'}
Local aHelpEng06 := {'Task code related to product','distribution.'}

Local aHelpPor07 := {'Codigo do Servico referente a','conferencia de produtos. Informe','branco se nao houver conferencia.'}
Local aHelpEsp07 := {'Código del servicio referente al','cotejo de productos. Deje en blanco','si no hubiera cotejo.'}
Local aHelpEng07 := {'Service code related to produt','verification. Leave the field in','blank if verification is not required.'}

Local aHelpPor08 := {'Codigo da Tarefa referente a','conferencia de produtos. Informe','branco se nao houver conferencia.'}
Local aHelpEsp08 := {'Código de la tarea referente al','cotejo de productos. Deje en blanco','si no hubiera cotejo.'}
Local aHelpEng08 := {'Task code related to produt','verification. Leave the field in','blank if verification is not required.'}

Local aHelpPor09 := {'Somente pedidos com bloqueio','de WMS?'}
Local aHelpEsp09 := {'¿Solo pedidos con bloqueo','de WMS?'}
Local aHelpEng09 := {'Only orders with WMS lock?'}
	// Verifica se a pergunta 01 esta atualizada - Se nao estiver, apaga todas as perguntas...
	If SX1->(MsSeek(PADR(cPerg,nTamSX1)+'03', .F.) .And. "ARMAZEM" $ (Upper(X1_PERSPA)))
		If SX1->(MsSeek(PADR(cPerg,nTamSX1)+'01', .F.))
			Do While !SX1->(Eof()) .And. PADR(cPerg,nTamSX1) == SX1->X1_GRUPO
				Reclock('SX1', .F.)
				dbDelete()
				MsUnlock()
				SX1->(dbSkip())
			EndDo
		EndIf
	EndIf
	// Verifica se a pergunta 09 esta atualizada
	If SX1->(MsSeek(PADR(cPerg,nTamSX1)+'09', .F.) .And. "SITUACAO" $ (Upper(X1_PERGUNT)))
		Reclock('SX1', .F.)
		dbDelete()
		MsUnlock()
	EndIf
	PutSx1(cPerg,'01','Carga   De                  ?','¿De Carga                ?','From Load               ?','mv_ch1','C', 6, 0, 0,'G','',''   ,'','','mv_par01','','','','','','','','','','','','','','','','',aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSx1(cPerg,'02','Carga   Ate                 ?','¿A  Carga                ?','To   Load               ?','mv_ch2','C', 6, 0, 0,'G','',''   ,'','','mv_par02','','','','','','','','','','','','','','','','',aHelpPor02,aHelpEng02,aHelpEsp02)
	PutSx1(cPerg,'03','Armazem De                  ?','¿De Almacem              ?','From Warehouse          ?','mv_ch3','C', 2, 0, 0,'G','',''   ,'','','mv_par03','','','','','','','','','','','','','','','','',aHelpPor03,aHelpEng03,aHelpEsp03)
	PutSx1(cPerg,'04','Armazem Ate                 ?','¿A  Almacem              ?','To Warehouse            ?','mv_ch4','C', 2, 0, 0,'G','',''   ,'','','mv_par04','','','','','','','','','','','','','','','','',aHelpPor04,aHelpEng04,aHelpEsp04)
	PutSx1(cPerg,'05','Servico Separacao           ?','¿Service separacion      ?','Service Separacao       ?','mv_ch5','C', 3, 0, 0,'G','','DC5','','','mv_par05','','','','','','','','','','','','','','','','',aHelpPor05,aHelpEng05,aHelpEsp05)
	PutSx1(cPerg,'06','Tarefa  Separacao           ?','¿Tarea   separacion      ?','Task Separacao          ?','mv_ch6','C', 3, 0, 0,'G','',''   ,'','','mv_par06','','','','','','','','','','','','','','','','',aHelpPor06,aHelpEng06,aHelpEsp06)
	PutSx1(cPerg,'07','Servico Conferencia         ?','¿Servicio Verificacion   ?','Checking Service        ?','mv_ch7','C', 3, 0, 0,'G','','DC5','','','mv_par07','','','','','','','','','','','','','','','','',aHelpPor07,aHelpEng07,aHelpEsp07)
	PutSx1(cPerg,'08','Tarefa  Conferencia         ?','¿Tarea    Verificacion   ?','Checking Task           ?','mv_ch8','C', 3, 0, 0,'G','',''   ,'','','mv_par08','','','','','','','','','','','','','','','','',aHelpPor08,aHelpEng08,aHelpEsp08)
	PutSx1(cPerg,'09','Somente pedidos com bloqueio?','¿Solo pedidos con bloqueo?','Onlyorders with WMS lock?','mv_ch9','N', 1, 0, 0,'C','',''   ,'','','mv_par09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','',aHelpPor09,aHelpEng09,aHelpEsp09)
Return NIL