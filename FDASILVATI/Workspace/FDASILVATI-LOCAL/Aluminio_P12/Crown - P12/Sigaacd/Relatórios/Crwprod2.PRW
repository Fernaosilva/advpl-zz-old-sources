#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWPROD2 ³ Autor ³ Adriano Marion        ³ Data ³ 02/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Producao com Base nas Etiquetas e Movimentos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ewerton        ³02/07/02³ Conversão AP6.	        					  ³±±
±±³Katia          ³18/09/07³ Reestruturacao nos casos Retr Mes Ant.       ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CRWPROD2()

SetPrvt("CSTRING,WNREL,CDESC,TAMANHO,ARETURN,CPERG")
SetPrvt("NLASTKEY,NOMEPROG,M_PAG,NTIPO,LI,CABEC2")
SetPrvt("CABEC1,TITULO,ACAMPOS,ATAM,CARQT1,CARQT11")
SetPrvt("CARQT12,CCRWORDEM,NQTDETIQ,NRETRAB,NQTDHFI,NHFIDEV,NRETANT")
SetPrvt("NTOTETIQ,NTOTRET,NTOTHFI,NTOTANT,NTOTDEV,COBS,VEZ")
SetPrvt("CANT,CATU,CCRWSTR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Data de                              ³
//³ mv_par02             // Data ate                             ³
//³ mv_par03             // Turno de                             ³
//³ mv_par04             // Turno Ate                            ³
//³ mv_par05             // Linha de                             ³
//³ mv_par06             // linha Ate                            ³
//³ mv_par07             // Ordem -> Produto - OP                ³
//³ mv_par08             // Lista so totais -> Sim - Nao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SD3"
wnrel    := "CRWPROD"
cDesc    := "Este programa ira imprimir o Relatorio de Producao."
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1,.T.}
cPerg    := "CRWPRO    "
nLastKey := 0
nomeprog := "CRWPROD"
m_pag    := 1
nTipo    := 0
Li       := 61
cabec2   := "TM T L  Data      Hora   Seq.   Etiq.      OBS"

pergunte("CRWPRO",.F.)

titulo := "Relatorio de Producao"
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc,"","", .F. ,{},.T.,tamanho,,.F.)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

nTipo  := Iif(aReturn[4]==1,15,18)

li     := 80
m_pag  := 1

GeraTrab()
Relatorio()

roda(0,Space(10),"M")
set device to screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

DbCloseArea("TRB")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GeraTrab  ³ Autor ³ Adriano Marion        ³ Data ³ 02/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao complementar que cria arq. de trabalho do relatorio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraTrab()

aCampos := {}
aTam    := {}

