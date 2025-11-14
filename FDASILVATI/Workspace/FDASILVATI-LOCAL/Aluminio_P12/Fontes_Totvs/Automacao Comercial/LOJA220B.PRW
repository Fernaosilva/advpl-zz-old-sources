#INCLUDE "LOJA220B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"

#DEFINE _PICTURE		13

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220ExclU³ Autor ³ Vendas Clientes        ³ Data ³ 17.02.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exclui o ultimo item.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SigaLoja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220ExclUlt(oVlrTot,nVlrTot,nItem,nAltura,nPassos,oDlgRapid,nValorUnit,nValorTot)
Local oDlgExclui
Local oLbx
Local oChk
Local oGet
Local cVar
Local nOpcao      := 1
Local lRet        := .F.
Local nGet        := If(Len(aItensVenda)>0,aItensVenda[Len(aItensVenda)][nPosItem],0)
Local nVlrExcl    := 0.00
Local nItemExcl   := 0
Local nConta      := 0 			//Telesp Celular
Local lEnd		  := .F.
Local lLj220Pex   :=(ExistBlock("LJ220PEX"))
Local lLjECF02    := ExistBlock("LJECF02")
Local lLj220Can   := ExistBlock("LJ220CAN")
Local nPos
Local nICMSSol    := 0    

If Len(aItensVenda) == 0
   Help(" ",1,"LOJA220B01")  	//"Não existem itens registrados para se efetuar a exclusão"
   Return(.F.)
EndIf

If lLj220Pex
	If !ExecBlock("Lj220Pex",.F.,.F.)
		Return .F.
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa a permissão do usuário para excluir itens  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LjProfile(7)
	MsgStop( STR0065 )		// "Usuário sem permissão para fazer o cancelamento de itens."
    Return .F.	
Endif

If lFiscal .AND. (Len(aItensVenda) < 2 .AND. Len(aContas) == 0) .AND. cPaisLoc == "BRA" // Telesp Celular
	MsgStop(STR0050)
	// "Para cancelamento de itens,ha necessidade de no minimo 2 itens impressos"
	Return .T.
Endif

ActivDesact(.F.)

// Excluir Item
DEFINE MSDIALOG oDlgExclui FROM	41,153 TO 264,560 TITLE STR0001 PIXEL OF oDlgRapid

// Visualiza‡„o de Itens
@ 4, 6 SAY STR0002 SIZE 53, 7 OF oDlgExclui PIXEL
@ 14,6 LISTBOX oLbx VAR cVar ITEMS aItensTela SIZE 113, 96 OF oDlgExclui PIXEL

// Exclus„o de Itens
@ 10, 125 TO 43, 190 LABEL STR0003 OF oDlgExclui  PIXEL
//&Ultimo / &Outros
@ 19, 134 RADIO oChk VAR nOpcao ITEMS STR0004,STR0005 SIZE 47, 10 OF oDlgExclui PIXEL ON CHANGE if(nOpcao=2,oGet:Enable(),oGet:Disable())

// &N£mero do Item
@ 47, 125 TO 70, 190 LABEL STR0006 OF oDlgExclui  PIXEL
@ 56, 140 MsGet oGet VAR nGet SIZE 25,8 OF oDlgExclui Valid (nGet > 0 .AND. nGet <= nItem .AND. VerifExcl(nGet,lEnd)) PICTURE "999" PIXEL
oGet:Disable()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 95,130 oButton2 TYPE 1 ENABLE OF oDlgExclui ;
ACTION (lRet := .T.,oDlgExclui:End()) PIXEL

DEFINE SBUTTON FROM 95,162 oButton3 TYPE 2 ENABLE OF oDlgExclui ;
ACTION (lRet := .F.,oDlgExclui:End()) PIXEL


ACTIVATE MSDIALOG oDlgExclui CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso tenha confirmado a exclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	
	If ExistBlock("LJ220EX2")
		If !ExecBlock("Lj220EX2",.F.,.F.,{nGet})
			Return .F.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica qual o item eh para excluir  					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcao == 1
		nItemExcl := Len(aItensVenda)
	Else
		If ( nPos := ASCAN( aItensVenda, { |x| x[1] == nGet } ) ) > 0
			nItemExcl := nPos
		EndIf
	Endif
	If nGet > aItensVenda[Len(aItensVenda)][1]
		MsgStop(STR0056)	// 'Deve ser informado um número de item existente.'
	Else
		If lFiscal
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz o cancelamento do item 							      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lLjECF02
				iRet := IFCancItem( nHdlECF,;
				StrZero(aItensVenda[nItemExcl][1],3,0),;	// numero do item
				aItensVenda[nItemExcl][3],;	// codigo do produto
				aItensVenda[nItemExcl][5],;	// descricao
				Str(aItensVenda[nItemExcl][2],14,3),;	// quantidade
				Str(aItensVenda[nItemExcl][8],14,2),;	// vlr unitario
				Str(aItensVenda[nItemExcl][6],14,2),;	// vlr desconto
				aItensVenda[nItemExcl][22] )
				If L010AskImp(.F.,iRet)
					Return (.F.)
				EndIf
			Else
				ExecBlock("LJECF02",.F.,.F.)
			EndIf
			
		EndIf
	Endif

	// Posiciona o arquivo de produtos para o retorno correto da função LJICMSSol.	
	SB1->(DBSetOrder(1))
	SB1->(DbSeek(xFilial("SB1") + aItensVenda[nItemExcl,03]))
	
	nICMSSol   := LJICMSSol(aItensVenda[nItemExcl,04],aItensVenda[nItemExcl,02],aItensVenda[nItemExcl,08])[02]
	nVlrExcl   := aItensVenda[nItemExcl][nPosVlrTot]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Diminui do valor total o solidario de saida quando na TES indicar que o³
	//³solidario esta agregado ao total da NF (F4_INCSOL = "S")               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTot	   -= ( aItensVenda[nItemExcl][nPosVlrTot] + If(SF4->F4_INCSOL=="S",nICMSSol,0) )
	nacRetICMS -= nICMSSol

	//-- Diminui o valor de abatimento do ISS.
	If LJ220AbISS()
		npValISS -= LJ220VlISS(nItemExcl)
	EndIf

	Aadd( aItensTela, STR0007 + StrZero(aItensVenda[nItemExcl][1],3) +;
	                  TransForm(nVlrExcl,PesqPict("SL2","L2_VLRITEM") ))
	
	If nModulo == 72
		KEXF390(aItensVenda[nItemExcl][nPosItem],aItensVenda[nItemExcl][nPosProd])
	EndIf
	
	If lLj220Can
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Passa como parametro o Numero do item (Numerico) e o³
		//³Codigo do Produto (Caracter).                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ExecBlock("LJ220Can", .F., .F., {aItensVenda[nItemExcl][nPosItem],aItensVenda[nItemExcl][nPosProd]})
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui o item da array                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Adel( aItensVenda, nItemExcl )
	Asize( aItensVenda, (Len(aItensVenda) - 1))
	
	If cPaisLoc <> "BRA" .AND. Len(aItensVenda) > 0
		//Exclui item do aCols
		Adel( aCols , nItemExcl )
		Asize( aCols , (Len(aCols) - 1))                        		
		//Exclui item do aImps                                          
		Adel( aImps , nItemExcl )
		Asize( aImps , (Len(aImps) - 1))                        		
	    If Len(aItensVenda) > 0
		   nValorUnit 	:= aItensVenda[Len(aItensVenda),nPosVlrUni]
		   nValorTot    := aItensVenda[Len(aItensVenda),nPosVlrTot]
		EndIf   
	EndIf
EndIf

If lRet
	oListFita:SetItems( aItensTela )
	oListFita:GoBottom()
	oListFita:Refresh()
	oVlrTot:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Func„o para movimentar o ListBox dos itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MoveList( @nPassos, @nAltura )
	//Telesp Celular
	If len(aContas) > 0
		For nConta:=1 to Len(aContas)
			If aContas[nConta,2] == nGet
				aDel(aContas,nConta)
				Asize( aContas, (Len(aContas) - 1))
			Endif
		Next nConta
	Endif
EndIf

ActivDesact(.T.)

lEnd:= .T.

If lRet
	lDescItem := .F.
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220Vende³ Autor ³ Vendas Clientes       ³ Data ³ 17.02.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama o Cadastro de Vendedores .                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SigaLoja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Lj220Vendedor(oDlgRapid,lTeclouF12)
Local lRet      := .F.
Local oDlgVende
Local oVendTmp
Local cVendTmp  := CriaVar("A3_COD")
Local oLbx
Local oChk
Local oGet
Local cVar
Local nOpcao    := 1
Local nGet      := Len(aItensExc) + 1
Local lEnd      := .F.
Local nItem     := 0

If ! lvendedor
	Return (.F.)
Endif

lTeclouF12 := .T.

If Empty(SUPERGETMV("MV_VENDPAD"))
	cVendTmp := cVendLoja
Else
	cVendTmp := SUPERGETMV("MV_VENDPAD")
EndIf

ActivDesact(.F.)

// Excluir Item
DEFINE MSDIALOG oDlgVende FROM 41,153 TO 264,560 TITLE STR0008 PIXEL OF oDlgRapid

// Visualiza‡„o de Itens
@ 4, 6 SAY STR0002 SIZE 53, 7 OF oDlgVende PIXEL
@ 14,6 LISTBOX oLbx VAR cVar ITEMS aItensTela SIZE 113, 96 OF oDlgVende PIXEL

// Vendedores
@ 10, 125 TO 43, 190 LABEL STR0008 OF oDlgVende	PIXEL

//&Proximo/ &Outros
@ 19, 134 RADIO oChk VAR nOpcao ITEMS STR0048,STR0005 SIZE 47, 10 OF oDlgVende PIXEL ON CHANGE if(nOpcao=2,oGet:Enable(),oGet:Disable())

// Numero do Item
@ 47, 125 TO 68, 190 LABEL STR0006 OF oDlgVende	PIXEL
@ 56, 140 MsGet oGet VAR nGet SIZE 25,8 OF oDlgVende Valid (nGet > 0 .AND. nGet <= Len(aItensExc) .AND. VerifExcl(nGet,lEnd)) PICTURE "999" PIXEL
oGet:Disable()

