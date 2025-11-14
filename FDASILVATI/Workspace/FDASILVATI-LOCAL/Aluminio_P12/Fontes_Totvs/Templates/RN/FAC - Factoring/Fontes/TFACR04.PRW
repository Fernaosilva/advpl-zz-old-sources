
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR04  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrato de Documentos para Custodia                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR04()

SetPrvt("cPerg,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
SetPrvt("nValDia,nQtdDia,nValTot,nQtdTot,dDataOpe")
ChkTemplate("FAC")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Da Emissao                                             ³
//³ MV_PAR02	Ate a Emissao                                          ³
//³ MV_PAR03	Da Operacao                                            ³
//³ MV_PAR04	Ate a Operacao                                         ³
//³ MV_PAR05	Carteira                                               ³
//³ MV_PAR06 	Tipo da operacao                                       ³
//³ MV_PAR07	Ordem                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR04"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "LC8"
cTitulo		:= "Extrato de Documentos para Custodia"
Wnrel		:= "TFACR04"
cDesc1  	:= "Emite Extrato de Documentos para Custodia"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.    // habilita dicionario
aOrdemIndex := {"Operacao","Vencto+Valor"}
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
DbSelectArea("SA6")  // Banco
DbSetOrder(1)		 // A6_COD+A6_AGENCIA+A6_NUMCON
DbSeek(xFilial("SA6")+MV_PAR05)
DO CASE
	CASE MV_PAR06==1
		cTipoOpe:="Cheques"
	CASE MV_PAR06==2
		cTipoOpe:="Duplicatas"
	CASE MV_PAR06==3
		cTipoOpe:="Cheques e Dupl."
ENDCASE
cCabec1		:= "Emissao " + dtoc(MV_PAR01)+ " a " + dtoc(MV_PAR02) +;
"    Operacao " + MV_PAR03 + " a " + MV_PAR04 +;
"    Carteira " + MV_PAR05 + " " + alltrim(SA6->A6_NOME) +;
"    Tipo: " + cTipoOpe
cCabec2		:= "CNPJ/CPF           Nome do sacado                   Operacao Titulo-Par Data      Vecto            Valor"
NomeProg	:= "TFACR04"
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
nOrdem:=aReturn[8] // Ordem de impressao selecionada pelo usuário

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
Local k:=0

DbSelectArea("SA1")  // Sacados
DbSetOrder(3)		 // A1_CGC
DbSelectArea("LCA")  // Itens da operacao
DbSetOrder(1)		 // LCA_NUMOPE+SX_DOCITE
DbSelectArea("LC8")  // Operacao
DbSetOrder(1)		 // Numero
SetRegua(reccount())

nValDia	:= 0	// Valor total do dia
nQtdDia	:= 0	// Qtde total de titulos do dia
nValTot	:= 0    // Valor total do relatorio
nQtdTot := 0    // Qtde total de titulos do relatorio

IF nOrdem==1  // Por Operacao - normal
	DbSeek(xFilial("LC8")+MV_PAR03,.t.)
	DO WHILE LC8->LC8_NUMOPE <= MV_PAR04 .AND. !eof() .and. xFilial("LC8")==LC8->LC8_FILIAL
		
		IncRegua()
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		IF LC8->LC8_DATOPE < MV_PAR01 .OR. LC8->LC8_DATOPE > MV_PAR02
			DbSkip()
			LOOP
		ENDIF
		
		IF MV_PAR06 # 3 // nao é ambos
			IF (MV_PAR06 == 1 .AND. LC8_TIPDOC#"CH") .OR. (MV_PAR06 == 2 .AND. LC8_TIPDOC#"DP")
				DbSkip()
				LOOP
			ENDIF
		ENDIF
		
		
		IF nLin>55
			nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
			nLin++
		ENDIF
		
		DbSelectArea("LCA")
		DbSeek(xFilial("LCA")+LC8->LC8_NUMOPE)
		DO WHILE (xFilial("LCA")+LC8->LC8_NUMOPE == LCA->LCA_FILIAL+LCA->LCA_NUMOPE) .AND. !eof() .and. xFilial("LCA")==LCA->LCA_FILIAL
			
			IF LCA->LCA_CODBCO # MV_PAR05
				DbSkip()
				LOOP
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho do relatorio. . .                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF nLin>55
				nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
				nLin++
			ENDIF
			
			SA1->(DbSeek(xFilial("SA1")+LCA->LCA_CGCSAC))
			@ nLin,000 PSAY LCA->LCA_CGCSAC PICTURE "@R 99.999.999/9999-99"
			@ nLin,019 PSAY SUBSTR(SA1->A1_NOME,1,32)
			@ nLin,052 PSAY LCA->LCA_NUMOPE PICTURE "999999"
			@ nLin,061 PSAY alltrim(LCA->LCA_NUMDOC)+if(empty(LCA->LCA_PARDOC),"","-"+alltrim(LCA->LCA_PARDOC))
			@ nLin,072 PSAY LC8->LC8_DATOPE
			@ nLin,082 PSAY LCA->LCA_VENCTO
			@ nLin,092 PSAY LCA->LCA_VALDOC PICTURE "@E 9,999,999.99"
			nLin++
			nQtdDia++
			nQtdTot++
			nValDia += LCA->LCA_VALDOC
			nValtot += LCA->LCA_VALDOC
			
			DbSkip()
		ENDDO
		
		
		DbSelectArea("LC8")
		DbSkip()
		
	ENDDO
	
	
ELSEIF nOrdem==2  // Por Vencto e valor, par ajuste do CNAB
	DbSeek(xFilial("LC8")+MV_PAR03,.t.)             
	aVet := {}
	DO WHILE LC8->LC8_NUMOPE <= MV_PAR04 .AND. !eof()  .and. xFilial("LC8")==LC8->LC8_FILIAL
	   
		IF LC8->LC8_DATOPE < MV_PAR01 .OR. LC8->LC8_DATOPE > MV_PAR02
			DbSkip()
			LOOP
		ENDIF
		
		IF MV_PAR06 # 3 // nao é ambos
			IF (MV_PAR06 == 1 .AND. LC8_TIPDOC#"CH") .OR. (MV_PAR06 == 2 .AND. LC8_TIPDOC#"DP")
				DbSkip()
				LOOP
			ENDIF
		ENDIF
		
		
		DbSelectArea("LCA")
		DbSeek(xFilial("LCA")+LC8->LC8_NUMOPE)
		DO WHILE (xFilial("LCA")+LC8->LC8_NUMOPE == LCA->LCA_FILIAL+LCA->LCA_NUMOPE) .AND. !eof() .and. xFilial("LCA")==LCA->LCA_FILIAL
			
			IF LCA->LCA_CODBCO # MV_PAR05
				DbSkip()
				LOOP
			ENDIF
				
			SA1->(DbSeek(xFilial("SA1")+LCA->LCA_CGCSAC))
			AADD(AVET,{LCA->LCA_CGCSAC,SUBSTR(SA1->A1_NOME,1,32),;
			           LCA->LCA_NUMOPE,alltrim(LCA->LCA_NUMDOC)+if(empty(LCA->LCA_PARDOC),"","-"+alltrim(LCA->LCA_PARDOC)),;
			           LC8->LC8_DATOPE,LCA->LCA_VENCTO,LCA->LCA_VALDOC,;
			           DTOS(LCA->LCA_VENCTO)+STRZERO(LCA->LCA_VALDOC,20)})
			
     		nQtdDia++
			nQtdTot++
			nValDia += LCA->LCA_VALDOC
			nValtot += LCA->LCA_VALDOC
			
			DbSkip()
		ENDDO
		
		
		DbSelectArea("LC8")
		DbSkip()
		
	ENDDO
	ASORT(AVET,,,{ |x,y|  x[8] < y[8]})
	                       
	SetRegua(LEN(AVET))
	FOR K := 1 TO LEN(AVET)
	
		IncRegua()
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif

		IF nLin>55
			nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
			nLin++
		ENDIF
		
			@ nLin,000 PSAY AVET[K,1] PICTURE "@R 99.999.999/9999-99"
			@ nLin,019 PSAY AVET[K,2]
			@ nLin,052 PSAY AVET[K,3] PICTURE "999999"
			@ nLin,061 PSAY AVET[K,4]
			@ nLin,072 PSAY AVET[K,5]
			@ nLin,082 PSAY AVET[K,6]
			@ nLin,092 PSAY AVET[K,7] PICTURE "@E 9,999,999.99"
			nLin++
	
	NEXT
	
	
ENDIF

// total geral
IF nLin>55
	nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
	nLin++
ENDIF

@nLin++,000 PSAY replicate("-",132)
@nLin,000 PSAY "Total da carteira: " + transform(nQtdTot,"999") + " titulos"
@nLin,90 PSAY nValTot PICTURE "@E 999,999,999.99"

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
PutSx1(cPerg,"03","Da Operacao        ?","","","mv_ch3","C",06,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"04","Ate a Operacao     ?","","","mv_ch4","C",06,0,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"05","Carteira           ?","","","mv_ch5","C",03,0,0,"G","","BCO","","","mv_par05","","","","","","","","","","","","","","","","","","","")	 
PutSx1(cPerg,"06","Tipo de Operacao   ?","","","mv_ch6","N",01,0,0,"C","","","","","mv_par06","Cheques","Cheques","Cheques","","Duplicatas","Duplicatas","Duplicatas","Ambos","Ambos","Ambos","","","","","","","","","")	

RestArea(aArea)

Return
