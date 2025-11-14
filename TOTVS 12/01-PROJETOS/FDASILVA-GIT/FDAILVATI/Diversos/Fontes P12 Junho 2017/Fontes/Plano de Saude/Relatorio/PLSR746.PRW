
#define ANO_MES 		1				                   
#define TOT_EMPRESA 	2
#define TOT_USUARIO		3
#define TOT_RECEITA		4
#define TOT_TRANSFER	5
#define TOT_REC_TRF		6

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR746    ºAutor  ³Paulo Carnelossi   º Data ³  07/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relacao de Novos usuarios/Inclusao por transferenciaº±±
±±º          ³em determinado mes separado por operadora/pessoa fisica/    º±±
±±º          ³Juridica -   Regulamentado ou Nao                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR746()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao Novos usuarios e"
Local cDesc2 := "Inclusoes por Transferencia em determinado mes."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "G"

PRIVATE cTitulo:= "Relatorio de Numero de Vendas por Produto"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR741"
Private nomeprog:= "PLSR746" 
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
wnrel := "PLR746"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR746Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR746Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 07/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Vendas por Produto no Mes              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR746Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR746Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo, nCtd, nX, nY
Local nPos, nPosTot, nCol, dDatIni, dDatFim, nPosMes, nTotUsu

//
LOCAL cDbTipo  	:= AllTrim(TCGetDB())

LOCAL cSQL, cSQL2
Local cArqTrab  := CriaTrab(nil,.F.)
Local cArqTrab2 := CriaTrab(nil,.F.)
Local aSubTot, aTotGer, aQtdMes := {}, nTotGer := 0

Local nLin, lImprTit, nColTot
Local aTitLin :={"Empresa", "Novos Clientes",     "Receita", "Renegociacao",      "Receita", "Total Usuarios", "Total Receitas", "% No.Vendas" }
Local aPicLin :={"9999999",        "9999999",  "9999999.99",      "9999999",   "9999999.99",        "9999999",     "9999999.99",      "999.99" }
Local cCodOpe  := mv_par01
Local cProd
Local lTitulo, cCodEmp, cCodPro, cDatExc
Local aMeses   := { 'Jan','Fev','Mar','Abr','Mai','Jun','Jul','Ago','Set','Out','Nov','Dez'}                
Local aStruct  := { {"REGULAM", "C", 6, 0}, {"TRF_INCL", "C", 1, 0}, {"ANOMES", "C", 6, 0}, {"BA3_TIPOUS", "C", 1, 0}, {"BA3_CODPLA", "C", 04, 0}, {"TOTPLA", "N", 10, 0}, {"TOTEMP", "N", 10, 0} , {"TOTREC", "N", 14, 2} }
Local nQtdMes, nAuxQtdMes
Local nTotal   := 0
Local oTempTRB

//--< Criação do objeto FWTemporaryTable >---
oTempTRB := FWTemporaryTable():New( "TRB" )
oTempTRB:SetFields( aStruct )
oTempTRB:AddIndex( "INDTRB",{ "BA3_TIPOUS","REGULAM","BA3_CODPLA","ANOMES" } )
	
if( select( "TRB" ) > 0 )
	TRB->( dbCloseArea() )
endIf
	
