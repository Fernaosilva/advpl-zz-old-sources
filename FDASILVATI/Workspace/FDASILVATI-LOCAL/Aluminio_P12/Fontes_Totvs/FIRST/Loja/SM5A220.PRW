#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM5A220.CH"
#INCLUDE "SDIC.CH"

#DEFINE _PICTURE	13

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o   ³ SM5A220	³ Autor ³ Sergio Silveira/Daniel³ Data ³01/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o³ Venda consumidor final ( loja )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ SM5A220()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ ExpL1 - .T.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM5A220()

Local aArea			:= GetArea() // Grava Area Atual
Local aRotina		:= {{ STR0002, "AxPesqui", 1},;		// "Pesq."
						{ STR0149, "AxVisual", 2},;		// "Visualizar"
						{ STR0003, "LjAtende", 3}}		// "Atendimento"

Local cLock 		:= cUsuario()
Local lRet	      := .T.   
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o status da gaveta ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjSetGet( "NHDLGAVETA", -1 ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o controle via LockByName para evitar que um usuário acesse       ³
//³ 2 vezes uma rotina que use os periféricos de automação, evitando assim³
//³ a concorrência dos mesmos.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LockByName( cLock )                                                    
	Mbrowse("SL1",STR0163,aRotina) // "Vendas" 
Else 
	lRet := .F.	
	Help( "2", "DUPCAIXA", STR0179 ) //"Nao e permitido a um unico caixa vender em mais de uma sessao do sistema ao mesmo tempo"
EndIf

RestArea(aArea) // Restaura a Area Anterior 	
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjAtende  ³ Autor ³ Sergio Silveira/Daniel³ Data ³01/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Antendimento da Venda                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First da funcao Lj220ate      ³±±
±±³          ³      ³        ³do SIGALOJA                                 ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAtende(cAlias, nReg, nOpcx)

Local aArea      	:= GetArea() // Grava a Area Atual
Local aTabConv  	:= {}
Local aCRec       := {}

Local cCaixa	 	:= xNumCaixa()
Local cOrcam	 	:= CriaVar("SL1","L1_NUM", .T.)
Local cHora      	:= Left( Time(), 5 ) 
Local cNumSX8	 	:= ""
Local cProduto	 	:= Space(Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1")))
Local cLocal	 	:= Space(2)
Local cDescrProd 	:= Space(50)
Local cSimbMoeda 	:= Alltrim(GetMv("MV_SIMB1"))
Local cLjArq  		:= Space(8)

Local cTmpProd  	:= Space(Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1")))
Local cFotoImp   	:= "FISCAL1"
Local cBuffer     := ""      
Local cPorta		:= ""
Local cImpressora	:= ""
Local cMoeda

Local dData      	:= dDataBase

Local lTeclouF4 	:= .F.
Local lTeclouF5 	:= .F.
Local lTeclouF6 	:= .F.
Local lTeclouF7 	:= .F.
Local lTeclouF8 	:= .F.
Local lTeclouF9 	:= .F.
Local lTeclouF2		:= .F.
Local lTeclouF11	:= .F.
Local lTeclouF12	:= .F.
Local lContinua   := .T.
Local lRet       	:= .F.
Local lLog1       := Subs(LJGetProfile("LOGERRO"),1,1) == "S"	// Tem Log de Erro
Local lQuant      := .F. 
Local lCheckAlm 	:= .T.

Local nVlrUnit   	:= 0.00
Local nVlrIpi    	:= 0.00
Local nQuant	 	:= 1.00
Local nTmpQuant  	:= 1.00 
Local nQtdResult  := 1.00
Local nDescItem  	:= 0.00
Local nVlrTot	 	:= 0.00
Local nPreco	 	:= 0.00
Local nVlrTotItem	:= 0.00
Local nAltura	 	:= 30
Local nItem 	 	:= 0
Local nPerDesItem	:= 0
Local nVez		 	:= 1
Local nPassos	 	:= 1
Local nRecNo	 	:= 0
Local nOrd		 	:= 0
Local nRet 		 	:= 0
Local nHandle     := 0
Local nPosDot     := 0 
Local nX          := 0 
Local nLoop       := 0                  
Local nSaveSX8    := 0 
Local nTamProd    := Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis para objetos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oCaixa
Local oOrcam
Local oData
Local oHora
Local oFotoProd
Local oProduto
Local oDescrProd
Local oQuant
Local oDescItem
Local oVlrTot
Local oVlrUnit
Local oVlrTotItem
Local oTmpProd
Local oTmpQuant
Local oPerDesItem
Local oX
Local oSimb1
Local oSimb2
Local oSimb3
Local oUp_Foto
Local oFnt
Local oFnt1
Local oFnt2
Local oFnt3
Local oFnt4
Local oFnt5
Local oFnt6
Local oFnt7
Local oFonte 
Local oCbx
Local oNome 
Local oMainWnd := GetMainWnd()
Local oBut1 
Local oBut2 
Local oBut3 
Local oBut4 
Local oBut5 
Local oBut6 
  
Private dDataCN    := dDataBase
Private aPgtos     := {}

Private aIcms	    := {}
Private lTroca     := .F.
Private lVlrFSD    := .T.	  // Indica se o valor do frete sera lancado no total da venda (Por default sempre serah)

Private cNumCupFis := Space(FieldDic("L1_DOC",SD_FSIZE,"SL1"))
Private cConfCli   := GetMv("MV_CONFCLI")

Private nTxJuros   := 0
Private nVlrFSD    := 0
Private nVlrTxDesc := 0
Private npValISS   := 0
Private nHdlECF    := 1
Private nacRetIcms := 0  								// Variavel Para Acumulo de Icms Retido
Private nMoedaCor  := 1
   
Private oPgtos
Private oBtnOk
Private oBtnCan
Private oBtnVen
Private oBtnCli

//HOMOLOGACAO: Criar a array aReceb utiliza por toda a rotina TEF
Private aReceb 	:= {{Ctod("  /  /  "),0,Space(15),CriaVar("SL4","L4_ADMINIS"),"",;
CriaVar("SL4","L4_AGENCIA"),CriaVar("SL4","L4_CONTA"),CriaVar("SL4","L4_RG"),CriaVar("SL4","L4_TELEFON"),.F.,nMoedaCor,;
"","","",CriaVar("SL4","L4_CGC"),"",;
CriaVar("SL4","L4_SERCHQ"),CriaVar("SL4","L4_COMP")}}

Private cRegISS	   := "N"       // controla se ocorreu registro de itens de serviço - "N" nenhum item,
							  				// "S" - so itens de servico, "T" - um ou mais itens de ICMS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  ****** Descric„o do ARRAY aRECEB	 *******    ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³Dimensoes  ³ Descric„o                          ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ 	  1	  ³ Data de Pagamento                  ³
//³ 	  2	  ³ Valor                              ³
//³ 	  3	  ³ Forma de Pgto ( Dinheiro,Cheques   ³
//³ 	  4	  ³ Administradora                     ³
//³ 	  5	  ³ Numero do Cartao / Cheque          ³
//³ 	  6	  ³ Agencia  - Cheque                  ³
//³ 	  7	  ³ Conta		  - Cheque              ³
//³ 	  8	  ³ Rg			  - Cheque              ³
//³ 	  9	  ³ Telefone - Cheque                  ³
//³ 	 10	  ³ Cheque de Terceiros                ³
//³ 	 11	  ³ Moeda                              ³
//³      12   ³ Mes abertura da Conta              ³
//³      13   ³ Ano abertura da Conta              ³
//³      14   ³ Tipo de Cheque (Fis/Jur)           ³
//³      15   ³ CGC/CPF                            ³
//³      16   ³ Nome do Cliente                    ³
//³      17   ³ Série do Cheque                    ³
//³      18   ³ Compensacao do Cheque              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private lVendaRapida := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ e Verifica se o Caixa e de Cupom Fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cNumPdv := Space(10)
Private aTabelas:= {{"1",0},;
{"2",0},;
{"3",0} }

Private oDlgRapid
Private cCndPgt 	:= ''

//HOMOLOGACAO: Controle de Cupom Fiscal cancelado devido a problemas com o TEF
Private lCancelado 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se localiza esta estacao no cadastro            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua 
	lContinua := LjChkStation()  
EndIf

If lContinua        
  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se eh fiscal                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lFiscal := LJProFile(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as aliquotas                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFiscal
		aIcms := LjMsgRun(STR0115,,{|| aIcms:=LjSetAliq() },CLR_HRED ) // Aguarde, verificando a impressora fiscal...
	EndIf
EndIf 	
	
//cNumSX8 := nSaveSX8 

Private lGaveta := !empty(LjGetStation("GAVETA")) 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida a série ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .And. !LjVldSerie()
	lContinua := .F.
EndIF                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe redução Z pendente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .And. lFiscal
	cBuffer := Space(5)
	nRet := IFStatus( nHdlECF, '8', cBuffer )
	If nRet == 10
		MsgStop(OemToAnsi(STR0128))
		lContinua := .F. 
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a data de fechamento de estoque                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua 
	lContinua := ValDataEst("SD2", dDataBase(), "")
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a situacao do papel e a data do ECF                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .And. ( ! CheckPaper() .or. ! CheckIFData() ) 
	lContinua := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao para ver se ‚ caixa, se est  aberto, etc... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua 
	lContinua := Lj220ChkVe()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao que valida o cadastro das categorias financeiras ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua 
	lContinua := LjValCat() 
EndIf 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existem condicoes de pagamento cadastradas        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua 
	lContinua := LjCondPag( .T. )
	If !lContinua
		Help(2,"NOCONDCAD", STR0173 ) //"Não existem condicoes de pagamento cadastradas."
	EndIf 
EndIf 	

If lContinua

	Private lLogRecupera	:= .F.					// Indica se o log de recuperacao foi criado na venda atuall
	Private nDescLog    	:= 0
	Private aCloaCols   	:= {}
	Private aColsItem   	:= {}
	Private cBConta     	:= CriaVar("SL2","L2_BCONTA")
	
	Private aItensTela  	:= {}
	Private aItensVenda 	:= {}
	Private aItensExc   	:= {}
	Private lUsaFoto    	:= .F.
//	Private lEditaList  	:= .F.
	Private lGravou     	:= .F.
	Private lDescItem   	:= .F.
	Private lTabela     	:= .T.
	Private lFinaliza   	:= .F.
	Private cPictL2Q
	Private cItemFita   	:= ""
	Private cTabPad     	:= Iif(GetMv("MV_TABPAD") $ "1ş2ş3",GetMv("MV_TABPAD"),"1")
	Private nCheck      	:= Iif(lFiscal,1,2)
	Private lCheck      	:= .F.
	Private oListFita
	Private nPosItem    	:= 1
	Private nPosQuant   	:= 2
	Private nPosProd    	:= 3
	Private nPosVlrTot  	:= 4
	Private nPosDescr   	:= 5
	Private nPosDesc    	:= 6
	Private nPosPerDes  	:= 7
	Private nPosVlrUni  	:= 8
	Private nPosLocal   	:= 9
	Private nPosTes   	:= 10
	Private nPosUM     	:= 11
	Private nPosTipo    	:= 12
	Private nPosIcms    	:= 13
	Private nPosIpi     	:= 14
	Private nPosIss    	:= 15
	Private nPosCF     	:= 16
	Private nPosTabela  	:= 17
	Private nPosBsIcms  	:= 18
	Private nPosPrcTab  	:= 19
	Private nPosBsIpi   	:= 20
	Private nPosBsIss   	:= 21
	Private nPosBConta  	:= 24
	Private nPosVlRat   	:= 25
	Private nPosSubTrib 	:= 26
	
	Private cNumNota    	:= Space(FieldDic("L1_DOC",SD_FSIZE,"SL1"))
	Private cSerie      	:= Space(FieldDic("L1_SERIE",SD_FSIZE,"SL1"))
	Private lCliente    	:= .T.
	Private lExclui     	:= .T.
	Private lVendedor   	:= .T.
	Private nCheques    	:= 0
	Private nFinanciado 	:= 0
	Private nConvenio   	:= 0
	Private nDinheiro   	:= 0
	Private nTroco      	:= 0
	Private nVales      	:= 0
	Private nValorDebi  	:= 0
	Private nOutros     	:= 0
	Private nCartao     	:= 0
	Private nValorBase  	:= 0
	Private nTotalDesc  	:= 0
	Private nTotalAcrs  	:= 0
	Private nTotalPerD  	:= 0
	Private nParcelas   	:= 1
	Private nCartDebito 	:= 0
	Private cCondicao   	:= ""
	Private cFormaPg    	:= ""
	Private nEntrada    	:= 0
	Private aParcelas   	:= {}
	Private nPago       	:= 0
	Private nJuros      	:= 0
	Private nPercent    	:= 0
	Private nDesconto   	:= 0
	Private lDescCond   	:= .F.
	Private cGaranch    	:= ""
	Private nOrdProd    	:= 0
	Private nOrdQtd	    	:= 0
	Private cOrcamen    	:= cOrcam
	Private cCartao     	:= Space(3)
	Private cSimbCheq   	:= "2"
	Private cInfProBal	:= ""
	Private cCliente
	
	Private nDecimais
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atribuicao de variveis que serao utilizadas no Roteiro ³
	//³ de calculo dos impostos para os paises do MercoSul...  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private cCalcImpV		:= GetMV("MV_GERIMPV")
	// Private nMoedaCor		:= 1
	Private aMoeda			:=	{}
	Private oTaxaMoeda,nTaxaMoeda := 1      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega a porta e a impressora fiscal                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPorta		:= LjGetStation("PORTIF")
	cImpressora	:= LJGetStation("IMPFISC")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ordem de digitacao do produto x quantidade                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nOrdProd := 1
	nOrdQtd  := 2
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o numero do orcamento ja existe                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL1->(DbSetOrder(1))
	While SL1->(DbSeek(cOrcam))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se ja existe orcamento na base, confirma o numero                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ConfirmSXE() 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem um novo numero                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cOrcam := GetSxENum("SL1","L1_NUM")
	EndDo 
	
	cNumSX8	:= cOrcam
	cOrcamen := cOrcam
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ ******  Descric„o do ARRAY aParcelas  ******** ³
	ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	³ Dimensoes  ³ Descric„o                         ³
	ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	³   1        ³ Data de Pagamento                 ³
	³   2        ³ Valor                             ³
	³   3        ³ Forma de Pgto                     ³
	³   4        ³ Administradora                    ³
	³   5        ³ Numero do Cartao / Cheque         ³
	³   6        ³ Agencia - Cheque                  ³
	³   7        ³ Conta - Cheque                    ³
	³   8        ³ Rg - Cheque                       ³
	³   9        ³ Telefone - Cheque                 ³
	³  10        ³ Cheque de Terceiros               ³
	³  11        ³ Moeda                             ³
	³  12        ³ Compensacao                       ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	
	cCliente := PadR(GetMv("MV_CLIPAD"),FieldDic("A1_PESSOA",SD_FSIZE,"SA1"))
	
	Private cCliAnt  := ""

	SA1->( dbSetOrder(1) ) 
	If !SA1->( MsSeek(cCliente) ) 
		CriaCliPad()
	ElseIf cPaisLoc == "SAL"
	   lCredFisc  := SA1->A1_TIPO $ "1|4"	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o Vendedor como o padrao definido no parametro ³ - RETIRADO - não tera controle de vendedor
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/*Private cVendLoja 	:= Iif( Len(GetMv("MV_VENDPAD")) <= 6,GetMv( "MV_VENDPAD" )+Space(6-Len(GetMv("MV_VENDPAD"))),Space(6))
	dbSelectArea("SA3")
	dbSetOrder(1)                     
	If !dbSeek(cVendLoja)
		ljCriaCli("vend")
	EndIf
	*/

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Construcao da Janela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DEFINE MSDIALOG oDlgRapid FROM 1,1 TO 453,637 TITLE OemtoAnsi(STR0001) PIXEL OF oMainWnd 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Defini‡ao de fontes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nPosDot := At(".",PesqPict("SL1","L1_DESCONT",_PICTURE,nMoedaCor))
	If nPosDot == 0
		nDecimais := 0
	Else
		nDecimais := Rat("9",PesqPict("SL1","L1_DESCONT",_PICTURE,nMoedaCor)) - nPosDot
	EndIf

	DEFINE FONT oFnt   NAME "ARIAL"         SIZE 19,34 	BOLD   //Largura x Altura
	DEFINE FONT oFnt1  NAME "ARIAL"         SIZE 9,18 		BOLD
	DEFINE FONT oFnt2  NAME "ARIAL"         SIZE 11.5,22 	BOLD
	DEFINE FONT oFnt3  NAME "ARIAL" BOLD
	DEFINE FONT oFnt4  NAME "COURIER NEW" 
	DEFINE FONT oFnt6  NAME "ARIAL"         SIZE 7,18		BOLD
	DEFINE FONT oFnt7  NAME "COURIER NEW" 	 SIZE 7,14
	
   DEFINE FONT oFonte NAME "Arial" BOLD
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Timer para atualizacao do horario a cada 10 segundos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oTimer := TTimer():New( 10000,{|| ChgHora(oHora,@cHora) }, oDlgRapid )
	oTimer:Activate() 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Status sobre o caixa, or‡amento, data, etc... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                  
	
	@ 18, 09 SAY STR0080 of oDlgRapid PIXEL  // Caixa 
	
	@ 25, 09 TO  27,69   of oDlgRapid PIXEL 
	
	@ 29, 09 SAY oCaixa  VAR cCaixa SIZE 60,10 OF oDlgRapid PIXEL PICTURE	"@!" FONT oFnt2 COLOR CLR_BLUE  
	
	@ 18, 73 SAY STR0081 of oDlgRapid PIXEL  // Venda 
	
	@ 25, 73 TO  27, 133 of oDlgRapid PIXEL 
	
	@ 29, 73 SAY oOrcam  VAR cOrcam SIZE 60,10 OF oDlgRapid PIXEL PICTURE	"@!" FONT oFnt2 COLOR CLR_BLUE
	
	@ 25,137 TO  27, 197 of oDlgRapid PIXEL 
	
	@ 18,137 SAY STR0082 OF oDlgRapid PIXEL  // Data
	
	@ 29,137 SAY oData   VAR dData  SIZE 60,10 OF oDlgRapid PIXEL PICTURE	"@!" FONT oFnt2 COLOR CLR_BLUE
	
	@ 18,200 SAY STR0083 of oDlgRapid PIXEL  // Hora
	                                  
	@ 25,200 TO  27, 260 of oDlgRapid  PIXEL 
	                     
	@ 29,200 SAY oHora   VAR cHora  SIZE 60,10 OF oDlgRapid PIXEL PICTURE	"@!" FONT oFnt2 COLOR CLR_BLUE
	
	cPictL2Q := "@E 999.99"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quantidade alterada pelo operador             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                     
	
	@ 46, 09 SAY STR0084 OF oDlgRapid PIXEL // Quantidade
	
	@ 55, 09 MSGET oTmpQuant VAR nTmpQuant SIZE 52,10 OF oDlgRapid PIXEL	PICTURE cPictL2Q 	VALID (lRet := LJ220Quant( @nQuant, @nTmpQuant, @oTmpQuant,oQuant,oTmpProd))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ¡tens de venda do cupom. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                       
	
	@ 045,158 SAY STR0094 SIZE 20,08 OF oDlgRapid PIXEL 	// Ticket
	
	@ 055,160 LISTBOX oListFita VAR cItemFita SIZE 160,110 OF oDlgRapid ITEMS aItensTela COLOR CLR_HBLUE, CLR_WHITE PIXEL 
	
	oListFita:SetFont(oFnt4)
	//oListFita:bGotFocus := { || If(!lEditaList, SetFocus(oTmpProd:hWnd),) }
	
	// TESTE
	
	oListFita:bGotFocus  := { || SetFocus(oTmpProd:hWnd) }	
	oListFita:bLostFocus := { || oTmpProd:Refresh() }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega a tabela de conversÆo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CarTabCon(@aTabConv)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Get do produto ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 46, 73 SAY STR0085 OF oDlgRapid PIXEL // C¢digo do Produto
	
	@ 55, 73 MSGET oTmpProd  VAR cTmpProd SIZE 74,10 OF oDlgRapid PIXEL;
		PICTURE PesqPict("SB1","B1_CODPROD",Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1")),nMoedaCor) F3 "SB1" ;
		VALID ValProduto(oProduto,;
								cBConta,;
								@cProduto,;
								@nPreco,;
								@cDescrProd,;
								@nVlrUnit,;
								oDescrProd,;
								oVlrUnit,;
								@cTmpProd,;
								oTmpProd,;
								@nQuant,;
								oQuant,;
								@nVlrTotItem,;
								oVlrTotItem,;
								oFotoProd,;
								@cLocal,;
								@nDescItem,;
								@nVlrTot,;
								oVlrTot,;
								@nAltura,;
								@nItem,;
								@nPerDesItem,;
								@nPassos,;
								@lQuant,;
								@cFotoImp,;
								oListFita,;
								oTmpQuant,;
								@nTmpQuant,;
								oDlgRapid,;
								@lTeclouF5,;
								@lTeclouF6,;
								@lTeclouF7,;
								@lTeclouF9,;
								@lTeclouF2,;
								@lTeclouF11,;
								@lTeclouF12,;
								@lTeclouF8,;
								cOrcam,;
								cCliente,;
								@nVlrIpi,;
								@oCbx,;
								@nQtdResult, @lCheckAlm) HASBUTTON
		
	oTmpProd:SetConvKey( aTabConv )
	oDlgRapid:bGotFocus :={|| SetFocus(oTmpProd:hWnd) }
	
	aCRec := LjRecLog(cOrcam) 		// Log de Recuperacao
	If Len(aCRec[1]) >= 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incrementa os Itens de Venda ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nLoop := 1 to Len(aCRec)
			AcumulaItem(aCRec[nLoop][nPosBConta],aCRec[nLoop][nPosProd],;
			aCRec[nLoop][nPosQuant],aCRec[nLoop][nPosDesc],aCRec[nLoop][nPosVlrUni],@nVlrTot,;
			@nVlrTotItem,@nAltura,aCRec[nLoop][nPosDescr],@nItem,aCRec[nLoop][nPosPerDes],;
			aCRec[nLoop][nPosVlrUni],aCRec[nLoop][nPosLocal],@nPassos,@nVlrIpi)
		Next nLoop 
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Informa‡äes sobre o produto atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	
	@	82 , 09 SAY STR0087  OF oDlgRapid PIXEL // C¢digo
	@  88 , 09 TO  88,69     OF oDlgRapid PIXEL 
	
	@  90 , 09 SAY oProduto VAR cProduto   SIZE  91,10 OF oDlgRapid PIXEL PICTURE PesqPict("SB1","B1_CODPROD",nTamProd) FONT oFnt1 COLOR CLR_BLUE
	
	@ 102 , 09 SAY STR0088  OF oDlgRapid PIXEL // Descricao 
	@ 108 , 09 TO  108,152   OF oDlgRapid PIXEL 
	
	@ 110 , 09 SAY oDescrProd  VAR cDescrProd SIZE 140,20 OF oDlgRapid PIXEL FONT oFnt2 COLOR CLR_BLUE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quantidadade X Preco              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 135, 09 SAY STR0089 OF oDlgRapid PIXEL // Quantidade X Preco 
	
	@ 141, 09 TO 131,152  OF oDlgRapid PIXEL 
	
	@ 143, 09 SAY oQuant      VAR nQtdResult    SIZE 48,10 OF oDlgRapid PIXEL	PICTURE cPictL2Q RIGHT FONT oFnt1 COLOR CLR_BLUE
	
	@ 143, 60 SAY oX VAR "X"                    SIZE 10,10 OF oDlgRapid PIXEL	FONT oFnt1 COLOR CLR_BLUE
	
	@ 143, 67 SAY oSimb1      VAR cSimbMoeda    SIZE 15,10 OF oDlgRapid PIXEL	FONT oFnt6 COLOR CLR_BLUE
	
	@ 143, 86 SAY oVlrUnit    VAR Transform(nVlrUnit,PesqPict("SL2","L2_VLRITEM",_PICTURE,nMoedaCor)) SIZE 66,10 OF oDlgRapid PIXEL RIGHT FONT oFnt1 COLOR CLR_BLUE
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Total do Item                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 156, 09 SAY STR0090    OF oDlgRapid PIXEL // Total Item
	@ 162, 09 TO 152,152     OF oDlgRapid PIXEL 	
	
	@ 165, 09 SAY oSimb2      VAR cSimbMoeda    SIZE 20,10 OF oDlgRapid PIXEL FONT oFnt2 COLOR CLR_BLUE
		
	@ 165, 82 SAY oVlrTotItem VAR Transform(nVlrTotItem,PesqPict("SL2","L2_VLRITEM",_PICTURE,nMoedaCor)) SIZE 70,10 OF oDlgRapid PIXEL RIGHT FONT oFnt2 COLOR CLR_BLUE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bitmap da impressora fiscal com o timer para a anima‡Æo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVez := 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Simbolo da Moeda    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 185,160 SAY oSimb3 VAR cSimbMoeda SIZE 20,10 OF oDlgRapid PIXEL	FONT oFnt2 COLOR CLR_BLUE
	
	/*	If lUsaFoto // RETIRADO - Não possui a função ShowBitMap
		@ 147 , 05 REPOSITORY oFotoProd SIZE 70,70 PIXEL OF oDlgRapid
		oFotoProd:SetColor(GetSysColor(15),GetSysColor(15))
		oFotoProd:lStretch := .T.
		oFotoProd:lVisible := .T.
		ShowBitMap(oFotoProd,"LOJAWIN")
	EndIf*/
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valor total a pagar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 172,159 SAY STR0093 OF oDlgRapid PIXEL // Total parcial	
	@ 180,159 TO 180,322  OF oDlgRapid PIXEL 
	
	@ 182,175 SAY oVlrTot VAR Transform(nVlrTot,PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor)) SIZE 148,15 OF oDlgRapid PIXEL RIGHT FONT oFnt COLOR CLR_HRED
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados do cliente e vendedor   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   @ 202, 160 SAY oNome PROMPT "" SIZE  250,08 OF oDlgRapid PIXEL FONT  oFonte COLOR CLR_HBLUE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a janela             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ220ImpCli( cCliente, oNome )        
	
//	LJ220ImpVen( oDlgRapid, cVendLoja ) // RETIRADO - NÃO ESTÁ FAZENDO CONTROLE DE VENDEDOR
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao das teclas especiais para encerrar, conceder desconto	³
	//³ no item, Editar o listbox com os itens e digitacao da quantidade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                           
	bF4TabPreco := { || If( lTabela, ( lTeclouF4 := .T.,LjTabPrec(oTmpProd,cTmpProd)),NIL )}
	SetKey(VK_F4, bF4TabPreco )
	
	                          
	bF5Finaliza := { |nKey| lTeclouF5 := .T. , Iif(lFinaliza,;
					(Iif(lLog1,(LjGrLog(@nHandle,cOrcam,@cLjArq,cImpressora,cPorta)),.T.) , FinalizaVenda(@cCaixa,@cOrcam,;
					@cNumSX8,@cProduto,@cDescrProd,@cTmpProd,@nVlrUnit,@nQuant,;
					@nTmpQuant,@nDescItem,@nVlrTot,@nPreco,@nVlrTotItem,@nAltura,;
					@nItem,@nPerDesItem,oCaixa,oOrcam,oProduto,oDescrProd,;
					oQuant,oVlrTot,oVlrUnit,oVlrTotItem,oTmpProd,;
					oTmpQuant, oX, oSimb1,oSimb2,oSimb3, @nPassos, oDlgRapid,;
					oFotoProd,nKey,@oCbx,@cMoeda,@lTeclouF4,@lTeclouF5,@lTeclouF6,;
					@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF2,@lTeclouF11,@lTeclouF12,nSaveSx8)),),;
					Iif(lLog1,LjDelLog(nHandle,aCloaCols,aColsItem,cLjArq,Strzero(Val(cOrcam)-1,6),nDescLog,cCliente),.T.) }
	SetKey(VK_F5, bF5Finaliza )  
	
	bF6DescItem := { || If(LjProfile( 8 ), (lTeclouF6:= .T.,Iif(!Empty(aItensVenda) .And. lDescItem,;
					(L220DescItem(@nDescItem,@nVlrUnit,@nVlrTotItem,oVlrUnit,;
					oVlrTotItem,@nPerDesItem,oPerDesItem,aItensVenda[Len(aItensVenda)][2],oDescItem,;
					cDescrProd, @nAltura, @nVlrTot, oVlrTot, @nPassos, oDlgRapid, cTmpProd, oTmpProd),	),)),Nil) }
					
	SetKey(VK_F6, bF6DescItem )
	
	bF8AltQuant := { || lTeclouF8:=.T.,lQuant := .T. , Lj220Active(@oTmpQuant),;
					nVlrTotItem := 0, oVlrTotItem:Refresh(),;
					nVlrUnit 	:= 0, oVlrUnit:Refresh(),;
					nQuant 		:= 1, oQuant:Refresh() }
	
	SetKey(VK_F8, bF8AltQuant )
                             
	bF9ExclItem := { || LjExclItVd(oVlrTot, @nVlrTot, @nItem, @nAltura, @nPassos,oDlgRapid, @nVlrUnit, @nVlrTotItem,;
				@cCaixa, @cOrcam, @cNumSX8, @cProduto, @cDescrProd, @cTmpProd, @nQuant, @nTmpQuant, @nDescItem,;
				@nPreco, @nPerDesItem,oCaixa,oQuant,oVlrUnit,oVlrTotItem, oTmpProd,oTmpQuant,oFotoProd,;
				@lTeclouF4, @lTeclouF5,@lTeclouF6, @lTeclouF7, @lTeclouF8, @lTeclouF9, @lTeclouF2, @lTeclouF11, @lTeclouF12,nSaveSx8,oOrcam,oProduto,oDescrProd ) }

	SetKey(VK_F9, bF9ExclItem )
				
                    
	bF11TrocaCli := { || If( lCliente, ( lTeclouF11 := .T.,LjCliente(oDlgRapid),LJ220ImpCli( cCliente, oNome ) ), NIL ) }
	SetKey(VK_F11, bF11TrocaCli )  
	
	bF2AlmPad := { || lTeclouF2 := .T.,LjAlmPadr(oDlgRapid,@cLocal,@lCheckAlm) } 
	SetKey(VK_F2, bF2AlmPad )
	
//	If(lVendedor,SetKey(VK_F12,{ || lTeclouF12 := .T.,Lj220Vendedor(oDlgRapid)}),Nil) //Retirado - não irá usar Vendedor
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cancelamento de Cupom fiscal Ctrl + F ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey(6,{ || If( lFiscal, LjExcVenda('SL1',,2), NIL ) } )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
	//³Sangria				      Ctrl + G      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey(7,{ || LjSangria('SA6',,) })
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
	//³Troco de caixa     	      Ctrl + H   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey(8,{ || LjEntTroco('SA6',,) })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa a Dialog                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os botoes de atalho             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	
	oBut1:= TBITMAP():Create(oDlgRapid)
	oBut1:cName := "oBut1"
	oBut1:cCaption := "oBut1"
	oBut1:nLeft  := 655
	oBut1:nTop   := 110
	oBut1:nWidth := 40
	oBut1:nHeight := 30
	oBut1:lShowHint := .T.
	oBut1:lReadOnly := .F.
	oBut1:Align := 0
	oBut1:lVisibleControl := .T.
	oBut1:cResName := "F2" 
	oBut1:lStretch := .T.
	oBut1:lAutoSize := .F.  
	oBut1:cToolTip := "Troca de armazem"   
	oBut1:bLClicked  := bF2AlmPad                       
	
	@ 58, 352 SAY "Troca armazem" of oDlgRapid PIXEL  

	oBut2:= TBITMAP():Create(oDlgRapid)
	oBut2:cName := "oBut2"
	oBut2:cCaption := "oBut2"
	oBut2:nLeft  := 655
	oBut2:nTop   := 150
	oBut2:nWidth := 40
	oBut2:nHeight := 30
	oBut2:lShowHint := .T.
	oBut2:lReadOnly := .F.
	oBut2:Align := 0
	oBut2:lVisibleControl := .T.
	oBut2:cResName := "F4" 
	oBut2:lStretch := .T.
	oBut2:lAutoSize := .F.  
	oBut2:cToolTip := "Tabela de precos"   
	oBut2:bLClicked  := bF4TabPreco                   
	
	@ 78, 352 SAY "Tabela de precos" of oDlgRapid PIXEL  	

	oBut3:= TBITMAP():Create(oDlgRapid)
	oBut3:cName := "oBut3"
	oBut3:cCaption := "oBut3"
	oBut3:nLeft  := 655
	oBut3:nTop   := 190
	oBut3:nWidth := 40
	oBut3:nHeight := 30
	oBut3:lShowHint := .T.
	oBut3:lReadOnly := .F.
	oBut3:Align := 0
	oBut3:lVisibleControl := .T.
	oBut3:cResName := "F5" 
	oBut3:lStretch := .T.
	oBut3:lAutoSize := .F.  
	oBut3:cToolTip := "Finaliza Venda"
	oBut3:bLClicked  := bF5Finaliza                       

	@ 98, 352 SAY "Finaliza Venda" of oDlgRapid PIXEL  		

	oBut4:= TBITMAP():Create(oDlgRapid)
	oBut4:cName := "oBut4"
	oBut4:cCaption := "oBut4"
	oBut4:nLeft  := 655
	oBut4:nTop   := 230
	oBut4:nWidth := 40
	oBut4:nHeight := 30
	oBut4:lShowHint := .T.
	oBut4:lReadOnly := .F.
	oBut4:Align := 0
	oBut4:lVisibleControl := .T.
	oBut4:cResName := "F6" 
	oBut4:lStretch := .T.
	oBut4:lAutoSize := .F.  
	oBut4:cToolTip := "Desconto no item" 
	oBut4:bLClicked  := bF6DescItem                          
	
	@ 118, 352 SAY "Desconto / Item" of oDlgRapid PIXEL  			

	oBut5:= TBITMAP():Create(oDlgRapid)
	oBut5:cName := "oBut5"
	oBut5:cCaption := "oBut5"
	oBut5:nLeft  := 655
	oBut5:nTop   := 270
	oBut5:nWidth := 40
	oBut5:nHeight := 30
	oBut5:lShowHint := .T.
	oBut5:lReadOnly := .F.
	oBut5:Align := 0
	oBut5:lVisibleControl := .T.
	oBut5:cResName := "F8" 
	oBut5:lStretch := .T.
	oBut5:lAutoSize := .F.  
	oBut5:cToolTip := "Altera quantidade"   
	oBut5:bLClicked  := bF8AltQuant                             
	   
	@ 138, 352 SAY "Altera quantidade" of oDlgRapid PIXEL  				

	oBut6:= TBITMAP():Create(oDlgRapid)
	oBut6:cName := "oBut6"
	oBut6:cCaption := "oBut6"
	oBut6:nLeft  := 655
	oBut6:nTop   := 310
	oBut6:nWidth := 40
	oBut6:nHeight := 30
	oBut6:lShowHint := .T.
	oBut6:lReadOnly := .F.
	oBut6:Align := 0
	oBut6:lVisibleControl := .T.
	oBut6:cResName := "F9" 
	oBut6:lStretch := .T.
	oBut6:lAutoSize := .F.  
	oBut6:cToolTip := "Cancelamento de itens"   
	oBut6:bLClicked  := bF9ExclItem                                    
	
	@ 158, 352 SAY "Cancela itens" of oDlgRapid PIXEL  				
	
	If (nOrdProd < nOrdQtd)
		oTmpQuant:Disable()
		oTmpProd:SetFocus() 
	Else
		oTmpQuant:Enable()
		oTmpQuant:Refresh()
		lQuant:= .T.
	EndIf

	ACTIVATE MSDIALOG oDlgRapid ON INIT (L220ToolBar(@cCaixa,;
																	@cOrcam,;
																	@cNumSX8,;
																	@cProduto,;
																	@cDescrProd,;
																	@cTmpProd,;
																	@nVlrUnit,;
																	@nQuant,;
																	@nTmpQuant,;
																	@nDescItem,;
																	@nVlrTot,;
																	@nPreco,;
																	@nVlrTotItem,;
																	@nAltura,;
																	@nItem,;
																	@nPerDesItem,;
																	oCaixa,;
																	oOrcam,;
																	oProduto,;
																	oDescrProd,;
																	oQuant,;
																	oVlrTot,;
																	oVlrUnit,;
																	oVlrTotItem,;
																	oTmpProd,;
																	oTmpQuant,;
																	oDlgRapid,;
																	@cLocal,;
																	oX,;
																	oSimb1,;
																	oSimb2,;
																	oSimb3,;
																	@nPassos,;
																	oFotoProd,;
																	nSaveSx8,;
																	oNome,@lCheckAlm)) ;
								VALID LjConfExit( nSaveSx8 ) ON MOVE oDlgRapid:Move(0.1,0.1,,,.T.)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita as teclas de atalho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	SetKey(VK_F4, Nil)
	SetKey(VK_F5, Nil)
	SetKey(VK_F6, Nil)
	SetKey(VK_F7, Nil)
	SetKey(VK_F8, Nil)
	SetKey(VK_F9, Nil)
	SetKey(VK_F10, Nil)
	SetKey(VK_F11, Nil)
	SetKey(VK_F12, Nil)
	SetKey(1, Nil)
	SetKey(2, Nil)
	SetKey(3, Nil)
	SetKey(4, Nil)
	SetKey(5, Nil)
	SetKey(6, Nil)
	SetKey(7, Nil)
	SetKey(15, Nil)
	SetKey(19, Nil)
	SetKey(24, Nil)
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Area anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)                 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o ECF              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IfFechar(nHdlECF, cPorta)

Return lContinua

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AcumulaIte³ Autor ³ Fernando Godoy        ³ Data ³ 03/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adiciona em um array os produtos vendidos.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpC1 - Produto atual.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - .T.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³AcumulaItem do SIGALOJA                     ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcumulaItem(cBConta,cProduto,nQuant,nDescItem,nPreco,nVlrTot,;
			nVlrTotItem,nAltura,cDescrProd,nItem,nPerDesItem,nVlrUnit,;
			cLocal,nPassos,nVlrIpi,lCheckAlm)
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para armazenar caracteristicas do produto ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aTam			 := {,}
Local aExcecao     := {}

Local cTes         := ""
Local cUM          := ""
Local cTipo        := ""
Local cCF          := ""  
Local cB1_Ts
Local cUnit
Local cDesconto
Local cSituacao    := ""
Local cQuant       
Local cGRTRIB      := "" 
Local cRetorno     := ' '
Local cTotIt       := ""
Local cProdCod     := ""
Local cUnidMed     := " "
Local cTipoSolid   := "14"

Local lLog4        := Subs(LJGetProfile("LOGERRO"),4,1) == "S" // Tem Log de Recuperacao
Local lConfirmaFis := .T. //Telesp Celular

Local nIcms        := 0
Local nIpi         := 0
Local nIss         := 0
Local nBsIcms      := 0
Local nTamInt
Local nTamDec
Local nPICMRET
Local nItensT      := 0
Local nMargem      := 0
Local nVlIcmRet    := 0
Local nVlUniIcmRet := 0
Local nArredImp    := 2
Local nTamProd     := Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1"))

Local iRet         := 0


Default nDescItem  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incrementa um item para a venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItem ++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valor total da venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPICMRET := SB1->B1_PICMRET
cGRTRIB  := SB1->B1_GRTRIB

//Pega o valor do desconto para dar desconto no item nas impressoras
//fiscais que tem de passar o vlor do desconto junto com a impressão do item.
If lFiscal
	If Upper( ValType( nDescItem ) ) != "N"
		nDescItem := 0
	EndIf	
EndIf

// Posiciona o arquivo de produtos para o retorno correto da função LJICMSSol.	
SB1->(DBSetOrder(1))
SB1->(MsSeek(cProduto))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o produto possui a margem de lucro, guardo o valor do imposto retido.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SA1->A1_TIPO $ cTipoSolid .And. SF4->F4_INCSOL <> "2"
	nVlIcmRet    := LjIcmsSol( ((nPreco-nDescItem)*nQuant), nQuant, nPreco-nDescItem)[2]
	nacRetICMS   += nVlIcmRet
	nVlUniIcmRet := nVlIcmRet/nQuant
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valor total do item ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrTotItem := Round(( nPreco * nQuant ),2) + IIf(cPaisLoc != "BRA",nValTotIV,0)
cTotIt := Str(Round(( (nPreco+nVlUniIcmRet) * nQuant ),2)+IIf(cPaisLoc != "BRA",nValTotIV,0),FieldDic("L2_VLRITEM",SD_FSIZE,"SL2"),nDecimais)
If lFiscal .and. lConfirmaFis
	
	If nItem == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³se exitir cupom aberto, faz o cancelamento e abre um novo.          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRet := IFStatus( nHdlECF, '5', @cRetorno )
		If iRet = 7
			MsgInfo(STR0126) //Foi detectado um problema e o cupom fiscal atual ser  cancelado.
			iRet := IFCancCup( nHdlECF )
			If L010AskImp(.F.,iRet)
				nItem --
				Return (.F.)
			EndIf
			Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
		Else
			If L010AskImp(.F.,iRet)
				nItem --
				Return (.F.)
			EndIf
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Abre um novo cupom e pega o número                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRet := IFAbreCup( nHdlECF )
		If L010AskImp(.F.,iRet)
			nItem --
			Return (.F.)
		EndIf
		cNumCupFis := Space(10)
		iRet := IFPegCupom( nHdlECF, @cNumCupFis )
		If L010AskImp(.F.,iRet)
			nItem --
			Return (.F.)
		EndIf
		cNumCupFis := StrZero(Val(cNumCupFis),FieldDic("L1_NUMCFIS",SD_FSIZE,"SL1"),0)
	Endif

	SB1->( dbSetOrder(1) ) 
	SB1->( MsSeek(cProduto) ) 
	
	cB1_Ts := SB1->B1_TS

	If Empty(cB1_Ts)
		cB1_Ts:=GetMv("MV_TESSAI")
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula a Margem de Lucro                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nMargem := IIF( EMPTY( SB1->B1_GRTRIB ), SB1->B1_PICMRET, aExcecao[3] )
	
	dbSelectArea("SF4")
	SF4->( DBSetOrder(1) )
	SF4->( MsSeek( cB1_Ts ) )
	IF SF4->F4_ISS == "1" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
		cSituacao := 'S' + AllTrim (Str( Iif(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS,GetMv("MV_ALIQISS")),5,2 ))
	ELSE
		If (nMargem > 0 .Or. SB1->B1_PICMENT > 0) .And. SA1->A1_TIPO $ GetMV("MV_TPSOCF")
			cSituacao := "F"    // Substituicao tributaria (Icms Solidario)
		ElseIf SF4->F4_BASEICM > 0 .And. SF4->F4_BASEICM < 100
			// com reducao de Icms na Base 
			cSituacao := 'T' + AllTrim(Str( SB1->B1_ALIQRED,5,2 ))
		Elseif SF4->F4_LFICM == "2"
			cSituacao := "I"                 // Isento
		Elseif SF4->F4_LFICM == "4"
			cSituacao := "N"                 // N„o sujeito a ICMS
		Else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula a Aliquota de ICM cadastrada na excecao Fiscal                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPerRet := lj220VerIcm()
			cSituacao := 'T' + AllTrim(Str( nPerRet,5,2 ))
		Endif
	Endif
	
	cProdCod := cProduto
	If GetMv("MV_CODBAR") == "1" .and. !Empty(SB1->B1_CODBAR)
		cProduto := Substr(SB1->B1_CODBAR,1,13)
	Endif
	
	cQuant   := AllTrim(Str(nQuant,FieldDic("L2_QUANT",SD_FSIZE,"SL2"),FieldDic("L2_QUANT",SD_FDECIMAL,"SL2")))
	cUnit    := AllTrim(Str(nVlrUnit+nVlrIpi+nVlUniIcmRet,FieldDic("L2_VRUNIT",SD_FSIZE,"SL2"),FieldDic("L2_VRUNIT",SD_FDECIMAL,"SL2"))) 
	cUnidMed := SB1->B1_CODUM
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ NÆo contempla a verifica‡Æo de Acr‚scimo porque nesse  ³
	//³ momento nÆo se sabe qual ‚ a Condi‡Æo de Pgto. 		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDesconto := AllTrim(Str(nDescItem,14,2))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a impressao do registro do item                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iRet := IFRegItem( nHdlECF, cProduto, SB1->B1_DESCRI, cQuant, cUnit, cDesconto, cSituacao,cTotIt, cUnidMed)
	If L010AskImp(.F.,iRet)
		nItem --
		Return (.F.)
	EndIf           
		
	If Substr(cSituacao,1,1) == "S"
		// controla se ocorreu registro de itens de serviço - "N" nenhum item,
		// "S" - so itens de servico, "T" - um ou mais itens de ICMS
		cRegISS	   := "S"                  
	Else
		cRegISS	   := "T"                  
	EndIf
	cProduto := cProdCod
	
EndIf

//Para o Chile o valor e base do imposto por item nao eh arredondado de acordo com os 
//decimais da moeda(MV_CENT=0), ou seja, deve considerar duas casas decimais. Somente 
//no total dos impostos faz o arredondamento									
If cPaisLoc == "CHI" .And. nMoedaCor == 1
   nArredImp  := FieldDic("L2_VALIMP1",SD_FDECIMAL,"SL2") 
   nVlrTot += Round(NoRound((nPreco * nQuant)+nValTotIV,nArredImp+1),nArredImp)
Else
   nVlrTot += Round(( (nPreco +nVlUniIcmRet)* nQuant ),2) + IIf(cPaisLoc != "BRA",nValTotIV,0)
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona no Array o Cabecalho s¢ na primeira chamada da funcao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nAltura == 30
	Aadd( aItensTela, STR0011 )  //"              ITENS DE VENDA               "
	Aadd( aItensTela,"" )
	Aadd( aItensTela, Oemtoansi(STR0012)) // Item  Quantidade C¢digo Prod. Total Item
	Aadd( aItensTela, Oemtoansi(STR0013)) // Descri‡„o 							 Vendedor
	Aadd( aItensTela,"" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Item Quant 	 C¢digo			  Total Item	  Descricao 		³
//³ XXX XX.XXX,XX XXXXXXXXXXXXXXX XXX.XXX,XX XXXXXXXXXXXXXXX		³
//³ 1234567890123456789012345678901234567890123456789012345678901 ³
//³			 1 		  2			3			 4 		  5			6	³
//³			 10		  20			30 		 40		  50			60 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam[1]:=FieldDic("L2_QUANT",SD_FSIZE,"SL2") 
aTam[2]:=FieldDic("L2_QUANT",SD_FDECIMAL,"SL2") 
nTamInt:=aTam[1]
nTamDec:=aTam[2]
Aadd( aItensTela, Str( nItem,3) + "  " + Str(nQuant,nTamInt,nTamDec) + " " + cProduto +;
" " + Transform(nVlrTotItem,PesqPict("SL2","L2_VLRITEM")) )
Aadd( aItensTela, cDescrProd + Space(31-Len(cDescrProd)))
nItensT:=Len(aItensTela)
oListFita:SetItems( aItensTela )
oListFita:GoBottom()
OListFita:Refresh()

//Coloca o desconto na tela para as impressoras fiscais que precisam de
//passar o desconto junto com a impressão do item
If (nDescItem > 0) .And. lFiscal .and. lConfirmaFis
	nPerDesItem  := (nDescItem * 100)/nVlrTotItem
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza total da venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTot -= ( nDescItem )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza total unit rio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrUnit := nVlrUnit - ( nDescItem / nQuant )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza total do item ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTotItem := nVlrTotItem - nDescItem
	
	// Total Parcial Anterior -->
	// Desconto Item:
	// Valor liquido -->
	
	Aadd( aItensTela, STR0029 + Transform((nVlrTotItem + nDescItem),PesqPict("SL2","L2_VLRITEM")))
	Aadd( aItensTela, OemtoAnsi(STR0030) + Str(nPerDesItem) + "%")
	Aadd( aItensTela, STR0031 + Transform(nVlrTotItem,PesqPict("SL2","L2_VLRITEM")))
	
	oListFita:SetItems( aItensTela )
	oListFita:GoBottom()
	oListFita:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Func„o para movimentar o ListBox dos itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MoveList( @nPassos, @nAltura )
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Produto para pegar sua caracteristicas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SB1->(DBSetOrder(1))
SB1->(MsSeek( cProduto ))
cTes := If(!Empty(SB1->B1_TS), SB1->B1_TS, GetMV("MV_TESSAI"))

cUM   := SB1->B1_CODUM
cTipo := SB1->B1_TIPO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona do TES do produto. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SF4->(DBSetOrder(1))
SF4->(MsSeek( cTes ))
cCF := SF4->F4_CF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Estrutura aItensVenda	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³nPosItem       --> 1   ³
³nPosQuant      --> 2   ³
³nPosProd       --> 3   ³
³nPosVlrTot     --> 4   ³
³nPosDescr      --> 5   ³
³nPosDesc       --> 6   ³
³nPosPerDes     --> 7   ³
³nPosVlrUni     --> 8   ³
³nPosLocal      --> 9   ³
³nPosTes        --> 10  ³
³nPosUM         --> 11  ³
³nPosTipo       --> 12  ³
³nPosIcms       --> 13  ³
³nPosIpi        --> 14  ³
³nPosIss        --> 15  ³
³nPosCF         --> 16  ³
³nPosTabela     --> 17  ³
³nPosBsIcms     --> 18  ³
³nPosPrcTab     --> 19  ³
³nPosBsIpi      --> 20  ³
³nPosBsIss      --> 21  ³
³Situcao Tributo -> 22  ³
³nPosVend     ----> 23  ³
³cBConta      ----> 24  ³
³nPosVlRat    ----> 25  ³
³nPosSubTrib  ----> 26  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

//cSituacao:= Substr(cSituacao,1,1) + StrZero(nElemen,2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array para acumular os itens para os calculos e grava‡oes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aItensVenda, { nItem,;
							nQuant,;
							Substr(cProduto,1,nTamProd),;
							nVlrTotItem,;
							cDescrProd,;
							nDescItem,;
							nPerDesItem,;
							nVlrUnit,;
							cLocal,;
							cTes,;
							cUm,;
							cTipo,;
							nIcms,;
							nIpi,;
							nIss,;
							cCF,;
							cTabPad,;
							nBsIcms,;
							nVlrUnit,;
							nBsIcms,;
							nBsIcms,;
							cSituacao,;
							NIL,; // retirado o cVendLoja (alterado para) , ,
							cBConta,;
							0,;
							nVlIcmRet,lCheckAlm  })

If LJ220AbISS()
	npValISS += LJ220VlISS(Len(aItensVenda))
EndIf

Aadd(aItensExc,{nItem,nItem,""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Func„o para movimentar o ListBox dos itens ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MoveList( @nPassos, @nAltura )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa a tecla F6 para concessao de desconto no item ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDescItem := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa a exclusao do item ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lExclui	 := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define que a venda ja pode ser fechada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFinaliza := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RestArea(aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Log para Recuperacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog4
	LjGrLogR(cOrcamen,aItensVenda,Len(aItensVenda))
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³L220ToolBa³ Autor ³ Fernando Godoy        ³ Data ³ 17/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra a Toolbar na tela de venda rapida.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³L220ToolBa do SIGALOJA                      ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function L220ToolBar(cCaixa,cOrcam,cNumSX8,cProduto,cDescrProd,;
		cTmpProd,nVlrUnit,nQuant,nTmpQuant,nDescItem,nVlrTot,nPreco,;
		nVlrTotItem,nAltura,nItem,nPerDesItem,oCaixa,oOrcam,oProduto,;
		oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
		oTmpProd,oTmpQuant,oDlgRapid,cLocal,oX,oSimb1,oSimb2,oSimb3,;
		nPassos,oFotoProd,nSaveSx8,oNome,lCheckAlm)
		
Local aButtons  := {}
Local aLJ220BU1 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os botoes para a toolBar, o último parametro define a variável resumida para vis. MDI   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd(aButtons, {"POSCLI" 	, {|| LjCliente(oDlgRapid),LJ220ImpCli( cCliente, oNome )}, STR0060 , STR0139 })	// Escolhe Cliente...(F11)
AAdd(aButtons, {"SIMULACAO" , {|| LjSangria("SA6",,)    } 	, STR0123 , STR0140 })  // Sangria...Ctrl+G
AAdd(aButtons, {"SIMULACAO" , {|| LjEntTroco("SA6",,)    } 	, STR0158 , STR0157 })  // Troco de caixa...Ctrl+H

If lFiscal
	AAdd(aButtons,{ "EXCLUIR"  , {|| ljExcVenda('SL1 ',,2) } , STR0122 , STR0141 }) 	// Cancelamento do cupom...Ctrl + F
EndIf

EnchoiceBar(oDlgRapid,{||MsgInfo(STR0061,STR0016)},{||If(LjConfExit( nSaveSx8 ),oDlgRapid:End(),.F.)},,aButtons)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220ChkVe³ Autor ³ Daniel                ³ Data ³ 22/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica diversas atributos para liberar o acesso a venda   ³±±
±±³          ³para o caixa que esta tentando entrar na rotina de venda	  ³±±
±±³          ³R pida.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Exl1 - True ou False                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³Lj220ChkVenda do SIGALOJA                   ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220ChkVe()

Local lRet         := .T.
Local cUserID      := GetUserID()
Local cNumCaixa    := xNumCaixa()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for administrador nao deixa fazer a venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cUserID == "000000"
	// O administrador n„o poder  efetuar vendas. Utilize a op‡„o"
	// Senhas/Caixas no Menu Miscelƒnea para incluir um Caixa. Caso"
	// j  exista um cadastrado, re-entre no sistema com a senha de Caixa
	MsgInfo(OemtoAnsi(STR0064) + OemtoAnsi(STR0065) + OemtoAnsi(STR0066))
	lRet := .F.
EndIf

If lRet .and. cNumCaixa="   "
	Help( 2, "NOCAIXASA6", "Caixa não cadastrado" )
	lRet := .F.
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Caixa esta Aberto. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ljCxAberto()
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjConfExit³ Autor ³ Daniel                ³ Data ³ 22/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a saida da rotina de venda.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³True ou False                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjConfExit( nSaveSx8 )
Local lRet			:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a a tela ja foi fechada      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !( oListFita == Nil ) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pergunta se quer sair da rotina de venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if CheckPaper(.f.)
		lRet := MsgYesNo(OemtoAnsi(STR0067), OemtoAnsi(STR0016)) // Deseja sair da rotina de Venda?
	else
		lRet := .t.
	Endif
	
	//Venda em andamento, a rotina n„o pode ser abandonada neste momento
	If lRet .And. lFiscal .And. Len(aItensVenda) > 0
		MsgStop(OemtoAnsi(STR0078)+OemtoAnsi(STR0079)) // Venda em andamento, a rotina n„o pode ser abandonada neste momento
		lRet := .F. 
	Endif
	
	If lRet
	
		If cPaisLoc != "BRA"
			aImps       := {}
			aImpVarSF2  := {}
			aImpVarSD2  := {0,0,0,0,0,{},''}
			aImpCusto   := {}
			aImpVarDup  := {}
			aCols       := {}
			aImpsTmp    := {}
			nValTotIV   := 0
			nValBaseIV  := 0
			nMoedaCor   := 1
			nDecimais   := MsDecimais(AllTrim(STR(nMoedaCor)))
		Endif
		
		RollBackSx8()		
		
	EndIf 
	
EndIf 	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220Din  ³ Autor ³ Daniel / Sergio       ³ Data ³22/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela de negociacao de parcelas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220Din( aItens,nTotal,oFntFecha,nEntrada,;
			nFinanciado,oDlgFecha,lNegociada,nVlrTot )

Local aMatriz     := {}
Local aAdm_Back   := {}
Local aAdm        := {}
Local aMultMoeda  := {}
Local aTmpPgtos   := {}
Local aDatas      := {}                                                // Array com próximas condições de pagamento

Local cComboAdm
Local cComboPag
Local cComboAnt
Local cMoedaTit    := ""
Local cFormas      := ""
Local cTipoVenda   := "2"
Local cDigCart     := "" , oDigCart										// Dígitos do Cartão
Local cCond	       := SE6->E6_CODCND									// Codigo da condicao para recalculo
Local cFormAtu	    := ""												// Guarda a forma de pagamento para recalculo das datas
Local cDigAtu      := ""												// Guarda o digito para recalculo das datas

Local dDataForm    := CToD( "" ) 

Local lSintVisu    := If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.) 							//Indica se a interface utilizará a forma de visualização sintetizada ou a antiga, evitando problemas com a metodologia anterior
Local lOk		    := .T.
Local lCheckPag    := .F.
Local lRet		    := .F.
Local lAParc       := LjProfile(7) 										// Verifica permissao de acesso do caixa Alterar dados da parcela
Local lDinheiro    := .F.
Local lExpres      := (nTxJuros==0 .Or. cPaisLoc=="BRA" .Or. (nTxJuros>0 .And. FunName(0)=="FRTA010"))
Local lParcelas    := .F. 												//Var de confirmacao de alteracao das parcelas

//REVISAR 
//Local lUsaTroco    := (GetNewPar("MV_LJTROCO",.F.) .And. cPaisLoc == "BRA" .And. cTipoVenda != "2")  // Determina se usa troco para diversas formas de pagamento

Local lUsaTroco    := .F. 

Local i
Local nValAteP
Local nI
Local nPosParc     := 0
Local nValAnt      := 0 
Local nLinha	    := 0
Local nValor	    := 0
Local nParcAtu     := 0
Local nValAtu      := 0											// Guarda o valor atual da parcela
Local nTam1        := 0
Local nTam2        := 0
Local nLinText     := 30
Local nLinDig      := 0					   								// Linha onde se começa as mudanças de posição por parâmetros
Local nJanDig      := 0					   								// Aumento o tamanho da Dialog se for utilizar o TEF
Local nFor         := 0													// Controle de laço	para atualização das datas de vecto
Local nPosMoeda1   := 0     
Local nLoop        := 0 

//Local lTefMult 	   := GetNewPar("MV_TEFMULT",.F.)			   			// Identifica se o cliente utiliza múltiplas transações TEF

Local oDlgLojaPag
Local oValor
Local oComboAdm
Local oComboPag
Local oComboMoed
Local oCheckPag
Local oFont 

nLinha    := If(lSintVisu .And. Type("oPgtosAna")=="O",oPgtosAna:nAt,oPgtos:nAt) 	//Verifica a posição no aPgtos, pois provém de 2 objetos <>'s
nValor    := aPgtos[nLinha,2]
nParcAtu  := nLinha
nValAtu   := nValor 											// Guarda o valor atual da parcela

dDataForm := aPgtos[nLinha,1]

Private dDataEmis  := aPgtos[nLinha][1]								//Data de emissão da parcela
Private nParcAtual := aPgtos[nLinha,2] 								//Valor da parcela atual para utilizacao na funcao Lj010Fill

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a administradoras para cada forma ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
AEval( aPgtos, { |x| AAdd( aAdm_Back, x[4] ) } ) 

If IsMoney(aPgtos[nLinha,3])
	lDinheiro := .T.
	
	// Pesquisa os itens em dinheiro 

	nPosMoeda1 := Ascan(aItens,{|aVal| IsMoney( AllTrim(aVal[2]))})
EndIf

nPosParc := Ascan(aItens,{|aVal|AllTrim(aVal[2]) == AllTrim(aPgtos[nLinha,3])})

If !Empty(aPgtos)
	
	For nLoop := 1 To Len(aItens)
		Aadd(aMatriz,aItens[nLoop,1])
	Next nLoop
	
	// Soma o Valor total at‚ a parcela inferiormente a clicada
	nValAteP := 0
	For i = 1 To nLinha-1
		nValAteP := nValAteP + Round(xMoeda(aPgtos[i][2],aPgtos[i][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
	Next i
	If lDinheiro .And. nPosMoeda1 > 0
		cComboPag := aItens[nPosMoeda1,1]  //Para todas as moedas, mostra a descricao Dinheiro
	ElseIf nPosParc > 0
		cComboPag := aItens[nPosParc,1]
	endif
	cMoedaTit := GetMV("MV_MOEDA"+Ltrim(Str(aPgtos[nLinha,11])))
	nValAnt   := aPgtos[nLinha,2]
	cComboAnt := aPgtos[nLinha,3]
	dDataAnt  := aPgtos[nLinha,1]
 
	aAdm := {}         
	SA1->( dbSetOrder(7))	
	SA1->( dbSeek( "4"+aPgtos[nParcAtu,3] ) ) 
	While !SA1->( Eof() ) .And. SA1->A1_TIPOADM == aPgtos[nParcAtu,3] .And. SA1->A1_IDENT == "4" 
		Aadd( aAdm, SA1->A1_PESSOA + " - " + SA1->A1_NOME )
		SA1->( dbSkip()) 
	EndDo
	
	//Caso nao exista nenhuma administradora financeira para a forma escolhida nao permite
	//a edicao da parcela.
	If !(IsMoney(cComboAnt) .Or. cComboAnt==cSimbCheq) .And. Empty(aAdm)
		MsgStop(STR0131, STR0016)  //"Nao existe nenhuma administradora financeira cadastrada para a forma de pagamento escolhida."###"Atencao"
		Return(Nil)
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Administradora da forma atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cComboAdm := aAdm_Back[nParcAtu]
	
	// Verifica se o CheckBox "Utiliza nas próximas parcelas" vira marcado ou desmarcado
	//lCheckPag := (AllTrim(aPgtos[nParcAtu][3]) $ GetMV("MV_PRXPARC"))
	
	lCheckPag := .F. 
	
	If Len(aMoeda) > 0  //Modificacao na tela para mostrar combo de Moedas(Localizacoes)
		nTam1  := 70
		nTam2  := 15
	EndIf
	
	aTmpPgtos := aClone(aPgtos)
	
	DEFINE MSDIALOG oDlgLojaPag FROM 0,0 TO 282,426 TITLE STR0077 OF oDlgFecha PIXEL // Parcelas     
	  
	DEFINE FONT oFont NAME "Arial" BOLD SIZE 15,30   
	
	@ 22, 38 TO 22, 209 OF oDlgLojaPag PIXEL       
	
	@ 04, 37 SAY OemtoAnsi(STR0077) of oDlgLojaPag COLOR RGB( 160, 160, 160 ) FONT oFont PIXEL SIZE 200,20

	If cPaisLoc <> "BRA"

		dDataForm := aPgtos[nLinha,1]
		If Len(aPgtos[nLinha]) > 12
		   dDataEmis := aPgtos[nLinha,13]		   
		EndIf
		cFormas := cComboPag		

        //Conversao de valores
		@ 03,50 BUTTON STR0132 SIZE 60,12 ACTION (Lj010RetVConv(@cMoedaTit,@oComboMoed,@nValor,@oValor,aMoeda,@aMultMoeda,"FRONT",cTipoVenda)) OF oDlgLojaPag PIXEL 

		//Vencimento 
		
		nLinText += 15
		
		@ nLinText ,32 SAY STR0130 SIZE 30, 7 OF oDlgLojaPag PIXEL //Data
		@ nLinText ,76	MSGET dDataForm RIGHT Picture "99/99/99" SIZE 45,08 PIXEL OF oDlgLojaPag;
							VALID Lj010DtVcto(dDataEmis,dDataForm,cComboPag,oPgtos,@aPgtos);
							WHEN If(Alltrim(Upper(cComboPag)) $ Alltrim(Upper(cFormas)),.T.,.F.) 
		//Emissao 
		
		nLinText += 12
		
		@ nLinText, 32 SAY STR0129 SIZE 21, 07 OF oDlgLojaPag PIXEL //Data contribuicao 
		@ nLinText, 76 MSGET dDataEmis RIGHT Picture "99/99/99" SIZE 45,08 PIXEL OF oDlgLojaPag;
							VALID Lj010DtEmis(dDataEmis,dDataForm,cComboPag,oPgtos,@aPgtos);
							WHEN If(Alltrim(Upper(cComboPag)) $ Alltrim(Upper(cFormas)),.T.,.F.) 
	Else           
	
		nLinText += 12 		
	
		@ nLinText, 32 SAY STR0045 SIZE 16, 7 OF oDlgLojaPag PIXEL //Data
		@ nLinText, 76 MSGET dDataForm RIGHT Picture "99/99/99" SIZE 45,08 PIXEL When lAParc OF oDlgLojaPag Valid dDataForm >= dDataBase
	EndIf        
	
	nLinText += 15 

	@ nLinText, 32 SAY STR0046 SIZE 17, 7 OF oDlgLojaPag PIXEL //Valor
	@ nLinText, 76 MSGET oValor VAR nValor RIGHT SIZE 55,08 Picture PesqPict("SL1","L1_VLRTOT");
					VALID(LjMsgVal(nValor,.F.) .And. IIf(cPaisLoc == "BRA",((nValor+nValAteP)<=nTotal) .Or. (lUsaTroco .And. !lDinheiro),IIf(lValTot,Lj010ValP(nValor,nValAteP,nTotal,cMoedaTit),.T.))) PIXEL When lAParc OF oDlgLojaPag
	          
	
	nLinText += 15
	
	@ nLinText, 32 SAY STR0071 SIZE 19, 7 OF oDlgLojaPag PIXEL // Forma

	If cPaisLoc == "BRA"
		@ nLinText, 76 MSCOMBOBOX oComboPag VAR cComboPag ITEMS aMatriz SIZE 100, 44 OF oDlgLojaPag PIXEL;
						WHEN lAParc;
						ON CHANGE (ChoicAdm(@aAdm, aItens[oComboPag:nAt][2], oComboAdm, @cComboAdm , oCheckPag),;
						aAdm_Back[nParcAtu] := cComboAdm ,Lj010CbFor(oCheckPag,@lCheckPag,aMatriz,cComboPag,aItens))
	Else
		@ nLinText, 76 MSCOMBOBOX oComboPag VAR cComboPag ITEMS aMatriz ;
			  			ON CHANGE (ChoicAdm(@aAdm,aItens[oComboPag:nAt][2],oComboAdm,@cComboAdm,oCheckPag),aAdm_Back[nParcAtu]:=cComboAdm);
						VALID Lj010CbFrm(cComboPag,oPgtos,@aPgtos,@dDataEmis,@dDataForm,aPgtos) ;
						OF oDlgLojaPag SIZE 61, 44 PIXEL
						
		nLinText += 15
						
		@ nLinText,32 SAY OemtoAnsi(STR0116) SIZE 22, 07 OF oDlgLojaPag PIXEL         //"Moeda"
		@ nLinText,76 MSCOMBOBOX oComboMoed VAR cMoedaTit ITEMS aMoeda SIZE 61, 44 OF oDlgLojaPag PIXEL
		nLinText += 3		
	EndIf			 
	
	nLinText += 15 			
	
	@ nLinText, 32 	SAY STR0072 SIZE 36, 7 OF oDlgLojaPag PIXEL // Administradora
	@ nLinText, 76 MSCOMBOBOX oComboAdm VAR cComboAdm ITEMS aAdm SIZE 100, 44 OF oDlgLojaPag PIXEL;
					ON CHANGE aAdm_Back[nParcAtu] := cComboAdm

	//Utiliza nas pr¢ximas parcelas
	
	nLinText += 15 
	
	@ nLinText,32 CHECKBOX oCheckPag VAR lCheckPag PROMPT OemToAnsi(STR0073) SIZE 92,10 OF oDlgLojaPag PIXEL
	oCheckPag:oFont := oDlgLojaPag:oFont
			
	DEFINE SBUTTON FROM nLinText+=18,143 TYPE 1 ACTION ;
			Iif(dDataForm>=dDataBase,;
				If(Lj010DtPag(cComboPag,nLinha,aItens,dDataForm,lCheckPag) .And.;
				    Lj010DinV(@nValor,.T.,oDlgLojaPag,cComboPag,dDataForm)  ,;
					   (lParcelas := .T.)  ,;
					   (lParcelas := .F.) ) ,;
		    lParcelas := .F. ) ;
		    ENABLE OF oDlgLojaPag
	
	DEFINE SBUTTON FROM nLinText,177 TYPE 2 ;
			ACTION ( lParcelas := .F. , oDlgLojaPag:End() ) ;
			ENABLE OF oDlgLojaPag
	
	//DINHEIRO
	ACTIVATE MSDIALOG oDlgLojaPag ON INIT (If(Len(aPgtos)>1,Iif(nParcAtu<>Len(aPgtos),Iif(Upper(cComboPag)==STR0074,oCheckPag:Disable(),),oCheckPag:Disable()),oCheckPag:Disable())) CENTERED

	If lParcelas
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recalcular datas de Vencimento para as próximas parcelas se houve alteração   ³
		//|quando escolhida uma forma de pagamento pré-cadastrada						 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If !Empty(cCond) .And. Len(aPgtos)>0 .And. aTmpPgtos[nParcAtu][1] <> dDataForm
			aDatas   := Condicao(nTotal,cCond,NIL,dDataForm,NIL,NIL,NIL,NIL)
			cFormAtu := aTmpPgtos[nParcAtu][3]
			cDigAtu  := aTmpPgtos[nParcAtu][12]
			For nFor := nParcAtu To Len(aPgtos)
				If Alltrim(cFormAtu) == Alltrim(aTmpPgtos[nFor][3]) .And. Alltrim(cDigAtu) == Alltrim(aTmpPgtos[nFor][12])
					aTmpPgtos[nFor][1] := aDatas[nFor][1]
				EndIf
			Next nFor
		EndIf

		Lj010Fill(oComboPag,cComboPag,aItens,dDataForm,lCheckPag,nValor,@nEntrada,,@nFinanciado,,cMoedaTit,;
		aTmpPgtos,,Iif(lExpres,nVlrTot,(nVlrTot-aDadosJur[6])+aDadosJur[4]+aDadosJur[1]))
		
		Iif(cPaisLoc<>"BRA",IIf(Len(aPgtos[nLinha])>12,aPgtos[nLinha,13]:=dDataEmis,Nil),Nil)

        If Empty(aAdm_Back[nParcAtu])
           aAdm_Back[nParcAtu] := cComboAdm
        EndIf

		//Atualiza Administradora
		aPgtos[nParcAtu][4] := aAdm_Back[nParcAtu]
		
		//Utiliza nas próximas parcelas, retirei a função LJ220ALL pois só era utilizada neste ponto do sistema
		If lCheckPag
	
			//Atualizando a forma de pagamento
			For nI := nParcAtu To Len( aAdm_Back )
				aAdm_Back[nI] := cComboAdm
			Next nI
			
			//Atualizando o aPgtos
			For nI := nParcAtu To Len(aPgtos)
				aPgtos[nI][4] := aAdm_Back[nI]
				aPgtos[nI][1] := aTmpPgtos[nI][1]			
				
			Next nI

		EndIf

	EndIf

Else

	Help(" ",1,"SemDados")

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se alterou o valor para considera como cond negociada ³
//³ para efeito do recalculo no caso de desconto.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValAtu <> nValor
	lNegociada := .T.
Else
	lNegociada := .F.
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjValAdm    |     ³ Daniel / Sergio       ³ Data ³ 22/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se foram digitadas as administradoras para os     ³±±
±±³          ³ tipos que nao sao dinheiro ou cheque                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjValAdm()                   

Local cFormaDin  := LjCodForma("DINH")
Local cFormaCheq := LjCodForma("CHEQ")

Local lRet       := .T. 

Local nLoop      := 0 

For nLoop := 1 to Len(aPgtos)
	If !(aPgtos[nLoop,3]==cFormaDin) .And. !( aPgtos[nLoop,3] == cFormaCheq ) .And. ;
			Empty(aPgtos[nLoop,4])
		MsgInfo(STR0075) // Escolha a Administradora Financeira
		lRet := .F. 
	EndIf
Next nLoop     

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjCliente ³ Autor ³ Sergio / Daniel       ³ Data ³ 22/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama o Cadastro de clientes e retorna o mesmo.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjCliente(oDlgRapid, lActDesact, oNome)

Local cCliTmp	:= cCliente
Local cDescTmp	:= ""
Local cIdentTmp	:= ""
Local bRefresh1	:= {|| cDescTmp:=SA1->A1_NOME }
Local bRefresh2	:= {|| cIdentTmp:=OemToAnsi(If(SA1->A1_IDENT = "1",STR0153, ;
											If(SA1->A1_IDENT = "2",STR0154, ;
											If(SA1->A1_IDENT = "3",STR0155, ;
											If(SA1->A1_IDENT = "4",STR0156,""))))) }

Local lRet		:= .T.

Local oDlgClie
Local oCliTmp
Local oFont  
Local oBmpTop   
Local oSayTop 
Local oGrp1

Default lActDesact := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a venda já foi iniciada, nao permite a alteração do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aItensVenda)
	MsgInfo("Esta venda ja possui itens informados. Nao e possivel alterar o cliente apos o inicio da venda." )	
	lRet := .T.		
Else 

	If !Empty(cCliente)
		cCliTmp := cCliente
	Else
		cCliTmp := PadR(GetMv("MV_CLIPAD"),FieldDic("A1_PESSOA",SD_FSIZE,"SA1")) 
	EndIf  
	SA1->(dbSetOrder( 1 ) ) 
	SA1->(MsSeek(cCliente))
	
	If lActDesact
		ActivDesact(.F.)
	EndIf
	
	DEFINE FONT oFont NAME "Arial" BOLD SIZE 10,20   
	
	oDlgClie := MSDIALOG():Create()
	oDlgClie:cName := "oDlgClie"
	oDlgClie:cCaption := OemToAnsi(STR0069)
	oDlgClie:nLeft := 0
	oDlgClie:nTop := 0
	oDlgClie:nWidth := 400
	oDlgClie:nHeight := 290
	oDlgClie:lShowHint := .F.
	oDlgClie:lCentered := .F.
	
	oBmpTop:= TBITMAP():Create(oDlgClie)
	oBmpTop:cName := "oBmpTop"
	oBmpTop:cCaption := "oBmpTop"
	oBmpTop:nLeft := 10
	oBmpTop:nTop := 10
	oBmpTop:nWidth := 45
	oBmpTop:nHeight := 45
	oBmpTop:lShowHint := .T.
	oBmpTop:lReadOnly := .F.
	oBmpTop:Align := 0
	oBmpTop:lVisibleControl := .T.
	oBmpTop:cResName := "BMPUSER" 
	oBmpTop:lStretch := .T.
	oBmpTop:lAutoSize := .F.    
	
	oSayTop:= TSAY():Create(oDlgClie)
	oSayTop:cName := "oSayTop"
	oSayTop:cCaption := "Alteração do Cliente" 
	oSayTop:nLeft := 70
	oSayTop:nTop := 15
	oSayTop:nWidth := 200
	oSayTop:nHeight := 20
	oSayTop:lShowHint := .F.
	oSayTop:lReadOnly := .F.
	oSayTop:Align := 0
	oSayTop:lVisibleControl := .T.
	oSayTop:lWordWrap := .F.                                            
	oSayTop:lTransparent := .F.
	oSayTop:oFont := oFont 
	oSayTop:nClrText := RGB( 160, 160, 160 )    
	
	oGrp1:= TGROUP():Create(oDlgClie)
	oGrp1:cName := "oGrp3"
	oGrp1:nLeft := 68
	oGrp1:nTop := 40
	oGrp1:nWidth := 320
	oGrp1:nHeight := 5
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.    
	
	@ 35, 08 SAY STR0151 Of oDlgClie PIXEL SIZE 30 ,9 //"Codigo"
   	@ 35, 45 MSGET oCliTmp VAR cCliTmp SIZE 8,9 PIXEL OF oDlgClie F3 "SA1" VALID lj010Clien(cCliTmp,@cCliAnt) HASBUTTON
                        
	@ 50 ,08 SAY STR0150 Of oDlgClie PIXEL SIZE 30 ,9 //"Nome"
	@ 50 ,45 MSGET Eval( { || VldNome(cCliTmp,cDescTmp,cIdentTmp),eval(bRefresh1) } ) When .F. OF oDlgClie HASBUTTON PIXEL SIZE 145,9
	
	@ 65 ,08 SAY STR0152 Of oDlgClie PIXEL SIZE 30 ,9 //"Identificacao"
	@ 65 ,45 MSGET Eval( { || VldNome(cCliTmp,cDescTmp,cIdentTmp),eval(bRefresh2) } ) When .F. OF oDlgClie HASBUTTON PIXEL SIZE 50,9	
		
	DEFINE SBUTTON FROM 112, 128 TYPE 1 ACTION ( lRet := .T., oDlgClie:End() ) ENABLE OF oDlgClie 
	DEFINE SBUTTON FROM 112, 161 TYPE 2 ACTION ( lRet := .F., oDlgClie:End() ) ENABLE OF oDlgClie  
			                                                                                    
	ACTIVATE MSDIALOG oDlgClie CENTERED				
	
	If lActDesact
		ActivDesact(.T.)
	EndIf
	If lRet
		cCliente := cCliTmp
		
		If (cConfCli == "S")
			cTabPad := If(empty(SA1->A1_TABELA),GetMv("MV_TABPAD"),SA1->A1_TABELA)
		Else
			cTabPad := If(GetMv("MV_TABPAD") $ "1ş2ş3",GetMv("MV_TABPAD"),"1")
		EndIf
	EndIf
	
EndIf 	
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VldNome	³ Autor ³ Thiago Cachello       ³ Data ³12/08/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega o nome e a identificacao do cliente.			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ First-Loja								                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldNome(cCliTmp,cDescTmp,cIdentTmp)

SA1->( dbSetOrder( 1 ))
If SA1->( MsSeek( cCliTmp ) )
	cDescTmp := SA1->A1_NOME
	cIdentTmp:= SA1->A1_IDENT
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjAlmPadr    ³ Autor ³ Thiago Cachello    ³ Data ³02/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a escolha do Armazem na baixa do estoque.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First-Loja                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjAlmPadr(oDlgRapid, cLocal, lCheckAlm, lActDesact)

Local cAlmTmp	:= xNumCaixa()
Local lRet		:= .T.
Local nI 		:= 0
Local aLocal	:= {}
Local cLocAlm	:= cLocal
Local lCheckAlmTmp := lCheckAlm
Local oDlgAlm
Local oFont  
Local oLocal
Local oCheckAlm

Default lCheckAlm := .T.
Default lActDesact:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a venda já foi iniciada, nao permite a alteração do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aItensVenda)
	MsgInfo("Esta venda ja possui itens informados. Nao e possivel alterar o armazem apos o inicio da venda.")	
	lRet := .T.		
Else 

	cAlmTmp := xNumCaixa()
	cSepVir := ","

	SLF->(dbSetOrder(1))	
	If SLF->(dbSeek(cAlmTmp))
		cLinha	:= AllTrim(SLF->LF_LOCAL)+cSepVir
		nPosAnt	:= 1		
		// tratamento dos valores entre virgula		
		While (nPosAtu := At(cSepVir, cLinha)) > 0		                           
			cString := Substr(AllTrim(SLF->LF_LOCAL), nPosAnt, nPosAtu-1)
			Aadd( aLocal, cString )
			cLinha	:= Substr(cLinha,nPosAtu+1,Len(cLinha))
			nPosAnt += nPosAtu
		EndDo
	EndIf		

	If lActDesact
		ActivDesact(.F.)
	EndIf

	//"Armazem"
	DEFINE MSDIALOG oDlgAlm TITLE OemToAnsi(STR0159) FROM 10,10 To 142,185 STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgAlm PIXEL //"Alteração do Armazem"
	
	DEFINE FONT oFont NAME "Arial" SIZE 0, -11
	
	@ 4,5 TO 45,85 OF oDlgAlm	PIXEL

	@ 11,12 CHECKBOX oCheckAlm VAR lCheckAlmTmp PROMPT OemToAnsi(STR0161) SIZE 66,10 OF oDlgAlm PIXEL ON CHANGE ChoicAlm(oLocal,lCheckAlmTmp) //"Utiliza Armazem Padrão"

   	@ 31,12 SAY STR0160 Of oDlgAlm PIXEL  //"Outro Armazem:"
	@ 28,54 MSCOMBOBOX oLocal VAR cLocAlm ITEMS aLocal SIZE 25 ,50 OF oDlgAlm PIXEL

	If lCheckAlmTmp
		oLocal:Disable()
	EndIf

	DEFINE SBUTTON FROM 50,21 TYPE 1 ACTION ( lRet := .T., oDlgAlm:End() ) ENABLE OF oDlgAlm 
	DEFINE SBUTTON FROM 50,55 TYPE 2 ACTION ( lRet := .F., oDlgAlm:End() ) ENABLE OF oDlgAlm  
	
	ACTIVATE MSDIALOG oDlgAlm CENTERED

	If lActDesact
		ActivDesact(.T.)
	EndIf
	
	If lRet
		lCheckAlm	:= lCheckAlmTmp
		cLocal		:= cLocAlm
	EndIf	

EndIf 	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ChoicAlm  ³ Autor ³ Thiago Cachello	     ³ Data ³ 06/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita a escolha do Armazem para baixa do estoque.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³		                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³First-Loja                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChoicAlm(oLocal,lCheckAlmTmp)

Local aArea	:= GetArea() 
Local lRet 	:= .T.  

If lCheckAlmTmp
	oLocal:Disable()	
Else
	lRet := .T.
	oLocal:Enable()	
EndIf
 
oLocal:Refresh()
RestArea( aArea ) 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Lj220Prod³ Autor ³ Sergio Silveira       ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida e Carrega as caracteristicas do produto.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Tudo Ok com o produto ou n„o.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³Lj220Prod do SIGALOJA                       ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220Prod( oProduto, cProduto, nPreco, cDescrProd, nVlrUnit,;
		oDescrProd, oVlrUnit, cTmpProd, oTmpProd, nQuant, oQuant, nVlrTotItem,;
		oVlrTotItem, oFotoProd, cLocal,oDlgRapid,nDescItem,;
		cBConta,nVlrIpi,lCheckAlm)

Local aArea 		:= GetArea()
Local aRetValProd3:= {}
Local aRetCp     	:= {}

Local cTes			:= ""
Local cTabPadBk   := "" 

Local lRet        := .T.
Local lLJSemPr    := ( GetMV("MV_LJSEMPR") == "1" ) 

Local nElemFiscal	:= 0
Local nAliquota   := 0
Local nBaseIpi	   := 0
Local nI          := 0
Local nl     	 	:= 0
Local nTQuant 	 	:= 0
Local nMoedaPrv  	:= 1
Local nVlrImpos   := 0     
Local nTamDesc    := 50  
Local nTamProd    := Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a validacao do numero do cupom fiscal. Verifica se o numero jah existe ³
//³na base (para o caso de zerar a numeracao do ECF)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aItensVenda) .And. lFiscal 
	cNumCupFis := Space(10)
	iRet := IFPegCupom( nHdlECF, @cNumCupFis )
	If cPaisLoc == "BRA"
	   cSerie  := LjGetStation("SERIE")
	EndIf   
	SF2->(dbSetOrder(1))	// doc + serie + cliente + loja
	If SF2->(dbSeek(StrZero(Val(cNumCupFis)+1,FieldDic("L1_NUMCFIS",SD_FSIZE,"SL1"),0))) 
		//"Atenção"# "O cupom fiscal "#" cSerie + " já existe na base de dados. Efetue a alteração no número de série no cadastro de estações. "#"Ok"
		Aviso(STR0133,STR0134 + StrZero(Val(cNumCupFis)+1,FieldDic("L1_NUMCFIS",SD_FSIZE,"SL1")+ " " + cSerie + STR0134, {STR0136} )) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicializado a variavel do codigo so produto para que qdo houver o refresh da tela não execute³
		//³a funcao 2x                                                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	cTmpProd   := Space( nTamProd )
		Return(.F.)
	Endif
Endif

nVlrIpi := 0

cQuant := nQuant

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Converte o codigo do produto informado e a quantidade                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := LJConvProd(@cTmpProd,@cQuant)                    

If lRet
	if ! nQuant == cQuant
		lQuant := .T.
		nQuant := cQuant
	EndIF
	lDescItem  := .T.
	cDescrProd := Capital(Left(SB1->B1_DESCRI,nTamDesc))
	If lCheckAlm
		cLocal	   := SB1->B1_LOCAL	
	EndiF
	
Else
	cDescrProd := Space(nTamDesc)
	cProduto   := Space(nTamProd)
	cTmpProd   := Space(nTamProd)
	nPreco	   := 0.00
	nVlrUnit   := 0.00
	nVlrTotItem:= 0.00
/*	If lUsaFoto  // - RETIRADO - não possui função ShowBitMap
		ShowBitMap(oFotoProd,"LOJAWIN")
	EndIf*/
	// Produto n„o Cadastrado
	MsgRun(OemtoAnsi(STR0014),OemtoAnsi(STR0016),{|| inkey(1)})
	oTmpProd:SetFocus()
	cTmpProd  := Space(nTamProd)
	lDescItem := .F.
EndIf

If lRet
	cTes := Iif(!Empty(SB1->B1_TS),SB1->B1_TS,GetMV("MV_TESSAI"))
	
	If Empty( cTes ) 
		MsgStop(OemToAnsi(STR0174), OemToAnsi(STR0016))	
		
		// O Tipo de entradas e saidas da venda deve ser informado no parametro MV_TESSAI ou no cadastro de produtos. Contacte o Administrador do sistema.
		// Aten‡Æo
		
		lRet := .F. 
	Else 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o TES no SF4 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF4->( dbSetOrder(1) ) 
		If !SF4->( MsSeek( cTes ) )
			// O Tipo de Entrada e Saida n„o esta cadastrado, entre em contato com o Administrador do Sistema
			// Aten‡Æo
			MsgStop(OemToAnsi(STR0015), OemToAnsi(STR0016))
			lRet := .F.
		EndIf
	EndIf 		
		
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso encontre o produto verifica o preco de venda do mesmo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTabPad := Iif(cTabPad$"1^2^3",cTabPad,"1")

If lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a tabela de preco padrao esta vazia          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	nPreco := SB1->( FieldGet( FieldPos( "B1_PRV" + cTabPad ) ) )
	
	If Empty( nPreco ) 
		nPreco := 0.00
		If !lLJSemPr
			MsgStop( STR0127 ) // "Não é permitido vender um produto sem o preço de venda."
			lRet := .F.
		Else
      	If LjAnalisaLeg(2)[1]
			    LjMsgLeg(LjAnalisaLeg(2))
			    Help( " ", 1, "NOPRECO" )
			    lRet:=.F.
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pre‡o de Venda. Digite um pre‡o de venda                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If LjGetPreco( OemToAnsi(STR0017), OemToAnsi(STR0018), @nPreco, "SALARIOS",oDlgRapid, @nMoedaPrv  )
					lRet := .T.
					nVlrUnit := nPreco
					
				Else
					lRet := .F.
				EndIf
			Endif
		Endif
	Else      

		nVlrUnit := nPreco
		lRet		:= .T.
		
	EndIf

	//Se a balanca trabalha por preco
	If lRet
	
		SB1->( dbSetOrder( 1 ) ) 
		If !SB1->( MsSeek( cTmpProd ) )   // Nao encontrou produto
			nVlrUnit := 0.00
		Else
			nVlrUnit := SB1->B1_PRV1
		EndIf
		If nVlrUnit == 0
			If !lLJSemPr
				MsgStop( STR0127 ) // "Não é permitido vender um produto sem o preço de venda."
				lRet := .F.
			EndIf
		EndIf
	  	If SB1->B1_BALANCA == "1"
			cQuant:= NoRound( Val(cInfProBal) / 100 / nPreco,3)
			nQuant:= cQuant
		EndIf
	EndIf
EndIf                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe saldo em estoque para o produto se³
//³ nÆo for para funcionar com estoque negativo          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTQuant := nQuant
If len(aItensVenda) > 0
	For nl:= 1 to len(aItensVenda)
		If cTmpProd == Substr(aItensVenda[nl][3],1,nTamProd)
			nTQuant+=aItensVenda[nl][2]
		Endif
	Next nl
EndIf
If lRet 
	
	SF4->( dbSetOrder( 1 ) ) 
	SF4->( MsSeek(cTes) ) 
	
	If SF4->F4_ESTOQUE == "1"

		SB2->( dbSetOrder( 1 ) ) 
		SB2->( MsSeek( cTmpProd + cLocal) ) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico se o produto está Disponivel ou Indisponivel no Estoque³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		/*	
		
		REVISAR !!! VERIFICAR SE DEVE HAVER CONSISTENCIA DO SALDO EM ESTOQUE 
		
		If SldBlqSB2(cTmpProd,cLocal)
			If ( GetMv("MV_ESTNEG") == "N" ) 
				dbSelectArea("SB2")
				If (Eof() .or. SB2->B2_QATU < nTQuant)
					MsgInfo( AllTrim(cTmpProd) + " - " + AllTrim(cDescrProd ),STR0124)
					lRet := .F.
				EndIf
			EndIf
		Else     
			lRet := .F.	
		EndIf
		*/
		
	EndIf
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para calculo do IPI, ICMS e Substituicao Tri- ³
//³ butaria... 															 ³
//³ Estes calculos devem ser efetuados na hora pois afetam   ³
//³ o valor total da venda                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o produto tem IPI									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If nPreco > 0
			If Upper(SF4->F4_IPI) == "1"  // Caso o produto tenha IPI calcula
				nBaseIpi:= nPreco * Iif(SF4->F4_BASEIPI > 0,SF4->F4_BASEIPI/100,1)
				nVlrIpi := ((nBaseIpi * SB1->B1_IPI) / 100)
				nPreco += nVlrIpi
			EndIf
		EndIf
	EndIf
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso seja impressora fiscal verifica se a aliquota utilizada ³
		//³ esta cadastrada na impressora.										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// Pega aliquota para o produto atual
		
		nAliquota :=Lj220VerIcm()
				
		// Base Reduzida
		If SF4->F4_BASEICM > 0 .And. SF4->F4_BASEICM < 100
			nAliquota := SB1->B1_ALIQRED
		EndIf

		If lFiscal
			If nAliquota > 0	 //Aliquota de Reducao de Icms
				nElemFiscal := 0
				For nI := 1 to Len(aIcms)
					If nAliquota = aIcms[nI][1]
						nElemFiscal := 1
						Exit
					EndIf
				Next nI
			EndIf
			
			SF4->( dbSetOrder( 1 ) ) 
			SF4->( MsSeek(cTes) ) 
			
			If nElemFiscal == 0 .And. SF4->F4_ICM == "1"
				
				//A al¡quota de Icms utilizada neste produto n„o est 
				//cadastrada na Impressora fiscal. utilize a op‡„o adiciona Aliquota
				//no menu Miscelƒnea, M¢dulo fiscal, para cadastr -la na Impressora.
				//a al¡quota n„o cadastrada ‚ :
				//Aten‡„o
				MsgStop(Oemtoansi(STR0020) +;
				Oemtoansi(STR0021) +;
				Oemtoansi(STR0022) +;
				Oemtoansi(STR0023) + Transform(If(SB1->B1_ALIQRED>0,SB1->B1_ALIQRED,nAliquota),"@E 99.99") + "%",;
				Oemtoansi(STR0016))
				lRet := .F.
			EndIf
		EndIf
		
		If lRet
			cProduto := cTmpProd
		EndIf
	EndIf
	
ElseIf cPaisLoc <> "BRA"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ C lculo de Impostos pelo Roteiro da Amarra‡Æo TesXImpostos. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCalcImpV == "S"
		
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek( cTmpProd ) )
		
		cTes := Iif(!Empty(SB1->B1_TS),SB1->B1_TS,GetMV("MV_TESSAI"))
		
		SF4->( dbSetOrder(1) )
		SF4->( dbSeek( cTes ) )
		If SF4->( ! Found() )
			//"O Tipo de Entrada e Saida nao esta cadastrado, entre em contato com o Administrador do Sistema"
			//"Atencao"
			MsgStop(OemToAnsi(STR0015), OemToAnsi(STR0016))
			lRet := .F.
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ C lculo de Impostos pelo Roteiro da Amarra‡Æo TesXImpostos. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		Lj220ImpLoc(cTmpProd, lRet, @nQuant, @nPreco, @cProduto, @cQuant, nVlrTotItem,;
		nDescItem,cTes,@nVlrImpos,.T.,,nPreco)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso n„o passe em nenhuma validacao zera as veriaveis de status da tela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet
	cDescrProd := Space(23)
	cProduto   := Space(nTamProd)
	cTmpProd   := Space(nTamProd)
	nPreco	  := 0.00
	nVlrUnit   := 0.00
	nVlrTotItem:= 0.00
	
/*	If lUsaFoto // RETIRADO - Não possui função ShowBitMap
		ShowBitMap(oFotoProd,"LOJAWIN")
	EndIf*/
	
EndIf

cTmpProd  := Space(nTamProd)
oTmpProd  :Refresh()
oDescrProd:Refresh()
oProduto:Refresh()
oVlrUnit:Refresh()
oQuant:Refresh()
oVlrTotItem:Refresh()

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³L220DescIt³ Autor ³ Fernando Godoy        ³ Data ³ 08/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita a digita‡ao do desconto no item e o valida        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³L220DescIt do SIGALOJA                      ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function L220DescItem(nDescItem,nVlrUnit,nVlrTotItem,oVlrUnit,;
		oVlrTotItem,nPerDesItem,oPerDesItem,nQuant,oDescItem,;
		cDescrProd, nAltura, nVlrTot, oVlrTot, nPassos,;
		oDlgRapid, cTmpProd, oTmpProd)

Local cRet			:= ' '

Local lRet			:= .F.

Local nTotalItem	:= nVlrTotItem
Local nItem 		:= nVlrUnit
Local nQuantAtu		:= nQuant
Local nDescTmp 		:= 0.00
Local nDescPerTmp 	:= 0.00
Local nDifer		:= 0
Local nPAcolsVUni	:= 0
Local nPAcolsVTot	:= 0    
Local nTamProd    := Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1"))
Local nVlrTotAnt	:= nVlrTot
Local nRet
                   
Local oDlgDescItem
Local oButton2
Local oButton3
Local oTotalItem
Local oItem
Local oQuantAtu
Local oDescTmp
Local oDescPerTmp
Local oFnt2

if lFiscal
	nRet := IFStatus( nHdlECF, '7', @cRet )				// verifica se eh permitido desconto por item
	If nRet <> 0
		//Esta impressora nao permite desconto no item.
		//Utilize a opcao de Desconto no Total.
		msgInfo( OemToAnsi(STR0097) + OemToAnsi(STR0098) )
		Return .F.
	EndIf
Endif

DEFINE FONT oFnt2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa a tecla F6 para evitar Internal Error ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ActivDesact(.F.)

// Desconto no total do Item
DEFINE MSDIALOG oDlgDescItem FROM  47,130 TO 195,580 TITLE OemToAnsi(STR0024) PIXEL OF oDlgRapid
@ 6, 04 BITMAP RESOURCE "DISCOUNT" OF oDlgDescItem PIXEL SIZE 32,32 ADJUST When .F. NOBORDER
@ 04, 040 TO 28, 125 LABEL OemToAnsi(STR0025) OF oDlgDescItem	PIXEL // Valor/Percentual

@ 13, 45 MSGET oDescTmp VAR nDescTmp SIZE 40, 10 OF oDlgDescItem PICTURE PesqPict("SL2","L2_VALDESC")PIXEL ;
VALID LjMsgVal(nDescTmp,.T.).And. ValDescItem(@nDescItem,@nVlrTotItem,@nPerDesItem,oPerDesItem,;
@nVlrUnit,@nTotalItem,nQuant,oTotalItem,@nDescPerTmp,oDescPerTmp,@nDescTmp,oDescTmp,,@nDifer)

@ 13, 90 MSGET oDescPerTmp VAR nDescPerTmp  SIZE 16, 10 OF oDlgDescItem PICTURE "@E 99.99" PIXEL;
VALID LjMsgVal(nDescPerTmp,.T.).And. ValPerDesit(@nDescItem,@nVlrTotItem,@nPerDesItem,oPerDesItem,;
oDescItem,@nVlrUnit,@nTotalItem,nQuant,;
oTotalItem,@nDescPerTmp,oDescPerTmp,@nDescTmp,oDescTmp,,@nDifer) WHEN nDescTmp == 0 
oDescPerTmp:cSx1Hlp:="NDESCPERTM"

@ 04, 130 TO 28, 223 LABEL OemToAnsi(STR0026) OF oDlgDescItem	PIXEL // Pre‡o Unit rio

@ 10, 132 SAY oItem PROMPT nItem  OF oDlgDescItem SIZE 80, 10 PIXEL;
RIGHT COLOR CLR_HRED PICTURE PesqPict("SL2","L2_VALDESC") FONT oFnt2

@ 30, 040 TO 53, 125 LABEL OemToAnsi(STR0027) OF oDlgDescItem	PIXEL // Quantidade
@ 38, 042 SAY oQuantAtu PROMPT nQuantAtu  OF oDlgDescItem SIZE 80,10 PIXEL;
RIGHT COLOR CLR_BLUE PICTURE cPictL2Q FONT oFnt2

@ 30, 130 TO 53, 223 LABEL OemToAnsi(STR0028) OF oDlgDescItem	PIXEL // Total Item

@ 38, 132 SAY oTotalItem PROMPT nTotalItem	OF oDlgDescItem SIZE 80,10 PIXEL;
RIGHT COLOR CLR_BLUE PICTURE PesqPict("SL2","L2_VLRITEM",14)FONT oFnt2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 60, 145 oButton2 TYPE 1 ENABLE OF oDlgDescItem ;
ACTION (lRet:=A220AvalDes(lRet,oDlgDescItem,oDescTmp,nDescPerTmp)) PIXEL

DEFINE SBUTTON FROM 60, 180 oButton3 TYPE 2 ENABLE OF oDlgDescItem ;
ACTION (lRet := .F.,oDlgDescItem:End()) PIXEL

ACTIVATE MSDIALOG oDlgDescItem CENTERED

cTmpProd:= Space(nTamProd)
oTmpProd:SetFocus()  

If lRet .And. nDescTmp > 0
	
	If lFiscal
		// Registra o desconto para o item
		nRet := IFRegItem( nHdlECF, '','','','',Str(nDescTmp,14,2), aItensVenda[Len(aItensVenda),22] )
		If L010AskImp(.F.,nRet)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Re-ativa a tecla F6 pois a operacao foi abortada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ActivDesact(.T.)
			nDescItem	:= 0.00
			nPerDesItem := 0.00
			nDescTmp    := 0.00
			Return (.F.)
		EndIf
	EndIf
	
	nDescItem	:= nDescTmp
	nPerDesItem := nDescPerTmp
	nVlrTotAnt	:= nVlrTot			// Valor Total Anterior
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza total da venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		nVlrTot -= ( nDescItem )
	Else
		nVlrTot -= nDifer
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza total unit rio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrUnit := nVlrUnit - ( nDescItem /aItensVenda[Len(aItensVenda),nPosQuant])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza total do item ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTotItem := nTotalItem
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa refresh dos dados na tela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oVlrUnit:Refresh()
	oVlrTot:Refresh()
	oVlrTotItem:Refresh()
	
	// Total Parcial Anterior -->
	// Desconto Item:
	// Valor liquido -->
	
	Aadd( aItensTela, STR0029 + Transform(nVlrTotAnt,PesqPict("SL2","L2_VLRITEM")))
	
	Aadd( aItensTela, OemtoAnsi(STR0030) + Str(nDescPerTmp) + "%")
	
	Aadd( aItensTela, STR0031 + Transform(nVlrTotItem,PesqPict("SL2","L2_VLRITEM")))
	
	oListFita:SetItems( aItensTela )
	oListFita:GoBottom()
	oListFita:Refresh()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Func„o para movimentar o ListBox dos itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MoveList( @nPassos, @nAltura )
	
	aItensVenda[Len(aItensVenda),nPosVlrTot] := nVlrTotItem
	aItensVenda[Len(aItensVenda),nPosVlrUni] := nVlrUnit
	aItensVenda[Len(aItensVenda),nPosDesc]   := nDescItem
	aItensVenda[Len(aItensVenda),nPosPerDes] := nPerDesItem
	If cPaisLoc != "BRA"
		nPAcolsVUni   := aScan( aHeader,{|x| Trim(x[2])=="L2_VRUNIT"})
		nPAcolsVTot   := aScan( aHeader,{|x| Trim(x[2])=="L2_VLRITEM"})		
		//Realiza o acerto do aCols
		aCols[Len(aCols)][nPAcolsVUni] := nVlrUnit
		aCols[Len(aCols)][nPAcolsVTot] := aItensVenda[Len(aItensVenda),nPosQuant] * nVlrUnit
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Re-ativa a tecla F6 pois a operacao foi abortada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ActivDesact(.T.)

If lRet .And. nDescTmp > 0
	lDescItem := .F.
EndIf

nDescItem	:= 0.00
nPerDesItem := 0.00

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220Activ³ Autor ³ Fernando Godoy        ³ Data ³ 08/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ativa objetos na tela caso se tecla uma determinada tecla. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpC1 - Tecla.                                             ³±±
±±³          ³ ExpU1 - Array com as vari veis locais para utilizacao 	  ³±±
±±³          ³ nas rotinas. ou o objeto para efetuar refresh.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³Lj220Activ do SIGALOJA                      ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj220Active(oTmpQuant)

oTmpQuant:Enable()
oTmpQuant:Refresh()
oTmpQuant:SetFocus()

oDlgRapid:bGotFocus := { || SetFocus(oTmpQuant:hWnd) }


Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ChgHora  ³ Autor ³ Daniel / Sergio       ³ Data ³ 22/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Incrementa a Hora na Tela.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto da Hora                                     ³±±
±±³          ³ ExpC1 = Hora atual                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Static Function ChgHora(oHora,cHora)

Local cHoraAnt := cHora 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a hora mudou. So efetua o Refresh se houver alteracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !( cHoraAnt == ( cHora := Left( Time(), 5 ) ) ) 
	oHora:Refresh()
EndIf 	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Lj220ImpLoc³Autor ³Andre Veiga         ³ Data ³  21/04/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Essa trecho de codigo foi retirado da funcao lj220Prod para ³±±
±±³          ³tbem ser utilizado quando se carrega uma venda rapida com   ³±±
±±³          ³um orcamento jah cadastrado.                                ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³Lj220ImpLoc do SIGALOJA                     ³±±
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220ImpLoc(cTmpProd, lRet, nQuant, nPreco, cProduto, cQuant,;
nVlrTotItem, nDescItem, cTes , nVlrImpos, lCriaaCols,;
nPosItemVenda,nPrecoTab)
Local nC
Local nPosCols := 0
Local nAliqImp := 0
Local aTesImpInf := {}
Local lImpTotal:= .F.
Local lCalcImp := .T.

DEFAULT cTes 	   := Space(3)
DEFAULT nPrecoTab  := nPreco

nPosItemVenda := IIf(nPosItemVenda == Nil,0,nPosItemVenda)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ C lculo de Impostos pelo Roteiro da Amarra‡Æo TesXImpostos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cCalcImpV == "S"
		
	SB1->( dbSetOrder(1) )
	SB1->( dbSeek( cTmpProd ) )
	
	If Empty(cTes)
		cTes := Iif(!Empty(SB1->B1_TS),SB1->B1_TS,GetMV("MV_TESSAI"))
	Endif
	
	SF4->( dbSetOrder(1) )
	SF4->( dbSeek( IIf(!Empty(SB1->B1_TS),SB1->B1_TS,cTes) ) )
	If SF4->( ! Found() )
		//"O Tipo de Entrada e Saida n„o esta cadastrado, entre em contato com o Administrador do Sistema"
		//"Aten‡„o"
		MsgStop(OemToAnsi(STR0015), OemToAnsi(STR0016))
		lRet := .F.
	EndIf
	
	If lRet
		If !lQuant
			nQuant := cQuant
		EndIf
		//Simular aCols
		If lCriaaCols
			Lj220SimaCols(SB1->B1_CODPROD, nQuant, nPreco, SF4->F4_CODIGO)
			nPosItemVenda := If(nPosItemVenda==0,Len(aCols),nPosItemVenda)
		EndIf
		
		lImpTotal := .F.
		SFC->(DbSetOrder(1))
		SFC->(DbSeek(SF4->F4_CODIGO))
		While SFC->FC_TES == SF4->F4_CODIGO .And. !lImpTotal
			If SFC->FC_CALCULO == "T"
				lImpTotal := .T.       //Ha um imposto que calcula sobre total
			EndIf
			SFC->(DbSkip())
		End
		
		If !lImpTotal
		    nValTotIV   := 0
			nVlrTotItem := ( nPreco * nQuant )
						
			aImpVarSD2[1] := nQuant
			aImpVarSD2[2] := nPreco
			aImpVarSD2[3] := nVlrTotItem
			aImpVarSD2[4] := 0.00
			aImpVarSD2[5] := 0.00
			aImpVarSD2[6] := {}
			If cPaisLoc == "COL"
				aImpVarSD2[7] := SA1->A1_CGC
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Disparar rotina para executar o RdMake do c lculo dos Impostos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CalcTesxIp( "S",nVlrTotItem,0,cTmpProd,nPosCols,nPosItemVenda,"RAPIDA",nDescItem,nTotalDesc)
			
			If lCriaaCols .Or. Len(aImps) < nPosItemVenda
				AADD(aImps, aClone(aImpVarSD2))
			Else
				aImps[nPosItemVenda] := aClone(aImpVarSD2)
			EndIf
			
			nVlrImpos := 0
			For nC := 1 To Len( aImpVarSD2[6] )
				If aImpVarSD2[6,nC,4] <> 0
					AAdd(aImpCusto,{aImpVarSD2[6,nC,1],aImpVarSD2[6,nC,2],;
					aImpVarSD2[6,nC,3],aImpVarSD2[6,nC,4],;
					aImpVarSD2[6,nC,5],aImpVarSD2[6,nC,11],;
					aImpVarSD2[6,nC,12]})
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acumula no "nPreco" os Impostos que Incidem no Total do   ³
					//³ Item...                                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SubStr(aImpVarSD2[6,nC,5],2,1 ) == "1"
						nVlrImpos += aImpVarSD2[6,nC,4]
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acumula em "nValorBase" os Impostos que Incidem no Valor  ³
					//³ Total Base da Duplicata...                                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SubStr( aImpVarSD2[6,nC,5],1,1 ) == "1"
						AAdd(aImpVarDup,{aImpVarSD2[6,nC,1],aImpVarSD2[6,nC,4]})
					EndIf
				EndIf
			Next nC
			If cPaisLoc == "SAL"
			   lCalcImp    := SA1->A1_TIPO $ "1|2"   
			   aTesImpInf  := TesImpInf(SF4->F4_CODIGO)
			   //TES isento de imposto ou IVA 0%
			   If (Len(aTesImpInf) == 0 .Or. !lCalcImp .Or. Lj010ImpZero(aTesImpInf)) .And.;
			      nPrecoTab > 0 
			      
                  SFB->(DbSetOrder(1))
                  If SFB->(DbSeek("IVA"))
                     nAliqImp  := SFB->FB_ALIQ
                  EndIf
                  nPreco  := Round((nPreco/(1+(nAliqImp/100))),nDecimais)
			      nVlrTotItem := ( nPreco * nQuant )
			   EndIf
			EndIf			
		Else  //Calculo do imposto por total
			nVlrTotItem := ( nPreco * nQuant )
			aImps := RoteiroCalc(nVlrTotItem,nDescItem)
			nVlrImpos := 0
			For nC := 1 To Len( aImps[nPosItemVenda][6] )
				If aImps[nPosItemVenda,6,nC,4] > 0.00
					If SubStr(aImps[nPosItemVenda,6,nC,5],2,1 ) == "1"
						nVlrImpos += aImps[nPosItemVenda,6,nC,4]
					EndIf
				EndIf
			Next nC
			nPreco 		-= nDescItem
			If nQuant > 1
				nPreco += (nVlrImpos/nQuant)
			Else
				nPreco += nVlrImpos
			EndIf
		EndIf
		If lCriaaCols
		   nValTotIV  += nVlrImpos
		EndIf   
	EndIf
EndIf
cProduto := cTmpProd

Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Lj220SimaCols³Autor ³Bruno Sobieski      ³ Data ³  17/10/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Simula o acols e aHeader para o calculo de impostos variaveis ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³      ³        ³                                              ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao        ³±±
±±³          ³      ³        ³Lj220SimaCols do SIGALOJA                     ³±±
±±³          ³      ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220SimaCols(cProduto, nQuant, nPreco, cTes)

If Len(aHeader) == 0
	//Criar o aheader so com os campos necesarios para o calculo de impostos
	DbSelectArea("SX3")
	DbSetOrder(2)
	DbSeek("L2_PRODUTO")
	AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	x3_tamanho, x3_decimal, x3_valid,;
	x3_usado, x3_tipo, x3_arquivo, x3_context } )
	DbSeek("L2_TES")
	AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	x3_tamanho, x3_decimal, x3_valid,;
	x3_usado, x3_tipo, x3_arquivo, x3_context } )
	DbSeek("L2_CF")
	AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	x3_tamanho, x3_decimal, x3_valid,;
	x3_usado, x3_tipo, x3_arquivo, x3_context } )
	DbSeek("L2_QUANT")
	AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	x3_tamanho, x3_decimal, x3_valid,;
	x3_usado, x3_tipo, x3_arquivo, x3_context } )
	DbSeek("L2_VRUNIT")
	AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	x3_tamanho, x3_decimal, x3_valid,;
	x3_usado, x3_tipo, x3_arquivo, x3_context } )
	DbSeek("L2_VLRITEM")
	AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	x3_tamanho, x3_decimal, x3_valid,;
	x3_usado, x3_tipo, x3_arquivo, x3_context } )
	If DbSeek("L2_NIT")
		AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
	Endif
