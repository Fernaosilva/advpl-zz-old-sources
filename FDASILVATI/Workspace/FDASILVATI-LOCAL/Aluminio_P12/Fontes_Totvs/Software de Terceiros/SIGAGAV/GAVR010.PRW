#INCLUDE "GAVR010.ch"
#INCLUDE "Protheus.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR010   º Autor ³ Roberto Vagner     º Data ³  08/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de pre-faturas emitidas no período               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR010()
Local oReport
Private cPerg := "GVR10A"       
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR010R3()
EndIf
Return  

/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Roberto Vagner         ³Data  ³08/08/2007³±±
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
Local cTitle := STR0004 //"Relatório de Pré-Faturas Emitidas"  
Local cTitulo1:= ""
Local cTitulo2:= ""
Local cTitulo3:= ""
Local cTitulo4:= ""
Local aFSPStatus	:= RetSX3Box( Posicione( "SX3", 2, "FSP_STATUS", "X3CBox()" ),,, 1 ) // Conteudo do SX3->X3_CBOX em array
Local cFSPStatus	:= ""							// Status da Pre-Fatura, usado na impressao, conforme pesquisa no array aFSPStatus
Local nPoStatus	:= 0							// Posicao de um elemento no Array aFSPStatus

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
oReport := TReport():New("GAVR010",cTitle,"GVR10A",{|oReport| ReportPrint(oReport)},STR0003) //'Relatório de pedidos sem código de serviço'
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

oSection1:= TRSection():New(oReport,STR0004,{"FSP","SA1"},/*aOrdem*/)  //"Relatório de Pré-Faturas Emitidas"  
oSection1:SetHeaderPage()    

     
If mv_par05==1  
	cCell1:="FSP_CODCLI"
	cCell2:="A1_NREDUZ"   
	cCell3:="FSP_NUMPFA" 
	cCell4:="FSP_DATA"  
  	cTitulo1:=  STR0012 // "Código"
	cTitulo2:=  STR0013 // "Marca Fantasia do Cliente"
	cTitulo3:=  STR0014 // "Num.PF"
	cTitulo4:=  STR0015 // "Dt.Emis."
	cTable1:="SA1"  
	cTable2:="FSP"	
 Else  
 	cCell1:="FSP_NUMPFA"     
	cCell2:="FSP_DATA"   
	cCell3:="FSP_CODCLI"
	cCell4:="A1_NREDUZ" 	
	cTitulo1:=  STR0014 // "Num.PF"
	cTitulo2:=  STR0015 // "Dt.Emis."
	cTitulo3:=  STR0012 // "Código"
	cTitulo4:=  STR0013 // "Marca Fantasia do Cliente"
	cTable1:="FSP"
	cTable2:="SA1"
