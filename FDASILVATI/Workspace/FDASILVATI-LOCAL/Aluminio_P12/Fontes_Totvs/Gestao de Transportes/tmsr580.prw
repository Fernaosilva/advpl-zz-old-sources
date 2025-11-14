#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSR580.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR580   ³ Autor ³Rodolfo K. Rosseto     ³ Data ³23/05/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Ordem de Coleta                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR580( lTMSA460 )

Local oReport
Local aArea      := GetArea()
Default lTMSA460 := .F.

//Cria o grupo de perguntas
AjustaSX1()

oReport := ReportDef( lTMSA460 )
oReport:PrintDialog()

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ TOTVS S/A             ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef( lTMSA460 )

Local oReport
Local oFilial
Local oColeta
Local oSolicitante
Local oProd
Local oObs
Local cPerg     := ''
Local aAreaSM0  := GetArea()
Local cAliasDT5 := GetNextAlias()
Local cAliasSol := GetNextAlias()
Local aCampoDUE := {"DUE_NOME","DUE_END","DUE_BAIRRO","DUE_MUN","DUE_CEP","DUE_EST","DUE_CGC","DUE_INSCR","DUE_DDD","DUE_TEL",;
					"DUE_CONTAT","DUE_HORCOI","DUE_HORCOF","DT5_DATPRV","DT5_HORPRV"}
Local aTamDUE   := {}
Local aPictDUE  := {}
Local nI := 0 
                                                                                 
If lTMSA460
	//--Se a chamada do relatorio for a partir
	//--do TMSA460, chama o grupo de perguntas
	//--do relatorio DESCONSIDERANDO o profile do usuario
	//--Tambem desabilita o botao "Parametros" no relatorio
	Pergunte( "TMR580", .F.,,,, .F. )                                        
	cPerg := ''
Else
	//--Se a chamada do relatorio for a partir
	//--do MENU, habilita o grupo de perguntas
	//--CONSIDERANDO o profile de usuario
	Pergunte( "TMR580", .F. )
	cPerg := 'TMR580'
EndIf	

oReport := TReport():New("TMSR580",STR0001, cPerg, {|oReport| ReportPrint(oReport,cAliasDT5,cAliasSol, lTMSA460)},STR0002) //"ORDEM DE COLETA DE CARGAS" ### "Este programa ira listar as Ordens de Coleta"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

oFilial := TRSection():New(oReport,STR0003,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) //"Filial"
oFilial :SetTotalInLine(.F.)
TRCell():New(oFilial ,"M0_CODFIL" ,"   " ,STR0004 ,/*Picture*/ ,2  ,/*lPixel*/	,{|| SM0->M0_CODFIL})	//"Cod.Fil."
TRCell():New(oFilial ,"M0_FILIAL" ,"   " ,STR0003 ,/*Picture*/ ,15 ,/*lPixel*/	,{|| SM0->M0_FILIAL})	//"Filial"
TRCell():New(oFilial ,"M0_NOME"   ,"   " ,STR0005 ,/*Picture*/ ,15 ,/*lPixel*/	,{|| SM0->M0_NOME})		//"Nome"
TRCell():New(oFilial ,"M0_ENDCOB" ,"   " ,STR0006 ,/*Picture*/ ,30 ,/*lPixel*/	,{|| SM0->M0_ENDCOB})	//"End.Cob."
TRCell():New(oFilial ,"M0_CEPCOB" ,"   " ,STR0007 ,/*Picture*/ ,8  ,/*lPixel*/	,{|| SM0->M0_CEPCOB})	//"Cep.Cob."
TRCell():New(oFilial ,"M0_ESTCOB" ,"   " ,STR0008 ,/*Picture*/ ,2  ,/*lPixel*/	,{|| SM0->M0_ESTCOB})	//"Est.Cob."
TRCell():New(oFilial ,"M0_TEL"    ,"   " ,STR0009 ,/*Picture*/ ,14 ,/*lPixel*/	,{|| SM0->M0_TEL})		//"Telefone"
TRCell():New(oFilial ,"M0_FAX"    ,"   " ,STR0010 ,/*Picture*/ ,14 ,/*lPixel*/	,{|| SM0->M0_FAX})		//"Fax"
TRCell():New(oFilial ,"M0_CGC"    ,"   " ,STR0011 ,/*Picture*/ ,14 ,/*lPixel*/	,{|| SM0->M0_CGC})		//"CNPJ"
TRCell():New(oFilial ,"M0_INSC"   ,"   " ,STR0012 ,/*Picture*/ ,14 ,/*lPixel*/	,{|| SM0->M0_INSC})		//"Insc.Estadual"

