/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR06  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aquisicoes no Periodo                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
Template Function TFACR06()

SetPrvt("cPerg,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO,cTipoDoc")
SetPrvt("nTotDoc,nTotDes,nTotAba")
SetPrvt("nTotAcr,nTotFac,nTotPen")
SetPrvt("nTotAti,nTotIof,nTotAdv,nTotCpm,nTotIss,nTotLiq,nTotAdIOF")
SetPrvt("nDiaAcr,nDiaFac,nDiaPen")
SetPrvt("nDiaAti,nDiaIof,nDiaAdv,nDiaCpm,nDiaIss,nDiaLiq,nDiaAdIof")
ChkTemplate("FAC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Da Emissao                                             ³
//³ MV_PAR02	Ate a Emissao                                          ³
//³ MV_PAR03	Do Vendedor                                            ³
//³ MV_PAR04	Ate o Vendedor                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR06"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "LC8"
cTitulo		:= "Aquisicoes no Periodo por Data"
Wnrel		:= "TFACR06"
cDesc1  	:= "Emite Aquisicoes no Periodo por Data"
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
cCabec1		:= "Data      Ope    St Cliente                  Qtd  Tx.Efe  Ft.Nom  Ft.Per  Prz.Med    Valor Face  Comp.Ativo  Ad-Valorem    Vlr ISSQN"
cCabec2		:= "Tipo               Vendedor                      Despesa  Abatim  Acresc. Pendenc.   Vlr IOF        CPMF     Adic. IOF     Liq a Pagar"
NomeProg	:= "TFACR06"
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

DbSelectArea("SA2")  // Cliente
DbSetOrder(1)		 // A2_COD+A2_LOJA
DbSelectArea("SA3")  // Vendedores
DbSetOrder(1)		 // VEND
DbSelectArea("LC8")  // Operacao
DbSetOrder(2)		 // Dtos(LC8_DATOPE)
SetRegua(reccount())


nTotDoc	:= 0	// Total de documentos
nTotDes	:= 0    // Total de despesas
nTotAba	:= 0    // Total de abatimentos
nTotAcr	:= 0    // Total de acrescimos
nTotFac	:= 0	// Total do valor de face
nTotPen	:= 0    // Total de Pendencias
nTotAti	:= 0    // Total da compra do ativo
nTotIof := 0    // Total de IOF
nTotAdIOF := 0 // total adicional de IOF
nTotAdv	:= 0    // Total de ad-valorem
nTotCpm	:= 0    // Total de cpmf
nTotIss	:= 0    // Total de ISS
nTotLiq := 0    // Total de Liquido a Pagar

nDiaDoc	:= 0	// Total de documentos dia
nDiaDes	:= 0    // Total de despesas dia
nDiaAba	:= 0    // Total de abatimentos dia
nDiaAcr	:= 0    // Total de acrescimos dia
nDiaFac	:= 0	// Total do valor de face dia
nDiaPen	:= 0    // Total de Pendencias dia
nDiaAti	:= 0    // Total da compra do ativo dia
nDiaIof := 0    // Total de IOF dia
nDiaAdIof := 0 // total de iof adicional no dia
nDiaAdv	:= 0    // Total de ad-valorem dia
nDiaCpm	:= 0    // Total de cpmf dia
nDiaIss	:= 0    // Total de ISS dia
nDiaLiq := 0    // Total de Liquido a Pagar dia
lDataimp:=.T.

DbSeek(xFilial("LC8")+DTOS(MV_PAR01),.t.)

dData := LC8->LC8_DATOPE
DO WHILE LC8->LC8_DATOPE <= MV_PAR02 .AND. !eof() .and. xFilial("LC8")==LC8->LC8_FILIAL
	
	IncRegua()
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	IF LC8->LC8_VEND < MV_PAR03 .OR. LC8->LC8_VEND > MV_PAR04
		DbSkip()
		LOOP
	ENDIF
	
	IF nLin>55
		nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
		nLin++
	ENDIF
	
	SA2->(DbSeek(xFilial("SA2")+LC8->LC8_CODCLI+LC8->LC8_LOJA))
	IF lDataimp
		@ nLin,000 PSAY "Data: " + DTOC(LC8->LC8_DATOPE)
		lDataimp:=.F.
	EndIf
	nLin++
	@ nLin,000 PSAY LC8->LC8_NUMOPE
	@ nLin,007 PSAY LC8->LC8_SITOPE
	@ nLin,010 PSAY SUBSTR(SA2->A2_NOME,1,22)
	@ nLin,043 PSAY LC8->LC8_QTDDOC PICTURE "99999"
	@ nLin,050 PSAY LC8->LC8_TAXEFE PICTURE "999.99"
	@ nLin,058 PSAY LC8->LC8_FATNEG PICTURE "999.99"
	@ nLin,066 PSAY LC8->LC8_FATPER PICTURE "999.99"
	@ nLin,075 PSAY LC8->LC8_PRZMED PICTURE "999.99"
	@ nLin,082 PSAY LC8->LC8_VALOPE PICTURE "@E 99,999,999.99"
	@ nLin,097 PSAY LC8->LC8_DSPATV PICTURE "@E 999,999.99"
	@ nLin,109 PSAY LC8->LC8_VALADV PICTURE "@E 999,999.99"
	@ nLin,119 PSAY LC8->LC8_VALISS PICTURE "@E 99,999,999.99"
	nLin++
	
	DO CASE
		CASE LC8->LC8_TIPDOC == "0"
			cTipDoc := "Cheque"
		CASE LC8->LC8_TIPDOC == "1"
			cTipDoc := "Duplicata"
	ENDCASE
	
	SA3->(DbSeek(xFilial("SA3")+LC8->LC8_VEND))
	@ nLin,000 PSAY cTipDoc
	@ nLin,020 PSAY SUBSTR(SA3->A3_NOME,1,22)
	@ nLin,049 PSAY LC8->LC8_VALDSP PICTURE "@E 9999.99"
	@ nLin,057 PSAY LC8->LC8_VALABA PICTURE "@E 9999.99"
	@ nLin,065 PSAY LC8->LC8_VALACR PICTURE "@E 9999.99"
	@ nLin,069 PSAY LC8->LC8_RECPEN PICTURE "@E 99,999,999.99"
	@ nLin,086 PSAY LC8->LC8_VALIOF PICTURE "@E 999,999.99"
	@ nLin,098 PSAY LC8->LC8_VALCPM PICTURE "@E 999,999.99"
	@ nLin,110 PSAY LC8->LC8_VADIOF PICTURE "@E 999,999.99"	
	@ nLin,120 PSAY LC8->LC8_LIQPAG PICTURE "@E 99,999,999.99"
	
	nLin++
	
	nTotDoc	+= LC8->LC8_QTDDOC
	nTotDes	+= LC8->LC8_VALDSP
	nTotAba	+= LC8->LC8_VALABA
	nTotAcr	+= LC8->LC8_VALACR
	nTotFac	+= LC8->LC8_VALOPE
	nTotPen	+= LC8->LC8_RECPEN
	nTotAti	+= LC8->LC8_DSPATV
	nTotIof += LC8->LC8_VALIOF
	nTotAdIOF+= LC8->LC8_VADIOF
	nTotAdv	+= LC8->LC8_VALADV
	nTotCpm	+= LC8->LC8_VALCPM
	nTotIss	+= LC8->LC8_VALISS
	nTotLiq += LC8->LC8_LIQPAG
	
	nDiaDoc	+= LC8->LC8_QTDDOC
	nDiaDes	+= LC8->LC8_VALDSP
	nDiaAba	+= LC8->LC8_VALABA
	nDiaAcr	+= LC8->LC8_VALACR
	nDiaFac	+= LC8->LC8_VALOPE
	nDiaPen	+= LC8->LC8_RECPEN
	nDiaAti	+= LC8->LC8_DSPATV
	nDiaIof += LC8->LC8_VALIOF
	nDiaAdIof += LC8->LC8_VADIOF
	nDiaAdv	+= LC8->LC8_VALADV
	nDiaCpm	+= LC8->LC8_VALCPM
	nDiaIss	+= LC8->LC8_VALISS
	nDiaLiq += LC8->LC8_LIQPAG
	
	DbSkip()
	
	// Total do dia
	IF dData#LC8->LC8_DATOPE
		@nLin,000 PSAY "Subtotal"
		@ nLin,043 PSAY nDiaDoc PICTURE "99999"
		@ nLin,082 PSAY nDiaFac PICTURE "@E 99,999,999.99"
		@ nLin,097 PSAY nDiaAti PICTURE "@E 999,999.99"
		@ nLin,109 PSAY nDiaAdv PICTURE "@E 999,999.99"
		@ nLin,119 PSAY nDiaISS PICTURE "@E 99,999,999.99"
		nLin++
		@ nLin,049 PSAY nDiaDes   PICTURE "@E 9999.99"
		@ nLin,057 PSAY nDiaAba   PICTURE "@E 9999.99"
		@ nLin,065 PSAY nDiaAcr   PICTURE "@E 9999.99"
		@ nLin,068 PSAY nDiaPen   PICTURE "@E 99,999,999.99"
		@ nLin,086 PSAY nDiaIof   PICTURE "@E 999,999.99"
		@ nLin,098 PSAY nDiaCpm   PICTURE "@E 999,999.99"
		@ nLin,110 PSAY nDiaAdIof PICTURE "@E 999,999.99"		
		@ nLin,120 PSAY nDiaLiq   PICTURE "@E 99,999,999.99"
		nDiaDoc	:= 0
		nDiaDes	:= 0
		nDiaAba	:= 0
		nDiaAcr	:= 0
		nDiaFac	:= 0
		nDiaPen	:= 0
		nDiaAti	:= 0
		nDiaIof := 0
		nDiaAdIof:=0
		nDiaAdv	:= 0
		nDiaCpm	:= 0
		nDiaIss	:= 0
		nDiaLiq := 0
		dData := LC8->LC8_DATOPE
		lDataimp:=.T.
		nLin+=2
	ENDIF
	
	
ENDDO



// Total geral
IF nLin>55
	nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
	nLin++
ENDIF

@nLin++,000 PSAY replicate("-",132)
@nLin,000 PSAY "Total"
@ nLin,043 PSAY nTotDoc PICTURE "99999"
@ nLin,082 PSAY nTotFac PICTURE "@E 99,999,999.99"
@ nLin,097 PSAY nTotAti PICTURE "@E 999,999.99"
@ nLin,109 PSAY nTotAdv PICTURE "@E 999,999.99"
@ nLin,119 PSAY nTotISS PICTURE "@E 99,999,999.99"
nLin++
@ nLin,049 PSAY nTotDes PICTURE "@E 9999.99"
@ nLin,057 PSAY nTotAba PICTURE "@E 9999.99"
@ nLin,065 PSAY nTotAcr PICTURE "@E 9999.99"
@ nLin,068 PSAY nTotPen PICTURE "@E 99,999,999.99"
@ nLin,086 PSAY nTotIof PICTURE "@E 999,999.99"
@ nLin,098 PSAY nTotCpm PICTURE "@E 999,999.99"
@ nLin,110 PSAY nTotAdIOF PICTURE "@E 999,999.99"
@ nLin,120 PSAY nTotLiq PICTURE "@E 99,999,999.99"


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

PutSx1(cPerg,"01","Da Emissao         ?","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"02","Ate a Emissao      ?","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"03","Do Vendedor        ?","","","mv_ch3","C",06,0,0,"G","","SA3","","","mv_par03","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"04","Ate o Vendedor     ?","","","mv_ch4","C",06,0,0,"G","","SA3","","","mv_par04","","","","","","","","","","","","","","","","","","","")	

RestArea(aArea)
Return
