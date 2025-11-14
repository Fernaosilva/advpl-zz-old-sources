#INCLUDE "ctbr530.ch"
#Include "PROTHEUS.Ch"

//Tradução PTG 20080721

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr530	³ Autor ³ Wagner Mobile Costa	³ Data ³ 15.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demonstracao das mutacoes do patrimonio liquido     	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR530()         

PRIVATE titulo	:= STR0003 			//"Demonstracoes das mutacoes do patrimonio liquido"
Private nomeprog	:= "CTBR530"
oFont06	:= TFont():New("Courier New",06,06,,.F.,,,,.T.,.F.)
oCouNew06N	:= TFont():New("Courier New",06,06,,.T.,,,,.T.,.F.)		// Negrito
oCouNew06S	:= TFont():New("Courier New",06,06,,.F.,,,,.T.,.T.)		// SubLinhado

AjustaSx1()

If FindFunction("TRepInUse") .And. TRepInUse() 
	CTBR530R4()
Else
	CTBR530R3()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR530R4 ³ Autor³ Daniel Sakavicius		³ Data ³ 12/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demonstracao das mutacoes do patrimonio liquido - R4  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR530R4												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR530R4() 
Local cPerg	  		:= "CTR530"			       

Private cPictVal 		:= PesqPict("CT2","CT2_VALOR")
Private cSayClVl		:= CtbSayApro("CTH")

If Pergunte(cPerg,.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()      
	
	If ValType( oReport ) == "O"
		If ! Empty( oReport:uParam )
			Pergunte( oReport:uParam, .F. )
		EndIf	
		
		oReport :PrintDialog()      
	Endif
	
	oReport := nil
Endif

Return                                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Daniel Sakavicius		³ Data ³ 01/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()   

Local aArea	  		:= GetArea()   
Local CREPORT		:= "CTBR530"
Local CDESC			:= STR0011+;		//"Este programa irá imprimir as Demonstrações das Mutações do " +;
							STR0012			//"Patrimônio Líquido, de acordo com os parâmetros informados pelo usuário."
Local cPerg	  		:= "CTR530"			       
Local aTamVal		:= TAMSX3("CT2_VALOR")
Local nDecimais

Local aSetOfBook	:= CTBSetOf(mv_par02)

Titulo	:= If(! Empty(aSetOfBook[10]), aSetOfBook[10], Titulo)		// Titulo definido SetOfBook
If Valtype(mv_par08)=="N" .And. (mv_par08 == 1)
	Titulo := CTBNomeVis( aSetOfBook[5] )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport	:= TReport():New( cReport,Titulo,CPERG, { |oReport| If(!ReportPrint( oReport ),oReport:CancelPrint(),.T.) }, CDESC )
oReport:ParamReadOnly()

IF GETNEWPAR("MV_CTBPOFF",.T.)
	oReport:SetEdit(.F.)
ENDIF	                      
oReport:SetLandscape()				// Formato paisagem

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
 
oSection0  := TRSection():New( oReport, STR0016, {"cArqTmp"},, .F., .F. )		//"Entidade Gerencial"  

TRCell():New( oSection0, "DESC"	  , ,STR0015/*Titulo*/,/*Picture*/,38/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,,.T.,,,,.F.)		//"Descrição"
TRCell():New( oSection0, "VALOR1" , ,STR0014+"1"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 	//"Valor "
TRCell():New( oSection0, "VALOR2" , ,STR0014+"2"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR3" , ,STR0014+"3"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR4" , ,STR0014+"4"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR5" , ,STR0014+"5"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR6" , ,STR0014+"6"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR7" , ,STR0014+"7"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR8" , ,STR0014+"8"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 
TRCell():New( oSection0, "VALOR9" , ,STR0014+"9"/*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT")      
TRCell():New( oSection0, "VALORA" , ,STR0008    /*Titulo*/,/*Picture*/,aTamVal[1]/*Tamanho*/,/*lPixel*/,/*CodeBlock*/,"RIGHT",,"RIGHT") 	//"Total"     

oSection0:SetTotalInLine(.F.)          

/*
GESTAO - inicio */
/* Relacao das filiais selecionadas para compor o relatorio */
oSecFil := TRSection():New(oReport,"SECFIL")

TRCell():New(oSecFil,"CODFIL",,"Código",/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSecFil,"EMPRESA",,"Empresa",/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSecFil,"UNIDNEG",,"Unidade de negócio",/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSecFil,"NOMEFIL",,"Filial",/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)
/* GESTAO - fim
*/             

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Daniel Sakavicius	³ Data ³ 01/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint(oReport)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )  
Local oSection0 	:= oReport:Section(1)    
Local aSetOfBook	:= CTBSetOf(mv_par02)
Local aCtbMoeda	:= {}
Local aColunas0 	:= {}
Local aColunasA 	:= {}
Local aColunasF 	:= {}
Local aColunas	:= { }, aColunas2 := {}, aColunasT
Local aCabecalho	:= Array(9)
Local aPosCol		:= { 1610, 1830, 2045, 2260, 2475, 2690, 2905,3120,3335,3550 }
Local cArqTmp		:= ""
Local cPicture	:= ""
Local cDescMoeda	:= ""
Local cArqTrm		:= ""
Local cImpSaldo	:= ""
Local lFirstPage	:= .T.               
Local lImpTrmAux	:= Iif(mv_par05 == 1,.T.,.F.)
Local nColuna		:= 0
Local nlin 		:= 2301
Local nSubtrai	:= 25
Local nPosCol		:= 0
Local nLenPos		:= 0
Local nLenCol		:= 0   
Local nLenCab		:= 0
Local dFinal		:= Ctod("  /  /  ")
Local nContDesc 	:= 0 //Ajuste na impressao da descricao das contas
Local nTotCol    	:= 0
Local nContCol   	:= 0 
Local nColTot    	:= 0
Local lContinua 	:= .T. 
Local nTamEmp		:= 0
Local nTamUnNeg	:= 0
Local nTamTit		:= 0
Local cFiLSel		:= ""
Local cTitulo		:= ""
Local oSecFil		:= oReport:Section("SECFIL") 
Local aSM0			:= {}    
Local nX  			:= 0
Local lSldAnt 	:= Iif( MV_PAR10 == 1, .T., .F. )
Local lSldZero 	:= Iif( MV_PAR11 == 1, .T., .F. )
Local lDescCtIni 	:= Iif( MV_PAR12 == 1, .T., .F. )
Local cDescEnt	:= ""
Private aSelFil	:= {}                     

If mv_par09 == 1 .And. Len( aSelFil ) <= 0  .And. !IsBlind()
	aSelFil := AdmGetFil()
	If Len( aSelFil ) <= 0      
		Return .F.
	EndIf 
EndIf  

/* imprime a lista de filiais selecionadas para o relatorio */
If Len(aSelFil) > 1
	aSM0 := FWLoadSM0()
	nTamEmp := Len(FWSM0LayOut(,1))
	nTamUnNeg := Len(FWSM0LayOut(,2))
	cTitulo := oReport:Title()
	oReport:SetTitle(cTitulo + " (" + "Filiais selecionadas para o relatorio" + ")")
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
	oReport:EndPage()
Endif
/* GESTAO - fim
*/            

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return .F.
EndIf

// faz a validação do livro
if ! VdSetOfBook( mv_par02 , .T. )
   return .F.
endif

If Empty(aSetOfBook[5])
	//"Os demonstrativos contabeis obrigatoriamente devem ter um plano gerencial associado ao livro. Verifique a configuracao de livros escolhida !"
	ApMsgAlert(	STR0010) 
	Return .F.
Endif   

CTG->(DbSeek(xFilial() + mv_par01))
While CTG->CTG_FILIAL = xFilial("CTG") .And. CTG->CTG_CALEND = mv_par01
	dFinal	:= CTG->CTG_DTFIM
	CTG->(DbSkip())
EndDo

lTRegCts	:= .T.		// Indica criar campo DESCORIG
dFinalA   	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 1, 4))
dPeriodo0 	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 2, 4)) + 1
mv_par01    := dFinal

