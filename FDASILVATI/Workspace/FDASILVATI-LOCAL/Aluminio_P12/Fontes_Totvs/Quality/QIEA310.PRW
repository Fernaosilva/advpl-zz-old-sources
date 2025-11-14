#INCLUDE "QIEA310.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Qiea310  ³ Autor ³ Marcos Cesar          ³ Data ³ 12/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Follow-up das Entradas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Qiea310(ExpA1)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 : Array contendo as Permissoes de Uso Pendentes p/ o ³±±
±±³          ³         Usuario corrente.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Sigaqie (Inspecao de Entrada)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³STR       ³ Ultimo utilizado: 0031                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³15/07/99³------³ Opcao Laudo final por Us. Qual./Ult.Dest.³±±
±±³CesarValadao³08/09/99³PROTHE³ Alterado Resource do Status Permissao Uso³±±
±±³            ³        ³      ³ Para BR_VERDE, BR_VERMELHO, BR_CINZA     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Qiea310(aPermissao)
Local aCores:= {{"A200BtVm()","BR_VERMELHO"} ,; //Laudo nao Aprovado
                {"A200BtAZ()","BR_AZUL"}}	     //P.U. Aprovada

Private cMatCod := QA_Usuario()[3]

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
Private aRotina := {{STR0001, "AxPesqui"  , 0, 1},; // "Pesquisar"
				    {STR0002, "A310Altera", 0, 2}}  // "Alterar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0003  // "Cadastro de Entradas"
Private cFilMat   := cFilAnt
Private aNrPerm   := Aclone(aPermissao)
Private lNFQEL    := IIF(QEL->(FieldPos('QEL_NTFISC')) > 0,.t.,.f.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a Funcao de Browse.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(6,1,22,75,"QEK",,,,,,aCores)

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A310Altera³ Autor ³ Marcos Cesar          ³ Data ³ 12/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta da Entrada.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310Altera(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIEA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310Altera(cAlias,nReg,nOpc)
Local oImage1
Local oImage2
Local oImage3
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4
Local oBtn5
Local oBtn6
Local oBtn7
Local oDlgEnt
Local oForn
Local oLoj
Local oProd
Local oData
Local oLot

Local lAltera := .F.

Private aListQF2 := {}
Private aListQF3 := {}
Private oListQF2
Private oListQF3
Private hOk      := LoadBitmap( GetResources(), "BR_VERDE" )
Private hNo      := LoadBitmap( GetResources(), "BR_VERMELHO" )
Private hPend    := LoadBitmap( GetResources(), "BR_CINZA" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a operacao eh valida para este registro          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aNrPerm == Nil
	If a200BtVm() .Or. A200BtAz()
		lAltera := .T.
	Endif
Else
	If (A200BtVm() .Or. A200BtAz()) .And. A310Filtro()
		lAltera := .T.
	Endif
EndIf

If ! (lAltera)		// registro nao acessavel
	Help(" ",1,"A310NOPER")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o Code Block de Dados p/ Apresentacao no Browser das ³
//³ Permissoes de Uso.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private bQF2Line := { || { aListQF2[oListQF2:nAt,1],; // Bitmap Status
	aListQF2[oListQF2:nAt,2],;	// No. Permissao
	aListQF2[oListQF2:nAt,3],;	// Matr. Usuario Qualidade
	aListQF2[oListQF2:nAt,4],;	// Nome  Usuario Qualidade
	aListQF2[oListQF2:nAt,6],; // Matr. Usuario Permissao
	aListQF2[oListQF2:nAt,7],; // Nome  Usuario Permissao
	aListQF2[oListQF2:nAt,8],;	// Data Entr. Permissao
	aListQF2[oListQF2:nAt,9] }}// Hora Entr. Permissao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o Code Block de Dados p/ Apresentacao no Browser dos ³
//³ Destinatarios.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private bQF3Line := { || { aListQF3[oListQF3:nAt, 1],;	// Bitmap status
	aListQF3[oListQF3:nAt, 3],;	 // Nome Usuario
	aListQF3[oListQF3:nAt, 4],;	 // Depto. Respons.
	aListQF3[oListQF3:nAt, 5],;	 // Data Geracao
	aListQF3[oListQF3:nAt, 6],;	 // Hora Geracao
	aListQF3[oListQF3:nAt, 9],;	 // Data Baixa Pendencia
	aListQF3[oListQF3:nAt,10] }}// Hora Baixa Pendencia

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as Permissoes de Uso.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A310MonF2()

