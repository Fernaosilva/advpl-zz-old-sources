#INCLUDE "CTBR390.CH"
#Include "PROTHEUS.CH"


// 17/08/2009 -- Filial com mais de 2 caracteres


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR390	³ Autor ³ Cicero J. Silva   	³ Data ³ 24.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cadastro de Orcamentos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³                    					                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR390()

Local aArea := GetArea()
Local oReport

Private cPerg  := "CTR390"
PRIVATE oTRF1
PRIVATE oTRF2
PRIVATE cNormal := ""

CTBR390SX1()
//??????????????????????????????????????????????????????????????????????
//? Variaveis utilizadas para parametros       							?
//? mv_par01    Orcamento De           									?
//? mv_par02    Orcamento Ate          									?
//? mv_par03    Calendario De          									?
//? mv_par04    Calendario Ate         									?
//? mv_par05    Moeda De               									?
//? mv_par06    Moeda Ate              									?
//? mv_par07    Revisao De               								?
//? mv_par08    Revisao Ate              								?
//? mv_par09 	Status Listados = Aberto/Gerado Saldo/Revisado/Todos	?
//? mv_par10 	Filtra Por = Periodo/Data/Ambas/Nenhum               	?
//? mv_par11    Periodo De             									?
//? mv_par12    Periodo Ate            									?
//? mv_par13    Data Inicial           									?
//? mv_par14    Data Final             									?
//? mv_par15    Valores Zerados        									?
//???????????????????????????????????????????????????????????????????????

Pergunte("CTR390",.T.) // Precisa ativar as perguntas antes das definicoes.

If FindFunction("TRepInUse") .And. TRepInUse()
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Else
	CTBR390R3() // Executa versão anterior do fonte
Endif
	
RestArea(aArea)

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  27/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1 - Indica se esta sendo chamado da rotina de consulta º±±
±±º          ³         da visao gerencial                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oCabecOrc 
Local oLinhaOrc
Local oBreak1
Local lImpDesc      := IIF(mv_par17 == 1 .Or. mv_par18 == 1 .Or. mv_par19 == 1 .Or. mv_par20 == 1,.T.,.F.)

#IFNDEF TOP
	Local cAliasCV1 := "CV1"	
#ELSE
	Local cAliasCV1 := GetNextAlias()
#ENDIF

oReport:= TReport():New("CTBR390",STR0003,cPerg, {|oReport| ReportPrint(oReport,cAliasCV1)},STR0001+" "+STR0002)//"Listagem do Cadastro de Orcamentos"##"Este programa ira emitir o cadastro de Orcamentos."##""
oReport:SetLandScape(.F.)    
oReport:SetTotalInLine(.F.)
oReport:EndPage(.T.)
oReport:ParamReadOnly() 

oCabecOrc := TRSection():New(oReport,STR0015,{"CV1"},/*aOrdem*/)//"Orcamento"

TRCell():New(oCabecOrc,"CV1_ORCMTO","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCabecOrc,"CV1_DESCRI","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCabecOrc,"CV1_CALEND","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCabecOrc,"CV1_MOEDA" ,"CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCabecOrc,"CV1_REVISA","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCabecOrc,"CV1_SEQUEN","CV1",STR0020	  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Linha"

oCabecOrc:SetTotalInLine(.F.)
oCabecOrc:SetTotalText(STR0017) //"Total do orcamento"

oLinhaOrc := TRSection():New(oCabecOrc,STR0016,{"CV1"},/*aOrdem*/)    //"Detalhes"

TRCell():New(oLinhaOrc,"CV1_CT1INI","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CT1INI ),fAtulCond("CT1INI",(cAliasCV1)->CV1_CT1INI),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CT1FIM","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CT1FIM ),fAtulCond("CT1FIM",(cAliasCV1)->CV1_CT1FIM),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CTTINI","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CTTINI ),fAtulCond("CTTINI",(cAliasCV1)->CV1_CTTINI),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CTTFIM","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CTTFIM ),fAtulCond("CTTFIM",(cAliasCV1)->CV1_CTTFIM),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CTDINI","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CTDINI ),fAtulCond("CTDINI",(cAliasCV1)->CV1_CTDINI),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CTDFIM","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CTDFIM ),fAtulCond("CTDFIM",(cAliasCV1)->CV1_CTDFIM),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CTHINI","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CTHINI ),fAtulCond("CTHINI",(cAliasCV1)->CV1_CTHINI),"") }*/)
TRCell():New(oLinhaOrc,"CV1_CTHFIM","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| IIF( !Empty( (cAliasCV1)->CV1_CTHFIM ),fAtulCond("CTHFIM",(cAliasCV1)->CV1_CTHFIM),"") }*/)
TRCell():New(oLinhaOrc,"CV1_PERIOD","CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLinhaOrc,"CV1_DTINI" ,"CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oLinhaOrc,"CV1_DTFIM" ,"CV1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oLinhaOrc,"CV1_VALOR" ,"CV1",STR0018,"",/*Tamanho*/,/*lPixel*/ ,{|| fAtulValor( (cAliasCV1)->CV1_CT1INI,(cAliasCV1)->CV1_CT1FIM,; 
																											(cAliasCV1)->CV1_CTTINI,(cAliasCV1)->CV1_CTTFIM,;
																											 (cAliasCV1)->CV1_CTDINI,(cAliasCV1)->CV1_CTDFIM,;
																											  (cAliasCV1)->CV1_CTHINI,(cAliasCV1)->CV1_CTHFIM,(cAliasCV1)->CV1_VALOR ) })
oLinhaOrc:SetTotalInLine(.F.)
oLinhaOrc:SetHeaderPage()

bTRSoma  := { || IIf(MV_PAR16==1,(cAliasCV1)->CV1_VALOR,ABS((cAliasCV1)->CV1_VALOR)) }
bTRPrin1  := { || ValorCTB(oTRF1:GetValue()*IIF(cNormal$"1D",-1,1),,,17,2,MV_PAR16==1,"","",,,,,,,.F.) }

bTBreak1 := { || (cAliasCV1)->CV1_ORCMTO+(cAliasCV1)->CV1_CALEND+(cAliasCV1)->CV1_MOEDA+(cAliasCV1)->CV1_REVISA+(cAliasCV1)->CV1_SEQUEN}
oBreak1 := TRBreak():New (oReport,bTBreak1,STR0019, /*[ lTotalInLine ]*/ )  //"Orcado"

oTRF1	:= TRFunction():New(oLinhaOrc:Cell("CV1_VALOR"),nil,"SUM"		,oBreak1,/*Tit*/,/*cPic*/,bTRSoma,.F.,.F.,.F.,oLinhaOrc)
oTRF1:disable()
TRFunction():New(oLinhaOrc:Cell("CV1_VALOR"),nil,"ONPRINT"	,oBreak1,/*Tit*/,""		 ,bTRPrin1,.F.,.F.,.F.,oLinhaOrc)

bTRPrin2  := { || ValorCTB(oTRF2:GetValue(),,,17,2,MV_PAR16==1,"","",,,,,,,.F.) }
bTBreak2 := { || (cAliasCV1)->CV1_ORCMTO+(cAliasCV1)->CV1_CALEND+(cAliasCV1)->CV1_MOEDA+(cAliasCV1)->CV1_REVISA }
oBreak2 := TRBreak():New (oReport,bTBreak2,STR0017, /*[ lTotalInLine ]*/ ) 

oTRF2 := TRFunction():New(oLinhaOrc:Cell("CV1_VALOR"),nil,"SUM",oBreak2,/*Titulo*/,/*cPicture*/,bTRSoma,.F.,.F.,.F.,oLinhaOrc)
oTRF2:disable()
TRFunction():New(oLinhaOrc:Cell("CV1_VALOR"),nil,"ONPRINT",oBreak2,/*Titulo*/,/*cPicture*/,bTRPrin2,.F.,.F.,.F.,oLinhaOrc)


Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintº Autor ³ Cicero J. Silva    º Data ³  27/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±³          ³ Imprime o relatorio do cadastro de plano gerencial         ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ReportPrint(oReport,cAliasCV1,lImpDesc)                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasCV1)

Local oCabecOrc  := oReport:Section(1)
Local oLinhaOrc  := oReport:Section(1):Section(1)
Local oBreak3

Local lCusto  	:= CtbMovSaldo("CTT")
Local lItem	  	:= CtbMovSaldo("CTD")
Local lCLVL	  	:= CtbMovSaldo("CTH")

Local lImpDescConta := IIF(mv_par17 == 1,.T.,.F.)
Local lImpDescCusto := IIF(mv_par18 == 1,.T.,.F.)
Local lImpDescItem  := IIF(mv_par19 == 1,.T.,.F.)
Local lImpDescClvlr := IIF(mv_par20 == 1,.T.,.F.)
Local lImpDesc      := IIF(mv_par17 == 1 .Or. mv_par18 == 1 .Or. mv_par19 == 1 .Or. mv_par20 == 1,.T.,.F.)

#IFNDEF TOP
	Local cCondicao := ""
#ELSE
	Local cWhere := ""
#ENDIF

Local cCT1INI
Local cCT1FIM
Local cCTTINI
Local cCTTFIM
Local cCTDINI
Local cCTDFIM
Local cCTHINI
Local cCTHFIM
Local cMoeda