If lSldAnt
	aColunas0 	:= { "", "", " ", 0, dPeriodo0 - 1, " ", 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }
Endif				
aColunasA 	:= { "", "", " ", 0, dFinalA, " ", 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }
aColunasF 	:= { "", "", " ", 0, dFinal, " ", 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }

Afill(aCabecalho, Space(0))

aCtbMoeda := CtbMoeda(mv_par03, aSetOfBook[9])
If Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
    Return .F.
Endif

cDescMoeda 	:= AllTrim(aCtbMoeda[3])
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par03)

cPicture 	:= aSetOfBook[4]
If Empty(cPicture) .Or. Len(Trans(0, cPicture)) > 17
  	cPicture 	:= "@E 99,999,999,999.99"
Endif

oReport:SetPageNumber( mv_par04 )
oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataBase,titulo,,,,,oReport) } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			dFinalA+1,dFinal,"","","",Repl("Z", Len(CT1->CT1_CONTA)),;
			"",Repl("Z", Len(CTT->CTT_CUSTO)),"",Repl("Z", Len(CTD->CTD_ITEM)),;
			"",Repl("Z", Len(CTH->CTH_CLVL)),mv_par03,;
			MV_PAR07,aSetOfBook,Space(2),Space(20),Repl("Z", 20),Space(30),;     
				.F.,.F.,2,,.F.,"",,,,,,,,,,,,,,,,.F.,"",.F.,;
			"","",,,,,,,"",,aSelFil)},;
			STR0007, STR0003) //"Criando Arquivo Temporario..."

#DEFINE C_CONTA			1
#DEFINE C_DESC			2
#DEFINE C_NORMAL  		3
#DEFINE C_COLUNA  		4
#DEFINE C_PERIODO 		5
#DEFINE C_IDENTIFI		6
#DEFINE C_SALDOATU		6

dbSelectArea("cArqTmp")
oReport:SetMeter(RecCount())
dbGoTop()
While !Eof()
	If COLUNA > 0
		nContCol++  // WHILE PARA CONTAGEM DAS COLUNAS DO RELATORIO DE ACORDO COM A VISAO GERENCIAL
		If nContCol > Len(aCabecalho) .OR. COLUNA > Len(aCabecalho)
			lContinua := .F.		
			Aviso(STR0017, StrTran(STR0018,"8","9"),{"Ok"})  //"Atencao"##"Este relatorio somente suporta 8 colunas. Verifique a visão gerencial."
			Exit
		EndIf	
		If COLUNA > 6  .And. oReport:GetOrientation() == 1 //PORTRAIT
 			lContinua := .F.		
			Aviso(STR0017, STR0019,{"Ok"})  //"Atencao"##"Esse relatório só pode ser impresso com mais de 6 colunas em modo paisagem"                                                                                                                                                                                                                                                                                                                                                                                                                                        
		    Exit
		Endif 			
	    aCabecalho[nContCol] := ALLTRIM(DESCCTA) 
	    //IF PARA TRATAR A CONTAGEM DAS COLUNAS VALIDAS PARA O RELATORIO.    
		IF !EMPTY(aCabecalho[nContCol])
			nColTot++
		ENDIF
	ENDIF
   	DBSKIP()
