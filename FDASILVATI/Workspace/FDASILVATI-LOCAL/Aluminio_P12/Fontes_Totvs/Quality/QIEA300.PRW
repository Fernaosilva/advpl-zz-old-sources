#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#INCLUDE "QIEA300.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Qiea300  ³ Autor ³ Marcos Cesar          ³ Data ³ 20/11/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Solicitacao p/ Permissao de Uso da Entrada.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Qiea300()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico (Windows)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³STR       ³ Ultimo utilizado: 20                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³15/04/99³------³ Inclusao da Loja do Fornecedor           ³±±
±±³Vera        ³15/07/99³------³ Permite exclusao permissao em aberto     ³±±
±±³Paulo Emidio³17/07/00³------³ Substituicao da chamada da funcao        ³±±
±±³            ³        ³      ³ QIEXDEER pela qRetApeNom.                ³±±
±±³Paulo Emídio³16/08/00³Melhor³ Revisao e compatibilizacao da funcao     ³±±
±±³            ³        ³      ³ CTOD().                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Qiea300()
Local aCores := { { "A200BtVm()","BR_VERMELHO"}  ,; // Laudo nao Aprovado
				  { "A200BtAZ()","BR_AZUL"    } }	 // P.U. Aprovada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := {{STR0001, "AxPesqui"  ,0,1},; // "Pesquisar"
					{STR0002, "A300Visual",0,2},;  // "Visualizar"
					{STR0003, "A300Permis",0,3}}   // "peRmissao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0004  // "Cadastro de Entradas"
