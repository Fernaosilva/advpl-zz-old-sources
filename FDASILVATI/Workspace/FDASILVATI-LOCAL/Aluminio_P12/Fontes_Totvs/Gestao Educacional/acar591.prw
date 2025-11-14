#INCLUDE "Acar591.CH"
#include "PROTHEUS.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR591   บAutor  ณDenis D. Almeida    บ Data ณ 19/11/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio Ficha Financeira da Familia                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ        													  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAR591()

Local cString		:= "SE1"
Local aOrd		:= {}
Local titulo		:= STR0001 //"Extrato Financeiro"
Local cDesc1		:= STR0002 //"Emite o extrato financeiro da Familia"
Local cDesc2		:= ""
Local cDesc3		:= ""
Local cOrder		:= ""
Local cTamanho	    := "G"

Private cArqTmp 	:= ""
Private nLastKey	:= 0
Private aReturn		:= {STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   	:= "ACR591"
Private nomeprog	:= "ACAR591"
Private m_pag		:= 1
Private wnrel		:= "ACAR591"
Private cCabec1		:= ""
Private cCabec2		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

AjustaSX1( cPerg )

Pergunte(cPerg, .F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATrb591() })

// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|ACR591Imp(@lEnd,titulo,wnrel,cTamanho)})

Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACATrb591 บAutor  ณDenis D. Almeida    บ Data ณ  19/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega valores trazidos do Database conforme selecao       บฑฑ
ฑฑบ          ณefetuada pelo usuario                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACATrb591()

Local cQuery := ""

cQuery := " SELECT "
cQuery += " 	JA2.JA2_NUMRA 	JA2_NUMRA, "   
cQuery += " 	JA2.JA2_CODFAM 	JA2_CODFAM, "
cQuery += " 	SA1.A1_NUMRA A1_NUMRA, "
cQuery += "     SA1.A1_NOME A1_NOME, "        
cQuery += " 	JC1.JC1_CLIENT JC1_CLIENT, "
cQuery += " 	JC1.JC1_LOJA JC1_LOJA, "
cQuery += "     JA2.JA2_NOME JA2_NOME, "
cQuery += "     JA2.JA2_CLIENT JA2_CLIENT, "
cQuery += "     JA2.JA2_LOJA JA2_LOJA, "
cQuery += " 	JBE.JBE_CODCUR JBE_CODCUR, "
cQuery += " 	JBE.JBE_PERLET JBE_PERLET, "
cQuery += " 	JBE.JBE_TURMA JBE_TURMA, "
cQuery += " 	JBE.JBE_HABILI JBE_HABILI "
cQuery += "    FROM  "
cQuery += " 	"+RetSqlName("SA1")+" SA1, "
cQuery += " 	"+RetSqlName("JC1")+" JC1, "
cQuery += "     "+RetSqlName("JA2")+" JA2, "
cQuery += "     "+RetSqlName("JBE")+" JBE    "     
cQuery += "  WHERE  SA1.A1_FILIAL='"+xFilial("SA1")+"' "
cQuery += "    AND  SA1.D_E_L_E_T_<>'*' "
cQuery += "    AND  JC1.JC1_FILIAL='"+xFilial("JC1")+"' "
cQuery += "    AND  JC1.D_E_L_E_T_<>'*' "
cQuery += "    AND  JA2.JA2_FILIAL='"+xFilial("JA2")+"' "
cQuery += "    AND  JA2.D_E_L_E_T_<>'*' "
cQuery += "    AND  JBE.JBE_FILIAL='"+xFilial("JBE")+"' "
cQuery += "    AND  JBE.D_E_L_E_T_<>'*'   " 
cQuery += "    AND  JA2.JA2_NUMRA  = JC1.JC1_NUMRA "
cQuery += "    AND  JC1.JC1_CLIENT = SA1.A1_COD "
cQuery += "    AND  JC1.JC1_LOJA   = SA1.A1_LOJA  "
cQuery += "    AND  JA2.JA2_NUMRA  = JBE.JBE_NUMRA "
cQuery += "    AND  JC1.JC1_PERC > 0 "
cQuery += "    AND  JBE.JBE_ATIVO  IN  ('1') "
cQuery += "    AND  JBE.JBE_SITUAC IN  ('2') "
cQuery += "    AND  JA2.JA2_CODFAM BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += " GROUP BY "
cQuery += "    	JA2.JA2_NUMRA, "
cQuery += "    	JA2.JA2_CODFAM, "
cQuery += "    	SA1.A1_NUMRA, "
cQuery += "     SA1.A1_NOME, "
cQuery += " 	JC1.JC1_CLIENT, "
cQuery += " 	JC1.JC1_LOJA, "
cQuery += "     JA2.JA2_NOME, "
cQuery += "     JA2.JA2_CLIENT, "
cQuery += "     JA2.JA2_LOJA, "
cQuery += "     JBE.JBE_CODCUR, "
cQuery += " 	JBE.JBE_PERLET, "
cQuery += " 	JBE.JBE_TURMA, "
cQuery += " 	JBE.JBE_HABILI "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACR5901ImpบAutor  ณDenis D. Almeida    บ Data ณ19/11/05     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a impressao do Extrato Financeiro da Familia.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACR591Imp(lEnd,titulo,wnrel,cTamanho)

