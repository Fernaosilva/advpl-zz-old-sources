
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR742    ºAutor  ³Paulo Carnelossi   º Data ³  30/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relacao de usuarios ativos em determinado mes sepa- º±±
±±º          ³rado por operadora e e area de atuacao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR742()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao sintetica de "
Local cDesc2 := "usuarios ativos em determinado mes por area de acao."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "G"

PRIVATE cTitulo:= "Relatorio de Numero de Usuarios por Municipio"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE lCompres := .F. 
PRIVATE lDicion  := .F. 
PRIVATE lFiltro  := .T. 
PRIVATE lCrystal := .F. 
PRIVATE aOrderns := {} 
Private aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg    := "PLR742"
Private nomeprog := "PLSR742" 
Private nLastKey := 0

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
wnrel := "PLR742"

Pergunte(cPerg,.F.)

//wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.    ,""      ,        ,Tamanho,   ,.F.)
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,Tamanho,{},lFiltro,lCrystal)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR742Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR742Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Movimentos dos Beneficiarios		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR742Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR742Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local nCtd
Local tamanho:= "G"
Local nTipo
Local cCabec1, cCabec2, cAuxCabec2, nPos, nPosTot, nCol

LOCAL cSQL, cSQL2
Local cArqTrab  := CriaTrab(nil,.F.)
Local cArqTrab2 := CriaTrab(nil,.F.)

Local cCodOpe  := mv_par01
Local lTitulo, cCodEmp, cCodPro, cDatExc
Local aMeses   := { 'Jan','Fev','Mar','Abr','Mai','Jun','Jul','Ago','Set','Out','Nov','Dez'}                
Local aStruct  := { {"DATBAS", "D", 8, 0}, {"TIPMUN", "C", 1, 0}, {"CODMUN", "C", 07, 0}, {"DESMUN", "C", 30, 0}, {"TOTUSU", "N", 10, 0} }
Local cArqTot  := CriaTrab(aStruct, .T.)
Local nQtdMes, nAuxQtdMes

DBUSEAREA( ,__LocalDriver, cArqTot, "TOT",.F.,.F.)
IndRegua ( "TOT",Left(cArqTot,7)+"A","TIPMUN+CODMUN+DTOS(DATBAS)",,,"Selecionando Registros...")
IndRegua ( "TOT",Left(cArqTot,7)+"B","TIPMUN+DESMUN+DTOS(DATBAS)",,,"Selecionando Registros...")

dbSelectArea("TOT")
dbClearIndex()
dbSetIndex(Left(cArqTot,7)+"A"+OrdBagExt())
dbSetIndex(Left(cArqTot,7)+"B"+OrdBagExt())

dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Evolucao do Numero de Usuarios por Cidade "
cTitulo +=  "   ===> Operadora : "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)

nTipo:=GetMv("MV_COMP")

cMesIni := mv_par02
cMesFim := mv_par03

nQtdMes := QtdMes(cMesIni, cMesFim)

If nQtdMes > 6
	MsgStop("Colocar periodo menor ou igual a 06 meses!")
	Return
EndIf


cCabec1 := Padr("MUNICIPIOS", 30)
cAuxCabec2 := ""

FOR nCtd := 1 TO nQtdMes +1    
                           
   If nCtd != 1

		If Val(Left(cMesIni,2)) + 1 > 12
			cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
			nMesIni := 1
		Else
			cAno    := StrZero(Val(Right(cMesIni,4)),4)
			nMesIni := Val(Left(cMesIni,2)) + 1
		EndIf
		
		cMesIni := StrZero(nMesIni,2)+cAno
		
		dDatBas := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )
		
		cCabec1 += PadL(DTOC(dDatBas-1),10)
	   cCabec1 += PadL("Evol.",10)
	   
	Else
	
	  dDatBas := CTOD("01/"+Left(mv_par02,2)+"/"+Right(mv_par02,2)) - 1
	
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tirei a parte do BID da query	abaixo Helio - 23/08/2005	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
// Helio - tirei a parte de BDI	cSQL := "SELECT BA1.BA1_CODMUN, BID.BID_DESCRI, COUNT(BA1.BA1_CODEMP) AS TOTUSU, '"
	cSQL := "SELECT BA1.BA1_CODMUN, COUNT(BA1.BA1_CODEMP) AS TOTUSU, '"

	cSQL += DTOS(dDatBas)+"' AS DATBAS FROM "
	cSQL += RetSQLName("BA1")+" BA1, "+RetSQLName("BA3")+" BA3 "    //Helio - tirei a ","