Private cFilMat   := cFilAnt 
Private lNFQEL    := IIF(QEL->(FieldPos('QEL_NTFISC')) > 0,.t.,.f.)
Private cMatCod   := QA_Usuario()[3] 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a Funcao de Browse.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(6,1,22,75,"QEK",,,,,,aCores)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300Permis ³ Autor ³ Marcos Cesar        ³ Data ³ 20/11/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permissao de Uso da Entrada.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300Permis(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300Permis(cAlias,nReg,nOpc)
Local aCamposTRB
Local oDlg
Local oGetd
Local oBtn2
Local nA         := 0
Local nB         := 0
Local cCampo     := ""
Local cArqTRB    := ""
Local cIndTRB    := ""
Local cChave     := ""
Local cEspecie   := "Inclusao"
Local lAltera    := .F.
Local cSeek      := ""

If (A200BtVm() .Or. A200BtAz()) .And. A310Filtro()
	lAltera := .T.
Endif

If ! (lAltera)		// registro nao acessavel
	Help(" ",1,"A310NOPER")
	Return
Endif

Private Inclui      := .F.
Private aQF3        := {}  // Array dos Destinatarios por Permissao de Uso
Private oQF3
Private bQF3Line           // Code Block de dados dos Documentos usado no browser.
Private aTela[0][0]
Private aGets[0]
Private nUsado      := 0
Private aHeader     := {}
Private aCols       := {}
Private nPosPermis  := 0
Private nPosStatus  := 0
Private nPosDescSt  := 0
Private nPosQualid  := 0
Private nPosNomQld  := 0
Private nPosFilMat  := 0
Private nPosNomMat  := 0
Private nPosMatEmi  := 0
Private nPosDepMat  := 0
Private nOpca       := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array contendo os Campos do Arquivo de Trabalho.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCamposTRB := {{ "NUMERO", "C",  6, 0 },;  // Numero da Permissao de Uso
					{ "NOME"  , "C", 30, 0 },;  // Nome do Destinatario
					{ "DEPTO" , "C", 25, 0 },;  // Departamento do Destinatario
					{ "PENDEN", "C",  1, 0 },;  // Pendente (Sim / Nao)
					{ "STATUS", "C",  1, 0 },;  // Status (Em Analise / Aprovado / Reprovado)
					{ "DTGERA", "D",  8, 0 },;  // Data da Geracao
					{ "HRGERA", "C",  5, 0 },;  // Horario da Geracao
					{ "DTBAIX", "D",  8, 0 },;  // Data da Baixa
					{ "HRBAIX", "C",  5, 0 },;  // Horario da Baixa
					{ "FILMAT", "C",  2, 0 },;  // Filial do Usuario
					{ "MAT"   , "C",  6, 0 }}   // Codigo do Usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCamposTRB, .T.)

dbUseArea(.T.,,cArqTRB,"TRB",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndTRB := CriaTrab(Nil, .F.)
cChave  := "NUMERO"

IndRegua("TRB",cIndTRB,cChave,,,"Criando Indice...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("QF2")

While !Eof() .And. SX3->X3_ARQUIVO == "QF2"
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL                .And.;
		SX3->X3_CAMPO <> "QF2_FORNEC" .And. SX3->X3_CAMPO <> "QF2_PRODUT" .And.;
		SX3->X3_CAMPO <> "QF2_DTENTR" .And. SX3->X3_CAMPO <> "QF2_LOTE  " .And.;
		SX3->X3_CAMPO <> "QF2_LOJFOR" 

		nUsado := nUsado + 1

		Aadd(aHeader, { AllTrim(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE,;
							 SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID,;
							 SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT })
	EndIf

	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica a Posicao de alguns campos no aHeader.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosPermis := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_NUMERO" })
nPosStatus := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_STATUS" })
nPosDescSt := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_DESCST" })
nPosQualid := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_MATQLD" })
nPosNomQld := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_NOMQLD" })
nPosFilMat := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_FILMAT" })
nPosMatEmi := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_MAT" })
nPosNomMat := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_NOMMAT" })
nPosDepMat := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_DEPTOE" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ler o Arquivo QF2 (Permissao de Uso), conforme Status, p/    ³
//³ Alimentar o aCols.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
	Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

If Found()
	While QF2->QF2_FILIAL == xFilial("QF2")  .And. QF2->QF2_FORNEC == QEK->QEK_FORNEC .And.;
			QF2->QF2_LOJFOR == QEK->QEK_LOJFOR .And. ;
			QF2->QF2_PRODUT == QEK->QEK_PRODUT .And. QF2->QF2_DTENTR == QEK->QEK_DTENTR .And.;
			QF2->QF2_LOTE   == QEK->QEK_LOTE   .And. !Eof()
		Aadd(aCols, Array(Len(aHeader) + 1))

		For nA := 1 To Len(aHeader)
			cCampo := Alltrim(aHeader[nA,2])

			If aHeader[nA,10] # "V"
				aCols[Len(aCols)][nA] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nA] := CriaVar(cCampo)
			EndIf
		Next nA

		aCols[Len(aCols)][Len(aHeader)+1] := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo SX5 (Tabelas) p/ Obter a Descricao do ³
		//³ Status.                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX5")
		dbSeek(xFilial("SX5") + "Q9" + aCols[Len(aCols)][nPosStatus])

		aCols[Len(aCols)][nPosDescSt] := Subs(X5Descri(),1,15)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Lˆ o Arquivo QF3 (Permissao de Uso Destinatarios) p/ Alimen- ³
		//³ tar o Arquivo de Trabalho.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A300LerQF3()

		dbSelectArea("QF2")
		dbSkip()
	End
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aCols, Array(Len(aHeader) + 1))

	For nA := 1 To Len(aHeader)
		cCampo := Alltrim(aHeader[nA,2])

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array de 1 elemento vazio.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If     aHeader[nA,8] == "C"
			aCols[1][nA] := Space(aHeader[nA,4])

		ElseIf aHeader[nA,8] == "N"
			aCols[1][nA] := 0

		ElseIf aHeader[nA,8] == "D"
			aCols[1][nA] := Ctod("  /  /  ")

		ElseIf aHeader[nA,8] == "M"
			aCols[1][nA] := ""

		Else
			aCols[1][nA] := .F.
		EndIf

		If aHeader[nA,10] == "V"
			aCols[1][nA] := CriaVar(cCampo)
		EndIf
	Next nA

	aCols[1][Len(aHeader)+1] := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permissao de Uso.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg FROM 0,0 TO 20.2,80 TITLE STR0005 OF oMainWnd  // "Manutencao de Permissao de Uso"

	@ 20,3 TO 103,270 LABEL STR0006 OF oDlg PIXEL  // "Permissao de Uso"

	oGetd := MSGetDados():New(30,6,95,260,nOpc,"A300LinOk","A300TudOk",,.T.,,1)

	DEFINE SBUTTON oBtn2	FROM 25,280 TYPE 4 ENABLE OF oDlg ACTION A300SeeQF3()
	oBtn2:cToolTip := STR0007		// "Destinatarios"

ACTIVATE MSDIALOG oDlg CENTERED  ON INIT EnchoiceBar(oDlg,{||nOpca:=1,if(oGetd:TudoOk(),oDlg:End(),nOpca := 0)},{||nOpca:=2,oDlg:End()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Permissao de Uso e Destinatarios.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Arquivo QF2 (Permissao de Uso).                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nA := 1 To Len(aCols)
		If !aCols[nA,Len(aHeader)+1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ‚ uma nova Permissao de Uso.                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QF2")
			dbSetOrder(1)
			dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aCols[nA][nPosPermis])
	
			If !Found()
				RecLock("QF2", .T.)
	
				QF2->QF2_FILIAL := xFilial("QF2")
				QF2->QF2_FORNEC := QEK->QEK_FORNEC
				QF2->QF2_LOJFOR := QEK->QEK_LOJFOR
				QF2->QF2_PRODUT := QEK->QEK_PRODUT
				QF2->QF2_DTENTR := QEK->QEK_DTENTR
				QF2->QF2_LOTE   := QEK->QEK_LOTE
				QF2->QF2_NUMERO := aCols[nA][nPosPermis]
				QF2->QF2_FILQLD := xFilial("QAA")
	
				For nB := 1 To Len(aHeader)
					If aHeader[nB][2] == "QF2_NUMERO"
						Loop
					EndIf
	
					cCampo := Alltrim(aHeader[nB][2])
	
					FieldPut(FieldPos(cCampo), aCols[nA][nB])
				Next nB
				MsUnLock()
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apaga indicacao da P.U. anterior encerrada, se houver ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("QEL")
				If lNFQEL
					dbSetOrder(3)          
					cSeek := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_NTFISC+QEK_SERINF+QEK_ITEMNF+QEK_TIPONF+dTos(QEK_DTENTR)+QEK_LOTE)  
				Else
					dbSetOrder(1)          
					cSeek := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+dTos(QEK_DTENTR)+QEK_LOTE)
				EndIf
				If dbSeek(xFilial("QEL")+cSeek+Space(TamSx3("QEL_LABOR")[1]))
					RecLock("QEL", .F.)
					QEL->QEL_NUMPER := Space(TamSX3("QEL_NUMPER")[1])
					MsUnLock()
				EndIf	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os Destinatarios das Permissoes de Uso. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("TRB")
				dbSeek(aCols[nA][nPosPermis])
	
				While !Eof() .And. TRB->NUMERO == aCols[nA][nPosPermis]
					dbSelectArea("QF3")
	
					RecLock("QF3", .T.)
	
					QF3->QF3_FILIAL := xFilial("QF3")
					QF3->QF3_FORNEC := QEK->QEK_FORNEC
					QF3->QF3_LOJFOR := QEK->QEK_LOJFOR
					QF3->QF3_PRODUT := QEK->QEK_PRODUT
					QF3->QF3_DTENTR := QEK->QEK_DTENTR
					QF3->QF3_LOTE   := QEK->QEK_LOTE
					QF3->QF3_NUMERO := TRB->NUMERO
					QF3->QF3_DEPTO  := TRB->DEPTO
					QF3->QF3_PENDEN := TRB->PENDEN
					QF3->QF3_STATUS := TRB->STATUS
					QF3->QF3_DTGERA := TRB->DTGERA
					QF3->QF3_HRGERA := TRB->HRGERA
					QF3->QF3_DTBAIX := TRB->DTBAIX
					QF3->QF3_HRBAIX := TRB->HRBAIX
					QF3->QF3_FILMAT := TRB->FILMAT
					QF3->QF3_MAT    := TRB->MAT
	
					MsUnLock()
	
					dbSelectArea("TRB")
					dbSkip()
				EndDo
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Solicita o Motivo da Inclusao da Permissao de Uso.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A300Motivo(cEspecie)
			EndIf
		Else	
			dbSelectArea("QF2")
			dbSetOrder(1)
			If dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
					Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aCols[nA][nPosPermis])
				RecLock("QF2",.F.)
				dbDelete()
				MsUnLock()

				dbSelectArea("QF3")
				dbSetOrder(1)
				cChave := xFilial("QF3")+QF2->QF2_FORNEC+QF2->QF2_LOJFOR+QF2->QF2_PRODUT+;
					Dtos(QF2->QF2_DTENTR)+QF2->QF2_LOTE+QF2->QF2_NUMERO
				If dbSeek(cChave)
					While QF3_FILIAL+QF3_FORNEC+QF3_LOJFOR+QF3_PRODUT+Dtos(QF3_DTENTR)+;
							QF3_LOTE+QF3_NUMERO == cChave .And. !Eof()
						RecLock("QF3",.F.)	
						dbDelete()
						MsUnLock()
						dbSkip()
					EndDo
				EndIf
					
				// Exclui o texto referente ao Motivo da Permissao
				QA_DelTxt(QF2->QF2_CHAVE,"Inclusao","QF2")
				
				// Exclui no TRB
				dbSelectArea("TRB")
				If dbSeek(QF2->QF2_NUMERO)
					While TRB_NUMERO == QF2->QF2_NUMERO .And. !Eof()
						dbDelete()
						dbSkip()
					EndDo
				EndIf	
			EndIf	
		EndIf
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o Arquivo de Trabalho.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

Ferase(cArqTrb + GetDBExtension())
Ferase(cIndTrb + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o Arquivo da Mbrowse.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300SeeQF3 ³ Autor ³ Marcos Cesar        ³ Data ³ 16/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Destinatarios da Permissao de Uso da Entrada.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300SeeQF3()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300SeeQF3()

Local oDlgQF3
Local cQF3
Local oBtn1

If Empty(aCols[n][nPosPermis])
	MsgAlert(STR0008, STR0007) // "Nao existe Permissao de Uso cadastrada"###"Destinatarios"
	Return Nil
EndIf

If Empty(aCols[n][nPosQualid])
	MsgAlert(STR0009, STR0007) // "Usuario da Qualidade Nao Cadastrado"###"Destinatarios"
	Return Nil
EndIf

aQF3 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona os Destinatarios que pertencem … Permissao de Uso. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbSeek(aCols[n][nPosPermis])

While !Eof() .And. TRB->NUMERO == aCols[n][nPosPermis]
	Aadd(aQF3, { TRB->NOME, TRB->DEPTO, TRB->PENDEN, TRB->DTGERA, TRB->DTBAIX,;
					 TRB->FILMAT, TRB->MAT, TRB->DEPTO, TRB->NUMERO, TRB->HRGERA,;
					 TRB->HRBAIX, TRB->STATUS })

	dbSelectArea("TRB")
	dbSkip()
End

If Empty(aQF3)
	Aadd(aQF3, Array(12))

	aQF3[1][01] := Space(30)
	aQF3[1][02] := Space(25)
	aQF3[1][03] := Space(1)
	aQF3[1][04] := Space(14)
	aQF3[1][05] := Space(14)
	aQF3[1][06] := Space(FWSizeFilial())	//Space(2)
	aQF3[1][07] := Space(6)
	aQF3[1][08] := Space(9)
	aQF3[1][09] := aCols[n][nPosPermis]
	aQF3[1][10] := Space(5)
	aQF3[1][11] := Space(5)
	aQF3[1][12] := Space(1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o Code Block de Dados p/ Apresentacao no Browser dos ³
//³ Destinatarios.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bQF3Line := { || {If(Len(aQF3) > 0, aQF3[oQF3:nAt,1], CriaVar("QAA_NOME")),;
						If(Len(aQF3) > 0, aQF3[oQF3:nAt,2], CriaVar("QAD_DESC")) }}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Destinatarios da Permissao de Entrada.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgQF3 FROM 0,0 TO 20.2,80 TITLE STR0010 OF oMainWnd  // "Manutencao de Destinatarios"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra a Janela de Destinatarios.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 20,3 TO 100,270 LABEL STR0007 OF oDlgQF3 PIXEL  // "Destinat rios"

	@ 30,6  LISTBOX oQF3 ;
				VAR cQF3 ;
				FIELDS ;
				HEADER TitSX3("QAA_NOME")[1],;
						TitSX3("QAD_DESC")[1] ;
				SIZE 260,67 OF oDlgQF3 PIXEL

	oQF3:SetArray(aQF3)
	oQF3:bLine := bQF3Line

	DEFINE SBUTTON oBtn1	FROM 25,280 TYPE 1 ENABLE OF oDlgQF3 ACTION oDlgQF3:End()
	oBtn1:cToolTip := STR0011  // "Retornar"

ACTIVATE MSDIALOG oDlgQF3 CENTERED

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300Visual ³ Autor ³ Marcos Cesar        ³ Data ³ 20/11/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizacao da Entrada.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := A300Visual(ExpC1,ExpN2,ExpN3,ExpA1,ExpA2)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN2 = Numero do registro                                 ³±±
±±³          ³ ExpN3 = Numero da opcao selecionada                        ³±±
±±³          ³ ExpA1 = Array contendo campos a serem mostrados            ³±±
±±³          ³ ExpA2 = Array limitando campos a serem aceitos com Get     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 = Opcao Devolvida pela Funcao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300Visual(cAlias,nReg,nOpc)
Local nOpcB  := 0
Local bCampo := { |nCPO| Field(nCPO) },i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]

