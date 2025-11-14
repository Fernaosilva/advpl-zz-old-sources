#INCLUDE "TMSR380.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR380  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a Relacao de Veiculos a Liberar por Escala         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR380()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR380R3()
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
±±³Uso       ³ TMSR380                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local aOrdem    := {}
Local cAliasQry := GetNextAlias()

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
oReport:= TReport():New("TMSR380",STR0013,"TMR380", {|oReport| ReportPrint(oReport,cAliasQry)},STR0014) // "Relacao de Veiculos a Liberar por Escala" ### "Emite a Relacao de Veiculos a Liberar por Escala conforme os parametros informados"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Escala De ?                            ³
//³ mv_par02	 // Filial Escala Ate ?							        |
//³ mv_par03	 // Data Chegada Ate ?							        |
//³ mv_par04	 // Hora Chegada Ate ?							        |
//| mv_par05  Lista  1- Atrasado 			     				        |
//|					   2- Nao Atrasado    						        |
//|					   3- Ambos         							        |
//³ mv_par06	 // Servico de Transp. ?                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMR380SX1(oReport:uParam) //-- Ajuste de Pergunta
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
Aadd( aOrdem, STR0015 ) // "Fil.Atividade + Fil. Origem"

oFilAti := TRSection():New(oReport,STR0016,{"DTW"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Fil. Atividade"
oFilAti:SetTotalInLine(.F.)
TRCell():New(oFilAti,"DT6_FILORI","DT6",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilAti,"DES.FILIAL"," "  ,STR0017,/*Picture*/,15         ,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DTW_FILATI,"M0_FILIAL") } )

