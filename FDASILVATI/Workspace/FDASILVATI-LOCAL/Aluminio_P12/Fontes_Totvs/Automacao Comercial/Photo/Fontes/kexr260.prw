#include "rwmake.ch"
#include "KEXR260.ch"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR260	³ Autor ³ Humberto da S. Favero ³ Data ³ 17.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Juncao dos Relatorios de Inventario Fisico e Valorizado    ³±±
±±³          ³ Inventario Fisico de Envelopes, Critica de Precos.         ³±±
±±³          ³ Arquivos Kexr020(Marcelo Almeida) e Kexr100(Paulo Felix).  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak Express                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao |                                                            ³±±
±±³06.09.00  ³ Foi implementado o parametro MV_PAR19 que contem o modelo  ³±±
±±³          ³ do relatorio que pode ser "Situacao Atual" ou "Historico"  ³±±
±±³          ³ onde o Historico so imprime as colunas Loja, Cliente,      ³±±
±±³Marcio    ³ Envelope, Responsavel, Status e Data (Entrada/Saida)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³20.09.00  ³ Implementados novos campos :(Guia,Local de Envio,Motivo do ³±±
±±³          ³ cancelamento,Vendedores{Captacao e Fatura}, Nome e Telefone³±±
±±³          ³ do cliente, valor {Sinal,Precificacao,Referencia}, Datas   ³±±
±±³          ³ {Prevista e Precificacao} e Status) no relatorio e nos     ³±±
±±³Marcio    ³ parametros                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³30.09.00  ³ Tratamento p/ mudança de indices no PA1,PA2,PA3 E PA4      ³±±
±±³Marcio    ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³04.01.01  ³ Kelly Christine Lopes - 04/01/01                           ³±±
±±³          ³ Reformulacao deste Relatorio, melhorando a  performance  e ³±±
±±³          ³ atendendo novas solicitacoes da Kodak.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³05.07.01  ³ Marcelo Luis Hruschka                                      ³±±
±±³          ³ Localizacao para paises diferente de Brasil                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³23.08.01  ³ Marcelo Luis Hruschka                                      ³±±
±±³          ³ Acerto paa localizar a data correta da precificacao.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³05.09.01  ³ Ronaldo					                                  ³±±
±±³          ³ Se o envelope nao tiver sido precificado nao e verificada  ³±±
±±³          ³ a data de precificacao - Empty(dDatPrec).				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³10.01.03  ³ Sergio Morilo                                              ³±±
±±³          ³ Criacao de queries para consulta com bancos de dados rela- ³±±
±±³          ³ cionais.                                        			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³23.03.04  ³ Vanderlei Piasse                                           ³±±
±±³          ³ Reformulacao do filtro para considerar envelopes precifica-³±±
±±³          ³ dos.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³04.03.05  ³ Mauricio Canalle                                           ³±±
±±³          ³ Reformulacao do relatorio para unificar o processamento    ³±±
±±³          ³ para todas bases de dados. Alterada a query TOP e criado    ±±
±±³          ³ indregua opcao codebase para atender um unico processo.    m±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR260()

PRIVATE ctitulo  := STR0001
PRIVATE cDesc1   := STR0002
PRIVATE cDesc2   := STR0003
PRIVATE cDesc3   := ""
PRIVATE aReturn  := {STR0004, 1,STR0005, 2, 2, 1, "", 1}
PRIVATE nomeprog := "KEXR260"
PRIVATE cPerg    := "KEXR26"
PRIVATE nLastKey := 0
PRIVATE lContinua:= .T.
PRIVATE lEnd     := .F.
PRIVATE m_pag    := 1
PRIVATE cwnrel   := "KEXR260"
PRIVATE li       := 70
PRIVATE limite   := 240
PRIVATE aOrdem   := {STR0012,STR0013}
PRIVATE cQuery   := ""
PRIVATE cTamanho := "G"
PRIVATE cOpc	  := ""
PRIVATE dDatPrec := Ctod("  /  /  ")
Private cPict    := Iif(cPaisLoc == "BRA","@E 9999,999.99","@E 99999999.99")
Private cPict2   := Iif(cPaisLoc == "BRA","@E 99,999.99"  ,"@E 999999.99")
Private cString  := "PA2"

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+
CriaPerg()

Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem, ,cTamanho, , )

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

LOCAL   aArqs, aTrabStru
LOCAL   nFor, nLin, nRecno, nIndPA1
LOCAL   _cQuery

LOCAL cVendFat := ""
LOCAL cStatus  := ""
LOCAL cGuia    := ""
LOCAL cNota    := ""
LOCAL cLocEnv  := ""
LOCAL cDesEnv  := ""
LOCAL nValor   := 0
LOCAL nPrecif  := 0
Local nPercent := 0      //Controle para nao estourar o tamanho do campo TRB-PERCENT
Local nMaxPerc := 0      //Maximo suportado pelo campo TRB->PERCENT(7,2)
Local nRegAnt
Local lPedido  := .F.
Local cAlias   := ""

PRIVATE cNomArq, cNomInd, cIndPA1, dDatFat, cNotaVend
PRIVATE cCabec1, cCabec2, cIndice, cCabec12, cCabec22


// Monta estrutura do arquivo temporario para transacao

aTamNota := TamSx3("D2_DOC")
aTamGuia := TamSx3("PA4_GUIA")

