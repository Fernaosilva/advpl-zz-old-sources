#INCLUDE "GAVM023.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE _LIDLG		aSize[ 7 ]
#DEFINE _CIDLG		0
#DEFINE _LFDLG		aSize[ 6 ]
#DEFINE _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM023  ³ Autor ³ Alexandre B. Silva    ³ Data ³08/12/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de tradução das narrativas de apontamentos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM023                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM023()

Local aCores	:= {}

Local cPerg		:= "GVM23A"
Local cAlias	:= ""
Local cFiltro	:= ""
Local bFiltro	:= { || .T. }
Local aIndex	:= {}
Local cQuery	:= ""
Local aArea		:= GetArea()

// Definição das rotinas de menu
Private aRotina := 	MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0006 //"Tradução de Narrativas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AmIIn(65) .and. Pergunte(cPerg,.T.)

	cAlias := If(mv_par01==1,"FSL","FSI") // Define a tabela a ser utilizada
	
	// Armazena array de condições para legenda
	aCores := {	{ "Empty("+cAlias+"_CODRLI)", "BR_VERMELHO"  	 },;
					{ "!Empty("+cAlias+"_CODRLI)", "BR_VERDE" } }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o filtro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cFiltro := cAlias+"_FILIAL == '" + xFilial(cAlias) + "' "
	
	If mv_par02 == 1 // Narrativas não traduzidas
		
		cFiltro += " .and. Empty("+cAlias+"_CODRLI) "
			
	ElseIf mv_par02 == 2 // Traduzidas
		
		cFiltro += " .and. !Empty("+cAlias+"_CODRLI) "
		
	EndIf // Se especificou ambas, não gera linha de filtro
	
	If !Empty(mv_par03) // Informou o número da fatura
	
		FTR->(DbOrderNickName("FTR_NUMFAT"))
		FTR->(DbSeek(xFilial("FTR")+mv_par03))
		
		// Seleciona Id's de pre-faturas associados à fatura informada
		cQuery := "Select FSX_IDPFAT "
		cQuery += "  From " + RetSqlName("FSX") + " FSX "
		cQuery += " Where FSX.FSX_IDFAT = '" + FTR->FTR_IDFAT + "' "
		cQuery += "   and FSX.D_E_L_E_T_ = ' ' "
		cQuery += " Order By FSX.FSX_IDPFAT"
		
		cQuery := ChangeQuery(cQuery)
		
		If Select("FSXTMP") > 0
		
			FSXTMP->(DbCloseArea())
			
		EndIf
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FSXTMP', .F., .T.)	
	
		FSXTMP->(DbGoTop())
		
		// Inicializa linha do filtro
		cFiltro += " .and. "+cAlias+"_IDPFAT $ '"
	
		FSXTMP->(DbEval( { || cFiltro += FSXTMP->FSX_IDPFAT })) // Acrescenta Id's selecionadas pela query no filtro
		
		cFiltro += "'" // Encerra linha do filtro
	
		FSXTMP->(DbCloseArea())
		
		RestArea(aArea)

	ElseIf !Empty(mv_par04) // Informou número de pre-fatura
	
		FSP->(DbOrderNickName("FSP_NUMPFA"))
		FSP->(DbSeek(xFilial("FSP")+mv_par04))
		
		cFiltro += " .and. "+cAlias+"_IDPFAT == '" + FSP->FSP_IDPFAT + "'" // Cria linha de filtro
		
	Else // Não informou fatura nem pre-fatura, construirá o filtro baseado nos parametros restantes

		cFiltro += " .and. "+cAlias+"_CONTRA >= '" + mv_par05 + "' .and. " // Contrato De
		cFiltro += cAlias+"_CONTRA <= '" + mv_par06 + "' .and. " // Contrato Ate
		cFiltro += cAlias+"_ASSUNT >= '" + mv_par07 +"' .and. " // Assunto De
		cFiltro += cAlias+"_ASSUNT <= '" + mv_par08 +"'" // Assunto Ate
		
	EndIf
	
	bFiltro := {|| FilBrowse( cAlias, @aIndex, @cFiltro ) } 
	
	MsAguarde({ || Eval(bFiltro) },STR0007) //"Aguarde. Filtrando registros."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia para processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(,,,,cAlias,,,,,,aCores)
	
	EndFilBrw(cAlias,aIndex)
	
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM023Proc | Autor ³ Alexandre B. Silva  ³ Data ³09/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o(s) registro(s) selecionados e chama a função    ³±±
±±³          ³ de tela de tradução.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM023Proc                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM023Proc(cAlias,nReg,nOpc)

