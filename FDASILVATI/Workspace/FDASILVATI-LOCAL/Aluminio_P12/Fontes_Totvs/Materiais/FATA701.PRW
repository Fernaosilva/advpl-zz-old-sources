#INCLUDE "LOJA701.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "AUTODEF.CH"
#INCLUDE "TBICONN.CH"
 
#DEFINE _PICTURE		16
#DEFINE  LOG_DIR	"\AUTOCOM\LJ7"+cEmpAnt+StrTran(Alltrim(cFilAnt)," ","")+"\"
#DEFINE _MOEDA		6  			//Posicao do campo Moeda no array aPgtos(Localizacoes)
#DEFINE _EMISSAO	7  			//Posicao do campo Data de emissao no array aPgtos(Localizacoes)
#DEFINE _FORMATEF	"CC;CD"     //Formas de pagamento que utilizam operação TEF para validação
#DEFINE _FORMAPGTO	3			//Posicao do campo Forma de Pgto no array aPgtos
#DEFINE TEF_NAOUTILIZA          "1"
#DEFINE TEF_SEMCLIENT_DEDICADO  "2"
#DEFINE TEF_COMCLIENT_DEDICADO  "3"
#DEFINE TEF_DISCADO             "4"
#DEFINE TEF_LOTE                "5"
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_NAOOBRIGAT 			" "
#DEFINE  X3_NAORESERV  			"şA"
#DEFINE X3_USADOTODOS           "€€€€€€€€€€€€€€"
#DEFINE X3_NAOUSADO             "€€€€€€€€€€€€€€€"
#DEFINE X3_CAMPOS_USADOS        Chr(132) + Chr(132) + Chr(128) + Chr(160) + Chr(128) + ;
	Chr(136) + Chr(176) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)
	//„„€ €‰°€€€€€€€€: Permissão SIGAFAT,SIGALOJA,SIGAFRT,SIGAOMS,SIGAWMS,SIGAPMS,SIGACDA

Static __lFirstLJ7	:= .T.
Static nHdlLJ7		:= -1
Static nDescRad		:= 1					// Valor da opcao escolhida
Static lR5			:= GetRpoRelease("R5")	//Indica se o release e 11.5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FATA701	 ³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Venda Assistida                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FATA701(  lAuto    ,   nOpc   ,   cCliente  ,   cLoja   ,;
				   aCopyDoc ,	aCabAuto,	aItAuto	,  	aPrcAuto)

Local aCores 		:= FTVDDefLeg()									// Funcao que retorna o Array com as condicoes para cores do Browse
Local cLock 		:= cUserName+cEstacao							// Variavel que recebe o nome e a estação do usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³UTILIZADO NA VENDA ASSISTIDA CONCOMITANTE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aIcms       	:={}											// Array contendo informações do ICMS
Local nTamA1_LOJ  	:= TamSX3("A1_LOJA")[1] 						// Tamanho do campo A1_LOJA
Local cExistCpo 	:= ""                   						// Variável utilizada para guardar uma string para gravação no arquivo SX3
Local lRet 			:= .T.											// Variavel que controla o retorno
Local lCenVenda		:= SuperGetMv("MV_LJCNVDA",,.F.)				// Indica se existe integracao com cenario de vendas
Local cTabPadrao    := ""											//parametro da tabela de preco padrao
Local oTimer        := NIL 											// Objeto que determina tempo de execucao de uma rotina
Local cFiltro	    := NIL                                          // Filtro da mBrowse (personalizado)
Local lFTVD7060     := FindFunction("U_FTVD7060")                     // Verifica se existe o PE LJ7060
Local xRet                                                          // Variavel de retormo do ponto de entrada
Local cNumCaixa := xNumCaixa()										// Codigo do usuario ativo

Local lFtvdVer12		:= FindFunction("LjFTvd") .AND. LjFTVD() //Verifica se é Release 11.7 e o FunName é FATA701 - Compatibilização Venda Direta x Venda Assisitida
Local cNumSL1			:= ""
Local cRelease			:= GetRpoRelease()			// Indica o release do sistema

Private cCadastro 	:= STR0122 					//"Venda Assistida"

Private aTesConces	:= {}

DEFAULT lAuto 		:= .F.
Private oPbm									// Objeto PBM
Private lAutoExec	:= .F.

Default nOpc		:= 0						//Opcao da funcao a Rotina
Default cCliente	:= ""						//Codigo do Cliente
Default cLoja		:= ""						//Loja do Cliente
Default aCopyDoc	:= {}						//
Default aCabAuto	:= {}						//Array com os dados de cabeçalho para o ExecAuto
Default aItAuto		:= {}						//Array com os dados de itens para o ExecAuto
Default aPrcAuto	:= {}						//Array com os dados de parcela para o ExecAuto

//Criada esta validação para que não execute a função LjFTVD() do SIGALOJA do fonte LOJXFUNA
// para os clientes que utilizam o release 11.5
If cRelease == "R5"
	// Colocamos aqui pois esta dando problemas na verssao P11.8 pois esta carregando o menuDef do fata ao inves do loja701.
	Private aRotina 	:=	MenuDef()          		//Array que retorna com lista de aRotina

	If ValType(nModulo) == "N" .AND. nModulo == 5 .AND. IsInCallStack("FATA701")
		lFtvdVer12 := .F.
	EndIf
ElseIf !lFtvdVer12 .And. cRelease >= "R7" 
    
    If ValType(nModulo) == "N" .AND. (nModulo == 5 .OR. IsInCallStack("FATA701"))  .AND. !IsInCallStack("FR271CRPCORC")
        lFtvdVer12 := .T.
    EndIf	
EndIf

If lFtvdVer12

	AjustaSX3Ver12()

	LOJA701(  lAuto    ,   nOpc   ,   cCliente  ,   cLoja   ,;
				   aCopyDoc,	aCabAuto,	aItAuto	,  	aPrcAuto)

	// Zerar as váriaveis referentes ao TEF
	// Quando sair e retornar, as variaveis serao reinicializadas
	// Ajustando a impressao na impressora nao fiscal
    aRotina 	:=	MenuDef()  // adicionada para nao gerar errorlog
	FTVDFinishLoja()

	Return Nil

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se as funcionalidades do EXECAUTO estão preenchidas³
//³para ativar a variavel estatica para execucao a partir de um³
//³EXECAUTO													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCabAuto) > 0 .And. Len(aItAuto) > 0
	lAutoExec := .T.
EndIf


AjustaHelp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Identificar se o sistema foi aberto pelo Executavel do PAF-ECF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nModulo == 5
	cCadastro := STR0148 //"Venda Direta"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para identificar se as versoes dos fontes estao³
//³compativeis                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAutoExec
	If !FTVDVerifV()
		ConOut(STR0241) //"Os Fontes Não Estao Compativeis"
		Return
	EndIf
Else
	FTVDVerifV()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao do numero sequencial de documentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal .AND. !FTVDDocSeq()
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se utiliza cenario de vendas, verifica se a tabela esta valida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCenVenda

	cTabPadrao := SuperGetMv("MV_TABPAD")
	DA0->(DbSetOrder(1))

	If !DA0->(DbSeek(xFilial("DA0")+cTabPadrao))
		If lAutoexec
			ConOut(STR0143)
		Else
			MsgStop(STR0143) //"Tabela de preco invalida no parametro MV_TABPAD"
		Endif
		Return Nil
	EndIf

	If !MaVldTabPrc(cTabPadrao)
		Return Nil
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos foram criados corretamente L1->LQ / L2->LR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ChkCampos("SL1", "SLQ")
ChkCampos("SL2", "SLR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio de codificacao para acerto na base de dados SX3...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SX3" )
DbSetOrder( 2 )

If lFiscal .AND. cPaisLoc == "BRA"
	If !lAutoExec
		LjMsgRun(STR0075,,{|| aIcms := FTVDSetAliq(),CLR_HRED } ) // Aguarde, verificando a impressora fiscal...
	Else
		aIcms := FTVDSetAliq()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz ajustes no dicionário de dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lFtvdVer12
	AjustaSX3()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona a área para que seja criado o arquivo SLQ...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SLQ" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona a área para que seja criado o arquivo SLR...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SLR" )

DbSelectArea( "SL1" )
DbSetOrder(1)     // L1_FILIAL + L1_NUM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona tabela SLF para posicionamento do usuario caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SLF")
DbSetOrder(1) //LF_FILIAL+LF_COD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Termino do acerto na base. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz tratamento para que usuarios não fiscal utilizem a rotina sem ser bloqueados ³
//³por motivo de concorrencia de perifericos já que estes não alocam.               ³
//³Não permite que usuario fiscal tenha acesso a interface SIGAMDI.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SUBSTR(Posicione("SLF",1,xFilial("SLF")+cNumCaixa,"LF_ACESSO"),3,1)$ "SX" 	// verifica se o usuario é fiscal
	If oApp:lMDI    															// verifica a propriedade do objeto verdadeiro se MDI
		If !lAutoExec
			MsgStop(STR0126) //"O acesso a rotina venda assistida na interface SIGAMDI não é permitido"
		Else
			ConOut(STR0126) //"O acesso a rotina venda assistida na interface SIGAMDI não é permitido"
		EndIf 														// "O acesso a rotina venda assistida na interface SIGAMDI não é permitido"
		lRet  := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a inicializacao das variaveis de controle do Loja, quando o FATA701³
//³for acionado a partir do faturamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAutoExec .AND. nOpc == 6
	cNumSL1 := SL1->L1_NUM
EndIf

FTVDOpenLoja()

If lFTVD7060
	xRet := U_FTVD7060()
	If ValType(xRet) == "C"
	    cFiltro  := xRet
	EndIf
EndIf
If lRet
	If lAuto
		DbSelectArea('SL1')
		nPos := Ascan(aRotina,{|x| x[4]== nOpc})
		If ( nPos <> 0 )
			bBlock := &( "{ |a,b,c,d,e,f,g,h| " + aRotina[ nPos,2 ] + "(a,b,c,d,e,f,g,h) }" )
			Eval( bBlock, Alias(), (Alias())->(Recno()),nPos,Nil,cCliente,cLoja,Nil,aCopyDoc)
		EndIf
	ElseIf lAutoExec

		If nOpc == 6 //Insere Opção de alteração de parcelas que funciona apenas via execauto
			AAdd(aRotina,NIL)
			AIns(aRotina,6)
			ARotina[6] := { STR0242, "FTVDVenda" 	, 0 , 6 , , .T. }	//"Altera Parcelas"
		EndIf

		DbSelectArea('SL1')
		If Empty(SL1->L1_NUM) .AND. nOpc == 6 // Garante o orçamento posicionado na execauto
			DbSetOrder(1)
			DbSeek(xFilial("SL1") + cNumSL1)
		EndIf
		nPos := Ascan(aRotina,{|x| x[4]== nOpc})
		If ( nPos <> 0 )
			bBlock := &( "{ |a,b,c,d,e,f,g,h,i,j,k| " + aRotina[ nPos,2 ] + "(a,b,c,d,e,f,g,h,i,j,k) }" )
			Eval(	bBlock	,Alias()	,(Alias())->(Recno())	,nPos	 ,;
					Nil		,Nil		,Nil					,Nil	 ,;
					Nil		,aCabAuto	,aItAuto				,aPrcAuto)
		EndIf
	Else
		If FindFunction("P_FTVD7051")
			P_FTVD7051( 2 , @aCores )
        EndIf

		If FindFunction("U_FTVD7051")
			U_FTVD7051( 2 , @aCores )
        EndIf

		mBrowse( ,,,,"SL1",,,,,,aCores,,,,,,,.F.,cFiltro)
	EndIf
EndIf

FTVDFinishLoja()

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |MenuDef	³ Autor ³ Vendas Cliente        ³ Data ³12/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de definição do aRotina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina   retorna a array com lista de aRotina             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

Local aRotina               // Array com as rotinas da mBrowse
Local aNRotina				// Retorno do PE para adicionar no aRotina
Local nX		:= 0

If SuperGetMV("MV_LJPRVEN",,.F.)

	aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
							{ STR0003, "FTVDVenda" 	, 0 , 2 , , .T. },;	//"Visualização"
							{ STR0004, "FTVDVenda" 	, 0 , 3 , , .T. },;	//"Atendimento"
							{ STR0005, "FTVDVenda" 	, 0 , 4 , , .T. },;	//"Finaliza Venda"
							{ STR0007, "FTVDLegend()"	, 0 , 8 , , .T. } }	//"Legenda"
Else
	aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
							{ STR0003, "FTVDVenda" 	, 0 , 2 , , .T. },;	//"Visualização"
							{ STR0004, "FTVDVenda" 	, 0 , 3 , , .T. },;	//"Atendimento"
							{ STR0005, "FTVDVenda" 	, 0 , 4 , , .T. },;	//"Finaliza Venda"
							{ STR0006, "FTVDOrcam" 	, 0 , 4 , , .T. },;	//"Orçamento"
							{ STR0007, "FTVDLegend()"	, 0 , 8 , , .T. } }	//"Legenda"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PE para acrescentar mais opcoes no aRotina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("U_FTVD7053()")
	aNRotina	:= 	U_FTVD7053()

  	If ValType(aNRotina) == "A"
  		For nX	:= 1 To Len(aNRotina)
			If Len(aNRotina[nX]) == 6	// somente adiciona se o tam for compativel
				AAdd(aRotina , aNRotina[nX])
			EndIf
		Next nX
  	EndIf

EndIf

