#INCLUDE "CTBR355.ch"
#INCLUDE "PROTHEUS.Ch"

Static __lDefTop := IfDefTopCTB()    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR355  ³ Autor ³Felipe c. Cunha        ³ Data ³ 01.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Lancamentos                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTBR355                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR355()

Local oReport
Local lOk			:= .T.
Local cPerg			:= STR0025 //"CTR355"
Private titulo		:= STR0001 //"Relatorio de conferencia de lancamentos"
Private nomeprog	:= STR0026 //"CTBR355"
Private m_pag		:= 1       
Private aSetOfBook                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relatorio disponivel somente para ambientes TOPCONN/DBACESS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !__lDefTop
	MsgAlert(STR0023) //"Relatorio disponivel somente para ambientes TOPCONN/DBACESS"
	lOk := .T.
Endif

If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao das perguntas utilizadas pelo relatorio       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustSx1( cPerg )
	If FindFunction("TRepInUse") .And. TRepInUse() 
		oReport := CTBR355R4()	//R4
    	If valtype( oReport ) == 'O'
			oReport:PrintDialog()
		Endif	
		oReport := nil
	Else
		Return CTBR355R3()	//R3
	EndIf
EndIf

Return                                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡…o    ³ ReportDef ³ Autor ³Felipe C. Cunha       ³ Data ³ 01.01.12 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR355R4()
Local oSection1		//Cabecalho
Local oSection2		//Valores
Local oSection3		//SubTotais
Local oSection4		//Saldo
Local cAlias1 	:= ""
Local oReport 	:= STR0026 			 //"CTBR355"
Local cPerg	  	:= STR0025 			 //"CTR355"
Local cDescri 	:= STR0002 + STR0003 //"Este programa ir  imprimir a relacao de lancamentos de acordo com os parametros solicitados"
Local cTitulo 	:= STR0001 			 //"Relatorio de conferencia de lancamentos"
Local nDecimais := 0
Local oTRFDeb,oTRFCrd

Local oTotais
Local oBreak
Local oDebito
Local oCredito
Local oSecFil	