oColeta := TRSection():New(oReport,STR0013,{"DT5","DT6","DA8"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) //"Dados da Solicitacao"
oColeta :SetTotalInLine(.F.)
TRCell():New(oColeta ,"DT5_FILORI" ,"DT5" ,STR0014 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Fil.Sol."
TRCell():New(oColeta ,"DT5_NUMSOL" ,"DT5" ,STR0015 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Solicitacao"
TRCell():New(oColeta ,"DT6_FILORI" ,"DT6" ,STR0016 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Fil.Ordem"
TRCell():New(oColeta ,"DT6_DOC"    ,"DT6" ,STR0017 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Ordem Col."
TRCell():New(oColeta ,"DT6_SERIE"  ,"DT6" ,STR0018 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Serie"
TRCell():New(oColeta ,"DT6_DATEMI" ,"DT6" ,STR0019 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Emissao"
TRCell():New(oColeta ,"DT5_TIPCOL" ,"DT5" ,STR0020 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Tipo Coleta"
TRCell():New(oColeta ,"DA8_DESC"   ,"DA8" ,STR0021 ,/*Picture*/ , ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Rota"

DbSelectArea("SX3")
DbSetOrder(2)
For nI := 1 To Len(aCampoDUE)
	If DbSeek(aCampoDUE[nI])
		AAdd(aTamDUE  ,SX3->X3_TAMANHO)
		AAdd(aPictDUE ,SX3->X3_PICTURE)
	EndIf                	
Next nI

oSolicitante := TRSection():New(oColeta,STR0022,{"DUE"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) //"Solicitante"
oSolicitante :SetTotalInLine(.F.)
TRCell():New(oSolicitante ,"DUE_NOME"   ,"DUE" ,STR0023 ,aPictDUE[1] ,aTamDUE[1]    ,/*lPixel*/ ,{|| (cAliasDT5)->DUE_NOME }) //"Nome"
TRCell():New(oSolicitante ,"DUE_END"    ,"DUE" ,STR0024 ,aPictDUE[2] ,aTamDUE[2]    ,/*lPixel*/ ,{|| IIf(!Empty((cAliasDT5)->DT5_SEQEND),(cAliasDT5)->DUL_END,(cAliasDT5)->DUE_END) })       //"Endereco"
TRCell():New(oSolicitante ,"DUE_BAIRRO" ,"DUE" ,STR0025 ,aPictDUE[3] ,aTamDUE[3]    ,/*lPixel*/ ,{|| IIf(!Empty((cAliasDT5)->DT5_SEQEND),(cAliasDT5)->DUL_BAIRRO,(cAliasDT5)->DUE_BAIRRO) }) //"Bairro"
TRCell():New(oSolicitante ,"DUE_MUN"    ,"DUE" ,STR0026 ,aPictDUE[4] ,aTamDUE[4]    ,/*lPixel*/ ,{|| IIf(!Empty((cAliasDT5)->DT5_SEQEND),(cAliasDT5)->DUL_MUN,(cAliasDT5)->DUE_MUN) })       //"Cidade"
TRCell():New(oSolicitante ,"DUE_CEP"    ,"DUE" ,STR0027 ,aPictDUE[5] ,aTamDUE[5]+5  ,/*lPixel*/ ,{|| IIf(!Empty((cAliasDT5)->DT5_SEQEND),(cAliasDT5)->DUL_CEP,(cAliasDT5)->DUE_CEP) })       //"Cep"
TRCell():New(oSolicitante ,"DUE_EST"    ,"DUE" ,STR0028 ,aPictDUE[6] ,aTamDUE[6]    ,/*lPixel*/ ,{|| IIf(!Empty((cAliasDT5)->DT5_SEQEND),(cAliasDT5)->DUL_EST,(cAliasDT5)->DUE_EST) })       //"UF"
TRCell():New(oSolicitante ,"DUE_CGC"    ,"DUE" ,STR0029 ,aPictDUE[7] ,aTamDUE[7]+10 ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"CNPJ"
TRCell():New(oSolicitante ,"DUE_INSCR"  ,"DUE" ,STR0012 ,aPictDUE[8] ,aTamDUE[8]    ,/*lPixel*/ ,/*{|| code-block de impressao }*/) //"Insc.Estadual"

oSolicitante2 := TRSection():New(oColeta,STR0022,{"DUE","DT5"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) //"Solicitante"
oSolicitante2 :SetTotalInLine(.F.)
TRCell():New(oSolicitante2 ,"DUE_DDD"    ,"DUE" ,STR0030 ,aPictDUE[9]  ,aTamDUE[9]  	,/*lPixel*/ ,/*{|| code-block de impressao }*/)   	//"DDD"
TRCell():New(oSolicitante2 ,"DUE_TEL"    ,"DUE" ,STR0009 ,aPictDUE[10] ,aTamDUE[10] 	,/*lPixel*/ ,/*{|| code-block de impressao }*/) 	//"Telefone"
TRCell():New(oSolicitante2 ,"DUE_CONTAT" ,"DUE" ,STR0031 ,aPictDUE[11] ,aTamDUE[11] 	,/*lPixel*/ ,/*{|| code-block de impressao }*/) 	//"Contato"
TRCell():New(oSolicitante2 ,"DUE_HORCOI" ,"DUE" ,STR0032 ,aPictDUE[12] ,aTamDUE[12] 	,/*lPixel*/ ,/*{|| code-block de impressao }*/)  	//"Col.De"
TRCell():New(oSolicitante2 ,"DUE_HORCOF" ,"DUE" ,STR0033 ,aPictDUE[13] ,aTamDUE[13] 	,/*lPixel*/ ,/*{|| code-block de impressao }*/) 	//"Col.Ate"
TRCell():New(oSolicitante2 ,"DT5_DATPRV" ,"DT5" ,STR0034 ,aPictDUE[14] ,/*aTamDUE[14]*/	,/*lPixel*/ ,/*{|| code-block de impressao }*/) 	//"Dt. Prev."
TRCell():New(oSolicitante2 ,"DT5_HORPRV" ,"DT5" ,STR0035 ,aPictDUE[15] ,aTamDUE[15]    	,/*lPixel*/ ,/*{|| code-block de impressao }*/) 	//"Hr. Prev."

oProd := TRSection():New(oColeta,STR0036,{"DUM","SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) //"Produto"
oProd :SetTotalInLine(.F.)
TRCell():New(oProd ,"B1_DESC"    ,"SB1" ,STR0036 ,/*Picture*/ ,   ,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"Produto"
TRCell():New(oProd ,"DUM_CODEMB" ,"DUM" ,STR0037 ,/*Picture*/ ,   ,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"Embalagem"
TRCell():New(oProd ,"DUM_QTDVOL" ,"DUM" ,STR0038 ,/*Picture*/ ,   ,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"Volume Previsto"
TRCell():New(oProd ,"DUM_PESO"   ,"DUM" ,STR0039 ,/*Picture*/ ,   ,/*lPixel*/ ,/*{|| code-block de impressao }*/)	//"Peso Previsto"
TRCell():New(oProd ,"QTDVOL"     ,"   " ,STR0040 ,/*Picture*/ ,   ,/*lPixel*/ ,{|| "___________" }) 				//"Volume Real"
TRCell():New(oProd ,"PESO"       ,"   " ,STR0041 ,/*Picture*/ ,   ,/*lPixel*/ ,{|| "___________" }) 				//"Peso Real"

TRFunction():New(oProd:Cell("DUM_QTDVOL"),,"SUM",/*oBreak*/," "/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oProd:Cell("DUM_PESO"),,"SUM",/*oBreak*/, " "/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oObs := TRSection():New(oColeta,STR0042,{"DT5"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) //"Observacao"
oObs :SetTotalInLine(.F.)
TRCell():New(oObs ,"DT5_DATPRV" ,"DT5" ,STR0043 ,/*Picture*/ ,   ,/*lPixel*/ ,/*{|| code-block de impressao }*/) 					//"Data Pedido"
TRCell():New(oObs ,"DT5_HORPRV" ,"DT5" ,STR0044 ,/*Picture*/ ,   ,/*lPixel*/ ,/*{|| code-block de impressao }*/) 					//"Hora Pedido"
TRCell():New(oObs ,"HORCHG"     ,"   " ,STR0045 ,/*Picture*/ ,11 ,/*lPixel*/ ,{|| "___________" }) 								//"Hora Cheg."
TRCell():New(oObs ,"HORSAI"     ,"   " ,STR0046 ,/*Picture*/ ,11 ,/*lPixel*/ ,{|| "___________" }) 								//"Hora Sai."
TRCell():New(oObs ,"VEICULO"    ,"   " ,STR0047 ,/*Picture*/ ,20 ,/*lPixel*/ ,{|| "____________________" }) 						//"Veiculo"
TRCell():New(oObs ,"KMVEI"      ,"   " ,STR0048 ,/*Picture*/ ,11 ,/*lPixel*/ ,{|| "___________" }) 								//"Km"
TRCell():New(oObs ,"DATA"       ,"   " ,STR0049 ,/*Picture*/ ,23 ,/*lPixel*/ ,{|| "_______________________" }) 					//"Data"
TRCell():New(oObs ,"ASSINATURA" ,"   " ,STR0050 ,/*Picture*/ ,40 ,/*lPixel*/ ,{|| "________________________________________" })	//"Assinatura"

RestArea(aAreaSM0)

Return( oReport )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasDT5,cAliasSol,lTMSA460)

Local cAliasDUM  := ''
Local cDocTMS    := StrZero(1, Len(DT6->DT6_DOCTMS)) // Documento coleta.
Local nRetImp    := mv_par02
Default lTMSA460 := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTMSA460
	MakeSqlExpr('TMR580')
Else
	MakeSqlExpr(oReport:uParam)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatório da secao Solicitacoes de Coleta                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport:Section(2):BeginQuery()

	BeginSql Alias cAliasDT5

	SELECT DT5_FILORI, DT5_NUMSOL, (CASE WHEN DT5_STATUS = '1' THEN DT5_ROTPRE ELSE DTQ_ROTA END) ROTA ,
       	 DT5_TIPCOL, DT5_HORPRV, DT5_DATPRV, DT6_FILORI, DT6_DOC, DT6_SERIE, DT6_DATEMI, DT6_HOREMI,
       	 (CASE WHEN DT5_STATUS = '1' THEN DA81.DA8_DESC ELSE DA8.DA8_DESC END), DUE_NOME, DUE_END, DUE_BAIRRO, DUE_CEP, DUE_MUN, DUE_EST, DUE_CGC, DUE_INSCR, DUE_DDD,
       	 DUE_TEL, DUE_HORCOI, DUE_HORCOF, DUE_CGC, DUE_INSCR, DUE_CONTAT, DUL_END, DUL_BAIRRO,
       	 DUL_CEP, DUL_MUN, DUL_EST, DT5_SEQEND, DT6.R_E_C_N_O_ DT6_RECNO
	
	FROM %table:DT5% DT5

	JOIN %table:DT6% DT6 ON
  		DT6_FILIAL = %xFilial:DT6%
		AND DT6_FILORI = %Exp:cFilAnt%
		AND DT6_DOCTMS = %Exp:cDocTMS%
		AND DT6_FIMP = %Exp:IIf(nRetImp == 1,'0','1')%
		AND DT6.%NotDel%
		
	JOIN %table:DUE% DUE ON
 		DUE_FILIAL = %xFilial:DUE%
 		AND DUE_DDD = DT5_DDD
 		AND DUE_TEL = DT5_TEL
 		AND DUE.%NotDel%

 	LEFT JOIN %table:DUL% DUL ON
 		DUL_FILIAL = %xFilial:DUL%
 		AND DT5_SEQEND <> ' '
 		AND DUL_DDD    = DT5_DDD
 		AND DUL_TEL    = DT5_TEL
 		AND DUL_SEQEND = DT5_SEQEND
 		AND DUL.%NotDel%

	LEFT JOIN %table:DTQ% DTQ ON
  		DTQ_FILORI = DT6_FILVGA
  		AND DTQ_VIAGEM = DT6_NUMVGA
		AND DTQ.%NotDel%

	LEFT JOIN %table:DA8% DA8 ON
  		DA8_COD = DTQ_ROTA
		AND DA8.%NotDel%
	
	LEFT JOIN %table:DA8% DA81 ON
		DA81.DA8_COD = DT5_ROTPRE
		AND DA81.%NotDel%
		
	WHERE DT5_FILIAL   = %xFilial:DT5%
  		AND DT5_FILDOC  = DT6_FILDOC
  		AND DT5_DOC     = DT6_DOC
  		AND DT5_SERIE   = DT6_SERIE
  		AND DT5.%NotDel%
			
	EndSql 

oReport:Section(2):EndQuery({MV_PAR01}/*Array com os parametros do tipo Range*/)

oReport:Section(2):Section(2):BeginQuery()

	BeginSql Alias cAliasSol

	SELECT DT5_FILORI, DT5_NUMSOL, (CASE WHEN DT5_STATUS = '1' THEN DT5_ROTPRE ELSE DTQ_ROTA END) ROTA ,
       	 DT5_TIPCOL, DT5_HORPRV, DT5_DATPRV, DT6_FILORI, DT6_DOC, DT6_SERIE, DT6_DATEMI, DT6_HOREMI,
       	 (CASE WHEN DT5_STATUS = '1' THEN DA81.DA8_DESC ELSE DA8.DA8_DESC END), DUE_NOME, DUE_END, DUE_BAIRRO, DUE_CEP, DUE_MUN, DUE_EST, DUE_CGC, DUE_INSCR, DUE_DDD,
       	 DUE_TEL, DUE_HORCOI, DUE_HORCOF, DUE_CGC, DUE_INSCR, DUE_CONTAT, DUL_END, DUL_BAIRRO,
       	 DUL_CEP, DUL_MUN, DUL_EST, DT5_SEQEND, DT6.R_E_C_N_O_ DT6_RECNO
	
	FROM %table:DT5% DT5

	JOIN %table:DT6% DT6 ON
  		DT6_FILIAL = %xFilial:DT6%
		AND DT6_FILORI = %Exp:cFilAnt%
		AND DT6_DOCTMS = %Exp:cDocTMS%
		AND DT6_FIMP = %Exp:IIf(nRetImp == 1,'0','1')%
		AND DT6.%NotDel%
		
	JOIN %table:DUE% DUE ON
 		DUE_FILIAL = %xFilial:DUE%
 		AND DUE_DDD = DT5_DDD
 		AND DUE_TEL = DT5_TEL
 		AND DUE.%NotDel%

 	LEFT JOIN %table:DUL% DUL ON
 		DUL_FILIAL = %xFilial:DUL%
 		AND DT5_SEQEND <> ' '
 		AND DUL_DDD    = DT5_DDD
 		AND DUL_TEL    = DT5_TEL
 		AND DUL_SEQEND = DT5_SEQEND
 		AND DUL.%NotDel%

	LEFT JOIN %table:DTQ% DTQ ON
  		DTQ_FILORI = DT6_FILVGA
  		AND DTQ_VIAGEM = DT6_NUMVGA
		AND DTQ.%NotDel%

	LEFT JOIN %table:DA8% DA8 ON
  		DA8_COD = DTQ_ROTA
		AND DA8.%NotDel%
	
	LEFT JOIN %table:DA8% DA81 ON
		DA81.DA8_COD = DT5_ROTPRE
		AND DA81.%NotDel%
		
	WHERE DT5_FILIAL   = %xFilial:DT5%
  		AND DT5_FILDOC  = DT6_FILDOC
  		AND DT5_DOC     = DT6_DOC
  		AND DT5_SERIE   = DT6_SERIE
  		AND DT5.%NotDel%
			
	EndSql 

oReport:Section(2):Section(2):EndQuery({MV_PAR01}/*Array com os parametros do tipo Range*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatório da secao Produtos                      			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BEGIN REPORT QUERY oReport:Section(2):Section(3)

	cAliasDUM := GetNextAlias()
		
	BeginSql Alias cAliasDUM

	SELECT DUM_CODPRO, DUM_CODEMB, DUM_QTDVOL, DUM_PESO, DUM_FILORI, DUM_NUMSOL
	
	FROM %table:DUM% DUM
		WHERE DUM_FILIAL = %xFilial:DUM%
 			AND DUM_FILORI = %report_param:(cAliasDT5)->DT5_FILORI%
  			AND DUM_NUMSOL = %report_param:(cAliasDT5)->DT5_NUMSOL%
			AND DUM.%NotDel%
 			
	EndSql 

END REPORT QUERY oReport:Section(2):Section(3)

TRPosition():New(oReport:Section(2):Section(3),"SB1",1,{|| xFilial("SB1")+(cAliasDUM)->DUM_CODPRO })   
TRPosition():New(oReport:Section(2):Section(3),"DUM",1,{|| xFilial("DUM")+(cAliasDUM)->DUM_FILORI+(cAliasDUM)->DUM_NUMSOL })

oReport:SetMeter(DT5->(LastRec()))

dbSelectArea(cAliasDT5)
While !oReport:Cancel() .And. !(cAliasDT5)->(Eof())
			
	oReport:Section(1):Init()
	oReport:Section(1):PrintLine()
	oReport:Section(1):Finish()

	oReport:Section(2):Init()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Finish()

	oReport:Section(2):Section(1):Init()
	oReport:Section(2):Section(1):PrintLine()
	oReport:Section(2):Section(1):Finish()
		
	oReport:Section(2):Section(2):Init()
	oReport:Section(2):Section(2):PrintLine()
	oReport:Section(2):Section(2):Finish()

	oReport:Section(2):Section(3):ExecSql()
	dbSelectArea(cAliasDUM)
	oReport:Section(2):Section(3):Init()
	oReport:SkipLine()
	While !oReport:Cancel() .And. !(cAliasDUM)->(Eof())

		oReport:Section(2):Section(3):PrintLine()
		dbSelectArea(cAliasDUM)
		(cAliasDUM)->(dbSkip())
				
	EndDo

	oReport:Section(2):Section(3):Finish()

	oReport:Section(1):SetPageBreak(.T.)

	DT6->(DbGoTo((cAliasDT5)->DT6_RECNO))
	RecLock("DT6",.F.)
	DT6->DT6_FIMP := StrZero(1, Len(DT6->DT6_FIMP)) //Grava Flag de Impressao
	DT6->( MsUnlock() )

	dbSelectArea(cAliasDT5)
	(cAliasDT5)->(dbSkip())
	oReport:IncMeter()
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Rodolfo K. Rosseto  ³ Data ³ 26/05/06   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()

Local aHelpPor1 := {'Informe o numero da Ordem de Coleta.'}
Local aHelpEng1 := {}
Local aHelpSpa1 := {}
Local aHelpPor2 := {'Informe se e Impressao ou Reimpressao.'}
Local aHelpEng2 := {}
Local aHelpSpa2 := {}

SXB->( dbSetOrder( 1 ) ) //XB_ALIAS
SX1->(dbSetOrder(1))
If SXB->(DbSeek("DT62"))
	If SX1->( DbSeek( Padr( "TMR580",Len(SX1->X1_GRUPO))+ "01")) .And. AllTrim(SX1->X1_F3) <> 'DT62'		
		RecLock("SX1",.F.)
		SX1->X1_F3 := "DT62"
		MsUnLock()                                              
    Endif                                                  
Else 
	PutSx1( 	"TMR580","01","Ordem de Coleta ?","","",;
			"mv_ch1","C",6,0,0,"R","","DT6","","N",;
    		"mv_par01","","","","DT6_DOC","","","",;
    		,,,,,,,,,aHelpPor1,aHelpEng1,aHelpSpa1)
EndIf

PutSx1( 	"TMR580","02","Impressao/Reimp. ?","","",;
			"mv_ch2","N",1,0,0,"C","","","","N",;
    		"mv_par02","Impressao","","","","Reimpressao","","",;
    		,,,,,,,,,aHelpPor2,aHelpEng2,aHelpSpa2)

Return( Nil )