Return(ARotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDVenda  ³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Venda Assistida                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVenda(cAlias , nReg    , nOpc      , aEnch	, ;
                  cCliente, cLoja   , cFilContra, aCopyDoc, ;
                  aCabAuto,	aItAuto	, aPrcAuto  )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objetos da tela de Venda Assistida, sao eles: 	 	 ³
//³  															 ³
//³ Objetos principais:											 ³
//³ Dialog, Enchoice, ListBox, Getdados, Panel 1, Panel 2		 ³
//³ O objeto Getdados esta declarado como Private - oGetVA       |
//³  															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oEncVA																			// Objeto
Local oTitulo																			// Objeto Titulo
Local oPanVA1																			// Objeto VA1
Local oPanVA2																			// Objeto VA2
Local oPanVA3																			// Objeto VA3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Area da tela para o Define da Dialog e Posicao dos objetos	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize1 	:= MsAdvSize()															// Tamanho da tela
Local aPosObj1	:= {}																	// Area total de trabalho
Local aPosObj2	:= {}																	// Toolbar direita
Local aPosObj3	:= {}																	// Enchoice, Getdados, Panel
Local aPosObj4	:= {}																	// Panel que contem Pagamentos
Local aPosObj5	:= {}																	// Objetos dentro do painel de Totais

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define outras variaveis Local                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoEnc	:= {}																	// Campos que aparecerao na Enchoice (SL1)
Local aCpoGDa	:= {}																	// Campos que aparecerao na Getdados (SL2)
Local aCpoGDaDet:= {}																	// Campos que irao conter os detalhes dos produtos
Local aMenu     := Array(4)																// Array com as opcoes de menu
Local aAlterGD	:= {}																	// Array com os campos alteraveis da GetDados
Local aBonus	:= {}																	// Lista de produtos bonificados (cenario de vendas)
Local nCount1	:= 0																	// Contador 1
Local nCount2	:= 0																	// Contador 2
Local nCount3	:= 0																	// Contador 3
Local bBloco 																			// Bloco de codigo a executar
Local cNumCaixa := xNumCaixa()															// Codigo do usuario ativo
Local nRegSL1 	:= SL1->(Recno())														// Registro do SL1 que será tratado no retorno para a MBrowse
Local lAltDados := .T.																	// Variavel que ira controlar a permissao para alterar as informarcoes da enchoice e getdados
Local nTent 	:= 0																	// Nr. de tentativas
Local cMay		:= ""																	// Guarda o cod. do orcamento a ser verificado
Local nSaveSx8 	:= GetSx8Len()															// Guarda a posicao salva do SX8
Local nX        := 0																	// Auxiliar nos comandos For...Next
Local aFuncUsu  := {}                              										// aFuncoes de usuario.
Local aAtalho   := {}                              										// Controle de atalhos da toolbar
Local aFuncTpl  := {}                              										// aFuncoes de Template.
Local lContAtend:= .T. 																	// Retorno do ponto de entrada FTVD7032. Se FALSO retorna para a MBrowse e não permite continuar.
Local lCenVenda	:= SuperGetMv("MV_LJCNVDA",,.F.)										// Indica se existe integracao com cenario de vendas
Local lPrcBonus	:= .F.																	// Indica se o bonus foi processado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas no calculo de fator                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lUsouFator	:= .F. 																// Indica se esta usando fator financeiro na venda
Local nFator		:= 0																// Indica qual eh o fator financeiro
Local cAdmFator		:= ""																// Indica a Adm. usada no fator financeiro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis com informacoes de parametrizacoes                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCliPad   := IIf( Valtype(cCliente) <> "C", SuperGetMV( "MV_CLIPAD" ), cCliente )	// Cliente
Local cLojPad   := IIf( Valtype(cLoja)  <> "C", SuperGetMV( "MV_LOJAPAD" ), cLoja )		// Loja
Local aCopyDev	:= Iif( Valtype(aCopyDoc) == "U", {}, aCopyDoc )						// Dados para troca
Local cVendPad  := If(ExistBlock("FT701VP"), ExecBlock("FT701VP",.F.,.F.), SuperGetMV( "MV_VENDPAD" ))                                          	// Variavel que recebe o conteudo do parametro MV_VANDPAD

//-- Controle de Log.
Local nHandle     := -1
Local cLjArq      := Space(8)
Local lLog1       := ( SubStr(FTVDGetProfile("LOGERRO"),1,1) == "S" )
Local aCloaCols   := {}
Local cImpressora := FTVDGetStation("IMPFISC")
local cPorta	  := FTVDGetStation("PORTIF")
Local aVetTemp    := {}
Local lSair		  := .F.
Local aDocDev     := {}                 // Serie e numero do documento de entrada gerado pela rotina troca/devolucao

Local nPosProd 	  := 0
Local nPosTES 	  := 0
Local nPosQuant   := 0
Local nPosPRCTab  := 0
Local nPosValDesc := 0
Local nAtalho     := 5			// Controle das teclas de atalho da toolbar
Local lTefPendCS  := .F.		// Controla se existe TEF Pendente da CLISITEF
Local aTefBKPCS   := {}			// Guarda a transacao TEF Pendente da CLISITEF
Local cAlterCond  := ""			// Guarda a condicao de pagamento escolhida
Local nVlrAcrsFi  := 0 			// Variavel para calculo do juros sobre o valor financiado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa como Cupom Fiscal.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lVAssConc	 := FTVDVassConc(1)				//Indica se o cliente utiliza a Vda Assistida Concomitante

Local nTamL4_FORMAID  	:= 0
Local nTamL4_CHEQUEID	:= IIf(SL4->(FieldPos("L4_CHEQID"))>0,TamSx3("L4_CHEQID")[1],1)	// Tamanho do campo L4_CHEQID
Local nTamLQ_VEND		:= TamSx3("LQ_VEND")[1]    		// Tamanho do campo LQ_VEND
Local nTamLQ_NOMVEND	:= TamSx3("LQ_NOMVEND")[1] 		// Tamanho do campo LQ_NOMVEN
Local nTamLQ_CLIENTE	:= TamSx3("LQ_CLIENTE")[1] 		// Tamanho do campo LQ_CLIENT
Local nTamLQ_LOJA		:= TamSx3("LQ_LOJA")[1]   		// Tamanho do campo LQ_LOJA
Local nTamLQ_NOMCLI		:= TamSx3("LQ_NOMCLI")[1] 		// Tamanho do campo LQ_NOMCLI
Local nRetPis 			:= SuperGetMV("MV_VRETPIS")		// Valor minimo para dispensa de retencao de PIS.
Local nRetCof 			:= SuperGetMV("MV_VRETCOF")		// Valor minimo para dispensa de retencao de COFINS
Local nRetCsl 			:= SuperGetMV("MV_VRETCSL")		// Valor minimo para dispensa de retencao de CSLL
Local lIntegLoja 		:= SuperGetMV("MV_INTEEMS")		// Define se existe integracao do SIGALOJA com o sistema EMS
Local lTefMilha 		:= SuperGetMV("MV_TEFMILH")		// Ativa as transacöes de milhagens
Local cTpComiss			:= SuperGetMv("MV_LJTPCOM",,"1")//Tipo de calculo de comissao utilizado (1-Para toda a venda (padrao),2-Por item)
Local cLJDTORC			:= SuperGetMV("MV_LJDTORC")		// Verifica se a data do orcamento deve ser atualizada
Local lLJDTOrc			:= .T.							// Controle da atualizacao da data do pagamento
Local aLeg				:= LjAnalisaLeg(24)				// Verifica se o estado e Amazonas
Local nStorc			:= SL1->(FieldPos("L1_STORC")) 	// Vrifica se existe o campo "L1_STORC"
Local lPedRes			:= SL1->(FieldPos("L1_PEDRES")) > 0	//Verifica se existe o Campo "L1_PEDRES"
Local lPedVen			:= FTVDPedVen(.F.) .AND. SLR->(FieldPos("LR_CODCONT")) > 0 .AND. SLR->(FieldPos("LR_FDTENTR")) > 0		//Verifica se esta preparado para emissao de Ped. Venda
Local lTemGeraNOrc		:= .F.							//Se tem função especial para numero de orcamento
Local lValida           := .F.
Local lUsaTurno			:= lPedVen .AND. SLR->(FieldPos("LR_TURNO")) > 0 .AND. LJAnalisaLeg(47)[1]	//Verifica se esta preparado para utilzar a selecao de turnos de entrega
Local lCalcIPI          := .T.
Local aRet				:={} //Utilizado no ponto de entrada FT701BTN
//Variaveis do EXECAUTO
Local aValidGet			:= {}									//variavel contendo os campos de cabeçalho
Local lRet				:= .F.									//variavel logica para verificar se continua o processamento ou nao
Local AutoReadVar		:= ""									//Variavel usada para atualizar as variaveis de memoria no EXECAUTO
Local aColsAux			:= {}									//Variavel auxiliar do aCols
Local aColsDetAux		:= {}									//Variavel auxiliar do aColsDet
Local nPos				:= 0									//Ponteiro de localizacao dentro do array
Local nY				:= 0									//Contador
Local nTamLR_ITEM		:= TamSX3("LR_ITEM")[1]					//Variavel que guarda o tamanho do campo LR_ITEM
Local cItem				:= Replicate("0",nTamLR_ITEM)			//Variavel para o tratamento do sequencial do item
Local cFrmAux			:= ""									//Forma de Pagamento Auxiliar
Local nPosDtItem		:= 0									// Posicao do numero do item
Local nPosDtProd		:= 0									// Posicao do Codigo do produto
Local nPosItem			:= 0									// Posicao do numero do item
Local nPosLQ_CONDPG	:= IIF(lAutoExec,Ascan(aCabAuto,{|x| Alltrim(x[1]) == "LQ_CONDPG"}),0)

// Botões da Venda
Local bSalOrc
Local bSalVen
Local lAlteraPrc  := .F.
Local bSair

Local aDadosCNeg		:= {}									//vetor com as informacoes referentes a Condicao Negociada

If nOpc == 6 // se for apenas alteração, trata como visualização mas permite gravar alteração de parcelas
	nOpc := 2
	lAlteraPrc := .T.
EndIf

bSalOrc := {||	IIf((FTVD01VReg("SA1")) .AND. (FTVD01VReg("SA3")) .AND. (FTVD01VReg("SE4")),	;
						IIf(FTVDSetKeys() .AND. FTVDVldNCC( nOpc ), (FTVDAtuPgt(cAlterCond,nOpc,@nVlrAcrsFi),IIf(FTVDVldF4(), IIf( lLog1, ( aCloaCols := aClone(aCols), LJGrLog(@nHandle, M->LQ_NUM, @cLJArq, cImpressora, cPorta) ), Nil ), Nil), ;
						Iif(FTVDVldF4(), Iif( nOpc <> 2 .OR. lAlteraPrc, FTVDGravacao(If(lAlteraPrc,4,1), If(lAlteraPrc,1,nOpc), nSaveSX8, @lSair, nHandle, aDocDev, lLJDTOrc, @lTefPendCS, @aTefBKPCS, NIL, NIL, @nVlrAcrsFi), Nil ), Nil ), ;
						Iif(FTVDVldF4(), Iif( lLog1, LJDelLog(	nHandle, aCloaCols, aCols, cLJArq, M->LQ_NUM, M->LQ_DESCONT, M->LQ_CLIENTE	, M->LQ_LOJA), Nil ), Nil ) , ;
						Iif(FTVDVldF4(), Iif( lSair, IIF(!lAutoExec,oDlgVA:End(), Nil ), Nil ), Nil )), Nil ), Nil ) }

bSalVen := {||	IIf((FTVD01VReg("SA1")) .AND. (FTVD01VReg("SA3")) .AND. (FTVD01VReg("SE4")),	;
						IIf(FTVDSetKeys(), (FTVDAtuPgt(cAlterCond,nOpc,@nVlrAcrsFi), Iif( lLog1, ( aCloaCols := aClone(aCols), LJGrLog(@nHandle, M->LQ_NUM, @cLJArq, cImpressora, cPorta) ), Nil ), ;
						Iif( lCenVenda .AND. !lPrcBonus .AND. !lAutoExec, LjMsgRun(STR0142,,{|| FTVD7Bonus(nOpc,@lTefPendCS,@aTefBKPCS,@aBonus), lPrcBonus := .T. } ), Nil),; // Processando bonificação
						Iif( nOpc <> 2, FTVDGravacao(2, nOpc, nSaveSX8, @lSair, nHandle, aDocDev, lLJDTOrc, @lTefPendCS, @aTefBKPCS, Nil, M->LQ_TPFRET, @nVlrAcrsFi), Nil ), ;
						Iif( lLog1, LJDelLog(	nHandle, aCloaCols, aCols, cLJArq ,M->LQ_NUM, M->LQ_DESCONT, M->LQ_CLIENTE	,M->LQ_LOJA), Nil ), ;
						Iif( lCenVenda .AND. Len(aBonus)>0 , FTVDTelaBon(@aBonus), Nil ), ;
						Iif( lSair, oDlgVA:End(), Nil )), Nil ), Nil ) }

bSair   := {||	IIf(FTVDSetKeys(), (Iif( lLog1, ( aCloaCols := aClone(aCols), LJGrLog(@nHandle, M->LQ_NUM, @cLJArq, cImpressora, cPorta) ), Nil ), ;
						Iif( lLog1, LJDelLog(	nHandle		, aCloaCols		, aCols			, cLJArq, ;
						M->LQ_NUM	, M->LQ_DESCONT	, M->LQ_CLIENTE	, M->LQ_LOJA), Nil ), ;
						MBrChgLoop(.F.), oDlgVA:End()), Nil )	}


Default cFilContra		:= ""
Default aCabAuto		:= {}
Default	aItAuto			:= {}
Default aPrcAuto        := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa array dos produtos a fazer Solicitacao de compras 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. FindFunction("LA590SetSC") .AND. cValToChar( SuperGetMv("MV_LJGERSC",,1) ) $ "2|3"
	LA590SetSC()
Endif

//Atribuindo valor falso a variavel static lFreteAlt do fonte FATA701A.PRW
FTVDSetFret(.F.)

If (LjNfPafEcf(SM0->M0_CGC) .AND. nOpc == 4) .OR. (Len(aLeg) >= 1 .AND. nOpc == 4)
	If LjNfPafEcf(SM0->M0_CGC) .OR. aLeg[1]
		If nStOrc > 0
			If UPPER(SL1->L1_STORC) == "C"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ "Orçamento cancelado. Não poderá ser impresso."  ### "Atenção"³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lAutoExec
					Alert(STR0118, STR0015)
				Else
					ConOut(STR0118)
				EndIf
				Return(.F.)
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ "Criar o campo L1_STORC, conforme boletim técnico do BOPS 117209" ### "Atenção"³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAutoExec
				Alert(STR0117, STR0015)
			Else
				ConOut(STR0117)
			EndIf
			Return(.F.)
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define GetDados da tela de Venda Assistida, Os outros objetos³
//³ estao declarados como Local (Dialog, Enchoice, ListBox,      |
//| Panel 1, Panel 2)											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oGetVA
Private lpTPAbISS := ( SuperGetMV("MV_TPABISS",, "1") == "2" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for interface MDI redefine o tamanho da tela para evitar  ³
//³ o scroll horizontal e vertical                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SetMDIChild()
	aSize1[5] := aSize1[5] - 12
	aSize1[3] := aSize1[5] / 2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objetos que devem ser Private                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oDlgVA										// Contem a dialog principal
Private oPgtos										// Contem as parcelas de pagamento
Private oPgtosSint									// Contem as parcelas de pagamento sintetizadas
Private oDescCondPg									// Descricao da condicao de pagamento (qdo utilizada via SE4)
Private oCondPg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis Private para a rotina de reserva            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cLojaLocal	:= ""							// Codigo (LJ_CODIGO) da loja local

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define outras variaveis Private                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cTabPad 	:= SuperGetMV("MV_TABPAD")			// Tabela de preco padrao
Private aFontes		:= {}								// Array com os fontes a serem utilizados para exibicao da tela
Private aPosCpo		:= {}								// Contem posicao relativa dos campos do aCols
Private aPosCpoDet 	:= {}								// Contem posicao relativa dos campos do aColsDet (array de detalhes dos produtos)
Private aBotTB		:= {}								// Array com os botoes da toolbar
Private aTela[0][0],aGets[0]							// Variaveis para validacao da enchoice
Private	nMoedaCor	:= 1                                //Moeda da venda
Private lVisuSint	:= If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.) 	//Indica se a interface utilizará a forma de visualização sintetizada ou a antiga, evitando problemas com a metodologia anterior
Private aPgtos		:= { {Ctod(Space(8)),0,Space(2),{},NIL,NIL,NIL,If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Space(nTamL4_CHEQUEID)} } // Array para o objeto oPgtos
Private aPgtosSint	:= { {Space(02),0,TransForm(0,PesqPict("SL4","L4_VALOR",,nMoedaCor)),If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Ctod(Space(8)),{},Space(nTamL4_CHEQUEID)} } // Array para o objeto oPgtosSint
Private aAdmFinanc 	:= {}								// Array com as administradoras financeiras
Private nDecimais 	:= MsDecimais(nMoedaCor)			// Casas decimais que esta trabalhando o sistema
Private nTxMoeda    := 1                               // Taxa da moeda
Private cDescCondPg	:= Space(TamSX3("E4_DESCRI")[1])	// Descricao da condicao de pagamento (qdo utilizada via SE4)
Private bRefresh	:= {|| oGetVA:oBrowse:Refresh() }	// Bloco de codigo que sera chamado na funcao MafisRef (funcao fiscal)
Private aDesconto 	:= { 0, 0, 0 }						// Array para controle do desconto [1]-Tipo (1-Antes da cond.pg|2-Depois) [2]-%Desconto [3]-Vlr.Desconto
Private aAcrescimo	:= { 0, 0 }							// Array para controle do acrescimo [1]-Valor do acrescimo [2]-Percentual do acrescimo
Private nRotina 	:= nOpc 							// Variavel que indica qual a opcao selecionada no menu (aRotina) | 1-Pesquisar 2-Visualizar 3-Atendimento 4-Finaliza Venda
Private aColCustom  := {} 								// Coluna customizada no ListBox de Parcelas
Private lRecebe		:= .F.								// Variavel que indica que esta sendo efetuado recebimentos (LOJXREC)
Private lLayAway    := .F.                             // Indica se a venda corresponde a finalizacao de Lay-Away(POR|EUA)
Private aTitulo		:= {}									// Array com os titulos a serem recebidos (LOJXREC)
Private cOldTpFrete		:= ""							// Armazena o tipo de frete usado para gravar o orcamento


Private aPISCofCSL  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do array aTotais												³
//³ 															 			³
//³ Observacoes:		 													³
//³ 	1) Dimensao 4 x 4	 									 			³
//³ 	2) O tamanho maximo do titulo deve ser 15 caracteres	 			³
//³ 															 			³
//³ [Titulo]		[Valor]	[Objeto do valor]	[Picture]	[Objeto do SAY]	³
//³ [1] - Sub-total															³
//³ [2] - Desconto %													 	³
//³ [3] - Desconto $												 		³
//³ [4] - Total da venda											 		³
//³ [5] - Total das parcelas										 		³
//³ [6] - Troco             										 		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao esquecer de passar o parametro de Moeda corrente na PesqPict³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTotais	:= {{ STR0029	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Sub-total + impostos"
					 {STR0030	, 0, Nil, PesqPict("SL1", "L1_DESCNF" ,,nMoedaCor), NIL},;  //"Desconto %"
 					 {STR0031	, 0, Nil, PesqPict("SL1", "L1_DESCONT",,nMoedaCor), NIL},;  //"Desconto $"
 					 {STR0032	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Total de Mercadorias"
 					 {STR0033	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Total Parcelas"
 					 {STR0034	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Troco"
 					 {STR0233	, 0, Nil, PesqPict("SL1", "L1_DESCONT",,nMoedaCor), NIL}}  //"Suframa"

Private aRodape := {{"",NIL}}
Private bConsCredit := {|| (SA1->(DbSetOrder(1)),IIf(SA1->(DbSeek(xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA)),;
                           fConsWizard({	SA1->A1_NOME	, SA1->A1_PESSOA	, SA1->A1_NREDUZ	, SA1->A1_END,;
                           					SA1->A1_CEP		, SA1->A1_DDD		, SA1->A1_TEL		, SA1->A1_CGC,;
                           					SA1->A1_RG		, SA1->A1_DTNASC}),.T.))}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do array aFuncoes												³
//³ 																		³
//³ Tem como objetivo definir TODAS as funcoes que estao disponiveis para 	³
//³ a interface de venda													³
//³ 															 			³
//³ Observacoes:		 													³
//³ 	1) Dimensao n x 8	 									 			³
//³ 															 			³
//³ Conteudo das colunas										 			³
//³ 															 			³
//³ [1] - Titulo para o menu										 		³
//³ [2] - Titulo para botao	(tip)											³
//³ [3] - Resource															³
//³ [4] - Funcao a ser executada 										 	³
//³ [5] - Aparece na toolbar lateral ? (TRUE / FALSE)						³
//³ [6] - Habilitada ? (TRUE / FALSE)					 					³
//³ [7] - Grupo	(1 - Gravacao, 2 - Detalhes, 3 - Estoque, 4 - Outros)       ³
//³ [8] - Tecla de atalho                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ******************  I  M  P  O  R  T  A  N  T  E  ********************* ³
//³ A ordem dos itens do array aFuncoes nao pode ser alterados              ³
//³ Se for criada uma nova opcao, essa deverah ser criada por ultimo.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aFuncoes := {	{STR0035, STR0036, "SALVAR",	bSalOrc																																, .T., .T., 1, {VK_F4,   "F4"} },;		// "Como orcamento" ### "Gravar como orcamento"
						{STR0037, STR0038, "PEDIDO",	bSalVen																																, .T., .F., 1, {VK_F5,   "F5"} },;		// "Como venda"### "Gravar como venda"
						{STR0039, STR0039, "FINAL",		bSair																																, .T., .T., 1, {VK_F6,   "F6"} },;		// "Sair" ### "Sair"
						{STR0040, STR0041, "PRECO",		{|| IIf(FTVDSetKeys(), FTVDDefPag(.F., @oPanVA3, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, @cAlterCond, NIL, @nVlrAcrsFi), nil)}	, .T., .T., 2, {VK_F7,   "F7"} },;		// "Pagamento" ### "Definir pagamentos"
						{STR0042, STR0043, "BMPVISUAL",	{|| IIf(FTVDSetKeys(), FTVDDetItem(nOpc, @lTefPendCS, @aTefBKPCS), nil) } 															, .T., .T., 2, {VK_F8,   "F8"} },;		// "Item" ### "Detalhar item"
						{STR0044, STR0045, "CARGA",		{|| IIf(FTVDSetKeys(), FTVDFrete(nOpc), nil)	}																						, .T., .T., 2, {VK_F9,   "F9"} },;		// "Frete" ### "Detalhar frete"
						{STR0046, STR0047, "HISTORIC",	{|| IIf(FTVDSetKeys(), FTVDDetCli( M->LQ_CLIENTE ), nil) }																			, .F., .T., 2, {VK_F10, "F10"} },;		// "Cliente" ### "Detalhar cliente"
						{STR0048, STR0049, NIL,			{|| IIf(FTVDSetKeys() .AND. nOpc<>2,FTVDBtnRes( 1 ), nil) }																			, .F., .T., 3, {VK_F11, "F11"} },;		// "Efetuar reserva" ### "Reservar produto"
						{STR0050, STR0051, NIL,			{|| IIf(FTVDSetKeys() .AND. nOpc<>2,FTVDBtnRes( 2 ), nil) }																			, .F., .T., 3, {VK_F12, "F12"} },;		// "Consultar reserva" ### "Consultar reserva de produto"
						{STR0052, STR0053, NIL,			{|| IIf(FTVDSetKeys(), FTVDEstoqu(), nil) }																							, .F., .T., 3, {1, "Ctrl+A"} },;		// "Consultar estoque" ### "Consultar estoque de produto"
						{STR0054, STR0054, "BUDGETY",	{|| IIf(FTVDSetKeys() .AND. nOpc<>2,FTVDVldDesc( oPanVA3 ), nil) }																	, .T., .T., 2, {2, "Ctrl+B"} },;		// "Desconto" ### "Desconto"
						{STR0055, STR0055, "PRECO",		{|| IIf(FTVDSetKeys() .AND. nOpc<>2,FTVDTabela(), nil) }																				, .T., .T., 2, {3, "Ctrl+C"} },;		// "Tabela de Preços" ### "Tabela de Preços"
						{STR0115, STR0115, "CHAVE2",	{|| IIf(FTVDSetKeys(), FTVDCONSEL( nOpc, SuperGetMV("MV_TEFGRT") ), nil) } 															, .T., .T., 4, {5, "Ctrl+E"}  }}		// "Consulta Eletronica" ### "Consulta Eletronica"



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja executado por EXECAUTO nao tem objeto para ser atualizado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAutoExec
	bRefresh	:= {|| .T. }
EndIf


If SuperGetMv("MV_LJCATPR",.F.,.F.) .AND. !lAutoExec

    //Funcionalidade para apenas TOP
	#IFDEF TOP
		nAtalho++
		aAtalho  := FTVDAtalho(nAtalho)
		AAdd(aFuncoes, {STR0178, STR0178 , "BMPVISUAL", {|| If(nOpc<>2, LjMsgRun(STR0177,,{|| FTVDConPro(1, aCpoGDa) } ), Nil) }, .T., .T., 4, aAtalho} ) //Aguarde. Consulta....##"Pesquisa Produtos na Categoria de Produtos" ##"Pesquisa Produtos na Categoria de Produtos"

		nAtalho++
		aAtalho  := FTVDAtalho(nAtalho)
		AAdd(aFuncoes, {STR0179, STR0179, "BMPVISUAL", {|| If(nOpc<>2, LjMsgRun(STR0177,,{|| FTVDConPro(2, aCpoGDa) } ), Nil) }, .T., .T., 4, aAtalho} ) //Aguarde. Consulta.... ##"Pesquisa Produtos Equivalentes" ##"Pesquisa Produtos Equivalentes"
	#ENDIF

EndIf
If HasTemplate("DRO")
	If SuperGetMv("MV_PLSATIV",.F.,.F.) .AND. SuperGetMv("MV_PLSDRO",.F.,.T.)
		DbSelectArea("BSP")
		BSP->(DbSetOrder(1))
		If SuperGetMv("MV_PLSLDR",.F.,"") == ""
			If !lAutoExec
				Aviso(STR0136,STR0137,{"Ok"},2) //"INTEGRAÇÃO PLS"##"Para a Integração com PLS necessita criar o Parametro 'MV_PLSLDR' para informar o Tipo de Lançamento no Módulo Plano de Saúde"
			Else
				ConOut(STR0136 + " - " + STR0137)
			EndIf
			Return
		Else
			 If !BSP->(DbSeek(xFilial("BSP")+SuperGetMv("MV_PLSLDR",.F.)))
			 	If !lAutoExec
	 	   			Aviso(STR0136,STR0138,{"Ok"},2)//"INTEGRAÇÃO PLS"##"Para a Integração com PLS necessita criar um Tipo de Lançamento no Módulo Plano de Saúde de acordo com informado no parametro 'MV_PLSLDR'"
	 	   		Else
	 	   			ConOut(STR0136 + " - " + STR0138)
	 	   		EndIf
	   		 	Return
	   		 Else
	   		     If BSP->BSP_TIPSER <> "1"
	   		     	If !lAutoExec
		   		     	Aviso(STR0136,STR0139,{"Ok"},2)//"INTEGRAÇÃO PLS" ##"Para a Integração com PLS o Tipo de Lançamento no Módulo Plano de Saúde informado no parametro 'MV_PLSLDR' tem quer ser débito"
	   		     	Else
	   		     		ConOut(STR0136 + " - " + STR0139)
	   		     	EndIf
	   		 		Return
	   		     Endif
	   		 Endif
		Endif
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se utiliza impressao Concomitante, tem permissao para ³
//³impressao de NF e eh finalizacao da venda, verifica se³
//³o orcamento foi criado como CF ou NF.                 ³
//³Não realiza validação quando visualização nOpc = 2    ³
//³DEFAULT: Impressao de Cupom Fiscal                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> 2
	LJNFFimVd(.T., .T., NIL)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soh define o tamanho do SX3 caso o campo exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisuSint
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tamanho do campo L4_FORMAID³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTamL4_FORMAID  	:= TamSX3("L4_FORMAID")[1]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui a opcao "Fator Financeiro" no menu Outros            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAtalho++
aAtalho  := FTVDAtalho(nAtalho)
AAdd(aFuncoes, {STR0105, STR0105, NIL, {|| If(nOpc<>2, FTVDFator(@oPanVA3,@lUsouFator,@nFator,@cAdmFator), Nil) }, .F., .T., 4, aAtalho} ) //"Financiamento" ## "Financiamento"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui o botao Troca de Mercadorias apenas se a nova funcao existir no repositorio.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("FATA720")
    nAtalho++
    aAtalho  := FTVDAtalho(nAtalho)
	AADD( aFuncoes,	 {STR0112, STR0112, "reload",;
	{|| If(FUNNAME() == "FATA701", FATA720(	M->LQ_CLIENTE, M->LQ_LOJA, .T., @aDocDev,;
												nOpc, oPanVA3:lVisibleControl ),.F.) }, .T., .T., 4, aAtalho })	//"Troca de Mercadorias" ### "Troca de Mercadorias"
EndIf

If cPaisLoc <> "BRA"
	nAtalho++
	aAtalho := FTVDAtalho(nAtalho)
	Aadd(aFuncoes,{STR0083,STR0083,"EDIT",{|| If(nOpc<>2,FTVDMoeda(),Nil)}, .T., .T.,2, aAtalho})  //"Moeda"###"Moeda"
	If cPaisLoc $ "POR|EUA"
		nAtalho++
		aAtalho := FTVDAtalho(nAtalho)
		Aadd(aFuncoes,{STR0084,STR0084, "AUTOM",	{|| If(nOpc<>2,FTVDLayAway(aCpoGDaDet),Nil) }, .T., .T., 2, aAtalho})   // "Lay-Away"### "Lay-Away"
	EndIf
	aPgtos := { {Ctod(Space(8)),0,Space(3),{},NIL,nMoedaCor,Ctod(Space(8)),If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Space(nTamL4_CHEQUEID)} }
EndIf
If CrdxInt()
	nAtalho++
	aAtalho := FTVDAtalho(nAtalho)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Cliente(CRD)","Selecionar cliente"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aFuncoes,{STR0098,STR0099,"POSCLI",{|| If(nOpc<>2,FTVDCliCRD(),Nil)}, .T., .T., 4, aAtalho} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o array aCrdCliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetCRDClie(.T.)

	nAtalho++
	aAtalho := FTVDAtalho(nAtalho)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Credito","Analisar credito"	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aFuncoes,{STR0096,STR0097,"SIMULACAO",{|| If(nOpc<>2,FTVDCRDAval(nOpc),Nil)}, .T., .T., 4, aAtalho} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver integracao com cenario de vendas, exibe o botao³
//³para consulta de bonificacao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCenVenda
	nAtalho++
	aAtalho := FTVDAtalho(nAtalho)
	AAdd(aFuncoes,{STR0144,STR0145,"BONUS",{||FTVDConBon()},.T.,.T.,4,aAtalho}) //"Bônus"###"Exibe produtos bonificados para a venda atual"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao FTVD7016 para Fidelizacao (CRDXFUNE)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction( "FTVD7016()" )
	aFunc :=FTVD7016(nOpc)
	If ValType( aFunc ) == "A"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todas as configuracoes de outros devem ir para a pasta "Outros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aFunc )
			AAdd( aFuncoes, aFunc[nX] )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui a opcao Turno            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTurno
	nAtalho++
	aAtalho  := FTVDAtalho(nAtalho)
	AAdd(aFuncoes, {STR0180 , STR0180 , "CLOCK01", {|| If(nOpc<>2, FTVDTurno(), Nil) }, .T., .T., 4, aAtalho} ) //"Periodo de Entrega
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona Botao de Perfil da Entidade                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("TK010isPerfil") .AND. TK010isPerfil()
	nAtalho++
	aAtalho  := FTVDAtalho(nAtalho)
	AAdd(aFuncoes, {STR0291 , STR0291 , "GRAF2D", {|| Iif(Empty(M->LQ_CLIENTE) .OR. Empty(M->LQ_LOJA),; //"Perfil do Cliente"
		 MsgAlert(STR0292),; //"Preencha o Cliente/Loja."
		 TK010Con(,,,,,"SA1",M->LQ_CLIENTE+M->LQ_LOJA)) }, .T., .T., 4, aAtalho} )
EndIf

AAdd(aFuncoes, {STR0072, STR0072, "SALARIOS",	{|| IIf(Lj7SetKeys() .AND. LJ7Recebe(nOpc, @oTitulo),Lj7DefPag(.F., @oPanVA3	, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, @cAlterCond, NIL, @nVlrAcrsFi, Nil, Nil, @aDadosCNeg), nil) }					, .T., .T., 4, {4, "Ctrl+D"} })		// "Recebimentos" ### "Recebimentos"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada de Templates para customizacao da barra aFuncoes        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate( "FTVD7016" )
	aFuncTpl := ExecTemplate( "FTVD7016", .F., .F., {nOpc, nAtalho} )

	If ValType( aFuncTpl ) == "A"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todas as configuracoes de outros devem ir para a pasta "Outros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aFuncTpl )
			AAdd( aFuncoes, aFuncTpl[nX] )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao do parâmetro nOpc no ponto de entrada FTVD7016³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "FTVD7016" )   .AND. !ExistTemplate( "FTVD7016" )
	aFuncUsu := ExecBlock( "FTVD7016", .F., .F., {nOpc, nAtalho} )

	If ValType( aFuncUsu ) == "A"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todas as configuracoes de outros devem ir para a pasta "Outros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aFuncUsu )
			AAdd( aFuncoes, aFuncUsu[nX] )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para validar o acesso a tela de atendimento da venda³
//³ Se retornar falso, volta para a MBrowse.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "FTVD7032" )
	lContAtend := ExecBlock( "FTVD7032", .F., .F., { nOpc } )
	If ValType( lContAtend ) == "L" .AND. !lContAtend
		Return Nil
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos aCols    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader[0], aCols
Private aColsDet 	:= {}		// Variaveis que irao conter os detalhes dos produtos
Private aHeaderDet 	:= {} 		// Variaveis que irao conter os detalhes dos produtos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos TEF      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nValorBase   := 0
Private nEntrada     := 0
Private aTefDados    := {}
Private aParcTef     := {}
Private aTefMult     := {}
Private cGaranch     := ""
Private aCartaoMH    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas pela NCC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aNCCItens  := {}
Private nNCCUsada  := 0
Private nNCCGerada := 0

If LjNfPafEcf(SM0->M0_CGC)
	If lFiscal
	 	If ! LjVldSerie()
			Return (.F.)
		EndIf
	EndIf
Else
 	If ! LjVldSerie()
		Return (.F.)
	EndIf
EndIf

If cPaisLoc <> "BRA"
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Variaveis utilizadas para Impostos Variaveis ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	Private nVlrImpDisc  := 0  //Total dos impostos discriminados
   	Private aImpsSL1  := {}
   	Private aImpsSL2  := {}
   	Private aTotImpsV := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	O array aDadosJur armazena os resultados do calculo dos juros ou desconto      ³
	//³	financeiro sendo que o mesmo eh valorizado na funcao Lj010RecVB, que se        ³
	//³	encontra no Loja010c.prw                                                       ³
	//³                                                                                ³
	//³	Descricao do Array                                                             ³
	//³	aDadosJur[1] => Total do acrescimo                                             ³
	//³	aDadosJur[2] => Valor Liquido da Venda                                         ³
	//³	aDadosJur[3] => Valor Base da Venda                                            ³
	//³	aDadosJur[4] => Valor total dos impostos                                       ³
	//³	aDadosJur[5] => Total de desconto                                              ³
	//³	aDadosJur[6] => Valor anterior do imposto                                      ³
	//³	aDadosJur[7] => Taxa de juros			                                       ³
	//³	aDadosJur[8] => Percentual de desconto                                         ³
	//³	aDadosJur[9] => Valor do desconto financeiro                                   ³
	//³	                                                                               ³
	//³	                                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	Private aDadosJur := {0,0,0,0,0,0,0,0,0}
   	Private aMoedas   := {}
  	Private aTroco    := {0,0,0,0,0}
    Private cSimbCheq := AllTrim(MVCHEQUE)
    Private oLBBaixa //Objeto utilizado na rotina de troco localizada...
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os tipos de titulo, correspondentes as moedas, no arquivo SX5...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	For nX := 1	To MoedFin()
    	If(!(Empty(SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))))
			FTVDCriaSimb(nX)
      	EndIf
   	Next nX
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o registro esta sendo utilizado                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo txt para semafaro, para não permitir finalizar  ³
	//³ dois orcamento ao mesmo tempo, nome do arquivo:              ³
	//³ FILIAL+ORCAMENTO.CAIXA                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !FTVDXSL1('C')
		Return .F.
	EndIf
	If !SoftLock(cAlias)
		Return .F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica qual a opcao selecionada e valida se pode ou nao entrar na     ³
//³ rotina. Nao permitir acessar finalizacao de venda se jah existe um      ³
//³ documento fiscal atrelado ao orcamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. (!Empty(SL1->L1_DOC) .OR. !Empty(SL1->L1_DOCPED) .OR. (lPedRes .AND. !Empty(SL1->L1_PEDRES)))
	If !lAutoExec
		Aviso( STR0019, STR0071, {STR0028} )  // "Atenção" ### "Esse orçamento já foi finalizado." ### "Ok"
	Else
		ConOut(STR0071)
	EndIf
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a data de validade do orcamento. Nao permite finalizar a venda ³
//³ se o orcamento jah estiver vencido                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. Empty(Trim( SL1->L1_FILRES+SL1->L1_ORCRES )) .AND. SL1->L1_DTLIM < dDatabase
	If !lAutoExec
		Help( "", 1, "DTVENCIDO" )
	Else
		ConOut(STR0243) // "Orcamento Vencido"
	EndIf
	FTVDXSL1('D')
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario eh um caixa para poder efetuar atendimentos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IsCaixaLoja( cNumCaixa ) .AND. (nOpc == 3 .OR. nOpc == 4) .AND. !lAutoExec
	Aviso( STR0056, STR0057 + Alltrim(cUserName) + ;  //"Atenção" ### "O usuário "
	STR0058, {STR0028} )  //" não poder  fazer vendas. Utilize a opção Senhas/Caixas no Menu Miscelânea para incluir um Caixa. Caso já exista um cadastrado, re-entre no sistema com uma senha de Caixa." ### "Ok"
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario e fiscal e se o remote e LINUX ,pois o mesmo nao pode efetuar atendimentos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (GetRemoteType() == REMOTE_LINUX .AND. lFiscal ) .AND. !lAutoExec
	Aviso( STR0056, STR0141 , {STR0028} )  //" Atencao## "Não é permitido efetuar o atendimento para o usuário fiscal no ambiente LINUX " ### "Ok"
	Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verifica se M0_ESTCOB esta preenchido para a validacao referente a legislacao  |
//| de acordo com cada estado 													   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(SM0->M0_ESTCOB)
   //"Foi detectado que o campo referente ao estado de cobranca(M0_ESTCOB) nao esta configurado."
   //"Solicite ao Administrador para configurar o arquivo sigamat.emp."
	If !lAutoExec
		MsgStop(STR0113 + CRLF + STR0114)
 	Else
 		ConOut(STR0113 + CRLF + STR0114)
  	EndIf
   Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se utiliza impressao Concomitante, tem permissao para ³
//³impressao de NF e eh finalizacao da venda, verifica se³
//³o orcamento foi criado como CF ou NF.                 ³
//³DEFAULT: Impressao de Cupom Fiscal                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (FTVDConcNota() .OR. !lFiscal ) .AND. nOpc == 4 .AND. !lAutoExec
	If SL1->(FieldPos("L1_IMPNF")) > 0
		If SL1->L1_IMPNF
			dbSelectArea("SA1")
			dbSetOrder(1)
			If dbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA)
				LJNFFimVd(.T.,.F.,.T.)		//Altera para emissao de Nota Fiscal
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta o tamanho do array aBotTB (botoes da toolbar)                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aBotTB := Array( Len(aFuncoes) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos do cabecalho 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SL1->(FieldPos("L1_NUMORC")) > 0 .AND. SL1->(FieldPos("L1_TPORC")) > 0 .AND. LjNfPafEcf(SM0->M0_CGC)
	aCpoEnc	:= { "LQ_NUMORC", "LQ_VEND", "LQ_NOMVEND", "LQ_CLIENTE", "LQ_LOJA", "LQ_NOMCLI", "LQ_DTLIM" }
Else
	aCpoEnc	:= { "LQ_NUM", "LQ_VEND", "LQ_NOMVEND", "LQ_CLIENTE", "LQ_LOJA", "LQ_NOMCLI", "LQ_DTLIM" }
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos dos itens 									 ³
//³ 															 ³
//³ LR_ITEM		-	01											 ³
//³ LR_PRODUTO	-	02											 ³
//³ LR_DESCRI	-	03											 ³
//³ LR_QUANT	-	04											 ³
//³	LR_VRUNIT	-	05											 ³
//³	LR_VLRITEM	-	06											 ³
//³	LR_UM		-	07											 ³
//³	LR_DESC 	-	08											 ³
//³	LR_VALDESC	-	09											 ³
//³	LR_ENTREGA	-	10	                            			 ³
//³ 															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lPedVen
	aCpoGDa		:= {	"LR_ITEM"	, "LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT", ;
						"LR_VRUNIT"	, "LR_VLRITEM",	"LR_UM"		, "LR_DESC"	, ;
						"LR_VALDESC", "LR_ENTREGA",	"LR_CODCONT", "LR_FDTENTR"}	// Campos da Getdados
Else
	aCpoGDa		:= {	"LR_ITEM"	, "LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT", ;
						"LR_VRUNIT"	, "LR_VLRITEM",	"LR_UM"		, "LR_DESC"	, ;
						"LR_VALDESC", "LR_ENTREGA" }	// Campos da Getdados
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do arrays que contem os campos da getdados que     ³
//³ poderao ser alterados                                        ³
//³ aCpoGDaDet - Campos da getdados com os detalhes do produto   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPedVen
	aAlterGD 	:= { 	"LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT"	, "LR_VRUNIT", ;
						"LR_UM"		, "LR_DESC"		, "LR_VALDESC"	, "LR_ENTREGA",;
						"LR_CODCONT", "LR_FDTENTR"}	// Campos que podem ser alterados na Getdados
Else
	aAlterGD 	:= { 	"LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT"	, "LR_VRUNIT", ;
						"LR_UM"		, "LR_DESC"		, "LR_VALDESC"	, "LR_ENTREGA" }	// Campos que podem ser alterados na Getdados
EndIf

If FindFunction("FTVDHasDtE") .And. FTVDHasDtE()
	aAdd( aCpoGda, "LR_FDTMONT" )
	aAdd( aAlterGD, "LR_FDTMONT" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a comissao for calculada por item, exibe o campo do vendedor no aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVD01X3Vn(cTpComiss)
If cTpComiss == "2"
	AAdd(aCpoGDa,"LR_VEND")
	AAdd(aAlterGD,"LR_VEND")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica existência dos Campos utilizado para legislação de FCI e adiciona na venda	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA" .And. SD2->(FieldPos("D2_VLIMPOR") ) > 0 .And. SL2->(FieldPos("L2_VLIMPOR") ) > 0 .And. SLR->(FieldPos("LR_VLIMPOR") ) > 0;
	.And. SD2->(FieldPos("D2_FCICOD") ) > 0 .And. SL2->(FieldPos("L2_FCICOD") ) > 0 .And. SLR->(FieldPos("LR_FCICOD") ) > 0
	aAdd(aCpoGDa ,"LR_VLIMPOR")
	AAdd(aAlterGD,"LR_VLIMPOR")
	aAdd(aCpoGDa ,"LR_FCICOD")
	AAdd(aAlterGD,"LR_FCICOD")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VENDA DIRETA                                                                 ³
//³VALIDAR OS CAMPOS DA TABELA SLQ QUE ESTIVEREM EM USO PARA MODULOS ESPECIFICOS³
//³ESTES CAMPOS ALTERADOS NO SX3, COLOCADOS EM USO PARA *TODOS* OS MODULOS 		³
//³CAMPOS QUE NAO ESTIVEREM EN USO PARA NENHUM MODULO NAO SERAO ALTERADOS       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SLQ")

While !Eof() .AND. SX3->X3_ARQUIVO == 'SLQ'
	If SX3->X3_USADO != X3_NAOUSADO .OR. SX3->X3_USADO != X3_USADOTODOS
		RecLock("SX3" , .F.)
		Replace SX3->X3_USADO With X3_USADOTODOS
	    MsUnlock()
	Endif
	DbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VENDA DIRETA                                                                 ³
//³VALIDAR OS CAMPOS DA TABELA SLR QUE ESTIVEREM EM USO PARA MODULOS ESPECIFICOS³
//³ESTES CAMPOS ALTERADOS NO SX3, COLOCADOS EM USO PARA *TODOS* OS MODULOS 		³
//³CAMPOS QUE NAO ESTIVEREM EN USO PARA NENHUM MODULO NAO SERAO ALTERADOS       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SLR")

While !Eof() .AND. SX3->X3_ARQUIVO == 'SLR'
	If SX3->X3_USADO != X3_NAOUSADO .OR. SX3->X3_USADO != X3_USADOTODOS
		RecLock("SX3" , .F.)
		Replace SX3->X3_USADO With X3_USADOTODOS
	    MsUnlock()
	Endif
	DbSkip()
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos dos itens da aColsDet (aCols de detalhes dos   ³
//³ produtos                                                     ³
//³                                                              ³
//³ LR_ITEM		-	01											 ³
//³ LR_PRODUTO	-	02											 ³
//³ LR_TES   	-	03											 ³
//³ LR_CF		-	04											 ³
//³	LR_BASEICM	-	05											 ³
//³	LR_VALICM	-	06											 ³
//³	LR_VALIPI	-	07											 ³
//³	LR_VALISS 	-	08											 ³
//³	LR_TABELA	-	09											 ³
//³	LR_DESCPRO	-	10											 ³
//³	LR_PRCTAB	-	11											 ³
//³	LR_FRETE	-	12											 ³
//³	LR_SEGURO	-	13											 ³
//³	LR_DESPESA	-	14											 ³
//³	LR_RESERVA	-	15											 ³
//³	LR_LOJARES	-	16											 ³
//³	LR_ORCRES 	-	17											 ³
//³	LR_EMPRES 	-	18											 ³
//³	LR_FILRES   -	19											 ³
//³	LR_LOCAL    -	20											 ³
//³	LR_NSERIE   -	21											 ³
//³ LR_LOTECTL	-   22  										 ³
//³ LR_NLOTE    -   23											 ³
//³ LR_LOCALIZ  -   24											 ³
//³ LR_DTVALID  -   25	 									 	 ³
//³ LR_CODREG   -   26	 									 	 ³
//³ LR_VLDESRE  -   27	 									 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	aCpoGDaDet	:= {"LR_ITEM", "LR_PRODUTO", "LR_TES", "LR_CF", "LR_BASEICM", "LR_VALICM", "LR_VALIPI",;
					"LR_VALISS", "LR_TABELA", "LR_DESCPRO", "LR_PRCTAB", "LR_VALFRE", "LR_SEGURO",;
					"LR_DESPESA", "LR_RESERVA", "LR_LOJARES", "LR_ORCRES", "LR_EMPRES", "LR_FILRES", ;
					"LR_LOCAL", "LR_NSERIE", "LR_LOTECTL", "LR_NLOTE", "LR_LOCALIZ"}  // Campos da Getdados com os detalhes do produto
Else
	aCpoGDaDet	:= {"LR_ITEM", "LR_PRODUTO", "LR_TES", "LR_CF", "", "", "",;
					"", "LR_TABELA", "LR_DESCPRO", "LR_PRCTAB", "LR_VALFRE", "LR_SEGURO",;
					"LR_DESPESA", "LR_RESERVA", "LR_LOJARES", "LR_ORCRES", "LR_EMPRES", "LR_FILRES", ;
					"LR_LOCAL", "LR_NSERIE", "LR_LOTECTL", "LR_NLOTE", "LR_LOCALIZ" }  // Campos da Getdados com os detalhes do produto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona ao array aCpoGda os campos referentes aos impostos...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SLR")
	While !Eof() .AND. SX3->X3_ARQUIVO == "SLR"
		If (X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL)  .AND.;
		   ("LR_BASIMP"$AllTrim(X3_CAMPO) .OR. "LR_VALIMP"$AllTrim(X3_CAMPO))
			AAdd(aCpoGDaDet,Trim(X3_CAMPO))
		EndIf
		DbSkip()
	End
    If cPaisLoc $ "POR|EUA"
       AAdd(aCpoGDaDet,"LR_NUMLAY")
       AAdd(aCpoGDaDet,"LR_ITEMLAY")
    EndIf
EndIf

If SLR->( FieldPos( "LR_VALEPRE" ) ) > 0
	aAdd( aCpoGDaDet, "LR_VALEPRE" )
EndIf
If SLR->( FieldPos( "LR_DTVALID" ) ) > 0
	aAdd( aCpoGDaDet, "LR_DTVALID" )
EndIf

If SLR->( FieldPos( "LR_CODREG" ) ) > 0
	aAdd( aCpoGDaDet, "LR_CODREG" )
EndIf

If SLR->( FieldPos( "LR_VLDESRE" ) ) > 0
	aAdd( aCpoGDaDet, "LR_VLDESRE" )
EndIf

If lUsaTurno
	aAdd( aCpoGDaDet, "LR_TURNO" )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa reserva sem estoque. Se usar     ³
//³ Grava numero da solicitacao de compra no item    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. cValToChar( SuperGetMv("MV_LJGERSC",,1) ) $ "2|3"
	If SLR->( FieldPos( "LR_SOLCOM" ) ) > 0
		aAdd( aCpoGDaDet, "LR_SOLCOM" )
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reinicia controles das regras de desconto para a venda assistida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVdescRst()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se é inclusão ou alteracao para fazer o tratamento  ³
//³ para os campos da enchoice. ( Le os campos do SL1 e armazena ³
//³ nas variaveis de memoria do SLQ )                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3

	RegToMemory( "SLQ", .T. )
	RegToMemory( "SLR", .T. )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o SXE e o SXF estejam corrompidos cNumOrc estava se repetindo.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If FindFunction("FTVDTemGeraNOrc")
    	lTemGeraNOrc := FTVDTemGeraNOrc()
    Else
    	lTemGeraNOrc := .F.
    EndIf

	If LjNfPafEcf(SM0->M0_CGC)
		lValida := IIF(!lTemGeraNOrc, .T., .F.)
	Else
		lValida := IIF(!LjAnalisaLeg(37)[1] .OR. !lTemGeraNOrc, .T., .F.)
	EndIf

	If lValida
	cMay := Alltrim(xFilial("SL1"))+M->LQ_NUM
	FreeUsedCode()
	SL1->(DbSetOrder(1))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se dois orcamentos iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTent := 0
	While SL1->(DbSeek(xFilial("SL1")+M->LQ_NUM)) .OR. !MayIUseCode(cMay)
		If ++nTent > 20
			If !lAutoExec
				Final(STR0059)  //"Impossivel gerar numero sequencial de orcamento correto. Informe ao administrador do sistema."
			Else
				ConOut(STR0059)
				Return
			Endif
		EndIf
		While (GetSX8Len() > nSaveSx8)
			ConfirmSx8()
		End
		M->LQ_NUM    := CriaVar("LQ_NUM")
		FreeUsedCode()
		cMay := Alltrim(xFilial("SL1"))+M->LQ_NUM
	End
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche os dados da Enchoice com informacoes padrão mas      ³
	//³prioriza a  dados da Enchoice com informacoes padrão          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAutoExec
		M->LQ_VEND    := PadR(If(Empty(M->LQ_VEND),cVendPad,M->LQ_VEND),nTamLQ_VEND," ")
		M->LQ_NOMVEND := PadR(If(Empty(M->LQ_NOMVEND),Posicione( "SA3",1,xFilial("SA3")+cVendPad,"SA3->A3_NOME" ),M->LQ_NOMVEND),nTamLQ_NOMVEND," ")
		M->LQ_CLIENTE := PadR(If(Empty(M->LQ_CLIENTE),cCliPad,M->LQ_CLIENTE),nTamLQ_CLIENTE," ")
		M->LQ_LOJA    := PadR(If(Empty(M->LQ_LOJA),cLojPad,M->LQ_LOJA),nTamLQ_LOJA," ")
		M->LQ_NOMCLI  := PadR(If(Empty(M->LQ_NOMCLI),Posicione( "SA1",1,xFilial("SA1")+cCliPad+cLojPad,"SA1->A1_NOME" ),M->LQ_NOMCLI),nTamLQ_NOMCLI," ")
	EndIf
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("LQ_CLIENTE"))
		If SX3->X3_VALID <> 'ExistCpo("SA1", M->LQ_CLIENTE) .AND. Lj7ValCli()'
			RecLock("SX3", .F.)
			REPLACE SX3->X3_VALID	WITH 'ExistCpo("SA1", M->LQ_CLIENTE) .AND. Lj7ValCli()'
			SX3->(MsUnlock())
		EndIf
	EndIf
	If SX3->(DbSeek("LQ_LOJA"))
		If SX3->X3_VALID <> 'ExistCpo("SA1", M->LQ_CLIENTE+PADR(M->LQ_LOJA,TamSX3("LQ_LOJA")[1])) .AND. Lj7ValCli()'
			RecLock("SX3", .F.)
			REPLACE SX3->X3_VALID	WITH 'ExistCpo("SA1", M->LQ_CLIENTE+PADR(M->LQ_LOJA,TamSX3("LQ_LOJA")[1])) .AND. Lj7ValCli()'
			SX3->(MsUnlock())
		EndIf
	EndIf
Else
	RegToMemory( "SLQ", .F., .F. )
	RegToMemory( "SLR", .F., .F. )

	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SLQ")
	While !Eof() .AND. SX3->X3_ARQUIVO == "SLQ"
		If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
			cVar := "M->" + Alltrim(SX3->X3_CAMPO)
			If SX3->X3_CONTEXT == "V"
				bBloco := { || &(cVar) := Criavar(SX3->X3_CAMPO) }
			Else
				bBloco := &("{ || &(cVar) := SL1->(FieldGet(FieldPos('L1_"+Alltrim(Substr(SX3->X3_CAMPO,4,Len(SX3->X3_CAMPO)))+"'))) }")
			EndIf
			Eval( bBloco )
		EndIf
		SX3->(DbSkip())
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimento as variaveis de impostos para o caso de finalizacao da venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->( FieldPos("L1_VALPIS")) > 0 .AND. ;
       SL1->( FieldPos("L1_VALCOFI")) > 0 .AND. ;
       SL1->( FieldPos("L1_VALCSLL")) > 0

		FTVDPCCIni(SL1->L1_CLIENTE, SL1->L1_LOJA, SL1->L1_EMISSAO)

		If SL1->L1_VALPIS > nRetPis
			FTVDPCCAlt("SL", { SL1->L1_VLRTOT, SL1->L1_VALPIS })
		EndIf

		If SL1->L1_VALCOFI > nRetCof
			FTVDPCCAlt("SL", { ,, SL1->L1_VALCOFI })
		EndIf

		If SL1->L1_VALCSLL > nRetCsl
			FTVDPCCAlt("SL", { ,,, SL1->L1_VALCSLL })
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos da Getdados. Se for alteracao eh responsavel   ³
//³ por carrecar os dados do orcamento e dados de pagamento.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDMontGD(  "SLR"      ,@aCpoGDa    ,nOpc      ,aCpoGDaDet    ,;
             @aAlterGD	,cFilContra  )

