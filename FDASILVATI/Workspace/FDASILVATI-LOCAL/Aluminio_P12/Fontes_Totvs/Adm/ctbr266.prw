#Include "Ctbr266.Ch"
#Include "PROTHEUS.Ch"

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA 			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_COLUNA1       	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_COLUNA2       	8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_COLUNA3       	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_COLUNA4   		12
#DEFINE 	COL_SEPARA7			13
#DEFINE 	COL_COLUNA5   		14
#DEFINE 	COL_SEPARA8			15
#DEFINE 	COL_COLUNA6   		16
#DEFINE 	COL_SEPARA9			17
#DEFINE 	COL_COLUNA7			18
#DEFINE 	COL_SEPARA10		19
#DEFINE 	COL_COLUNA8			20
#DEFINE 	COL_SEPARA11		21
#DEFINE 	COL_COLUNA9			22
#DEFINE 	COL_SEPARA12		23
#DEFINE 	COL_COLUNA10		24
#DEFINE 	COL_SEPARA13		25
#DEFINE 	COL_COLUNA11		26
#DEFINE 	COL_SEPARA14		27
#DEFINE 	COL_COLUNA12		28
#DEFINE 	COL_SEPARA15		29

#DEFINE TAM_VALOR	13
#DEFINE TAM_COL	15


// 17/08/2009 -- Filial com mais de 2 caracteres

//Tradução PTG


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr266	³ Autor ³ Simone Mie Sato   	³ Data ³ 18.08.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Saldos de Contas x 12 Colunas	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr266()                               			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr266()     


/*	Bops 104398
O relatorio CTBR266() tem exatamente a mesma funcionalidade e o mesmo layout do CTBR265(). Sendo assim, o CTBR266() 
passara a chamar o CTBR265(), pois este ultimo possui 1 pergunta a mais. Futuramente o CTBR266() sera descontinuado.
*/
CTBR265()
Return



PRIVATE titulo		:= "" 
Private nomeprog	:= "CTBR266"

If FindFunction("TRepInUse") .And. TRepInUse() 
	CTBR266R4()
Else
	CTBR266R3()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR266R4 ³ Autor³ Daniel Sakavicius		³ Data ³ 02/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Saldos de Contas x 12 Colunas - R4³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR266R4												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR266R4() 

Local cArqTmp := ""

oReport := ReportDef(@cArqTmp)      

If !Empty( oReport:uParam )
	Pergunte( oReport:uParam, .F. )
EndIf	

oReport :PrintDialog()      

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea() 
FErase(cArqTmp+GetDBExtension())
FErase(cArqTmp+OrdBagExt())

Return                                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Daniel Sakavicius		³ Data ³ 31/08/06 ³±±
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
Static Function ReportDef( cArqTmp ) 

Local CREPORT		:= "CTBR266"
Local cSayItem		:= CtbSayApro("CTD")
Local CTITULO		:= OemToAnsi(STR0003)//"Comparativo de Saldos de Contas Contabeis"
Local CDESC			:= OemToAnsi(STR0001)+OemtoAnsi(STR0002)
Local cPerg	   		:= "CTR266"			       
Local aTamConta		:= TAMSX3("CT1_CONTA")    
Local nDecimais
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
oReport	:= TReport():New( cReport,CTITULO,CPERG, { |oReport| ReportPrint( oReport, @cArqTmp ) }, CDESC ) 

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
oSection1  := TRSection():New( oReport, STR0029, {"cArqTmp","CT1"},, .F., .F. )        //"Movimentações/Saldos"

TRCell():New( oSection1, "CONTA"   , ,STR0026/*Titulo*/,/*Picture*/,aTamConta[1]/*Tamanho*/,/*lPixel*/,{|| IIF(cArqTmp->TIPOCONTA=="2","  ","")+;
	EntidadeCTB(cArqTmp->CONTA ,0,0,70,.F.,cMascara,,,,,,.F.) }/*CodeBlock*/)	//"CODIGO"
	