If Empty(aListQF2)
	MessageDlg(STR0030,,1)	//"Não há Permissão de Uso aberta para esta Entrada."
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa ListBox com opcoes para o array da configuracao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgEnt FROM 0,0 TO 23.2,80 TITLE STR0004 OF oMainWnd // "Follow-up de Permissao de Uso"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados da Entrada.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 05,  3 SAY TitSx3("QF3_FORNEC")[1] SIZE 40,10 OF oDlgEnt PIXEL	// "Fornecedor"
		@ 05, 35 GET oForn VAR QEK->QEK_FORNEC WHEN .F. SIZE 25,10 OF oDlgEnt PIXEL
		oForn:lReadOnly := .t.

		@ 05, 62 GET oLoj VAR QEK->QEK_LOJFOR WHEN .F. SIZE 10,10 OF oDlgEnt PIXEL
		oLoj:lReadOnly := .t.

		@ 05, 80 SAY TitSx3("QF3_PRODUT")[1] SIZE 40,10 OF oDlgEnt PIXEL	// "Produto"
		@ 05, 105 GET oProd VAR QEK->QEK_PRODUT WHEN .F. SIZE 50,10 OF oDlgEnt PIXEL
		oProd:lReadOnly := .t.

		@ 05, 165 SAY TitSx3("QF3_DTENTR")[1] SIZE 40,10 OF oDlgEnt PIXEL	// "Data Entrada"
		@ 05, 200 GET oData VAR QEK->QEK_DTENTR WHEN .F. SIZE 35,10 OF oDlgEnt PIXEL
		oData:lReadOnly := .t.

		@ 05, 245 SAY TitSx3("QF3_LOTE")[1] SIZE 20,10 OF oDlgEnt PIXEL	// "Lote"
		@ 05, 260 GET oLot VAR QEK->QEK_LOTE WHEN .F. SIZE 35,10 OF oDlgEnt PIXEL
		oLot:lReadOnly := .t.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Permissao de Uso.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 22, 3 TO 92, 270 LABEL STR0028 OF oDlgEnt PIXEL	// "Permissão de Uso"
		@ 30,6 LISTBOX oListQF2 FIELDS HEADER " ",TitSX3("QF2_NUMERO")[1],;
			TitSX3("QF2_MATQLD")[1],TitSX3("QF2_NOMQLD")[1],TitSX3("QF2_MAT")[1],;
			TitSX3("QF2_NOMMAT")[1],TitSX3("QF2_DATENT")[1],TitSX3("QF2_HORENT")[1];
			SIZE 260,60 PIXEL ALIAS "QF2" ON CHANGE(oListQF3:SetArray(A310LerQF3()),oListQF3:bLine := bQF3Line,oListQF3:Refresh())
		oListQF2:SetArray(aListQF2)
		oListQF2:bLine := bQF2Line

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Destinatarios.                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@  97,3 TO 172,270 LABEL 'Destinatarios' OF oDlgEnt PIXEL
		@ 107,6 LISTBOX oListQF3 FIELDS HEADER " ",TitSX3("QAA_NOME")[1],;
			TitSX3("QF3_DEPTO")[1],TitSX3("QF3_DTGERA")[1],TitSX3("QF3_HRGERA")[1],;
			TitSX3("QF3_DTBAIX")[1],TitSX3("QF3_HRBAIX")[1] SIZE 260,62 OF oDlgEnt PIXEL ALIAS "QF3"
		oListQF3:SetArray(aListQF3)
		oListQF3:bLine := bQF3Line

		DEFINE SBUTTON oBtn5 FROM  25,280 TYPE  1 ENABLE OF oDlgEnt ACTION oDlgEnt:End()
			oBtn5:cToolTip := STR0005  // "Retornar"

		DEFINE SBUTTON oBtn1 FROM  40,280 TYPE 11 ENABLE OF oDlgEnt ACTION A310MotInc()
			oBtn1:cToolTip := STR0006  // "Motivo da Inclusao"

		DEFINE SBUTTON oBtn6 FROM  55,280 TYPE  5 ENABLE OF oDlgEnt ACTION A310Acao(1)
			oBtn6:cToolTip := STR0007  // "Acao Recomendada p/ o Lote"

		DEFINE SBUTTON oBtn7 FROM  70,280 TYPE  5 ENABLE OF oDlgEnt ACTION A310Acao(2)
			oBtn7:cToolTip := STR0008  // "Acao Corretiva p/ o Problema"

		DEFINE SBUTTON oBtn2	FROM 100,280 TYPE 17 ENABLE OF oDlgEnt ACTION A310Baix()
			oBtn2:cToolTip := STR0009  // "Baixar Pendˆncia"

		DEFINE SBUTTON oBtn3 FROM 115,280 TYPE  4 ENABLE OF oDlgEnt ACTION A310IncQF3()
			oBtn3:cToolTip := STR0010  // "Incluir Destinatario"

		DEFINE SBUTTON oBtn4 FROM 130,280 TYPE  3 ENABLE OF oDlgEnt ACTION A310ExcQF3()
			oBtn4:cToolTip := STR0011  // "Excluir Destinatario"

		@ 10.5,34.2 BITMAP oImage1 RESOURCE "BR_VERDE"    SIZE 8,8 OF oDlgEnt
		@ 11.2,34.2 BITMAP oImage2 RESOURCE "BR_VERMELHO" SIZE 8,8 OF oDlgEnt
		@ 11.8,34.2 BITMAP oImage3 RESOURCE "BR_CINZA"    SIZE 8,8 OF oDlgEnt
		
		@ 11.45,35.5 SAY STR0012 SIZE 80,10 OF oDlgEnt // "Aprovado"
		@ 12.10,35.5 SAY STR0013 SIZE 80,10 OF oDlgEnt // "N„o Aprov"
		@ 12.70,35.5 SAY STR0014 SIZE 80,10 OF oDlgEnt // "Pendente"

	ACTIVATE MSDIALOG oDlgEnt CENTERED
