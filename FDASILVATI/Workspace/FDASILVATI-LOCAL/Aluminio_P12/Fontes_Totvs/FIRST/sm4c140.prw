#INCLUDE "sm4c140.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm4c140  ³ Autor ³ Wellington A Santos   ³ Data ³23/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Curva ABC por fornecedor                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function sm4c140()

Local aPerg := {;
{"m4c140","01","De Emissao         ?","¨De Emision        ?","From Issue         ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/09","","","","","","","","","","","","","","","","","","","","",""},;
{"m4c140","02","Ate Emissao        ?","¨A Emision         ?","To Issue           ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/09","","","","","","","","","","","","","","","","","","","","",""},;
{"m4c140","03","Do Fornecedor      ?","¨De Fornecedor     ?","From Supplier      ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
{"m4c140","04","Ate o Fornecedor   ?","¨A Fornecedor      ?","To Supplier        ?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"};
}


CreateSX1(aPerg)

Pergunte("m4c140",.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("m4c140")
	oReport:PrintDialog()
Else
	SetPrint("sm4c140",STR0001,"m4c140",110,.F.,.T.)
	
	SetDefault()
	
	RptStatus({|lEnd| C140IMP(@lEnd,1)},STR0001) //' Curva ABC '
	
	EndPrint()
EndIf
                 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  04/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1

oReport:= TReport():New("sm4c140",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Curva ABC por fornecedor"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Curva ABC por fornecedor             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0001,{"SA1"},)//"Curva ABC por fornecedor"
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cCodFornec"   ,"SF1",STR0004       ,"!@"                     ,6      ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cNomFornec"   ,"SF1",STR0005       ,"!@"                     ,100    ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cValor"       ,"SF1",STR0006       ,"@E 99,999,999,999.99"   ,17     ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cPercent"     ,"SF1",STR0007       ,"@E 999.99"              ,6      ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

oSection1:SetTotalText(STR0003)
TRFunction():New(oSection1:Cell("cValor")	    ,/* cID */,"SUM",,"","@E 99,999,999,999.99",/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  04/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)       
Local nValor     := 0
Local nSaldo     := 0
Local nTotFat    := 0
Local nTotQtd    := 0
Local nCount     := 0                                  
Local aTotFor    := {}
Local lImprime   := .F.

cAliasRel := "SF1"
DbSelectArea("SA1")

dbSelectArea(cAliasRel)
(cAliasRel)->( dbSetOrder(1) )

cFilter := 	' F1_FILIAL == "' + xFilial("SF1") + '" .And. '+;
            ' DtoS(F1_EMISSAO) >= "' + Dtos(mv_par01) + '" .And. Dtos(F1_EMISSAO) <= "' + Dtos(mv_par02) + '" .And. '+;
            ' F1_PESSOA  >= "' + mv_par03 + '" .And. F1_PESSOA  <= "' + mv_par04 + '" .And. '+;
            ' F1_STATUS  <> "2" .And. F1_BASEDUP > 0  '

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )


Do While (cAliasRel)-> ( !Eof() )
	
	SA1->( DbSeek(xFilial("SA1")+SF1->F1_PESSOA) )
	lImprime := IIf(!Empty(oReport:Section(1):GetADVPLExp('SA1')),&("SA1->(" + oReport:Section(1):GetADVPLExp('SA1') + ")"),.T.)
	
	If lImprime
	   	nTotFat += SF1->F1_VALBRUT
	
		nPosProd := Ascan( aTotFor, { |x| x[1] == SF1->F1_PESSOA } )
		If nPosProd == 0
			Aadd( aTotFor, { SF1->F1_PESSOA, SF1->F1_VALBRUT, 0 ,Posicione("SA1",1,SF1->F1_PESSOA,"A1_NOME")} )
		Else
			aTotFor[nPosProd,2] += SF1->F1_VALBRUT
		EndIf
	EndIf
	
	(cAliasRel)->( DbSkip() )

EndDo

For nCount := 1 To Len(aTotFor)
	aTotFor[nCount,3] := ( aTotFor[nCount,2] / nTotFat ) * 100
Next nCount

ASort(aTotFor,,,{|x,y| x[3]> y[3]})

oSec1:aTable[1] := "" //Limpa o Alias da secao para imprimir os dados quando houver um filtro

oSec1:Init()
For nCount := 1 To Len(aTotFor)
	
	TRPosition():New(oReport:Section(1),"SA1",1,{|| xFilial( "SA1" )+aTotFor[nCount,1]})
	
	oSec1:Cell("cCodFornec"):SetValue(aTotFor[nCount,1])
	oSec1:Cell("cNomFornec"):SetValue(aTotFor[nCount,4])
	oSec1:Cell("cValor"):SetValue(aTotFor[nCount,2])
	oSec1:Cell("cPercent"):SetValue(aTotFor[nCount,3])
	
	oSec1:PrintLine()
	
Next nCount
oSec1:Finish()

(cAliasRel)->( DbClearFilter() )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm4c140  ³ Autor ³ Wellington A Santos   ³ Data ³23/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Curva ABC                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C140IMP(lEnd)

Local nLin      := 80             
Local nValor    := 0
Local nSaldo    := 0
Local nTotFat   := 0
Local nTotQtd   := 0
Local nCount    := 0                                  
Local aTotFor  := {}

cAliasRel := "SF1"
DbSelectArea("SA1")

dbSelectArea(cAliasRel)
(cAliasRel)->( dbSetOrder(1) )

cFilter := 	" F1_FILIAL == '" + xFilial("SF1") + "' .And. "
cFilter +=  " DtoS(F1_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(F1_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
cFilter +=  " F1_PESSOA  >= '" + mv_par03 + "' .And. F1_PESSOA  <= '" + mv_par04 + "' .And. "
cFilter +=  " F1_STATUS  <> '2' .And. F1_BASEDUP > 0  "

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )


Do While (cAliasRel)-> ( !Eof() ) .And. !lEnd

   nTotFat += SF1->F1_VALBRUT

	nPosProd := Ascan( aTotFor, { |x| x[1] == SF1->F1_PESSOA } )
	If nPosProd == 0
		Aadd( aTotFor, { SF1->F1_PESSOA, SF1->F1_VALBRUT, 0 ,Substr(Posicione("SA1",1,SF1->F1_PESSOA,"A1_NOME"),1,75)} )
	Else
		aTotFor[nPosProd,2] += SF1->F1_VALBRUT
	EndIf
	(cAliasRel)->( DbSkip() )

EndDo

For nCount := 1 To Len(aTotFor)
	aTotFor[nCount,3] := ( aTotFor[nCount,2] / nTotFat ) * 100
Next nCount

ASort(aTotFor,,,{|x,y| x[3]> y[3]})

For nCount := 1 To Len(aTotFor)
	If nLin > 60
		nLin := Cabec(,STR0002,,"sm4c140")+1
	EndIf
	//Fornecedor     Nome                                                   Valor      %          
	//XXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99,999,999,999.99  99,99
	//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20
	@ nLin,001 PSay aTotFor[nCount,1]
	@ nLin,016 PSay aTotFor[nCount,4]
	@ nLin,092 Psay Transform(aTotFor[nCount,2],"@E 99,999,999,999.99")
	@ nLin,110 PSay Transform(aTotFor[nCount,3],"@E 999.99")

	nLin++
Next nCount

@ nLin,000 Psay __PrtThinLine() 
nLin++
@ nLin,077 PSay STR0003 // "Total....."
@ nLin,092 PSay Transform(nTotFat,"@E 99,999,999,999.99")

Roda()

(cAliasRel)->( DbClearFilter() )
Return