#INCLUDE "DCLIPTG.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³DCLIPTG   ³ Autor ³ Gustavo G. Rueda      ³ Data ³22/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Relatorio para demonstrar uma relação de clientes que deverá³±±
±±³			 ³ ser entregue quando há reembolso do saldo a crédito do IVA ³±±
±±³			 ³ apurado no período                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DCLIPTG

Local 	oReport
Local 	cPerg		:=	"DCLIPT"
Local	nMVLIMCLI	:=	GetNewPar("MV_LIMCLI",5000)

AjustaSX1(cPerg)

oReport := ReportDef(cPerg,nMVLIMCLI)
oReport:PrintDialog()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Gustavo G. Rueda      ³ Data ³22/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Funcao que monta todas as secoes do relatorio               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oReport - Objeto TReport                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPerg - Nome do grupo de perguntas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(cPerg,nMVLIMCLI)
Local aOrdem 	:= {STR0001}	//"Nr. Ident. Fiscal + Nr. Decl. Exportação"
Local oReport      
Local oContr
Local oMov
Local oMovEx
Local oEstrang
Local oOpEst
Local cDesc		:=	""
Local oTotPag
Local oTotPag1

cDesc	+=	STR0002	//"A Relação de Clientes deverá ser entregue quando há reembolso do saldo a crédito do IVA apurado no período. Caso não exista esse pedido, não é necessária a sua geração."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Componente de impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("DCLIPTG",OemToAnsi(STR0003),cPerg, {|oReport| ReportPrint(oReport,nMVLIMCLI)},cDesc)	//"RELAÇÃO DE CLIENTES - alínea a) do nº 1 do D. N. Nº 53/2005 de 15/12"
oReport:SetTotalInLine(.F.)
oReport:SetPortrait(.T.)

Pergunte(oReport:uParam,.F.)       

//Secao 1 - Contribuinte
oContr := TRSection():New(oReport,OemToAnsi(STR0004),{"SM0"},aOrdem,,)	//"Informações sobre o contribuinte"
oContr:SetLineStyle()
TRCell():New(oContr,"M0_CGC"		,"SM0",OemToAnsi(STR0005),	"@R 999.999.999"	,040,,)	//"NIF"
TRCell():New(oContr,"cPeriodo"		,"SM0",OemToAnsi(STR0006),	,040,,)	//"Período de Imposto"

//Secao 2 - Relacao de clientes com operacoes isentas - Operacoes efetuadas com clientes nacionais
oMov := TRSection():New(oReport,OemToAnsi(STR0007),{"TMP"},aOrdem,,) //"Operações efetuadas com clientes nacionais"
oMov:SetTotalInLine(.F.)
TRCell():New(oMov,"TMP_SEQ"		,"TMP"	,STR0008	,"@!"					,5						,,)	//"Linha"
TRCell():New(oMov,"TMP_NIF"		,"TMP"	,STR0009	,"@!"					,TamSX3("A1_CGC")[01]	,,)	//"Nr. Ident. Fiscal"
TRCell():New(oMov,"TMP_VLR"		,"TMP"	,STR0010	,"@E 999,999,999.99"	,14						,,)	//"Valor"

oTotPag	:=	TRFunction():New(oMov:Cell("TMP_VLR"),/* cID */,"SUM",/*oBreak*/,"","@E 999,999,999,999.99",/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F.)
oTotPag:ResetPage()

//Secao 3 - Relacao de clientes com operacoes isentas - Operacoes com clientes nacionais de montante inferior a 5000 euros
oOpEst := TRSection():New(oReport,OemToAnsi(STR0011),{"SM0"},aOrdem,,)	//"Operações com clientes nacionais"
oOpEst:SetLineStyle()
TRCell():New(oOpEst,"nOpEst"	,"SM0",OemToAnsi(STR0012),"@E 999,999,999,999.99"	,030,,)	//"Operações com clientes nacionais de montante inferior a 5.000 euros"

//Secao 4 - Relacao de clientes com operacoes isentas - Exportacao de bens
oMovEx := TRSection():New(oReport,OemToAnsi(STR0013),{"TMP"},aOrdem,,) //"Exportação de bens"
oMovEx:SetTotalInLine(.F.)
TRCell():New(oMovEx,"TMP_SEQ"		,"TMP"	,STR0008	,"@!"					,5													,,)	//"Linha"
TRCell():New(oMovEx,"TMP_DE"		,"TMP"	,STR0014	,"@!"					,Iif(AliasIndic("EE9"),TamSx3("EE9_NRSD")[1],20)	,,)	//"Nr. Ident. Fiscal"
TRCell():New(oMovEx,"TMP_EXP"		,"TMP"	,STR0010	,"@E 999,999,999.99"	,14													,,)	//"Valor"

