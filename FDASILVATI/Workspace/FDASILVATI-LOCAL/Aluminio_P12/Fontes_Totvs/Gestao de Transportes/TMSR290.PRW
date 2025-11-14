#INCLUDE "TMSR290.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR290  ³ Autor ³ Eduardo de Souza      ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Coletas por Rota   		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR290()

Local oReport
Local aArea := GetArea()

//--Correcao da Pergunta
AjustaSX1()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR290R3()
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
±±³Uso       ³ TMSR290                                                    ³±±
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
oReport:= TReport():New("TMSR290",STR0014,"TMR290", {|oReport| ReportPrint(oReport,cAliasQry)},STR0015) // "Relacao de Coletas por Rota" ### "Emite Relacao de Coletas por Rota conforme os parametros informados"
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Data Solicitacao De      ?								  ³
//³ mv_par02 Data Solicitacao Ate     ?								  ³
//³ mv_par03 Rota De                  ?								  ³
//³ mv_par04 Rota Ate                 ?								  ³
//³ mv_par05 DDD De                   ?								  ³
//³ mv_par06 DDD Ate                  ?								  ³
//³ mv_par07 Telefone De              ?								  ³
//³ mv_par08 Telefone Ate             ?								  ³
//³ mv_par09 Filtra Status (COMBOBOX) 1 - Sim						  ³
//³                                   2 - Nao						  ³
//³ mv_par10 Status (COMBOBOX)        1 - Em Aberto				  ³
//³                                   2 - Em Transito				  ³
//³                                   3 - Encerrada				  ³
//³                                   4 - Chagada parcial		  ³
//³                                   5 - Documento Informado	  ³
//³                                   9 - Cancelada				  ³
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
Aadd( aOrdem, STR0016 ) // "Status + Rota + Solic. Coleta"