TRCell():New( oSection1, "DESCCTA" , ,STR0027/*Titulo*/,/*Picture*/,18/*Tamanho*/,/*lPixel*/,{ || (cArqTMp->DESCCTA) }/*CodeBlock*/)           		//"DESCRICAO"
TRCell():New( oSection1, "COLUNA1" , ,STR0028+"1"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)		//"PERIODO"
TRCell():New( oSection1, "COLUNA2" , ,STR0028+"2"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA3" , ,STR0028+"3"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/) 
TRCell():New( oSection1, "COLUNA4" , ,STR0028+"4"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/) 
TRCell():New( oSection1, "COLUNA5" , ,STR0028+"5"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/) 
TRCell():New( oSection1, "COLUNA6" , ,STR0028+"6"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA7" , ,STR0028+"7"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA8" , ,STR0028+"8"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA9" , ,STR0028+"9"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA10" , ,STR0028+"10"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA11" , ,STR0028+"11"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oSection1, "COLUNA12" , ,STR0028+"12"/*Titulo*/,/*Picture*/,TAM_COL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

oSection1:SetTotalInLine(.F.)          
oSection1:SetColSpace(0)                

oReport:SetLandScape(.T.)
oReport:SetTotalInLine(.F.)

Return(oReport)     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Daniel Sakavicius	³ Data ³ 02/09/06 ³±±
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
Static Function ReportPrint( oReport, cArqTmp )  

Local oTCol1
Local oTCol2
Local oTCol3
Local oTCol4
Local oTCol5
Local oTCol6
Local oTCol7
Local oTCol8
Local oTCol9
Local oTCol10
Local oTCol11
Local oTCol12
Local oTGCol1
Local oTGCol2
Local oTGCol3
Local oTGCol4
Local oTGCol5
Local oTGCol6
Local oTGCol7
Local oTGCol8
Local oTGCol9
Local oTGCol10
Local oTGCol11
Local oTGCol12
Local oBreak
Local oSection1 	:= oReport:Section(1)    

Local aCtbMoeda	:= {}
Local cSeparador	:= ""
Local cPicture
Local cDescMoeda            
Local cTipoAnt    := ""
Local lAtSlBase	:= Iif(GETMV("MV_ATUSAL")== "S",.T.,.F.)
Local nDivide		:= 1
Local dDataFim 	:= mv_par02
Local lFirstPage	:= .T.
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par17==1,.T.,.F.)
Local lPula			:= Iif(mv_par16==1,.T.,.F.) 
Local lNormal		:= Iif(mv_par18==1,.T.,.F.)
Local nDecimais
Local cSegmento	:= mv_par12
Local cSegAte   	:= mv_par20
Local cSegIni		:= mv_par13
Local cSegFim		:= mv_par14
Local cFiltSegm	:= mv_par15
Local nDigitAte	:= 0
Local lImpAntLP	:= Iif(mv_par21 == 1,.T.,.F.)
Local dDataLP		:= mv_par22
Local aMeses		:= {}          
LOCAL cString		:= "CT1"
Local aPeriodos
Local nMeses		:= 1
Local nPos			:= 0
Local nDigitos		:= 0
Local lVlrZerado	:= (mv_par07 == 1)
Local lImpSint		:= (mv_par05 # 2)
Local lQbGrupo		:= (mv_par11 == 1)
Local nCont			:= 0
Local nVezes		:= 0
Local cFilter		:= ""
Local cDtCab		:= ""
Local cGrupo		:= ""
Local nTotG1		:= 0
Local nTotG5		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra tela de aviso - processar exclusivo					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := STR0017+chr(13)  		//"Caso nao atualize os saldos  basicos  na"
cMensagem += STR0018+chr(13)  		//"digitacao dos lancamentos (MV_ATUSAL='N'),"
cMensagem += STR0019+chr(13)  		//"rodar a rotina de atualizacao de saldos "
cMensagem += STR0020+chr(13)  		//"para todas as filiais solicitadas nesse "
cMensagem += STR0021+chr(13)  		//"relatorio."

IF !lAtSlBase
	IF !MsgYesNo(cMensagem,STR0009)	//"ATEN€ŽO"
		Return
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par06)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par06)
Endif

If mv_par19 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par19 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par19 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

aCtbMoeda  	:= CtbMoeda(mv_par08,nDivide)

If Empty(aCtbMoeda[1])                       
   Help(" ",1,"NOMOEDA")
   lRet := .F.
Endif

cDescMoeda 	:= Alltrim(aCtbMoeda[2])

If !Empty(aCtbMoeda[6])
	cDescMoeda += STR0007 + aCtbMoeda[6]			// Indica o divisor
EndIf	

nDecimais := DecimalCTB(aSetOfBook,mv_par08)
cPicture  := AllTrim( Right(AllTrim(aSetOfBook[4]),12) )

aPeriodos := ctbPeriodos(mv_par08, mv_par01, mv_par02, .T., .F.)

For nCont := 1 to len(aPeriodos)       
	//Se a Data do periodo eh maior ou igual a data inicial solicitada no relatorio.
	If aPeriodos[nCont][1] >= mv_par01 .And. aPeriodos[nCont][2] <= mv_par02 
		If nMeses <= 12
			AADD(aMeses,{StrZero(nMeses,2),aPeriodos[nCont][1],aPeriodos[nCont][2]})	
			nMeses += 1           					
		EndIf
	EndIf
Next                                                                   

If nMeses == 1
	cMensagem := STR0022	//"Por favor, verifique se o calend.contabil e a amarracao moeda/calendario "
	cMensagem += STR0023	//"foram cadastrados corretamente..."		
	MsgAlert(cMensagem)
	Return
EndIf                                                      

If Empty(aSetOfBook[2])
	cMascara := GetMv("MV_MASCARA")
Else
	cCodmasc	:= aSetOfBook[2]
	cMascara 	:= RetMasCtb(aSetOfBook[2],@cSeparador)
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par05 == 1
	Titulo:=	OemToAnsi(STR0008)	//"COMPARATIVO SINTETICO DE "
ElseIf mv_par05 == 2
	Titulo:=	OemToAnsi(STR0005)	//"COMPARATIVO ANALITICO DE "
ElseIf mv_par05 == 3
	Titulo:=	OemToAnsi(STR0012)	//"COMPARATIVO DE "
EndIf

Titulo += 	DTOC(mv_par01) + OemToAnsi(STR0006) + Dtoc(aMeses[Len(aMeses)][3]) + ;
				OemToAnsi(STR0007) + cDescMoeda

If mv_par10 > "1"			
	Titulo += " (" + Tabela("SL", mv_par10, .F.) + ")"
Endif                     

oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,titulo,,,,,oReport) } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerComp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CT7","",mv_par03,mv_par04,,,,,,,mv_par08,;
				mv_par10,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				.F.,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,"S",.F.,,.T.,aMeses,lVlrZerado,,,lImpSint,cString)},;
				STR0015, STR0003)//"Criando Arquivo Tempor rio..."				 	//"Comparativo de Contas Contabeis "                                                                                                      
		                                                      
If mv_par05 == 1					// So imprime Sinteticas
	cFilter := "cArqTmp->TIPOCONTA  <>  '2'  "
	If !lVlrZerado
		cFilter += " .AND. cArqTmp->COLUNA1 <> 0 .OR.  cArqTmp->COLUNA2 <> 0 .OR.  cArqTmp->COLUNA3 <> 0"
		cFilter += " .OR.  cArqTmp->COLUNA4 <> 0 .OR.  cArqTmp->COLUNA5 <> 0 .OR.  cArqTmp->COLUNA6 <> 0"		
	EndIf
