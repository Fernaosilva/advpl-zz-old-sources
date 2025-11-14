#Include "Fivewin.ch"
#Include "KEXF960.CH"

#Define _DIFCALC1	06
#Define _DIFCALC2	07
#Define _DIFCALC3	03
#Define _DIFCALC4	01

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXF960     ³ Autor ³ Almeida               ³ Data ³ 04/07/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Emissao do Cupom Fiscal                                      ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ KRMS     		                                            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Alteracoes: Sergio Morilo (01/02/01)                                    ³ ±±
±±³ - A descricao do produto nao pode conter alguns caracteres que nao sao  ³ ±±
±±³   suportados pela impressora ou pela DLL (aspas, ampersend, aspas sim-  ³ ±±
±±³   ples). Esses caracteres foram inseridos numa variavel declarada no    ³ ±±
±±³   inicio do KEXF960.                                                     ³ ±±
±±³ - Na emissao de itens com substituicao tributaria, estava sendo levado  ³ ±±
±±³   em consideracao o campo A1_??SOLID. Qualquer item configurado como    ³ ±±
±±³   ICMS Solidario no B1 (Substituicao Tributaria) deve ser emitido no    ³ ±±
±±³   ECF em legenda especifica (F). Retirada a leitura do A1 para esse     ³ ±±
±±³   caso.                                                                 ³ ±±
±±³ - O bloco que identificava a legenda correta a enviar para a impressora ³ ±±
±±³   formava uma string incorreta para os casos de base reduzida de ICMS,  ³ ±±
±±³   ISS, substituicao tributaria e produtos nao sem incidencia de ICMS.   ³ ±±
±±³   Bloco substituido.                                                    ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Sergio Morilo (16/02/01)                                    ³ ±±
±±³ - Inclusao de loop para emissao do item no cupom fiscal. Se impressora  ³ ±±
±±³   devolver erro, tenta enviar o item por outras duas vezes, para evitar ³ ±±
±±³   nao emissao por falha de comunicacao.                                 ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Sergio Morilo (25/05/01)                                    ³ ±±
±±³ - Emissao dos dados do cliente, quando identificado na venda.           ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Marcelo Luis Hruschka (20/07/01)                            ³ ±±
±±³ - Inclusao de uma verificacao da data da impressora/sistema ChekIfData; ³ ±±
±±³   Tratamento da variavel, _Vinculado.                                   ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Sergio Morilo (06/09/01)                                    ³ ±±
±±³ - Mudanca na forma da emissao da descricao (aumentar o tamanho).        ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Sergio Morilo (19/09/01)                                    ³ ±±
±±³ - Tentativa de identificacao de impressao incorreta de cupom fiscal, en-³ ±±
±±³   viando comando de cancelamento do cupom fiscal nesses casos.          ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Ronaldo (16/01/02)                                   		³ ±±
±±³ - Acerto na impressao dos itens quando o sinal do envelope For igual    ³ ±±
±±³   ao total dos itens e o parametro MV_IMFISC = "D" ou "E".				³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Ronaldo (15/03/02)                                   		³ ±±
±±³ - Foi incluida a mesma funcionalidade que existe na venda rapida 		³ ±±
±±³   (LOJA220C) para executar uma macro na mensagem (MV_LJFISMS).		    ³ ±±
±±³                                                                         ³ ±±
±±³ Alteracoes: Fongaro (09/06/03)                                   	    ³ ±±
±±³ - Verificacao do parametro MV_KVENENV para vender os itens do envelope  ³ ±±
±±³   aglutinados por um item "ENVELOPE" de quantidade "1" e o valor unita- ³ ±±
±±³   rio = valor total liquido do envelope. Os descontos nos demais itens  ³ ±±
±±³   serao novamente rateados, e serao colocados como desconto total da    ³ ±±
±±³   venda para evitar problemas com impressoras que nao aceitam           ³ ±±
±±³   desconto no item de venda.                                            ³ ±±
±±³                                                                 		³ ±±
±±³ Alteracoes: Magh Moura 21/09/05 Bops 084700                        		³ ±±
±±³- Se ao pegar o numero do proximo cupom ocorresse erro nao estava  		³ ±±
±±³  chamando a funcao IfCancCup para cancelamento do cupom fiscal.    		³ ±±
±±³                                                                 		³ ±±
±±³ Alteracoes: Danilo Calil 08/08/06 Bops 101560                   		³ ±±
±±³ - Realiza a validacao do retorno da funcao MonFormPag, caso o array		³ ±±
±±³   retorne vazio. Isto eh para evitar "array out of abound"       		³ ±±
±±³                                                                 		³ ±±
±±³ Alteracoes: Danilo Calil 21/08/06 Bops 105458                   		³ ±±
±±³ - Realiza a busca no SL1 com a variavel publica cSerie (LOJA010A), 		³ ±±
±±³   que contem a serie informada no cadastro de estacao.           		³ ±±
±±³                                                                 		³ ±±
±±³ Alteracoes: Machima 30/08/06 Bops 106211                         		³ ±±
±±³ - Tratamento especifico para Schalter para o comando IFPegaCupom 		³ ±±
±±³                                                                 		³ ±±
±±³ Alteracoes: Danilo Calil 04/01/07 Bops 116517                   		³ ±±
±±³ - Por legislacao de MT, no rodape do documento fiscal, deve ser impresso³ ±±
±±³   o endereco e telefone do Procon. A verificao eh feita na funcao 		³ ±±
±±³   LjxMsgMT(), que verifica o parametro MV_LJMSGMT 						³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function KEXF960(	_nDescLoj	,	_nDinheiro	,	_nCheques	,	_nValorCart	,;
						_nValorFin	,	_nValorVale	,	_nValorConv	,	_nValorOutr	,;
				 		_nTxJuros	,	_nTroco		,	_nTroco		,	_nValorDebi	,;
				 		_nValorDebi	,	_nCredito	,	cVinculado	,	nValDescFin	,;
				 		nModoPrint	)