Enddo	

If lContinua
	dbSelectArea("cArqTmp")
	oReport:SetMeter(RecCount())
	dbGoTop()
	
	While !Eof()                
		oReport:IncMeter()
		If COLUNA = 0
			nContDesc++
	        
	       If lSldAnt
				If nContDesc == 1
					aColunas0[C_DESC]			:= DESCCTA
				EndIf
				aColunas0[C_NORMAL]			:= NORMAL
				aColunas0[C_IDENTIFI]		:= IDENTIFI
				aColunas0[Len(aColunas0)]	:= SALDOPER
			Endif
			
			If nContDesc == 1
				aColunasA[C_DESC]			:= DESCCTA
			EndIf
			aColunasA[C_NORMAL]			:= NORMAL
			aColunasA[C_IDENTIFI]		:= IDENTIFI
			aColunasA[Len(aColunasA)]	:= SALDOANT
			
			If nContDesc == 1
				aColunasF[C_DESC]			:= DESCCTA
			EndIf
			aColunasF[C_NORMAL]			:= NORMAL
			aColunasF[C_IDENTIFI]		:= IDENTIFI
			aColunasF[Len(aColunasA)]	:= SALDOATU
		Else
			If lSldAnt
				aColunas0[C_SALDOATU + COLUNA] += SALDOPER
			Endif
			aColunasA[C_SALDOATU + COLUNA] += SALDOANT
			aColunasF[C_SALDOATU + COLUNA] += SALDOATU
			
			aCabecalho[COLUNA] := ALLTRIM(DESCCTA)
			
			//Se for descrição da conta inicial configurada
			If lDescCtIni
				cDescEnt := DESCORIG				
			Else //Se for descrição configurada no campo "Cont. Descr." na visão gerencial
				cDescEnt := DESCCONT
			Endif 
			
			If (nColuna := Ascan(aColunas, { |x| 	x[C_DESC] = cDescEnt .And. x[C_COLUNA] = COLUNA })) = 0
				Aadd(	aColunas, { 	"", cDescEnt, NORMAL, COLUNA, Ctod(""), IDENTIFI,;
										0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, MOVIMENTO })
				nColuna := Len(aColunas)
			Endif
			aColunas[nColuna,C_SALDOATU + COLUNA] += MOVIMENTO
	
			If (nColuna := Ascan(aColunas2, { |x| 	x[C_DESC] = cDescEnt .And. x[C_COLUNA] = COLUNA })) = 0
				Aadd(	aColunas2, { 	"", cDescEnt, NORMAL, COLUNA, Ctod(""), IDENTIFI,;
										0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, MOVIMPER })
				nColuna := Len(aColunas2)
			Endif			
			aColunas2[nColuna,C_SALDOATU + COLUNA] += MOVIMPER
		Endif
		DbSkip()
	EndDo	

	// Define o cabecalho das celulas de valor
	nLenCab	:= Len(aCabecalho)
	For nColuna := 1 To nLenCab 
	    IF nColuna > nColTot .AND. ! nColuna == 10
			oSection0:Cell("VALOR"+AllTrim(Str(nColuna))):Disable()    
		Else
			oSection0:Cell("VALOR"+AllTrim(Str(nColuna))):SetTitle(StrTran(Alltrim(aCabecalho[nColuna])," ", CRLF))
		Endif	
	Next nColuna
	
	aColunasT := AClone(aColunas)
	aColunas  := {}
			
	If lSldAnt		
		// Adiciona o saldo anterior a 2 exercicios	
		If Len(aColunas0) > 0
			Aadd(aColunas, aColunas0)
		Endif
		
		// Adiciona a movimentacao anterior a 2 exercicios
		For nColuna := 1 To Len(aColunas2)		
			If lSldZero
				Aadd(aColunas, aColunas2[nColuna])
			Else
				//Só imprime se o total for maior que 0
				If aColunas2[nColuna][Len(aColunas2[nColuna])] > 0
					Aadd(aColunas, aColunas2[nColuna])
				Endif
			Endif			
		Next
	Endif
	
	// Adiciona o saldo anterior ao periodo solicitado	
	If Len(aColunasA) > 0
		Aadd(aColunas, aColunasA)
	Endif
	
	// Adiciona a movimentacao do periodo	
	For nColuna := 1 To Len(aColunasT)
		If lSldZero
			Aadd(aColunas, aColunasT[nColuna])			
		Else
			//Só imprime se o total for maior que 0
			If aColunasT[nColuna][Len(aColunasT[nColuna])] > 0
				Aadd(aColunas, aColunasT[nColuna])
			Endif
		Endif
	Next
	
	// Adiciona o saldo final do periodo	
	If Len(aColunasF) > 0
		Aadd(aColunas, aColunasF)
	Endif
	                                                 
	nLenPos	:= Len(aPosCol)
	nLenCol	:= Len(aColunas)
	
	oReport:SetMeter( Len(aColunas) )
	
	oSection0:Init()
	oReport:SkipLine()
	
	For nColuna := 1 To nLenCol
	
		nTotCol := 0
		
		oReport:IncMeter()
		
		If oReport:Cancel()
			Exit
		EndIf  
	
		oSection0:Cell("DESC"):SetTitle(STR0013 + cDescMoeda + ")") 	//"(Em " - Cabecalho da descricao
		oSection0:Cell("DESC"):SetBlock( { || AllTrim(aColunas[nColuna,C_DESC]) +;
					 	 If(aColunas[nColuna,C_COLUNA] = 0, " em " +	Dtoc(aColunas[nColuna,C_PERIODO]), "") } )
	
		If aColunas[nColuna,C_IDENTIFI] < "5"
			For nPosCol := 1 To nLenPos
				cImpSaldo := Transform(	aColunas[nColuna,C_SALDOATU + nPosCol],cPicture)

				If nPosCol < nLenPos   //ultima coluna refere-se a saldo final e nao deve ser somada no total
					nTotCol += aColunas[nColuna,C_SALDOATU + nPosCol]
				EndIf	

				If nPosCol == nLenPos
				 	If nPosCol == 10
				 		oSection0:Cell("VALORA"):SetValue(Transform(nTotCol,cPicture))
				 	Else
				 		oSection0:Cell("VALOR"+AllTrim(Str(nPosCol))):SetValue(Transform(nTotCol,cPicture))
				 	EndIf
			   	ELSE
				   	oSection0:Cell("VALOR"+AllTrim(Str(nPosCol))):SetValue(cImpSaldo)
			   	ENDIF	
			Next
		Endif
	
		oSection0:PrintLine()
		oReport:SkipLine()		                  
						
	Next                
	
	If lImpTrmAux
		cArqTRM 	:= mv_par06
		aVariaveis	:= {}
		
		If !File(cArqTRM)
			aSavSet:=__SetSets()
			cArqTRM := CFGX024(cArqTRM,STR0009) // "Responsáveis..."
			__SetSets(aSavSet)
			Set(24,Set(24),.t.)
		Endif
	
		If cArqTRM#NIL
			ImpTerm2(cArqTRM,aVariaveis,,,,oReport)
		Endif	 
	Endif
	
	oSection0:Finish()
