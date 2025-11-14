#include "rwmake.ch"
#include "KEXR760.ch"
#include "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR760	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 22.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite relatorio dos envelopes que foram gerados mas que    ³±±
±±³          ³ na foram utilizados.										           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak Express                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao | 18/09/02 - Marcelo L. Hruschka                             ³±±
±±³          | Busca de envelopes pelo cliente, melhorando a performance  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR760()

Local cCliente,cEnvel1,cEnvel2

Private ctitulo  := STR0066		//"Envelopes nao utilizados"
Private cDesc1   := STR0067		//"Este relatorio emite os envelopes que foram gerados"
Private cDesc2   := STR0068		//"mas que nao foram utilizados."
Private cDesc3   := ""
Private aReturn  := {STR0004, 1,STR0005, 2, 2, 1, "", 1}
Private nomeprog := "KEXR760"
Private cPerg    := "KER760"
Private nLastKey := 0
Private lContinua:= .T.
Private lEnd     := .F.
Private m_pag    := 1
Private cwnrel   := "KEXR760"
Private li       := 70
Private limite   := 240
Private aOrdem   := {}
Private cTamanho := "G"
Private cString := "PC3"
Private cPict  := Iif(cPaisLoc == "BRA","@E 9999,999.99","@E 99999999.99")
Private cPict2 := Iif(cPaisLoc == "BRA","@E 99,999.99"  ,"@E 999999.99")
Private dDatPrec := Ctod("  /  /  ")

//Para utiliza esta rotina e necessario que os campos PC3_DATTRO, PC3_ENVTRO, PC3_CLITRO, PC3_LOJTRO e PC3_RESTRO
If Len(TamSX3("PC3_DATTRO")) == 0 .Or. Len(TamSX3("PC3_ENVTRO")) == 0 .Or. Len(TamSX3("PC3_CLITRO")) == 0 .Or. ;
	Len(TamSX3("PC3_LOJTRO")) == 0 .Or. Len(TamSX3("PC3_RESTRO")) == 0
	Return
EndIf

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+
CriaPerg()

Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,, ,cTamanho, , )

If nLastKey == 27
	Return
Endif

//+--------------------------------------------------------------+
//| Verifica Posicao do Formulario na Impressora                 |
//+--------------------------------------------------------------+
SetDefault(aReturn,cString)

If nLastKey == 27
	Return(Nil)
Endif

Processa({|| RodaRel()})

Return(Nil)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | RODAREL  |Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Relatorio de envelopes                                     |
+----------+------------------------------------------------------------|
|Funcao    | Selecionar o relatorio e direcionar a impressao            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION RodaRel()

Local aTrabStru

Local cVendFat := ""
Local cStatus  := ""
Local cGuia    := ""
Local cNota    := ""
Local cLocEnv  := ""
Local cDesEnv  := ""
Local nValor 	 := 0
Local nPrecif  := 0
Local nRegAnt
Local lPedido := .F.
Local _cQuery := ""

Private cNomArq, cNomInd
Private cCabec1, cCabec2
Private nUtil := 0,nNaoUtil := 0,nGerados := 0,nTrocados := 0

// Monta estrutura do arquivo temporario para transacao

aTamNota := TamSx3("D2_DOC")
aTamGuia := TamSx3("PA4_GUIA")

//Verifica se o cliente utiliza digito verificador
If UsaDv(mv_par01,mv_par02)
	cCliente := Right(mv_par01,4)
	cEnvel1  := KInverte(Right(StrZero(Val(SubStr(mv_par03,1,9)),9),5))
	cEnvel2  := KInverte(Right(StrZero(Val(SubStr(mv_par04,1,9)),9),5))
	mv_par03 := Alltrim(mv_par03) + KMod11(cCliente+cEnvel1,2,6)
	mv_par04 := Alltrim(mv_par04) + KMod11(cCliente+cEnvel2,2,6)
EndIf

mv_par03 := StrZero(Val(mv_par03),10)
mv_par04 := StrZero(Val(mv_par04),10)

If Val(mv_par04) == 0
	mv_par04 := "ZZZZZZZZZZ"
EndIf

