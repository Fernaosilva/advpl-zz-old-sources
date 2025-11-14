#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR08  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos em aberto por Fornecedor                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR08()

SetPrvt("CIMPNORM,CIMPREDU,CIMPON,CIMPOFF,cPerg")
SetPrvt("PAG,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
ChkTemplate("FAC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Do Vencimento                                          ³
//³ MV_PAR02	Ate a Vencimento                                       ³
//³ MV_PAR03	Do Fornecedor                                          ³
//³ MV_PAR04	Ate o Fornecedor                                       ³
//³ MV_PAR05	Tipo de documento                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR08"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "SE1"
cTitulo		:= "Titulos em aberto"
Wnrel		:= "TFACR08"
cDesc1  	:= "Emite Titulos em aberto por Fornecedor de documento"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.    // habilita dicionario
aOrdemIndex := NIL    // array ordem de indexacao
lHabilCompr := .T.    // habilita compressao
cTamRelato  := "P"    // "P"=80, "M"=132, "G"=220

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Set Default                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn                 := { "Branco ", 1,"Factoring", 2, 2, 1, "",1}
nLastKey                := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Cabe‡alho do Relatorio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1		:= ""
cCabec2		:= ""
NomeProg	:= "TFACR08"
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
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

aDocs := {"CH e DP","DP","CH","CH.Devolvidos"}
cTitulo += " " + aDocs[mv_par05]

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


#IFDEF TOP
	_cSql2 := "SELECT SE1.E1_NUM,SE1.E1_PREFIXO,SE1.E1_TIPO,SE1.E1_SALDO,SE1.E1_PARCELA,SE1.E1_VENCTO,SE1.E1_VENCREA,SE1.E1_CLIFAC,SE1.E1_LOJFAC,"
	_cSql2 += "SA1.A1_CGC,SA1.A1_NOME "
	_cSql2 += "FROM "+ RetSqlName("SE1") + " SE1, "
	_cSql2 += " "+ RetSqlName("SA1") + " SA1 "
	_cSql2 += "WHERE SE1.E1_CLIENTE = SA1.A1_COD AND "
	_cSql2 += "SE1.E1_LOJA = SA1.A1_LOJA AND "
	_cSql2 += "SE1.E1_SALDO > 0 AND "
	IF mv_par05==1
		_cSql2 += "SE1.E1_TIPO IN ('CH', 'DP') AND "
	ELSEIF mv_par05==3
		_cSql2 += "SE1.E1_TIPO IN ('CH') AND "
	ELSEIF mv_par05==2
		_cSql2 += "SE1.E1_TIPO IN ('DP') AND "
	ELSEIF mv_par05==4
		_cSql2 += "SE1.E1_TIPO IN ('CH') AND "
		_cSql2 += "SE1.E1_PREFIXO = 'DEV' AND "
	ENDIF
	_cSql2 += "SE1.E1_VENCREA BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "' AND "
	_cSql2 += "SE1.E1_CLIFAC BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
	_cSql2 += "SE1.E1_FILIAL = '" + XFILIAL("SE1") + "' AND "
	_cSql2 += "SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' AND "
	_cSql2 += "SE1.D_E_L_E_T_ <> '*' AND "
	_cSql2 += "SA1.D_E_L_E_T_ <> '*' "
	_cSql2 += "ORDER BY SE1.E1_CLIFAC,SE1.E1_LOJFAC,SE1.E1_VENCREA"
	
	
	TCQUERY _cSql2 NEW ALIAS "TIT"
	DbSelectArea("TIT")
	DbGoTop()
	SETREGUA(1000)
	
	cCliente := TIT->E1_CLIFAC+TIT->E1_LOJFAC
	nSaldoCli :=0	// saldo do cliente
	nSaldoTot :=0   // saldo total
	
	
	DO WHILE !eof()
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		INCREGUA()
		
		IF nLin>55
			IF mv_par05==4  // DEVOLVIDOS
				cCabec1		:= "Pref Numero Par Tp Vencimento        Saldo  Sacado"
				nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
				
			ELSE
				cCabec1 := "Fornecedor " + SUBSTR(cCliente,1,6) + " - " + alltrim(POSICIONE("SA2",1,XFILIAL("SA2")+cCliente,"A2_NOME"))
				cCabec2		:= "Pref Numero Par Tp Vencimento        Saldo  Sacado"
				nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
				
			ENDIF
			nLin++
		ENDIF
		
		@nLin,000 PSAY TIT->E1_PREFIXO
		@nLin,005 PSAY TIT->E1_NUM
		@nLin,013 PSAY TIT->E1_PARCELA
		@nLin,016 PSAY TIT->E1_TIPO
		@nLin,021 PSAY DTOC(STOD(TIT->E1_VENCREA))
		@nLin,030 PSAY TIT->E1_SALDO PICTURE "@E 9,999,999.99"
		@nLin,044 PSAY alltrim(transform(TIT->A1_CGC,"@R 99.999.9999999-99")) + " " + substr(TIT->A1_NOME,1,25)
		nLin++
		nSaldoCli += TIT->E1_SALDO
		nSaldoTot += TIT->E1_SALDO
		
		DbSkip()
		
		IF cCliente#TIT->E1_CLIFAC+TIT->E1_LOJFAC
			cCliente := TIT->E1_CLIFAC+TIT->E1_LOJFAC
			@nLin++,000 PSAY replicate("_",80)
			@nLin,000 PSAY "TOTAL EM ABERTO"
			@nLin,028 PSAY nSaldoCli PICTURE "@E 999,999,999.99"
			nSaldoCli := 0
			IF mv_par05==4  // DEVOLVIDOS
				nLin+=2
				IF !eof()
					@nLin,000 PSAY "Fornecedor " + SUBSTR(cCliente,1,6) + " - " + alltrim(POSICIONE("SA2",1,XFILIAL("SA2")+cCliente,"A2_NOME"))
					nLin++
				ENDIF
			ELSE
				nLin := 80
			ENDIF
		ENDIF
		
	ENDDO
	                       
	IF nSaldoTot>0
	@nLin,000 PSAY "TOTAL GERAL EM ABERTO "
	@nLin,028 PSAY nSaldoTot PICTURE "@E 999,999,999.99"
	ENDIF
	
	DbSelectArea("TIT")
	DbCloseArea()
	
#ELSE
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	DbSelectArea("SE1")
	DBOrderNickName("FACE101")  // clifac+lojfac+STATUS+VENCREA
	DbSeek(xFilial("SE1")+mv_par03,.t.)
	SETREGUA(1000)
	
	// verificar se tem em aberto
	cCliente := SE1->E1_CLIFAC+SE1->E1_LOJFAC
	nSaldoCli :=0	// saldo do cliente
	nSaldoTot :=0   // saldo total
	
	
	DO WHILE SE1->E1_CLIFAC<=mv_par03 .AND. !eof() .and. xFilial("SE1")==SE1->E1_FILIAL
		
		// Valida se esta em aberto
		IF SE1->E1_STATUS#"A"
			DbSkip()
			LOOP
		ENDIF
		
		// valida parametro de vencimento
		IF SE1->E1_VENCREA<mv_par01 .or. SE1->E1_VENCREA>mv_par02
			DbSkip()
			LOOP
		ENDIF
		
		// Valida parametro tipo CH E DP
		IF mv_par05==1 .AND. !SE1->E1_TIPO$"CH $DP "
			DbSkip()
			LOOP
		ENDIF
		
		// Valida parametro tipo CH
		IF mv_par05==3 .AND. !SE1->E1_TIPO$"CH "
			DbSkip()
			LOOP
		ENDIF
		
		// Valida parametro tipo DP
		IF mv_par05==2 .AND. !SE1->E1_TIPO$"DP "
			DbSkip()
			LOOP
		ENDIF
		
		// Valida parametro tipo CH DEVOLVIDO
		IF mv_par05==5 .AND. !SE1->E1_TIPO$"CH " .AND. SE1->E1_PREFIXO#"DEV"
			DbSkip()
			LOOP
		ENDIF
		
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		INCREGUA()
		
		IF nLin>55
			IF mv_par05==4  // DEVOLVIDOS
				cCabec1		:= "Pref Numero Par Tp Vencimento        Saldo  Sacado"
				nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
				
			ELSE
				cCabec1 := "Fornecedor " + SUBSTR(cCliente,1,6) + " - " + alltrim(POSICIONE("SA2",1,XFILIAL("SA2")+cCliente,"A2_NOME"))
				cCabec2		:= "Pref Numero Par Tp Vencimento        Saldo  Sacado"
				nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
				
			ENDIF
			nLin++
		ENDIF
		
		SA1->(DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
		@nLin,000 PSAY SE1->E1_PREFIXO
		@nLin,005 PSAY SE1->E1_NUM
		@nLin,013 PSAY SE1->E1_PARCELA
		@nLin,016 PSAY SE1->E1_TIPO
		@nLin,021 PSAY DTOC(SE1->E1_VENCREA)
		@nLin,030 PSAY SE1->E1_SALDO PICTURE "@E 9,999,999.99"
		@nLin,044 PSAY alltrim(transform(SA1->A1_CGC,"@R 99.999.9999999-99")) + " " + substr(SA1->A1_NOME,1,25)
		nLin++
		nSaldoCli += SE1->E1_SALDO
		nSaldoTot += SE1->E1_SALDO
		
		DbSkip()
		
		IF cCliente#SE1->E1_CLIFAC+SE1->E1_LOJFAC
			cCliente := SE1->E1_CLIFAC+SE1->E1_LOJFAC
			@nLin++,000 PSAY replicate("_",80)
			@nLin,000 PSAY "TOTAL EM ABERTO"
			@nLin,028 PSAY nSaldoCli PICTURE "@E 999,999,999.99"
			nSaldoCli := 0
			IF mv_par05==4  // DEVOLVIDOS
				nLin+=2
				IF !eof()
					@nLin,000 PSAY "Fornecedor " + SUBSTR(cCliente,1,6) + " - " + alltrim(POSICIONE("SA2",1,XFILIAL("SA2")+cCliente,"A2_NOME"))
					nLin++
				ENDIF
			ELSE
				nLin := 80
			ENDIF
		ENDIF
		
	ENDDO
	
	IF nSaldoTot>0
	@nLin,000 PSAY "TOTAL GERAL EM ABERTO "
	@nLin,028 PSAY nSaldoTot PICTURE "@E 999,999,999.99"
	ENDIF
	
	
	
	
#ENDIF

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

PutSx1(cPerg,"01","Do Vencimento      ?","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"02","Ate a Vencimento   ?","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"03","Do Fornecedor      ?","","","mv_ch3","C",06,0,0,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"04","Ate o Fornecedor   ?","","","mv_ch4","C",06,0,0,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"05","Tipo de Documento  ?","","","mv_ch5","N",01,0,0,"C","","","","","mv_par05","Cheque e Duplicata","Cheque e Duplicata","Cheque e Duplicata","","Duplicata","Duplicata","Duplicata","CH.Devolvido","CH.Devolvido","CH.Devolvido","","","","","","","","","")	

RestArea(aArea)

Return
