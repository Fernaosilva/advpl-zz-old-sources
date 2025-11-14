#INCLUDE "FINA191.CH"
#Include "PROTHEUS.CH "

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Fina191  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 11.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cadastrar cheques recebidos                          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±     
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fina191(nPosArotina)
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)
Local aIndexSEF := {}			//Variavel Para Filtro
Local cFiltro   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa 	  ³
//³ ----------- Elementos contidos por dimensao ------------	  ³
//³ 1. Nome a aparecer no cabecalho 									  ³
//³ 2. Nome da Rotina associada											  ³
//³ 3. Usado pela rotina													  ³
//³ 4. Tipo de Transa‡„o a ser efetuada								  ³
//³	 1 -Pesquisa e Posiciona em um Banco de Dados				  ³
//³	 2 -Simplesmente Mostra os Campos								  ³
//³	 3 -Inclui registros no Bancos de Dados						  ³
//³	 4 -Altera o registro corrente									  ³
//³	 5 -Exclui um registro cadastrado								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina		:= MenuDef()       					
Private aFlagCTB	:= {}
Private lUsaFlag	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)

// Realiza ajustes necessarios no dicionario de dados
AjustaSIX()

// Controla saldo na compensacao do cheque
cCadastro := STR0006 //"Cadastro de cheques recebidos"

If GetMv("MV_SLDBXCR") == "C"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega funcao Pergunte												  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey (VK_F12,{|a,b| Pergunte("FIN191",.T.)})
	Pergunte("FIN191",.F.)
Endif	

// Ponto de entrada para manipilar aRotina
If ExistBlock( "FA191ROT" )
	aRotinaTmp := ExecBlock( "FA191ROT", .F., .F., { aRotina } )
	If ValType( aRotinaTmp ) == "A"
		aRotina := aClone( aRotinaTmp )
	EndIf
EndIf

cCompCab  := "F191CompGrv" // Complemento de gravacao
aACho  := {	"EF_BANCO", "EF_AGENCIA", "EF_CONTA", "EF_NUM", "EF_VALOR", "EF_VALORBX",;
				"EF_EMITENT","EF_DATA","EF_VENCTO","EF_ALINEA1","EF_DTALIN1",;
				"EF_ALINEA2","EF_DTALIN2","EF_DTREPRE","EF_CLIENTE", "EF_LOJACLI",;
				"EF_TEL", "EF_RG","EF_PREFIXO","EF_TITULO","EF_PARCELA","EF_TIPO",;
				"EF_CPFCNPJ","EF_HIST"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nPosArotina := 0
If nPosArotina > 0 // Sera executada uma opcao diretamento de aRotina, sem passar pela mBrowse		
	dbSelectArea("SEF")
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPosArotina,2 ] + "(a,b,c,d,e) }" )
	Eval( bBlock, Alias(), (Alias())->(Recno()),nPosArotina)
Else                                          
	#IFDEF TOP
		If !lPanelFin
			dbSelectArea("SEF")
			SEF->( dbSetOrder( 6 ) )
			SEF->( MsSeek( xFilial( "SEF" ) + "R" ) )
		EndIf
		cFiltro := "EF_FILIAL = '" + xFilial("SEF") + "' AND EF_CART = 'R'"
		mBrowse(6,1,22,75,"SEF",,,,,,Fa191Leg("SEF"),,,,,,,,cFiltro)
	#ELSE
		dbSelectArea("SEF")
		cFiltro := "EF_FILIAL == '" + xFilial("SEF") + "' .And. EF_CART == 'R'"
		bFiltraBrw 	:= { || FilBrowse( "SEF", @aIndexSEF, @cFiltro, .F. ) }
		Eval( bFiltraBrw )
		SEF->(dbSetOrder(6))
		SEF->(dbGoTop())
		mBrowse(6,1,22,75,"SEF",,,,,,Fa191Leg("SEF"))
		EndFilBrw( "SEF", aIndexSEF )
	#ENDIF
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSetOrder(1)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³F191CompGr³ Autor ³ Claudio D. de Souza   ³ Data ³ 26/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para complementar a gravacao dos dados pela enchoice³±±
±±³          ³ na rotina de cadastro de cheques recebidos.             	  ³±±
±±³          ³ Neste momento o registro esta travado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION F191CompGrv
SEF->EF_CART := "R"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NaoExistCh³ Autor ³ Claudio D. de Souza   ³ Data ³ 29/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se nao existe um cheque para o mesmo titulo com   ³±±
±±³          ³ mesmo numero de banco+agencia+conta+cheque para evitar  	  ³±±
±±³          ³ duplicidade no SEF (Utilizada na validacao do campo no SX3)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. Nao existe Cheque, .F. Caso contrario                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION NaoExistCh
Local lRet := .T.
Local aArea  := GetArea()
Local nSaldo := 0
lRet := ExistChav("SEF",If(M->EF_TIPO$MVRECANT," ","R")+;
									M->EF_BANCO+M->EF_AGENCIA+M->EF_CONTA+M->EF_NUM+;
									M->EF_PREFIXO+M->EF_TITULO+M->EF_PARCELA+M->EF_TIPO,6)