oViagem := TRSection():New(oFilAti,STR0018,{"DTW","DTQ","DTR","DA3","DUP","DA4"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Viagem"
oViagem:SetTotalText(STR0030) //-- "Total de Viagem"
oViagem:SetTotalInLine(.F.)
TRCell():New(oViagem,"DTW_FILORI","DTW",STR0019,/*Picture*/,8          ,/*lPixel*/, {|| (cAliasQry)->DTW_FILORI + " - " + Padr(Tabela("M1",(cAliasQry)->DTW_FILORI,.F.),3) } )
TRCell():New(oViagem,"DTW_VIAGEM","DTW",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_FILDES","DTQ",STR0020,/*Picture*/,8          ,/*lPixel*/, {|| (cAliasQry)->DTQ_FILDES + " - " + Padr(Tabela("M1",(cAliasQry)->DTQ_FILDES,.F.),3) } )
TRCell():New(oViagem,"DTW_DATREA","DTW",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTW_HORREA","DTW",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTW_DATPRE","DTW",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| TMR380Prv((cAliasQry)->DTW_DATPRE,(cAliasQry)->DTW_HORPRE,(cAliasQry)->DTW_DATREA,(cAliasQry)->DTW_HORREA,1) } )
TRCell():New(oViagem,"DTW_HORPRE","DTW",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| TMR380Prv((cAliasQry)->DTW_DATPRE,(cAliasQry)->DTW_HORPRE,(cAliasQry)->DTW_DATREA,(cAliasQry)->DTW_HORREA,2) } )
TRCell():New(oViagem,"DTR_CODVEI","DTR",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"PLACAVEI"  ,""   ,STR0026,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTR_CODRB1","DTR",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"PLACARB1"  ,""   ,STR0026,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTR_CODRB2","DTR",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"PLACARB2"  ,""   ,STR0026,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DA4_NREDUZ","DA4",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oTotaliz := TRFunction():New(oViagem:Cell("DTW_VIAGEM"),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilAti)
oTotaliz:SetCondition({ || TMR380Vge((cAliasQry)->DTW_FILORI,(cAliasQry)->DTW_VIAGEM,,(cAliasQry)->DTW_FILATI) })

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

Local cAtivChg := GetMV("MV_ATIVCHG") // Parametro usado para filtrar o DTW
Local cWhere   := ''
Local cSerTms  := Alltrim(Str(mv_par06))

cWhere := "%"
If cSerTms <> '4' 
	cWhere += " AND DTW_SERTMS = '"+cSerTms+"' "
EndIf	
cWhere += "%"

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DTW_FILIAL, DTW_FILORI, DTW_VIAGEM, DTQ_FILDES, DTW_DATREA, DTW_HORREA,
	       DTW_DATPRE, DTW_HORPRE, DTR_CODVEI, DA3A.DA3_PLACA PLACAVEI, DTR_CODRB1, 
	       DA3B.DA3_PLACA PLACARB1, DTR_CODRB2, DA3C.DA3_PLACA PLACARB2, DUP_CODMOT,
	       DA4_NREDUZ, DTW_FILATI
	  FROM %table:DTW% DTW
	  JOIN %table:DTQ% DTQ
	    ON DTQ_FILIAL = %xFilial:DTQ%
	    AND DTQ_FILORI = DTW_FILORI
	    AND DTQ_VIAGEM = DTW_VIAGEM
	    AND DTQ.%NotDel%
	  LEFT JOIN %table:DTR% DTR
	    ON DTR_FILIAL = %xFilial:DTR%
	    AND DTR_FILORI = DTQ_FILORI
	    AND DTR_VIAGEM = DTQ_VIAGEM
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
	    AND DUP_FILORI = DTQ_FILORI
	    AND DUP_VIAGEM = DTQ_VIAGEM
	    AND DUP_CODVEI = DTR_CODVEI
	    AND DUP.%NotDel%
	  LEFT JOIN %table:DA4% DA4
	    ON DA4_FILIAL = %xFilial:DA4%
	    AND DA4_COD = DUP_CODMOT
	    AND DA4.%NotDel%
	  WHERE DTW_FILIAL = %xFilial:DTW%
	    AND DTW_FILATI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
	    AND DTW_DATREA <= %Exp:Dtos(mv_par03)% 
	    AND DTW_HORREA <= %Exp:mv_par04%
	    AND DTW_TIPTRA = %Exp:StrZero(1,Len(DTW->DTW_TIPTRA))%
	    AND DTW_ATIVID = %Exp:cAtivChg%
	    AND DTW_STATUS = %Exp:StrZero(2,Len(DTW->DTW_STATUS))%
	    AND DTW.%NotDel% 
		%Exp:cWhere%
	ORDER BY DTW_FILIAL, DTW_FILATI, DTW_FILORI, DTW_VIAGEM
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

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTW_FILATI == cParam },{ || (cAliasQry)->DTW_FILATI })

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilAti := (cAliasQry)->DTW_FILATI
		//-- Verifica se deverá ser impresso "Não Atrasado", "Atrasados" ou "Ambos"
		If TMR380Prv((cAliasQry)->DTW_DATPRE,(cAliasQry)->DTW_HORPRE,,,3)
			oReport:Section(1):Init()
			oReport:Section(1):PrintLine()
			oReport:Section(1):Section(1):Init()
			While !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTW_FILATI == cFilAti
				cFilOri := (cAliasQry)->DTW_FILORI
				cViagem := (cAliasQry)->DTW_VIAGEM
				cCodVei := (cAliasQry)->DTR_CODVEI
				//-- Verifica se deverá ser impresso "Não Atrasado", "Atrasados" ou "Ambos"
				If TMR380Prv((cAliasQry)->DTW_DATPRE,(cAliasQry)->DTW_HORPRE,,,3)
					oReport:Section(1):Section(1):PrintLine()
					(cAliasQry)->(DbSkip())
					While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DTW_FILATI == cFilAti .And. ;
																	(cAliasQry)->DTW_FILORI == cFilOri .And. ;
																	(cAliasQry)->DTW_VIAGEM == cViagem   
						//-- Verifica se deverá ser impresso "Não Atrasado", "Atrasados" ou "Ambos"
						If TMR380Prv((cAliasQry)->DTW_DATPRE,(cAliasQry)->DTW_HORPRE,,,3)
							oReport:Section(1):Section(1):Cell("DTW_FILORI"):Hide()
							oReport:Section(1):Section(1):Cell("DTW_VIAGEM"):Hide()
							oReport:Section(1):Section(1):Cell("DTQ_FILDES"):Hide()
							oReport:Section(1):Section(1):Cell("DTW_DATREA"):Hide()
							oReport:Section(1):Section(1):Cell("DTW_HORREA"):Hide()
							oReport:Section(1):Section(1):Cell("DTW_DATPRE"):Hide()
							oReport:Section(1):Section(1):Cell("DTW_HORPRE"):Hide()
							If cCodVei == (cAliasQry)->DTR_CODVEI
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
							oReport:Section(1):Section(1):Cell("DTW_FILORI"):Show()
							oReport:Section(1):Section(1):Cell("DTW_VIAGEM"):Show()
							oReport:Section(1):Section(1):Cell("DTQ_FILDES"):Show()
							oReport:Section(1):Section(1):Cell("DTW_DATREA"):Show()
							oReport:Section(1):Section(1):Cell("DTW_HORREA"):Show()
							oReport:Section(1):Section(1):Cell("DTW_DATPRE"):Show()
							oReport:Section(1):Section(1):Cell("DTW_HORPRE"):Show()
							oReport:Section(1):Section(1):Cell("DTR_CODVEI"):Show()
							oReport:Section(1):Section(1):Cell("PLACAVEI"  ):Show()
							oReport:Section(1):Section(1):Cell("DTR_CODRB1"):Show()
							oReport:Section(1):Section(1):Cell("PLACARB1"  ):Show()
							oReport:Section(1):Section(1):Cell("DTR_CODRB2"):Show()
							oReport:Section(1):Section(1):Cell("PLACARB2"  ):Show()
						EndIf
						cCodVei := (cAliasQry)->DTR_CODVEI
						(cAliasQry)->(DbSkip())
					EndDo
				Else
					(cAliasQry)->(DbSkip())
				EndIf
			EndDo
			oReport:Section(1):Finish()
			oReport:Section(1):Section(1):Finish()
		Else
			(cAliasQry)->(DbSkip())
		EndIf
		oReport:IncMeter()
	EndDo
