#INCLUDE "rwmake.ch"
#include 'protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO11    º Autor ³ AP6 IDE            º Data ³  16/05/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Gera_NFE(cAlias,nReg,nOpcX)
local aArea			:= getarea()
local cAlias1		:= 'SZO'
local cAlias2		:= 'SZP'

local cDoc 			:= Tabela( "01"," ")//Mudar na nova empresa
local nDespesa		:= 0

Local aCabec 		:= {}
Local aItens 		:= {}
Local aLinha 		:= {}
Local nX     		:= 0
Local nY     		:= 0
Local lOk    		:= .T.         

Private lMsHelpAuto := .T.
PRIVATE lMsErroAuto := .F.

	dbselectarea('SA2')
	dbsetorder(1)	// filial + codigo  + loja
	dbseek(xfilial('SA2')+cA120Forn+cA120Loj)
	
	if upper(alltrim(sa2->a2_est)) # 'EX'
		msgalert('Fornecedor interno, esta opção e somente para importação !')
		return
	endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea(cAlias1)
dbseek(xfilial(cAlias1)+cNumPed)

nDespesa += (cAlias1)->ZO_VLICMS
nDespesa += (cAlias1)->ZO_VLPIS
nDespesa += (cAlias1)->ZO_VLCOF

nDespesa += (cAlias1)->ZO_TXSISCO
nDespesa += (cAlias1)->ZO_DESCONS
nDespesa += (cAlias1)->ZO_COLLECT
nDespesa += (cAlias1)->ZO_DELIVER
nDespesa += (cAlias1)->ZO_HANDL
nDespesa += (cAlias1)->ZO_CAPATAZ
nDespesa += (cAlias1)->ZO_LIBERAC
nDespesa += (cAlias1)->ZO_ARMINFR
nDespesa += (cAlias1)->ZO_ARMPSEC
nDespesa += (cAlias1)->ZO_MARINHA
nDespesa += (cAlias1)->ZO_TRANARM

nDespesa += (cAlias1)->ZO_REMOCAO
nDespesa += (cAlias1)->ZO_CUSTMOV
nDespesa += (cAlias1)->ZO_DTA
nDespesa += (cAlias1)->ZO_FRETINT
nDespesa += (cAlias1)->ZO_ESCOLTA
nDespesa += (cAlias1)->ZO_CUSTDES
nDespesa += (cAlias1)->ZO_SDA
nDespesa += (cAlias1)->ZO_DESPADM
nDespesa += (cAlias1)->ZO_CPMF
nDespesa += (cAlias1)->ZO_DESPCAM
nDespesa += (cAlias1)->ZO_IMP_IN 
nDespesa += (cAlias1)->ZO_OUTDESP

dbselectarea(cAlias2)
dbseek(xfilial(cAlias2)+aCols[n,nPosPro]+cNumPed)

aCols[n,nPosDes]	:= alltrim((cAlias2)->ZP_DESC)
aCols[n,nPosVUn]	:= (cAlias2)->ZP_VLUNIT
aCols[n,nPosTot]	:= (cAlias2)->ZP_TOTAL

///
///  msexecauto mata103
///


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Abertura do ambiente                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ConOut(Repl("-",80))
ConOut(PadC(OemToAnsi("Teste de Inclusao de 2 documentos de entrada com 2 itens cada"),80))

PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "COM" TABLES "SF1","SD1","SA1","SA2","SB1","SB2","SF4"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verificacao do ambiente para teste                           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SB1")
DbSetOrder(1)

If !SB1->(MsSeek(xFilial("SB1")+"PA001"))
	lOk := .F.
	ConOut(OemToAnsi("Cadastrar produto: PA001"))
EndIf

DbSelectArea("SF4")
DbSetOrder(1)

If !SF4->(MsSeek(xFilial("SF4")+"001"))
	lOk := .F.
	ConOut(OemToAnsi("Cadastrar TES: 001"))
EndIf

DbSelectArea("SE4")
DbSetOrder(1)

If !SE4->(MsSeek(xFilial("SE4")+"001"))
	lOk := .F.
	ConOut(OemToAnsi("Cadastrar condicao de pagamento: 001"))
EndIf

If !SB1->(MsSeek(xFilial("SB1")+"PA002"))
	lOk := .F.
	ConOut(OemToAnsi("Cadastrar produto: PA002"))
EndIf

DbSelectArea("SA2")
DbSetOrder(1)

If !SA2->(MsSeek(xFilial("SA2")+"F0000101"))
	lOk := .F.
	ConOut(OemToAnsi("Cadastrar fornecedor: F0000101"))
EndIf

If lOk

	ConOut(OemToAnsi("Inicio: ")+Time())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Verifica o ultimo documento valido para um fornecedor        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DbSelectArea("SF1")
	DbSetOrder(2)

	MsSeek(xFilial("SF1")+"F0000101z",.T.)

	dbSkip(-1)

	cDoc := SF1->F1_DOC

	For nY := 1 To 2

		aCabec := {}
		aItens := {}

		If Empty(cDoc)
			cDoc := StrZero(1,Len(SD1->D1_DOC))
		Else
			cDoc := Soma1(cDoc)
		EndIf

		aadd(aCabec,{"F1_TIPO"   ,"N"})
		aadd(aCabec,{"F1_FORMUL" ,"N"})
		aadd(aCabec,{"F1_DOC"    ,(cDoc)})
		aadd(aCabec,{"F1_SERIE"  ,"UNI"})
		aadd(aCabec,{"F1_EMISSAO",dDataBase})
		aadd(aCabec,{"F1_FORNECE","F00001"})
		aadd(aCabec,{"F1_LOJA"   ,"01"})
		aadd(aCabec,{"F1_ESPECIE","NFE"})
		aadd(aCabec,{"F1_COND","001"})
		aadd(aCabec,{"F1_DESPESA"   ,10})
		aadd(aCabec,{"E2_NATUREZ","NAT01"})

		For nX := 1 To 2
			aLinha := {}
			aadd(aLinha,{"D1_COD"  ,"PA001",Nil})
			aadd(aLinha,{"D1_QUANT",1,Nil})
			aadd(aLinha,{"D1_VUNIT",100,Nil})
			aadd(aLinha,{"D1_TOTAL",100,Nil})
			aadd(aLinha,{"D1_TES","001",Nil})
			aadd(aItens,aLinha)
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Teste de Inclusao                                            |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                MSExecAuto({|x,y| mata103(x,y)},aCabec,aItens)
		If !lMsErroAuto
			ConOut(OemToAnsi("Incluido com sucesso! ")+cDoc)
		Else
			ConOut(OemToAnsi("Erro na inclusao!"))
		EndIf
	Next nY
	ConOut(OemToAnsi("Fim  : ")+Time())
EndIf

RESET ENVIRONMENT

restarea(aArea)
Return