Endif

AAdd(aCols,Array(Len(aHeader)+1))
aCols[Len(aCols)][1]	:=	cProduto
aCols[Len(aCols)][2]	:=	cTes
aCols[Len(aCols)][3]	:=	SF4->F4_CF
aCols[Len(aCols)][4]	:=	nQuant
aCols[Len(aCols)][5]	:=	nPreco
aCols[Len(aCols)][6]	:=	nQuant * nPreco
If Len(aCols[Len(aCols)]) > 6
	aCols[Len(aCols)][7]	:=	""
EndIf
aCols[Len(aCols)][Len(aHeader)+1]	:=	.F.

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³lj220RollBºAutor  ³Andre Veiga         º Data ³  09/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizacao da funcao GetSx8Num para o controle do semaforo  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³          ³      ³        ³                                            ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao      ³±±
±±³          ³      ³        ³Lj220RollB do SIGALOJA                      ³±±
±±³          ³      ³        ³                                            ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function lj220RollBackSx8( nSaveSx8 )

// REVISAR !!!

//While (GetSx8Num(cAlias) > nSaveSX8)
//	RollBackSX8()
//EndDo 

RollBackSX8()

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função    ³ LJ220AbISS  ³ Autor ³ Fabiano Banin      ³ Data ³ 09/12/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição ³ Faz a verificação se o valor do ISS deve ser abatido no      ³±±
±±³           ³ valor total da venda.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          ³      ³        ³                                               ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao         ³±±
±±³          ³      ³        ³Lj220AbISS do SIGALOJA                         ³±±
±±³          ³      ³        ³                                               ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LJ220AbISS()

