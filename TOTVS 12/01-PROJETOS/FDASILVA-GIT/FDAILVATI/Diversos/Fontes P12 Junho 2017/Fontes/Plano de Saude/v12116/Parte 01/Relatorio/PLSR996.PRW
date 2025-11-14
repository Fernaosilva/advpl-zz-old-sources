#INCLUDE "PLSR996.ch"
#INCLUDE "rwmake.ch"
#include "PROTHEUS.CH"
#Include "TOPCONN.CH"
#include "PLSMGER.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSR996  º       ³ 				     º Data ³ 21/12/11	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Sinistralidade 			                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 					                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSR996(cmv_par01, cmv_par02, cmv_par03, cmv_par04, cmv_par05, cmv_par06,;
cmv_par07, cmv_par08, cmv_par09, cmv_par10, cmv_par11, cmv_par12 , cmv_par13, cmv_par14,;
cmv_par15, cmv_par16, cmv_par17, cmv_par18, cmv_par19, cmv_par20, cmv_par21   ,lWeb,cPathRelW)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLin          := 80
LOCAL cFileName		:= "SIN"+CriaTrab(NIL,.F.)

PRIVATE nQtdLin     := 60
PRIVATE cTamanho    := "G"
PRIVATE cTitulo     := STR0001 //"Relatório Sinistralidade"
PRIVATE cDesc1      := ""
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1"
PRIVATE cPerg 		:= PADR("PLR996R", Len(SX1->X1_GRUPO))
Private wnrel		 := "PLSR996" // Coloque aqui o nome do arquivo usado para impressao em disco
PRIVATE nli         := 80
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.
PRIVATE cNomeProg    := "PLSR996"
PRIVATE nTipo       := 18
PRIVATE aDadosBx9	:= ""
PRIVATE aDados		:= {}							// Array com os dados .
PRIVATE aCab		:= {}						// Array com os dados do cabecario Relatorio
PRIVATE aTipoCab   	:= {}							// Array com os dados do banco
PRIVATE nMaxLin		:= 56
PRIVATE aRet 		:= {}
PRIVATE cPathSrvJ		:=  GETMV("MV_RELT")
PRIVATE lRetW			:=.F.
DEFAULT lWeb			:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa ambiente do relatorio somente top...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLSRelTop()
	Return .F.
Endif


If !lWeb
	//Verifica se o grupo de perguntas foi criado (U_UPDPLS65) junto com o patch desta FNC
	If !(SX1->(dbSeek(cPerg)))
		MsgInfo(STR0022)//"Para a execução desta rotina é necessário a execução do compatibilizador U_UPDPLS65."
		return(nil)
	Endif
Endif


If lWeb
	cNomeProg:=cFileName
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint (padrao)                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


wnrel := SetPrint(	cAlias		,cNomeProg		,cPerg		,@cTitulo	,;
cDesc1		,cDesc2		,cDesc3		,lDicion	,;
aOrderns	,lCompres	,cTamanho	,{}			,;
lFiltro		,lCrystal,,lWeb)



If  lWeb
	SetPrintFile(wnrel)
EndIF

SetDefault(aReturn,cAlias)
If  nLastKey == 27
	Return
Endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         				³
//³ mv_par01 // Operadora de                                       				³
//³ mv_par02 // Grupo de                                        				³
//³ mv_par03 // Grupo de ate                                       				³
//³ mv_par04 // Contrato de                                    				³
//³ mv_par05 // Contrato ate                                    				³
//³ mv_par06 // Versao Contrato de                                       				³
//³ mv_par07 // Versao Contrato ate                                      				³
//³ mv_par08 // Sub-Contrato de                                  				³
//³ mv_par09 // Sub-Contrato ate                                                ³
//³ mv_par10 // Versao Sub-Contrato de                          				³
//³ mv_par11 // Versao Sub-Contrato                                				³
//³ mv_par12 // Familia de                                      				³
//³ mv_par13 // Familia ate                                     				³
//³ mv_par14 // Matricula De                                       				³
//³ mv_par15 // Matricula Ate                                                   ³
//³ mv_par16 // Ano de                                           				³
//³ mv_par17 // Ano Ate                                          				³
//³ mv_par18 // Mes de                                          				³
//³ mv_par19 // Mes Ate                                         				³
//³ mv_par20 // Tipo ?                                          				³
//³ mv_par21 // Analitico/sintetico ?                              				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cmv_par01 # Nil .and. lWeb
	cPerg:=""
	mv_par01 := cmv_par01
	mv_par02 := cmv_par02
	mv_par03 := cmv_par03
	mv_par04 := cmv_par04
	mv_par05 := cmv_par05
	mv_par06 := cmv_par06
	mv_par07 := cmv_par07
	mv_par08 := cmv_par08
	mv_par09 := cmv_par09
	mv_par10 := cmv_par10
	mv_par11 := cmv_par11
	mv_par12 := cmv_par12
	mv_par13 := cmv_par13
	mv_par14 := cmv_par14
	mv_par15 := cmv_par15
	mv_par16 := cmv_par16
	mv_par17 := cmv_par17
	mv_par18 := cmv_par18
	mv_par19 := cmv_par19
	mv_par20 := cmv_par20
	mv_par21 := cmv_par21
	
Else
	Pergunte(cPerg,.F.)
Endif



IF lWeb
	wnrel:=cFileName
	aret:=PLSRImp(lWeb)
Else
	
	Processa({|| PLSRImp(lWeb)              }, cTitulo)  // Busca das Informaçoes
	
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aret)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSRImp  ³ Autor ³                        ³ Data ³ 22.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime detalhe do relatorio...                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function PLSRImp(lWeb)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLin			:=80
Local  dDataDe		:= cTod('')
Local  dDataAte  	:= cTod('')
Local nCtaFor1		:=0
Local lRel			:=.T.
Local   cSql    := ""
Local cBA1Name	:= RetSqlName("BA1")
Local cBA3Name	:= RetSqlName("BA3")
Local cBQCName	:= RetSqlName("BQC")
Local nCtaFor   := 1
Local cdados	:= ""
Local nCtaLn	:= 0

