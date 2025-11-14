#include "Rwmake.ch"
#include "KEXG040.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Cliente     ³ KODAK               ³ Responsavel ³                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Coordenador ³	    	          ³ Analista    ³ Cleber L. Souza       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa ³KEXG040              ³ data Inicio ³ 30-Agosto-2000           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivo ³ Montar Kit dos produtos na Venda Balcao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Fabio-20/04/2001                                             ³±±
±±³          ³ Utilizacao da funcao MSDecimais para definir o arredondamento³±±
±±³          ³ no que se refere a L2_VlrItem. (nDesc)                       ³±±
±±³          ³ Rodrigo-24/03/2004                                           ³±±
±±³          ³ Alterado para atualizar o aCols de acordo com o cabecalho    ³±±
±±³          ³                                                              ³±±
±±³          ³ Ronaldo - 03/06/2004 - BOPS 71817					        ³±±
±±³          ³ Retirada a verificacao do TES vazio na montagem dos KITS,    ³±±
±±³          ³ agora sempre sera considerado o TES do componente do KIT.    ³±±
±±³Alteracao ³ Danilo Calil - 13/06/06 - Bops 100344                        ³±±
±±³          ³ Trata a possibilidade de inclusao de novos campos no SL2.    ³±±
±±³          ³ Ponto de Entrada preparado para trabalhar com o template de  ³±±
±±³          ³ Otica.                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG040()

Local   nRecno      := 0
Local   aArea       := GetArea()
Local   cFatKit     := GetMv("MV_FATKITS")
Local   nVlrSinal   := 0
Local   nValnAred   := 0
Local   nTotnAred   := 0
Local   nRateio     := 0
Local   ny          := 0
Local   _nX
Local _nMoedaPrv    := 1
Local _nDecimais    := 2
Local aColsAnt      := aClone(aCols)
Local   cStatus		:= ""
Local _n
Local nInd
Local lExisteBrinde := .F.
Local aAreaSX7 := SX7->(GetArea())    
Local mkwdlg        := Nil

Private nQuantKit   := 0
Private nPrecKit    := 0
Private nQtPrKit    := 0
Private lBrinde     := .F.
Private lDescon     := .F.
Private lVlUnit     := .F.
Private nList       := 0
Private nValUni     := 0   

/* RAFAEL
If Alltrim(FunName()) == "LOJA020"
	Private nDesc      := MSDecimais(1)	// atender localizacoes Chile
	Private nMoedaCor  := 1	
ElseIf Alltrim(FunName()) == "LOJA021"	//Troca/Dev. Localizacoes
	Private nDesc      := MSDecimais(nMoedaTr)	
	Private nMoedaCor  := nMoedaTr		//Criada a variavel nMoedaCor quando for LOJA021 para ser utilizada em outras funcoes
Else
	Private nDesc      := MSDecimais( nMoedaCor ) // atender localizacoes Chile
EndIf
*/
Private nDesc       := 0 
If cPaisLoc == "CHI"
	nDesc      := MSDecimais(1)	// atender localizacoes Chile
	nMoedaCor  := 1	
Else		
	nDesc      := MSDecimais(nMoedaCor)	
End Case 
//RAFAEL

Private nSomaPA2    := 0  // Valor com promocao
Private nSoma       := 0  // Valor Sem Promocao
Private nSomaSinal  := 0
Private lDiferenca  := .T.
Private nPerDesc    := 0
Private cEnv        := Space(10)
Private cEnvVer     := Space(10)
Private cEnvtemp    := Space(10)
Private aValDesc    := {}
Private aItens      := {}
Private lPromo      := .F.
Private lCodBar     := .F.
Private nOpcoes     := 1
Private aOpcoes     := {STR001,STR002}  //"Envelope","Orcamento"
Private lPrimVez2   :=.T.
Private cProdAnt    := ""
Private cProduto    := Space(15)
Private nValDes     := 0
Private nPerDes     := 0   
//rafael
Private nPosProd    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_PRODUTO"})
Private nPosDesc    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_DESCRI"})
Private nPosQuant   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_QUANT"})
Private nposPunit   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VRUNIT"})
Private nPosPTot    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VLRITEM"})
Private nPosTes     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_TES"})  //rafael
Private nPosCF      := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_CF"})   //rafael
Private nPosUM      := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_UM"})
Private nPosLoc     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_LOCAL"}) //rafael
Private nPosIPI     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIPI"})
Private nPosICM     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALICM"})
Private nPosISS     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALISS"})
Private nPosVDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VALDESC"})
Private nPosPDESC   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_DESC"})
Private nPosBASE    := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASEICM"}) //rafael
Private nPosVEND    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_VEND"})
Private nPosTAB     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_TABELA"}) //rafael
//Private nPosGRA     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_GRADE"})   //---->rafael versao 10 não tem
Private nPosPTAB    := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_PRCTAB"}) //rafael
Private nPosEnvelo  := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_ENVELO"}) //rafael
Private nPosCliEnv  := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_CLIENV"}) //rafael
Private nPosLojEnv  := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_LOJENV"}) //rafael
Private nPosLoteCtl := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_LOTECTL"}) //rafael
Private nPosNLote   := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_NLOTE"}) //rafael
Private nPosLocaliz := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_LOCALIZ"}) //rafael
Private nPosNSerie  := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_NSERIE"}) //rafael
// V6.09 Private nPosSitua   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_SITUA"})
Private nPosKit     := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_KIT"})    //rafael
Private nPosBrin    := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BRINDE"}) //rafael
Private nPosPA2Item := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_PA2ITEM"}) //rafael
//Private nPosRtsina  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "LR_RTSINA"})
Private nPosReserva := aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_RESERVA"}) //rafael
Private nPosLojaRes := aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_LOJARES"}) //rafael
Private nPosValFre	:= aScan(aHeaderDet, { |x| Alltrim(Upper(x[2]))=="LR_VALFRE"})//rafael
Private nPosSeguro	:= aScan(aHeaderDet, { |x| Alltrim(Upper(x[2]))=="LR_SEGURO"})//rafael
Private nPosDespesa	:= aScan(aHeaderDet, { |x| Alltrim(Upper(x[2]))=="LR_DESPESA"})
Private nDescProp   := aScan(aHeaderDet, { |x| Alltrim(Upper(x[2]))=="LR_DESCPRO"})
Private nPosItem    := aScan(aHeader   , { |x| Alltrim(Upper(x[2]))=="LR_ITEM"})
Private _cItem 		:= Space(TamSx3("LR_ITEM")[1]) 
//rafael

If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela   //rafael
	Private nBasImp1 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP1"})
	Private nValImp1 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP1"})
	Private nBasImp2 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP2"})
	Private nValImp2 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP2"})
	Private nBasImp3 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP3"})
	Private nValImp3 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP3"})
	Private nBasImp4 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP4"})
	Private nValImp4 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP4"})
	Private nBasImp5 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP5"})
	Private nValImp5 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP5"})
	Private nBasImp6 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BASIMP6"})
	Private nValImp6 := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_VALIMP6"})
	Private aMoeda   := {}  //usado na funcao LjGetPreco(LOJA220B)  //rafael
	For _nX	:=	1 To MoedFin()  //A funcao MoedFin verifica que campos do arq. SM2(Moedas) 
	                            //estao habilitados para uso para determinar quantas 
	                            //moedas estao ativas no sistema
		If(!(Empty(GetMv("MV_MOEDA"+Ltrim(STR(_nX))))))
			LjCriaSimb(_nX)  //Cria o registro da moeda na tabela 24 do SX5, caso nao exista
			AAdd(aMoeda,GetMv("MV_MOEDA"+Ltrim(Str(_nX))))
		Else
			Exit
		Endif
	Next _nX		
EndIf

Private nQtBrinde   := 0
//Private mkwdlg      := Nil
Private aCloneCols  := {}
Private nNAnt       := 0
Private a,b,nZ
Private nQtProd     := 0
Private nYAnt       := 0
Private cCliNCC     := SA1->A1_COD
Private cLojNCC     := SA1->A1_LOJA
Private cNomNCC     := SA1->A1_NREDUZ
Private cCodProd    := M->LR_PRODUTO
Private nAntPro     := 0
Private lEnvelope   := .t.
Private cImFisc     := GetNewPar("MV_IMFISC","C")		 // Define Tipo de Calculo
Private lFiltraCli  := GetNewPar("MV_ENVCLIE",.T.)    // Define filtro do cliente no Envelope
Private cPromImp    := GetNewPar("MV_PROMIMP","N")    //  Verifica se aplica promocao para Envelopes Importados do Bisnet
Private lApliProm   := .T.
Private cProd,nQuant,cDescPro,nTotIt
Private lFechaTela  := .F.
Private lProduto    := .T.
Private nQtKit      := 0, nPrecTab := 0, nQtComp := 0
Private lEncotrou   := .F.
Private nNinicial   := Len(Acols)
Public  lVerProm    := .T.

If Empty(cCodProd)
	RestArea(aAreaSX7)
	Return( RetVendaAss(cCodProd) )
	//Return(cCodProd)
EndIF

//Teste para bloquear venda para clientes sem credito
If !LjCreCli(SA1->A1_COD,SA1->A1_LOJA,,,,@cStatus) .AND. !_lLibCred
	MsgInfo(OemToAnsi(cStatus),OemToAnsi(STR017))	//"Atencao!"
	If !KSenhaU(STR0158,.F.)	//"Para efetuar a venda sera necessaria a senha do Superior."
		M->LR_PRODUTO := " "
		RestArea(aAreaSX7)
		//Return(" ")
		Return( RetVendaAss(" ") )
	Else
		_lLibCred := .T.	
	EndIf
EndIf

If Subs(Alltrim(cCodProd),1,1) <> "*"
	DbSelectArea("SB1")                                                     	
	DbSetOrder(1)
	If !MsSeek(xFilial("SB1")+Alltrim(cCodProd))
		DbSelectArea("SLK")
		DbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o Item registrado esta no cadastro de Código de Barras.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MsSeek(xFilial("SLK")+cCodProd)
			lCodBar := .T.
			DbSelectArea("SB1")
			DbSetOrder(1)
			MsSeek(xFilial("SB1")+Alltrim(SLK->LK_CODIGO))
			cCodProd := SB1->B1_COD
			DbSelectArea("SB0")
			DbSetOrder(1)
			MsSeek(xFilial("SB0")+cCodProd)
		Else
			lVerProm  := .T.
			RestArea(aArea)
			//Return(" ")
			Return( RetVendaAss(" ") )
		EndIf
	EndIF
Endif