// Se nao existe o cheque, pesquisa o titulo e o cliente para sugerir os dados
// como codigo do cliente, loja do cliente, emitente e CNPJ para o cheque
If lRet 
	If !Empty(M->EF_TITULO) .And. !Empty(M->EF_TIPO)
		lRet := ExistCpo("SE1",M->EF_PREFIXO+M->EF_TITULO+M->EF_PARCELA+M->EF_TIPO,1)
		If lRet
      		nSaldo := Posicione("SE1",1,xFilial("SE1")+M->EF_PREFIXO+M->EF_TITULO+M->EF_PARCELA+M->EF_TIPO,"E1_SALDO")
      		If nSaldo == 0 //Título já está baixado
				Help(" ",1,"F191TITBX")	      		
				lRet := .F.
       		EndIf	
		EndIf
	Endif
	If lRet 
		If !Empty(M->EF_TITULO) .And. !Empty(M->EF_TIPO)
			DBSelectArea("SE1")
			SE1->(DBSetOrder(1))
			If MsSeek(xFilial("SE1")+M->EF_PREFIXO+M->EF_TITULO+M->EF_PARCELA+M->EF_TIPO)
				DBSelectArea("SA1")
				DBSetOrder(1)
				If MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
					M->EF_CLIENTE	:= SE1->E1_CLIENTE
					M->EF_LOJACLI	:= SE1->E1_LOJA
					DbSelectArea("SA1")
					If (Empty(M->EF_EMITENTE) .Or. Empty(M->EF_CPFCNPJ))
						If MsSeek(xFilial("SA1")+M->EF_CLIENTE+M->EF_LOJACLI)
							If Empty(M->EF_EMITENTE)
								M->EF_EMITENTE	:= SA1->A1_NOME
							EndIf
							If Empty(M->EF_CPFCNPJ)
								M->EF_CPFCNPJ	:= SA1->A1_CGC
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf	
	EndIf	
EndIf
DBSelectArea(aArea)
Return lRet	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³F191Prep  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 05/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara a chamada da AdmModelo                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F191Prep(cAlias,nReg,nOpc)
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)
Local lF191AltCh := ExistBlock( "F191ALTCH" )

PRIVATE aCols		:= {}
PRIVATE aHeader		:= {}
PRIVATE lUsaBes		:= If(lPanelFin, .F., .T.)

If nOpc == 3 // Habilita o botao para leitura de CMC7 apenas na inclusao
	If GetMv("MV_CMC7FIN") == "S" .And. !IsPlugin()
		OpenCMC7()
		aButBar := {{'COLINC',{||	F070Cmc7(,.F.,	@M->EF_BANCO,@M->EF_AGENCIA,@M->EF_CONTA,;
																@M->EF_NUM,@M->EF_VALOR,0,@M->EF_EMITENT,;
																@M->EF_DATA,@M->EF_VENCTO,@M->EF_CPFCNPJ,;
																@M->EF_TEL,@M->EF_HIST)},STR0007,STR0035}} //"Ler cheques" //"CMC7"
	Endif
Endif
If nOpc == 5	//O cheque nao podera ser excluido, se o titulo vinculado a ele ja estiver baixado
	dbSelectArea("SE1")
	dbSetOrder(1)
	If MsSeek(xFilial("SE1")+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO)
		If SE1->E1_VALOR != SE1->E1_SALDO .and. F191BxCh()
			Help(" ",1,"EXCHEQUE",,STR0036+CRLF+STR0037,1,0)	//"Este cheque não pode ser excluído, pois "###"está vinculado a um título que já foi baixado."
			Return .F.
		EndIf
	EndIf
EndIf


If nOpc ==4 // O cheque não poderá ser alterado caso já esteja compensado
	If !Empty(SEF->EF_DTCOMP)
		IW_MSGBOX(STR0011 + DTOC(SEF->EF_DTCOMP), STR0010, "STOP") //"Este cheque já foi compensado em "###"Atenção"
		Return .F.
    Endif
    IF lF191AltCh
		IF !(ExecBlock( "F191ALTCH", .F., .F.))
	  		Return .F.
		EndIf
	EndIf
Endif


cTudoOk := "FA191TudoOk"
If AdmModelo(cAlias,nReg,nOpc) == 1
	If nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 5
		If Empty(SEF->EF_ORIGEM)
			Reclock("SEF",.F.)
			SEF->EF_ORIGEM := "FINA191"		
			MsUnlock()
		EndIf
		If ExistBlock("FA191GRV")
			ExecBlock("FA191GRV",.F.,.F.)
		Endif
	Endif	
Endif	
If GetMv("MV_CMC7FIN") == "S" .And. !IsPlugin()
   CMC7Fec(nHdlCMC7,GetMv("MV_CMC7PRT"))
EndIF
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F191Comp	  ³ Autor ³ Claudio D. de Souza ³ Data ³ 06.11.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permite a compensacao de um cheque recebido					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F191Comp
Local cBanco
Local cAgencia
Local cConta
Local dDtComp   := dDataBase
Local oDlg
LOCAL oBold
Local cBancoCh
Local cAgenciaCh
Local cContaCh
Local cNumCh
Local nOpcA
Local aArea		 := GetArea()
Local aAreaSef	 := SEF->(GetArea())
Local aAreaSE5	 := SE5->(GetArea())
Local cPadrao 	 := "559"
Local lPadrao 	 := VerPadrao(cPadrao)
Local nTotal 	 := 0
Local nHdlPrv	 := 0
Local cArquivo
Local lF191VldCmp := ExistBlock("F191VLDCMP")
Local lRet := .T.
Local lF191AltBco := ExistBLock("F191ALTBCO")
Local aAltBco	:=	{}
Local nReg := 0
Local lF191REGCMP := ExistBlock("F191REGCMP")
Local lContin := .T.
PRIVATE cLoteFin  := Space(4)
PRIVATE cLote
LoteCont( "FIN" )

