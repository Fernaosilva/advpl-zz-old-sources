
#define ANO_MES 		1				                   
#define TOT_EMPRESA 	2
#define TOT_USUARIO		3
#define TOT_RECEITA		4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR747    ºAutor  ³Paulo Carnelossi   º Data ³  11/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relacao de Perda de receita por usuario excluido    º±±
±±º          ³em determinado mes agrupado por plano de saude			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR747()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de Perda de Receita"
Local cDesc2 := "por usuario excluido em determinado mes agrupado por produto de saude."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "G"

PRIVATE cTitulo:= "Relatorio de Perda de Receita por Produto"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR741"
Private nomeprog:= "PLSR747" 
Private nLastKey:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:= ""
cabec2:= ""
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLR747"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR747Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR747Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 11/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Perda de Receita por Produto Mes a Mes ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR747Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR747Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo, nCtd, nX, nY
Local nPos, nPosTot, nCol, dDatIni, dDatFim 

LOCAL cSQL
Local cArqTrab  := CriaTrab(nil,.F.)
Local aSubTot, aTotGer, nTotGer := 0 

LOCAL cDbTipo  	:= AllTrim(TCGetDB())
Local nLin, lImprTit, nColTot
Local aTitLin :={"Empresa",      "Usuarios Excluidos", "Perda Receita" }
Local aPicLin :={"9999999",                 "9999999",    "9999999.99" }
Local cCodOpe  := mv_par01
Local cProd
Local lTitulo, cCodPro
Local aMeses   := { 'Jan','Fev','Mar','Abr','Mai','Jun','Jul','Ago','Set','Out','Nov','Dez'}                
Local nQtdMes, nAuxQtdMes
LOCAL nTotal := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relacao de Perda de Receita Ref. Exclusao de Usuario por Produto "
cTitulo +=  "   ===> Operadora : "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)

nTipo:=GetMv("MV_COMP")

cMesIni := mv_par04
cMesFim := mv_par05

nQtdMes := QtdMes(cMesIni, cMesFim)

If nQtdMes > 6
	MsgStop("Colocar periodo menor ou igual a 06 meses!")
	Return
EndIf
nColTot := 34 + (nQtdMes*15)

dbSelectArea("SE1")
dbSelectArea("BA1")
dbSelectArea("BA3")

Cabec1 := PadR("Produtos             Meses -->", 30)