oTotPag1	:=	TRFunction():New(oMovEx:Cell("TMP_EXP"),/* cID */,"SUM",/*oBreak*/,"Soma desta página","@E 999,999,999,999.99",/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F.)
oTotPag1:ResetPage()

//Secao 5 - Relacao de clientes com operacoes isentas - Operacoes efetuadas no estrangeiro
oEstrang := TRSection():New(oReport,OemToAnsi(STR0015),{"SM0"},aOrdem,,)	//"Operações efetuadas no estrangeiro"
oEstrang:SetLineStyle()
TRCell():New(oEstrang,"nEstrang"	,"SM0",OemToAnsi(STR0016),	"@E 999,999,999,999.99"	,020,,)	//"Operações efetuadas no estrangeiro"

Return oReport
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Gustavo G. Rueda      ³ Data ³22/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Funcao que gera o relatorio pre-definido                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oReport - Objeto TReport                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,nMVLIMCLI)
Local 	oContr		:= oReport:Section(1)
Local 	oMov		:= oReport:Section(2)
Local 	oOpEst		:= oReport:Section(3)
Local 	oMovEx		:= oReport:Section(4)
Local 	oEstrang	:= oReport:Section(5)
Local 	oTotal		:= oReport:Section(6)
Local	cPeriodo	:=	FormDate(MV_PAR01)+" a "+FormDate(MV_PAR02)
Local 	cCondicao	:= "SM0->M0_CODFIL == '" + cFilAnt + "' .And. SM0->M0_CODIGO == '" + cEmpAnt + "'"
Local	aTMP		:=	{}
Local	lGerou		:=	.F.
Local	nOpEst		:=	0
Local	nEstrang	:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)

oContr:SetFilter(cCondicao)
oOpEst:SetFilter(cCondicao)
oEstrang:SetFilter(cCondicao)
oTotal:SetFilter(cCondicao)
MakeAdvplExpr(oReport:uParam)

//Monta e alimenta o arquivo de trabalho
TempCLI(1,oReport,@aTMP,.T., MV_PAR01, MV_PAR02)

dbSelectArea("TMP")
oReport:SetMeter(TMP->(LastRec()))

oContr:Cell("cPeriodo"):SetBlock({|| cPeriodo }) 
oContr:Init()
oContr:Print()
oContr:Finish()

lGerou	:=	.F.
oReport:ThinLine()
oReport:SkipLine()
oReport:SkipLine()
oReport:PrintText(STR0018)	//"Operações efetuadas com clientes nacionais"
oReport:ThinLine()
oMov:Init()
TMP->(dbGoTop())
Do While !oReport:Cancel() .And. !TMP->(Eof())

	If oReport:Cancel()
		Exit
	EndIf
       
    oMov:IncMeter()
	If 	Empty(TMP->TMP_DE)
	
		//Inferior a 5000 entra em um quadro especifico
		If TMP->TMP_VLR<nMVLIMCLI
			nOpEst	+=	TMP->TMP_VLR
		Else
			oMov:PrintLine()
			lGerou	:=	.T.
		EndIf
	EndIf

	TMP->(dbSkip())
Enddo
If !lGerou
	oReport:PrintText(STR0019)	//"*** Sem informação ***"
EndIf
oMov:Finish()

oOpEst:Cell("nOpEst"):SetBlock({|| nOpEst }) 
oOpEst:Init()
oOpEst:Print()
oOpEst:Finish()


lGerou	:=	.F.
oReport:SkipLine()
oReport:SkipLine()
oReport:SkipLine()
oReport:PrintText(STR0020)	//"Exportação de bens"
oReport:ThinLine()
oMovEx:Init()
TMP->(dbGoTop())
Do While !oReport:Cancel() .And. !TMP->(Eof())       

	If oReport:Cancel()
		Exit
	EndIf
	
    oMovEx:IncMeter()
	If 	!Empty(TMP->TMP_DE)
		lGerou	:=	.T.
		oMovEx:PrintLine()
	EndIf

	TMP->(dbSkip())
Enddo
If !lGerou
	oReport:PrintText(STR0019)	//"*** Sem informação ***"
EndIf
oMovEx:Finish()

//oEstrang:Cell("nEstrang"):SetBlock({|| nEstrang }) 
//oEstrang:Init()
//oEstrang:Print()
//oEstrang:Finish()

