#INCLUDE "RELLMC1.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RELLMC    º Autor ³ Rodolpho G.Soares  º Data ³  13/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio que gera o LMC (Livro de Movimentacao de 		  º±±
±±º          ³ Combustivel)												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function RELLMC1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString      := ""
aOrd         := {}
CbTxt        := ""
cDesc1       := STR0001 //"Este programa tem como objetivo imprimir relatorio "
cDesc2       := STR0002 //"de acordo com os parametros informados pelo usuario."
cDesc3       := STR0003 //"Livro de Movimentacao de Combustivel"
cPict        := ""
lEnd         := .F.
lAbortPrint  := .F.
limite       := 80
tamanho      := "P"
nomeprog     := "RELLMC" // Coloque aqui o nome do programa para impressao no cabecalho
nTipo        := 18
aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
nLastKey     := 0
cPerg        := "LMC001"
titulo       := STR0003 //"Livro de Movimentacao de Combustivel"
nLin         := 80
Cabec1       := ""
Cabec2       := ""
cbtxt        := Space(10)
cbcont       := 00
CONTFL       := 01
m_pag        := 01
imprime      := .T.
wnrel        := "RELLMC" // Coloque aqui o nome do arquivo usado para impressao em disco
cString      := "LF1"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis contadoras			                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
****************************************************************************************
Private cFOLHA  := Space(3)
Private nPERGAN := nPREPRO := nREC    := nAFERIC :=0
Private nTANQUE := nESTI := nPRV := 0
Private nVTAQ01 := nVTAQ02 := nVTAQ03 := nVTAQ04 := nVTAQ05 := 0
Private nVTAQ06 := nVTAQ07 := nVTAQ08 := nVTAQ09 := nVTAQ10 := 0
Private nVTAQ11 := nVTAQ12 := nVTAQ13 := nVTAQ14 := nVTAQ15 := 0
Private nVTAQ16 := nVTAQ17 := nVTAQ18 := nVTAQ19 := nVTAQ20 := 0
Private nESTI01 := nESTI02 := nESTI03 := nESTI04 := nESTI05 := 0
Private nESTI06 := nESTI07 := nESTI08 := nESTI09 := nESTI10 := 0
Private nESTI11 := nESTI12 := nESTI13 := nESTI14 := nESTI15 := 0
Private nESTI16 := nESTI17 := nESTI18 := nESTI19 := nESTI20 := 0

****************************************************************************************

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("PCL")

DbSelectArea("LF1")
DbSetOrder(1)
dbGoTop()

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString,,,Tamanho,1)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP5 IDE            º Data ³  13/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data   ³Bops  ³Manutencao Efetuada                      	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºThiago H. ³05/03/07³115701³Correcao do problema encontrado quando o    º±±
±±º          ³        ³      ³tamanho do campo B1_DESC for maior que 30.  º±±
±±º          ³        ³      ³Caso o tamanho fosse maior que 30, causava  º±±
±±º          ³        ³      ³desposicionamento das strings no momento    º±±
±±º          ³        ³      ³da emissao do Relatorio de LMC              º±±
±±ºThiago H. ³18/07/07³129390³Correcao do problema encontrado no momento  º±±
±±º          ³        ³      ³da emissao do relatorio de LMC              º±±
±±º          ³        ³      ³(Variavel nao existe)                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local aColsEst   := {}
Local aColsVen   := {}
Local nVTAQ      := 0
Local cTQ        := ""
Local cTanque    := ""
Local nCol       := 0
Local nI         := 0	// Controle de loop
Local nPos       := 0	// Variavel de controle	
Local __nTanque  := 0	// Controle de loop
Local nColuna	 := 0	// Numero da coluna para a montagem do relatorio  
Local aObs       := {}

// Calcula o Estoque de Abertura e Fechamento dos Tanques
DbSelectArea("LF1")
DbSetOrder(1) // produt + data
If !DbSeek(xFilial("LF1")+MV_PAR02 +DTOS(MV_PAR01))
   	MSGALERT(STR0034 + Alltrim(MV_PAR02) + STR0035 + Dtoc(MV_PAR01) + STR0036 )  //"Não existe cadastrado o LMC do produto " - " no dia " - ". Favor verificar os parâmetros !!!"
	Return