Local cPerg	:= "GVM23B"
Local nRet	:= 0

If Pergunte(cPerg,.T.)

	If mv_par01 == 1 // Individual
	
		GVM023Trad(cAlias,nReg,nOpc,1) // Traduz o registro atualmente selecionado
		
	Else // Em Série
		
   	(cAlias)->(DbGoTop())
   	
		// Percorre registros apresentados em browse
   	While !(cAlias)->(Eof())
   	
   		nRet := GVM023Trad(cAlias,(cAlias)->(Recno()),nOpc,2) // Traduz registro atual
   		
			If nRet == 2 // Cancelou
			
				Exit
				
			ElseIf nRet == 3 // Navegou para registro anterior
			
   			(cAlias)->(DbSkip(-1))
   			
   		Else // Confirmou ou navegou para registro posterior
   		
   			(cAlias)->(DbSkip())
   			
   		EndIf
   		
   	EndDo
	
	EndIf
	
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM023Trad | Autor ³ Alexandre B. Silva  ³ Data ³09/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma tela para permitir a tradução da narrativa para  ³±±
±±³          ³ o idioma selecionado.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM023Trad                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
nTipoTrad : 1 = Pontual, 2=Em série
*/
Function GVM023Trad(cAlias,nReg,nOpc,nTipoTrad)

Local oDlgTrad // Dialog principal da tela de traduções

Local oPanelInf	// Panel para exibição das informações gerais do apontamento(client, contrato, assunto)

// Variáveis para exibição das informações
Local cCliente		:= "" // Código do Cliente
Local cLoja			:= "" // Loja do Cliente
Local cNomCli		:= "" // Nome do Cliente
Local cContrato		:= "" // Codigo do Contrato
Local cDesContr		:= "" // Descrição do Contrato
Local cAssunto		:= "" // Codigo do Assunto
Local cDesAss		:= "" // Descrição do Assunto
Local cPreFatura	:= "" // Numero da pre-fatura
Local cFatura		:= ""	// Numero da fatura

Local oFolderNar 			// Folder da narrativa original

Local cIdiomaNar	:= ""		// Idioma do assunto para narrativa original
Local cDesIdiNar	:= ""		// Descrição do idioma do assunto para narrativa original
Local oMemoNar   				// Objeto de apresentação da narrativa original
Local cMemoNar		:= ""		// Variável que armazena a narrativa original
Local aObjQtNar		:= Array(2)	// Array de objetos do label de quantificação da narrativa original
Local aQuantNar		:= {0,0}	// Array de controle das quantidades de caracteres da narrativa original
// Bloco de código acionado pelo botão de quantificação da narrativa original
// Local bQuantNar	:= { ||  aQuantNar := GVM023Qtde(cAlias,nReg,nOpc,.F.,cMemoNar), ;
//									Aeval(aObjQtNar,{ | _Obj | _Obj:Refresh() } ) }

Local oFolderTrd				// Folder da narrativa traduzida

