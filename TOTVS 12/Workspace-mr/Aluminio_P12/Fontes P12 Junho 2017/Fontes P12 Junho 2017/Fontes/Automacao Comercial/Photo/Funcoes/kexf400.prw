#include "Rwmake.ch"
#INCLUDE "KEXF400.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Cliente     ณ KODAK               ณ Responsavel ณ                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Coordenador ณ       	          ณ Analista    ณ Ronaldo Ricardo       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Programa ณKEXF400              ณ Data Inicio ณ 08-Agosto-2000           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Objetivo ณ Montar Kit dos produtos na Venda Rapida                      ณฑฑ
ฑฑณ				                                                            ณฑฑ
ฑฑณ Alterado ณPriscila Prado   - 19/11/04                                   ณฑฑ
ฑฑณ          ณAlteracao para o brinde nใo influenciar no valor da venda     ณฑฑ
ฑฑณ          ณContempla Nicaragua.                                          ณฑฑ
ฑฑณ          ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXF400(cCodKit,nItPar,nPasPar,nAltPar,nTotPar,nTmpQuant,oFotoPar)

Local   nRecno      := 0
Local   _cTes       := ""
Local   _nVlrImpos  := 0
Local   _nItAnt     := 0
Local   _cProdAnt   := ""

Private oFotoProd	:= oFotoPar
Private	aItensAnt   := aClone(aItensVenda)
Private	aTelaAnt    := aClone(aItensTela)
Private	nTotAnt     := nTotPar
Private nIt			:= nItPar
Private	nItemRet    := nItPar
Private nPas		:= nPasPar
Private nPasRet     := nPasPar
Private nTot		:= nTotPar
Private nAlt		:= nAltPar
Private nAltRet     := nAltPar
Private aArea       := GetArea()                              
Private aRet        := {}
Private aRetorno    := {}
Private lEnc        := .F.
Private lEncp       := .F.
Private cCodProd    := cCodKit
Private nQuantb     := 1
Private nList       := 0
Private cFixVar     := Space(1)
Private cCodPro     := ""
Private nDesc       := 0
Private nPerDesc    := 0
Private nDesc2      := 0
Private nPerDesc2   := 0
Private cLocal      := "01"
Private cEnv        := Space(10)
Private aValDesc    := {}
Private aItens      := {}
Private lPromo      := .F.
Private lVerAst     := .F.
Private lCliente    := .F.
Private lCodBar     := .F.
Private lBrinde     := .F.
Private cProd       := ""
Private nQuant      := 0
Private cDescPro    := ""
Private nValUni     := 0
Private nTotIt      := 0
Private nPreco      := 0
Private nOpcoes     := 1
Private aOpcoes     := {STR007,STR008}
Private cF3         := "KL1"
Private lPrimVez    := .T.
Private cFatKit     := GetMv("MV_FATKITS")
Private cLoteCtl    := CriaVar("L2_LOTECTL")
Private cNLote      := CriaVar("L2_NLOTE")
Private cLocaliz    := CriaVar("L2_LOCALIZ")
Private cNSerie     := CriaVar("L2_NSERIE")
Private cBConta     := CriaVar("L2_BCONTA")
Private cEnvAntP    := CriaVar("PA1_ENVELO")
Private cEnvelope   := CriaVar("PA1_ENVELO")
Private cEnvVer     := CriaVar("PA1_ENVELO")
Private cEnvTemp    := CriaVar("PA1_ENVELO")
Private cCodCli     := CriaVar("A1_COD")
Private cStaAnt     := Criavar("PA1_FLGSTA")
Private aCampos     := {}
Private lEnvelope   := .T.
Private lProduto    := .T.
Private cImFisc     := GetNewPar("MV_IMFISC","C")      // Define uso de impressora na Sinal
Private lFiltraCli  := GetNewPar("MV_ENVCLIE",.T.)    //  Define se usa filtro para o cliente
Private cPromImp    := GetNewPar("MV_PROMIMP","N")    //  Verifica se aplica promocao para Envelopes Importados do Bisnet
Private lApliProm   := .T.
Private oList
Private JanelaAtiva := .F.
Private lJaneCont   := .F.
Private nQtKit      := 0
Private lEncotrou   := .F.
Private nDecs       := MSDecimais( nMoedaCor ) // Atender localizacoes
Private nVlrIpi     := 0
Private lQuant      := .T.
Private _cTS		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณA variaveL cTabPad e uma variavel Publica, utilizada no LOJA220.   ณ
//ณEm alguns casos (Btrieve), ela esta retornando Nulo.               ณ
//ณSendo assim, forcamos o tratamento para verificar qual a Tabela    ณ
//ณde Pre็os que serแ utilizada. - Kelly Christine - 16/02/01         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If	Empty(cTabPad)
	cTabPad	:=	VerTab(1)	//	Retorna o Numero da Tabela de Preco
Endif

If Empty(cCodKit)
	RestArea(aArea)
	Return(aRetorno)
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o Item registrado esta no cadastro de C๓digo de Barras.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SB1")
dbSetOrder(1)
If !dbSeek(xFilial("SB1")+cCodKit) .and. Subs(cCodKit,1,1)#"*"
	dbSelectArea("SLK")
	dbSetOrder(1)
	If dbSeek(xFilial("SLK")+cCodKit)
		lCodBar := .T.
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+SLK->LK_CODIGO)
		cCodKit  := UPPER(SB1->B1_COD)
		cCodProd := cCodKit
		nQuant   := nTmpQuant * SLK->LK_QUANT
	EndIf
EndIF

If  Subs(Alltrim(cCodKit),1,1)=="*"
	// Nao abate o Sinal do Valor da Venda em Funcao de
	// Nao emitir Cupom Fiscal no Sinal.
/*	
	If cImFisc ==  "A"
		lEnvelope := .T.  // Abate o Valor da Venda (Cupom Fiscal) - Almeida
	Else
		lEnvelope := .F.  // Nao e Abatido do Valor da Venda (Nao Fiscal e Sem Nota)
	Endif
*/	
	cEnvVer  := StrZero(Val(Subs(Trim(cCodKit),2,10)),10)
	lProduto := .F.
	
	If val(cEnvVer)#0
		dbSelectArea("PA1")
		dbSetOrder(1)
		If dbSeek(xFilial("PA1") + cEnvVer )
			
			If lFiltraCli			
				// Verifica se o proximo envelope nao esta cancelado.
				// Se estiver cancelado. Passa para o Proximo.
				nRecno:=recno()
				while !eof() .and. PA1->PA1_FLGSTA=="C" .and. PA1->PA1_ENVELO==cEnvVer .and.;
					PA1->PA1_CODCLI==SA1->A1_COD .AND. PA1->PA1_LOJA == SA1->A1_LOJA  .and.;
					PA1->PA1_FILIAL == XFILIAL("PA1")
					dbskip()
				Enddo
				If PA1->PA1_ENVELO#cEnvVer .or.  PA1->PA1_CODCLI#SA1->A1_COD .or. PA1->PA1_LOJA#SA1->A1_LOJA .or.;
					PA1->PA1_FILIAL#XFILIAL("PA1")
					DbGoto(nRecno)
				Endif
			Else
				nRecno:=recno()
