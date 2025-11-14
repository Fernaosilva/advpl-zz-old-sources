#INCLUDE "sm3m060.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "msgraphi.ch"
#INCLUDE "SDIC.CH"
Static oMeter, nAtual, nBmp, oText
Static nTotal, nMeterDif
Static __cFileLog
Static __aErrAuto	:= {}
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o   ³ SM3M060  ³ Rev.  ³ Marcelo Pimentel      ³ Data ³07/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ³±±
±±³ Descri‡„o³ Cadastramento de Ordens de Producao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM3M060(aRotAuto)
Local nOpc		:= 0
Local lGerar	:= .F.
Local cAlias	:= Alias()
Local nOps		:= 0
Local lFim		:=.F.
Local aPerg		:= {}
Local aPerg2    := {}
Local nZ        := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na geracao de SCS aglutinadas por data  ³
//³ de necessidade.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cFilSC2 := xFilial("SC2")
Private cFilSC1 := xFilial("SC1")
Private cFilSD4 := xFilial("SD4")
Private cFilSB2 := xFilial("SB2")
Private cFilSG1 := xFilial("SG1")
Private cFilSD3 := xFilial("SD3")
Private aDataOPC1:={},aOPC1:={},aSolLot := {}
Private lIncl   := .F.
Private lGeraSc		:= GETMV("MV_GERASC")
Private lGeraOPI	:= GETMV("MV_GERAOPI")
Private aRotina 	:= menudef()	
							
Private lEnd:=.F.
//CRIA VARIAVEIS PARA NÃO APRESENTAR ERRO NA ALTERAÇÃO DO REGISTRO COM O CAMPO VIRTUAL.
Private C2_DESCAPR
Private C2_DESCTEC


aPerg := CriArrPerg()

CreateSX1(aPerg)

Aadd(aPerg2,{"M3M06G","01","Grade de Produto   ?","¿Grade de Produto  ?","Grade de Produto ?","mv_ch1","C",11,0,0,"G","ExistCpo('SB4')","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","","SB4"})
CreateSX1(aPerg2)

SetCloseThread(.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Considera saldo apenas Local Padrao ? 1-sim  2-nao  ³
//³ mv_par02 - Almoxarifado de (Usado p/compor o estoque atual)    ³
//³ mv_par03 - Almoxarifado ate                                    ³
//³ mv_par04 - Alt.Prior.OPs Filh.                                 ³
//³ mv_par05 - Aglutina SC's                                       ³
//³ mv_par06 - Grava Obs OPs Intermediarias                        ³
//³ mv_par07 - Utiliza o saldo de apenas um lote da materia prima  ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("M3M060",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa tecla F12 para acionar perguntas                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Key VK_F12 To MTM060PERG()

dbSelectArea("SC2")	

mBrowse( "SC2",STR0010,aRotina,,,,,M060Legend()) //"Ordens de Produção"

Begin transaction

If lIncl
	SmIncSolOp(aOPC1, aDataOPC1)
	aOPC1 := {}
EndIf

End Transaction

Set Key VK_F12 To

Return

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0001	,"AxPesqui" 	, 1}) //"Pesquisar"
Aadd(aRotina,{STR0002	,"AxVisual"	, 2}) //"Visualizar"
Aadd(aRotina,{STR0003	,"M060Inclui"	, 3}) //"Incluir"
Aadd(aRotina,{STR0004	,"M060Altera"	, 4}) //"Alterar"
Aadd(aRotina,{STR0005	,"M060Deleta"	, 5}) //"Excluir"
Aadd(aRotina,{STR0006	,"M060Graph"	, 2}) //"Gráfico"
Aadd(aRotina,{STR0066	,"M060IncGrd"	, 3}) //"Incluir OP Grade"
Aadd(aRotina,{STR0069	,"M060IncApt"	, 3}) //"Apontar Produção"
Aadd(aRotina,{STR0007	,"M060Legend"	, 1}) //"Legenda"
Aadd(aRotina,{STR0089	,"M060Libera"	, 3}) //"Liberar"
Aadd(aRotina,{STR0110	,"M060Residu"	, 3}) //"Eliminar resíduo"
Aadd(aRotina,{STR0085	,{||MTM060PERG() }, 10}) //"Parâmetros"
							
return aRotina