Do Case
Case SEF->EF_CART != "R"
	IW_MSGBOX(STR0009, STR0010, "STOP") //"Este cheque não pertence ao contas a receber, nao pode ser compensado"###"Atenção"
Case !Empty(SEF->EF_DTCOMP)
	IW_MSGBOX(STR0011 + DTOC(SEF->EF_DTCOMP), STR0010, "STOP") //"Este cheque já foi compensado em "###"Atenção"
Case !Empty(SEF->EF_DTALIN2)
	IW_MSGBOX(STR0012 + DTOC(SEF->EF_DTALIN2), STR0010, "STOP") //"Este cheque já foi devolvido pela segunda vez em "###"Atenção"
Case !F191VldCh(1)
	IW_MSGBOX(STR0041, STR0010, "STOP")//"Já existe(m) cheque(s) compensado(s) vinculado(s) a esse título!"###"Atenção"
Case !F191VldCh(2)
	IW_MSGBOX(STR0042, STR0010, "STOP")//"Valor do cheque a ser compensado é suprerior ao saldo em aberto do título!"###"Atenção"	
OtherWise
	SE1->(DbSetOrder(1))
	SE1->(MsSeek(xFilial("SE1")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)))
	
	If Empty(SE1->E1_BAIXA) .And. !SE1->E1_TIPO $ MVRECANT
		IW_MSGBOX(STR0026+Chr(13)+Chr(10)+STR0027,STR0010, "STOP") //"O titulo referente a este cheque não foi baixado ainda."###"Não é permitida a compensação sem que o titulo tenha sido baixado"
	Else
		// Busca o banco onde o cheque foi depositado
		SE5->(DbSetOrder(7))
		SE5->(MsSeek(xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE)))
		While SE5->(!Eof()) .And.;				
				SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR) == ;
				xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE)
			// Encontrou o registro referente ao CHEQUE.		
			If SE5->E5_LOJA == SEF->EF_LOJACLI .And.;      
				!(SE5->E5_TIPODOC $ ("CH/ES")) .And.;
				SE5->E5_SITUACA == " "  .And.;
				Alltrim(SE5->E5_SEQ) == Alltrim(SEF->EF_SEQUENC)
				Exit
			Else
				SE5->(DbSkip())
			Endif		
		End
		If !(SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR) == xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE))
			SE5->(dbSkip( -1 ))
		Endif
		cBanco  	:= SE5->E5_BANCO
		cAgencia	:= SE5->E5_AGENCIA
		cConta	:= SE5->E5_CONTA  
	   
		If lF191AltBco
			aAltBco :=  ExecBlock("F191ALTBCO",.f.,.f.,{cBanco,cAgencia,cConta})
				cBanco := aAltBco[1][1]
				cAgencia := aAltBco[1][2]
				cConta := aAltBco[1][3]
		EndIf

		
		DEFINE MSDIALOG oDlg FROM 0,0 TO 160,334 TITLE STR0013 Of oMainWnd PIXEL //"Confirmação da compens. de cheque recebido"
		DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
		@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 35,155 NOBORDER WHEN .F. PIXEL
		@ 11 ,35  TO 13 ,400 LABEL '' OF oDlg PIXEL
		@ 3  ,37  SAY STR0014 Of oDlg PIXEL FONT oBold //"Compensação de cheque"
		@ 19,050 SAY STR0015   	OF oDlg PIXEL  //"Banco"
		@ 19,120 MSGET cBanco 	OF oDlg PIXEL  WHEN EMPTY(cBanco)
		@ 30,050 SAY STR0016	OF oDlg PIXEL     //"Agencia"
		@ 30,120 MSGET cAgencia	OF oDlg PIXEL  WHEN EMPTY(cAgencia)
		@ 41,050 SAY STR0017		OF oDlg PIXEL  //"Conta"
		@ 41,120 MSGET cConta	OF oDlg SIZE 35,9 PIXEL WHEN EMPTY(cConta)
		@ 52,050 SAY STR0018 OF oDlg PIXEL //"Data de Compensação"
		@ 52,120 MSGET dDtComp	OF oDlg PIXEL
		
		DEFINE SBUTTON FROM 70,52 TYPE 1 ENABLE OF oDlg ACTION (nOpcA := 1, oDlg:End())
		DEFINE SBUTTON FROM 70,90 TYPE 2 ENABLE OF oDlg ACTION (nOpcA := 0, oDlg:End())
		ACTIVATE MSDIALOG oDlg CENTERED
		
		Begin Transaction
			IF nOpcA == 1 .and. lF191VldCmp
			lRet :=ExecBlock("F191VLDCMP",.F.,.F.)
   	EndIf
      		
	   	If nOpcA == 1 .and. lRet
			SA6->(DbSetOrder(1))
			
			If !SA6->(MsSeek(xFilial("SA6")+cBanco+cAgencia+cConta))
				lContin := MsgYesNo(STR0049) //"O banco informado não existe, deseja continuar?"	
			EndIf
			
			If lContin						   
		     	If lPadrao .And. MV_PAR01 == 1 // Existe o LP e contabiliza on-line
					nHdlPrv := HeadProva( 	cLote,;
											"FINA191",;
											Substr(cUsuario,7,6),;
											@cArquivo)
				Endif	
							
				SEF->(DbSetOrder(1))
				// Compensa todos os cheques de mesmo numero,pois um mesmo cheque
				// pode ter sido utilizado no pagto de varios titulos.
				SEF->(MsSeek(xFilial("SEF")+SEF->(EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM)))
				cBancoCh		:= SEF->EF_BANCO
				cAgenciaCh	:= SEF->EF_AGENCIA
				cContaCh		:= SEF->EF_CONTA
				cNumCh		:= SEF->EF_NUM
				VALOR			:= 0	
				
				nReg := SEF->(Recno())						
				
				While SEF->(!Eof()) .And.;
					SEF->(EF_FILIAL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM) == ;
					xFilial("SEF")+cBancoCh+cAgenciaCh+cContaCh+cNumCh
							
					SE1->(MsSeek(xFilial("SE1")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)))
					cSequencia := FinSeqSe5(SEF->EF_PREFIXO, SEF->EF_TITULO, SEF->EF_PARCELA, SEF->EF_TIPO)
					cHistMov:= STR0019 + SEF->(EF_BANCO+"/"+EF_AGENCIA+"/"+EF_NUM) //"Ch comp - bco/ag/ch "
						
					// Gera movimento de CH	se o cheque já não tiver sido feito pelo RA	  		
				  	If !("RA" $ SE1->E1_TIPO) .and. FunName() <> "FINA460" //CONFORME COMENTARIO NO fina460 (liquidacao), quando este campo = "S", nao podera mais gerar movimento bancario.
				  		Fa070GrvSe5(cBanco,cAgencia,cConta,dDtComp,SEF->EF_VALORBX,.F.,.F.,"CH",cHistMov,;
										cLoteFin,"NOR",0,cSequencia,SpbinUse(),"3",dDtcomp,"",;
										"",0,0,0,0,0,0,{})				
							// Atualiza saldo bancario
							AtuSalBco(cBanco,cAgencia,cConta,dDtComp,SEF->EF_VALORBX,"+")					
					Endif
														
					SA1->(MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
					
					If SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG
						AtuSalDup("+",SEF->EF_VALORBX,1,SE1->E1_TIPO,,SE1->E1_EMISSAO)
					Else
						AtuSalDup("-",SEF->EF_VALORBX,1,SE1->E1_TIPO,,SE1->E1_EMISSAO)
					Endif	
										
					RecLock("SEF",.F.)
					SEF->EF_DTCOMP := dDtComp
						
					If lPadrao .And. MV_PAR01 == 1 // Existe o LP e contabiliza on-line
						If lUsaFlag  // Armaadmin	zena em aFlagCTB para atualizar no modulo Contabil
							aAdd( aFlagCTB, {"EF_LA", "S", "SEF", SEF->( Recno() ), 0, 0, 0} )
						Else
							SEF->EF_LA := "S"
						EndIf
		
						nTotal += DetProva( nHdlPrv,;
							                    cPadrao,;
							                    "FINA191",;
							                    cLote,;
							                    /*nLinha*/,;
							                    /*lExecuta*/,;
							                    /*cCriterio*/,;
							                    /*lRateio*/,;
							                    /*cChaveBusca*/,;
							                    /*aCT5*/,;
							                    /*lPosiciona*/,;
							                    @aFlagCTB,;
							                    /*aTabRecOri*/,;
							                    /*aDadosProva*/ )
					Endif	
					SEF->(DbSkip())
				End
				
				SEF->(dbGoBottom())
				SEF->(DbSkip())
				
				If lF191REGCMP
					ExecBlock("F191REGCMP",.F.,.F., nReg)
				EndIf
								
				VALOR := nTotal
				
				If nTotal > 0 .And. MV_PAR01 == 1 // Existe o LP e contabiliza on-line
					// Contabiliza o total de compensacoes
					nTotal += DetProva( nHdlPrv,;
						                    cPadrao,;
						                    "FINA191",;
						                    cLote,;
						                    /*nLinha*/,;
						                    /*lExecuta*/,;
						                    /*cCriterio*/,;
						                    /*lRateio*/,;
						                    /*cChaveBusca*/,;
						                    /*aCT5*/,;
						                    /*lPosiciona*/,;
						                    @aFlagCTB,;
						                    /*aTabRecOri*/,;
						                    /*aDadosProva*/ )
		
						RodaProva(  nHdlPrv,;
									nTotal)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Envia para Lan‡amento Cont bil ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cA100Incl( cArquivo,;
						           nHdlPrv,;
						           3,;
						           cLote,;
						           mv_par02==1,;
						           mv_par03==1,;
						           /*cOnLine*/,;
						           /*dData*/,;
						           /*dReproc*/,;
						           @aFlagCTB,;
						           /*aDadosProva*/,;
						           /*aDiario*/ )
						aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
				Endif	
	
				SEF->(RestArea(aAreaSef))
			EndIf
		Endif				
	End Transaction
		
	SE5->(RestArea(aAreaSe5))
Endif	
EndCase	
RestArea(aArea)
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F191EsComp  ³ Autor ³ Claudio D. de Souza ³ Data ³ 24.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permite o estorno da compensacao de um cheque recebido	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F191EsComp
Local cBanco
Local cAgencia
Local cConta
Local dDtComp   := dDataBase
Local oDlg
LOCAL oBold
Local cBancoCh
Local cAgenciaCh
Local cContaCh
Local cNumCh
Local nOpcA
Local aArea		 := GetArea()
Local aAreaSef	 := SEF->(GetArea())
Local aAreaSE5	 := SE5->(GetArea())
Local cPadrao 	 := "583"
Local lPadrao 	 := VerPadrao(cPadrao)
Local nTotal 	 := 0
Local nHdlPrv	 := 0
Local cArquivo
Local nTamSeq    := TamSX3("E5_SEQ")[1]
Local cSequencia := Replicate("0",nTamSeq)
Local aAreaSE1 := SE1->(GetArea())
Local lF191AltEst := ExistBlock("F191ALTEST")
Local lCtbLizou  := .F. //Verifica se cheque foi contabilizado na compensacao
Local lF191ESCHQ := ExistBlock("F191ESCHQ") 
Local lF191EstC  := ExistBlock("F191EstC")
Local lRet := .T.
Local nEstCompChq := 0


PRIVATE cLoteFin  := Space(4)
PRIVATE cLote

If lF191EstC
	// ponto de entrada para validar se permite usuario acessar a opcao de estorno de compensacao
	lRet := ExecBlock("F191EstC",.f.,.f.)
	If !lRet
		Return 
	EndIf
EndIf

LoteCont( "FIN" )

If Empty(SEF->EF_DTCOMP)
	IW_MSGBOX(STR0028+Chr(13)+Chr(10)+STR0033,STR0010, STR0029) //"Cheque não compensado. Somente é permitido o estorno   "###"STOP" //"de compensação de cheques já compensados                         "
Else  
     
    SE5->(DbSetOrder(2))
	IF SE5->(dbseek(xFilial("SE5")+ "CH"+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)))   
	   While SE5->(!Eof()) .And.; 
	   	SE5->(E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO) == xFilial("SE5")+ "CH"+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)
		cBanco  	:= SE5->E5_BANCO
		cAgencia	:= SE5->E5_AGENCIA
		cConta	    := SE5->E5_CONTA 
		SE5->(DbSkip())
	   Enddo 
	Endif	

	// Busca o banco onde o cheque foi depositado
	SE5->(DbSetOrder(7))
	SE5->(MsSeek(xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE)))
	While SE5->(!Eof()) .And.;
			SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR) == ;
			xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE)						
		// Encontrou o registro referente ao CHEQUE.		
		If SE5->E5_TIPODOC == "BA" .and. SE5->E5_SITUACA == " "  .And. Alltrim(SE5->E5_SEQ) == Alltrim(SEF->EF_SEQUENC)
			Exit
		Else
			SE5->(DbSkip())
		Endif
		
		DbSelectArea("SE1")
		SE1->(MsSeek(xFilial("SE1")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE)))		
		 IF SE1->E1_SITUACA == "7" .AND. GETMV("MV_VLTRANS")== 2
		  	Alert(STR0043)
		 Return
		 EndIF	 	
		MsUnlock()
		RestArea(aAreaSE1)
		
		
	EndDo
	If !(SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR) == xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE))
		SE5->(dbSkip( -1 ))
	Endif  
	
	If lF191AltEst
		aAltBco :=  ExecBlock("F191ALTEST",.f.,.f.,{cBanco,cAgencia,cConta})
		cBanco := aAltBco[1][1]
		cAgencia := aAltBco[1][2]
		cConta := aAltBco[1][3]
	EndIf
	
	DEFINE MSDIALOG oDlg FROM 0,0 TO 160,334 TITLE STR0030 Of oMainWnd PIXEL //"Confirmação da estorno de compensação"
	DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 35,155 NOBORDER WHEN .F. PIXEL
	@ 11 ,35  TO 13 ,400 LABEL '' OF oDlg PIXEL
	@ 3  ,37  SAY STR0031 Of oDlg PIXEL FONT oBold //"Estorno de Compensação"
	@ 19,050 SAY STR0015   	OF oDlg PIXEL  //"Banco"
	@ 19,120 MSGET cBanco 	WHEN .F. OF oDlg PIXEL 
	@ 30,050 SAY STR0016	OF oDlg PIXEL //"Agencia"
	@ 30,120 MSGET cAgencia	WHEN .F. OF oDlg PIXEL
	@ 41,050 SAY STR0017		OF oDlg PIXEL //"Conta"
	@ 41,120 MSGET cConta	WHEN .F. OF oDlg SIZE 35,9 PIXEL
	@ 52,050 SAY STR0018 OF oDlg PIXEL //"Data de Compensação"
	@ 52,120 MSGET dDtComp	WHEN .F. OF oDlg PIXEL
	
	DEFINE SBUTTON FROM 70,52 TYPE 1 ENABLE OF oDlg ACTION (nOpcA := 1, oDlg:End())
	DEFINE SBUTTON FROM 70,90 TYPE 2 ENABLE OF oDlg ACTION (nOpcA := 0, oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED
	
	Begin Transaction

	If nOpcA == 1
		SEF->(DbSetOrder(1))
		// Estorna Compensa todos os cheques de mesmo numero,pois um mesmo cheque
		// pode ter sido utilizado no pagto de varios titulos.
		SEF->(MsSeek(xFilial("SEF")+SEF->(EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM)))
		cBancoCh		:= SEF->EF_BANCO
		cAgenciaCh	:= SEF->EF_AGENCIA
		cContaCh		:= SEF->EF_CONTA
		cNumCh		:= SEF->EF_NUM
		lCtblizou := IIF(SEF->EF_LA != "S", .F.,.T.)
		
		If lPadrao .And. lCtblizou // Existe o LP e contabilizou na compensacao
			nHdlPrv := HeadProva( 	cLote,;
									"FINA191",;
									Substr(cUsuario,7,6),;
									@cArquivo)
		Endif	
		
		VALOR			:= 0		
		
		While SEF->(!Eof()) .And.;
				SEF->(EF_FILIAL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM) == ;
				xFilial("SEF")+cBancoCh+cAgenciaCh+cContaCh+cNumCh
				
			SE1->(MsSeek(xFilial("SE1")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)))
			SE5->(dbSetOrder(2))
			SE5->(MsSeek(xFilial("SE5") + "CH" +SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO) )
			
			nEstCompChq := SEF->(Recno())	

			//****************************************
			// Localiza ultima sequencia para gerar  *
			//  estorno da cmpensacao do cheque      *
			//****************************************				
			While !SE5->(Eof())								.And. ;
				SE5->E5_FILIAL  == xFilial("SE5")	.And. ;
				SE5->E5_TIPODOC == "CH"       	 	.And. ;
				SE5->E5_PREFIXO == SEF->EF_PREFIXO 	.And. ;
				SE5->E5_NUMERO  == SEF->EF_TITULO	.And. ;
				SE5->E5_PARCELA == SEF->EF_PARCELA	.And. ;
				SE5->E5_TIPO	 == SEF->EF_TIPO
				
				If PadL(AllTrim(cSequencia),nTamSeq,"0") < PadL(AllTrim(SE5->E5_SEQ),nTamSeq,"0")
					cSequencia := SE5->E5_SEQ
				Endif
				
				SE5->(dbSkip())
			EndDo
			
			cHistMov:= STR0032 + SEF->(EF_BANCO+"/"+EF_AGENCIA+"/"+EF_NUM)  //"Est comp - bco/ag/ch "
			// Gera movimento de estorno
	  		Fa070GrvSe5(cBanco,cAgencia,cConta,dDtComp,SEF->EF_VALORBX,.F.,.F.,"ES",cHistMov,;
							cLoteFin,"NOR",0,cSequencia,SpbinUse(),"3",dDataBase,"",;
							"",0,0,0,0,0,0,{},"P")
			
			// Estorna Saldo bancario							
			AtuSalBco(cBanco,cAgencia,cConta,dDtComp,SEF->EF_VALORBX,"-")
			SA1->(MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
			
			If SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG
				AtuSalDup("-",SEF->EF_VALORBX,1,SE1->E1_TIPO,,SE1->E1_EMISSAO)
			Else
				AtuSalDup("+",SEF->EF_VALORBX,1,SE1->E1_TIPO,,SE1->E1_EMISSAO)
			Endif	
			
			//Passa o recno do registro posicionado na SEF após estorno da compensação de cheque.
			If lF191ESCHQ
				ExecBlock("F191ESCHQ",.F.,.F., nEstCompChq)
			EndIf
			
			RecLock("SEF",.F.)
			SEF->EF_DTCOMP := Ctod("")
			If lPadrao .And. lCtblizou// Existe o LP e contabilizou na compensacao
				// Limpa flag de contabilizacao para permitir contabilizar novamente em uma nova compensacao
				If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
					aAdd( aFlagCTB, {"EF_LA", " ", "SEF", SEF->( Recno() ), 0, 0, 0} )
				Else
					SEF->EF_LA := " "
				EndIf

				nTotal += DetProva( nHdlPrv,;
				                    cPadrao,;
				                    "FINA191",;
				                    cLote,;
				                    /*nLinha*/,;
				                    /*lExecuta*/,;
				                    /*cCriterio*/,;
				                    /*lRateio*/,;
				                    /*cChaveBusca*/,;
				                    /*aCT5*/,;
				                    /*lPosiciona*/,;
				                    @aFlagCTB,;
				                    /*aTabRecOri*/,;
				                    /*aDadosProva*/ )
			Endif	
			SEF->(DbSkip())
		End
		
		SEF->(dbGoBottom())
		SEF->(DbSkip())
		VALOR := nTotal
		
		If nTotal > 0 .And. lPadrao .And. lCtblizou// Existe o LP e contabilizou na compensacao
			// Contabiliza o total de compensacoes
			nTotal += DetProva( nHdlPrv,;
			                    cPadrao,;
			                    "FINA191",;
			                    cLote,;
			                    /*nLinha*/,;
			                    /*lExecuta*/,;
			                    /*cCriterio*/,;
			                    /*lRateio*/,;
			                    /*cChaveBusca*/,;
			                    /*aCT5*/,;
			                    /*lPosiciona*/,;
			                    @aFlagCTB,;
			                    /*aTabRecOri*/,;
			                    /*aDadosProva*/ )

			RodaProva(  nHdlPrv,;
						nTotal)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lan‡amento Cont bil ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cA100Incl( cArquivo,;
			           nHdlPrv,;
			           3,;
			           cLote,;
			           mv_par02==1,;
			           mv_par03==1,;
			           /*cOnLine*/,;
			           /*dData*/,;
			           /*dReproc*/,;
			           @aFlagCTB,;
			           /*aDadosProva*/,;
			           /*aDiario*/ )
			aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
		Endif	

		SEF->(RestArea(aAreaSef))
	Endif
	
	End Transaction
	
	SE5->(RestArea(aAreaSe5))
Endif	
RestArea(aArea)
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa191Leg    ³ Autor ³ Claudio D. de Souza ³ Data ³ 14.11.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa191Leg( cAlias, nReg )

Local aLegenda := { 	{"BR_VERDE", STR0022 },; //"Cheque não devolvido"
							{"BR_AMARELO", STR0023 },; //"Cheque com uma devolucao"
							{"BR_PRETO", STR0024 },; //"Cheque com duas devoluções"
							{"BR_VERMELHO", STR0025 } } //"Cheque compensado"
Local uRetorno := .T.
Local uRetBkp
Local aLegBkp 
If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { '!Empty(EF_DTCOMP)'	, aLegenda[4][1] } )
	Aadd(uRetorno, { ' Empty(EF_ALINEA1) .and.  Empty(EF_ALINEA2)'	, aLegenda[1][1] } )
	Aadd(uRetorno, { '!Empty(EF_ALINEA1) .and.  Empty(EF_ALINEA2)'	, aLegenda[2][1] } )
	Aadd(uRetorno, { '!Empty(EF_ALINEA1) .and. !Empty(EF_ALINEA2)'	, aLegenda[3][1] } )
	
	If ExistBlock("F191uRetor")
		uRetBkp := uRetorno
		uRetorno := ExecBlock("F191uRetor",.F.,.F.,uRetorno)
		If ValType(uRetorno) <> "A"
			uRetorno := uRetBkp
		Endif
	Endif