Else
	For __nTanque := 1 to 20
		cTQ  := "|TQ-" + StrZero(__nTanque,2) + "    "
		nESTI := &("LF1->LF1_ESTI" + StrZero(__nTanque,2))
		nVTAQ := &("LF1->LF1_VTAQ" + StrZero(__nTanque,2))
		// Tanque, Estoque de Abertura, Coluna, Estoque de Fechamento
		If nESTI > 0
			Aadd(aColsEst,{cTQ,nESTI,nCol,nVTAQ} )
			nCol += 11
		Endif
	Next __nTanque
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin := 2

DbSelectArea("SM0")
DbSeek(cEmpAnt+cFilAnt)


cFOLHA := Val(MV_PAR03)
nREC   := Recno()

@ nLin	  ,000	Psay Chr(27)+Chr(18)
@ nLin    ,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001	Psay "| "
@ Prow()  ,003	Psay SM0->M0_CGC Picture "@R 99.999.999/9999-99" + " - "
@ Prow()  ,024	Psay Alltrim(SUBSTR(SM0->M0_NOMECOM,1,35)) + " - " + SM0->M0_FILIAL
@ Prow()  ,079	Psay "|"
@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001	Psay STR0008 + STR0009 + DTOC(MV_PAR01) + "|" //"| LIVRO DE MOVIMENTACAO DE COMBUSTIVEL                     "###"[2] Data : "

cDESC := Posicione("SB1",1,xFilial("SB1")+MV_PAR02,"B1_DESC")
If Len(cDESC) > 30
	cDESC := SubStr(cDESC,1,30)
Endif

@ Prow()+1,001 Psay STR0010 + MV_PAR02 + " - " + cDESC + STR0011 + Strzero(cFOLHA,3,0) + Space(2) + "|" //"| [1] Produto: "###" Folha No:"
@ Prow()+1,001 Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001 Psay STR0012 //"|       [3] Estoque de Abertura (Medicao Fisica no Inicio do Dia)             |"
@ Prow()+1,001 Psay "|-----------------------------------------------------------------------------|"

// 01234567890123456789012345678901234567890123456789012345678901234567890123456789
// |TQ-01     |TQ-01     |TQ-01     |TQ-01     |TQ-01     |[3.1]Estoque Abertura |
// |999999.999|999999.999|999999.999|999999.999|999999.999|      999,999,999.999 |
@ Prow()+1,001 Psay ""

For nI := 1 To Len(aColsEst)
	nColuna := aColsEst[nI][3]
	@ Prow(), nColuna Psay aColsEst[nI][1]
Next nI 

@ Prow(), nColuna+11	Psay "|"
@ Prow(),56 			Psay STR0013      //"|[3.1]Estoque Abertura|"
@ Prow()+1,001 			Psay ""

For nI := 1 To Len(aColsEst)
	nColuna := aColsEst[nI][3]
	@ Prow(), nColuna  	Psay "|"
	@ Prow(), nColuna+1	Psay aColsEst[nI][2] Picture "@E 999999.999"
Next nI

@ Prow(), nColuna+11	Psay "|"
@ Prow(),056		  	Psay "|"
@ Prow(),063 			Psay LF1->LF1_ABERT Picture "@E 999,999,999.999" + "|"
@ Prow()+1,001 			Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001 			Psay STR0014 //"|[4] Volume Recebido no Dia (Em Litros) |[4.1] No TQ Desc.|[4.2] Volume Rece. |"
@ Prow()+1,001 			Psay "|-----------------------------------------------------------------------------|"