Local cIdiomaTrd	:= ""		// Idioma da narrativa traduzida
Local oDesIdiTrd				// Objeto SAY do idioma da narrativa traduzida
Local cDesIdiTrd	:= ""		// Variável de controle do SAY do idioma da narrativa traduzida
Local oMemoTrad				// Objeto de apresentação da narrativa traduzida
Local cMemoTrad		:= ""		// Variável que armazena a narrativa traduzida
Local aObjQtTrd		:= Array(2)	// Array de objetos do label de quantificação da narrativa traduzida
Local aQuantTrd		:= {0,0}	// Array de controle das quantidades de caracteres da narrativa traduzida
// Bloco de código acionado pelo botão de quantificação da narrativa original
Local bQuantTrd		:= { ||  aQuantTrd := GVM023Qtde(cAlias,nReg,nOpc,.F.,cMemoTrad), ;
									Aeval(aObjQtTrd,{ | _Obj | _Obj:Refresh() } ) }
									
Local nOpca			:= 0 		// Variável de controle de encerramento de tela (1 = Ok, 2 = Cancel, 3 = Anterior, 4 = Posterior)

// Array de botões de navegação (Anterior e Posterior) utilizados somente na tradução em série
Local aButtons := If(nTipoTrad==2, ;
							{	{ 'LEFT' , { || nOpca := 3, oDlgTrad:End() },STR0008, STR0009 },; //"Registro Anterior"###"Anterior"
								{ 'RIGHT' , { || nOpca := 4, oDlgTrad:End() },STR0010, STR0011 }} ,; //"Registro Posterior"###"Posterior"
							Nil)

// Carga das narrativas a partir da tabela de apontamentos

cMemoNar		:= MSMM((cAlias)->&(cAlias+"_CODRAT"),,,,,,,,,"FTZ")
cMemoTrad	:= MSMM((cAlias)->&(cAlias+"_CODRLI"),,,,,,,,,"FTZ")

DEFINE MSDIALOG oDlgTrad TITLE cCadastro FROM _LIDLG,_CIDLG TO _LFDLG,_CFDLG OF oMainWnd PIXEL// "Tradução de Narrativas"

// Definição do panel para exibição das informações adicionais
oPanelInf := TPanel():New(,,,oDlgTrad, NIL, .T., .F., NIL, NIL, , , .T., .T. )

// `Posiciona no assunto para carga de dados adicionais
FSB->(DbOrderNickName("FSB_CONTRA"))
FSB->(DbSeek(xFilial("FSB")+(cAlias)->&(cAlias+"_CONTRA")+(cAlias)->&(cAlias+"_ASSUNT")))

// Dados do cliente
cCliente	:= FSB->FSB_CODCLI 
cLoja		:= FSB->FSB_LOJA
cNomCli		:= Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_NOME")

// Dados do contrato
cContrato	:= FSB->FSB_CONTRA
cDesContr	:= Posicione("FSC",1,xFilial("FSC")+cContrato,"FSC_DESCRI")

// Dados do assunto
cAssunto		:= FSB->FSB_CODIGO
cDesAss		:= FSB->FSB_DESCRI

// Verifica se tem pre-fatura
If !Empty((cAlias)->&(cAlias+"_IDPFAT"))

	FSP->(DbOrderNickName("FSP_IDPFAT"))
	FSP->(DbSeek(xFilial("FSP")+(cAlias)->&(cAlias+"_IDPFAT")))
	
	cPreFatura := FSP->FSP_NUMPFA
	
	If !FSP->FSP_STATUS $ "1|2" // Existe Fatura
		
		// Abre tabela de relacionamento pre-fatura x fatura
		FSX->(DbOrderNickName("FSX_IDPFAT"))
		FSX->(DbSeek(xFilial("FSX")+FSP->FSP_IDPFAT))
		
		// Traz todas as faturas relacionadas à pre-fatura selecionada
		While !FSX->(Eof()) .and. FSX->FSX_FILIAL+FSX->FSX_IDPFAT == xFilial("FSX")+FSP->FSP_IDPFAT
		
			cFatura += Posicione("FTR",2,xFilial("FTR")+FSX->FSX_IDFAT,"FTR_NUMFAT") + " "

			FSX->(DbSkip())
			
		EndDo
		
	EndIf
	
EndIf