Local _nPosProd   := aPosicoes[ 9][2]																		        		// Posicao do Produto
Local _nPosQuant  := aPosicoes[11][2]																						// Posicao de Quantidade
Local _nPosValIpi := aPosicoes[ 7][2]																						// Posicao Valor IPI
Local _nPosUnit   := aPosicoes[ 1][2]																						// Posicao Preco Unit
Local _nPosDesU   := aPosicoes[ 3][2]																						// Posicao Desc Unit
Local _nPosDesc   := aPosicoes[ 4][2]																						// Posicao Desconto                                                                                                      
Local _nPosValIcm := aPosicoes[ 6][2]																						// Valor ICM
Local _nPosTes    := aPosicoes[ 5][2]																						// TES
Local _nPosValIss := aPosicoes[ 8][2]																						// Valor ISS
Local _nPosValUni := aPosicoes[13][2]																						// Valor unitario
Local _nposPunit  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VRUNIT"})											// aHeader
Local _nPosPTAB   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRCTAB"})											// aHeader
Local _nPosDescr  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESCRI"})											// aHeader
Local _nPosEnvelo := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})											// aHeader
Local _cAliquota  := ""																										// Aliquota
Local _cQuant	  := ""																										// Quantidade
Local _cUnit	  := ""																										// Unitario
Local _cDesconto  := ""																										// Desconto
Local _j		  := 0																										// Contador
Local _cElemen	  := ""																										// Elemento
Local _nPerRet	  := 0																										// Per rateio
Local _cPerRet	  := ""																										// Per rateio
Local _nPosicao	  := 0																										// Posicao
Local _cMoeda	  := ""																										// Moeda
Local _Vinculado  := "0"																									// Vinculado
Local _nAcrescimo := 0																										// Acrescimo
Local _cPorta     := Substr(SuperGetMv("MV_PORTFIS"), 4, 1)																// Porta
Local cImFisc     := SuperGetMV("MV_IMFISC", ,"C")		 																	// Define Tipo de Calculo
Local _nI		  := 0																										// Contador de For
Local _nContador  := 0																										// Contador
Local _lFound     := .F.																									// Procura
Local _nOldOrder  := _nOldRecno := 0																						// Busca velha
Local lLj220Reg	  := ExistBlock("LJ220REG")																					// Ponto de Entrada
Local iRetorno    := 0																										// Retorno
Local cRetorno	  := " "																									// Retorno
Local cCr         := Chr(13) + Chr(10)																						// Cr
Local cAcrescimo																											// Acrescimo
Local aTotForm																												// Formas de Pagto
Local sFormaPagto																											// Fromas de Pagto
Local aFormPag                                   																			// Formas de Pagto
Local _lDigDados																											// Dados digitado
Local nTrocoAux   := 0																										// Troco
Local aRecebAnt   := ACLONE(aReceb)               																			// Recebimento
Local aDifCalc 	  := {}                        																				// Usada na LJICMSSOL()	
Local nValRet     := 0																										// Valor retido
Local lPCCRet     := FindFunction("LJPCCRet")																				// Procura
Local cFormRet    := GetPvProfString("Condicao de Pagamento", "Retencoes", "RETENCOES", GetClientDir()+"SIGALOJA.INI")		// Forma Ret
Local nRestDiv    := 0																										// Resto
Local nLoopParc   := 0           																							// Loop
Local cMvLjFisMs  := SuperGetmv("MV_LJFISMS")																				// Conteudo do parametro MV_LJFISMS
Local nX 		  := 0																										// Contador de For
Local cMensagem   := ""																										// Mensagem
Local i 		  := 0

Default _nDescLoj 	:= 0
Default _nDinheiro	:= 0
Default _nCheques	:= 0
Default _nValorCart	:= 0
Default _nValorFin	:= 0
Default _nValorVale	:= 0
Default _nValorConv	:= 0
Default _nValorOutr	:= 0
Default _nTxJuros	:= 0
Default _nTroco		:= 0
Default _nTroco		:= 0
Default _nValorDebi := 0
Default _nValorDebi	:= 0
Default _nCredito	:= 0
Default cVinculado	:= ""
Default nValDescFin	:= 0
Default nModoPrint	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros para venda de envelope como item, para poder colocar o valor total do desconto diretamente no "item" envelope³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _lVenEnv   := SuperGetMV("MV_KVENENV", ,.F.)
Private _cDescEnv  := SuperGetMV("MV_KDESENV", ,"ENVELOPE N.")
Private _cTesEnv   := SuperGetMV("MV_KTESENV", ,"511")
Private _cCodEnv   := SuperGetMV("MV_KCODENV", ,"ENVELO")
Private _aRestCols := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros utilizados pelo Sinal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cTes      := SuperGetMV("MV_SINATES")
Private cProduto  := SuperGetMV("MV_SINAPRO")
Private _aClone   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis digitadas do cliente  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _cNome     := Space(40)
Private _cCGC      := Space(40)
Private _cInscr    := Space(40)
Private _cObs      := Space(40)
Private _cConvenio := Space(40)
Private _oMkwDlg
Private _nOp       := 0

nTrocoAux   := _nTroco

If cPaisLoc <> "BRA"		
	Return (.T.)
EndIf

// Abre tela para digitacao das informacoes do cliente, quando:
//
// Parametro MV_KCLICUP     P   Somente para cliente padrao
//                          T   Todos os clientes
//                          N   Nao pergunta

aDifCalc 	  := { AFill(Array(_DIFCALC1),0),;
				   AFill(Array(_DIFCALC2),0),;
				   AFill(Array(_DIFCALC3),0),;
				   AFill(Array(_DIFCALC4),0) } 

If SuperGetMV("MV_KCLICUP", ,"N") == "T"
   _lDigDados := .T.
   If !(SL1->L1_CLIENTE+SL1->L1_LOJA == SuperGetMV("MV_CLIPAD")+SuperGetMV("MV_LOJAPAD"))
      _cNome  := SA1->A1_NOME
      _cCGC   := SA1->A1_CGC + Space(20)
      _cInscr := SA1->A1_INSCR + Space(20)
   EndIf
   
ElseIf SuperGetMV("MV_KCLICUP", ,"N") == "P"
   If SL1->L1_CLIENTE+SL1->L1_LOJA == SuperGetMV("MV_CLIPAD")+SuperGetMV("MV_LOJAPAD")
      _lDigDados := .T.
   Else 
      _lDigDados := .F.
   EndIf
Else
   _lDigDados := .F.
EndIf

If _lDigDados 
   DEFINE MSDIALOG _oMkwdlg FROM 085,228 TO 344,686 TITLE OemToAnsi(STR0011) PIXEL	// "Dados do cliente para Cupom Fiscal"
   @ 007,005 TO 097,220 Label OemToAnsi(STR0012) 					PIXEL 		// "Digite as Informações:"
   @ 020,012 SAY OemToAnsi(STR0013)        	Size 35,8				PIXEL      	// "Nome:"
   @ 020,062 GET _cNome     Picture "@!" 	Size 150,10				PIXEL		
   @ 035,012 SAY OemToAnsi(STR0009)     	Size 35,8				PIXEL		// "CGC/CPF:"
   @ 035,062 GET _cCGC      Picture "@!" 	Size 150,10				PIXEL
   @ 050,012 SAY OemToAnsi(STR0014)  		Size 35,8				PIXEL		// "Inscr./RG:"
   @ 050,062 GET _cInscr    Picture "@!" 	Size 150,10				PIXEL
   @ 065,012 SAY OemToAnsi(STR0015) 		Size 35,8				PIXEL		// "Observacoes:"
   @ 065,062 GET _cObs      Picture "@!"   	Size 150,10				PIXEL
   @ 080,012 SAY OemToAnsi(STR0016)    		Size 35,8				PIXEL      	// "Convenio"
   @ 080,062 GET _cConvenio Picture "@!" 	Size 150,10				PIXEL
   DEFINE SBUTTON FROM 105,125 TYPE 1 ENABLE PIXEL ACTION(_nOp:=1,_oMkwdlg:End())
   DEFINE SBUTTON FROM 105,175 TYPE 2 ENABLE PIXEL ACTION(_nOp:=0,_oMkwDlg:End())
   ACTIVATE DIALOG _oMkwDlg CENTERED
   
   // Caso cancelar, nao imprime informacoes
   If _nOp == 0
      _cNome     := ""
      _cCGC      := ""
      _cInscr    := ""
      _cObs      := ""
      _cConvenio := ""
   Else
      // Ponto de entrada, para necessidade de gravacao de algum campo digitado nesta tela
      If ExistBlock("kDigCli")
         ExecBlock("kDigCli",.F.,.F.)
      EndIf
   EndIf
   
