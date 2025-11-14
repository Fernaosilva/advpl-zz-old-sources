#INCLUDE "TMSR310.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR310  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relacao de veiculos a receber por filial.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR310()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR310R3()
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
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()
Local aAreaSM0   := SM0->(GetArea())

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
oReport:= TReport():New("TMSR310",STR0012,"TMR310", {|oReport| ReportPrint(oReport,cAliasQry)},STR0013) // "Relação de veículos a receber por filial" ### "Emite relacao de veiculos a receber por filial, conforme os parametros informados"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

//-- Atualiza as perguntas de impressao.
AjustaSX1("TMR310")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Escala De	                             ³
//³ mv_par02	 // Filial Escala Ate                             ³
//³ mv_par03	 // Prev. Chegada De                              ³
//³ mv_par04	 // Prev. Chegada Ate                             ³
//³ mv_par05	 // Tipo Transporte De                            ³
//³ mv_par06	 // Tipo Transporte Ate                           ³
//³ mv_par07	 // Servico de Transp. ?                          ³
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
Aadd( aOrdem, STR0014 ) // "Fil. Atividade + Fil. Origem + Viagem"

oFilAti := TRSection():New(oReport,STR0015,{"DTW"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Fil. Atividade"
oFilAti:SetPageBreak(.T.)
oFilAti:SetTotalInLine(.F.)
TRCell():New(oFilAti,"DTW_FILATI","DTW",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"M0_FILIAL" ,"SM0",STR0016   ,/*Picture*/,15         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"M0_ESTENT" ,"SM0",STR0017   ,/*Picture*/,2          ,/*lPixel*/,/*{|| code-block de impressao }*/)

oViagem := TRSection():New(oFilAti,STR0018,{"DTW","DTQ","DA8","DTR","DA3","DUP","DA4"},/*Array com as Ordens*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Viagem"
oViagem:SetTotalInLine(.F.)
TRCell():New(oViagem,"DTW_FILORI","DTW",/*cTitle*/,/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTW_VIAGEM","DTW",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DA8_DESROT","DA8",STR0025   ,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| Posicione("SX5",1,xFilial("SX5")+"M3"+(cAliasQry)->DA8_TIPROT,"X5_DESCRI") } ) // "Tipo Rota"
TRCell():New(oViagem,"DTQ_FILDES","DTQ",/*cTitle*/,/*Picture*/,8,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTW_DATPRE","DTW",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTW_HORPRE","DTW",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"OCUPACAO"  ,""   ,STR0019   ,"@E 999.99",6          ,/*lPixel*/, {|| (100 * ((cAliasQry)->DT6_PESO / TmsTotVge((cAliasQry)->DTW_FILORI,(cAliasQry)->DTW_VIAGEM,,.T.)[11])) } ) // "Perc.Ocup."
TRCell():New(oViagem,"DTR_CODVEI","DTR",STR0020   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Veículo"
TRCell():New(oViagem,"PLACAVEI"  ,"DA3",STR0021   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Placa"
TRCell():New(oViagem,"DTR_CODRB1","DTR",STR0022   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "1o Reboque"
TRCell():New(oViagem,"PLACARB1"  ,"DA3",STR0021   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Placa"
TRCell():New(oViagem,"DTR_CODRB2","DTR",STR0023   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "2o Reboque"
TRCell():New(oViagem,"PLACARB2"  ,"DA3",STR0021   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/) // "Placa"
TRCell():New(oViagem,"DA4_NREDUZ","DA4",STR0024   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Motorista"

RestArea( aAreaSM0 )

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
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local cAtivCHG := GetMV('MV_ATIVCHG',,'')
Local cStatus  := StrZero(1,Len(DTW->DTW_STATUS))
Local cFilAtu  := ''
Local cViagem  := ''
Local cCodVei  := ''
Local cCodMot  := ''
Local cWhere   := ''
Local cSerTms  := Alltrim(Str(mv_par07))
                        
cWhere := "%"
If cSerTms <> '4' 
	cWhere += " AND DTQ.DTQ_SERTMS = '"+cSerTms+"' "
EndIf	
cWhere += "%"

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DTW_FILIAL, DTW_FILORI, DTW_VIAGEM, DTW_FILATI, DTR_CODVEI, DUP_CODMOT, MIN(DTW_DATPRE) DTW_DATPRE, 
	       MIN(DTW_HORPRE) DTW_HORPRE, SUM(DT6_PESO) DT6_PESO, MIN(DTQ_FILDES) DTQ_FILDES, 
	       MIN(DA8_TIPROT) DA8_TIPROT, MIN(DA3A.DA3_PLACA) PLACAVEI, MIN(DTR_CODRB1) DTR_CODRB1, 
	       MIN(DA3B.DA3_PLACA) PLACARB1, MIN(DTR_CODRB2) DTR_CODRB2, MIN(DA3C.DA3_PLACA) PLACARB2, 
	       MIN(DA4_NREDUZ) DA4_NREDUZ
		FROM %table:DTW% DTW
		LEFT JOIN %table:DTQ% DTQ
			ON DTQ_FILIAL = %xFilial:DTQ%
			AND DTQ_FILORI = DTW_FILORI
			AND DTQ_VIAGEM = DTW_VIAGEM
			AND DTQ.%NotDel%
		LEFT JOIN %table:DA8% DA8
			ON DA8_FILIAL = %xFilial:DA8%
			AND DA8_COD   = DTQ_ROTA
			AND DA8.%NotDel%
		LEFT JOIN %table:DUD% DUD
			ON DUD_FILIAL = %xFilial:DUD%
			AND DUD_FILORI = DTW_FILORI
			AND DUD_VIAGEM = DTW_VIAGEM
			AND DUD_FILDCA = DTW_FILATI
			AND DUD.%NotDel%
		LEFT JOIN %table:DT6% DT6
			ON DT6_FILIAL = %xFilial:DT6%
			AND DT6_FILDOC = DUD_FILDOC
			AND DT6_DOC    = DUD_DOC
			AND DT6_SERIE  = DUD_SERIE
			AND DT6.%NotDel%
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
		LEFT JOIN %table:DUP% DUP
			ON DUP_FILIAL = %xFilial:DUP%
			AND DUP_FILORI = DTW_FILORI
			AND DUP_VIAGEM = DTW_VIAGEM
			AND DUP_CODVEI = DTR_CODVEI
			AND DUP.%NotDel%
		LEFT JOIN %table:DA4% DA4
			ON DA4_FILIAL = %xFilial:DA4%
			AND DA4_COD = DUP_CODMOT
			AND DA4.%NotDel%
		WHERE DTW_FILIAL  = %xFilial:DTW%
			AND DTW_FILATI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DTW_DATPRE BETWEEN %Exp:DTOS(mv_par03)% AND %Exp:DTOS(mv_par04)%
			AND DTQ_TIPTRA BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
			AND DTW_ATIVID = %Exp:cATIVCHG%
			AND DTW_STATUS = %Exp:cStatus%
			AND DTW.%NotDel%
			%Exp:cWhere%
	GROUP BY DTW_FILIAL, DTW_FILATI, DTW_FILORI, DTW_VIAGEM, DTR_CODVEI, DUP_CODMOT
	ORDER BY DTW_FILIAL, DTW_FILATI, DTW_FILORI, DTW_VIAGEM, DTR_CODVEI, DUP_CODMOT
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
oReport:SetMeter(DTW->(LastRec()))

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTW_FILATI == cParam },{ || (cAliasQry)->DTW_FILATI })

TRPosition():New(oReport:Section(1),"SM0",1,{|| cEmpAnt+(cAliasQry)->DTW_FILATI })

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilAti := (cAliasQry)->DTW_FILATI
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		//-- Viagem
		While !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTW_FILATI == cFilAti
			cViagem := (cAliasQry)->DTW_VIAGEM
			cCodVei := (cAliasQry)->DTR_CODVEI
			cCodMot := (cAliasQry)->DUP_CODMOT
			oReport:Section(1):Section(1):Init()
			oReport:Section(1):Section(1):PrintLine()
			(cAliasQry)->(DbSkip())
			//-- Veiculos da Viagem
			While !(cAliasQry)->(Eof()) .And.	(cAliasQry)->DTW_FILATI == cFilAti .And. ;
											   			(cAliasQry)->DTW_VIAGEM == cViagem
				oReport:Section(1):Section(1):Cell("DTW_FILORI"):Hide()
				oReport:Section(1):Section(1):Cell("DTW_VIAGEM"):Hide()
				oReport:Section(1):Section(1):Cell("DA8_DESROT"):Hide()
				oReport:Section(1):Section(1):Cell("DTQ_FILDES"):Hide()
				oReport:Section(1):Section(1):Cell("DTW_DATPRE"):Hide()
				oReport:Section(1):Section(1):Cell("DTW_HORPRE"):Hide()
				oReport:Section(1):Section(1):Cell("OCUPACAO"  ):Hide()
				If (cAliasQry)->DTR_CODVEI == cCodVei
					oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Hide()
					oReport:Section(1):Section(1):Cell("PLACAVEI"  ):Hide()
					oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Hide()
					oReport:Section(1):Section(1):Cell("PLACARB1"  ):Hide()
					oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Hide()
					oReport:Section(1):Section(1):Cell("PLACARB2"  ):Hide()
				Else
					oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Show()
					oReport:Section(1):Section(1):Cell("PLACAVEI"  ):Show()
					oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Show()
					oReport:Section(1):Section(1):Cell("PLACARB1"  ):Show()
					oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Show()
					oReport:Section(1):Section(1):Cell("PLACARB2"  ):Show()				
				EndIf
				oReport:Section(1):Section(1):PrintLine()
				cCodVei := (cAliasQry)->DTR_CODVEI
				cCodMot := (cAliasQry)->DUP_CODMOT
				(cAliasQry)->(DbSkip())
			EndDo
			oReport:Section(1):Section(1):Cell("DTW_FILORI"):Show()
			oReport:Section(1):Section(1):Cell("DTW_VIAGEM"):Show()
			oReport:Section(1):Section(1):Cell("DA8_DESROT"):Show()
			oReport:Section(1):Section(1):Cell("DTQ_FILDES"):Show()
			oReport:Section(1):Section(1):Cell("DTW_DATPRE"):Show()
			oReport:Section(1):Section(1):Cell("DTW_HORPRE"):Show()
			oReport:Section(1):Section(1):Cell("OCUPACAO"  ):Show()
			oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Show()
			oReport:Section(1):Section(1):Cell("PLACAVEI"  ):Show()
			oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Show()
			oReport:Section(1):Section(1):Cell("PLACARB1"  ):Show()
			oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Show()
			oReport:Section(1):Section(1):Cell("PLACARB2"  ):Show()
		EndDo
		oReport:Section(1):Section(1):Finish()
		oReport:Section(1):Finish()		
	EndDo
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR310R3³ Autor ³ Regiane Rocha Barreira³ Data ³19.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime relacao de veiculos a receber por filial.		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR310R3()	   			                                   ³±±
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
Function TMSR310R3()

Local wnrel   := "TMSR310"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001			//'Impressao relacao de veiculos a receber por filial'
Local cDesc2  := STR0002			//'Emite relacao de veiculos a receber por filial'
Local cDesc3  := STR0003			//'conforme os parametros informados'
Local Tamanho := "M" 				// P/M/G
Local cPerg   := "TMR310"

Private cString := "DTQ" 			//'Alias utilizado na Filtragem'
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

Private nLastKey := 0					//'Controla o cancelamento da SetPrint e SetDefault'
Private Titulo   := STR0001 	  		//'Coletas nao efetuadas por ocorrencia'
Private lEnd     := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog := "TMSR310"
Private cArqTmp  := ""
Private cArqTmp1 := ""

AjustaSX1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Escala De	                             ³
//³ mv_par02	 // Filial Escala Ate                             ³
//³ mv_par03	 // Prev. Chegada De                              ³
//³ mv_par04	 // Prev. Chegada Ate                             ³
//³ mv_par05	 // Tipo Transporte De                            ³
//³ mv_par06	 // Tipo Transporte Ate                           ³
//³ mv_par07	 // Servico de Transp. ?                          ³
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

// Chamada da rotina de armazenamento de dados...
Processa({||TMSR310TRB() })
	
// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR310Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)},Titulo)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR310TRB³ Autor ³Regiane Rocha Barreira ³ Data ³19.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 	       				  ³±±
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
Static Function TMSR310TRB()

Local cQuery   := ""
Local cAtivCHG := GetMV('MV_ATIVCHG',,'')
Local cSerTms  := Alltrim(Str(mv_par07))
Local cStatus  := StrZero(1,Len(DTW->DTW_STATUS))

DA3->(DbSetOrder(1))
DA8->(DbSetOrder(1))
DT6->(DbSetOrder(1))
DTQ->(DbSetOrder(2))
DTR->(DbSetOrder(1))
DTW->(DbSetOrder(1))
DUD->(DbSetOrder(2))
DUP->(DbSetOrder(1))

cQuery  := "SELECT DTW_FILORI FILORI, DTW_VIAGEM VIAGEM, DTW_FILATI FILATI, MIN(DTW_DATPRE) DATPRE, MIN(DTW_HORPRE) HORPRE, "
cQuery  += " SUM(DT6_PESO) PESCAR, MIN(DTQ_FILDES) FILDES, MIN(DA8_TIPROT) TIPROT "
cQuery  += "  FROM " + RetSQLName("DTW")+ " DTW  "
cQuery  += "  LEFT JOIN " + RetSQLName("DTQ")+ " DTQ "
cQuery  += "    ON DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery  += "	AND DTQ.DTQ_FILORI = DTW.DTW_FILORI "
cQuery  += "	AND DTQ.DTQ_VIAGEM = DTW.DTW_VIAGEM "
cQuery  += "	AND DTQ.D_E_L_E_T_ = ' ' "
cQuery  += "  LEFT JOIN " + RetSQLName("DA8")+ " DA8 "
cQuery  += "	 ON DA8.DA8_FILIAL = '" + xFilial("DA8") + "' "
cQuery  += "	AND DA8.DA8_COD    = DTQ.DTQ_ROTA "
cQuery  += "	AND DA8.D_E_L_E_T_ = ' ' "
cQuery  += "  LEFT JOIN " + RetSQLName("DUD")+ " DUD "
cQuery  += "	 ON DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery  += "	AND DUD.DUD_FILORI = DTW.DTW_FILORI "
cQuery  += "	AND DUD.DUD_VIAGEM = DTW.DTW_VIAGEM "
cQuery  += "	AND DUD.DUD_FILDCA = DTW.DTW_FILATI "
cQuery  += " 	AND DUD.D_E_L_E_T_ = ' ' "
cQuery  += "  LEFT JOIN " + RetSQLName("DT6")+ " DT6 "
cQuery  += "	 ON DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery  += "	AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
cQuery  += "	AND DT6.DT6_DOC    = DUD.DUD_DOC "
cQuery  += "	AND DT6.DT6_SERIE  = DUD.DUD_SERIE "
cQuery  += "	AND DT6.D_E_L_E_T_ = ' ' "
cQuery  += " WHERE DTW.DTW_FILIAL  = '" + xFilial("DTW") + "' "
cQuery  += " 	AND DTW.DTW_FILATI BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery  += " 	AND DTW.DTW_DATPRE BETWEEN '" + DTOS(mv_par03)+ "' and '" + DTOS(mv_par04) + "'"
If cSerTms <> '4' 
	cQuery  += " 	AND DTQ.DTQ_SERTMS = '"+cSerTms+"' "
EnDif
cQuery  += " 	AND DTQ.DTQ_TIPTRA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery  += " 	AND DTW.DTW_ATIVID = '"+cATIVCHG+"' "
cQuery  += " 	AND DTW.DTW_STATUS = '"+cStatus+"' "
cQuery  += "	AND DTW.D_E_L_E_T_ = ' '  "
cQuery  += " GROUP BY DTW_FILORI, DTW_VIAGEM, DTW_FILATI "
cQuery  += " ORDER BY DTW_FILATI, DTW_FILORI, DTW_VIAGEM "	
cQuery  := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)	

TCSetField("TRB","DATPRE","D",8,0)
TCSetField("TRB","PESCAR","N",TamSX3("DT6_PESO")[1],TamSX3("DT6_PESO")[2])

Return NIL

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
Static Function TMSR310Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local aAreaSM0 := SM0->(GetArea())
Local aCodVei  := {}
Local nCapacM  := 0
Local nI       := 0
Local cSeek    := ''
Local cSeek2   := ''
Local cSeek3   := ''                  
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo	:= IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li		:= 80
Private m_pag	:= 01
Private nOrdem	:= aReturn[8]
Private cbCont	:= 00
Private Cbtxt	:= Space( 10 )

Private Cabec1	:= ""
Private Cabec2	:= ""
Private Cabec3	:= ""

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

While TRB->(!Eof())
		
	cFilAti := TRB->FILATI
	      
	While TRB->(!Eof() .And. FILATI == cFilAti)
			
		IncRegua()
			
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0011 // "CANCELADO PELO OPERADOR"
			Exit
		EndIf
			
		If li > 55
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			@ li,000 PSAY STR0008 // "----VIAGEM----                 DESTINO --PREV CHEGADA--  PERC ----VEICULO----   --1o. REBOQUE--    --2o. REBOQUE--   MOTORISTA/CIA  "
			li += 1
			@ li,000 PSAY STR0009 // "ORIGEM  NUMERO TIPO ROTA       FINAL   DATA       HORA   OCUP COD      PLACA    COD      PLACA     COD      PLACA                   "
			li += 1
			@ li,000 PSAY __PrtThinLine()
			li += 2
			// Posiciona na filial da escala
			SM0->(MsSeek(cEmpAnt+TRB->FILATI))
			@ li,000 PSAY STR0010  // "ESCALA : "    
			@ li,009 PSAY TRB->FILATI+" "+SM0->M0_FILIAL+" "+SM0->M0_ESTENT
			// Restaura filial corrente
			RestArea( aAreaSM0 )
			li += 2			
		Endif
		
		aCodVei := {}
		nCapacM := 0
		
		DTR->(dbSetOrder(1))
		DTR->(MsSeek(cSeek := xFilial()+TRB->(FILORI+VIAGEM)))
		While DTR->(!Eof() .And. DTR_FILIAL+DTR_FILORI+DTR_VIAGEM == cSeek)
			Aadd(aCodVei,Array(7))
			nElem := Len(aCodVei)
			Afill(aCodVei[nElem],'')
			aCodVei[nElem,1] := DTR->DTR_ITEM
			aCodVei[nElem,2] := DTR->DTR_CODVEI
			aCodVei[nElem,3] := Posicione("DA3",1,xFilial("DA3")+DTR->DTR_CODVEI,"DA3_PLACA")
		   nCapacM += DA3->DA3_CAPACM
			If !Empty(DTR->DTR_CODRB1)
				aCodVei[nElem,4] := DTR->DTR_CODRB1
				aCodVei[nElem,5] := Posicione("DA3",1,xFilial("DA3")+DTR->DTR_CODRB1,"DA3_PLACA")
			   nCapacM += DA3->DA3_CAPACM
				If !Empty(DTR->DTR_CODRB2)
					aCodVei[nElem,6] := DTR->DTR_CODRB2
					aCodVei[nElem,7] := Posicione("DA3",1,xFilial("DA3")+DTR->DTR_CODRB2,"DA3_PLACA")
				   nCapacM += DA3->DA3_CAPACM
				EndIf
			EndIf
			DTR->(DbSkip())
		EndDo				

		@ li,000 PSAY TRB->FILORI+" "+Padr(Posicione("SX5",1,xFilial("SX5")+"M1"+TRB->FILORI,"X5_DESCRI"),3)
		@ li,008 PSAY TRB->VIAGEM
		@ li,015 PSAY Padr(Posicione("SX5",1,xFilial("SX5")+"M3"+TRB->TIPROT,"X5_DESCRI"),15)
		@ li,031 PSAY TRB->FILDES+" "+Padr(Posicione("SX5",1,xFilial("SX5")+"M1"+TRB->FILDES,"X5_DESCRI"),3)
		@ li,039 PSAY TRB->DATPRE Picture PesqPict("DTW","DTW_DATPRE")
		@ li,048 PSAY TRB->HORPRE Picture PesqPict("DTW","DTW_HORPRE")
		@ li,055 PSAY Transform((100 * (TRB->PESCAR / nCapacM)),"@E 999.99")
		
		DUP->(dbSetOrder(1))
		If Len(aCodVei) > 0
			For nI := 1 To Len(aCodVei)
				@ li,062 PSAY aCodVei[nI,2]
				@ li,071 PSAY aCodVei[nI,3]
				If !Empty(aCodVei[nI,4])
					@ li,080 PSAY aCodVei[nI,4]
					@ li,089 PSAY aCodVei[nI,5]
					If !Empty(aCodVei[nI,5])
						@ li,099 PSAY aCodVei[nI,6]
						@ li,108 PSAY aCodVei[nI,7]
					EndIf
				EndIf    
				
				
				
				DTQ->(dbSetOrder(2))
				DUD->(dbSetOrder(2))
				DTX->(dbSetOrder(2))
				DTV->(dbSetOrder(1))
				If DTQ->(MsSeek(xFilial("DTQ")+TRB->(FILORI+VIAGEM))) .And. DTQ->DTQ_TIPTRA == "2" .And. ; //-- Aereo
					DUD->(MsSeek(xFilial("DUD")+TRB->(FILORI+VIAGEM)))        
					If lDTX_SERMAN
						cSeek3 := xFilial("DTX")+DUD->(DUD_FILORI+DUD_MANIFE+DUD_SERMAN)
					Else
					    cSeek3 := xFilial("DTX")+DUD->(DUD_FILORI+DUD_MANIFE)
					EndIf
					If DTX->(MsSeek(cSeek3)) .And. DTV->(MsSeek(xFilial("DTV")+DTX->DTX_NUMAWB))
					
						@ li,117 PSAY Posicione("SA2",1,xFilial("SA2")+DTV->(DTV_CODCIA+DTV_LOJCIA),"A2_NREDUZ")
						li += 1
					Else					
						If DUP->(MsSeek(cSeek2 := xFilial("DUP")+TRB->(FILORI+VIAGEM)+aCodVei[nI,1]))
							While DUP->(!Eof()) .And. DUP->(DUP_FILIAL+DUP_FILORI+DUP_VIAGEM+DUP_ITEDTR) == cSeek2
								@ li,117 PSAY Posicione("DA4",1,xFilial("DA4")+DUP->DUP_CODMOT,"DA4_NREDUZ")
								li += 1
								DUP->(DbSkip())
							EndDo
						Else
							li += 1
						EndIf
					EndIf
				Else
					If DUP->(MsSeek(cSeek2 := xFilial("DUP")+TRB->(FILORI+VIAGEM)+aCodVei[nI,1]))
						While DUP->(!Eof()) .And. DUP->(DUP_FILIAL+DUP_FILORI+DUP_VIAGEM+DUP_ITEDTR) == cSeek2
							@ li,117 PSAY Posicione("DA4",1,xFilial("DA4")+DUP->DUP_CODMOT,"DA4_NREDUZ")
							li += 1
							DUP->(DbSkip())
						EndDo
					Else
						li += 1
					EndIf
				EndIf					
			Next nI									
		Else
			li += 1
		EndIf						
		TRB->(DbSkip())		
	Enddo
	// Forca quebra de pagina para a nova escala
	li := 80
EndDo

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
EnDif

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
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

RestArea( aAreaSM0 )

Return Nil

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

PutSx1( cPerg,"05","Tipo de Transporte De ?","Tipo de Transporte De ?","From transport type ?","mv_ch5","C" , 1,0,0,"G","","DLG","","","mv_par05")
PutSx1( cPerg,"06","Tipo de Transporte Até ?","Tipo de Transporte Até ?","To transport type ?","mv_ch6","C" , 1,0,0,"G","","DLG","","","mv_par06")
PutSx1( cPerg,"07","Servico de Transp. ?","¿Servicio de Transp. ?","Transp.Service ?","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Coleta","Recol.","Pickup","","Transporte","Transporte","Transport ","Entrega","Entrega","Delivery","Todos","Todos","All")
PutSx1Help("P."+cPerg+"07.",{"Selecione o tipo de Transporte a ser","utilizado."},{"Select a Transp.Service to be","used."} ,{"Seleccione el Servicio de Transp que se","utilizará."})
Return NIL
                                                                                                           
                                                                                                           