EndIf

TMR380Vge(,,.T.) //-- Zera a variavel controladora do totalizador da viagem

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR380Vge ³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da soma do totalizador da viagem                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Origem                                        ³±±
±±³          ³ExpC2: Viagem                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR380Vge(cFilOri,cViagem,lZera,cFilAti)

Static  cVge    := ''
Local   lRet    := .T.
Default lZera   := .F.
Default cFilAti := ''

If lZera
	cVge := ''
Else
	If cVge == cFilAti + cFilOri + cViagem
		lRet := .F.
	EndIf
	cVge := cFilAti + cFilOri + cViagem
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR380Prv ³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a data/hora prevista                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpD1: Data Prevista                                        ³±±
±±³          ³ExpC1: Hora Prevista                                        ³±±
±±³          ³ExpD2: Data Realizada                                       ³±±
±±³          ³ExpC3: Hora Realizada                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR380Prv(dDataPrev,cHoraPrev,dDataReal,cHoraReal,nRet)

Local nHora := 0
Local lRet  := .T.
Default dDataReal := CtoD('')
Default cHoraReal := ''

If nRet <> 3
	nHora := SubtHoras( dDataPrev, cHoraPrev, dDataReal, cHoraReal)
	If nHora > 0
		SomaDiaHora(@dDataPrev, @cHoraPrev, nHora)
	EndIf
EndIf

If nRet == 1
	Return dDataPrev
ElseIf nRet == 2
	Return cHoraPrev
ElseIf nRet == 3
	If mv_par05 == 1
		lRet := ( dDataPrev >= dDataBase .And. cHoraPrev >= Left(StrTran(Time(),":",""),4) )
	ElseIf mv_par05 == 2
		lRet := ( dDataPrev < dDataBase .Or. cHoraPrev < Left(StrTran(Time(),":",""),4) )		
	EndIf
	Return lRet
EndIf

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR380R3³ Autor ³ Rodrigo Gomes         ³ Data ³28/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Relacao de Veiculos a Liberar por Escala         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR380()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 								     	                             ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR380R3()