//Helio - comentei a linha
//	cSQL += RetSQLName("BID")+" BID "

	//--relacionar usuario com familia
	cSQL += "WHERE "
	cSQL += "BA1.BA1_FILIAL = BA3.BA3_FILIAL AND "
	cSQL += "BA1.BA1_CODINT  = BA3.BA3_CODINT AND "
	cSQL += "BA1.BA1_CODEMP = BA3.BA3_CODEMP AND "
	cSQL += "BA1.BA1_MATRIC = BA3.BA3_MATRIC AND "

	// relacionar codigo municipio usuario com tabela de municipio
	//	cSQL += "	BA1.BA1_CODMUN *= BID.BID_CODMUN AND " 

	//--considerar somente registros validos
	cSQL += "BA1.D_E_L_E_T_ <> '*' AND BA3.D_E_L_E_T_ <> '*'  AND "   //Helio - comentei o final da linha BID.D_E_L_E_T_ <> '*' AND"
	//--condicao principal 
	cSQL += "	BA1.BA1_FILIAL = '"+xFilial("BA1")+"' AND "
	cSQL += "	BA3.BA3_FILIAL = '"+xFilial("BA3")+"' AND "

//Helio - comentei a linha
//    cSQL += "   BID.BID_FILIAL = '"+xFilial("BID")+"' AND "
   
	cSQL += "	BA1.BA1_CODINT = '"+MV_PAR01+"' AND "
	
	cSQL += "	BA1.BA1_DATINC <'"+DTOS(dDatBas)+"' AND "
	cSQL += "	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >='"+DTOS(dDatBas)+"') AND"
	cSQL += "	(BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >='"+DTOS(dDatBas)+"')"
	
// 	cSQL += " GROUP BY BA1.BA1_CODMUN, BID.BID_DESCRI"
//	cSQL += " ORDER BY BA1.BA1_CODMUN, BID.BID_DESCRI"
//Helio - tirei a parte do BDI

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If ! Empty(aReturn[7])
       cSQL += " AND (" + PLSParSQL(aReturn[7])+" ) "
    Endif   
	
	cSQL += " GROUP BY BA1.BA1_CODMUN"
	cSQL += " ORDER BY BA1.BA1_CODMUN"

	PLSQuery(cSQL,cArqTrab)
	
	//primeiro colocar todos os municipios do ramo de acao no arquivo de trabalho
	dbSelectArea("BIA")
	dbSeek(xFilial("BIA")+mv_par01)
	
	While ! Eof() .And. BIA_FILIAL+BIA_CODINT == xFilial("BIA")+mv_par01
		
		TOT->(dbAppend())
		TOT->DATBAS := dDatBas
		TOT->TIPMUN := "1"
		BA0->(dbSetOrder(1))
		BA0->(MsSeek(xFilial("BA0")+BIA->BIA_CODINT))
		TOT->CODMUN := BA0->BA0_CODMUN
		TOT->DESMUN := BA0->BA0_CIDADE
		
	   dbSkip()
	   
	EndDo 
	
	TOT->(dbAppend())
	TOT->DATBAS := dDatBas
	TOT->TIPMUN := "2"
	TOT->CODMUN := "XXXXXXX"
	TOT->DESMUN := "Fora da Area de Acao"
   
	//segundo acumular no arquivo o resultado da query
	(cArqTrab)->(DbGoTop())

	dbSelectArea(cArqTrab)
	SetRegua(RecCount())

	While (cArqTrab)->(! Eof())
	
		IncRegua()
		
		If TOT->(dbSeek("1"+(cArqTrab)->BA1_CODMUN+DTOS(dDatBas)))
		   TOT->TOTUSU += (cArqTrab)->TOTUSU
		Else
			TOT->(dbSeek("2"+"XXXXXXX"+DTOS(dDatBas)))
			TOT->TOTUSU += (cArqTrab)->TOTUSU
		EndIf
		
		(cArqTrab)->(DbSkip())

	End
	
	(cArqTrab)->(dbCloseArea())

Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTotGer := {}
dbSelectArea("TOT")
TOT->(dbSetOrder(2))