// Digite o Vendedor
@ 70, 125 TO 92, 190 LABEL STR0009 OF oDlgVende	PIXEL
@ 78, 140 MsGet oVendTmp VAR cVendTmp SIZE 25,10  OF oDlgVende F3 "SA3" PICTURE PesqPict("SL2","L2_VEND");
PIXEL VALID lj010Vend(cVendTmp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 95,130 oButton2 TYPE 1 ENABLE OF oDlgVende ;
ACTION (lRet := .T.,oDlgVende:End()) PIXEL

DEFINE SBUTTON FROM 95,162 oButton3 TYPE 2 ENABLE OF oDlgVende ;
ACTION (lRet := .F.,oDlgVende:End()) PIXEL


ACTIVATE MSDIALOG oDlgVende CENTERED

ActivDesact(.T.)

If lRet
	If (nGet <= Len(aItensExc))
		nItem:= aItensExc[Ascan(aItensExc,{|aVal| aVal[1] == nGet})][2]
		aItensVenda[nItem][23] := cVendTmp
		nGet := aScan(aItensTela,Str(nGet,3)) + 1
		aItensTela[nGet] := Subs(aItensTela[nGet],1,31)+cVendTmp
		oListFita:SetItems( aItensTela )
		oListFita:GoBottom()
		oListFita:Refresh()
	EndIf
	cVendLoja := cVendTmp
EndIf

lEnd:= .T.
lTeclouF12 := .F.

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220VerIc³ Autor ³ Vendas Clientes       ³ Data ³ 09/09/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJA220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj220VerIcm( nEl )
Local nPerRet   := 0	  // Percentual de retorno
Local cEstCli
Local cInscrCli
Local aAlias    := GetArea()

nEl := if( nEl == NIL, 0 ,nEl )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cliente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DBSetOrder(1)
DbSeek(xFilial("SA1") + cCliente + cLojacli)

cEstCli	 := SA1->A1_EST
cInscrCli := SA1->A1_INSCR
If nEl > 0 .AND. nEl <= len(aItensVenda)
	SB1->(DbSeek(xFilial("SB1") + aItensVenda[nEl][nPosProd]))
	SB0->(DbSeek(xFilial("SB0") + aItensVenda[nEl][nPosProd]))
	DbSelectArea( "SF4" )
	DbSeek( xFilial("SF4") + aItensVenda[nEl][nPosTes])
EndIf

RestArea( aAlias )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso Calcule Icms  Chama a Fun‡„o do FISXFUN.PRX para retornar ³
//³ a Aliquota correta para c lculo do Icms                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF cPaisLoc=="BRA" .AND. SF4->F4_ICM == "S"
	nPerRet := AliqIcms("N","S",SA1->A1_TIPO,"I")
EndIf

Return(nPerRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MsgLojaRun³ Autor ³ Vendas Clientes       ³ Data ³ 04/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa uma rotina mostrando mensagem na tela, simulando    ³±±
±±³          ³um msgrun. Porem mais estavel porque usa DIALOG             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Automacao Comercial                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsgLojaRun( cCaption, cTitle, bAction )
Local oDlg								// Tela
Local nWidth		:= 0				// Tamanho da tela	

DEFAULT cCaption	:= STR0010			// Por favor, aguarde...
DEFAULT cTitle		:= ""				// Inicializa para garantir integridade
DEFAULT bAction		:= {|| Inkey(1)}   // Inicializa para garantir integridade no bStart

If Empty(cTitle)
	DEFINE DIALOG oDlg FROM 0,0 TO 3, Len( cCaption ) + 4 STYLE nOr( DS_MODALFRAME, WS_POPUP )
Else
	DEFINE DIALOG oDlg FROM 0,0 TO 4, Max( Len( cCaption ), Len( cTitle ) ) + 4 TITLE cTitle STYLE DS_MODALFRAME
Endif

oDlg:bStart := { || Eval( bAction, oDlg ), SysRefresh(), oDlg:End()  } 
oDlg:cMsg	:= cCaption

nWidth := oDlg:nRight - oDlg:nLeft

ACTIVATE DIALOG oDlg CENTER ON PAINT (oDlg:Say( 1, 0, xPadC( oDlg:cMsg, nWidth ) ) )
	
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ActiveDesa³ Autor ³ Vendas Clientes       ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Desativa ou ativa todas as teclas F5 a F12 temporariamente  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExL1 - Ativar .T. ou Desativar .F.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ActivDesact(lAtiva)

If lAtiva
	lTabela    := .T.  // F4
	lFinaliza  := .T.  // F5
	lDescItem  := .T.  // F6
	lEditaList := .T.  // F7
	lQuant     := .T.  // F8
	lExclui    := .T.  // F9
	lCliente   := .T.  // F11
	lVendedor  := .T.  // F12
Else
	lTabela    := .F.  // F4
	lFinaliza  := .F.  // F5
	lDescItem  := .F.  // F6
	lEditaList := .F.  // F7
	
	If (nOrdProd < nOrdQtd)
		lQuant := .F.   // F8
	Else
		lQuant := .T.
	EndIf
	
	lExclui	  := .F.  // F9
	lCliente   := .F.  // F11
	lVendedor  := .F.  // F12
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220GetCh³ Autor ³ Vendas Clientes       ³ Data ³ 25/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita os dados do Cheque.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220GetCh(oDlgRapid,cOrcam,aCheques)
Local oDlgTel
Local lCheckTe  :=.F.
Local nVlrCheq  := aCheques[1][2]
Local dDtVenc   := aCheques[1][1]
Local nParc     := 1
Local cBanco    := Space(4)
Local cAgencia  := Space(4)
Local cConta    := Space(10)
Local cCheque   := Space(7)
Local cComp     := Space(3)
Local cRg       := Space(15)
Local cTelefone	:= Space(10)
Local lCheckCh 	:= .F.
Local nI        := 1
Local nVezes    := Len(aCheques)
Local aArea     := GetArea()
Local lLeuCmc7 	:= .F.
Local lRet      := .F.  // Verifica se o Usuario voltou para as formas de pgto.
Local lVolta    := .F.  // Verica se precionou o botao para voltar // &Confirma / &Avan‡ar >
Local cCapBut2 	:= If(nParc == nVezes,STR0011,STR0012)
Local aCmc7     := {}
Local lPrimeiro	:= .T.
// Utiliza a Razao Social (M0_NOMECOM) como Nome do Favorecido, se estiver em branco utiliza o nome fantasia (M0_NOME)
Local cFavorec  := If(Empty(SM0->M0_NOMECOM),SM0->M0_NOME,SM0->M0_NOMECOM)
Local cCidade   := if(Empty(Substr(SM0->M0_CIDCOB,1,15)),"Sao Paulo",Substr(SM0->M0_CIDCOB,1,15))
Local nValor    := 0
Local dEmissao  := dDataBase
Local nCMC7CHQ 	:= if(!lUsaCmc7,1,SUPERGETMV("MV_CMC7CHQ"))
Local cObs      := ''
Local cVerso    := ''
Local cLabelDoc := ""
Local xRetChq			// Variavel que recebe o retorno do ponto de entrada LJIMPCHQ

Static aDadosCheq := {}
Static cUltOrcam  := ""

If Empty(cUltOrcam) .OR. cUltOrcam <> cOrcam
	aDadosCheq := {}
	cUltOrcam  := cOrcam
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cliente para buscar o Telefone e o RG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DBSetOrder(1)
If DbSeek( xFilial("SA1") + cCliente + cLojaCli )
	cTelefone := SA1->A1_TEL
	cRg       := SA1->A1_RG
Endif

If lUsaCmc7
	aDadosCheq := {}
	For nParc := 1 to Len(aCheques)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao para ler o Cmc7 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmc7 := LjLeCmc7(nParc)
		If Len(aCmc7) > 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o cheque j  foi digitado ou gravado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aDadosCheq ) > 0
				If !VerChDig(aCmc7[1],aCmc7[3],aCmc7[4],aCmc7[2],aDadosCheq,nParc)
					nParc --
					Loop
				EndIf
			EndIf
			
			Aadd( aDadosCheq, {.T.,aCmc7[1],aCmc7[2],aCmc7[3],aCmc7[4],;
			cRg, cTelefone, .F. ,aCmc7[5] } )
			
			lLeuCmc7 := .T.
			lRet		:= .T.
			If nCMC7CHQ == 2
				nValor	 := aParcelas[nParc][2]
				if(lUsaCH,LjImpCheque( aCmc7[1], aCmc7[3], aCmc7[4], aCmc7[2], @nValor, @cFavorec,;
				@cCidade, @dEmissao, @cObs, @cVerso ),.T.)
			EndIF
		Else
			// Erro ao tentar ler o cheque , Tentar novamente ou cancelar e informar manualmente?
			// Aten‡„o
			lRet := MsgYesNo(STR0013, STR0014)
			If lRet
				nParc --
				Loop
			Else
				lLeuCmc7 := .F.
				lRet		:= .F.
				If nCMC7CHQ == 1
					Exit
				EndIF
			EndIf
		EndIf
		If nCMC7CHQ == 2
			Do While !lVolta
				If ExistBlock("LJ020CHQ")
					aDadosCheq := AClone(Execblock("LJ020CHQ",.F.,.F.,aDadosCheq))
				Else
					Lj220DCheq(	@oDlgRapid	, @nVlrCheq		, @dDtVenc		, @nParc	,;
								@nVezes		, @cBanco		, @cAgencia		, @cConta	,;
								@cCheque	, @cRg			, @cTelefone	, @lCheckTe	,;
								@lVolta		, @cCapBut2		, @lPrimeiro	, @lRet		,;
								@aDadosCheq	, @lCheckCh		, @aCheques		, nCMC7CHQ	,;
								@cComp)
				EndIf
				If lVolta == .F.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se os campos obrigatorios foram digitados ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If VerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
							lRet		:= .T.
							Aadd( aDadosCheq, { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
							cTelefone,.F. })
							nValor	 := aParcelas[nParc][2]
							if(lUsaCH,LjImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec,;
							@cCidade, @dEmissao, @cObs, @cVerso ),.T.)
							lVolta := .T.
						EndIf
					Endif
				EndIf
			End
		Endif
		lVolta := .F.
	Next nParc
	
	If (Empty( cTelefone ) .OR. Empty( cRg )) .AND. lLeuCmc7
		// Dados do Cliente
		DEFINE MSDIALOG oDlgTel FROM	69,140 TO 243,313 TITLE STR0015 PIXEL;
		STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgRapid
		
		DEFINE FONT oFont NAME "TIMES NEW ROMAN" SIZE 6,16 BOLD
		// &Telefone/Rg
		If cPaisLoc == "BRA"		
		   @	5,  6 TO 60, 77 LABEL STR0016 OF oDlgTel	PIXEL
		Else    
		   cLabelDoc  := STR0069+AllTrim(RetTitle("A1_RG"))  //"&Telefone/"	   	
		   @	5,  6 TO 60, 77 LABEL cLabelDoc OF oDlgTel	PIXEL		
		EndIf   		   
		@ 17, 15 MSGET oTelefone VAR cTelefone SIZE 54, 10 OF oDlgTel PIXEL;
		PICTURE PesqPict("SA1","A1_TEL",15)
		@ 33, 15 MSGET oRg		 VAR cRG 		SIZE 54, 10 OF oDlgTel PIXEL;
		PICTURE PesqPict("SA1","A1_RG",15)
		
		@ 50,8 CHECKBOX oCheckTe VAR lCheckTe PROMPT STR0047 SIZE 66,8	OF oDlgtel FONT oFont PIXEL
		
		DEFINE SBUTTON FROM 64, 30 TYPE 1 ENABLE OF oDlgTel;
		ACTION (oDlgTel:End()) PIXEL
		
		ACTIVATE MSDIALOG oDlgTel CENTERED
		For nI := 1 to Len(aDadosCheq)
			aDadosCheq[nI][6] := cRg
			aDadosCheq[nI][7] := cTelefone
			aDadosCheq[nI][8] := lCheckTe
		Next nI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Solicita a digita‡Æo manual do cheque caso o operador nao utilize ³
//³ o leitor Cmc7 ou se ocorreu algum error na leitura.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lLeuCmc7 .AND. nCMC7CHQ == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Permitir a utilizacao de leitores de CMC7 conectados diretamente no teclado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If ExistBlock("LJCMC7TC")
    	aCMC7 := Execblock("LJCMC7TC", .T., .T.)
		aAdd( aDadosCheq, {.T.,aCmc7[1],aCmc7[2],aCmc7[3],aCmc7[4], cRg, cTelefone, .F. ,aCmc7[5] } )
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se mudou a condicao zera array ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aDadosCheq ) <> nVezes
		aDadosCheq := {}
		cBanco	   := Space(4)
		cAgencia   := Space(4)
		cConta	   := Space(10)
		cCheque	   := Space(7)
		cRG        := If( Empty(cRG)      , Space(15), cRG       )
		cTelefone  := If( Empty(cTelefone), Space(10), cTelefone )
		cComp 	   := Space(3)
		lCheckTe   := .F.
		For nParc := 1 to nVezes
			Aadd( aDadosCheq , { lRet,cBanco, cCheque, cAgencia, cConta,;
			cRg, cTelefone, lCheckTe ,cComp} )
		Next nParc
		nParc := 1
	Else
		cBanco	  := aDadosCheq[nParc,2]
		cCheque	  := aDadosCheq[nParc,3]
		cAgencia  := aDadosCheq[nParc,4]
		cConta	  := aDadosCheq[nParc,5]
		cRG		  := aDadosCheq[nParc,6]
		cTelefone := aDadosCheq[nParc,7]
		lCheckTe  := aDadosCheq[nParc,8]
		cComp 	  := aDadosCheq[nParc,9]
	EndIf

	If ExistBlock("LJ020CHQ")
		aDadosCheq := AClone(Execblock("LJ020CHQ",.F.,.F.,aDadosCheq))
	Else
		Lj220DCheq(	@oDlgRapid	, @nVlrCheq	, @dDtVenc		, @nParc	,;
					@nVezes		, @cBanco	, @cAgencia		, @cConta	,;
					@cCheque	, @cRg		, @cTelefone	, @lCheckTe	,;
					@lVolta		, @cCapBut2	, @lPrimeiro	, @lRet		,;
					@aDadosCheq	, @lCheckCh	, @aCheques		, nCMC7CHQ	,;
					@cComp)
	EndIf
EndIf

If lRet
	aDadosCheq[1][1] := .T.  // Tudo OK com os dados do cheque.
	
	// Pode ser utilizado para impressao de cheque e/ou consulta ao Serasa
	LJDadosCh( cBanco,cAgencia,cConta,cCheque )
	If ExistBlock("LJIMPCHQ")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envia os dados do cheque para o ponto de entrada e recebe ³
		//³os dados novamente.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xRetChq := ExecBlock("LJIMPCHQ",.F.,.F.,{aDadosCheq})
		
		If Valtype(xRetChq) == "A"
			aDadosCheq := AClone(xRetChq)
		Endif		
	Endif	
EndIf

RestArea( aArea )

Return aDadosCheq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NextCheq  ³ Autor ³ Vendas Clientes       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Avan‡a ou retrocede um Cheque.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NextCheq(oCheckCh,nParc,lVolta,cBanco,cCheque,cAgencia,;
cConta,cRG,cTelefone,aDadosCheq,cCapBut2,lCheckCh,nVezes,oParc,oBanco,;
oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,oButton2,lRet,lPrimeiro,;
lCheckTe,oCheckTe,cComp,oVlrCheq,nVlrCheq,oDtVenc,dDtVenc,nMoedaParc,aCheques)
Local nI
Local lConfirma := .F.
Local cDadoAtu  := ""
Local cDadoProx := ""
Local nParProx  := 0

If lVolta
	If nParc == 1
		lPrimeiro := .T.
	Else
		lPrimeiro := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda os dados atuais ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
	cTelefone,lCheckTe ,cComp}
	
	If nParc > 1
		nParc --
		cBanco	:= aDadosCheq[nParc,2]
		cCheque	:= aDadosCheq[nParc,3]
		cAgencia := aDadosCheq[nParc,4]
		cConta	:= aDadosCheq[nParc,5]
		cRG		:= aDadosCheq[nParc,6]
		cTelefone:= aDadosCheq[nParc,7]
		lCheckTe := aDadosCheq[nParc,8]
		cComp := aDadosCheq[nParc,9]
		nVlrCheq   := aCheques[nParc,2]
		dDtVenc    := aCheques[nParc,1]
		nMoedaParc := aParcelas[nParc,11]
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso confirme todos os dados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCheckCh
		For nI := 1 to Len(aDadosCheq)
			aDadosCheq[nI] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
			cTelefone,lCheckTe ,cComp}
			cCheque := Soma1( cCheque ,Len(cCheque) )
		Next nI
		lConfirma := .T.
		lPrimeiro := .T.
		lRet		 := .T. // Operacao Ok
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados da parcela atual ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDadoAtu  := cBanco + cCheque + cAgencia + cConta + cRg + cTelefone
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pr¢xima parcela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nParProx := nParc + 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se est  na £ltima parcela. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nParProx > Len( aDadosCheq )
			nParProx := Len( aDadosCheq )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados da pr¢xima parcela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDadoProx := aDadosCheq[nParProx,2] + aDadosCheq[nParProx,3] +;
		aDadosCheq[nParProx,4] + aDadosCheq[nParProx,5] +;
		aDadosCheq[nParProx,6] + aDadosCheq[nParProx,7]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atribui ao Array os dados atuais ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
		cTelefone,lCheckTe ,cComp}
		
		If Empty(cDadoProx)
			aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
			cTelefone,lCheckTe,cComp }
			cCheque := Soma1( cCheque, Len(cCheque) )
		Else
			cBanco	:= aDadosCheq[nParProx,2]
			cCheque	:= aDadosCheq[nParProx,3]
			cAgencia := aDadosCheq[nParProx,4]
			cConta	:= aDadosCheq[nParProx,5]
			cRG		:= aDadosCheq[nParProx,6]
			cTelefone:= aDadosCheq[nParProx,7]
			lCheckTe := aDadosCheq[nParProx,8]
			cComp := aDadosCheq[nParProx,9]
		EndIf
		nVlrCheq   := aCheques[nParProx,2]
		dDtVenc    := aCheques[nParProx,1]
		nMoedaParc := aParcelas[nParProx,11]
	EndIf
	nParc ++
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Muda o caption dependendo da parcela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParc == nVezes
	cCapBut2   := STR0029					// &Confirma
	oButton2:cTitle := cCapBut2
Else
	cCapBut2   := STR0030 	// "&Avan‡ar >"
	oButton2:cTitle := cCapBut2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso clicar no botao na ultima parcela, confirma... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParc > nVezes
	lRet		 := .T.
	lConfirma := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Refresh dos dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oParc:Refresh()
oBanco:Refresh()
oAgencia:Refresh()
oConta:Refresh()
oCheque:Refresh()
oRg:Refresh()
oTelefone:Refresh()
oButton1:Refresh()
oButton2:Refresh()
oCheckTe:Refresh()
oVlrCheq:Refresh()
oDtVenc:Refresh()

Return lConfirma

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VerChDig  ³ Autor ³ Vendas Clientes       ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o cheque ja esta cadastrado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerChDig                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
Local cCheqCad := ""
Local nI       := 1
Local lRet     := .T.
Local aArea    := GetArea()
Local cCheqSEF := cBanco + cAgencia + cConta + cCheque
Local cCheqDig := Alltrim(cBanco) + Alltrim(cAgencia) + Alltrim(cConta) +;
				  Alltrim(cCheque)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa se o cheque ja existe. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SEF")
DBSetOrder(1)
If DbSeek( xFilial("SEF") + cCheqSEF )
	Tone(3000,1)
	// Este cheque j  se encontra no Sistema, verifique e informe novamente.
	// Aten‡Æo
	MsgStop(STR0031,STR0014)
	lRet := .F.