dbSelectArea("QEK")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a Integridade dos Campos de Bancos de Dados.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 To FCount()
	M->&(Eval(bCampo,i)) := FieldGet(i)
Next i

M->QEK_DESFOR := QIEXDeFo(M->QEK_FORNEC, M->QEK_LOJFOR, 1)
M->QEK_DESPRO := QIEXDePr(M->QEK_PRODUT)
M->QEK_DUNMED := QA_DESUM(M->QEK_UNIMED)
M->QEK_UNIAMO := A200UnAm(M->QEK_UNIMED,.F.)
M->QEK_NOMSOL := QA_NUSR(M->QEK_FILMAT,M->QEK_SOLIC,.F.,"A")
M->QEK_INSCER := A200DICL(M->QEK_VERIFI,.F.)
M->QEK_RIAI   := A200RIAI(1)
M->QEK_VARIAI := A200RIAI(2)
M->QEK_LAUDO  := Space(5)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia p/ Processamento dos Gets.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	EnChoice(cAlias,nReg,nOpc,,,,,,,3,,,,,,.T.)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcB := 2,oDlg:End()},{|| nOpcB := 1,oDlg:End()})

Return nOpcB

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300LerQF3 ³ Autor ³ Marcos Cesar        ³ Data ³ 23/10/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ler os Registros de Destinatarios no arquivo QF3 conforme  ³±±
±±³          ³ a Permissao de Uso posicionada no Arquivo QF2.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300LerQF3()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A300LerQF3()