If Subs(Alltrim(cCodProd),1,1) == "*"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso selecionou um ou mais envelope(s) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lProduto := .F.
	nAntPro := N

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Sera modificada a maneira de verificar o numero ³
	//³do envelope, pois aparentemente esta as vezes,   ³
	//³gerando a informação errada                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cEnvTemp  := StrZero(Val(SubStr(AllTrim(cCodProd),2,10)),10)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso "*" acompanhado do numero de envelope³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Val(cEnvTemp) <> 0 
		DbSelectArea("PA1")
		DbSetOrder(1)
		
		If  MsSeek(xFilial("PA1") + cEnvTemp ) 
			If lFiltraCli
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o proximo envelope nao esta cancelado.³
				//³Se estiver cancedo, passa para o proximo.         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nRecno := Recno()
				While !EOF() .AND. PA1->PA1_FLGSTA=="C" .AND. PA1->PA1_ENVELO==cEnvTemp .AND.;
					PA1->PA1_CODCLI==SA1->A1_COD .AND. PA1->PA1_LOJA == SA1->A1_LOJA .AND.;
					PA1->PA1_FILIAL==xFilial("PA1")
					dbskip()
				End
				If PA1->PA1_ENVELO <> cEnvTemp .OR.  PA1->PA1_CODCLI <> SA1->A1_COD .OR. PA1->PA1_LOJA <> SA1->A1_LOJA .OR. ;
					PA1->PA1_FILIAL <> XFilial("PA1")
					DbGoto(nRecno)
	 			Endif
			Else
				nRecno:=recno()

				If PA1->PA1_ENVELO <> cEnvTemp .OR. PA1->PA1_FILIAL<>XFilial("PA1")
					DbGoto(nRecno)
	 			Endif			
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa filtro por cliente                         ³
			//³Se for um envelope com status "C" (Cancelado", sera³
			//³tratado logo abaixo                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFiltraCli
				lEncotrou := .F.
				While !EOF() .AND. PA1->PA1_ENVELO == cEnvTemp .AND. PA1->PA1_FILIAL == XFILIAL("PA1")
					If PA1->PA1_CODCLI == SA1->A1_COD  .AND. PA1->PA1_LOJA == SA1->A1_LOJA
						lEncotrou:=.T.
						Exit
					Endif
					PA1->(Dbskip())
				End
				If !lEncotrou
					MsgInfo(STR023)   //"Envelope digitado nao Pertence a este Cliente..."
					RestArea(aAreaSX7)
					//return(" ")                   
					Return( RetVendaAss(" ") )
				Endif
			Endif
			
			If PA1->PA1_FLGSTA == "P" .OR. PA1->PA1_FLGSTA == "N" .OR. !lFiltraCli
				If !lFiltraCli
					VEnvDup()
					If !(PA1->PA1_FLGSTA $ "N/P")
						//"Este envelope esta com a condicao : "+"Nesta condicao nao pode ser incluido na venda. Verifique!"
						MsgAlert(STR0152+PA1->PA1_FLGSTA+CHR(13)+STR0153)		
						RestArea(aAreaSX7)
						//Return(" ")
						Return( RetVendaAss(" ") )
               		EndIf
				Endif
				cEnv := PA1->PA1_ENVELO + Space(10 - Len(PA1->PA1_ENVELO))
				AADD(aItens,"E"+cEnv+" - "+PA1->PA1_CODCLI+PA1->PA1_LOJA)
				
				fImpOrc()
				
				aItens := {}
				
				RestArea(aArea)
				
				AjustaObjGet()
				
				
				If !KDVerItens()
					
					cProduto := " "
					aCols    := aClone(aColsAnt)
					n        := Len(aCols)
				
					aCols[Len(aCols),Len(aHeader)+1] := .T.					
					
					//oGet:oBrowse:Refresh() rafael
					Eval(bRefresh)
					
				EndIf
				RestArea(aAreaSX7)
				//Return(cProduto)
				Return( RetVendaAss(cProduto) )
				
			Else
				
				Do Case
					Case PA1->PA1_FLGSTA == "C"  //CANCELADO
						MsgAlert(STR0122)
						RestArea(aAreaSX7)
						//Return(" ")
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "R"  //CAPTADO
						MsgAlert(STR0123) 
						RestArea(aAreaSX7)
						//Return(" ")             
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "F"  //FATURADO
						MsgAlert(STR0124) 
						RestArea(aAreaSX7)
						//Return(" ")             
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "O"  //ORCADO
						MsgAlert(STR0125) 
						RestArea(aAreaSX7)
						//Return(" ")             
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "E"  //ENVIADO A TERCEIROS
						MsgAlert(STR0126) 
						RestArea(aAreaSX7)
						//Return(" ")             
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "A"  //ENVELOPE FALTANTE
						MsgAlert(STR0127) 
						RestArea(aAreaSX7)
						//Return(" ")
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "D"  //ENVELOPE EM PODUCAO
						MsgAlert(STR0128) 
						RestArea(aAreaSX7)
						//Return(" ")
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "T"   //ENTREGUE AO CLIENTE
						MsgAlert(STR0130) 
						RestArea(aAreaSX7)
						//Return(" ")
						Return( RetVendaAss(" ") )
					Case PA1->PA1_FLGSTA == "U"   //ENVELOPE REUTILIZADO
						MsgAlert(STR0131) 
						RestArea(aAreaSX7)
						//Return(" ")
						Return( RetVendaAss(" ") )
				Endcase
			EndIF
		Endif
		
		MsgInfo(STR024)	//"Envelope nao encontrado!"
		RestArea(aAreaSX7)
		//Return(" ")
		Return( RetVendaAss(" ") )
	EndIF

	If ExistBlock("KEXPG040")
		aItens := KEXPG040(SA1->A1_COD, SA1->A1_LOJA)
		
		If Len(aItens) > 0
   			fImpOrc()
  		EndIf
	Else	
		lFechaTela:=.F.
		@ 164,151 To 378,383 Dialog mkwdlg Title OemToAnsi(STR003)  //"Inclusao Envelopes"
		@ 3,4     To 29,111
		@ 30,4    To 89,111
		@ 12,10   Say OemToAnsi(STR004) Size 36,8   //"Envelope :"
		@ 12,57   Get cEnv Size 44,10 F3 "K43" Picture '@E 9999999999' Valid fInc() Object oEnv
		@ 37,9    ListBox nList Items aItens Size 97,47 Object oList
		oList:BGOTFOCUS:={||oEnv:SetFocus()}
		@ 92,55   BmpButton Type 1 Action (lFechaTela:=.T.,fImpOrc(),Close(mkwdlg)) Object oOK
		@ 92,85   BmpButton Type 2 Action (lFechaTela:=.T.,Close(mkwdlg))
		Activate  Dialog mkwdlg CENTERED VALID lFechaTela
	EndIf
	
	RestArea(aArea)
	cProduto := aCols[nAntPro,nPosProd]
	
	AjustaObjGet()
	
	If !KDVerItens()
		
		cProduto := " "
		aCols    := aClone(aColsAnt)
		n        := Len(aCols)

		aCols[Len(aCols),Len(aHeader)+1] := .T.					
		
		//oGet:oBrowse:Refresh() rafael
		Eval(bRefresh)

	EndIf
	RestArea(aAreaSX7)	 

	//Return(cProduto)
	Return( RetVendaAss(cProduto) )

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica que nao eh um envelope³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lEnvelope := .F.   
	cCodProd  := cCodProd+space(len(SB0->B0_COD)-LEN(cCodProd))
	
	DbSelectArea("PB5")
	DbSetOrder(1)
	MsSeek(xFilial("PB5")+cCodProd)
	
	If  xFilial("PB5") == PB5->PB5_FILIAL .AND. ALLTRIM(PB5->PB5_CODKIT) == ALLTRIM(cCodProd)  .AND. cFatKit == "S"
		
		cProdAnt  := cCodProd
		cProduto  := PB5->PB5_CODPRO
		lVerProm  := .F.
		nValDes   := 0
		nPerDes   := 0
		
		If !LjGetPreco( STR005,STR006, @nQuantKit, "SALARIOS",)  //"Kits","Digite a Quantidade de Kits : "
			RestArea(aAreaSX7)
			//Return(" ")
			Return( RetVendaAss(" ") )
		Endif
		
		While cProdAnt == PB5->PB5_CODKIT .AND. xFilial("PB5") == PB5->PB5_FILIAL
			
			cCodProd   := PB5->PB5_CODPRO
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			MsSeek(xFilial("SB1") +  PB5->PB5_CODPRO)
			nValUni := 0
			nPrecTab := 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aponta para Preco do Produto    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SB0")
			DbSetOrder(1)
			If MsSeek(xFilial("SB0") + PB5->PB5_CODPRO)  //Verifica se possui preco cadastrado

				nValUni := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
										// 1 - Retorna o numero da Tabela que esta sendo utilizada
										// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
			EndIf                       
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o componente do kit tem preco         ³
			//³Caso nao tenha, permite o usuario informar o preco³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  nValUni = 0
				//"Digite o Preco de Tabela do Produto","Produto : " + PB5->PB5_CODPRO  + PB5->PB5_CODPRO , @nValUni, "SALARIOS",
				IF !LjGetPreco(STR0133,STR0134 + PB5->PB5_CODPRO , @nValUni, "SALARIOS",,@_nMoedaPrv)
					RestArea(aAreaSX7)
					//Return(" ")
					Return( RetVendaAss(" ") )
				Endif
			Endif
            _nDecimais  := MsDecimais(nMoedaCor)
            nValUni     := Round(xMoeda(nValUni,_nMoedaPrv,nMoedaCor,dDataBase,_nDecimais+1),_nDecimais)
			
			nPrecTab := nValUni
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aplica desconto do KIT³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValUni := nValUni - (nValUni * (PB5->PB5_DESCON/100))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aplica Promocao - Sobre Produto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lBrinde:=.F.
			nQtComp := IIf(PB5->PB5_FIXVAR=="V",PB5->PB5_QUANT * nQuantKit,PB5->PB5_QUANT)
			aRet := KEXA640(PB5->PB5_CODPRO,nQtComp,SA1->A1_COD,SA1->A1_LOJA,nValUni,.F.)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a promocao for de desconto ou preco³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  aRet[1,1] == "D" .OR. aRet[1,1] == "V"      
				nValUni := aRet[1,2]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a promocao for brinde³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf  aRet[1,1] == "B"		
				lBrinde:=.T.
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aposo o primeiro componente do Kit adiciona nova linha³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lPrimVez2     
				AdicACols()
				N := Len(aCols)
  			EndIf
			
			lPrimVez2 := .F.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se e troca de outra Loja localizada para buscar o ³
			//³TES de entrada                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
				//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
				//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
				aColsDet[N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				//rafael
			Else
				aColsDet[N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
			EndIf

			DbSelectArea("SF4")
			DbSetOrder(1)
			MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
			
			aColsDet[N,nPosCF]  := SF4->F4_CF //rafael
			aCols[N,nPosProd]   := PB5->PB5_CODPRO     // Produto
			aCols[N,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
			aCols[N,nPosQuant]  := nQtComp           // Quantidade Digitada
			aCols[N,nPosPUnit]  := nValUni             // Valor Unitario
			aCols[N,nPosUM]     := SB1->B1_UM
			aColsDet[N,nPosLoc] := SB1->B1_LOCPAD //rafael
			If cPaisLoc <> "BRA"   //Chile - Mexico - Venezuela
				aCols[N,nPosPTot]   := Round(nValUni * aCols[N,nPosQuant],nDesc) // Arredondamento do pais
				aColsDet[N,nBasImp1] := 0
				aColsDet[N,nValImp1] := 0
				aColsDet[N,nBasImp2] := 0
				aColsDet[N,nValImp2] := 0
				aColsDet[N,nBasImp3] := 0
				aColsDet[N,nValImp3] := 0
				aColsDet[N,nBasImp4] := 0
				aColsDet[N,nValImp4] := 0
				aColsDet[N,nBasImp5] := 0
				aColsDet[N,nValImp5] := 0
				aColsDet[N,nBasImp6] := 0
				aColsDet[N,nValImp6] := 0
			Else
				aCols[N,nPosPTot]   := Round(nValUni * aCols[N,nPosQuant],2) // para o Brasil, mantem o padrao
				//aColsDet[N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
				//aColsDet[N,nPosICM] := LJ010ICMS()            //rafael
				//aColsDet[N,nPosISS] := LJ010ISS()             //rafael
			EndIf
			aCols[N,nPosVDESC]  := 0
			aCols[N,nPosPDESC]  := 0  
			If nPosVEND > 0 //rafael
				aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])
			EndIf	
			aColsDet[N,nPosLoteCtl]:= ""
			aColsDet[N,nPosNLote]  := ""
			aColsDet[N,nPosLocaliz]:= "" //rafael
			aColsDet[N,nPosNSerie] := ""

			nPrecTab := VERTAB(2) 		
			// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
			// 1 - Retorna o numero da Tabela que esta sendo utilizada
			// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"

			aColsDet[N,nPosPTAB]:= nValUni      //rafael
			//aColsDet[N,nPostab] := LJ010DisTb() //rafael
			aColsDet[N,nPosCliEnv] := ""        //rafael
			aColsDet[N,nPosLojEnv] := ""          // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
			aColsDet[N,nPosEnvelo] := ""          // 1 Grava o N.do Envelope //rafael
			aColsDet[N,nPosPA2Item]:= ""		    // Item do PA2
			aColsDet[N,nPosKit]    := "S"         // 2 Grava "S" se for Kit. //rafael
			aColsDet[N,nPosBrin]   := ""          // 3 Grava o Produto que originou com Brinde //rafael
			aColsDet[N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
			aColsDet[N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
			aColsDet[N][nPosValFre]  := 0
			aColsDet[N][nPosSeguro]  := 0
			aColsDet[N][nPosDespesa] := 0
			aColsDet[N][nDescProp]   := 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se esiver na tela de troca localizada e for troca de outra ³
			//³loja, atualiza o campo LR_ITEM                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut
				aCols[N][nPosItem]:= Soma1(IIF(N-1 > 0,aCols[N-1][nPosItem],_cItem))
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe brinde relacionado ao produto no aCols ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nInd:=1 To Len(aCols)
			
				If Left(aColsDet[nInd,nPosBrin],Len(aColsDet[nInd,nPosBrin])-1) == aCols[N,nPosProd]+StrZero(n,3)
					
					lExisteBrinde := .t.
					           _N := nInd
					
					Exit
					
				EndIf	
			Next nInd
			
			If lBrinde
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				MsSeek(xFilial("SB1")+aRet[1,3])
				
				DbSelectArea("SB0")
				DbSetOrder(1)
				MsSeek(xFilial("SB0")+aRet[1,3])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o brinde ja exista no aCols somente atualiza as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lExisteBrinde
					AdicACols()			
					_N := Len(aCols)
					
				EndIf
					
				If !aCols[n,Len(aHeader)+1]
					aCols[_N,Len(aHeader)+1] := .F.
				EndIf	
			
				
				// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
				// vazia. - Kelly Christine.
				// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
				If	Empty(aColsDet[_N,nPosTES]) //rafael
					//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
					If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
						//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
						DbSelectArea("SF4")
						DbSetOrder(1)
						MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
						//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
						aColsDet[_N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				//rafael
					Else
						aColsDet[_N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
					EndIf
				EndIf
				
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+aColsDet[_N,nPosTES]) //rafael
				
				aColsDet[_N,nPosCF]  := SF4->F4_CF   //rafael
				aCols[_N,nPosProd]   := aRet[1,3]    // Produto
				aCols[_N,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
				aCols[_N,nPosQuant]  := aRet[1,4]    // Quantidade
				aCols[_N,nPosPUnit]  := aRet[1,2]    // Valor Unitario
				aCols[_N,nPosUM]     := SB1->B1_UM
				aColsDet[_N,nPosLoc]    := SB1->B1_LOCPAD //rafael
				If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
					aCols[_N,nPosPTot]   := Round(aRet[1,2] * aCols[_N,nPosQuant], nDesc) // Arredondamento do pais
					aColsDet[_N,nBasImp1] := 0
					aColsDet[_N,nValImp1] := 0
					aColsDet[_N,nBasImp2] := 0
					aColsDet[_N,nValImp2] := 0
					aColsDet[_N,nBasImp3] := 0
					aColsDet[_N,nValImp3] := 0
					aColsDet[_N,nBasImp4] := 0
					aColsDet[_N,nValImp4] := 0
					aColsDet[_N,nBasImp5] := 0
					aColsDet[_N,nValImp5] := 0
					aColsDet[_N,nBasImp6] := 0
					aColsDet[_N,nValImp6] := 0
				Else
					nNAnt := N
					N := _N
					aCols[_N,nPosPTot]   := Round(aRet[1,2] * aCols[_N,nPosQuant],2) // manter o padrao Brasil
					//aColsDet[_N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
					//aColsDet[_N,nPosICM] := LJ010ICMS()           //rafael
					//aColsDet[_N,nPosISS] := LJ010ISS()            //rafael
					N := nNAnt
				EndIf
				aCols[_N,nPosVDESC]  := 0
				aCols[_N,nPosPDESC]  := 0
				If nPosVEND > 0 //rafael
					aCols[_N,nPosVEND]   := IIF(Empty(aCols[_N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[_N,nPosVEND])
				EndIf	
				aColsDet[_N,nPosLoteCtl]:= ""
				aColsDet[_N,nPosNLote]  := ""
				aColsDet[_N,nPosLocaliz]:= "" //rafael
				aColsDet[_N,nPosNSerie] := ""

				nPrecTab   := VERTAB(2)			    
				// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
				// 1 - Retorna o numero da Tabela que esta sendo utilizada
				// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
				
				aColsDet[_N,nPosPTAB]   := aRet[1,2] //rafael
				//aColsDet[_N,nPostab] := LJ010DisTb() //rafael
				aColsDet[_N,nPosCliEnv] := "" //rafeal
				aColsDet[_N,nPosLojEnv] := ""              // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
				aColsDet[_N,nPosEnvelo] := ""              // 1 Grava o N.do Envelope //rafael
				aColsDet[_N,nPosPA2Item]:= ""			   // Item do PA2
				aColsDet[_N,nPosKit]    := ""              // 2 Grava "S" se for Kit. //rafael
				aColsDet[_N,nPosBrin]   := PB5->PB5_CODPRO+STRZERO(N,3)+"S"	// 3 Grava o Produto que originou com Brinde //rafael
				aColsDet[_N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
				aColsDet[_N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
				aColsDet[_N][nPosValFre]  := 0
				aColsDet[_N][nPosSeguro]  := 0
				aColsDet[_N][nPosDespesa] := 0
				aColsDet[_N][nDescProp]   := 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se estiver na tela de troca localizada e for troca de outra³
				//³loja, atualiza o campo LR_ITEM                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut
					aCols[_N][nPosItem]:= Soma1(IIF(_N-1 > 0,aCols[_N-1][nPosItem],_cItem))
				EndIf
				
			ElseIf lExisteBrinde
				aColsDet[nInd,nPosBrin]   := cCodProd+STRZERO(N,3)+"N"	// 3 Grava o Produto que originou com Brinde
				aCols[nInd,Len(aHeader)+1] := .T.
				
			Endif
			
			AjustaObjGet()
			
			DbSelectArea("PB5")
			DbSkip()
			
		End
		
		If !KDVerItens()

			cProduto := " "
			aCols    := aClone(aColsAnt)
			n        := Len(aCols)

			aCols[Len(aCols),Len(aHeader)+1] := .T.					
			
			//oGet:oBrowse:Refresh() rafael
			Eval(bRefresh)
			
		EndIf
		RestArea(aAreaSX7)
		//Return(cProduto)
		Return( RetVendaAss(cProduto) )

	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se trata de um produto normal nao havera Consulta de Promocao³
		//³Pois a mesma somente ocorrega durante a digitacao da quantidade     ³
		//³neste momento o kexg050 verifica as promocoes conforme permitido    ³
		//³pelo kex680.prw.                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  !(xFilial("PB5") == PB5->PB5_FILIAL .AND. ALLTRIM(PB5->PB5_CODKIT) == ALLTRIM(cCodProd))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o Item registrado esta no cadastro de Código de Barras.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lCodBar
				lVerProm := .T.
				If nPosVEND > 0 //rafael
					aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])							
				EndIf	
			Else
				
				//Apesar do calculo de promocao estar sendo feito no KEXG050 quando e um codigo
				//de barras deve-se montar o acols, caso contrario o sistema nao valida o
				//produto
				
				lVerProm  := .F.
				// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
				// vazia. - Kelly Christine.
				// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
				If	Empty(aColsDet[N,nPosTES]) //rafael
					//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
					If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
						//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
						DbSelectArea("SF4")
						DbSetOrder(1)
						MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
						//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
						aColsDet[N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				//rafael
					Else
					
						aColsDet[N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
					EndIf					
				EndIf
				
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
				aColsDet[n,nPosCF]  := SF4->F4_CF //rafael
				aCols[n,nPosProd]   := cCodProd
				aCols[n,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
				aCols[n,nPosQuant]  := 1 * IIF(lCodBar,SLK->LK_CODIGO,1)
				aCols[n,nPosPUnit]  := VERTAB(2)    // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
				// 1 - Retorna o numero da Tabela que esta sendo utilizada
				// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
				aCols[n,nPosUM]     := SB1->B1_UM
				aColsDet[n,nPosLoc]    := SB1->B1_LOCPAD //rafael
				If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
					aCols[n,nPosPTot]   := Round(aCols[n,nPosPUnit] * aCols[n,nPosQuant], nDesc ) // Faz o arredondamento para o pais especifico
					aColsDet[N,nBasImp1] := 0
					aColsDet[N,nValImp1] := 0
					aColsDet[N,nBasImp2] := 0
					aColsDet[N,nValImp2] := 0
					aColsDet[N,nBasImp3] := 0
					aColsDet[N,nValImp3] := 0
					aColsDet[N,nBasImp4] := 0
					aColsDet[N,nValImp4] := 0
					aColsDet[N,nBasImp5] := 0
					aColsDet[N,nValImp5] := 0
					aColsDet[N,nBasImp6] := 0
					aColsDet[N,nValImp6] := 0
				Else
					aCols[n,nPosPTot]   := Round(aCols[n,nPosPUnit] * aCols[n,nPosQuant],2) // Manter o padrao do Brasil
					//aColsDet[n,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
					//aColsDet[n,nPosICM] := LJ010ICMS()           //rafael
					//aColsDet[n,nPosISS] := LJ010ISS()            //rafael
				EndIf
				aColsDet[n,nPostab]    := "1" //rafael
				aCols[n,nPosVDESC]  := 0
				aCols[n,nPosPDESC]  := 0
				If nPosVEND > 0 //rafael
					aCols[n,nPosVEND]   := IIF(Empty(aCols[n,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[n,nPosVEND])
				EndIf	
				aColsDet[n,nPosLoteCtl]:=""
				aColsDet[n,nPosNLote]  := ""
				aColsDet[n,nPosLocaliz]:= "" //rafael
				aColsDet[n,nPosNSerie] := ""
				nPrecTab   := VERTAB(2)   			 // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
				// 1 - Retorna o numero da Tabela que esta sendo utilizada
				// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
				aColsDet[N,nPosPTAB]:= aCols[n,nPosPUnit] //rafael
				aColsDet[n,nPosEnvelo] := "" //rafael
				aColsDet[N,nPosPA2Item]:= ""			   // Item do PA2
				aColsDet[n,nPosCliEnv] := "" //rafael
				aColsDet[n,nPosLojEnv] := ""
				aColsDet[n,nPosBrin]   := "" //rafael
				aColsDet[n,nPosKit]    := "" //rafael
				aColsDet[n][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
				aColsDet[n][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
				aColsDet[n][nPosValFre]  := 0
				aColsDet[n][nPosSeguro]  := 0
				aColsDet[n][nPosDespesa] := 0
				aColsDet[n][nDescProp]   := 0
										
				RestArea(aArea)
			EndIf

			If !KDVerItens()
				
				cProduto := " "
				aCols    := aClone(aColsAnt)
				n        := Len(aCols)

				aCols[Len(aCols),Len(aHeader)+1] := .T.					
				
				//oGet:oBrowse:Refresh() rafael
				Eval(bRefresh)
				    
			Else
				cProduto := cCodProd	
			EndIf
			RestArea(aAreaSX7)
			//Return(cProduto)
			Return( RetVendaAss(cProduto) )

		EndIf
		
		lVerProm  := .F.
		
		//"Digite o Preco de Tabela do Produto","Produto : " + PB5->PB5_CODPRO  + PB5->PB5_CODPRO , @nValUni, "SALARIOS",
		IF !LjGetPreco( STR005,STR006, @nQuantKit, "SALARIOS",)  //"Kits","Digite a Quantidade de Kits : "
			RestArea(aAreaSX7)
			//return(" ")
			Return( RetVendaAss(" ") )
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aponta para Desc. do Produto    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB1")
		DbSetOrder(1)
		MsSeek(xFilial("SB1") +  cCodProd)
		nValUni := 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aponta para Preco do Produto    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB0")
		DbSetOrder(1)
		If MsSeek(xFilial("SB0") + cCodProd)  //Verifica se possui preco cadastrado
	
			nValUni := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
									// 1 - Retorna o numero da Tabela que esta sendo utilizada
									// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
			
		EndIf
		// Verifica se o Produto tem preco
		// Caso nao tenha Permite o usuario informar o preco.
		If nValUni = 0
			//"Digite o Preco de Tabela do Produto","Produto : " + PB5->PB5_CODPRO  + PB5->PB5_CODPRO , @nValUni, "SALARIOS",
			IF !LjGetPreco(STR0133,STR0134 + cCodProd , @nValUni, "SALARIOS",,@_nMoedaPrv)
				RestArea(aAreaSX7)
				//Return(" ")
				Return( RetVendaAss(" ") )
			Endif
		Endif
        _nDecimais  := MsDecimais(nMoedaCor)
        nValUni     := Round(xMoeda(nValUni,_nMoedaPrv,nMoedaCor,dDataBase,_nDecimais+1),_nDecimais)
		
		//Aplica Promocao - Sobre Produto
		lBrinde:=.F.
		aRet := KEXA640(cCodProd,nQuantKit,SA1->A1_COD,SA1->A1_LOJA,nValUni,.F.)
		If  aRet[1,1] == "D" .OR. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
			nValUni := aRet[1,2]
		ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
			lBrinde:=.T.
		EndIf
		
		// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
		// vazia. - Kelly Christine.
		// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
		If	Empty(aColsDet[N,nPosTES]) //rafael
			//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
			If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
				//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
				//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
				aColsDet[N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				//rafael
			Else
				aColsDet[N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
			EndIf
		EndIf
		
		DbSelectArea("SF4")
		DbSetOrder(1)
		MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
		
		aColsDet[N,nPosCF]  := SF4->F4_CF //rafael
		aCols[N,nPosProd]   := cCodProd             // Produto
		aCols[N,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
		aCols[N,nPosQuant]  := nQuantKit            // Quantidade
		aCols[N,nPosPUnit]  := nValUni              // Valor Unitario
		aCols[N,nPosUM]     := SB1->B1_UM
		aColsDet[N,nPosLoc]    := SB1->B1_LOCPAD //rafael
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
			aCols[N,nPosPTot]   := Round(nValUni * aCols[N,nPosQuant], nDesc ) // Fazer o arredondamento para o pais
			aColsDet[N,nBasImp1] := 0
			aColsDet[N,nValImp1] := 0
			aColsDet[N,nBasImp2] := 0
			aColsDet[N,nValImp2] := 0
			aColsDet[N,nBasImp3] := 0
			aColsDet[N,nValImp3] := 0
			aColsDet[N,nBasImp4] := 0
			aColsDet[N,nValImp4] := 0
			aColsDet[N,nBasImp5] := 0
			aColsDet[N,nValImp5] := 0
			aColsDet[N,nBasImp6] := 0
			aColsDet[N,nValImp6] := 0
		Else
			aCols[N,nPosPTot]   := Round(nValUni * aCols[N,nPosQuant],2) // manter o padrao do Brasil
			//aColsDet[N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
			//aColsDet[N,nPosICM] := LJ010ICMS()           //rafael
			//aColsDet[N,nPosISS] := LJ010ISS()
		EndIf
		aCols[N,nPosVDESC]  := 0
		aCols[N,nPosPDESC]  := 0
		If nPosVEND > 0 //rafael
			aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])
		EndIf	
		aColsDet[N,nPosLoteCtl]:= ""
		aColsDet[N,nPosNLote]  := ""
		aColsDet[N,nPosLocaliz]:= ""
		aColsDet[N,nPosNSerie] := ""
		nPrecTab   := VERTAB(2) 	 // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
		// 1 - Retorna o numero da Tabela que esta sendo utilizada
		// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
		
		aColsDet[N,nPosPTAB]    := nValUni      //rafael
		//aColsDet[N,nPostab]     := LJ010DisTb() //rafael
		aColsDet[N,nPosEnvelo]  := "" //rafael
		aColsDet[N,nPosPA2Item] := ""			   // Item do PA2
		aColsDet[N,nPosCliEnv]  := "" //rafael
		aColsDet[N,nPosLojEnv]  := "" //rafael
		aColsDet[N,nPosKit]     := "S"  // Grava "S" se for Kit. //rafael
		aColsDet[N][nPosReserva]:= Space(TamSx3("L2_RESERVA")[1])
		aColsDet[N][nPosLojaRes]:= Space(TamSx3("L2_LOJARES")[1])
		aColsDet[N][nPosValFre] := 0
		aColsDet[N][nPosSeguro] := 0
		aColsDet[N][nPosDespesa]:= 0
		aColsDet[N][nDescProp]  := 0			
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe brinde relacionado ao produto no aCols ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd:=1 To Len(aCols)
			
			If Left(aColsDet[nInd,nPosBrin],Len(aColsDet[nInd,nPosBrin])-1) == aCols[N,nPosProd]+StrZero(n,3)
					
				lExisteBrinde := .t.
				           _N := nInd
				Exit
			EndIf	
		Next nInd
					
		If lBrinde
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			MsSeek(xFilial("SB1")+aRet[1,3])
			
			DbSelectArea("SB0")
			DbSetOrder(1)
			MsSeek(xFilial("SB0")+aRet[1,3])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o brinde ja exista no aCols somente atualiza as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lExisteBrinde
				AdicACols()
				_N := Len(aCols)
					
			EndIf
					
			If !aCols[n,Len(aHeader)+1]
					aCols[_N,Len(aHeader)+1] := .F.
			EndIf	
			
			// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
			// vazia. - Kelly Christine.
			// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
			If	Empty(aColsDet[_N,nPosTES]) //rafael
				//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
				If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
					//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
					DbSelectArea("SF4")
					DbSetOrder(1)
					MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
					//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
					aColsDet[_N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				 //rafael
				Else
					aColsDet[_N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
				Endif
			EndIf
			
			DbSelectArea("SF4")
			DbSetOrder(1)
			MsSeek(xFilial("SF4")+aColsDet[_N,nPosTES]) //rafael

			aColsDet[_N,nPosCF]  := SF4->F4_CF //rafael
			aCols[_N,nPosProd]   := aRet[1,3]    // Produto
			aCols[_N,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
			aCols[_N,nPosQuant]  := aRet[1,4]    // Quantidade
			aCols[_N,nPosPUnit]  := aRet[1,2]    // Valor Unitario
			aCols[_N,nPosUM]     := SB1->B1_UM
			aColsDet[_N,nPosLoc]    := SB1->B1_LOCPAD //rafael
			If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
				aCols[_N,nPosPTot]   := Round(aRet[1,2] * aCols[_N,nPosQuant], nDesc ) // Arredondar de acordo com o pais
				aColsDet[_N,nBasImp1] := 0
				aColsDet[_N,nValImp1] := 0
				aColsDet[_N,nBasImp2] := 0
				aColsDet[_N,nValImp2] := 0
				aColsDet[_N,nBasImp3] := 0
				aColsDet[_N,nValImp3] := 0
				aColsDet[_N,nBasImp4] := 0
				aColsDet[_N,nValImp4] := 0
				aColsDet[_N,nBasImp5] := 0
				aColsDet[_N,nValImp5] := 0
				aColsDet[_N,nBasImp6] := 0
				aColsDet[_N,nValImp6] := 0
			Else
				nNAnt := N
				N := _N			
				aCols[_N,nPosPTot]   := Round(aRet[1,2] * aCols[_N,nPosQuant],2) // manter o padrao do Brasil
				//aColsDet[_N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
				//aColsDet[_N,nPosICM] := LJ010ICMS()           //rafael
				//aColsDet[_N,nPosISS] := LJ010ISS()            //rafael
				N := nNAnt
			EndIf
			aCols[_N,nPosVDESC]  := 0
			aCols[_N,nPosPDESC]  := 0
			If nPosVEND > 0 //rafael
				aCols[_N,nPosVEND]   := IIF(Empty(aCols[_N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[_N,nPosVEND])
			EndIf	
			aColsDet[_N,nPosLoteCtl]:= ""
			aColsDet[_N,nPosNLote]  := ""
			aColsDet[_N,nPosLocaliz]:= ""
			aColsDet[_N,nPosNSerie] := ""
			nPrecTab   := VERTAB(2)				// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
			// 1 - Retorna o numero da Tabela que esta sendo utilizada
			// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
			
			aColsDet[_N,nPosPTAB]    := aRet[1,2]    //rafael
			//aColsDet[_N,nPostab]     := LJ010DisTb() //rafael
			aColsDet[_N,nPosCliEnv]  := "" //rafael
			aColsDet[_N,nPosLojEnv]  := ""
			aColsDet[_N,nPosEnvelo]  := ""               // 1 Grava o N.do Envelope //rafael
			aColsDet[_N,nPosPA2Item] := ""			   // Item do PA2
			aColsDet[_N,nPosKit]     := ""               // 2 Grava "S" se for Kit. //rafael
			aColsDet[_N,nPosBrin]    := PB5->PB5_CODKIT+STRZERO(N,3)+"S"	// 3 Grava o Produto que originou com Brinde //rafael
			aColsDet[_N][nPosReserva]:= Space(TamSx3("L2_RESERVA")[1])
			aColsDet[_N][nPosLojaRes]:= Space(TamSx3("L2_LOJARES")[1])
			aColsDet[_N][nPosValFre] := 0
			aColsDet[_N][nPosSeguro] := 0
			aColsDet[_N][nPosDespesa]:= 0
			aColsDet[_N][nDescProp]  := 0

			//Se estiver na tela de troca localizada e for troca de outra loja
			//atualiza o campo LR_ITEM
			If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut
				aCols[_N][nPosItem]:= Soma1(IIF(_N-1 > 0,aCols[_N-1][nPosItem],_cItem))
			EndIf
						
		ElseIf lExisteBrinde
			aColsDet[nInd,nPosBrin]   := cCodProd+STRZERO(N,3)+"N"	// 3 Grava o Produto que originou com Brinde
			aCols[nInd,Len(aHeader)+1] := .T.
			
		Endif
		
		AjustaObjGet()
		
		RestArea(aArea)

		If !KDVerItens()
			
			cProduto := " "
			aCols    := aClone(aColsAnt)
			n        := Len(aCols)

			aCols[Len(aCols),Len(aHeader)+1] := .T.					
			
			//oGet:oBrowse:Refresh() rafael
			Eval(bRefresh)
	
		Else
			cProduto := cCodProd	
		EndIf
		RestArea(aAreaSX7)
		//Return(cProduto)
		Return( RetVendaAss(cProduto) )

	EndIf
	
EndIf

RestArea(aArea)
//Return
Return( RetVendaAss(" ") )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINC      º Autor ³ Cleber L. Souza    º Data ³  10/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca numero do Envelope                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fInc()
          
Local nW         

If !Empty(cEnv)
	
	cEnv := StrZero(Val(SubStr(Trim(cEnv),1,10)),10)
	DbSelectArea("PA1")
	DbSetOrder(1)
	//Se lFiltraCli esta .T. somente pesquisa envelopes do cliente em uso
	If lFiltraCli
		MsSeek(xFilial()+cEnv+SA1->A1_COD+SA1->A1_LOJA)
	Else	//Caso contrario pesquisa apenas pelo numero do Envelope e verifica se existem envelopes duplicados
		MsSeek(xFilial()+cEnv)
		VEnvDup()		//Verifica se existem envelopes duplicados
	EndIf
	
	// Caso o parametro lfitracli esta .T. somente passa Envelopes do Cliente
	If (PA1->PA1_CODCLI <> cCliNCC .OR. PA1->PA1_LOJA <> cLojNCC)  .AND. lFiltraCli
		// STR023 "Envelope digitado nao Pertence a este Cliente..."
		MsgInfo(STR023)
		//Se excluir a linha do aCols, ao digitar o envelope correto a primeira linha aparece deletada
		return(.f.)
	Endif
	
	If PA1->PA1_FLGSTA == "P" .OR. PA1->PA1_FLGSTA == "N"
		
	Else
		MsgAlert(OemToAnsi(STR018))  //"Este Envelope nao pode ser faturado.Verifique sua Situacao!"
		oList:Refresh()
		cEnv :=Space(10)
		oEnv:Refresh()
		Return(.F.)
	EndIf
	
	For nW:=1 to Len(aItens)
		If PA1->PA1_ENVELO == SubStr(aItens[nW],2,10) .AND. (PA1->PA1_CODCLI+PA1->PA1_LOJA) == SubStr(aItens[nW],15,8)
			MsgAlert(STR007 + ALLTRIM(cEnv) + STR008)
			//"O Envelope/Orcamento " + ALLTRIM(cEnv) + " ja foi incluido."
			Return(.f.)
		EndIF
	Next nW
	
	If nOpcoes == 1
		DbSelectArea("PA1")
		AADD(aItens,"E"+cEnv+" - "+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		nList++
		ObjectMethod(oList,"SetItems(aItens)")
		oList:Refresh()
		cEnv :=Space(10)
		oEnv:Refresh()
	Else
		AADD(aItens,cEnv)
		nList++
		ObjectMethod(oList,"SetItems(aItens)")
		oList:Refresh()
		cEnv :=Space(10)
		oEnv:Refresh()
	EndIF
	
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fImpOrc   º Autor ³ Cleber             º Data ³  10/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta Envelope			                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³20/09/05³003059³Efetua a delecao do item se o valor do    ³±±
±±³            ³        ³200500³sinal for igual ou a menor do preco de    ³±±
±±³            ³        ³      ³venda (Por conceito).                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/

Static Function fImpOrc()

Local lValEnv   :=.T.
Local lEnvVal   :=.T.
Local cCodSin   := GetMV("MV_SINAPRO") + Space(15-Len(GetMV("MV_SINAPRO")))
Local nFator    := 0
Local nTotGerSin:= 0
Local cProdArr
Local cTesArr
Local _nX       := 0
Local nExcl     := 0
Local aCopAcols :={}
Local _lAplic   := .F.
Local aVlrProm  := {}
Local lExcAcols := .F.
Local lSinalPg  := .F.
Local nPA2_RTSINA :=0 
Local nPrTabela :=0  
Local nMaxDesc  := 0
Local nValor    := 0              
Local aNovoValor  := {}
Local nPosEnv   := 0    
Local lDifArred  := .F.  //Diferenca de arredondamento considerando MV_IMFISC = D(rateio no valor do item)
Local _nTotItens := 0
Local _lFatBat   := .F.
Local _n
Local nInd
Local lExisteBrinde := .F.
Local lDevolve := .F.              
Local lDevAnticipo := .F.	
Local xi

For xi:=1 to Len(aItens)
	
	lValEnv := VerItens(xi)	//Verifica se o Envelope ja foi incluido na venda
	                            '
	If !lValEnv   //Se o envelope ja foi incluido na Venda
		aCols[N,Len(aHeader)+1] := .T.     //Apaga a linha do aCols
		Loop
	EndIf
	
	lEnvVal := VerVal(xi)    //Verifica se existem itens com valor igual a Zero no Envelope
	If !lEnvVal
		aCols[N,Len(aHeader)+1] := .T.     //Apaga a linha do aCols
		Loop
	EndIf
	
	AADD(aBalcItens,aItens[xi])
	lVerProm    := .F.
	DbSelectArea("PA1")
	DbSetOrder(1)
	MsSeek(xFilial("PA1")+SubStr(aItens[xi],2,10)+SubStr(aItens[xi],15,8) )
	lApliProm := .T.
	
	//Verifica se aplica promocao para Envelopes Importados

	If Upper(Alltrim(cPromImp)) == "S"
		DbSelectArea("PA5")
		DbSetOrder(1)
		If MsSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			If PA5->PA5_STATUS == "I"
				lApliProm := .F.
			EndIf
		EndIf
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O if abaixo e utilizado apenas para opcao do "D|E" onde        ³
	//³o sinal e rateado entre os itens so que antes de ratear preciso³
	//³saber o valor unitario do envelope levando em conta a          ³
	//³promocao depois eu aplico o sinal verificando antes se         ³
	//³o sinal nao e maior ou igual ao valor da venda.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³So para entender o que ocorre aqui e o seguinte,  ³
	//³Esta Rotina e rodada duas vezes a primeira pega os³
	//³valores que daram para analize dai por diante de  ³
	//³maos destes valores e tomada decisoes.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	
	nRateio    := PA1->PA1_SINAL
	aNovoValor := {}
	nSomaPA2   := 0
	nSoma      := 0
	nMaxDesc   := 0
	nValor     := 0
	aVlrProm	  := {}
	lExcAcols  := .F.   // Controla de iremos utilizar rotinas de arredondamento
	lSinalPg   := .F.   // Controla se o cliente pagou o sinal
	nTotGerSin := 0
   _lAplic	  := .F.
	nPA2_RTSINA:= 0
	
	// Antes de trabalhar com o parametro D e E e importante
	// Termos certeza que o valor do sinal foi pago.
	If ALLTRIM(cIMFISC) $ "D|E|F|A"  .AND.  PA1->PA1_SINAL <> 0
		DbSelectArea("SA1")
	    DbSetOrder(1)
	    If MsSeek(xFilial("SA1")+PA1->PA1_CODCLI+PA1->PA1_LOJA)
	       _lFatBat  := SA1->A1_FATBAT == "S"
	    EndIf   
        
        If !_lFatBat
		   DbSelectArea("SL1")
		   DbSetOrder(1)
		   If MsSeek(xFilial("SL1")+PA1->PA1_NUM)
			  If !Empty( SL1->L1_DOC )
				lSinalPg := .T.
			  Endif
		   Endif
		   If !lSinalPg .OR. AllTrim(SL1->L1_STATUS) == "D"
		      nPosEnv  := Ascan(aBalcItens,{|x| Substr(x,2,10) == PA1->PA1_ENVELO .AND.;
		                     Substr(x,15,8) == PA1->PA1_CODCLI+PA1->PA1_LOJA})		   		
				If nPosEnv  > 0
		    	     ADel(aBalcItens,nPosEnv)
			    	 ASize(aBalcItens, Len(aBalcItens)-1)									      
				EndIf

				lDevolve := .t.				
                       
			Else

			   	DbSelectArea("SL2")
				DbSetOrder(1)
			   
			   	MsSeek(xFilial("SL2")+PA1->PA1_NUM)
               
				While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+PA1->PA1_NUM

					If 	(	SL2->L2_PRODUTO+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV ==; 
							cCodSin+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA ) .AND.;
						(	SL2->L2_STATUS == "D"	)
	
						lDevolve := .t.				
						
						Exit
						
					EndIf
					
					dbSkip()
					
				End
											
			EndIf
			
		    If lDevolve
		      MsgStop(STR0159 + chr(13) + ;  //"Nao e possivel faturar o envelope!"
		              STR0160+PA1->PA1_NUM+IIf(!lSinalPg,STR0161,STR0164))  //"O orcamento do sinal(Num. "<>##") nao foi finalizado."###") esta com status Devolvido"
		      Return(.F.)
		   EndIf		   
		//Se cliente e faturamento em batch, naum verifica orcamento porque naum eh gerado
		Else 
		   lSinalPg  := .T.      
		EndIf   
	Endif
		
	If ALLTRIM(cIMFISC) $ "D|E"  .AND. lSinalPg
		DbSelectArea("PA2")
		DbSetOrder(1)
		If MsSeek(xFilial("PA2")+SubStr(aItens[xi],2,10)+SubStr(aItens[xi],15,8) )
			cProduto := PA2->PA2_PRODUT
			While PA2->PA2_ENVELO==SubStr(aItens[xi],2,10) .AND. (PA2->PA2_CLIENT+PA2->PA2_LOJA)==SubStr(aItens[xi],15,8);
				.AND. PA2->PA2_FILIAL == xFilial("PA2")
				
				cCodProd   := PA2->PA2_PRODUT
				nValUni    := PA2->PA2_VRUNIT // Valor Unitario sem Promocao
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				MsSeek(xFilial("SB1") +  cCodProd)
				
				DbSelectArea("SB0")
				DbSetOrder(1)
				MsSeek(xFilial("SB0") + cCodProd)
				
				
				// No parametro "D e E" a janela de promocao somente deve abrir uma
				// unica vez por este motivo o conteudo do kexa640 e armazenado em
				// uma matriz que sera utilizado da proxima vez.
				
				lBrinde:=.F.
				If lApliProm
					aRet := KEXA640(cCodProd,PA2->PA2_QUANT,SA1->A1_COD,SA1->A1_LOJA,nValUni,.T.)
					If  aRet[1,1] == "D" .OR. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
						nValUni := aRet[1,2]
					ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
						lBrinde:=.T.
					EndIf
				Endif
				AADD(aVlrProm,{nValUni,aRet[1,1],aRet[1,2],aRet[1,3],aRet[1,4]})
				
				// Somatoria do PA2 abatido a promocao
				// E o Valor Sem promocao (Logo tenho os 2 valores com promocao e sem Promocao)
				// O motivo e que se houver divergencia entre os dois valores sera necessario
				// refazer o calculo.
				// Somente valida quando ha Promocao
				
				nSomaPA2 := nSomaPA2 + (nValUni  * PA2->PA2_QUANT)
				nSoma    := nSoma    + (PA2->PA2_VRUNIT * PA2->PA2_QUANT)
				
				
				If cImFisc == "E" 					// cImFisc == "E" - Lanca como desconto
					If cPaisLoc == "BRA"
					   nMaxDesc := NoRound((nValUni-0.01) * PA2->PA2_QUANT,2) // Valor Total-0.01 x Quantidade
					Else 
					   nMaxDesc := nValUni * PA2->PA2_QUANT
					EndIf   
					nValor   := 0
					
					if nRateio <> 0                // nRateio e o Valor total do sinal
						if nRateio > nMaxDesc
							nValor  := nMaxDesc
							nRateio := nRateio - nMaxDesc
						ElseIF nRateio <= nMaxDesc
							nValor  := nRateio
							nRateio := 0
						Endif
					Endif
					AADD(aNovoValor,nValor)         // Neste caso carrega o valor do desconto
					// Ja com Promocao abatida
					
				ElseIF  cImFisc == "D" 					// cImFisc == "D" - Lanca no valor unitario
					
					
					nFator := 1- (PA1->PA1_SINAL / nSomaPa2 )
					
					nValuni := NoRound(nValUni * nFator )
					
					nTotIt          := Round(nValUni * PA2->PA2_QUANT ,2)
					nTotGerSin      := nTotGerSin + nTotIt
					
					If (ROUND(nValUni,2) <= 0 .OR. nTotIt <= 0) .AND. (Empty(PA2->PA2_BRINDE) .AND. cPaisLoc <> "SAL")
						_lAplic := .T.
						nValUni := 0.01
						nTotIt  := 0.01
					Endif
					
					nRateio   := 0
					AADD(aNovoValor,nValUni)        // Neste caso carrega o Valor Unitario

				Endif
				
				PA2->(Dbskip())
				
			End
		
		Endif
		
		// Checa se houve problemas de arredondamento caso.
		// Caso tenha ocorrido deleta todos os itens e lanca o produto arredondamento
		
		// Motivos do Problema Arredondamento
		// Caso Parametro cImfisc == "E" o valor total da venda se aproxima muito do
		//                               valor do sinal. Este parametro e o que menos
		//                               ira dar problemas de arredondamento.
		
		if nRateio <> 0           						  // Nao conseguiu ratear todo o sinal
			nRateio  :=  nSomaPa2 - PA1->PA1_SINAL  // Diferenca a ser Paga.
			lExcAcols  := .T.      				     // Logo Apaga todos os lancamentos e Lanca o
		Endif                     						  // Produto arredondamento.
		
		
		If nSomaPA2 <= PA1->PA1_SINAL  // NsomaPa2 e o valor menos a promocao
			
			If nSomaPA2 == PA1->PA1_SINAL
				MsgInfo(STR0137+chr(13)+;
				STR0138+chr(13)+;
				STR0139+chr(13)+;
				STR0140)
				
				lExcAcols  := .T.      				     // Logo Apaga todos os lancamentos e Lanca o
				
			else		
				If MsgYesNo(STR0154+PA1->PA1_ENVELO+CHR(13)+STR0155+GetMv("MV_SIMB1")+" "+;
					Alltrim(TRANSFORM(PA1->PA1_SINAL - nSomaPA2,"@E 999,999.99"))+STR0156+CHR(13)+CHR(13)+STR0157)					
					
					//Soma o valor que sobrou do sinal na variavel de controle
					_nKodCre    := _nKodCre + (PA1->PA1_SINAL - nSomaPA2)

					//Adiciona na matriz o envelope que devera ser baixado como Entregue (T)					
					AADD(_aBxEnve,{PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA})
					
				EndIf

				lExcAcols  := .T.      				     // Logo Apaga todos os lancamentos e Lanca o
				
			Endif
		Endif
	Endif
	
	
	
	nValor       := 0
	nTotGerSin   := 0
	DbSelectArea("PA2")
	DbSetOrder(1)
	If MsSeek(xFilial("PA2")+SubStr(aItens[xi],2,10)+SubStr(aItens[xi],15,8) )
		cProduto := PA2->PA2_PRODUT
		
		While PA2->PA2_ENVELO==SubStr(aItens[xi],2,10) .AND. (PA2->PA2_CLIENT+PA2->PA2_LOJA)==SubStr(aItens[xi],15,8);
			.AND. PA2->PA2_FILIAL == xFilial("PA2")
			
			cCodProd   := PA2->PA2_PRODUT
			nValUni    := PA2->PA2_VRUNIT
			nValor     := nValor + 1
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			MsSeek(xFilial("SB1") +  cCodProd)
			
			DbSelectArea("SB0")
			DbSetOrder(1)
			MsSeek(xFilial("SB0") + cCodProd)
			
			
			lBrinde:=.F.
			
			IF ALLTRIM(cIMFISC) $ "D"  .AND.  lSinalPg
				
				// Neste caso o valor unitario ja foi aplicado o sinal e a promocao.
				nValUni := aVlrProm[nValor,1]
				ARET :={}
				AADD(ARET,{aVlrProm[nValor,2],aVlrProm[nValor,3],aVlrProm[nValor,4],aVlrProm[nValor,5]})
				If  aRet[1,1] == "B"		//Se a promocao for de brinde
					lBrinde:=.T.
				EndIf

				nFator := 1- (PA1->PA1_SINAL / nSomaPa2 )
					
				nValuni := NoRound(nValUni * nFator )
					
				nTotIt          := Round(nValUni * PA2->PA2_QUANT ,2)
				nTotGerSin      := nTotGerSin + nTotIt
					
            // Aplica o sinal caso o valor unitario  e o PaisLoc <> de ( El Salvador e Guatemala ) e nao seja brinde.
				If (ROUND(nValUni,2) <= 0 .OR. nTotIt <= 0) .AND. (Empty(PA2->PA2_BRINDE) .AND. !cPaisLoc $ ("SAL|GUA|NIC") )
					_lAplic := .T.
					nValUni := 0.01
					nTotIt  := 0.01
				Endif

	
			ElseIF ALLTRIM(cIMFISC) == "E" .AND. lSinalPg
				
				
				// Nesta caso ja foi aplicado o valor da promocao
				// foi aplicado antes avitando que a tela seja aberta duas vezes
				// visto o valor do sinal vir como desconto.
				nValUni := aVlrProm[nValor,1]
				ARET :={}
				AADD(ARET,{aVlrProm[nValor,2],aVlrProm[nValor,3],aVlrProm[nValor,4],aVlrProm[nValor,5]})
				If  aRet[1,1] == "B"		//Se a promocao for de brinde
					lBrinde:=.T.
				EndIf
				
				nPA2_RTSINA := 0
				
				nPA2_RTSINA :=  IIF(Len(aNovoValor)=0,0,aNovoValor[nValor])
				
			Else
				
				cCodProd   := PA2->PA2_PRODUT
				nValUni    := PA2->PA2_VRUNIT // Valor Unitario sem Promocao

				// Para todos os parametros # de "D e E pagos".
				// o Pagametro "D e E com sinal pago e tratado acima.
				If lApliProm
					aRet := KEXA640(cCodProd,PA2->PA2_QUANT,SA1->A1_COD,SA1->A1_LOJA,nValUni,.T.)
					If  aRet[1,1] == "D" .OR. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
						nValUni := aRet[1,2]
					ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
						lBrinde:=.T.
					EndIf
				Endif
				
			Endif
			
         // O valor unitario  recebe .01 caso o PaisLoc <> de ( El Salvador e Guatemala ) e nao tenha brinde.
			If nValUni <= 0 .AND. (Empty(PA2->PA2_BRINDE) .AND. !cPaisLoc $ ("SAL|GUA|NIC") )   // Apenas por seguranca o parametro D e E ja trata estes casos.
				nValUni := .01
			Endif
			
			nPrTabela := nValUni                                                  // Preco de Tabela
			If cPaisLoc == "BRA"
			   nTotIt    := NOROUND(nValUni * PA2->PA2_QUANT,2)                     // Valor total do Item
			   nValUni   := NOROUND(((nTotIt - nPA2_RTSINA) / PA2->PA2_QUANT),2)  // Valor Unitario menos Desconto
			Else    
			   nTotIt    := Round(nValUni * PA2->PA2_QUANT,2)                     
			   nValUni   := Round((nTotIt - nPA2_RTSINA)/PA2->PA2_QUANT,2)
			EndIf   			
			
			If !lPrimVez2     //Apos o primeiro componente do Kit adiciona nova linha
				AdicACols()
				N         := Len(aCols)
			EndIf
			lPrimVez2 := .F.     
			
			//rafael  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicializa aColsDet e MaFisAdd.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AddMatxFis(cCodProd, PA2->PA2_QUANT, nValUni, nTotIt )
			//rafael					   

			//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
			If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
				//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
				//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
				aColsDet[N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))	//rafael			
			Else
				// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
				aColsDet[N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
			EndIf
					
			DbSelectArea("SF4")
			DbSetOrder(1)
			MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
			
			aColsDet[N,nPosCF]  := SF4->F4_CF //rafael
			aCols[N,nPosProd]   := cCodProd               // Produto
			aCols[N,nPosDesc]   := Substr(Alltrim(PA1->PA1_ENVELO)+ "-" + SB1->B1_DESC,1,15)
			aCols[N,nPosQuant]  := PA2->PA2_QUANT         // Quantidade
			aCols[N,nPosPUnit]  := nValUni                // Valor Unitario
			
			
			// Efetua a delecao do item, se tiver brinde o mesmo sera tambem deletado
			// e logo abaixo sera lancado um produto arredondamento com a diferenca
			// a ser paga !
			// Houve uma Diferenca, ou seja, o total a pagar esta muito proximo
			// do valor do sinal logo iremos deletar todo o acols e apenas
			// lancar um produto com a diferenca a ser paga pelo cliente ou outro
			// caso e quando o valor do sinal for igual ou a menor do preco de
			// venda
			If ((cImFisc $ "D|E" .AND. lExcAcols .AND. lSinalPg) .OR. (aCols[N,nPosPUnit] <= 0 .AND. Empty(PA2->PA2_BRINDE))) .AND. (PA1->PA1_SINAL <= nSomaPA2)
				aCols[N,Len(aHeader)+1] := .T.
			Endif
			
			
			aCols[N,nPosVDESC]  := 0
			aCols[N,nPosPDESC]  := 0
			
			If ALLTRIM(cIMFISC) $ "E"  .AND.  lSinalPg
				aCols[N,nPosVDESC]  := nPA2_RTSINA
				aCols[N,nPosPDESC]  := ((aCols[N,nPosVDESC] * 100) / nTotIt)
				If cPaisLoc == "BRA"
				   aCols[N,nPosPDESC]  := IIF(aCols[N,nPosPDESC] > 99.99,99.99,aCols[N,nPosPDESC])
				EndIf   
			Endif
			
			aCols[N,nPosUM]     := SB1->B1_UM
			aColsDet[N,nPosLoc] := SB1->B1_LOCPAD //rafael
			If nPosVEND > 0  //rafael
				aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])
			EndIf	
			aColsDet[N,nPosLoteCtl]:= ""
			aColsDet[N,nPosNLote]  := ""
			aColsDet[N,nPosLocaliz]:= ""
			aColsDet[N,nPosNSerie] := ""
			aColsDet[N,nPosPTAB]:= nPrTabela    //rafael
			//aColsDet[N,nPostab] := LJ010DisTb() //rafael
			aColsDet[N,nPosCliEnv] := PA1->PA1_CODCLI //rafael
			aColsDet[N,nPosLojEnv] := PA1->PA1_LOJA   // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
			aColsDet[N,nPosEnvelo] := PA1->PA1_ENVELO // 1 Grava o N.do Envelope //rafael
			aColsDet[N,nPosPA2Item]:= PA2->PA2_ITEM   // Item do PA2
			aColsDet[N,nPosKit]    := ""               // 2 Grava "S" se for Kit. //rafael
			//Verifica se esta incluindo um envelope de cliente faturamento em batch que ja tenha o brinde
			//adicionado na precificacao
			If !Empty(PA2->PA2_BRINDE) .AND. SA1->A1_FATBAT == "S"
				If N - 1 > 0	//verifica se pode usar o item anterior
					aColsDet[N,nPosBrin]   := aCols[(N-1),nPosProd]+STRZERO((N-1),3)+"S"
				EndIf	
			Else
				aColsDet[N,nPosBrin]   := ""               // 3 Grava o Produto que originou com Brinde			
			EndIf	
			If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
				aCols[N,nPosPTot] := Round(nTotIt - aCols[N,nPosVDESC] ,nDesc)
				aColsDet[N,nBasImp1] := 0
				aColsDet[N,nValImp1] := 0
				aColsDet[N,nBasImp2] := 0
				aColsDet[N,nValImp2] := 0
				aColsDet[N,nBasImp3] := 0
				aColsDet[N,nValImp3] := 0
				aColsDet[N,nBasImp4] := 0
				aColsDet[N,nValImp4] := 0
				aColsDet[N,nBasImp5] := 0
				aColsDet[N,nValImp5] := 0
				aColsDet[N,nBasImp6] := 0
				aColsDEt[N,nValImp6] := 0
				_nTotItens        += aCols[N,nPosPTot]
			Else
				aCols[N,nPosPTot]   := nTotIt - aCols[N,nPosVDESC]	//Round(nValUni * aCols[N,nPosQuant],2)
				//aColsDet[N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
				//aColsDet[N,nPosICM] := LJ010ICMS()           //rafael
				//aColsDet[N,nPosISS] := LJ010ISS()			  //rafael
			EndIf                     
			aColsDet[n][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
			aColsDet[n][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
			aColsDet[n][nPosValFre]  := 0
			aColsDet[n][nPosSeguro]  := 0
			aColsDet[n][nPosDespesa] := 0
			aColsDet[n][nDescProp]   := 0
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe brinde relacionado ao produto no aCols ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nInd:=1 To Len(aCols)
			
				If Left(aColsDet[nInd,nPosBrin],Len(aColsDet[nInd,nPosBrin])-1) == aCols[N,nPosProd]+StrZero(n,3)
					
					lExisteBrinde := .t.
					           _N := nInd
					
					Exit
					
				EndIf	
			Next nInd
						
			If lBrinde
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				MsSeek(xFilial("SB1")+aRet[1,3])
				
				DbSelectArea("SB0")
				DbSetOrder(1)
				MsSeek(xFilial("SB0") + aRet[1,3])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o brinde ja exista no aCols somente atualiza as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lExisteBrinde
					AdicACols()			
					_N := Len(aCols)
					
				EndIf
					
				If !aCols[n,Len(aHeader)+1]
					aCols[_N,Len(aHeader)+1] := .F.
				EndIf					
				
				// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
				// vazia. - Kelly Christine.
				// Segundo ajuste do TES para o Chile no B1_TS tera o TES com IVC
				If	Empty(aColsDet[_N,nPosTES]) //rafael
					//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
					If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
						//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
						DbSelectArea("SF4")
						DbSetOrder(1)
						MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
						//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
						aColsDet[_N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				//rafael
					Else
						aColsDet[_N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS),SB4->B4_TS) //rafael
					EndIf	
				EndIf
				
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+aColsDet[_N,nPosTES]) //rafael
				
				aColsDet[_N,nPosCF]  := SF4->F4_CF  //rafael
				aCols[_N,nPosProd]   := aRet[1,3]    // Produto
				aCols[_N,nPosDesc]   := SUBS(SB1->B1_DESC,1,15)
				aCols[_N,nPosQuant]  := aRet[1,4]    // Quantidade
				aCols[_N,nPosPUnit]  := aRet[1,2]    // Valor Unitario
				aCols[_N,nPosUM]     := SB1->B1_UM
				aColsDet[_N,nPosLoc] := SB1->B1_LOCPAD //rafael
				
				// Efetua a delecao do item se tiver brinde o mesmo sera tambem deletado
				// e logo abaixo sera lancado um produto arredondamento com a diferenca
				// a ser paga !
				// Houve uma Diferenca ou seja o total a pagar esta muito proximo
				// do valor do sinal logo iremos deletar o todo o acols e apenas
				// lancar um produto com a diferenca a ser paga pelo cliente		                                  
				If (cImFisc $ "D|E" .AND. nSomaPA2 <= PA1->PA1_SINAL .AND. lSinalPg)
					aCols[_N,Len(aHeader)+1] := .T.
				Endif

				
				If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
					aCols[_N,nPosPTot]   := Round(aRet[1,2] * aRet[1,4], nDesc) // Arredondamento do pais
					aColsDet[_N,nBasImp1] := 0
					aColsDet[_N,nValImp1] := 0
					aColsDet[_N,nBasImp2] := 0
					aColsDet[_N,nValImp2] := 0
					aColsDet[_N,nBasImp3] := 0
					aColsDet[_N,nValImp3] := 0
					aColsDet[_N,nBasImp4] := 0
					aColsDet[_N,nValImp4] := 0
					aColsDet[_N,nBasImp5] := 0
					aColsDet[_N,nValImp5] := 0
					aColsDet[_N,nBasImp6] := 0
					aColsDet[_N,nValImp6] := 0
				Else
					nNAnt := N
					N := _N				
					aCols[_N,nPosPTot]   := Round(aRet[1,2] * aRet[1,4],2) // manter o padrao do Brasil
					//aColsDet[_N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
					//aColsDet[_N,nPosICM] := LJ010ICMS()           //rafael
					//aColsDet[_N,nPosISS] := LJ010ISS()            //rafael
					N := nNAnt
				EndIf
				aCols[_N,nPosVDESC]  := 0
				aCols[_N,nPosPDESC]  := 0
				If nPosVEND > 0 //rafael
					aCols[_N,nPosVEND]   := IIF(Empty(aCols[_N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[_N,nPosVEND])
				EndIf	
				aColsDet[_N,nPosLoteCtl]:= ""
				aColsDet[_N,nPosNLote]  := ""
				aColsDet[_N,nPosLocaliz]:= ""
				aColsDet[_N,nPosNSerie] := ""
				nPrecTab   := VERTAB(2)    		// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
				// 1 - Retorna o numero da Tabela que esta sendo utilizada
				// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
				
				aColsDet[_N,nPosPTAB]:= aRet[1,2]    //rafael
				//aColsDet[_N,nPostab] := LJ010DisTb() //rafael
				aColsDet[_N,nPosCliEnv] := "" //rafael
				aColsDet[_N,nPosLojEnv] := ""              // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
				aColsDet[_N,nPosEnvelo] := ""              // 1 Grava o N.do Envelope //rafael
				aColsDet[_N,nPosPA2Item]:= ""			   	// Item do PA2
				aColsDet[_N,nPosKit]    := ""              // 2 Grava "S" se for Kit. //rafael
				aColsDet[_N,nPosBrin]   := cCodProd+STRZERO(N,3)+"S"	// 3 Grava o Produto que originou com Brinde rafael
				aColsDet[_N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
				aColsDet[_N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
				aColsDet[_N][nPosValFre]  := 0
				aColsDet[_N][nPosSeguro]  := 0
				aColsDet[_N][nPosDespesa] := 0
				aColsDet[_N][nDescProp]   := 0			
				//Se estiver na tela de troca localizada e for troca de outra loja
				//atualiza o campo LR_ITEM
				If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut
					aCols[_N][nPosItem]:= Soma1(IIF(_N-1 > 0,aCols[_N-1][nPosItem],_cItem))
				EndIf
				
			ElseIf lExisteBrinde
				aColsDet[nInd,nPosBrin]   := cCodProd+STRZERO(N,3)+"N"	// 3 Grava o Produto que originou com Brinde
				aCols[nInd,Len(aHeader)+1] := .T.
				
			Endif
			
			AjustaObjGet()
			
			DbSelectArea("PA2")
			dbSkip()
			
		End
		
		//nDescAlm := nDescAlm + PA1->PA1_SINAL rafael
		
		
		If nSomaPA2 > PA1->PA1_SINAL .AND. lSinalPg
			
			nDifArred  := nSomaPa2 - ( Round(ntotGerSin,2) + PA1->PA1_SINAL )
			lDifArred  := nDifArred > 0
			If cPaisLoc != "BRA"
			   //Considerar a tolerancia do parametro MV_CENT(qtde de casas decimais)
			   lDifArred  := nDifArred >= (1/(10**nDesc))
			EndIf
			If	cImFisc $ "E" .AND. lExcAcols
				
				// Houve uma Diferenca ou seja o total a pagar esta muito proximo
				// do valor do sinal logo iremos deletar o todo o acols e apenas
				// lancar um produto com a diferenca a ser paga pelo cliente
				// Os produtos e brindes deste envelope ja foram deletados.
				cProdArr := GetMv("MV_PRARRE")
				cTesArr  := GetMv("MV_SNARRE")
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				MsSeek(xFilial("SB1")+cProdArr)

				AdicACols()
				N         := Len(aCols)
				aColsDet[N,nPosTES]:= cTesArr //rafael
				
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
				
				aColsDet[N,nPosCF]  := SF4->F4_CF //rafael
				aCols[N,nPosProd]   := cProdArr
				aCols[N,nPosDesc]   := Substr(Alltrim(PA1->PA1_ENVELO)+ "-" + SB1->B1_DESC,1,15)
				aCols[N,nPosQuant]  := 1
				
				aCols[N,nPosPUnit]  := nRateio             // Caso lanco apenas a diferenca
				aCols[N,nPosPTot]   := aCols[N,nPosPUnit]
				aColsDet[N,nPosPTAB]:= aCols[N,nPosPUnit]  //rafael
				
				aCols[N,nPosUM]     := SB1->B1_UM
				aColsDet[N,nPosLoc] := SB1->B1_LOCPAD //rafael
				If cPaisLoc <> "BRA"   //Chile - Mexico - Venezuela
					aColsDet[N,nBasImp1] := 0
					aColsDet[N,nValImp1] := 0
					aColsDet[N,nBasImp2] := 0
					aColsDet[N,nValImp2] := 0
					aColsDet[N,nBasImp3] := 0
					aColsDet[N,nValImp3] := 0
					aColsDet[N,nBasImp4] := 0
					aColsDet[N,nValImp4] := 0
					aColsDet[N,nBasImp5] := 0
					aColsDet[N,nValImp5] := 0
					aColsDet[N,nBasImp6] := 0
					aColsDet[N,nValImp6] := 0
				Else
					//aColsDet[N,nPosIPI]  := LJ010IPI(,,,,"ACOLS") //rafael
					//aColsDet[N,nPosICM]  := LJ010ICMS()           //rafael
					//aColsDet[N,nPosISS]  := LJ010ISS()            //rafael
				EndIf
				aCols[N,nPosVDESC]  := 0
				aCols[N,nPosPDESC]  := 0
				If nPosVEND > 0 //rafael
					aCols[N,nPosVEND]   := IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND)
				EndIf	
				
				aColsDet[N,nPosLoteCtl]:= ""
				aColsDet[N,nPosNLote]  := ""
				aColsDet[N,nPosLocaliz]:= ""
				aColsDet[N,nPosNSerie] := ""
				//aColsDet[N,nPostab]    := LJ010DisTb() //rafael
				aColsDet[N,nPosCliEnv] := PA1->PA1_CODCLI //rafael
				aColsDet[N,nPosLojEnv] := PA1->PA1_LOJA              // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
				aColsDet[N,nPosEnvelo] := PA1->PA1_ENVELO // 1 Grava o N.do Envelope //rafael
				aColsDet[N,nPosPA2Item]:= "01"			   	// Item do PA2
				aColsDet[N,nPosKit]    := ""              // 2 Grava "S" se for Kit. //rafael
				aColsDet[N,nPosBrin]   := "" //rafael
				aColsDet[N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
				aColsDet[N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
				aColsDet[N][nPosValFre]  := 0
				aColsDet[N][nPosSeguro]  := 0
				aColsDet[N][nPosDespesa] := 0
				aColsDet[N][nDescProp]   := 0							
				
			ElseIf ALLTRIM(cIMFISC) == "D" .AND. lDifArred .AND. !_lAplic .AND. !lExcAcols
				
				cProdArr := GetMv("MV_PRARRE")
				cTesArr  := GetMv("MV_SNARRE")
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				MsSeek(xFilial("SB1")+cProdArr)
				AdicACols()				
				N         := Len(aCols)
				aColsDet[N,nPosTES]:= cTesArr //rafael
				
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
				
				aColsDet[N,nPosCF]  := SF4->F4_CF //rafael
				aCols[N,nPosProd]   := cProdArr
				aCols[N,nPosDesc]   := Substr(Alltrim(PA1->PA1_ENVELO)+ "-" + SB1->B1_DESC,1,15)
				aCols[N,nPosQuant]  := 1
				aCols[N,nPosPUnit]  := nSomaPa2 - ( ntotGerSin + PA1->PA1_SINAL )
				aCols[N,nPosUM]     := SB1->B1_UM
				aColsDet[N,nPosLoc] := SB1->B1_LOCPAD //rafael
				If cPaisLoc <> "BRA"   //Chile - Mexico - Venezuela
					aColsDet[N,nPosPTot]   := Round(nSomaPa2 - ( ntotGerSin + PA1->PA1_SINAL ),nDesc) // Arredondamento do pais
					aColsDet[N,nBasImp1] := 0
					aColsDet[N,nValImp1] := 0
					aColsDet[N,nBasImp2] := 0
					aColsDet[N,nValImp2] := 0
					aColsDet[N,nBasImp3] := 0
					aColsDet[N,nValImp3] := 0
					aColsDet[N,nBasImp4] := 0
					aColsDet[N,nValImp4] := 0
					aColsDet[N,nBasImp5] := 0
					aColsDet[N,nValImp5] := 0
					aColsDet[N,nBasImp6] := 0
					aColsDet[N,nValImp6] := 0
				Else
					aCols[N,nPosPTot]   := nSomaPa2 - ( ntotGerSin + PA1->PA1_SINAL )
					//aColsDet[N,nPosIPI] := LJ010IPI(,,,,"ACOLS") //rafael
					//aColsDet[N,nPosICM] := LJ010ICMS()            //rafael
					//aColsDet[N,nPosISS] := LJ010ISS()             //rafael
				EndIf
				aCols[N,nPosVDESC]  := 0
				aCols[N,nPosPDESC]  := 0
				If nPosVEND > 0 //rafael
					aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])
				EndIf	
				
				aColsDet[N,nPosLoteCtl]:= ""
				aColsDet[N,nPosNLote]  := ""
				aColsDet[N,nPosLocaliz]:= ""
				aColsDet[N,nPosNSerie] := ""
				aColsDet[N,nPosPTAB]:= aCols[N,nPosPUnit] //rafael
				//aColsDet[N,nPostab] := LJ010DisTb()       //rafael
				aColsDet[N,nPosCliEnv] := PA1->PA1_CODCLI //rafael
				aColsDet[N,nPosLojEnv] := PA1->PA1_LOJA              // Caso seja um dos tres casos abaixo nao deixa entrar a quatidade tratado pelo kex680
				aColsDet[N,nPosEnvelo] := PA1->PA1_ENVELO // 1 Grava o N.do Envelope //rafael
				aColsDet[N,nPosPA2Item]:= ""			   	// Item do PA2
				aColsDet[N,nPosKit]    := ""              // 2 Grava "S" se for Kit. //rafael
				aColsDet[N,nPosBrin]   := "" //rafael
				aColsDet[N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
				aColsDet[N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
				aColsDet[N][nPosValFre]  := 0
				aColsDet[N][nPosSeguro]  := 0
				aColsDet[N][nPosDespesa] := 0				
				aColsDet[N][nDescProp]   := 0				
				
			ElseIf ALLTRIM(cIMFISC) == "D" .AND. _lAplic  .AND. !lExcAcols
				
				
				nExcl     := 0
				aCopAcols := Aclone(aCols)
				For _nX := Len(aCopAcols) To 1 Step -1
					If aCopAcols[_nX,nPosEnvelo] != PA1->PA1_ENVELO
						aDel(aCopAcols,_nX)
						nExcl := nExcl + 1
					Endif
				Next _nX
				If nExcl > 0
					Asize(aCopAcols, Len(aCols)-nExcl ) 	//Remonta o tamanho da Matriz
				Endif
				
				nExcl := 0
				Asort(aCopAcols,,,{ |X,Y| X[nPosPTot] > Y[nPosPTot] })
				For _nX := Len(aCopAcols) To 1 Step -1
					If _nX != 1
						aDel(aCopAcols,_nX)
						nExcl := nExcl + 1
					Endif
				Next _nX
				If nExcl > 0
					Asize(aCopAcols, Len(aCopAcols)-nExcl ) 	//Remonta o tamanho da Matriz
				Endif
				
				aCopAcols[1,nPosQuant]  := 1
				aCopAcols[1,nPosPUnit]  := nSomaPa2 - PA1->PA1_SINAL
				If cPaisLoc <> "BRA"   //Chile - Mexico - Venezuela
					aCols[1,nPosPTot] := Round(aCopAcols[1,nPosQuant] * 	aCopAcols[1,nPosPUnit],nDesc) // Arredondamento do pais
					aColsDet[1,nBasImp1] := 0
					aColsDet[1,nValImp1] := 0
					aColsDet[1,nBasImp2] := 0
					aColsDet[1,nValImp2] := 0
					aColsDet[1,nBasImp3] := 0
					aColsDet[1,nValImp3] := 0
					aColsDet[1,nBasImp4] := 0
					aColsDet[1,nValImp4] := 0
					aColsDet[1,nBasImp5] := 0
					aColsDet[1,nValImp5] := 0
					aColsDet[1,nBasImp6] := 0
					aColsDet[1,nValImp6] := 0
				Else
					nNAnt := N
					N := 1				
					aCopAcols[1,nPosPTot]   := aCopAcols[1,nPosQuant] * 	aCopAcols[1,nPosPUnit]
					//aCopAcols[1,nPosIPI]    := LJ010IPI(,,,,"aCopAcols")
					//aCopAcols[1,nPosICM]    := LJ010ICMS()
					//aCopAcols[1,nPosISS]    := LJ010ISS()
					N := nNAnt
				EndIf
				aCopAcols[1,nPosPTAB]   := aCols[N,nPosPUnit]
				//aCopAcols[1,nPostab]    := LJ010DisTb()
				
				nExcl := 0
				For _nX := 1 To Len(aCols)
					If aColsDet[_nX,nPosEnvelo] == PA1->PA1_ENVELO //rafael
						If aCols[_nX,nPosProd] == aCopAcols[1,nPosProd] .AND. aColsDet[_nX,nPosPa2Item] == aCopAcols[1,nPosPa2Item]
							acols[_nX,nPosQuant]  := aCopAcols[1,nPosQuant]
							acols[_nX,nPosPUnit]  := aCopAcols[1,nPosPUnit]
							If cPaisLoc <> "BRA"   //Chile - Mexico - Venezuela
								aCols[_nX,nPosPTot]   := Round(acols[_nX,nPosPUnit] * acols[_nX,nPosQuant],nDesc) // Arredondamento do pais
								aColsDet[_nX,nBasImp1] := 0
								aColsDet[_nX,nValImp1] := 0
								aColsDet[_nX,nBasImp2] := 0
								aColsDet[_nX,nValImp2] := 0
								aColsDet[_nX,nBasImp3] := 0
								aColsDet[_nX,nValImp3] := 0
								aColsDet[_nX,nBasImp4] := 0
								aColsDet[_nX,nValImp4] := 0
								aColsDet[_nX,nBasImp5] := 0
								aColsDet[_nX,nValImp5] := 0
								aColsDet[_nX,nBasImp6] := 0
								aColsDet[_nX,nValImp6] := 0
							Else
								nNAnt := N
								N := _nX
								acols[_nX,nPosPTot]   := acols[_nX,nPosPUnit] * acols[_nX,nPosQuant]
								acolsDet[_nX,nPosIPI] := aCopAcols[1,nPosIPI] //rafael
								acolsDet[_nX,nPosICM] := aCopAcols[1,nPosICM] //rafael
								acolsDet[_nX,nPosISS] := aCopAcols[1,nPosISS] //rafael
								N := nNAnt
							EndIf
							acolsDet[_nX,nPosPTAB]   := aCopAcols[1,nPosPUnit] //rafael
							acolsDet[_nX,nPostab]    := aCopAcols[1,nPostab] //rafael
						Else
							acols[_nX,Len(aHeader)+1] := .T.
						Endif
					Endif
				Next _nX
				
			Endif
			
		Endif
		
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
			
			//Lancar Sinal Negativo	se parametro MV_IMFISC $ "A|F"
			If  cImFisc $  "A|F"  .AND. PA1->PA1_SINAL > 0

			   	DbSelectArea("SL2")
				DbSetOrder(5)
			   	MsSeek(xFilial("SL2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
               
				While 	SL2->L2_FILIAL+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV == ;
						xFilial("SL2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA

					If 	(SL2->L2_NUM == PA1->PA1_NUM) .AND. (SL2->L2_STATUS == "D")
						lDevAnticipo := .T.				
						Exit
					EndIf
					
					dbSkip()
				End

                If !lDevAnticipo
					AdicACols()					
					N       := Len(aCols)
					nTotIt  := (-1) * PA1->PA1_SINAL
					nValUni := (-1) * PA1->PA1_SINAL
				
					DbSelectArea("SB1")
					DbSetOrder(1)
					MsSeek(xFilial("SB1") +  cCodSin)
				
					DbSelectArea("SB0")
					DbSetOrder(1)
					MsSeek(xFilial("SB0") +  cCodSin)
				
					// Somente verifica qual TES sera incluido na Venda Balcao, caso a posicao referente ao TES estiver
					// vazia. - Kelly Christine.
					// Segundo ajuste do TES para o Sinal o TES vira do parametro MV_SINATES
					If	Empty(aColsDet[N,nPosTES]) //rafael
						//Verifica se e troca de outra Loja localizada para buscar o TES de entrada
						If FunName() == "LOJA021" .AND. nVlrTran == 0 .AND. lTrocaOut			
							//Posiciona no TES de saida para verificar qual e o TES de devolucao correspondente					
							DbSelectArea("SF4")
							DbSetOrder(1)
							MsSeek(xFilial("SF4")+IIF(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS))
							//Verifica se existe o TES de devolucao, caso contrario pega do parametro MV_TESTROC				
							aColsDet[N,nPosTES]:= IIF(!Empty(SF4->F4_TESDV),SF4->F4_TESDV,GetMv("MV_TESTROC"))				 //rafael
						Else
							aColsDet[N,nPosTES]:= IIF(!lGradProd,IIF(Empty(SB1->B1_TS),GetMv("MV_SINATES"),SB1->B1_TS),SB4->B4_TS) //rafael
						EndIf	
					EndIf
					
					DbSelectArea("SF4")
					DbSetOrder(1)
					MsSeek(xFilial("SF4")+aColsDet[N,nPosTES]) //rafael
				
					aColsDet[N,nPosCF]  := SF4->F4_CF   //rafael
					aCols[N,nPosProd]   := SB1->B1_COD               // Produto
					aCols[N,nPosDesc]   := Alltrim(PA1->PA1_ENVELO)+ "-" + SB1->B1_DESC
					aCols[N,nPosQuant]  := 1         // Quantidade
					aCols[N,nPosPUnit]  := nTotIt	 // Valor Unitario
					aCols[N,nPosUM]     := SB1->B1_UM
					aColsDet[N,nPosLoc] := SB1->B1_LOCPAD //rafael
					aCols[N,nPosPTot] := Round(nTotIt,nDesc)		//Round(nValUni * aCols[N,nPosQuant],2)
					aColsDet[N,nBasImp1] := 0
					aColsDet[N,nValImp1] := 0
					aColsDet[N,nBasImp2] := 0
					aColsDet[N,nValImp2] := 0
					aColsDet[N,nBasImp3] := 0
					aColsDet[N,nValImp3] := 0
					aColsDet[N,nBasImp4] := 0
					aColsDet[N,nValImp4] := 0
					aColsDet[N,nBasImp5] := 0
					aColsDet[N,nValImp5] := 0
					aColsDet[N,nBasImp6] := 0
					aColsDet[N,nValImp6] := 0
					aCols[N,nPosVDESC]  := 0
					aCols[N,nPosPDESC]  := 0
					If nPosVEND > 0 //rafael
						aCols[N,nPosVEND]   := IIF(Empty(aCols[N,nPosVEND]),IIF(!GetMv("MV_LJMOD3",,.F.) .OR. Type("M->L1_VEND")=="U",SA3->A3_COD,M->L1_VEND),aCols[N,nPosVEND])
					EndIf	
					aColsDet[N,nPosLoteCtl]:= ""
					aColsDet[N,nPosNLote]  := ""
					aColsDet[N,nPosLocaliz]:= ""
					aColsDet[N,nPosNSerie] := ""
					nPrecTab   := VERTAB(2) 	   	 // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
					// 1 - Retorna o numero da Tabela que esta sendo utilizada
					// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
				
					aColsDet[N,nPosPTAB]:= nTotIt       //rafael 
					//aColsDet[N,nPostab] := LJ010DisTb() //rafael
					aColsDet[N,nPosCliEnv] := PA1->PA1_CODCLI //rafael
					aColsDet[N,nPosLojEnv] := PA1->PA1_LOJA
					aColsDet[N,nPosEnvelo] := PA1->PA1_ENVELO //rafael
					aColsDet[N,nPosPA2Item]:= ""
					aColsDet[N,nPosKit]    := ""               // 2 Grava "S" se for Kit. //rafael
					aColsDet[N,nPosBrin]   := ""               // 3 Grava o Produto que originou com Brinde //rafael
					aColsDet[N][nPosReserva] := Space(TamSx3("L2_RESERVA")[1])
					aColsDet[N][nPosLojaRes] := Space(TamSx3("L2_LOJARES")[1])
					aColsDet[N][nPosValFre]  := 0
					aColsDet[N][nPosSeguro]  := 0
					aColsDet[N][nPosDespesa] := 0
					aColsDet[N][nDescProp]   := 0							
				
					_lSinalMaior  := PA1->PA1_SINAL > _nTotItens
				Endif	
			EndIf
		Endif
	Endif
Next xi

AjustaObjGet()

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEnvDup   º Autor ³ Cleber Souza       º Data ³  10/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se existe mais de um envelope , e monta browse    º±±
±±º          ³ para escolher o envelope.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VEnvDup()

Private aCampos
Private cFiltro,cTrabPA1,dIndexPA1
Private dupdlg

DbSelectArea("PA1")

Private cEnvAntP  := PA1->PA1_ENVELO
Private cEnvelope := PA1->PA1_ENVELO
Private cCodCli   := PA1->PA1_CODCLI
Private cLojCli   := PA1->PA1_LOJA
Private cStaAnt   := PA1->PA1_FLGSTA

dbSkip()

If !EOF()
	DbSelectArea("PA1")
	_aAreaPPP := PA1->(GetArea())
	If cEnvAntP == PA1->PA1_ENVELO //.AND. PA1->PA1_FLGSTA == "P"
		aCampos    := {}
		DbSelectArea("PA1")
		AADD(aCampos,{"PA1_ENVELO",STR009})  //"Numero do Envelope"
		AADD(aCampos,{"PA1_NOMCLI",STR010})  //"Nome do Cliente"
		AADD(aCampos,{"PA1_TELCLI",STR011})  //"Tel Cliente"
		AADD(aCampos,{"PA1_DTAPRE",STR012})  //"Dta Entrega"
		AADD(aCampos,{"PA1_DTAINC",STR013})  //"Dta Inclusao"
		_cFiltro  := "PA1->PA1_ENVELO == '" + cEnvAntP + "' .AND. PA1_FLGSTA $'P/N'"
		cTrabPA1 := CriaTrab(nil,.f.)
		DbSelectArea("PA1")
		_aAreaPPP := PA1->(GetArea())
		dIndexPA1 := "PA1->PA1_FILIAL+PA1->PA1_ENVELO+DTOS(PA1->PA1_DTAPRE)"   //  "PA1->PA1_FILIAL+DTOS(PA1->PA1_DTAPRE)"
		IndRegua("PA1",cTrabPA1,dIndexPA1,,_cFiltro,STR014) //"Selecionando Envelopes ..."
		dbgotop()
		_nQtdEnv := 0
		While !EOF()
			_nQtdEnv++
			dbSkip()
		End
		dbgotop()
		If _nQtdEnv > 1
			lFechaTela:=.F.
			@ 229,121 To 412,672 Dialog dupdlg Title OemToAnsi(STR015)  //"Envelopes Duplicados"
			@ 1,3 To 71,267
			@ 6,8 TO 66,262 BROWSE "PA1" FIELDS aCampos
			@ 74,231 BmpButton Type 1 Action (lFechaTela:=.T.,Close(dupdlg))
			Activate Dialog dupdlg CENTERED VALID lFechaTela
		Endif
		cEnvelope := PA1->PA1_ENVELO
		cCodCli   := PA1->PA1_CODCLI
		cLojCli   := PA1->PA1_LOJA
		cStaAnt   := PA1->PA1_FLGSTA
	EndIf
	DbSetOrder(1)
	SET FILTER TO
	RestArea(_aAreaPPP)
	#IFNDEF TOP
		RetIndex("PA1")
		PA1->(DbGoTop())
	#ENDIF
EndIf

DbSelectArea("PA1")
DbSetOrder(1)
MsSeek(xFilial("PA1")+cEnvelope+cCodCli+cLojCli)

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VerItens º Autor ³ Ronaldo Ricardo    º Data ³  10/11/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se o Envelope ja foi incluido na Venda Rapida.	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerItens(nX)

Local nY	:= 0
Local lRet  := .T.

For nY := 1 to Len(aBalcItens)
	If Len(aItens) > 0
		If Subs(aItens[nX],2,10)+Subs(aItens[nX],15,8) == Subs(aBalcItens[nY],2,10)+Subs(aBalcItens[nY],15,8)
			MsgBox(OemToAnsi(STR016)+ Subs(aItens[nX],2,10)+OemToAnsi(STR019)+Subs(aItens[nX],15,6) +;
			OemToAnsi(STR020)+Subs(aItens[nX],21,2)+OemToAnsi(STR021),OemToAnsi(STR017))
			//"O Envelope : " + Subs(aItens[nX],2,10) + " do Cliente : " + Subs(aItens[nX],15,6) + "-" +Subs(aItens[nX],21,2) + " ja foi incluido nesta venda","Atencao!"
			lRet := .F.
		EndIf
	EndIf
Next nY

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VerVal   º Autor ³ Ronaldo Ricardo    º Data ³  16/11/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se existem itens com valor igual a Zero no    	  º±±
±±º          ³ Envelope.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerVal(nB)

//LOCAL nB
Local aArea := GetArea()
Local lRet := .T.

DbSelectArea("PA2")
DbSetOrder(1)
If MsSeek(xFilial("PA2")+Subs(aItens[nB],2,10)+Subs(aItens[nB],15,8))
	While !EOF() .AND. PA2->PA2_ENVELO == Subs(aItens[nB],2,10) .AND. ;
		PA2->PA2_CLIENT+PA2->PA2_LOJA == Subs(aItens[nB],15,8) .AND.;
		PA2->PA2_FILIAL == xFilial("PA2")
		If (PA2->PA2_VRUNIT * PA2->PA2_QUANT) = 0 .AND. (!cPaisLoc $ ("SAL|GUA|NIC") .AND. Empty(PA2->PA2_BRINDE))
			lRet := .F.
			MsgBox(OemToAnsi(STR016)+Subs(aItens[nB],2,10)+OemToAnsi(STR019)+Subs(aItens[nB],15,6)+;
			OemToAnsi(STR020)+Subs(aItens[nB],21,2)+OemToAnsi(STR022),OemToAnsi(STR017))
			//"O Envelope : " + Subs(aItens[nB],2,10)+" do Cliente : "+Subs(aItens[nB],15,8)+;
			//" possui itens com valor igual a Zero! Verifique a Precificacao!!"
			Exit
		EndIf
		DbSkip()
	End
Else
	//"Este envelope nao Possui itens Cadastrados"
	MsgInfo(STR0135)
	lRet := .F.
EndIf

RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FiltroK40 º Autor ³ ALMEIDA            º Data ³  16/11/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Filtro utilizado no SXB - K40                          	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FiltroK40()                          // Observacao trabalha com o K43

Local cFiltro     := ""
Local lFiltra     := GetNewPar("MV_ENVCLIE",.T.)  // Define Tipo de Filtro
Local cConFilial  := xFilial("PA1")

IF lFiltra
	cFiltro:="PA1->PA1_FILIAL='"+cConFilial+"' .AND. PA1->PA1_FLGSTA$'P/N'" +;
	" .AND. PA1->PA1_CODCLI='"+ SA1->A1_COD+"'.AND. PA1->PA1_LOJA='"+SA1->A1_LOJA+"'"
Else
	cFiltro:="PA1->PA1_FILIAL='"+cConFilial+"' .AND. PA1->PA1_FLGSTA$'P/N'"
Endif

RETURN(&cFILTRO)  

/* RAFAEL
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FatBat    º Autor ³ Ronaldo            º Data ³  12/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se o envelope e de cliente com faturamento em     º±±
±±º			 ³ batch para nao permitir a venda fora da rotina de fatura-  º±±
±±º			 ³ mento, pois o mesmo ja gerou pedido de venda.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function FatBat()

Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaSA1 := SA1->(GetArea())

DbSelectArea("SA1")
DbSetOrder(1)
If MsSeek(xFilial()+SubStr(aItens[xi],15,8))
	If GetMV("MV_INTLJFT") == .T. .AND. Upper(Alltrim(SA1->A1_FATBAT)) == "S"   // Parametro de integracao e Cliente faturando em batch (SA1)
		lRet := .T.
	Endif
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return(lRet)  
/*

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
Local nPosProd     := aScan(aHeader,{|x|Trim(x[2])=="LR_PRODUTO"})		// Posicao referente ao produto no aCols
Local nPosValItem  := aScan(aHeader,{|x|Trim(x[2])=="LR_VLRITEM"})					// Posicao referente ao valor do item no aCols
Local nInd         := 0																// Contador de laco For/Next
Local nTotItens    := 0																// Totalizador de itens do envelope
Local lRet         := .t. 															// Conteudo de retorno
Local cSinaPro     := AllTrim(GETMV("MV_SINAPRO"))									// Codigo referente ao produto SINAL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para controlar o numero de itens que serao gerados para impressao ³
//³de uma NF quando se tratar de uma venda com sinal.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_KBLOQV",,.F.) .AND. !Empty(GetMv("MV_LOJANF")) .AND. GetMv("MV_IMFISC")$"AF" 
       
	If aScan(aCols,{|x| AllTrim(x[nPosProd]) == cSinaPro .AND. x[nPosValItem] < 0}) > 0
	
	 	For nInd:=1 To Len(aCols)
		 	nTotItens += Iif(!aCols[nInd,Len(aHeader)+1] .AND. !Empty(aCols[nInd,nPosProd]),1,0)
		Next nInd
	
		If nTotItens > nMaxItens	

			MsgAlert(OemtoAnsi(STR0165))
		
			lRet := .f.
		
		Endif
	
	EndIf	
EndIf
 
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AjustaObjGºAutor  ³Danilo Calil        º Data ³  12/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o objeto Get.                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP710                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaObjGet()

N := Len(aCols)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona no oGet³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNinicial <> N             
   oGetVA:ForceRefresh() //rafael
Endif
//oGet:oBrowse:Refresh() rafael
Eval(bRefresh)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AdicACols ºAutor  ³Danilo Calil        º Data ³  12/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona linhas no aCols                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP710                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AdicACols()

Local nAux := 0

Aadd(aCols,Array(Len(aHeader)+1))
nAux := Len(aCols)
AEVAL(aHeader,{|x,y| aCols[nAux,y] := CriaVar(x[2]) })
aCols[nAux,Len(aHeader)+1] := .F.

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RetVendaAssºAutor  ³Vendas CRM          º Data ³  28/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz os devidos tratamentos para retorno para a               º±±
±±º			 ³Venda Assistida.	  									       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KEXG040													   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVendaAss(cProduto)
Local cBkpReadVar := ReadVar()      //Bkp da variavel __ReadVar
Local lVAssConc   := LjVassConc(1)  //Verifica se ambiente está com venda Concomitante e impede a chamada da função Lj7Prod

If ALLTRIM(cProduto) <> "*"
	M->LR_PRODUTO := cProduto
	__ReadVar     := "M->LR_PRODUTO"
	
	If lVAssConc
		If !Lj7LinOk()
			aCols[N][Len( aHeader )+1]	:= .T.
			Eval(bRefresh)
		EndIf
	ElseIf !(Lj7Prod(.F.) .AND. Lj7LinOk())
		aCols[N][Len( aHeader )+1]	:= .T.
		Eval(bRefresh)
	EndIf
Else
	cProduto = ""
	M->LR_PRODUTO := cProduto
EndIf

__ReadVar := cBkpReadVar

Return(cProduto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AddMatxFis ºAutor  ³Vendas CRM          º Data ³  29/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o MaFisAdd do aCols existem e cria o aColsDet			   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KEXG040													   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AddMatxFis(cCodProd, nQuant, nValUni, nValItem )
Local aArea	  		:= GetArea()						// Armazena area atual (alias, order e recno)
Local cTesInt		:= ""								// Codigo do Tes de saida
Local cTesPad		:= ""								// Codigo do Tes de saida
Local cTesSai		:= SuperGetMV("MV_TESSAI",,"501")	// Pega do parametro o TES padrao para saida
Local nPos			:= 0								// Auxiliar para localizacao em arrays
//RAFAEL
Local aTmpColsD    := {} 						        // Possui aColsDet Zerado 
//RAFAEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiona os arquivos para a rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->(DbSetOrder( 1 ))
SB1->(DbSeek( xFilial("SB1") + aCols[n][nPosProd] ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro da funcao MaTesInt               ³
//³ExpN1 = Documento de 1-Entrada / 2-Saida   ³
//³ExpC1 = Tipo de Operacao Tabela "DF" do SX5³
//³ExpC2 = Codigo do Cliente ou Fornecedor    ³
//³ExpC3 = Codigo do gracao E-Entrada         ³
//³ExpC4 = Tipo de Operacao E-Entrada         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTesInt := MaTesInt( 2	,"01"				,M->LQ_CLIENTE,M->LQ_LOJA,;
					 "C",aCols[n][nPosProd]	,NIL)
					 
If !Empty(cTesInt)
	cTesPad := cTesInt
Else
	cTesPad := If( Empty( RetFldProd( SB1->B1_COD,"B1_TS" ) ), cTesSai, RetFldProd( SB1->B1_COD,"B1_TS" ) )
Endif	

SF4->(DbSeek(xFilial("SF4")+cTesPad))

SA1->(DbSetOrder( 1 ))
SA1->(DbSeek( xFilial("SA1") + M->LQ_CLIENTE + M->LQ_LOJA ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o produto ja esta no array de detalhes                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos := If( n>Len(aColsDet), nPos:=0, nPos:=n )
If nPos == 0
	If !(MafisFound())
		MaFisIni( M->LQ_CLIENTE, M->LQ_LOJA, "C" , "S" , ;
		          NIL          , NIL        , NIL , .F., ;
		          "SB1"        , "LOJA701"  )
	EndIf
          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega aColsDet vazio.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTmpColsD := KDaColsDet()
	
	AADD(aColsDet, aTmpColsD[1] )

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for inclusao de um novo item chama a funcao MafisAdd              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisAdd(   cCodProd,;     // Produto
				"",;    	   // Tes
				nQuant,;  	   // Quantidade
				0,;	           // Preco unitario
				0,;	    	   // Valor do desconto
				"",; 		   // Numero da NF original
				"",; 		   // Serie da NF original
				0,;			   // Recno da NF original
				0,; 		   // Valor do frete do item
				0,; 		   // Valor da despesa do item
				0,; 		   // Valor do seguro do item
				0,; 		   // Valor do frete autonomo
				0,; 		   // Valor da mercadoria
				0 )			   // Valor da embalagem			
EndIf				
        
RestArea(aArea)		// Restaura area anterior

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³KDaColsDet ºAutor  ³Vendas CRM          º Data ³  01/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa campos do aColsDet.		                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno	 ³aRet - Com um aColsDet inicializado.						   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaPhoto					  								   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KDaColsDet()   

Local aCpoGDaDet   := {}    						    // Nome dos campos do aColsDet
Local nCont        := 1							    	// Contador do For
Local aRet         := {}                                // Retorno com os campos do aColsDet inicializiados

// Pega nome dos campos do aColsDet
For nCont:=1 To Len(aPosCpoDet)
	AADD(aCpoGDaDet, aPosCpoDet[nCont][1])
Next nCont	 

aRet := Array( 1, Len(aHeaderDet) + 1 )

LjHeader("SLR", aCpoGDaDet, @aRet)  

Return(aRet)	