oTempTRB:Create()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relacao de Numero de Vendas por Produto "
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
   
	If Val(Left(cMesIni,2)) + 1 > 12
		cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
		nMesIni := 1
	Else
		cAno    := StrZero(Val(Right(cMesIni,4)),4)
		nMesIni := Val(Left(cMesIni,2)) + 1
	EndIf
	
	cMesIni := StrZero(nMesIni,2)+cAno
	
	dDatFim := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )
	
	For nX := 1 TO 4
	
		cSQL := "SELECT BA3.BA3_TIPOUS, BA3.BA3_CODPLA, COUNT(BA3_CODPLA) AS TOTPLA, "
		cSQL += "SUM(E1_VALLIQ) AS TOTREC, COUNT(DISTINCT BA1.BA1_CODEMP) AS TOTEMP FROM "
		//cSQL += "COUNT(DISTINCT BA1.BA1_CODEMP) AS TOTEMP FROM "
		cSQL += RetSQLName("BA1")+" BA1, "+RetSQLName("BA3")+" BA3, "
		cSQL += RetSQLName("SE1")+" SE1 "
		
		//--relacionar usuario com familia
		cSQL += "WHERE "
		cSQL += "BA1.BA1_FILIAL = BA3.BA3_FILIAL AND "
		cSQL += "BA1.BA1_CODINT  = BA3.BA3_CODINT AND "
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
	   //somente novas inclusoes
		cSQL += "	BA1.BA1_DATINC >= '"+DTOS(dDatIni)+"' AND "
		cSQL += "	BA1.BA1_DATINC <'"+DTOS(dDatFim)+"' AND "
		If nX == 1 .OR. nX = 3
			cSQL += "	BA1.BA1_DATINC <> BA1.BA1_DATTRA AND "
		Else 
			cSQL += "	BA1.BA1_DATINC = BA1.BA1_DATTRA AND "
		EndIf
		cSQL += "	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >='"+DTOS(dDatFim)+"') "
		If nX == 1 .OR. nX = 3  // somente inclusao checkar data de transferencia
			cSQL += "	AND (BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >='"+DTOS(dDatFim)+"')"
		EndIf
		If nX == 1 .OR. nX = 2
			//somente regulamentados   
			cSQL += " AND BA3_APLEI = '1' "
		Else
			//somente nao regulamentados   
			cSQL += " AND BA3_APLEI <> '1' "
		EndIf
		//somente titulos a receber do mes em questao
		cSQL += " AND E1_MESBASE = '"+Substring(Dtos(dDatIni),5,2)+"' "
		cSQL += " AND E1_ANOBASE = '"+Left(Dtos(dDatIni),4)+"' "
		
		If mv_par06 == 1
		   cSQL += " AND BA3_TIPOUS = '1' "
		ElseIf mv_par06 == 2
			cSQL += " AND BA3_TIPOUS = '2' "
		EndIf
	
		cSQL += " GROUP BY BA3.BA3_TIPOUS, BA3.BA3_CODPLA"
		cSQL += " ORDER BY BA3.BA3_TIPOUS, BA3.BA3_CODPLA"
		
		PLSQuery(cSQL,cArqTrab)
	
		(cArqTrab)->(DbGoTop())
	
		dbSelectArea(cArqTrab)
		SetRegua(RecCount())
	
		While (cArqTrab)->(! Eof())
		
			IncRegua()
			
			TRB->(dbAppend())
			TRB->REGULAM		:= If(nX<3,"N","R")
			TRB->TRF_INCL 		:= If(nX=1.OR.nX=3,"I","T")
			TRB->ANOMES			:= Left(DTOS(dDatIni),6)
			TRB->BA3_TIPOUS 	:= (cArqTrab)->BA3_TIPOUS
			TRB->BA3_CODPLA 	:= (cArqTrab)->BA3_CODPLA
	      TRB->TOTPLA 		:= (cArqTrab)->TOTPLA
	      TRB->TOTEMP 		:= (cArqTrab)->TOTEMP
			TRB->TOTREC       := (cArqTrab)->TOTREC
			(cArqTrab)->(DbSkip())
	
		End
		
		(cArqTrab)->(dbCloseArea())
	
	Next
	
Next
Cabec1 += " +"+PadC("Total",12,"-")+"+" 

aQtdMes := {}
dbSelectArea("TRB")
TRB->(dbGotop())

While TRB->(! Eof())

	nTotGer += TRB->TOTPLA

   nPosMes := ASCAN(aQtdMes, {|aVal| aVal[ANO_MES] == TRB->ANOMES})
   
	If nPosMes == 0
	                   //         1  2 
		aAdd(aQtdMes, { TRB->ANOMES, 0})
		aQtdMes[Len(aQtdMes)][2] += TRB->TOTPLA
   Else
		aQtdMes[nPosMes][2] += TRB->TOTPLA
   EndIf

	TRB->(dbSkip())
	
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTotGer := {}
dbSelectArea("TRB")

SetRegua(RecCount())

TRB->(dbGotop())