Local cKey := xFilial("QF3")+QF2->QF2_FORNEC+QF2->QF2_LOJFOR+QF2->QF2_PRODUT+;
	Dtos(QF2->QF2_DTENTR)+QF2->QF2_LOTE+QF2->QF2_NUMERO

dbSelectArea("QF3")
dbSetOrder(1)
dbSeek(cKey)

While !Eof() .And. QF3->QF3_FILIAL+QF3->QF3_FORNEC+QF3->QF3_LOJFOR+;
	QF3->QF3_PRODUT+Dtos(QF3->QF3_DTENTR)+QF3->QF3_LOTE+QF3->QF3_NUMERO == cKey
	dbSelectArea("QAA")
	dbSetOrder(1)
	dbSeek(QF3->QF3_FILMAT+QF3->QF3_MAT)
		
	If QAA->QAA_STATUS == "2"
		dbSelectArea("QF3")
		dbSkip()
		Loop
	EndIf

	dbSelectArea("TRB")

	RecLock("TRB", .T.)
	TRB->NOME   := QAA->QAA_NOME
	TRB->DEPTO  := QA_NDEPT(QAA->QAA_CC, .T., QAA->QAA_FILIAL)
	TRB->PENDEN := QF3->QF3_PENDEN
	TRB->STATUS := QF3->QF3_STATUS
	TRB->DTGERA := QF3->QF3_DTGERA
	TRB->HRGERA := QF3->QF3_HRGERA
	TRB->DTBAIX := QF3->QF3_DTBAIX
	TRB->HRBAIX := QF3->QF3_HRBAIX
	TRB->FILMAT := QF3->QF3_FILMAT
	TRB->MAT    := QF3->QF3_MAT
	TRB->NUMERO := QF2->QF2_NUMERO
	MnUnLock()
	dbSelectArea("QF3")
	dbSkip()
