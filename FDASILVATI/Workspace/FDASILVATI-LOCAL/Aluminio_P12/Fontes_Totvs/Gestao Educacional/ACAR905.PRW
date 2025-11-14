#INCLUDE "ACAR905.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ ACAR905	ณ Autor ณ Denis D. Almeida      ณ Data ณ 14/11/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Emite relatorio de Familias X Membros X Veiculos        	  ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAR905()                      							  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Gestao Educacional                        				  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAR905()

Local cString	:= "JHO"
Local titulo 	:= STR0001
Local Tamanho	:= "M"

Private cArqTmp 	:= ""
Private nLastKey	:= 0
Private wnrel	 	:= "ACAR905"
Private aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }
Private cPerg   	:= "ACR905"
Private nomeprog	:= "ACAR905"
Private m_pag		:= 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

AjustaSX1( cPerg )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01	 // Aluno De                                     ณ
//ณ mv_par02	 // Aluno Ate                        			 ณ
//ณ mv_par03	 // Familia De                                   ณ
//ณ mv_par04	 // Familia Ate                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,STR0002,STR0003,,.F.,,.T.,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATrb905() })

// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|ProcRe905(@lEnd,titulo,wnrel,tamanho)})

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACATrb905 บAutor  ณDenis D. Almeida    บ Data ณ  14/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega valores trazidos do Database conforme selecao       บฑฑ
ฑฑบ          ณefetuada pelo usuario                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACATrb905()

Local cQuery := ""

cQuery := " SELECT DISTINCT
cQuery += "		JHO.JHO_CODFAM  CODFAM, "
cQuery += "		JHO.JHO_NOMFAM  NOMFAM, "
cQuery += "		JHP.JHP_ITEM	ITEM, "
cQuery += "		JHP.JHP_ITPAI	ITPAI, "
cQuery += "		JHP.JHP_ITMAE	ITMAE, "
cQuery += "		JHP.JHP_NOMMEM	NOMMEM "
cQuery += "	   FROM "+RetSqlName("JHO")+" JHO, "
cQuery += "	    "+RetSqlName("JHP")+" JHP "
cQuery += "	  WHERE JHO.JHO_FILIAL='"+xFilial("JHO")+"' "
cQuery += "	    AND JHP.JHP_FILIAL='"+xFilial("JHP")+"' "
cQuery += "	    AND JHO.D_E_L_E_T_<>'*' "
cQuery += "	    AND JHP.D_E_L_E_T_<>'*' "
cQuery += "	    AND JHO.JHO_CODFAM = JHP.JHP_CODFAM "
cQuery += "	    AND JHO.JHO_CODFAM BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQuery += "	    ORDER BY JHO.JHO_CODFAM "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcRe905 บAutor  ณDenis D. Almeida    บ Data ณ  14/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera Relatorio com informacoes carregadas durante           บฑฑ
ฑฑบ          ณsolicitacao efetuada pelo usuario                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcRe905(lEnd,titulo,wnrel,tamanho)

Local cCodFm	:= ""
Local li 		:= 80
Local nCntInsc	:= 0
Local aCodVeic  := {}
Local aAluno    := {}
Local i         := 0
Local cQuery    := ""
Local cArqTrb	:= CriaTrab(, .F. )
Local cArqTrb2	:= CriaTrab(, .F. )
Local nQtd      := 0
Local nQtd2     := 0
Local j         := 0
Local y         := 0
Local w         := 0
Local cString   := ""
Local cString2  := ""
Local cItem		:= ""
Local l         := 0
Local cSituac   := ""
Local nAtiv     := 0
Local nNAtiv    := 0
Local nTotAtv   := 0
Local nTotNAtv  := 0
Local aResponsF := {}
Local cAlunoF   := ""

JBE->( dbSetOrder(3) )
JC1->( dbSetOrder(1) )

DbSelectArea("TRB")
TRb->(DbGoTop())
SetRegua(RecCount())