#IFDEF TOP
	IncProc(STR0078)  //"Aguarde... Enviando consulta ao banco de dados..."
	
	_cQuery := "SELECT PC3.PC3_FILIAL AS FILIAL, PC3.PC3_CODCLI AS CLIENTE, PC3.PC3_LOJA AS LOJA,"
	_cQuery += "       PC3.PC3_ENVELO AS ENVELOPE, SA1.A1_NOME AS NOMECLI, PA1.PA1_TELCLI AS TELCLI,"
	_cQuery += "       PA4.PA4_GUIA AS GUIA, PA1.PA1_FLGSTA AS FLGSTA, PA1.PA1_DTAPRE AS DATPRE,PA1.PA1_DTAINC AS DTAINC,"
	_cQuery += "       PA1.PA1_DTPREC AS DATPREC, SD2.D2_EMISSAO AS DATFAT, PA1.PA1_VEND AS VENDEDOR,"
	_cQuery += "       SD2.D2_VEND1 AS VENDFAT, SD2.D2_DOC AS NOTA, PA1.PA1_SINAL AS SINAL, PA1.PA1_CODMOT AS CODMOT,"
	_cQuery += "       (SELECT SUM(PA2.PA2_VRUNIT * PA2.PA2_QUANT) FROM " + RetSqlName("PA2") + " PA2"
	_cQuery += "          WHERE PA2.PA2_FILIAL = PA1.PA1_FILIAL AND"
	_cQuery += "                PA2.PA2_ENVELO = PA1.PA1_ENVELO AND"
	_cQuery += "                PA2.PA2_CLIENT = PA1.PA1_CODCLI AND"
	_cQuery += "                PA2.PA2_LOJA   = PA1.PA1_LOJA   AND"
	_cQuery += "                PA2.D_E_L_E_T_ <> '*') AS PRECIFIC,"
	_cQuery += "       (SELECT SUM(SD2.D2_TOTAL) FROM " + RetSqlName("SD2") + " SD2"
	_cQuery += "          WHERE SD2.D2_FILIAL  = PA1.PA1_FILIAL AND"
	_cQuery += "                SD2.D2_CLIENV  = PA1.PA1_CODCLI AND"
	_cQuery += "                SD2.D2_LOJENV  = PA1.PA1_LOJA   AND"
	_cQuery += "                SD2.D2_ENVELO  = PA1.PA1_ENVELO AND"
	_cQuery += "                SD2.D_E_L_E_T_ <> '*') AS VLSAIDA,"
	_cQuery += "       PA3.PA3_PRESTA AS LOCENV, SA2.A2_NREDUZ AS DESENV"
	_cQuery += "   FROM " + RetSqlName("PC3") + " PC3"
	_cQuery += "   LEFT JOIN " + RetSqlName("PA1") + " 	PA1 ON (PA1.PA1_FILIAL = PC3.PC3_FILIAL AND"
	_cQuery += "                                        	PA1.PA1_ENVELO = PC3.PC3_ENVELO AND"
	_cQuery += "                                        	PA1.PA1_CODCLI = PC3.PC3_CODCLI AND"
	_cQuery += "                                        	PA1.PA1_LOJA   = PC3.PC3_LOJA   AND"
	_cQuery += "                                        	PA1.D_E_L_E_T_ <> '*')"
	_cQuery += "   LEFT JOIN " + RetSqlName("PA4") + " 	PA4 ON (PA4.PA4_FILIAL = PC3.PC3_FILIAL AND"
	_cQuery += "                                        	PA4.PA4_ENVELO = PC3.PC3_ENVELO AND"
	_cQuery += "                                        	PA4.PA4_CODCLI = PC3.PC3_CODCLI AND"
	_cQuery += "                            					PA4.PA4_LOJA   = PC3.PC3_LOJA   AND"
	_cQuery += "                                        	PA4.D_E_L_E_T_ <> '*')"
	_cQuery += "   LEFT JOIN " + RetSqlName("PA3") + "		PA3 ON (PA3.PA3_FILIAL = PA4.PA4_FILIAL AND"
	_cQuery += "                                        	PA3.PA3_GUIA   = PA4.PA4_GUIA   AND"
	_cQuery += "                                        	PA3.D_E_L_E_T_ <> '*')"
	_cQuery += "   LEFT JOIN " + RetSqlName("SA2") + "		SA2 ON (SA2.A2_COD     = PA3.PA3_PRESTA AND"
	_cQuery += "                                        	SA2.A2_LOJA    = PA3.PA3_LOJA   AND"
	_cQuery += "                                        	SA2.D_E_L_E_T_ <> '*')"
	_cQuery += "   LEFT JOIN " + RetSqlName("SA1") + "		SA1 ON (SA1.A1_COD     = PC3.PC3_CODCLI AND"
	_cQuery += "                            					SA1.A1_LOJA    = PC3.PC3_LOJA   AND"
	_cQuery += "                            					SA1.D_E_L_E_T_ <> '*')"
	_cQuery += "   LEFT JOIN " + RetSqlName("SD2") + "		SD2 ON (SD2.D2_FILIAL  = PC3.PC3_FILIAL AND"
	_cQuery += "                                        	SD2.D2_CLIENV  = PC3.PC3_CODCLI AND"
	_cQuery += "                                        	SD2.D2_LOJENV  = PC3.PC3_LOJA   AND"
	_cQuery += "                                        	SD2.D2_ENVELO  = PC3.PC3_ENVELO AND"
	_cQuery += "                                        	SD2.D_E_L_E_T_ <> '*')"
	_cQuery += "   WHERE PC3.PC3_FILIAL = '" + xFilial("PC3") + "' AND"
	_cQuery += "         PC3.PC3_CODCLI = '" + MV_PAR01 + "' AND"
	_cQuery += "         PC3.PC3_LOJA   = '" + MV_PAR02 + "' AND"
	_cQuery += "         PC3.PC3_ENVELO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND"
	_cQuery += "         PC3.D_E_L_E_T_ <> '*'"
	_cQuery += "   ORDER BY PC3_ENVELO"
	
	TCQuery _cQuery New Alias "TRB"
	
	dbSelectArea("TRB")
	dbGoTop()
	While !EOF()
		nGerados++
		If !Empty(TRB->FLGSTA)
			nUtil++
		Else
			nNaoUtil++
		EndIf
		dbSkip()
	End
	