EndIf  

Set Filter To
dbCloseArea() 
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	
dbselectArea("CT2") 

Return .T.

/*
-------------------------------------------------------- RELEASE 3 -------------------------------------------------------------
*/                                                        


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr530R3|Autor ³ Wagner Mobile Costa	³ Data ³ 15.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demonstracao das mutacoes do patrimonio liquido     	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbR530R3()
Local titulo 		:= ""

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR530"
PRIVATE aLinha		:= {}
PRIVATE nomeProg 	:= "CTBR530"
Static dFinal		:= Ctod("  /  /  ")

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

If ! Pergunte(cPerg,.T.)
	Return
Endif

If MV_PAR12 == 2	
	Help( " ", 1, "CTR530DESCLIN", , OemToAnsi(STR0020), 1, 0 ) //"A opção de descrição de linha por visão gerencial somente pode ser utilizada em relatório R4. Para impressão em R3 altere a pergunta 'Descrição da Linha?'."
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                            ³
//³ mv_par01				// Exercicio contabil             		³
//³ mv_par02				// Configuracao de livros				³
//³ mv_par03				// Moeda?          			     	    ³
//³ mv_par04				// Folha Inicial?   			     	³
//³ mv_par05				// Imprime Arq. Termo Auxiliar?			³
//³ mv_par06				// Arq.Termo Auxiliar ?					³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// faz a validação do livro
if ! VdSetOfBook( mv_par02 , .T. )
   return .F.
endif

CTG->(DbSeek(xFilial() + mv_par01))
While CTG->CTG_FILIAL = xFilial("CTG") .And. CTG->CTG_CALEND = mv_par01
	dFinal	:= CTG->CTG_DTFIM
	CTG->(DbSkip())
EndDo

lTRegCts	:= .T.	// Indica criar campo DESCORIG
dFinalA   	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 1, 4))
dPeriodo0 	:= Ctod(Left(Dtoc(dFinal), 6) + Str(Year(dFinal) - 2, 4)) + 1
mv_par01	:= dFinal
wnrel 		:= "CTBR530" //Nome Default do relatorio em Disco
titulo		:= STR0001 //"DEMONSTRACAO DAS MUTACOES DO PATRIMONIO LIQUIDO"

MsgRun(	STR0002,"",{|| CursorWait(), Ctr500Cfg(@titulo, "Ctr530Det",; //"Gerando relatorio, aguarde..."
		   STR0003) ,CursorArrow()}) //"Demonstracoes das mutacoes do patrimonio liquido"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ctr530Det ³ Autor ³ Simone Mie Sato       ³ Data ³ 28.06.01 ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Detalhe do Relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctr530Det(ExpO1,ExpN1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±³          ³ ExpN1 = Contador de paginas                                ³±±
±±³          ³ ParC1 = Titulo do relatorio                                ³±±
±±³          ³ ParC2 = Titulo da caixa do processo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctr530Det(oPrint,i,titulo,cProcesso)

Local aSetOfBook	:= CTBSetOf(mv_par02)
Local aCtbMoeda		:= {}
Local aColunas0 	:= { 	"", "", " ", 0, dPeriodo0 - 1, " ",;
							0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }
Local aColunasA 	:= { 	"", "", " ", 0, dFinalA, " ",;
							0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }
Local aColunasF 	:= { 	"", "", " ", 0, dFinal, " ",;
							0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }
Local aColunas		:= { }, aColunas2 := {}, aColunasT
Local aCabecalho	:= Array(8)
Local aPosCol		:= { 700,970,1240,1510,1780,2050,2320,2590,2860 } //Posicionamento colunas