If nOpc == 3

	If MaFisFound("NF")
		MaFisEnd()
	EndIf

	aVetTemp := LjRecLog(M->LQ_NUM)

	M->LQ_NOMVEND := PadR(Posicione( "SA3",1,xFilial("SA3")+M->LQ_VEND,"SA3->A3_NOME" ),nTamLQ_NOMVEND," ")
	M->LQ_NOMCLI  := PadR(Posicione( "SA1",1,xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA,"SA1->A1_NOME" ),nTamLQ_NOMCLI," ")

	If Len(aVetTemp) == 2

		aCols    := aClone(aVetTemp[01])
		aColsDet := aClone(aVetTemp[02])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a parte fiscal dos produtos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosProd    := aScan(aHeader, { |x| AllTrim(x[02]) == "LR_PRODUTO" })
		nPosTES     := aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_TES" })
		nPosQuant   := aScan(aHeader, { |x| AllTrim(x[02]) == "LR_QUANT" })
		nPosPRCTab  := aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_PRCTAB" })
		nPosValDesc := aScan(aHeader, { |x| AllTrim(x[02]) == "LR_VALDESC" })
		lCalcIPI    := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALIPI"})	 > 0

		MaFisIni( M->LQ_CLIENTE , M->LQ_LOJA , "C"  , "S"  ,;
		          NIL           , NIL         , NIL  , .F. ,;
		          "SB1"         , "FATA701"   , NIL  , NIL ,;
		          NIL           , NIL         , NIL  , NIL ,;
		          NIL           , NIL         , NIL  , lCalcIPI )

		For nX := 1 To Len(aCols)
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona as variaveis nas funcoes fiscais                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisAdd( aCols[nX,nPosProd]     ,;                // Produto
			          aColsDet[nX,nPosTES]   ,;                // TES
			          aCols[nX,nPosQuant]    ,;                // Quantidade
			          aColsDet[nX,nPosPRCTab],;                // Preco unitario
			          aCols[nX,nPosValDesc]  ,;                // Valor do desconto
			          ""                     ,;                // Numero da NF original
			          ""                     ,;                // Serie da NF original
			          0                      ,;                // Recno da NF original
			          0                      ,;                // Valor do frete do item
			          0                      ,;                // Valor da despesa do item
			          0                      ,;                // Valor do seguro do item
			          0                      ,;                // Valor do frete autonomo
			          ( aColsDet[nX,nPosPRCTab] * aCols[nX,nPosQuant] ),;  // Valor da mercadoria
			          0 )                                      // Valor da embalagem

			If ! aCols[nX,Len(aCols[nX])]
				FTVDT_Subtotal( 2, ( FTVDT_Subtotal(2) + MaFisRet(nX, "IT_TOTAL") ))
			EndIf
		Next nX
		FTVDT_Total( 2, FTVDT_Subtotal(2))
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define posicao dos objetos									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDRetPos( aSize1    , @aPosObj1 , @aPosObj2 , @aPosObj3 , ;
           @aPosObj4 , @aPosObj5 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica o cliente caso utiliza TEF e cartoes CCS          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTef .AND. lIntegLoja .AND. lTefMilha
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aRet[1] ->Retorna o tipo do cartao³
	//³1 - Magnetico                     ³
	//³2 - Não Magnético                 ³
	//³3- CPF                            ³
	//³4- Abandona                       ³
	//³aRet[2] -> O dado sendo:          ³
	//³1,2 -> Numero do cartão           ³
	//³3 -> numero do cpf                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "C" - Pesquisa o CPF no CCS e retorna o numero do cartao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCartaoMH:=L010TCart('C')
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega fontes												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDFontes()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta as variaveis de numero de contrato na finalizacao da venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CrdxInt() .AND. nOpc == 4
   FTVDSetContra()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe cupom aberto e tenta cancelar se não conseguir³
//³o caixa não poderá trabalhar com a impressora para o caso da     ³
//³venda ser concomitante                                           ³
//³Nao faz o cancelamento do cupom quando for finalizacao da venda. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVAssConc .AND. nOpc == 3
	FTVDCanc(.F.)						//.T. - Pergunta antes .F. - Não pergunta se deseja cancelar

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se foram recuperados itens de um orcamento anterior, ³
	//³estes devem ser registrados novamente no ECF.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVetTemp) == 2
		For nX := 1 to Len(aCols)
			N := nX
			FTVDImpItCC( N )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se utiliza troca de serie automatica quando o COO for reinicializado.³
//³Emite aviso para rodar a rotina de reserva de series.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc ==3 .OR. nOpc ==4
	FTVDNSrDisp()
	FTVDSetTro(.F.)                // Seta(inicializa) a variavel estatica lTroca = .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data do orcamento esta diferente da data atual e analisa se  ³
//³ esta deve ser atualizada, de acordo com o parametro MV_LJDTORC, onde:      ³
//³ "N" - Nunca Ajusta as datas, ou seja, sempre a que foi gravada             ³
//³ "S" - Sempre Ajusta as datas, ou seja, Atualiza a data baseado no dia atual³
//³ "P" - Pergunta, ou seja, fara uma pergunta se deseja ajustar as datas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. dDataBase > M->LQ_EMISSAO .AND. !lAutoExec

	lLJDTOrc := (cLJDTORC == "S")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pergunta ao usuario quando o parametro for igual a 'P'³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cLJDTORC == "P"
		lLJDTORC := MsgYesNo( STR0111 ) //"Deseja ajustar as datas das parcelas do orcamento, com base na data de hoje?"
	EndIf

	If lLJDTOrc

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta data das parcelas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(aPgtos)
			aPgtos[nX][1] := DataValida( aPgtos[nX][1] + (dDatabase - M->LQ_EMISSAO) )
		Next nX

		M->LQ_EMISSAO := dDataBase

	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a finalizacao da venda, a aTotImps esta zerada³
//³sendo que o correto eh estar preenchida            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. cPaisLoc <> "BRA"
	If Len(aTotImpsV) == 0
		For nX := 1 To Len(aColsDet)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta deletado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aColsDet[nX][Len(aColsDet[nX])]
				FTVDTotImpsV(nX, 7)
			EndIf
		Next nX
	EndIf
EndIf

If nopc == 2
cCadastro	:= STR0148 + "-" + STR0003 //"Venda Direta"
EndIf
If nopc == 3
cCadastro	:= STR0148 + "-" + STR0004 //"Venda Direta"
EndIf


If !lAutoExec
	DEFINE MSDIALOG oDlgVA TITLE cCadastro  FROM aSize1[7],0 TO aSize1[6],aSize1[5] OF oMainWnd PIXEL  //"Venda Assistida"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿               '
		//³Cria Enchoice.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oEncVA   := MsMGet()		:New("SLQ", nReg, If(!lAltDados,2,nOpc), , , , aCpoEnc, aPosObj3[2], , 3, , , , , , .T. )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do bmp que contera a toolbar do lado direito		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosObj1[ 2,1 ], aPosObj1[ 2,2 ] BITMAP oBarBmp RESNAME "PROJETOAP" OF oDlgVA SIZE aPosObj1[ 2,3 ],aPosObj1[ 2,4 ] NOBORDER PIXEL


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria botoes da toolbar a direita							 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCount2 := Len(aFuncoes)
		nCount3	:= 0
		For nCount1 := 1 To nCount2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Funcao aparece na toolbar ?									 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aFuncoes[nCount1, 5]
				nCount3 ++
				@ aPosObj2[ nCount3,1 ], aPosObj2[ nCount1,2 ]*2 BTNBMP aBotTB[nCount3] RESOURCE FTVDF_Imag(nCount1) SIZE aPosObj2[ 1,3 ], aPosObj2[ 1,4 ] OF oDlgVA PIXEL MESSAGE FTVDF_Dica(nCount1)
				aBotTB[nCount3]:bAction := FTVDF_Func(nCount1)
			EndIf
			FTVDF_Menu( nCount1, FTVDF_Menu( nCount1 ))  // Habilita ou desabilita o menu e setkey.
		Next nCount1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria variavel para controle de alteracao na enchoice e       ³
		//³ getdados. Quando for um orcamento criado pela rotina de      ³
		//³ reserva nao poderah permitir alteracoes nos dados.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lAltDados := If( nOpc==4 .AND. !Empty(SL1->L1_ORCRES) .AND. !Empty(SL1->L1_FILRES), .F., .T. )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria a Getdados e Panel								         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oGetVA   := MsGetDados()	:New(aPosObj3[3,1], aPosObj3[3,2], aPosObj3[3,3], aPosObj3[3,4], If(!lAltDados,2,nOpc),"FTVDLinOk",,"+LR_ITEM",.T., aAlterGD,,.T., 1000,,,,If(!lAltDados,"(.F.)","FTVDValDel"), oDlgVA)
		oGetVA:oBrowse:bGotFocus	:= {|| FTVDCabOk(oEncVA) }

		oTitulo  := TCBrowse()		:New(aPosObj3[2,2]+12, aPosObj3[2,1]-12, aPosObj3[2,4]-6, aPosObj3[2,3]-6,,,{20,30,22,33,35,35,35,35,35},oDlgVA,,,,,,,,,,,,,,.T.)
		oTitulo:lVisible := .F.

	//	MaFisRodape(1,oDlgVA,,{180,10,( aPosObj3[2,4]-aPosObj3[2,2] )-10,53},{||},.T.)

		oPanVA1  := TPanel()		:New(aPosObj3[4,1], aPosObj3[4,2], "", oDlgVA, NIL, .T., .F.,;
									 NIL, NIL, aPosObj3[4,3], aPosObj3[4,4], .T., .F. )

		oPanVA2  := TPanel()		:New(aPosObj3[5,1], aPosObj3[5,2], "", oDlgVA, NIL, .T., .F.,;
									 NIL, NIL, aPosObj3[5,3], aPosObj3[5,4], .T., .F. )


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria botoes do menu 										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 01, 010	BUTTON STR0085  	SIZE 50, 12 OF oDlgVA PIXEL ACTION FTVDMPopUp( 1, @oPanVA3, aPosObj4 )  //"Gravação"
		@ 01, 065	BUTTON STR0086  	SIZE 50, 12 OF oDlgVA PIXEL ACTION FTVDMPopUp( 2, @oPanVA3, aPosObj4 )	//"Detalhes"
		@ 01, 120	BUTTON STR0087  	SIZE 50, 12 OF oDlgVA PIXEL ACTION FTVDMPopUp( 3, @oPanVA3, aPosObj4 )	//"Estoque"
		@ 01, 175	BUTTON STR0088  	SIZE 50, 12 OF oDlgVA PIXEL ACTION FTVDMPopUp( 4, @oPanVA3, aPosObj4 )	//"Outros"
		If ExistBlock("FT701BTN")
			aRet := ExecBlock("FT701BTN",.F.,.F.)
			If ValType( aRet ) == "A"
				@ 01, 230	BUTTON aRet[1]  	SIZE 50, 12 OF oDlgVA PIXEL ACTION EVAL(aRet[2])
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os objetos para Sub-total								 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 05, aPosObj5[1,2]	SAY aTotais[1, 5]	VAR aTotais[1, 1]								SIZE 100,08 OF oPanVA1	PIXEL 						FONT aFontes[1]
		@ 05, aPosObj5[2,2]	SAY aTotais[1, 3]	VAR Transform( aTotais[1, 2], aTotais[1, 4] )	SIZE 047,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[1]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os objetos para Desconto %								 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 05, aPosObj5[3,2]	SAY aTotais[2, 5]	VAR aTotais[2, 1]								SIZE 080,08 OF oPanVA1	PIXEL 						FONT aFontes[1]
		@ 05, aPosObj5[4,2]	SAY aTotais[2, 3] 	VAR Transform( aTotais[2, 2], aTotais[2, 4] )	SIZE 028,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[1]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os objetos para Desconto $								 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 05, aPosObj5[5,2]	SAY aTotais[3, 5]	VAR aTotais[3, 1]								SIZE 100,08 OF oPanVA1	PIXEL 						FONT aFontes[1]
		@ 05, aPosObj5[6,2]	SAY aTotais[3, 3]	VAR Transform( aTotais[3, 2], aTotais[3, 4] )	SIZE 040,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[1]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os objetos para Total 										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 04, aPosObj5[7,2]	SAY aTotais[4, 5]	VAR aTotais[4, 1]								SIZE 090,08 OF oPanVA1	PIXEL 						FONT aFontes[2]
		@ 04, aPosObj5[8,2]	SAY aTotais[4, 3]	VAR Transform( aTotais[4, 2], aTotais[4, 4] )	SIZE 065,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os objetos para Desconto Suframa 										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 04, aPosObj5[9,2]	SAY aTotais[7, 5]	VAR aTotais[7, 1]								SIZE 120,08 OF oPanVA1	PIXEL 						FONT aFontes[2]
		@ 04, aPosObj5[10,2]SAY aTotais[7, 3]	VAR Transform( aTotais[7, 2], aTotais[7, 4] )	SIZE 028,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[2]


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os objetos para O Rodape						         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 01, 01	        SAY aRodape[1, 2]	VAR aRodape[1, 1]								SIZE 490,08 OF oPanVA2	PIXEL 						FONT aFontes[1]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria interface para definicao dos pagamentos				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDDefPag(.T., @oPanVA3, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, @cAlterCond, NIL, @nVlrAcrsFi)

		If lVisuSint
			aPgtosSint := FTVDMoPgt(aPgtos)
			oPgtosSint:SetArray( aPgtosSint )
			oPgtosSint:Refresh()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o aCopyDev for maior que zero, significa que          ³
		//³a operacao de troca foi feita pela rotina do menu FATA720³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aCopyDev) > 0
			aDocDev := {}
			aDocDev := aClone(aCopyDev)
		EndIf

	ACTIVATE MSDIALOG oDlgVA ON INIT (FTVDSetKeys(.T.),;
	IIf(nOpc == 4, FTVDDefPag(.F., @oPanVA3, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, NIL, NIL, @nVlrAcrsFi), Nil), IIf(lFiscal .AND. nOpc == 4 .AND.LjMPreVend(SM0->M0_CGC),oGetVA:oBrowse:Disable(),Nil) );
	VALID FTVDSair( nOpc, nSaveSx8, aDocDev, @lTefPendCS, @aTefBKPCS )
Else
	//Tratamento do EXECAUTO

	//Valida/Monta o Cabeçalho do Orçamento
	For nX := 1 to Len(aCabAuto)
		aAdd(aValidGet,{aCabAuto[nX][1],aCabAuto[nX][2],"",.F.})
		AutoReadVar  := "M->" +Upper(AllTrim(aCabAuto[nX][1]))
		&AutoReadVar := aCabAuto[nX][2]
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³valida as informacoes de cabeçalho							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !( lRet := MsVldGAuto(aValidGet) )
		Conout(STR0244) //"Erro na validação das informações do cabeçalho"
		//MostraErro("\Temp",NomeAutoLog())
	Else
		aColsAux	:= aClone(aCols)
		aAdd( aColsDet, Array( Len(aHeaderDet)+1 ) ) //Inicializa o array aColsDet
		nPosDtItem	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"})					// Posicao do numero do item
		nPosDtProd	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})					// Posicao do Codigo do produto
		nPosItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"})][2]			// Posicao do numero do item
		nPosProd	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]		// Posicao da codigo do produto

		For nX := 1 to Len(aItAuto)
			For nY := 1 to Len(aItAuto[nX])
				//Descarto o numerador do Item para tratar pelo fonte
				If Alltrim(aItAuto[nX][nY][1]) == "LR_ITEM"
					Loop
				EndIf

				nPos := aScan(aHeader,{|x| Alltrim(x[2]) == Alltrim(aItAuto[nX][nY][1])})	// Procura a posicao do campo enviado na ExecAuto

				If nPos > 0
					aCols[nX][nPos] := aItAuto[nX][nY][2]
				Else
					// Pode ser que o campo enviado na ExecAuto seja no detalhe dos itens, por isso procura no AcolsDet
					nPos  := aScan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == Alltrim(aItAuto[nX][nY][1]) })
					If nPos > 0
	 					aColsDet[nX][nPos] := aItAuto[nX][nY][2]
					EndIf
				EndIf

				If Alltrim(aItAuto[nX][nY][1]) == "LR_TES"
					If lAutoExec .AND. (SuperGetMV("MV_VEICULO",,"N")) == "S" .AND. SL1->(FieldPos("L1_ORIGEM")) > 0 //esta integrado com GC
						aAdd(aTesConces, aItAuto[nX][nY][2])
					EndIf
				EndIf

			Next nY

			//Sequencia do item
			cItem := Soma1(cItem,nTamLR_ITEM)

			If (nPos := aScan(aHeader,{|x| Alltrim(x[2]) == "LR_ITEM" })) <> 0
				aCols[nX][nPos] := cItem
				aColsDet[nX][nPosDtItem] 	    := aCols[nX][nPosItem]
	   			aColsDet[nX][nPosDtProd] 	    := aCols[nX][nPosProd]
			EndIf

			If nX < Len(aItAuto)
				aAdd(aCols		,aColsAux[1]	)
				aAdd(aColsDet, Array( Len(aHeaderDet)+1 ) ) //Adiciona uma posicao
			EndIf
		Next nX

		If !( lRet := MsGetDAuto(aItAuto,"FTVDLinOk",{|| .T. },aCabAuto,nOpc) )
            ConOut(STR0245) //"Erro validação FTVDLinOk"
			//MostraErro("\Temp",NomeAutoLog())
		Else
			If IsBlind()
				aPgtos	:= {}
			Endif

			FTVDT_TotPar( 2, 0 )

			For nX := 1 to Len(aPrcAuto)
				aParcAux := aPrcAuto[nX]

				FTVDT_TotPar( 2, FTVDT_TotPar(2) + aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_VALOR"})][2] )

				aAdd( aPgtos, {	aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_DATA" })][2],;		//01 Data do orcamento
								aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_VALOR"})][2],;		//02 Valor
								aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_FORMA"})][2],;		//03 Forma de pagamento
				  				{ 	"",;
				  					"",;
				  					"",;
				  					aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_ADMINIS"})][2],;	//Administradora
				  					.T.,;
				  				},;																			//04 Array de parcelas
								dDataBase,;				   													//05 Data base
								1,;																			//06 Moeda
				               	aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_DATA"})][2],;		//07 Data
				               	aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_FORMAID"})][2]})	//08 FormID

				If cFrmAux <> Alltrim(aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_FORMA"})][2]) .And. Empty(cFrmAux)
					cFrmAux := Alltrim(aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_FORMA"})][2])
				ElseIf cFrmAux <> Alltrim(aPrcAuto[nX][aScan(aParcAux,{|x|  Alltrim(x[1]) == "L4_FORMA"})][2]) .And. !Empty(cFrmAux)
					cFrmAux := "CN"
				EndIf
			Next nX

			If (nPosLQ_CONDPG > 0) .AND. !( AllTrim(M->LQ_CONDPG) == AllTrim(aCabAuto[nPosLQ_CONDPG][2]))
				M->LQ_CONDPG := aCabAuto[nPosLQ_CONDPG][2]
			EndIf

			FTVDCondPg( IIF(Empty(M->LQ_CONDPG),1, 2),;						//Tipo da condicao
						IIF(Empty(M->LQ_CONDPG),cFrmAux, M->LQ_CONDPG),;	//Forma de pagto
						{},;												//Dados para o calculo da condicao de pagamento
						.F.)												//Atualiza ListBox ou Apenas faz o calculo

			lRet := FTVDTudOk( 1 )
		EndIf
	EndIf

	//Efetua a gravacao do orçamento no Venda Assistida
	If lRet
		Eval(bSalOrc)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita SetKeys      									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCount2 := Len(aFuncoes)
For nCount1 := 1 To nCount2
	FTVDF_Menu(nCount1, .F.)
Next nCount1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a finalizacao da funcao fiscal                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisFound()
	MaFisEnd(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o orcamento para a MBrowse nao ficar "em branco"   ³
//³ no caso de finalizacao de orcamento com reserva em outra loja³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3		// Inclusao
	SL1->(DbSetOrder(1))
	If !SL1->(DbSeek(xFilial("SL1")+M->LQ_NUM))
		SL1->(dbGoTo(nRegSL1))
	EndIf
ElseIf nOpc == 4		// Finaliza venda
	SL1->(dbGoTo(nRegSL1))
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDMontGD³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta aCols e aHeader da GetDados 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ void FTVDMontGD(cExp1, aExp2, nExp3, aExp4, aExp5)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1 - Alias que sera carregado							  ³±±
±±³          ³ aExp2 - Array com os campos que devem ser carregados 	  ³±±
±±³          ³ nExp3 - Define qual e a opcao (Inclusao, alteracao ...)	  ³±±
±±³          ³ aExp4 - Array com os campos para montar o array de detalhe ³±±
±±³          ³         dos produtos                                       ³±±
±±³          ³ aExp5 - Array com os campos que podem ser alterados na     ³±±
±±³          ³ GetDados													  ³±±
±±³          ³ cExp6 - Filial do contrato (passada pelo SIGACRD)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ Se for uma alteracao ira carrecar os itens da venda e      ³±±
±±³          ³ as formas de pagamento.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDMontGD( cAlias		,aCpoGDa   	,nOpc    ,aCpoGDaDet,;
                      aAlterGD	,cFilContra )

Local aArea 	  	:= GetArea()						// Armazena area atual (alias, order e recno)
Local aTmpHeader	:= {}								// aHeader temporario
Local aTmpCols	 	:= {}  							    // aCols temporario
Local aCampos		:= {}								// Campos que serao utilizados no aCols
Local nCount1		:= 0								// Contador 1
Local nX 			:= 0								// Variavel auxiliar para controle de looping
Local nVlrSubTotal 	:= 0								// Variavel que contem o subTotal da venda
Local cX3_Valid		:= ""								// Variavel auxiliar para a montagem da GetDados
Local cCampo 		:= ""								// Variavel que carrega os campos do aCols
Local nItem			:= 0								// Contador dos itens da venda
Local nVlrParcelas	:= 0								// Valor das parcelas
Local nMoedaParc    := 1								// Moeda utilizada no SL4
Local nL2_VLRITEM 	:= 0								// Variavel para controle do valor total do item para adicionar na MaFisAdd
Local nL2_VLRUNIT 	:= 0								// Variavel para controle do valor unitario do item para adicionar na MaFisAdd
Local nL2_VALFRET 	:= 0								// Variavel para controle do valor unitario do frete
Local lRetCC		:= .T.								// Variavel para controle da impressao do item durante a concomitancia
Local lVAssConc	 	:= FTVDVassConc()						//Indica se o cliente utiliza a Vda Assistida Concomitante
Local aIcms         := {} 								// Array com o ICMS
Local nVlrSubCIPI	:= 0								// Sub Total com o calculo correto do IPI, quando for liquido
Local nTamL4_FORMAID:= 0						 		// Tamanho do campo L4_FORMAID
Local nVlIpi 		:= 0								// Guarda valor de imposto para somar na hora de dar o display
Local nVlItIPI		:= 0								// Guarda o valor do imposto no Item
Local cFilPesq		:= ""								// Filial a pesquisar
Local cFilAux		:= ""								// Filial a pesquisar utilizada dentro do while
Local cValCampo		:= ""								// Armazena o conteudo de cCampo
Local lMV_LOJKIT 	:= SuperGetMV("MV_LOJKIT", ,.F.)	//Parametro que indica se ira' utilizar ou nao o Kit de produtos
Local lLjPedVe		:= SuperGetMV("MV_LJPEDVE", NIL, .F.)	//Parametro que determina se utiliza a nova forma de Entrega
Local cMvDescSai	:= SuperGetMV("MV_DESCSAI",,"1")		// Desconto tratamento localizacoes
Local nTamL4_CHEQUEID := IIf(SL4->(FieldPos("L4_CHEQID"))>0,TamSx3("L4_CHEQID")[1],1)	// Tamanho do campo L4_CHEQID
Local lSaveVisu		:= .F.								// Variavel para controlar se foi realizado uma visualizacao de orcamento no meio de uma venda
Local nCount        := 0                                // Numero de controle do item
Local nDescSufr                                         // Valor de Desconto Suframa
Local nPosIPI       := 0
Local lCalcIPI      := .T.
Local nItFrete		:= 0
Local nItSeguro		:= 0
Local nItDespesa	:= 0

DEFAULT	cFilContra	:= ""								// Filial do contrato, chamado do SIGACRD.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader a partir dos campos do SX3         	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)

If lVisuSint
	nTamL4_FORMAID	:= TamSX3("L4_FORMAID")[1]
EndIf

While !Eof() .AND. SX3->X3_ARQUIVO == cAlias

	If aScan( aCpoGDa, Alltrim(SX3->X3_CAMPO) ) > 0 .OR. (SX3->X3_PROPRI $ "UT" .AND. X3Uso(SX3->X3_USADO))

		If aScan( aCpoGDa, Alltrim(SX3->X3_CAMPO) ) == 0
			aAdd( aCpoGDa, Alltrim(SX3->X3_CAMPO) )
			If SX3->X3_VISUAL <> "V"
				aAdd( aAlterGD, Alltrim(SX3->X3_CAMPO) )
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Critica se foi solicitado um campo que nao pertence ao Alias ³
		//³ da Getdados em questao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->X3_ARQUIVO <> cAlias
			If !lAutoExec
				Aviso(	STR0008,; //"Inconsistencia"
						STR0009	+ CRLF +; //"No array da Getdados foram inseridos campos que nao pertencem"
						STR0010	+ CRLF +; //"ao Alias em questao. Este campo sera ignorado."
						STR0011 + aCpoGDa[nCount1] + STR0012 + cAlias,{STR0028}) //"Campo: "###" - Alias: " ### "OK"
			Else
				ConOut(	STR0008,;
						STR0009	+ CRLF +;
						STR0010	+ CRLF +;
						STR0011 + aCpoGDa[nCount1] + STR0012 + cAlias)
			EndIf
			Loop
		EndIf

		aAdd(aCampos	, AllTrim( X3_CAMPO ))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a checagem dos campos da aCols para ver se eh preciso    ³
		//³ fazer alguma validacao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cX3_Valid := Alltrim(SX3->X3_VALID)

		If Alltrim(SX3->X3_CAMPO) == "D1_ITEM"
			cX3_Valid := .T.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a venda for concomitante não permitir a alteração de nenhum dado na aCols após a |
		//|digitação do produto, pois já foi impresso										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVAssConc
			If !Empty( Alltrim(cX3_Valid) )
				cX3_Valid := "FTVDVLDALIT()" + " .AND. " + cX3_Valid
			Else
				cX3_Valid := "FTVDVLDALIT()"
			EndIf
		Else
			If lMV_LOJKIT
				If Alltrim(SX3->X3_CAMPO) == "LR_PRODUTO"
					If !Empty( Alltrim(cX3_Valid) )
						cX3_Valid := "FTVDVldKIT()"+  ".AND." + cX3_Valid
					EndIf
				EndIf
			EndIf
			If lLjPedVe
				If AllTrim(SX3->X3_CAMPO) == "LR_ENTREGA"
					If Empty( Alltrim(cX3_Valid) )
						cX3_Valid := "FTVDVldEnt()"
					Else
						cX3_Valid := "FTVDVldEnt()" + " .AND. " + cX3_Valid
					EndIf
				EndIf
				If AllTrim(SX3->X3_CAMPO) == "LR_CODCONT"
					If Empty(Alltrim(cX3_Valid))
						cX3_Valid := "FTVDVldCnt()"
					Else
						cX3_Valid := "FTVDVldCnt()" + " .AND. " + cX3_Valid
					EndIf
				EndIf
			EndIf
		EndIf

		aAdd(aTmpHeader	,{	X3TITULO()	,;	//01 Titulo
							X3_CAMPO	,;	//02 Campo
							X3_PICTURE	,;	//03 Picture
							X3_TAMANHO	,;	//04 Tamanho
							X3_DECIMAL	,;	//05 Decimal
							cX3_Valid	,;	//06 Valid do campo
							X3_USADO	,;	//07 Se utilizado ou nao
							X3_TIPO		,;	//08 Tipo
							X3_ARQUIVO	,;	//09 Arquivo
							X3_CONTEXT 	})	//10 Conteudo
	EndIf

	DbSkip()
End

If Len(aCpoGDa) = Len(aTmpHeader)
	aCpoGDa := {}
	For nX := 1 to Len(aTmpHeader)
		If !IsHeadRec( aTmpHeader[nX][2] ) .And. !IsHeadAlias( aTmpHeader[nX][2] )
			aAdd(aCpoGda, aTmpHeader[nX][2])
		EndIf
	Next nX
EndIf

If HasTemplate("PCL")
	AAdd(aCpoGDaDet,"LR_BICO")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona campos do Walk-Thru no aTmpHeader³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AdHeadRec( "SL2", aTmpHeader )

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("LR_VALIPI")
   nPosIPI := Ascan(aCpoGDaDet, "LR_VALIPI")
   If !X3Uso(SX3->X3_USADO) .AND. nPosIPI > 0
      aDel(aCpoGDaDet, nPosIPI)
      aSize(aCpoGDaDet, Len(aCpoGDaDet)-1)
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeaderDet e aColsDet que contera os detalhes dos      ³
//³ produtos                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)
For nX := 1 to Len(aCpoGDaDet)
	If DbSeek( PadR(aCpoGDaDet[nX],10,"") )
		cX3_Valid := Alltrim(SX3->X3_VALID)
		If aCpoGDaDet[nX] == "LR_TES"
			If !("FTVDALTCF()" $ Upper(cX3_Valid))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INSERIR O CODIGO COMPLEMENTAR NO X3_VALID DO CAMPO LR_TES     ³
				//³SE NAO EXISTR NENHUMA CITACAO DA FUNCAO FTVDALTCF             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   				nPos := At("LJ7ALTCF",Upper(cX3_Valid))
                If nPos > 0
                	cTeste := SubStr(cX3_Valid,1,nPos - 1)
                   	cX3_Valid := cTeste + " FTVDALTCF()"
        	    Else
        	    	cX3_Valid := cX3_Valid + " .AND. FTVDALTCF()"
                EndIf

    			RecLock("SX3" , .F.)
    	 		Replace SX3->X3_VALID With cX3_Valid
        	    MsUnlock()

    		ElseIf !("LJ7ALTCF()" $ Upper(cX3_Valid))
    			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INSERIR O CODIGO COMPLEMENTAR NO X3_VALID DO CAMPO LR_TES     ³
				//³SE NAO EXISTR NENHUMA CITACAO DA FUNCAO LJ7ALTCF              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    			nPos := At("FTVDALTCF",Upper(cX3_Valid))
    	 		If nPos > 0
                	cTeste := SubStr(cX3_Valid,1,nPos - 1)
                   	cX3_Valid := cTeste + " IIF(nModulo<>5,LJ7ALTCF(),FTVDALTCF())"
					RecLock("SX3" , .F.)
                	Replace SX3->X3_VALID With cX3_Valid
                	MsUnlock()
 				EndIf
    		EndIf

		ElseIf aCpoGDaDet[nX] == "LR_PRODUTO" .AND. HasTemplate("PCL")
			If !("FTVDPROD(.T.)" $ Upper(cX3_Valid))
				RecLock("SX3" , .F.)
				cX3_Valid	:= StrTran(Upper(cX3_Valid) , "LJ010PRODUTO()" , "")
				If Empty(cX3_Valid)
					Replace SX3->X3_VALID With ("FTVDPROD(.T.)")
				Else
					Replace SX3->X3_VALID With (cX3_Valid + " .AND. FTVDPROD(.T.)")
				EndIf
				MsUnlock()
			EndIf
		ElseIf aCpoGDaDet[nX] == "LR_BICO"
			If  (SX3->X3_OBRIGAT <> X3_NAOOBRIGAT)
				RecLock("SX3" , .F.)
				Replace SX3->X3_OBRIGAT 	 With (X3_NAOOBRIGAT)
				Replace SX3->X3_USADO  		With (X3_USADO_NAOUSADO)
				Replace SX3->X3_RESERV  	With (X3_NAORESERV)
				MsUnlock()
			EndIf
		EndIf

		aAdd( aHeaderDet,{	X3TITULO()	,;	//01 Titulo
							X3_CAMPO	,;	//02 Campo
							X3_PICTURE	,;	//03 Picture
							X3_TAMANHO	,;	//04 Tamanho
							X3_DECIMAL	,;	//05 Decimal
							cX3_Valid	,;	//06 Valid
							X3_USADO	,;	//07 Usado
							X3_TIPO		,;	//08 Tipo
							X3_ARQUIVO	,;	//09 Arquivo
							X3_CONTEXT 	})	//10 Conteudo
	Else
		aAdd( aHeaderDet,{	"","","",0,0,"","","","","" } )
	EndIf

Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o array Private aPosCpo com as posicoes relativas	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDPosRel(aCpoGDa, aCampos, aCpoGdaDet)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh inclusao ou alteracao para criar um aCols     ³
//³ vazio ou recuperar um orcamento gravado                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a parte fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !MaFisFound("NF")
		lCalcIPI    := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALIPI"})	 > 0

		MaFisIni(	M->LQ_CLIENTE	,;	//01 Codigo Cliente/Fornecedor
					M->LQ_LOJA		,;	//02 Loja do Cliente/Fornecedor
					"C"				,;	//03 C:Cliente , F:Fornecedor
					"S"				,; 	//04 Tipo da NF
					Nil				,;	//05 Tipo do Cliente/Fornecedor
					Nil				,;	//06 Relacao de Impostos que suportados no arquivo
					Nil				,;	//07 Tipo de complemento
					.F.				,;	//08 Permite Incluir Impostos no Rodape .T./.F.
					"SB1"			,;	//09 Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
					"FATA701"       ,;	//10 Nome da rotina que esta utilizando a funcao
					Nil				,;	//11
					Nil				,;	//12
					Nil				,;	//13
					Nil				,;	//14
					Nil				,;	//15
					Nil				,;	//16
					Nil				,;	//17
					Nil				,;	//18
					Nil				,;	//19
					lCalcIPI		)   //20
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Na inclusao monta o array com 1 elemento vazio               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTmpCols := Array( 1, Len(aTmpHeader) + 1 )

	FTVDHeader(cAlias, aCpoGDa, @aTmpCols)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa as variaveis ref.ao calculo de juros              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->LQ_JUROS 	:= 0
	M->LQ_TIPOJUR 	:= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia com os valores padrão para o Walk-Thru³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTmpCols[1][ aScan( aTmpHeader, {|x| IsHeadRec( x[2] ) } ) ] := 0
	aTmpCols[1][ aScan( aTmpHeader, {|x| IsHeadAlias( x[2] ) } ) ] := "SL2"
	aTmpCols[1][ Len(aTmpHeader) + 1 ] := .F.

Else
	If cFilContra <> ""
		cFilPesq := cFilContra
	Else
		cFilPesq := xFilial("SL2")
	EndIf

	If nOpc == 2 .AND. MaFisFound("NF")
		MaFisSave()						// Guarda os dados da NF atual
		MaFisEnd()
		lSaveVisu := .T.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for "alteracao" carrega os itens no aCols e aColsDet  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nItem := 0
	DbSelectArea("SL2")
	DbSetOrder(1)
	DbSeek(cFilPesq+SL1->L1_NUM)

	nCount  := 0

	While !Eof() .AND. SL2->L2_FILIAL+SL2->L2_NUM == cFilPesq+SL1->L1_NUM
		aAdd( aTmpCols, Array( Len(aTmpHeader) + 1 ) )
		nCount  := nCount + 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a variavel para controle da impressao do item     ³
		//³ durante a venda concomitante                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRetCC := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o aCols                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(aTmpHeader)
			cCampo := "L2_" + Alltrim(Substr(aTmpHeader[nX][2],4,Len(aTmpHeader[nX][2])))
	        nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_DESCPRO + SL2->L2_VALDESC
		    nL2_VLRUNIT := SL2->L2_VRUNIT
		    If IsHeadRec( cCampo )
		    	aTmpCols[Len(aTmpCols)][nX] := SL2->(Recno())
		    ElseIf IsHeadAlias( cCampo )
		    	aTmpCols[Len(aTmpCols)][nX] := "SL2"
			ElseIf AllTrim(cCampo) == "L2_VLRITEM"
				aTmpCols[Len(aTmpCols)][nX] := ( FieldGet(FieldPos(cCampo)) )
			ElseIf AllTrim(cCampo) == "L2_VRUNIT"
				aTmpCols[Len(aTmpCols)][nX] := SL2->L2_VRUNIT
			Else
				aTmpCols[Len(aTmpCols)][nX] := FieldGet(FieldPos(cCampo))
			EndIf

		Next nX
        aTmpCols[Len(aTmpCols)][Len(aTmpHeader) + 1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o aColsDet                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aColsDet, Array( Len(aCpoGDaDet) + 1 ) )
		For	nX := 1 to Len(aCpoGDaDet)

			cCampo := "L2_" + Alltrim(Substr(aCpoGDaDet[nX],4,Len(aCpoGDaDet[nX])))

			If AllTrim(cCampo) == "L2_VLRITEM"
				aColsDet[Len(aColsDet)][nX] := ( FieldGet(FieldPos(cCampo)) + L2_DESCPRO )
			ElseIf AllTrim(cCampo) == "L2_VRUNIT"
				aColsDet[Len(aColsDet)][nX] := SL2->L2_VRUNIT
			ElseIf AllTrim(cCampo) == "L2_TABELA"
	  			cValCampo := FieldGet(FieldPos(cCampo))

				If SB0->(FieldPos("B0_PRV" + cValCampo) )	> 0
					aColsDet[Len(aColsDet)][nX] := cValCampo
				Else
					aColsDet[Len(aColsDet)][nX] := "1"
				EndIf
			Else
				aColsDet[Len(aColsDet)][nX] := FieldGet(FieldPos(cCampo))
			EndIf

		Next nX
		aColsDet[Len(aColsDet)][Len(aCpoGDaDet) + 1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa as funcoes fiscais                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If !MaFisFound("NF")
        	lCalcIPI    := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALIPI"})	 > 0

			MaFisIni(	M->LQ_CLIENTE	,;	//01 Codigo do cliente
						M->LQ_LOJA		,;	//02 Loja
						"C"				,;	//03 Cliente ou Fornecedor
						"S"				,;	//04 Tipo da Nota Fiscal
						Nil				,;	//05 Tipo de Cliente/Fornecedor
						Nil				,;	//06 Relacao de Impostos que suportados no arquivo
						Nil				,;	//07 Tipo de complemento
						.F.				,;	//08 Permite Incluir Impostos no Rodape .T./.F.
						"SB1"			,;	//09 Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
						"FATA701"       ,;	//10 Nome da rotina que esta utilizando a funcao
						Nil				,;	//11
						Nil				,;	//12
						Nil				,;	//13
						Nil				,;	//14
						Nil				,;	//15
						Nil				,;	//16
						Nil				,;	//17
						Nil				,;	//18
						Nil				,;	//19
						lCalcIPI		)	//20
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama as funcoes fiscais                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MaFisFound("NF")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz um tratamento especifico para visualizacao de orcamentos.³
			//³ Como o loja manipula os valores dos itens referents a descon-³
			//³ tos e acrescimos, temos que recalcular o desconto financeiro ³
			//³ antes de mostrar o orcamento na tela.                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If nOpc == 2

            	If cPaisLoc == "BRA"
	            	nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_DESCPRO + SL2->L2_VALDESC
            	Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Para localizacoes, necessario verificar antes do parametro      ³
					//³pois se estiver como 1, o nL2_VLRITEM deve estar sem o desconto.³
					//³Se estiver como 2, considera o desconto (calculos da MATXFIS)   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            		If cMvDescSai == "1"
		            	nL2_VLRITEM :=	SL2->L2_VLRITEM + 0
            		ElseIf cMvDescSai == "2"
						nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_VALDESC
            		EndIf
            	EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adiciona o valor do desconto no valor do item e no total     ³
				//³ senao a funcao fiscal faz o calculo com o desconto dobrado   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_VALDESC
			EndIf

			nL2_VLRUNIT := IIf(cPaisLoc == "BRA", nL2_VLRITEM / SL2->L2_QUANT, SL2->L2_VLRITEM / SL2->L2_QUANT)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona as variaveis nas funcoes fiscais                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))

			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4")+SL2->L2_TES))

			MaFisIniLoad(nCount, ;
						{SL2->L2_PRODUTO,;	//IT_PRODUTO
						SL2->L2_TES,; 		//IT_TES
						SB1->B1_CODISS,; 	//IT_CODISS
						SL2->L2_QUANT,;		//IT_QUANT
						"",; 				//IT_NFORI
						"",; 				//IT_SERIORI
						SB1->(RecNo()),;	//IT_RECNOSB1
						SF4->(RecNo()),;	//IT_RECNOSF4
						0  }) 				//IT_RECORI



			MaFisLoad("IT_VALMERC"	,nL2_VLRITEM	,nCount)
			MaFisLoad("IT_PRCUNI"	,nL2_VLRUNIT	,nCount)
			MaFisLoad("IT_DESCONTO"	,SL2->L2_VALDESC,nCount)
			MaFisLoad("IT_FRETE"	,SL2->L2_VALFRE	,nCount)
			MaFisLoad("IT_SEGURO"	,SL2->L2_SEGURO ,nCount)
			MaFisLoad("IT_DESPESA"	,SL2->L2_DESPESA,nCount)

			MaFisRecal("",nCount)

			MaFisEndLoad(nCount,2)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se estiver configurado para fazer a concomitancia, faz a im- ³
		//³ pressao dos itens no ECF. Nao faz este controle quando for   ³
		//³ visualizacao                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 2 .AND. lVAssConc
			lRetCC := FTVDImpItCC( Len(aTmpCols), aTmpCols, aTmpHeader, aIcms , .T.)
		EndIf

		If nOpc == 2
			nItFrete	+= SL2->L2_VALFRE
			nItSeguro	+= SL2->L2_SEGURO
			nItDespesa	+= SL2->L2_DESPESA
		EndIf

		If lRetCC
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Incrementa a variavel com o subtotal da venda.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nItem ++
			nVlrSubTotal += (MaFisRet(nItem,"IT_TOTAL") - (SL2->L2_VALFRE + SL2->L2_SEGURO + SL2->L2_DESPESA) - MaFisRet(nItem,"IT_VALSOL"))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se existir IPI liquido, deve abater do IPI de cada um dos itens³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nVlItIPI := MaFisRet( nItem, "IT_VALIPI" )
			If nVlItIPI > 0
				SF4->( DbSetOrder( 1 ) )

				If cFilContra <> ""
					cFilAux := cFilContra
				Else
					cFilAux := xFilial("SF4")
				EndIf

				If SF4->( DbSeek( cFilAux + MaFisRet( nItem, "IT_TES" ) ) )
   					If SF4->F4_TPIPI == "L"
						nVlrSubCIPI		:= 0
						nVlrSubCIPI		:= nVlrSubTotal - nVlItIPI
						nVlrSubTotal	:= nVlrSubTotal - nVlItIPI
						MaFisAlt("IT_BASEIPI", ( MaFisRet( nItem, "IT_TOTAL" ) - nVlItIPI - MaFisRet(nItem,"IT_VALSOL") ) - ( ( ( MaFisRet(nItem, "IT_TOTAL") - nVlItIPI - MaFisRet(nItem,"IT_VALSOL")) * SL1->L1_DESCNF ) / 100 ), nItem )
						nVlrSubCIPI		:= nVlrSubCIPI + nVlItIPI
						nVlIpi 			:= nVlIpi + nVlItIPI
					EndIf
				EndIf

			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A linha acima foi altera devido a uma diferenca de centavos qdo utilizada                   ³
			//³a funcao fiscal para fazer pedidos.                                                         ³
			//³Exemplo:                                                                                    ³
			//³Fazer uma venda de 2 produtos com substituição trib.                                        ³
			//³                                                                                            ³
			//³   qtd  prcunit  total                                                                      ³
			//³1)  1 x 18.90 = 22,75 (valor jah com impostos)                                              ³
			//³2)  1 x 61,00 = 75,00 (valor jah com impostos)                                              ³
			//³Total = 97,75                                                                               ³
			//³                                                                                            ³
			//³Se vender soh o item 2                                                                      ³
			//³2)  1 x 61,00 = 74,99                                                                       ³
			//³                                                                                            ³
			//³A diferença fica se for feito um pedido com o exemplo 1 sendo o                             ³
			//³primeiro item reservado na mesma loja e o 2o com reserva na                                 ³
			//³loja 02.                                                                                    ³
			//³Aih quando for finalizar a venda do orçamento na loja 02 vai ficar com R$0,01 de diferenca. ³
			//³                                                                                            ³
			//³O tratamento acima foi incluido para pegar os valores jah gravados quando for finalizacao   ³
			//³da venda de um orcamento "filho" e nao mais pegar da MaFisRet                               ³
			//³                                                                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else
			MafisDel(Len(aTmpCols),.T.)
		EndIf

		DbSelectArea("SL2")
		DbSkip()
	End

	If lSaveVisu
		MaFisRestore()		// Restaura os dados da venda
	EndIf

	If (nItFrete+nItSeguro+nItDespesa == 0)
		If SL1->L1_FRETE > 0
			MaFisAlt("NF_FRETE",SL1->L1_FRETE)
		EndIf
		If SL1->L1_SEGURO > 0
			MaFisAlt("NF_SEGURO",SL1->L1_SEGURO)
		EndIf
		If SL1->L1_DESPESA > 0
			MaFisAlt("NF_DESPESA",SL1->L1_DESPESA)
		EndIf
		nVlrSubTotal := MaFisRet(,"NF_TOTAL") - (SL1->L1_FRETE + SL1->L1_SEGURO + SL1->L1_DESPESA) - MaFisRet(,"NF_VALSOL")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se houver apenas um item, estiver configurado para concomi-  ³
	//³ tancia e o item nao foi impresso corretamente, cria uma aCols³
	//³ zerada como se fosse selecionada a opcao de Atendimento      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVAssConc
		If Len(aTmpCols) == 1 .AND. aTmpCols[1][Len(aTmpCols[1])]
			aTmpCols := Array( 1, Len(aTmpHeader) + 1 )
			aTmpCols[Len(aTmpCols)][Len(aTmpHeader) + 1] := .F.
			FTVDHeader(cAlias, aCpoGDa, @aTmpCols)
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Qdo "alteracao" carrega as formas de pagamento               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPgtos 			:= {}
	aPgtosSint  	:= {}
	nVlrParcelas 	:= 0

	If cFilContra <> ""
		cFilAux := cFilContra
	Else
		cFilAux := xFilial("SL4")
	EndIf

	DbSelectArea("SL4")
	DbSetOrder(1)
	DbSeek(cFilAux+SL1->L1_NUM)
	While !Eof() .AND. SL4->L4_FILIAL+SL4->L4_NUM == cFilAux+SL1->L1_NUM

		If Empty(SL4->L4_ORIGEM)
			aAdd( aPgtos, {	SL4->L4_DATA							 ,;	//01 Data do orcamento
							SL4->L4_VALOR							 ,;	//02 Valor
							SL4->L4_FORMA							 ,;	//03 Forma de pagamento
							{}										 ,;	//04 Array de parcelas
							NIL										 ,;	//05 Data base
							IIf(cPaisLoc<>"BRA",SL4->L4_MOEDA,NIL)	 ,;	//06 Moeda
			               	IIf(cPaisLoc<>"BRA",SL4->L4_DATA,NIL)	 ,;	//07 Data
			               	If(lVisuSint,SL4->L4_FORMAID,Space(01)) ,;	//08 FormID
			               	Space(nTamL4_CHEQUEID) })					//09 ChequeID

			If cPaisLoc <> "BRA"
			   nMoedaParc  := SL4->L4_MOEDA
			EndIf
			nVlrParcelas += Round(xMoeda(SL4->L4_VALOR - SL4->L4_TROCO,nMoedaParc,nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)
		EndIf
		DbSkip()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao foi gravada as condicoes de pagto nao permite que     ³
	//³ inicialize o aPgtos vazio                                    ³
	//³ Array para o objeto oPgtos	                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aPgtos)
	   aPgtos 		:= {{	Ctod(Space(8))							   		,;	//01 Data orcamento
	   						0										   		,;	//02 Valor
	   						Space(2)								   		,;	//03 Forma de pagamento
	                       	{}										   		,;	//04 Array de parcelas
	                       	NIL										   		,;	//05 Data
	                       	IIf(cPaisLoc<>"BRA",nMoedaCor,NIL)				,;	//06 Moeda
	                       	IIf(cPaisLoc<>"BRA",Ctod(Space(8)),NIL)		,;	//07 Data
	                       	If(lVisuSint,Space(nTamL4_FORMAID),Space(01))	,;	//08 FormID
							Space(nTamL4_CHEQUEID) }}							//09 ChequeID

	   aPgtosSint 	:= { {	Space(02)												,;	//01 Forma de pagato
	   						0														,;	//02 Qtde de parcelas
	                       Transform(0,PesqPict("SL4","L4_VALOR",NIL,nMoedaCor))	,;	//03 Valor
	                       If(lVisuSint,Space(nTamL4_FORMAID),Space(01)) 			,;	//04 FormID
	                       Ctod(Space(8))                                       	,;	//05 Data
	                       {}  		                           						,;	//06 Array de parcelas
	                       Space(nTamL4_CHEQUEID) }}									//07 ChequeID
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as variaveis ref. ao calculo dos juros               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->LQ_JUROS 	:= SL1->L1_JUROS
	M->LQ_TIPOJUR	:= SL1->L1_TIPOJUR

	If M->LQ_TPFRET == "C"  // CIF
		M->LQ_TPFRET := "1"
	Else  // FOB
		M->LQ_TPFRET := "2"
	EndIf
	cOldTpFrete := M->LQ_TPFRET

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerta as variaveis de desconto                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDesconto := { Val(SL1->L1_TIPODES), SL1->L1_DESCNF, SL1->L1_DESCONT }
	FTVDT_DscV( 2, aDesconto[03] )
	 FTVDT_DscP( 2, aDesconto[02] )
	FTVDT_Subtotal( 2, nVlrSubTotal + nVlIpi )

	If nOpc <> 2
		If cPaisLoc == "BRA"
			FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) + FTVDCalcFrete() )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³Recupera o Valor do Suframa          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If MaFisRet(,"NF_SUFRAMA")
				nDescSufr := (SL1->L1_VALMERC - MaFisRet(,"NF_TOTAL"))
				If Len(aTotais)>6
					FTVDT_SUFR(2, nDescSufr)
				EndIf
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza tratamento para localizacoes. Pois se o   ³
			//³MV_DESCSAI estiver como 2, o SubTotal ja esta com ³
			//³desconto.                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMvDescSai == "1"
            	FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) + FTVDCalcFrete() )
			ElseIf cMvDescSai == "2"
				FTVDT_Total( 2, FTVDT_Subtotal(2) + FTVDCalcFrete() )
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerta a variavel de acrescimo                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->L1_JUROS > 0
	    aAcrescimo[1] := ( nVlrParcelas + Iif( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ) + SL1->L1_CREDITO - ;
		                   FTVDT_Subtotal(2) + aDesconto[3] - FTVDCalcFrete() )				// Valor do acrescimo

	    aAcrescimo[2] := SL1->L1_JUROS														// Percentual do acrescimo
   	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizado tratamento abaixo. Pois caso o parametro MV_LJTROCO         ³
	//³estivesse habilitado, o troco estava sendo considerado como acrescimo.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SuperGetMV("MV_LJTROCO",,.F.) .AND. SL1->( FieldPos( "L1_TROCO1" ) ) > 0
		aAcrescimo[1] := Max(aAcrescimo[1] - SL1->L1_TROCO1,0)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for visualizacao soma o acrescimo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nOpc == 2
	    If cPaisLoc == "BRA"
		    FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) + aAcrescimo[1] )
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³Recupera o Valor do Suframa          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If MaFisRet(,"NF_SUFRAMA")
				nDescSufr := (SL1->L1_VALMERC - MaFisRet(,"NF_TOTAL"))
				If Len(aTotais)>6
					FTVDT_SUFR(2, nDescSufr)
				EndIf
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza tratamento para localizacoes. Pois se o   ³
			//³MV_DESCSAI estiver como 2, o SubTotal ja esta com ³
			//³desconto.                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMvDescSai == "1"
				FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) + aAcrescimo[1] )
			ElseIf cMvDescSai == "2"
				FTVDT_Total( 2, FTVDT_Subtotal(2) + aAcrescimo[1] )
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega o codigo da loja local                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cLojaLocal)
		DbSelectArea("SLJ")
		DbSetOrder(3)	// Filial + RpcEmp + RpcFil
		If DbSeek(xFilial("SLJ")+SM0->M0_CODIGO+FwCodFil())
			cLojaLocal := SLJ->LJ_CODIGO
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as variaveis ref. a moeda                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"
	   FTVDSetMoeda(SL1->L1_MOEDA,SL1->L1_TXMOEDA)
	   FTVDSetPicture()
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta a variavel na tela do Troco                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDAjustaTroco()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a linha no aCols                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n := 1
EndIf