#ELSE
	aTrabStru := {{"FILIAL"    ,"C",02,0},;			// Alterado aTrabStru -> Marcelo L. Hruschka 05/07/2001
	{"CLIENTE"  ,"C",06,0},;
	{"LOJA"     ,"C",02,0},;
	{"NOMECLI"	 ,"C",40,0},;
	{"TELCLI"	 ,"C",15,0},;
	{"ENVELOPE" ,"C",10,0},;
	{"GUIA"		 ,"C",aTamGuia[1],aTamGuia[2]},;
	{"FLGSTA"   ,"C",20,0},;
	{"DTAINC"	 ,"D",08,0},;
	{"DATPRE"   ,"D",08,0},;
	{"DATPREC"  ,"D",08,0},;
	{"DATFAT"   ,"D",08,0},;	// Data de Faturamento
	{"VENDEDOR" ,"C",06,0},;
	{"VENDFAT"  ,"C",06,0},;
	{"NOTA"     ,"C",aTamNota[1],aTamNota[2]},;
	{"SINAL"    ,"N",14,2},;
	{"PRECIFIC" ,"N",14,2},;
	{"VLSAIDA"  ,"N",14,2},;
	{"VLREFER"  ,"N",14,2},;
	{"VLDESC"   ,"N",14,2},;
	{"PERCENT"  ,"N",07,2},;
	{"LOCENV"   ,"C",06,2},;
	{"DESENV"	 ,"C",15,0},;
	{"TROCA"    ,"C",140,0},;
	{"CODMOT"	 ,"C",02,0}}
	
	// Cria arquivo temporario e inicializa indice
	cNomArq   := CriaTrab(aTrabStru)
	dbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa o indice temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNomInd   := CriaTrab(NIL, .F.)
	cindChave := "ENVELOPE"
	IndRegua("TRB", cNomInd, cIndChave,,,STR0007)  // Organizando arquivo temporario
	dbClearIndex()
	dbSetIndex(cNomInd+OrdBagExt())
	dbGoTop()
	
	// Inicia processamento dos arquivos
	dbSelectArea("PC3")
	/*
	dbSetOrder(1)	// FILIAL + ENVELO + CODCLI + LOJA
	dbSeek(xFilial("PC3")+mv_par03,.T.)
	*/
	dbSetOrder(2)   // FILIAL + CODCLI + LOJA + ENVELO
	dbSeek(xFilial("PC3")+MV_PAR01+MV_PAR02,.T.)
	
	While !PC3->(EOF()) .And. PC3->PC3_FILIAL == xFilial("PC3") .And. PC3->PC3_CODCLI == MV_PAR01 .And.;
		PC3->PC3_LOJA   == MV_PAR02
		
		If PC3->PC3_ENVELO < MV_PAR03 .Or. PC3->PC3_ENVELO > MV_PAR04
			DbSelectArea("PC3")
			DbSkip()
			Loop
		EndIf
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+PC3->PC3_CODCLI+PC3->PC3_LOJA)
		
		cVendFat:= ""
		cStatus := ""
		cGuia	:= ""
		cNota	:= ""
		cLocEnv := ""
		cDesEnv := ""
		nValor  := 0
		nPrecif := 0
		cNotaVend := ""
		dDatFat := Ctod("  /  /  ")
		
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+PC3->PC3_ENVELO+PC3->PC3_CODCLI+PC3->PC3_LOJA)
			
			If mv_par05 == 1
				
				dbSelectArea("SD2")