Function SmIncSolOp(aOPC1, aDataOPC1)
	Local nz
	If mv_par05 == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera SC's aglutinadas por data de Necessidade.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ASort(aOPC1,,,{|x,y| x[3] < y[3]  })
		For nz:=1 to Len(aOPC1)
			M060GravC0(aOPC1[nz,1],aOPC1[nz,2],aOPC1[nz,3],aOPC1[nz,4],aOPC1[nz,5],;
				aOPC1[nz,6],aOPC1[nz,7],aOPC1[nz,8],aOPC1[nz,9],aOpc1[nz,10] )
		Next nz
	ElseIf mv_par05 == 3
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera SC's aglutinadas por OP.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nz:=1 to Len(aDataOPC1)
			M060GravC0(aDataOPC1[nz,1],aDataOPC1[nz,2],aDataOPC1[nz,3],aDataOPC1[nz,4],aDataOPC1[nz,5],;
				aDataOPC1[nz,6],aDataOPC1[nz,7],aDataOPC1[nz,8],aDataOPC1[nz,9])
		Next nz
	EndIf

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060Deleta³ Autor ³ Eveli Morasco         ³ Data ³ 27/11/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Delecao de O.Ps                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M060Deleta(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada no menu                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060Deleta(cAlias,cTitle,nOpc,aCpo,cProgOrig,lProcessou)
Local nOpcA
Local lProcessa:=.T.
Local oDlg, aPosEnch:={}
Local lPar, cNum, cItem, cSeq, cProd
Local lMonta    := .F.
Local nQuant    := 0
Local nQuant2UM := 0
Local bCampo := {|nCpo| Field(nCpo) }
Local aAreaSC2 := ' '
Local aAuxArea	:= GetArea()
Local oWnd			:=GetMainWnd()
Local nRecno      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel que controlam se a OP pode ser    ³                                                 
//³ excluida ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lExcluiSC2:= .T.

cNum  := SC2->C2_NUM
cItem := SC2->C2_ITEM
cSeq  := SC2->C2_SEQUEN
cProd := SC2->C2_CODPROD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a OP pertence a um produto Intermediario - Nao Permitir excluir³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Posicione("SB1",1,SC2->C2_CODPROD,"B1_TIPO") == "4" .And. SC2->C2_SEQUEN != "001"
	nRecno := SC2->(Recno())
	SC2->(DbSetOrder(1)) // C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_CODPROD
	If SC2->(DbSeek(xFilial("SC2")+cNum + cItem + "001")) .And. Empty(SC2->C2_DATRF)
		Help(2,"M3060INI",STR0062,STR0063) //"Ordem de Produção com produto intermediário não poderá ser excluída."###"Realize a exclusão da OP Principal."
		RestArea(aAuxArea)
		Return .T.
	EndIf
	SC2->(DbGoTo(nRecno))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para rotina de Exclusao  de OPs                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SC2->C2_QUJE > 0
	Help(2,"M3060INI",STR0015,STR0016) //"Ordem de Produção com produção apontada ou movimento de requisiçãoo apontado, não pode ser excluída."###"Estorne a produção desta OP ou os movimentos criados para a mesma ou selecione para a exclusão uma OP que ainda não teve nenhum tipo de movimento."

	lExcluiSC2:= .F.
	AxVisual(Alias(),cTitle) //"Ordens de Producao"
Else
	nOpca := AxVisual(Alias(),cTitle) //"Ordens de Producao"
EndIf

If nOpca == 1
	If lProcessa .And. M060ChkComp(cNum,cItem,cSeq)
		lPar:=Iif(PCount() < 5,.T.,.F.)
		// Verifica se foram geradas as OPs Filhas, SCs, Demandas, etc.
		M060DelOp(lPar,@cAlias,@lProcessou)
		M060PedVen(cNum,cProd)
	EndIf
EndIf

dbSelectArea("SC2")
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060Inclui³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de inclusao  de O.P.s                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void M060Inclui(ExpC1,ExpN1,ExpN2,ExpC2)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada no menu                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060Inclui(cAlias,cTitle,nOpcx)
Local nOpca		:= 0
Local aAuxArea	:= GetArea()
Local oTLogger	:= SmGetTblogger("database")
Private aHeader	   := {}
Private acols	   := {}               
Private aColsRot   := {}
Private cSeqC2     :="001", cNumOp, cItemOp , cLocal
Private aEstruLote :=  {}

nOpca := 	AxInclui(cAlias,cTitle,,,,"M060TudoOK()","M3M060Grv()") //"Ordens de Producao"
oTLogger:Insert("SC2")

If __lSX8
	If nOpcA == 1
		ConfirmSX8()
		oTLogger:Insert("SD4")
	Else
		RollBackSx8()
	EndIf
EndIf
If Len(aSolLot) > 0
	//Função para gravar solicitação de compra.
	M060GrvSol()
EndIf
RestArea(aAuxArea)
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060GrvSol³ Autor ³Wilson Jorge Tedokon   ³ Data ³ 13/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravação da solicitação de compra                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060GrvSol(lConsPed)
Local nZ        := 0
Local nX        := 0
Local lPedCom   := .F.
Local nNecessid := 0
Local nPedCom   := 0
Local cNumSol   := ""
Local cFilter   := ""
Local cOp       := ""
Local cItem     := "01"
Local aAreaSC7  := SC7->( GetArea() )
Local aAreaSC8  := SC8->( GetArea() )
Local lMultiExp := IsInCallStack("M350GrMult")
Local cProdAnt  := ""
Local aAtuSZ5   := {}
Local lRet       := .F.
Local lGera      := .T.
Local oLogger    := Logger():New(STR0094)

Default lConsPed := .T.
lIncl := .T.

For nz := 1 To Len(aSolLot)
	
	//Se for geração multipla de SC a partir da explosão, atualiza o código para obter a explosao correta
	If lMultiExp
		cCodExpl := aSolLot[nZ][11]
	EndIf
	
	cOp := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	nNecessid := aSolLot[nz,2]
	
	If lConsPed
		cFilter := " C7_STATUS $ '1/2' "

		SC7->( dbSetFilter({|| &cFilter },cFilter)  )
		SC8->( DbSetOrder(5) )
		
		SC7->( DbGoTop() )
		
		Do While SC7->( !Eof() )
			If SC8->( DbSeek( xFilial("SC8") + SC7->C7_NUMPED + aSolLot[nz,1] ) ) .And. ( Empty(SC8->C8_OP) .Or. SC8->C8_OP == cOp )
				nPedCom := SC8->C8_QUANT - SC8->C8_QUJE
				If nPedCom >= nNecessid
					lPedCom   := .T.
					oLogger:Put(STR0095,STR0096 + SC7->C7_NUMPED + STR0097 + aSolLot[nz,1] + ;
					STR0099 + AllTrim( Str(nPedcom) ))
				Else
					nNecessid := nNecessid - nPedCom
					oLogger:Put(STR0095,STR0096 + SC7->C7_NUMPED + STR0098 + aSolLot[nz,1] + ;
					STR0099 + AllTrim( Str(nPedcom) )) 
				EndIf
			EndIf
			SC7->( DbSkip() )
		EndDo
		SC7->( DbClearFilter() )
	EndIf
	
	If !lPedCom
		//-------------------------------------------------------------------------
		//Antes de gerar a SC atualiza as explosões com os numeros das SC, 
		//aglutina as quantidades dos produtos iguais e corrige a numeração dos itens
		//-------------------------------------------------------------------------
		If IsInCallStack("SM3M350") .And. IsInCallStack({"M350GrMult","M350GeraSC"})
			cOp:=""
		EndIf
		If IsInCallStack("SM3M350") .And. lMultiExp
			For nX := nZ To Len(aSolLot)
				cProdAnt := aSolLot[nX][1]
				Aadd(aAtuSZ5,aSolLot[nX][11]+aSolLot[nX,1])
				nX++
				If nX <= Len(aSolLot) .And. aSolLot[nX][1] == cProdAnt
					aSolLot[nX][2]  += aSolLot[nX-1][2]//aglutina quantidade
					nX--
				Else
					nZ := nX-1
					Exit
				EndIf
			Next nX
			
			nNecessid := aSolLot[nz,2]
		EndIf 
		
		cNumSol := M060GravC0(aSolLot[nz,1],nNecessid,cOp,aSolLot[nz,4],aSolLot[nz,5],;
			nNecessid,aSolLot[nz,7],aSolLot[nz,9],Iif(IsInCallStack("SM3M350"),cNumSol,NIL),Iif(IsInCallStack("SM3M350"),cItem,NIL))
		oLogger:Put(STR0100,STR0101 + cNumSol + STR0102 + aSolLot[nz,1] )
		lRet := .T.
		//Atualiza número de SC para Explosões
		If IsInCallStack("SM3M350")
			If !lMultiExp
				If(SZ5->(DBSeek(xFilial("SZ5")+SZ4->Z4_NUM+aSolLot[nz,1])))
					RecLock("SZ5",.F.)
					SZ5->Z5_SC := cNumSol + cItem
					MsUnlock()
				EndIf
			Else
				For nX := 1 To Len(aAtuSZ5)
					If(SZ5->(DBSeek(xFilial("SZ5")+aAtuSZ5[nX])))
						RecLock("SZ5",.F.)
						SZ5->Z5_SC := cNumSol + cItem
						MsUnlock()
					EndIf
				Next nX
				aAtuSZ5 := {}
			EndIf
			cItem := Soma1(cItem,Len(cItem))
		EndIf
	EndIf
	lPedCom := .F.
Next nZ

oLogger:Show()
aSolLot := {}

RestArea(aAreaSC7)
RestArea(aAreaSC8)

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060IncGrd³ Autor ³Wilson Jorge Tedokon   ³ Data ³ 13/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de inclusao  de O.P. para produtos com grade      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void M060IncGrd(ExpC1,ExpN1,ExpN2,ExpC2)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada no menu                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060IncGRD(cAlias,cTitle,nOpcx)
Local nOpca		:= 0
Local aAuxArea	:= GetArea()
Local oTLogger	:= SmGetTblogger("database")

Private aHeader	   := {}
Private acols	   := {}               
Private aColsRot   := {}
Private aOpGrade   := {}
Private cSeqC2     :="001", cNumOp, cItemOp , cLocal
Private aEstruLote :=  {}

If Pergunte("M3M06G",.T.)
	RegToMemory("SC2",.T.)
	GetGrade("SC2", MV_PAR01, .T.)	

	Pergunte("M3M060",.F.) //Restaura o pergunte padrão
	
	If !Empty(M->C2_CODPROD)
		nOpca := 	AxInclui(cAlias,cTitle,,,,"M060TudoOK()","M3M060Grv()") //"Ordens de Producao"
		
		If __lSX8
			If nOpcA == 1
				ConfirmSX8()
				oTLogger:Insert("SC2")
			Else
				RollBackSx8()
			EndIf
		EndIf
		If Len(aSolLot) > 0
			//Função para gravar solicitação de compra.
			M060GrvSol()
		EndIf
	EndIf
EndIf

Pergunte("M3M060",.F.)

RestArea(aAuxArea)
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060Altera³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de alteracao de O.P.s                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void M060Altera(ExpC1,ExpN1,ExpN2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada no menu                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060Altera(cAlias,cTitle,nOpcx)
Local oDlg
Local oWnd		:=	GetMainWnd()
Local nOpca		:=	0
Local aAlter	:=	{}
Local bCampo	:=	{ |nCpo| Field(nCpo) }
Local nRecSC2	:=	0
Local cNum		:=	''
Local cItem		:=	''
Local cSeq		:=	''
Local cSeqPai	:=	''
Local cUM 		:=	''
Local cObs		:=	''
Local nDifFim   :=	0
Local nDifIni	:=	0
Local nQuant    :=	0
Local nQuant2UM :=	0
Local aAreaSC2  :=	''
Local aBackRot  :=	aClone(aRotina)
Local aSize		:=	MsAdvSize(,.T.)
Local dDatPri
Local dDatPrf
Local dEmissao
Local dDataAnt
Local i			:= 0
local oTLogger	:= SmGetTblogger("database")
local aSnapShot

If !Empty(SC2->C2_DATRF)
	Help(2,"M060NAOALT",STR0014,"") //"Esta Ordem de Producao já foi Apontada, portanto, não poderá ser Alterada."
	Return .F.
EndIf

dbSelectArea("SC2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para posterior alteracao de OPs filhas  ³
//³ OPs Sacramentadas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNum	:= SC2->C2_NUM
cItem	:= SC2->C2_ITEM
cSeq 	:= SC2->C2_SEQUEN
cSeqPai := SC2->C2_SEQPAI
dDatPri := SC2->C2_DATPRI
dDatPrf := SC2->C2_DATPRF

aAreaSC2:=SC2->(GetArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a integridade dos campos de Bancos de Dados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR i := 1 TO FCount()
	M->&(EVAL(bCampo,i)) := FieldGet(i)
NEXT i

dbSeek(xFilial("SC2")+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)	
Do While !Eof() .And. SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN == cNum+cItem+cSeq .And. cFilSC2 == SC2->C2_Filial
	nQuant+= (C2_QUANT - C2_QUJE - C2_PERDA - C2_RESIDUO)
	dbSkip()
EndDo
RestArea(aAreaSC2)     	
M->C2_CODPROD := M->C2_CODPROD
M->C2_QUANT   := nQuant

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para rotina de Alteracao de OPs                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aSnapShot := SmTabSnapShot("SC2")
nOpca := AxAltera(Alias(),cTitle,,,,"M060TudoOK()") //"Ordens de Producao"

IF nOpca == 1
	oTLogger:Update("SC2", aSnapShot)
	cUM     :=SC2->C2_CODUM
	cObs    :=SC2->C2_OBS
	dEmissao:=SC2->C2_EMISSAO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para posterior alteracao de OPs filhas  ³
	//³ OPs Sacramentadas                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dEmissao := SC2->C2_EMISSAO
	cObs	 := SC2->C2_OBS	
	dDatIni  := SC2->C2_DATPRI	
	dDatFim  := SC2->C2_DATPRF
	
	dbSelectArea("SC2")
	dbSetOrder(1)
	nRecSC2 := Recno()
	
	dbSeek(xFilial("SC2")+cNum+cItem+cSeq)
	
	While !Eof() .And. C2_NUM+C2_ITEM == cNum+cItem .And. cFilSC2 == SC2->C2_Filial
		aSnapShot := SmTabSnapShot("SC2")
		RecLock("SC2",.F.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ So' gravar  a observacao nas OP's Pai                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If cSeq == C2_SEQUEN
			C2_OBS 		:= cObs     	
		EndIf
		C2_CODUM 	:= cUM
		C2_DATPRI	:= dDatIni
		C2_DATPRF	:= dDatFim
		C2_EMISSAO	:= dEmissao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso usuario desejar, gravar Observacao nas OPs Intermed. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par06 == 1
			C2_OBS		:= cObs
		EndIf
		C2_EMISSAO		:= dEmissao
		MsUnLock()
		oTLogger:Update("SC2", aSnapShot)
		dbSkip()
	End
	dbGoto(nRecSC2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a alteracao das datas previstas p/ Inicio/Fim        ³
	//³ Caso alterou a data prevista de termino e o parametro permitir³
	//³ acerta data das OPs anteriores                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDatPrf # SC2->C2_DATPRF
		If dDatPrf < SC2->C2_DATPRF
			nDifFim:=SC2->C2_DATPRF - dDatPrf
			dbSkip()
			Do While !Eof() .And. C2_NUM+C2_ITEM == cNum+cItem .And. cFilSC2 == SC2->C2_Filial
				If Empty(C2_DATRF)
					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					C2_DATPRI	:= C2_DATPRI + nDifFim
					C2_DATPRF	:= C2_DATPRF + nDifFim
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot) 
				EndIf
				dbSkip()
			EndDo
			dbGoto(nRecSC2)	
		Else
			nDifFim:=dDatPrf - SC2->C2_DATPRF
			dbSkip()
			Do While !Eof() .And. C2_NUM+C2_ITEM == cNum+cItem .And. cFilSC2 == SC2->C2_Filial
				If Empty(C2_DATRF)
					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					C2_DATPRI	:= C2_DATPRI - nDifFim
					C2_DATPRF	:= C2_DATPRF - nDifFim
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot) 
				EndIf
				dbSkip()
			EndDo
			dbGoto(nRecSC2)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso alterou a data prevista de inicio e o parametro permitir ³
	//³ acerta data das OPs posteriores                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDatPri # SC2->C2_DATPRI
		If dDatPri < SC2->C2_DATPRI
			nDifIni:=SC2->C2_DATPRI - dDatPri
			dbSkip()
			Do While !Eof() .And. C2_NUM+C2_ITEM == cNum+cItem .And. C2_SEQUEN > cSeq .And. C2_SEQPAI > cSeqPai .And. cFilSC2 == SC2->C2_Filial
				If Empty(C2_DATRF)
					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					C2_DATPRI	:= C2_DATPRI + nDifIni
					C2_DATPRF	:= C2_DATPRF + nDifIni
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot) 
				EndIf
				dbSkip()
			EndDo
		Else
			nDifIni:=dDatPri - SC2->C2_DATPRI
			dbSkip()
			Do While !Eof() .And. C2_NUM+C2_ITEM == cNum+cItem .And. C2_SEQUEN > cSeq .And. C2_SEQPAI > cSeqPai .And. cFilSC2 == SC2->C2_Filial
				If Empty(C2_DATRF)
					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					C2_DATPRI	:= C2_DATPRI - nDifIni
					C2_DATPRF 	:= C2_DATPRF - nDifIni
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot) 
				EndIf
				dbSkip()
			EndDo
		EndIf   		 				
		dbGoto(nRecSC2)
	EndIf
Endif
aRotina := aBackRot
Return NIL

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060DelOP ³ Autor ³ Claudinei M. Benzi    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de exclusao de O.P.s                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void M060DelOP(ExpC1,ExpN1,ExpN2)	                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada no menu                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060DelOp(lPar,cAlias,lProcessou)
Local lRet      := .F.
Local cOp		:= ''
Local cNivel	:= ''
Local cNivel2	:= ''
Local nRegSC2	:= ''
Local nEntregSC8:= 0
Local nSavSc8   := 0
Local cOPOrig   := ''
Local cOPAtual  := ''
Local aTravas	:= {}
Local cNumOp  := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
local oTLogger := SmGetTblogger("database")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas qdo OP por PV         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAlias)
M060DelSD3(cNumOp,@lExcluiSC2)

If lExcluiSC2 .And. SC2->C2_QUJE <= 0
	dbSelectArea("SG1")
	dbSeek(xFilial("SG1")+SC2->C2_CODPROD)
	cNivel := G1_NIV
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a Exclusao for manual, le o proximo registro para     ³
	//³ deletar todas as OPs filho c/mesmo Numero e Item.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC2")
	nRegSC2 := RecNo()
	dbSetOrder(1)
	cOp     := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	cOPOrig := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	
	//Efetua a exclusão da solicitação de compra da OP pai
	dbSelectArea("SC8")
	dbSetOrder(4) // D4_OP+D4_CODPROD+D4_LOCAL+D4_LOTE
	
	If SC8->(dbSeek(xFilial("SC8")+cOPOrig))
		Desvincula(cOPOrig,cFilSC1)
	Else
		ExlcuiSC(cOPOrig,cFilSC1)
	EndIf
	
	//Verifica se a OP foi gerada a partir de uma explosão e a libera.
	LiberaExp(SC2->C2_NUM)
	
	SC2->(dbSkip())
	//-- Controla a ExclusÆo das OP's Filhas
	cOPAtual := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	cNumOp  := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	While !SC2->(EOF()) .And. SC2->(C2_NUM+C2_ITEM) == SubStr(cOp,1,8) .And. lExcluiSC2 .And. cFilSC2 == SC2->C2_Filial
		
		//Efetua a exclusão das solicitações de compra das OPs filhas
		If SC8->(dbSeek(xFilial("SC8")+cOPAtual))
			Desvincula(cOpAtual,cFilSC1)
		Else
			ExlcuiSC(cOpAtual,cFilSC1)
		EndIf
		
		DBSetOrder(1)
		dbSelectArea("SC2")
		
		M060DelSD3(cNumOp,@lExcluiSC2)
		If !lExcluiSC2
			dbSelectArea("SC2")
			dbSkip()
			Loop
		EndIf
		dbSelectArea("SC2")
		If C2_QUJE > 0
			lProcessou:=.T. // Variavel usada apenas na Rotina de Cancelamento de OPs
			cNivel2 := SG1->G1_NIV
			dbSkip()
			While !EOF() .And. C2_NUM+C2_ITEM == SubStr(cOp,1,8) .And. cFilSC2 == SC2->C2_Filial
				dbSelectArea("SG1")
				dbSeek(xFilial("SG1")+SC2->C2_CODPROD)
				If G1_NIV <= cNivel2
					dbSelectArea("SC2")
					Exit
				EndIf
				dbSelectArea("SC2")
				dbSkip()
			EndDo
			Loop
		EndIf
		dbSelectArea("SC2")
		cOp := C2_NUM+C2_ITEM+C2_SEQUEN
		dbSelectArea("SD4")
		dbSetOrder(2)
		dbSeek(xFilial("SD4")+cOp)
		While !EOF() .And. D4_OP == cOp .And. cFilSD4 == SD4->D4_Filial
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza arquivo de empenhos               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GravaEmp(SD4->D4_CODPROD,;
					SD4->D4_LOCAL,;
					SD4->D4_QUANT,;
					SD4->D4_OP,;
					SD4->D4_TRT,;
					NIL,;
					NIL,;
					SD4->D4_OPORIG,;
					SD4->D4_DATA,;
					@aTravas,;
					.T.,;
					NIL,;
					NIL,;
					SD4->D4_LOTE,;//Lote
					SD4->D4_DTVALID,;//Validade
					SD4->D4_DTFABRI)//Fabricação
					
				
				
				dbSetOrder(1)
				dbSelectArea("SC8")
				dbSetOrder(4)
				If dbSeek(xFilial("SC8")+cOp)
					While !EOF() .And. C8_OP == cOp .And. xFilial("SC8") == SC8->C8_Filial
						
						dbSkip()
						nSavSc8 := RecNo()
						dbSkip(-1)
						
						If C8_CODPROD == SD4->D4_CODPROD
							nEntregSC8:=SC8->C8_QUJE

							// Caso ja haja qtd ENTREGUE no PC
							If nEntregSC8 > 0
								RecLock("SC8",.F.)
								C8_QUANT 	:= SC8->C8_QUJE
								MsUnlock()
							EndIf
						EndIf
						dbGoto(nSavSc8)
					EndDo
				EndIf
				dbSetOrder(1)
			
		dbSelectArea("SD4")
			RecLock("SD4",.F.)
			dbDelete()
			MsUnLock()
			oTLogger:Delete("SD4")
			dbSkip()
		EndDo
		SMAvalOP(SC2->C2_CODPROD,SC2->C2_LOCAL,SC2->C2_QUANT,"E",2,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
		dbSelectArea("SC2")
		RecLock(cAlias,.F.,.T.)
		dbDelete()
		MsUnLock()
		oTLogger:Delete("SC2")
		dbSkip()
	EndDo
	dbSelectArea("SC2")
	dbGoTo(nRegSC2)
	cOp := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	dbSelectArea("SD4")
	dbSetOrder(2)
	If dbSeek(xFilial("SD4")+cOp)
		While !EOF() .And. D4_OP == cOp .And. cFilSD4 == SD4->D4_Filial
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza arquivo de empenhos               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GravaEmp(SD4->D4_CODPROD,;
				SD4->D4_LOCAL,;
				SD4->D4_QUANT,;
				SD4->D4_OP,;
				SD4->D4_TRT,;
				NIL,;
				NIL,;
				SD4->D4_OPORIG,;
				SD4->D4_DATA,;
				@aTravas,;
				.T.,;
				NIL,;
				NIL,;
				SD4->D4_LOTE,;//Lote
				SD4->D4_DTVALID,;//Validade
				SD4->D4_DTFABRI)//Fabricação

				
			/*
				dbSelectArea("SC1")
				dbSetOrder(3)
				dbSeek(xFilial("SC1")+cOpAtual)
				While !EOF() .And. C1_OP == cOpAtual .And. cFilSC1 == SC1->C1_Filial
					
					If C1_CODPROD == SD4->D4_CODPROD
						
						// Caso ja haja qtd no PC, iguala qtd na SC e retira vinculo
						// do PC com a SC, antes de apaga-la
						If SC1->C1_QUJE > 0
							RecLock("SC1",.F.)
							C1_QUANT 	:= C1_QUJE
							MsUnlock()
						    dbSelectArea("SC8")
		    				dbSetOrder(4)
						    If dbSeek(xFilial("SC8")+cOp)
						    	While !EOF() .And. C8_OP == cOpAtual .And. cFilSC8 == SC8->C8_Filial
						    	    If C8_CODPROD == SD4->D4_CODPROD
										// Mostra aviso quando SC ja gerou PC
										Aviso(STR0018,STR0019+SC8->C8_NUMPED+"/"+SC8->C8_ITEM+STR0020,{'Ok'}) //"Atencao"###"Uma Solicitacao de Compra amarrada ao Pedido/Item "###" foi exclu¡da. Verifique o status deste Pedido de Compra."
										Reclock("SC8",.F.)
										C8_NUMSC 	:= Criavar("SC8","C8_NUMSC")
										C8_ITEMSC 	:= CriaVar("SC8","C8_ITEMSC")
										MsUnlock()
									EndIf	
									dbSkip()
								End	
							EndIf
							dbSetOrder(1)	
							dbSelectArea("SC1")
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza o Saldo Solic. de Compras          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lRet := SMAvalSC(2,"SC1") .Or. lRet

						**** Gerar Carta de Correcao do Pedido
						cNumSC  := SC1->C1_NUMSOL
						RecLock("SC1",.F.,.T.)
						C1_OBS 	:= STR0017 //"CANCELADA PELO SISTEMA."
						dbDelete()
						MsUnLock()
						SMExcluiCabSC(cNumSC)
					EndIf
					dbSkip()
				EndDo
				dbSetOrder(1)
				*/
				dbSelectArea("SC8")
				dbSetOrder(4)
				dbSeek(xFilial("SC8")+cOp)
				While !EOF() .And. C8_OP == cOp .And. cFilSC8 == SC8->C8_Filial
					
					If C8_CODPROD == SD4->D4_CODPROD
						nEntregSC8:=SC8->C8_QUJE
						SMAvalOP(SC8->C8_CODPROD,SC8->C8_LOCAL,SC8->C8_QUANT-nEntregSC8,"E",2,SD4->D4_LOTE)
						// Caso ja haja qtd ENTREGUE no PC
						If nEntregSC8 > 0
							RecLock("SC8",.F.)
							C8_QUANT := SC8->C8_QUJE
							MsUnlock()
						EndIf
					EndIf
					dbSkip()
				EndDo
				dbSetOrder(1)
			
			dbSelectArea("SD4")
			RecLock("SD4",.F.,.T.)
			dbDelete()
			MsUnLock()
			oTLogger:Delete("SD4")
			dbSkip()
		EndDo
		If lRet
			SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		EndIf
	EndIf
	dbSetOrder(1)
	SMAvalOP(SC2->C2_CODPROD,SC2->C2_LOCAL,SC2->C2_QUANT,"E",2,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)

	dbSelectArea("SC2")
	RecLock(cAlias,.F.,.T.)
	dbDelete()
	MsUnLock()
	oTLogger:Delete("SC2")
Else
	lProcessou:=.T. // Variavel usada apenas na Rotina de Cancelamento de OPs
EndIf
dbSelectArea("SC2")
dbSkip()			
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o   ³ MontEstru³ Autor ³ Eveli Morasco         ³ Data ³ 09/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o³ Monta array com estrutura do produto                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ MontEstru(ExpC1,ExpN1,ExpD1,ExpC2,ExpN2,ExpC3,ExpL1,ExpC4, ³±±
±±³          ³           ExpL2,ExpC5)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade a ser explodida                         ³±±
±±³          ³ ExpD1 = Data Prevista de Entrega                           ³±±
±±³          ³ ExpN2 = Sequencia da OP                                    ³±±
±±³          ³ ExpL1 = Considera saldo em estoque (.T. Sim .F. Nao)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MontEstru(cProduto,nQuantPai,dEntrega,cSeqPai,lOne,cOpOrig)
Local nR		:= 0
Local nRegSC2	:= 0
Local nQuantItem:= 0
Local nQtyStok	:= 0
Local nNecessid	:= 0
Local nX		:= 0
Local cOp		:= ''
Local cTipo		:= ''
Local nSalB1	:= SB1->(Recno())
Local nSG1		:= 0
Local aQtdes	:= {}
Local nRecSB1	:= 0
Local cLocalSC1	:= ""
Local aOps		:= {}
Local nBaixa	:= 0
Local aEstru	:= {}
Local aTravas	:= {}
Local aEmp     := {}
Local nCount   := 0
Local cLote    := ""
Default cOpOrig := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava nas Ops filhas o numero da sequencia da Op Pai    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeqPai := IIf(cSeqPai != NIL,cSeqPai,"000")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o numero da OP que serao gerados os empenhos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cOp := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array aEstru                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstru := M060Estru(cProduto,nQuantPai,SC2->C2_DATPRI)

For nSG1 := 1 to Len(aEstru)

	If Empty(aEstru[nSG1,1])
		Loop
	Endif
	
	aQtdes     := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SB1                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQuantItem := aEstru[nSG1,2]
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+aEstru[nSG1,1])
	If nQuantItem == 0
		Loop
	EndIf
	
	If !Empty(aEstruLote)
		CompLTEst(@aEstru,nSG1)
	EndIf
	
	nQtyStok := AlocSald( { aEstru[nSG1,1],aEstru[nSG1,3],aEstru[nSG1,7],aEstru[nSG1,9],aEstru[nSG1,8] } ,nQuantItem,@aEmp)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula necessidade para o produto     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQtyStok   := IIF(nQtyStok<0,0,nQtyStok)
	If nQuantItem < 0
		nNecessid := nQuantItem
	Else
		nNecessid := IIF(nQtyStok >= nQuantItem,0,nQuantItem - nQtyStok)
	EndIf
	
	//gero empenho para a quantidade que vai ser solicitada. Precisamos gerar o empenho correto para a materia prima,
	//ou até para o produto intermediaro quando o parâmetro MV_GERAOPI é falso, pois ele se comporta de forma similar ao da materia prima.
	If nNecessid > 0 .And. (!lGeraOPI .Or. (chkMatPrim(aEstru[nSG1,1]) .or. chkServ(aEstru[nSG1,1])))
		Aadd(aEmp,{Space(Len(SB2->B2_LOTE)),SB1->B1_LOCAL, ctod(""), ctod(""), nNecessid } )
	EndIf	
	cLocalSC1	:=aEstru[nSG1,3]
	nRecSB1		:=SB1->(Recno())
	dbSelectArea("SG1")
	dbSetOrder(2) 
	If dbSeek(xFilial("SG1")+aEstru[nSG1,1])
		cTipo := "F"
	Else
		cTipo := "C"
	Endif
	If cTipo == "F" .And. !lGeraOPI
		cTipo := "I"
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera Solicitacoes de Compras ou OPs intermediarias ³
	//³ caso haja necessidade.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nNecessid > 0
		If Len(aEmp) > 0
			cLote := aEmp[1,1]
		EndIf	
		If cTipo # "C"     
			
			aOps:={}
			aQtdes := CalcLote(aEstru[nSG1,1],nNecessid,"F") 
			nRegSC2 := SC2->(RecNo())
			SB1->(dbGoto(nRecSB1))
		                         
			For nX := 1 To Len(aQtdes)
				
 		
 				If !lOne .and. !chkServ( aEstru[nSG1,1])                        
					If lGeraOPI  .and. !chkMatPrim(	aEstru[nSG1,1]) // se o produto não for materia prima
				        // gera ordem de produção de acordo com a qtd do sub-item, ignora lote economico
						cSeqC2:=Soma1(cSeqC2,Len(SC2->C2_SEQUEN))
						
						If SmUseLote(SB1->B1_CODPROD) $ "L/F" .And. SB1->B1_TIPO == '4' 
							M060GeraC2(	aEstru[nSG1,1],aQtdes[nX],,dEntrega  ,SC2->C2_DATAJI,cSeqPai,,NIL,"",SC2->C2_NUM,cItemOp,cSeqC2,cObs,aEstru[nSG1,7],aEstru[nSG1,8],aEstru[nSG1,9])
						Else
							M060GeraC2(aEstru[nSG1,1],aQtdes[nX],,dEntrega  ,SC2->C2_DATAJI,cSeqPai,,NIL,aEstru[nSG1,3],SC2->C2_NUM,cItemOp,cSeqC2,cObs,,,,SC2->C2_APROVA, SC2->C2_TEC)
						EndIf
						AADD(aOps,SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)
						dbSelectArea("SG1")
						nR := RecNo()					
						MontEstru(aEstru[nSG1,1],aQtdes[nX],SC2->C2_DATPRF,cSeqC2,lOne,cOp)
						
					ElseIf lGeraSc .and. chkMatPrim(aEstru[nSG1,1]) // se o produto for materia prima         
						If nSG1 == 1
							cOp := SC2->C2_NUM+SC2->C2_ITEM+ cSeqC2
						EndIf
						M060GeraC0( aEstru[nSG1,1], aQtdes[nX], cOp, dEntrega, nx, nNecessid, cLocalSC1, cLote)
					EndIf				
				EndIf
			Next nX   

			SC2->(dbGoTo(nRegSC2))
		
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se deve quebrar pelo Lote Economico ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aQtdes := CalcLote(aEstru[nSG1,1],nNecessid,"C")
			If SubStr(aEstru[nSG1,1],1,3) != "MOD"
				If lGeraSc
					For nX := 1 To Len(aQtdes)
						M060GeraC0(aEstru[nSG1,1],aQtdes[nX],cOp,dEntrega,nx,nNecessid,cLocalSC1,cLote)
					Next nX
				Endif
			EndIf
			dbSelectArea("SG1")
		Endif
	EndIf
	If !lGeraOPI  //se o parametro MV_GERAOPI for F, mesmo assim gera empenho
		aQtdes := CalcLote(aEstru[nSG1,1],nNecessid,"F") 
		nRegSC2 := SC2->(RecNo())
		For nX := 1 To Len(aEmp)
			cOp := SC2->C2_NUM+cItemOp+cSeqC2

			GravaEmp(aEstru[nSG1,1],;
						aEmp[nX,2],;
						NoRound(aEmp[nX,5],5),;
						cOp,;
						aEstru[nSG1,4],;
						Nil,;
						Nil,;
						cOpOrig,;
						dEntrega,;
						@aTravas,;
						.F.,;
						.T.,;
						.T.,;
						aEmp[nX,1],;//Lote
						aEmp[nX,4],;//Validade
						aEmp[nX,3],;//Fabricação
						)
		Next nX
		SC2->(dbGoTo(nRegSC2))
	EndIf
	If nQuantItem > 0 .Or. nQuantItem < 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Amarra empenhos com OPs geradas            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nQuantItem > 0 .And. cTipo # "C" .And. lGeraOPI 
			If Len(aOps) > 0
				For nx:=1 to Len(aQtdes)
					nBaixa:=IF(nQuantItem>aQtdes[nx],aQtdes[nx],nQuantItem)
					If SmUseLote(SB1->B1_CODPROD) $ "F/N" .And. SB1->B1_TIPO == '4' 
						GravaEmp(aEstru[nSG1,1],;
								SB1->B1_LOCAL,;
								NoRound(nBaixa,5),;
								cOp,;
								aEstru[nSG1,4],;						
								NIL,;
								NIL,;
								cOpOrig,;
								dEntrega,;
								@aTravas,;
								.F.,;
								.T.,;
								.T.,;
								"",;//Lote
								StoD(""),;//Validade												
								StoD(""),;//Fabricação												
								)
					Else
						GravaEmp(aEstru[nSG1,1],;
								aEstru[nSG1,3],;
								NoRound(nBaixa,5),;
								cOp,;
								aEstru[nSG1,4],;						
								NIL,;
								NIL,;
								cOpOrig,;
								dEntrega,;
								@aTravas,;
								.F.,;
								.T.,;
								.T.,;
								aEstru[nSG1,7],;//Lote
								aEstru[nSG1,8],;//Validade	
								aEstru[nSG1,9],;//Fabricação										
								)
					EndIF
					nQuantItem-=nBaixa
				Next nx
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Empenho de qtd que ja existente ou    ³
		//³ quantidade que nao precisa ser produzida.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nQuantItem # 0 .And. SB1->B1_TIPO != "5" .And. lGeraOPI //outros			
		  					
			For nCount := 1 To Len(aEmp)
				GravaEmp(aEstru[nSG1,1],;
				aEmp[nCount,2],;//local
				NoRound(aEmp[nCount,5],5),;//quantidade empenhada por armazem/lote
				cOp,;
				aEstru[nSG1,4],;
				NIL,;
				NIL,;
				cOpOrig,;
				dEntrega,;
				@aTravas,;
				.F.,;
				.T.,;
				.T.,;
				aEmp[nCount,1],;//Lote
				aEmp[nCount,4],;//Validade												
				aEmp[nCount,3],;//Fabricação												
				)
			Next nCount			
		EndIf
	EndIf
Next
SB1->(dbGoTo(nSalB1))

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060GeraC2³ Autor ³ Claudinei M. Benzi    ³ Data ³ 10.01.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera O.P. para Produto e quantidade informada via param.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ M060GeraC2(ExpC1,ExpN1,ExpD1,ExpD2,ExpD3,ExpC2,ExpN2,ExpC3,³±±
±±³          ³            ExpL1,ExpL2,ExpC4,ExpC5,ExpC6,ExpC7)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto                                  ³±±
±±³          ³ ExpN1 = Quantidade da OP                                   ³±±
±±³          ³ ExpD1 = Data de inicio da OP                               ³±±
±±³          ³ ExpD2 = Data de entrega da OP                              ³±±
±±³          ³ ExpD3 = Data ajustada de entrega da OP                     ³±±
±±³          ³ ExpN2 = Sequencia da OP                                    ³±±
±±³          ³ ExpL1 = Utiliza Local padrao                               ³±±
±±³          ³ ExpL2 = OP gerada por Pedido de Venda                      ³±±
±±³          ³ ExpC4 = Local considerado                                  ³±±
±±³          ³ ExpC8 = Numero da OP                                       ³±±
±±³          ³ ExpC9 = Item da Op                                         ³±±
±±³          ³ ExpCA = Sequencia da OP                                    ³±±
±±³          ³ ExpCC = Observacao da OP                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060GeraC2(cProduto,nQuant,dInicio,dEntrega,dAjusFim,cSeqPai,lLOCAL,lPedido,cLocal,cNumOp,cItemOp,cSeqC2,cObs,cLote,dDtFabri,dDtValid,cAprova,cTec)
Local nPrazo := 0
Local oTLogger := SmGetTblogger("database")
Local lLogInclui := .F.
Local aSnapShot 
Default cLote := ""
nPrazo		:= CalcPrazo(cProduto,nQuant)
dInicio		:= IIf( dInicio  == NIL, dEntrega - nPrazo,dInicio)
dEntrega	:= IIf( dEntrega == NIL, dInicio + nPrazo,dEntrega)
dAjusFim	:= IIf( dAjusFim == NIL, "" , dAjusFim)
lLOCAL		:= IIf( lLOCAL  == NIL, .T., lLOCAL )
lPedido		:= IIf( lPedido  == NIL, .F., lPedido )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava nas Ops filhas o numero da sequencia da Op Pai    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeqPai := IIf(cSeqPai != NIL,cSeqPai,"000")

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProduto)