aHeader := aClone(aTmpHeader)
aCols   := aClone(aTmpCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area anterior                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDRetPos³ Autor ³ Vendas Cliente       ³ Data ³ 29/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna posicao para criacao de objetos					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDRetPos()					                         	  ³±±
±±³          ³ aExp1 - Array com a area total da tela					  ³±±
±±³          ³ aExp2 - Array da area de trabalho                     	  ³±±
±±³          ³ aExp3 - Array da toolbar a direita		            	  ³±±
±±³          ³ aExp4 - Array dos objetos								  ³±±
±±³          ³ aExp5 - Array dos objetos (contem a area do Panel          ³±±
±±³          ³ de Pagamentos.                                             ³±±
±±³          ³ aExp6 - Array dos objetos totais (dentro do Panel 		  ³±±
±±³          ³ de totais)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDRetPos(	aSize1		, aPosObj1	, aPosObj2	, aPosObj3	,;
							aPosObj4	, aPosObj5	)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area de trabalho da tela 							 ³
//³ Area T.Trab = Area da tela - (Area Enchoicebar+Area Toolbar) ³
//³ 															 ³
//³ Obs: O aSize1 foi definido na funcao principal 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aObjects1	:= {}								// Definicao da area dos objetos
Local aInfo1	:= {}								// Informacoes para a divisao da area

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area da toolbar a direita							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize2	:= {}
Local aObjects2	:= {}
Local aInfo2	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area dos objetos - Enchoice, Getdados e Panel		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize3	:= {}
Local aObjects3	:= {}
Local aInfo3	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area do objeto - Panel para Pagamentos 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize4	:= {}
Local aObjects4	:= {}
Local aInfo4	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area do objeto - Dentro do Panel de Totais          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aObjects5	:= {}
Local aInfo5	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define outras variaveis										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nCount1	:= 0								// Contador 1
Local nCount2	:= Len(aFuncoes)					// Contador 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ Toolbar e Enchoicebar										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects1, { 100, 100, .T., .T. } )
aAdd( aObjects1, { 010, 100, .F., .T. } )		// Reserva a toolbar lateral direita (X e sempre fixo)

aInfo1 	 := { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1 := MsObjSize( aInfo1, aObjects1, , .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os botoes para calculo de area						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount1 := 1 To nCount2
	aAdd( aObjects2, { 28,  28, .F., .F., .T. } )
Next nCount1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area da toolbar a direita							 ³
//³ Foi adicionado +15 na altura da barra p/ simular um BMP maior³
//³ isso possibilitara os botoes sairem na mesma altura que a 	 ³
//³ Enchoice.													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize2   := aPosObj1[2]
aInfo2   := { aSize2[ 2 ], aSize2[ 1 ]+15, aSize2[ 4 ], aSize2[ 3 ], 0, 0 }
aPosObj2 := MsObjSize( aInfo2, aObjects2, .F. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ Enchoice, Getdados e Panel		 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects3, { 010, 008, .T., .F. } )			// Botoes Superiores y sempre fixo
aAdd( aObjects3, { 050, 025, .T., .T. } )			// Enchoice	(Cabecalho)
aAdd( aObjects3, { 080, 050, .T., .T. } ) 			// GetDados	(Itens)
aAdd( aObjects3, { 025, 015, .T., .F., .T. } )		// Panel 1	(Totais)
aAdd( aObjects3, { 025, 010, .T., .F., .T. } )		// Panel 2	(Mensagens)

aSize3   := aPosObj1[1]
aInfo3   := { aSize3[ 2 ], aSize3[ 1 ], aSize3[ 4 ], aSize3[ 3 ], 2, 2 }
aPosObj3 := MsObjSize( aInfo3, aObjects3, .T. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ Enchoice, Getdados e Panel		 							 ³
//³ E feito dessa forma para identificar a area que a GetDados 	 ³
//³ ocupa. Lembrando que a diferenca entre a GetDados e o Panel  ³
//³ e que o 2o precisa estar em pixel, dai a necessidade		 ³
//³ de repetir os objetos.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects4, { 050, 025, .T., .T. } )			// Enchoice	(Cabecalho)
aAdd( aObjects4, { 080, 050, .T., .T., .T. } ) 	// Panel 3	(Pagamentos)
aAdd( aObjects4, { 025, 015, .T., .F., .T. } )		// Panel 1	(Totais)
aAdd( aObjects4, { 025, 010, .T., .F., .T. } )		// Panel 2	(Mensagens)

aSize4   := aPosObj1[1]
aInfo4   := { aSize4[ 2 ], aSize4[ 1 ], aSize4[ 4 ], aSize4[ 3 ], 2, 2 }
aPosObj4 := MsObjSize( aInfo4, aObjects4, .T. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ dos objetos dentro do Panel totais                           ³
//³ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ³
//³               I  M  P  O  R  T  A  N  T  E                   ³
//³ Esses objetos estao 'pendurados' no aPosObj4[3]              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects5, { 100, 030, .T., .T. } )	// Titulo do subtotal
aAdd( aObjects5, { 100, 030, .T., .T. } )	// Valor  do subtotal
aAdd( aObjects5, { 055, 030, .T., .T. } )	// Titulo do Desconto %
aAdd( aObjects5, { 055, 030, .T., .T. } )	// Valor  do Desconto %
aAdd( aObjects5, { 085, 030, .T., .T. } )	// Titulo do Desconto $
aAdd( aObjects5, { 085, 030, .T., .T. } )	// Valor  do Desconto $
aAdd( aObjects5, { 132, 030, .T., .T. } )	// Titulo do Total da venda
aAdd( aObjects5, { 132, 030, .T., .T. } )	// Valor  do Total da venda
aAdd( aObjects5, { 085, 030, .T., .T. } )	// Titulo do Suframa
aAdd( aObjects5, { 085, 030, .T., .T. } )	// Valor do Suframa

aInfo5 := { 0, 0, aPosObj4[3,3], aPosObj3[3,4], 2, 2 }
aPosObj5 := MsObjSize( aInfo5, aObjects5, .T., .T. )

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDPosRel³ Autor ³ Vendas Cliente       ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atribui a posicao relativa dos campos para uso no aCols    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDPosRel( aExp1, aExp2, aExp3 )                          ³±±
±±³          ³ aExp1 - Array que contem QUAIS campos sao utilizados no 	  ³±±
±±³          ³         aCols.	                                          ³±±
±±³          ³ aExp2 - Array que contem QUAIS campos sao utilizados no    ³±±
±±³          ³         aCols.	                                          ³±±
±±³          ³ aExp3 - Array com os campos que serao utilizados no        ³±±
±±³          ³         aColsDet (aCols que contem os detalhes dos produ-  ³±±
±±³          ³         tos)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPosRel( aCpoGDa, aCampos, aCpoGDaDet )
Local nCount1	:= 0						// Contador 1
Local nCount2	:= Len(aCpoGDa)				// Contador 2 - Contem quantidade de campos do aCols
Local nPos 		:= 0                        // Posicao de busca dentro do array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento dos campos da aCols                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount1 := 1 To nCount2
	nPos := Ascan(aCampos,{|x| AllTrim(x) == AllTrim(aCpoGDa[nCount1])})
	aAdd( aPosCpo, { aCpoGDa[ nCount1 ], nPos } )
Next nCount1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento dos campos da aColsDet                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCount1 := 0
nCount2 := Len(aCpoGDaDet)
For nCount1 := 1 to nCount2
	nPos := aScan( aHeaderDet, { |x| Alltrim(Upper(x[2])) == Alltrim(Upper(aCpoGDaDet[nCount1])) } )
	aAdd( aPosCpoDet, { aCpoGDaDet[ nCount1 ], nPos } )
Next nCount1

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDMPopUp³ Autor ³ Vendas Cliente       ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta o menu PopUp										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDMPopUp(nExp1, oExp2, aExp3)							  ³±±
±±³			 ³ nExp1 - Qual a opcao foi selecionada						  ³±±
±±³			 ³ oExp2 - Objeto que contem o panel de pagamentos			  ³±±
±±³			 ³ aExp3 - Objeto que contem a posicao que o panel de 		  ³±±
±±³			 ³ pagamentos devera ser montado.					 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDMPopUp( nOpcao, oPanVA3, aPosObj4 )
Local oMenu
Local oMenuItem	:= {}
Local nCount1	:= 0
Local nCount2	:= Len(aFuncoes)

MENU oMenu POPUP

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta habilitado para aparecer no menu ?						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCount1 := 1 To nCount2
		If FTVDF_Grup(nCount1) == nOpcao
			aAdd( oMenuItem, MenuAddItem( FTVDF_Titu(nCount1),,, FTVDF_Menu(nCount1),,,, oMenu, FTVDF_Func(nCount1),,,,,{|| .T.}) )
		EndIf
	Next nCount1

ENDMENU

ACTIVATE POPUP oMenu AT 10+oDlgVA:nLeft+(100*nOpcao),oDlgVA:nTop+140

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDSair	 ³ Autor ³ Vendas Cliente       ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Sai da venda										 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := FTVDSair( ExpN1, ExpN2, ExpA3 )                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - nOpc. Rotina executada na MBrowse                  ³±±
±±³          ³ ExpN2 - Controle do semaforo (SX8)                         ³±±
±±³          ³ ExpA3 - Array com os dados do documento de entrada gerado  ³±±
±±³          ³ pela devolucao de mercadorias						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Logico. Se permite ou nao sair da venda            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSair( nOpc, nSaveSx8, aDocDev, lTefPendCS, aTefBKPCS )
Local lRet			:= .T.
Local aReservas		:= {}
Local nX			:= 0
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2] 		// Posicao da codigo do produto
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})				// Posicao do codigo da reserva
Local nPosDtLojaRes	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOJARES"})				// Posicao do codigo da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})					// Posicao do local (armazem)
Local cMsg 			:= "" 																	   		// Mensagem que sera mostrada na tela de confirmacao de saida da rotina.
Local aNumContra    := {}                      														// Array com os contratos que devem ser verificados se serao cancelados
Local cRetorno		:= Space(10)																	// Variavel que controla o retorno
Local aRet			:= {.F.,'',''}																	// Array contendo informações do retorno
Local nRet          := 0																			// variavel numerica de retorno
Local lVAssConc		:= FTVDVassConc()										 						//Indica se o cliente utiliza a Vda Assistida Concomitante
Local lGravacao     := ("FTVDGRAVACAO" $ Upper(ProcName(3))) 										//Controla se foi chamado da gravacao(orcamento ou venda)
Local lFTVD7033       := ExistBlock( "FTVD7033" )                 										//Controla se existe o ponto de entrada FTVD7033
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.) 												// Utiliza Fidelizacao de cliente ??
Local lLog4         := Subs(FTVDGetProfile("LOGERRO"),4,1) == "S" 									// Log de Recuperacao, grava as parcelas
Local lLj7047       := FindFunction ("U_FTVD7047")                                                   	// Verifica se Existe o Ponto de Entrada
Local xRet                                                                                          // Variavel de retormo do ponto de entrada
Local lValReserv    := .F.                                                                          // Valida a Delecao da reserva quando for Tempalte de Otica
Local nCount        := 0                                                                            // Contador do For
Local lConfSaida    := .T.

DEFAULT lTefPendCS 	:= .F.
DEFAULT aTefBKPCS  	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao do  ponto de entrada LJ7047 para permitir ou nao a saida da tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLj7047
   xRet  := U_FTVD7047(lGravacao, aDocDev, nOpc)
   If ValType(xRet) == "L"
      lRet  := xRet
   EndIf
EndIf

If lRet
	If !lGravacao

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao checa as reservas se for Visualizacao                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se existe reserva. Nao permitir abandonar a rotina     ³
			//³ e deixar rotinas pendentes.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aColsDet)
				For nX := 1 to Len(aCols)
					If !aCols[nX][Len(aCols[nX])] .AND. Len(aColsDet) >= nX .AND. !Empty(aColsDet[nX][nPosDtReserva])
						aAdd(aReservas, {	aColsDet[nX][nPosDtReserva],;		// Codigo da reserva
											aColsDet[nX][nPosDtLojaRes],;		// Codigo da loja
											aCols[nX][nPosProd],;				// Codigo do produto
											aColsDet[nX][nPosDtLocal] })		// Local (armazem) da reserva
					EndIf
				Next nX
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh necessario cancelar as reservas mas soh se    ³
		//³ for opcao de orcamento. Nao deve fazer a validacao se for    ³
		//³ Finalizacao da venda.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If HasTemplate("OTC")
		   DbSelectArea("SL1")
		   DbSetOrder(1)
		   	   If DbSeek(xFilial("SL1") + M->LQ_NUM )
			      lValReserv := .T.
			      If ExistTemplate("FTVD7002")
	              	 ExecTemplate( "FTVD7002", .F., .F., {1} )
                  EndIf
		       EndIf
		   If nOpc == 3.AND. !lValReserv
		   		DbSelectArea("LF4")
		   		DbSetOrder(2)
		   		If DbSeek(xFilial("LF4") + M->LQ_NUM)
		      		RecLock( "LF4", .F. )
	          		REPLACE LF4->LF4_NUMORC WITH ""
	          		MsUnlock()
		   		EndIf
		   EndIf
		EndIf
		If !Empty(aReservas) .AND. nOpc == 3 .AND. !lValReserv
			If lAutoExec .OR. (!lAutoExec .And. MsgYesNo(STR0013))  //  "As reservas que foram efetuadas serão canceladas. Deseja sair da venda ?"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz o cancelamento das reservas                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FTVDCancRes( aReservas )
				FTVDAtuResOrc(M->LQ_NUM, .T.)
				lRet := .T.
			Else
				lRet := .F.
			EndIf
			//lConfSaida  := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se realizou uma troca, verifica se deseja estornar a operacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .AND. Len(aDocDev) > 0 .AND. nOpc <> 2 .AND. aDocDev[5] == 1
		   //"ATENÇÃO!! Confirma a saida da rotina e o cancelamento da operacao de troca?"
		   If lAutoExec .OR. (!lAutoExec .And. MsgYesNo(STR0104))
		      FTVDEstTro(aDocDev)
		      lRet  := .T.
		   Else
		      lRet  := .F.
		   EndIf
			lConfSaida  := .F.
		EndIf

		If nOpc == 2
		   cMsg := STR0093		// 'Deseja sair da visualizacäo ?'
		Else
		   cMsg := STR0014 	// 'Deseja sair da venda ?'
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o cancelamento do Cupom quando for concomitante qdo sair ³
		//³ da venda. Nao faz essa verificacao qdo eh visualizacao       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .AND. nOpc <> 2 .AND. lVAssConc
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se ha um cupom em aberto. Caso afirmativo, faz o    ³
		   //³ cancelamento antes da abertura de outro                      ³
		   //³ .T. pergunta antes de cancelar o cupom                       ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   nRet := IFStatus( nHdlECF, '5', @cRetorno )
		   If nRet == 7
		      //"Existe um Cupom Fiscal em aberto, deseja efetuar o cancelamento e abandonar a venda ?"
		      cMsg := STR0103
			  lRet := IIF(lAutoExec,.T.,MsgYesNo( cMsg, STR0015 ))	//###'Atenção'
			  If lRet
				  If FTVDProfile(8)
				     nRet := IFCancCup( nHdlECF )
					 If FTVDVerCmd( nRet )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³dá um tempo para a impressora fazer a impressao do cancelamento³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					    Inkey(8)
						lRet:=.T.
					 Else
					    lRet:=.F.
					 EndIf
				  Else
				     lRet:=.F.
				  EndIf
			  EndIf
		   EndIf
		ElseIf lConfSaida .AND. lRet
			lRet := IIF(lAutoExec,.T.,MsgYesNo( cMsg, STR0015 ))	   //  ###'Atenção'
		EndIf
	    If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera a variavel statica cCondSE4  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    FTVDZeracCondSE4()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga arquivo de recuperacao quando estiver configurado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If lLog4
		    	LjDeLogR( M->LQ_NUM )
		    EndIf
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Libera o Registro do SE1 do LockByName			             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aTitulo) > 0
				For nX := 1 To Len(aTitulo)
					UnLockByName(aTitulo[nX][21],.T.,.F.,.T. )
				Next nX
			EndIf
		   If CrdxInt()
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³Cancela o contrato caso nao seja associado ao orcamento           ³
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		      aNumContra  := AClone(FTVDGetContra())
		      If Len(aNumContra) > 0
	   	  		  Conout("1.FATA701C - FTVDSair - " +;
	   	  		  			" Orcamento: " 	+ If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		               		" Contrato: " 	+ If( Empty(aNumContra[1][1]), "", aNumContra[1][1]) +;
		      		  		" Chama a funcao CrdAtuPend " )

		         CrdAtuPend( "SL1"   ,10    ,aNumContra,.F.    ,;
		                      .T.    )
		      Else
		      	 Conout("1.FATA701C - FTVDSair - " +;
		      	 		" Orcamento: " 	+ If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		      	   		" Validacao: Len(aNumContra) = 0, nao chama a funcao CrdAtuPend " )
		      EndIf
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³Restaura o backup dos arqs. MA7, MAH e MAL se nao confirmar a venda.    ³
		      //³Chamado apenas na finalizacao da venda, pois jah deve ter um orcamento  ³
		      //³associado a um contrato 											     ³
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		      If nOpc == 4
		      	 Conout("2.FATA701C - FTVDSair - " +;
		      	 		" Orcamento: " 	+ If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		               	" Contrato: " 	+;
		               	If (Len(aNumContra) > 0, If( Empty(aNumContra[1][1]), "", aNumContra[1][1]),"") +;
		      		   	" Chama a funcao FTVDRestInfCRD " )
		         FTVDRestInfCRD()
		      EndIf
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³Inicializa as variaveis de contrato 								   ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	          FTVDSetCRDClie(.T.)          //Inicializa o array aCrdCliente e cContrato - Integracao SIGACRD

	          If lUsaFd
	    	      FTVDAtuPremio(.T.)	      //Inicializa as variaveis de Resgate de Premio
	          EndIf

	       Else
		   	  Conout("3.FATA701 - FTVDPrepOrc - " +;
		   	  		" Orcamento: " + If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		   	  		"  Sem Integracao com o CRD")
	       EndIf
	    EndIf
	EndIf
EndIf
If lRet
	While (GetSx8Len() > nSaveSX8)
		RollBackSx8()
	End
	MsUnlockAll()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Na finalizacao de venda com reserva de um orcamento previamente gerado, quando o SL1 esta posicionado no registro filho ³
	//³posiciono-o no registro PAI para o correto fechamento da funcao FTVDXSL1.                                                |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 4
		If SL1->L1_NUM <> SL2->L2_NUM
			SL1->( DbSetOrder(1) )
			SL1->( DbSeek(xFilial("SL1")+M->LQ_NUM),.T.)
		EndIf
	EndIf
	FTVDXSL1('D')

	If lFTVD7033
	    ExecBlock("FTVD7033", .F., .F., {lGravacao, nOpc})
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se tiver alguma operacao TEF pendente, manda cancelamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTefPendCS .AND. ValType(oTEF) == "O"
		oTEF:FinalTrn(0)
		lTefPendCS := .F.
		aTefBKPCS  := {}
	EndIf
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDHeader³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega aCols (vazio para inclusao de orcamentos)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj7Header(cExp1, aExp2, aExp3)                     		  ³±±
±±³          ³ cExp1 - Alias que sera carregado							  ³±±
±±³          ³ aExp2 - Array com os campos que devem ser carregados 	  ³±±
±±³          ³ aExp3 - Array que contera os itens						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDHeader(cAlias, aCpoGDa, aTmpCols)
Local nCount1	:= 0								// Contador 1
Local nCount2	:= 0								// Contador 2
Local nUsado	:= 0								// Contador de campo usado
Local aArea 	:= GetArea()						// Armazena area atual (alias, order e recno)

DbSelectArea("SX3")
DbSetOrder(2)
nCount2 := Len(aCpoGDa)
For nCount1 := 1 To nCount2
	If DbSeek(aCpoGDa[nCount1])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Critica se foi solicitado um campo que nao pertence ao Alias ³
		//³ da Getdados em questao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->X3_ARQUIVO <> cAlias
			Loop
		EndIf

		nUsado++

		If X3_TIPO == "C"
			aTmpCols[1][nUsado] := Space(X3_TAMANHO)

		ElseIf X3_TIPO == "M"
			aTmpCols[1][nUsado] := ""

		ElseIf X3_TIPO == "L"
			aTmpCols[1][nUsado] := .F.

		Else
			aTmpCols[1][nUsado] := CriaVar( AllTrim(X3_CAMPO), .T. )

		EndIf

		If AllTrim(X3_CAMPO) == "LR_ITEM"
			aTmpCols[1][nUsado] := "01"
		EndIf
	EndIf
	DbSkip()
Next nCount1
aTmpCols[1][nUsado+1] := .F.

RestArea(aArea)							// Restaura area anterior

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDFontes³ Autor ³ Vendas Cliente       ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega no array PRIVATE aFontes os fontes que serao usados³±±
±±³			 ³ na exibicao das telas.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDFontes()					                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFontes()

Local oFonte1
Local oFonte2
Local oFonte3

DEFINE FONT oFonte1 NAME "Arial" BOLD
DEFINE FONT oFonte2 NAME "Arial" SIZE 08,17 BOLD
DEFINE FONT oFonte3 NAME "Courier New"

aAdd(aFontes, oFonte1)
aAdd(aFontes, oFonte2)
aAdd(aFontes, oFonte3)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDLinOk  ºAutor  ³ Vendas Cliente     º Data ³  27/07/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a linha do Produto (MsGetDados Principal)           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLinOk()

Local lRet 			:= .T. 						                     	 // Retorno da Funcao
Local nX 			:= 0                                                 // Controle de loop
Local lFTVD7030T	    := ExistTemplate("FTVD7030")
Local lFTVD7030		:= ExistBlock("FTVD7030")
Local nFTVD7030		:= 0
Local cMensagem		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Ponto de Entrada para uso de Template               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7030T
	lRet := ExecTemplate( "FTVD7030", .F., .F., { 1 } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama o ponto de entrada na LinOk                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7030
	lRet := Execblock( "FTVD7030", .F., .F., { 1 ,nFTVD7030 } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Checa os campos obrigatorios da Getdados                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !aCols[n][Len(aCols[n])]
		For nX := 1 to Len( aCols[n] ) - 1
		    If X3Obrigat( Alltrim(aHeader[nX][2]) ) .AND. Empty( aCols[n][nX] )
		    	lRet := .F.
		    	Exit
			EndIf
		Next nX
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o ajuste do array de Detalhe dos produtos e chama as     ³
	//³ funcoes fiscais para calcular os impostos                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDDetalhe(.F.)
EndIf
If lRet .AND. HasTemplate("PCL")
	lRet := T_TPLPCLVL()
EndIf

If lRet .And. FindFunction("FTVDHasDtE") .And.  FTVDHasDtE()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida a data de entrega e montagem.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := If( !FTVDVlEnt(,@cMensagem), .F., lRet )
	lRet := If( !FTVDVlMon(,@cMensagem), .F., lRet )

	If !lRet
		If lAutoExec
			ConOut( cMensagem )
		Else
			Alert( cMensagem )
		Endif
	EndIf
EndIf


Eval(bRefresh)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTudOk ºAutor  ³ Vendas Cliente     º Data ³  01/10/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida todos os itens cadastrados. (MsGetDados Principal)  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Incica se a funcao foi chamada via                  º±±
±±º          ³      1 - Salvar como orcamento                             º±±
±±º          ³      2 - Salvar como venda                                 º±±
±±º          ³      3 - Salvar como pedido                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTudOk( nTipo )

Local lRet 			:= .T. 																		// Retorno da Funcao
Local nX 			:= 0   																		// Var. Auxiliar
Local nY 			:= 0   																		// Var. Auxiliar
Local lApagados     := .T.                             											// Var. que verifica se todos os itens nao estao deletados
Local nLen          := Len( aCols )					   											// Len aCols
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local lFTVD7030T		:= ExistTemplate("FTVD7030") 													// Template
Local lFTVD7030		:= ExistBlock("FTVD7030")														// Ponto de Entrada
Local nPosEntr		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ENTREGA"})][2]	// Posicao da codigo do produto
Local nPosResP		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})			// Posicao Reserva
Local cMsg			:= ""																		// Mensagem de validacao do campo Entrega
Local lEntrega		:= .F.																		// Se altera o conteudo do campo LR_ENTREGA para Nao.
Local nPosCpo		:= 0																		// Posicao do Campo LR_ENTREGA no aHeader
Local lFTVD7048		:= ExistBlock("FTVD7048")														// Verifica se existe o Ponto de Entrada que permite Finalizar a Venda sem efetuar a reserva
Local lReserva		:= .F.																		// Retorno do Ponto de Entrada FTVD7048
Local NAnt			:= 0
Local cMensagem		:= ""
Local lVAssConc	    := FTVDVassConc()														   	// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lMVLJPRDSV   	:= SuperGetMv("MV_LJPRDSV",.F.,.F.)											// Verifica se esta ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas
Local nPosVlrISS	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALISS"})				// Posicao do Valor de ISS
Local nValorISS 	:= 0 																		// Valor de ISS

DEFAULT nTipo 		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checar se existem itens cadastrados no aCols                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nLen <= 0 ) .OR. ( ( nLen == 1 ) .AND. Empty( aCols[1][nPosProd] ) )
	If !lAutoExec
		MsgStop(STR0016) //"Para confirmar a gravação, é necessário que haja produtos cadastrados!"
	Else
		ConOut(STR0016)
	EndIf
	lRet := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Ponto de Entrada para uso de Template               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7030T
	lRet := ExecTemplate( "FTVD7030", .F., .F., { 2 } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama o ponto de entrada na LinOk                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7030
	lRet := Execblock( "FTVD7030", .F., .F., { 2 , nTipo } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checar se existe  alguma forma de pagamento definida                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet
	If nTipo == 1 .AND. FTVDT_TotPar(2)=0
		If !lAutoExec
			MsgStop(STR0082) //"Para confirmar a gravação, é necessário que haja definido forma de pagamento"
		Else
			ConOut(STR0082)
		EndIf
		lRet := .F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa os campos obrigatorios da Getdados e se todos os itens estao apagados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	For nX := 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico se o registro nao esta deletado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! aCols[nX][Len(aCols[nX])]

			lApagados := .F. //Existem registros válidos

			For nY := 1 to Len(aCols[nX])-1
			    If X3Obrigat( Alltrim(aHeader[nY][2]) ) .AND. Empty( aCols[nX][nY] )
			    	lRet := .F.
			    	Exit
				EndIf
			Next nY

			//Caso esteja ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas e, estiver ativa tbm a venda
			// concomitante, o usuario deve ser avisado que os itens de "produto" e itens de "servico" nao serao gerados em notas separadas, pois ja foram impressos no Cupom
			If lMVLJPRDSV .And. lVAssConc
				If aColsDet[nX][nPosVlrIss] <> Nil .And. aColsDet[nX][nPosVlrIss] > 0
					nValorISS += aColsDet[nX][nPosVlrIss]
				EndIf
			EndIf

			If lRet .And. FindFunction("FTVDHasDtE") .And.  FTVDHasDtE()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valida a data de entrega e montagem.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				NAnt := N
				N := nX
				lRet := If( !FTVDVlEnt(,@cMensagem), .F., lRet )
				lRet := If( !FTVDVlMon(,@cMensagem), .F., lRet )

				If !lRet
					Alert( cMensagem )
					Exit
				EndIf
				N := NAnt
			EndIf

		EndIf

		If !lRet
			If !lAutoExec
				Help(1," ","OBRIGAT")
			Else
				ConOut(STR0246) //"Verifique Campos Obrigatorios"
			EndIf
			Exit
		EndIf
	Next nX

	If lApagados
		If !lAutoExec
			MsgStop( STR0016 ) //"Para confirmar a gravação, é necessário que haja produtos cadastrados!"
		Else
			ConOut( STR0016 )
		EndIf
		lRet := .F.
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi utilizada o conceito de Seriais, caso positivo, verificar³
//³se os campos estão devidamente cadastrados antes de gravar o             ³
//³orcamento como Venda.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lRet ) .AND. ( nTipo == 2 )
	For nX := 1 To Len( aColsDet )
		If ! aCols[nX][Len(aCols[nX])]
			If !FTVDSerial(.T.,nX)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nX
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedimento para preencher o LR_ENTREGA para "N"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lRet ) .AND. nPosEntr > 0
	For nX := 1 To Len(aColsDet)
		If !aColsDet[nX][Len(aColsDet[nX])]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira Posterior ou Entrega CD.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(aColsDet[nX][aPosCpoDet[nPosResP][2]]) .AND. aCols[nX][nPosEntr] $ "1|3"
				If lFTVD7048
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Determina se deve permitir a seleção do campo Entrega, sem³
					//³efetuar as reservas.                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lReserva := ExecBlock( "FTVD7048", .F., .F., {aCols[nX]})
					If lReserva
						lEntrega := .T.
						Exit
					Endif
				Else
					lEntrega := .T.
					Exit
				EndIf
			EndIf
		EndIf
	Next nX
EndIf

If lEntrega
	nPosCpo := aScan(aHeader, { |x| AllTrim(x[2]) == "LR_ENTREGA" } )
	If nPosCpo > 0
		//"O campo '"	STR0123
		//"' da grade de itens só tem efeito para itens com reserva. Para efetuar reservas utilize a opção 'Efetuar Reserva (F11)' do botão Estoque. O conteúdo do campo '" STR0124
		//"' será alterado para 'Não'. Deseja continuar?" STR0125

		cMsg := STR0123 + AllTrim(aHeader[nPosCpo][1]) + STR0124 + AllTrim(aHeader[nPosCpo][1]) + STR0125

		If lAutoExec .OR. (!lAutoExec .And. MsgYesNo(cMsg,STR0015))     //Atenção
			//AUTRESERVA com o codigo da Loja que deverá ser utilizada na reserva dos itens
			If lAutoExec .AND. Type("M->AUTRESERVA") == "C" .AND. !Empty(M->AUTRESERVA)
				FTVDBtnRes(1)
			ElseIf lAutoExec
				Aviso( STR0008, STR0247,{STR0009} ) //"Atenção"###"Para efetuar reservas através de execução automática informe o índice AUTRESERVA com a Loja a ser utilizada."###"Ok"
			EndIf
			For nX := 1 To Len(aColsDet)
				If !aColsDet[nX][Len(aColsDet[nX])]
					If Empty(aColsDet[nX][aPosCpoDet[nPosResP][2]]) .AND. aCols[nX][nPosEntr] $ "1|3"
						aCols[nX][nPosEntr]	 := "2"
					EndIf
				EndIf
			Next nX
		Else
			lRet := .F.
		EndIf
	EndIf
EndIf

//Caso esteja ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas + venda concomitante e,
//se existir algum item de servico, avisa o usuario que os itens de "produto" e itens de "servico" nao serao gerados em notas
//separadas, pois ja foram impressos no Cupom
If lRet .And. lMVLJPRDSV .And. lVAssConc .And. nValorISS > 0 .And. nTipo == 2
	If lAutoExec .Or. (!lAutoExec .And. MsgYesNo(STR0275 +Chr(13)+Chr(13)+ STR0276,STR0015)) //"Na venda concomitante não é possível separar os itens de produto e itens de serviço em notas distintas, pois os itens já foram impressos no cupom." ### "Deseja finalizar a venda assim mesmo?" ### Atenção
		lRet := .T.
	else
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDValDelºAutor  ³ Vendas Cliente     º Data ³  27/07/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida e efetua as alteracoes dos valores da Array padrao  º±±
±±º          ³ caso haja uma delecao do produto. (MsGetDados Principal)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lExp1 := Determina se envia o cancelamento para o ECF	  º±±
±±º          ³          quando for concomitante							  º±±
±±º          ³ lExp2 := Determina se faz ou nao o controle do lP7VlDev    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDValDel( lCancECF, lContrPassou, lCancAuto , lEndVendCC)

Local lRet				:= .T.																		// Retorno da funcao
Local nAuxTotal			:= 0																		// Auxiliar para calculo do subtotal e total
Local nPosItem			:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]		// Posicao do Codigo do item
Local nPosVlItem		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do Valor do item
Local nPosProd			:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDtReserva		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})			// Posicao do codigo da reserva
Local nPosDtLojaRes		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOJARES"})			// Posicao do codigo da reserva
Local nPosDtLocal		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})				// Posicao do local (armazem)
Local lDeleted			:= aCols[n][Len(aCols[n])]     											// Coluna que controla se o item já está deletado
Local nX				:= 0																		// Utilizada em lacos
Local lAtuSaldo			:= .T.                      												// Determina se o saldo deve ser atualizado - Localizacoes
Local cMsg				:= ""																		// Msg que sera mostrada no rodape da tela da Venda Assistida
Local lVAssConc	 		:= FTVDVassConc()																// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lFTVD7037t			:= ExistTemplate( "FTVD7037" )												// Ponto de entrada antes das validacoes do sistema
Local lFTVD7037			:= ExistBlock( "FTVD7037" )													// Ponto de entrada antes das validacoes do sistema
Local lRetPE			:= .T.																		// Retorno do ponto de entrada FTVD7037
Local nTamLR_RESERVA	:= TamSx3("LR_RESERVA")[1]													// Tamanho do campo LR_RESERVA
Local nTamLR_LOJARES	:= TamSx3("LR_LOJARES")[1]													// Tamanho do campo LR_LOJARES
Local cSup				:= Space( 15 )																// Variavel utilizada para senha de superior.
Local cTipoCalc			:= SuperGetMV("MV_LJTPCAL",,"3")											// Tipo de Calculo de desconto
Local lAtuImpFis		:= .T.															            // Atualiza os impostos e valores totais
Local nAuxSuframa       :=  0                                                                        //Auxiliar para calculo do Suframa

