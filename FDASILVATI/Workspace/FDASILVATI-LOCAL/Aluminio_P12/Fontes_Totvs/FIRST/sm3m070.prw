#INCLUDE "sm3m070.ch"
#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SM3M070   ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Ajuste das Requisicoes Empenhadas (SD4)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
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
Function SM3M070()

Private cLocalPad := CriaVar("SD4","D4_LOCAL")
Private cFilSC1 := xFilial("SC1")
Private cFilSD4 := xFilial("SD4")
Private aRotina := menudef()	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deixa o SD4 em ordem de OP p/mBrowse                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD4")
dbSetOrder(2)

mBrowse( "SD4",STR0001,aRotina) //"Ajuste dos Empenhos"

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0003	,"AxPesqui"  	,1}) //"Pesquisar"
Aadd(aRotina,{STR0004	,"AxVisual"	,2}) //"Visualizar"
Aadd(aRotina,{STR0005	,"A070Inclui"	,3}) //"Incluir"
Aadd(aRotina,{STR0006	,"A070Altera"	,4}) //"Alterar"
Aadd(aRotina,{STR0007	,"A070Exclui"	,5}) //"Excluir"
Aadd(aRotina,{"Ajuste Em Grade"	,"A070AjuEmp"	,6}) //"Excluir"
						
