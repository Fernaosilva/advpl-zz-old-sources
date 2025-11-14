#INCLUDE "GAVR033.ch"
#INCLUDE "Protheus.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR033 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório de titulos sobre faturas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR033()
Local oReport
Private cPerg := "GVR033"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR033R3()
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatório de faturas emitidas no período                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01: nReg = Registro posicionado do SC3 apartir Browse  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                         
Static Function ReportDef()
Local oReport 
Local oSection1 
Local oCell
Local cTitle := STR0003 //"Relatório de Títulos sobre Faturas"      
Local cTitle1:=""   
Local cTitle2:=""
Local cTitle3:=""
Local cTitle4:=""   
Local cCell1 :=""
Local cCell3 :="" 
Local cTable1:=""  
Local cTable2:=""
Local cCell2 :=""   
Local cCell4 :=""   

Pergunte(cPerg,.F.)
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
oReport := TReport():New("GAVR033",cTitle,"GVR033",{|oReport| ReportPrint(oReport)},STR0003) //"Relatório de Títulos sobre Faturas"      

oReport:SetLandscape()  
oReport:SetTotalinline(.F.)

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

oSection1:= TRSection():New(oReport,STR0004,{"FTR"},/*aOrdem*/)  // "Títulos sobre Faturas"
oSection1:SetHeaderPage()    
 

