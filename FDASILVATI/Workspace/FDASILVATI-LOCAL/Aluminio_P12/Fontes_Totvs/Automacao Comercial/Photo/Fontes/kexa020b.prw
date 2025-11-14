#INCLUDE "Fivewin.ch"
#INCLUDE "SIGA.ch"
#Include "COLORS.CH"
#Include "FONT.CH"                          
#INCLUDE "KEXA020B.CH" 

/*                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA020B º Autor ³  Almeida           º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera as Formas de Pagamento                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorna   ³ Matriz com as Formas de Pagamento                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Kodak                                                      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabio Fonga-³19.07.05³083660³Verifica se a rotina foi chamada pelos    ³±±
±±³ro          ³        ³      ³atalhos de venda.                         ³±±
±±³CesarValadao³06/09/05³ QNC  ³002912/2005-00 -  Utilizar a picture do   ³±±
±±³            ³        ³      ³L2_VRUNIT quando for baixa de titulos.    ³±±
±±³Danilo Calil³19/12/05³89620 ³Incluida a posicao 11 no aParcelas, que   ³±±
±±³            ³        ³      ³armazena a data de vencimento de Cheque   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXA020B(nSinal,LIN,COL,cTel)    
Local aGetArea    := GetArea(),aArea
Local cImFisc     := SuperGetMV("MV_IMFISC")
Local aParc       := {}
Local aCheque  	:= {}
Local aDadosCh 	:= {}
Local aTEfCh		:= {}         //tef
Local aTefCD		:= {}         //tef
Local aTefCC		:= {}         //tef
Local aTefCCb		:= {}         //tef
Local aDesc 		:= {}
Local aItens      := {}
Local aCondicoes	:= Lj010CondP()
Local aTempCond	:= Aclone(aCondicoes)
Local cCondicao   := ""
	
Local cAdmin		:= ""          // Administradora Financeira
Local cForma      := ""
Local lGetCheque	:= .F.
Local lRet        := .F.
Local lVoltouCh	:= .F.
Local lDinheiro	:= .F.
Local lTeclou     := .F.
Local lAbilita    := .T.
Local lDuplicado  := .F.
	
Local nI, j 		:=  1
Local nCh			:=  1
	
Local bSetKeyF4   := SetKey(VK_F4)
Local bSetKeyF5   := SetKey(VK_F5)
Local bSetKeyF6   := SetKey(VK_F6)
Local bSetKeyF7   := SetKey(VK_F7)
	
Local cMeio      := "CD"
Local ctipo      := {OemtoAnsi(STR0068),OemtoAnsi(STR0069)} //Cartao de Credito / Cartao de Debito
Local cList      := OemtoAnsi(STR0068) //"CARTAO CREDITO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a rotina foi chamada pelos atalhos de venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _lBxCtAtalho  := KProcName("BxCtaCorr")
Local _lBxTitAtalho := KProcName("BxTitCaixa")
Local dDtCheque		//Armazena a data do Cheque
Local I         
Local j , x
	
Private nCheque     :=  0
Private nResta      :=  nSinal
Private aHeader     := {}
Private aCols       := {}
Private nopc        :=  1
Private aRotina     := {{,,0,4}}
Private aHClone     := {}
Private aColsClone  := {}
Private oDlgCartao, oGet, oDlgFecha,oButton2,oButton3,oResta,oTroco
	
Private nValorBase  := nSinal
Private nDesclog    := 0
Private oDlgRapid
Private cOrcamen    := ""
Private cCliente    := SA1->A1_COD
Private cLojaCli    := SA1->A1_LOJA
	
Private nSinalCL    := 0
Private nRestaCL    := 0
Private nTroco      := 0
Private VrSoma      := 0
	
Private cNumCart    := space(20)
Private cCartao     := space(3)
Private lTefOK      := .F.
Private aTefDados   := {}
Private aParcTef    := {}
Private oNumCart,oTNumCar
Private aParcelas	  := {}
Private aDadosCart  :={}

Private nDescLoj    :=0
Private nDinheiro   :=0
Private nValorCart  :=0
Private nCheques    :=0
Private nValorVale  :=0
Private nValorFin   :=0
Private nValorConv  :=0
Private nOutros     :=0
Private nTxJuros    :=0
Private nTroco      :=0
Private nValorDebi  :=0
Private nNccUsada   :=0
Private nNccGerada  :=0
Private LTROCA      :=.F.

Private lInfCheq     := SuperGetMV("MV_INFCHEQ")
Private nTxJuros     := 0
Private aParcelas    := {}
Private cCliente     := SA1->A1_COD
Private cLojaCli     := SA1->A1_LOJA
Private cOrcamen     := ""

Private _cNomeFuncao := AllTrim(Upper(FunName()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica que a FunName sera igual a KEXA170 se o atalho ³
//³ de Baixa de Conta Corrente for chamado                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cNomeFuncao := IIf(_lBxCtAtalho ,"KEXA170",_cNomeFuncao)
_cNomeFuncao := IIf(_lBxTitAtalho,"KEXA172",_cNomeFuncao)


IF cPaisLoc <> "BRA" 
	
    // Private aParcelas	  := {}
    // Private cCliente    := SA1->A1_COD
	// Private cLojaCli    := SA1->A1_LOJA
    // Private cOrcamen :=""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao para ver se ‚ caixa, se est  aberto, etc... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Lj220ChkVenda()
		Return(aParcelas)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta Funcao gera aParcelas e Grava SL1,SL2...            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParcelas:=FormPag2()

Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define variaveis         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Local aParc       := {}
	//Local aCheque  	:= {}
	//Local aDadosCh 	:= {}
	//Local aTEfCh		:= {}         //tef
	//Local aTefCD		:= {}         //tef
	//Local aTefCC		:= {}         //tef
	//Local aTefCCb		:= {}         //tef
	//Local aDesc 		:= {}
	//Local aItens      := {}
	//Local aCondicoes	:= Lj010CondP()
	//Local aTempCond	:= Aclone(aCondicoes)
	//Local cCondicao   := ""
	
	//Local cAdmin		:= ""          // Administradora Financeira
	//Local cForma      := ""
	//Local lGetCheque	:= .F.
	//Local lRet        := .F.
	//Local lVoltouCh	:= .F.
	//Local lDinheiro	:= .F.
	//Local lTeclou     := .F.
	//Local lAbilita    := .T.
	//Local lDuplicado  := .F.
	
	//Local nI, j 		:=  1
	//Local nCh			:=  1
	
	//Local bSetKeyF4   := SetKey(VK_F4)
	//Local bSetKeyF5   := SetKey(VK_F5)
	//Local bSetKeyF6   := SetKey(VK_F6)
	//Local bSetKeyF7   := SetKey(VK_F7)
	
	//Local cMeio      := "CD"
	//Local ctipo      := {OemtoAnsi(STR0068),OemtoAnsi(STR0069)} //Cartao de Credito / Cartao de Debito
	//Local cList      := OemtoAnsi(STR0068) //"CARTAO CREDITO")
	
	//Private nCheque     :=  0
	//Private nResta      :=  nSinal
	//Private aHeader     := {}
	//Private aCols       := {}
	//Private nopc        :=  1
	//Private aRotina     := {{,,0,4}}
	//Private aHClone     := {}
	//Private aColsClone  := {}
	//Private oDlgCartao, oGet, oDlgFecha,oButton2,oButton3,oResta,oTroco
	
	//Private nValorBase  := nSinal
	//Private nDesclog    := 0
	//Private oDlgRapid
	//Private cOrcamen    := ""
	//Private cCliente    := SA1->A1_COD
	//Private cLojaCli    := SA1->A1_LOJA
	
	//Private nSinalCL    := 0
	//Private nRestaCL    := 0
	//Private nTroco      := 0
	//Private VrSoma      := 0
	
	//Private cNumCart    := space(20)
	//Private cCartao     := space(3)
	//Private lTefOK      := .F.
	//Private aTefDados   := {}
	//Private aParcTef    := {}
	//Private oNumCart,oTNumCar
	//Private aParcelas	  := {}
	//Private aDadosCart  :={}
	
	//Private nDescLoj    :=0
	//Private nDinheiro   :=0
	//Private nValorCart  :=0
	//Private nCheques    :=0
	//Private nValorVale  :=0
	//Private nValorFin   :=0
	//Private nValorConv  :=0
	//Private nOutros     :=0
	//Private nTxJuros    :=0
	//Private nTroco      :=0
	//Private nValorDebi  :=0
	//Private nNccUsada   :=0
	//Private nNccGerada  :=0
	//Private LTROCA      :=.F.
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao para ver se ‚ caixa, se est  aberto, etc... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Lj220ChkVenda()
		Return(aParcelas)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criar os campos de cabecalho do  oGet     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	AADD(aHeader,{OemToAnsi(STR0065),"cForma","@!"             ,07,0,"","","C",})
	AADD(aHeader,{OemToAnsi(STR0066),"cValor",If(_cNomeFuncao=="KEXA172",PesqPict("SL2", "L2_VRUNIT"),"@E 99,999,999.99"),14,2,"ATUALIZ3(@nSinal,@Acols,@nResta,@oTroco,@nTroco,.T.)","","N",})
	AADD(aHeader,{"","cTeste1","",1 ,0,"","","C",})
	AADD(aHeader,{"","cTeste2","",1 ,0,"","","C",})
	
	
	DbSelectArea( "SX5" )
	DbSetOrder(1)
	MsSeek( cFilial+"24" )
	While !Eof() .AND. X5_TABELA = "24"
		
		cCondicao:=X5_CHAVE 
		
		IF ALLTRIM(X5_CHAVE) $ "CS|DP|FI|CR"
   		dbSkip()
		   Loop 
		Endif
		
		IIF(SuperGetMV("MV_SIMB1")$X5_CHAVE,cCondicao:=SuperGetMV("MV_SIMB1")+" <F4>",)
		IIF("CH"$X5_CHAVE,cCondicao:="CH <F5>",)
		IIF("CC"$X5_CHAVE,cCondicao:="CC <F6>",)
		IIF("CD"$X5_CHAVE,cCondicao:="CD <F7>",)
		
		lDuplicado:=.F.           // Verifico se a forma de pagamento nao esta duplicada
		For I:= 1 TO LEN(aCols)
			If aCols[i,1]$Substr(cCondicao,1,7)
				lDuplicado:=.T.
			Endif
		Next I
		
		If !lDuplicado             // Caso nao duplicada
			AADD(aCols,Array(Len(aHeader)+1))
			nLin := Len(aCols)
			aCols[nLin,1]      := Substr(cCondicao,1,7)
			aCols[nLin,2]      := 0
			aCols[nLin,3]      := ""   ///x5_DESCRI
			aCols[nLin,Len(aHeader)+1] := .F.
		Endif
		dbSkip()
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao de Fontes para esta janela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 19,34 BOLD   //Largura x Altura
	DEFINE FONT oFntFecha1 NAME "TIMES NEW ROMAN" SIZE 7,16
	DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD
	DEFINE FONT oFntFecha3 NAME "Ms Sans Serif"   BOLD
	DEFINE FONT oFntFecha4 NAME "Mono As"         SIZE 6,10
	DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD
	
	While .t.
		lRet     := .F.
		lTeclou  :=.F.
		aparcelas:={}
		
		SetKey(VK_F4,{ || lTeclou := .T.,;
		DesTeclas(),;
		Reca2Acols(SuperGetMV("MV_SIMB1"),@aCols,@nSinal,@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli),;
		oDlgFecha:End()})
		
		SetKey(VK_F5,{ || lTeclou := .T.,;
		DesTeclas(),;
		Reca2Acols("CH",@aCols,@nSinal,@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli),;
		oDlgFecha:End()})
		
		SetKey(VK_F6,{ || lTeclou := .T.,;
		DesTeclas(),;
		Reca2Acols("CC",@aCols,@nSinal,@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli),;
		oDlgFecha:End()})
		
		SetKey(VK_F7,{ || lTeclou := .T.,;
		DesTeclas(),;
		Reca2Acols("CD",@aCols,@nSinal,@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli),;
		oDlgFecha:End()})
		
		//   SetKey(VK_F4,{ || lTeclou := .T.,DesTeclas(),aHClone:=AClone(aHeader),aColsClone:=AClone(ACOLS),nSinalCL:=nSInal,nRestaCL:=nResta,oDlgFecha:End(),aParcelas:=LJDINHEIRO(nSinal,@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli)})
		//   SetKey(VK_F5,{ || lTeclou := .T.,DesTeclas(),aHClone:=AClone(aHeader),aColsClone:=AClone(ACOLS),nSinalCL:=nSInal,nRestaCL:=nResta,oDlgFecha:End(),nCheque :=nSinal,aParcelas:=aCheque:=DadosCH(nCheque)})
		//   SetKey(VK_F5,{ || lTeclou := .T.,aHClone:=AClone(aHeader),aColsClone:=AClone(ACOLS),oDlgFecha:End(),aParcelas:=LJCHQ(@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli)  })
		//   SetKey(VK_F6,{ || lTeclou := .T.,DesTeclas(),aHClone:=AClone(aHeader),aColsClone:=AClone(ACOLS),nSinalCL:=nSInal,nRestaCL:=nResta,oDlgFecha:End(),aParcelas:=LJCARTAO(nSinal,@oDlgFecha,@nValorBase,@nDesclog,@oDlgRapid,@cOrcamen,@cCliente,@cLojaCli)  })
		
		DEFINE MSDIALOG oDlgFecha FROM  65+LIN, COL TO  340+LIN+15, 273+COL-65 TITLE OemtoAnsi(STR0101) PIXEL OF	oDlgFecha // "Formas de Pagamento"   Fechamento da Venda
		
		@ 91,05 SAY  OemToAnsi(STR0067) FONT oFntFecha1 OF oDlgFecha  PIXEL
		@106,05 SAY  OemToAnsi("Troco") FONT oFntFecha1 OF oDlgFecha  PIXEL
		
		@ 85,01 TO 105+15,135-30 LABEL ""  OF oDlgFecha  PIXEL
		
		oGet:=MsGetDados():New(00,00,80,135-30,nOpc,;
		"ATUALIZ3(@nSinal,@Acols,@nResta,@oTroco,@nTroco)",;
		"ATUALIZ3(@nSinal,@Acols,@nResta,@oTroco,@nTroco)",;
		"",.f.,{"cValor"})
		
		oGet:oBrowse:bDelete   :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.T.)}
		oGet:oBrowse:bEditCol  :={ || oGet:LinhaOk()}
		oGet:nMax:=Len(Acols)
		
		@ 90,65-30 MSGET oResta   VAR nResta Size 60,10 FONT oFntFecha1 OF oDlgFecha;
		Picture "@E 9,999,999,999.99" PIXEL;
		when .f.
		
		@105,65-30 MSGET oTroco   VAR nTroco Size 60,10 FONT oFntFecha1 OF oDlgFecha;
		Picture "@E 9,999,999,999.99" PIXEL;
		when .f.
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botoes para confirmacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//DEFINE SBUTTON FROM 115+15, 70-40  oButton2 TYPE 1 ENABLE OF oDlgFecha ;
		//ACTION (lRet := .T., IIf(nResta # 0,MsgInfo(OemToAnsi(STR0091)),;
		//(aHClone:=AClone(aHeader),aColsClone:=AClone(ACOLS),oDlgFecha:End()))) PIXEL
		
		DEFINE SBUTTON FROM 115+15, 70-40  oButton2 TYPE 1 ENABLE OF oDlgFecha ;
		ACTION (lRet := .T.,;
		IIf(nResta # 0,MsgInfo(OemToAnsi(STR0091)),oDlgFecha:End())) PIXEL
		
		//		  oGet:oBrowse:lDisablePait:=.F.,DlgFecha:End()))) PIXEL
		
		DEFINE SBUTTON FROM 115+15,112-40  oButton3 TYPE 2 ENABLE OF oDlgFecha ;
		ACTION (lRet := .F.,oDlgFecha:End()) PIXEL
		
		ACTIVATE MSDIALOG oDlgFecha
		
		// Somente vai passar aparcelas preenchido quando chamar teclas de atalho.
		
		If lTeclou
			lRet :=.T.
		Endif
		
		If  !lRet
			aHeader:=AClone(aHClone)
			ACOLS:=AClone(aColsClone)
			aParcelas:={}
		Endif
		
		If  lRet

			//IF Alltrim(FunName()) <> "KEXA170"		
			If _cNomeFuncao <> "KEXA170"
				If	cTipoi == "R" 
					aArea := GetArea()
					DbSelectArea("PA1")
					DbSetOrder(1)
					If MsSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)
						MsgAlert(OemToAnsi(STR0102))
						//"Este envelope esta sendo precificado em outra estacao. Verifique!"
						aParcelas	  := {}
						Return(aParcelas)
					EndIf
					RestArea(aArea)
				EndIf
			ENDIF
							
			lTeclou  :=.F.
			aParcelas:={}
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Define as condicoes de pagamento conforme acols    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For I:= 1 to len(acols)
				If aCols[I][2] # 0
					Do Case
						Case SuperGetMV("MV_SIMB1")$aCols[I][1]
							Aadd(aParcelas,{dDataBase, aCols[I][2] ,SuperGetMV("MV_SIMB1"),"","","","","","",.F.,dDataBase})
						Case "CH"$aCols[I][1]
							Aadd(aParcelas,{dDataBase, aCols[I][2] ,"CH","","","","","","",.F.,dDataBase})
						Case "CC"$aCols[I][1]
							Aadd(aParcelas,{dDataBase, aCols[I][2] ,"CC","","","","","","",.F.,dDataBase})
						Case "CD"$aCols[I][1]
							Aadd(aParcelas,{dDataBase, aCols[I][2] ,"CD","","","","","","",.F.,dDataBase})
						otherwise
							Aadd(aParcelas,{dDataBase, aCols[I][2] ,alltrim(aCols[I][1]),"","","","","","",.F.,dDataBase})
					Endcase
				Endif
			Next I
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar aForma ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nParcelas  := Len(aParcelas)
			lGetCheque := .F.
			nEntrada   :=  0
			lDinheiro  := .F.
			lVoltouCh  := .F.
			nDinheiro  := 0
			nOutros	 := 0
			nConvenio  := 0
			nCartao	 := 0
			nFinanciado:= 0
			nVales	    := 0
			nValorDebi := 0
			
			For j := 1 to Len(aParcelas)
				If aParcelas[j][3] == "CH"
					nCheque 	:= aParcelas[j][2]
					dDtCheque 	:= aParcelas[j][11]
					aCheque := DadosCH(@nCheque,@cTel,@dDtCheque)
					aAdd(aTefCH,aParcelas[j])
					If Len(aCheque) == 0
						aParcelas  := {}
						nCheques   := 0
						nParcelas  := 1
						nTotalDesc := 0
						aCheque    := {}
						lRet := .F.
						lTeclou:=.F.
						lVoltouCh := .T.	// Controla a volta para atela anterior
						Exit
					Endif
				ElseIf aParcelas[j][3] == "CC"
					nCartao += aParcelas[j][2]
					aAdd(aTefCC,aParcelas[j])
				ElseIf aParcelas[j][3] == "CO"
					nConvenio += aParcelas[j][2]
				ElseIf aParcelas[j][3] == "VA"
					nVales += aParcelas[j][2]
				ElseIf aParcelas[j][3] == SuperGetMV("MV_SIMB1")
					// Esta operacao visa chegar no valor sem o troco
					VrSoma:=0
					For x:= 1 to len(aParcelas)
						VrSoma:=VrSoma+aParcelas[x][2]
					Next x
					nDinheiro:=nSinal-(VrSoma-aParcelas[j][2])
					aParcelas[j][2]:=nDinheiro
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
				LimpaAcols(nSinal,Acols,nResta,oTroco,nTroco)
				Loop
			EndIf
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso tenha escolhido Dinheiro Solicita a digitacao do Troco ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lDinheiro .OR. (nVales > 0)
				
				uRet	  := GetTrocoU( oDlgRapid,lDinheiro )
				
				If ValType( uRet ) == "L"
					If !uRet
						If lDinheiro
							nDinheiro := 0
						Else
							nVales:= 0
						EndIf
						
						lRet     := .F.
						lTeclou:=.F.
						cRetorno := ' '
						
						// Problema 508
						// Verificar o que e o nHdlECF
						
						//If IFStatus( nHdlECF,'5',@cRetorno ) == 0	// Verifica se tem cupom aberto.
						//	  Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
						//	  @cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nValorTot,;
						//	  @nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
						//	  oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
						//	  oTmpProd,oTmpQuant,@nPassos,oFotoProd)
						//	  exit
						//endif
						LimpaAcols(nSinal,Acols,nResta,oTroco,nTroco)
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
					aParcelas[j][11] := aCheque[1][9]  //Data de Vencimento Cheque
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
				IIF(aCheque[J][8]=="S",.T.,.F.),;
				aCheque[j][9]					 })
			
			Next j
		Endif
		Exit
	End
	
	//If lRet .AND. lFiscal .AND. cPaisLoc == "BRA" .AND. FunName()$"#KEXA170|#KEXA172"
	If lRet .AND. lFiscal .AND. cPaisLoc == "BRA" .AND. _cNomeFuncao$"#KEXA170|#KEXA172"
	
		   KEXF120( xNumCaixa(), SA6->A6_AGENCIA, SA6->A6_NUMCON,,,,"TR",,nSinal,,,"TROCO",,,.F.)
 
	EndIf			

	SetKey(VK_F4,bSetKeyF4)
	SetKey(VK_F5,bSetKeyF5)
	SetKey(VK_F6,bSetKeyF6)
	SetKey(VK_F7,bSetKeyF7)
	
Endif

// Retorna o Ambiente
RestArea(aGetArea)

Return(aParcelas)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Atualiz3	³ Autor ³                       ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reflexe na Tela atualizando Valores     					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja220													              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATUALIZ3(nSinal,Acols,nResta,oTroco,nTroco,lValid)

Local lDinheiro := .F.    
Local y
DEFAULT lValid := .F.

If aCols[N,len(aHeader)+1]   // Deletado  
   Return .t.
Endif    

nTroco:=0
nValor:=0
For y := 1 to len(aCols)
    If lValid .AND. (y == n)
       If M->cValor < 0
          Return .f.  
       Endif    
	    nValor += M->cValor      
       If SuperGetMV("MV_SIMB1")$aCols[y,1] .AND. M->cValor # 0
           lDinheiro:=.T.
        Endif   
    Else
       nValor:=nValor + aCols[y,2]
       If SuperGetMV("MV_SIMB1")$aCols[y,1] .AND. aCols[y,2] # 0
          lDinheiro:=.T.
       Endif   
    EndIf
Next y

If !lDinheiro
   If nValor > nSinal 
      MsgInfo(OemToAnsi(STR0075))
      nValor -= M->cValor
      Return .f.  
   Endif   
   nResta:= nSinal - nValor 
Else
   nResta:= nSinal - nValor 
   IF nResta < 0  
      nTroco := abs(nResta)
      nResta := 0
   Endif
Endif

oTroco:Refresh()
oResta:Refresh()

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValLine3 º Autor ³                    º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Envelopes                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValLine3(nCheque,Acols,nResta2,aHeader,lValid)

Local xx        := 0
Local NumCheque := "" 
Local nValor    := 0    

DEFAULT lValid := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicao dos Elementos da Matriz                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCheque := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_NUM"    }) 
nPosBanco  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_BANCO"  })                        
nPosAgencia:= aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_AGENCIA"})                        
nPosConta  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_CONTA"  })                        
nPosValor  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_VALOR"  })                        
nPosRG     := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_RG"     }) 
nPosTEL    := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_TEL"    })                       
nPosTerc   := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "TERCEIRO"})                       
                      
If aCols[N,len(aHeader)+1]     //  Deletado 
   Return .t.
Endif

if alltrim(aCols[N][nPosRG]) == "" .AND. alltrim(aCols[N][nPosTEL]) == ""
   aCols[N][nPosTEL] := cTelefone
   aCols[N][nPosRG]  := cRg           // PREENCHE COM DEFAULT
   aCols[N][nPosTerc]:= "N"
Endif
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica cheques repetidos                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NumCheque:=alltrim(aCols[N][nPosCheque])
For xx =  1 to Len(aCols)  
    If !Acols[xx][len(aHeader)+1]    // Nao entra Deletado
       If alltrim(aCols[xx][nPosCheque]) == NumCheque .AND. N # xx
          MsgInfo(OemToAnsi(STR0059))  //"Existe numeracao de Cheque em Duplicidade")
          Return(.f.)  
       Endif
    Endif
Next xx       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a Somatoria dos Cheques                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For xx =  1 to Len(aCols)  
    If !Acols[xx][len(aHeader)+1]       // Nao entra Deletado
       If lValid .AND. (xx == n)                      
          If M->EF_VALOR < 0                     
             Return .f.  
          Endif    
	       nValor += M->EF_VALOR
       Else
          nValor:=nValor + aCols[xx,nPosValor]
       EndIf
    Endif
Next xx       
          
If nValor > nCheque
   MsgInfo(OemToAnsi(STR0075))
   nValor -= M->EF_VALOR
   M->EF_VALOR:=0
   Return .f.  
Endif   

nResta2:= nCheque - nValor 
oResta2:Refresh()

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValTudo2 º Autor ³                    º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Cheques                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValTudo2(nCheque,Acols,nResta2,aHeader,lvalid,lret)
           
Local xx        := 0
Local NumCheque := "" 
Local nValor    := 0
Local nMoedaPict:= Iif(Type("nMoedaCor")=="N",nMoedaCor,1)

DEFAULT lValid  := .F.
/*
If !lRet 
   return(.t.)
Endif   
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicao dos Elementos da Matriz                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCheque := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_NUM"    }) 
nPosBanco  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_BANCO"  })                        
nPosAgencia:= aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_AGENCIA"})                        
nPosConta  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_CONTA"  })                        
nPosValor  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_VALOR"  })                        
nPosRG     := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_RG"     }) 
nPosTEL    := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_TEL"    })                       
nPosTerc   := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "TERCEIRO"})                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Todos elementos estao Preenchidos          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For xx =  1 to Len(aCols)      
    If aCols[xx,len(aHeader)+1] == .F.    // Nao entra Deletado
       Do Case
          Case Empty(aCols[XX][nPosCheque])
               MsgInfo(OemToAnsi(STR0052))        //"E Obrigatorio Preechimento de todos Numeros de Cheque"
               Return(.f.)
          Case Empty(aCols[XX][nPosBanco])
               MsgInfo(OemToAnsi(STR0053))         //"E Obrigatorio o Preechimento de todos Numeros dos Bancos"
               Return(.f.)
          Case Empty(aCols[XX][nPosAgencia])
               MsgInfo(OemToAnsi(STR0054))         //"E Obrigatorio o Preechimento de todos Numeros das Agencias"
               Return(.f.)
          Case Empty(aCols[XX][nPosConta])               
               MsgInfo(OemToAnsi(STR0055))         //"E Obrigatorio o Preechimento de todos Numeros das Contas"
               Return(.f.)
          Case Empty(aCols[XX][nPosValor]) .OR. aCols[XX][nPosValor]=0
               MsgInfo(OemToAnsi(STR0056))         //"E Obrigatorio o Preechimento de Todos os Valores dos Cheques")
               Return(.f.)
          Case Empty(aCols[XX][nPosRG])
               MsgInfo(OemToAnsi(STR0057)+Alltrim(RetTitle("A1_RG"))) //"E Obrigatorio o Preenvhimento do campo "
               Return(.f.) 
          Case Empty(aCols[XX][nPosTEL])
               MsgInfo(OemToAnsi(STR0058))         //"E Obrigatorio o Preenvhimento do campo Telefone"
               Return(.f.)
          Case Empty(aCols[XX][nPosTerc])
               MsgInfo(OemToAnsi(STR0092))
               Return(.f.)
       Endcase
    ENDIF
Next xx

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica cheques repetidos                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NumCheque:=alltrim(aCols[N][nPosCheque])
For xx =  1 to Len(aCols)  
    If !Acols[xx][len(aHeader)+1]    // Nao entra Deletado
       If alltrim(aCols[xx][nPosCheque]) == NumCheque .AND. N # xx
          MsgInfo(OemToAnsi(STR0059))  //"Existe numeracao de Cheque em Duplicidade")
          Return(.f.)  
       Endif
   Endif
Next xx       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a Somatoria dos Cheques                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For xx =  1 to Len(aCols)  
    If !Acols[xx][len(aHeader)+1]    // Nao entra Deletado
       /*
       If lValid .AND. (XX == n)
          If M->EF_VALOR > 0  
    	       nValor:=nValor + M->EF_VALOR
          Endif
       Else
          nValor:=nValor + aCols[xx,nPosValor]
       EndIf 
       */
       nValor:=nValor + aCols[xx,nPosValor]
    Endif