Local bQueb		:=	{|| (fRetDesc(lImpDescConta,lImpDescCusto,lImpDescItem,lImpDescClvlr,;
							    cCT1INI,cCT1FIM,cCTTINI,cCTTFIM,cCTDINI,cCTDFIM,cCTHINI,cCTHFIM,cMOEDA,oReport),;
								cCT1INI := (cAliasCV1)->CV1_CT1INI,;
								cCT1FIM := (cAliasCV1)->CV1_CT1FIM,;
								cCTTINI := (cAliasCV1)->CV1_CTTINI,;
								cCTTFIM := (cAliasCV1)->CV1_CTTFIM,;
								cCTDINI := (cAliasCV1)->CV1_CTDINI,;
								cCTDFIM := (cAliasCV1)->CV1_CTDFIM,;
								cCTHINI := (cAliasCV1)->CV1_CTHINI,;
								cCTHFIM := (cAliasCV1)->CV1_CTHFIM,;
								cMOEDA := (cAliasCV1)->CV1_MOEDA ) }
								



dbSelectArea("CV1")
dbSetOrder(1) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oCabecOrc:BeginQuery()	//Section(1)

	cWhere :="%"

		If mv_par09 == 1		//Status Aberto
			cWhere 	+= " AND CV1_STATUS = '1' "
		ElseIf mv_par09 == 2	//Status Gerado Saldo
			cWhere	+= " AND CV1_STATUS = '2' "
		ElseIf mv_par09 == 3	//Status Revisado	
			cWhere	+= " AND CV1_STATUS = '3' "
		EndIf
		
		If mv_par10 == 1	//Se filtra por data 
			cWhere	+= " AND CV1_DTINI >= '" + DTOS(mv_par13) + "' "
			cWhere	+= " AND CV1_DTFIM <= '" + DTOS(mv_par14) + "' "					
		ElseIf mv_par10 == 2 //Se filtra por periodo
			cWhere	+= " AND CV1_PERIOD >= '" + mv_par11 + "' "
			cWhere	+= " AND CV1_PERIOD <= '" + mv_par12 + "' "
		ElseIf mv_par10 == 3 //Se filtra por periodo e por data
			cWhere	+= " AND CV1_PERIOD >= '" + mv_par11 + "' "
			cWhere	+= " AND CV1_PERIOD <= '" + mv_par12 + "' "
			cWhere	+= " AND CV1_DTINI >= '" + DTOS(mv_par13) + "' "
			cWhere	+= " AND CV1_DTFIM <= '" + DTOS(mv_par14) + "' "
		EndIf
		If mv_par15 == 2
			cWhere	+= " AND CV1_VALOR > 0"					
		EndIf		
	
	cWhere +="%"	

	BeginSql Alias cAliasCV1

	SELECT CV1.*
	
	FROM %table:CV1% CV1
	
	WHERE CV1_FILIAL = %xFilial:CV1% AND 
		  CV1_ORCMTO >= %Exp:mv_par01% AND 
		  CV1_ORCMTO <= %Exp:mv_par02% AND 	 	  
		  CV1_CALEND >= %Exp:mv_par03% AND 
		  CV1_CALEND <= %Exp:mv_par04% AND 
  		  CV1_MOEDA  >= %Exp:mv_par05% AND 
		  CV1_MOEDA  <= %Exp:mv_par06% AND 
  		  CV1_REVISA >= %Exp:mv_par07% AND 
		  CV1_REVISA <= %Exp:mv_par08% AND 		  
		  CV1.%NotDel% 
		  %Exp:cWhere%
		  
	ORDER BY %Order:CV1% 
			
	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oCabecOrc:EndQuery(/*Array com os parametros do tipo Range*/)

#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr( oReport:uParam )

	    cCondicao := " ( CV1_FILIAL == '" + xFilial("CV1") + "' .And. "
		cCondicao += "   CV1_ORCMTO >= '" + mv_par01 + "' .And. "
		cCondicao += "   CV1_ORCMTO <= '" + mv_par02 + "' .And. "
		cCondicao += "   CV1_CALEND >= '" + mv_par03 + "' .And. "
		cCondicao += "   CV1_CALEND <= '" + mv_par04 + "' .And. "
		cCondicao += "   CV1_MOEDA  >= '" + mv_par05 + "' .And. "
		cCondicao += "   CV1_MOEDA  <= '" + mv_par06 + "' .And. "
		cCondicao += "   CV1_REVISA >= '" + mv_par07 + "' .And. "
		cCondicao += "   CV1_REVISA <= '" + mv_par08 + "')"
		
		If mv_par09 == 1		//Status Aberto
			cCondicao 	+= " .And. CV1_STATUS == '1' "
		ElseIf mv_par09 == 2	//Status Gerado Saldo
			cCondicao	+= " .And. CV1_STATUS == '2' "
		ElseIf mv_par09 == 3	//Status Revisado	
			cCondicao	+= " .And. CV1_STATUS == '3' "
		EndIf
		
		If mv_par10 == 1	//Se filtra por data 
			cCondicao	+= " .And. CV1_DTINI >= '" + DTOS(mv_par13) + "'"
			cCondicao	+= " .And. CV1_DTFIM <= '" + DTOS(mv_par14) + "'"
		ElseIf mv_par10 == 2 //Se filtra por periodo
			cCondicao	+= " .And. CV1_PERIOD >= '" + mv_par11 + "'"
			cCondicao	+= " .And. CV1_PERIOD <= '" + mv_par12 + "'"
		ElseIf mv_par10 == 3 //Se filtra por periodo e por data
			cCondicao	+= " .And. CV1_PERIOD >= '" + mv_par11 + "'"
			cCondicao	+= " .And. CV1_PERIOD <= '" + mv_par12 + "'"
			cCondicao	+= " .And. CV1_DTINI >= '" + DTOS(mv_par13) + "'"
			cCondicao	+= " .And. CV1_DTFIM <= '" + DTOS(mv_par14) + "'"
		EndIf 
		
		If mv_par15 == 2
			cCondicao	+= " .And. CV1_VALOR > '0'"					
		EndIf		

		oLinhaOrc:SetRelation( {|| xFilial("CV1")+CV1_ORCMTO+CV1_CALEND+CV1_MOEDA+CV1_REVISA+CV1_SEQUEN},"CV1",1,.T.)

#ENDIF		

oLinhaOrc:SetParentQuery()
oLinhaOrc:SetParentFilter( { |cParam| (cAliasCV1)->CV1_FILIAL+(cAliasCV1)->CV1_ORCMTO+(cAliasCV1)->CV1_CALEND+(cAliasCV1)->CV1_MOEDA+(cAliasCV1)->CV1_REVISA+(cAliasCV1)->CV1_SEQUEN == cParam },{ || (cAliasCV1)->CV1_FILIAL+(cAliasCV1)->CV1_ORCMTO+(cAliasCV1)->CV1_CALEND+(cAliasCV1)->CV1_MOEDA+(cAliasCV1)->CV1_REVISA+(cAliasCV1)->CV1_SEQUEN })// SERVE PARA IMPRIMIR O TITULO DA SECAO PAI

cCT1INI := (cAliasCV1)->CV1_CT1INI
cCT1FIM := (cAliasCV1)->CV1_CT1FIM
cCTTINI := (cAliasCV1)->CV1_CTTINI
cCTTFIM := (cAliasCV1)->CV1_CTTFIM
cCTDINI := (cAliasCV1)->CV1_CTDINI
cCTDFIM := (cAliasCV1)->CV1_CTDFIM
cCTHINI := (cAliasCV1)->CV1_CTHINI
cCTHFIM := (cAliasCV1)->CV1_CTHFIM
cMOEDA  := (cAliasCV1)->CV1_MOEDA


If lImpDesc
	oBreak3 := TRBreak():New ( oLinhaOrc , { || (cAliasCV1)->CV1_ORCMTO+(cAliasCV1)->CV1_CALEND+(cAliasCV1)->CV1_MOEDA+(cAliasCV1)->CV1_REVISA } , "Total do Orcamento " , /*[ lTotalInLine ]*/ )                         
	oBreak3:OnBreak( bQueb )
EndIf

oCabecOrc:Print()

Return                                                                          

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fRetDesc  ºAutor  ³Cicero J. Silva     º Data ³  27/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a descricao, da conta contabil, item, centro de     º±±
±±º          ³custo ou classe valor                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR390                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fRetDesc(lImpDescConta,lImpDescCusto,lImpDescItem,lImpDescClvlr,;
						 cCT1INI,cCT1FIM,cCTTINI,cCTTFIM,cCTDINI,cCTDFIM,cCTHINI,cCTHFIM,cMoeda,oReport)