dbSelectArea("SC2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza dados padroes do arquivo de O.P.s              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF inclui
	lLogInclui := .T.
	RecLock("SC2",.T.)
Else
	dbSeek(xFilial("SC2")+cNumOp+cItemOp+cSeqC2)
	IF Found()
		SMAvalOP(cProduto,IIf(lLOCAL,SB1->B1_LOCAL,cLocal),SC2->C2_QUANT,"E",2,SD3->D3_LOTE,D3->C2_DTVALID,SC2->C2_DTFABRI)
		dbSelectArea("SC2")
		aSnapShot := SmTabSnapShot("SC2")
		RecLock("SC2",.F.)
	Else
		lLogInclui := .T.
		RecLock("SC2",.T.)
	Endif
Endif
C2_FILIAL   := xFilial("SC2")
C2_CODPROD	:= cProduto
C2_NUM		:= cNumOp
C2_ITEM		:= cItemOp
C2_SEQUEN	:= cSeqC2
C2_EMISSAO	:= dDataBase()
C2_LOCAL	:= IIf(lLOCAL,SB1->B1_LOCAL,cLocal)
C2_CODUM	:= SB1->B1_CODUM
C2_QUANT	:= nQuant
C2_SEGUM    := SB1->B1_SEGUM
C2_UNSVEN   := SMConvUM(cProduto,nQuant,"2")
C2_DATPRF	:= dEntrega
C2_DATPRI	:= dInicio
C2_SEQPAI	:= cSeqPai
C2_PEDIDO	:= IIF(lPedido,cPedido,"")
C2_ITEMPV	:= IIF(lPedido,cItemPv,"")
C2_APROVA	:= cAprova
C2_LAPRV	:= Iif(!Empty(cAprova),"N","")
C2_TEC		:= cTec
If !Empty(cLote)
	C2_LOTE    := cLote
	C2_DTFABRI := dDtFabri
	C2_DTVALID := dDtValid
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso usuario desejar, gravarObservacao nas OPs Intermed.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsInCallStack("SM3M350")
	C2_OBS	:= "Ordem de Produção gerada a partir da Explosão " + SZ4->Z4_NUM
Else
	If mv_par06 == 1
		C2_OBS	:= cObs
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza data de ajuste caso a OP PAI tenha sido ajustada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(dAjusFim)
	C2_DATAJF	:= dAjusFim
	C2_DATAJI 	:= (dAjusFim-nPrazo)
EndIf

MsUnLock()
If lLogInclui == .T.
	oTLogger:Insert("SC2")
Else
	oTLogger:Update("SC2", aSnapShot)
Endif

SMAvalOP(cProduto,IIf(lLOCAL,SB1->B1_LOCAL,cLocal),SC2->C2_QUANT,"E",1,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)


Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060GeraC0³ Autor ³ Claudinei M. Benzi    ³ Data ³ 10.01.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Solic. para produto na quantidade informada via param.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ M060GeraC0(ExpC1,ExpN1,ExpC2,ExpD1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto                                  ³±±
±±³          ³ ExpN1 = Quantidade da SC                                   ³±±
±±³          ³ ExpC2 = Numero da OP geradora                              ³±±
±±³          ³ ExpD1 = Data de entrega da SC                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060GeraC0(cProduto,nQuant,cOp,dEntrega,nx,nNecessid,cLocal,cLote,lSc)
Local nAchou
Local lQuant     :=.F.
Local lData      :=.F.
Local nQuantBaixa:=0


dEntrega	:= IIf( dEntrega == NIL, dDataBase(),dEntrega)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto correto.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1")+cProduto))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as SC's/CP's devem ser aglutinados ou se j     ³
//³ devems ser gerados.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSc

	nAchou:=ASCAN(aOpC1,{|x| x[1] == cProduto})
	If nAchou == 0
		AADD(aSolLot,{cProduto,nQuant,cOP,dEntrega,nx,nNecessid,NIL,NIL,SB1->B1_LOCAL,NIL })
	Else
		aSolLot[nAchou,6]+=nNecessid
	EndIf
Else
	If mv_par05 == 1
			M060GravC0(cProduto,nQuant,cOp,dEntrega,nx,nNecessid,,cLocal,,cLote)
	ElseIf mv_par05 == 2				// Aglutina por OP
		lIncl := .T.
		nAchou:=ASCAN(aOpC1,{|x| x[3] == cOP .And. x[1] == cProduto })
		If nAchou == 0
			AADD(aOpC1,{cProduto,nQuant,cOP,dEntrega,nx,nNecessid,NIL,cLocal,"",""})
		Else
			If aOpC1[nAchou,2] < aOpC1[nAchou,6]+nNecessid
				aOpC1[nAchou,2] += nQuant
			EndIf
			aOpC1[nAchou,6] += nNecessid
		EndIf

	Else									// Aglutina por Data de Necessidade
		lIncl := .T.
		nAchou:=ASCAN(aDataOpC1,{|x| x[1] == cProduto .And. x[4] == dEntrega .And. x[7] == NIL })
		If nAchou == 0
			AADD(aDataOpC1,{cProduto,nQuant,cOP,dEntrega,nx,nNecessid,NIL,cLocal,NIL})
		Else
			If aDataOpC1[nAchou,2] < aDataOpC1[nAchou,6]+nNecessid
				aDataOpC1[nAchou,2]+=nQuant
			EndIf
			aDataOpC1[nAchou,3]:=CriaVar("SC1","C1_OP")
			aDataOpC1[nAchou,6]+=nNecessid
		EndIf
	EndIf
EndIf

Return NIL

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060GravC0³ Autor ³ Marcos Bregantim      ³ Data ³ 29.04.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Solic. de compra                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M060GravC0(ExpC1,ExpN1,ExpC2,ExpD1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto                                  ³±±
±±³          ³ ExpN1 = Quantidade da SC                                   ³±±
±±³          ³ ExpC2 = Numero da OP geradora                              ³±±
±±³          ³ ExpD1 = Data de entrega da SC                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function M060GravC0(cProduto,nQuant,cOp,dEntrega,nx,nNecessid,lSemData,cLocal,cNumSolic,cItem)

Local nCount   := 0
Local aAreaSB1 := SB1->( GetArea() )
Local cSoma1   := "01"

If Valtype(cNumSolic) == NIL
	cNumSolic := ""
EndIf

If Valtype(cItem) == NIL .Or. Empty(cItem)
	cItem := "01"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto correto.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1")+cProduto))

lSemData:= IIF(lSemData==NIL,.F.,lSemData)

nx := IIF(nx==NIL,1,nx)

If lIncl
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera solicitacao de compra                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Empty(cNumSolic)
		SC0->( dbGoBottom() ) // vai ao ultimo, pois nao tem filial
		cNumSolic := GetSxENum("SC0", "C0_NUMSOL")

		RecLock("SC0",.T.)
		SC0->C0_FILIAL   := xFilial("SC0")
		SC0->C0_NUMSOL   := cNumSolic
		SC0->C0_SOLICIT  := cUsuario()
		SC0->C0_EMISSAO  := dDataBase()
		SC0->C0_STATUS	  := "1"
		If IsInCallStack("SM3M350") .And. !Empty(cCodExpl) //Executa apenas se a função foi chamada a partir da Explsoão
			SC0->C0_CODEXPL := cCodExpl
		EndIf
		SC0->( MsUnlock() )

		For nCount := 1 To Len(aOpc1)
			If aOPc1[nCount,3] == cOP
				aOpc1[nCount,9] := cNumSolic
				aOPc1[nCount,10]:= cSoma1
				cSoma1 := Soma1(cSoma1)
			EndIf
		Next nCount

	EndIf
	RecLock("SC1",.T.)
	SC1->C1_FILIAL := xFilial("SC1")
	SC1->C1_NUMSOL := cNumSolic
	SC1->C1_ITEM   := cItem
	SC1->C1_CODPROD:= cProduto
	SC1->C1_DESCRI := SB1->B1_DESCRI
	SC1->C1_CODUM  := SB1->B1_CODUM
	SC1->C1_QUANT  := nQuant
	SC1->C1_SEGUM  := SB1->B1_SEGUM
	SC1->C1_UNSVEN := SMConvUM(cProduto,nQuant,"2")
	SC1->C1_LOCAL  := cLocal
	SC1->C1_OP     := cOp
	SC1->C1_DATPRF := dEntrega
	SC1->( MsUnLock() )
	ConfirmSX8()
Else
	dbSelectArea("SC1")
	dbSetOrder(3)
	If dbSeek(xFilial("SC1")+cOp)
		While !EOF() .And. C1_OP == cOp .And. cFilSC1 == SC1->C1_Filial
			If C1_CODPROD == cProduto
				Exit
			EndIf
			dbSkip()
		EndDo
		If !EOF() .And. C1_OP+C1_CODPROD == cOp+cProduto
			RecLock("SC1",.F.)
			C1_QUANT	+= nQuant

			MsUnLock()
						
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera solicitacao de compra                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SC0")
			dbGoBottom()		// vai ao ultimo, pois nao tem filial
			cNumSolic := GetSxENum("SC0", "C0_NUMSOL")
			cItem     := "01"
			RecLock("SC0",.T.)
			C0_FILIAL   := xFilial("SC0")
			C0_NUMSOL	:=	cNumSolic
			C0_SOLICIT	:=	cUsuario()
			C0_EMISSAO	:=	dDataBase()
			C0_STATUS	:= "1"
			MsUnlock()
			dbSelectArea("SC1")
			RecLock("SC1",.T.)
			C1_FILIAL   := xFilial("SC1")
			C1_NUMSOL	:= cNumSolic
			C1_ITEM		:= cItem
			C1_CODPROD	:= cProduto
			C1_DESCRI   := SB1->B1_DESCRI
			C1_CODUM	:= SB1->B1_CODUM
			C1_DATPRF   := Iif (dEntrega == NIL, dDataBase(), dEntrega)
			C1_QUANT	:= nQuant
			C1_LOCAL	:= cLocal
			C1_OP		:= cOp
			C1_SEGUM    := SB1->B1_SEGUM
			C1_UNSVEN   := SMConvUM(cProduto,nQuant,"2")			
			MsUnLock()
			ConfirmSX8()
		EndIf
		
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera solicitacao de compra                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SC0")
		dbGoBottom()		// vai ao ultimo, pois nao tem filial
		cNumSolic := GetSxENum("SC0", "C0_NUMSOL")
		cItem     := "01"
		RecLock("SC0",.T.)
		C0_FILIAL   := xFilial("SC0")
		C0_NUMSOL	:=	cNumSolic
		C0_SOLICIT	:=	cUsuario()
		C0_EMISSAO	:=	dDataBase()
		C0_STATUS	:= "1"
		MsUnlock()
		dbSelectArea("SC1")
		RecLock("SC1",.T.)
		C1_FILIAL   := xFilial("SC1")
		C1_NUMSOL	:= cNumSolic
		C1_ITEM		:= cItem
		C1_CODPROD	:= cProduto
		C1_DESCRI   := SB1->B1_DESCRI
		C1_CODUM	:= SB1->B1_CODUM
		C1_DATPRF   := Iif (dEntrega == NIL, dDataBase(), dEntrega)
		C1_QUANT	:= nQuant
		C1_LOCAL	:= cLocal
		C1_OP		:= cOp
		C1_SEGUM    := SB1->B1_SEGUM
		C1_UNSVEN   := SMConvUM(cProduto,nQuant,"2")		
		MsUnLock()
		ConfirmSX8()
				
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Saldo Solic. de Compras          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SMAvalSC(1,"SC1",nQuant)
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

dbSetOrder(1)

RestArea(aAreaSB1)
Return cNumSolic

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060WriteOp ³ Autor ³ Ary Medeiros        ³ Data ³ 10/09/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera OP's intermedi rias e solicita‡”es de compra          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060WriteOp()
Local aQtdes	:={}
Local nX		:= 0
Local nRegSb2	:= 0
//Local nPrazo	:= 0			// Prazo de Entrega (Lead Time)	
Local cProduto	:= ''
Local nQtde		:= 0
Local lOne		:=.F.
Local dDataIni
Local dDataFim
Local dDataAjus
Local oTLogger	:= SmGetTblogger("database")
Local aSnapShot

cObs	 := SC2->C2_OBS
nQtde	 := SC2->C2_QUANT
cLocal   := SC2->C2_LOCAL
cNumOp	 := SC2->C2_NUM
cItemOp	 := SC2->C2_ITEM
cProduto := SC2->C2_CODPROD

AADD(aQtdes,nQtde)
//nPrazo := CalcPrazo(cProduto,aQtdes[1])

dbSelectArea("SC2")
aSnapShot := SmTabSnapShot("SC2")
RecLock("SC2",.F.)
SC2->C2_QUANT	:= aQtdes[1]
MsUnLock()
oTLogger:Update("SC2", aSnapShot)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava 0 nos valores acumulados da OP                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
/* RecLock("SC2",.F.) */

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Datas de referencia para geracao das OP's intermediarias       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDataFim := C2_DATPRF
dDataIni := C2_DATPRI
dDataAjus:= C2_DATAJI

SMAvalOP(cProduto,SC2->C2_LOCAL,SC2->C2_QUANT,"E",1,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
nRegSb2 := RecNo()

For nX := 1 To Len(aQtdes)
	If nX > 1
		cSeqC2:=Soma1(cSeqC2,Len(SC2->C2_SEQUEN))
		M060GeraC2(cProduto,aQtdes[nX],dDataIni,dDataFim,dDataAjus,,,.F.,,SC2->C2_LOCAL,SC2->C2_NUM,cItemOp,cSeqC2,cObs)
	EndIf
	MontEstru(cProduto,aQtdes[nX],SC2->C2_DATPRF,cSeqC2,lOne,SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)
	dbSelectArea("SB2")
	dbGoTo(nRegSb2)
Next nX


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060DatPri  ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 22/08/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo C2_DATPRI                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060DatPri(cCpoDatPri,dDatPri,cProd,nQuant,lReferencia)
Local lRet		:= .T.
Local nPrazo	:= 0	

cCpoDatPri:= IF(cCpoDatPri==NIL,ReadVar(),cCpoDatPri)
dDatpri := IF(dDatPri==NIL,&(ReadVar()),dDatPri)
cProd   := IF(cProd  ==NIL,M->C2_CODPROD,cProd)
nQuant  := IF(nQuant ==NIL,M->C2_QUANT,nQuant)

nPrazo := CalcPrazo(cProd,nQuant)
lReferencia := If(lReferencia == NIL, .F., lReferencia)

If cCpoDatpri == "M->C2_DATPRI"
	If !Empty(nPrazo)
		// Valida Data
		If	!Empty(M->C2_DATPRF) .And. (M->C2_DATPRF - dDatPri) < nPrazo
			Help(2,"M060AJUSTD",STR0021,STR0022) //"As datas previstas foram ajustadas de acordo com o prazo de entrega do produto."###"Não se aplica."
			M->C2_DATPRI:= M->C2_DATPRF - nPrazo
			// Valida Data prevista p/ fim com a DataBase do sistema
			If M->C2_DATPRF < dDataBase()
				M->C2_DATPRF:=dDataBase() + nPrazo
			EndIf
			// Inicializa Data
		ElseIf Empty(M->C2_DATPRF)
			M->C2_DATPRF:= dDatPri + nPrazo
			// Valida Data prevista p/ fim com a DataBase do sistema
			If M->C2_DATPRF < dDataBase()
				M->C2_DATPRF:=dDataBase() + nPrazo
			EndIf
		EndIf
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060DatPrf  ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 22/08/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo C2_DATPRF                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060DatPrf(cCpoDatPrf,dDatPrf,cProd,nQuant, lReferencia)
Local lRet		:= .T.
Local nPrazo	:= 0

cCpoDatPrf:= IF(cCpoDatPrf==NIL,ReadVar(),cCpoDatPrf)
dDatprf := IF(dDatPrf==NIL,&(ReadVar()),dDatPrf)
cProd   := IF(cProd  ==NIL,M->C2_CODPROD,cProd)
nQuant  := IF(nQuant ==NIL,M->C2_QUANT,nQuant)
lReferencia := If(lReferencia == NIL, .F., lReferencia)

nPrazo := CalcPrazo(cProd,nQuant)

If cCpoDatprf == "M->C2_DATPRF"
	// Valida em relacao a data base
	If dDatprf < dDataBase()
		Help(2,"M060DATPRF",STR0023,STR0024) //"Não é permitido o cadastramento  de  uma Ordem de Produção com  Data  de  Entrega anterior a Data Base."###"Mude a Data de Entrega para uma data maior ou igual à Data Base."
		lRet := .F.
	EndIf
	If lRet
		// Verifica se o prazo de entrega esta sendo respeitado e caso
		// nao esteja, mostra Help
		If !Empty(nPrazo)
			// Valida Data
			If !Empty(M->C2_DATPRI) .And. (M->C2_DATPRI + nPrazo) > dDatPrf
				Help(2,"M060AJUSTD",STR0021,STR0022) //"As datas previstas foram ajustadas de acordo com o prazo de entrega do produto."###"Não se aplica."
				M->C2_DATPRI:= dDatprf - nPrazo
				// Valida Data prevista p/ fim com a DataBase do sistema
				If M->C2_DATPRF < dDataBase()
					M->C2_DATPRF:=dDataBase() + nPrazo
				EndIf
				// Inicializa Data
			ElseIf Empty(M->C2_DATPRI)
				M->C2_DATPRI:= dDatprf - nPrazo
			EndIf
		EndIf
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060TudoOk³ Autor ³ Rodrigo de A. Sartorio ³ Data ³22/08/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a Enchoice em relacao as datas de inicio previsto   ³±±
±±³          ³ e entrega prevista com prazo de entrega.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060TudoOk()
Local lRet		:= .T.
Local nPrazo	:= CalcPrazo(M->C2_CODPROD,M->C2_QUANT)
Local nPrazoTot:= 0 
Local cMesg    := ""
Local lGeraOP  := GetMv("MV_GERAOPI")

// Verifica datas previstas
If M->C2_DATPRI + nPrazo > M->C2_DATPRF .And. lRet
	lRet:=.F.
	Help(2,"M060AJUSTD",STR0021,STR0022) //"As datas previstas foram ajustadas de acordo com o prazo de entrega do produto."###"Não se aplica."
	M->C2_DATPRI:= M->C2_DATPRF - nPrazo
EndIf
If lRet .And. Inclui
	nPrazoTot:=PrazoEstru(M->C2_CODPROD,M->C2_QUANT)
	If nPrazoTot > 0 .And. ((M->C2_DATPRI - nPrazoTot) < dDataBase())
		lRet:=M060Alert2(M->C2_NUM+M->C2_ITEM+M->C2_SEQUEN,nPrazoTot,M->C2_CODPROD)
	EndIf
	If lRet
		lRet:=ExistChav("SC2",M->C2_NUM+M->C2_ITEM)
	EndIf
EndIf            
/*
Validações do controle de lote - Rafael Almeida 13/02/09.
*/
If lRet .And. Inclui
	lRet := SmVldDtLot("SC2",Nil)
EndIf

// valido se na estrutura do produto a ser produzido existem outros produtos que controle lote, caso haja, e nao exista estoque nao prossigo com a ordem de producao
If Inclui .And. !M3M060VEs(M->C2_CODPROD,M->C2_QUANT,@cMesg)
	lRet := .F.
EndIf

//Se o PA e o PI controlarem lote e o parâmetro MV_GERAOPI estiver como T, abre a tela pedindo os lotes dos PIs
If lRet .And. lGeraOP .And. !Empty(M->C2_LOTE) .And. Inclui
	AbreStru(M->C2_CODPROD,aEstruLote,M->C2_QUANT)
	If !Empty(aEstruLote)
		If !InfoLotePI()//retorna .T. se as OPs foram incluidas
			Help(2,"LOTE",STR0081,STR0082)//"OPs não foram criadas."###"Faça novamente a inclusão."
			aEstruLote := {}
			lRet := .F.
		EndIf
	EndIf
EndIf

//Log de inclusão da ordem de produção
//deixar isso sempre por ultimo 
If lRet
	apSnapShot := SmTabSnapShot("SC2")
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MTM060PERG³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 28/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada da funcao PERGUNTE                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MTM060PERG()
Pergunte("M3M060",.T.)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o   ³MTM060OK  ³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 04/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o³ Confirmacao antes de gerar OPs intermediarias e SCs        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MTM060OK                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTM060OK(nOpc)
Local cText:=STR0025+CHR(13) //"As OPs intermediárias e as SCs não foram geradas."
cText+=STR0026+CHR(13) //"As opções são:"
cText+=STR0027+CHR(13) //"- Sim ,gerar agora."
cText+=STR0028 //"- Não ,abandona para gerá-las posteriormente."
Return IIF(MsgYesNo(cText,STR0029),nOpc:=1,nOpc:=2) //"Atenção"
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060Estru ³ Autor ³ Rodrigo de A. Sartorio ³ Data ³ 16/06/97³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fun‡„o recursiva que monta o array aCols usado para gerar  ³±±
±±³          ³ empenhos e SC's, verifica se existem produtos fantasma na  ³±±
±±³          ³ estrutura e substitue os mesmos pelos produtos incluidos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Function M060Estru(cProduto,nQuantPai,dDataPro,lTotal,aEstru,cLote)
Local cAlias	:=Alias()
Local nDecSD4	:=FieldDic("D4_QUANT",SD_FDECIMAL,"SD4")
Local cDescB1	:=""

Local aLote		:= {Space(Len(SB2->B2_LOTE)),"",StoD(""),StoD("")}
Local cLocal	:= ""
//Local aAuxRecurs:={}      
Local cTipoProd := ""
Local aArea := {}
Local nAchou:= 0
Local nQtdEstq := 0
Local aAreaSB2 := SB2->( GetArea() )
Local aAreaSG1 := SG1->( GetArea() )
Local nNeceMin := 0 
Default cLote  := ""
Default lTotal := .F.
Default aEstru :={}

aArea := getArea()
		
dbSelectArea("SG1")
dbSetOrder(1)
dbSeek(xFilial("SG1")+cProduto)

Do While !Eof() .And. G1_CODPROD == cProduto .And. xFilial("SG1") == SG1->G1_Filial
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+SG1->G1_COMP)
	dbSelectArea("SG1")	
	nQuantItem := Round(ExplEstr(nQuantPai,dDataPro),nDecSD4)
	nQuantOri  := Round(ExplEstr(nQuantPai,dDataPro),nDecSD4)
	nNeceMin   := nQuantItem
	
	If lTotal
		nAchou:=ASCAN( aEstru,{|x| x[1] == SG1->G1_COMP })
		If nAchou == 0
			nQtdEstq := 0
			If mv_par01 = 1
				cFilter := " B2_FILIAL        = '" + xFilial("SB2") + "' "
				cFilter += " .And. B2_LOCAL   = '" + SB1->B1_LOCAL  + "' "
				cFilter += " .And. B2_CODPROD = '" + SB1->B1_CODPROD+ "' "
	
			Else
				cFilter := " B2_FILIAL        = '" + xFilial("SB2") + "' "
				cFilter += " .And. B2_LOCAL  >= '" + mv_par02       + "' "
				cFilter += " .And. B2_LOCAL  <= '" + mv_par03       + "' "
				cFilter += " .And. B2_CODPROD = '" + SB1->B1_CODPROD+ "' "
	
			Endif
	
			If SB1->B1_RASTRO == "L"
				cFilter += " .And. !Empty(B2_LOTE) "
			Else
				cFilter += " .And. Empty(B2_LOTE) "
			EndIf			

			SB2->( dbSetFilter({|| &cFilter },cFilter)  ) 
			SB2->( dbGoTop() )
			
			Do While SB2->( !Eof() )
				//Verifica se algum dos Lotes tem saldo para contemplar a OP
				If MV_PAR07 == 1
					nQtdEstq := SmSldLot(xFilial("SB2"),SG1->G1_COMP/*codigo do produto*/, SB2->B2_LOCAL/*armazem*/,SB2->B2_LOTE/*lote*/,/*vlr custo medio*/,.T. /*considera quantidade reservada*/)
					If nQtdEstq - nQuantItem >= 0 
						cLote := SB2->B2_LOTE
						Exit
					EndIf
				Else
					nQtdEstq += SmSldLot(xFilial("SB2"),SG1->G1_COMP/*codigo do produto*/, SB2->B2_LOCAL/*armazem*/,SB2->B2_LOTE/*lote*/,/*vlr custo medio*/,.T. /*considera quantidade reservada*/)
				EndIf
				SB2->( DbSkip() )			
			EndDo
			SB2->( DbClearFilter() )
		Else
			nQtdEstq := aEstru[nAchou,11]
			If nQtdEstq < 0
				nQtdEstq := 0
			EndIf
		EndIf
		nQuantItem := nQuantItem - nQtdEstq

		If nQuantItem < 0
			nQuantItem := 0
		EndIf
	EndIf

	cDescB1    := SB1->B1_DESCRI
	cTipoProd  := SB1->B1_TIPO	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Lote                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If SmUseLote(SG1->G1_COMP) $ "L/F"
		aLote := SmOldLote({"",SG1->G1_COMP},,,Iif(MV_PAR07 == 2,0,nNeceMin))
	Else
		aLote := {Space(Len(SB2->B2_LOTE)),"",StoD(""),StoD("")}
	EndIf
	cLocal := Iif(!Empty(aLote[2]),aLote[2],SB1->B1_LOCAL)
	If lTotal 
		If chkMatPrim( SG1->G1_COMP )
			If nAchou > 0
				aEstru[nAchou,2] += nQuantItem
				aEstru[nAchou,11]-= nQuantOri
				aEstru[nAchou,12]+= nQuantOri
			Else
				AADD(aEstru,{SG1->G1_COMP,nQuantItem,cLocal,SG1->G1_TRT,SB1->B1_CODUM,cDescB1,aLote[1],aLote[3],aLote[4],.T., nQtdEstq - nQuantOri,nQuantOri,nQtdEstq })
			EndIf
		Else
			M060Estru( SG1->G1_COMP, nQuantItem, dDataPro ,lTotal , @aEstru, cLote)
		EndIf
	Else
		AADD(aEstru,{SG1->G1_COMP,nQuantItem,cLocal,SG1->G1_TRT,SB1->B1_CODUM,cDescB1,aLote[1],aLote[3],aLote[4],.T.})
	EndIf
	dbSelectArea("SG1")
	dbSkip()           
	
EndDo
dbSelectArea(cAlias)

restArea(aAreaSG1)
restArea(aAreaSB2)
restArea(aArea)
Return(aEstru)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |chkMatPrim ³ Autor ³ waldir de oliveira    ³ Data ³19.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o produto é materia prima.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ M060Estru                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function chkMatPrim(cCodProd)
 	local isMatPrim:= .f.
	local aArea := getArea()
	dbSelectArea("SB1")                   	
	dbSeek(xfilial("SB1")+alltrim(cCodProd))
	if (found())
		isMatPrim:=	B1_TIPO=='2' // 2 é matéria prima
	end if
	restArea(aArea) 
 return  isMatPrim


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060ChkComp³ Autor ³ Edson Maricate        ³ Data ³31.08.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica a situacao das SCs da OP.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M060ChkComp(cNumOp,cItemOp,cSequen)
Local aArea		:= GetArea()
Local lRet		:= .T.
Local nOpc
Local cOp

dbSelectArea("SC1")
dbSetOrder(3)
dbSelectArea("SC2")
dbSetOrder(1)
dbSeek(xFilial("SC2")+cNumOp+cItemOp+cSequen)

While !Eof() .And. C2_NUM+C2_ITEM+C2_SEQUEN==cNumOp+cItemOp+cSequen .And. cFilSC2 == SC2->C2_Filial
	dbSelectArea("SC1")
	dbGoTop()
	ApplyFilter("C1_FILIAL == '" + xFilial("SC1") + "' .AND. C1_OP > '" + cNumOp + cItemOp + "   ' .AND. C1_OP < '" + cNumOp + cItemOp + "999'")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia de PCs e gera um aviso, pois os PCs    ³
	//³ ja podem estar em fase de entrega.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !EOF()
		If SC1->C1_QUJE > 0
			cOp := C1_OP
		    dbSelectArea("SC8")
		    dbSetOrder(4)
		    If dbSeek(xFilial("SC8")+cOp)
		    nOpc := Aviso(STR0018,STR0030+SC1->C1_NUMSOL+"/"+SC1->C1_ITEM+STR0031+SC8->C8_NUMPED+"/"+SC8->C8_ITEM+STR0115,{STR0032,STR0033}) //"Atenção"###"Esta operação irá desvincular a SC "###" e o PC "###" vinculados a esta OP."###"Continua"###"Abandona"
				If nOpc == 2
					lRet  := .F.
					Exit
				EndIf
			EndIf
		EndIf
		dbSelectArea("SC1")	
		dbSkip()
	EndDo
	If ! lRet
	   Exit
	EndIf   
	
	dbSelectArea("SC2")
	dbSkip()
End

dbSelectArea("SC1")
dbClearFilter()
dbSetOrder(1)

dbSelectArea("SC8")
dbSetOrder(1)

RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060Legend³Rev.   ³ Edson Maricate        ³ Data ³29.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Demonstra a legenda das cores da mbrowse                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina monta uma dialog com a descricao das cores da    ³±±
±±³          ³Mbrowse.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M060Legend(nReg)
Local uRetorno := .T.
Local aLegenda :={{"BR_VERDE"  	 ,STR0034},; //"Em aberto"
					{"BR_AMARELO"  ,STR0073},; //"Parcialmente atendida"
					{"BR_VERMELHO" ,STR0035},; //"Encerrada"
					{"BR_PRETO" 	 ,STR0086};  //"Bloqueado"
					} 

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { {|| SC2->C2_LAPRV == "N"}	, aLegenda[4][1]})
	Aadd(uRetorno, { {||!Empty(SC2->C2_DATRF)}	, aLegenda[3][1]})
	Aadd(uRetorno, { {|| SC2->(Between(C2_QUJE, 0, C2_QUANT - C2_PERDA - C2_RESIDUO, .T.))}, aLegenda[2][1]})
	Aadd(uRetorno, { {|| Empty(SC2->C2_DATRF)}	, aLegenda[1][1]})
	
Else
	BrwLegenda(STR0010, STR0007, aLegenda) //"Ordens de Produção"###"Legenda"
Endif

Return uRetorno
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³M060Graph ³ Autor ³Patricia A. Salomao    ³ Data ³ 14/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grafico de Apontamento da Ordem de Producao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M060Graph()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060Graph()
Local oGraph
Local oDlg
Local nTotBaixa		:=0
Local nTotAbert		:=0
Local nTotPerda		:=0
Local nTotResid		:=0
Local cNumOP		:=" "
Local aAreaSC2		:={}
Local aObjects		:={}
Local aPosObj		:={}
Local aSize			:=MsAdvSize(.F.)
Local aInfo			:={aSize[1],aSize[2],aSize[3],aSize[4],3,3}
Local lEncerrada	:=.F.  
Local oWnd			:=GetMainWnd()

// Array com objetos utilizados
AADD(aObjects,{050,030,.T.,.T.,.F.})
AADD(aObjects,{250,250,.T.,.T.,.T.})
aPosObj:=MsObjSize(aInfo,aObjects)

If !Empty(C2_DATRF) .And. C2_QUANT > C2_QUJE + C2_PERDA + C2_RESIDUO
   lEncerrada := .T.
EndIf     
nTotAbert += C2_QUANT - C2_QUJE - C2_PERDA - C2_RESIDUO
nTotBaixa += C2_QUJE
nTotPerda += C2_PERDA
nTotResid += C2_RESIDUO
DEFINE MSDIALOG oDlg TITLE STR0036  From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //"Gráfico de Apontamento de OP"
oDlg:lMaximized := .F.

//Cria un Panel
oPanel	:= TPanel():New( 030 ,005 ,'' ,oDlg ,oDlg:oFont ,.T. ,.T. ,,,(aPosObj[1,4]-aPosObj[1,2])-10,60,.T.,.T. )

@ aPosObj[1,1]+5	,aPosObj[1,2]     	Say FieldDic("C2_NUM",SD_FTITLE,"SC2")    + " : " + C2_NUM+"/"+C2_ITEM OF oPanel PIXEL  
@ aPosObj[1,1]+5	,aPosObj[1,2]+120 	Say FieldDic("C2_CODPROD",SD_FTITLE,"SC2")+ " : " + C2_CODPROD OF oPanel PIXEL  
@ aPosObj[1,1]+5	,aPosObj[1,2]+200 	Say FieldDic("C2_EMISSAO",SD_FTITLE,"SC2")+ " : " + DTOC(C2_EMISSAO)OF oPanel PIXEL  
@ aPosObj[1,1]+5	,aPosObj[1,2]+290 	Say FieldDic("C2_QUANT",SD_FTITLE,"SC2")  + " : " + Transform(C2_QUANT,PesqPict("SC2","C2_QUANT")) OF oPanel PIXEL
@ aPosObj[1,1]+17	,aPosObj[1,2]  		Say FieldDic("C2_DATPRI",SD_FTITLE,"SC2") + " : " + DTOC(C2_DATPRI) OF oPanel PIXEL  
@ aPosObj[1,1]+17	,aPosObj[1,2]+120 	Say FieldDic("C2_DATPRF",SD_FTITLE,"SC2") + " : " + DTOC(C2_DATPRF) OF oPanel PIXEL  
@ aPosObj[1,1]+17	,aPosObj[1,2]+290 	Say FieldDic("C2_DATRF",SD_FTITLE,"SC2")  + " : " + DTOC(C2_DATRF) OF oPanel PIXEL  
@ aPosObj[2,1]+15	,aPosObj[2,2] 		MSGRAPHIC oGraph SIZE aPosObj[2,3],aPosObj[2,4] OF oDlg PIXEL
oGraph:SetMargins( 5, 5, 5, 5 )
oGraph:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
nSerie := oGraph:CreateSerie( 10 )                      
If nTotAbert > 0
	oGraph:Add(nSerie,nTotAbert,If(!lEncerrada,STR0037,STR0038),If(!lEncerrada,CLR_HMAGENTA,CLR_CYAN)) //"Qtde. a ser Produzida"###"Qtde. Nao Produzida"
EndIf
If nTotBaixa > 0 	
	oGraph:Add(nSerie,nTotBaixa, STR0039,CLR_HBLUE) //"Qtde. Produzida "
EndIf                             
If nTotPerda > 0	
	oGraph:Add(nSerie,nTotPerda,STR0040,CLR_RED) //"Qtde. Perda "
EndIf
If nTotResid > 0	
	oGraph:Add(nSerie, nTotResid, STR0109, CLR_YELLOW) //"Resíduo eliminado "
EndIf
oGraph:l3D := .T.    

DEFINE SBUTTON FROM aPosObj[1,1]+7 ,aPosObj[1,2]+400 ACTION oDlg:End() ENABLE OF oPanel PIXEL
ACTIVATE MSDIALOG oDlg ON INIT ( oGraph:Align := CONTROL_ALIGN_ALLCLIENT ,oPanel:Align := CONTROL_ALIGN_TOP )

Return( NIL )

//-----------------------------------------------------------------------//
Function Processa( bAction, cTitle ,cMsg,lAbort)

Local oDlg, oTimer, oBMP
Local lEnd := .f.
Local nVal := 0
Local aSaves := {}

If GetRemoteType() != -1
	AADD(aSaves,oMeter)
	AADD(aSaves,nAtual)
	AADD(aSaves,nBMP)
	AADD(aSaves,otext)
	AADD(aSaves,nTotal)
	AADD(aSaves,nMeterDif)
	
	nAtual:= 0
	nMeterDif:= 0

	DEFAULT bAction := { || nil }, cMsg := STR0041, cTitle := STR0042 //"Processando..."###"Aguarde"
	DEFAULT lAbort := .f.
	
	DEFINE MSDIALOG oDlg FROM 0,0 TO 160,323 TITLE OemToAnsi(cTitle) STYLE DS_MODALFRAME STATUS PIXEL
	  @ 08,20 SAY oText VAR cMsg SIZE 130,10 OF oDlg FONT oDlg:oFont PIXEL
	  @ 20,05 TO 45,155 OF oDlg PIXEL
	  @ 29,10 METER oMeter VAR nVal TOTAL 10 SIZE 140, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL
	  IF lAbort
	    DEFINE SBUTTON FROM 55,125 TYPE 2 ACTION (lAbortPrint := .t.,lEnd := .t.) ENABLE OF oDlg PIXEL
	  Else
	    DEFINE SBUTTON FROM 55,125 TYPE 2 OF oDlg PIXEL
	  Endif
	  oDlg:bStart:= { || Eval( bAction, @lEnd ),lEnd := .t., oDlg:End() }
	ACTIVATE DIALOG oDlg VALID lEnd CENTERED
	oMeter := aSaves[1]
	nAtual := aSaves[2]
	nBMP := aSaves[3]
	oText := aSaves[4]
	nTotal := aSaves[5]
	nMeterDif := aSaves[6]
Else
	Eval( bAction, @lEnd )
EndIf

Return nil
//-----------------------------------------------------------------------//
Function ProcRegua(nTot)

If GetRemoteType() != -1 .And. ValType(oMeter) == "O"
	nTotal:= nTot
	
	if nTotal<100
	  oMeter:nTotal:= nTotal
	  nMeterDif:= 1
	else
	  oMeter:nTotal:= 25
	  nMeterDif:= (oMeter:nTotal) / nTotal
	endif
	  
	nAtual := 0
EndIf

Return nil

//-----------------------------------------------------------------------//
Function IncProc(cMsg)

If GetRemoteType() != -1 .And. ValType(oMeter) == "O"
	Default cMsg := ""
	// implementaçao interna (c++) da IncProc ...
	IntIncProc( cMsg )
EndIf

return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060DelSD3 ³ Autor ³Rodrigo de A. Sartorio ³ Data ³ 13/11/98³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Acerto na exclusao de OPs e movimentos estornados no SD3    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060DelSD3(cNumOp,lExcluiSC2)
Local aArea:={Alias(),IndexOrd(),Recno()}
Local nRegSD3 := 0     
Local oTLogger := SmGetTblogger("database")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem movimento                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD3")
dbSetOrder(3)
dbSeek(xFilial("SD3")+cNumOp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os movimentos existentes foram ³
//³ estornados                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Eof()
	nRegSD3:=Recno()
	lExcluiSC2:= IIf(SD3->D3_ESTORNO == "1",.T.,.F.)
	             
	While !Eof() .And. SD3->D3_OP == cNumOp .And. lExcluiSC2 .And. cFilSD3 == SD3->D3_Filial
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ So nao e'permitida a exclusao quando exis -³
		//³ tir movimento que nao foi estornado        ³
		//³ lExclui = .T. indica que os movimentos des-³
		//³ OP foram estornados                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD3->D3_ESTORNO != "1"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Existem movimentos que nao foram estornados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lExcluiSC2:=.F.
			Help(2,"M3060INI",STR0015,STR0016)
		Endif
		dbSkip()
	End
	dbGoto(nRegSD3)
Endif

If lExcluiSC2 .And. !Eof()
	cText := STR0043+ cNumOp +STR0044+chr(10) + chr(13) //"A Ordem de Produção "###" possui movimentações estornadas"
	cText += STR0045 + chr(10) + chr(13) //"Deseja deletar as movimentações de estorno e a Ordem de Produção ? "
	lExcluiSD3 := (MsgYesNo(cText,STR0029)) //"Atenção"
	If lExcluiSD3
		While !Eof() .And. SD3->D3_OP == cNumOp  .And. cFilSD3 == SD3->D3_Filial
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Deleta todas as movimentacoes referente a esta OP   que  ³
			//³ foram estornadas                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("SD3",.F.,.T.)
			dbDelete()
			MsUnLock()
			oTLogger:Delete("SD3")
			dbSkip()
		End
	Endif
Endif
dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])
Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³SMSC2SLD	³ Autor ³ Marcelo Pimentel      ³ Data ³ 25.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua o calculo do Saldo Real da Ordem de Producao.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 = SMSC2SLD() 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SMALLERP()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMSC2SLD()
Local nDecs := FieldDic("C2_QUANT",SD_FDECIMAL,"SC2")
Local Salop := NoRound(0, nDecs)		//Força valor zero com casa decimais do SX3
If SC2->C2_DATRF == CTOD("  /  /   ")
	salop := SC2->(NoRound(C2_QUANT - C2_QUJE - C2_PERDA - C2_RESIDUO, nDecs))
EndIf
Return salop


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M060Alert2³Rev. ³Marcelo Pimentel       ³ Data ³ 01/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aviso de que a OP a ser incluida deveria ter comecado    ³±±
±±³          ³ antes                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M060Alert2(cNumOp,nDias,cProduto)
LOCAL lRet := .F.
LOCAL cLinha1:= STR0056+cNumOp+STR0057	//"A OP "###" poderá gerar OPs Intermediárias / SCs "
LOCAL cLinha2:= STR0058		//"com datas previstas anteriores a database, já que o Prazo de "
LOCAL cLinha3:= STR0059+StrZero(nDias,3,0)+STR0060		//"Entrega de seus componentes chega a "###" dias. "
LOCAL cLinha4:= STR0061		//"Confirma a inclusão da OP ?"
lRet := (MsgYesNo(OemToAnsi(cLinha1+cLinha2+cLinha3+cLinha4),STR0029+" - "+cProduto))	//"Atenção"
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMExcluiCabSCºAutor  ³Paulo Carnelossi    º Data ³  08/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para exclusao da cabeca da Solicitacao de Compras       º±±
±±º          ³Utilizar sempre que excluir itens da solicitacao               º±±
±±º          ³Parametro: Numero da Solicitacao                               º±±
±±º          ³Ex: SMExcluiCabSC(cNumSC) ou SMExcluiCabSC("000004")           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SMExcluiCabSC(cNumSC)
Local aAreaSC1 := SC1->(GetArea())
Local aAreaSC0 := SC0->(GetArea())
    
SC1->(dBSetOrder(1))
If SC1->(!DbSeek(xFilial("SC1")+cNumSC))
	SC0->(dBSetOrder(1))
	If SC0->(DbSeek(xFilial("SC0")+cNumSC))
		SC0->(RecLock("SC0",.F.,.T.))
		SC0->(dbDelete())
		SC0->(MsUnLock())
	EndIf
EndIf

SC1->(RestArea(aAreaSC1))
SC0->(RestArea(aAreaSC0))
						
Return 
						
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3M060Grv ºAutor  ³Paulo Carnelossi    º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para Gravar Saldos de Ordem de Producao (SB2)       º±±
±±º          ³ e Colocar no Arq. Batch p/ processamento posterior         º±±
±±º          ³ Utilizado na Funcao AXINCLUI                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M060Grv(lGrade)
Local cItem      := ""
Local cMsg       := ""
Local cObs       := ""
Local nI         := 0
Local dDatpri    := dDatabase() // Previsão inicial
Local dDataprf   := dDatabase() // Entrega
Local dEmissao   := dDatabase() // Emissão
Local lCntLote   := .T.
Local lRet       := .T.
Local oTLogger	:= SmGetTblogger("database")
Private cSeqC2 , cNumOp, cItemOp , cLocal

Default lGrade := .F.
Pergunte("M3M060",.F.)
dbSelectArea("SC2")

cNumOp:= SC2->C2_NUM	
cItem := SC2->C2_ITEM

Begin Transaction

SMAvalOP(SC2->C2_CODPROD,SC2->C2_LOCAL,SC2->C2_QUANT,"E",1,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
dbSelectArea("SC2")
SMAvalOP(SC2->C2_CODPROD,SC2->C2_LOCAL,SC2->C2_QUANT,"E",2,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
dbSelectArea("SC2")
cSeqC2 :="001"

M060WriteOp(.F.)

If !lGrade .And. Type("aOpGrade") == "A" .And. Len(aOpGrade) > 0 .And. lCntLote
	dDatpri    := SC2->C2_DATPRI  // Previsão inicial
	dDataprf   := SC2->C2_DATPRF  // Entrega
	dEmissao   := SC2->C2_EMISSAO // Emissão
	cObs       := SC2->C2_OBS     // Observacao
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	SB1->( DbSeek(xFilial("SB1")+SC2->C2_CODPROD) )
	If Empty(cMsg)
		cMsg := STR0065 + CRLF //"OP             Produto"
	EndIf
	
	cMsg += SC2->C2_NUM + " - " + SC2->C2_CODPROD + " - " + SB1->B1_DESCRI + CRLF

	For nI := 1 to Len(aOpGrade)
		SB1->( DbSeek(xFilial("SB1")+aOpGrade[nI][1]) )

		RegToMemory("SC2", .T.)
		
		M->C2_NUM      := GetSX8Num("SC2","C2_NUM")
		M->C2_ITEM     := "01"
		M->C2_SEQUEN   := "001"
		M->C2_CODPROD  := SB1->B1_CODPROD
		M->C2_LOCAL    := SB1->B1_LOCAL //Armazem
		M->C2_QUANT    := aOpGrade[nI][2] // Quantidade
		M->C2_CODUM    := SB1->B1_CODUM
		M->C2_UNSVEN   := SMConvUM(M->C2_CODPROD,M->C2_QUANT,"2") 
		M->C2_SEGUM    := SB1->B1_SEGUM
		M->C2_DATPRI   := dDatpri  // Previsão inicial
		M->C2_DATPRF   := dDataprf // Entrega
		M->C2_EMISSAO  := dEmissao // Emissão
		M->C2_OBS      := cObs     // Observacao
		
		If M060TudoOk()
			
			RecLock("SC2", .T.)
			C2_FILIAL   := xFilial("SC2")
			C2_NUM      := M->C2_NUM
			C2_ITEM     := M->C2_ITEM
			C2_SEQUEN   := M->C2_SEQUEN
			C2_CODPROD  := M->C2_CODPROD // Informar o código do produto
			C2_LOCAL    := M->C2_LOCAL //Armazem
			C2_QUANT    := M->C2_QUANT
			C2_CODUM    := M->C2_CODUM
			C2_UNSVEN   := M->C2_UNSVEN // Quantiddade na segunda unidade de medida
			C2_SEGUM    := M->C2_SEGUM // Segunda unidade de medida
			C2_DATPRI   := M->C2_DATPRI // Previsão inicial
			C2_DATPRF   := M->C2_DATPRF // Entrega
			C2_EMISSAO  := M->C2_EMISSAO // Emissão
			C2_OBS      := M->C2_OBS // Emissão
			MsUnlock()
			oTLogger:Insert("SC2")
			
			
			ConfirmSX8()
			
			//Executa a gravação
			M3M060Grv(.T.) //Gravação de OP com grade
			
			If Empty(cMsg)
				cMsg := STR0002 + CRLF //"OP             Produto"
			EndIf
			
			cMsg += SC2->C2_NUM + " - " + SC2->C2_CODPROD + " - " + SB1->B1_DESCRI + CRLF
			
		EndIf
	Next nI
EndIf
	
End Transaction

If !lGrade .And. Type("aOpGrade") == "A" .And. Len(aOpGrade) > 0
	If Empty(cMsg)
		MsgAlert(STR0003) // "Nenhum ordem de produção foi gerada. Verifique os cadastros de produto, estrutura de produto, saldo em estoque e ou parâmetros da rotina"
	Else
		DEFINE FONT oFont NAME "Mono AS" SIZE 7,15   //6,15
		DEFINE MSDIALOG oDlg TITLE STR0064 From 0,0 to 420,680 PIXEL   //"Ordens de Produção geradas"
		@ 5,5 GET oMemo  VAR cMsg MEMO SIZE 330,185 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 195,300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf	
EndIf

Return lRet				


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M3M060VEs ³ Autor ³Wellington A Santos    ³ Data ³ 17/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se os produtos da estrutura do PA possuem estoque   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M3M060VEs(cProduto,nQuant,cMesg)
Local lRet     := .T.
Local aEstru   := {}
Local nCount   := 1
Local nQtdEstq := 0
Local cMsgAux  := ""
Local aAreaSG1 := SG1->( GetArea() )
Local cTipo    := ""
Local nFalta   := 0
Local aQtdes   := {}
Local nX       := 0
Local nDif     := 0
Local aAReaSB2 := SB2->( GetArea() )
Local cFilter  := ""
Local cListSc  := ""
Local lSCMsg   := .F.
Local lSCOK	 := .F.

aEstru := M060Estru(cProduto,nQuant,M->C2_DATPRI, .T. /*lTotal */)
cOp := M->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
SG1->( dbSetOrder(2) )
If SG1->( MsSeek(xFilial("SG1")+cProduto) )
	cTipo := "F"
Else
	cTipo := "C"
Endif
If cTipo == "F" .And. !lGeraOPI
	cTipo := "I"
Endif

SB1->( DbSetOrder(1) )

For nCount := 1 To Len(aEstru)
	If SB1->( MsSeek(xFilial("SB1") + aEstru[nCount,1] ) ) 

		//se for materia prima so verifico o estoque
		If aEstru[nCount,2] > 0 .And. chkMatPrim( aEstru[nCount,1] )
			If nQtdEstq > 0
				nFalta  := aEstru[nCount,2] - nQtdEstq
			Else
				nFalta  := aEstru[nCount,2]
			EndIf
						
			cMesg   += cMsgAux						
			cMsgAux := ""
			nAchou:=ASCAN(aSolLot,{|x| x[1] == aEstru[nCount,1] .And. x[3] == M->C2_NUM })
			
			If nAchou == 0 .And. !lGeraSC .And. MV_PAR07 == 2  				
				
				If !lSCMsg
					If MsgYesNo("Há produtos sem saldo em estoque, deseja gerar a solicitacao de compra?")						
						lSCOK := .T.
					EndIf
					lSCMsg := .T.
				EndIf
				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se deve quebrar pelo Lote Economico ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cListSc += AllTrim(aEstru[nCount,1]) + CRLF
				If cTipo <> "C"
					aQtdes := CalcLote(aEstru[nCount,1],nFalta,"F")
				Else
					aQtdes := CalcLote(aEstru[nCount,1],nFalta,"C")
				EndIf
				
				If SubStr(aEstru[nCount,1],1,3) != "MOD" .And. lSCOK
					For nX := 1 To Len(aQtdes)
						M060GeraC0(aEstru[nCount,1] ,aQtdes[nX], cOp, M->C2_DATPRF, nx, nFalta, aEstru[nCount,3], aEstru[nCount, 7])
					Next nX
				EndIf
			EndIf
	    EndIf
	EndIf
	
Next nCount

If lSCMsg	.And. lSCOK
	cMsgAux := "As solicitações de compras dos seguintes produtos foram geradas"	
	MsgInfo(cMsgAux + CRLF + cListSc,"SALD_MAT")
EndIf

RestArea(aAreaSG1)
RestArea(aAreaSB2)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o		  ³AutoGrLog ³ Autor ³ Sandro 					³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Log com a descricao do HELP.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AutoGrLog [ cExpr ] )												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpC1 - Texto a ser gravado no arquivo.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AutoGRLog(cLogErro)
DEFAULT __cFileLog := CriaTrab(,.f.)+".LOG"

If ( Type("lMSErroAuto") == "L" )
	lMSErroAuto := .T.
EndIf

If ( Type( 'lAutoErrNoFile' ) == 'L' ) .And. ( lAutoErrNoFile )
    Aadd( __aErrAuto, cLogErro )
	Return
EndIf

If ! File(__cFileLog)
	If (nHandle2 := MSFCreate(__cFileLog,0)) == -1
		Return
	EndIf
Else
	If (nHandle2 := FOpen(__cFileLog,2)) == -1
		Return
	EndIf
EndIf
FSeek(nHandle2,0,2)
FWrite(nHandle2,cLogErro+chr(13)+chr(10))
FClose(nHandle2)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraErroºAutor  ³Valdir/Sandro       º Data ³  12/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra erros do processo automatico ********.log na Tela    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MostraErro(cPath,cNome)
Local oDlg
Local cMemo
Local cFile    :=""
Local cMask    := STR0043 //"Arquivos Texto (*.TXT) |*.txt|"
Local oFont 
Local cStartPath := GetSrvProfString("Startpath","")

cPath := If(cPath = Nil, "", cPath)
cNome := If(cNome = Nil, __cFileLog, cNome)
DEFAULT __cFileLog := Criatrab(,.f.)+".LOG"
cMemo :=MemoRead(__cFileLog)

If Empty(cPath)
	DEFINE FONT oFont NAME "Courier New" SIZE 5,0   //6,15

	DEFINE MSDIALOG oDlg TITLE __cFileLog From 3,0 to 340,417 PIXEL

	@ 5,5 GET oMemo  VAR cMemo MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	
	ACTIVATE MSDIALOG oDlg CENTER
Else
	ConOut(STR0046 + cNome)  //"Processo nao concluido. Verificar arquivo "
	Copy File (cStartPath + "\" + __cFileLog) To (cPath + "\" + cNome)
EndIf
Ferase(__cFileLog)
__cFileLog := Nil
Return(cMemo)

//-------------------------------------------------------------------
/*/{Protheus.doc} M060IncApt
Inclusão de Apontamento de Produção pela rotina de OP

@author Felipe Leno
@since 03/01/2013

/*/
//-------------------------------------------------------------------
Function M060IncApt()
Local cAlias     := "SD3"
Local nOpc       := 3 //Inclusão
Local aCpos      := GetAptEdit() //Campos dos movimentos internos que têm a edição permitida.
Local lValid     := .T.
Local aButtons   := {}
Private aCols    := {}
Private aHeader  := {}
Private N		   := 1
Private aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE := {}

If SC2->C2_LAPRV != "N"
	//Refresh utilizado no AxPrepare para carregar os campos.
	Private bRefresh := {||LoadFields()}
	
	//Compara saldo atual da OP    
	If SMSC2SLD(SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)) == 0
		Help(2,"NOSALDO",STR0071,STR0072) //"A Ordem de Produção informada não tem saldo suficiente"###"Aponte outra Produção"
		lValid := .F.
	EndIf
	
	Aadd(aButtons, {"CARGA", {||M3M040Rat(.F.,nOpc)} ,STR0074,STR0074})
	
	If lValid
		//Chama tela de inclusão de Mov. Interno.
		AxPrepare(cAlias,STR0070,3,,aCpos,aButtons,,"M040TudoOK()","M3M040GRV(,3)",,.F.) //"Movimentações Internas"
	EndIf
Else
	Help(2,"Bloqueado",STR0087,STR0088)
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GetAptEdit
Pega os campos que podem ser editados da tabela SD3

@author Felipe Leno
@since 03/01/2013

/*/
//-------------------------------------------------------------------
Static Function GetAptEdit()
Local aArea      := GetArea()
Local nI         := 0
Local aRet       := {}

For nI:= 1 To SD3->(FCount())
	//Verifica cada campo se pode ser editado, caso possa, adiciona no array
		If(CanEdit(SD3->(FieldName(nI))))
			Aadd(aRet,SD3->(FieldName(nI)))
		EndIf
Next

RestArea(aArea)
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadFields
Carrega os campos que serão trazidos automaticamente na tela de Mov.
Internos.

@author Felipe Leno
@since 03/01/2013

/*/
//-------------------------------------------------------------------
Static Function LoadFields()

M->D3_CODTM   := "010" //Tp Movimento
M->D3_CODPROD := SC2->C2_CODPROD //Código do produto
M->D3_OP      := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN) //Número+Item+Sequencia da OP
M->D3_DESCTM  := FPosMovInt(M->D3_CODTM) //Descrição Mov Interno
M->D3_LOCAL   := SC2->C2_LOCAL //Armazem
M->D3_CODUM   := POSICIONE("SB1",1,M->D3_CODPROD,"B1_CODUM") //Codigo da UM
M->D3_SEGUM   := POSICIONE("SB1",1,M->D3_CODPROD,"B1_SEGUM") //Segunda UM
M->D3_DESCRI  := POSICIONE("SB1",1,M->D3_CODPROD,"B1_DESCRI") //Descrição do produto
M->D3_LOTE    := SC2->C2_LOTE
M->D3_DTVALID := SC2->C2_DTVALID
M->D3_DTFABRI := SC2->C2_DTFABRI
M->D3_QUANT   := SMSC2SLD(SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))
M->D3_UNSVEN  := SMConvUM(M->D3_CODPROD,M->D3_QUANT,"2")
M->D3_PARCTOT := "2"
M->D3_CODTEC  := SC2->C2_TEC
M->D3_NOMTEC  := Posicione("AA1",1,SC2->C2_TEC,"AA1_NOMTEC")

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} CanEdit
Verifica se um campo da SD3 pode ser editado.