Next xx       

nResta2:= nCheque - nValor 
oResta2:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna caso ocorra um erro                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nResta2 # 0
   MsgInfo(OemToAnsi(STR0049)+chr(13)+;
           OemToAnsi(STR0050)+"                     "+Transform(nCheque,PesqPict("SE1","E1_VALOR",16,nMoedaPict))+chr(13)+;  //"@E 9,999,999,999.99"
           OemToAnsi(STR0051)+"  "+Transform(nResta2 ,PesqPict("SE1","E1_VALOR",16,nMoedaPict)))  //"@E 9,999,999,999.99"
   Return(.F.)
EndIF

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Adminis   º Autor ³                    º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica as Administradoras de Cartao de Credito/Debito.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ADMINIS(cAdmin,cList)

Local cCartCredito  := alltrim(OemToAnsi(STR0068))
Local cCartDebito   := alltrim(OemToAnsi(STR0069))
   
cAdmin:=alltrim(cAdmin)+SPACE(LEN(SAE->AE_COD)-LEN(cAdmin))

DbSelectArea("SAE")
DbSetOrder(1)
MsSeek(xfilial("SAE")+cAdmin)

Do case 
   case Alltrim(cAdmin) == "" 
        Return (.T.)
   case !("CD"$ALLTRIM(SAE->AE_tipo)) .AND.  !("CC"$ALLTRIM(SAE->AE_tipo))
        MsgAlert(OemToAnsi(STR0076)) //"Administradora nao e de Cartao de Credito e nem de Cartao de Debito") 
        Return (.F.)
   Case ALLTRIM(clist) = cCartCredito .AND. SAE->ae_tipo = "CD"        // Cartao de Credito
  		  MsgAlert(OemToAnsi(STR0077)) //"Esta Administradora e de Cartao de Debito")
        cAdmin:=""
        Return(.F.)   
   Case ALLTRIM(clist) = cCartDebito .AND. SAE->ae_tipo = "CC"
  		  MsgAlert(OemToAnsi(STR0078)) //"Esta Administradora e de Cartao de Credito")
        cAdmin:=""
        Return(.F.)