EndIf

dbSelectArea("QEK")

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310MonF2³ Autor ³ Marcos Cesar          ³ Data ³ 23/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o array do arq. QF2 (permissao de uso das Entradas). ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310MonF2(Void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A310MonF2()
Local cStatus

dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
		Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)
While (QF2->QF2_FILIAL == xFilial("QF2")) .And. (QF2->QF2_FORNEC == QEK->QEK_FORNEC) .And.;
		(QF2->QF2_LOJFOR == QEK->QEK_LOJFOR) .And. (QF2->QF2_PRODUT == QEK->QEK_PRODUT) .And.;
		(Dtos(QF2->QF2_DTENTR) == Dtos(QEK->QEK_DTENTR)) .And. (QF2->QF2_LOTE   == QEK->QEK_LOTE) .And. !Eof()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Identifica o Status da Permissao de Uso.                 ³
	//³  Status: A - Aprovado								     ³
	//³          R - Reprovado									 ³
	//³          E - Em aberto                                   ³
	//³          P - Pendente: aguardando laudo final            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If QF2->QF2_STATUS == "A"
		cStatus := hOk
	ElseIf QF2->QF2_STATUS == "R"
		cStatus := hNo
	Else
		cStatus := hPend
	EndIf

	Aadd(aListQF2,{cStatus,QF2->QF2_NUMERO,QF2->QF2_MATQLD,QA_NUSR(QF2->QF2_FILQLD,QF2->QF2_MATQLD,.F.,"A"),;
		QF2->QF2_STATUS,QF2->QF2_MAT,QA_NUSR(QF2->QF2_FILMAT,QF2->QF2_MAT,.F.,"A"),Dtoc(QF2->QF2_DATENT),QF2->QF2_HORENT })
	dbSkip()
End

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310LerQF3 ³ Autor ³ Marcos Cesar        ³ Data ³ 14/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ler o Arquivo de Destinatarios (QF3).                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea310()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A310LerQF3()
Local cStatus

aListQF3 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena no aListQF3 os Destinatarios.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF3")
dbSetOrder(1)
dbSeek(xFilial("QF3")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
	Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2])
While QF3->QF3_FILIAL == xFilial("QF3")  .And. QF3->QF3_FORNEC       == QEK->QEK_FORNEC           .And.;
		QF3->QF3_LOJFOR == QEK->QEK_LOJFOR .And. ;
		QF3->QF3_PRODUT == QEK->QEK_PRODUT .And. Dtos(QF3->QF3_DTENTR) == Dtos(QEK->QEK_DTENTR)     .And.;
		QF3->QF3_LOTE   == QEK->QEK_LOTE   .And. QF3->QF3_NUMERO       == aListQF2[oListQF2:nAt][2] .And.;
		!Eof()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Identifica o Status do Destinatario.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If QF3->QF3_STATUS == "A"
		cStatus := hOk
	ElseIf QF3->QF3_STATUS == "R"
		cStatus := hNo
	Else
		cStatus := hPend
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo QAA (Cadastro de Funcionarios).       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QAA")
	dbSetOrder(1)
	dbSeek(QF3->QF3_FILMAT+QF3->QF3_MAT)
	Aadd(aListQF3, {cStatus,QF3->QF3_MAT,QAA->QAA_NOME,QF3->QF3_DEPTO,Dtoc(QF3->QF3_DTGERA),;
		QF3->QF3_HRGERA,QF3->QF3_PENDEN,QF3->QF3_STATUS,Dtoc(QF3->QF3_DTBAIX),QF3->QF3_HRBAIX})

	dbSelectArea("QF3")
	dbSkip()
End

If Empty(aListQF3)
	Aadd(aListQF3, { " ", Space(6), Space(30), Space(25), "  /  /  ", Space(5), " ", " ", "  /  /  ", Space(5) })
EndIf