Local wnrel   := "TMSR380"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001 //"Relacao de Veiculos a Liberar por Escala"
Local cDesc2  := STR0002 //"Emite a Relacao de Veiculos a Liberar por Escala"
Local cDesc3  := STR0003 //"conforme os parametros informados"
Local Tamanho := "G" 				// P/M/G
Local nomeprog:= "TMSR380"
Local cString := "DTW" 	//'Alias utilizado na Filtragem'
Local Titulo  := STR0001 //"Relacao de Veiculos a Liberar por Escala"

Private aReturn  := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey := 0  //' Controla o cancelamento da SetPrint e SetDefault'
Private lEnd     := .F.	//'Controle de cancelamento do relatorio'
Private cPerg    := "TMR380"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Escala De ?                            ³
//³ mv_par02	 // Filial Escala Ate ?							        |
//³ mv_par03	 // Data Chegada Ate ?							        |
//³ mv_par04	 // Hora Chegada Ate ?							        |
//| mv_par05  Lista  1- Atrasado 			     				        |
//|					   2- Nao Atrasado    						        |
//|					   3- Ambos         							        |
//³ mv_par06	 // Servico de Transp. ?                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMR380SX1(cPerg) //-- Ajuste de Pergunta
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

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR380Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,)},Titulo)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR380Imp³ Autor ³Rodrigo Gomes          ³ Data ³28/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Relacao de Documentos para Embarque		        ³±±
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
Static Function TMSR380Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local na,nb,nc
Local lImpDesc   := .F.
Local lImprimir  := .F.
Local cFilDTW    := "" // Filial de Origem
Local dDataPrev  := "" // Data Prevista
Local choraPrev  := "" // Hora Prevista
Local cChavePosic:= "" // Chave de pesquisa para os Seek
Local cSeek1     := ""
Local cSeek2     := ""
Local cCodVeic   := ""
Local cPlaca     := ""
Local cCodRB     := ""
Local nViagem    := 0  // Total de Viagem
Local nTotViag   := 0  // Total Geral de Viagem
Local cAtivChg   := GetMV("MV_ATIVCHG") // Parametro usado para filtrar o DTW
Local nCod       := 0 // Numero da linha onde sera impresso o(s) os codigo(s) do Reboque(s)
Local nPlac      := 0 // Numero da linha onde sera impresso o(s) as placa(s) do Reboque(s)
Local nHora      := 0
Local cbTxt	     := Space(10)  // Variavel do Rodape
Local cbCont     := 00 // Variavel do Rodape
Local cOrder     := ""
Local cAlias     := "" // Guarda a o alias podendo ser Top ou CodBase
Local aNome      := {} // Array contendo os nomes dos Motoristas da viagem
Local cFinal     := ''

Local aVeiculo   := {} // Array contendo os veiculos do complemento de viagem
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aVeiculo --> [1][1] -- Codigo do Veiculo              ³
//³             [1][2] -- Placa do Veiculo               ³
//³                                                      ³
//³aVeiculo --> [1][3]    -- Array com o(s) Reboque(s)   ³
//³             [1][3][1] -- Codigo do Primeiro Reboque  ³
//³             [1][3][2] -- Placa do Primeiro Reboque   ³
//³             [1][3][3] -- Codigo do Segundo Reboque   ³
//³             [1][3][4] -- Placa do Segundo Reboque    ³
//³                                                      ³
//³aVeiculo --> [1][4]    -- Array com o(s) Motorista(s) ³
//³             [1][4][x] -- Motoristas do Veiculo       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aReboque   := {} // Array contendo o(s) Reboque(s)
Local cSerTms    := Alltrim(Str(mv_par06))       

DbSelectArea("DTW")
DbSetOrder(1)
DbSelectArea("DTQ")
DbSetOrder(2)
DbSelectArea("DTR")
DbSetOrder(1)
DbSelectArea("DA3")
DbSetOrder(1)
DbSelectArea("DA4")
DbSetOrder(1)
DbSelectArea("DUP")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li := 80

// Monta o cabecalho da pagina
				//                 1         2         3         4         5         6         7         8         90        100       110       120      130      140       150       160
				//       01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0006 //"                            ** CHEGADA **        * LIBERACAO *       *** VEICULO ***      ** REBOQUE 1 **      ** REBOQUE 2 **  "