@author Felipe Leno
@since 03/01/2013

/*/
//-------------------------------------------------------------------
Static Function CanEdit(cName)
Local aBlockeds := {"D3_CODTM","D3_CODPROD","D3_OP","D3_LOTE","D3_DTFABRI","D3_DTVALID","D3_PARCTOT"}
Local nI        := 1
Local lRet      := .T.

While lRet .And. nI<=Len(aBlockeds)
	//Se campo estiver presente no array, será impossibilitado de alterar
	If AllTrim(cName)==aBlockeds[nI]
		lRet := .F.
	EndIf
	nI++
EndDo

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Between
Retorna se nValor está entre nInicial e nFinal  

@param nValor Valor a verificar
@param nInicial Valor inicial do intervalo
@param nFinal   Valor final do intervalo
@param lAberto  Determina se o intervalo é aberto (se for, usa-se < no lugar de <=)

@return  cRet  Retorna .T. se nValor está dentro do intervalo, falso senão
@author Thiago Oliveira Santos
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function Between(nValor, nInicial, nFinal, lAberto)
Local lRet := .F.

if (lAberto == NIL .or. lAberto == .F.)
	lRet := (nInicial <= nValor .And. nValor <= nFinal)
else
	lRet := (nInicial < nValor .And. nValor < nFinal)
endif

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} CriArrPerg

@Cria o array com os perguntes utilizados na rotina de OP.
@Esta função também é utilizada no fonte SM3M350.
@author Guilherme Spadaccia
@since 11/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function CriArrPerg()
Local aPerg     := {}

Aadd(aPerg,{"M3M060","01","Cons.s¢ Arm. Padrão?","¨Cons.solo Ubic.Est?","Cons.only Std.Wareh?","mv_ch1","N",1,0,1, "C"," ","mv_par01","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M3M060","02","Considera do Armaz.?","¨De Deposito       ?","Consid.from Wareh. ?","mv_ch2","C",2,0,0, "G"," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M3M060","03","At‚ o Armazem      ?","¨A  Deposito       ?","To Warehouse       ?","mv_ch3","C",2,0,0, "G"," ","mv_par03"," "," "," ","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M3M060","04","Alt.Prior.OPs Filh.?","¨Mod.Prior.OP Subor?","Modif.Inter.PO Pri.?","mv_ch4","N",1,0,1, "C"," ","mv_par04","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M3M060","05","Aglutina SC's      ?","¨Aglomera SC's     ?","Group Purch.Request?","mv_ch5","N",1,0,1, "C"," ","mv_par05","Normal","Normal","Regular"," "," ","Aglut. Por OP","Aglomera por OP","Join by Pr.Ord."," "," ","Aglt. Data Nece","Aglom.Fch.Neces","Join Date Need"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M3M060","06","Grava Obs OPs Inter?","¨Graba Obs OP Inter?","Recd.Inter.PO notes?","mv_ch6","N",1,0,1, "C"," ","mv_par06","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M3M060","07","Lote Unico         ?","¨Lote Unico        ?","Lote Unico         ?","mv_ch7","N",1,0,2, "C"," ","mv_par07","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

Return aPerg

//-------------------------------------------------------------------
/*/{Protheus.doc} ExlcuiSC(cOpAtual,cFilSC1)