End

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300Motivo ³ Autor ³ Marcos Cesar        ³ Data ³ 28/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Edita o Motivo e grava no QD2.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300Motivo(ExpC1)                                          ³±±
±±³          ³ cParam1: Especie de identificacao do texto no QD2          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Especie de Identificacao do Texto no Arquivo QD2.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300Motivo(cEspecie)
Local lReturn   := .T.
Local cChave
Local cTitulo   := STR0012  // "Motivo da Inclusao da Permissao de Uso"
Local nTamLin   := TamSX3("QA2_TEXTO")[1]
Local cCod      := QF2->QF2_FORNEC+QF2->QF2_LOJFOR+QF2->QF2_PRODUT+Dtos(QF2->QF2_DTENTR)+QF2->QF2_LOTE+QF2->QF2_NUMERO
Local cCodTxt   := QF2->QF2_FORNEC+"-"+QF2->QF2_LOJFOR+ " - "+QF2->QF2_PRODUT + " - "+Dtoc(QF2->QF2_DTENTR) + " - "+QF2->QF2_LOTE + " - "+QF2->QF2_NUMERO
Local axTextos  := {}	// Vetor que contem os textos p/ usar na QA_TEXTO

cChave := xFilial("QF2")+cCod

If Empty(QF2->QF2_CHAVE)
	cChave := QA_CVKEY(cChave,"QF2", 2)
	RecLock("QF2", .F.)
	QF2->QF2_CHAVE := cChave
	MsUnLock()
Else
	cChave := QF2->QF2_CHAVE
EndIf