FOR nCtd := 1 TO nQtdMes
 
   Cabec1 += " +"+PadC(aMeses[Val(Left(cMesIni,2))]+"/"+Right(cMesIni,2),12,"-")+"+" 
   dDatIni := CTOD("01/"+Left(cMesIni,2)+"/"+Right(cMesIni,2))
   cAnoMesBase := Left(DTOS(dDatIni-1),6)   // considerar titulo do mes anterior
   
	If Val(Left(cMesIni,2)) + 1 > 12
		cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
		nMesIni := 1
	Else
		cAno    := StrZero(Val(Right(cMesIni,4)),4)
		nMesIni := Val(Left(cMesIni,2)) + 1
	EndIf
	
	cMesIni := StrZero(nMesIni,2)+cAno
	
	dDatFim := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )

	cSQL := "SELECT BA3.BA3_TIPOUS, BA3.BA3_CODPLA, '"+Left(Dtos(dDatIni),6)+"' AS ANOMES, COUNT(BA3_CODPLA) AS TOTPLA, "
	cSQL += "SUM(E1_VALOR) AS TOTREC, COUNT(DISTINCT BA1.BA1_CODEMP) AS TOTEMP FROM "

	cSQL += RetSQLName("BA1")+" BA1, "+RetSQLName("BA3")+" BA3, "
	cSQL += RetSQLName("SE1")+" SE1 "
	
	//--relacionar usuario com familia
	cSQL += "WHERE "
	cSQL += "BA1.BA1_FILIAL = BA3.BA3_FILIAL AND "
	cSQL += "BA1.BA1_CODINT = BA3.BA3_CODINT AND "
	cSQL += "BA1.BA1_CODEMP = BA3.BA3_CODEMP AND "
	cSQL += "BA1.BA1_MATRIC = BA3.BA3_MATRIC AND "
    //--relacionar familia do usuario com SE1-titulos a receber
	cSQL += "BA3.BA3_CODINT = SE1.E1_CODINT AND "
	cSQL += "BA3.BA3_CODEMP = SE1.E1_CODEMP AND "
	cSQL += "BA3.BA3_MATRIC = SE1.E1_MATRIC AND "
    //--considerar somente registros validos
	cSQL += "BA1.D_E_L_E_T_ <> '*' AND BA3.D_E_L_E_T_ <> '*' AND SE1.D_E_L_E_T_ <> '*' AND "
	//--condicao principal 
	cSQL += "	BA1.BA1_FILIAL = '"+xFilial("BA1")+"' AND "
	cSQL += "	BA3.BA3_FILIAL = '"+xFilial("BA3")+"' AND "
	cSQL += "	SE1.E1_FILIAL  = '"+xFilial("SE1")+"' AND "
	cSQL += "	BA1.BA1_CODINT = '"+MV_PAR01+"' AND "
	//--faixa de produtos
	cSQL += "	BA3.BA3_CODPLA >='"+MV_PAR02+"' AND BA3.BA3_CODPLA <='"+MV_PAR03+"'"
	
	cSQL += "	AND "
   //somente exclusoes do mes
	cSQL += "	BA1.BA1_DATBLO >= '"+DTOS(dDatIni)+"' AND "
	cSQL += "	BA1.BA1_DATBLO <'"+DTOS(dDatFim)+"' "

	//somente titulos a receber do mes em questao
	cSQL += " AND E1_MESBASE = '"+Right(cAnoMesBase,2)+"' "
	cSQL += " AND E1_ANOBASE = '"+Left(cAnoMesBase,4)+"' "
	
	If mv_par06 == 1
	   cSQL += " AND BA3_TIPOUS = '1' "
	ElseIf mv_par06 == 2
		cSQL += " AND BA3_TIPOUS = '2' "
	EndIf

	cSQL += " GROUP BY BA3.BA3_TIPOUS, BA3.BA3_CODPLA"
	cSQL += " ORDER BY BA3.BA3_TIPOUS, BA3.BA3_CODPLA"
	                     
	If nCtd < nQtdMes
		cSQL += " UNION ALL"
	EndIf	

Next

PLSQuery(cSQL,cArqTrab)

Cabec1 += " +"+PadC("Total",12,"-")+"+" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTotGer := {}
dbSelectArea(cArqTrab)

SetRegua(RecCount())

(cArqTrab)->(dbGotop())

