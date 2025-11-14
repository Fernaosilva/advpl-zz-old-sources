#INCLUDE "TMSR410.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR410  ³ Autor ³ Eduardo de Souza      ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Programacao Diaria                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR410()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR410R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oServ
Local oViagem
Local oProd
Local oTotaliz
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()
Local cAliasQry2  := GetNextAlias()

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
oReport:= TReport():New("TMSR410",STR0012,"TMR410", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},STR0013) // "Programacao Diaria" ### "Emite a relacao das viagens programadas conforme os parametros informados"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

//-- Atualiza as perguntas de impressao.
TMSR410SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Data De                                      ³
//³ mv_par02	 // Data Ate                                     ³
//³ mv_par03	 // Cliente De                                   ³
//³ mv_par04	 // Loja De                                      ³
//³ mv_par05	 // Cliente Ate                                  ³
//³ mv_par06     // Loja Ate                                     ³
//³ mv_par07	 // Veiculo De                                   ³
//³ mv_par08	 // Veiculo Ate                                  ³
//³ mv_par09	 // Servico de Transporte De                     ³
//³ mv_par10	 // Servico de Transporte Ate                    ³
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
Aadd( aOrdem, STR0014 ) // "Serv.Transp. + Fil.Origem + Viagem"

oServ:= TRSection():New(oReport,STR0015,{"DTQ"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Serv.Transp."
oServ:SetTotalInLine(.T.)
oServ:SetTotalText(STR0038) // "Total de Viagens"
oServ:SetPageBreak(.T.)
TRCell():New(oServ,"DTQ_SERTMS","DTQ",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oServ,"DTQ_DESSVT","DTQ",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| TMSValField(cAliasQry+'->DTQ_SERTMS',.F.) } )

oViagem:= TRSection():New(oServ,STR0017,{"DTQ","DUD","SA1","DTR","DA4"},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Viagem"
oViagem:SetTotalInLine(.F.)
TRCell():New(oViagem,"DTQ_FILORI","DTQ",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_VIAGEM","DTQ",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_DATINI","DTQ",STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_DATFIM","DTQ",STR0020,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTR_CODVEI","DTR",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTR_CODRB1","DTR",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTR_CODRB2","DTR",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DA4_NREDUZ","DA4",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oProd:= TRSection():New(oViagem,STR0032,{"SB1"},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Produto"
oProd:SetTotalInLine(.F.)
oProd:SetTotalText(STR0039) // "Total de Documentos"
TRCell():New(oProd,"DUD_FILDOC","DUD",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"DUD_DOC"   ,"DUD",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"DUD_SERIE" ,"DUD",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"A1_NREDUZ" ,"SA1",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"DESTIN"    ,"  " ,STR0025,/*Picture*/,TamSx3("A1_NREDUZ")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"A1_MUN"    ,"SA1",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"MUNDES"    ,"  " ,STR0027,/*Picture*/,TamSx3("A1_NREDUZ")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"B1_DESC"   ,"SB1",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"LEFT",,"LEFT")
TRCell():New(oProd,"DTC_DESEMB","DTC",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| Tabela("MG",(cAliasQry2)->DTC_CODEMB,.F.) },"LEFT",,"LEFT")
TRCell():New(oProd,"DTC_QTDVOL","DTC",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oProd,"DTC_QTDUNI","DTC",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oProd,"DTC_PESO"  ,"DTC",STR0036,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oProd,"DTC_PESOM3","DTC",STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")

oTotaliz := TRFunction():New(oProd:Cell("DUD_DOC"),/*cId*/,"COUNT",/*oBreak*/,STR0040/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
oTotaliz:SetCondition( { || TMR410Doc((cAliasQry2)->DUD_FILDOC,(cAliasQry2)->DUD_DOC,(cAliasQry2)->DUD_SERIE+"1") } )

oTotaliz := TRFunction():New(oProd:Cell("DUD_DOC"),/*cId*/,"COUNT",/*oBreak*/,STR0040/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oServ)
oTotaliz:SetCondition( { || TMR410Doc((cAliasQry2)->DUD_FILDOC,(cAliasQry2)->DUD_DOC,(cAliasQry2)->DUD_SERIE+"2") } )

oTotaliz := TRFunction():New(oViagem:Cell("DTQ_VIAGEM"),/*cId*/,"COUNT",/*oBreak*/,STR0041/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oServ)
oTotaliz:SetCondition( { || TMR410Vge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM) } )

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local cFilDoc := ''
Local cDocto  := ''
Local cSerie  := ''
Local cCodVei := ''
Local cSerTms := ''
Private cFilOri := ''
Private cViagem := ''

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DTQ_FILIAL, DTQ_SERTMS, DTQ_FILORI, DTQ_VIAGEM,  DTQ_DATINI, 
			 DTQ_DATFIM, DTR_CODVEI, DTR_CODRB1, DTR_CODRB2, DA4_NREDUZ
		FROM %table:DTQ% DTQ    
		JOIN %table:DTR% DTR      
			ON  DTR_FILIAL = %xFilial:DTR%
			AND DTR_FILORI = DTQ_FILORI      
			AND DTR_VIAGEM = DTQ_VIAGEM      
			AND DTR_CODVEI BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
			AND DTR.%NotDel%
		JOIN %table:DUP% DUP      
			ON  DUP_FILIAL = %xFilial:DUP%
			AND DUP_FILORI = DTQ_FILORI      
			AND DUP_VIAGEM = DTQ_VIAGEM      
			AND DUP_CODVEI = DTR_CODVEI      
			AND DUP.%NotDel%
		JOIN %table:DA4% DA4      
			ON  DA4_FILIAL = %xFilial:DA4%
			AND DA4_COD    = DUP_CODMOT      
			AND DA4.%NotDel%
		WHERE DTQ_FILIAL = %xFilial:DTQ%
			AND DTQ_SERTMS BETWEEN %Exp:mv_par09% AND %Exp:mv_par10%
			AND DTQ_SERTMS = %Exp:StrZero(1,Len(DTQ->DTQ_SERTMS))%
			AND DTQ_STATUS BETWEEN %Exp:StrZero(1,Len(DTQ->DTQ_STATUS))% AND %Exp:StrZero(5,Len(DTQ->DTQ_STATUS))%
			AND DTQ_DATINI BETWEEN %Exp:DTOS(mv_par01)% AND %Exp:DTOS(mv_par02)%
			AND DTQ.%NotDel%
	UNION ALL
	SELECT DTQ_FILIAL, DTQ_SERTMS, DTQ_FILORI, DTQ_VIAGEM,  DTQ_DATINI, 
	       DTQ_DATFIM, DTR_CODVEI, DTR_CODRB1, DTR_CODRB2, DA4_NREDUZ
		FROM %table:DTQ% DTQ    
		JOIN %table:DTR% DTR      
			ON  DTR_FILIAL = %xFilial:DTR%
			AND DTR_FILORI = DTQ_FILORI      
			AND DTR_VIAGEM = DTQ_VIAGEM      
			AND DTR_CODVEI BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
			AND DTR.%NotDel%
		JOIN %table:DUP% DUP      
			ON  DUP_FILIAL = %xFilial:DUP%
			AND DUP_FILORI = DTQ_FILORI      
			AND DUP_VIAGEM = DTQ_VIAGEM      
			AND DUP_CODVEI = DTR_CODVEI      
			AND DUP.%NotDel%
		JOIN %table:DA4% DA4      
			ON  DA4_FILIAL = %xFilial:DA4%
			AND DA4_COD    = DUP_CODMOT      
			AND DA4.%NotDel%
		WHERE DTQ_FILIAL = %xFilial:DTQ%
			AND DTQ_SERTMS BETWEEN %Exp:mv_par09% AND %Exp:mv_par10%
			AND DTQ_SERTMS <> %Exp:StrZero(1,Len(DTQ->DTQ_SERTMS))%
			AND DTQ_STATUS BETWEEN %Exp:StrZero(1,Len(DTQ->DTQ_STATUS))% AND %Exp:StrZero(5,Len(DTQ->DTQ_STATUS))%
			AND DTQ_DATINI BETWEEN %Exp:DTOS(mv_par01)% AND %Exp:DTOS(mv_par02)%
			AND DTQ.%NotDel%
	ORDER BY DTQ_FILIAL, DTQ_SERTMS, DTQ_FILORI, DTQ_VIAGEM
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


Begin REPORT QUERY oReport:Section(1):Section(1):Section(1)
BeginSql Alias cAliasQry2
	SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, MAX(SA1A.A1_NREDUZ) A1_NREDUZ, 
			 MAX(SA1A.A1_MUN) A1_MUN, MAX(SA1B.A1_NREDUZ) DESTIN, MAX(SA1B.A1_MUN) MUNDES,
			 MAX(B1_DESC) B1_DESC, MAX(DUM_QTDVOL) DTC_QTDVOL, MAX(0) DTC_QTDUNI, MAX(DUM_PESO) DTC_PESO, 
	       MAX(DUM_PESOM3) DTC_PESOM3, B1_COD, MAX(DUM_CODEMB) DTC_CODEMB
		FROM %table:DUD% DUD      
		JOIN %table:DT5% DT5      
			ON  DT5_FILIAL = %xFilial:DT5%
			AND DT5_FILDOC = DUD_FILDOC      
			AND DT5_DOC    = DUD_DOC      
			AND DT5_SERIE  = DUD_SERIE      
			AND DT5.%NotDel%
		JOIN %table:DUE% DUE      
			ON  DUE_FILIAL = %xFilial:DUE%
			AND DUE_DDD    = DT5_DDD      
			AND DUE_TEL    = DT5_TEL      
			AND DUE.%NotDel%
		JOIN %table:SA1% SA1A
			ON  SA1A.A1_FILIAL = %xFilial:SA1%
			AND SA1A.A1_COD     = DUE_CODCLI      
			AND SA1A.A1_LOJA    = DUE_LOJCLI      
			AND SA1A.A1_COD  BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%
			AND SA1A.A1_LOJA BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
			AND SA1A.%NotDel%
		LEFT JOIN %table:SA1% SA1B
			ON  SA1B.A1_FILIAL = %xFilial:SA1%
			AND SA1B.A1_COD     = DT5_CLIDES      
			AND SA1B.A1_LOJA    = DT5_LOJDES
			AND SA1B.%NotDel%
		LEFT JOIN %table:DUM% DUM      
			ON  DUM_FILIAL = %xFilial:DUM%
			AND DUM_FILORI = DT5_FILORI      
			AND DUM_NUMSOL = DT5_NUMSOL      
			AND DUM.%NotDel%
		LEFT JOIN %table:SB1% SB1      
			ON  B1_FILIAL = %xFilial:SB1%
			AND B1_COD     = DUM_CODPRO      
			AND SB1.%NotDel%
		WHERE DUD_FILIAL = %xFilial:DUD%
			AND DUD_FILORI = %report_param:cFilOri%
			AND DUD_VIAGEM = %report_param:cViagem%
			AND DUD.%NotDel%
	GROUP BY DUD_FILDOC, DUD_DOC, DUD_SERIE, B1_COD
	UNION ALL
	SELECT DUD_FILDOC, DUD_DOC,  DUD_SERIE, MAX(SA1A.A1_NREDUZ) A1_NREDUZ, 
			 MAX(SA1A.A1_MUN) A1_MUN, MAX(SA1B.A1_NREDUZ) DESTIN, MAX(SA1B.A1_MUN) MUNDES,
			 MAX(B1_DESC) B1_DESC, MAX(DTC_QTDVOL) DTC_QTDVOL, MAX(DTC_QTDUNI) DTC_QTDUNI, MAX(DTC_PESO)   DTC_PESO,
	       MAX(DTC_PESOM3) DTC_PESOM3, B1_COD, MAX(DTC_CODEMB) DTC_CODEMB
		FROM %table:DUD% DUD      
		JOIN %table:DT6% DT6 
			ON DT6_FILIAL = %xFilial:DT6%
			AND DT6_FILDOC = DUD_FILDOC 
			AND DT6_DOC    = DUD_DOC 
			AND DT6_SERIE  = DUD_SERIE 
			AND DT6_CLIREM BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%
			AND DT6_LOJREM BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
			AND DT6.%NotDel%
		LEFT JOIN %table:SA1% SA1A
			ON  SA1A.A1_FILIAL = %xFilial:SA1%
			AND SA1A.A1_COD     = DT6_CLIREM
			AND SA1A.A1_LOJA    = DT6_LOJREM
			AND SA1A.%NotDel%
		LEFT JOIN %table:SA1% SA1B
			ON  SA1B.A1_FILIAL = %xFilial:SA1%
			AND SA1B.A1_COD     = DT6_CLIDES
			AND SA1B.A1_LOJA    = DT6_LOJDES
			AND SA1B.%NotDel%
		JOIN %table:DTC% DTC 
		  ON DTC_FILIAL = %xFilial:DTC%
			AND DTC_FILDOC = DUD_FILDOC
			AND DTC_DOC    = DUD_DOC
			AND DTC_SERIE  = DUD_SERIE
			AND DTC.%NotDel%
		JOIN %table:SB1% SB1 
			ON B1_FILIAL = %xFilial:SB1%
			AND B1_COD = DTC.DTC_CODPRO 
			AND SB1.%NotDel%
		WHERE DUD_FILIAL = %xFilial:DUD%
			AND DUD_FILORI = %report_param:cFilOri%
			AND DUD_VIAGEM = %report_param:cViagem%
			AND DUD.%NotDel%
	GROUP BY DUD_FILDOC, DUD_DOC, DUD_SERIE, B1_COD
	UNION
	SELECT DUD_FILDOC, DUD_DOC,  DUD_SERIE, MAX(SA1A.A1_NREDUZ) A1_NREDUZ, 
			 MAX(SA1A.A1_MUN) A1_MUN, MAX(SA1B.A1_NREDUZ) DESTIN, MAX(SA1B.A1_MUN) MUNDES,
			 MAX(B1_DESC) B1_DESC, MAX(DTC_QTDVOL) DTC_QTDVOL, MAX(DTC_QTDUNI) DTC_QTDUNI, MAX(DTC_PESO)   DTC_PESO,
	       MAX(DTC_PESOM3) DTC_PESOM3, B1_COD, MAX(DTC_CODEMB) DTC_CODEMB
		FROM %table:DUD% DUD      
		JOIN %table:DT6% DT6 
			ON DT6_FILIAL = %xFilial:DT6%
			AND DT6_FILDOC = DUD_FILDOC 
			AND DT6_DOC    = DUD_DOC 
			AND DT6_SERIE  = DUD_SERIE 
			AND DT6_CLIREM BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%
			AND DT6_LOJREM BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
			AND DT6.%NotDel%
		LEFT JOIN %table:SA1% SA1A
			ON  SA1A.A1_FILIAL = %xFilial:SA1%
			AND SA1A.A1_COD     = DT6_CLIREM
			AND SA1A.A1_LOJA    = DT6_LOJREM
			AND SA1A.%NotDel%
		LEFT JOIN %table:SA1% SA1B
			ON  SA1B.A1_FILIAL = %xFilial:SA1%
			AND SA1B.A1_COD     = DT6_CLIDES
			AND SA1B.A1_LOJA    = DT6_LOJDES
			AND SA1B.%NotDel%
		JOIN %table:DY4% DY4 
		  ON DY4_FILIAL = %xFilial:DY4%
			AND DY4_FILDOC = DUD_FILDOC
			AND DY4_DOC    = DUD_DOC
			AND DY4_SERIE  = DUD_SERIE
			AND DY4.%NotDel%
		JOIN %table:DTC% DTC
		  ON DTC_FILIAL = %xFilial:DTC%
			AND DTC_NUMNFC = DY4_NUMNFC
			AND DTC_SERNFC = DY4_SERNFC
			AND DTC_LOTNFC = DY4_LOTNFC
			AND DTC_CLIREM = DY4_CLIREM
			AND DTC_LOJREM = DY4_LOJREM
			AND DTC.%NotDel% 	
		JOIN %table:SB1% SB1 
			ON B1_FILIAL = %xFilial:SB1%
			AND B1_COD = DY4.DY4_CODPRO 
			AND SB1.%NotDel%
		WHERE DUD_FILIAL = %xFilial:DUD%
			AND DUD_FILORI = %report_param:cFilOri%
			AND DUD_VIAGEM = %report_param:cViagem%
			AND DUD.%NotDel%
	GROUP BY DUD_FILDOC, DUD_DOC, DUD_SERIE, B1_COD
EndSql 
End REPORT QUERY oReport:Section(1):Section(1):Section(1)

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTQ_SERTMS == cParam }, { || (cAliasQry)->DTQ_SERTMS } )
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTQ_FILORI + (cAliasQry)->DTQ_VIAGEM == cParam }, { || (cAliasQry)->DTQ_FILORI + (cAliasQry)->DTQ_VIAGEM } )

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DTQ->(LastRec()))