Return aListQF3

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310Baix ³ Autor ³ Marcos Cesar          ³ Data ³ 04/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Baixar as Pendencias (Aprovar ou Reprovar).                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310Baix()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Static Function A310Baix()
Function A310Baix()
Local lAprova  := .F.
Local lReturn  := .F.
Local cEspecie := "Baixa"
Local cCod
Local cCodTxt
Local cChave
Local nTamLin  := TamSX3("QA2_TEXTO")[1]
Local nProximo := 0
Local axTextos := {}	// Vetor que contem os textos p/ usar na QA_TEXTO
Local lRet     := .T.
Local cLaUsQu  := GetMv("MV_QELAUSQ")
Local cSeek    := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ha pendencia para o laudo final da permissao         ³
//³ Somente havera esta pendencia se o parametro MV_QELAUSQ for "S", ³
//³ ou seja, somente o Us. Qual. pode dar o laudo final.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][5] == "P"	// Permissao pendente: laudo final

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e o usuario da qualidade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aListQF2[oListQF2:nAt][3] <> cMatCod
		MessageDlg(STR0023,,3)	// "Acesso permitido somente p/ o Usuário da Qualidade"
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Laudo final: Aprova ou nao a Permissao Uso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		lAprova := MsgYesNo(STR0016,STR0017)  // "Aprova permissão?"  ###  "Aten‡„o"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Digita justificativa do laudo final Permissao de Uso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCod    := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2]
		cCodTxt := QEK->QEK_FORNEC+"-"+QEK->QEK_LOJFOR +" - "+ QEK->QEK_PRODUT +" - "+;
			Dtoc(QEK->QEK_DTENTR) + " - "+QEK->QEK_LOTE +" - "+aListQF2[oListQF2:nAt][2]
		cChave  := xFilial("QF2")+cCod
	
		dbSelectArea("QF2")
		dbSetOrder(1)
		dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
				Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2])
		If Empty(QF2->QF2_CHAVE)
			cChave := QA_CVKEY(cChave, "QF2", 2)
	
			RecLock("QF2", .F.)
			QF2->QF2_CHAVE := cChave
			MsUnLock()
		Else
			cChave := QF2->QF2_CHAVE
		EndIf
		
		cTitulo := STR0029  // "Justificativa do Laudo final Permissão de Uso"
	
		lReturn := QA_TEXTO(cChave, cEspecie, nTamlin, cTitulo, cCodTxt, @axTextos, 1, cTitulo, .T.)
	
		If lReturn
			
			If MsgYesNo(STR0019, STR0017)  // "Confirma o Laudo?"  ###  "Aten‡„o"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava laudo final da Permissao de Uso ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Begin Transaction
					// Grava justificativa do laudo final da Permissao Uso
					QA_GRVTXT(cChave, cEspecie, 1, @axTextos)
					
					// Grava laudo final da Permissao Uso no QF2
					dbSelectArea("QF2")
					dbSetOrder(1)
					dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
							Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2])
					
					RecLock("QF2", .F.)
					QF2->QF2_STATUS := Iif(lAprova, "A", "R")
					QF2->QF2_ENCERR := "S"
					QF2->QF2_ENCQLD := "S"
					QF2->QF2_DTLAU  := dDataBase
					QF2->QF2_HRLAU  := Left(Time(),5)
					MsUnLock()
					
					// Atualiza o QEL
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
						QEL->QEL_NUMPER := aListQF2[oListQF2:nAt][2]
						MsUnLock()
					EndIf	
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o Array da Permissao de Uso. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aListQF2[oListQF2:nAt][1] := Iif(lAprova, hOk, hNo)
					aListQF2[oListQF2:nAt][5] := Iif(lAprova, "A", "R")
					
					oListQF2:SetArray(aListQF2)
					oListQF2:bLine := bQF2Line
					oListQF2:Refresh()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Mostra Mensagem na Tela avisando que a Permissao de Uso  ³
					//³ foi encerrada, independente de ter sido Aprovada ou nao. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MsgAlert(STR0020, STR0017) // "Permissao de Uso Encerrada"###"Aten‡„o"
				End Transaction
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o Array da Permissao de Uso. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aListQF2[oListQF2:nAt][1] := Iif(lAprova, hOk, hNo)
				
				oListQF2:SetArray(aListQF2)
				oListQF2:bLine := bQF2Line
				oListQF2:Refresh()
			EndIf	
		EndIf	
	EndIf
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a Permissao nao esta encerrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aListQF2[oListQF2:nAt][5] <> "E"
		MessageDlg(STR0020,,3)	// "Permissao de Uso Encerrada"
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica ha pendencia para o destinatario ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. aListQF3[oListQF3:nAt][7] <> "S"
		MessageDlg(STR0027,,1)	// "Permissão não está pendente."
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a Pendencia ‚ do Usuario que esta usando o ³
	//³ sistema.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. aListQF3[oListQF3:nAt][2] <> cMatCod
		MessageDlg(STR0015,,3)	// "Essa Pendencia pertence a outro Usuario"
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa Arquivo QF3 (Destinatarios da Permissao de Uso).³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		dbSelectArea("QF3")
		dbSetOrder(2)
		If !dbSeek(xFilial("QF3")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
			Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2]+;
			aListQF3[oListQF3:nAt][2]+"S")
		
			lRet := .F.
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define se Destinatario Aprova ou nao a Permissao Uso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			lAprova := MsgYesNo(STR0016,STR0017)  // "Aprova Permissão?"  ###  "Aten‡„o"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao aprova, digita justificativa da reprovacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAprova
				cCod    := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
						Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2]+;
						aListQF3[oListQF3:nAt][2]
				cCodTxt := QEK->QEK_FORNEC+"-"+QEK->QEK_LOJFOR +" - "+ QEK->QEK_PRODUT +" - "+;
								Dtoc(QEK->QEK_DTENTR) + " - "+QEK->QEK_LOTE +" - "+;
								aListQF2[oListQF2:nAt][2] + " - "+aListQF3[oListQF3:nAt][2]
				cChave  := xFilial("QF3")+cCod
			
				If Empty(QF3->QF3_CHAVE)
					cChave := QA_CVKEY(cChave, "QF3", 3)
			
					RecLock("QF3", .F.)
					QF3->QF3_CHAVE := cChave
					MsUnLock()
				Else
					cChave := QF3->QF3_CHAVE
				EndIf
				
				cTitulo := STR0018  // "Motivo da Reprovacao"
			
				lReturn := QA_TEXTO(cChave, cEspecie, nTamlin, cTitulo, cCodTxt, @axTextos, 1, cTitulo, .T.)
			Else
				lReturn := .F.	
			EndIf
			
			If MsgYesNo(STR0019, STR0017)  // "Confirma o Laudo?"  ###  "Aten‡„o"
				Begin Transaction
					
					// Grava o motivo da reprovacao pelo destinatario
					If lReturn
						QA_GRVTXT(cChave, cEspecie, 1, @axTextos)
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava baixa da pendencia do destinatario/usuario qualidade ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("QF3")
			
					RecLock("QF3",.F.,.T.)
					QF3->QF3_PENDEN := "N"
					QF3->QF3_STATUS := Iif(lAprova, "A", "R")
					QF3->QF3_DTBAIX := dDataBase
					QF3->QF3_HRBAIX := Subs(Time(),1,5)
					MsUnLock()
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o Array do Destinatario.                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aListQF3[oListQF3:nAt][ 1] := Iif(lAprova, hOk, hNo)
					aListQF3[oListQF3:nAt][ 7] := QF3->QF3_PENDEN
					aListQF3[oListQF3:nAt][ 8] := QF3->QF3_STATUS
					aListQF3[oListQF3:nAt][ 9] := Dtoc(QF3->QF3_DTBAIX)
					aListQF3[oListQF3:nAt][10] := QF3->QF3_HRBAIX
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera pendencia para o proximo destinatario somente se for ³
					//³ aprovada. Se for reprovada, reprova direto se o destinata-³
					//³ rio puder dar o laudo final (MV_QELAUSQ="N"). Se nao puder³
					//³ gera pendencia de laudo para o usuario qualidade.         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAprova
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gera Pendencia p/ o proximo Destinatario. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("QF3")
						dbSetOrder(1)
						dbSkip()
						
						If QF3->QF3_FILIAL       == xFilial("QF3")            .And.;
							QF3->QF3_FORNEC       == QEK->QEK_FORNEC           .And.;
							QF3->QF3_LOJFOR       == QEK->QEK_LOJFOR           .And.;
							QF3->QF3_PRODUT       == QEK->QEK_PRODUT           .And.;
							Dtos(QF3->QF3_DTENTR) == Dtos(QEK->QEK_DTENTR)     .And.;
							QF3->QF3_LOTE         == QEK->QEK_LOTE             .And.;
							QF3->QF3_NUMERO       == aListQF2[oListQF2:nAt][2]
				
							RecLock("QF3", .F.)
							QF3->QF3_PENDEN := "S"
							MsUnLock()
				
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza o Array dos Destinatarios, gerando Pendencia p/ ³
							//³ o Proximo.                                               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nProximo := oListQF3:nAt + 1
				
							If nProximo <= Len(aListQF3)
								aListQF3[nProximo][7] := "S"
							EndIf
						EndIf
					EndIf
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera pendencia de laudo quando o Ultimo Destinatario ³
					//³ baixar pendencia ou quando reprovar uma permissao -> ³
					//³ se somente o Usuario Qualidade der o laudo final.    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cLaUsQu == "S"
						If !lAprova .Or. ;
							(Len(aListQF3) > 1 .And. oListQF3:nAt == Len(aListQF3))
									
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza o Status da Permissao de Uso e Gera Pendencia p/³
							//³ o Usuario Qualidade da Permissao de Uso p/ o laudo final ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aListQF2[oListQF2:nAt][5] := "P"
							
							dbSelectArea("QF2")
							dbSetOrder(1)
							If dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
									Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2])
								RecLock("QF2", .F.)
								QF2->QF2_STATUS := "P"
								MsUnLock()
							EndIf	
						EndIf

					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se um Destinatario reprovar a permissao e ele proprio ³
						//³ puder dar o laudo final, ja encerra a permissao.      ³
						//³ A permissao tambem sera encerrada se todos os destina-³
						//³ rios ja tiverem dado o seu laudo.                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !lAprova .Or. ;
							(Len(aListQF3) > 1 .And. oListQF3:nAt == Len(aListQF3))
						
							// Grava laudo final da Permissao Uso no QF2
							dbSelectArea("QF2")
							dbSetOrder(1)
							dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
									Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2])
							
							RecLock("QF2", .F.)
							QF2->QF2_STATUS := Iif(lAprova, "A", "R")
							QF2->QF2_ENCERR := "S"
							QF2->QF2_ENCQLD := "S"
							QF2->QF2_DTLAU  := dDataBase
							QF2->QF2_HRLAU  := Left(Time(),5)
							MsUnLock()
							
							// Atualiza o QEL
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
								QEL->QEL_NUMPER := aListQF2[oListQF2:nAt][2]
								MsUnLock()
							EndIf	
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza o Array da Permissao de Uso. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aListQF2[oListQF2:nAt][1] := Iif(lAprova, hOk, hNo)
							aListQF2[oListQF2:nAt][5] := Iif(lAprova, "A", "R")
							
							oListQF2:SetArray(aListQF2)
							oListQF2:bLine := bQF2Line
							oListQF2:Refresh()
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Mostra Mensagem na Tela avisando que a Permissao de Uso  ³
							//³ foi encerrada, independente de ter sido Aprovada ou nao. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							MsgAlert(STR0020, STR0017) // "Permissao de Uso Encerrada"###"Aten‡„o"
						EndIf
					EndIf			
				End Transaction
			
				oListQF3:SetArray(aListQF3)
				oListQF3:bLine := bQF3Line
				oListQF3:Refresh()
			EndIf
		EndIf
	EndIf