Cabec2 := STR0007 //"ORIGEM VIAGEM    FILIAL    DATA        HORA     DATA        HORA     CODIGO   PLACA       CODIGO   PLACA       CODIGO   PLACA       MOTORISTA "
//         X--6-X X---6---X X--6-X 99/99/99 99:99 99/99/99 99:99 X---8--X X--7--X X---8--X X--7--X X---8--X X--7--X XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

// Estabelece o alias e guarda na variavel cAlias
cAlias := "TMP"
	
cOrder := "DTW_FILATI+DTW_FILORI+DTW_VIAGEM"
	
// Faz o filtro baseado nos parametros estabelecidos pelo usuario	
cQuery := "SELECT * FROM " + RetSQLName("DTW") + " DTW "
cQuery += "WHERE DTW_FILIAL = '" + xFilial("DTW")+ "' AND "
cQuery += "DTW_FILATI >= '" + mv_par01 + "' And DTW_FILATI <= '" + mv_par02 + "' And "
cQuery += "DTW_DATREA <= '" + Dtos(mv_par03) + "' And DTW_HORREA <= '" + mv_par04 + "' And "
cQuery += "DTW_TIPTRA = '"  + StrZero(1,Len(DTW->DTW_TIPTRA)) + "' And "
cQuery += "DTW_ATIVID = '"  + cAtivChg + "' AND "
cQuery += "DTW_STATUS = '"  + StrZero(2,Len(DTW->DTW_STATUS)) + "' And "
If cSerTms <> '4' 
	cQuery += " DTW_SERTMS = '"+cSerTms+"' And "
EndIf		
cQuery += "DTW.D_E_L_E_T_ <> '*' "	
cQuery += "Order by " + cOrder
	
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
	
