#include "Protheus.ch"
#include "Ofior230.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ OFIOR230 ³ Autor ³ Eveli Morasco         ³ Data ³ 01/03/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posicao dos Estoques                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Pim.³09/12/97³09827A³Ajuste da descricao p/ 30 caracteres.     ³±±
±±³Fernando J. ³25/09/98³17720A³ Corre‡„o no Salto de Linhas.             ³±±
±±³Fernando J. ³02/12/98³18752A³A fun‡„o PesqPictQT foi substituida pela  ³±±
±±³            ³        ³      ³PesqPict.                                 ³±±
±±³Fernando J. ³21/12/98³18920A³Possibilitar filtragem pelo usuario.      ³±±
±±³Rodrigo Sart³08/02/99³META  ³Avaliacao da qtd empenhada prevista.      ³±±
±±³Cesar       ³30/03/99³XXXXXX³Manutencao na SetPrint()                  ³±±
±±³Patricia Sal³28/01/00³002121³Aumento da picture dos campos.            ³±±
±±³Jeremias    ³09.02.00³Melhor³Validacao da comparacao dos valores e da  ³±±
±±³            ³        ³      ³qtde quando do calculo do custo medio.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OFIOR230

Private cStr1   := ""
Private cStr2   := ""
Private aReturn := {OemToAnsi(STR0010), 1,OemToAnsi(STR0011), 2, 2, 1, "",1 }   //"Zebrado"###"Administracao"

If FindFunction("TRepInUse") .And. TRepInUse()
	oReport := ReportDef()
	Pergunte("OFR23A",.f.)
	oReport:PrintDialog()                  
Else
	OR230R3() // Executa versão anterior do fonte
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef³ Autor ³ ANDRE                 ³ Data ³ 23/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio usando o TReport                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Oficina                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport 
Local oSection1 
Local oCell
Local cTit1 := "" // cabecalho do relatorio treport
//STR0023 //Grp. Codigo do Item              Codigo Interno TP Descricao do Item       UM FL Arm   Saldo       Empenho Para     Estoque      Em estoque          Empenhado"

oReport   := TReport():New("OFIOR230",OemToAnsi(STR0024),"OFR23A",{|oReport| OR230Imp(oReport)})//Posicao dos Estoques

oSection1 := TRSection():New(oReport,OemToAnsi(STR0025),{""})			//Secao 1
TRCell():New(oSection1,"",,cTit1,"@!",200,,{|| substr(cStr1,1,200) } )

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OR230Imp ³ Autor ³ ANDRE                 ³ Data ³ 23/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a impressao do relatorio do TReport                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Oficina                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OR230Imp(oReport)
              
Local oSection1 := oReport:Section(1)
//Local oSection2 := oReport:Section(2)

#define DET_SIZE  14

#define DET_CODE   1
#define DET_TIPO   2
#define DET_GRUP   3
#define DET_DESC   4
#define DET_UM     5
#define DET_FL     6
#define DET_ALMX   7
#define DET_SALD   8
#define DET_EMPN   9
#define DET_DISP   10
#define DET_VEST   11
#define DET_VEMP   12
#define DET_KEYV   13
#define DET_CODITE 14

#define ACM_SIZE   6

#define ACM_CODE   1
#define ACM_SALD   2
#define ACM_EMPN   3
#define ACM_DISP   4
#define ACM_VEST   5
#define ACM_VEMP   6

Local aPrnDET   := nil,;
aTotUM    := nil,;
aTotORD   := nil

Local cLPrnCd   := ""

Local lPrintCAB := .F.,;
lPrintDET := .F.,;
lPrintTOT := .F.,;
lPrintOUT := .F.,;
lPrintLIN := .F.

Local nTotValEst:=0,;
nTotValEmp:=0,;
nTotValSal:=0,;
nTotValRPR:=0,;
nTotValRes:=0

Local nCol:=0

//Local cPicture  := PesqPict("SB2", If( (mv_par15 == 1),"B2_QATU","B2_QFIM" ),14 )
//Local cPicVal    := PesqPict("SB2","B2_VATU"+Str(mv_par16,1),15)
Local cPicture  := PesqPict("SB2", If( (mv_par15 == 1),"B2_QATU","B2_QFIM" ),12 )
Local cPicVal   := PesqPict("SB2","B2_VATU"+Str(mv_par16,1),13)

Private Li    := 80,;
M_Pag := 1

cCab01 := OemToAnsi(STR0014)        //"CODIGO          TP GRUP DESCRICAO                                UM FL ALM   SALDO       EMPENHO PARA     ESTOQUE      ___________V A L O R___________"
cCab02 := OemToAnsi(STR0015)        //"                                                                             EM ESTOQUE  REQ/PV/RESERVA   DISPONIVEL    EM ESTOQUE          EMPENHADO "
//  	                               123456789012345 12 1234 123456789012345678901 12 12 12 999,999,999.99 999,999,999.99 9999,999,999.99 9999,999,999.99 9999,999,999.99
//      	                           0         1         2         3         4         5         6         7         8         9        10        11        12        13
//          	                       0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012

cFileTRB := r260Select()
dbSelectArea( cFileTRB ) ; DbGoTop()

oReport:SetMeter(RecCount())
oSection1:Init(.f.)
//oSection2:Init(.f.)

nOrdem  := 2 
  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rafael Goncalves 03/12/2009³
