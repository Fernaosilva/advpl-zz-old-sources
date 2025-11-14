#include "protheus.ch"
#include "PCPPgOn01.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PCPPgOn01³ Autor ³ Felipe Nunes de Toledo³ Data ³ 22/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 5:          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTipo            1 = Itens(Fabricados)em Ponto de Pedido   ³±±
±±³          ³                  2 = Todos os Itens incluindo Fabricados   ³±±
±±³          ³                  3 = Somente os Itens sem os Fabricados SG1³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PCPPgOn01(oObjeto,nTipo)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = { cClick, aCabec, aValores }                       ³±±
±±³          ³ cClick   = Funcao p/ execucao do duplo-click no browse     ³±±
±±³          ³ aCabec   = Array contendo o cabecalho                	  ³±±
±±³          ³ aValores = Array contendo os valores da lista       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPCP / SIGAEST / SIGACOM                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCPPgOn01(oPGOnline,nFuncao)
Local cAliasTrb := "SB1"
Local cPerg     := PadR('PCPP01',10)
Local nSaldo    := 0
Local nEmin     := 0
Local nNeces    := 0
Local nEstSeg   := 0
Local lSldNegLe := .F.
Local lDeTerc   := .F.
Local lEmTerc   := .F.
Local lSubPedVen:= .F.
Local lEstSeg   := .F.
Local aCabec    := {}
Local aValores  := {}
Local aRet      := {}
Local aStruct   := {}
Local aTamSx3   := {}
Local lQuery    := .F.
Local nTamSX3   := 0
Local nCntFor   := 0
Local bValor    := {|x,y| Trim(Trans(x,PesqPictQt(y)))}
Local cCondicao := ""
DEFAULT nFuncao := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // Produto                     (Range)   ³
//³ mv_par02            // Tipo                        (Range)   ³
//³ mv_par03            // Grupo                       (Range)   ³
//³ mv_par04            // Armazem                     (Range)   ³
//³ mv_par05            // Saldo Neg Considera                   ³	
//³ mv_par06            // Data limite p/ empenhos               ³
//³ mv_par07            // Cons.Qtd. De 3os.                     ³
//³ mv_par08            // Cons.Qtd. Em 3os.                     ³
//³ mv_par09            // Qtd PV nao liberado                   ³
//³ mv_par10            // Considera Est. Seguranca              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Converte os parametros do tipo range, para um range cheio,  ³
//³caso o conteudo do parametro esteja vazio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FullRange(cPerg)
		
lSldNegLe  := mv_par05 == 2
lDeTerc    := mv_par07 == 1
lEmTerc    := mv_par08 == 1
lSubPedVen := mv_par09 == 1
lEstSeg    := mv_par10 == 1

If lEstSeg
	aCabec := {STR0001,STR0002,STR0003,STR0004,STR0005,STR0006,STR0007} //'Produto'#'Descrição'#'UM'#'Saldo'#'Ponto de Pedido'#'Est. Segurança'#'Necessidade'
Else
	aCabec := {STR0001,STR0002,STR0003,STR0004,STR0005,STR0007} //'Produto'#'Descrição'#'UM'#'Saldo'#'Ponto de Pedido'#'Necessidade'
EndIf

dbSelectArea("SG1")
dbSetOrder(1)

dbSelectArea("SB1")
dbSetOrder(1)

#IFDEF TOP
	lQuery    := .T.
	cAliasTrb := GetNextAlias()
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(cPerg)
	mv_par01 := '%'+mv_par01+'%'
	mv_par02 := '%'+mv_par02+'%'
	mv_par03 := '%'+mv_par03+'%'
	
	If nFuncao == 1
		BeginSql Alias cAliasTrb
			SELECT DISTINCT SB1.B1_COD, SB1.B1_DESC, SB1.B1_UM, SB1.B1_EMIN,
							SB1.B1_ESTSEG, SB1.B1_ESTFOR, SB1.B1_LE
			FROM %table:SB1% SB1
			JOIN %table:SG1% SG1 ON SG1.G1_FILIAL = %xFilial:SG1%
			 	AND SG1.%NotDel%
				AND SG1.G1_COD = SB1.B1_COD
			WHERE SB1.B1_FILIAL = %xFilial:SB1%
				AND SB1.%NotDel%
				AND SB1.B1_COD NOT LIKE 'MOD%'
				AND SB1.B1_FANTASM <> 'S'
				AND SB1.B1_TIPO <> 'BN'
				AND %Exp:mv_par01%
				AND %Exp:mv_par02%
				AND %Exp:mv_par03%
			ORDER BY B1_COD
		EndSql
    ElseIf nFuncao == 2
		BeginSql Alias cAliasTrb
			SELECT B1_COD, B1_DESC, B1_UM, B1_EMIN, B1_ESTSEG, B1_ESTFOR, B1_LE 
			FROM %table:SB1% SB1
			WHERE SB1.B1_FILIAL = %xFilial:SB1%
				AND SB1.%NotDel%
				AND SB1.B1_COD NOT LIKE 'MOD%'
				AND SB1.B1_FANTASM <> 'S'
				AND SB1.B1_TIPO <> 'BN'
				AND SB1.B1_CONTRAT <> 'S'
				AND SB1.B1_CONTRAT <> 'A'
				AND %Exp:mv_par01%
				AND %Exp:mv_par02%
				AND %Exp:mv_par03%
			ORDER BY B1_COD
		EndSql
	ElseIf nFuncao == 3
		BeginSql Alias cAliasTrb
            SELECT B1_COD, B1_DESC, B1_UM, B1_EMIN, B1_ESTSEG, B1_ESTFOR, B1_LE 
			FROM %table:SB1% SB1
			WHERE SB1.B1_FILIAL = %xFilial:SB1%
				AND SB1.%NotDel%
				AND SB1.B1_COD NOT LIKE 'MOD%'
				AND SB1.B1_FANTASM <> 'S'
				AND SB1.B1_TIPO <> 'BN'
				AND SB1.B1_CONTRAT <> 'S'
				AND SB1.B1_CONTRAT <> 'A'
				AND %Exp:mv_par01%
				AND %Exp:mv_par02%
				AND %Exp:mv_par03%
			    AND NOT EXISTS ( SELECT G1_COD 
			FROM %table:SG1% SG1 
			WHERE SG1.G1_FILIAL = %xFilial:SG1%
   			 	AND SG1.%NotDel% 
				AND SG1.G1_COD = SB1.B1_COD )
			ORDER BY B1_COD
		EndSql
    Endif
