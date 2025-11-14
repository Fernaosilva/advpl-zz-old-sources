#INCLUDE "GAVR009.ch"                                     
#Include "PROTHEUS.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GAVR009 ³ Autor ³Joeudo Santana Ferreira ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório de faturas canceladas			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   

Function GAVR009()
Local oReport
Private cPerg := "GVR09A"       

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR009R3()
EndIf
Return  
                                      
                                                                 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Joeudo Santana Ferreira³Data  ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatório de faturas canceladas			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01: nReg =   ³±±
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
Local cTitle := OemToAnsi(STR0004) //"Relatório de Faturas Emitidas"  
Local cTitulo1:= ""
Local cTitulo2:= ""
Local cTitulo3:= ""
Local cTitulo4:= ""
Local cTitulo5:= ""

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
oReport := TReport():New("GAVR009",cTitle,"GVR09A",{|oReport| ReportPrint(oReport,'FTR')},STR0003) //'Relatório de pedidos sem código de serviço'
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

oSection1:= TRSection():New(oReport,STR0003,{"FTR"},/*aOrdem*/)  //'ANALISE DE CARGA X PEDIDO'
oSection1:SetHeaderPage()      

                                                                                                                        
TRCell():New(oSection1,"FTR_CODCLI","FTR",STR0012 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Código"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0013 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Marca Fantasia do Cliente"
TRCell():New(oSection1,"FTR_NUMFAT","FTR",STR0014 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Num. FT"
TRCell():New(oSection1,"FTR_DATA","FTR",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    // "Dt. Emis."
TRCell():New(oSection1,"FTR_DTCANC","FTR",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    

TRCell():New(oSection1,"FTR_NUMFAT","FTR",STR0014 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Num. FT"
TRCell():New(oSection1,"FTR_DATA","FTR",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  // "Dt. Emis."
TRCell():New(oSection1,"FTR_DTCANC","FTR",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    // "Dt. Canc."
TRCell():New(oSection1,"FTR_CODCLI","FTR",STR0012 /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Código"
TRCell():New(oSection1,"A1_NREDUZ","SA1", STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Marca Fantasia do Cliente"


TRCell():New(oSection1,"FTR_VLRHON","FTR",STR0017,"@E 999,999,999.99",14) // "Valor Horas"
TRCell():New(oSection1,"FTR_VLEVCO","FTR",STR0018,"@E 999,999,999.99",14) // "Vlr. Eventos"
TRCell():New(oSection1,"FTR_VLRCFI","FTR",STR0019,"@E 999,999,999.99",14) // "Vlr.Cnd.Fin."
TRCell():New(oSection1,"FTR_TOTHON","FTR",STR0020,"@E 999,999,999.99",14)  // "Total Honor."
TRCell():New(oSection1,"FTR_VLDESP","FTR",STR0021,"@E 999,999,999.99",14) // "Vlr.Despesa"
TRCell():New(oSection1,"FTR_VBRUTO","FTR",STR0022,"@E 999,999,999.99",14) // "Valor Bruto"
TRCell():New(oSection1,"E1_OUTIMP",	"SE1",STR0023,"@E 999,999,999.99",14)   // "PIS/Cof./CSL"
TRCell():New(oSection1,"E1_IRRF",	"SE1",STR0024,"@E 999,999,999.99",14)    // "Vlr IRRF"
TRCell():New(oSection1,"LIQUIDO",	"SE1",STR0025,"@E 999,999,999.99",14,/*lPixel*/, {|| ('QRYFTR')->FTR_VBRUTO - ('QRYFTR')->E1_IRRF - ('QRYFTR')->E1_OUTIMP}) // "Vlr Liquido"  
 

TRFunction():New(oSection1:Cell("FTR_VLRHON"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLEVCO"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLRCFI"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_TOTHON"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VLDESP"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FTR_VBRUTO"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("E1_OUTIMP"	),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("E1_IRRF"	),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
        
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
Local cOrdem := ""
Local cMoeda := str(MV_PAR11,1,0)
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FTR")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FTR")+"%"
Endif

If mv_par05==1  
	oSection1:Cell(6):Disable()
	oSection1:Cell(7):Disable()
	oSection1:Cell(8):Disable()	
	oSection1:Cell(9):Disable()		
	oSection1:Cell(10):Disable()		
Else  
	oSection1:Cell(1):Disable()
	oSection1:Cell(2):Disable()
	oSection1:Cell(3):Disable()
	oSection1:Cell(4):Disable()	
	oSection1:Cell(5):Disable()		
Endif	

If mv_par05 == 1 // Totalização por cliente
	cOrdem := "%FTR.FTR_CODCLI, FTR.FTR_LOJA, FTR.FTR_NUMFAT%"
Else
	cOrdem := "%FTR.FTR_NUMFAT, FTR.FTR_CODCLI, FTR.FTR_LOJA%"
EndIf
                                         
                  

If mv_par10 == 1
oSection1:BeginQuery()
BeginSql Alias 'QRYFTR'  
	Select FTR.*, 
			 SA1.A1_NREDUZ, FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI FTR_TOTHON,
	       FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP FTR_VBRUTO, 
	      	(Select Sum(SE1.E1_IRRF) E1_IRRF 
			From %table:SE1% SE1 
	           Where SE1.E1_FILIAL =  %xfilial:SE1% 
	              And SE1.E1_PREFIXO = FTR.FTR_PREFIX 
	               And SE1.E1_NUM = FTR.FTR_NUMFAT 
	               And SE1.E1_TIPO = FTR.FTR_TIPO 
	               And SE1.%NotDel% ) E1_IRRF, 
	           (Select Sum(SE1.E1_ISS + SE1.E1_INSS + SE1.E1_PIS + SE1.E1_COFINS + SE1.E1_CSLL) E1_OUTIMP 
			From %table:SE1% SE1 
	             Where SE1.E1_FILIAL = %xfilial:SE1% 
	               And SE1.E1_PREFIXO = FTR.FTR_PREFIX
	               And SE1.E1_NUM = FTR.FTR_NUMFAT 
	               And SE1.E1_TIPO = FTR.FTR_TIPO 
	               And SE1.%NotDel% ) E1_OUTIMP
	From %table:FTR% FTR, %table:SA1% SA1
	Where FTR.FTR_FILIAL = %xfilial:FTR% 
	And FTR.FTR_CODCLI Between %exp:mv_par01% And %exp:mv_par03%  
	And FTR.FTR_LOJA Between %exp:mv_par02% And %exp:mv_par04%  
	And FTR.FTR_NUMFAT Between %exp:mv_par06% And %exp:mv_par07% 
	And FTR.FTR_STATUS = '2' 
	And FTR.FTR_MOEDA = %Exp:cMoeda% 
	And FTR.%NotDel% %exp:cFilter%
	And SA1.A1_FILIAL = %xfilial:SA1% 
	And SA1.A1_COD = FTR.FTR_CODCLI 
	And SA1.A1_LOJA = FTR.FTR_LOJA 
	And SA1.%NotDel% 
	And FTR.FTR_DATA Between %exp:mv_par08% And %exp:mv_par09%
	Order By %exp:cOrdem%
EndSql		
oSection1:EndQuery() 	
Else
oSection1:BeginQuery()
BeginSql Alias 'QRYFTR'  
	Select FTR.*, 
			 SA1.A1_NREDUZ, FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI FTR_TOTHON,
	       FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP FTR_VBRUTO, 
	      	(Select Sum(SE1.E1_IRRF) E1_IRRF 
			From %table:SE1% SE1 
	           Where SE1.E1_FILIAL =  %xfilial:SE1% 
	              And SE1.E1_PREFIXO = FTR.FTR_PREFIX 
	               And SE1.E1_NUM = FTR.FTR_NUMFAT 
	               And SE1.E1_TIPO = FTR.FTR_TIPO 
	               And SE1.%NotDel% ) E1_IRRF, 
	           (Select Sum(SE1.E1_ISS + SE1.E1_INSS + SE1.E1_PIS + SE1.E1_COFINS + SE1.E1_CSLL) E1_OUTIMP 
			From %table:SE1% SE1 
	             Where SE1.E1_FILIAL = %xfilial:SE1% 
	               And SE1.E1_PREFIXO = FTR.FTR_PREFIX
	               And SE1.E1_NUM = FTR.FTR_NUMFAT 
	               And SE1.E1_TIPO = FTR.FTR_TIPO 
	               And SE1.%NotDel% ) E1_OUTIMP
	From %table:FTR% FTR, %table:SA1% SA1
	Where FTR.FTR_FILIAL = %xfilial:FTR% 
	And FTR.FTR_CODCLI Between %exp:mv_par01% And %exp:mv_par03%  
	And FTR.FTR_LOJA Between %exp:mv_par02% And %exp:mv_par04%  
	And FTR.FTR_NUMFAT Between %exp:mv_par06% And %exp:mv_par07% 
	And FTR.FTR_STATUS = '2' 
	And FTR.FTR_MOEDA = %Exp:cMoeda% 
	And FTR.%NotDel% 
	And SA1.A1_FILIAL = %xfilial:SA1% 
	And SA1.A1_COD = FTR.FTR_CODCLI 
	And SA1.A1_LOJA = FTR.FTR_LOJA 
	And SA1.%NotDel% 
	And FTR.FTR_DTCANC Between %exp:mv_par08% And %exp:mv_par09%
	Order By %exp:cOrdem%
EndSql		
oSection1:EndQuery() 		
Endif	
                  
If mv_par05 == 1 // Quebra por clinte
                                                                                                                                                          
	oBreak:= TRBreak():New(oSection1, oSection1:Cell(1), STR0010)       //TOTAL DO CLIENTE
	     
	TRFunction():New(oSection1:Cell("FTR_VLRHON"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLEVCO"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLRCFI"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_TOTHON"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VLDESP"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FTR_VBRUTO"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("E1_OUTIMP"	),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("E1_IRRF"	),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

EndIf	  
oSection1:Print() // processa as informacoes da tabela principal		
Return( NIL )
  
  
  
                    






/*
---------------------------------------------------------- RELEASE 3 ---------------------------------------------
*/


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR009   º Autor ³ Alexandre B. Silva º Data ³  26/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de faturas canceladas                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR009R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Faturas Canceladas"
Local cPict		:= ""
Local Titulo	:= STR0004 //"Faturas Canceladas"
Local nLin		:= 80

Local Cabec1	:= ""
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR09A"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR009" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR009" // Coloque aqui o nome do arquivo usado para impressao em disco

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
	Cabec1 := STR0007				  //"Codigo  Marca Fantasia do Cliente        Num.FT   Dt.Emis.   Dt.Canc.   Valor Horas   Vlr. Eventos   Vlr.Cnd.Fin.    Total Honor.    Vlr.Despesa     Valor Bruto   PIS/Cof./CSL       Vlr IRRF     Vlr Liquido"
Else
	Cabec1 := STR0008 //"Num.FT   Dt.Emis.   Dt.Canc.   Codigo  Marca Fantasia do Cliente        Valor Horas   Vlr. Eventos   Vlr.Cnd.Fin.    Total Honor.    Vlr.Despesa     Valor Bruto   PIS/Cof./CSL       Vlr IRRF     Vlr Liquido"
EndIf


RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Alexandre B. Silva º Data ³  26/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR009                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	:= ""
Local nCont		:= 0
Local aArea		:= GetArea()
// Layout de linhas de impressão 
Local aDesLinha := {"######  ##############################   ######   ########   ########  ############   ############   ############   #############   ############   #############   ############   ############   #############",;
							"######   ########   ########   ######  ##############################  ############   ############   ############   #############   ############   #############   ############   ############   #############" }
// Array de dados para impressão da linha
Local aLinha := Array(14)
Local nVlrLiq := 0.00
Local cPictVal := "@E 9,999,999.99" // Picture para valores individuais
Local cPictTot := "@E 99,999,999.99" // Picture para valores totais
Local bCabec := { || Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      					nLin := 8 } // Bloco de código para chamada da função FmtLin e impressão de cabeçalho

Local cCliAnt 	:= "" // Código + loja do cliente para quebra quando houver totalização por este campo
Local aTotCli	:= Array(9) // Acumuladores de totais por cliente
Local aTotGer	:= Array(9) // Acumuladores gerais (do período)
Local nValAux	:= 0.00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("RPTFTR") > 0

	RPTFTR->(DbCloseArea())
	
EndIf

// Query não traz descrição da despesa utilizar o GavIdioma no While para isso


cQuery := "Select FTR.*, "
cQuery += "       SA1.A1_NREDUZ, FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI FTR_TOTHON, "
cQuery += "       FTR.FTR_VLRHON + FTR.FTR_VLEVCO + FTR.FTR_VLRCFI + FTR.FTR_VLDESP + FTR.FTR_VLEVDE FTR_VBRUTO, "
cQuery += "       FTR.FTR_VLDESP + FTR.FTR_VLEVDE VLDESP, "
cQuery += "       	(Select Sum(SE1.E1_IRRF) E1_IRRF "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = FTR.FTR_TIPO "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_IRRF, "
cQuery += "           (Select Sum(SE1.E1_ISS + SE1.E1_INSS + SE1.E1_PIS + SE1.E1_COFINS + SE1.E1_CSLL) E1_OUTIMP "
cQuery += "					From " + RetSqlName("SE1") + " SE1 "
cQuery += "             Where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "               And SE1.E1_PREFIXO = FTR.FTR_PREFIX "
cQuery += "               And SE1.E1_NUM = FTR.FTR_NUMFAT "
cQuery += "               And SE1.E1_TIPO = FTR.FTR_TIPO "
cQuery += "               And SE1.D_E_L_E_T_ = ' ' ) E1_OUTIMP"
cQuery += "  From " + RetSqlName("FTR") + " FTR, "
cQuery += RetSqlName("SA1") + " SA1 "
cQuery += " Where FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   And FTR.FTR_CODCLI + FTR.FTR_LOJA Between '" + mv_par01 + mv_par02 + "' And '" + mv_par03 + mv_par04 + "' "
cQuery += "   And FTR.FTR_NUMFAT Between '" + mv_par06 + "' And '" + mv_par07 + "' "
cQuery += "   And FTR.FTR_STATUS = '2' "
cQuery += "   And FTR.FTR_MOEDA = " + str(MV_PAR11,1,0)
cQuery += "   And FTR.D_E_L_E_T_ = ' ' "
cQuery += "   And SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "   And SA1.A1_COD = FTR.FTR_CODCLI "
cQuery += "   And SA1.A1_LOJA = FTR.FTR_LOJA "
cQuery += "   And SA1.D_E_L_E_T_ = ' ' "
If mv_par10 == 1
	cQuery += "   And FTR.FTR_DATA Between '" + DtoS(mv_par08) + "' And '" + DtoS(mv_par09) + "' "
Else
	cQuery += "   And FTR.FTR_DTCANC Between '" + DtoS(mv_par08) + "' And '" + DtoS(mv_par09) + "' "		
Endif	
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

			aLinha[1]	:= ""
			aLinha[2]	:= ""
			aLinha[3]	:= ""
			aLinha[4]	:= ""
			aLinha[5]	:= STR0010 //"TOTAL DO CLIENTE : "
			aLinha[6]	:= Transform(aTotCli[1],cPictVal)
			aLinha[7]	:= Transform(aTotCli[2],cPictVal)
			aLinha[8]	:= Transform(aTotCli[3],cPictVal)
			aLinha[9]	:= Transform(aTotCli[4],cPictTot)
			aLinha[10]	:= Transform(aTotCli[5],cPictVal)
			aLinha[11]	:= Transform(aTotCli[6],cPictTot)
			aLinha[12]	:= Transform(aTotCli[7],cPictVal)
			aLinha[13]	:= Transform(aTotCli[8],cPictVal)
			aLinha[14]	:= Transform(aTotCli[9],cPictTot)
			
			FmtLin(aLinha,aDesLinha[2],,,@nLin,.T.,bCabec)
			
			nLin++
   	
   	EndIf
   	
   	AFill(aTotCli,0.00)
   	cCliAnt := RPTFTR->FTR_CODCLI + RPTFTR->FTR_LOJA
   	   	
   EndIf

   nVlrLiq		:= RPTFTR->FTR_VBRUTO - RPTFTR->E1_IRRF - RPTFTR->E1_OUTIMP
	
	aLinha[1]	:= If(mv_par05==1,RPTFTR->FTR_CODCLI,RPTFTR->FTR_NUMFAT)
	aLinha[2]	:= If(mv_par05==1,RPTFTR->A1_NREDUZ,dtoc(RPTFTR->FTR_DATA))
	aLinha[3]	:= If(mv_par05==1,RPTFTR->FTR_NUMFAT,dtoc(RPTFTR->FTR_DTCANC))
	aLinha[4]	:= If(mv_par05==1,dtoc(RPTFTR->FTR_DATA),RPTFTR->FTR_CODCLI)
	aLinha[5]	:= If(mv_par05==1,dtoc(RPTFTR->FTR_DTCANC),RPTFTR->A1_NREDUZ)
	aLinha[6]	:= Transform(RPTFTR->FTR_VLRHON,cPictVal)
	aLinha[7]	:= Transform(RPTFTR->FTR_VLEVCO,cPictVal)
	aLinha[8]	:= Transform(RPTFTR->FTR_VLRCFI,cPictVal)
	aLinha[9]	:= Transform(RPTFTR->FTR_TOTHON,cPictTot)
	aLinha[10]	:= Transform(RPTFTR->VLDESP,cPictVal)
	aLinha[11]	:= Transform(RPTFTR->FTR_VBRUTO,cPictTot)
	aLinha[12]	:= Transform(RPTFTR->E1_OUTIMP,cPictVal)
	aLinha[13]	:= Transform(RPTFTR->E1_IRRF,cPictVal)
	aLinha[14]	:= Transform(nVlrLiq,cPictTot)
	
	FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
	
	// Acumula Totais do Cliente
	aTotCli[1]	+= RPTFTR->FTR_VLRHON
	aTotCli[2]	+= RPTFTR->FTR_VLEVCO
	aTotCli[3]	+= RPTFTR->FTR_VLRCFI
	aTotCli[4]	+= RPTFTR->FTR_TOTHON
	aTotCli[5]	+= RPTFTR->VLDESP
	aTotCli[6]	+= RPTFTR->FTR_VBRUTO
	aTotCli[7]	+= RPTFTR->E1_OUTIMP
	aTotCli[8]	+= RPTFTR->E1_IRRF
	aTotCli[9]	+= nVlrLiq

	// Acumula Totais do Período
	aTotGer[1]	+= RPTFTR->FTR_VLRHON
	aTotGer[2]	+= RPTFTR->FTR_VLEVCO
	aTotGer[3]	+= RPTFTR->FTR_VLRCFI
	aTotGer[4]	+= RPTFTR->FTR_TOTHON
	aTotGer[5]	+= RPTFTR->VLDESP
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
	
		aLinha[1]	:= ""
		aLinha[2]	:= ""
		aLinha[3]	:= ""
		aLinha[4]	:= ""
		aLinha[5]	:= STR0010 //"TOTAL DO CLIENTE : "
		aLinha[6]	:= Transform(aTotCli[1],cPictVal)
		aLinha[7]	:= Transform(aTotCli[2],cPictVal)
		aLinha[8]	:= Transform(aTotCli[3],cPictVal)
		aLinha[9]	:= Transform(aTotCli[4],cPictTot)
		aLinha[10]	:= Transform(aTotCli[5],cPictVal)
		aLinha[11]	:= Transform(aTotCli[6],cPictTot)
		aLinha[12]	:= Transform(aTotCli[7],cPictVal)
		aLinha[13]	:= Transform(aTotCli[8],cPictVal)
		aLinha[14]	:= Transform(aTotCli[9],cPictTot)
		
		FmtLin(aLinha,aDesLinha[2],,,@nLin,.T.,bCabec)
		
	EndIf
	
EndIf

nValAux := 0
aEval(aTotGer,{ | _nVal | nValAux += _nVal } )

If nValAux  != 0

	nLin++

	aLinha[1]	:= ""
	aLinha[2]	:= ""
	aLinha[3]	:= ""
	aLinha[4]	:= ""
	aLinha[5]	:= STR0011 //"TOTAL GERAL : "
	aLinha[6]	:= Transform(aTotGer[1],cPictVal)
	aLinha[7]	:= Transform(aTotGer[2],cPictVal)
	aLinha[8]	:= Transform(aTotGer[3],cPictVal)
	aLinha[9]	:= Transform(aTotGer[4],cPictTot)
	aLinha[10]	:= Transform(aTotGer[5],cPictVal)
	aLinha[11]	:= Transform(aTotGer[6],cPictTot)
	aLinha[12]	:= Transform(aTotGer[7],cPictVal)
	aLinha[13]	:= Transform(aTotGer[8],cPictVal)
	aLinha[14]	:= Transform(aTotGer[9],cPictTot)
	
	FmtLin(aLinha,aDesLinha[2],,,@nLin,.T.,bCabec)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFTR->(DbCloseArea())
RestArea(aArea)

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