aTrabStru := {{"FILIAL"    ,"C",02,0},;			// Alterado aTrabStru -> Marcelo L. Hruschka 05/07/2001
{"CLIENTE"  ,"C",06,0},;
{"LOJA"     ,"C",02,0},;
{"NOMECLI"	,"C",40,0},;
{"TELCLI"	,"C",15,0},;
{"ENVELOPE"	,"C",10,0},;
{"GUIA"		,"C",aTamGuia[1],aTamGuia[2]},;
{"FLGSTA"  	,"C",20,0},;
{"DTAINC"	,"D",08,0},;
{"DATPRE"  	,"D",08,0},;
{"DATPREC"  ,"D",08,0},;
{"DATFAT"  	,"D",08,0},;	// Data de Faturamento
{"VENDEDOR" ,"C",06,0},;
{"VENDFAT" 	,"C",06,0},;
{"NOTA"     ,"C",aTamNota[1],aTamNota[2]},;
{"SINAL"    ,"N",14,2},;
{"PRECIFIC" ,"N",14,2},;
{"VLSAIDA"  ,"N",14,2},;
{"VLREFER"  ,"N",14,2},;
{"VLDESC"   ,"N",14,2},;
{"PERCENT"  ,"N",07,2},;
{"LOCENV"  	,"C",06,2},;
{"DESENV"	,"C",15,0},;
{"CODMOT"	,"C",02,0}}

// Cria arquivo temporario e inicializa indice
cNomArq   := CriaTrab(aTrabStru)
dbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)

#IFDEF TOP
	_cQuery := "SELECT PA1.PA1_FILIAL, PA1.PA1_CODCLI, PA1.PA1_LOJA, PA1.PA1_NOMCLI,"
	_cQuery += "       PA1.PA1_TELCLI, PA1.PA1_ENVELO, PA1.PA1_DTAINC, PA1.PA1_DTAPRE,"
	_cQuery += "       PA1.PA1_DTPREC, PA1.PA1_VEND, PA1.PA1_SINAL, PA1.PA1_CODMOT,"
	_cQuery += "       PA1.PA1_FLGSTA,"
	_cQuery += "       (SELECT SUM(PA2.PA2_QUANT * PA2.PA2_VRUNIT) FROM " + RetSqlName("PA2") + " PA2"
	_cQuery += "           WHERE PA2.PA2_FILIAL  = PA1.PA1_FILIAL AND"
	_cQuery += "                 PA2.PA2_ENVELO  = PA1.PA1_ENVELO AND"
	_cQuery += "                 PA2.PA2_CLIENT  = PA1.PA1_CODCLI AND"
	_cQuery += "                 PA2.PA2_LOJA    = PA1.PA1_LOJA AND"
	_cQuery += "                 PA2.D_E_L_E_T_ <> '*') AS PRECIFIC,"
	_cQuery += "       (SELECT SUM(SD2.D2_TOTAL) FROM " + RetSqlName("SD2") + " SD2"
	_cQuery += "           WHERE SD2.D2_FILIAL   = PA1.PA1_FILIAL AND"
	_cQuery += "                 SD2.D2_ENVELO   = PA1.PA1_ENVELO AND"
	_cQuery += "                 SD2.D2_CLIENV   = PA1.PA1_CODCLI AND"
	_cQuery += "                 SD2.D2_LOJENV   = PA1.PA1_LOJA AND"
	_cQuery += "                 SD2.D_E_L_E_T_ <> '*') AS VLSAIDA"
	_cQuery += " FROM " + RetSqlName("PA1") + " PA1 "
	_cQuery += " WHERE PA1.PA1_FILIAL  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND"
	_cQuery += "       PA1.PA1_CODCLI BETWEEN  '" + MV_PAR03 + "' AND '" + MV_PAR05 + "' AND"
	_cQuery += "       PA1.PA1_LOJA BETWEEN    '" + MV_PAR04 + "' AND '" + MV_PAR06 + "' AND"
	
	If !Empty(MV_PAR08)
		_cQuery += "   PA1.PA1_DTAINC  BETWEEN '" + DToS(MV_PAR07) + "' AND '" + DToS(MV_PAR08) + "' AND"
	EndIf
	
	_cQuery += "       PA1.PA1_ENVELO  BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "' AND"
	_cQuery += "       PA1.PA1_VEND    BETWEEN '" + MV_PAR17 + "' AND '" + MV_PAR18 + "' AND"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ // Se o envelope for captado, nao deve considerar a data de precificacao.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(MV_PAR09) .OR. !Empty(MV_PAR10)
		_cQuery += "    (PA1.PA1_DTPREC  BETWEEN '" + DToS(MV_PAR09) + "' AND '" + DToS(MV_PAR10) + "'"
		If Alltrim(MV_PAR20) == "*" .OR. "RN" $ MV_PAR20
			_cQuery += " OR PA1.PA1_DTPREC = ' ') AND"
		Else
			_cQuery += ") AND"
		EndIf
	EndIf
	
	_cQuery += "       PA1.D_E_L_E_T_ <> '*'"
	
	If Alltrim(MV_PAR20) <> "*"
		If Len(Alltrim(MV_PAR20)) > 1
			_cQuery += " AND PA1.PA1_FLGSTA IN (" + MontaIn(MV_PAR20) + ")"
		Else
			_cQuery += " AND PA1.PA1_FLGSTA = '" + Alltrim(MV_PAR20) + "'"
		EndIf
	EndIf
	
	If aReturn[8] == 1
		_cQuery += " ORDER BY 1, 2, 6"
	Else
		_cQuery += " ORDER BY 8, 1, 2, 6"
	EndIf
	
	TCQuery _cQuery NEW ALIAS "QRY"
	
	cAlias := "QRY"