//Apaga o arquivo de trabalho gerado
TempCLI(2,,aTMP)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TempCLI   ³ Autor ³ Gustavo G. Rueda      ³ Data ³22/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Funcao que monta e alimenta o arquivo de trabalho com base  ³±±
±±³          ³ no SF3.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc - 1=Cria e alimenta, 2=Apaga                           ³±±
±±³          ³oReport - Objeto TReport                                    ³±±
±±³          ³aTMP - Array que retorna o alias e o nome fisico do arquivo ³±±
±±³          ³ de trabalho.                                               ³±±
±±³          ³lRelat - Flag que indica se a chamada da funcao e do relato-³±±
±±³          ³ rio ou nao.                                                ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TempCLI(nOpc,oReport,aTMP,lRelat, dDataDe, dDataAte)
Local	cAls		:=	GetNextAlias()
Local	nTam		:=	0
Local	aStr		:=	{}
Local	nSeqExp		:=	0
Local	nSeqNac		:=	0
Local	cMVOPEST	:=	GetNewPar("MV_OPEST","MO")
Local	cChave		:=	""
Local	lExpBens	:=	.F.

If nOpc==1
	aAdd(aStr,{"TMP_SEQ",	"C",	005,	0})
	nTam	:=	TamSx3("A1_CGC")[1]
	aAdd(aStr,{"TMP_NIF",	"C",	nTam,	0})
	nTam	:=	TamSx3("F2_DECLEXP")[1]
	aAdd(aStr,{"TMP_DE",	"C",	nTam,	0})
	aAdd(aStr,{"TMP_VLR",	"N",	018,	2})	
	aAdd(aStr,{"TMP_EXP",	"N",	018,	2})	
	//
	cArq	:=	CriaTrab (aStr)
	dbUseArea (.T., __LocalDriver, cArq, "TMP")
	IndRegua ("TMP", cArq, "TMP_NIF+TMP_DE")
	
	aTMP	:=	{"TMP",cArq}
	

	BeginSql Alias cAls
		SELECT A1_CGC CGC, A1_EST EST, F2_CLIENTE, F2_LOJA, F2_DOC, F2_SERIE, F2_DECLEXP, B1_TIPO, D2_TOTAL
		
		FROM %table:SF2% SF2, %table:SA1% SA1, %table:SD2% SD2, %table:SB1% SB1
		
		WHERE SF2.%NotDel%						   		AND
			SA1.%NotDel%						   		AND
			SD2.%NotDel%						   		AND
			SB1.%NotDel%						   		AND
			
			SF2.F2_FILIAL	=	%xFilial:SF2%	   		AND
			SF2.F2_EMISSAO 	>= 	%Exp:Dtos(dDataDe)% 	AND 
			SF2.F2_EMISSAO 	<= 	%Exp:Dtos(dDataAte)% 	AND
			SF2.F2_TIPO		<>	'B'						AND
			
			SA1.A1_FILIAL	=  %xFilial:SA1% 			AND
			SA1.A1_COD   	= 	SF2.F2_CLIENTE 			AND
			SA1.A1_LOJA    	=   SF2.F2_LOJA				AND
			
			SD2.D2_FILIAL	=	%xFilial:SD2% 			AND
			SD2.D2_DOC		=	SF2.F2_DOC	 			AND
			SD2.D2_SERIE	=	SF2.F2_SERIE 			AND
			SD2.D2_CLIENTE	=	SF2.F2_CLIENTE			AND
			SD2.D2_LOJA		=	SF2.F2_LOJA 			AND
			
			SB1.B1_FILIAL	=	%xFilial:SB1% 			AND
			SB1.B1_COD		=	SD2.D2_COD				AND

			(SELECT SUM(F3_EXENTAS) FROM %table:SF3% SF3 WHERE SF3.%NotDel% AND SF3.F3_FILIAL = %xFilial:SF3% AND 
	   		SF3.F3_NFISCAL = SF2.F2_DOC AND SF3.F3_SERIE = SF2.F2_SERIE AND SF3.F3_CLIEFOR = SF2.F2_CLIENTE AND 
			SF3.F3_LOJA = SF2.F2_LOJA AND SF3.F3_TIPOMOV='V')>0
			
		UNION
		
		SELECT A2_CGC CGC, A2_EST EST, F2_CLIENTE, F2_LOJA, F2_DOC, F2_SERIE, F2_DECLEXP, B1_TIPO, D2_TOTAL
		
		FROM %table:SF2% SF2, %table:SA2% SA2, %table:SD2% SD2, %table:SB1% SB1
		
		WHERE SF2.%NotDel%						   		AND
			SA2.%NotDel%						   		AND
			SD2.%NotDel%						   		AND
			SB1.%NotDel%						   		AND
			
			SF2.F2_FILIAL	=	%xFilial:SF2%	   		AND
			SF2.F2_EMISSAO 	>= 	%Exp:Dtos(dDataDe)% 	AND 
			SF2.F2_EMISSAO 	<= 	%Exp:Dtos(dDataAte)% 	AND
			SF2.F2_TIPO		=	'B'						AND
			
			SA2.A2_FILIAL	=  %xFilial:SA2% 			AND
			SA2.A2_COD   	= 	SF2.F2_CLIENTE 			AND
			SA2.A2_LOJA    	=   SF2.F2_LOJA				AND
			
			SD2.D2_FILIAL	=	%xFilial:SD2% 			AND
			SD2.D2_DOC		=	SF2.F2_DOC	 			AND
			SD2.D2_SERIE	=	SF2.F2_SERIE 			AND
			SD2.D2_CLIENTE	=	SF2.F2_CLIENTE			AND
			SD2.D2_LOJA		=	SF2.F2_LOJA 			AND
			
			SB1.B1_FILIAL	=	%xFilial:SB1% 			AND
			SB1.B1_COD		=	SD2.D2_COD				AND
			
			(SELECT SUM(F3_EXENTAS) FROM %table:SF3% SF3 WHERE SF3.%NotDel% AND SF3.F3_FILIAL = %xFilial:SF3% AND 
	   		SF3.F3_NFISCAL = SF2.F2_DOC AND SF3.F3_SERIE = SF2.F2_SERIE AND SF3.F3_CLIEFOR = SF2.F2_CLIENTE AND 
			SF3.F3_LOJA = SF2.F2_LOJA AND SF3.F3_TIPOMOV='V')>0
			
		ORDER BY 1
	EndSql
	
	//GetLastQuery()[2] 
	
	TMP->(dbSetOrder(1))
	
	If lRelat
		oReport:SetMeter((cAls)->(LastRec()))
	EndIf
	
	While !(cAls)->(Eof())
		 
		If lRelat
			oReport:IncMeter()
		EndIf
		
		//INTRACOMUNITARIO/EXTRACOMUNITARIO e NAO considerar SERVICOS(Idendificado pelo B1_TIPO) e com o NUMERO DA DECLARACAO DE EXPORTACAO
		If (lExpBens := AllTrim((cAls)->EST)$"98/99" .And. !AllTrim((cAls)->B1_TIPO)$cMVOPEST .And. !Empty((cAls)->F2_DECLEXP))
			cChave	:=	PadR("",TamSx3("A1_CGC")[1])+(cAls)->F2_DECLEXP
		Else
			cChave	:=	PadR(aRetDig((cAls)->CGC,.F.),TamSx3("A1_CGC")[1])+PadR("",TamSx3("F2_DECLEXP")[1])
		EndIf
		
		If TMP->(dbSeek(cChave))
			RecLock("TMP",.F.)
		Else
			RecLock("TMP",.T.)
			If lExpBens
				TMP->TMP_DE		:=	(cAls)->F2_DECLEXP
				TMP->TMP_SEQ	:=	StrZero(nSeqExp++,5)
			Else
				TMP->TMP_NIF	:=	PadR(aRetDig((cAls)->CGC,.F.),TamSx3("A1_CGC")[1])
				TMP->TMP_SEQ	:=	StrZero(nSeqNac++,5)
			EndIf
		EndIf

		If lExpBens
			TMP->TMP_EXP	+=	(cAls)->D2_TOTAL		//EXPORTACAO
		Else
			TMP->TMP_VLR	+=	(cAls)->D2_TOTAL		//OPERACOES NACIONAIS
		EndIf
		MsUnLock()
		FkCommit()	
		
		(cAls)->(dbSkip())
	End
	
	(cAls)->(dbCloseArea())
