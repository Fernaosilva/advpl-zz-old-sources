#include 'Protheus.ch'  
#include 'WMSR361.ch'

//---------------------------------------------------------------------------
/*/{Protheus.doc} WmsR350
Relatorio de rastreamento de produto
@author Flavio Luiz Vicco
@since 20/06/2006
@version 1.0
/*/
//---------------------------------------------------------------------------
Function WmsR361()
Local oReport
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WmsR360()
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
Local cTitle    := OemToAnsi(STR0001) // RASTREAMENTO DE PRODUTO
Local oReport
Local oSection1
Local oCell
	//-----------------------------------------------------------------------
	// Criacao do componente de impressao
	// TReport():New
	// ExpC1 : Nome do relatorio
	// ExpC2 : Titulo
	// ExpC3 : Pergunte
	// ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao
	// ExpC5 : Descricao
	//-----------------------------------------------------------------------
	oReport := TReport():New("WMSR361",cTitle,"WMR360",{|oReport| ReportPrint(oReport,'D12','D14','SX51','SX52','SX53','DCD')},STR0008) // Relatório de rastreamento da movimentação de produtos
	oReport:SetLandscape()
	//-----------------------------------------------------------------------
	// Variaveis utilizadas para parametros
	// mv_par01  //  Armazem        De  ?
	// mv_par02  //                 Ate ?
	// mv_par03  //  Endereco       De  ?
	// mv_par04  //                 Ate ?
	// mv_par05  //  Documento      De  ?
	// mv_par06  //                 Ate ?
	// mv_par07  //  Carga          De  ?
	// mv_par08  //                 Ate ?
	// mv_par09  //  Produto        De  ?
	// mv_par10  //                 Ate ?
	// mv_par11  //  Data Movimento De  ?
	// mv_par12  //                 Ate ?
	// mv_par13  //  Servico        De  ?
	// mv_par14  //                 Ate ?
	// mv_par15  //  Tarefa         De  ?
	// mv_par16  //                 Ate ?
	// mv_par17  //  Lote           De  ?
	// mv_par18  //                 Ate ?
	// mv_par19  //  Sublote        De  ?
	// mv_par20  //                 Ate ?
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
	oSection1:= TRSection():New(oReport,STR0021,{"D12"},/*aOrdem*/) // Movimentos por endereco
	oSection1:SetHeaderPage()
	TRCell():New(oSection1,"D12_DOC"	,"D12",STR0009,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Docto.
	TRCell():New(oSection1,"D12_CARGA"	,"D12",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"D12_PRODUT","D12",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection1,"D12_DTGERA","D12")
	TRCell():New(oSection1,"D12_HRGERA","D12",STR0010) // Hr In
	TRCell():New(oSection1,"D12_HORFIM","D12",STR0011) // Hr Fi
	TRCell():New(oSection1,"DSERVIC"	,	"",	STR0012,,13) // Servico
	TRCell():New(oSection1,"DTAREFA"	,	"",	STR0013,,13) // Tarefa
	TRCell():New(oSection1,"DATIVID"	,	"",	STR0014,,13) // Atividade
	TRCell():New(oSection1,"DCD_NOMFUN","DCD",STR0015,,08) // RecHum
	TRCell():New(oSection1,"D12_ENDORI","D12",STR0016) // End. Origem
	TRCell():New(oSection1,"D12_ENDDES","D12")
	TRCell():New(oSection1,"D12_LOTECT","D12")
	TRCell():New(oSection1,"D12_NUMLOT","D12")
	TRCell():New(oSection1,"D12_TM"    ,"D12",STR0017) // TP Movto
	TRCell():New(oSection1,"D12_QTDMOV","D12",STR0018) // Qtde.Movtos
	TRCell():New(oSection1,"D14_QTDEST","D14",STR0019,PesqPictQt('D14_QTDEST')) // Saldo Endereco
	TRCell():New(oSection1,"D14_QTDEMP","D14",STR0020,PesqPictQt('D14_QTDEMP')) // Empenho
	oSection1:Cell("DSERVIC"):SetLineBreak()
	oSection1:Cell("DTAREFA"):SetLineBreak()
	oSection1:Cell("DATIVID"):SetLineBreak()
	oSection1:Cell("DCD_NOMFUN"):SetLineBreak()
Return(oReport)
//----------------------------------------------------------
// Impressão do relatório
//----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasD12)
Local oSection1 := oReport:Section(1)
Local cAliasNew := "D12"
	dbSelectArea(cAliasNew)
	dbSetOrder(1)
	cAliasNew := GetNextAlias()
	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())
	// Query do relatório da secao 1
	oReport:Section(1):BeginQuery()
	BeginSql Alias cAliasNew
	SELECT D12.D12_DOC,    D12.D12_CARGA,  D12.D12_PRODUT, D12.D12_DTGERA, D12.D12_HRGERA, D12.D12_HORFIM, SX51.X5_DESCRI DSERVIC,
			DCD.DCD_NOMFUN, D12.D12_ENDORI, D12.D12_ENDDES, D12.D12_LOTECT, SX52.X5_DESCRI DTAREFA, SX53.X5_DESCRI DATIVID, 
			D12.D12_NUMLOT, D12.D12_TM,     D12.D12_QTDMOV, D14.D14_QTDEST, D14.D14_QTDEMP
	  FROM %table:D12% D12
	  LEFT JOIN %table:D14% D14  ON D14.D14_FILIAL = %xFilial:D14% AND D14.D14_LOCAL  = D12.D12_LOCDES AND D14.D14_ENDER = D12.D12_ENDDES AND D14.D14_QTDEST > 0 AND D14.%NotDel%
	  LEFT JOIN %table:SX5% SX51 ON SX51.X5_FILIAL = %xFilial:SX5% AND SX51.X5_TABELA = 'L4'           AND SX51.X5_CHAVE = D12.D12_SERVIC AND SX51.%NotDel%
	  LEFT JOIN %table:SX5% SX52 ON SX52.X5_FILIAL = %xFilial:SX5% AND SX52.X5_TABELA = 'L2'           AND SX52.X5_CHAVE = D12.D12_TAREFA AND SX52.%NotDel%
	  LEFT JOIN %table:SX5% SX53 ON SX53.X5_FILIAL = %xFilial:SX5% AND SX53.X5_TABELA = 'L3'           AND SX53.X5_CHAVE = D12.D12_ATIVID AND SX53.%NotDel%
	  LEFT JOIN %table:DCD% DCD  ON DCD.DCD_FILIAL = %xFilial:DCD% AND DCD.DCD_CODFUN = D12.D12_RECHUM AND DCD.%NotDel%
	 WHERE D12_FILIAL = %xFilial:D12%
	   AND D12_LOCORI  BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
	   AND (D12_ENDORI BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
 	    OR  D12_ENDDES BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%)
	   AND D12_DOC     BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	   AND D12_CARGA   BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
	   AND D12_PRODUT  BETWEEN %Exp:mv_par09% AND %Exp:mv_par10%
	   AND D12_DTGERA  BETWEEN %Exp:DtoS(mv_par11)% AND %Exp:DtoS(mv_par12)%
	   AND D12_SERVIC  BETWEEN %Exp:mv_par13% AND %Exp:mv_par14%
	   AND D12_TAREFA  BETWEEN %Exp:mv_par15% AND %Exp:mv_par16%
	   AND D12_LOTECT  BETWEEN %Exp:mv_par17% AND %Exp:mv_par18%
	   AND D12_NUMLOT  BETWEEN %Exp:mv_par19% AND %Exp:mv_par20%
	   AND D12.%NotDel%
	 ORDER BY D12_DOC,D12_CARGA,D12_ENDORI,D12_ENDDES,D12_PRODUT
	EndSql
	// Metodo EndQuery ( Classe TRSection )
	// Prepara o relatório para executar o Embedded SQL.
	// ExpA1 : Array com os parametros do tipo Range
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
	oSection1:Print()