//³FNC - 00000028628-2009     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cabecalho do relatorio qdo TReport
//1 linha
cStr1 :=  left(STR0027+space(4),4)+" "+left(STR0028+space(27),27)+" "+left(STR0029+space(14),14)+" "+left(STR0030+space(2),2)+" "+;
	left(STR0031+space(40),40)+" "+left(STR0032+space(2),2)+" " //"Grp. ## Codigo do Item ## "Codigo Interno ## TP"	Descricao do Item ## UM
oSection1:PrintLine() 
 //2 linha do cabecalho
cStr1 :=  left(STR0033+space(2),2)+" "+ left(STR0034+space(3),3)+"               "+right(space(12)+STR0035,12)+" "+ right(space(12)+STR0036,12)+" "+;
	 right(space(12)+STR0037,12)+" "+right(space(13)+STR0038,13)+" "+right(space(13)+STR0039,13) //FL ## Arm ## Saldo ## Empenho Para ## Estoque ## Em Estoque ## Empenhado
oSection1:PrintLine()  
cStr1 := Repl("-",100)
oSection1:PrintLine()
cStr1 := ""
oSection1:PrintLine()
 
While !Eof()
	
	If (LastKey() == 286) ; Exit ; EndIf
	
	If (aPrnDET == nil)
		
		aPrnDET := Array( DET_SIZE )
		
		aPrnDET[ DET_CODE  ] := FIELD->CODIGO
		aPrnDET[ DET_TIPO  ] := FIELD->TIPO
		aPrnDET[ DET_GRUP  ] := FIELD->GRUPO
		aPrnDET[ DET_CODITE] := FIELD->CODITE
		aPrnDET[ DET_DESC  ] := FIELD->DESCRI
		aPrnDET[ DET_UM    ] := FIELD->UM
		
		aPrnDET[ DET_FL   ] := ""
		aPrnDET[ DET_ALMX ] := ""
		aPrnDET[ DET_SALD ] := 0
		aPrnDET[ DET_EMPN ] := 0
		aPrnDET[ DET_DISP ] := 0
		aPrnDET[ DET_VEST ] := 0
		aPrnDET[ DET_VEMP ] := 0
		
		aPrnDET[ DET_KEYV ] := ""
	EndIf
	
	If (mv_par17 == 1) .And. (aTotUM == nil)
		aTotUM := { FIELD->UM,0,0,0,0,0 }
	EndIf
	
	If (((nOrdem == 2) .Or. (nOrdem == 4)) .And. (aTotORD == nil))
		aTotORD := { If( (nOrdem == 2),FIELD->TIPO,FIELD->GRUPO ),0,0,0,0,0 }
	EndIf
	
	Do Case
		Case (mv_par01 == 1)
			
			aPrnDET[ DET_FL   ] := FIELD->FILIAL
			aPrnDET[ DET_ALMX ] := FIELD->Local
			
		Case ((mv_par01 == 2) .And. (aPrnDET[ DET_KEYV ] == ""))
			
			aPrnDET[ DET_FL   ] := FIELD->FILIAL
			aPrnDET[ DET_ALMX ] := If( (aReturn[ 8 ] == 5),FIELD->Local,"**" )
			
		Case ((mv_par01 == 3) .And. (aPrnDET[ DET_KEYV ] == ""))
			
			aPrnDET[ DET_FL   ] := "**"
			aPrnDET[ DET_ALMX ] := If( (aReturn[ 8 ] == 5),FIELD->Local,"**" )
	EndCase
	
	If aPrnDET[ DET_KEYV ] == ""
		Do Case
			Case (mv_par01 == 1)
				If (aReturn[ 8 ] == 5)
					aPrnDET[ DET_KEYV ] := FIELD->Local+FIELD->CODIGO+FIELD->FILIAL
				Else
					aPrnDET[ DET_KEYV ] := FIELD->CODIGO+FIELD->FILIAL+FIELD->Local
				Endif
			Case (mv_par01 == 2)
				If (aReturn[ 8 ] == 5)
					aPrnDET[ DET_KEYV ] := FIELD->Local+FIELD->CODIGO+FIELD->FILIAL
				Else
					aPrnDET[ DET_KEYV ] := FIELD->CODIGO+FIELD->FILIAL
				Endif
			Case (mv_par01 == 3)
				If (aReturn[ 8 ] == 5)
					aPrnDET[ DET_KEYV ] := FIELD->Local+FIELD->CODIGO
				Else
					aPrnDET[ DET_KEYV ] := FIELD->CODIGO
				Endif
		EndCase
	EndIf
	
	aPrnDET[ DET_SALD ] += FIELD->QUANT
	aPrnDET[ DET_EMPN ] += FIELD->QUANTR
	aPrnDET[ DET_DISP ] += (FIELD->QUANT-FIELD->QUANTR)
	aPrnDET[ DET_VEST ] += FIELD->VALOR
	aPrnDET[ DET_VEMP ] += FIELD->VALORR
	
	If (mv_par17 == 1)
		
		aTotUM[ ACM_SALD ] += FIELD->QUANT
		aTotUM[ ACM_EMPN ] += FIELD->QUANTR
		aTotUM[ ACM_DISP ] += (FIELD->QUANT-FIELD->QUANTR)
		aTotUM[ ACM_VEST ] += FIELD->VALOR
		aTotUM[ ACM_VEMP ] += FIELD->VALORR
	EndIf
	
	If ((nOrdem == 2) .Or. (nOrdem == 4))
		
		aTotORD[ ACM_SALD ] += FIELD->QUANT
		aTotORD[ ACM_EMPN ] += FIELD->QUANTR
		aTotORD[ ACM_DISP ] += (FIELD->QUANT-FIELD->QUANTR)
		aTotORD[ ACM_VEST ] += FIELD->VALOR
		aTotORD[ ACM_VEMP ] += FIELD->VALORR
	EndIf
	
	DbSkip()
	
	Do Case
		Case (mv_par01 == 1)
			If (aReturn[ 8 ] == 5)
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->Local+FIELD->CODIGO+FIELD->FILIAL)
			Else
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->CODIGO+FIELD->FILIAL+FIELD->Local)
			Endif
		Case (mv_par01 == 2)
			If (aReturn[ 8 ] == 5)
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->Local+FIELD->CODIGO+FIELD->FILIAL)
			Else
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->CODIGO+FIELD->FILIAL)
			Endif
		Case (mv_par01 == 3)
			If (aReturn[ 8 ] == 5)
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->Local+FIELD->CODIGO)
			Else
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->CODIGO)
			Endif
	EndCase
	
	Do Case
		Case ((mv_par17 == 1) .And. ;
			!(aTotUM[ ACM_CODE ] == FIELD->UM))
			
			lPrintTOT := .T.
		Case (( (nOrdem == 2) .Or. (nOrdem == 4) ) .And. ;
			!(aTotORD[ ACM_CODE ] == If( (nOrdem == 2),FIELD->TIPO,FIELD->GRUPO )))
			
			lPrintTOT := .T.
	EndCase
	
	If lPrintDET .Or. lPrintTOT
		
		Do Case
			Case !(aPrnDET[ DET_CODE ] == cLPrnCd)
				cLPrnCd := aPrnDET[ DET_CODE ] ; lPrintCAB := .T.
		EndCase
		
		If lPrintCAB .Or. lPrintOUT
			cStr1 := aPrnDET[ DET_GRUP   ]+" "+aPrnDET[ DET_CODITE ]+" "+Substr(aPrnDET[ DET_CODE ],5)+"    "+;
						aPrnDET[ DET_TIPO ]+" "+aPrnDET[ DET_DESC ]+" "+aPrnDET[ DET_UM   ]

			oSection1:PrintLine()
			
			lPrintCAB := .F. ; lPrintOUT := .F. ; nCol:=pCol()
		EndIf
	  
		cStr1 := aPrnDET[ DET_FL   ]+"  "+aPrnDET[ DET_ALMX ]+space(15)+Transform(aPrnDET[ DET_SALD ],cPicture)+" "+;
					Transform(aPrnDET[ DET_EMPN ],cPicture)+" "+Transform(aPrnDET[ DET_DISP ],cPicture)+" "+;
					Transform(aPrnDET[ DET_VEST ],cPicVal)+" "+Transform(aPrnDET[ DET_VEMP ],cPicVal)

		oSection1:PrintLine()
	
		nTotValSal+=aPrnDET[ DET_SALD ]
		nTotValRpr+=aPrnDET[ DET_EMPN ]
		nTotValRes+=aPrnDET[ DET_DISP ]
		nTotValEst+=aPrnDET[ DET_VEST ]
		nTotValEmp+=aPrnDET[ DET_VEMP ]
		
		aPrnDET := nil ; Li++
		
		If (((nOrdem == 2) .Or. (nOrdem == 4)) .And. ;
			!(aTotORD[ ACM_CODE ] == If( (nOrdem == 2),FIELD->TIPO,FIELD->GRUPO )))

			cStr1 := Repl("-",100)
			oSection1:PrintLine()

			cStr1 := left(Alltrim(OemToAnsi(STR0016))+If( (nOrdem == 2),OemToAnsi(STR0017),OemToAnsi(STR0018))+space(18),18)+" "+aTotORD[ ACM_CODE ]   //"Total do "###"Tipo"###"Grupo"
         cStr1 += Transform(aTotORD[ ACM_SALD ],cPicture)+" "+Transform(aTotORD[ ACM_EMPN ],cPicture)+" "+;
                  Transform(aTotORD[ ACM_DISP ],cPicture)+" "+Transform(aTotORD[ ACM_VEST ],cPicVal)+" "+;
                  Transform(aTotORD[ ACM_VEMP ],cPicVal)
			oSection1:PrintLine()
			oReport:SkipLine(2)
			
			aTotORD   := nil ; lPrintLIN := .T.
			lPrintTOT := .F. ; lPrintOUT := .T.
		EndIf
		
		If ((mv_par17 == 1) .And. ;
			!(aTotUM[ ACM_CODE ] == FIELD->UM))

			cStr1 := OemToAnsi(STR0019)+aTotUM[ ACM_CODE ]   //"Total Unidade Medida : "
         cStr1 += Transform(aTotUM[ ACM_SALD ],cPicture)+Transform(aTotUM[ ACM_EMPN ],cPicture)+;
                  Transform(aTotUM[ ACM_DISP ],cPicture)+Transform(aTotUM[ ACM_VEST ],cPicVal)+;
                  Transform(aTotUM[ ACM_VEMP ],cPicVal)
			oSection1:PrintLine()
         oReport:SkipLine()

			aTotUM    := nil ; lPrintLIN := .T.
			lPrintTOT := .F. ; lPrintOUT := .T.
		EndIf
		
		If lPrintLIN
			Li++ ; lPrintLIN := .F.
		EndIf
	EndIf

	cStr1 := Repl("-",100)
	oSection1:PrintLine()