Local aArea := GetArea()
Local cDscCT1Ini	:= ""
Local cDscCT1Fim	:= ""
Local cDscCTTIni	:= ""
Local cDscCTTFim	:= ""
Local cDscCTDIni	:= ""
Local cDscCTDFim	:= ""
Local cDscCTHIni	:= ""
Local cDscCTHFim	:= ""

    oReport:ThinLine() 

    //Se imprime a descricao da conta, c.custo, item ou classe de valor			 		
	If mv_par17 == 1//lImpDescConta   
		dbSelectArea("CT1")      			                                  
		dbSetOrder(1)  
		If !Empty(cCT1INI)
			If MsSeek(xFilial("CT1")+cCT1INI,.F.)
				cDscCT1Ini	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
				If cCT1INI <> cCT1FIM
					If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
						cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" +  cMoeda))
					EndIf
				Else 
					cDscCT1Fim	:= ""
				EndIf													
			EndIf
		ElseIf !Empty(cCT1FIM)
			cDscCT1Ini	:= ""
			If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
				cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" +  cMoeda))
			EndIf				
		EndIf
		If cDscCT1Ini <> "" .Or. cDscCT1Fim <> ""
			If cDscCT1Ini <> cDscCT1Fim .And. cDscCT1Fim <> ""
				oReport:PrintText(STR0010 + ": " + cDscCT1Ini + STR0014 +cDscCT1Fim)//"Conta Contabil"	 "a"		
			Else
				oReport:PrintText(STR0010 + ": " + cDscCT1Ini)//"Conta Contabil"
			EndIf           
		EndIf
	EndIf

	If mv_par18 == 1//lImpDescCusto
		dbSelectArea("CTT")      			                                  				
		dbSetOrder(1)				
		If !Empty(cCTTINI)
			If MsSeek(xFilial("CTT")+cCTTINI,.F.)
				cDscCTTIni	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
				If cCTTINI <> cCTTFIM
					If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
						cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
					EndIf
				Else 
					cDscCTTFim	:= ""
				EndIf													
			EndIf				
		ElseIf !Empty(cCTTFIM)
			cDscCTTIni	:= ""				
			If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
				cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
			EndIf				
		EndIf    
		If cDscCTTIni <> "" .Or. cDscCTTFim <> ""				
			If cDscCTTIni <> cDscCTTFim  .And. cDscCTTFim <> ""
				oReport:PrintText(AllTrim(CtbSayApro("CTT")) + ": " +cDscCTTIni + STR0014 +cDscCTTFim)//	 "a"
			Else
				oReport:PrintText(AllTrim(CtbSayApro("CTT")) + ": " +  cDscCTTIni )
			EndIf           
		EndIf
	EndIf
					
	If mv_par19 == 1//lImpDescItem
		dbSelectArea("CTD")      			                                  				
		dbSetOrder(1)				
		If !Empty(cCTDINI)				
			If MsSeek(xFilial("CTD")+cCTDINI,.F.)
				cDscCTDIni	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
				If cCTDINI <> cCTDFIM
					If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
						cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
					EndIf
				Else 
					cDscCTDFim	:= ""
				EndIf													
			EndIf				
		ElseIf !Empty(cCTDFIM)
			cDscCTDIni	:= ""
			If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
				cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
			EndIf					
		EndIf
		If cDscCTDIni <> "" .Or. cDscCTDFim <> ""								
			If cDscCTDIni <> cDscCTDFim  .And. cDscCTDFim <> ""
				oReport:PrintText(AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni + STR0014 +cDscCTDFim)//	 "a"		
			Else
				oReport:PrintText(AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni )
			EndIf           
		EndIf
	EndIf
			
	If mv_par20 == 1//lImpDescClvlr
		dbSelectArea("CTH")      			                                  				
		dbSetOrder(1)				
		If !Empty(cCTHINI)
			If MsSeek(xFilial("CTH")+cCTHINI,.F.)
				cDscCTHIni	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
				If cCTHINI <> cCTHFIM
					If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
						cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
					EndIf
				Else 
					cDscCTHFim	:= ""
				EndIf													
			EndIf                     
		ElseIf !Empty(cCTHFIM)      
			cDscCTHIni	:= ""				
			If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
				cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
			EndIf					
		EndIf
		If cDscCTHIni <> "" .Or. cDscCTHFim <> ""												
			If cDscCTHIni <> cDscCTHFim  .And. cDscCTHFim <> ""
				oReport:PrintText(AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni + STR0014 +cDscCTHFim )	//	 "a"		
			Else
				oReport:PrintText(AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni )
			EndIf           
		EndIf			        
	EndIf

    oReport:ThinLine() 

RestArea(aArea)

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fAtulValorºAutor  ³Cicero J. Silva     º Data ³  27/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o Valor atualizado com a rotina ValorCTB            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTBR390                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function fAtulValor(CT1INI,CT1FIM,CTTINI,CTTFIM,CTDINI,CTDFIM,CTHINI,CTHFIM,nValor)

Local aArea := GetArea()
Local l2DigAno		:= ( Len( Dtoc(Date()) ) == 8 )	//	Esta utilizando ano com 2 digitos
Local nTamValor	:= If( l2DigAno,15,13 )				//	Se estiver utilizando ano com 4 digitos, limitar o 
//Local cNormal := ""
	
	If !Empty(CT1INI) .Or. !Empty(CT1FIM)
		dbSelectArea("CT1")
		dbSetOrder(1)
		If MsSeek(xFilial("CT1")+CT1INI,.F.)
			cNormal := CT1->CT1_NORMAL
		ElseIf MsSeek(xFilial("CT1")+CT1FIM,.F.)
			cNormal := CT1->CT1_NORMAL			
		Else
			MsSeek(xFilial("CT1")+CT1INI,.T.)
			If CT1->CT1_CONTA >= CT1INI .and. CT1->CT1_CONTA <= CT1FIM
				cNormal := CT1->CT1_NORMAL			
			Endif				
		Endif				
	ElseIf !Empty(CTTINI) .OR. !Empty(CTTFIM)
		dbSelectArea("CTT")
		dbSetOrder(1)
		If MsSeek(xFilial("CTT")+CTTINI,.F.)
			cNormal := CTT->CTT_NORMAL
		ElseIf MsSeek(xFilial("CT1")+CTTFIM,.F.)
			cNormal := CTT->CTT_NORMAL			
		Else
			MsSeek(xFilial("CTT")+CTTINI,.T.)
			If CTT->CTT_CUSTO >= CTTINI .and. CTT->CTT_CUSTO <= CTTFIM
				cNormal := CTT->CTT_NORMAL			
			Endif				
		Endif				
	ElseIf !Empty(CTDINI) .OR. !Empty(CTDFIM)
		dbSelectArea("CTD")
		dbSetOrder(1)
		If MsSeek(xFilial("CTD")+CTDINI,.F.)
			cNormal := CTD->CTD_NORMAL
		ElseIf MsSeek(xFilial("CTD")+CTDFIM,.F.)
			cNormal := CTD->CTD_NORMAL			
		Else
			MsSeek(xFilial("CTD")+CTDINI,.T.)
			If CTD->CTD_ITEM >= CTDINI .and. CTD->CTD_ITEM <= CTDFIM
				cNormal := CTD->CTD_NORMAL			
			Endif				
		Endif				
	ElseIf !Empty(CTHINI) .OR. !Empty(CTHFIM)
		dbSelectArea("CTH")
		dbSetOrder(1)
		If MsSeek(xFilial("CTH")+CTHINI,.F.)
			cNormal := CTH->CTH_NORMAL
		ElseIf MsSeek(xFilial("CTH")+CTHFIM,.F.)
			cNormal := CTH->CTH_NORMAL			
		Else
			MsSeek(xFilial("CTH")+CTHINI,.T.)
			If CTH->CTH_CLVL >= CTHINI .and. CTH->CTH_CLVL <= CTHFIM
				cNormal := CTH->CTH_NORMAL			
			Endif				
		Endif				
	Endif

	nCV1Valor := nValor
	If cNormal$"1D"
		nCV1Valor := nValor * -1
	Endif

    nValor := ValorCTB(nCV1Valor,,,nTamValor,2,.T.,"",cNORMAL,,,,,,,.F.)

RestArea(aArea)

Return nValor

/*
--------------------------------------------------------V RELESE 3 V---------------------------------------------------------------- 
*/

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CTBR390R3  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 21.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cadastro de Orcamentos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR390R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL cString 	:= "CV1"
LOCAL cDesc1    := STR0001 // "Este programa ira emitir o cadastro de Orcamentos."
LOCAL cDesc2    := STR0002 // ""
LOCAL cDesc3    := ""
LOCAL wnrel