// Modifica as estruturas da resultante da query
TcSetField(cAlias,"DTW_DATREA","D",8,0)
TcSetField(cAlias,"DTW_DATPRE","D",8,0)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Relatorio tanto Top quanto CDX usando a³
//³area cAlias estabelecidos no processamento          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
SetRegua(RecCount())
While !Eof()
	
	// Pega a Filial de Origem
	cFilDTW := (cAlias)->DTW_FILATI
				
	// Zera a Viagem
	nViagem := 0
	
	// Verifica se pode ou naum impreimir a descricao
	lImpDesc := .T.   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a quebra por Escala e Grava os Campos para a Impressao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (cAlias)->DTW_FILATI == cFilDTW  
		
		IncRegua()
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0009 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf
		
		// Variaveis para o filtro entre data e hora
		dDataPrev  := (cAlias)->DTW_DATPRE 
		cHoraPrev  := (cAlias)->DTW_HORPRE
		nHora      := SubtHoras( dDataPrev, cHoraPrev, (cAlias)->DTW_DATREA, (cAlias)->DTW_HORREA )
		
		If nHora > 0
			SomaDiaHora(@dDataPrev, @cHoraPrev, nHora)
		EndIf
		
		// Chave utilizada para posicionamento de arquivos (Filial + Filial de Origem + Viagem)
		cChavePosic := xFilial("DTW") + (cAlias)->DTW_FILORI + (cAlias)->DTW_VIAGEM
		
		// Atualiza variaveis para uma nova viagem
		lImprimir   := .F.
		aVeiculo    := {}
		nCod        := 71
		nPlac       := 80
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica quais sao os veiculos que serao processados ou nao,  ³
		//³neste primeiro If verifica os "Nao Atrasados", ou seja, devera³
		//³ser processado apenas os veiculo que nao estiverem atrasados  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par05 == 1
			
			// Retorna True caso a Data Prevista seja maior ou igual a Data Base
			// e a Hora Prevista seja maior ou igual a hora atual, caso contrario retorna False
			lImprimir := ( dDataPrev >= dDataBase .And. cHoraPrev >= Time() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica quais sao os veiculos que serao processados ou nao, ³
			//³neste primeiro If verifica os "Atrasados", ou seja, sera     |
			//³processados apenas os veiculos que estiverem atrasados       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf mv_par05 == 2
			
			// Retorna True caso a Data Prevista seja menor que a Data Base
			// ou a Hora Prevista seja menor que a hora atual, caso contrario retorna False
			lImprimir := ( dDataPrev < dDataBase .Or. cHoraPrev < Time() )
		Else
			// Imprime todos os Registros
			lImprimir := .T.
		EndIf
		
	  	If lImprimir        
			If !TMR380Vge((cAlias)->DTW_FILORI ,(cAlias)->DTW_VIAGEM,,(cAlias)->DTW_FILATI)		
				(cAlias)->(dbSkip())	
				Loop		
			EndIf
		EndIf	

		If lImprimir
			
			If li > 59
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
			
			If lImpDesc
			  // Posiciona no arquivo SM0 para obter a descricao da Escala
				SM0->(MsSeek(SM0->M0_CODIGO + cFilDTW, .T.))
			
				// Atribui a Descricao da Escala
				@ li, 000 PSay STR0010  + cFilDTW + " - " +  SM0->M0_FILIAL //"ESCALA: "
				li += 2
				lImpDesc := .F.
			EndIf
			
			// Posiciona no DTR para pegar o veiculo da viagem
			If DTR->(MsSeek (cSeek1 := cChavePosic ))
				
				// Enquanto o registro estiver na mesma filial, Filial de origem e numero da viagem
				// Este While pega todos os veiculos da viagem
				While DTR->(!Eof() .And. xFilial("DTR") + DTR->DTR_FILORI + DTR->DTR_VIAGEM == cSeek1 )
					
					// Zera o Array do nome dos Motorista(s) e o(s) Reboque(s)
					aNome	   := {}
					aReboque := {}
					
					// Posiciona no DA3 para pegar o codigo do veiculo e a placa
					If DA3->(MsSeek(xFilial("DA3") + DTR->DTR_CODVEI ))
						
						// Pega o Codigo do Veiculo e a Placa do mesmo
						cCodVeic := DA3->DA3_COD
						cPlaca   := DA3->DA3_PLACA
						
						// Posiciona no DUP para pegar o codigo do Motorista
						If DUP->(MsSeek (cSeek2 := cChavePosic + DTR->DTR_ITEM ))
							
							// Enquanto o registro estiver na mesma Filial, Filial de origem e numero da viagem e mesmo item
							While DUP->(!Eof() .And. xFilial("DUP") + DUP->DUP_FILORI + DUP->DUP_VIAGEM + ;
								DUP->DUP_ITEDTR == cSeek2 )
								
								// Posicionamento do arquivo DA4 para obter o nome do motorista atraves do Codigo do Motorista
								If DA4->(MsSeek(xFilial("DA4") + DUP->DUP_CODMOT  ))
									
									// Adiciona nesse Array todos os motoristas do veiculo
									AADD(aNome, DA4->DA4_NREDUZ)
								EndIf
								DUP->(dbSkip())
							EndDo
						EndIf
						
						// Este for pega o(s) Reboque(s) do veiculo
						For nA := 1 To 2
							cCodRB := Iif(nA == 1, DTR->DTR_CODRB1, DTR->DTR_CODRB2)
							If !Empty(cCodRB) .And. DA3->(MsSeek(xFilial("DA3") + cCodRB ))
								Aadd(aReboque, DA3->DA3_COD)
								Aadd(aReboque, DA3->DA3_PLACA)
							EndIf
						Next nA
						
						// Preenche o Array que sera utilizado para impressao
						AADD(aVeiculo, Array(4))
						aVeiculo[Len(aVeiculo), 1] := cCodVeic
						aVeiculo[Len(aVeiculo), 2] := cPlaca
						aVeiculo[Len(aVeiculo), 3] := aReboque
						aVeiculo[Len(aVeiculo), 4] := aNome
					EndIf
					DTR->(dbSkip())
				EndDo
			EndIf
			
			// Posiciona no DTQ para pegar a Filial de Destino
			If DTQ->(MsSeek (cChavePosic ))
				cFinal := DTQ->DTQ_FILDES + "-" + Padr(Tabela("M1",DTQ->DTQ_FILDES,.F.),3)
			EndIf
			
			// ******* Impressao dos Campos ******* \\
			@ li, 000 PSay (cAlias)->DTW_FILORI + "-" + Tabela("M1",(cAlias)->DTW_FILORI,.F.)
			@ li, 007 PSay (cAlias)->DTW_VIAGEM
			@ li, 017 PSay cFinal
			@ li, 027 PSay (cAlias)->DTW_DATREA
			@ li, 039 PSay Transform((cAlias)->DTW_HORREA, PesqPict("DTW", "DTW_HORREA"))
			@ li, 048 PSay dDataPrev
			@ li, 060 PSay Transform(cHoraPrev, PesqPict("DTW", "DTW_HORREA"))
			
		
			// Esta Rotina imprime os Veiculo(s), Motorista(s) e Reboque(s)
			For nA := 1 To Len(aVeiculo)
				If nA > 1
					nCod  := 76
					nPlac := 85
					li++
				EndIf
				// Imprime  o Codigo do Veiculo
				@ Li, 69 PSay aVeiculo[nA][1]
				// Imprime a Placa do Veiculo
				@ Li, 78 PSay aVeiculo[nA][2]
				
				// Imprime todos os Reboque(s) do veiculo, caso tenha
				nCod  := 90
				nPlac := 99
				For nB := 1 To Len(aVeiculo[nA][3])
					@ Li, nCod  PSay aVeiculo[nA][3][nB]
					@ Li, nPlac PSay aVeiculo[nA][3][nB += 1]
					nCod  := nCod + 21
					nPlac := nPlac + 21
				Next nB
				
				// Imprime todos o(s) Motorista(s) do Veiculo
				For nC := 1 To Len(aVeiculo[nA][4])
					// Caso o Array tenha mais de um Motorista pula uma linha e continua imprimindo
					If nC > 1
						li++
					EndIf
					// Imprime o Motorista
					@ Li, 132 PSay aVeiculo[nA][4][nC]
				Next nC
			Next nA
			li++
			
		Else
			(cAlias)->(dbSkip())
		EndIf
		
		(cAlias)->(dbSkip())
		
		nViagem  += 1 // Total de Viagem
		nTotViag += 1 // Total Geral da Viagem
		
	EndDo
	
	If lImprimir
		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		li ++
		@ li, 000 PSay STR0011 //"TOTAL DE VIAGEM(S) ===> "
		@ li, 030 PSay Transform( nViagem , "999999")
		li += 2
	EndIf
	
EndDo

If Li != 80
	
	// ******** Impressao do Total Geral da Viagem ******** \\
	If lImprimir
		
		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			li ++ // Pula uma linha
			@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			li += 2
		EndIf
		
		li--
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++
		@ li, 000 PSay STR0012 //"TOTAL GERAL DE VIAGEM(S) ===> "
		@ li, 030 PSay Transform( nTotViag, "999999")
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li += 2
		roda(CbCont,cbtxt,Tamanho) // Chama a funcao que gera o rodape
	EndIf
	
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
//³ Apaga arquivos tempor rios e os indeices		                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "DTW" )
RetIndex("DTW" )
DbSelectArea( "DTQ" )
RetIndex("DTQ" )
DbSelectArea( "DTR" )
RetIndex("DTR" )
DbSelectArea( "DA3" )
RetIndex("DA3" )
DbSelectArea( "DA4" )
RetIndex("DA4" )
DbSelectArea( "DUP" )
RetIndex("DUP" )

// Fecha area de trabalho
DbSelectArea( cAlias )
DbCloseArea()

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR380SX1 ³ Autor ³ Eduardo de Souza      ³ Data ³ 18/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajuste de perguntas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR380                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR380SX1(cPerg)

If SX1->(MsSeek("TMR38004"))
	RecLock("SX1",.F.)
	SX1->X1_PICTURE := "@R 99:99"
	MsUnlock("SX1")
EndIf

PutSx1( cPerg,"06","Servico de Transp. ?","¿Servicio de Transp. ?","Transp.Service ?","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Coleta","Recol.","Pickup","","Transporte","Transporte","Transport ","Entrega","Entrega","Delivery","Todos","Todos","All")
PutSx1Help("P."+cPerg+"06.",{"Selecione o tipo de Transporte a ser","utilizado."},{"Select a Transp.Service to be","used."} ,{"Seleccione el Servicio de Transp que se","utilizará."})

Return