// Montagem do panel de apresentação dos dados adicionais
@ 01,010 SAY STR0012 COLOR CLR_BLUE OF oPanelInf SIZE 30, 8 PIXEL  //"Cliente: "
@ 01,040 SAY cCliente + " " + cLoja + " - " + cNomCli COLOR CLR_RED OF oPanelInf SIZE 150,8 PIXEL
@ 01,250 SAY STR0013 COLOR CLR_BLUE OF oPanelInf SIZE 50, 8 PIXEL  //"Pré-Fatura "
@ 01,300 SAY cPreFatura COLOR CLR_RED OF oPanelInf SIZE 20,8 PIXEL
@ 10,010 SAY STR0014 COLOR CLR_BLUE OF oPanelInf SIZE 30, 8 PIXEL  //"Contrato: "
@ 10,040 SAY cContrato + " - " + cDesContr COLOR CLR_RED OF oPanelInf SIZE 150,8 PIXEL
@ 10,250 SAY STR0015 COLOR CLR_BLUE OF oPanelInf SIZE 30, 8 PIXEL  //"Fatura "
@ 01,300 SAY cFatura COLOR CLR_RED OF oPanelInf SIZE 20,8 PIXEL
@ 20,010 SAY STR0016 COLOR CLR_BLUE OF oPanelInf SIZE 30, 8 PIXEL  //"Assunto: "
@ 20,040 SAY cAssunto + " - " + cDesAss COLOR CLR_RED OF oPanelInf SIZE 150,8 PIXEL

// Folder da narrativa original
oFolderNar := TFolder():New(,,{STR0017},{"HEADER"},oDlgTrad,,,, .T., .F.,1,316,) //"Narrativa"

// Descrição do idioma da narrativa original
cIdiomaNar	:= (cAlias)->&(cAlias+"_IDIORI") 	// Idioma original do apontamento
cDesIdiNar := Posicione("FS2",1,xFilial("FS2")+cIdiomaNar,"FS2_DESCRI")

@ 05,01 TO 40,75 PROMPT STR0018 OF oFolderNar:aDialogs[1] PIXEL //"Idioma"
@ 15,05 SAY cIdiomaNar COLOR CLR_BLUE OF oFolderNar:aDialogs[1] SIZE 30,8 PIXEL
@ 25,05 SAY cDesIdiNar COLOR CLR_BLUE OF oFolderNar:aDialogs[1] SIZE 60,8 PIXEL

// Criação do objeto de edição da narrativa original, readonly
oMemoNar:= tMultiget():New(001,080,{|u|if(Pcount()>0,cMemoNar:=u,cMemoNar)};
   ,oFolderNar:aDialogs[1],250,70,,,,,,.T.,,,,,,.T.)
   
// Habilita barras de rolagem horizontal e vertical
oMemoNar:EnableVScroll(.T.)
oMemoNar:EnableHScroll(.T.)

// Quadro de quantificação

aQuantNar := GVM023Qtde(cAlias,nReg,nOpc,.F.,cMemoNar)

@ 05,340 TO 70,390 PROMPT STR0019 OF oFolderNar:aDialogs[1] PIXEL //"Caracteres"
@ 10,345 SAY STR0020 COLOR CLR_BLUE OF oFolderNar:aDialogs[1] PIXEL //"Com Espaços"
@ 20,345 GET aObjQtNar[1] VAR aQuantNar[1] PICTURE "@E 999,999" COLOR CLR_RED ;
				SIZE 40, 8 WHEN .F. OF oFolderNar:aDialogs[1] PIXEL
@ 30,345 SAY STR0021 COLOR CLR_BLUE OF oFolderNar:aDialogs[1] PIXEL //"Sem Espaços"
@ 40,345 GET aObjQtNar[2] VAR aQuantNar[2] PICTURE "@E 999,999" COLOR CLR_RED ;
				SIZE 40, 8 WHEN .F. OF oFolderNar:aDialogs[1] PIXEL
// @ 55,345 BUTTON "Quantificar" SIZE 40,10 ACTION Eval(bQuantNar) OF oFolderNar:aDialogs[1] PIXEL