PRIVATE aReturn  := { STR0006, 1,STR0007, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE aLinha   := { }
PRIVATE cPerg    := "CTR390"
PRIVATE nomeprog := "CTBR390"
PRIVATE nLastKey := 0
PRIVATE tamanho  := "G"

PRIVATE titulo  := STR0003 // "Listagem do Cadastro de Orcamentos"
PRIVATE cabec1  
PRIVATE cabec2
PRIVATE nTamanho

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros       							³
//³ mv_par01    Orcamento De           									³
//³ mv_par02    Orcamento Ate          									³
//³ mv_par03    Calendario De          									³
//³ mv_par04    Calendario Ate         									³
//³ mv_par05    Moeda De               									³
//³ mv_par06    Moeda Ate              									³
//³ mv_par07    Revisao De               								³
//³ mv_par08    Revisao Ate              								³
//³ mv_par09 	Status Listados = Aberto/Gerado Saldo/Revisado/Todos	³
//³ mv_par10 	Filtra Por = Periodo/Data/Ambas/Nenhum               	³
//³ mv_par11    Periodo De             									³
//³ mv_par12    Periodo Ate            									³
//³ mv_par13    Data Inicial           									³
//³ mv_par14    Data Final             									³
//³ mv_par15    Valores Zerados        									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)

wnrel := NomeProg
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If nLastKey == 27
	Return
End

SetDefault( aReturn,cString )

nTamanho:=IIf(aReturn[4]==1,15,18)
If nLastKey == 27
   Return
Endif

RptStatus({|lEnd| Ctr390Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ctr390Imp³ Autor ³ Wagner Mobile Costa   ³ Data ³ 21/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o relatorio do cadastro de plano gerencial         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr390IMP(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ctr390Imp(lEnd,wnRel,cString)

LOCAL CbTxt
LOCAL cbCont
Local lCusto  	:= CtbMovSaldo("CTT")
Local lItem	  	:= CtbMovSaldo("CTD")
Local lCLVL	  	:= CtbMovSaldo("CTH")
Local cOrcmto	:= Space(4), cChave, cRevisa, cOrcado := ""
Local nOrcado, nTotOrc := 0.00, cCT1INI, cCT1FIM, cCTTINI, cCTTFIM, cCTDINI	, cCTDFIM, cCTHINI, cCTHFIM, lCabec := .F.
Local cMoeda	:= ""

Local lTraco    	:= .F.
Local cNormal		:= ""
Local bCondicao	:= {||.F.}                  
Local cDscCT1Ini	:= ""
Local cDscCT1Fim	:= ""
Local cDscCTTIni	:= ""
Local cDscCTTFim	:= ""
Local cDscCTDIni	:= ""
Local cDscCTDFim	:= ""
Local cDscCTHIni	:= ""
Local cDscCTHFim	:= ""
Local l2DigAno		:= ( Len( Dtoc(Date()) ) == 8 )	//	Esta utilizando ano com 2 digitos
Local nTamValor	:= If( l2DigAno,15,13 )				//	Se estiver utilizando ano com 4 digitos, limitar o 
Local cFilterUser	:= aReturn[7]																	//	tamanho do valor a 13 caracteres.

#IFDEF TOP
	Local aStru 	:= CV1->(dbStruct())
	Local cQuery	:= ""
	Local ni
#ENDIF	

#DEFINE COL_TRACO01  	000
#DEFINE COL_ORCMTO   	001
#DEFINE COL_TRACO02  	010

#DEFINE COL_DESCRI   	011
#DEFINE COL_TRACO03  	061

#DEFINE COL_CALEND    	065
#DEFINE COL_TRACO04  	072

#DEFINE COL_MOEDA    	075
#DEFINE COL_TRACO05  	078

#DEFINE COL_REVISAO  	081
#DEFINE COL_TRACO06  	086

#DEFINE COL_LINHA     	088
#DEFINE COL_TRACO07  	092

#DEFINE COL_COL1I		093
#DEFINE COL_TRACO08  	113

#DEFINE COL_COL1F		114
#DEFINE COL_TRACO09  	134

#DEFINE COL_COL2I		135
#DEFINE COL_TRACO10  	155

#DEFINE COL_COL2F		156
#DEFINE COL_TRACO11  	176

#DEFINE COL_PERIODO 	178
#DEFINE COL_TRACO12  	180

#DEFINE COL_DTINI 		182
#DEFINE COL_TRACO13  	192

#DEFINE COL_DTFIM			193
#DEFINE COL_TRACO14		If( l2DigAno,201,203 )

#DEFINE COL_ORCADO		If( l2DigAno,202,204 )
#DEFINE COL_TRACO15		219

/*
|Orcamento|Descricao                                         |Calendario|Moeda|Revisao|Linha|    Conta Inicial   |    Conta Final     | 1234567890 Inicial |  1234567890 Final  |Per|Data Inicio|Data Final|  Valor Orcado |
|    1234 |12345678901234567890123456789012345678901234567890|   123    |  12 |  003  | 1234|12345678901234567890|12345678901234567890|12345678901234567890|12345678901234567890| 01| 99/99/9999|99/99/9999|9999,999,999.99|
                                                                                                                                                                                                            
*/

cabec1  := STR0004 // "Plano      Ordem Linha   Entidade Gerencial    Entidade Superior Descricao            Normal Classe         Conta Inicial        Conta Final     Centro Custo Inicial   Centro Custo Final Ident. Sld. Formula"
cabec1	:= Stuff(Cabec1, 136, 20, Padc(AllTrim(CtbSayApro("CTT")) + STR0008, 20))
cabec1	:= Stuff(Cabec1, 157, 20, Padc(AllTrim(CtbSayApro("CTT")) + STR0009, 20))

If lItem .And. ! lClVl
	cabec2  := 	"|         |                                                  |"+;
				"          |     |       |     |" + Padr(AllTrim(CtbSayApro("CTD")) +;
				 STR0008, 20) +; //" Inicial"
				"|"        	+ 	Padc(AllTrim(CtbSayApro("CTD")) + STR0009, 20) + "|" +; //" Final"
				"                    |                    |"+;
				"   |           |          |               |"
ElseIf ! lItem .And. lClVl
	cabec2  := 	"|         |                                                  |"+;
				"          |     |       |     |" + Padr(AllTrim(CtbSayApro("CTH")) +;
				 STR0008, 20) +; //" Inicial"
				"|"        	+ 	Padc(CtbSayApro("CTH") + STR0009, 20) + "|" +; //" Final"
				"                    |                    |"+;
				"   |           |          |               |"
ElseIf lItem .And. lClVl				
	cabec2  := 	"|         |                                                  |"+;
				"          |     |       |     |" + Padr(AllTrim(CtbSayApro("CTD")) +;
				STR0008, 20) +; //" Inicial"
				"|" 		+ 	Padc(AllTrim(CtbSayApro("CTD")) + STR0009, 20) +; //" Final"
				"|" 		+ 	Padc(AllTrim(CtbSayApro("CTH")) + STR0008, 20) +; //" Inicial"
				"|" 		+ 	Padc(AllTrim(CtbSayApro("CTH")) + STR0009, 20) + "|" +; //" Final"
				"   |           |          |               |"
Else
	Cabec2	:= ""
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbTxt   := SPACE(10)
cbCont  := 0
li      := 80
m_pag   := 1

dbSelectArea("CV1")
dbSetOrder(1)        

#IFDEF TOP 
	If TcSrvType() != "AS/400"          
		cQuery	:= " SELECT * "
		cQuery	+= " FROM "+ RetSqlName("CV1") 
		cQuery	+= " WHERE CV1_FILIAL = '" + xFilial("CV1") + "' AND "
		cQuery	+= " CV1_ORCMTO >= '" + mv_par01 + "' AND "
		cQuery	+= " CV1_ORCMTO <= '" + mv_par02 + "' AND "		
		cQuery	+= " CV1_CALEND >= '" + mv_par03 + "' AND "
		cQuery	+= " CV1_CALEND <= '" + mv_par04 + "' AND "
		cQuery	+= " CV1_MOEDA 	>= '" + mv_par05 + "' AND "
		cQuery	+= " CV1_MOEDA	<= '" + mv_par06 + "' AND "
		cQuery	+= " CV1_REVISA >= '" + mv_par07 + "' AND "
		cQuery	+= " CV1_REVISA <= '" + mv_par08 + "' AND "		
		
		If mv_par09 == 1		//Status Aberto
			cQuery 	+= " CV1_STATUS = '1' AND "
		ElseIf mv_par09 == 2	//Status Gerado Saldo
			cQuery	+= " CV1_STATUS = '2' AND "
		ElseIf mv_par09 == 3	//Status Revisado	
			cQuery	+= " CV1_STATUS = '3' AND "
		EndIf
		
		If mv_par10 == 1	//Se filtra por data 
			cQuery	+= "CV1_DTINI >= '" + DTOS(mv_par13) + "' AND "
			cQuery	+= "CV1_DTFIM <= '" + DTOS(mv_par14) + "' AND "					
		ElseIf mv_par10 == 2 //Se filtra por periodo
			cQuery	+= "CV1_PERIOD >= '" + mv_par11 + "' AND "
			cQuery	+= "CV1_PERIOD <= '" + mv_par12 + "' AND "					
		ElseIf mv_par10 == 3 //Se filtra por periodo e por data
			cQuery	+= "CV1_PERIOD >= '" + mv_par11 + "' AND "
			cQuery	+= "CV1_PERIOD <= '" + mv_par12 + "' AND "									
			cQuery	+= "CV1_DTINI >= '" + DTOS(mv_par13) + "' AND "
			cQuery	+= "CV1_DTFIM <= '" + DTOS(mv_par14) + "' AND "					
		EndIf
			cQuery	+= " D_E_L_E_T_ = ' '"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! Empty(cFilterUser)
			cQuery += " AND ( " + ADMParSQL(cFilterUser) + " ) "	
		Endif		
	
		cQuery  += " ORDER BY CV1_FILIAL,CV1_ORCMTO,CV1_CALEND,CV1_MOEDA,CV1_REVISA,CV1_SEQUEN,CV1_PERIOD"
		cQuery := ChangeQuery(cQuery)		   		
		
		If ( Select ( "CV1") <> 0 )
			dbSelectArea ( "CV1" )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'CV1',.T.,.F.)		


		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				TCSetField("CV1", aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])				
			Endif
		Next ni
  		
  		dbSelectArea("CV1")		
		dbGotop()

	Else
#ENDIF

	bCondicao	:= { || (CV1->CV1_FILIAL == xFilial("CV1") .And.;
					CV1->CV1_ORCMTO >= mv_par01	.And. CV1->CV1_ORCMTO	<= mv_par02 .And.;
					CV1->CV1_CALEND >= mv_par03	.And. CV1->CV1_CALEND	<= mv_par04 .And.;
					CV1->CV1_MOEDA 	>= mv_par05	.And. CV1->CV1_MOEDA	<= mv_par06 .And.;		
					CV1->CV1_REVISA	>= mv_par07	.And. CV1->CV1_REVISA	<= mv_par08 ) }
					
	dbSelectArea("CV1")           
	dbSetOrder(1)
	MsSeek(xFilial()+mv_par01,.t.)						

#IFDEF TOP 
	EndIf
#ENDIF

						
While ! Eof()
        
	If mv_par15 = 2 .And. CV1->CV1_VALOR = 0
		dbSelectArea("CV1")
		DbSkip()
		Loop
	Endif	

	If lEnd
		@PROW()+1,001 PSAY STR0005 // "CANCELADO PELO OPERADOR"
		Exit
	End
	
	#IFNDEF TOP
		If !Eval(bCondicao) 		
			dbSelectArea("CV1")
			dbSkip()
			Loop
		EndIf  
		
		If 	(mv_par09 == 1 .And. CV1->CV1_STATUS <> '1' ) .Or. ;
			(mv_par09 == 2 .And. CV1->CV1_STATUS <> '2' ) .Or. ;
			(mv_par09 == 3 .And. CV1->CV1_STATUS <> '3' ) 
			dbSelectArea("CV1")
			dbSkip()
			Loop
		EndIf
		
		If mv_par10 == 1 	 //Se filtar por data 
			If CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf
		ElseIf mv_par10 == 2  //Se filtrar por periodo 
			If CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf
		ElseIf mv_par10 == 3 	//Se filtrar por data/periodo
			If (CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 ) .Or. ; 
			   (CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12)			
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf		
		EndIf
			
	#ELSE
		If TcSrvType() == "AS/400"          	
			If !Eval(bCondicao) 		
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf
			
			If 	(mv_par09 == 1 .And. CV1->CV1_STATUS <> '1' ) .Or. ;
				(mv_par09 == 2 .And. CV1->CV1_STATUS <> '2' ) .Or. ;
				(mv_par09 == 3 .And. CV1->CV1_STATUS <> '3' ) 
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf

			If mv_par10 == 1  	//Se filtar por data 
				If CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf
			ElseIf mv_par10 == 2  //Se filtrar por periodo 
				If CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf   
			ElseIf mv_par10 == 3 	//Se filtrar por data/periodo
				If (CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 ) .Or. ; 
				   (CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12)			
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf						
			EndIf			
		EndIf			
	#ENDIF
    
	If li > 58
		CtCGCCabec(,,,Cabec1,Cabec2,mv_par14,Titulo,,"2",Tamanho)
	End

	@li,COL_TRACO01	PSAY "|"
	@li,COL_ORCMTO	PSAY CV1->CV1_ORCMTO

	@li,COL_TRACO02	PSAY "|"
	@li,COL_DESCRI	PSAY CV1->CV1_DESCRI
	@li,COL_TRACO03	PSAY "|"

	@li,COL_CALEND	PSAY CV1->CV1_CALEND
	@li,COL_TRACO04	PSAY "|"
	
	@li,COL_MOEDA 	PSAY CV1->CV1_MOEDA 
	@li,COL_TRACO05	PSAY "|"
	
	@li,COL_REVISAO	PSAY CV1->CV1_REVISA
	@li,COL_TRACO06	PSAY "|"
	
	@li,COL_LINHA  	PSAY CV1->CV1_SEQUEN
	@li,COL_TRACO07	PSAY "|"
	
	cRevisa	:= 	CV1->CV1_FILIAL + CV1->CV1_ORCMTO + CV1->CV1_CALEND + CV1->CV1_MOEDA+;
				CV1->CV1_REVISA
				
	cChave 	:= 	CV1->CV1_FILIAL + CV1->CV1_ORCMTO + CV1->CV1_CALEND + CV1->CV1_MOEDA+;
				CV1->CV1_REVISA + CV1->CV1_SEQUEN
	nOrcado	:= 0.00
	lTraco	:= .F.

	While	CV1->CV1_FILIAL + CV1->CV1_ORCMTO + CV1->CV1_CALEND + CV1->CV1_MOEDA +;
			CV1->CV1_REVISA + CV1->CV1_SEQUEN = cChave .And. ! CV1->(Eof())

		If mv_par15 = 2 .And. CV1->CV1_VALOR = 0
			dbSelectArea("CV1")
			DbSkip()
			Loop
		Endif	
		
		#IFNDEF TOP
			If !Eval(bCondicao) 		
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf
			
			If 	(mv_par09 == 1 .And. CV1->CV1_STATUS <> '1' ) .Or. ;
				(mv_par09 == 2 .And. CV1->CV1_STATUS <> '2' ) .Or. ;
				(mv_par09 == 3 .And. CV1->CV1_STATUS <> '3' ) 
				dbSelectArea("CV1")
				dbSkip()
				Loop
			EndIf

			If mv_par10 == 1  //Se filtar por data 
				If CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf
			ElseIf mv_par10 == 2 //Se filtrar por periodo 
				If CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf               
			ElseIf mv_par10 == 3 	//Se filtrar por data/periodo
				If (CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 ) .Or. ; 
				   (CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12)			
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf						
			EndIf					
		#ELSE
			If TcSrvType() == "AS/400"          			
				If !Eval(bCondicao) 		
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf
			
				If 	(mv_par09 == 1 .And. CV1->CV1_STATUS <> '1' ) .Or. ;
					(mv_par09 == 2 .And. CV1->CV1_STATUS <> '2' ) .Or. ;
					(mv_par09 == 3 .And. CV1->CV1_STATUS <> '3' ) 
					dbSelectArea("CV1")
					dbSkip()
					Loop
				EndIf

				If mv_par10 == 1  	//Se filtar por data 
					If CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 
						dbSelectArea("CV1")
						dbSkip()
						Loop
					EndIf
				ElseIf mv_par10 == 2  //Se filtrar por periodo 
					If CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12
						dbSelectArea("CV1")
						dbSkip()
						Loop
					EndIf
				ElseIf mv_par10 == 3 	//Se filtrar por data/periodo
					If (CV1->CV1_DTINI < mv_par13 .Or. CV1->CV1_DTFIM > mv_par14 ) .Or. ; 
					   (CV1->CV1_PERIOD < mv_par11 .Or. CV1->CV1_PERIOD > mv_par12)			
						dbSelectArea("CV1")
						dbSkip()
						Loop
					EndIf							
				EndIf								
		    EndIf
		#ENDIF
		
		If li > 58
			CtCGCCabec(,,,Cabec1,Cabec2,mv_par14,Titulo,,"2",Tamanho)
		End
		

		If lTraco
			If lCabec
				@li,COL_TRACO01	PSAY "|"
				@li,COL_ORCMTO	PSAY CV1->CV1_ORCMTO
        	
				@li,COL_TRACO02	PSAY "|"
				@li,COL_DESCRI	PSAY CV1->CV1_DESCRI
				@li,COL_TRACO03	PSAY "|"

				@li,COL_CALEND	PSAY CV1->CV1_CALEND
				@li,COL_TRACO04	PSAY "|"
	
				@li,COL_MOEDA 	PSAY CV1->CV1_MOEDA 
				@li,COL_TRACO05	PSAY "|"
	    	
				@li,COL_REVISAO	PSAY CV1->CV1_REVISA
				@li,COL_TRACO06	PSAY "|"
		
				@li,COL_LINHA  	PSAY CV1->CV1_SEQUEN
				@li,COL_TRACO07	PSAY "|"
				lCabec := .F.
			Else
				@li,COL_TRACO01	PSAY "|"
				@li,COL_TRACO02	PSAY "|"
				@li,COL_TRACO03	PSAY "|"
				@li,COL_TRACO04	PSAY "|"
				@li,COL_TRACO05 PSAY "|"
				@li,COL_TRACO06	PSAY "|"
				@li,COL_TRACO07	PSAY "|"
			Endif
		Endif

		If ! Empty(CV1->CV1_CTHINI)
			CTH->(MsSeek(xFilial() + CV1->CV1_CTHINI))
			cTitulo := CtbSayApro("CTH")
			cOrcado	:= cTitulo + " - " +;
						&("CTH->CTH_DESC" + CV1->CV1_MOEDA)
		ElseIf ! Empty(CV1->CV1_CTDINI)
			CTD->(MsSeek(xFilial() + CV1->CV1_CTDINI))
			cTitulo := CtbSayApro("CTD")
			cOrcado	:= cTitulo + " - " +;
						&("CTD->CTD_DESC" + CV1->CV1_MOEDA)
		ElseIf ! Empty(CV1->CV1_CTTINI)
			CTT->(MsSeek(xFilial() + CV1->CV1_CTTINI))
			cTitulo := CtbSayApro("CTT")
			cOrcado	:= cTitulo + " - " +;
						&("CTT->CTT_DESC" + CV1->CV1_MOEDA)
		Else
			cTitulo := STR0010 //"Conta Contabil"
			CT1->(MsSeek(xFilial() + CV1->CV1_CT1INI))
			cOrcado	:= cTitulo + " - " +;
						&("CT1->CT1_DESC" + CV1->CV1_MOEDA)
		Endif

		@li,COL_COL1I 	PSAY CV1->CV1_CT1INI
		@li,COL_TRACO08	PSAY "|"
	
		@li,COL_COL1F 	PSAY CV1->CV1_CT1FIM
		@li,COL_TRACO09	PSAY "|"
	
		If lCusto	
			@li,COL_COL2I 	PSAY CV1->CV1_CTTINI
			@li,COL_TRACO10	PSAY "|"

			@li,COL_COL2F 	PSAY CV1->CV1_CTTFIM
			@li,COL_TRACO11	PSAY "|"
		Else
			@li,COL_TRACO10	PSAY "|"
			@li,COL_TRACO11	PSAY "|"
		Endif

		@li,COL_PERIODO	PSAY CV1->CV1_PERIOD
		@li,COL_TRACO12	PSAY "|"

		@li,COL_DTINI  	PSAY CV1->CV1_DTINI 
		@li,COL_TRACO13	PSAY "|"

		@li,COL_DTFIM  	PSAY CV1->CV1_DTFIM 
		@li,COL_TRACO14	PSAY "|"
        
		/// DETERMINA A CONDIÇÃO NORMAL DE ACORDO COM AS ENTIDADES PREENCHIDAS
		cNormal := ""
		If !Empty(CV1->CV1_CT1INI) .OR. !Empty(CV1->CV1_CT1FIM)
			dbSelectArea("CT1")
			dbSetOrder(1)
			If MsSeek(xFilial("CT1")+CV1->CV1_CT1INI,.F.)
				cNormal := CT1->CT1_NORMAL
			ElseIf MsSeek(xFilial("CT1")+CV1->CV1_CT1FIM,.F.)
				cNormal := CT1->CT1_NORMAL			
			Else
				MsSeek(xFilial("CT1")+CV1->CV1_CT1INI,.T.)
				If CT1->CT1_CONTA >= CV1->CV1_CT1INI .and. CT1->CT1_CONTA <= CV1->CV1_CT1FIM
					cNormal := CT1->CT1_NORMAL			
				Endif				
			Endif				
		ElseIf !Empty(CV1->CV1_CTTINI) .OR. !Empty(CV1->CV1_CTTFIM)
			dbSelectArea("CTT")
			dbSetOrder(1)
			If MsSeek(xFilial("CTT")+CV1->CV1_CTTINI,.F.)
				cNormal := CTT->CTT_NORMAL
			ElseIf MsSeek(xFilial("CT1")+CV1->CV1_CTTFIM,.F.)
				cNormal := CTT->CTT_NORMAL			
			Else
				MsSeek(xFilial("CTT")+CV1->CV1_CTTINI,.T.)
				If CTT->CTT_CUSTO >= CV1->CV1_CTTINI .and. CTT->CTT_CUSTO <= CV1->CV1_CTTFIM
					cNormal := CTT->CTT_NORMAL			
				Endif				
			Endif				
		ElseIf !Empty(CV1->CV1_CTDINI) .OR. !Empty(CV1->CV1_CTDFIM)
			dbSelectArea("CTD")
			dbSetOrder(1)
			If MsSeek(xFilial("CTD")+CV1->CV1_CTDINI,.F.)
				cNormal := CTD->CTD_NORMAL
			ElseIf MsSeek(xFilial("CTD")+CV1->CV1_CTDFIM,.F.)
				cNormal := CTD->CTD_NORMAL			
			Else
				MsSeek(xFilial("CTD")+CV1->CV1_CTDINI,.T.)
				If CTD->CTD_ITEM >= CV1->CV1_CTDINI .and. CTD->CTD_ITEM <= CV1->CV1_CTDFIM
					cNormal := CTD->CTD_NORMAL			
				Endif				
			Endif				
		ElseIf !Empty(CV1->CV1_CTHINI) .OR. !Empty(CV1->CV1_CTHFIM)
			dbSelectArea("CTH")
			dbSetOrder(1)
			If MsSeek(xFilial("CTH")+CV1->CV1_CTHINI,.F.)
				cNormal := CTH->CTH_NORMAL
			ElseIf MsSeek(xFilial("CTH")+CV1->CV1_CTHFIM,.F.)
				cNormal := CTH->CTH_NORMAL			
			Else
				MsSeek(xFilial("CTH")+CV1->CV1_CTHINI,.T.)
				If CTH->CTH_CLVL >= CV1->CV1_CTHINI .and. CTH->CTH_CLVL <= CV1->CV1_CTHFIM
					cNormal := CTH->CTH_NORMAL			
				Endif				
			Endif				
		Endif
		dbSelectArea("CV1")        

		//@li,COL_ORCADO	PSAY Trans(CV1->CV1_VALOR, Tm(0, 15, 2))
		nCV1Valor := CV1->CV1_VALOR
		If cNormal$"1D"
			nCV1Valor := CV1->CV1_VALOR * -1
		Endif
		ValorCTB(nCV1Valor,li,COL_ORCADO,nTamValor,2,.T.,"",cNormal)

		lTraco 	:= .F.

		cOrcmto := 	CV1->CV1_ORCMTO
		cRevisa	:= 	CV1->CV1_FILIAL + CV1->CV1_ORCMTO + CV1->CV1_CALEND +;
					CV1->CV1_MOEDA	+ CV1->CV1_REVISA					
		If mv_par16 == 2	//Absoluto
			nOrcado	+= 	ABS(CV1->CV1_VALOR)			
			nTotOrc	+= 	ABS(CV1->CV1_VALOR)		
		Else					
			nOrcado	+= 	CV1->CV1_VALOR			
			nTotOrc	+= 	CV1->CV1_VALOR
		EndIf
		cCT1INI	:= CV1->CV1_CT1INI
		cCT1FIM	:= CV1->CV1_CT1FIM
		cCTTINI	:= CV1->CV1_CTTINI
		cCTTFIM	:= CV1->CV1_CTTFIM
		cCTDINI	:= 	CV1->CV1_CTDINI
		cCTDFIM	:= 	CV1->CV1_CTDFIM
		cCTHINI	:= 	CV1->CV1_CTHINI
		cCTHFIM	:= 	CV1->CV1_CTHFIM
		cMoeda	:=	CV1->CV1_MOEDA

		lTraco := 	CV1->CV1_FILIAL + CV1->CV1_ORCMTO + CV1->CV1_CALEND +;
					CV1->CV1_MOEDA  + CV1->CV1_REVISA + CV1->CV1_SEQUEN = cChave
		
        If lTraco
			@li ++,COL_TRACO15 PSAY "|"
		Endif

		If lItem .And. (! Empty(cCTDINI+cCTDFIM) .Or. ! Empty(cCTHINI+cCTHFIM))
			If ! lTraco
				@li ++,COL_TRACO15 PSAY "|"
			Endif
			@li,COL_TRACO01	PSAY "|"
			@li,COL_TRACO02	PSAY "|"
			@li,COL_TRACO03	PSAY "|"
			@li,COL_TRACO04	PSAY "|"
			@li,COL_TRACO05 PSAY "|"
			@li,COL_TRACO06	PSAY "|"
			@li,COL_TRACO07	PSAY "|"
			@li,COL_COL1I 	PSAY cCTDINI
			@li,COL_TRACO08	PSAY "|"
			@li,COL_COL1F 	PSAY cCTDFIM
			@li,COL_TRACO09	PSAY "|"
			If ! lClVl
				@li,COL_TRACO10	PSAY "|"
				@li,COL_TRACO11	PSAY "|"
				@li,COL_TRACO12	PSAY "|"
				@li,COL_TRACO13	PSAY "|"
				@li,COL_TRACO14	PSAY "|"
		        If lTraco
					@li ++,COL_TRACO15 PSAY "|"
				Endif
			Endif
		Endif
		If lClVl .And. (! Empty(cCTDINI+cCTDFIM) .Or. ! Empty(cCTHINI+cCTHFIM))
			If ! lItem
				If ! lTraco
					@li ++,COL_TRACO15 PSAY "|"
				Endif
				@li,COL_TRACO01	PSAY "|"
				@li,COL_TRACO02	PSAY "|"
				@li,COL_TRACO03	PSAY "|"
				@li,COL_TRACO04	PSAY "|"
				@li,COL_TRACO05 PSAY "|"
				@li,COL_TRACO06	PSAY "|"
				@li,COL_TRACO07	PSAY "|"
				@li,COL_COL1I 	PSAY cCTHINI
				@li,COL_TRACO08	PSAY "|"
				@li,COL_COL1F 	PSAY cCTHINI
				@li,COL_TRACO09	PSAY "|"
				@li,COL_TRACO10	PSAY "|"
				@li,COL_TRACO11	PSAY "|"
				@li,COL_TRACO12	PSAY "|"
				@li,COL_TRACO13	PSAY "|"
				@li,COL_TRACO14	PSAY "|"
		        If lTraco
					@li ++,COL_TRACO15 PSAY "|"
				Endif
			Else
				@li,COL_COL2I 	PSAY cCTHINI
				@li,COL_TRACO10	PSAY "|"
				@li,COL_COL2F 	PSAY cCTHFIM
				@li,COL_TRACO11	PSAY "|"
				@li,COL_TRACO12	PSAY "|"
				@li,COL_TRACO13	PSAY "|"
				@li,COL_TRACO14	PSAY "|"
		        If lTraco
					@li ++,COL_TRACO15 PSAY "|"
				Endif
			Endif
		Endif

        If ! lTraco
			@li ++,COL_TRACO15 PSAY "|"
		Endif

		If li > 57
			@ li++,00 PSAY "|" + Repl("-", 218) + "|"
			CtCGCCabec(,,,Cabec1,Cabec2,mv_par14,Titulo,,"2",Tamanho)			
			lCabec := .T.
		End
		
		dbSelectArea("CV1")
		DbSkip()
		
	EndDo

	If cOrcmto <> CV1->CV1_ORCMTO
		@ li++,00 PSAY __PrtfatLine()
		//Se imprime a descricao da conta, c.custo, item ou classe de valor			 		
		If mv_par17 == 1 .Or. mv_par18 ==1 .Or. mv_par19 == 1 	.Or. mv_par20 == 1
			If mv_par17 == 1   
				dbSelectArea("CT1")      			                                  
				dbSetOrder(1)  
				If !Empty(cCT1INI)
					If MsSeek(xFilial("CT1")+cCT1INI,.F.)
						cDscCT1Ini	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
						If cCT1INI <> cCT1FIM
							If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
								cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" +  cMoeda))
							EndIf
						Else 
							cDscCT1Fim	:= ""
						EndIf													
					EndIf
				ElseIf !Empty(cCT1FIM)
					cDscCT1Ini	:= ""
					If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
						cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" +  cMoeda))
					EndIf				
				EndIf
				If cDscCT1Ini <> "" .Or. cDscCT1Fim <> ""
					@li,COL_TRACO01	PSAY "|"                  			
					If cDscCT1Ini <> cDscCT1Fim .And. cDscCT1Fim <> ""
						@li,COL_TRACO01	+ 1 PSAY STR0010 + ": " + cDscCT1Ini + STR0014 +cDscCT1Fim //"Conta Contabil"	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY STR0010 + ": " + cDscCT1Ini //"Conta Contabil"
					EndIf           
					@li,COL_TRACO15	PSAY "|"								
					li++
				EndIf
			EndIf

			If mv_par18 == 1
				dbSelectArea("CTT")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTTINI)
					If MsSeek(xFilial("CTT")+cCTTINI,.F.)
						cDscCTTIni	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
						If cCTTINI <> cCTTFIM
							If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
								cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTTFim	:= ""
						EndIf													
					EndIf				
				ElseIf !Empty(cCTTFIM)
					cDscCTTIni	:= ""				
					If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
						cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
					EndIf				
				EndIf    
				If cDscCTTIni <> "" .Or. cDscCTTFim <> ""				
					@li,COL_TRACO01	PSAY "|"                  							
					If cDscCTTIni <> cDscCTTFim  .And. cDscCTTFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTT")) + ": " +cDscCTTIni + STR0014 +cDscCTTFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTT")) + ": " +  cDscCTTIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"				
					li++				
				EndIf
			EndIf
					
			If mv_par19 == 1
				dbSelectArea("CTD")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTDINI)				
					If MsSeek(xFilial("CTD")+cCTDINI,.F.)
						cDscCTDIni	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
						If cCTDINI <> cCTDFIM
							If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
								cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTDFim	:= ""
						EndIf													
					EndIf				
				ElseIf !Empty(cCTDFIM)
					cDscCTDIni	:= ""
					If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
						cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
					EndIf					
				EndIf
				If cDscCTDIni <> "" .Or. cDscCTDFim <> ""								
					@li,COL_TRACO01	PSAY "|"                  							
					If cDscCTDIni <> cDscCTDFim  .And. cDscCTDFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni + STR0014 +cDscCTDFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"				
					li++				
				EndIf
			EndIf
			
			If mv_par20 == 1				                			
				dbSelectArea("CTH")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTHINI)
					If MsSeek(xFilial("CTH")+cCTHINI,.F.)
						cDscCTHIni	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
						If cCTHINI <> cCTHFIM
							If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
								cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTHFim	:= ""
						EndIf													
					EndIf                     
				ElseIf !Empty(cCTHFIM)      
					cDscCTHIni	:= ""				
					If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
						cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
					EndIf					
				EndIf
				If cDscCTHIni <> "" .Or. cDscCTHFim <> ""												
					@li,COL_TRACO01	PSAY "|"  				
					If cDscCTHIni <> cDscCTHFim  .And. cDscCTHFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni + STR0014 +cDscCTHFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"								
					li++				
				EndIf			        
			EndIf
			@ li++,00 PSAY __PrtfatLine()						
			@li,COL_TRACO01	+ 1 PSAY STR0011  //"Orcado "					
		Else			
			@li,COL_TRACO01	+ 1 PSAY STR0011 + cOrcado //"Orcado "							
		EndIf                           		


		@li,COL_TRACO14	PSAY "|"
		//@li,COL_ORCADO	PSAY Trans(nOrcado, Tm(0, 15, 2))
		If mv_par16 == 1	//Sinal
			If cNormal$"1D"
				nOrcado := nOrcado * -1
			Endif
			ValorCTB(nOrcado,li,COL_ORCADO,nTamValor,2,.T.,"",cNormal)
		ElseIf mv_par16 == 2                                    
			ValorCTB(nOrcado,li,COL_ORCADO,nTamValor,2,.F.,"",cNormal)		
		EndIf

		@li ++,COL_TRACO15	PSAY "|"
	
		@ li++,00 PSAY "|" + Repl("=", 218) + "|"
        	
		@li,COL_TRACO01	PSAY "|"
		@li,COL_TRACO01	+ 1 PSAY STR0012 + cOrcmto + STR0013 +; //"Total Orcamento - "###" - Revisao - "
							Right(cRevisa, 3)

		@li,COL_TRACO14	PSAY "|"
		//@li,COL_ORCADO	PSAY Trans(nTotOrc, Tm(0, 15, 2))
		If mv_par16 == 1
			ValorCTB(nTotOrc,li,COL_ORCADO,nTamValor,2,.T.,"","")
		ElseIf mv_par16 == 2
			ValorCTB(nTotOrc,li,COL_ORCADO,nTamValor,2,.F.,"","")		
		EndIf
		@li ++,COL_TRACO15	PSAY "|"
		@ li++,00 PSAY "|" + Repl("=", 218) + "|"		
		nTotOrc := 0.00                          
	ElseIf 	CV1->CV1_FILIAL + CV1->CV1_ORCMTO + CV1->CV1_CALEND +;
			CV1->CV1_MOEDA	+ CV1->CV1_REVISA <> cRevisa

		@ li++,00 PSAY __PrtfatLine()
		//Se imprime a descricao da conta, c.custo, item ou classe de valor			 		
		If mv_par17 == 1 .Or. mv_par18 ==1 .Or. mv_par19 == 1 	.Or. mv_par20 == 1
			If mv_par17 == 1   
				dbSelectArea("CT1")      			                                  
				dbSetOrder(1)
				If !Empty(cCT1INI)
					If MsSeek(xFilial("CT1")+cCT1INI,.F.)
						cDscCT1Ini	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
						If cCT1INI <> cCT1FIM
							If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
								cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
							EndIf
						Else 
							cDscCT1Fim	:= ""
						EndIf													
					EndIf
				ElseIf !Empty(cCT1FIM)
					cDscCT1Ini	:= ""
					If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
						cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
					EndIf					
				EndIf                       
				If cDscCT1Ini <> "" .Or. cDscCT1Fim <> ""
					@li,COL_TRACO01	PSAY "|"                  			
					If cDscCT1Ini <> cDscCT1Fim  .And. cDscCT1Fim <> ""
						@li,COL_TRACO01	+ 1 PSAY STR0010 + ": " + cDscCT1Ini + STR0014 +cDscCT1Fim //"Conta Contabil"	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY STR0010 + ": " + cDscCT1Ini //"Conta Contabil"
					EndIf           
					@li,COL_TRACO15	PSAY "|"								
					li++
				EndIf
			EndIf

			If mv_par18 == 1

				dbSelectArea("CTT")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTTINI)
					If MsSeek(xFilial("CTT")+cCTTINI,.F.)
						cDscCTTIni	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
						If cCTTINI <> cCTTFIM
							If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
								cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTTFim	:= ""
						EndIf													
					EndIf				
				ElseIf !Empty(cCTTFIM)
					cDscCTTIni	:= ""
					If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
						cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
					EndIf										
				EndIf
				
				If cDscCTTIni <> "" .Or. cDscCTTFim <> ""
					@li,COL_TRACO01	PSAY "|"                  			
					If cDscCTTIni <> cDscCTTFim  .And. cDscCTTFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTT")) + ": " +cDscCTTIni + STR0014 +cDscCTTFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTT")) + ": " +  cDscCTTIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"				
					li++				
				EndIf
			EndIf
			
			If mv_par19 == 1

				dbSelectArea("CTD")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTDINI)
					If MsSeek(xFilial("CTD")+cCTDINI,.F.)
						cDscCTDIni	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
						If cCTDINI <> cCTDFIM
							If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
								cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTDFim	:= ""
						EndIf													
					EndIf				
				ElseIf !Empty(cCTDFIM)
					cDscCTDIni	:= ""
					If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
						cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
					EndIf					
				EndIf
				
				If cDscCTDIni <> "" .Or. cDscCTDFim <> ""
					@li,COL_TRACO01	PSAY "|"                  			
					If cDscCTDIni <> cDscCTDFim  .And. cDscCTDFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni + STR0014 +cDscCTDFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"				
					li++				
				EndIf
			EndIf
			
			If mv_par20 == 1

				dbSelectArea("CTH")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTHINI)
					If MsSeek(xFilial("CTH")+cCTHINI,.F.)
						cDscCTHIni	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
						If cCTHINI <> cCTHFIM
							If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
								cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTHFim	:= ""
						EndIf		  
					EndIf											
				ElseIf !Empty(cCTHFIM)
					cDscCTHIni	:= ""
					If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
						cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
					EndIf					
				EndIf             
				If cDscCTHINI <> "" .Or. cDscCTHFIM <> ""
					@li,COL_TRACO01	PSAY "|"                  			
					If cDscCTHIni <> cDscCTHFim  .And. cDscCTHFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni + STR0014 +cDscCTHFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"								
					li++				
				EndIf
			EndIf			
			@ li++,00 PSAY __PrtfatLine()			                    
			@li,COL_TRACO01	+ 1 PSAY STR0011  //"Orcado "					
		Else
			@li,COL_TRACO01	+ 1 PSAY STR0011 + cOrcado //"Orcado "		
		EndIf

		@li,COL_TRACO14	PSAY "|"

		//@li,COL_ORCADO	PSAY Trans(nOrcado, Tm(0, 15, 2))
		If mv_par16 == 1	//Sinal
			If cNormal$"1D"
				nOrcado := nOrcado * -1
			Endif
			ValorCTB(nOrcado,li,COL_ORCADO,nTamValor,2,.T.,"",cNormal)			
		ElseIf mv_par16 == 2
			ValorCTB(nOrcado,li,COL_ORCADO,nTamValor,2,.F.,"",cNormal)					
		EndIf           
		
		
		@li ++,COL_TRACO15	PSAY "|"
	
		@ li++,00 PSAY "|" + Repl("-", 218) + "|"
    	
		@li,COL_TRACO01	PSAY "|"
		@li,COL_TRACO01	+ 1 PSAY STR0012 + cOrcmto + STR0013 +; //"Total Orcamento - "###" - Revisao - "
							Right(cRevisa, 3)

		@li,COL_TRACO14	PSAY "|"
		@li,COL_ORCADO	PSAY Trans(nTotOrc, Tm(0, 15, 2))
		@li ++,COL_TRACO15	PSAY "|"
		@ li++,00 PSAY "|" + Repl("-", 218) + "|"
		nTotOrc := 0.00
	Else
		@ li++,00 PSAY __PrtfatLine()
		//Se imprime a descricao da conta, c.custo, item ou classe de valor			 		
		If mv_par17 == 1 .Or. mv_par18 ==1 .Or. mv_par19 == 1 	.Or. mv_par20 == 1
			If mv_par17 == 1   
				dbSelectArea("CT1")      			                                  
				dbSetOrder(1)
				If !Empty(cCT1INI)				
					If MsSeek(xFilial("CT1")+cCT1INI,.F.)
						cDscCT1Ini	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
						If cCT1INI <> cCT1FIM
							If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
								cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
							EndIf
						Else 
							cDscCT1Fim	:= ""
						EndIf													
					EndIf
				ElseIf !Empty(cCT1FIM)
					cDscCT1Ini	:= ""
					If MsSeek(xFilial("CT1")+cCT1FIM,.F.)
						cDscCT1Fim	:= Alltrim(&("CT1->CT1_DESC" + cMoeda))
					EndIf
				EndIf            
				If cDscCT1Ini <> "" .Or. cDscCT1Fim <> ""
					@li,COL_TRACO01	PSAY "|"                  			
					If cDscCT1Ini <> cDscCT1Fim  .And. cDscCT1Fim <> ""
						@li,COL_TRACO01	+ 1 PSAY STR0010 + ": " + cDscCT1Ini + STR0014 +cDscCT1Fim //"Conta Contabil"	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY STR0010 + ": " + cDscCT1Ini //"Conta Contabil"
					EndIf           
					@li,COL_TRACO15	PSAY "|"								
					li++
				EndIf
			EndIf

			If mv_par18 == 1

				dbSelectArea("CTT")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTTINI)
					If MsSeek(xFilial("CTT")+cCTTINI,.F.)
						cDscCTTIni	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
						If cCTTINI <> cCTTFIM
							If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
								cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTTFim	:= ""
						EndIf													
					EndIf				                                        
				ElseIf !Empty(cCTTFIM)                                     
					cDscCTTIni	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))				
					If MsSeek(xFilial("CTT")+cCTTFIM,.F.)
						cDscCTTFim	:= Alltrim(&("CTT->CTT_DESC" + cMoeda))
					EndIf				
				EndIf
				If cDscCTTIni <> "" .Or. cDscCTTFim <> ""
					@li,COL_TRACO01	PSAY "|"                  							
					If cDscCTTIni <> cDscCTTFim  .And. cDscCTTFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTT")) + ": " +cDscCTTIni + STR0014 +cDscCTTFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTT")) + ": " +  cDscCTTIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"				
					li++				
				EndIf
			EndIf
			
			If mv_par19 == 1

				dbSelectArea("CTD")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTDINI)
					If MsSeek(xFilial("CTD")+cCTDINI,.F.)
						cDscCTDIni	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
						If cCTDINI <> cCTDFIM
							If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
								cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTDFim	:= ""
						EndIf													
					EndIf				                                
				ElseIf !Empty(cCTDFIM)
					cDscCTDIni	:= ""
					If MsSeek(xFilial("CTD")+cCTDFIM,.F.)
						cDscCTDFim	:= Alltrim(&("CTD->CTD_DESC" + cMoeda))
					EndIf				
				EndIf
				If cDscCTDIni <> "" .Or. cDscCTDFim <> ""
					@li,COL_TRACO01	PSAY "|"                  							
					If cDscCTDIni <> cDscCTDFim  .And. cDscCTDFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni + STR0014 +cDscCTDFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTD")) + ": " +  cDscCTDIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"				
					li++									
				EndIf                   
			EndIf
			
			If mv_par20 == 1
				dbSelectArea("CTH")      			                                  				
				dbSetOrder(1)				
				If !Empty(cCTHINI)
					If MsSeek(xFilial("CTH")+cCTHINI,.F.)
						cDscCTHIni	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
						If cCTHINI <> cCTHFIM
							If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
								cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
							EndIf
						Else 
							cDscCTHFim	:= ""
						EndIf													
					EndIf
				ElseIf !Empty(cCTHFIM)
					cDscCTHIni	:= ""
					If MsSeek(xFilial("CTH")+cCTHFIM,.F.)
						cDscCTHFim	:= Alltrim(&("CTH->CTH_DESC" + cMoeda))
					EndIf					
				EndIf
				
				If cDscCTHIni <> "" .Or. cDscCTHFim <> ""
					@li,COL_TRACO01	PSAY "|"                  							
					If cDscCTHIni <> cDscCTHFim  .And. cDscCTHFim <> ""
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni + STR0014 +cDscCTHFim//	 "a"		
					Else
						@li,COL_TRACO01	+ 1 PSAY AllTrim(CtbSayApro("CTH")) + ": " +  cDscCTHIni 
					EndIf           
					@li,COL_TRACO15	PSAY "|"								
					li++				
				EndIf
			EndIf			
			@ li++,00 PSAY __PrtfatLine()			          
			@li,COL_TRACO01	+ 1 PSAY STR0011  //"Orcado "			
		Else                                             
			@li,COL_TRACO01	+ 1 PSAY STR0011 + cOrcado //"Orcado "			
		EndIf

		
		@li,COL_TRACO14	PSAY "|"
		
		//@li,COL_ORCADO	PSAY Trans(nOrcado, Tm(0, 15, 2))
		If mv_par16 == 1	//Sinal
			If cNormal$"1D"
				nOrcado := nOrcado * -1
			Endif
			ValorCTB(nOrcado,li,COL_ORCADO,nTamValor,2,.T.,"",cNormal)
		ElseIf mv_par16 == 2                                    
			ValorCTB(nOrcado,li,COL_ORCADO,nTamValor,2,.F.,"",cNormal)		
		EndIf

		@li ++,COL_TRACO15	PSAY "|"
		@ li++,00 PSAY __PrtfatLine()
	Endif
	dbSelectArea("CV1")