Local nTit      := 0
Local nMulta
Local nJuros
Local nTotValor
Local nTotDesc
Local nTotBolsa
Local nTotMulta
Local nTotJuros
Local nTotVlPag
Local nTotAPag
Local cCodFam := ""
Local cCodMem := ""
Local cCodCli := ""
Local cLoja   := ""
Local cMembro := ""
Local cQuery    := ""
Local cArqTrb	:= CriaTrab(, .F. )
Local nQtd      := 0
Local j         := 0
Local i   		:= 0     
Local aTotValor := {}
Local cMemVl    := ""
Local cHist     := ""

Private li		:= 80

DbSelectArea("TRB")

TRb->(DbGoTop())
SetRegua(RecCount())

While TRB->(!Eof())
	IncProc(STR0045+TRB->JA2_CODFAM+"...")
	
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY "Cancelado pelo Operador" // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cCodFam <> TRB->JA2_CODFAM
		Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,if( ExistBlock("ACALogo"), U_ACALogo(), nil ))
		li := 6
		@ li,000 PSAY "Famํlia/Clan : "+PADR(TRB->JA2_CODFAM,15)+" - "+Posicione("JHO",1,xFilial("JHO")+TRB->JA2_CODFAM,"JHO_NOMFAM")
		li++ 
		@ li,000 PSAY "RA/Aluno     : "+PADR(TRB->JA2_NUMRA,15)+" - "+Posicione("JA2",1,xFilial("JA2")+TRB->JA2_NUMRA,"JA2_NOME")
		li++
		@ li,000 PSAY __PrtThinLine()
		// Imprime Cabecalho para posterior cria็ใo de relat๓rio
		li := ACR591CabA(li)
		li++
		@ li,000 PSAY __PrtThinLine()			
		
		cCodFam := TRB->JA2_CODFAM
	endif
	cCodMem := PADR(TRB->JC1_CLIENT + "  " + TRB->A1_NOME,67)
	cCodCli := TRB->JC1_CLIENT
	cLoja   := TRB->JC1_LOJA
	
	While cCodMem == PADR(TRB->JC1_CLIENT + "  " + TRB->A1_NOME,67)
		li++
		@ li,000 PSAY cCodMem
		li++
		// Imprime Cabecalho para posterior cria็ใo de relat๓rio
		li := ACR591CabE(li)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime os Titulosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SE1->( dbSetOrder(2) )
		SE1->( dbSeek(xFilial("SE1")+cCodCli ) )
		
		// Valores iniciais das variแveis
		nMulta			:= 0		
		nJuros			:= 0
		nTotValor 		:= 0
		nTotDesc  		:= 0
		nTotBolsa 		:= 0
		nTotMulta 		:= 0
		nTotJuros 		:= 0
		nTotVlPag 		:= 0
		nTotAPag  		:= 0
		
		while SE1->(!eof() .and. E1_FILIAL+E1_CLIENTE == xFilial("SE1")+cCodCli )
			
			// Ignora tํtulos de abatimento
			If SE1->E1_TIPO $ MVABATIM
				SE1->(dbskip())
				Loop
			EndIf
			
			// Ignora pelo parametro de situacao
			if  (mv_par03 == 1 .and. SE1->E1_STATUS == "B") .or.;
				(mv_par03 == 2 .and. SE1->E1_STATUS <> "B")			// Em aberto / Baixados
				dbSkip()
				loop
			endif
			
			nTit++
			
			// Verifica quebra de pagina
			if li > 57
				@ 060,000 psay STR0049		//"Continua na proxima pagina..."
				Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,if( ExistBlock("ACALogo"), U_ACALogo(), nil ))
				li := 8
				@ li++,000 psay STR0050	//"...continuacao"
				li++
				//li := ACR590CabT(nLin)
			endif
			
			dBaixa := If(Type("dBaixa")=="U",dDataBase,dBaixa)
			nTxMoeda := If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)
			
			nMulta := If(Empty(SE1->E1_BAIXA) .and. dDataBase > SE1->E1_VENCREA, SE1->E1_VLMULTA, 0)
			nJuros := faJuros(SE1->E1_VALOR,SE1->E1_SALDO,SE1->E1_VENCTO,SE1->E1_VALJUR,SE1->E1_PORCJUR,SE1->E1_MOEDA,SE1->E1_EMISSAO,dBaixa,nTxMoeda,SE1->E1_BAIXA)
			
			nTotValor += SE1->E1_VALOR
			nTotDesc  += SE1->E1_DESCONT
			nTotBolsa += ( SE1->E1_VLBOLSA + SE1->E1_VLFIES )
			nTotMulta += nMulta
			nTotJuros += nJuros
			nTotVlPag += SE1->E1_VALLIQ
			nTotAPag  += iif(!Empty(SE1->E1_SALDO),SE1->E1_SALDO+nMulta+nJuros,0)
			
			AaDD( aTotValor, {nTotValor,nTotDesc,nTotBolsa,nTotMulta,nTotJuros,nTotVlPag,nTotAPag} )
			
			@ li  	,000 psay SE1->E1_NUM													//"Titulo"
			@ li	,008 psay SE1->E1_PARCELA+" / "+SE1->E1_PREFIXO						//"Parcela"
			@ li	,017 psay dtoc(SE1->E1_VENCREA)											//"Vencto"
			@ li	,030 psay Transform(SE1->E1_VALOR	, "@E 999,999.99")					//".........Valor"
			@ li	,045 psay Transform(SE1->E1_DESCONT	, "@E 999,999.99")					//"......Desconto"
			@ li	,060 psay Transform(SE1->E1_VLBOLSA+SE1->E1_VLFIES, "@E 999,999.99")	//".........Bolsa"
			@ li	,075 psay Transform(nMulta	, "@E 999,999.99")							//".........Multa"
			@ li	,090 psay Transform(iif(!Empty(SE1->E1_SALDO),nJuros,0)	, "@E 999,999.99")							//".........Juros"
			@ li	,105 psay Transform(SE1->E1_VALLIQ	, "@E 999,999.99")					//"....Valor Pago"
			@ li	,120 psay dtoc(SE1->E1_BAIXA)											//"Dt.Pagto"
			@ li	,133 psay Transform(iif(!Empty(SE1->E1_SALDO),SE1->E1_SALDO+nMulta+nJuros,0)	, "@E 999,999.99")		//".Valor a Pagar"
			
			if cHist <> cCodCli
				if JA2->JA2_CLIENT # SE1->E1_CLIENTE
					@ li++,148 psay "Responsแvel Financeiro - "+Left(SE1->E1_NOMCLI,30)
				else
					@ li++,148 psay Left(SE1->E1_HIST,30)
				endif
				cHist := cCodCli
			else
				li++
			endif
			
			if cMembro <> cCodCli
				// Verifica Qtd de registros para quebra de Totais
				cQuery := "Select Count(*) QTD "
				cQuery += "  from "
				cQuery += RetSQLName("SE1") + " SE1 "
				cQuery += " where E1_FILIAL  = '"+xFilial("SE1")+"' "
				cQuery += "   and E1_CLIENTE   = '"+cCodCli+"' "
				cQuery += "   and E1_LOJA   = '"+cLoja+"' "
				cQuery += "   and D_E_L_E_T_ <> '*' "
				
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
				TCSetField( cArqTrb, "QTD", "N", 10, 0 )
				
				nQtd := ( cArqTrb )->QTD
				
				( cArqTrb )->( dbCloseArea() )
				dbSelectArea("SE1")
				
				cMembro :=  cCodCli
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMontagem do Extrato do Alunoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			j := j+1
			if j == nQtd
				for i := 1 To Len(aTotValor)
					if cMemVl <> cCodCli
						if nTit == 0
							@ ++li,000 psay STR0048	//"*** Nao existem titulos para este aluno no periodo solicitado ***"
						endif
						cMemVl := cCodCli
					endif
					if i == Len(aTotValor)
						aTotValor := {}
					endif
					
					j := 0
				next i
				li++
				
				@ li, 000 psay Replicate("-",220)
				li++
				@ li, 000 psay STR0055		// Total
				@ li, 027 psay Transform( nTotValor, "@E 99,999,999.99")
				@ li, 042 psay Transform( nTotDesc , "@E 99,999,999.99")
				@ li, 057 psay Transform( nTotBolsa, "@E 99,999,999.99")
				@ li, 072 psay Transform( nTotMulta, "@E 99,999,999.99")
				@ li, 087 psay Transform( nTotJuros, "@E 99,999,999.99")
				@ li, 102 psay Transform( nTotVlPag, "@E 99,999,999.99")
				@ li, 130 psay Transform( nTotAPag, "@E 99,999,999.99")
				li ++
				@ li, 000 psay Replicate("-",220)
				
			endif  
			j := j-1
			j++						
			
			dbSelectArea("SE1")
			dbSkip()
			
		end // titulos
		li++
		TRB->(DbSkip())
	Enddo
	