SA1->(DBSetOrder(1))
SA1->(MsSeek(cCliente))                                             

// REVISAR ESTE ITEM !!!

Return ( GetNewPar("MV_DESCISS", .F.) )

//Return ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função    ³ LJ220VlISS  ³ Autor ³ Fabiano Banin      ³ Data ³ 09/12/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição ³ Faz o cálculo do ISS e preenche o array de itens da venda.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          ³      ³        ³                                               ³±±
±±³ 22/03/05 ³xxxxxx³Daniel  ³Convertida p/ First a partir da funcao         ³±±
±±³          ³      ³        ³Lj220VlISS do SIGALOJA                         ³±±
±±³          ³      ³        ³                                               ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LJ220VlISS(nPos)
Local nAliqISS := 0
Local nBaseISS := 0
Local nReturn  := 0

Default nPos := 0

If nPos == 0

	aEval(aItensVenda, { |x,y| nReturn += LJ220VlISS(y) })

Else

	SB1->(DBSetOrder(1))
	SB1->(MsSeek(aItensVenda[nPos][03]))   //-- Produto
	
	SF4->(DBSetOrder(1))
	SF4->(MsSeek(aItensVenda[nPos][10]))   //-- TES
	
	If Upper(SF4->F4_ISS) == "1"
	
		nAliqISS := iIf( SB1->B1_ALIQISS > 0, SB1->B1_ALIQISS, GetMV("MV_ALIQISS") )
		nBaseISS := aItensVenda[nPos][04]   //-- Valor Total Item
	
		aItensVenda[nPos][21] := nBaseISS	//-- Base de ISS
	
		nReturn := aItensVenda[nPos][15] := NoRound(( ( nBaseISS * nAliqISS ) / 100 ), 2)   //-- Valor do ISS
	
	EndIf

