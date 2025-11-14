#INCLUDE "TMSR160.ch"
#INCLUDE "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR160   ³ Autor ³Rodolfo K. Rosseto     ³ Data ³08/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao de valores embarcados                    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSR160()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR160R3()
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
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
Static Function ReportDef()

Local oReport
Local oFil
Local oViagem
Local oProd
Local cAliasQry   := GetNextAlias()
Local aArea       := GetArea()

oReport := TReport():New("TMSR160",STR0016,"TMR160", {|oReport| ReportPrint(oReport,cAliasQry)},STR0017)
oReport:SetTotalInLine(.F.)
Pergunte("TMR160",.F.)

oFil := TRSection():New(oReport,STR0018,{"DTQ"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFil:SetTotalInLine(.F.)
oFil:SetPageBreak()
TRCell():New(oFil,"DTQ_FILORI"	,"DTQ",STR0019,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFil,"DESCFIL"		,"   ",STR0020,/*Picture*/,20/*Tamanho*/,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DTQ_FILORI,"M0_CIDENT") })
TRCell():New(oFil,"ESTFIL"			,"   ",STR0021,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DTQ_FILORI,"M0_ESTENT") })

oViagem := TRSection():New(oFil,STR0022,{"DTQ","DUD"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oViagem:SetTotalInLine(.T.)
TRCell():New(oViagem,"DTQ_VIAGEM"	,"DTQ",STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_DATFEC"	,"DTQ",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_HORFEC"	,"DTQ",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DUD_FILDCA"	,"DTQ",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"SIGLAFIL"		,"   ",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Padr(Tabela("M1",(cAliasQry)->DUD_FILDCA,.F.),3) })

TRFunction():New(oViagem:Cell("DTQ_VIAGEM"),,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFil)

oProd := TRSection():New(oViagem,STR0027,{"SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oProd:SetTotalInLine(.F.)
TRCell():New(oProd,"B1_DESC"		,"SB1",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oProd,"DT6_VALTOT"	,"DT6",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oProd:Cell("DT6_VALTOT"),,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFil)

RestArea(aArea)

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasQry)

Local cStatus   := StrZero(3,Len(DTQ->DTQ_STATUS)) //Viagem Encerrada
Local cFilOri   := ''
Local cViagem   := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatorio da secao Viagens                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If mv_par05 == 2 //--Sintetico
	oReport:Section(1):Section(1):Section(1):Hide()
EndIf

oReport:Section(1):BeginQuery()

	BeginSql Alias cAliasQry
	
	SELECT *
	FROM 
	(

		SELECT DTQ_FILIAL, DTQ_FILORI, DUD_FILDCA, DTQ_VIAGEM, DTQ_DATFEC, DTQ_HORFEC, DTC_CODPRO,
				 B1_DESC, DT6_VALTOT
	
		FROM %table:DTQ% DTQ
	
   	JOIN %table:SB1% SB1
		ON B1_FILIAL = %xFilial:SB1%
		AND SB1.%NotDel%

   	JOIN %table:DTC% DTC
   	ON DTC_FILIAL = %xFilial:DTC%
   	AND DTC_CODPRO = B1_COD
   	AND DTC.%NotDel%

		JOIN %table:DT6% DT6
		ON DT6_FILIAL = %xFilial:DT6%
		AND DT6.%NotDel%

   	JOIN %table:DUD% DUD
   	ON DUD_FILIAL = %xFilial:DUD%
		AND DUD_FILDOC = DTC_FILDOC
		AND DUD_DOC    = DTC_DOC
		AND DUD_SERIE  = DTC_SERIE
		AND DUD_FILDOC = DT6_FILDOC
		AND DUD_DOC    = DT6_DOC
		AND DUD_SERIE  = DT6_SERIE
   	AND DUD.%NotDel%

		WHERE DTQ_FILIAL = %xFilial:DTQ%
			AND DTQ_FILORI = DUD_FILORI
			AND DTQ_VIAGEM = DUD_VIAGEM
			AND DTQ_FILORI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DTQ_DATFEC BETWEEN %Exp:Dtos(mv_par03)% AND %Exp:Dtos(mv_par04)%
			AND DTQ_STATUS <> %Exp:cStatus%
			AND DTQ.%NotDel%
		
		UNION
		SELECT DTQ_FILIAL, DTQ_FILORI, DUD_FILDCA, DTQ_VIAGEM, DTQ_DATFEC, DTQ_HORFEC, DY4_CODPRO,
				 B1_DESC, DT6_VALTOT
	
		FROM %table:DTQ% DTQ
	
   		JOIN %table:SB1% SB1
		ON B1_FILIAL = %xFilial:SB1%
		AND SB1.%NotDel%

	   	JOIN %table:DY4% DY4
   		ON DY4_FILIAL = %xFilial:DY4%
	   	AND DY4_CODPRO = B1_COD
   		AND DY4.%NotDel%

		JOIN %table:DT6% DT6
		ON DT6_FILIAL = %xFilial:DT6%
		AND DT6.%NotDel%

   		JOIN %table:DUD% DUD
	   	ON DUD_FILIAL = %xFilial:DUD%
		AND DUD_FILDOC = DY4_FILDOC
		AND DUD_DOC    = DY4_DOC
		AND DUD_SERIE  = DY4_SERIE
		AND DUD_FILDOC = DT6_FILDOC
		AND DUD_DOC    = DT6_DOC
		AND DUD_SERIE  = DT6_SERIE
   		AND DUD.%NotDel%

		WHERE DTQ_FILIAL = %xFilial:DTQ%
			AND DTQ_FILORI = DUD_FILORI
			AND DTQ_VIAGEM = DUD_VIAGEM
			AND DTQ_FILORI BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DTQ_DATFEC BETWEEN %Exp:Dtos(mv_par03)% AND %Exp:Dtos(mv_par04)%
			AND DTQ_STATUS <> %Exp:cStatus%
			AND DTQ.%NotDel%		
	)AliasTmp ORDER BY DTQ_FILIAL, DTQ_FILORI, DTQ_VIAGEM, DTC_CODPRO

	EndSql

oReport:Section(1):EndQuery()

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->DTQ_FILORI == cParam },{ || (cAliasQry)->DTQ_FILORI })

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter({ |cParam| (cAliasQry)->DTQ_FILORI+(cAliasQry)->DTQ_VIAGEM == cParam },{ || (cAliasQry)->DTQ_FILORI+(cAliasQry)->DTQ_VIAGEM })

If mv_par05 == 1 //--Analitico
	oReport:Section(1):Print()
Else //-- Sintetico
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilOri := (cAliasQry)->DTQ_FILORI
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()

		oReport:Section(1):Section(1):Init()
		While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTQ_FILORI == cFilOri
			cViagem := (cAliasQry)->DTQ_VIAGEM
			oReport:Section(1):Section(1):PrintLine()
		
			oReport:Section(1):Section(1):Section(1):Init()
			While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) .And. (cAliasQry)->DTQ_FILORI == cFilOri ;
					.And. (cAliasQry)->DTQ_VIAGEM == cViagem
				oReport:Section(1):Section(1):Section(1):PrintLine()
				
				dbSelectArea(cAliasQry)
				dbSkip()
			EndDo
			oReport:Section(1):Section(1):Section(1):Finish()
		EndDo
   	oReport:Section(1):Section(1):Finish()
   	oReport:Section(1):Finish()
	EndDo
EndIf

oReport:SetMeter(DTQ->(LastRec()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR160R3³ Autor ³ Rodrigo Gomes         ³ Data ³21.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de valores embarcados		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR160R3	   			                                   ³±±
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
Function TMSR160R3()

Local wnrel   := "TMSR160"		//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001  		//"Relacao de valores embarcados"
Local cDesc2  := STR0002 		//"Emite Relacao de valores embarcados"
Local cDesc3  := STR0003 		//"conforme os parametros informados"
Local Tamanho := "M" 			// P/M/G

Private cString   := "DTQ"			//'Alias utilizado na Filtragem'
Private aReturn   := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo    := STR0001 		//"Relacao de valores embarcados"
Private lEnd      := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog  := "TMSR160"
Private cArqTmp   := ""
Private cPerg     := "TMR160"
Private oTempTable:= NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Filial de Origem De  ?                             ³
//³ mv_par02  Filial de Origem Ate ?                             |
//| mv_par03  Data Fechamento De ?                               |
//| mv_par04  Data Fechamento Ate ?                              |
//| mv_par05  Imprime(Analitico, Sintetico)                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Processa({||TMSR160TRB() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR160Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR160TRB³ Autor ³Rodrigo Gomes          ³ Data ³27.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados      				  ³±±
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
Static Function TMSR160TRB()

Local aCampos  := {}
Local cQuery   := ""
Local cChave   := ""
Local cOrder   := ""

DbSelectArea("DTQ")
DbSetOrder(1)
DbSelectArea("DT6")
DbSetOrder(1)
DbSelectArea("DTX")
DbSetOrder(1)
DbSelectArea("DUD")
DbSetOrder(1)
DbSelectArea("DTC")
DbSetOrder(1)
DbSelectArea("SB1")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				       	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos, {"FILORI"  , "C", TamSX3("DTQ_FILORI")[1], 0 })
AADD(aCampos, {"FILDCA"  , "C", TamSX3("DTX_FILDCA")[1], 0 })
Aadd(aCampos, {"SIGFIL"  , "C", 3, 0 })
Aadd(aCampos, {"VIAGEM"  , "C", TamSX3("DTQ_VIAGEM")[1], 0 })
Aadd(aCampos, {"DATFEC"  , "D", TamSX3("DTQ_DATGER")[1], 0 })
AADD(aCampos, {"HORFEC"  , "C", TamSX3("DTQ_HORGER")[1], 0 })
AADD(aCampos, {"CODPRO"  , "C", TamSX3("DTC_CODPRO")[1], 0 })
AADD(aCampos, {"DESPRO"  , "C", TamSX3("B1_COD")[1], 0 })
AADD(aCampos, {"VALTOT"  , "N", TamSX3("DT6_VALTOT")[1], 2 })
	
cArqTmp := GetNextAlias()
oTempTable := FWTemporaryTable():New(cArqTmp)
oTempTable:SetFields( aCampos )
oTempTable:AddIndex("01", {"FILORI","VIAGEM","CODPRO"} )
oTempTable:Create()
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a query, que sera utilizada para gravar no DBF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := "DTQ_FILORI, DTQ_VIAGEM, DTC_CODPRO" // Essa variavel sera utilizada pelo ORDER BY

cQuery += "SELECT * FROM ( "	
cQuery += "SELECT DTQ_FILORI, DUD_FILDCA, DTQ_VIAGEM, DTQ_DATFEC, DTQ_HORFEC,  DTC_CODPRO, B1_DESC, DT6_VALTOT FROM "	
cQuery += RetSQLName("DTQ") + " DTQ "

cQuery += " JOIN " +RetSQLName("SB1") + " SB1 ON "
cQuery += "   B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery += "   AND SB1.D_E_L_E_T_ = ''"

cQuery += " JOIN " +RetSQLName("DTC") + " DTC ON "
cQuery += "   DTC_FILIAL = '"+xFilial("DTC")+"'"
cQuery += "   AND DTC_CODPRO = B1_COD"
cQuery += "   AND DTC.D_E_L_E_T_ = ''"

cQuery += " JOIN " +RetSQLName("DT6") + " DT6 ON "
cQuery += "   DT6_FILIAL = '"+xFilial("DT6")+"'"
cQuery += "   AND DT6.D_E_L_E_T_ = ''"

cQuery += " JOIN " +RetSQLName("DUD") + " DUD ON "
cQuery += "   DUD_FILIAL = '"+xFilial("DUD")+"'"
cQuery += "   AND DUD_FILDOC =	DTC_FILDOC"
cQuery += "   AND DUD_DOC    =	DTC_DOC"
cQuery += "   AND DUD_SERIE  =	DTC_SERIE"
cQuery += "   AND DUD_FILDOC =	DT6_FILDOC"
cQuery += "   AND DUD_DOC    =	DT6_DOC"
cQuery += "   AND DUD_SERIE  =	DT6_SERIE"
cQuery += "   AND DUD.D_E_L_E_T_ = ''"
	
cQuery += "   WHERE DTQ_FILIAL = '" + xFilial("DTQ") +"' AND "
cQuery += "   DTQ_FILORI = DUD_FILORI AND "
cQuery += "   DTQ_VIAGEM = DUD_VIAGEM AND "
	
// Esses parametros e o filtro
cQuery += "   DTQ_FILORI >= '" + mv_par01 + "' And DTQ_FILORI <= '" + mv_par02 + "' AND "
cQuery += "   DTQ_DATFEC >= '" + Dtos(mv_par03) + "' And DTQ_DATFEC <= '" + Dtos(mv_par04) + "' AND "
cQuery += "   DTQ_STATUS <> '" + StrZero(3,Len(DTQ->DTQ_STATUS)) + "' AND "

cQuery += "   DTQ.D_E_L_E_T_ <> '*'"

cQuery += "   UNION "

cQuery += "SELECT DTQ_FILORI, DUD_FILDCA, DTQ_VIAGEM, DTQ_DATFEC, DTQ_HORFEC,  DY4_CODPRO, B1_DESC, DT6_VALTOT FROM "	
cQuery += RetSQLName("DTQ") + " DTQ "

cQuery += " JOIN " +RetSQLName("SB1") + " SB1 ON "
cQuery += "   B1_FILIAL = '"+xFilial("SB1")+"'"
cQuery += "   AND SB1.D_E_L_E_T_ = ''"

cQuery += " JOIN " +RetSQLName("DY4") + " DY4 ON "
cQuery += "   DY4_FILIAL = '"+xFilial("DY4")+"'"
cQuery += "   AND DY4_CODPRO = B1_COD"
cQuery += "   AND DY4.D_E_L_E_T_ = ''"

cQuery += " JOIN " +RetSQLName("DT6") + " DT6 ON "
cQuery += "   DT6_FILIAL = '"+xFilial("DT6")+"'"
cQuery += "   AND DT6.D_E_L_E_T_ = ''"

cQuery += " JOIN " +RetSQLName("DUD") + " DUD ON "
cQuery += "   DUD_FILIAL = '"+xFilial("DUD")+"'"
cQuery += "   AND DUD_FILDOC =	DY4_FILDOC"
cQuery += "   AND DUD_DOC    =	DY4_DOC"
cQuery += "   AND DUD_SERIE  =	DY4_SERIE"
cQuery += "   AND DUD_FILDOC =	DT6_FILDOC"
cQuery += "   AND DUD_DOC    =	DT6_DOC"
cQuery += "   AND DUD_SERIE  =	DT6_SERIE"
cQuery += "   AND DUD.D_E_L_E_T_ = ''"
	
cQuery += "   WHERE DTQ_FILIAL = '" + xFilial("DTQ") +"' AND "
cQuery += "   DTQ_FILORI = DUD_FILORI AND "
cQuery += "   DTQ_VIAGEM = DUD_VIAGEM AND "
	
// Esses parametros e o filtro
cQuery += "   DTQ_FILORI >= '" + mv_par01 + "' And DTQ_FILORI <= '" + mv_par02 + "' AND "
cQuery += "   DTQ_DATFEC >= '" + Dtos(mv_par03) + "' And DTQ_DATFEC <= '" + Dtos(mv_par04) + "' AND "
cQuery += "   DTQ_STATUS <> '" + StrZero(3,Len(DTQ->DTQ_STATUS)) + "' AND "

cQuery += "SB1.D_E_L_E_T_ <> '*' AND "
cQuery += "DTQ.D_E_L_E_T_ <> '*' AND "
cQuery += "DUD.D_E_L_E_T_ <> '*' AND "
cQuery += "DT6.D_E_L_E_T_ <> '*'"

cQuery += "	)AliasTmp "+" Order by " + cOrder
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abrir a Query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCQuery cQuery New Alias "QUERY"
	
TcSetField("QUERY","DTQ_DATFEC","D",8,0)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre a QUERY Temporaria e soma os produtos que forem  ³
//³iguais e grava os dados em um arquivo temporario TRB   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While QUERY->(!Eof())
	// Verifica se o relatorio sera impresso no modo Sintetico ou Analitico
	If mv_par05 == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Analico usa a chave Filial de origem + Viagem + Produto  ³
		//³ No modo analitico o sistema retornara todos os produtos, ³
		//³quando o produto for repetido o sistema apenas soma seu   ³
		//³valor e acrescenta sua descricao e valor somado           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cChave := QUERY->DTQ_FILORI + QUERY->DTQ_VIAGEM + QUERY->DTC_CODPRO
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Sintetico, nesse modo de impressao o sistema usa a chave       ³
		//³Filial de origem + Viagem, ou seja nao importa quantos produtos³
		//³existem naquela viagem ele apenas soma e nao joga a descricao  ³
		//³do produto sempre joga um texto Defaut                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChave := QUERY->DTQ_FILORI + QUERY->DTQ_VIAGEM
	EndIf
		// Faz uma busca usando a cChave definida acima
	If !((cArqTmp)->(dbSeek(cChave)))
		RecLock( cArqTmp,.T. )
		(cArqTmp)->FILORI := QUERY->DTQ_FILORI
		(cArqTmp)->FILDCA := QUERY->DUD_FILDCA
		(cArqTmp)->SIGFIL := Tabela("M1",QUERY->DUD_FILDCA,.F.)
		(cArqTmp)->VIAGEM := QUERY->DTQ_VIAGEM
		(cArqTmp)->DATFEC := QUERY->DTQ_DATFEC
		(cArqTmp)->HORFEC := QUERY->DTQ_HORFEC
		(cArqTmp)->CODPRO := QUERY->DTC_CODPRO
		(cArqTmp)->DESPRO := Iif(mv_par05==1,QUERY->B1_DESC,	" ") //" "
		(cArqTmp)->VALTOT := QUERY->DT6_VALTOT
		MsUnLock()
	Else
		RecLock( cArqTmp,.F. )
		(cArqTmp)->VALTOT += QUERY->DT6_VALTOT
		MsUnLock()
	EndIf
	QUERY->(dbSkip())
EndDo

Return        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR160Imp³ Autor ³Rodrigo Gomes          ³ Data ³27.11.2002³±±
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
Static Function TMSR160Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local cFilOri      := ""
Local cViagem      := ""
Local cbTxt	       := Space(10)
Local cbCont	    := 00
Local nTotFil      := 0 // Total de valor por filial
Local nTotal       := 0 // Total Geral de valor
Local nTotViag     := 0 // Total de viagem por filial
Local nTotalViag   := 0 // Total geral de viagem
Local aAreaSM0     := SM0->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := "" 
Private li     := 80
//                   1         2         3         4         5         6         7         8
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0009 //"VIAGEM DATA     HORA  DESTINO      PRODUTO                            VALOR TOTAL DO FRETE"
//         X--6-X X--8---X X--5X XX      XXX  X------------25---------X 999.999.999.99

DbSelectArea(cArqTmp)
DbGoTop()
SetRegua(RecCount())
While (cArqTmp)->(!Eof())
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera as variaveis Total de valor por filial e Total de viagem ³
	//³por filial e pega a Filial de Origem                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotViag := 0
	nTotFil  := 0
	cFilOri  := (cArqTmp)->FILORI
	
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz uma busca no cadastro de empresa para pegar³
	//³a cidade e o estado baseado usando a chave     ³
	//³Codigo da Empresa + Filial de Origem           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SM0->(dbSetOrder(1))
	SM0->(MsSeek(cEmpAnt+(cArqTmp)->FILORI))
	
	// Gera o cabecalho
	Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Concatena o codigo da Filial de Origem + Cidade + ³
	//³Estado retornado no Seek da Empresa               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ li, 000 PSay STR0011 + (cArqTmp)->FILORI + " " + Alltrim(SM0->M0_CIDENT) + " - " +  SM0->M0_ESTENT //"Origem: "
	li += 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Enquanto nao for fim de arquivo o registro corrente estiver³
	//³na mesma Filial de Origem, grava os campos viagem,         ³
	//³data de fechamento, a hora de fechamento,                  ³
	//³a Filial de Descarga e a Sigla do Destino.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While (cArqTmp)->(!Eof()) .And. (cArqTmp)->FILORI == cFilOri
		// Pega a viagem corrente
		cViagem  := (cArqTmp)->VIAGEM
		
		@ li, 000 PSay (cArqTmp)->VIAGEM
		@ li, 007 PSay DtoC((cArqTmp)->DATFEC)
		@ li, 016 PSay Transform((cArqTmp)->HORFEC, PesqPict("DT5", "DT5_HORSOL"))
		@ li, 022 PSay (cArqTmp)->FILDCA
		@ li, 030 PSay (cArqTmp)->SIGFIL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Enquanto nao for fim de arquivo o registro estiver na mesma Filial de Origem³
		//³e estiver na mesma Viagem  grava a descricao do produto                     ³
		//³e o valor total do mesmo                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cArqTmp)->(!Eof()) .And. (cArqTmp)->FILORI == cFilOri .And. (cArqTmp)->VIAGEM == cViagem
			
			If Li > 59
			   	// Gera o cabecalho
   				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))

   				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   				//³Concatena o codigo da Filial de Origem + Cidade + ³
   				//³Estado retornado no Seek da Empresa               ³
   				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  				@ li, 000 PSay STR0011 + (cArqTmp)->FILORI + " " + Alltrim(SM0->M0_CIDENT) + " - " +  SM0->M0_ESTENT //"Origem: "
  				li += 2			   
			EndIf
			
			@ li, 035 PSay PadR((cArqTmp)->DESPRO, 25)
			@ li, 061 PSay Transform((cArqTmp)->VALTOT, "@E 999,999,999.99")
			Li++
			// Soma o valor total da Filial
			nTotFil += (cArqTmp)->VALTOT
			// Soma o valor total geral do relatorio
			nTotal  += (cArqTmp)->VALTOT
			
			dbSelectArea(cArqTmp)
			dbSkip()
		EndDo
		// Soma a quantidade de viagem por Filial de Origem
		nTotViag   += 1
		// Soma a quantidade de viagem geral do relatorio
		nTotalViag += 1
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime a quantidade de Viagem e o Valor Total do ³
	//³Produto por Filial de Origem                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
    li ++
	@ li, 000 PSay STR0012 //"TOTAL DE VIAGENS ===>"
	@ li, 020 PSay " " + Alltrim(Transform(nTotViag, "@E 999,999")) 
	@ li, 061 PSay  Transform(nTotFil, "@E 999,999,999.99")
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
    li ++
EndDo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o relatorio contiver dados impressos imrpime o Total ³
//³Geral de Viagens e o Total Geral de Valor dos Prodrutos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Li != 80
   Li += 5
	@ li, 000 PSay STR0015 //"TOTAL GERAL ===>"
	@ li, 020 PSay STR0013 + Alltrim(Transform(nTotalViag, "@E 999,999")) + STR0014 //"("###" Viagens)"
	@ li, 061 PSay  Transform(nTotal, "@E 999,999,999.99")
   Li += 1 
	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
EndIf

// Retorna a Empresa e a Filiam Corrente
RestArea(aAreaSM0)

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
If Select(cArqTmp) > 0
	(cArqTmp)->(DbCloseArea())
EndIf

If Select("QUERY") > 0
	QUERY->(DbCloseArea())
EndIf

// Apaga arquivo temporario
If Type('oTempTable') <> Nil
	oTempTable:Delete()
EndIf	

Return Nil