EndDo

If nTotValSal + nTotValRPR + nTotValRes + nTotValEst + nTotValEmp > 0
	cStr1 := left(alltrim(OemToAnsi(STR0020))+space(20),20)+" " // "Total Geral : "
   cStr1 += Transform(nTotValSal,cPicture)+" "+Transform(nTotValRPR,cPicture)+" "+;
            Transform(nTotValRes,cPicture)+" "+Transform(nTotValEst,cPicVal)+" "+;
            Transform(nTotValEmp,cPicVal)
	oSection1:PrintLine()
	oReport:SkipLine()
EndIf

oSection1:Finish()
//oSection2:Finish()

//DbSelectArea( cFileTRB )  ; DbCloseArea()
//FErase( cFileTRB+GetDBExtension() ) ; FErase( cFileTRB+OrdBagExt() )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OR230R3  ³ Autor ³ ANDRE                 ³ Data ³ 23/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Posicao dos estoques                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Oficina                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OR230R3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local Titulo   := STR0001 //"Relacao da Posicao do Estoque"
Local wnrel    := "OFIOR230"
Local cDesc1   := STR0002 //"Este relatorio emite a posicao dos saldos e empenhos de cada  produto"
Local cDesc2   := STR0003       //"em estoque. Ele tambem mostrara' o saldo disponivel ,ou seja ,o saldo"
Local cDesc3   := STR0004       //"subtraido dos empenhos."
Local cString  := "SB1"
Local aOrd     := {OemToAnsi(STR0005),OemToAnsi(STR0006),OemToAnsi(STR0007),OemToAnsi(STR0008),OemToAnsi(STR0009)}    //" Por Codigo         "###" Por Tipo           "###" Por Descricao     "###" Por Grupo        "###" Por Almoxarifado   "
Local lGo      := .F.
Local lEnd     := .F.
Local Tamanho  := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aReturn  := {OemToAnsi(STR0010), 1,OemToAnsi(STR0011), 2, 2, 1, "",1 }   //"Zebrado"###"Administracao"
PRIVATE nLastKey := 0 ,cPerg := "OFR23A"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                ³
//³ mv_par01     // Aglutina por: Almoxarifado / Filial / Empresa       ³
//³ mv_par02     // Filial de       *                                   ³
//³ mv_par03     // Filial ate      *                                   ³
//³ mv_par04     // almoxarifado de   *                                 ³
//³ mv_par05     // almoxarifado ate     *                              ³
//³ mv_par06     // codigo de       *                                   ³
//³ mv_par07      // codigo ate      *                                  ³
//³ mv_par08     // tipo de         *                                   ³
//³ mv_par09     // tipo ate        *                                   ³
//³ mv_par10     // grupo de        *                                   ³
//³ mv_par11     // grupo ate       *                                   ³
//³ mv_par12     // descricao de    *                                   ³
//³ mv_par13     // descricao ate   *                                   ³
//³ mv_par14     // imprime produtos: Todos /Positivos /Negativos       ³
//³ mv_par15     // Saldo a considerar : Atual / Fechamento / Movimento ³
//³ mv_par16     // Qual Moeda (1 a 5)                                  ³
//³ mv_par17     // Aglutina por UM ?(S)im (N)ao                        ³
//³ mv_par18     // Lista itens zerados ? (S)im (N)ao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)
If nLastKey = 27
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey = 27
	Set Filter to
	Return