End


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga arquivos tempor rios							         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return 





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACR591CabEบAutor  ณDenis D. Almeida    บ Data ณ19/11/05     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o subcabecalho para os Titulos                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnLin: numero da linha atual para impressao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณvariavel nLin atualizada                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACR591CabE(nLin)

@ nlin++,000 psay Repl("-",220)

@ nLin  ,000 psay STR0054   //"Titulo"
@ nlin	,008 psay STR0036	//"Parcela"
@ nlin	,017 psay STR0037	//"Vencto"
@ nlin	,030 psay STR0038	//".....Valor"
@ nlin	,045 psay STR0039	//"..Desconto"
@ nlin	,060 psay STR0040	//".....Bolsa"
@ nlin	,075 psay STR0041	//".....Multa"
@ nlin	,090 psay STR0042	//".....Juros"
@ nlin	,105 psay STR0043	//"Valor Pago"
@ nlin	,120 psay STR0044	//"Dt.Pagto"
@ nlin	,133 psay STR0045	//"Vl a Pagar"
@ nlin++,148 psay STR0046	//"Historico"

@ nlin++,000 psay Repl("-",220)

Return nLin  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณACR591CabAบAutor  ณDenis D. Almeida    บ Data ณ19/11/05     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o subcabecalho para os Titulos                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnLin: numero da linha atual para impressao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณvariavel nLin atualizada                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACR591CabA(nLin)