DbSelectArea(cAliasQry)
While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
	//-- Impressao da secao Servico
	cSerTms := (cAliasQry)->DTQ_SERTMS

	//-- Valida filtro de clientes
	If !TMR410Cli((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,(cAliasQry)->DTQ_SERTMS)
		(cAliasQry)->(DbSkip())
		Loop	
	EndIf

	oReport:Section(1):Init()
	oReport:Section(1):PrintLine()
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTQ_SERTMS == cSerTms
		cFilOri := (cAliasQry)->DTQ_FILORI
		cViagem := (cAliasQry)->DTQ_VIAGEM
		oReport:Section(1):Section(1):Init()
		While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTQ_SERTMS == cSerTms .And. ;
																						(cAliasQry)->DTQ_FILORI == cFilOri .And. ;
																						(cAliasQry)->DTQ_VIAGEM == cViagem
			//-- Valida filtro de clientes
			If !TMR410Cli((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,(cAliasQry)->DTQ_SERTMS)
				(cAliasQry)->(DbSkip())
				Loop	
			EndIf

			cCodVei := (cAliasQry)->DTR_CODVEI
			oReport:Section(1):Section(1):PrintLine()
			(cAliasQry)->(DbSkip())
			While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTQ_SERTMS == cSerTms .And. ;
																							(cAliasQry)->DTQ_FILORI == cFilOri .And. ;
																							(cAliasQry)->DTQ_VIAGEM == cViagem
				oReport:Section(1):Section(1):Cell("DTQ_FILORI"):Hide()
				oReport:Section(1):Section(1):Cell("DTQ_VIAGEM"):Hide()
				oReport:Section(1):Section(1):Cell("DTQ_DATINI"):Hide()
				oReport:Section(1):Section(1):Cell("DTQ_DATFIM"):Hide()
				If cCodVei == (cAliasQry)->DTR_CODVEI
					oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Hide()
					oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Hide()
					oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Hide()
				Else
					oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Show()
					oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Show()
					oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Show()
				EndIf
				cCodVei := (cAliasQry)->DTR_CODVEI
				oReport:Section(1):Section(1):PrintLine()
				(cAliasQry)->(DbSkip())
			EndDo
			oReport:Section(1):Section(1):Cell("DTQ_FILORI"):Show()
			oReport:Section(1):Section(1):Cell("DTQ_VIAGEM"):Show()
			oReport:Section(1):Section(1):Cell("DTQ_DATINI"):Show()
			oReport:Section(1):Section(1):Cell("DTQ_DATFIM"):Show()
			oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Show()
			oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Show()
			oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Show()
		EndDo
		oReport:Section(1):Section(1):Finish()
		
		//-- Impressao dos documentos
		oReport:Section(1):Section(1):Section(1):ExecSql()
		If (cAliasQry2)->(!Eof())
			oReport:Section(1):Section(1):Section(1):Init()
			While (cAliasQry2)->(!Eof())
				cFilDoc := (cAliasQry2)->DUD_FILDOC
				cDocto  := (cAliasQry2)->DUD_DOC
				cSerie  := (cAliasQry2)->DUD_SERIE
				oReport:Section(1):Section(1):Section(1):PrintLine()				
				(cAliasQry2)->(DbSkip())
				While (cAliasQry2)->(!Eof()) .And.	(cAliasQry2)->DUD_FILDOC == cFilDoc .And. ;
																(cAliasQry2)->DUD_DOC    == cDocto .And. ;
																(cAliasQry2)->DUD_SERIE  == cSerie
					oReport:Section(1):Section(1):Section(1):Cell("DUD_FILDOC"):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DUD_DOC"   ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DUD_SERIE" ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("A1_NREDUZ" ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("DESTIN"    ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("A1_MUN"    ):Hide()
					oReport:Section(1):Section(1):Section(1):Cell("MUNDES"    ):Hide()
					oReport:Section(1):Section(1):Section(1):PrintLine()				
					(cAliasQry2)->(DbSkip())
				EndDo
				oReport:Section(1):Section(1):Section(1):Cell("DUD_FILDOC"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DUD_DOC"   ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DUD_SERIE" ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("A1_NREDUZ" ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DESTIN"    ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("A1_MUN"    ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("MUNDES"    ):Show()
			EndDo
			oReport:Section(1):Section(1):Section(1):Finish()
		EndIf
		//- Zera variaveis controladoras do totalizador
		TMR410Doc(,,,.T.)
		TMR410Vge(,,.T.)
	EndDo	
	oReport:Section(1):Finish()
EndDo

//- Zera variaveis controladoras do totalizador
TMR410Doc(,,,.T.)
TMR410Vge(,,.T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR410Cli ³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida clientes                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Origem                                        ³±±
±±³          ³ExpC2: Viagem                                               ³±±
±±³          ³ExpC3: Servico de Transporte                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR410Cli(cFilOri,cViagem,cSerTms)

Local lRet       := .F.
Local cAliasQry3 := GetNextAlias()
Local aArea      := GetArea()

If cSerTms == StrZero(1,Len(DTQ->DTQ_SERTMS)) // Coleta
	BeginSql Alias cAliasQry3
		SELECT COUNT(A1_FILIAL) CNT
			FROM %table:DUD% DUD
			JOIN %table:DT5% DT5
				ON  DT5_FILIAL = %xFilial:DT5%
				AND DT5_FILDOC = DUD_FILDOC      
				AND DT5_DOC    = DUD_DOC      
				AND DT5_SERIE  = DUD_SERIE      
				AND DT5.%NotDel%
			JOIN %table:DUE% DUE
				ON  DUE_FILIAL = %xFilial:DUE%
				AND DUE_DDD    = DT5_DDD
				AND DUE_TEL    = DT5_TEL
				AND DUE.%NotDel%
			JOIN %table:SA1% SA1A
				ON  SA1A.A1_FILIAL = %xFilial:SA1%
				AND SA1A.A1_COD     = DUE_CODCLI
				AND SA1A.A1_LOJA    = DUE_LOJCLI
				AND SA1A.A1_COD  BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%
				AND SA1A.A1_LOJA BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
				AND SA1A.%NotDel%
			WHERE DUD_FILIAL = %xFilial:DUD%
				AND DUD_FILORI = %Exp:cFilOri%
				AND DUD_VIAGEM = %Exp:cViagem%
				AND DUD.%NotDel%
	EndSql 
Else
	BeginSql Alias cAliasQry3
		SELECT COUNT(DT6_FILIAL) CNT
			FROM %table:DUD% DUD
			JOIN %table:DT6% DT6
				ON DT6_FILIAL = %xFilial:DT6%
				AND DT6_FILDOC = DUD_FILDOC
				AND DT6_DOC    = DUD_DOC
				AND DT6_SERIE  = DUD_SERIE
				AND DT6_CLIREM BETWEEN %Exp:mv_par03% AND %Exp:mv_par05%
				AND DT6_LOJREM BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
				AND DT6.%NotDel%
			WHERE DUD_FILIAL = %xFilial:DUD%
				AND DUD_FILORI = %Exp:cFilOri%
				AND DUD_VIAGEM = %Exp:cViagem%
				AND DUD.%NotDel%
	EndSql
EndIf

If (cAliasQry3)->CNT > 0
	lRet := .T.
EndIf
(cAliasQry3)->(DbCloseArea())

RestArea( aArea )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR410Doc ³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controla totalizador                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Documento                                     ³±±
±±³          ³ExpC2: Documento                                            ³±±
±±³          ³ExpC3: Serie                                                ³±±
±±³          ³ExpL1: Zera                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR410Doc(cFilDoc,cDocto,cSerie,lZera)

Static aDocto := {}
Local lRet    := .F.
Default lZera := .F.

If lZera
	aDocto := {}
Else
	If Ascan( aDocto, { |x| x[1]+x[2]+x[3] == cFilDoc + cDocto + cSerie } ) == 0
		Aadd( aDocto, { cFilDoc, cDocto, cSerie } )
		lRet := .T.
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR410Vge ³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controla totalizador                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Viagem                                        ³±±
±±³          ³ExpC2: Viagem                                               ³±±
±±³          ³ExpL1: Zera                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR410Vge(cFilOri,cViagem,lZera)
                                                                   
Static cVge := ''
Local lRet  := .T.
Default lZera := .F.

If lZera
	cVge := ''
Else
	If cVge == cFilOri + cViagem
		lRet := .F.
	EndIf
	cVge := cFilOri + cViagem
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR410R3³ Autor ³ Eduardo de Souza      ³ Data ³ 02/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio Programacao Diaria                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR410R3()	     			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR410R3()

Local wnrel      := "TMSR410"
Local Titulo     := STR0001 // "Programacao Diaria"
Local cDesc1     := STR0002 // "Emite a relacao das viagens programadas conforme os parametros informados"
Local cDesc2     := ""
Local cDesc3     := ""
Local cString    := "DTQ"
Local cPerg      := "TMR410"
Local Tamanho    := "G"
Local lEnd       := .F.
Local cNomeProg  := "TMSR410"
Local aAliasTRB  := {}

Private nLastKey := 0
Private aReturn  := {STR0003, 1,STR0004, 1, 2, 1, '', 1 } //'Zebrado'###'Administracao'
Private cArqTmp  := ""

//-- Atualiza as perguntas de impressao.
TMSR410SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Data De                                      ³
//³ mv_par02	 // Data Ate                                     ³
//³ mv_par03	 // Cliente De                                   ³
//³ mv_par04	 // Loja De                                      ³
//³ mv_par05	 // Cliente Ate                                  ³
//³ mv_par06     // Loja Ate                                     ³
//³ mv_par07	 // Veiculo De                                   ³
//³ mv_par08	 // Veiculo Ate                                  ³
//³ mv_par09	 // Servico de Transporte De                     ³
//³ mv_par10	 // Servico de Transporte Ate                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho)

If nLastKey == 27
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

// Chamada da rotina de armazenamento de dados...
Processa({||TmsR410Trb(@aAliasTRB) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TmsR410Imp(@lEnd,wnRel,cString,cNomeProg,Titulo,Tamanho,aAliasTRB)},Titulo)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR410TRB³ Autor ³Eduardo de Souza       ³ Data ³ 02/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR410TRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR410TRB(aAliasTRB)

Local cQuery      := ""
Local cAliasTRB   := ""

//-- Coleta
cAliasTRB := GetNextAlias()
Aadd( aAliasTRB, cAliasTRB )
cQuery := " SELECT "
cQuery += " MAX(DTQ.DTQ_SERTMS) SERTMS , DTQ.DTQ_FILORI FILORI      , DTQ.DTQ_VIAGEM VIAGEM      , "
cQuery += " MAX(DTQ.DTQ_DATINI) DATINI , MAX(DTQ.DTQ_DATFIM) DATFIM , DUD.DUD_FILDOC FILDOC      , "
cQuery += " DUD.DUD_DOC DOC            , DUD.DUD_SERIE SERIE        , MAX(SA1.A1_COD) CLIENTE    , "
cQuery += " MAX(SA1.A1_LOJA) LOJA      , MAX(DT5.DT5_CLIDES) CLIDES , MAX(DT5.DT5_LOJDES) LOJDES , "
cQuery += " DTR.DTR_CODVEI CODVEI      , DTR.DTR_CODRB1 CODRB1      , DTR.DTR_CODRB2 CODRB2      , "
cQuery += " DA4.DA4_NREDUZ MOTORISTA   , SB1.B1_DESC PRODUTO        , SX5.X5_DESCRI EMBALAGEM    , "
cQuery += " MAX(DUM.DUM_QTDVOL) QTDVOL, MAX(0) QTDUNI               , MAX(DUM.DUM_PESO) PESO     , "
cQuery += " MAX(DUM.DUM_PESOM3) PESOM3 "
cQuery += "   FROM " + RetSqlName("DTQ") + " DTQ "
cQuery += "   JOIN " + RetSqlName("DUD") + " DUD "
cQuery += "     ON  DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "     AND DTQ.DTQ_SERTMS BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"
cQuery += "     AND DTQ.DTQ_STATUS BETWEEN '" + StrZero(1,Len(DTQ->DTQ_STATUS)) + "' AND '" + StrZero(5,Len(DTQ->DTQ_STATUS)) + "'"
cQuery += "     AND DTQ.DTQ_DATINI BETWEEN '" + DTOS(mv_par01)+ "' AND '" + DTOS(mv_par02) + "'"
cQuery += "     AND DTQ.D_E_L_E_T_ = ' ' "
cQuery += "     AND DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery += "     AND DUD.DUD_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DUD.DUD_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DT5") + " DT5 "
cQuery += "     ON  DT5.DT5_FILIAL = '" + xFilial("DT5") + "' "
cQuery += "     AND DT5.DT5_FILDOC = DUD.DUD_FILDOC "
cQuery += "     AND DT5.DT5_DOC    = DUD.DUD_DOC "
cQuery += "     AND DT5.DT5_SERIE  = DUD.DUD_SERIE "
cQuery += "     AND DT5.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DUE") + " DUE "
cQuery += "     ON  DUE.DUE_FILIAL = ' ' "
cQuery += "     AND DUE.DUE_DDD    = DT5.DT5_DDD "
cQuery += "     AND DUE.DUE_TEL    = DT5.DT5_TEL "
cQuery += "     AND DUE.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("SA1") + " SA1 "
cQuery += "     ON  SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "     AND SA1.A1_COD     = DUE.DUE_CODCLI "
cQuery += "     AND SA1.A1_LOJA    = DUE.DUE_LOJCLI "
cQuery += "     AND SA1.A1_COD  BETWEEN '" + mv_par03+ "' AND '" + mv_par05 + "' "
cQuery += "     AND SA1.A1_LOJA BETWEEN '" + mv_par04+ "' AND '" + mv_par06 + "' "
cQuery += "     AND SA1.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("DUM") + " DUM "
cQuery += "     ON  DUM.DUM_FILIAL = '" + xFilial("DUM") + "' "
cQuery += "     AND DUM.DUM_FILORI = DT5.DT5_FILORI "
cQuery += "     AND DUM.DUM_NUMSOL = DT5.DT5_NUMSOL "
cQuery += "     AND DUM.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("SB1") + " SB1 "
cQuery += "     ON  SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += "     AND SB1.B1_COD     = DUM.DUM_CODPRO "
cQuery += "     AND SB1.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("SX5") + " SX5 "
cQuery += "     ON  SX5.X5_FILIAL = '" + xFilial("SX5") + "' "
cQuery += "     AND SX5.X5_TABELA  = 'MG' "
cQuery += "     AND SX5.X5_CHAVE   = DUM.DUM_CODEMB "
cQuery += "     AND SX5.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DTR") + " DTR "
cQuery += "     ON  DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "     AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DTR.DTR_CODVEI BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "'"
cQuery += "     AND DTR.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DUP") + " DUP "
cQuery += "     ON  DUP.DUP_FILIAL = '" + xFilial("DUP") + "' "
cQuery += "     AND DUP.DUP_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DUP.DUP_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DUP.DUP_CODVEI = DTR.DTR_CODVEI "
cQuery += "     AND DUP.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DA4") + " DA4 "
cQuery += "     ON  DA4.DA4_FILIAL = '" + xFilial("DA4") + "' "
cQuery += "     AND DA4.DA4_COD    = DUP.DUP_CODMOT "
cQuery += "     AND DA4.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY DTQ.DTQ_SERTMS, DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM, DUD.DUD_FILDOC, DUD.DUD_DOC, DUD.DUD_SERIE, DTR.DTR_CODVEI, DTR.DTR_CODRB1, DTR.DTR_CODRB2, DA4.DA4_NREDUZ, SB1.B1_DESC , SX5.X5_DESCRI "
cQuery += " ORDER BY DTQ.DTQ_SERTMS, DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM, DUD.DUD_FILDOC, DUD.DUD_DOC, DUD.DUD_SERIE "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

TcSetField(cAliasTRB,"DATINI","D",8,0)
TcSetField(cAliasTRB,"DATFIM","D",8,0)

//-- Transporte e Entrega
cAliasTRB := GetNextAlias()
Aadd( aAliasTRB, cAliasTRB )
cQuery := " SELECT "
cQuery += " MAX(DTQ.DTQ_SERTMS) SERTMS , DTQ.DTQ_FILORI FILORI      , DTQ.DTQ_VIAGEM VIAGEM       , "
cQuery += " MAX(DTQ.DTQ_DATINI) DATINI , MAX(DTQ.DTQ_DATFIM) DATFIM , DUD.DUD_FILDOC FILDOC       , "
cQuery += " DUD.DUD_DOC DOC            , DUD.DUD_SERIE SERIE        , MAX(DT6.DT6_CLIREM) CLIENTE , " 
cQuery += " MAX(DT6.DT6_LOJREM) LOJA   , MAX(DT6.DT6_CLIDES) CLIDES , MAX(DT6.DT6_LOJDES) LOJDES  , "
cQuery += " DTR.DTR_CODVEI CODVEI      , DTR.DTR_CODRB1 CODRB1      , DTR.DTR_CODRB2 CODRB2       , "
cQuery += " DA4.DA4_NREDUZ MOTORISTA   , SB1.B1_DESC PRODUTO        , SX5.X5_DESCRI EMBALAGEM     , "
cQuery += " MAX(DTC.DTC_QTDVOL) QTDVOL , MAX(DTC.DTC_QTDUNI) QTDUNI , MAX(DTC.DTC_PESO) PESO      , "
cQuery += " MAX(DTC.DTC_PESOM3) PESOM3 "
cQuery += "   FROM " + RetSqlName("DTQ") + " DTQ "
cQuery += "   JOIN " + RetSqlName("DUD") + " DUD "
cQuery += "     ON  DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "     AND DTQ.DTQ_SERTMS BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"
cQuery += "     AND DTQ.DTQ_STATUS BETWEEN '" + StrZero(1,Len(DTQ->DTQ_STATUS)) + "' AND '" + StrZero(5,Len(DTQ->DTQ_STATUS)) + "'"
cQuery += "     AND DTQ.DTQ_DATINI BETWEEN '" + DTOS(mv_par01)+ "' AND '" + DTOS(mv_par02) + "'"
cQuery += "     AND DTQ.D_E_L_E_T_ = ' ' "
cQuery += "     AND DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery += "     AND DUD.DUD_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DUD.DUD_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DT6") + " DT6 "
cQuery += "     ON  DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "     AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
cQuery += "     AND DT6.DT6_DOC    = DUD.DUD_DOC "
cQuery += "     AND DT6.DT6_SERIE  = DUD.DUD_SERIE "
cQuery += "     AND DT6.DT6_CLIREM BETWEEN '" + mv_par03+ "' AND '" + mv_par05 + "'"
cQuery += "     AND DT6.DT6_LOJREM BETWEEN '" + mv_par04+ "' AND '" + mv_par06 + "'"
cQuery += "     AND DT6.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DTC") + " DTC "
cQuery += "     ON  DTC.DTC_FILIAL = '" + xFilial("DTC") + "' "
cQuery += "     AND DTC.DTC_FILDOC = DT6.DT6_FILDOC "
cQuery += "     AND DTC.DTC_DOC    = DT6.DT6_DOC "
cQuery += "     AND DTC.DTC_SERIE  = DT6.DT6_SERIE "
cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("SB1") + " SB1 "
cQuery += "     ON  SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += "     AND SB1.B1_COD     = DTC.DTC_CODPRO "
cQuery += "     AND SB1.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("SX5") + " SX5 "
cQuery += "     ON  SX5.X5_FILIAL = '" + xFilial("SX5") + "' "
cQuery += "     AND SX5.X5_TABELA  = 'MG' "
cQuery += "     AND SX5.X5_CHAVE   = DTC.DTC_CODEMB "
cQuery += "     AND SX5.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DTR") + " DTR "
cQuery += "     ON  DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "     AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DTR.DTR_CODVEI BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "'"
cQuery += "     AND DTR.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DUP") + " DUP "
cQuery += "     ON  DUP.DUP_FILIAL = '" + xFilial("DUP") + "' "
cQuery += "     AND DUP.DUP_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DUP.DUP_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DUP.DUP_CODVEI = DTR.DTR_CODVEI "
cQuery += "     AND DUP.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DA4") + " DA4 "
cQuery += "     ON  DA4.DA4_FILIAL = '" + xFilial("DA4") + "' "
cQuery += "     AND DA4.DA4_COD    = DUP.DUP_CODMOT "
cQuery += "     AND DA4.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY DTQ.DTQ_SERTMS, DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM, DUD.DUD_FILDOC, DUD.DUD_DOC, DUD.DUD_SERIE, DTR.DTR_CODVEI, DTR.DTR_CODRB1, DTR.DTR_CODRB2, DA4.DA4_NREDUZ, SB1.B1_DESC , SX5.X5_DESCRI "
cQuery += " ORDER BY DTQ.DTQ_SERTMS, DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM, DUD.DUD_FILDOC, DUD.DUD_DOC, DUD.DUD_SERIE "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