Endif

mv_par16 := If( ((mv_par16 < 1) .Or. (mv_par16 > 5)),1,mv_par16 )
Tipo     := IIF(aReturn[4]==1,15,18)

If Type("NewHead")#"U"
	Titulo := (NewHead+" ("+AllTrim( aOrd[ aReturn[ 8 ] ] )+")")
Else
	Titulo += " ("+AllTrim( aOrd[ aReturn[ 8 ] ] )+")"
EndIf

cFileTRB := ""
RptStatus( { | lEnd | cFileTRB := r260Select( @lEnd ) },Titulo +": "+ STR0026 ) //Preparacao...

If !Empty( cFileTRB )
	RptStatus({|lEnd| R260Imprime( @lEnd,cFileTRB,Titulo,wNRel,Tamanho,Tipo,aReturn[ 8 ] )},titulo)
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R260SELECT³ Autor ³ Ben-Hur M. Castilho   ³ Data ³ 20/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preparacao do Arquivo de Trabalho p/ Relatorio             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OFIOR230                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function R260Select( lEnd )

Local cFileTRB := "",;
cIndxSB1 := "",;
cIndxKEY := "",;
aSizeQT  := TamSX3( "B2_QATU" ),;
aSizeVL  := TamSX3( "B2_VATU1"),;
aSaldo   := {},;
nQuant   := 0,;
nValor   := 0,;
nQuantR  := 0,;
nValorR  := 0

Local aCampos := { { "FILIAL","C",02,00 },;
{ "CODIGO","C",15,00 },;
{ "Local ","C",02,00 },;
{ "TIPO  ","C",02,00 },;
{ "GRUPO ","C",04,00 },;
{ "CODITE","C",27,00 },;
{ "DESCRI","C",40,00 },;
{ "UM    ","C",02,00 },;
{ "VALORR","N",aSizeVL[ 1 ]+1,aSizeVL[ 2 ] },;
{ "QUANTR","N",aSizeQT[ 1 ]+1,aSizeQT[ 2 ] },;
{ "VALOR ","N",aSizeVL[ 1 ]+1,aSizeVL[ 2 ] },;
{ "QUANT ","N",aSizeQT[ 1 ]+1,aSizeQT[ 2 ] } }

