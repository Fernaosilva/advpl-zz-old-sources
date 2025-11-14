#include "KEXR650.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR650	³ Autor ³ Mauricio Canalle      ³ Data ³ 24.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de envelopes de conveniados com nota             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 							              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function KEXR650()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cDesc1      := STR0001   // "Este programa emitira o relatorio de envelopes
Private cDesc2      := IIF(cPaisLoc=="SAL",STR0023,STR0002)   // "de conveniados
Private aCampos     := {}
Private cDesc3      := ""
Private aRegs       := {}
Private M_PAG     := 1
Private cTamanho  := "M"
Private cString   := "SD2"
Private cTitulo   := IIF(cPaisLoc=="SAL",STR0024,STR0003)  //   Envelopes de conveniados
Private cPerg     := "KEX650"
Private cWnrel    := "KEXR650"
Private nLastKey  := 0
Private aOrdem    := {STR0006}
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0
Private cNomeArq := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0007,STR0007,STR0007,"MV_CH1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"02",STR0008,STR0008,STR0008,"MV_CH2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0009,STR0009,STR0009,"MV_CH3","C",06,0,0,"G","(mv_par03>=mv_par01)","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04",STR0010,STR0010,STR0010,"MV_CH4","C",02,0,0,"G","(mv_par04>=mv_par02)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR0011,STR0011,STR0011,"MV_CH5","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06",STR0012,STR0012,STR0012,"MV_CH6","D",08,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07",STR0013,STR0013,STR0013,"Mv_CH7","N",01,0,0,"C","","mv_par07",STR0014,STR0014,STR0014,"","",STR0015,STR0015,STR0015,"","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEX650")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEX650",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01  //	De Cliente          ³
//³ mv_par02  //	De Loja             ³
//³ mv_par03  //	A Cliente           ³
//³ mv_par04  //	A Loja              ³
//³ mv_par05  //	De Data             ³
//³ mv_par06  //	A Data              ³
//³ mv_par07  //	Imprime Valores S/N ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

nTipo := IF( aReturn[4]==1,15,18)