#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(cPerg)
	
	cCondicao:="B1_FILIAL=='"+xFilial("SB1")+"'" 
	cCondicao+=" .AND. "+mv_par01
	cCondicao+=" .AND. "+mv_par02
	cCondicao+=" .AND. "+mv_par03
    cCondicao+=" .AND. Left(B1_COD,3) <> 'MOD'"
	cCondicao+=" .AND. B1_FANTASM <> 'S'"
    cCondicao+=" .AND. B1_TIPO <> 'BN'"
    If nfuncao <> 1 
		cCondicao+=" .AND. B1_CONTRAT <> 'S'"
		cCondicao+=" .AND. B1_CONTRAT <> 'A'"
	Endif	

	cArqTrab := CriaTrab(Nil,.F.)
	IndRegua(cAliasTrb,cArqTrab,"B1_COD",,cCondicao)
	
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao Advpl                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
   	MakeAdvplExpr(cPerg)
Endif	

Do While (cAliasTrb)->( !Eof() )
	
	If lQuery .Or. nFuncao == 2 .Or. ; 
	( !lQuery .And. nFuncao == 1 .And.  SG1->( MsSeek(xFilial('SG1')+SB1->B1_COD) ) ) .Or. ;
	( !lQuery .And. nFuncao == 3 .And. !SG1->( MsSeek(xFilial('SG1')+SB1->B1_COD) ) ) 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula o saldo atual dos almoxarifados escolhidos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		SB2->(dbSetOrder(1))
		SB2->(MsSeek(xFilial('SB2')+(cAliasTrb)->B1_COD))
		Do While SB2->( !Eof() .And. B2_FILIAL+B2_COD == xFilial('SB2')+(cAliasTrb)->B1_COD )
			If SB2->(&mv_par04)
				nSaldo += (SALDOSB2(.T.,NIL,If(Empty(mv_par06),dDataBase,mv_par06),lDeTerc,lEmTerc)+SB2->B2_SALPEDI+AvalQtdPre('SB2',2))
				If lSubPedVen
					nSaldo -= SB2->B2_QPEDVEN
				EndIf
			EndIf			
			SB2->(dbSkip())
		EndDo  
	
		If lSldNegLe .and. QtdComp(nSaldo) < QtdComp(0)
			nSaldo -= RetFldProd((cAliasTrb)->B1_COD, 'B1_LE', cAliasTrb)
		Endif
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula o Estoque de Seguranca                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEstSeg
			nEstSeg := CalcEstSeg( RetFldProd((cAliasTrb)->B1_COD, 'B1_ESTFOR', cAliasTrb), cAliasTrb )
		Else
			nEstSeg := 0
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula a Necessidade com base no Ponto de Pedido  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nEmin   := RetFldProd((cAliasTrb)->B1_COD, 'B1_EMIN', cAliasTrb)
		nNeces  := (nEmin + nEstSeg) - nSaldo
	
		If QtdComp(nNeces) > QtdComp(0)
			If lEstSeg
				(cAliasTrb)->(Aadd(aValores, {B1_COD, B1_DESC, B1_UM, Eval(bValor,nSaldo,'B2_QATU'), Eval(bValor,nEmin,'B1_EMIN'), Eval(bValor,nEstSeg,'B1_ESTSEG'),Eval(bValor,nNeces,'B2_QATU')}))
			Else
				(cAliasTrb)->(Aadd(aValores, {B1_COD, B1_DESC, B1_UM, Eval(bValor,nSaldo,'B2_QATU'), Eval(bValor,nEmin,'B1_EMIN'),Eval(bValor,nNeces,'B2_QATU')}))
			EndIf
		EndIf
	
		nSaldo  := 0
		nEmin   := 0
		nNeces  := 0
		nEstSeg := 0
    Endif
	(cAliasTrb)->(dbSkip())
EndDo

If Empty(aValores)
	If lEstSeg
		Aadd(aValores, {'', '', '', 0, 0, 0, 0} )
	Else
		Aadd(aValores, {'', '', '', 0, 0, 0} )	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := {/*cClick*/, aCabec, aValores} 

If !lQuery
	RetIndex("SB1")
	dbSelectArea("SB1")
	dbClearFilter()
	dbSetOrder(1)
	If File(cArqTrab+OrdBagExt())
	   Ferase(cArqTrab+OrdBagExt())
	EndIf
Else
	dbSelectArea(cAliasTrb)
	dbCloseArea()

	dbSelectArea("SB1")
	dbSetOrder(1)
EndIf

Return aRet