If (mv_par01 == 1)
	
	If (aReturn[ 8 ] == 5)
		cIndxKEY := "Local+"
	Else
		cIndxKEY := "FILIAL+"
	EndIf
	
	If (mv_par17 == 1)
		cIndxKEY += "UM+"
	EndIf
	
	Do Case
		Case (aReturn[ 8 ] == 1)
			cIndxKEY += "CODIGO+Local"
		Case (aReturn[ 8 ] == 2)
			cIndxKEY += "TIPO+CODIGO+Local"
		Case (aReturn[ 8 ] == 3)
			cIndxKEY += "DESCRI+CODIGO+Local"
		Case (aReturn[ 8 ] == 4)
			cIndxKEY += "GRUPO+CODIGO+Local"
		Case (aReturn[ 8 ] == 5)
			cIndxKEY += "CODIGO+FILIAL"
	EndCase
Else
	
	If (aReturn[ 8 ] == 5)
		cIndxKEY := "Local+"
	Else
		cIndxKEY := ""
	EndIf
	
	If (mv_par17 == 1)
		cIndxKEY += "UM+"
	EndIf
	
	Do Case
		Case (aReturn[ 8 ] == 1)
			cIndxKEY += "CODIGO+FILIAL+Local"
		Case (aReturn[ 8 ] == 2)
			cIndxKEY += "TIPO+CODIGO+FILIAL+Local"
		Case (aReturn[ 8 ] == 3)
			cIndxKEY += "DESCRI+CODIGO+FILIAL+Local"
		Case (aReturn[ 8 ] == 4)
			cIndxKEY += "GRUPO+CODIGO+FILIAL+Local"
		Case (aReturn[ 8 ] == 5)
			cIndxKEY += "CODIGO+FILIAL"
	EndCase
EndIf

cIndxSB1 := CriaTrab( nil,.F. )
While ((cFileTRB := CriaTrab( nil,.F. )) == cIndxSB1) ; EndDo

DbSelectArea( "SB1" )
IndRegua( "SB1",cIndxSB1,"B1_COD+B1_FILIAL",,,OemToAnsi(STR0012))   //"Selecionando Registros..."

DbSelectArea( 0 )
DbCreate( cFileTRB,aCampos )

DbUseArea( .F.,,cFileTRB,cFileTRB,.F.,.F. )
IndRegua( cFileTRB,cFileTRB,cIndxKEY,,,OemToAnsi(STR0013))   //"Organizando Arquivo..."

DbSelectArea( "SB2" )
DbGoTop()

If !(FindFunction("TRepInUse"))
   SetRegua( LastRec() )
Endif

While !Eof()
	
	If !(FindFunction("TRepInUse"))
		IncRegua()
	Endif	
	If (((SB2->B2_FILIAL >= MV_PAR02) .And. (SB2->B2_FILIAL <= MV_PAR03)) .And. ;
		((SB2->B2_Local  >= MV_PAR04) .And. (SB2->B2_Local  <= MV_PAR05)) .And. ;
		((SB2->B2_COD    >= MV_PAR06) .And. (SB2->B2_COD    <= MV_PAR07)))
		
		DbSelectArea( "SB1" )
		
		If ((DbSeek( SB2->B2_COD+SB2->B2_FILIAL,.F. ) .Or.  ;
			DbSeek( SB2->B2_COD,.F. ))               .And. ;
			(SB2->B2_COD == SB1->B1_COD))
			
			If (((SB1->B1_TIPO  >= MV_PAR08) .And. (SB1->B1_TIPO  <= MV_PAR09)) .And. ;
				((SB1->B1_GRUPO >= MV_PAR10) .And. (SB1->B1_GRUPO <= MV_PAR11)) .And. ;
				((SB1->B1_DESC  >= MV_PAR12) .And. (SB1->B1_DESC  <= MV_PAR13)) .And. ;
				((!Empty(aReturn[7]) .And. &(aReturn[7])).Or.Empty(aReturn[7])))
				
				Do Case
					Case (mv_par15 == 1)
						nQuant := SB2->B2_QATU
					Case (mv_par15 == 2)
						nQuant := SB2->B2_QFIM
					OtherWise
						nQuant := (aSaldo := CalcEst( SB2->B2_COD,SB2->B2_Local,dDataBase+1,SB2->B2_FILIAL ))[ 1 ]
				EndCase
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se devera ser impresso itens zerados                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea( "SB2" )
				If (mv_par18 == 2 ) .And. (nQuant = 0)
					dbSkip()
					Loop
				EndIf
				
				DbSelectArea( "SB1" )
				If ((mv_par14 == 1)                      .Or. ;
					((mv_par14 == 2) .And.(nQuant >= 0))  .Or. ;
					((mv_par14 == 3) .And.(nQuant < 0)))
					
					Do Case
						Case (mv_par15 == 1)
							nValor := SB2->(FieldGet( FieldPos( "B2_VATU"+Str( mv_par16,1 ) ) ))
						Case (mv_par15 == 2)
							nValor := SB2->(FieldGet( FieldPos( "B2_VFIM"+Str( mv_par16,1 ) ) ))
						OtherWise
							nValor := aSaldo[ 1+mv_par16 ]
					EndCase
					
					If QtdComp(nValor) < QtdComp(0)
						nValor := (SB2->(FieldGet( FieldPos( "B2_CM"+Str( mv_par16,1 ) ) ))*nQuant)
					EndIf
					
					nQuantR := SB2->B2_QEMP+AvalQtdPre("SB2",1)+SB2->B2_RESERVA+SB2->B2_QEMPSA
					nValorR := ((QtdComp(nValor)/QtdComp(nQuant))*QtdComp(nQuantR))
					
					DbSelectArea( cFileTRB )
					DbAppend()
					
					FIELD->FILIAL := SB2->B2_FILIAL
					FIELD->CODIGO := SB2->B2_COD
					FIELD->Local  := SB2->B2_Local
					FIELD->TIPO   := SB1->B1_TIPO
					FIELD->GRUPO  := SB1->B1_GRUPO
					FIELD->CODITE := SB1->B1_CODITE
					FIELD->DESCRI := SB1->B1_DESC
					FIELD->UM     := SB1->B1_UM
					FIELD->QUANTR := nQuantR
					FIELD->VALORR := nValorR
					FIELD->QUANT  := nQuant
					FIELD->VALOR  := nValor
					
					DbCommit() ; DbUnLock()
				EndIf
			EndIf
		EndIf
		
		DbSelectArea( "SB2" )
	EndIf
	
	DbSkip()