EndIf	

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310MotInc ³ Autor ³ Marcos Cesar        ³ Data ³ 04/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permite Visualizar ou Editar o Motivo da Inclusao da       ³±±
±±³          ³ Permissao de Uso.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310MotInc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea310()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310MotInc()

Local lReturn   := .T.
Local lEditar
Local cChave
Local cTitulo   := "Motivo da Inclusao da Permissao de Uso"
Local cTitulo1
Local cEspecie  := "Inclusao"
Local nTamLin   := TamSX3("QA2_TEXTO")[1]
Local cCod      := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2]
Local cCodTxt	:= QEK->QEK_FORNEC+"-"+QEK->QEK_LOJFOR +" - "+ QEK->QEK_PRODUT +" - "+Dtoc(QEK->QEK_DTENTR) + " - "+QEK->QEK_LOTE +" - "+aListQF2[oListQF2:nAt][2]
Local axTextos  := {}	//Vetor que contem os textos p/ usar na QA_TEXTO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Permissao nao esta encerrada                    ³
//³ Deixa alterar se estiver Em analise ou com Pendencia de Laudo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][5] $ "A.R" // Permissao encerrada
	cTitulo1 := "Visualizar"
	lEditar  := .F.
Else
	If cMatCod == aListQF2[oListQF2:nAt][3]
		cTitulo1 := "Editar"
		lEditar  := .T.
	Else
		cTitulo1 := "Visualizar"
		lEditar  := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo QF2 (Permissao de Uso).                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2") + cCod)