EndCase

Return (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ DadosCH  º Autor ³ almeida            º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta a Tela para inclusao dos Varios Cheques Retorna Acolsº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DadosCH(nCheque,cTel,dDtCheque)    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local lFecha 		:= .F.
//Verifica se cliente eh Contribuinte, que emite Credito Fiscal
Local lCreditoFis := IIf(Type("lCredFisc")=="L",lCredFisc,(SA1->A1_TIPO$"1|4"))
Local nLIn        := 0
Local nPosCheque  := 0 
Local nPosBanco   := 0                        
Local nPosAgencia := 0                       
Local nPosConta   := 0                        
Local nPosValor   := 0 
Local nPosRg      := 0
Local nPosTel     := 0
Local nPos        := 0
Local nMoedaPict  := Iif(Type("nMoedaCor")=="N",nMoedaCor,1)
Local aGetClone   := {}
Local xx          := 0
Local cLabelDoc   := IIf(lCreditoFis,AllTrim(RetTitle("A1_CGC")),AllTrim(RetTitle("A1_RG")))
Local nPosDtChe   := 0 //retorna a posicao da data de vencimento do cheque
Local nX

Private nOpc      := 2
Private nResta2   := nCheque
Private aCheTer   := {}
Private aHeader   := {}
Private aCols     := {}
Private nOpc      := 1      // 1 - Visualizar  2 - Alterar
Private aRotina   := {{,,0,4}}
Private oGet,oBotton2,oBotton1,oResta2
Private lret      := .F.
Private aDadosCheq:= {}
Private cTelefone := "" 
Private cReg      := ""
Private oTelefone
Private oRg
Private oDlgTel   
Private cTelefone := SA1->A1_TEL+SPACE(15-LEN(SA1->A1_TEL))
Private cRg       := SA1->A1_RG+SPACE(15-LEN(SA1->A1_RG))

If alltrim(cTel)#""
   cTelefone  := cTel+SPACE(15-LEN(cTel))
   cRg		  := space(15) 
Endif

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek("EF_BANCO")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
MsSeek("EF_AGENCIA")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
MsSeek("EF_CONTA")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
MsSeek("EF_NUM")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
MsSeek("EF_VALOR")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"ValLine3(@nCheque,@Acols,@nResta2,@aHeader,.T.)",X3_USADO,X3_TIPO,X3_ARQUIVO})
MsSeek("EF_RG")
If cPaisLoc == "SAL"
   AADD(aHeader,{cLabelDoc,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
Else
   AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
EndIf   
MsSeek("EF_TEL")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})
AADD(aHeader,{"Terceiros","TERCEIRO","@!",1,0,,,"C",})