Else
	For nI := 1 to Len(aDadosCheq)
		cCheqCad := Alltrim(aDadosCheq[nI][2]) + Alltrim(aDadosCheq[nI][4]) +;
		Alltrim(aDadosCheq[nI][5]) + Alltrim(aDadosCheq[nI][3])
		If cCheqDig == cCheqCad .AND. nParc <> nI
			Tone(3000,1)
			// Este cheque j  foi informado nesta venda, verifique e informe novamente.
			// Aten‡„o
			MsgStop(STR0032,STR0014)
			lRet := .F.
			Exit
		EndIf
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄ Array aDadosCheq ÄÄÄÄÄÄÄÄ¿
//³ aDadosCheq[nI][2]  // Banco     ³
//³ aDadosCheq[nI][3]  // Cheque    ³
//³ aDadosCheq[nI][4]  // Agencia   ³
//³ aDadosCheq[nI][5]  // cConta    ³
//³ aDadosCheq[nI][6]  // cRg       ³
//³ aDadosCheq[nI][7]  // cTelefone ³
//³ aDadosCheq[nI][9]  // cComp     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Area anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ChoicAdm  ³ Autor ³ Vendas Clientes       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita a escolha da Administradora da forma de pagto.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpC1 - Forma de pagamento. Ex: CC                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChoicAdm( aAdm, cAdm, oComboAdm, cComboAdm, oCheckPag )
Local lRet  := .F.
Local aArea := GetArea()

DbSelectArea("SAE")
DBSetOrder(1)
DbSeek( xfilial("SAE") )

aAdm := {}
While !Eof() .AND. xFilial("SAE") == SAE->AE_FILIAL
	If SAE->AE_TIPO == cAdm
		Aadd( aAdm, SAE->AE_COD + " - " + SAE->AE_DESC )
	EndIf
	dbSkip()
End

If Len(aAdm) > 0
	lRet := .T.
	oComboAdm:SetITems( aAdm )
	oComboAdm:Enable()
	cComboAdm := aAdm[1]
Else
	aAdm := {}
	oComboAdm:SetITems( aAdm )
	oComboAdm:Disable()
	cComboAdm := ""
EndIf
If IsMoney(cAdm)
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
±±³Fun‡„o    ³ VerifExcl³ Autor ³ Vendas Clientes       ³ Data ³ 05/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se ja exclui o item.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerifExcl( nItem )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VerifExcl(nGet,lEnd)
Local nI, lAchou := .F.

//Se quem chamou a fun‡Æo foi a saida da tela ou o release, retorna True
//pois nÆo ‚ para validar o item
If (lEnd == Nil)
	lEnd:= .F.
Else
	If lEnd
		Return .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Outro item ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len( aItensVenda )
	If aItensVenda[nI][nPosItem] == nGet
		lAchou := .T.
		Exit
	EndIf
Next nI

If !lAchou
	Tone(3000,1)
	// Item informado j  foi Cancelado! / Aten‡„o
	MsgStop(STR0034,STR0014)
EndIf

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GetTroco ³ Autor ³ Vendas Clientes       ³ Data ³ 05/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita a digita‡Æo do troco por parte do operador        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExN1 - GetTroco()                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Se Confirmar   -> ExpN1 - Valor do troco                   ³±±
±±³          ³ Caso Contr rio -> ExpL1 - .F. Volta para a janela anterior ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetTroco(oDlgRapid,lDinheiro)
Local nValor := 0.00
Local nPagar := 0.00
Local lRet := .F.
Local nVlrPag := 0
Local oFonte
Local oDlgTroco
Local oButton2
Local oButton1
Local oPago
Local oSay
Local oSay_2
Local uRet

If cPaisLoc <> "BRA" .AND. Type("nDinMoedaCor") == "N"
   nDinheiro  := nDinMoedaCor 
EndIf

//Verifico se ‚ dinheiro ou vale
If lDinheiro
	nPagar:= nDinheiro
Else
	nPagar:= nVales
EndIf

If lUsaDisplay                   
	DisplayEnv(StatDisplay(), "1C"  + Upper( STR0070 ) )         //"Confira o valor pago e"	
	DisplayEnv(StatDisplay(), "2C"  + Upper( STR0071 ) )  //"PRESSIONE <ENTER>  P/ FECHAR A VENDA"	
EndIf  

// Troco ao Consumidor
DEFINE MSDIALOG oDlgTroco FROM  47,130 TO 300,400 TITLE STR0035 PIXEL OF oDlgRapid

DEFINE FONT oFonte	NAME "TIMES NEW ROMAN" SIZE 12.5,20 Bold

// Valor pago pelo cliente
// @ 6, 04 BITMAP RESOURCE "TROCO" OF oDlgTroco PIXEL SIZE 32,32 ADJUST When .F. NOBORDER

@ 05, 04 TO 31,130 LABEL STR0036 OF oDlgTroco	PIXEL //"Valor pago pelo cliente"
@ 13, 07 MSGET oPago VAR nVlrPag PICTURE PesqPict("SL1","L1_VLRTOT") SIZE 120,14 FONT oFonte PIXEL;
OF oDlgTroco  VALID LjAtuTroco(@nVlrPag,;
@nValor,oSay,lDinheiro)

// Valor a Pagar
@ 43, 04 TO 69,130 LABEL STR0037 OF oDlgTroco PIXEL
@ 52, 07 SAY oSay_2 PROMPT nPagar PICTURE PesqPict("SL1","L1_VLRTOT") PIXEL OF oDlgTroco SIZE 120,14;
COLOR CLR_HBLUE FONT oFonte RIGHT

// Troco ao Consumidor
@ 81, 04 TO 107,130 LABEL STR0038 OF oDlgTroco PIXEL
@ 90, 07 SAY oSay PROMPT nValor PICTURE PesqPict("SL1","L1_VLRTOT")PIXEL OF oDlgTroco SIZE 120,14;
COLOR CLR_HRED FONT oFonte RIGHT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 112, 65 oButton2 TYPE 1 ENABLE OF oDlgTroco ;
ACTION (lRet := .T.,oDlgTroco:End()) PIXEL

DEFINE SBUTTON FROM 112, 101 oButton1 TYPE 2 ENABLE OF oDlgTroco ;
ACTION (lRet := .F.,oDlgTroco:End()) PIXEL

ACTIVATE MSDIALOG oDlgTroco CENTERED

if nValor >= 0 .AND. lRet
	If ExistBlock("LJGetTrc")
		nValor := ExecBlock("LJGetTrc",.F.,.F.,{nValor,lDinheiro})
	EndIf
	lRet := LjEnvSup(nValor,nDinheiro)
	If nVlrPag > 0
		nPago := nVlrPag					// Carrega a Var nPago com o valor pago
	Else
		nPago := 0							// Carrega a Var nPago com o valor pago
	EndIf
	uRet := nValor
Else
	uRet := .F.
EndIf

Return uRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Nota ³ Autor ³ Vendas Clientes       ³ Data ³ 18.02.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Achoice para numero e serie da nota fiscal                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220Nota(cMvSerie,lImpCupFis,lEntrou,nQtdNotas,aNotas,lCriaSerie,nRegSX5,;
nItensVenda,nMaxItens,lTicket,cDocSerie)

Local aSerNf	:= {}
Local lTudo 	:= .T.
Local nContErr := 0
Local cVarQ 	:= "  "
Local nOpcA 	:= 0
Local oDlgLojaNota
Local oQual
Local lRet		:= .T.
Local aRecnos	:= {}
Local ni
Local nQualnAt  := 0
Local oTimer
Local nTimeout	:=	SUPERGETMV("MV_NOTAOUT")
Local nTamSerie := 0
Local lTimeOut	:=	.F.
Local lLimMax   := .F.
Local lQtdeNotas:= ValType(nItensVenda)=="N"
Local cTipoDoc  := ""
Local cSerAtu   := ""
Local lSeqEspecie := SUPERGETMV("MV_SEQESPE",,.F.)
Local cFilSx5		:= If(FindFunction("LjFilSX5"),LjFilSX5(),xFilial("SX5"))  // Retorna Filial SX5