// Folder da narrativa traduzida
oFolderTrd := TFolder():New(,,{STR0022},{"HEADER"},oDlgTrad,,,, .T., .F.,1,316,) //"Narrativa no Idioma"

cIdiomaTrd	:= (cAlias)->&(cAlias+"_IDITRD") 	// Idioma original do apontamento

If !Empty(cIdiomaTrd)
	cDesIdiTrd := Posicione("FS2",1,xFilial("FS2")+cIdiomaTrd,"FS2_DESCRI")
EndIf

// Comandos para idioma de traduçao
@ 05,01 TO 40,75 PROMPT STR0018 OF oFolderTrd:aDialogs[1] PIXEL //"Idioma"
@ 15,05 MSGET cIdiomaTrd F3 "FS2" ;
		Valid GVM023VIdi(cIdiomaTrd,@cDesIdiTrd,oDesIdiTrd,cMemoTrad) OF oFolderTrd:aDialogs[1] SIZE 30,8 PIXEL
@ 28,05 SAY oDesIdiTrd VAR cDesIdiTrd COLOR CLR_BLUE OF oFolderTrd:aDialogs[1] SIZE 60,8 PIXEL

// Criação do objeto de edição da narrativa traduzida, alterável
oMemoTrad:= tMultiget():New(001,080,{|u|if(Pcount()>0,cMemoTrad:=u,cMemoTrad)};
   ,oFolderTrd:aDialogs[1],250,70,,,,,,.T.)
   
// Habilita barras de rolagem horizontal e vertical
oMemoTrad:EnableVScroll(.T.)
oMemoTrad:EnableHScroll(.T.)

// Quadro de quantificação

aQuantTrd := GVM023Qtde(cAlias,nReg,nOpc,.F.,cMemoTrad)

@ 05,340 TO 70,390 PROMPT STR0019 OF oFolderTrd:aDialogs[1] PIXEL //"Caracteres"
@ 10,345 SAY STR0020 COLOR CLR_BLUE OF oFolderTrd:aDialogs[1] PIXEL //"Com Espaços"
@ 20,345 GET aObjQtTrd[1] VAR aQuantTrd[1] PICTURE "@E 999,999" COLOR CLR_RED ;
				SIZE 40, 8 WHEN .F. OF oFolderTrd:aDialogs[1] PIXEL
@ 30,345 SAY STR0021 COLOR CLR_BLUE OF oFolderTrd:aDialogs[1] PIXEL //"Sem Espaços"
@ 40,345 GET aObjQtTrd[2] VAR aQuantTrd[2] PICTURE "@E 999,999" COLOR CLR_RED ;
				SIZE 40, 8 WHEN .F. OF oFolderTrd:aDialogs[1] PIXEL
@ 55,345 BUTTON STR0004 SIZE 40,10 ACTION Eval(bQuantTrd) OF oFolderTrd:aDialogs[1] PIXEL //"Quantificar"

// Alinhamento dos panels de exibição
AlignObject(oDlgTrad,{oPanelInf,oFolderNar,oFolderTrd},1,1,{10,170,170})

ACTIVATE MSDIALOG oDlgTrad ON INIT EnchoiceBar(oDlgTrad,	{|| If(GVM023VIdi(cIdiomaTrd,@cDesIdiTrd,oDesIdiTrd,cMemoTrad),;
																						(nOpca := 1,oDlgTrad:End()),;
																						Nil)},;
																			{|| nOpca := 2,oDlgTrad:End()},,aButtons)

If nOpca == 1 // Ok?

	(cAlias)->(RecLock(cAlias,.F.))
	
	If Empty(cMemoTrad) // Apagou a tradução?
	
		// Limpa o campo de controle de relacionamento com FTZ
		(cAlias)->&(cAlias+"_CODRLI") := ""
		(cAlias)->&(cAlias+"_IDITRD") := ""
		
	Else
	
		(cAlias)->&(cAlias+"_IDITRD") := cIdiomaTrd
		
	EndIf

	(cAlias)->(MsUnlock())

	// Atualiza conteúdo do memo de narrtiva no idioma
	MSMM(If(!Empty((cAlias)->&(cAlias+"_CODRLI")),(cAlias)->&(cAlias+"_CODRLI"),Nil), ;
						TamSx3( cAlias+"_NARRLI")[1] ,, ;
						cMemoTrad, 1,,,cAlias,cAlias+"_CODRLI","FTZ")
							