nPos:=LEN(aHeader) 
// STR0080 "Favor Preencher o Campo Terceiros com <S> ou <N>."
aHeader[nPos][6]:="IIF(M->TERCEIRO$'S/N',.T.,(MSGINFO('"+OemToAnsi(STR0080)+"'),.F.))"

MsSeek("EF_VENCTO")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"IIF(Empty(M->"+ALLTRIM(X3_CAMPO)+"),(MSGINFO('"+OemToAnsi(STR0079)+"'),.F.),.T.)" ,X3_USADO,X3_TIPO,X3_ARQUIVO})

nPos:=LEN(aHeader) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso seja chamado o KEXA172, permite digitar a data do³
//³Cheque                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader[nPos][6]:="IIF(FunName()=='KEXA172',.T.,(MSGINFO('"+OemToAnsi(STR0103)+"'),.F.))"
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Insere o Primeiro elemento do aCols                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCheque := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_NUM"    }) 
nPosBanco  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_BANCO"  })                        
nPosAgencia:= aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_AGENCIA"})                        
nPosConta  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_CONTA"  })                        
nPosValor  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_VALOR"  })                        
nPosRG     := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_RG"     }) 
nPosTEL    := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_TEL"    })                       
nPosTerc   := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "TERCEIRO"  })                       
nPosDtChe  := aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "EF_VENCTO" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 19,34 BOLD   //Largura x Altura
DEFINE FONT oFntFecha1 NAME "TIMES NEW ROMAN" SIZE 7,16
DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD
DEFINE FONT oFntFecha3 NAME "Ms Sans Serif" BOLD
DEFINE FONT oFntFecha4 NAME "Mono As" SIZE 6,10
DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD

If (Empty( cTelefone ) .OR. Empty( cRg )) 
   // Dados do Cliente
   DEFINE MSDIALOG oDlgTel FROM	69,140 TO 243,313 TITLE OemToAnsi(STR0082) PIXEL;
          OF oDlgRapid
		
	   	DEFINE FONT oFont NAME "TIMES NEW ROMAN" SIZE 6,16 BOLD
   		// &Telefone/Rg
        
        If cPaisLoc == "SAL"
           @   5,  6 TO 70, 77 LABEL OemToAnsi(STR0083)+cLabelDoc OF oDlgTel PIXEL        
        Else
           @   5,  6 TO 70, 77 LABEL OemToAnsi(STR0083)+Alltrim(RetTitle("A1_RG")) OF oDlgTel PIXEL
        EndIf   
        //@   5,  6 TO 70, 77 LABEL OemToAnsi(STR0083) OF oDlgTel PIXEL
      
         @ 17, 15 say OemToAnsi(STR0084) SIZE 24,16 OF oDlgTel PIXEL
	   	@ 27, 15 MSGET oTelefone VAR cTelefone SIZE 54, 10 OF oDlgTel PIXEL;
	   	PICTURE "@R 99999999999999"
        
        If cPaisLoc == "SAL"
           @ 43, 15 Say cLabelDoc OF oDlgTel PIXEL        
        Else
           @ 43, 15 say Alltrim(RetTitle("A1_RG")) OF oDlgTel PIXEL
        EndIf   
        //@ 43, 15 say OemToAnsi(STR0085) SIZE 24,16 OF oDlgTel PIXEL
	   	@ 53, 15 MSGET oRg		 VAR cRG 		SIZE 54, 10 OF oDlgTel PIXEL;
	   	PICTURE IIf(cPaisLoc == "BRA","999999999999999",PesqPict("SEF","EF_RG"))		//Alterado para considerar a picture do 
	   																											//SX3 para paises diferentes do Brasil
	 	
	   	//50,8 CHECKBOX oCheckTe VAR lCheckTe PROMPT OEMTOANSI(STR0047) SIZE 66,8	OF oDlgtel FONT oFont PIXEL
		
	   	DEFINE SBUTTON FROM 74, 30 TYPE 1 ENABLE OF oDlgTel;
	   	ACTION (oDlgTel:End()) PIXEL
		
    ACTIVATE MSDIALOG oDlgTel CENTERED