Local cArqTmp
Local cPicture
Local cDescMoeda
Local cArqTrm		:= ""
Local cContDesc		:= ""
Local lBreak		:= .F.

Local lFirstPage	:= .T.               
Local lImpTrmAux	:= Iif(mv_par05 == 1,.T.,.F.)

Local nTraco		:= 0
Local nPosSal := 0

Local nColuna
Local nlin 			:= 2301
Local nSubtrai		:= 5
Local nPosCol		:= 0
Local nTotCol       := 0 
Local nContCol      := 0 
Local nCont			:= 0
Local nColTot		:= 0
Local lContinua 	:= .T.
Local lNormal 		:= .T.
Local bFont         := {|| if(lNormal, oFont08, oFont06)}   

Local lSldAnt 	:= Iif( MV_PAR10 == 1, .T., .F. )
Local lSldZero 	:= Iif( MV_PAR11 == 1, .T., .F. )

Afill(aCabecalho, Space(0))

aCtbMoeda := CtbMoeda(mv_par03, aSetOfBook[9])
If Empty(aCtbMoeda[1])                       
	Help(" ",1,"NOMOEDA")
	Return .F.
Endif      

cDescMoeda 	:= AllTrim(aCtbMoeda[3])
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par03)

cPicture 	:= aSetOfBook[4]
If Empty(cPicture) 
	cPicture 	:= "@E 99,999,999,999.99"
	nSubtrai 	-= 45 //ajuste para coluna
Endif

//aqui tem que ser 15 pq a picture do if(empty(cPicture) o tamanho eh 14
If Len(Trans(123456789.34, cPicture)) >= 15 
	lNormal := .F.
	nSubtrai -= 45 //ajuste para coluna
Endif

Titulo	:= If(! Empty(aSetOfBook[10]), aSetOfBook[10], Titulo)		// Titulo definido SetOfBook
If (mv_par08 == 1)
	Titulo := CTBNomeVis( aSetOfBook[5] )
EndIf
m_pag 	:= mv_par04
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;               //5
			dFinalA+1,dFinal,"","","",Repl("Z", Len(CT1->CT1_CONTA)),"",Repl("Z", Len(CTT->CTT_CUSTO)),"",Repl("Z", Len(CTD->CTD_ITEM)),;  //15
			"",Repl("Z", Len(CTH->CTH_CLVL)),mv_par03,MV_PAR07,aSetOfBook,Space(2),Space(20),Repl("Z", 20),Space(30),;  //24
			.F.,.F.,2,,.F.,"",,,,,,,,,,,,,,,,.F.,"",.F.,;
			"","",,,,,,,"",)},;
			STR0007, cProcesso) //"Criando Arquivo Temporario..." 

#DEFINE C_CONTA			1
#DEFINE C_DESC			2
#DEFINE C_NORMAL  		3
#DEFINE C_COLUNA  		4
#DEFINE C_PERIODO 		5
#DEFINE C_IDENTIFI		6
#DEFINE C_SALDOATU		6

dbSelectArea("cArqTmp")
dbGoTop()
While !Eof()
	If COLUNA > 0
		nContCol++  // WHILE PARA CONTAGEM DAS COLUNAS DO RELATORIO DE ACORDO COM A VISAO GERENCIAL
		If nContCol > Len(aCabecalho) .OR. COLUNA > Len(aCabecalho)
			lContinua := .F.		
			Aviso(STR0017, STR0018,{"Ok"})  //"Atencao"##"Este relatorio somente suporta 6 colunas. Verifique a visão gerencial."
			Exit
		EndIf
	    aCabecalho[nContCol] := ALLTRIM(DESCCTA) 
	    //IF PARA TRATAR A CONTAGEM DAS COLUNAS VALIDAS PARA O RELATORIO.    
		IF !EMPTY(aCabecalho[nContCol])
			nColTot++
		ENDIF
	EndIf
    DBSKIP()
Enddo	