cChave := xFilial("QF2") + cCod

If Empty(QF2->QF2_CHAVE)
	cChave := QA_CVKEY(cChave,"QF2", 2)

	dbSelectArea("QF2")

	RecLock("QF2", .F.)
	QF2->QF2_CHAVE := cChave
	MsUnLock()	
Else
	cChave := QF2->QF2_CHAVE
EndIf

lReturn := QA_TEXTO(cChave, cEspecie, nTamlin, cTitulo1, cCodTxt, @axTextos, 1, cTitulo, lEditar)

If lReturn .And. lEditar
	QA_GRVTXT(cChave, cEspecie, 1, @axTextos)
EndIf

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310StQF2  ³ Autor ³ Marcos Cesar        ³ Data ³ 05/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o Status da Permissao de Uso e Gera Pendencia p/ o³±±
±±³          ³ Solicitante da Permissao de Uso.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310StQF2(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Status da Permissao de Uso.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea310()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310StQF2(cStatus)

dbSelectArea("QF2")
dbSetOrder(1)
If dbSeek(xFilial("QF2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
		Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2])

	RecLock("QF2", .F.)
	QF2->QF2_STATUS := cStatus
	QF2->QF2_ENCERR := "S"
	QF2->QF2_ENCQLD := "S"
	MsUnLock()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Array das Permissoes de Uso.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aListQF2[oListQF2:nAt][1] := Iif(cStatus == "A", hOk, hNo)

oListQF2:SetArray(aListQF2)
oListQF2:bLine := bQF2Line
oListQF2:Refresh()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310Cores³ Autor ³ Marcos Cesar          ³ Data ³ 12/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define se o Tipo do Laudo da Entrada corresponde ao Parame-³±±
±±³          ³ tro. Serve p/ definir a Cor do Registro no Browse.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310Cores()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIEA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310Cores()

Local lRetLaudo := .F.                                    
Local cSeek     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo QEL (Laudos das Entradas).                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEL")
If lNFQEL
	dbSetOrder(3)
	cSeek := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_NTFISC+QEK_SERINF+QEK_ITEMNF+QEK_TIPONF+dTos(QEK_DTENTR)+QEK_LOTE)