/*				
				while !eof() .and. PA1->PA1_FLGSTA=="C" .and. PA1->PA1_ENVELO==cEnvVer .and.;
					PA1->PA1_FILIAL == XFILIAL("PA1")
					dbskip()
				Enddo
*/				
				If PA1->PA1_ENVELO#cEnvVer .or. PA1->PA1_FILIAL#XFILIAL("PA1")
					DbGoto(nRecno)
				Endif			
			EndIf
			
			// Executa filtro por Cliente
			// Se for um Envelope com Status "C" Cancelado sera tratado logo abaixo
			If lFiltraCli
				lEncotrou := .F.
				while !eof() .and. PA1->PA1_ENVELO == cEnvVer .and. PA1->PA1_FILIAL == XFILIAL("PA1")
					If PA1->PA1_CODCLI == SA1->A1_COD  .And. PA1->PA1_LOJA == SA1->A1_LOJA
						lEncotrou:=.T.
						Exit
					Endif
					PA1->(Dbskip())
				Enddo
				If !lEncotrou
					MsgInfo(STR030)   // STR030 "Envelope digitado nao Pertence a este Cliente..."
					return(aRetorno)
				Endif
			Endif
			
			If PA1->PA1_FLGSTA == "P" .Or. PA1->PA1_FLGSTA == "N" .Or. !lFiltraCli

				If cImFisc $ "D|E" .and. PA1->PA1_SINAL # 0 .And. !Upper(Alltrim(SA1->A1_FATBAT)) $ "S"
		         //#define STR0142 "O envelope "+PA1->PA1_ENVELO+" possui um sinal que ja gerou ORCAMENTO e so pode ser"
	            //#define STR0138 "vendido utilizando-se a Venda Balcao."
					MsgAlert(STR062+chr(13)+;
					         STR058)
					Return(aRetorno)
            Endif


				cEnvelope := PA1->PA1_ENVELO				
				cCodCli   := PA1->PA1_CODCLI
				cLoja     := PA1->PA1_LOJA
				cStaAnt   := PA1->PA1_FLGSTA
				If !lFiltraCli
					VEnvDup()
					If !(PA1->PA1_FLGSTA $ "N/P")
						MsgAlert(STR059+PA1->PA1_FLGSTA+CHR(13)+STR060)
											//"Este envelope esta com a condicao : "
											//"Nesta condicao nao pode ser incluido na venda. Verifique!"
						Return(aRetorno)
                    EndIf					
				Endif
				AADD(aItens,"E" + cEnvelope + " - " + cCodCli+cLoja)
				lVerAst := .T.
				fImpOrc()
				lVerAst := .F.
				aItens := {}
				
				Lj220Paint(cProd,oFotoProd)
				
				AADD(aRetorno,{ cProd, cDescPro, nQuant, nValUni, nTotIt, nTot, nIt, nPas, nAlt, nQuantb})
				RestArea(aArea)
				Return(aRetorno)
			Else
				Do Case
					Case PA1->PA1_FLGSTA == "C"
						MsgAlert(STR043)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "R"
						MsgAlert(STR044)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "F"
						MsgAlert(STR045)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "O"
						MsgAlert(STR046)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "E"
						MsgAlert(STR047)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "A"
						MsgAlert(STR048)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "D"
						MsgAlert(STR049)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "T"
						MsgAlert(STR050)
						Return(aRetorno)
					Case PA1->PA1_FLGSTA == "U"
						MsgAlert(STR051)
						Return(aRetorno)
				Endcase
			EndIf
		Else
			MsgAlert(STR063)  //"Envelope nao encontrado!" 		
		EndIF
	EndIF
	
	JanelaAtiva:=.F.
	@ 187,265 To 471,557 Dialog mkwdlg Title OemToAnsi(STR009)
	@ 14,96   To 132,145 Title OemToAnsi(STR010)
	@ 14,4    To 132,90 Title OemToAnsi(STR011)
	@ 23,9    ListBox nList Items aItens Size 76,103 Object oList
	
	//@ 30,102  Button OemToAnsi(STR012) Size 36,16 Action CaptaOrc()
	// Foi tirado o Botao de Orcamento da Venda Rapida.
	// Para Orcamentos, a venda devera ser efetuada pela Venda Balcao.
	// Isto porque, na Venda Rapida, mais de um orcamento pode gerar uma Venda (diferente do
	// Padrao, onde somente um orcamento gera uma venda), e, nao havia tratamento para baixar
   // estes orcamentos. Nao devemos igualar os dois tipos de vendas. 
   // Alteracao: Kelly Christine - 29/01/01	Ciente: Leandro Degaspari e Marcelo Almeida
	
	@ 55,102  Button OemToAnsi(STR007)  Size 36,16 Action CaptaEnv()
	@ 80,102  BmpButton Type 1 Action  (JanelaAtiva:=.T.,fImpOrc())
	@ 105,102 BmpButton Type 2 Action  (JanelaAtiva:=.T.,Close(mkwdlg))
	Activate Dialog mkwdlg CENTERED VALID JanelaAtiva
	
	RestArea(aArea)
	Return(aRetorno)
	