Return NIL
//----------------------------------------------------------
// AjustaSX1
//----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg      := 'WMR360'
Local nTamDoc    := TamSx3("D12_DOC")[1]
Local nTamCod    := TamSx3("B1_COD")[1]
Local nTamSX1    := Len(SX1->X1_GRUPO)

Local aHelpPor01 := {'Armazem inicial.'}
Local aHelpEsp01 := {'Almacén inicial.'}
Local aHelpEng01 := {'Initial warehouse.'}

Local aHelpPor02 := {'Armazem final.'}
Local aHelpEsp02 := {'Almacén final.'}
Local aHelpEng02 := {'Final warehouse.'}

Local aHelpPor03 := {'Endereco inicial.'}
Local aHelpEsp03 := {'Dirección inicial.'}
Local aHelpEng03 := {'Initial address.'}

Local aHelpPor04 := {'Endereco final.'}
Local aHelpEsp04 := {'Dirección final.'}
Local aHelpEng04 := {'Final address.'}

Local aHelpPor05 := {'Documento inicial.'}
Local aHelpEsp05 := {'Documento inicial.'}
Local aHelpEng05 := {'Initial document.'}

Local aHelpPor06 := {'Documento final.'}
Local aHelpEsp06 := {'Documento final.'}
Local aHelpEng06 := {'Final document.'}

Local aHelpPor07 := {'Carga inicial.'}
Local aHelpEsp07 := {'Carga inicial.'}
Local aHelpEng07 := {'Initial cargo.'}

