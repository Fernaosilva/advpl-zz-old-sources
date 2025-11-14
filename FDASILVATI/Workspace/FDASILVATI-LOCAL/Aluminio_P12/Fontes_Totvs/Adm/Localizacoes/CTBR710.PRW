#Include "ctbr710.ch"
#Include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ Ctr710Sx1³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 17.12.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±                   	
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr710()

Private cProg     := "CTBR710"
Private cPerg     := "CTR710"
Private aEstru    := {}
Private aItens    := {}                                                                                                                

Private aCabec    := {}
Private aCtbMoeda := {}
Private aSetOfBook:= {}
Private oReport
Private oSection1
Private oSection2
Private cRetSX5SL := ""

//Cria Perguntas caso não exista
CtAjustSx1( cPerg )

//verifica se relatorios personalizaveis esta disponivel
If TRepInUse()
	Pergunte(cPerg,.T.)
	oReport:=ReportDef()
	oReport:PrintDialog()
Else
	MSGAlert(STR0054)
EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ ReportDef³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 18.12.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ReportDef()

Local aOrd    := {STR0001,STR0002,STR0003}//"Padrao"###"Crescente"###"Decrescente"
Local cTitulo := STR0004//"DEMONSTRATIVO GERENCIAL MODELO 2"
Local cDescri := STR0005+Chr(10)+Chr(13)+STR0006//"Este programa ira imprimir o Demonstrativo Gerencial Modelo 2"##"Será impresso de acordo com os parametros solicitados pelo usuario."
Local bReport := { |oReport|	ReportPrint( oReport ) }

Local aSetOfBook:= CTBSetOf(mv_par05)

If ValType(mv_par16)=="N" .And. (mv_par16 == 1)
	cTitulo := CTBNomeVis( aSetOfBook[5] )
EndIf

oReport  := TReport():New(cProg, cTitulo, cPerg , bReport, cDescri,.T.,,.F.)
oReport:ParamReadOnly()
oSection1:= TRSection():New(oReport  ,STR0053,{"",""},aOrd)
oSection2:= TRSection():New(oReport  ,STR0052,{"",""},aOrd)

oSection1:SetPageBreak(.F.)
oSection1:SetLineBreak(.F.)
oSection1:SetHeaderPage(.F.)
oSection1:SetTotalInLine(.F.)
oSection1:SetHeaderSection(.F.)

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ ReportDef³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 18.12.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ReportPrint(oReport)

Local x         := 1 
Local y         := 1 
Local nTot      := 0
Local nOrdRpt   := 0
Local nPosCbc   := 0
Local cValCtb   := ""
//Local lTotLin   := mv_par15 == 1
Local lSldZro   := mv_par09 == 1 
Local nCols   := 0           
Local cTipoAnt		:= "" 
Local lPula			:= mv_par13 == 1 
oReport:SetPageNumber(mv_par11)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define tamanho da fonte de acordo com a quantidade de colunas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:nFontBody := 4

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza validações dos parametros preenchidos e Cria TRB     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !VldPerg()
	Return(.F.)
EndIf
                             
m_pag := mv_par11
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registros do arquivo temporário num array              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aItens  := CriarArray()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria seção, cabeçalho 										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if mv_par15 == 1 
	Aadd( aCabec ,STR0043)
End if 
Aadd( aCabec ,STR0044)
Aadd( aCabec ,STR0045)
Aadd( aCabec ,STR0046)
Aadd( aCabec ,STR0047)
Aadd( aCabec ,STR0048)
Aadd( aCabec ,STR0049)
Aadd( aCabec ,STR0050)
Aadd( aCabec ,STR0051)

if mv_par15 == 1    
	nCols := 2
else          
	nCols := 1
Endif 