Else
	
	lEnvelope := .F.                               // Indica que se trata de um Produto (Almeida)
	dbSelectArea("PB5")
	dbSetOrder(1)
	
	// Sendo um Produto nao pertencete a envelope verifica se e kit
	If dbSeek(xFilial("PB5")+ cCodProd,.f.) .and. UPPER(cFatKit)=="S"
		nQuant      := nTmpQuant
		nQtKit      := nQuant    //Guarda quantidade do Kit
		lCliente    := .T.
		nTotal1     := 0
		
		dbSelectArea("PB5")
		Do While !PB5->(EOF()) .and. Alltrim(UPPER(PB5->PB5_CODKIT)) == Alltrim(UPPER(cCodProd))
			
			cFixVar     := PB5->PB5_FIXVAR
			nValUni     := 0
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial("SB1")+PB5->PB5_CODPRO)

			_cTS := SB1->B1_TS
	
			If Empty(_cTS)
				_cTS:=GetMv("MV_TESSAI")
			Endif
			
			dbSelectArea("SF4")
			SF4->( DBSetOrder(1) )
			IF !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
			   Return({})
			Endif
			
			dbSelectArea("SB0")
			dbSetOrder(1)
			If dbSeek(xFilial("SB0") + PB5->PB5_CODPRO)   //Verifica se possui preco cadastrado
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณcTabPad e' uma variavel publica para a Venda Rapida, que fornece por qual tabela de ณ
				//ณpreco sera efetuada a Venda. Esta variavel ja' trata os parametros MV_CONFCLI e     ณ
				//ณMV_TABPAD, e, se na Venda for utilizada a Tecla F4 para alterar a Tabela de Precos, ณ
				//ณesta variavel tambem retorna qual tabela de preco foi escolhida.                    ณ
				//ณ30/01/01 - Kelly Christine.                                                         ณ			
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nValUni	:=	&("SB0->B0_PRV" + cTabPad)
				
			EndIf
			
			// Verifica se o Componente do kit tem preco
			// Caso nao tenha Permite o usuario informar o preco.
			If  nValUni = 0
	   		//"Digite o Preco de Tabela do Produto","Produto : " + PB5->PB5_CODPRO , @nValUni, "SALARIOS",
				If !LjGetPreco(STR053,STR054 + PB5->PB5_CODPRO , @nValUni, "SALARIOS",)
               Return(aRetorno)
            Endif
			Endif
			
			//Aplica desconto do KIT
			nValUni := nValUni - (nValUni * (PB5->PB5_DESCON/100))

			cProd     := PB5->PB5_CODPRO
			nQuant    := IIF(UPPER(cFixVar) == "V",PB5->PB5_QUANT * nTmpQuant,PB5->PB5_QUANT)
			cDescPro  := SB1->B1_DESC
			nDesc     := 0
			nPerDesc  := 0
			cLocal    := SB1->B1_LOCPAD

			//Verificar o estoque se o MV_ESTNEG estiver com "N"
			_cTes    := Iif(!Empty(SB1->B1_TS),SB1->B1_TS,GetMV("MV_TESSAI"))						
			If !KEstNeg(_cTes,cProd,cLocal,cDescPro,nQuant)			
				RestArea(aArea)
				Return(aRetorno)
			EndIf

			//Aplica Promocao - Sobre Produto
			lBrinde:=.F.
			aRet := KEXA640(PB5->PB5_CODPRO,IIF(UPPER(PB5->PB5_FIXVAR)=="V",PB5->PB5_QUANT * nQuant,PB5->PB5_QUANT),SA1->A1_COD,SA1->A1_LOJA,nValUni,.F.)
			If  aRet[1,1] == "D" .Or. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
				nValUni := aRet[1,2]
			ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
				// aRet[1,3]  Produto aRet[1,4]  Quantidade aRet[1,2]  Preco
				lBrinde:=.T.
			EndIf

			nTotIt    :=(nValUni * nQuant)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			If cPaisLoc == "BRA"                                          			
			   VerIPI()			
			Else
		       Lj220ImpLoc(cCodProd, .T., @nQuant, @nValUni, cCodProd, , nTotIt, nDesc,_cTes,@_nVlrImpos,.T.,,;
		                   nValUni)
		    EndIf   
			
			AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
			cProd,nQuant,nDesc,nValUni,@nTot,;
			nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
			cLocal,@nPas++,@nVlrIPI  )

			//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
			//quais itens do envelope foram cancelados, alterando se necessario a matriz.
			//
			//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
			Aadd(aItensPA2, {"","","",cProd,nIt,"","","N","N",""})

			_nItAnt   := nIt
			_cProdAnt := cProd
					
			If lBrinde
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+aRet[1,3])

				_cTS := SB1->B1_TS
	
				If Empty(_cTS)
					_cTS:=GetMv("MV_TESSAI")
				Endif
			
				dbSelectArea("SF4")
				SF4->( DBSetOrder(1) )
				If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
    			   Return({})
	    		Endif
							
				dbSelectArea("SB0")
				dbSetOrder(1)
				dbSeek(xFilial("SB0")+aRet[1,3])
				
				cProd     :=aRet[1,3]  // Produto
				nQuant    :=aRet[1,4]  // Valor
				cDescPro  :=SB1->B1_DESC
				nDesc     :=0
				nPerDesc  :=0
				cLocal    :=SB1->B1_LOCPAD
				nValUni   :=aRet[1,2]
				nTotIt    :=( nValUni * nQuant)

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If cPaisLoc == "BRA"
				   VerIPI()			
				Else 
				   nValTotIV  := 0
				EndIf   
							
				AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
				cProd,nQuant,nDesc,nValUni,@nTot,;
				nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
				cLocal,@nPas++,@nVlrIPI  )

				//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
				//quais itens do envelope foram cancelados, alterando se necessario a matriz.
				//
				//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N, BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
				Aadd(aItensPA2, {"","","",cProd,nIt,"","","N","S",_cProdAnt+STRZERO(_nItAnt,3)})

				//Adiciona no acols para localizacoes                
				If cPaisLoc # "BRA"
					Lj220SimaCols(cProd, nQuant, nValUni, _cTS)				
					AAdd(aImps,{0,0,0,0,0,{}})					
				EndIf
					
			EndIF
			
			nQuant := nQtKit		//Retorna quantidade do Kit
			
			PB5->(DBSKIP())
			
		Enddo
		
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se a quantidade de itens nao ultrapassa o permitido na NFณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !KdverItens()
		
	  		aItensVenda := aClone(aItensAnt)
			aItensTela  := aClone(aTelaAnt)
			nTot        := nTotAnt
			cProd       := aItensAnt[Len(aItensAnt),3]
			nQuant      := aItensAnt[Len(aItensAnt),2] 
			cDescPro    := aItensAnt[Len(aItensAnt),5] 
			nTotIt      := aItensAnt[Len(aItensAnt),4] 
			nValUni     := aItensAnt[Len(aItensAnt),8] 
			nIt         := nItemRet 
			nPas        := nPasRet
			nAlt        := nAltRet

			oListFita:SetItems( aItensTela )
			oListFita:GoBottom()
			oListFita:Refresh()
			
		EndIf			
	
		Lj220Paint(cProd,oFotoProd)

		AADD(aRetorno,{cProd,cDescPro,nQuant,nValUni,nTotIt,nTot,nIt,nPas,nAlt,nQuantb})
		
	Else
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		If dbSeek(xFilial("SB1")+cCodProd)
    
			_cTS := SB1->B1_TS
	
			If Empty(_cTS)
				_cTS:=GetMv("MV_TESSAI")
			Endif
			
			dbSelectArea("SF4")
			SF4->( DBSetOrder(1) )
			If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
			   Return({})
			Endif
			
			dbSelectArea("SB0")
			dbSetOrder(1)
			If dbSeek(xFilial("SB0") +cCodProd)   //Verifica se possui preco cadastrado
				nValUni	:=	&("SB0->B0_PRV" + cTabPad)
			Endif
			
			If  nValUni = 0
				//"Digite o Preco de Tabela do Produto","Produto : "+ cCodProd , @nValUni, "SALARIOS",
				IF !LjGetPreco(STR053,STR054 + cCodProd , @nValUni, "SALARIOS",)
               Return(aRetorno)
            Endif
			Endif
			
			cProd     := cCodProd
			nQuant    := nTmpQuant * IIF(lCodBar,SLK->LK_QUANT,1)
			cDescPro  := SB1->B1_DESC
			nDesc     := 0
			nPerDesc  := 0
			cLocal    := SB1->B1_LOCPAD
			lCliente  := .t.

			//Verificar o estoque se o MV_ESTNEG estiver com "N"
			_cTes    := Iif(!Empty(SB1->B1_TS),SB1->B1_TS,GetMV("MV_TESSAI"))						
			If !KEstNeg(_cTes,cCodProd,cLocal,cDescPro,nQuant)			
				RestArea(aArea)
				Return(aRetorno)
			EndIf
						
			//Aplica Promocao - Sobre Produto
			lBrinde:=.F.
			aRet := KEXA640(cCodProd, nQuant,SA1->A1_COD,SA1->A1_LOJA,nValUni,.F.)
			If aRet[1,1] == "D" .Or. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
				nValUni := aRet[1,2]
			ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
				// aRet[1,3]  Produto aRet[1,4]  Quantidade aRet[1,2]  Preco
				lBrinde:=.T.
			EndIf

			nTotIt    := (nValUni * nQuant)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
			If cPaisLoc == "BRA"                                          			
			   VerIPI()			
			Else
		       Lj220ImpLoc(cCodProd, .T., @nQuant, @nValUni, cCodProd, , @nTotIt, nDesc,_cTes,@_nVlrImpos,.T.,,;
		                   nValUni)
		    EndIf   
							
			AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
			cCodProd,nQuant,nDesc,nValUni,@nTot,;
			nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
			cLocal,@nPas++,@nVlrIPI  )

			//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
			//quais itens do envelope foram cancelados, alterando se necessario a matriz.
			//
			//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
			Aadd(aItensPA2, {"","","",cProd,nIt,"","","N","N",""})

			_nItAnt   := nIt
			_cProdAnt := cProd
						
			If lBrinde
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+aRet[1,3])
			
				_cTS := SB1->B1_TS
	
				If Empty(_cTS)
					_cTS:=GetMv("MV_TESSAI")
				Endif
				
				dbSelectArea("SF4")
				SF4->( DBSetOrder(1) )
				If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
    			   Return({})
	    		Endif
				
				dbSelectArea("SB0")
				dbSetOrder(1)
				dbSeek(xFilial("SB0")+aRet[1,3])
				
				cProd     :=aRet[1,3]   // Produto
				nQuant    :=aRet[1,4]   // Valor
				cDescPro  :=SB1->B1_DESC
				nDesc     :=0
				nPerDesc  :=0
				cLocal    :=SB1->B1_LOCPAD
				nValUni   :=aRet[1,2]
				nTotIt    :=( nValUni * nQuant)

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If cPaisLoc == "BRA"
				   VerIPI()			
				Else 
				   nValTotIV  := 0
				EndIf   
							
				AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
				cProd,nQuant,nDesc,nValUni,@nTot,;
				nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
				cLocal,@nPas++,@nVlrIPI  )

				//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
				//quais itens do envelope foram cancelados, alterando se necessario a matriz.
				//
				//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
				Aadd(aItensPA2, {"","","",cProd,nIt,"","","N","S",_cProdAnt+STRZERO(_nItAnt,3)})

				If cPaisLoc # "BRA"
					Lj220SimaCols(cProd, nQuant, nValUni, _cTS)				
					AAdd(aImps,{0,0,0,0,0,{}})					
				EndIf
							
			EndIF

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se a quantidade de itens nao ultrapassa o permitido na NFณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If !KdverItens()
			
				aItensVenda := aClone(aItensAnt)
				aItensTela  := aClone(aTelaAnt)
				nTot        := nTotAnt
				cProd       := aItensAnt[Len(aItensAnt),3]
				nQuant      := aItensAnt[Len(aItensAnt),2] 
				nTotIt      := aItensAnt[Len(aItensAnt),4] 
				nValUni     := aItensAnt[Len(aItensAnt),8] 
				cDescPro    := aItensAnt[Len(aItensAnt),5] 
				nIt         := nItemRet 
				nPas        := nPasRet
				nAlt        := nAltRet
		
				oListFita:SetItems( aItensTela )
				oListFita:GoBottom()
				oListFita:Refresh()
				
			EndIf			
	
			Lj220Paint(cProd,oFotoProd)
			
			AADD(aRetorno,{cProd,cDescPro,nQuant,nValUni,nTotIt,nTot,nIt,nPas,nAlt,nQuantb})

		Endif
		
	EndIf