lReturn := QA_TEXTO(cChave, cEspecie, nTamlin, STR0019, cCodTxt, @axTextos, 1, cTitulo)	// "Editar"

If lReturn
	QA_GRVTXT(cChave, cEspecie, 1, @axTextos)
EndIf

dbSelectArea("QF2")
dbSetOrder(1)

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300LinOk  ³ Autor ³ Marcos Cesar        ³ Data ³ 16/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia da Linha da GetDados.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300LinOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 : .T. (Checa se a Permissao de Uso esta Pendente)    ³±±
±±³          ³         .F. (Nao Checa se a Permissao de Uso esta Pendente)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300LinOk()
Local lLinOk	:= .T.
Local nA			:= 0
Local nEmAberto	:= 0

If (Empty(aCols[n][nPosPermis]) .Or. Empty(aCols[n][nPosQualid])) .And.;
	!aCols[n,Len(aHeader)+1]
	MessageDlg(STR0013,,1)	// "O Número da Permissão e o Usuário Qualidade são obrigatórios."
	lLinOk := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe mais de uma Permissao de Uso Em aberto ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nA := 1 To Len(aCols)
	If aCols[nA][nPosStatus] == "E" .And. 	!aCols[nA,Len(aHeader)+1]
		nEmAberto++
	EndIf
	If nEmAberto > 1
		MessageDlg(STR0014,,1)	// "Existe Permissão de Uso em aberto"
		
		// Deleta a 2a. permissao
		aCols[nA,Len(aHeader)+1] := .T.
		lLinOk := .F.
		SysRefresh()
		Exit
	EndIf
Next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se excluiu Permissao que nao estava em aberto ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLinOk
	For nA := 1 To Len(aCols)
		If aCols[nA][nPosStatus] <> "E" .And. aCols[nA,Len(aHeader)+1]
			MessageDlg(STR0020,,1)	// "Permissão não pode ser excluída."
			aCols[nA,Len(aHeader)+1] := .F.
			SysRefresh()
		EndIf
	Next nA
EndIf

Return lLinOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300TudOk  ³ Autor ³ Marcos Cesar        ³ Data ³ 16/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia de Todas as Linhas da GetDados.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300TudOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300TudOk()
Local lTudOk    := .T.
Local nA        := 0
Local nI        := 0
Local nEmAberto := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe mais de uma Permissao de Uso Pendente           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nA := 1 To Len(aCols)
	If aCols[nA][nPosStatus] == "E" .And. 	!aCols[nA,Len(aHeader)+1]
		nEmAberto := nEmAberto + 1
	EndIf
	If nEmAberto > 1
		MessageDlg(STR0014,,1)	// "Existe Permissão de Uso em aberto"
		
		// Deleta o restante dos dados
		For nI := nA To Len(aCols)
			aCols[nI,Len(aHeader)+1] := .T.
		Next
		lTudOk := .F.
		SysRefresh()
		Exit
	EndIf
Next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se excluiu Permissao que nao estava em aberto ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTudOk
	For nA := 1 To Len(aCols)
		If aCols[nA][nPosStatus] <> "E" .And. aCols[nA,Len(aHeader)+1]
			MessageDlg(STR0020,,1)	// "Permissão não pode ser excluída."
			aCols[nA,Len(aHeader)+1] := .F.
			SysRefresh()
		EndIf
	Next nA
EndIf

Return lTudOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300Qld    ³ Autor ³ Marcos Cesar        ³ Data ³ 29/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui o Destinatario da Qualidade.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300Qld()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300Qld()
Local cUsrQualid := &(ReadVar())
Local lRet		:= .T.

If !Empty(aCols[n][nPosQualid]) .And. !aCols[n,Len(aHeader)+1]
	MessageDlg(STR0015,,1)	// "Usuário da Qualidade já definido."
	lRet := .F.
EndIf