Else
	If ExistBlock("F191aLegen")
		aLegBkp := aLegenda
		aLegenda := ExecBlock("F191aLegen", .F., .F., aLegenda)
		If ValType(aLegenda) <> "A"
			aLegenda := aLegBkp
		Endif
	Endif
	BrwLegenda(cCadastro, STR0020,aLegenda) //"Legenda"
Endif

Return uRetorno

Static Function MenuDef()
Local aRotina := {}    
#IFDEF TOP
	AAdd( aRotina, {STR0001, "AxPesqui", 0, 1,,.F.}) //"Pesquisar"
#ELSE
	AAdd( aRotina, {STR0001, "PesqBrw", 0, 1,,.F.}) //"Pesquisar"
#ENDIF
AAdd( aRotina, {STR0002, "F191Prep", 0, 2}) //"Visualizar"
AAdd( aRotina, {STR0003, "F191Prep", 0, 3}) //"Incluir"
AAdd( aRotina, {STR0004, "F191Prep", 0, 4}) //"Alterar"
AAdd( aRotina, {STR0005, "F191Prep", 0, 5})  //"Excluir"
If GetMv("MV_SLDBXCR") == "C"
	Aadd(aRotina, {STR0008,"F191Comp", 0, 5} ) //"Compensar"
	Aadd(aRotina, {STR0034,"F191EsComp", 0, 5} ) //"Est. Comp."