TcSetField(cAliasTRB,"DATINI","D",8,0)
TcSetField(cAliasTRB,"DATFIM","D",8,0)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR410Imp³ Autor ³Eduardo de Souza       ³ Data ³ 03/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da relacao de ocorrencias  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR410Imp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR410Imp(lEnd,wnrel,cString,cNomeProg,Titulo,Tamanho,aAliasTRB)

Local cbCont	   := 00
Local Cbtxt	      := Space( 10 )
Local Cabec1	   := ""
Local Cabec2	   := ""
Local Cabec3	   := ""
Local cOrigem     := ""
Local cDestino    := ""
Local nTamVol     := TamSx3("DTC_QTDVOL")[1]+1
Local nTamUni     := TamSx3("DTC_QTDUNI")[1]+1
Local nTamPes     := TamSx3("DTC_PESO"  )[1]+TamSx3("DTC_PESO"  )[2]+2
Local nTamPM3     := TamSx3("DTC_PESOM3")[1]+TamSx3("DTC_PESOM3")[2]+2
Local cCodVei     := ""
Local cCodRb1     := ""
Local cCodRb2     := ""
Local cMotorista  := ""
Local nPosAtu     := 0
Local lPrintViag  := .F.
Local cFilOri     := ""
Local cViagem     := ""
Local cFilDoc     := ""
Local cDocto      := ""
Local cSerie      := ""
Local aProduto    := {}
Local nTotDoc     := 0
Local nTotGDoc    := 0
Local nTotViag    := 0
Local lNewLine    := .T.
Local cAliasTRB   := ""
Local nCnt        := 0
Local nCnt1       := 0
Local cNomeVazio  := CriaVar("A1_NREDUZ",.F.)

