#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "REPORT.CH"
#INCLUDE "GPER345.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPER345 ³ Autor ³ Marcelo Silveira                                       ³ Data ³ 01/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relacao de Cargos e Remuneracoes para a Lei de Acesso a Informacao                         ³±±
±±³          ³                                                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPERGSP()                                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Folha Gestao Publica (GSP)                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                              ALTERACOES DESDE SUA CONSTRUCAO INICIAL                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador         ³01/01/0000³ Chamado ³  Motivo da Alteracao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³M. Silveira         ³17/03/2014³   TIKWUP³Corrigida a soma da coluna Total de Creditos.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                                
Function GPER345()

Local cMsgDic		:= ""
Local aArea 		:= GetArea()
Local oReport 

Private cPerg		:= "GPER345"
Private cProcesso	:= ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRot		:= ""
Private cQryFunc	:= ""
Private cQryLanc	:= ""
Private cTitulo		:= OemToAnsi(STR0001)	//"Relação de Cargos e Remunerações"
Private aOrd		:= { OemToAnsi(STR0023), OemToAnsi(STR0024) } //Cargo ou Função # Centro de Custo
Private aRoteiros	:= {}
Private aInfo 		:= Array(26)  
Private nOrdem		:= 1

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Verifica o compatibilizador foi executado e informa ao usuario         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !CpoUsado( "RV_INFSAL" )
	cMsgDic := fRhUpdMsg( 234 )
	MsgAlert( cMsgDic )
	Return()
EndIf
    
Pergunte(cPerg,.F.)
oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ReportDef ³ Autor ³ Marcelo Silveira      ³ Data ³ 01/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport 
Local oSecSRA   

//Titulos das Celulas - Recurso para exibir o titulo em duas linhas e diminir o tamanho da coluna
Local cCpoTit01 := OemToAnsi(STR0002) + CRLF + OemToAnsi(STR0003) 	//"Remuneração"	### "Paradigma"
Local cCpoTit02 := OemToAnsi(STR0004) + CRLF + OemToAnsi(STR0005) 	//"Vantagens" 	### "Pessoais"
Local cCpoTit03 := OemToAnsi(STR0006) + CRLF + OemToAnsi(STR0007) 	//"Função/Cargo"### "Comissionado"
Local cCpoTit04 := OemToAnsi(STR0004) + CRLF + OemToAnsi(STR0009) 	//"Vantagens" 	### "Eventuais"
Local cCpoTit05 := OemToAnsi(STR0010) + CRLF + OemToAnsi(STR0011) 	//"Estorno" 	### "Teto"
Local cCpoTit06 := OemToAnsi(STR0012) + CRLF + OemToAnsi(STR0013) 	//"Total de" 	### "Creditos"
Local cCpoTit07 := OemToAnsi(STR0014) + CRLF + OemToAnsi(STR0015) 	//"Descontos" 	### "Legais"
Local cCpoTit08 := OemToAnsi(STR0014) + CRLF + OemToAnsi(STR0016) 	//"Descontos" 	### "Autorizados"
Local cCpoTit09 := OemToAnsi(STR0012) + CRLF + OemToAnsi(STR0018) 	//"Total de" 	### "Débitos"
Local cCpoTit10 := OemToAnsi(STR0019) + CRLF + OemToAnsi(STR0020) 	//"Rendimento" 	### "Líquido"
Local cDesc1	:= OemToAnsi(STR0025)        						//"Imprime a Relação de Cargos/Funções e Remunerações" de acordo com os parametros solicitados pelo usu rio."

DEFINE REPORT oReport NAME "GPER345" TITLE OemToAnsi(cTitulo) PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION OemToAnsi(cDesc1) TOTAL IN COLUMN	//"Relação de Cargos e Remunerações"