aTam := TamSX3("D3_TM")
AADD(aCampos,{ "TM"     , "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_COD")
AADD(aCampos,{ "COD"   , "C", aTam[1], aTam[2] })
AADD(aCampos,{ "EMISSAO"  , "D",      08,      00 })
aTam := TamSX3("D3_ETIQ")
AADD(aCampos,{ "ETIQ"  , "C", aTam[1], aTam[2] })
aTam := TamSX3("B1_DESC")
AADD(aCampos,{ "DESC", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_CTURNO")
AADD(aCampos,{ "CTURNO", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_CLINHA")
AADD(aCampos,{ "CLINHA", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_UM")
AADD(aCampos,{ "UM", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_QUANT")
AADD(aCampos,{ "QUANT", "N", aTam[1], aTam[2] })
aTam := TamSX3("D3_NUMSEQ")
AADD(aCampos,{ "NUMSEQ", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_HORA")
AADD(aCampos,{ "HORA", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_CRWSEQ")
AADD(aCampos,{ "CRWSEQ", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_OP")
AADD(aCampos,{ "OP", "C", aTam[1], aTam[2] })
aTam := TamSX3("D3_DOC")
AADD(aCampos,{ "DOC", "C", aTam[1], aTam[2] })

cArqt1  := CriaTrab(Nil, .f.)
cArqt11 := cArqt1
cArqt12 := cArqt1

dbCreate(cArqt1,aCampos)
Use &cArqt1 ALIAS TRB NEW

If mv_par07 == 1
	Index On COD + TM + Dtos(EMISSAO) TO &cArqt12
	cCRWOrdem := "Produto "
ElseIf mv_par07 == 2
	Index On OP  + TM + Dtos(EMISSAO) TO &cArqt12
	cCRWOrdem := "OP      "
Endif

dbSelectArea("SD3")
dbSetOrder(6)
DbSeek(xFilial("SD3") + DTOS(mv_par01),.T.)

_cFilial := SD3->D3_FILIAL
Do While !Eof() .AND. SD3->D3_FILIAL = _cFilial
	
	If SD3->D3_EMISSAO < mv_par01
		dbSelectArea("SD3")
		DbSkip()
		Loop
	Endif
	
	If SD3->D3_EMISSAO > mv_par02
		Exit
	Endif
	
	If SD3->D3_ESTORNO == "S"
		dbSelectArea("SD3")
		DbSkip()
		Loop
	Endif
	
	If mv_par13 == 2
		If SD3->D3_TM <> "001" .and. SD3->D3_TM <> "004"
			dbSelectArea("SD3")
			DbSkip()
			Loop
		Endif
	Else
		If SD3->D3_TM <> "012"
			dbSelectArea("SD3")
			DbSkip()
			Loop
		Endif
	EndIf
	
	If SD3->D3_CLINHA < mv_par05 .or. SD3->D3_CLINHA > mv_par06
		dbSelectArea("SD3")
		DbSkip()
		Loop
	Endif
	
	If SD3->D3_ETIQ < mv_par09 .or. SD3->D3_ETIQ > mv_par10
		dbSelectArea("SD3")
		DbSkip()
		Loop
	Endif
	
	If SD3->D3_COD < mv_par11 .or. SD3->D3_COD > mv_par12
		dbSelectArea("SD3")
		DbSkip()
		Loop
	Endif
	
	If SD3->D3_CTURNO < mv_par03 .or. SD3->D3_CTURNO > mv_par04
		dbSelectArea("SD3")
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("SB1")
	DbSeek(xFilial("SB1") + SD3->D3_COD)
	
	DbSelectArea("TRB")
	If Reclock("TRB",.t.)
		TRB->TM      := SD3->D3_TM
		TRB->COD     := SD3->D3_COD
		TRB->EMISSAO := SD3->D3_EMISSAO
		TRB->ETIQ    := SD3->D3_ETIQ
		TRB->DESC    := SB1->B1_DESC
		TRB->CTURNO  := SD3->D3_CTURNO
		TRB->CLINHA  := SD3->D3_CLINHA
		TRB->UM      := SD3->D3_UM
		TRB->QUANT   := SD3->D3_QUANT
		TRB->NUMSEQ  := SD3->D3_NUMSEQ
		TRB->HORA    := SD3->D3_HORA
		TRB->CRWSEQ  := SD3->D3_CRWSEQ
		TRB->OP      := SD3->D3_OP
		TRB->DOC     := SD3->D3_DOC
		MsUnlock()
	Endif
	
	dbSelectArea("SD3")
	DbSkip()
	
Enddo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Relatorio ³ Autor ³ Felipe                ³ Data ³ 01/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Calcula os valores para impressao do relatorio             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³02062006³Atualiza variavel de quantidade devolvida do HFI ³±±
±±³			   ³		³no caso de ser uma etiqueta TM 004               ³±±
±±³Felipe      ³21072006³Implementado contador de etiquetas para cada tipo³±±
±±³			   ³		³de caso. Substitui a divisao por 8.169			  ³±±
±±³Luiz Cesar  ³09052007³Correcao calculo do retrabalho                   ³±±
±±³Luiz Cesar  ³10052007³Ajuste no retrabalho mes anterior                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Relatorio()

nQtdEtiq := 0
nRetrab  := 0
nQtdHFI  := 0
nRetant  := 0
nHFIDev  := 0
nTotEtiq := 0
nTotRet  := 0
nTotHFI  := 0
nTotDev  := 0
nTotant  := 0
cOBS     := ""
Vez      := 1
_nQEtBoP  := 0
_nQEtBoG  := 0
_nQEtHFI  := 0
_nQEtHFIG := 0
_nQEtRet  := 0
_nQEtRetG := 0
_nQEtERet := 0
_nQEtERetG:= 0
_nQEtDev  := 0
_nQEtDevG := 0
_nQEtAnt  := 0
_nQEtAntG := 0

DbSelectArea("TRB")
DbGoTop()
While !Eof()
	
	If Li > 60
		titulo := "Relatorio de Producao - Ordem " + cCRWOrdem
		cabec2   := "TM T L  Data      Hora   Seq.   Etiq.  Documento          OBS"
		cabec1   := "Periodo.: " + DTOC(mv_par01) + " a " + DTOC(mv_par02)
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	If Vez == 1
		Li := Li + 2

		If mv_par07 == 1
			cAnt := TRB->COD
		ElseIf mv_par07 == 2
			cAnt := TRB->OP
		EndIf

		Vez := 2
		@Li,001 PSAY cCRWOrdem + ".: "
		@Li,012 PSAY cAnt
		@Li,028 PSAY SUBSTR(TRB->DESC,1,40)
		Li := Li + 2
	Endif
	
	If mv_par07 == 1
		cAtu := TRB->COD
	ElseIf mv_par07 == 2
		cAtu := TRB->OP
	EndIf
	
	If cAnt == cAtu
		
		If TRB->TM == "001"
			
			DbSelectArea("PA2")
			dbOrderNickName("PA2CODETI")
			If DbSeek(xFilial("PA2") + TRB->ETIQ)
				cOBS := "Etiqueta em HFI"
				nQtdHFI := nQtdHFI + TRB->QUANT

				DbSelectArea("CB0")
				DbSetOrder(1)
				If DbSeek(xFilial("CB0") + TRB->ETIQ)
					If CB0->CB0_CCAREA == " "
						cOBS := cOBS +  " / Devolvida Estoque"
						nHFIDev := nHFIDev + TRB->QUANT
						_nQEtDev  += 1
						_nQEtDevG += 1
					ElseIf CB0->CB0_CCAREA == "S"
						cOBS := cOBS +  " / Sucata"
					ElseIf CB0->CB0_CCAREA == "R"
						cOBS := cOBS +  " / Retrabalho"
						_nQEtERet  += 1
						_nQEtERetG += 1
					ElseIf CB0->CB0_CCAREA == "H"
						_nQEtHfi  += 1
						_nQEtHfiG +=1
					EndIf
				Endif
			Else
				cOBS := ""
				_nQEtBoP += 1
				_nQEtBoG += 1
			Endif
			
			If mv_par08 == 2
				@Li,001 PSAY TRB->TM
				@Li,005 PSAY TRB->CTURNO
				@Li,007 PSAY TRB->CLINHA
				@Li,009 PSAY TRB->EMISSAO
				@Li,018 PSAY TRB->HORA
				@Li,027 PSAY TRB->CRWSEQ
				@Li,033 PSAY TRB->ETIQ
				@Li,040 PSAY TRB->DOC
				@Li,047 PSAY cOBS
				Li := Li + 1
			Endif
			
			nQtdEtiq := nQtdEtiq + TRB->QUANT
			
		ElseIf TRB->TM == "004"
			
			DbSelectArea("PA2")
			dbOrderNickName("PA2CODETI")
			If DbSeek(xFilial("PA2") + TRB->ETIQ)
				cOBS := "Etiqueta em HFI"
				nQtdHFI := nQtdHFI + TRB->QUANT
				DbSelectArea("CB0")
				DbSetOrder(1)
				If DbSeek(xFilial("CB0") + TRB->ETIQ)
					If CB0->CB0_CCAREA == " "
						cOBS := cOBS +  " / Devolvida Estoque"
						nHFIDev := nHFIDev + TRB->QUANT
						_nQEtDev  += 1
						_nQEtDevG += 1
					ElseIf CB0->CB0_CCAREA == "S"
						cOBS := cOBS +  " / Sucata"
					ElseIf CB0->CB0_CCAREA == "R"
						cOBS := cOBS +  " / Retrabalho"
						_nQEtERet  += 1
						_nQEtERetG += 1
					ElseIf CB0->CB0_CCAREA == "H"
						_nQEtHfi  += 1
						_nQEtHfiG += 1
					Endif
				Endif
			Else
				cOBS := ""
			Endif
			
			cMesAnoS := Alltrim(Str(Year(TRB->EMISSAO))) + Alltrim(Str(Month(TRB->EMISSAO)))

			DbSelectArea("PA1")
			DbOrderNickName("PA1CODETI")
			DbGoTop()
			If DbSeek(xFilial("PA1") + ALLTRIM(TRB->ETIQ) + "    S")
				cCRWOp := PA1->PA1_OP

				DbSelectArea("PA1")
				DbOrderNickName("PA1OP")
				DbGoTop()
				DbSeek(xFilial("PA1") + cCRWOp)
				Do While PA1->PA1_OP == cCRWOp .and. PA1->PA1_TIPO == "E" .and. !eof()

					DbSelectArea("SD3")
					DbOrderNickName("D3ETIQ")
					DbSeek(xFilial("SD3") + Alltrim(PA1->PA1_CODETI))
					cMesAnoE := Alltrim(Str(Year(SD3->D3_EMISSAO))) + Alltrim(Str(Month(SD3->D3_EMISSAO)))
					
					DbSelectArea("PA2")
					dbOrderNickName("PA2CODETI")
					cMesAHFI := ctod("  /  /  ")
					If DbSeek(xFilial("PA2") + Alltrim(PA1->PA1_CODETI))
						cMesAHFI := Alltrim(Str(Year(PA2->PA2_DTENT))) + Alltrim(Str(Month(PA2->PA2_DTENT)))
					Endif

					If cMesAnoS > cMesAnoE .and. cMesAnoE <> cMesAHFI
						cOBS := "Retrabalho mes anterior - Etiqueta de Entrada - " + Alltrim(PA2->PA2_CODETI)
						nRetant := nRetant + TRB->QUANT
						_nQEtAnt  += 1
						_nQEtAntG += 1
						Exit
					ElseIf cMesAnoS > cMesAnoE .and. cMesAnoE = cMesAHFI
						cOBS := "Retrabalho"
						Exit
					Endif
					DbSelectArea("PA1")
					DbOrderNickName("PA1OP")
					DbSkip()

				Enddo
			Endif
			
			If mv_par08 == 2
				@Li,001 PSAY TRB->TM
				@Li,005 PSAY TRB->CTURNO
				@Li,007 PSAY TRB->CLINHA
				@Li,009 PSAY TRB->EMISSAO
				@Li,018 PSAY TRB->HORA
				@Li,027 PSAY TRB->CRWSEQ
				@Li,033 PSAY TRB->ETIQ
				@Li,040 PSAY TRB->DOC
				@Li,047 PSAY cOBS
				Li := Li + 1
			Endif
			
			If substr(cObs,1,23)<> "Retrabalho mes anterior"
				nRetrab := nRetrab + TRB->QUANT
				_nQEtRet  += 1
				_nQEtRetG += 1
			Endif
			
		ElseIf TRB->TM == "012"
			
			If mv_par08 == 2
				@Li,001 PSAY TRB->TM
				@Li,005 PSAY TRB->CTURNO
				@Li,007 PSAY TRB->CLINHA
				@Li,009 PSAY TRB->EMISSAO
				@Li,018 PSAY TRB->HORA
				@Li,027 PSAY TRB->CRWSEQ
				@Li,033 PSAY TRB->ETIQ
				@Li,040 PSAY TRB->DOC
				@Li,050 PSAY "PESO:"
				@Li,056 PSAY TRB->QUANT
				Li := Li + 1
			Endif
			
			nQtdEtiq := nQtdEtiq + TRB->QUANT
			
		Endif
		
		DbSelectArea("TRB")
		DbSkip()
		
	Else
		
		TotProd()
		Vez := 1
		Loop
		
	Endif
	
Enddo

TotProd()

If Li > 58
	titulo := "Relatorio de Producao - Ordem " + cCRWOrdem
	cabec2   := "TM T L  Data      Hora   Seq.   Etiq.  Documento          OBS"
	cabec1   := "Periodo.: " + DTOC(mv_par01) + " a " + DTOC(mv_par02)
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
Endif

If mv_par13 == 2
	Li := Li + 2
	@Li,001 PSAY "Total Producao Geral            -> "
	@Li,041 PSAY nTotEtiq Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtBoG+_nQEtHfiG+_nQEtDevG+_nQEtERetG) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY "Total HFI Geral                 -> "
	@Li,041 PSAY nTotHFI  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtHfiG+_nQEtDevG+_nQEtERetG) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY "Total HFI Devol. Geral          -> "
	@Li,041 PSAY nTotDev  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY _nQEtDevG Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY "Total Prod. Boa Geral           -> "
	@Li,041 PSAY (nTotEtiq-nTotHFI+nTotDev)  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtBoG+_nQEtDevG) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY "Total Retrabalho Geral          -> "
	@Li,041 PSAY nTotRet  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY _nQEtRetG Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY "Total Retrabalho Anterior Geral -> "
	@Li,041 PSAY nTotAnt  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY  _nQEtAntG Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY "Total Latas Boas Geral          -> "
	@Li,041 PSAY (nTotEtiq-nTotHFI+nTotDev+nTotRet+nTotAnt)  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtBoG+_nQEtDevG+_nQEtRetG+_nQEtAntG) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
Else
	Li := Li + 2
	@Li,001 PSAY Replicate("-",80)
	Li := Li + 1
	cCRWStr := "Total Producao            " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY nQtdEtiq Picture "@e 999,999,999.999"
	@Li,057 PSAY "KG"
	Li := Li + 1
	@Li,001 PSAY Replicate("-",80)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Relatorio ³ Autor ³ Felipe                ³ Data ³ 01/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera Totais para Relatorio                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			   ³		³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TotProd()

If mv_par13 == 2
	Li := Li + 2
	cCRWStr := "Total Producao            " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY nQtdEtiq Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtBoP+_nQEtHfi+_nQEtDev+_nQEtERet) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "Total HFI                 " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY nQtdHFI  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtHfi+_nQEtDev+_nQEtERet) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "Total HFI Devol.          " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY nHFIDev  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY _nQEtDev Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "Total Prod. Boa           " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY (nQtdEtiq-nQtdHFI+nHFIDev)  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtBoP+_nQEtDev) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "Total Retrabalho          " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY nRetrab  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY _nQEtRet Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "Total Retrabalho Anterior " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY nRetant  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY _nQEtAnt Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "Total Latas Boas          " + cCRWOrdem + " -> "
	@Li,001 PSAY cCRWStr
	@Li,041 PSAY (nQtdEtiq-nQtdHFI+nHFIDev+nRetrab+nRetant)  Picture "@e 999,999,999.999"
	@Li,057 PSAY "Mi Latas / "
	@Li,069 PSAY (_nQEtBoP+_nQEtDev+_nQEtRet+_nQEtAnt) Picture "@e 999,999,999.999"
	@Li,085 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY Replicate("-",80)
	
	nTotEtiq := nTotEtiq + nQtdEtiq
	nTotHFI  := nTotHFI  + nQtdHFI
	nTotDev  := nTotDev  + nHFIDev
	nTotRet  := nTotRet  + nRetrab
	nTotAnt  := nTotAnt  + nRetant
	nQtdEtiq := 0
	nQtdHFI  := 0
	nHFIDev  := 0
	nRetrab  := 0
	nRetant  := 0
	_nQEtBoP := 0
	_nQEtHFI := 0
	_nQEtRet := 0
	_nQEtERet:= 0
	_nQEtDev := 0
	_nQEtAnt := 0
EndIf

Return