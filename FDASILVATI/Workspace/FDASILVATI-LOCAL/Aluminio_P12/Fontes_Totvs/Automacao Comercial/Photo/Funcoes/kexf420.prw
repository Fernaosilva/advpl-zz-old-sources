#Include "FIVEWIN.CH"
#Include "TCBROWSE.CH"
#Include "KEXF420.CH"                      

#DEFINE _PICTURE	16

/*                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ KEXF420   ³ Autor ³ Almeida               ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Forma  de Pagamento                                          ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    					                                ³ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß      

*/              
Function KEXF420(nTaxaMoeda)
          
Local aSetKey     := GetTecla() // Grava teclas
Local oGroup
Local aSays       := {}
Local aButtons    := {}
Local aParc       := {}
Local aCheque 	  := {}
Local aDadosCh    := {}
Local aTEfCh	  := {}         //tef
Local aTefCD	  := {}         //tef
Local aTefCC	  := {}         //tef
Local aTefCCb	  := {}         //tef
Local aDesc 	  := {}
Local aItens      := {}
Local aGetArea    := GetArea()
Local aCondicoes  := Lj010CondP()
Local aTempCond	  := Aclone(aCondicoes)
Local cMeio       := "CD"
Local ctipo       := {OemtoAnsi(STR0020),OemtoAnsi(STR0021)} //Cartao de Credito / Cartao de Debito  
Local cList       := OemtoAnsi(STR0020)                       
Local cItemForma  := AllTrim(GetMv("MV_FORMPAD"))
Local cChoicForm  := cItemForma
Local cAdmin	  := ""          // Administradora Financeira
Local cForma      := "" 
Local cRetorno    := ""
Local cCondImp    := ""  
Local cImpressora := IIf(alltrim(cVersao) = "5.07","EPSON TM-300AF",LJGetStation("IMPFISC"))
Local lDuplica    := .F.
Local lProcessa   := .T.
Local lGetCheque  := .F.
Local lRet        := .F.
Local lRetTroco   := .T.
Local lRetTela	  := .F.
Local lCheckBox   := .F.
Local lVoltouCh	  := .F.
Local lDinheiro   := .F.
Local lNegociada  := .F.
Local lAvalia	  := .T.
Local lDescCond   := .T.
Local lAbilita    := .T. 
Local lProc       := .T.
Local nI
Local j    	      :=  1
Local nTmpJuros	  :=  0
Local nCh		  :=  1 
Local nDescAnt    :=  0				      // Valor inicial para o desconto
Local nPerDescAnt :=  0				      // Valor em % inicial do Desconto
Local nGuardaDesc := nDescAlm 
Local uRet                             // Tipo de Variavel nao Definido 
Local nVlrLiq	  := 0
Local oFnt2
Local lUsouFator  := .F.
Local bSetKeyF4   := SetKey(VK_F4)
Local bSetKeyF5   := SetKey(VK_F5)
Local bSetKeyF6   := SetKey(VK_F6)
Local bSetKeyF7   := SetKey(VK_F7)
Local bSetKey15   := SetKey(15)        //CTR-0
Local oCarDinh
Local oCombo
Local oCarValor
Local oCarParc
Local oCarData
Local oDlgCartao
Local oCarData1
Local oCarAdm
Local oAdmin
Local oButton12
Local oButton13
Local oButton2
Local oButton3
Local oDescTotal
Local oChoicForm
Local oChoicCond
Local oTotal
Local oCheck
Local oFntFecha
Local oFntFecha1
Local oCheckTr
Local oFntFecha2
Local oFntFecha3
Local oFntFecha4
Local oFntFecha5
Local oDesPerTot    
Local oTDinheiro
Local oTCheque
Local oTCarCre
Local oDinheiro
Local oCheque
Local oCarCre
Local _nAntSin   //Variavel para guardar o Sinal para paises <> do Brasil
Local nValBrinde:= 0
Local _lBrindeFid := .F.
Local _nI
Local _nPosPA2
Local _nCont := 0
Local _nVolta := .F.
Local aMoeda  := {}
Local _nX
Local cPictDesc := PesqPict("SL1","L1_DESCONT",14,IIf(Type("nMoedaCor")#"U",nMoedaCor,1))
Local _lVendido := .F.
Local _nP
Local _lDel := .F.
Local _lTodosDel := .T.
Local _lIsEnvelo:= .F.
Local aReceb := {}                                    
Local dDtCheque		//Armazena a data do Cheque
Local I , nY

Private oListCond
Private nDesPerTot	:= 0
Private nDescTotal	:= 0
Private oNcc
Private nAt 
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
Private nDesc       := 0  
Private nDescs      := 0    
Private nTaxa       := 0 // O pagamento sempre ocorre com base na Taxa indicaca no inicio do Sistema

If Type("aItensPA2") # "A"
	aItensPA2 := {}
EndIf
nMoedaCor  := 1       // O pagamento sempre ocorre com base na moeda padrao
If cPaisLoc # "BRA"		//Chile e Mexico 
   nDecs      := MsDecimais(nMoedaCor)
   nValorBase := Round(nValorBase,nDecs)
   For _nX	:=	1 To MoedFin()
      If(!(Empty(GetMv("MV_MOEDA"+Ltrim(STR(_nX))))))
		 AAdd(aMoeda,GetMv("MV_MOEDA"+Ltrim(STR(_nX))))
      Else
	     Exit
      Endif
   Next _nX
   If Type("aHeader")#"U" .And. Type("aCols")#"U"
      Private aHeaderPad  := aClone(aHeader)   //Armazena como backup o aHeader do padrao
      Private aColsPad    := AClone(aCols)    //Armazena como backup o aCols do padrao   
   EndIf   
Endif       
Private aAnterior   := {}   
Private aHeader     := {}
Private aCols       := {}
Private aRotina     := {{,,0,4}}
Private apgtos      := {}
Private cItemCond   := IIF(!FunName() $ "KEXA172|KEXA170",LjItemCond(aCondicoes),;
						IIf (Len(aCondicoes) > 0, aCondicoes[1],(Help(" ","1","NOCONDCAD"),"")))
Private cImFisc     := ALLTRIM(GETMV("MV_IMFISC"))   
If cImFisc ==  "A"
	Private	lEnvelope := .T.  // Abate o Valor da Venda (Cupom Fiscal)
Else
	Private	lEnvelope := .F.  // Nao e Abatido do Valor da Venda (Nao Fiscal e Sem Nota)
Endif
Private nSinTel     := 0
Private nValBasTel  := 0
Private cChoicCond  := SubStr(cItemCond,6,22)
Private cCadastro   := OemToAnsi(STR0047)           // "Condicoes de Pagamento"
Private cNumCart    := space(20)
Private ctel        := ""
Private cSimbMoeda  := ALLTRIM(GetMv("MV_SIMB1"))
Private lTeclou     := .F.
Private nVlrTot     := nValorBase 
Private nResta      := 0                          // nResta e o valor a pagar abatido desconto e sinal
Private nValor      := 0
Private nTrValor    := 0  
Private nTotal	     := 0                          // nTotal e o Valor - os Descontos
Private nOpc        := 1                          // 1 - Visualizar  2 - Alterar
Private nFalta      := 0
Private nSomaDes    := 0
Private nCheque     := 0 
Private aDadosCart  := {}
Private nVlrOrig    := nValorBase   // Valor original da venda
Private oCheckBox,oTValor,oTSinal,OTDesc,oTResta,oTTroco,oValor
Private oSinal,ODesc,oResta,oTroco,oTValorBase,oValorBase,oFalta
Private oNumCart,oTNumCar,oGet,oDlg1, oFont, oDlgFecha   
Private oNccWindow,oFntNcc,oFntNcc1,oNcc,oNccUsada,oGet
Private oEntrada, oFinanciado, oDlgLoja
Private nY           := 0
Private nDecimais    := 0
Private nPosDot      := 0
Private lCombo       := .T.
Private aFidel       := {}	//Matriz que contem o premio da Fidelidade       
Private _cCliPad   := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])
Private _cLojaPad  := PadR(GetNewPar("MV_LOJAPAD","01"),2)
Private _lCheckTr  := .F.
Private oTValFid,oValFid
Private _lDescItem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se na venda for cliente conta corrente, e os Campos³
//³ A1_DIAFIXO, A1_DIAFIX2 e A1_DIASPRAZ estiverem em          ³
//³branco, não deixa prosseguir com a venda                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE4")
DbSetOrder(1)
If MsSeek(xFilial("SE4") + cItemCond)       
	If (SE4->E4_CORRENT == "S" .AND.	Empty(SA1->A1_DIAFIXO) .AND. Empty(SA1->A1_DIAFIX2) .AND. Empty(SA1->A1_DIASPRA))
		//O cliente e um Conta Corrente, e os campos DIAS PRAZO ou DIAS FIXO nao estao informados no Cadastro de Cliente. Verifique!
		MsgStop(STR0127+AllTrim(SA1->A1_COD)+"-"+SA1->A1_LOJA+STR0128) 
		ActivDesact(.T.)
		GetTecla(aSetKey)// Restaura as Teclas de Atalho 
		Return(aPgtos)
	EndIf 	
EndIf

If FunName() # "LOJA220"
	aItensGeral := {}
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena o valor da variavel lDescItem quando for venda rapida	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	_lDescItem  := lDescItem	
	
	// faz o tratamento de ISS na venda para o Brasil
	If cPaisLoc == "BRA" 
       nVlrTot -= npValIss
       nValorBase -= npValIss	   
	Endif	
EndIf	

nPosDot := At(".",PesqPict("SL1","L1_DESCONT",_PICTURE,nMoedaCor))
If nPosDot == 0
	nDecimais := 0
Else
	nDecimais := Rat("9",PesqPict("SL1","L1_DESCONT",_PICTURE,nMoedaCor)) - nPosDot
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel utilizada no KEXFA30 (1-Troco em Ncc;  2-Troco em Dinheiro)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Public _nCheckTr    := 1    // Variavel utilizada no KEXFA30 (1-Troco em Ncc;
                            // 2-Troco em Dinheiro)
Public _nUsaNCC    := 2    //1 - Usou NCC, 2 - Sempre em Dinheiro

//Nao permitir faturar quando o sinal for maior que o valor dos itens
If FunName() $ "LOJA220" .And. cPaisLoc $ "SAL|CHI|GUA|NIC"
	If nValorBase <= 0
		_lIsEnvelo  := .F.
		For _nI := 1 to Len(aItensPA2)
			If _lIsEnvelo  := !Empty(aItensPA2[_nI][1])
				Exit
			EndIf
		Next _nI
		
		If _lIsEnvelo
			//"Nao e possivel finalizar um envelope com valor menor ou igual a zero!"
			//"Utilize a opcao de Reutilizacao para a efetuar baixa do mesmo."
			MsgStop(STR0112+chr(13)+STR0113)
		Else
			//"Nao e possivel efetuar venda com valor menor ou igual a zero!"
			MsgStop(STR0114)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ativa teclas de funcao 					   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ActivDesact(.T.)
		GetTecla(aSetKey)// Restaura as Teclas de Atalho
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Volta o valor da variavel lDescItem quando for venda rapida		     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lDescItem := _lDescItem		
		
		Return(aPgtos)
	Else
		If !KDVerItens()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ativa teclas de funcao 					 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ActivDesact(.T.)
			GetTecla(aSetKey)// Restaura as Teclas de Atalho
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Volta o valor da variavel lDescItem quando for venda rapida		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lDescItem := _lDescItem
			
			Return(aPgtos)
			
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e'necessario excluir um brinde, caso tenha excluido o produto que originou   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
For _nI := 1 to Len(aItensPA2)

	If aItensPA2[_nI,9] == "D" .And. !Empty(aItensPA2[_nI,10])

		MsgAlert(OemToAnsi(STR0110+Substr(aItensPA2[_nI,10],1,15)+STR0111+StrZero(_nI,3)),OemToAnsi(STR0018))
		//"É necessário excluir o brinde do produto " ### "no item : " ### "Atencão"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ativa teclas de funcao 					 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ActivDesact(.T.)				
		GetTecla(aSetKey)// Restaura as Teclas de Atalho				
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If FunName() $ "LOJA220"
			lDescItem := _lDescItem
		EndIf 		
	
		Return(apgtos)
		
	EndIf