nLin++

@ nLin  ,000 psay upper(STR0056)   //"Cliente"
@ nlin	,008 psay upper(STR0057)	//"Nome Cliente"

Return nLin



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACListTit บAutor  ณDenis D. Almeida    บ Data ณ  20/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista Tํtulos jแ pagos para gera็ใo de Extrato para confe   บฑฑ
ฑฑบ          ณrencia e posterior gera็ใo de Imp. Renda                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACListTit( cCodCli,cLoja )

Local nTit 		:= 0
Local cMembro 	:= ""
Local cQuery    := ""
Local cArqTrb	:= CriaTrab(, .F. )
Local nQtd      := 0
Local j         := 0
Local i   		:= 0
Local aTotValor := {}
Local cMemVl    := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime os Titulosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SE1->( dbSetOrder(2) )
SE1->( dbSeek(xFilial("SE1")+cCodCli+Alltrim(cLoja) ) )

while SE1->(!eof() .and. E1_FILIAL+E1_CLIENTE+E1_LOJA == xFilial("SE1")+cCodCli+Alltrim(cLoja) )
	
	// Ignora tํtulos de abatimento
	If SE1->E1_TIPO $ MVABATIM
		SE1->(dbskip())
		Loop
	EndIf
	
	// Ignora pelo parametro de situacao
	if  (mv_par03 == 1 .and. SE1->E1_STATUS == "B") .or.;
		(mv_par03 == 2 .and. SE1->E1_STATUS <> "B")			// Em aberto / Baixados
		dbSkip()
		loop
	endif
	
	nTit++
	
	// Verifica quebra de pagina
	if li > 57
		
		@ 060,000 psay STR0049		//"Continua na proxima pagina..."
		
		Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,if( ExistBlock("ACALogo"), U_ACALogo(), nil ))
		li := 8
		
		@ nlin++,000 psay STR0050	//"...continuacao"
		li++
		
	endif
	
	// Valores iniciais das variแveis
	nMulta			:= 0
	nJuros			:= 0
	nTotValor 		:= 0
	nTotDesc  		:= 0
	nTotBolsa 		:= 0
	nTotMulta 		:= 0
	nTotJuros 		:= 0
	nTotVlPag 		:= 0
	nTotAPag  		:= 0
	
	dBaixa := If(Type("dBaixa")=="U",dDataBase,dBaixa)
	nTxMoeda := If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)
	
	nMulta := If(Empty(SE1->E1_BAIXA) .and. dDataBase > SE1->E1_VENCREA, SE1->E1_VLMULTA, 0)
	nJuros := faJuros(SE1->E1_VALOR,SE1->E1_SALDO,SE1->E1_VENCTO,SE1->E1_VALJUR,SE1->E1_PORCJUR,SE1->E1_MOEDA,SE1->E1_EMISSAO,dBaixa,nTxMoeda,SE1->E1_BAIXA)
	
	nTotValor += SE1->E1_VALOR
	nTotDesc  += SE1->E1_DESCONT
	nTotBolsa += ( SE1->E1_VLBOLSA + SE1->E1_VLFIES )
	nTotMulta += nMulta
	nTotJuros += nJuros
	nTotVlPag += SE1->E1_VALLIQ
	nTotAPag  += iif(!Empty(SE1->E1_SALDO),SE1->E1_SALDO+nMulta+nJuros,0)
	
	AaDD( aTotValor, {nTotValor,nTotDesc,nTotBolsa,nTotMulta,nTotJuros,nTotVlPag,nTotAPag} )
	
	@ li    ,000 psay SE1->E1_NUM													//"Titulo"
	@ li	,008 psay SE1->E1_PARCELA+" / "+SE1->E1_PREFIXO						    //"Parcela"
	@ li	,017 psay dtoc(SE1->E1_VENCREA)											//"Vencto"
	@ li	,105 psay Transform(SE1->E1_VALLIQ	, "@E 999,999.99")					//"....Valor Pago"
	@ li	,120 psay dtoc(SE1->E1_BAIXA)											//"Dt.Pagto"
	li++
	
	if cMembro <> cCodCli
		// Verifica Qtd de registros para quebra de Totais
		cQuery := "Select Count(*) QTD "
		cQuery += "  from "
		cQuery += RetSQLName("SE1") + " SE1 "
		cQuery += " where E1_FILIAL  = '"+xFilial("SE1")+"' "
		cQuery += "   and E1_CLIENTE   = '"+cCodCli+"' "
		cQuery += "   and E1_LOJA   = '"+cLoja+"' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "QTD", "N", 10, 0 )
		
		nQtd := ( cArqTrb )->QTD
		
		( cArqTrb )->( dbCloseArea() )
		dbSelectArea("SE1")
		
		cMembro :=  cCodCli
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontagem do Extrato do Alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	j := j+1
	if j == nQtd
		for i := 1 To Len(aTotValor)
			if cMemVl <> cCodCli
				if nTit == 0
					@ ++li,000 psay STR0048	//"*** Nao existem titulos para este aluno no periodo solicitado ***"
				else
					nTotValor += aTotValor[i,1]
					nTotDesc  += aTotValor[i,2]
					nTotBolsa += aTotValor[i,3]
					nTotMulta += aTotValor[i,4]
					nTotJuros += aTotValor[i,5]
					nTotVlPag += aTotValor[i,6]
					nTotAPag  += aTotValor[i,7]
				endif
				cMemVl := cCodCli
			endif
			if i == Len(aTotValor)
				aTotValor := {}
			endif
			
			j := 0
		next i		
		
		@ li, 000 psay Replicate("-",220)
		li++
		@ li, 000 psay STR0055		// Total
		@ li, 102 psay Transform( nTotVlPag, "@E 99,999,999.99")
		li ++
		@ li, 000 psay Replicate("-",220)	
		
	endif
	j := j-1
	j++
	
	dbSelectArea("SE1")
	dbSkip()
	
end // titulos
li++

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ AjustaSX1 บ Autor ณ Rafael Rodrigues  บ Data ณ 11/28/2005  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria perguntas                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA681                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
Local nTam   := 0

Aadd(aPerg,{"01","Familia de ?"			,"C",06,0,"G","","","","","","","JHO"})
Aadd(aPerg,{"02","Familia ate ?"		,"C",06,0,"G","","","","","","","JHO"})
Aadd(aPerg,{"03","Situacao ?"			,"N",01,0,"C","Em aberto","","Baixados","Ambos","","",""})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
                  
for nInd := 1 To nLen        
	if SX1->( ! dbSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	endif
next nInd

Return