DEFAULT lCancECF		:= .T.				// Determina se envia o cancelamento para o ECF quando for concomitante
DEFAULT lContrPassou	:= .T.				// Determina se faz ou nao o controle do lP7VlDev
DEFAULT lCancAuto       := .T.	 			// Cancelamento automatico do item não checa permissão do usuario
DEFAULT lEndVendCC		:= .F.				// Finaliza Venda Concomitante
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lP7VlDev foi criada devido a um bug na funcao de    ³
//³delecao que estah sendo chamada 2 vezes.                       ³
//³Quando esta funcao eh chamada por dentro do fonte nao eh       ³
//³necessario fazer o controle do lP7VlDev e esta variavel tem que³
//³iniciar a funcao como False e sair da funcao como False        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static lP7VlDev	:= .F.

If !lP7VlDev
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para validar a delecao da linha antes da     ³
	//³ chamada do cancelamento da concomitancia                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7037t
		lRetPE := ExecTemplate( "FTVD7037", .F., .F. )
		If ValType( lRetPE ) == "L"
			lRet := lRetPE
		EndIf
	EndIf

	If lFTVD7037
		lRetPE := ExecBlock( "FTVD7037", .F., .F. )
		If ValType( lRetPE ) == "L"
			lRet := lRetPE
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida se o eh para fazer as validacoes do sistema            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o cod. do produto foi digitado  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( aCols[n][nPosProd] )
			lRet := .F.
		EndIf

		If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o registro selecionado esta sendo deletado         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCols[n][Len(aCols[n])]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se eh concomitante e se o usuario tem permissao para delecao.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lVAssConc .AND. lCancAuto
					lRet := FTVDProfile(	7,		@cSup,		Nil,	Nil, ;
										Nil,	.T. )
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existem reservas                                   ³
				//³Nao permitir deletar o item sem antes cancelar a reserva       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len( aColsDet ) >= n .AND. lRet
					If !Empty( aCols[n][nPosProd] ) .AND. !Empty( aColsDet[n][nPosDtReserva] )
					   If !HasTemplate("OTC")
						If MsgYesNo( STR0017 )										// "Existe uma reserva para esse produto, se for deletado a reserva será cancelada. Deseja continuar ?"
							aRet := FTVDCancRes(	  {{aColsDet[n][nPosDtReserva],;	// Numero da Reserva
							aColsDet[n][nPosDtLojaRes],;	// Codigo da loja da reserva
							aCols[n][nPosProd],;			// Codigo do produto
							aColsDet[n][nPosDtLocal]}} )	// Codigo do local (armazem)
							lRet := aRet[1][2]
							If !lRet
								If !lAutoExec
									MsgInfo( STR0018 )		// "A reserva não pode ser cancelada. O item não será deletado"
								Else
									ConOut( STR0018 )       // "A reserva não pode ser cancelada. O item não será deletado"
								EndIf
							Else
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Limpa o array onde estava o numero da reserva³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aColsDet[n][nPosDtReserva] := Space( nTamLR_RESERVA )
								aColsDet[n][nPosDtLojaRes] := Space( nTamLR_LOJARES )
								FTVDAtuResOrc (M->LQ_NUM)
							EndIf
						Else
							lRet := .F.
						EndIf
					   Else
					   	  FTVDAtuResOrc (M->LQ_NUM)
					   EndIf
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|Exclui o item no cupom fiscal somente com venda assistida concomitante e se  |
				//|estiver sendo chamada do delete da linha. Nao chama a funcao de cancelamento |
				//|se a funcao estiver sendo chamada da FTVDProd() e houve algum erro no registro|
				//|do item                                                                      |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet
					If lVAssConc .AND. lCancECF
						lRet := FTVDCancIt()    // Cancela o Item no cupom fiscal
					EndIf
				EndIf

				If lRet
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Subtrai do total dos impostos o item excluido³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc <> "BRA" .AND. (lAtuSaldo := FTVDRecalImp(n,4))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Retira o valor do item do SubTotal e Total                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := FTVDT_Subtotal(2) - IIf( MaFisFound("IT",n), MaFisRet(n, "IT_TOTAL"), aCols[n][nPosVlItem] )
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Chama a funcao fiscal para deletar o item                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaFisDel(n, .T.)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acerta o valor total do orcamento.                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc == "BRA"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acerta o valor total do orcamento.                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := MaFisRet(, "NF_TOTAL")
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ajusta o array de detalhes                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len( aColsDet ) >= n
						aColsDet[n][Len(aColsDet[n])] := .T.
					EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se o cliente for Suframa, atualiza o valor do calculo.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If MaFisRet(,"NF_SUFRAMA")
							nAuxSuframa := MaFisRet(,"NF_DESCZF")
							FTVDT_SUFR( 2, nAuxSuframa	)
						EndIf

				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nao deixar dar um recall no item ja excluido e cancelado na impressora fiscal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lVAssConc
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Chama a funcao fiscal para desmarcar a delecao do item         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaFisDel( n, .F. )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ajusta o array de detalhes                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len( aColsDet ) >= n
						aColsDet[n][Len(aColsDet[n])] := .F.
						FTVDDetalhe(.F.)
					EndIf

					// Soma ao total dos impostos o item que anteriormente estava deletado...
					If cPaisLoc == "BRA"

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se o cliente for Suframa, atualiza o valor do calculo.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If MaFisRet(,"NF_SUFRAMA")
							nAuxSuframa := FTVDSuframa()
							FTVDT_SUFR( 2, nAuxSuframa	)
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acerta o valor total do orcamento.                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := MaFisRet(, "NF_TOTAL")
					ElseIf (lAtuSaldo := FTVDRecalImp(n,5))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Acrescenta o valor no SubTotal e Total                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := FTVDT_Subtotal(2) + IIf( MaFisFound("IT", n), MaFisRet(n, "IT_TOTAL"), aCols[n][nPosVlItem] )
					EndIf
				Else
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chamada da funcao FTVD7003 para Fidelizacao (CRDXFUNE)           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("FTVD7003()")
		lRet := FTVD7003(.F.,.F.)
		If ValType( lRet ) <> "L"
			lRet := .T.
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada de Templates para validar a delecao do item   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistTemplate("FTVD7003")
		lRet := ExecTemplate("FTVD7003",.F.,.F.,{lRet, aCols[n][nPositem]})
		If ValType( lRet ) <> "L"
			lRet := .T.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para validar a delecao do item                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("FTVD7003")
		lRet := ExecBlock("FTVD7003",.F.,.F.,{lRet, aCols[n][nPositem] })
		If ValType( lRet ) <> "L"
			lRet := .T.
		EndIf
	EndIf

	If lRet .AND. lAtuSaldo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizo variaveis da tela                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Subtotal( 2, nAuxTotal )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama a rotina para validar o desconto no total³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  FTVDT_DscP( 2 ) > 0 .OR. FTVDT_DscV( 2 ) > 0
		 	If cTipoCalc == "4"
				FTVDZraDes()
				lAtuImpFis		:= .F.	// Deve atualizar os valores totais e impostos
		 	Else
		 		FTVDPergDe()
		 	EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso o Valor Total do Orcamento fique negativo ZERA o desconto ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTotais[4,2] < 0
			 FTVDT_DscP(2,0)
			FTVDT_DscV(2,0)
		EndIf

		If lAtuImpFis
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Na finalizacao da venda concomitante nao chama a ZeraPgos pois os objetos nao estao instanciados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lEndVendCC
				FTVDZeraPgtos()
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizo variaveis da tela                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDT_Total( 2, FTVDT_Subtotal( 2 ) - FTVDT_DscV(2) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ao excluir o item recalcula todos os valores e impostos variaveis    ³
			//³Localizacoes                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA"
				aTotImpsV := {}
				FTVDT_Subtotal( 2, 0 )
				FTVDT_Total( 2, 0 )

				nAuxTotal   := 0
				nVlrImpDisc := 0

				For nX  := 1 to Len(aCols)
					If aColsDet[nX][Len(aColsDet[nX])]
						Loop
					EndIf
					nAuxTotal  += IIf(MaFisFound("IT", nX), MaFisRet(nX, "IT_TOTAL"), aCols[nX][nPosVlItem])
					FTVDTotImpsV(nX,3)
				Next nX
				FTVDT_Subtotal( 2, nAuxTotal )
				FTVDT_Total( 2, FTVDT_Subtotal(2) )

				cMsg :=	STR0091 + TransForm( FTVDT_ImpsV( "3",2 ), PesqPict( "SLR", "LR_VALIMP1",,nMoedaCor ) ) + Space( 10 ) + ;	// "Total Impostos Incluidos "
				STR0092 + TransForm( FTVDT_ImpsV( "1",2 ), PesqPict( "SLR", "LR_VALIMP1",,nMoedaCor ) )						// "Total Impostos Discriminados"
				FTVDR_Rodape( cMsg )
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh para fazer o controle da variavel lP7VlDev. Vide     ³
//³ comentarios da declaracao no inicio desta funcao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContrPassou
	lP7VlDev := !lP7VlDev
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FTVDCabOk³ Autor ³ Vendas Cliente        ³ Data ³ 13/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa as validacoes dos Gets.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := FTVDCabOk( ExpO1 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - Objeto da enchoice                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Validou ou nao os campos da enchoice               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDCabOk( oEnchoice )

Local lRet 	   := .T.		//Retorno da funcao
Local lCalcIPI := .T.

Do Case
   Case Empty(M->LQ_CLIENTE) .OR. ;
        Empty(M->LQ_LOJA)    .OR. ;
        Empty(M->LQ_VEND)

        If !lAutoExec
		    Aviso(STR0019, STR0020,{STR0028}) //"Atenção"###"Faltam informar campos obrigatórios no cabeçalho da venda." ### "Ok"
		    oEnchoice:SetFocus()
		Else
			ConOut(STR0020)
	    EndIf
	    lRet := .F.
   OtherWise
	    If !MaFisFound("NF")
		   lCalcIPI    := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALIPI"})	 > 0

		   MaFisIni( M->LQ_CLIENTE , M->LQ_LOJA , "C" , "S"  , ;
		             NIL           , NIL         , NIL , .F. , ;
		             "SB1"         , "FATA701"   , NIL ,  NIL , ;
		             NIL           , NIL         , NIL ,  NIL , ;
		             NIL           , NIL         , NIL ,  lCalcIPI )
	    EndIf
EndCase

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDSetKeysºAutor  ³ Vendas Cliente     º Data ³  02/10/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega/Retira as definicoes de teclado (SetKey)           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 - True para Habilitar Setkey                         º±±
±±º          ³         False para Desabilitar SetKey                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Logico - o estado atual dos botoes de atalho.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701 - Inicializacao/Fechamento do Dialog Principal     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSetKeys( lHabilita )
Local  nCount   := 0                // Variavel de loop

Static lLj7SKey := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna o valor da variavel publica, ja que no FATA720 ³
//³(LOCXNF) ela eh alterada                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA" .AND. ProcName(1) == "FATA720"
	bRefresh := {|| oGetVA:oBrowse:Refresh() }	// Bloco de codigo que sera chamado na funcao MafisRef (funcao fiscal)
EndIf

If ValType(lHabilita) == "L"
	lLj7SKey := lHabilita

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita/Desabilita SetKeys                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCount := 1 To Len( aFuncoes )
		FTVDF_Menu( nCount, lHabilita )
	Next nCount
EndIf
Return lLj7SKey

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDLegend() ³ Autor ³ Vendas Cliente       ³ Data ³ 16/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda da Venda Assistida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLegend()

Local aLegenda := { {"BR_VERDE",	STR0021},; 	//"Orçamentos em aberto"
					{"BR_VERMELHO",	STR0022},; 	//"Vendas efetuadas"
					{"BR_AMARELO",	STR0023},; 	//"Orcamentos com reservas"
					{"BR_AZUL",		STR0024},; 	//"Pedidos encerrados"
					{"BR_PRETO",	STR0025},; 	//"Orcamentos em aberto vencidos"
					{"BR_MARROM",	STR0026},; 	//"Devoluções pendentes"
					{"BR_BRANCO",	STR0090},; 	//"Transação TEF desfeita"
					{"BR_LARANJA",	STR0129},; 	//"Orcamentos com Pedidos de Venda"
					{"BR_CINZA",	STR0135},; 	//"Orcamentos pagos no FrontLoja"
					{"BR_PINK",		STR0140 }} 	//"Orcamentos Cancelados"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para inclusão de status no orçamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FTVD70LG")
    aLegenda:=ExecBlock("FTVD70LG",.F.,.F.,{@aLegenda,"1"})
Endif

If FindFunction("P_FTVD7051")
	P_FTVD7051( 1 , @aLegenda )
EndIf

If FindFunction("U_FTVD7051")
	U_FTVD7051( 1 , @aLegenda )
EndIf

BrwLegenda(STR0027,STR0007,aLegenda) 			//"Orcamentos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDOrcam ºAutor  ³ Vendas Cliente     º Data ³  21/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama o rdmake para impressao do orcamento                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDOrcam()
Local cScrOrc 	:= SuperGetMV("MV_SCRORC")	//Nome do rdmake de impressao de orcamento
Local aRetLeg	:= LJAnalisaLeg(36)
Local lPreVenda	:= SuperGetMV("MV_LJPRVEN",,.F.)

If !lAutoExec
	If nModulo <> 5 .And. LjNfPafEcf(SM0->M0_CGC)
		If lPreVenda .AND. LjMPreVend(SM0->M0_CGC)
			LJMsgLeg(aRetLeg)
		Else
			If FindFunction("FTVD210")
				FTVD210()
			EndIf
		EndIf
	Else
		If LJAnalisaLeg(36)[1] .AND. LjMPreVend(SM0->M0_CGC)
			LJMsgLeg(aRetLeg)
		Else
			If ExistBlock(cScrOrc,,.T.)
				ExecBlock(cScrOrc,.F.,.F.)
			EndIf
		EndIf
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDEstoquºAutor  ³ Vendas Cliente     º Data ³  23/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para consulta do estoque                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDEstoqu()

Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})				// Posicao do local (armazem)
Local cProduto 		:= ""																		// Cod. do produto
Local oEstoque																					// Obj. dialog Estoque
Local lContinua     := .T.																		// Define se continua a execucao da funcao
Local xRet																						// Retorno do Ponto de Entrada LJ7045

