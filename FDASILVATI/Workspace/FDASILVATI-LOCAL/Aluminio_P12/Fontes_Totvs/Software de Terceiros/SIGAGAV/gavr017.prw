#INCLUDE "GAVR017.ch"
#INCLUDE "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR017   º Autor ³ Roberto Vagner     º Data ³  08/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de pre-faturas emitidas no período               º±±
±±º          ³ (Dados Complementares)                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR017()
Local oReport
Private cPerg := "GVR17A"       
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef()
	oReport:PrintDialog()
Else
	GAVR017R3()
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
Local cTitle := STR0004 //"Pré-Faturas Emitidas (Dados Complementares)"
Local cTitulo1:= ""
Local cTitulo2:= ""
Local cTitulo3:= ""
Local cTitulo4:= ""
Local aFSPStatus	:= RetSX3Box( Posicione( "SX3", 2, "FSP_STATUS", "X3CBox()" ),,, 1 ) // Conteudo do SX3->X3_CBOX em array
Local cFSPStatus	:= ""							// Status da Pre-Fatura, usado na impressao, conforme pesquisa no array aFSPStatus
Local aFSPEntida	:= RetSX3Box( Posicione( "SX3", 2, "FSP_ENTIDA", "X3CBox()" ),,, 1 ) // Conteudo do SX3->X3_CBOX em array
Local nPoStatus	:= 0							// Posicao de um elemento no Array aFSPStatus

Pergunte("GVR17A",.F.)
//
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
oReport := TReport():New("GAVR017",cTitle,"GVR17A",{|oReport| ReportPrint(oReport)},STR0003) // "Relatório de Pré-Faturas Emitidas (Dados Complementares)"
oReport:SetLandscape()   
oReport:SetTotalinline(.F.)
//Pergunte(oReport:GetParam(cPerg),.F.)
//oReport:SetParam(cPerg)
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

oSection1:= TRSection():New(oReport,STR0004,{"FSP"},/*aOrdem*/)  // "Pré-Faturas Emitidas (Dados Complementares)"
oSection1:SetHeaderPage()                                      
                                                                                                           