If Len(aCabec) > 0
	For x:=1 To Len(aCabec)      
		if x <= nCols
			TRCell():New(oSection1,aCabec[x],"",Ctr710Qbr(aCabec[x],17,3,.T.),/*"@E 999,999,999.99"*/,,,,"CENTER",,"LEFT",,,.T.,CLR_WHITE,CLR_BLACK)
			TRCell():New(oSection2,aCabec[x],"",Ctr710Qbr(aCabec[x],17,3,.T.),/*"@E 999,999,999.99"*/,,,,"CENTER",,"LEFT",,,.T.,CLR_WHITE,CLR_BLACK)
		else
			TRCell():New(oSection1,aCabec[x],"",Ctr710Qbr(aCabec[x],17,3,.T.),/*"@E 999,999,999.99"*/,,,,"CENTER",,"RIGHT",,,.T.,CLR_WHITE,CLR_BLACK)
			TRCell():New(oSection2,aCabec[x],"",Ctr710Qbr(aCabec[x],17,3,.T.),/*"@E 999,999,999.99"*/,,,,"CENTER",,"RIGHT",,,.T.,CLR_WHITE,CLR_BLACK)
		Endif

	Next x
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena registros conforme definição do parametro do TReport  ³
//³ 1=Padrão, 2=Crescente, 3=Decrescente                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOrdRpt := oSection1:GetOrder()
Do Case
	Case nOrdRpt == 2
		aSort(aItens,,,{|x,y| x[1] < y[1]})
	Case nOrdRpt == 3
		aSort(aItens,,,{|x,y| x[1] > y[1]})
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa impressão                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(Len(aItens))
oSection1:Init()
oSection2:Init()

//Retirar Negrito
oSection1:oReport:lBold     := .F. 
oSection1:oReport:oFontBody := TFont():New(oSection1:oReport:cFontBody,0,(oSection2:oReport:nFontBody+2)*(-1),,oSection1:oReport:lBold,,,,oSection1:oReport:lItalic,oSection1:oReport:lUnderline)
oSection1:PrintLine()

//Deixar Negrito
oSection2:oReport:lBold     := .T.
oSection2:oReport:oFontBody := TFont():New(oSection2:oReport:cFontBody,0,(oSection2:oReport:nFontBody+2)*(-1),,oSection2:oReport:lBold,,,,oSection2:oReport:lItalic,oSection2:oReport:lUnderline)
oSection2:PrintLine()

 if mv_par15 == 1    
	nCols := 9
else          
	nCols := 8
Endif 
	  

For x:=1 To Len(aItens)
	If oReport:Cancel()
		x:=Len(aItens)
	EndIf
If lPula .And. (cTipoAnt == "1" .Or. (aItens[x][6] == "1" .And. cTipoAnt == "2"))
	oReport:SkipLine()
EndIf	                       

 	For y:=1 To nCols
		If (mv_par15 == 1 .and.  y == 1)
			//Imprime com negrito desativado			
			oSection1:Cell(oSection1:aCell[y]:cName):SetAlign("LEFT")  
			oSection1:Cell(oSection1:aCell[y]:cName):SetValue(aItens[x][y])
		ElseIf (mv_par15 == 2 .and.  y == 1) .or.(mv_par15 == 1 .and.  y == 2)
			oSection1:Cell(oSection1:aCell[y]:cName):SetAlign("LEFT")  
			oSection1:Cell(oSection1:aCell[y]:cName):SetValue(aItens[x][5])			
		Else
			//Imprime com negrito desativado
			nPosCbc := aScan(aEstru,{|x| Upper(Alltrim(x[1])) == Upper(AllTrim(oSection1:aCell[y]:cName))})
			if  aItens[x][9]  == y - (ncols - 7)
				If nPosCbc > 0
					cValCtb:=ValorCTB(aItens[x][4],,,14,02,.T.,"@E 99,999,999,999.99",aEstru[nPosCbc][4],,,,,,lSldZro,.F.)									
				Else
					cValCtb:=ValorCTB(aItens[x][4],,,14,02,.T.,"@E 99,999,999,999.99","1",,,,,,lSldZro,.F.)					
				EndIf         
			else          
				cValCtb:=ValorCTB(0,,,14,02,.T.,"@E 99,999,999,999.99","1",,,,,,lSldZro,.F.)					
			EndIf         				
			oSection1:Cell(oSection1:aCell[y]:cName):SetAlign("RIGHT") 
			oSection1:Cell(oSection1:aCell[y]:cName):SetValue(cValCtb)
		EndIf
	Next y
	oSection1:PrintLine()	
	cTipoAnt := aItens[x][6]
	oReport:IncMeter()
Next x

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza seção de impressão                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Finish()
oSection2:Finish()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime mensagem caso não tenha registros a serem impressos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aItens) == 0
	oReport:PrintText(STR0009)//"Nao ha dados a serem exibidos"
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fTrataSlds³ Autor³ Felipe Aurelio de Melo³ Data ³ 14.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tratamento do retorno do parametro                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR560R4                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


Static Function fTrataSlds()

Local cRet := ""

If mv_par11 = 1
	cRet := mv_par12
Else
	cRet := mv_par14
EndIf