Endif	
Aadd(aRotina,{STR0020,"Fa191Leg", 0, 6, ,.F.}) //"Legenda"

Return(aRotina)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FA191TudoOk ³ Autor ³  Marcio Menon       ³ Data ³ 15.08.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a validação do valor referente a baixa.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FA191TudoOk()

Local lRet := .T.

If (M->EF_VALORBX == 0 .Or. M->EF_VALORBX > M->EF_VALOR)
	HELP(' ',1,"F191VLRBX",,	STR0038+Chr(13)+Chr(10)+;			//"Favor informar um valor referente a"
										STR0039+Chr(13)+Chr(10)+;			//"baixa. Este valor tem que ser maior que"
										STR0040,1,0)							//"zero e menor ou igual ao valor nominal."
	lRet := .F.
EndIf

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinA191T   ³ Autor ³ Marcelo Celi Marques ³ Data ³ 04.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada semi-automatica utilizado pelo gestor financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA191                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinA191T(aParam)
	cRotinaExec := "FINA191"	
	ReCreateBrow("SEF",FinWindow)      		
	FinA191(aParam[1])
	ReCreateBrow("SEF",FinWindow)      	
	dbSelectArea("SEF")
	
	INCLUI := .F.
	ALTERA := .F.
	
Return .T.	



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSIX º Autor ³ Gustavo Henrique  º Data ³  13/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza ajustes no dicionario de dados se necessario       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cheques Recebidos	                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSIX()