If lContinua

	Afill(aCabecalho, Space(0))
	                        
	dbSelectArea("cArqTmp")
	dbGoTop()
	
	While !Eof()
		If COLUNA = 0
			If lSldAnt
				aColunas0[C_DESC]			:= DESCCTA
				aColunas0[C_NORMAL]			:= NORMAL
				aColunas0[C_IDENTIFI]		:= IDENTIFI
				aColunas0[Len(aColunas0)]	:= SALDOPER
			Endif
			
			aColunasA[C_DESC]			:= DESCCTA
			aColunasA[C_NORMAL]			:= NORMAL
			aColunasA[C_IDENTIFI]		:= IDENTIFI
			aColunasA[Len(aColunasA)]	:= SALDOANT
	
			aColunasF[C_DESC]			:= DESCCTA
			aColunasF[C_NORMAL]			:= NORMAL
			aColunasF[C_IDENTIFI]		:= IDENTIFI
			aColunasF[Len(aColunasA)]	:= SALDOATU
		Else
			If lSldAnt
				aColunas0[C_SALDOATU + COLUNA] += SALDOPER
			Endif
			aColunasA[C_SALDOATU + COLUNA] += SALDOANT
			aColunasF[C_SALDOATU + COLUNA] += SALDOATU
			
			aCabecalho[COLUNA] := ALLTRIM(DESCCTA)
			
			If (nColuna := Ascan(aColunas, { |x| 	x[C_DESC] = DESCORIG .And. x[C_COLUNA] = COLUNA })) = 0
				Aadd(	aColunas, { "", DESCORIG, NORMAL, COLUNA, Ctod(""), IDENTIFI,;
									  0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, MOVIMENTO })
				nColuna := Len(aColunas)
			Endif
			aColunas[nColuna][C_SALDOATU + COLUNA] += MOVIMENTO
	
			If (nColuna := Ascan(aColunas2, { |x| 	x[C_DESC] = DESCORIG .And. x[C_COLUNA] = COLUNA })) = 0
				Aadd(	aColunas2, { "", DESCORIG, NORMAL, COLUNA, Ctod(""), IDENTIFI,;
									   0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, MOVIMPER })
				nColuna := Len(aColunas2)
			Endif
			aColunas2[nColuna][C_SALDOATU + COLUNA] += MOVIMPER
		Endif
		DbSkip()
	EndDo
	
	aColunasT := AClone(aColunas)
	aColunas  := {}
	
	If lSldAnt
		// Adiciona o saldo anterior a 2 exercicios	
		If Len(aColunas0) > 0
			Aadd(aColunas, aColunas0)
		Endif
		
		// Adiciona a movimentacao anterior a 2 exercicios	
		For nColuna := 1 To Len(aColunas2)
			If lSldZero
				Aadd(aColunas, aColunas2[nColuna])
			Else
				//Só imprime se o total for maior que 0
				If aColunas2[nColuna][Len(aColunas2[nColuna])] > 0
					Aadd(aColunas, aColunas2[nColuna])
				Endif
			Endif
		Next
	Endif
	
	// Adiciona o saldo anterior ao periodo solicitado	
	If Len(aColunasA) > 0
		Aadd(aColunas, aColunasA)
	Endif
	
	// Adiciona a movimentacao do periodo	
	For nColuna := 1 To Len(aColunasT)
		If lSldZero
			Aadd(aColunas, aColunasT[nColuna])			
		Else
			//Só imprime se o total for maior que 0
			If aColunasT[nColuna][Len(aColunasT[nColuna])] > 0
				Aadd(aColunas, aColunasT[nColuna])
			Endif
		Endif
	Next
	
	// Adiciona o saldo final do periodo	
	If Len(aColunasF) > 0
		Aadd(aColunas, aColunasF)
	Endif

	For nColuna := 1 To Len(aColunas)

		nTotCol := 0
	
		If nLin > 2300
			If !lFirstPage
				oPrint:Line( ntraco,150,ntraco,3120 )   	// horizontal                          			
			EndIf	
			i++                                                
			oPrint:EndPage() 	 										// Finaliza a pagina
			CtbCbcDem(oPrint,titulo)									// Funcao que monta o cabecalho padrao 
			nLin := Ctr530Esp(oPrint, cDescMoeda,aPosCol,aCabecalho)		// Cabecalho especifico do CTBR500
			lFirstPage := .F.		
		End
	
		oPrint:Line( nlin,150,nlin+50, 150 )   	// vertical
		
		If Len(AllTrim(aColunas[nColuna][C_DESC])) > 25	// Quebra descricao da conta por 30 caracteres
			cContDesc := Right(aColunas[nColuna][C_DESC],15)
			aColunas[nColuna][C_DESC] := Left(aColunas[nColuna][C_DESC], 25)
			lBreak    := .T.
		EndIf

		oPrint:Say(nlin+15,/*195*/150,AllTrim(aColunas[nColuna][C_DESC]) +;
				If(aColunas[nColuna][C_COLUNA] = 0 .And. !lBreak, " em " +;
				Dtoc(aColunas[nColuna][C_PERIODO]), ""),;
				If(aColunas[nColuna][C_IDENTIFI] $ "346", oCouNew08N, oFont08))
	                
		If 	aColunas[nColuna][C_IDENTIFI] < "5"
			For nPosCol := 1 To Len(aPosCol)
			  IF ! nPosCol > nColTot .OR. nPosCol == 9
	            IF nPosCol == 9
					oPrint:Line(nlin,aPosCol[(nColTot + 1)],nlin+50,aPosCol[(nColTot + 1)])   	// Separador vertical 
		        ELSE 
		        	oPrint:Line(nlin,aPosCol[nPosCol],nlin+50,aPosCol[nPosCol])   	// Separador vertical 
		        ENDIF
				cImpSaldo := Transform(	aColunas[nColuna][C_SALDOATU + nPosCol],cPicture)

				If nPosCol < Len(aPosCol)   //ultima coluna refere-se a saldo final e nao deve ser somada no total
				    nTotCol += aColunas[nColuna][C_SALDOATU + nPosCol]
				EndIf	
	   	
				If aColunas[nColuna][C_IDENTIFI] $ "346" 
				    IF nPosCol == Len(aPosCol)
						
						IF nPosCol == 9
							oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[nColTot+1]-nSubtrai-50,Transform(nTotCol,cPicture),Eval(bFont))				
						ELSE
							oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[nPosCol]-nSubtrai-50,Transform(nTotCol,cPicture),Eval(bFont))				
						ENDIF	
						
					ELSE  
					
	  					If nPosCol == 9
							oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[Len(aPosCol)-nColTot]-nSubtrai-50,cImpSaldo,Eval(bFont))
						Else 
							oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[nPosCol]-nSubtrai-50,cImpSaldo,Eval(bFont))
						Endif	
						
					Endif   	                                                     
				ElseIf aColunas[nColuna][C_IDENTIFI] # "5"
					IF nPosCol == Len(aPosCol)
						
						If nPosCol == 9
						   oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[(nColTot + 1)]-nSubtrai-50,Transform(nTotCol,cPicture),Eval(bFont))				
						Else 
						   oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[nPosCol]-nSubtrai-50,Transform(nTotCol,cPicture),Eval(bFont))				
						Endif   
						
					ELSE
					   
					   If nPosCol == 9
						   oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[(nColTot + 1)]-nSubtrai-50,cImpSaldo,Eval(bFont))				   
					   Else 
	   					   oPrint:Say(nLin+If(! lNormal, 20, 5),aPosCol[nPosCol]-nSubtrai-50,cImpSaldo,Eval(bFont))				                                                                                  
					   Endif
					   
					Endif   	                                                     
				Endif
			  Endif	
			Next
		Endif
	
		oPrint:Line(nlin,3120,nlin+50,3120)   	// Separador vertical 


		If lBreak
				nlin +=47                                
			
				nTraco := nLin + 1		
					oPrint:Line( nlin,150,nlin+50, 150 )   	// vertical
					oPrint:Say(nlin+15,150,AllTrim(cContDesc) ,;
							If(aColunas[nColuna-1][C_IDENTIFI] $ "346", oCouNew08N, oFont08))
							
					For nPosCol := 1 To Len(aPosCol)
						If nPosCol == 9
							oPrint:Line(nlin,aPosCol[(nColTot + 1)],nlin+50,aPosCol[(nColTot + 1)])   	// Separador vertical 
					    Else 
					        oPrint:Line(nlin,aPosCol[nPosCol],nlin+50,aPosCol[nPosCol])   	// Separador vertical 
					    EndIf
					Next 
					lBreak := .F.

				oPrint:Line(nlin,3120,nlin+50,3120) 
		EndIf
				
		nlin +=47                                
	
		nTraco := nLin + 1
	Next
	
	oPrint:Line(nLin,150,nLin,3120)				// Horizontal
	
	nLin += 10
	
	If lImpTrmAux
		If nLin > 2300
			If !lFirstPage
				oPrint:Line( ntraco,150,ntraco,3120 )   	// horizontal                          			
			EndIf	
			i++                                                
			oPrint:EndPage() 	 										// Finaliza a pagina
			CtbCbcDem(oPrint,titulo)									// Funcao que monta o cabecalho padrao 
			nLin := Ctr530Esp(oPrint, cDescMoeda,aPosCol,aCabecalho)		// Cabecalho especifico do CTBR500
			lFirstPage := .F.		
		End
	
		cArqTRM 	:= mv_par06
		aVariaveis	:= {}
		
		If !File(cArqTRM)
			aSavSet:=__SetSets()
			cArqTRM := CFGX024(cArqTRM,STR0009) // "Responsáveis..."
			__SetSets(aSavSet)
			Set(24,Set(24),.t.)
		Endif
	
		If cArqTRM#NIL
			ImpTerm(cArqTRM,aVariaveis,"",.T.,{oPrint,oFont08,nLin})
		Endif	 
	Endif
	