return aRotina

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD4")
dbSetOrder(1)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070Inclui³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para inclusao de requisicoes empenhadas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070Inclui(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070Inclui(cAlias,nReg,nOpc)
Local oLogger	:= SmGetTblogger("database")
Private nQtdAnt	:= 0

dbSelectArea(cAlias)
	
Begin Transaction
	
	AxInclui(cAlias,STR0001,,,,"A070TudoOk()","A070AtSaldo()") //"Ajuste dos Empenhos"
	oLogger:Insert("SD4")
	
End Transaction

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070Altera³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para alteracao de requisicoes empenhadas          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070Altera(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070Altera(cAlias,nReg,nOpc)
Local aSnapShot
Local oLogger	:= SmGetTblogger("database")
Private nOpca	:= 0
Private nQtdAnt	:= 0

dbSelectArea("SC2")
dbSetOrder(1)
If dbSeek(xFilial("SC2")+SD4->D4_OP)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a OP ja' foi encerrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !EMPTY(C2_DATRF)
		Help(2,"MA240OPENC",STR0008,STR0009) //"A OP em questão já foi encerrada."###"Não tente estornar este movimento pois a OP informada neste já foi encerrada."
		dbSelectArea("SD4")
		Return
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena a quantidade anterior do D4_QUANT para apurar a diferenca³
//³ e o numero de lote anterior.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
nQtdAnt	 	:= D4_QUANT
cLocalPad	:= D4_LOCAL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para rotina de Alteracao de requisicoes empenhadas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSnapShot := SmTabSnapShot("SD4")
nOpca := AxAltera(cAlias,STR0001,,,,"A070TudoOk(1)") //"Ajuste dos Empenhos"
oLogger:Update("SD4", aSnapShot)

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070Exclui³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de exclusao de Requisicoes empenhadas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070Exclui(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070Exclui(cAlias,nReg,nOpc)
Local nOpcA
Local aTravas:={}
Local aArea	:= GetArea()
Local oLogger := SmGetTblogger("database")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a OP ja' foi encerrada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSeek(xFilial("SC2")+SD4->D4_OP)
If !EMPTY(C2_DATRF)
	Help(2,"MA240OPENC",STR0008,STR0009) //"A OP em questão já foi encerrada."###"Não tente estornar este movimento pois a OP informada neste já foi encerrada."
	dbSelectArea("SD4")
	Return
EndIf

RestArea(aArea)

nOpca := AxDeleta(cAlias,STR0001) //"Ajuste dos Empenhos"

If nOpca == 1
	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza arq. de saldos  B2_QEMP                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GravaEmp(SD4->D4_CODPROD,;
				SD4->D4_LOCAL,;
				SD4->D4_QUANT,;
				SD4->D4_OP,;
				SD4->D4_TRT,;
				NIL,;
				NIL,;
				NIL,;
				SD4->D4_DATA,;
				@aTravas,;
				.T.,; // .t. se for estorno
				.T.,;
				.T.,;
				SD4->D4_LOTE,;//Lote
				SD4->D4_DTVALID,;//Validade
				SD4->D4_DTFABRI)//Fabricação
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Remove travas dos registros utilizados                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaDesTrava(aTravas)
		DbSelectArea("SD4")
		RecLock("SD4",.F.,.T.)
		DbDelete()
		SD4->( MsUnlock() )
		oLogger:Delete("SD4")
	End Transaction
EndIf
dbSelectArea(cAlias)
Return .T.



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070TudoOk³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se o empenho pode ser efetuado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070TudoOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070TudoOK(nOpc)

Local aAreaSD4	:= SD4->(GetArea())// Não alterar este getarea. Rafael Almeida.
Local aAreaOld	:= GetArea()
Local lRet		:= .T.      
Local nRegSD4   := SD4->(Recno())    

Default nOpc := 0

dbSelectArea("SD4")
dbSetOrder(2)
If dbSeek(xFilial("SD4")+M->D4_CODPROD+M->D4_OP+M->D4_CODPROD+M->D4_LOCAL+M->D4_LOTE)
	While !Eof() .And. M->D4_CODPROD+M->D4_OP+M->D4_CODPROD+M->D4_LOCAL+M->D4_LOTE == M->D4_CODPROD+M->D4_OP+M->D4_CODPROD+M->D4_LOCAL+M->D4_LOTE .And. cFilSD4 == SD4->D4_FILIAL
		lRet:=(Altera,nRegSD4 # Recno(),.T.)
		If !lRet
			Help(2,"MA070JACAD",STR0010,STR0011) //"Já existe um empenho deste produto com a mesma Ordem de Produção e a mesma seqüência."###"Troque a seqüência ou o produto para poder incluir o empenho."
		EndIf
		dbSkip()
	End		
EndIf       

If lRet
	lRet := SmVldDtLot("SD4",Nil)
EndIf

RestArea(aAreaOld)
RestArea(aAreaSD4)// Não alterar este Restarea. Rafael Almeida.

If nOpc == 1 //Alteracao
	A070Grava(nQtdAnt,cLocalPad)
EndIf

Return lRet
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070ValOP ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se a Op escolhida ja' foi encerrada.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070ValOP()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070ValOP()
Local cOP := &(READVAR())
Local lRet := .T.
dbSelectArea("SC2")
If dbSeek(xFilial("SC2")+cOP)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a OP ja' foi encerrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. !Empty(SC2->C2_DATRF)
		Help(2,"MA240OPENC",STR0008,STR0009) //"A OP em questão já foi encerrada."###"Não tente estornar este movimento pois a OP informada neste já foi encerrada."
		lRet := .F.
	EndIf
EndIf
dbSelectArea("SD4")
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070Quant ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se as qtds digitadas s„o v lidas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070Quant()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070Quant()
Local	lRet:=.T.
Local	nQuant := M->D4_QUANT

If ReadVar() == "M->D4_QUANT"
	If &(ReadVar()) > M->D4_QTDEORI
		Help(2,"A070QUANT",STR0012,STR0013) //"O saldo do empenho não pode ser maior que a quantidade original do mesmo."###"Digite um saldo menor que a quantidade original."
		lRet:=.F.
	EndIf
ElseIf ReadVar() == "M->D4_QTDEORI"
	If &(ReadVar()) < M->D4_QUANT
		Help(2,"A070QTDORI",STR0014,STR0015) //"A quantidade original do empenho não pode ser menor que o saldo do mesmo."###"Digite uma quantidade original maior que o saldo."
		lRet:=.F.
	EndIf
EndIf
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070ValLoc³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Se a Op ja teve producao, impede a mudanca de Local        ³±±
±±³          ³ e valida se o local nao e' invalido                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A070ValLoc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070ValLoc()
Local aArea    := GetArea()
Local aAreaSB1 := SB1->( GetArea() )
Local lRet		:= .T.
Local nQtdLote := 0

If lRet .And. !Empty(M->D4_OPORIG)
	dbSelectArea("SC2")
	If dbSeek(xFilial("SC2")+M->D4_OPORIG) .And. C2_QUJE > 0
		Help(2,"A070OPPROD",STR0016,STR0017) //"A  OP que gerou este produto já teve uma produção apontada, o que impede a alteração do Armazem do empenho."###"Não tente alterar o local do empenho quando a OP deste já tiver produção apontada."
		lRet:=.F.
	EndIf
ElseIf lRet
	dbSelectArea("SC1")
	dbSetOrder(3)
	If dbSeek(xFilial("SC1")+M->D4_OP)
		While !Eof() .And. C1_OP == M->D4_OP .And. cFilSC1 == SC1->C1_Filial
			If C1_CODPROD == M->D4_CODPROD .And. C1_QUANT == M->D4_QUANT .And. C1_QUJE > 0
				Help(2,"A070SCCOMP",STR0018,STR0019) //"A  Solicitação  de Compra que foi gerada para este produto já foi transformada em Pedido de Compra, o que impede a alteração do Armazem do Empenho."###"Não tente alterar o local do empenho quando este tiver gerado uma SC que já foi transformada em PC."
				lRet:=.F.
				Exit
			EndIf
			dbSkip()
		EndDo
	EndIf
EndIf

SB1->( DbSetOrder(1) )
SB1->( MsSeek(xFilial("SB1") + M->D4_CODPROD ) )
If GetMv("MV_ESTNEG") == "2" .Or. SB1->B1_RASTRO == "L"
	nQtdLote := SmSldLot(xFilial("SB2") , M->D4_CODPROD , M->D4_LOCAL, M->D4_LOTE,, .T. )
	If nQtdLote < M->D4_QTDEORI
		Help(2,"A070SLDL",STR0020,STR0021)
		lRet := .F.
	EndIf
EndIf	

RestArea(aArea)
RestArea(aAreaSB1)
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A070Grava ³ Rev.  ³ Marcelo Pimentel       ³ Data ³ 14/03/02³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os Empenhos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070Grava(nQtdAnt,cLocalPad)
Local nSomaSD4	:= 0
Local aTravas	:= {}
Local aEmpenhos	:= {}
Local nFor 		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com quantidade, Localizacao e Numero de Serie               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aEmpenhos,{nQtdAnt,.F.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soma quantidade empenhada p/ empenhar diferenca caso necessario   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nSomaSD4:=0
For nFor:=1 to Len(aEmpenhos)
	If !(aEmpenhos[nFor,Len(aEmpenhos[nFor])])
		nSomaSD4+=aEmpenhos[nFor,1]
	EndIf
Next nFor
If QtdComp(nSomaSD4) < QtdComp(nQtdAnt)
	AADD(aEmpenhos,{nQtdAnt-nSomaSD4,.F.})
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Remove Todos os Empenhos Anteriores                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor:=1 to Len(aEmpenhos)
	GravaEmp(SD4->D4_CODPROD,;
			cLocalPad,;
			aEmpenhos[nFor,1],;
			SD4->D4_OP,;
			SD4->D4_TRT,;
			NIL,;
			NIL,;
			NIL,;
			SD4->D4_DATA,;
			@aTravas,;
			.T.,;
			.T.,;
			.T.,;
			SD4->D4_LOTE,;//Lote
			SD4->D4_DTVALID,;//Validade
			SD4->D4_DTFABRI)//Fabricação
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Remove travas dos registros utilizados                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaDesTrava(aTravas);aTravas:={}
Next nFor
nSomaSD4:=0

aEmpenhos:={}

If QtdComp(nSomaSD4) < QtdComp(SD4->D4_QUANT)
	AADD(aEmpenhos,{SD4->D4_QUANT-nSomaSD4,.F.})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui o novo empenho                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor:=1 to Len(aEmpenhos)
	If !(aEmpenhos[nFor,Len(aEmpenhos[nFor])])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza arq. de saldos  B2_QEMP                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GravaEmp(M->D4_CODPROD,;
				M->D4_LOCAL,;
				aEmpenhos[nFor,1],;
				M->D4_OP,;
				M->D4_TRT,;
				NIL,;
				NIL,;
				NIL,;
				M->D4_DATA,;
				@aTravas,;
				.F.,;
				.T.,;
				.F.,;
				M->D4_LOTE,;//Lote
				M->D4_DTVALID,;//Validade
				M->D4_DTFABRI)//Fabricação
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Remove travas dos registros utilizados                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaDesTrava(aTravas)
	EndIf
Next nFor
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A070AtSaldo ºAutor  ³Paulo Carnelossi  º Data ³  30/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza Arquivos de Saldos utilizado na FUNCAO AXINCLUI    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A070AtSaldo()

Local aTravas	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza arq. de saldos  B2_QEMP                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GravaEmp(SD4->D4_CODPROD,;
		SD4->D4_LOCAL,;
		SD4->D4_QUANT,;
		SD4->D4_OP,;
		SD4->D4_TRT,;
		NIL,;
		NIL,;
		NIL,;
		SD4->D4_DATA,;
		@aTravas,;
		.F.,;
		.T.,;
		.F.,;
		SD4->D4_LOTE,;//Lote
		SD4->D4_DTVALID,;//Validade
		SD4->D4_DTFABRI)//Fabricação
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Remove travas dos registros utilizados                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaDesTrava(aTravas)

Return .T.

function A070AjuEmp     

local aParam:={}
local getOp:={}
local aCabecalho:={}
local aDados:={}
local aArea := getArea()
local nOpca:=0
Local aCols := {}
local cFiltro := ""
private cSetFilter:= ""

dbSelectArea("SB1")
dbSelectArea("SC2")


	aADD(aParam, ParamLoad("sm3m070",aParam,1,SPACE(Len(SC2->C2_NUM))))	
	aADD(aParam, ParamLoad("sm3m070",aParam,2,SPACE(Len(SC2->C2_NUM))))	
	aADD(aParam, ParamLoad("sm3m070",aParam,3,ctod("01/01/2005")))	
	aADD(aParam, ParamLoad("sm3m070",aParam,4,dDatabase))	
	aADD(aParam, ParamLoad("sm3m070",aParam,5,SPACE(Len(SB1->B1_CODPROD))))	
	aADD(aParam, ParamLoad("sm3m070",aParam,6,SPACE(Len(SB1->B1_CODPROD))))	
	
	If ParamBox({;
		{ 1 ,"OP de      ",aParam[1] ,  "@!" 	 ,"" ,"SC2" ,"" ,65 ,.F. },;
		{ 1 ,"OP Ate     ",aParam[2] ,  "@!" 	 ,"" ,"SC2" ,"" ,65 ,.F. },;
		{ 1 ,"Entrega de  ",aParam[3] ,  "@!" 	 ,"" ,   "" ,"" ,65 ,.F. },;
		{ 1 ,"Entrega Até",aParam[4] ,  "@!" 	 ,"" ,   "" ,"" ,65 ,.F. },;
		{ 1 ,"Produto de ",aParam[5] ,  "@!" 	 ,"" ,"SB1" ,"" ,65 ,.F. },;
		{ 1 ,"Produto Até",aParam[6] ,  "@!"    ,"" ,"SB1" ,"" ,65 ,.F.  }} ,;
		"Filtrar Ordens de Produção que Atendam ao Filtro",@aParam)
	
		ParamSave("sm3m070",aParam,"1")

		aSize := MsAdvSize(,.F.,400)
		aObjects := {} 
		
		AAdd( aObjects, { 300, 280, .t., .f.} )
		
		aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects, .T. )       
		                                      
		dbSelectArea("SD4")
		dbSetOrder(1)              
	
		
		cFiltro := "D4_FILIAL=='"+xFilial("SD4") +"'"+;
				    "  .AND. D4_CODPROD >= '" +  aParam[5] +"'"+;
				    "  .AND. D4_CODPROD <= '" + aParam[6] +"'"+;
	   			    "  .AND. D4_OP>='" + aParam[1] +"'"+;
	   			    "  .AND. D4_OP<='" + aParam[2] +"'"+;
				    "  .AND. DTOS(D4_DATA) >= '" + DTOS(aParam[3]) + "'"+;
	   			    "  .AND. DTOS(D4_DATA) <= '" + DTOS(aParam[4]) + "'"
	                                                
		Set Filter To &cFiltro
		
		dbGoTop()    
		
		RegToMemory("SD4",.T.)
		
		Define MsDialog oDlg Title "Grade de Ajuste De Empenhos" From 9,0 To 28,80 Of oMainWnd
		
		oGetGrd  := MsGetDados():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SD4",4,,,'AllWaysTrue()','AllWaysTrue()',,,,,/*Len(aColsAux)*/,,,,) 				
		aCols := aClone(FLoadAcols()) 
		oGetGrd:aCols := aCols
		oGetGrd:Refresh()
		oGetGrd:nMax:=len(aCols)
		Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca:=1,If(.T./*oGetGrd:TudoOk()*/,oDlg:End(),nOpca := 0)},{||oDlg:End()})
	    If nOpca == 1
	    	salvarAcols(aCols)
	    EndIf          
	
		dbSelectArea("SD4")
		dbClearFilter()
		SD4->(dbGoTop())                   
	
	EndIf
	restArea(aArea)		 
return @aParam

Static Function FLoadAcols()

Local aAreaOld := GetArea()
Local aCols := {}
Local nXi := 1

dbSelectArea("SD4")
dbGoTop()
While SD4->(!Eof())
	Aadd(aCols,Array(Len(oGetGrd:aHeader)+1))
	For nXi := 1 To Len(oGetGrd:aHeader)
		aCols[Len(aCols),nXi] := SD4->(FieldGet(FieldPos(oGetGrd:aHeader[nXi][2])))
		If !(oGetGrd:aHeader[nXi][2] $ "D4_LOCAL|D4_DATA|D4_QTDORI|D4_QUANT|D4_LOTE|D4_DTFABRI|D4_DTVALID")
			oGetGrd:aHeader[nXi][14] := .T.
		EndIf
	Next	
		aCols[Len(aCols),Len(oGetGrd:aHeader)+1] := .F.
	SD4->(dbSkip())
EndDo       

RestArea(aAreaOld)

Return aCols

function salvarAcols(aCols)
local nX
	For nX :=1 to len(aCols)
		If( aCols[nX][len(aCols[nX])] = .T. )	
			removEmpAcols(aCols,nX)
		Else
			alteraEmpAcols(aCols,nX)
		EndIf
	Next
	dbSelectArea("SD4")
	dbClearFilter()
	SD4->(dbGoTop())
return 

function alteraEmpAcols(aCols,nItem)
local aArea:=getArea()
Local aTravas:={}
Local oLogger := SmGetTblogger("database")
Local aSnapShot

dbSelectArea("SD4")
SD4->(dbSetOrder(2))
SD4->(dbSeek(xFilial("SD4")+aCols[nItem][3]+aCols[nItem][1]+aCols[nItem][2]+aCols[nItem][8]    )) // filial  + op  + codprod + armazem + lote

dbSelectArea("SC2")              
dbSetOrder(1)
dbSeek(xFilial("SC2")+SD4->D4_OP)
If !EMPTY(C2_DATRF)
	Help(2,"MA240OPENC",STR0008,STR0009) //"A OP em questão já foi encerrada."###"Não tente estornar este movimento pois a OP informada neste já foi encerrada."
	dbSelectArea("SD4")
	Return
EndIf

Begin Transaction
	If SD4->(Found())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Remove a quantidade empenhada anteriormente no SB2.     ³
		//³ Rafael Almeida 05/04/10.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GravaEmp(SD4->D4_CODPROD,;
			SD4->D4_LOCAL,;
			SD4->D4_QUANT,;
			SD4->D4_OP,;
			SD4->D4_TRT,;
			NIL,;
			NIL,;
			NIL,;
			SD4->D4_DATA,;
			@aTravas,;
			.T.,;//Indica estorno da quantidade empenhada no SB2(.T.subtrai quantidade,.F.soma quantidade). Rafael Almeida 05/04/2010
			.T.,;
			.F.,;//Indica se atualiza o registro na tabela SD4. Deixar como .F.. Rafael Almeida 05/04/2010.
			SD4->D4_LOTE,;//Lote
			SD4->D4_DTVALID,;//Validade
			SD4->D4_DTFABRI)//Fabricação
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Remove travas dos registros utilizados                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaDesTrava(aTravas);aTravas:={}    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os registros da tabela SD4.                    ³
		//³ Rafael Almeida 05/04/10.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSnapShot := SmTabSnapShot("SD4")
		RecLock("SD4",.F.)
		SD4->D4_LOCAL	:= aCols[nItem][2]    
		SD4->D4_DATA	:= aCols[nItem][4]
		SD4->D4_QUANT	:= aCols[nItem][6]
		SD4->D4_LOTE 	:= aCols[nItem][8]
		SD4->D4_DTFABRI	:= aCols[nItem][9]
		SD4->D4_DTVALID	:= aCols[nItem][10]
		SD4->(MSUNLOCK())
		oLogger:Update("SD4", aSnapShot)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o SB2 com a nova quantidade empenhada.         ³
		//³ Rafael Almeida 05/04/10.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GravaEmp(SD4->D4_CODPROD,;
				aCols[nItem][2],;  // Armazem
				aCols[nItem][6],; // Quantidade empenhada
				SD4->D4_OP,;
				SD4->D4_TRT,;
				NIL,;
				NIL,;
				NIL,;
				aCols[nItem][4],;//Data do empenho
				@aTravas,;
				.F.,;//Indica estorno da quantidade empenhada no SB2(.T.subtrai quantidade,.F.soma quantidade). Rafael Almeida 05/04/2010
				.T.,;
				.F.,;//Indica se atualiza o registro na tabela SD4. Deixar como .F.. Rafael Almeida 05/04/2010.
				aCols[nItem][8],;//Lote 
				aCols[nItem][9],;//Validade 
				aCols[nItem][10])//Fabricação 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Remove travas dos registros utilizados                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaDesTrava(aTravas)
	EndIf