DEFAULT lCriaSerie  := .F.
DEFAULT lTicket     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for impr. fiscal utiliza o parametro MV_FISNOTA para verificar se per- ³
//³ gunta ou nao se imprime Cupom Fiscal									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal .AND. !lEntrou
	lImpCupFis := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e' front loja e se o SigaSrv " NAO " esta ativo                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA" .OR. !lSeqEspecie 
	If Empty(cMvSerie)
		While .T.
			DbSelectArea("SX5")
			If DbSeek( cFilSx5 + "01" )
				lTudo := .T.
				While cFilial+"01" == X5_FILIAL+X5_TABELA
					If !MSRLock() .OR. SubStr(X5Descri(),1,1) = "*"
						lTudo := .F.
						Exit
					Endif
					Aadd(aRecnos,Recno())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso seja Nota fiscal n„o exibe a s‚rie CP ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (nCheck == 1 .OR. nCheck ==4) .AND. Alltrim(SX5->X5_TABELA) == "01" .AND. Alltrim(SX5->X5_CHAVE) == "CP"
						dbSkip()
						Loop
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso seja Nota fiscal n„o exibe a s‚rie CP ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (nCheck == 3 .OR. nCheck == 4) .AND. Alltrim(SX5->X5_TABELA) == "01" .AND. Alltrim(SX5->X5_CHAVE) == "CP"
						aSerNF := {}
						Aadd(aSerNF,{Padr(X5_CHAVE,TamSx3("L1_SERIE")[1]),Trim(X5_DESCRI)})
						Exit
					EndIf
					Aadd(aSerNF,{Padr(X5_CHAVE,TamSx3("L1_SERIE")[1]),Trim(X5_DESCRI)})
					dbSkip()
				End
			Else
				lRet := .F.
			EndIf
			If lRet
				If !lTudo
					nContErr ++
					If nContErr > 10
						Help(" ",1,"NOTAPRESA")
						nCOntErr := 0
						lRet := .F.
					EndIf
					Inkey(1)
					MsUnLock()
					Loop
				EndIf
			EndIf
			Exit
		End
		
		If lRet
			
			// Modificado para validar a saida da janela com ESC
			lRet := .F.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Trata s‚rie e numero da nota fiscal  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// S‚rie/NF
			If cPaisLoc == "BRA"
				
				DEFINE MSDIALOG oDlgLojaNota TITLE STR0039 From 10,30 To 19.7,68;
				OF GetwndDefault()
				
				DEFINE SBUTTON FROM 51,78 TYPE 1 ACTION (lRet := .T.,nOpca := 1,nQualnAt:=oQual:nAt,;
				if(LjValNota(aSerNf[oQual:nAt,1],aSerNf[oQual:nAt,2]),;
					oDlgLojaNota:End(),nOpca:=0)) ENABLE OF oDlgLojaNota
					
					DEFINE SBUTTON FROM 51,107 TYPE 2 ACTION (lRet := .F.,nQualnAt:=oQual:nAt,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
					
					// S‚rie / N£mero
					@ .5,.80 LISTBOX oQual VAR cVarQ Fields HEADER STR0040,;
					STR0041   SIZE 130,42	  ON DBLCLICK (aSerNF:=ljSX5Troca(oQual:nAt,@aSerNF),;
					oQual:Refresh()) NOSCROLL
					oQual:SetArray(aSerNF)
					oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
					
				ACTIVATE MSDIALOG oDlgLojaNota CENTERED
				cSerie	:= aSerNf[nQualnAT,1]
				cNumNota := aSerNf[nQualnAT,2]        
				cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("F2_DOC")[1] )				
			Else
				DEFINE MSDIALOG oDlgLojaNota TITLE STR0062 From 10,30 To 17,58; // Numeracao N.Fiscal
				STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLojaNota
					
					DEFINE TIMER oTimer INTERVAL nTimeOut*1000 ACTION (lTimeOut:=.T.,oTimer:End(),oDlgLojaNota:End())  OF oDlgLojaNota
					@ 1, 2 TO 30, 105 OF oDlgLojaNota PIXEL
					@ 9, 5 SAY STR0040 SIZE 22, 7 OF oDlgLojaNota PIXEL //N.Fiscal
					@ 8, 25 MSGET cSerie  PICTURE "!!!" ;
					VALID   If(lTimeout,.T.,Lj220VlSer())    F3 "01";
					SIZE 15, 10 OF oDlgLojaNota PIXEL
					
					@ 8, 55 MSGET oNFClie VAR cNumNota	 PICTURE PesqPict("SF2","F2_DOC");
					VALID Lj220Zera()   SIZE 47, 10 OF oDlgLojaNota PIXEL
					
					DEFINE SBUTTON FROM 31,40 TYPE 1 ACTION If(Lj220NFisca().AND.LjValNota(cSerie,cNumNota),;
					(lRet := .T.,nOpca := 1,oDlgLojaNota:End()),nOpca:=0);
					ENABLE OF oDlgLojaNota
					
					DEFINE SBUTTON FROM 31,72 TYPE 2 ACTION (lRet := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
					
				ACTIVATE TIMER oTimer
				ACTIVATE MSDIALOG oDlgLojaNota CENTERED
			EndIf    
			
			If lRet .AND. nModulo == 72
				lRet := KEXF410()
			EndIf
			
			If lRet .AND. ExistBlock("LJ220SNF")
			   lRet := ExecBlock("LJ220SNF",.F.,.F.)
			EndIf
		EndIf
	Else
		DbSelectArea("SX5")
		If !DbSeek(xFilial( "SX5") + "01" + cMVSerie )
		   HELP(" ",1,"ERROSERIE")
		   lRet := .F.
		EndIf
		If lRet
		   While !MsRLock(Recno())
			  InKey(1)
			  nContErr++
			  If nContErr > 10
			     Help(" ",1,"NOTAPRESA")
				 nCOntErr := 0
				 lRet := .F.
				 Exit
			  EndIf
		   End
		EndIf
		If lRet
		   cNumNota := Substr(X5Descri(),1,TamSx3("L1_DOC")[1])
		   cSerie   := cMvSerie
		   lRet     := LjValNota(cSerie,cNumNota)
		ENDIF
	EndIf
//Controle da numeracao por especie de documento. Cada tipo de documento(NF, NCC, NDC, etc.)
//tera uma numeracao independente mesmo que utilizem a mesma serie	
Else
	If Empty(cMvSerie)
		While .T.
			DbSelectArea("SX5")
			If DbSeek( xFilial("SX5")+"AC"+"NF " )
				lTudo := .T.
				While cFilial+"AC" == X5_FILIAL+X5_TABELA
				
				    If Substr(X5_CHAVE,1,3) <> "NF "
				       DbSkip()
				       Loop
				    EndIf
					If !MSRLock()
						lTudo := .F.
						Exit
					EndIf
					Aadd(aRecnos,Recno())
					Aadd(aSerNF,{Padr(X5_CHAVE,TamSx3("L1_SERIE")[1]),Trim(X5Descri())})
					dbSkip()
				End
			Else
				lRet := .F.
			EndIf
			If lRet
				If !lTudo
					nContErr ++
					If nContErr > 10
						Help(" ",1,"NOTAPRESA")
						nContErr := 0
						lRet := .F.
					EndIf
					Inkey(1)
					MsUnLock()
					Loop
				EndIf
			EndIf
			Exit
		End
		
		If lRet			
			// Modificado para validar a saida da janela com ESC
			lRet := .F.			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Trata s‚rie e numero da nota fiscal  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// S‚rie/NF
			DEFINE MSDIALOG oDlgLojaNota TITLE STR0062 From 10,30 To 17,58; // Numeracao N.Fiscal
			STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLojaNota
					
			DEFINE TIMER oTimer INTERVAL nTimeOut*1000 ACTION (lTimeOut:=.T.,oTimer:End(),oDlgLojaNota:End())  OF oDlgLojaNota
			@ 1, 2 TO 30, 105 OF oDlgLojaNota PIXEL
			@ 9, 5 SAY STR0040 SIZE 22, 7 OF oDlgLojaNota PIXEL //N.Fiscal
			@ 8, 25 MSGET cSerie  PICTURE "!!!" ;
			VALID   If(lTimeout,.T.,Lj220VlSer(lSeqEspecie))    F3 "CHA";
			SIZE 15, 10 OF oDlgLojaNota PIXEL
					
			@ 8, 55 MSGET oNFClie VAR cNumNota	 PICTURE PesqPict("SF2","F2_DOC");
			VALID Lj220Zera()   SIZE 47, 10 OF oDlgLojaNota PIXEL
					
			DEFINE SBUTTON FROM 31,40 TYPE 1 ACTION If(Lj220NFisca().AND.LjValNota(cSerie,cNumNota),;
			(lRet := .T.,nOpca := 1,cDocSerie := "NF "+ cSerie,oDlgLojaNota:End()),nOpca:=0);
			ENABLE OF oDlgLojaNota
					
			DEFINE SBUTTON FROM 31,72 TYPE 2 ACTION (lRet := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
					
			ACTIVATE TIMER oTimer
			ACTIVATE MSDIALOG oDlgLojaNota CENTERED
			
			If lRet .AND. ExistBlock("LJ220SNF")
			   lRet := ExecBlock("LJ220SNF",.F.,.F.)
			EndIf
		EndIf
	Else
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se o tamanho da serie for menor ou igual a 3, assume-se que nao foi  ³
	   //³ gravado o tipo do documento(NF ,NFO, NFR, etc).Assumir NF como padrao³		
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	   cDocSerie  := cMVSerie
	   nTamSerie  := TamSX3("L1_SERIE")[1]
	   If Len(cDocSerie) <= nTamSerie
	      cDocSerie  := "NF " + Padr(cMVSerie,nTamSerie)   
	   Else
	      //Se o tipo do documento estiver gravado na variavel, deve considerar apenas a serie 	      
	      cMVSerie   := Substr(cMVSerie,nTamSerie+1,nTamSerie)       
	   EndIf	
	   DbSelectArea("SX5")
	   If !DbSeek(xFilial("SX5")+"AC"+cDocSerie)
	      HELP(" ",1,"ERROSERIE")
		  lRet := .F.
	   EndIf
	   If lRet
	      While !MsRLock(Recno())
		     InKey(1)
			 nContErr++
			 If nContErr > 10
			    Help(" ",1,"NOTAPRESA")
				nContErr := 0
				lRet := .F.
				Exit
	         EndIf
		  End
	   EndIf
	   If lRet
	      cNumNota := Substr(X5Descri(),1,TamSx3("L1_DOC")[1])
		  cSerie   := cMvSerie
		  lRet     := LjValNota(cSerie,cNumNota)
	   EndIf
	EndIf			
EndIf
//Caso o numero maximo de itens seja determinado pelo parametro MV_SER+<serie>
//calcular novamente a quantidade de notas a serem emitidas apos a selecao da serie
//do documento
If cPaisLoc <> "BRA" .AND. lRet .AND. lQtdeNotas
   nMaxItens := LjGetMaxIt(cSerie) 
   If nItensVenda > nMaxItens
	  nQtdNotas := Int(nItensVenda/nMaxItens) + If(Mod(nItensVenda,nMaxItens)>0,1,0)
   Else
      nQtdNotas := 1
   Endif					   
   //A impressao de ticket nao tem limitacao de itens - Loc. Guatemala	   
   If lTicket 
      nMaxItens := 999
	  nQtdNotas := 1  	      
   EndIf      
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna numero da nota fiscal para o arquivo de Tabelas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := 1
While nX <= nQtdNotas
	aAdd(aNotas,{cSerie,cNumNota})
	If nX < nQtdNotas
		cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("L1_DOC")[1] )
	Endif
	nX ++
End

If lRet
	DbSelectArea("SX5")
	If !lSeqEspecie
	   DbSeek( cFilSx5 + "01" + cSerie )
	Else 
	   DbSeek( xFilial("SX5") + "AC" + cDocSerie )	
	EndIf   
	If Found()
		If Val(X5Descri()) <= Val(cNumNota)
		    If cPaisLoc == "SAL"
		       //Verifica se atingiu numeracao maxima
		       lLimMax  := cNumNota == Repl("9",TamSx3("L1_DOC")[1])
		       nRegSX5  := Recno()
		    EndIf				
			RecLock("SX5",.F.)
            SX5->X5_DESCRI := PadR( StrZero(Val(cNumNota)+1,Len(cNumNota)) , TamSx3("L1_DOC")[1] )
			SX5->X5_DESCSPA:= PadR( StrZero(Val(cNumNota)+1,Len(cNumNota)) , TamSX3("L1_DOC")[1] )
			SX5->X5_DESCENG:= PadR( StrZero(Val(cNumNota)+1,Len(cNumNota)) , TamSX3("L1_DOC")[1] )
			If __TTSInUse
				MsUnlock()
			Else
				MsUnLock()
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf
EndIf

//Liberando registros locados
For ni := 1 to Len(aRecnos)
	dbGoto(aRecnos[ni])
	If __TTSInUse
		MsUnlock()
	Else
		MsUnLock()
	EndIf
Next

If cPaisLoc == "SAL" .AND. lLimMax
   //Tipo do documento: 0=Credito Fiscal;1=Fatura;2=Nota de Remissao		      
   DbGoto(nRegSX5)
   cTipoDoc   := Substr(SX5->X5_CHAVE,1,1)		      
   cSerAtu    := Substr(SX5->X5_CHAVE,2,2)		      		      
   lCriaSerie := LjCriaSerie(cSerAtu,cTipoDoc)	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RetTributo³ Autor ³ Vendas Clientes       ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula os tributos dos produtos.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := RetTributo()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExA1 - Array com 3 (Trˆs) dimensäes                        ³±±
±±³          ³ 1 - Valor do Icms total                                    ³±±
±±³          ³ 2 - Valor do Ipi total                                     ³±±
±±³          ³ 3 - Valor do Iss total                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LojA220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetTributos()
Local nI        := 1
Local nBsIcms   := 0
Local nBsIpi    := 0
Local nBsIss    := 0
Local nAliqIcms := 0
Local nAliqIpi  := 0
Local nAliqIss  := 0
Local aRetorno  := Array(3)
Local aArea     := GetArea()		// Salva a area atual
Local nDescPro  := 0
Local nSomaAliq := 0
Local cIpiBrut  := Upper(SUPERGETMV("MV_IPIBRUT"))
Local nVlrTab   := 0
Local cCfo

aRetorno[1] := 0		// Retorno do Ipi
aRetorno[2] := 0		// Retorno do ICMs
aRetorno[3] := 0		// Retorno do Iss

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
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recalcular total do ICMS              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len( aItensVenda )
	cCfo := aItensVenda[ nI ][ nPosCF ]
	aDadosCfo := {{"OPERNF",  "S"},;
				  {"TPCLIFOR",SA1->A1_TIPO},;
				  {"UFDEST",  SA1->A1_EST},;
				  {"INSCR",SA1->A1_INSCR}}
	cCfo := MaFisCfo(, cCfo, aDadosCfo )
	aItensVenda[ nI ][ nPosCF ] := cCfo
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a tributa‡„o dos itens ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len( aItensVenda )
	
	// Posiciona no Produto.
	DbSelectArea("SB1")
	SB1->( DBSetOrder(1) )
	SB1->( DbSeek(xFilial("SB1") + aItensVenda[ nI ][ nPosProd ] ) )
	
	// Posiciona no TES do produto.
	DbSelectArea("SF4")
	SF4->( DBSetOrder(1) )
	SF4->( DbSeek( xFilial("SF4") + aItensVenda[ nI ][ nPosTes ] ) )
	
	nDescPro := 0
	
	// Valor total do item sem tributos.
	nVlrTab := Round(( aItensVenda[ nI ][ nPosPrcTab ] * aItensVenda[ nI ][ nPosQuant ]) - ;
	( aItensVenda[ nI ][ nPosDesc ] + aItensVenda[ nI ][ nPosVlRat ] ), nDecimais)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exita IPI, calcula... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_IPI ) == "S"
		nAliqIpi := SB1->B1_IPI
		// Verifica se existe base Reduzida
		nBsIpi := Round(nVlrTab * If( SF4->F4_BASEIPI > 0, SF4->F4_BASEIPI/100, 1 ), nDecimais)
		If nDescPro > 0 .AND. cIpiBrut == "N"
			nBsIpi -= nDescPro
		EndIf
		aItensVenda[ nI ][ nPosBsIpi ] := nBsIpi
		aItensVenda[ nI ][ nPosIpi ]   := ( nBsIpi * nAliqIpi ) /100
		aRetorno[1] += aItensVenda[nI][nPosIpi]
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista ISS, calcula base de ISS... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER(SF4->F4_ISS) == "S" .AND. ( ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. SA1->A1_RECISS <> "1" )
		aItensVenda[ nI ][ nPosBsIcms ] := nVlrTab
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista Icms, calcula... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_ICM ) == "S"
		// Verifica se existe base Reduzida
		nBsIcms := nVlrTab
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acrescimo Financeiro         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nJuros > 0
			nBsIcms := Round(nBsIcms + (nBsIcms * nJuros / 100), nDecimais)
		EndIf
		
		// Caso o Ipi incida na Base de Icms incrementa.
		If UPPER( SF4->F4_INCIDE ) == "S"
			nBsIcms += aItensVenda[ nI ][ nPosIpi ]
		EndIf
		nBsIcms *= Round(If( SF4->F4_BASEICM > 0, SF4->F4_BASEICM/100, 1 ), nDecimais)
		nAliqIcms := Lj220VerIcm( nI )
		
		aItensVenda[ nI ][ nPosBsIcms ] := nBsIcms
		aItensVenda[ nI ][ nPosIcms ]   := NoRound(( nBsIcms * nAliqIcms ) /100,2)
		aRetorno[2] 					 += (nBsIcms * nAliqIcms ) /100
		nSomaAliq						 += aItensVenda[ nI ][ nPosIcms ]
		If aRetorno[2] - nSomaAliq >= Abs(0.01)
			aItensVenda[ nI ][ nPosIcms ] += NoRound(aRetorno[2] - nSomaAliq)
			nSomaAliq                     += NoRound(aRetorno[2] - nSomaAliq)
		EndIf
		If nI == LEN( aItensVenda ) //ultimo registro soma diferen‡a se houver
			If STR( aRetorno[2], 12, 2) <> STR( nSomaAliq, 12, 2)
				aItensVenda[ nI ][ nPosIcms ] += aRetorno[2] - nSomaAliq
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exita Iss, calcula... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_ISS ) == "S" .AND. ( ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. SA1->A1_RECISS <> "1" )
		nAliqIss := If(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS,SUPERGETMV("MV_ALIQISS"))
		nBsIss   := nVlrTab
		
		aItensVenda[ nI ][ nPosBsIss ] := nBsIss
		aItensVenda[ nI ][ nPosIss ]   := ( nBsIss * nAliqIss ) /100
		aRetorno[3] += aItensVenda[ nI ][ nPosIss ]
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso nao seja sujeito a tributo apenas zera os valores ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_IPI ) <> "S" .AND. UPPER( SF4->F4_ICM ) <> "S"  .AND.;
		UPPER( SF4->F4_ISS ) <> "S"
		aItensVenda[ nI ][ nPosBsIcms ] := 0
		aItensVenda[ nI ][ nPosIcms ]   := 0
		aRetorno[2] += aItensVenda[ nI ][ nPosIcms ]
	EndIf
Next nI

RestArea( aArea ) 		// Restaura a area atual

// Funcao colocada nesta funcao devido alteracao do aItensVenda
AcloaCols := Aclone(aItensVenda)
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValCampCh ³ Autor ³ Vendas Clientes       ³ Data ³ 11/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os campos obrigat¢rios foram digitados.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValCampCh                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
Local lRet		:= .T.
Local aArea 	:= GetArea()

If Empty(cBanco)
	Tone(3000,1)
	// O Banco do cheque n„o foi informado. Informe-o / Aten‡Æo
	MsgStop(STR0042,STR0014)
	lRet := .F.
ElseIf Empty(cAgencia)
	Tone(3000,1)
	// A Agˆncia do cheque n„o foi informada. Informe-a / Aten‡Æo
	MsgStop(STR0043,STR0014)
	lRet := .F.
ElseIf Empty(cConta)
	Tone(3000,1)
	// A Conta do cheque n„o foi informada. Informe-a
	MsgStop(STR0044,STR0014)
	lRet := .F.
ElseIf Empty(cCheque)
	Tone(3000,1)
	// O N£mero do cheque n„o foi informado. Informe-o
	MsgStop(STR0045,STR0014)
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Area anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Go_Button ³ Autor ³ Vendas Clientes       ³ Data ³ 11/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Botao de Avan‡ar.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Go_Button                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Go_Button(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc,;
oCheckCh,lVolta,cRG,cTelefone,cCapBut2,lCheckCh,nVezes,oParc,oBanco,;
oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,oButton2,lRet,lPrimeiro,;
oDlgGetCh,lCheckTe,oCheckTe,cComp,oVlrCheq,nVlrCheq,oDtVenc,dDtVenc,nMoedaParc,aCheques)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos obrigatorios foram digitados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If VerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a tela para a pr¢xima parcela ou para o encerramento da mesma  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If NextCheq(oCheckCh,@nParc,@lVolta,@cBanco,@cCheque,@cAgencia,;
			@cConta,@cRG,@cTelefone,@aDadosCheq,@cCapBut2,@lCheckCh,@nVezes,;
			oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
			oButton2,@lRet,@lPrimeiro,@lCheckTe,oCheckTe,cComp,oVlrCheq,;
	        @nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques)
			oDlgGetCh:End()
		EndIf
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CalcCond  ³ Autor ³ Vendas Clientes       ³ Data ³ 20/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a condicao de Pagto quanto a desconto e acrescimo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CalcCond                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcCond(cItemCond   ,nTotal    ,nTmpJuros   ,nDescTotal   ,;
                  nDesPerTot  ,oDescTotal,oDesPerTot  ,oTotal       ,;
                  nVlrTot     , cOrigem   )

Local aArea 	  := GetArea()
Local aPgtosAnt   := aPgtos
Local cCond 	  := Substr( cItemCond,1,3 )
Local aParc 	  := {}
Local nI, i
Local cForma1
Local cForma2
Local cForma	  := SUPERGETMV("MV_FORMPAD")
Local nSoma 	  := 0
Local lEntFin     := SUPERGETMV("MV_ENTFIN")
Local nTxDescon   := 0
Local nTotVenc    := 0
Local nFinanc     := 0
Local aAdminist   := {}
Local nPosTipo	  := 0
Local nDif        := 0
Local nVlrTxDesc  := 0    //Valor do desconto financeiro 
Local nVlrTxAcrs  := 0    //Valor do acrescimo financeiro
Local nVlrVenda   := 0    //Valor usado na comparacao com o total das parcelas

nEntrada   	:= 0
nTxJuros 	:= 0
DbSelectArea("SE4")
DBSetOrder(1)
DbSeek( xFilial("SE4") + cCond )