SetRegua(RecCount())

TOT->(dbGotop())

While TOT->( ! Eof())		

	IncRegua()

	If TOT->TIPMUN == "1"
		cCabec2:= "DA AREA DE ACAO     "+cAuxCabec2

	ElseIf TOT->TIPMUN == "2"
		cCabec2:= "FORA DA AREA DE ACAO"+cAuxCabec2

	ElseIf Empty(TOT->TIPMUN)
		cCabec2:= "                    "+cAuxCabec2
		
   EndIf

   cTipo := TOT->TIPMUN
   aSubTot := {}
   
   If li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		lTitulo := .T.
	EndIf
	
	@ li,000 PSAY cCabec1
	li++
	@ li,000 PSAY cCabec2
	li++
	@ li,000 PSAY Repl("-",220)
	li += 2
   	
   While TOT->(! Eof() .And. TIPMUN== cTipo)
   
   	cCodMun := TOT->CODMUN
   	lTitulo := .T.
   	
	   If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			lTitulo := .T.
			
			@ li,000 PSAY cCabec1
			li++
			@ li,000 PSAY cCabec2
			li++
			@ li,000 PSAY Repl("-",220)
			li += 3
			
		EndIf
   	
   	While TOT->(! Eof() .And. TIPMUN+CODMUN == cTipo+cCodMun)
	   
			If lTitulo
				@ li,00 PSay Padr( TOT->DESMUN, 30)
				lTitulo := .F.		
			EndIf
         
  			If TOT->DATBAS >= CTOD("01/"+Left(mv_par02,2)+"/"+Right(mv_par02,2))
	         	
	         	nAuxQtdMes := QtdMes(mv_par02, StrZero(Month( TOT->DATBAS-1 ),2)+"/"+StrZero(Year( TOT->DATBAS-1 ),4))
	         	nCol := (nAuxQtdMes*20)+10
	         	@ li,nCol 		PSay Str(TOT->TOTUSU,10)
				
				If nMesAnt <> 0 
					@ li,nCol+10 	PSay Str((((TOT->TOTUSU/nMesAnt)-1)*100),8,1)+" %"
				Else
				 	@ li,nCol+10	PSay Str(0,8,1)+" %"					
				Endif
				
			   
			EndIf
			nMesAnt := TOT->TOTUSU
			//incrementa sub-total
			nPos := ASCAN(aSubTot, {|aVal| aVal[1] == TOT->DATBAS})
			
			If nPos == 0
				aAdd(aSubTot, { TOT->DATBAS,  0})
				aSubTot[Len(aSubTot)][2] += TOT->TOTUSU
         	Else
				aSubTot[nPos][2] += TOT->TOTUSU
		   	EndIf

			TOT->(DbSkip())      
	   
	   EndDo
	   
	   li++
	   
   	EndDo
   
   @ li,00 PSAY Repl("-",220)
   li++
	@ li,00 PSay " **SUB TOTAL**"
	
	cMesIni := mv_par02
   
   For nCtd := 1 TO nQtdMes+1
   
   	If nCtd != 1
	   	If Val(Left(cMesIni,2)) + 1 > 12
				cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
				nMesIni := 1
			Else
				cAno    := StrZero(Val(Right(cMesIni,4)),4)
				nMesIni := Val(Left(cMesIni,2)) + 1
			EndIf
			
			cMesIni := StrZero(nMesIni,2)+cAno
		
			dDatBas := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )
		
		Else
			
			dDatBas := CTOD("01/"+Left(mv_par02,2)+"/"+Right(mv_par02,2)) - 1
			
		EndIf
		
		nPos := ASCAN(aSubTot, {|aVal| aVal[1] == dDatBas})
      
		If nPos > 0 

         If nCtd != 1
         
				nAuxQtdMes := QtdMes(mv_par02, StrZero(Month( aSubTot[nPos][1]-1 ),2)+"/"+StrZero(Year( aSubTot[nPos][1]-1 ),4))
		      nCol := (nAuxQtdMes*20)+10
	   	      					
				@ li,nCol 		PSay Str(aSubTot[nPos][2],10)
				If nMesAnt <> 0
					@ li,nCol+10 	PSay Str((((aSubTot[nPos][2]/nMesAnt)-1)*100),8,1)+" %"
				Else
					@ li,nCol+10 	PSay Str(0,8,1)+" %"
				Endif
				
         EndIf  
         
         nMesAnt := aSubTot[nPos][2]
         

			//incrementa array do Total Geral
			nPosTot := ASCAN(aTotGer, {|aVal| aVal[1] == aSubTot[nPos][1]})
			
			If nPosTot == 0
				aAdd(aTotGer, { aSubTot[nPos][1], 0, 0})
				aTotGer[Len(aTotGer)][2] += aSubTot[nPos][2]
         Else
	         aTotGer[nPosTot][2] += aSubTot[nPos][2]
		   EndIf

		EndIf
		
   Next
   li++
   
   @ li,00 PSAY Repl("-",220)
   li += 2