Local cCodEmp :=	""
Local cConEmp :=	""
Local cVerCon :=	""
Local cSubCon :=	""
Local cVerSub :=	""
Local cFamDe  :=	""
Local cTipreg :=	""
Local cAno 	  := 	""
Local cAnoAte := 	""
Local cMes 	  := 	""
Local cMesAte		:=	""
Local cAliasCab		:=	""
Local cCodEmpAnt 	:=	""
Local cConEmpAnt 	:=	""
Local cVerConAnt 	:=	""
Local cSubConAnt 	:=	""
Local cVerSubAnt 	:=	""
Local cCodOpeAnt 	:=	""
Local cFamDeAnt  	:=	""
Local cTipregAnt 	:=	""
Local 	lret		:=.F.
Local lrt:=.t.
Private cQbr1 := "",  cQbr2 := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Select BA1																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par21 == iif (lWeb,cvaltochar(2),2)  // Opção Detalhado
	cSql := "SELECT BA3_CODINT, BA3_CODEMP, BA3_CONEMP,BA3_VERCON, BA3_SUBCON, BA3_VERSUB,BA3_MATRIC,BA1_TIPREG BA3_TIPREG ,BA1_NOMUSR BA3_NOMUSR  FROM "+cBA3Name + " BA3 "
	cSql += " JOIN " + RetSQLName("BA1") + " BA1 "
	cSql += " ON BA1_FILIAL = '" + xFilial("BA1") + "' AND "
	cSql += "    BA1_CODINT = BA3_CODINT AND "
	cSql += "    BA1_CODEMP = BA3_CODEMP AND "
	cSql += "    BA1_MATRIC = BA3_MATRIC AND "
	cSql += "    BA1.D_E_L_E_T_ <> '*' "
	
	If (!Empty(mv_par14) .or.  !Empty(mv_par15))
		cSql += "  AND BA1_TIPREG >= '"+cvaltochar(mv_par14)+"' AND BA1_TIPREG <= '"+cvaltochar(mv_par15)+"'  "
	Endif
	
	cSql += " WHERE BA3_FILIAL = '"+xFilial("BA3")+"' "
	cSql += " AND BA3_CODINT = '"+mv_par01+"' "
	cSql += " AND BA3_CODEMP >= '"+mv_par02+"' "
	cSql += " AND BA3_CODEMP <= '"+mv_par03+"' "
	cSql += " AND BA3_TIPOUS = '"+alltrim(str(mv_par20))+"' "
	
	If mv_par20 ==2 //Pessoa Juridica
		If (!Empty(mv_par04) .or.  !Empty(mv_par05))
			cSql += "  AND BA3_CONEMP >= '"+cvaltochar(mv_par04)+"' AND BA3_CONEMP <= '"+cvaltochar(mv_par05)+"'  "
		Endif
		If (!Empty(mv_par06) .or.  !Empty(mv_par07))
			cSql += "  AND BA3_VERCON >= '"+cvaltochar(mv_par06)+"' AND BA3_VERCON <= '"+cvaltochar(mv_par07)+"'  "
		Endif
		If (!Empty(mv_par08) .or.  !Empty(mv_par09))
			cSql += "  AND BA3_SUBCON >= '"+cvaltochar(mv_par08)+"' AND BA3_SUBCON <= '"+cvaltochar(mv_par09)+"'  "
		Endif
		If (!Empty(mv_par10) .or.  !Empty(mv_par11))
			cSql += "  AND BA3_VERSUB >= '"+cvaltochar(mv_par10)+"' AND BA3_VERSUB <= '"+cvaltochar(mv_par11)+"'  "
		Endif
	Endif
	
	If (!Empty(mv_par12) .or.  !Empty(mv_par13))
		cSql += "  AND BA3_MATRIC >= '"+cvaltochar(mv_par12)+"' AND BA3_MATRIC <= '"+cvaltochar(mv_par13)+"'  "
	Endif
	
	cSql += "  AND BA3.D_E_L_E_T_ = ' ' "
	cSql += "  ORDER BY BA3_CODINT, BA3_CODEMP, BA3_CONEMP,BA3_VERCON, BA3_SUBCON, BA3_VERSUB,BA3_MATRIC,BA1_TIPREG"
	cSql := ChangeQuery(cSql)
	
	TCQUERY cSQL NEW ALIAS "QRY"
	DbSelectArea("QRY")
	cAliasCab:="BA3"
	