Local aArea		:= GetArea()
Local aAreaSIX	:= SIX->(GetArea())
Local nX		:= 0        
Local aSIXF3	:= {;
					{"SEF", "1", "SA6"},;			   						// Banco + Agencia + Conta + Cheque
					{"SEF", "2", "SA6"},;									// Banco + Agencia + Conta + DT Emis. Cheque
					{"SEF", "3", "XXX+XXX+XXX+05"},;						// Prefixo + Num. Titulo + Parcela + Tipo Titulo + Cheque + Sequencia
					{"SEF", "4", "XXX+SA6"},;								// Cheque + Banco + Agencia + Conta		
					{"SEF", "5", "XXX+XXX+XXX+SA6"},;						// Cheque Liber + DT Emis.Cheq + Cheque + Banco + Agencia + Conta
					{"SEF", "6", "XXX+SA6+XXX+XXX+XXX+XXX+XXX+XXX+05"},;	// Carteira + Banco + Agencia + Conta + Cheque + Prefixo + Num. Titulo + Parcela + Tipo
					{"SEF", "7", "XXX+XXX+XXX+XXX+05+SA6"} }				// Carteira + Prefixo + Num. Titulo + Parcela + Tipo Titulo + Banco + Agencia + Conta + Num. Titulo
					
Local aHelpEng := aHelpSpa := aHelpPor := {}
Local aSoluEng := aSoluSpa := aSoluPor := {}