End Transaction 

restArea(aArea)	
return

function removEmpAcols(aCols,nItem)
local aArea:=getArea()
Local aTravas:={}
Local oLogger := SmGetTblogger("database")

dbSelectArea("SD4")
SD4->(dbSetOrder(2))
SD4->(dbSeek(xFilial("SD4")+aCols[nItem][3]+aCols[nItem][1]+aCols[nItem][2]+aCols[nItem][8]    )) // filial  + op  + codprod + armazem + lote

dbSelectArea("SC2")              
dbSetOrder(1)
dbSeek(xFilial("SC2")+SD4->D4_OP)
If !EMPTY(C2_DATRF)
	Help(2,"MA240OPENC",STR0008,STR0009) //"A OP em questão já foi encerrada."###"Não tente estornar este movimento pois a OP informada neste já foi encerrada."
	dbSelectArea("SD4")
	Return
EndIf

Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza arq. de saldos  B2_QEMP                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	GravaEmp(SD4->D4_CODPROD,;
			SD4->D4_LOCAL,;
			SD4->D4_QUANT,;
			SD4->D4_OP,;
			SD4->D4_TRT,;
			NIL,;
			NIL,;
			NIL,;
			SD4->D4_DATA,;
			@aTravas,;
			.T.,; // .t. se for estorno
			.T.,;
			.T.,; // SE GRAVA NA SD4
			SD4->D4_LOTE,;//Lote
			SD4->D4_DTVALID,;//Validade
			SD4->D4_DTFABRI)//Fabricação
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Remove travas dos registros utilizados                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaDesTrava(aTravas)
	DbSelectArea("SD4")
	RecLock("SD4",.F.,.T.)
	DbDelete()
	SD4->( MsUnlock() )
	oLogger:Delete("SD4")
End Transaction 

restArea(aArea)	
return 

/*/{Protheus.doc} ChkQtdLOT1
Validação adicional no CONPAD LOT1
@author mateus.barbosa
@since 08/06/2016
@version 1.0
/*/
Function ChkQtdLOT1(nQuant)

Local lRet := .T.

IF nQuant == 0
	If !(GetMv("MV_QTDLOTE"))
		lRet := .F.
	EndIf
EndIf

Return lRet