TRCell():New(oSection1,"FSP_CODCLI","FSP",STR0012,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Codigo"
TRCell():New(oSection1,"FSP_LOJA","FSP",STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Loja"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Marca Fantasia do Cliente"
TRCell():New(oSection1,"A1_GRPVEN","SA1",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Grupo"
TRCell():New(oSection1,"FSP_NUMPFA","FSP",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,)  // "Num.PF"
TRCell():New(oSection1,"FSP_DATA","FSP",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,)  // "Dt.Emis."

TRCell():New(oSection1,"FSP_NUMPFA","FSP",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Num.PF"
TRCell():New(oSection1,"FSP_DATA","FSP",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Dt.Emis."
TRCell():New(oSection1,"FSP_CODCLI","FSP",STR0012,/*Picture*/,/*Tamanho*/,/*lPixel*/,) // "Codigo"
TRCell():New(oSection1,"FSP_LOJA","FSP",STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,)  // "Loja"
TRCell():New(oSection1,"A1_NREDUZ","SA1",STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,)  // "Marca Fantasia do Cliente"
TRCell():New(oSection1,"A1_GRPVEN","SA1",STR0015,/*Picture*/,/*Tamanho*/,/*lPixel*/,)  // "Grupo"

TRCell():New(oSection1,"FSP_VBRUTO","FSP",STR0018,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1])//Valor Bruto
TRCell():New(oSection1,"LIQUIDO","FSP",STR0019,"@E 999,999,999.99",TamSX3("FSP_VLRHON")[1],/*lPixel*/, {|| ('QRYFSP')->FSP_VBRUTO - ('QRYFSP')->FSP_IMPOST})//Vlr Liquido
TRCell():New(oSection1,"FTP_CNDFIN","FTP",STR0020,,TamSX3("FTP_CNDFIN")[1] ) //"Condição Financiera"
TRCell():New(oSection1,"FSP_CODENT","FSP",STR0021,,TamSX3("FSP_CODENT")[1] ) //"Cd. Entidade"
TRCell():New(oSection1,"ENTIDADE",,STR0022,/*Picture*/,20,/*lPixel*/,{ || aFSPEntida [aScan( aFSPEntida , { | x | x [2]= ('QRYFSP')->FSP_ENTIDA } )] [3] } )  // "Entidade"
TRCell():New(oSection1,"PERIODO",,STR0023,/*Picture*/,25,/*lPixel*/,{ || DtoC(('QRYFSP')->FTC_DATINI) + " - " + DtoC(('QRYFSP')->FTC_DATFIN)})  // "Periodo"
TRCell():New(oSection1,"STATUS","FSP",STR0024,/*Picture*/,20,/*lPixel*/,{ || aFSPStatus [aScan( aFSPStatus , { | x | x [2]= ('QRYFSP')->FSP_STATUS } )] [3] } )   // "Status
	 

TRFunction():New(oSection1:Cell("FSP_VBRUTO"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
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
Local cWhere
Local cFilter := "%%"
If !Empty(AllTrim(oReport:Section(1):GetSqlExp("FSP")))
	cFilter := "%AND " + oReport:Section(1):GetSqlExp("FSP")+"%"
Endif

If mv_par05==1  
	oSection1:Cell(7):Disable()
	oSection1:Cell(8):Disable()
	oSection1:Cell(9):Disable()
	oSection1:Cell(10):Disable()	
	oSection1:Cell(11):Disable()	
	oSection1:Cell(12):Disable()	

Else  
	oSection1:Cell(1):Disable()
	oSection1:Cell(2):Disable()
	oSection1:Cell(3):Disable()
	oSection1:Cell(4):Disable()	
	oSection1:Cell(5):Disable()	
	oSection1:Cell(6):Disable()	
Endif	

If mv_par10 == 1
	cWhere := "%FSP.FSP_STATUS IN ( '3','5','6')%"
Elseif mv_par10 == 2	
	cWhere := "%FSP.FSP_STATUS IN ( '1','2','4')%"
Elseif mv_par10 == 3	
	cWhere := "%FSP.FSP_STATUS IN ( '1','2','3','4','5','6')%"	
Endif 

If mv_par05 == 1 // Totalização por cliente
	cOrdem := "%FSP.FSP_CODCLI+FSP.FSP_LOJA, FSP.FSP_NUMPFA%"
Else
	cOrdem := "%FSP.FSP_NUMPFA, FSP.FSP_CODCLI+FSP.FSP_LOJA%"
EndIf     
//			FTC.FTC_DATINI,FTC.FTC_DATFIN                                     
oSection1:BeginQuery()
BeginSql Alias 'QRYFSP'                    

Select FSP.*, 
			SA1.A1_NREDUZ,SA1.A1_GRPVEN, FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI FSP_TOTHON, 
			FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI + FSP.FSP_VLDESP FSP_VBRUTO, 
			FSP.FSP_IRRF + FSP.FSP_ISS + FSP.FSP_INSS + FSP.FSP_PIS + FSP.FSP_COFINS + FSP.FSP_CSLL FSP_IMPOST,			
      	(Select DISTINCT  FTC_DATINI FTC_DATINI
	    From 
	    %table:FTC% FTC 
            Where FTC.FTC_FILIAL = %xfilial:FTC%  AND
              FTC.FTC_IDPFAT = FSP.FSP_IDPFAT  AND
              FTC.%NotDel% ) FTC_DATINI, 
      	(Select DISTINCT FTC_DATFIN FTC_DATFIN	
	    From 
	    %table:FTC% FTC 
            Where FTC.FTC_FILIAL = %xfilial:FTC%  AND
              FTC.FTC_IDPFAT = FSP.FSP_IDPFAT  AND
              FTC.%NotDel% ) FTC_DATFIN              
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
  And %Exp:cWhere%
  Order By %exp:cOrdem% 

EndSql


//FTP->(DbOrderNickName("FTP_IDPFAT"))
//FTC->(DbOrderNickName("FTC_IDPFAT"))

// Posiciona FTP
//cPeriodo := FTP->(DbSeek(xFilial("FTP")+('QRYFSP')->FSP_IDPFAT))
	
// Posiciona FTC
//FTC->(DbSeek(xFilial("FTC")+('QRYFSP')->FSP_IDPFAT))
	
oSection1:EndQuery() 
oReport:SetMeter ( Reccount() )                  
If mv_par05 == 1 // Quebra por clinte      
                                                                                                                           
	oBreak:= TRBreak():New(oSection1, oSection1:Cell(1), STR0010)       //TOTAL DO CLIENTE
	TRFunction():New(oSection1:Cell("FSP_VBRUTO"),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oSection1:Cell("LIQUIDO"	),/* cID */,"SUM",oBreak/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

EndIf
oSection1:Print() // processa as informacoes da tabela principal		

Return( NIL )

//-----------------------------RELEASE 3 -------------------------------------------

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVR017   º Autor ³ Alexandre B. Silva º Data ³  16/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de pre-faturas emitidas no período               º±±
±±º          ³ (Dados complementares)                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVR017R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Relatório de Pré-Faturas Emitidas (Dados Complementares)"
Local cPict		:= ""
Local Titulo	:= STR0004 //"Pré-Faturas Emitidas (Dados Complementares)"
Local nLin		:= 80

Local Cabec1	:= ""
Local Cabec2	:= ""
Local Imprime	:= .T.
Local aOrd 		:= {}
Local cPerg		:= "GVR17A"

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "GAVR017" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "GAVR017" // Coloque aqui o nome do arquivo usado para impressao em disco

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
	Cabec1 := STR0007 //"Cliente  Lj  Marca Fantasia do Cliente       Grupo   Num.PF  Dt.Emis.    Valor Bruto  Valor Liquido    C.F.  Cd.Entidade  Entidade                  Periodo        Status"
//                     "######   ##  ##############################  ######  ######  ########  #############  #############     ##   ###########  ##################  ###################  #############"
Else
	Cabec1 := STR0008 //"Num.PF  Dt.Emis.  Cliente  Lj  Marca Fantasia do Cliente       Grupo     Valor Bruto  Valor Liquido    C.F.  Cd.Entidade  Entidade                  Periodo        Status"
//                     "######  ########  ######   ##  ##############################  ######  #############  #############     ##   ###########  ##################  ###################  #############"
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
Local aDesLinha := {"######   ##  ##############################  ######  ######  ########  #############  #############     ##   ###########  ##################  ###################  #############",;
						  "######  ########  ######   ##  ##############################  ######  #############  #############     ##   ###########  ##################  ###################  #############" }

// Array de dados para impressão da linha
Local aLinha 		:= Array(13)
Local nVlrLiq 		:= 0.00
Local cPictTot		:= "@E 99,999,999.99" 	// Picture para valores totais
Local bCabec 		:= { || Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), ;
      					nLin := 8 } 			// Bloco de código para chamada da função FmtLin e impressão de cabeçalho
Local cCliAnt 		:= "" 						// Código + loja do cliente para quebra quando houver totalização por este campo
Local aTotCli		:= Array(2) 				// Acumuladores de totais por cliente
Local aTotGer		:= Array(2) 				// Acumuladores gerais (do período)
Local nValAux		:= 0.00

Local aFSPStatus	:= RetSX3Box( Posicione( "SX3", 2, "FSP_STATUS", "X3CBox()" ),,, 1 ) // Conteudo do SX3->X3_CBOX em array
Local cFSPStatus	:= ""							// Status da Pre-Fatura, usado na impressao, conforme pesquisa no array aFSPStatus
Local aFSPEntida	:= RetSX3Box( Posicione( "SX3", 2, "FSP_ENTIDA", "X3CBox()" ),,, 1 ) // Conteudo do SX3->X3_CBOX em array
Local nPoStatus	:= 0							// Posicao de um elemento no Array aFSPStatus

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criação da área temporaria (query) com os registros selecionados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("RPTFSP") > 0

	RPTFSP->(DbCloseArea())
	
EndIf

// Query não traz descrição da despesa utilizar o GavIdioma no While para isso

cQuery := "Select FSP.*, "
cQuery += "       SA1.A1_NREDUZ, SA1.A1_GRPVEN, FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI FSP_TOTHON, "
cQuery += "       FSP.FSP_VLRHON + FSP.FSP_VLEVCO + FSP.FSP_VLRCFI + FSP.FSP_VLDESP FSP_VBRUTO, "
cQuery += "       FSP.FSP_IRRF + FSP.FSP_ISS + FSP.FSP_INSS + FSP.FSP_PIS + FSP.FSP_COFINS + FSP.FSP_CSLL FSP_IMPOST "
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
If mv_par10 == 1
	cQuery += "   And FSP.FSP_STATUS IN ( '3','5','6')  "
Elseif mv_par10 == 2	
	cQuery += "   And FSP.FSP_STATUS IN ( '1','2','4')  "
Endif 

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
TcSetField("RPTFSP","FSP_IMPOST","N",12,2)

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

FTP->(DbOrderNickName("FTP_IDPFAT"))
FTC->(DbOrderNickName("FTC_IDPFAT"))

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
	
   
	// Posiciona FTP
	FTP->(DbSeek(xFilial("FTP")+RPTFSP->FSP_IDPFAT))
	
	// Posiciona FTC
	FTC->(DbSeek(xFilial("FTC")+RPTFSP->FSP_IDPFAT))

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

			aFill(aLinha,"")

			aLinha[3]	:= STR0010 //"TOTAL DO CLIENTE : "
			aLinha[7]	:= Transform(aTotCli[1],cPictTot)
			aLinha[8]	:= Transform(aTotCli[2],cPictTot)
			
			FmtLin(aLinha,aDesLinha[1],,,@nLin,.T.,bCabec)
			
			nLin++
   	
   	EndIf
   	
   	AFill(aTotCli,0.00)
   	cCliAnt := RPTFSP->FSP_CODCLI + RPTFSP->FSP_LOJA
   	
   EndIf

   nVlrLiq	:= RPTFSP->FSP_VBRUTO - RPTFSP->FSP_IMPOST
	
	// Posicoes iniciais
	If mv_par05 == 1 
	
		aLinha[1]	:= RPTFSP->FSP_CODCLI
		aLinha[2]	:= RPTFSP->FSP_LOJA
		aLinha[3]	:= RPTFSP->A1_NREDUZ
		aLinha[4]	:= RPTFSP->A1_GRPVEN
		aLinha[5]	:= RPTFSP->FSP_NUMPFA
		aLinha[6]	:= dtoc(RPTFSP->FSP_DATA)

	Else
	
		aLinha[1]	:= RPTFSP->FSP_NUMPFA
		aLinha[2]	:= dtoc(RPTFSP->FSP_DATA)
		aLinha[3]	:= RPTFSP->FSP_CODCLI
		aLinha[4]	:= RPTFSP->FSP_LOJA
		aLinha[5]	:= RPTFSP->A1_NREDUZ
		aLinha[6]	:= RPTFSP->A1_GRPVEN
	
	EndIf

	aLinha[7]	:= Transform(RPTFSP->FSP_VBRUTO,cPictTot)
	aLinha[8]	:= Transform(nVlrLiq,cPictTot)
	aLinha[9]	:= FTP->FTP_CNDFIN
	aLinha[10]	:= RPTFSP->FSP_CODENT
	aLinha[11]	:= aFSPEntida[Val(RPTFSP->FSP_ENTIDA)][3]
	aLinha[12]	:= DtoC(FTC->FTC_DATINI) + " - " + DtoC(FTC->FTC_DATFIN)
	aLinha[13]	:= cFSPStatus

	FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)
	
	// Acumula Totais do Cliente
	aTotCli[1]	+= RPTFSP->FSP_VBRUTO
	aTotCli[2]	+= nVlrLiq

	// Acumula Totais do Período
	aTotGer[1]	+= RPTFSP->FSP_VBRUTO
	aTotGer[2]	+= nVlrLiq	

   RPTFSP->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   IncRegua()
   
EndDo

If mv_par05 == 1 // Totalização por cliente

	nValAux := 0
	aEval(aTotCli,{ | _nVal | nValAux += _nVal } )
	
	If nValAux  != 0
	
		nLin++
	
		aLinha[3]	:= STR0010 //"TOTAL DO CLIENTE : "
		aLinha[7]	:= Transform(aTotCli[1],cPictTot)
		aLinha[8]	:= Transform(aTotCli[2],cPictTot)
		
		FmtLin(aLinha,aDesLinha[1],,,@nLin,.T.,bCabec)
		
	EndIf
	
EndIf

nValAux := 0
aEval(aTotGer,{ | _nVal | nValAux += _nVal } )

If nValAux  != 0

	nLin++

	aLinha[If(mv_par05==1,3,5)]	:= STR0011 //"TOTAL GERAL : "
	aLinha[7]	:= Transform(aTotGer[1],cPictTot)
	aLinha[8]	:= Transform(aTotGer[2],cPictTot)
	
	FmtLin(aLinha,aDesLinha[mv_par05],,,@nLin,.T.,bCabec)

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