SIX->( dbSetOrder( 1 ) )

For nX := 1 To Len( aSIXF3 )
	SIX->( MsSeek( aSIXF3[nX,1] + aSIXF3[nX,2] ) )
	If Empty( SIX->F3 )
		RecLock("SIX",.F.) 
		SIX->F3 := aSIXF3[nX,3]
		SIX->( MsUnlock() )
	EndIf	
Next nX

SIX->( RestArea( aAreaSIX ) )

RestArea( aArea )

aHelpPor := {STR0044,STR0045}
aHelpEng := aHelpSpa := aHelpPor
      
aSoluPor := {STR0046,STR0047}
aSoluEng := aSoluSpa := aSoluPor

PutHelp("PF191TITBX", aHelpPor, aHelpEng, aHelpSpa, .T.)
PutHelp("SF191TITBX", aSoluPor, aSoluEng, aSoluSpa, .T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ F191BxCh º Autor ³ Adrianne Furtado   º Data ³  10/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se há baixa para esse cheque onde está posicionadoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cheques Recebidos	                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F191BxCh()
Local lRet := .F.
Local aAreaSE5 := SE5->(GetArea())
Local lBxComp := GetMv("MV_SLDBXCR") == "C"

dbSelectArea("SE5")
SE5->(dbSetOrder(7))      
SE5->(MsSeek(xFilial("SE5")+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO))
While SE5->(!Eof()) .And.;
		SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO) ==;
		xFilial("SE5")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)
	If IIf(lBxComp, SE5->E5_TIPODOC == "BA",.T.) .and. SE5->E5_SITUACA <> "C" .and. Alltrim(SE5->E5_SEQ) == Alltrim(SEF->EF_SEQUENC)
		If SEF->(FieldPos("EF_USADOBX")) == 0 .or. SEF->EF_USADOBX == "S"    //pode verificar amarração E5_SEQ x EF_SEQUENC
			lRet := .T.
		Endif	
	EndIf
	
	SE5->(DbSkip())
