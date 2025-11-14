/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR03  ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Bordero para conferencia                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR03()

SetPrvt("PAG,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
SetPrvt("nTotBruto,nTotLiqui,cTipope")
ChkTemplate("FAC")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Da Emissao                                            ³
//³ MV_PAR02	Ate a Emissao                                          ³
//³ MV_PAR03	Da Operacao                                            ³
//³ MV_PAR04	Ate a Operacao                                         ³
//³ MV_PAR05	CARTEIRA                                               ³
//³ MV_PAR06	Vias                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR03"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "LC8"
cTitulo		:= "Bordero para Conferencia"
Wnrel		:= "TFACR03"
cDesc1  	:= "Emite Bordero para Conferencia"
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
"    Operacao " + MV_PAR03 + " a " + MV_PAR04
cCabec2		:= ""
NomeProg	:= "TFACR03"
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
Local n:=0

IF aReturn[5]==1  // TELA
	
	cImpG   := space(50)
	cImpN   := ""
	cImpM   := ""
	cImpC   := ""
	
	cImpRet := ""
	cImpPai := ""
	cEject  := ""
	cImpNor := ""
ELSE
	//  MATRICIAL
	cImpG   := SPACE(18)+chr(18)
	cImpN   := chr(18)
	cImpM   := chr(15)
	cImpC   := chr(15)
	
	cImpRet :=  ""
	cImpPai :=  ""
	cEject  :=  ""
ENDIF


DbSelectArea("SA1")  // Sacados de documentos
DbSetOrder(3)		 // A1_CGC
DbSelectArea("SA2")  // Fornecedor de documentos
DbSetOrder(1)		 // A2_COD+A2_LOJA
DbSelectArea("SA3")  // Vendedor
DbSetOrder(1)		 // FILIAL+CODIGO
DbSelectArea("LCA")  // Itens da operacao
DbSetOrder(1)		 // NUMOPE+DOCITE
DbSelectArea("LC8")  // Operacao
DbSetOrder(2)		 // Dtos(LC8_DATOPE)
SetRegua(reccount())


DbSeek(xFilial("LC8")+DTOS(MV_PAR01),.t.)
DO WHILE LC8->LC8_DATOPE <= MV_PAR02 .AND. !eof() .and. xFilial("LC8")==LC8->LC8_FILIAL
	
	IncRegua()
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	IF LC8->LC8_NUMOPE < MV_PAR03 .OR. LC8->LC8_NUMOPE > MV_PAR04
		DbSkip()
		LOOP
	ENDIF
	
	
	FOR n := 1 TO MV_PAR05
		
		m_pag := 1
		ImpCab()
		
		
		DbSelectArea("LCA")
		DbSeek(xFilial("LCA")+LC8->LC8_NUMOPE)
		nTotBruto := 0
		nTotLiqui := 0
		DO WHILE (LC8->LC8_FILIAL+LC8->LC8_NUMOPE == LCA->LCA_FILIAL+LCA->LCA_NUMOPE) .AND. !eof() .and. xFilial("LCA")==LCA->LCA_FILIAL
			
			@ nLin,000 PSAY alltrim(LCA->LCA_NUMDOC)
			@ nLin,007 PSAY alltrim(LCA->LCA_PARDOC) PICTURE "!"
			@ nLin,009 PSAY alltrim(LCA->LCA_BANDOC) PICTURE "!!!"
			@ nLin,014 PSAY LCA->LCA_VENCTO
			@ nLin,023 PSAY LCA->LCA_VALDOC PICTURE "@E 9,999,999.99"
			//@ nLin,041 PSAY LCA->LCA_FLOATI PICTURE "99"
			@ nLin,036 PSAY LCA->LCA_PRAZO PICTURE "999"
			@ nLin,040 PSAY LCA->LCA_CODBCO PICTURE "999"
			@ nLin,045 PSAY LCA->LCA_FATPER PICTURE "@E 999.999999"
			@ nLin,054 PSAY LCA->LCA_VALLIQ PICTURE "@E 99,999,999.99"
			SA1->(DbSeek(xFilial("SA1")+LCA->LCA_CGCSAC))
			@ nLin,069 PSAY LCA_CGCSAC PICTURE "@R 99.999.999/9999-99"
			@ nLin,088 PSAY substr(SA1->A1_NOME,1,29)
			nLin++
			nTotBruto += round(LCA->LCA_VALDOC,2)
			nTotLiqui += round(LCA->LCA_VALLIQ,2)
			DbSkip()
			
			IF nLin > 60
				@ nLin,00 PSAY "Continua na proxima pagina ..."
				ImpCab()
			ENDIF
			
		ENDDO
		
		@nLin++,000 PSAY replicate("_",130)
		@nLin,000 PSAY "Total da Operacao:"
		@ nLin,022 PSAY nTotBruto PICTURE "@E 99,999,999.99"
		@ nLin,054 PSAY nTotLiqui PICTURE "@E 99,999,999.99"
		nLin++
		@nLin,000 PSAY cImpN
		EJECT
	NEXT
	
	
	DbSelectArea("LC8")
	DbSkip()
	
ENDDO


SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return




STATIC FUNCTION ImpCab()
nCol1 := 0
nCol2 := 27
nCol3 := 57
nCol4 := 91


IF m_pag # 1
	EJECT
ENDIF
SETPRC(0,0)
nLin := 0


@nLin,000 PSAY cImpRet+cImpG+padc("Bordero Para Conferencia",32)
nLin+=3

@nLin,000 PSAY cImpM+" " //cCabec1
@nLin,120 PSAY "Pagina " + strzero(m_pag++,3)
nLin++
@nLin,000 PSAY replicate("_",130)
@nLin,000 PSAY " "
nLin+=2


@nLin,00 PSAY cImpN+"EMPRESA: " + SM0->M0_NOME
nLin := nLin+2

SA2->(DbSeek(xFilial("SA2")+LC8->LC8_CODCLI+LC8->LC8_LOJA))

@nLin,nCol1 PSAY cImpM+"Operacao: " + LC8->LC8_NUMOPE
@nLin,nCol2 PSAY "Data: " + DTOC(LC8->LC8_DATOPE)
@nLin,nCol3 PSAY "Fornecedor: " + LC8->LC8_CODCLI+"-"+LC8->LC8_LOJA + " " + SA2->A2_NOME
nLin++

IF m_pag == 2 // Esta imprimindo a 1, mas já incrementou  a pagina
	SA3->(DbSeek(xFilial("SA3")+LC8->LC8_VEND))
	IF LC8->LC8_SITOPE=="0"
		cSitua := "Gravada"
	ELSEIF 	LC8->LC8_SITOPE=="1"
		cSitua := "Aberta"
	ELSEIF 	LC8->LC8_SITOPE=="2"
		cSitua := "Paga"
	ENDIF
	@nLin,nCol1 PSAY "Situacao: " + cSitua
	@nLin,nCol2 PSAY "Vendedor: " + SA3->A3_NOME
	@nLin,nCol4 PSAY "Comissao: " + TRANSFORM(LC8->LC8_PERCOM,"@E 999.99") + "  " + TRANSFORM(LC8->LC8_VALCOM,"@E 9,999.99")
	nLin := nLin+2
	
	@nLin,nCol1 PSAY "Qtde Titulos:     " + STR(LC8->LC8_QTDDOC,5)
	@nLin,nCol2 PSAY "Fator Negociado: " + transform(LC8->LC8_FATNEG,"999.999999")
	@nLin,nCol3 PSAY "Valor da Operacao: " + TRANSFORM(LC8->LC8_VALOPE,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "ISSQN:       " + TRANSFORM(LC8->LC8_VALISS,"@E 99,999,999.99")
	nLin++
	
	@nLin,nCol1 PSAY "Perc.  ISSQN:    " + transform(LC8->LC8_PERISS,"@E 999.99")
	@nLin,nCol2 PSAY "Taxa Efetiva:    " + transform(LC8->LC8_TAXEFE,"999.999999")
	@nLin,nCol3 PSAY "Desp.Comp.Ativo:   " + TRANSFORM(LC8->LC8_DSPATV,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "Ad. Valorem: " + TRANSFORM(LC8->LC8_VALADV,"@E 99,999,999.99")
	nLin++
	
	@nLin,nCol1 PSAY "Perc. Ad-Val:    " + transform(LC8->LC8_PERADV,"@E 999.99")
	@nLin,nCol2 PSAY "Fator Periodo:   " + transform(LC8->LC8_FATPER,"999.999999")
	@nLin,nCol3 PSAY "Liquido Operacao : " + TRANSFORM(LC8->LC8_LIQOPE,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "Despesas:    " + TRANSFORM(LC8->LC8_VALDSP,"@E 99,999,999.99")
	nLin++
	
	@nLin,nCol1 PSAY "Perc. CPMF:      " + transform(LC8->LC8_PERCPM,"@E 999.99")
	@nLin,nCol2 PSAY "Prazo Medio:         " + transform(LC8->LC8_PRZMED,"999.99")
	@nLin,nCol3 PSAY "Abatimentos:       " + TRANSFORM(LC8->LC8_VALABA,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "CPMF:        " + TRANSFORM(LC8->LC8_VALCPM,"@E 99,999,999.99")
	nLin++
	
	@nLin,nCol1 PSAY "Perc.IOF:        " + transform(LC8->LC8_PERIOF,"@E 999.99")
	//@nLin,nCol2 PSAY "Form.Calculo:  " + LC8->LC8_FORCAL
	@nLin,nCol3 PSAY "Acrescimos:        " + TRANSFORM(LC8->LC8_VALACR,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "IOF:         " + TRANSFORM(LC8->LC8_VALIOF,"@E 99,999,999.99")
	nLin++
	
	@nLin,nCol1 PSAY "Perc. Adic. IOF: " + transform(LC8->LC8_PADIOF,"@E 999.99")
	@nLin,nCol4 PSAY "Adic. IOF:   " + TRANSFORM(LC8->LC8_VADIOF,"@E 99,999,999.99")
	nLin++
	
	IF LC8->LC8_TIPOPE == "0"
		cTipoPe := "Acerto"
	ELSEIF LC8->LC8_TIPOPE == "1"
		cTipoPe := "Normal"
	ENDIF
	@nLin,nCol1 PSAY "Tipo Oper.:      " + cTipope
	//@nLin,nCol2 PSAY "Tipo de Calculo: " + IF(LC8->LC8_TIPCAL=="I","Individual","")
	@nLin,nCol3 PSAY "Rec.Pendencia:     " + TRANSFORM(LC8->LC8_RECPEN,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "Liq a Pagar: " + TRANSFORM(LC8->LC8_LIQPAG,"@E 99,999,999.99")
	nLin++
	
	@nLin,nCol1 PSAY "Limite:   " + TRANSFORM(SA2->A2_LCRE,"@E 99,999,999.99")
	@nLin,nCol2 PSAY "Movimentado:  " + TRANSFORM(SA2->A2_VALMOV,"@E 99,999,999.99")
	@nLin,nCol3 PSAY "Aberto:            " + TRANSFORM(SA2->A2_SALDUP,"@E 99,999,999.99")
	@nLin,nCol4 PSAY "Saldo:       " + TRANSFORM(SA2->A2_LCRE-SA2->A2_SALDUP,"@E 99,999,999.99")
	
	nLin+=2
	
ENDIF

// Imprime documentos da operacao
@nLin++,000 PSAY replicate("_",130)
//           1         2         3         4         5         6         7         8         9         0         1         2         3
// 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
nLin++
@nLin++,000 PSAY "Titulo P Bco Vencto     Valor Tit.  Prz Car   Fator.Pr.   Vl Liquido  Sacado"
@nLin++,000 PSAY replicate("_",130)
nLin++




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

PutSx1(cPerg,"01","Da Emissao?","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Ate a Emissao?","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"03","Da Operacao?","","","mv_ch3","C",06,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"04","Ate a Operacao?","","","mv_ch4","C",06,0,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"05","N. de vias ?","","","mv_ch5","N",01,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","","","","")

RestArea(aArea)

Return