Local aHelpPor08 := {'Carga final.'}
Local aHelpEsp08 := {'Carga final.'}
Local aHelpEng08 := {'Final cargo.'}

Local aHelpPor09 := {'Produto inicial.'}
Local aHelpEsp09 := {'Producto inicial.'}
Local aHelpEng09 := {'Initial product.'}

Local aHelpPor10 := {'Produto final.'}
Local aHelpEsp10 := {'Producto final.'}
Local aHelpEng10 := {'Final product.'}

Local aHelpPor11 := {'Data inicial.'}
Local aHelpEsp11 := {'Fecha inicial.'}
Local aHelpEng11 := {'Initial date.'}

Local aHelpPor12 := {'Data final.'}
Local aHelpEsp12 := {'Fecha final.'}
Local aHelpEng12 := {'Final date.'}

Local aHelpPor13 := {'Servico inicial.'}
Local aHelpEsp13 := {'Servicio initial.'}
Local aHelpEng13 := {'Initial service.'}

Local aHelpPor14 := {'Servico final.'}
Local aHelpEsp14 := {'Servicio final.'}
Local aHelpEng14 := {'Final service.'}

Local aHelpPor15 := {'Tarefa inicial.'}
Local aHelpEsp15 := {'Tarea inicial.'}
Local aHelpEng15 := {'Initial task.'}

Local aHelpPor16 := {'Tarefa final.'}
Local aHelpEsp16 := {'Tarea final.'}
Local aHelpEng16 := {'Final task.'}

Local aHelpPor17 := {'Lote inicial.'}
Local aHelpEsp17 := {'Lote inicial.'}
Local aHelpEng17 := {'Initial lot.'}

Local aHelpPor18 := {'Lote final.'}
Local aHelpEsp18 := {'Lote final.'}
Local aHelpEng18 := {'Final lot.'}

Local aHelpPor19 := {'SubLote inicial.'}
Local aHelpEsp19 := {'SubLote inicial.'}
Local aHelpEng19 := {'Initial sublot.'}

