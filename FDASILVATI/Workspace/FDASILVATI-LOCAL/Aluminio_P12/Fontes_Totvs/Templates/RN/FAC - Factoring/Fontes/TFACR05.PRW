	/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR05  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Receita Bruta Analitica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR05()

SetPrvt("CIMPNORM,CIMPREDU,CIMPON,CIMPOFF,cPerg")
SetPrvt("PAG,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
SetPrvt("nTotOpe,nTotDoc,nTotFac,nTotLiq,nTotBru")
SetPrvt("nOpeOpe,nOpeDoc,nOpeFac,nOpeLiq,nOpeBru")
ChkTemplate("FAC")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Da Emissao                                             ³
//³ MV_PAR02	Ate a Emissao                                          ³
//³ MV_PAR03	Do Vendedor                                            ³
//³ MV_PAR04	Ate o Vendedor                                         ³
//³ MV_PAR05	Imprime: geral/Vendedor                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR05"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "LC8"
cTitulo		:= "Receita Bruta Analitica por Data"
Wnrel		:= "TFACR05"
cDesc1  	:= "Emite Receita Bruta Analitica por Data"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.    // habilita dicionario
aOrdemIndex := NIL    // array ordem de indexacao
lHabilCompr := .T.    // habilita compressao
cTamRelato  := "M"    // "P"=80, "M"=132, "G"=220

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Set Default                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn                 := { "Branco ", 1,"Factoring", 2, 2, 1, "",1}
nLastKey                := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Cabe‡alho do Relatorio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1		:= "Emissao " + dtoc(MV_PAR01)+ " - " + dtoc(MV_PAR02) +;
"    Vendedor " + MV_PAR03 + " a " + MV_PAR04
cCabec2		:= "Data      Ope     Qtde Cliente                Ft.Nom  Tx.Efe  Ft.Per  Prz.Med    Valor Face  Valor Liquido  Receita Bruta   Perc"
NomeProg	:= "TFACR05"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia Controle Para a Funcao SETPRINT                             ³
//³   nome arq. = arq.principal / nome relat / perg. / 4 x descr.rel .³
//³   dicionario / compr.rel./tamanho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Set Device to Screen
	Return
Endif

SetDefault(aReturn,cString)

nTipo := If(aReturn[4]==1,15,18)


RptStatus({|| CImp()},cTitulo)
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ cImp     ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()
Local k :=0

DbSelectArea("SA2")  // Cliente
DbSetOrder(1)		 // A2_COD+A2_LOJA
DbSelectArea("SA3")  // Vendedores
DbSetOrder(1)		 // VEND
DbSelectArea("LC8")  // Operacao
DbSetOrder(2)		 // Dtos(DATOPE)
SetRegua(reccount())


nTotOpe	:= 0	// Total de operacoes
nTotDoc	:= 0	// Total de documentos
nTotFac	:= 0	// Valor total de face
nTotLiq	:= 0	// Valor total de liquido
nTotBru	:= 0	// Valor total de receita bruta

nOpeOpe	:= 0	// Total de operacoes por Vendedores
nOpeDoc	:= 0	// Total de documentos por Vendedor
nOpeFac	:= 0	// Valor total de face por Vendedor
nOpeLiq	:= 0	// Valor total de liquido por Vendedor
nOpeBru	:= 0	// Valor total de receita bruta por Vendedor

nDiaOpe	:= 0	// Total de operacoes por dia
nDiaDoc	:= 0	// Total de documentos por dia
nDiaFac	:= 0	// Valor total de face por dia
nDiaLiq	:= 0	// Valor total de liquido por dia
nDiaBru	:= 0	// Valor total de receita bruta por dia

lQuebra := .F.  // Quebra por Vendedor


DbSeek(xFilial("LC8")+DTOS(MV_PAR01),.t.)
IF MV_PAR05 == 1  // Geral
	dData := LC8->LC8_DATOPE
	DO WHILE LC8->LC8_DATOPE <= MV_PAR02 .AND. !eof() .and. xFilial("LC8")==LC8->LC8_FILIAL
		
		IncRegua()
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nLin>55
			nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
			nLin++
		ENDIF
		
		SA2->(DbSeek(xFilial("SA2")+LC8->LC8_CODCLI+LC8->LC8_LOJA))
		nRecBruta := (LC8->LC8_VALOPE - LC8->LC8_LIQPAG)
		@ nLin,000 PSAY LC8->LC8_DATOPE
		@ nLin,010 PSAY LC8->LC8_NUMOPE
		@ nLin,017 PSAY LC8->LC8_QTDDOC PICTURE "99999"
		@ nLin,023 PSAY SUBSTR(SA2->A2_NOME,1,22)
		@ nLin,046 PSAY LC8->LC8_FATNEG PICTURE "999.99"
		@ nLin,054 PSAY LC8->LC8_TAXEFE PICTURE "999.99"
		@ nLin,062 PSAY LC8->LC8_FATPER PICTURE "999.99"
		@ nLin,071 PSAY LC8->LC8_PRZMED PICTURE "999.99"		
		@ nLin,078 PSAY LC8->LC8_VALOPE PICTURE "@E 99,999,999.99"
		@ nLin,093 PSAY LC8->LC8_LIQPAG PICTURE "@E 99,999,999.99"
		@ nLin,108 PSAY nRecBruta PICTURE "@E 99,999,999.99"
		@ nLin,122 PSAY (nRecBruta*100)/LC8->LC8_VALOPE PICTURE "999.99"
		nLin++
		nTotOpe++
		nTotDoc	+= LC8->LC8_QTDDOC
		nTotFac	+= LC8->LC8_VALOPE
		nTotLiq	+= LC8->LC8_LIQPAG
		nTotBru	+= nRecBruta
		nDiaOpe++
		nDiaDoc	+= LC8->LC8_QTDDOC
		nDiaFac	+= LC8->LC8_VALOPE
		nDiaLiq	+= LC8->LC8_LIQPAG
		nDiaBru	+= nRecBruta
		
		DbSkip()
		
		// Total do dia
		IF dData#LC8->LC8_DATOPE
			@nLin,000 PSAY "Subtotal"
			@ nLin,010 PSAY nDiaOpe PICTURE "999999"
			@ nLin,017 PSAY nDiaDoc PICTURE "99999"
			@ nLin,078 PSAY nDiaFac PICTURE "@E 99,999,999.99"
			@ nLin,093 PSAY nDiaLiq PICTURE "@E 99,999,999.99"
			@ nLin,108 PSAY nDiaBru PICTURE "@E 99,999,999.99"
			@ nLin,122 PSAY (nDiaBru*100)/nDiaFac PICTURE "999.99"
			nDiaOpe	:= 0
			nDiaDoc	:= 0
			nDiaFac	:= 0
			nDiaLiq	:= 0
			nDiaBru	:= 0
			dData := LC8->LC8_DATOPE
			nLin+=2
		ENDIF
	ENDDO
	
ELSEIF MV_PAR05 == 2 // por Vendedor
	
	
	aOpe := {}
	DO WHILE LC8->LC8_DATOPE <= MV_PAR02 .AND. !eof() .and. xFilial("LC8")==LC8->LC8_FILIAL
		
		IF LC8->LC8_VEND < MV_PAR03 .OR. LC8->LC8_VEND > MV_PAR04
			DbSkip()
			LOOP
		ENDIF
		aadd(aOpe,{LC8->LC8_VEND+LC8->LC8_NUMOPE,recno()})
		DbSkip()
	ENDDO
	Asort(aOpe,,,{ |x,y| x[1] < y[1] })
	
	SetRegua(len(aOpe))
	cOper := ""
	FOR k := 1 TO len(aOpe)
		IncRegua()
		DbGoto(aOpe[k,2])
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		IF nLin>55
			nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
			nLin++
		ENDIF
		
		IF cOper # substr(aOpe[k,1],1,6)
			cOper := substr(aOpe[k,1],1,6)
			SA3->(DbSeek(xFilial("SA3")+cOper))
			@ nLin++,000 PSAY "Vendedor: " + SA3->A3_COD + " " + SA3->A3_NOME
		ENDIF
		
		SA2->(DbSeek(xFilial("SA2")+LC8->LC8_CODCLI+LC8->LC8_LOJA))
		nRecBruta := (LC8->LC8_VALOPE - LC8->LC8_LIQPAG)
		@ nLin,000 PSAY LC8->LC8_DATOPE
		@ nLin,010 PSAY LC8->LC8_NUMOPE
		@ nLin,017 PSAY LC8->LC8_QTDDOC PICTURE "99999"
		@ nLin,023 PSAY SUBSTR(SA2->A2_NOME,1,22)
		@ nLin,046 PSAY LC8->LC8_FATNEG PICTURE "999.99"
		@ nLin,054 PSAY LC8->LC8_TAXEFE PICTURE "999.99"
		@ nLin,062 PSAY LC8->LC8_FATPER PICTURE "999.99"
		@ nLin,071 PSAY LC8->LC8_PRZMED PICTURE "999.99"		
		@ nLin,078 PSAY LC8->LC8_VALOPE PICTURE "@E 99,999,999.99"
		@ nLin,093 PSAY LC8->LC8_LIQPAG PICTURE "@E 99,999,999.99"
		@ nLin,108 PSAY nRecBruta PICTURE "@E 99,999,999.99"
		@ nLin,122 PSAY (nRecBruta*100)/LC8->LC8_VALOPE PICTURE "999.99"
		nLin++
		
		nTotOpe++
		nOpeOpe++
		nTotDoc	+= LC8->LC8_QTDDOC
		nOpeDoc += LC8->LC8_QTDDOC
		nTotFac	+= LC8->LC8_VALOPE
		nOpeFac	+= LC8->LC8_VALOPE
		nTotLiq	+= LC8->LC8_LIQPAG
		nOpeLiq	+= LC8->LC8_LIQPAG
		nTotBru	+= nRecBruta
		nOpeBru	+= nRecBruta
		
		IF nLin>55
			nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
			nLin++
		ENDIF
		
		IF k == len(aOpe)  // se for ultimo elemento
			lQuebra := .T.
		ELSEIF cOper # substr(aOpe[k+1,1],1,6) // se proximo elemento for outro vendedor
			lQuebra := .T.
		ENDIF
		
		IF lQuebra
			@nLin,000 PSAY "Total"
			@ nLin,010 PSAY nOpeOpe PICTURE "999999"
			@ nLin,017 PSAY nOpeDoc PICTURE "99999"
			@ nLin,078 PSAY nOpeFac PICTURE "@E 99,999,999.99"
			@ nLin,093 PSAY nOpeLiq PICTURE "@E 99,999,999.99"
			@ nLin,108 PSAY nOpeBru PICTURE "@E 99,999,999.99"
			@ nLin,122 PSAY (nOpeBru*100)/nOpeFac PICTURE "999.99"
			nOpeOpe	:= 0	// Total de operacoes por Vendedor
			nOpeDoc	:= 0	// Total de documentos por vendedor
			nOpeFac	:= 0	// Valor total de face por vendedor
			nOpeLiq	:= 0	// Valor total de liquido por vendedor
			nOpeBru	:= 0	// Valor total de receita bruta por vendedor
			nLin+=2
			lQuebra := .F.
		ENDIF
		
		
	NEXT
	
	
ENDIF


// Total geral
IF nLin>55
	nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
	nLin++
ENDIF

@nLin++,000 PSAY replicate("-",132)
@nLin,000 PSAY "Total"
@ nLin,010 PSAY nTotOpe PICTURE "999999"
@ nLin,017 PSAY nTotDoc PICTURE "99999"
@ nLin,078 PSAY nTotFac PICTURE "@E 99,999,999.99"
@ nLin,093 PSAY nTotLiq PICTURE "@E 99,999,999.99"
@ nLin,108 PSAY nTotBru PICTURE "@E 99,999,999.99"
@ nLin,122 PSAY (nTotBru*100)/nTotFac PICTURE "999.99"


SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local aArea:=GetArea()

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)

PutSX1(cPerg,"01","Da Emissao         ?","","","mv_ch1","D",08,0,0,"G","","","","","MV_PAR01","","",""," ","","",""," "," "," "," "," "," ","","","")
PutSX1(cPerg,"02","Ate a Emissao      ?","","","mv_ch2","D",08,0,0,"G","","","","","MV_PAR02","","",""," ","","",""," "," "," "," "," "," ","","","")
PutSX1(cPerg,"03","Do Vendedor        ?","","","mv_ch3","C",06,0,0,"G","","SA3","","","MV_PAR03","","",""," ","","",""," "," "," "," "," "," ","","","")
PutSX1(cPerg,"04","Ate o Vendedor     ?","","","mv_ch4","C",06,0,0,"G","","SA3","","","MV_PAR04","","",""," ","","",""," "," "," "," "," "," ","","","")
PutSX1(cPerg,"05","Imprime            ?","","","mv_ch5","N",01,0,0,"C","","","","","MV_PAR05","Geral","",""," ","Por Vendedor","",""," "," "," "," "," "," ","","","")

RestArea(aArea)

Return