SD1->(DbSetOrder(6))
SD1->(DbSeek(xFilial("SD1")+DTOS(MV_PAR01)))
While !SD1->(Eof()) .AND. SD1->D1_FILIAL+DTOS(SD1->D1_DTDIGIT)== xFilial("SD1")+DTOS(MV_PAR01)
	If !Empty(LF1->LF1_NOTA)
		If AllTrim(SD1->D1_COD + SD1->D1_DOC) == AllTrim(MV_PAR02 + LF1->LF1_NOTA)
			@ Prow()+1,001	Psay STR0015 + LF1->LF1_NOTA  + " de " + DTOC(MV_PAR01)+ Space(4) + "| " + SD1->D1_LOCAL + Space(14) + "|"
			@ Prow(),060 	Psay SD1->D1_QUANT Picture "@E 999,999,999,999.999" + "|"
		Endif
	Endif
	If !Empty(LF1->LF1_NOTA02)
		If AllTrim(SD1->D1_COD + SD1->D1_DOC) == AllTrim(MV_PAR02 + LF1->LF1_NOTA02)
			@ Prow()+1,001	Psay STR0015 + LF1->LF1_NOTA02  + " de " + DTOC(MV_PAR01)+ Space(4) + "| " + SD1->D1_LOCAL + Space(14) + "|"
			@ Prow(),060 	Psay SD1->D1_QUANT Picture "@E 999,999,999,999.999" + "|"
		Endif
	Endif
	If !Empty(LF1->LF1_NOTA03)
		If AllTrim(SD1->D1_COD + SD1->D1_DOC) == AllTrim(MV_PAR02 + LF1->LF1_NOTA03)
			@ Prow()+1,001	Psay STR0015 + LF1->LF1_NOTA03  + " de " + DTOC(MV_PAR01)+ Space(4) + "| " + SD1->D1_LOCAL + Space(14) + "|"
			@ Prow(),060	Psay SD1->D1_QUANT Picture "@E 999,999,999,999.999" + "|"
		Endif
	Endif
	If !Empty(LF1->LF1_NOTA04)
		If AllTrim(SD1->D1_COD + SD1->D1_DOC) == AllTrim(MV_PAR02 + LF1->LF1_NOTA04)
			@ Prow()+1,001	Psay STR0015 + LF1->LF1_NOTA04  + " de " + DTOC(MV_PAR01)+ Space(4) + "| " + SD1->D1_LOCAL + Space(14) + "|"
			@ Prow(),060	Psay SD1->D1_QUANT Picture "@E 999,999,999,999.999" + "|"
		Endif
	Endif
	If !Empty(LF1->LF1_NOTA05)
		If AllTrim(SD1->D1_COD + SD1->D1_DOC) == AllTrim(MV_PAR02 + LF1->LF1_NOTA)
			@ Prow()+1,001	Psay STR0015 + LF1->LF1_NOTA05  + " de " + DTOC(MV_PAR01)+ Space(4) + "| " + SD1->D1_LOCAL + Space(14) + "|"
			@ Prow(),060	Psay SD1->D1_QUANT Picture "@E 999,999,999,999.999" + "|"
		Endif
	Endif
	SD1->(DbSkip())
End

If LF1->LF1_ENTRAD = 0
	@ Prow()+1,001 Psay STR0015 + Space(10) + " de " + Space(08) + "| " + Space(16) + "|" + Space(19) + "|" //"| Nota Fiscal Nr. "
Endif

@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001	Psay STR0016 //"|                                    [4.3] Total Recebido |"
@ Prow(),060 	Psay LF1->LF1_ENTRAD Picture "@E 999,999,999,999.999" + "|"
@ Prow()+1,001	Psay STR0017 //"|                   [4.4] Volume Disponivel (3.1) + (4.3) |"
@ Prow(),060 	Psay (LF1->LF1_ENTRAD +LF1->LF1_ABERT)  Picture "@E 999,999,999,999.999" + "|"
@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001	Psay STR0018 //"|              [5] Volume Vendido no Dia ( Em Litros )                        |"
@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001	Psay STR0019 //"|[5.1] TQ|[5.2] Bico|[5.3] + Fech.|[5.4] - Abert.|[5.5]-Afr.|[5.6]=Vendas Bico|"
@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"