@Função que fará a exclusão das solicitações de compra geradas a partir da OP
@author Guilherme Spadaccia
@since 28/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExlcuiSC(cOpAtual,cFilSC1)
Local lRet       := .F.
Local aArea      := GetArea()

//Efetua a exclusão das solicitações de compra
dbSelectArea("SC1")
dbSetOrder(3)
dbSeek(xFilial("SC1")+cOpAtual)
While !EOF() .And. C1_OP == cOpAtual .And. cFilSC1 == SC1->C1_FILIAL
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o Saldo Solic. de Compras          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := SMAvalSC(2,"SC1") .Or. lRet

	**** Gerar Carta de Correcao do Pedido
	cNumSC  := SC1->C1_NUMSOL
	RecLock("SC1",.F.,.T.)
	C1_OBS 	:= STR0017 //"CANCELADA PELO SISTEMA."
	dbDelete()
	MsUnLock()
	SMExcluiCabSC(cNumSC)
	dbSkip()
EndDo
If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AbreStru(cProdPai)

@Função que criará array com a estrutura
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function AbreStru(cProdPai, aArray, cQuant)
Local aAreas      := GetAreas({ "SB1", "SG1" })
Local cFil        := xFilial("SG1")
Local cChave      := ""

SB2->(DbSetOrder(2))
SB1->(DbSetOrder(1))
SG1->( dbSetOrder(1) )
If SG1->( DbSeek(cFil+cProdPai) )
	While !SG1->(EOF()) .And. cFil+cProdPai == xFilial("SG1")+SG1->G1_CODPROD
		
			cChave := Posicione("SB1",1,SG1->G1_COMP,"B1_TIPO+B1_RASTRO")
			
			If cChave == "4L"
				If cQuant > SmSldLot(xFilial("SB2"),SG1->G1_COMP, SB1->B1_LOCAL,,,.T.) //se a quantidade solicitada for maior que a disponível no estoque
					Aadd(aArray,{SG1->G1_COMP,SG1->G1_TRT,SB1->B1_LOCAL,space(TamSX3("B2_LOTE")[1]),CTOD("  /  /  "),CTOD("  /  /  "),.F.})
				EndIf
			EndIf
			
			AbreStru(SG1->G1_COMP, aArray, cQuant)

		SG1->(DbSkip())
	EndDo