oReport:SetLandscape(.T.)
oReport:nFontBody	:= 8
oReport:SetDynamic()  		//Define como relatorio dinamico, ou seja, possivel escolher a ordem
  	
	//Section dos Lancamentos
	DEFINE SECTION oSecSRA OF oReport TABLE "SRA", "SRD", "SRC" ORDERS aOrd TITLE OemToAnsi(STR0021) //Cargo

		DEFINE CELL NAME "RA_CARGO"			OF oSecSRA TITLE OemToAnsi(STR0021)		ALIAS "SRA" SIZE 30
		DEFINE CELL NAME "REMUN_PARADI"		OF oSecSRA TITLE OemToAnsi(cCpoTit01) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 15
		DEFINE CELL NAME "VANT_PESSOAL"    	OF oSecSRA TITLE OemToAnsi(cCpoTit02) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 15
		DEFINE CELL NAME "INDENIZACOES"		OF oSecSRA TITLE OemToAnsi(STR0022)		ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 13
		DEFINE CELL NAME "CARG_COMISSI"		OF oSecSRA TITLE OemToAnsi(cCpoTit03)	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 15
		DEFINE CELL NAME "VANT_EVENT"		OF oSecSRA TITLE OemToAnsi(cCpoTit04) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 13
		DEFINE CELL NAME "ESTORNO_TETO"		OF oSecSRA TITLE OemToAnsi(cCpoTit05) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 13
		DEFINE CELL NAME "TOT_CREDITOS"		OF oSecSRA TITLE OemToAnsi(cCpoTit06) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 15
		DEFINE CELL NAME "DESC_LEGAIS"		OF oSecSRA TITLE OemToAnsi(cCpoTit07) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 13
		DEFINE CELL NAME "DESC_AUTORIZ"		OF oSecSRA TITLE OemToAnsi(cCpoTit08) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 13
		DEFINE CELL NAME "TOT_DEBITOS"		OF oSecSRA TITLE OemToAnsi(cCpoTit09) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 15
		DEFINE CELL NAME "REND_LIQUIDO"		OF oSecSRA TITLE OemToAnsi(cCpoTit10) 	ALIAS "SRA" PICTURE "@E 999,999.99" SIZE 15

	//Totalizadores
	DEFINE FUNCTION NAME "TOT_REM_PARAD" 	FROM oSecSRA:Cell("REMUN_PARADI") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_VANT_PESS" 	FROM oSecSRA:Cell("VANT_PESSOAL") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_INDENIZAC" 	FROM oSecSRA:Cell("INDENIZACOES") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_CAR_COMIS" 	FROM oSecSRA:Cell("CARG_COMISSI") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_VANT_EVEN" 	FROM oSecSRA:Cell("VANT_EVENT") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_EST_TETO" 	FROM oSecSRA:Cell("ESTORNO_TETO") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_TOT_CREDIT" 	FROM oSecSRA:Cell("TOT_CREDITOS") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_DESC_LEGAL" 	FROM oSecSRA:Cell("DESC_LEGAIS") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_DESC_AUTO" 	FROM oSecSRA:Cell("DESC_AUTORIZ")	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_TOT_DEBITO"	FROM oSecSRA:Cell("TOT_DEBITOS") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION
	DEFINE FUNCTION NAME "TOT_REND_LIQUI"	FROM oSecSRA:Cell("REND_LIQUIDO") 	FUNCTION SUM TITLE "" PICTURE "@E 999,999,999.99"	NO END SECTION

Return( oReport )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PrintReport ³ Autor ³ Marcelo Silveira      ³ Data ³ 01/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PrintReport(oReport)

Local oSection1	:= oReport:Section(1)
Local nOrdem	:= oReport:GetOrder()
Local cOrdem	:= ""
Local cCondicao := ""  
Local cMatAnt	:= ""
Local cFilPd	:= ""
Local cFilPer	:= ""
Local cFiltro 	:= ""
Local cProcAux	:= ""
Local cProcTemp	:= ""
Local cSitQuery	:= ""
Local cCatQuery	:= ""
Local cOrdFunc	:= ""
Local cOrdLanc	:= ""
Local cDescFun	:= ""
Local cNovoTit	:= ""
Local cMes		:= ""
Local cAno		:= ""
Local cNoDesc	:= OemToAnsi(STR0029) //"Cargo: "
Local nX		:= 0
Local nReg		:= 0
Local nTamProc	:= 0
Local nTotCred	:= 0
Local nTotLiq	:= 0
Local lImp		:= .F.
Local lMovSRC	:= .T.
Local aPerAb	:= {}
Local aPerFe	:= {}
Local aLanctos	:= {0,0,0,0,0,0,0,0}

cProcAux		:= mv_par01
cPeriodo		:= mv_par03
cPagamento		:= mv_par04
cSituacao   	:= mv_par10
cCategoria 		:= mv_par11
lCargo			:= mv_par12 == 1
cMes			:= substr(cPeriodo,5,2)
cAno  			:= substr(cPeriodo,1,4)
cNovoTit		:= cTitulo + OemToAnsi(STR0027) + cMes + "/" + cAno //" - Mes/Ano: "

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Atualiza o Titulo do Relatorio para atribuir a informacao do periodo   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
oReport:SetTitle(cNovoTit)