Else  // opção Resumido
	
	If  mv_par20 ==2  //Juridica
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Select BQC																	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSql := "SELECT BQC_CODINT,BQC_CODEMP, BQC_NUMCON BQC_CONEMP ,BQC_VERCON,BQC_SUBCON,BQC_VERSUB,'' BQC_MATRIC,'' BQC_TIPREG,BQC_DESCRI BQC_NOMUSR FROM "+cBQCName+" BQC WHERE BQC_FILIAL = '"+xFilial("BQC")+"' "
		cSql += "  AND BQC.D_E_L_E_T_ <> '*' "
		cSql += "  AND BQC_CODINT = '" + mv_par01 + "' "
		cSQL += "  AND BQC_CODEMP >= '"+cvaltochar(mv_par02)+"' AND BQC_CODEMP <= '"+cvaltochar(mv_par03)+"'  "
		cSQL += "  AND BQC_VERCON >= '"+cvaltochar(mv_par06)+"' AND BQC_VERCON <= '"+cvaltochar(mv_par07)+"'  "
		cSQL += "  AND BQC_SUBCON >= '"+cvaltochar(mv_par08)+"' AND BQC_SUBCON <= '"+cvaltochar(mv_par09)+"'  "
		cSQL += "  AND BQC_VERSUB >= '"+cvaltochar(mv_par10)+"' AND BQC_VERSUB <= '"+cvaltochar(mv_par11)+"'  "
		CSQL += "  ORDER BY BQC_CODINT,BQC_CODEMP,BQC_NUMCON,BQC_VERCON,BQC_SUBCON,BQC_VERSUB"
		cSQL := ChangeQuery(cSQL)
		TCQUERY cSQL NEW ALIAS "QRY"
		DbSelectArea("QRY")
		cAliasCab:="BQC"
		
	Else   // Fisica
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Select BG9																	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cSql := "SELECT BG9_CODINT,BG9_CODIGO BG9_CODEMP, '' BG9_CONEMP ,'' BG9_VERCON,'' BG9_SUBCON,'' BG9_VERSUB,'' BG9_MATRIC,'' BG9_TIPREG,BG9_DESCRI BG9_NOMUSR"
		cSql += "FROM "+RetSQLName("BG9")+" BG9
		cSql += "    WHERE  BG9.BG9_FILIAL = '"  + xFilial("BG9") + "'"
		cSql += "    AND BG9.BG9_CODINT = '"  + mv_par01  + "'"
		cSql += "    AND BG9.D_E_L_E_T_ <> '*' "
		cSql += " 	 AND BG9_TIPO = '"+alltrim((cvaltochar(mv_par21)))+"' "
		cSql += "ORDER BY BG9_CODINT,BG9_CODIGO"
		cSQL := ChangeQuery(cSQL)
		TCQUERY cSQL NEW ALIAS "QRY"
		DbSelectArea("QRY")
		cAliasCab:="BG9"
		
	Endif
	
Endif

cAno 	:= mv_par16
cAnoAte := mv_par17
cMes 	:= mv_par18
cMesAte	:= mv_par19

DbGoTop()


If EOF()
	QRY->(DbCloseArea())
	
	Return({.F.,STR0023,cPathSrvJ+wnrel+".##R"})
	
EndIF

