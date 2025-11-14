#INCLUDE "TMSR490.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR490  ³ Autor ³ Eduardo de Souza      ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Documentos Embarcados                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR490()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR490R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR490                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= TReport():New("TMSR490",STR0009,"TMR490", {|oReport| ReportPrint(oReport,cAliasQry)},STR0010) // "Documentos Embarcados" ### "Emite Relacao de Documentos Embarcados, conforme parametros informados"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape(.T.)

AjustaSX1(oReport:uParam)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Origem De	                             ³
//³ mv_par02	 // Filial Origem Ate                             ³
//³ mv_par03	 // Data Saida De                                 ³
//³ mv_par04	 // Data Saida Ate                                ³
//³ mv_par05	 // Tipo Transporte De                            ³
//³ mv_par06	 // Tipo Transporte Ate                           ³
//³ mv_par07	 // Data Embarque De                              ³
//³ mv_par08	 // Data Embarque Ate                             ³
//³ mv_par09	 // Cod. Remetente De                             ³
//³ mv_par10	 // Loja Remetente De                             ³
//³ mv_par11	 // Cod. Remetente Ate                            ³
//³ mv_par12	 // Loja Remetente Ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aOrdem, STR0011 ) // "Emissão + Fil.Docto + Documento + Serie"

oDocumento:= TRSection():New(oReport,STR0012,{"DT6","SA1","DUY","DTW","DTR"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDocumento:SetTotalInLine(.F.)
oDocumento:SetTotalText(STR0013) //-- "Total Documento"
TRCell():New(oDocumento,"DT6_FILDOC","DT6",STR0018   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DT6_DOC"   ,"DT6",STR0019   ,/*Picture*/,TamSx3("DT6_DOC")[1]+2,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DT6_SERIE" ,"DT6",STR0020   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DT6_DATEMI","DT6",STR0021   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"A1_NREDUZ" ,"SA1",STR0014   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DUY_DESCRI","DUY",STR0015   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DUY_EST"   ,"DUY",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DTW_DATREA","DTW",STR0022   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DT6_ULTEMB","DT6",STR0023   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DT6_VALMER","DT6",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"PLACAVEI"  ,""   ,STR0016   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DTR_CODVEI","DTR",STR0024   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DESVEI"    ,""   ,STR0017   ,/*Picture*/,TamSx3("DA3_DESC")[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"PLACARB1"  ,""   ,STR0016   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DTR_CODRB1","DTR",STR0025   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DESRB1"    ,""   ,STR0017   ,/*Picture*/,TamSx3("DA3_DESC")[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"PLACARB2"  ,""   ,STR0016   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DTR_CODRB2","DTR",STR0026   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocumento,"DESRB2"    ,""   ,STR0017   ,/*Picture*/,TamSx3("DA3_DESC")[1] ,/*lPixel*/,/*{|| code-block de impressao }*/)

oTotaliz:=TRFunction():New(oDocumento:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
oTotaliz:SetCondition({ || TMR490Doc((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE) })

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR490                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cAtivSAI  := GetMV('MV_ATIVSAI',,'')

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT MAX(DTW_FILORI) DTW_FILORI, MAX(DTW_VIAGEM) DTW_VIAGEM, MAX(DTW_DATREA) DTW_DATREA, 
			 DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_DATEMI, MAX(DT6_ULTEMB) DT6_ULTEMB, MAX(DT6_VALMER) DT6_VALMER, 
			 MAX(DUY_DESCRI) DUY_DESCRI, MAX(DUY_EST) DUY_EST, DTR_CODVEI, MAX(DA3A.DA3_PLACA) PLACAVEI, 
			 MAX(DA3A.DA3_DESC) DESVEI , MAX(DTR_CODRB1) DTR_CODRB1, MAX(DA3B.DA3_PLACA) PLACARB1, 
			 MAX(DA3B.DA3_DESC) DESRB1 , MAX(DTR_CODRB2) DTR_CODRB2, MAX(DA3C.DA3_PLACA) PLACARB2, 
			 MAX(DA3C.DA3_DESC) DESRB2 , MAX(A1_NREDUZ) A1_NREDUZ  , DT6_FILIAL
	   FROM %table:DTW% DTW   
	   LEFT JOIN %table:DTR% DTR
	     ON DTR_FILIAL = %xFilial:DTR%
	     AND DTR_FILORI = DTW_FILORI
	     AND DTR_VIAGEM = DTW_VIAGEM
	     AND DTR.%NotDel%
	   LEFT JOIN %table:DA3% DA3A
	     ON DA3A.DA3_FILIAL = %xFilial:DA3%
	     AND DA3A.DA3_COD = DTR_CODVEI
	     AND DA3A.%NotDel%
	   LEFT JOIN %table:DA3% DA3B
	     ON DA3B.DA3_FILIAL = %xFilial:DA3%
	     AND DA3B.DA3_COD = DTR_CODRB1
	     AND DA3B.%NotDel%
	   LEFT JOIN %table:DA3% DA3C
	     ON DA3C.DA3_FILIAL = %xFilial:DA3%
	     AND DA3C.DA3_COD = DTR_CODRB2
	     AND DA3C.%NotDel%
	   JOIN %table:DUD% DUD
	     ON DUD_FILIAL = %xFilial:DUD%
	     AND DUD_FILORI = DTW_FILORI
	     AND DUD_VIAGEM = DTW_VIAGEM
	     AND DUD_STATUS <> '9'
	     AND DUD.%NotDel%
	   JOIN %table:DT6% DT6
	     ON DT6_FILIAL = %xFilial:DT6%
	     AND DT6_FILDOC = DUD_FILDOC
	     AND DT6_DOC    = DUD_DOC
	     AND DT6_SERIE  = DUD_SERIE
	     AND DT6_ULTEMB BETWEEN %Exp:Dtos(mv_par07)% AND %Exp:Dtos(mv_par08)%
		  AND DT6_CLIREM BETWEEN %Exp:mv_par09% AND %Exp:mv_par11%
		  AND DT6_LOJREM BETWEEN %Exp:mv_par10% AND %Exp:mv_par12%
	     AND DT6.%NotDel%
	   JOIN %table:DUY% DUY
	     ON DUY_FILIAL = %xFilial:DUY%
	     AND DUY_GRPVEN = DT6_CDRDES
	     AND DUY.%NotDel%
	   JOIN %table:SA1% SA1
	     ON A1_FILIAL = %xFilial:SA1%
	     AND A1_COD = DT6_CLIREM
	     AND A1_LOJA = DT6_LOJREM
	     AND SA1.%NotDel%
	   WHERE DTW_FILIAL = %xFilial:DTW%
		  AND DTW_FILATI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
		  AND DTW_TIPTRA BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
		  AND DTW_DATREA BETWEEN %Exp:Dtos(mv_par03)% AND %Exp:Dtos(mv_par04)%
		  AND DTW_SERTMS IN ('3', '2')
		  AND DTW_ATIVID = %Exp:cATIVSAI%
	     AND DTW.%NotDel%
	GROUP BY DT6_FILIAL, DT6_DATEMI, DT6_FILDOC, DT6_DOC, DT6_SERIE, DTR_CODVEI
	ORDER BY DT6_FILIAL, DT6_DATEMI, DT6_FILDOC, DT6_DOC, DT6_SERIE, DTR_CODVEI
EndSql 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	oReport:Section(1):Init()
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilDoc := (cAliasQry)->DT6_FILDOC
		cDocto  := (cAliasQry)->DT6_DOC
		cSerie  := (cAliasQry)->DT6_SERIE	
		oReport:Section(1):PrintLine()
		(cAliasQry)->(DbSkip())
		While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DT6_FILDOC == cFilDoc .And. ;
														(cAliasQry)->DT6_DOC    == cDocto  .And. ;
														(cAliasQry)->DT6_SERIE  == cSerie
			oReport:Section(1):Cell("DT6_FILDOC"):Hide()
			oReport:Section(1):Cell("DT6_DOC"   ):Hide()
			oReport:Section(1):Cell("DT6_SERIE" ):Hide()
			oReport:Section(1):Cell("DT6_DATEMI"):Hide()
			oReport:Section(1):Cell("A1_NREDUZ" ):Hide()
			oReport:Section(1):Cell("DUY_DESCRI"):Hide()
			oReport:Section(1):Cell("DUY_EST"   ):Hide()
			oReport:Section(1):Cell("DTW_DATREA"):Hide()
			oReport:Section(1):Cell("DT6_ULTEMB"):Hide()
			oReport:Section(1):Cell("DT6_VALMER"):Hide()
			oReport:Section(1):PrintLine()
			(cAliasQry)->(DbSkip())
		EndDo
		oReport:Section(1):Cell("DT6_FILDOC"):Show()
		oReport:Section(1):Cell("DT6_DOC"   ):Show()
		oReport:Section(1):Cell("DT6_SERIE" ):Show()
		oReport:Section(1):Cell("DT6_DATEMI"):Show()
		oReport:Section(1):Cell("A1_NREDUZ" ):Show()
		oReport:Section(1):Cell("DUY_DESCRI"):Show()
		oReport:Section(1):Cell("DUY_EST"   ):Show()
		oReport:Section(1):Cell("DTW_DATREA"):Show()
		oReport:Section(1):Cell("DT6_ULTEMB"):Show()
		oReport:Section(1):Cell("DT6_VALMER"):Show()
	EndDo
	oReport:Section(1):Finish()
EndIf

TMR490Doc(,,,.T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR490Doc ³ Autor ³Eduardo de Souza       ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controla o totalizador do relatorio                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Documento                                     ³±±
±±³          ³ExpC2: Documento                                            ³±±
±±³          ³ExpC3: Serie                                                ³±±
±±³          ³ExpL1: Zera variavel                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR490                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR490Doc(cFilDoc,cDocto,cSerie,lZera)

Static cDoc := ''
Local lRet  := .T.
Default lZera := .F.

If lZera
	cDoc := ''
Else
	If cDoc == cFilDoc+cDocto+cSerie
		lRet := .F.
	EndIf
	cDoc := cFilDoc+cDocto+cSerie
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR490R3³ Autor ³ Richard Anderson      ³ Data ³16.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Documentos Embarcados                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR490()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR490R3()

Local wnrel   := "TMSR490"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001			//"Relacao de Documentos Embarcados"
Local cDesc2  := STR0002			//"Emite Relacao de Documentos Embarcados,"
Local cDesc3  := STR0003			//'conforme os parametros informados'
Local Tamanho := "G" 				// P/M/G
Local cPerg   := "TMR490"

Private cString := "DTW" 			//'Alias utilizado na Filtragem'
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //'Zebrado'###'Administracao'
//[1] Reservado para Formulario
//[2] Reservado para N§ de Vias
//[3] Destinatario
//[4] Formato => 1-Comprimido 2-Normal
//[5] Midia   => 1-Disco 2-Impressora
//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
//[7] Expressao do Filtro
//[8] Ordem a ser selecionada
//[9]..[10]..[n] Campos a Processar (se houver)

Private nLastKey := 0				//-- "Controla o cancelamento da SetPrint e SetDefault"
Private Titulo   := STR0001 	  	//-- "Relacao de Documentos Embarcados"
Private lEnd     := .F.				//-- "Controle de cancelamento do relatorio"
Private nomeprog := "TMSR490"
Private cArqTmp  := ""
Private cArqTmp1 := ""

AjustaSX1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Origem De	                             ³
//³ mv_par02	 // Filial Origem Ate                             ³
//³ mv_par03	 // Data Saida De                                 ³
//³ mv_par04	 // Data Saida Ate                                ³
//³ mv_par05	 // Tipo Transporte De                            ³
//³ mv_par06	 // Tipo Transporte Ate                           ³
//³ mv_par07	 // Data Embarque De                              ³
//³ mv_par08	 // Data Embarque Ate                             ³
//³ mv_par09	 // Cod. Remetente De                             ³
//³ mv_par10	 // Loja Remetente De                             ³
//³ mv_par11	 // Cod. Remetente Ate                            ³
//³ mv_par12	 // Loja Remetente Ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMR490Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR310Imp³ Autor ³Regiane Rocha Barreira ³ Data ³19.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relacao de veiculos a receber por filial.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR490Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local aArea     := GetArea()
Local aCodVei   := {}
Local nI        := 0
Local cAliasQry := GetNextAlias()

Local cQuery    := ""
Local cAtivSAI  := GetMV('MV_ATIVSAI',,'')
Local cSeekDTR  := ""
Local nElem     := 0

//-- Layout de Imprressao
/*                                                                                                  1         1         1         1         1         1         1         1         1         1         2         2          
          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678   
                                                                                                          ----------------[ VEICULO ]---------- -----------[ 1o. REBOQUE ]----------- ------------[ 2o. REBOQUE ]----------
DOCUMENTO    EMISSAO    REMETENTE          DESTINO                UF DT SAIDA   EMBARQUE   VLR.MERCADORIA PLACA     CODIGO   MODELO               PLACA     CODIGO   MODELO               PLACA     CODIGO   MODELO              
99 999999999 99/99/9999 X-------18-------X X-----------25-------X XX 99/99/9999 99/99/9999 999,999,999.99 XXX 99999 XXXXXXXX X--------18------X XXX 99999 XXXXXXXX X-------18-------X XXX 99999 XXXXXXXX X-------18-------X
*/

Local Cabec1	 := STR0007 //"                                                                                                          ----------------[ VEICULO ]---------- -----------[ 1o. REBOQUE ]----------- ------------[ 2o. REBOQUE ]----------"
Local Cabec2	 := STR0008 //"DOCUMENTO    EMISSAO    REMETENTE          DESTINO                UF DT SAIDA   EMBARQUE   VLR.MERCADORIA PLACA     CODIGO   MODELO               PLACA     CODIGO   MODELO               PLACA     CODIGO   MODELO        "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo	 := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li		 := 80
Private m_pag	 := 01
Private nOrdem	 := aReturn[8]
Private cbCont	 := 00
Private Cbtxt	 := Space( 10 )

cQuery  := "SELECT DTW_FILORI, DTW_VIAGEM, DTW_FILATI, DTW_DATREA, DTW_HORREA, DT6_FILDOC, DT6_DOC   , "
cQuery  += "       DT6_DATEMI, DT6_ULTEMB, DT6_CLIREM, DT6_LOJREM, DT6_CLIDES, DT6_LOJDES, DT6_CDRDES, "
cQuery  += "       DT6_VALMER, DUY_DESCRI, DUY_EST   "
cQuery  += "  FROM "+RetSQLName("DTW")+" DTW "
cQuery  += "  LEFT JOIN " + RetSQLName("DUD")+ " DUD "
cQuery  += "	 ON DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery  += "	AND DUD.DUD_FILORI = DTW.DTW_FILORI "
cQuery  += "	AND DUD.DUD_VIAGEM = DTW.DTW_VIAGEM "
cQuery  += "	AND DUD.DUD_STATUS <> '9'"
cQuery  += " 	AND DUD.D_E_L_E_T_ = ' ' "
cQuery  += "  LEFT JOIN " + RetSQLName("DT6")+ " DT6 "
cQuery  += "	 ON DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery  += "	AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
cQuery  += "	AND DT6.DT6_DOC    = DUD.DUD_DOC "
cQuery  += "	AND DT6.DT6_SERIE  = DUD.DUD_SERIE "
cQuery  += "	AND DT6.D_E_L_E_T_ = ' '"
cQuery  += "  LEFT JOIN " + RetSQLName("DUY")+ " DUY "
cQuery  += "	 ON DUY.DUY_FILIAL = '" + xFilial("DUY") + "' "
cQuery  += "	AND DUY.DUY_GRPVEN = DT6.DT6_CDRDES "
cQuery  += "	AND DUY.D_E_L_E_T_ = ' '"
cQuery  += " WHERE DTW.DTW_FILIAL = '" + xFilial("DTW") + "' "
cQuery  += " 	AND DTW.DTW_FILATI BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery  += " 	AND DTW.DTW_TIPTRA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery  += " 	AND DTW.DTW_DATREA BETWEEN '" + Dtos(mv_par03) + "' AND '" + Dtos(mv_par04) + "'"
cQuery  += " 	AND DTW.DTW_SERTMS IN ('3', '2') "
cQuery  += " 	AND DTW.DTW_ATIVID = '"+cATIVSAI+"' "
cQuery  += "	AND DTW.D_E_L_E_T_ = ' '  "
cQuery  += "	AND DT6.DT6_ULTEMB BETWEEN '" + Dtos(mv_par07) + "' AND '" + Dtos(mv_par08) + "'"
cQuery  += "	AND DT6.DT6_CLIREM BETWEEN '" + mv_par09 + "' AND '" + mv_par11 + "'"
cQuery  += "	AND DT6.DT6_LOJREM BETWEEN '" + mv_par10 + "' AND '" + mv_par12 + "'"
cQuery  += " ORDER BY DT6_DATEMI, DT6_FILDOC, DT6_DOC, DT6_SERIE"
cQuery  := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)	

TCSetField(cAliasQry,"DTW_DATREA","D",8,0)
TCSetField(cAliasQry,"DT6_DATEMI","D",8,0)
TCSetField(cAliasQry,"DT6_ULTEMB","D",8,0)
TCSetField(cAliasQry,"DT6_VALMER","N",TamSX3("DT6_VALMER")[1],TamSX3("DT6_VALMER")[2])

If (cAliasQry)->(Eof())
	(cAliasQry)->(dbCloseArea())
	RestArea(aArea)
	Help("",1,"REGNOIS") //Nao existe registro relacionado a este codigo.
	Return NIL
EndIf	

dbSelectArea("DT6")
SetRegua(RecCount())

While (cAliasQRY)->(!Eof())
		
	IncRegua()
			
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
			
	If li > 55
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
	Endif
	
	aCodVei := {}
		
	DTR->(dbSetOrder(1))
	DTR->(MsSeek(cSeekDTR := xFilial("DTR")+(cAliasQRY)->(DTW_FILORI+DTW_VIAGEM)))
	While DTR->(!Eof()) .And. DTR->(DTR_FILIAL+DTR_FILORI+DTR_VIAGEM) == cSeekDTR
		Aadd(aCodVei,Array(10))
		nElem := Len(aCodVei)
		Afill(aCodVei[nElem],'')
		aCodVei[nElem,01] := DTR->DTR_ITEM
		aCodVei[nElem,02] := Posicione("DA3",1,xFilial("DA3")+DTR->DTR_CODVEI,"DA3_PLACA")
		aCodVei[nElem,03] := DTR->DTR_CODVEI
		aCodVei[nElem,04] := Padr(DA3->DA3_DESC,20)
		If !Empty(DTR->DTR_CODRB1)
			aCodVei[nElem,05] := Posicione("DA3",1,xFilial("DA3")+DTR->DTR_CODRB1,"DA3_PLACA")
			aCodVei[nElem,06] := DTR->DTR_CODRB1
			aCodVei[nElem,07] := Padr(DA3->DA3_DESC,20)
			If !Empty(DTR->DTR_CODRB2)
				aCodVei[nElem,08] := Posicione("DA3",1,xFilial("DA3")+DTR->DTR_CODRB2,"DA3_PLACA")
				aCodVei[nElem,09] := DTR->DTR_CODRB2
				aCodVei[nElem,10] := Padr(DA3->DA3_DESC,20)
			EndIf
		EndIf
		DTR->(DbSkip())
	EndDo				

	@ li,000 PSay (cAliasQry)->DT6_FILDOC+" "+(cAliasQry)->DT6_DOC
	@ li,013 PSay (cAliasQry)->DT6_DATEMI
	@ li,024 PSay Padr(Posicione("SA1",1,xFilial("SA1")+(cAliasQry)->(DT6_CLIREM+DT6_LOJREM),"A1_NREDUZ"),18)
	@ li,043 PSay Padr((cAliasQry)->DUY_DESCRI,22)
	@ li,066 PSay (cAliasQry)->DUY_EST
	@ li,069 PSay (cAliasQry)->DTW_DATREA
	@ li,080 PSay (cAliasQry)->DT6_ULTEMB
	@ li,091 PSay Transform((cAliasQry)->DT6_VALMER,"@E 999,999,999.99")
	
	DUP->(dbSetOrder(1))
	If Len(aCodVei) > 0
		For nI := 1 To Len(aCodVei)
			@ li,106 PSay aCodVei[nI,02]
			@ li,116 PSay aCodVei[nI,03]
			@ li,125 PSay Padr(aCodVei[nI,04],18)
			If !Empty(aCodVei[nI,05])
				@ li,144 PSay aCodVei[nI,05]
				@ li,154 PSay aCodVei[nI,06]
				@ li,163 PSay Padr(aCodVei[nI,07],18)
				If !Empty(aCodVei[nI,08])
					@ li,182 PSay aCodVei[nI,08]
					@ li,192 PSay aCodVei[nI,09]
					@ li,201 PSay Padr(aCodVei[nI,10],18)
				EndIf
			EndIf
			li += 1
		Next nI									
	Else
		li += 1
	EndIf						
	(cAliasQRY)->(dbSkip())
Enddo

If li != 80
	roda(CbCont,cbtxt,Tamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

(cAliasQRY)->(dbCloseArea())
RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjustaSX1³ Autor ³Richard Anderson       ³ Data ³12.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui novas perguntas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

PutSx1( cPerg,"01","Filial Origem De ?"		,"¿De Sucursal Origem ?"	,"From orig.brnch ?"		,"mv_ch1","C" , 2,0,0,"G","","DLB","","","mv_par01")
PutSx1( cPerg,"02","Filial Origem Até ?"		,"¿A Sucursal Origem ?"		,"To origin. branch ?"	,"mv_ch2","C" , 2,0,0,"G","","DLB","","","mv_par02")
PutSx1( cPerg,"03","Data Saída De ?"			,"¿De Fecha Salida ?"		,"From outflow dt ?"		,"mv_ch3","D" , 8,0,0,"G","",""   ,"","","mv_par03")
PutSx1( cPerg,"04","Data Saída Até ?"			,"¿A Fecha Salida ?"			,"To outflow date ?"		,"mv_ch4","D" , 8,0,0,"G","",""   ,"","","mv_par04")
PutSx1( cPerg,"05","Tipo de Transporte De ?"	,"De Tipo de Transporte ?"	,"From transp. type ?"	,"mv_ch5","C" , 1,0,0,"G","","DLG","","","mv_par05")
PutSx1( cPerg,"06","Tipo de Transporte Até ?","¿A Tipo de Transporte ?"	,"To transp. type ?"		,"mv_ch6","C" , 1,0,0,"G","","DLG","","","mv_par06")
PutSx1( cPerg,"07","Data Embarque De ?"		,"¿De Fecha Embarque ?"		,"From shipping date? "	,"mv_ch7","D" , 8,0,0,"G","",""   ,"","","mv_par07")
PutSx1( cPerg,"08","Data Embarque Até ?"		,"¿A Fecha Embarque ?"		,"To shipping date ?"	,"mv_ch8","D" , 8,0,0,"G","",""   ,"","","mv_par08")
PutSx1( cPerg,"09","Cod. Remetente De ?"		,"¿De Cod. Remitente ?"		,"From sender code ?"	,"mv_ch9","C" , 8,0,0,"G","","SA1","","","mv_par09")
PutSx1( cPerg,"10","Loja Remetente De ?"		,"¿De Tienda Remetente ?"	,"From sender unit ?"	,"mv_cha","C" , 4,0,0,"G","",""   ,"","","mv_par10")
PutSx1( cPerg,"11","Cod. Remetente Até ?"		,"¿A Cod. Remitente ?"		,"To sender code ?"		,"mv_chb","C" , 8,0,0,"G","","SA1","","","mv_par11")
PutSx1( cPerg,"12","Loja Remetente Até ?"		,"¿A Tienda Remitente ?"	,"To sender unit ?"		,"mv_chc","C" , 4,0,0,"G","",""   ,"","","mv_par12")

Return NIL