EndIf

_aClone := ACLONE(aCols)

If cImfisc $ "D|E"          // Pode retornar o mesmo acols ou acols
   aCols:=ValidaPA1()       // alterado com os itens do envelope 
EndIf                         // dependendo se PA1->PA1_SINAL == VALOR DO SINAL NO ACOLS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data do sistema eh a mesma data da impressora fiscal. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! CheckIFData()
	aCols  := {}
	aCols  := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)
	Return (.F.)
EndIf

If Len(ParamIxb) >= 13 // Ser receber o 13o parametro (RPO novo) então considera esse parametro
	//		cVinculado :=ParamIxb[13]    alterado por Marcelo L. Hruschka
	_Vinculado :=ParamIxb[13]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³se exitir cupom aberto, faz o cancelamento e abre um novo.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iRet := IFStatus( nHdlECF, '5', @cRetorno )
If L010AskImp(.F.,iRet)
	MsgAlert(OemToAnsi(STR0017)) //"Foi encontrado um cupom anterior que nao foi finalizado corretamente. Este cupom sera cancelado!"
	aCols := {}
	aCols := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return (.F.)
EndIf

If iRet = 7
	iRet := IFCancCup( nHdlECF )
	If L010AskImp(.F.,iRet)
		MsgAlert(OemToAnsi(STR0018)) //"Nao foi possivel cancelar o cupom. Verifique!")	
		aCols := {}
		aCols := ACLONE(_aClone)
		aReceb := ACLONE(aRecebAnt)
		N     := Len(aCols)		
		Return (.F.)
	EndIf
	Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o cupom fiscal                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iRetorno := IFAbreCup(nHdlECF)
If L010AskImp(.F.,iRetorno)
	MsgAlert(OemToAnsi(STR0019)) //"Nao foi possivel abrir o cupom fiscal. Verifique!"
	aCols := {}
	aCols := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return (.F.)
EndIf
If iRetorno <> 0
	aCols := {}
	aCols := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tenta pegar o n£mero do cupom       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumCupFis := Space(6)
iRetorno := IFPegCupom( nHdlECF, @cNumCupFis)
If L010AskImp(.F.,iRetorno)
	MsgAlert(OemToAnsi(STR0020)) //"Nao foi possivel pegar o numero do cupom. Verifique!"
	aCols := {}
	aCols := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return (.F.)
EndIf
cNumCupFis := StrZero(Val(cNumCupFis),TamSx3("L1_NUMCFIS")[1],0)
cNumNota := cNumCupFis

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tenta pegar o n£mero do PDV         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumPdv  := Space(6)
iRetorno := IFPegPDV(nHdlECF, @cNumPdv)
If L010AskImp(.F.,iRetorno)
	MsgAlert(OemToAnsi(STR0021)) //"Nao foi possivel pegar o numero do PDV. Verifique!"
	aCols := {}
	aCols := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o parametro MV_KVENENV esta ativo para remontar o aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lVenEnv
   _aRestCols := ACLONE(aCols)
   AjustDesc(@_nDescLoj)
EndIf

For _nI := 1 To Len(aCols)		// Imprime os itens
	If !(aCols[_nI][nUsado+1] )
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1") + aCOLS[_nI][_nPosProd])
		
		//			DbSelectArea("SBI")
		//			DbSetOrder(1)
		//			DbSeek(xFilial("SBI")+ aCOLS[_nI][_nPosProd])
		
		DbSelectArea("SB0")
		DbSeek(xFilial("SB0")+aCOLS[_nI][_nPosProd])
		
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek( xFilial("SF4") + aCols[_nI][_nPosTes] )
		
		Do Case
			Case SF4->F4_ISS == "S"	.AND. (((SA1->A1_RECISS == "1" .AND. SuperGetMV("MV_DESCISS", ,.F.) ) .OR. ( SA1->A1_RECISS <> "1")))	  // ISS
				//					_cElemen := "S" + Alltrim(Str(SBI->BI_ALIQISS,5,2))
				If !Empty(SB1->B1_ALIQISS)
					_cElemen := "S" + Alltrim(Str(SB1->B1_ALIQISS,5,2))
				Else
					_cElemen := "S" + Alltrim(Str(GetMv("MV_ALIQISS"),5,2))
				EndIf				

			Case SB1->B1_PICMRET > 0 .AND. SA1->A1_TIPO $ "SF"             // Substituicao tributaria
				_cElemen := "F"
				
			Case SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100   // Red. Base
				_cElemen := "T" + Alltrim(Str(SB0->B0_ALIQRED,5,2))
				
			Case SF4->F4_LFICM == "I"             // Isento
				_cElemen := "I"
				
			Case SF4->F4_LFICM == "N"             // Nao incide ICMS
				_cElemen := "N"
				
			OtherWise                              // Tributacao normal
				_nPerRet := lj010VerIcm(_nI)       // busca aliq. de icms
				_cElemen := "T" + Alltrim(Str(_nPerRet,5,2))  // T18.00, p.ex.
		EndCase
		
		_cCodProd  := aCols[_nI][_nPosProd]
		//_cDescProd := SB1->B1_DESC
		//_cDescProd := aCols[_nI][_nPosDescr]
		
		If Alltrim(_cCodProd) == SuperGetMV("MV_SINAPRO")
			//
			// se o produto eh o sinal, pega a descricao direto do acols, para imprimir
			//
			_cDescProd := aCols[_nI][_nPosDescr]
		Else
			//
			// forma a descricao a partir do envelope e descricao
			//
			_cDescProd := Alltrim(aCols[_nI][_nPosEnvelo])
			If !Empty(_cDescProd)
				_cDescProd := _cDescProd + "-"
			EndIf
			_cDescProd := _cDescProd + SB1->B1_DESC
		EndIf
		
		_cQuant    := StrZero(aCols[_nI][_nPosQuant],8,3)
		
		
		//	_cUnit     := Str(aCols[_nI][_nPosUnit]+(aCols[_nI][_nPosDesU]/aCols[_nI][_nPosQuant]),9,2)
		// Corrige arredondamento indevido qdo. aplicado desconto no item
		_cUnit     := Str(aCols[_nI][_nPosPTAB],9,2)  // Preco de tabela
		
		
		If SA1->A1_TIPO == "S" .AND. SF4->F4_ICM = "S"
			aIcmsSol := LjIcmsSol(@aDifcalc,SB1->B1_GRTRIB,SB1->B1_PICMRET,Val(_cUnit),aCols[_nI][_nPosValIPI],aCols[_nI][_nPosValICM]+aCols[_nI][_nPosValISS])
			_cUnit   := Str(Val(_cUnit) + aIcmsSol[2],9,2)
		EndIf
		
		_cDesconto   := Str(aCols[_nI][_nPosDesU],8,2)
		
		_cCodProd    := Alltrim(_cCodProd)
		_cDescProd   := Alltrim(_cDescProd)
		_cQuant      := Alltrim(_cQuant)
		_cUnit       := Alltrim(_cUnit)
		_cDesconto   := Alltrim(_cDesconto)
		
		/*
		A rotina abaixo retira da string de descricao todos os caracteres
		que nao podem ser enviados a dll (aspas, virgula, ampersend). esses
		caracteres sao substituidos por um ponto.
		*/
		
		_cDescProd := StrTran(_cDescProd,",",".")
		_cDescProd := StrTran(_cDescProd,"'",".")
		_cDescProd := StrTran(_cDescProd,'"',".")
		_cDescProd := StrTran(_cDescProd,"&",".")
		
		// envia o comando de impressao de item
		nContador := 0
		While nContador < 3
			nContador++
			iRetorno := IFRegItem(nHdlECF,_cCodProd,_cDescProd,_cQuant,_cUnit,_cDesconto,_cElemen)
			If iRetorno == 0      // item foi emitido
				Exit
			EndIf
		End
		
		//#DEFINE STR0001 "O item "
		//#DEFINE STR0002 " nao foi emitido corretamente."
		//#DEFINE STR0003 "Cancele o cupom emitido e verifique."
		//#DEFINE STR0004 "Erro na Impressao"
		
		If nContador == 3       // item nao foi emitido
			MsgStop(STR0001 + _cCodProd + " " + _cDescProd + STR0002 + Chr(13)+ CHR(10) + STR0003, STR0004)
		    aCols := {}
		    aCols := ACLONE(_aClone)
		    aReceb := ACLONE(aRecebAnt)
		    N     := Len(aCols)		
			Return(.F.)		//Nao finaliza o cupom e nao permite a gravacao da venda
		EndIf
	EndIf