//CRIACAO DE AREA DE TRABALHO
aTam:=TamSX3("D2_DOC")
AADD(aCampos,{"DOC" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_SERIE")
AADD(aCampos,{"SERIE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_CLIENTE")
AADD(aCampos,{"CLIENTE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_LOJA")
AADD(aCampos,{"LOJA" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_ENVELO")
AADD(aCampos,{"ENVELOPE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_TOTAL")
AADD(aCampos,{"TOTAL" ,"N",aTam[1],aTam[2]})

cNomeArq := CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. )

DbSelectArea("TRB")
cIndex	:= CriaTrab(NIL,.F.)
cConTRB   := "CLIENTE+LOJA+ENVELOPE+DOC+SERIE"
IndRegua("TRB",cIndex,cConTRB,,,STR0016)

Processa({|| GeraTmp()},STR0017,STR0018,.F.)

DbSelectArea("TRB")
DbCloseArea()
Ferase(cNomeArq)
Ferase(cIndex+OrdBagExt())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GeraTmp  ³ Autor ³ Mauricio Canalle      ³ Data ³ 24.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os dados do relatorio no arq. temnporario            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTmp()

SA1->( DbSetOrder(1) )

DbSelectArea("SE1")
SE1->( DbSetOrder(7) )
SE1->( DbSeek( xFilial("SE1") + dtos(MV_PAR05), .T. ))

ProcRegua(RecCount())

While !SE1->(Eof()) .and. SE1->E1_FILIAL == xFilial("SE1") .and.;
	SE1->E1_VENCREA >= Mv_par05 .and. SE1->E1_VENCREA <= Mv_par06
	
	IncProc()
	
	DbSelectArea("SD2")
	DbSetOrder(3)
	DbSeek( xFilial("SD2") + SE1->E1_NUM + SE1->E1_PREFIXO )
	
	While !SD2->(Eof()) .and. SD2->D2_DOC == SE1->E1_NUM .and. SD2->D2_SERIE == SE1->E1_PREFIXO .and.;
		SD2->D2_FILIAL == xFilial("SD2")
		
		If SD2->D2_CLIENTE >= MV_PAR01 .and. SD2->D2_CLIENTE <= MV_PAR03 .and.; // filtra cliente/loja
			SD2->D2_LOJA >= MV_PAR02 .and. SD2->D2_LOJA <= MV_PAR04 .and.;
			!Empty(SD2->D2_ENVELO) .and. ValidCli()  // filtra se eh envelope e cliente convenio			
			
			DbSelectArea("TRB")
			IF DbSeek(SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_ENVELO + SD2->D2_DOC + SD2->D2_SERIE)
				Reclock("TRB",.F.)
				TRB->TOTAL    += SD2->D2_TOTAL
			Else
				Reclock("TRB",.T.)
				
				TRB->DOC      := SD2->D2_DOC
				TRB->SERIE    := SD2->D2_SERIE
				TRB->CLIENTE  := SD2->D2_CLIENTE
				TRB->LOJA     := SD2->D2_LOJA
				TRB->ENVELOPE := SD2->D2_ENVELO
				TRB->TOTAL    := SD2->D2_TOTAL
			Endif
			
			TRB->(MSUnlock())
		Endif
		
		SD2->(DbSkip())
	End
	
	DbSelectArea("SE1")
	SE1->(DbSkip())
End

RptStatus({|lEnd| LJK650Imp(cTamanho)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK650IMP³ Autor ³ Mauricio Canalle      ³ Data ³ 24.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK650Imp(cTamanho)

Private aImpostos := {}
Private cCabec1      := STR0019
Private cCabec2      := ""
Private cnomeprog    := "KEXR650"
Private cNomeArq     := ""
Private cChavD2      := ""
Private cIndD2       := ""
Private cNota        := ""
Private cSerie       := ""
Private dEmissao     := ctod("")
Private nTotal       := 0
Private cCliente     := ""
Private cLoja        := ""
Private nValImp      := 0
Private nGeral       := 0
Private nGerImp      := 0
Private li           := 80
Private nOpc         := 0
Private cNome        := ""
Private nTamNome     := (Len(PA1->PA1_DESC1)+Len(PA1->PA1_DESC2))+1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para SD2 para criacao da Area TRB  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TRB")
SetRegua(RecCount())
DbgoTop()

While !TRB->(EOF())
	IncRegua()
	
	IF lEnd
		@PROW()+1,001 PSAY STR0022 // "Operacao Cancelada pelo Operador"
		Return
	EndIf
	
	IF li >= 55
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,15)
		li := PROW() + 1
	Endif
	
	IF cCliente <> TRB->CLIENTE+TRB->LOJA
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+TRB->CLIENTE+TRB->LOJA)
		DbSelectArea("TRB")
		
		@ Li,000 Psay STR0020+TRB->CLIENTE+"/"+TRB->LOJA+"  "+SA1->A1_NOME
		Li++
		@ Li,000 Psay Replicate("-",132)
		Li++
		cCliente := TRB->CLIENTE+TRB->LOJA
	Endif
	
	DbSelectArea("PA1")
	DbSetOrder(1)
	DbSeek(xFilial("PA1")+TRB->ENVELOPE+TRB->CLIENTE+TRB->LOJA)
	DbSelectArea("TRB")
	
	cNome := Alltrim(PA1->PA1_DESC1)+" "+Alltrim(PA1->PA1_DESC2)
	
	If Empty(cNome)
		cNome := PA1->PA1_NOMCLI
	Endif
	
	@ Li,000      Psay TRB->ENVELOPE
	@ Li,Pcol()+2 Psay TRB->DOC
	@ Li,Pcol()+1 Psay TRB->SERIE
	@ Li,Pcol()+2 Psay cNome+Space(nTamNome-Len(cNome))
	
	If Mv_Par07 == 1  // Imprime com valores
		@ Li,Pcol()+1 Psay TRB->TOTAL picture PESQPICT("SD2","D2_TOTAL")
		nTotal += TRB->TOTAL
	Endif
	
	Li++
	
	TRB->(DbSkip())
	
	IF cCliente <> TRB->CLIENTE+TRB->LOJA
		Li++
		
		If nTotal > 0
			@ Li, 000 Psay STR0021
			@ Li, 106 Psay nTotal picture PESQPICT("SD2","D2_TOTAL")
		Endif
		
		Li++
		nTotal := 0
		Li := 60  // Quebra pagina por cliente
		
		Roda(0,"",cTamanho)
	Endif
	
End

set device to screen

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidCli  ºAutor  ³Mauricio Canalle    º Data ³  07/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o cliente existe e se eh cliente convenio        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidCli()
Local lRet := .T.
Local aArea := GetArea()

If SA1->( DbSeek( xFilial("SA1") + SD2->D2_CLIENTE + SD2->D2_LOJA ))
	If SA1->A1_CONVENI <> "S"  // cliente nao eh convenio
		lRet := .F.
	Endif          
Else	           
	lRet := .F.  // nao achou o cliente
Endif
RestArea(aArea)

Return lRet