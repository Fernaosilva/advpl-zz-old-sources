#include "protheus.ch"
#include "msgraphi.ch"
#include "PCPPgOn04.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PCPPgOn04³ Autor ³ Felipe Nunes de Toledo³ Data ³ 18/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo\Padrao 2.2: ³±±
±±³          ³ Ordens de Producao em atraso                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCPPgOn04(oPGOnline)                                        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ oPGOnline = obj do proces.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = {cTypeGraf,{cTitleG,bClickG,aEixoX,aEixoY},        ³±±
±±³          ³ {cTitleT,bClickT,aTabela}}                                 ³±±
±±³          ³ cTypeGraph = Tipo do grafico                       		  ³±±
±±³          ³ cTitleG    = Titulo do grafico                      		  ³±±
±±³          ³ bClickG    = Bloco de codigo executado no click do grafico ³±±
±±³          ³ aEixoX     = Atributos do eixo X                           ³±±
±±³          ³ aEixoY     = Atributos do eixo Y                           ³±±
±±³          ³ cTitleT    = Titulo da tabela                              ³±±
±±³          ³ bClickT    = Bloco de codigo executado no click da tabela  ³±±
±±³          ³ aTabela    = Array multidimensional contendo os array por  ³±±
±±³          ³ filtro, no formato{"filtro",aCabec,aValores}               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPCP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  PCPPgOn04(oPGOnline)
Local cAliasQry := ''
Local cDatRF    := Space(Len('C2_DATRF'))
Local cNumIni   := ''
Local cNumFim   := ''
Local cItemIni  := ''
Local cItemFim  := ''
Local cSeqIni   := ''
Local cSeqFim   := ''
Local cGrdIni   := ''
Local cGrdFim   := ''
Local cOpFim    := ''
Local aOpNormal := {}
Local aOpSacra  := {}
Local aOpSusp   := {}
Local aRet      := {}
Local aTable    := {}
Local aTitle    := {STR0001,STR0002,STR0003,STR0004} //"Ordem de Produção"#"Dt. Prev. Fim"#"Produto"#"Descrição"
Local aTipoOp   := {}
Local aQtdOp    := {}
Local cPerg     := PadR('PCPP04',10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // Da OP                                 ³
//³ mv_par02            // Ate a OP                              ³
//³ mv_par03            // Produto                     (Range)   ³
//³ mv_par04            // Tipo produto                (Range)   ³
//³ mv_par05            // Grupo produto               (Range)   ³
//³ mv_par06            // Dt. prev. Inicio            (Range)   ³
//³ mv_par07            // Dt. prev. Fim               (Range)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Converte os parametros do tipo range, para um range cheio,  ³
//³caso o conteudo do parametro esteja vazio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FullRange(cPerg)

#IFDEF TOP
	cAliasQry := GetNextAlias()	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(cPerg)
	mv_par03 := '%'+mv_par03+'%'
	mv_par04 := '%'+mv_par04+'%'
	mv_par05 := '%'+mv_par05+'%'
	mv_par06 := '%'+mv_par06+'%'
	mv_par07 := '%'+mv_par07+'%'
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Condicao p/ filtrar OP's                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumIni   := "%'"+Left(mv_par01,6)+"'%"
	cItemIni  := "%'"+Substr(mv_par01,7,2)+"'%"
	cSeqIni   := "%'"+Substr(mv_par01,9,3)+"'%"
	cGrdIni   := "%'"+SubStr(mv_par01,12,2)+"'%"
	cNumFim   := "%'"+Left(mv_par02,6)+"'%"
	cItemFim  := "%'"+Substr(mv_par02,7,2)+"'%"
	cSeqFim   := "%'"+Substr(mv_par02,9,3)+"'%"
	cGrdFim   := "%'"+SubStr(mv_par02,12,2)+"'%"
	cSpaceDat := "%'"+cDatRF+"'%"

	BeginSql Alias cAliasQry

		SELECT SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_ITEMGRD, SC2.C2_PRODUTO, SB1.B1_DESC, SC2.C2_STATUS,
		SC2.C2_DATPRF, SC2.R_E_C_N_O_ SC2RecNo 
		FROM %Table:SC2% SC2
	
		JOIN %Table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = SC2.C2_PRODUTO AND SB1.%NotDel%
	
		WHERE SC2.C2_FILIAL = %xFilial:SC2%
		      AND SC2.C2_NUM BETWEEN %Exp:cNumIni% AND %Exp:cNumFim%
		      AND SC2.C2_ITEM BETWEEN %Exp:cItemIni% AND %Exp:cItemFim%
		      AND SC2.C2_SEQUEN BETWEEN %Exp:cSeqIni% AND %Exp:cSeqFim%
		      AND SC2.C2_ITEMGRD BETWEEN %Exp:cGrdIni% AND %Exp:cGrdFim%
		      AND SC2.C2_DATRF = %Exp:cSpaceDat%
   		      AND SC2.C2_TPOP = 'F'
   		      AND SC2.C2_DATPRF < %Exp:dDataBase%
		      AND SC2.%NotDel%
   		      AND %Exp:mv_par03%
   		      AND %Exp:mv_par04%
   		      AND %Exp:mv_par05%
   		      AND %Exp:mv_par06%
   		      AND %Exp:mv_par07%

		ORDER BY SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_ITEMGRD
			
	EndSql

	Do While (cAliasQry)->(!Eof())
		If (cAliasQry)->C2_STATUS $ ' N'
			(cAliasQry)->(Aadd(aOpNormal, {C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD,StoD(C2_DATPRF),C2_PRODUTO,B1_DESC,SC2RecNo}))
		ElseIf (cAliasQry)->C2_STATUS = 'S'
			(cAliasQry)->(Aadd(aOpSacra,  {C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD,StoD(C2_DATPRF),C2_PRODUTO,B1_DESC,SC2RecNo}))
		ElseIf (cAliasQry)->C2_STATUS = 'U'
			(cAliasQry)->(Aadd(aOpSusp,   {C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD,StoD(C2_DATPRF),C2_PRODUTO,B1_DESC,SC2RecNo}))
		EndIf
		(cAliasQry)->(dbSkip())
	EndDO
	(cAliasQry)->(DbCloseArea())

#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao ADVPL                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(cPerg)

   	SC2->(dbSetOrder(1))
	Set Softseek on
	SC2->(MsSeek(xFilial('SC2')+mv_par01))
	Set Softseek off
	cOpFim := xFilial('SC2')+mv_par02
	Do While SC2->( !EOF() .And. C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD <= cOpFim )
		If SC2->(Empty(C2_DATRF) .And. C2_TPOP = 'F' .And. DtoS(C2_DATPRF) < DtoS(dDataBase) .And.;
		 &mv_par03 .And. &mv_par06 .And. &mv_par07)
			SB1->(dbsetOrder(1))
			If SB1->(MsSeek(xFilial('SB1')+SC2->C2_PRODUTO) .And. &mv_par04 .And. &mv_par05)
				If SC2->C2_STATUS $ ' N'
					SC2->(Aadd(aOpNormal, {C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD,C2_DATPRF,C2_PRODUTO,SB1->B1_DESC,Recno()}))
				ElseIf SC2->C2_STATUS = 'S'
					SC2->(Aadd(aOpSacra,  {C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD,C2_DATPRF,C2_PRODUTO,SB1->B1_DESC,Recno()}))
				ElseIf SC2->C2_STATUS = 'U'
					SC2->(Aadd(aOpSusp,   {C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD,C2_DATPRF,C2_PRODUTO,SB1->B1_DESC,Recno()}))
				EndIf
			EndIf
		EndIf
		SC2->(dbSkip())
	EndDo
#ENDIF

If !Empty(aOpNormal)
	Aadd(aTipoOp,STR0005) //"Normal"
	Aadd(aTable, {aTipoOp[Len(aTipoOp)] , aTitle, aOpNormal})
	Aadd(aQtdOp,Len(aOpNormal))  
EndIf
If !Empty(aOpSacra)
	Aadd(aTipoOp, STR0006) //"Sacramentada"
	Aadd(aTable, {aTipoOp[Len(aTipoOp)] , aTitle, aOpSacra})
	Aadd(aQtdOp,Len(aOpSacra))
EndIf
If !Empty(aOpSusp)
	Aadd(aTipoOp, STR0007) //"Suspensa"
	Aadd(aTable, {aTipoOp[Len(aTipoOp)] , aTitle,aOpSusp})
	Aadd(aQtdOp,Len(aOpSusp))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Complementa o array com informacoes nulas, caso nao haja informacao p/ ser exibida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aTable)
	Aadd(aTipoOp, "")
	Aadd(aTable, {aTipoOp[1] , aTitle, { {"","","",""} } })
	Aadd(aQtdOp,1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet   := 	{ GRP_PIE, { STR0008,/*bClickG*/,aTipoOp,aQtdOp},; //"Ordens de Produção em atraso"
            { STR0009,/*bClickT*/, aTable }} //"Ordens de Produção"
			
Return aRet