EndIf

RestAreas(aAreas)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} InfoLotePI()

@Informa os lotes dos Pedidos de Compra
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function InfoLotePI()
Local oDlg
Local oMainWnd
Local oGetDad
Local nOpc       := 0 
Local aHeader    := {} 
Local lRet       := .F.

If IsInCallStack("SM3M350")
	RegToMemory("SZ4", .T.)
EndIf

aHeader := M3M060Head(aHeader)

DEFINE MSDIALOG oDlg FROM 100,100 TO 350,600 TITLE "Lotes" Of oMainWnd PIXEL
@ 20, 5 SAY STR0083 SIZE 200,13 OF oDlg PIXEL
//         MsGetDados():New(nTop,nLeft,nBottom,nRight,uAlias ,nMode,aAlter,aNotUsed,cLinhaOk   ,cTudoOk,cIniCpos,lDeleta,nFreeze,lEmpty,nIncLinha)
oGetDad := MsGetDados():New(030 ,005  ,105    ,245  ,aHeader,    3,      ,        ,"aColsTdOk",       ,        ,.F.    ,       ,      ,1        )
oGetDad:aCols := aEstruLote
aHeader := oGetDad:aHeader

oGetDad:aHeader[1][14] := .T. //Desabilita edição do campo de Produto
oGetDad:aHeader[2][14] := .T. //Desabilita edição do campo de TRT
oGetDad:aHeader[3][14] := .T. //Desabilita edição do campo de Local

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF( aColsTdOk(oGetDad),(lRet:=.T.,oDlg:End()),(nOpcA:=0))},{||lRet:=.F.,oDlg:End()},,)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} aColsTdOk(oGetDad)