If FindFunction("U_FTVD7045")
	xRet  := U_FTVD7045()
	If Valtype(xRet) == "L"
		If !xRet
			lContinua  := .F.
		EndIf
	EndIf
EndIf

If lContinua
	If !Empty(aCols[n][nPosProd]) .AND. Len(aColsDet) >= n
		cProduto 	:= aCols[n][nPosProd]
		cLocal 		:= aColsDet[n][nPosDtLocal]

		DbSelectArea( "SB1" )
		DbSeek( xFilial() + cProduto )

		DbSelectArea( "SB2" )
		DbSeek( xFilial() + cProduto + cLocal )

		DbSelectArea( "SB0" )
		DbSeek( xFilial() + cProduto )

		DbSelectArea( "SB9" )
		DbSeek( xFilial() + cProduto + cLocal )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desabilita as teclas de atalho                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDSetKeys(.F.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra dados do Produto.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oEstoque FROM 10, 16 TO 29, 73.5 TITLE STR0060;  //"Consulta Estoque"
		STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgVA

		//ÚÄÄÄÄÄÄÄÄ¿
		//³ Dados  ³
		//ÀÄÄÄÄÄÄÄÄÙ
		@	8, 2 TO	43, 187 OF oEstoque PIXEL
		@ 51, 2 TO	70, 187 OF oEstoque PIXEL
		@ 76, 2 TO 135, 187 OF oEstoque PIXEL

		@ 4,    2 SAY STR0061 	            SIZE	56, 7 OF oEstoque PIXEL  // Dados do Produto:
		@ 16,   4 SAY STR0062 				SIZE	21, 7 OF oEstoque PIXEL  // C¢digo
		@ 15,  26 MSGET SB1->B1_COD      	SIZE	49, 9 OF oEstoque PIXEL When .F.
		@ 16,  83 SAY STR0063 			    SIZE	25, 7 OF oEstoque PIXEL  // Unidade
		@ 15, 110 MSGET SB1->B1_UM       	SIZE	14, 9 OF oEstoque PIXEL When .F.
		@ 16, 137 SAY STR0064  				SIZE	18, 7 OF oEstoque PIXEL  // Grupo
		@ 15, 158 MSGET SB1->B1_GRUPO    	SIZE	14, 9 OF oEstoque PIXEL When .F.
		@ 30,   4 SAY STR0065 			    SIZE	32, 7 OF oEstoque PIXEL // Descri‡Æo
		@ 29,  36 MSGET SB1->B1_DESC     	SIZE   130, 9 OF oEstoque PIXEL When .F.
		@ 40, 335 TO 40, 335 OF oEstoque PIXEL
		@ 46,   3 SAY STR0066 + cLocal     SIZE	    60, 7 OF oEstoque PIXEL // "Estoque - Armazém "

		//ÚÄÄÄÄÄÄÄÄ¿
		//³ Saldo  ³
		//ÀÄÄÄÄÄÄÄÄÙ
		@ 57,   4 SAY STR0067	 SIZE 21, 7 OF oEstoque PIXEL  // Inicial
		@ 56,  25 MSGET SB9->B9_QINI Picture PesqPict("SB9","B9_QINI") SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 57,  89 SAY STR0068 SIZE 18, 7 OF oEstoque PIXEL  // Atual
		@ 56, 107 MSGET SaldoSb2() Picture PesqPict("SB2","B2_QATU") SIZE 49, 9 OF oEstoque PIXEL When .F.

		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//³ Precos	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		@ 71,  3 SAY STR0069            SIZE 53, 7 OF oEstoque PIXEL // Pre‡os de Venda:
		@ 82,  6 SAY "1 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 93,  6 SAY "2 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 103, 6 SAY "3 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 122, 6 SAY "5 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 83, 93 SAY "6 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 103,93 SAY "8 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 93, 93 SAY "7 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 112,93 SAY "9 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 112, 6 SAY "4 -"    SIZE 11, 7 OF oEstoque PIXEL

		@ 82,  18 MSGET SB0->B0_PRV1 Picture PesqPict("SB0","B0_PRV1",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 91,  18 MSGET SB0->B0_PRV2 Picture PesqPict("SB0","B0_PRV2",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 101, 18 MSGET SB0->B0_PRV3 Picture PesqPict("SB0","B0_PRV3",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 111, 18 MSGET SB0->B0_PRV4 Picture PesqPict("SB0","B0_PRV4",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 121, 18 MSGET SB0->B0_PRV5 Picture PesqPict("SB0","B0_PRV5",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 82, 106 MSGET SB0->B0_PRV6 Picture PesqPict("SB0","B0_PRV6",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 91, 106 MSGET SB0->B0_PRV7 Picture PesqPict("SB0","B0_PRV7",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 101,106 MSGET SB0->B0_PRV8 Picture PesqPict("SB0","B0_PRV8",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 111,106 MSGET SB0->B0_PRV9 Picture PesqPict("SB0","B0_PRV9",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		DEFINE SBUTTON FROM 010,192 TYPE 1 ACTION oEstoque:End() ENABLE OF oEstoque

		ACTIVATE MSDIALOG oEstoque CENTERED

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita as teclas de atalho                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDSetKeys(.T.)
	Else
		Aviso( STR0056, STR0070, {STR0028} ) //"Atenção" ### "Selecione um produto na tela de vendas e então chame essa rotina novamente." ### "Ok"
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRecebeºAutor  ³ Vendas Cliente     º Data ³  22/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama a funcao de Recebimentos                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nExp1 - Opcao selecionada no aRotina                       º±±
±±º          ³ oExp2 - Objeto Listbox com as condicoes de pagamento       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRecebe( nOpc, oTitulo )

Local lRet := .F.									    // Retorno da funcao
Local aRet												// Array com os dados retornados
Local nI												// Controle de loop
Local aHeader											// Dados do cabecalho
Local nVlrTotal											// Valor total
Local cMV_LJRECEB := SuperGetMV("MV_LJRECEB")			// Param. que indica se o recebimento esta ativo
Local cPicE1_Val := PesqPict("SE1", "E1_VALOR", 13)		// Pictures usadas para a edicao dos valores
Local cPicE1_Mul := PesqPict("SE1", "E1_MULTA", 13)		// Pictures usadas para a edicao dos valores
Local cPicE1_Jur := PesqPict("SE1", "E1_JUROS", 13)		// Pictures usadas para a edicao dos valores
Local cPicE1_Des := PesqPict("SE1", "E1_DESCONT", 13)	// Pictures usadas para a edicao dos valores
Local cCodCli	 := Space(TamSx3("A1_COD")[1])			// Variavel para receber o codigo do cliente da rotina de recebimento de titulos
Local cLojaCli	 := Space(TamSx3("A1_LOJA")[1])		// Variavel para receber a loja do cliente da rotina de recebimento de titulos

If !lRecebe .AND. nOpc==3

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita SetKeys      									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.F.)
	If Aliasindic("SLV")
		lRecebe	:= .T.
	EndIf
	aRet := LJReceb( @cCodCli, @cLojaCli )
	If aRet[1] > 0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza as informacoes do cliente na tela de venda assistida com o cliente que foi       ³
		//³ selecionado os titulos                                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->LQ_CLIENTE	:= cCodCli
		M->LQ_LOJA		:= cLojaCli
		M->LQ_NOMCLI 	:= Posicione("SA1",1,xFilial("SA1")+cCodCli+cLojaCli,"SA1->A1_NOME")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o Valor Recebido > 0  Armazena o valor recebido, para permitir a baixa parcial do titulo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlrTotal := 0
		aTitulo := {}
		For nI := 1 To Len(aRet[2])
			If aRet[2][nI][1]
				AAdd(aTitulo, AClone(aRet[2][nI]))
				nVlrTotal += aRet[2][nI][10]
			EndIf
		Next nI
		lRecebe := .T.
		LJRecHeade(cMV_LJRECEB,, @aHeader)
		oTitulo:SetArray(aTitulo)
		oTitulo:aHeaders := aHeader
		oTitulo:bLine := {|| { aTitulo[oTitulo:nAt][2],;
							   aTitulo[oTitulo:nAt][3],;
							   aTitulo[oTitulo:nAt][4],;
							   aTitulo[oTitulo:nAt][5],;
							   Transform(aTitulo[oTitulo:nAt][ 6],cPicE1_Val),;
							   Transform(aTitulo[oTitulo:nAt][ 7],cPicE1_Mul),;
							   Transform(aTitulo[oTitulo:nAt][ 8],cPicE1_Jur),;
							   Transform(aTitulo[oTitulo:nAt][ 9],cPicE1_Des),;
							   Transform(aTitulo[oTitulo:nAt][10],cPicE1_Val) }}
		oTitulo:lVisible := .T.
		oTitulo:Refresh()
		lRet := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizar o valor total³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Subtotal( 2, nVlrTotal )
		FTVDT_Total( 2, FTVDT_Subtotal( 2 ) )
	Else
		lRecebe	:= .F.
	EndIf
	If lRecebe .AND. !MaFisFound()
		MaFisIni(M->LQ_CLIENTE, M->LQ_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "FATA701")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita SetKeys      									     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Refresh no campo condicao de pagamento na interface         ³
//³do venda assistida visando habilitar ou desabilitar o campo ³
//³caso exista validacao no X3_WHEN do campo LQ_CONDPG.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCondPg:Refresh()

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7AvalCreºAutor  ³ Vendas Cliente     º Data ³ 15/09/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a avaliacao do credito do cliente                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAvalCr()

Local aRetValue := {.T., ""}					// Retorno da avaliação de credito
Local cMsg      := ""							// Mensagem da nao aprovacao do credito
Local nSaldup   := 0							// Total das parcelas com vencto em ddatabase.
Local nPos      := 0							// Contador do For para aPgtos
Local lAnCred   := .F.							// Boleano utilizado para controle do fluxo logico da rotina
Local cCredLj   := SuperGetMV( "MV_CREDLJ" )	// Indica se analise de credito deve ser feita por cliente ou loja
Local cCliPad   := SuperGetMV( "MV_CLIPAD" )	// Cliente Padrao
Local cLojPad   := SuperGetMV( "MV_LOJAPAD" )	// Loja do Cliente Padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ignorar a analise de credito para cliente "padrao"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->LQ_CLIENTE + M->LQ_LOJA == cCliPad + cLojPad .OR. Upper(cCredLj) == "N"
	lAnCred	:= .F.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ignorar a analise de credito quando pagamento for em dinheiro ³
	//|pois codigo do consumidor permite tal venda                   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nPos := 1 to Len(aPgtos)
		If !IsMoney(aPgtos[nPos][_FORMAPGTO])
			lAnCred	:= .T. // Se alguma parcela nao for dinheiro devo analisar o credito
			nSaldup += aPgtos[nPos][2]
		EndIf
	Next nPos
EndIf

If ExistBlock( "FTVD7014" ) .AND. lAnCred
	lAnCred := ExecBlock("FTVD7014" , .F., .F., {M->LQ_CLIENTE, M->LQ_LOJA, nSaldup, aPgtos})
EndIf

If FTVDProfile(1) .AND. lAnCred
	aRetValue[1] := MaAvalCred(M->LQ_CLIENTE, M->LQ_LOJA, nSaldup, 1, .F., @aRetValue[2])
	If ( SuperGetMV("MV_LJVCRED",, "1") == "1" )  // valida se verifica analise de crédito pelas regras do sigaloja
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1") + M->LQ_CLIENTE +M->LQ_LOJA)
		If (SA1->A1_SALDUP + nSalDup) > SA1->A1_LC .AND. SA1->A1_RISCO <> "A"
			aRetValue[1] := .F.
			aRetValue[2] := "01"
		EndIf
	EndIf
	EndIf
	If !Empty(aRetValue[2])
		If aRetValue[2] == "01"
			cMsg := STR0073 //"01-Sem Limite de Crédito"
		ElseIf aRetValue[2] == "04"
			cMsg := STR0074 //"04-Limite de Crédito Vencido"
		Else
			cMsg := STR0075 //"99-Outros"
		EndIf
		If !lAutoExec
			MsgStop(cMsg)
		Else
			ConOut(cMsg)
		EndIf
	EndIf
EndIf

Return( aRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDXSL1  ºAutor  ³ Vendas Cliente     º Data ³  30/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Semafaro para fechamento de orcamentos filhos              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ FTVDXSL1(cTipo)											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³	cTipo = Comando, sendo:									  º±±
±±º          ³	"C" - Cria o arquivo                    				  º±±
±±º          ³	"D" - Deleta o arquivoo                    				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Resultado do comando                                       º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDXSL1( cTipo )

Local cExt    := 'LJ7'
Local cImpArq := Space(10)
Local nI      := 0
Local cArq    := SL1->L1_FILIAL+SL1->L1_NUM
Local aDirect
Local lRet    := .T.

If cTipo == "C"
	FTVDChkSL1()
	cImpArq := STR0076+SL1->L1_NUM						// "Orcamento   :"
	cImpArq += STR0077+DToC(Date())+CRLF				// "Data        :"
	cImpArq += STR0078+Time()+CRLF						// "Hora        :"
	cImpArq += STR0079+Str(SL1->(RECNO()),9)+CRLF		// "Registro SL1:"
	nHdlLJ7 := FCreate(LOG_DIR+cArq+"."+cExt)
	If !Empty(Ferror())
		If !lAutoExec
		    LJMsgRun(STR0080+SL1->L1_NUM+STR0081,,{|| Inkey(2)}) 	//'Orcamento '###' já sendo finalizado por outra estação...'
	    Else
	    	ConOut(STR0080+SL1->L1_NUM+STR0081)
	    EndIf
	    lRet:=.F.
	    MsUnlockAll()
    Else
		FWrite( nHdlLJ7, cImpArq )
	EndIf
ElseIf cTipo == "D"
	If File(LOG_DIR+cArq+"."+cExt)
		FClose( nHdlLJ7 )
		FErase(LOG_DIR+cArq+"."+cExt)
	EndIf
ElseIf cTipo == "L"  //Limpa
	aDirect := Directory(LOG_DIR+"*.*")
    For nI := 1 to Len(aDirect)
		If File( LOG_DIR+aDirect[nI][1] )
			FErase(LOG_DIR+aDirect[nI][1])
		EndIf
	Next nI
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ChkLogDir³ Autor ³ Vendas Cliente        ³ Data ³ 26/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica a existencia do diretorio de Log                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDChkSL1()

If __lFirstLJ7
	MakeDir("\AUTOCOM")
	MakeDir("\AUTOCOM\LJ7"+cEmpAnt+StrTran(Alltrim(cFilAnt)," ",""))
	__lFirstLJ7 := .F.
EndIf

Return(NIL)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDDetCli³ Autor ³ Vendas Cliente        ³ Data ³ 07/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama a tela de historico                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1 := Cliente pertencente a Venda                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDDetCli( cCliente )

Local nPosProduto 	:= aScan( aHeader, { |x| x[2] == "LR_PRODUTO" } )		// Posicao do produto no aHeader
Local nTamA3		:= TamSx3("LQ_NOMVEND")[1] 								// Tamanho do campo LQ_NOMVEN
Local nTamA1		:= TamSx3("LQ_NOMCLI")[1] 								// Tamanho do campo LQ_NOMCLI
Private nFolder 	:= 1 													// Variavel utilizada na funcao TkHistLoj

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava situacao da venda atual                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisSave()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas de atalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a tela do historico                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TkHistLoj( cCliente, IIf( aCols[ n, Len(aCols[n]) ], "", aCols[n,nPosProduto] ), Nil )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura venda                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisRestore()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os campos virtuais                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->LQ_NOMVEND := PadR(Posicione( "SA3",1,xFilial("SA3")+M->LQ_VEND,"SA3->A3_NOME" ), nTamA3, " " )
M->LQ_NOMCLI  := PadR(Posicione( "SA1",1,xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA,"SA1->A1_NOME" ), nTamA1, " " )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita as teclas de atalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys(.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FATA701  ºAutor  ³ Vendas Cliente     º Data ³  08/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se os campos das tabelas SL1->SLQ e SL2->SLR      º±±
±±º          ³ criados corretamente                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cExp1 := Tabela 01 para verificacao de campos              º±±
±±º          ³ cExp2 := Tabela 02 para verificacao de campos              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChkCampos( cTabela1, cTabela2 )

Local nI			:= 0									// Variavel para o laco do FOR NEXT
Local aStru1		:= &(cTabela1)->(dbStruct())			// Estrutura dos campos da primeira tabela
Local aStru2		:= &(cTabela2)->(dbStruct())			// Estrutura dos campos da segunda tabela
Local cMensagem		:= ""									// Campos com irregularidades SL1->SLQ e SL2->SLR
Local cMensagem2	:= ""									// Campos com irregularidades - não existem no SX3

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos da Tabela1 existem na Tabela2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aStru1)
	If AScan(aStru2, {|x| Substr(x[1],4,999) == Substr(aStru1[nI][1],4,999)}) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo for de usuario ou de template, mostra a mensagem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->(DbSeek(aStru1[nI][1]))
			If SX3->X3_PROPRI $ "UT"
				cMensagem += aStru1[nI][1]+","
			EndIf
		Else
			cMensagem2 += aStru1[nI][1]+","
		EndIf
	EndIf
Next nI
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos da Tabela2 existem na Tabela1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aStru2)
	If AScan(aStru1, {|x| Substr(x[1],4,999) == Substr(aStru2[nI][1],4,999)}) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo for de usuario ou de template, mostra a mensagem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->(DbSeek(aStru2[nI][1]))
			If SX3->X3_PROPRI $ "UT"
				cMensagem += aStru2[nI][1]+","
			EndIf
		Else
			cMensagem2 += aStru2[nI][1]+","
		EndIf
	EndIf
Next nI
If cMensagem <> ""
	// "Atenção", "Ao criar um campo na tabela SL1/SL2 é necessário criá-lo também exatamente igual na tabela SLQ/SLR respectivamente. Por favor, revise-os."
	If !lAutoExec
		Aviso(STR0015, STR0094 + CRLF + cMensagem, {"Ok"})
	Else
		ConOut(STR0094 + CRLF + cMensagem)
	EndIf
EndIf
If cMensagem2 <> ""
	// "Atenção", "Os campos abaixo existem na tabela mas não foram encontrados no dicionário de dados. Por favor, revise-os."
	If !lAutoExec
		Aviso(STR0015, STR0095 + CRLF + cMensagem2, {"Ok"})
	Else
		ConOut(STR0095 + CRLF + cMensagem2)
	EndIf
EndIf

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAtalhoºAutor  ³ Vendas Cliente     º Data ³  01/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Controle das teclas de atalho na toolbar                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ FTVDAtalho(ExpN1)   									      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - sequencial da tecla de atalho                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Tecla de atalho                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAtalho( nAtalho )

Local aRet   := {}	// Retorno da funcao

If nAtalho == 5
   aRet  := {5,"Ctrl+E"}
ElseIf nAtalho == 6
   aRet  := {6,"Ctrl+F"}
ElseIf nAtalho == 7
   aRet  := {7,"Ctrl+G"}
ElseIf nAtalho == 8
   aRet  := {8,"Ctrl+H"}
ElseIf nAtalho == 9
   aRet  := {9,"Ctrl+I"}
ElseIf nAtalho == 10
   aRet  := {10,"Ctrl+J"}
ElseIf nAtalho == 11
   aRet  := {11,"Ctrl+K"}
ElseIf nAtalho == 12
   aRet  := {12,"Ctrl+L"}
ElseIf nAtalho == 13
   aRet  := {13,"Ctrl+M"}
ElseIf nAtalho == 14
   aRet  := {14,"Ctrl+N"}
ElseIf nAtalho == 15
   aRet  := {15,"Ctrl+O"}
ElseIf nAtalho == 16
   aRet  := {16,"Ctrl+P"}
ElseIf nAtalho == 17
   aRet  := {17,"Ctrl+Q"}
ElseIf nAtalho == 18
   aRet  := {18,"Ctrl+R"}
ElseIf nAtalho == 19
   aRet  := {19,"Ctrl+S"}
ElseIf nAtalho == 20
   aRet  := {20,"Ctrl+T"}
ElseIf nAtalho == 21
   aRet  := {21,"Ctrl+U"}
EndIf

Return (aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCanc  ºAutor  ³ Vendas Cliente     º Data ³  02/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe cupom fiscal aberto antes de iniciar a   º±±
±±º          ³operação de venda                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³lExp1 := Habilita/Desabilita pergunta de confirmacao do     º±±
±±º          ³         cancelamento.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA - Venda Assistida Concomitante                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCanc( lPergunt )

Local lRet		 := .F.
Local lCancelou	 := .F.
Local cRetorno	 := " "
Local lCancela	 := .T.

DEFAULT lPergunt := .F.

nRet := IFStatus( nHdlECF, '5', @cRetorno )
If nRet = 7
	If !lPergunt      	//Cancelo sem efetuar a pergunta
		If !lAutoExec
			Aviso(STR0100,STR0101,{STR0102}) //"Problemas com o ECF" - "Existe um Cupom Fiscal em aberto e será cancelado!" - "OK"
		Else
		    ConOut(STR0100 + " - " + STR0101)
		EndIf
	    lCancela := .T.
	Else
		//Pergunto antes de cancelar
		If lAutoExec .OR. ( !lAutoExec .And. 1 == MsgYesNo(STR0100))  //"Problemas com o ECF" - "Existe um Cupom Fiscal em aberto, deseja efetuar o cancelamento e abandonar a venda?" - "Sim" "Não"
 		   lCancela := .T.
		Else
 		   lCancela := .F.
		EndIf
	EndIf
	If lCancela
		nRet := IFCancCup( nHdlECF )
		If FTVDVerCmd( nRet )
			lRet := .T.
		Else
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Da um tempo para a impressora fazer a impressao do cancelamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Inkey(8)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Todos os cancelamentos de cupom irao chamar esta função, portanto abrimos um PE para gravação de logs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("L7CAN")
	ExecBlock("L7CAN",.F.,.F.,{lCancelou})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se foi efetuada a pergunta para o usuário devo tratar se a resposta foi sim ou nao para o programa que chamou³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPergunt
   lRet := lCancela
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7VldF4   ³ Autor ³ Vendas Cliente       ³ Data ³ 16/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da opcao de F4 (Gravacao)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldF4()

Local lRet		:= .T.		//Retorno da funcao
Local cCampo	:= ReadVar()

lRet := ((!Empty(cCampo) .AND. SubStr(cCampo,1,5) <> "M->LR") .OR. Empty(cCampo) )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDVldNCC ³ Autor ³ Vendas Cliente       ³ Data ³ 20/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da NCC no orcamento F4 (Gravacao)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Parametros³ ExpN1 := Indica que tipo de operacao esta sendo realizada  |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Retorno   ³ Retorna Verdadeiro ou Falso                                |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldNCC( nOpc )
Local lRet 			:= .F.

// VerIfica se foi usada NCC e desconsidera se for orcamento
// se o usuario desejar.
If nNCCUsada > 0
    lRet := IIF(lAutoExec,.T.,MsgYesNo( STR0134 ))  //  "A Nota de Credito (NCC) sera desconsiderada ao gravar o orcamento e as parcelas serao recalculadas de acordo com a condicao de pagamento. Deseja continuar?"
	If lRet
		nNCCUsada := 0
		FTVDVldCond( M->LQ_CONDPG, @cDescCondPg, @oDescCondPg, @oPgtos, "" )
		FTVDlAtuCond( .T. )
		FTVDCondPg( 2, M->LQ_CONDPG,, ( ! nNCCUsada > 0 ))
		FTVDAjustaTroco()

		If lVisuSint
			oPgtosSint:Refresh()
		EndIf

		oPgtos:Refresh()
	EndIf
Else
	lRet := .T.
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDPergDe ³ Autor ³ Vendas Cliente       ³ Data ³ 25/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a tela de desconto, se eh pelo valor, % ou zera     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701             	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPergDe()

Local oDescWnd						// Objeto da tela de Desconto
Local oFntDesc						// Objeto que define a fonte
Local oFntDesc1						// Objeto que define a fonte
Local oDescSay1						// Objeto com o label
Local oDescSay2						// Objeto com o label
Local oDescRad						// Objeto radio, para selecionar a opcao desejada

//Local nDescRad	:= 1				// Valor da opcao escolhida
Local nOpcA		:= 1				// Opcao de confirmacao do usuario
Local nValorDesc:= 0				// Recalcula o valor do desconto se manteve a opcao por percentual
Local cBitMap 	:= "PROJETOAP"		// Imagem utilizada na caixa de dialogo
Local lIpiLiq   := .F.				// Controla se existe algum produto com IPI Liquido
Local nX		:= 0				// Contador do For
Local nPosProd 	:= aScan( aHeader, { |x| x[2] == "LR_PRODUTO" } ) // Retorna a posicado do "LR_PRODUTO"

While ++nX <= Len(aCols)
	If MaFisRet( nX, "IT_VALIPI" ) > 0
		If !aCols[nX, Len(aHeader)+1] .AND. !Empty(aCols[nX, nPosProd])
			If MaFisRet( nX, "IT_VALIPI" ) > 0
				SF4->( DbSetOrder( 1 ) )
				lIpiLiq := SF4->( DbSeek( xFilial( "SF4" ) + MaFisRet( nX, "IT_TES" ) ) ) .AND. ;
									SF4->F4_TPIPI == "L"

			EndIf
		EndIf
	EndIf
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se tiver apenas 1 produto na aCols e possuir algum produto com IPI, nao exibe a tela. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lIpiLiq .AND. nX > 2

	DEFINE FONT oFntDesc  NAME "Ms Sans Serif" BOLD
	DEFINE FONT oFntDesc1 NAME "Arial" SIZE 15, 20 BOLD

	DEFINE MSDIALOG oDescWnd TITLE STR0054 FROM 10, 10 TO 130, 360 OF GetWndDEFAULT() PIXEL STYLE DS_MODALFRAME	//"Desconto"
	@ 0 , 0 BITMAP oBmp RESNAME cBitMap oF oDescWnd SIZE 200,488 NOBORDER WHEN .F. PIXEL

	@ 05, 07 SAY oDescSay1 VAR STR0106 SIZE 200, 10 PIXEL OF oDescWnd Font oFntDesc		// "Foi detectado uma alteração no desconto do Valor Total."
	@ 20, 07 SAY oDescSay2 VAR STR0107 SIZE 099, 10 PIXEL OF oDescWnd Font oFntDesc		// "Você deseja:"

	@ 30, 07 RADIO	oDescRad VAR nDescRad 3D SIZE 99, 10 PROMPT STR0108, ;	// "Manter o Valor do Desconto?"
					STR0109, STR0110 OF oDescWnd PIXEL		// "Manter a Porcentagem do Desconto?" | "Zerar o valor e a porcentagem?"

	DEFINE SBUTTON FROM 35, 135 TYPE 1 ACTION ( nOpcA := 1, IIF(FTVDVldPer(nDescRad),oDescWnd:End(),NIL) ) ENABLE PIXEL OF oDescWnd

	oDescWnd:LESCCLOSE := .F.

	ACTIVATE DIALOG oDescWnd CENTERED
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o desconto no total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 FTVDT_DscP( 2,0 )
	FTVDT_DscV( 2,0 )
	FTVDT_Total( 2, FTVDT_Subtotal(2) )
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCONSEL ºAutor ³ Vendas Cliente     º Data ³  06/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta de cheque eletrotico.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 := Indica que tipo de operacao esta sendo realizada  º±±
±±º          ³ ExpC1 := Retorna o conteudo do paramentro MV_TEFGRT        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Returna Verdadeiro ou Falso                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDCONSEL( nOpc, cTefGrt )
Local lRet := .F.								// Variavel de retorno da funcao.

If nOpc <> 2 .AND. cTefGrt <> "S" .AND. lUsaTef
	Do Case
		Case cTipTef == TEF_SEMCLIENT_DEDICADO
			LOJA010T("C")
			lRet := .T.
		Case cTipTef == TEF_COMCLIENT_DEDICADO
			LOJA012T()
			lRet := .T.
	EndCase
Else
	// "Atenção", "Para utilizar esta função, configurar o parâmetro MV_TEFGRT diferente 'S',
	// ser um usuário TEF e estar na tela de atendimento. {OK}
	If !lAutoExec
		Aviso(STR0015, STR0116, {STR0102})
	Else
		ConOut(STR0116)
	EndIF
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAtuPgtºAutor  ³ Vendas Cliente     º Data ³  16/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao da forma de pagamento                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDAtuPgt( cAlterCond,nOpc,nVlrAcrsFi )

DEFAULT nOpc 	   := 0
DEFAULT nVlrAcrsFi := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se cAlterCond não foi preenchida, a Cond.Pgto nao foi alterada, portanto nao deve ser validada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAlterCond <>  M->LQ_CONDPG .and. !empty(cAlterCond)
	FTVDVldCond(M->LQ_CONDPG,@cDescCondPg,@oDescCondPg,@oPgtos,@cAlterCond,nOpc,@nVlrAcrsFi)
EndIf

If !lAutoExec
	If lVisuSint
		oPgtosSint:Refresh()
	EndIf
	oPgtos:Refresh()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Lj7VerifVeºAutor  ³ Vendas Cliente     º Data ³  27/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se a versao esta compativel para ser utilizada    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDVerifV()
Local lRet    := .T.       // Retorno da funcao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se a versao do fonte contempla o tratamento do frete ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("FTVDxVerFret") .AND. FTVDxVerFret() >= 20060927
	If FindFunction("FTVDVerFret") .AND. FTVDVerFret() >= 20060927
		lRet  := .T.
	Else
	    lRet  := .F.
	    If !lAutoExec
			Final(STR0120) 		//Atualizar FATA701C E LOJXFUNC !!!
		Else
			ConOut("FTVDVerifV - " + STR0120)
		EndIf
	EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDVldPerºAutor  ³ Vendas Cliente     º Data ³  14/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a validacao para desconto no aCols                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDVldPer(nOpcDesc)
Local aDesc 		:= {}				// Array com as informacoes de desconto
Local lRet 			:= .F.				// Retorno da funcao
Local nValorDesc 	:= 0				// Valor de desconto

DEFAULT nOpcDesc := 1					// Opcao escolhida

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mantem o valor do desconto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nOpcDesc == 1
		nValorDesc := ( 100 * FTVDT_DscV(2) ) / FTVDT_Subtotal(2)
		aDesc := {"P",nValorDesc}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica permissao para desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTVDProfile(11, Nil, aDesc, nValorDesc, FTVDT_DscV(2))
			 FTVDT_DscP( 2, nValorDesc )
			FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
			nValorDesc	:= 0
			lRet := .T.
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mantem o percentual do desconto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nOpcDesc == 2
		nValorDesc := ( FTVDT_Subtotal(2) *  FTVDT_DscP(2) ) / 100
		aDesc := {"V",nValorDesc}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica permissao para desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTVDProfile(11, Nil, aDesc,  FTVDT_DscP(2), nValorDesc)
			FTVDT_DscV( 2, nValorDesc )
			FTVDT_Total( 2, FTVDT_Subtotal(2) - nValorDesc )
			nValorDesc	:= 0
			lRet := .T.
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o desconto no total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nOpcDesc == 3
		 FTVDT_DscP	( 2,0 )
		FTVDT_DscV	( 2,0 )
		FTVDT_Total	( 2, FTVDT_Subtotal(2) )
		lRet := .T.
EndCase

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDocSeqºAutor  ³ Vendas Clientes    º Data ³ 09/11/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificar a integridade do numero sequencial de º±±
±±º          ³notas fiscais, armazenado no MV_DOCSEQ.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDDocSeq()
Local aArea		:= GetArea()				// Armazena o posicionamento atual
Local aAlias	:= {"SD1","SD2","SD3"}		// Tabelas que utilizam controle de sequencia de documentos
Local aAreaTmp	:= {}						// Armazenamento temporario das areas utilizadas
Local cBusca	:= ""						// String para busca pelo ultimo sequencial
Local lRet		:= .T.						// Retorno da funcao
Local cMax		:= ""						// Maior documento encontrado entre as tabelas
Local cDoc		:= ""						// Maior documento encontrado para cada tabela
Local nX		:= 0						// Auxiliar de loop
Local nTamSeq	:= 0						// Tamanho do campo de controle de sequencia

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o usuario utiliza numeracao especifica, utilizando o ponto³
//³de entrada xProxNum, nao faz validacao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("XPROXNUM")
	RestArea(aArea)
	Return .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Le o tamanho dos campos de sequencial e monta a string      ³
//³com este tamanho para busca pelo ultimo sequencial utilizado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamSeq	:= TamSx3("D3_NUMSEQ")[1]
cBusca := Replicate("z",nTamSeq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Le o maior numero sequencial existente entre os documentos³
//³de entrada (SD1), saida (SD2) e movimentacao de materiais ³
//³(SD3)                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aAlias)

	DbSelectArea(aAlias[nX])
	aAreaTmp := GetArea()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordem do DocSeq nas tabelas SD1, SD2 e SD3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSetOrder(4)
	DbSeek(xFilial(aAlias[nX])+cBusca,.T.)
	DbSkip(-1)

	If &(PrefixoCPO(aAlias[nX]) + "_FILIAL") == xFilial(aAlias[nX])
		cDoc := &(PrefixoCPO(aAlias[nX]) + "_NUMSEQ")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena o maior sequencial entre as tres tabelas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cDoc > cMax
		cMax := cDoc
	EndIf

	RestArea(aAreaTmp)

Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o proximo numero a partir do MV_DOCSEQ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProx := Soma1(PadR(SuperGetMv("MV_DOCSEQ"),nTamSeq),,,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o MV_DOCSEQ esta gravado corretamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMax >= cProx
	lRet := .F.
	If !lAutoExec
		MsgStop(STR0127 + cMax + STR0128 ,"MV_DOCSEQ")	//"Problema no conteudo do parametro MV_DOCSEQ. O valor correto deveria ser: "###". A venda assistida não poderá ser executada até sua correção."
	Else
		ConOut(STR0127 + cMax + STR0128 )	//"Problema no conteudo do parametro MV_DOCSEQ. O valor correto deveria ser: "###". A venda assistida não poderá ser executada até sua correção."
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDefLeg ºAutor ³Vendas Clientes     º Data ³  24/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as cores das Legendas                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDDefLeg()
Local aCores	:= {}																			//Array com as validacoes e cores da Legenda
Local lLjPedVe	:= SuperGetMV("MV_LJPEDVE", NIL, .F.)											//Verifica se utiliza emissao de Pedidos de Venda
Local lPosPed	:= SL1->(FieldPos("L1_PEDRES")) > 0 .AND. SLQ->(FieldPos("LQ_PEDRES")) > 0	//Verifica se os campos L1_PEDRES e LQ_PEDRES estao criados

Aadd(aCores, {'!Empty(L1_DOC) .AND. !Empty(L1_SERIE) .AND. AllTrim(L1_STATUS) == "T"'																					,"BR_BRANCO"	})	//"Transação TEF desfeita"
Aadd(aCores, {'!Empty(L1_DOC) .AND. !Empty(L1_SERIE) .AND. L1_STATUS <> "D" .AND. L1_STATUS <> "F"'  																	,"BR_VERMELHO"	})	//"Vendas efetuadas"
Aadd(aCores, {'Empty(L1_DOC) .AND. Empty(L1_RESERVA) .AND. dDataBase<=L1_DTLIM .AND. L1_STATUS <> "D" .AND. IIf(SL1->(FieldPos("L1_STORC")) >0, L1_STORC <> "C", .T.)'	,"BR_VERDE"		})	//"Orçamentos em aberto"

If lLjPedVe .AND. lPosPed
	Aadd(aCores, {'Empty(L1_DOC) .AND. !Empty(L1_RESERVA) .AND. Empty(L1_DOCPED) .AND. L1_STATUS <> "D" .AND. Empty(L1_PEDRES)'											,"BR_AMARELO"	})	//"Orcamentos com reservas"
	Aadd(aCores, {'Empty(L1_DOC) .AND. !Empty(L1_RESERVA) .AND. Empty(L1_DOCPED) .AND. L1_STATUS <> "D" .AND. !Empty(L1_PEDRES)'										,"BR_LARANJA"	})	//"Orcamentos com Pedidos de Venda"
Else
	Aadd(aCores, {'Empty(L1_DOC) .AND. !Empty(L1_RESERVA) .AND. Empty(L1_DOCPED) .AND. L1_STATUS <> "D"'																,"BR_AMARELO"	})	//"Orcamentos com reservas"
EndIf

Aadd(aCores, {'Empty(L1_DOC) .AND.  Empty(L1_RESERVA) .AND. dDataBase>L1_DTLIM  .AND. L1_STATUS<>"D" .AND. IIf(SL1->(FieldPos("L1_STORC")) > 0 , L1_STORC <> "C" , .T.)',"BR_PRETO"		})	//"Orcamentos em aberto vencidos"
Aadd(aCores, {'Empty(L1_DOC) .AND. L1_TIPO=="P"       .AND. !Empty(L1_DOCPED)   .AND. L1_STATUS<>"D"'						   											,"BR_AZUL"		})	//"Pedidos encerrados"
Aadd(aCores, {'L1_STATUS="D"'																												   							,"BR_MARROM"	})	//"Devoluções pendentes"
If LjNfPafEcf(SM0->M0_CGC)
	Aadd(aCores, {'Empty(L1_DOC) .AND. SL1->(FieldPos("L1_STORC")) > 0 .AND. L1_STORC == "C"'																			,"BR_PINK" 		})	//"Orçamentos Cancelados"
Else
Aadd(aCores, {'Empty(L1_DOC) .AND. LjAnalisaLeg(6)[1] .AND. SL1->(FieldPos("L1_STORC")) > 0 .AND. L1_STORC == "C"'														,"BR_PINK" 		})	//"Orçamentos Cancelados"
EndIf

If SL1->(FieldPos("L1_NUMFRT")) > 0
	Aadd(aCores, {'L1_STATUS = "F" .AND. L1_SITUA = "FR" .AND. !Empty(L1_NUMFRT)'																						,"BR_CINZA"		})	//"Orcamnetos pagos no FrontLoja"
	Aadd(aCores, {'(!Empty(L1_DOC) .OR. !Empty(L1_DOCPED)) .AND. L1_STATUS = "F" .AND. Empty(L1_NUMFRT) .AND. !Empty(L1_NUMORIG)'										,"BR_AZUL"		})	//"Pedidos encerrados"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para inclusão de status no orçamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FTVD70LG")
   aCores:=	ExecBlock("FTVD70LG",.F.,.F.,{@acores,"2"})
Endif

Return aCores

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVD01VRegºAutor  ³Vendas CRM          º Data ³  09/22/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que verifica a existencia  de registros dependentes  º±±
±±º          ³em outras tabelas. Retorna .T. se encontrado.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Tabelas de Cliente e Vendedor                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVD01VReg(cAliasCad)

Local lRet := .T.    //variavel que recebe .T. ou .F. da funcao ExistCpo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Verifica se o registro existe.					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAliasCad == "SA1" .AND.	!Empty(M->LQ_CLIENTE + M->LQ_LOJA)
	lRet := ExistCpo(cAliasCad,M->LQ_CLIENTE + M->LQ_LOJA,	1)
ElseIf cAliasCad == "SA3" .AND.	!Empty(M->LQ_VEND)
	lRet := ExistCpo(cAliasCad,	M->LQ_VEND, 1)
ElseIf cAliasCad == "SE4" .AND.	!Empty(M->LQ_CONDPG)
	lRet := ExistCpo("SE4",M->LQ_CONDPG)
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDZraDes ºAutor  ³Vendas CRM         º Data ³  09/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Zera o desconto nos itens do aCols e recalcula os impostos  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDZraDes()

Local nX			:= 0																	// Contador do For
Local nPosDtDProp	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO"})			// Posicao do Desconto proporcional
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]// Posicao do Valor do item

// Caso seja tipocalc == 4 e localizado vai recalcular os impostos para os itens restantes
If Len(aCols) > 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o desconto no total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		 FTVDT_DscP	( 2,0 )
		FTVDT_DscV	( 2,0 )
		FTVDT_Total	( 2, FTVDT_Subtotal(2) )
	Else
	 FTVDT_DscP( 2,0 )
	FTVDT_DscV( 2,0 )
	FTVDT_Total( 2, 0 )
	FTVDT_Subtotal( 2, 0 )

	For nX := 1 To Len(aCols)
		If !aCols[nX][Len(aCols[nX])]
			If aColsDet[nX][nPosDtDProp] > 0
				MaFisAlt("IT_VALMERC",aCols[nX][nPosVlItem],nX)
				aColsDet[nX][nPosDtDProp] := 0
			EndIf
			FTVDRecalImp(nX,1)
		EndIf
	Next nX
	EndIF
EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    FTVDTimer	³ Autor ³ Vendas Cliente        ³ Data ³15/06/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que define timer ler abastecimento e atualizar 	  ´±±
±±³mbrowse da tela de orcamentos                             			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil             											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*Static Function FTVDTimer( oTimer, oMBrowse )

	Local nMil   	 := 1000                                // Valor para transformar em milesimos de segundos
	Local nSegAt 	 := SuperGetMV("MV_PCLTMP",,10)         // Segundos que a tela de orçamentos será atualizada
	Local lExecTimer := SuperGetMV("MV_PCLAPE",,.F.)        // Define se o usuario de template usura o concentrador ionics APE

	If HasTemplate("PCL") .AND. lExecTimer

		DEFINE TIMER oTimer INTERVAL nMil*nSegAt ACTION FTVDRfresh( GetObjBrow(), oTimer ) Of oMBrowse
		oTimer:Activate()

	EndIF

Return NIL*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |FTVDRfresh³ Autor ³ Vendas Cliente        ³ Data ³15/06/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que atualiza orcamentos automaticamente na tela  	  ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil             											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*Static Function FTVDRfresh( oObjBrow, oTimer )
	oTimer:Deactivate()
	oObjBrow:Refresh()
	oTimer:Activate()
Return NIL*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDConBonºAutor  ³Vendas CRM          º Data ³  30/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta a bonificacao para a venda atual                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDConBon()

Local aArea		:= GetArea()	   		 							// Armazena o posicionamento atual
Local aColsBon	:= {}					  							// aCols enviado a funcao de regra de descontos
Local aPosCpos	:= {1,2,3}											// Posicao dos campos codigo, quant. e TES no aColsBon
Local aBonus	:= {}												// Retorno da rotina de processamento de bonus

Local cCondPg	:= M->LQ_CONDPG										// Condicao de pagamento utilizada
Local cTabPreco	:= cTabPad											// Tabela de precos utilizada

Local nX		:= 0			   		 							// Auxiliar de loop
Local nPos		:= 0												// Indice de pesquisa no aColsBon
Local nPProduto	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_PRODUTO"})	// Posicao do campo Codigo
Local nPQuant	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_QUANT"})	// Posicao do campo Quantidade
Local nPTotItem	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_VLRITEM"})	// Posicao do campo Total do item
Local nPTES		:= aScan(aHeaderDet,{|x|AllTrim(x[2])=="LR_TES"})	// Posicao do campo TES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sintetiza os produtos validos em um acols simplificado para a³
//³rotina de regra de bonificacao                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aCols)
	If !aTail(aCols[nX]) .AND. !Empty(aCols[nX][nPProduto])
		If (nPos:= aScan(aColsBon,{|x|x[1] == aCols[nX][nPProduto] .AND. x[3] == aColsDet[nX][nPTES]})) == 0
			AAdd(aColsBon,{aCols[nX][nPProduto],aCols[nX][nPQuant],aColsDet[nX][nPTES],.F.})
		Else
			aColsBon[nPos][2] += aCols[nX][nPQuant]
		EndIf
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a regra de bonificacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsBon) > 0
	aBonus	:= FTVDxeRBonus(aColsBon,aPosCpos,M->LQ_CLIENTE,M->LQ_LOJA,cTabPreco,cCondPg)
EndIf

If Len(aBonus) > 0
	FTVDTelaBon(aBonus)
Else
	MsgInfo(STR0146) //"Nenhum produto será bonificado para a venda atual"
EndIf

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVD01X3VnºAutor  ³Vendas CRM          º Data ³  06/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o SX3 de acordo com o parametro MV_LJTPCOM, para     º±±
±±º          ³permitir a edicao do campo LQ_VEND ou LR_VEND               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701 4                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVD01X3Vn(cTpComiss)

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())

DbSelectArea("SX3")
DbSetOrder(2)//X3_CAMPO

DbSeek("LQ_VEND")
RecLock("SX3",.F.)
If cTpComiss == "2"
	SX3->X3_VISUAL := "V"
Else
	SX3->X3_VISUAL := "A"
EndIf
MsUnLock()

RestArea(aAreaSX3)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVLRSER    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo L2_NSERIE.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVLRSER()
	Local nPosQtd	:= aScan( aHeader, { |x| AllTrim(x[2]) == "LR_QUANT" } )

	If nPosQtd > 0 .And. !Empty(&(ReadVar()))
		If aCols[N][nPosQtd] > 1
			Alert( STR0175 ) // "A quantidade desse produto não pode ser maior que 1, pois há um número de série atrelado a ele."
			aCols[N][nPosQtd] := 1
		EndIf
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVLRENT    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo LR_FDTENTR.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVLRENT()
	Local dDataEntrega	:= CToD( "//" )
	Local lValido		:= .F.
	Local cMensagem		:= ""

	If ReadVar() == "M->LR_FDTENTR"
		dDataEntrega := &( ReadVar() )
	EndIf

	lValido := FTVDVlEnt( dDataEntrega, @cMensagem )

	If !lValido
		Alert( cMensagem )
	EndIf
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVLRMON    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo LR_FDTMONT.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVLRMON()
	Local dDataMontagem	:= CToD( "//" )
	Local lValido		:= .F.
	Local cMensagem		:= ""

	If ReadVar() == "M->LR_FDTMONT"
		dDataMontagem := &( ReadVar() )
	EndIf

	lValido := FTVDVlMon( dDataMontagem, @cMensagem )

	If !lValido
		Alert( cMensagem )
	EndIf
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVlEnt  	 ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da data de entrega.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVlEnt( dDataEntrega, cMensagem )
	Local nPosMontagem	:= aScan( aHeader, { |x| x[2] == "LR_FDTMONT" } )
	Local nPosEntrega	:= aScan( aHeader, { |x| x[2] == "LR_FDTENTR" } )
	Local dDataMontagem	:= CToD( "//" )
	Local lValido		:= .F.

	If nPosMontagem > 0
		dDataMontagem := aCols[N, nPosMontagem]
	EndIf
	If nPosEntrega > 0 .And. dDataEntrega == Nil
		dDataEntrega := aCols[N, nPosEntrega]
	ElseIf nPosEntrega == 0
		dDataEntrega := CToD( "//" )
	EndIf

	lValido := FTVDVlEntm( dDataEntrega, dDataMontagem, @cMensagem )
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVlMon   	 ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da data de montagem.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVlMon( dDataMontagem, cMensagem )
	Local nPosMontagem	:= aScan( aHeader, { |x| x[2] == "LR_FDTMONT" } )
	Local nPosEntrega	:= aScan( aHeader, { |x| x[2] == "LR_FDTENTR" } )
	Local dDataEntrega	:= CToD( "//" )
	Local lValido		:= .F.

	If nPosMontagem > 0 .And. dDataMontagem == Nil
		dDataMontagem := aCols[N, nPosMontagem]
	EndIf
	If nPosEntrega > 0
		dDataEntrega := aCols[N, nPosEntrega]
	EndIf

	lValido := FTVDVlEntm( dDataEntrega, dDataMontagem, @cMensagem )
Return lValido


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVlEntm    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do conjunto da data de entrega e montagem.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se o conjunto é válido ou não.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVlEntm( dDataEntrega, dDataMontagem, cMensagemErro )
	Local lValido	:= .T.

	If dDataEntrega != CToD( "//" ) .And. dDataMontagem != CToD( "//" )
		If !dDataEntrega <= dDataMontagem
			lValido := .F.
			cMensagemErro := STR0176 // "Data de entrega deve ser igual ou menor que a data de montagem"
		EndIf
	EndIf
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDPegMon      ºAutor³ Vendas CRM      º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pega a data de montagem padrão.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProduto: Produto utilizado para pegar a data de montagem.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Data de montagem padrão.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPegMon( cProduto )
	Local aArea			:= GetArea()
	Local nDiasMontagem	:= GetNewPar( "MV_LJDIAMO", 0 )
	Local dDataMontagem := CTOD( "//" )
	Local nCount		:= 0

	If nDiasMontagem > 0
		DbSelectArea( "SB5" )
		DbSetOrder(1)
		If DbSeek( xFilial( "SB5" ) + cProduto )
			If SB5->B5_MONTA == "1"
				dDataMontagem := dDatabase
				// Só conta de segunda a sábado
				For nCount := 1 To nDiasMontagem
					dDataMontagem += 1
					If Dow( dDataMontagem ) == 0
						dDataMontagem += 1
					EndIf
				Next
			EndIf
		EndIf
	EndIf

	RestArea( aArea )
Return dDataMontagem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDPegEnt      ºAutor³ Vendas CRM      º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pega a data de entrega padrão.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProduto: Produto utilizado para pegar a data de entrega.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Data de entrega padrão.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPegEnt( cProduto )
	Local aArea			:= GetArea()
	Local nDiasEntrega	:= GetNewPar( "MV_LJDIAEN", 0 )
	Local dDataEntrega	:= CTOD( "//" )
	Local nCount		:= 0

	If nDiasEntrega > 0
		dDataEntrega := dDatabase
		For nCount := 1 To nDiasEntrega
			dDataEntrega += 1
			If Dow( dDataEntrega ) == 0
				dDataEntrega += 1
			EndIf
		Next
	EndIf

	RestArea( aArea )
Return dDataEntrega

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDHasDtE  	 ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a alteração para a geração de OS na gravação do  º±±
±±º          ³ orçamento, está ativa.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a alteração e os campos necessários existem.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDHasDtE()
	Local aArea		:= GetArea()
	Local lHasDtEM	:= .F.

	DbSelectArea( "SX3" )
	DbSetOrder( 2 )
	lHasDtEM := DbSeek( "LR_FDTMONT" ) .And. DbSeek( "LR_FDTENTR" )

	RestArea( aArea )
Return lHasDtEM

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDEliPrdP   ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a eliminação do produto de um determinado pedido.     º±±
±±º          ³ Usado principalmente na troca, devolução ou eliminação de    º±±
±±º          ³ resíduo.                                                     º±±
±±º          ³ Se a OS não tiver mais produtos, ela é eliminada.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cPedido: Número do pedido responsável pelo item.             º±±
±±º          ³ cProduto: Código do produto a ser eliminado da OS.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDEliPrdP( cPedido, cProduto )
	Local aAreaSC5			:= SC5->(GetArea())
	Local aAreaSL2			:= SL2->(GetArea())
	Local aArea				:= GetArea()
	Local nItensRestantes	:= 0
	Local aAApagar			:= {}
	Local nCount			:= 0
	Local cOrcamento		:= ""
	Local lFTVD7057			:= ExistBlock( "FTVD7057" )	// Ponto de entrada executado pouco antes da exclusão da ordem de serviço. Inicialmente disponibilizado para que o cliente possa cancelar algum agendamento que foi feito para a OS

	// Verifica se o pedido tem orçamento no loja
	DbSelectArea( "SC5" )
	DbSetOrder( 1 )

	If DbSeek( xFilial( "SC5" ) + cPedido )
		cOrcamento := SC5->C5_ORCRES

		// Procura o orçamento pai que gerou o pedido
		DbSelectArea( "SL2" )
		DbSetOrder( 1 )

		If DbSeek( xFilial( "SL2" ) + cOrcamento )
			cOrcamento := SL2->L2_NUM
			// Acha a ordem de servico amarrada ao orçamento do loja
			DbSelectArea( "AB6" )
			DbSetOrder( 5 )

			If DbSeek( xFilial( "AB6" ) + cOrcamento )
				// Para cada ordem de servico existente
				While	xFilial( "AB6" )	== AB6->AB6_FILIAL .And.;
						cOrcamento			== AB6->AB6_NUMLOJ

					nItensRestantes	:= 0
					aAApagar		:= {}

					// Pega os itens que devem ser apagados
					DbSelectArea( "AB7" )
					DbSetOrder( 1 )

					If DbSeek( xFilial( "AB7") + AB6->AB6_NUMOS )
						While	xFilial( "AB7" )	== AB7->AB7_FILIAL	.And.;
								AB6->AB6_NUMOS		== AB7->AB7_NUMOS
							If AB7->AB7_CODPRO == cProduto
								aAdd( aAApagar, AB7->(Recno()) )
							Else
								nItensRestantes += 1
							EndIf
							AB7->(DBSkip())
						End
					EndIf

					// Apaga os itens que devem ser apagados
					If Len( aAApagar ) > 0
						For nCount := 1 To Len( aAApagar )
							AB7->( DbGoTo( aAApagar[nCount] ) )
							RecLock( "AB7", .F. )
							AB7->(DbDelete())
							AB7->(MsUnLock())
						Next
					EndIf

					// Se acabar os itens do ab7, apaga o cabeçalho da OS também
					If nItensRestantes == 0
						If lFTVD7057
							ExecBlock( "FTVD7057", .F., .F., { AB6->AB6_NUMOS } )
						EndIf
						RecLock( "AB6", .F. )
						AB6->(DbDelete())
						AB6->(MsUnLock())
					EndIf
					AB6->(DbSkip())
				End
			EndIf
		EndIf
	EndIf

	RestArea( aAreaSC5 )
	RestArea( aAreaSL2 )
	RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDConPro  ºAutor  ³Vendas CRM          º Data ³  20/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta produtos pela Categoria de Produtos              	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nOpcao: 1 - Pesquisa de produtos na Categoria de Produtos.   º±±
±±º          ³ 		   2 - Pesquisa de produtos Equivalentes.  			    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDConPro(nOpcao, aCpoGDa)
Local aArea		 := GetArea()
Local oCategoria := LJCProdEquiv():New()
Local aRet       := {}
Local nCont      := 1
Local nPosItem	 := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]	    	// Posicao do Codigo do item
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao da codigo do produto
Local naCols     := Len(aCols)
Local nTamaRet   := 0
Local aTmpCols   := Array( 1, Len(aHeader) + 1 )
Local nTamItem   := TamSx3("LR_ITEM")[1]
Local nTamProd   := TamSx3("L2_PRODUTO")[1]
Local oEntProd   := Nil
Local oProduto   := Nil
Local cBkReadVar := ReadVar()																		// Backup da variavel __ReadVar

FTVDHeader("SLR", aCpoGDa, @aTmpCols)
aTmpCols[1][ aScan( aHeader, {|x| IsHeadRec( x[2] ) } ) ]   := 0
aTmpCols[1][ aScan( aHeader, {|x| IsHeadAlias( x[2] ) } ) ] := "SL2"
aTmpCols[1][Len(aHeader) + 1 ] := .F.

If nOpcao == 1
	oCategoria:ConsultaCat()
Else
	If !Empty(aCols[n][nPosProd])
		oEntProd := LJCEntProduto():New()
		oEntProd:DadosSet("B1_COD", aCols[n][nPosProd])
		oProduto := oEntProd:Consultar(1)

		oCategoria:TelaResult( aCols[n][nPosProd], oProduto:Elements(1):DadosGet("B1_GRUPO") )
	EndIf
EndIf

aRet 	:= oCategoria:aRetProd
nTamaRet:= Len(aRet)

For nCont := 1 To nTamaRet
	If nPosProd > 0
		If !Empty(aCols[naCols][nPosProd])
			AADD( aCols, aClone(aTmpCols[1]) )
			naCols := Len(aCols)
		EndIf

	    n := naCols
		aCols[naCols][nPosItem] := STRZERO(naCols, nTamItem)
		M->LR_ITEM		        := aCols[naCols][nPosItem]
		aCols[naCols][nPosProd]	:= PADR(aRet[nCont], nTamProd)
		M->LR_PRODUTO	        := aCols[naCols][nPosProd]
		__ReadVar               := "M->LR_PRODUTO"
		FTVDProd(.F.)
		FTVDLinOk()

	EndIf
Next nCont

__ReadVar := cBkReadVar
RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX3  ºAutor  ³Vendas CRM          º Data ³  20/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz ajustes no dicionário de dados.			              	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 																º±±
±±º          ³ 		   													    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()

Local aArea := SX3->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastra validacao para o campo LR_LOCALIZ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DbSeek( "LR_LOCALIZ" ) .And. Empty(Trim( SX3->X3_VALID ))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'FTVDSALDOBF()'
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastra validacao para o campo LR_QUANT, LR_VRUNIT e LR_PRODUTO para Venda direta ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DbSeek( "LR_QUANT" ) .And. !("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'IIF(IsInCallStack("FATA701"),FTVDVlItem( 1 ),Lj7VlItem( 1 ))'
	MsUnlock()
EndIf

If DbSeek( "LR_VRUNIT" ) .And. !("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'IIF(IsInCallStack("FATA701"),FTVDVlItem( 2 ),Lj7VlItem( 2 ))'
	MsUnlock()
EndIf

If DbSeek( "LR_DESC" ) .And. !("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'Positivo() .AND. IIF(IsInCallStack("FATA701"),FTVDVlItem( 3 ),Lj7VlItem( 3 ))'
	MsUnlock()
EndIf

If DbSeek( "LR_VALDESC" ) .And. !("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'Positivo() .AND. IIF(IsInCallStack("FATA701"),FTVDVlItem( 4 ),Lj7VlItem( 4 ))'
	MsUnlock()
EndIf

If DbSeek( "LR_TES" ) .And. !("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'NaoVazio() .AND. Existcpo("SF4") .AND. M->LR_TES>"500" .AND. IIF(nModulo <> 5, LJ7ALTCF(),FTVDALTCF() .AND. FTVDVlItem())'
	MsUnlock()
EndIf

If DbSeek( "LR_PRODUTO" ) .And. !("FTVDProd" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'IIF(IsInCallStack("FATA701"),FTVDProd(.T.),Lj7Prod(.T.)) .AND. LjInfoKit()'
	MsUnlock()
EndIf

//Altera o uso para todos os modulos dos campos L2_RESERVA e L2_LOJARES quando está ativa a integração com Gestão de Concessionarias
If (SuperGetMV("MV_VEICULO",,"N")) == "S"
	If DbSeek( "L2_RESERVA" )
		If Substr(FirstBitOff(Bin2Str(SX3->X3_USADO)),12,1) == "x"
			RecLock("SX3")
			Replace SX3->X3_USADO With Str2Bin(FirstBitOn(Stuff(Space(100),100,1,"x")))
			MsUnlock()
		EndIf
	EndIf

	If DbSeek( "L2_LOJARES" )
		If Substr(FirstBitOff(Bin2Str(SX3->X3_USADO)),12,1) == "x"
			RecLock("SX3")
			Replace SX3->X3_USADO With Str2Bin(FirstBitOn(Stuff(Space(100),100,1,"x")))
			MsUnlock()
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDAltPrc    ³ Autor ³Vendas CRM            ³ Data ³18.12.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Venda Programada                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cL1Num - Num Orcamento                                         ³±±
±±³          ³aPrc   - aSL4 - Parcelas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. - sucesso                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function FTVDAltPrc(cL1Num,aPrc)
Local _aCab			:=	{}												//Array do Cabeçalho do Orçamento
Local _aItem		:=	{}												//Array dos Itens do Orçamento
Local aDadosItem    :=  {}                                              //Dados do Item montado no loop
Local aCamposSL1    :=  {}                                              //Campos de SL1 para montar array pro execauto
Local aCamposSL2    :=  {}	                                            //Campos de SL1 para montar array pro execauto
Local nI
Local cFilRes		:= ""												// Filial reserva(abastecedora)
Local nDiasRes		:= 0												// Dias de reserva
Local lRet			:= .F.

Default cL1Num	:= ""
Default aPrc	:= {}

Private lMsHelpAuto := .T.												// Variavel de controle interno do ExecAuto
Private lMsErroAuto := .F.												// Variavel que informa a ocorrência de erros no ExecAuto
Private INCLUI := .T.													// Variavel necessária para o ExecAuto identificar que se trata de uma inclusão
Private ALTERA := .F.													// Variavel necessária para o ExecAuto identificar que se trata de uma inclusão

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SL1")
While !Eof() .AND. SX3->X3_ARQUIVO == "SL1"
	If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
		If SX3->X3_CONTEXT != "V"
			Aadd(aCamposSL1,Alltrim(SX3->X3_CAMPO))
		EndIf
	EndIf
	SX3->(DbSkip())
End

aCamposSL2 :=   {"L2_NUM"	 ,"L2_PRODUTO",	"L2_QUANT"	,"L2_UM",;
				 "L2_DESC"	 ,"L2_VALDESC",	"L2_DOC"	,"L2_SERIE",;
				 "L2_PDV"	 ,"L2_TABELA",	"L2_DESCPRO","L2_FILIAL",;
				 "L2_VRUNIT" , "L2_VEND"}

//Monta cabeçalho do orçamento (SLQ)
DbSelectArea("SL1")
DbSetOrder(1)
If !MsSeek(XFilial("SL1")+cL1Num)
	Aviso( STR0019, STR0248+cL1Num, {STR0028} ) // "Atenção" ### "Numero de Orcamento nao encontrado" ### "Ok"
Else
	For nI := 1 To Len(aCamposSL1)
		Aadd(_aCab,{"LQ_"+Substr(aCamposSL1[nI],4) , &("SL1->"+aCamposSL1[nI]) , NIL} )
	Next nI
	//Monta item do orçamento (SLR)
	DbSelectArea("SL2")
	DbSetOrder(1)
	If !MsSeek(XFilial("SL2")+cL1Num)
		Aviso( STR0019, STR0248+" SL2 "+cL1Num, {STR0028} ) // "Atenção" ### "Numero de Orcamento nao Encontrado" ### "Ok"
	Else
		While !Eof() .AND. SL2->L2_NUM == cL1Num
			aDadosItem    :=  {}
			For nI := 1 To Len(aCamposSL2)
				Aadd(aDadosItem,{"LR_"+Substr(aCamposSL2[nI],4) , &("SL2->"+aCamposSL2[nI]) , NIL} )
			Next nI
			Aadd(aDadosItem,{"LR_ENTREGA" , "2" , NIL} )	// Seta para nao validar reserva pois apenas sera gravada a parcela.
			Aadd(_aItem,aDadosItem)
			DbSkip()
		End

		SetFunName("FATA701")
		MSExecAuto({|a,b,c,d,e,f,g,h| FATA701(a,b,c,d,e,f,g,h)},.F.,6,"","",{},_aCab,_aItem	,aPrc)

		If lMsErroAuto
			lRet := .F.
			MostraErro()
			DisarmTransaction()
			// Libera sequencial
			RollBackSx8()
		Else
			lRet := .T.
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDVProg     ³ Autor ³Vendas CRM            ³ Data ³18.12.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Venda Programada                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cL2Num - Num Orcamento                                         ³±±
±±³          ³cL2Item - Item de SL2                                          ³±±
±±³          ³cL2Prod - Codigo Produto Padrao SL2                            ³±±
±±³          ³cB2Prod - Codigo Produto Final SB2                             ³±±
±±³          ³cB2Local - Local de SB2 do produto final                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function FTVDVProg(cL2Num,cL2Item,cL2Prod,cB2Prod,cB2Local)

Local aArea     := GetArea()
Local aAreaSL1              //Area SL1 do registro cL2Num
Local aAreaSL2              //Area SL2 do registro cL2Num
Local cLocalGen             //Armazem do Produto Genérico
Local cL1NumRes
Local cPedRes
Local lRet 		 := .T.

Default cL2Num	 := ""
Default cL2Item	 := ""
Default cL2Prod  := ""
Default cB2Prod  := ""
Default cB2Local := ""

DbSelectArea("SL1")
DbSetOrder(1)
If !MsSeek(XFilial("SL1")+cL2Num)
	Aviso( STR0019, STR0248+cL2Num, {STR0028} ) // "Atenção" ### "Numero de Orçamento não encontrado " ### "Ok"
	lRet := .F.
EndIf

If lRet .AND. (Empty(SL1->L1_ORCRES) .OR. Empty(SL1->L1_PEDRES))
	Aviso( STR0019, STR0249, {STR0028} ) // "Atenção" ### "O Orçamento informado deverá ser o orçamento criado na finalização da venda. O Orçamento que possui pedido de venda." ### "Ok"
	lRet := .F.
EndIf

cL1NumRes := SL1->L1_ORCRES
cPedRes   := SL1->L1_PEDRES
aAreaSL1 := GetArea()

DbSelectArea("SL1")
DbSetOrder(1)
If lRet .AND. !MsSeek(XFilial("SL1")+cL1NumRes)
	Aviso( STR0019, STR0248+cL1NumRes, {STR0028} ) // "Atenção" ### "" ### "Ok"
	lRet := .F.
EndIf

If lRet .AND. (SuperGetMV("MV_VEICULO",,"N") <> "S" .OR. SL1->(FieldPos("L1_ORIGEM")) == 0 .OR. SL1->L1_ORIGEM <> "V")
	Aviso( STR0019, STR0250, {STR0028} ) // "Atenção" ### "Integração de Gestão de Concessionárias Desativada. O Registro SL1 a ser alterado deverá ter sido criado por MsExecAuto do FATA701 através do módulo de gestão de concessionárias." ### "Ok"
	lRet := .F.
EndIf

DbSelectArea("SL2")
DbSetOrder(1)
If lRet .AND. !MsSeek(XFilial("SL2")+cL2Num+cL2Item+cL2Prod)
	Aviso( STR0019, STR0251, {STR0028} ) // "Atenção" ### ""Numero de Orçamento não encontrado em SL2"" ### "Ok"
	lRet := .F.
EndIf

aAreaSL2 := GetArea()

DbSelectArea("SL2")
DbSetOrder(1)
If lRet .AND. !MsSeek(XFilial("SL2")+cL1NumRes+cL2Item+cL2Prod)
	Aviso( STR0019, STR0251, {STR0028} ) // "Atenção" ### ""Numero de Orçamento não encontrado em SL2"" ### "Ok"
	lRet := .F.
EndIf

cLocalGen := SL2->L2_LOCAL //Armazem do Produto Generico

DbSelectArea("SB1")
DbSetOrder(1)
If lRet .AND. !MsSeek(XFilial("SB1")+cB2Prod)
	Aviso( STR0019, STR0252, {STR0028} ) // "Atenção" ### "O Produto Final e o Local Informado não foram encontrados em SB1." ### "Ok"
	lRet := .F.
EndIf

DbSelectArea("SB2")
DbSetOrder(1)
If lRet .AND. !MsSeek(XFilial("SB2")+cB2Prod+cB2Local)
	Aviso( STR0019, STR0253, {STR0028} ) // "Atenção" ### "O Produto Final e o Local Informado não foram encontrados em SB2." ### "Ok"
	lRet := .F.
EndIf

If lRet .AND. SaldoSb2() <= 0
	Aviso( STR0019, STR0254, {STR0028} ) // "Atenção" ### "O Produto Final e o Local Informado não possuem saldo em estoque." ### "Ok"
	lRet := .F.
EndIf

DbSelectArea("SC5")
DbSetOrder(1)
If lRet .AND. !MsSeek(XFilial("SC5")+cPedRes)
	Aviso( STR0019, STR0255, {STR0028} ) // "Atenção" ### "O Pedido de Venda do Orçamento não foi encontrado." ### "Ok"
	lRet := .F.
EndIf

DbSelectArea("SC6")
DbSetOrder(1)
If lRet .AND. (!MsSeek(XFilial("SC6")+cPedRes+cL2Item+cL2Prod) .OR. SC6->C6_LOCAL <> SL2->L2_LOCAL)
	Aviso( STR0019, STR0256, {STR0028} ) // "Atenção" ### "Item do Orçamento Informado para Venda Progresso não encontrado." ### "Ok"
	lRet := .F.
EndIf

DbSelectArea("SC9")
DbSetOrder(2)
If lRet .AND. (!MsSeek(XFilial("SC9")+SL1->L1_CLIENTE+SL1->L1_LOJA+cPedRes+cL2Item) .OR. SC9->C9_PRODUTO <> cL2Prod .OR. SC9->C9_LOCAL <> SL2->L2_LOCAL)
	Aviso( STR0019, STR0256, {STR0028} ) // "Atenção" ### "Item do Orçamento Informado para Venda Progresso não encontrado." ### "Ok"
	lRet := .F.
EndIf

If lRet
	Begin Transaction
		RecLock("SL2",.F.)
		REPLACE SL2->L2_PRODUTO WITH cB2Prod
		REPLACE SL2->L2_DESCRI  WITH SB1->B1_DESC
		REPLACE SL2->L2_LOCAL   WITH cB2Local
		MsUnlock("SL2")
		RestArea(aAreaSL2)
		RecLock("SL2",.F.)
		REPLACE SL2->L2_PRODUTO WITH cB2Prod
		REPLACE SL2->L2_DESCRI  WITH SB1->B1_DESC
		REPLACE SL2->L2_LOCAL   WITH cB2Local
		MsUnlock("SL2")
		RecLock("SC6",.F.)
		REPLACE SC6->C6_PRODUTO WITH cB2Prod
		REPLACE SC6->C6_DESCRI  WITH SB1->B1_DESC
		REPLACE SC6->C6_LOCAL   WITH cB2Local
		MsUnlock("SC6")
		RecLock("SC9",.F.)
		REPLACE SC9->C9_PRODUTO WITH cB2Prod
		REPLACE SC9->C9_LOCAL   WITH cB2Local
		MsUnlock("SC9")
		RecLock("SB2",.F.)
		REPLACE SB2->B2_QPEDVEN WITH SB2->B2_QPEDVEN+SL2->L2_QUANT
		MsUnlock("SB2")
		DbSelectArea("SB2")
		DbSetOrder(1)
		If !MsSeek(XFilial("SB2")+cL2Prod+cLocalGen)
			Aviso( STR0019, STR0257, {STR0028} ) // "Atenção" ### "Armazem original do Produto generico nao encontrado." ### "Ok"
			DisarmTransaction()
			EndTran()
			lRet := .F.
		EndIf
		RecLock("SB2",.F.)
		REPLACE SB2->B2_QPEDVEN WITH SB2->B2_QPEDVEN-SL2->L2_QUANT
		MsUnlock("SB2")
	End Transaction
	MsUnlockAll()
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaHelp    ³ Autor ³Vendas CRM            ³ Data ³26.01.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta os helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaHelp()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

aHelpPor :=	{"Venda não pode ser finalizada devido","orçamento já estar vencido."}
aHelpSpa :=	{"Venda não pode ser finalizada devido","orçamento já estar vencido."}
aHelpEng :=	{"Venda não pode ser finalizada devido","orçamento já estar vencido."}
PutHelp("PDTVENCIDO",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor :=	{"Selecione um orçamento válido."}
aHelpSpa :=	{"Selecione um orçamento válido."}
aHelpEng := {"Selecione um orçamento válido."}
PutHelp("SDTVENCIDO",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

aHelpPor :=	{"Ocorreu um erro ao recuperar a série","do pedido, verificar o parâmetro da","série: MV_LOJAPED. O pedido não será","gravado."}
aHelpSpa :=	{"Ocorreu um erro ao recuperar a série","do pedido, verificar o parâmetro da","série: MV_LOJAPED. O pedido não será","gravado."}
aHelpEng :=	{"Ocorreu um erro ao recuperar a série","do pedido, verificar o parâmetro da","série: MV_LOJAPED. O pedido não será","gravado."}
PutHelp("PSERIEPEDIDO",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"A série informada no parâmetro deverá","existir na Tabela 01 do SX5. Informe o","Administrador do Sistema sobre este erro."}
aHelpSpa :=	{"A série informada no parâmetro deverá","existir na Tabela 01 do SX5. Informe o","Administrador do Sistema sobre este erro."}
aHelpEng := {"A série informada no parâmetro deverá","existir na Tabela 01 do SX5. Informe o","Administrador do Sistema sobre este erro."}
PutHelp("SSERIEPEDIDO",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

aHelpPor :=	{"Esta numeração está denegada,inutilizada","ou cancelada na Sefaz e não poderá"," ser reutilizada"}
aHelpSpa := {"Esta numeração está denegada,inutilizada","ou cancelada na Sefaz e não poderá"," ser reutilizada"}
aHelpEng := {"Esta numeração está denegada,inutilizada","ou cancelada na Sefaz e não poderá"," ser reutilizada"}
PutHelp("PLJ030NOTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Informar numeração maior."}
aHelpSpa :=	{"Informar numeração maior."}
aHelpEng :=	{"Informar numeração maior."}
PutHelp("SLJ030NOTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

aHelpPor :=	{"Esta numeração está denegada,inutilizada","ou cancelada na Sefaz e não poderá"," ser reutilizada"}
aHelpSpa := {"Esta numeração está denegada,inutilizada","ou cancelada na Sefaz e não poderá"," ser reutilizada"}
aHelpEng := {"Esta numeração está denegada,inutilizada","ou cancelada na Sefaz e não poderá"," ser reutilizada"}
PutHelp("PLJ040NOTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor :=	{"Será utilizado o próximo númeo ","disponível."}
aHelpSpa :=	{"Será utilizado o próximo númeo ","disponível."}
aHelpEng :=	{"Será utilizado o próximo númeo ","disponível."}
PutHelp("SLJ040NOTA",aHelpPor,aHelpEng,aHelpSpa,.T.)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MyFATA701  	  ºAutor  ³Vendas Clientes º Data ³  03/02/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua o teste do ExecAuto do Venda Direta (FATA701).    	º±±
±±º          ³ A chamada desta função deverá ser adicionada ao menu do Vendaº±±
±±º          ³ Assistida para ser testado.									º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nenhum.                        								º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MyFATA701

Local _aCab			:=	{}												//Array do Cabeçalho do Orçamento
Local _aItem		:=	{}												//Array dos Itens do Orçamento
Local _aParcela		:=	{}												//Array das Parcelas do Orçamento
Local _nPercDesc	:=	0												//Percentual do Desconto
Local cFilRes		:= ""												// Filial reserva(abastecedora)
Local nDiasRes		:= 0												// Dias de reserva

Private lMsHelpAuto := .T.												// Variavel de controle interno do ExecAuto
Private lMsErroAuto := .F.												// Variavel que informa a ocorrência de erros no ExecAuto
Private INCLUI := .T.													// Variavel necessária para o ExecAuto identificar que se trata de uma inclusão
Private ALTERA := .F.													// Variavel necessária para o ExecAuto identificar que se trata de uma inclusão

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Abertura do ambiente                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ConOut(Repl("-",80))
ConOut(PadC("Teste Prepare Env",80))
//PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" USER 'CAIXA' PASSWORD '123' MODULO "FAT" // TABLES "SX6" "AB1","AB2","SA1","AA3","AAG"
PREPARE ENVIRONMENT EMPRESA '99' FILIAL '01' USER "caixa" PASSWORD '123' TABLES "SX6" MODULO "FAT"
Conout(cEmpAnt+"-"+cFilAnt)

//Monta cabeçalho do orçamento (SLQ)
_aCab:= {    	{"LQ_VEND"		,"000001"         ,NIL},;
                {"LQ_COMIS"             ,0        ,NIL},;
                {"LQ_CLIENTE"		,"02    "     ,NIL},;
                {"LQ_LOJA"		,"02"             ,NIL},;
                {"LQ_TIPOCLI"		,"F"          ,NIL},;
                {"LQ_VLRTOT"		, 216          ,NIL},;
                {"LQ_DESCONT"		, 0           ,NIL},;
                {"LQ_VLRLIQ"		, 216          ,NIL},;
                {"LQ_NROPCLI"		,"         "  ,NIL},;
                {"LQ_DTLIM"		,dDatabase ,NIL},;
                {"LQ_DOC"		,"003012   "      ,NIL},;
                {"LQ_SERIE"		,"01 "            ,NIL},;
                {"LQ_PDV"		,"0001      "     ,NIL},;
                {"LQ_EMISNF"		,dDatabase   ,NIL},;
                {"LQ_VALBRUT"		, 216          ,NIL},;
                {"LQ_VALMERC"		, 216          ,NIL},;
                {"LQ_TIPO"		    ,"V"          ,NIL},;
                {"LQ_DESCNF"		, 0           ,NIL},;
                {"LQ_OPERADO"		,"C02"        ,NIL},;
                {"LQ_DINHEIR"		, 216          ,NIL},;
                {"LQ_ENTRADA"		, 216          ,NIL},;
                {"LQ_PARCELA"		, 1           ,NIL},;
                {"LQ_CONDPG"		,"001"        ,NIL},;
                {"LQ_FORMPG"		,"R$"         ,NIL},;
                {"LQ_EMISSAO"		,dDatabase   ,NIL},;
                {"LQ_NUMCFIS"		,"003011   "  ,NIL},;
                {"LQ_IMPRIME"		,"1S        " ,NIL},;
                {"LQ_VLRDEBI"		, 0           ,NIL},;
                {"LQ_HORA"		,""               ,NIL},;
                {"LQ_NUMMOV"		,"1 "         ,NIL},;
                {"AUTRESERVA"       ,"000001"     ,NIL}}


aAdd(_aItem,{	{"LR_PRODUTO",   "01             ",NIL},;
				{"LR_QUANT"  ,    1               ,NIL},;
				{"LR_UM"     ,   "CX"             ,NIL},;
				{"LR_DESC"   ,    0               ,NIL},;
				{"LR_VALDESC",    0               ,NIL},;
				{"LR_DOC"    ,   "003011   "      ,NIL},;
				{"LR_SERIE"  ,   "01 "            ,NIL},;
				{"LR_PDV"    ,   "0001      "     ,NIL},;
				{"LR_TABELA" ,   "1"              ,NIL},;
				{"LR_DESCPRO",    0               ,NIL},;
				{"LR_FILIAL" ,   "01"             ,NIL},;
				{"LR_VRUNIT" ,   216              ,NIL},;
				{"LR_ENTREGA",   "3"              ,NIL},;
				{"LR_TES"	   ,   "532"              ,NIL},;
				{"LR_VEND"   ,   "000001"         ,NIL} })


//Monta o cabeçalho do orçamento (aPagtos)
aAdd(_aParcela,{{"L4_DATA"		,dDatabase		         ,NIL},;
				{"L4_VALOR"		,216	                 ,NIL},;
				{"L4_FORMA"		, "R$             "		 ,NIL},;
				{"L4_ADMINIS"	, "                    " ,NIL},;
				{"L4_FORMAID"   , " "			         ,NIL},;
				{"L4_MOEDA"		,  0					 ,NIL}})

SetFunName("FATA701")
MSExecAuto({|a,b,c,d,e,f,g,h| FATA701(a,b,c,d,e,f,g,h)},.F.,3,"","",{},_aCab,_aItem	,_aParcela)

If lMsErroAuto
	Alert("Erro no ExecAuto")
	MostraErro()
	DisarmTransaction()
	// Libera sequencial
	RollBackSx8()

Else
	Alert("Sucesso na execução do ExecAuto")
EndIf

Return

User Function FTVDVProg()
	Local cL2Num   := "000012"
	Local cL2Item
	Local cL2Prod
	Local cB2Prod
	Local cB2Local
	Local lRet
	ConOut(PadC("Prepare Environment",80))
	PREPARE ENVIRONMENT EMPRESA '99' FILIAL '01' USER "caixa" PASSWORD '123' MODULO "FAT"
	Conout(cEmpAnt+"-"+cFilAnt)

	cL2Item  := Pad("01",TamSX3("L2_ITEM")[1])
	cL2Prod  := Pad("01",TamSX3("L2_PRODUTO")[1])
	cB2Prod  := Pad("02",TamSX3("L2_PRODUTO")[1])
	cB2Local := Pad("02",TamSX3("L2_LOCAL")[1])
	lRet := FTVDVProg(cL2Num,cL2Item,cL2Prod,cB2Prod,cB2Local)
Return

User Function FTVDAltPrc()
	Local aPrc    := {}
	Local cNumSL1 := "000009"

//Monta o cabeçalho do orçamento (aPagtos)
aAdd(aPrc,{{"L4_NUM"		,cNumSL1		         ,NIL},;
				{"L4_DATA"		,Date()		         ,NIL},;
				{"L4_VALOR"		,100                     ,NIL},;
				{"L4_FORMA"		, "CC             "		 ,NIL},;
				{"L4_ADMINIS"	, "                    " ,NIL},;
				{"L4_FORMAID"   , " "			         ,NIL},;
				{"L4_MOEDA"		,  0					 ,NIL}})
aAdd(aPrc,{{"L4_NUM"		,cNumSL1		         ,NIL},;
				{"L4_DATA"		,Date()+30	         ,NIL},;
				{"L4_VALOR"		,116                     ,NIL},;
				{"L4_FORMA"		, "R$             "		 ,NIL},;
				{"L4_ADMINIS"	, "                    " ,NIL},;
				{"L4_FORMAID"   , " "			         ,NIL},;
				{"L4_MOEDA"		,  0					 ,NIL}})

	ConOut(PadC("Prepare Environment",80))
	PREPARE ENVIRONMENT EMPRESA '99' FILIAL '01' USER "caixa" PASSWORD '123' MODULO "FAT"
	Conout(cEmpAnt+"-"+cFilAnt)

	FTVDAltPrc(cNumSL1,aPrc)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3Ver12  ºAutor  ³Vendas CRM      º Data ³  19/03/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Na migração da versão 11.5 para 11.8 os campos de frete nao  º±±
±±º          ³ eram apresentados no módulo de sigafat nem era marcados como º±±
±±º          ³ usuado.	                            							º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nenhum.                        								º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX3Ver12()

Local aArea    := GetArea()

DbSelectArea("SX3")
dbSetOrder(2)
If SX3->( MsSeek( "LQ_TRANSP" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_FRETE" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_BAIRROC" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_CEPC" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_MUNC" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_ENDENT" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_BAIRROE" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_MUNE" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_CEPE" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_ESTE" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_VOLUME" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_ESPECIE" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_MARCA" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_NUMERO" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_PLIQUI" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_PBRUTO" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_TPFRET" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_PLACA" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_UFPLACA" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_SEGURO" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_DESPESA" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_ENDCOB" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

If SX3->( MsSeek( "LQ_ESTC" ) ) .AND. SX3->X3_USADO <> X3_CAMPOS_USADOS
	RecLock("SX3",.F.)
	SX3->X3_USADO := X3_CAMPOS_USADOS
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cadastra validacao para o campo LR_DESC e LR_VALDESC para Venda Assistida ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DbSeek( "LR_DESC" ) .And. ("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'LjNDesGE() .AND. Positivo() .AND. Lj7VlItem( 3 )'
	MsUnlock()
EndIf

If DbSeek( "LR_VALDESC" ) .And. ("FTVDVLITEM" $ AllTrim(UPPER( SX3->X3_VALID )))
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'LjNDesGE() .AND. Positivo() .AND. Lj7VlItem( 4 )'
	MsUnlock()
EndIf

RestArea(aArea)

Return