Endif

Set Filter To
dbCloseArea() 
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF	
dbselectArea("CT2")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CTR530ESP ³ Autor ³ Simone Mie Sato       ³ Data ³ 27.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cabecalho Especifico do relatorio CTBR041.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR530ESP(ParO1,ParC1)			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±³          ³ ExpC1 = Descricao da moeda sendo impressa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR530Esp(oPrint, cDescMoeda, aPosCol, aCabecalho)

Local cColuna 	:= "(Em " + cDescMoeda + ")"
Local nColuna	:= 0
Local nPosCol
Local nPosColI	
Local nLinha  	:= 260 //Posicao vertical dos dados do cabecalho
Local oCouNew09	:= TFont():New("Courier New",09,09,,.T.,,,,.T.,.F.)
Local cTexto
Local lQuebra := .T.
Local nContCol      := 0 
Local nCont			:= 0
Local nLinAnt
Local nQbLin 
Local nTotLin
Local cTextoImp
Local nTamTxt

For nCont := 1 TO Len(aCabecalho)
    If !Empty(aCabecalho[nCont]) 
	    nContCol++
    endif
Next

nTotLin := 0
nLinAnt := nLinha
For nPosCol := 1 To Len(aCabecalho)
	
	nColuna := 0
	cTexto	:= AllTrim(aCabecalho[nPosCol])
	nTamTxt := Len(aCabecalho[nPosCol])
	nQbLin := 1
	
	While lQuebra
		If Len(cTexto) > 0 .And. At(" ", cTexto) > 0 
		
			nColuna := At(" ", cTexto)
			cTextoImp  := Left(cTexto, nColuna - 1)  //IMPRIME STRING ATE ANTES DO ESPACO POIS VAI QUEBRAR LINHA 
			nColuna ++
			lQuebra := .T.
			
			nPosColI := aPosCol[nPosCol] + 100
			oPrint:Say(nLinha,nPosCOLI,cTextoImp,oCouNew09)
			
			If lQuebra	
				cTexto := Subs(cTexto, nColuna)
				nLinha += 40
				nQbLin++
				If nQbLin > nTotLin
					nTotLin := nQbLin
				EndIf
			EndIf	
		Else

			nPosColI := aPosCol[nPosCol] + 100 
			oPrint:Say(nLinha,nPosCOLI,cTexto,oCouNew09)
			Exit  //sai do laco pois somente deve ficar no laco quando tem espacos entre as palavra
										
		EndIf
	EndDo
	
	nLinha := nLinAnt
		
Next

nLinha := nLinAnt + (40 * (nTotLin-1))

// Comeca na 260 entao somo no inicio a metade da diferenca da linha atual 
// encontro o meio das colunas

