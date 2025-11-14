#INCLUDE "TMSR340.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR340  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Entregas sem Ocorrencia                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR340()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR340R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local aOrdem    := {}
Local cAliasQry := GetNextAlias()
Local lTercRbq  := DTR->(ColumnPos("DTR_CODRB3")) > 0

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
oReport:= TReport():New("TMSR340",STR0013,"TMR340", {|oReport| ReportPrint(oReport,cAliasQry)},STR0014) // "Relacao de Entregas sem Ocorrência" ### "Emite Relacao de Entregas sem Ocorrência conforme os parametros informados"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Filial Origem De ?      ³
//³ mv_par02  Filial Origem Ate ?     |
//³ mv_par03  Data de Entrada De ?    ³
//³ mv_par04  Data de Entrada Ate ?   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Aadd( aOrdem, STR0015 ) // "Fil.Origem + Viagem + Previsão"

oFilAti := TRSection():New(oReport,STR0031,{"DTQ","DUD","DT6","DTW","DTR","DUP","DA3","DA4"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Fil. Atividade"
oFilAti:SetPageBreak(.T.)
oFilAti:SetTotalInLine(.F.)
TRCell():New(oFilAti,"DTQ_FILORI","DTQ",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DTQ_VIAGEM","DTQ",STR0019,/*Picture*/,TamSx3("DTQ_VIAGEM")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DUD_FILDOC","DUD",STR0020,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DUD_DOC"   ,"DUD",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,SerieNfId("DUD",3,"DUD_SERIE") ,"DUD",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DT6_PESO"  ,"DT6",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DT6_VALTOT","DT6",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DT6_QTDVOL","DT6",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DTW_DATPRE","DTW",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DTR_CODVEI","DTR",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DESVEI"    ,""   ,STR0016   ,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DTR_CODRB1","DTR",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DESRB1"    ,""   ,STR0016   ,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DTR_CODRB2","DTR",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DESRB2"    ,""   ,STR0016   ,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
If lTercRbq
	TRCell():New(oFilAti,"DTR_CODRB3","DTR",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oFilAti,"DESRB3"    ,""   ,STR0016   ,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
EndIf
TRCell():New(oFilAti,"DUP_CODMOT","DUP",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DA4_NREDUZ","DA4",STR0017   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak := TRBreak():New(oFilAti,oFilAti:Cell("DTW_DATPRE"),STR0032,.f.) // "Total Por Chegada"
oTotaliz:= TRFunction():New(oFilAti:Cell("DT6_PESO"  ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
oTotaliz:SetCondition( { || TMR340Doc( (cAliasQry)->DUD_FILDOC,(cAliasQry)->DUD_DOC,(cAliasQry)->DUD_SERIE + "1" ) } )

oTotaliz:= TRFunction():New(oFilAti:Cell("DT6_VALTOT"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
oTotaliz:SetCondition( { || TMR340Doc( (cAliasQry)->DUD_FILDOC,(cAliasQry)->DUD_DOC,(cAliasQry)->DUD_SERIE + "2" ) } )

oTotaliz:= TRFunction():New(oFilAti:Cell("DT6_QTDVOL"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
oTotaliz:SetCondition( { || TMR340Doc( (cAliasQry)->DUD_FILDOC,(cAliasQry)->DUD_DOC,(cAliasQry)->DUD_SERIE + "3" ) } )

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cAtivChg := Padr( GetMV("MV_ATIVCHG",," "), Len( DTW->DTW_ATIVID ) ) // Atividade de chegada
Local cFilOri  := ''
Local cViagem  := ''
Local cCodVei  := ''
Local cCodMot  := ''
Local cFilDoc  := ''
Local cDocto   := ''
Local cSerie   := ''
Local cFetch   := ''
Local cCodRb3  := ''
Local cDescRb3 := ''
Local lTercRbq := DTR->(ColumnPos("DTR_CODRB3")) > 0

If lTercRbq
	cCodRb3  := "%DTR_CODRB3%"
	cDescRb3 := "%DA3D.DA3_DESC DESRB3%"
EndIf

If SerieNfId("DUD",3,"DUD_SERIE")=="DUD_SDOC"
	cFetch := "%,DUD_SDOC%"
Else
	cFetch := "%%"	
EndIf

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DTQ_FILORI, DTQ_VIAGEM, DUD_FILDOC, DUD_DOC   , DUD_SERIE, 
	       DT6_PESO  , DT6_VALTOT, DT6_QTDVOL, DTW_DATPRE, DTR_CODVEI,
	       DA3A.DA3_DESC DESVEI, DTR_CODRB1, DA3B.DA3_DESC DESRB1, DTR_CODRB2, 
	       DA3C.DA3_DESC DESRB2, DUP_CODVEI, DUP_CODMOT, DA4_NREDUZ%Exp:cFetch%, %Exp:cCodRb3%, %Exp:cDescRb3%
		FROM %table:DTW% DTW 
		JOIN %table:DTQ% DTQ 
			ON DTQ_FILIAL = %xFilial:DTQ%
			AND DTQ_FILORI = DTW_FILORI 
			AND DTQ_VIAGEM = DTW_VIAGEM 
			AND DTQ.%NotDel%
		JOIN %table:DTR% DTR 
			ON DTR_FILIAL = %xFilial:DTR%
			AND DTR_FILORI = DTW_FILORI 
			AND DTR_VIAGEM = DTW_VIAGEM 
			AND DTR.%NotDel%
		JOIN %table:DA3% DA3A 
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
		LEFT JOIN %table:DA3% DA3D
			ON DA3D.DA3_FILIAL = %xFilial:DA3%
			AND DA3D.DA3_COD = %Exp:cCodRb3%
			AND DA3D.%NotDel%
		JOIN %table:DUP% DUP 
			ON DUP_FILIAL = %xFilial:DUP%
			AND DUP_FILORI = DTR_FILORI 
			AND DUP_VIAGEM = DTR_VIAGEM 
			AND DUP_CODVEI = DTR_CODVEI 
			AND DUP.%NotDel%
		JOIN %table:DA4% DA4 
			ON DA4_FILIAL = %xFilial:DA4%
			AND DA4_COD = DUP_CODMOT
			AND DA4.%NotDel%
		JOIN %table:DUD% DUD 
			ON DUD_FILIAL = %xFilial:DUD%
			AND DUD_FILORI = DTQ_FILORI
			AND DUD_VIAGEM = DTQ_VIAGEM    
			AND DUD.%NotDel%
		JOIN %table:DT6% DT6
			ON DT6_FILIAL = %xFilial:DT6%
			AND DT6_FILDOC = DUD_FILDOC
	      AND DT6_DOC    = DUD_DOC
	      AND DT6_SERIE  = DUD_SERIE
	      AND DT6.%NotDel%
		WHERE DTW_FILIAL = %xFilial:DTW%
			AND DTW_DATREA BETWEEN %Exp:Dtos(mv_par03)% AND %Exp:Dtos(mv_par04)%
			AND DTW_ATIVID = %Exp:cAtivChg%
			AND DTW_SERTMS = %Exp:StrZero(3,Len(DTQ->DTQ_SERTMS))%
			AND DTQ_FILORI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DTQ_STATUS = %Exp:StrZero(4,Len(DTQ->DTQ_STATUS))%
			AND DTW.%NotDel%
			AND NOT EXISTS (
				SELECT 1 
					FROM %table:DUA%
					WHERE DUA_FILIAL = %xFilial:DUA%
						AND DUA_FILDOC = DUD_FILDOC
						AND DUA_DOC    = DUD_DOC
						AND DUA_SERIE  = DUD_SERIE
						AND %NotDel% )
	ORDER BY DTW_FILIAL, DTW_FILORI, DTW_VIAGEM, DTW_DATREA, DUD_FILDOC, DUD_DOC, DUD_SERIE, DTR_CODVEI, DUP_CODMOT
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
oReport:SetMeter(DTQ->(LastRec()))

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilOri := (cAliasQry)->DTQ_FILORI
		cViagem := (cAliasQry)->DTQ_VIAGEM
		cCodVei := (cAliasQry)->DTR_CODVEI
		cCodMot := (cAliasQry)->DUP_CODMOT
		cFilDoc := (cAliasQry)->DUD_FILDOC
		cDocto  := (cAliasQry)->DUD_DOC
		cSerie  := (cAliasQry)->DUD_SERIE
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		(cAliasQry)->(DbSkip())
		While !(cAliasQry)->(Eof()) .And.	(cAliasQry)->DTQ_FILORI == cFilOri .And. ;
										   			(cAliasQry)->DTQ_VIAGEM == cViagem .And. ;
										   			(cAliasQry)->DUD_FILDOC == cFilDoc .And. ;
										   			(cAliasQry)->DUD_DOC    == cDocto  .And. ;
										   			(cAliasQry)->DUD_SERIE  == cSerie 
				oReport:Section(1):Cell("DTQ_FILORI"):Hide()
				oReport:Section(1):Cell("DTQ_VIAGEM"):Hide()
				oReport:Section(1):Cell("DUD_FILDOC"):Hide()
				oReport:Section(1):Cell("DUD_DOC"   ):Hide()
				oReport:Section(1):Cell(SerieNfId("DUD",3,"DUD_SERIE")):Hide()
				oReport:Section(1):Cell("DT6_PESO"  ):Hide()
				oReport:Section(1):Cell("DT6_VALTOT"):Hide()
				oReport:Section(1):Cell("DT6_QTDVOL"):Hide()
				oReport:Section(1):Cell("DTW_DATPRE"):Hide()
				If (cAliasQry)->DTR_CODVEI == cCodVei
					oReport:Section(1):Cell("DTR_CODVEI"):Hide()
					oReport:Section(1):Cell("DESVEI"    ):Hide()
					oReport:Section(1):Cell("DTR_CODRB1"):Hide()
					oReport:Section(1):Cell("DESRB1"    ):Hide()
					oReport:Section(1):Cell("DTR_CODRB2"):Hide()
					oReport:Section(1):Cell("DESRB2"    ):Hide()
					If lTercRbq
						oReport:Section(1):Cell("DTR_CODRB3"):Hide()
						oReport:Section(1):Cell("DESRB3"    ):Hide()
					EndIf
				Else
					oReport:Section(1):Cell("DTR_CODVEI"):Show()
					oReport:Section(1):Cell("DESVEI"    ):Show()
					oReport:Section(1):Cell("DTR_CODRB1"):Show()
					oReport:Section(1):Cell("DESRB1"    ):Show()
					oReport:Section(1):Cell("DTR_CODRB2"):Show()
					oReport:Section(1):Cell("DESRB2"    ):Show()
					If lTercRbq
						oReport:Section(1):Cell("DTR_CODRB3"):Show()
						oReport:Section(1):Cell("DESRB3"    ):Show()
					EndIf 
				Endif
				oReport:Section(1):PrintLine()
				cCodVei := (cAliasQry)->DTR_CODVEI
				cCodMot := (cAliasQry)->DUP_CODMOT
				(cAliasQry)->(DbSkip())
			EndDo
			oReport:Section(1):Cell("DTQ_FILORI"):Show()
			oReport:Section(1):Cell("DTQ_VIAGEM"):Show()
			oReport:Section(1):Cell("DUD_FILDOC"):Show()
			oReport:Section(1):Cell("DUD_DOC"   ):Show()
			oReport:Section(1):Cell(SerieNfId("DUD",3,"DUD_SERIE")):Show()
			oReport:Section(1):Cell("DT6_PESO"  ):Show()
			oReport:Section(1):Cell("DT6_VALTOT"):Show()
			oReport:Section(1):Cell("DT6_QTDVOL"):Show()
			oReport:Section(1):Cell("DTW_DATPRE"):Show()
			oReport:Section(1):Cell("DTR_CODVEI"):Show()
			oReport:Section(1):Cell("DESVEI"    ):Show()
			oReport:Section(1):Cell("DTR_CODRB1"):Show()
			oReport:Section(1):Cell("DESRB1"    ):Show()
			oReport:Section(1):Cell("DTR_CODRB2"):Show()
			oReport:Section(1):Cell("DESRB2"    ):Show()
			If lTercRbq
				oReport:Section(1):Cell("DTR_CODRB3"):Show()
				oReport:Section(1):Cell("DESRB3"    ):Show()
			EndIf 
		EndDo
		oReport:Section(1):Finish()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMR340Doc³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se devera somar totalizador                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial do Documento                                  ³±±
±±³          ³ExpC2: Documento                                            ³±±
±±³          ³ExpC3: Serie do Documento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR340Doc( cFilDoc, cDocto, cSerie )

Static aDocto := {}
Local lRet := .F.

If Ascan(aDocto, { |x| x[1]+x[2]+x[3] == cFilDoc + cDocto + cSerie } ) == 0
	Aadd( aDocto, { cFilDoc, cDocto, cSerie } )
	lRet := .T.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR340R3³ Autor ³ Rodrigo Gomes         ³ Data ³11.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de Entregas sem Ocorrencia                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR340()	   			                                   ³±±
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
Function TMSR340R3()

Local wnrel   := "TMSR340"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001 //"Relacao de Entregas sem Ocorrecnia"
Local cDesc2  := STR0002 //"Emite Relacao de Entregas sem Ocorrecnia"
Local cDesc3  := STR0003 //"conforme os parametros informados"
Local cArqTrb := ''


Private cString   := "DTW"	//'Alias utilizado na Filtragem'
Private aReturn   := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo    := STR0001 //"Relacao de Entregas sem Ocorrecnia"
Private lEnd      := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog  := "TMSR340"
Private Tamanho   := "G" 				// P/M/G
Private cPerg     := "TMR340"
Private oTempTable:= Nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Filial Origem De ?      ³
//³ mv_par02  Filial Origem Ate ?     |
//³ mv_par03  Data de Entrada De ?    ³
//³ mv_par04  Data de Entrada Ate ?   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf


// Chamada da rotina de armazenamento de dados...
Processa({||TMSR340TRB(@cArqTrb ) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR340Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,cArqTrb)},Titulo)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR340TRB³ Autor ³Rodrigo Gomes          ³ Data ³11.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados      			    	  ³±±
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

Static Function TMSR340TRB(cArqTrb)

Local aCampos  := {}
Local cQuery   := ""
Local cChave   := ""
Local cOrder   := ""
Local cAtivChg := Padr( GetMV("MV_ATIVCHG",," "), Len( DTW->DTW_ATIVID ) ) // Atividade de chegada

DbSelectArea("DT6")
DbSelectArea("SA1")
DbSelectArea("DTW")
DbSelectArea("DTQ")
DbSelectArea("DUD")
DbSelectArea("DTR")
DbSelectArea("DA3")
DbSelectArea("DUP")
DbSelectArea("DA4")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos, {"FILORI"  , "C", TamSX3("DTW_FILORI")[1], 0 })
AADD(aCampos, {"VIAGEM"  , "C", TamSX3("DTW_VIAGEM")[1], 0 })
AADD(aCampos, {"FILDOC"  , "C", TamSX3("DTC_FILDOC")[1], 0 })
AADD(aCampos, {"DOCTO"   , "C", TamSX3("DTC_DOC")   [1], 0 })
AADD(aCampos, {"SERIE"   , "C", TamSX3("DTC_SERIE") [1], 0 })
AADD(aCampos, {"PESO"    , "N", TamSX3("DTC_PESO")  [1], 4 })
AADD(aCampos, {"VALTOT"  , "N", TamSX3("DTC_VALOR") [1], 2 })
AADD(aCampos, {"QTDVOL"  , "N", TamSX3("DTC_QTDVOL")[1], 0 })
AADD(aCampos, {"DATREA"  , "D", 8, 0 })

cArqTrb := GetNextAlias()
oTempTable := FWTemporaryTable():New(cArqTrb)
oTempTable:SetFields( aCampos )
oTempTable:AddIndex("01", {"DATREA"} )
oTempTable:Create()

	
cAlias := GetNextAlias()
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a query, que sera utilizada para gravar no DBF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := "DTW_DATREA" // Essa variavel sera utilizada pelo ORDER BY
	
cQuery := "SELECT DTW.* FROM " + RetSQLName("DTW") + " DTW INNER JOIN " + RetSQLName("DTQ") + " DTQ ON "
cQuery += "DTW_FILIAL = '" + xFilial("DTW") + "'AND "
cQuery += "DTQ_FILIAL = '" + xFilial("DTQ") + "'AND "
cQuery += "DTQ.DTQ_FILORI = DTW.DTW_FILORI AND "
cQuery += "DTQ.DTQ_VIAGEM = DTW.DTW_VIAGEM AND "
cQuery += "DTQ.D_E_L_E_T_ = ' ' AND "
cQuery += "DTW.D_E_L_E_T_ = ' ' "
	
// Faz o filtro baseado nos parametros estabelecidos pelo usuario
cQuery += "WHERE DTW_DATREA >= '" + Dtos(mv_par03) + "' And DTW_DATREA <= '" + Dtos(mv_par04) + "' AND "
cQuery += "DTW_ATIVID = '" + cAtivChg + "' AND "
cQuery += "DTW_SERTMS = '"  + StrZero(3,Len(DTQ->DTQ_SERTMS)) + "' AND "    // Entrega
cQuery += "DTQ_FILORI >= '" + mv_par01 + "' AND DTQ_FILORI <= '" + mv_par02 + "' AND "
cQuery += "DTQ_SERTMS = '"  + StrZero(3,Len(DTQ->DTQ_SERTMS)) + "' AND "    // Entrega
cQuery += "DTQ_STATUS = '"  + StrZero(4,Len(DTQ->DTQ_STATUS)) + "' "  		  // Chegada Parcial
	
cQuery += "ORDER BY " + cOrder
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abrir a Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
	
TcSetField(cAlias,"DTW_DATREA","D",8,0)
TcSetField(cAlias,"DTW_DATREA","D",8,0)
	
// Ordena os arquivos para eventuais buscas
DUD->(dbSetOrder(2))
DT6->(dbSetOrder(1))

// Varre o temporatio sendo ele CodBase ou Top Connect
While (cAlias)->(!Eof())
	
	cChave  := (cAlias)->DTW_FILORI + (cAlias)->DTW_VIAGEM
	
	// Posiciona na Tabela DUA - Registro de Ocorrencias pelo indice 2
	DbSelectArea("DUA")
	DUA->(dbSetOrder(2))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem ocorrencia(s), caso tenha ocorrencia e ³
	//³o campo DUA_DOC estiver vazio, esse registro e ignorado,   ³
	//³caso contrario continua o processamento                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DUA->(MsSeek(xFilial("DUA") + cChave)) .And. Empty(DUA->DUA_DOC)
		(cAlias)->(dbSkip())
		Loop
	Else
		
		// Posiciona na Tabela DUD - Movimento de Viagem pelo indice 2
		DUD->(MsSeek( cSeek1 := xFilial("DUD") + cChave ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Este While pega todos os registros da Tabela DUD -       ³
		//³Movimento de Viagem, enquanto estiver na mesma filial de ³
		//³origem e na mesma viagem                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// Este While pega todos os registros da Tabela DUD - Movimento de Viagem
		While DUD->(!Eof() .And. DUD->DUD_FILORI + DUD->DUD_VIAGEM == cChave)
			
			// Posiciona na Tabela DUA - Registro de Ocorrencias pelo indice 4
			DbSelectArea("DUA")
			DUA->(dbSetOrder(4))
			If DUA->(MsSeek(xFilial("DUA") + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE ))
				Exit
			Else
				// Posiciona na Tabela DT6 - Documentos de Transporte pelo indice 1
				DT6->(MsSeek(xFilial("DT6") + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE ))
			EndIf
			
			// Grava no arquivo temporario
			RecLock( cArqTrb,.T. )
			(cArqTrb)->FILORI := DUD->DUD_FILORI
			(cArqTrb)->VIAGEM := DUD->DUD_VIAGEM
			(cArqTrb)->FILDOC := DT6->DT6_FILDOC
			(cArqTrb)->DOCTO  := DT6->DT6_DOC
			(cArqTrb)->SERIE  := DT6->(&(SerieNfId("DT6",3,"DT6_SERIE")))
			(cArqTrb)->PESO   := DT6->DT6_PESO
			(cArqTrb)->VALTOT := DT6->DT6_VALTOT
			(cArqTrb)->QTDVOL := DT6->DT6_QTDVOL
			(cArqTrb)->DATREA := (cAlias)->DTW_DATREA
			MsUnLock()
			DUD->(dbSkip())
			
		EndDo

	EndIf
	
	(cAlias)->(dbSkip())
EndDo

If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

DbSelectArea( "DTW" )
RetIndex("DTW" )
DbSelectArea( "DTQ" )
RetIndex("DTQ" )
DbSelectArea( "DT6" )
RetIndex("DT6" )
DbSelectArea( "DUA" )
RetIndex("DUA" )
DbSelectArea( "DUD" )
RetIndex("DUD" )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR340Imp³ Autor ³Rodrigo Gomes          ³ Data ³11.02.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Relacao de Entregas sem Ocorrecnia 			  ³±±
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
Static Function TMSR340Imp(lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,cArqTrb)

Local cbTxt	    := Space(10)
Local cbCont	 := 00
Local cSeek1    := "" // Seek da Tabela DTR
Local cSeek2    := "" // Seek da Tabela Dup
Local nLiDTR    := 0 // Controla a impressao do DTR
Local nLiDUP    := 0 // Controla a impressao do DUP
Local dDatChg   := Ctod(" ") // Variavel utilizada para fazer a quebra por data de saida
Local lTercRbq  := DTR->(ColumnPos("DTR_CODRB3")) > 0

// Variaveis para somar o total por Data de Saida
Local nDQtdVol := 0  // Total da Quantidade de Volume
Local nDPeso   := 0  // Total do Peso Real
Local nDValFre := 0  // Total do Valor

// Variaveis para somar o total geral do relatorio
Local nTotQtdVol  := 0  // Total Geral da Quantidade de Volume
Local nTotPeso    := 0  // Total geral do Peso Real
Local nTotValFre  := 0  // Total geral do Valor


//Ordena as Tabelas para as Buscas
DbSelectArea( "DTR" )
dbSetOrder(1)
DbSelectArea( "DUP" )
dbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li     := 80

//                    1         2         3         4         5         6         7         8         9       10         11        12        13         14        15        16        17        18        19        20        21        22
//          01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
Cabec1 :=  STR0009 //"FIL.ORIGEM DOCTO  SERIE         PESO    VALOR FRETE VOLUME VEICULO                            1.REBOQUE                          2.REBOQUE                          SAIDA    MOTORISTA "
//          XX         xxxxxx xxx   999,999.9999 999,999,999.99 99999  X------------------34------------X X------------------34------------X X------------------34------------X 99/99/99 X----------------------47---------------------X

DbSelectArea(cArqTrb)
DbGoTop()
SetRegua(RecCount())
While !Eof()
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	// Zera Variaveis do total
	nDPeso   := 0
	nDValFre := 0
	nDQtdVol := 0
	
	dDatChg := (cArqTrb)->DATREA
	
	// Este While serva para fazer a quebra por Data de Saida
	While (cArqTrb)->(!Eof() .And. (cArqTrb)->DATREA == dDatChg)
		
		// ********** Impressao dos campos da Tabela Temporaria ********** \\
		@ li, 000 PSay (cArqTrb)->FILDOC
		@ li, 011 PSay (cArqTrb)->DOCTO
		@ li, 021 PSay (cArqTrb)->SERIE
		@ li, 024 PSay Transform((cArqTrb)->PESO   , PesqPict("DT6", "DT6_PESO"))
		@ li, 037 PSay Transform((cArqTrb)->VALTOT , PesqPict("DT6", "DT6_VALTOT"))
		@ li, 052 PSay Transform((cArqTrb)->QTDVOL , PesqPict("DT6", "DT6_QTDVOL"))
		
		cChavePosic := (cArqTrb)->FILORI + (cArqTrb)->VIAGEM
		
		// ************* Impressao de Veiculo(s) ************* \\
		// Posiciona na Tabela DTR - Veiculos da Viagem pelo indice 2
		If DTR->(MsSeek(cSeek1 := xFilial("DTR") + cChavePosic ))
			
			nLiDTR := 0 // Verifica se pula uma linha ou nao
			
			While DTR->(!Eof() .And. xFilial("DTR") + DTR->DTR_FILORI + DTR->DTR_VIAGEM  == cSeek1)
				
				If nLiDTR >= 1
					li ++
				EndIf
				
				If li > 59
					Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
				EndIf
				
				IncRegua()
				If lEnd
					li++
					@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
					Exit
				EndIf
				
				// Impressao dos Veiculo(s) e seu(s) Reboque(s) e a Saida
				@ li, 059 PSay DTR->DTR_CODVEI + "-" + Left(Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODVEI, "DA3_DESC"),25)
				@ li, 094 PSay DTR->DTR_CODRB1 + "-" + Left(Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODRB1, "DA3_DESC"),25)
				@ li, 129 PSay DTR->DTR_CODRB2 + "-" + Left(Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODRB2, "DA3_DESC"),25)
				If lTercRbq
					@ li, 145 PSay DTR->DTR_CODRB3 + "-" + Left(Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODRB3, "DA3_DESC"),25) 
				EndIf
				@ li, 164 PSay (cArqTrb)->DATREA
				
				// ************* Impressao do(s) Motorista(s) ************* \\
				// Posiciona no DUP - Motorista da Viagem pelo indice 2
				If DUP->(MsSeek (cSeek2 := xFilial("DUP") + cChavePosic ))
					
					nLiDUP := 0
					// Enquanto o registro estiver na mesma Filial, Filial de origem e numero da viagem e mesmo item
					While DUP->(!Eof() .And. xFilial("DUP") + DUP->DUP_FILORI + DUP->DUP_VIAGEM == cSeek2 )
						
						If nLiDUP >= 1
							li++
						EndIf
						
						// Imprime o nome do motorista da viagem
						@ li, 173 PSay DUP->DUP_CODMOT + "-" + Posicione("DA4",1,xFilial("DA4") + DUP->DUP_CODMOT, "DA4_NOME")
						
						nLiDUP ++
						DUP->(dbSkip())
					EndDo
					
				EndIf
				
				nLiDTR ++
				DTR->(dbSkip())
			EndDo
		EndIf
		li ++
		
		// Soma o total por Data de Saida
		nDPeso   += (cArqTrb)->PESO   // Total do Peso Real
		nDValFre += (cArqTrb)->VALTOT // Total do Valor
		nDQtdVol += (cArqTrb)->QTDVOL // Total da Quantidade de Volume
		
		(cArqTrb)->(dbSkip())
	EndDo
	
	// Total Geral do Relatorio
	nTotPeso    += nDPeso   // Total geral do Peso Real
	nTotValFre  += nDValFre // Total geral do Valor
	nTotQtdVol  += nDQtdVol // Total Geral da Quantidade de Volume
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++
	EndIf
	
	// Impressao do total do tipo de veiculo
	li ++
	@ li, 000 PSay STR0011 //"TOTAL POR SAIDA ===> "
	@ li, 024 PSay Transform(nDPeso   , PesqPict("DT6", "DT6_PESO"))
	@ li, 037 PSay Transform(nDValFre , PesqPict("DT6", "DT6_VALTOT"))
	@ li, 052 PSay Transform(nDQtdVol , PesqPict("DT6", "DT6_QTDVOL"))
	
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li += 2
	
EndDo

If Li != 80
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++
	EndIf
	
	li --
	@ li, 000 PSay STR0012 //"TOTAL GERAL ===> "
	@ li, 024 PSay Transform(nTotPeso   , PesqPict("DT6", "DT6_PESO"))
	@ li, 037 PSay Transform(nTotValFre , PesqPict("DT6", "DT6_VALTOT"))
	@ li, 052 PSay Transform(nTotQtdVol , PesqPict("DT6", "DT6_QTDVOL"))
	
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++
	
	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ------------¿
//³ Apaga arquivos tempor rios e os indices ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ------------Ù

DbSelectArea( "DTR" )
RetIndex("DTR" )
DbSelectArea( "DUP" )
RetIndex("DUP" )

If Select(cArqTrb) > 0
	(cArqTrb)->(DbCloseArea())
EndIf


// Apaga arquivo temporario
If Type('oTempTable') <> Nil
	oTempTable:Delete()
EndIf	

Return Nil