Local aHelpPor20 := {'SubLote final.'}
Local aHelpEsp20 := {'SubLote final.'}
Local aHelpEng20 := {'Final sublot.'}
	// Verifica se a pergunta 01 esta atualizada - Se nao estiver, apaga todas as perguntas...
	If SX1->(MsSeek(PADR(cPerg,nTamSX1)+'01', .F.) .And. ("ARMAZEM" $ Upper(X1_PERSPA)))
		Do While !SX1->(Eof()) .And. PADR(cPerg,nTamSX1) == SX1->X1_GRUPO
			Reclock('SX1', .F.)
			dbDelete()
			MsUnlock()
			SX1->(dbSkip())
		EndDo
	EndIf
	PutSx1(cPerg,'01','Armazem        De  ?','¿De Almacén ?       ','From Warehouse ?     ','mv_ch1','C',      2, 0, 0,'G','',''   ,'','','mv_par01','','','','','','','','','','','','','','','','',aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSx1(cPerg,'02','Armazem        Ate ?','¿A  Almacén ?       ','To   Warehouse ?     ','mv_ch2','C',      2, 0, 0,'G','',''   ,'','','mv_par02','','','','','','','','','','','','','','','','',aHelpPor02,aHelpEng02,aHelpEsp02)
	PutSx1(cPerg,'03','Endereco       De  ?','¿De Direccion ?     ','From Address ?       ','mv_ch3','C',     15, 0, 0,'G','','D14','','','mv_par03','','','','','','','','','','','','','','','','',aHelpPor03,aHelpEng03,aHelpEsp03)
	PutSx1(cPerg,'04','Endereco       Ate ?','¿A  Direccion ?     ','To   Address ?       ','mv_ch4','C',     15, 0, 0,'G','','D14','','','mv_par04','','','','','','','','','','','','','','','','',aHelpPor04,aHelpEng04,aHelpEsp04)
	PutSx1(cPerg,'05','Documento      De  ?','¿De Documento ?     ','From Document ?      ','mv_ch5','C',nTamDoc, 0, 0,'G','',''   ,'','','mv_par05','','','','','','','','','','','','','','','','',aHelpPor05,aHelpEng05,aHelpEsp05)
	PutSx1(cPerg,'06','Documento      Ate ?','¿A  Documento ?     ','To   Document ?      ','mv_ch6','C',nTamDoc, 0, 0,'G','',''   ,'','','mv_par06','','','','','','','','','','','','','','','','',aHelpPor06,aHelpEng06,aHelpEsp06)
	PutSx1(cPerg,'07','Carga          De  ?','¿De Carga ?         ','From Load ?          ','mv_ch7','C',      6, 0, 0,'G','',''   ,'','','mv_par07','','','','','','','','','','','','','','','','',aHelpPor07,aHelpEng07,aHelpEsp07)
	PutSx1(cPerg,'08','Carga          Ate ?','¿A  Carga ?         ','To   Load ?          ','mv_ch8','C',      6, 0, 0,'G','',''   ,'','','mv_par08','','','','','','','','','','','','','','','','',aHelpPor08,aHelpEng08,aHelpEsp08)
	PutSx1(cPerg,'09','Produto        De  ?','¿De Producto ?      ','From Produto ?       ','mv_ch9','C',nTamCod, 0, 0,'G','','SB1','','','mv_par09','','','','','','','','','','','','','','','','',aHelpPor09,aHelpEsp09,aHelpEng09)
	PutSx1(cPerg,'10','Produto        Ate ?','¿A  Producto ?      ','To   Produto ?       ','mv_cha','C',nTamCod, 0, 0,'G','','SB1','','','mv_par10','','','','','','','','','','','','','','','','',aHelpPor10,aHelpEng10,aHelpEsp10)
	PutSx1(cPerg,'11','Data Movimento De  ?','¿De Fecha ?         ','From Date ?          ','mv_chb','D',      8, 0, 0,'G','',''   ,'','','mv_par11','','','','','','','','','','','','','','','','',aHelpPor11,aHelpEng11,aHelpEsp11)
	PutSx1(cPerg,'12','Data Movimento Ate ?','¿A  Fecha ?         ','To   Date ?          ','mv_chc','D',      8, 0, 0,'G','',''   ,'','','mv_par12','','','','','','','','','','','','','','','','',aHelpPor12,aHelpEng12,aHelpEsp12)
	PutSx1(cPerg,'13','Servico        De  ?','¿De Servicio?       ','From Service ?       ','mv_chd','C',      3, 0, 0,'G','',''   ,'','','mv_par13','','','','','','','','','','','','','','','','',aHelpPor13,aHelpEng13,aHelpEsp13)
	PutSx1(cPerg,'14','Servico        Ate ?','¿A  Servicio ?      ','To   Service ?       ','mv_che','C',      3, 0, 0,'G','',''   ,'','','mv_par14','','','','','','','','','','','','','','','','',aHelpPor14,aHelpEng14,aHelpEsp14)
	PutSx1(cPerg,'15','Tarefa         De  ?','¿De Tarea ?         ','From Task ?          ','mv_chf','C',      3, 0, 0,'G','',''   ,'','','mv_par15','','','','','','','','','','','','','','','','',aHelpPor15,aHelpEng15,aHelpEsp15)
	PutSx1(cPerg,'16','Tarefa         Ate ?','¿A Tarea ?          ','To Task ?            ','mv_chg','C',      3, 0, 0,'G','',''   ,'','','mv_par16','','','','','','','','','','','','','','','','',aHelpPor16,aHelpEsp16,aHelpEng16)
	PutSx1(cPerg,'17','Lote           De  ?','¿De Lote ?          ','From Lot ?           ','mv_chh','C',     10, 0, 0,'G','',''   ,'','','mv_par17','','','','','','','','','','','','','','','','',aHelpPor17,aHelpEng17,aHelpEsp17)
	PutSx1(cPerg,'18','Lote           Ate ?','¿A  Lote ?          ','To   Lot ?           ','mv_chi','C',     10, 0, 0,'G','',''   ,'','','mv_par18','','','','','','','','','','','','','','','','',aHelpPor18,aHelpEng18,aHelpEsp18)
	PutSx1(cPerg,'19','SubLote        De  ?','¿De SubLote ?       ','From SubLot ?        ','mv_chj','C',      6, 0, 0,'G','',''   ,'','','mv_par19','','','','','','','','','','','','','','','','',aHelpPor19,aHelpEng19,aHelpEsp19)
	PutSx1(cPerg,'20','SubLote        Ate ?','¿A  SubLote ?       ','To   SubLot ?        ','mv_chk','C',      6, 0, 0,'G','',''   ,'','','mv_par20','','','','','','','','','','','','','','','','',aHelpPor20,aHelpEng20,aHelpEsp20)
	// Verifica se a pergunta 05 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'05', .F.) .And. X1_TAMANHO <> nTamDoc)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamDoc
		MsUnlock()
	EndIf
	// Verifica se a pergunta 06 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'06', .F.) .And. X1_TAMANHO <> nTamDoc)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamDoc
		MsUnlock()
	EndIf
	// Verifica se a pergunta 09 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'09', .F.) .And. X1_TAMANHO <> nTamCod)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamCod
		MsUnlock()
	EndIf
	// Verifica se a pergunta 10 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'10', .F.) .And. X1_TAMANHO <> nTamCod)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamCod
		MsUnlock()
	EndIf
Return NIL