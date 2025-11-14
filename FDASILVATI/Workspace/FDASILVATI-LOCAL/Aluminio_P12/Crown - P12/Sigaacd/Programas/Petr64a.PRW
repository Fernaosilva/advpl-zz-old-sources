#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR64A  ³ Autor ³ Nilza                 ³ Data ³ 14.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta a situacao da etiqueta. Chamado pelo PETR64.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaEST                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nilza       ³22.07.99³      ³Incluido na consulta o nome do cliente.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Petr64a()

SetPrvt("CPALLET,NQUANT,NPESOB,NPESOL,NCAIXA,CSITUACAO")

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+SD3->D3_COD)
dbSelectArea("SF5")
dbSeek(xFilial("SF5")+SD3->D3_TM)
dbSelectArea("SF2")
dbSetOrder(1)
dbSeek(xFilial("SF2")+Substr(SD3->D3_NF_IT,1,9))
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
dbSelectArea("SD3")

If cEmpresa == 'CTP' .and. !Empty(D3_PALLET)
	dbSelectArea("SD3")
	dbSetOrder(10)
	cPallet := D3_PALLET
	dbSeek(xFilial("SD3")+cPallet)

	nQuant  := 0
	nPesob  := 0
	nPesol  := 0
	nCaixa  := 0

	While cPallet == SD3->D3_PALLET
		nCaixa := nCaixa + 1
		nQuant := nQuant + SD3->D3_QUANT
		nPesol := nPesol + SD3->D3_PESOL
		nPesob := nPesob + SD3->D3_PESOB
		dbSkip()
	End

	dbSkip(-1)
Endif

If cEmpresa == 'CTP' .and. Empty(D3_PALLET)
	nCaixa := 1
	nQuant := SD3->D3_QUANT
	nPesol := SD3->D3_PESOL
	nPesob := SD3->D3_PESOB
Endif

@ 000,000 TO 320,320 DIALOG oDlg1 TITLE ""
@ 012,010 SAY "Numero: " + If(cEmpresa=='CTP'.and. !Empty(SD3->D3_PALLET),SD3->D3_PALLET,SD3->D3_ETIQ)
@ 022,30 Say "OP: " + Left(SD3->D3_OP,6)
@ 032,45 Say "Emissao: " + Transform(SD3->D3_EMISSAO,"@B")
@ 042,30 Say "Hora: " + SD3->D3_HORA
@ 052,45 Say "Turma: " + SD3->D3_TURMA
@ 072,08 Say "T.M.: " + SD3->D3_TM+" - "+SF5->F5_TEXTO
@ 082,45 Say "Maquina: " + SD3->D3_MAQUINA
@ 092,08 Say "Produto: " + AllTrim(SD3->D3_COD) + " - "+ SB1->B1_DESC

If SD3->D3_EMBARCA == 'S'
	cSituacao := "Embarcada"
ElseIf SD3->D3_ESTORNO == 'S'
	cSituacao := "Estornada"
ElseIf SD3->D3_OKETQ == 'N'
	cSituacao := "Nao foi impressa corretamente"
ElseIf Empty(SD3->D3_PALLET) .and. cEmpresa=='CTP'
	cSituacao := "Nao palletizada"
Else
	cSituacao := "Apta a faturar"
Endif

@ 102,08 Say "Situacao: " + cSituacao
@ 112,35 Say "Local: " + SD3->D3_LOCAL
@ 122,52 Say "Loc.Fat: " + SD3->D3_LOCFAT

If cEmpresa == 'CTP'
	SetColor("n/w,,,")
	@ 13,42 Say "N.Caixas : " + nCaixa  Picture "999"
	@ 14,42 Say "Quant.: " + nQuant  Picture "@E 99,999,999.99"
	@ 15,42 Say "P.Liquid.: " + nPesoL  Picture "@E 99,999,999.99"
	@ 16,42 Say "P.Bruto: " + nPesoB  Picture "@E 99,999,999.99"
Endif

If !Empty(SD3->D3_EMBARCA)
	@ 14,08 Say If(Left(SD3->D3_NF_IT,2)=='RE',"Requisicao : ","Nota Fiscal: ") + If(Left(SD3->D3_NF_IT,2)=='RE',SD3->D3_NF_IT,Left(SD3->D3_NF_IT,9)+"/"+Right(SD3->D3_NF_IT,2))
	@ 15,08 Say "Data Saida: " + Transf(SD3->D3_DTSAIDA,"@B")
	@ 16,08 Say "Cliente: " + SA1->A1_NREDUZ
Endif

@ 042,100 BUTTON "_Sair" SIZE 50,15 ACTION Close(oDlg1)

ACTIVATE DIALOG oDlg1 CENTER

Return