If lRet .And. Empty(aCols[n][nPosPermis])
	MessageDlg(STR0016,,1)	// "Permissão não tem Número."
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Cadastro de Funcionarios.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. !Empty(cUsrQualid)
	dbSelectArea("QAA")
	dbSetOrder(1)
	dbSeek(xFilial("QAA") + cUsrQualid)
	If !Found()
		MessageDlg(STR0009,,1)	// "Usuário da Qualidade não cadastrado."
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Nomes dos Usuarios Qualidade e da Emissao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		// Nome do Usuario da Qualidade
		aCols[n][nPosNomQld] := QAA->QAA_APELIDO
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Arquivo de Trabalho.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("TRB", .T.)
		TRB->NOME   := QAA->QAA_NOME
		TRB->DEPTO  := QA_NDEPT(QAA->QAA_CC, .T.,QAA->QAA_FILIAL)
		TRB->PENDEN := "S"
		TRB->DTGERA := dDatabase
		TRB->DTBAIX := Ctod("  /  /  ")
		TRB->FILMAT := QAA->QAA_FILIAL
		TRB->MAT    := QAA->QAA_MAT
		TRB->NUMERO := aCols[n][nPosPermis]
		TRB->HRGERA := Subs(Time(),1,5)
		TRB->HRBAIX := Space(5)
		TRB->STATUS := "E"
		MsUnLock()
		
		// Filial Usuario Emissao
		aCols[n][nPosFilMat] := xFilial("QAA")
		
		// Nome Usuario Emissao
		aCols[n][nPosNomMat] := QA_NUSR(xFilial("QAA"),aCols[n][nPosMatEmi],.F.,"A")	
		
		// Depto Usuario Emissao
		QAA->(dbSeek(xFilial("QAA") + aCols[n][nPosMatEmi]))
		aCols[n][nPosDepMat] := QAA->QAA_CC
	EndIf	
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300NumPer ³ Autor ³ Marcos Cesar        ³ Data ³ 12/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa o Numero da Permissao de Uso.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300NumPer()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Numero da Permissao de Uso.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300NumPer()
Local cNumPer	:= Space(TamSX3("QF2_NUMERO")[1])
Local nNumPer	:= 0
Local nAux		:= 0

dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
		Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

While QF2->QF2_FILIAL == xFilial("QF2")  .And.;
      QF2->QF2_FORNEC == QEK->QEK_FORNEC .And.;
		QF2->QF2_LOJFOR == QEK->QEK_LOJFOR .And.;
		QF2->QF2_PRODUT == QEK->QEK_PRODUT .And.;
		QF2->QF2_DTENTR == QEK->QEK_DTENTR .And.;
		QF2->QF2_LOTE   == QEK->QEK_LOTE   .And. !Eof()
	nNumPer := Val(QF2->QF2_NUMERO)

	dbSkip()
End

nAux := TamSX3("QF2_NUMERO")[1]
cNumPer := StrZero(nNumPer+1,nAux)

Return cNumPer

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A300DescSt ³ Autor ³ Marcos Cesar        ³ Data ³ 18/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa a Descricao do Status da Permissao de Uso.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300DescSt()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Descricao do Status da Permissao de Uso.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea300()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300DescSt()
Local cDescricao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo SX5 (Tabelas) p/ Obter a Descricao do ³
//³ Status.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSeek(xFilial("SX5") + "Q9" + "E")

cDescricao := Subs(X5Descri(),1,15)