fRetPerComp( Substr(cPeriodo,5,2), Substr(cPeriodo,1,4), Nil, Nil, Nil, @aPerAb, @aPerFe)
lMovSRC := aScan( aPerAb, {|x| x[1] == cPeriodo .And. x[2] == cPagamento}) > 0

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Trata os roteiros para a query                                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SelecRoteiros()	
For nX := 1 to Len(aRoteiros)
	cRot += "'" + aRoteiros[nX, 1] + "'"
	If( nX+1 ) <=  Len(aRoteiros)
		cRot += ","
	EndIf
Next
cRot := "%" + cRot + "%"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Trata os processos para a query                                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nTamProc := GetSx3Cache( "RCJ_CODIGO", "X3_TAMANHO" )
For nX := 1 to Len(Alltrim(cProcAux)) Step 5
	If Len(Subs(cProcAux,nX,5)) < nTamProc
		cProcTemp := Subs(cProcAux,nX,5) + Space(nTamProc - Len(Subs(cProcAux,nX,5)))
	Else
		cProcTemp := Subs(cProcAux,nX,5)
	EndIf
	cProcesso += "'" + cProcTemp + "',"
Next nX
cProcesso := "%" + Substr( cProcesso, 1, Len(cProcesso)-1) + "%"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Converte as perguntas tipo Range                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
MakeSqlExpr(cPerg)

//Filtro por Centro de Custo
If !Empty(mv_par06)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par06
EndIf

//Filtro por Departamento
If !Empty(mv_par07)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par07
EndIf

//Filtro por Matricula
If !Empty(mv_par08)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par08
EndIf

//Filtro por Nome
If !Empty(mv_par09)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par09
EndIf

//Filtro por Situacao
cSitQuery := ""
For nReg := 1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cSituacao)
		cSitQuery += "," 
	Endif
Next nReg     

//Filtro por Categoria
cCatQuery := ""
For nReg := 1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += "," 
	Endif
Next nReg
          
cSitQuery	:= "%" + cSitQuery + "%"
cCatQuery	:= "%" + cCatQuery + "%" 
cFiltro		:= Iif(Empty(cFiltro ),"%%","% AND "+cFiltro +"%")

If nOrdem == 1
	cOrdFunc 	:= "%SRA.RA_FILIAL, SRA.RA_MAT%"
	cOrdLanc 	:= If( lMovSRC, "%SRC.RC_FILIAL,SRC.RC_MAT,SRC.RC_CC,SRV.RV_INFSAL%", "%SRD.RD_FILIAL,SRD.RD_MAT,SRD.RD_CC,SRV.RV_INFSAL%" )
	cCondicao	:= "(cQryFunc)->RA_FILIAL == (cQryLanc)->FILIAL .And. (cQryFunc)->RA_MAT == (cQryLanc)->MAT"
Else             
	cOrdFunc	:= "%SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT%"    
	cOrdLanc	:= If( lMovSRC, "%SRC.RC_FILIAL,SRC.RC_CC,SRC.RC_MAT,SRV.RV_INFSAL%", "%SRD.RD_FILIAL,SRD.RD_CC,SRD.RD_MAT,SRV.RV_INFSAL%" )
	cCondicao	:= "(cQryFunc)->RA_FILIAL == (cQryLanc)->FILIAL .And. (cQryFunc)->RA_CC == (cQryLanc)->CCUSTO .And. (cQryFunc)->RA_MAT == (cQryLanc)->MAT"
EndIf

cQryFunc 		:= GetNextAlias()
cQryLanc 		:= GetNextAlias()