EndIf
	
Return nReturn

Function LjGrLog(nHandle,cOrc,cLjArq,cImpressora,cPorta)

Local nTamCup    := FieldDic("L1_DOC",SD_FSIZE,"SL1")
Local cCup 		 := Space(nTamCup)
Local cCaixa	 :=	xNumCaixa()
Local nRet
Local nLen       := 0
Local lRet      := .T. 


// ESTA FUNCAO PODE CONTER MAIS 5 CARACTERES AO FINAL DA STRING SE FOR VENDA TEF = (#TEF#)
// CONSIDERAR CASO SEJA NECESSÁRIA A CRIACAO DE NOVOS PARAMETROS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Numero do Cupom Fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal
	cCup := Space(10)
	nRet := IFPegCupom( nHdlECF, @cCup )
	If ! Empty(cCup) .and. ( Funname() == "LOJA010" .or. FunName() == "LOJA701" .OR. Funname() == "LOJA020" )
		cCup := Strzero( (Val(cCup)+1), nTamCup )
	Endif
Endif

// Verifica a existencia do diretorio de Log
ChkLogDir()

cLjArq := 'LJ'+cOrc+'.'+cCaixa
If File(LOG_DIR+cLjArq)
	Ferase(LOG_DIR+cLjArq)
Endif
nHandle := Fcreate(LOG_DIR+cLjArq,0)
If Ferror() != 0
	MsgAlert(STR0024, cLjarq) // "Nao foi possivel criar arquivo de Log."
	lRet := .F. 