Return cDescricao

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A300DPerm ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³24/06/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao da Permissao de Uso                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A300DPerm(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIEA300                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A300DPerm(cAlias,nReg,nOpc)
Local oDlg
Local oGetd
Local nA				:= 0
Local cCampo		:= ""
Local lCont			:= .T.
Local nOrdQF2		:= QF2->(IndexOrd())
Local nOrdQF3		:= QF3->(IndexOrd())
Local nPosStatus  := 0
Local nPosDescSt  := 0
Local nOpca			:= 0

Private nUsado		:= 0
Private aHeader	:= {}
Private aCols		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSeek("QF2")

While !Eof() .And. SX3->X3_ARQUIVO == "QF2"
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL                .And.;
		SX3->X3_CAMPO <> "QF2_FORNEC" .And. SX3->X3_CAMPO <> "QF2_PRODUT" .And.;
		SX3->X3_CAMPO <> "QF2_DTENTR" .And. SX3->X3_CAMPO <> "QF2_LOTE  " .And.;
		SX3->X3_CAMPO <> "QF2_LOJFOR" 

		nUsado := nUsado + 1

		Aadd(aHeader, { AllTrim(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE,;
							 SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID,;
							 SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT })
	EndIf

	dbSkip()
End

nPosStatus := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_STATUS" })
nPosDescSt := Ascan(aHeader, { |x| AllTrim(x[2]) == "QF2_DESCST" })


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ler o Arquivo QF2 (Permissao de Uso), conforme Status, p/    ³
//³ Alimentar o aCols.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
	Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

If !Found()
	MessageDlg(STR0018,,1)	// "Não há Permissão de Uso associada a esta Entrada."
	lCont := .F.
Else	
	While QF2->QF2_FILIAL == xFilial("QF2")  .And. QF2->QF2_FORNEC == QEK->QEK_FORNEC .And.;
			QF2->QF2_LOJFOR == QEK->QEK_LOJFOR .And. ;
			QF2->QF2_PRODUT == QEK->QEK_PRODUT .And. QF2->QF2_DTENTR == QEK->QEK_DTENTR .And.;
			QF2->QF2_LOTE   == QEK->QEK_LOTE   .And. !Eof()
		Aadd(aCols, Array(Len(aHeader) + 1))

		For nA := 1 To Len(aHeader)
			cCampo := Alltrim(aHeader[nA,2])

			If aHeader[nA,10] # "V"
				aCols[Len(aCols)][nA] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nA] := CriaVar(cCampo)
			EndIf
		Next nA

		aCols[Len(aCols)][Len(aHeader)+1] := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo SX5 (Tabelas) p/ Obter a Descricao do ³
		//³ Status.                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX5")
		dbSeek(xFilial("SX5") + "Q9" + aCols[Len(aCols)][nPosStatus])

		aCols[Len(aCols)][nPosDescSt] := Subs(X5Descri(),1,15)

		dbSelectArea("QF2")
		dbSkip()
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permissao de Uso.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCont
	DEFINE MSDIALOG oDlg FROM 0,0 TO 20.2,80 TITLE STR0005 OF oMainWnd  // "Manutencao de Permissao de Uso"
	
	@ 20,3 TO 103,270 LABEL STR0006 OF oDlg PIXEL  // "Permissao de Uso"
	
	oGetd := MSGetDados():New(30,6,95,260,nOpc,"AllwaysTrue","AllwaysTrue",,.T.,,1)
	
	ACTIVATE MSDIALOG oDlg CENTERED  ON INIT EnchoiceBar(oDlg,{||nOpca:=1,if(oGetd:TudoOk(),oDlg:End(),nOpca := 0)},{||nOpca:=2,oDlg:End()})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui as Permissoes de Uso da Entrada que tem como Usuario ³
	//³ da Qualidade o usuario logado no sistema.                   ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea(cAlias)
	If nOpcA == 1
	
		Begin Transaction
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui as permissoes que tenham o usuario como usuario qualidade ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QF2")
			dbSetOrder(1)
			dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

			While QF2->QF2_FILIAL == xFilial("QF2")  .And. QF2->QF2_FORNEC == QEK->QEK_FORNEC .And.;
					QF2->QF2_LOJFOR == QEK->QEK_LOJFOR .And. ;
					QF2->QF2_PRODUT == QEK->QEK_PRODUT .And. QF2->QF2_DTENTR == QEK->QEK_DTENTR .And.;
					QF2->QF2_LOTE   == QEK->QEK_LOTE   .And. !Eof()
				
				If QF2_MATQLD == cMatCod
					// Exclui a Permissao
					RecLock("QF2",.F.,.T.)
					dbDelete()
					MsUnLock()
					
					// Exclui os Destinatarios da Permissao
					QF3->(dbSetOrder(1))
					cChave := xFilial("QF3")+QF2->QF2_FORNEC+QF2->QF2_LOJFOR+;
							QF2->QF2_PRODUT+DTOS(QF2->QF2_DTENTR)+QF2->QF2_LOTE+;
							QF2->QF2_NUMERO
					QF3->(dbSeek(cChave))
					
					While xFilial("QF3")+QF3->QF3_FORNEC+QF3->QF3_LOJFOR+;
							QF3->QF3_PRODUT+DTOS(QF3->QF3_DTENTR)+QF3->QF3_LOTE+;
							QF3->QF3_NUMERO == cChave .And. !QF3->(Eof())
						RecLock("QF3",.F.,.T.)
						QF3->(dbDelete())
						MsUnLock()
						
						// Exclui o texto refer. ao Motivo Reprovacao
						QA_DelTxt(QF3_CHAVE,"Baixa","QF2")
						
						QF3->(dbSkip())
					EndDo
					
					// Exclui o texto referente ao Motivo da Permissao
					QA_DelTxt(QF2_CHAVE,"Inclusao","QF2")
					
					// Exclui o texto referente a Justificatica Laudo Permissao
					QA_DelTxt(QF2_CHAVE,"Baixa","QF2")
					
					// Exclui o texto referente a Acoes Recomendadas p/ o Lote
					QA_DelTxt(QF2_CHAVE1,"Acao Rec","QF2")
					
					// Exclui o texto referente a Acoes Corretivas p/ o Problema
					QA_DelTxt(QF2_CHAVE1,"Acao Cor","QF2")
				EndIf
				dbSelectArea("QF2")
				dbSkip()
			EndDo	
		End Transaction
		
	EndIf
EndIf

QF2->(dbSetOrder(nOrdQF2))
QF3->(dbSetOrder(nOrdQF3))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o Arquivo da Mbrowse.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK")
Return