While (cArqTrab)->( ! Eof())		

	IncRegua()

	If (cArqTrab)->BA3_TIPOUS == "1"
		Cabec2:= "** P E S S O A   F I S I C A **"

	ElseIf (cArqTrab)->BA3_TIPOUS == "2"
		Cabec2:= "** P E S S O A   J U R I D I C A **"

	ElseIf Empty((cArqTrab)->BA3_TIPOUS)
		Cabec2:= " "
		
   EndIf

   cTipo := (cArqTrab)->BA3_TIPOUS
   aSubTot := {}
   
   If li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		lTitulo := .T.
	EndIf

   While (cArqTrab)->(! Eof() .And. BA3_TIPOUS == cTipo)
   
   	cProd := (cArqTrab)->BA3_CODPLA
   	aSubTot := {}
   	lTitulo := .T.
   	
	   If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			lTitulo := .T.
		EndIf
		

   	While (cArqTrab)->(! Eof() .And. BA3_TIPOUS+BA3_CODPLA == cTipo+cProd)
	   
			If lTitulo
				@ li,00 PSay PadC( Posicione("BI3",1,xFilial("BI3")+mv_par01+(cArqTrab)->BA3_CODPLA,"BI3_NREDUZ"), 30)
				li++
				lTitulo := .F.		
			EndIf
			
			//incrementa sub-total
			nPos := ASCAN(aSubTot, {|aVal| aVal[ANO_MES] == (cArqTrab)->ANOMES})
			
			If nPos == 0
												//        1  2  3     4
				aAdd(aSubTot, { (cArqTrab)->ANOMES, 0, 0, 0.00})
				aSubTot[Len(aSubTot)][TOT_EMPRESA] += (cArqTrab)->TOTEMP
				aSubTot[Len(aSubTot)][TOT_USUARIO] += (cArqTrab)->TOTPLA
				aSubTot[Len(aSubTot)][TOT_RECEITA] += (cArqTrab)->TOTREC
		 	Else
					aSubTot[nPos][TOT_EMPRESA] += (cArqTrab)->TOTEMP
					aSubTot[nPos][TOT_USUARIO] += (cArqTrab)->TOTPLA
					aSubTot[nPos][TOT_RECEITA] += (cArqTrab)->TOTREC
		   EndIf

			(cArqTrab)->(DbSkip())      
	   
	   End
	    //imprime 
	   @ li,00 PSay ""

		cMesIni := mv_par04
	   
	   For nCtd := 1 TO nQtdMes
	   
	   	dDatIni := CTOD("01/"+Left(cMesIni,2)+"/"+Right(cMesIni,2))
	   
	   	If Val(Left(cMesIni,2)) + 1 > 12
				cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
				nMesIni := 1
			Else
				cAno    := StrZero(Val(Right(cMesIni,4)),4)
				nMesIni := Val(Left(cMesIni,2)) + 1
			EndIf
			
			cMesIni := StrZero(nMesIni,2)+cAno
		
			dDatFim := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )
			
			nPos := ASCAN(aSubTot, {|aVal| aVal[ANO_MES] == Left(DTOS(dDatIni),6)})
	
			If nPos > 0
	
         	nAuxQtdMes := QtdMes(mv_par04, Right(aSubTot[nPos][ANO_MES],2)+"/"+Left(aSubTot[nPos][ANO_MES],4))
				nCol := 34+(nAuxQtdMes-1)*15
         	aLin := {}
         	aAdd(aLin, { li, nCol, Str(aSubTot[nPos][TOT_EMPRESA],10) } )
				aAdd(aLin, { li+1, nCol, Str(aSubTot[nPos][TOT_USUARIO],10) } )	         	
         	aAdd(aLin, { li+2, nCol, Str(aSubTot[nPos][TOT_RECEITA],10,2) } )
									
				//incrementa array do Total Geral
				nPosTot := ASCAN(aTotGer, {|aVal| aVal[ANO_MES] == aSubTot[nPos][ANO_MES]})
				
				If nPosTot == 0
														//        1  2   3     4
					aAdd(aTotGer, { aSubTot[nPos][ANO_MES], 0, 0, 0.00})
					aTotGer[Len(aTotGer)][TOT_EMPRESA] += aSubTot[nPos][TOT_EMPRESA]
					aTotGer[Len(aTotGer)][TOT_USUARIO] += aSubTot[nPos][TOT_USUARIO]
					aTotGer[Len(aSubTot)][TOT_RECEITA] += aSubTot[nPos][TOT_RECEITA]
	         Else
					aTotGer[nPosTot][TOT_EMPRESA] += aSubTot[nPos][TOT_EMPRESA]
					aTotGer[nPosTot][TOT_USUARIO] += aSubTot[nPos][TOT_USUARIO]
					aTotGer[nPosTot][TOT_RECEITA] += aSubTot[nPos][TOT_RECEITA]
			   EndIf
			   
			EndIf
			
	   Next

	   aLin := ASORT(aLin,,, { |x, y| StrZero(x[1],3)+StrZero(x[2],4) < StrZero(y[1],3)+StrZero(y[2],4) })
	   nLin := 0
	   nX   := 0
	   lImprTit := .T.
	   
	   For nY := 1 TO Len(aLin)
	   	
	   	If nLin <> aLin[nY][1]
	   	   If ! lImprTit 
	         	@ nLin, nColTot Psay PadL(Transform(nTotal, aPicLin[nX]),10)
	         EndIf	
	   		nTotal := 0	
	   		lImprTit := .T.
	   		nLin := aLin[nY][1]
            EndIf
		
		   If lImprTit
	         nX++
	         nX := If(nX>Len(aPicLin), 1, nX)
	         @ nLin, 000 Psay PadL(aTitLin[nX],30)
	         lImprTit := .F.
	      EndIf

	   	@ aLin[nY][1], aLin[nY][2] Psay aLin[nY][3]
	   	nTotal += Val(aLin[nY][3])

	   Next
	   @ nLin, nColTot Psay Padl(Transform(nTotal, aPicLin[nX]),10)
	   
	   li+=3
	   @ li,00 PSAY Repl("-",220)
   	li++

   
   End