EndDo
                                 
RestArea(aAreaSE5)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ F191ChEstº Autor ³ Adrianne Furtado   º Data ³  10/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se o registro de cheque do SE5 está estornado     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cheques Recebidos	                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F191ChEst(cSeqE5Ch)
Local lRet := .F.
Local aAreaSE5 := SE5->(GetArea())

dbSelectArea("SE5")
SE5->(dbSetOrder(2))      
//SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_CLIENTE)
SE5->(MsSeek(xFilial("SE5")+"ES"+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO))
While SE5->(!Eof()) .And.;
		SE5->(E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO) ==;
		xFilial("SE5")+"ES"+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) .and. !lRet
		
	If SE5->E5_SEQ == cSeqE5Ch       
		lRet := .T.
	EndIf
	
	SE5->(DbSkip())
EndDo	
                                 
RestArea(aAreaSE5)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F191VldCh ºAutor  ³ Pedro Pereira Lima º Data ³  20/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o cheque que está sendo compensado não tem       º±±
±±º          ³ amarração com um título que já tem cheque amarrado e que   º±±
±±º          ³ sofreu compensação anteriormente.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA19 - F191Comp                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F191VldCh(nVld)
Local aArea    := GetArea()
Local aAreaSEF := SEF->(GetArea())
Local aAreaSE5 := SE5->(GetArea())
Local aAreaSE1 := SE1->(GetArea())
Local lRet     := .T.         
Local nTotCh   := 0                                                                                                                                           
Local lTemChCmp:= .F. 
Local cChequePos :=""

//Verifico se o titulo amarrado a este cheque foi baixado completamente
dbSelectArea("SE1")
SE1->(dbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
If SE1->(dbSeek(xFilial("SE1")+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO)))
	If nVld == 1
		//Titulo baixado completamente 
		If SE1->E1_SALDO == 0  
			cChequePos := SEF->EF_NUM
			//Verifico se esse título possui amarracao com um ou mais cheques
			dbSelectArea("SEF")
			SEF->(dbSetOrder(3))//EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM+EF_SEQUENC
			If SEF->(dbSeek(xFilial("SEF")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
				//Se encontrou o cheque(s), verifico se o(s) mesmo(s) foi(foram) compensado(s)
				While !SEF->(Eof()) .And. SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) == xFilial("SEF")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
				    
					If cChequePos == SEF->EF_NUM
						If !lTemChCmp
							lTemChCmp := !Empty(SEF->EF_DTCOMP)
						EndIf
						
						If SEF->EF_VALOR + nTotCh > SE1->E1_VALOR .And. lTemChCmp
							lRet := .F.
							Exit
						EndIf
						Exit
					Endif

					SEF->(dbSkip())
				EndDo
			EndIf
		EndIf    
	Else
		//Se título em aberto, o valor do cheque a ser compensado não pode ser maior que o saldo do título
		If SE1->E1_SALDO > 0
			dbSelectArea("SEF")
			SEF->(dbSetOrder(3))//EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM+EF_SEQUENC
			If SEF->(dbSeek(xFilial("SEF")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
				//Se encontrou o cheque(s), verifico se o(s) mesmo(s) foi(foram) compensado(s)
				While !SEF->(Eof()) .And. SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) == xFilial("SEF")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
					If !lTemChCmp
						lTemChCmp := !Empty(SEF->EF_DTCOMP)
					EndIf
//o retorno deverá ser absoluto, pois quando há baixa parcial com taxa de permanencia o E1_SALDO fica maior que E1_VALOR
				If SEF->EF_VALOR + nTotCh > ABS(SE1->E1_VALOR - SE1->E1_SALDO) .And. lTemChCmp
						lRet := .F.
						Exit
					EndIf
					nTotCh += IIf(Empty(SEF->EF_DTCOMP),0,SEF->EF_VALOR)

					If Empty(SEF->EF_DTCOMP)
						Exit
					EndIf 

					SEF->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaSE1)
RestArea(aAreaSE5)
RestArea(aAreaSEF)
RestArea(aArea)
Return lRet