Next _nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Desconto e o Acrescimo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ("BEMATECH" $ UPPER(ljgetstation("IMPFISC")) .AND. _nDescLoj < 0.01) .OR. nVlrAcrs > 0 
	cAcrescimo := Alltrim(Str(nVlrAcrs,14,2))
	iRetorno := IFAcresTot( nHdlECF, cAcrescimo )
	If L010AskImp(.F.,iRetorno)
		MsgAlert(OemToAnsi(STR0022)) //"Nao foi possivel aplicar o acrescimo no total. Verifique!"
		aCols := {}
		aCols := ACLONE(_aClone)
		aReceb := ACLONE(aRecebAnt)
		N     := Len(aCols)		
		Return (.F.)
	EndIf
EndIf
If _nDescloj > 0
	_cDesctotal := Alltrim(Str( _nDescloj , 14, 2 ))
	iRetorno := IFDescTot( nHdlECF,_cDescTotal )
	If L010AskImp(.F.,iRetorno)
		MsgAlert(OemToAnsi(STR0023)) //"Nao foi possivel aplicar o desconto no total. Verifique!"
		aCols := {}
		aCols := ACLONE(_aClone)
		aReceb := ACLONE(aRecebAnt)
		N     := Len(aCols)	
		Return (.F.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`¿
//³Verifica se o parametro MV_KVENENV esta ativo e retorna o acols original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`Ù
If _lVenEnv
   aCols := {}
   aCols := ACLONE(_aRestCols)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o ponto de entrada para montar a string com   ³
//³as formas de pagamento.                                          ³
//³O sistema vai verificar o parametro MV_LJPAGTO para verificar    ³
//³qual a forma de pagamento sera registrada no ECF. O cliente      ³
//³podera utilizar a descricao da tabela 24 do SX5 ou a descricao   ³
//³cadastrada no arquivo de administradoras (SAE).                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock('LJ220PAG')
	sFormaPagto := ExecBlock('LJ220PAG')
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica quais as formas de pagamento estão registradas no ECF   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MonFormPag( @aFormPag )
	aTotForm := Array(Len(aFormPag))
	AFill(aTotForm, 0)
	       
	acReceb:= aClone(aReceb)
	nLoopParc := Len(acReceb)
	
	//Reajuste dos valores de Pis/COFInS nas parcelas
	If lPCCRet .AND. ( LJPCCRet() + iIf( ! lpTPAbISS, 0, npValISS ) ) > 0 .AND. ;
	   ( nLoopParc != 1 .OR. ( nLoopParc == 1 .AND. acReceb[1][2] > 0 ) )
		
		For nX := 1 to nLoopParc
			acReceb[nX][2] -= NoRound((( LJPCCRet() + iIf( ! lpTPAbISS, 0, npValISS ) ) / nLoopParc ),nDecimais)
			nRestDiv += NoRound((( LJPCCRet() + iIf( ! lpTPAbISS, 0, npValISS ) ) / nLoopParc ),nDecimais)
		Next nX
		           
		If nRestDiv < ( LJPCCRet() + iIf( ! lpTPAbISS, 0, npValISS ) )
			acReceb[nLoopParc][2] -= ( LJPCCRet() + iIf( ! lpTPAbISS, 0, npValISS ) ) - nRestDiv
		EndIf
	EndIf	
	
	// Para tratar Devolução
	If _nCredito > 0 .AND. Alltrim(FunName()) $("LOJA020|LOJA010|LOJA021")	// Devolucao
		AADD(acReceb,{dDataBase,_nCredito,"CR","",,,,,,.F.,1})
	EndIf
	
	For i := 1 To Len(acReceb)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O parametro MV_LJPAGTO retorna um valor inteiro. Pode ser      ³
		//³1 que irá indicar que a descrição da forma de pagto será a da  ³
		//³tabela 24 do SX5 ou 2, que será do cadastro de administradoras ³
		//³(SAE).                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Alltrim(acReceb[i][3]) $ SuperGetMV("MV_SIMB1")+",CH" .OR. SuperGetMV("MV_LJPAGTO", ,1)==1
			nPos := AScan(aFormPag, {|x| Upper(x[2])==Upper(Alltrim(acReceb[i][3]))})
		Else
			nPos := AScan(aFormPag, {|x| Upper(x[1])==Upper(Alltrim(Subst(acReceb[i][4],7,30)))})
		EndIf
		
		If nPos > 0
			If acReceb[i][3] $ SuperGetMV('MV_SIMB1')+',VA'
				aTotForm[nPos] += acReceb[i][2] + nTrocoAux
				nTrocoAux := 0
			Else
				aTotForm[nPos] += acReceb[i][2]
			EndIf
		EndIf
	Next i
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra o pagamento da venda                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	sFormaPagto := ''
	For i:=1 to Len(aFormPag)
		If aTotForm[i] > 0
			sFormaPagto := sFormaPagto + aFormPag[i][IIF(SuperGetMV("MV_LJPAGTO", ,1)==1,3,1)] + '|' + Alltrim(Str(aTotForm[i],14,2)) + '|'
		EndIf
	Next i

	nValRet := 0
	
	If lPCCRet .AND. LJPCCRet() > 0
		nValRet += LJPCCRet()
	EndIf

	If npValISS > 0
		nValRet += npValISS
	EndIf
	
	If nValRet > 0
		sFormaPagto := sFormaPagto + cFormRet + '|' + ;
		               Alltrim(Str(nValRet, 14, nDecimais)) + '|'
	EndIf	
	
EndIf

iRet := IFPagto( nHdlECF, sFormaPagto, _Vinculado ) //	Efetua a impressao do Item
If L010AskImp(.F.,iRet)
	MsgAlert(OemToAnsi(STR0024)) //"Nao foi possivel totalizar as formas de pagto. Verifique!"
	aCols := {}
	aCols := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return (.F.)
EndIf

cOrcam	 := STR0005 + SL1->L1_NUM // Orcamento:

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario montar um parametro o qual seja executada  ³
//³uma condicional.                                                  ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Substr(cMvLjFisMs,1,1)=="&"
	cMvLjFisMs := &(Substr(cMvLjFisMs,2,Len(cMvLjFisMs)))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para o MT, eh obrigatoria imprimir mensagem adicional³
//³no final do Cupom. Verificar conteudo do parametro   ³
//³"MV_LJMSGMT".                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := LJxMsgMT()

If _nOp == 0   
	cMensagem += Alltrim(Substr(cMvLjFisMs,1,495))	
EndIf
// as linhas sao enviadas para impressao do cupom fiscal identificado,
// com o nome do cliente e demais dados, alem do nro do orcamento
// Nao foi digitado informacao de cliente
If _nOp == 0   
   If SL1->L1_CLIENTE <> SuperGetMV("MV_CLIPAD")
	  DbSelectArea("SA1")
	  DbSetOrder(1)
	  If DbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA)
		 cString := Padr(cOrcam,48)
		 cString += Padr(STR0006 + AllTrim(SA1->A1_NOME),48)									// "Cliente : "
		 cString += Padr(STR0009 + AllTrim(SA1->A1_CGC),48) 	                             	// "CGC/CPF : "
		 cString += Padr(STR0025 + AllTrim(SA3->A3_COD) + " - " + SA3->A3_NREDUZ,48)   		// "Vendedor: "
		 cString += cMensagem
      EndIf
   Else
	  cString := Padr(cOrcam,48)
	  cString += Padr(STR0025 + AllTrim(SA3->A3_COD) + " - " + SA3->A3_NREDUZ,48)
	  cString += cMensagem
   EndIf