Endif   

If lUsaCmc7
   aDadosCheq:=LerCheques(aDadosCheq)
Endif

If !lUsaCmc7 .OR. len(aDadosCheq) = 0   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Monta o Acols                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   AADD(aCols,Array(Len(aHeader)+1))
   nLin                         := Len(aCols)
   aCols[nLin,nPosCheque]      := space(10)         
   aCols[nLin,nPosBanco]       := space(10)         
   aCols[nLin,nPosAgencia]     := space(10)         
   aCols[nLin,nPosConta]       := space(10)         
   aCols[nLin,nPosValor]       := nCheque  
   aCols[nLin,nPosRG]          := cRg
   aCols[nLin,nPosTEL]         := cTelefone
   aCols[nLin,nPosTerc]        := "N"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a funcao eh chamada pelo KEXA172³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If FunName() == "KEXA172"	   
   		aCols[nLin,nPosDtChe]	:= dDtCheque  
   Else
        aCols[nLin,nPosDtChe]	:= dDataBase
   EndIf		
   
   aCols[nLin,Len(aHeader)+1]	:= .F.
else
   AADD(aCols,Array(Len(aHeader)+1))
   nLin      := Len(aCols)
   aCols[nLin,nPosCheque]      := aDadosCheq[1][2]         
   aCols[nLin,nPosBanco]       := aDadosCheq[1][1]         
   aCols[nLin,nPosAgencia]     := aDadosCheq[1][3]         
   aCols[nLin,nPosConta]       := aDadosCheq[1][4]         
   aCols[nLin,nPosValor]       := 0
   aCols[nLin,nPosRG]          := cRg
   aCols[nLin,nPosTEL]         := cTelefone
   aCols[nLin,nPosTerc]        := "N"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a funcao eh chamada pelo KEXA172³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
   If FunName() == "KEXA172"	   
   		aCols[nLin,nPosDtChe]	:= dDtCheque  
   Else
        aCols[nLin,nPosDtChe]	:= dDataBase
   EndIf		
   
   aCols[nLin,Len(aHeader)+1] := .F.
Endif