While QRY->(!EOF())
	
	IF 	(cCodEmpAnt <> &(QRY->(cAliasCab+"_CODEMP")) .or. cConEmpAnt <> &(QRY->(cAliasCab+"_CONEMP")) .or. ;
		cVerConAnt <> &(QRY->(cAliasCab+"_VERCON")) .or.  cSubConAnt <> &(QRY->(cAliasCab+"_SUBCON")) .or. ;
		cVerSubAnt <> &(QRY->(cAliasCab+"_VERSUB")) .or.  cFamDeAnt  <> &(QRY->(cAliasCab+"_MATRIC")) .or. ;
		cTipregAnt <> &(QRY->(cAliasCab+"_TIPREG"))  )
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Buscando Informações do Relatorio no Fonte PLSA790                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodEmp := &(QRY->(cAliasCab+"_CODEMP"))
		cVerCon := &(QRY->(cAliasCab+"_VERCON"))
		cSubCon := &(QRY->(cAliasCab+"_SUBCON"))
		cVerSub := &(QRY->(cAliasCab+"_VERSUB"))
		cCodOpe := &(QRY->(cAliasCab+"_CODINT"))
		cConEmp := &(QRY->(cAliasCab+"_CONEMP"))
		cFamDe  := &(QRY->(cAliasCab+"_MATRIC"))
		cTipreg := &(QRY->(cAliasCab+"_TIPREG"))
		
		If mv_par20 ==2 //pessoa Juridica
			If  mv_par21 == iif (lWeb,cvaltochar(1),1)
				
				cDesc1:= STR0007 +cCodEmp+ " - " + substr( Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),1,30)+ Space(4) +STR0008+ cConEmp + Space(8) +STR0020 + cSubCon + " - " + substr(Posicione("BQC",1,xFilial("BQC")+cCodOpe+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub,"BQC_DESCRI"),1,30) //"Empresa :  "/"Contrato : "/"  Subcontrato: "
				
			Else
				cDesc1:= STR0007 +cCodEmp+ " - " + substr( Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),1,30)+ Space(4) +STR0008+ cConEmp + Space(8) +STR0020 + cSubCon + " - " + substr(Posicione("BQC",1,xFilial("BQC")+cCodOpe+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub,"BQC_DESCRI"),1,30)+ Space(4) +  STR0009	+cFamDe+"-"+cTipreg +  " "	+substr(&(QRY->(cAliasCab+"_NOMUSR")),1,30) //" Empresa  "###"  Contrato  "###" Matricula  "
			Endif
		Else
			If   mv_par21 == iif (lWeb,cvaltochar(1),1)
				
				cDesc1:= STR0007 +cCodEmp+ " - " + substr(Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),1,30)
				lret:=.T.
			Else
				cDesc1:= STR0007 +cCodEmp+ " - " + substr(Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),1,30)+ Space(4) +  STR0009	+cFamDe+"-"+cTipreg +  " "	+substr(&(QRY->(cAliasCab+"_NOMUSR")),1,30) //" Grupo Empresa  "###"  Empresa  "###" Matricula  "
			Endif
		Endif
		
		
		
		aDadosBx9:=PLS790BX9(dDataDe,dDataAte,cAlias,cAliasCab,cCodOpe ,cCodEmp ,cConEmp ,cVerCon ,cSubCon ,cVerSub,cFamDe ,cTipreg,cAno ,cAnoAte ,cMes,cMesAte,lRel )
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define variaveis...                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados		:=aDadosBx9[1]
		aCab		:=aDadosBx9[2]
		aTipoCab	:=aDadosBx9[3]
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta cabec MES/ANO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDesc2:=""
		For nCtaFor1 := 1 to len(acab)
			If nCtaFor1==3
				loop
			Endif
			If nCtaFor1==1 .OR. nCtaFor1==2
				cDesc2 +=aCab[nCtaFor1][1]+Space(11)
			ELSE
				cDesc2 += Space(6) +aCab[nCtaFor1][1]
			Endif
			
		Next nCtaFor1
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop de Impressao dos dados    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		ProcRegua(Len(aDados))  // seta o tamanho da regua
		
		For nCtaFor = 1 to Len(adados)
			For nCtaLn := 1 to len(adados[nCtaLn])
				If Valtype(aDados[nCtaFor, nCtaLn] )=="C"
					cdados += PadR((iif(empty(aDados[nCtaFor, nCtaLn]),space(len(aDados[nCtaFor, nCtaLn])),aDados[nCtaFor, nCtaLn])),15)
				ElseIf Valtype(aDados[nCtaFor, nCtaLn] )=="U" .and. nCtaLn ==1
					cdados += Padl("",15)
				ElseIf Valtype(aDados[nCtaFor, nCtaLn] )=="U"
					cdados += Padl(Transform(0,"@E 999,999,999.99"),14)
				Else
					If nCtaLn==3
						loop//cdados += Padl("",14)//Padl(Transform(aDados[nCtaFor, nCtaLn],"@E 999"),14)
					Else
						cdados += Padl(Transform(aDados[nCtaFor, nCtaLn],"@E 999,999,999.99"),14)
					Endif
				Endif
				
			Next nCtaLn
			
			IncProc( STR0005 + AllTrim(Str(nCtaFor)) )  // // //"Imprimindo: "
			
			If lAbortPrint
				@nLin,00 PSAY STR0006 // // //"Processo Interrompido pelo Usuario"
				Exit
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                  I M P R E S S A O    D O S    CABECARIO                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  nLin >=40
				nLin := FS_ImpCabe(nLin)
			EndIf
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                  I M P R E S S A O    DA lINHA DE dADOS                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ nLin,00  Psay   cdados
			nLin++
			
			cdados:=""
			
		Next nCtaFor
	Endif
	DbSelectArea("QRY")
	
	If lret ==.T.
		Exit
	Endif
	cCodEmpAnt := &(QRY->(cAliasCab+"_CODEMP"))
	cVerConAnt := &(QRY->(cAliasCab+"_VERCON"))
	cSubConAnt := &(QRY->(cAliasCab+"_SUBCON"))
	cVerSubAnt := &(QRY->(cAliasCab+"_VERSUB"))
	cFamDeAnt  := &(QRY->(cAliasCab+"_MATRIC"))
	cTipregAnt := &(QRY->(cAliasCab+"_TIPREG"))
	
	
	nLin := 80
	
	
	DbSkip()
	
	