EndIf
// Manter a string cImpressora sempre com 30 posicoes para não pergar informacoes a mais do TEF

If lRet 
	nLen = len(cImpressora)
	cImpressora = iif(nLen==0,space(30),iif(nLen>=30,substr(cImpressora,1,30),substr(cImpressora,1,nLen)+space(30-nLen)))
	Fwrite(nHandle, Encript(cOrc+cCup+cImpressora, 0))
EndIf 	
	
Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ChoicAdm  ³ Autor ³ Sergio Silveira       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita a escolha da Administradora da forma de pagto.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpC1 - Forma de pagamento. Ex: 1                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChoicAdm( aAdm, cTipoAdm, oComboAdm, cComboAdm, oCheckPag )

Local aArea := GetArea()
Local lRet  := .F.

aAdm := {}
SA1->( dbSetOrder( 7 ) ) 

If SA1->( MsSeek( "4"+cTipoAdm ) ) 
	While !SA1->( Eof() ) .And. SA1->A1_TIPOADM == cTipoAdm .And. SA1->A1_IDENT == "4"
		AAdd( aAdm, SA1->A1_PESSOA + " - " + Capital( SA1->A1_NOME ) )
		SA1->( dbSkip() )
	EndDo
EndIf 

If Len(aAdm) > 0
	lRet := .T.
	oComboAdm:SetITems( aAdm )
	oComboAdm:Enable()
	cComboAdm := aAdm[1]