If !Empty(SE4->E4_FORMA) .AND. !(IsMoney(SE4->E4_FORMA) .OR. AllTrim(SE4->E4_FORMA) == cSimbCheq)
	SAE->(DbSeek(xFilial()))
	While !(SAE->(Eof()))
		If Len(SAE->AE_TIPO) == 2
			If SAE->AE_TIPO == Subs(SE4->E4_FORMA,1,2)
				cForma1 := Subs(SE4->E4_FORMA,1,2)
				cForma2 := Subs(SE4->E4_FORMA,1,2)
				Exit
			EndIF
		Else
			If SAE->AE_TIPO == AllTrim( SE4->E4_FORMA )
				cForma1 := AllTrim( SE4->E4_FORMA )
				cForma2 := AllTrim( SE4->E4_FORMA )
				Exit
			EndIF
		EndIf
		SAE->(dbSkip())
	End
	If SAE->(Eof())
		cForma1 := cForma
		cForma2 := If(IsMoney(cForma),cSimbCheq,cForma)
	EndIf
Else
	cForma1 := If(Empty(SE4->E4_FORMA),cForma,AllTrim(SE4->E4_FORMA))
	If nMoedaCor > 1 .AND. IsMoney(cForma1)
	   cForma1  := SUPERGETMV("MV_SIMB"+Str(nMoedaCor,1))
	EndIf
	
	If Empty(SE4->E4_FORMA)
		cForma2 := If(IsMoney(cForma),cSimbCheq,cForma)
	Else
	    cForma2 := If(IsMoney(SE4->E4_FORMA),cSimbCheq,AllTrim(SE4->E4_FORMA))
	EndIf
EndIf

If cPaisLoc == "BRA"
	aParc := Condicao( nVlrTot-nDescTotal-nDesconto-npValISS, cCond,,, nacRetICMS )
Else              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando utilizar Roteiro de C lculo acrescentar o Array de impostos	³
	//³ para a chamada fun‡„o Condicao													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCalcImpV == "S"
		aParc := Condicao( nTotal, Substr(cItemCond,1,3),0.00,,0.00,aImpVarDup )
	Else
		aParc := Condicao( nTotal, Substr(cItemCond,1,3) )
	EndIf
EndIf

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Verifica se existe acrescimo ou desconto na condicao ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( SE4->E4_ACRSFIN )
	nTxJuros        := SE4->E4_ACRSFIN
ElseIf !Empty( SE4->E4_DESCFIN )
	nTxDescon       := SE4->E4_DESCFIN
EndIf

nTmpJuros := nTxJuros
nParcelas := Len(aParc)

If nTxJuros > 0 .OR. nTxDescon > 0
	nTotal := ( nVlrTot - npValISS )
	aParc  := MontParcelas(aParc,If(nEntrada>0,.T.,.F.),@nTotal,@nEntrada,@nFinanc,nTxDescon,nParcelas,0,,nDescTotal,( nVlrTot - npValISS ),nDesPerTot)
EndIF

nTotal := 0
aEval( aParc, { |x| nTotal += x[2] } )
nVlrTxDesc := (nVlrTot - nDescTotal)*nTxDescon/100
nVlrTxAcrs := (nVlrTot - nDescTotal)*nTxJuros/100
nVlrVenda  := NoRound(( nVlrTot - npValISS - nDescTotal - nVlrTxDesc + If(cPaisLoc<>"BRA",aDadosJur[1],nVlrTxAcrs)), 2)
		
If NoRound(nTotal, 2) <> nVlrVenda
	nDif                  := ( nTotal - nVlrVenda )
	aParc[Len(aParc)][02] -= nDif
	nTotal                -= nDif
EndIf

aPgtos	 := {}

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Valida o numero de parcelas								  ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nParcelas == 0
	Help(" ",1,"CONDICAO")
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	nEntrada  	:= 0
	nDinheiro 	:= 0
	nSoma 	 	:= 0
	nTotalAcrs	:= 0 
	nTotalDesc  := 0
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as administradoras em um Array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SAE->(DBSetOrder(1))
SAE->(DbSeek( xfilial("SAE") ))
While ! SAE->(Eof()) .AND. xFilial("SAE") == SAE->AE_FILIAL
	aAdd( aAdminist, { SAE->AE_TIPO, SAE->AE_COD + " - " + SAE->AE_DESC } )
    SAE->(dbSkip())
End
For nI := 1 to Len(aParc)
	If (aParc[nI][1] == dDataBase)
		nEntrada += aParc[nI][2]
		
		//Se a entrada n„o for "financiado" pela administradora for paga a vista, coloca-se
		//o símbolo da moeda1 na parcela
		If !lEntFin .AND. cForma1 == "FI"
			cForma1:= SUPERGETMV("MV_SIMB1")
		EndIf
	Else
		nEntrada:= 0
	EndIf
	
	Aadd( aPgtos, {aParc[nI][1], Round(aParc[nI][2],2), if(dDataBase==aParc[nI][1],cForma1,cForma2), "", "", "","","","",.F.,nMoedaCor,""})
	If(cPaisLoc <> "BRA",Aadd(aPgtos[nI],dDataBase),Nil)
	//conservando a data e a adm. pgto. como no DESCONTO por exemplo
	If cOrigem == "DESCONTO"
		aPgtos[nI][1] := aPgtosAnt[nI][1]
		aPgtos[nI][3] := aPgtosAnt[nI][3]
		aPgtos[nI][4] := aPgtosAnt[nI][4]
	EndIf
	nSoma 	   += aPgtos[Len(aPgtos)][2]
	nTotalAcrs += aPgtos[Len(aPgtos)][2]
	
	//Seleciona sempre a primeira Adm cadastrada para esta forma de pagamento como default
	If ( nPosTipo := aScan( aAdminist, { |x| AllTrim(x[1]) == AllTrim(aPgtos[nI][3]) } ) ) > 0
		aPgtos[nI][4] := aAdminist[nPosTipo][2]
	Endif

Next nI

//-- O modo anterior estava impossibilitando o desconto no total da nota, o valor sempre ficava cheio,
//-- foi colocado a rotina anterior a alteração e feito a adequação nas divisões das parcelas mais acima.
If nTxJuros = 0 .AND. Str(nTotal,15,2) <> Str(nSoma,15,2)
	aPgtos[Len(aPgtos)][2] -= nSoma - (nTotal)
	nTotalAcrs -= nSoma - (nTotal)
EndIf

nTotalAcrs := Round(nTotalAcrs - nTotal,nDecimais)
If !Empty(SE4->E4_DESCFIN) .AND. Type("nTotalDesc") == "N"
	nTotalDesc := nTotalDesc - nTotal
EndIf

If cPaisLoc <> "BRA"
   If nDecimais == 0
	  For i:=1 to Len(aPgtos)-1
		 aPgtos[i][2] := Round(aPgtos[i][2],nDecimais)
		 nTotVenc      += aPgtos[i][2]
	  Next i
	  aPgtos[nParcelas][2] := Round(nTotal - nTotVenc,nDecimais)
   ElseIf nTxDescon > 0
	  //Valoriza a variavel nTotalPerD para que o campo L1_DESCNF seja
	  //gravado corretamente...
	  If Type("nTotalPerD")=="N"	
		 nTotalPerD += nTxDescon
	  EndIf
   ElseIf nTxDescon == 0
	  lDescFin := .F.
   EndIf	
Endif

If oTotal <> NIL
	oTotal:Refresh()
Endif

IF oDescTotal <> NIL
	oDescTotal:Refresh()
Endif

IF oDesPerTot <> NIL
	oDesPerTot:Refresh()
Endif

oPgtos:SetArray( aPgtos )
oPgtos:Refresh()

RestArea( aArea )

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjAtuTroco³ Autor ³ Vendas Clientes       ³ Data ³ 20/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o valor do troco ao consumidor                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjatuTroco                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Opera‡Æo OK ou Nao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAtuTroco(nVlrPag,nValor,oSay,lDinheiro)
Local lRet	:= .T.
Local nPagar:= 0.00

If lDinheiro
	nPagar:= nDinheiro
Else
	nPagar:= nVales
EndIf

If (Val(Str(nVlrPag)) < Val(Str(nPagar))) .AND. (nVlrPag <> 0)
	Tone(3000,1)
	// Valor menor que o da compra. Informe um valor maior ou igual.
	MsgStop(STR0046,STR0014)
	lRet := .F.
EndIf

If lRet .AND. ExistBlock("LJ220TRC")
   lRet:=ExecBlock("Lj220TRC",.F.,.F.,{nVlrPag,nPagar,lDinheiro})
EndIf
If lRet
	If nVlrPag == 0
		nVlrPag := nPagar
	EndIf
	nValor := nVlrPag - nPagar
	oSay:Refresh()
EndIf

If lUsaDisplay                   
	DisplayEnv(StatDisplay(), "1E"  + Upper( STR0072 + Str(nVlrPag,8,2)) )         //"VALOR RECEBIDO: "	
	DisplayEnv(StatDisplay(), "2E"  + Upper( STR0035 + ': ' + Str(nValor,8,2)))          //"Troco ao Consumidor"	
EndIf  

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ChangeImp ³ Autor ³ Vendas Clientes       ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ativa o Timer para mudar Bitmap da impressora.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChangeImp                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChangeImp(oTimerImp)

oTimerImp:Activate()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MudaBmp  ³ Autor ³ Vendas Clientes       ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera o Bitmap da impressora fiscal.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MudaBmp                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MudaBmp(oFotoImpre,cFotoImp,nVez,oTimerImp)

cFotoImp := "FISCAL" + Str(nVez,1)  // Incrementa um Frame para o Bitmap
IF oFotoImpre == NIL
	Return (.F.)
ENDIF
oFotoImpre:SetBmp(cFotoImp)			// Informa o novo BitMap
oFotoImpre:Refresh() 					// Refresh do Objeto

nVez++

If nVez == 10
	nVez := 1
	cFotoImp := "FISCAL" + Str(nVez,1)
	oFotoImpre:SetBmp(cFotoImp)
	oFotoImpre:Refresh()
	oTimerImp:DeActivate()				// Desativa o Timer.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MoveList ³ Autor ³ Vendas Clientes       ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Move o listBox dos itens de venda para simular a impressao ³±±
±±³          ³ do Ticket fiscal.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MoveList( <@ExpN1> , <@ExpN2> )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpN1 - N£mero do passo de pintura atual                   ³±±
±±³          ³ ExpN2 - Altura atual do ListBox.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³ Esta funcao dever  ser chamada sempre passando-se os dois  ³±±
±±³          ³ parƒmetros por referˆncia. A vari vel ser passada no pri-  ³±±
±±³          ³ meiro parƒmetro ‚ * nPassos * definida na  funca lj220Ate  ³±±
±±³          ³ O segundo parƒmetros ‚ a vari vel * Altura * tambem        ³±±
±±³          ³ definida na funcao Lj220Ate.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MoveList( nPassos, nAltura )
Local nTop := 230 	// Define o topo do listbox como 230.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a altura para congelar quando chegar ao m ximo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nAltura > 140
	nAltura := 140
EndIf

If nPassos <= 4
	If nPassos == 2
		nTop := 190
	ElseIf nPassos == 3
		nTop := 164
	ElseIf nPassos == 4
		nTop := 124
	EndIf
	oListFita:Move(nTop,328,288,nAltura,.T.)
	nPassos ++
EndIf

oListFita:GoBottom()

nAltura += 35.5

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValProduto³ Autor ³ Vendas Clientes       ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o produto e dispara as funcoes para atualizacao dos ³±±
±±³          ³ itens de Venda.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValProduto()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValProduto(oProduto,cLoteCtl,cNlote,cLocaliz,cNserie,cBConta,cProduto,;
nPreco,cDescrProd,nVlrUnit,;
oDescrProd,oVlrUnit,cTmpProd,oTmpProd,nQuant,oQuant,nVlrTotItem,;
oVlrTotItem,oFotoProd,cLocal,nDescItem,nVlrTot,oVlrTot,nAltura,;
nItem,nPerDesItem,nPassos,lQuant,oFotoImpre,cFotoImp,oListFita,;
oTimerImp,oTmpQuant,nTmpQuant,oDlgRapid,lTeclouF5,lTeclouF6,lTeclouF7,;
lTeclouF9,lTeclouF11,lTeclouF12,lTeclouF8,cOrcam,cCliente,cLojacli,nVlrIpi,;
lEditavel,oCbx)

Local lRet 			:= .T.
Local aRetValProd2 	:= {}
Local lValProd 	 	:= (ExistBlock("VALPROD"))
Local lValProd2	 	:= (ExistBlock("VALPROD2"))
Local lValProd4	 	:= (ExistBlock("VALPROD4"))   // Telesp Celular
Local lValProd6		:= (ExistBlock("VALPROD6"))
Local lLJ220CIt 	:=  (ExistBlock("LJ220CIT"))  // Carrega itens
Local nVez 			:= 1
Local aPrdQtd		:= {}
Local cTCodProd 	:= cTmpProd
Local lRet2         := .F.   				       //Recebe o retorno logico	

If oProduto == NIL
	Return .T.
EndIf

nQtde := nQuant
If lLJ220CIt .OR. nModulo == 72  
	If nModulo == 72 .AND. !lLJ220CIt
		aRetItem   := KEXF400(cTmpProd,nItem,nPassos,nAltura,nVlrTot,nTmpQuant,oFotoProd)
    Else                     
       	aRetItem   := ExecBlock("LJ220CIT",.F.,.F.,{cTmpProd,nItem,nPassos,nAltura,nVlrTot,nTmpQuant,oFotoProd})
    EndIf
	If Len(aRetItem)>0
		cProduto   := aRetItem[1,1]
		cDescrProd := aRetItem[1,2]
		nQuant     := aRetItem[1,3]
		nVlrUnit   := aRetItem[1,4]
		nVlrTotItem:= aRetItem[1,5]
		nVlrTot    := aRetItem[1,6]
		nItem      := aRetItem[1,7]
		nPassos    := aRetItem[1,8]
		nAltura    := aRetItem[1,9]
		nTmpQuant  := aRetItem[1,10]
		cTmpProd   := Space(_TAMCPROD)
		
		oTmpProd   :Refresh()
		oProduto   :Refresh()
		oDescrProd :Refresh()
		oQuant     :Refresh()
		oTmpQuant  :Refresh()
		oVlrUnit   :Refresh()
		oVlrTotItem:Refresh()
		oVlrTot    :Refresh()
		
		Return .F.
	EndIf
	
EndIf

If lValProd4 .OR. nModulo == 72   
	If nModulo == 72  .AND. !lValProd4
	 	If !KEXFA40(cTmpProd,nQuant,lTeclouF8)
	 	lRet2:=.T.  
	 	EndIf
	Else
		If !ExecBlock("VALPROD4",.F.,.F.,{cTmpProd,nQuant,lTeclouF8})
		lRet2:=.T.
		EndIf
	EndIf
	If lRet2	 
		oVlrTot   :Refresh()
		cTmpProd  :=Space(_TAMCPROD)
		nQuant    := 1
		nTmpQuant := 1
		oTmpProd  :Refresh()
		oQuant    :Refresh()
		oTmpQuant :Refresh()		
		Return .F.
	EndIf	