AjustSx1( cPerg )
Pergunte(STR0025,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle de Configuração de Livros                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSetOfBook := CTBSetOf(mv_par04)
If !ct040Valid(mv_par04)
	lRet := .F.
Else
	aSetOfBook := CTBSetOf(mv_par04)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o numero de decimais                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDecimais := DecimalCTB(aSetOfBook,mv_par11)                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a 1a. secao do relatorio - Cabeçalho          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= TReport():New(oReport,titulo,cPerg, {|oReport| ReportDef(oReport, nDecimais, cAlias1)},cDescri)

oSection1 := TRSection():New( oReport, cTitulo, {"cAlias1"})
TRCell():New(oSection1,"CABEC"	,"cAlias1",/*Titulo*/	,/*Picture*/,800/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//Cabeçalho

oReport:SetUseGC(.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a 2a. secao do relatorio - VALORES            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2 := TRSection():New( oReport, STR0024, {"cAlias1"})	//Lancamentos Contabeis-Detalhes
//oSection2:SetHeaderPage(.F.)
oSection2:setHeaderSection(.T.)
TRCell():New(oSection2,"CT2_LOTE"	,"cAlias1",/*Titulo*/			,X3Picture("CT2_LOTE"  )/*Picture*/,TamSX3("CT2_LOTE")[1]	/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//Lote
TRCell():New(oSection2,"CT2_SBLOTE"	,"cAlias1",/*Titulo*/			,X3Picture("CT2_SBLOTE")/*Picture*/,TamSX3("CT2_SBLOTE")[1]/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//SubLote
TRCell():New(oSection2,"CT2_DOC"	,"cAlias1",/*Titulo*/			,X3Picture("CT2_DOC"   )/*Picture*/,TamSX3("CT2_DOC")[1]	/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//Documento
TRCell():New(oSection2,"CT2_LINHA"	,"cAlias1",/*Titulo*/			,X3Picture("CT2_LINHA" )/*Picture*/,TamSX3("CT2_LINHA")[1]	/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//Linha
TRCell():New(oSection2,"CT2_DATA"	,"cAlias1",/*Titulo*/			,X3Picture("CT2_DATA"  )/*Picture*/,TamSX3("CT2_DATA")[1]	/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//Data
TRCell():New(oSection2,"CT2_HIST"	,"cAlias1",/*Titulo*/			,X3Picture("CT2_HIST"  )/*Picture*/,TamSX3("CT2_HIST")[1]	/*Tamanho*/	,/*lPixel*/,/*{|| }*/)	//Historico
TRCell():New(oSection2,"DEBITO"		,"cAlias1","Débito"	/*Titulo*/	,X3Picture("CT2_VALOR" )/*Picture*/,TamSX3("CT2_VALOR")[1]	/*Tamanho*/	,/*lPixel*/,{|| if(CT2_DC == "1" .Or. (CT2_DC == "3" .And. CT2_DEBITO == mv_par13) ,CT2_VALOR,0) })	//"Debito"
TRCell():New(oSection2,"CREDITO"	,"cAlias1","Crédito"/*Titulo*/	,X3Picture("CT2_VALOR" )/*Picture*/,TamSX3("CT2_VALOR")[1]	/*Tamanho*/	,/*lPixel*/,{|| if(CT2_DC == "2" .Or. (CT2_DC == "3" .And. CT2_CREDITO == mv_par13),CT2_VALOR,0) })	//"Credito"
TRCell():New(oSection2,"CT2_OBSCNF"	,"cAlias1",/*Titulo*/			,                       /*Picture*/,/*Tamanho*/		,/*lPixel*/,/*{|| }*/)	//"Historico"
TRFunction():New(oSection2:Cell("DEBITO")	,"TOTDEB"	,"SUM",,,"@E 999,999,999,999.99",,.T.,.f.)
TRFunction():New(oSection2:Cell("CREDITO")	,"TOTCRED"	,"SUM",,,"@E 999,999,999,999.99",,.T.,.F.)
oTRFDeb := TRFunction():New(oSection2:Cell("DEBITO")	,"SALDO"	,"ONPRINT", oBreak	 ,"Saldo","@E 999,999,999,999.99",{|| IIf(oSection2:GetFunction("TOTCRED"):GetLastValue() - oSection2:GetFunction("TOTDEB"):GetLastValue()<=0,ABS(oSection2:GetFunction("TOTCRED"):GetLastValue() - oSection2:GetFunction("TOTDEB"):GetLastValue()),oTRFDeb:Disable()) },.T.,.f.)
oTRFCrd := TRFunction():New(oSection2:Cell("CREDITO")	,"SALDO"	,"ONPRINT", oBreak	 ,"Saldo","@E 999,999,999,999.99",{|| IIf(oSection2:GetFunction("TOTCRED"):GetLastValue() - oSection2:GetFunction("TOTDEB"):GetLastValue()>0,ABS(oSection2:GetFunction("TOTCRED"):GetLastValue() - oSection2:GetFunction("TOTDEB"):GetLastValue()),oTRFCrd:Disable()) },.T.,.f.)

oSection2:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GESTAO - inicio, Relacao das filiais selecionadas para compor o relatorio	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecFil := TRSection():New(oReport,"SECFIL",{"CT2"})
TRCell():New(oSecFil,"CODFIL",,STR0026,/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)					//"Código"	
TRCell():New(oSecFil,"EMPRESA",,STR0027,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)					//"Empresa"
TRCell():New(oSecFil,"UNIDNEG",,STR0028,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)					//"Unidade de negocio"
TRCell():New(oSecFil,"NOMEFIL",,STR0029,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)					//"Filial"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GESTAO - Fim	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return oReport                            

/*                                                        
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ReportPrint³ Autor ³ Felipe C. Cunha     ³ Data ³ 01.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Query de impressao do relatorio                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR262                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/            
Static Function ReportPrint( oReport, nDecimais, cAlias1 )
Local cQuery  	:= "CT2"
Local cWhere  	:= ""

Local oSection2		:= oReport:Section(1)
Local aSelFil		:= {}
Local nRegSM0		:= 0 
Local aSM0			:= {}
Local nTamEmp		:= 0
Local nTamUnNeg		:= 0
Local nTamTit		:= 0
Local nX			:= 0
Local cFiLSel		:= ""
Local oSecFil		:= oReport:Section("SECFIL") 

#IFDEF TOP
	If MV_PAR17 == 1
		nRegSM0 := SM0->(Recno())
		If FindFunction("FwSelectGC")
			aSelFil := FwSelectGC()
		Else
			aSelFil := AdmGetFil(.F.,.F.,"CT2")
		Endif
		SM0->(DbGoTo(nRegSM0))
	Endif
	If Empty(aSelFil)
		Aadd(aSelFil,cFilAnt)
	Endif
#ELSE
	aSelFil := {}
#ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GESTAO - inicio, imprime a lista de filiais selecionadas para o relatorio	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSelFil) > 1 
	oSection2:SetHeaderSection(.F.)
	aSM0 := FWLoadSM0()
	nTamEmp := Len(FWSM0LayOut(,1))
	nTamUnNeg := Len(FWSM0LayOut(,2))
	cTitulo := oReport:Title()
	oReport:SetTitle(cTitulo + " (" + STR0030 + ")")		//"Filiais selecionadas para o relatorio"
	nTamTit := Len(oReport:Title())
	oSecFil:Init()  
	oSecFil:Cell("CODFIL"):SetBlock({||cFilSel})
	oSecFil:Cell("EMPRESA"):SetBlock({||aSM0[nLinha,SM0_DESCEMP]})
	oSecFil:Cell("UNIDNEG"):SetBlock({||aSM0[nLinha,SM0_DESCUN]})
	oSecFil:Cell("NOMEFIL"):SetBlock({||aSM0[nLinha,SM0_NOMRED]})
	For nX := 1 To Len(aSelFil)
		nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX]})
		If nLinha > 0
			cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
			oSecFil:PrintLine()
		Endif
	Next
	oReport:SetTitle(cTitulo)
	oSecFil:Finish()
	oSection2:SetHeaderSection(.T.)
	oReport:EndPage()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GESTAO - Fim	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Section2 - Monta condicao padrão para querys	       	 ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Imprime?
If mv_par01 == 1 	  //Nao Conferidos
	cWhere	:=	" CT2_CONFST   = ' ' "
ElseIf mv_par01 == 2 //
	cWhere	:=	" CT2_CONFST   = '2' "
ElseIf mv_par01 == 3 // Conferidos
	cWhere	:=	" CT2_CONFST   = '1' "
Endif 

//Seleciona Filial "SIM"
If mv_par17 == 1
	cWhere	+=	" AND CT2_FILIAL IN ("+SelectFil(aSelFil)+") "
Else
	cWhere	+=	" AND CT2_FILIAL = '"+xFilial("CT2")+"' "
EndIf

//Da Data/Ate a Data
cWhere	+=	" AND CT2_DATA BETWEEN '" + Dtos(mv_par02)+"' AND '" + Dtos(mv_par03)+"' "

//Do Lote/Ate o Lote
cWhere	+=	" AND CT2_LOTE BETWEEN '"+(mv_par05)+"' AND '"+(mv_par06)+"' "

//Do SubLote/Ate o SubLote
cWhere	+=	" AND CT2_SBLOTE BETWEEN '"+(mv_par07)+"' AND '"+(mv_par08)+"' "

//Do Documento/Ate o Documento
cWhere	+=	" AND CT2_DOC BETWEEN '"+(mv_par09)+"' AND '"+(mv_par10)+"' "

//Moeda
cWhere	+=	" AND CT2_MOEDLC     = '"+(mv_par11)+"' "

//Tipo de Saldo
cWhere	+=	" AND CT2_TPSALD    = '"+(mv_par12)+"' "

//Conta
cWhere	+=	" AND (CT2_CREDIT    = '" + (mv_par13) + "' OR CT2_DEBITO = '"+(mv_par13) + "')"

//Centro de Custo
If !Empty(mv_par14)
	cWhere	+=	" AND CT2_CCC    = '"+(mv_par14)+"' "
EndIf

//Item Contabil
If !Empty(mv_par15)
	cWhere	+=	" AND CT2_ITEMC    = '"+(mv_par15)+"' "
EndIf

//Classe de Valor
If !Empty(mv_par16)
	cWhere	+=	" AND CT2_CLVLCR   = '"+(mv_par16)+ "' "
EndIf	 

#IFDEF TOP
	cAlias1 := GetNextAlias()
	cQuery := "		SELECT  CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,"  + CRLF
	cQuery += "			CT2_LINHA,CT2_DC,CT2_TPSALD,CT2_DEBITO,CT2_CREDIT,	"  + CRLF
	cQuery += "			CT2_VALOR,CT2_CONFST, CT2_OBSCNF,CT2_HIST,			"  + CRLF
	cQuery += "			CT2_SEQLAN,CT2_EMPORI,CT2_FILORI,					"  + CRLF
	cQuery += "			CT2_MOEDLC											"  + CRLF
	cQuery += "	        FROM " + RetSqlName("CT2") + " CT2					"  + CRLF
	//    WHERE CT2_FILIAL = '"+xFilial('CT2')+"' "
	cQuery += "      	WHERE " + CWHERE							 		   + CRLF
	cQuery += "		    AND CT2_DC   IN  ('1', '2', '3')					"  + CRLF
	cQuery += "		    AND D_E_L_E_T_ = ' '								"  + CRLF
	cQuery += "		    ORDER BY CT2_DATA									"  + CRLF
	cQuery := ChangeQuery(cQuery)
	MemoWrite( 'CTBR355.SQL', cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"cAlias1",.T.,.T.)
	TcSetField("cAlias1","CT2_DATA","D",8,0)
	("cAlias1")->(DbGoTop())
	DbSelectArea("cAlias1")
#ENDIF             

Return("cAlias1")


/*                                                        
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ReportPrint³ Autor ³ Felipe C. Cunha     ³ Data ³ 01.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Query de impressao do relatorio                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR262                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/            
Static Function ReportDef( oReport, nDecimais, cAlias1 )
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local oSection3 := oReport:Section(3)
Local oSection4 := oReport:Section(4)
Private nSubTot := 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Cabeçalho             	                        	 ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetCustomText( {|| Cabec262( oReport ) })  
titulo	:= oReport:Title()  

ReportPrint( oReport, nDecimais, cAlias1 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Dados Section1                        	             ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(mv_par13)
	cConta	:=	Alltrim(mv_par13) + " - "+Alltrim(Posicione("CT1",1,xFilial()+mv_par13,"CT1_DESC01"))
Else                           
	cConta := STR0020 //"Todos"
EndIf

If !Empty(mv_par14)
	cCusto	:=Alltrim(mv_par14) + " - "+Alltrim(Posicione("CTT",1,xFilial('CTT')+mv_par14,"CTT_DESC01"))
Else
	cCusto := STR0020 //"Todos"
Endif                     

If !Empty(mv_par15)
	cItem	:=Alltrim(mv_par15) + " - "+Alltrim(Posicione("CTD",1,xFilial('CTD')+mv_par15,"CTD_DESC01"))
Else
	cItem	:= STR0020 //"Todos"
Endif

If !Empty(mv_par16)
	cClasse	:=Alltrim(mv_par16) + " - "+Alltrim(Posicione("CTH",1,xFilial('CTH')+mv_par16,"CTH_DESC01"))
Else
	cClasse	:= STR0021 //"Todas"
Endif

oSection1:SetHeaderSection(.F.) 
oReport:SkipLine() //Salta Linha
oSection1:init()             
oSection1:Cell("CABEC"):SetBlock({|| STR0008 + Alltrim(cConta) + STR0009 + Alltrim(cCusto) + STR0010 + Alltrim(cItem) + STR0011 + Alltrim(cClasse)})
oSection1:PrintLine()           
oReport:ThinLine() //Imprime Linha Fina

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Dados Section2                        	             ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:Print() // Imprime dados Section2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Linha Preparado Por                   	             ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SkipLine() //Salta Linha
oReport:ThinLine() //Imprime Linha Fina
oReport:SkipLine() 
oReport:PrintText(STR0012 + cUserName)//"Preparado por: "
oReport:SkipLine() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Linha Aprovado Por                   	             ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:PrintText(STR0013)//"Aprovado por: "
oReport:SkipLine() 
oReport:ThinLine()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Linha Observação                    	             ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SkipLine() 
oReport:PrintText(STR0014) //"Observacao: "
oReport:SkipLine() 
oReport:SkipLine() 
oReport:SkipLine() 
oReport:FatLine()  //Imprime Linha

DbCloseArea()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Cabec262   ³ Autor ³ Felipe C. Cunha     ³ Data ³ 01.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Insere novas perguntas ao SX1                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR262                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cabec262( oReport )
Local aArea		:= GetArea()
Local aCabec	:= {}
Local cChar		:= chr(160)  // caracter dummy para alinhamento do cabeçalho

SX3->( DbSetOrder(2) )
SX3->( MsSeek( "A1_CGC" , .t.))

If SM0->(Eof())                                
	SM0->( MsSeek( cEmpAnt + cFilAnt , .T. ))
Endif

aCabec := {	"__LOGOEMP__" , cChar + "         " + SM0->M0_NOMECOM ;
	      + "         " + cChar + RptFolha+ TRANSFORM(oReport:Page(),'999999');
          , cChar + "         " + Transform( Alltrim( SM0->M0_CGC ), alltrim( SX3->X3_PICTURE ));
          + "         " + cChar;          
          , "SIGA / " + "CTBR355" + " /v." + cVersao ; //"SIGA / ATFR262 /v."
          + "         " + cChar + UPPER(AllTrim(titulo)) ;
          + "         " + cChar ;
          , RptHora + " " + time() ;
          + "         " + cChar + RptEmiss + " " + Dtoc(dDataBase) }
RestArea( aArea )

Return aCabec


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustSx1     ³ Autor³Felipe c. Cunha       ³Data³ 01.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria nova pergunta para o relatorio.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustSx1(cPerg)  
Local aArea 	:= GetArea() 
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}           

Aadd(aHelpPor,"Informe a situacao a imprimir.          ")
Aadd(aHelpSpa,"Informe la situacion a imprimir.        ")
Aadd(aHelpEng,"Enter the situation to print.           ")
PutSX1(cPerg,"01","Imprime ?","Imprime ?" ,"Print ?","mv_ch1","N",1,0,1,"C","",""   ,"S","","mv_par01","Nao conferidos","No conferidos","Not confered","","Re-analise","Reanalisis","Re-analisis","Conferidos","Conferidos","Confered","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
PutHelp( "P." + cPerg + "01.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a data inicial a ser            ")		
Aadd(aHelpPor,"considerada.                            ")
Aadd(aHelpSpa,"Informe la fecha inicial que se         ")
Aadd(aHelpSpa,"considerará.                            ")
Aadd(aHelpEng,"Enter the initial date to be considered.")
PutSx1(cPerg,"02","Da Data: ","¨De Fecha","From Date:","mv_ch2","D",8,0,0,"G","","","","S","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "02.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a data final a ser considerada. ")
Aadd(aHelpSpa,"Informe la fecha final que se           ")
Aadd(aHelpSpa,"considerará.                            ")
Aadd(aHelpEng,"Enter the final date to be considered.  ")
PutSx1(cPerg,"03","Ate a Data:" ,"¨A Fecha?","To Date:","mv_ch3","D",8,0,0,"G","","","","S","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "03.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o codigo de livros.             ")		
Aadd(aHelpSpa,"Informe el codigo de libro.             ")
Aadd(aHelpEng,"Enter the set of books.                 ")
PutSx1(cPerg,"04","Cod. Config. Livros ?","Codigo Config Libros ?","T.Rec.Conf.Code ?","mv_ch4","C",3,0,0 ,"G","","CTN","","S","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "04.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o lote inicial a ser            ")
Aadd(aHelpPor,"considerado.                            ")
Aadd(aHelpSpa,"Informe el lote inicial que se          ")
Aadd(aHelpSpa,"considerará.                            ")
Aadd(aHelpEng,"Enter the initial lot to be considered  ")
PutSx1(cPerg,"05","Do Lote?","¨De Lote?","From Lot?","mv_ch5","C",6,0,0 ,"G","",""   ,"","S","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "05.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o lote final a ser considerado. ")
Aadd(aHelpSpa,"Informe el lote final que se considerará")
Aadd(aHelpEng,"Enter the final lot to be considered.   ")
PutSx1(cPerg,"06","Ate o Lote?","¨A Lote?","To Lot?","mv_ch6","C",6,0,0,"G","",""   ,"","S","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "06.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o sublote inicial a ser         ")
Aadd(aHelpPor,"considerado.                            ")
Aadd(aHelpSpa,"Informe el sublote inicial  que se      ")
Aadd(aHelpSpa,"considerará.                            ")
Aadd(aHelpEng,"Enter the initial sublot to be          ")
AAdd(aHelpEng,"considered.                             ")
PutSx1(cPerg,"07","Do SubLote?","¨De SubLote?","From SubLot Number?","mv_ch7","C",3,0,0,"G","","SB","","S","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "07.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o sublote final a ser           ")		
Aadd(aHelpPor,"considerado.							   ")
Aadd(aHelpSpa,"Informe el sublote final  que se        ")
Aadd(aHelpSpa,"considerará.							   ")
Aadd(aHelpEng,"Enter the final sublot to be            ")
AAdd(aHelpEng,"considered.                             ")
PutSx1(cPerg,"08","Ate o Sublote?","¨A SubLote?","To SubLot Number?","mv_ch8","C",3,0,0,"G","","SB","","S","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "08.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o documento inicial a ser       ")
Aadd(aHelpPor,"considerado.                            ")
Aadd(aHelpSpa,"Informe el documento inicial que se     ")
Aadd(aHelpSpa,"considerará.                            ")
Aadd(aHelpEng,"Enter the initial document to be        ")
AAdd(aHelpEng,"considered.                             ")
PutSx1(cPerg,"09","Do Documento?","¨De Documento?","From Document Number?","mv_ch9","C",6,0,0,"G","","","","S","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "09.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o documento final a ser        ")		
Aadd(aHelpPor,"considerado.                           ")
Aadd(aHelpSpa,"Informe el documento final que se      ")
Aadd(aHelpSpa,"considerará.                           ")
Aadd(aHelpEng,"Enter the final document to be         ")
AAdd(aHelpEng,"considered.                            ")
PutSx1(cPerg,"10","Ate o Documento?","¨A Documento?","To Document Number?","mv_cha","C",6,0,0,"G","","","","S","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "10.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a moeda dos lancamentos.       ")
Aadd(aHelpSpa,"Informe la moneda de los asientos.     ")
Aadd(aHelpEng,"Enter the entries currency.            ")
PutSx1(cPerg,"11","Moeda ?","Moneda ","Currency ?","mv_chb","C",2,0,0,"G","","CTO","S","","mv_par11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "11.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o tipo de saldo.               ")
Aadd(aHelpSpa,"Informe el tipo de saldo.              ")
Aadd(aHelpEng,"Enter the balance type.                ")
PutSx1(cPerg,"12","Tipo de saldo ?","Tipo de saldo","Balance type ?","mv_chc","C",1,0,0,"G","","SLD","S","","mv_par12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "12.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a conta.                      ")		
Aadd(aHelpSpa,"Informe la cuenta.                    ")
Aadd(aHelpEng,"Enter the account.                    ")
PutSx1(cPerg,"13","Conta ?","Cuenta ","Account ?","mv_chd","C",TamSx3('CT1_CONTA')[1],0,,"G","","CT1","S","0","mv_par13","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "13.", aHelpPor, aHelpEng, aHelpSpa, .T. )	
dbSelectArea( "SX1" )
dbSetOrder( 1 )
If DbSeek( PadR( cPerg , Len( SX1->X1_GRUPO )) + "13" )
	Reclock("SX1", .F.)
	SX1->X1_VALID := "naovazio()"
	MsUnlock()
EndIf

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o centro de custo.            ")
Aadd(aHelpSpa,"Informe el centro de costo.           ")
Aadd(aHelpEng,"Enter the cost center.                ")
PutSx1(cPerg,"14","Centro de custo ?","Centro de costo ?","Cost center","mv_che","C",TamSx3('CTT_CUSTO')[1],0,,"G","","CTT","S","0","mv_par14","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "14.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe o item contabil.              ")
Aadd(aHelpSpa,"Informe el item contable.             ")
Aadd(aHelpEng,"Enter the account item.               ")
PutSx1(cPerg,"15","Item contabil de ?","Item contable de?","From account item ?","mv_chf","C",TamSx3('CTD_ITEM')[1],0,,"G","","CTD","S","0","mv_par15","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "15.", aHelpPor, aHelpEng, aHelpSpa, .T. )	

aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Informe a classe de valor.            ")
Aadd(aHelpSpa,"Informe la clase de valor.            ")
Aadd(aHelpEng,"Enter the initial value.              ")
PutSx1(cPerg,"16","Classe de valor ?","Clase de valor ?","Value cat.?","mv_chg","C",TamSx3('CTH_CLVL')[1],0,,"G","","CTH","S","0","mv_par16","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutHelp( "P." + cPerg + "16.", aHelpPor, aHelpEng, aHelpSpa, .T. )	
  
aHelpPor	:= {}
aHelpSpa	:= {}
aHelpEng	:= {}
Aadd(aHelpPor,"Escolha Sim se deseja selecionar as     ")
Aadd(aHelpPor,"filiais. Esta pergunta somente terá     ") 
Aadd(aHelpPor,"efeito em ambiente TOTVSDBACCESS        ")  
Aadd(aHelpPor,"(TOPCONNECT) /TReport.			 	   ") 
Aadd(aHelpSpa,"Elija Sí si desea seleccionar afiliados.")
Aadd(aHelpSpa,"Esta pregunta sólo se llevará a efecto ")
Aadd(aHelpSpa,"en el medio ambiente TOTVSDBACCESS     ")
Aadd(aHelpSpa,"(TOPCONNECT) / treport.                ")
Aadd(aHelpEng,"Choose Yes if you want to select       ")
Aadd(aHelpEng,"affiliates This question will only take")
Aadd(aHelpEng,"effect on the environment TOTVSDBACCESS")
Aadd(aHelpEng," (TOPCONNECT) / treport.               ")
PutSx1(cPerg,"17","Seleciona Filiais ?","¿Selecciona sucursales?","Select branch offices?","mv_chh","N",1,0,2,"C","","","","","mv_par17","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",{"Determina a escolha de filiais para         ","a impressao do relatorio.               "},{"Selecciona las sucursales deseadas. Si","NO solamente la sucursal actual es","afectado."},{"Select desired branch offices. If NO","only current branch office will be","affected."},"")                                            //-- 36 - X1_HELP
PutHelp( "P." + cPerg + "17.", aHelpPor, aHelpEng, aHelpSpa, .T. )	
RestArea(aArea)

Return                  
               
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR355R3³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao na Release 3                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTBR355                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBR355R3()

Local WnRel

Local cString		:= "CT2" 
Local cDesc1 		:= OemToAnsi(STR0002) //"Este programa ira  imprimir a relacao de lancamentos"
Local cDesc2 		:= OemToAnsi(STR0003) //"de acordo com os parametros solicitados"
Local cDesc3		:= ""
Local Titulo 		:= STR0001 //"Relatorio de conferencia de lancamentos"
Local lRet			:= .T.  
Local nQuadro		:= 0 
Private Tamanho		:= "G"
Private aLinha  	:= { }
Private aReturn 	:= { OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private cPerg   	:= "CTR355"
Private nomeprog	:= "CTBR355"
Private nLastKey	:= 0
Private lSalLin		:= .T.

If ( !AMIIn(34) )	// Acesso somente pelo SIGACTB
	Return
EndIf

wnrel := "CTBR355"

AjustSx1( cPerg )

Pergunte("CTR355",.F.)

/*
SetPrint ( < cAlias > , < cProgram > , [ cPergunte ] , [ cTitle ] , [ cDesc1 ] , [ cDesc2 ] , [ cDesc3 ] , [ lDic ] , [ aOrd ] , [ lCompres ] , [ cSize ] , [ uParm12 ] , [ lFilter ] , [ lCrystal ] , [ cNameDrv ] , [ uParm16 ] , [ lServer ] , [ cPortPrint ] ) --> cReturn
 */

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey = 27
	Set Filter To
	Return
Endif


If !lRet	
	Set Filter To
	Return
EndIf

// SetDefault(aReturn,cString)
SetDefault(aReturn,cString,,,Tamanho,aReturn[4])

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR355Imp(@lEnd,wnRel,cString,aSetOfBook)})

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return                                                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTR355IMP ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 10/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Diario Geral                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ CTR355Imp(lEnd,wnRel,cString,aSetOfBook,aCebMoeda)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅ±±
±±³Parametros ³ ExpL1   - A‡ao do Codeblock                                ³±±
±±³           ³ ExpC1   - T¡tulo do relat¢rio                              ³±±
±±³           ³ ExpC2   - Mensagem                                         ³±±
±±³           ³ ExpA1   - Matriz ref. Config. Relatorio                    ³±±
±±³           ³ ExpA2   - Matriz ref. a moeda                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTR355Imp(lEnd,WnRel,cString,aSetOfBook)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local CbTxt
Local Cbcont
Local cQuery	:=	""
					//  0         1         2         3          4        5         6         7         8         9        10        11        12        13        14        15        16        17        18
					//  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local cCabec1		:= STR0015 //"Lote   Sublote Documento Linha Data      Historico                                             Debito              Credito Observacao                                                  "
Local cCabec2		:= ''
Local cTitulo		:= STR0006 //"Conferencia de lancamentos "

Local cPicture
Local cSeparador	:= ""
Local cMascara
Local cCancel		:= OemToAnsi(STR0007) //"Cancelado pelo usuario"

Local nTotDeb		:= 0
Local nTotCred	 	:= 0
Local cConta	:=	""
Local cCusto	:=	""
Local cItem 	:=	""
Local cClasse	:=	""

Local nRegSM0	:=	0
Local aSelFil	:={}

SetRegua(3)
/*
If nTamConta > 20
    			//  0         1         3          4        5         6         7         8         9        10        11        12        13        14        15        16        17        18
				//  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	cCabec1		:= 'Data       Debito                                     Credito              '
	cCabec2		:= '                                                      Historico                               Documento                 Debito              Credito             Observacao                       '
Endif 
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80000

#IFDEF TOP
	If MV_PAR17 == 1
		nRegSM0 := SM0->(Recno())
		If FindFunction("FwSelectGC")
			aSelFil := FwSelectGC()
		Else
			aSelFil := AdmGetFil(.F.,.F.,"CT2")
		Endif
		SM0->(DbGoTo(nRegSM0))
	Endif
	If Empty(aSelFil)
		Aadd(aSelFil,cFilAnt)
	Endif
#ELSE
	aSelFil := {}
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par04)
	lRet := .F.
Else
	aSetOfBook := CTBSetOf(mv_par04)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando definicoes para impressao -> Decimais, Picture,   ³
//³ Mascara da Conta                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par11)

If Empty(aSetOfBook[2])
	cMascara := GetMv("MV_MASCARA")
Else
	cMascara := RetMasCtb(aSetOfBook[2],@cSeparador)
EndIf
IncRegua(STR0016) //"Selecionando dados..."
//Monta condicao padrão para ambas querys
//Seleciona Filial "SIM"
If mv_par17 == 1
	cWhere	:=	" WHERE CT2_FILIAL IN ("+SelectFil(aSelFil)+") "
Else
	cWhere	:=	" WHERE CT2_FILIAL = '"+xFilial("CT2")+"' "
EndIf
If	mv_par02 == mv_par03
	cWhere	+=	" AND CT2_DATA    = '"+Dtos(mv_par02)+"' "
Else
	cWhere	+=	" AND CT2_DATA BETWEEN '"+Dtos(mv_par02)+"' AND '"+Dtos(mv_par03)+"' "
Endif	
If	mv_par05 == mv_par06
	cWhere	+=	" AND CT2_LOTE    = '"+(mv_par05)+"' "
Else
	cWhere	+=	" AND CT2_LOTE BETWEEN '"+(mv_par05)+"' AND '"+(mv_par06)+"' "
Endif	
If	mv_par07 == mv_par08
	cWhere	+=	" AND CT2_SBLOTE    = '"+(mv_par07)+"' "
Else
	cWhere	+=	" AND CT2_SBLOTE BETWEEN '"+(mv_par07)+"' AND '"+(mv_par08)+"' "
Endif	
If	mv_par09 == mv_par10
	cWhere	+=	" AND CT2_DOC    = '"+(mv_par09)+"' "
Else
	cWhere	+=	" AND CT2_DOC BETWEEN '"+(mv_par09)+"' AND '"+(mv_par10)+"' "
Endif	                     
//MARCADOS PARA DETALHE
If mv_par01 == 1
//NAO CONFERIDOS
	cWhere	+=	" AND CT2_CONFST   = ' ' "
ElseIf mv_par01 == 2
	cWhere	+=	" AND CT2_CONFST   = '2' "
ElseIf mv_par01 == 3
	//CONFERIDOS
	cWhere	+=	" AND CT2_CONFST   = '1' "
Endif 

cWhere	+=	" AND CT2_MOEDLC     = '"+(mv_par11)+"' "
cWhere	+=	" AND CT2_TPSALD    = '"+(mv_par12)+"' "
cWhere	+=	" AND D_E_L_E_T_ = ' ' "

//Monta a query para o credito

cQuery	+= " (SELECT CT2_DATA,CT2_DEBITO,CT2_CREDIT,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_VALOR,CT2_LINHA,CT2_DC,CT2_OBSCNF,CT2_HIST,"
cQuery	+=	"CT2_FILIAL,CT2_SEQLAN,CT2_EMPORI,CT2_FILORI,CT2_DOC "
cQuery	+=	" FROM "+RetSqlName('CT2') +" CT2 "
cQuery	+=	cWhere               
cQuery	+=	" AND CT2_CREDIT    = '"+(mv_par13)+"' "
If !Empty(mv_par14)
	cQuery	+=	" AND CT2_CCC    = '"+(mv_par14)+"' "
Endif
If !Empty(mv_par15)
	cQuery	+=	" AND CT2_ITEMC    = '"+(mv_par15)+"' "
Endif
If !Empty(mv_par16)
	cQuery	+=	" AND CT2_CLVLCR   = '"+(mv_par16)+"' "
Endif	
cQuery	+=	" AND CT2_DC   IN  ('2', '3')) "
cQuery	+= " UNION ALL "	

//Monta a query para o debito
cQuery	+= " (SELECT CT2_DATA,CT2_DEBITO,CT2_CREDIT,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_VALOR,CT2_LINHA,CT2_DC,CT2_OBSCNF,CT2_HIST,"
cQuery	+=	"CT2_FILIAL,CT2_SEQLAN,CT2_EMPORI,CT2_FILORI,CT2_DOC  "
cQuery	+=	" FROM "+RetSqlName('CT2') +" CT2 "
cQuery	+=	cWhere
cQuery	+=	" AND CT2_DEBITO    = '"+(mv_par13)+"' "
If !Empty(mv_par14)
	cQuery	+=	" AND CT2_CCD    = '"+(mv_par14)+"' "
Endif
If !Empty(mv_par15)
	cQuery	+=	" AND CT2_ITEMD    = '"+(mv_par15)+"' "
Endif
If !Empty(mv_par16)
	cQuery	+=	" AND CT2_CLVLDB   = '"+(mv_par16)+"' "
Endif	
cQuery	+=	" AND CT2_DC   IN ('1', '3') )"
cQuery	+=	" ORDER BY CT2_DATA "

//cQuery		:=	ChangeQuery(cQuery)
//Obtem os dados
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"CT2QRY", .F., .T.)
SX3->(DbSetOrder(1))
sx3->(DbSeek('CT2'))
While !SX3->(EOF()) .And. SX3->X3_ARQUIVO == "CT2"
	If SX3->X3_TIPO <> 'C' .And. SX3->X3_CONTEXT <> 'V'
		TCSetField("CT2QRY", SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL)
	Endif
	SX3->(DBSkip())
Enddo
cConta	:=	Alltrim(mv_par13) + " / "+Alltrim(Posicione("CT1",1,xFilial()+mv_par13,"CT1_DESC01"))
If !Empty(mv_par14)
	cCusto	:=Alltrim(	mv_par14) + " / "+Alltrim(Posicione("CTT",1,xFilial('CTT')+mv_par14,"CTT_DESC01")  )
Else
	cCusto := STR0020 //"Todos"
Endif
If !Empty(mv_par15)
	cItem	:=Alltrim(	mv_par15) + " / "+Alltrim(Posicione("CTD",1,xFilial('CTD')+mv_par15,"CTD_DESC01") )
Else
	cItem	:= STR0020 //"Todos"
Endif
If !Empty(mv_par16)
	cClasse	:=Alltrim(	mv_par16) + " / "+Alltrim(Posicione("CTH",1,xFilial('CTH')+mv_par16,"CTH_DESC01"))
Else
	cClasse	:= STR0021 //"Todas"
Endif

dbSelectArea("CT2QRY")
IncRegua(STR0022) //'Imprimindo dados...'
While !EOF()
	IF lEnd
		@Prow()+1, 0 PSAY cCancel 
		Exit
	EndIF                                                            
	If Li > 60
		//Primeira vez
		If Li==80000
			li:= cabec(cTitulo,cCabec1,cCabec2,NomeProg,Tamanho)+1
			@ li,000 PSAY STR0008 + cConta
			nCol:= Len(STR0008 + cConta)  //Conta :
			If !Empty(cCusto)
				@ li,nCol PSAY STR0009 + cCusto //" - Centro de custo : "
				nCol+= Len(STR0009 + cCusto)
			Endif
			If !Empty(cItem)
				@ li,nCol PSAY STR0010 + cItem //" - Item Contabil : "
				nCol+= Len(STR0010 + cItem)
			Endif
			If !Empty(cClasse)
				@ li,nCol PSAY STR0011 + cClasse //" - Classe de valor : "
				nCol+= Len(STR0011 + cClasse)
			Endif
			li++
			@ li,000 PSAY __PrtFatLine()
			li++
		Else
			li:= cabec(cTitulo,cCabec1,cCabec2,NomeProg,Tamanho)+1
		Endif		
	Endif
	@ li, 000 PSAY CT2_LOTE 
	@ li, 007 PSAY CT2_SBLOTE
	@ li, 015 PSAY CT2_DOC
	@ li, 025 PSAY CT2_LINHA
	@ li, 032 PSAY DTOC(CT2_DATA)
	@ li, 042 PSAY Substr( CT2_HIST,1,40)
	cHist	:=	Substr( CT2_HIST,41)
	If  CT2_DC == "1" .Or. (CT2_DC == "3" .And. CT2_DEBITO == mv_par13)
		ValorCTB(CT2_VALOR,li,082,20,nDecimais,.F.,cPicture,"1", , , , , ,.F.)
	EndIf
	If  CT2_DC == "2" .Or. (CT2_DC == "3" .And. CT2_CREDITO == mv_par13)
		ValorCTB(CT2_VALOR,li,102,20,nDecimais,.F.,cPicture,"2", , , , , ,.f.)
	EndIf
	@ li, 123 PSAY  CT2_OBSCNF

	If  CT2_DC == "1" .Or. (CT2_DC == "3" .And. CT2_DEBITO == mv_par13)
		nTotDeb 	+=  CT2_VALOR
	EndIf
	If  CT2_DC == "2" .Or. (CT2_DC == "3" .And. CT2_CREDITO == mv_par13)
		nTotCred +=  CT2_VALOR
	EndIf
	
	// Procura pelo complemento de historico        
	cQuery	:=	"SELECT CT2_HIST FROM "+RetSqlName('CT2') +" CT2 "
	cQuery	+=	" WHERE CT2_FILIAL = '"+CT2_FILIAL+"' "
	cQuery	+=	" AND CT2_DATA     = '"+Dtos(CT2_DATA)+"' "
	cQuery	+=	" AND CT2_LOTE     = '"+CT2_LOTE+"' "
	cQuery	+=	" AND CT2_SBLOTE   = '"+CT2_SBLOTE+"' "
	cQuery	+=	" AND CT2_DOC      = '"+CT2_DOC +"' "
	cQuery	+=	" AND CT2_SEQLAN   = '"+CT2_SEQLAN +"' "
	cQuery	+=	" AND CT2_EMPORI   = '"+CT2_EMPORI +"' "
	cQuery	+=	" AND CT2_FILORI   = '"+CT2_FILORI +"' "
	cQuery	+=	" AND CT2_DC = '4' "
	cQuery	+=	" AND D_E_L_E_T_ = ' ' "
	cQuery	+=	" ORDER BY CT2_SEQHIS  "
	cQuery		:=	ChangeQuery(cQuery)
	//Obtem os dados                       
	cAliasQry	:=	GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While !Eof() 
		cHist	+=	CT2_HIST
		dbSkip()
	Enddo                   
	DbCloseArea()                                                                                                            
	cHist	:=	Alltrim(cHist)
	While Len(cHist) > 0
		li++						
		@ li, 041 PSAY Substr( cHist,1,40)
		cHist	:=	Substr(cHist,41)
	Enddo
	DbSelecTArea('CT2QRY')
	dBsKIP()	
	li++				
EndDO
IncRegua('Finalizando...')

DbSelecTArea('CT2QRY')
DBCLOSEAREA()
// Total Geral impresso                        
PswOrder(1)
If PswSeek(__cUserID)
	cPreparador:= PswRet(1)[1,2]  // Retorna o nome do usuario atual.
Else
	cPreparador:= cUserName  // Retorna o nome do usuario atual.
Endif
IF (nTotDeb + nTotCred) > 0 .And. !lEnd                     
	@ li,000 PSAY __PrtThinLine()
	li++
	@li,055 PSAY OemToAnsi("Total Geral")
	ValorCTB(nTotDeb ,li,081,20,nDecimais,.F.,cPicture,"1")
	ValorCTB(nTotCred,li,102,20,nDecimais,.F.,cPicture,"2")
	li++
	@li,055 PSAY OemToAnsi('Saldo ')			
	nPos	:= If(nTotDeb>nTotCred,081,102)
	ValorCTB(Abs(nTotDeb-nTotCred),li,nPos,20,nDecimais,.F.,cPicture,"1")
	li++
	@ li,000 PSAY __PrtFatLine()
	li++
	@li,03 PSAY OemToAnsi(STR0012)+ cPreparador //'Preparado por : '
	li += 2
	@li,03 PSAY OemToAnsi(STR0013) //'Aprovado por : '
	li += 2
	@ li,000 PSAY __PrtThinLine()
	li++
	@li,03 PSAY OemToAnsi(STR0014) //'Observacao : '
	li += 5
	@ li,000 PSAY __PrtFatLine()
EndIF
If li <= 80
	li++
	Roda(cbcont,cbtxt,Tamanho)
EndIF

dbSelectarea("CT2")
dbSetOrder(1)
//Set Filter To  

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SelectFil ºAutor  ³Microsiga           º Data ³  04/09/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Separa as filiais, inserindo aspas simples e virgula,      º±±
±±º          ³ Para ser usado na clausula IN do SQL                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                  	                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SelectFil(aSelFil)

Local cFil	:=""
Local nX	:= 0

For nX:= 1 to len(aSelFil)
	
	cFil+="'"
	If len(aSelFil) > 0
		If aScan( aSelFil, { |x|x == SubStr(aSelFil[1],1,3)} ) > 0
			cFil+=SubStr(aSelFil[nX],1,3)
		EndIf
	Else
		cFil+="'"
	EndIf
	cFil+="',"

Next nX

Return SubStr(cFil,1,Len(cFil)-1)