//Query dos Funcionarios
BeginSql alias cQryFunc
	SELECT 	SRA.RA_FILIAL,		SRA.RA_MAT,			SRA.RA_NOME,		SRA.RA_CC, 
			SRA.RA_CARGO,		SRA.RA_CODFUNC,		SRA.RA_SITFOLH,  	SRA.RA_CATFUNC,
			SRC.RC_FILIAL FILIAL	
	FROM %table:SRA% SRA    
	INNER JOIN  %table:SRC% SRC 
	ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL AND
			SRA.RA_MAT    = SRC.RC_MAT	   
	WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)	AND 
			SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)	AND 
	   		SRC.RC_PROCES  IN (%exp:Upper(cProcesso)%)	AND
	   		SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%	AND  
	   		SRC.RC_ROTEIR  IN (%exp:Upper(cRot)%) 		AND
	   		SRC.RC_SEMANA  =   %exp:Upper(cPagamento)%	AND
	   		SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel% 
	UNION
		(	SELECT 	SRA.RA_FILIAL,		SRA.RA_MAT,			SRA.RA_NOME,		SRA.RA_CC, 
					SRA.RA_CARGO,		SRA.RA_CODFUNC,		SRA.RA_SITFOLH,  	SRA.RA_CATFUNC,
					SRD.RD_FILIAL FILIAL	
			FROM %table:SRA% SRA    
			INNER JOIN  %table:SRD% SRD
			ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL AND
					SRA.RA_MAT    = SRD.RD_MAT	   
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)	AND 
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)	AND 
			   		SRD.RD_PROCES  IN (%exp:Upper(cProcesso)%)	AND
			   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%	AND  
			   		SRD.RD_ROTEIR  IN (%exp:Upper(cRot)%)		AND
			   		SRD.RD_SEMANA  =   %exp:Upper(cPagamento)%	AND
			   		SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel%) 
	 ORDER BY %exp:cOrdFunc%   
EndSql


//Query dos Lancamentos
BEGIN REPORT QUERY oSection1

If lMovSRC	
	//Se os dados serao obtidos dos lancamentos mensais (SRC)
	BeginSql alias cQryLanc
		SELECT SRC.RC_FILIAL FILIAL, SRC.RC_MAT MAT, SRC.RC_CC CCUSTO, SUM(SRC.RC_VALOR) AS VALOR, SRV.RV_INFSAL INFSAL 
		FROM %table:SRC% SRC 
		INNER JOIN %table:SRA% SRA
		ON 		SRA.RA_MAT = SRC.RC_MAT
		INNER JOIN %table:SRV% SRV
		ON 		SRV.RV_COD = SRC.RC_PD		
		WHERE 	SRV.RV_INFSAL <> %exp:''% AND
				SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)	AND 
				SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)	AND 
			   	SRC.RC_PROCES  IN (%exp:Upper(cProcesso)%)	AND
			   	SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%	AND
			   	SRC.RC_ROTEIR  IN (%exp:Upper(cRot)%)		AND
			   	SRC.RC_SEMANA  =   %exp:Upper(cPagamento)%	AND
				SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel%
		GROUP BY %exp:cOrdLanc% 
	EndSql
Else
	//Se os dados serao obtidos dos acumulados (SRD)
	BeginSql alias cQryLanc
		SELECT SRD.RD_FILIAL FILIAL, SRD.RD_MAT MAT, SRD.RD_CC CCUSTO, SUM(SRD.RD_VALOR) AS VALOR, SRV.RV_INFSAL INFSAL 
		FROM %table:SRD% SRD 
		INNER JOIN %table:SRA% SRA
		ON 		SRA.RA_MAT = SRD.RD_MAT
		INNER JOIN %table:SRV% SRV
		ON 		SRV.RV_COD = SRD.RD_PD		
		WHERE 	SRV.RV_INFSAL <> %exp:''% AND
				SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%)	AND 
				SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%)	AND 
			   	SRD.RD_PROCES  IN (%exp:Upper(cProcesso)%)	AND
			   	SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%	AND
			   	SRD.RD_ROTEIR  IN (%exp:Upper(cRot)%)		AND
			   	SRD.RD_SEMANA  =   %exp:Upper(cPagamento)%	AND
				SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel%
		GROUP BY %exp:cOrdLanc% 
	EndSql	
EndIf

END REPORT QUERY oSection1

oSection1:Init()

//Altera o titulo da coluna Cargo para Funcao
If !lCargo
	oSection1:Cell("RA_CARGO"):SetTitle(OemToAnsi(STR0026)) //Função
	cNoDesc  := OemToAnsi(STR0028) //"Função: "
EndIf