Else          
   // quando For digitado informacoes do cliente
   cString := ""
   If !Empty(_cNome); 	cString += Padr(STR0006 + AllTrim(_cNome),48)		; EndIf
   If !Empty(_cCGC);	cString += Padr(STR0009 + AllTrim(_cCGC),48)  	; EndIf
   If !Empty(_cInscr);	cString += Padr(STR0014 + AllTrim(_cInscr),48)	; EndIf 
   If !Empty(_cObs);	cString += Padr(STR0026 + AllTrim(_cObs),48) 		; EndIf
   cString += Padr(STR0025 + AllTrim(SA3->A3_COD) + " - " + SA3->A3_NREDUZ,48)
	cString += cMensagem
EndIf

// Guarda o n£mero do cupom que foi aberto
cOldCupFis := cNumCupFis
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o cupom e imprime a mensagem promocional  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iRetorno := IFFechaCup(nHdlECF, cString)   	//	Fecha Cupom
If L010AskImp(.F.,iRetorno)
	MsgAlert(OemToAnsi(STR0027))   //"Nao foi possivel fechar corretamente o cupom atual. Verifique!"
	//
	// se houve falha no fechamento do cupom, envia cancelamento (sergio morilo, 19/09/01).
	// isso impede que o cupom seja fechado normalmente e por falha de comunicacao, outro
	// seja emitido em seguida.
	//
	iRet   := IFCancCup( nHdlECF )
	aCols  := {}
	aCols  := ACLONE(_aClone)	
	aReceb := ACLONE(aRecebAnt)
	N      := Len(aCols)	
	Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o numero do proximo cupom 				    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iRetorno   := 0
