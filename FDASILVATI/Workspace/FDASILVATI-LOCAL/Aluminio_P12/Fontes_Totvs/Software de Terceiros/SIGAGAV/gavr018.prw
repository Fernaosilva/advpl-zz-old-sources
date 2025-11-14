#INCLUDE "GAVR018.ch"  
#Include "PROTHEUS.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR018 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório de faturas emitidas no período                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR018()
Local oReport
Private cPerg := "GVR18A"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR018R3()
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
Local cTitle := STR0004 //"Faturas Emitidas"      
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                   ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01  //  Armazem De  ?                                            ³
//³ mv_par02  //          Ate ?                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
oReport := TReport():New("GAVR018",cTitle,"GVR18A",{|oReport| ReportPrint(oReport)},STR0003) // "Relatório de Faturas Emitidas"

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

oSection1:= TRSection():New(oReport,STR0004,{"FTR"},/*aOrdem*/)  // "Faturas Emitidas"
oSection1:SetHeaderPage()    
 

TRCell():New(oSection1,"FTR_CODCLI","FTR",STR0014 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Código"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0015 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Marca Fantasia do Cliente"
TRCell():New(oSection1,"FTR_NUMFAT","FTR",STR0016 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Num. FT"
TRCell():New(oSection1,"FTR_DATA","FTR",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    // "Dt. Emis."

TRCell():New(oSection1,"FTR_NUMFAT","FTR",STR0016 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Dt. Emis."
TRCell():New(oSection1,"FTR_DATA","FTR",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   // "Num. FT"
TRCell():New(oSection1,"FTR_CODCLI","FTR",STR0014 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Código"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0015 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Marca Fantasia do Cliente"



TRCell():New(oSection1,"FTR_TOTHON","FTR",STR0018 ,"@E 999,999,999.99",14)  // "Total Honor."
TRCell():New(oSection1,"FTR_VLDESP","FTR",STR0019 ,"@E 999,999,999.99",14) // "Vlr. Despesa"
TRCell():New(oSection1,"FTR_VBRUTO","FTR",STR0020 ,"@E 999,999,999.99",14) // "Valor Bruto"
TRCell():New(oSection1,"VLPIS",,STR0021,"@E 999,999,999.99",14) // "Valor PIS"
TRCell():New(oSection1,"VLCOF",,STR0022 ,"@E 999,999,999.99",14) // "Valor Cofins"
TRCell():New(oSection1,"VLCSL",,STR0023 ,"@E 999,999,999.99",14) // "Valor Csll"
TRCell():New(oSection1,"E1_IRRF",	"SE1",STR0024 ,"@E 999,999,999.99",14)  // "Vlr IRRF"
TRCell():New(oSection1,"LIQUIDO",	"SE1",STR0025 ,"@E 999,999,999.99",14,/*lPixel*/, {|| ('QRYFTR')->FTR_VBRUTO - ('QRYFTR')->E1_IRRF - ('QRYFTR')->(VLPIS+VLCOF+VLCSL)}) // "Vlr Líquido"
TRCell():New(oSection1,"E1_VENCORI",	"SE1",STR0026 ,,TamSx3("E1_VENCORI")[1])    // "Vencimento"
TRCell():New(oSection1,"FTR_DTCANC",	"FTR",STR0027 ,,TamSx3("FTR_DTCANC")[1])    // "Cancelamento"



TRFunction():New(oSection1:Cell("FTR_TOTHON"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLDESP"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VBRUTO"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("VLPIS"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("VLCOF"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("VLCSL"),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("E1_IRRF"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
 	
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
Local cMoeda  := str(MV_PAR10,1,0)
Local cStatus := If (mv_par11 == 1,"%FTR.FTR_STATUS IN('1','2')%" , "%FTR.FTR_STATUS = '1'%")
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

If mv_par11 != 1
	oSection1:Cell("FTR_DTCANC"):Disable()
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
		FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP FTR_VBRUTO,FTR.FTR_DTCANC,
     	(Select Sum(SE1.E1_VALOR) E1_IRRF 
	    From 
	    %table:SE1% SE1 
            Where SE1.E1_FILIAL = %xfilial:SE1%  AND
              SE1.E1_PREFIXO = FTR.FTR_PREFIX  AND
              SE1.E1_NUM = FTR.FTR_NUMFAT      AND
              SE1.E1_TIPO = 'IR-'      AND
              SE1.%NotDel% ) E1_IRRF, 
       (Select Sum(SE1.E1_VALOR) VLPIS 
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO ='PI-' AND
             SE1.%NotDel% ) VLPIS,
       (Select Sum(SE1.E1_VALOR) VLCOF 
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO ='CF-' AND
             SE1.%NotDel% ) VLCOF,             
       (Select Sum(SE1.E1_VALOR) VLCSL 
  		From 
  		%table:SE1% SE1 
        Where SE1.E1_FILIAL = %xfilial:SE1%  AND
             SE1.E1_PREFIXO = FTR.FTR_PREFIX AND 
             SE1.E1_NUM = FTR.FTR_NUMFAT     AND
             SE1.E1_TIPO ='CS-' AND
             SE1.%NotDel% ) VLCSL                          
	FROM
	%table:FTR% FTR, %table:SA1% SA1 
	Where FTR.FTR_FILIAL = %xFilial:FTR%  AND
    FTR.FTR_CODCLI Between %exp:mv_par01%  And %exp:mv_par03% AND
    FTR.FTR_LOJA BETWEEN %exp:mv_par02% AND %exp:mv_par04% AND
    FTR.FTR_NUMFAT BETWEEN %exp:mv_par06% AND %exp:mv_par07% AND
    FTR.FTR_DATA Between %Exp:mv_par08% And %Exp:mv_par09%   AND
	%Exp:cStatus%  AND
	FTR.FTR_MOEDA = %Exp:cMoeda%  AND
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
					Osection1:Cell("A1_NREDUZ"):SetValue(STR0012 + SE1->E1_PARCELA + STR0013 + Alltrim(SE1->E1_NUM))// "Parcela"###"da fatura nr."
			EndIf
		 	Osection1:Cell("E1_VENCORI"):SetValue(SE1->E1_VENCORI)				
		EndIf	
		SE1->(dbSkip())
	EndDo
EndIf		

If mv_par05 == 1 // Quebra por clinte
 
	oBreak := TRBreak():New(oSection1,oSection1:Cell(1),STR0010,.F.) // "TOTAL DO CLIENTE : "
	TRFunction():New(oSection1:Cell("FTR_TOTHON"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLDESP"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VBRUTO"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("VLPIS"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("VLCOF"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("VLCSL"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("E1_IRRF"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
 
EndIf	

oSection1:Print() // processa as informacoes da tabela principal		
Return( NIL )
                

   
             


/*
---------------------------------------------------------- RELEASE 3 ---------------------------------------------
*/

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³GAVR018   º Autor ³ Alexandre B. Silva º Data ³  26/12/05   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Relatório de faturas emitidas no período                   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Function GAVR018R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Faturas Emitidas"
Local cPict		:= ""
Local Titulo	:= STR0004 //"Faturas Emitidas"
Local nLin		:= 80

Local Cabec1	:= ""
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR18A"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR018"
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR018" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "FTR"

// Criação das variáveis de parametrização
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
	Cabec1 := STR0007+If(mv_par11 == 1,STR0028,"") //"Codigo  Marca Fantasia do Cliente       Num.FT  Dt.Emis.   Total Honor.   Vlr.Despesa    Valor Bruto     Valor PIS  Valor Cofins    Valor CSLL      Vlr IRRF    Vlr Liquido  Vencimento"###"  Cancelamento"
Else
	Cabec1 := STR0008+If(mv_par11 == 1,STR0028,"") //"Num.FT  Dt.Emis.  Codigo  Marca Fantasia do Cliente        Total Honor.   Vlr.Despesa    Valor Bruto     Valor PIS  Valor Cofins    Valor CSLL      Vlr IRRF    Vlr Liquido  Vencimento"###"  Cancelamento"
EndIf

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºFun‡„o    ³RUNREPORT º Autor ³ Alexandre B. Silva º Data ³  26/12/05   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
//±±º          ³ monta a janela com a regua de processamento.               º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ GAVR018                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0
Local aArea		:= GetArea()

// Layout de linhas de impressão 
Local aDesLinha 	 := {	"######  ##############################  ######  ########  #############  ############  #############  ############  ############  ############  ############  #############  ########     ########",;
								"######  ########  ######  ##############################  #############  ############  #############  ############  ############  ############  ############  #############  ########     ########" }

// Array de dados para impressão da linha
Local aLinha	:= Array(14)
Local nVlrLiq	:= 0.00
Local cPictVal := "@E 9,999,999.99" 		// Picture para valores individuais
Local cPictTot := "@E 99,999,999.99" 		// Picture para valores totais
Local bCabec 	:= {	|| Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
							nLin := 8 } 			// Bloco de código para chamada da função FmtLin e impressão de cabeçalho

Local cCliAnt 	:= "" 							// Código + loja do cliente para quebra quando houver totalização por este campo
Local aTotCli	:= Array(8) 					// Acumuladores de totais por cliente
Local aTotGer	:= Array(8) 					// Acumuladores gerais (do período)
Local nValAux	:= 0.00

Local cFilSE1		:= xFilial("SE1")
Local nTE1NomCli  := TamSx3("E1_NOMCLI")[1]
Local nRegSE1		:= 0
Local aAreaSE1		:= SE1->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("RPTFTR") > 0

	RPTFTR->(DbCloseArea())
	
EndIf

// Query não traz descrição da despesa utilizar o GavIdioma no While para isso

cQuery := "Select FTR.*, "
cQuery += "       SA1.A1_NREDUZ, FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI FTR_TOTHON, "
cQuery += "       FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP + FTR.FTR_VLEVDE FTR_VBRUTO,FTR.FTR_DTCANC, "
cQuery += "       FTR.FTR_VLDESP + FTR.FTR_VLEVDE VLDESP ,"
cQuery += "       	(Select Sum(SE1.E1_VALOR) "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = 'IR-' "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_IRRF, "
cQuery += "           (Select Sum(SE1.E1_VALOR) "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = 'PI-' "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_PIS, "
cQuery += "           (Select Sum(SE1.E1_VALOR) "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = 'CF-' "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_COFINS, "
cQuery += "           (Select Sum(SE1.E1_VALOR) "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = 'CS-' "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_CSLL "
cQuery += "  From " + RetSqlName("FTR") + " FTR, "
cQuery += RetSqlName("SA1") + " SA1 "
cQuery += " Where FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   And FTR.FTR_CODCLI + FTR.FTR_LOJA Between '" + mv_par01 + mv_par02 + "' And '" + mv_par03 + mv_par04 + "' "
cQuery += "   And FTR.FTR_NUMFAT Between '" + mv_par06 + "' And '" + mv_par07 + "' "
cQuery += "   And FTR.FTR_DATA Between '" + DtoS(mv_par08) + "' And '" + DtoS(mv_par09) + "' "
If mv_par11 == 1
	cQuery += "   And FTR.FTR_STATUS IN('1','2') "
Else
	cQuery += "   And FTR.FTR_STATUS = '1' "
Endif
cQuery += "   And FTR.FTR_MOEDA = " + str(MV_PAR10,1,0)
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
TcSetField("RPTFTR","FTR_DTCANC","D",8,0)
TcSetField("RPTFTR","FTR_VLRHON","N",12,2)
TcSetField("RPTFTR","VLDESP","N",12,2)
TcSetField("RPTFTR","FTR_VLEVCO","N",12,2)
TcSetField("RPTFTR","FTR_VLRCFI","N",12,2)
TcSetField("RPTFTR","FTR_DSCCON","N",12,2)
TcSetField("RPTFTR","FTR_TOTHON","N",12,2)
TcSetField("RPTFTR","FTR_VBRUTO","N",12,2)
TcSetField("RPTFTR","E1_IRRF","N",12,2)
TcSetField("RPTFTR","E1_PIS","N",12,2)
TcSetField("RPTFTR","E1_COFINS","N",12,2)
TcSetField("RPTFTR","E1_CSLL","N",12,2)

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

	aFill(aLinha,"")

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
   If mv_par05 == 1 .and. RPTFTR->FTR_CODCLI + RPTFTR->FTR_LOJA != cCliAnt
   
   	If !Empty(cCliant)

			nLin++

			aLinha[1]	:= STR0010 //"TOTAL DO CLIENTE : "
			aLinha[2]	:= ""
			aLinha[3]	:= ""
			aLinha[4]	:= ""
			aLinha[5]	:= Transform(aTotCli[1],cPictTot)
			aLinha[6]	:= Transform(aTotCli[2],cPictVal)
			aLinha[7]	:= Transform(aTotCli[3],cPictTot)
			aLinha[8]	:= Transform(aTotCli[4],cPictVal)
			aLinha[9]	:= Transform(aTotCli[5],cPictVal)
			aLinha[10]	:= Transform(aTotCli[6],cPictVal)
			aLinha[11]	:= Transform(aTotCli[7],cPictVal)
			aLinha[12]	:= Transform(aTotCli[8],cPictTot)
			
			FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
   	
			nLin++

   	EndIf
   	
   	AFill(aTotCli,0.00)
   	cCliAnt := RPTFTR->FTR_CODCLI + RPTFTR->FTR_LOJA
   	   	
   EndIf

   nVlrLiq		:= RPTFTR->FTR_VBRUTO - RPTFTR->E1_IRRF - RPTFTR->E1_PIS - RPTFTR->E1_COFINS - RPTFTR->E1_CSLL
	
	aLinha[1]	:= If(mv_par05==1,RPTFTR->FTR_CODCLI,RPTFTR->FTR_NUMFAT)
	aLinha[2]	:= If(mv_par05==1,RPTFTR->A1_NREDUZ,dtoc(RPTFTR->FTR_DATA))
	aLinha[3]	:= If(mv_par05==1,RPTFTR->FTR_NUMFAT,RPTFTR->FTR_CODCLI)
	aLinha[4]	:= If(mv_par05==1,dtoc(RPTFTR->FTR_DATA),RPTFTR->A1_NREDUZ)
	aLinha[5]	:= Transform(RPTFTR->FTR_TOTHON,cPictTot)
	aLinha[6]	:= Transform(RPTFTR->VLDESP,cPictVal)
	aLinha[7]	:= Transform(RPTFTR->FTR_VBRUTO,cPictTot)
	aLinha[8]	:= Transform(RPTFTR->E1_PIS,cPictVal)
	aLinha[9]	:= Transform(RPTFTR->E1_COFINS,cPictVal)
	aLinha[10]	:= Transform(RPTFTR->E1_CSLL,cPictVal)
	aLinha[11]	:= Transform(RPTFTR->E1_IRRF,cPictVal)
	aLinha[12]	:= Transform(nVlrLiq,cPictTot)
	
   nRegSE1 := 0
	dbSelectArea("SE1")
	dbSetOrder(1)	//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If (dbSeek(cFilSE1 + RPTFTR->FTR_PREFIX + RPTFTR->FTR_NUMFAT ))
		While SE1->(!EOF()) .And. SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM == cFilSE1 + RPTFTR->FTR_PREFIX + RPTFTR->FTR_NUMFAT
			If SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_TIPO == RPTFTR->FTR_CODCLI + RPTFTR->FTR_LOJA + RPTFTR->FTR_TIPO
				nRegSE1 ++
				If nRegSE1 > 1
					aLinha[1]	:= ""
					aLinha[2]	:= If(mv_par05==1,STR0012 + SE1->E1_PARCELA + STR0013 + Alltrim(SE1->E1_NUM),"") //"Parcela "," da fatura nr. "
					aLinha[3]	:= ""
					aLinha[4]	:= If(mv_par05==2,STR0012 + SE1->E1_PARCELA + STR0013 + Alltrim(SE1->E1_NUM),"") //"Parcela "," da fatura nr. "
					aLinha[5]	:= ""
					aLinha[6]	:= ""
					aLinha[7]	:= ""
					aLinha[8]	:= ""
					aLinha[9]	:= ""
					aLinha[10]	:= ""
					aLinha[11]	:= ""
					aLinha[12]	:= ""
				EndIf
				aLinha[13]	:= DtoC(SE1->E1_VENCORI)
				If mv_par11 == 1
					aLinha[14]	:= DtoC(RPTFTR->FTR_DTCANC)
				Endif	
				FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
			EndIf	
			SE1->(dbSkip())
		EndDo
	Else		
		FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
	EndIf
   dbSelectArea("RPTFTR")	
	
	// Acumula Totais do Cliente
	aTotCli[1]	+= RPTFTR->FTR_TOTHON
	aTotCli[2]	+= RPTFTR->VLDESP
	aTotCli[3]	+= RPTFTR->FTR_VBRUTO
	aTotCli[4]	+= RPTFTR->E1_PIS
	aTotCli[5]	+= RPTFTR->E1_COFINS
	aTotCli[6]	+= RPTFTR->E1_CSLL
	aTotCli[7]	+= RPTFTR->E1_IRRF
	aTotCli[8]	+= nVlrLiq

	// Acumula Totais do Período
	aTotGer[1]	+= RPTFTR->FTR_TOTHON
	aTotGer[2]	+= RPTFTR->VLDESP
	aTotGer[3]	+= RPTFTR->FTR_VBRUTO
	aTotGer[4]	+= RPTFTR->E1_PIS
	aTotGer[5]	+= RPTFTR->E1_COFINS
	aTotGer[6]	+= RPTFTR->E1_CSLL
	aTotGer[7]	+= RPTFTR->E1_IRRF
	aTotGer[8]	+= nVlrLiq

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
		aLinha[5]	:= Transform(aTotCli[1],cPictTot)
		aLinha[6]	:= Transform(aTotCli[2],cPictVal)
		aLinha[7]	:= Transform(aTotCli[3],cPictTot)
		aLinha[8]	:= Transform(aTotCli[4],cPictVal)
		aLinha[9]	:= Transform(aTotCli[5],cPictVal)
		aLinha[10]	:= Transform(aTotCli[6],cPictVal)
		aLinha[11]	:= Transform(aTotCli[7],cPictVal)
		aLinha[12]	:= Transform(aTotCli[8],cPictTot)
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
	aLinha[5]	:= Transform(aTotGer[1],cPictTot)
	aLinha[6]	:= Transform(aTotGer[2],cPictVal)
	aLinha[7]	:= Transform(aTotGer[3],cPictTot)
	aLinha[8]	:= Transform(aTotGer[4],cPictVal)
	aLinha[9]	:= Transform(aTotGer[5],cPictVal)
	aLinha[10]	:= Transform(aTotGer[6],cPictVal)
	aLinha[11]	:= Transform(aTotGer[7],cPictVal)
	aLinha[12]	:= Transform(aTotGer[8],cPictTot)
	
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