Do While (cQryFunc)->(!Eof())

	Do While (cQryLanc)->(!Eof()) .And. &cCondicao
		Do Case					
			Case (cQryLanc)->INFSAL == "A"
				//Remuneracao do Cargo Efetivo, Vencimento Basico, Subsidios, Gratificacoes Inerentes ao Cargo
				aLanctos[1] := (cQryLanc)->VALOR
				lImp := .T.				
			Case (cQryLanc)->INFSAL == "B"
		   		//Avancos e Adicionais por Tempo de Servico, Funcoes e/ou Gratificacoes Incorporadas
		   		aLanctos[2] := (cQryLanc)->VALOR
				lImp := .T.				
			Case (cQryLanc)->INFSAL == "C"
		   		//Funcoes Gratificadas, Funcoes de Assessoramento, Gratificacao Equivalente, Gratificação de Direcao, Cargo em Comissao
		   		aLanctos[3] := (cQryLanc)->VALOR
				lImp := .T.
			Case (cQryLanc)->INFSAL == "D"
				//Auxilio-refeicao, Auxilio-transporte, Auxilio-creche/baba, Abono/Salario-familia, Jetons
		   		aLanctos[4] := (cQryLanc)->VALOR
				lImp := .T.				
			Case (cQryLanc)->INFSAL == "E"
				//Abono Constitucional de Ferias, Abono Pecuniario, Gratificacao Natalina, Servico Extraordinario, Substituicoes, Gratificacoes por Local de Servico, Abono/Gratificacao de Permanencia
			   	aLanctos[5] := (cQryLanc)->VALOR
				lImp := .T.
			Case (cQryLanc)->INFSAL == "F"
				//Desconto Previdenciario e Imposto de Renda Retido na Fonte
		   		aLanctos[6] := (cQryLanc)->VALOR
				lImp := .T.
			Case (cQryLanc)->INFSAL == "G"
				//Estorno de pagamento de gratificacao indevida
		   		aLanctos[7] := (cQryLanc)->VALOR
				lImp := .T.		   		
			Case (cQryLanc)->INFSAL == "H"
				//Valores retidos por excederem ao Teto Remuneratorio Constitucional
		   		aLanctos[8] := (cQryLanc)->VALOR
				lImp := .T.	
		EndCase
		(cQryLanc)->(DbSkip())
	EndDo		

	If lImp    
		nTotCred	:= (aLanctos[1]+aLanctos[2]+aLanctos[3]+aLanctos[4]+aLanctos[5]) - (aLanctos[8])
		nTotDeb		:= (aLanctos[6]+aLanctos[7])
		nTotLiq		:= nTotCred - nTotDeb

		If lCargo
			cDescFun	:= AllTrim( fDesc("SQ3",((cQryFunc)->RA_CARGO),"Q3_DESCSUM") )
		Else
			cDescFun	:= AllTrim( DescFun((cQryFunc)->RA_CODFUNC,(cQryFunc)->RA_FILIAL) )
		EndIf

		If Empty(cDescFun)
			cCampo   := If( lCargo, (cQryFunc)->RA_CARGO, (cQryFunc)->RA_CODFUNC )
			cDescFun := cNoDesc + AllTrim(cCampo) + OemToAnsi(STR0030) //" Indefinido!"
		EndIf		
		
		oSection1:Cell("RA_CARGO"     ):SetValue( cDescFun		)	//Nome do Cargo do Servidor
		oSection1:Cell("REMUN_PARADI" ):SetValue( aLanctos[1]	)	//A - Remuneracao Paradigma
		oSection1:Cell("VANT_PESSOAL" ):SetValue( aLanctos[2]	)	//B - Vantagens Pessoais
		oSection1:Cell("CARG_COMISSI" ):SetValue( aLanctos[4]	)	//C - Funcao Cargo Comissionado
		oSection1:Cell("INDENIZACOES" ):SetValue( aLanctos[5]	)	//D - Indenizacoes
		oSection1:Cell("VANT_EVENT"   ):SetValue( aLanctos[3]	)	//E - Vantagens Eventuais
		oSection1:Cell("ESTORNO_TETO" ):SetValue( aLanctos[8]	)	//H - Estorno do Teto Constitucional
		oSection1:Cell("TOT_CREDITOS" ):SetValue( nTotCred		)	//TOTAL DE CREDITOS 
		oSection1:Cell("DESC_LEGAIS"  ):SetValue( aLanctos[6]	)	//F - Descontos Legais
		oSection1:Cell("DESC_AUTORIZ" ):SetValue( aLanctos[7]	)	//G - Descontos Autorizados
		oSection1:Cell("TOT_DEBITOS"  ):SetValue( nTotDeb		)	//TOTAL DE DEBITOS
		oSection1:Cell("REND_LIQUIDO" ):SetValue( nTotLiq		)	//RENDIMENTO LIQUIDO
		oSection1:PrintLine()

		//Reconstroi o array a cada funcionario impresso
		aLanctos	:= Array(0)
		aLanctos	:= {0,0,0,0,0,0,0,0}
		lImp	:= .F.
	EndIf
		
	(cQryFunc)->(DbSkip())     	
	
EndDo

oSection1:Finish()
	
Return()