EndDo

DbSelectArea( "SB1" )
RetIndex( "SB1" )
Set Filter to
FErase( cIndxSB1+OrdBagExt() )

Return( cFileTRB )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R260IMPRIM³ Autor ³ Ben-Hur M. Castilho   ³ Data ³ 20/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preparacao do Arquivo de Trabalho p/ Relatorio             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OFIOR230                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function R260Imprime( lEnd,cFileTRB,cTitulo,wNRel,cTam,nTipo,nOrdem )

#define DET_SIZE  14

#define DET_CODE   1
#define DET_TIPO   2
#define DET_GRUP   3
#define DET_DESC   4
#define DET_UM     5
#define DET_FL     6
#define DET_ALMX   7
#define DET_SALD   8
#define DET_EMPN   9
#define DET_DISP   10
#define DET_VEST   11
#define DET_VEMP   12
#define DET_KEYV   13
#define DET_CODITE 14

#define ACM_SIZE   6

#define ACM_CODE   1
#define ACM_SALD   2
#define ACM_EMPN   3
#define ACM_DISP   4
#define ACM_VEST   5
#define ACM_VEMP   6

Local aPrnDET   := nil,;
aTotUM    := nil,;
aTotORD   := nil

Local cLPrnCd   := ""
Local lPrintCAB := .F.,;
lPrintDET := .F.,;
lPrintTOT := .F.,;
lPrintOUT := .F.,;
lPrintLIN := .F.

Local nTotValEst:=0,;
nTotValEmp:=0,;
nTotValSal:=0,;
nTotValRPR:=0,;
nTotValRes:=0

Local nCol:=0

//Local cPicture  := PesqPict("SB2", If( (mv_par15 == 1),"B2_QATU","B2_QFIM" ),14 )
//Local cPicVal    := PesqPict("SB2","B2_VATU"+Str(mv_par16,1),15)
Local cPicture  := PesqPict("SB2", If( (mv_par15 == 1),"B2_QATU","B2_QFIM" ),12 )
Local cPicVal    := PesqPict("SB2","B2_VATU"+Str(mv_par16,1),13)

Private Li    := 80,;
M_Pag := 1

cCab01 := OemToAnsi(STR0014)        //"CODIGO          TP GRUP DESCRICAO                                UM FL ALM   SALDO       EMPENHO PARA     ESTOQUE      ___________V A L O R___________"
cCab02 := OemToAnsi(STR0015)        //"                                                                             EM ESTOQUE  REQ/PV/RESERVA   DISPONIVEL    EM ESTOQUE          EMPENHADO "
//  	                               123456789012345 12 1234 123456789012345678901 12 12 12 999,999,999.99 999,999,999.99 9999,999,999.99 9999,999,999.99 9999,999,999.99
//      	                           0         1         2         3         4         5         6         7         8         9        10        11        12        13
//          	                       0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
DbSelectArea( cFileTRB ) ; DbGoTop()