Else
	aAdm := {}         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ E necessario efetuar um SetItems com um elemento em branco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oComboAdm:SetITems( { " " } )	
	oComboAdm:Disable()
	cComboAdm := ""
EndIf
If IsMoney(cTipoAdm)         
	aAdm := {}        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ E necessario efetuar um SetItems com um elemento em branco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oComboAdm:SetITems( { " " } )
	cComboAdm := ""            
	oComboAdm:Disable()
	oCheckPag:Disable()
	oCheckPag:Refresh()
EndIf

oComboAdm:Refresh()

RestArea( aArea )

Return lRet    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj010CbFor³ Autor ³ Fernando Godoy	    ³ Data ³ 31.07.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida forma do ComboBox 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SigaLoja													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj010CbFor(oCheckPag,lCheckPag,aMatriz,cComboPag,aItens)

Local cEspecie := "DINHEIRO"

If Len(aPgtos) > 1
	
	If Upper(cComboPag) == cEspecie
		lCheckPag := .F.
		oCheckPag:Disable()
		oCheckPag:Refresh()
	Else
		// Verifica se o CheckBox "Utiliza nas próximas parcelas" vira marcado ou desmarcado
		lCheckPag := (AllTrim(aItens[Ascan( aItens, { |x| x[1] = cComboPag } )][2]) $ GetMV("MV_PRXPARC"))
		oCheckPag:Enable()
		oCheckPag:Refresh()
	EndIf