@Verifica se os dados de lote estão consistentes
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function aColsTdOk(oGetDad)
Local nDtFab     := 0
Local nDtVal     := 0
Local nLote      := 0
Local cLote      := ""
Local dDtFab     := CTOD("")
Local dDtVal     := CTOD("")
Local lRet       := .T.

If IsInCallStack("SM3M060") .Or. IsInCallStack("SM3M140")
	nDtFab     := aScan(oGetDad:aHeader,{|x| AllTrim(x[2]) == "C2_DTFABRI"} )
	nDtVal     := aScan(oGetDad:aHeader,{|x| AllTrim(x[2]) == "C2_DTVALID"} )
	nLote      := aScan(oGetDad:aHeader,{|x| AllTrim(x[2]) == "C2_LOTE"} )
ElseIf IsInCallStack("SM3M350")
	nDtFab     := aScan(oGetDad:aHeader,{|x| AllTrim(x[2]) == "Z4_DTFABRI"} )
	nDtVal     := aScan(oGetDad:aHeader,{|x| AllTrim(x[2]) == "Z4_DTVALID"} )
	nLote      := aScan(oGetDad:aHeader,{|x| AllTrim(x[2]) == "Z4_LOTE"} )
EndIf

cLote      := oGetDad:aCols[oGetDad:nAt][nLote]
dDtFab     := oGetDad:aCols[oGetDad:nAt][nDtFab]
dDtVal     := oGetDad:aCols[oGetDad:nAt][nDtVal]