//				dbSetOrder(11) // FILIAL + ENVELO + CLIENV + LOJENV
				DbOrderNickName("KEXSD23")
				If	dbSeek(xFilial("SD2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
					dDatFat	:=	SD2->D2_EMISSAO // Data de Faturamento
					
					dbSelectArea("SF2")
					dbSetOrder(1)
					dbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
					cVendFat := SF2->F2_VEND1 	// Vendedor da Fatura
					
					cNota  		:=	SD2->D2_ENVELO+SD2->D2_CLIENV+SD2->D2_LOJENV
					cNotaVend	:=	SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
					nValor := 0
					
					dbSelectArea("SD2")
					While !Eof() .and. SD2->D2_FILIAL == PA1->PA1_FILIAL .and.;
						SD2->D2_ENVELO+SD2->D2_CLIENV +SD2->D2_LOJENV == cNota
						If cPaisLoc <> "BRA" .and. Trim(SD2->D2_COD) <> Trim(GetMv("MV_SINAPRO"))
							nValor += SD2->D2_TOTAL				// Calcula valor faturado
						ElseIf cPaisLoc == "BRA"
							nValor += SD2->D2_TOTAL				// Calcula valor faturado
						Endif
						If !Empty(SD2->D2_PEDIDO)
							lPedido := .T.
						EndIf
						dbSkip()
					END
				Endif
				
				
				dbSelectArea("PA2")// Itens do Envelope
				dbSetOrder(1)
				dbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
				
				WHILE PA2->PA2_FILIAL == PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND.;
					PA2->PA2_CLIENT == PA1->PA1_CODCLI	 .AND. PA2->PA2_LOJA   == PA1->PA1_LOJA   .AND.;
					!EOF()
					
					nPrecif += (PA2->PA2_QUANT * PA2->PA2_VRUNIT) // Calcula Valor Precificado
					dbSkip()
				END
				
				// Verifica se o Envelope foi Enviado a Terceiros
				dbSelectArea("PA4")		//	Itens Guia Envelope p/ Terceiros
				dbSetOrder(2)     //	Filial+Envelope+Cliente+Loja+Guia
				dbSeek(xFilial("PA4")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
				
				IF PA4->PA4_ENVELO == PA1->PA1_ENVELO		.AND.	PA4->PA4_CODCLI == PA1->PA1_CODCLI .AND.;
					PA4->PA4_LOJA   == PA1->PA1_LOJA
					
					cGuia := PA4->PA4_GUIA				// Numero da Guia
					
					dbSelectArea("PA3")					// Cabecalho Guia Envelope p/ Terceiros
					dbSetOrder(1)
					IF dbSeek(xFilial("PA3")+PA4->PA4_GUIA)
						cLocEnv := PA3->PA3_PRESTA  			// Local de Envio (Prestador)
						dbSelectArea("SA2")
						dbSetOrder(1)
						If	dbSeek(xFilial("SA2")+PA3->PA3_PRESTA)
							cDesEnv := SA2->A2_NREDUZ		   // Descricao Local de Envio
						ELSE
							cDesEnv := OemToAnsi(STR0065)
						ENDIF
					ELSE
						cLocEnv := ""  			//Space(06) - Marcelo L. Hruschka
					ENDIF
				ELSE
					cGuia   := ""		// Space(06) - Marcelo L. Hruschka
					cLocEnv := ""		// Space(06)
					cDesEnv := ""		// Space(15)
				ENDIF
			EndIf
			
			// Armazena Status do Envelope
			dbSelectArea("PC6")
			dbSetOrder(1)
			If	dbSeek(xFilial("PC6")+PA1->PA1_FLGSTA)
				cStatus := SUBSTR(PC6->PC6_DESCRI,1,15)
			Else
				cStatus := OemToAnsi(STR0038) +	PA1->PA1_FLGSTA
			Endif
			
			// Transfere dados para o arquivo temporario
			dbSelectArea("TRB")
			RecLock("TRB",.T.)
			TRB->FILIAL			:= PA1->PA1_FILIAL
			TRB->CLIENTE    	:= PA1->PA1_CODCLI
			TRB->LOJA       	:= PA1->PA1_LOJA
			TRB->NOMECLI		:= PA1->PA1_NOMCLI
			TRB->TELCLI			:= PA1->PA1_TELCLI
			TRB->ENVELOPE   	:= PA1->PA1_ENVELO
			TRB->GUIA 			:= cGuia
			TRB->FLGSTA     	:= cStatus
			TRB->DTAINC  		:= PA1->PA1_DTAINC
			TRB->DATPRE    	    := PA1->PA1_DTAPRE
			TRB->DATPREC		:= PA1->PA1_DTPREC	//dDatPrec
			TRB->VENDEDOR   	:= PA1->PA1_VEND
			TRB->VENDFAT	 	:= cVendFat
			TRB->NOTA       	:= Subst(cNotaVend,1,TamSX3("F2_DOC")[1])
			TRB->SINAL      	:= PA1->PA1_SINAL
			TRB->PRECIFIC   	:= nPrecif
			TRB->VLREFER    	:= nPrecif - PA1->PA1_SINAL
			TRB->VLSAIDA     	:= nValor
			TRB->VLDESC      	:= IIF(!Empty(cNota),IIF(lPedido,0,nPrecif-nValor),0)		//IIF(!Empty(cNota),SF2->F2_DESCONT,0)
			TRB->PERCENT    	:= IIF(!Empty(cNota),IIF(lPedido,0,Round(((1-(nValor/nPrecif))*100),2)),0)		//IIF(!Empty(cNota),Round(((SF2->F2_DESCONT)*100)/nValor,2),0)
			TRB->LOCENV			:= cLocEnv
			TRB->DESENV			:= cDesEnv
			TRB->CODMOT			:= PA1->PA1_CODMOT
			TRB->DATFAT			:=	 dDatFat
			TRB->TROCA        := ""
			MsUnlock("TRB")
			
			lPedido := .F.
			
			//Acumula no totalizador de envelopes utilizados
			nUtil := nUtil + 1
			
		Else
			
			// Transfere dados para o arquivo temporario
			dbSelectArea("TRB")
			RecLock("TRB",.T.)
			TRB->CLIENTE    	:= PC3->PC3_CODCLI
			TRB->LOJA       	:= PC3->PC3_LOJA
			TRB->NOMECLI		:= SA1->A1_NOME
			TRB->TELCLI			:= SA1->A1_TEL
			TRB->ENVELOPE   	:= PC3->PC3_ENVELO
			TRB->FLGSTA     	:= STR0076		//"NAO UTILIZADO"
			TRB->GUIA 			:= ""
			TRB->DTAINC  		:= Ctod("  /  /  ")
			TRB->DATPRE	      := Ctod("  /  /  ")
			TRB->DATPREC		:= Ctod("  /  /  ")
			TRB->VENDEDOR   	:= ""
			TRB->VENDFAT	 	:= ""
			TRB->NOTA       	:= ""
			TRB->SINAL      	:= 0
			TRB->PRECIFIC   	:= 0
			TRB->VLREFER    	:= 0
			TRB->VLSAIDA     	:= 0
			TRB->VLDESC      	:= 0
			TRB->PERCENT    	:= 0
			TRB->LOCENV			:= ""
			TRB->DESENV			:= ""
			TRB->CODMOT			:= ""
			TRB->DATFAT			:=	 Ctod("  /  /  ")
			If !Empty(PC3->PC3_DATTRO)
				//include
				TRB->TROCA		:= STR0079+PC3->PC3_CLITRO+"/"+PC3->PC3_LOJTRO+;  //"Trocado para o cliente "
				STR0080+PC3->PC3_ENVTRO+STR0081+DTOC(PC3->PC3_DATTRO)+STR0082+PC3->PC3_RESTRO  //" com o numero "###" em "###" por "
				//Acumula no totalizador de envelopes provisorios trocados
				nTrocados := nTrocados + 1
			Else
				TRB->TROCA    := ""
				//Acumula no totalizador de envelopes nao utilizados
				nNaoUtil := nNaoUtil + 1
			EndIf
			MsUnlock()
		EndIf
		
		//Acumula no totalizador de envelopes gerados
		nGerados := nGerados + 1
		
		DbSelectArea("PC3")
		DbSkip()
	End
#ENDIF

// Direciona a impressao para o grupo correto
//
dbSelectArea("TRB")

If TRB->(RECCOUNT()) = 0
    //"Nao ha dados disponiveis para os parametros informados"###"Nao ha registros"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
	MSGBOX(STR0010,STR0011,"ALERT")
Else
	RptStatus({|| DetRel()})
Endif

dbSelectArea("TRB")
dbCloseArea()
#IFNDEF TOP
	FErase(cNomArq+".DBF")
	IF !EMPTY(cNomInd)
		FErase(cNomInd+OrdBagExt())
	ENDIF
#ENDIF

RETURN
/*
+----------+----------+----------------------------+--------------------+
|Programa  | DetRel   |Autor  TI1469 - Paulo Felix | Data    03/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao dos detalhes do relatorio                        |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function DetRel()

Private	aTotais	:=	{}

// Colunas:	1-Sinal / 2-Precif / 3-Refer / 4-Saida / 5-Desconto / 6-Envelope
AADD(aTotais,{0,0,0,0,0,0})

DbSelectArea("TRB")
dbGoTop()

If Bof() .And. EOF()  // nao existem produtos a serem listados
	Set Device To Screen
	Help(" ",1,"RECNO")
	Return
EndIf

SetRegua(nGerados)

cCabec1    := STR0006
cCabec2	  := STR0007

WHILE !EOF()
	
	IncRegua()
	
//"    Codigo    Nome do          Telefone       Numero do  Situacao             Data de  Data     Data da  Vend.  Vend.  Numero     Valor do  Valor       Valor       Valor de    Valor do  Guia   Local  Nome do         Mot"                                                                                                                                                                                                                                                                     
//"   Cliente    Cliente          Cliente        Envelope   Envelope             Captacao Prevista Precif.  Captac.Fatura Nota       Sinal     Precificado Referencia  Saida       Desconto  Terc.  Envio  Prestador       Can"                                                                                                                                                                                                                                                                     
//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21 
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                                                                                                                                                                           xxxxxx xxxxxx xxxxxxxxxxx   

	IF lEnd
		// CANCELADO PELO OPERADOR
		@PROW()+1,001 PSAY STR0009 // "Operacao Cancelada pelo Operador"
		EXIT
	ENDIF
	
	nTipo:= IF(aReturn[4]==1,15,18)
	
	IF li >= 55
		cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
		li := PROW() + 1		//8
	ENDIF
	@ li,003 PSAY TRB->CLIENTE
	@ li,009 PSAY "-"
	@ li,010 PSAY TRB->LOJA
	@ li,013 PSAY SUBS(TRB->NOMECLI,1,17)
	@ li,031 PSAY TRB->TELCLI
	@ li,046 PSAY TRB->ENVELOPE
	
	#IFDEF TOP
		@ li,057 PSAY SUBS(TRB->FLGSTA,1,15)
		//Se nao for utilizado nao emite os detalhes do envelope porque o mesmo ainda nao foi captado
		If TRB->FLGSTA <> STR0076
			@ li,078 PSAY FormData(TRB->DTAINC)
			@ li,087 PSAY FormData(TRB->DATPRE)
			@ li,096 PSAY FormData(TRB->DATPREC)
			@ li,105 PSAY TRB->VENDEDOR
			@ li,112 PSAY TRB->VENDFAT
			@ li,119 PSAY TRB->NOTA
			If cPaisLoc == "BRA"
				@ li,126 PSAY TRB->SINAL  	    	PICTURE cPict2
				@ li,136 PSAY TRB->PRECIFIC    	PICTURE cPict
				@ li,148 PSAY TRB->PRECIFIC - TRB->SINAL 		PICTURE cPict
				@ li,160 PSAY TRB->VLSAIDA 		PICTURE cPict
				@ li,186 PSAY TRB->GUIA
				@ li,193 PSAY TRB->LOCENV
				@ li,200 PSAY TRB->DESENV
			Else
				@ li,132 PSAY TRB->SINAL  	    PICTURE cPict2
				@ li,143 PSAY TRB->PRECIFIC   	PICTURE cPict
				@ li,155 PSAY TRB->PRECIFIC - TRB->SINAL 		PICTURE cPict
				@ li,167 PSAY TRB->VLSAIDA 		PICTURE cPict
				@ li,191 PSAY TRB->GUIA
				@ li,198 PSAY TRB->LOCENV
				@ li,205 PSAY Substr(TRB->DESENV,1,11)
				@ li,217 PSAY TRB->CODMOT
			Endif
		EndIf
		//ÚÄÄÄÄÄÄÄÄ¿
		//³Totaliza³
		//ÀÄÄÄÄÄÄÄÄÙ
		aTotais[1,1] += TRB->SINAL								//	Totaliza Sinal
		aTotais[1,2] += TRB->PRECIFIC 						// Totaliza Precificacao
		aTotais[1,3] += (TRB->PRECIFIC - TRB->SINAL) 	//	Totaliza Vlr Referencia
		aTotais[1,4] += TRB->VLSAIDA							//	Totaliza Vlr Saida
		aTotais[1,6] += 1											//	Totaliza Qtd Envelopes
	#ELSE
		If !Empty(Alltrim(TRB->TROCA))
			@ li,057 PSAY TRB->TROCA
		Else
			@ li,057 PSAY SUBS(TRB->FLGSTA,1,15)
			//Se nao for utilizado nao emite os detalhes do envelope porque o mesmo ainda nao foi captado
			If TRB->FLGSTA <> STR0076
				@ li,078 PSAY FormData(TRB->DTAINC)
				@ li,087 PSAY FormData(TRB->DATPRE)
				@ li,096 PSAY FormData(TRB->DATPREC)
				@ li,105 PSAY TRB->VENDEDOR
				@ li,112 PSAY TRB->VENDFAT
				@ li,119 PSAY TRB->NOTA
				If cPaisLoc == "BRA"
					@ li,126 PSAY TRB->SINAL  	    PICTURE cPict2
					@ li,136 PSAY TRB->PRECIFIC   	PICTURE cPict
//					@ li,148 PSAY TRB->VLREFER 		PICTURE cPict
					@ li,148 PSAY TRB->PRECIFIC - TRB->SINAL 		PICTURE cPict
					@ li,160 PSAY TRB->VLSAIDA 		PICTURE cPict
					@ li,172 PSAY TRB->VLDESC  		PICTURE cPict2
					@ li,186 PSAY TRB->GUIA
					@ li,193 PSAY TRB->LOCENV
					@ li,200 PSAY TRB->DESENV
					@ li,217 PSAY TRB->CODMOT
				Else
					@ li,132 PSAY TRB->SINAL  	    PICTURE cPict2
					@ li,143 PSAY TRB->PRECIFIC   	PICTURE cPict
					@ li,155 PSAY TRB->PRECIFIC - TRB->SINAL 		PICTURE cPict
					@ li,167 PSAY TRB->VLSAIDA 		PICTURE cPict
					@ li,180 PSAY TRB->VLDESC  		PICTURE cPict2
					@ li,191 PSAY TRB->GUIA
					@ li,198 PSAY TRB->LOCENV
					@ li,205 PSAY Substr(TRB->DESENV,1,11)
					@ li,217 PSAY TRB->CODMOT
				Endif
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄ¿
		//³Totaliza³
		//ÀÄÄÄÄÄÄÄÄÙ
		aTotais[1,1] += TRB->SINAL								//	Totaliza Sinal
		aTotais[1,2] += TRB->PRECIFIC 						// Totaliza Precificacao
		aTotais[1,3] += (TRB->PRECIFIC - TRB->SINAL) 	//	Totaliza Vlr Referencia
		aTotais[1,4] += TRB->VLSAIDA							//	Totaliza Vlr Saida
		aTotais[1,5] += TRB->VLDESC							//	Totaliza Desconto
		aTotais[1,6] += 1											//	Totaliza Qtd Envelopes
	#ENDIF
	li++
	dbSkip()
End

IF li >= 55
	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
	li := PROW() + 1		//8
ENDIF

li++

@ li,000 PSAY OemToAnsi(STR0027)	//	"TOTAL GERAL :"
@ li,048 PSAY aTotais[1,6]  	PICTURE "999,999"
If cPaisLoc == "BRA"
	@ li,126 PSAY aTotais[1,1]	PICTURE cPict2
	@ li,136 PSAY aTotais[1,2]	PICTURE cPict
	@ li,148 PSAY aTotais[1,3]  PICTURE cPict
	@ li,160 PSAY aTotais[1,4]	PICTURE cPict
	@ li,172 PSAY aTotais[1,5]	PICTURE cPict2
Else
	@ li,132 PSAY aTotais[1,1]	PICTURE cPict2
	@ li,143 PSAY aTotais[1,2]	PICTURE cPict
	@ li,155 PSAY aTotais[1,3]  PICTURE cPict
	@ li,167 PSAY aTotais[1,4]	PICTURE cPict
	@ li,180 PSAY aTotais[1,5]	PICTURE cPict2
Endif

li++
li++

IF li >= 55
	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
	li := PROW() + 1		//8
ENDIF

//Totais do relatorio
@ li,000 PSAY STR0069		//"Envelopes gerados				: "
@ li,030 PSAY nGerados Picture "@E 9999,999.99"
li++
IF li >= 55
	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
	li := PROW() + 1		//8
ENDIF
@ li,000 PSAY STR0070		//"Envelopes utilizados			: "
@ li,030 PSAY nUtil		Picture "@E 9999,999.99"
li++
IF li >= 55
	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
	li := PROW() + 1		//8
ENDIF
@ li,000 PSAY STR0071		//"Envelopes nao utilizados	: "
@ li,030 PSAY nNaoUtil	Picture "@E 9999,999.99"
If nTrocados > 0
	li++
	IF li >= 55
		cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
		li := PROW() + 1		//8
	ENDIF
	@ li,000 PSAY STR0083  //"ENVELOPES TROCADOS         : "			
	@ li,030 PSAY nTrocados Picture "@E 9999,999.99"
EndIf

Set Filter To

If aReturn[5] == 1
	Set Printer To
	COMMIT
	ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

RETURN(nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | CriaPerg |Autor  TI1469 - Paulo Felix | Data    02/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Atualizacao de perguntas SX1                               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function CriaPerg()

Local aPerg

//+-----------------------------------------+
//| Parametros do programa                  |
//| "Cliente          "		 "MV_PAR01"      |
//| "Loja             "		 "MV_PAR02"      |
//| "Do Envelope      "		 "MV_PAR03"      |
//| "Ate o Envelope   "		 "MV_PAR04"      |
//| "Imprime Valores  "		 "MV_PAR05"      |
//+-----------------------------------------+

aPerg := {}

AADD(aPerg,{cPerg,"01",STR0072,STR0072,STR0072,"MV_CH1","C",06	,0	,0	,"G","NaoVazio()"		,"mv_par01",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"		,""})		//"Cliente       ?"
AADD(aPerg,{cPerg,"02",STR0073,STR0073,STR0073,"MV_CH2","C",02	,0	,0	,"G","NaoVazio"		,"mv_par02",""				,""		,""		,""				,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})		//"Loja          ?"
AADD(aPerg,{cPerg,"03",STR0074,STR0074,STR0074,"MV_CH3","C",10	,0	,0	,"G",""		,"mv_par03",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})		//"Envelope de   ?"
AADD(aPerg,{cPerg,"04",STR0075,STR0075,STR0075,"MV_CH4","C",10	,0	,0	,"G","(mv_par04>=mv_par03)"		,"mv_par04",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""}) 		//"Envelope ate  ?"
AADD(aPerg,{cPerg,"05",STR0077,STR0077,STR0077,"MV_CH5","N",1	,0	,0	,"C",""		,"mv_par05","Sim"				,"Sim"		,"Sim"		,""					,""	,"Nao"        		,"Nao"		,"Nao"		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""}) 		//"Imprime Valores  "

ValidPerg(aPerg,"KER760")

Return(Nil)

Static Function FormData(_cDataForm)
Local _cRet := ""

#IFDEF TOP
	_cRet := DToC(SToD(_cDataForm))
#ELSE
	_cRet := DToC(_cDataForm)
#ENDIF
Return(_cRet)