EndIf

Return nOpca

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM023Qtde | Autor ³ Alexandre B. Silva  ³ Data ³12/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para quantificar o numero de caracteres das         ³±±
±±³          ³ narrativas                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM023Qtde                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
lBrowse		: .T. = identifica chamada via browse (default)
				: .F. = identifica chamada dentro da tela de tradução
cTexto		: Texto a ser quantificado (opcional, apenas será utilizado dentro da tela de tradução para identificar
				  a narrativa.
*/                       
Function GVM023Qtde(cAlias,nReg,nOpc,lBrowse,cTexto)

Local aQuant	:= {} 		// Array de retorno ou auxiliar para armazenar contagem
Local cPerg		:= "GVM23B"

Local oDlgQuant 				// Dialog de apresentação das quantidades em browse
Local oPanel	 				// Panel para utilização no dialog de quantificação
Local nTotReg		:= 0	// Total de registros selecionados na contagem para quantificação "Em Série"

DEFAULT lBrowse		:= .T.
DEFAULT cTexto 		:= ""

If ValType(lBrowse) == "A" // Qdo. chamado do browse, vem um array com os nomes das colunas no 4ºparametro

	lBrowse := .T.
	
EndIf

If lBrowse 

	If Pergunte(cPerg,.T.)

		aQuant := {0,0,0,0} // Inicializa array das quantidades de caracteres
	
		If mv_par01 == 1 // Pontual
		
			GVM023Cnt(cAlias,aQuant) // Quantifica apontamento selecionado
			
		Else // Em Série
		
			(cAlias)->(DbGoTop())
			
			// Quantifica todos os apontamentos do browse e totaliza numero de registros
			(cAlias)->(DbEval( { || GVM023Cnt(cAlias,aQuant), nTotReg++ } )) 
			
			(cAlias)->(DbGoTo(nReg)) // Reposiciona tabela de apontamentos
		
		EndIf
		
		// Dialog de apresentação 
	
		DEFINE MSDIALOG oDlgQuant TITLE STR0023 ; //"Quantificador de Narrativas"
			FROM 000, 000 TO 250, 600 of oMainWnd PIXEL
			
		@ 015, 006 MSPANEL oPanel OF oDlgQuant SIZE 290, 85 RAISED
		
		@ 015, 010 TO 065,140 PROMPT STR0024 OF oPanel PIXEL //"Narrativa Original"
		@ 030, 020 SAY STR0025 COLOR CLR_BLUE OF oPanel SIZE 80, 8 PIXEL  //"Com Espaços em Branco"
		@ 030, 100 SAY aQuant[1] PICTURE "@E 999,999,999" COLOR CLR_RED OF oPanel SIZE 50, 8 PIXEL
		@ 045, 020 SAY STR0026 COLOR CLR_BLUE OF oPanel SIZE 80, 8 PIXEL //"Sem Espaços em Branco"
		@ 045, 100 SAY aQuant[2] PICTURE "@E 999,999,999" COLOR CLR_RED OF oPanel SIZE 50, 8 PIXEL	
	
		@ 015, 150 TO 065,280 PROMPT STR0027 OF oPanel PIXEL //"Narrativa Traduzida"
		@ 030, 160 SAY STR0025 COLOR CLR_BLUE OF oPanel SIZE 80, 8 PIXEL //"Com Espaços em Branco"
		@ 030, 240 SAY aQuant[3] PICTURE "@E 999,999,999" COLOR CLR_RED OF oPanel SIZE 50, 8 PIXEL
		@ 045, 160 SAY STR0026 COLOR CLR_BLUE OF oPanel SIZE 80, 8 PIXEL //"Sem Espaços em Branco"
		@ 045, 240 SAY aQuant[4] PICTURE "@E 999,999,999" COLOR CLR_RED OF oPanel SIZE 50, 8 PIXEL
		
		If mv_par01 == 2 // Em Série
	
			@ 110, 020 SAY STR0028 OF oDlgQuant SIZE 140, 8 PIXEL //"Total de Registros Selecionados: "
			@ 110, 120 SAY nTotReg PICTURE "@E 999,999,999" COLOR CLR_BLUE OF oDlgQuant SIZE 50, 8 PIXEL
			
		EndIf
		
		ACTIVATE MSDIALOG oDlgQuant  ON INIT ;
				EnchoiceBar( oDlgQuant, {|| oDlgQuant:End() },{ || oDlgQuant:End() }) CENTERED

	EndIf
	          
Else // Chamada via tela de tradução

	aAdd(aQuant,GAVCntChr(cTexto)) // Quantifica texto com brancos
	aAdd(aQuant,GAVCntChr(cTexto,.F.)) // Quantifica texto sem brancos
	
EndIf

Return aQuant

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM023Cnt  | Autor ³ Alexandre B. Silva  ³ Data ³12/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina auxiliar para calculo de caracteres das narrativas  ³±±
±±³          ³ quando chamado pelo Browse                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM023Cnt(aQuant)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                       
Static Function GVM023Cnt(cAlias,aQuant)

Local cTexto := ""

cTexto := MSMM((cAlias)->&(cAlias+"_CODRAT"),,,,,,,,,"FTZ") // Narrativa original
	
aQuant[1] += GAVCntChr(cTexto) // Quantifica texto com brancos
aQuant[2] += GAVCntChr(cTexto,.F.) // Quantifica texto sem brancos
		
cTexto := MSMM((cAlias)->&(cAlias+"_CODRLI"),,,,,,,,,"FTZ") // Narrativa traduzida
		
aQuant[3] += GAVCntChr(cTexto) // Quantifica texto com brancos
aQuant[4] += GAVCntChr(cTexto,.F.) // Quantifica texto sem brancos

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM023Leg  | Autor ³ Alexandre B. Silva  ³ Data ³08/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ registros de apontamentos de horas.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM023Leg                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM023Leg

Local aLegenda := { 	{	"BR_VERMELHO"	, 	STR0029	},;  //"Sem Tradução"
						{	"BR_VERDE"		, 	STR0030	} }  //"Traduzido"

BrwLegenda( STR0031, STR0005, aLegenda )  //"Status de Tradução"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM023VIdi | Autor ³ Alexandre B. Silva  ³ Data ³12/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar o idioma da narrativa traduzida        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM023VIdi(cIdioma,oDescri)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM023                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM023VIdi(cIdioma,cDescri,oDescri,cMemo)

Local lRet 		:= .T.
Local cMensagem	:= ""

If !Empty(cMemo) // Não há necessidade de validação quando não houver nada digitado na tradução

	FS2->(DbOrderNickName("FS2_CODIGO"))
	
	If Empty(cIdioma)
		
		cMensagem := STR0032 //"Especifique o idioma de tradução"
		
	ElseIf !FS2->(DbSeek(xFilial("FS2")+cIdioma))
	
		cMensagem := STR0033 //"Idioma não cadastrado"
		
	EndIf
	
	If Empty(cMensagem)
	
		cDescri := FS2->FS2_DESCRI
		oDescri:Refresh()
		
	Else
	
		MsgStop(cMensagem)
		lRet := .F.
		
	EndIf	
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := { 	{ STR0001 , "AxPesqui",		0,	1,	0  },; //"Pesquisar"
					{ STR0002 , "AxVisual",		0,	2,	0  },; //"Visualizar"
					{ STR0003 , "GVM023Proc",	0,	4,	0  },; //"Traduzir"
					{ STR0004 , "GVM023Qtde",	0,	4,	0  },; //"Quantificar"
					{ STR0005 , "GVM023Leg",	0,	8,	0  } }  //"Legenda"

Return aRotina