Next _nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existem envelopes que ja foram vendidos simultaneamente em outras estacoes	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
For _nI := 1 to Len(aItensGeral)
	IF Substr(aItensGeral[_nI],1,1) == "E"

		_nVolta := .F.
		_lDel   := .F.			
		_lTodosDel := .T.		
		//Verifica se o item foi deletado da venda
	   _nPosPA2 := ASCAN(aItensPA2,{ |x| x[1]+x[2]+x[3] == SubStr(aItensGeral[_nI],2,10)+SubStr(aItensGeral[_nI],15,8) })
		If _nPosPA2 > 0
			If aItensPA2[_nPosPA2,8] == "S"		//verifica na matriz que controla os itens dos envelopes
				_lDel := .T.
				For _nCont := _nPosPA2 to Len(aItensPA2)		//verifico todos os itens do envelope
					//Para nao demorar na verificacao da matriz aItensPA2 (que contem todos os itens da venda)
					//saiu fora quando todos os itens nao estiverem deletados ou quando mudou de item na matriz
					If aItensPA2[_nCont,1]+aItensPA2[_nCont,2]+aItensPA2[_nCont,3] == SubStr(aItensGeral[_nI],2,10)+SubStr(aItensGeral[_nI],15,8)
						If aItensPA2[_nCont,8] == "N"
							_lTodosDel := .F.
							Exit
						EndIf
					Else
						_nVolta := .T.
						Exit
					Endif
				Next _nCont
			EndIf
		EndIf

		//Se necessario pulo a verificacao do envelope porque todos os itens foram deletados
		If _nVolta .Or. (_lDel .And. _lTodosDel)
			Loop
		Endif
				
		dbSelectArea("PA1")
		dbSetOrder(1)
		If MsSeek(xFilial("PA1") + Substr(aItensGeral[_nI],2,10) + Substr(aItensGeral[_nI],15,8))
			If PA1->PA1_FLGSTA $ "F/T/A/E/U/D/C"			
				MsgInfo(OemToAnsi(STR0106+SubStr(aItensGeral[_nI],2,10)+STR0107+SubStr(aItensGeral[_nI],15,6)+"/"+SubStr(aItensGeral[_nI],21,2)+;
				STR0108+Status(PA1->PA1_FLGSTA)+CHR(13)+STR0109),OemToAnsi(STR0018))
				//"O envelope " ### " do cliente " ### " esta com a condicao : " ###
				//"Nesta condicao nao pode ser vendido." ### "Atencao!"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ativa teclas de funcao 						³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ActivDesact(.T.)				
				GetTecla(aSetKey)// Restaura as Teclas de Atalho				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
				If FunName() $ "LOJA220"
					lDescItem := _lDescItem
				EndIf 				
			
		  		Return(apgtos)
			EndIf
		EndIf
	EndIf