Else
	dbSetOrder(1)
	cSeek := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+dTos(QEK_DTENTR)+QEK_LOTE)
EndIf
dbSeek(xFilial("QEL")+cSeek+Space(TamSx3("QEL_LABOR")[1]))
If Found()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona as Entradas com laudo diferente de Aprovado Total ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QED")
	dbSetOrder(1)
	dbSeek(xFilial("QED") + QEL->QEL_LAUDO)

	If Found() .And. QED->QED_CATEG <> "1"
		lRetLaudo := .T.
	EndIf
EndIf

dbSelectArea("QEK")

Return lRetLaudo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310Filtro ³ Autor ³ Marcos Cesar        ³ Data ³ 13/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro da Mbrowse. Verifica se o Usuario tem alguma Penden-³±±
±±³          ³ cia nessa Entrada.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310Filtro()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIEA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310Filtro()

Local lRetFiltro
Local nElem      := 0

nElem      := Ascan(aNrPerm, { |x| x[1]+x[2]+x[3]+x[4]+x[5] == ;
	QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE })
lRetFiltro := Iif(Empty(nElem), .F., .T.)

Return lRetFiltro

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310IncQF3 ³ Autor ³ Marcos Cesar        ³ Data ³ 13/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui Destinatario.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310IncQF3()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Qiea310()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A310IncQF3()

Local oDlgPesq
Local aCabec    := {}
Local aDados    := {}
Local cPenden
Local nUsrNivel := GetMv("MV_QNAUSR")
Local nOrdQAD	:= QAD->(IndexOrd())

Private nOpc := 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Permissao de Uso esta Em Analise.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][5] <> "E"
	MsgAlert(STR0031, STR0017) // "Permissão de Uso não está Em Análise"###"Aten‡„o"
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Nivel do Usuario permite a Inclusao.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cNivel < nUsrNivel
	MsgAlert(STR0022, STR0017) // "N¡vel de Acesso Restrito"###"Aten‡„o"
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Usuario ‚ o Responsavel da Qualidade por essa Permis-³
//³ sao de Uso.                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][3] <> cMatCod
	MsgAlert(STR0023, STR0017) // "Acesso permitido somente p/ o Usuario da Qualidade"###"Aten‡„o"
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Responsavel da Qualidade Aprovou a Permissao de Uso. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF3[1][8] <> "A"
	MsgAlert(STR0024, STR0017) // "Responsavel da Qualidade Nao Aprovou a Permissao de Uso"###"Aten‡„o"
	Return Nil
EndIf

QAD->(dbSetOrder(1))

Aadd(aCabec, TitSX3("QAA_MAT")[1])
Aadd(aCabec, TitSX3("QAA_NOME")[1])
Aadd(aCabec, TitSX3("QAA_CC")[1])

Aadd(aDados, "QAA->QAA_MAT" )
Aadd(aDados, "QAA->QAA_NOME" )
Aadd(aDados, "If(QAD->(dbSeek(xFilial('QAD') + QAA->QAA_CC)), QAD->QAD_DESC, Space(Len(QAD->QAD_DESC)))")

QAD->(dbSetOrder(nOrdQAD))

oDlgPesq := TDlgPesq():Inicio("QAA",,QAA->(IndexKey()), "QAA_STATUS # '2'")
oDlgPesq:cbOk := { || nOpc := 1 }
oDlgPesq:MostraDlg()

If nOpc == 2
	oDlgPesq:Finalizar()

	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Gera Pendencia p/ o Destinatario. Isso ocorre quando o ³
//³ Destinatario anterior foi o Responsavel da Qualidade.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aListQF3) == 1
	cPenden := "S"
Else
	cPenden := "N"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Arquivo QF3 (Destinatarios da Permissao de Uso).        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF3")

RecLock("QF3", .T.)
QF3->QF3_FILIAL := xFilial("QF3")
QF3->QF3_FORNEC := QEK->QEK_FORNEC
QF3->QF3_LOJFOR := QEK->QEK_LOJFOR
QF3->QF3_PRODUT := QEK->QEK_PRODUT
QF3->QF3_DTENTR := QEK->QEK_DTENTR
QF3->QF3_LOTE   := QEK->QEK_LOTE
QF3->QF3_NUMERO := aListQF2[oListQF2:nAt][2]
QF3->QF3_FILMAT := QAA->QAA_FILIAL
QF3->QF3_MAT    := QAA->QAA_MAT
QF3->QF3_DEPTO  := QA_NDEPT(QAA->QAA_CC, .T., QAA->QAA_FILIAL)
QF3->QF3_DTGERA := dDataBase
QF3->QF3_HRGERA := Subs(Time(),1,5)
QF3->QF3_PENDEN := cPenden
QF3->QF3_STATUS := "E"
MsUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Array.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oListQF3:SetArray(A310LerQF3())
oListQF3:bLine := bQF3Line
oListQF3:Refresh()