ElseIf mv_par05 == 2				// So imprime Analiticas
	cFilter := "cArqTmp->TIPOCONTA  <>  '1'  "
	If !lVlrZerado
		cFilter += " .AND. cArqTmp->COLUNA1 <> 0 .OR. cArqTmp->COLUNA2 <> 0 .OR.  cArqTmp->COLUNA3 <> 0"
		cFilter += " .OR.  cArqTmp->COLUNA4 <> 0 .OR.  cArqTmp->COLUNA5 <> 0 .OR.  cArqTmp->COLUNA6 <> 0"		
	EndIf	
EndIf
							
If !lVlrZerado
	If Empty(cFilter)
		cFilter := "cArqTmp->COLUNA1 <> 0 .OR. cArqTmp->COLUNA2 <> 0 .OR.  cArqTmp->COLUNA3 <> 0"
		cFilter += " .OR.  cArqTmp->COLUNA4 <> 0 .OR.  cArqTmp->COLUNA5 <> 0 .OR.  cArqTmp->COLUNA6 <> 0"
	Endif
EndIf

cArqTmp->(dbGoTop())
oReport:SetMeter(RecCount())

oSection1:SetFilter( cFilter )                                                

TRPosition():New(oSection1,"CT1",1,{|| xFilial("CT1")+cArqTmp->CONTA })
TRPosition():New(oSection1,"CT7",2,{|| xFilial("CT7")+cArqTmp->CONTA })

For nCont := 1 to Len(aMeses)     
	cColVal := "COLUNA"+Alltrim(Str(nCont))
	cDtCab := Strzero(Day(aMeses[nCont][2]),2)+"/"+Strzero(Month(aMeses[nCont][2]),2)+ " - "
	cDtCab += Strzero(Day(aMeses[nCont][3]),2)+"/"+Strzero(Month(aMeses[nCont][3]),2)	

	oSection1:Cell(cColVal):SetTitle(STR0028+" "+Alltrim(Str(nCont)+CRLF+If(!Empty(cDtCab),cDtCab," ") ))		//"PERIODO"
Next

//Altera o titulo da celula
For nCont:= Len(aMeses)+1 to 12
	cColVal := "COLUNA"+Alltrim(Str(nCont))
	oSection1:Cell(cColVal):SetTitle(STR0028+" "+Alltrim(Str(nCont)))						//"PERIODO"
Next       

//Alinha o texto da celula
For nCont := 1 to 12     
	cColVal := "COLUNA"+Alltrim(Str(nCont))
	oSection1:Cell(cColVal):SetHeaderAlign("CENTER")
Next

If lPula
	oSection1:OnPrintLine( { || Iif( cArqTmp->TIPOCONTA == "1", (oReport:SkipLine(), cTipoAnt := cArqTmp->TIPOCONTA), Iif( cTipoAnt == "1", (oReport:SkipLine(),cTipoAnt := cArqTmp->TIPOCONTA), .T. ) )} )
EndIf
 
If mv_par18 == 2 
	oSection1:Cell("CONTA"):SetBlock( { || IIF(cArqTmp->TIPOCONTA=="2","  ","")+EntidadeCTB(cArqTmp->CTARES,0,0,70,.F.,cMascara1,,,,,,.F.) } )		