oStatus:= TRSection():New(oReport,STR0017,{"DT5"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oStatus:SetTotalInLine(.F.)
oStatus:SetTotalText(STR0018) //-- "Total do Status"
TRCell():New(oStatus,"DT5_STATUS","DT5",/*cTitle*/,/*Picture*/,25/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oRota:= TRSection():New(oStatus,STR0019,{"DA8"},/*Ordem do Relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oRota:SetTotalInLine(.F.)
TRCell():New(oRota,"DA8_COD" ,"DA8",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRota,"DA8_DESC","DA8",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oSolic:= TRSection():New(oRota,STR0020,{"DT5","DUE","DT6"},/*Ordem do Relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oSolic:SetTotalInLine(.F.)
TRCell():New(oSolic,"DT5_FILORI","DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT5_NUMSOL","DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT5_FILDOC","DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT5_DOC"   ,"DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT5_SERIE" ,"DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DUE_NOME"  ,"DUE",STR0021   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT6_QTDVOL","DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT6_PESO"  ,"DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT5_DATSOL","DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSolic,"DT5_HORSOL","DT5",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oSolic:Cell("DT5_NUMSOL"),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oStatus)
TRFunction():New(oSolic:Cell("DT6_QTDVOL"),/*cId*/,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oStatus)
TRFunction():New(oSolic:Cell("DT6_PESO"  ),/*cId*/,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oStatus)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR430                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cWhere := ''

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

// Verifica se filtra ou nao pelo Status
cWhere := "%"
If mv_par09 == 1
	cWhere += " AND DT5_STATUS = '" + mv_par10 + "' "
EndIf
cWhere += "%"

BeginSql Alias cAliasQry
	SELECT DT5_FILIAL, DT5_FILORI, DT5_NUMSOL, DT5_FILDOC, DT5_DOC, DT5_SERIE, MAX(DUE_NOME) DUE_NOME, 
	       MAX(DT5_STATUS) DT5_STATUS, MAX(DT5_DATSOL) DT5_DATSOL, MAX(DT5_HORSOL) DT5_HORSOL,
	       MAX(DA8_COD   ) DA8_COD   , MAX(DA8_DESC  ) DA8_DESC  , MAX(DT6_QTDVOL) DT6_QTDVOL, 
	       MAX(DT6_PESO  ) DT6_PESO
	   FROM %table:DT5% DT5 
	   JOIN %table:DT6% DT6 
	      ON DT6_FILIAL  = %xFilial:DT6%
	      AND DT6_FILDOC = DT5_FILDOC
	      AND DT6_DOC    = DT5_DOC 
	      AND DT6_SERIE  = DT5_SERIE 
	      AND DT6.%NotDel%
	   JOIN %table:DUD% DUD
	      ON DUD_FILIAL = %xFilial:DUD%
	      AND DUD_FILDOC = DT6_FILDOC
	      AND DUD_DOC    = DT6_DOC
	      AND DUD_SERIE  = DT6_SERIE
	      AND DUD_VIAGEM <> ' '
	      AND DUD.%NotDel%
	   JOIN %table:DUE% DUE 
	      ON DUE_FILIAL = %xFilial:DUE%
	      AND DUE_DDD = DT5_DDD 
	      AND DUE_TEL = DT5_TEL 
	      AND DUE.%NotDel%
	   LEFT JOIN %table:DTQ% DTQ 
	      ON DTQ_FILIAL = %xFilial:DTQ%
	      AND DTQ_FILORI = DUD_FILORI
	      AND DTQ_VIAGEM = DUD_VIAGEM
			AND DTQ_ROTA BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	      AND DTQ.%NotDel%
	   LEFT JOIN %table:DA8% DA8
	     ON DA8_FILIAL = %xFilial:DA8%
	     AND ( DA8_COD = DT5_ROTPRE 
	      OR DA8_COD = DTQ_ROTA )
	     AND DA8.%NotDel%
	    WHERE DT5_FILIAL = %xFilial:DT5%
	      AND DT5_FILORI = %Exp:cFilAnt%
	      AND DT5_DATSOL BETWEEN %Exp:Dtos(mv_par01)% AND %Exp:Dtos(mv_par02)%
	      AND DT5_DDD    BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	      AND DT5_TEL    BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
	      AND DT5.%NotDel%
	      %Exp:cWhere%
	   GROUP BY DT5_FILIAL, DT5_FILORI, DT5_NUMSOL, DT5_FILDOC, DT5_DOC, DT5_SERIE
	UNION ALL 
	SELECT DT5_FILIAL, DT5_FILORI, DT5_NUMSOL, DT5_FILDOC, DT5_DOC, DT5_SERIE, DUE_NOME, DT5_STATUS, DT5_DATSOL, DT5_HORSOL, DA8_COD, 
	       DA8_DESC   , DT6_QTDVOL, DT6_PESO
	   FROM %table:DT5% DT5 
	   JOIN %table:DT6% DT6 
	       ON DT6_FILIAL = %xFilial:DT6%
	       AND DT6_FILDOC = DT5_FILDOC
	       AND DT6_DOC    = DT5_DOC 
	       AND DT6_SERIE  = DT5_SERIE 
	       AND DT6_NUMVGA = ' ' 
	       AND DT6.%NotDel%
	   JOIN %table:DUD% DUD
	      ON DUD_FILIAL = %xFilial:DUD%
	      AND DUD_FILDOC = DT6_FILDOC
	      AND DUD_DOC    = DT6_DOC
	      AND DUD_SERIE  = DT6_SERIE
	      AND DUD_VIAGEM = ' '
	      AND DUD.%NotDel%
	   JOIN %table:DUE% DUE 
	       ON DUE_FILIAL = %xFilial:DUE%
	       AND DT5_DDD = DUE_DDD 
	       AND DT5_TEL = DUE_TEL 
	       AND DUE.%NotDel%
	    LEFT JOIN %table:DA8% DA8 
	       ON DA8_FILIAL = %xFilial:DA8%
	       AND DA8_COD   = DT5_ROTPRE
	       AND DA8_COD BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	       AND DA8.%NotDel%
	    WHERE DT5_FILIAL = %xFilial:DT5%
	       AND DT5_FILORI = %Exp:cFilAnt%
	       AND DT5_DATSOL BETWEEN %Exp:Dtos(mv_par01)% AND %Exp:Dtos(mv_par02)%
	       AND DT5_DDD    BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	       AND DT5_TEL    BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
	       AND DT5.%NotDel%
			 %Exp:cWhere%
	ORDER BY DT5_FILIAL, DT5_STATUS, DA8_COD, DT5_FILORI, DT5_NUMSOL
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
oReport:SetMeter(DT5->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DT5_STATUS == cParam  }, {|| (cAliasQry)->DT5_STATUS } )
oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DT5_STATUS + (cAliasQry)->DA8_COD == cParam  }, {|| (cAliasQry)->DT5_STATUS + (cAliasQry)->DA8_COD } )

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR290R3³ Autor ³ Rodrigo Gomes         ³ Data ³18.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de Coletas por Rota   		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR290()	   			                                   ³±±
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
Function TMSR290R3()