Enddo


Set Device  to Screen

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	IIF(!lWeb,OurSpool(wnrel),.t.)
Endif

MS_FLUSH()
QRY->( DbCloseArea() )




Return({.T.,'',cPathSrvJ+wnrel+".##R"})



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ImpCabe º       ³                  º Data ³ 22/12/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressão do cabecario Relatorio                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 					                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FS_ImpCabe(nLin)

Cabec(cTitulo, cDesc1, cDesc2, cNomeProg, cTamanho, nTipo)

nLin := 9

Return(nLin)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSR9960Vld  ³ Autor ³ 			        ³ Data ³ 04.01.11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Valida mes e ano informado.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSR996Vld(nVld)
LOCAL lRet := .T.

If     nVld == 1 //Mes De
	If Alltrim(Upper(mv_par18)) == "ZZ" .Or. Empty(mv_par18) .Or. (mv_par18 > mv_par19 .And. ! empty(mv_par19)) .Or. mv_par18 < "01" .Or. mv_par18 > "12"
		MsgStop("'"+STR0010+"' "+STR0011) //"Mes De"###"Invalido"
		lRet := .F.
	Endif
ElseIf nVld == 2 //Ano De
	If Alltrim(Upper(mv_par16)) == "ZZZZ" .Or. Empty(mv_par16) .Or. (mv_par18 > mv_par19 .And. ! empty(mv_par19))
		MsgStop("'"+STR0012+"' "+STR0011)  //"Ano De"###"Invalido"
		lRet := .F.
	Endif
	
	If ( val(mv_par16) / 1000 ) < 1
		MsgStop(STR0013)  //"Ano Invalido"
		lRet := .F.
	Endif
ElseIf nVld == 3 //Mes Ate
	If Alltrim(Upper(mv_par19)) == "ZZ" .Or. Empty(mv_par19) .Or. (mv_par19 < mv_par18 .And. ! empty(mv_par19)) .Or. mv_par19 < "01" .Or. mv_par19 > "12"
		MsgStop("'"+STR0014+"' "+STR0011)  //"Mes Ate"###"Invalido"
		lRet := .F.
	Endif
ElseIf nVld == 4 //Ano Ate
	If Alltrim(Upper(mv_par17)) == "ZZZZ" .Or. Empty(mv_par17) .Or. (mv_par17 < mv_par16 .And. ! empty(mv_par17))
		MsgStop("'"+STR0015+"' "+STR0011)  //"Ano Ate"###"Invalido"
		lRet := .F.
	Else
		If ( Val(mv_par17) - Val(mv_par16) ) > 1
			MsgStop(STR0016+" '"+STR0012+"' "+STR0017+" '"+STR0015+"' "+STR0018)  //"A diferença entre o"###"Ano De"###"e o"###"Ano Ate"###"nao pode passar de 1 ano."
			lRet := .F.
		Endif
	Endif
	
	If mv_par18+mv_par16 > mv_par19+mv_par17
		MsgStop(STR0019)  //"Mes e Ano De maior que Mes e Ano Ate"
		lRet := .F.
	Endif
	
	If ( val(mv_par17) / 1000 ) < 1
		MsgStop(STR0013)  //"Ano Invalido"
		lRet := .F.
	Endif
Endif

Return(lRet)