oDlgPesq:Finalizar()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310ExcQF3 ³ Autor ³ Marcos Cesar        ³ Data ³ 14/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclui Destinatario.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310ExcQF3()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Qiea310()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310ExcQF3()
Local nUsrNivel := GetMv("MV_QNAUSR")

If Empty(aListQF3)
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Permissao de Uso esta Em Analise.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][5] <> "E"
	MsgAlert(STR0031, STR0017) // "Permissão de Uso não está Em Análise"###"Aten‡„o"
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Nivel do Usuario permite a Exclusao.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cNivel < nUsrNivel
	MsgAlert(STR0022, STR0017) // "N¡vel de Acesso Restrito"###"Aten‡„o"

	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Usuario ‚ o Responsavel da Qualidade por essa Permis-³
//³ sao de Uso.                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][3] <> cMatCod
	MsgAlert(STR0023, STR0017) // "Acesso permitido somente p/ o Usuario da Qualidade"###"Aten‡„o"

	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Destinatario Baixou Pendencia.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF3[oListQF3:nAt][8] <> "E"
	MsgAlert(STR0025, STR0017) // "Pendˆncia Encerrada"###"Aten‡„o"

	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta Pendente.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF3[oListQF3:nAt][7] == "S"
	MsgAlert(STR0026, STR0017) // "Destinatario Pendente"###"Aten‡„o"

	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o Destinatario dessa Permissao de Uso.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF3")
dbSetOrder(2)
dbSeek(xFilial("QF3")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+;
	Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2]+;
	aListQF3[oListQF3:nAt][2])

If Found()
	RecLock("QF3", .F.)
	dbDelete()
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Array.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oListQF3:SetArray(A310LerQF3())
oListQF3:bLine := bQF3Line
oListQF3:Refresh()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310Acao   ³ Autor ³ Marcos Cesar        ³ Data ³ 14/01/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Possibilita ao Usuario indicar a Acao Recomendada p/ o Lote³±±
±±³          ³ e a Acao Corretiva p/ o Problema.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A310Acao(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : 1 - Acao Recomendada p/ o Lote                     ³±±
±±³          ³         2 - Acao Corretiva p/ o Problema                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIEA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A310Acao(nTipo)
Local lReturn
Local lEditar
Local cChave
Local cTitulo
Local cTitulo1
Local cEspecie
Local nTamLin  := TamSX3("QA2_TEXTO")[1]
Local cCod     := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE+aListQF2[oListQF2:nAt][2]
Local cCodTxt  := QEK->QEK_FORNEC+"-"+QEK->QEK_LOJFOR+" - "+ QEK->QEK_PRODUT +" - "+Dtoc(QEK->QEK_DTENTR) + " - "+QEK->QEK_LOTE +" - "+aListQF2[oListQF2:nAt][2]
Local axTextos := {}	// Vetor que contem os textos p/ usar na QA_TEXTO

If nTipo == 1
	cTitulo  := "Acao Recomendada p/ o Lote"
	cEspecie := "Acao Rec"
ElseIf nTipo == 2
	cTitulo  := "Acao Corretiva p/ o Problema"
	cEspecie := "Acao Cor"
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Permissao nao esta encerrada                    ³
//³ Deixa alterar se estiver Em analise ou com Pendencia de Laudo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aListQF2[oListQF2:nAt][5] $ "A.R"	// Permissao encerrada
	nElem := 0
Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define se o Usuario pode Alterar as Recomendacoes.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nElem := Ascan(aListQF3, {|x|x[2]==cMatCod})
EndIf
	
If Empty(nElem)
	cTitulo1 := "Visualizar"
	lEditar  := .F.
Else
	cTitulo1 := "Editar"
	lEditar  := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo QF2 (Permissao de Uso).                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QF2")
dbSetOrder(1)
dbSeek(xFilial("QF2") + cCod)

cChave := xFilial("QF2") + cCod

If Empty(QF2->QF2_CHAVE1)
	cChave := QA_CVKEY(cChave,"QF2", 2)

	dbSelectArea("QF2")
	RecLock("QF2", .F.)
	QF2->QF2_CHAVE1 := cChave
	MsUnLock()	
Else
	cChave := QF2->QF2_CHAVE1
EndIf

lReturn := QA_TEXTO(cChave,cEspecie,nTamlin,cTitulo1,cCodTxt,@axTextos,1,cTitulo,lEditar)

If lReturn .And. lEditar
	QA_GRVTXT(cChave, cEspecie, 1, @axTextos)
EndIf

Return Nil