While TRB->(!Eof())
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY "Cancelado pelo Operador" // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cCodFm <> TRB->CODFAM
		nAtiv     := 0
		nNAtiv    := 0
		aResponsF := {}
		
		Cabec(titulo," "," ",nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		li := 6
		//@ li,000 PSAY "Aluno....: "+Alltrim(TRB->NUMRA)+" - "+TRB->NOME
		//li+=1
		@ li,000 PSAY "Famํlia..: "+Alltrim(TRB->CODFAM)+" - "+TRB->NOMFAM
		li+=2
		@ li,000 PSAY PadC( STR0002, 132 )
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0012
		
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		cCodFm := TRB->CODFAM
		
		JHQ->( dbSetOrder(1) )
		JHQ->( dbSeek( xFilial("JHQ") + TRB->CODFAM ) )
		
		While JHQ->( !eof() .and. JHQ_FILIAL + JHQ_CODFAM == xFilial("JHQ") + TRB->CODFAM )
			AaDD(aCodVeic, { JHQ->JHQ_PLACA, JHQ->JHQ_COR, JHQ->JHQ_ANO, JHQ->JHQ_MODELO } ) // Dados relacionados ao Veํculo
			JHQ->( dBSkip() )
		end
		
		JA2->( dbSetOrder(10) )
		JA2->( dbSeek( xFilial("JA2") + TRB->CODFAM ) )
		
		While JA2->( !eof() .and. JA2_FILIAL + JA2_CODFAM == xFilial("JHQ") + TRB->CODFAM )
			AaDD(aAluno, { JA2->JA2_NUMRA, JA2->JA2_NOME } ) // Dados relacionados ao Veํculo
			JA2->( dBSkip() )
		end
		
		cQuery := "Select Count(*) QTD "
		cQuery += "  from "
		cQuery += RetSQLName("JHP") + " JHP "
		cQuery += " where JHP_FILIAL  = '"+xFilial("JHP")+"' "
		cQuery += "   and JHP_CODFAM   = '"+TRB->CODFAM+"' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "QTD", "N", 10, 0 )
		
		nQtd := ( cArqTrb )->QTD
		
		( cArqTrb )->( dbCloseArea() )
		dbSelectArea("JHP")
		
		cQuery := "Select Count(*) QTD2 "
		cQuery += "  from "
		cQuery += RetSQLName("JHQ") + " JHQ "
		cQuery += " where JHQ_FILIAL  = '"+xFilial("JHQ")+"' "
		cQuery += "   and JHQ_CODFAM   = '"+TRB->CODFAM+"' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb2, .F., .F. )
		TCSetField( cArqTrb2, "QTD2", "N", 10, 0 )
		
		nQtd2 := ( cArqTrb2 )->QTD2
		
		( cArqTrb2 )->( dbCloseArea() )
		dbSelectArea("JHP")
		
	Endif
	cItem := PADR(TRB->ITEM + " - " + TRB->NOMMEM,67)
	
	While cItem == PADR(TRB->ITEM + " - " + TRB->NOMMEM,67)
		
		@ li,000 PSAY TRB->ITEM
		@ li,009 PSAY Left( TRB->NOMMEM, 40 )
		if !Empty( TRB->ITMAE ) .and. !Empty( TRB->ITPAI )
			@ li,051 PSAY Alltrim( Posicione("JHP", 1, xFilial("JHP")+TRB->(CODFAM+ITMAE), "JHP_NOMMEM" ) )+" / "+Alltrim( Posicione("JHP", 1, xFilial("JHP")+TRB->(CODFAM+ITPAI), "JHP_NOMMEM" ) )
		elseif !Empty( TRB->ITMAE )
			@ li,051 PSAY Alltrim( Posicione("JHP", 1, xFilial("JHP")+TRB->(CODFAM+ITMAE), "JHP_NOMMEM" ) )
		elseif !Empty( TRB->ITPAI )
			@ li,051 PSAY Alltrim( Posicione("JHP", 1, xFilial("JHP")+TRB->(CODFAM+ITPAI), "JHP_NOMMEM" ) )
		endif
		li++
		
		TRB->(DbSkip())
	End
	
	j := j+1
	if j == nQtd
		for i := 1 To Len(aCodVeic)
			if cString <> TRB->CODFAM
				li+=1
				@ li,000 PSAY PadC( STR0015, 132 )
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0014
				li++
				@ li,000 PSAY __PrtThinLine()
			endif
			li++
			@ li,000 PSAY aCodVeic[i,1]+Space(2)+aCodVeic[i,4]+Space(12)+PADR(aCodVeic[i,2],16)+Space(1)+aCodVeic[i,3]
			if i == Len(aCodVeic)
				aCodVeic := {}
			endif
			j := 0
			cString := TRB->CODFAM
		next i
		
		w := w+1
		if w == nQtd2
			for y := 1 To Len(aAluno)
				if cString2 <> TRB->CODFAM
					li+=4
					@ li,000 PSAY PadC( "ALUNO(s)", 132 )
					li++
					@ li,000 PSAY __PrtThinLine()
					li++
					@ li,000 PSAY "RA               Nome                                                        Situa็ใo"
					li++
					@ li,000 PSAY __PrtThinLine()
				endif
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณLista Responsแveis inclusos na tabela JC1 para o Aluno em questใoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				JC1->( dbSeek( xFilial("JC1")+aAluno[y,1] ) )
				while JC1->( !eof() .and. JC1_FILIAL + JC1_NUMRA == xFilial("JC1") + aAluno[y,1] )
					if JC1->JC1_TIPO == "2"
						aAdd( aResponsF, { JC1->JC1_NOME, JC1->JC1_PERC, JC1->JC1_CLIENT, JC1->JC1_LOJA, aAluno[y,1] } )
					endif
					JC1->( dbSkip() )
				end
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se o Aluno encontra-se ativo em algum Cursoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				JBE->( dbSeek( xFilial("JBE")+"1"+aAluno[y,1] ) )
				while JBE->( !eof() .and. JBE_FILIAL + JBE_ATIVO + JBE_NUMRA == xFilial("JBE") + "1" + aAluno[y,1] )
					l++
					JBE->( dbSkip() )
				end
				// Verifica se o Aluno encontra-se ativo em um Curso determinado
				if l > 0
					cSituac := "Ativo"
					nAtiv := nAtiv + 1
				else
					cSituac := "Inativo"
					nNAtiv := nNAtiv + 1
				endif
				li++
				@ li,000 PSAY aAluno[y,1]+Space(2)+aAluno[y,2]+Space(2)+cSituac //aResponsF
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณLista Responsaveis Financeiros para o Aluno(s)ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				for i := 1 To Len(aResponsF)
					if aResponsF[i,5] == aAluno[y,1]                                                      					
						if cAlunoF <> aAluno[y,1]						    
							li++
							@ li,000 PSAY Space(17)+"Responsแvel                      % Responsabilidade"						
							li++
							@ li,000 PSAY __PrtThinLine()
							cAlunoF := aAluno[y,1]
						endif
						li++
						@ li,000 PSAY Space(17)+aResponsF[i,1]+Space(2)+Transform(aResponsF[i,2],PesqPict("JC1","JC1_PERC"))
						if i == Len(aResponsF)
							li++
							@ li,000 PSAY __PrtThinLine()
						endif
					endif
				next i
				
				if y == Len(aAluno)
					aAluno := {}
				endif
				w := 0
				
				cString2 := TRB->CODFAM
			next y
			
		endif
		w := w-1
		w++
		// Totais por Famํlia
		nTotAtv  := l
		nTotNAtv := nNAtiv
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY "Total de Alunos Ativos para a Famํlia em questใo: "+Space(18)+Str(nAtiv)
		li++
		@ li,000 PSAY "Total de Alunos nใo ativos para a Famํlia em questใo: "+Space(15)+Str(nNAtiv)
		li++
		@ li,000 PSAY __PrtThinLine()
	endif
	j := j-1
	j++
	
	nCntInsc++
EndDo

li++
@ li,000 PSAY "Total de Alunos Ativos : "+Space(43)+Str(nTotAtv)
li++
@ li,000 PSAY "Total de Alunos Nใo Ativos : "+Space(40)+Str(nTotNAtv)
li++
@ li,000 PSAY __PrtThinLine()

If nCntInsc > 0
	li++
	roda(0,Space(10),Tamanho)
EnDif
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

Aadd(aPerg,{"01","Aluno de ?"			,"C",15,0,"G","","","","","","","JA2"})
Aadd(aPerg,{"02","Aluno ate ?"			,"C",15,0,"G","","","","","","","JA2"})
Aadd(aPerg,{"03","Familia de ?"			,"C",06,0,"G","","","","","","","JHO"})
Aadd(aPerg,{"04","Familia ate ?"		,"C",06,0,"G","","","","","","","JHO"})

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