Endif
If lValProd6
	aPrdQtd  :=ExecBlock("VALPROD6",.F.,.F.,{cTmpProd,nQuant})
	cTmpProd := aPrdQtd[1]
	nQuant   := aPrdQtd[2]
Endif
If !lTeclouF5 .AND. !lTeclouF6 .AND. !lTeclouF7 .AND. !lTeclouF11 .AND. !lTeclouF12
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o Produto nao esteja vazio executa ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cTmpProd)
		If !lTeclouF8
			
			If lValProd2
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Recurso utilizado conforme chamada de RDMake no MATA460 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRetValProd2:= ExecBlock("VALPROD2",.F.,.F.,{cTmpProd,nQuant})
				cProduto	:= aRetValProd2[1]
				cTmpProd	:= cProduto
				nQuant 		:= aRetValProd2[2]
				nTmpQuant 	:= nQuant
				If nQuant <> 1
					lQuant := .T.
				EndIf
				oProduto:Refresh()
				oTmpProd:Refresh()
				oQuant:Refresh()
				oTmpQuant:Refresh()
				
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso utilize impressora fiscal e a serie esteja em branco. Pegar a serie utilizada pela estacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFiscal .AND. Empty(cSerie)
				cSerie := LJGetStation("SERIE")
			Endif
			
			If Lj220Prod(oProduto,@cProduto,@nPreco,@cDescrProd,@nVlrUnit,;
				oDescrProd,oVlrUnit,@cTmpProd,oTmpProd,@nQuant,oQuant,;
				@nVlrTotItem,oVlrTotItem,oFotoProd,@cLocal,oDlgRapid,nDescItem,;
				@cLoteCtl,@cNlote,@cLocaliz,@cNserie,@cBConta,@nVlrIpi)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Incrementa os Itens de Venda ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
				@cProduto,@nQuant,@nDescItem,@nPreco,@nVlrTot,;
				@nVlrTotItem,@nAltura, cDescrProd, @nItem,;
				@nPerDesItem,@nVlrUnit,@cLocal,@nPassos,@nVlrIpi)
				
				If cPaisLoc <> "BRA"
					lEditavel := .F. 
					oCbx:Disable()
					oCbx:Refresh()
				EndIf
				oVlrTot:Refresh()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ativa a Anima‡ao da impressora ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MudaBmp(oFotoImpre,@cFotoImp,@nVez,oTimerImp)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Muda o Bitmap do produto se for o Caso ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lj220Paint( cProduto,oFotoProd)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso tenha alterado a quantidade pega a digitada.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// se o 3o parametro vier como false retorna a qtde para 1
				If Len(aRetValProd2) > 2
					lQuant := aRetValProd2[3]
				Endif
				
				If lQuant
					nQuant := 1.00
				Else
					nQuant := nTmpQuant
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Restaura a Quantidade para o Padrao ( 1.00 ) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				l220RestQua(oTmpQuant,@nTmpQuant,if(Len(aRetValProd2) > 2 .AND. aRetValProd2[3],nQuant,1 ))
				
				
				If (nOrdProd < nOrdQtd)
					lQuant := .F.   // F8
				Else
					lQuant := .T.
				EndIf
				
			Else
				lRet      := .F.
				nQuant    := 1
				nTmpQuant := 1
				oQuant:Refresh()
				oTmpQuant:Refresh()
			EndIf
		Else
			cTmpProd:= Space(_TAMCPROD)
			oTmpProd:Refresh()
		EndIf
	EndIf
	
	DbSelectArea("SB1")
	dbGoTop()
EndIf

If !lTeclouF8
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ For‡a a tecla VK_TAB para Enter funcionar como TAB ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTmpProd:SetFocus()
EndIf

If lValProd
	ExecBlock("VALPROD",.F.,.F.,{cOrcam,cProduto,nQuant,cCliente,cLojacli,cTCodProd})
EndIf

// Seta como falso para reentrar
lTeclouF5  := .F.
lTeclouF6  := .F.
lTeclouF7  := .F.
lTeclouF8  := .F.
lTeclouF9  := .F.
lTeclouF11 := .F.
lTeclouF12 := .F.

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CheckVend³ Autor ³ Vendas Clientes       ³ Data ³ 10/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se foram selecionados + de 5 vend/sup/gerente para ³±±
±±³          ³bloquear pois s¢ existem 5 campos no SE1 para serem gravados³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CheckVend()
Local aVendedor := {}
Local I
Local lRet      := .T.  //Controle de retorno da funcao

If Empty(cVendLoja)
   MsgStop(STR0077, STR0014)//"Favor selecionar o vendedor!"###"Atenção"	    						
   lRet  := .F.
EndIf

If lRet
	For I := 1 to Len(aItensVenda)
		If ASCAN( aVendedor, aItensVenda[i][23] ) == 0
			Aadd(aVendedor,aItensVenda[i][23])
			SA3->(DbSeek(xFilial("SA3")+aItensVenda[i][23]))
			If !Empty(SA3->A3_GEREN)
				If ASCAN( aVendedor, SA3->A3_GEREN ) == 0
					AADD( aVendedor, SA3->A3_GEREN )
				EndIf
			EndIf
			If !Empty(SA3->A3_SUPER)
				If ASCAN( aVendedor, SA3->A3_SUPER) == 0
					AADD( aVendedor, SA3->A3_SUPER )
				EndIf
			EndIf
		EndIf
	Next
	If Len(aVendedor) > 5
		MsgInfo(STR0053)
		//"N„o podem ser escolhidos mais de 5 vendedores / gerentes / supervisores"
		lRet  := .F.
	EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220ReIni³ Autor ³ Vendas Clientes       ³ Data ³ 09/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Re-inicializa as variaveis para continuar nova venda.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220ReInit(cCaixa,cOrcam,cNumSX8,cProduto,cDescrProd,cTmpProd,;
nVlrUnit,nQuant,nTmpQuant,nDescItem,nVlrTot,nPreco,nVlrTotItem,nAltura,;
nItem,nPerDesItem,oCaixa,oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,;
oVlrUnit,oVlrTotItem,oTmpProd,oTmpQuant,nPassos,oFotoProd,;
lTeclouF4,lTeclouF5,lTeclouF6,lTeclouF7,lTeclouF8,lTeclouF9,lTeclouF11,lTeclouF12,;
nSaveSx8)

Local lLj22001 := ExistBlock("LJ22001") // RA - Sysplus - Leandro
Local cTmpCli

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reinicia as variaveis de Localizacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA"
	aImps       := {}
	aImpVarSF2  := {}
	aImpVarSD2  := {0,0,0,0,0,{},""}
	aImpCusto   := {}
	aImpVarDup  := {}
	aCols       := {}  
	aImpsTmp    := {}
	aDadosJur   := {0,0,0,0,0,0,0,0,0}	   		
	nValTotIV   := 0
	nValBaseIV  := 0
	nMoedaCor   := 1
	nTaxaMoeda  := 1	
	nDecimais   := MsDecimais(nMoedaCor)
	nImpsItDis  := 0
	If cPaisLoc == "SAL"
	    cRegFisc    := Space(TamSX3("LU_REGFISC")[1])
	    cNomeRF     := Space(TamSX3("LU_NOME")[1])    
	    cEnderRF    := Space(TamSX3("LU_END")[1])    
	    cTelefRF    := Space(TamSX3("LU_TEL")[1])
	    cAtivRF     := Space(TamSX3("LU_ATIVIDA")[1])			
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis Locais passadas por parƒmetro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aArea 	   := GetArea() // Grava a Area Atual
lContinua  := .T.
cProduto   := Space(_TAMCPROD)
cDescrProd := Space(23)
cOrcam	   := CriaVar("L1_NUM",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver problemas na tentativa de pegar um novo numero para o Telemarketing³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SL1->(DBSetOrder(1))
While .T.
		
	If ! SL1->(DbSeek(xFilial("SL1")+cOrcam))
		Exit
	Endif
	While (GetSX8Len() > nSaveSx8)
		ConfirmSx8()
	End
	cOrcam := GetSxENum("SL1","L1_NUM")
	
End

cNumSX8	   := cOrcam
cOrcamen   := cOrcam
cTmpProd   := CriaVar("L2_PRODUTO")
nVlrUnit   := 0.00
nQuant	   := 1.00
nTmpQuant  := 1.00
nDescItem  := 0.00
nVlrTot	   := 0.00
nPreco	   := 0.00
nVlrTotItem:= 0.00
nAltura	   := 30
nPassos	   := 1
nItem 	   := 0
nPerDesItem:= 0
If ExistBlock("LjCliPad")
	cTmpCli  := ExecBlock("LjCliPad",.F.,.F.,)
	cCliente := Substr(cTmpCli,1,TamSx3("A1_COD")[1])
	cLojacli := Substr(cTmpCli,7,2)
Else
	cCliente := PadR(SUPERGETMV("MV_CLIPAD"),TamSx3("A1_COD")[1])
	cLojacli := PAdR(SUPERGETMV("MV_LOJAPAD"),2)
EndIf
SA1->(DBSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+cCliente+cLojacli))
If cPaisLoc == "SAL"
   lCredFisc  := SA1->A1_TIPO $ "1|4"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis PRIVATE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aItensTela	:= {}
aItensVenda := {}
aItensExc	:= {}
aParcelas	:= {}
aContas		:= {}

If (nOrdProd < nOrdQtd)
	lQuant		:= .F.
Else
	lQuant		:= .T.
EndIf

lEditaList	:= .F.
lGravou		:= .F.
lCheck		:= .F.
cItemFita	:= ""
nPago 		:= 0
nJuros		:= 0
nCheques 	:= 0
nFinanciado := 0
nConvenio	:= 0
nDinheiro	:= 0
nTroco		:= 0
nVales		:= 0
nValorDebi	:= 0
nOutros		:= 0
nCartao		:= 0
nValorBase	:= 0
nDesconto	:= 0
nPercent 	:= 0
lDescCond	:= .F.
nacRetICMS  := 0

// Reseta o listbox para imprimir novos itens

oListFita:Move(255,350,221,0,.T.)
oListFita:Reset()
oListFita:Refresh()

If lUsaFoto
	// Retorna a foto padrao
	ShowBitMap(oFotoProd,"LOJAWIN")
EndIf
   
If nModulo == 72
	KEXF460()
EndIf

If lLj22001
	ExecBlock("LJ22001",.F.,.F.)
EndIf

oOrcam:Refresh()
oProduto:Refresh()
oDescrProd:Refresh()
oQuant:Refresh()
oVlrTot:Refresh()
oVlrUnit:Refresh()
oVlrTotItem:Refresh()
oTmpProd:Refresh()
oTmpQuant:Refresh()

// Seta como falso para reentrar
lTeclouF4 := .F.
lTeclouF5 := .F.
lTeclouF6 := .F.
lTeclouF7 := .F.
lTeclouF8 := .F.
lTeclouF9 := .F.
lTeclouF11:= .F.
lTeclouF12:= .F.

IF !CheckPaper()
	oDlgRapid:End()
ENDIF

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³l220RestQu³ Autor ³ Vendas Clientes       ³ Data ³ 21/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Restaura o valor 1.00 para a quantidade.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function l220RestQua(oTmpQuant,nTmpQuant,nQuant)

nTmpQuant := if(nQuant<>Nil,nQuant,1)
oTmpQuant:Refresh()

If (nOrdProd < nOrdQtd)
	oTmpQuant:Disable()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Paint³ Autor ³ Vendas Clientes       ³ Data ³ 09/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pinta bitmap do produto.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj220Paint( cProduto, oFotoProd )
Local aArea := GetArea()

// Caso utiliza foto de produto mostra na tela 

If lUsaFoto
	DbSelectArea("SB1")
	DBSetOrder(1)
	If DbSeek(xFilial("SB1") + cProduto)
		If !Empty(SB1->B1_BITMAP)
			ShowBitMap(oFotoProd,SB1->B1_BITMAP,"SEMFOTO")
		Else
			ShowBitMap(oFotoProd,"SEMFOTO")
		EndIf
	Else
		ShowBitMap(oFotoProd,"LOJAWIN")
	EndIf
	oFotoProd:Refresh(.T.)
EndIf

RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A220AvalDe³ Autor ³ Vendas Clientes       ³ Data ³ 29/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o desconto no item de venda.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A220AValDes(lRet,oDlgDescItem,oDescTmp,nDescPerTmp)
Local lLj220Des	:= (ExistBlock("LJ220DES"))

//Se nao existe tratamento, entao confirmar a tela
If !lLj220Des
	lRet := .T.
	oDlgDescItem:End()
Else
	lRet:=ExecBlock( "LJ220DES" ,.F.,.F.,{nDescPerTmp} )
	If lRet
		oDlgDescItem:End()
	Else
		oDescTmp:SetFocus()
	Endif
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220Quant³ Autor ³ Vendas Clientes       ³ Data ³ 05/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Multiplica a quantidade pelo pre‡o do produto.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpN1 - Quantidade.                                        ³±±
±±³          ³ ExpC1 - Produto.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja Windows                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ220Quant(nQuant,nTmpQuant,oTmpQuant,oQuant,oTmpProd)
Local lRet	:= .T.

If (nTmpQuant <= 0)
	nTmpQuant:= 1
	MsgStop(STR0066) //"Nao e permitido valor negativo nesse campo."
	oTmpQuant:Refresh()
EndIf

nQuant := nTmpQuant
oTmpQuant:Disable()
oQuant:Refresh()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ljItemCond³ Autor ³ Vendas Clientes       ³ Data ³ 03/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Condicao de pagamento padrao caso exista.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpA1 - Array contendo as Condicoes de pagtos cadastradas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja Windows                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjItemCond(aCondicoes)
Local cCond := SUPERGETMV("MV_CONDPAD")
Local nI 	:= 0

If (cConfCli == "S")
	cCond:= SA1->A1_COND
EndIf

If !Empty(cCond) .AND. Len(aCondicoes) > 0
	For nI := 1 to Len(aCondicoes)
		If (AllTrim(cCond) == AllTrim(Substr(aCondicoes[nI],1,3)))
			cCond := aCondicoes[nI]
			Exit
		EndIf
	Next nI
Else
	If Len(aCondicoes) > 0
		cCond := aCondicoes[1]
	Else
		Help(" ","1","NOCONDCAD")
		cCond := ""
	EndIf
EndIf

Return cCond

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValDescont³ Autor ³ Vendas Clientes       ³ Data ³ 15/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida desconto no total da venda.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ValDescont                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValDesconto(nDescTotal, nVlrTot, oTotal, nTotal,nDesPerTot,oDesPerTot,oDescTotal,cTipo)
Local lRet := .T.
Local nValMerc  := 0
Local nI := 0
Local nTotQtd := 0
Local lArreFat := (SUPERGETMV("MV_ARREFAT") == "S")
Local lDescIt   := .F.
Local nPerVend  := 0
Local nDescProp := 0                                      
Local nSomPerVen:= 0
Local nValUni   := 0
Local nVlrImpos := 0
Local nDecsPer  := TamSX3("L1_DESCNF")[1]
Local nArredImp := 2
Local nDif      := 0

For nI := 1 To Len(aItensVenda)
	nTotQtd += aItensVenda[nI,nPosQuant]
Next nI
If cPaisLoc <> "BRA"
	For nI := 1 to Len(aItensVenda)
    	nValMerc += (aItensVenda[nI][2] * aItensVenda[nI][8])
	Next nI