m_pag := 1
li    := 80

For nCnt := 1 To Len(aAliasTRB)
	cAliasTRB := aAliasTRB[nCnt]
	DbSelectArea(cAliasTRB)
	DbGoTop()
	SetRegua(RecCount())
	If (cAliasTRB)->(!Eof())
		While (cAliasTRB)->(!Eof())	
	
			If lEnd
				li++
				@ PROW()+1,001 PSAY STR0005 // "CANCELADO PELO OPERADOR"
				Exit
			EndIf			
	
			lPrintViag := (cAliasTRB)->FILORI+(cAliasTRB)->VIAGEM <> cFilOri+cViagem
			cFilOri    := (cAliasTRB)->FILORI
			cViagem    := (cAliasTRB)->VIAGEM
			cFilDoc    := (cAliasTRB)->FILDOC
			cDocto     := (cAliasTRB)->DOC
			cSerie     := (cAliasTRB)->SERIE
			cSerTms    := (cAliasTRB)->SERTMS
			cCodVei    := ""
			cCodRb1    := ""
			cCodRb2    := ""
			cMotorista := ""
	
			While (cAliasTRB)->(!Eof()) .And. (cAliasTRB)->SERTMS + (cAliasTRB)->FILORI + (cAliasTRB)->VIAGEM == cSerTms + cFilOri + cViagem .And. ;
				  (cAliasTRB)->FILDOC + (cAliasTRB)->DOC + (cAliasTRB)->SERIE == cFilDoc + cDocto + cSerie
	
				aProduto := {}
				cOrigem  := cNomeVazio
				cDestino := cNomeVazio
				lNewLine := .T.

				IncRegua()
				If lEnd
					li++
					@ PROW()+1,001 PSAY STR0005 // "CANCELADO PELO OPERADOR"
					Exit
				EndIf			
	
				//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
				//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
				//VIAGEM    DT.INICIO  PRZ.ENTREG No.DOCTO  SERIE CLIENTE/SOLICITANTE  DESTINATARIO         ORIGEM                    DESTINO                   VEICULO            1o.REBOQUE         2o.REBOQUE         MOTORISTA
				//                                                                                          PRODUTO                   EMBALAGEM                 VOLUME             UNITIZADORES       PESO               PESO CUBADO
				//XX XXXXXX 99/99/9999 99/99/9999 XX XXXXXX XXX   XXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXX
	
				If li > 55
					cabec1 := STR0006 //"VIAGEM    DT.INICIO  PRZ.ENTREG No.DOCTO  SERIE CLIENTE/SOLICITANTE  DESTINATARIO         ORIGEM                    DESTINO                   VEICULO            1o.REBOQUE          2o.REBOQUE         MOTORISTA"
					cabec2 := STR0007 //"                                                                                          PRODUTO                   EMBALAGEM                 VOLUME             UNITIZADORES        PESO               PESO CUBADO"
					Cabec(titulo,cabec1,cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
					@ li,000 PSAY __PrtCenter(STR0011 + Upper(TMSValField(cAliasTRB+'->SERTMS',.F.))) //"Servico de Transporte : "
					li++
					@ li,000 PSAY __PrtFatLine()
					li++
				EndIf
	
				If lPrintViag
					nTotViag ++
					//-- Imprime a viagem
					@ li,000 PSAY (cAliasTRB)->FILORI + " " + (cAliasTRB)->VIAGEM
					@ li,010 PSAY (cAliasTRB)->DATINI
					@ li,021 PSAY (cAliasTRB)->DATFIM
				EndIf
						
				nTotDoc ++
				nTotGDoc ++
	
				//-- Imprime os documentos
				@ li,032 PSAY (cAliasTRB)->FILDOC + " " + (cAliasTRB)->DOC
				@ li,045 PSAY (cAliasTRB)->SERIE
				@ li,049 PSAY Posicione("SA1",1,xFilial("SA1")+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA,"A1_NREDUZ")
				cOrigem  := AllTrim(SA1->A1_MUN)
				If !Empty((cAliasTRB)->CLIDES)
					@ li,069 PSAY Posicione("SA1",1,xFilial("SA1")+(cAliasTRB)->CLIDES+(cAliasTRB)->LOJDES,"A1_NREDUZ")
					cDestino := AllTrim(SA1->A1_MUN)
				EndIf
				@ li,090 PSAY SubStr(cOrigem,1,25)
				@ li,116 PSAY SubStr(cDestino,1,25)
	            
				//-- Imprime todos veiculos / motoristas da viagem
				While (cAliasTRB)->(!Eof()) .And. (cAliasTRB)->FILORI + (cAliasTRB)->VIAGEM + (cAliasTRB)->FILDOC + (cAliasTRB)->DOC + (cAliasTRB)->SERIE == ;
					cFilOri + cViagem + cFilDoc + cDocto + cSerie
	
					If lPrintViag
						If cCodVei <> (cAliasTRB)->CODVEI
							@ li,142 PSAY SubStr(Posicione("DA3",1,xFilial("DA3")+(cAliasTRB)->CODVEI,"DA3_DESC"),1,18)
						EndIf
						If !Empty((cAliasTRB)->CODRB1) .And. cCodRb1 <> (cAliasTRB)->CODRB1
							@ li,161 PSAY SubStr(Posicione("DA3",1,xFilial("DA3")+(cAliasTRB)->CODRB1,"DA3_DESC"),1,18)
						EndIf
						If !Empty((cAliasTRB)->CODRB2) .And. cCodRb2 <> (cAliasTRB)->CODRB2
							@ li,181 PSAY SubStr(Posicione("DA3",1,xFilial("DA3")+(cAliasTRB)->CODRB2,"DA3_DESC"),1,18)	
						EndIf
						If !Empty((cAliasTRB)->MOTORISTA) .And. cMotorista <> (cAliasTRB)->MOTORISTA
							@ li,200 PSAY (cAliasTRB)->MOTORISTA
						EndIf
						If cCodVei <> (cAliasTRB)->CODVEI .Or. cCodRb1 <> (cAliasTRB)->CODRB1 .Or. ;
						   cCodRb2 <> (cAliasTRB)->CODRB2 .Or. cMotorista <> (cAliasTRB)->MOTORISTA
							li++
							lNewLine   := .F.
							cCodVei    := (cAliasTRB)->CODVEI
							cCodRb1    := (cAliasTRB)->CODRB1
							cCodRb2    := (cAliasTRB)->CODRB2
							cMotorista := (cAliasTRB)->MOTORISTA
						EndIf
					EndIf
					//-- Armazena os documentos da viagem
					If Ascan( aProduto, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == cFilDoc + cDocto + cSerie + (cAliasTRB)->PRODUTO + (cAliasTRB)->EMBALAGEM } ) == 0
						Aadd( aProduto, { cFilDoc, cDocto, cSerie, (cAliasTRB)->PRODUTO, (cAliasTRB)->EMBALAGEM, (cAliasTRB)->QTDVOL, (cAliasTRB)->QTDUNI, (cAliasTRB)->PESO, (cAliasTRB)->PESOM3 } )
					EndIf
					(cAliasTRB)->(DbSkip())
	            EndDo
	             
	            If lNewLine
		            li++
				EndIf
	
	            lPrintViag := .F.
	
				//-- Imprime os produtos
				For nCnt1 := 1 To Len(aProduto)
					@ li,090 PSAY SubStr(aProduto[nCnt1,4],1,25)
					@ li,116 PSAY SubStr(aProduto[nCnt1,5],1,25)
					@ li,142 PSAY Right(Transform(aProduto[nCnt1,6],PesqPictQt("DTC_QTDVOL")),nTamVol )
					@ li,161 PSAY Right(Transform(aProduto[nCnt1,7],PesqPictQt("DTC_QTDUNI")),nTamUni )
					@ li,181 PSAY Right(Transform(aProduto[nCnt1,8],PesqPictQt("DTC_PESO"  )),nTamPes )
					@ li,200 PSAY Right(Transform(aProduto[nCnt1,9],PesqPictQt("DTC_PESOM3")),nTamPM3 )
					li++
				Next nCnt1
	
				If (cAliasTRB)->FILORI + (cAliasTRB)->VIAGEM <> cFilOri + cViagem
					li++
					@ li,000 PSAY __PrtThinLine()
					li++
					@ li,000 PSAY STR0008 // "Total de Documentos......: "
					@ li,026 PSAY nTotDoc Picture "9999"
					li++
					@ li,000 PSAY __PrtThinLine()
					li++
					nTotDoc := 0
				EndIf
				li++
			EndDo
			//-- Posiciona na linha para impressao do cabecario do servico de transporte.
			If cSerTms <> (cAliasTRB)->SERTMS
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0009 // "Total Geral de Documentos: "
				@ li,026 PSAY nTotGDoc Picture "9999"
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0010 // "Total de Viagens.........: "
				@ li,026 PSAY nTotViag Picture "9999"
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				li       := 80
				nTotDoc  := 0
				nTotGDoc := 0
				nTotViag := 0
			EndIf
		EndDo
	EndIf