If Empty(cLote)
	lRet := .F.
	Help(2,"LOTE",STR0077,STR0078)//"Campo Lote não informado"###"Informe o campo lote."
EndIf

If lRet .And. (Empty(dDtFab) .Or. Empty(dDtVal))
	lRet := .F.
	Help(2,"LOTE",STR0079,STR0080)//"Campos de data em branco"###"Preencha os campos de data"
EndIf

If lRet .And. dDtFab >= dDtVal
	lRet := .F.
	Help(2,"LOTE",STR0075,STR0076)//"Data de vencimento deve ser maior que a data de fabricação"###"Corrija as datas informadas"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CompLTEst(aEstru,nSG1)

@Corrige o array aEstru com base nas informações de lote do aEstruLote
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CompLTEst(aEstru,nSG1)
Local nPosArrLt  := 0
Local cProd      := aEstru[nSG1,1]
Local cTRT       := aEstru[nSG1,4]
Local aHeader    := {} 
Local nDtFab     := 0
Local nDtVal     := 0
Local nLote      := 0

aHeader := M3M060Head(aHeader)

If IsInCallStack("SM3M060") .Or. IsInCallStack("SM3M140")
	nDtFab     := aScan(aHeader,{|x| AllTrim(x[2]) == "C2_DTFABRI"} )
	nDtVal     := aScan(aHeader,{|x| AllTrim(x[2]) == "C2_DTVALID"} )
	nLote      := aScan(aHeader,{|x| AllTrim(x[2]) == "C2_LOTE"} )
ElseIf IsInCallStack("SM3M350")
	nDtFab     := aScan(aHeader,{|x| AllTrim(x[2]) == "Z4_DTFABRI"} )
	nDtVal     := aScan(aHeader,{|x| AllTrim(x[2]) == "Z4_DTVALID"} )
	nLote      := aScan(aHeader,{|x| AllTrim(x[2]) == "Z4_LOTE"} )
EndIf

nPosArrLt := Ascan(aEstruLote,{|aArray| aArray[1] == cProd .And. aArray[2] == cTRT})
If nPosArrLt > 0
	aEstru[nSG1][7] := aEstruLote[nPosArrLt,nLote]
	aEstru[nSG1][8] := aEstruLote[nPosArrLt,nDtFab]
	aEstru[nSG1][9] := aEstruLote[nPosArrLt,nDtVal]
EndIf
		
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LiberaExp(aEstru,nSG1)

@Libera a Explosão
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LiberaExp(cNum)
Local aSnapShot
Local oTLogger := SmGetTblogger("database")

SZ4->(DbSetOrder(5))
//Caso tenha excluido mais de uma OP em sequencia a tabela SZ4 pode ficar em EOF, para isso posiciono no primeiro registro
SZ4->(DbGoTop())
While SZ4->(!EOF())
	//enquanto encontrar explosões que contenham essa OP como referencia
	If SZ4->(DbSeek(xFilial("SZ4")+cNum+"01001"))
		aSnapShot := SmTabSnapShot("SZ4")
		RecLock("SZ4",.F.)
		SZ4->Z4_STATUS := "1"
		SZ4->Z4_OP := "           "
		MsUnlock()
		oTLogger:Update("SZ4", aSnapShot)
	Else
		Exit
	EndIf
End

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M3M060Head(AHeadUnic)

@Monta o aHeader
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M3M060Head(aHeader)
Local nDtFab     := 0
Local nDtVal     := 0

If IsInCallStack("SM3M060") .Or. IsInCallStack("SM3M140")
	Aadd(aHeader,AHeadUnic("C2_CODPROD"))
	Aadd(aHeader,AHeadUnic("G1_TRT"))
	Aadd(aHeader,AHeadUnic("C2_LOCAL"))
	Aadd(aHeader,AHeadUnic("C2_LOTE"))
	Aadd(aHeader,AHeadUnic("C2_DTFABRI"))
	Aadd(aHeader,AHeadUnic("C2_DTVALID"))
	
	nDtFab     := aScan(aHeader,{|x| AllTrim(x[2]) == "C2_DTFABRI"} )
	nDtVal     := aScan(aHeader,{|x| AllTrim(x[2]) == "C2_DTVALID"} )
	
	aHeader[nDtFab][15] := 'Empty(Posicione("SB2",1,M->(C2_CODPROD+C2_LOCAL+C2_LOTE),"B2_CODPROD"))'
	aHeader[nDtVal][15] := 'Empty(Posicione("SB2",1,M->(C2_CODPROD+C2_LOCAL+C2_LOTE),"B2_CODPROD"))'
	
ElseIf IsInCallStack("SM3M350")
	RegToMemory("SZ4", .T.)
	Aadd(aHeader,AHeadUnic("Z4_CODPROD"))
	Aadd(aHeader,AHeadUnic("G1_TRT"))
	Aadd(aHeader,AHeadUnic("Z4_LOCAL"))
	Aadd(aHeader,AHeadUnic("Z4_LOTE"))
	Aadd(aHeader,AHeadUnic("Z4_DTFABRI"))
	Aadd(aHeader,AHeadUnic("Z4_DTVALID"))
	
	nDtFab     := aScan(aHeader,{|x| AllTrim(x[2]) == "Z4_DTFABRI"} )
	nDtVal     := aScan(aHeader,{|x| AllTrim(x[2]) == "Z4_DTVALID"} )
	
	aHeader[nDtFab][15] := 'Empty(Posicione("SB2",1,M->(Z4_CODPROD+Z4_LOCAL+Z4_LOTE),"B2_CODPROD"))'
	aHeader[nDtVal][15] := 'Empty(Posicione("SB2",1,M->(Z4_CODPROD+Z4_LOCAL+Z4_LOTE),"B2_CODPROD"))'
	
EndIf

Return aHeader 

/*/{Protheus.doc} M060PedVen
 Desvincula a OP do pedido de Venda

@author bruno akyo kubagawa

@since 16/10/2013
@version 1.0
/*/
Static Function M060PedVen(cOp,cProd)
Local aAuxArea	:= GetArea()
Local aRecnos := {}
Local i := 0
DbSelectArea("SC6")
SC6->(DbSetOrder(6)) // C6_FILIAL+C6_NUMOP+C6_CODPROD
If SC6->(DbSeek(xFilial("SC6")+cOp+cProd))
	Do While SC6->(!Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUMOP == cOp .And. SC6->C6_CODPROD == cProd
		aAdd(aRecnos,SC6->(Recno()))
		SC6->(DbSkip())
	EndDo


EndIf

For i:= 1 To Len(aRecnos)
	SC6->(DbGoto(aRecnos[i]))
	RecLock("SC6",.F.)
	SC6->C6_NUMOP := ""
	SC6->(MsUnLock()) 
Next

RestArea(aAuxArea)

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} M060Libera()

@Libera OP
@author Guilherme Spadaccia
@since 16/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function M060Libera()
Local oTLogger := SmGetTblogger("database")
Local aSnapShot

If SC2->C2_LAPRV == "N"
	If SC2->C2_APROVA == __cUserID .Or. __cUserID == "000000"//se for o usuário logado ou se for o administrador
		aSnapShot := SmTabSnapShot("SC2")
		RecLock("SC2",.F.)
		SC2->C2_LAPRV := "S"
		MsUnlock()
		oTLogger:Update("SC2", aSnapShot)
		msginfo(STR0092,STR0093)
	Else
		Help(2,"Usuario",STR0090,STR0091)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RetUserName()

@Retorna o neme do usuario

Param 1: cIdUser - ID do usuário

@author Guilherme Spadaccia
@since 16/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function RetUserName(cIdUser)
Local aUsers     := {}
Local nUsr       := 0
Local cRet       := ""

aUsers := PswUsers()
nUsr := aScan(aUsers,{|x| x[1] == cIdUser})

If nUsr != 0
	cRet := aUsers[nUsr][2]
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} chkServ(cCodProd)

Retorna verdadeiro caso o produto seja servico ou servico intermediario

@param cCodProd, character, Codigo do produto a ser buscado
@return boolean, Retorna .T. caso o produto seja do tipo servico ou servico intermediario

@author Paulo Barbosa
@since 21/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
function chkServ(cCodProd)
 	local isServ:= .f.
	local aArea := getArea()
	dbSelectArea("SB1")                   	
	dbSeek(xfilial("SB1")+alltrim(cCodProd))
	if (found())
		isServ:=	B1_TIPO=='6' .or. B1_TIPO=='7'
	end if
	restArea(aArea) 
return  isServ

/*/{Protheus.doc} SMVLDPERDA(cCodProd)

Valida a quantidade de perda, para saber se é válida

@param nPerda, numeric, Quantidade de perda
@param nQuant, numeric, Quantidade total da op
@return boolean, Retorna .T. se a quantidade de perda é válida

@author Thiago Santos
@since 21/03/2014
@version 1.0
/*/
Function SMVLDPERDA(nPerda, nQuant)
Local lRet := .T.

If nPerda > 0 .And. nPerda > nQuant
	SmHelp(2, "M3060INI", STR0103, STR0104) //"Perda não pode ser maior do que quantidade a produzir", "Lance uma perda menor que a quantidade a produzir"
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} M060Residu

Opção 'eliminar resíduo', presente no menu da rotina

@author Thiago Santos
@since 16/06/2015
@version 1.0
/*/
Function M060Residu()
Local cOp        := C2_NUM+C2_ITEM+C2_SEQUEN
Local nRes       := C2_RESIDUO
Local aTravas    := {}
Local nQuant     := 0 //Quantidade empenhada
Local aArea		:= GetArea()
Local aAreaSB2	:= SB2->(GetArea())

If SC2->C2_LAPRV
	SmHelp(2, "N060Residu", STR0113, STR0114)
ElseIf !(SC2->(C2_QUJE < C2_QUANT - C2_PERDA - C2_RESIDUO) .and. Empty(C2_DATRF)) //Se há residuo, perguntar se o usuário deseja mesmo eliminá-lo
	SmHelp(2, "M060Residu", STR0105, STR0106)
ElseIf MsgYesNo(STR0107)
	dbSelectArea("SC2")
	RecLock("SC2", .F.)
	C2_RESIDUO := C2_QUANT - C2_PERDA - C2_QUJE
	C2_DATRF := DATE()
	MSUnlock()
	
	DbSelectArea("SB2")
	DBSetOrder(1) //CODPROD+ARMAZEM+LOTE
	
	If DbSeek(xFilial("SB2") + SC2->(C2_CODPROD + C2_LOCAL + C2_LOTE))
		RecLock("SB2", .F.)
		B2_SALOPE -= SC2->C2_RESIDUO
		MSUnlock()
	EndIf
	
	//Efetua ajustes de empenho
	dbSelectArea("SD4")
	dbSetOrder(2)
	If dbSeek(xFilial("SD4")+cOp)
		While !EOF() .And. D4_OP == cOp .And. cFilSD4 == SD4->D4_Filial
			nQuant:= SD4->D4_QUANT
			RecLock("SD4", .F.)
			D4_QUANT:= 0
			MSUnlock()
			GravaEmp(SD4->D4_CODPROD,;
						SD4->D4_LOCAL,;
						nQuant,;
						SD4->D4_OP,;
						SD4->D4_TRT,;
						NIL,;
						NIL,;
						SD4->D4_OPORIG,;
						SD4->D4_DATA,;
						@aTravas,;
						.T.,;
						NIL,;
						NIL,;
						SD4->D4_LOTE,;//Lote
						SD4->D4_DTVALID,;//Validade
						SD4->D4_DTFABRI)//Fabricação
			SD4->(dbSkip())
		EndDo
	EndIf
	MsgInfo(STR0108)
EndIf

RestArea(aAreaSB2)
RestArea(aArea)

Return

/*/{Protheus.doc} Desvincula(cOP,cFilSC1)

Efetua a desvinculação da SC e do PC vinculados a OP

@param cOP, character, Código da OP
@param cFilSC1, character, Filial da SC

@author Roberto Soares
@since 10/10/2016
@version 1.0
/*/
Static Function Desvincula(cOP,cFilSC1)
Local aArea      := GetArea()
Local cNum       := ""

// Desvincula as Solicitações de Compra da Ordem de Produção
dbSelectArea("SC1")
dbSetOrder(3)
dbSeek(xFilial("SC1")+cOp)

While !EOF() .AND. C1_OP == cOp .AND. cFilSC1 == SC1->C1_FILIAL
	cNum := SC1->C1_NUMSOL
	RecLock("SC1",.F.,.T.)
	C1_OP := ""
	MsUnLock()
	dbSkip()
EndDo

// Desvincula os Pedidos de Compra da Ordem de Produção
dbSelectArea("SC8")
dbSetOrder(4) // D4_OP+D4_CODPROD+D4_LOCAL+D4_LOTE
dbSeek(xFilial("SC8")+cOp)

While !EOF() .AND. C8_OP == cOp .AND. xFilial("SC8") == SC8->C8_FILIAL
	cNum := SC8->C8_NUMPED
	RecLock("SC8",.F.,.T.)
	C8_OP := ""
	MsUnlock()
	dbSkip() 
EndDo
	
RestArea(aArea)
Return