End

@ li,00 PSay " **TOTAL GERAL**"
cMesIni := mv_par02
   
For nCtd := 1 TO nQtdMes+1

   If nCtd != 1
	
	   If Val(Left(cMesIni,2)) + 1 > 12
			cAno    := StrZero(Val(Right(cMesIni,4))+1,4)
			nMesIni := 1
		Else
			cAno    := StrZero(Val(Right(cMesIni,4)),4)
			nMesIni := Val(Left(cMesIni,2)) + 1
		EndIf
		
		cMesIni := StrZero(nMesIni,2)+cAno
	
		dDatBas := CTOD( "01/"+StrZero(nMesIni,2)+"/"+Right(cAno,2) )
		
	Else
	
		dDatBas := CTOD("01/"+Left(mv_par02,2)+"/"+Right(mv_par02,2)) - 1
	
	EndIf
	
	nPos := ASCAN(aTotGer, {|aVal| aVal[1] == dDatBas})

	If nPos > 0
	
		If nCtd != 1
			nAuxQtdMes := QtdMes(mv_par02, StrZero(Month( aTotGer[nPos][1]-1 ),2)+"/"+StrZero(Year( aTotGer[nPos][1]-1 ),4))
      	nCol := (nAuxQtdMes*20)+10
         					
			@ li,nCol 		PSay Str(aTotGer[nPos][2],10)
			If nMesAnt <> 0
				@ li,nCol+10 	PSay Str((((aTotGer[nPos][2]/nMesAnt)-1)*100),8,1)+" %"
			Else
				@ li,nCol+10 	PSay Str(0,8,1)+" %"
			Endif
				
		EndIf
		
		nMesAnt := aTotGer[nPos][2]
      
   EndIf
      
Next      
li++
	   
@ li,00 PSAY Repl("=",220)
li ++
	
IF li != 80
	roda(cbcont,cbtxt,tamanho)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Tot")
dbCloseArea()
FERASE(cArqTot+GetDBExtension())
Ferase(Left(cArqTot,7)+"A"+OrdBagExt())    // Elimina arquivos de Trabalho
Ferase(Left(cArqTot,7)+"B"+OrdBagExt())    // Elimina arquivos de Trabalho

dbSelectArea("BA1")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