While TRB->( ! Eof())		

	IncRegua()

	If TRB->BA3_TIPOUS == "1"
		Cabec2:= "** P E S S O A   F I S I C A **"

	ElseIf TRB->BA3_TIPOUS == "2"
		Cabec2:= "** P E S S O A   J U R I D I C A **"

	ElseIf Empty(TRB->BA3_TIPOUS)
		Cabec2:= " "
		
   EndIf

   cTipo := TRB->BA3_TIPOUS
   aSubTot := {}
   
   If li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		lTitulo := .T.
	EndIf

   While TRB->(! Eof() .And. BA3_TIPOUS == cTipo)
   
   	cProd := TRB->BA3_CODPLA
   	aSubTot := {}
   	lTitulo := .T.
   	
	   If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			lTitulo := .T.
		EndIf
		
		If TRB->REGULAM == "N"
			While TRB->(! Eof() .And. BA3_TIPOUS+REGULAM == cTipo+"N")
		   
				If lTitulo
					@ li,00 PSay PadC( "NAO REGULAMENTADO", 30)
					li++
					lTitulo := .F.		
				EndIf
	
				//incrementa sub-total
				nPos := ASCAN(aSubTot, {|aVal| aVal[ANO_MES] == TRB->ANOMES})
				
				If nPos == 0
				                   //         1  2  3     4  5     6
					aAdd(aSubTot, { TRB->ANOMES, 0, 0, 0.00, 0, 0.00})
					If TRB->TRF_INCL = "I"    // inclusao
						aSubTot[Len(aSubTot)][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[Len(aSubTot)][TOT_USUARIO] += TRB->TOTPLA
						aSubTot[Len(aSubTot)][TOT_RECEITA] += TRB->TOTREC
					Else                      // transferencia
						aSubTot[Len(aSubTot)][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[Len(aSubTot)][TOT_TRANSFER]+= TRB->TOTPLA
						aSubTot[Len(aSubTot)][TOT_REC_TRF] += TRB->TOTREC
					EndIf
		    	Else
					If TRB->TRF_INCL = "I"    // inclusao
						aSubTot[nPos][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[nPos][TOT_USUARIO] += TRB->TOTPLA
						aSubTot[nPos][TOT_RECEITA] += TRB->TOTREC
					Else                      // transferencia
						aSubTot[nPos][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[nPos][TOT_TRANSFER] += TRB->TOTPLA
						aSubTot[nPos][TOT_REC_TRF] += TRB->TOTREC
					EndIf
			   EndIf
			   
				TRB->(DbSkip())      
		   
		   End
		   //imprime os nao regulamentados 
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
	         	aAdd(aLin, { li,   nCol, Str(aSubTot[nPos][TOT_EMPRESA],10) } )
					aAdd(aLin, { li+1, nCol, Str(aSubTot[nPos][TOT_USUARIO],10) } )	         	
	         	aAdd(aLin, { li+2, nCol, Str(aSubTot[nPos][TOT_RECEITA],10,2) } )
					aAdd(aLin, { li+3, nCol, Str(aSubTot[nPos][TOT_TRANSFER],10) } )	         	
	         	aAdd(aLin, { li+4, nCol, Str(aSubTot[nPos][TOT_REC_TRF],10,2) } )
					aAdd(aLin, { li+5, nCol, Str(aSubTot[nPos][TOT_USUARIO]+aSubTot[nPos][TOT_TRANSFER],10) } )	         	
					aAdd(aLin, { li+6, nCol, Str(aSubTot[nPos][TOT_RECEITA]+aSubTot[nPos][TOT_REC_TRF],10,2) } )	         	
					
				   nPosMes := ASCAN(aQtdMes, {|aVal| aVal[ANO_MES] == Left(DTOS(dDatIni),6)})
			   	aAdd(aLin, { li+7, nCol, Str(0,10,2) } )	         	
			      If nPosMes > 0 .And. (nTotUsu := aQtdMes[nPosMes][2]) > 0
              		aLin[Len(aLin)][3] := Str((aSubTot[nPos][TOT_USUARIO]+aSubTot[nPos][TOT_TRANSFER])/nTotUsu*100,10,2)
			      EndIf

					//incrementa array do Total Geral
					nPosTot := 	ASCAN(aTotGer, {|aVal| aVal[ANO_MES] == aSubTot[nPos][ANO_MES]})
					
					If nPosTot == 0
															//        1  2  3     4  5     6
						aAdd(aTotGer, { aSubTot[nPos][ANO_MES], 0, 0, 0.00, 0, 0.00})
						aTotGer[Len(aTotGer)][TOT_EMPRESA] += aSubTot[nPos][TOT_EMPRESA]
						aTotGer[Len(aTotGer)][TOT_USUARIO] += aSubTot[nPos][TOT_USUARIO]
						aTotGer[Len(aSubTot)][TOT_RECEITA] += aSubTot[nPos][TOT_RECEITA]
						aTotGer[Len(aSubTot)][TOT_TRANSFER]+= aSubTot[nPos][TOT_TRANSFER]
						aTotGer[Len(aSubTot)][TOT_REC_TRF] += aSubTot[nPos][TOT_REC_TRF]
		         Else
						aTotGer[nPosTot][TOT_EMPRESA] += aSubTot[nPos][TOT_EMPRESA]
						aTotGer[nPosTot][TOT_USUARIO] += aSubTot[nPos][TOT_USUARIO]
						aTotGer[nPosTot][TOT_RECEITA] += aSubTot[nPos][TOT_RECEITA]
						aTotGer[nPosTot][TOT_TRANSFER]+= aSubTot[nPos][TOT_TRANSFER]
						aTotGer[nPosTot][TOT_REC_TRF] += aSubTot[nPos][TOT_REC_TRF]
				   EndIf
				   
				EndIf
				
		   Next      

		   aLin := ASORT(aLin ,,, { |x, y| StrZero(x[1],3)+StrZero(x[2],4) < StrZero(y[1],3)+StrZero(y[2],4) })

		   nLin := 0
		   nX   := 0
		   lImprTit := .T.
         
		   For nY := 1 TO Len(aLin)
		   
		      If nLin <> aLin[nY][1]
		         If ! lImprTit 
		         	@ nLin, nColTot Psay PadL(Transform(nTotal, aPicLin[nX]),10)
		         EndIf	
		      	lImprTit := .T.
		      	nTotal := 0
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
		   nTotal := 0
		   AEVAL(aSubTot, { | aVal | nTotal += aVal[TOT_USUARIO]+aVal[TOT_TRANSFER] }	)
		   @ nLin, nColTot Psay PadL(Transform(nTotal/nTotGer*100, aPicLin[nX]),10)

		   li+=8
		   @ li,00 PSAY Repl("-",220)
		   li++

		Else

	   	While TRB->(! Eof() .And. BA3_TIPOUS+BA3_CODPLA == cTipo+cProd)
		   
				If lTitulo
					@ li,00 PSay PadC( Posicione("BI3",1,xFilial("BI3")+mv_par01+TRB->BA3_CODPLA,"BI3_NREDUZ"), 30)
					li++
					lTitulo := .F.		
				EndIf
				
				//incrementa sub-total
				nPos := ASCAN(aSubTot, {|aVal| aVal[ANO_MES] == TRB->ANOMES})
				
				If nPos == 0
				                   //         1  2  3     4  5     6
					aAdd(aSubTot, { TRB->ANOMES, 0, 0, 0.00, 0, 0.00})
					If TRB->TRF_INCL = "I"    // inclusao
						aSubTot[Len(aSubTot)][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[Len(aSubTot)][TOT_USUARIO] += TRB->TOTPLA
						aSubTot[Len(aSubTot)][TOT_RECEITA] += TRB->TOTREC
					Else                      // transferencia
						aSubTot[Len(aSubTot)][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[Len(aSubTot)][TOT_TRANSFER] += TRB->TOTPLA
						aSubTot[Len(aSubTot)][TOT_REC_TRF] += TRB->TOTREC
					EndIf
		    	Else
					If TRB->TRF_INCL = "I"    // inclusao
						aSubTot[nPos][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[nPos][TOT_USUARIO] += TRB->TOTPLA
						aSubTot[nPos][TOT_RECEITA] += TRB->TOTREC
					Else                      // transferencia
						aSubTot[nPos][TOT_EMPRESA] += TRB->TOTEMP
						aSubTot[nPos][TOT_TRANSFER] += TRB->TOTPLA
						aSubTot[nPos][TOT_REC_TRF] += TRB->TOTREC
					EndIf
			   EndIf

				TRB->(DbSkip())      
		   
		   End
		    //imprime os regulamentados 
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
					aAdd(aLin, { li+3, nCol, Str(aSubTot[nPos][TOT_TRANSFER],10) } )	         	
	         	aAdd(aLin, { li+4, nCol, Str(aSubTot[nPos][TOT_REC_TRF],10,2) } )
					aAdd(aLin, { li+5, nCol, Str(aSubTot[nPos][TOT_USUARIO]+aSubTot[nPos][TOT_TRANSFER],10) } )	         	
					aAdd(aLin, { li+6, nCol, Str(aSubTot[nPos][TOT_RECEITA]+aSubTot[nPos][TOT_REC_TRF],10,2) } )
										
				   nPosMes := ASCAN(aQtdMes, {|aVal| aVal[ANO_MES] == Left(DTOS(dDatIni),6)})
			   	aAdd(aLin, { li+7, nCol, Str(0,10,2) } )	         	
			      If nPosMes > 0 .And. (nTotUsu := aQtdMes[nPosMes][2]) > 0
              		aLin[Len(aLin)][3] := Str((aSubTot[nPos][TOT_USUARIO]+aSubTot[nPos][TOT_TRANSFER])/nTotUsu*100,10,2)
			      EndIf

					//incrementa array do Total Geral
					//incrementa array do Total Geral
					nPosTot := ASCAN(aTotGer, {|aVal| aVal[ANO_MES] == aSubTot[nPos][ANO_MES]})
					
					If nPosTot == 0
															//        1  2  3     4  5     6
						aAdd(aTotGer, { aSubTot[nPos][ANO_MES], 0, 0, 0.00, 0, 0.00})
						aTotGer[Len(aTotGer)][TOT_EMPRESA] += aSubTot[nPos][TOT_EMPRESA]
						aTotGer[Len(aTotGer)][TOT_USUARIO] += aSubTot[nPos][TOT_USUARIO]
						aTotGer[Len(aTotGer)][TOT_RECEITA] += aSubTot[nPos][TOT_RECEITA]
						aTotGer[Len(aTotGer)][TOT_TRANSFER]+= aSubTot[nPos][TOT_TRANSFER]
						aTotGer[Len(aTotGer)][TOT_REC_TRF] += aSubTot[nPos][TOT_REC_TRF]
		         Else
						aTotGer[nPosTot][TOT_EMPRESA] += aSubTot[nPos][TOT_EMPRESA]
						aTotGer[nPosTot][TOT_USUARIO] += aSubTot[nPos][TOT_USUARIO]
						aTotGer[nPosTot][TOT_RECEITA] += aSubTot[nPos][TOT_RECEITA]
						aTotGer[nPosTot][TOT_TRANSFER]+= aSubTot[nPos][TOT_TRANSFER]
						aTotGer[nPosTot][TOT_REC_TRF] += aSubTot[nPos][TOT_REC_TRF]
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
		   nTotal := 0
		   AEVAL( aSubTot, { | aVal | nTotal += aVal[TOT_USUARIO]+aVal[TOT_TRANSFER]} )
		   @ nLin, nColTot Psay Padl(Transform(nTotal/nTotGer*100, aPicLin[nX]),10)
		   
		   li+=8
		   @ li,00 PSAY Repl("-",220)
   		li++

		
	   EndIf
	   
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
		aAdd(aLin, { li+3, 	nCol, Str(aTotGer[nPosTot][TOT_TRANSFER],10) } )	         	
      aAdd(aLin, { li+4, 	nCol, Str(aTotGer[nPosTot][TOT_REC_TRF],10,2) } )
		aAdd(aLin, { li+5, 	nCol, Str(aTotGer[nPosTot][TOT_USUARIO]+aTotGer[nPosTot][TOT_TRANSFER],10) } )	         	
		aAdd(aLin, { li+6, 	nCol, Str(aTotGer[nPosTot][TOT_RECEITA]+aTotGer[nPosTot][TOT_REC_TRF],10,2) } )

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

If Len(aLin) > 0 // Para corrigir erro de "array out of bound" qdo nao encontrava nenhum registro - Sandro 01/12/2005
   @ nLin, nColTot Psay Padl(Transform(nTotal, aPicLin[nX]),10)
EndIf
   
li+=7
@ li,00 PSAY Repl("=",220)
li ++

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if( select( "TRB" ) > 0 )
	oTempTRB:delete()
endIf

dbSelectArea("BA1")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return


*/