EndIf

If Upper(cTipo) == "V"
	If cPaisLoc == "BRA"
		If lArreFat
			nDesPerTot := Round(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
		Else
			nDesPerTot := NoRound(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
		EndIf
	Else
		nDesPerTot := Round((nDescTotal * 100)/nValMerc,nDecsPer)
	EndIf
ElseIf Upper(cTipo) == "P"
	If cPaisLoc == "BRA"
		If lArreFat
			nDescTotal := Round(((nDesPerTot * nVlrTot) /100),nDecimais)
		Else
			nDescTotal := NoRound(((nDesPerTot * nVlrTot) /100),nDecimais)
		EndIf
	Else
		nDescTotal := Round(((nDesPerTot * nValMerc) /100),nDecimais)
	EndIf
EndIf

If lRet
	If nDescTotal > nVlrTot-(0.01*nTotQtd)
		nDescTotal := nVlrTot - (0.01*nTotQtd)
	EndIf
    If cPaisLoc == "BRA"
	    If lArreFat
		    nDesPerTot := Round(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
	    Else
		    nDesPerTot := NoRound(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
	    EndIf
    Else
      nDesPerTot := Round(( nDescTotal * 100 ) / nValMerc ,nDecsPer)
    EndIf
Endif

If nDescTotal > LjGetProfile("DESCVAL")						// Validacao do desconto em $
	// Valor do desconto nao permitido para o caixa atual / Desconto nao autorizado
	MsgStop(STR0057, STR0058)
	lRet       := .F.
EndIf

If nDesPerTot > LjGetProfile("DESCPER") 					// Validacao do desconto em %
	// Percentual do Desconto nao e permitido para o caixa atual / Desconto nao autorizado
	MsgStop(  STR0059 ,  STR0058  )
	lRet       := .F.
EndIf

If cPaisLoc <> "BRA"
	nTotal     := 0         
	nTotalDesc := 0
	nArredImp  := TamSX3("L2_VALIMP1")[2]
	For nI := 1 To Len(aItensVenda)
		//Verifica quanto esse item corresponde no total da venda
	  	nPerVend  := Round((((aItensVenda[nI][2] * aItensVenda[nI][8]) * 100) / (nValMerc)),nDecsPer)
		//Realiza esse calculo para evitar que o desconto nao seja dado na
		//sua totalidade
	  	nSomPerVen+= nPerVend
	  	If nI == Len(aItensVenda) .AND. nSomPerVen <> 100
	  		nPerVend += If(nSomPerVen < 100,(100-nSomPerVen),-1*(nSomPerVen-100))
	  	EndIf
	  	If nDescTotal > 0
	  	   //Calcula a proporcao do desconto	
  		   nDescProp := Round(((nDescTotal * nPerVend) / 100),nDecimais)
           //Acumula variável de desconto Total utilizada na gravacao dos arquivos
           nTotalDesc+= nDescProp
        ElseIf aItensVenda[nI][6] > 0 //Valor do desconto no item
           nDescProp  := aItensVenda[nI][6]                                     
           lDescIt    := .T.
        EndIf   
        //Chama a funcao para recalculo do imposto
      	If nDescTotal > 0
	      	Lj220ImpLoc(aItensVenda[nI][3],.T.,aItensVenda[nI][2],aItensVenda[nI][19],aItensVenda[nI][3],;
	                    aItensVenda[nI][2],aItensVenda[nI][4],nDescProp,aItensVenda[nI][10],;
	                    @nVlrImpos,.F.,nI,aItensVenda[nI][19])  //Recalcula os impostos variaveis
	    ElseIf aItensVenda[nI][4] > (aItensVenda[nI][8]*aItensVenda[nI][2])
	       nVlrImpos   := aItensVenda[nI][4] - (aItensVenda[nI][8]*aItensVenda[nI][2])
        Endif
	  	                                
	  	nValUni   := aItensVenda[nI][8] - If(lDescIt,0,(nDescProp / aItensVenda[nI][2]))
	  	If cPaisLoc == "CHI" .AND. nMoedaCor == 1
	  	   nTotal    += Round((aItensVenda[nI][2] * nValUni) + nVlrImpos,nArredImp)	  	
	  	Else
	  	   nTotal    += Round((aItensVenda[nI][2] * nValUni) + nVlrImpos,nDecimais)
	  	EndIf   
	  	nPerVend  := 0
	  	nDescProp := 0
    Next nI
    nDif  := nDescTotal - nTotalDesc
    If nDif <> 0
       aItensVenda[1][4]  -= nDif  //Valor total do item
       nTotal -= nDif                                                                                
       nTotalDesc  := nDescTotal
       nDif    := 0       
    End
    If lRet
		lDescCond	:= .F.  
	Else
		nDescTotal	:= 0
		nDesPerTot	:= 0
		nTotal		:= nVlrTot
		nDesconto	:= 0
		lDescCond	:= .T.
	EndIf
Else 
	nTotal := nVlrTot
	If lRet
		nTotal      -= nDescTotal
		lDescCond	:= .F.
	Else
		nDescTotal	:= 0
		nDesPerTot	:= 0
		nTotal		:= nVlrTot
		nDesconto	:= 0
		lDescCond	:= .T.
	EndIf
EndIF

If oDesperTot <> NIL
	oDesPerTot:Refresh()
Endif
IF oDescTotal <> NIL
	oDescTotal:Refresh()
Endif
IF oTotal <> NIL
	oTotal:Refresh()
Endif

nDescLog := nDescTotal // Desconto utilizado no Log de Monitoramento
nTotalPerD := nDesPerTot
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Imp  ³ Autor ³ Vendas Clientes       ³ Data ³ 09/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220Imp()
Local aArea 	 := GetArea()
Local lImprimiu := .T.
Local lTemCheq  := .T.
Local cTipoImp
Local nI
Local cScrCup := SUPERGETMV( "MV_SCRCUP" )
Local cObs := ''
Local cVerso := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o Cupom  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 3 .AND. !lFiscal
	If lj010InitPrint("C")
		// Aguarde, imprimindo o Cupom...
		LjMsgRun(STR0054,NIL,{ || ExecBlock( cScrCup ,.F.,.F.,{nTroco} ) })
		lj010EndPrint("C")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Nota Fiscal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 1 .AND. !lFiscal
	If lj010InitPrint("N")
		// Aguarde, imprimindo a Nota Fiscal...
		MsgLojaRun(STR0055,NIL,{ || ExecBlock( SUPERGETMV("MV_SCRNOTA") ,.F.,.F.,{nTroco} )})
		lj010EndPrint("N")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Cheques	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SUPERGETMV("MV_CMC7CHQ") == 1
	If lCheck
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega SERIAL.DLL para impressora de cheques ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 1 to Len(aParcelas)
		If AllTrim(aParcelas[nI][3]) == cSimbCheq
				lTemCheq := .T.
			EndIf
		Next nI
		
		If lTemCheq
			Private ndllSer := 0
			
			Set Printer To (LjGetStation("PORTCHQ"))
			
			cTipoImp := LjGetStation("IMPCHQ")
			
			If Empty(cTipoImp) .OR. cTipoImp == STR0035
				Help( " ", 1, "SEMDRIVE" )
			Else
				For nI := 1 To Len(aParcelas)
				If AllTrim(aParcelas[nI][3]) == cSimbCheq
						cBanco	 := Substr(aParcelas[nI][4],1,3)
						// Utiliza a Razao Social (M0_NOMECOM) como Nome do Favorecido, se estiver em branco utiliza o nome fantasia (M0_NOME)
						cFavorec  := If(Empty(SM0->M0_NOMECOM),SM0->M0_NOME,SM0->M0_NOMECOM)
						cCidade	 := if(Empty(Substr(SM0->M0_CIDCOB,1,15)),"Sao Paulo",Substr(SM0->M0_CIDCOB,1,15))
						nValor	 := aParcelas[nI][2]
						IF SUPERGETMV("MV_DATCHE") == "E"
							dEmissao := dDataBase
						Else
							dEmissao := aParcelas[nI][1]
						EndIf
						cCheque	 := aParcelas[nI][5]
						cAgencia  := aParcelas[nI][6]
						cConta	 := aParcelas[nI][7]
						
						lImprimiu := LjImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec, @cCidade, @dEmissao, @cObs, @cVerso )
					Endif
				Next nI
			EndIf
			
		EndIf
	EndIf
EndIf
Set Printer To

RestArea(aArea)

Return lImprimiu

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjGetPreco³ Autor ³ Vendas Clientes       ³ Data ³ 12/02/98 ³±±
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
Local oDlg
Local oBitmap
Local oGet
Local uTemp := uVar
Local lOk	:= .F.
Local oMoedaPrv,cMoedaPrv:=SUPERGETMV("MV_MOEDA"+Str(nMoedaCor,1))

DEFAULT cText := ""

DEFINE MSDIALOG oDlg FROM 05, 10 TO 115,300 TITLE cTitle OF oDlgRapid PIXEL

If ! Empty( cBmpFile )
	@ 10,05 BITMAP oBitmap RESOURCE cBmpFile SIZE 20, 20 PIXEL ADJUST NO BORDER OF oDlg
	oBitmap:bGotFocus := { || SetFocus(oGet:hWnd) }
EndIf

@ 11,30 SAY cText SIZE 100,8 PIXEL OF oDlg
@ 10,95 MSGET oGet VAR uTemp PICTURE PesqPict("SL2","L2_VLRITEM") SIZE 45,8 PIXEL OF oDlg VALID LjMsgVal(uTemp,.F.)
If cPaisLoc <> "BRA" .AND. ValType(nMoedaPrv) == "N" .AND. Len(aMoeda) > 1                                                  
	@ 24,30 SAY STR0063 SIZE 20,07 OF oDlg PIXEL         //"Moeda"
	@ 23,95 COMBOBOX oMoedaPrv VAR cMoedaPrv ITEMS aMoeda ON CHANGE (nMoedaPrv:=oMoedaPrv:nAt) SIZE 50,50 OF oDlg PIXEL 
EndIf

DEFINE SBUTTON FROM 40,075 TYPE 1 ENABLE OF oDlg ACTION ( oDlg:End(), lOk := .T. ) DEFAULT PIXEL

DEFINE SBUTTON FROM 40,111 TYPE 2 ENABLE OF oDlg ACTION ( oDlg:End(), lOk := .F. ) PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

If lOk
	uVar := uTemp
EndIF

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValDescIte³ Autor ³ Vendas Clientes       ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o desconto no item de venda.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValDescItem(nDescItem	,nVlrTotItem	,nPerDesItem	,oPerDesItem	,;
					 nVlrUnit	,nTotalItem		,nQuant			,oTotalItem		,;
  					 nDescPerTmp,oDescPerTmp	,nDescTmp		,oDescTmp		,;
  					 cTmpProd	,nDifer)

Local lRet      := .T. 
Local nVlrImpos := 0
Local cMsg      := ""
Local lJvaldes  := ExistBlock("LJVALDES")			//Verifica se existe o PE

If cPaisLoc <> "BRA" 	
	If nDescTmp >= nVlrTotItem
		lRet := .F.
		Tone(3000,1)
		// Desconto maior ou igual ao total do item
		// Aten‡„o
		cMsg := STR0067+CHR(10)+CHR(13)  //"Desconto maior ou igual ao total do item"	   		   	
		cMsg += "                                         "+CHR(10)+CHR(13)
		cMsg += STR0068  //"Verifique..."
		MsgStop(cMsg,STR0014)
		
		oDescPerTmp:Refresh()
		nTotalItem := nVlrTotItem - nDescTmp
		If nTotalItem > 0.00
			nTotalItem := 0.00
		EndIf
		oTotalItem:Refresh()
		
	Else
		nPerDesItem := ( (nDescTmp * 100) / (nQuant*nVlrUnit) )
		nDescPerTmp := ( (nDescTmp * 100) / (nQuant*nVlrUnit) )
		If nDescPerTmp > 100.00
			nDescPerTmp := 100.00
		EndIf
		oDescPerTmp:Refresh()
		nTotalItem := (nQuant*nVlrUnit) - nDescTmp
		Lj220ImpLoc(aItensVenda[len(aItensVenda)][3],.T.,nQuant,nVlrUnit,aItensVenda[len(aItensVenda)][3],nQuant,nTotalItem,nDescTmp,,@nVlrImpos,.F.,len(aItensVenda))  //Recalcula os impostos variaveis
		nTotalItem += nVlrImpos
		nDifer     := nVlrTotItem - nTotalItem
		oTotalItem:Refresh()
	EndIf
	
Else
	If nDescTmp >= nVlrTotItem
		lRet := .F.
		// Desconto maior ou igual ao total do item	// Aten‡„o
		MsgStop(STR0049,;
				STR0014)
	Else
		nPerDesItem := ( (nDescTmp * 100) / nVlrTotItem )
		nDescPerTmp := ( (nDescTmp * 100) / nVlrTotItem )
		If nDescPerTmp > 99.99
			nDescPerTmp := 99.99
		EndIf
		oDescPerTmp:Refresh()
		nTotalItem := nVlrtotitem - nDescTmp
		oTotalItem:Refresh()
	EndIf
Endif

If lJvaldes .OR.  nModulo == 72
	If nModulo == 72 .AND. !lJvaldes
		lRet  := KEXF600(aItensVenda[len(aItensVenda)][3],nDescTmp,nDescPerTmp,lRet,nVlrTotItem)
	Else
	    lRet  := ExecBlock("LJVALDES",.F.,.F.,{aItensVenda[len(aItensVenda)][3],nDescTmp,nDescPerTmp,lRet,nVlrTotItem})
	EndIf  
    If !lRet .OR. (lRet .AND. nDescTmp >= nVlrTotItem)
       lRet        := .F.
       nDescTmp    := 0   
       nDescPerTmp := 0
       oDescTmp:Refresh()
       oDescPerTmp:Refresh()       
    EndIf
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValPerDesI³ Autor ³ Vendas Clientes       ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o desconto percentual para o item                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValPerDesit(nDescItem,nVlrTotItem,nPerDesItem,oPerDesItem,;
oDescItem,nVlrUnit,nTotalItem,nQuant,oTotalItem,;
nDescPerTmp,oDescPerTmp,nDescTmp,oDescTmp,cTmpProd,nDifer)
Local lRet := .T.
Local nVlrImpos := 0

If nDescTmp == 0
	If cPaisLoc == "BRA"
		nDescItem := Round(((nDescPerTmp * nVlrTotItem) /100),2)
		nDescTmp  := Round(((nDescPerTmp * nVlrTotItem) /100),2)
	Else
		nDescItem := Round(((nDescPerTmp * (nQuant*nVlrUnit)) /100),nDecimais)
		nDescTmp  := Round(((nDescPerTmp * (nQuant*nVlrUnit)) /100),nDecimais)
	EndIf
	oDescTmp:Refresh()
	If Round(nDescTmp,2) == nVlrTotItem
		nDescTmp -= 0.01
	EndiF
	If cPaisLoc == "BRA"
		nTotalItem := nVlrTotItem - nDescTmp
	Else
		nTotalItem := (nQuant*nVlrUnit) - nDescTmp
		Lj220ImpLoc(aItensVenda[len(aItensVenda)][3],.T.,nQuant,nVlrUnit,aItensVenda[len(aItensVenda)][3],nQuant,nTotalItem,nDescTmp,,@nVlrImpos,.F.,len(aItensVenda))  //Recalcula os impostos variaveis
		nTotalItem += nVlrImpos
		nDifer     := nVlrTotItem - nTotalItem
	EndIf
	oTotalItem:Refresh()
EndIf

If ExistBlock("LJVALDES") .OR.  nModulo == 72
	If nModulo == 72 .AND. !lJvaldes
		lRet  := KEXF600(aItensVenda[len(aItensVenda)][3],nDescTmp,nDescPerTmp,lRet,nVlrTotItem)
	Else
	    lRet  := ExecBlock("LJVALDES",.F.,.F.,{aItensVenda[len(aItensVenda)][3],nDescTmp,nDescPerTmp,lRet,nVlrTotItem})
	EndIf  
    If !lRet
       nDescTmp    := 0   
       nDescPerTmp := 0
       oDescTmp:Refresh()
       oDescPerTmp:Refresh()
    EndIf	
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220DCheq³ Autor ³ Vendas Clientes       ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Entrada de Informacoes do Cheque                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj220DCheq(oDlgRapid,nVlrCheq,dDtVenc,nParc,nVezes,cBanco,cAgencia,cConta,cCheque,;
cRg,cTelefone,lCheckTe,lVolta,cCapBut2,lPrimeiro,lRet,aDadosCheq,lCheckCh,;
aCheques,nCMC7CHQ,cComp)

Local oDlgGetCh
Local oFont
Local oFont1
Local oFont2
Local oVlrCheq
Local oDtVenc
Local oParc
Local oBanco
Local oAgencia
Local oConta
Local oCheque
Local oRg
Local oTelefone
Local oCheckCh
Local oCheckTe
Local oButton1
Local oButton2
Local nMoedaParc := aParcelas[1][11]
Local cLabelDoc  := ""

DEFINE FONT oFont  NAME "TIMES NEW ROMAN" SIZE 6,16 BOLD
DEFINE FONT oFont1 NAME "TIMES NEW ROMAN" SIZE 5,15 BOLD
DEFINE FONT oFont2 NAME "TIMES NEW ROMAN" SIZE 10,15 BOLD

If lUsaDisplay
	DisplayEnv(StatDisplay(), "1C" + Upper(STR0017))  
	DisplayEnv(StatDisplay(), "2E"+ STR0022) 	 
EndIf

// Dados do Cheque
DEFINE MSDIALOG oDlgGetCh FROM 12, 13 TO 270,450 TITLE STR0017 OF oDlgRapid PIXEL

@ 2,5 TO 41,205 OF oDlgGetCh PIXEL

// Valor do Cheque:
@ 10,10 SAY STR0018 of oDlgGetCh SIZE 50,9 PIXEL
@ 10,60 SAY oVlrCheq VAR Transform(nVlrCheq,PesqPict("SL1","L1_VLRTOT",14,nMoedaParc)) of oDlgGetCh FONT oFont COLOR CLR_HBLUE SIZE 55,8 PIXEL

// Data do Vencimento:
@ 23,10 SAY STR0019 OF oDlgGetCh SIZE 55,9 PIXEL
@ 23,65 SAY oDtVenc VAR dDtVenc OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 55,8 PIXEL

// Cheque:
@ 23,100 SAY STR0020 OF oDlgGetCh SIZE 25,9 PIXEL
@ 23,125 SAY oParc VAR StrZero(nParc,3) OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 25,9 PIXEL PICTURE "999"

// "de"
@ 23,140 SAY STR0021           OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 10,9 PIXEL
@ 23,160 SAY StrZero(nVezes,3) OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 25,9 PIXEL PICTURE "999"

@ 43,5  TO 105,205 OF oDlgGetCh PIXEL

// Banco:
@ 49,10 Say STR0022 OF oDlgGetCh SIZE 20,9 PIXEL
@ 48,45 MSGET oBanco VAR cBanco OF oDlgGetCh Picture PesqPict("SEF","EF_BANCO",3) SIZE 25,9 PIXEL
oBanco:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(StatDisplay(), "2E"+ STR0022), DisplayEnv(StatDisplay(), "1C" + Upper(STR0017))) ,)}  
oBanco:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0022 + " " + cBanco ),)}