Else
	If File(aTMP[2]+GetDBExtension())
		dbSelectArea(aTMP[1])
		dbCloseArea()
		Ferase(aTMP[2]+GetDBExtension())
		Ferase(aTMP[2]+OrdBagExt())
	Endif	
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSx1 ³ Autor ³ Gustavo G. Rueda      ³ Data ³22/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Funcao que efetua ajustes nas perguntas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPerg - Nome do grupo de perguntas                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)
Local aHelpP 	:= {}
Local aHelpE 	:= {}
Local aHelpS	:= {}

cPerg		:=	PadR(cPerg,Len(SX1->X1_GRUPO))
	
Aadd( aHelpP,"Informe a data inicial para geração das ")
Aadd( aHelpP,"informações. Data informativa, que será ")
Aadd( aHelpP,"impressa para indicar o período do      ")
Aadd( aHelpP,"relatório.                              ")
aHelpS := aHelpE := aHelpP
PutSx1(cPerg,"01","Data inicial","Data inicial","Data inicial","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpP,aHelpE,aHelpS)
	
aHelpP 	:= {}
aHelpE 	:= {}
aHelpS	:= {}
Aadd( aHelpP,"Informe a data final para geração das   ")
Aadd( aHelpP,"informações. Data informativa, que será ")
Aadd( aHelpP,"impressa para indicar o período do      ")
Aadd( aHelpP,"relatório.                              ")
aHelpS := aHelpE := aHelpP
PutSx1(cPerg,"02","Data final","Data final","Data final","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpP,aHelpE,aHelpS)

Return