cNumCupFis := "000000"
While (Val(cNumCupFis) = 0) .AND. (iRetorno <> 1)
	iRetorno   := IFPegCupom(nHdlECF, @cNumCupFis)
	If L010AskImp(.F.,iRetorno)
		MsgAlert(OemToAnsi(STR0020)) //"Nao foi possivel pegar o numero do cupom. Verifique!"
		aCols  := {}
		aCols  := ACLONE(_aClone)	
		aReceb := ACLONE(aRecebAnt)
		N      := Len(aCols)		
    	IFCancCup(nHdlECF)
		Return (.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento especifico para Schalter. Apos fechar o cupom, pega o proximo numero do cupom e nao o atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If "SCHALTER" $ LjGetStation( "IMPFISC" )	
	   cNumCupFis := Alltrim(Str(Val(cNumCupFis) - 1))
	Endif
	cNumCupFis := StrZero(Val(cNumCupFis),TamSx3("L1_NUMCFIS")[1],0)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura o cupom a ser gravado na base³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nOldOrder := SL1->(IndexOrd())
_nOldRecno := SL1->(Recno())

SL1->(DbSetOrder(2))
_lFound := SL1->(DbSeek(xFilial("SL1") + cSerie + cNumCupFis + cNumPdv ))
SL1->(DbSetOrder(_nOldOrder))
SL1->(DbGoto(_nOldRecno))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel nCredito não pode ser zerada nesse momento, caso contrario não será gravada a NCC no SE1³
//³Essa variavel foi comentada em 21/09/2004 por Andre Schwartz                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nCredBalc := 0
// Faz Consistˆncia do cupom
If !(cOldCupFis == cNumCupFis) .OR. _lFound

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³se houve falha no fechamento do cupom, envia cancelamento (sergio morilo, 19/09/01).³
	//³isso impede que o cupom seja fechado normalmente e por falha de comunicacao, outro  ³
	//³seja emitido em seguida.                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgAlert(OemToAnsi(STR0031+cNumCupFis+STR0032)+CHR(13)+OemtoAnsi(STR0033)	)
	//"Ja existe o cupom fiscal No. " ###  " na base!" ###  "O cupom fiscal sera cancelado."	
	iRet  := IFCancCup( nHdlECF )
	aCols := {}
	aCols := ACLONE(_aClone)	
	aReceb:= ACLONE(aRecebAnt)
	N     := Len(aCols)	
	Return(.F.)
Else
	aCols  := {}
	aCols  := ACLONE(_aClone)
	aReceb := ACLONE(aRecebAnt)
	N      := Len(aCols)	
	Return(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do cupom nao fiscal                ³
//³desenvolvido para impressao de conta corrente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE4->E4_CORRENT == "S" .AND. SuperGetMV("MV_KCPRNFI", ,.F.)
	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek("  24"+SE4->E4_FORMA)
	_nTotValor := 0
	For _nI := 1 To Len(aTotForm)
		_nTotValor += aTotForm[_nI]
	Next _nI
	_cForma    := PADR(RETDESCRI(SE4->E4_FORMA),16)
	_cTotValor := StrZero(_nTotValor*100,14)
	_cTipo     := StrZero(Val(SE4->E4_CODIGO),2)
	_cDataVenc := DTOC(aReceb[1,1])                                  
	
	
	// Verifica/Grava totalizador nao fiscal
	iRet := IFTotNFis(nHdlECF,_cTipo,_cForma)
	
	// Abre cupom nao fiscal
	iRet := IFAbrCNFis( nHdlECF,_cForma,_cTotValor,_cTipo)
	
	// Linhas do comprovante
	cLinhaTxt := STR0028 + SLG->LG_SERIE + "/" + cOldCupFis + " " + STR0029 + _cDataVenc + Chr(10)  // Doc # Vencto.:
	cLinhaTxt += STR0006 + SA1->A1_COD + "/" + SA1->A1_LOJA + Chr(10)
	cLinhaTxt += "" + Chr(10)
	cLinhaTxt += STR0030 + Chr(10)   //"Reconheco que pagarei a divida"
	cLinhaTxt += "" + Chr(10)
	cLinhaTxt += "" + Chr(10)
	cLinhaTxt += "" + Chr(10)
	cLinhaTxt += Repl("-",40) + Chr(10)
	cLinhaTxt += SA1->A1_NOME
	iRet := IFTxtNFis( nHdlECF,cLinhaTxt,0)   // 1 = nro de vias
	
	iRet := IFFchCNFis( nHdlECF )
	// FIM DA IMPRESSAO DO COMPROVANTE NAO FISCAL
EndIf

aCols := {}
aCols := ACLONE(_aClone)
aReceb := ACLONE(aRecebAnt)
N     := Len(aCols)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ ValidaPA1  ³ Autor ³ Almeida               ³ Data ³ 19/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Esta funcao foi criada para atender o cliente Retes, somente ³ ±±
±±³          ³ esta sendo utilizado quando o parametro mv_impfisc $ "D|E"   ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³ Caso a Somatoria do Pa2 seja igual ao valor pago em sinal    ³ ±±
±±³          ³ sera substituido o produto Sinal pelos Itens do PA2          ³ ±±
±±³          ³                                                              ³ ±±
±±³Retorno   ³ acols com o sinal sera substituido pelo itens do PA2         ³ ±±
±±³          ³                                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ KRMS     											                   ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidaPA1()

Local nPosProd     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRODUTO"})
Local  nPosDesc    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESCRI"})
Local  nPosQuant   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_QUANT"})
Local  nposPunit   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VRUNIT"})
Local  nPosPTot    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VLRITEM"})
Local  nPosTes     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TES"})
Local  nPosCF      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CF"})
Local  nPosUM      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_UM"})
Local  nPosLoc     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOCAL"})
Local  nPosIPI     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIPI"})
Local  nPosICM     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALICM"})
Local  nPosISS     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALISS"})
Local  nPosVDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALDESC"})
Local  nPosPDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESC"})
Local  nPosBASE    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASEICM"})
Local  nPosVEND    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VEND"})
Local  nPosTAB     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TABELA"})
Local  nPosGRA     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_GRADE"})
Local  nPosPTAB    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRCTAB"})
Local  nPosEnvelo  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})
Local  nPosCliEnv  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"})
Local  nPosLojEnv  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"})
Local  nPosLoteCtl := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOTECTL"})
Local  nPosNLote   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_NLOTE"})
Local  nPosLocaliz := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOCALIZ"})
Local  nPosNSerie  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_NSERIE"})
Local  nPosSitua   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_SITUA"})
Local  nPosKit     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_KIT"})
Local  nPosBrin    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINDE"})
Local  nPosPA2Item := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PA2ITEM"})
Local nVlrSinal := 0 
Local _nI       := 0 
Local	nValUni   := 0
Local nValor    := 0
Local nTotIt    := 0
Local nValorPA2 := 0 

Local  nBasImp1
Local  nValImp1
Local  nBasImp2
Local  nValImp2
Local  nBasImp3
Local  nValImp3
Local  nBasImp4
Local  nValImp4
Local  nBasImp5
Local  nValImp5
Local  nBasImp6
Local  nValImp6

Local _cEnvelope:= ""
Local	_cCodProd := ""
Local	cCodProd  := ""
Local _cCliente := SA1->A1_COD
Local _cLoja    := SA1->A1_LOJA
Local _aEnvelope := {}                   
Local _nEnv
Local aRecebAnt := ACLONE(aReceb)

If nPosSitua <= 0
   nPosSitua := nPosLocaliz
EndIf

If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	nBasImp1 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP1"})
	nValImp1 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP1"})
	nBasImp2 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP2"})
	nValImp2 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP2"})
	nBasImp3 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP3"})
	nValImp3 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP3"})
	nBasImp4 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP4"})
	nValImp4 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP4"})
	nBasImp5 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP5"})
	nValImp5 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP5"})
	nBasImp6 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASIMP6"})
	nValImp6 := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALIMP6"})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se no acols existe o produto sinal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For _nI := 1 To Len(aCols)                        // Verifica se existe PRODUTO SINAL no Acols
	_cCodProd  := aCols[_nI][nPosProd]            // e se o produto sinal esta valendo para as operacoes.
	If Alltrim(_cCodProd) == SuperGetMV("MV_SINAPRO") 
		_cEnvelope:= substr(aCols[_nI][nPosDesc],1,10)
		AADD(_aEnvelope,{substr(aCols[_nI][nPosDesc],1,10),_nI})		//Numero do Envelope, numero a linha do acols
//		Exit
	EndIf
Next _nI