SL2->(DbSetOrder(2))
If SL2->(DbSeek(xFilial("SL2") + MV_PAR02 + Dtos(MV_PAR01)))
	While !SL2->(Eof()) .AND. xFilial("SL2")+ MV_PAR02 + Dtos(MV_PAR01) == SL2->L2_FILIAL + SL2->L2_PRODUTO + Dtos(SL2->L2_EMISSAO)
		If SL2->L2_VENDIDO == "S"
			cLocal := SL2->L2_LOCAL
			cBico  := SL2->L2_BICO
			If SL2->L2_TES == GetMV("MV_TESAFER")
				nAferic := SL2->L2_QUANT
				nQuant  := 0
			Else
				nAferic := 0
				nQuant  := SL2->L2_QUANT
			Endif

			nPos := Ascan(aColsVen,{|x| x[1]+x[2] == SL2->L2_LOCAL + SL2->L2_BICO})

			If nPos > 0
				aColsVen[nPos,3] +=  nAferic
				aColsVen[nPos,4] +=  nQuant
			Else
				Aadd(aColsVen,{cLocal,cBico,nAferic,nQuant} )
			Endif
		Endif
		SL2->(DbSkip())
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao para Vaidar o Ponto de entrada para o  campo de observacao.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aObs := PclPontObs()

For nI := 1 To Len(aColsVen)
	@ Prow()+1,001 Psay "| " + aColsVen[nI][1] + "     | " + aColsVen[nI][2] + "       |"
	LK4->(DbSetOrder(1))
	If LK4->(DbSeek(xFilial("LK4")+Dtos(MV_PAR01)+aColsVen[nI][2]))
		@ Prow(),022 Psay LK4->LK4_ENCFEC Picture "@E 9,999,999,999" + "|"
		@ Prow(),037 Psay LK4->LK4_ENCANT Picture "@E 9,999,999,999" + "|"
	Endif
	@ Prow(),052 Psay aColsVen[nI][3] Picture "@E 9,999.999" + "|"
	@ Prow(),063 Psay aColsVen[nI][4] Picture "@E 9999,999,999.999" + "|"
Next nI

@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001	Psay STR0020 //"|[10] Valor das Vendas (R$)                 |[5.7] Vendas no Dia"
@ Prow(),065 	Psay LF1->LF1_VENDAS Picture "@E 99,999,999.999" + "|"

nPERGAN := (LF1->LF1_ESTFEC - LF1->LF1_ESTESC)  // Variavel que armazena: Valores de Perdas e Ganhos

@ Prow()+1,001 	Psay STR0021 //"|Vlr.Ven.Dia(5.7 X Prc.Bomba)"
@ Prow(),030 	Psay LF1->LF1_VLRITE Picture "@E 999,999,999.999" + "|"
@ Prow(),046 	Psay STR0022 //"[6]Est.Escrit.(4.4-5.7)"
@ Prow(),069 	Psay LF1->LF1_ESTESC Picture "@E 999999.999" + "|"
@ Prow()+1,001	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001 	Psay STR0023 //"|Vlr.Acumulado no Mes         "
@ Prow(),031 	Psay LF1->LF1_ACUMUL Picture "@E 99,999,999.999" + "|"
@ Prow(),046 	Psay STR0024 //"[7]Est.Fechamento"
@ Prow(),063 	Psay LF1->LF1_ESTFEC Picture "@E 999999999999.999" + "|"
@ Prow()+1,001 	Psay "|-------------------------------------------|---------------------------------|"
@ Prow()+1,001	Psay STR0025 //"|[11] Para Uso do Revendedor                |[8] - Perdas                     |"
@ Prow()+1,001 	Psay STR0026 //"|                                           |    + Ganhos (*)"
@ Prow(),063 	Psay nPERGAN Picture "@E 999999999999.999" + "|"
@ Prow()+1,001 	Psay "|-------------------------------------------|---------------------------------|"
@ Prow()+1,001 	Psay STR0027 //"|[13] Observacoes                           |[12]Destinado a Fiscalizacao     |"
@ Prow()+1,001 	Psay "|" + Space(43) + "|---------------------------------|"
@ Prow()+1,001 	Psay "|" + aObs[1]   + "|ANP "+ Space(29) + "|"
@ Prow()+1,001 	Psay "|" + aObs[2]   + "|" + Space(33)+ "|"
@ Prow()+1,001 	Psay "|" + aObs[3]   + "|" + Space(33)+ "|"
@ Prow()+1,001 	Psay "|" + aObs[4]   + "|---------------------------------|"
@ Prow()+1,001 	Psay "|" + aObs[5] + STR0028 //"|OUTROS ORGAOS FISCAIS            |"
@ Prow()+1,001 	Psay "|" + Space(43) + "|" + Space(33)+ "|"
@ Prow()+1,001 	Psay "|" + Space(43) + "|" + Space(33)+ "|"
@ Prow()+1,001 	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001 	Psay STR0029 //"|                          Conciliacao dos Estoques                           |"
@ Prow()+1,001 	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001 	Psay ""