Else
	lCheckPag := .F.
	oCheckPag:Disable()
	oCheckPag:Refresh()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjSetGet  ³ Autor ³ Sergio Silveira        ³ Data ³01/05/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Permite a carga e recuperacao de conteudos em um array estatico³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpX1 := LjSetGet( ExpC1, ExpX1, ExpL1 )                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjSetGet( cVar, xSet, lReset )

STATIC aSetGet := {} 

Local nScan := 0 
Local xGet  := NIL 
 
DEFAULT lReset := .F. 
                                                                
cVar := Upper( AllTrim( cVar ) )

If lReset
	aSetGet := {} 
Else 
	If ValType( xSet ) <> "U" 
		If Empty( nScan := AScan( aSetGet, { |x| x[1] == cVar } ) )
			AAdd( aSetGet, { cVar, xSet } ) 
		Else 
			aSetGet[ nScan, 2 ] := xSet 	                                                               
		EndIf	
	Else 

		If !Empty( nScan := AScan( aSetGet, { |x| x[1] == cVar } ) )
			xGet := aSetGet[ nScan, 2 ] 			
		EndIf 	
	
	EndIf 
EndIf 	
                 
Return( xGet ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Lj220ImpCli ³ Autor ³Sergio Silveira        ³ Data ³ 25/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir o codigo, descricao do cliente                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj220ImpCli(ExpO1,ExpC2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Dialog onde sera apresentado o objeto                ³±±
±±³          ³ ExpC2 = Codigo do cliente                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Venda Rapida ( LOJA220A )                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJ220ImpCli( cCodCliente, oNome )

Local nOrdCli
Local nRegCli

If ValType( cCodCliente ) != "U" 
   
	nOrdCli := SA1->( IndexOrd() )
	nRegCli := SA1->( Recno() )

	SA1->( DBSetOrder( 1 ) )
	SA1->( MsSeek( cCodCliente  ) )
	
	oNome:SetText( AllTrim( SA1->A1_PESSOA ) + ' - ' + AllTrim( SA1->A1_NOME ) ) 

	SA1->( dbSetOrder( nOrdCli ) )
	SA1->( MsGoto( nRegCli ) )

EndIf

Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³LjExclItVd  ³ Autor ³Sergio Silveira        ³ Data ³12/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Chamada da funcao de cancelamento dos itens                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjExclItVd()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Venda Rapida ( LOJA220A )                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function LjExclItVd(oVlrTot, nVlrTot, nItem, nAltura, nPassos,oDlgRapid, nVlrUnit, nVlrTotItem,;
		 cCaixa, cOrcam, cNumSX8, cProduto, cDescrProd, cTmpProd, nQuant, nTmpQuant, nDescItem,;
		 nPreco, nPerDesItem,oCaixa,oQuant,oVlrUnit,oVlrTotItem,	oTmpProd,oTmpQuant,oFotoProd, lTeclouF4,;
		 lTeclouF5,lTeclouF6,lTeclouF7,lTeclouF8,lTeclouF9,lTeclouF2,lTeclouF11,lTeclouF12,nSaveSx8,oOrcam,oProduto,oDescrProd )

If lExclui

	lTeclouF9 := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao de exclusao do item                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LjExclUlt(oVlrTot,@nVlrTot,@nItem,@nAltura,@nPassos,oDlgRapid,@nVlrUnit,@nVlrTotItem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna o foco para o get do produto                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTmpProd:SetFocus() 
		
	If cPaisLoc<>"BRA" .and. Len(aItensVenda)==0
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso seja outro pais e tenha excluido todos os itens       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj220RollBackSx8( nSaveSx8 )
		Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
					@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
					@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
					oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
					oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
					@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF2,@lTeclouF11,@lTeclouF12,nSaveSx8)
					

	EndIf                              
	
EndIf 	

Return( nil ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³LjValCat    ³ Autor ³Sergio Silveira        ³ Data ³28/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a existencia das categorias financeiras para as        ³±±
±±³          ³formas de pagamento configuradas para a venda                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LjValCat()                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> .T. -> categorias cadastradas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Venda Rapida                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjValCat()                   

Local aTiposForma := {}                    

Local cCatVend    := ""

Local lRet        := .T.

Local nTamCat     := 0
Local nLoop       := 0    

nTamCat     := FieldDic("ED_CODCAT",SD_FSIZE,"SED")
cCatVend    := PadR( GetMV( "MV_CATVEND" ), nTamCat ) 

If !Empty( cCatVend ) 
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Possui categoria generica informada                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a categoria existe                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SED->( dbSetOrder( 1 ) ) 
	If !SED->( MsSeek( cCatVend ) ) 
		MsgInfo( STR0162 + cCatVend ) 
	   lRet := .F.
   Endif 
   
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as formas de pagamento cofiguradas para a venda                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aFormas := LjGetForma()    
	
	For nLoop := 1 to Len(aFormas)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dinheiro ou cheques nao necessitam de condicao de pagamento ou administradora ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aFormas[ nLoop, 1 ] $ "1|2" 
			AAdd( aTiposForma, aFormas[ nLoop, 1 ] ) 
		Else 
	 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existem condicoes de pagamento para a forma                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SE6->( dbSetOrder( 3 ) ) 
			If SE6->( dbSeek( aFormas[ nLoop, 1 ] ) ) 
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existem administradoras para a forma                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA1->( dbSetOrder( 7 ) ) 
				If SA1->( dbSeek( "4" + SE6->E6_CODFORM ) ) 
					AAdd( aTiposForma, aFormas[ nLoop, 1 ] ) 				
				EndIf 
			EndIf 
		EndIf 		
		
	Next nLoop                    
	
	For nLoop := 1 to Len( aTiposForma ) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se possui as categorias informadas e cadastradas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTipo := aTiposForma[ nLoop ]
		                                             
		Do Case 
		Case cTipo == "1" // "Dinheiro"                       
		
			cCatVend := PadR( GetMv( "MV_CATDINH" ), nTamCat ) 
			
			If Empty( cCatVend ) 
				MsgInfo( STR0163 ) //"A categoria financeira para a forma de pagamento dinheiro nao esta informada.Contate o administrador do sistema."
				lRet := .F. 
			Else 			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a categoria existe                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SED->( dbSetOrder( 1 ) ) 
				If !SED->( MsSeek( cCatVend ) ) 
					MsgInfo( STR0164 + cCatVend ) // "A categoria financeira definida para a forma de pagamento dinheiro nao esta cadastrada.Contate o administrador. Codigo : "
					lRet := .F. 					
				EndIf		
			EndIf 	
			                                            
		Case cTipo == "2" // "Cheques" 

			cCatVend := PadR( GetMv( "MV_CATCHEQ" ), nTamCat ) 
			
			If Empty( cCatVend ) 
				MsgInfo( STR0165 ) // "A categoria financeira para a forma de pagamento cheques nao esta informada.Contate o administrador do sistema."
				lRet := .F. 				
			Else 			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a categoria existe                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SED->( dbSetOrder( 1 ) ) 
				If !SED->( MsSeek( cCatVend ) ) 
					MsgInfo( STR0166 + cCatVend ) // "A categoria financeira definida para a forma de pagamento cheques nao esta cadastrada.Contate o administrador. Codigo : "
					lRet := .F. 					
				EndIf		
			EndIf 	
		
		Case cTipo == "3" // "Cartao de credito" 
		
			cCatVend := PadR( GetMv( "MV_CATCCRD" ), nTamCat ) 
			
			If Empty( cCatVend ) 
				MsgInfo( STR0167 ) // "A categoria financeira para a forma de pagamento cartao de credito nao esta informada.Contate o administrador do sistema."
				lRet := .F. 
			Else 			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a categoria existe                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SED->( dbSetOrder( 1 ) ) 
				If !SED->( MsSeek( cCatVend ) ) 
					MsgInfo( STR0168 + cCatVend ) // "A categoria financeira definida para a forma de pagamento cartao de credito nao esta cadastrada.Contate o administrador. Codigo : "
					lRet := .F. 					
				EndIf		
			EndIf 	
		
		Case cTipo == "4" // "Cartao de debito" 

			cCatVend := PadR( GetMv( "MV_CATCDEB" ), nTamCat ) 
			
			If Empty( cCatVend ) 
				MsgInfo( STR0169 ) // "A categoria financeira para a forma de pagamento cartao de debito nao esta informada.Contate o administrador do sistema."
				lRet := .F. 
			Else 			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a categoria existe                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SED->( dbSetOrder( 1 ) ) 
				If !SED->( MsSeek( cCatVend ) ) 
					MsgInfo( STR0170 + cCatVend ) // "A categoria financeira definida para a forma de pagamento cartao de debito nao esta cadastrada.Contate o administrador. Codigo : "
					lRet := .F. 					
				EndIf		
			EndIf 	
		
					
		Case cTipo == "5" // "Vale"
		
			cCatVend := PadR( GetMv( "MV_CATVALE" ), nTamCat ) 
			
			If Empty( cCatVend ) 
				MsgInfo( STR0171 ) // "A categoria financeira para a forma de pagamento vale nao esta informada.Contate o administrador do sistema."
				lRet := .F. 
			Else 			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a categoria existe                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SED->( dbSetOrder( 1 ) ) 
				If !SED->( MsSeek( cCatVend ) ) 
					MsgInfo( STR0172  + cCatVend ) // "A categoria financeira definida para a forma de pagamento vale nao esta cadastrada.Contate o administrador. Codigo : "
					lRet := .F. 
				EndIf		
			EndIf 	
		
		EndCase 
	
	Next nLoop      
	
EndIf 	        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a categoria de sangria                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCatSang := PadR( GetMV( "MV_CATCXEN" ), nTamCat ) 

If Empty( cCatSang )    

	lRet := .F.
	MsgInfo( STR0175  ) 
   //"A categoria financeira para o recebimento da Sangria do caixa nao esta informada.Contate o administrador do sistema.Parametro MV_CATCXEN."
Else 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a categoria existe                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SED->( dbSetOrder( 1 ) ) 
	If !SED->( MsSeek( cCatSang ) ) 
		MsgInfo( STR0176 ) 
		//"A categoria financeira definida para o recebimento da Sangria do caixa nao esta cadastrada.Contate o administrador do sistema.Parametro MV_CATCXEN."
		lRet := .F.
   Endif 

EndIf 	   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a categoria de entrada de troco                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCatEntTr := PadR( GetMV( "MV_CATCXSA" ), nTamCat ) 

If Empty( cCatEntTr ) 

	lRet := .F.
	MsgInfo( STR0177 )
	//	"A categoria financeira para o pagamento da entrada de troco do caixa nao esta informada.Contate o administrador do sistema.Parametro MV_CATCXSA."
Else 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a categoria existe                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SED->( dbSetOrder( 1 ) ) 
	If !SED->( MsSeek( cCatEntTr ) ) 
		MsgInfo( STR0178 )
		//"A categoria financeira definida para o pagamento da entrada de troco do caixa nao esta cadastrada.Contate o administrador do sistema.Parametro MV_CATCXSA."
		lRet := .F.
   Endif 

EndIf 	   
	
Return(lRet)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjGetPreco³ Autor ³ Sergio Silveira       ³ Data ³01/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre janela gen‚rica para digitacao de um texto.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - Sucesso ou fracasso.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjGetPreco( cTitle, cText, uVar, cBmpFile, oDlgRapid, nMoedaPrv )

Local lOk	:= .F.  

Local oDlg
Local oBitmap
Local oGet         

Local uTemp := uVar

DEFAULT cText := ""

DEFINE MSDIALOG oDlg FROM 05, 10 TO 115,300 TITLE cTitle OF oDlgRapid PIXEL

If ! Empty( cBmpFile )
	@ 10,05 BITMAP oBitmap RESOURCE cBmpFile SIZE 20, 20 PIXEL ADJUST NO BORDER OF oDlg
	oBitmap:bGotFocus := { || SetFocus(oGet:hWnd) }
EndIf

@ 11,30 SAY cText SIZE 100,8 PIXEL OF oDlg
@ 10,95 MSGET oGet VAR uTemp PICTURE PesqPict("SL2","L2_VLRITEM") SIZE 45,8 PIXEL OF oDlg VALID LjMsgVal(uTemp,.F.)

DEFINE SBUTTON FROM 35,075 TYPE 1 ENABLE OF oDlg ACTION ( oDlg:End(), lOk := .T. ) DEFAULT PIXEL
DEFINE SBUTTON FROM 35,111 TYPE 2 ENABLE OF oDlg ACTION ( oDlg:End(), lOk := .F. ) PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

If lOk
	uVar := uTemp
EndIF

Return lOk