#ELSE
	_cFiltro  := "PA1->PA1_FILIAL >= '" + mv_par01 + "' .and. PA1->PA1_FILIAL <= '" + mv_par02 +"' .and. "
	_cFiltro  += "(PA1->PA1_CODCLI + PA1->PA1_LOJA) >= '" + (mv_par03 + mv_par04) + "' .and. "
	_cFiltro  += "(PA1->PA1_CODCLI + PA1->PA1_LOJA) <= '" + (mv_par05 + mv_par06) + "' .and. "
	_cFiltro  += "dtos(PA1->PA1_DTAINC) >= '" + dtos(mv_par07) + "' .and. dtos(PA1->PA1_DTAINC) <= '" + dtos(mv_par08) + "' .and. "
	_cFiltro  += "PA1->PA1_ENVELO >= '" + mv_par11 + "' .and. PA1->PA1_ENVELO <= '" + mv_par12 + "' .and. "
	_cFiltro  += "PA1->PA1_VEND >= '" + mv_par17 + "' .and. PA1->PA1_VEND <= '" + mv_par18 + "'"
	
	If Len(mv_par20) > 0 .and. Alltrim(mv_par20) <> "*"
		_cFiltro  += " .and. Alltrim(PA1->PA1_FLGSTA) $ '" + mv_par20 + "'"
	EndIf
	
	If !Empty(MV_PAR09) .OR. !Empty(MV_PAR10)
		_cFiltro  += " .and. ((dtos(PA1->PA1_DTPREC) >= '" + dtos(mv_par09) + "' .and. dtos(PA1->PA1_DTPREC) <= '" + dtos(mv_par10) +"')"
		If Alltrim(MV_PAR20) == "*" .OR. "RN" $ MV_PAR20
			_cFiltro += " .OR. empty(PA1->PA1_DTPREC))"
		Else
			_cFiltro += ")"
		EndIf
	EndIf
	
	DbSelectArea("PA1")
	cTrabPA1 := CriaTrab(nil,.F.)
	dIndexPA1 := "PA1->PA1_FILIAL + PA1->PA1_CODCLI + PA1->PA1_LOJA + PA1->PA1_ENVELO"
	IndRegua("PA1", cTrabPA1, dIndexPA1,, _cFiltro)
	
	cAlias := "PA1"

#ENDIF

// Inicia processamento dos arquivos
dbSelectArea(cAlias)
dbGoTop()

ProcRegua(RecCount())