Next nCnt

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
EndIf

//-- Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

//-- Apaga arquivos tempor rios
For nCnt := 1 To Len(aAliasTRB)
	If Select(aAliasTRB[nCnt]) > 0
		(aAliasTRB[nCnt])->(DbCloseArea())
	EndIf
Next nCnt

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR410SX1³ Autor ³Eduardo de Souza       ³ Data ³ 08/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Perguntas (SX1)                 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR410SX1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR410SX1()

PutSx1( "TMR410", "01","Data De ?"					,"¿De Fecha ?"				,"From date ?"				,"mv_ch1","D" ,8,0,0,"G","","",""   ,"","mv_par01")
PutSx1( "TMR410", "02","Data Até ?"					,"¿A Fecha ?"				,"To date ?"				,"mv_ch2","D" ,8,0,0,"G","","",""   ,"","mv_par02")
PutSx1( "TMR410", "03","Cliente De ?"				,"¿De Cliente ?"			,"From client ?"			,"mv_ch3","C" ,6,0,0,"G","","SA1","001","","mv_par03")
PutSx1( "TMR410", "04","Loja De ?"					,"¿De Tda ?"				,"From unit ?"				,"mv_ch4","C" ,2,0,0,"G","","","002","","mv_par04")
PutSx1( "TMR410", "05","Cliente Até ?"				,"¿A Cliente ?"			,"To client ?"				,"mv_ch5","C" ,6,0,0,"G","","SA1","001","","mv_par05")
PutSx1( "TMR410", "06","Loja Até ?"					,"¿A Tienda ?"				,"To unit ?"				,"mv_ch6","C" ,2,0,0,"G","","","002","","mv_par06")
PutSx1( "TMR410", "07","Veiculo De ?"				,"¿De Vehic. ?"			,"From vehicle ?"			,"mv_ch7","C" ,8,0,0,"G","","DA3","","","mv_par07")
PutSx1( "TMR410", "08","Veículo Até ?"				,"¿A Vehiculo ?"			,"To vehicle ?"			,"mv_ch8","C" ,8,0,0,"G","","DA3","","","mv_par08")
PutSx1( "TMR410", "09","Serv Transporte De ?"	,"¿De Serv de Transp. ?","From transp.service ?","mv_ch9","C" ,1,0,0,"G","","DLH","","","mv_par09")
PutSx1( "TMR410", "10","Serv Transporte Até ?"	,"¿A Serv de Transp. ?"	,"To transp. service ?"	,"mv_chA","C" ,1,0,0,"G","","DLH","","","mv_par10")

Return Nil