EndIf

RestArea(aArea)

Return(aRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ  fImpOrc บ Autor ณ Ronaldo Ricardo    บ Data ณ  10/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Busca desconto para o Kit                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function fImpOrc()

Local lValEnv ,lEnvVal
Local cCodSin := GetMV("MV_SINAPRO") + Space(15-Len(GetMV("MV_SINAPRO")))
Local cItem
Local _cTes       := ""
Local _nVlrImpos  := 0
Local lSinalPg    := .F.
Local nPosEnv     := 0
Local _nTotItens  := 0
Local _lFatBat    := .F.
Local lDevolve := .F.                  
Local lDevAnticipo:= .F.
Local xi

For xi:=1 to Len(aItens)
	lValEnv := VerItens(xi)  //Verifica se o Envelope ja foi incluido na Venda
	If !lValEnv
		Loop
	EndIf
	lEnvVal := VerVal(xi)    //Verifica se existem itens com valor igual a Zero no Envelope
	If !lEnvVal
		Loop
	EndIf
	
	//Verifica se o parametro MV_IMFISC $ "D|E" , se o Envelope tem sinal e se nao e
	//faturamento em batch
	If cImFisc $ "D|E" .and. VerSin() .And. !FatBat()
		//#define STR0141 "O envelope "+Subs(aItens[xi],2,10)+" possui um sinal que ja gerou ORCAMENTO e so pode ser"
		//#define STR0138 "vendido utilizando-se a Venda Balcao."
		MsgAlert(STR061+chr(13)+STR058)
		Loop
	Endif
	
	/*	If cPaisLoc == "CHI"		//Chile
	If FatBat()		//Verifica se o envelope e de cliente com faturamento em batch
	MsgAlert(OemToAnsi(STR0117)+SubStr(aItens[xi],2,10)+OemToAnsi(STR0118)+SubStr(aItens[xi],15,6)+"-"+SubStr(aItens[xi],21,2)+CHR(13)+;		//"O Envelope : "  ### " do Cliente : "
	OemToAnsi(STR0136))	//" nao pode ser faturado por esta rotina."+CHR(13)+"Utilize o faturamento!"
	Loop
	EndIf
	//No Mexico nao ira bloquear a venda de Envelopes Faturados
	Endif
	*/
	AADD(aItensGeral,aItens[xi])
	If Subs(aItens[xi],1,1) == "E"
		dbSelectArea("PA1")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(xFilial("PA1")+Subs(aItens[xi],2,10)+Subs(aItens[xi],15,8))
			
			// Antes de trabalhar com o parametro D, E e F e importante
			// Termos certeza que o valor do sinal foi pago.
			If ALLTRIM(cIMFISC) $ "D|E|F|A"  .And.  PA1->PA1_SINAL > 0
				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(xFilial("SA1")+PA1->PA1_CODCLI+PA1->PA1_LOJA)
					_lFatBat  := SA1->A1_FATBAT == "S"
				EndIf
				
				If !_lFatBat
					DbSelectArea("SL1")
					DbSetOrder(1)
					If DbSeek(xFilial("SL1")+PA1->PA1_NUM)
						lSinalPg := !Empty( SL1->L1_DOC )
					Endif
					If !lSinalPg .Or. AllTrim(SL1->L1_STATUS) == "D"
						nPosEnv  := Ascan(aItens,{|x| Substr(x,2,10) == PA1->PA1_ENVELO .And.;
						Substr(x,15,8) == PA1->PA1_CODCLI+PA1->PA1_LOJA})
						If nPosEnv  > 0
							ADel(aItens,nPosEnv)
							ASize(aItens, Len(aItens)-1)
						EndIf

						lDevolve := .t.				
                       
					Else

					   	DbSelectArea("SL2")
						DbSetOrder(1)
			   
					   	DbSeek(xFilial("SL2")+PA1->PA1_NUM)
               
						While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+PA1->PA1_NUM

							If 	(	SL2->L2_PRODUTO+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV ==; 
									cCodSin+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA ) .And.;
								(	SL2->L2_STATUS == "D"	)
	
								lDevolve := .t.				
						
								Exit
							
							EndIf
					
							dbSkip()
					
						EndDo
											
					EndIf
			
					If lDevolve

						MsgStop(STR064 + chr(13) + ;  //"Nao e possivel faturar o envelope!"
						STR065+PA1->PA1_NUM+IIf(!lSinalPg,STR066,STR067))  //"O orcamento do sinal(Num. "###") nao foi finalizado."###") esta com status Devolvido"

						Return(.F.)
					EndIf		   
	
					//Se cliente e faturamento em batch, naum verifica orcamento porque naum eh gerado
				Else
					lSinalPg  := .T.
				EndIf
			Endif
			
			lApliProm := .T.
			
			//Verifica se aplica promocao para Envelopes Importados
			//
			If Upper(Alltrim(cPromImp)) == "S"
				DbSelectArea("PA5")
				DbSetOrder(1)
				If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
					If PA5->PA5_STATUS == "I"
						lApliProm := .F.
					EndIf
				EndIf
			EndIf
			
			dbSelectArea("PA2")
			dbSetOrder(1)
			If dbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
				While PA2->PA2_ENVELO==Subs(aItens[xi],2,10) .and. (PA2->PA2_CLIENT+PA2->PA2_LOJA) == Subs(aItens[xi],15,8)
					
					dbSelectArea("SB1")
					dbSetOrder(1)
					dbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
					
					_cTS := SB1->B1_TS
					
					If Empty(_cTS)
						_cTS:=GetMv("MV_TESSAI")
					Endif
					
					dbSelectArea("SF4")
					SF4->( DBSetOrder(1) )
					If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
    		    	   Return({})
	        		Endif				
					
					dbSelectArea("SB0")
					dbSetOrder(1)
					dbSeek(xFilial("SB0")+PA2->PA2_PRODUT)
					
					cCodProd  := PA2->PA2_PRODUT
					nQuant    := PA2->PA2_QUANT
					cProd     := PA2->PA2_PRODUT
					nQuant    := PA2->PA2_QUANT
					nValUni   := PA2->PA2_VRUNIT
					cDescPro  := SUBSTR(Alltrim(PA1->PA1_ENVELO)+ "-" + SB1->B1_DESC ,1,30)
					nDesc     := 0
					nPerDesc  := 0
					cLocal    := SB1->B1_LOCPAD
					_cTES     := Iif(!Empty(SB1->B1_TS),SB1->B1_TS,GetMV("MV_TESSAI"))
					
					lBrinde   := .F.
					lPromo    := .F.
					
					If lApliProm
						aRet := KEXA640(cCodProd,nQuant,SA1->A1_COD,SA1->A1_LOJA,nValUni,.T.)
						
						If aRet[1,1] == "D" .Or. aRet[1,1] == "V"      //Se a promocao for de desconto ou preco
							nValUni := aRet[1,2]
							lPromo  := .T.
						ElseIf  aRet[1,1] == "B"		//Se a promocao for de brinde
							// aRet[1,3]  Produto aRet[1,4]  Quantidade aRet[1,2]  Preco
							lBrinde:=.T.
						EndIf
					EndIf
					
					//Calcula rateio do sinal
					nTotIt    := (nValUni * PA2->PA2_QUANT) //- IF(lEnvelope,PA2->PA2_RTSINA,0)  //ALMEIDA - tirado rateio do sinal
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณRecebe .01 caso nao seja brinde e <> de (El Salvador e Guatemala) ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If nTotit <= 0 .And. (Empty(PA2->PA2_BRINDE) .And. !cPaisLoc $ ("SAL|GUA|NIC") )
						nTotIt := .01
					Endif
					nValUni   := nTotIt / nQuant
					_nTotItens += nTotIt
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If cPaisLoc == "BRA"
						VerIPI()
					Else
						Lj220ImpLoc(cProd, .T., @nQuant, @nValUni, cProd, , nTotIt, 0,_cTes,@_nVlrImpos,.T.,,;
						nValUni)
					EndIf
					
					AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
					cProd,nQuant,nDesc,nValUni,@nTot,;
					nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
					cLocal,@nPas++,@nVlrIPI  )
					
					//
					//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
					//quais itens do envelope foram cancelados, alterando se necessario a matriz.
					//
					//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
					//Verifica se esta incluindo um envelope de cliente faturamento em batch que ja tenha o brinde
					//adicionado na precificacao
					If !Empty(PA2->PA2_BRINDE) .And. SA1->A1_FATBAT == "S"
						If nIt - 1 > 0	//verifica se pode usar o item anterior
							Aadd(aItensPA2, {PA2->PA2_ENVELO,PA2->PA2_CLIENT,PA2->PA2_LOJA,PA2->PA2_PRODUT,nIt,PA2->PA2_ITEM,"","N","S",_cProdAnt+STRZERO(_nItAnt,3)})
						EndIf
					Else
						Aadd(aItensPA2, {PA2->PA2_ENVELO,PA2->PA2_CLIENT,PA2->PA2_LOJA,PA2->PA2_PRODUT,nIt,PA2->PA2_ITEM,"","N","N",""})
					EndIf
					_nItAnt   := nIt
					_cProdAnt := PA2->PA2_PRODUT
					
					If lBrinde
						
						dbSelectArea("SB1")
						dbSetOrder(1)
						dbSeek(xFilial("SB1")+aRet[1,3])
						
						_cTS := SB1->B1_TS
						
						If Empty(_cTS)
							_cTS:=GetMv("MV_TESSAI")
						Endif
						
						dbSelectArea("SF4")
						SF4->( DBSetOrder(1) )
						If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
            			   Return({})
			            Endif
						
						dbSelectArea("SB0")
						dbSetOrder(1)
						dbSeek(xFilial("SB0")+aRet[1,3])
						
						cProd     :=aRet[1,3]  // Produto
						nQuant    :=aRet[1,4]  // Valor
						cDescPro  :=SB1->B1_DESC
						nDesc     :=0
						nPerDesc  :=0
						cLocal    :=SB1->B1_LOCPAD
						nValUni   :=aRet[1,2]
						nTotIt    :=( nValUni * nQuant)
						_nTotItens += nTotIt
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If cPaisLoc == "BRA"
							VerIPI()
						Else
							nValTotIV  := 0
						EndIf
						
						AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
						cProd,nQuant,nDesc,nValUni,@nTot,;
						nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
						cLocal,@nPas++,@nVlrIPI  )
						
						//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
						//quais itens do envelope foram cancelados, alterando se necessario a matriz.
						//
						//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
						Aadd(aItensPA2, {"","","",cProd,nIt,"","","N","S",_cProdAnt+STRZERO(_nItAnt,3)})
						
						If cPaisLoc # "BRA"
							Lj220SimaCols(cProd, nQuant, nValUni, _cTS)
							AAdd(aImps,{0,0,0,0,0,{}})
						EndIf
						
					EndIF
					
					dbSelectArea("PA2")
					dbSkip()
					
				EndDo
				
				nDescAlm := nDescAlm + PA1->PA1_SINAL
				
				If cPaisLoc <> "BRA"
					
					//Lancar Sinal Negativo	se parametro MV_IMFISC $ "A|F"
					If 	PA1->PA1_SINAL > 0 .And. cImFisc $  "A|F"
						 
						DbSelectArea("SL2")
						DbSetOrder(5)
					   	DbSeek(xFilial("SL2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
               
						While 	SL2->L2_FILIAL+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV == ;
								xFilial("SL2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA

								If 	(SL2->L2_NUM == PA1->PA1_NUM) .AND. (SL2->L2_STATUS == "D")
									lDevAnticipo := .T.				
									Exit
								EndIf
					
								dbSkip()
						EndDo

            		    If !lDevAnticipo

							dbSelectArea("SB1")
							dbSetOrder(1)
							dbSeek(xFilial("SB1")+cCodSin)
						
							_cTS := SB1->B1_TS
						
							If Empty(_cTS)
								_cTS:=GetMv("MV_TESSAI")
							Endif
						
							dbSelectArea("SF4")
							SF4->( DBSetOrder(1) )
							If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
                			   Return({})
                			Endif
						
							dbSelectArea("SB0")
							dbSetOrder(1)
							dbSeek(xFilial("SB0")+CCodSin)
						
							cProd     := SB1->B1_COD  // Produto
							nQuant    := 1
							cDescPro  := SB1->B1_DESC
							nDesc     := 0
							nPerDesc  := 0
							cLocal    := SB1->B1_LOCPAD
							nValUni   := (-1) * Round(PA1->PA1_SINAL,nDecs)
							nTotIt    := (-1) * Round(PA1->PA1_SINAL,nDecs)
						
							Lj220ImpLoc(cProd, .T., @nQuant, @nValUni, cProd, , nTotIt, 0,_cTes,@_nVlrImpos,.T.,,;
							nValUni)
						
							AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
							cProd,nQuant,nDesc,nValUni,@nTot,;
							nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
							cLocal,@nPas++,@nVlrIPI  )
						
							//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
							//quais itens do envelope foram cancelados, alterando se necessario a matriz.
							//
							//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE /SN,PROD. ORIGINOU BRINDE+ITEM}
							Aadd(aItensPA2, {PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,cProd,nIt,"","","N","N",""})
							_lSinalMaior  := PA1->PA1_SINAL > _nTotItens
						Endif
					Endif
				Endif
			Endif
		Else
			//MsgAlert(OemToAnsi(STR014))
			//aItens := {}
			If !JanelaAtiva
				oList:Refresh()
			Endif
		Endif
	ElseIf Subs(aItens[xi],1,1) == "O"
		dbSelectArea("SL1")
		dbSetOrder(1)
		If dbSeek(xFilial("SL1")+Subs(aItens[xi],2,6))
			dbSelectArea("SL2")
			dbSetOrder(1)
			If dbSeek(xFilial("SL2")+SL1->L1_NUM)
				While SL2->L2_NUM==Subs(aItens[xi],2,6)
					dbSelectArea("SB1")
					dbSetOrder(1)
					dbSeek(xFilial("SB1")+SL2->L2_PRODUTO)
					
					_cTS := SB1->B1_TS
					
					If Empty(_cTS)
						_cTS:=GetMv("MV_TESSAI")
					Endif
					
					dbSelectArea("SF4")
					SF4->( DBSetOrder(1) )
					If !SF4->( DBSeek( xFilial("SF4") + _cTS ) )
					   Return({})
					Endif
					
					cProd     :=SL2->L2_PRODUTO
					nQuant    :=SL2->L2_QUANT
					cDescPro  :=SB1->B1_DESC
					nDesc     :=SL2->L2_VALDESC
					nPerDesc  :=SL2->L2_DESC
					nValUni   :=SL2->L2_VRUNIT
					nTotIt    :=SL2->L2_VLRITEM
					cLocal    :=SB1->B1_LOCPAD
					
					//
					//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
					//quais itens do envelope foram cancelados, alterando se necessario a matriz.
					//
					If !Empty(SL2->L2_ENVELO)
						//Faltam informacoes sobre o item no PA2, para adicionar no ultimo registro da matriz aItensPA2
						//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
						Aadd(aItensPA2, {SL2->L2_ENVELO,SL2->L2_CLIENV,SL2->L2_LOJENV,SL2->L2_PRODUTO,nIt+1,"","","N","N",""})
						AADD(aItensGeral,"E" + SL2->L2_ENVELO + " - " + SL2->L2_CLIENV+SL2->L2_LOJENV)
					EndIf
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณVerifica se o Item tem IPI para a funcao AcumulaItem.   ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If cPaisLoc == "BRA"
						VerIPI()
					EndIf
					
					AcumulaItem(cLoteCtl,cNLote,cLocaliz,cNSerie,cBConta,;
					cProd,nQuant,nDesc,nValUni,@nTot,;
					nTotIt,@nAlt,cDescPro,@nIt,nPerDesc,nValUni,;
					cLocal,@nPas++,@nVlrIPI  )
					
					//Adiciona na matriz aItensPA2 para controlar no ponto de entrada KEXF390,
					//quais itens do envelope foram cancelados, alterando se necessario a matriz.
					//
					//aItensPA2 := {ENVELOPE,CLIENTE,LOJA,PRODUTO,ITEM DA VENDA RAPIDA,ITEM DO PA2,ITEM DO SL2,DELETADO S/N,BRINDE S/N,PROD. ORIGINOU BRINDE+ITEM}
					Aadd(aItensPA2, {"","","",cProd,nIt,"","","N","N",""})
					
					dbSelectArea("SL2")
					dbSkip()
				EndDo
			EndIF
		EndIF
	EndIf
Next xi

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a quantidade de itens nao ultrapassa o permitido na NFณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !KdverItens()

	aItensVenda := aClone(aItensAnt)
	nTot        := nTotAnt
	
	If !Empty(Len(aItensAnt))
	
		aItensTela  := aClone(aTelaAnt)
		cProd       := aItensAnt[Len(aItensAnt),3]
		nQuant      := aItensAnt[Len(aItensAnt),2] 
		nTotIt      := aItensAnt[Len(aItensAnt),4] 
		nValUni     := aItensAnt[Len(aItensAnt),8] 
		cDescPro    := aItensAnt[Len(aItensAnt),5] 
		nIt         := nItemRet 
		nPas        := nPasRet
		nAlt        := nAltRet

		oListFita:SetItems( aItensTela )
		oListFita:GoBottom()
		oListFita:Refresh()
		
	Else
	
		aItensTela	:= {}
		cProd       := "  "
		nQuant      := nTmpQuant
		nTotIt      := 0
		nValUni     := 0
		cDescPro    := " "
		nIt         := nItemRet 
		nPas        := nPasRet
		nAlt        := nAltRet

		oListFita:Move(255,350,221,0,.t.)
		oListFita:Reset()
		oListFita:Refresh()

	EndIf
	
EndIf			

//Efetua a troca da foto na venda rapida
Lj220Paint(cProd,oFotoProd)

AADD(aRetorno,{cProd,cDescPro,nQuant,nValUni,nTotIt,nTot,nIt,nPas,nAlt,nQuantb})

If !lVerAst
	Close(mkwdlg)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCaptaEnv  บ Autor ณ Cleber Souza       บ Data ณ  26/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Captar os envelopes e adicionar no ListBox.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CaptaEnv()

Local aCampos    := {}
Local aArqTmp    := {}
Local aReg       := {}
Local nLin       := 0
Local nPos       := 0

// Monta a Extrutura do Arquivo Temporario
aTam:=TamSX3("PA1_OK")
AADD(aArqTmp,{"TRB_OK"    ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_ENVELO")
AADD(aArqTmp,{"TRB_ENVELO","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_CODCLI")
AADD(aArqTmp,{"TRB_CODCLI","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_LOJA")
AADD(aArqTmp,{"TRB_LOJA","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_NOMCLI")
AADD(aArqTmp,{"TRB_NOMCLI","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_TELCLI")
AADD(aArqTmp,{"TRB_TELCLI","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAPRE")
AADD(aArqTmp,{"TRB_DTAPRE","D",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAINC")
AADD(aArqTmp,{"TRB_DTAINC","D",aTam[1],aTam[2]})

// Cria Arquivo Temporario com  os Campos
cNomeArq:=CriaTrab(aArqTmp)
dbUseArea(.T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )

// Define Indices e Filtros

If lFiltraCli
	cFiltro   := "xFilial('PA1') == PA1->PA1_FILIAL .and.  PA1->PA1_FLGSTA $'P/N'"+;
	".and. PA1_CODCLI == SA1->A1_COD  .and. PA1_LOJA == SA1->A1_LOJA"
Else
	cFiltro   := "xFilial('PA1') == PA1->PA1_FILIAL .and. PA1->PA1_FLGSTA $'P/N'"
Endif


dIndexPA1 := "PA1->PA1_FILIAL+PA1->PA1_ENVELO+DTOS(PA1->PA1_DTAPRE)" // "PA1->PA1_FILIAL+DTOS(PA1->PA1_DTAPRE)" - Farineli

// Filtra o Arquivo PA1
cTrabPA1 := CriaTrab(nil,.f.)
DbSelectArea("PA1")
IndRegua("PA1",cTrabPA1,dIndexPA1,,cFiltro,OemToAnsi(STR020))
dbgotop()


// Monta o Arquivo Temporario
DbSelectArea("PA1")
While !PA1->(eof())
	aadd(areg,recno())    // GUARDA O REGISTRO CORRESPONDENTE
	RecLock("TRB",.T.)
	TRB->TRB_OK    :=PA1->PA1_OK
	TRB->TRB_ENVELO:=PA1->PA1_ENVELO
	TRB->TRB_CODCLI:=PA1->PA1_CODCLI
	TRB->TRB_LOJA  :=PA1->PA1_LOJA
	TRB->TRB_NOMCLI:=PA1->PA1_NOMCLI
	TRB->TRB_TELCLI:=PA1->PA1_TELCLI
	TRB->TRB_DTAPRE:=PA1->PA1_DTAPRE
	TRB->TRB_DTAINC:=PA1->PA1_DTAINC
	MsUnlock()
	PA1->(DBSKIP())
Enddo


// Matriz utilizada para Visualizar na Tela o Browse
DbSelectArea("TRB")
dbGoTop()

AADD(aCampos,{"TRB_OK","OK"})
AADD(aCampos,{"TRB_ENVELO",OemToAnsi(STR015)})
AADD(aCampos,{"TRB_NOMCLI",OemToAnsi(STR016)})
AADD(aCampos,{"TRB_TELCLI",OemToAnsi(STR017)})   // Nao precisa por Picture
AADD(aCampos,{"TRB_DTAPRE",OemToAnsi(STR018)})
AADD(aCampos,{"TRB_DTAINC",OemToAnsi(STR019)})


lJaneCont:=.F.
@ 229,121 To 412,672 Dialog dupdlg Title OemToAnsi(STR021)
@ 1,3 To 71,267
@ 6,8 TO 66,262 BROWSE "TRB" FIELDS aCampos MARK "TRB_OK" Object oBrwEnv
@ 74,231 BmpButton Type 1 Action (lJaneCont:=.T.,IncluiEnv())


dbSelectArea("TRB")
dbGoTop()
While !TRB->(EOF())
	RecLock("TRB",.f.)
	TRB->TRB_OK := ThisMark()
	MsUnlock()
	TRB->(dbSkip())
EndDo
dbGoTop()
Dlgrefresh(dupdlg)

Activate Dialog dupdlg CENTERED VALID lJaneCont

TRB->(DBCLOSEAREA())
Ferase(cNomeArq+".DBF")
Ferase(cTrabPA1+OrdBagExt())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCaptaOrc  บ Autor ณ Cleber Souza       บ Data ณ  26/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Captar os Orcamentos e adicionar no ListBox.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CaptaOrc()

Local aCampos  := {}
Local aArqTmp  := {}
Local aReg     := {}
Local nLin     := 0
Local nPos     := 0
Local cFiltro  := ""
Local dIndexSL1:= ""

// Monta a Extrutura do Arquivo Temporario
aTam:=TamSX3("L1_OK")
AADD(aArqTmp,{"TRB_OK"     ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("L1_NUM")
AADD(aArqTmp,{"TRB_NUM"    ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("L1_CLIENTE")
AADD(aArqTmp,{"TRB_CLIENT","C",aTam[1],aTam[2]})
aTam:=TamSX3("L1_LOJA")
AADD(aArqTmp,{"TRB_LOJA"   ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("L1_EMISSAO")
AADD(aArqTmp,{"TRB_EMISSA","D",aTam[1],aTam[2]})
aTam:=TamSX3("L1_VEND")
AADD(aArqTmp,{"TRB_VEND"   ,"C",aTam[1],aTam[2]})

// Define Indices e Filtros
//cFiltro   := "SL1->L1_DOC == ' '"
cFiltro   := "Empty(SL1->L1_DOC)"
dIndexSL1 :="SL1->L1_FILIAL+SL1->L1_NUM"

// Cria Arquivo Temporario com  os Campos
cNomeArq:=CriaTrab(aArqTmp)
dbUseArea( .T.,, cNomeArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )

// Filtra o Arquivo SL1
DbSelectArea("SL1")
cTrabSL1 := CriaTrab(nil,.f.)
IndRegua("SL1",cTrabSL1,dIndexSL1,,cFiltro,OemToAnsi(STR027) )
dbgotop()

// Monta o Arquivo Temporario
DbSelectArea("SL1")
While !SL1->(eof())
	aadd(areg,recno())    // GUARDA O REGISTRO CORRESPONDENTE
	RecLock("TRB",.T.)
	TRB->TRB_OK      := SL1->L1_OK
	TRB->TRB_NUM     := SL1->L1_NUM
	TRB->TRB_CLIENT  := SL1->L1_CLIENTE
	TRB->TRB_EMISSA  := SL1->L1_EMISSAO
	TRB->TRB_VEND    := SL1->L1_VEND
	MsUnlock()
	SL1->(DBSKIP())
Enddo

// Matriz utilizada para Visualizar na Tela o Browse
DbSelectArea("TRB")
dbGoTop()

AADD(aCampos,{"TRB_OK",""})
AADD(aCampos,{"TRB_NUM",OemToAnsi(STR023)})
AADD(aCampos,{"TRB_CLIENT",OemToAnsi(STR024)})
AADD(aCampos,{"TRB_EMISSA",OemToAnsi(STR025)})   // Nao precisa por Picture
AADD(aCampos,{"TRB_VEND",OemToAnsi(STR026)})

lJaneCont:=.F.
@ 229,121 To 412,672 Dialog dupdlg2 Title OemToAnsi(STR028)
@ 1,3 To 71,267
@ 6,8 TO 66,262 BROWSE "TRB" FIELDS aCampos MARK "TRB_OK"
@ 74,231 BmpButton Type 1 Action (lJaneCont:=.T.,IncluiOrc())


dbSelectArea("TRB")
dbGoTop()
While !TRB->(EOF())
	RecLock("TRB",.f.)
	TRB->TRB_OK := ThisMark()
	MsUnlock()
	TRB->(dbSkip())
EndDo

dbGoTop()
Dlgrefresh(dupdlg2)
Activate Dialog dupdlg2 CENTERED  VALID lJaneCont

TRB->(DBCLOSEAREA())
Ferase(cNomeArq +".DBF")
Ferase(cTrabSL1+OrdBagExt())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIncluiEnv บ Autor ณ Cleber Souza       บ Data ณ  26/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Captar os envelopes e adicionar no ListBox.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function IncluiEnv()

Local nW

dbGotop()

While !EOF()
	
	For nW:=1 to Len(aItens)
		If  TRB->TRB_ENVELO == Substr(aItens[nW],2,10) .and. TRB->TRB_CODCLI == Substr(aItens[nW],15,6) .and. TRB->TRB_LOJA == Substr(aItens[nW],21,2)
			MsgAlert(OemToAnsi(STR022))
			lEnc := .T.
			Loop
		EndIF
	Next nW
	
	If lEnc
		lEnc := .F.
		dbSkip()
		Loop
	EndIF
	
	If Marked("TRB_OK")
		cEnv := Alltrim(TRB->TRB_ENVELO) + Space(10 - Len(Alltrim(TRB->TRB_ENVELO)))
		AADD(aItens,"E" + cEnv + " - " + TRB->TRB_CODCLI+TRB->TRB_LOJA)
		nList++
		nLin := Len(aItens)
		ObjectMethod(oList,"SetItems(aItens)")
		oList:Refresh()
	Endif
	
	dbSkip()
	
EndDO

RetIndex("PA1")

Close(dupdlg)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIncluiOrc บ Autor ณ Cleber Souza       บ Data ณ  26/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Captar os Orcamentos e adicionar no ListBox.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function IncluiOrc()
          
Local nW
dbGotop()

While !EOF()
	
	For nW:=1 to Len(aItens)
		If  TRB->TRB_NUM == Substr(aItens[nW],2,6)
			MsgAlert(OemToAnsi(STR029))
			lEncp := .T.
			Loop
		EndIF
	Next nW
	
	If lEncp
		lEncp := .F.
		dbSkip()
		Loop
	EndIF
	
	If Marked("TRB_OK")
		AADD(aItens,"O" + TRB->TRB_NUM + " - " + TRB->TRB_CLIENT)
		nList++
		ObjectMethod(oList,"SetItems(aItens)")
		oList:Refresh()
	Endif
	
	dbSkip()
	
EndDO

RetIndex("SL1")

Close(dupdlg2)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VEnvDup  บ Autor ณ CLEBER DE L. SOUZA บ Data ณ  03/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se existem envelopes com o mesmo numero.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VEnvDup()

//Private cEnvAntP,cEnvelope,cCodCli,cStaAnt,aCampos

dbSelectArea("PA1")
DbSetOrder(1)
DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)

cEnvAntP := PA1->PA1_ENVELO

dbSkip()

If !EOF()
	If cEnvAntP == PA1->PA1_ENVELO
		
		aCampos    := {}
		
		dbSelectArea("PA1")
		
		AADD(aCampos,{"PA1_ENVELO",STR031})
		AADD(aCampos,{"PA1_NOMCLI",STR032})
		AADD(aCampos,{"PA1_LOJA","Loja"})
		AADD(aCampos,{"PA1_TELCLI",STR033})   // Nao precisa por Picture
		AADD(aCampos,{"PA1_DTAPRE",STR034})
		AADD(aCampos,{"PA1_DTAINC",STR035})
		
		cFiltro  := "PA1_ENVELO == cEnvAntP .and. PA1_FLGSTA $'P/N'"
		
		cTrabPA1 := CriaTrab(nil,.f.)
		DbSelectArea("PA1")
		dIndexPA1 :="PA1_FILIAL+PA1_ENVELO+DTOS(PA1_DTAPRE)"
		IndRegua("PA1",cTrabPA1,dIndexPA1,,cFiltro,STR036 )
		dbgotop()
		
		lJaneCont:=.F.
		@ 229,121 To 412,672 Dialog dupdlg Title OemToAnsi(STR037)
		@ 1,3 To 71,267
		@ 6,8 TO 66,262 BROWSE "PA1" FIELDS aCampos
		//   @ 74,231 BmpButton Type 2 Action
		@ 74,231 BmpButton Type 1 Action (lJaneCont:=.T.,Close(dupdlg))
		//   @ 74,186 BmpButton Type 1 Action Close(dupdlg)
		Activate Dialog dupdlg CENTERED Valid lJaneCont
		
		cEnvelope := PA1->PA1_ENVELO
		cCodCli   := PA1->PA1_CODCLI
		cLoja     := PA1->PA1_LOJA
		cStaAnt   := PA1->PA1_FLGSTA
	EndIf
	RetIndex("PA1")
EndIF
dbSelectArea("PA1")
dbSetOrder(1)
dbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerItens บ Autor ณ Ronaldo Ricardo    บ Data ณ  10/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se o Envelope ja foi incluido na Venda Rapida.	  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VerItens(nX)

Local nV,lRet := .T.

For nV := 1 to Len(aItensGeral)
	If Len(aItens) > 0
		If Subs(aItens[nX],2,10)+Subs(aItens[nX],15,8) == Subs(aItensGeral[nV],2,10)+Subs(aItensGeral[nV],15,8)
			MsgBox(OemToAnsi(STR038)+ Subs(aItens[nX],2,10)+OemToAnsi(STR039)+Subs(aItens[nX],15,6) + ;
			OemToAnsi(STR040)+Subs(aItens[nX],21,2) +OemToAnsi(STR041),OemToAnsi(STR006))
			//"O Envelope : " + Subs(aItens[nX],2,10) + " do Cliente : " + Subs(aItens[nX],15,6) + "-" +Subs(aItens[nX],21,2) + " ja foi incluido nesta venda","Atencao!"
			lRet := .F.
		EndIf
	EndIf
Next

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerVal   บ Autor ณ Ronaldo Ricardo    บ Data ณ  16/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se existem itens com valor igual a Zero no    	  บฑฑ
ฑฑบ          ณ Envelope.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VerVal(nB)

Local aArea := GetArea()
Local lRet := .T.

DbSelectArea("PA2")
dbSetOrder(1)
If dbSeek(xFilial("PA2")+Subs(aItens[nB],2,10)+Subs(aItens[nB],15,8))
	While !Eof() .And. PA2->PA2_ENVELO == Subs(aItens[nB],2,10) .And. ;
		PA2->PA2_CLIENT+PA2->PA2_LOJA == Subs(aItens[nB],15,8)
		
      //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
      //ณMensagem de alerta caso o valor seja = 0 e PaisLoc <> El Salvador e Guatema ณ
      //ณla e nao seja brinde.                                                       ณ
      //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (PA2->PA2_VRUNIT * PA2->PA2_QUANT) = 0 .And. (!cPaisLoc $ ("SAL|GUA|NIC") .And. Empty(PA2->PA2_BRINDE))
			lRet := .F.
			MsgBox(OemToAnsi(STR038)+Subs(aItens[nB],2,10)+OemToAnsi(STR039)+Subs(aItens[nB],15,6)+;
			OemToAnsi(STR040)+Subs(aItens[nB],21,2)+OemToAnsi(STR041),OemToAnsi(STR006))
			//"O Envelope : " + Subs(aItens[nB],2,10)+" do Cliente : "+Subs(aItens[nB],15,8)+;
			//" possui itens com valor igual a Zero! Verifique a Precificacao!!"
			Exit
		EndIf
		DbSkip()
	End
Else 
   //"Este envelope nao Possui itens Cadastrados"
   MsgBox(OemToAnsi(STR055),OemToAnsi(STR006))
   lRet := .F.
EndIf

RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFatBat    บ Autor ณ Ronaldo            บ Data ณ  12/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o envelope e de cliente com faturamento em     บฑฑ
ฑฑบ			 ณ batch para nao permitir a venda fora da rotina de fatura-  บฑฑ
ฑฑบ			 ณ mento, pois o mesmo ja gerou pedido de venda.			     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FatBat()

Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaSA1 := SA1->(GetArea())

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial()+SubStr(aItens[xi],15,8))
	If GetMV("MV_INTLJFT") == .T. .and. Upper(Alltrim(SA1->A1_FATBAT)) == "S"   // Parametro de integracao e Cliente faturando em batch (SA1)
		lRet := .T.
	Endif
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerSin    บ Autor ณ Ronaldo            บ Data ณ  06/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o envelope tem sinal.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VerSin()

Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaPA1 := PA1->(GetArea())

DbSelectArea("PA1")
DbSetOrder(1)
If dbSeek(xFilial("PA1")+Subs(aItens[xi],2,10)+Subs(aItens[xi],15,8))
	If PA1->PA1_SINAL # 0
		lRet := .T.
	Endif
EndIf

RestArea(aAreaPA1)
RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerSin    บ Autor ณ Ronaldo            บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica o IPI para a funcao AcumulaItem.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VerIPI()

Local nBaseIpi := 0

If nValUni > 0
	If Upper(SF4->F4_IPI) == "S"  // Caso o produto tenha IPI calcula
		nBaseIpi:= nValUni * Iif(SF4->F4_BASEIPI > 0,SF4->F4_BASEIPI/100,1)
		nVlrIpi := ((nBaseIpi * SB1->B1_IPI) / 100)
		nValUni += nVlrIpi
	EndIf
EndIf
		
Return(.T.)









/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณ KDVerItens ณ Autor ณ Marco Aurelio        	 ณ Data ณ 08.03.04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Valida se a quantidade de itens informada na venda nao          ณฑฑ
ฑฑณ          ณ ultrapassa o limite estabelecido para o formulario de NF quando ณฑฑ
ฑฑณ          ณ se tratar de uma venda com sinal.                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ KDVerItens()    											       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno	 ณ Nenhum       											       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso    	 ณ Generico     											       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum													       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KDVerItens()

Local nMaxItens    := GetMv("MV_SER"+GetMv("MV_LOJANF"),.f.,GetMV("MV_NUMITEN"))	// Maximo de itens na nota fiscal
Local nPosProd     := 3                                            					// Posicao referente ao produto no aItensVend
Local nPosValItem  := 4                                          					// Posicao referente ao valor do item no aItensVend
Local nInd         := 0																// Contador de laco For/Next
Local nTotItens    := 0																// Totalizador de itens do envelope
Local lRet         := .t. 															// Conteudo de retorno
Local cSinaPro     := AllTrim(GETMV("MV_SINAPRO"))									// Codigo referente ao produto SINAL


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao para controlar o numero de itens que serao gerados para impressao ณ
//ณde uma NF quando se tratar de uma venda com sinal.                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If GetMv("MV_KBLOQV",,.F.) .and. !Empty(GetMv("MV_LOJANF")) .and. GetMv("MV_IMFISC")$"AF" 
       
	If aScan(aItensVend,{|x| AllTrim(x[nPosProd]) == cSinaPro .and. x[nPosValItem] < 0}) > 0

		If Len(aItensVend) > nMaxItens	

			MsgAlert(OemtoAnsi(STR068))
		
			lRet := .f.
		
		Endif
	
	EndIf	
EndIf
 
Return lRet