If Len(_aEnvelope) == 0		//_cEnvelope == ""
	aReceb := ACLONE(aRecebAnt)
	Return(aCols)
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca Somatoria do PA2                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For _nEnv := 1 to Len(_aEnvelope)

   nValorPA2 := 0
   
	DbSelectArea("PA2")
	DbSetOrder(1)	
	If DbSeek(xFilial("PA2")+_aEnvelope[_nEnv,1]+_cCliente+_cLoja)
		While !Eof() .AND. xFilial("PA2")== PA2->PA2_FILIAL   .AND.  _aEnvelope[_nEnv,1] == PA2->PA2_ENVELO .AND.;
			_cCliente   ==  PA2->PA2_CLIENT  .AND.  _cLoja     == PA2->PA2_LOJA
			
			// Utilizei a expressao matematica abaixo para tentar reproduzir o mesmo
			// valor encontrado na capitacao/Precificacao do envelope.
			// Tentando desta forma evitar erros de arredondamento durante o processo
			// de comparacao.
			//Interessante substituir esta forma de somatoria na Capitacao
			//pois foi detectato outra forma.
			//nValorPA2 += VAL(ALLTRIM(STR(PA2->PA2_QUANT * PA2->PA2_VRUNIT,11,2)))
			
			nValorPA2:=nValorPA2+Round(PA2->PA2_VRUNIT * PA2->PA2_QUANT ,2)
			
			PA2->(DBSKIP())
		End
	Else
		Loop		//Return(aCols)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compara Somatoria do PA2  com o PA1        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+_aEnvelope[_nEnv,1]+_cCliente+_cLoja)
		If PA1->PA1_SINAL # nValorPA2
			Loop	//Return(aCols)
		EndIf
	Else
		Loop		//Return(aCols)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Deleta Sinal do Acols                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[_aEnvelope[_nEnv,2]][nUsado+1]:=.T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona os Produtos do PA2 no Acols       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA2")
	DbSetOrder(1)
	If DbSeek(xFilial("PA2")+_aEnvelope[_nEnv,1]+_cCliente+_cLoja)
		While !Eof() .AND. xFilial("PA2")== PA2->PA2_FILIAL   .AND.  _aEnvelope[_nEnv,1] == PA2->PA2_ENVELO .AND.;
			_cCliente   ==  PA2->PA2_CLIENT  .AND.  _cLoja     == PA2->PA2_LOJA
			
			cCodProd   := PA2->PA2_PRODUT
			nValUni    := PA2->PA2_VRUNIT
			nTotIt     := Round(PA2->PA2_VRUNIT * PA2->PA2_QUANT ,2)
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1") +  cCodProd)
			
			DbSelectArea("SB0")
			DbSetOrder(1)
			DbSeek(xFilial("SB0") + cCodProd)
			
			AADD(aCols,Array(Len(aHeader)+1))
			N:=LEN(aCols)
			
			aCols[N,nPosCF]     := cTes                   // Tes
			aCols[N,nPosProd]   := cCodProd               // Produto
			aCols[N,nPosDesc]   := Substr(Alltrim(PA1->PA1_ENVELO)+ "-" + SB1->B1_DESC,1,15)
			aCols[N,nPosQuant]  := PA2->PA2_QUANT         // Quantidade
			aCols[N,nPosPUnit]  := PA2->PA2_VRUNIT        // Valor Unitario
			aCols[N,nPosVDESC]  := 0
			aCols[N,nPosPDESC]  := 0
			
			aCols[N,nPosTES]    := cTes
			aCols[N,nPosUM]     := SB1->B1_UM
			aCols[N,nPosLoc]    := SB1->B1_LOCPAD
			//aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),SA3->A3_COD,aCols[N,nPosVEND])
			aCols[N,nPosLoteCtl]:= ""
			aCols[N,nPosNLote]  := ""
			aCols[N,nPosLocaliz]:= ""
			aCols[N,nPosNSerie] := ""
			aCols[N,nPosSitua]  := ""
			aCols[N,nPosPTAB]   := PA2->PA2_VRUNIT //nPrTabela
			aCols[N,nPostab]    := LJ010DisTb()
			aCols[N,nPosCliEnv] := PA2->PA2_CLIENT
			aCols[N,nPosLojEnv] := PA2->PA2_LOJA   // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
			aCols[N,nPosEnvelo] := PA2->PA2_ENVELO // 1 Grava o N.do Envelope
			aCols[N,nPosPA2Item]:= PA2->PA2_ITEM   // Item do PA2
			aCols[N,nPosKit]    := ""               // 2 Grava "S" se For Kit.
			aCols[N,nPosBrin]   := ""               // 3 Grava o Produto que originou com Brinde
			
			If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
				aCols[N,nPosPTot] := Round(nTotIt,nDesc)
				aCols[N,nBasImp1] := 0
				aCols[N,nValImp1] := 0
				aCols[N,nBasImp2] := 0
				aCols[N,nValImp2] := 0
				aCols[N,nBasImp3] := 0
				aCols[N,nValImp3] := 0
				aCols[N,nBasImp4] := 0
				aCols[N,nValImp4] := 0
				aCols[N,nBasImp5] := 0
				aCols[N,nValImp5] := 0
				aCols[N,nBasImp6] := 0
				aCols[N,nValImp6] := 0
			Else
				aCols[N,nPosPTot]   := nTotIt
				//aCols[N,nPosBASE]   := aCols[N,nPosPTot]
				aCols[N,nPosIPI]    := LJ010IPI(,,,,"ACOLS")
				aCols[N,nPosICM]    := LJ010ICMS()
				aCols[N,nPosISS]    := LJ010ISS()
			EndIf
			
			PA2->(DBSKIP())
		End
	EndIf
	
Next _nEnv

aReceb := ACLONE(aRecebAnt)

Return(aCols)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustDesc ºAutor  ³ Fabio Fongaro      º Data ³  06/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ - Funcao que ajusta o acols para imprimir os servicos dos  º±±
±±º          ³   envelopes apenas como 1 Unidade de Envelope No. X        º±±
±±º          ³                                                            º±±
±±º          ³ - Para evitar problemas com impressoras que nao aceitam    º±±
±±º          ³ desconto no item, sera distribuido o desconto total da     º±±
±±º          ³ venda para os envelopes e a diferenca ficara para o        º±±
±±º          ³ desconto total da venda.                                   º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustDesc(_nDescLoj)

Local _aMtz         := {}
Local _cEnv         := "XXXXXXXXXX"
Local _nX           := 0
Local _nAux         := 0
Local _nDif         := 0
Local _nDesconto    := 0
Local _nPorcDesc    := 0
Local _nQtdEnv      := 0
Local _nSomaTudo    := 0
Local _nSomaMerc    := 0
Local _nPosProd     := aPosicoes[ 9][2]
Local _nPosQuant    := aPosicoes[11][2]
Local _nPosDesU     := aPosicoes[ 3][2]
Local _nPosTes      := aPosicoes[ 5][2]
Local _nPosPTAB     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_PRCTAB"})
Local _nPosDescr    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_DESCRI"})
Local _nPosEnvelo   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})
Local _lTemEnvelope := .F.

Local aRecebAnt := ACLONE(aReceb)
       
       // Verifica se existe envelope na venda, caso contrario nao faz nada.