While !EOF()
	IncProc()
	
	// Reinicializa variaveis de processamento
	cVendFat:= ""
	cStatus := ""
	cGuia	:= ""
	cNota	:= ""
	cLocEnv := ""
	cDesEnv := ""
	nValor  := 0
	nPrecif := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o status do envelope esta como "P", neste caso nao permite que a data   ³
	//³ de precificacao fique em branco.												    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Alltrim((cAlias)->PA1_FLGSTA) == "P"
		If Empty((cAlias)->PA1_DTPREC)
			dbSkip()
			Loop
		Endif
	Endif
	
	// Filtra Data e Vendedor de Faturamento
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a Pergunta "Considera Data de Faturamento" for igual a "Sim", filtra as Datas de  ³
	//³Faturamento e Vendedor de Faturamento de Acordo com os Parametros Solicitados.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDatFat		:=	CTOD("  /  /  ")
	cNotaVend	:=	""		// SPACE(30)    - Marcelo L. Hruschka 05/07/2001
	
	If	mv_par21	==	1	// Considera Data de Faturamento == "Sim"
		dbSelectArea("SD2")
		
		DbOrderNickName("KEXSD23")
		cChavPesq	:=	KxRetFil("SD2",cAlias+"->PA1_FILIAL")
		If	dbSeek(&(cChavPesq)+(cAlias)->PA1_ENVELO+(cAlias)->PA1_CODCLI+(cAlias)->PA1_LOJA)
			If	SD2->D2_EMISSAO < mv_par22		.OR.		SD2->D2_EMISSAO > mv_par23
				dbSelectArea(cAlias)
				dbSkip()
				Loop
			Else
				dDatFat	:=	SD2->D2_EMISSAO // Data de Faturamento
				
				// Filtra Vendedor de Faturamento
				dbSelectArea("SF2")
				dbSetOrder(1)
				dbSeek(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
				If	SF2->F2_VEND1	<	mv_par15	.OR.	SF2->F2_VEND1	>	mv_par16
					cVendFat := ""		// Vendedor da Fatura			//Space(06) - Marcelo L. Hruschka 05/07/2001
					
					dbSelectArea(cAlias)
					dbSkip()
					Loop
				Else
					cVendFat := SF2->F2_VEND1 	// Vendedor da Fatura
				Endif
				
				// Calcula Valor Faturado
				cNota  		:=	SD2->D2_ENVELO+SD2->D2_CLIENV+SD2->D2_LOJENV
				cNotaVend	:=	SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
				nValor := 0
				
				dbSelectArea("SD2")
				While !Eof() .and. SD2->D2_FILIAL == (cAlias)->PA1_FILIAL .and.;
					SD2->D2_ENVELO+SD2->D2_CLIENV +SD2->D2_LOJENV == cNota
					
					#IFNDEF TOP
						If cPaisLoc <> "BRA" .and. Trim(SD2->D2_COD) <> Trim(GetMv("MV_SINAPRO"))
							nValor += SD2->D2_TOTAL				// Calcula valor faturado
						ElseIf cPaisLoc == "BRA"
							nValor += SD2->D2_TOTAL				// Calcula valor faturado
						Endif
					#ENDIF
					
					If !Empty(SD2->D2_PEDIDO)
						lPedido := .T.
					EndIf
					dbSkip()
				END
				
			Endif
		Else		//Nao encontrou nota fiscal
			//Alterado porque o Envelope pode ter outro status que nao seja "F"
			//e quando o parametro mv_par21 == 1 so devem sair Envelopes Faturados.
			//			If	(cAlias)->PA1_FLGSTA == "F"	// Faturado
			dbSelectArea(cAlias)
			dbSkip()
			Loop
			//			Endif
		Endif
	ElseIf	(cAlias)->PA1_FLGSTA == "F"	// Faturado
		dbSelectArea("SD2")
		
		DbOrderNickName("KEXSD23")
		cChavPesq	:=	KxRetFil("SD2",cAlias+"->PA1_FILIAL")
		If	dbSeek(&(cChavPesq)+(cAlias)->PA1_ENVELO+(cAlias)->PA1_CODCLI+(cAlias)->PA1_LOJA)
			dDatFat	:=	SD2->D2_EMISSAO // Data de Faturamento
			
			dbSelectArea("SF2")
			dbSetOrder(1)
			dbSeek(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
			cVendFat := SF2->F2_VEND1 	// Vendedor da Fatura
			
			cNota  		:=	SD2->D2_ENVELO+SD2->D2_CLIENV+SD2->D2_LOJENV
			cNotaVend	:=	SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
			nValor := 0
			
			dbSelectArea("SD2")
			While !Eof() .and. SD2->D2_FILIAL == (cAlias)->PA1_FILIAL .and.;
				SD2->D2_ENVELO+SD2->D2_CLIENV +SD2->D2_LOJENV == cNota
				
				#IFNDEF TOP
					If cPaisLoc <> "BRA" .and. Trim(SD2->D2_COD) <> Trim(GetMv("MV_SINAPRO"))
						nValor += SD2->D2_TOTAL				// Calcula valor faturado
					ElseIf cPaisLoc == "BRA"
						nValor += SD2->D2_TOTAL				// Calcula valor faturado
					Endif
				#ENDIF
				
				If !Empty(SD2->D2_PEDIDO)
					lPedido := .T.
				EndIf
				dbSkip()
			END
		Endif
	Endif
	
	#IFNDEF TOP
		dbSelectArea("PA2")// Itens do Envelope
		dbSetOrder(1)
		dbSeek((cAlias)->PA1_FILIAL+(cAlias)->PA1_ENVELO+(cAlias)->PA1_CODCLI+(cAlias)->PA1_LOJA)
		
		WHILE PA2->PA2_FILIAL == (cAlias)->PA1_FILIAL .AND. PA2->PA2_ENVELO == (cAlias)->PA1_ENVELO .AND.;
			PA2->PA2_CLIENT == (cAlias)->PA1_CODCLI	 .AND. PA2->PA2_LOJA   == (cAlias)->PA1_LOJA   .AND.;
			!EOF()
			
			nPrecif += (PA2->PA2_QUANT * PA2->PA2_VRUNIT) // Calcula Valor Precificado
			dbSkip()
		END
	#ENDIF
	
	// Verifica se o Envelope foi Enviado a Terceiros
	dbSelectArea("PA4")		//	Itens Guia Envelope p/ Terceiros
	dbSetOrder(2)     //	Filial+Envelope+Cliente+Loja+Guia
	dbSeek((cAlias)->PA1_FILIAL+(cAlias)->PA1_ENVELO+(cAlias)->PA1_CODCLI+(cAlias)->PA1_LOJA)
	
	IF PA4->PA4_ENVELO == (cAlias)->PA1_ENVELO		.AND.	PA4->PA4_CODCLI == (cAlias)->PA1_CODCLI .AND.;
		PA4->PA4_LOJA   == (cAlias)->PA1_LOJA
		
		cGuia := PA4->PA4_GUIA				// Numero da Guia
		
		dbSelectArea("PA3")					// Cabecalho Guia Envelope p/ Terceiros
		dbSetOrder(1)
		IF dbSeek(PA4->PA4_FILIAL+PA4->PA4_GUIA)
			
			// Filtra Local de Envio, So' para Envelopes enviados a Terceiros
			If	PA3->PA3_PRESTA < MV_PAR13 .OR. PA3->PA3_PRESTA > MV_PAR14
				dbSelectArea(cAlias)
				dbSkip()
				Loop
			Endif
			
			cLocEnv := PA3->PA3_PRESTA  			// Local de Envio (Prestador)
			dbSelectArea("SA2")
			dbSetOrder(1)
			cChavPesq	:=	KxRetFil("SA2","PA3->PA3_FILIAL")
			If	dbSeek(&(cChavPesq)+PA3->PA3_PRESTA)
				cDesEnv := SA2->A2_NREDUZ		   // Descricao Local de Envio
			ELSE
				cDesEnv := OemToAnsi(STR0128)
			ENDIF
		ELSE
			cLocEnv := ""  			//Space(06) - Marcelo L. Hruschka
		ENDIF
	ELSE
		cGuia   := ""		// Space(06) - Marcelo L. Hruschka
		cLocEnv := ""		// Space(06)
		cDesEnv := ""		// Space(15)
	ENDIF
	
	// Armazena Status do Envelope
	dbSelectArea("PC6")
	dbSetOrder(1)
	cChavPesq	:=	KxRetFil("PC6",cAlias+"->PA1_FILIAL")
	If	dbSeek(&(cChavPesq)+(cAlias)->PA1_FLGSTA)
		cStatus := SUBSTR(PC6->PC6_DESCRI,1,15)
	Else
		cStatus := OemToAnsi(STR0038) +	(cAlias)->PA1_FLGSTA
	Endif
	
	#IFDEF TOP
		nPrecif := (cAlias)->PRECIFIC
		nValor  := (cAlias)->VLSAIDA
	#ENDIF
	
	nPercent  := IIF(!Empty(cNota),IIF(lPedido,0,Round(((1-(nValor/nPrecif))*100),2)),0)
	nMaxPerc  := Val(Replicate("9",4))  //Tamanho maximo suportado pelo campo TRB_PERCENT
	If nPercent < 0 
	   nPercent := 0
	ElseIf nPercent > nMaxPerc
	   nPercent := nMaxPerc
	EndIf
	
	// Transfere dados para o arquivo temporario
	dbSelectArea("TRB")
	RecLock("TRB",.T.)
	TRB->FILIAL			:= (cAlias)->PA1_FILIAL
	TRB->CLIENTE    	:= (cAlias)->PA1_CODCLI
	TRB->LOJA       	:= (cAlias)->PA1_LOJA
	TRB->NOMECLI		:= (cAlias)->PA1_NOMCLI
	TRB->TELCLI			:= (cAlias)->PA1_TELCLI
	TRB->ENVELOPE   	:= (cAlias)->PA1_ENVELO
	TRB->GUIA 			:= cGuia
	TRB->FLGSTA     	:= cStatus
	
	#IFDEF TOP
		TRB->DTAINC  		:= StoD((cAlias)->PA1_DTAINC)
		TRB->DATPRE    	    := StoD((cAlias)->PA1_DTAPRE)
		TRB->DATPREC		:= StoD((cAlias)->PA1_DTPREC)
	#ELSE
		TRB->DTAINC  		:= (cAlias)->PA1_DTAINC
		TRB->DATPRE    	    := (cAlias)->PA1_DTAPRE
		TRB->DATPREC		:= (cAlias)->PA1_DTPREC
	#ENDIF
	
	TRB->VENDEDOR   	:= (cAlias)->PA1_VEND
	TRB->VENDFAT	 	:= cVendFat
	TRB->NOTA       	:= Subst(cNotaVend,1,TamSX3("F2_DOC")[1])
	TRB->SINAL      	:= (cAlias)->PA1_SINAL
	TRB->PRECIFIC   	:= nPrecif
	TRB->VLREFER    	:= nPrecif - (cAlias)->PA1_SINAL
	TRB->VLSAIDA     	:= nValor
	TRB->VLDESC      	:= IIF(!Empty(cNota),IIF(lPedido,0,nPrecif-nValor),0)	//IIF(!Empty(cNota),SF2->F2_DESCONT,0)
	TRB->PERCENT    	:= nPercent	
	TRB->LOCENV			:= cLocEnv
	TRB->DESENV			:= cDesEnv
	TRB->CODMOT			:= (cAlias)->PA1_CODMOT
	TRB->DATFAT			:= dDatFat
	MsUnlock("TRB")
	
	lPedido := .F.
	dbSelectArea(cAlias)
	dbSkip()
END


// Direciona a impressao para o grupo correto
//
dbSelectArea("TRB")
IF TRB->(RECCOUNT()) = 0
	MsgBox(STR0010,STR0011,"ALERT")
ELSE
	RptStatus({|| DetRel()})
ENDIF

dbSelectArea("TRB")
TRB->(dbCloseArea())

FErase(cNomArq+".DBF")
If !Empty(cNomInd)
	FErase(cNomInd+OrdBagExt())
EndIf

#IFDEF TOP
	dbSelectArea("QRY")
	QRY->(dbCloseArea())
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa o filtro, retornando para ordem 1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("PA1")
dbSelectArea("PA1")
dbClearFilter()
dbSetOrder(1)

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

Local I

Private	cFilAtu, dDatAtu, cCliAtu
Private  nTipo := 15
Private	aTotais	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa o indice temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
cNomInd   := CriaTrab(NIL, .F.)
cIndChave := IIF(aReturn[8] == 1,"FILIAL+CLIENTE+ENVELOPE","DTOS(DATPRE)+FILIAL+CLIENTE+ENVELOPE")
IndRegua("TRB", cNomInd, cIndChave,,,STR0007)  // Organizando arquivo temporario
dbClearIndex()
dbSetIndex(cNomInd+OrdBagExt())


dbGoTop()

SetRegua(RecCount())

// Matriz aTotais - Totalizacoes nas Quebras
// Colunas:	1-Sinal / 2-Precif / 3-Refer / 4-Saida / 5-Desconto / 6-Envelope
// Linhas:  1-Data / 2-Filial / 3-Cliente / 4-Total Geral

AADD(aTotais,{0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0})

cCabec1    := IIF(mv_par19 == 1, STR0006, STR0033)
cCabec2	  := IIF(mv_par19 == 1, STR0007, STR0034)

// Variaveis utilizadas para determinar as Quebras

cFilAtu	:=	TRB->FILIAL
dDatAtu	:=	DtoC(TRB->DATPRE)
cCliAtu	:=	TRB->CLIENTE + TRB->LOJA

WHILE !EOF()
	
	IncRegua()
	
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
	
	@ li,000 PSAY TRB->FILIAL
	@ li,003 PSAY TRB->CLIENTE
	@ li,009 PSAY "-"
	@ li,010 PSAY TRB->LOJA
	@ li,013 PSAY SUBS(TRB->NOMECLI,1,17)
	@ li,031 PSAY TRB->TELCLI
	@ li,046 PSAY TRB->ENVELOPE
	@ li,057 PSAY SUBS(TRB->FLGSTA,1,15)
	@ li,078 PSAY DtoC(TRB->DTAINC)
	@ li,087 PSAY DtoC(TRB->DATPRE)
	
	If mv_par19 == 1  // So Imprime quando Tipo de Relatorio = "Situacao Atual"
		@ li,096 PSAY DtoC(TRB->DATPREC)
	Endif
	
	@ li,105 PSAY TRB->VENDEDOR
	
	If mv_par19 == 1  // So Imprime quando Tipo de Relatorio = "Situacao Atual"
		@ li,112 PSAY TRB->VENDFAT
		@ li,119 PSAY TRB->NOTA
		If cPaisLoc == "BRA"
			@ li,126 PSAY TRB->SINAL  	   PICTURE cPict2
			@ li,136 PSAY TRB->PRECIFIC   	PICTURE cPict
			@ li,148 PSAY TRB->VLREFER 			PICTURE cPict
			@ li,160 PSAY TRB->VLSAIDA 		PICTURE cPict
			@ li,172 PSAY TRB->VLDESC  			PICTURE cPict2
			@ li,186 PSAY TRB->GUIA
			@ li,193 PSAY TRB->LOCENV
			@ li,200 PSAY TRB->DESENV
			@ li,217 PSAY TRB->CODMOT
		Else
			@ li,132 PSAY TRB->SINAL  	   PICTURE cPict2
			@ li,143 PSAY TRB->PRECIFIC   	PICTURE cPict
			@ li,155 PSAY TRB->VLREFER 			PICTURE cPict
			@ li,167 PSAY TRB->VLSAIDA 		PICTURE cPict
			@ li,180 PSAY TRB->VLDESC	  		PICTURE cPict2
			@ li,191 PSAY TRB->GUIA
			@ li,198 PSAY TRB->LOCENV
			@ li,205 PSAY Substr(TRB->DESENV,1,11)
			@ li,217 PSAY TRB->CODMOT
		Endif
	Endif
	
	li++
	
	//ÚÄÄÄÄÄÄÄÄ¿
	//³Totaliza³
	//ÀÄÄÄÄÄÄÄÄÙ
	For I:= 1 To 4
		aTotais[I,1]	:=	aTotais[I,1]	+	TRB->SINAL		//	Totaliza Sinal
		aTotais[I,2]	:=	aTotais[I,2]	+	TRB->PRECIFIC 	// Totaliza Precificacao
		aTotais[I,3]	:=	aTotais[I,3]	+	TRB->VLREFER	 	//	Totaliza Vlr Referencia
		aTotais[I,4]	:=	aTotais[I,4]	+	TRB->VLSAIDA	//	Totaliza Vlr Saida
		aTotais[I,5]	:=	aTotais[I,5]	+	TRB->VLDESC			//	Totaliza Desconto
		aTotais[I,6]	:=	aTotais[I,6]	+	1					//	Totaliza Qtd Envelopes
	Next
	
	dbSkip()
	
	IF aReturn[8] == 1
		If	cFilAtu	<>	TRB->FILIAL	 .OR. Eof()
			Kx260Sub("CLIENTE")
			Kx260Sub("FILIAL")
			li++
		ElseIf	cCliAtu	<>	TRB->CLIENTE+TRB->LOJA
			Kx260Sub("CLIENTE")
			li++
		Endif
	ElseIf	aReturn[8] == 2
		If	dDatAtu	<>	DtoC(TRB->DTAINC)	.OR. Eof()
			Kx260Sub("CLIENTE")
			Kx260Sub("FILIAL")
			Kx260Sub("DATA")
			li++
		ElseIf 	cFilAtu	<>	TRB->FILIAL
			Kx260Sub("CLIENTE")
			Kx260Sub("FILIAL")
			li++
		ElseIf	cCliAtu	<>	TRB->CLIENTE+TRB->LOJA
			Kx260Sub("CLIENTE")
			li++
		Endif
	Endif
END

IF li >= 55
	cabec(cTitulo,cCabec1,cCabec2,Nomeprog,cTamanho,nTipo)
	li := PROW() + 1		//8
ENDIF

Kx260Sub("GERAL")

Roda(0,"",cTamanho)

#IFNDEF TOP
	Set Filter To
#ENDIF

If aReturn[5] == 1
	Set Printer To
	COMMIT
	ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

RETURN(nil)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx260Sub | Kelly Christine Lopes      | Data    26/01/2001 |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao de Quebras e Totalizadores.                      |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx260Sub(cParam)

Local	cTipoQuebra	:=	cParam
Local	nPosQuebra	:=	0
Local   I
li++

If	cTipoQuebra	$	"FILIAL"
	@ li,000 PSAY OemToAnsi(STR0025)	// "Total Filial : "
	@ li,020 PSAY cFilAtu
	@ li,048 PSAY aTotais[2,6]  	PICTURE "999,999"
	If mv_par19 == 1	//	Analitico
		If cPaisLoc == "BRA"
			@ li,126 PSAY aTotais[2,1]	PICTURE cPict2
			@ li,136 PSAY aTotais[2,2]	PICTURE cPict
			@ li,148 PSAY aTotais[2,3]  PICTURE cPict
			@ li,160 PSAY aTotais[2,4]	PICTURE cPict
			@ li,172 PSAY aTotais[2,5]	PICTURE cPict2
		Else
			@ li,132 PSAY aTotais[2,1]	PICTURE cPict2
			@ li,143 PSAY aTotais[2,2]	PICTURE cPict
			@ li,155 PSAY aTotais[2,3]  PICTURE cPict
			@ li,167 PSAY aTotais[2,4]	PICTURE cPict
			@ li,180 PSAY aTotais[2,5]	PICTURE cPict2
		Endif
	Endif
	cFilAtu		:=	TRB->FILIAL
	nPosQuebra	:=	2
ElseIf	cTipoQuebra $ "DATA"
	@ li,000 PSAY OemToAnsi(STR0026)	//	"Total Dia    : "
	@ li,020 PSAY dDatAtu
	@ li,048 PSAY aTotais[1,6]  	PICTURE "999,999"
	If mv_par19 == 1	//	Analitico
		If cPaisLoc == "BRA"
			@ li,126 PSAY aTotais[1,1]  PICTURE cPict2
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
	Endif
	dDatAtu		:=	DtoC(TRB->DATPRE)
	nPosQuebra	:=	1
ElseIf	cTipoQuebra $ "CLIENTE"
	@ li,000 PSAY OemToAnsi(STR0024)	// "Total Cliente: "
	@ li,020 PSAY Subst(cCliAtu,1,6) + "-" + Subst(cCliAtu,7,3)
	@ li,048 PSAY aTotais[3,6]  	PICTURE "999,999"
	If mv_par19 == 1	//	Analitico
		If cPaisLoc == "BRA"
			@ li,126 PSAY aTotais[3,1]  PICTURE cPict2
			@ li,136 PSAY aTotais[3,2]	PICTURE cPict
			@ li,148 PSAY aTotais[3,3]  PICTURE cPict
			@ li,160 PSAY aTotais[3,4]	PICTURE cPict
			@ li,172 PSAY aTotais[3,5]	PICTURE cPict2
		Else
			@ li,132 PSAY aTotais[3,1]	PICTURE cPict2
			@ li,143 PSAY aTotais[3,2]	PICTURE cPict
			@ li,155 PSAY aTotais[3,3]  PICTURE cPict
			@ li,167 PSAY aTotais[3,4]	PICTURE cPict
			@ li,180 PSAY aTotais[3,5]	PICTURE cPict2
		Endif
	Endif
	cCliAtu		:=	TRB->CLIENTE + TRB->LOJA
	nPosQuebra	:=	3
ElseIf	cTipoQuebra $ "GERAL"
	@ li,000 PSAY OemToAnsi(STR0027)	//	"TOTAL GERAL :"
	@ li,048 PSAY aTotais[4,6]  	PICTURE "999,999"
	If mv_par19 == 1	//	Analitico
		If cPaisLoc == "BRA"
			@ li,126 PSAY aTotais[4,1]	PICTURE cPict2
			@ li,136 PSAY aTotais[4,2]	PICTURE cPict
			@ li,148 PSAY aTotais[4,3]  PICTURE cPict
			@ li,160 PSAY aTotais[4,4]	PICTURE cPict
			@ li,172 PSAY aTotais[4,5]	PICTURE cPict2
		Else
			@ li,132 PSAY aTotais[4,1]	PICTURE cPict2
			@ li,143 PSAY aTotais[4,2]	PICTURE cPict
			@ li,155 PSAY aTotais[4,3]  PICTURE cPict
			@ li,167 PSAY aTotais[4,4]	PICTURE cPict
			@ li,180 PSAY aTotais[4,5]	PICTURE cPict2
		Endif
	Endif
	nPosQuebra	:=	5
Endif
li++

// Zera Totalizadores Parciais
For I:=	1	To 6
	aTotais[nPosQuebra,I] := 0
Next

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

LOCAL nFor1, nFor2
LOCAL aPerg

//+--------------------------------------------+
//| Parametros do programa                     |
//| "Da Loja				   	 "MV_PAR01"    |
//| "Ate a Loja          "		 "MV_PAR02"    |
//| "Do Cliente          "		 "MV_PAR03"    |
//| "Da Loja             "		 "MV_PAR04"    |
//| "Ate o Cliente       "		 "MV_PAR05"    |
//| "Ate a Loja          "		 "MV_PAR06"    |
//| "Da Data Captacao    "		 "MV_PAR07"    |
//| "Ate Data Captacao   "		 "MV_PAR08"    |
//| "Da Data Precific.   "		 "MV_PAR09"    |
//| "Ate Data Precific.  "		 "MV_PAR10"    |
//| "Do Envelope         "		 "MV_PAR11"    |
//| "Ate o Envelope      "		 "MV_PAR12"    |
//| "Do Local de Envio   "		 "MV_PAR13"	   |
//| "Ate o Local de Envio"		 "MV_PAR14"	   |
//| "Do Vendedor         "		 "MV_PAR15"	   |
//| "Ate o Vendedor      "		 "MV_PAR16"	   |
//| "Da Vend.da Captacao "		 "MV_PAR17"	   |
//| "Ate Vend.da Captacao"		 "MV_PAR18"	   |
//| "Modelo              "       "MV_PAR19"	   |
//| "Status              "       "MV_PAR20"	   |
//| "Consid. Data Fatur? "       "MV_PAR21"	   |
//| "Data Faturam.  De ? "       "MV_PAR22"	   |
//| "Data Faturam.  Ate? "       "MV_PAR23"	   |
//+--------------------------------------------+

aPerg := {}

AADD(aPerg,{cPerg,"01",STR0101,STR0101,STR0101,"MV_CH1","C",02,0	,0,"G",""									,"mv_par01",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"02",STR0102,STR0102,STR0102,"MV_CH2","C",02,0	,0,"G","(mv_par02>=mv_par01)"			,"mv_par02",""			,""		,""		,"ZZ"				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"03",STR0103,STR0103,STR0103,"MV_CH3","C",06,0	,0,"G",""									,"mv_par03",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"	,""})
AADD(aPerg,{cPerg,"04",STR0120,STR0120,STR0120,"MV_CH4","C",02,0	,0,"G",""									,"mv_par04",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"05",STR0104,STR0104,STR0104,"MV_CH5","C",06,0	,0,"G","(mv_par05>=mv_par03)"			,"mv_par05",""			,""		,""		,"ZZZZZZ"		,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"	,""})
AADD(aPerg,{cPerg,"06",STR0121,STR0121,STR0121,"MV_CH6","C",02,0	,0,"G","(mv_par06>=mv_par04)"			,"mv_par06",""			,""		,""		,"ZZ"				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"07",STR0105,STR0105,STR0105,"MV_CH7","D",08,0	,0,"G",""									,"mv_par07",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"08",STR0106,STR0106,STR0106,"MV_CH8","D",08,0	,0,"G","(mv_par08>=mv_par07)"			,"mv_par08",""			,""		,""		,Lastday()		,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"09",STR0107,STR0107,STR0107,"MV_CH9","D",08,2	,0,"G",""									,"mv_par09",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"10",STR0108,STR0108,STR0108,"MV_CHA","D",08,2	,0,"G","(mv_par10>=mv_par09)"			,"mv_par10",""			,""		,""		,Lastday()		,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"11",STR0109,STR0109,STR0109,"MV_CHB","C",10,0	,0,"G",""									,"mv_par11",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"PA1"	,""})
AADD(aPerg,{cPerg,"12",STR0110,STR0110,STR0110,"MV_CHC","C",10,0	,0,"G","(mv_par12>=mv_par11)"			,"mv_par12",""			,""		,""		,"ZZZZZZZZZZ"	,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"PA1"	,""})
AADD(aPerg,{cPerg,"13",STR0111,STR0111,STR0111,"MV_CHD","C",06,0	,0,"G",""									,"mv_par13","" 		,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA2"	,""})
AADD(aPerg,{cPerg,"14",STR0112,STR0112,STR0112,"MV_CHE","C",06,0	,0,"G","(mv_par14>=mv_par13)"			,"mv_par14",""			,""		,""		,"ZZZZZZ"		,"",""  				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA2"	,""})
AADD(aPerg,{cPerg,"15",STR0113,STR0113,STR0113,"MV_CHF","C",06,0	,0,"G",""									,"mv_par15",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
AADD(aPerg,{cPerg,"16",STR0114,STR0114,STR0114,"MV_CHG","C",06,0	,0,"G","(mv_par16>=mv_par15)"			,"mv_par16",""			,""		,""		,"ZZZZZZ"		,"",""  				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
AADD(aPerg,{cPerg,"17",STR0115,STR0115,STR0115,"MV_CHH","C",06,0	,0,"G",""									,"mv_par17",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
AADD(aPerg,{cPerg,"18",STR0116,STR0116,STR0116,"MV_CHI","C",06,0	,0,"G","(mv_par18>=mv_par17)"			,"mv_par18",""			,""		,""		,"ZZZZZZ"		,"",""  				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
AADD(aPerg,{cPerg,"19",STR0117,STR0117,STR0117,"MV_CHJ","C",01,0	,0,"C",""									,"mv_par19",STR0122	,STR0122,STR0122	,""				,"",STR0129	,STR0129	,STR0129	,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"20",STR0118,STR0118,STR0118,"MV_CHK","C",05,0	,0,"G","CKSIT()"							,"mv_par20",""       ,"*"		,""		,""				,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"21",STR0123,STR0123,STR0123,"MV_CHL","C",01,0	,0,"C",""									,"mv_par21",STR0126	,STR0126	,STR0126	,""				,"",STR0127			,STR0127	,STR0127	,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"22",STR0124,STR0124,STR0124,"MV_CHM","D",08,0	,0,"G",""									,"mv_par22",""			,""		,""		,""				,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
AADD(aPerg,{cPerg,"23",STR0125,STR0125,STR0125,"MV_CHN","D",08,0	,0,"G","(mv_par23>=mv_par22)"			,"mv_par23",""			,""		,""		,Lastday()		,"",""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})

ValidPerg(aPerg,"KEXR26")

Return(Nil)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | LastDay   |Autor  TI1469 - Paulo Felix | Data    02/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao |                                                            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Lastday()

Local cData

cData := "31/12/"+Subs(Strzero(Year(Date()),4),-2,2)

Return (cData)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | CKSIT     |Autor  TI1469 - Paulo Felix | Data    02/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao |                                                            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function CKSIT()

Local lRet 	:=	.T.
Local nFor 	:=	0
Local cSit 	:=	Alltrim(MV_PAR20)
Local cOpc 	:=	STR0037+CHR(13)

DbSelectArea("PC6")
If cSit = "*"
	Return (lRet)
Endif

For nFor = 1 to Len(cSit)
	DbGotop()
	If !Dbseek(xFilial()+Subs(cSit,nFor,1))
		lRet := .F.
	Endif
Next

If !lRet
	DbGotop()
	While !Eof()
		cOpc += "("+PC6->PC6_STATUS+") "+PC6->PC6_DESCRI+Chr(13)
		DbSkip()
	End
	cOpc += "(*) TODOS"
	MsgAlert(cOpc,STR0036)// Todos / Erro no parametro Status
Endif

Return(lRet)

Static Function MontaIn(_cString)
Local _cRet  := "'"
Local _nCont := 0
Local _cPos

For _nCont := 1 To Len(Alltrim(_cString))
	_cPos := Substr(_cString,_nCont,1)
	_cRet += _cPos + "'"
	
	If _nCont <> Len(Alltrim(_cString))
		_cRet += ",'"
	EndIf
Next
Return(_cRet)