End

If li+8 > 58
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
EndIf

@ li,00 PSay " **TOTAL GERAL**"
li++
cMesIni := mv_par04
aLin := {}   

For nCtd := 1 TO nQtdMes
   
   dDatIni := CTOD("01/"+Left(cMesIni,2)+"/"+Right(cMesIni,2))
   
   If Val(Left(cMesIni,2)) + 1 > 12
		cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
		nMesIni := 1
	Else
		cAno    := StrZero(Val(Right(cMesIni,4)),4)
		nMesIni := Val(Left(cMesIni,2)) + 1
	EndIf
	
	cMesIni := StrZero(nMesIni,2)+cAno

	dDatFim := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )
	
	nPosTot := ASCAN(aTotGer, {|aVal| aVal[ANO_MES] == Left(DTOS(dDatIni),6)}	)

	If nPosTot > 0

		nAuxQtdMes := QtdMes(mv_par04, Right( aTotGer[nPosTot][ANO_MES],2)+"/"+Left( aTotGer[nPosTot][ANO_MES],4))
      nCol := 34+(nAuxQtdMes-1)*15

      aAdd(aLin, { li, 		nCol, Str(aTotGer[nPosTot][TOT_EMPRESA],10) } )
		aAdd(aLin, { li+1, 	nCol, Str(aTotGer[nPosTot][TOT_USUARIO],10) } )	         	
      aAdd(aLin, { li+2, 	nCol, Str(aTotGer[nPosTot][TOT_RECEITA],10,2) } )

   EndIf
      
Next

aLin 		:= ASORT(aLin,,, { |x, y| StrZero(x[1],3)+StrZero(x[2],4) < StrZero(y[1],3)+StrZero(y[2],4) })
nLin 		:= 0
nX 		:= 0
lImprTit := .T.
   
For nY := 1 TO Len(aLin)
   	
   If nLin <> aLin[nY][1]
      If ! lImprTit 
      	@ nLin, nColTot Psay PadL(Transform(nTotal, aPicLin[nX]),10)
      EndIf	
   	nTotal := 0	
   	lImprTit := .T.
   	nLin := aLin[nY][1]
   EndIf

   If lImprTit
   	nX++
   	nX := If(nX>Len(aPicLin), 1, nX)
   	@ nLin, 000 Psay PadL(aTitLin[nX],30)
		lImprTit := .F.
   EndIf

   @ aLin[nY][1], aLin[nY][2] Psay aLin[nY][3]
   nTotal += Val(aLin[nY][3])

Next

If nTotal > 0
	@ nLin, nColTot Psay Padl(Transform(nTotal, aPicLin[nX]),10)
Endif
   
li+=3
@ li,00 PSAY Repl("=",220)
li ++

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArqTrab)
dbCloseArea()

dbSelectArea("BA1")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return