For nI := 1 To Len(aColsEst)
	nColuna := aColsEst[nI][3]
	@ Prow(), nColuna Psay aColsEst[nI][1]
Next nI

@ Prow(), nColuna+11  	Psay "|"
@ Prow(),56 			Psay "|                     |"
@ Prow()+1,001 			Psay ""

For nI := 1 To Len(aColsEst)
	nColuna := aColsEst[nI][3]
	@ Prow(), nColuna   Psay "|"
	@ Prow(), nColuna+1 Psay aColsEst[nI][4] Picture "@E 999999.999"
Next nI

@ Prow(), nColuna+11  	Psay "|"
@ Prow(),56 			Psay STR0030      //"|     T O T A L       |"
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789
// |TQ-01     |TQ-01     |TQ-01     |TQ-01     |TQ-01     |     T O T A L        |
// |999999.999|999999.999|999999.999|999999.999|999999.999|[9.1] 999,999,999.999	|
@ Prow()+1,001 	Psay "|-------------------------------------------------------|                     |"
@ Prow()+1,001 	Psay "|[9] Fechamento|----------------------------------------|[9.1]"
@ Prow(),064 	Psay LF1->LF1_ESTFEC Picture "@E 999,999,999.999" + "|"
@ Prow()+1,001 	Psay STR0031 //"|     Fisico   |--------------------------------------------------------------|"
@ Prow()+1,001 	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,001 	Psay STR0032 //"|(*ATENCAO)-Se o resultado for negativo, pode estar havendo vazamento de      |"
@ Prow()+1,001 	Psay STR0033 //"|                       produto para o meio ambiente                          |"
@ Prow()+1,001 	Psay "|-----------------------------------------------------------------------------|"
@ Prow()+1,000 	Psay Chr(27)+Chr(15)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

DbSelectArea("LF1")
RetIndex("LF1")
DbSetOrder(1)

Return       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Vendas CRM         º Data ³  30/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao para validacao de um ponto de entrada para retornar º±±
±±º          ³ a descricao do campo de observacao para o Livro de LMC.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PclPontObs()
Local aRet := Array(5)
Local xRetorno
Local nX := 0

If FindFunction("U_PCLRLMC1")
	xRetorno := U_PCLRLMC1()
	If ValType(xRetorno) == "C"
		 For nX := 1 to 5
		 If Len(xRetorno) > 43
		 	aRet[nX] := SubStr(xRetorno, 1, 43)
		 	xRetorno := SubStr(xRetorno, 43, Len(xRetorno) )   
		 Else 
		 	aRet[nX] := Padr(xRetorno, 43 )  
		 	xRetorno := ""
		 EndIf 
		 Next nX 	   
	Else
		For nX := 1  To   5
			aRet[nX] := Space(43) 	
	   	Next nX
	EndIf
Else 
	For nX := 1  To   5
		aRet[nX] := Space(43) 	
   	Next nX	
EndIf		

Return(aRet)
