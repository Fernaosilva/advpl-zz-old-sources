/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR09  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Comissao sobre Operacoes                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR09()

SetPrvt("CIMPNORM,CIMPREDU,CIMPON,CIMPOFF,cPerg")
SetPrvt("PAG,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
SetPrvt("nTotOpe,nTotDoc,nTotFac,nTotLiq,nTotCom")
SetPrvt("nOpeOpe,nOpeDoc,nOpeFac,nOpeLiq,nOpeCom")
ChkTemplate("FAC")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Da Emissao                                             ³
//³ MV_PAR02	Ate a Emissao                                          ³
//³ MV_PAR03    Do Vendedor                                            ³
//³ MV_PAR04    Ate o Vendedor                                         ³                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR09"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "LC8"
cTitulo		:= "Comissao sobre Operacoes"
Wnrel		:= "TFACR09"
cDesc1  	:= "Emite Comissao sobre Operacoes"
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
cCabec2		:= "Data      Ope     Qtde Cliente                    Valor Face  Valor Liquido  Valor Comissao  % Face   % Liq"
NomeProg	:= "TFACR09"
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

If nLastKey == 27
	Set Device to Screen
	Return
Endif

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
DbSetOrder(1)		 // Codigo
DbSelectArea("LC8")  // Operacao
DbSetOrder(2)		 // Dtos(LC8_DATOPE)


nTotOpe	:= 0	// Total de operacoes
nTotDoc	:= 0	// Total de documentos
nTotFac	:= 0	// Valor total de face
nTotLiq	:= 0	// Valor total de liquido
nTotCom	:= 0	// Valor total de receita bruta
nOpeOpe	:= 0	// Total de operacoes do Vendedor
nOpeDoc	:= 0	// Total de documentos do Vendedor
nOpeFac	:= 0	// Valor total de face do Vendedor
nOpeLiq	:= 0	// Valor total de liquido do Vendedor
nOpeCom	:= 0	// Valor total de receita bruta do Vendedor
lQuebra := .F.  // Quebra por Vendedor


DbSeek(xFilial("LC8")+DTOS(MV_PAR01),.t.)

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
	nRecBruta := (LC8->LC8_VALOPE - LC8->LC8_LIQOPE)
	@ nLin,000 PSAY LC8->LC8_DATOPE
	@ nLin,010 PSAY LC8->LC8_NUMOPE
	@ nLin,017 PSAY LC8->LC8_QTDDOC PICTURE "99999"
	@ nLin,023 PSAY SUBSTR(SA2->A2_NOME,1,22)
	@ nLin,047 PSAY LC8->LC8_VALOPE PICTURE "@E 99,999,999.99"
	@ nLin,062 PSAY LC8->LC8_LIQOPE PICTURE "@E 99,999,999.99"
	@ nLin,078 PSAY LC8->LC8_VALCOM PICTURE "@E 99,999,999.99"
	@ nLin,093 PSAY (LC8->LC8_VALCOM*100)/LC8->LC8_VALOPE PICTURE "999.99"
	@ nLin,101 PSAY (LC8->LC8_VALCOM*100)/LC8->LC8_LIQOPE PICTURE "999.99"
	
	nLin++
	
	nTotOpe++
	nOpeOpe++
	nTotDoc	+= LC8->LC8_QTDDOC
	nOpeDoc += LC8->LC8_QTDDOC
	nTotFac	+= LC8->LC8_VALOPE
	nOpeFac += LC8->LC8_VALOPE
	nTotLiq	+= LC8->LC8_LIQOPE
	nOpeLiq += LC8->LC8_LIQOPE
	nTotCom	+= LC8_VALCOM
	nOpeCom += LC8_VALCOM
	
	IF nLin>55
		nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
		nLin++
	ENDIF
	
	IF k == len(aOpe)  // se for ultimo elemento
		lQuebra := .T.
	ELSEIF cOper # substr(aOpe[k+1,1],1,6) // se proximo elemento for outro Vendedor
		lQuebra := .T.
	ENDIF
	
	IF lQuebra
		@nLin,000 PSAY "Total Oper."
		@ nLin,012 PSAY nOpeOpe PICTURE "9999"
		@ nLin,017 PSAY nOpeDoc PICTURE "99999"
		@ nLin,047 PSAY nOpeFac PICTURE "@E 99,999,999.99"
		@ nLin,062 PSAY nOpeLiq PICTURE "@E 99,999,999.99"
		@ nLin,078 PSAY nOpeCom PICTURE "@E 99,999,999.99"
		@ nLin,093 PSAY (nOpeCom*100)/nOpeFac PICTURE "999.99"
		@ nLin,101 PSAY (nOpeCom*100)/nOpeLiq PICTURE "999.99"
		
		nOpeOpe	:= 0	// Total de operacoes do Vendedor
		nOpeDoc	:= 0	// Total de documentos do Vendedor
		nOpeFac	:= 0	// Valor total de face do Vendedor
		nOpeLiq	:= 0	// Valor total de liquido do Vendedor
		nOpeCom	:= 0	// Valor total de receita bruta do Vendedor
		nLin+=2
		lQuebra := .F.
	ENDIF
	
	
NEXT



// Total geral
IF nLin>55
	nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
	nLin++
ENDIF

@nLin++,000 PSAY replicate("-",132)
@nLin,000 PSAY "Total"
@ nLin,012 PSAY nTotOpe PICTURE "9999"
@ nLin,017 PSAY nTotDoc PICTURE "99999"
@ nLin,047 PSAY nTotFac PICTURE "@E 99,999,999.99"
@ nLin,062 PSAY nTotLiq PICTURE "@E 99,999,999.99"
@ nLin,078 PSAY nTotCom PICTURE "@E 99,999,999.99"
@ nLin,093 PSAY (nTotCom*100)/nTotFac PICTURE "999.99"
@ nLin,101 PSAY (nTotCom*100)/nTotLiq PICTURE "999.99"


SET DEVICE TO SCREEN

If aReturn[5] == 1
	Set Printer To
	DbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
return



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
Local aArea:= GetArea()
dbSelectArea("SX1")
dbSetOrder(1)

PutSx1(cPerg,"01","Da Emissao         ?","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"02","Ate a Emissao      ?","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"03","Do Vendedor        ?","","","mv_ch3","C",06,0,0,"G","","SA3","","","mv_par03","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"04","Ate o Vendedor     ?","","","mv_ch4","C",06,0,0,"G","","SA3","","","mv_par04","","","","","","","","","","","","","","","","","","","")	
       
RestArea(aArea)

Return
