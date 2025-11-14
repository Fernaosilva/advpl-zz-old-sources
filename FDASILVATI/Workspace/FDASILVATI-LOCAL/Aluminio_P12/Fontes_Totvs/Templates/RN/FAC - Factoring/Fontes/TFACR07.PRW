#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR07  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrato de Carteiras por Recebimento                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR07()

SetPrvt("cPerg,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
SetPrvt("nTotTit,nTotVal,nTotRec,nTotMul,nTotJur")
SetPrvt("nVl,nDc,nJr,nMt,cTit")
ChkTemplate("FAC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                         ³
//³ MV_PAR01	Do Recebimento                                         ³
//³ MV_PAR02	Ate a recebimento                                      ³
//³ MV_PAR03	Do Fornecedor                                          ³
//³ MV_PAR04	Ate o Fornecedor                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR07"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "SE5"
cTitulo		:= "Extrato de Carteiras por Recebimento"
Wnrel		:= "TFACR07"
cDesc1  	:= "Emite Extrato de Carteiras por Recebimento"
cDesc2  	:= "So considera baixa de duplicatas"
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
cCabec1		:= ""
cCabec2		:= "Dt.Recto Sacado                                               Titulo   Cart  Valor.Titulo  Vl.Recebido  Multa   Juro Tp  Venc.Ori"
NomeProg	:= "TFACR07"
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
Local c :=0 
Local K :=0

DbSelectArea("SA1")  // Sacados
DbSetOrder(1)		 // A1_COD+A1_LOJA
DbSelectArea("LC8")  // Operacao
DbSetOrder(1)		 // NUMOPE
DbSelectArea("LCA")  // Itens da Operacao
DbSetOrder(1)		 // NUMOPE+DOCITE
DbSelectArea("SE1")  // Receber
DbSetOrder(2)		 // E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
DbSelectArea("SE5")  // Mov bancaria
DbSetOrder(7)		 // E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
SetRegua(reccount())


nTotTit	:= 0	// Qtde total de titulos
nTotVal	:= 0	// Total do valor
nTotRec	:= 0    // Total de recebido
nTotMul	:= 0    // Total de multa
nTotJur := 0    // Total de juros


#IFDEF TOP
	// considera apenas duplicatas
	//  se for cancelado a baixa nao considera SE5->E5_SITUACA <> "C"
	_cSql := "SELECT SE5.E5_DATA,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA,SE5.E5_TIPO,SE5.E5_SEQ, "
	_cSql += "MAX(SE5.E5_FILIAL) AS E5_FILIAL,MAX(SE5.E5_RECPAG) AS E5_RECPAG, MAX(SE5.E5_TIPODOC) AS E5_TIPODOC, "
	_cSql += "MAX(SE5.E5_VALOR) AS E5_VALOR, MAX(SE5.E5_MOTBX)AS E5_MOTBX "
	_cSql += "FROM "+ RetSqlName("SE5") + " SE5 "
	_cSql += "WHERE SE5.E5_TIPODOC = 'VL' AND "
	_cSql += "SE5.E5_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND "
	_cSql += "SE5.E5_SITUACA <> 'C'  AND "
	_cSql += "SE5.E5_FILIAL = '" + XFILIAL("SE5") + "' AND "
	_cSql += "SE5.D_E_L_E_T_ <> '*' "
	_cSql += "GROUP BY SE5.E5_DATA,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA,SE5.E5_TIPO,SE5.E5_SEQ "
	_cSql += "ORDER BY SE5.E5_DATA,SE5.E5_CLIFOR,SE5.E5_LOJA,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA,SE5.E5_TIPO,SE5.E5_SEQ"
	
	
	TCQUERY _cSql NEW ALIAS "MOV"
	
	DbSelectArea("MOV")
	DbGoTop()
	
	
	aVetor := {}
	DO WHILE !eof()
		
		nVl	:= 0  // Total Recebido
		nDc	:= 0  // Valor de Desconto
		nJr	:= 0  // Valor de Juros
		nMt	:= 0  // Valor de Multa
		cTit	:= MOV->E5_CLIFOR+MOV->E5_LOJA+MOV->E5_PREFIXO+MOV->E5_NUMERO+MOV->E5_PARCELA+MOV->E5_TIPO
		cMot    := MOV->E5_MOTBX
		cKey := MOV->E5_PREFIXO+MOV->E5_NUMERO+MOV->E5_PARCELA+MOV->E5_TIPO+MOV->E5_CLIFOR+MOV->E5_LOJA+MOV->E5_SEQ
		
		DbSelectArea("SE5")
		DbSetOrder(7)		 // E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
		DbSeek(xFilial("SE5")+cKey)
		DO WHILE SE5->E5_FILIAL==xFilial("SE5")  .and.;
			cKey == SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_SEQ .AND.;
			!eof()
			
			IF SE5->E5_SITUACA == 'C'
				DbSkip()
				LOOP
			ENDIF
			
			IF SE5->E5_TIPODOC == "ES"      // estorno
				nVl -= SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "VL"     // valor
				nVl += SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "DC"  // desconto
				nDC += SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "JR"     // juro
				nJR += SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "MT"           // multa
				nMT += SE5->E5_VALOR
			ENDIF
			cParcela := SE5->E5_PARCELA
			cDataSE5 := SE5->E5_DATA
			cCliente := SE5->E5_CLIFOR+SE5->E5_LOJA
			cNumero  := SE5->E5_NUMERO
			cMot     := SE5->E5_MOTBX
			
			
			DbSkip()
			
		ENDDO
		
		// posiciona titulo a receber
		SE1->(DbSeek(xFilial("SE1")+cTit))
		
		IF nVl # 0 .AND. (SE1->E1_CLIFAC >= MV_PAR03 .AND. SE1->E1_CLIFAC  <= MV_PAR04)
			
			
			// posiciona operacao
			LC8->(DbSeek(xFilial("LC8")+substr(SE1->E1_OPEITE,1,6)))
			// posiciona item operacao
			LCA->(DbSeek(xFilial("LCA")+SE1->E1_OPEITE))
			
			SA1->(DbSeek(xFilial("SA1")+cCliente))
			
			
			aadd(aVetor,{SE1->E1_CLIFAC+SE1->E1_LOJFAC,stod(MOV->E5_DATA),transform(SA1->A1_CGC,"@R 99.999.999/9999-99") + " " + SUBSTR(SA1->A1_NOME,1,26),SE1->E1_CLIFAC,;
			alltrim(cNumero) + IF(EMPTY(cParcela),"","-" + cParcela),;
			LCA->LCA_CODBCO,SE1->E1_VALOR,nVl,nMt,nJr,cMot,SE1->E1_VENCTO,SE1->E1_CLIFAC+SE1->E1_LOJFAC+MOV->E5_DATA})
			
			// 01 CLIENTE+LOJA
			// 02 E5_DATA
			// 03 SACADO
			// 04 CLIFAC
			// 05 TITULO
			// 06 CODBCO
			// 07 VALOR DO TITULO
			// 08 VALOR BAIXADO
			// 09 MULTA
			// 10 JUROS
			// 11 MOTIVO
			// 12 VENCTO
			// 13 CLIENTE+LOJA=DTOS(E5_DATA) para classificar vetor
		ENDIF
		
		
		DbSelectArea("MOV")
		DbSkip()
		
	ENDDO
	DbSelectArea("MOV")
	DbCloseArea()
	
	
#ELSE
	
	aTitulos := {}
	DbSelectArea("SE5")
	DbSetOrder(1) //DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_NUMCHEQ
	DbSeek(xFilial("SE5")+DTOS(mv_par01),.T.)
	WHILE SE5->E5_DATA<=mv_par02 .and. !eof() .and. xFilial("SE5")==SE5->E5_FILIAL
		
		IF SE5->E5_SITUACA=="C"
			DbSkip()
			LOOP
		ENDIF
		                   
		/*
		IF SE5->E5_TIPO#"DP "
			DbSkip()
			LOOP
		ENDIF
		*/
		
		IF SE5->E5_TIPODOC#"VL"
			DbSkip()
			LOOP
		ENDIF
		
		
		nPos := Ascan(aTitulos,{|x| x[1] == DTOS(SE5->E5_DATA)+SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_SEQ})
		IF nPos==0
			aadd(aTitulos,{dtos(SE5->E5_DATA)+SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_SEQ,;
			SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO,;
			SE5->E5_MOTBX,;
			SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_SEQ})
		ENDIF
		DbSkip()
	END
	asort(aTitulos,,,{|x,y| x[1] < y[1]})  // Ordena
	
	
	aVetor := {}
	FOR c := 1 TO len(aTitulos)
		
		nVl	:= 0  // Total Recebido
		nDc	:= 0  // Valor de Desconto
		nJr	:= 0  // Valor de Juros
		nMt	:= 0  // Valor de Multa
		cTit	:= aTitulos[c,2]
		cMot    := aTitulos[c,3]
		cKey 	:= aTitulos[c,4]    
		cData   := substr(aTitulos[c,1],1,8)
		
		DbSelectArea("SE5")
		DbSetOrder(7)		 // E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
		DbSeek(xFilial("SE5")+cKey)
		DO WHILE SE5->E5_FILIAL==xFilial("SE5")  .and.;
			cKey == SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_SEQ .AND.;
			!eof()
			
			IF SE5->E5_SITUACA == 'C'
				DbSkip()
				LOOP
			ENDIF
			
			IF SE5->E5_TIPODOC == "ES"      // estorno
				nVl -= SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "VL"     // valor
				nVl += SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "DC"  // desconto
				nDC += SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "JR"     // juro
				nJR += SE5->E5_VALOR
			ELSEIF SE5->E5_TIPODOC == "MT"           // multa
				nMT += SE5->E5_VALOR
			ENDIF
			cParcela := SE5->E5_PARCELA
			cDataSE5 := SE5->E5_DATA
			cCliente := SE5->E5_CLIFOR+SE5->E5_LOJA
			cNumero  := SE5->E5_NUMERO
			cMot     := SE5->E5_MOTBX
			
			
			DbSkip()
			
		ENDDO
		
		// posiciona titulo a receber
		SE1->(DbSeek(xFilial("SE1")+cTit))
		
		IF nVl # 0 .AND. (SE1->E1_CLIFAC >= MV_PAR03 .AND. SE1->E1_CLIFAC  <= MV_PAR04)
			
			
			// posiciona operacao
			LC8->(DbSeek(xFilial("LC8")+substr(SE1->E1_OPEITE,1,6)))
			// posiciona item operacao
			LCA->(DbSeek(xFilial("LCA")+SE1->E1_OPEITE))
			
			SA1->(DbSeek(xFilial("SA1")+cCliente))
			
			
			aadd(aVetor,{SE1->E1_CLIFAC+SE1->E1_LOJFAC,stod(cData),transform(SA1->A1_CGC,"@R 99.999.999/9999-99") + " " + SUBSTR(SA1->A1_NOME,1,26),SE1->E1_CLIFAC,;
			alltrim(cNumero) + IF(EMPTY(cParcela),"","-" + cParcela),;
			LCA->LCA_CODBCO,SE1->E1_VALOR,nVl,nMt,nJr,cMot,SE1->E1_VENCTO,SE1->E1_CLIFAC+SE1->E1_LOJFAC+cData})
			
			// 01 CLIENTE+LOJA
			// 02 E5_DATA
			// 03 SACADO
			// 04 CLIFAC
			// 05 TITULO
			// 06 CODBCO
			// 07 VALOR DO TITULO
			// 08 VALOR BAIXADO
			// 09 MULTA
			// 10 JUROS
			// 11 MOTIVO
			// 12 VENCTO
			// 13 CLIENTE+LOJA=DTOS(E5_DATA) para classificar vetor
		ENDIF
		
	NEXT
	
	
#ENDIF



IF len(aVetor) > 0
	Asort(aVetor,,,{ |x,y| x[13] < y[13] })
	
	
	setregua(len(aVetor))
	cCliente := aVetor[1,1]
	FOR K := 1 to len(aVetor)
		
		IncRegua()
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nLin>55
			cCabec1 := "Fornecedor " + SUBSTR(cCliente,1,6) + " - " + alltrim(POSICIONE("SA2",1,XFILIAL("SA2")+cCliente,"A2_NOME")) +;
			"    Recebimeto de " + dtoc(MV_PAR01)+ " a " + dtoc(MV_PAR02)
			
			nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
			nLin++
		ENDIF
		
		
		@ nLin,000 PSAY aVetor[k,2] // data
		@ nLin,009 PSAY aVetor[k,3] // sacado
		@ nLin,062 PSAY aVetor[k,5] // titulo
		@ nLin,071 PSAY aVetor[k,6] // carteira
		@ nLin,077 PSAY aVetor[k,7] PICTURE "@E 9,999,999.99" // valor original
		@ nLin,090 PSAY aVetor[k,8] PICTURE "@E 9,999,999.99" // valor recebido
		
		
		@ nLin,103 PSAY aVetor[k,9] PICTURE "@E 999.99" // Multa
		
		
		@ nLin,110 PSAY aVetor[k,10] PICTURE "@E 999.99" // Juro
		
		@ nLin,117 PSAY aVetor[k,11] // Motivo
		@ nLin,121 PSAY aVetor[k,12] // Vecnto Original
		
		nTotTit++ 					// Qtde total de titulos
		nTotVal	+= aVetor[k,7]   	// Total do valor
		nTotRec	+= aVetor[k,8]      // Total de recebido do dia
		nTotMul	+= aVetor[k,9]		// Total de multa
		nTotJur	+= aVetor[k,10]	    // Total de juro
		nLin++
		
		IF K#len(aVetor)
			IF cCliente#aVetor[k+1,1]
				// Linha de total do dia
				IF nLin>55
					nLin := Cabec(cTitulo, cCabec1, cCabec2, NomeProg, cTamRelato, nTipo)
					nLin++
				ENDIF
				@nLin++,000 PSAY replicate("-",132)
				@nLin,000 PSAY "Total Geral " + transform(nTotTit,"999")
				@nLin,077 PSAY nTotVal PICTURE "@E 9,999,999.99"
				@nLin,090 PSAY nTotRec PICTURE "@E 9,999,999.99"
				@nLin,102 PSAY nTotMul PICTURE "@E 9999.99"
				@nLin,109 PSAY nTotJur PICTURE "@E 9999.99"
				nTotTit	:= 0	// Qtde total de titulos
				nTotVal	:= 0	// Total do valor
				nTotRec	:= 0    // Total de recebido
				nTotMul	:= 0    // Total de multa
				nTotJur := 0    // Total de juros
				cCliente := aVetor[k+1,1]
				nLin := 80
				m_pag := 1
			ENDIF
		ELSE
			@nLin++,000 PSAY replicate("-",132)
			@nLin,000 PSAY "Total Geral " + transform(nTotTit,"999")
			@nLin,077 PSAY nTotVal PICTURE "@E 9,999,999.99"
			@nLin,090 PSAY nTotRec PICTURE "@E 9,999,999.99"
			@nLin,102 PSAY nTotMul PICTURE "@E 9999.99"
			@nLin,109 PSAY nTotJur PICTURE "@E 9999.99"
			
		ENDIF
		
		
	NEXT
	
ENDIF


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

PutSx1(cPerg,"01","Do Recebimento     ?","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"02","Ate a Recebimento  ?","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"03","Do Fornecedor      ?","","","mv_ch3","C",06,0,0,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","","","","")	
PutSx1(cPerg,"04","Ate o Fornecedor   ?","","","mv_ch4","C",06,0,0,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","","","","")	

RestArea(aArea)

Return