EndIf	               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza valores para as colunas dos periodos                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Cell("COLUNA1"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA1,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA2"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA2,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA3"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA3,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA4"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA4,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA5"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA5,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA6"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA6,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA7"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA7,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA8"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA8,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA9"):SetBlock ( { || cArqTmp->(ValorCTB(COLUNA9,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA10"):SetBlock( { || cArqTmp->(ValorCTB(COLUNA10,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA11"):SetBlock( { || cArqTmp->(ValorCTB(COLUNA11,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )
oSection1:Cell("COLUNA12"):SetBlock( { || cArqTmp->(ValorCTB(COLUNA12,,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) } )

// Quebra por Grupo de contas ?
If !lQbGrupo
	oBreak := TRBreak():New(oReport, {|| cArqTmp->GRUPO } )
Else
	oBreak := TRBreak():New(oReport, {|| cArqTmp->GRUPO }, { || STR0016+" "+cGrupo+" )" } )  //""T O T A I S  D O  G R U P O("
	oBreak:OnBreak({ |x| cGrupo := x } )

	oTCol1	:= TRFunction():New(oSection1:Cell("COLUNA1" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA1))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol2	:= TRFunction():New(oSection1:Cell("COLUNA2" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA2))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol3	:= TRFunction():New(oSection1:Cell("COLUNA3" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA3))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol4	:= TRFunction():New(oSection1:Cell("COLUNA4" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA4))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol5	:= TRFunction():New(oSection1:Cell("COLUNA5" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA5))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol6	:= TRFunction():New(oSection1:Cell("COLUNA6" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA6))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol7	:= TRFunction():New(oSection1:Cell("COLUNA7" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA7))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol8	:= TRFunction():New(oSection1:Cell("COLUNA8" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA8))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol9	:= TRFunction():New(oSection1:Cell("COLUNA9" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA9))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol10	:= TRFunction():New(oSection1:Cell("COLUNA10" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA10))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol11	:= TRFunction():New(oSection1:Cell("COLUNA11" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA11))}/*[ uFormula ]*/,.F.,.F.,.F.)
	oTCol12	:= TRFunction():New(oSection1:Cell("COLUNA12" ),,"SUM",oBreak,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA12))}/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA1" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol1:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA2" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol2:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA3" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol3:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA4" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol4:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA5" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol5:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA6" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol6:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA7" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol7:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA8" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol8:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA9" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol9:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	      
	TRFunction():New(oSection1:Cell("COLUNA10" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol10:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA11" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol11:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)
	
	TRFunction():New(oSection1:Cell("COLUNA12" ),,"ONPRINT",oBreak,,/*cPicture*/,;
		{ || cArqTmp->(ValorCTB(oTCol12:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.F.,.F.)

	oTCol1:Disable()
	oTCol2:Disable()
	oTCol3:Disable()
	oTCol4:Disable()
	oTCol5:Disable()
	oTCol6:Disable()
	oTCol7:Disable()
	oTCol8:Disable()
	oTCol9:Disable()
	oTCol10:Disable()
	oTCol11:Disable()
	oTCol12:Disable()

EndIf

oBreak:SetPageBreak(.T.)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta totalizadores para linha de total geral por periodo com a funcao ValorCTB()   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTGCol1		:= TRFunction():New(oSection1:Cell("COLUNA1" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA1))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol2		:= TRFunction():New(oSection1:Cell("COLUNA2" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA2))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol3		:= TRFunction():New(oSection1:Cell("COLUNA3" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA3))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol4		:= TRFunction():New(oSection1:Cell("COLUNA4" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA4))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol5		:= TRFunction():New(oSection1:Cell("COLUNA5" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA5))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol6		:= TRFunction():New(oSection1:Cell("COLUNA6" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA6))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol7		:= TRFunction():New(oSection1:Cell("COLUNA7" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA7))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol8		:= TRFunction():New(oSection1:Cell("COLUNA8" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA8))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol9		:= TRFunction():New(oSection1:Cell("COLUNA9" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA9))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol10	:= TRFunction():New(oSection1:Cell("COLUNA10" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA10))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol11	:= TRFunction():New(oSection1:Cell("COLUNA11" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA11))}/*[ uFormula ]*/,.F.,.F.,.F.)
oTGCol12	:= TRFunction():New(oSection1:Cell("COLUNA12" ),,"SUM",,,/*cPicture*/,{|| cArqTmp->(Iif(TIPOCONTA="1",0,COLUNA12))}/*[ uFormula ]*/,.F.,.F.,.F.)

TRFunction():New(oSection1:Cell("COLUNA1" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol1:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA2" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol2:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA3" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol3:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA4" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol4:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA5" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol5:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA6" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol6:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA7" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol7:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA8" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol8:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA9" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol9:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)
      
TRFunction():New(oSection1:Cell("COLUNA10" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol10:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA11" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol11:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)

TRFunction():New(oSection1:Cell("COLUNA12" ),,"ONPRINT",,,/*cPicture*/,;
	{ || cArqTmp->(ValorCTB(oTGCol12:GetValue(),,,TAM_VALOR,nDecimais,CtbSinalMov(),cPicture,NORMAL,,,,,,lPrintZero,.F.)) }/*[ uFormula ]*/,.F.,.T.,.F.)
                                   
oTGCol1:Disable()
oTGCol2:Disable()
oTGCol3:Disable()
oTGCol4:Disable()
oTGCol5:Disable()
oTGCol6:Disable()
oTGCol7:Disable()
oTGCol8:Disable()
oTGCol9:Disable()
oTGCol10:Disable()
oTGCol11:Disable()
oTGCol12:Disable()
  
oReport:SetTotalText(STR0011) //Total

dbSelectArea("cArqTmp")
dbGoTop()

oSection1:Print()

oBreak:SetPageBreak(.F.)

Return
                  
/*
-------------------------------------------------------- RELEASE 3 -------------------------------------------------------------
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr266	³ Autor ³ Simone Mie Sato   	³ Data ³ 18.08.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Saldos de Contas x 12 Colunas	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr266()                               			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr266R3()
Local aSetOfBook
Local aCtbMoeda		:= {}
LOCAL cDesc1 		:= STR0001	//"Este programa ira imprimir o Comparativo de Contas Contabeis."
LOCAL cDesc2 		:= STR0002  //" Os valores sao ref. o saldo acumulado. "
Local cDesc3		:= ""

LOCAL wnrel
LOCAL cString		:= "CT1"
Local titulo 		:= STR0003 	//"Comparativo de Saldos de Contas Contabeis"
Local lRet			:= .T.

Local lAtSlBase		:= Iif(GETMV("MV_ATUSAL")== "S",.T.,.F.)
Local nDivide		:= 1

PRIVATE Tamanho		:="G"
PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR266"
PRIVATE aReturn 	:= { STR0013, 1,STR0014, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  	:= "CTBR266"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

li 		:= 80
m_pag	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra tela de aviso - processar exclusivo					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := STR0017+chr(13)  		//"Caso nao atualize os saldos  basicos  na"
cMensagem += STR0018+chr(13)  		//"digitacao dos lancamentos (MV_ATUSAL='N'),"
cMensagem += STR0019+chr(13)  		//"rodar a rotina de atualizacao de saldos "
cMensagem += STR0020+chr(13)  		//"para todas as filiais solicitadas nesse "
cMensagem += STR0021+chr(13)  		//"relatorio."

IF !lAtSlBase
	IF !MsgYesNo(cMensagem,STR0009)	//"ATEN€ŽO"
		Return
	Endif
EndIf

Pergunte("CTR266",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				// Data Inicial                  	  		  ³
//³ mv_par02				// Data Final                        		  ³
//³ mv_par03				// Conta Inicial                         	  ³
//³ mv_par04				// Conta Final  							  ³
//³ mv_par05				// Imprime Contas: Sintet/Analit/Ambas   	  ³
//³ mv_par06				// Set Of Books				    		      ³
//³ mv_par07				// Saldos Zerados?			     		      ³
//³ mv_par08				// Moeda?          			     		      ³
//³ mv_par09				// Pagina Inicial  		     		    	  ³
//³ mv_par10				// Saldos? Reais / Orcados	/Gerenciais   	  ³
//³ mv_par11				// Quebra por Grupo Contabil?		    	  ³
//³ mv_par12				// Filtra Segmento?					    	  ³
//³ mv_par13				// Conteudo Inicial Segmento?		   		  ³
//³ mv_par14				// Conteudo Final Segmento?		    		  ³
//³ mv_par15				// Conteudo Contido em?				    	  ³
//³ mv_par16				// Salta linha sintetica ?			    	  ³
//³ mv_par17				// Imprime valor 0.00    ?			    	  ³
//³ mv_par18				// Imprimir Codigo? Normal / Reduzido  		  ³
//³ mv_par19				// Divide por ?                   			  ³
//³ mv_par20				// Imprimir Ate o segmento?			   		  ³
//³ mv_par21				// Posicao Ant. L/P? Sim / Nao         		  ³
//³ mv_par22				// Data Lucros/Perdas?                 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR266"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par06)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par06)
Endif

If mv_par19 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par19 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par19 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par08,nDivide)
	If Empty(aCtbMoeda[1])                       
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif    

If !lRet
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR266Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR266IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 18.08.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio  									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR266Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd    	  - A‡ao do Codeblock                             ³±±
±±³          ³ WnRel   	  - T¡tulo do relat¢rio                           ³±±
±±³          ³ cString 	  - Mensagem                                      ³±±
±±³          ³ aSetOfBook - Matriz ref. Config. Relatorio                 ³±±
±±³          ³ aCtbMoeda  - Matriz ref. a moeda                           ³±±
±±³          ³ nDivde     - Fator de divisao para impressao dos valores   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR266Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,nDivide)

Local aColunas		:= {}
LOCAL CbTxt			:= Space(10)
Local CbCont		:= 0
LOCAL limite		:= 220
Local cabec1   		:= ""
Local cabec2   		:= ""
Local cSeparador	:= ""
Local cPicture
Local cDescMoeda
Local cCodMasc
Local cMascara
Local cGrupo		:= ""
Local cArqTmp
Local dDataFim 		:= mv_par02
Local lFirstPage	:= .T.
Local lJaPulou		:= .F.
Local lPrintZero	:= Iif(mv_par17==1,.T.,.F.)
Local lPula			:= Iif(mv_par16==1,.T.,.F.) 
Local lNormal		:= Iif(mv_par18==1,.T.,.F.)
Local nDecimais
Local aTotCol		:= {0,0,0,0,0,0,0,0,0,0,0,0}
Local aTotGrp		:= {0,0,0,0,0,0,0,0,0,0,0,0}
Local cSegmento		:= mv_par12
Local cSegAte   	:= mv_par20
Local cSegIni		:= mv_par13
Local cSegFim		:= mv_par14
Local cFiltSegm		:= mv_par15
Local nDigitAte		:= 0
Local lImpAntLP		:= Iif(mv_par21 == 1,.T.,.F.)
Local dDataLP		:= mv_par22
Local aMeses		:= {}          

Local aPeriodos
Local nMeses		:= 1
Local nPos			:= 0
Local nDigitos		:= 0
Local lVlrZerado	:= Iif(mv_par07 == 1,.T.,.F.)
Local lImpSint		:= Iif(mv_par05 = 2,.F.,.T.)
Local nCont			:= 0
Local nVezes		:= 0

cDescMoeda 	:= Alltrim(aCtbMoeda[2])

If !Empty(aCtbMoeda[6])
	cDescMoeda += STR0007 + aCtbMoeda[6]			// Indica o divisor
EndIf	

nDecimais := DecimalCTB(aSetOfBook,mv_par08)
cPicture  := AllTrim( Right(AllTrim(aSetOfBook[4]),12) )

aPeriodos := ctbPeriodos(mv_par08, mv_par01, mv_par02, .T., .F.)

For nCont := 1 to len(aPeriodos)       
	//Se a Data do periodo eh maior ou igual a data inicial solicitada no relatorio.
	If aPeriodos[nCont][1] >= mv_par01 .And. aPeriodos[nCont][2] <= mv_par02 
		If nMeses <= 12
			AADD(aMeses,{StrZero(nMeses,2),aPeriodos[nCont][1],aPeriodos[nCont][2]})	
			nMeses += 1           					
		EndIf
	EndIf
Next                                                                   

If nMeses == 1
	cMensagem := STR0022	//"Por favor, verifique se o calend.contabil e a amarracao moeda/calendario "
	cMensagem += STR0023	//"foram cadastrados corretamente..."		
	MsgAlert(cMensagem)
	Return
EndIf                                                      

If Empty(aSetOfBook[2])
	cMascara := GetMv("MV_MASCARA")
Else
	cCodmasc	:= aSetOfBook[2]
	cMascara 	:= RetMasCtb(aSetOfBook[2],@cSeparador)
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par05 == 1
	Titulo:=	STR0008	//"COMPARATIVO SINTETICO DE SALDOS DE "
ElseIf mv_par05 == 2
	Titulo:=	STR0005	//"COMPARATIVO ANALITICO DE SALDOS DE "
ElseIf mv_par05 == 3
	Titulo:=	STR0012 //"COMPARATIVO DE SALDOS DE "
EndIf

Titulo += 	DTOC(mv_par01) + STR0006 + Dtoc(aMeses[Len(aMeses)][3]) + ;
				STR0007 + cDescMoeda

If mv_par10 > "1"			
	Titulo += " (" + Tabela("SL", mv_par10, .F.) + ")"
Endif                     

aColunas := { 000, 001, 019, 020, 039, 040, 054, 055, 069, 070, 084, 085, 099, 100, 114,  115, 129, 130, 144, 145, 159, 160, 174, 175, 189, 190 , 204, 205, 219} 

cabec1 := STR0004  //"|CODIGO            |DESCRICAO          |  PERIODO 01  |  PERIODO 02  |  PERIODO 03  |  PERIODO 04  |  PERIODO 05  |  PERIODO 06  |  PERIODO 07  |  PERIODO 08  |  PERIODO 09  |  PERIODO 10  |  PERIODO 11  |  PERIODO 12  |

If mv_par18 = 2
	Cabec1 := 	Left(Cabec1, 11) + "|" + Subs(Cabec1, 21, 15) + Space(12) + "|" +;
			Subs(Cabec1, 41)
	Cabec2 := 	"|          |                           |"
Else
	cabec2 := "|                  |                   |" 
Endif

For nCont := 1 to Len(aMeses)
	cabec2 += SPACE(1)+Strzero(Day(aMeses[nCont][2]),2)+"/"+Strzero(Month(aMeses[nCont][2]),2)+ " - "
	cabec2 += Strzero(Day(aMeses[nCont][3]),2)+"/"+Strzero(Month(aMeses[nCont][3]),2)+"|"
Next

For nCont:= Len(aMeses) to 12
	cabec2+=SPACE(14)+"|"
Next         

                                                                                                    
If mv_par18 = 2 // Reduzido
	aColunas[COL_SEPARA2]	:= 11
	aColunas[COL_DESCRICAO]	:= 12
Endif

m_pag := mv_par09
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerComp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CT7","",mv_par03,mv_par04,,,,,,,mv_par08,;
				mv_par10,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
				.F.,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,"S",.F.,,.T.,aMeses,lVlrZerado,,,lImpSint,cString)},;
				STR0015, STR0003)//"Criando Arquivo Tempor rio..."				 	//"Comparativo de Contas Contabeis "

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
    nDigitAte	:= CtbRelDig(cSegAte,cMascara) 	
EndIf		
				
dbSelectArea("cArqTmp")
dbGoTop()        

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	Return
Endif


SetRegua(RecCount())

cGrupo := GRUPO

If !Empty(cSegmento)
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+cCodMasc)
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cCodMasc
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == cSegmento
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)      
				Exit
			EndIf	
			dbSkip()
		EndDo	
	EndIf	
EndIf	

dbSelectArea("cArqTmp")

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY STR0010   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par05 == 1					// So imprime Sinteticas
		If TIPOCONTA == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par05 == 2				// So imprime Analiticas
		If TIPOCONTA == "1"
			dbSkip()
			Loop
		EndIf
	EndIf

	If (Abs(COLUNA1)+Abs(COLUNA2)+Abs(COLUNA3)+Abs(COLUNA4)+Abs(COLUNA5)+Abs(COLUNA6)+Abs(COLUNA7)+Abs(COLUNA8)+Abs(COLUNA9)+Abs(COLUNA10)+Abs(COLUNA11)+Abs(COLUNA12)) == 0
		If mv_par07 == 2						// Saldos Zerados nao serao impressos
			dbSkip()
			Loop	
		ElseIf  mv_par07 == 1		//Se imprime saldos zerados, verificar a data de existencia da entidade
			If CtbExDtFim("CT1") 
				dbSelectArea("CT1")
				dbSetOrder(1)
				If MsSeek(xFilial()+cArqTmp->CONTA)
					If !CtbVlDtFim("CT1",mv_par01) 
			     		dbSelectArea("cArqTmp")
			     		dbSkip()
			     		Loop		
					EndIf
				EndIf		
			EndIf
			dbSelectArea("cArqTmp")
		EndIf
	EndIf      	
	
	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(CONTA)) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf
	
	If !Empty(cSegmento)
		If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
			If  !(Substr(cArqTmp->CONTA,nPos,nDigitos) $ (cFiltSegm) ) 
				dbSkip()
				Loop
			EndIf	
		Else
			If Substr(cArqTmp->CONTA,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
				Substr(cArqTmp->CONTA,nPos,nDigitos) > Alltrim(cSegFim)
				dbSkip()
				Loop
			EndIf	
		Endif
	EndIf	
	

	************************* ROTINA DE IMPRESSAO *************************

	If mv_par11 == 1							// Grupo Diferente - Totaliza e Quebra
		If cGrupo != GRUPO
			@li,00 PSAY REPLICATE("-",limite)
			li++
			@li,aColunas[COL_SEPARA1] PSAY "|"
			@li,aColunas[COL_CONTA]  PSAY STR0016 + cGrupo + "):"  		//"T O T A I S  D O  G R U P O: "
			@ li,aColunas[COL_SEPARA3]		PSAY "|"
			ValorCTB(aTotGrp[1],li,aColunas[COL_COLUNA1],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA4]		PSAY "|"
			ValorCTB(aTotGrp[2],li,aColunas[COL_COLUNA2],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA5]		PSAY "|"
			ValorCTB(aTotGrp[3],li,aColunas[COL_COLUNA3],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA6]		PSAY "|"
			ValorCTB(aTotGrp[4],li,aColunas[COL_COLUNA4],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA7] PSAY "|"	
			ValorCTB(aTotGrp[5],li,aColunas[COL_COLUNA5],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA8] PSAY "|"
			ValorCTB(aTotGrp[6],li,aColunas[COL_COLUNA6],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA9] PSAY "|"                                                                       
			ValorCTB(aTotGrp[7],li,aColunas[COL_COLUNA7],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA10] PSAY "|"                                                                       
			ValorCTB(aTotGrp[8],li,aColunas[COL_COLUNA8],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA11] PSAY "|"                                                                       
			ValorCTB(aTotGrp[9],li,aColunas[COL_COLUNA9],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA12] PSAY "|"                                                                       
			ValorCTB(aTotGrp[10],li,aColunas[COL_COLUNA10],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA13] PSAY "|"                                                                       
			ValorCTB(aTotGrp[11],li,aColunas[COL_COLUNA11],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA14] PSAY "|"                                                                       
			ValorCTB(aTotGrp[12],li,aColunas[COL_COLUNA12],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA15] PSAY "|"
			//TOTAL GERAL
			li++
			li			:= 60
			cGrupo		:= GRUPO
			aTotGrp 	:= {0,0,0,0,0,0,0,0,0,0,0,0}
		EndIf		
	Else
		If NIVEL1				// Sintetica de 1o. grupo
			li 	:= 60
		EndIf
	EndIf

	IF li > 58 
		If !lFirstPage
			@Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.
	End
 
	@ li,aColunas[COL_SEPARA1] 		PSAY "|"
	If lNormal
		If TIPOCONTA == "2" 		// Analitica -> Desloca 2 posicoes
			EntidadeCTB(Subs(CONTA,1,16),li,aColunas[COL_CONTA]+2,16,.F.,cMascara,cSeparador)
		Else	
			EntidadeCTB(Subs(CONTA,1,16),li,aColunas[COL_CONTA],18,.F.,cMascara,cSeparador)
		EndIf	
	Else
		If TIPOCONTA == "2"		// Analitica -> Desloca 2 posicoes
			@li,aColunas[COL_CONTA] PSAY Alltrim(CTARES)
		Else
			@li,aColunas[COL_CONTA] PSAY Alltrim(CONTA)
		EndIf						
	EndIf
	@ li,aColunas[COL_SEPARA2] 		PSAY "|"
	If mv_par18 = 2		// Reduzido
		@ li,aColunas[COL_DESCRICAO] PSAY Left(DESCCTA,27)
	Else
		@ li,aColunas[COL_DESCRICAO] PSAY Left(DESCCTA,19)
	Endif
	@ li,aColunas[COL_SEPARA3]		PSAY "|"
	
	If !Empty(aSetOfBook[5])
		COLUNA2 += COLUNA1
		COLUNA3 += COLUNA2
		COLUNA4 += COLUNA3
		COLUNA5 += COLUNA4
		COLUNA6 += COLUNA5
		COLUNA7 += COLUNA6
		COLUNA8 += COLUNA7
		COLUNA9 += COLUNA8
		COLUNA10 += COLUNA9
		COLUNA11 += COLUNA10
		COLUNA12 += COLUNA11
	EndIf	

	ValorCTB(COLUNA1,li,aColunas[COL_COLUNA1],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4]		PSAY "|"
	ValorCTB(COLUNA2,li,aColunas[COL_COLUNA2],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5]		PSAY "|"
	ValorCTB(COLUNA3,li,aColunas[COL_COLUNA3],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]		PSAY "|"
	ValorCTB(COLUNA4,li,aColunas[COL_COLUNA4],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"	
	ValorCTB(COLUNA5,li,aColunas[COL_COLUNA5],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	ValorCTB(COLUNA6,li,aColunas[COL_COLUNA6],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA9] PSAY "|"
	ValorCTB(COLUNA7,li,aColunas[COL_COLUNA7],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA10] PSAY "|"
	ValorCTB(COLUNA8,li,aColunas[COL_COLUNA8],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA11] PSAY "|"
	ValorCTB(COLUNA9,li,aColunas[COL_COLUNA9],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA12] PSAY "|"
	ValorCTB(COLUNA10,li,aColunas[COL_COLUNA10],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA13] PSAY "|"
	ValorCTB(COLUNA11,li,aColunas[COL_COLUNA11],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA14] PSAY "|"
	ValorCTB(COLUNA12,li,aColunas[COL_COLUNA12],12,nDecimais,.T.,cPicture, NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA15] PSAY "|"

	lJaPulou := .F.
	
	If lPula .And. TIPOCONTA == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA7] PSAY "|"
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		@ li,aColunas[COL_SEPARA9] PSAY "|"
		@ li,aColunas[COL_SEPARA10]PSAY "|"			
		@ li,aColunas[COL_SEPARA11] PSAY "|"
		@ li,aColunas[COL_SEPARA12] PSAY "|"
		@ li,aColunas[COL_SEPARA13] PSAY "|"	
		@ li,aColunas[COL_SEPARA14] PSAY "|"
		@ li,aColunas[COL_SEPARA15] PSAY "|"		
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf			

	************************* FIM   DA  IMPRESSAO *************************

	If mv_par05 == 1					// So imprime Sinteticas - Soma Sinteticas
		If TIPOCONTA == "1"			
			If NIVEL1      
				For nVezes := 1 to Len(aMeses)
					aTotCol[nVezes] +=&("COLUNA"+Alltrim(Str(nVezes,2)))				
					aTotGrp[nVezes] +=&("COLUNA"+Alltrim(Str(nVezes,2)))
				Next	
			EndIf
		EndIf
	Else									// Soma Analiticas
		If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
			If TIPOCONTA == "2"
				For nVezes := 1 to Len(aMeses)
					aTotCol[nVezes] +=&("COLUNA"+Alltrim(Str(nVezes,2)))
					aTotGrp[nVezes] +=&("COLUNA"+Alltrim(Str(nVezes,2)))									
				Next							
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If TIPOCONTA == "1"
				If NIVEL1
					For nVezes := 1 to Len(aMeses)
						aTotCol[nVezes] +=&("COLUNA"+Alltrim(Str(nVezes,2)))				
					Next							
				EndIf
			EndIf
    	Endif			
	EndIf

	dbSkip()       
	If lPula .And. TIPOCONTA == "1" 			// Pula linha entre sinteticas
		If !lJaPulou
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			@ li,aColunas[COL_SEPARA7] PSAY "|"
			@ li,aColunas[COL_SEPARA8] PSAY "|"             
			@ li,aColunas[COL_SEPARA9] PSAY "|"             			
			@ li,aColunas[COL_SEPARA10] PSAY "|"             			
			@ li,aColunas[COL_SEPARA11] PSAY "|"
			@ li,aColunas[COL_SEPARA12] PSAY "|"
			@ li,aColunas[COL_SEPARA13] PSAY "|"	
			@ li,aColunas[COL_SEPARA14] PSAY "|"
			@ li,aColunas[COL_SEPARA15] PSAY "|"			
			li++
		EndIf	
	EndIf		
EndDO

IF li != 80 .And. !lEnd
	IF li > 58 
		@Prow()+1,00 PSAY	Replicate("-",limite)
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		li++
	End
	If mv_par11 == 1							// Grupo Diferente - Totaliza e Quebra
		If cGrupo != GRUPO
			@li,00 PSAY REPLICATE("-",limite)
			li++
			@li,aColunas[COL_SEPARA1] PSAY "|"
			@li,aColunas[COL_CONTA]  PSAY STR0025 + cGrupo + "):"  		//"TOTAIS DO GRUPO: "
			@ li,aColunas[COL_SEPARA3]	PSAY "|"
			ValorCTB(aTotGrp[1],li,aColunas[COL_COLUNA1],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA4]		PSAY "|"
			ValorCTB(aTotGrp[2],li,aColunas[COL_COLUNA2],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA5]		PSAY "|"
			ValorCTB(aTotGrp[3],li,aColunas[COL_COLUNA3],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA6]		PSAY "|"
			ValorCTB(aTotGrp[4],li,aColunas[COL_COLUNA4],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA7] PSAY "|"	
			ValorCTB(aTotGrp[5],li,aColunas[COL_COLUNA5],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA8] PSAY "|"
			ValorCTB(aTotGrp[6],li,aColunas[COL_COLUNA6],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA9] PSAY "|"                                                                       
			ValorCTB(aTotGrp[7],li,aColunas[COL_COLUNA7],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA10] PSAY "|"                                                                       
			ValorCTB(aTotGrp[8],li,aColunas[COL_COLUNA8],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA11] PSAY "|"                                                                       
			ValorCTB(aTotGrp[9],li,aColunas[COL_COLUNA9],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA12] PSAY "|"                                                                       
			ValorCTB(aTotGrp[10],li,aColunas[COL_COLUNA10],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA13] PSAY "|"                                                                       
			ValorCTB(aTotGrp[11],li,aColunas[COL_COLUNA11],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA14] PSAY "|"                                                                       
			ValorCTB(aTotGrp[12],li,aColunas[COL_COLUNA12],12,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA15] PSAY "|"                                                                       						
			li++
			cGrupo		:= GRUPO
			aTotGrp 	:= {0,0,0,0,0,0}
		EndIf		
	EndIf

	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,aColunas[COL_SEPARA1] PSAY "|"
	@li,aColunas[COL_CONTA]   PSAY STR0011  		//"T O T A I S  D O  P E R I O D O : "
	@ li,aColunas[COL_SEPARA3]		PSAY "|"
	ValorCTB(aTotCol[1],li,aColunas[COL_COLUNA1],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4]		PSAY "|"
	ValorCTB(aTotCol[2],li,aColunas[COL_COLUNA2],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5]		PSAY "|"
	ValorCTB(aTotCol[3],li,aColunas[COL_COLUNA3],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]		PSAY "|"
	ValorCTB(aTotCol[4],li,aColunas[COL_COLUNA4],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"	
	ValorCTB(aTotCol[5],li,aColunas[COL_COLUNA5],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	ValorCTB(aTotCol[6],li,aColunas[COL_COLUNA6],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA9] PSAY "|"                                                                       
	ValorCTB(aTotCol[7],li,aColunas[COL_COLUNA7],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA10] PSAY "|"                                                                      	
	ValorCTB(aTotCol[8],li,aColunas[COL_COLUNA8],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)		
	@ li,aColunas[COL_SEPARA11] PSAY "|"                                                                      	
	ValorCTB(aTotCol[9],li,aColunas[COL_COLUNA9],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)		
	@ li,aColunas[COL_SEPARA12] PSAY "|"                                                                      	
	ValorCTB(aTotCol[10],li,aColunas[COL_COLUNA10],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)		
	@ li,aColunas[COL_SEPARA13] PSAY "|"                                                                      	
	ValorCTB(aTotCol[11],li,aColunas[COL_COLUNA11],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)		
	@ li,aColunas[COL_SEPARA14] PSAY "|"                                                                      	
	ValorCTB(aTotCol[12],li,aColunas[COL_COLUNA12],12,nDecimais,.T.,cPicture,, , , , , ,lPrintZero)		
	@ li,aColunas[COL_SEPARA15] PSAY "|"                                                                      		
	li++
	@li,00 PSAY REPLICATE("-",limite)	
	li++
	@li,0 PSAY " "	
	roda(cbcont,cbtxt,"M")
	Set Filter To	
EndIF

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea() 
FErase(cArqTmp+GetDBExtension())
FErase(cArqTmp+OrdBagExt())
dbselectArea("CT2")

MS_FLUSH()