Return(cRet)
/*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ Ctr710Sx1³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 17.12.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                                                      ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CriarArray()

Local x       := 0
Local y       := 0
Local aRegs   := {}
Local aDtPer  := {}
Local lStsPrt := .T.
Local lPGSint := .T.
Local lImpMov := .T.
Local lSldZro := mv_par12 == 1 
Local cSBook  := mv_par05
Local cMoeda  := mv_par06
Local cDscMd := IIf( Empty(mv_par10),mv_par06,mv_par10)
Local dDtIni  := StoD("")
Local dDtFim  := StoD("")
Local dDtLPs  := mv_par08
Local lPAntLP := mv_par07 == 1
Local lMovPer := .F.
Local lConSld := mv_par11 == 1
Local cSaldos := mv_par14
Local lAbs       := .F.
Local lTdsRgs    := .T.
Local aRetOrig   := {}	
Local nTmArray   := 0

//Deve usar calendario
dbSelectArea("CTG")
CTG->(DbSetOrder(1))
If CTG->(DbSeek(xFilial("CTG")+mv_par01))
	While CTG->(!Eof() .And. xFilial("CTG")+mv_par01 = CTG_FILIAL+CTG_CALEND)
		aAdd(aDtPer,{CTG->CTG_DTINI,CTG->CTG_DTFIM})
		CTG->(DbSkip())
	End
EndIf


//Ordenação crescente por padrão
aSort(aDtPer,,,{|x,y| x[1] < y[1]})      	

aCTSArea := CTS->(GetArea())
CTS->(DbSetOrder(2))
CTS->(DbSeek(xFilial("CTS")+aSetOfBook[5]+Replicate("Z",TamSx3("CTS_CONTAG")[1]),.T.))
If CTS->CTS_CODPLA != cSBook
	CTS->(DbSkip(-1))
EndIf
dbSelectArea("CTS")
DBGOTOP () 
While (CTS->(!Eof() )) .AND. (CTS->CTS_CONTAG <= MV_PAR04)  
	nTmArray++
	CTS->(DbSkip())
End
CTS->(RestArea(aCTSArea))


//Executa função conforme parametros
	aRegs := GetSldPlGer( cSBook , aDtPer[1][1] , aDtPer[12][2] , cMoeda ,  , lAbs, lTdsRgs,;
	cSaldos, lImpMov, "", lPAntLP, dDtLPs, lSldZro, cDscMd, .F., lPGSint, lConSld,mv_par03,mv_par04)	                                                                                     

Return(aRegs)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ VldPerg  ³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 18.12.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum                                                      ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum                               	                   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldPerg()

Local x    :=  0
Local lRet := .T.

//Valida todos os parâmetros
For x:=1 To 16
	lRet := PrmCtbr710(StrZero(x,2),.T.)
	If !lRet
		x := 16
	EndIf
Next x


// Define nome do relatorio conforme cadastro do livros
If lRet
	oReport:SetTitle(aSetOfBook[10])
	If (mv_par16 == 1)
		oReport:SetTitle( CTBNomeVis( aSetOfBook[5] ) )
	EndIf
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ Ctr710Qbr³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 17.12.08 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Quebrar uma string em partes definidas via parametro        ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ cRet                                                        ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ cStr = String que será quebrada com Chr(13)+Chr(10)         ³±
±±³Parametros³ nTam = Definição do tamanho da string por quebra            ³±
±±³Parametros³ nTol = Tolerancia para quebrar string quando achar espaço   ³±
±±³Parametros³ lSpc = Quebrar string quando achar espaço                   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Ctr710Qbr(cStr,nTam,nTol,lSpc)

Local x      :=  0
Local nCnt   :=  0
Local cRet   := ""
Default cStr := ""
Default nTol :=  0
Default lSpc := .F.
Default nTam := Len(AllTrim(cStr))/2

cStr := AllTrim(cStr)

For x:=1 To Len(cStr)
	nCnt ++
	cRet += SubStr(cStr,x,1)
	Do Case
		Case  lSpc .And. nTol  = 0
				//Quebrar quando achar espeço só 
				//funcionará quando informado tolerancia

		Case  lSpc .And. nTol != 0
				If nCnt >= nTam-nTol .And. nCnt <= nTam+nTol .And. SubStr(cStr,x,1) = " "
					nCnt := 0
					cRet += Chr(13)+Chr(10)
				ElseIf nTam+nTol = nCnt
					nCnt := 0
					cRet += Chr(13)+Chr(10)
				EndIf

		Case !lSpc .And. nCnt = nTam
				nCnt := 0
				cRet += Chr(13)+Chr(10)
	EndCase
Next x

Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³PrmCtbr710³ Autor ³ Felipe Aurélio de Melo ³ Data ³ 08.01.09 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Validar todos os parametros preenchidos                     ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ cRet:= .T. ou .F.                                           ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ cNumPar = Numero do parametro que foi preenchido            ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PrmCtbr710(cNumPar,lUltmVld)

Local lRet       := .T.
Local aTexto1    := {}
Local aTexto2    := {}
Default lUltmVld := .F.

// verifica existencia da consulta padrao SX5SL
If lRet .And. SXB->(!DbSeek("SX5SL"))
	aTexto1 := {}
	aTexto2 := {}
	Aadd( aTexto1,{STR0011,;//"A consulta padrão SX5SL está ausente e  "
	               STR0022})//"ela se faz necessário neste relatório.  "
	Aadd( aTexto2,{STR0025,;//"Executar a rotina UPDCTB com data igual "
	               STR0037,;//"ou superior ha 25/12/2008 para criar a  "
	               STR0018})//"consulta padrão em questão.             "
	ShowHelpDlg(STR0032,aTexto1[1],5,aTexto2[1],5)//"INCOMPATIVEL"
	lRet := .F.
EndIf

Do Case
//----------------------------------------------------------
	Case cNumPar == "01"
		//Validar se existe exercicio contábil informado
		CTG->(DbSetOrder(1))
		If !Empty(mv_par01) .And. CTG->(!DbSeek(xFilial("CTG")+mv_par01))
			aTexto1 := {}
			aTexto2 := {}
			Aadd( aTexto1,{STR0033,;//"O exercício contábil escolhido não      "
			               STR0027})//"existe no cadastro.                     "
			Aadd( aTexto2,{STR0031,;//"Favor verificar o cadastro do mesmo ou  "
			               STR0023,;//"escolher outro calendário mas que seja  "
			               STR0042})//"válido.                                 "
			ShowHelpDlg(STR0032,aTexto1[1],5,aTexto2[1],5)//"INCOMPATIVEL"
			lRet := .F.
		EndIf		
//----------------------------------------------------------
	Case cNumPar == "02"
//----------------------------------------------------------
	Case cNumPar == "03"
//----------------------------------------------------------
	Case cNumPar == "04"		
//----------------------------------------------------------
	Case cNumPar == "05"
		//faz a validacao do livro
		lRet := VdSetOfBook(mv_par05,.T.)
		If lRet
			aSetOfBook:= CTBSetOf(mv_par05)
			If !Empty(mv_par06)
				aCtbMoeda := CtbMoeda(mv_par06, aSetOfBook[9])
				If Empty(aCtbMoeda[1])
					Help(" ",1,"NOMOEDA")
					lRet := .F.
				Endif
			EndIf
		EndIf	
//----------------------------------------------------------
	Case cNumPar == "06"
		CTO->(DbSetOrder(1))
		If CTO->(DbSeek(xFilial("CTO")+mv_par06))
			If Len(aSetOfBook) > 0 .And. !Empty(mv_par06)
				aCtbMoeda := CtbMoeda(mv_par06, aSetOfBook[9])
				If Empty(aCtbMoeda[1])
					Help(" ",1,"NOMOEDA")
					lRet := .F.
				Endif
			Else
				If Empty(mv_par06)
					Help(" ",1,"NOMOEDA")
					lRet := .F.
				EndIf
			EndIf
		Else
			Help(" ",1,"NOMOEDA")
			lRet := .F.
		EndIf

//----------------------------------------------------------
	Case cNumPar == "07"
//----------------------------------------------------------
	Case cNumPar == "08"
//----------------------------------------------------------
	Case cNumPar == "09"
//----------------------------------------------------------
	Case cNumPar == "10"
		//Verificar se moeda existe
		CTO->(DbSetOrder(1))
		If !Empty(mv_par10) .And. CTO->(!DbSeek(xFilial("CTO")+mv_par10))
			Help(" ",1,"NOMOEDA")
			lRet := .F.
		EndIf

//----------------------------------------------------------
	Case cNumPar == "11"
//----------------------------------------------------------
	Case cNumPar == "12"
//----------------------------------------------------------
	Case cNumPar == "13"
//----------------------------------------------------------
	Case cNumPar == "14"
//----------------------------------------------------------
	Case cNumPar == "15"
//----------------------------------------------------------
	Case cNumPar == "16"

EndCase

Return(lRet)