oPrint:Say(260 + ((nLinha - 260) / 2),/*195*/150,cColuna,oArial10)
oPrint:Say(260 + ((nLinha - 260) / 2),(aPosCol[(nContCol + 1)]+100),STR0008,oArial10) //"Total"
oPrint:Line(250,150,nLinha + 40,150)   	// vertical
oPrint:Line(250,3120,nLinha + 40,3120)   	// vertical

oPrint:Line(nLinha + 40,150,nLinha + 40,3120)   	// horizontal

Return nLinha + 44

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjustaSx1  ³ Autor ³ Arnaldo R. Junior     ³ Data ³ 13.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adiciona novas perguntas utilizadas pelo relatorio           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AJUSTASX1(cPerg)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()

Local aHelpPor := {}
Local aHelpEsp := {}
Local aHelpEng := {}

aHelpPor := {"Tipo de saldo para impressão do demostrativo."}
aHelpEsp := {"Tipo de saldo para impressão do demostrativo."}
aHelpEng := {"Tipo de saldo para impressão do demostrativo."}
PutSx1( "CTR530"	,"07"	,"Tipo de Saldo?"	, "Tipo de Saldo?"	, "Tipo de Saldo?" 	,"mv_ch7","C",1,0,0,"G"	,"VldTpSald( MV_PAR07 )"	,"SLD","","N","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp,"")

aHelpPor := {	"Informe se deseja utilizar no titulo"    , "do relatorio o nome da visao."}
aHelpEsp := {	"Informe si desea utilizar en el titulo"  , "del informe el nombre de la vision."}
aHelpEng := {	"Confirm if you want to use the vision"   , "name as the report title."}
PutSx1( "CTR530"	,"08"	,"Titulo como nome da visao ?"  , "¿Tit como nombre de la vision?", "Title as vision name ?"        ,"mv_ch8"	,"N", 1,0,2,"C"	,""	                        ,""   ,""   ,"N"  ,"mv_par08","Sim" ,"Si"    ,"Yes"   ,""    ,"Nao" ,"No"    ,"No"    ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor,aHelpEng,aHelpEsp,"")

aHelpPor := {	"Determina a escolha de filiais para"," a impressao do relatorio." }
aHelpEsp := {	"Selecciona las sucursales deseadas."," Si NO solamente la sucursal actual es." }
aHelpEng := {	"Select desired branch offices. If NO"," only current branch office will be"," affected."  }
PutSx1( "CTR530"	,"09"	,"Seleciona Filial? "  , "Select Filial?", "Seleciona Filial ?" ,"mv_ch9", "N", 1,0,2,"C" ,"","","","N","mv_par09","Sim" ,"Si" ,"Yes","","Nao" ,"No","No" ,"" ,"","","","","","","","",aHelpPor,aHelpEng,aHelpEsp,"")	    
 
aHelpPor := {	"Indique se deseja ou não imprimir os", "saldos do período anterior", "ao solicitado." }
aHelpEsp := {	"Indique si desea o no imprimir", "los saldos del periodo anterior", "al solicitado." }
aHelpEng := {	"Enter if you wish or not to", "print balance in period prior", "to entered." }
PutSx1( "CTR530", "10", "Dem. Período Anterior?", "¿Dem. Periodo Anterior?", "Prev.Dem.Period?", "MV_CHA", "N", 1, 0, 0, "C", "", "", "", "S", "mv_par10", "Sim", "Si", "Yes", "", "Nao", "No", "No", "", "", "", "", "", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp, "" )

aHelpPor := {	"Determine se deseja imprimir ou não", "entidades que tenham o", "saldo zerado." }
aHelpEsp := {	"Determine si desea imprimir o no", "entes que tengan el saldo", "reducido a cero." }
aHelpEng := {	"Determine whether you want to print", "entities that have", "zeroed balance." }               
PutSx1( "CTR530", "11", "Imprime Saldo Zerado?", "¿Imprime saldo con ceros?", "Print Zero Balance?", "MV_CHB", "N", 1, 0, 0, "C", "", "", "", "S", "mv_par11", "Sim", "Si", "Yes", "", "Nao", "No", "No", "", "", "", "", "", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp, "" )            

aHelpPor := {	"Selecione como será impressa a descrição", "da linha.", "Conta Inicial: A descrição da entidade", ;
	           "da linha será a descrição da conta", "contábil inicial configurada.", "Visão Gerencial: A descrição da entidade", ;
	           "da linha será a descrição configurada", "no campo 'Cont. Descr.'", "na visão gerencial" }
aHelpEsp := {	"Seleccione como se imprime la", "descripcion de la linea.", "Cuenta Inicial: La descripcion del ente", ;
	           "de la linea sera la descripcion de", "la cuenta contable inicial configurada.", "Vision de gestion: La descripcion del ente", ;
	           "de la linea sera la descripcion", "configurada en el campo 'Cont. Descr.'", "en la vision de gestion." }
aHelpEng := {	"Select how to print row description.", "Initial Account: Description of row", ;
	           "entity will be the description of", "initial ledger account entered.", "Managerial View: Description of row entity", ;
	           "will be the description of", "field configured on field", "Cont. Descr. in management view" }                                        
PutSx1( "CTR530", "12", "Descrição da Linha?", "¿Descripcion de la linea?", "Row Description?", "MV_CHC", "N", 1, 0, 0, "C", "", "", "", "S", "mv_par12", "Conta Inicial", "Conta Inicial", "Conta Inicial", "", "Visão Gerencial", "Visão Gerencial", "Visão Gerencial", "", "", "", "", "", "", "", "", "", aHelpPor, aHelpEng, aHelpEsp, "" )

Return