TRCell():New(oSection1,"FTR_CODCLI","FTR",STR0012 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Código"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0013 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Marca Fantasia do Cliente"
TRCell():New(oSection1,"FTR_NUMFAT","FTR",STR0014 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Num. FT"
TRCell():New(oSection1,"FTR_DATA","FTR",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    // "Dt. Emis."

TRCell():New(oSection1,"FTR_NUMFAT","FTR",STR0014 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Num. FT"
TRCell():New(oSection1,"FTR_DATA","FTR",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Dt. Emis."
TRCell():New(oSection1,"FTR_CODCLI","FTR",STR0016 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Código"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0017 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)// "Marca Fantasia do Cliente"

TRCell():New(oSection1,"FTR_VLRHON","FTR",STR0016 ,"@E 999,999,999.99",14) // "Valor Horas"
TRCell():New(oSection1,"FTR_VLEVCO","FTR",STR0017 ,"@E 999,999,999.99",14) // "Vlr. Eventos"
TRCell():New(oSection1,"FTR_VLRCFI","FTR",STR0018 ,"@E 999,999,999.99",14) // "Vlr. Cnd. Fin"
TRCell():New(oSection1,"FTR_TOTHON","FTR",STR0019 ,"@E 999,999,999.99",14)  // "Total Honor."
TRCell():New(oSection1,"FTR_VLDESP","FTR",STR0020 ,"@E 999,999,999.99",14) // "Vlr. Despesa"
TRCell():New(oSection1,"FTR_VBRUTO","FTR",STR0021 ,"@E 999,999,999.99",14) // "Valor Bruto"
TRCell():New(oSection1,"E1_OUTIMP",	"SE1",STR0022 ,"@E 999,999,999.99",14)   // "PIS/COF./CSL"
TRCell():New(oSection1,"E1_IRRF",	"SE1",STR0023 ,"@E 999,999,999.99",14)    // "Vlr IRRF"
TRCell():New(oSection1,"LIQUIDO",	"SE1",STR0024 ,"@E 999,999,999.99",14,/*lPixel*/, {|| ('QRYFTR')->FTR_VBRUTO - ('QRYFTR')->E1_IRRF - ('QRYFTR')->E1_OUTIMP}) // "Vlr Líquido"
TRCell():New(oSection1,"E1_VENCORI",	"SE1",STR0025 ,,TamSx3("E1_VENCORI")[1])    // "Vencimento"
TRCell():New(oSection1,"E1_PARCELA",	"SE1",STR0026 ,,TamSx3("E1_PARCELA")[1])    // "Pc."
TRCell():New(oSection1,"E1_VALOR",	"SE1",STR0027 ,"@E 999,999,999.99",14,,{|| If (('QRYFTR')->NREGSE1 > 1 ,('QRYFTR')->E1_VALOR , ('QRYFTR')->E1_VALOR - ('QRYFTR')->E1_IRRF - ('QRYFTR')->E1_OUTIMP ) }) // "Vlr. Título"
TRCell():New(oSection1,"SALDO",,STR0028 ,"@E 999,999,999.99",14,,{|| If (('QRYFTR')->E1_SALDO == 0 ,0, ('QRYFTR')->E1_SALDO - ('QRYFTR')->E1_IRRF - ('QRYFTR')->E1_OUTIMP ) })    // "Saldo em Aberto"


TRFunction():New(oSection1:Cell("FTR_VLRHON"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLEVCO"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLRCFI"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_TOTHON"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLDESP"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VBRUTO"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("E1_OUTIMP"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("E1_IRRF"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("E1_VALOR"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("SALDO"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
 	
Return(oReport)
                         
       
       
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Joeudo Santana Ferreira º Data ³ 10/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query de impressao do relatorio                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Static Function ReportPrint(oReport)
Local oSection1 := oReport:Section(1) 
Local cOrderby:=""
Local nRegSe1 :=0
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FTR")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FTR")+"%"
Endif


If mv_par05==1  

	oSection1:Cell(5):Disable()
	oSection1:Cell(6):Disable()
	oSection1:Cell(7):Disable()
	oSection1:Cell(8):Disable()	
	
Else  
	oSection1:Cell(1):Disable()
	oSection1:Cell(2):Disable()
	oSection1:Cell(3):Disable()
	oSection1:Cell(4):Disable()	
Endif	

If mv_par05 ==1 
     
	cOrderby:="%FTR.FTR_CODCLI, FTR.FTR_LOJA, FTR.FTR_NUMFAT%"
Else
	cOrderby:="%FTR.FTR_NUMFAT, FTR.FTR_CODCLI, FTR.FTR_LOJA%"
EndIf
                                         
	oSection1:BeginQuery()
	BeginSql Alias 'QRYFTR'                    

	SELECT FTR.*,
		SA1.A1_NREDUZ, FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI FTR_TOTHON, 
    	FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP FTR_VBRUTO,    	
      	(Select Sum(SE1.E1_VALOR) E1_IRRF 
	    From 
	    %table:SE1% SE1 
            Where SE1.E1_FILIAL = %xfilial:SE1%  AND
              SE1.E1_PREFIXO = FTR.FTR_PREFIX  AND
              SE1.E1_NUM = FTR.FTR_NUMFAT      AND
              SE1.E1_TIPO = 'IR-'      AND
              SE1.%NotDel% ) E1_IRRF, 
       (Select Sum(SE1.E1_VALOR) E1_OUTIMP 
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO IN ('CF-','CS-','PI-') AND
             SE1.%NotDel% ) E1_OUTIMP,
       (Select Sum(SE1.E1_SALDO) E1_SALDO 
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO =FTR.FTR_TIPO AND
             SE1.%NotDel% ) E1_SALDO,            
       (Select Count(*) NREGSE1
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO = FTR.FTR_TIPO AND
             SE1.E1_CLIENTE + SE1.E1_LOJA + SE1.E1_TIPO = FTR.FTR_CODCLI + FTR.FTR_LOJA + FTR.FTR_TIPO AND 
             SE1.%NotDel% ) NREGSE1,              
       (Select Sum(SE1.E1_VALOR) E1_VALOR 
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO =FTR.FTR_TIPO AND
             SE1.%NotDel% ) E1_VALOR                 
	FROM
	%table:FTR% FTR, %table:SA1% SA1 
	Where FTR.FTR_FILIAL = %xFilial:FTR%  AND
    FTR.FTR_CODCLI Between %exp:mv_par01%  And %exp:mv_par03% AND
    FTR.FTR_LOJA BETWEEN %exp:mv_par02% AND %exp:mv_par04% AND
    FTR.FTR_NUMFAT BETWEEN %exp:mv_par06% AND %exp:mv_par07% AND
    FTR.FTR_DATA Between %Exp:mv_par08% And %Exp:mv_par09%   AND
	FTR.FTR_STATUS = '1' AND
	FTR.%NotDel% %exp:cFilter%  AND
	SA1.A1_FILIAL  = %xfilial:SA1% AND
	SA1.A1_COD = FTR.FTR_CODCLI AND
	SA1.A1_LOJA = FTR.FTR_LOJA AND
	SA1.%NotDel%	
	ORDER BY %Exp:cOrderby%
EndSql
oSection1:EndQuery() 
SE1->(dbSetOrder(1))	//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If (SE1->(dbSeek(xFilial("SE1") + ('QRYFTR')->FTR_PREFIX + ('QRYFTR')->FTR_NUMFAT )))
	While SE1->(!EOF()) .And. SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM == xFilial("SE1") + ('QRYFTR')->FTR_PREFIX + ('QRYFTR')->FTR_NUMFAT
		If SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_TIPO == ('QRYFTR')->FTR_CODCLI + ('QRYFTR')->FTR_LOJA + ('QRYFTR')->FTR_TIPO
			nRegSE1 ++
			If nRegSE1 > 1
					Osection1:Cell("A1_NREDUZ"):SetValue(STR0029 + SE1->E1_PARCELA + STR0030 + Alltrim(SE1->E1_NUM))//"Parcela"###"da fatura nr."
			EndIf
		 	Osection1:Cell("E1_VENCORI"):SetValue(SE1->E1_VENCORI)				
		EndIf	
		SE1->(dbSkip())
	EndDo
EndIf		
If mv_par05 == 1 // Quebra por clinte
 
	oBreak := TRBreak():New(oSection1,oSection1:Cell(1),STR0010,.F.) // "TOTAL: "
	TRFunction():New(oSection1:Cell("FTR_VLRHON"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLEVCO"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLRCFI"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_TOTHON"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLDESP"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VBRUTO"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("E1_OUTIMP"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("E1_IRRF"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
 	TRFunction():New(oSection1:Cell("E1_VALOR"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("SALDO"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

EndIf	

oSection1:Print() // processa as informacoes da tabela principal		
Return( NIL )
                

   
             


/*
---------------------------------------------------------- RELEASE 3 ---------------------------------------------
*/

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³GAVR033   º Autor ³ Ronald Piscioneri  º Data ³  30/01/2007 º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Relatório de Titulos sobre Faturas                         º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GAVR033R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1			:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2			:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3			:= STR0003 //"Relatório de Títulos sobre Faturas"
Local cPict				:= ""
Local Titulo			:= STR0004 //"Títulos sobre Faturas"
Local nLin				:= 80
Local Cabec1			:= ""
Local Cabec2			:= ""
Local Imprime			:= .T.
Local aOrd 				:= {}
Local cPerg				:= "GVR033"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GVR033"
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR033" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString 		:= "FTR"

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par05 == 1
                       	
	Cabec1 := STR0007 //	"Cod.   Marca Fantasia do Cliente      Num.FT Dt.Emis.    Vlr.Horas  Vlr.Eventos Vlr.Cnd.Fin. Total Honor.  Vlr.Despesa    Valor Bruto  PIS/Cof/CSL     Vlr.IRRF   Vlr.Liquido  Venc.Tit. Pc.   Vlr.Titulo  Sld.em Aberto"
	//							"###### ############################## ###### ######## ############ ############ ############ ############# ############ ############# ############ ############ #############  ########  #  #############  #############"
Else
	Cabec1 := STR0008 //	"Num.FT Dt.Emis. Codigo Marca Fantasia do Cliente         Vlr.Horas  Vlr.Eventos Vlr.Cnd.Fin.  Total Honor.  Vlr.Despesa   Valor Bruto  PIS/Cof/CSL     Vlr.IRRF   Vlr.Liquido  Venc.Tit. Pc.   Vlr.Titulo  Sld.em Aberto"
	//							"###### ######## ###### ############################## ############ ############ ############ ############# ############ ############# ############ ############ #############  ########  #  #############  #############"

EndIf

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºFun‡„o    ³RUNREPORT º Autor ³ Ronald Piscioneri  º Data ³  30/01/07   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
//±±º          ³ monta a janela com a regua de processamento.               º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ GAVR033                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0
Local aArea		:= GetArea()

// Layout de linhas de impressão 
Local aDesLinha	:= {		"###### ############################## ###### ######## ############ ############ ############ ############# ############ ############# ############ ############ #############  ########  #  #############  #############",;
         						"###### ######## ###### ############################## ############ ############ ############ ############# ############ ############# ############ ############ #############  ########  #  #############  #############" }
// Array de dados para impressão da linha
Local aLinha	:= Array(17)					// Impressao de valores
Local nVlrLiq	:= 0.00
Local cPictVal := "@E 9,999,999.99" 		// Picture para valores individuais
Local cPictTot := "@E 99,999,999.99" 		// Picture para valores totais
Local bCabec 	:= {	|| Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
							nLin := 8 } 			// Bloco de código para chamada da função FmtLin e impressão de cabeçalho

Local cCliAnt 	:= "" 							// Código + loja do cliente para quebra quando houver totalização por este campo
Local aTotCli	:= Array(9) 					// Acumuladores de totais por cliente
Local aTotGer	:= Array(9) 					// Acumuladores gerais (do período)
Local nValAux	:= 0.00							// Valor Auxiliar

Local cFilSE1	:= xFilial("SE1")				// Filial da Tabela SE1
Local nRegSE1	:= 0								// Quantidade de titulos para cada fatura
Local nTotTits	:= 0								//	Total dos titulos
Local nTotSldAb:= 0								// Total do Saldo em aberto dos títulos
Local nTCLTits	:= 0								//	Total dos titulos, qdo quebra por cliente
Local nTClSldAb:= 0								// Total do Saldo em aberto dos títulos, qdo quebra por cliente
Local aAreaSE1	:= SE1->(GetArea())			// Guarda area do SE1 para retorno ao final da funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFTR") > 0
	RPTFTR->(DbCloseArea())
EndIf

// Query não traz descrição da despesa utilizar o GavIdioma no While para isso

cQuery := "Select FTR.*, "
cQuery += "       SA1.A1_NREDUZ, FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI FTR_TOTHON, "
cQuery += "       FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP FTR_VBRUTO, "
cQuery += "       	(Select Sum(SE1.E1_VALOR) E1_IRRF "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = 'IR-' "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_IRRF, "
cQuery += "           (Select Sum(SE1.E1_VALOR) E1_OUTIMP "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO IN('CF-','CS-','PI-') "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_OUTIMP"
cQuery += "  From " + RetSqlName("FTR") + " FTR, "
cQuery += RetSqlName("SA1") + " SA1 "
cQuery += " Where FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   And FTR.FTR_CODCLI + FTR.FTR_LOJA Between '" + mv_par01 + mv_par02 + "' And '" + mv_par03 + mv_par04 + "' "
cQuery += "   And FTR.FTR_NUMFAT Between '" + mv_par06 + "' And '" + mv_par07 + "' "
cQuery += "   And FTR.FTR_DATA Between '" + DtoS(mv_par08) + "' And '" + DtoS(mv_par09) + "' "
cQuery += "   And FTR.FTR_STATUS = '1' "
cQuery += "   And FTR.D_E_L_E_T_ = ' ' "
cQuery += "   And SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "   And SA1.A1_COD = FTR.FTR_CODCLI "
cQuery += "   And SA1.A1_LOJA = FTR.FTR_LOJA "
cQuery += "   And SA1.D_E_L_E_T_ = ' ' "
If mv_par05 == 1 // Totalização por cliente
	cQuery += " Order By FTR.FTR_CODCLI+FTR.FTR_LOJA, FTR.FTR_NUMFAT"
Else
	cQuery += " Order By FTR.FTR_NUMFAT, FTR.FTR_CODCLI+FTR.FTR_LOJA"
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFTR', .F., .T.)

TcSetField("RPTFTR","FTR_DATA","D",8,0)
TcSetField("RPTFTR","FTR_VLRHON","N",12,2)
TcSetField("RPTFTR","FTR_VLDESP","N",12,2)
TcSetField("RPTFTR","FTR_VLEVCO","N",12,2)
TcSetField("RPTFTR","FTR_VLRCFI","N",12,2)
TcSetField("RPTFTR","FTR_DSCCON","N",12,2)
TcSetField("RPTFTR","FTR_TOTHON","N",12,2)
TcSetField("RPTFTR","FTR_VBRUTO","N",12,2)
TcSetField("RPTFTR","E1_IRRF","N",12,2)
TcSetField("RPTFTR","E1_OUTIMP","N",12,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

COUNT TO nCont
SetRegua(nCont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AFill(aTotCli,0.00)
AFill(aTotGer,0.00)

RPTFTR->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se há dados a imprimir, e havendo, roda o cabecalho na primeira pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If RPTFTR->( !EOF() )
	nLin := 8
	Cabec( Titulo , Cabec1 , Cabec2 , NomeProg , Tamanho , nTipo)
EndIf


While !RPTFTR->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint     
   
      @nLin,00 PSAY STR0009 //"*** CANCELADO PELO OPERADOR ***"
      Exit
      
   Endif
   
	If !Empty(aReturn[7]) .And. !RPTFTR->(&(aReturn[7]))
	
		RPTFTR->(DbSkip())
		Loop
		
	EndIf

	// Totalizador quando for solicitado quebra por cliente
   If mv_par05 == 1 .and. Alltrim(RPTFTR->FTR_CODCLI) +"-"+ RPTFTR->FTR_LOJA +" - "+ RPTFTR->A1_NREDUZ != cCliAnt
   
   	If !Empty(cCliant)

			nLin++
			aLinha[1]	:= STR0010 + SubStr(Alltrim(cCliant),1,25) //"TOTAL : " 
			aLinha[2]	:= ""
			aLinha[3]	:= ""
			aLinha[4]	:= ""
			aLinha[5]	:= Transform(aTotCli[1],cPictVal)
			aLinha[6]	:= Transform(aTotCli[2],cPictVal)
			aLinha[7]	:= Transform(aTotCli[3],cPictVal)
			aLinha[8]	:= Transform(aTotCli[4],cPictTot)
			aLinha[9]	:= Transform(aTotCli[5],cPictVal)
			aLinha[10]	:= Transform(aTotCli[6],cPictTot)
			aLinha[11]	:= Transform(aTotCli[7],cPictVal)
			aLinha[12]	:= Transform(aTotCli[8],cPictVal)
			aLinha[13]	:= Transform(aTotCli[9],cPictTot)
			aLinha[14]	:= ""
			aLinha[15]	:= ""
			aLinha[16]	:= Transform(nTCLTits,cPictTot)
			aLinha[17]	:= Transform(nTClSldAb,cPictTot)

			FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
			
			If nLin < 80
				@ nLin,00 pSay Replicate("-",217)
				nLin++
			EndIf	

   	EndIf
   	
   	AFill(aTotCli,0.00)
		nTCLTits	:= 0	//	Zera total dos titulos por cliente
		nTClSldAb:= 0	// Zera total do saldo em aberto dos títulos por cliente
   	cCliAnt := Alltrim(RPTFTR->FTR_CODCLI) +"-"+ RPTFTR->FTR_LOJA +" - "+ RPTFTR->A1_NREDUZ
   	
   EndIf

   nVlrLiq		:= RPTFTR->FTR_VBRUTO - RPTFTR->E1_IRRF - RPTFTR->E1_OUTIMP
	
	aLinha[1]	:= If(mv_par05==1,RPTFTR->FTR_CODCLI,RPTFTR->FTR_NUMFAT)
	aLinha[2]	:= If(mv_par05==1,RPTFTR->A1_NREDUZ,dtoc(RPTFTR->FTR_DATA))
	aLinha[3]	:= If(mv_par05==1,RPTFTR->FTR_NUMFAT,RPTFTR->FTR_CODCLI)
	aLinha[4]	:= If(mv_par05==1,dtoc(RPTFTR->FTR_DATA),RPTFTR->A1_NREDUZ)
	aLinha[5]	:= Transform(RPTFTR->FTR_VLRHON,cPictVal)
	aLinha[6]	:= Transform(RPTFTR->FTR_VLEVCO,cPictVal)
	aLinha[7]	:= Transform(RPTFTR->FTR_VLRCFI,cPictVal)
	aLinha[8]	:= Transform(RPTFTR->FTR_TOTHON,cPictTot)
	aLinha[9]	:= Transform(RPTFTR->FTR_VLDESP,cPictVal)
	aLinha[10]	:= Transform(RPTFTR->FTR_VBRUTO,cPictTot)
	aLinha[11]	:= Transform(RPTFTR->E1_OUTIMP,cPictVal)
	aLinha[12]	:= Transform(RPTFTR->E1_IRRF,cPictVal)
	aLinha[13]	:= Transform(nVlrLiq,cPictTot)
	
   nRegSE1 := 0
	dbSelectArea("SE1")
	dbSetOrder(1)	//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If (dbSeek(cFilSE1 + RPTFTR->FTR_PREFIX + RPTFTR->FTR_NUMFAT ))
		While SE1->(!EOF()) .And. SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM == cFilSE1 + RPTFTR->FTR_PREFIX + RPTFTR->FTR_NUMFAT
			If SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_TIPO == RPTFTR->FTR_CODCLI + RPTFTR->FTR_LOJA + RPTFTR->FTR_TIPO
				nRegSE1 ++
				If nRegSE1 > 1
					aLinha[1]	:= ""
					aLinha[2]	:= ""
					aLinha[3]	:= ""
					aLinha[4]	:= ""
					aLinha[5]	:= ""
					aLinha[6]	:= ""
					aLinha[7]	:= ""
					aLinha[8]	:= ""
					aLinha[9]	:= ""
					aLinha[10]	:= ""
					aLinha[11]	:= ""
					aLinha[12]	:= ""
					aLinha[13]	:= ""
				EndIf
				aLinha[14]	:= DtoC(SE1->E1_VENCORI)
				aLinha[15]	:=	SE1->E1_PARCELA
				//Os titulos dos impostos sao abatidos da 1a. parcela
				If nRegSE1 > 1
					aLinha[16]	:= Transform(SE1->E1_VALOR,cPictTot)
					nTotTits		+= SE1->E1_VALOR
					nTCLTits		+= SE1->E1_VALOR
				Else
					aLinha[16]	:= Transform(SE1->E1_VALOR - RPTFTR->E1_OUTIMP - RPTFTR->E1_IRRF,cPictTot)
					nTotTits		+= SE1->E1_VALOR - RPTFTR->E1_OUTIMP - RPTFTR->E1_IRRF
					nTCLTits		+= SE1->E1_VALOR - RPTFTR->E1_OUTIMP - RPTFTR->E1_IRRF
				EndIf
				If SE1->E1_SALDO <> 0
					aLinha[17]	:= Transform(SE1->E1_SALDO - RPTFTR->E1_OUTIMP - RPTFTR->E1_IRRF,cPictTot)
					nTotSldAb	+= SE1->E1_SALDO - RPTFTR->E1_OUTIMP - RPTFTR->E1_IRRF
					nTClSldAb	+= SE1->E1_SALDO - RPTFTR->E1_OUTIMP - RPTFTR->E1_IRRF
				Else
					aLinha[17]	:= Transform(0,cPictTot)
				EndIf
				FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
			EndIf	
			SE1->(dbSkip())
		EndDo
	Else		
		FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
	EndIf
   dbSelectArea("RPTFTR")
	
	
	// Acumula Totais do Cliente
	aTotCli[1]	+= RPTFTR->FTR_VLRHON
	aTotCli[2]	+= RPTFTR->FTR_VLEVCO
	aTotCli[3]	+= RPTFTR->FTR_VLRCFI
	aTotCli[4]	+= RPTFTR->FTR_TOTHON
	aTotCli[5]	+= RPTFTR->FTR_VLDESP
	aTotCli[6]	+= RPTFTR->FTR_VBRUTO
	aTotCli[7]	+= RPTFTR->E1_OUTIMP
	aTotCli[8]	+= RPTFTR->E1_IRRF
	aTotCli[9]	+= nVlrLiq

	// Acumula Totais do Período
	aTotGer[1]	+= RPTFTR->FTR_VLRHON
	aTotGer[2]	+= RPTFTR->FTR_VLEVCO
	aTotGer[3]	+= RPTFTR->FTR_VLRCFI
	aTotGer[4]	+= RPTFTR->FTR_TOTHON
	aTotGer[5]	+= RPTFTR->FTR_VLDESP
	aTotGer[6]	+= RPTFTR->FTR_VBRUTO
	aTotGer[7]	+= RPTFTR->E1_OUTIMP
	aTotGer[8]	+= RPTFTR->E1_IRRF
	aTotGer[9]	+= nVlrLiq	

   RPTFTR->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   IncRegua()
   
EndDo


If mv_par05 == 1 // Totalização por cliente

	nValAux := 0
	aEval(aTotCli,{ | _nVal | nValAux += _nVal } )
	
	If nValAux  != 0
	
		nLin++
	
		aLinha[1]	:= STR0010 //"TOTAL DO CLIENTE : "
		aLinha[2]	:= ""
		aLinha[3]	:= ""
		aLinha[4]	:= ""
		aLinha[5]	:= Transform(aTotCli[1],cPictVal)
		aLinha[6]	:= Transform(aTotCli[2],cPictVal)
		aLinha[7]	:= Transform(aTotCli[3],cPictVal)
		aLinha[8]	:= Transform(aTotCli[4],cPictTot)
		aLinha[9]	:= Transform(aTotCli[5],cPictVal)
		aLinha[10]	:= Transform(aTotCli[6],cPictTot)
		aLinha[11]	:= Transform(aTotCli[7],cPictVal)
		aLinha[12]	:= Transform(aTotCli[8],cPictVal)
		aLinha[13]	:= Transform(aTotCli[9],cPictTot)
		aLinha[16]	:= Transform(nTClTits	,cPictTot)
		aLinha[17]	:= Transform(nTClSldAb	,cPictTot)
		FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
		
	EndIf
	
EndIf

nValAux := 0
aEval(aTotGer,{ | _nVal | nValAux += _nVal } )

If nValAux  != 0

	nLin++

	aLinha[1]	:= STR0011 //"TOTAL GERAL : "
	aLinha[2]	:= ""
	aLinha[3]	:= ""
	aLinha[4]	:= ""
	aLinha[5]	:= Transform(aTotGer[1],cPictVal)
	aLinha[6]	:= Transform(aTotGer[2],cPictVal)
	aLinha[7]	:= Transform(aTotGer[3],cPictVal)
	aLinha[8]	:= Transform(aTotGer[4],cPictTot)
	aLinha[9]	:= Transform(aTotGer[5],cPictVal)
	aLinha[10]	:= Transform(aTotGer[6],cPictTot)
	aLinha[11]	:= Transform(aTotGer[7],cPictVal)
	aLinha[12]	:= Transform(aTotGer[8],cPictVal)
	aLinha[13]	:= Transform(aTotGer[9],cPictTot)
	aLinha[16]	:= Transform(nTotTits	,cPictTot)
	aLinha[17]	:= Transform(nTotSldAb	,cPictTot)
	
	FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFTR->(DbCloseArea())
RestArea(aArea)
RestArea(aAreaSE1)

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1

   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)

Endif

MS_FLUSH()

Return