While !Eof()
	
	If (LastKey() == 286) ; Exit ; EndIf
	
	If (aPrnDET == nil)
		
		aPrnDET := Array( DET_SIZE )
		
		aPrnDET[ DET_CODE  ] := FIELD->CODIGO
		aPrnDET[ DET_TIPO  ] := FIELD->TIPO
		aPrnDET[ DET_GRUP  ] := FIELD->GRUPO
		aPrnDET[ DET_CODITE] := FIELD->CODITE
		aPrnDET[ DET_DESC  ] := FIELD->DESCRI
		aPrnDET[ DET_UM    ] := FIELD->UM
		
		aPrnDET[ DET_FL   ] := ""
		aPrnDET[ DET_ALMX ] := ""
		aPrnDET[ DET_SALD ] := 0
		aPrnDET[ DET_EMPN ] := 0
		aPrnDET[ DET_DISP ] := 0
		aPrnDET[ DET_VEST ] := 0
		aPrnDET[ DET_VEMP ] := 0
		
		aPrnDET[ DET_KEYV ] := ""
	EndIf
	
	If (mv_par17 == 1) .And. (aTotUM == nil)
		
		aTotUM := { FIELD->UM,0,0,0,0,0 }
	EndIf
	
	If (((nOrdem == 2) .Or. (nOrdem == 4)) .And. (aTotORD == nil))
		
		aTotORD := { If( (nOrdem == 2),FIELD->TIPO,FIELD->GRUPO ),0,0,0,0,0 }
	EndIf
	
	Do Case
		Case (mv_par01 == 1)
			
			aPrnDET[ DET_FL   ] := FIELD->FILIAL
			aPrnDET[ DET_ALMX ] := FIELD->Local
			
		Case ((mv_par01 == 2) .And. (aPrnDET[ DET_KEYV ] == ""))
			
			aPrnDET[ DET_FL   ] := FIELD->FILIAL
			aPrnDET[ DET_ALMX ] := If( (aReturn[ 8 ] == 5),FIELD->Local,"**" )
			
		Case ((mv_par01 == 3) .And. (aPrnDET[ DET_KEYV ] == ""))
			
			aPrnDET[ DET_FL   ] := "**"
			aPrnDET[ DET_ALMX ] := If( (aReturn[ 8 ] == 5),FIELD->Local,"**" )
	EndCase
	
	If aPrnDET[ DET_KEYV ] == ""
		Do Case
			Case (mv_par01 == 1)
				If (aReturn[ 8 ] == 5)
					aPrnDET[ DET_KEYV ] := FIELD->Local+FIELD->CODIGO+FIELD->FILIAL
				Else
					aPrnDET[ DET_KEYV ] := FIELD->CODIGO+FIELD->FILIAL+FIELD->Local
				Endif
			Case (mv_par01 == 2)
				If (aReturn[ 8 ] == 5)
					aPrnDET[ DET_KEYV ] := FIELD->Local+FIELD->CODIGO+FIELD->FILIAL
				Else
					aPrnDET[ DET_KEYV ] := FIELD->CODIGO+FIELD->FILIAL
				Endif
			Case (mv_par01 == 3)
				If (aReturn[ 8 ] == 5)
					aPrnDET[ DET_KEYV ] := FIELD->Local+FIELD->CODIGO
				Else
					aPrnDET[ DET_KEYV ] := FIELD->CODIGO
				Endif
		EndCase
	EndIf
	
	aPrnDET[ DET_SALD ] += FIELD->QUANT
	aPrnDET[ DET_EMPN ] += FIELD->QUANTR
	aPrnDET[ DET_DISP ] += (FIELD->QUANT-FIELD->QUANTR)
	aPrnDET[ DET_VEST ] += FIELD->VALOR
	aPrnDET[ DET_VEMP ] += FIELD->VALORR
	
	If (mv_par17 == 1)
		
		aTotUM[ ACM_SALD ] += FIELD->QUANT
		aTotUM[ ACM_EMPN ] += FIELD->QUANTR
		aTotUM[ ACM_DISP ] += (FIELD->QUANT-FIELD->QUANTR)
		aTotUM[ ACM_VEST ] += FIELD->VALOR
		aTotUM[ ACM_VEMP ] += FIELD->VALORR
	EndIf
	
	If ((nOrdem == 2) .Or. (nOrdem == 4))
		
		aTotORD[ ACM_SALD ] += FIELD->QUANT
		aTotORD[ ACM_EMPN ] += FIELD->QUANTR
		aTotORD[ ACM_DISP ] += (FIELD->QUANT-FIELD->QUANTR)
		aTotORD[ ACM_VEST ] += FIELD->VALOR
		aTotORD[ ACM_VEMP ] += FIELD->VALORR
	EndIf
	
	DbSkip()
	
	Do Case
		Case (mv_par01 == 1)
			If (aReturn[ 8 ] == 5)
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->Local+FIELD->CODIGO+FIELD->FILIAL)
			Else
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->CODIGO+FIELD->FILIAL+FIELD->Local)
			Endif
		Case (mv_par01 == 2)
			If (aReturn[ 8 ] == 5)
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->Local+FIELD->CODIGO+FIELD->FILIAL)
			Else
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->CODIGO+FIELD->FILIAL)
			Endif
		Case (mv_par01 == 3)
			If (aReturn[ 8 ] == 5)
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->Local+FIELD->CODIGO)
			Else
				lPrintDET := !(aPrnDET[ DET_KEYV ] == FIELD->CODIGO)
			Endif
	EndCase
	
	Do Case
		Case ((mv_par17 == 1) .And. ;
			!(aTotUM[ ACM_CODE ] == FIELD->UM))
			
			lPrintTOT := .T.
		Case (( (nOrdem == 2) .Or. (nOrdem == 4) ) .And. ;
			!(aTotORD[ ACM_CODE ] == If( (nOrdem == 2),FIELD->TIPO,FIELD->GRUPO )))
			
			lPrintTOT := .T.
	EndCase
	
	If lPrintDET .Or. lPrintTOT
		
		If (Li > 58)
			
			Cabec( cTitulo,cCab01,cCab02,wNRel,cTam,nTipo )
		EndIf
		
		Do Case
			Case !(aPrnDET[ DET_CODE ] == cLPrnCd)
				
				cLPrnCd := aPrnDET[ DET_CODE ] ; lPrintCAB := .T.
		EndCase
		
		If lPrintCAB .Or. lPrintOUT
	       @ +li,000     PSAY "" 
           @ Li,pcol()   PSay aPrnDET[ DET_GRUP ]   
           @ Li,pcol()+1 PSay aPrnDET[ DET_CODITE ]   
           @ Li,pcol()+1 PSay Substr(aPrnDET[ DET_CODE ],5)
           @ Li,0049 PSay aPrnDET[ DET_TIPO ]
           @ Li,pcol()+1 PSay aPrnDET[ DET_DESC ]
           @ Li,pcol()+1 PSay aPrnDET[ DET_UM   ]
			
			lPrintCAB := .F. ; lPrintOUT := .F. ; nCol:=pCol()
		EndIf
	
		@ Li,nCol+1 PSay aPrnDET[ DET_FL   ]
		@ Li,pcol()+1 PSay aPrnDET[ DET_ALMX ]
		@ Li,pcol()+2 PSay aPrnDET[ DET_SALD ] Picture cPicture
		@ Li,pcol()+3 PSay aPrnDET[ DET_EMPN ] Picture cPicture
		@ Li,pcol()+1 PSay aPrnDET[ DET_DISP ] Picture cPicture
		@ Li,pcol()+1 PSay aPrnDET[ DET_VEST ] Picture cPicVal
		@ Li,pcol()+6 PSay aPrnDET[ DET_VEMP ] Picture cPicVal
		
		nTotValSal+=aPrnDET[ DET_SALD ]
		nTotValRpr+=aPrnDET[ DET_EMPN ]
		nTotValRes+=aPrnDET[ DET_DISP ]
		nTotValEst+=aPrnDET[ DET_VEST ]
		nTotValEmp+=aPrnDET[ DET_VEMP ]
		
		aPrnDET := nil ; Li++
		
		If (((nOrdem == 2) .Or. (nOrdem == 4)) .And. ;
			!(aTotORD[ ACM_CODE ] == If( (nOrdem == 2),FIELD->TIPO,FIELD->GRUPO )))
			
			Li++
			@ li, 000 psay " "
			@ Li,pcol()+1 PSay OemToAnsi(STR0016)+If( (nOrdem == 2),OemToAnsi(STR0017),OemToAnsi(STR0018))+" : "+aTotORD[ ACM_CODE ]   //"Total do "###"Tipo"###"Grupo"
			@ Li,pcol()+8 PSay aTotORD[ ACM_SALD ] Picture cPicture
			@ Li,pcol()+3 PSay aTotORD[ ACM_EMPN ] Picture cPicture
			@ Li,pcol()+1 PSay aTotORD[ ACM_DISP ] Picture cPicture
			@ Li,pcol()+1 PSay aTotORD[ ACM_VEST ] Picture cPicVal
			@ Li,pcol()+6 PSay aTotORD[ ACM_VEMP ] Picture cPicVal
			Li++
			
			aTotORD   := nil ; lPrintLIN := .T.
			lPrintTOT := .F. ; lPrintOUT := .T.
		EndIf
		
		If ((mv_par17 == 1) .And. ;
			!(aTotUM[ ACM_CODE ] == FIELD->UM))
			
			Li++
			@ li, 000 psay " "
			@ Li,pcol()+1 PSay OemToAnsi(STR0019)+aTotUM[ ACM_CODE ]   //"Total Unidade Medida : "
			@ Li,pcol()+8 PSay aTotUM[ ACM_SALD ] Picture cPicture
			@ Li,pcol()+3 PSay aTotUM[ ACM_EMPN ] Picture cPicture
			@ Li,pcol()+1 PSay aTotUM[ ACM_DISP ] Picture cPicture
			@ Li,pcol()+1 PSay aTotUM[ ACM_VEST ] Picture cPicVal
			@ Li,pcol()+6 PSay aTotUM[ ACM_VEMP ] Picture cPicVal
			
			Li++
			
			aTotUM    := nil ; lPrintLIN := .T.
			lPrintTOT := .F. ; lPrintOUT := .T.
		EndIf
		
		If lPrintLIN
			Li++ ; lPrintLIN := .F.
		EndIf
	EndIf