EndIf                                            

                                                                                                           
TRCell():New(oSection1,cCell1,"FSP",cTitulo1,/*Picture*/,/*Tamanho*/,/*lPixel*/,) 
TRCell():New(oSection1,cCell2,cTable1,cTitulo2,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New(oSection1,cCell3,"FSP",cTitulo3,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New(oSection1,cCell4,cTable2,cTitulo4,/*Picture*/,/*Tamanho*/,/*lPixel*/,)  
TRCell():New(oSection1,"FSP_VLRHON","FSP",STR0016,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1] ) //"Valor Horas"
TRCell():New(oSection1,"FSP_VLEVCO","FSP",STR0017,"@E 999,999,999.99",TamSX3("FSP_VLEVCO")[1])//Vlr. Eventos
TRCell():New(oSection1,"FSP_VLRCFI","FSP",STR0018,"@E 999,999,999.99",TamSX3("FSP_VLRCFI")[1]) //Vlr.Cnd.Fin.
TRCell():New(oSection1,"FSP_TOTHON","FSP",STR0019,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1]) //Total Honor. 
TRCell():New(oSection1,"FSP_VLDESP","FSP",STR0020,"@E 999,999,999.99",TamSX3("FSP_VLDESP")[1]) //"Vlr. Despesa"
TRCell():New(oSection1,"FSP_VBRUTO","FSP",STR0021,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1])//Valor Bruto
TRCell():New(oSection1,"FSP_OUTIMP","FSP",STR0022,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1])  //PIS/Cof./CSL 
TRCell():New(oSection1,"FSP_IRRF","FSP",STR0023,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1])    //Vlr IRRF
TRCell():New(oSection1,"LIQUIDO","FSP",STR0024,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1],/*lPixel*/, {|| ('QRYFSP')->FSP_VBRUTO - ('QRYFSP')->FSP_IRRF - ('QRYFSP')->FSP_OUTIMP})//Vlr Liquido
TRCell():New(oSection1,cFSPStatus,"FSP",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,{ || aFSPStatus [aScan( aFSPStatus , { | x | x [2]= ('QRYFSP')->FSP_STATUS } )] [3] } )  


     
If mv_par05 == 1 // Quebra por clinte      
                                                                                                                           
	oBreak:= TRBreak():New(oSection1, oSection1:Cell(1), STR0010)       //TOTAL DO CLIENTE
	TRFunction():New(oSection1:Cell("FSP_VLRHON"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_VLEVCO"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_VLRCFI"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_TOTHON"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_VLDESP"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_VBRUTO"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_OUTIMP"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("FSP_IRRF"	),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
EndIf	 

TRFunction():New(oSection1:Cell("FSP_VLRHON"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_VLEVCO"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_VLRCFI"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_TOTHON"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_VLDESP"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_VBRUTO"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_OUTIMP"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("FSP_IRRF"	),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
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
Local cOrdem:= ""
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FSP")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FSP")+"%"
Endif

If mv_par05 == 1 // Totalização por cliente
	cOrdem := "%FSP.FSP_CODCLI+FSP.FSP_LOJA, FSP.FSP_NUMPFA%"
Else
	cOrdem := "%FSP.FSP_NUMPFA, FSP.FSP_CODCLI+FSP.FSP_LOJA%"
EndIf     
                                     
oSection1:BeginQuery()
BeginSql Alias 'QRYFSP'                    

Select FSP.*, 
			SA1.A1_NREDUZ, FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI FSP_TOTHON, 
			FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI + FSP.FSP_VLDESP FSP_VBRUTO, 
			FSP.FSP_ISS + FSP.FSP_INSS + FSP.FSP_PIS + FSP.FSP_COFINS + FSP.FSP_CSLL FSP_OUTIMP 
 From %table:FSP% FSP,
 		%table:SA1% SA1
 Where FSP.FSP_FILIAL = %xfilial:FSP%
  And FSP.FSP_CODCLI Between %exp:mv_par01% And %exp:mv_par03% 
  And FSP.FSP_LOJA Between %exp:mv_par02% And %exp:mv_par04%  
  And FSP.FSP_NUMPFA Between %exp:mv_par06% And %exp:mv_par07%  
  And FSP.FSP_DATA Between %exp:mv_par08% And %exp:mv_par09%  
  And FSP.%NotDel% %exp:cFilter%
  And SA1.A1_FILIAL = %xfilial:SA1% 
  And SA1.A1_COD = FSP.FSP_CODCLI 
  And SA1.A1_LOJA = FSP.FSP_LOJA 
  And SA1.%NotDel%  
  Order By %exp:cOrdem% 
EndSql
		
oSection1:EndQuery() 
oReport:SetMeter ( Reccount() )                  
oSection1:Print() // processa as informacoes da tabela principal		
Return( NIL )

//-----------------------------RELEASE 3 -------------------------------------------

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR010   º Autor ³ Alexandre B. Silva º Data ³  26/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de pre-faturas emitidas no período               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR010R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Pré-Faturas Emitidas"
Local cPict		:= ""
Local Titulo	:= STR0004 //"Pré-Faturas Emitidas"
Local nLin		:= 80

Local Cabec1	:= ""
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR10A"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR010" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR010" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "FSP"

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
	Cabec1 := STR0007 //"Codigo  Marca Fantasia do Cliente        Num.PF   Dt.Emis.  Valor Horas    Vlr. Eventos   Vlr.Cnd.Fin.    Total Honor.    Vlr.Despesa     Valor Bruto   PIS/Cof./CSL       Vlr IRRF     Vlr Liquido"
Else
	Cabec1 := STR0008 //"Num.PF  Dt.Emis.    Codigo  Marca Fantasia do Cliente        Valor Horas   Vlr. Eventos   Vlr.Cnd.Fin.    Total Honor.    Vlr.Despesa     Valor Bruto   PIS/Cof./CSL       Vlr IRRF     Vlr Liquido"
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
±±ºUso       ³ GAVR010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQuery	 := ""
Local aArea		 := GetArea()

// Layout de linhas de impressão 
Local aDesLinha := {"######  ##############################   ######   ########  ############   ############   ############   #############   ############   #############   ############   ############   #############    #############",;
						  "######  ########    ######  ##############################  ############   ############   ############   #############   ############   #############   ############   ############   #############    #############" }

// Array de dados para impressão da linha
Local aLinha 		:= Array(14)
Local nVlrLiq 		:= 0.00
Local cPictVal		:= "@E 9,999,999.99" 	// Picture para valores individuais
Local cPictTot		:= "@E 99,999,999.99" 	// Picture para valores totais
Local bCabec 		:= { || Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      					nLin := 8 } 			// Bloco de código para chamada da função FmtLin e impressão de cabeçalho
Local cCliAnt 		:= "" 						// Código + loja do cliente para quebra quando houver totalização por este campo
Local aTotCli		:= Array(9) 				// Acumuladores de totais por cliente
Local aTotGer		:= Array(9) 				// Acumuladores gerais (do período)
Local nValAux		:= 0.00

Local aFSPStatus	:= RetSX3Box( Posicione( "SX3", 2, "FSP_STATUS", "X3CBox()" ),,, 1 ) // Conteudo do SX3->X3_CBOX em array
Local cFSPStatus	:= ""							// Status da Pre-Fatura, usado na impressao, conforme pesquisa no array aFSPStatus
Local nPoStatus	:= 0							// Posicao de um elemento no Array aFSPStatus

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("RPTFSP") > 0

	RPTFSP->(DbCloseArea())
	
EndIf

// Query não traz descrição da despesa utilizar o GavIdioma no While para isso

cQuery := "Select FSP.*, "
cQuery += "       SA1.A1_NREDUZ, FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI FSP_TOTHON, "
cQuery += "       FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI + FSP.FSP_VLDESP FSP_VBRUTO, "
cQuery += "       FSP.FSP_ISS + FSP.FSP_INSS + FSP.FSP_PIS + FSP.FSP_COFINS + FSP.FSP_CSLL FSP_OUTIMP "
cQuery += "  From " + RetSqlName("FSP") + " FSP, "
cQuery += 			RetSqlName("SA1") + " SA1 "
cQuery += " Where FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "   And FSP.FSP_CODCLI + FSP.FSP_LOJA Between '" + mv_par01 + mv_par02 + "' And '" + mv_par03 + mv_par04 + "' "
cQuery += "   And FSP.FSP_NUMPFA Between '" + mv_par06 + "' And '" + mv_par07 + "' "
cQuery += "   And FSP.FSP_DATA Between '" + DtoS(mv_par08) + "' And '" + DtoS(mv_par09) + "' "
cQuery += "   And FSP.D_E_L_E_T_ = ' ' "
cQuery += "   And SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "   And SA1.A1_COD = FSP.FSP_CODCLI "
cQuery += "   And SA1.A1_LOJA = FSP.FSP_LOJA "
cQuery += "   And SA1.D_E_L_E_T_ = ' ' "
If mv_par05 == 1 // Totalização por cliente
	cQuery += " Order By FSP.FSP_CODCLI+FSP.FSP_LOJA, FSP.FSP_NUMPFA"
Else
	cQuery += " Order By FSP.FSP_NUMPFA, FSP.FSP_CODCLI+FSP.FSP_LOJA"
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSP', .F., .T.)

TcSetField("RPTFSP","FSP_DATA","D",8,0)
TcSetField("RPTFSP","FSP_VLRHON","N",12,2)
TcSetField("RPTFSP","FSP_VLDESP","N",12,2)
TcSetField("RPTFSP","FSP_VLEVCO","N",12,2)
TcSetField("RPTFSP","FSP_VLRCFI","N",12,2)
TcSetField("RPTFSP","FSP_DSCCON","N",12,2)
TcSetField("RPTFSP","FSP_TOTHON","N",12,2)
TcSetField("RPTFSP","FSP_VBRUTO","N",12,2)
TcSetField("RPTFSP","FSP_IRRF","N",12,2)
TcSetField("RPTFSP","FSP_OUTIMP","N",12,2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Regua "Vai e Vem" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento e impressão                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AFill(aTotGer,0.00)
AFill(aTotCli,0.00)
   	
RPTFSP->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se há dados a imprimir, e havendo, roda o cabecalho na primeira pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If RPTFSP->( !EOF() )
	nLin := 8
	Cabec( Titulo , Cabec1 , Cabec2 , NomeProg , Tamanho , nTipo)
EndIf

While !RPTFSP->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint     
   
      @nLin,00 PSAY STR0009 //"*** CANCELADO PELO OPERADOR ***"
      Exit
      
   Endif
   
	If !Empty(aReturn[7]) .And. !RPTFSP->(&(aReturn[7]))
	
		RPTFSP->(DbSkip())
		Loop
		
	EndIf
	
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Descricao do status da Pre-Fatura, conforme combo do SX3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	( nPosStatus := aScan( aFSPStatus , { | x | x [2]= RPTFSP->FSP_STATUS } ) ) > 0
		cFSPStatus	 := aFSPStatus[nPosStatus][3]
	Else
		cFSPStatus	 := RPTFSP->FSP_STATUS
   EndIf


	// Totalizador quando for solicitado quebra por cliente
   If mv_par05 == 1 .and. RPTFSP->FSP_CODCLI + RPTFSP->FSP_LOJA != cCliAnt
   
   	If !Empty(cCliant)

			nLin++

			aLinha[1]	:= ""
			aLinha[2]	:= ""
			aLinha[3]	:= ""
			aLinha[4]	:= STR0010 //"TOTAL DO CLIENTE : "
			aLinha[5]	:= Transform(aTotCli[1],cPictVal)
			aLinha[6]	:= Transform(aTotCli[2],cPictVal)
			aLinha[7]	:= Transform(aTotCli[3],cPictVal)
			aLinha[8]	:= Transform(aTotCli[4],cPictTot)
			aLinha[9]	:= Transform(aTotCli[5],cPictVal)
			aLinha[10]	:= Transform(aTotCli[6],cPictTot)
			aLinha[11]	:= Transform(aTotCli[7],cPictVal)
			aLinha[12]	:= Transform(aTotCli[8],cPictVal)
			aLinha[13]	:= Transform(aTotCli[9],cPictTot)
			
			FmtLin(aLinha,aDesLinha[2],,,@nLin,.T.,bCabec)
			
			nLin++
   	
   	EndIf
   	
   	AFill(aTotCli,0.00)
   	cCliAnt := RPTFSP->FSP_CODCLI + RPTFSP->FSP_LOJA
   	
   EndIf

   nVlrLiq	:= RPTFSP->FSP_VBRUTO - RPTFSP->FSP_IRRF - RPTFSP->FSP_OUTIMP
	
	aLinha[1]	:= If(mv_par05==1,RPTFSP->FSP_CODCLI,RPTFSP->FSP_NUMPFA)
	aLinha[2]	:= If(mv_par05==1,RPTFSP->A1_NREDUZ,dtoc(RPTFSP->FSP_DATA))
	aLinha[3]	:= If(mv_par05==2,RPTFSP->FSP_CODCLI,RPTFSP->FSP_NUMPFA)
	aLinha[4]	:= If(mv_par05==2,RPTFSP->A1_NREDUZ,dtoc(RPTFSP->FSP_DATA))
	aLinha[5]	:= Transform(RPTFSP->FSP_VLRHON,cPictVal)
	aLinha[6]	:= Transform(RPTFSP->FSP_VLEVCO,cPictVal)
	aLinha[7]	:= Transform(RPTFSP->FSP_VLRCFI,cPictVal)
	aLinha[8]	:= Transform(RPTFSP->FSP_TOTHON,cPictTot)
	aLinha[9]	:= Transform(RPTFSP->FSP_VLDESP,cPictVal)
	aLinha[10]	:= Transform(RPTFSP->FSP_VBRUTO,cPictTot)
	aLinha[11]	:= Transform(RPTFSP->FSP_OUTIMP,cPictVal)
	aLinha[12]	:= Transform(RPTFSP->FSP_IRRF,cPictVal)
	aLinha[13]	:= Transform(nVlrLiq,cPictTot)
	aLinha[14]	:= cFSPStatus
	
	FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
	
	// Acumula Totais do Cliente
	aTotCli[1]	+= RPTFSP->FSP_VLRHON
	aTotCli[2]	+= RPTFSP->FSP_VLEVCO
	aTotCli[3]	+= RPTFSP->FSP_VLRCFI
	aTotCli[4]	+= RPTFSP->FSP_TOTHON
	aTotCli[5]	+= RPTFSP->FSP_VLDESP
	aTotCli[6]	+= RPTFSP->FSP_VBRUTO
	aTotCli[7]	+= RPTFSP->FSP_OUTIMP
	aTotCli[8]	+= RPTFSP->FSP_IRRF
	aTotCli[9]	+= nVlrLiq

	// Acumula Totais do Período
	aTotGer[1]	+= RPTFSP->FSP_VLRHON
	aTotGer[2]	+= RPTFSP->FSP_VLEVCO
	aTotGer[3]	+= RPTFSP->FSP_VLRCFI
	aTotGer[4]	+= RPTFSP->FSP_TOTHON
	aTotGer[5]	+= RPTFSP->FSP_VLDESP
	aTotGer[6]	+= RPTFSP->FSP_VBRUTO
	aTotGer[7]	+= RPTFSP->FSP_OUTIMP
	aTotGer[8]	+= RPTFSP->FSP_IRRF
	aTotGer[9]	+= nVlrLiq	

   RPTFSP->(dbSkip()) // Avanca o ponteiro do registro no arquivo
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
		aLinha[4]	:= STR0010 //"TOTAL DO CLIENTE : "
		aLinha[5]	:= Transform(aTotCli[1],cPictVal)
		aLinha[6]	:= Transform(aTotCli[2],cPictVal)
		aLinha[7]	:= Transform(aTotCli[3],cPictVal)
		aLinha[8]	:= Transform(aTotCli[4],cPictTot)
		aLinha[9]	:= Transform(aTotCli[5],cPictVal)
		aLinha[10]	:= Transform(aTotCli[6],cPictTot)
		aLinha[11]	:= Transform(aTotCli[7],cPictVal)
		aLinha[12]	:= Transform(aTotCli[8],cPictVal)
		aLinha[13]	:= Transform(aTotCli[9],cPictTot)
		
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
	aLinha[4]	:= STR0011 //"TOTAL GERAL : "
	aLinha[5]	:= Transform(aTotGer[1],cPictVal)
	aLinha[6]	:= Transform(aTotGer[2],cPictVal)
	aLinha[7]	:= Transform(aTotGer[3],cPictVal)
	aLinha[8]	:= Transform(aTotGer[4],cPictTot)
	aLinha[9]	:= Transform(aTotGer[5],cPictVal)
	aLinha[10]	:= Transform(aTotGer[6],cPictTot)
	aLinha[11]	:= Transform(aTotGer[7],cPictVal)
	aLinha[12]	:= Transform(aTotGer[8],cPictVal)
	aLinha[13]	:= Transform(aTotGer[9],cPictTot)
	
	FmtLin(aLinha,aDesLinha[2],,,@nLin,.T.,bCabec)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RPTFSP->(DbCloseArea())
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