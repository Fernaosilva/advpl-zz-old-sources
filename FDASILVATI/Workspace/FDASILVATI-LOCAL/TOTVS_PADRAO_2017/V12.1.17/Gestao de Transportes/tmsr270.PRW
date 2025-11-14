#INCLUDE "TMSR270.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR270  ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relacao de motoristas (telerisco).				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR270()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR270R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR270                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}
Local aAreaSM0  := SM0->(GetArea())
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local lTercRbq    := DTR->(ColumnPos("DTR_CODRB3")) > 0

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
oReport:= TReport():New("TMSR270",STR0012,"TMR270", {|oReport| ReportPrint(oReport,cAliasQry)},STR0013) // STR0012 "Relacao Contabil de CTRCs nao Entregues" ### "Este programa ira emitir a relacao de CTRCs nao entregues de acordo com os parametros escolhidos pelo usuario"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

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
Aadd( aOrdem, STR0014 ) // "Fil.Origem + Fil.Docto + Documento + Serie"

oFilDoc:= TRSection():New(oReport,STR0015,{"DT6"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oFilDoc:SetTotalInLine(.F.)
oFilDoc:SetTotalText(STR0026) //-- "Total Origem"
TRCell():New(oFilDoc,"DT6_FILDOC","DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilDoc,"DES.FILIAL",""   ,STR0016   ,/*Picture*/,15/*Tamanho*/,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDOC,"M0_FILIAL") } )

oDocto:= TRSection():New(oFilDoc,STR0017,{"DT6","DTW","DUD","DTY","DTR","SA1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDocto:SetTotalInLine(.F.)
TRCell():New(oDocto,"DT6_DOC"   ,"DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_FILDES","DT6",STR0023   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_DATEMI","DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_PRZENT","DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DTW_DATREA","DTW",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUD_FILMAN","DUD",STR0021   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DUD_MANIFE","DUD",STR0022   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If lDTX_SERMAN
	TRCell():New(oDocto,"DUD_SERMAN","DUD",/*cTitle*/ ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
EndIf
TRCell():New(oDocto,"DT6_VALTOT","DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DTY_NUMCTC","DTY",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DTR_CODVEI","DTR",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"PLACAVEI"  ,""   ,STR0018   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DTR_CODRB1","DTR",STR0024   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"PLACARB1"  ,""   ,STR0018   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DTR_CODRB2","DTR",STR0025   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"PLACARB2"  ,""   ,STR0018   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
If lTercRbq
	TRCell():New(oDocto,"DTR_CODRB3","DTR",STR0027   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
	TRCell():New(oDocto,"PLACARB3"  ,""   ,STR0018   ,/*Picture*/,TamSx3("DA3_PLACA")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
EndIf
TRCell():New(oDocto,"DT6_PESO"  ,"DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto,"DT6_VALFRE","DT6",STR0019   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/, {|| (cAliasQry)->DTY_VALFRE*((cAliasQry)->DT6_PESO/(cAliasQry)->DTY_PESO) })
TRCell():New(oDocto,"A1_NREDUZ" ,"SA1",STR0020   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oDocto:Cell("DT6_VALTOT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilDoc)
TRFunction():New(oDocto:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilDoc)
TRFunction():New(oDocto:Cell("DT6_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFilDoc)

RestArea( aAreaSM0 )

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

Local cAtivChg  := PadR(GetMv('MV_ATIVCHG'),Len(DTW->DTW_ATIVID))
Local cStat5    := StrZero(5,Len(DT6->DT6_STATUS))//Chega Final
Local cStat6    := StrZero(6,Len(DT6->DT6_STATUS))//Indicado para coleta
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local lTercRbq    := DTR->(ColumnPos("DTR_CODRB3")) > 0

Local cCodRb3 := ''
Local cPlacaRb3 := ''

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

If lTercRbq
	cCodRb3 := "%DTR_CODRB3%"
	cPlacaRb3 := "%DA3D.DA3_PLACA PLACARB3%"
EndIf
//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	
If lDTX_SERMAN
	BeginSql Alias cAliasQry
	SELECT DT6_FILDOC,DT6_DOC,DT6_SERIE,DT6_FILDES,DT6_DATEMI,DT6_PRZENT,DUD_FILMAN,DUD_MANIFE,
	       A1_NREDUZ,DT6_VALTOT,DTY_NUMCTC,DTY_VALFRE,DTY_PESO,DTR_CODVEI,DTR_CODRB1,DTR_CODRB2,
	       DT6_PESO,DTW_DATREA, DT6_FILIAL, DA3A.DA3_PLACA PLACAVEI, DA3B.DA3_PLACA PLACARB1,
			 DA3C.DA3_PLACA PLACARB2	,DUD_SERMAN, %Exp:cCodRb3%, %Exp:cPlacaRb3% 
			
	   FROM %table:DT6% DT6 
	   JOIN %table:DUD% DUD 
	      ON DUD_FILIAL = %xFilial:DUD%
	      AND DUD_FILDOC = DT6_FILDOC 
	      AND DUD_DOC = DT6_DOC 
	      AND DUD_SERIE = DT6_SERIE 
	      AND DUD_FILORI = DT6_FILVGA 
	      AND DUD_VIAGEM = DT6_NUMVGA 
	      AND DUD.%NotDel%
	   LEFT JOIN %table:DTY% DTY 
	      ON DTY_FILIAL = %xFilial:DTY%
	      AND DTY_FILORI = DT6_FILVGA 
	      AND DTY_VIAGEM = DT6_NUMVGA 
	      AND DTY.%NotDel%
	   JOIN %table:DTR% DTR 
	      ON DTR_FILIAL = %xFilial:DTR%
	      AND DTR_FILORI = DT6_FILVGA 
	      AND DTR_VIAGEM = DT6_NUMVGA 
	      AND DTR.%NotDel%
	   LEFT JOIN %table:DA3% DA3A 
	      ON  DA3A.DA3_FILIAL = %xFilial:DA3%
	      AND DA3A.DA3_COD = DTR_CODVEI
			AND DA3A.%NotDel%	      
	   LEFT JOIN %table:DA3% DA3B 
	      ON  DA3B.DA3_FILIAL = %xFilial:DA3%
	      AND DA3B.DA3_COD = DTR_CODRB1
			AND DA3B.%NotDel%	      
	   LEFT JOIN %table:DA3% DA3C
	      ON  DA3C.DA3_FILIAL = %xFilial:DA3%
	      AND DA3C.DA3_COD = DTR_CODRB2
			AND DA3C.%NotDel%	      
		LEFT JOIN %table:DA3% DA3D
			ON DA3D.DA3_FILIAL = %xFilial:DA3%
			AND DA3D.DA3_COD = %Exp:cCodRb3%
		    AND DA3D.%NotDel%       
	   JOIN %table:SA1% SA1 
	      ON A1_FILIAL = %xFilial:SA1%
	      AND A1_COD = DT6_CLIDES 
	      AND A1_LOJA = DT6_LOJDES 
	      AND SA1.%NotDel%
	   LEFT JOIN %table:DTW% DTW 
	      ON DTW_FILIAL = %xFilial:DTW%
	      AND DTW_FILORI = DT6_FILVGA 
	      AND DTW_VIAGEM = DT6_NUMVGA 
			AND DTW_ATIVID = %Exp:cAtivChg%
			AND DTW_FILATI = %Exp:cFilAnt%
	      AND DTW.%NotDel%
	   WHERE DT6_FILIAL = %xFilial:DT6%
	      AND DT6_FILDOC BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
	      AND DT6_FILDES BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	      AND DT6_DATEMI BETWEEN %Exp:Dtos(mv_par05)% AND %Exp:Dtos(mv_par06)%
	      AND DT6_ULTEMB <= %Exp:Dtos(mv_par07)%
	      AND DT6_DOCTMS = %Exp:StrZero(2,Len(DT6->DT6_SERTMS))%
	      AND (DT6_STATUS = %Exp:cStat5% OR DT6_STATUS = %Exp:cStat6% )
	      AND (DT6_DATENT = %Exp:Space(Len(Dtos(DT6->DT6_DATENT)))% OR DT6_DATENT > %Exp:Dtos(mv_par08)% ) 
	      AND DT6.%NotDel%
	ORDER BY DT6_FILIAL, DT6_FILDOC,DT6_DOC,DT6_SERIE
EndSql
Else
	BeginSql Alias cAliasQry
	 SELECT DT6_FILDOC,DT6_DOC,DT6_SERIE,DT6_FILDES,DT6_DATEMI,DT6_PRZENT,DUD_FILMAN,DUD_MANIFE,
		       A1_NREDUZ,DT6_VALTOT,DTY_NUMCTC,DTY_VALFRE,DTY_PESO,DTR_CODVEI,DTR_CODRB1,DTR_CODRB2,
		       DT6_PESO,DTW_DATREA, DT6_FILIAL, DA3A.DA3_PLACA PLACAVEI, DA3B.DA3_PLACA PLACARB1,
				 DA3C.DA3_PLACA PLACARB2	
				
		   FROM %table:DT6% DT6 
		   JOIN %table:DUD% DUD 
		      ON DUD_FILIAL = %xFilial:DUD%
		      AND DUD_FILDOC = DT6_FILDOC 
		      AND DUD_DOC = DT6_DOC 
		      AND DUD_SERIE = DT6_SERIE 
		      AND DUD_FILORI = DT6_FILVGA 
		      AND DUD_VIAGEM = DT6_NUMVGA 
		      AND DUD.%NotDel%
		   LEFT JOIN %table:DTY% DTY 
		      ON DTY_FILIAL = %xFilial:DTY%
		      AND DTY_FILORI = DT6_FILVGA 
		      AND DTY_VIAGEM = DT6_NUMVGA 
		      AND DTY.%NotDel%
		   JOIN %table:DTR% DTR 
		      ON DTR_FILIAL = %xFilial:DTR%
		      AND DTR_FILORI = DT6_FILVGA 
		      AND DTR_VIAGEM = DT6_NUMVGA 
		      AND DTR.%NotDel%
		   LEFT JOIN %table:DA3% DA3A 
		      ON  DA3A.DA3_FILIAL = %xFilial:DA3%
		      AND DA3A.DA3_COD = DTR_CODVEI
				AND DA3A.%NotDel%	      
		   LEFT JOIN %table:DA3% DA3B 
		      ON  DA3B.DA3_FILIAL = %xFilial:DA3%
		      AND DA3B.DA3_COD = DTR_CODRB1
				AND DA3B.%NotDel%	      
		   LEFT JOIN %table:DA3% DA3C
		      ON  DA3C.DA3_FILIAL = %xFilial:DA3%
		      AND DA3C.DA3_COD = DTR_CODRB2
				AND DA3C.%NotDel%	      
		   JOIN %table:SA1% SA1 
		      ON A1_FILIAL = %xFilial:SA1%
		      AND A1_COD = DT6_CLIDES 
		      AND A1_LOJA = DT6_LOJDES 
		      AND SA1.%NotDel%
		   LEFT JOIN %table:DTW% DTW 
		      ON DTW_FILIAL = %xFilial:DTW%
		      AND DTW_FILORI = DT6_FILVGA 
		      AND DTW_VIAGEM = DT6_NUMVGA 
				AND DTW_ATIVID = %Exp:cAtivChg%
				AND DTW_FILATI = %Exp:cFilAnt%
		      AND DTW.%NotDel%
		   WHERE DT6_FILIAL = %xFilial:DT6%
		      AND DT6_FILDOC BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
		      AND DT6_FILDES BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		      AND DT6_DATEMI BETWEEN %Exp:Dtos(mv_par05)% AND %Exp:Dtos(mv_par06)%
		      AND DT6_ULTEMB <= %Exp:Dtos(mv_par07)%
		      AND DT6_DOCTMS = %Exp:StrZero(2,Len(DT6->DT6_SERTMS))%
		      AND (DT6_STATUS = %Exp:cStat5% OR DT6_STATUS = %Exp:cStat6% )
		      AND (DT6_DATENT = %Exp:Space(Len(Dtos(DT6->DT6_DATENT)))% OR DT6_DATENT > %Exp:Dtos(mv_par08)% ) 
		      AND DT6.%NotDel%
		ORDER BY DT6_FILIAL, DT6_FILDOC,DT6_DOC,DT6_SERIE
	EndSql
EndIf
 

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

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DT6_FILDOC == cParam  }, {|| (cAliasQry)->DT6_FILDOC } )

oReport:Section(1):Print()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR270R3 ³ Autor ³ Henry Fila            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao Contabil de CTRCs nao Entregues                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR270R3()

Local Titulo  := STR0001   //"Relacao Contabil de CTRCs nao Entregues"
Local cDesc1  := STR0002   //"Este programa ira emitir a relacao de CTRCs nao"
Local cDesc2  := STR0003    //"entregues de acordo com os parametros escolhidos"
Local cDesc3  := STR0004   //"pelo usuario"

Local cString := "DT6"  // Alias utilizado na Filtragem
Local lDic    := .F. // Habilita/Desabilita Dicionario
Local lComp   := .T. // Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro := .T. // Habilita/Desabilita o Filtro
Local wnrel   := "TMSR270"  // Nome do Arquivo utilizado no Spool
Local nomeprog:= "TMSR270"  // nome do programa

Private Tamanho := "G" // P/M/G
Private Limite  := 220 // 80/132/220
Private cPerg   := "TMR270"  // Pergunta do Relatorio
Private aReturn := {STR0005, 1,STR0006, 1, 2, 1, "",1 }   //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,,lComp,Tamanho,lFiltro)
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

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)
	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Henry Fila            ³ Data ³24.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpDet(lEnd,wnrel,cString,nomeprog,Titulo)

Local cQuery    := "" 
Local cCabec1   := STR0009 //"CTRC       DESTINO    EMISSAO  PRZ.ENTREGA  CHEGADA    MANIFESTO         VALOR     CONTRATO  VEICULO            1o.REBOQUE         2o.REBOQUE              PESO          VALOR    DESTINATARIO"
Local cCabec2   := STR0010 //"                                                                         FRETE                                                                                      CONTRATADO                "
Local cIndDT6   := ""             
Local cKeyDT6   := ""
Local cCondDT6  := ""
Local cAliasDT6 := "DT6"
Local cAliasDTY := "DTY"
Local cAliasDTR := "DTR"
Local cAliasDUD := "DUD"
Local cAliasSA1 := "SA1"
Local cAliasDTW := "DTW"
Local cFilCtrl  := " "
Local cNomeFil  := " "
Local lQuery    := .F.
Local lSkip     := .F.
Local cStat5    := StrZero(5,Len(DT6->DT6_STATUS))//Chega Final
Local cStat6    := StrZero(6,Len(DT6->DT6_STATUS))//Indicado para coleta
Local li        := 100 // Contador de Linhas
Local nIndDT6   := 0
Local nTotPeso  := 0   
Local nTotCtc   := 0
Local nTotValor := 0 
Local nRecSM0   := SM0->(Recno())
Local cAtivChg  := PadR(GetMv('MV_ATIVCHG'),Len(DTW->DTW_ATIVID))
Local lTercRbq  := DTR->(ColumnPos("DTR_CODRB3")) > 0

dbSelectArea(cString)
dbSetOrder(1)

If TcSrvType() != "AS/400"	

	lQuery    := .T.

	cAliasDT6 := GetNextAlias()
	cAliasDTY := cAliasDT6
	cAliasDTR := cAliasDT6
	cAliasDUD := cAliasDT6
	cAliasSA1 := cAliasDT6
	cAliasDTW := cAliasDT6
	cQuery    := "SELECT DT6_FILDOC,DT6_DOC,DT6_SERIE,DT6_FILDES,DT6_DATEMI,DT6_PRZENT,DUD_FILMAN, DUD_MANIFE,A1_NREDUZ, "
	cQuery    += "DT6_VALTOT,DTY_NUMCTC,DTY_VALFRE,DTY_PESO, "
	cQuery    += "DTR_CODVEI,DTR_CODRB1,DTR_CODRB2,DT6_PESO, DTW_DATREA "
	If lTercRbq
		cQuery    += ",DTR_CODRB3"
	EndIf
	cQuery    += " FROM " + RetSqlName("DT6")+ " DT6 "
	cQuery    += " JOIN " + RetSqlName("DUD")+ " DUD ON "

	cQuery    += "DUD_FILIAL     = '" + xFilial("DUD") + "' AND "
	cQuery    += "DUD_FILDOC     = DT6_FILDOC AND "		
	cQuery    += "DUD_DOC        = DT6_DOC    AND "				
	cQuery    += "DUD_SERIE      = DT6_SERIE  AND "						
	cQuery    += "DUD_FILORI     = DT6_FILVGA AND "
	cQuery    += "DUD_VIAGEM     = DT6_NUMVGA AND "
	cQuery    += "DUD.D_E_L_E_T_ = ' ' "
		
	cQuery    += " LEFT JOIN " + RetSqlName("DTY")+ " DTY ON " // caso tenha contrato de carreteiro traz o contrato e o valor
	cQuery    += "DTY_FILIAL     = '" + xFilial("DTY") + "' AND "
	cQuery    += "DTY_FILORI     = DT6_FILVGA AND "
	cQuery    += "DTY_VIAGEM     = DT6_NUMVGA AND "
	cQuery    += "DTY.D_E_L_E_T_ = ' ' " 
		
	cQuery    += " JOIN " + RetSqlName("DTR")+ " DTR ON "
		
	cQuery    += "DTR_FILIAL = '"+xFilial("DTR")+"' AND "
	cQuery    += "DTR_FILORI = DT6_FILVGA AND "
	cQuery    += "DTR_VIAGEM = DT6_NUMVGA AND "
	cQuery    += "DTR.D_E_L_E_T_ = ' ' "

	cQuery    += " JOIN " + RetSqlName("SA1")+ " SA1 ON " //pegar o nome reduzido do destinatario
		
	cQuery    += "A1_FILIAL = '"+xFilial("SA1")+"' AND "
	cQuery    += "A1_COD    = DT6_CLIDES AND "
	cQuery    += "A1_LOJA   = DT6_LOJDES AND "
	cQuery    += "SA1.D_E_L_E_T_ = ' ' "

	cQuery    += " LEFT JOIN " + RetSqlName("DTW")+ " DTW ON "  //se tiver sido feita a entrada do veiculo da viagem traz a data de chegada
		
	cQuery    += "DTW_FILIAL = '"+xFilial("DTW")+"' AND "
	cQuery    += "DTW_FILORI = DT6_FILVGA AND "
	cQuery    += "DTW_VIAGEM = DT6_NUMVGA AND "
	cQuery    += "DTW_ATIVID = '" + cAtivChg + "' AND "
	cQuery    += "DTW_FILATI = '" + cFilAnt  + "' AND "
	cQuery    += "DTW.D_E_L_E_T_ = ' ' "

	cQuery    += " WHERE "
	cQuery    += "DT6_FILIAL = '"+xFilial("DT6")+"' AND "
	cQuery    += "DT6_FILDOC >= '"+mv_par01+"' AND DT6_FILDOC <= '"+mv_par02+"' AND "
	cQuery    += "DT6_FILDES >= '"+mv_par03+"' AND DT6_FILDES <= '"+mv_par04+"' AND "
	cQuery    += "DT6_DATEMI >= '"+Dtos(mv_par05)+"' AND DT6_DATEMI <= '"+Dtos(mv_par06)+"' AND "
	cQuery    += "DT6_ULTEMB <= '"+Dtos(mv_par07)+"' AND "
	cQuery    += "DT6_DOCTMS = '2' AND "
	cQuery    += "(DT6_STATUS = '" + cStat5+"' OR DT6_STATUS = '" + cStat6+"') AND "
	cQuery    += "(DT6_DATENT = '"+Space(Len(Dtos(DT6->DT6_DATENT)))+"' OR DT6_DATENT > '"+Dtos(mv_par08)+"') AND "
	cQuery    += "DT6.D_E_L_E_T_ = ' ' "

	cQuery    += " ORDER BY DT6_FILDOC,DT6_DOC,DT6_SERIE"

	cQuery := ChangeQuery(cQuery)

	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDT6,.F.,.T.)		

	TCSetField(cAliasDT6,"DT6_DATEMI","D",TamSx3("DT6_DATEMI")[1],TamSx3("DT6_DATEMI")[2])
	TCSetField(cAliasDT6,"DT6_ULTEMB","D",TamSx3("DT6_DATEMI")[1],TamSx3("DT6_DATEMI")[2])
	TCSetField(cAliasDT6,"DTW_DATREA","D",TamSx3("DT6_DATEMI")[1],TamSx3("DT6_DATEMI")[2])
	TCSetField(cAliasDT6,"DT6_DATENT","D",TamSx3("DT6_DATEMI")[1],TamSx3("DT6_DATEMI")[2])
	TCSetField(cAliasDT6,"DT6_PRZENT","D",TamSx3("DT6_DATEMI")[1],TamSx3("DT6_DATEMI")[2])
		
Else
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria indregua no DT6                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DT6")
	dbSetOrder(1)  
	cKeyDT6 := "DT6_FILDOC+DT6_DOC+DT6_SERIE"
	cIndDT6 := CriaTrab(NIL,.F.)

	cCondDT6 += 'DT6_FILIAL == "'+xFilial("DT6")+'" .And.'
	cCondDT6 += 'DT6_FILDOC >= "'+mv_par01+'" .And. DT6_FILDOC <= "'+mv_par02+'" .And. '
	cCondDT6 += 'DT6_FILDES >= "'+mv_par03+'" .And. DT6_FILDES <= "'+mv_par04+'" .And. '
	cCondDT6 += 'Dtos(DT6_DATEMI) >= "'+Dtos(mv_par05)+'" .And. Dtos(DT6_DATEMI) <= "'+Dtos(mv_par06)+'" .And. '
	cCondDT6 += 'Dtos(DT6_ULTEMB) <= "'+Dtos(mv_par07)+'" .And. ' 		
	cCondDT6 += 'DT6_DOCTMS == "2" .And. '
	cCondDT6 += '(DT6_STATUS == "'+cStat5+'" .Or. DT6_STATUS == "'+cStat6+'") .And. '
	cCondDT6 += '(Dtos(DT6_DATENT) == "'+Space(Len(Dtos(DT6->DT6_DATENT)))+'" .Or. Dtos(DT6_DATENT) > "'+Dtos(mv_par08)+'")'
			
	IndRegua("DT6",cIndDT6,cKeyDT6,,cCondDT6) //"Selecionando Registros ..."
		
	nIndDT6 := RetIndex("DT6")
	dbSetIndex(cIndDT6+OrdBagExT())
	dbSetOrder(nIndDT6+1)
	dbGotop()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do relatorio                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//           1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//CTRC       DESTINO    EMISSAO  PRZ.ENTREGA  CHEGADA    MANIFESTO         VALOR     CONTRATO  VEICULO            1o.REBOQUE         2o.Reboque              PESO          VALOR    DESTINATARIO
//                                                                         FRETE                                                                                      CONTRATADO
// XXXXXX-XXX  XX-XXX   XX/XX/XX   XX/XX/XX    XX/XX/XX   XXXXXX    99,999,999.99     XXXXXX    XXXXXXXX-XXXXXXXX  XXXXXXXX-XXXXXXXX  XXXXXXXX-XXXXXXXX  99,999.99  99,999,999.99

dbSelectArea(cAliasDT6)

While	(cAliasDT6)->(!Eof())

	lSkip := .F.

	If lEnd
		@ Prow()+1,001 PSAY STR0011 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If ( li > 58 )
		li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		li++
	Endif
	
	cFilCtrl := (cAliasDT6)->DT6_FILDOC
	
	If SM0->(MsSeek(SM0->M0_CODIGO+cFilCtrl))
		cNomeFil := SM0->M0_FILIAL
	Endif	
	
	@ li,003 PSAY STR0007 //"Filial Origem :"
	@ li,019 PSAY cFilCtrl+"-"+cNomeFil

	li++

	nTotPeso  := 0   
	nTotCtc   := 0
	nTotValor := 0

	While (cAliasDT6)->(!Eof()) .And. (cAliasDT6)->DT6_FILDOC == cFilCtrl

		If !lQuery
			(cAliasDTR)->(dbsetOrder(1))
			(cAliasDTR)->(MsSeek(xFilial("DTR")+(cAliasDT6)->DT6_FILVGA+(cAliasDT6)->DT6_NUMVGA))
		
			(cAliasDUD)->(dbsetOrder(1))
			(cAliasDUD)->(MsSeek(xFilial("DUD")+(cAliasDT6)->DT6_FILDOC+(cAliasDT6)->DT6_DOC+(cAliasDT6)->DT6_SERIE+(cAliasDT6)->DT6_FILVGA+(cAliasDT6)->DT6_NUMVGA))

			(cAliasDTY)->(dbsetOrder(2))
			(cAliasDTY)->(MsSeek(xFilial("DTY")+(cAliasDT6)->DT6_FILVGA+(cAliasDT6)->DT6_NUMVGA))

			(cAliasSA1)->(dbsetOrder(1))
			(cAliasSA1)->(MsSeek(xFilial("SA1")+(cAliasDT6)->DT6_CLIDES+(cAliasDT6)->DT6_LOJDES))

			(cAliasSA1)->(dbsetOrder(1))
			(cAliasSA1)->(MsSeek(xFilial("SA1")+(cAliasDT6)->DT6_CLIDES+(cAliasDT6)->DT6_LOJDES))

			(cAliasDTW)->(dbsetOrder(7))
			(cAliasDTW)->(MsSeek(xFilial("DTW")+(cAliasDT6)->DT6_FILVGA+(cAliasDT6)->DT6_NUMVGA+cAtivChg))

		Endif

		If ( li > 58 )
			li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			li++
		Endif

		@ li,000 PSAY (cAliasDT6)->DT6_DOC+"-"+(cAliasDT6)->DT6_SERIE
		@ li,014 PSAY (cAliasDT6)->DT6_FILDES+"-"+Padr(Tabela("M1",(cAliasDT6)->DT6_FILDES,.F.),3)
		@ li,021 PSAY (cAliasDT6)->DT6_DATEMI
		@ li,032 PSAY (cAliasDT6)->DT6_PRZENT
		@ li,043 PSAY (cAliasDTW)->DTW_DATREA
		@ li,055 PSAY (cAliasDUD)->DUD_MANIFE
		@ li,064 PSAY (cAliasDT6)->DT6_VALTOT Picture "@E 99,999,999.99"
		@ li,082 PSAY (cAliasDTY)->DTY_NUMCTC
		@ li,093 PSAY (cAliasDTR)->DTR_CODVEI+"-"+ Posicione("DA3",1,xFilial("DA3")+(cAliasDTR)->DTR_CODVEI,"DA3_PLACA")
		@ li,112 PSAY (cAliasDTR)->DTR_CODRB1+"-"+ Posicione("DA3",1,xFilial("DA3")+(cAliasDTR)->DTR_CODRB1,"DA3_PLACA")
		@ li,131 PSAY (cAliasDTR)->DTR_CODRB2+"-"+ Posicione("DA3",1,xFilial("DA3")+(cAliasDTR)->DTR_CODRB2,"DA3_PLACA")
		If lTercRbq
			@ li,141 PSAY (cAliasDTR)->DTR_CODRB3+"-"+ Posicione("DA3",1,xFilial("DA3")+(cAliasDTR)->DTR_CODRB3,"DA3_PLACA") 
		EndIf
		@ li,150 PSAY (cAliasDT6)->DT6_PESO Picture "@E 99,999.99"                 
		@ li,161 PSAY (cAliasSA1)->A1_NREDUZ
		If !Empty((cAliasDTY)->DTY_NUMCTC)
			@ li,178 PSAY (cAliasDTY)->DTY_VALFRE*((cAliasDT6)->DT6_PESO/(cAliasDTY)->DTY_PESO) Picture "@E 99,999,999.99"
		Endif	
		li++

		nTotValor += (cAliasDT6)->DT6_VALTOT
		nTotPeso  += (cAliasDT6)->DT6_PESO                                                 		
		nTotCtc   += (cAliasDTY)->DTY_VALFRE*((cAliasDT6)->DT6_PESO/(cAliasDTY)->DTY_PESO)

		(cAliasDT6)->(dbSkip())
		lSkip := .T.
		
	EndDo

	@ li,020 PSAY STR0008  //"Total Origem : "
	@ li,064 PSAY nTotValor Picture "@E 99,999,999.99"
	@ li,149 PSAY nTotPeso  Picture "@E 999,999.99"
	@ li,161 PSAY nTotCtc   Picture "@E 99,999,999.99"
	li++
	li++

	If !lSkip .Or. !lQuery
		(cAliasDT6)->(dbSkip())
		lSkip := .T.
	Endif	

Enddo

SM0->(MsGoto(nRecSM0))	

If !lQuery	     
	dbSelectArea("DT6")
	Ferase(cIndDT6+OrdBagExt())
	RetIndex("DT6")
Else
	dbSelectArea(cAliasDT6)
	dbCloseArea()	
Endif


dbSelectArea("DTY")
dbSetOrder(1)	

Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