//"Dado(s) do(s) Cheque(s)
DEFINE MSDIALOG odlgsin FROM 163,132 to 344,696 TITLE OemtoAnsi(STR0086) PIXEL 

      // Tela do oGert
      @ 163,132 to 344,696 LABEL OemToAnsi(STR0047)  OF odlgsin   PIXEL
      @ 75,20   Say OemToAnsi(STR0048)  Size 70,8 FONT oFntFecha1 OF odlgsin  PIXEL                     //"Resto do Cheque : "           Size 50,8

      oGet:=MsGetDados():New(5,6,69,274,nOpc,;
                               "ValLine3(@nCheque,@Acols,@nResta2,@aHeader)",;
                               "ValTudo2(@nCheque,@Acols,@nResta2,@aHeader,@lret)",;
                               "",.t.,,)  
                               
      oGet:oBrowse:bLostFocus :={ || ValTudo2(@nCheque,@Acols,@nResta2,@aHeader,@lret) }
      oGet:oBrowse:bDelete    :={ || aCols[n,Len(aCols[n])]:=!aCols[n,Len(aCols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
      oGet:oBrowse:bEditCol   :={ || oGet:LinhaOk()}
      

      @ 75,90   MSGET oResta2   VAR nResta2 Size 70,10 FONT oFntFecha1 OF odlgsin;
                 Picture PesqPict("SE1","E1_VALOR",16,nMoedaPict) PIXEL;  //"@E 9,999,999,999.99" 
                 when .f.  
       

      If lUsaCmc7
          DEFINE SBUTTON FROM 73,165  oButton3 TYPE 4 ENABLE OF odlgsin ;
             Action (aDadosCheq:=LerCheques(@aDadosCheq),;
                     IIf(len(aDadosCheq) # 0,;
                     AddCheques(@aDadosCheq,@Acols,@cReg,@cTelefone,@oGet,;
                                  @nPosCheque,@nPosBanco,@nPosAgencia,@nPosConta,;
                                  @nPosValor,@nPosRG,@nPosTEL,@nPosTerc,@nPosDtChe),))
      Endif       
             
      DEFINE SBUTTON FROM 73,207  oButton1 TYPE 1 ENABLE OF odlgsin ;
             Action (lRet := .T.,;
                     IIf(ValTudo2(@nCheque,@Acols,@nResta2,@aHeader,.T.),;
                     (lFecha := .T.,odlgsin:End()),lRet := .F.)) PIXEL
//                     IIf(ValTudo2(@nCheque,@Acols,@nResta2,@aHeader,.T.),;
//                     IIf(nResta2 = 0,odlgsin:End(),MsgInfo(OemToAnsi(STR0094))),;
//		             )) PIXEL

      DEFINE SBUTTON FROM 73,249  oButton2 TYPE 2 ENABLE OF odlgsin ;
             Action (lRet := .F.,lFecha := .T.,odlgsin:END())

ACTIVATE MSDIALOG odlgsin CENTERED VALID lFecha

// Objetivo nao passar Get's Deletados
if lret
   aGetClone:={}
   For nX = 1 to len(acols)

       If !aCols[nX][Len(aHeader)+1] .AND. aCols[nX][nPosValor]>0 // Nao entra Deletados nem zerados
          aadd(aGetClone,{"","","","",0,"","","","",.F.})  
          nLIN:=len(aGetClone)
          aGetClone[nLin,1]   := aCols[nX][1]         
          aGetClone[nLin,2]   := aCols[nX][2]         
          aGetClone[nLin,3]   := aCols[nX][3]         
          aGetClone[nLin,4]   := aCols[nX][4]         
          aGetClone[nLin,5]   := aCols[nX][5]
          aGetClone[nLin,6]   := aCols[nX][6]
          aGetClone[nLin,7]   := aCols[nX][7]
          aGetClone[nLin,8]   := aCols[nX][8]
          aGetClone[nLin,9]   := aCols[nX][9]
          //aGetClone[nLin,9]   := aCols[nX][9]   Nao e necessario pois ja e tudo .T.
       Endif
    Next nX           
    aCols:=Aclone(aGetClone)
Else
    aCols:={}
Endif

Return (aCols)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AddCheques³ Autor ³                       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ler com Cmc7 Dados do Cheque.   							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Loja220													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AddCheques(aDadosCheq,Acols,cReg,cTelefone,oGet,nPosCheque,;
                         nPosBanco,nPosAgencia,nPosConta,nPosValor,nPosRG,;
                         nPosTEL,nPosTerc,nPosDtChe,lValid)
                         
Local lRet     := .T.    
Local nLin     := Len(aCols)
Local nI

DEFAULT lValid := .F.

For nI= 1 to nLin
    If lValid .AND. (i == n)
       if M->EF_NUM      = aDadosCheq[1][2] .AND.;          
          M->EF_BANCO    = aDadosCheq[1][1] .AND.;        
          M->EF_AGENCIA  = aDadosCheq[1][3] .AND.;        
          M->EF_CONTA    = aDadosCheq[1][4] .AND.;       
          aCols[N,len(aHeader)+1]  
          MsgInfo(OemToAnsi(STR0087)) // Cheque Ja Digitado
          lRet:=.F. 
          Exit
       Endif
    else
       if aCols[nI,nPosCheque]   = aDadosCheq[1][2] .AND.;          
          aCols[nI,nPosBanco]    = aDadosCheq[1][1] .AND.;        
          aCols[nI,nPosAgencia]  = aDadosCheq[1][3] .AND.;        
          aCols[nI,nPosConta]    = aDadosCheq[1][4] .AND.;       
          !aCols[N,len(aHeader)+1]  
          MsgInfo(OemToAnsi(STR0087))  //Cheque Ja Digitado
          lRet:=.F.
          Exit
      Endif
    Endif
Next nI

If lRet    
   AADD(aCols,Array(Len(aHeader)+1))
   nLin      := Len(aCols)
   aCols[nLin,nPosCheque]      := aDadosCheq[1][2]         
   aCols[nLin,nPosBanco]       := aDadosCheq[1][1]         
   aCols[nLin,nPosAgencia]     := aDadosCheq[1][3]         
   aCols[nLin,nPosConta]       := aDadosCheq[1][4]         
   aCols[nLin,nPosValor]       := 0
   aCols[nLin,nPosRG]          := cRg
   aCols[nLin,nPosTEL]         := cTelefone
   aCols[nLin,nPosTerc]        := "N"
   aCols[nLin,nPosDtChe]       := dDataBase
   aCols[nLin,Len(aHeader)+1] := .F.
Endif

oGet:oBrowse:Refresh()            

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LerCheques³ Autor ³                       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ler com Cmc7 Dados do Cheque.   							  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Loja220													  			     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LerCheques(aDadosCheq)

Local aCheques     := {}                  
Local lRet         := .T.
Private cBcoche    := CriaVar("EF_BANCO")
Private cNumche    := CriaVar("EF_NUM")
Private cAgeche    := CriaVar("EF_AGENCIA")
Private cCtache    := CriaVar("EF_CONTA")
Private nParc      := 1
Private aCmc7      := {}


aDadosCheq:={}

While .t.
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Chama a funcao para ler o Cmc7 ³
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 aCmc7 := LjLeCmc7(nParc)
	 If Len(aCmc7) > 0
			
	  	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿Alltrim(
		 //³ Verifica se o cheque j  foi digitado ou gravado ³
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 cBcoChe := aCmc7[1]
		 cNumChe := aCmc7[2]
		 cAgeChe := aCmc7[3]
		 cCtaChe := aCmc7[4]
		 
		 DbSelectArea("SEF")
		 DbSetOrder(1)
		 If MsSeek(xFilial()+cBcoChe+cAgeChe+cCtaChe+cNumChe)
		    MsgAlert(OemToAnsi(STR0095))
			 Loop
		 EndIf
		 	
		 //Aadd( aDadosCheq, {.T.,aCmc7[1],aCmc7[2],aCmc7[3],aCmc7[4],;
		 //cRg, cTelefone, .F. } )

		 Aadd( aDadosCheq, {aCmc7[1],aCmc7[2],aCmc7[3],aCmc7[4]})
       Exit
  	  Else

	    // Erro ao tentar ler o cheque , Tentar novamente ou cancelar e informar manualmente?
		 // Aten‡„o
		 lRet := MsgYesNo(OemToAnsi(STR0088))
		 If lRet
			 Loop
		 Else 
		    aDadosCheq:={}
			 Exit
		EndIf
	EndIf
End

Return(aDadosCheq)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Calcua o Valor  p/ Telca de Atalho       ³ Data ³ 01/08/00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Reca2Acols(cTipo,aCols,nSinal,oDlgFecha,nValorBase,nDesclog,oDlgRapid,cOrcamen,cCliente,cLojaCli)

Local nVrAcumTot:=0
Local nVrSoma   :=0
Local i         :=0
Local I

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A forma solicitada na tecla de Atalho e  zerada                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For I:=1 TO LEN(ACOLS) 
    IF cTipo$Acols[i,1]   
       Acols[i,2]:=0
    Endif   
    IF cTipo = "CC/CD"
       IF "CC"$Acols[i,1] .OR. "CD"$Acols[i,1]
          Acols[i,2]:=0
       Endif   
    Endif
Next I

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acumula os totais digitados menos  a diferenca que ira para tela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For I:=1 TO LEN(ACOLS)
    nVrAcumTot = nVrAcumTot + Acols[i,2]
Next I

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche o Acols com o Valor                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVrSoma:= nSinal - nVrAcumTot

For I:=1 TO LEN(ACOLS) 
    IF cTipo$Acols[i,1]
       Acols[i,2]:=nVrSoma
       exit
    Endif   
    IF cTipo = "CC/CD"
       IF "CC"$Acols[i,1] .OR. "CD"$Acols[i,1]
          Acols[i,2]:=Acols[i,2]:=nVrSoma
          Exit
       Endif   
    Endif
Next I

ATUALIZ3(@nSinal,@Acols,@nResta,@oTroco,@nTroco) // logo apos esta rotina sera fechado.

Return(.t.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Limpa o Acols                            ³ Data ³ 01/08/00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LimpaAcols(nSinal,Acols,nResta,oTroco,nTroco)

Local i

For i = 1 to len(Acols)  
    Acols[i,2]:=0
Next    
//ATUALIZ3(@nSinal,@Acols,@nResta,@oTroco,@nTroco) // logo apos esta rotina sera fechado.
//oGet:oBrowse:Refresh() 

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FormPag  º Autor ³ Almeida            º Data ³  20/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Forma de Pagamento atraves do KEXF420 visando atender     º±±
±±º          ³ Varias Moedas                                              º±±
±±ºRetorna   ³ aParcelas                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FormPag2()

Local   nAntSinal   := nSinal
Private aParcelas   := {}
Private nValorBase  := nSinal
Private nPosDot     := 0
Private nNccUsada   := 0
Private aNccItens	  := {}
Private nDesconto   := 0
Private nTotalDesc  := 0
Private nTotalPerD  := 0
Private nTroco      := 0
Private nJuros	     := 0
Private nEntrada    :=  0
Private lDinheiro   := .F.
Private lVoltouCh   := .F.
Private nDinheiro   := 0
Private nOutros	  := 0
Private nConvenio   := 0
Private nCartao	  := 0
Private nFinanciado := 0
Private nVales	     := 0
Private nValorDebi  := 0
Private nDescAlm    := 0
Private cConfCli	  := SuperGetMV("MV_CONFCLI")
Private cTabPad
Private nTaxaMoeda  := 1
If (cConfCli == "S")
	cTabPad:= IIf(empty(SA1->A1_TABELA),SuperGetMV("MV_TABPAD"),SA1->A1_TABELA)
Else
	cTabPad:= IIf(SuperGetMV("MV_TABPAD") $ "1ş2ş3ş4ş5ş6ş7ş8ş9",SuperGetMV("MV_TABPAD"),"1")
EndIf
Private nOrdProd	  := 0
Private nOrdQtd	  := 0
Private nTotalAcrs  := 0
Private OdlGRapid
Private aItensVenda := {}
Private nPosQuant   := 2
Private lDescCond   := .F.
Private nMoedaDupl  := 1
Private nMoedaCor   := 1
Private nCheques    := 0
If cPaisLoc <> "BRA"			//Chile e Mexico
	Private aImpVarSF2 := {}, aImpVarSD2 := {0,0,0,0,0,{}}
	Private aHeaderSL2 := { "L2_BASIMP1", "L2_VALIMP1", "L2_BASIMP2", "L2_VALIMP2",;
	"L2_BASIMP3", "L2_VALIMP3", "L2_BASIMP4", "L2_VALIMP4",;
	"L2_BASIMP5", "L2_VALIMP5" }
	Private aColsSL2 := Array(99,10)
	Private aImpCusto := {}, aImpVarDup := {}
	Private nValTotIV := 0, nValBaseIV := 0, nTotBaseImp := 0, nItemIV := 0
EndIf
Private lValTot := .F.
Private lVendaRapida := .T.
Private npValISS	:= 0					// Variavel que ira armazenar o valor do ISS

Aadd( aItensVenda, { 1, 1, "", 0, 0, 0, 0, 0, 0, "", 0, "", 0, 0, 0, "", "", 0, 0, 0, 0, "", "", "", "", "", "", "", 0, 0 })

aParcelas := KEXF420()

nSinal    := nAntSinal

Return(aParcelas)
                      


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA020B º Autor ³  Almeida           º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera tela onde o usuario escolhe se deseja gerar ncc       º±±
±±º          ³ ou efetuar sangria.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorna   ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Kodak                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Static Function Canc_Sinal()

Local oDlgl,oCheckTr
Local nCheckTr       := 0
Local lRetTela       := .F.
Local lRet           := .F.

DEFINE MSDIALOG oDlg1 FROM 39,85 TO 310,390 TITLE OemToAnsi("Estorno do Sinal na Captacao") PIXEL OF oMainWnd 	

@ 010,7  	SAY OemToAnsi("O Cliente possui neste envelope um  sinal o  qual") SIZE 88, 10 OF oDlg1 PIXEL FONT oFntFecha5
@ 017,7  	SAY OemToAnsi("pode ser transformado em NCC (Nota de Credito  ao") SIZE 88, 10 OF oDlg1 PIXEL FONT oFntFecha5
@ 024,7  	SAY OemToAnsi("ao Consumidor) ou caso seja devolvido ao  cliente") SIZE 88, 10 OF oDlg1 PIXEL FONT oFntFecha5
@ 031,7  	SAY OemToAnsi("sera efetuado uma sangria no caixa.              ") SIZE 88, 10 OF oDlg1 PIXEL FONT oFntFecha5

@ 038,7  	SAY OemToAnsi("Valor do Sinal ")				SIZE 88, 10 OF oDlg1 PIXEL FONT oFntFecha5
@ 038,77 	SAY Transform(nSinal,"@E 999,999,999.99")	SIZE 68, 10 OF oDlg1 PIXEL FONT oFntFecha5

@ 063,7  	SAY OemToAnsi("Qual Tipo de Operacao sera Efetuada para o Sinal?")			SIZE 168, 10 	OF oDlg1 PIXEL

@ 70, 45  RADIO oCheckTr VAR nCheckTr ITEMS OemtoAnsi("Gerar Nota de Credito ao Consumidor"),;
                                             OemtoAnsi("Efetuar uma Sangria do Caixa       ")	SIZE 65,10 OF oDlg1 PIXEL

DEFINE SBUTTON FROM 110,77  TYPE 1 	ENABLE OF oDlg1	ACTION (lRet:= .T., oDlg1:End())
DEFINE SBUTTON FROM 110,117 TYPE 2 	ENABLE OF oDlg1	ACTION (lRet:= .F., oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED Valid lRetTela


If lRet 
   // KNccParc(nCheckTr)
Endif

Return

*/