Local wnrel   := "TMSR290"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001 //"Relacao de Coletas por Rota"
Local cDesc2  := STR0002 //"Emite Relacao de Coletas por Rota"
Local cDesc3  := STR0003 //"conforme os parametros informados"
Local Tamanho := "M" 				// P/M/G
Local cAlias  := ""
Local lVer811 := DT8->(FieldPos('DT8_CODPRO'))>0

Private cString := "DT5"	//'Alias utilizado na Filtragem'
Private aReturn := {STR0004, 1,STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey:= 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo  := STR0001 //"Relacao de Coletas por Rota"
Private lEnd    := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog:= "TMSR290"
Private cArqTmp := ""
Private cPerg   := "TMR290"
//-- Ajusta grupo de perguntas
If lVer811
	TmsR290SX1()
EndIf
//
//-- Variaveis utilizadas como parametros
//
// mv_par01 Data Solicitacao De      ?
// mv_par02 Data Solicitacao Ate     ?
// mv_par03 Rota De                  ?
// mv_par04 Rota Ate                 ?
// mv_par05 DDD De                   ?
// mv_par06 DDD Ate                  ?
// mv_par07 Telefone De              ?
// mv_par08 Telefone Ate             ?
// mv_par09 Filtra Status (COMBOBOX) 1 - Sim
//                                   2 - Nao
//
//-- Versao EAL
//-- O mv_par10 eh um (COMBOBOX)
//
// mv_par10 Status                   1 - Em Aberto
//                                   2 - Em Transito
//                                   3 - Encerrada
//                                   4 - Chagada parcial
//                                   9 - Cancelada
//
//-- Versao PADRAO
//-- O mv_par10 eh um (GET) com consulta SXB( )
//
// mv_par10 Status (COMBOBOX)        1 - Em Aberto
//                                   2 - Em Transito
//                                   3 - Encerrada
//                                   4 - Chagada parcial
//                                   5 - Documento Informado
//                                   9 - Cancelada
Pergunte(cPerg,.F.)
// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif


// Chamada da rotina de armazenamento de dados...
Processa({||TMSR290TRB(@cAlias) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR290Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,cAlias)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR290TRB³ Autor ³Rodrigo Gomes          ³ Data ³18.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados      				     ³±±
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

Static Function TMSR290TRB(cAlias)

Local cQuery   := ""

cAlias := GetNextAlias()
	
//--Documentos que possuem viagem
cQuery := "SELECT DT5_FILORI TRB_FILORI, DT5_NUMSOL TRB_NUMSOL, "
cQuery += "DT5_FILDOC TRB_FILDOC, DT5_DOC TRB_DOC, DT5_SERIE  TRB_SERIE, DUE_NOME TRB_NOME, "
cQuery += "DT5_STATUS TRB_STATUS, DT5_DATSOL TRB_DATSOL, DT5_HORSOL TRB_HORSOL, DT5_ROTPRE TRB_ROTPRE, "
cQuery += "DT5.R_E_C_N_O_ DT5RECNO, DTQ_ROTA TRB_ROTA, DT6_QTDVOL TRB_QTDVOL, DT6_PESO TRB_PESO "

cQuery += " FROM " + RetSQLName("DT5") + " DT5 "

cQuery += " JOIN " + RetSQLName("DT6") + " DT6 "
cQuery += "   ON DT6_FILIAL 	= '" + xFilial("DT6") + "' "
cQuery += "  AND DT6_FILDOC = DT5_FILDOC "
cQuery += "  AND DT6_DOC    = DT5_DOC "
cQuery += "  AND DT6_SERIE  = DT5_SERIE "
cQuery += "  AND DT6.D_E_L_E_T_ = ' ' "

cQuery += " JOIN " + RetSQLName("DUE") + " DUE "
cQuery += "   ON DUE_FILIAL 	= '" + xFilial("DUE") + "' "
cQuery += "  AND DUE_DDD 	= DT5_DDD "
cQuery += "  AND DUE_TEL    = DT5_TEL "
cQuery += "  AND DUE.D_E_L_E_T_ = ' ' "

cQuery += " JOIN " + RetSQLName("DUD") + " DUD "
cQuery += "   ON DUD_FILIAL 	= '"+xFilial("DUD")+"' "
cQuery += "  AND DUD_FILDOC = DT6_FILDOC "
cQuery += "  AND DUD_DOC    = DT6_DOC "
cQuery += "  AND DUD_SERIE  = DT6_SERIE "
cQuery += "  AND DUD_VIAGEM <> ' ' "
cQuery += "  AND DUD.D_E_L_E_T_ = ' ' "

cQuery += "  JOIN " + RetSQLName("DTQ") + " DTQ "
cQuery += " 	ON DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "   AND DTQ_FILORI = DUD_FILORI "
cQuery += "   AND DTQ_VIAGEM = DUD_VIAGEM "
cQuery += "   AND DTQ_ROTA BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += "   AND DTQ.D_E_L_E_T_ = ' ' "

cQuery += "	WHERE DT5_FILIAL = '" + xFilial("DT5") + "' "
cQuery += "   AND DT5_FILORI = '" + cFilAnt + "' "
cQuery += "   AND DT5_DATSOL BETWEEN '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02) + "' "
cQuery += "   AND DT5_DDD    BETWEEN '" + mv_par05       + "' AND '" + mv_par06       + "' "
cQuery += "   AND DT5_TEL    BETWEEN '" + mv_par07       + "' AND '" + mv_par08       + "' "
cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "

If mv_par09 == 1 //--Filtra Status = 'Sim'
	cQuery += "AND DT5_STATUS = '" + MV_PAR10 + "' "
EndIf
	
//--Traz todos documentos que estao sem viagem pegando a rota pelo campo DT5_ROTPRE
cQuery += "	UNION ALL "
cQuery += "SELECT DT5_FILORI TRB_FILORI, DT5_NUMSOL TRB_NUMSOL, DT5_FILDOC TRB_FILDOC, DT5_DOC TRB_DOC, "
cQuery += "	DT5_SERIE  TRB_SERIE, DUE_NOME TRB_NOME, DT5_STATUS TRB_STATUS, DT5_DATSOL TRB_DATSOL, "
cQuery += " DT5_HORSOL TRB_HORSOL,DT5_ROTPRE TRB_ROTPRE, DT5.R_E_C_N_O_ DT5RECNO, DA8_COD TRB_ROTA, "
cQuery += " DT6_QTDVOL TRB_QTDVOL, DT6_PESO TRB_PESO "

cQuery += "FROM " + RetSQLName("DT5") + " DT5 "

cQuery += " JOIN " + RetSQLName("DT6") + " DT6 "
cQuery += "   ON DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "  AND DT6_FILDOC = DT5_FILDOC "
cQuery += "  AND DT6_DOC    = DT5_DOC "
cQuery += "  AND DT6_SERIE  = DT5_SERIE "
cQuery += "  AND DT6_NUMVGA = '" + Space(Len(DT6->DT6_NUMVGA)) + "' "
cQuery += "  AND DT6.D_E_L_E_T_ =  ' ' "

cQuery += " JOIN " + RetSQLName("DUE") + " DUE "
cQuery += "   ON DUE_FILIAL = '" + xFilial("DUE") + "' "
cQuery += "  AND DUE_DDD    = DT5_DDD "
cQuery += "  AND DUE_TEL    = DT5_TEL "
cQuery += "  AND DUE.D_E_L_E_T_ = ' ' "

cQuery += " JOIN " + RetSQLName("DA8") + " DA8 "
cQuery += "   ON DA8_FILIAL = '" + xFilial("DA8") + "' "
cQuery += "  AND DA8_COD = DT5_ROTPRE "
cQuery += "  AND DA8_COD BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
cQuery += "  AND DA8.D_E_L_E_T_ = ' ' "

cQuery += "	WHERE DT5_FILIAL = '" + xFilial("DT5") + "' "
cQuery += "   AND DT5_FILORI = '" + cFilAnt + "' "
cQuery += "   AND DT5_DATSOL BETWEEN '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02) + "' "
cQuery += "   AND DT5_DDD    BETWEEN '" + mv_par05       + "' AND '" + mv_par06       + "' "
cQuery += "   AND DT5_TEL    BETWEEN '" + mv_par07       + "' AND '" + mv_par08       + "' "
cQuery += "   AND DT5.D_E_L_E_T_ = ' ' "

If mv_par09 == 1 //--Filtra Status = 'Sim'
	cQuery += "AND DT5_STATUS = '" + MV_PAR10 + "' "
EndIf

cQuery += "ORDER BY TRB_STATUS, TRB_ROTA, TRB_ROTPRE, TRB_FILORI, TRB_NUMSOL"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
	
TCSetField(cAlias,"TRB_QTDVOL","N",TamSx3("DT6_QTDVOL")[1],TamSx3("DT6_QTDVOL")[2])
TCSetField(cAlias,"TRB_PESO"  ,"N",TamSx3("DT6_PESO"  )[1],TamSx3("DT6_PESO"  )[2])
TcSetField(cAlias,"TRB_DATSOL","D",8,0)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR290Imp³ Autor ³Rodrigo Gomes          ³ Data ³18.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relacao das coletas nao efetuadas por acorrencia ³±±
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
Static Function TMSR290Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho,cAlias)

Local lPrtLin  := .F.
Local cRota    := ""
Local cChave   := ""
Local bWhile   := ""
Local bCond    := ""
Local cbTxt	   := Space(10)
Local cbCont   := 00
Local cStatus	:= ''
Local nPeso    := 0
Local nQtdVol  := 0
Local nQtdRota := 0 // Quantidade total da Rota
Local nTotVol  := 0 // Total do Volume
Local nTotPeso := 0 // Total do Peso


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li     := 80
//                   1         2         3         4         5         6         7         8         90        100       110
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
Cabec1 := STR0008 //"                                                                                              SOLICITACAO"
Cabec2 := STR0009 //"F. ORIGEM N.SOLICITACAO ORDEM DE COLETA  SOLICITANTE                    VOLUME         PESO DATA      HORA"
//         XX        X--6-X        XXXXXXXXX        X------------30--------------X  99999 999,999.9999 99/99/99 99:99

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Relatorio tanto Top quanto CDX usANDo a³
//³area cAlias estabelecidos no processamento          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
SetRegua(RecCount())
DUE->(dbSetOrder(1))
DTQ->(dbSetOrder(2))
DT6->(dbSetOrder(1))
While !Eof()
	
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	// Status da Viagem que devera ser efetuada a quebra de pagina
	cStatus := (cAlias)->TRB_STATUS
	
	// Enquanto a viagem tiver o mesmo status faz a impressao
	While !Eof() .AND. (cAlias)->TRB_STATUS == cStatus
		If	! Empty(aReturn[7])
			DT5->(MsGoTo((cAlias)->DT5RECNO))
		 	If	DT5->( ! &(aReturn[7]) )
				(cAlias)->(DbSkip())
				Loop
			EndIf
		EndIf

		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		// Pega a descricao da rota
		DA8->(MsSeek(xFilial("DA8") + IIf( Empty( (cAlias)->TRB_ROTA ), (cAlias)->TRB_ROTPRE, (cAlias)->TRB_ROTA )))
		@ li, 000 PSay STR0011 + DA8->DA8_DESC //"Rota: "
		li += 2
			
		// Zera Variaveis para pegar dados da nova rota
		nQtdRota     := 0 // Quantidade total da Rota
		nTotVol      := 0 // Total do Volume
		nTotPeso     := 0 // Total do Peso
		
		// Verifica se a rota foi pego do DT5 ou DTQ caso tenha sido do DT5 a Rota no DTQ sera vazio
		// logo o campo que devera ser pego e o TRB_ROTPRE
		If Empty( (cAlias)->TRB_ROTA )
			cRota := (cAlias)->TRB_ROTPRE
			cChave := cStatus + Space(Len((cAlias)->TRB_ROTA)) + (cAlias)->TRB_ROTPRE
			bWhile := { || !Eof() .AND. (cAlias)->(TRB_STATUS + TRB_ROTA + TRB_ROTPRE) == cChave }
		Else
			cRota := (cAlias)->TRB_ROTA
			cChave := cStatus + (cAlias)->TRB_ROTA
			bWhile := { || !Eof() .AND. (cAlias)->(TRB_STATUS + TRB_ROTA) == cChave }
		End
		
		
		// Enquanto a viagem tiver na mesma rota faz a impressao
		While Eval( bWhile )
			
			If li > 59
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			Endif

			// Faz uma busca no DT6 para pegar informacoes referente ao volume e peso
			DT6->(MsSeek(xFilial("DT6") + (cAlias)->TRB_FILDOC + (cAlias)->TRB_DOC + (cAlias)->TRB_SERIE))
			nQtdVol:= DT6->DT6_QTDVOL
			nPeso  := DT6->DT6_PESO
	
			// Impressao dos campos no relatorio
			@ li, 000 PSay (cAlias)->TRB_FILORI
			@ li, 010 PSay (cAlias)->TRB_NUMSOL
			@ li, 024 PSay (cAlias)->TRB_DOC + ' / ' + (cAlias)->TRB_SERIE
			@ li, 041 PSay Left((cAlias)->TRB_NOME, 30)
			@ li, 073 PSay Transform(nQtdVol, PesqPict("DT6", "DT6_QTDVOL"))
			@ li, 079 PSay Transform(nPeso, PesqPict("DT6", "DT6_PESO"))
			@ li, 092 PSay (cAlias)->TRB_DATSOL
			@ li, 101 PSay Transform((cAlias)->TRB_HORSOL, PesqPict("DT5", "DT5_HORSOL"))
			Li++
			
			// Calcula os totais
			nQtdRota += 1 // Calcula a quantidade de rota
			nTotVol  += nQtdVol // Somaliza a Quantidade de Volumes
			nTotPeso += nPeso // Somaliza Peso
			
			(cAlias)->(DbSkip())
			
		EndDo
		
		// Verifica se a rota mudou ou se e final de arquivo ambos deveram imprimir o total da rota
		If Empty( (cAlias)->TRB_ROTA )
			bCond := { || (cAlias)->TRB_ROTPRE <> cRota .Or. Eof() }
		Else
			bCond := { || (cAlias)->TRB_ROTA   <> cRota .Or. Eof() }
		End
		
		// Verifica se a quabra foi pelo status ou pela rota, caso a quebra foi pela rota somaliza
		If Eval( bCond )
			li ++ // Pula uma linha
			@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			li ++
			
			@ li, 000 PSay STR0012 + Alltrim(Str(nQtdRota)) + STR0013 //"TOTAL DA ROTA ("###" QTDE)"
			@ li, 073 PSay Transform(nTotVol, "99999")
			@ li, 079 PSay Transform(nTotPeso, PesqPict("DT6", "DT6_PESO"))
			li++
			@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			li += 2
		EndIf
	EndDo
	// Quebra de pagina
	li := 99
EndDo

If Li != 80
	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios						             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea( "DT5" )
RetIndex("DT5" )
DbSelectArea( "DT6" )
RetIndex("DT6" )
DbSelectArea( "DA8" )
RetIndex("DA8" )
DbSelectArea( "DA9" )
RetIndex("DA9" )
DbSelectArea( "DUE" )
RetIndex("DUE" )
DbSelectArea( "DTQ" )
RetIndex("DTQ" )

// Fecha area de trabalho
DbSelectArea( cAlias )
DbCloseArea()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsR290SX1³ Autor ³ Alex Egydio           ³ Data ³25.08.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta grupo de perguntas TMR290                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsR290SX1()

Local aAreaSX1 := SX1->(GetArea())

SX1->(DbSetOrder(1))
//-- Se o pergunte mv_par10 for um COMBOBOX substituir para GET
If	SX1->(MsSeek('TMR29010')) .And. SX1->X1_GSC == 'C'
	RecLock('SX1',.F.)
	SX1->X1_TIPO := 'C'
	SX1->X1_TAMANHO := 1
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := 'G'
	SX1->X1_VALID   := 'Pertence("123459 ")'
	SX1->X1_DEF01   := Space(Len(SX1->X1_DEF01))
	SX1->X1_DEF02   := Space(Len(SX1->X1_DEF02))
	SX1->X1_DEF03   := Space(Len(SX1->X1_DEF03))
	SX1->X1_DEF04   := Space(Len(SX1->X1_DEF04))
	SX1->X1_DEF05   := Space(Len(SX1->X1_DEF05))
	SX1->X1_F3      := 'DLY'
	MsUnLock()
EndIf

RestArea(aAreaSX1)

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsR290Sta³ Autor ³ Alex Egydio           ³ Data ³25.08.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apresenta o status da solicitacao de coleta para selecao   ³±±
±±³          ³ via consulta F3( DLY )                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsR290Sta()

Local aStatus := {}
Local aSx3Box := RetSx3Box( Posicione('SX3', 2, 'DT5_STATUS', 'X3CBox()' ),,, 1 )
Local cTitSta := Posicione('SX3',2,'DT5_STATUS','X3Titulo()')
Local nItem   := 0
Local nCntFor

//-- Preenche o vetor astatus com o codigo e descricao do status
For nCntFor := 1 To Len(aSx3Box)
	If	!Empty(aSx3Box[nCntFor,2])
		AAdd(aStatus,{aSx3Box[nCntFor,2],aSx3Box[nCntFor,3]})
	EndIf
Next
//-- VAR_IXB eh utilizada como retorno da consulta F3( DLY )
VAR_IXB := ''
If	!Empty(aStatus)
	nItem   := TmsF3Array( {'',cTitSta}, aStatus, cTitSta )
	If	nItem > 0
		VAR_IXB := aStatus[nItem,1]
	EndIf
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Rodolfo K. Rosseto  ³ Data ³ 18/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Correcao de Perguntas                              		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()

Local aArea    := GetArea()

SX1->(DbSetOrder(1))
If SX1->( MsSeek("TMR29010")) .And. !("6" $ SX1->X1_VALID)
	Reclock("SX1",.F.)
	SX1->X1_VALID := "Pertence('1234569 ')"
	SX1->(MsUnLock())
EndIf

RestArea(aArea)

Return Nil