EndDo

If nTotValSal + nTotValRPR + nTotValRes + nTotValEst + nTotValEmp > 0
	If Li > 58
		Cabec(cTitulo,cCab01,cCab02,wnRel,cTam,nTipo)
	EndIf
	Li += If(mv_par17#1,1,0)
	@ Li,001 PSay OemToAnsi(STR0020) // "Total Geral : "
	@ Li,pCol()+10 PSay nTotValSal Picture cPicture
	@ Li,pCol()+3 PSay nTotValRPR Picture cPicture
	@ Li,pCol()+1 PSay nTotValRes Picture cPicture
	@ Li,pCol()+1 PSay nTotValEst Picture cPicVal
	@ Li,pCol()+6 PSay nTotValEmp Picture cPicVal
EndIf

If (LastKey() == 286)
	@ pRow()+1,00 PSay OemToAnsi(STR0021)     //"CANCELADO PELO OPERADOR."
Else
	Roda( LastRec(), OemToAnsi(STR0022),cTam )    //"Registro(s) processado(s)"
EndIf

SET DEVICE TO SCREEN

MS_FLUSH()

If (aReturn[ 5 ] == 1)
	SET PRINTER TO
	OurSpool( wNRel )
Endif

DbSelectArea( cFileTRB )  ; DbCloseArea()
FErase( cFileTRB+GetDBExtension() ) ; FErase( cFileTRB+OrdBagExt() )

DbSelectArea( "SB1" )

Return( nil )