// Agencia:
@ 49,75 Say STR0023 OF oDlgGetCh SIZE 30,9 PIXEL
@ 48,100 MSGET oAgencia VAR cAgencia OF oDlgGetCh Picture PesqPict("SEF","EF_AGENCIA",5) SIZE 18, 9 PIXEL
oAgencia:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0023),)}  
oAgencia:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0023 + " " + cAgencia ),)}

// Conta:
@ 49,135 Say STR0024 OF oDlgGetCh SIZE 25,7 PIXEL
@ 48,155 MSGET oConta VAR cConta OF oDlgGetCh Picture PesqPict("SEF","EF_CONTA",10) SIZE 25,7 PIXEL
oConta:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0024),)}  
oConta:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0024 + " " + cConta ),)}

// Num Cheque:
@ 66,10 Say STR0025 OF oDlgGetCh SIZE 40,9 PIXEL
@ 65,45 MSGET oCheque VAR cCheque OF oDlgGetCh Picture PesqPict("SEF","EF_NUM",15) SIZE 30, 9 PIXEL
oCheque:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0025),)}  
oCheque:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0025 + " " + cCheque ),)}

// Compensacao
@ 66,95 Say STR0061 OF oDlgGetCh SIZE 40,9 PIXEL
@ 65,140 MSGET oComp VAR cComp OF oDlgGetCh Picture PesqPict("SEF","EF_COMP",3) SIZE 25,9 PIXEL 
oComp:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0061),)}  
oComp:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0061 + " " + cComp ),)}

// RG:
If cPaisLoc == "BRA"
	@ 81,10 Say STR0026 OF oDlgGetCh SIZE 10,9 PIXEL
Else
    cLabelDoc  := AllTrim(RetTitle("A1_RG"))+":"  
	@ 81,10 Say cLabelDoc OF oDlgGetCh SIZE 10,9 PIXEL	
EndIf
@ 80,45 MSGET oRg VAR cRg OF oDlgGetCh Picture PesqPict("SEF","EF_RG",15) SIZE 40,9 PIXEL
oRg:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0026),)}  
oRg:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0026 + " " + cRg ),)}

// Telefone:
@ 81,95 Say STR0027 OF oDlgGetch SIZE 40,9 PIXEL
@ 80,140 MSGET oTelefone VAR cTelefone OF oDlgGetCh Picture PesqPict("SEF","EF_TEL",15) SIZE 40,9 PIXEL
oTelefone:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0027),)}  
oTelefone:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0027 + " " + cTelefone ),)}

// Numero de Cheque Sequencial
@ 95,100 CHECKBOX oCheckCh VAR lCheckCh PROMPT STR0028 SIZE 90,8 PIXEL ;
When Len(aCheques) > 1 OF oDlgGetCh ON CHANGE (If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0028 + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),),; 
if(lCheckCh .AND.;
nVezes <> nParc,(cCapBut2 := STR0029,;     //"&Confirma"
oButton2:cTitle := cCapBut2),(if(nParc <> nVezes,;
(cCapBut2 := STR0030,oButton2:cTitle := cCapBut2),))),;  //"&Avan‡ar >"
oButton2:Refresh()) FONT oFont1
oCheckCh:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0028  + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),)}  

//Cheque de Terceiros
@ 95,10 CHECKBOX oCheckTe VAR lCheckTe PROMPT STR0047 SIZE 90,8 PIXEL FONT oFont OF oDlgGetCh;
ON CHANGE (If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0047 + ": " + (If(lCheckTe,"<SIM>","<NAO>")) ), ))
oCheckTe:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0047 + ": " + (If(lCheckTe,"<SIM>","<NAO>"))),)}

If nCMC7CHQ == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 110,120 BUTTON oButton1 PROMPT STR0060 SIZE 40,13 PIXEL ACTION (lVolta := .T. ,;
	if(NextCheq(oCheckCh,@nParc,@lVolta,@cBanco,@cCheque,@cAgencia,;
	@cConta,@cRG,@cTelefone,@aDadosCheq,@cCapBut2,@lCheckCh,@nVezes,;
	oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
	oButton2,@lRet,@lPrimeiro,@lCheckTe,oCheckTe,cComp,oVlrCheq,;
    @nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques),,),if(nParc == 1 .AND. lPrimeiro,;
	(lRet := .F.,oDlgGetch:End()),)) OF oDlgGetCh
	oButton1:bGotFocus :={|| If (lUsaDisplay,(If(!lCheckCh .AND. nVezes <> nParc     ;
							,(DisplayEnv(StatDisplay(), "1C" + Upper(STR0073) ),DisplayEnv(StatDisplay(), "2C" + Upper(STR0074) )  );  //"Pressione a tecla <AVANCA> e preencha""os dados do proximo cheque" 
							,(DisplayEnv(StatDisplay(), "1C" + Upper(STR0075) ),DisplayEnv(StatDisplay(), "2C" + Upper(STR0076) )  );  //"Pressione a tecla <CONFIRMA> para""finalizar os dados do cheque"
							)),)  } 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 110,160 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION ( lVolta := .F.,;
	Go_Button(@cBanco,@cAgencia,@cConta,@cCheque,@aDadosCheq,@nParc,;
	oCheckCh,@lVolta,@cRG,@cTelefone,@cCapBut2,@lCheckCh,@nVezes,;
	oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
	oButton2,@lRet,@lPrimeiro,oDlgGetCh,@lCheckTe,oCheckTe,cComp,;
	oVlrCheq,@nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques)) OF oDlgGetCh
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 110,120 BUTTON oButton1 PROMPT STR0060 SIZE 40,13 PIXEL ACTION (if(nParc > 1,lVolta := .T.,lVolta := .F.),;
	lRet := .F.,oDlgGetch:End()) OF oDlgGetCh
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 110,160 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION (lVolta:=.F.,oDlgGetCh:End()) OF oDlgGetCh
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
	
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³Lj220VlSer³ Autor ³ Vendas Clientes       ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar a serie da Factura                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220B                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj220VlSer(lSeqEspecie)
Local lRet := .T.
Local aArea:=   GetArea()

DEFAULT lSeqEspecie  := .F.

DbSelectArea("SX5")
DBSetOrder(1)
If !lSeqEspecie
   DbSeek(xFilial()+"01"+cSerie)
Else 
   DbSeek(xFilial()+"AC"+"NF "+cSerie)
EndIf   
If !Found()
	Help(" ",1,"LJ010SERIE")
	lRet:=.F.
EndIf
cNumNota := AllTrim(X5Descri())

RestArea(aArea)

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Lj220Zera   ³ Autor ³ Vendas Clientes    ³ Data ³ 12/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Agrega ceros a la izquierda de la variable que se ingresa  ³±±
±±³          ³ como parametro. Para ser usada en las entradas de ciertos  ³±±
±±³          ³ campos                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  Lj220Zera()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220B                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj220Zera()
If !Empty(cNumNota)
	cNumNota := PadR( StrZero(Val(cNumNota),Len(cNumNota)) , TamSx3("F2_DOC")[1] )
Endif
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ Lj220NFisca ³ Autor ³ Vendas Clientes    ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar o n£mero da Factura                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220B                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj220NFisca()
Local lRet 		 := .T.
Local aArea		 :=   GetArea()   
Local nTamF2_DOC := TamSx3("F2_DOC")[1]		//Tamanho Nota Fiscal

cNumNota := PadR(cNumNota,nTamF2_DOC)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consiste duplicidade de digitacao de Nota Fiscal.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SF2")
DBSetOrder(1)

If Empty(cNumNota)
	Help(" ",1,"A467VAZIO")
	lRet := .F.
Else
	DbSeek(xFilial("SF2")+cNumNota+cSerie)
	If Found()
		Help(" ",1,"A467EXIT")
		lRet := .F.
	EndIf
EndIf
If lRet
	DbSelectArea("SF3")
	DBSetOrder(5)
	If DbSeek( xFilial("SF3")+cSerie+cNumNota)
		While !Eof() .AND. (xFilial("SF3")+cSerie+cNumNota) == (SF3->F3_FILIAL+SF3->F3_SERIE+SF3->F3_NFISCAL)
			If Alltrim(SF3->F3_ESPECIE) $"NF|FT"
			   If !Empty(SF3->F3_DTCANC)
			      Help(" ",1,"LJ010FISCAL")
			      lRet := .F.
				EndIf
			Endif
			SF3->(dbSkip())
		End
	EndIf
Endif
RestArea(aArea)
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Lj220ImpCli ³ Autor ³Vendas Clientes        ³ Data ³ 25/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir o codigo, descricao do cliente                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj220ImpCli(ExpO1,ExpC2,ExpC3)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Dialog onde sera apresentado o objeto                ³±±
±±³          ³ ExpC2 = Codigo do cliente                                    ³±±
±±³          ³ ExpC3 = Codigo da loja do cliente                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Venda Rapida ( LOJA220A )                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ220ImpCli( oDlg, cCodCliente, cCodLoja )
Local oFonte
Local oNome
Local nOrdCli
Local nRegCli

If ValType( cCodCliente ) <> "U" .AND. ;
   ValType( cCodLoja ) <> "U"
   
   nOrdCli := SA1->( IndexOrd() )
   nRegCli := SA1->( Recno() )

   SA1->( DBSetOrder( 1 ) )
   SA1->( DbSeek( xFilial( "SA1" ) + cCodCliente + cCodLoja ) )

   DEFINE FONT oFonte NAME "Arial" BOLD

   @ 202, 160 SAY   oNome                                               ;
              VAR   RTrim( SA1->A1_COD ) + ' - ' + RTrim( SA1->A1_NOME );
              SIZE  250,08                                              ;
              OF    oDlg                                                ;
              PIXEL                                                     ;
              FONT  oFonte                                              ;
              COLOR CLR_HBLUE

   oNome:Show()

   SA1->( IndexOrd() )
   SA1->( Recno() )

EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Lj220ImpVen ³ Autor ³Vendas Clientes        ³ Data ³ 25/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir o codigo, descricao do Vendedor                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj220ImpVen(ExpO1,ExpC2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Dialog onde sera apresentado o objeto                ³±±
±±³          ³ ExpC2 = Codigo do cliente                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Venda Rapida ( LOJA220A )                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ220ImpVen( oDlg, cCodVendedor )
Local oFonte
Local oNome
Local nOrdVen
Local nRegVen

If ValType( cCodVendedor ) <> "U"

   nOrdVen := SA3->( IndexOrd() )
   nRegVen := SA3->( Recno() )

   SA3->( DBSetOrder( 1 ) )
   SA3->( DbSeek( xFilial( "SA3" ) + cCodVendedor ) )

   DEFINE FONT oFonte NAME "Arial" BOLD

   @ 209, 160 SAY   oNome                                               ;
              VAR   RTrim( SA3->A3_COD ) + ' - ' + RTrim( SA3->A3_NOME );
              SIZE  250,08                                              ;
              OF    oDlg                                                ;
              PIXEL                                                     ;
              FONT  oFonte                                              ;
              COLOR CLR_HBLUE

   oNome:Show()

   SA3->( IndexOrd() )
   SA3->( Recno() )

EndIf

Return( Nil )