AEVAL(aCols,{|x| _lTemEnvelope := If(!Empty(x[_nPosEnvelo]),.T.,_lTemEnvelope) })
If !(_lTemEnvelope)
	aReceb := ACLONE(aRecebAnt)
	Return NIL
EndIf

// Cria o produto no SB1 se nao existir
DbSelectArea("SB1")
DbSetOrder(1)
If !DbSeek(xFilial("SB1")+_cCodEnv)
	RECLOCK("SB1",.T.)
	
	For _nX := 1 TO FCOUNT()
		FIELDPUT(_nX,CRIAVAR(FIELDNAME(_nX)))
	Next _nX
	
	SB1->B1_FILIAL  := xFilial("SB1")
	SB1->B1_COD     := _cCodEnv
	SB1->B1_DESC    := _cDescEnv
	SB1->B1_TIPO    := "PA"
	SB1->B1_UM      := "UN"
	SB1->B1_LOCPAD  := "01"
	SB1->B1_GRUPO   := "9999"
	SB1->B1_TS      := _cTesEnv
	SB1->B1_PROD    := "S"
	SB1->B1_PERMPRO := "N"
	MSUNLOCK()
EndIf

// Armazena o valor total de desconto da venda
_nDesconto += _nDescLoj

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os itens do Acols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For _nX := 1 TO LEN(aCols)
	// Verifica se a linha nao foi excluida
	If aCols[_nX,nUsado+1]
		LOOP
	EndIf
	
	// Se nao tiver envelope no item, ignora
	If Empty(aCols[_nX,_nPosEnvelo])
		AADD(_aMtz,aCols[_nX])
		
		// Soma o valor total bruto da venda
		_nSomaTudo += (aCols[_nX,_nPosQuant] * aCols[_nX,_nPosPTAB])
		_nSomaMerc += (aCols[_nX,_nPosQuant] * aCols[_nX,_nPosPTAB])
		
		// Guarda o desconto dos itens se houver
		_nDesconto += aCols[_nX,_nPosDesU]
		aCols[_nX,_nPosDesU] := 0
		
		// Verifica se o item pertence a um envelope
	Else
		If _cEnv != aCols[_nX,_nPosEnvelo]
			_cEnv := aCols[_nX,_nPosEnvelo]
			AADD(_aMtz,{_cCodEnv,_cDescEnv+_cEnv,_cTesEnv,1,0,_cEnv}) // Codigo do Produto Envelope , Descricao do Produto Envelope , TES , Quantidade , Valor Unitario
			_nQtdEnv ++ // Qtde de envelopes na venda
		EndIf
		
		// Soma para o mesmo envelope o valor total do item - menos - o desconto do item
		_aMtz[LEN(_aMtz),5] += (aCols[_nX,_nPosQuant] * aCols[_nX,_nPosPTAB]) - aCols[_nX,_nPosDesU]
		
		// Soma o valor total bruto da venda
		_nSomaTudo += (aCols[_nX,_nPosQuant] * aCols[_nX,_nPosPTAB]) - aCols[_nX,_nPosDesU]
	EndIf
Next _nX

// Distribui a porcentagem do desconto dado no total, para os itens de servico
If !Empty(_nDescLoj)
	_nPorcDesc := ROUND(_nDescLoj/_nSomaTudo,2)
	For _nX    := 1 TO LEN(_aMtz)
		// Pula os itens de mercadoria
		If _aMtz[_nX,1] != _cCodEnv
			LOOP
		EndIf
		
		_nAux  := ROUND(_aMtz[_nX,5] * _nPorcDesc,2)
		_nDif  += _nAux
		_aMtz[_nX,5] -= _nAux
	Next _nX
	
	// Se nao tem item de mercadorias, distribui a sobra do desconto nos envelopes
	If Empty(_nSomaMerc) .AND. (_nDesconto-_nDif)<>0
		_nDesconto -= _nDif
		For _nX    := 1 TO LEN(_aMtz)
			// Pula os itens de mercadoria
			If _aMtz[_nX,1] != _cCodEnv
				LOOP
			EndIf
			
			// Tenta colocar a diferenca do desconto no envelope
			If _aMtz[_nX,5] > _nDesconto
				_aMtz[_nX,5] -= _nDesconto
				_nDif      := 0
				_nDesconto := 0
				EXIT
			Else
				_nDif        := _aMtz[_nX,5] - 0.01
				_aMtz[_nX,5] := 0.01
			EndIf
			
			_nDesconto -= _nDif
		Next _nX
	EndIf
	
EndIf

// Diminui do desconto total da venda, o valor ja distribuido nos envelopes
_nDesconto -= _nDif
_nDescLoj  := _nDesconto

// Verifica se o desconto no total da venda eh maior que a soma de todos os itens de mercadoria
// e entao re-distribui nos itens de envelope
If (_nSomaMerc - _nDescLoj) < 0.01 .AND. !Empty(_nSomaMerc) .AND. !Empty(_nDescLoj)
	
	// Valor do desconto que deve ser redistribuido entre os envelopes
	_nDesconto := (_nDescLoj - _nSomaMerc) + 0.01
	
	// Acerta o desconto total da venda
	_nDescLoj  -= _nDesconto
	
	// Ira armazenar a diferenca
	_nDif      := 0
	
	For _nX := 1 TO LEN(_aMtz)
		// Pula os itens de mercadoria
		If _aMtz[_nX,1] != _cCodEnv
			LOOP
		EndIf
		
		// Tenta colocar a diferenca do desconto no envelope
		If _aMtz[_nX,5] > _nDesconto
			_aMtz[_nX,5] -= _nDesconto
			EXIT
		Else
			_nDif        := _aMtz[_nX,5] - 0.01
			_aMtz[_nX,5] := 0.01
		EndIf
		
		_nDesconto -= _nDif
	Next _nX
EndIf

// Monta o novo ACOLs
aCols := {}
For _nX := 1 TO LEN(_aMtz)
	If _aMtz[_nX,1] != _cCodEnv
		AADD(aCols,_aMtz[_nX])
	Else
		AADD(aCols,ARRAY(nUsado+1))
		aCols[LEN(aCols),_nPosProd]   := _aMtz[_nX,1]
		aCols[LEN(aCols),_nPosDescr]  := _aMtz[_nX,2]
		aCols[LEN(aCols),_nPosTES]    := _aMtz[_nX,3]
		aCols[LEN(aCols),_nPosQuant]  := _aMtz[_nX,4]
		aCols[LEN(aCols),_nPosPTab]   := _aMtz[_nX,5]
		aCols[LEN(aCols),_nPosEnvelo] := _aMtz[_nX,6]
		aCols[LEN(aCols),_nPosDesU]   := 0.00
		aCols[LEN(aCols),nUsado+1]    := .F.
	EndIf
Next _nX
N := LEN(aCols)

aReceb := ACLONE(aRecebAnt)

Return NIL       