Next _nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zera o credito da Fidelidade			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
_nValFid    := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o programa de Fidelidade	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFidel := KEXA940(.T.)
// Controle Ncc's como Forma de Pagto.
nNccUsada   := 0          
aNccItens	:=	{}           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 19,34 BOLD   //Largura x Altura
DEFINE FONT oFntFecha1 NAME "TIMES NEW ROMAN" SIZE 7,16
DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD
DEFINE FONT oFntFecha3 NAME "Ms Sans Serif" BOLD
DEFINE FONT oFntFecha4 NAME "Mono As" SIZE 6,10
DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe NCC para o Cliente.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Substr(GetMV("MV_USACRED"),2,1) == "S" .and. Alltrim(FunName()) # ("KEXA010")
	If len(aNccItens) = 0
		If nModulo == 72
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Permite adcionar as NCC's conforme uma regra de negocio do ³
			//³cliente.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			KEXF230()
		Else

			SE1->(DbSetOrder(8))
			SE1->(MsSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA+"A",.T.))
			While ! SE1->(Eof()) .and. SE1->E1_CLIENTE == SA1->A1_COD .and.;
		    		SE1->E1_LOJa == SA1->A1_LOJA .and. SE1->E1_STATUS == "A"
					If SE1->E1_TIPO $ MV_CRNEG
							aadd(aNccItens,{.f.,SE1->E1_SALDO,SE1->E1_NUM,SE1->E1_EMISSAO,SE1->(Recno())})
	            EndIf
					SE1->(DbSkip())
			Enddo
			SE1->(DbSetOrder(1))
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desativa teclas de funcao tempor rimente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ActivDesact(.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If FunName() $ "LOJA220"
		lDescItem := _lDescItem
	EndIf	
	
	If len(aNccItens) > 0

		DEFINE MSDIALOG oNccWindow TITLE OemToAnsi(STR0084) FROM 10,15 TO 270,280 OF GetWndDefault() PIXEL
		
		DEFINE FONT oFntNcc  NAME "Ms Sans Serif" BOLD
		DEFINE FONT oFntNcc1 NAME "Arial" SIZE 15,20 BOLD
    
		@ 90,02 TO 111,132 LABEL OemToAnsi(STR0085) OF oNccWindow PIXEL
		@ 98.5,30 SAY oNccUsada VAR nNccUsada SIZE 99,10 PIXEL OF oNccWindow Picture PesqPict("SE1","E1_SALDO",_PICTURE,nMoedaCor) RIGHT COLOR CLR_HRED Font oFntNcc1

		@ 2,2 LISTBOX oNcc FIELDS HEADER "",OemToAnsi(STR0006),OemToAnsi(STR0087),OemToAnsi(STR0088);
		FIELDSIZES 14, 40, 30, 30 SIZE 130,83  PIXEL OF oNccWindow
		
		oNcc:SetArray(aNccItens)
		
		oNcc:bLDblClick := { || (aNccItens[oNcc:nAt,1] := ! aNccItens[oNcc:nAt,1]),;
		nNccUsada := 0 ,;
		aEval(aNccItens,{|x| nNccUsada += if(x[1],x[2],0)}) ,;
		oNccUsada:Refresh() }
		
		oNcc:bLine := { || {If(aNccItens[oNcc:nAt,1],oOk,oNo),;
		Transform(aNccItens[oNcc:nAt,2],PesqPict("SE1","E1_SALDO",_PICTURE,nMoedaCor)),;
		aNccItens[oNcc:nAt,3],;
		aNccItens[oNcc:nAt,4]}}
		
		DEFINE SBUTTON FROM 115,105 TYPE 1 ACTION oNccWindow:End()ENABLE PIXEL OF oNccWindow
		
		ACTIVATE DIALOG oNccWindow CENTERED
		
	Else
		nNccUsada := 0
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa teclas de funcao 						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ActivDesact(.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If FunName() $ "LOJA220"
		lDescItem := _lDescItem
	EndIf	
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica como sera aplicado o premio da Fidelidade	 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If Len(aFidel) > 0
	/*  Estrutura da matriz da Fidelidade
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³[1][pos1] -> utilizou premiacao (S/N) 	 										³
	³[1][pos2] -> tipo : P - percentual, V - valor, B - brinde 					³
	³[1][pos3] -> perc. de desconto, valor de desconto, cod. do brinde 		³
	³[1][pos4] -> quantidade do brinde 													³
	³[1][pos5] -> pontos desta premiacao 												³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If aFidel[1][1] <> "N"
		If aFidel[1][2] == "P"		//Se o premio da Fidelidade for percentual de desconto
			_nValFid    := Round(nValorBase * aFidel[1][3]/100,2)
		ElseIf aFidel[1][2] == "V"		//Se o premio da Fidelidade for valor de desconto
			_nValFid    := aFidel[1][3]
		ElseIf aFidel[1][2] == "B"		//Se o premio da Fidelidade for um Brinde
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o ValorBase menos as NCC's for menor ou	³
			//³igual a zero nao e possivel incluir o brinde ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			If !(nValorBase - nNccUsada <= 0) 		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rotina que verifica como sera adicionado o brinde na venda  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				nValBrinde := AdBrinde(aFidel[1][3],aFidel[1][4],aFidel[1][6])
				
				_lBrindeFid:= .T.	//marca que adicionou um brinde
							
	         nValorBase := nValorBase + nValBrinde
	         nVlrTot	  := nValorBase
   		EndIf
   		      
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
		//³Se o desconto for maior que o valor total da venda nao 	³
		//³aplica a premiacao da Fidelidade.							   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If nValorBase - nNccUsada - _nValFid <= 0 

			MsgInfo(OemToAnsi(STR0099)+OemToAnsi(STR0100)+OemToAnsi(STR0101))
						//"O desconto do cliente + o desconto da Fidelidade e "+;
						//"maior que o valor da venda! Nao sera aplicada a "+;
						//"premiacao da Fidelidade.")					
				
			//Acerta variaveis de controle da Fidelidade para nao considerar este premio
			_lApliFid	:= .F.
			_nPtoUtil   := 0
			_cCodFid		:= Space(6)

			//Zero o valor de _nValFid
			_nValFid := 0
		EndIf
	Endif
EndIf

// Variaveis Locais (Privates)
nSinal      := nNccUsada
nResta      := nValorBase - nSinal - _nValFid        // nResta e o valor a pagar abatido desconto e sinal
nTotal	   := nValorBase - nSinal - _nValFid        // nTotal e o Valor - os Descontos
//nSomaDes  := if(cImFisc#"A",nValorBase,nValorBase+nDescAlm) // Caso Cupom Fiscal Sinal o Desconto vem 
//nSomaDes  := if(cImFisc#"A",nValorBase,nValorBase+nSinal) // Caso Cupom Fiscal Sinal o Desconto vem 
// Variaveis Publicas
nDesconto   := nSinal + _nValFid  
nTroco      := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_CONFCLI : Este Parametro informa o sistema para retirar as seguintes informacoes abaixo do³
//³             do Cadastro de Cliente                                                          ³
//³1)  Define a Tabela de Preco utilizada pelo Cliente                                          ³
//³2)  Define o Desconto a vir como padrao para o Cliente                                       ³
//³3) Define a Condicao de Pagamento a Vir para o Cliente                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDesPerTot	:= Iif((GetMV("MV_CONFCLI") == "S"),SA1->A1_DESC,00.00)
nDescTotal	:= Iif((GetMV("MV_CONFCLI") == "S"),nVlrTot*SA1->A1_DESC/100,0.00)
nTotalDesc  := nDescTotal + nDesconto
nTotalPerD  := Round((100 - ((nTotal*100)/(nTotal+nDesconto+nDescTotal))),nDecimais)   // Atribui para a Var de Percent. de Descon.
nTotal      := nTotal - nDescTotal            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o valor a pagar for menor ou igual ao valor da NCC                         ³
//³Fecho a Venda e no KEXFA30.prw executo a baixa das NCC's                      ³
//³Em funcao do DescAlm ja ser publico ele vai levar o total de NCC              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a Existencia ou Nao de um Troco para um Sinal ou Pagamento Antecipado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotal <= 0     
	nDesconto  	:= 0
	nTotalDesc 	:= 0 //nDescTotal + nDesconto
	nTotalPerD 	:= 0 // Round((100 - ((nTotal*100)/(nTotal+nDesconto+nDescTotal))),2)   // Atribui para a Var de Percent. de Descon.
	nTroco     	:= If(nTotal<0,nTotal*(-1),0)
    nDinheiro	:=	nValorBase

    //Guardar sinal para paises diferentes do Brasil
	If cPaisLoc <> "BRA"
		_nAntSin := nSinal
		nSinal   := nSinal + nDescAlm
	EndIf

	dbSelectArea("SE4")	//	Condicoes de Pagamento
	dbSetOrder(1)
	MsSeek(xFilial("SE4")+"001")	//	A Vista !
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao possui pagamento pois o sinal eh igual ao total da venda³
	//|ou Sinal é maior que o total da venda                       |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If (nSinal - nTroco) - nSinal <= 0
  		apgtos:= {}
        Aadd(apgtos,{dDataBase, 0,"","","","","","","",.F.,1})
    Else
	    Aadd(apgtos,{dDataBase, nSinal,"CR","","","","","","",.F.,1})
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desativa teclas de funcao tempor rimente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ActivDesact(.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If FunName() $ "LOJA220"
		lDescItem := _lDescItem
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar NCC Aberta para Vale Compra ou NCC Baixada para Troco em Dinheiro	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	nTotal	<	0	//	Existe Troco, portanto, sera Utilizada NCC
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Solicitacao ID40 - Nova solicicatao Kodak onde os clientes   ³
		//³padroes nao podem gerar ncc como forma de Troco              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_lCheckTr := .F.
        if SA1->A1_COD == _cCliPad .and. SA1->A1_LOJA == _cLojaPad .and. cPaisloc == "BRA"
			_lCheckTr := .T.
        Endif             
      
		DEFINE MSDIALOG oDlg1 FROM 39,85 TO 310,390 TITLE OemToAnsi(STR0061) PIXEL OF oMainWnd 	//	"Troco"		

		@ 010,7  	SAY OemToAnsi(STR0072)										SIZE 88, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 010,77 	SAY Transform(nSinal-nTroco,PesqPict("SL1","L1_VALMERC",15,nMoedaCor))	SIZE 68, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 020,7  	SAY OemToAnsi(STR0073)						  				SIZE 88, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 020,77  	SAY Transform(nSinal,PesqPict("SL1","L1_VALMERC",15,nMoedaCor))  SIZE 68, 10 OF oDlg1 PIXEL ;	
						FONT oFntFecha5				
		@ 030,7  	SAY OemToAnsi(STR0061) + cSimbMoeda		  				SIZE 88, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 030,52 	SAY Transform(nTroco,PesqPict("SL1","L1_VALMERC",15,nMoedaCor))  SIZE 68, 10 OF oDlg1 PIXEL ;
						COLOR CLR_HRED FONT oFntFecha2
                                      
		//	"Qual Tipo de Operacao sera Efetuada para o Troco?"
		@ 048,7  	SAY OemToAnsi(STR0074)			SIZE 168, 10 	OF oDlg1 PIXEL 

		@ 63,37 		TO  101, 122   LABEL OemtoAnsi(STR0061)   	OF oDlg1	 PIXEL

        if _lCheckTr     // Troco somente em dinheiro
      	  @ 70, 45  RADIO oCheckTr VAR _nCheckTr ITEMS OemtoAnsi(STR0076);
	   	     SIZE 65,10 OF oDlg1 PIXEL
        Else
 	   	  @ 70, 45  RADIO oCheckTr VAR _nCheckTr ITEMS OemtoAnsi(STR0075),;
	   	    OemtoAnsi(STR0076)	SIZE 65,10 OF oDlg1 PIXEL
        Endif
      
		DEFINE SBUTTON FROM 110,77  TYPE 1 	ENABLE OF oDlg1	ACTION ((lRetTroco := .T., lRetTela := .T.), oDlg1:End())
		DEFINE SBUTTON FROM 110,117 TYPE 2 	ENABLE OF oDlg1	ACTION ((lRetTroco := .F., lRetTela := .T.), oDlg1:End())
		ACTIVATE MSDIALOG oDlg1 CENTERED Valid lRetTela
        If  _lCheckTr
           _nCheckTr := 2         // Forca Troco somente em dinheiro
        Endif

		nTroco   := 0
		_nUsaNCC := 1
		
		If	!lRetTroco 
			apgtos := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ativa teclas de funcao 						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ActivDesact(.T.)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If FunName() $ "LOJA220"
				lDescItem := _lDescItem
			EndIf	
			
			//Retorna o sinal para paises <> do Brasil
			If cPaisLoc <> "BRA"
				nSinal := _nAntSin                            
			EndIf

		    GetTecla(aSetKey)// Restaura as Teclas de Atalho	    
			Return(apgtos)
		Endif
   Else	//	O Sinal e' Igual ao Valor Total da Venda

		DEFINE MSDIALOG oDlg1 FROM 39,85 TO 310,390 TITLE OemToAnsi(STR0061) PIXEL OF oMainWnd 

		@ 010,7  	SAY OemToAnsi(STR0072)										SIZE 88, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 010,77 	SAY Transform(nSinal-nTroco,PesqPict("SL1","L1_VALMERC",15,nMoedaCor))	SIZE 68, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 020,7  	SAY OemToAnsi(STR0073)						  				SIZE 88, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 020,77  	SAY Transform(nSinal,PesqPict("SL1","L1_VALMERC",15,nMoedaCor))  SIZE 68, 10 OF oDlg1 PIXEL ;	
						FONT oFntFecha5				
		@ 030,7  	SAY OemToAnsi(STR0061) + cSimbMoeda		  				SIZE 88, 10 OF oDlg1 PIXEL ;
						FONT oFntFecha5				
		@ 030,52 	SAY Transform(nTroco,PesqPict("SL1","L1_VALMERC",15,nMoedaCor))  SIZE 68, 10 OF oDlg1 PIXEL ;
						COLOR CLR_HRED FONT oFntFecha2

		//	"O   Cliente   possui   um  Credito  de" 
		//	"referente `a um  Sinal pago na Captacao"
		// "do Envelope. O  Valor  Total  da  Venda"
		//	"corresponde ao Valor ja' Pago em Sinal."

		@ 048,7		SAY	OemToAnsi(STR0077)			SIZE 128, 10 OF oDlg1 PIXEL
		@ 058,7		SAY   cSimbMoeda + Transform(nSinal, "@E 999,999,999.99") + " ," ;
						SIZE 128, 10 OF oDlg1 PIXEL FONT oFntFecha5
		@ 068,7   	SAY	OemToAnsi(STR0078)			SIZE 128, 10 OF oDlg1 PIXEL
		@ 078,7   	SAY	OemToAnsi(STR0079)			SIZE 128, 10 OF oDlg1 PIXEL
		@ 088,7   	SAY	OemToAnsi(STR0080)			SIZE 128, 10 OF oDlg1 PIXEL

		DEFINE SBUTTON FROM 110,77  TYPE 1 	ENABLE OF oDlg1	ACTION ((lRetTroco := .T., lRetTela := .T.), oDlg1:End())
		DEFINE SBUTTON FROM 110,117 TYPE 2 	ENABLE OF oDlg1	ACTION ((lRetTroco := .F., lRetTela := .T.), oDlg1:End())
		ACTIVATE MSDIALOG oDlg1 CENTERED Valid lRetTela

		If	!lRetTroco 
			apgtos := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ativa teclas de funcao 						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ActivDesact(.T.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If FunName() $ "LOJA220"
				lDescItem := _lDescItem
			EndIf	
			
			//Retorna o sinal para paises <> do Brasil
			If cPaisLoc <> "BRA"
				nSinal := _nAntSin
			EndIf

		    GetTecla(aSetKey)// Restaura as Teclas de Atalho
			Return(apgtos)
		Endif
   Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa teclas de funcao 						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ActivDesact(.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If FunName() $ "LOJA220"
		lDescItem := _lDescItem
	EndIf	                    
	RestArea(aGetArea)
	//Retorna o sinal para paises <> do Brasil
	If cPaisLoc <> "BRA"
		nSinal := _nAntSin
	EndIf
    GetTecla(aSetKey)// Restaura as Teclas de Atalho
    RETURN(apgtos)

ENdif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criar os campos de cabecalho do  oGet     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aHeader,{OemtoAnsi(STR0022),"cForma","@!"                 ,10,0,"","","C",})
AADD(aHeader,{OemtoAnsi(STR0023),"cValor",PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor),14,2,"ATUALIZ(@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond,.T.)","","N",}) 
AADD(aHeader,{"","cTeste1","",1 ,0,"","","C",}) 
AADD(aHeader,{"","cTeste2","",1 ,0,"","","C",}) 

If cPaisLoc <> "BRA"		//Chile e Mexico
	DEFINE FONT oFnt  NAME "Arial" SIZE 15,20 BOLD  //MARISOL
EndIf

// Monta a tela padrao (Venda a Vista)
dbSelectArea("SE4")
MsSeek(xFilial("SE4")+SubStr(cItemCond,1,3))
Aadd(apgtos,{dDataBase, nTotal,(IIf(!Empty(SE4->E4_FORMA),SubStr(SE4->E4_FORMA,1,2),IIf(!Empty(GetMv("MV_FORMPAD")),GetMv("MV_FORMPAD"),GetMv("MV_SIMB1")))),;
             "","","","","","",.F.,nMoedaCor})
dbSelectArea( "SX5" )
MsSeek( xFilial("SX5")+"24" )
While !Eof() .and. xFilial("SX5")==X5_FILIAL .and. X5_TABELA = "24"

	IF ALLTRIM(X5_CHAVE) $ "CS|DP|FI|CR"
  		dbSkip()
	   Loop 
	Endif

   cCondImp:=X5_CHAVE
             
   IIF(GetMv("MV_SIMB1")$X5_CHAVE,cCondImp:=GetMv("MV_SIMB1")+"  <F4>",)
   IIF("CH"$X5_CHAVE,cCondImp:="CH  <F5>",) 
   IIF("CC"$X5_CHAVE,cCondImp:="CC  <F6>",) 
   IIF("CD"$X5_CHAVE,cCondImp:="CD  <F7>",) 
                            
   lDuplicado:=.F.           // Verifico se a forma de pagamento nao esta duplicada
   For I:= 1 TO LEN(aCols)
       If aCols[i,1]$Substr(cCondImp,1,8)
          lDuplicado:=.T.
       Endif
   Next
  
   If !lDuplicado             // Caso nao duplicada
      AADD(aCols,Array(Len(aHeader)+1))
      nLin := Len(aCols)
      aCols[nLin,1]      := Substr(cCondImp,1,8) 
      aCols[nLin,2]      := 0
      aCols[nLin,3]      := ""   ///x5_DESCRI          
      aCols[nLin,Len(aHeader)+1] := .F.
   Endif
   
	dbSelectArea("SAE")
	dbSetOrder(1)
	MsSeek(xFilial("SAE"))
	If Alltrim(SX5->X5_CHAVE) == GetMv("MV_SIMB1") .Or. Alltrim(SX5->X5_CHAVE) == "CH"
		Aadd(aItens,{Capital(Alltrim(X5Descri())),Alltrim(SX5->X5_CHAVE)})
	Else
		While xFilial("SAE") == SAE->AE_FILIAL .And. !Eof()
			If Alltrim(SX5->X5_CHAVE) == AllTrim(SAE->AE_TIPO)
				Aadd(aItens,{Capital(Alltrim(X5Descri())),Alltrim(SX5->X5_CHAVE)})
				Exit
			EndIf
			dbSkip()
		EndDo
	EndIf
	
	dbSelectArea("SX5")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa o Array aParcelas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParcelas := {}
nEntrada  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa teclas de funcao tempor rimente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ActivDesact(.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If FunName() $ "LOJA220"
	lDescItem := _lDescItem
EndIf	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 19,34 BOLD   //Largura x Altura
DEFINE FONT oFntFecha1 NAME "TIMES NEW ROMAN" SIZE 7,16
DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD

DEFINE FONT oFntFecha3 NAME "Ms Sans Serif" BOLD
DEFINE FONT oFntFecha4 NAME "Mono As" SIZE 6,10
DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD
	
While .T.
      aparcelas   := {}
	  lRet        := .F.
      lTeclou     := .F.
      nValor      := 0        // - Valor Pago
      nFalta      := 0        // = Falta Pagar
	  nResta := nValorBase - (nDescTotal + nSinal + _nValFid)    // nResta e o valor a pagar abatido desconto e sinal      
	   //nDesPerTot  := 0       // PECENTUAL
      //nDesctotal  := 0       // - Desconto
      nTrValor    := 0        // = Troco

      For i = 1 to len(Acols)  
          Acols[i,2]:=0
      Next    

	  DEFINE MSDIALOG oDlgFecha FROM 106,65 TO 552,575 TITLE OemtoAnsi(STR0098) PIXEL OF oDlgRapid	// Fechamento da Venda


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada criado para possibilitar um tratamento especial ³
		//³ das formas de pagamentos / parcelas - BOPS 18996				      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		@  03, 003 TO  66,  253  LABEL OemtoAnsi(STR0001)   OF oDlgFecha   PIXEL	// Forma/Condi‡„o &Pagamento
                                                // Forma de Pagamento (a Vista)
		@  68, 003 TO  131, 163  LABEL OemtoAnsi(STR0024)   OF oDlgFecha  PIXEL	// Forma/Condi‡„o &Pagamento
                                                // Conclusao
		@ 133, 003 TO  223, 163  LABEL OemtoAnsi(STR0025)   OF oDlgFecha  PIXEL

        // Ativa Teclas de Atalho
        AtivaTeclas(@lTeclou,@cItemCond,@apgtos,@aParcelas,@nVlrTot,@oDlgFecha,@aCols,@nValor,@oGet,;
                      @nDesPerTot,@nTotal,@nTotalAcrs,@nDescTotal)
        // SA1_DIAFIXO  C 2
        // SA1_DIASPRA  C 2                          
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ListBox com as condicoes de pagto                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 0.8,0.8 LISTBOX oListCond VAR cItemCond SIZE 63, 50 OF oDlgFecha 	ITEMS aCondicoes 
		oListCond:bChange := {|| (	cChoicCond := Substr(aCondicoes[oListCond:GetPos()],6,22),;
									UCalcCond( @cItemCond, @nTotal, @nTmpJuros, @nDescTotal,;
									@nDesPerTot, oDescTotal, oDesPerTot, oTotal, nVlrTot,"" ),;
									lDescCond:= .T. ,;
									apgtos:=AJData(apgtos,cItemCond,nTotal,oPgtos),; 
									cItemForma:= IIf(!Empty(SE4->E4_FORMA),SubStr(SE4->E4_FORMA,1,2),IIf(!Empty(GetMv("MV_FORMPAD")),GetMv("MV_FORMPAD"),GetMv("MV_SIMB1"))),;
									IIF( SE4->E4_CODIGO == "001",(oGet:oBrowse:nOpc:=4,aCols[1][2]:=nValor),(oGet:oBrowse:nOpc:=1,aCols[1][2]:=0)),;
									ATUALIZ(@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,;
									@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond),;
									AtivaTeclas(@lTeclou,@cItemCond,@apgtos,@aParcelas,@nVlrTot,@oDlgFecha,@aCols,@nValor,@oGet,@nDesPerTot,@nTotal,@nTotalAcrs,@nDescTotal),;
									oGet:oBrowse:Refresh()) }

        If cPaisLoc == "BRA"
		   // Datas da Forma Escolhida
		   @ 0.7,9 BROWSE oPgtos SIZE 85+93 , 50 OF oDlgFecha ON DBLCLICK ;
		   Ulj220din(aItens,@apgtos,oPgTos,nTotal-nDescTotal+nTmpJuros,oFntFecha,nEntrada,;
		   nFinanciado,oDlgFecha,@lNegociada,cChoicCond)
        Else		//Chile e Mexico
		   // Datas da Forma Escolhida
		   For _nX := 1 to Len(aPgtos)
		      aPgtos[_nX][5]  := dDatabase
		   Next _nX
		   @ 0.7,9 BROWSE oPgtos SIZE 85+93 , 50 OF oDlgFecha ON DBLCLICK ;
           IIF(SE4->E4_CODIGO # "001",;
               Lj010Din(@aItens,nValorBase,oFnt2,@nEntrada,@nFinanciado,oEntrada,oFinanciado,nTotal, lUsouFator,nTaxa,,aMoeda),Nil)

		Endif
		
		oPgtos:SetArray( apgtos )
		// Data / Valor / Forma de Pagamento / Moeda

		ADD COLUMN TO oPgtos HEADER OemtoAnsi(STR0005) OEM DATA {|| apgtos[oPgtos:nAt,1] }  ALIGN LEFT SIZE 50 PIXELS
		ADD COLUMN TO oPgtos HEADER OemtoAnsi(STR0006) OEM DATA {|| Transform(apgtos[oPgtos:nAt,2],PesqPict("SL1","L1_VLRTOT",_PICTURE,aPgtos[oPgtos:nAt,11]))} ALIGN LEFT SIZE 80  PIXELS
		ADD COLUMN TO oPgtos HEADER OemtoAnsi(STR0007) OEM DATA {|| apgtos[oPgtos:nAt,3] } ALIGN LEFT SIZE 100	PIXELS
        If cPaisLoc <> "BRA" 		//Chile e Mexico
           ADD COLUMN TO oPgtos HEADER OemtoAnsi(STR0097) OEM DATA {|| aPgtos[oPgtos:nAt,11] } ALIGN LEFT SIZE 20	PIXELS     //Moeda
        Endif
      
		oPgtos:nClrBackFocus := GetSysColor( 13 )
		oPgtos:nClrForeFocus := GetSysColor( 14 )
		oPgtos:SetArray( apgtos )
		
		// Duplo click para escolher as Administradoras
		oPgtos:cToolTip := OemtoAnsi(STR0008)                                    

        // KEXA170 - Nao entra esta Funcao.  Nao ha emissao de Nota Fiscal
        // KEXA010 - Somente e Abilitado quando o parametro mv_impfisc == "A"
        // LOJA220 - Liberado o Acesso

        If (GetMv("MV_IMFISC") $ ("A") .and. Alltrim(FunName()) $ ("KEXA010")) .Or. (Alltrim(FunName()) $ "LOJA220") 

   		   @  68, 167  TO   90, 252   LABEL OemtoAnsi(STR0002)   OF oDlgFecha	 PIXEL // &Desconto Valor/Percentual
	   	   @  93, 167  TO  131, 252   LABEL OemtoAnsi(STR0004)   OF oDlgFecha	 PIXEL // Impress„o
		   @ 133, 167  TO  149, 252   LABEL ""                    OF oDlgFecha  PIXEL

   		   // Cupom &Fiscal
   		   If lFiscal
		   	  @ 35+65 , 175  RADIO oCheck VAR nCheck ITEMS OemtoAnsi(STR0010) SIZE 65,10 OF oDlgFecha PIXEL   		
   		   Else
              // Guatemala e Nicaragua - Ticket 
              If cPaisLoc $ "GUA|NIC"
				 // &Nota Fiscal / Cupom &Fiscal / Cupom de Controle
		   	     @ 35+65 , 175  RADIO oCheck VAR nCheck ITEMS OemtoAnsi(STR0009),OemtoAnsi(STR0010),;
		   	     OemtoAnsi(STR0011) SIZE 65,10 OF oDlgFecha PIXEL
              ElseIf cPaisLoc $ "BRA"
            	 // &Nota Fiscal / Cupom &Fiscal 
		   	     @ 35+65 , 175  RADIO oCheck VAR nCheck ITEMS OemtoAnsi(STR0009),OemtoAnsi(STR0010);
		   	     SIZE 65,10 OF oDlgFecha PIXEL
              Else            
				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				 //³Por default, assume a impressao de ticket para o Mexico³
				 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                 If cPaisLoc == "MEX"
                    nCheck   := 3
                 Endif
               	 // &Nota Fiscal / Cupom &Fiscal / &Ticket
		   	     @ 35+65 , 175  RADIO oCheck VAR nCheck ITEMS OemtoAnsi(STR0009),OemtoAnsi(STR0010),;
		   	     OemtoAnsi(STR0116) SIZE 65,10 OF oDlgFecha PIXEL
              Endif
		   EndIf

   		   // &Imprime Cheques
	   	   @ 74+65 , 180  CHECKBOX oCheckBox VAR lCheckBox PROMPT OemToansi(STR0012);
    	   SIZE 55,8 OF oDlgFecha PIXEL

		   oCheckBox:oFont := oDlgFecha:oFont

		   @ 11+65, 171  MSGET oDescTotal VAR nDescTotal SIZE 46, 10 FONT oFntFecha1 OF oDlgFecha;
		   PICTURE cPictDesc PIXEL;
		   VALID nDescTotal >= 0 .And. ; 
 		   (Iif( Kf420Desconto(@nDescTotal, @nVlrTot, oTotal, @nTotal,@nDesPerTot,;
		   oDesPerTot, oDescTotal, "V"),;
           (LimpaAcols(@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,;
           @nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,;
           @nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet),;
		   Iif( !lNegociada,UCalcCond( @cItemCond,@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, ;
		   oDescTotal, oDesPerTot,oTotal, nVlrTot,"DESCONTO" ),)),.F.));
   		   WHEN Iif(lFiscal .And. cImpressora == "EPSON TM-300AF",.F.,.T.) .and. Alltrim(FunName()) <> "KEXA010"
   		   		
           @ 11+65, 218  MSGET oDesPerTot VAR nDesPerTot SIZE 35, 10 FONT oFntFecha1 OF oDlgFecha;
	   	   PICTURE "@E 99.99" PIXEL ;
		   VALID nDesPerTot >= 0 .And. ;
		   (Iif (Kf420Desconto(@nDescTotal,@nVlrTot, oTotal, @nTotal,@nDesPerTot,;
		   oDesPerTot, oDescTotal, "P") ,;
           (LimpaAcols(@aCols,@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,;
           @nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,;
           @nFalta,@lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond,@oGet),;
		   Iif( !lNegociada,UCalcCond( @cItemCond,@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot,;
		   oDescTotal, oDesPerTot,oTotal, nVlrTot, "DESCONTO" ),)),.F.));
	   	   WHEN (nDescTotal == 0 .And. Iif(lFiscal .And. cImpressora == "EPSON TM-300AF",.F.,.T.)) .and. Alltrim(FunName()) <> "KEXA010"
   		
   		   oCheckBox:oFont := oDlgFecha:oFont    
        Endif      
       
      oGet:=MsGetDados():New(75,05,125,160 ,nOpc,;
                                 "ATUALIZ(nResta,nValorBase,nDescTotal,nTrValor,nDesc,nValor,nSinal,oValor,oSinal,oDesc,oResta,oTroco,oFalta,nFalta,lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond)",;
                                 "ATUALIZ(nResta,nValorBase,nDescTotal,nTrValor,nDesc,nValor,nSinal,oValor,oSinal,oDesc,oResta,oTroco,oFalta,nFalta,lTeclou,apgtos,aAnterior,aParcelas,nVlrTot,oDlgFecha,cItemCond)",;
                                 "",.F.,{"cValor"})
      oGet:oBrowse:bEditCol   :={ || oGet:LinhaOk()}
      oGet:nMax:=Len(Acols)
      // = Valor da Venda  (nValorBase)
		nValBasTel := 0
		nValBasTel := nValorBase + (IIF(lEnvelope,nGuardaDesc,0)) 
      @ 142,10 SAY  oTValorBase PROMPT " = "+OemtoAnsi(STR0055) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 142,70 MSGET oValorBase  VAR nValBasTel SIZE 80,  5 FONT oFntFecha1;
               COLOR CLR_HRED OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.
      //   - Sinal         (nSinal)
 		nSinTel := 0             
      nSinTel := nSinal + (IIF(lEnvelope,nGuardaDesc,0))       
      @ 151,10 SAY  oTSinal PROMPT "    - "+OemtoAnsi(STR0056) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 151,70 MSGET oSinal VAR nSinTel SIZE 80,  5 FONT oFntFecha1 OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.

      //   - Desconto      (nDesctotal)
      @ 160,10 SAY  oTDesc  PROMPT "    - "+OemtoAnsi(STR0057) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 160,70 MSGET oDesc  VAR nDescTotal  SIZE 80,  5 FONT oFntFecha1 OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.

      //   - Fidelidade         (_nValFid)
      @ 169,10 SAY  oTValFid PROMPT "    - "+OemtoAnsi(STR0102) SIZE 70,8 OF oDlgFecha  PIXEL 		//"Fidelidade"
      @ 169,70 MSGET oValFid VAR _nValFid SIZE 80,  5 FONT oFntFecha1 OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.

      // = Valor a Pagar   (nResta)    ( nvalorbase - desconto - sinal - _nValFid)
      @ 178,10 SAY  oTResta PROMPT " = "+OemtoAnsi(STR0058) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 178,70 MSGET oResta  VAR nResta SIZE 80,5 FONT oFntFecha1;
               COLOR CLR_HRED OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.

      //   - Valor Pago    (nValor)    ( Total do Acols)
      @ 187,10 SAY  oTValor PROMPT "    - "+OemtoAnsi(STR0023) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 187,70 MSGET oValor   VAR nValor  SIZE 80,  5 FONT oFntFecha1 OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.

      // = Falta Pagar     (nFalta)    ( nResta - nValor)
      @ 196,10 SAY  oTResta PROMPT " = "+OemtoAnsi( STR0060) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 196,70 MSGET oFalta  VAR nFalta SIZE 80,5 FONT oFntFecha1;
               COLOR CLR_HRED OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL;
               When .f.
                                           
      // = Troco           (nTrValor)   (nResta - nValor)
      @ 205,10 SAY  oTTroco PROMPT " = "+OemtoAnsi(STR0061) SIZE 70,8 OF oDlgFecha  PIXEL 
      @ 205,70 MSGET oTroco  VAR nTrValor   SIZE 80,  5 FONT oFntFecha1 COLOR CLR_HRED OF oDlgFecha;
               Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor) PIXEL  When .f.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botoes para confirmacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE SBUTTON FROM 207,173  oButton2 TYPE 1 ENABLE OF oDlgFecha ;
		ACTION (lRet := .T., If(Lj220CDes(nDesPerTot,nDescTotal) .and. Lj020ValAdm(apgtos) .And. ;
		lj010ComVl(nTotal, nTotalAcrs, 0) .and. LJAVISTA(aCols,nValor,nDescTotal,cItemCond,nTrValor,nSinal,nResta,aPgtos) .And. ;
		LjSupTipoCli(),oDlgFecha:End(),.F.)) PIXEL
		
		DEFINE SBUTTON FROM 207,207  oButton3 TYPE 2 ENABLE OF oDlgFecha ;
		ACTION (lRet := .F.,IIf(cPaisLoc!="BRA",aDadosJur:={0,0,0,0,0,0,0,0,0},NIL) ,oDlgFecha:End()) PIXEL
		
		IF lAvalia
			ACTIVATE MSDIALOG oDlgFecha ON INIT (LJ220INICND(lFiscal,oCheck,nDescTotal,nVlrTot,oTotal,nTotal,nDesPerTot,;
			oDesPerTot, oDescTotal,lNegociada,cItemCond,nTmpJuros,;
			apgtos, oPgtos), Eval(oListCond:bChange) ) CENTERED
		Else
			ACTIVATE MSDIALOG oDlgFecha CENTERED
		Endif
       // Desabilita as Teclas de Atalho
       DesTeclas()
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ aParcelas (ARRAY com as formas e parcelas de pagto)³
	    //³ 1 -	Data de Pagamento         				  	   ³
	    //³ 2 -	Valor 						          		   ³
	    //³ 3 -	Forma de Pgto (SIMB1,CC)   		      		   ³
	    //³ 4 -	Administradora 								   ³
	    //³ 5 -	Numero do Cartao / Cheque					   ³
	    //³ 6 -	Agencia	- Cheque 							   ³
	    //³ 7 -	Conta 	- Cheque 							   ³
	    //³ 8 -	Rg 		- Cheque 							   ³
	    //³ 9 -	Telefone - Cheque 				 			   ³
	    //³10 -	Cheque de Terceiros							   ³	    
	    //³11 -	Moeda da parcela							   ³	    	    
	    //|12 - Condicao de Pagamento = cItemCond              |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If lTeclou 
          lRet:=.T.
       Endif      
       If !lRet 
			 If _lBrindeFid
	          ExBrinde()
	          _lBrindeFid := .F.
	       EndIf   
          Exit
       Endif    
       // Variaveis Publicas
  	    //nValorBase := nTotal 			// correto conforme sistema
  	    nTotalDesc := nDescTotal + nDesconto
  	    nTotalPerD := Round((100 - ((nTotal*100)/(nTotal+nDesconto+nDescTotal))),nDecimais)   // Atribui para a Var de Percent. de Descon.
       nTroco     := nTrValor
		 cCondicao  := cItemCond 																		  // Atribui para a Var cCondImp
		 cFormaPg   := Substr(cItemForma,1,2)														  // Atribui para a Var cFormaPg

       If  lRet .and. SE4->E4_CODIGO == "001"
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³ Define as condicoes de pagamento conforme acols    ³
		     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           aPgtos    :={}
           For I:= 1 to len(acols) 
               If aCols[I][2] # 0
                  Do Case 
                     Case GetMv("MV_SIMB1")$aCols[I][1]
                           Aadd(aPgtos,{dDataBase, aCols[I][2] ,GetMv("MV_SIMB1"),"","","","","","",.F.,nMoedaCor})
                     Case "CH"$aCols[I][1]
                           Aadd(aPgtos,{dDataBase, aCols[I][2] ,"CH","","","","","","",.F.,nMoedaCor})
                     Case "CC"$aCols[I][1]
                           Aadd(aPgtos,{dDataBase, aCols[I][2] ,"CC","","","","","","",.F.,nMoedaCor})
                     Case "CD"$aCols[I][1]
                           Aadd(aPgtos,{dDataBase, aCols[I][2] ,"CD","","","","","","",.F.,nMoedaCor})
                     otherwise
                           Aadd(aPgtos,{dDataBase, aCols[I][2] ,alltrim(aCols[I][1]),"","","","","","",.F.,nMoedaCor})
                   Endcase
               Endif
           Next
       Endif
       
       If  lRet         
				If Alltrim(FunName()) $ ("KEXA010")
					If	cTipoi == "R" 
						DbSelectArea("PA1")
						DbSetOrder(1)
						If MsSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)
							MsgAlert(OemToAnsi(STR0104)+cEnvelope+CHR(13)+OemToAnsi(STR0105))
							//#define STR0104  "Este sinal nao sera gravado porque o envelope "
							//#define STR0105  "esta sendo precificado em outra estacao. Verifique!"
							Exit	//aParcelas := {}
								//Return(aParcelas)						
						EndIf
					EndIf
				EndIf

			If FunName() $ "LOJA220"
			
				_lVendido := .F.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existem envelopes que ja foram vendidos simultaneamente em outras estacoes	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				For _nP := 1 to Len(aItensGeral)
					IF Substr(aItensGeral[_nP],1,1) == "E"
				
						_nVolta := .F.
						_lDel   := .F.										
						_lTodosDel := .T.
						//Verifica se o item foi deletado da venda
					   _nPosPA2 := ASCAN(aItensPA2,{ |x| x[1]+x[2]+x[3] == SubStr(aItensGeral[_nP],2,10)+SubStr(aItensGeral[_nP],15,8) })
						If _nPosPA2 > 0
							If aItensPA2[_nPosPA2,8] == "S"		//verifica na matriz que controla os itens dos envelopes
								_lDel := .T.
								For _nCont := _nPosPA2 to Len(aItensPA2)		//verifico todos os itens do envelope
									//Para nao demorar na verificacao da matriz aItensPA2 (que contem todos os itens da venda)
									//saiu fora quando todos os itens nao estiverem deletados ou quando mudou de item na matriz
									If aItensPA2[_nCont,1]+aItensPA2[_nCont,2]+aItensPA2[_nCont,3] == SubStr(aItensGeral[_nP],2,10)+SubStr(aItensGeral[_nP],15,8)
										If aItensPA2[_nCont,8] == "N"
											_lTodosDel := .F.
											Exit
										EndIf
									Else
										_nVolta := .T.
										Exit
									Endif
								Next _nCont
							EndIf
						EndIf
				
						//Se necessario pulo a verificacao do envelope porque todos os itens foram deletados
						If _nVolta .Or. (_lDel .And. _lTodosDel)
							Loop
						Endif
								
						dbSelectArea("PA1")
						dbSetOrder(1)
						If MsSeek(xFilial("PA1") + Substr(aItensGeral[_nP],2,10) + Substr(aItensGeral[_nP],15,8))
							If PA1->PA1_FLGSTA $ "F/T/A/E/U/D/C"			
								MsgInfo(OemToAnsi(STR0106+SubStr(aItensGeral[_nP],2,10)+STR0107+SubStr(aItensGeral[_nP],15,6)+"/"+SubStr(aItensGeral[_nP],21,2)+;
								STR0108+Status(PA1->PA1_FLGSTA)+CHR(13)+STR0109),OemToAnsi(STR0018))
								//"O envelope " ### " do cliente " ### " esta com a condicao : " ###
								//"Nesta condicao nao pode ser vendido." ### "Atencao!"
								
								_lVendido := .T.																

							EndIf
						EndIf
					EndIf
				Next _nP				
				If _lVendido
					Exit
				EndIf
			EndIf
       
		     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		     //³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar aForma ³
		     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    		  For nY := 1 To Len(aPgtos)
    		     If cPaisLoc == "BRA" .Or. (cPaisLoc != "BRA" .And. AllTrim(FunName())=="LOJA220")
	    	        AADD(aParcelas,{aPgtos[ny][1],aPgtos[ny][2],aPgtos[ny][3],;
			             "","","","","","",.F.,aPgtos[ny][11],cItemCond})
			     Else 			        
	    	        AADD(aParcelas,{aPgtos[ny][1],aPgtos[ny][2],aPgtos[ny][3],;
			             "","","","","","",.F.,aPgtos[ny][11],cItemCond,"","","","","","",dDataBase})			     
			     EndIf        
             
                 If ALLTRIM(aParcelas[ny,3]) = "DP" 
                    aParcelas[ny,4] = SPACE(6)+"DUPLICATA" 
                 Endif
		     Next nY

		     nParcelas  := Len(apgtos)
	  	     ActivDesact(.F.)
	  	     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If FunName() $ "LOJA220"
				lDescItem := _lDescItem
			EndIf	
	  	     
		     lCheck	  := lCheckBox 																		  // Atribui para a Var lCheck
		     nJuros	  := nTmpJuros
		     lGetCheque := .F.
		     nEntrada   :=  0
		     lDinheiro  := .F.
		     lVoltouCh  := .F.
		     nDinheiro  := 0
		     nOutros	:= 0
		     nConvenio  := 0
		     nCartao	:= 0
		     nFinanciado:= 0
		     nVales	    := 0
		     nValorDebi := 0
		     For j := 1 to Len(aParcelas)
			     If aParcelas[j][3] == "CH"
		           If !lGetCheque 
				     	  lGetCheque := .T.  
		              If  SE4->E4_CODIGO == "001" // Venda A vista

							nCheque 	:= aParcelas[j][2]
			                dDtCheque 	:= dDataBase

			                aCheque 	:= DadosCH(@nCheque,@cTel,@dDtCheque) 
        		        	aAdd(aTefCH,aParcelas[j])
               
                        If Len(aCheque) == 0
							aParcelas  := {}
							nCheques   := 0
							nParcelas  := 1
							nTotalDesc := 0
							aCheque    := {}
							lRet := .F.
							lTeclou:=.F.
							LVoltouCh := .T.	// Controla a volta para atela anterior
							Exit
				      Endif    
                   
                   Else  // # de Avista
				   
					        For nI := 1 to Len(aParcelas)
					 	        If Alltrim(aParcelas[nI][3]) == "CH"
					              Aadd( aCheque, { aParcelas[nI][1],aParcelas[nI][2],;
						                 aParcelas[nI][3],aParcelas[nI][4],aParcelas[nI][5],;
								           aParcelas[nI][6],aParcelas[nI][7],aParcelas[nI][8],;
								           aParcelas[nI][9] } )
					 	        EndIf
					        Next
						
					        If lInfCheq
					           aDadosCh   := Lj220GetCh(oDlgRapid,cOrcamen,aCheque)
							
						        If !aDadosCh[1][1]  // Caso esta posicao estiver falsa da um loop
						           aParcelas  := {}
						           nCheques   := 0
							        nParcelas  := 1
							        //nValorBase := 0
							        nTotalDesc := 0
							        aCheque   := {}
							        lRet := .F.
                             lTeclou:=.F.
							        lVoltouCh := .T.	// Controla a volta para atela anterior
							        Exit
						        EndIf
							
						        nCh := 1
							
						        For nI := 1 to Len(aParcelas)
						            If aParcelas[nI][3] <> "CH"
							            Loop
							         EndIf
							         aParcelas[nI][4] := aDadosCh[nCh][2]	// Repassa o aParcelas
							         aParcelas[nI][5] := aDadosCh[nCh][3]	// com os dados do cheque.
							         aParcelas[nI][6] := aDadosCh[nCh][4]
							         aParcelas[nI][7] := aDadosCh[nCh][5]
							         aParcelas[nI][8] := aDadosCh[nCh][6]
							         aParcelas[nI][9] := aDadosCh[nCh][7]
							         aParcelas[nI][10] := aDadosCh[nCh][8]
							         nCh ++
						        Next nI
					        EndIf
				       EndIf              
				       nCheques += aParcelas[j][2]
				       aAdd(aTefCH,aParcelas[j])
				       Endif
				ElseIf aParcelas[j][3] == "CC"
					    nCartao += aParcelas[j][2]
				       aAdd(aTefCC,aParcelas[j])
		      ElseIf aParcelas[j][3] == "CO"
			          nConvenio += aParcelas[j][2]
			   ElseIf aParcelas[j][3] == "VA"
			          nVales += aParcelas[j][2]
			   ElseIf aParcelas[j][3] == GetMv("MV_SIMB1")
				       nDinheiro += aParcelas[j][2]   
     				    lDinheiro := .T.
			   ElseIf aParcelas[j][3] == "FI"
			          nFinanciado += aParcelas[j][2]
				ElseIf aParcelas[j][3] == "CD"
					    nValorDebi += aParcelas[j][2]
					    aAdd(aTefCD,aParcelas[j])
			   Else     
		          nOutros += aParcelas[j][2]
			   EndIf
			   
			   If  aParcelas[j][1] == dDatabase
			  	    nEntrada += aParcelas[j][2]
				EndIf
                 
            // Rotina Especifica para Kodak devido a forma de Tratamento
            // das condicoes de pagamento.
            // Apenas permite preencher  o resto da matriz com os dados 
            // da Administradora.
            if aParcelas[j][3]$"CC/CD/VA/CO/FI"
               aDadosCart:=InfoAdminis(aParcelas[j][3],aParcelas[j][1],aParcelas[j][2])
               if Len(aDadosCart) = 0
                  lVoltouCh:=.T. 
                  Exit
               Else
                  aParcelas[j][4]:= aDadosCart[1] // Administradora
                  aParcelas[j][5]:= aDadosCart[2] // Numero do Cartao
               Endif   
            Endif       

			Next j

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se escolheu voltar na getcheques ³
			//³ retornar a tela anterior			          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVoltouCh
			   Loop
			EndIf
   
         If cPaisLoc == "BRA"
	    	If lUsaTef .And. nCartao+nValorDebi > 0 
				aParcTef:= {}
				For j := 1 To len(aParcelas)
					If AllTrim(aParcelas[j][3]) $ "CC;CD" .or. (AllTrim(aParcelas[j][3]) == cSimbCheq .and. At("S",LjGetStation("TEFCONS"))<>0)
				 	   aAdd( aParcTef, aClone(aParcelas[j]) )
					   aadd(aReceb,{aParcelas[j][1],aParcelas[j][2],aParcelas[j][3],aParcelas[j][4],aParcelas[j][5],aParcelas[j][6],aParcelas[j][7],aParcelas[j][8],aParcelas[j][9]})
					EndIf	
				Next j
				lTefOk := LOJA010T( "V" , ,aReceb)
				If ! Valtype(lTefOK) == "L"
					lTefOK := .F.
                // Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar
	            ElseIf ! lTefOK .And.!(GetMV("MV_TEFVERS") == "03.00")
					LOJA010T("F","N")
				EndIf
				If ! lTefOk
					lRet := LojaOk("Continua Manualmente?")
					if ! lRet
						Loop
					endif
				EndIf
	   		EndIf

          Endif
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³ Caso tenha escolhido Dinheiro Solicita a digitacao do Troco ³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            // Nao entra quando <> de Brasil e diferente de 001
            If !(cPaisLoc <> "BRA" .And. SE4->E4_CODIGO <> "001") 
   			   If lDinheiro .Or. (nVales > 0)
	   			   uRet	  := GetTrocoU( oDlgRapid,lDinheiro )
		   		   If ValType( uRet ) == "L"
			   		   If !uRet
				   	   	If lDinheiro
			   			   	nDinheiro:= 0
		    				   Else
		   					   nVales   := 0
		   				   EndIf
	 					
		      				lRet     := .F.
                        lTeclou  :=.F.
   						   cRetorno := ' '
 						      Loop
					      EndIf
				      Else
					      nTroco := uRet
				      EndIf
			      EndIf

            Endif
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Tratamento diferenciado caso haja cheques ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          iF SE4->E4_CODIGO # "001"
             Exit
          Endif
		    
		    If  len(aCheque) # 0   
                For j = 1 to len(aParcelas) // Preeche com dados do primeiro cheque
                   if alltrim(aParcelas[j][3]) == "CH"  
                      aParcelas[j][2] := aCheque[1][5]  //Valor  
                      aParcelas[j][4] := aCheque[1][1]  //Banco      
                      aParcelas[j][5] := aCheque[1][4]  //Num do Cheque     
                      aParcelas[j][6] := aCheque[1][2]  //Agencia    
                      aParcelas[j][7] := aCheque[1][3]  //Conta      
                      aParcelas[j][8] := aCheque[1][6]  //RG     
                      aParcelas[j][9] := aCheque[1][7]  //TELEFONE     
                      aParcelas[j][10]:= IIF(aCheque[1][8]=="S",.T.,.F.)  //TERCEIROS     
                      If FunName() == "KEXA172"
	                      aParcelas[j][19]:= aCheque[1][9]  //Novo Vencimento     
    				  EndIf	
                    Endif
                Next j
    
                For j = 2 to len(aCheque)
                    Aadd(aParcelas,{dDataBase,;
                         aCheque[j][5],;
                         "CH",;
                     	 aCheque[j][1],;
                         aCheque[j][4],;
                         aCheque[j][2],;
                         aCheque[j][3],;
                         aCheque[j][6],;
                         aCheque[j][7],;
                         IIF(aCheque[J][8]=="S",.T.,.F.),1})
                Next j
            Endif
			Exit                    
		Else
			Exit
		EndIf
EndDo
aCondicoes := Aclone(aTempCond)   // Carrega o Array aCondicao
ActivDesact(.T.)                  // Reativa as Teclas Anteriores
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta o valor da variavel lDescItem quando for venda rapida		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If FunName() $ "LOJA220"
	lDescItem := _lDescItem
EndIf	
SetKey(VK_F4,bSetKeyF4)
SetKey(VK_F5,bSetKeyF5)
SetKey(VK_F6,bSetKeyF6)
SetKey(VK_F7,bSetKeyF7)
SetKey(15,bSetKey15)

If len(aParcelas) = 0
   // Abortou a operacao
   nDescAlm:=nGuardaDesc
Else
  // Adicionando o Sinal a formas de Pagamento.
  If nSinal + _nValFid # 0
    Aadd(aParcelas,{dDataBase,nSinal + _nValFid,"CR","","","","","","",.F.,1,""})
    nSinal:=0
  Endif
Endif

// Ajusta o nValorBase em Funcao do Desconto.
nTotalDesc := nDescTotal          //  +  nSinal         // (desconto concedido + sinal) Kelly
nValorBase := nValorBase -  nTotalDesc     // ValorTotal -(desconto concedido + sinal)
// Atribui para a Var de Percent. de Descon.
nTotalPerD := Round((100 - ((nTotal*100)/(nTotal+nDesconto+nDescTotal))),nDecimais) 

// Retorna o Ambiente
RestArea(aGetArea)  
GetTecla(aSetKey)// Restaura as Teclas de Atalho

Return(aParcelas)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220IniCnd Autor ³Luis Marcelo Kotaki    ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tela de calculo da condi‡„o negociada          	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso	     ³SIGLOJA - Venda Rapida                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function lj220inicnd(LfISCAL,OcHECK,NdESCtOTAL,NvLRtOT,OtOTAL,NtOTAL,NdESpERtOT,;
oDesPerTot, oDescTotal,lNegociada,cItemCond,nTmpJuros,;
apgtos, oPgtos)         

If !lFiscal 
	If ValType(oCheck) == "O"
		oCheck:Disable(2)			
	EndIf
Endif
If ValDesconto(@nDescTotal,@nVlrTot,oTotal,@nTotal,@nDesPerTot,oDesPerTot,oDescTotal,"")
	If !lNegociada
	    nTotal  := IIf(nTotal == 0,nValorBase,nTotal)
		UCalcCond( @cItemCond,@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,oTotal, nVlrTot)
	Else
		Return(.F.)
	Endif
Endif
Return(.T.)

Static Function LJAVISTA(aCols,nValor,nDescTotal,cItemCond,nTrValor,nSinal,nResta,aPgtos)    
Local nTotalV
Local nTotAcum :=0
Local ny       :=0
Local nDecs    :=0 

If cPaisloc <> "BRA"			//Chile e Mexico

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Esta funcao esta no KexaFun.Prw tem como objetivo    ³
   //³converter o pagamento em outras moedas para uma unica³
   //³moeda.(Moeda Padrao). Tendo como base os parametros  ³
   //³abaixo.                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   // Esta validacao somente ocorre Vendas # de a Vista. (1 Acols)
   // Onde trata Varias Moedas
   If SE4->E4_CODIGO # "001" 
      IF !FechaVend(aPgtos,(nValorBase-nSinal-_nValFid),nTaxa,nDescTotal)
         Return(.F.)
      Endif   
   Else

      nTotalV:= nValor - nResta   // nResta esta embutido o Desconto e o Sinal
      // Somente faz a validacao se a Venda for = a Vista 
      // Desta forma devo validar o 2 acols
      If nTotalV < 0
         MsgInfo(OemtoAnsi(STR0044)+TRANSFORM(abs(nTotalV),"@E 9,999,999,999.99")+OemtoAnsi(STR0045))
         Return(.F.)
      Endif
   Endif
Else
   nTotalV:= nValor - nResta   // nResta esta embutido o Desconto e o Sinal
   // Somente faz a validacao se a Venda for = a Vista 
   // Desta forma devo validar o 2 acols
   If SE4->E4_CODIGO == "001" .and. nTotalV < 0
      MsgInfo(OemtoAnsi(STR0044)+TRANSFORM(abs(nTotalV),"@E 9,999,999,999.99")+OemtoAnsi(STR0045))
      Return(.F.)
   Endif

Endif

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Ulj220din ³ Autor ³ FGodoy / Aline Vale   ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela de negociacao de parcelas							        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja220													              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ulj220din( aItens,apgtos,oPgTos,nTotal,oFntFecha,nEntrada,;
nFinanciado,oDlgFecha,lNegociada,cChoicCond )

Local n, i, nValAteP, nI, nPosParc := 0
Local nValAnt
Local oDlgLojaPag
Local oFont
Local oValor
Local oParcAtu
Local oComboAdm
Local oComboPag
Local oCheckPag
Local cComboAdm
Local cComboPag
Local cComboAnt
Local aMatriz	 := {}
Local aAdm_Back := {}
Local aAdm		 := {}
Local lOk		 := .T.
Local lCheckPag := .F.
Local dDataForm := apgtos[oPgtos:nAt,1]
Local nValor	 := apgtos[oPgtos:nAt,2]
Local nOpca 	 := 0
Local nParcAtu  := oPgtos:nAt
Local lRet		 := .F.
Local nValAtu	 := nValor // Guarda o valor atual da parcela
Local lAParc       := LjProfile(9) // Verifica permissao de acesso do caixa Alterar dados da parcela

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ATUALIZa a administradoras para cada forma ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len( apgtos )
	Aadd( aAdm_Back, apgtos[nI][4] )
Next nI

nPosParc := Ascan(aItens,{|aVal|AllTrim(aVal[2]) == AllTrim(apgtos[oPgtos:nAt,3])})
If !Empty(apgtos)
	
	For n := 1 To Len(aItens)
		Aadd(aMatriz,aItens[n][1])
	Next n
	
	// Soma o Valor total at‚ a parcela inferiormente a clicada
	nValAteP := 0
	For i = 1 To oPgtos:nAt-1
		nValAteP := nValAteP + apgtos[i][2]
	Next i
	If nPosParc > 0
		cComboPag := aItens[nPosParc,1]
	endif
	nValAnt	 := apgtos[oPgtos:nAt,2]
	cComboAnt := apgtos[oPgtos:nAt,3]
	dDataAnt  := apgtos[oPgtos:nAt,1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pr‚ carrega o array aAdm ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SAE")
	dbSetOrder(1)
	MsSeek( xFilial("SAE") )
	aAdm := {}
	While !Eof() .And. xFilial("SAE") == SAE->AE_FILIAL
		If Alltrim(SAE->AE_TIPO) == Alltrim(apgtos[nParcAtu][3])
			Aadd( aAdm, SAE->AE_COD + " - " + SAE->AE_DESC )
		EndIf
		dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Administradora da forma atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cComboAdm := aAdm_Back[nParcAtu]
	
   // STR0038  "Parcelas"
 	DEFINE MSDIALOG oDlgLojaPag FROM  73,144 TO 275,370 TITLE Oemtoansi(STR0038) OF oDlgFecha	PIXEL // Parcelas

	@ 02, 03 TO 70, 110 LABEL "" OF oDlgLojaPag  PIXEL
 	// STR0039  "Data"
 	@ 14, 06 SAY OemtoAnsi(STR0039) SIZE 16, 7 OF oDlgLojaPag PIXEL //Data
	@ 12,044 MSGET dDataForm RIGHT Picture "99/99/99" SIZE 35,08 PIXEL When lAParc OF oDlgLojaPag

  	// STR0006  "Valor" 
  	@ 29, 06 SAY OemtoAnsi(STR0006) SIZE 17, 7 OF oDlgLojaPag PIXEL //Valor
	@ 26, 44 MSGET oValor VAR nValor RIGHT SIZE 55,08 Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoedaCor);
	Valid(nValor>0 .And. ((nValor+nValAteP)<=nTotal)) PIXEL OF oDlgLojaPag;
	When IIF(SE4->E4_CODIGO == "001",.F.,.F.) .And. lAParc
	
  	// STR0041  "Forma"
	@ 44, 06 SAY OemtoAnsi(STR0041) SIZE 19, 7 OF oDlgLojaPag PIXEL // Forma
	@ 41, 044 MSCOMBOBOX oComboPag VAR cComboPag ITEMS aMatriz SIZE 61, 44 OF oDlgLojaPag PIXEL ;
	ON CHANGE (ChoicAdm(@aAdm, aItens[oComboPag:nAt][2], oComboAdm, @cComboAdm ,;
	oCheckPag), aAdm_Back[nParcAtu] := cComboAdm );
	When IIF(SE4->E4_CODIGO == "001",.F.,.T.) .And. lAParc

  	// STR0042  "Administradora"
	@ 59, 06 SAY OemtoAnsi(STR0042) SIZE 36, 7 OF oDlgLojaPag PIXEL // Administradora
	@ 56, 044 MSCOMBOBOX oComboAdm VAR cComboAdm ITEMS aAdm SIZE 61, 44 OF oDlgLojaPag PIXEL;
	ON CHANGE aAdm_Back[nParcAtu] := cComboAdm;
	When IIF(SE4->E4_CODIGO == "001",.F.,.T.)

	//&Utiliza nas pr¢ximas parcelas
	@ 73, 4 CHECKBOX oCheckPag VAR lCheckPag PROMPT OemtoAnsi(STR0043) SIZE 92,10 OF oDlgLojaPag PIXEL

	oCheckPag:oFont := oDlgLojaPag:oFont
	
	DEFINE SBUTTON FROM 85,48 TYPE 1 ACTION Iif(Lj010DtPag(cComboPag,;
	oPgtos:nAt,aItens,dDataForm,lCheckPag),(Lj010Fill(oComboPag,;
	cComboPag,aItens,dDataForm,lCheckPag, nValor,;
	@nEntrada, , @nFinanciado,),If(lCheckPag,Lj220All(@aAdm_Back,;
	nParcAtu,cComboAdm),.T.),;
	lOk := .T.,lRet := .T.,oDlgLojaPag:End()),;
	(.F.,lOk := .F.,lRet:= .F.)) ENABLE OF oDlgLojaPag
	
	DEFINE SBUTTON FROM 85,82 TYPE 2 ACTION (lOk := .T., lRet:=.F. ,;
	oDlgLojaPag:End()) ENABLE OF oDlgLojaPag

	// DINHEIRO
	ACTIVATE MSDIALOG oDlgLojaPag ON INIT (Iif(Len(apgtos) > 1,;
	Iif(nParcAtu <> Len(apgtos),Iif(Upper(cComboPag) == OemtoAnsi(STR0063),;
       oCheckPag:Disable(),),oCheckPag:Disable()),oCheckPag:Disable())) CENTERED
Else
	Help(" ",1,"SemDados")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se alterou o valor para considera como cond negociada ³
//³ para efeito do recalculo no caso de desconto.						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValAtu <> nValor
	lNegociada := .T.
Else
	lNegociada := .F.
EndIf
return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³UCalcCond ³ Autor ³ Almeida               ³ Data ³ 05/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao foi criada em funcao da Localizacao de outros  ³±±
±±³          ³ Paises a venda Rapida nao estava devolvendo a 4 posicao    ³±±
±±³          ³ da Matriz aPagtos preenchido com nMoedaCor                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SigaLoja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UCalcCond(cItemCond,nTotal,nTmpJuros,nDescTotal,nDesPerTot,oDescTotal,oDesPerTot,oTotal,nVlrTot)

Local aArea := GetArea()
Local aHeaderBck := AClone(aHeader)  //aHeader de backup para armazenar os dados do array customizado
Local aColsBck   := AClone(aCols)    //aCols de backup para armazenar os dados do array customizado
Local nBackVlr := 0, nBackDesc := 0, nBacknDes := 0, nBacknPer := 0
Local lTemJuros  := .F.              //Verifica se a condicao de pagamento tem juros
Local ny

DbSelectArea("SE4")
DbSetOrder(1)
MsSeek(xFilial("SE4")+SubStr(cItemCond,1,3))
lTemJuros  := SE4->E4_ACRSFIN > 0

//Verifica se for tipo 9 altera para a condicao a vista
If SE4->E4_TIPO == "9"
	Help(" ",1,"CONDICAO")
	dbSelectArea("SE4")
	DbSetOrder(1)
	MsSeek(xFilial("SE4")+"001")	
	cItemCond   := SE4->E4_CODIGO+" - "+SE4->E4_DESCRI
	cChoicCond  := SubStr(cItemCond,6,22)	
	oListCond:Refresh()
	Return(.F.)
EndIf               

//Guardar variaveis para acertar o desconto e o sinal na versao 609 - verificar depois como melhorar - Hruschka/Ronaldo
nBackVlr := nVlrTot
nBackDesc := nDesconto
nBacknDes := nDescTotal
nBacknPer := nDesPerTot

nVlrTot := nVlrTot - nDesconto - nDescTotal
nDesconto := 0
nDescTotal := 0
nDesPerTot := 0
                      
// volta o valor da venda original para uso na funcao CalcCond. Pq na funcao ja esta tratando o ISS                             
If FunName() $ "LOJA220" .and. cPaisLoc == "BRA"
   nTotal  += npValISS
   nVlrTot += npValISS
Endif

If FunName() $ "KEXA170"                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta a variavel npValISS para a chamada da funcao CalcCond         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LJ220AbISS()
		npValISS += LJ220VlISS(Len(aItensVenda))
	EndIf           
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o acrescimo financeiro para o sinal na captacao              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             

If cPaisLoc <> "BRA" .and. lTemJuros .and. Len(aDadosJur) > 0   
	If FunName() $ "KEXA010"
		aDadosJur[1] := nVlrTot * (SE4->E4_ACRSFIN/100)
	ElseIf FunName() $ "LOJA010/LOJA220/KEXA170" 	      
        nTotal  += nVlrTot * (SE4->E4_ACRSFIN/100)
		nVlrTot += nVlrTot * (SE4->E4_ACRSFIN/100)        
	Endif   
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esta funcao e utilizada em varios modulos para definir               ³
//³ as condicoes de pagamentos em funcao da forma de pagamento.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc != "BRA" .And. Type("aHeaderPad")#"U" .And. Type("aColsPad")#"U"
   aHeader  := AClone(aHeaderPad)  //Atualizar a variavel aHeader com aHeader do padrao  
   aCols    := AClone(aColsPad)    //Atualizar a variavel aCols com aCols do padrao  
EndIf   
CalcCond(@cItemCond,@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,oTotal, nVlrTot)
aHeader  := AClone(aHeaderBck)  //Atualizar a variavel aHeader com aHeader customizado
aCols    := AClone(aColsBck)    //Atualizar a variavel aCols com aCols customizado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retornar variaveis que foram alteradas para acertar o                ³
//³ desconto e o sinal na versao 609 - verificar depois como             ³
//³ melhorar - Hruschka/Ronaldo                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrTot := nBackVlr
nDesconto := nBackDesc
nDescTotal := nBacknDes
nDesPerTot := nBacknPer
If cPaisLoc != "BRA" 
   If lTemJuros .and. Len(aDadosJur) > 0
      If aDadosJur[1] > 0 .and. FunName() $ "KEXA010"   
         nValorBase  := nVlrTot + aDadosJur[1]
         nValBasTel  := nVlrTot + aDadosJur[1]
      ElseIf FunName() $ "LOJA010/LOJA220/KEXA170"
         nValorBase  := nTotal
         nValBasTel  := nTotal
      Endif   
   Else
      nValorBase  := nVlrTot
      nValBasTel  := nVlrTot
   EndIf   
EndIf

For ny := 1 to len(apgtos) // Forca gravar nMoedaPadrao como 1 quando o mesmo esta vazio.
    if VALTYPE(apgtos[ny][11])#"N"   
       apgtos[ny][11]:=nMoedaCor     
    Endif
    if VALTYPE(apgtos[ny][4])#"N"   
       apgtos[ny][4]:=apgtos[ny][11]
    Endif                            
    If cPaisLoc != "BRA"
       aPgtos[nY][5] := dDatabase
    EndIf   
Next

//Se for de Conta Corrente forca o ajuste da data e da condicao de pagto
If SE4->E4_CORRENT = "S"
	lDescCond:= .T.
	apgtos :=	AJData(apgtos,cItemCond,nTotal,oPgtos)
	ATUALIZ(@nResta,@nValorBase,@nDescTotal,@nTrValor,@nDesc,@nValor,@nSinal,@oValor,@oSinal,@oDesc,@oResta,@oTroco,@oFalta,@nFalta,;
                                  @lTeclou,@apgtos,@aAnterior,@aParcelas,@nVlrTot,@oDlgFecha,@cItemCond)
   AtivaTeclas(@lTeclou,@cItemCond,@apgtos,@aParcelas,@nVlrTot,@oDlgFecha,@aCols,@nValor,@oGet,@nDesPerTot,@nTotal,@nTotalAcrs,@nDescTotal)	
Endif

RestArea(aArea)

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AdBrinde ³ Autor ³ Ronaldo               ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para adicionar o brinde na venda rapida.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SigaLoja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AdBrinde(_cProd,_nQuant,_nPreco)

Local aArea			:= GetArea()
Local nTot 			:= 0
Local _cAliquota 	:= "", _cB1_Ts		:= ""
Local _cDescricao := "", _cQtde		:= ""
Local _cVlrUnit	:= "", _cVlrDescon := ""
Local _cTotIt		:= "", _cDescr		:= Space(23)
Local nContador	:= 0, _nPerRet 	:= 0, _nDescItem	:= 0
Local _nVlrUnit	:= _nPreco	//Valor unitario do brinde
Local iRetorno    := 0
Local _nVlrIpi		:= 0, nItem			:= 0
Local _nVlrTotItem:= 0, nItensT		:= 0
Local _nPerDesItem:= 0, _nIcms		:= 0
Local _nIpi			:= 0, _nIss			:= 0
Local _cLocal    	:= "", _cTes		:= ""
Local _cUM			:= "", _cTipo		:= ""
Local _cCF			:= ""
Local _nBsIcms		:= 0
Local _cLoteCtl	:= CriaVar("L2_LOTECTL")
Local _cNLote		:= CriaVar("L2_NLOTE")
Local _cLocaliz	:= CriaVar("L2_LOCALIZ")
Local _cNSerie		:= CriaVar("L2_NSERIE")
Local _cBConta		:= CriaVar("L2_BCONTA")
Local _nVlRat		:= 0
Local _nVlIcmRet    := 0

dbSelectArea("SB1")
dbSetOrder(1)
MsSeek(xFilial("SB1") + _cProd)

_cProd			:= Alltrim(_cProd)
_cDescricao := Alltrim(SB1->B1_DESC)
_cQtde 		:= AllTrim(Str(_nQuant,8,3))
_cVlrUnit 	:= AllTrim(Str((_nVlrUnit+_nVlrIpi),TamSx3("L2_VRUNIT")[1],TamSx3("L2_VRUNIT")[2]))
_cVlrDescon := AllTrim(Str(_nDescItem,14,2))	
_cTotIt		:= Alltrim(Str(Round(( _nPreco * _nQuant ),2),TamSx3("L2_VLRITEM")[1],TamSx3("L2_VLRITEM")[2]))

_nVlrTotItem:= _nQuant * _nPreco
_cDescr 		:= Capital(Substr(SB1->B1_DESC,1,23))
_cLocal    	:= SB1->B1_LOCPAD	
_cUM     	:= SB1->B1_UM
_cTipo   	:= SB1->B1_TIPO

dbSelectArea("SB0")
dbSetOrder(1)
MsSeek(xFilial("SB0")+ _cProd)

_cB1_Ts:= SB1->B1_TS

If  Empty(_cB1_Ts)
	_cB1_Ts:=GetMv("MV_TESSAI")
Endif

_cTes := _cB1_Ts

dbSelectArea("SF4")
dbSetOrder(1)
MsSeek(xFilial("SF4")+_cB1_Ts)

_cCF := SF4->F4_CF

IF SF4->F4_ISS == "S"
	If !Empty(SB1->B1_ALIQISS)
		_cAliquota := "S" + Alltrim(Str(SB1->B1_ALIQISS,5,2))
	Else
		_cAliquota := "S" + Alltrim(Str(GetMv("MV_ALIQISS"),5,2))
	Endif
ELSE
	If SB1->B1_PICMRET > 0 .And. SA1->A1_TIPO $ GetNewPar("MV_TPSOLCF","S,F")
		_cAliquota := "F"    // Substituicao tributaria (Icms Solidario)
	ElseIf SF4->F4_BASEICM > 0 .And. SF4->F4_BASEICM < 100
		// com reducao de Icms na Base
		_cAliquota := 'T' + AllTrim(Str( SB0->B0_ALIQRED,5,2 ))
	Elseif SF4->F4_LFICM == "I"
		_cAliquota := "I"                 // Isento
	Elseif SF4->F4_LFICM == "N"
		_cAliquota := "N"                 // N„o sujeito a ICMS
	Else
		_nPerRet := lj220VerIcm()	  // Com ICMS
		_cAliquota := 'T' + AllTrim(Str( _nPerRet,5,2 ))
	Endif
Endif

dbSelectArea("SB1")

If lFiscal
		/*
		A rotina abaixo retira da string de descricao todos os caracteres
		que nao podem ser enviados a dll (aspas, virgula, ampersend). esses
		caracteres sao substituidos por um ponto.
		*/
		_cDescricao := StrTran(_cDescricao,",",".")
		_cDescricao := StrTran(_cDescricao,"'",".")
		_cDescricao := StrTran(_cDescricao,'"',".")
		_cDescricao := StrTran(_cDescricao,"&",".")
	
	nContador := 0
	While nContador < 3
		nContador++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a impressao do registro do item                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRetorno := IFRegItem( nHdlECF, _cProd, _cDescricao, _cQtde, _cVlrUnit, _cVlrDescon, _cAliquota, _cTotIt)
		If iRetorno == 0      // item foi emitido
			Exit
		EndIf
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca ultimo item da venda.	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItem := Len(aItensExc)	//aItensVenda[Len(aItensVenda)][1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incrementa um item para a venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItem ++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Item Quant 	 C¢digo			  Total Item	  Descricao 		³
//³ XXX XX.XXX,XX XXXXXXXXXXXXXXX XXX.XXX,XX XXXXXXXXXXXXXXX		³
//³ 1234567890123456789012345678901234567890123456789012345678901 ³
//³			 1 		  2			3			 4 		  5			6	³
//³			 10		  20			30 		 40		  50			60 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSx3("L2_QUANT")
nTamInt:=aTam[1]
nTamDec:=aTam[2]
Aadd( aItensTela, Str( nItem,3) + "  " + Str(_nQuant,nTamInt,nTamDec) + " " + _cProd +;
" " + Transform(_nVlrTotItem,PesqPict("SL2","L2_VLRITEM")) )
Aadd( aItensTela, _cDescr + Space(31-Len(_cDescr)) + cVendLoja  )
nItensT:=Len(aItensTela)
oListFita:SetItems( aItensTela )
oListFita:GoBottom()
OListFita:Refresh()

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
³cLoteCtl     ----> 24  ³
³cNlote       ----> 25  ³
³cLocaliz     ----> 26  ³
³cNserie      ----> 27  ³
³cBConta      ----> 28  ³
³nPosVlRat    ----> 29  ³
³nPosSubTrib  ----> 30  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

_nVlIcmRet := LjIcmsSol( ((_nPreco-_nDescItem)*_nQuant), _nQuant, _nPreco-_nDescItem)[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array para acumular os itens para os calculos e grava‡oes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aItensVenda, { nItem, _nQuant, Substr(_cProd,1,_TAMCPROD), _nVlrTotItem, _cDescr,;
_nDescItem, _nPerDesItem, _nVlrUnit, _cLocal, _cTes, _cUm, _cTipo,;
_nIcms, _nIpi, _nIss, _cCF, cTabPad, _nBsIcms, _nVlrUnit, _nBsIcms, _nBsIcms, _cAliquota, cVendLoja,;
_cLoteCtl, _cNLote, _cLocaliz, _cNSerie, _cBConta,_nVlRat,_nVlIcmRet })

Aadd(aItensExc,{nItem,nItem,""})

//Atualiza variavel de retorno com o valor total do brinde
nTot := _nQuant * _nPreco
RestArea(aArea)
Return(nTot)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ExBrinde ³ Autor ³ Ronaldo               ³ Data ³ 14/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para excluir o item na venda rapida.				 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SigaLoja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExBrinde()

Local aArea			:= GetArea()
Local iRetorno  	:= 0
Local _nItemExcl 	:= Len(aItensVenda)
Local _nPosItem   := Len(aItensExc)		//posicao do item
Local _nVlrExcl	:= 0
Local nContador	:= 0

If lFiscal
	nContador := 0
	While nContador < 3
		nContador++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a impressao do registro do item                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRetorno := IFCancItem( nHdlECF,;
		StrZero(_nPosItem,3,0),;	// numero do item
		aItensVenda[_nItemExcl][3],;	// codigo do produto
		aItensVenda[_nItemExcl][5],;	// descricao
		Str(aItensVenda[_nItemExcl][2],14,3),;	// quantidade
		Str(aItensVenda[_nItemExcl][8],14,2),;	// vlr unitario
		Str(aItensVenda[_nItemExcl][6],14,2),;	// vlr desconto
		aItensVenda[_nItemExcl][22] )
		If iRetorno == 0      // item foi emitido
			Exit
		EndIf
	End
EndIf

_nVlrExcl := aItensVenda[_nItemExcl][4]	//nPosVlrTot

Aadd( aItensTela, Oemtoansi(STR0103) + StrZero(aItensVenda[_nItemExcl][1],3) +;		//"Cancelado ITEM N§"
TransForm(_nVlrExcl,PesqPict("SL2","L2_VLRITEM") ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui o item da array                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Adel( aItensVenda, _nItemExcl )
Asize( aItensVenda, (Len(aItensVenda) - 1))

oListFita:SetItems( aItensTela )
oListFita:GoBottom()
oListFita:Refresh()
RestArea(aArea)
Return				

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KDVerItens ³ Autor ³ Marco Aurelio        	 ³ Data ³ 08.03.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se a quantidade de itens informada na venda nao          ³±±
±±³          ³ ultrapassa o limite estabelecido para o formulario de NF quando ³±±
±±³          ³ se tratar de uma venda com sinal.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KDVerItens()    											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KDVerItens()

Local nMaxItens    := GetMv("MV_SER"+GetMv("MV_LOJANF"),.f.,GetMV("MV_NUMITEN"))	// Maximo de itens na nota fiscal
Local nInd      := 0																// Contador de laco For/Next
Local lRet      := .t. 																// Conteudo de retorno
Local cPosProd  := 3                                            					// Posicao referente ao produto no aItensVend
Local nValItem  := 4                                          						// Posicao referente ao valor do item no aItensVend
Local cSinaPro  := AllTrim(GETMV("MV_SINAPRO"))										// Codigo referente ao produto SINAL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para controlar o numero de itens que serao gerados para impressao ³
//³de uma NF quando se tratar de uma venda com sinal.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_KBLOQV",,.F.) .and. !Empty(GetMv("MV_LOJANF")) .and. GetMv("MV_IMFISC")$"AF" 
	If aScan(aItensVend,{|x| AllTrim(x[cPosProd]) == cSinaPro .and. x[nValItem] < 0}) > 0
		If Len(aItensVend) > nMaxItens	
			MsgAlert(OemtoAnsi(STR0115))
			lRet := .f.
		Endif
	EndIf	
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjSupTipoCli³ Autor ³ Fernando Machima         ³ Data ³ 08.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o tipo do cliente com a forma de pagamento Isencao ou    ³±±
±±³          ³ Retencao de IVA                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LjSupTipoCli()  											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Booleano       											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjSupTipoCli()
Local lRet       := .T.
Local lIVAIsent  := .F.
Local lIVAReten  := .F.
Local nCountIVA  := 0
Local nPos       := 0 
Local nDifReten  := 0
Local nX
Local nVlrImpos  := 0
Local nTotVenda  := 0
Local nAliqImpos := 0
Local nBaseImpos := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o tipo do cliente esta em conformidade ³
//³com as formas pagamento Isencao ou Retencao de IVA ³	
//³Loc. Guatemala                                     ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "GUA"             
   nCountIVA   := 0
   For nPos := 1 to Len( aPgtos )	   
      If AllTrim(aPgtos[nPos][3]) == "IS"
         lRet  := (SA1->A1_TIPO == "2")  //Tipo: Isento de IVA
         lIVAIsent := .T.
	     If !lRet
	        //"Atenção"###"O tipo do cliente nao permite o recebimento de Certificados de Isencao de IVA."        
	        //"O cliente deve ser do tipo 2(Isencao de IVA)."
	        Aviso(STR0018,STR0117+chr(13)+STR0118,{STR0119})  
	        Exit   
	     EndIf             
	     nCountIVA++
 	  ElseIf AllTrim(aPgtos[nPos][3]) == "RI"
         lRet  := (SA1->A1_TIPO == "3")  //Tipo: Ag. de Retencao de IVA
         lIVAReten := .T.             
	     If !lRet
	        //"Atenção"###"O tipo do cliente nao permite o recebimento de Certificados de Retencao de IVA."        
	        //"O cliente deve ser do tipo 3(Agente dde Retencao de IVA)."
	        Aviso(STR0018,STR0120+chr(13)+STR0121,{STR0119})  
	        Exit   
	     EndIf                          
	     nCountIVA++
	  EndIf
	  If nCountIVA > 1
	     //"Atencao"
	     //"Nao e permitido ter 2 ou mais parcelas de Retencao ou Isencao de IVA."                
	     //"Corrija a forma de pagamento de uma das parcelas."             
	     //"Ok"   
	     Aviso(STR0018,STR0122+chr(13)+STR0123,{STR0119})  
	     lRet  := .F.
	     Exit   
	  EndIf
   Next nPos   
   If lRet .And. (lIVAIsent .Or. lIVAReten)
      SFB->(DbSetOrder(1))
      If SFB->(MsSeek(xFilial("SFB")+"IVA"))
         nAliqImpos  := SFB->FB_ALIQ
      EndIf
      For nPos := 1 to Len(aPgtos)
         nTotVenda  += aPgtos[nPos][2]
      Next nPos
      nBaseImpos  := Round(nTotVenda/(1+(nAliqImpos/100)),nDecimais)
      nVlrImpos   := nTotVenda - nBaseImpos
      For nPos := 1 to Len(aPgtos)
 	     If AllTrim(aPgtos[nPos][3]) $ "IS|RI"	      
            nDifReten := aPgtos[nPos][2] - nVlrImpos
	        If nDifReten != 0  
	           //"O valor do IVA na venda, "        
	           //", nao corresponde ao valor do titulo da retencao/isencao."               
	           //"Confirma a atualizacao da diferenca em outra parcela?"         
	           lRet  := MsgYesNo(STR0124+AllTrim(Str(nVlrImpos,11,2))+STR0125+chr(13)+STR0126)   
	           If lRet
	              For nX := 1 to Len(aPgtos)   
	                 If nX != nPos
	                    aPgtos[nX][2] += nDifReten      
	                    nDifReten      := 0
	                 Else
	                    aPgtos[nX][2] := nVlrImpos
	                 EndIf
	              Next nX
	           Else
	              Exit   
	           EndIf   
	        EndIf                   
	     EndIf
	  Next nPos	   
   EndIf
EndIf
Return (lRet)