EndDo
       
If li < 59
	Roda(cbcont,cbtxt,Tamanho)
End              

#IFDEF TOP
	If TcSrvType() != "AS/400"
		dbSelectArea("CV1")
		dbCloseArea()
		ChKFile("CV1")
	Endif
#ENDIF

dbSelectArea("CV1")
dbSetOrder(1)

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	Ourspool(wnrel)
End

MS_FLUSH()

Return
           
/*???????????????????????????????????????????????????????????????????????????
?????????????????????????????????????????????????????????????????????????????
?????????????????????????????????????????????????????????????????????????????
???Funcao? CTBR390SX1	 Autor ? Gabriel Borges Vilete ? Data ? 14.09.11 ???
?????????????????????????????????????????????????????????????????????????J??
???Descricao? Helps Relatórios Orçamentos (Relatórios-Cadastros-Orçamentos)???
?????????????????????????????????????????????????????????????????????????J??
???Sintaxe?                      					                      ???
?????????????????????????????????????????????????????????????????????????J??
???Retorno?    Nenhum       											  ???
?????????????????????????????????????????????????????????????????????????J??
??? Uso?      SIGACTB                                                    ???
?????????????????????????????????????????????????????????????????????????J??
???Parametros? Nenhum													  ???
????????????????????????????????????????????????????????????????????????????
?????????????????????????????????????????????????????????????????????????????
???????????????????????????????????????????????????????????????????????????*/

Static Function CTBR390SX1()

aHelpPor :=	{	"Informe qual critério deseja","utilizar para calcular o total."}
aHelpEsp :=	{	"Informe el criterio que desea","utilizar para calcular el total."}
aHelpEng :=	{	"Enter the criterion to be used","to calculate the total amount."}
PutHelp("P.CTR39016. ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Deseja imprimir o desconto de conta?"}
aHelpEsp :=	{	"¿Desea imprimir el descuento de cuenta?"}
aHelpEng :=	{	"Do you want to print the account discount?"}
PutHelp("P.CTR39017. ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Deseja imprimir o desconto","de centro de custo?"}
aHelpEsp :=	{	"¿Desea imprimir el descuento","de centro de costo?"}
aHelpEng :=	{	"Do you want to print the","cost center discount?"}
PutHelp("P.CTR39018. ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Deseja imprimir o desconto do item?"}
aHelpEsp :=	{	"¿Desea imprimir el descuento del item?"}
aHelpEng :=	{	"Do you want to print the item discount?"}
PutHelp("P.CTR39019. ",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Deseja imprimir a classe de valor?"}
aHelpEsp :=	{	"¿Desea imprimir la clase de valor?"}
aHelpEng :=	{	"Do you want to print the value class?"}
PutHelp("P.CTR39020. ",aHelpPor,aHelpEng,aHelpEsp,.T.)

Return()