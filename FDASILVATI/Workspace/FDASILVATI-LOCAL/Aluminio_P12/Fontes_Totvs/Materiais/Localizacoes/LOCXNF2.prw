#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TOPCONN.CH"
#INCLUDE "LOCXNF2.CH"
#INCLUDE "FWBROWSE.CH"

//Tipos de validacao de parametros
#Define SpEmpty 1

 Static nFatF3TpAn := 0 // Motivo de Anulacao para Republica Dominicana gravada em MATXFIS

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103VFold ³ Autor ³ Edson Maricate        ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o calculo de valores para campos Totalizadores.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Referencia ( vide MATXFIS)                         ³±±
±±³          ³ ExpC2 = Valor da Referencia                                ³±±
±±³          ³ ExpL3 = .T./.F.- Executa o Refresh do folder               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Campos Totalizadores do MATA103                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103VFold(cReferencia,xValor,lRefre)
Local aArea    := GetArea()
Local lRetorno  := .T.

DEFAULT lRefre := .T.
If MaFisFound("NF") .And. !(MaFisRet(,cReferencia)==xValor)
	MaFisAlt(cReferencia,xValor)
	MaFisToCols(aHeader,aCols,,"MT100")
	If lRefre
		Eval(bRefresh)
		Eval(bGDRefresh)
	EndIf
EndIf
RestArea(aArea)
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103AtuQuali³ Rev.  ³Fernando Joly Siquini³Data  ³12.04.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inclui/Exclui  produtos  no  CQ  (Materiais  ou  Microsiga) ³±±
±±³          ³Obs.: Para  a  Inclusao  deve-se utilizar antes as funcoes: ³±±
±±³          ³      1.A103CHKQUALI:  Verifica   se  o  Produto  deve  ser ³±±
±±³          ³        enviado ao CQ (Retorna .T. ou .F.)                  ³±±
±±³          ³      2.A103PREQUALI: Prepara o  sistema para a inclusao do ³±±
±±³          ³        Produto   no   CQ  (DEVE  ser  utilizada  antes  da ³±±
±±³          ³        A103ATUSB2)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103AtuQuali(EC1,EC2,EC3,EC4,EC5,EC6,EC7,EL1,EN2,EA1)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = 01.C¢digo                                          ³±±
±±³          ³ ExpC2 = 02.Numero do Documento                             ³±±
±±³          ³ ExpC3 = 03.S‚rie do Documento                              ³±±
±±³          ³ ExpC4 = 04.Cliente/Fornecedor                              ³±±
±±³          ³ ExpC5 = 05.Loja                                            ³±±
±±³          ³ ExpC6 = 06.Item da NF                                      ³±±
±±³          ³ ExpC7 = 07.Tipo de NF                                      ³±±
±±³          ³ ExpL1 = 09.Envia o Produto p/CQ? (.T.=Sim ou .F.=Nao)      ³±±
±±³          ³ ExpN2 = 10.Tipo de Movimentacao (1=Inclus„o/2=Estorno)     ³±±
±±³          ³ ExpA1 = 11.Array com os Recnos do SF1 ref. as NF utilizadas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LxA103AtuQuali(cCod, cDoc, cSerie, cCliFor, cLoja, cItem, cTipoNF, lEnviaCQ, nOpc, aRecSF1Ori)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Variaveis Locais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaAnt   := GetArea()
Local aAreaSB1   := SB1->(GetArea())
Local aAreaSC7   := SC7->(GetArea())
Local aAreaSD1   := SD1->(GetArea())
Local aAreaSD5   := SD5->(GetArea())
Local aMov       := {}
Local aEnvCele   := {}
Local aRecCele   := {}
Local cSeekSD7   := ''
Local lRet       := .T.
Local nAtraso    := 0
Local nRecSD7    := 0
Local aRetQIE 	 := {"",.F.,""}
Local lRemito    := .F.
Local cSeekSD5
Local nQtd       := 0
Local lAtuSD7	 := .T.
Local aAreaSCM   := {}
Local cLotCtlQie := ''
Local cNumLotQie := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUSB_V") .And. SIGACUSB_V() >= 20070507)
    Final("Atualizar SIGACUSB.PRX !!!")
EndIf

If cPaisLoc <> "BRA" .and. Alias() == "SCM"
	aAreaSCM     := SCM->(GetArea())
	lRemito := .T.
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa Variaveis passadas como Parƒmetro               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRemito
	cCod       := IIf(cCod==Nil,SD1->D1_COD,cCod)
	cDoc       := IIf(cDoc==Nil,SD1->D1_DOC,cDoc)
	cSerie     := IIf(cSerie==Nil,SD1->D1_SERIE,cSerie)
	cCliFor    := IIf(cCliFor==Nil,SD1->D1_FORNECE,cCliFor)
	cLoja      := IIf(cLoja==Nil,SD1->D1_LOJA,cLoja)
	cItem      := IIf(cItem==Nil,SD1->D1_ITEM,cItem)
Else
	cCod       := If(cCod==Nil,SCM->CM_PRODUTO,cCod)
	cDoc       := If(cDoc==Nil,SCM->CM_REMITO,cDoc)
	cSerie     := If(cSerie==Nil,SCM->CM_SERIE,cSerie)
	cCliFor    := If(cCliFor==Nil,SCM->CM_FORNECE,cCliFor)
	cLoja      := If(cLoja==Nil,SCM->CM_LOJA,cLoja)
	cItem      := If(cItem==Nil,SCM->CM_ITEM,cItem)
EndIf

cTipoNF    := IIf(cTipoNF==Nil,IIf(Type('cTipo')=='C',cTipo,''),cTipoNF)
lEnviaCQ   := IIf(lEnviaCQ==Nil,.F.,lEnviaCQ)
nOpc       := IIf(nOpc==Nil,0,nOpc)
aRecSF1Ori := IIf(aRecSF1Ori==Nil,{},aClone(aRecSF1Ori))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SB1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SB1')
dbSetorder(1)
If !MsSeek(xFilial('SB1')+cCod, .F.)
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SD1 / SCM   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRemito
	dbSelectArea('SD1')
	dbSetOrder(1)
	If lRet .And. !MsSeek(xFilial('SD1')+cDoc+cSerie+cCliFor+cLoja+cCod+cItem, .F.)
		lRet := .F.
	EndIf
Else
	dbSelectArea('SCM')
	dbSetOrder(4)
	If lRet .And. !MsSeek(xFilial('SCM')+cDoc+cItem+cCliFor+cLoja, .F.)
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Tipo da NF  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. Empty(cTipoNF)
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a A103ChkQuali autorizou o envio p/o CQ          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nOpc == 1
	lRet := lEnviaCQ
EndIf

If nOpc == 1 .And. lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a INCLUSAO no CQ                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa a Distribuicao Automatica do Produto   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRemito
		If Localiza(SD1->D1_COD) .And. !Empty(SuperGetMV('MV_DISTAUT'))
			A100Distri(SD1->D1_COD, SD1->D1_LOCAL, SD1->D1_NUMSEQ, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, Nil, Nil, SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_NUMLOTE)
		EndIf
		nQtd := SD1->D1_QUANT
	Else
		If Localiza(SCM->CM_PRODUTO) .And. !Empty(SuperGetMV('MV_DISTAUT'))
			A100Distri(SCM->CM_PRODUTO, SCM->CM_LOCAL, SCM->CM_NUMSEQ, SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA, Nil, Nil, SCM->CM_QUANT,SCM->CM_LOTECTL,SCM->CM_NUMLOTE)
		EndIf
		nQtd := SCM->CM_QUANT
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclui o Tipo 0 (ZERO) ref. a Saldo Original no SD7          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!(cTipoNF $'CIP') .And. cPaisLoc == "BRA") .Or.;
			(cTipoNF $ "NBCD" .And. nQtd > 0 .And. cPaisLoc # "BRA")
		If If(!lRemito,fGeraCQ0('SD1', SD1->D1_COD, 'CP'),fGeraCQ0('SCM', SCM->CM_PRODUTO, 'CP'))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Numero do CQ no Item da NF / Remito                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lRemito
				If !(SD1->D1_NUMCQ==SD7->D7_NUMERO)
					RecLock('SD1',.F.)
					Replace D1_NUMCQ With SD7->D7_NUMERO
					MsUnlock()
				EndIf
			Else
				If !(SCM->CM_NUMCQ==SD7->D7_NUMERO)
					Reclock('SCM',.F.)
					Replace CM_NUMCQ With SD7->D7_NUMERO
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a Integracao com o SigaQIE							 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If RetFldProd(SB1->B1_COD,"B1_TIPOCQ") == 'Q'

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona o Registro do SD5, para envio do LOTECTL+NUMLOTE a ³
				//³ qAtuMatQie().												 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cLotCtlQie := ''
				cNumLotQie := ''

				If Rastro(SB1->B1_COD,"L") .Or. Rastro(SB1->B1_COD,"S")
					aAreaSD5 := SD5->(GetArea())
					SD5->(dbSetOrder(3))
					If !lRemito
						cSeekSD5:=xFilial('SD5')+SD1->D1_NUMSEQ+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL
					Else
						cSeekSD5:=xFilial('SD5')+SCM->CM_NUMSEQ+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL
					EndIf
					If SD5->(MsSeek(cSeekSD5, .F.))
						cLotCtlQie := SD5->D5_LOTECTL
						cNumLotQie := SD5->D5_NUMLOTE
					EndIf
					SD5->(dbSetOrder(aAreaSD5[2]))
					SD5->(MsGoto(aAreaSD5[3]))

                EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa O Pedido de Compras para calcular os dias de atraso ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SC7->(dbSetOrder(1))
				If !lRemito
					cSeekSC7 := xFilial('SC7')+SD1->D1_PEDIDO+SD1->D1_ITEMPC
				Else
					cSeekSC7 := xFilial('SC7')+SCM->CM_PEDIDO+SCM->CM_ITEMPED
				EndIf
				If SC7->(MsSeek(cSeekSC7, .F.))
					nAtraso := (IIf(!lRemito,SD1->D1_DTDIGIT,SCM->CM_EMISSAO)-SC7->C7_DATPRF)
				Else
					nAtraso :=  0
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os dados referentes ao Inspecao de Entradas (SIGAQIE)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lRemito
					aEnvCele := {SD1->D1_DOC,; //Numero da Nota Fiscal
						SD1->D1_SERIE,;   		//Serie da Nota Fiscal
						SD1->D1_TIPO,;    		//Tipo da Nota Fiscal
						SD1->D1_EMISSAO,; 		//Data de Emissao da Nota Fiscal
						SD1->D1_DTDIGIT,; 		//Data de Entrada da Nota Fiscal
						"NF",; 	  				//Tipo de Documento
						SD1->D1_ITEM,; 		    //Item da Nota Fiscal
						" ",; 					//Numero do Remito (Localizacoes)
						SD1->D1_PEDIDO,; 		//Numero do Pedido de Compra
						SD1->D1_ITEMPC,; 		//Item do Pedido de Compra
						SD1->D1_FORNECE,; 		//Codigo Fornecedor/Cliente
						SD1->D1_LOJA,; 		    //Loja Fornecedor/Cliente
						SD1->D1_LOTEFOR,; 		//Numero do Lote do Fornecedor
						Space(6),; 			    //Codigo do Solicitante
						SD1->D1_COD,; 			//Codigo do Produto
						SD1->D1_LOCAL,; 		//Local Origem
						cLotCtlQie,;			//Numero do Lote
						cNumLotQie,; 			//Sequencia do Sub-Lote
						SD1->D1_NUMSEQ,; 		//Numero Sequencial
						SD7->D7_NUMERO,; 		//Numero do CQ
						SD1->D1_QUANT,; 		//Quantidade
						SD1->D1_TOTAL,; 		//Preco
						nAtraso,;		 		//Dias de atraso
						SD1->D1_TES,;			//TES
						AllTrim(FunName()),; 	//Origem
						" ",; 					//Origem TXT
						0}                      //Quantidade do Lote Original
				Else
					aEnvCele := {SCM->CM_REMITO,; //Numero da Nota Fiscal
						SCM->CM_SERIE,;   		   //Serie da Nota Fiscal
						AllTrim(SCM->CM_TIPO),;   //Tipo da Nota Fiscal
						SCM->CM_EMISSAO,; 		   //Data de Emissao da Nota Fiscal
						SCM->CM_EMISSAO,; 		   //Data de Entrada da Nota Fiscal
						"NF",; 	  				   //Tipo de Documento
						SCM->CM_ITEM,; 		       //Item da Nota Fiscal
						SCM->CM_REMITO,; 		   //Numero do Remito (Localizacoes)
						SCM->CM_PEDIDO,; 		   //Numero do Pedido de Compra
						SCM->CM_ITEMPED,; 		   //Item do Pedido de Compra
						SCM->CM_FORNECE,; 		   //Codigo Fornecedor/Cliente
						SCM->CM_LOJA,; 		       //Loja Fornecedor/Cliente
						SCM->CM_LOTEFOR,; 		   //Numero do Lote do Fornecedor
						Space(6),; 			       //Codigo do Solicitante
						SCM->CM_PRODUTO,; 		   //Codigo do Produto
						SCM->CM_LOCAL,; 		   //Local Origem
						cLotCtlQie,;		 	   //Numero do Lote
						cNumLotQie,; 		 	   //Sequencia do Sub-Lote
						SCM->CM_NUMSEQ,; 		   //Numero Sequencial
						SD7->D7_NUMERO,; 		   //Numero do CQ
						SCM->CM_QUANT,; 		   //Quantidade
						SCM->CM_TOTAL,; 		   //Preco
						nAtraso,;		 		   //Dias de atraso
						SCM->CM_TES,;			   //TES
						AllTrim(FunName()),; 	   //Origem
						" ",; 					   //Origem TXT
						0}                         //Quantidade do Lote Original
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Realiza a integracao Materiais x Inspecao de Entradas		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRetQIE := qAtuMatQie(aEnvCele,1)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Liberação Automatica (FREE-PASS) - Parametrizada no SigaQIE  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aRetQIE[1] == 'C' .Or. aRetQie[1] == 'L'

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Realiza Automaticamente a Libera‡„o da movimenta‡Æo no SD7   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aMov := {}
					aAdd(aMov, {})
					aAdd(aMov[Len(aMov)], 1)              	//-- Tipo da Movimentação (1=Lobera/2=Rejeita)
					aAdd(aMov[Len(aMov)], SD7->D7_SALDO)     //-- Quantidade a ser Movimentada
					aAdd(aMov[Len(aMov)], SD7->D7_LOCDEST)   //-- Local de Destino da Movimentação
					aAdd(aMov[Len(aMov)], SD7->D7_DATA)      //-- Data da Movimentação
					aAdd(aMov[Len(aMov)], '')                 //-- X=Estornado
					aAdd(aMov[Len(aMov)], '')                 //-- Motivo da Rejeição
					aAdd(aMov[Len(aMov)], aRetQIE[2])        //-- Observação
					aAdd(aMov[Len(aMov)], SD7->D7_QTSEGUM)   //-- Quantidade na 2a Unidade de Medida

					fGravaCQ(SD7->D7_PRODUTO, SD7->D7_NUMERO, .F., aMov, IIF(!lRemito,PegaCMD1(),PegaCMCM()))

				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Execblock QIEA210T apos gravacao da movim. do CQ Celerina    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock('QIEA210T')
					ExecBlock('QIEA210T', .F., .F., {'EST'})
				EndIf

			EndIf
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui o Tipo 8 (Oito) ref. a Despesas Agregadas no SD7      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA" .or. !lRemito
			If fGeraCQ8(SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_COD, SD1->D1_ITEM, 'CP', SD1->D1_LOCAL, aRecSF1Ori)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava o Numero do CQ no Item da NF                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(SD1->D1_NUMCQ==SD7->D7_NUMERO)
					RecLock('SD1',.F.)
					Replace D1_NUMCQ With SD7->D7_NUMERO
					MsUnlock()
				EndIf
			EndIf
		ElseIf lRemito
			If fGeraCQ8(SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA, SCM->CM_PRODUTO, SCM->CM_ITEM, 'CP', SCM->CM_LOCAL, aRecSF1Ori)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava o Numero do CQ no Item da NF                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(SCM->CM_NUMCQ==SD7->D7_NUMERO)
					RecLock('SCM',.F.)
					Replace CM_NUMCQ With SD7->D7_NUMERO
					MsUnlock()
				EndIf
			EndIf
		EndIf
	EndIf
	If cPaisLoc == "BRA"
		Pergunte('MTA103',.F.)
	EndIf
ElseIf lRet .And. nOpc == 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o ESTORNO do CQ                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SD7')
	dbSetOrder(1)
	If !lRemito
		cSeekSD7 := xFilial('SD7')+SD1->D1_NUMCQ+SD1->D1_COD+SD1->D1_LOCAL
	Else
		cSeekSD7 := xFilial('SD7')+SCM->CM_NUMCQ+SCM->CM_PRODUTO+SCM->CM_LOCAL
	EndIf
	If MsSeek(cSeekSD7, .F.)
		nRecSD7 := Recno()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Testa a possibilidade de uma NF tipo "C" com quantidade      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cTipoNF == "C" .and. cPaisLoc == "BRA") .Or. (cTipoNF $ "DC" .and. cPaisLoc # "BRA")
			If cPaisLoc == "BRA"
				lAtuSD7 := .F.
			Else
				If !lRemito
					If SD1->D1_QUANT <= 0
						lAtuSD7 := .F.
					EndIf
				Else
					If SCM->CM_QUANT <= 0
						lAtuSD7 := .F.
					EndIf
				Endif
			Endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui o Tipo 9 (Nove) ref. a ESTORNO de Desp. Agreg. no SD7 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRemito
			fEstoCQ8(SD1->D1_NUMCQ, SD1->D1_COD, SD1->D1_LOCAL, If(!lAtuSD7,{SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA},Nil))
		Else
			fEstoCQ8(SCM->CM_NUMCQ, SCM->CM_PRODUTO, SCM->CM_LOCAL, If(!lAtuSD7,{SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA},Nil))
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta TODAS as Movimenta‡”es Referentes de CQ no SD7        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If (!(cTipoNF=='C') .and. cPaisLoc == "BRA") .Or. (cPaisLoc <> "BRA" .and. lAtuSD7)
			dbSelectArea('SD7')
			dbSetOrder(1)
			MsGoto(nRecSD7)
			While !Eof() .And. cSeekSD7 == D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclus„o do CQ no SigaQIE                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If D7_TIPO==0 .And. D7_ORIGLAN=='CP' .And. RetFldProd(SB1->B1_COD,"B1_TIPOCQ")=='Q'
					SC7->(dbSetOrder(1))
					If SC7->(MsSeek(xFilial('SC7')+If(!lRemito,SD1->D1_PEDIDO+SD1->D1_ITEMPC,SCM->CM_PEDIDO+SCM->CM_ITEMPED), .F.))
						nAtraso := (If(!lRemito,SD1->D1_DTDIGIT,SCM->CM_EMISSAO)-SC7->C7_DATPRF)
					EndIf

					If RetFldProd(SB1->B1_COD,"B1_TIPOCQ") == 'Q'
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Posiciona o registro no SD5 para que o LOTECTL+NUMLOTE seja en³
						//³viado para qAtuMatQie()										 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cLotCtlQie := ''
						cNumLotQie := ''

						If Rastro(SB1->B1_COD,"L") .Or. Rastro(SB1->B1_COD,"S")
							aAreaSD5 := SD5->(GetArea())
							If !lRemito
								cSeekSD5 := xFilial('SD5')+SD1->D1_NUMSEQ+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL
							Else
								cSeekSD5 := xFilial('SD5')+SCM->CM_NUMSEQ+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL
							EndIf
							SD5->(dbSetOrder(3))
							If SD5->(MsSeek(cSeekSD5, .F.))
								cLotCtlQie := SD5->D5_LOTECTL
								cNumLotQie := SD5->D5_NUMLOTE
							EndIf
							//Retorna a posicao do SD5
							SD5->(dbSetOrder(aAreaSD5[2]))
							SD5->(MsGoto(aAreaSD5[3]))

						EndIf

						If !lRemito
							aEnvCele := {SD1->D1_DOC,;  	 	  //Numero da Nota Fiscal
								SD1->D1_SERIE,;   				  //Serie da Nota Fiscal
								SD1->D1_TIPO,;    				  //Tipo da Nota Fiscal
								SD1->D1_EMISSAO,; 				  //Data de Emissao da Nota Fiscal
								SD1->D1_DTDIGIT,; 				  //Data de Entrada da Nota Fiscal
								"NF",; 	  						  //Tipo de Documento
								SD1->D1_ITEM,; 				  	  //Item da Nota Fiscal
								SD1->D1_REMITO,; 				  //Numero do Remito (Localizacoes)
								SD1->D1_PEDIDO,; 				  //Numero do Pedido de Compra
								SD1->D1_ITEMPC,; 				  //Item do Pedido de Compra
								SD1->D1_FORNECE,; 				  //Codigo Fornecedor/Cliente
								SD1->D1_LOJA,; 				  	  //Loja Fornecedor/Cliente
								SD1->D1_LOTEFOR,; 				  //Numero do Lote do Fornecedor
								Space(6),; 					  	  //Codigo do Solicitante
								SD1->D1_COD,; 					  //Codigo do Produto
								SD1->D1_LOCAL,; 				  //Local Origem
								cLotCtlQie,;				  	  //Numero do Lote
								cNumLotQie,; 				  	  //Sequencia do Sub-Lote
								SD1->D1_NUMSEQ,; 				  //Numero Sequencial
								SD7->D7_NUMERO,; 				  //Numero do CQ
								SD1->D1_QUANT,; 				  //Quantidade
								SD1->D1_TOTAL,; 				  //Preco
								nAtraso,;					      //Dias de atraso
								SD1->D1_TES,;     			      //TES
								AllTrim(FunName()),; 		      //Origem
								" ",; 							  //Origem TXT
								0}                                //Quantidade do Lote Original

						Else
							aEnvCele := {SCM->CM_REMITO,;  	  //Numero da Nota Fiscal
								SCM->CM_SERIE,;   			  //Serie da Nota Fiscal
								AllTrim(SCM->CM_TIPO),; 	  //Tipo da Nota Fiscal
								SCM->CM_EMISSAO,; 			  //Data de Emissao da Nota Fiscal
								SCM->CM_EMISSAO,; 			  //Data de Entrada da Nota Fiscal
								"NF",; 	  					  //Tipo de Documento
								SCM->CM_ITEM,; 				  //Item da Nota Fiscal
								SCM->CM_REMITO,; 			  //Numero do Remito (Localizacoes)
								SCM->CM_PEDIDO,; 			  //Numero do Pedido de Compra
								SCM->CM_ITEMPED,; 			  //Item do Pedido de Compra
								SCM->CM_FORNECE,; 			  //Codigo Fornecedor/Cliente
								SCM->CM_LOJA,; 				  //Loja Fornecedor/Cliente
								SCM->CM_LOTEFOR,; 			  //Numero do Lote do Fornecedor
								Space(6),; 					  //Codigo do Solicitante
								SCM->CM_PRODUTO,;			  //Codigo do Produto
								SCM->CM_LOCAL,; 			  //Local Origem
								cNumLotQie,;				  //Numero do Lote
								cNumLotQie,; 				  //Sequencia do Sub-Lote
								SCM->CM_NUMSEQ,; 			  //Numero Sequencial
								SD7->D7_NUMERO,; 			  //Numero do CQ
								SCM->CM_QUANT,; 			  //Quantidade
								SCM->CM_TOTAL,; 			  //Preco
								nAtraso,;					  //Dias de atraso
								SCM->CM_TES,;     			  //TES
								AllTrim(FunName()),;		  //Origem
								" ",;				 		  //Origem TXT
								0}                            //Quantidade do Lote Original

						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Realiza a exclusao do material enviado para Inspecao		 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aRecCele := qAtuMatQie(aEnvCele,2)

					EndIf

				EndIf
				RecLock('SD7', .F.)
				dbDelete()
				MsUnlock()
				dbSkip()
			EndDo
		EndIf
	Else
		lRet := .F.
	EndIf
Else
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Integridade da Area de Trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF cPaisloc<>"BRA" .and. lRemito
	RestArea(aAreaSCM)
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSC7)
RestArea(aAreaSB1)
RestArea(aAreaAnt)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103GerRE5³ Rev.  ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera Req. RE5 vinculada a NF Entrada ( Apr. OP )            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103GerRE5()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103,A103Grava()                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103GerRE5(lEnviaCQ)
Local aAreaSBE := {}
Local aArea	:= GetArea()
Local nQuant
Local lLocaliza:= Localiza(SD1->D1_COD)
Local cLocaliz := ""

If SF4->F4_ESTOQUE == "S" .And. !Empty(SD1->D1_OP) .And. !lEnviaCQ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera distribuicao automatica             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLocaliza
		aAreaSBE := SBE->(GetArea())
		SBE->(dbSetOrder(1))
		If SBE->(MsSeek(xFilial("SBE")+SD1->D1_LOCAL))
			cLocaliz := SBE->BE_LOCALIZ
		EndIf
		SBE->(RestArea(aAreaSBE))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa a Distribuicao Automatica do Produto                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A100Distri(SD1->D1_COD,SD1->D1_LOCAL,SD1->D1_NUMSEQ,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,cLocaliz,Nil,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_NUMLOTE)
	EndIf
	dbSelectArea("SD3")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera requisicao automatica               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SD3",.T.)
	SD3->D3_FILIAL	:= xFilial("SD3")
	SD3->D3_COD		:= SD1->D1_COD
	SD3->D3_QUANT	:= SD1->D1_QUANT
	SD3->D3_TM		:= "999"
	SD3->D3_OP		:= SD1->D1_OP
	SD3->D3_LOCAL	:= SD1->D1_LOCAL
	SD3->D3_DOC		:= SD1->D1_DOC
	SD3->D3_EMISSAO	:= SD1->D1_DTDIGIT
	SD3->D3_NUMSEQ	:= SD1->D1_NUMSEQ
	SD3->D3_UM		:= SD1->D1_UM
	SD3->D3_GRUPO	:= SD1->D1_GRUPO
	SD3->D3_TIPO	:= SD1->D1_TP
	SD3->D3_SEGUM	:= SD1->D1_SEGUM
	SD3->D3_CONTA	:= SD1->D1_CONTA
	SD3->D3_CF		:= "RE5"
	SD3->D3_QTSEGUM	:= SD1->D1_QTSEGUM
	SD3->D3_USUARIO	:= SubStr(cUsuario,7,15)
	SD3->D3_CUSTO1	:= SD1->D1_CUSTO
	SD3->D3_CUSTO2	:= SD1->D1_CUSTO2
	SD3->D3_CUSTO3	:= SD1->D1_CUSTO3
	SD3->D3_CUSTO4	:= SD1->D1_CUSTO4
	SD3->D3_CUSTO5	:= SD1->D1_CUSTO5
	SD3->D3_NUMLOTE	:= SD1->D1_NUMLOTE
	SD3->D3_LOTECTL	:= SD1->D1_LOTECTL
	SD3->D3_DTVALID	:= SD1->D1_DTVALID
	SD3->D3_LOCALIZ := cLocaliz
	SC2->(dbSetOrder(1))
	If SC2->(MsSeek(xFilial("SC2")+SD1->D1_OP))
		SD3->D3_CC			:= SC2->C2_CC
		SD3->D3_ITEMCTA	:= SC2->C2_ITEMCTA
		SD3->D3_CLVL		:= SC2->C2_CLVL
	EndIf

	dbSelectArea("SD4")
	dbSetOrder(1)
	If dbSeek(xFilial("SD4")+SD1->D1_COD+SD1->D1_OP)
		nQuant := IIf(SD4->D4_QUANT < SD1->D1_QUANT,SD4->D4_QUANT,SD1->D1_QUANT)
		RecLock("SD4",.f.)
		SD4->D4_QUANT	:= SD4->D4_QUANT - nQuant
		SD4->D4_QTSEGUM	:= SD4->D4_QTSEGUM + ConvUM(SD4->D4_COD, nQuant, 0, 2)
		dbSelectArea("SB2")
		dbSetOrder(1)
		If MsSeek(xFilial("SB2")+SD4->D4_COD+SD4->D4_LOCAL)
			RecLock("SB2",.F.)
			nQuant := IIf(nQuant==NIL,SD1->D1_QUANT,nQuant)
			Replace B2_QEMP  With B2_QEMP - nQuant
			Replace B2_QEMP2 With B2_QEMP2 - ConvUM(SB2->B2_COD, nQuant, 0, 2)
		EndIf
	EndIf
	B2AtuComD3({SD3->D3_CUSTO1,SD3->D3_CUSTO2,SD3->D3_CUSTO3,SD3->D3_CUSTO4,SD3->D3_CUSTO5})
	C2AtuComD3({SD3->D3_CUSTO1,SD3->D3_CUSTO2,SD3->D3_CUSTO3,SD3->D3_CUSTO4,SD3->D3_CUSTO5})
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103ChkQuali³ Rev.  ³Fernando Joly Siquini³Data  ³08.06.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o Produto em questao sera enviado ao CQ         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103ChkQuali(EC1,EC2,EC3,EC4,EC5,EC6,EC7,EL1)			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = 01.C¢digo                                          ³±±
±±³          ³ ExpC2 = 02.Numero do Documento                             ³±±
±±³          ³ ExpC3 = 03.S‚rie do Documento                              ³±±
±±³          ³ ExpC4 = 04.Cliente/Fornecedor                              ³±±
±±³          ³ ExpC5 = 05.Loja                                            ³±±
±±³          ³ ExpC6 = 06.Item da NF                                      ³±±
±±³          ³ ExpC7 = 07.Tipo de NF                                      ³±±
±±³          ³ ExpL1 = 09.Envia ao CQ? (a ser inicializado)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LxA103ChkQuali(cCod, cDoc, cSerie, cCliFor, cLoja, cItem, cTipoNF, lEnviaCQ)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Variaveis Locais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaAnt   := GetArea()
Local aAreaSA5   := SA5->(GetArea())
Local aAreaSB1   := SB1->(GetArea())
Local aAreaSC7   := SC7->(GetArea())
Local aAreaSD1   := SD1->(GetArea())
Local cLocCQ     := SuperGetMV('MV_CQ')
Local lRet       := .T.
Local lRemito    := .F.
Local nQtd       := 0
Local aAreaSCM   := {}
Local cPe76		 := LocxPE(76)
Local lPeRet	 := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUSB_V") .And. SIGACUSB_V() >= 20070507)
    Final("Atualizar SIGACUSB.PRX !!!")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Utiliza o Alias para saber se trata-se de Remito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc != "BRA"
	aAreaSCM   := SCM->(GetArea())
	lRemito := (Alias()=="SCM")
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa Variaveis passadas como Parƒmetro               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRemito
	cCod     := IIf(cCod==Nil,SD1->D1_COD,cCod)
	cDoc     := IIf(cDoc==Nil,SD1->D1_DOC,cDoc)
	cSerie   := IIf(cSerie==Nil,SD1->D1_SERIE,cSerie)
	cCliFor  := IIf(cCliFor==Nil,SD1->D1_FORNECE,cCliFor)
	cLoja    := IIf(cLoja==Nil,SD1->D1_LOJA,cLoja)
	cItem    := IIf(cItem==Nil,SD1->D1_ITEM,cItem)
Else
	cCod     := If(cCod==Nil    ,SCM->CM_PRODUTO,cCod)
	cDoc     := If(cDoc==Nil    ,SCM->CM_REMITO,cDoc)
	cSerie   := If(cSerie==Nil  ,SCM->CM_SERIE,cSerie)
	cCliFor  := If(cCliFor==Nil ,SCM->CM_FORNECE,cCliFor)
	cLoja    := If(cLoja==Nil   ,SCM->CM_LOJA,cLoja)
	cItem    := If(cItem==Nil   ,SCM->CM_ITEM,cItem)
EndIf
cTipoNF  := IIf(cTipoNF==Nil,IIf(Type('cTipo')=='C',cTipo,''),cTipoNF)
lEnviaCQ := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SB1                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SB1')
dbSetorder(1)
If !MsSeek(xFilial('SB1')+cCod, .F.)
	lRet := .F.
EndIf

If !lRemito
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SD1                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SD1')
	dbSetOrder(1)
	If lRet .And. !MsSeek(xFilial('SD1')+cDoc+cSerie+cCliFor+cLoja+cCod+cItem, .F.)
		lRet := .F.
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona SCM                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SCM')
	dbSetOrder(4)
	If lRet .And. !MsSeek(xFilial('SCM')+cDoc+cItem+cCliFor+cLoja, .F.)
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Tipo da NF                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. Empty(cTipoNF)
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o TES movimenta estoque 						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF4")
dbSetOrder(1)
MsSeek(xFilial("SF4")+IIf(lRemito,SCM->CM_TES,SD1->D1_TES))
If SF4->F4_ESTOQUE # "S"
	lRet := .F.
EndIf
If lRet

	If !lRemito
		nQtd:=SD1->D1_QUANT
	Else
		nQtd:=SCM->CM_QUANT
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Produto em quest„o deve ser enviado ao CQ      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cPaisLoc == "BRA" .and. cTipoNF == 'C') .Or.;
			(cPaisloc <> "BRA" .and. cTipoNF $"DC" .and. nQtd <= 0) //-- NF de Complementos de Preco
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Condi‡”es de Envio ao CQ para Notas de Complemento:          ³
		//³ *Itens  de  NF's  de  Complemento  de  Frete  ou  Despesa de ³
		//³  Importa‡„o serão enviados ao  CQ  se  o  campo  D1_Local j  ³
		//³  estiver preechido com um Local igual ao do MV_CQ.           ³
		//³ *Itens de NF's de Complemento de Pre‡o  ser„o enviadas ao CQ ³
		//³  se o  D1_Local  do Item da NF Original pesquisada for igual ³
		//³  ao do MV_CQ.                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRemito
			If SD1->D1_ORIGLAN $'FRúDP' .And. SD1->D1_Local == cLocCQ
				lEnviaCQ := .T.
			ElseIf !Empty(SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_ITEMORI)
				If SD1->(MsSeek(xFilial('SD1')+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD+SD1->D1_ITEMORI, .F.)) .And. SD1->D1_LOCAL==cLocCQ
					lEnviaCQ := .T.
				EndIf
			EndIf
		Else
			If !Empty(SCM->CM_REMORI+SCM->ITEMORI)
				SCM->(dbSetOrder(8))
				If SCM->(MsSeek(xFilial("SCM")+SCM->CM_REMORI+SCM->CM_ITEMORI+SCM->CM_FORNECE+SCM->CM_LOJA, .F.)) .And. SCM->CM_LOCAL==cLocCQ
					lEnviaCQ := .T.
				EndIf
			EndIf
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Condi‡”es de Envio ao CQ para os demais Tipos de Notas:      ³
		//³ *Itens de  NF's Normais e de Devolução  com o  D1_Local      ³
		//³  preenchido  com um Local igual ao do MV_CQ (o usuario esta  ³
		//³  forcando o envio).                                          ³
		//³ *Produtos com Controle de CQ (B1_CQ)MICROSIGA ser„o enviados ³
		//³  ao CQ se:                                                   ³
		//³  1.A Nota  da  Amarra‡„o  ProdutoXFornecedor  (A5_NOTA)  for ³
		//³    inferior a Nota Minima do Produto (B1_NOTAMON);           ³
		//³  2.A NF atual  for  escolhida  pelo  crit‚rio  de  SKIP-LOTE ³
		//³    parametrizado na amarra‡„o ProdutoXFornecedor.            ³
		//³ *Produtos com Controle de CQ (B1_CQ) QUALITY  ser„o enviados ³
		//³  ao CQ se a fun‡„o QAIMPENT retornar "I"(Inspecionar) ou "C" ³
		//³  (Certificar).                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipoNF $ 'N*D' .And. IIf(!lRemito,SD1->D1_LOCAL == cLocCQ,SCM->CM_LOCAL == cLocCQ)
			lEnviaCQ := .T.
		ElseIf RetFldProd(SB1->B1_COD,"B1_TIPOCQ") $' úM' //-- Controle de CQ somente pelos m¢dulos de Materiais
			dbSelectArea('SA5')
			dbSetOrder(1)
			If MsSeek(xFilial('SA5')+cCliFor+cLoja+cCod, .F.) .And. (QtdComp(A5_NOTA)<QtdComp(SB1->B1_NOTAMIN).Or.QtdComp(A5_SKIPLOT)>QtdComp(0))
				If (!Empty(A5_SKIPLOT) .And. QtdComp(Mod(A5_ENTREGA,A5_SKIPLOT))==QtdComp(0)) .Or. QtdComp(A5_NOTA)<QtdComp(SB1->B1_NOTAMIN)
					lEnviaCQ := .T.
				EndIf
				If QtdComp(A5_SKIPLOT) > QtdComp(0) //-- Se parametrizado, Incrementa o SKIP-LOTE
					RecLock('SA5',.F.)
					Replace A5_ENTREGA With (A5_ENTREGA+1)
					MsUnlock()
				EndIf
			EndIf
		ElseIf RetFldProd(SB1->B1_COD,"B1_TIPOCQ") == 'Q' .And. !(cTipoNf $ 'IP') //-- Controle de CQ simuntƒneo por Materiais/SIGAQIE

			lEnviaCQ := .T.

		ElseIf RetFldProd(SB1->B1_COD,"B1_TIPOCQ") == 'Q' .And. cTipoNf $ 'IP'
			lEnviaCQ := .T.
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada p/ validar se o produto deve ir para o CQ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cPe76)
	lPeRet := ExecBlock(cPE76,.F.,.F.,{lEnviaCQ,cTipoNf})
	If ValType(lPeRet) <> "L"
		lPeRet := .F.
	EndIf
	lEnviaCQ := lPeRet
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Integridade da Area de Trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc<>"BRA" .and. lRemito
	RestArea(aAreaSCM)
EndIF

RestArea(aAreaSD1)
RestArea(aAreaSC7)
RestArea(aAreaSB1)
RestArea(aAreaSA5)
RestArea(aAreaAnt)

Return lEnviaCQ

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103PreQuali³ Rev.  ³Fernando Joly Siquini³Data  ³08.06.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Prepara os arquivos para o envio do produto ao CQ           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103PreQuali(EC1,EC2,EC3,EC4,EC5,EC6,EC7,EL1)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = 01.C¢digo                                          ³±±
±±³          ³ ExpC2 = 02.Numero do Documento                             ³±±
±±³          ³ ExpC3 = 03.S‚rie do Documento                              ³±±
±±³          ³ ExpC4 = 04.Cliente/Fornecedor                              ³±±
±±³          ³ ExpC5 = 05.Loja                                            ³±±
±±³          ³ ExpC6 = 06.Item da NF                                      ³±±
±±³          ³ ExpC7 = 07.TES                                             ³±±
±±³          ³ ExpL1 = 08.Envia ao CQ? (.T.=Sim ou .F.=Nao)               ³±±
±±³          ³ ExpC8 = 09.Almoxarifado do Item                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LxA103PreQuali(cCod, cDoc, cSerie, cCliFor, cLoja, cItem, cTES, lEnviaCQ, cLocal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Variaveis Locais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaAnt   := GetArea()
Local aAreaSB6   := SB6->(GetArea())
Local aAreaSD1   := SD1->(GetArea())
Local aAreaSF4   := SF4->(GetArea())
Local cLocCQ     := SuperGetMV('MV_CQ')
Local lRet       := .T.
Local lRemito    := .F.
Local aAreaSCM   := {}
Local lDelLoc    := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Utiliza o Alias para saber se trata-se de Remito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA" .and. Alias() == "SCM"
	aAreaSCM   := SCM->(GetArea())
	lRemito := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa Variaveis passadas como Parƒmetro               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRemito
	cCod     := IIf(cCod==Nil,SD1->D1_COD,cCod)
	cDoc     := IIf(cDoc==Nil,SD1->D1_DOC,cDoc)
	cSerie   := IIf(cSerie==Nil,SD1->D1_SERIE,cSerie)
	cCliFor  := IIf(cCliFor==Nil,SD1->D1_FORNECE,cCliFor)
	cLoja    := IIf(cLoja==Nil,SD1->D1_LOJA,cLoja)
	cItem    := IIf(cItem==Nil,SD1->D1_ITEM,cItem)
	cTES     := IIf(cTES==Nil,SD1->D1_TES,cTES)
Else
	cCod     := If(cCod==Nil    ,SCM->CM_PRODUTO,cCod)
	cDoc     := If(cDoc==Nil    ,SCM->CM_REMITO,cDoc)
	cSerie   := If(cSerie==Nil  ,SCM->CM_SERIE,cSerie)
	cCliFor  := If(cCliFor==Nil ,SCM->CM_FORNECE,cCliFor)
	cLoja    := If(cLoja==Nil   ,SCM->CM_LOJA,cLoja)
	cItem    := If(cItem==Nil   ,SCM->CM_ITEM,cItem)
	cTES     := If(cTES==Nil    ,SCM->CM_TES,cTES)
EndIf
lEnviaCQ := IIf(lEnviaCQ==Nil,.F.,lEnviaCQ)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SD1 / SCM                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRemito
	dbSelectArea('SD1')
	dbSetOrder(1)
	If lRet .And. !MsSeek(xFilial('SD1')+cDoc+cSerie+cCliFor+cLoja+cCod+cItem, .F.)
		lRet := .F.
	EndIf
Else
	dbSelectArea('SCM')
	dbSetOrder(1)
	If lRet .And. !MsSeek(xFilial('SCM')+cDoc+cItem+cCliFor+cLoja, .F.)
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SF4                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SF4')
dbSetOrder(1)
If lRet .And. (!MsSeek(xFilial('SF4')+cTES, .F.) .Or. !(F4_ESTOQUE=='S'))
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a A103ChkQuali autorizou o envio p/o CQ          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := lEnviaCQ
EndIf

If lRet
	cLocal := If(!lRemito,SD1->D1_LOCAL,SCM->CM_LOCAL)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Almoxarifado CQ no Item da NF (SD1)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRemito
		If !(SD1->D1_LOCAL==cLocCQ)
			
			SBE->(DbSetOrder(1)) // Indice 1 - BE_FILIAL+BE_LOCAL+BE_LOCALIZ
			If !(SBE->(DbSeek(xFilial('SBE')+cLocCQ+SD1->D1_LOCALIZ)))
				
				lDelLoc := .T. // Se o endereco nao pertencer ao armazem de qualidade, limpo o endereco informado pelo usuario no remito.
				
			EndIf
			
			RecLock('SD1', .F.)
				
				Replace D1_LOCAL With cLocCQ
				
				If lDelLoc
					
					Replace D1_LOCALIZ With CriaVar('D1_LOCALIZ', .F.)
					
				EndIf
				
			SD1->(MsUnlock())
			
		EndIf
	Else
		If !(SCM->CM_LOCAL==cLocCQ)
			RecLock('SCM', .F.)
			Replace CM_LOCAL With cLocCQ
			MsUnlock()
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava almoxarifado CQ no Contr. Poder de 3o (SB6)            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_PODER3 $'RúD'
		If !lRemito .And. !Empty(SD1->D1_IDENTB6)
			dbSelectArea('SB6')
			dbSetOrder(3)
			If MsSeek(xFilial('SB6')+SD1->D1_IDENTB6+SD1->D1_COD+SF4->F4_PODER3, .F.)
				If !(SB6->B6_LOCAL==cLocCQ)
					RecLock('SB6', .F.)
					Replace B6_Local With cLocCQ
					MsUnlock()
				EndIf
			EndIf
		ElseIf lRemito .and. !Empty(SCM->CM_IDENTB6)
			dbSelectArea('SB6')
			dbSetOrder(3)
			If MsSeek(xFilial('SB6')+SCM->CM_IDENTB6+SCM->CM_PRODUTO+SF4->F4_PODER3, .F.)
				If !(SB6->B6_LOCAL==cLocCQ)
					RecLock('SB6', .F.)
					Replace B6_LOCAL With cLocCQ
					MsUnlock()
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Integridade da Area de Trabalho                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA" .and. lRemito
	RestArea(aAreaSCM)
EndIf

RestArea(aAreaSF4)
RestArea(aAreaSD1)
RestArea(aAreaSB6)
RestArea(aAreaAnt)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103SD1AtuSDE³ Autor ³ Edson Maricate     ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a atualizacao do arquivo de Rateios por CC           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lxa103SD1AtuSDE(nOpc,aRatCC,aRecSDE,aHeaderSDE,aCustoEnt)

Local aArea		:= GetArea()
Local aTotCust	:= {}
Local lVer641	:= VerPadrao('641')	// Entrada de NF Devolucao/Beneficiamento ( Cliente ) - Itens do Rateio
Local lVer651	:= VerPadrao('651')	// Entrada de NF Normal ( Fornecedor ) - Itens do Rateio
Local lVer656	:= VerPadrao('656')	// Exclusao de NF ( Fornecedor ) - Itens do Rateio
Local nP		:= 0
Local nCusto	:= 0
Local nX       := 0
Local ny       := 0
Local nz		:= 0
Local nD		:= 0
Local nM       := 0
Local aTam		:= {}
Local cFilSDE := xFilial('SDE')

cLoteCom   := If(Type('cLoteCom') == 'U',"",cLoteCom)

If nOpc == 1
	aTotCust		:= aClone(aCustoEnt)
	Afill(aTotCust,0)
	If SD1->D1_RATEIO == '1'
		nx	:= aScan(aRatCC,{|x| x[1] == SD1->D1_ITEM})
		If nx > 0
			For nD := 1 to Len(aCustoEnt)
				cVar := Trim("DE_CUSTO" + Alltrim(str(nD)))
				If SDE->(FieldPos(cVar)) > 0
					AADD(aTam,(TamSX3(cVar)[2]))
				EndIF
			Next
			For nz := 1 to Len(aRatCC[nx][2])
				dbSelectArea('SDE')
				RecLock('SDE',.T.)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza os dados contidos na GetDados                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For ny := 1 to Len(aHeaderSDE)
					If aHeaderSDE[ny][10] # "V"
						cVar := Trim(aHeaderSDE[ny][2])
						SDE->(FieldPut(FieldPos(cVar),aRatCC[nx][2][nz][ny]))
					EndIf
				Next
				SDE->DE_FILIAL	:= cFilSDE
				SDE->DE_DOC		:= SD1->D1_DOC
				SDE->DE_SERIE	:= SD1->D1_SERIE
				SDE->DE_FORNECE	:= SD1->D1_FORNECE
				SDE->DE_LOJA	:= SD1->D1_LOJA
				SDE->DE_ITEMNF	:= aRatCC[nx][1]
				nP              := 0
				For nP:= 1 to Len(aCustoEnt)
					cVar   := Trim("DE_CUSTO" + Alltrim(str(nP)))
					If SDE->(FieldPos(cVar)) > 0
						If nZ <> Len(aRatCC[nx][2])
							nCusto := NoRound(aCustoEnt[nP] * (SDE->DE_PERC/100),aTam[nP])
							SDE->(FieldPut(FieldPos(cVar),nCusto))
							aTotCust[nP] += nCusto
						Else
							SDE->(FieldPut(FieldPos(cVar),aCustoEnt[nP]-aTotCust[nP]))
						EndIf
					EndIf
				Next

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava os campos Memos Virtuais da Tabela SDE       				  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Type("aMemoSDE") == "A"
					For nM := 1 to Len(aMemoSDE)
						nPosMemo := aScan(aHeaderSDE,{|x| AllTrim(x[2])== aMemoSDE[nM][2] })
						If nPosMemo <> 0 .And. !Empty(aRatCC[nx][2][nz][nPosMemo])
							MSMM(&(aMemoSDE[nM][1]),,,aRatCC[nx][2][nz][nPosMemo],1,,,"SDE",aMemoSDE[nM][1])
						EndIf
					Next nM
				EndIf

				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera Lancamento contabil 641- Devolucao / Beneficiamento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGeraLanc
					If cTipo $ 'BD' .And. lVer641
						nTotalLcto	+= DetProva(nHdlPrv,'641','MATA103',cLoteCom)
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gera Lancamento contabil 651- NF Entrada- Itens          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lVer651
							nTotalLcto	+= DetProva(nHdlPrv,'651','MATA103',cLoteCom)
						EndIf
					EndIf
				EndIf
			Next
		EndIf
	EndIf
Else
	For nX	:= 1 to Len(aRecSDE)
		dbSelectArea('SDE')
		MsGoto(aRecSDE[nx])
		If SDE->DE_ITEMNF == SD1->D1_ITEM
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera Lancamento contabil 656- Exclusao - Itens       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVer656.And.!Empty(SF1->F1_DTLANC)
				nTotalLcto += DetProva(nHdlPrv,'656','MATA103',cLoteCom)
			EndIf
			RecLock('SDE',.F.,.T.)
			dbDelete()
			MsUnlock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui campos Memos Virtuais da tabela SYP vinculado aos memos SDE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemoSDE") == "A"
				If Len(aMemoSDE) > 0
					MSMM(&("SDE->"+aMemoSDE[1][1]),,,,2)
			    EndIf
			EndIf
		EndIf
	Next nX

EndIf
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103EstSB6³ Prog. ³Edson Maricate         ³Data  ³07.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua o estorno dos registros do SB6. ( Poder 3os )        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103EstSB6()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103EstSB6()
Local aArea		:= GetArea()
Local aAreaSB6	:= SB6->(GetArea())

If SF4->F4_PODER3=='R'
	dbSelectArea("SB6")
	dbSetOrder(3)
	If MsSeek(xFilial("SB6")+SD1->D1_NUMSEQ+SD1->D1_COD+"R")
		RecLock("SB6",.F.,.T.)
		dbDelete()
		MsUnlock()
	EndIf
Else
	dbSelectArea("SB6")
	dbSetOrder(3)
	If MsSeek(xFilial("SB6")+SD1->D1_IDENTB6+SD1->D1_COD+"R")
		RecLock("SB6",.F.)
		SB6->B6_UENT	:= CTOD('  /  /  ')
		SB6->B6_SALDO	:= SB6->B6_SALDO + SD1->D1_QUANT
		SB6->B6_ATEND	:= IIf(SB6->B6_SALDO <= 0,"S","N")
		MsSeek(xFilial("SB6")+SD1->D1_IDENTB6+SD1->D1_COD)
		While !Eof() .And. B6_IDENT == SD1->D1_IDENTB6
			If SD1->D1_DOC+SD1->D1_SERIE == B6_DOC+B6_SERIE
				RecLock("SB6",.F.,.T.)
				dbDelete()
				MsUnlock()
				Exit
			EndIf
			dbSkip()
		EndDo
	EndIf
EndIf

RestArea(aAreaSB6)
RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103RatCC³ Autor ³ Edson Maricate         ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela rateios por Conta Contabil / Centro de Custos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lxa103RatCC(cRatVld)

Local bSavKeyF4 	:= SetKey(VK_F4,Nil)
Local bSavKeyF5 	:= SetKey(VK_F5,Nil)
Local bSavKeyF6 	:= SetKey(VK_F6,Nil)
Local bSavKeyF7 	:= SetKey(VK_F7,Nil)
Local bSavKeyF8 	:= SetKey(VK_F8,Nil)
Local bSavKeyF9 	:= SetKey(VK_F9,Nil)
Local bSavKeyF10	:= SetKey(VK_F10,Nil)
Local bSavKeyF11	:= SetKey(VK_F11,Nil)
Local cPe			:= ""
Local nPosItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CC"} )
Local nPosConta		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CONTA"} )
Local nPosItemCta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMCTA"} )
Local nPosCLVL		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_CLVL"} )
Local nPosRateio	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_RATEIO"} )
Local nPosRemito	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_REMITO"	} )
Local nPosItemRem	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMREM"	} )
Local nPosRat		:= aScan(aRatCC,{|x| x[1] == aCols[n][nPosItem]})
Local aSavaRotina	:= aClone(aRotina)
Local aSavCols		:= aCols
Local aSavHeader	:= aClone(aHeader)
Local nSavN			:= n
Local nUsado		:= 0
Local nOpc			:= 0
Local nTotPerc		:= 0
Local nPosPerc		:= 0
Local nX			:= 0
Local nY			:= 0
Local oDlg
Local oGetDados
Local lContinua 	:= .T.
Local aButtons 		:= {}
Local nNewTam
Local aColsPar		:= {}
Local lNovo			:= .T.
Local oSize

Private nPercRat    := 0
Private nPercARat	:= 100
Private oPercRat
Private oPercARat

If (!l103Visual .And. CtbInUse())
	aadd(aButtons,{'AUTOM',{|| AdmRatExt(aHeader,aCols,{ |x,y,z,w| NfeCarCC(x,y,@z,w) }) },STR0001,OemToAnsi(STR0002)}) //'Escolha de Rateio Pre-Configurado' # "Rat.Pre"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Existe tabela SCH ?  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !AliasInDic("SCH")
	If !(Type('l103Auto') <> 'U' .And. l103Auto)
	    Aviso(STR0033,STR0066,{STR0041})
	EndIf
	lContinua:=.F.
EndIf

If lContinua
	If cRatVld <> Nil .And. cRatVLd == "2"
		SetKey(VK_F4,bSavKeyF4)
		SetKey(VK_F5,bSavKeyF5)
		SetKey(VK_F6,bSavKeyF6)
		SetKey(VK_F7,bSavKeyF7)
		SetKey(VK_F8,bSavKeyF8)
		SetKey(VK_F9,bSavKeyF9)
		SetKey(VK_F10,bSavKeyF10)
		SetKey(VK_F11,bSavKeyF11)
		Return .T.
	EndIf

	n       := 1
	aHeader	:= {}
	aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5}}
	aCols	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("SDE")
	While !EOF() .And. (x3_arquivo == "SDE")
		IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
			nUsado++
			AADD(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo,x3_context } )
			If AllTrim(x3_campo) == "DE_PERC"
				nPosPerc	:= nUsado
			EndIf
		EndIf
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A rotina a seguir limpa o rateio digitado no item quando o mesmo for ³
	//³acionado pela validacao do campo D1_RATEIO com conteudo igual a NAO. ³
	//³Quando o rateio e disparado pela tecla F9, o D1_RATEIO sempre sera   ³
	//³igual a SIM e o lValidX3 assume o default .F., porem quando o rateio ³
	//³for acionado pela validacao do D1_RATEIO o lValidX3 sera .T. e aciona³
	//³a rotina a seguir para confirmar ou nao a exclusao do rateio no item.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosRat > 0
		If Type("M->D1_RATEIO")#"U"
			If M->D1_RATEIO == "2"
				If Aviso(STR0003,STR0004,{STR0005,STR0006})==1 // "Beneficiamento" # "Este item possue rateio, deseja excluir o rateio digitado ?" # "Sim" # "Nao"
					nNewTam   := Len(aRatCC)-1
					aRatCC  := aSize(aDel(aRatCC,nPosRat), nNewTam)
					nPosRat := aScan(aRatCC,{|x| x[1] == aSavCols[nSavN][nPosItem]})
					aSavCols[nSavN][nPosRateio]	:= '2'
				Else
					aSavCols[nSavN][nPosRateio]	:= '1'
		        EndIF
				M->D1_RATEIO:=aSavCols[nSavN][nPosRateio]
		    EndIf
		EndIf
    EndIf

	If nPosRat > 0
		If Len(aRatCC) # 0
			If Len(aRatCC[n][2]) # 0
				lNovo:=.F.
			EndIf
		EndIf
	EndIf

	If lNovo == .T.
		aadd(aCols,Array(nUsado+1))
		For ny := 1 to Len(aHeader)
			If Trim(aHeader[ny][2]) == "DE_ITEM"
				aCols[1][ny] 	:= "01"
			Else
				aCols[1][ny] := CriaVar(aHeader[ny][2])
			EndIf
			aCols[1][nUsado+1] := .F.
		Next ny
	Else
		aCols	:= aClone(aRatCC[nPosRat][2])
	EndIf

	If lInclui
		If	aSavCols[nSavN][nPosRateio] == "1"
			For ny := 1 to Len(aHeader)
				If !Trim(aHeader[ny][2]) $ ("DE_ITEM#DE_PERC#DE_CC#DE_CONTA#DE_ITEMCTA#DE_CLVL")
					aCols[1][ny] := CriaVar(aHeader[ny][2])
				EndIf
				aCols[1][nUsado+1] := .F.
			Next ny
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totaliza o % ja Rateado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPercRat := 0
	For nX   := 1  To  Len(aCols)
		nPercRat += aCols[nX][aScan(aHeader,{|x| AllTrim(x[2])=="DE_PERC"})]
	Next nX

	nPercARat := 100 - nPercRat

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a chamada do ponto de entrada para atualizar dados no porrateo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPe	:= LocxPE(53)
	If !Empty(cPE)
		ExecBlock(cPE,.F.,.F.,{aSavCols,aSavHeader,nSavn,lNovo})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula dimensões                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSize := FwDefSize():New()
	oSize:aWorkArea := {000,000, 320, 120 }
	oSize:AddObject( "CABECALHO",  100, 10, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "GETDADOS" ,  100, 80, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "RODAPE"   ,  100, 10, .T., .T. ) // Totalmente dimensionavel

	oSize:lProp 	:= .T. // Proporcional
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3

	oSize:Process() 	   // Dispara os calculos
	If !(Type('l103Auto') <> 'U' .And. l103Auto)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Dialog                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlg FROM 000,000 TO 250,635 TITLE OemToAnsi(STR0007) Of oMainWnd PIXEL //"Rateio por Centro de Custo"

	 	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")     SAY OemToAnsi(STR0008) Of oDlg PIXEL SIZE 56 ,9 //"Documento : "
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+33  SAY cSerie+" "+cNFiscal Of oDlg PIXEL SIZE 56 ,9
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+93  SAY OemToAnsi(STR0009) Of oDlg PIXEL SIZE 60 ,9 //"Item :"
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+112 SAY aSavCols[nSavN][nPosItem] Of oDlg PIXEL SIZE 37 ,9

	    oGetDados := MSGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
	     							   oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
										IIF(l103Visual,2,3),'LxA103RTELOK','LxA103RTETDK','+DE_ITEM',.T.,,,,100,,,,)

		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")     Say OemToAnsi("% Rateada: ") FONT oDlg:oFont OF oDlg PIXEL	 // "% Rateada: "
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+30  Say oPercRat VAR nPercRat Picture PesqPict("SCH","CH_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+180  Say OemToAnsi("% A Ratear: ") FONT oDlg:oFont OF oDlg PIXEL	 // "% A Ratear: "
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+214 Say oPercARat VAR nPercARat Picture PesqPict("SCH","CH_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL

		ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||IIF(oGetDados:TudoOk(),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()},, aButtons)
	Else
		nOpc := 1
	EndIf

	aColsPar :={}
	AEval( aCols, { |x| If( !x[ nUsado + 1], AAdd( aColsPar, x ), ) } )
	aCols := aClone( aColsPar )

	If nOpc == 1 .And. !l103Visual
		For nx	:= 1 to Len(aCols)
			If !aCols[nx][Len(aCols[nx])]
				nTotPerc += aCols[nx][nPosPerc]
			EndIf
		Next
		If nTotPerc > 0
			If nPosRat > 0
				aRatCC[nPosRat][2]	:= aClone(aCols)
			Else
				aADD(aRatCC,{aSavCols[nSavN][nPosItem],aClone(aCols)})
			EndIf
			aSavCols[nSavN][nPosRateio]	:= '1'
			aSavCols[nSavN][nPosCC]		:= Space(Len(aSavCols[nSavN][nPosCC]))
			aSavCols[nSavN][nPosConta]	:= Space(Len(aSavCols[nSavN][nPosConta]))
			aSavCols[nSavN][nPosItemCta]	:= Space(Len(aSavCols[nSavN][nPosItemCta]))
			aSavCols[nSavN][nPosCLVL]		:= Space(Len(aSavCols[nSavN][nPosCLVL]))
		Else
			aSavCols[nSavN][nPosRateio]	:= '2'
		EndIf
	EndIf
Endif

If nOpc == 1  //Quando era escolhido cancelar os itens do Rateio tambem era alterados
	If nPosRat > 0
		aRatCC[nPosRat][2]:=aClone( aCols )
	EndIf
EndIf

aRotina	:= aClone(aSavaRotina)
aCols	:= aSavCols
aHeader	:= aClone(aSavHeader)
n		:= nSavN

SetKey(VK_F4,bSavKeyF4)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103Financ³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da Janela principal                            ³±±
±±³          ³ExpL3: Indica se o folder eh "somente visualizacao"          ³±±
±±³          ³ExpA4: Array com registros do SE2 quando for visualizacao    ³±±
±±³          ³ExpN5: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±³          ³ExpL6: Indica que a rotina de inclusao automatica deve exibir³±±
±±³          ³       a Tela ao termino do preenchimento                    ³±±
±±³          ³ExpA7: Array com registros do SE1 quando for visualizacao    ³±±
±±³          ³ExpL8: Indica se o folder e inclusao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103Financ(cCondicao ,oDlg,lVisual,aRecSE2,nPosX,lWhenGet,aRecSE1,lInclui,cAliasFin)

Local aTemp		:= {{"","","",CTOD("  /  /  "),0}}
Local cMoeda    := ""
Local cDescri 	:= ""
Local nx        := 0
Local nBaseDup  := 0
Local dDatCont	:= dDataBase
Local lDoVisual	:= !lVisual
Local cPrefFin	:= ""
Local oList
Local oMoeda
Local oNatu
Local oDescri
Local oCond
Local oNew
Local oMultNat
Local nPosPerc
Local cCondOld:=""
Local cNew:=" "

DEFAULT aRecSE1	  := {}
DEFAULT cAliasFin := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera prefixo para os alias dos titulos financeiros   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPrefFin := IIf(!Empty(cAliasFin),cAliasFin+"->"+PrefixoCpo(cAliasFin),"")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com as duplicatas qdo. for visual      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	dbSelectArea("SE4")
	dbSetOrder(1)
	If MsSeek(xFilial("SE4")+cCondicao)
		cDescri := SE4->E4_DESCRI
	EndIf
	dbSelectArea("SE2")
	If !Empty(aRecSE2)
		MsGoto(aRecSE2[1])
		aTemp := {}
		cNatureza	:= SE2->E2_NATUREZA
		nMoedaCor	:= SE2->E2_MOEDA
		For nX	:= 1 To Len(aRecSE2)
			MsGoto(aRecSE2[nX])
			If SE2->E2_TIPO = 'NF ' .Or. cPaisLoc <> "BRA"
				If AllTrim(SE2->E2_TIPO) == AllTrim(aCfgNF[8]) .Or. ( cPaisLoc == "PTG" .and. AllTrim(SE2->E2_TIPO)=="VD" ) //aCfgNF[ScEspecie]
					aAdd(aTemp,{E2_NUM,E2_PREFIXO,E2_PARCELA,E2_VENCTO,E2_VALOR})
				EndIf
			EndIf
		Next nX
	EndIf
	If !Empty(aRecSE1)
		dbSelectArea("SE1")
		MsGoto(aRecSE1[1])
		aTemp := {}
		cNatureza	:= SE1->E1_NATUREZA
		nMoedaCor	:= SE1->E1_MOEDA
		For nX	:= 1 To Len(aRecSE1)
			MsGoto(aRecSE1[nX])
			If SE1->E1_TIPO = 'NF ' .Or. cPaisLoc <> "BRA"
				If AllTrim(SE1->E1_TIPO) == AllTrim(aCfgNF[8]) .OR. substr( E1_ORIGEM, 1, 4 ) == "LOJA" //aCfgNF[ScEspecie]
					aAdd(aTemp,{E1_NUM,E1_PREFIXO,E1_PARCELA,E1_VENCTO,E1_VALOR})
				EndIf
			EndIf
		Next nX
	EndIf

   // Incluir um item vazio no array para evitar "out of bounds"
	If Len( aTemp ) == 0
		aAdd( aTemp, {"", "", "", Ctod("  /  /    "), 0 } )
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para alterar valor da Duplicata     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (ExistBlock("A103VLR"))
		nBaseDup:=ExecBlock("A103VLR",.F.,.F.)
		If nBaseDup <> MaFisRet(,"NF_BASEDUP")
			MaFisAlt("NF_BASEDUP",nBaseDup)
		EndIf
	EndIf
	If MaFisFound("NF")
		cNatureza := MaFisRet(,"NF_NATUREZA")
		lDoVisual := IIF(MaFisRet(,"NF_BASEDUP")>0.And.cTipo<>"D",.T.,.F.)
		dbSelectArea("SE4")
		dbSetOrder(1)
		If MsSeek(xFilial("SE4")+cCondicao)
			cDescri := SE4->E4_DESCRI
		Else
			cDescri := CriaVar("E4_DESCRI")
		EndIf
	EndIf
EndIf
cCondOld:=cCondicao
If ((Type('lLocxAuto') == 'U' .Or. !lLocxAuto) .And. ( Type("l103Auto") == "U" .OR. !l103Auto ) .And. 	( Type("l116Auto") == "U" .OR. !l116Auto ) ) .Or. (lWhenGet .And. oDlg<>Nil )


	bDoRefresh	:= {||  LxA103Dupl(MaFisRet(,"NF_BASEDUP"),nMoedaCor,dDEmissao,cCondicao,@aTemp,oList,@oNatu,@oDescri,@oCond,@oMoeda,@cNatureza,@cDescri,oNew )}

	@ 05,04 SAY OemToAnsi(STR0010) Of oDlg PIXEL SIZE 39 ,9 //"Condicao"


	If cPaisLoc <> "ARG"
		@ 04,31 MSGET oCond VAR cCondicao  PICTURE PesqPict('SF1','F1_COND') OF oDlg PIXEL SIZE 22,09 ;
		F3 CpoRetF3('F1_COND') ;
		WHEN VisualSX3('F1_COND') .And. MaFisFound("NF");
		VALID ValType(Eval(bDoRefresh))=="A" .And. (Vazio().Or.(LxA103Cond(cCondicao,@oDescri,@cDescri,lInclui) .And.CheckSX3('F1_COND') .And. Iif((Type("cFunName")=="C".And.cFunName=='MATA467N'),If(SF2->(FieldPos("F2_TABELA"))>0 .And. Type("M->F2_TABELA")<>"U",FaVldTabPrc(M->F2_TABELA,M->F2_EMISSAO),.T.),.T.)))
		oCond:lReadOnly := !lDoVisual
	Else
   		cCondOld:=cCondicao
   		@ 04,200 MSGET oNew  VAR cNew   PICTURE PesqPict('SF1','F1_COND') OF oDlg PIXEL SIZE 00,00
		@ 04,31 MSGET oCond VAR cCondicao  PICTURE PesqPict('SF1','F1_COND') OF oDlg PIXEL SIZE 22,09 ;
		F3 CpoRetF3('F1_COND') ;
		WHEN VisualSX3('F1_COND') .And. MaFisFound("NF");
		VALID Vazio().Or.(LxA103Cond(cCondicao,@oDescri,@cDescri,lInclui,Iif(cCondOld<>cCondicao,.T.,.F.)) .And.CheckSX3('F1_COND') .And. Iif((Type("cFunName")=="C".And.cFunName=='MATA467N'),If(SF2->(FieldPos("F2_TABELA"))>0,FaVldTabPrc(M->F2_TABELA,M->F2_EMISSAO),.T.),.T.) .And.  Eval(bDoRefresh))
   		oCond:lReadOnly := !lDoVisual
  	EndIf


	@ 19,04 SAY OemToAnsi(STR0011) Of oDlg PIXEL SIZE 19 ,9 //"Descr."
	@ 18,31 MSGET oDescri VAR cDescri  PICTURE PesqPict('SE4','E4_DESCRI') OF oDlg PIXEL SIZE 54,09
	oDescri:lReadOnly := .T.

	@ 33,04 SAY OemToAnsi(STR0012) Of oDlg PIXEL SIZE 41 ,9 //"Natureza"
	@ 33,31 MSGET oNatu VAR cNatureza  PICTURE PesqPict('SE2','E2_NATUREZ') OF oDlg PIXEL SIZE 54,09 ;
		F3 CpoRetF3("E2_NATUREZ") ;
		VALID Vazio(cNatureza).Or.(ExistCpo('SED',cNatureza) .And. LxA103VFold("NF_NATUREZA",cNatureza))
	oNatu:lReadOnly := !lDoVisual
	oNatu:bLostFocus:= { || LxA103VFold("NF_NATUREZA",cNatureza)}

	@ 48,04 SAY OemToAnsi(STR0013) Of oDlg PIXEL SIZE 30,09 //"Moeda"
	@ 47,31 MSGET oMoeda VAR nMoedaCor SIZE 12,09 PIXEL OF oDlg ;
		VALID nMoedaCor<=MoedFin() .And. Eval(bDoRefresh) PICTURE X3Picture("F1_MOEDA")
	oMoeda:lReadOnly := !lDoVisual

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica multinatureza     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SuperGetMv("MV_MULNATP") .AND. cAliasFin == "SE2") .OR. (SuperGetMv("MV_MULNATR") .AND. cAliasFin == "SE1")
		oList := TWBrowse():New( 4,95,(nPosX/2),54,,{OemToAnsi(STR0014),OemToAnsi(STR0015),OemToAnsi(STR0016),OemToAnsi(STR0017),OemToAnsi(STR0018)},{35,35,20,35,60},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"

		If (cAliasFin == "SE2" .And. Len(aRecSE2) > 0) .OR. (cAliasFin == "SE1" .And. Len(aRecSE1) > 0)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Condicao para preenchimento da multinatureza ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cWhileSEV := "SEV->EV_FILIAL+SEV->EV_PREFIXO+SEV->EV_NUM+SEV->EV_PARCELA+SEV->EV_TIPO+SEV->EV_CLIFOR+SEV->EV_LOJA == xFilial('SEV')+"+cPrefFin+"_PREFIXO+"+cPrefFin+"_NUM+"+cPrefFin+"_PARCELA+"+cPrefFin+"_TIPO+"

			If cAliasFin == "SE2"
				SE2->(MsGoto(aRecSE2[1]))

				cWhileSEV += cPrefFin+"_FORNECE+"+cPrefFin+"_LOJA"
				cSeekSEV  := "'"+xFilial('SEV')+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA+"'"
			Else
				SE1->(MsGoto(aRecSE1[1]))

				cWhileSEV += cPrefFin+"_CLIENTE+"+cPrefFin+"_LOJA"
				cSeekSEV  := "'"+xFilial('SEV')+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA+"'"
			EndIf
		Else
			cWhileSEV := ""
			cSeekSEV  := ""
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera controles para getdados da multinatureza ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aGridSEV := LocxGrid("SEV",cWhileSEV,,,,cSeekSEV,1,,,,,,,,,.T.)
		aHeadSEV := aGridSEV[1]
		aColsSEV := aGridSEV[5]

		nPosPerc := aScan(aHeadSEV,{|x| AllTrim(x[2]) == "EV_PERC"})

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza campo percentual ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosPerc > 0
			For nx:=1 to len(aColsSEV)
				aColsSEV[nx,nPosPerc] *= 100
			Next
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera getdados para multinatureza ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oMultNat := MsNewGetDados():New(004,(nPosX/2)+100,058,(nposx*1.5)-10,IIf(!lVisual,GD_INSERT+GD_UPDATE+GD_DELETE,0),"LxLOkSEV","LxTOkSEV",/*inicpos*/,/*aalter*/,/*freeze*/,100,/*fieldok*/,/*superdel*/,/*delok*/,oDlg,aHeadSEV,aColsSEV)
		oMultNat:oBrowse:bLostFocus	:= {|| oFldRodape:nOption := IIf(oMultNat:TudoOk(), oFldRodape:nOption , 4 ),aColsSEV:=aClone(oMultNat:aCols)}
	Else
		oList := TWBrowse():New( 4,95,nPosX,54,,{OemToAnsi(STR0014),OemToAnsi(STR0015),OemToAnsi(STR0016),OemToAnsi(STR0017),OemToAnsi(STR0018)},{35,35,20,35,60},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
	EndIf

	oList:SetArray(aTemp)
	oList:bLDblClick 	:= {||LxA103EditDupl(oList,aTemp,oList:nColPos)}
	oList:bLine 		:= {|| LxA103Line(oList,aTemp) }
	oList:lAutoEdit	:= !lVisual

EndIf
Return oList

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A103Del  ³ Autor ³ Edson Maricate        ³ Data ³04.03.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103Del(o)

If !MaFisFound("IT",n)
	MaFisAdd("","",0,0,0,CriaVar("D1_NFORI"),CriaVar("D1_SERIORI"),,0,0,0,0,0)
EndIf

MaFisDel(n,aCols[n][Len(aCols[n])])
Eval(bRefresh)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103AtuSC7³ Autor ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a baixa do pedido de compras .                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A103AtuSC7()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103SC7(nOpc,lAtuEstoq)

Local aArea	     := GetArea()
Local lSb1TES    := SC7->(FieldPos("C7_ESTOQUE")) > 0 .And. SuperGetMv("MV_SB1TES",.F.,.F.)

DEFAULT lAtuEstoq  := .T.

If Type("lFacImport")!= "L"
	lFacImport := .F.
Endif

If nOpc == 1
	If !Empty(SD1->D1_PEDIDO) .And. Empty(SD1->D1_REMITO)
		dbSelectArea("SC7")
	    dbSetOrder(19)
		If MsSeek(xFilial("SC7")+SD1->D1_COD+SD1->D1_PEDIDO+SD1->D1_ITEMPC)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a quantidade utilizada do Pedido.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("SD1",.F.)
			SD1->D1_QTDPEDI	:= IIF(SD1->D1_QUANT>SC7->C7_QUANT-SC7->C7_QUJE,SC7->C7_QUANT-SC7->C7_QUJE,SD1->D1_QUANT)
			MsUnlock()
			dbSelectArea("SC7")
			RecLock("SC7",.F.)
			SC7->C7_QUJE 	:= SC7->C7_QUJE + SD1->D1_QTDPEDI
			SC7->C7_ENCER 	:= IIF(C7_QUANT-C7_QUJE>0," ","E")
			MsUnlock()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o Saldo em Pedido do SB2                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea('SF4')
			dbSetOrder(1)
			If MsSeek(xFilial("SF4")+SD1->D1_TES)
				dbSelectArea("SB2")
				dbSetOrder(1)
				If MsSeek(xFilial("SB2")+SC7->C7_PRODUTO+SC7->C7_LOCAL)
					If SF4->F4_ESTOQUE == "S" .Or. SB2->B2_SALPEDI > 0
						RecLock("SB2",.F.)
						If lSb1TES
							If SC7->C7_ESTOQUE=="S" .Or. Empty(SC7->C7_ESTOQUE)
								SB2->B2_SALPEDI := SB2->B2_SALPEDI - SD1->D1_QTDPEDI
								SB2->B2_SALPED2 := SB2->B2_SALPED2 - ConvUm(SD1->D1_COD,SD1->D1_QTDPEDI,0,2)
							EndIf
						Else
							dbSelectArea("SF4")
							dbSetOrder(1)
							If MsSeek(xFilial("SF4")+SD1->D1_TES) .And. SF4->F4_ESTOQUE == 'S'
								SB2->B2_SALPEDI := SB2->B2_SALPEDI - SD1->D1_QTDPEDI
								SB2->B2_SALPED2 := SB2->B2_SALPED2 - ConvUm(SD1->D1_COD,SD1->D1_QTDPEDI,0,2)
							EndIf
						EndIf
						If lFacImport
							SB2->B2_NAOCLAS := SB2->B2_NAOCLAS - SD1->D1_QTDPEDI
						Endif
						MsUnlock()
					EndIf
				EndIf
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o arquivo de pre-requisicoes.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LxA103SCQ(SD1->D1_QUANT)
		EndIf
	EndIf
Else
	If !Empty(SD1->D1_PEDIDO) .And. Empty(SD1->D1_REMITO)
		dbSelectArea("SC7")
	    dbSetOrder(19)
		If MsSeek(xFilial("SC7")+SD1->D1_COD+SD1->D1_PEDIDO+SD1->D1_ITEMPC)
			dbSelectArea("SC7")
			RecLock("SC7",.F.)
			SC7->C7_QUJE 	:= SC7->C7_QUJE - SD1->D1_QTDPEDI
			SC7->C7_ENCER 	:= IIF(C7_QUANT-C7_QUJE>0," ","E")
			MsUnlock()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o Saldo em Pedido do SB2                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea('SF4')
			dbSetOrder(1)
			If ( MsSeek(xFilial("SF4")+SC7->C7_TES) .And. SF4->F4_ESTOQUE == "S" ) .Or. !MsSeek(xFilial()+SC7->C7_TES)
				dbSelectArea("SB2")
				dbSetOrder(1)
				If MsSeek(xFilial("SB2")+SC7->C7_PRODUTO+SC7->C7_LOCAL)
					RecLock("SB2",.F.)
					If lSb1TES
						If SC7->C7_ESTOQUE=="S" .Or. Empty(SC7->C7_ESTOQUE)
							SB2->B2_SALPEDI := SB2->B2_SALPEDI + SD1->D1_QTDPEDI
							SB2->B2_SALPED2 := SB2->B2_SALPED2 + ConvUm(SD1->D1_COD,SD1->D1_QTDPEDI,0,2)
						EndIf
					Else
						dbSelectArea("SF4")
						dbSetOrder(1)
						If MsSeek(xFilial("SF4")+SD1->D1_TES) .And. SF4->F4_ESTOQUE == 'S'
							SB2->B2_SALPEDI := SB2->B2_SALPEDI + SD1->D1_QTDPEDI
							SB2->B2_SALPED2 := SB2->B2_SALPED2 + ConvUm(SD1->D1_COD,SD1->D1_QTDPEDI,0,2)
						EndIf
					EndIf
					If lFacImport
						SB2->B2_NAOCLAS := SB2->B2_NAOCLAS + SD1->D1_QTDPEDI
					Endif
					MsUnlock()
				Endif
			EndIf
		EndIf
	EndIf
EndIf
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103AtuSF9³ Autor ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o arquivo de CIAP.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103AtuSF9(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : 1 - Inclusao , 2 - Exclusao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103SF9(nOpc)
Local aArea	:= GetArea()
Local cFilSF9	:= xFilial("SF9")
Local cFilSFA	:= xFilial("SFA")

If nOpc == 1
	If SF4->F4_CIAP=="S" .And. SD1->D1_VALICM > 0 .And. SF4->F4_CREDICM == "S"
		dbSelectArea("SF9")
		dbSetOrder(1)
		While ( SF9->(MsSeek(cFilSF9+CriaVar("F9_CODIGO"))) )
			If __lSX8
				ConfirmSX8()
			EndIf
		EndDo
		RecLock("SF9",.T.)
		SF9->F9_FILIAL := cFilSF9
		SF9->F9_CODIGO := CriaVar("F9_CODIGO")
		SF9->F9_DESCRI := SB1->B1_DESC
		SF9->F9_FORNECE:= SD1->D1_FORNECE
		SF9->F9_LOJAFOR:= SD1->D1_LOJA
		SF9->F9_DOCNFE := SD1->D1_DOC
		SF9->F9_SERNFE := SD1->D1_SERIE
		SF9->F9_ITEMNFE:= SD1->D1_ITEM
		SF9->F9_PROPRIO:= IIF(Empty(SD1->D1_FORMUL),"N",SD1->D1_FORMUL)
		SF9->F9_DTENTNE:= SD1->D1_DTDIGIT
		SF9->F9_DTEMINE:= SD1->D1_EMISSAO
		SF9->F9_VALICMS:= SD1->D1_VALICM+SD1->D1_ICMSCOM
		SF9->F9_ROTINA := "MATA103"
		SF9->F9_CFOENT := SD1->D1_CF
		SF9->F9_PICM   := SD1->D1_PICM
		MsUnlock()
		If __lSX8
			ConfirmSX8()
		EndIf
		dbSelectArea("SD1")
		Reclock("SD1",.F.)
		SD1->D1_CODCIAP:= SF9->F9_CODIGO
		MsUnlock()
	EndIf
Else
	If ( !Empty(SD1->D1_CODCIAP) )
		dbSelectArea("SF9")
		dbSetOrder(1)
		If ( MsSeek(cFilSF9+SD1->D1_CODCIAP) )
			dbSelectArea("SFA")
			dbSetOrder(1)
			If ( MsSeek(xFilial("SFA")+SF9->F9_CODIGO) )
				While ( !Eof() .And. cFilSFA == SFA->FA_FILIAL .And.;
						SFA->FA_CODIGO==SF9->F9_CODIGO )
					RecLock("SFA")
					dbdelete()
					dbSkip()
				EndDo
			EndIf
			RecLock("SF9")
			dbDelete()
		EndIf
	EndIf
EndIf


RestArea(aArea)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103Dupl  ³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Valor Base das duplicatas                             ³±±
±±³          ³ExpN2: Moeda em que se encontra a Duplicata                  ³±±
±±³          ³ExpD3: Data a ser considerada para o calculo das duplicatas  ³±±
±±³          ³ExpC4: Condicao de pagamento para tratamento das duplicatas  ³±±
±±³          ³ExpA5: Array com as duplicatas a serem demonstradas          ³±±
±±³          ³ExpO6: Objeto do ListBox da lista de duplicata               ³±±
±±³          ³ExpO7: Objeto do Get da Natureza                             ³±±
±±³          ³ExpO8: Objeto do Get da Descricao                            ³±±
±±³          ³ExpO9: Objeto do Get da Condicao de Pagamento                ³±±
±±³          ³ExpOA: Objeto do Get da Moeda                                ³±±
±±³          ³ExpCB: Codigo da Natureza                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103Dupl(nBaseDup,nMoeda,dConvert,cCondicao,aRet,oList,oNatu,oDescri,oCond,oMoeda,cNatureza,cDescri)

Local aVenc		:= {}
Local a103Cnd2  := {}
Local nX		:= 0
Local nValor	:= 0
Local nValIpi	:= 0
Local nValSol	:= 0
Local nTotDup 	:= 0
Local cParcela	:= ""
Local nDecimal	:= 0
Local nValRetImp:= 0
Local cImpRet	:= ""
Local clTpCF	:= ""
Local cPe		:= ""
Local lPParc	:= .F.
Local dDEmisBKP := dDEmissao
Local dDEmisPE62:= CTOD("")
Local nVUnit	:= aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "VUNIT"})
Local nTotal := aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "TOTAL"})

Public lAdiant := .F.

If cModulo $ "FAT"
	clTpCF	:= SA1->A1_TPESSOA
ElseIf cModulo $ "COM"
	clTpCF	:= SA2->A2_TPESSOA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para Data Emissao: LocxPE62	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPe	:= LOCXPE(62)

If !Empty(cPE)
	dDEmisPE62:=ExecBlock(cPE,.F.,.F.,{dDEmissao})
	IF ValType(dDEmisPE62) == "D"
		dDEmissao:=dDEmisPE62
	EndIf
EndIf

If cPaisLoc=='EQU' .And. MaFisRet(,"NF_OPERNF")=="S"
	If Type("M->F2_NATUREZ")#"U"
		cNatureza:=M->F2_NATUREZ
	ElseIf !Empty(SF2->F2_NATUREZ)
		cNatureza:=SF2->F2_NATUREZ
	Else
		cNatureza:=SA1->A1_NATUREZ
	Endif
Endif

LxA103Cond(cCondicao,@oDescri,@cDescri)

If !Empty(cCondicao) .And. nBaseDup> 0
	nValor:= xMoeda(nBaseDup,MaFisRet(,"NF_MOEDA"),nMoeda,dConvert,,MaFisRet(,"NF_TXMOEDA"))
	nValIpi := xMoeda(MaFisRet(,"NF_VALIPI"),MaFisRet(,"NF_MOEDA"),nMoeda,dConvert,,MaFisRet(,"NF_TXMOEDA"))
	nValSol	:= xMoeda(MaFisRet(,"NF_VALSOL"),MaFisRet(,"NF_MOEDA"),nMoeda,dConvert,,MaFisRet(,"NF_TXMOEDA"))
	If cPaisLoc=='EQU'
		lPParc:=Posicione("SED",1,xFilial("SED")+cNatureza,"ED_RATRET")=="1"
		If lPParc
			nValor := ValDuplic(nValor)
		Endif
	Else
		nValor := Iif(cPaisLoc == 'COL',ValDuplic(nValor),nValor)
	Endif
	aVenc	:= Condicao(nValor,cCondicao,nValIpi,dDEmissao,nValSol)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para alterar condicao de pagamento  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (ExistBlock("A103CND2"))
		a103Cnd2:=Aclone(aVenc)
		a103Cnd2:=ExecBlock("A103CND2",.F.,.F.,{aVenc})
		If Valtype(a103Cnd2)=="A"
			aVenc:=Aclone(a103Cnd2)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento e' valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
	EndIf
	cParcela:= IIF(Len(aVenc)>1,SuperGetMV("MV_1DUP   ")," ")
	aRet := {}
	If nMoeda == 1
	   nDecimal:= GetMv("MV_CENT")
	Else
	   nDecimal:= GetMv("MV_CENT" +Alltrim(str(nMoeda)))
	EndIf

	If SFB->FB_JNS $'J/S' .And. cPaisLoc == 'COL'
		SFB->(DbSeek(xFilial("SFB")+"RV0"))
		For nx:=1 to Len(acols)
			nPospd:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"} )
			If nPospd==0
				nPospd:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_TES"} )
			EndIf

			If !acols[nx][Len(acols[1])] .And. !Empty(acols[nx][nPospd])
				If MsSeek(xFilial("SFC") + MaFisRet(Nx,"IT_TES")+ "RV0") //Retenção IVA
						SFB->(DbSeek(xFilial("SFB")+"RV0"))
						cImpRet		:= SFC->FC_IMPOSTO
						nValRetImp 	:= (MaFisRet(Nx,"IT_VALIV2") )

						If SFC->FC_INCDUPL == '2'
							nTotDup	+= nValRetImp
						ElseIf SFC->FC_INCDUPL == '1'
							nTotDup += - nValRetImp
						EndIf

						cJNs:=SFB->FB_JNS
				EndIf
				If MsSeek(xFilial("SFC") + MaFisRet(Nx,"IT_TES")+ "RF0") //Retenção TIMBRE
						SFB->(DbSeek(xFilial("SFB")+"RF0"))
						cImpRet		:= SFC->FC_IMPOSTO
						nValRetImp:= (MaFisRet(Nx,"IT_VALIV4") )
						If SFC->FC_INCDUPL == '2'
							nTotDup	+= nValRetImp
						ElseIf SFC->FC_INCDUPL == '1'
							nTotDup += - nValRetImp
						EndIf

						cJNs:=SFB->FB_JNS
				EndIf
				If MsSeek(xFilial("SFC")+ MaFisRet(Nx,"IT_TES")+ "RC0") //Retenção ICA
						SFB->(DbSeek(xFilial("SFB")+"RC0"))

						cImpRet		:= SFC->FC_IMPOSTO

						nValRetImp:= (MaFisRet(Nx,"IT_VALIV7") )
						If SFC->FC_INCDUPL == '2'
							nTotDup	+= nValRetImp
						ElseIf SFC->FC_INCDUPL == '1'
							nTotDup += - nValRetImp
						EndIf
						cJNs:=SFB->FB_JNS
				EndIf
			EndIf
		Next


	ElseIf lPParc .And. cPaisLoc=="EQU"
		DbSelectArea("SFC")
		SFC->(dbSetOrder(2))
		If MsSeek(xFilial("SFC") + MaFisRet(N,"IT_TES") + "RIR") //Retenção IVA
			cImpRet		:= SFC->FC_IMPOSTO
			DbSelectArea("SFB")
			SFB->(dbSetOrder(1))
			If SFB->(MsSeek(xFilial("SFB")+AvKey(cImpRet,"FB_CODIGO")))
				nValRetImp 	:= MaFisRet(,"NF_VALIV"+SFB->FB_CPOLVRO)
		    Endif

		    DbSelectArea("SFC")
			If SFC->FC_INCDUPL == '2'
				nTotDup	:= nValRetImp
			ElseIf SFC->FC_INCDUPL == '1'
				nTotDup := - nValRetImp
			EndIf
        Endif
	EndIf
	For nX := 1 To Len(aVenc)
		If lPParc
			If nX == 1
				aADD(aRet,{cNFiscal,cSerie,cParcela,aVenc[nX][1],Round(aVenc[nX][2]-nTotDup,nDecimal)})
			Else
				aADD(aRet,{cNFiscal,cSerie,cParcela,aVenc[nX][1],Round(aVenc[nX][2],nDecimal)})
			Endif
		Else
			If nX == Len(aVenc) .And. Len(aVenc) > 1
				aADD(aRet,{cNFiscal,cSerie,cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,nDecimal)})
			Else
				aADD(aRet,{cNFiscal,cSerie,cParcela,aVenc[nX][1],Round(aVenc[nX][2],nDecimal)})
				nTotDup += Round(aVenc[nX][2],nDecimal)
			EndIf
		Endif
		cParcela := IIF(cParcela==" ","A",MaParcela(cParcela))
	Next nX

	If cPaisLoc == "PER" .and. SF1->(FieldPos("F1_ADIANT")) > 0 .and. Type("M->F1_ADIANT")#"U" .and. !Empty(M->F1_ADIANT)
		cParcela := IIF(cParcela==" ","A",MaParcela(cParcela))
		aADD(aRet,{cNFiscal,cSerie,cParcela,Date(),NoRound(M->F1_ADIANT,nDecimal)})
		lAdiant := .T.
	EndiF
Else
	aRet := {{"      ","   "," ",CTOD("  /  /  "),0}}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= {}
For nX := 1 to Len(aRet)
	aAdd(aDupl,aRet[nx][2]+"³"+aRet[nx][1]+"³ "+aRet[nx][3]+" ³";
		+DTOC(aRet[nx][4])+"³ "+Transform(aRet[nx][5],PesqPict("SE2","E2_VALOR")))
Next nX
If !(Type('lLocxAuto') <> 'U' .And. lLocxAuto) .And. !(Type('l103Auto') <> 'U' .And. l103Auto) .and. !(Type('l116Auto') <> 'U' .And. l116Auto) .And. !(lFacImport .And. lEICFinanc)
	oCond:lReadOnly  := nBaseDup == 0
	oNatu:lReadOnly  := nBaseDup == 0
	oMoeda:lReadOnly := nBaseDup == 0
	oNatu:Refresh()
	oDescri:Refresh()
	oCond:Refresh()
	oMoeda:Refresh()
	oList:SetArray(aRet)
	oList:bLine := {|| LxA103Line(oList,aRet) }
	oList:Refresh()
	//Atualizar dados do rodape ao atribuir desconto no item
	If MaFisRet(,"NF_DESCONTO") > 0
       If Type("__aoGets")!= "U" .And. ValType(__aoGets)=="A"
          For nX:= 1 to Len(__aoGets)
	         __aoGets[nX]:Refresh()
          Next nX
       EndIf
    EndIf
   //Atualizar dados do rodape ao atribuir Adiantamento no item
   If cPaisLoc == "PER" .and. SF1->(FieldPos("F1_ADIANT")) > 0
		If MaFisRet(,"NF_ADIANTTOT") > 0
	       If Type("__aoGets")!= "U" .And. ValType(__aoGets)=="A"
	          For nX:= 1 to Len(__aoGets)
		         __aoGets[nX]:Refresh()
	          Next nX
	       EndIf
	    EndIf
	EndIf
EndIf

//Restatura data emissão
dDEmissao:= dDEmisBKP

//Si es Argentina y es un remito de devolución con un remito de venta como documento origen y que la variable MV_DESCSAI="2"
//se toman los valores de los campos D2_PRCVEN y D2_TOTAL. 
If cPaisLoc == "ARG" .And. cTipo == "D" .And. ALLTRIM(SF2->F2_ESPECIE) == "RFN" .And. SuperGetMv("MV_DESCSAI",,"1") == "2" .And. ALLTRIM(M->F1_ESPECIE) == "RFD"
	aCols[oList:nAT,nVUnit] := xMoeda(SD2->D2_PRCVEN, SF2->F2_MOEDA, MAFISRET(, 'NF_MOEDA'), dDataBase, , SF2->F2_TXMOEDA, MAFISRET(, 'NF_TXMOEDA'))
	aCols[oList:nAT,nTotal] := xMoeda(SD2->D2_TOTAL, SF2->F2_MOEDA, MAFISRET(, 'NF_MOEDA'), dDataBase, , SF2->F2_TXMOEDA, MAFISRET(,'NF_TXMOEDA'))
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103ForF4 ³ Autor ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de importacao de Pedidos de Compra.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103Pedido()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103ForF4(lUsaFiscal,lIsRemito)

Local nSldPed		:= 0
Local nOpc			:= 0
Local nCntFor		:= 0
Local naCols        := 0
Local nPosQUANT		:= 0
Local nPosVUNIT		:= 0
Local nPosTOTAL		:= 0
Local cSavScr		:= ""
Local cSavCur		:= ""
Local cSavCor		:= ""
Local cQuery        := ""
Local cAliasSC7     := "SC7"
Local lClass		:= .F.
Local lQuery        := .F.
Local bSavSetKey	:= SetKey(VK_F4,Nil)
Local bSavKeyF5     := SetKey(VK_F5,Nil)
Local bSavKeyF6     := SetKey(VK_F6,Nil)
Local bSavKeyF7     := SetKey(VK_F7,Nil)
Local bSavKeyF8     := SetKey(VK_F8,Nil)
Local bSavKeyF9     := SetKey(VK_F9,Nil)
Local bSavKeyF10    := SetKey(VK_F10,Nil)
Local bSavKeyF11    := SetKey(VK_F11,Nil)
Local bWhile
Local cVariavel		:= ReadVar()
Local cChave		:= ""
Local cCadastro		:= ""
Local aArea			:= GetArea()
Local aAreaSA2		:= SA2->(GetArea())
Local aAreaSC7		:= SC7->(GetArea())
Local aCopia		:= aClone(aCols[1])
Local aStruSC7      := SC7->(dbStruct())
Local aF4For		:= {}
Local nF4For		:= 0
Local oOk			:= LoadBitMap(GetResources(), "LBOK")
Local oNo			:= LoadBitMap(GetResources(), "LBNO")
Local aButtons		:= { {'PESQUISA',{||A103VisuPC(aRecSC7[oListBox:nAt])},OemToAnsi(STR0019)} } //"Visualiza Pedido"
Local oDlg,oListBox,cListBox
Local cNomeFor		:= ''
Local aRecSC7		:= {}
Local lZeraCols		:= .T.
Local cItem			:= StrZero(1,Len(SD1->D1_ITEM))
Local aTitCampos    := {}
Local aConteudos    := {}
Local aUsCont       := {}
Local aUsTitu       := {}
Local bLine         := { || .T. }
Local cLine         := ""
Local lMa103F4I     := ExistBlock('MA103F4I')
Local lMa103F4H     := ExistBlock('MA103F4H')
Local nLoop         := 0
Local nX			:= 0
Local nI			:= 0
Local lMt103Vpc     := ExistBlock("MT103VPC")
Local lRet103Vpc    := .T.
Local lMt103Cpc		:= ExistBlock("MT103CPC")
Local lRetMt103Cpc  := .T.
Local lContinua     := .T.
Local lMoedaIgual	:= .T.
Local aMoedaAux		:= {}
Local cFiltraQry    := ""
Local lFiltraQry    := .F.
Local aPrvEnt		:= {}
Local lConsLojaAux	:= lConsLoja
Local lF1_PROVENT    := .F.
Local lC7_PROVENT	:= .F.
Local lRestNfe	:= SuperGetMV("MV_RESTNFE") == "S"
Local cFilSA2		:= xFilial("SA2")
Local cFilSC7		:= xFilial("SC7")

cPeT := LocxPET(43)
cPe	:=	LocxPE(43)
lFiltraQry := If(!Empty(cPe) .Or. !Empty(cPet),.T.,.F.)

DEFAULT lUsaFiscal	:= .T.
DEFAULT lIsRemito   := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf

If IsInCallStack("fINA100")
	lConsLoja:=!Empty(cLoja)
Endif

If lContinua

	If MaFisFound("NF") .Or. !lUsaFiscal
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aCols esta vazio, se o Tipo da Nota e'     ³
		//³ normal e se a rotina foi disparada pelo campo correto    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipo == "N"
			dbSelectArea("SA2")
			dbSetOrder(1)
			MsSeek(xFilial("SA2")+cA100For+cLoja)
			cNomeFor	:= SA2->A2_NOME

			#IFDEF TOP
				If lFiltraQry
					cFiltraQry	:= ""
					If !Empty(cPet)
						cFiltraQry	+=	ExecTemplate(cPet,.F.,.F.)
					EndIf
					If !Empty(cPe)
						cFiltraQry	+=	Iif(!Empty(cFiltraQry)," AND ","")+ExecBlock(cPe,.F.,.F.)
					EndIf
					If ValType(cFiltraQry) <> 'C'
						cFiltraQry	:=	''
					Endif
				EndIf

				dbSelectArea("SC7")
				If TcSrvType() <> "AS/400"
					lQuery    := .T.
					cAliasSC7 := "QRYSC7"

					cQuery := "SELECT SC7.*, R_E_C_N_O_ RECSC7 FROM "
					cQuery += RetSqlName("SC7") + " SC7 "
					cQuery += "WHERE "
					// cQuery += "C7_FILIAL = '"+xFilEnt(xFilial("SC7"))+"' AND " // ORIGINAL
					cQuery += "C7_FILENT = '"+xFilEnt(xFilial("SC7"))+"' AND "
					cQuery += "C7_FORNECE = '"+cA100For+"' AND "
					cQuery += "C7_TIPO <> 3 AND "
					If ( lConsLoja )
						cQuery += "C7_LOJA = '"+cLoja+"' AND "
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Filtra os Pedidos Bloqueados e Previstos.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cQuery += "C7_TPOP <> 'P' AND "
					If SuperGetMV("MV_RESTNFE") == "S"
						cQuery += "C7_CONAPRO <> 'B' AND "
					EndIf
					cQuery += "SC7.C7_ENCER='"+Space(Len(SC7->C7_ENCER))+"' AND "
					cQuery += "SC7.C7_RESIDUO='"+Space(Len(SC7->C7_RESIDUO))+"' AND "

					cQuery += "SC7.D_E_L_E_T_ = ' '"


				    If !Empty(cFiltraQry)
						cQuery += "AND "+cFiltraQry
					Else
						cQuery += " ORDER BY C7_NUM"
	      			EndIf
					cQuery := ChangeQuery(cQuery)

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC7,.T.,.T.)

					For nX := 1 To Len(aStruSC7)
						If aStruSC7[nX,2]<>"C"
							TcSetField(cAliasSC7,aStruSC7[nX,1],aStruSC7[nX,2],aStruSC7[nX,3],aStruSC7[nX,4])
						EndIf
					Next nX

					bWhile := {|| (cAliasSC7)->(!Eof())}

				Else
			#ENDIF

				dbSelectArea("SC7")
				dbSetOrder(9)
				If ( lConsLoja )
					cChave := cA100For+CLOJA
				Else
					cChave := cA100For
				EndIf
				MsSeek(xFilEnt(xFilial("SC7"))+cChave,.T.)

				bWhile := {|| (cAliasSC7)->(!Eof()) .And. xFilEnt(xFilial()) == (cAliasSC7)->C7_FILENT .And. ;
					cA100For == (cAliasSC7)->C7_FORNECE .And. ;
					IIf(lConsLoja,CLOJA==(cAliasSC7)->C7_LOJA,.T.)}

				#IFDEF TOP
				Endif
				#ENDIF


			While Eval(bWhile)

				#IFNDEF TOP
					If lFiltraQry
						cFiltraQry := ""
						cPet	:= LocxPEt(43)
						cFiltraQry += ExecTemplate(cPet,.F.,.F.)
						cPe	:= LocxPE(43)
						cFiltraQry += Iif(!Empty(cFiltraQry)," .AND. ","")+Execblock(cPe,.F.,.F.)
					Else
						cFiltraQry := "AlwaysTrue()"
					Endif
				#ELSE
					cFiltraQry := "AlwaysTrue()"
				#ENDIF

				If &(cFiltraQry)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica o Saldo do Pedido de Compra                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nSldPed := (cAliasSC7)->C7_QUANT-(cAliasSC7)->C7_QUJE-(cAliasSC7)->C7_QTDACLA
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se nao h  residuos, se possui saldo em abto e   ³
					//³ se esta liberado por alcadas se houver controle.         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lQuery
						If (lRestNfe .And. (cAliasSC7)->C7_CONAPRO == "B") .Or. ;
						   (cAliasSC7)->C7_TPOP == "P" .Or. !Empty((cAliasSC7)->C7_RESIDUO) .Or. (cAliasSC7)->C7_TIPO == 3
							dbSkip()
							Loop
						EndIf
                    Endif

					nF4For := aScan(aF4For,{|x|x[2]==(cAliasSC7)->C7_LOJA .And. x[3]==(cAliasSC7)->C7_NUM})

					If ( nF4For == 0 )

						aConteudos := {}
						aAdd(aConteudos, .F.) //-- 01
						aAdd(aConteudos, (cAliasSC7)->C7_LOJA) //-- 02
						aAdd(aConteudos, (cAliasSC7)->C7_NUM) //-- 03
						aAdd(aConteudos, DtoC((cAliasSC7)->C7_EMISSAO)) //-- 04
						aAdd(aConteudos, If((cAliasSC7)->C7_TIPO==2, 'AE', 'PC')) //-- 05
						aAdd(aConteudos, AllTrim(GetMV('MV_MOEDA' + AllTrim(Str(Max((cAliasSC7)->C7_MOEDA,1)))))) //-- 06
						If (cAliasSC7)->(FieldPos('C7_PROVENT')) > 0 //-- Soh adiciona o 7o elemento se o campo existir na base de dados
							aAdd(aConteudos, (cAliasSC7)->C7_PROVENT) //-- 07
						EndIf
						If (cAliasSC7)->(FieldPos('C7_CODMUN')) > 0 //-- Soh adiciona o 7o elemento se o campo existir na base de dados
							aAdd(aConteudos, (cAliasSC7)->C7_CODMUN) //-- 07
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ponto de Entrada para adicionar Colunas na consulta F4 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lMa103F4I
							If ValType(aUsCont:= ExecBlock('MA103F4I', .F., .F. )) == 'A'
								aEval(aUsCont, {|x| aAdd( aConteudos, x )})
							EndIf
						EndIf

						aAdd(aF4For , aConteudos)
						aAdd(aRecSC7, If(lQuery, (cAliasSC7)->RECSC7, Recno()))
					EndIf
				Endif
				(cAliasSC7)->(dbSkip())
			EndDo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exibe os dados na Tela                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( !Empty(aF4For) )

				aTitCampos := {}
				aAdd(aTitCampos, ' ') //-- 01
				aAdd(aTitCampos, OemToAnsi(STR0020)) //"Loja" //-- 02
				aAdd(aTitCampos, OemToAnsi(STR0021)) //"Pedido" //-- 03
				aAdd(aTitCampos, OemToAnsi(STR0022)) //"Emissao" //-- 04
				aAdd(aTitCampos, OemToAnsi(STR0023)) //"Origem" //-- 05
				aAdd(aTitCampos, OemToAnsi(STR0013)) //"Moeda" //-- 06
				If (cAliasSC7)->(FieldPos('C7_PROVENT')) > 0 //-- Soh adiciona o 7o elemento se o campo existir na base de dados
					aAdd(aTitCampos, AllTrim(RetTitle('C7_PROVENT'))) //"Moeda" //-- 07
				EndIf

				cLine := '{' //-- >>Inicio da String

				cLine += 'If(aF4For[oListBox:nAt, 01], oOk, oNo)' //-- 01
				cLine += ', aF4For[oListBox:nAT, 02]' //-- 02
				cLine += ', aF4For[oListBox:nAT, 03]' //-- 03
				cLine += ', aF4For[oListBox:nAT, 04]' //-- 04
				cLine += ', aF4For[oListBox:nAT, 05]' //-- 05
				cLine += ', aF4For[oListBox:nAT, 06]' //-- 06
				If (cAliasSC7)->(FieldPos('C7_PROVENT')) > 0 //-- Soh adiciona o 7o elemento se o campo existir na base de dados
					cLine += ', aF4For[oListBox:nAT, 07]' //-- 07
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada para definir os Titulos das Colunas adicionadas via ponto de entrada MA103F4I ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lMA103F4H
					If ValType(aUsTitu:=ExecBlock('MA103F4H', .F., .F. )) == 'A'
						For nLoop := 1 To Len( aUsTitu )
							aAdd(aTitCampos, aUsTitu[nLoop])
							cLine += ', aF4For[oListBox:nAT, ' + AllTrim( Str( nLoop + If((cAliasSC7)->(FieldPos('C7_PROVENT'))>0, 7, 6) ) ) + ']'
						Next nLoop
					EndIf
				EndIf

				cLine += ' }' //-- <<Final da String

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta dinamicamente o bline do CodeBlock                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				bLine := &( "{ || " + cLine + " }" )


				DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0024+" - <F5> ") Of oMainWnd PIXEL //"Selecionar Pedido de Compra"

				oListBox := TWBrowse():New( 27,4,243,80,,aTitCampos,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oListBox:SetArray(aF4For)
				oListBox:bLDblClick := { || aF4For[oListBox:nAt,1] := !aF4For[oListBox:nAt,1] }
				oListBox:bLine := bLine

				@ 15  ,4   SAY OemToAnsi(STR0025) Of oDlg PIXEL SIZE 47 ,9 //"Fornecedor"
				@ 14  ,35  MSGET cNomeFor PICTURE PesqPict('SA2','A2_NOME') When .F. Of oDlg PIXEL SIZE 120,9


				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||IIf(F4ForTOk(aF4For),(nOpc := 1,nF4For := oListBox:nAt,oDlg:End()),.F.)},{||(nOpc := 0,nF4For := oListBox:nAt,oDlg:End())},,aButtons)


				If ( nOpc == 1 )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//| Ponto de entrada para nao carregar no aCols os pedidos de compra selecionados    |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lMt103Cpc
						lRetMt103Cpc:=Execblock("MT103CPC",.F.,.F.,{})
						If ValType(lRetMt103Cpc)<>"L"
							lRetMt103Cpc:=.T.
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Monta Array somente com os pedidos selecionados para validacao da moedados pedidos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				    For nI := 1 To Len(aF4For)
				    	If aF4For[nI][1]
				    		AAdd(aMoedaAux,aF4For[nI])
				    	EndIf
				    Next nI

				    If lRetMt103Cpc
				    	lF1_PROVENT:= SF1->(FieldPos("F1_PROVENT")) > 0
				    	lC7_PROVENT:= SC7->(FieldPos("C7_PROVENT")) > 0
						For nx	:= 1 to Len(aF4For)
							If aF4For[nx][1]
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Posiciona Fornecedor                                     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								dbSelectArea("SA2")
								dbSetOrder(1)
								MsSeek(cFilSA2+cA100For+cLoja)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Posiciona Pedido de Compra                               ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								dbSelectArea("SC7")
								dbSetOrder(9)
								cSeek := ""
								cSeek += xFilEnt(cFilSC7)+cA100For
								cSeek += aF4For[nx][2]+aF4For[nx][3]
								MsSeek(cSeek)
								If lZeraCols
									aCols		:= {}
									lZeraCols	:= .F.
									MaFisClear()
								EndIf
								If lF1_PROVENT .And. lC7_PROVENT
									M->F1_PROVENT:= Iif(Len(aPrvEnt) > 1," ", SC7->C7_PROVENT)
								EndIf
								If cPaisLoc == "PTG"
									M->F1_LIQIMP:= SC7->C7_LIQIMP
								Endif

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Efetua a chamada do ponto de entrada (Ex. uso: Alterar Moeda)³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cPe	:= LocxPE(52)
								If !Empty(cPE)
									ExecBlock(cPE,.F.,.F.)
								EndIf

								dbSelectArea("SC7")
								dbSetOrder(14)

								While ( !Eof() .And. SC7->C7_FILENT+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_NUM==;
										cSeek )

									#IFNDEF TOP
										If lFiltraQry
											cFiltraQry := ""
											cPet := LocxPEt(43)
											cFiltraQry += ExecTemplate(cPet,.F.,.F.)
											cPe	:= LocxPE(43)
											cFiltraQry += Iif(!Empty(cPet)," AND ","")+Execblock(cPe,.F.,.F.)
										Else
											cFiltraQry := "AlwaysTrue()"
										Endif
									#ELSE
										cFiltraQry := "AlwaysTrue()"
									#ENDIF

									If &(cFiltraQry)
										nSldPed := SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA
										If (nSldPed > 0 .And. Empty(SC7->C7_RESIDUO) )
											LxA103SC7ToaCols(SC7->(RecNo()),,nSlDPed,cItem,,,lIsRemito)
											cItem := Soma1(cItem)
										EndIf
									Endif

									dbSelectArea("SC7")
									dbSkip()
								EndDo
							EndIf
						Next
					EndIf
					If lUsaFiscal
						Eval(bListRefresh)
						Eval(bDoRefresh)
					EndIf
				EndIf
			Else
				Help(" ",1,"A103F4")
			EndIf
		Else
			Help('   ',1,'A103TIPON')
		EndIf
	Else
		Help('   ',1,'A103CAB')
	EndIf

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integrida dos dados de Entrada                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	dbSelectArea(cAliasSC7)
	dbCloseArea()
	dbSelectArea("SC7")
Endif
SetKey(VK_F4,bSavSetKey)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt(.T.)

RestArea(aAreaSA2)
RestArea(aAreaSC7)
RestArea(aArea)
lConsLoja:=lConsLojaAux
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103ItemPC³ Autor ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela de importacao de Pedidos de Compra por Item.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103ItemPC()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103ItemPC(lUsaFiscal,aPedido)

Local cSeek       := ""
Local nOpca 	  := 0
Local aArea		  := GetArea()
Local aAreaSA2	  := SA2->(GetArea())
Local aAreaSC7	  := SC7->(GetArea())
Local aAreaSB1	  := SB1->(GetArea())
Local aStruSC7    := SC7->(dbStruct())
Local aCab        := {}
Local aCampos     := {}
Local aNew        := {}
Local aArrSldo	  := {}
Local aArrayF4	  := {}
Local aTamCab     := {}
Local aButtons	  := { {'PESQUISA',{||A103VisuPC(aArrSldo[oQual:nAt][2])},OemToAnsi(STR0019)} } //"Visualiza Pedido"
Local bSavSetKey  := SetKey(VK_F4,Nil)
Local bSavKeyF5   := SetKey(VK_F5,Nil)
Local bSavKeyF6   := SetKey(VK_F6,Nil)
Local bSavKeyF7   := SetKey(VK_F7,Nil)
Local bSavKeyF8   := SetKey(VK_F8,Nil)
Local bSavKeyF9   := SetKey(VK_F9,Nil)
Local bSavKeyF10  := SetKey(VK_F10,Nil)
Local bSavKeyF11  := SetKey(VK_F11,Nil)
Local nFreeQt     := 0
Local nPosPRD     := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_COD" })
Local nPosPDD     := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_PEDIDO" })
Local nPosITM     := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC" })
Local nPosQTD     := aScan(aHeader,{|x| Alltrim(x[2]) == "D1_QUANT" })
Local cVar        := aCols[n][nPosPrd]
Local cQuery      := ""
Local cAliasSC7   := "SC7"
Local cCpoObri    := ""
Local nSavQual
Local nPed        := 0
Local nX		  := 0
Local nAuxCNT	  := 0
Local nAuxNew
Local lMt103Vpc   :=ExistBlock("MT103VPC")
Local lMt100C7D   := ExistBlock("MT100C7D")
Local lMt100C7C   := ExistBlock("MT100C7C")
Local lContinua   := .T.
Local lQuery      := .F.
Local oQual
Local oDlg
Local bWhile
Local cFiltraQry    := ""
Local lFiltraQry    := .F.
Local lConsLojaAux	:= lConsLoja
Local lRestNfe	:= SuperGetMV("MV_RESTNFE") == "S"
Local cFilSB1	:= xFilial("SB1")

cPet := LocxPEt(43)
cPe  := LocxPE(43)
lFiltraQry := If(!Empty(cPe) .Or. !Empty(cPet),.T.,.F.)
DEFAULT lUsaFiscal:= .T.
DEFAULT aPedido	  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf

If IsInCallStack("fINA100")
	lConsLoja:=!Empty(cLoja)
Endif

If lContinua

	If MaFisFound('NF') .Or. !lUsaFiscal
		If cTipo == 'N'
			#IFDEF TOP

				If lFiltraQry
					cFiltraQry	:=	""
					cPet	:= LocxPEt(43)
					if !Empty(cPet)
						cFiltraQry	+=	ExecTemplate(cPet,.F.,.F.)
					Endif
					cPe	:= LocxPE(43)
					if !Empty(cPe)
						cFiltraQry	+= Iif(!Empty(cFiltraQry)," AND ","") + ExecBlock(cPe,.F.,.F.)
					Endif
					If ValType(cFiltraQry) <> 'C'
						cFiltraQry	:=	''
					Endif
				EndIf
				dbSelectArea("SC7")
				If TcSrvType() <> "AS/400"

					lQuery    := .T.
					cAliasSC7 := "QRYSC7"

					cQuery := "SELECT SC7.*, R_E_C_N_O_ RECSC7 FROM "
					cQuery += RetSqlName("SC7") + " SC7 "
					cQuery += "WHERE "
					cQuery += "C7_FILENT = '"+xFilEnt(xFilial("SC7"))+"' AND "
					cQuery += "C7_TIPO <> 3 AND "

					If Empty(cVar)
						If lConsLoja
							cQuery += "C7_FORNECE = '"+cA100For+"' AND "
							cQuery += "C7_LOJA = '"+cLoja+"' AND "
						Else
							cQuery += "C7_FORNECE = '"+cA100For+"' AND "
						Endif
					Else
						If lConsLoja
							cQuery += "C7_FORNECE = '"+cA100For+"' AND "
							cQuery += "C7_LOJA = '"+cLoja+"' AND "
							cQuery += "C7_PRODUTO = '"+cVar+"' AND "
						Else
							cQuery += "C7_FORNECE = '"+cA100For+"' AND "
							cQuery += "C7_PRODUTO = '"+cVar+"' AND "
						Endif
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Filtra os Pedidos Bloqueados e Previstos.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cQuery += "C7_TPOP <> 'P' AND "
					If lRestNfe
						cQuery += "C7_CONAPRO <> 'B' AND "
					EndIf
					cQuery += "SC7.C7_ENCER='"+Space(Len(SC7->C7_ENCER))+"' AND "
					cQuery += "SC7.C7_RESIDUO='"+Space(Len(SC7->C7_RESIDUO))+"' AND "

					cQuery += "SC7.D_E_L_E_T_ = ' '"

				    If !Empty(cFiltraQry)
						cQuery += "AND "+cFiltraQry
	      			EndIf
					cQuery := ChangeQuery(cQuery)

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC7,.T.,.T.)

					For nX := 1 To Len(aStruSC7)
						If aStruSC7[nX,2]<>"C"
							TcSetField(cAliasSC7,aStruSC7[nX,1],aStruSC7[nX,2],aStruSC7[nX,3],aStruSC7[nX,4])
						EndIf
					Next nX
					bWhile := {|| (cAliasSC7)->(!Eof())}
				Else
			#ENDIF
				If Empty(cVar)
					dbSelectArea("SC7")
					dbSetOrder(9)
					If lConsLoja
						cCond := "C7_FILENT+C7_FORNECE+C7_LOJA"
						cSeek := cA100For+cLoja
						MsSeek(xFilEnt(xFilial("SC7"))+cSeek)
					Else
						cCond := "C7_FILENT+C7_FORNECE"
						cSeek := cA100For
						MsSeek(xFilEnt(xFilial("SC7"))+cSeek)
					EndIf
				Else
					dbSelectArea("SC7")
					dbSetOrder(6)
					If lConsLoja
						cCond := "C7_FILENT+C7_PRODUTO+C7_FORNECE+C7_LOJA"
						cSeek := cVar+cA100For+cLoja
						MsSeek(xFilEnt(xFilial("SC7"))+cSeek)
					Else
						cCond := "C7_FILENT+C7_PRODUTO+C7_FORNECE"
						cSeek := cVar+cA100For
						MsSeek(xFilEnt(xFilial("SC7"))+cSeek)
					EndIf
				EndIf

				bWhile := {|| (cAliasSC7)->(!Eof()) .And. xFilEnt(cFilial)+cSeek == &(cCond)}

				#IFDEF TOP
				EndIf
				#ENDIF

			If Empty(cVar)
				cCpoObri := "C7_LOJA|C7_PRODUTO|C7_QUANT|C7_DESCRI|C7_TIPO|C7_LOCAL|C7_OBS"
			Else
				cCpoObri := "C7_LOJA|C7_QUANT|C7_DESCRI|C7_TIPO|C7_LOCAL|C7_OBS"
			Endif

			If (cAliasSC7)->(!Eof())

				dbSelectArea("SX3")
				dbSetOrder(2)
				MsSeek("C7_NUM")

				AAdd(aCab,x3Titulo())
				Aadd(aCampos,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_CONTEXT})
				aadd(aTamCab,CalcFieldSize(SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,X3Titulo()))

				dbSelectArea("SX3")
				dbSetOrder(1)
				MsSeek("SC7")
				While !Eof() .And. SX3->X3_ARQUIVO == "SC7"
					IF ( SX3->X3_BROWSE=="S".And.X3Uso(SX3->X3_USADO).And. AllTrim(SX3->X3_CAMPO)<>"C7_PRODUTO" .And. AllTrim(SX3->X3_CAMPO)<>"C7_NUM").Or.;
							(AllTrim(SX3->X3_CAMPO) $ cCpoObri)
						AAdd(aCab,x3Titulo())
						Aadd(aCampos,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_CONTEXT})
						aadd(aTamCab,CalcFieldSize(SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,X3Titulo()))
					EndIf
					dbSkip()
				Enddo


				dbSelectArea(cAliasSC7)
				While Eval(bWhile)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Filtra os Pedidos Bloqueados e Previstos.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lQuery
						If (lRestNfe .And. (cAliasSC7)->C7_CONAPRO == "B") .Or. ;
						   (cAliasSC7)->C7_TPOP == "P" .Or. !Empty((cAliasSC7)->C7_RESIDUO) .Or. (cAliasSC7)->C7_TIPO == 3
							dbSkip()
							Loop
						EndIf
                    Endif

					nFreeQT := 0
					nPed    := aScan(aPedido,{|x| x[1] = C7_NUM+C7_ITEM})

					nFreeQT -= If(nPed>0,aPedido[nPed,2],0)

					For nAuxCNT := 1 To Len( aCols )
						If (nAuxCNT # n) .And. ;
								(aCols[ nAuxCNT,nPosPRD ] == (cAliasSC7)->C7_PRODUTO) .And. ;
								(aCols[ nAuxCNT,nPosPDD ] == (cAliasSC7)->C7_NUM) .And. ;
								(aCols[ nAuxCNT,nPosITM ] == (cAliasSC7)->C7_ITEM) .And. ;
								!ATail( aCols[ nAuxCNT ] )
							nFreeQT += aCols[ nAuxCNT,nPosQTD ]
						EndIf
					Next

					#IFNDEF TOP
						If lFiltraQry
							cFiltraQry := ""
							cPet	:= LocxPEt(43)
							cFiltraQry += ExecTemplate(cPet,.F.,.F.)
							cPe	:= LocxPE(43)
							cFiltraQry += Iif(!Empty(cPet)," .AND. ","") + Execblock(cPe,.F.,.F.)
						Else
							cFiltraQry := "AlwaysTrue()"
						Endif
					#ELSE
						cFiltraQry := "AlwaysTrue()"
					#ENDIF

					If &(cFiltraQry)
						If ((nFreeQT := ((cAliasSC7)->C7_QUANT-(cAliasSC7)->C7_QUJE-(cAliasSC7)->C7_QTDACLA-nFreeQT)) > 0)
							Aadd(aArrayF4,Array(Len(aCampos)))
							For nX := 1 to Len(aCampos)

								If aCampos[nX][3] != "V"
									If aCampos[nX][2] == "N"
										If Alltrim(aCampos[nX][1]) == "C7_QUANT"
											aArrayF4[Len(aArrayF4)][nX] :=Transform(nFreeQt,PesqPict("SC7",aCampos[nX][1]))
										Else
											aArrayF4[Len(aArrayF4)][nX] := Transform((cAliasSC7)->(FieldGet(FieldPos(aCampos[nX][1]))),PesqPict("SC7",aCampos[nX][1]))
										Endif
									Else
										aArrayF4[Len(aArrayF4)][nX] := (cAliasSC7)->(FieldGet(FieldPos(aCampos[nX][1])))
									Endif
								Else
									aArrayF4[Len(aArrayF4)][nX] := CriaVar(aCampos[nX][1],.T.)
									If Alltrim(aCampos[nX][1]) == "C7_CODGRP"
										SB1->(dbSetOrder(1))
										SB1->(MsSeek(cFilSB1	+(cAliasSC7)->C7_PRODUTO))
										aArrayF4[Len(aArrayF4)][nX] := SB1->B1_GRUPO
									EndIf
									If Alltrim(aCampos[nX][1]) == "C7_CODITE"
										SB1->(dbSetOrder(1))
										SB1->(MsSeek(cFilSB1	+(cAliasSC7)->C7_PRODUTO))
										aArrayF4[Len(aArrayF4)][nX] := SB1->B1_CODITE
									EndIf
								Endif

							Next

							AAdd( aArrSldo,{nFreeQT,Iif(lQuery,(cAliasSC7)->RECSC7,RecNo())} )
							If lMT100C7D
								aNew := ExecBlock("MT100C7D", .f., .f., aArrayF4[Len(aArrayF4)])
								If ValType(aNew) = "A"
									aArrayF4[Len(aArrayF4)] := aNew
								EndIf
							EndIf
						EndIf
					Endif
					(cAliasSC7)->(dbSkip())
				EndDo

				If !Empty(aArrayF4)

					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE OemToAnsi(STR0042+" - <F6> ") Of oMainWnd PIXEL //"Selecionar Pedido de Compra ( por item )"

					If lMT100C7C
						aNew := ExecBlock("MT100C7C", .f., .f., aCab)
						If ValType(aNew) == "A"
							aCab := aNew
						EndIf
					EndIf

					oQual := TWBrowse():New( 29,4,243,76,,aCab,aTamCab,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
					oQual:SetArray(aArrayF4)
					oQual:bLine := { || aArrayF4[oQual:nAT] }
					OQual:nFreeze := 1

					If !Empty(cVar)
						@ 15  ,4   SAY OemToAnsi(STR0043) Of oDlg PIXEL SIZE 47 ,9 //"Produto"
						@ 14  ,30  MSGET cVar PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
					Else
						@ 15  ,4   SAY OemToAnsi(STR0044) Of oDlg PIXEL SIZE 120 ,9 //"Selecione o Pedido de Compra"
					EndIf


					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()},,aButtons)

					If nOpca == 1
						dbSelectArea("SC7")
						MsGoto(aArrSldo[nSavQual][2])

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Efetua a chamada do ponto de entrada (Ex. uso: Alterar Moeda)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cPe	:= LocxPE(52)
						If !Empty(cPE)
							ExecBlock(cPE,.F.,.F.)
						EndIf

						LxA103SC7ToaCols(aArrSldo[nSavQual][2],n,aArrSldo[nSavQual][1])
					EndIf
					If lUsaFiscal
						Eval(bListRefresh)
						Eval(bDoRefresh)
					EndIf
				Else
					Help(" ",1,"A103F4")
				EndIf
			Else
				Help(" ",1,"A103F4")
			EndIf
		Else
			Help('   ',1,'A103TIPON')
		EndIf
	Else
		Help('   ',1,'A103CAB')
	EndIf

Endif

If lQuery
	dbSelectArea(cAliasSC7)
	dbCloseArea()
	dbSelectArea("SC7")
Endif

SetKey(VK_F4,bSavSetKey)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt(.T.)

RestArea(aAreaSA2)
RestArea(aAreaSC7)
RestArea(aAreaSB1)
RestArea(aArea)
lConsLoja:=lConsLojaAux

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103SC7ToaCols³ Autor ³ Edson Maricate    ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os dados do Pedido no item especificado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Void A103SC7ToaCols(ExpN1,ExpC1)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Numero do registro do SC7                           ³±±
±±³          ³ExpN2 : Item da NF                                          ³±±
±±³          ³ExpN3 : Saldo do Pedido                                     ³±±
±±³          ³ExpC4 : Item a ser carregado no aCols ( D1_ITEM )           ³±±
±±³          ³ExpL5 : Indica se os dados da Pre-Nota devem ser preservados³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103SC7ToaCols(nRecSC7,nItem,nSalPed,cItem,lPreNota,aRateio,lIsRemito)

Local aArea		  := GetArea()
Local aAreaSC7	  := SC7->(GetArea())
Local aAreaSF4	  := SF4->(GetArea())
Local aAreaSB1	  := SB1->(GetArea())
Local aRefSC7     := MaFisSXRef("SC7")
Local nX          := 0
Local nCntFor	  := 0
Local nValItem	  := 0
Local nTaxaNf	  := 0
Local nTaxaPed	  := 0
Local nValDesc	  := 0
Local nValFret	  := 0
Local nValSegu	  := 0
Local nValDesp	  := 0
Local nDifPed	  := 0
Local nVlTotal	  := 0
Local lRateioPC   := SuperGetMv("MV_NFEDAPC")
Local cTipConv    := GetNewPar("MV_ALTTXNF",'1')
Local nPosQtd     := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QUANT"})
Local nPosQtd2    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QTSEGUM"})
Local nPosTes 	  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"})
Local nPosPed     := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_PEDIDO"})
Local nPosItPC    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMPC"})
Local nFirstItPC  := 0
Local aHeaderSDE  := {}
Local lMT103M     := .F.
Local lC7_PROVENT := .F.
Local lC7_CONCEPT := .F.
Local lC7_RATEIO  := .F.

Static nTD1_TOTAL  := 0
Static nTD1_VALDESC:= 0
Static nTD1_VALFRET:= 0
Static nTD1_VALSEGU:= 0
Static nTD1_VALDESP:= 0
Static nTD1_VUNIT  := 0
Static nTD1_BASE1  := 0
Static nTD1_BASE2  := 0
Static nTD1_BASE3  := 0
Static nTD1_BASE4  := 0
Static nTD1_BASE5  := 0
Static nTD1_VALI1  := 0
Static nTD1_VALI2  := 0
Static nTD1_VALI3  := 0
Static nTD1_VALI4  := 0
Static nTD1_VALI5  := 0

nTD1_TOTAL  := TamSX3('D1_TOTAL'  )[2]
nTD1_VALDESC:= TamSX3('D1_VALDESC')[2]
nTD1_VALFRET:= TamSX3('D1_VALFRE')[2]
nTD1_VALSEGU:= TamSX3('D1_SEGURO')[2]
nTD1_VALDESP:= TamSX3('D1_DESPESA')[2]
nTD1_VUNIT  := TamSX3("D1_VUNIT"  )[2]
nTD1_BASE1  := TamSX3("D1_BASIMP1")[2]
nTD1_BASE2  := TamSX3("D1_BASIMP2")[2]
nTD1_BASE3  := TamSX3("D1_BASIMP3")[2]
nTD1_BASE4  := TamSX3("D1_BASIMP4")[2]
nTD1_BASE5  := TamSX3("D1_BASIMP5")[2]
nTD1_VALI1  := TamSX3("D1_VALIMP1")[2]
nTD1_VALI2  := TamSX3("D1_VALIMP2")[2]
nTD1_VALI3  := TamSX3("D1_VALIMP3")[2]
nTD1_VALI4  := TamSX3("D1_VALIMP4")[2]
nTD1_VALI5  := TamSX3("D1_VALIMP5")[2]

DEFAULT lPreNota := .F.
DEFAULT lIsRemito:= .F.
DEFAULT aRateio  := {0,0,0}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do item                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nItem == Nil .Or. nItem > Len(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no aCols.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aCols,Array(Len(aHeader)+1))
	For nX := 1 to Len(aHeader)
		If Trim(aHeader[nX][2]) == "D1_ITEM"
			aCols[Len(aCols)][nX] 	:= IIF(cItem<>Nil,cItem,StrZero(1,Len(SD1->D1_ITEM)))
		ElseIf ( aHeader[nX][10] <> "V") .Or. Trim(aHeader[nX][2]) == "D1_ITEMMED"
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2],.T.)
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next nX
	nItem := Len(aCols)
EndIf

If !(Type('lLocxAuto') <> 'U' .And. lLocxAuto) .And. !(Type('l103Auto') <> 'U' .And. l103Auto)
	oGetDados:lNewLine:=.F.
EndIf

dbSelectArea("SC7")
MsGoto(nRecSC7)

dbSelectArea("SB1")
dbSetOrder(1)
MsSeek(xFilial("SB1")+SC7->C7_PRODUTO)

dbSelectArea("SF4")
dbSetOrder(1)
MsSeek(xFilial("SF4")+SC7->C7_TES)

// Tratamento para nao carregar novamente o valor das despesas acessorias
// para quando o item do pedido for quebrado em mais de um item na nota
If nPosPed > 0 .And. nPosItPC > 0
	nFirstItPC := aScan(aCols,{ |x| x[nPosPed] == SC7->C7_NUM .And. x[nPosItPC] == SC7->C7_ITEM .And. x[Len(aHeader)+1] == .F. })
EndIf

If SC7->(!Eof())
	cCondicao := SC7->C7_COND
	If MaFisFound()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia a Carga do item nas funcoes MATXFIS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaFisIniLoad(nItem)
		nTaxaNF		:= Iif(MaFisRet(,'NF_TXMOEDA')==0,Recmoeda(dDatabase,M->F1_MOEDA),MaFisRet(,'NF_TXMOEDA'))
		nTaxaPed	:= Iif(cTipConv=='1',Iif(SC7->C7_TXMOEDA=0,RecMoeda(SC7->C7_EMISSAO,SC7->C7_MOEDA),SC7->C7_TXMOEDA),RecMoeda(dDatabase,SC7->C7_MOEDA))
		nValItem:= xMoeda(LxA103CReaj(SC7->C7_REAJUST,lReajuste),SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VUNIT,nTaxaPed,nTaxaNF)
		For nX := 1 To Len(aRefSc7)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega os valores direto do SC7.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
			Case aRefSC7[nX][2] == "IT_QUANT"
				If !lPreNota
					MaFisLoad(aRefSc7[nX][2],nSalPed,nItem)
				EndIf
			Case aRefSc7[nX][2] == "IT_PRCUNI"
				If !lPreNota
					MaFisLoad(aRefSc7[nX][2],nValItem,nItem)
				EndIf
			Case aRefSc7[nX][2] == "IT_VALMERC"
				If !lPreNota
					MaFisLoad(aRefSc7[nX][2],NoRound(nSalPed*nValItem,nTD1_TOTAL),nItem)
				Endif
			Case aRefSc7[nX][2] == "IT_DESCONTO"
				If !lPreNota .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_DESCONTO") == 0 )
					If SC7->C7_QUJE > 0
						nValDesc:= NoRound( ( (SC7->C7_VLDESC * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALDESC)
					Else
						nValDesc:= SC7->C7_VLDESC
					EndIf
					MaFisLoad(aRefSc7[nX][2],xMoeda(nValDesc,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF) ,nItem)
				EndIf
			Case aRefSc7[nX][2] == "IT_SEGURO"
				If !lPreNota .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_SEGURO") == 0 )
					If SC7->C7_QUJE > 0
						nValSegu:= NoRound( ( (SC7->C7_SEGURO * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALSEGU)
					Else
						nValSegu:= SC7->C7_SEGURO
					EndIf
					MaFisLoad(aRefSc7[nX][2],xMoeda(nValSegu,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF) ,nItem)
				EndIf
			Case aRefSc7[nX][2] == "IT_DESPESA"
				If !lPreNota .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_DESPESA") == 0 )
					If SC7->C7_QUJE > 0
						nValDesp:= NoRound( ( (SC7->C7_DESPESA * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALDESP)
					Else
						nValDesp:= SC7->C7_DESPESA
					EndIf
					MaFisLoad(aRefSc7[nX][2],xMoeda(nValDesp,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF) ,nItem)
				EndIf
			Case aRefSc7[nX][2] == "IT_FRETE"
				If !lPreNota .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_FRETE") == 0 )
					If SC7->C7_QUJE > 0
						nValFret:= NoRound( ( (SC7->C7_VALFRE * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALFRET)
					Else
						nValFret:= SC7->C7_VALFRE
					EndIf
					MaFisLoad(aRefSc7[nX][2],xMoeda(nValFret,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF) ,nItem)
				EndIf
			Case aRefSc7[nX][2] == "IT_VALEMB"
				MaFisLoad(aRefSc7[nX][2],xMoeda( SC7->C7_VALEMB,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
			Case aRefSc7[nX][2] == "IT_VALIPI"
				MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_VALIPI,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
			Case aRefSc7[nX][2] == "IT_VALICM"
				MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_VALICM,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
			Case aRefSc7[nX][2] == "IT_BASEICM"
				MaFisLoad(aRefSc7[nX][2],xMoeda( SC7->C7_BASEICM,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
			Case aRefSc7[nX][2] == "IT_BASEIPI"
				MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_BASEIPI,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
			Case aRefSc7[nX][2] == "IT_SEGURO"
				If lRateioPC .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_SEGURO") == 0 )
					MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_SEGURO,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[1] +=xMoeda(SC7->C7_SEGURO,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )
				EndIf
			Case aRefSc7[nX][2] == "IT_DESPESA"
				If lRateioPC .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_DESPESA") == 0 )
					MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_DESPESA,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[2] +=xMoeda(SC7->C7_DESPESA,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )
				EndIf
			Case aRefSc7[nX][2] == "IT_FRETE"
				If lRateioPC .And. ( nFirstItPC == 0 .Or. MaFisRet(nFirstItPC,"IT_FRETE") == 0 )
					MaFisLoad(aRefSc7[nX][2],xMoeda( SC7->C7_VALFRE,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[3] +=xMoeda( SC7->C7_VALFRE,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )
				EndIf
			Case cPaisLoc == "PTG" .And. aRefSc7[nX][2] == "IT_DESNTRB"
				If lRateioPC
					MaFisLoad(aRefSc7[nX][2],xMoeda( SC7->C7_DESNTRB,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[3] +=xMoeda( SC7->C7_DESNTRB,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )
				EndIf
			Case cPaisLoc == "PTG" .And. aRefSc7[nX][2] == "IT_TARA"
				If lRateioPC
					MaFisLoad(aRefSc7[nX][2],xMoeda( SC7->C7_TARA,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[3] +=xMoeda( SC7->C7_TARA,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )
				EndIf
			OtherWise
				MaFisLoad(aRefSc7[nX][2],SC7->(FieldGet(FieldPos(aRefSc7[nX][1]))),nItem)
			EndCase
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o CF direto do SF4                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SC7->C7_TES)
			MaFisLoad("IT_CF",MaFisCFO(nItem,SF4->F4_CF),nItem)
		EndIf
		MaFisEndLoad(nItem)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os demais campos do Pedido                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	lC7_PROVENT 	:= SC7->(FieldPos("C7_PROVENT")) > 0
	lC7_CONCEPT 	:= SC7->(FieldPos("C7_CONCEPT")) > 0
	lC7_RATEIO	 	:= SC7->(FieldPos("C7_RATEIO"))  > 0
	For nCntFor := 1 To Len(aHeader)
		Do Case
		Case Trim(aHeader[nCntFor,2]) == "D1_COD"
			aCols[nItem,nCntFor] := SC7->C7_PRODUTO
		Case Trim(aHeader[nCntFor,2]) == "D1_TOTAL"
			If !lPreNota
				If SC7->C7_MOEDA == nMoedaNF .And. !Empty(SC7->C7_TXMOEDA)
					aCols[nItem,nCntFor] := NoRound(nSalPed*nValItem,nTD1_TOTAL)
				Else
					aCols[nItem,nCntFor] := NoRound(nSalPed*xMoeda( LxA103CReaj(SC7->C7_REAJUST,lReajuste),SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,Max(nTD1_VUNIT,nTD1_TOTAL),nTaxaPed,nTaxaNF),nTD1_TOTAL)
				EndIf
				// Verificacao para previnir diferenca de centavos
				If nTD1_TOTAL == 2
					nVlTotal := SC7->C7_TOTAL
					nDifPed  := 0.01
					If ABS(nVlTotal - aCols[nItem][nCntFor]) == nDifPed
						aCols[nItem][nCntFor] := nVlTotal
					EndIf
				EndIf
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_TES" .And. !Empty(SC7->C7_TES)
			aCols[nItem,nCntFor] := SC7->C7_TES
		Case Trim(aHeader[nCntFor,2]) == "D1_CF" .And. !Empty(SC7->C7_TES)
			aCols[nItem,nCntFor] := SF4->F4_CF
		Case Trim(aHeader[nCntFor,2]) == "D1_PEDIDO"
			aCols[nItem,nCntFor] := SC7->C7_NUM
		Case Trim(aHeader[nCntFor,2]) == "D1_QUANT"
			If !lPreNota
				aCols[nItem,nCntFor] := nSalPed
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_VUNIT"
			If !lPreNota
				If SC7->C7_MOEDA == nMoedaNF .And. !Empty(SC7->C7_TXMOEDA)
					aCols[nItem,nCntFor] := SC7->C7_PRECO
				Else
					aCols[nItem,nCntFor] := xMoeda(LxA103CReaj(SC7->C7_REAJUST,lReajuste),SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VUNIT,nTaxaPed,nTaxaNF)
				EndIf
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_REVISAO"
			aCols[nItem,nCntFor] := SC7->C7_REVISAO
		Case Trim(aHeader[nCntFor,2]) == "D1_ITEMPC"
			aCols[nItem,nCntFor] := SC7->C7_ITEM
		Case Trim(aHeader[nCntFor,2]) == "D1_GRADE"
			aCols[nItem,nCntFor] := SC7->C7_GRADE
		Case Trim(aHeader[nCntFor,2]) == "D1_ITEMGRD"
			aCols[nItem,nCntFor] := SC7->C7_ITEMGRD
		Case Trim(aHeader[nCntFor,2]) == "D1_LOCAL"
			aCols[nItem,nCntFor] := SC7->C7_LOCAL
		Case Trim(aHeader[nCntFor,2]) == "D1_CC"
			aCols[nItem,nCntFor] := SC7->C7_CC
		Case Trim(aHeader[nCntFor,2]) == "D1_ITEMCTA"			// Item Contabil
			aCols[nItem,nCntFor] := Iif( Empty(SC7->C7_ITEMCTA), SB1->B1_ITEMCC, SC7->C7_ITEMCTA )
		Case Trim(aHeader[nCntFor,2]) == "D1_CONTA"			// Conta Contabil
			aCols[nItem,nCntFor] := Iif( Empty(SC7->C7_CONTA), SB1->B1_CONTA, SC7->C7_CONTA )
		Case Trim(aHeader[nCntFor,2]) == "D1_CLVL"				// Classe de Valor
			aCols[nItem,nCntFor] := Iif( Empty(SC7->C7_CLVL), SB1->B1_CLVL, SC7->C7_CLVL )
		Case Trim(aHeader[nCntFor,2]) == "D1_UM"
			aCols[nItem,nCntFor] := SC7->C7_UM
		Case Trim(aHeader[nCntFor,2]) == "D1_SEGUM"
			aCols[nItem,nCntFor] := SC7->C7_SEGUM
		Case Trim(aHeader[nCntFor,2]) == "D1_QTSEGUM"
			If !lPreNota
				If SB1->B1_CONV <> 0
					aCols[nItem,nCntFor] := ConvUm(SB1->B1_COD,aCols[nItem][nPosQtd],aCols[nItem][nPosQtd2],2)
				ElseIf SC7->C7_QTSEGUM > 0
					// "Descobre" o fator de conversao utilizado, qdo. utiliza a 2A UM no pedido, mas B1_CONV = 0
					aCols[nItem,nCntFor] :=	(SC7->C7_QTSEGUM/SC7->C7_QUANT) * nSalPed
				Else
					aCols[nItem,nCntFor] := SC7->C7_QTSEGUM
				EndIf
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_DESC"
			If !lPreNota
				aCols[nItem,nCntFor] := SC7->C7_DESC
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_VALDESC"
			If !lPreNota
				If SC7->C7_QUJE > 0
					nValDesc:= NoRound( ( (SC7->C7_VLDESC * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALDESC)
				Else
					nValDesc:= SC7->C7_VLDESC
				EndIf
				aCols[nItem,nCntFor] :=xMoeda(nValDesc,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALDESC,nTaxaPed,nTaxaNF)
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_VALFRE"
			If !lPreNota
				If SC7->C7_QUJE > 0
					nValFret:= NoRound( ( (SC7->C7_VALFRE * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALFRET)
				Else
					nValFret:= SC7->C7_VALFRE
				EndIf
				aCols[nItem,nCntFor] :=xMoeda(nValFret,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALFRET,nTaxaPed,nTaxaNF)
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_SEGURO"
			If !lPreNota
				If SC7->C7_QUJE > 0
					nValSegu:= NoRound( ( (SC7->C7_SEGURO * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALSEGU)
				Else
					nValSegu:= SC7->C7_SEGURO
				EndIf
				aCols[nItem,nCntFor] :=xMoeda(nValSegu,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALSEGU,nTaxaPed,nTaxaNF)
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_DESPESA"
			If !lPreNota
				If SC7->C7_QUJE > 0
					nValDesp:= NoRound( ( (SC7->C7_DESPESA * (SC7->C7_QUANT-SC7->C7_QUJE) )/SC7->C7_QUANT  ),nTD1_VALDESP)
				Else
					nValDesp:= SC7->C7_DESPESA
				EndIf
				aCols[nItem,nCntFor] :=xMoeda(nValDesp,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALDESP,nTaxaPed,nTaxaNF)
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_CODGRP"
			aCols[nItem,nCntFor] := SB1->B1_GRUPO
		Case Trim(aHeader[nCntFor,2]) == "D1_CODITE"
			aCols[nItem,nCntFor] := SB1->B1_CODITE
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP1"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP1,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_BASE1,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP2"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP2,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_BASE2,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP3"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP3,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_BASE3,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP4"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP4,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_BASE4,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP5"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP5,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_BASE5,nTaxaPed,nTaxaNF)

		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP1"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP1,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALI1,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP2"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP2,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALI2,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP3"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP3,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALI3,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP4"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP4,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALI4,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP5"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP5,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,nTD1_VALI5,nTaxaPed,nTaxaNF)
		Case Trim(aHeader[nCntFor,2]) == "D1_PROVENT"
			If lC7_PROVENT
				aCols[nItem,nCntFor] := SC7->C7_PROVENT
			Endif
		Case Trim(aHeader[nCntFor,2]) == "D1_RATEIO"
			aCols[nItem,nCntFor] := IIf( lC7_RATEIO,SC7->C7_RATEIO,"")
		Case cPaisLoc=="EQU" .And. Trim(aHeader[nCntFor,2]) == "D1_CONCEPT"
			M->F1_NATUREZA:=SC7->C7_NATUREZA
			If lC7_CONCEPT
				aCols[nItem,nCntFor] := SC7->C7_CONCEPT
			Endif
		EndCase

	Next nCntFor

	// Atualiza o aRatCC com rateio do PC
	If FindFunction("RatPed2NF")
		aHeaderSDE:=HeaderSDE(aHeaderSDE)
		RatPed2NF(aHeaderSDE,@aRatCC,cItem,nRecSC7)
	EndIf

	// 1 - utilização a associação automática com o PMS
	// 2 - não utiliza a associação automática com o PMS

	// default: não utilizar a associação automatica
	If GetNewPar("MV_PMSIPC", 2) == 1
		PMS103IPC(nItem)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a chamada do ponto de entrada                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "MT103IPC" )
		lMT103M:=ExecBlock( "MT103IPC", .F., .F.,{nItem})
		If ValType(lMT103M)<>"L"
			lMT103M:=.F.
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizar os arrays do Fiscal (Matxfis)                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIsRemito
	// Para remitos nao e necessario calcular por TOTAL
	MaColsToFis(aHeader,aCols,nItem,"MT100",,,,.T.)
Else
	MaColsToFis(aHeader,aCols,nItem,"MT100",.T.)
	Eval(bDoRefresh) //Atualiza o folder financeiro.
	Eval(bListRefresh)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Produto possui TE Padrao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisFound()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua tratamento se a Tes do Acols será mantida  		 ³
	//³ ou Carregada através do Produto / Pedido                 |
	//| - Se não existir o Pe: MT103IPC não existir, carrega 	 ³
	//|   do Pedido / Cadastro                                   |
	//| - Se existir o Pe: MT103IPC                              |
	//|      .T. = Manter o aCols com o que foi carregado no PE  |
	//|            Mesmo assim se a Tes estiver vazia, faz a     |
	//|            carga do Pedido / Cadastro                    |
	//|      .F. = Carregar do Pedido / Cadastro.      			 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMT103M
		If Empty(aCols[nItem][nPosTes])
			lMT103M:=.F.
		Else
			MaFisAlt("IT_TES",aCols[nItem][nPosTes],nItem)
			MaFisToCols(aHeader,aCols,IIf(lIsRemito,Len(aCols),Nil),"MT100")
		EndIf
	EndIf

	If !lMT103M
		Do Case
			Case Empty(SC7->C7_TES) .And. !Empty(RetFldProd(SB1->B1_COD,"B1_TE"))
				MaFisAlt("IT_TES",RetFldProd(SB1->B1_COD,"B1_TE"),nItem)
				MaFisToCols(aHeader,aCols,IIf(lIsRemito,Len(aCols),Nil),"MT100")
			Case !Empty(SC7->C7_TES)
				MaFisAlt("IT_TES",SC7->C7_TES,nItem)
				MaFisToCols(aHeader,aCols,IIf(lIsRemito,Len(aCols),Nil),"MT100")
		EndCase
	EndIf
EndIf
RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSC7)
RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxA103NFORI³ Autor ³ Edson Maricate      ³ Data ³16.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a chamada da Tela de Consulta a NF original            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103NFORI()

Local bSavKeyF4 := SetKey(VK_F4,Nil)
Local bSavKeyF5 := SetKey(VK_F5,Nil)
Local bSavKeyF6 := SetKey(VK_F6,Nil)
Local bSavKeyF7 := SetKey(VK_F7,Nil)
Local bSavKeyF8 := SetKey(VK_F8,Nil)
Local bSavKeyF9 := SetKey(VK_F9,Nil)
Local bSavKeyF10:= SetKey(VK_F10,Nil)
Local bSavKeyF11:= SetKey(VK_F11,Nil)
Local nPosCod	:= aScan(aHeader,{|x| AllTrim(x[2])=='D1_COD'})
Local nPosLocal := aScan(aHeader,{|x| AllTrim(x[2])=='D1_LOCAL'})
Local nPosTes	:= aScan(aHeader,{|x| AllTrim(x[2])=='D1_TES'})
Local nPLocal	:= aScan(aHeader,{|x| AllTrim(x[2])=='D1_LOCAL'})
Local nRecSD1   := 0
Local nRecSD2   := 0
Local lContinua := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf

If lContinua

	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+aCols[n][nPosTes])

	If MaFisFound("NF") .And. Empty(Readvar())
		Do Case
		Case cTipo =="D" .And. (SF4->(EOF()) .Or. SF4->F4_PODER3=="N")
			If F4NFORI(,,"M->D1_NFORI",cA100For,cLoja,aCols[n][nPosCod],"A100",aCols[n][nPLocal],@nRecSD2)
				LxA103SD2ToaCols(nRecSD2,n)
			EndIf
		Case cTipo$"CPI"
			If F4COMPL(,,,cA100For,cLoja,aCols[n][nPosCod],"A100",@nRecSD1,"M->D1_NFORI")
				LxA103SD1ToaCols(nRecSD1,n)
			EndIf
		Case cTipo$"NB" .And. SF4->F4_PODER3=="D"
			If cPaisLoc=="BRA"
				If F4Poder3(aCols[n][nPosCod],aCols[n][nPosLocal],cTipo,"E",cA100For,cLoja,@nRecSD2,SF4->F4_ESTOQUE)
					LxA103SD2ToaCols(nRecSD2,n)
				EndIf
			Else
				If A440F4("SB6",aCols[n][nPosCod],aCols[n][nPosLocal],"B6_PRODUTO","E",cA100For,cLoja,.F.,.F.,@nRecSD2,IIF(cTipo=="N","F","C")) > 0
					LxA103SD2ToaCols(nRecSD2,n)
				EndIf
			EndIf
		OtherWise
			If Empty(aCols[n][nPosCod]) .Or. Empty(aCols[n][nPosTes])
				Help('   ',1,'A103TPNFOR')
			ElseIf cTipo == "D" .And. SF4->F4_PODER3 <> "N"
				Help('   ',1,'A103TESNFD')
			ElseIf cTipo$"NB" .And. SF4->F4_PODER3 <> "D"
				Help('   ',1,'A103TESNFB')
			EndIf
		EndCase
	Else
		Help('   ',1,'A103CAB')
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PNEUAC - Ponto de Entrada,gravar na coluna Lote o numero baseado na nf Original       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("PNEU002")
		ExecBlock("PNEU002",.F.,.F.)
	EndIf

Endif

SetKey(VK_F4,bSavKeyF4)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt(.T.)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103SD2ToaC³ Autor ³ Edson Maricate       ³ Data ³24.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao do acols com base no item de saida ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A103SD2ToAc(ExpN1,Expn2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Registro do item de saida                          ³±±
±±³          ³ ExpN2 = Item do Acols                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103SD2ToaCols(nRecSD2,nItem)

Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
Local nProvEnt	:= aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "PROVENT"})
Local nVUnit	:= aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "VUNIT"})
Local nTotal := aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "TOTAL"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿

//³ Posiciona na item da Nota Original          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SD2")
If nRecSD2 <> 0
	MsGoto(nRecSD2)
EndIf

DbSelectArea("SF2")
DbSetOrder(1)
MsSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ REMITO DEV.SIMBOLICA: Converte valor caso moeda divergir com doc. origem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc<>"BRA" .And. cTipo == "B" .And. nVunit > 0 .And. SF2->F2_MOEDA <> M->F1_MOEDA
	aCols[n,nVunit] := xMoeda(SD2->D2_PRCVEN,SF2->F2_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF2->F2_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dispara o ponto para cada item da NF        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "MT103INF" )
	ExecBlock( "MT103INF", .F., .F., { nItem } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Funcao Fiscal                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaColsToFis(aHeader,aCols,nItem,"MT100",.F.)
If cPaisLoc == "ARG" .And. nProvEnt > 0
	MaFisAlt("IT_PROVENT",aCols[n,nProvEnt],nItem)
Endif
MaFisAlt("IT_RECORI",nRecSD2,nItem)
MaFisAlt("NF_UFORIGEM",SF2->F2_EST)
Eval(bDoRefresh) //Atualiza o folder financeiro.
Eval(bListRefresh)

//Si es Argentina y es un remito de devolución con un remito de venta como documento origen y que la variable MV_DESCSAI="2"
//se toman los valores de los campos D2_PRCVEN y D2_TOTAL. 
If cPaisLoc == "ARG" .And. cTipo == "D" .And. ALLTRIM(SF2->F2_ESPECIE) == "RFN" .And. SuperGetMv("MV_DESCSAI",,"1") == "2" .And. ALLTRIM(M->F1_ESPECIE) == "RFD"
	aCols[n,nVUnit] := xMoeda(SD2->D2_PRCVEN, SF2->F2_MOEDA, MAFISRET(, 'NF_MOEDA'), dDataBase, , SF2->F2_TXMOEDA, MAFISRET(, 'NF_TXMOEDA'))
	aCols[n,nTotal] := xMoeda(SD2->D2_TOTAL, SF2->F2_MOEDA, MAFISRET(, 'NF_MOEDA'), dDataBase, , SF2->F2_TXMOEDA, MAFISRET(,'NF_TXMOEDA'))
EndIf

RestArea(aArea)
RestArea(aAreaSD2)
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a103SD1ToaCols³ Autor ³ Edson Maricate    ³ Data ³ 01.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche os dados da NF de Complemento na Funcao Fiscal.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103SD1ToaCols(nRecSD1,nItem)

Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local nValorTotal:= aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) == "TOTAL"})
Local nValorUnit := aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "PRCVEN|VUNIT"})
Local nQuant	 := aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) == "QUANT"})
Local nValorDesc := aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) == "DESCON" .Or. AllTrim(Subs(x[2],4)) == "VALDESC"})
Local nProvEnt   := aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "PROVENT"})
Local nPosTes    := aScan(aHeader,{|x| AllTrim(x[2]) == "D2_TES"})
Local cPe74		 := LocxPE(74)
Local lAltProv	 := .F.

DbSelectArea("SD1")

If nRecSD1 <> 0
	MsGoto(nRecSD1)
	//Obtem a TES padrao de Devolução
	DbSelectArea("SF4")
	DbSetOrder(1)
	MsSeek(xFilial("SF4")+SD1->D1_TES)
	If !Eof() .And. !Empty(F4_TESDV) .And. nPosTes>0
		aCols[n,nPosTes]:=F4_TESDV
		MaFisAlt("IT_TES",aCols[n][nPosTes],n)
	EndIf
	DbSelectArea("SD1")
EndIf

DbSelectArea("SF1")
DbSetOrder(1)
MsSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dispara o ponto para cada item da NF        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "MT103INF" )
	ExecBlock( "MT103INF", .F., .F., { nItem } )
EndIf

MaFisIniLoad(nItem)

If cPaisLoc == "ARG" .And. nProvEnt <> 0
	MaFisLoad("IT_PROVENT",aCols[n,nProvEnt],nItem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada p/ permitir alterar a provincia de entrega do cabecalho c/ a prov. da NF Original ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cPe74)
		lAltProv := ExecBlock(cPE74,.F.,.F.)
		If ValType(lAltProv) <> "L"
			lAltProv := .F.
		EndIf
		If lAltProv .And. M->F2_PROVENT <> SF1->F1_PROVENT
			M->F2_PROVENT := SF1->F1_PROVENT
			MaFisAlt("NF_PROVENT",SF1->F1_PROVENT)
		EndIf
	EndIf
Endif
MaFisLoad("IT_NFORI",SD1->D1_DOC,nItem)
MaFisLoad("IT_SERORI",SD1->D1_SERIE,nItem)
MaFisLoad("IT_RECORI",nRecSD1,nItem)
MaFisLoad("IT_QUANT",aCols[n,nQuant],nItem)
MaFisLoad("IT_PRCUNI",aCols[n,nValorUnit],nItem)
//Apenas ira passar aqui se for form. Prop = N e importar a nota por doc. original
//o desconto do doc original tem conceito diferente de descont de credito por isso deve ser sempre 0
MaFisLoad("IT_DESCONTO",0,nItem)
MaFisEndLoad(nItem)
MaFisRef("IT_VALMERC","MT100",aCols[n,nValorTotal])

Eval(bDoRefresh) //Atualiza o folder financeiro.
Eval(bListRefresh)
ModxAtuObj()

RestArea(aArea)
RestArea(aAreaSD1)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103AtuSE2³ Autor ³ Edson Maricate        ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de integracao com o modulo financeiro                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Codigo de operacao                                    ³±±
±±³          ³       [1] Inclusao de Titulos                               ³±±
±±³          ³       [2] Exclusao de Titulos                               ³±±
±±³          ³ExpA2: Array com os recnos dos titulos financeiros. Utilizado³±±
±±³          ³       somente na exclusao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a integracao entre o   ³±±
±±³          ³documento de entrada e os titulos financeiros.               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103SE2(nOpc,aRecSE2)

Local aArea     := GetArea()
Local aRetIrrf  := {}
Local cPrefixo  := SF1->F1_PREFIXO
Local cNatureza	:= MaFisRet(,"NF_NATUREZA")
Local nValDup   := 0
Local nIrrf		:= MaFisRet(,"NF_VALIRR")
Local nItmIrrf  := 0
Local nResIrrf  := 0
Local nVlrIrrf  := 0
Local nVlrInss  := 0
Local nVlrIss   := 0
Local nValInss	:= MaFisRet(,"NF_VALINS")
Local nItmInss	:= 0
Local nResInss  := 0
Local nValIss	:= MaFisRet(,"NF_VALISS")
Local nItmIss	:= 0
Local nResIss   :=0
Local nDifTam 	:= TamSX3("F1_DOC")[1] - 6
Local nTamData 	:= IIF(__SetCentury(),10,8)
Local nX        := 0
Local cFilSED	:= xFilial("SED")
Local cFilSE2	:= xFilial("SE2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o prefixo do titulo a ser gerado                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cPrefixo).And.!Empty(SuperGetMV("MV_2DUPREF"))
	cPrefixo := &(SuperGetMV("MV_2DUPREF"))
	cPrefixo := If(Empty(cPrefixo),CriaVar("SE2->E2_PREFIXO"),cPrefixo)
	cPrefixo += Space(Len(SE2->E2_PREFIXO) - Len(cPrefixo))
EndIf
If nOpc == 1
	If cPaisLoc == 'BRA'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Distribuicao do valor do ISS entre as parcelas a serem geradas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nItmISS := NoRound( ( nValIss/Len( aDupl ) ),2,@nResISS,18)
		If ( nResISS > 0.01 )
			nItmISS += NoRound(nResISS,2)
			nResISS -= NoRound(nResISS,2)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Distribuicao do valor de IRF entre as parcelas a serem geradas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nItmIrrf := NoRound((nIrrf/Len(aDupl)),2,@nResIRRF,18)
		If ( nResIRRF > 0.01 )
			nItmIrrf += NoRound(nResIRRF,2)
			nResIRRF -= NoRound(nResIRRF,2)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Distribuicao do valor do INS entre as parcelas a serem geradas    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nItmInss := NoRound((nValInss/Len(aDupl)),2,@nResInss,18)
		If ( nResInss > 0.01 )
			nItmInss += NoRound(nResInss,2)
			nResInss -= NoRound(nResInss,2)
		EndIf
	EndIf
	For nx := 1 to Len(aDupl)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recupera os valores do Array de duplicatas                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc <> "BRA"
			nValDup := DesTrans(Extrae(aDupl[nx],5))-nValFun
		Else
			nValDup := DesTrans(Subs(aDupl[nx],28+nDifTam,20))-nValFun
			If nx == Len(aDupl) .And. Len(aDupl) <> 1
				nItmIrrf := Abs(Round(nIrrf - nVlrIrrf,2))
				nItmIss  := Abs(Round(nValISS - nVlrIss ,2))
				nItmInss := Abs(Round(nValINSS - nVlrInss,2))
			EndIf
		EndIf
		If nValDup > 0
			dbSelectArea("SED")
			MsSeek(cFilSED+cNatureza)
			dbSelectArea("SE2")
			RecLock("SE2",.T.)
			SE2->E2_FILIAL		:= cFilSE2
			SE2->E2_PREFIXO	:= cPrefixo
			SE2->E2_NUM 	:= cNFiscal
			SE2->E2_TIPO	:= MVNOTAFIS
			SE2->E2_NATUREZ := cNatureza
			SE2->E2_EMISSAO		:= dDEmissao
			SE2->E2_EMIS1		:= dDataBase
			SE2->E2_FORNECE		:= SA2->A2_COD
			SE2->E2_LOJA		:= SA2->A2_LOJA
			SE2->E2_NOMFOR		:= SA2->A2_NREDUZ
			SE2->E2_MOEDA		:= nMoedaCor
			SE2->E2_LA			:= "S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para grava‡„o dos campos exclusivos  ³
			//³ para o Brasil.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³  Ponto de entrada para recalculo do IRRF e ISS  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (ExistBlock("MT100IR"))
					aRetIrrf := ExecBlock( "MT100IR",.F.,.F., {nItmIRRF,nValDup,nx} )
					If ValType(aRetIrrf)  == "N"
						nItmIRRF := aRetIrrf
					EndIf
					If ValType(aRetIrrf)  == "A"
						nItmIRRF := aRetIrrf[1]
						nItmIss  := aRetIrrf[2]
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³       Grava o valor do IRRF no titulo           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  nIrrf > 0
					SE2->E2_IRRF := Abs(nItmIrrf)
					nValDup -= SE2->E2_IRRF
					nVlrIrrf+= SE2->E2_IRRF
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³       Grava o valor do INSS no titulo           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nValInss > 0
					If ExistBlock("MT100INS")
						nItmInss := ExecBlock( "MT100INS",.F.,.F., {nItmInss} )
					EndIf
					SE2->E2_INSS  := Abs(nItmInss)
					nValDup       -= SE2->E2_INSS
					nVlrINSS      += SE2->E2_INSS
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³       Grava o valor do ISS  no titulo           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nValIss > 0
					SE2->E2_ISS := Abs(nItmIss)
					nValDup 	-= SE2->E2_ISS
					nVlrISS 	+= SE2->E2_ISS
				EndIf
			EndIf
			If cPaisLoc <> "BRA"
				SE2->E2_PARCELA := AllTrim(Extrae(aDupl[nx],3))
				SE2->E2_VENCORI := Ctod(Extrae(aDupl[nx],4))
				SE2->E2_VENCTO  := Ctod(Extrae(aDupl[nx],4))
				SE2->E2_VENCREA := DataValida(Ctod(Extrae(aDupl[nx],4)),.T.)
				SE2->E2_VALOR   := nValDup
				SE2->E2_SALDO   := nValDup
			Else
				SE2->E2_PARCELA := Subs(aDupl[nx],13+nDifTam,1)
				SE2->E2_VENCORI := Ctod(Subs(aDupl[nx],16+nDifTam,nTamData))
				SE2->E2_VENCTO  := Ctod(Subs(aDupl[nx],16+nDifTam,nTamData))
				SE2->E2_VENCREA := DataValida(Ctod(Subs(aDupl[nx],16+nDifTam,nTamData)),.T.)
				SE2->E2_VALOR   := nValDup
				SE2->E2_SALDO   := nValDup
				SE2->E2_NATUREZ := cNatureza
			EndIf
			FaAvalSE2(1,"MatA100",(nx==1),nIrrf)
			SE2->E2_VLCRUZ := Round( xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMIS1), MsDecimais(1) )
			If (Existblock("MT100GE2"))
				ExecBlock("MT100GE2",.F.,.F.)
			EndIf
			nValFun	:= 0
		EndIf
	Next nx
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos a pagar                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFAULT aRecSE2 := {}
	For nX := 1 To Len(aRecSE2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos financeiros                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE2")
		MsGoto(aRecSE2[nX])

		If (Existblock("M103DSE2"))
			ExecBlock("M103DSE2",.F.,.F.)
		EndIf

		RecLock('SE2',.F.)
		dbDelete()
		FaAvalSE2(2,"MatA100")
		FaAvalSE2(3,"MatA100")
	Next nX
EndIf
RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103AtuSD2³ Rev.  ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza valores referentes a devolucao de mercadorias      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103AtuSD2(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Item                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103,A103Grava()                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103SD2(nOpc,nItem,aPedPV,cTipNota)

Local nRecSD2		:= MaFisRet(nItem,"IT_RECORI")
Local nPosGeraPV	:= aScan(aHeader,{|x| AllTrim(x[2]) == 'D1_GERAPV' })
Local cSeekSD2		:= ""
Local cCliPad    := SuperGetMv("MV_CLIPAD")
Local cLojPad    := SuperGetMv("MV_LOJAPAD")
Local lCliPad    := !(Empty(cCliPad) .Or. Empty(cLojPad))
Local lAtuSal    := .F.

DEFAULT cTipNota	:=	cTipo

If nOpc == 1
	If cTipNota == "D"
		If !Empty(SD1->D1_NFORI) .And. nRecSD2 <> Nil
			dbSelectArea("SD2")
			MsGoto(nRecSD2)
			RecLock("SD2",.F.)
			SD2->D2_QTDEDEV	:= SD2->D2_QTDEDEV + SD1->D1_QUANT
			SD2->D2_VALDEV	:= SD2->D2_VALDEV  + SD1->D1_TOTAL
		EndIf
		If nPosGeraPV > 0 .And. ;
				aCols[nItem][nPosGeraPV] == "S"
			aAdd(aPedPV,{	SD1->D1_SERIORI,;
				SD1->D1_NFORI ,;
				SD1->D1_ITEMORI,;
				SD1->D1_FORNECE+SD1->D1_LOJA,;
				SD1->D1_QUANT ,;
				SD1->(Recno()) })
		EndIf
	EndIf
Else
	If cTipNota == "D" .And. !Empty(SD1->D1_NFORI) .And. !Empty(SD1->D1_ITEMORI)
		dbSelectArea("SD2")
		dbSetOrder(3)
      //1o. Pesquisa a nota fiscal original para cliente padrao
      lAtuSal := (lCliPad .And. MsSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+cCliPad+cLojPad+SD1->D1_COD+SD1->D1_ITEMORI))
		//Senão encontrar cliente padrao pesquisa o cliente da nota fiscal de devolução
		lAtuSal := IIf(!lAtuSal,MsSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD+SD1->D1_ITEMORI),lAtuSal)
		If lAtuSal
			RecLock("SD2",.F.)
			Replace D2_QTDEDEV With IIf( D2_QTDEDEV - SD1->D1_QUANT > 0 , D2_QTDEDEV - SD1->D1_QUANT , 0 )
			Replace D2_VALDEV  With IIf( D2_VALDEV  - SD1->D1_TOTAL > 0 , D2_VALDEV  - SD1->D1_TOTAL , 0 )
			MsUnlock()
		EndIf

		If cPaisLoc <> "BRA"   //SOMENTE LOCALIZACOES
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Estorna tambem os campos QTDEDEV e VALDEV das notas ou remitos associados        ³
			//³aa nota ou remito original aqui posicionado.                                     ³
			//³Isso garante que futuras notas de credito ou remitos de devolucao considerem o   ³
			//³saldo a devolver corretamente.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If "MATA462" $ Funname()
				// Pesquisa pela nota gerada pelo remito original
				cSeekSD2 := SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_ITEM
				DBSelectArea("SD2")
				DBSetOrder(9)
				If MsSeek(xFilial("SD2")+cSeekSD2 ,.F.)
					RecLock("SD2", .F.)
					SD2->D2_QTDEDEV := Max(0,SD2->D2_QTDEDEV-SD1->D1_QUANT)
					SD2->D2_VALDEV  := Max(0,SD2->D2_VALDEV-SD1->D1_TOTAL)
					MsUnlock()
				EndIf
			Elseif "MATA465" $ Funname()
				// Pesquisa, se houver, o remito vinculado aa nota original
				If !Empty( SD2->D2_REMITO + SD2->D2_SERIREM )
					cSeekSD2 := SD2->D2_REMITO+SD2->D2_SERIREM+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD+SD2->D2_ITEMREM
					DBSelectArea("SD2")
					DBSetOrder(3)
					If MsSeek(xFilial("SD2")+cSeekSD2 ,.F.)
						RecLock("SD2", .F.)
						SD2->D2_QTDEDEV := Max(0,SD2->D2_QTDEDEV-SD1->D1_QUANT)
						SD2->D2_VALDEV  := Max(0,SD2->D2_VALDEV-SD1->D1_TOTAL)
						MsUnlock()
					EndIf
				EndIf
			EndIf
		EndIf

	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103EstRE5³ Autor ³ Edson Maricate        ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera registro no SD3, Estorno Apropriacao Direta na Op DE5 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lxa103EstRE5()
Local aArea		:= GetArea()
Local aAreaSD4	:= SD4->(GetArea())
Local aAreaSB2	:= SB2->(GetArea())
Local lEofSD3
Local nQuant

dbSelectArea("SD3")
dbSetOrder(4)
MsSeek(xFilial("SD3")+SD1->D1_NUMSEQ)
While !Eof() .And. SD3->D3_CF # "RE5" .And. SD3->D3_NUMSEQ == SD1->D1_NUMSEQ
	dbSkip()
End

lEofSD3 := IIF(SD3->D3_NUMSEQ # SD1->D1_NUMSEQ,.t.,.f.)

If !lEofSD3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera requisicao automatica               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SD3",.F.)
	Replace  D3_ESTORNO With "S"
	RecLock("SD3",.T.)
	Replace D3_FILIAL  With xFilial("SD3")
	Replace D3_COD     With SD1->D1_COD
	Replace	D3_QUANT   With SD1->D1_QUANT
	Replace D3_TM      With "499"
	Replace	D3_OP      With SD1->D1_OP
	Replace D3_Local   With SD1->D1_LOCAL
	Replace	D3_DOC     With SD1->D1_DOC
	Replace D3_EMISSAO With SD1->D1_DTDIGIT
	Replace	D3_NUMSEQ  With SD1->D1_NUMSEQ
	Replace D3_UM      With SD1->D1_UM
	Replace	D3_GRUPO   With SD1->D1_GRUPO
	Replace D3_TIPO    With SD1->D1_TP
	Replace D3_SEGUM   With SD1->D1_SEGUM
	Replace D3_CONTA   With SD1->D1_CONTA
	Replace D3_CF      With "DE5"
	Replace D3_QTSEGUM With SD1->D1_QTSEGUM
	Replace D3_USUARIO With SubStr(cUsuario,7,15)
	Replace D3_CUSTO1  With SD1->D1_CUSTO
	Replace D3_CUSTO2  With SD1->D1_CUSTO2
	Replace D3_CUSTO3  With SD1->D1_CUSTO3
	Replace D3_CUSTO4  With SD1->D1_CUSTO4
	Replace D3_CUSTO5  With SD1->D1_CUSTO5
	Replace D3_ESTORNO With "S"

	SC2->(dbSetOrder(1))
	If SC2->(MsSeek(xFilial("SC2")+SD1->D1_OP))
		Replace	D3_CC 		With SC2->C2_CC
		Replace	D3_ITEMCTA	With SC2->C2_ITEMCTA
		Replace	D3_CLVL		With SC2->C2_CLVL
	EndIf

	dbSelectArea("SD4")
	dbSetOrder(1)
	If MsSeek(xFilial("SD4")+SD1->D1_COD+SD1->D1_OP)
		nQuant := IIf(SD4->D4_QTDEORI - SD4->D4_QUANT < SD1->D1_QUANT,SD4->D4_QTDEORI - SD4->D4_QUANT,SD1->D1_QUANT)
		RecLock("SD4",.f.)
		Replace SD4->D4_QUANT   With SD4->D4_QUANT + nQuant
		Replace SD4->D4_QTSEGUM With SD4->D4_QTSEGUM + ConvUM(SD4->D4_COD, nQuant, 0, 2)
	EndIf

	dbSelectArea("SB2")
	RecLock("SB2",.F.)
	nQuant := IIf(nQuant==NIL,SD1->D1_QUANT,nQuant)
	Replace B2_QEMP  With B2_QEMP + nQuant
	Replace B2_QEMP2 With B2_QEMP2 + ConvUM(SB2->B2_COD, nQuant, 0, 2)

	B2AtuComD3({SD3->D3_CUSTO1,SD3->D3_CUSTO2,SD3->D3_CUSTO3,SD3->D3_CUSTO4,SD3->D3_CUSTO5})
	C2AtuComD3({SD3->D3_CUSTO1,SD3->D3_CUSTO2,SD3->D3_CUSTO3,SD3->D3_CUSTO4,SD3->D3_CUSTO5})
EndIf


RestArea(aAreaSB2)
RestArea(aAreaSD4)
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103AtuSB2³ Autor ³ Edson Maricate        ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o arquivo de saldos em estoque SB2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103AtuSB2()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1  :=  nOpc  1 ou 2                                    ³±±
±±³          ³ ExpL1  :=  Classifica Item .T. ou .F.                      ³±±
±±³          ³ ExpC1  :=  Codigo do Almoxarifado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103SB2(nOpc,cLocal)

DEFAULT cLocal := SD1->D1_LOCAL

dbSelectArea("SB2")
dbSetOrder(1)
If !MsSeek(xFilial("SB2")+SD1->D1_COD+SD1->D1_LOCAL)
	CriaSB2(SD1->D1_COD,SD1->D1_LOCAL)
EndIf
RecLock("SB2",.F.)
If nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o controle de Poder de 3os.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ESTOQUE=='S'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o saldo atual (VATU) com os dados do SD1     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		B2AtuComD1()
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o controle de Poder de 3os.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ESTOQUE=='S'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o saldo atual (VATU) com os dados do SD1     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		B2AtuComD1(-1,SD1->D1_SKIPLOTE,,.T.)// O ultimo parametro ".T." inverte a TES.
	EndIf
EndIf
SB2->(MsUnlock())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103AtuAmarr³ Autor ³ Edson Maricate      ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o registro de Amarracao ProdutoxFornecedor         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103AtuAmarr()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103AtuAmarr(nOpc)

Local nj,nx,ny
Local cCampoWrit
Local cCampoRead
Local cFieldName
Local nValMoeda
Local nPosRef	:= 0


If nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Preco,Quant, Cond. Pgto e Data da Compra em ³
	//³ SA5 para armazenar as 12 ultimas Compras.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA5")
	dbSetOrder(1)
	If MsSeek(xFilial("SA5")+cA100For+cLoja+SD1->D1_COD)
		RecLock("SA5",.F.)
		If A5_QUANT12 <> 0
			For nj := 1 TO 11
				cCampoWrit := "A5_QUANT"+StrZero(nj,2)
				cCampoRead := "A5_QUANT"+StrZero(nj+1,2)
				cFieldName := Eval(FieldBlock(cCampoRead))
				Eval(FieldBlock(cCampoWrit),cFieldName)
				cCampoWrit := "A5_PRECO"+StrZero(nj,2)
				cCampoRead := "A5_PRECO"+StrZero(nj+1,2)
				cFieldName := Eval(FieldBlock(cCampoRead))
				Eval(FieldBlock(cCampoWrit),cFieldName)
				cCampoWrit := "A5_COND"+StrZero(nj,2)
				cCampoRead := "A5_COND"+StrZero(nj+1,2)
				cFieldName := Eval(FieldBlock(cCampoRead))
				Eval(FieldBlock(cCampoWrit),cFieldName)
				cCampoWrit := "A5_DTCOM"+StrZero(nj,2)
				cCampoRead := "A5_DTCOM"+StrZero(nj+1,2)
				cFieldName := Eval(FieldBlock(cCampoRead))
				Eval(FieldBlock(cCampoWrit),cFieldName)
			Next
		EndIf
		nValMoeda := RecMoeda(SD1->D1_EMISSAO,SuperGetMV("MV_MCUSTO"))
		Replace     A5_QUANT12  With SD1->D1_QUANT,;
			A5_COND12   With cCondicao,;
			A5_DTCOM12  With SD1->D1_EMISSAO,;
			A5_PRECO12  With IIF(SuperGetMV("MV_MCUSTO")=='1',SD1->D1_CUSTO/SD1->D1_QUANT,(&("SD1->D1_CUSTO"+SuperGetMV("MV_MCUSTO")))/SD1->D1_QUANT)
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorna Preco,Quant, Cond. Pgto e Data da Compra em ³
	//³ SA5 para armazenar as 12 ultimas Compras.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA5")
	dbSetOrder(1)
	If MsSeek(xFilial("SA5")+cA100For+cLoja+SD1->D1_COD)
		For nx := 1 TO 12
			cCampoRead := "A5_DTCOM"+StrZero(nx,2)
			If Eval(FieldBlock(cCampoRead)) == dDEmissao
				nPosRef := nx
				Exit
			EndIf
		Next nx
		If nPosRef > 0
			RecLock("SA5",.F.)
			cCampoWrit := "A5_QUANT"+StrZero(nPosRef,2)
			Eval(FieldBlock(cCampoWrit),0 )
			cCampoWrit := "A5_PRECO"+StrZero(nPosRef,2)
			Eval(FieldBlock(cCampoWrit),0 )
			cCampoWrit := "A5_COND"+StrZero(nPosRef,2)
			Eval(FieldBlock(cCampoWrit),Space(3))
			cCampoWrit := "A5_DTCOM"+StrZero(nPosRef,2)
			Eval(FieldBlock(cCampoWrit),CTOD("  /  /  "))
			If nPosRef <> 11 .Or. nPosRef <> 12
				For ny := nPosRef + 1 TO 12
					cCampoWrit := "A5_QUANT"+StrZero(ny-1,2)
					cCampoRead := "A5_QUANT"+StrZero(ny,2)
					cFieldName := Eval(FieldBlock(cCampoRead))
					Eval(FieldBlock(cCampoWrit),cFieldName)
					cCampoWrit := "A5_PRECO"+StrZero(ny-1,2)
					cCampoRead := "A5_PRECO"+StrZero(ny,2)
					cFieldName := Eval(FieldBlock(cCampoRead))
					Eval(FieldBlock(cCampoWrit),cFieldName)
					cCampoWrit := "A5_COND"+StrZero(ny-1,2)
					cCampoRead := "A5_COND"+StrZero(ny,2)
					cFieldName := Eval(FieldBlock(cCampoRead))
					Eval(FieldBlock(cCampoWrit),cFieldName)
					cCampoWrit := "A5_DTCOM"+StrZero(ny-1,2)
					cCampoRead := "A5_DTCOM"+StrZero(ny,2)
					cFieldName := Eval(FieldBlock(cCampoRead))
					Eval(FieldBlock(cCampoWrit),cFieldName)
				Next
				cCampoWrit := "A5_QUANT12"
				Eval(FieldBlock(cCampoWrit),0 )
				cCampoWrit := "A5_PRECO12"
				Eval(FieldBlock(cCampoWrit),0 )
				cCampoWrit := "A5_COND12"
				Eval(FieldBlock(cCampoWrit),Space(3))
				cCampoWrit := "A5_DTCOM12"
				Eval(FieldBlock(cCampoWrit),CTOD("  /  /  "))
			EndIf
		EndIf
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxVerifCC ³ Autor ³                       ³ Data ³16.01.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a fatura gerou movimentos em uma caixinha e em  ³±±
±±³          ³caso  positivo, permite sua exclusao somente se esses       ³±±
±±³          ³movimentos puderem ser excluidos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxVerifCC(nRegSF1)

Local cCaixinha	:= ""
Local cNroAdia	:= ""
Local cNum 		:= ""
Local lRetorno	:= .T.
Local aArea		:= {}
Local aAreaSEU	:= {}
Local aAreaSF1	:= {}

Default nRegSF1	:=	0

aArea := GetArea()
DbSelectArea("SEU")
aAreaSEU := GetArea()

If nRegSF1 > 0
	DbSelectArea("SF1")
	aAreaSF1 := GetArea()
	SF1->(MsGoto(nRegSF1))
	SEU->(DbSetOrder(7))
	If SEU->(DbSeek(xFilial("SEU") + SF1->F1_FORNECE + SF1->F1_LOJA + Padr(SF1->F1_DOC,Len(EU_NRCOMP)) + SF1->F1_SERIE))
		If SEU->EU_TIPDEB == "_NF_"
			If !Empty(SEU->EU_BAIXA)
				If !Empty(SEU->EU_NROADIA)
					/*
					Se o movimento e de prestacao de contas referente a um adiantamento, verifica-se se ele e anterior a ultima abertura da caixinha. Em caso
					afirmativo, nao permite a exclusao. */
					cCaixinha := SEU->EU_CAIXA
					cNroAdia := Space(Len(SEU->EU_NROADIA))
					cNum := Soma1(SEU->EU_NUM)
					SEU->(DbSetOrder(6))
					SEU->(DbSeek(xFilial("SEU") + SEU->EU_CAIXA + "11" + cNroAdia + cNum,.T.))
					If !(SEU->(Eof()))
						If SEU->EU_CAIXA == cCaixinha
							If SEU->EU_TIPO == "11"
								lRetorno := .F.
							Endif
						Endif
					Endif
				Else
					/* Se o movimento e um gasto simples, apenas exibe a mensagem */
					lRetorno := .F.
				Endif
				If !lRetorno
					Help(,,STR0033,,STR0112,1,0)		//"A fatura não pode ser excluída, pois possui movimento em uma caixinha e esse movimento encontra-se baixado."
				Endif
			Endif
		Endif
	Endif
	RestArea(aAreaSF1)
Endif
RestArea(aAreaSEU)
RestArea(aArea)
Return(lRetorno)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaCanDelF1³ Autor ³ Edson Maricate        ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de uma nota fiscal de entrada³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF1.                       (OPC)³±±
±±³          ³ExpA2: Array com os pedidos de venda gerados a partir da nota³±±
±±³          ³       fiscal de entrada.                               (OPC)³±±
±±³          ³ExpA3: Array com os titulos financeiro gerados          (OPC)³±±
±±³          ³ExpL4: Indica se pode apagar notas de conhec de frete   (OPC)³±±
±±³          ³ExpL5: Indica se pode apagar notas de despesas de import(OPC)³±±
±±³          ³ExpL6: Indica se estou apagando um remito (localizacoes)(OPC)³±±
±±³          ³ExpL7: Indica se se trata de un retorno simbolico automatico,³±±
±±³          ³       no caso de ser, o retorno pode ser apagado.           ³±±
±±³          ³ExpC8: Origem a ser considerado na comparacao com registros  ³±±
±±³          ³       gerados no modulo financeiro (Opcional)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a nota pode ser excluida                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a exclusao de uma Nota ³±±
±±³          ³fiscal de entrada/Documento de entrada.                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxMaCanDelF1(nRecSF1,aRecSC5,aRecSE2,lCanDelFr,lCanDelDp,lRemito,lRSAuto,cOrigFin,lCheckFin,lRemInt)
Local lEofSD3   := .T.
Local aArea		:= GetArea()
Local aAreaSF1  := SF1->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSF8	:= SF8->(GetArea())
Local aStruSD1  := {}
Local aStruSE2  := {}
Local aRemito   := {}

Local lQuery    := .F.
Local lRetorno 	:= .F.
Local l100Del	:= ExistBlock('A100DEL')
Local lEstNeg   := (SuperGetMv('MV_ESTNEG')=='S')
Local lExcluiNeg:= SuperGetMV("MV_EXCLNFN")
Local dDataFec	:= If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES"))
Local nPosLote	:= 0
Local nX		:= 0
Local aLotes	:= {}
Local cPrefixo  := ""
Local cSeekDCF  := ""
Local cQuery    := ""
Local cFornece  := ""
Local cLoja     := ""
Local cAliasSD1 := "SD1"
Local cAliasSE2 := "SE2"
Local nRecSD1
Local lAvalBlqL := FindFunction('AvalBlqLoc')
Local lIsFifoOn := FindFunction("IsFifoOnLine")
Local nPLocaliz := aScan(aHeader,{|x| AllTrim(x[2])=='D1_LOCALIZ'})
Local aAreaSCU  := {}
Local aAreaAtu  := {}
Local cFilDCF	:= xFilial("DCF")
Local cFilSB2	:= xFilial("SB2")
Local cFilSB6	:= xFilial("SB6")
Local cFilSC2	:= xFilial("SC2")
Local cFilSC5	:= xFilial("SC5")
Local cFilSC6	:= xFilial("SC6")
Local cFilSC7	:= xFilial("SC7")
Local cFilSDA	:= xFilial("SDA")
Local cFilSD1	:= xFilial("SD1")
Local cFilSD3	:= xFilial("SD3")
Local cFilSD7	:= xFilial("SD7")
Local cFilSE1	:= xFilial("SE1")
Local cFilSE2	:= xFilial("SE2")
Local cFilSF4	:= xFilial("SF4")
Local cFilSF9	:= xFilial("SF9")
Local cFilSN1	:= xFilial("SN1")
Local lGravMen := .T.
#IFNDEF TOP
	Local cIndexSD1 := ""
	Local nIndexSD1 := 0
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aRecSC5    := {}
DEFAULT aRecSE2    := {}
DEFAULT lCanDelFr  := .F.
DEFAULT lCanDelDp  := .F.
DEFAULT lRemito    := .F.
DEFAULT cOrigFin   := "MATA100"
DEFAULT lCheckFin  := .T.
DEFAULT lRemInt    := .F.

PutHelp("PA103NEXCOR",{"Este Documento de entrada não pode ser  ","excluído."},;
				  	  {"Inflow invoice cannot be deleted."},;
				 	  {"Este Documento de entrada no puede      ","borrarse."},.F.)

PutHelp("SA103NEXCOR",{"Verifique os Documentos de Entrada      ","vinculados ao mesmo."},;
					  {"Check inflow invoice tied to it."},;
					  {"Verifique los documentos de Entrada     ","vinculados al mencionado documento. "},.F.)

PutHelp("PSALDOLCSBF",{"O produto não tem saldo Endereçado      ","suficiente."},;
				  	  {"The product does not present enough     ","addressed balance."},;
				 	  {"El producto no tiene saldo ubicado      ","suficiente."},.F.)

If nRecSF1 <> Nil
	dbSelectArea("SF1")
	MsGoto(nRecSF1)
    aAreaSF1  := SF1->(GetArea())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Remito Interno para validar o documento de importacao |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRemInt .And. !Empty(SF1->F1_HAWB) .And. SF1->F1_TIPO_NF == '5'
		aRemito    := LocxNrReIm(SF1->F1_HAWB,SF1->F1_DOC)
		cFornece   := If(Empty(aRemito[3]),SF1->F1_FORNECE,aRemito[3])
		cLoja      := If(Empty(aRemito[4]),SF1->F1_LOJA   ,aRemito[4])
		dbSelectArea("SF1")
		dbSetOrder(1)
		MsSeek(xFilial("SF1")+aRemito[2]+aRemito[1]+cFornece+cLoja)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta a Pesquisa das Notas de Conhecimento de Frete e D.I.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF8->(dbSetOrder(2))
Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a NF possui NF de Conhec. e Desp. de Import.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case SF8->(MsSeek(xFilial("SF8")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	Help(' ', 1, 'A103CAGREG')
	lRetorno := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao excluir NF incluida pelo MATA910                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case SF1->F1_ORIGLAN == "LF"
	Help("  ",1,"NAOCOM")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao excluir NF nao classificada                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case Empty(SF1->F1_STATUS) .And. Empty(SF1->F1_HAWB)
	Help(" ",1,"A100NOCLAS")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificar data do ultimo fechamento em SX6                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case dDataFec>=dDataBase .Or. dDataFec>=SF1->F1_DTDIGIT
	Help( " ", 1, "FECHTO" )
	lRetorno := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica ultima data para operacoes fiscais                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case !FisChkExc(SF1->F1_SERIE,SF1->F1_DOC,SF1->F1_FORNECE,SF1->F1_LOJA)
	lRetorno := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para permitir ou nao a exclusao             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case l100Del .And. !(Execblock("A100DEL",.F.,.F.))
	lRetorno := .F.
Case SF1->F1_TIPO == "C" .And. SF1->F1_ORIGLAN == "F " 	.And. !lCanDelFr
	Help(" ",1,"A100NDELFR")
	lRetorno := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao excluir nota de Despesas de Importacao                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case SF1->F1_TIPO == "C" .And. SF1->F1_ORIGLAN == " D"	.And. !lCanDelDp
	Help(" ",1,"A100NDELDP")
	lRetorno := .F.
	//ÚLocalizacoesÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao excluir NF (de devolucao ou retorno) que gerou PV se este³
	//³ ainda existe.                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case !lRsAuto .And. !Empty(SF1->F1_PEDVEND) .And. (SF1->F1_PEDVEND == "AUTO  " .Or. Eval( {|| SC5->(DbSetORder(1)),SC5->(MsSeek(xFilial("SC5")+SF1->F1_PEDVEND) ) }) )
	If SF1->F1_PEDVEND <> "AUTO  "
		Help(" ",1,"A103PV" ,,RetTitle("C9_PEDIDO") + "  " + SF1->F1_PEDVEND,04,02)
	Else
		Help(" ",1,"A103CONS" )
	Endif
	lRetorno	:=	.F.
OtherWise
	lRetorno := .T.
EndCase

//Verifica se a factura esta "amarrada" a alguma solicitacao, caso esteja nao
//permite o seu cancelamento...
If lRetorno .And. (cPaisLoc <> "BRA") .And. SuperGetMv('MV_SOLNCP')
	aAreaSCU := SCU->(GetArea())
	SCU->(dbSetOrder(2))
	If SCU->(MsSeek(xFilial("SCU")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE))
		Help(" ",1,"MA055007")
		lRetorno :=	.F.
	EndIf
	RestArea(aAreaSCU)
EndIf

If lRetorno
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Documento de Entrada Original esta' vinculado a outros Documentos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery    := .T.
	 	cAliasSD1 := GetNextAlias()

	    If Select(cAliasSD1) > 0
           dbSelectArea(cAliasSD1)
           dbCloseArea()
        EndIf

		cQuery    := "SELECT COUNT(*) NOTAORI  "
		cQuery    += "FROM "+RetSqlName("SD1")+" SD1 "
		cQuery    += "WHERE SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
		cQuery    += "SD1.D1_NFORI='"+SF1->F1_DOC+"' AND "
		cQuery    += "SD1.D1_SERIORI='"+SF1->F1_SERIE+"' AND "
		cQuery    += "SD1.D1_TIPO='C' AND "
		cQuery    += "SD1.D1_FORNECE='"+SF1->F1_FORNECE+"' AND "
		cQuery    += "SD1.D_E_L_E_T_=' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSD1, .T., .T. )

		If (cAliasSD1)->NOTAORI > 0
	   		Help(' ',1,'A103NEXCOR')
	   		lRetorno := .F.
		EndIf

		(cAliasSD1)->(dbCloseArea())
	Else
	#ENDIF
		cIndexSD1 := CriaTrab(,.f.)

		cQuery    := "D1_FILIAL=='"     +xFilial("SD1")+  "' .AND. "
		cQuery    += "D1_NFORI=='"      +SF1->F1_DOC+     "' .AND. "
		cQuery    += "D1_SERIORI=='"    +SF1->F1_SERIE+   "'"

		IndRegua("SD1",cIndexSD1,"D1_FILIAL+D1_NFORI+D1_SERIORI",, cQuery ,"")
		nIndexSD1 :=RetIndex("SD1")+1
		dbSetIndex(cIndexSD1+OrdBagExt())
		dbSetorder(nIndexSD1)
		dbGoTop()

		If (SD1->(!Eof()))
			Help(' ',1,'A103NEXCOR')
		   	lRetorno := .F.
		EndIf

		FErase(cIndexSD1 + OrdBagExt())

	#IFDEF TOP
	EndIf
	#ENDIF
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os itens da Nota fiscal de Entrada                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD1")
dbSetOrder(1)
#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery    := .T.
		cAliasSD1 := "MACANDELF1"
		aStruSD1  := SD1->(dbStruct())
		cQuery    := "SELECT SD1.*,SD1.R_E_C_N_O_ SD1RECNO "
		cQuery    += "FROM "+RetSqlName("SD1")+" SD1 "
		cQuery    += "WHERE SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
		cQuery    += "SD1.D1_DOC='"+SF1->F1_DOC+"' AND "
		cQuery    += "SD1.D1_SERIE='"+SF1->F1_SERIE+"' AND "
		cQuery    += "SD1.D1_FORNECE='"+SF1->F1_FORNECE+"' AND "
		cQuery    += "SD1.D1_LOJA='"+SF1->F1_LOJA+"' AND "
		cQuery    += "SD1.D1_TIPO='"+SF1->F1_TIPO+"' AND "
		cQuery    += "SD1.D_E_L_E_T_=' ' "
		cQuery    += "ORDER BY "+SqlOrder(SD1->(IndexKey()))

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)

		For nX := 1 To Len(aStruSD1)
			If aStruSD1[nX][2]<>"C"
				TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
			EndIf
		Next nX
	Else
#ENDIF
	MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
	#IFDEF TOP
	EndIf
	#ENDIF
While !Eof().And. (cAliasSD1)->D1_FILIAL == cFilSD1 .And.;
		(cAliasSD1)->D1_DOC == SF1->F1_DOC .And.;
		(cAliasSD1)->D1_SERIE == SF1->F1_SERIE .And.;
		(cAliasSD1)->D1_FORNECE == SF1->F1_FORNECE .And.;
		(cAliasSD1)->D1_LOJA == SF1->F1_LOJA .And. lRetorno
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o Arquivo SF4.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SF4')
	dbSetOrder(1)
	MsSeek(cFilSF4+(cAliasSD1)->D1_TES)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a posicao do Pedido de Vendas  (Devolucao)          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_NUMPV) .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		dbSelectArea('SC5')
		If MsSeek(cFilSC5+(cAliasSD1)->D1_NUMPV)
			aAdd(aRecSC5,SC5->(RecNo()))
		EndIf
		dbSelectArea('SC6')
		dbSetOrder(1)
		If MsSeek(cFilSC6+(cAliasSD1)->D1_NUMPV+(cAliasSD1)->D1_ITEMPV)
			If SC6->C6_QTDLIB+SC6->C6_QTDVEN+SC6->C6_QTDENT <> 0
				If Aviso(OemToAnsi(STR0029),OemToAnsi(STR0030),OemToAnsi(STR0031)) == 2 //"O pedido de vendas gerado pelo Docto. de devolucao ja foi liberado ou atendido e nao sera excluido. Deseja continuar ?"###"Continua"###"Abandona"
					lRetorno := .F.
					Exit
				EndIf
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Verifica se existe uma OP ja encerrada                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ESTOQUE == 'S'
		If !Empty((cAliasSD1)->D1_OP)
	    	aAreaAtu:=GetArea()
    		dbSelectArea("SC2")
   	 		dbSetOrder(1)
	    	If dbSeek(cFilSC2+(cAliasSD1)->D1_OP)
    			If !Empty(SC2->C2_DATRF)
    				MSGStop(OemToAnsi(STR0099)+(cAliasSD1)->D1_OP,OemToAnsi(STR0033)) //  "Hay una orden de producion cerrada para esta factura. Cancele la producion de la OP. :" ## Atencion
					lRetorno := .F.
				EndIf
			EndIf
			RestArea(aAreaAtu)
		Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trava os registros do SC7.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_PEDIDO) .And. Empty((cAliasSD1)->D1_CONHEC) .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		dbSelectArea('SC7')
		dbSetOrder(14)
		If MsSeek(cFilSC7+(cAliasSD1)->D1_PEDIDO+(cAliasSD1)->D1_ITEMPC)
			If !SoftLock('SC7')
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trava os registros do SD7 e SD3                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_NUMCQ) .And. Empty((cAliasSD1)->D1_CONHEC) .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		dbSelectArea("SD7")
		dbSetOrder(1)
		If dbSeek(cFilSD7+(cAliasSD1)->D1_NUMCQ+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL)
			While !Eof() .And.lRetorno .And. cFilSD7 == SD7->D7_FILIAL .And.;
					(cAliasSD1)->D1_NUMCQ == SD7->D7_NUMERO .And.;
					(cAliasSD1)->D1_COD == SD7->D7_PRODUTO .And.;
					(cAliasSD1)->D1_LOCAL == SD7->D7_LOCAL

				If (SD7->D7_TIPO==1 .Or. SD7->D7_TIPO==2 ) .And. Empty(SD7->D7_ESTORNO)
					Help(' ',1,'A100CQ')
					lRetorno := .F.
					Exit
				ElseIf !SoftLock("SD7")
					lRetorno := .F.
					Exit
				Else
					dbSelectArea("SD3")
					dbSetOrder(4)
					If lRetorno .And. MsSeek(cFilSD3+SD7->D7_NUMSEQ)
						While !Eof() .And. lRetorno .And. SD3->D3_FILIAL == cFilSD3 .And.;
								SD3->D3_NUMSEQ == SD7->D7_NUMSEQ
							If !SoftLock("SD3")
								lRetorno := .F.
								Exit
							EndIf
							dbSelectArea("SD3")
							dbSkip()
						EndDo
					EndIf
				EndIf
				dbSelectArea("SD7")
				dbSkip()
			EndDo
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia de Poder de Terceiros                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. SF4->F4_PODER3=="R" .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		dbSelectArea("SB6")
		dbSetOrder(3)
		MsSeek(cFilSB6 +(cAliasSD1)->D1_NUMSEQ+(cAliasSD1)->D1_COD+'R')
		While ( !Eof() .And. lRetorno .And. cFilSB6 == SB6->B6_FILIAL .And.;
				(cAliasSD1)->D1_NUMSEQ==SB6->B6_IDENT .And.;
				(cAliasSD1)->D1_COD==SB6->B6_PRODUTO .And.;
				"R"==SB6->B6_PODER3 )
			If SB6->B6_QUANT<>SB6->B6_SALDO .And. SB6->B6_TIPO=="D"
				Help(' ',1,'A520NPODER')
				lRetorno := .F.
			EndIf
			dbSelectArea("SB6")
			dbSkip()
		EndDo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Integracao do Ativo Fixo - Travamento                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_CBASEAF) .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		dbSelectArea('SN1')
		dbSetOrder(1)
		If MsSeek(cFilSN1+(cAliasSD1)->D1_CBASEAF)
			If Af010VldDel("SN3",.T.)
				If !SoftLock('SN1')
					lRetorno := .F.
				EndIf
			Else
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia do CIAP                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_CODCIAP) .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		dbSelectArea('SF9')
		dbSetOrder(1)
		If MsSeek(cFilSF9+(cAliasSD1)->D1_CODCIAP)
			If  (((!Empty((cAliasSD1)->D1_CBASEAF) .And. SF9->F9_ICMIMOB <> SN1->N1_ICMSAPR).Or.(Empty((cAliasSD1)->D1_CBASEAF) .And.SF9->F9_ICMIMOB <> 0)).Or.;
					SF9->F9_BXICMS <> 0 .Or. SF9->F9_MOTIVO <> " ")
				Help("  ",1,"A100CIAPDE")
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se algum produto esta sendo inventariado.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. BlqInvent((cAliasSD1)->D1_COD,(cAliasSD1)->D1_LOCAL)
		Help("  ",1,"BLQINVENT",,(cAliasSD1)->D1_COD+STR0032+(cAliasSD1)->D1_LOCAL,1,11) //"Armazem: "
		lRetorno := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa se o tipo do armazem permite a movimentacao |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. lAvalBlqL .And. AvalBlqLoc((cAliasSD1)->D1_COD,(cAliasSD1)->D1_LOCAL,(cAliasSD1)->D1_TES)
		lRetorno := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se algum produto ja foi distribuido                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Localiza((cAliasSD1)->D1_COD)
		dbSelectArea('SDA')
		dbSetOrder(1)
		If lRetorno .And. MsSeek(cFilSDA+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL+(cAliasSD1)->D1_NUMSEQ+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA)
			If !(SDA->DA_QTDORI == SDA->DA_SALDO)
				Help(" ",1,"SDAJADISTR")
				lRetorno := .F.
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica saldo no endereco  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRetorno .And. nPLocaliz > 0 .And. !Empty((cAliasSD1)->D1_LOCALIZ) .And. SF4->F4_ESTOQUE=="S" .AND. ;
		   QtdComp(SaldoSBF((cAliasSD1)->D1_LOCAL,(cAliasSD1)->D1_LOCALIZ,(cAliasSD1)->D1_COD,(cAliasSD1)->D1_NUMSERI,(cAliasSD1)->D1_LOTECTL,(cAliasSD1)->D1_NUMLOTE,,'')) < QtdComp((cAliasSD1)->D1_QUANT)
			Help(" ",1,'SALDOLCSBF')
			lRetorno := .F.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a quantidade devolvida.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. ((cAliasSD1)->D1_QTDEDEV <> 0 .Or. (cAliasSD1)->D1_VALDEV <> 0)
		Help(' ',1,'NAOEXCL')
		lRetorno := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a quantidade clasificada (remitos de localizacoes)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. lRemito .And. (cAliasSD1)->D1_QTDACLA <> (cAliasSD1)->D1_QUANT
		Help(' ',1,'NAOEXCLREM')
		lRetorno := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o remito esta amarrada a alguma nota de Credito  ³
	//| Ambiente Portugal, verifica se a Guia esta vinculada a outro |
	//| documento...												 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. lRemito .Or. (lRetorno .And. cPaisLoc=="PTG" .and. AllTrim((cAliasSD1)->D1_ESPECIE)$"GDN".or. AllTrim((cAliasSD1)->D1_ESPECIE)$"RFD")
		#IFNDEF TOP
			nRecSD1	:=	(cAliasSD1)->(Recno())
		#ENDIF
		SD1->(DbSetOrder(10))
		If SD1->(MsSeek(cFilSD1+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_DOC))
			Help(' ',1,'NAOEXCLREM',,SD1->D1_ESPECIE+" "+SD1->D1_SERIE+"/"+SD1->D1_DOC,1,11)
			lRetorno := .F.
		Endif
		#IFNDEF TOP
			(cAliasSD1)->(MsGoTo(nRecSD1))
		#ENDIF
	EndIf
	If cPaisLoc == "PTG" .and. lRetorno .And. lGravMen
		MsgCanc () // Mensagem para o cancelmento
		lGravMen:=.F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Servico do WMS - Se necessario, trava o DCF.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_SERVIC) .And. (SuperGetMV('MV_INTDL')=='S')
		DCF->(dbSetOrder(2)) //-- FILIAL+SERVIC+DOCTO+SERIE+CLIFOR+LOJA+CODPRO
		If DCF->(MsSeek(cSeekDCF:=cFilDCF+(cAliasSD1)->D1_SERVIC+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_COD, .F.))
			While !DCF->(Eof()) .And. cSeekDCF==DCF->DCF_FILIAL+DCF->DCF_SERVIC+DCF->DCF_DOCTO+DCF->DCF_SERIE+DCF->DCF_CLIFOR+DCF->DCF_LOJA+DCF->DCF_CODPRO
				If DCF->DCF_NUMSEQ == (cAliasSD1)->D1_NUMSEQ
					If !(DCF->DCF_STSERV=='1')
						Help(' ',1,'NAOEXCL')
						lRetorno := .F.
					ElseIf !SoftLock('DCF')
						lRetorno := .F.
					EndIf
					Exit
				EndIf
				DCF->(dbSkip())
			EndDo
		EndIf
	EndIf
	If Empty((cAliasSD1)->D1_REMITO)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Totaliza no array aLotes para validar a exclusao.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRetorno .And. Rastro((cAliasSD1)->D1_COD) .And. SF4->F4_ESTOQUE=='S' .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ aLotes[nx][1] : Codigo do Produto        ³
			//³ aLotes[nx][2] : Almoxarifado             ³
			//³ aLotes[nx][3] : Lote                     ³
			//³ aLotes[nx][4] : SubLote                  ³
			//³ aLotes[nx][5] : OP                       ³
			//³ aLotes[nx][6] : Numero Sequencial        ³
			//³ aLotes[nx][7] : Quantidade               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosLote :=Ascan(aLotes,{|x| x[1]+x[2]+x[3]+x[4]==(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL+(cAliasSD1)->D1_LOTECTL+(cAliasSD1)->D1_NUMLOTE+(cAliasSD1)->D1_OP+(cAliasSD1)->D1_NUMSEQ})
			If nPosLote > 0
				aLotes[nPosLote][7] += (cAliasSD1)->D1_QUANT
			Else
				aADD(aLotes,{(cAliasSD1)->D1_COD,(cAliasSD1)->D1_LOCAL,(cAliasSD1)->D1_LOTECTL,(cAliasSD1)->D1_NUMLOTE,(cAliasSD1)->D1_OP,(cAliasSD1)->D1_NUMSEQ,(cAliasSD1)->D1_QUANT})
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se Sld no B2 ficar  Neg. ou Menor que Sld em Reserva³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRetorno .And. !lEstNeg .And. SF4->F4_ESTOQUE == "S" .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
			SB2->(dbSetOrder(1))
			If SB2->(MsSeek(cFilSB2+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL, .F.))
				nSaldoB2 := (SB2->B2_QATU-(cAliasSD1)->D1_QUANT)
				If QtdComp(nSaldoB2)<QtdComp(0)
					If lExcluiNeg
						lRetorno := (Aviso(STR0033,'O Saldo do Prod/Loc ' + AllTrim((cAliasSD1)->D1_COD)+'/'+(cAliasSD1)->D1_LOCAL + ' ficara negativo apos a Exclusao (' + AllTrim(Str(nSaldoB2)) + '). Continua?',{'Aborta',STR0030}) == 2) //"Atencao"###"Continua"
					Else
						Aviso(STR0033,'O Saldo do Prod/Loc ' + AllTrim(SD1->D1_COD)+'/'+SD1->D1_LOCAL + ' ficara negativo apos a Exclusao (' + AllTrim(Str(nSaldoB2))+") ",{'Aborta'}) //"Atencao"
						lRetorno := .F.
					EndIf
				ElseIf QtdComp(nSaldoB2)<QtdComp(SB2->B2_RESERVA)
					If lExcluiNeg
						lRetorno := (Aviso(STR0033,'O Saldo do Prod/Loc ' + AllTrim((cAliasSD1)->D1_COD)+'/'+(cAliasSD1)->D1_LOCAL + ' ficara Menor que o Saldo em Reserva apos a Exclusao (' + AllTrim(Str(nSaldoB2)) + '). Continua?',{'Aborta',STR0030}) == 2) //"Atencao"###"Continua"
					Else
						Aviso(STR0033,'O Saldo do Prod/Loc ' + AllTrim(SD1->D1_COD)+'/'+SD1->D1_LOCAL + ' ficara Menor que o Saldo em Reserva apos a Exclusao (' + AllTrim(Str(nSaldoB2))+")",{'Aborta'}) //"Atencao"
						lRetorno := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacao do Custo FIFO On-Line                     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. SF4->F4_ESTOQUE == "S" .And. lIsFifoOn .And. IsFifoOnLine() .And. !((cAliasSD1)->D1_TIPO_NF $ "6789A")
		If SaldoSBD("SD1",(cAliasSD1)->D1_COD,(cAliasSD1)->D1_LOCAL,dDataBase,Rastro((cAliasSD1)->D1_COD),cAliasSD1)[1] < (cAliasSD1)->D1_QUANT
			Help(" ",1,"DIVFIFO2")
			lRetorno := .F.
		EndIf
	EndIf

	dbSelectArea(cAliasSD1)
	dbSkip()

EndDo
If lQuery
	dbSelectArea(cAliasSD1)
	dbCloseArea()
	dbSelectArea("SD1")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os Lotes podem ser excluidos                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ aLotes[nx][1] : Codigo do Produto        ³
	//³ aLotes[nx][2] : Almoxarifado             ³
	//³ aLotes[nx][3] : Lote                     ³
	//³ aLotes[nx][4] : SubLote                  ³
	//³ aLotes[nx][5] : OP                       ³
	//³ aLotes[nx][6] : Numero Sequencial        ³
	//³ aLotes[nx][7] : Quantidade               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aLotes)
		If SaldoLote(aLotes[nX][1],aLotes[nX][2],aLotes[nX][3],aLotes[nX][4],,,.T.) < aLotes[nX][7]
			If !Empty(aLotes[nx,5])
				dbSelectArea("SD3")
				dbSetOrder(4)
				MsSeek(cFilSD3+aLotes[nx,6])
				While !Eof() .And. SD3->D3_CF # "RE5" .And. SD3->D3_NUMSEQ == aLotes[nx,6]
					dbSkip()
				End
				lEofSD3 := IIF(SD3->D3_NUMSEQ # aLotes[nx,6],.T.,.F.)
				If lEofSD3
					Help(' ',1,'A100NOLOTE',,aLotes[nX,1]+'  '+aLotes[nX,2]+'    '+aLotes[nX,3],5,4)
					lRetorno := .F.
					Exit
				EndIf
			Else
				Help(' ',1,'A100NOLOTE',,aLotes[nX,1]+'  '+aLotes[nX,2]+'    '+aLotes[nX,3],5,4)
				lRetorno := .F.
				Exit
			EndIf
		EndIf
	Next
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as duplicatas podem ser excluidas  SE2           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCheckFin
	If lRetorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Prefixo correto da Nota fiscal de Entrada         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SuperGetMV("MV_2DUPREF"))
			cPrefixo	:= &(SuperGetMV("MV_2DUPREF"))
		Endif
		cPrefixo	:= If(Empty(cPrefixo),CriaVar("SF1->F1_PREFIXO"),cPrefixo)
		cPrefixo	:= IIf(Empty(SF1->F1_PREFIXO),cPrefixo,SF1->F1_PREFIXO)
		dbSelectArea("SE2")
		dbSetOrder(6)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				lQuery    := .T.
				aStruSE2  := SE2->(dbStruct())
				cAliasSE2 := "MACANDELF1"
				cQuery    := "SELECT SE2.*,SE2.R_E_C_N_O_ SE2RECNO "
				cQuery    += "FROM "+RetSqlName("SE2")+" SE2 "
				cQuery    += "WHERE SE2.E2_FILIAL='"+xFilial("SE2")+"' AND "
				cQuery    += "SE2.E2_FORNECE='"+SF1->F1_FORNECE+"' AND "
				cQuery    += "SE2.E2_LOJA='"+SF1->F1_LOJA+"' AND "
				cQuery    += "SE2.E2_PREFIXO='"+cPrefixo+"' AND "
				cQuery    += "SE2.E2_NUM='"+SF1->F1_DUPL+"' AND "
				cQuery    += "SE2.E2_TIPO='"+SF1->F1_ESPECIE+"' AND "
				cQuery    += "SE2.D_E_L_E_T_=' ' "
				cQuery    += "ORDER BY "+SqlOrder(SE2->(IndexKey()))

				cQuery := ChangeQuery(cQuery)

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE2,.T.,.T.)
				For nX := 1 To Len(aStruSE2)
					If aStruSE2[nX][2]<>"C"
						TcSetField(cAliasSE2,aStruSE2[nX][1],aStruSE2[nX][2],aStruSE2[nX][3],aStruSE2[nX][4])
					EndIf
				Next nX
			Else
		#ENDIF
			MsSeek(cFilSE2+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DUPL)
			#IFDEF TOP
			EndIf
			#ENDIF
		aRecSE2	:=	{}
		While ( !Eof() .And. lRetorno .And.;
				cFilSE2 == (cAliasSE2)->E2_FILIAL .And.;
				SF1->F1_FORNECE == (cAliasSE2)->E2_FORNECE .And.;
				SF1->F1_LOJA == (cAliasSE2)->E2_LOJA .And.;
				cPrefixo == (cAliasSE2)->E2_PREFIXO .And.;
				SF1->F1_DUPL == (cAliasSE2)->E2_NUM )
			If (cAliasSE2)->E2_TIPO $ IIf(cPaisLoc == "BRA",MVNOTAFIS,Substr(SF1->F1_ESPECIE,1,3)+ "/" + MVTAXA + "/" + MVABATIM)
				aadd(aRecSE2,If(lQuery,(cAliasSE2)->SE2RECNO,(cAliasSE2)->(RecNo())))
				If !FaCanDelCP(cAliasSE2,cOrigFin)
					lRetorno := .F.
					Exit
				EndIf
			EndIf
			dbSelectArea(cAliasSE2)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSE2)
			dbCloseArea()
			dbSelectArea("SE2")
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se as duplicatas podem ser excluidas  SE1           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. cTipo == 'D'
		dbSelectArea('SE1')
		dbSetOrder(2)
		If MsSeek(cFilSE1+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DOC)
			While !Eof().And. lRetorno .And. cFilSE1+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DOC==;
					E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM
				If AllTrim(E1_TIPO) <> AllTrim(SF1->F1_ESPECIE)
					dbSelectArea('SE1')
					dbSkip()
					Loop
				EndIf
				If SE1->E1_SALDO <> SE1->E1_VALOR
					Help(' ',1,'A100FINBX')
					lRetorno := .F.
				ElseIf !SoftLock('SE1')
					lRetorno := .F.
				EndIf
				dbSelectArea('SE1')
				dbSkip()
			EndDo
		EndIf
	EndIf
EndIf
RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaSF8)
RestArea(aArea)
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103RTELOK³ Autor ³ Edson Maricate        ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³LinOk da GatDados da Tela de rateios por CC                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103RTELOK()

Local nPPerc	:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local lRetorno  := .T.
Local nX        := 0

_nLinhaR		:= N

If !aCols[N][Len(aCols[N])]
	If aCols[N][nPPerc] == 0
		Help(" ",1,"A103PERC")
		lRetorno := .F.
	EndIf
EndIf

If lRetorno
	nPercRat := 0
	nPercARat:= 0
	For nX	:= 1 To Len(aCols)
		If !aCols[nX][Len(aCols[nX])]
			nPercRat += aCols[nX][nPPerc]
		EndIf
	Next
	nPercARat := 100 - nPercRat
	If Type("oPercRat")=="O"
		oPercRat:Refresh()
		oPercARat:Refresh()
	Endif
EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103RTETDK³ Autor ³ Edson Maricate        ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³TudOk da GatDados da Tela de rateios por CC                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103RTETDK()
Local nPPerc   := aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local nTotal   := 0
Local nX       := 0
Local lRetorno := .T.

For nX	:= 1 To Len(aCols)
	If !aCols[nX][Len(aCols[nX])]
		nTotal += aCols[nX][nPPerc]
	EndIf
Next
If lRetorno
	If nTotal > 0 .And. nTotal <> 100
		Help(" ",1,"A103TOTRAT")
		lRetorno := .F.
	EndIf
EndIf
Return lRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A103Cond  ³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da descricao de pagamento                      ³±±
±±³          ³ExpC3: Descricao da condicao de pagamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxA103Cond(cCondicao,oDescri,cDescri,lInclui,lAltImp)

Local lRet := Empty(cCondicao)
Default lAltImp:=.F.
cDescri	:= ""

SE4->(dbSetOrder(1))
If (SE4->(MsSeek(xFilial("SE4")+cCondicao)))
	If SE4->E4_TIPO == "9" .And. lInclui
		Help("  ",1,"A100COND")
		lRet := .F.
	Else
		cDescri	:= SE4->E4_DESCRI
		lRet := .T.
	EndIf
Else
	If !Empty(cCondicao)
		Help("  ",1,"REGNOIS")
		lRet := .F.
	Endif
Endif
If  cPaisLoc == "ARG" .And. !(Type('lLocxAuto') <> 'U' .And. lLocxAuto) .And. !(Type('l103Auto') <> 'U' .And. l103Auto);
	.And. lAltImp .And. MsgYesNo(STR0055,STR0056)
	MaFisReprocess(2)
EndIf
If !(Type('lLocxAuto') <> 'U' .And. lLocxAuto) .And. !(Type('l103Auto') <> 'U' .And. l103Auto)
	oDescri:Refresh()
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103EditDupl³ Autor ³ Edson Maricate      ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ermite a edicao doa valores das duplicatas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103EditDupl(oList,aTemp,nCol)
Local dVenctoAnt	:= aTemp[oList:nAT][4]
Local dVencto		:= dVenctoAnt
Local nValorAnt	:= aTemp[oList:nAT][5]
Local nValor		:= nValorAnt
Local nX		:= 0

DEFAULT nCol	:=	0
If nCol == 0
	MaFisEditCell(@dVencto,oList,'',4,'LxA103VldDupl(1)')
	MaFisEditCell(@nValor,oList,PesqPict("SE2","E2_VALOR"),5,'LxA103VldDupl(2)')
ElseIf nCol	==	4
	MaFisEditCell(@dVencto,oList,'',4,'LxA103VldDupl(1)')
ElseIf nCol	==	5
	MaFisEditCell(@nValor,oList,PesqPict("SE2","E2_VALOR"),5,'LxA103VldDupl(2)')
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= {}
For nx := 1 to Len(aTemp)
	aAdd(aDupl,aTemp[nx][2]+"³"+aTemp[nx][1]+"³ "+aTemp[nx][3]+" ³";
		+DTOC(aTemp[nx][4])+"³ "+Transform(aTemp[nx][5],PesqPict("SE2","E2_VALOR")) )
Next


Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103Line³ Autor ³  Edson Maricate         ³ Data ³18.03.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a linha de Dados da DoContabil.                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103Line(oList,aTemp)
Local aRet:= {aTemp[oList:nAt][1],;
	aTemp[oList:nAt][2],;
	aTemp[oList:nAt][3],;
	aTemp[oList:nAt][4],;
	TransForm(aTemp[oList:nAt][5],PesqPict("SE2","E2_VALOR")) }

Return aRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103AtuSCQ³ Autor ³ Edson Maricate        ³ Data ³ 25.11.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Libera as pre-requisicoes a partir da entrada de Materiais.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MatA185                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103SCQ(nQtd)
Local nQuantLib	:=0
Local nQempSA	:=0
Local aAreaSC1	:= SC1->(GetArea())
Local aAreaSCQ	:= SCQ->(GetArea())
Local aAreaSB2	:= SB2->(GetArea())
Local aLibera 	:= {}
Local nx        := 0
Local cCondicao := ""
Local cFilSB2	:= xFilial("SB2")
Local cFilSC1	:= xFilial("SC1")
Local cFilSCQ	:= xFilial("SCQ")

dbSelectArea("SCQ")
dbSetOrder(2)
If !Empty(SC7->C7_NUMCOT)
	dbSelectArea("SC1")
	dbSetOrder(5)
	MsSeek(cFilSC1 + SC7->C7_NUMCOT + SC7->C7_PRODUTO)
	While !EOF() .and. cFilSC1+SC7->C7_NUMCOT+SC7->C7_PRODUTO==C1_FILIAL+C1_COTACAO+C1_PRODUTO
		AADD( aLibera, {C1_DATPRF,C1_QUJE,Recno()} )
		dbSkip()
	EndDo
	aLibera:=aSort( aLibera,,, { | x , y | x[1] < y[1] } )
	For nx:=Len(aLibera) to 1 Step -1
		MsGoto(aLibera[nx][3])
		dbSelectArea("SCQ")
		MsSeek(cFilSCQ+SC1->C1_NUM+SC1->C1_ITEM)
		nQuantLib := SD1->D1_QUANT
		While !Eof() .And. CQ_FILIAL+CQ_NUMSC+CQ_ITSC==cFilSCQ+SC1->C1_NUM+SC1->C1_ITEM
			If SCQ->CQ_QUANT > SCQ->CQ_QTDISP .And. nQuantLib > 0.And. Empty(SCQ->CQ_NUMREQ)
				RecLock("SCQ",.F.)
				If SCQ->CQ_QUANT-SCQ->CQ_QTDISP > nQuantLib
					SCQ->CQ_QTDISP := SCQ->CQ_QTDISP + nQuantLib
					nQEmpSa	 := nQuantLib
					nQuantLib := 0
				Else
					nQuantLib -= SCQ->CQ_QUANT-SCQ->CQ_QTDISP
					nQEmpSa	 :=  SCQ->CQ_QUANT-SCQ->CQ_QTDISP
					SCQ->CQ_QTDISP := SCQ->CQ_QUANT
				EndIf
				SCQ->CQ_STATUSC := " "
				dbSelectArea("SB2")
				MsSeek(cFilSB2+SCQ->CQ_PRODUTO+SCQ->CQ_LOCAL)
				Reclock("SB2",.F.)
				SB2->B2_QEMPSA := B2_QEMPSA + nQEmpSa
				MsUnlock()
			EndIf
			dbSelectArea("SCQ")
			dbSkip()
		End
		dbSelectArea("SC1")
	Next nx
Else
	If SC7->C7_TIPO==2 .And. SCQ->(FieldPos("CQ_NUMAE")) <> 0
		dbSelectArea("SCQ")
		dbSetOrder(3)
		MsSeek(cFilSCQ+SC7->C7_NUM+SC7->C7_ITEM)
		nQuantLib := SD1->D1_QUANT
		cCondicao := "CQ_FILIAL+CQ_NUMAE+CQ_ITAE==xFilial()+SC7->C7_NUM+SC7->C7_ITEM"
	Else
		dbSelectArea("SC1")
		If MsSeek(cFilSC1+SC7->C7_NUMSC+SC7->C7_ITEMSC)
			dbSelectArea("SCQ")
			MsSeek(cFilSCQ+SC1->C1_NUM+SC1->C1_ITEM)
			nQuantLib := SD1->D1_QUANT
			If SCQ->(FieldPos("CQ_NUMAE")) > 0
				If !Empty(SCQ->CQ_NUMAE)
					nQuantLib := SCQ->CQ_QUANT
				EndIf
			EndIf
			cCondicao := "CQ_FILIAL+CQ_NUMSC+CQ_ITSC==xFilial()+SC1->C1_NUM+SC1->C1_ITEM"
		EndIf
	EndIf
	While !Eof() .And. &cCondicao
		If SCQ->CQ_QUANT > SCQ->CQ_QTDISP .And. nQuantLib > 0.And. Empty(SCQ->CQ_NUMREQ)
			RecLock("SCQ",.F.)
			If SCQ->CQ_QUANT-SCQ->CQ_QTDISP > nQuantLib
				SCQ->CQ_QTDISP := SCQ->CQ_QTDISP + nQuantLib
				nQEmpSa	 := nQuantLib
				nQuantLib := 0
			Else
				nQuantLib -= SCQ->CQ_QUANT-SCQ->CQ_QTDISP
				nQEmpSa	 :=  SCQ->CQ_QUANT-SCQ->CQ_QTDISP
				SCQ->CQ_QTDISP := SCQ->CQ_QUANT
			EndIf
			SCQ->CQ_STATUSC := " "
			dbSelectArea("SB2")
			MsSeek(cFilSB2+SCQ->CQ_PRODUTO+SCQ->CQ_LOCAL)
			Reclock("SB2",.F.)
			SB2->B2_QEMPSA := B2_QEMPSA + nQEmpSa
			MsUnlock()
		EndIf
		dbSelectArea("SCQ")
		dbSkip()
	EndDo
EndIf

RestArea(aAreaSB2)
RestArea(aAreaSCQ)
RestArea(aAreaSC1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103CReaj³ Rev.  ³ Edson Maricate         ³ Data ³28.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcular o Reajuste do Pedido na Entrada da Nota.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void A103CReaj(ExpC1,ExpL1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = C¢digo da F¢rmula do Reajuste                      ³±±
±±³          ³ ExpL1 = Aplicar ou nƒo o Reajuste                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103CReaj(cReajuste,lReajuste)
Local nPreco,dBase := dDataBase

dDataBase := dDEmissao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Calcula o reajuste                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC7")
nPreco := SC7->C7_PRECO

If !Empty(SC7->C7_REAJUST)
	If !Empty(cReajuste) .And. lReajuste
		nPreco := Formula(cReajuste)
	EndIf
EndIf

dDataBase := dBase

Return( nPreco )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103VldDupl³ Autor ³ Edson Maricate       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os dados digitados pelo usuario na Duplicata         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103VldDupl(nCpo)
Local lRet	:= .T.

Do Case
Case nCpo == 1
	If M->CELL < dDEmissao
		Help("   ",1,"A100DATADU")
		lRet := .F.
	EndIf
Case nCpo == 2
	If !Positivo()
		lRet := .F.
	EndIf
EndCase


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxA103Custo³ Autor ³ Edson Maricate       ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o custo de entrada do Item                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103Custo(nItem)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Item da NF                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103 , A103Grava()                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103Custo(nItem,lRemito)
Local aCusto 	:= {}
Local aRet   	:= {}
Local aCMAtu 	:= {}
Local aSD2   	:= {}
Local nPos   	:= 0
Local nValIV 	:= 0
Local nX     	:= 0
Local nZ     	:= 0
Local cItem  	:= ""
Local cFilTrf	:= ""
Local cPe	    := ""
Local cCpoCusto := GetMV("MV_CPOCUS",,"U")
Local lCustPad  := .T.
DEFAULT lRemito:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
If !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
EndIf
If !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
EndIf

If (Type('l103Auto') <> 'U' .And. l103Auto) .And. Len(aAutoItens) > 0 .And. (nPos:= aScan(aAutoItens[nItem],{|x|Trim(x[1])== "D1_CUSTO" })) > 0
	  If lRemito
	  	aADD(aCusto,{aAutoItens[nItem,nPos,2],0.00,0.00,SF4->F4_CREDIPI,;
			SF4->F4_CREDICM,;
			"",;
			"",;
			SD1->D1_COD,;
			SD1->D1_LOCAL,;
			SD1->D1_QUANT,;
			0 ,;
			SF4->F4_CREDST,;
			0,;
			0,;
			SF4->F4_PISCOF,;
			SF4->F4_PISCRED,;
			;
			})

	 Else
		aADD(aCusto,{aAutoItens[nItem,nPos,2],0.00,0.00,SF4->F4_CREDIPI,;
			SF4->F4_CREDICM,;
			MaFisRet(nItem,"IT_NFORI"),;
			MaFisRet(nItem,"IT_SERORI"),;
			SD1->D1_COD,;
			SD1->D1_LOCAL,;
			SD1->D1_QUANT,;
			If(SF4->F4_IPI=="R",MaFisRet(nItem,"IT_VALIPI"),0) ,;
			SF4->F4_CREDST,;
			MaFisRet(nItem,"IT_VALSOL"),;
			MaRetIncIV(nItem,"1"),;
			SF4->F4_PISCOF,;
			SF4->F4_PISCRED,;
			MaFisRet( nItem, "IT_VALPS2" );
			})
	 EndIf
Else
	//Tirar o valor dos impostos variaveis que incidem na nota
	 If lRemito
	 	nValIV	:=0
	 Else

		nValIV	:=	MaRetIncIV(nItem,'2')
	EndIf
	If SD1->D1_COD == Left(SuperGetMV('MV_PRODIMP'), Len(SD1->D1_COD))
		If lRemito

			aADD(aCusto,{SD1->D1_TOTAL,;
					0,;
					0,;
					SF4->F4_CREDIPI,;
					SF4->F4_CREDICM,;
					"",;
					"",;
					SD1->D1_COD,;
					SD1->D1_LOCAL,;
					SD1->D1_QUANT,;
					0 ,;
					SF4->F4_CREDST,;
					0,;
					0,;
					SF4->F4_PISCOF,;
					SF4->F4_PISCRED,;
					0;
					})

		Else

			aADD(aCusto,{MaFisRet(nItem,"IT_TOTAL")-IIF(cTipo == "P".Or.SF4->F4_IPI=="R",0,MaFisRet(nItem,"IT_VALIPI"))+MaFisRet(nItem,"IT_VALICM")+MaFisRet(nItem,"IT_VALCMP")-If(IIf(SF4->(FieldPos("F4_INCSOL")) > 0,SF4->F4_INCSOL=="S",.F.),MaFisRet(nItem,"IT_VALSOL"),0)-nValIV,;
				MaFisRet(nItem,"IT_VALIPI"),;
				MaFisRet(nItem,"IT_VALICM"),;
				SF4->F4_CREDIPI,;
				SF4->F4_CREDICM,;
				MaFisRet(nItem,"IT_NFORI"),;
				MaFisRet(nItem,"IT_SERORI"),;
				SD1->D1_COD,;
				SD1->D1_LOCAL,;
				SD1->D1_QUANT,;
				If(SF4->F4_IPI=="R",MaFisRet(nItem,"IT_VALIPI"),0) ,;
				SF4->F4_CREDST,;
				MaFisRet(nItem,"IT_VALSOL"),;
				MaRetIncIV(nItem,"1"),;
				SF4->F4_PISCOF,;
				SF4->F4_PISCRED,;
				MaFisRet( nItem, "IT_VALPS2" );
				})
        EndIf
	Else
		If lRemito
			aADD(aCusto,{SD1->D1_TOTAL,;
					0,;
					0,;
					SF4->F4_CREDIPI,;
					SF4->F4_CREDICM,;
					"",;
					"",;
					SD1->D1_COD,;
					SD1->D1_LOCAL,;
					SD1->D1_QUANT,;
					0 ,;
					SF4->F4_CREDST,;
					0,;
					0,;
					SF4->F4_PISCOF,;
					SF4->F4_PISCRED,;
					0;
					})

		Else

			aADD(aCusto,{MaFisRet(nItem,"IT_TOTAL")-IIF(cTipo == "P".Or.SF4->F4_IPI=="R",0,MaFisRet(nItem,"IT_VALIPI"))+MaFisRet(nItem,"IT_VALCMP")-If(IIf(SF4->(FieldPos("F4_INCSOL")) > 0,SF4->F4_INCSOL=="S",.F.),MaFisRet(nItem,"IT_VALSOL"),0)-nValIV,;
				MaFisRet(nItem,"IT_VALIPI"),;
				MaFisRet(nItem,"IT_VALICM"),;
				SF4->F4_CREDIPI,;
				SF4->F4_CREDICM,;
				MaFisRet(nItem,"IT_NFORI"),;
				MaFisRet(nItem,"IT_SERORI"),;
				SD1->D1_COD,;
				SD1->D1_LOCAL,;
				SD1->D1_QUANT,;
				If(SF4->F4_IPI=="R",MaFisRet(nItem,"IT_VALIPI"),0) ,;
				SF4->F4_CREDST,;
				MaFisRet(nItem,"IT_VALSOL"),;
				MaRetIncIV(nItem,"1"),;
				SF4->F4_PISCOF,;
				SF4->F4_PISCRED,;
				MaFisRet( nItem, "IT_VALPS2" );
				})
        EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao considerar o custo de uma entrada por devolucao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Sergio Fuzinaka - 06.06.02 ÄÙ
If SD1->D1_TIPO == "D" .And. SF4->F4_DEVZERO == "2"
	aRet := {{0,0,0,0,0}}
ElseIf SD1->D1_TIPODOC == "64"  //remito de transferencia usar o mesmo custo do remito de saida
	aSD2:=SD2->(GetArea())
	SD2->(DbSetOrder(3))
	cFilTrf := If( Empty(xFilial("SD2")) , xFilial("SD2") , If( SF1->(FieldPos("F1_FILORIG")) > 0 , SF1->F1_FILORIG, F1_FILORIG ) )
	cForOri := RetForOri(cFilTrf)
	cItem:=StrZero(Val(SD1->D1_ITEMORI),TamSX3("D2_ITEM")[1])
	SD2->( MsSeek(cFilTrf+SD1->D1_DOC+SD1->D1_SERIE+cForOri+SD1->D1_COD+cItem) )
	aRet:={{SD2->D2_CUSTO1,SD2->D2_CUSTO2,SD2->D2_CUSTO3,SD2->D2_CUSTO4,SD2->D2_CUSTO5}}
	SD2->(RestArea(aSD2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar o parametro MV_CPOCUS quando Remito nao-valorizado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf aCfgNf[18] .And. SD1->D1_TOTAL == 0   // aCfgNf[SlRemito]
   If cCpoCusto == "M"	//considera o custo medio
	  aCMAtu := PegaCMAtu(SD1->D1_COD,SD1->D1_LOCAL)
   ElseIf cCpoCusto == "U"	//considera o ultimo preco de compra do produto
      aCMAtu  := Array(5)
      SB1->(DBSetOrder(1))
	  If SB1->(MsSeek(xFilial("SB1")+SD1->D1_COD))
	     aCMAtu[1]  := RetFldProd(SB1->B1_COD,"B1_UPRC")
	     aCMAtu[2]  := xMoeda(RetFldProd(SB1->B1_COD,"B1_UPRC"),1,2,dDatabase)
	     aCMAtu[3]  := xMoeda(RetFldProd(SB1->B1_COD,"B1_UPRC"),1,3,dDatabase)
	     aCMAtu[4]  := xMoeda(RetFldProd(SB1->B1_COD,"B1_UPRC"),1,4,dDatabase)
	     aCMAtu[5]  := xMoeda(RetFldProd(SB1->B1_COD,"B1_UPRC"),1,5,dDatabase)
	  EndIf
   EndIf
   If Len(aCMAtu) == 0
	  aRet := {{0,0,0,0,0}}
   Else
      aRet := Array(1,5)
	  For nX := 1 to 5
         aRet[1][nX]  := (aCMAtu[nX]*SD1->D1_QUANT)
	  Next nX
   EndIf
Else
	aRet := RetCusEnt(aDupl,aCusto,cTipo)
	If SF4->F4_AGREG == "N"
		For nX := 1 to Len(aRet[1])
			aRet[1][nX] := If(aRet[1][nX]>0,aRet[1][nX],0)
		Next nX
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ LOCXPE(68)-Ponto de entrada utilizado para manipular os valores |
//|            do custo de entrada nas 5 moedas.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPe	:= LOCXPE(68)
If !Empty(cPe)
	uRet := ExecBlock(cPE,.F.,.F.,{aRet})
	If Valtype(uRet) == "A" .And. Len(uRet) > 0
		For nX := 1 To Len(uRet)
			For nZ:=1 To 5
				If Valtype(uRet[nX,nZ]) != "N"	//Uso o array original se retorno nao for numerico
					lCustPad := .F.
					Exit
				EndIf
			Next nZ
		Next nX
		If lCustPad
			aRet := aClone(uRet)
		EndIf
	EndIf
EndIf

Return aRet[1]


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXATUMOEDA ºAutor  ³Paulo Eduardo       º Data ³  25/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para limpar aCols caso a moeda seja modificada apos     º±±
±±º          ³importacao ou digitacao de um item.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LocxAtuMoeda(aHeader,aCols)
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Pos. 1 Zera Dig. Cliente, Pos. 2 Zera Dig. Forn.(MV_ZERADIG)                    ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cZerar 	:= SuperGetMV("MV_ZERADIG")
Local cVarCont	:= Right(aCfgNF[5],2)+"_ITEM"   // aCfgNF[SAliasCols]
Local cItem		:= ""
Local lZerar	:= .F.
Local nX		:= 0
Local lDel		:=.T.
Local nLin		:= 1
Static nMoedAnt
If (aCfgNF[2]  == "SA1" .And. Right(cZerar,1) == "1") .Or.;
	   (aCfgNF[2]  == "SA2" .And. Left(cZerar,1) == "1")     // aCfgMF[ScCliFor]
	lZerar	:= (nMoedAnt <> nMoedaNF)    // verifica se alterou a moeda
	nMoedAnt := nMoedaNF
EndIf

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Verifica se o acols deve ser zerado na digitacao dos doc.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If Len(aCols) > 0 .and. !Empty(aCols[1][2]) .And. lZerar
	aCols := {}
	MaFisClear()
	aAdd(aCols,Array(Len(aHeader)+1))
	For nX := 1 to Len(aHeader)
		If Trim(aHeader[nX][2]) == cVarCont
			cVarCont := aCfgNF[5]+"->"+cVarCont  // aCfgNf[SAliasCols]
			aCols[Len(aCols)][nX] 	:= IIF(cItem<>Nil .AND. !Empty(cItem),cItem,StrZero(1,Len(&cVarCont)))
		Else//If ( aHeader[nX][10] <> "V")   // existem campos vituais que devem aparecer na tela exp. Tipo de Operacao
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2],.T.)
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next nX
	oGetDados:Refresh()
    // Limpa Tela de Qtd. Total dos Produtos
    lDel := Iif(Len(oBSomaItens:AARRAY)>0,.T.,.F.)
	While lDel
		nLin:= Len(oBSomaItens:AARRAY)
		If Len(oBSomaItens:AARRAY) == 1
			oBSomaItens:AARRAY[nLin,1] := ''
			oBSomaItens:AARRAY[nLin,2] := 0
			lDel:=.F.
		Else
			Adel(oBSomaItens:AARRAY,nLin)
			ASize(oBSomaItens:AARRAY,Len(oBSomaItens:AARRAY)-1)
		EndIf
	EndDo

	nTotQtIte:= 0
	oBSomaItens:Refresh()
	ModxAtuObj()
EndIf


Return aCols
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TotalQtd  ºAutor  ³Alexandre Silva     º Data ³  20/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona o browse de contador de quantidade.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LocxGen()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TotalQtd(oDlg,aPos)

Local oBSomaQtd 	:= 	Nil
Local aCabProd   	:= 	{RetTitle("B0_COD"),RetTitle("D1_QUANT")}
Local aLinProd		:=	{{'',0}}
Local cPictProd		:=	PesqPict("SB1","B1_COD")
Local cPictQuant	:=	PesqPict("SD1","D1_QUANT")

oBSomaQtd:= TwBrowse():New(aPos[1],aPos[2],aPos[3],aPos[4],,aCabProd,{40,40},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oBSomaQtd:SetArray(aLinProd)
oBSomaQtd:bLine := { || {Transform(aLinProd[oBSomaQtd:nAT][1],cPictProd),Transform(aLinProd[oBSomaQtd:nAT][2],cPictQuant)}}
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³CARGO e usada para controlar a exclusao da linha do acols, porque,³
  ³a funcao de exclusao executa duas vezes a mesma funcao.           ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
oBSomaQtd:CARGO := .T.

Return oBSomaQtd

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuContQt ºAutor  ³Alexandre Silva     º Data ³  20/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a atualizacao do browse de contador de quantidade.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LocxGen()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AtuContQt()
Local cPref		:= 	Right(aCfgNF[5],2)
Local nPosQtd 	:= 	aScan(aHeader,{|x| AllTrim(x[2]) == (cPref + '_QUANT')} )
Local nPosCod	:=	aScan(aHeader,{|x| AllTrim(x[2]) == (cPref + '_COD')} )
Local nIteFound :=	0
Local nNewItem	:=	0
Local nOldItem	:=	0
Local nNewQtd	:=	0
Local nOldQtd	:=	0
Local cNewPro	:=	''
Local cOldPro	:=	''
Local cMemVar	:= 	ReadVar()
Local lInclui	:=	.F.
Local lAltera	:=	.F.
Local lExclui 	:= 	.F.
Local aSB1area	:=	{}

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Verifica se alteracao esta sendo feito do campo COD,ou QUANT.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If cMemVar == 'M->'+cPref+'_COD' .And. Type('M->'+cPref+'_COD') == "C"
	If aCols[OGETDADOS:OBROWSE:NAT,nPosCod] <> &cMemVar .And.	! aCols[OGETDADOS:OBROWSE:NAT,Len(aCols[OGETDADOS:OBROWSE:NAT])]	//Verifica se o conteudo do acols  foi alterado
		nOldItem	:= 	aScan(oBSomaItens:AARRAY,{|x| AllTrim(x[1]) == Alltrim(aCols[OGETDADOS:OBROWSE:NAT,nPosCod])})
		nNewItem	:= 	aScan(oBSomaItens:AARRAY,{|x| AllTrim(x[1]) == Alltrim(&cMemVar)})
		nOldQtd		:=	aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
		nNewQtd		:=	aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
		cOldPro		:=	aCols[OGETDADOS:OBROWSE:NAT,nPosCod]
		cNewPro		:=	&cMemVar
		If nNewItem <> 0
			lAltera		:= .T.
		Else
			aSB1area	:=	SB1->(GetArea())
			SB1->(dbSetOrder(1))
			If SB1->(dbSeek(xFilial('SB1')+cNewPro))
				lInclui		:= .T.
			EndIF
			RestArea(aSB1area)
		EndIf
		If ! aoSbx[1]:lActive .Or. ! oBSomaItens:lActive
			aoSbx[1]:Enable()
			oBSomaItens:Enable()
		EndIf
	EndIf
Else
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Se cMemVar esta em branco esta sendo chamado   a partir da funcao de³
	  ³exclusao.                                                           ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If Empty(cMemVar) .Or. (cMemVar != 'M->'+cPref+'_QUANT' .And. AtIsRotina("__MODDELOK"))
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³CARGO e usada para controlar a exclusao da linha do acols, porque,³
		  ³a funcao de exclusao executa duas vezes a mesma funcao.           ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If oBSomaItens:CARGO
			nIteFound := aScan(oBSomaItens:AARRAY,{|x| AllTrim(x[1]) == Alltrim(aCols[OGETDADOS:OBROWSE:NAT,nPosCod])})
			If aCols[OGETDADOS:OBROWSE:NAT,Len(aCols[OGETDADOS:OBROWSE:NAT])] //Esta retornando apos a exclusao
				nNewQtd		:= 	aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
				cNewPro     :=  aCols[OGETDADOS:OBROWSE:NAT,nPosCod]
			Else//Esta excluindo
				nOldQtd		:= 	aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
				cOldPro    	:=  aCols[OGETDADOS:OBROWSE:NAT,nPosCod]
			EndIf
			lExclui := .T.
			oBSomaItens:CARGO := .F.
		Else
			oBSomaItens:CARGO := .T.
		EndIf
	Else
		If aCols[OGETDADOS:OBROWSE:NAT,nPosQtd] <> &cMemVar .And. ! aCols[OGETDADOS:OBROWSE:NAT,Len(aCols[OGETDADOS:OBROWSE:NAT])]//Verifica se o conteudo do acols  foi alterado
			nIteFound := aScan(oBSomaItens:AARRAY,{|x| AllTrim(x[1]) == Alltrim(aCols[OGETDADOS:OBROWSE:NAT,nPosCod])})
			cOldPro := aCols[OGETDADOS:OBROWSE:NAT,nPosCod]
			If nIteFound <> 0
				nOldQtd	:= aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
				lAltera	:= .T.
	    		If cMemVar != 'M->'+cPref+'_QTSEGUM'
					nNewQtd := &cMemVar
				Else
				    // Caso fator de conversão seja ZERO, nao altera nada na qtde. acumulada
					aSB1area	:=	SB1->(GetArea())
					SB1->(dbSetOrder(1))
					If SB1->(dbSeek(xFilial('SB1')+ cOldPro )) .And. SB1->B1_CONV > 0
						nNewQtd := ConvUM(cOldPro,0,&cMemVar,1)
					Else
						lAltera := .F.
					EndIF
					RestArea(aSB1area)
				EndIf
			Else
				cNewPro := aCols[OGETDADOS:OBROWSE:NAT,nPosCod]
				lInclui	:= .T.
	    		If cMemVar != 'M->'+cPref+'_QTSEGUM'
					nNewQtd := &cMemVar
				Else
				    // Caso fator de conversão seja ZERO, nao altera nada na qtde. acumulada
					aSB1area	:=	SB1->(GetArea())
					SB1->(dbSetOrder(1))
					If SB1->(dbSeek(xFilial('SB1')+ cOldPro )) .And. SB1->B1_CONV > 0
						nNewQtd := ConvUM(cOldPro,0,&cMemVar,1)
					Else
						lInclui := .F.
					EndIF
					RestArea(aSB1area)
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Do Case
	Case lInclui
		If Len(oBSomaItens:AARRAY) == 1 .And. Empty(oBSomaItens:AARRAY[1,1])
			oBSomaItens:AARRAY[1,1] := cNewPro
			oBSomaItens:AARRAY[1,2] := nNewQtd
		Else
			AADD(oBSomaItens:AARRAY,{Alltrim(cNewPro),nNewQtd})
			If nOldItem <> 0
				oBSomaItens:AARRAY[nOldItem,2] -= aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
				If oBSomaItens:AARRAY[nOldItem,2] == 0
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³Se a quantidade zerar excluo o item do array.³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					Adel(oBSomaItens:AARRAY,nOldItem)
					ASize(oBSomaItens:AARRAY,Len(oBSomaItens:AARRAY)-1)
				EndIf
			EndIf
			aSort(oBSomaItens:AARRAY,,,{|cItemX,cItemY| cItemX[1] < cItemY[1]})
		EndIf
	Case lAltera
		If nNewItem <> nOldItem
			oBSomaItens:AARRAY[nNewItem,2] += aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
			If nOldItem <> 0
				oBSomaItens:AARRAY[nOldItem,2] -= aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
				If oBSomaItens:AARRAY[nOldItem,2] == 0
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³Se a quantidade zerar excluo o item do array.³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					Adel(oBSomaItens:AARRAY,nOldItem)
					ASize(oBSomaItens:AARRAY,Len(oBSomaItens:AARRAY)-1)
				EndIf
			EndIf
		Else
			If nNewQtd > 0
				oBSomaItens:AARRAY[nIteFound,2] += nNewQtd
			EndIf
			If nOldQtd > 0
				oBSomaItens:AARRAY[nIteFound,2] -= nOldQtd
			EndIf
		EndIf
	Case lExclui
		If aCols[OGETDADOS:OBROWSE:NAT,Len(aCols[OGETDADOS:OBROWSE:NAT])] //Voltando a exclusao do item
			If nIteFound <> 0
				oBSomaItens:AARRAY[nIteFound,2] += nNewQtd
			Else
				If Len(oBSomaItens:AARRAY) == 1 .And. Empty(oBSomaItens:AARRAY[1,1])
					oBSomaItens:AARRAY[1,1] := cNewPro
					oBSomaItens:AARRAY[1,2] := nNewQtd
				Else
					AADD(oBSomaItens:AARRAY,{Alltrim(cNewPro),nNewQtd})
					aSort(oBSomaItens:AARRAY,,,{|cItemX,cItemY| cItemX[1] < cItemY[1]})
				EndIf
			EndIf
		Else//Excluindo o item
			If nIteFound <> 0
				oBSomaItens:AARRAY[nIteFound,2] -= nOldQtd
				If oBSomaItens:AARRAY[nIteFound,2] == 0
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³Se a quantidade zerar excluo o item do array.³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	        		If Len(oBSomaItens:AARRAY) == 1
						oBSomaItens:AARRAY[nIteFound,1] := ''
						oBSomaItens:AARRAY[nIteFound,2] := 0
					Else
						Adel(oBSomaItens:AARRAY,nIteFound)
						ASize(oBSomaItens:AARRAY,Len(oBSomaItens:AARRAY)-1)
					EndIf
				EndIf
			EndIf
		EndIf
EndCase
/*Atualizacao da quantidade total*/
If lAltera .Or. lInclui .Or. lExclui
	nTotQtIte -= nOldQtd
	nTotQtIte += nNewQtd
	oBSomaItens:Refresh()
	ModxAtuObj()
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuLoadQt ºAutor  ³Alexandre Silva     º Data ³  01/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o browse de quantidade, nas chamadas de vizualiza- º±±
±±ºDesc.     ³cao das notas.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LocxGen()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AtuLoadQt(lAtuTotal)
Local cPref		:= 	Right(aCfgNF[5],2)
Local nPosQtd 	:= 	aScan(aHeader,{|x| AllTrim(x[2]) == (cPref + '_QUANT')} )
Local nPosCod	:=	aScan(aHeader,{|x| AllTrim(x[2]) == (cPref + '_COD')} )
Local nItem		:=	0
Local nVlrTot	:=	0

DEFAULT lAtuTotal  := .F.

If Type("oBSomaItens")=="O"
    If lAtuTotal
       For nItem := 1 to Len(oBSomaItens:AARRAY)
          oBSomaItens:AARRAY[nItem,2]  := 0
       Next nItem
    EndIf
	For nItem := 1 to Len(aCols)
	    If !aCols[nItem][Len(aCols[nItem])]
		   nIteFound := aScan(oBSomaItens:AARRAY,{|x| AllTrim(x[1]) == Alltrim(aCols[nItem,nPosCod])})
		   If nIteFound <> 0
			  oBSomaItens:AARRAY[nIteFound,2] +=	aCols[nItem,nPosQtd]
		   Else
	   		  If Len(oBSomaItens:AARRAY) == 1 .And. Empty(oBSomaItens:AARRAY[1,1])
				 oBSomaItens:AARRAY[1,1] += aCols[nItem,nPosCod]
				 oBSomaItens:AARRAY[1,2] += aCols[nItem,nPosQtd]
			  Else
				 AADD(oBSomaItens:AARRAY,{Alltrim(aCols[nItem,nPosCod]),aCols[nItem,nPosQtd]})
				 aSort(oBSomaItens:AARRAY,,,{|cItemX,cItemY| cItemX[1] < cItemY[1]})
			  EndIf
		   EndIf
		   nVlrTot += aCols[nItem,nPosQtd]
		EndIf
	Next nItem

	nTotQtIte := nVlrTot
	oBSomaItens:Refresh()

	If ! aoSbx[1]:lActive .Or. ! oBSomaItens:lActive
		aoSbx[1]:Enable()
		oBSomaItens:Enable()
	EndIf
Endif
Return nVlrTot
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SetValItemºAutor  ³Alexandre Silva     º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o AHeader para executar uma validacao de campo via   º±±
±±ºDesc.     ³codigo.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ ExpA1 = aAlterar[1,1]:= 'Nome do campo.' 				  ³±±
±±³          ³         aAlterar[1,2]:= 'Validacao'                        ³±±
±±³          ³ ExpN1 = Onde colocar a validacao 1-Inicio,2-Final          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Geral()                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SetValItem(aAlterar,nPos)
Local nItem		:= 0
Local nPosItem  := 0
Local cValid	:= ''
Default nPos	:= 2

For nItem := 1 to Len(aAlterar)
	cValid	 := ''
	nPosItem := aScan(aHeader,{|x| AllTrim(x[2]) == aAlterar[nItem,1]} )
	If nPosItem <> 0
		If nPos == 2
			If ! Empty(aHeader[nPosItem,6]) .And. ! Empty(aAlterar[nItem,2])
				cValid := ' .And. '
			EndIf
			cValid += Alltrim(aAlterar[nItem,2])
			aHeader[nPosItem,6]	:= Alltrim(aHeader[nPosItem,6]) + cValid
		Else
			cValid := Alltrim(aAlterar[nItem,2])
			If ! Empty(aHeader[nPosItem,6]) .And. ! Empty(aAlterar[nItem,2])
				cValid += ' .And. '
			EndIf
			aHeader[nPosItem,6]	:=  cValid  + Alltrim(aHeader[nPosItem,6])
		EndIf
	EndIf
Next nItem

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxN466ForF6 ³ Autor ³ Gilson da Silva     ³ Data ³07.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de importacao de Nota Fiscal de Entrada/Saida para o  ³±±
±±³			 | rateio do custo dos produtos na emissao da Nota de Debito  ³±±
±±³			 | e Credito                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LxN466ForF6()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA466N                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LxN466ForF6(nTipo)
Local aRecs    		:= {}
Local aRet     		:= {}
Local aAreaSD1 		:= SD1->(GetArea())
Local aAreaSD2 		:= SD2->(GetArea())
Local nX            := 0
Local nY		    := 0
Local nSF1			:= 0
Local cWhile 		:= ""
Local cCondicao		:= ""
Local cQuery    	:= ""
Local aCposF4		:= {}
Local lQuery 		:= .F.
Local aStruSD1		:= {}
Local cAliasSD1		:= "SD1"
Local aStruSD2		:= {}
Local cAliasSD2		:= "SD2"
Local nUsado		:= Len(aHeader)
Local nVlrTotal		:= 0
Local nPProduto     := 0
Local nPLocal	    := 0
Local nPTes    	    := 0
Local nPSegum 	    := 0
Local nPConta 		:= 0
Local nPItemCta     := 0
Local nPCCusto      := 0
Local nPPeso        := 0
Local nPUM	        := 0
Local nPTotal    	:= 0
Local nPVlUnit  	:= 0
Local nPItem        := 0
Local nPNfOrig      := 0
Local nPSeriOri     := 0
Local nPItemOri     := 0
Local nPLote 		:= 0
Local nPSubLote     := 0
Local nPDtLote      := 0
Local nPLocaliz     := 0
Local cItem	   	    := StrZero(0,TamSX3('D1_ITEM')[1])
Local nDifTotal		:= 0
Local nDecs			:= MsDecimais(MAFISRET(,'NF_MOEDA'))
Local cPerg			:= "MT466E"+Space(Len(SX1->X1_GRUPO)-6)
Local cPe			:= LocxPE(45)
Local cPe54			:= LocxPE(54)
Local cOldFilter    := ' '
Local cAlias		:= ' '
Local nIndex        := 0
Local lPerg			:= .F.
Local lPE66         := .F.
Local aColsBkp      := aCols
Local cPe74			:= LocxPE(74)
Local lAltProv	 	:= .F.
Local nPProvEn		:= 0
Local nTAFS_EDT	:= TamSx3("AFS_EDT")[1]
Local cFilSD1	:= xFilial("SD1")
Local cFilSF4	:= xFilial("SF4")
local cFilAFN	:= xFilial("AFN")
Local nValFact := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MV_IMPPMS utiizado para Importar PMS amarrado a uma Factura de Entrada,          ³
//³               funciona se o parametro mv_par07(Agrupa produtos)=="NAO"           ³
//³  												 .T.-Ligado / .F.-Desligado"     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lMV_IMPPMS:= SuperGetMv("MV_IMPPMS",.F.,.F.)

Private aValFact := {}
#IFDEF TOP
	lQuery	:=	TcSrvType()<>"AS/400"
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os campos de cabeçalho obrigatorios  ³
//³para o calculo de impostos  estão preenchidos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DBSetOrder(2))
If  (StrZero(nTipo,2) $ '06/07')    // NCP / NDI
	If Empty(M->F2_CLIENTE).Or.Empty(M->F2_LOJA).Or. Empty(M->F2_DOC).Or. Iif(cPaisLoc=="ARG",Empty(M->F2_SERIE),.F.)
//		Aviso(STR0038,STR0075,{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
		Return .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³   01 -  Valor da nota        mv_par01            ³
	//³   02 -  Fornecedor/Cliente   mv_par02            ³
	//³   03 -  Loja                 mv_par03            ³
	//³   04 -  TES                  mv_par04            ³
	//³   05 -  Data Inicial         mv_par05            ³
	//³   06 -  Data Final           mv_par06            ³
	//³   07 -  Aglutina produtos    mv_par07 Sim x Nao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SX1->(DbSetOrder(1))
	SX1->(MsSeek(cPerg+'02'))
	Reclock('SX1',.F.)
	Replace	X1_CNT01	With	M->F2_CLIENTE
	MsUnLock()
	SX1->(MsSeek(cPerg+'03'))
	Reclock('SX1',.F.)
	Replace	X1_CNT01	With	M->F2_LOJA
	MsUnLock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validar o TES digitado nas perguntas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !lPerg
		lPerg	:=	Pergunte(cPerg,.T.)
		If !lPerg
			Return
		Else
			If mv_par04 > '500'
				SF4->(DbSetOrder(1))
				SF4->(MsSeek(cFilSF4+mv_par04))
				If SF4->F4_ESTOQUE <> "S" .Or. ( SF4->F4_QTDZERO <> "1" )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de Entrada para permitir outros tipos de TES  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cPE := LOCXPE(66)
					If !Empty(cPE)
						lPE66 := ExecBlock(cPE,.F.,.F.,{mv_par04})
						If ValType(lPE66)<>"L"
							lPE66:= .F.
						EndIf
					EndIf
					cPe:=""

					If !lPE66
					    //"Atenção"###"O TES selecionado nao e valido (O TES deve atualizar STOCK e permitir quantidade zero)."
					    //"Item Ped"
						Aviso(STR0033,STR0034, {STR0035},2)
						lPerg	:=	.F.
					EndIf
				Endif
			Else
			    //"Atenção"###"O sentido do movimento do TES selecionado nao e valido para o tipo de documento digitado"
			    //"Item Ped"
				Aviso(STR0033,STR0036, {STR0035},2)
				lPerg	:=	.F.
			Endif
		Endif
	Enddo

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SF1"))
	While !SX3->(EOF()) .And. SX3->X3_ARQUIVO == "SF1"
		If SX3->X3_BROWSE == "S" .And. cNivel >= SX3->X3_NIVEL
			AAdd(aCposF4,SX3->X3_CAMPO)
		Endif
		SX3->(DbSkip())
	Enddo

	cCondicao 	+= "DTOS(F1_DTDIGIT)>='"+DTOS(mv_par05)+"'.AND."
	cCondicao 	+=	"DTOS(F1_DTDIGIT)<='"+DTOS(mv_par06)+"'.AND."
	cCondicao	+= "F1_TIPO=='N'"
	cSeek			:=	"xFilial('SF1')"
	cWhile 		:=	"!EOF() .And. F1_FILIAL== '" + xFilial("SF1")+"'"
	If !Empty(mv_par02).And.!Empty(mv_par03)
		cWhile	+= " .And. F1_FORNECE=='"+mv_par02+"'.AND.F1_LOJA=='"+mv_par03+"'"
		cSeek		+= "+'"+mv_par02+"'+'"+mv_par03+"'"
	EndIf


	aRet 	:= LocxF4("SF1",2,cWhile,cSeek,aCposF4,,'Facturas originales',cCondicao,.T.)  // Retorna os Recnos das linhas selecionadas

	If ValType(aRet)=="A" .And. Len(aRet)==3
		aRecs := aRet[3]
	EndIf

	If ValType(aRecs)=="A" .And. ValType(aRecs)=="A" .And. Len(aRecs) > 0

		nPItem   :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_ITEM'})
		nPProduto:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_COD'})
		nPLocal	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_LOCAL'})
		nPTes    :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_TES'})
		nPSegum  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_SEGUM'})
		nPConta  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_CONTA'})
		nPItemCta:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_ITEMCC'})
		nPCCusto :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_CCUSTO'})
		nPPeso	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_PESO'})
		nPUM     :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_UM'})
		nPTotal	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_TOTAL'})
		nPVlUnit :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_PRCVEN'})
		nPNfOri  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_NFORI'})
		nPSeriOri:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_SERIORI'})
		nPItemOri:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_ITEMORI'})
		nPLote   :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_LOTECTL'})
		nPSubLote:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_NUMLOTE'})
		nPDtLote :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_DTVALID'})
		nPProvEn := Ascan(aHeader,{|x| Alltrim(x[2]) == 'D2_PROVENT'})

		aCols	 :=	{}
		For nSF1:=1 To Len(aRecs)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os itens da nota de origem                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF1->(MsGoto(aRecs[nSF1]))
			dbSelectArea("SD1")
			dbSetOrder(1)
			If Empty(aStruSD1)
				aStruSD1 := SD1->(dbStruct())
			EndIf
			If lQuery .And. aScan(aStruSD1,{|x| x[2]=="M"})==0
				cAliasSD1 := "SD1"
				cQuery := "SELECT * "
				cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
				cQuery += "WHERE "
				cQuery += "SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
				cQuery += "SD1.D1_DOC='"+SF1->F1_DOC+"' AND "
				cQuery += "SD1.D1_SERIE='"+SF1->F1_SERIE+"' AND "
				cQuery += "SD1.D1_FORNECE='"+SF1->F1_FORNECE+"' AND "
				cQuery += "SD1.D1_LOJA='"+SF1->F1_LOJA+"' AND "
				cQuery += "SD1.D1_FORMUL='"+SF1->F1_FORMUL+"' AND "
				cQuery += "SD1.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(SD1->(IndexKey()))
				cQuery := ChangeQuery(cQuery)

				dbSelectArea("SD1")
				dbCloseArea()
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
				For nX := 1 To Len(aStruSD1)
					If aStruSD1[nX][2] <> "C"
						TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
					EndIf
				Next nX
			Else
				MsSeek(cFilSD1+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			EndIf

			If nPItem > 0
				cItem :=strzero(0,Len(SD2->D2_ITEM))
			EndIf

			While !Eof() .And. (cAliasSD1)->D1_FILIAL  == cFilSD1  .And.;
								(cAliasSD1)->D1_DOC 	== SF1->F1_DOC 		.And.;
								(cAliasSD1)->D1_SERIE 	== SF1->F1_SERIE 	.And.;
								(cAliasSD1)->D1_FORNECE	== SF1->F1_FORNECE 	.And.;
								(cAliasSD1)->D1_LOJA 	== SF1->F1_LOJA

				If SF1->F1_FORMUL==(cAliasSD1)->D1_FORMUL .And. ;
					( cPaisLoc == "BOL" .Or. Empty((cAliasSD1)->D1_ORIGLAN) .Or. (cAliasSD1)->D1_ORIGLAN $"FD|F | D" )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se deve aglutinar os itens da nota fiscal de entrada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If mv_par07 <> 1
						nX := 0
					Else
						nX	:= aScan(aCols, { |x| x[nPProduto] == (cAliasSD1)->D1_COD .And.;
						x[nPLocal] == (cAliasSD1)->D1_LOCAL  })
					EndIf
					If nX == 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Faz a montagem de uma linha em branco no aCols.              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Aadd(aCols,	Array(nUsado+1))
						nX	:= Len(aCols)
						For nY := 1 to Len(aHeader)
							aCols[nX][nY] := CriaVar(aHeader[nY][2])
						Next nY
						aCols[nX][nUsado+1] := .F.
						If nPItem > 0
							cItem	:=	Soma1(cItem)
							If nPItem 	<> 0	;	aCols[nX,nPItem]  := cItem	;	EndIf
						Endif
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Preenche os campos com base nas notas originais              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols[nX,nPProduto] 	:= (cAliasSD1)->D1_COD
					aCols[nX,nPLocal]   	:= (cAliasSD1)->D1_LOCAL
					aCols[nX,nPTes]      	:= MV_PAR04

					If nPSegum 	<>	0	;	aCols[nX,nPSegum]  	:= (cAliasSD1)->D1_SEGUM	; 	EndIf
					If nPConta 	>	0	;	aCols[nX,nPConta]	:= (cAliasSD1)->D1_CONTA	; 	Endif
					If nPItemCta>	0 	; 	aCols[nX,nPItemCta]	:= (cAliasSD1)->D1_ITEMCTA	; 	Endif
					If nPCCusto >	0 	; 	aCols[nX,nPCCusto] 	:= (cAliasSD1)->D1_CC 		; 	Endif
					If nPNfOri >	0 	; 	aCols[nX,nPNfOri]	:= (cAliasSD1)->D1_DOC  	; 	Endif
					If nPSeriOri >	0 	; 	aCols[nX,nPSeriOri]	:= (cAliasSD1)->D1_SERIE	; 	Endif
  					If nPItemOri >	0 	; 	aCols[nX,nPItemOri]	:= (cAliasSD1)->D1_ITEM 	; 	Endif
					If nPPeso	<>	0	;	aCols[nX,nPPeso]  	+= (cAliasSD1)->D1_PESO		; 	EndIf
					If nPLote    >	0 	; 	aCols[nX,nPLote]	:= (cAliasSD1)->D1_LOTECTL 	; 	Endif
					If nPSubLote >	0 	; 	aCols[nX,nPSubLote]	:= (cAliasSD1)->D1_NUMLOTE	; 	Endif
  					If nPDtLote  >	0 	; 	aCols[nX,nPDtLote]	:= (cAliasSD1)->D1_DTVALID 	; 	Endif
					aCols[nX,nPUM]    := (cAliasSD1)->D1_UM
					aCols[nX,nPTotal] += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza os acumuladores do rateio                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrTotal  += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))

					If	!Empty(cPe)
						ExecBlock(cPe,.F.,.F.)
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ponto de Entrada p/ permitir alterar a provincia de entrega do cabecalho c/ a prov. da NF Original ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc == "ARG" .And. !Empty(cPe74)
						lAltProv := ExecBlock(cPE74,.F.,.F.)
						If ValType(lAltProv) <> "L"
							lAltProv := .F.
						EndIf
						If lAltProv
							M->F2_PROVENT := SF1->F1_PROVENT
							MaFisAlt("NF_PROVENT",SF1->F1_PROVENT)
							If nPProvEn > 0
								aCols[nX,nPProvEn] := (cAliasSD1)->D1_PROVENT
							EndIf
						EndIf
					EndIf

				EndIf
				If cPaisLoc == "ARG"
					nValFact := aScan(aValFact,{|x|x[1] == SF1->F1_DOC + SF1->F1_SERIE} )
					If nValFact > 0
						aValFact[nValFact][2]:= nVlrTotal
		   			Else
		    			Aadd(aValFact,{ SF1->F1_DOC + SF1->F1_SERIE , nVlrTotal})
					EndIf
				EndIf
				dbSelectArea(cAliasSD1)
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSD1)
				dbCloseArea()
				ChkFile("SD1")
				dbSelectArea("SD1")
			EndIf
		Next nSF1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o rateio dos Itens da Nota                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		For nX	:= 1 To Len(aCols)
			aCols[nX][nPTotal]	:= NoRound((aCols[nX][nPTotal]/nVlrTotal)*mv_par01,nDecs,@nDifTotal)
			If NoRound(nDifTotal,nDecs) >= (1/(10**nDecs))
				aCols[nX][nPTotal]	+= NoRound(nDifTotal,nDecs)
				nDifTotal 				-= NoRound(nDifTotal,nDecs)
			EndIf
			aCols[nX][nPVlUnit]	:= aCols[nX][nPTotal]
		Next nX

		If !Empty(cPe54)
			ExecBlock(cPe54,.F.,.F.,{nTipo})
		Endif

	Endif

ElseIf (StrZero(nTipo,2)  $ '08/09')     // NCI/NDP
	If Empty(M->F1_FORNECE).Or.Empty(M->F1_LOJA).Or. Empty(M->F1_DOC).Or. Iif(cPaisLoc=="ARG",Empty(M->F1_SERIE),.F.)
//		Aviso(STR0038,STR0075,{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
		Return .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³   01 -  Valor da nota        mv_par01            ³
	//³   02 -  Fornecedor/Cliente   mv_par02            ³
	//³   03 -  Loja                 mv_par03            ³
	//³   04 -  TES                  mv_par04            ³
	//³   05 -  Data Inicial         mv_par05            ³
	//³   06 -  Data Final           mv_par06            ³
	//³   07 -  Aglutina produtos    mv_par07 Sim x Nao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX1->(DbSetOrder(1))
	SX1->(MsSeek(cPerg+'02'))
	Reclock('SX1',.F.)
	Replace	X1_CNT01	With	M->F1_FORNECE
	MsUnLock()
	SX1->(MsSeek(cPerg+'03'))
	Reclock('SX1',.F.)
	Replace	X1_CNT01	With	M->F1_LOJA
	MsUnLock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validar o TES digitado nas perguntas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !lPerg
		lPerg	:=	Pergunte(cPerg,.T.)
		If !lPerg
			Return
		Else
			If mv_par04 <= '500'
				SF4->(DbSetOrder(1))
				SF4->(MsSeek(cFilSF4+mv_par04))
				If SF4->F4_ESTOQUE <> "S" .Or. ( SF4->F4_QTDZERO <> "1" )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de Entrada para permitir outros tipos de TES  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cPE := LOCXPE(66)
					If !Empty(cPE)
						lPE66 := ExecBlock(cPE,.F.,.F.,{mv_par04})
						If ValType(lPE66)<>"L"
							lPE66:= .F.
						EndIf
					EndIf
					cPe:=""

					If !lPE66
					    //"Atenção"###"O TES selecionado nao e valido (O TES deve atualizar STOCK e permitir quantidade zero)."
					    //"Item Ped"
						Aviso(STR0033,STR0034, {STR0035},2)
						lPerg	:=	.F.
					EndIf
				Endif
			Else
				Aviso(STR0033,STR0036, {STR0035},2)
				lPerg	:=	.F.
			Endif
		Endif
	EndDo

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SF1"))
	While !SX3->(EOF()) .And. SX3->X3_ARQUIVO == "SF1"
		If SX3->X3_BROWSE == "S" .And. cNivel >= SX3->X3_NIVEL
			AAdd(aCposF4,SX3->X3_CAMPO)
		Endif
		SX3->(DbSkip())
	Enddo

	cCondicao 	+= "DTOS(F1_EMISSAO)>='"+DTOS(mv_par05)+"'.AND."
	cCondicao 	+=	"DTOS(F1_EMISSAO)<='"+DTOS(mv_par06)+"'.AND."
	cCondicao	+= "F1_TIPO=='N'"
	cSeek			:=	"xFilial('SF1')"
	cWhile 		:=	"!EOF() .And. F1_FILIAL== '" + xFilial("SF1")+"'"
	If !Empty(mv_par02).And.!Empty(mv_par03)
		cWhile	+= " .And. F1_FORNECE=='"+mv_par02+"'.AND. F1_LOJA=='"+mv_par03+"'"
		cSeek		+= "+'"+mv_par02+"'+'"+mv_par03+"'"
	EndIf
	cOldFilter := SF1->(DbFilter())
	If !Empty(cOldFilter)
		SF1->(DbClearFilter())
	EndIf

	aRet 	:= LocxF4("SF1",2,cWhile,cSeek,aCposF4,,'Facturas originales',cCondicao,.T.)  // Retorna os Recnos das linhas selecionadas

	If !Empty(cOldFilter)
      	dbSelectArea("SF1")
 		Set Filter to &cOldFilter
   	EndIf

	If ValType(aRet)=="A" .And. Len(aRet)==3
		aRecs := aRet[3]
	EndIf

	If ValType(aRecs)=="A" .And. Len(aRecs) > 0
		nPItem   :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_ITEM'})
		nPProduto:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_COD'})
		nPLocal  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_LOCAL'})
		nPTes    :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_TES'})
		nPSegum  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_SEGUM'})
		nPConta  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_CONTA'})
		nPItemCta:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_ITEMCTA'})
		nPCCusto :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_CC'})
		nPPeso	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_PESO'})
		nPUM     :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_UM'})
		nPTotal	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_TOTAL'})
		nPVlUnit :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_VUNIT'})
		nPNfOri  :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_NFORI'})
		nPSeriOri:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_SERIORI'})
		nPItemOri:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_ITEMORI'})
		nPLote   :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_LOTECTL'})
		nPSubLote:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_NUMLOTE'})
		nPDtLote :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_DTVALID'})
		nPLocaliz:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_LOCALIZ'})
		nPProvEn := Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_PROVENT'})
		aCols	 :=	{}
		For nSF1:=1 To Len(aRecs)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os itens da nota de origem                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF1->(MsGoto(aRecs[nSF1]))
			dbSelectArea("SD1")
			dbSetOrder(1)
			If Empty(aStruSD1)
				aStruSD1 := SD1->(dbStruct())
			EndIf
			If lQuery .And. aScan(aStruSD1,{|x| x[2]=="M"})==0
				cAliasSD1 := "SD1"
				cQuery := "SELECT * "
				cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
				cQuery += "WHERE "
				cQuery += "SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
				cQuery += "SD1.D1_DOC='"+SF1->F1_DOC+"' AND "
				cQuery += "SD1.D1_SERIE='"+SF1->F1_SERIE+"' AND "
				cQuery += "SD1.D1_FORNECE='"+SF1->F1_FORNECE+"' AND "
				cQuery += "SD1.D1_LOJA='"+SF1->F1_LOJA+"' AND "
				cQuery += "SD1.D1_FORMUL='"+SF1->F1_FORMUL+"' AND "
				cQuery += "SD1.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(SD1->(IndexKey()))
				cQuery := ChangeQuery(cQuery)

				dbSelectArea("SD1")
				dbCloseArea()
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
				For nX := 1 To Len(aStruSD1)
					If aStruSD1[nX][2] <> "C"
						TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
					EndIf
				Next nX
			Else
				MsSeek(cFilSD1+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			EndIf
			While !Eof() .And. (cAliasSD1)->D1_FILIAL  == cFilSD1 	.And.;
								(cAliasSD1)->D1_DOC 	== SF1->F1_DOC 		.And.;
								(cAliasSD1)->D1_SERIE 	== SF1->F1_SERIE 	.And.;
								(cAliasSD1)->D1_FORNECE	== SF1->F1_FORNECE 	.And.;
								(cAliasSD1)->D1_LOJA 	== SF1->F1_LOJA

				If SF1->F1_FORMUL==(cAliasSD1)->D1_FORMUL .And. ;
					( cPaisLoc == "BOL" .Or. Empty((cAliasSD1)->D1_ORIGLAN) .Or. (cAliasSD1)->D1_ORIGLAN $"FD|F | D" )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se deve aglutinar os itens da nota fiscal de entrada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If mv_par07 <> 1
						nX := 0
					Else
						nX	:= aScan(aCols, { |x| x[nPProduto] == (cAliasSD1)->D1_COD .And.;
						x[nPLocal] == (cAliasSD1)->D1_LOCAL  })
					EndIf
					If nX == 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Faz a montagem de uma linha em branco no aCols.              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Aadd(aCols,	Array(nUsado+1))
						nX	:= Len(aCols)
						For nY := 1 to Len(aHeader)
							aCols[nX][nY] := CriaVar(aHeader[nY][2])
						Next nY
						aCols[nX][nUsado+1] := .F.
						If nPItem > 0
							cItem	:=	Soma1(cItem)
							If nPItem 	<> 0	;	aCols[nX,nPItem]  := cItem	;	EndIf
						Endif
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Preenche os campos com base nas notas originais              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols[nX,nPProduto] 	:= (cAliasSD1)->D1_COD
					aCols[nX,nPLocal]   	:= (cAliasSD1)->D1_LOCAL
					aCols[nX,nPTes]      	:= MV_PAR04

					If nPSegum 	<>	0	;	aCols[nX,nPSegum]  	:= (cAliasSD1)->D1_SEGUM	; 	EndIf
					If nPConta 	>	0	;	aCols[nX,nPConta]	:= (cAliasSD1)->D1_CONTA	; 	Endif
					If nPItemCta>	0 	; 	aCols[nX,nPItemCta]	:= (cAliasSD1)->D1_ITEMCTA	; 	Endif
					If nPCCusto >	0 	; 	aCols[nX,nPCCusto] 	:= (cAliasSD1)->D1_CC 		; 	Endif
					If nPNfOri >	0 	; 	aCols[nX,nPNfOri]	:= (cAliasSD1)->D1_DOC  	; 	Endif
					If nPSeriOri >	0 	; 	aCols[nX,nPSeriOri]	:= (cAliasSD1)->D1_SERIE	; 	Endif
	   				If nPItemOri >	0 	; 	aCols[nX,nPItemOri]	:= (cAliasSD1)->D1_ITEM 	; 	Endif
					If nPPeso	<>	0	;	aCols[nX,nPPeso]  	+= (cAliasSD1)->D1_PESO		; 	EndIf
					If nPLote    >	0 	; 	aCols[nX,nPLote]	:= (cAliasSD1)->D1_LOTECTL	; 	Endif
					If nPSubLote >	0 	; 	aCols[nX,nPSubLote]	:= (cAliasSD1)->D1_NUMLOTE	; 	Endif
   					If nPDtLote  >	0 	; 	aCols[nX,nPDtLote]	:= (cAliasSD1)->D1_DTVALID	; 	Endif
					If nPLocaliz >	0	;	aCols[nX,nPLocaliz] := (cAliasSD1)->D1_LOCALIZ	; 	EndIf
					aCols[nX,nPUM]    := (cAliasSD1)->D1_UM
					aCols[nX,nPTotal] += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza os acumuladores do rateio                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrTotal  += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))

					If	!Empty(cPe)
						ExecBlock(cPe,.F.,.F.)
					Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ponto de Entrada p/ permitir alterar a provincia de entrega do cabecalho c/ a prov. da NF Original ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc == "ARG" .And. !Empty(cPe74)
						lAltProv := ExecBlock(cPE74,.F.,.F.)
						If ValType(lAltProv) <> "L"
							lAltProv := .F.
						EndIf
						If lAltProv
							M->F1_PROVENT := SF1->F1_PROVENT
							MaFisAlt("NF_PROVENT",SF1->F1_PROVENT)
							If nPProvEn > 0
								aCols[nX,nPProvEn] := (cAliasSD1)->D1_PROVENT
							EndIf
						EndIf
					EndIf

				    If lMV_IMPPMS .And. mv_par07==2
					    aRatDevAFS:={}
						dbSelectArea("AFN")
						dbSetOrder(2) //AFN_FILIAL+AFN_DOC+AFN_SERIE+AFN_FORNEC+AFN_LOJA+AFN_ITEM+AFN_PROJET+AFN_REVISA+AFN_TAREFA
						If DbSeek(cFilAFN+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM))
							While !EOF() .AND. (SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM))==(AFN->(AFN_DOC+AFN_SERIE+AFN_FORNECE+AFN_LOJA+AFN_ITEM))
								Aadd(aRatDevAFS, {AFN->AFN_PROJET,AFN->AFN_TAREFA,AFN->AFN_QUANT,Space(nTAFS_EDT),AFN->AFN_REVISA,0,AFN->AFN_ESTOQU,.F. })
								AFN->( dbSkip() )
							EndDo
							aADD(aRatAFN,{ aCols[nX,nPItemOri],aClone(aRatDevAFS)})
						ENDIF
	   			    Endif

				EndIf
				dbSelectArea(cAliasSD1)
				dbSkip()
			EndDo
			If lQuery
				dbSelectArea(cAliasSD1)
				dbCloseArea()
				ChkFile("SD1")
				dbSelectArea("SD1")
			EndIf
		Next nSF1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o rateio dos Itens da Nota                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX	:= 1 To Len(aCols)
			aCols[nX][nPTotal]	:= NoRound((aCols[nX][nPTotal]/nVlrTotal)*mv_par01,nDecs,@nDifTotal)
			If NoRound(nDifTotal,nDecs) >= (1/(10**nDecs))
				aCols[nX][nPTotal]	+= NoRound(nDifTotal,nDecs)
				nDifTotal 				-= NoRound(nDifTotal,nDecs)
			EndIf
			aCols[nX][nPVlUnit]	:= aCols[nX][nPTotal]
		Next nX

		If !Empty(cPe54)
			ExecBlock(cPe54,.F.,.F.,{nTipo})
		Endif

	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o aCols esteja vazio, restaurar o backup do aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCols) == 0
	aCols := aColsBkp
EndIf

aRecsSF1	:=	AClone(aRecs)
MaFisClear()
MaColsToFis(aHeader,aCols,,"MT100",.T.)
Eval(bDoRefresh) //Atualiza o folder financeiro.
oGetDados:obrowse:refresh()

RestArea(aAreaSD1)
RestArea(aAreaSD2)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LocxMotDev³ Autor ³ Fernando Machima      ³ Data ³ 20/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite indicar o motivo da devolucao - Loc. Guatemala     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                   			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxMotDev()

Local oDlgMotivo
Local oMotivo
Local oDescMot
Local cDescMot := Space(55)
Local lRet     := .T.

DEFINE MSDIALOG oDlgMotivo FROM 200,200 TO 300,500 TITLE STR0037 PIXEL //"Motivo da Devolucao"
   @ 0.5,01 SAY OemToAnsi(STR0038) SIZE 78,17 OF oDlgMotivo //"Motivo"
   @ 1.2,01 MSGET oMotivo VAR cMotivo OF oDlgMotivo SIZE 35,08 F3 "O1";
   VALID LocxDescMot(@cDescMot,oDescMot)

   @ 1.2,05 MSGET oDescMot VAR cDescMot OF oDlgMotivo SIZE 110,08 WHEN .F.

   DEFINE SBUTTON FROM 30,40 TYPE 1 ACTION {||(lRet:=.T.,oDlgMotivo:End())} ENABLE OF oDlgMotivo
   DEFINE SBUTTON FROM 30,75 TYPE 2 ACTION {||(lRet:=.F.,oDlgMotivo:End())} ENABLE OF oDlgMotivo
ACTIVATE MSDIALOG oDlgMotivo

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LocxDescMo³ Autor ³ Fernando Machima      ³ Data ³ 20/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a descricao do motivo cadastrado na tabela O1 do SX5 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LocxDescMot(ExpC1,ExpO1)                   			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - descricao do motivo                 			      ³±±
±±³          ³ ExpO1 - objeto da descricao do motivo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocxDescMot(cDescMot,oDescMot)

Local lRet  := .T.

SX5->(DbSetOrder(1))
If lRet  := (SX5->(MsSeek(xFilial("SX5")+"O1"+cMotivo)))
   cDescMot  := X5Descri()
   oDescMot:Refresh()
Else
   cDescMot  := Space(55)
   oDescMot:Refresh()
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LocxGerNCC³ Autor ³ Fernando Machima      ³ Data ³ 10/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Nota de Credito para cancelamento da NF               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LocxGerNCC()                             			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                            			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF - Loc. Guatemala                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxGerNCC()

Local nI
Local cTesNCC  := Space(3)
Local aRet     := {}
Local aArea    := GetArea()
Local aCab     := {}
Local aItens   := {}
Local aItensTot:= {}
Local aCfgNFSalva := {}
Local lRet     := .T.
Local cFilSF4	:= xFilial("SF4")

aCfgNFSalva	:= aClone(aCfgNF)
aCfgNF 		:= MontaCfgNf(4,aCfgNF[SaPergs],.F.)

lMsErroAuto	:=	.F.

aRet  := LocXSx5NF(,,,.T.)

If lRet  := Len(aRet) > 0
    aNumNCC  := AClone(aRet)
	aCab := {}

	AADD(aCab,{"F1_FORNECE"	,aDadosSF2[1]    })
	AADD(aCab,{"F1_LOJA"   	,aDadosSF2[2]    })
	AADD(aCab,{"F1_SERIE"  	,aRet[2]		 })
	AADD(aCab,{"F1_DOC"		,aRet[1]    	 })
	AADD(aCab,{"F1_MOEDA"	,aDadosSF2[3]    })
	AADD(aCab,{"F1_TXMOEDA"	,aDadosSF2[4]    })
	AADD(aCab,{"F1_TIPODOC"	,"04"			 })
	AADD(aCab,{"F1_COND"	,aDadosSF2[5]	 })
	For nI := 1 to Len(aDadosSD2)

	    cTESNCC  := GetMV("MV_TESTROC")
	    SF4->(DbSetOrder(1))
	    If SF4->(DbSeek(cFilSF4+aDadosSD2[nI][7]))
           cTESNCC  := IIf(!Empty(SF4->F4_TESNCC),SF4->F4_TESNCC,GetMV("MV_TESTROC"))
        EndIf
        SF4->(DbSeek(cFilSF4+cTESNCC))

	    aItens  := {}
		AADD(aItens,{"D1_COD"		,aDadosSD2[nI][1]     ,NIL})
		AADD(aItens,{"D1_UM"		,aDadosSD2[nI][2]	   ,NIL})
		AADD(aItens,{"D1_QUANT"	    ,aDadosSD2[nI][3]     ,NIL})
		AADD(aItens,{"D1_VUNIT"     ,aDadosSD2[nI][4]	   ,NIL})
		AADD(aItens,{"D1_TOTAL"	    ,aDadosSD2[nI][5]	   ,NIL})
		AADD(aItens,{"D1_TES"		,cTesNCC			   ,NIL})
		AADD(aItens,{"D1_CF"		,SF4->F4_CF			   ,NIL})
		AADD(aItens,{"D1_LOCAL"	    ,aDadosSD2[nI][6]	   ,NIL})
		AADD(aItensTot, aItens)
    Next nI

	MSExecAuto({|x,y,z| MATA465N(x,y,z)}, aCab, aItensTot, 3)
	If lMsErroAuto
	    lRet  := .F.
		DisarmTransaction()
		MostraErro()
	Endif
EndIf

If lRet
	DbSelectArea("SF1")
	DbSetOrder(1)
	If DbSeek(xFilial("SF1")+aNumNCC[1]+aNumNCC[2]+aDadosSF2[1]+aDadosSF2[2]+"D")
		RecLock("SF1",.F.)
		SF1->F1_MOTIVO  := cMotivo
		MsUnlock()
	EndIf
EndIf
aCfgNF		:=	aClone(aCfgNFSalva)

RestArea(aArea)

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LocxNumSAT³ Autor ³ Fernando Machima      ³ Data ³ 16.04.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao valida se o numero do documento esta homologado ³±±
±±³          ³por alguma resolucao emitida pela SAT.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1:Valida se o numero esta homologado pela SAT           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado em: ³LOCXNF                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxNumSAT(cSerieDoc,cNumDoc,lDocNCC)

Local lRet     := .T.
Local cTipoDoc := ""

//Se lDocNCC = .T. indica que foi chamado da rotina para geracao de Nota de Credito no cancelamento da NF - Loc. Guatemala
DEFAULT lDocNCC  := .F.

If aCfgNf[3]   // aCfgNf[SlFormProp]
   If lDocNCC
      cTipoDoc  := "2"
   Else
      If aCfgNF[1]==1   // aCfgNF[SnTipo]
         cTipoDoc  := "1"    //Nota Fiscal
      ElseIf aCfgNF[1]==4 .Or. aCfgNF[1]==8   // aCfgNF[SnTipo]
         cTipoDoc  := "2"    //Nota de Credito
      ElseIf aCfgNF[1]==2 .Or. aCfgNF[1]==6   // aCfgNF[SnTipo]
         cTipoDoc  := "3"    //Nota de Debito
      EndIf
   EndIf

   If !Empty(cTipoDoc) .And. !ValNumSAT(cSerieDoc,cNumDoc,cTipoDoc)
      lRet  := .F.
	  //"Atenção"###"Numeracao: "###" nao autorizada por resolucao. Entre em contato com a SAT."###"Ok"
	  Aviso(STR0033,STR0039+cNumDoc+"/"+cSerieDoc+STR0040,{STR0041})
   EndIf
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LocxSATNCC ³ Autor ³ Fernando Machima     ³ Data ³ 03.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida se o proximo numero da Nota de Credito e valido pela³±±
±±³          ³ SAT antes de gerar devido ao cancelamento da NF            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxSATNCC()

Local lRet          := .T.
Local lSeqEspecie   := SuperGetMV("MV_SEQESPE",,.F.)
Local nTamDoc	    := TamSX3("F1_DOC")[1]
Local nTamSerie	    := TamSX3("F1_SERIE")[1]
Local cSerAtu       := Space(nTamSerie)
Local cNumDoc       := Space(nTamDoc)
Local cChaveSX5     := ""

If SX5->(MsSeek(xFilial("SX5")+"AB"+"NCC"))
   cSerAtu    := Padr(X5Descri(),nTamSerie)
   cChaveSX5  := IIf(lSeqEspecie,"NCC","")+Padr(X5Descri(),nTamSerie)
EndIf

If SX5->(MsSeek(xFilial("SX5")+IIf(lSeqEspecie,"AC"+cChaveSX5,"01")))
    cNumDoc  := AllTrim(X5Descri())
EndIf

If !Empty(cNumDoc)
   lRet  := LocxNumSAT(cSerAtu,cNumDoc,.T.)
EndIf

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxLOkSEV   ³ Autor ³ Marcelo Custodio     ³ Data ³ 07.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida linha da getdados que controla o conceito de        ³±±
±±³          ³ multinatureza                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxLOkSEV()

If MaFisFound("NF") .And. MaFisRet(,"NF_BASEDUP")>0
	lContSEV := MaCheckCols(aHeader,aCols,N)
EndIf

Return(lContSEV)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxTOkSEV   ³ Autor ³ Marcelo Custodio     ³ Data ³ 07.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida getdados que controla o conceito de multinatureza   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxTOkSEV()

Local nX       := 0
Local nUsadoSEV:= Len(aHeader)
Local nPPerc   := aScan(aHeader,{|x| AllTrim(x[2])=="EV_PERC"})
Local nSoma    := 0

If MaFisFound("NF") .And. MaFisRet(,"NF_BASEDUP")>0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a soma dos percentuais eh 100%                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aCols)
		If !aCols[nX][nUsadoSEV+1]
			If aCols[nX][nPPerc]<>0
				nSoma += aCols[nX][nPPerc]
			Else
				aCols[nX][nUsadoSEV+1] := .T.
			EndIf
		EndIf
	Next nX
	If nSoma <> 100 .And. nSoma<> 0
		Help(" ",1,"A103TOKSEV",,STR0045+TransForm(nSoma,"@E 99.99%"),4,0)
		lContSEV := .F.
	EndIf
EndIf

Return(lContSEV)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxVldSEV   ³ Autor ³ Marcelo Custodio     ³ Data ³ 07.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Informa se a multinatureza esta correta                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NfTudOk                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxVldSEV()

If !lContSEV
	Help(" ",1,"A103TOKSEV")
EndIf

Return lContSEV

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXPE    ºAutor  ³Bruno Sobieski      ºFecha ³  06/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o nome do ponto de entrada que devera ser executado  º±±
±±º          ³em cada ponto.                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocXPE(nPE,cNomePE)
Local cPE		:=	""
Default cNomePE := ""

If Type("aPE")#"U"
	cNomePE	:=	aPE[nPE][1]
	If !Empty(aPE[nPE][1]) .AND. ExistBlock(aPE[nPE][1])
		cPE	:=	aPE[nPE][1]
	ElseIf ValType(aPE[nPE][2]) <> "U" .AND. !Empty(aPE[nPE][2]) .and. ExistBlock(aPE[nPE][2])
		cPE	:=	aPE[nPE][2]
	ElseIf len(ACFGNF) >16 .and. ValType(ACFGNF[17][nPE][1]) <> "U" .AND.  !Empty(ACFGNF[17][nPE][1]) .And. ExistBlock(ACFGNF[17][nPE][1])
		cPE	:=	ACFGNF[17][nPE][1]	
	ElseIf len(ACFGNF) >16 .and. ValType(ACFGNF[17][nPE][2]) <> "U" .AND. !Empty(ACFGNF[17][nPE][2]) .and. ExistBlock(ACFGNF[17][nPE][2])
		cPE	:=	ACFGNF[17][nPE][2]
	Endif
EndIf   

Return	cPE

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXPET   ºAutor  ³Carlos A. Gomes Jr. ºFecha ³  07/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o nome do ponto de entrada que devera ser executado  º±±
±±º          ³em cada ponto. Para Template.                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocXPET(nPE)
Local cPEt	:=	""
//If Type("aPE")#"U"
//   If !Empty(aPE[nPE][1]) .AND. ExistTemplate(aPE[nPE][1])
//	  cPEt	:=	aPE[nPE][1]
//   ElseIf ExistTemplate(aPE[nPE][2])
//	  cPEt	:=	aPE[nPE][2]
//   EndIf
//EndIf
Return	cPEt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VLDF2LOJ  ºAutor  ³Luis Gustavo        º Data ³  09/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe Cliente/Loja ou Fornecedor/Loja         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ P10                                                 	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldF2Loj()

Local cFuncName	:= Alltrim(FunName())
Local lRet		:= .T.

Do Case
	Case cFuncName == 'MATA467N'
		Pergunte("MT467N",.F.)
		If MV_PAR01 == 1 .Or. (cPaisLoc $ "EQU|AUS|MEX" .And. MV_PAR01 == 3)	// Normal ou se for EQU -> Nota de Venta/ AUS -> RCTI
			lRet := ExistCpo("SA1",M->F2_CLIENTE+M->F2_LOJA)
		Else 				// Beneficiamento
			lRet := ExistCpo("SA2",M->F2_CLIENTE+M->F2_LOJA)
		EndIf
	Case cFuncName == 'MATA465N'
		Pergunte("MT465N",.F.) // SE FOR NDC OU NCE
		If  (MV_PAR01 == 1 .And. MV_PAR02 == 1) .OR. (MV_PAR01 == 2 .And. MV_PAR02 == 2)
			lRet := ExistCpo("SA1",M->F2_CLIENTE+M->F2_LOJA)
		Endif
	Case cFuncName == 'MATA462N'
		Pergunte("MT467N",.F.)
		If MV_PAR01 == 1	// Normal
			lRet := ExistCpo("SA1",M->F2_CLIENTE+M->F2_LOJA)
		Else 				// Beneficiamento
			lRet := ExistCpo("SA2",M->F2_CLIENTE+M->F2_LOJA)
		EndIf
	Case cFuncName == 'MATA102DN' // Remito devolucao
			 lRet := ExistCpo("SA2",M->F2_CLIENTE+M->F2_LOJA)
	Case cFuncName == 'MATA466N'
		Pergunte("MT466N",.F.) // Se for NCI ou NCP
		If (MV_PAR01 == 1 .And. MV_PAR02 == 1) .OR. (MV_PAR01 == 2 .And. MV_PAR02 == 2)
			 lRet := ExistCpo("SA2",M->F2_CLIENTE+M->F2_LOJA)
		Endif
EndCase

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³a101NAdianºAutor  ³GDP Materiais       ºFecha ³ 08/09/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a regra em relacao ao Pedido de Compras quando utiliº±±
±±º          ³-za condicao de pagamento com Adiantamento.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function a101NAdian(aPedidos, cCondicao, aRecs,  cFornec, cLoja, nValTot)
Local lRet := .T.
Local aAreaSC7 := SC7->(GetArea())
Local nValAdt  := 0 // Valor total do Adiantamento
Local aVenc	   := {} // Array de parcelas
Local nI 	   := 0
Default aPedidos := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O processo de Recebimento Antecipado estará disponivel ³
//³apenas para TOP no Financeiro.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If A120UsaAdi(cCondicao)
	DbSelectArea("SC7")
	DbSetOrder(1)
	For nI:= 1 to Len(aRecs)
		SC7->(MsGoto(aRecs[nI]))
		nValTot += SC7->C7_VALFRE+SC7->C7_SEGURO+SC7->C7_DESPESA
	Next
	nValTot := Iif(cPaisLoc$'COL|EQU',ValDuplic(nValTot),nValTot)
	aVenc := Condicao(nValTot,cCondicao,0.00,dDataBase,0.00,{},,0)
	If Len(aVenc) > 0
		// aVenc[1,2] - Valor da primeira parcela
		// Carrega array de Adiantamentos relacionados ao pedido
		aPedidos := FPedAdtPed("P", aPedidos, .F. )
		For nI := 1 To Len(aPedidos)
			nValAdt += aPedidos[nI][3]
		Next nI

		If aVenc[1,2] > nValAdt
			Aviso("A101NADIAN",STR0046,{"Ok"},2) // "O Documento não poderá ser Incluso pois, o montante do Adiantamento é inferior ao valor da primeira parcela do titulo."
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaSC7)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CtrFolios ³ Autor ³ Ivan Haponczuk      ³ Data ³ 10.11.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se a serie e numero da nota esta cadastrada dentro   ³±±
±±³          ³ do range e esta ativa no controle de folios.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aFilAnt  - Filial de usada.                                 ³±±
±±³          ³ cSerie   - Serie da nota.                                   ³±±
±±³          ³ cEspecie - Especie da nota.                                 ³±±
±±³          ³ cnFiscal - Numero da nota.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. - se for valido, .F. - caso contrario                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 29.07.10 ³ Thiago Bizan  ³ Os tipos de documentos aceitos pela         ³±±
±±³          ³               ³ legislacao venezuelana nao podem ser fixos. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fiscal - Controle de Folios                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtrFolios(cFilAnt,cSerie,cEspecie,cnFiscal)

	Local lRet		:= .T.
	Local alAreaX	:= {}
	Local clEspecie := SuperGetMv("MV_ESPCF",.F.,"")
	Local alEspecie	:= {}
	Local nI		:= 0
	cEspecie := Alltrim(cEspecie)

	If !Empty(cEspecie) .And. !Empty(cnFiscal)

		If Upper(Alltrim(FunName())) $ "MATA465N/MATA466N/MATA467N"
			If cPaisLoc == "VEN"
				If cEspecie $ clEspecie
					alEspecie := Separa(clEspecie,";")
					For nI := 1 to Len(alEspecie)
						If cEspecie == alEspecie[nI]
							cEspecie := nI
							Exit
						EndIF
					Next nI

					alAreaX := GetArea()

					dbSelectArea("SFP")
					SFP->(dbGoTop())
					dbSetOrder(5)
					If DbSeek(xFilial("SFP")+cFilAnt+cSerie+Alltrim(str(cEspecie)))
						lRet := .F.
						While AllTrim(SFP->FP_FILIAL+SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_ESPECIE) == AllTrim(xFilial("SFP")+cFilAnt+cSerie+Alltrim(str(cEspecie)))
							If SFP->FP_NUMINI <= cnFiscal .and. SFP->FP_NUMFIM >= cnFiscal
								lRet := .T.
							 	Exit
							Else
								lRet := .F.
							EndIf
							SFP->(dbSkip())
						EndDo
				 		If lRet
							If SFP->FP_ATIVO == "1"
								If dDataBase <= SFP->FP_DTAVAL
									lRet := .T.
								Else
									Aviso(STR0033,STR0047,{STR0041}) //"ATENCAO"###"A data de emissão deste documento está fora do limite cadastrado no controle de formulários. Portanto, não poderá ser utilizada para a emissão do documento fiscal."###"OK"
									lRet := .F.
								EndIf
							Else
								Aviso(STR0033,STR0048,{STR0041}) //"ATENCAO"###"Este range está cadastrado porém não está ativo."###"OK"
								lRet := .F.
							EndIf
						Else
							Aviso(STR0033,STR0049,{STR0041}) //"ATENCAO"###"Não existe este número cadastrado em nenhum range com esta série ou espécie."###"OK"
						EndIf
					Else
						Aviso(STR0033,STR0050,{STR0041}) //"ATENCAO"###"Esta série ou espécie não está cadastrada no controle de  formulários. Portanto, não poderá ser utilizada para a emissão do documento fiscal."###"OK"
						lRet := .F.
					EndIf
					SFP->(dbCloseArea())
					RestArea(alAreaX)
				EndIF
			Else
				If cEspecie $ "NF/NCC/NDC/NDI/NCI"

					Do Case
						Case cEspecie == "NF"
							cEspecie := "1"
						Case cEspecie == "NCC"
							cEspecie := "2"
						Case cEspecie == "NDC"
							cEspecie := "3"
						Case cEspecie == "NDI"
							cEspecie := "4"
						Case cEspecie == "NCI"
							cEspecie := "5"
					EndCase

					alAreaX := GetArea()

					dbSelectArea("SFP")
					SFP->(dbGoTop())
					dbSetOrder(5)
					If DbSeek(xFilial("SFP")+cFilAnt+cSerie+cEspecie)
						lRet := .F.
						While AllTrim(SFP->FP_FILIAL+SFP->FP_FILUSO+SFP->FP_SERIE+SFP->FP_ESPECIE) == AllTrim(xFilial("SFP")+cFilAnt+cSerie+cEspecie)
							If SFP->FP_NUMINI <= cnFiscal .and. SFP->FP_NUMFIM >= cnFiscal
								lRet := .T.
							 	Exit
							Else
								lRet := .F.
							EndIf
							SFP->(dbSkip())
						EndDo
				 		If lRet
							If SFP->FP_ATIVO == "1"
								If dDataBase <= SFP->FP_DTAVAL
									lRet := .T.
								Else
									Aviso(STR0033,STR0047,{STR0041}) //"ATENCAO"###"A data de emissão deste documento está fora do limite cadastrado no controle de formulários. Portanto, não poderá ser utilizada para a emissão do documento fiscal."###"OK"
									lRet := .F.
								EndIf
							Else
								Aviso(STR0033,STR0048,{STR0041}) //"ATENCAO"###"Este range está cadastrado porém não está ativo."###"OK"
								lRet := .F.
							EndIf
						Else
							Aviso(STR0033,STR0049,{STR0041}) //"ATENCAO"###"Não existe este número cadastrado em nenhum range com esta série ou espécie."###"OK"
						EndIf
					Else
						Aviso(STR0033,STR0050,{STR0041}) //"ATENCAO"###"Esta série ou espécie não está cadastrada no controle de  formulários. Portanto, não poderá ser utilizada para a emissão do documento fiscal."###"OK"
						lRet := .F.
					EndIf

					SFP->(dbCloseArea())
					RestArea(alAreaX)
				EndIf
			EndIF
		EndIf
	EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValImpPer ºAutor  ³Ivan Haponczuk      º Data ³  10/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o produto pode ser adicionado a nota de acordo   º±±
±±º          ³ com a legislacao peruana.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PERU                                                	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

// aItens[]
// [x,1] = cCod. Produto;
// [x,2] = cTES;
// [x,3] = lDeletado;

Function ValImpPer(nLinha,aItens,clImp)

	Local nlI     := 0
	Local nlAliq  := 0
	Local alAreaX := {}
	Local lRet    := .T.
	Local cFilSB1	:= xFilial("SB1")
	Local cFilSFB	:= xFilial("SFB")
	Local cFilSFC	:= xFilial("SFC")
	Local cFilSYD	:= xFilial("SYD")

	If AllTrim(Upper(FunName())) $ "MATA465N/MATA466N/MATA467N/MATA101N"

		alAreaX := GetArea()

		If !aItens[nLinha,3]

			dbSelectArea("SFC")
			dbSetOrder(2)
			If SFC->(MsSeek(cFilSFC+aItens[nLinha,2]+clImp))

				dbSelectArea("SB1")
				dbSetOrder(1)
				SB1->(MsSeek(cFilSB1+aItens[nLinha,1]))

				If !Empty(SB1->B1_POSIPI)
					dbSelectArea("SYD")
					dbSetOrder(1)
					If SYD->(MsSeek(cFilSYD+SB1->B1_POSIPI))
						If clImp == "DIG"
							nlAliq := SYD->YD_ALQDIG
						Else
							nlAliq := SYD->YD_ALQPIV
						EndIf
					EndIf
				ElseIf !Empty(SB1->B1_ALQPIGV) .And. !Empty(SB1->B1_ALQPDIG)
					If clImp == "DIG"
						nlAliq := SB1->B1_ALQPDIG
					Else
						nlAliq := SB1->B1_ALQPIGV
					EndIf
				Else
					If SFB->(MsSeek(cFilSFB+clImp))
						nlAliq := SFB->FB_ALIQ
					EndIf
				EndIf

				SB1->(dbCloseArea())
				SYD->(dbCloseArea())

				For nlI := 1 To Len(aItens)
					If nlI <> nLinha .And. !aItens[nlI,3]
						SFC->(dbGoTop())
						If SFC->(MsSeek(cFilSFC+aItens[nlI,2]+clImp))

							dbSelectArea("SB1")
							dbSetOrder(1)
							SB1->(MsSeek(cFilSB1+aItens[nlI,1]))

							If !Empty(SB1->B1_POSIPI)
								dbSelectArea("SYD")
								dbSetOrder(1)
								If SYD->(MsSeek(cFilSYD+SB1->B1_POSIPI))
									If clImp == "DIG"
										If nlAliq <> SYD->YD_ALQDIG
											lRet := .F.
											Exit
										EndIf
									Else
										If nlAliq <> SYD->YD_ALQPIV
											lRet := .F.
											Exit
										EndIf
									EndIf
								EndIf
							ElseIf !Empty(SB1->B1_ALQPIGV) .And. !Empty(SB1->B1_ALQPDIG)
								If clImp == "DIG"
									If nlAliq <> SB1->B1_ALQPDIG
										lRet := .F.
										Exit
									EndIf
								Else
									If nlAliq <> SB1->B1_ALQPIGV
										lRet := .F.
										Exit
									EndIf
								EndIf
							Else
								If SFB->(MsSeek(cFilSFB+clImp))
									If nlAliq <> SFB->FB_ALIQ
										lRet := .F.
										Exit
									EndIf
								EndIf
							EndIf

							SB1->(dbCloseArea())
							SYD->(dbCloseArea())

						Else
							If !Empty(aItens[nlI,2])
								lRet := .F.
								Exit
							EndiF
						EndIf
					EndIf
				Next nlI

			Else

				For nlI := 1 To Len(aItens)
					If nlI <> nLinha .And. !aItens[nlI,3]
						SFC->(dbGoTop())
						If SFC->(msSeek(cFilSFC+aItens[nlI,2]+clImp))
							lRet := .F.
							Exit
						EndIf
					EndIf
				Next nlI

			EndIf

			If !lRet
				If clImp == "DIG"
			   		Aviso(STR0033,STR0051,{STR0041})
				Else
					Aviso(STR0033,STR0052,{STR0041})
				EndIf
			EndIf

			SFC->(dbCloseArea())

		EndIf

   		RestArea(alAreaX)
   	EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValDuplic ºAutor  ³Bruna Zechetti      º Data ³  08/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para calcular o valor total do título para ser      º±±
±±º          ³ mandado a função de condição de pagamento (Condição).      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COLOMBIA/EQUADOR                                    	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValDuplic(nValor)

	Local cImpRet		:= ""
	Local nValRetImp 	:= 0
	Local cFilSFC	:= xFilial("SFC")
	Local cJNs:=""
	Local nx:=1
	If n > Len(aCols)
		n := Len(aCols)
	Endif

	dbSelectArea("SFC")
	dbSetOrder(2)
	If cPaisLoc=="COL"
		SFB->(DbSeek(xFilial("SFB")+"RV0"))
		For nx:=1 to Len(acols)
			nPospd:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TES"} )
			If nPospd==0
				nPospd:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_TES"} )
			EndIf

			If !acols[nx][Len(acols[1])] .And. !Empty(acols[nx][nPospd])

				If MsSeek(cFilSFC + MaFisRet(Nx,"IT_TES")+ "RV0") //Retenção IVA
						SFB->(DbSeek(xFilial("SFB")+"RV0"))

						cImpRet		:= SFC->FC_IMPOSTO

						If SFC->FC_INCDUPL == '2'
								nValRetImp 	+= (MaFisRet(Nx,"IT_VALIV2") )
						ElseIf SFC->FC_INCDUPL == '1'
								nValRetImp -= MaFisRet(Nx,"IT_VALIV2")
						EndIf

						cJNs:=SFB->FB_JNS
				EndIf
				If MsSeek(cFilSFC + MaFisRet(Nx,"IT_TES")+ "RF0") //Retenção TIMBRE
						SFB->(DbSeek(xFilial("SFB")+"RF0"))

						cImpRet		:= SFC->FC_IMPOSTO
						If SFC->FC_INCDUPL == '2'
								nValRetImp 	+= (MaFisRet(Nx,"IT_VALIV4") )
						ElseIf SFC->FC_INCDUPL == '1'
								nValRetImp -= MaFisRet(Nx,"IT_VALIV4")
						EndIf

						cJNs:=SFB->FB_JNS
				EndIf
				If MsSeek(cFilSFC + MaFisRet(Nx,"IT_TES")+ "RC0") //Retenção ICA
						SFB->(DbSeek(xFilial("SFB")+"RC0"))

						cImpRet		:= SFC->FC_IMPOSTO
						If SFC->FC_INCDUPL == '2'
								nValRetImp 	+= (MaFisRet(Nx,"IT_VALIV7") )
							ElseIf SFC->FC_INCDUPL == '1'
								nValRetImp -=  MaFisRet(Nx,"IT_VALIV7")
							EndIf

						cJNs:=SFB->FB_JNS
				EndIf
			EndIf
		Next
		If cJNs $ 'J|S'
		  	nValor := nValor + nValRetImp
		Endif
	ElseIf cPaisLoc=="EQU"
		If MsSeek(cFilSFC + MaFisRet(N,"IT_TES")+ "RIR") //Retenção RIR
			cImpRet		:= SFC->FC_IMPOSTO
			DbSelectArea("SFB")
			SFB->(dbSetOrder(1))
			If SFB->(DbSeek(xFilial("SFB")+AvKey(cImpRet,"FB_CODIGO")))
				nValRetImp 	:= MaFisRet(,"NF_VALIV"+SFB->FB_CPOLVRO)
		    Endif

		    DbSelectArea("SFC")
	    	If SFC->FC_INCDUPL == '1'
				nValor := nValor - nValRetImp
			ElseIf SFC->FC_INCDUPL == '2'
				nValor := nValor + nValRetImp
			EndIf
        Endif
	EndIf

Return(nValor)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³aNumTRFNao³ Autor ³ Ricardo Berti         ³ Data ³ 08/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a NF existe p/ operacoes de Transferencia      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ aNumTRFNaoExiste(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,ExpA1)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias de cabecalho de nota fiscal                  ³±±
±±³          ³ ExpC2 = Serie da NF 										  ³±±
±±³          ³ ExpC3 = Numero da nota									  ³±±
±±³          ³ ExpC4 = Cod.do cliente       	     					  ³±±
±±³          ³ ExpC5 = Loja do cliente		           					  ³±±
±±³          ³ ExpC6 = Especie da nota  	         					  ³±±
±±³          ³ ExpA1 = Array dos dados do cabecalho da nota				  ³±±
±±³          ³    [1] - campos do cabecalho								  ³±±
±±³          ³    [2] - conteudo dos campos(ou formula/Totaliz.) do cabec.³±±
±±³          ³    [3] - indica se o campo e' totalizador (Default .F.)	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.(ja' existe o doc.de transf.) ou .F. (nao existe o doc.) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function aNumTRFNaoExiste(cAliasC,cSerie,cNFiscal,cCliFor,cLoja,cEspecie,aCabNotaOri)
Local aArea     := getArea()
Local aFiliais  := {}
Local lRet		:= .F.
Local nPosDoc   := aScan(aCabNotaOri[1], AllTrim(PrefixoCpo(cAliasC)+"_TIPODOC"))
Local nX        := 0
Local cFilSF2	:= xFilial("SF2")
Local cFilSF4	:= xFilial("SF4")
Local cFilSD2	:= xFilial("SD2")

//Monta Array com as Filiais
DbSelectArea("SM0")
DbSetOrder(1)
DbGoTop()
Do While !Eof()
	If M0_CODFIL<>cFilSF2
    	AAdd( aFiliais, M0_CODFIL)
    EndIf
    DbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a numeracao do docto. de transf. nas filiais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:=1 To Len(aFiliais)

	DbSelectArea("SF2")
	DbSetOrder(2)
	DbSeek(IIF(Empty(cFilSF2),cFilSF2,aFiliais[nX])+cCliFor+cLoja+cNFiscal+cSerie,.F.)
	If !Eof() .And. F2_TIPODOC == "54"
	    DbSelectArea("SD2")
	    DbSetOrder(3)
	    DbSeek(IIF(Empty(cFilSD2),cFilSD2,aFiliais[nX])+cNFiscal+cSerie+cCliFor+cLoja)
	    Do While !Eof();
	       .And. D2_FILIAL  = IIF(Empty(cFilSD2),cFilSD2,aFiliais[nX]) ;
	       .And. D2_DOC     = cNFiscal ;
	       .And. D2_SERIE   = cSerie ;
	       .And. D2_CLIENTE = cCliFor
	       //Verifica se a Tes e' de Transferencia
	       DbSelectArea("SF4")
	       DbSetOrder(1)
	       MsSeek(IIF(Empty(cFilSF4),cFilSF4,aFiliais[nX])+SD2->D2_TES)
	       If !Eof() .And. ((cAliasC == "SF1" .And. F4_TRANFIL == "1") .Or. (cAliasC == "SF2" ))
	           lRet:=.T.
	           Exit
	       EndIf
	       DbSelectArea("SD2")
	       DbSkip()
	    EndDo
	EndIf

	//Verifica o Tipo de Documento
	If lRet .And. nPosDoc>0 .And. Len(aCabNotaOri)>2
	    //Documento e' a Entrada da Transferencia, ignorar a consistencia
	    If (cAliasC == "SF1" .And. aCabNotaOri[2][nPosDoc]=="64")
	        lRet:= .F.
	    EndIf
	EndIf

	If lRet
		Aviso(STR0033,STR0053,{STR0041})//"ATENCION"##""Existe un documento de Transferencia con esta numeracion. ¡Numero no puede utilizarse!"##"OK"
    	Exit
	EndIf
Next nX
RestArea(aArea)
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValConcep ³ Autor ³ Marcos Kato           ³ Data ³ 20.07.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Validacao do campo Concepto.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = campo do Concepto                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValConcept()
Local lRet:=.T.
Default n	:=0
If n>0
	If Empty(MaFisRet(N,"IT_CONCEPT"))
		lRet:=.F.
	Endif
	If !lRet
		Aviso(STR0033,"Informe o codigo do Concepto antes da TES.",{STR0041})//"ATENCION"##"Informe o codigo do Concepto antes da TES."##"OK"
	Endif
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldNFOrig ºAutor  ³Ricardo Berti       º Data ³  14/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao p/ somente haver uma nota origem informada (PERU)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                             	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldNFOrig(cTipo,nI,aDadosI,nPosNFOri,nPosSerOri)

Local nZ	:= 0
Local lRet	:= .T.

If !Empty(aDadosI[nI][nPosNFOri]) .And. Strzero(cTipo,2)$"02|03|04|05|06|07|08|09"
	For nZ:=1 To Len(aDadosI)
		If !aDadosI[nZ][Len(aDadosI[nZ])]
			If !Empty(aDadosI[nZ][nPosNFOri]) .And. ;
				!aDadosI[nZ][nPosNFOri]+aDadosI[nZ][nPosSerOri] == aDadosI[nI][nPosNFOri]+aDadosI[nI][nPosSerOri]
				Aviso(STR0033,STR0054+" ("+aDadosI[nZ][nPosNFOri]+" "+aDadosI[nZ][nPosSerOri]+")",{STR0041})
				lRet := .F.
			EndIf
		EndIf
	Next
EndIf
Return lRet
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FGrvSFE  ³Autor  ³ Marco Kato             ³ Data ³12/08/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava Retencao de Impostos                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOpc(3-Inclui|5-Exclui)/aGrvSFE(Dados da Retencao)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uruguay                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FGrvSFE(cOpc,aGrvSFE)
Local cImpSFE	:=cTipImp:=cNumCert:=cDesCert:=cConcSFF:=""
Local nCont		:=0
Local lRet		:=.T.
Local lNumCert	:=.F.
Default cOpc	:=""
Default aGrvSFE	:={}

If Len(aGrvSFE)>0
	cImpSFE:=""
	cTipImp:=""
	If cOpc=="3"
		DbSelectArea("SFE")
		For nCont:=1 To Len(aGrvSFE)
			If aGrvSFE[nCont][1]$"IRN|IR2|IRA|IMS|PFR|RI2|PFI|RIV" .And. SFE->(FieldPos('FE_TIPIMP'))>0

				cQuery := " SELECT SUM(FE_VALBASE) VLRBAS,SUM(FE_VALIMP) VLRIMP,SUM(FE_RETENC) VLRRET "
				cQuery += " FROM "+RetSqlName("SFE")+" SFE "
				cQuery += " WHERE SFE.D_E_L_E_T_='' "
				cQuery += " AND FE_TIPIMP = '"+aGrvSFE[nCont][1]+"' "
				If aGrvSFE[nCont][1]$"IRP|IRA|IMS|RI2" .And. SFE->(FieldPos('FE_GRPTRIB'))>0
					cQuery += " AND FE_GRPTRIB = '"+aGrvSFE[nCont][3]+"' "
				Endif
				cQuery += " AND SUBSTRING(FE_EMISSAO,1,6) = '"+SubStr(Dtos(DDATABASE),1,6)+"' "
				cQuery += " AND FE_FORNECE = '"+aGrvSFE[nCont][10]+"' "
				cQuery += " AND FE_LOJA = '"+aGrvSFE[nCont][11]+"' "
				If Select("VALIMP")>0
					DbSelectArea("VALIMP")
					VALIMP->(DbCloseArea())
				Endif

				cQuery:=ChangeQuery(cQuery)
				TcQuery cQuery New Alias "VALIMP"

				nVlrRet:=0
				cConcSFF:=""
				DbSelectArea("VALIMP")
   				If aGrvSFE[nCont][1]$"IRP|IRA|IMS|RI2" .And. VALIMP->(!Eof())
					DbSelectArea("SFF")
					SFF->(DbSetOrder(9))
					SFF->(DbGoTop())
					If MsSeek(xFilial("SFF") + AvKey(aGrvSFE[nCont][1],"FF_IMPOSTO") + AvKey(aGrvSFE[nCont][3],"FF_GRUPO")) .And. (aGrvSFE[nCont][2]>0 .OR.aGrvSFE[nCont][1] == "IRA" .OR. aGrvSFE[nCont][1] == "RI2")
						If Substr(aGrvSFE[nCont][12],1,2) <> "NC" .AND. (aGrvSFE[nCont][1] <> "IRP" .OR. aGrvSFE[nCont][1] == "IRA")
							If (VALIMP->VLRBAS+aGrvSFE[nCont][4]) >= xMoeda(SFF->FF_IMPORTE,SFF->FF_MOEDA,1)
								nVlrRet:=(((VALIMP->VLRBAS+aGrvSFE[nCont][4])+Iif("IMS" <> aGrvSFE[nCont][1],0,-xMoeda(SFF->FF_IMPORTE,SFF->FF_MOEDA,1)))*(aGrvSFE[nCont][2]/100))-VALIMP->VLRRET
							Endif
							iF aGrvSFE[nCont][1]=="RI2"
								nVlrRet := aGrvSFE[nCont][6]
							Endif
					    Else
							If VALIMP->VLRBAS - aGrvSFE[nCont][4] >= xMoeda(SFF->FF_IMPORTE,SFF->FF_MOEDA,1)
								nVlrRet:=(((VALIMP->VLRBAS-aGrvSFE[nCont][4])+Iif("IMS" <> aGrvSFE[nCont][1],0,-xMoeda(SFF->FF_IMPORTE,SFF->FF_MOEDA,1))) *(aGrvSFE[nCont][2]/100))-VALIMP->VLRRET
							Else
								nVlrRet:=VALIMP->VLRRET
							EndIf
							If aGrvSFE[nCont][1] == "IRA"
							    nVlRet := aGrvSFE[nCont][6]
							Endif
							iF aGrvSFE[nCont][1]=="RI2"
								nVlrRet := aGrvSFE[nCont][6]
							Endif
						EndIf
						cConcSFF:=SFF->FF_CONCIRP
					Endif
				Else
					If aGrvSFE[nCont][9]=="E"
						DbSelectArea("SFF")
						SFF->(DbSetOrder(5))//FF_FILIAL+FF_IMPOSTO+FF_CFO_C
						SFF->(DbGoTop())
						If MsSeek(xFilial("SFF") + AvKey(aGrvSFE[nCont][1],"FF_IMPOSTO") + AvKey(aGrvSFE[nCont][15],"FF_CFO_C"))
							cConcSFF:=SFF->FF_CONCIRP
						Endif
					ElseIf aGrvSFE[nCont][9]=="S"
						DbSelectArea("SFF")
						SFF->(DbSetOrder(6))//FF_FILIAL, FF_IMPOSTO, FF_CFO_V
						SFF->(DbGoTop())
						If MsSeek(xFilial("SFF") + AvKey(aGrvSFE[nCont][1],"FF_IMPOSTO") + AvKey(aGrvSFE[nCont][15],"FF_CFO_V"))
							cConcSFF:=SFF->FF_CONCIRP
						Endif
					Endif
					nVlrRet:=aGrvSFE[nCont][6]
				Endif
			Else
				If aGrvSFE[nCont][1]$"IRP"
				   DbSelectArea("SFF")
				   If AllTrim(aGrvSFE[nCont][12])$"NCP"
				      SFF->(DbSetOrder(6))//FF_FILIAL+FF_IMPOSTO+FF_CFO_V
				      SFF->(DbGoTop())
				      If MsSeek(xFilial("SFF") + AvKey(aGrvSFE[nCont][1],"FF_IMPOSTO") + AvKey(aGrvSFE[nCont][15],"FF_CFO_V"))
				         cConcSFF:=SFF->FF_CONCIRP
				      EndIf
				   Else
				       SFF->(DbSetOrder(5))//FF_FILIAL+FF_IMPOSTO+FF_CFO_C
				       SFF->(DbGoTop())
				       If MsSeek(xFilial("SFF") + AvKey(aGrvSFE[nCont][1],"FF_IMPOSTO") + AvKey(aGrvSFE[nCont][15],"FF_CFO_C"))
				  	       cConcSFF:=SFF->FF_CONCIRP
				       EndIf
				   EndIf
				Endif
				nVlrRet:=aGrvSFE[nCont][6]
			Endif

			If cImpSFE<>aGrvSFE[nCont][1]
				cImpSFE:=aGrvSFE[nCont][1]
				If Alltrim(aGrvSFE[nCont][1])$"IRP|IRN|IR2|IRA|IMS|PFR"
					cTipImp:="R"
				ElseIf Alltrim(aGrvSFE[nCont][1])$"RI2|PFI|IV8|RIV"
					cTipImp:="I"
				ElseIf Alltrim(aGrvSFE[nCont][1])=="ON"
					cTipImp:="O"
				Endif
				lNumCert:=.F.
			Endif
			If aGrvSFE[nCont][5]>0 .Or. (nVlrRet >= 0 .AND. cPaisLoc == "URU")
		    	If !lNumCert
		    		If nVlrRet == 0 .OR. Substr(aGrvSFE[nCont][12],1,2)=="NC"
		    			cDesCert := "NORET"
		    			lNumCert := .T.
		    		Else
		   				DbSelectArea("SX5")
						SX5->(DbGoTop())
						If MsSeek(xFilial("SX5")+"99"+cImpSFE)
							cDesCert := (X5Descri())
							cDesCert := Alltrim(StrZero(VAL(cDesCert)+1,TamSx3("FE_NROCERT")[1]))
							RecLock("SX5",.F.)
							Replace X5_DESCRI	WITH cDesCert
							Replace X5_DESCSPA	WITH cDesCert
							Replace X5_DESCENG	WITH cDesCert
							SX5->(MsUnLock())
							lNumCert:=.T.
						Else
							lNumCert:=.F.
					  	Endif
				  	EndIf
				EndIf
				cNumCert:=cDesCert
				If lNumCert
					Begin Transaction
					DbSelectArea("SFE")
					RecLock("SFE",.T.)
					SFE->FE_TIPO	:= cTipImp	   										//Tipo de Imposto
					SFE->FE_FILIAL  := xFilial("SFE")
					If SFE->(FieldPos('FE_TIPIMP'))>0
						SFE->FE_TIPIMP	:= aGrvSFE[nCont][1]							//Tipo de Imposto Detalhado
					Endif
					SFE->FE_ALIQ	:= aGrvSFE[nCont][2]								//Aliquota para o Calculo
					If SFE->(FieldPos('FE_GRPTRIB'))>0
						SFE->FE_GRPTRIB	:= aGrvSFE[nCont][3]							//Grupo Tributacao
					Endif
					If Alltrim(aGrvSFE[nCont][12])=="NCP" .AND. !aGrvSFE[nCont][1] $ "IRP|IRA|RI2"
						SFE->FE_VALBASE	:= Iif(aGrvSFE[nCont][4]<0,aGrvSFE[nCont][4],-aGrvSFE[nCont][4])//Base de calculo da retenção
						SFE->FE_VALIMP	:= Iif(aGrvSFE[nCont][5]<0,aGrvSFE[nCont][5],-aGrvSFE[nCont][5])//Valor do imposto da retenção
						SFE->FE_RETENC	:= Iif(nVlrRet<0, nVlrRet,-nVlrRet)								//Valor da retenção
					Else
						SFE->FE_VALBASE	:= aGrvSFE[nCont][4]											//Base de calculo da retenção
						SFE->FE_VALIMP	:= aGrvSFE[nCont][5]											//Valor do imposto da retenção
						SFE->FE_RETENC	:= nVlrRet  													//Valor da retenção
					Endif
					SFE->FE_NFISCAL	:= aGrvSFE[nCont][7]								//Numero da fatura
					SFE->FE_SERIE	:= aGrvSFE[nCont][8]								//Serie da fatura
					If aGrvSFE[nCont][9]=="E" .Or. Alltrim(aGrvSFE[nCont][12])=="NCP"//Tipo da Nota(E-Entrada/S-Saida)
						SFE->FE_FORNECE	:= aGrvSFE[nCont][10]							//Codigo do Fornecedor
						SFE->FE_LOJA   	:= aGrvSFE[nCont][11]							//Loja
					Else
						SFE->FE_CLIENTE	:= aGrvSFE[nCont][10]							//Codigo do Cliente
						SFE->FE_LOJCLI  := aGrvSFE[nCont][11]							//Loja
					Endif
					SFE->FE_ESPECIE	:= aGrvSFE[nCont][12]								//Especie
					SFE->FE_NROCERT	:= cNumCert            								//Numero Certificado
					SFE->FE_EMISSAO	:= dDataBase										//Data Emissao
					SFE->FE_CONCEPT := cConcSFF											//Concepto do SFF
					SFE->(MsUnLock())
					End  Transaction
				Endif
			Endif
		Next
	ElseIf cOpc=="5"
		DbSelectArea("SFE")
		If aGrvSFE[1][9]=="E" .or. (aGrvSFE[1][9]=="S" .And. Alltrim(aGrvSFE[1][12])=="NCP")
			SFE->(DbSetOrder(4))//FE_FILIAL, FE_FORNECE, FE_LOJA, FE_NFISCAL, FE_SERIE, FE_TIPO
			SFE->(DbGoTop())
			If DbSeek(xFilial("SFE")+AvKey(aGrvSFE[1][10],"FE_FORNECE")+AvKey(aGrvSFE[1][11],"FE_LOJA")+AvKey(aGrvSFE[1][7],"FE_NFISCAL")+AvKey(aGrvSFE[1][8],"FE_SERIE") )
		     	Do While SFE->(!Eof()) .And.  Alltrim(SFE->FE_FORNECE)==Alltrim(aGrvSFE[1][10]) .And. Alltrim(SFE->FE_LOJA)==Alltrim(aGrvSFE[1][11]) .And. ;
					Alltrim(SFE->FE_NFISCAL)==Alltrim(aGrvSFE[1][7]) .And. Alltrim(SFE->FE_SERIE)==Alltrim(aGrvSFE[1][8])
					If 	Alltrim(SFE->FE_ESPECIE)==Alltrim(aGrvSFE[1][12])
						RecLock("SFE",.F.)
						DbDelete()
						SFE->(MsUnlock())
					Endif
					SFE->(DbSkip())
				End
			Endif

		Else
			SFE->(DbSetOrder(8))//FE_FILIAL, FE_CLIENTE, FE_LOJA, FE_NFISCAL, FE_SERIE
			SFE->(DbGoTop())
	        If DbSeek(xFilial("SFE")+AvKey(aGrvSFE[1][10],"FE_CLIENTE")+AvKey(aGrvSFE[1][11],"FE_LOJCLI")+AvKey(aGrvSFE[1][7],"FE_NFISCAL")+AvKey(aGrvSFE[1][8],"FE_SERIE") )
	        	Do While SFE->(!Eof()) .And.  Alltrim(SFE->FE_CLIENTE)==Alltrim(aGrvSFE[1][10]) .And. Alltrim(SFE->FE_LOJCLI)==Alltrim(aGrvSFE[1][11]) .And. ;
				Alltrim(SFE->FE_NFISCAL)==Alltrim(aGrvSFE[1][7]) .And. Alltrim(SFE->FE_SERIE)==Alltrim(aGrvSFE[1][8])
					If 	Alltrim(SFE->FE_ESPECIE)==Alltrim(aGrvSFE[1][12])
						RecLock("SFE",.F.)
						DbDelete()
						SFE->(MsUnlock())
					Endif
					SFE->(dbSkip())
				End
			Endif
		Endif
	Endif
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CheckNat	ºAutor  ³Turibio Miranda     º Data ³  24/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se utiliza Natureza no Despacho para preservar a  º±±
±±º			 ³ natureza na nota fiscal a ser gerada.					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                             	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CheckNat()
//Somente verifica se for originado no despacho
If IsInCallStack("MATA143")
	If ( DBB->(FieldPos("DBB_NATURE")) > 0 ) .And. !Empty(DBB->DBB_NATURE)
		// Atualizando o array fiscal para gravar a natureza no titulo e nao consistir MV_NFENAT = T
		Mafisload("NF_NATUREZA",DBB->DBB_NATURE)
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXLEGCOR ºAutor  ³Totvs		    	  º Data ³ 16/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Adciona Status e Cor na Legenda					 		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                             	      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxLegCor(nTipo, cAlias, aElem)
Local aUsr:= aClone(aElem)
Local cPe := ""

If nTipo==1   // Adciona Status a Legenda - LOCXPE63
	cPe	:= LOCXPE(63)
	If !Empty(cPE)
		aUsr := ExecBlock(cPE,.F.,.F.,{aElem,cAlias})
		If ( ValType(aUsr) == "A" )
			aElem := aClone(aUsr)
		EndIf
	EndIf
EndIf

If nTipo==2  // Adciona Cores a Legenda - LOCXPE64
	cPe	:= LOCXPE(64)
	If !Empty(cPE)
		aUsr := ExecBlock(cPE,.F.,.F.,{aElem,cAlias})
		If ( ValType(aUsr) == "A" )
			aElem := aClone(aUsr)
		EndIf
	EndIf
EndIf

Return aElem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RETVALIR  ºAutor  ³Camila Januário     º Data ³  01/05/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Busca o acumulado do imposto e o valor acumulado          º±±
±±º          ³  de retenção IRP                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Uruguai                                                    º±±
±±ºParam  	   cImp: imposto											   ±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function RetValIR(cImp,cTes)

Local cQueryNF := ""
Local cQueryNC := ""
Local aArea := GetArea()
Local aRetNF := {0,0}
Local aRetNC := {0,0}
Local aRet := {0,0}
Default cImp := "IRP"
Default cTes := ""


If Type("M->F2_CLIENTE") == "U" .Or. Type("M->F2_LOJA") == "U"
		SX3->(DbSetOrder(2))
		If SX3->(MsSeek("F2_CLIENTE"))
		   &("M->F2_CLIENTE"):= Criavar("F2_CLIENTE")
		Else
		   &("M->F2_CLIENTE"):= NIL
		EndIf

		SX3->(DbSetOrder(2))
		If SX3->(MsSeek("F2_LOJA"))
		   &("M->F2_LOJA"):= Criavar("F2_LOJA")
		Else
		   &("M->F2_LOJA"):= NIL
		EndIf
EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona o acumulado de retenções do período para as notas NF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQueryNF := " SELECT SUM(FE_VALBASE) SUMBASE , SUM(FE_RETENC) SUMRETENC
		cQueryNF += " FROM "+RetSqlName("SFE")+" SFE "
		cQueryNF += " WHERE SFE.D_E_L_E_T_='' "
		cQueryNF += " AND SFE.FE_EMISSAO LIKE '%"+SubStr(Dtos(DDATABASE),1,6)+"__'"
		cQueryNF += " AND SFE.FE_TIPIMP LIKE '"+cImp+"'"
		cQueryNF += " AND SFE.FE_ESPECIE LIKE '%NF_'"
        cQueryNF += " AND SFE.FE_FILIAL = '" + xFilial('SFE') + "' "

		If	Type("M->F1_DOC")<>"U"
			cQueryNF += " AND SFE.FE_FORNECE = '"+M->F1_FORNECE+"' "
			cQueryNF += " AND SFE.FE_LOJA = '"+M->F1_LOJA+"' "
	    Else
	        cQueryNF += " AND SFE.FE_FORNECE = '"+M->F2_CLIENTE+"' "
			cQueryNF += " AND SFE.FE_LOJA = '"+M->F2_LOJA+"' "
	    EndIF

		cQueryNF:=ChangeQuery(cQueryNF)
		TcQuery cQueryNF New Alias "VALBASERETNF"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona o acumulado de retenções do período para as notas NC³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQueryNC := " SELECT SUM(FE_VALBASE) SUMBASE , SUM(FE_RETENC) SUMRETENC
		cQueryNC += " FROM "+RetSqlName("SFE")+" SFE "
		cQueryNC += " WHERE SFE.D_E_L_E_T_='' "
		cQueryNC += " AND SFE.FE_EMISSAO LIKE '%"+SubStr(Dtos(DDATABASE),1,6)+"__'"
		cQueryNC += " AND SFE.FE_TIPIMP LIKE '"+cImp+"'"
		cQueryNC += " AND SFE.FE_ESPECIE LIKE '%NC_'"

	If	Type("M->F1_DOC")<>"U"
		cQueryNC += " AND SFE.FE_FORNECE = '"+M->F1_FORNECE+"' "
		cQueryNC += " AND SFE.FE_LOJA = '"+M->F1_LOJA+"' "
    Else
	    cQueryNC += " AND SFE.FE_FORNECE = '"+M->F2_CLIENTE+"' "
		cQueryNC += " AND SFE.FE_LOJA = '"+M->F2_LOJA+"' "
    EndIF

	cQueryNC:=ChangeQuery(cQueryNC)
	TcQuery cQueryNC New Alias "VALBASERETNC"


	DbSelectArea("VALBASERETNF")
	If VALBASERETNF->(!Eof())
		aRetNF[1] := IIf(!Empty(VALBASERETNF->SUMBASE),VALBASERETNF->SUMBASE,0)
		aRetNF[2] := IIf(!Empty(VALBASERETNF->SUMRETENC),VALBASERETNF->SUMRETENC,0)
		DbCloseArea()
    EndIf

    DbSelectArea("VALBASERETNC")
	If VALBASERETNC->(!Eof())
		aRetNC[1] := IIf(!Empty(VALBASERETNC->SUMBASE),VALBASERETNC->SUMBASE,0)
		aRetNC[2] := IIf(!Empty(VALBASERETNC->SUMRETENC),VALBASERETNC->SUMRETENC,0)
 		DbCloseArea()
    EndIf

    aRet[1] := aRetNF[1]-aRetNC[1] //base acumulada e atualizada da diferença
    aRet[2] := aRetNF[2]-aRetNC[2] //valor de retencao acumulado e atualizado da diferença

RestArea(aArea)
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GravaNFGURU  ºAutor  ³ Ivan Haponczuk     º Data ³  12/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Efetua a atuaizacao de todos os arquivos que devem ser        º±±
±±º          ³  atualizados na gravacao de todos os tipos de notas fiscais.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Uruguai                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaNFGURU()

	Local cGrpTrib   :=""
	Local nContImp 	 :=0
	Local nExistImp	 :=0
	Local nDadSfe    :=0
	Local aNroImp    :={}
	Local aDadSfe    :={}
	Local SAliasHead := 4
	Local cFilSB1	:= xFilial("SB1")
	Local cFilSB5	:= xFilial("SB5")
	Local cFilSFC	:= xFilial("SFC")
	Local cFilSFF	:= xFilial("SFF")

	If lInclui
		//Define se ira reter ou nao a retencao por meio do parametro sendo que cada posicao seria um imposto
		cMvAgente:=Alltrim(SuperGetMv("MV_AGENTE",.F.,"NNNNNNNNNN"))
		cImpRet:=""
		For nContImp:=1 To len(cMVAgente)
			If Substr(cMvAgente,nContImp,1)=="S"
				If nContImp==1
					cImpRet+="IRP|"//Impuesto sobre la renta de las personas fisicas
				ElseIf nContImp==2
					cImpRet+="IRN|IR2|"//Impuesto sobre la renta de los no residentes
				ElseIf nContImp==3
					cImpRet+="ON|"//Obligaciones negociables
				ElseIf nContImp==4
					cImpRet+="RI2|"//IVA Retencion
				ElseIf nContImp==5
					cImpRet+="PFI|"//IVA-Percepcion
				ElseIf nContImp==6
					cImpRet+="IRA|"//IRA-Retencion
				ElseIf nContImp==7
					cImpRet+="IV8|"//IV8-Antecipo Iva Importacao
				ElseIf nContImp==8
					cImpRet+="IMS|"//IMS-Imposto Especifico Interno
				ElseIf nContImp==9
					cImpRet+="PFR|"//PFR-Percepcao Fija de IRA
				Endif
			Endif
		Next
		DbSelectArea("SFB")
		SFB->(DbSetOrder(1))
		SFB->(DbGoTop())
		Do While SFB->(!Eof())
			If Alltrim(SFB->FB_CODIGO)$cImpRet
				nExistImp:=aScan(aNroImp,{|x| Alltrim(x[1])+Alltrim(x[2])==Alltrim(SFB->FB_CODIGO)+Alltrim(SFB->FB_CPOLVRO)})
				If nExistImp==0
					aAdd(aNroImp,{SFB->FB_CODIGO,SFB->FB_CPOLVRO})
				Endif
			Endif
			SFB->(DbSkip())
		End
If aCfgNF[SAliasHead] == "SF1" .And. !Alltrim(SF1->F1_ESPECIE)$"NDE/NCC/RCN"
			DbSelectArea("SD1")
			SD1->(DbSetOrder(1))//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
			SD1->(DbGoTop())
			If DbSeek(xFilial("SD1")+AvKey(SF1->F1_DOC,"D1_DOC")+AvKey(SF1->F1_SERIE,"D1_SERIE")+AvKey(SF1->F1_FORNECE,"D1_FORNECE")+AvKey(SF1->F1_LOJA,"D1_LOJA"))
				Do While SD1->(!Eof()) .And. Alltrim(SD1->D1_DOC)==Alltrim(SF1->F1_DOC) .And. Alltrim(SD1->D1_SERIE)==Alltrim(SF1->F1_SERIE) ;
				.And. Alltrim(SD1->D1_FORNECE)==Alltrim(SF1->F1_FORNECE) .And. Alltrim(SD1->D1_LOJA)==Alltrim(SF1->F1_LOJA)
					For nContImp:=1 To Len(aNroImp)
						cGrpTrib:=""
						If aNroImp[nContImp][1]=="IRP"
							DbSelectArea("SB1")
							SB1->(DbSetOrder(1))
							SB1->(DbGoTop())
							If FieldPos("B1_GRPIRPF")>0
								If MsSeek(cFilSB1 + AvKey(SD1->D1_COD,"B1_COD") )
									cGrpTrib:=SB1->B1_GRPIRPF
								Endif
							Endif
						ElseIf aNroImp[nContImp][1]=="IRA"
							DbSelectArea("SB1")
							SB1->(DbSetOrder(1))
							SB1->(DbGoTop())
							If FieldPos("B1_GRPIRAE")>0
								If MsSeek(cFilSB1 + AvKey(SD1->D1_COD,"B1_COD") )
									cGrpTrib:=SB1->B1_GRPIRAE
								Endif
							Endif
						ElseIf aNroImp[nContImp][1]=="IMS"
							DbSelectArea("SB1")
							SB1->(DbSetOrder(1))
							SB1->(DbGoTop())
							If FieldPos("B1_GRPIMS")>0
								If MsSeek(cFilSB1 + AvKey(SD1->D1_COD,"B1_COD") )
									cGrpTrib:=SB1->B1_GRPIMS
								Endif
							Endif
						ElseIf aNroImp[nContImp][1]=="RI2"
							dbSelectArea("SFF")
							SFF->(dbSetOrder(5))
							SFF->(dbGoTop())
							If SFF->(MsSeek(cFilSFF+"RI2"+SD1->D1_CF))
								cGrpTrib := SFF->FF_GRUPO
							EndIf
							DbSelectArea("SB5")
							SB5->(DbSetOrder(1))
							SB5->(DbGoTop())
							If FieldPos("B5_GRPIVA")>0
								If MsSeek(cFilSB5 + AvKey(SD1->D1_COD,"B1_COD") )
									cGrpTrib:=SB5->B5_GRPIVA
								Endif
							Endif
						Endif
						DbSelectArea("SFC")
						SFC->(DbSetOrder(2))
						SFC->(DbGoTop())
						If MsSeek(cFilSFC+AvKey(SD1->D1_TES,"FC_TES")+AvKey(Alltrim(aNroImp[nContImp][1]),"FC_IMPOSTO"))
							nDadSfe:=aScan(aDadSFE,{|x| Alltrim(x[1])+Alltrim(x[2])+Alltrim(x[3]) == Alltrim(aNroImp[nContImp][1])+Alltrim(&("SD1->D1_ALQIMP"+aNroImp[nContImp][2]))+Alltrim(cGrpTrib)})
							If nDadSfe==0
								aAdd(aDadSFE;
								,{aNroImp[nContImp][1];
								,&("SD1->D1_ALQIMP"+aNroImp[nContImp][2]);
								,cGrpTrib;
								,xMoeda(&("SD1->D1_BASIMP"+aNroImp[nContImp][2]),SF1->F1_MOEDA,1,,,SF1->F1_TXMOEDA);
								,xMoeda(&("SD1->D1_VALIMP"+aNroImp[nContImp][2]),SF1->F1_MOEDA,1,,,SF1->F1_TXMOEDA);
								,xMoeda(&("SD1->D1_VALIMP"+aNroImp[nContImp][2]),SF1->F1_MOEDA,1,,,SF1->F1_TXMOEDA);
								,SD1->D1_DOC;
								,SD1->D1_SERIE;
								,"E";
								,SD1->D1_FORNECE;
								,SD1->D1_LOJA;
								,SD1->D1_ESPECIE;
								,SD1->D1_TES;
								,SF1->F1_NATUREZ;
								,SD1->D1_CF;
								})
							Else
								aDadSfe[nDadSfe][4]+=xMoeda(&("SD1->D1_BASIMP"+aNroImp[nContImp][2]),SF1->F1_MOEDA,1,,,SF1->F1_TXMOEDA)
								aDadSfe[nDadSfe][5]+=xMoeda(&("SD1->D1_VALIMP"+aNroImp[nContImp][2]),SF1->F1_MOEDA,1,,,SF1->F1_TXMOEDA)
							Endif
						Endif
					Next
					SD1->(DbSkip())
				End
			Endif
		ElseIf aCfgNF[SAliasHead] == "SF2" .And. Alltrim(SF2->F2_ESPECIE)$"NDI/NCP/NF"
			DbSelectArea("SD2")
			SD2->(DbSetOrder(3))//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA
			SD2->(DbGoTop())
			If DbSeek(xFilial("SD2")+AvKey(SF2->F2_DOC,"D2_DOC")+AvKey(SF2->F2_SERIE,"D2_SERIE")+AvKey(SF2->F2_CLIENTE,"D2_CLIENTE")+AvKey(SF2->F2_LOJA,"D2_LOJA"))
				Do While SD2->(!Eof()) .And. Alltrim(SD2->D2_DOC)==Alltrim(SF2->F2_DOC) .And. Alltrim(SD2->D2_SERIE)==Alltrim(SF2->F2_SERIE) ;
				.And. Alltrim(SD2->D2_CLIENTE)==Alltrim(SF2->F2_CLIENTE) .And. Alltrim(SD2->D2_LOJA)==Alltrim(SF2->F2_LOJA)
					cGrpTrib:=""
					For nContImp:=1 To Len(aNroImp)
						cGrpTrib:=""
						If aNroImp[nContImp][1]=="IRP"
							DbSelectArea("SB1")
							SB1->(DbSetOrder(1))
							SB1->(DbGoTop())
							If FieldPos("B1_GRPIRPF")>0
								If MsSeek(cFilSB1 + AvKey(SD2->D2_COD,"B1_COD") )
									cGrpTrib:=SB1->B1_GRPIRPF
								Endif
							Endif
						ElseIf aNroImp[nContImp][1]=="IRA"
							DbSelectArea("SB1")
							SB1->(DbSetOrder(1))
							SB1->(DbGoTop())
							If FieldPos("B1_GRPIRAE")>0
								If MsSeek(cFilSB1 + AvKey(SD2->D2_COD,"B1_COD") )
									cGrpTrib:=SB1->B1_GRPIRAE
								Endif
							Endif
						ElseIf aNroImp[nContImp][1]=="IMS"
							DbSelectArea("SB1")
							SB1->(DbSetOrder(1))
							SB1->(DbGoTop())
							If FieldPos("B1_GRPIMS")>0
								If MsSeek(cFilSB1 + AvKey(SD2->D2_COD,"B1_COD") )
									cGrpTrib:=SB1->B1_GRPIMS
								Endif
							Endif
						ElseIf aNroImp[nContImp][1]=="RI2"
							dbSelectArea("SFF")
							SFF->(dbSetOrder(5))
							SFF->(dbGoTop())
							If SFF->(MsSeek(cFilSFF+"RI2"+SD2->D2_CF))
								cGrpTrib := SFF->FF_GRUPO
							EndIf
							DbSelectArea("SB5")
							SB5->(DbSetOrder(1))
							SB5->(DbGoTop())
							If FieldPos("B5_GRPIVA")>0
								If MsSeek(cFilSB5 + AvKey(SD2->D2_COD,"B1_COD") )
									cGrpTrib:=SB5->B5_GRPIVA
								Endif
							Endif
                        Endif
						DbSelectArea("SFC")
						SFC->(DbSetOrder(2))
						SFC->(DbGoTop())
						If MsSeek(cFilSFC+AvKey(SD2->D2_TES,"FC_TES")+AvKey(Alltrim(aNroImp[nContImp][1]),"FC_IMPOSTO"))
							nDadSfe:=aScan(aDadSFE,{|x| Alltrim(x[1])+Alltrim(x[2])+Alltrim(x[3]) == Alltrim(aNroImp[nContImp][1])+Alltrim(&("SD2->D2_ALQIMP"+aNroImp[nContImp][2]))+Alltrim(cGrpTrib)})
							If nDadSfe==0
								aAdd(aDadSFE;
								,{aNroImp[nContImp][1];
								,&("SD2->D2_ALQIMP"+aNroImp[nContImp][2]);
								,cGrpTrib;
								,xMoeda((IIF(aNroImp[nContImp][1]$"IRP|IRA|RI2",&("SF2->F2_BASIMP"+aNroImp[nContImp][2]),&("SD2->D2_BASIMP"+aNroImp[nContImp][2]))),SF2->F2_MOEDA,1,,,SF2->F2_TXMOEDA);
								,xMoeda((IIF(aNroImp[nContImp][1]$"IRP|IRA|RI2",&("SF2->F2_VALIMP"+aNroImp[nContImp][2]),&("SD2->D2_VALIMP"+aNroImp[nContImp][2]))),SF2->F2_MOEDA,1,,,SF2->F2_TXMOEDA);
								,xMoeda((IIF(aNroImp[nContImp][1]$"IRP|IRA|RI2",&("SF2->F2_VALIMP"+aNroImp[nContImp][2]),&("SD2->D2_VALIMP"+aNroImp[nContImp][2]))),SF2->F2_MOEDA,1,,,SF2->F2_TXMOEDA);
								,SD2->D2_DOC;
								,SD2->D2_SERIE;
								,"S";
								,SD2->D2_CLIENTE;
								,SD2->D2_LOJA;
								,SD2->D2_ESPECIE;
								,SD2->D2_TES;
								,SF2->F2_NATUREZ;
								,SD2->D2_CF;
								})
							Else
								aDadSfe[nDadSfe][4]+=xMoeda(&("SD2->D2_BASIMP"+aNroImp[nContImp][2]),SF2->F2_MOEDA,1,,,SF2->F2_TXMOEDA)
								aDadSfe[nDadSfe][5]+=xMoeda(&("SD2->D2_VALIMP"+aNroImp[nContImp][2]),SF2->F2_MOEDA,1,,,SF2->F2_TXMOEDA)
							Endif
						Endif
					Next
					SD2->(DbSkip())
				End
			Endif
	    Endif
		FGrvSFE("3",aDadSfe)
	Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PEDIDOLOCKºAutor  ³Julio Cesar Guerato º Data ³  17/06/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Bloqueia Pedidos utilizados no Acols				    	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                               		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PedidoLock(aCpItens, aCItens)
Local nPed     := aScan(aCItens,{|x| Alltrim(x) == "D1_PEDIDO"})
Local nItPed   := aScan(aCItens,{|x| Alltrim(x) == "D1_ITEMPC"})
Local nXP      := 0
Local nBlq     := 0
Local cUnico   := ""
Local lRet     := .T.
Local aAreaAtu := GetArea()
Local cFilSC7	:= xFilial("SC7")

aRegsLock:={}

If nPed>0 .And. nItPed>0 .And. Len(aCpitens)>0
   DbSelectArea("SX2")
   DbSetOrder(1)
   MsSeek("SC7")
   If !Eof()
   		cUnico:=X2_UNICO
   EndIf

   If Len(cUnico)>0
	   DbSelectArea("SC7")
	   DbSetOrder(1)
	   For nXp:=1 to Len(aCpItens)
   			If !Empty(aCpitens[nXp][nPed]) .And. !Empty(aCpitens[nXp][nItPed])
   				If DbSeek(cFilSC7+aCpitens[nXp][nPed]+aCpitens[nXp][nItPed])
					If !MultLock("SC7",{&cUnico},1,.f.,.f.)
						nBlq++
						exit
					Else
						aaDD(aRegsLock,{"SC7",Recno()})
					EndIf
   				EndIf
   			EndIf
	   Next nXp
	EndIf
EndIf

If nBlq>0
	maDestrava(aRegsLock)
EndIf

lRet:=iif(nBlq>0,.F.,.T.)
RestArea(aAreaAtu)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±³Funcao    ³Mata103N    ³ Autor ³Julio C.Guerato      ³ Data ³11.08.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guia de Remessa					                          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                               		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata103n(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
DEFAULT lSeek	:=	.T.

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If SX1->(MsSeek("MT103N01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf
If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .OR. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		If Pergunte("MT103N",.T.)
			If MV_PAR01 == 1
				nTipo := 65
			EndIf
		EndIf
	EndIf
Else
	If Pergunte("MT103N",.T.)
		If MV_PAR01 == 1
			nTipo := 65
		EndIf
	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif
SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±³Funcao    ³Mata103CG   ³ Autor ³Julio C.Guerato      ³ Data ³16.08.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta de Guia de Remessa/Canceladas		              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                               		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata103CG(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
Private aParamGer:= {}
DEFAULT lSeek	:=	.T.

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If SX1->(MsSeek("MT103CGN01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf

If Pergunte("MT103CG",.T.)
	aAdd(aParamGer,MV_PAR01)
	aAdd(aParamGer,MV_PAR02)
	aAdd(aParamGer,MV_PAR03)
	aAdd(aParamGer,"F1_EMISSAO")
	// Montagem do filtro e código para o processo selecionado
	Do Case
		Case mv_par04 == 1
			aAdd(aParamGer,"F1_TIPODOC='65'")
			nTipo := 65
		Case mv_par04 == 2
			aAdd(aParamGer,"F1_TIPODOC='60'")
			nTipo := 60
		Case mv_par04 == 3
			aAdd(aParamGer,"F1_TIPODOC='51'")
			nTipo := 51
	End Case
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif
SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±³Funcao    ³Mata103CF   ³ Autor ³Julio C.Guerato      ³ Data ³19.08.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta de Facturas Normais / Canceladas		              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                               		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata103CF(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
Private aParamGer:= {}
DEFAULT lSeek	:=	.T.

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If SX1->(MsSeek("MT103CFN01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf

If Pergunte("MT103CF",.T.)
	nTipo := 10
	aAdd(aParamGer,MV_PAR01)
	aAdd(aParamGer,MV_PAR02)
	aAdd(aParamGer,MV_PAR03)
	aAdd(aParamGer,"F1_EMISSAO")
    If cModulo == "COM"
		aAdd(aParamGer,"F1_TIPODOC IN('08','10')")
	ElseIf cModulo == "FAT"
		aAdd(aParamGer,"F1_TIPODOC IN('04')")
	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif
SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CheckTable ºAutor  ³Julio C.Guerato     º Data ³ 15/08/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Compara Estrutura de Tabelas           	                  º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Parametros³cTabOri  = Alias Tabela Origem                              ³±±
±±³          ³cTabDest = Tabela de Destino                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. = Registro inserido ok   /  .F. = Erro ao inserir       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CheckTable(cTabOri, cTabDest)
Local lRet      := .F.
Local aArea     := GetArea()
Local aTabOri   := EstruTabela(cTabOri)
Local aTabDest  := EstruTabela(cTabDest)

lRet:=CompTabela(aTabOri, aTabDest)

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaTabEspelhoºAutor  ³Julio C.Guerato º Data ³ 15/08/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava dados em Tabela Espelho                               º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cTabOri  = Alias Tabela Origem                              ³±±
±±³          ³cTabDest = Tabela de Destino                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. = Registro inserido ok   /  .F. = Erro ao inserir       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaTabEspelho(cTabOri, cTabDest, nRegTabOri)
Local lRet      := .F.
Local aArea     := GetArea()
Local aTabOri   := EstruTabela(cTabOri)
Local cQuery    := ""
Local cCols     := ""
Local i         := 0

For i:=1 to Len(aTabOri)
	cCols+=aTabOri[i][1]+","
Next i

cQuery := " Insert Into "+cTabDest+" ( "+cCols+" D_E_L_E_T_, R_E_C_N_O_  ) "
cQuery += " Select "+cCols+" D_E_L_E_T_, R_E_C_N_O_ "
cQuery += "   From "+RetSqlName(cTabOri)
cQuery += "  Where R_E_C_N_O_ = "+Str(nRegTabOri)

If TcSqlExec(cQuery)<0
	Hs_MsgInf(TcSqlError())
	lRet:=.F.
Else
	lRet:=.T.
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaTabEspBrowºAutor  ³Julio C.Guerato º Data ³ 16/08/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta visualização para MBrowse Tabela Dicionario + Espelho º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cTab1   = Tabela existente SX3 	                          ³±±
±±³          ³cTab2   = Tabela espelho a existente no SX3                 ³±±
±±³          ³aCampos = Array com campos a serem visualizados pela Mbrowse³±±
±±³          ³aInd    = Array com nro de indices a serem criados          ³±±
±±³          ³cCamposAd = Campos Adicionais 						      ³±±
±±³          ³aParamGer = Tabelas a serem visualizadas			          ³±±
±±³          ³			1 -> Posicao 1 Array 					          ³±±
±±³          ³       	     1=Somente tabela existente SX3		          ³±±
±±³          ³         		 2=Somente tabela espelho			          ³±±
±±³          ³          	 3=Ambas as tabelas					          ³±±
±±³          ³          2 -> Data Inicio								  ³±±
±±³          ³          3 -> Data Fim									  ³±±
±±³          ³          4 -> Campo para Pesquisa de Data		 		  ³±±
±±³          ³          5 -> Criterio adicional para Filtro		 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cAliasFil	= Alias com a Tabela Gerada						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MontaTabEspBrow(cTab1, cTab2, aCampos, aInd, cCamposAD, aParamGer)
Local aArea      := GetArea()
Local aTabOri    := EstruTabela(cTab1)
Local aNomInd    := {}
Local aChaveInd  := {}
Local aCamposSql := aClone(aCampos)
Local aCamposTrb := {}
Local aEstruTab  := {}
Local cAliasFil  := ""
Local cQuery     := ""
Local cQuery1    := ""
Local cQuery2    := ""
Local cCols      := ""
Local cInd       := ""
Local i          := 0
Local j          := 0

//Alias para Tabelas
cAliasTrb:=CriaTrab(aTabOri,.T.)
cAliasFil:=GetNextAlias()

//Campos adicionais
If Len(cCamposAd)>0
	aCamposTrb:=STRTOKARR(AllTrim(cCamposAd),'+')
	For j=1 to Len(aCamposTrb)
		If aScan(aCamposSql,{|x| x[2] == aCamposTrb[j]}) == 0
			aaDD(aCamposSql,{aCamposTrb[j],aCamposTrb[j]})
		EndIf
	Next j
EndIf

//Verifica campos do indice a serem criados que nao existentem para mbrowse
//Gera array com indices que serao criados
DbSelectArea("SIX")
DbSetOrder(1)

For i=1 to Len(aInd)
	cInd:=RetAsc(Trim(Str(aInd[i])),1,.T.)
	DbSeek(cTab1+cInd)
	If !Eof()
		aCamposTrb:=STRTOKARR(AllTrim(CHAVE),'+')
		For j=1 to Len(aCamposTrb)
			If aScan(aCamposSql,{|x| x[2] == aCamposTrb[j]}) == 0
				aaDD(aCamposSql,{aCamposTrb[j],aCamposTrb[j]})
			EndIf
		Next j
		aadd(aNomInd,SubStr(cAliasTrb,1,7)+Ordem)
		aadd(aChaveInd,Trim(CHAVE))
	EndIf
Next i

//Campos para SQL
cCols:=""
For i:=1 to Len(aCamposSQl)
	cCols+=aCamposSql[i][2]+","
Next i

//Cria tabela de trabalho
If aParamGer[1]==1 .Or. aParamGer[1]==3
	cQuery1 := "Select  "+cCols+" 0 TIPO, R_E_C_N_O_ REGISTRO"
	cQuery1 += "  From  "+RetSqlName(cTab1)
	cQuery1 += " Where D_E_L_E_T_ ='' "

	If !Empty(aParamGer[2]) .Or. !Empty(aParamGer[3])
		cQuery1 += " And "
		cQuery1 += iif(!Empty(aParamGer[2]),aParamGer[4]+">='"+DTOS(aParamGer[2])+"'","")
		cQuery1 += iif(!Empty(aParamGer[3]),iif(!Empty(aParamGer[2]), " and "," ")+aParamGer[4]+"<='"+DTOS(aParamGer[3])+"'","")
	EndIf
	cQuery1 += iif(!Empty(aParamGer[5])," and "+aParamGer[5],"")
EndIf
If aParamGer[1]==2 .Or. aParamGer[1]==3
	cQuery2 := " Select "+cCols+" 1 TIPO, R_E_C_N_O_ REGISTRO"
	cQuery2 += "   From "+RetSqlName(cTab2)+"_CANC"
	cQuery2 += " Where D_E_L_E_T_ ='' "

	If !Empty(aParamGer[2]) .Or. !Empty(aParamGer[3])
		cQuery2 += " And "
		cQuery2 += iif(!Empty(aParamGer[2]),aParamGer[4]+">='"+DTOS(aParamGer[2])+"'","")
		cQuery2 += iif(!Empty(aParamGer[3]),iif(!Empty(aParamGer[2]), " and "," ")+aParamGer[4]+"<='"+DTOS(aParamGer[3])+"'","")
	EndIf
	cQuery2 += iif(!Empty(aParamGer[5])," and "+aParamGer[5],"")
EndIf

If Len(cQuery1)>0
	cQuery:=cQuery1
EndIf
If Len(cQuery1)>0 .And. Len(cQuery2)>0
	cQuery+= " Union "
EndIf
If Len(cQuery2)>0
	cQuery+=cQuery2
EndIf

cQuery     := ChangeQuery(cQuery)
DbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cAliasTrb,.F., .F.)

//Equaliza Campos
DbSelectArea(cAliasTrb)
aEstruTab:=dbStruct()
For i:= 1 To Len(aEstruTab)
	If aEstruTab[i,2]<>"C"
		TcSetField(cAliasTrb,aEstruTab[i,1],aEstruTab[i,2],aEstruTab[i,3],aEstruTab[i,4])
	EndIf
Next nI
dbGoTop()

Copy To &cAliasFil VIA "DBFCDX" //__LocalDriver
DbCloseArea()

//Cria Indices
dbUseArea( .T.,,cAliasFil,cAliasFil, If(.T. .Or. .F., !.F., NIL), .F. )
For i := 1 To Len(aNomInd)
	IndRegua(cAliasFil,aNomInd[i],aChaveInd[i])
Next i

//Seta Indices
dbClearIndex()
For i := 1 To Len(aNomInd)
	dbSetIndex(aNomInd[i]+OrdbagExt())
Next i

RestArea(aArea)
Return cAliasFil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HeaderSDE    ºAutor  ³Moises Nunes     º Data ³  19/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem do aHeaderSDE para utilizacao na gravacao do SDE  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HeaderSDE(aHeaderSDE)
Local aArea := GetArea()

DBSelectArea("SX3")
DBSetOrder(1)
MsSeek("SDE")
While !EOF() .AND. (X3_ARQUIVO == "SDE")
	If X3uso(X3_USADO) .AND. cNivel >= X3_NIVEL
		AADD(aHeaderSDE,{ 	Trim(x3titulo())	,X3_CAMPO	,X3_PICTURE	,;
							X3_TAMANHO			,X3_DECIMAL	,X3_VALID	,;
							X3_USADO			,X3_TIPO	,X3_ARQUIVO	,;
							X3_CONTEXT 									} )
	EndIf
	DBSkip()
End

RestArea(aArea)
Return (aHeaderSDE)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RateioRemFac ºAutor  ³Moises Nunes     º Data ³  19/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega automaticamente o rateio do item do Remito         º±±
±±º          ³                                          para a Factura    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RateioRemFac(aHeadSDE,aColsSDE,cItem,nRecSD1)
Local aArea      := GetArea()
Local nPosItem   := Ascan(aHeadSDE,{|x| AllTrim(x[2]) == "DE_ITEM"} )
Local nPosPerc   := Ascan(aHeadSDE,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local nPosCC     := Ascan(aHeadSDE,{|x| AllTrim(x[2]) == "DE_CC"} )
Local nPosConta  := Ascan(aHeadSDE,{|x| AllTrim(x[2]) == "DE_CONTA"} )
Local nPosItCta  := Ascan(aHeadSDE,{|x| AllTrim(x[2]) == "DE_ITEMCTA"} )
Local nPosCLVL   := Ascan(aHeadSDE,{|x| AllTrim(x[2]) == "DE_CLVL"} )
Local nPosACols	 := Ascan(aColsSDE,{|x| AllTrim(x[1]) == Alltrim(cItem) } )
Local nCt        := 0
Local nLinha	 := 0
Local nTDE_ITEM := TamSX3("DE_ITEM")[1]
Local cFilSDE	:= xFilial("SDE")

SD1->(MsGoTo(nRecSD1))
dbSelectArea("SDE")
SDE->(dbSetOrder(1))//DE_FILIAL+DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA+DE_ITEMNF+DE_ITEM
If SDE->(DbSeek(cFilSDE+SD1->( D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_ITEM ) ))
	While SD1->(!Eof()) .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM)==cFilSDE+SDE->(DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA+DE_ITEMNF)
		If nCt == 0
			If nPosACols <= 0
				aAdd(aColsSDE,{ cItem,{} } )
				nPosACols := Len(aColsSDE)
				nCt+=1
			EndIf
		EndIF

		aAdd(aColsSDE[nPosACols][2],Array( Len(aHeadSDE) + 1 ) )
		nLinha++
		aColsSDE[nPosACols][2][nLinha][nPosItem]  := StrZero(nLinha,nTDE_ITEM)
		aColsSDE[nPosACols][2][nLinha][nPosPerc]  := SDE->DE_PERC
		aColsSDE[nPosACols][2][nLinha][nPosCC]    := SDE->DE_CC
		aColsSDE[nPosACols][2][nLinha][nPosConta] := SDE->DE_CONTA
		aColsSDE[nPosACols][2][nLinha][nPosItCta] := SDE->DE_ITEMCTA
		aColsSDE[nPosACols][2][nLinha][nPosCLVL]  := SDE->DE_CLVL
		aColsSDE[nPosACols][2][nLinha][Len(aHeadSDE)+1] := .F.
		SDE->(dbSkip())
	EndDo

	lLeSDE:= .F.
EndIf

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LxGrvAutoCab  ³ Autor ³ Jose Lucas         ³ Data ³04/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar os campos de impostos de SF1 e SF2 à partir da gera- ³±±
±±³          ³ ção de documento por MsExecAuto.			                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LxGrvAutoCab()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxGrvAutoCab()
Local nC := 0
Local cAlias := If(Subs(aAutoCab[1][1],1,2)=="F1","SF1","SF2")
RecLock(cAlias,.F.)
For nC := 1 To Len(aAutoCab)
   	If Subs(aAutoCab[nC][1],4,6) $ "BASIMP|ALQIMP|VALIMP|SEGURO"
   		//&(aAutoCab[nC][1]) := aAutoCab[nC][2]
		(cAlias)->(FieldPut( FieldPos( aAutoCab[nC][1]), aAutoCab[nC][2]))
   	EndIf
   	If Subs(aAutoCab[nC][1],4,7) $ "VALMERC|VALBRUT|DESPESA"
   		//&(aAutoCab[nC][1]) := aAutoCab[nC][2]
		//(cAlias)->(FieldPut( FieldPos( aAutoCab[nC][1]), aAutoCab[nC][2]))
   	EndIf
   	If Subs(aAutoCab[nC][1],4,5) $ "FRETE"
 		(cAlias)->(FieldPut( FieldPos( aAutoCab[nC][1]), aAutoCab[nC][2]))
 	EndIf
   	If aAutoCab[nC][1] $ "cNatureza"
   		If cAlias == "SF1"
 			SF1->F1_NATUREZ := aAutoCab[nC][2]
 		Else
 			SF2->F2_NATUREZ := aAutoCab[nc][2]
 		EndIf
 	EndIf
Next nC
MsUnLock()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LxGrvAutoItem ³ Autor ³ Jose Lucas         ³ Data ³04/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar os campos de impostos de SD1 e SD2 à partir da gera- ³±±
±±³          ³ ção de documento por MsExecAuto.			                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LxGrvAutoItem(cAlias,aRecno)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC := Alias do Item (SD1 e SD2).                          ³±±
±±³          ³ ExpA := Array com numero do registro.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LxGrvAutoItem(cAliasI,aRecnoI)
Local nC := 0
Local nZ := 0
Local nY := 0
Local nX := 0
Local nPosSD1 := 0
Local aCusto := {}
Local aCustoEnt := {}
Local aImpostos := {}
Local cTESAuto := CriaVar("D1_TES")
Local lQtdZero := .F.
Local lD1_PROVENT := SD1->(FieldPos("D1_PROVENT")) > 0

For nC := 1 To Len(aAutoItens)
	&(cAliasI+"->(MsGoTo("+AllTrim(Str(aRecnoI[nC,1]))+"))")
	RecLock(cAliasI,.F.)
   	For nZ := 1 To Len(aAutoItens[nC])
   		If Subs(aAutoItens[NC][nZ][1],4,6) $ "BASIMP|ALQIMP|VALIMP"
   			&(aAutoItens[nC][nZ][1]) := aAutoItens[nC][nZ][2]
   		EndIf
   	Next nZ
   	If cAliasI == "SD1" .and. lD1_PROVENT
   		D1_PROVENT := SF1->F1_EST
   		//Atualizar o Custo de Entrada.
        aCusto := {{SD1->D1_TOTAL,{},0.00,"N","N","","",;
 		SD1->D1_COD,;
		SD1->D1_LOCAL,;
		SD1->D1_QUANT,;
		0.00,;
		"N",;
		0.00,;
		0.00,;
		"3",;
		"1",;
		0.00,0.00,0.00,0.00}}

		cTESAuto  := SD1->D1_TES
		aImpostos := DefImposto(cTESAuto)
		For nY:=1 to Len(aImpostos)
			nPosSD1 := SD1->(FieldPos("D1_"+Subs(aImpostos[nY][2],1,7)))
			If nPosSD1 > 0
			    If ( aImpostos[nY][5] $ "S1" )
			    	aCusto[1][1] += SD1->(FieldGet(nPosSD1))
			    ElseIf ( aImpostos[nY][5] $ "R2" )
			    	aCusto[1][1] -= SD1->(FieldGet(nPosSD1))
				EndIf
			EndIf
		Next nY
		aCustoEnt := RetCusEnt(,aCusto)
		If Len(aCustoEnt) > 0
			For nX:=1 to Len(aCustoEnt[1]) 								// Alterado para que o aCustoEnt seja montado com o CM
				aCustoEnt[1][nX] := aCustoEnt[1][nX]/SD1->D1_QUANT		// que sera passado na funcao GravaCusD1() na sequencia
			Next nX
			aCusto := GravaCusD1(aCustoEnt[1],"N",,,lQtdZero)
		EndIf
	EndIf
	MsUnLock()
Next nC
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaLocAtuSF3³ Autor ³ Jose Lucas             ³ Data ³04/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina tem como objetivo atualizar os livros fiscais à ³±±
±±³          ³ da geração dos documentos por MsExecAuto.                   ³±±
±±³          ³ Exemplo: FINA560 - Prestacao de contas do Caixinha.         ³±±
±±³          ³          FINA100 - Gastos Bancarios.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Tipo de Operacao                                     ³±±
±±³          ³        [1] Inclusao                                         ³±±
±±³          ³        [2] Exclusao                                         ³±±
±±³          ³ExpC2 : Tipo de Movimento                                    ³±±
±±³          ³        [E] Entrada                                          ³±±
±±³          ³        [S] Saida                                            ³±±
±±³          ³ExpN3 : RecNo do cabecalho da nota fiscal                    ³±±
±±³          ³ExpC4 : Alias do cabecalho da nota fiscal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaLocAtuSF3(nCaso,cTpOper,nRecNF,cAlias,cPDV,cCNAE,cFunOrig,nCD2)

Local aSavArea	 := GetArea()
Local aAreaSF1	 := SF1->(GetArea())
Local aAreaSF2	 := SF2->(GetArea())
Local aLivro	 := {}
Local aFixos 	 := {}
Local cCFO       := ""
Local nC         := 0
Local nZ         := 0
Local cChavePesq := ""
Local cFilSF3	:= xFilial("SF3")

Local lNFEArg   := 	cAlias == "SF1" .and. cPaisLoc== "ARG" .And.;
					SF1->(FieldPos("F1_TPVENT")) > 0 .And.;
					SF1->(FieldPos("F1_CAE")) > 0 .And.;
					SF1->(FieldPos("F1_VCTOCAE")) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava arquivo de Livros Fiscais (SF3)                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLivro	    := MaFisRet(,"NF_LIVRO")
aFixos		:= MatxAfixos()
lObserv		:= .F.

If Len(aLivro) > 0
	aLivro:=Adel(aLivro,1)
	aLivro:=aSize(aLivro,Len(aLivro)-1)
	nVlrTotal:=Len(aLivro)
Endif

For nC := 1 To Len(aAutoItens)
   	For nZ := 1 To Len(aAutoItens[nC])
		If AllTrim(aAutoItens[1][nZ][1]) $ "D1_CF|D2_CF"
			cCFO := aAutoItens[1][nZ][2]
		Endif
		If AllTrim(aAutoItens[1][nZ][1]) $ "D1_TES|D2_TES"
			cTES := aAutoItens[1][nZ][2]
		Endif
	Next nZ
	If cAlias == "SF1"
		cChavePesq := DTOC(SF1->F1_DTDIGIT)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+cCFO
	Else
		cChavePesq := DTOC(SF2->F2_EMISSAO)+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+cCFO
	EndIf
	SF3->(dbSetOrder(1))
		If ! SF3->(dbSeek(cFilSF3+cChavePesq))
		RecLock("SF3",.T.)
   	 	F3_FILIAL  := cFilSF3
    	F3_ENTRADA := If(cAlias=="SF1",SF1->F1_DTDIGIT,SF2->F2_DTDIGIT)
    	F3_NFISCAL := If(cAlias=="SF1",SF1->F1_DOC,SF2->F2_DOC)
    	F3_SERIE   := If(cAlias=="SF1",SF1->F1_SERIE,SF2->F2_SERIE)
    	F3_CLIEFOR := If(cAlias=="SF1",SF1->F1_FORNECE,SF2->F2_CLIENTE)
    	F3_LOJA    := If(cAlias=="SF1",SF1->F1_LOJA,SF2->F2_LOJA)
    	F3_CFO     := cCFO
    	F3_TES     := cTES
    	F3_TIPO    := "N"
    	F3_REPROC  := "S"
    	F3_TIPOMOV := If(cAlias=="SF1","C","V")
    	F3_ESTADO  := If(cAlias=="SF1",SF1->F1_EST,SF2->F2_EST)
    	F3_EMISSAO := If(cAlias=="SF1",SF1->F1_EMISSAO,SF2->F2_EMISSAO)
    	F3_VALCONT := If(cAlias=="SF1",SF1->F1_VALBRUT,SF2->F2_VALBRUT)
    	F3_DESPESA := If(cAlias=="SF1",SF1->F1_DESPESA,SF2->F2_DESPESA)
    	F3_FRETE   := If(cAlias=="SF1",SF1->F1_FRETE,SF2->F2_FRETE)
    	F3_FORMUL  := If(cAlias=="SF1",SF1->F1_FORMUL,SF2->F2_FORMUL)
    	F3_ESPECIE := IF(cAlias=="SF1",SF1->F1_ESPECIE,SF2->F2_ESPECIE)
    	//Incluir controle de Formulario.
    	F3_NFEARG  := SF3->F3_NFISCAL
		If lNFEArg
			F3_TPVENT  := SF1->F1_TPVENT
			F3_CAE     := SF1->F1_CAE
			F3_VCTOCAE := SF1->F1_VCTOCAE
		Endif
    	For nZ := 1 To Len(aAutoItens[nC])
	   		If Subs(aAutoItens[1][nZ][1],4,6) $ "BASIMP|ALQIMP|VALIMP"
	    		cCpoSF3 := "F3"+AllTrim(Subs(aAutoItens[1][nZ][1],3,8))
	   			&(cCpoSF3) := aAutoItens[nC][nZ][2]
	   		EndIf
	   	Next nZ
	   	MsUnLock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para atualizar o livro fiscal   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("MTA920L")
			ExecBlock("MTA920L",.F.,.F.)
		EndIf
	EndIf
Next nC
RestArea(aAreaSF2)
RestArea(aAreaSF1)
RestArea(aSavArea)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3NF2³ Autor ³ Marcelo Alexandre   ³ Data ³04.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza Tabela SX3							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AjustaSX3NF2()

Local aArea   := GetArea()
Local cUsado  := "€€€€€€€€€€€€€€€"		// Nao usado
Local cReserv := "šA"					// Permite alterar o tamanho e decimais
Local cPropri := ""
Local cValidL := ''

dbSelectArea("SX3")
dbSetOrder(2)

If cPaisLoc == "MEX"

	If MsSeek("F2_DOC")
		RecLock("SX3")
		If Alltrim(SX3->X3_VALID) <> 'ExistChav("SF2",M->F2_DOC+M->F2_SERIE+M->F2_CLIENTE+M->F2_LOJA)'
			X3_VALID := 'ExistChav("SF2",M->F2_DOC+M->F2_SERIE+M->F2_CLIENTE+M->F2_LOJA)'
		EndIf
		MsUnLock()
	Endif

	If MsSeek("D2_QTSEGUM")
		RecLock("SX3",.F.)
		If Alltrim(SX3->X3_VALID) <> 'Positivo() .and. A100SegUm()'
			X3_VALID := 'Positivo() .and. A100SegUm()'
		EndIf
		MsUnLock()
	Endif

EndIf

If (SX3->(MsSeek("D2_QTDAFAT"))) .AND. (SX3->X3_RESERV <> cReserv .OR. SX3->X3_USADO <> cUsado)
	RecLock("SX3",.F.)
	Replace X3_RESERV With cReserv
	Replace X3_USADO  With cUsado
	MsUnLock()
EndIf

If (SX3->(MsSeek("D2_QTDEFAT"))) .AND. (SX3->X3_RESERV <> cReserv .OR. SX3->X3_USADO <> cUsado)
	RecLock("SX3",.F.)
	Replace X3_RESERV With cReserv
	Replace X3_USADO  With cUsado
	MsUnLock()
EndIf

If (SX3->(MsSeek("D2_REMITO")))
	// Reutiliza variaveis p/ gravar caracteristicas de D2_REMITO em D2_ITEMREM e D2_SERIREM
	cReserv := SX3->X3_RESERV
	cUsado	:= SX3->X3_USADO
	cPropri := "V"
	If (SX3->X3_VISUAL <> cPropri)
		RecLock("SX3",.F.)
		Replace X3_VISUAL With cPropri
		MsUnLock()
	EndIf
	If (SX3->(MsSeek("D2_ITEMREM"))) .And. ;
		(SX3->X3_RESERV <> cReserv .Or. SX3->X3_USADO <> cUsado .Or. SX3->X3_VISUAL <> cPropri)
		RecLock("SX3",.F.)
		Replace X3_RESERV With cReserv
		Replace X3_USADO  With cUsado
		Replace X3_VISUAL With cPropri
		MsUnLock()
	EndIf
	If (SX3->(MsSeek("D2_SERIREM"))) .And. ;
		(SX3->X3_RESERV <> cReserv .Or. SX3->X3_USADO <> cUsado .Or. SX3->X3_VISUAL <> cPropri)
		RecLock("SX3",.F.)
		Replace X3_RESERV With cReserv
		Replace X3_USADO  With cUsado
		Replace X3_VISUAL With cPropri
		MsUnLock()
	EndIf
EndIf

If MsSeek("D2_PRCVEN")
	If !"Positivo()" $ SX3->X3_VALID
		Reclock("SX3",.F.)
		SX3->X3_VALID := "Positivo().And."+Alltrim(SX3->X3_VALID)
		MsUnlock()
	Endif
Endif

If MsSeek("D2_TOTAL")
	If !"Positivo()" $ SX3->X3_VALID
		Reclock("SX3",.F.)
		SX3->X3_VALID := "Positivo().And."+Alltrim(SX3->X3_VALID)
		MsUnlock()
	Endif
Endif

If (SX3->(MsSeek("EV_PERC"))) .AND. Empty(SX3->X3_PICTURE)
	RecLock("SX3",.F.)
	Replace X3_PICTURE With "@E 999.9999999"
	MsUnLock()
EndIf

If (SX3->(MsSeek("D2_COD"))) .AND.;
	(Upper('vazio().or.(ExistCpo("SB1").And.ALocPrdGrd().And.MaFisRef("IT_PRODUTO","MT100",M->D2_COD).And.A920IniCpo())') <> Upper(SX3->X3_VALID))
	If AT(".T.", SX3->X3_VALID) == 0
		RecLock("SX3",.F.)
		Replace X3_VALID With 'vazio().or.(ExistCpo("SB1").And.ALocPrdGrd().And.MaFisRef("IT_PRODUTO","MT100",M->D2_COD).And.A920IniCpo())'
		MsUnLock()
	EndIf
EndIf

If MsSeek("F1_TXMOEDA")
	If !"Positivo()" $ SX3->X3_VALID
		Reclock("SX3",.F.)
		SX3->X3_VALID := "Positivo()"+IIF(!Vazio(SX3->X3_VALID)," .And. "+Alltrim(SX3->X3_VALID),"")
		MsUnlock()
	Endif
Endif

If MsSeek("F2_TXMOEDA")
	If !"Positivo()" $ SX3->X3_VALID
		Reclock("SX3",.F.)
		SX3->X3_VALID := "Positivo()"+IIF(!Vazio(SX3->X3_VALID)," .And. "+Alltrim(SX3->X3_VALID),"")
		MsUnlock()
	Endif
	If !"A467TrcVal()" $ SX3->X3_VALID
		Reclock("SX3",.F.)
		SX3->X3_VALID := IIF(!Vazio(SX3->X3_VALID),Alltrim(SX3->X3_VALID)+" .And. A467TrcVal()","A467TrcVal()")
		MsUnlock()
	Endif
Endif

If (SX3->(MsSeek("F2_TPNFEXP"))) .And. AllTrim(SX3->X3_RELACAO) <> "'2'"
	RecLock("SX3",.F.)
	Replace X3_RELACAO With "'2'"
	MsUnlock()
Endif

If (SX3->(MsSeek("F2_LOJA"))) .And. AllTrim(SX3->X3_VALID) <> 'Iif(cPaisLoc == "BRA" ,.T.,Vazio() .Or. VldF2Loj())'
	RecLock("SX3",.F.)
    SX3->X3_VALID := 'Iif(cPaisLoc == "BRA" ,.T.,Vazio() .Or. VldF2Loj())'
	MsUnLock()
Endif

If cPaisLoc == "PER" .AND. (SX3->(MsSeek("F2_DOC"))) .And. Upper(Alltrim(SX3->X3_VALID))<> 'CTRFOLIOS(XFILIAL("SF2"),M->F2_SERIE,M->F2_ESPECIE,M->F2_DOC)'
	RecLock("SX3",.F.)
    SX3->X3_VALID := 'CtrFolios(xFilial("SF2"),M->F2_SERIE,M->F2_ESPECIE,M->F2_DOC)'
	MsUnLock()
Endif

If cPaisLoc == "COL" .AND. (SX3->(MsSeek("F1_SERIE"))) .And. Upper(Alltrim(SX3->X3_VALID))<> 'MAFISREF("NF_SERIENF","MT100",M->F1_SERIE) .AND. CtrFolios(xFilial("SF1"),M->F1_SERIE,M->F1_ESPECIE,M->F1_DOC)'
	RecLock("SX3",.F.)
    SX3->X3_VALID := 'MAFISREF("NF_SERIENF","MT100",M->F1_SERIE) .AND. CtrFolios(xFilial("SF1"),M->F1_SERIE,M->F1_ESPECIE,M->F1_DOC)'
	MsUnLock()
Endif

If cPaisLoc # 'ARG'
	
	If MsSeek("D1_LOCALIZ") .And. Empty(X3_VALID)
		RecLock("SX3",.F.)
	    SX3->X3_VALID	:= "Vazio().Or.ExistCpo('SBE', M->D1_LOCALIZ, 9)"
	    SX3->X3_F3		:= "SBE"
		MsUnLock()
	Endif
	
Else
	
	cValidL := "Vazio() .Or. ExistCpo('SBE', GDFieldGet('D1_LOCAL') + M->D1_LOCALIZ, 1)"
	
	If MsSeek("D1_LOCALIZ") .And. (Empty(X3_VALID) .Or. AllTrim(SX3->X3_VALID) # cValidL)
		
		RecLock("SX3", .F.)
			
	    	SX3->X3_VALID	:= cValidL
	    	SX3->X3_F3		:= "SBE"
	    	
		SX3->(MsUnlock())
		
	EndIf
	
EndIf

If (SX3->(MsSeek("D1_QUANT"))) .And. AllTrim(SX3->X3_VALID) <> 'A103TOLER().And.A465QtdNcc().And.Positivo().And.A100SegUm().And.MaFisRef("IT_QUANT","MT100",M->D1_QUANT)' .And. cPaisLoc != "BRA"
	RecLock("SX3",.F.)
    SX3->X3_VALID := 'A103TOLER().And.A465QtdNcc().And.Positivo().And.A100SegUm().And.MaFisRef("IT_QUANT","MT100",M->D1_QUANT)'
	MsUnLock()
Endif

If cPaisLoc <> "BRA" .And. MsSeek("D1_ENDER") .And. Empty(X3_WHEN)
	RecLock("SX3",.F.)
    SX3->X3_WHEN	:= "IntDl()"
	MsUnLock()
Endif
If cPaisLoc == "ARG"
	If MsSeek("F1_TPVENT")
		RecLock("SX3",.F.)
		SX3->X3_TITULO  := "Tipo Venda"
		SX3->X3_TITSPA  := "Tp. Venta"
		SX3->X3_TITENG  := "Sale Tp."
		SX3->X3_DESCRIC := "Tipo de Venda"
		SX3->X3_DESCSPA := "Tipo de Venta"
		SX3->X3_DESCENG := "Type of Sale"
		SX3->X3_CBOX    := "B=Venda de Bens;S=Prestação de Serviços;A=Ambos"
		SX3->X3_CBOXSPA := "B=Venta de Bienes;S=Prestacion de Servicios;A=Ambos"
		SX3->X3_CBOXENG := "B=Assets;S=Service;A=Others"
		SX3->X3_VALID   := "Vazio() .Or.  Pertence('BSA')"
		MsUnLock()
	EndIf
Endif

If cPaisLoc == "PER"
	If SX3->(MsSeek("F2_TPDOC")) .AND. SX3->X3_PICTURE <> '@!'
		RecLock("SX3",.F.)
		Replace X3_PICTURE With "@!"
		MsUnLock()
	EndIf
Endif

If SX3->(MsSeek("D2_LOTECTL")) .And. Empty(X3_VALID)
	RecLock("SX3",.F.)
    SX3->X3_VALID	:= "LocXVlot()"
	MsUnLock()
EndIf

If SX3->(MsSeek("D2_NUMLOTE")) .And. Empty(X3_VALID)
	RecLock("SX3",.F.)
    SX3->X3_VALID	:= "LocXVlot()"
	MsUnLock()
EndIf


//Atualiza o campo X3_F3 com a tabela SF4

If cPaisLoc $ "ARG|BOL"
	dbSelectArea("SXB")
	dbSetOrder(1)

	If !SXB->(dbSeek("SF4"))
		AjustaSXBNF2()
	EndIf

	dbSelectArea("SX3")
	dbSetOrder(2)
	If SX3->(MsSeek("B1_TE")) .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
	    SX3->X3_F3	:= "SF4"
		MsUnLock()
	EndIf


	If SX3->(MsSeek("B1_TS")) .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
	    SX3->X3_F3	:= "SF4"
		MsUnLock()
	EndIf

	If SX3->(MsSeek("D1_TES")) .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
	    SX3->X3_F3	:= "SF4"
		MsUnLock()
	EndIf

	If SX3->(MsSeek("D2_TES")) .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
	    SX3->X3_F3	:= "SF4"
		MsUnLock()
	EndIf

	If SX3->(MsSeek("F3_TES")) .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
	    SX3->X3_F3	:= "SF4"
		MsUnLock()
	EndIf
EndIf

If cPaisLoc == "COL"
	AjustaSXBNF2()
EndIf

//Coloca o titulo para o campo para evitar erro no filtro do Browse
If MsSeek("F1_REMITO") .And. (Empty(SX3->X3_TITSPA) .OR. Empty(SX3->X3_DESCSPA))
	RecLock("SX3",.F.)
	SX3->X3_TITSPA	:= "N§ Remision"
	SX3->X3_DESCSPA	:= "Numero da Remision"
	MsUnLock()
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1NF2³ Autor ³ Alexandre Inacio Lemes³Data ³31/05/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Corrige a traducao da Perg Tipo de Factura 465N e 466N     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AjustaSX1NF2(cMATX)
Local aArea := { Alias(), IndexOrd() }
Local aPerg := {}
Local aCpos := {}
Local nCpos := 0
Local nX    := 0
Local nI    := 0
Local nGrp  := 0
Local nHlp  := 0
Local cPerg := "MTXRED"
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

Default cMATX := " "
cMATX := AllTrim(cMATX) + Space((Len(SX1->X1_GRUPO)-Len(AllTrim(cMATX))))
cPerg := cPerg + Space(Len(SX1->X1_GRUPO)-Len(AllTrim(cPerg)))

If cMATX == "MATXNF    "
	DbSelectArea("SX1")
	If !MsSeek(cPerg + "01")
		nCpos := FCount()
		nX := 0
		aPerg := {}
		nGrp := FieldPos("X1_GRUPO")
		nHlp := FieldPos("X1_HELP")
		MsSeek(cMATX+"01")
		While (nX < 4) .AND. (X1_GRUPO == cMATX)
			nX++
			aCpos := {}
			For nI := 1 To nCpos
				Aadd(aCpos,FieldGet(nI))
			Next
			aCpos[nGrp] := cPerg
			aCpos[nHlp] := "." + AllTrim(cMATX) + StrZero(nX,2) + "."
			Aadd(aPerg,aCpos)
			DbSkip()
		End
		For nX := 1 To Len(aPerg)
			RecLock("SX1",.T.)
			For nI := 1 To nCpos
				FieldPut(nI,aPerg[nX,nI])
			Next
			MsUnLock()
		Next
		DbCommit()
	Endif
Else
	dbSelectArea("SX1")
	dbSetOrder(1)
	If MsSeek("MT465N02")
		RecLock("SX1",.F.)
		Replace X1_DEFSPA1  with "Debito         "
		Replace X1_DEFSPA2  with "Credito        "
		MsUnLock()
	EndIf

	If MsSeek("MT466N02")
		RecLock("SX1",.F.)
		Replace X1_DEFSPA1  with "Debito         "
		Replace X1_DEFSPA2  with "Credito        "
		MsUnLock()
	EndIf
Endif

aHelpPor	:=	{"Informe o No. do Pedido de Compras.     "}
aHelpEng	:=	{"Enter purchase order number.            "}
aHelpSpa	:=	{"Informe el Nº del Pedido de compras.    "}

PutHelp("PA101NPCNFE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Informe o No. do Pedido de Compras ou   ",;
				 "verifique o conteudo dos parametros     ",;
				 "MV_PCNFE e MV_TESPCNF."}

aHelpEng	:=	{"Enter purchase order number or verify   ",;
				 "the content of parameters MV_PCNFE and  ",;
				 "MV_TESPCNF."}

aHelpSpa	:=	{"Informe el Nº del Pedido de compras o   ",;
				 "verifique el contenido de los parametros",;
				 " MV_PCNFE y MV_TESPCNF."}

PutHelp("SA101NPCNFE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Quantidade superior ao saldo do         ","documento original."}
aHelpEng	:=	{"Amount exceeds the balance of the       ","original document."}
aHelpSpa	:=	{"Cantidad superior al saldo del          ","documento original."}
PutHelp("PA466NQTDIS",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Verifique a quantidade disponível no    ","documento original."}
aHelpEng	:=	{"Check the quantity available in the     ","original document."}
aHelpSpa	:=	{"Verifique la cantidad disponible en el  ","documento original."}
PutHelp("SA466NQTDIS",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"O TES da factura nao deve controlar     ","estoque, pois o TES do remito vinculado"," nao controla."}
aHelpEng	:=	{"The TIO of invoice should not control   ","stock, because the TIO of conduce      ","is not bound controls."}
aHelpSpa	:=	{"El TES de la factura no debe controlar  ","stock, pues el TES del remito vinculado"," no controla."}
PutHelp("PA101FACTES",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Selecione um TES com campo              ","'Atualiza estoque' = N."}
aHelpEng	:=	{"Select a TIO on the 'Update Stock'= N.  "}
aHelpSpa	:=	{"Seleccione un TES con campo             ","'Actualiza stock' = N."}
PutHelp("SA101FACTES",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"O TES da factura nao deve atualizar     ","ativo fixo, pois o TES do remito ","vinculado já atualiza."}
aHelpEng	:=	{"The TIO of invoice should not update    ","fixed asset, because the TIO of ","conduce already updates."}
aHelpSpa	:=	{"El TES de la factura no debe actualizar ","activo fijo, pues el TES del remito ","vinculado ya actualiza."}
PutHelp("PA101ATFTES",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"Selecione um TES com campo              ","'Atualiza Ativo Fixo' = N."}
aHelpEng	:=	{"Select a TIO on the                     ","'Updates Fixed Asset'= N."}
aHelpSpa	:=	{"Seleccione un TES con campo             ","'Actualiza Inmovilizado = N."}
PutHelp("SA101ATFTES",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor	:=	{"A quantidade digitada é maior que a     ","quantidade da nota fiscal original."}
aHelpEng	:=	{"The amount entered is grater than the   ","amount of the original invoice.    "}
aHelpSpa	:=	{"La cantidad digitada es superior a la   ","cantidad de la factura original.   "}
PutHelp("PA465NQTNCC",aHelpPor,aHelpEng,aHelpSpa,.T.)

dbSelectArea( aArea[1] )
dbSetOrder( aArea[2] )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASXBNF2 ºAutor ³Luis Gustavo      º Data ³  09/16/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta consulta padrão                                     º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjustaSXBNF2()
Local aArea		:= GetArea()
Local nQtde		:= 0
Local aSXB 		:= {}
Local aEstrut	:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Local i      	:= 0
Local j      	:= 0

dbSelectArea("SXB")
dbSetOrder(1)

If cPaisLoc == 'COL'

	If (SXB->(DbSeek("CC2MUN")) .And. SXB->XB_DESCRI<>"Municipio Nota/Fat.") .Or. SXB->(Eof())
		While !SXB->(Eof()) .And. AllTrim(SXB->XB_ALIAS) == "CC2MUN"
			RecLock("SXB",.F.)
	  		SXB->(dbDelete())
		 	MsUnLock()
			SXB->(DbSkip())
		EndDo
		Aadd(aSXB,{"CC2MUN","1","01","DB","Municipio Nota/Fat.","Municipio Fact.","City Inv.","CC2"})
		Aadd(aSXB,{"CC2MUN","2","01","01","Estado + Municipio","Depart + Municipio","State + City",""})
		Aadd(aSXB,{"CC2MUN","2","02","02","Municipio","Municipio","City",""})
		Aadd(aSXB,{"CC2MUN","4","01","01","Estado","Departamento","State","CC2_EST"})
		Aadd(aSXB,{"CC2MUN","4","01","02","Municipio","Municipio","City","CC2_CODMUN"})
		Aadd(aSXB,{"CC2MUN","4","01","03","Desc.Mun.","Desc.Mun.","City Desc.","CC2_MUN"})
		Aadd(aSXB,{"CC2MUN","4","02","04","Estado","Departamento","State","CC2_EST"})
		Aadd(aSXB,{"CC2MUN","4","02","05","Municipio","Municipio","City","CC2_CODMUN"})
		Aadd(aSXB,{"CC2MUN","4","02","06","Desc.Mun.","Desc.Mun.","City Desc.","CC2_MUN"})
		Aadd(aSXB,{"CC2MUN","5","01","","","","","CC2->CC2_CODMUN"})
	EndIf

	If (SXB->(DbSeek("CC2SFF")) .And. SXB->XB_DESCRI<>"Municipio Ad.Imp.") .Or. SXB->(Eof())
		While !SXB->(Eof()) .And. AllTrim(SXB->XB_ALIAS) == "CC2SFF"
			RecLock("SXB",.F.)
	  		SXB->(dbDelete())
		 	MsUnLock()
			SXB->(DbSkip())
		EndDo
		Aadd(aSXB,{"CC2SFF","1","01","DB","Municipio Ad.Imp.","Municipio Ad.Imp.","City Add.Taxes","CC2"})
		Aadd(aSXB,{"CC2SFF","2","01","01","Estado + Municipio","Depart + Municipio","State + City",""})
		Aadd(aSXB,{"CC2SFF","2","02","02","Municipio","Municipio","City",""})
		Aadd(aSXB,{"CC2SFF","4","01","01","Estado","Departamento","State","CC2_EST"})
		Aadd(aSXB,{"CC2SFF","4","01","02","Municipio","Municipio","City","CC2_CODMUN"})
		Aadd(aSXB,{"CC2SFF","4","01","03","Desc.Mun.","Desc.Mun.","City Desc.","CC2_MUN"})
		Aadd(aSXB,{"CC2SFF","4","02","04","Estado","Departamento","State","CC2_EST"})
		Aadd(aSXB,{"CC2SFF","4","02","05","Municipio","Municipio","City","CC2_CODMUN"})
		Aadd(aSXB,{"CC2SFF","4","02","06","Desc.Mun.","Desc.Mun.","City Desc.","CC2_MUN"})
		Aadd(aSXB,{"CC2SFF","5","01","","","","","CC2->CC2_CODMUN"})
		Aadd(aSXB,{"CC2SFF","6","01","","","","","CC2->CC2_EST==M->FF_ZONFIS"})
	EndIf

	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !DbSeek(PADR(aSXB[i,1],Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				RecLock("SXB",.T.)
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				dbCommit()
				MsUnLock()
			EndIf
		EndIf
	Next i

Else

	If SXB->(DbSeek("SF4   "))
		While SXB->XB_ALIAS == "SF4   " .And. SXB->(!Eof())
	    	If SXB->XB_COLUNA=="DB"
	    		nQtde += 1
	    	EndIf
			SXB->(dbSkip())
		End
	EndIf

	If nQtde > 1 .And. SXB->(DbSeek("SF4   "))
		While SXB->XB_ALIAS == "SF4   "
			RecLock("SXB",.F.)
			SXB->(Dbdelete())
			SXB->(MsUnlock())
			SXB->(dbSkip())
		End
	EndIf

	If !SXB->(MsSeek("SF4   101DB"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "1"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "DB"
		SXB->XB_DESCRI  := "Tipo de Entr. Saída"
		SXB->XB_DESCSPA := "Tipo Entrada Salida "
		SXB->XB_DESCENG := "Infl./Outfl. Type"
		SXB->XB_CONTEM  := "SF4"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   20101"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "2"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "01"
		SXB->XB_DESCRI  := "Código"
		SXB->XB_DESCSPA := "Codigo"
		SXB->XB_DESCENG := "Code"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   30101"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "3"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "01"
		SXB->XB_DESCRI  := "Cadastra Novo"
		SXB->XB_DESCSPA := "Registra Nuevo"
		SXB->XB_DESCENG := "Add New"
		SXB->XB_CONTEM  := "ª#A081Inclui#A081Visual"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   40101"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "4"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "01"
		SXB->XB_DESCRI  := "COD"
		SXB->XB_DESCSPA := "Codigo"
		SXB->XB_DESCENG := "CODE"
		SXB->XB_CONTEM  := "F4_CODIGO"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   40102"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "4"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "02"
		SXB->XB_DESCRI  := "TP"
		SXB->XB_DESCSPA := "TP"
		SXB->XB_DESCENG := "TYPE"
		SXB->XB_CONTEM  := "F4_TIPO"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   40103"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "4"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "03"
		SXB->XB_DESCRI  := "CF"
		SXB->XB_DESCSPA := "CF"
		SXB->XB_DESCENG := "FISCAL CODE"
		SXB->XB_CONTEM  := "F4_CF"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   40104"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "4"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "04"
		SXB->XB_DESCRI  := "DUP"
		SXB->XB_DESCSPA := "Genera Titulo"
		SXB->XB_DESCENG := "TRADE NOTE"
		SXB->XB_CONTEM  := "F4_DUPLIC"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   40105"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "4"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "05"
		SXB->XB_DESCRI  := "EST"
		SXB->XB_DESCSPA := "STOCK"
		SXB->XB_DESCENG := "INVENTORY"
		SXB->XB_CONTEM  := "F4_ESTOQUE"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   40112"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "4"
		SXB->XB_SEQ     := "01"
		SXB->XB_COLUNA  := "12"
		SXB->XB_DESCRI  := "TEXTO"
		SXB->XB_DESCSPA := "TEXTO"
		SXB->XB_DESCENG := "TEXT"
		SXB->XB_CONTEM  := "F4_TEXTO"
		MsUnlock()
	EndIf

	If !SXB->(MsSeek("SF4   501"))
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "SF4"
		SXB->XB_TIPO    := "5"
		SXB->XB_SEQ     := "01"
		SXB->XB_CONTEM  := "SF4->F4_CODIGO"
		MsUnlock()
	EndIf

	If SXB->(MsSeek("SF4    40104"))
		RecLock("SXB",.F.)
		If Alltrim(SXB->XB_DESCSPA) <> "GENERA TITULO"
			SXB->XB_DESCSPA := "GENERA TITULO"
		EndIf
		MsUnLock()
	EndIf
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX5NF2³ Autor ³Fabio Rogerio Pereira ³ Data ³19/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjustaSX5NF2()

Local aSX5   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

aSX5 := {{Space(Len(xFilial("SX5"))),"05","NDE","NOTA DE DEBITO EXTERNA","NOTA DE DEBITO EXTERNA","EXTERNAL DEBIT NOTE"},;
			{Space(Len(xFilial("SX5"))),"05","NCE","NOTA DE CREDITO EXTERNA","NOTA DE CREDITO EXTERNA","EXTERNAL CREDIT NOTE"} }

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !DbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			lSX5	:= .T.
			RecLock("SX5",.T.)

			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GrvEspCan    ³ Autor ³ Marco Aurelio - Mano    ³ Data ³10/08/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza tabelas-espelhos das NFS canceladas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GrvEspCan(ExpC1,ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome do alias para criacao da tabela espelho             ³±±
±±³          ³ExpN1 = Numero do registro a ser gravado na tabela espelho       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SAFT-PT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GrvEspCan(cAlias,nReg)
Local cTabela  := ""	// Nome da tabela espelho a ser atualizada
Local cQuery   := ""	// Auxiliar para execucao de query para insercao de registros
Local cColsIns := ""	// String com nome das colunas a serem atualizadas na nova tabela
Local aEstru   := {}	// Array com estrutura das colunas a serem atualizadas
Local nInd     := 0		// Indexador de laco For/Next
Local lRet     := .t.	// Conteudo de retorno

cTabela := RetSqlName(cAlias)+"_CANC"
aEstru  := (cAlias)->(dbStruct())

If TcCanOpen(cTabela)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para criar string com as colunas a serem atualizadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To Len(aEstru)
		cColsIns += aEstru[nInd][1]+", "
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Insere dados na tabela espelho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "INSERT INTO "+cTabela+" ( "+cColsIns+ " D_E_L_E_T_, R_E_C_N_O_  ) "
	cQuery += "SELECT "+cColsIns+" D_E_L_E_T_, R_E_C_N_O_ "
	cQuery += "FROM "+RetSqlName(cAlias)
	cQuery += " WHERE R_E_C_N_O_ = "+Alltrim(Trim(Str(nReg)))

	If TcSqlExec(cQuery) <> 0

		Aviso(STR0033,STR0063+"("+cTabela+")",{"OK"}) // Atenção##Falha na tentativa de inserir dados na tabela espelho
		lRet := .f.

	EndIf

EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MATA462G     ³ Autor ³ Marco Aurelio - Mano    ³ Data ³02/08/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Manutencao de Guias de Remessas - Portugal                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MATA462G()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA462G(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
DEFAULT lSeek	:=	.T.

PRIVATE aParamGer := {}
Private lVldForm     := .f.
Private lPrimVldForm := .F.

AJUSTASX3NF2()
nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .OR. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		nTipo := 55		// Normal
	EndIf
Else

	nTipo := 55
	aAdd(aParamGer,1)   //1-NORMAL /2-CANCELADA
	aAdd(aParamGer,STOD("  /  /  ")/*MV_PAR01*/)
	aAdd(aParamGer,STOD("  /  /  ")/*MV_PAR02*/)
	aAdd(aParamGer,"F2_EMISSAO")
	aAdd(aParamGer,"F2_TIPODOC='55'")

EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MATA462GC     ³ Autor ³ VENDAS E CRM  -         ³ Data ³22/05/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Guias de Remessas Canceladas     - Portugal                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MATA462G()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA462CG(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
DEFAULT lSeek	:=	.T.

PRIVATE aParamGer := {}
Private lVldForm     := .f.
Private lPrimVldForm := .F.

AJUSTASX3NF2()
nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .OR. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		nTipo := 55		// Normal
	EndIf
Else

	If Pergunte("MT462GPER",.T.)

		nTipo := 55
		aAdd(aParamGer,2)   //1-NORMAL /2-CANCELADA
		aAdd(aParamGer,MV_PAR01)
		aAdd(aParamGer,MV_PAR02)
		aAdd(aParamGer,"F2_EMISSAO")
		aAdd(aParamGer,"F2_TIPODOC='55'")

	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return


/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CarregaLanc   ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga dos lanç. padronizados por tipo de NF          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

Function CarregaLanc(nTipo)

Local aRet 		:= array(2)	//Retorno da funcao
/*								[1] - aLpC
								[2] - aLpI
*/

Private aLpC	:= {}			//Array com o numero dos lanç. padrao referentes a Cabecalho
Private aLpI	:= {}			//Array com o numero dos lanç. padrao referentes a Itens
Private aLpCDel:= {}			//Array com o numero dos lanç. padrao referentes a Cabecalho
Private aLpIDel:= {}			//Array com o numero dos lanç. padrao referentes a Itens

Do Case
	Case nTipo == 1 .OR. nTipo == 17 .OR. nTipo == 18 .OR. nTipo == 19 // EQU - Nota de Venta | AUS - RCTI | MEX - Adiantamento
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 2
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 3
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 4
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 5
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 6
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel	:= {"635"}				;	aLpIDel 	:= {"630"}
	Case nTipo == 7
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 8
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 9
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 10
		aLpC 		:= {"660","950"}	;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665","955"}	;	aLpIDel 	:= {"655"}
	Case nTipo == 11
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 12
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 13
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 14
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 15
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 50
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 51
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 52
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 53
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 55 .And. cPaisLoc == "PTG"
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 54
		aLpC 		:= {"710"}			;	aLpI 		:= {"720"}
		aLpCDel 	:= {"650"}			;	aLpIDel		:= {"655"}
	Case nTipo == 60
		aLpC 		:= {"660","950"}	;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665","955"}	;	aLpIDel 	:= {"655"}
	Case nTipo == 61
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}
	Case nTipo == 62
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 63
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel	:= {"655"}
	Case nTipo == 64
		aLpC 		:= {"750"}			;	aLpI 	:= {"650"}
		aLpCDel 	:= {"650"}			;	aLpIDel	:= {"655"}
EndCase

aRet[1] := aLpC
aRet[2] := aLpI

Return(aRet)

/*
±±ºPrograma  ³RetDiaUtilºAutor  ³Camila Januario     º Data ³  01/21/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna 5o dia util do mes.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Peru - Geração de título de Detração                       º±±
*/
Function RetDiaUtil(cMes, cAno)

Local nDia := 1
Local nUtil := 0
Local dRetData := CTOD("  /  /  ")

If Alltrim(cMes) == "12"
	cMes := "1"
	cAno := Str(Val(cAno)+1)
Else
	cMes :=	Str(Val(cMes)+1)
EndIF

aFeriados:=RetFeriados()
While nUtil < 5
	dData:=CTOD((Str(nDia))+"/"+cMes+"/"+cAno)
	If ( dData == DataValida(dData)  .And. Ascan(aFeriados,Dtos(dData)) == 0    )
		dRetData := CTOD((Str(nDia))+"/"+cMes+"/"+cAno)
		nUtil++
	EndIf
	nDia++
EndDo

Return dRetData

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MATA467C     ³ Autor ³ Marco Aurelio - Mano    ³ Data ³12/09/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Consulta de NFs canceladas - Portugal                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MATA467C()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA467C(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
DEFAULT lSeek	:=	.T.

PRIVATE aParamGer := {}

AJUSTASX3NF2()
nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		nTipo := 1		// Normal
	EndIf
Else

	If Pergunte("MT467CPER",.T.)

		nTipo := 1

		aAdd(aParamGer,2)
		aAdd(aParamGer,MV_PAR01)
		aAdd(aParamGer,MV_PAR02)
		aAdd(aParamGer,"F2_EMISSAO")
		aAdd(aParamGer,"F2_TIPODOC NOT IN('55','50')")

	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALocVldGrd³Autor  ³ Marco Bianchi         ³ Data ³20/10/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao dos itens do Grid na grade de produtos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. se Valido e .F. se Invalido                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Objeto de Grade das rotinas MATA462N, MATA465N e MATA467N    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ALocVldGrd()

Local lValido := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se Houver necessidade de novas validacoes na entrada de dados nas   ³
//³ celulas do Grid elas deverao ser inseridas nessa funcao.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Positivo()
	lValido := .T.
EndIf
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidaIvaAdq   ºAutor  ³Julio C.Guerato º Data ³ 20/09/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Iva Adquirente - Portugal                             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aCabNota = Array com Cabecalho Nota                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. = Iva Adq.Ok / .F. = Iva Adq.com Problema			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidaIvaAdq(aCabNota)
Local nPosIva   := 0
Local nPosIvaCF := 0
Local nPosLoja  := 0
Local nPosTipo  := 0
Local nPosDocOri:= 0
Local nPosSerOri:= 0
Local nIva1     := 0
Local nIva2     := 0
Local nCompDoc  := 0
Local nX        := 0
Local cFiltroSF1 := SF1->(dbFilter())
Local lRet      := .T.
Local cFilSB1	:= xFilial("SB1")
Local cFilSF1	:= xFilial("SF1")

nPosIva   := AScan(aCabNota[1],IIF(aCfgNf[4]=="SF1","F1_IVAADQ","F2_IVAADQ"))
nPosIvaCF := AScan(aCabNota[1],IIF(aCfgNf[4]=="SF1","F1_FORNECE","F2_CLIENTE"))
nPosLoja  := AScan(aCabNota[1],IIF(aCfgNf[4]=="SF1","F1_LOJA","F2_LOJA"))
nPosPdIva := aScan(aHeader,{|x| AllTrim(x[2])==IIF(aCfgNf[4]=="SF1","D1_COD","D2_COD")})
nPosTipo  := AScan(aCabNota[1],IIF(aCfgNf[4]=="SF1","F1_TIPO","F2_TIPO"))

SF1->(dbClearFilter())

IF nPosIva>0 .And. AllTrim(cEspecie)$"NF|NDP|NCP|NDI|NCI|GDN"
	If aCabNota[2][nPosIva]=="1"
		If aCfgNf[2]=="SA1"
			//Cliente
			DbSelectArea("SA1")
			DbSetOrder(1)
			If FieldPos("A1_IVAADQ")>0
				If MsSeek(xFilial("SA1")+aCabNota[2][nPosIvaCF])
					If A1_IVAADQ=="1"
						nIva1:=1
					EndIf
				EndIf
			EndIf
		Else
			//Fornecedor
			DbSelectArea("SA2")
			DbSetOrder(1)
			If FieldPos("A2_IVAADQ")>0
				If MsSeek(xFilial("SA2")+aCabNota[2][nPosIvaCF])
					If A2_IVAADQ=="1"
						nIva1:=1
					EndIf
				EndIf
			EndIf
		EndIf

		//Verifica Produtos se Cliente ou Fornecedor permitir IVA
		If nIva1>0
			DbSelectArea("SB1")
			DbSetOrder(1)
			If FieldPos("B1_IVAADQ")>0
				For nX := 1 to Len(aCols)
					If aCols[nX][Len(aCols[nX])]
						Loop
					EndIf
					If MsSeek(cFilSB1+aCols[nX][nPosPdIva])
						IF B1_IVAADQ=="1"
							nIva2+=1
						EndIf
					EndIf
					If nIva2>0
						Exit
					EndIf
				Next nX
			EndIf
		EndIf

		//Exibe mensagem e informa inconsistencia na configuracao do IVA //
		If nIva1==0
			Aviso(STR0033,IIF(aCfgNf[2]=="SA1",STR0057,STR0058)+"-"+STR0060,{STR0041})
			lRet := .F.
		EndIf
		If nIva1>0 .And. nIva2==0
			Aviso(STR0033,STR0059,{STR0041})
			lRet := .F.
		EndIf
	EndIf
EndIf

//Valida Documento que está sendo digitado X Documento que esta amarrado
If lRet .And. nPosIva>0
	//Valida se o Doc.vinculado a Factura possui mesma configuração de Iva Adquirente
	If AllTrim(cEspecie)$"NF|"
		 nPosDocOri:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_REMITO"})
		 nPosSerOri:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_SERIREM"})
		 If nPosDocOri>0 .And. nPosSerOri>0
		 	 For nX := 1 to Len(aCols)
		 	 	If Empty(aCols[nX][nPosDocOri])
		 	 		Loop
		 	 	EndIf
				DbSelectArea("SF1")
				DbSetOrder(1)
				DbSeek(cFilSF1+aCols[nX][nPosDocOri]+aCols[nX][nPosSerOri]+aCabNota[2][nPosIvaCF]+aCabNota[2][nPosLoja]+"N")
				If !Eof()
  				    //Considera somente os documentos que nao estao na lista
					If !AllTrim(F1_ESPECIE)$"RCN|"
						If aCabNota[2][nPosIva]<>F1_IVAADQ
							nCompDoc+=1
						EndIf
					EndIf
				EndIf
				//Achou um doc diferente, ignora os demais
				If nCompDoc>0
					exit
				EndIf
			Next nX
		 EndIf
		 If nCompDoc>0
		 	Aviso(STR0033,STR0061+CHR(13)+STR0062,{STR0041})
			lRet := .F.
		 EndIf
	EndIf
EndIf

If !Empty(cFiltroSF1)
	SF1->(dbSetFilter({||&cFiltroSF1},cFiltroSF1))
EndIF

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldForLoja() ºAutor  ³Moises Nunes     º Data ³  13/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validar Fornecedor e Loja                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldForLoja(cNomeAlias)
Local aArea := GetArea()
Local cForne:=Space(Len(M->F1_FORNECE))
Local cLoja :=Space(Len(M->F1_LOJA))
If cNomeAlias=="SA2"
	DBSelectArea("SA2")
	DBSetOrder(1)
	If !MsSeek(xFilial('SA2')+M->F1_FORNECE, .F.)
		M->F1_FORNECE:=cForne
		M->F1_LOJA   :=cLoja
	Else
		If !MsSeek(xFilial('SA2')+M->F1_FORNECE+M->F1_LOJA, .F.)
			M->F1_LOJA:=cLoja
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AltConPad    ³ Autor ³ Anieli Rodrigues        ³ Data ³01/11/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Altera a consulta padrao dos indices - Utilizado na opção Busca  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AltConPad(cCampo,cPad)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCampo - Nome Campo a ser alterado                               ³±±
±±³          |cPad   - Consulta padrão 										   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOCXNF	                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AltConPad(cCampo,cPad)
Local aInd  := {}
Local aInd1 := {}
Local aArea := GetArea()
Local cTab  := aCfgNF[4]
Local nPos  := 0
Local i     := 0
Local aDadosSM0 := FWLoadSM0()

DbSelectArea("SIX")
DbSeek(cTab)
Do While !Eof() .And. SIX->INDICE == cTab
	aInd:=STRTOKARR(AllTrim(CHAVE),'+')
	aaDD(aInd1,aInd)
   DbSkip()
EndDo

For i:=1 to Len(aInd1)
	nPos:=AScan(aInd1[i],cCampo)
	If nPos>0
		aaDD(aTrocaF3,{"aPesqVar["+STRZERO(I,2)+"]["+STRZERO(iif(Len(aDadosSM0)>1,nPos,nPos-1),2)+"]",cPad})
	EndIf
Next I

If cPad $ "SA2/SA1"
	Aadd(aTrocaF3,{"",cPad})	// Altera a consulta também nos detalhes da busca padrão da MBrowse (parte superior da tela, sem ser a busca do aRotina)
EndIf

RestArea(aArea)
Return aTrocaF3




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ImagemNF     ³ Autor ³ Marco Aurelio - Mano    ³ Data ³10/01/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Abre a imagem de uma NF ja emitida pelo visualizador do Windows  ³±±
±±³          ³para permitir a re-impressao da NF                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ImagemNF()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SAFT-PT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImagemNF()
Local cLocNF     := "\"+StrTran(GetNewPar("MV_LOCNF",""),"\","")+"\" 		  // Local das imagens
Local cRootPath  := GetSrvProfString("RootPath","") 						  // Caminho referente a raiz do Protheus
Local cCampo     := ""
Local cArq       := ""
Local cAliasTab  := ""
Local aArq       := {}
Local aItens	 := {}
Local aCampos    := {}
Local aArea      := GetArea()
Local nList		 := 1
Local nReg       := 0
Local nInd       := 0
Local oDlg
Local oList
Local aDesCopia	:= {STR0087,STR0088,STR0089,STR0090,STR0091,STR0092} 	//##'Original'##'Duplicado'##'Triplicado'##'Quadriplicado'##'Quintuplicado'##'Nao definido'
Local cDescAux  := ""
Local aItensAux  := {}
Local cNumCopia  := "0"
Local cTitCopia  := ""

//Identifica o Tipo de Tabela para buscar o registro da imagem
If Trim(Alias())$"SF1/SF2"
	If Trim(aCfgNF[4])=="SF1"
		cCampo:="F1_IMP"
		cAliasTab:="SF1"
	Else
		cCampo:="F2_FIMP"
		cAliasTab:="SF2"
	EndIf
	nReg:=(aCfgNF[4])->(RECNO())
	DbSelectArea(cAliasTab)
	DbGoTo(nReg)
Else
	nReg:=(Alias())->REGISTRO
	aCampos:= (Alias())->(dbStruct())
	If Len(aCampos)>0
		If Substr(aCampos[1][1],1,2)=="F1"
			cAliasTab:="SF1"
			cCampo:="F1_IMP"
		Else
			cCampo:="F2_FIMP"
			cAliasTab:="SF2"
		EndIf
		If (Alias())->TIPO == 1
			cAliasTab:=RetSqlName(cAliasTab)+"_CANC"
			If Select(cAliasTab)==0
				dbUseArea(.T.,'TOPCONN',cAliasTab,cAliasTab,.T.,.F.)
			EndIf
		EndIf
		dbSelectArea(cAliasTab)
		DbGoTo(nReg)
	EndIf
EndIf

If Right(cRootPath,1) == "\"
	cRootPath := Substr(cRootPath,1,Len(cRootPath)-1)
EndIf

If &cCampo<> "1"
   	Aviso(STR0033,STR0073,{"OK"})	// "Atenção"##"Esta Nota Fiscal ainda não foi emitida"
Else

	If "SF2"$Trim(cAliasTab)
		cArqNF := AllTrim((cAliasTab)->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA))
	Else
		cArqNF := AllTrim((cAliasTab)->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_FORMUL+F1_TIPODOC))
	EndIf

	aArq := Directory(cLocNF+cArqNF+"*.JPG")

	If Len(aArq)>1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta array das imagens para permitir ordenacao por tipo de copia ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd=1 to Len(aArq)

			cDescAux := Substr(aArq[nInd][1],Len(cArqNF)+1)
			cDescAux := Substr(cDescAux,1,Len(cDescAux)-4)

         If Val(Right(cDescAux,1))>0

            cNumCopia := StrZero(Val(Right(cDescAux,1)),2)
            cTitCopia := Substr(cDescAux,1,Len(cDescAux)-1)

			Else
			     cTitCopia := cDescAux
			     cNumCopia := "00"
			EndIf

          aaDD(aItensAux,{Upper(cTitCopia),Str(aScan(aDesCopia,Capital(cTitCopia)),1),cNumCopia,aArq[nInd][1]})

		Next

		aSort(aItensAux,,,{|x,y| x[2]+x[3] < y[2]+y[3]})

		For nInd=1 to Len(aItensAux)
			aaDD(aItens,"Cópia "+Upper(aItensAux[nInd][1])+Iif(Val(aItensAux[nInd][3])>0," - página("+aItensAux[nInd][3]+")",""))
		Next

		DEFINE MSDIALOG oDlg FROM 0,0 TO 240,253 PIXEL TITLE STR0076

			oList  :=tListBox():New(10,10,{|u|if(Pcount()>0,nList:=u,nList)},aItens,110,60,,oDlg,,,,.T.)
			oButton:=tButton():New(90,15,STR0077,oDlg,{|| VisualizarImg(cLocNf+aItensAux[nList][4])},40,15,,,,.T.)
			oButton:=tButton():New(90,75,STR0078,oDlg,{||oDlg:End()},40,15,,,,.T.)

		ACTIVATE MSDIALOG oDlg CENTERED

	Else
		If Len(aArq)>0
			VisualizarImg(cLocNf+aArq[1][1])
		Else
			Aviso(STR0033,STR0075,{"OK"})
		EndIf
	EndIf

EndIf

If Subs(Trim(cAliasTab),Len(Trim(cAliasTab))-3,4)=="CANC"
	(cAliasTab)->(dbCloseArea())
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VisualizarImg| Autor ³ Julio C.Guerato         ³ Data ³03/02/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Chama Shell para visualizar imagem do documento				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³VisualizarImg(cArq)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cRoot = Root Sistema 				                               ³±±
±±³			 ³cArq  = Arquivo a ser visualizado                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SAFT-PT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VisualizarImg(cArq)
Local cSrvTemp  := GetNewPar("MV_SRVTEMP","C:\IMGTEMP\")

If !ExistDir(cSrvTemp)
	MakeDir(cSrvTemp)
EndIf

If File(cArq)
	CpyS2T(cArq,cSrvTemp,.f.)

	ShellExecute("Open",cSrvTemp+substr(cArq,rat("\",cArq)+1,Len(cArq)),"","", 1)

Else
	Aviso(STR0033,STR0074,{"OK"})
EndIf
Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³AltImagemNF  ³ Autor ³ Marco Aurelio - Mano    ³ Data ³07/02/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Atualiza imagem Nota Fiscal com o texto passado como parametro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AltImagemNF(ExpC1,ExpC2,ExpN1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Nome do arquivo de Imagem a ser tratado                  ³±±
±±³          ³ExpC2 = Texto a ser impresso na imagem da NF                     ³±±
±±³          ³ExpN1 = Posicao de topo para impressao da imagem                 ³±±
±±³          ³ExpN2 = Posicao inicial esquerda para impressao da imagem        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SAFT-PT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AltImagemNF(cFile,cTextoNF,nTop,nLeft)
Local cLocNF    := "\"+StrTran(GetNewPar("MV_LOCNF",""),"\","")+"\"	// Local das imagens
Local cRootPath := GetSrvProfString("RootPath","") 					// Caminho referente a raiz do Protheus
Local aArq      := {}												// Array com atributos do arquivo de imagem
Local nInd      := 0												// Indexador de laco For/Next
Local oDrawer														// Objeto para composicao da imagem

DEFAULT nTop  := 220
DEFAULT nLeft := 550

If Right(cRootPath,1) == "\"
	cRootPath := Substr(cRootPath,1,Len(cRootPath)-1)
EndIf

aArq := Directory(cLocNF+cFile+"*.JPG")

If !Empty(aArq)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Laco estabelecido prevendo a possibilidade de mais do que uma imagem para a mesma nota ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd:=1 To Len(aArq)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Define um PANEL somente como referencia para composicao da imagem pelo objeto oDrawer ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    @ 00,00 MSPANEL oPanel SIZE 10,10 OF oMainWnd
		oPanel:Hide()

		cFile   := cRootPath+cLocNf+aArq[nInd][1]
		oDrawer := tDrawer():New(0,0,oPanel,900,550)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Abre imagem a ser tratada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDrawer:OpenImage(cFile)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza atributos da imagem ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDrawer:SetFontText(TFont():New("Arial",0,-30))
		oDrawer:SetColors(CLR_HGRAY,-1)
		oDrawer:AddText(nLeft,nTop,cTextoNF)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Salva imagem alterada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDrawer:SaveImage(cFile,"JPG" )
		Freeobj(oDrawer)

	Next

EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LcSetTAnu()  ºAutor  ³Vendas CRM       º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Set da Statis para gravar tipo de anulacao Rep Dom         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATXFIS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LcSetTAnu(nVariavel)
	nFatF3TpAn := nVariavel
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LcGetTAnu()  ºAutor  ³Vendas CRM       º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Get da Statis para gravar tipo de anulacao Rep Dom         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATXFIS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LcGetTAnu()
Return nFatF3TpAn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxNFOrig   ºAutor  ³Vendas/CRM         º Data ³  13/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela para escolha de item de Remito ou Nota de Origem       º±±
±±º          ³gerados a partir de pedidos de venda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: "P" - Pedido - "NF" - Notas Fiscais                  º±±
±±º          ³ExpC2: Alias do Cabeçalho SF1/SF2                           º±±
±±º          ³ExpC3: Tipo de Documento conforme LocxNF                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxNFOrig(cBusca,nAlias,cTipoDoc)

Local cQuery   := ""
Local aPedidos := {}
Local cCliFor		:= IIf(aCfgNF[nAlias]=="SF1",M->F1_FORNECE,M->F2_CLIENTE)
Local cLoja  		:= IIf(aCfgNF[nAlias]=="SF1",M->F1_LOJA,M->F2_LOJA)

#IFDEF TOP
	If Empty(cCliFor) .OR. Empty(cLoja)
		Aviso(STR0033,STR0066,{STR0041}) //"Preencha os dados do Cliente e Loja"###"OK"
		Return {}
	EndIf
	If cTipoDoc $ "51|53" // Remito - Não deixa devolver quantidade ja devolvida ou faturada.
		cQuery := "SELECT 'LBNO' OK,C9_PEDIDO DOC,C9_CLIENTE CLIENTE, C9_LOJA LOJA ,SUM(SD2.D2_QUANT - SD2.D2_QTDEDEV - SD2.D2_QTDEFAT) as QTD, SUM(D2_TOTAL) VALORBRUTO "
		cQuery += " FROM  "+RetSQLName("SC9")+" SC9 JOIN "+RetSQLName("SD2")+" SD2 ON SD2.D2_DOC=SC9.C9_REMITO AND SD2.D2_SERIE=SC9.C9_SERIREM "
		cQuery += " AND SD2.D2_PEDIDO=SC9.C9_PEDIDO AND SD2.D2_FILIAL=SC9.C9_FILIAL AND SD2.D2_COD=SC9.C9_PRODUTO AND (SD2.D2_QUANT - SD2.D2_QTDEDEV - SD2.D2_QTDEFAT) > 0 "
		cQuery += " WHERE C9_REMITO != '"+Space(TamSX3("C9_REMITO")[1])+"' AND C9_CLIENTE='"+cCliFor+"' AND C9_LOJA='"+cLoja+"' AND C9_FILIAL='"+XFilial("SC9")+"' "
		cQuery += " GROUP BY C9_PEDIDO,C9_CLIENTE,C9_LOJA "
	Else  //cTipoDoc $ "02|03|04|05" - Pedidos de Nota Fiscal
		  //"P" PEDIDO DE VENDA - "NF" Faturas de Saida (01 e 18)
		If cBusca == "P"
			cQuery := "SELECT 'LBNO' OK,C9_PEDIDO DOC,C9_CLIENTE CLIENTE, C9_LOJA LOJA,SUM(SD2.D2_QUANT - SD2.D2_QTDEDEV) as QTD, SUM(D2_TOTAL) VALORBRUTO "
			cQuery += " FROM  "+RetSQLName("SC9")+" SC9 JOIN "+RetSQLName("SD2")+" SD2 ON SD2.D2_DOC=SC9.C9_NFISCAL AND SD2.D2_SERIE=SC9.C9_SERIENF "
			cQuery += " AND SD2.D2_PEDIDO=SC9.C9_PEDIDO AND SD2.D2_FILIAL=SC9.C9_FILIAL AND SD2.D2_COD=SC9.C9_PRODUTO AND (SD2.D2_QUANT - SD2.D2_QTDEDEV) > 0 "
			cQuery += " WHERE C9_NFISCAL != '"+Space(TamSX3("C9_NFISCAL")[1])+"' AND C9_CLIENTE='"+cCliFor+"' AND C9_LOJA='"+cLoja+"' AND C9_FILIAL='"+XFilial("SC9")+"' "
			cQuery += " GROUP BY C9_PEDIDO,C9_CLIENTE,C9_LOJA "
		Else
			cQuery := "SELECT 'LBNO' OK,CONCAT(F2_DOC,F2_SERIE) DOC,F2_CLIENTE CLIENTE, F2_LOJA LOJA,SUM(SD2.D2_QUANT - SD2.D2_QTDEDEV) as QTD, SUM(D2_TOTAL) VALORBRUTO "
			cQuery += " FROM "+RetSQLName("SF2")+" SF2 JOIN "+RetSQLName("SD2")+" SD2 ON (SD2.D2_DOC=SF2.F2_DOC AND SD2.D2_SERIE=SF2.F2_SERIE) "
			cQuery += " AND SD2.D2_FILIAL=SF2.F2_FILIAL AND (SD2.D2_QUANT - SD2.D2_QTDEDEV) > 0 "
			cQuery += " WHERE F2_CLIENTE='"+cCliFor+"' AND F2_LOJA='"+cLoja+"' AND F2_FILIAL='"+XFilial("SF2")+"' AND F2_TIPODOC IN ('01','18')
			cQuery += " GROUP BY F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA	"
		EndIf
	EndIf
	cQuery := ChangeQuery(cQuery)
	aPedidos := LxNFBrow(cBusca,cQuery)
	If Len(aPedidos) > 0
		LxAddSDOri(cBusca,aPedidos,Iif(aCfgNF[nAlias]=="SF1","D1","D2"),cCliFor,cLoja,cTipoDoc)
	EndIf
#ELSE
	Aviso(STR0033,STR0067,{STR0041}) //"Essa funcionalidade está disponível apenas para TOPCONNECT",{"OK"}
#ENDIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxAddSDOri ºAutor  ³Vendas/CRM         º Data ³  13/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona no grid da Locxnf os itens dos pedidos da array    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: "P" - Pedidos, "NF - Vendas                          º±±
±±º          ³ExpA2: Array contendo os Codigos de Pedido                  º±±
±±º          ³ExpC3: Alias da tabela SD, SD1 ou SD2                       º±±
±±º          ³ExpC4: Cliente                                              º±±
±±º          ³ExpC5: Loja                                                 º±±
±±º          ³ExpC5: Loja                                                 º±±
±±º          ³ExpC6: Tipodoc                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LxNFOrig                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxAddSDOri(cBusca,aPedidos,cPfx,cCliFor,cLoja,cTipoDoc)

Local aArea    		:= GetArea()
Local aSF2			:= SF2->(GetArea())
Local aSD2			:= SD2->(GetArea())
Local aSD1			:= SD1->(GetArea())
Local nI
Local nX
Local nLenAcols
Local nUm			:= 0
Local nSegUm		:= 0
Local nCod			:= 0
Local nLocal		:= 0
Local nQuant		:= 0
Local nNfOri		:= 0
Local nSeriOri		:= 0
Local nItemOri		:= 0
Local nItem			:= 0
Local Tes			:= 0
Local nCf			:= 0
Local nLoteCtl		:= 0
Local nNumLote		:= 0
Local nDtValid		:= 0
Local nVunit		:= 0
Local nTotal		:= 0
Local nQTSegum		:= 0
Local nConta		:= 0
Local nCCusto		:= 0
Local nDesc			:= 0
Local nValDesc		:= 0
Local nProvEnt 		:= 0
Local nTaxaNf		:= 0
Local nQtdeDev
Local lLxDOrig		:= ExistBlock( "LXDORIG" )
Local cItem
Local nPrecio
Local nOrder
Local cSeek
Local lD2_PROVENT := .F.
Local cFilSD2	:= xFilial("SD2")
Local cFilSF2	:= xFilial("SF2")
Local cFilSB1	:= xFilial("SB1")
Local cFilSF4	:= xFilial("SF4")

For nI:=1 to Len(aHeader)
	Do Case
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_UM"
			nUm      := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_SEGUM"
			nSegUm   := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_COD"
			nCod     := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_LOCAL"
			nLocal   := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_QUANT"
			nQuant   := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_NFORI"
			nNfOri  := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_SERIORI"
			nSeriOri := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_ITEMORI"
			nItemOri := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_ITEM"
			nItem    := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_TES"
			nTes     := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_CF"
			nCf      := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_LOTEFOR"
			nLoteFor := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_LOTECTL"
			nLoteCtl := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_NUMLOTE"
			nNumLote := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_DTVALID"
			nDtValid := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+IIf(cPfx=="D1", "_VUNIT", "_PRCVEN")
			nVunit   := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_TOTAL"
			nTotal   := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_QTSEGUM"
			nQTSegum := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_CONTA"
			nConta := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_CC"
			nCCusto := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_VALDESC"
			nValDesc := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_DESC"
			nDesc := nI
		Case  Alltrim(aHeader[nI][2]) == cPfx+"_PROVENT"
			nProvEnt := nI
	Endcase
Next nI


DbSelectArea("SF2")
DbSelectArea("SD2")

ProcRegua(Len(aPedidos))
cItem    := aCols[Len(aCols),nItem]
lD2_PROVENT := SD2->(FieldPos("D2_PROVENT")) > 0

For nX := 1 To Len(aPedidos)
	DbSelectArea("SD2")
	If cBusca == "P"
		nOrder := 8
		cSeek  := cFilSD2+aPedidos[nX]
	Else
		nOrder := 3
		cSeek  := cFilSD2+aPedidos[nX]+cCliFor+cLoja
	EndIf
	DbSetOrder(nOrder)
	If !MsSeek(cSeek)
		Aviso(STR0033,STR0068+aPedidos[nX],{STR0041})//"Atenção","Pedido não Encontrado: "+aPedidos[nX],{"OK"}
	Else
		IncProc(STR0069 + "(" + SD2->D2_DOC + " " + SD2->D2_SERIE + ")")

		While Iif(cBusca == "P",;
			  SD2->D2_FILIAL == cFilSD2 .AND. SD2->D2_PEDIDO == aPedidos[nX],;
			  cFilSD2+aPedidos[nX]+cCliFor+cLoja == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)

			DbSelectArea("SF2")
			DbSetOrder(1)
			MSSeek(cFilSF2+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)

			If SD2->D2_QUANT > (SD2->D2_QTDEDEV + IIf(cTipoDoc$"51|53",SD2->D2_QTDEFAT,0))
		       	If Ascan(aCols,{|x| x[nNFORI] == SD2->D2_DOC .AND. x[nItemOri] == SD2->D2_ITEM .AND. !x[Len(x)]}) == 0
					nLenAcols := Len(aCols)
					If !Empty(aCols[nLenAcols,nCod])
						AAdd(aCols,Array(Len(aHeader)+1))
						nLenAcols := Len(aCols)
						cItem := Soma1(cItem)
					Endif
				 	aCols[nLenAcols][Len(aHeader)+1]:=.F.
					SB1->(MsSeek(cFilSB1+SD2->D2_COD))
					If (nUm      >  0  ,  aCOLS[nLenAcols][nUm     ] := SD2->D2_UM	,)
					If (nSegUm   >  0  ,  aCOLS[nLenAcols][nSegUm  ] := SB1->B1_SEGUM,)
					If (nCod     >  0  ,  aCOLS[nLenAcols][nCod    ] := SD2->D2_COD,)
					If (nLocal   >  0  ,  aCOLS[nLenAcols][nLocal  ] := SD2->D2_LOCAL,)
					If (nNfOri   >  0  ,  aCOLS[nLenAcols][nNfOri  ] := SD2->D2_DOC,)
					If (nSeriOri >  0  ,  aCOLS[nLenAcols][nSeriOri] := SD2->D2_SERIE,)
					If (nItemOri >  0  ,  aCOLS[nLenAcols][nItemOri] := SD2->D2_ITEM,)
					If (nItem    >  0  ,  aCOLS[nLenAcols][nItem   ] := cItem,)
					If (nLoteCtl >  0  ,  aCOLS[nLenAcols][nLoteCtl] := SD2->D2_LOTECTL,)
					If (nNumLote >  0  ,  aCOLS[nLenAcols][nNumLote] := SD2->D2_NUMLOTE,)
					If (nDtValid >  0  ,  aCOLS[nLenAcols][nDtValid] := SD2->D2_DTVALID,)
					If (nQtSegUm >  0  ,  aCOLS[nLenAcols][nQtSegUm] := SD2->D2_QTSEGUM,)
					nQtdeDev := SD2->D2_QUANT - SD2->D2_QTDEDEV - IIf(cTipoDoc$"51|53",SD2->D2_QTDEFAT,0)
					If nQuant > 0
						aCols[nLenAcols,nQuant] := nQtdeDev
					Endif
					If nQtSegUm > 0
						aCols[nLenAcols,nQtSegUm] := ConvUm(SD2->D2_COD,nQtdeDev,0,2)
					Endif
					If nTES <> 0
						SF4->(DbSetOrder(1))
						If SF4->(MsSeek(cFilSF4+SD2->D2_TES)) .AND. !Empty(SF4->F4_TESDV)
							aCols[nLenAcols][nTES] := SF4->F4_TESDV
						Endif
					EndIf
					nTaxaNF := MaFisRet(,'NF_TXMOEDA')
					nTaxaNF := Iif(nTaxaNF == 0,Recmoeda(dDatabase,If(cPfx=="D1",M->F1_MOEDA,M->F2_MOEDA)),nTaxaNF)
					If SD2->D2_DESC > 0 .OR. SD2->D2_DESCON > 0
						If SD2->D2_PRUNIT <> SD2->D2_PRCVEN .And. SD2->D2_PRUNIT > 0
							nPrecio := xMoeda(SD2->D2_PRUNIT,SF2->F2_MOEDA,MAFISRET(,'NF_MOEDA'),,,,nTaxaNF)
						Else
						    nPrecio := xMoeda(SD2->D2_PRCVEN,SF2->F2_MOEDA,MAFISRET(,'NF_MOEDA'),,,,nTaxaNF)
		  				    nPrecio += ((xMoeda(SD2->D2_DESCON,SF2->F2_MOEDA,MAFISRET(,'NF_MOEDA'),,,,nTaxaNF))/nQtdeDev)
		  				EndIf
					Else
						nPrecio := xMoeda(SD2->D2_PRCVEN,SF2->F2_MOEDA,MAFISRET(,'NF_MOEDA'),,,,nTaxaNF)
					Endif
					If nVUnit   >  0
						aCols[nLenAcols,nVUnit] := nPrecio
					EndIf
					If nTotal > 0
						aCols[nLenAcols][nTotal] := (nPrecio * nQtdeDev)
					Endif
					If nDesc > 0
						aCols[nLenAcols][nDesc] := SD2->D2_DESC
					Endif
					If nValDesc > 0
						aCols[nLenAcols][nValDesc] := xMoeda(SD2->D2_DESCON,SF2->F2_MOEDA,MAFISRET(,'NF_MOEDA'),,,,nTaxaNF)
					Endif
					If cPaisLoc == "ARG" .And. nProvEnt > 0 .And. lD2_PROVENT
						aCols[nLenAcols,nProvEnt] := SD2->D2_PROVENT
					Endif
					AEval(aHeader,{|x,y| If(aCols[nLenAcols][y]==NIL,aCols[nLenAcols][y]:=CriaVar(x[2]),) })
					MaColsToFis(aHeader,aCols,nLenAcols,"MT100",.T.)


					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Dispara o ponto para cada item da NF        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lLxDOrig
						ExecBlock( "LXDORIG", .F., .F. )
					EndIf

				EndIf
			Endif
			SD2->(DbSkip())
		End
	EndIf
Next nX

AtuLoadQt()
RestArea(aSD2)
RestArea(aSD1)
RestArea(aSF2)
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxNFBrow   ºAutor  ³Vendas/CRM         º Data ³  13/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³View para Dialog de Marcação dos Pedidos                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: "P" - Pedido, "NF" - Notas Fiscais de Venda          º±±
±±º          ³ExpC2: Query utilizada para popular browse                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LxNFOrig                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxNFBrow(cBusca,cQuery)

Local aPedidos	:= {}
Local aSize		:= MsAdvSize( .F. )
Local aPosObj	:= {}
Local aObjects	:= {}
Local cAliasTRB	:= GetNextAlias()
Local nOpcA		:= 0
Local oDlgPd
Local oBrowsePd


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as coordenadas da interface                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize[1] /= 1.5
aSize[2] /= 1.5
aSize[3] /= 1.5
aSize[4] /= 1.3
aSize[5] /= 1.5
aSize[6] /= 1.3
aSize[7] /= 1.5

AAdd( aObjects, { 100, 020,.T.,.F.,.T.} )
AAdd( aObjects, { 100, 060,.T.,.T.} )
AAdd( aObjects, { 100, 020,.T.,.F.} )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

DEFINE MSDIALOG oDlgPd TITLE Iif(cBusca=="P",STR0021,STR0028) FROM aSize[7],000 TO aSize[6],aSize[5] OF oMainWnd PIXEL	//"Pedido","Nota Fiscal"

	DEFINE FWFORMBROWSE oBrowsePd DATA QUERY ALIAS cAliasTRB QUERY cQuery OF oDlgPd
		oBrowsePd:SetCacheView(.F.)

		ADD MARKCOLUMN oColumn DATA { || OK } DOUBLECLICK { |oBrowsePd| LxNFBrMark(oBrowsePd,@aPedidos) } OF oBrowsePd

		ADD BUTTON oButton TITLE STR0041 ACTION { || nOpcA := 1 , oDlgPd:End() } OF oBrowsePd	// "OK"

		ADD COLUMN oColumn DATA { || LOJA   	} TITLE STR0057							SIZE 10 OF oBrowsePd //"Cliente"
		ADD COLUMN oColumn DATA { || CLIENTE	} TITLE RetTitle("A1_LOJA")				SIZE 4  OF oBrowsePd //"Loja"
		ADD COLUMN oColumn DATA { || DOC		} TITLE (cBusca=="P",STR0021,STR0028)	SIZE 10 OF oBrowsePd //"Pedido","Nota Fiscal"
		oColumn:SetTitle(Iif(cBusca=="P",STR0021,STR0028))
		ADD COLUMN oColumn DATA { || QTD        } TITLE RetTitle("D2_QUANT")	PICTURE "@E 999,999,999.99"	SIZE 20 OF oBrowsePd //Quantidade
		ADD COLUMN oColumn DATA { || VALORBRUTO } TITLE RetTitle("F2_VALBRUT")	PICTURE "@E 999,999,999.99"	SIZE 20 OF oBrowsePd

	ACTIVATE FWFORMBROWSE oBrowsePd

oDlgPd:Activate(NIL,NIL,NIL,.T.,NIL, NIL,{|| Iif((cAliasTRB)->(Eof() .AND. Aviso(STR0033,STR0071,{STR0041})==1),oDlgPd:End(),NIL)}) //"Atenção","Não há informações de documentos de saída conforme pesquisa para este cliente.",{"OK"}


Return Iif(nOpca == 1,aPedidos,{})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxNFBrMark ºAutor  ³Vendas/CRM         º Data ³  13/10/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marcacao de Pedidos da LxPedBrow                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1: Objeto do Browse                                     º±±
±±º          ³ExpA2: Array dos pedidos passada por referencia p/ atualizarº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LxNFBrow                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxNFBrMark(oBrowsePd,aPedidos)

Local nPos

If &(oBrowsePd:Alias()+"->OK") == 'LBOK'
	nPos := aScan(aPedidos, &(oBrowsePd:Alias()+"->DOC"))
	aDel(aPedidos, nPos)
	aSize(aPedidos, Len(aPedidos)-1)
	&(oBrowsePd:Alias()+"->OK") := 'LBNO'
Else
	&(oBrowsePd:Alias()+"->OK") := 'LBOK'
	aAdd(aPedidos,&(oBrowsePd:Alias()+"->DOC"))
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ChiFillCorºAutor Gabriela Kamimoto     º Data ³  23/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cSerie:  Série do Documento (F1_SERIE,F2_SERIE)            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Gatilhar o preenchimento do campo F1_NUMCOR/F2_NUMCOR de     ±±
±±º          ³acordo com a utilização da numeração de correlativo definida ±±
±±º          ³no cadastro da série. (TRATAMENTO PARA NF, NDP, NCP - CHILE) ±±
±±º          ³cNumCor: Número Correlativo                                 ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF2                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChiFillCor(cSerie)
Local aArea    := GetArea()
Local cNumCor  := Criavar('FY_NUMCOR',.F.)
Local SAliasHead := 4
Local dDtDigit := ""
Local lHonora  := .F.

Default cSerie := CriaVar("FY_SERIE",.F.)

If SF1->(FieldPos('F1_RECHON')) > 0 .And. aCfgNF[SAliasHead] == "SF1" .And. SubStr(M->F1_ESPECIE,3,1) <> "I" //NF e NDP
	If Type("M->F1_RECHON") <> "U"
		If M->F1_RECHON <> "1"
			lHonora := .F.
		Else
			lHonora := .T.
		Endif
	Endif
EndIf

DbSelectArea('SDV')
DbSetOrder(1)
If DbSeek(xFilial('SDV')+cSerie)
	If SDV->DV_GERACOR == "1" .And. !lHonora //Usa Correlativo
		dDtDigit := If(aCfgNF[SAliasHead] == "SF1",M->F1_DTDIGIT,If(SF2->(FieldPos('F2_DTDIGIT'))>0,M->F2_DTDIGIT,M->F2_EMISSAO))
		cNumCor := CORR_PROX(dDtDigit)
	EndIf
EndIf

RestArea(aArea)
Return cNumCor
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³LxExibeSer   ³ Autor ³ Marco Aurelio - Mano    ³ Data ³07/10/11  ³±±
±±³			 ³			   ³ 	   ³ Julio Cesar Guerato	 ³ 		³		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Limpa o campo F1_SERIE2 ou F2_SERIE2 apos gatilhar o campo       ³±±
±±³          ³F1_SERIE ou F2_SERIE quando o conteudo informado for menor que   ³±±
±±³          ³o tamanho total do campo 										   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LxExibeSer()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT /SIGACOM - Chamada a partir do X7_REGRA do gatilho       ³±±
±±³          ³referente ao campo F1_SERIE2 ou F2_SERIE2.            		   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxExibeSer()
Local cCampo := iif(aCfgNf[4]=="SF1","F1_SERIE","F2_SERIE")  //SAliasHead
Local cRet   := Space(Len(M->&cCampo))				   	 	  // Conteudo de retorno

cCampo:=cCampo+"2"  //Serie2

If Len(AllTrim(M->&cCampo)) < TamSX3(cCampo)[1]
	cRet := M->&cCampo
	M->&cCampo := Space(Len(M->&cCampo))
Else
	Aviso(STR0033,STR0065,{"OK"})
EndIf

Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldNumCor ºAutor  ³Gabriela Kamimoto   º Data ³  31/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a factura (NF, NCP e NDP) utiliza Número       º±±
±±º          ³  Correlativo e valida o campo F1_SERIE e F2_SERIE.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldNumCor(cSerie)
Local aArea 	 := GetArea()
Local lVer116 	 := (VAL(GetVersao(.F.)) == 11 .And. GetRpoRelease() >= "R6" .Or. VAL(GetVersao(.F.)) > 11)
Local SAliasHead := 4
Local lRet  	 := .T.

Default cSerie 	 := CriaVar("FY_SERIE",.F.)

If lVer116
	If (aCfgNF[SAliasHead] == "SF1" .And. SubStr(M->F1_ESPECIE,3,1) <> "I") .Or. (aCfgNF[SAliasHead] == "SF2" .And. SubStr(M->F2_ESPECIE,3,1) <> "I")
		lRet := ExistCpo("SDV")
	EndIf
EndIf

RestArea(aArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A103DelTX    ³ Autor ³   Julio Saraiva         ³ Data ³11/07/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Apaga titulos do tipo TX (Peru)								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A103DelTX(aRecSE2)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aRecSE2 = Array com a posicao dos registros                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOCXNF                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A103DelTX(aRecSE2)

Local aArea     := GetArea()
Local nX        := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estorno dos titulos a pagar                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aRecSE2 := {}
For nX := 1 To Len(aRecSE2)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos financeiros                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	MsGoto(aRecSE2[nX])
	If SE2->E2_TIPO <> "TX"
		SE2->( DbSkip() )
		Loop
	Endif
	If (Existblock("M103DSE2"))
		ExecBlock("M103DSE2",.F.,.F.)
	EndIf
	RecLock('SE2',.F.)
	SE2->( dbDelete() )
	FaAvalSE2(2,"MatA100")
	FaAvalSE2(3,"MatA100")
Next nX
RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxLOkMex   ºAutor  ³Vendas/CRM         º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacoes LinhaOK para o Mexico itens do LocxNF            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Alias do Item SD2/SD1                                º±±
±±º          ³ExpA2: AHeader do grid de itens                             º±±
±±º          ³ExpA3: Acols do grid de itens                               º±±
±±º          ³ExpC4: Tipo de Documento a gerar - F2/F1_TIPO               º±±
±±º          ³ExpN5: Linha do grid de itens                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL : Falso quando houver critica na validação.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF - MEXICO                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxLOkMex(cAliasI,aCposIOri,aDadosIOri,cTipDoc,nLinha)

Local cTes 		:= ""
Local lRet 		:= .T.
Local nPos 		:= 0
Local nX   		:= 0
Local aArea 		:= GetArea()
Local aAreaSF4 	:= SF4->(GetArea())
Local nAdt 		:= Ascan(aCposIOri,{|cCam| Trim(cCam) == PrefixoCpo(cAliasI)+'_VALADI'})
Local nTot 		:= Ascan(aCposIOri,{|cCam| Trim(cCam) == PrefixoCpo(cAliasI)+'_TOTAL'})
Local cFilSF4		:= xFilial("SF4")

If cAliasI $ "|SD2|SD1|"
	If cTipDoc == "A"
		nPos = Ascan(aCposIOri,{|cCam| Trim(cCam) == PrefixoCpo(cAliasI)+'_TES'})
		If nPos > 0
			For nX := 1 To Len(aDadosIOri)
				If !aDadosIOri[nX][Len(aDadosIOri[nX])]
					If cTes == ""
						cTes := aDadosIOri[nX][nPos]
						//Verificar se a tes gera duplicata e nao movimenta estoque
						DbSelectArea("SF4")
						DbSetOrder(1)
						If MsSeek(cFilSF4+cTes) .AND. (SF4->F4_ESTOQUE == "S" .OR. SF4->F4_DUPLIC == "N")
							if cAliasI == "SD1"
								Aviso(STR0033,STR0173,{STR0041}) //Atenção#"En la operacion de anticipo el TES utilizado debe afectar financiero y no movilizar stock."#OK
							else
								Aviso(STR0033,STR0100,{STR0041}) //Atenção#"Na operação de adiantamento o TES utilizado deve gerar duplicata e não movimentar estoque."#OK
							endif
							lRet := .F.
							Exit
						EndIf
					ElseIf aDadosIOri[nX][nPos] <> cTes
						if cAliasI == "SD1"
							Aviso(STR0033,STR0174,{STR0041}) //Atenção#"En la operacion de anticipo los items de la Nota de Entrada deben poseer el mismo TES."#OK
						else
							Aviso(STR0033,STR0101,{STR0041}) //Atenção#"Na operação de adiantamento os itens da Nota de Saída devem possuir o mesmo TES."#OK
						endif
						lRet := .F.
						Exit
					EndIf
				EndIf
			Next nX
		EndIf
	EndIf
	If cTipDoc == "N" .AND. nAdt > 0 .AND. !aDadosIOri[nLinha][Len(aDadosIOri[nLinha])] .AND. aDadosIOri[nLinha][nAdt] > aDadosIOri[nLinha][nTot]
		Aviso(STR0033,STR0102,{STR0041}) //Atenção#"O Valor de adiantamento relacionado não deve ser superior ao valor do item."#OK
		lRet := .F.
	EndIf
EndIf

If Type("bListRefresh") != "U" .AND. Type("bDoRefresh") != "U"
	Eval(bDoRefresh)
	Eval(bListRefresh)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxTudOkMex   ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacoes Gravacao para o Mexico do LocxNF                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Tipo de Documento a gerar - F2/F1_TIPO               º±±
±±º          ³ExpC2: Alias do grid de itens                               º±±
±±º          ³ExpA2: AHeader do grid de itens                             º±±
±±º          ³ExpA3: Acols do grid de itens                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL : Falso quando houver critica na validação.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF - MEXICO                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxTudOkMex(cTipoDoc,cAliasI,aCpItens,aCItens)

Local aArea		:= GetArea()
Local aAreaSED	:= SED->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local lRet			:= .T.
Local cMsg			:= ""
Local nX			:= 0
Local nSoma		:= 0
Local nPosItem   	:= aScan(aCpItens,{|x| AllTrim(x)==PrefixoCpo(cAliasI)+"_ITEM" })
Local aRecnoAux	:= {}

//Valida cond de pagto e natureza de oper. conforme tipo de nota
//"A" - Adiantamento "N" - Normal
// ED_OPERADT = 1 - Operacao de Adiantamento
// E4_CTRADT = 1 - Compensa Adiantamentos
If Trim(cNatureza) <> ""
	DbSelectArea("SED")
	DbSetOrder(1)
	MsSeek(XFilial("SED")+cNatureza)
	If cTipoDoc == "A" .AND. SED->(FieldPos("ED_OPERADT")) > 0 .AND. SED->ED_OPERADT <> "1"
		cMsg += STR0103+CRLF //"Na Nota Fiscal de Adiantamento é necessário escolher uma Natureza que seja Operação de Adiantamento."
	ElseIf cTipoDoc <> "A" .AND. SED->(FieldPos("ED_OPERADT")) > 0 .AND. SED->ED_OPERADT == "1"
		cMsg += STR0104+CRLF //"Escolher uma Natureza que seja Operação de Adiantamento somente é permitido para Nota Fiscal de Adiantamento."
	EndIf
ElseIf cTipoDoc == "A"
	cMsg += STR0105+CRLF //"Na Nota Fiscal de Adiantamento é necessário escolher uma Natureza que seja Operação de Adiantamento."
EndIf

If Trim(cCondicao) <> ""
	DbSelectArea("SE4")
	DbSetOrder(1)
	MsSeek(XFilial("SE4")+cCondicao)
	If cTipoDoc == "A" .AND. SE4->(FieldPos("E4_CTRADT")) > 0 .AND. SE4->E4_CTRADT == "1"
		cMsg += STR0106+CRLF //"Na Nota Fiscal de Adiantamento não é possível utilizar uma condição de pagamento que compense adiantamentos."
	ElseIf cTipoDoc == "N" .AND. SE4->(FieldPos("E4_CTRADT")) > 0 .AND. SE4->E4_CTRADT == "1" .AND. Len(aRecnoSE1) == 0
		cMsg += STR0107+CRLF //"Quando for utilizada condição de pagamento de compensação de adiantamentos devem ser vinculados adiantamentos aos itens através do botão ações relacionadas."
	ElseIf cTipoDoc == "N" .AND. SE4->(FieldPos("E4_CTRADT")) > 0 .AND. SE4->E4_CTRADT <> "1" .AND. Len(aRecnoSE1) > 0
		cMsg += STR0108+CRLF //"Quando forem vinculados adiantamentos é necessário utilizar uma condição de pagamento que compense adiantamentos."
	EndIf
EndIf

If cMsg <> ""
	lRet := .F.
	Aviso(STR0033,cMsg,{STR0041}) //Atenção#OK
EndIf

aRecnoAux := aRecnoSE1

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxVldItAnt   ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida/Calcula o Valor dos Adiantamento Relacionados ao Itemº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF - Valid de D2_VALADI - MEXICO                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxVldItAnt()
Local nSoma	:= 0
Local nX		:= 0

//Apenas tipo Normal na compensação pode ter adiantamentos
If aCfgNF[10] <> "N" // aCfgNF[ScTipoDoc]
	M->D2_VALADI := 0
ElseIf Type("N") == "N"
	For nX := 1 To Len(aRecnoSE1)
		If Len(aRecnoSE1[nX]) > 3 .AND. aRecnoSE1[nX][4] == N
			nSoma += aRecnoSE1[nX][3]
		EndIf
	Next nX
	M->D2_VALADI := nSoma
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxAdianMex   ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada para Tela de Vinculo de Adiantamentos ao Item       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Numero do Documento F1/F2_DOC                        º±±
±±º          ³ExpC2: Condicao de Pagamento                                º±±
±±º          ³ExpN2: Valor Limite para Relacionar Adiantamentos           º±±
±±º          ³ExpA3: Adiantamentos Ja Relacionados                        º±±
±±º          ³ExpL4: Indica se Carrega o Total automaticamente            º±±
±±º          ³ExpC5: Cliente                                              º±±
±±º          ³ExpC6: Loja                                                 º±±
±±º          ³ExpC7: Natureza de operacao                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF - MEXICO                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxAdianMex(cNum, cCondPagto, nTotal, aRecnoSE1, lCarregaTotal, cCodCli, cCodLoja, cNatureza)
Local nX		:= 0
Local nSoma	:= 0
Local nPos		:= 0

If Type("N")=="N" .AND. N > 0 .AND. MaFisFound("IT",N) .AND. !Empty(MafisRet(N,"IT_TES")) .AND. ( MafisRet(N,"IT_TOTAL") > 0 .OR. MafisRet(N,"IT_ADIANT") > 0)

	If Len(aRecnoSE1) == 0
		Alert(STR0109) //"Atenção! Após Vincular adiantamentos não será possível alterar o Cliente/Loja ou a Moeda/Taxa."
	EndIf

	//Rotina de Vinculo de Adiantamentos
	A410Adiant(cNum, cCondPagto, MafisRet(N,"IT_VALMERC"), @aRecnoSE1, lCarregaTotal, cCodCli, cCodLoja, NIL,NIL,NIL,NIL,cNatureza,MafisRet(N,"IT_TES"),N)

	//Apos o Relacionamento dos adiantamentos é necessário atualizar a matxfis e carregar o total relacionado no campo correspondente do grid de itens
	For nX := 1 To Len(aRecnoSE1)
		If Len(aRecnoSE1[nX]) > 3 .AND. aRecnoSE1[nX][4] == N
			nSoma += aRecnoSE1[nX][3]
		EndIf
	Next nX
	nPos := Ascan(aHeader,{|x| Trim(x[2]) $ "|D1_VALADI|D2_VALADI|"})
	If nPos > 0
		if FunName() == "MATA101N"
			M->D1_VALADI := nSoma
			MafisRef("IT_ADIANT","MT100",nSoma)
			aCols[N][nPos] := nSoma
			ModxAtuObj()
		else
			M->D2_VALADI := nSoma
			MafisRef("IT_ADIANT","MT100",nSoma)
			aCols[N][nPos] := nSoma
			ModxAtuObj()
		endif
	EndIf

Else
	Aviso(STR0033,STR0110,{STR0041}) //Atenção#"Para vincular adiantamentos é necessário primeiro posicionar em um dos itens da Nota Fiscal e preencher o TES e os Valores."#OK
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxD2Imp      ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta Filtro em SD2 para trazer todos os itens que possuam  º±±
±±º          ³ as mesmas aliquotas de impostos de um TES                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: TES utilizada                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpC : String com o Filtro                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINXAPI - MEXICO                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxD2Imp(cTes)
Local cRet			:= ""
Local aTesInfo	:= TesImpInf(cTes)
Local nVal			:= 0
Local nPos			:= 0
Local cQry			:= "SELECT DISTINCT FB_CPOLVRO as CAMPO FROM "+RetSqlName("SFB")
Local nValtmp       := 0

cQry := ChangeQuery(cQry)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRBSFB",.T.,.T.)
While TRBSFB->(!Eof())
	//Procura o campo do imposto nas informações da Tes
	If (nPos := AscanX(aTesInfo,{|x| Substr(x[2],-1)==TRBSFB->CAMPO})) > 0
		nVal := aTesInfo[nPos][9] // Aliquota
	Else
		nVal := 0 //Se nao encontrar aliquota, zera
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Execblock LXD2FILT después de obtener cada Aliquota          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "MEX"    //Solo para México
		If ExistBlock('LXD2FILT')
			nValtmp := ExecBlock('LXD2FILT', .F., .F., {nVal,TRBSFB->CAMPO})
			If  ValType(nValtmp) == "N"
				nVal := nValtmp
			EndIf
		EndIf
	Endif
	if FunName() == "MATA101N"
		cRet += " AND D1_ALQIMP"+TRBSFB->CAMPO+"='"+CValToChar(nVal)+"'"
	else
		cRet += " AND D2_ALQIMP"+TRBSFB->CAMPO+"='"+CValToChar(nVal)+"'"
	Endif
	TRBSFB->(DbSkip())
End
TRBSFB->(dbCloseArea())
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxTesAdi     ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impede a troca de TES após vincular adiantamentos           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL : Falso quando houver adiantamentos relacionados       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LocxNF - D2_TES - MEXICO                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxTesAdi()
Local lRet := .T.

If MafisRet(N,'IT_ADIANT') > 0
	If 1 == Aviso(STR0033,STR0111,{STR0005,STR0006}) //Atenção#"Após vincular adiantamentos se o TES for alterado é necessário remover os adiantamentos. Deseja remover os adiantamentos e alterar o TES ?"#SIM#NAO
		LxDelAdt(N)
	Else
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxDelAdt     ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Remove adiantamentos do Item quando apagado ou Tes alterada º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1: Linha do Acols do Grid de Itens                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LocXNF - NfLinOk / LocXNF2 - LxTesAdi  - MEXICO            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxDelAdt(nItem)
Local nPos		:= Ascan(aHeader,{|x| Trim(x[2]) $ "|D1_VALADI|D2_VALADI|"})
Local nX		:= 0
Local aNewSE1	:= {}
Local lRet		:= .T.
Local nOld		:= NIL
Default nItem := 0

If nItem == 0
	For nX := 1 To Len(aCols)
		LxDelAdt(nX)
	Next nX
Else

	For nX := 1 To Len(aRecnoSE1)
		If Len(aRecnoSE1[nX]) > 3 .AND. aRecnoSE1[nX][4] != nItem
			AAdd(aNewSE1,aRecnoSE1[nX])
		EndIf
	Next nX

	aRecnoSE1 := aNewSE1

	If nPos > 0
		aCols[nItem][nPos] := 0
		If Type("N") != "U"
			nOld := N
		EndIf
		N := nItem
		MafisRef('IT_ADIANT',"MT100",0)
		If nOld != NIL
			N := nOld
		EndIf
	EndIf

	If Type("bListRefresh") != "U" .AND. Type("bDoRefresh") != "U"
		Eval(bDoRefresh) //Atualiza o folder financeiro.
		Eval(bListRefresh)
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxBaixaAdt   ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Baixa valores do titulo de adiantamento e grava vinculo da  º±±
±±           ³transacao em FR3 para possibilitar estorno                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA1: Array com os titulos RA relacionados                 º±±
±±           ³ExpA2: Caixa do Financeiro, mesmo de GravaFina - LocXNF     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LocXNF - Gravafina - MEXICO                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxBaixaAdt(aRegSE1,aCaixaFin)
Local lCompra := (FunName() == "MATA101N")
Local cHist		:= ""
Local cFunOrig	:= IIf(Type("cFunName")=="C",cFunName,Upper(FunName()))  //Funcao Origem
Local aBaixa		:= {}
Local nRecSE		:= 0
Local nRec			:= 1
Local aArea		:= GetArea()
Local nPos			:= 0
Local nPosItem	:= aScan(aHeader,{|x| AllTrim(x[2])$ "|D1_ITEM|D2_ITEM|"})
local cModalid := IIF( !empty(MaFisRet(,"NF_NATUREZA")) , MaFisRet(,"NF_NATUREZA") , cNatureza)

if lCompra
	cHist	:= "ADT: "+M->F1_DOC+" "+M->F1_SERIE+" "
	DbSelectArea("SE2")
else
	cHist	:= "ADT: "+M->F2_DOC+" "+M->F2_SERIE+" "
	DbSelectArea("SE1")
endif
nRecSE:=Recno()

For nRec:=1 To Len(aRegSE1)
	DbGoto(aRegSE1[nRec][2])
	If Len(aRegSE1[nRec]) > 3
		cHist += cValtochar(aRegSE1[nRec][4])
	EndIf
	aBaixa := {}
	if lCompra
		AADD( aBaixa, { "E2_PREFIXO" 	, E2_PREFIXO       , Nil } )	// 01
		AADD( aBaixa, { "E2_NUM"     	, E2_NUM           , Nil } )	// 02
		AADD( aBaixa, { "E2_PARCELA" 	, E2_PARCELA       , Nil } )	// 03
		AADD( aBaixa, { "E2_TIPO"    	, E2_TIPO          , Nil } )	// 04
		AADD( aBaixa, { "E2_FORNECE"	, E2_FORNECE       , Nil } )	// 05
		AADD( aBaixa, { "E2_LOJA"    	, E2_LOJA          , Nil } )	// 06
		AADD( aBaixa, { "E2_MOEDA"    	, E2_MOEDA         , Nil }	)	// 05
		AADD( aBaixa, { "E2_TXMOEDA"	, E2_TXMOEDA       , Nil } )	// 06
		AADD( aBaixa, { "E2_ORIGEM"		, cFunOrig         , Nil } )	// 07
		AADD( aBaixa, { "E2_NATUREZ"	, cModalid         , Nil } )	// 07
		AADD( aBaixa, { "AUTMOTBX"  	, "NOR"            , Nil } )	// 08
		AADD( aBaixa, { "AUTBANCO"  	, aCaixaFin[1]     , Nil } )	// 09
		AADD( aBaixa, { "AUTAGENCIA"  	, aCaixaFin[2]     , Nil } )	// 10
		AADD( aBaixa, { "AUTCONTA"  	, aCaixaFin[3]     , Nil } )	// 11
		AADD( aBaixa, { "AUTDTBAIXA"	, dDataBase        , Nil } )	// 12
		AADD( aBaixa, { "AUTHIST"   	, cHist            , Nil } )	// 13
		AADD( aBaixa, { "AUTDESCONT" 	, 0                , Nil } )	// 14
		AADD( aBaixa, { "AUTMULTA"	 	, 0                , Nil } )	// 15
		AADD( aBaixa, { "AUTJUROS" 		, 0                , Nil } )	// 16
		AADD( aBaixa, { "AUTOUTGAS" 	, 0                , Nil } )	// 17
		AADD( aBaixa, { "AUTVLRPG"  	, aRegSE1[nRec][3] , Nil } )	// 18 //VALOR A PAGAR
		AADD( aBaixa, { "AUTVLRME"  	, aRegSE1[nRec][3] , Nil } )	// 19 //VALOR MERCANCIA
		MSExecAuto({|x,y| Fina080(x,y)},aBaixa,3)
	else
		AADD(aBaixa,{"E1_PREFIXO" 	,E1_PREFIXO		, Nil})	// 01
		AADD(aBaixa,{"E1_NUM"     	,E1_NUM			, Nil})	// 02
		AADD(aBaixa,{"E1_PARCELA" 	,E1_PARCELA		, Nil})	// 03
		AADD(aBaixa,{"E1_TIPO"    	,E1_TIPO			, Nil})	// 04
		AADD(aBaixa,{"E1_MOEDA"    	,E1_MOEDA			, Nil})	// 05
		AADD(aBaixa,{"E1_TXMOEDA"	,E1_TXMOEDA		, Nil})	// 06
		AADD(aBaixa,{"E1_ORIGEM"		,cFunOrig			, Nil})	// 07
		AADD(aBaixa,{"AUTVALREC"		,aRegSE1[nRec][3]	, Nil})	// 06
		AADD(aBaixa,{"AUTMOTBX"  	,"NOR"				, Nil})	// 07
		AADD(aBaixa,{"AUTDTBAIXA"	,dDataBase			, Nil})	// 08
		AADD(aBaixa,{"AUTDTCREDITO"	,dDataBase			, Nil})	// 09
		AADD(aBaixa,{"AUTHIST"   	,cHist				, Nil})	// 10
		AADD(aBaixa,{"AUTBANCO"  	,aCaixaFin[1]		, Nil})	// 11
		AADD(aBaixa,{"AUTAGENCIA"  	,aCaixaFin[2]		, Nil})	// 12
		AADD(aBaixa,{"AUTCONTA"  	,aCaixaFin[3]		, Nil})	// 13
		MSExecAuto({|x,y| FINA070(x,y)},aBaixa,3)
	endif

	//Grava o relacionamento dos adiantamentos na tabela FR3 para permitir o estorno da operação
	nPos := aRegSE1[nRec][4]
	if lCompra
		FaGrvFR3("P","",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,aRegSE1[nRec][3],M->F1_DOC,M->F1_SERIE,aCols[nPos][nPosItem])
	else
		FaGrvFR3("R","",SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,aRegSE1[nRec][3],M->F2_DOC,M->F2_SERIE,aCols[nPos][nPosItem])
	endif

Next

DbGoto(nRecSE)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxWhenAdt    ºAutor  ³Vendas/CRM       º Data ³  01/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se existem adiantamentos vinculados ao cliente/loja  º±±
±±           ³ou moeda/taxa e impede a mudança nessas situações           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LocXNF - MEXICO - Valid F2_CLIENTE/F2_LOJA                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxWhenAdt()
Return !(MaFisFound("NF") .AND. Type("aRecnoSE1") == "A" .AND. Len(aRecnoSE1) > 0)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A465QtdNcc   ³ Autor ³   Vendas/CRM	         ³ Data ³ 18/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida a quantidade digitada na rotina de NCC, quando possuir   ³±±
±±³			 ³ um documento original.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOCXNF - MATA465N                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A465QtdNcc()

Local aArea 	:= GetArea()
Local aAreaSD2 	:= SD2->(GetArea())
Local lRet  	:= .T.
Local nPosProd	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_COD"} )
Local nPosQtd	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QUANT"} )
Local nPosNfOri	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_NFORI"} )
Local nPosSerie	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_SERIORI"} )
Local nPosItOri	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMORI"} )

If M->F1_ESPECIE $ "NCC" .And. !Empty(aCols[N][nPosNfOri]) .And. !Empty(aCols[N][nPosSerie]) .And. !Empty(aCols[N][nPosItOri])
	dbSelectArea("SD2")
	dbSetOrder(3)	//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	If MsSeek(xFilial("SD2")+aCols[N][nPosNfOri]+aCols[N][nPosSerie]+M->F1_FORNECE+M->F1_LOJA+aCols[N][nPosProd]+aCols[N][nPosItOri])
		If M->D1_QUANT > SD2->D2_QUANT
			Help(" ",1,"A465NQTNCC")
			lRet := .F.
        EndIf
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaSD2)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RetForOri   ³ Autor ³   Bruno Schmidt         ³ Data ³ 18/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna o Cliente do Documento de Saida						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOCXNF - MATA465N                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RetForOri(cFilTrf)
Local cForOri	:=	''
Local nTamEmFil	:= Len(cFilTrf+cEmpAnt+cFilAnt)
Local lGestCorp	:= nTamEmFil > Len(SX5->X5_CHAVE)
Local nTA2_COD	:= TamSX3("A2_COD")[1]
Local nTA2_LOJA	:= TamSX3("A2_LOJA")[1]
Local cFilSA2		:= xFilial("SA2")

If lGestCorp // Valida conforme o padrao de inclusao do SX5 pela funcao AddFilSA2()
	If !SM0->(MsSeek(cEmpAnt+cFilTrf))
		Return cForOri
	EndIf
	If SX5->(MsSeek(PadR("",len(cFilAnt))+'75')) //Retornara o primeiro registro com o vinculo entre filial origem+filial destino+fornecedor
		While (SX5->X5_TABELA == "75")
			If (SubSTR(X5Descri(),1,len(cFilAnt)) == cFilTrf) .And. (SubSTR(X5Descri(),len(cFilAnt)+1,len(cEmpAnt)) == cEmpAnt) .And. (SubSTR(X5Descri(),len(cFilAnt+cEmpAnt)+1,len(cFilAnt)) == cFilAnt)
				If SA2->(MsSeek(cFilSA2+SubSTR(AllTrim(X5Descri()),len(cFilTrf+cEmpAnt+cFilAnt)+1,nTA2_COD+nTA2_LOJA) ))
					cForOri  := SubSTR(AllTrim(X5Descri()),len(cFilTrf+cEmpAnt+cFilAnt)+1,nTA2_COD+nTA2_LOJA)
					Exit
				EndIf
			Else
				SX5->(DbSkip())
			EndIf
		EndDo
	EndIf
Else
	If SX5->(MsSeek(xFilial("SX5")+'75'+cFilTrf+cEmpAnt+cFilAnt))  .AND. SA2->(MsSeek(xFilial('SA2')+AllTrim(X5Descri())))
		cForOri  := AllTrim(X5Descri())
	EndIf
EndIf

Return cForOri

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ LocxVLot	   ³ Autor ³   Anieli Rodrigues      ³ Data ³ 22/03/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Carrega campo de validade apos digitacao do lote				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOCXNF - MATA462TN                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function LocxVLot()

Local aAreaSB8	:= {}
Local cProduto	:= ""
Local cLocal	:= ""
Local nPDtValid := GDFieldPos("D2_DTVALID")
Local nPLocal	:= GDFieldPos("D2_LOCAL")
Local nPLoteCtl := GDFieldPos("D2_LOTECTL")
Local nPNumLote := GDFieldPos("D2_NUMLOTE")
Local nPProduto := GDFieldPos("D2_COD")
Local lRet		:= .T.

cLocal		:= aCols[n][nPLocal]
cProduto 	:= aCols[n][nPProduto]

//Alimenta lote e sublote
If UPPER(ALLTRIM(Readvar())) == "M->D2_LOTECTL"
	cNumLote	:= aCols[n][nPNumLote]
	cLoteCtl 	:= &(ReadVar())
ElseIf UPPER(ALLTRIM(Readvar())) == "M->D2_NUMLOTE"
	cNumLote	:= &(ReadVar())
	cLoteCtl 	:= aCols[n][nPLoteCtl]
EndIf

//Verifica se o produto controla rastreabilidade
If !Rastro(cProduto)
	If (!Empty(&(ReadVar())))
		Help( " ", 1, "NAORASTRO" )
		aCols[n,nPNumLote] 	:= CriaVar( "D2_NUMLOTE" )
		aCols[n,nPLoteCtl]	:= CriaVar( "D2_LOTECTL" )
		aCols[n,nPDtValid]	:= CriaVar( "D2_DTVALID" )
		lRet := .F.
	Else
		aCols[n,nPNumLote]	:= CriaVar( "D2_NUMLOTE" )
		aCols[n,nPLoteCtl]	:= CriaVar( "D2_LOTECTL" )
		aCols[n,nPDtValid]	:= CriaVar( "D2_DTVALID" )
	EndIf
Else
	aAreaSB8 := GetArea()
	SB8->(dbSetOrder(3))
	If SB8->(MsSeek(xFilial("SB8")+cProduto+cLocal+cLoteCtl+IF(Rastro(cProduto,"S"),cNumLote,"")))
		If aCols[n, nPDtValid] # SB8->B8_DTVALID
			Help(" ",1,"A240DTVALI")
			M->C6_DTVALID		:= SB8->B8_DTVALID
			aCols[n,nPDtValid]	:= SB8->B8_DTVALID
		EndIf
	EndIf
	RestArea(aAreaSB8)
EndIf


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funca‡…o    ³AjustaSX7NF2³ Autor ³Rafael Duram Santos   ³ Data ³14/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjustaSX7NF2()

Local aAreaAnt := GetArea()
Local aAreaSX7 := SX7->(GetArea())

DbSelectArea("SX7")
SX7->(DbSetOrder(1))
If SX7->(MsSeek(Padr("D1_COD",10)+"004"))
	If SX7->X7_CDOMIN == "D1_CODFIS"
		RecLock("SX7",.F.)
		SX7->(DbDelete())
		SX7->(MsUnlock())
	EndIf
Endif

If  cPaisLoc == "PER" .And. SX7->(MsSeek(Padr("F1_MOEDA",10)+"001"))
	If	Alltrim(SX7->X7_REGRA) != 'xMoeda(1,M->F1_MOEDA,1,M->F1_EMISSAO,TamSX3("F1_TXMOEDA")[2])'
		RecLock("SX7",.F.)
		SX7->X7_REGRA := 'xMoeda(1,M->F1_MOEDA,1,M->F1_EMISSAO,TamSX3("F1_TXMOEDA")[2])'
		SX7->(MsUnlock())
	EndIf
EndIf

RestArea(aAreaSX7)
RestArea(aAreaAnt)

Return
//-------------------------------------------------------------------------
/*/{Protheus.doc} VldNFCAEA
Função que valida os informações do CAEA, devolve o número e data de venci-
mento do CAEA caso existir.

@author Rafael Iaquinto
@since 23/01/2013
@version 1.0

@param		cFil		Filial do documento.
@param		cSerie		Serie do documento.
@param		cNFiscal	Numero da Nota Fiscal.
@param		lLocxAuto	Verifica se está rodando em rotina automática
@param		cEspecie	Espécie do documento.
@param		dEmiss		Data de emissão do documento.
@param		cCAea		Número do CAEA - Referência.
@param		dVencCaea	Data de vencimento do CAEA. - Referência.

@return	lValid		.T. quando o processo puder continuar.
/*/
//-----------------------------------------------------------------------
Function VldNFCAEA(cFil, cSerie, cNFiscal, lLocxAuto, cEspecie, dEmiss, cCAea, dVencCaea, cCodAut  )

local lRet  		:= .T.
local aRetCAEA		:= {}

Default dVencCaea := CTOD("//")
Default cCodAut :=""

If cPaisLoc == "ARG" .And. FindFunction("ExisteCaea")

	lRet  := ExisteCaea(cFil,cSerie,cNFiscal, lLocxAuto,cEspecie,dEmiss,@aRetCAEA,@cCodAut)

	If len(aRetCAEA) > 0
		cCAea := aRetCAEA[01]
		dVencCaea := aRetCAEA[05]
		cCodAut	:=	aRetCAEA[08]
	else
		cCAea := ""
		dVencCaea := CTOD("//")
	Endif
Endif

return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funca‡…o  ³LocXImpNF   ³ Autor ³Aline S Damasceno     ³ Data ³14/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os valores de impostos de bases e item da NF       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocXImpNF(cAlias)
Local nA       := 0
Local aRefImp  := MaFisRelImp('MT100',{cAlias})
Local aAreaAnt := GetArea()
Local aAreaAl := (cAlias)->(GetArea())

MaFisIniLoad(1)
For nA := 1 To Len(aRefImp)
	MaFisLoad(aRefImp[nA][3],FieldGet(FieldPos(aRefImp[nA][2])),1)
Next nA

MaFisEndLoad(1)

RestArea(aAreaAl)
RestArea(aAreaAnt)

Return

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocProvEntºAutor  ³Microsiga           º Data ³  08/20/08   º±±
*/
Function LocProvEn2t()
Local lAltProv	:= .T.		//Indica se deve atualizar ou nao prov.entrega nos itens com a prov.do cabec.
Local lRet		:= .T.
Local nX		:= 0
Local nPosProv	:= 0
Local nProv		:= 0
Local cCpo		:= ""
Local cProv		:= ""
Local SAliasHead := 4

cCpo     := If(aCfgNf[SAliasHead] == "SF2","D2_TES","D1_TES")
nPosTes  := Ascan(aHeader,{|x| Alltrim(x[2]) == cCpo})
cCpo     := If(aCfgNf[SAliasHead] == "SF2","D2_PROVENT","D1_PROVENT")
nPosProv := Ascan(aHeader,{|x| Alltrim(x[2]) == cCpo})
cCpo 	 := If(aCfgNf[SAliasHead] == "SF2",M->F2_PROVENT,M->F1_PROVENT)
lRet 	 := Empty(cCpo) .Or. cCpo == "99" .Or. ExistCpo("SX5","12"+cCpo)

If lRet .And. nPosProv > 0
	If !("MATA143" $FunName())
		cCpo  := ReadVar()
		cProv := &cCpo
    Else
    	cProv := cCpo
    EndIf
	//PE p/ permitir ou nao alterar as provincias dos itens/cabecalho c/ a prov. do Forn/Cli/cabec.
	cPe	:=	LocxPE(55)
	If !Empty(cPe)
		lAltProv := Execblock(cPE,.F.,.F.,{cCpo,cProv,cProv})
		If ValType(lAltProv) <> "L"
			lAltProv := .T.
		EndIf
	EndIf

	For nX := 1 To Len(aCols)
		cTes := aCols[nX,nPosTes]
		if VerProEnIt(cProv,cTes,.F.,.F.)
			If lAltProv .Or. Empty(aCols[nX,nPosProv])
				aCols[nX,nPosProv] := cProv
			EndIf
			MaFisAlt("IT_PROVENT",aCols[nX,nPosProv],nX)
		Else
			nProv++
		Endif
	Next
	If Type('oGetDados:oBrowse') == "O"
		oGetDados:oBrowse:Refresh()
	Endif
	If nProv > 0
		MsgAlert(STR0118,STR0033) // "Algunos items no tuvieron el estado modificado pues tienen impuestos grabados en un mismo campo." ## "¡Atencion!"
	Endif
Endif
Return lRet

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocProEnItºAutor  ³Microsiga           º Data ³  08/20/08   º±±
*/
Function LocProEnI2t()
Local lRet		:= .T.
Local nPosTes	:= 0
Local cCpo		:= ""
Local cProv		:= ""
Local cTes		:= ""
Local SAliasHead := 4

cCpo  	:= ReadVar()
cProv 	:= &cCpo
cCpo	:= If(aCfgNf[SAliasHead] == "SF2","D2_TES","D1_TES")
nPosTes := Ascan(aHeader,{|x| Alltrim(x[2]) == cCpo})
cTes 	:= aCols[n,nPosTes]
lRet 	:= VerProEnIt(cProv,cTes)
Return(lRet)
/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocProvTesºAutor  ³Microsiga           º Data ³  08/20/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
*/
Function LocProvTe2s()
Local aAreaSF4  := {}
Local lRet		:= .T.
Local nPosProv	:= 0
Local nPosQtde	:= 0
Local cCpo		:= ""
Local cCpoQtde	:= ""
Local cProv		:= ""
Local SAliasHead := 4

cCpo  := ReadVar()
cTes := &cCpo
cCpo := If(aCfgNf[SAliasHead] == "SF2","D2_PROVENT","D1_PROVENT")
nPosProv := Ascan(aHeader,{|x| Alltrim(x[2]) == cCpo})
If nPosProv > 0
	cProv := aCols[n,nPosProv]
	lRet := VerProEnIt(cProv,cTes,.T.,.F.)
Endif

// Alteracao do chamado TUDCUI
aAreaSF4 := SF4->(GetArea())
cCpoQtde := If(aCfgNf[SAliasHead] == "SF2","D2_QUANT","D1_QUANT")
nPosQtde := Ascan(aHeader,{|x| Alltrim(x[2]) == cCpoQtde})
If aCols[n,nPosQtde] > 0 .And. Posicione("SF4",1,xFilial("SF4")+cTes,"F4_QTDZERO") == "1"
	Aviso(STR0033,STR0144,{STR0041})	// "Quantidade invalida! Verifique o campo Qtd. Zerada (F4_QTDZERO) no cadastro de TES."
	lRet := .F.
EndIf

RestArea(aAreaSF4)

Return lRet
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³VerProEnItºAutor  ³Microsiga           º Data ³  08/20/08   º±±
Function VerProEnI2t(cProv,cTes,lMsg,lVerPro)
Local aSFC	 	:= {}
Local lRet		:= .T.
Local cCpo		:= ""
Local cFilSFC	:= ""
Local cFilSFB	:= ""
Default lMsg := .T.
Default lVerPro := .T.

If lVerPro
	lRet := Empty(cProv) .Or. cProv == "99" .Or. ExistCpo("SX5","12"+cProv)
Else
	lRet := .T.
Endif
If lRet
	If cProv == "99"
		aSFC := SFC->(GetArea())
		SFC->(DbSetOrder(2))
		cFilSFC := xFilial("SFC")
		cFilSFB := xFilial("SFB")
		SFC->(DbSeek(cFilSFC + cTes))
		cCpo := ""
		While !(SFC->(Eof())) .And. lRet .And. SFC->FC_FILIAL == cFilSFC .And. SFC->FC_TES == cTes
			If SFB->(MsSeek(cFilSFB + SFC->FC_IMPOSTO))
				If At(SFB->FB_CPOLVRO,cCpo) == 0
					cCpo += SFB->FB_CPOLVRO
				Else
					If lMsg
						MsgStop(STR0119,STR0033) //"Hay impuestos siendo grabados en el mismo campo. Para utilizar el estado 99, es necesario que los impuestos se graben en campos distintos. Verifique los impuestos utilizados en este TES."## "¡Atencion!"
					Endif
					lRet := .F.
				Endif
			Endif
			SFC->(DbSkip())
		Enddo
		SFC->(RestArea(aSFC))
	Endif
Endif
Return(lRet)
/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocEmisProºAutor  ³Microsiga           º Data ³  08/20/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
*/
Function LocEmisPr2o()
Local nAliasHead := 4
Local ncEspecie  := 8
If cPaisLoc == "ARG" .And. Type("cFunName") == "C" .And. aCfgNF[nAliasHead] == "SF2" .And. aCfgNF[ncEspecie] == "NCP"
	If cFunName == "MATA466N"
		MaColsToFis(aHeader,aCols,0,"MT100",.T.,,.T.)
	EndIf
Else
	MaColsToFis(aHeader,aCols,,"MT100",.T.,,.T.)
EndIf
Return(.T.)

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValTpDocPerº Autor  ³Microsiga         º Data ³  19/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
*/
Function ValTpDocPer()

Local aArea			:= GetArea()
Local nTamCodGov	:= TamSX3("CCL_CODGOV")[1]
Local lRet			:= .T.

dbSelectArea("SXB")
dbSetOrder(1)

If SXB->(DbSeek("CCL   501"))
	If 'CCL_CODGOV' $ SXB->XB_CONTEM
		If Len(AllTrim(M->F1_TPDOC)) > nTamCodGov
			Help("  ",1,"REGNOIS")
			lRet := .F.
		Else
			lRet := ExistCpo("CCL",M->F1_TPDOC,2)
		EndIf
	ElseIf ('F1_TPDOC' $ READVAR())
		lRet := ExistCpo("CCL")
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³LxLOkPer   ºAutor  ³Laura Medina       º Data ³  11/10/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacoes LinhaOK para o Peru itens do LocxNF              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Alias do Item SD2/SD1                                º±±
±±º          ³ExpA2: AHeader do grid de itens                             º±±
±±º          ³ExpA3: Acols do grid de itens                               º±±
±±º          ³ExpC4: Tipo de Documento a gerar - F2/F1_TIPO               º±±
±±º          ³ExpN5: Linha do grid de itens                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL : Falso quando houver critica na validação.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF - PERU                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxLOkPer(cAliasI,aCposIOri,aDadosIOri,cTipDoc,nLinha)

Local cTes 		:= ""
Local lRet 		:= .T.
Local nPos 		:= 0
Local nX   		:= 0
Local aArea 		:= GetArea()
Local aAreaSF4 	:= SF4->(GetArea())
Local nAdt 		:= Ascan(aCposIOri,{|cCam| Trim(cCam) == PrefixoCpo(cAliasI)+'_VALADI'})
Local nTot 		:= Ascan(aCposIOri,{|cCam| Trim(cCam) == PrefixoCpo(cAliasI)+'_TOTAL'})
Local cFilSF4		:= xFilial("SF4")

If cAliasI == "SD1"
	If cTipDoc == "A"
		nPos = Ascan(aCposIOri,{|cCam| Trim(cCam) == PrefixoCpo(cAliasI)+'_TES'})
		If nPos > 0
			For nX := 1 To Len(aDadosIOri)
				If !aDadosIOri[nX][Len(aDadosIOri[nX])]
					If cTes == ""
						cTes := aDadosIOri[nX][nPos]
						//Verificar se a tes gera duplicata e nao movimenta estoque
						DbSelectArea("SF4")
						DbSetOrder(1)
						If MsSeek(cFilSF4+cTes) .AND. (SF4->F4_ESTOQUE == "S" .OR. SF4->F4_DUPLIC == "N")
							Aviso(STR0033,STR0100,{STR0041}) //Atenção#"Na operação de adiantamento o TES utilizado deve gerar duplicata e não movimentar estoque."#OK
							lRet := .F.
							Exit
						EndIf
					ElseIf aDadosIOri[nX][nPos] <> cTes
						Aviso(STR0033,STR0101,{STR0041}) //Atenção#"Na operação de adiantamento os itens da Nota de Saída devem possuir o mesmo TES."#OK
						lRet := .F.
						Exit
					EndIf
				EndIf
			Next nX
		EndIf
	EndIf
	If cTipDoc == "N" .AND. nAdt > 0 .AND. !aDadosIOri[nLinha][Len(aDadosIOri[nLinha])] .AND. aDadosIOri[nLinha][nAdt] > aDadosIOri[nLinha][nTot]
		Aviso(STR0033,STR0102,{STR0041}) //Atenção#"O Valor de adiantamento relacionado não deve ser superior ao valor do item."#OK
		lRet := .F.
	EndIf
EndIf

If Type("bListRefresh") != "U" .AND. Type("bDoRefresh") != "U"
	Eval(bDoRefresh)
	Eval(bListRefresh)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LxTudOkPer ºAutor  ³ Laura Medina      º Data ³  11/10/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validaciones de grabacion para Peru en la funcion LocxNF.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Tipo de Documento a gerar - F2/F1_TIPO               º±±
±±º          ³ExpC2: Alias do grid de itens                               º±±
±±º          ³ExpA2: AHeader do grid de itens                             º±±
±±º          ³ExpA3: Acols do grid de itens                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL : Falso quando houver critica na validação.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF - PERU                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxTudOkPer(cTipoDoc,cAliasI,aCpItens,aCItens)

Local aArea		:= GetArea()
Local aAreaSED	:= SED->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local lRet			:= .T.
Local cMsg			:= ""
Local nX			:= 0
Local nSoma		:= 0
Local nPosItem   	:= aScan(aCpItens,{|x| AllTrim(x)==PrefixoCpo(cAliasI)+"_ITEM" })
Local aRecnoAux	:= {}

//Valida cond de pagto e natureza de oper. conforme tipo de nota
//"A" - Adiantamento "N" - Normal
// ED_OPERADT = 1 - Operacao de Adiantamento
// E4_CTRADT = 1 - Compensa Adiantamentos
If Trim(cNatureza) <> ""
	DbSelectArea("SED")
	DbSetOrder(1)
	MsSeek(XFilial("SED")+cNatureza)
	If cTipoDoc == "A" .AND. SED->(FieldPos("ED_OPERADT")) > 0 .AND. SED->ED_OPERADT <> "1"
		cMsg += STR0103+CRLF //"Na Nota Fiscal de Adiantamento é necessário escolher uma Natureza que seja Operação de Adiantamento."
	ElseIf cTipoDoc <> "A" .AND. SED->(FieldPos("ED_OPERADT")) > 0 .AND. SED->ED_OPERADT == "1"
		cMsg += STR0104+CRLF //"Escolher uma Natureza que seja Operação de Adiantamento somente é permitido para Nota Fiscal de Adiantamento."
	EndIf
ElseIf cTipoDoc == "A"
	cMsg += STR0105+CRLF //"Na Nota Fiscal de Adiantamento é necessário escolher uma Natureza que seja Operação de Adiantamento."
EndIf


If cMsg <> ""
	lRet := .F.
	Aviso(STR0033,cMsg,{STR0041}) //Atenção#OK
EndIf

aRecnoAux := aRecnoSE1

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PortadorBaixa| Autor ³ Julio C.Guerato         ³ Data ³11/04/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Banco portador de baixa de documentos							   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PortadorBaixa()	                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Portugal - Venda a Dinheiro                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PortadorBaixa()

Local oDlg, oPort, oAgen, oCta, oCheck
Local cPort    :=Space(TamSX3("A6_COD")[1])
Local cAgen    :=Space(TamSX3("A6_AGENCIA")[1])
Local cCta     :=Space(TamSX3("A6_NUMCON")[1])
Local aBanco   :={}
Local aBancoPar:=xCxFina()
Local lCheck   := .f.

If Len(aBancoPar)==3
	cPort:=aBancoPar[1]
	cAgen:=aBancoPar[2]
	cCta :=aBancoPar[3]
EndIf

DEFINE MSDIALOG oDlg FROM 200,200 TO 370,550 TITLE STR0080 PIXEL
   @ 0.5,01 SAY OemToAnsi(STR0081) SIZE 78,17 OF oDlg
   @ 0.5,08 MSGET oPort VAR cPort OF oDlg SIZE 35,08 F3 "SA6"

   @ 1.6,01 SAY OemToAnsi(STR0082) SIZE 78,17 OF oDlg
   @ 1.6,08 MSGET oAgen VAR cAgen OF oDlg SIZE 40,08 WHEN .f.

   @ 2.6,01 SAY OemToAnsi(STR0083) SIZE 78,17 OF oDlg
   @ 2.6,08 MSGET oCta VAR cCta OF oDlg SIZE 40,08 WHEN .f.

   If IsIncallStack("MATA468N")
	   @ 50.06,08 CHECKBOX oCheck VAR lCheck PROMPT STR0085 SIZE 250,08 OF oDlg PIXEL
   EndIf

   DEFINE SBUTTON FROM 70,09 TYPE 1 ACTION IIF(ValidaPortadorBaixa(cPort, cAgen, cCta, lCheck, aBanco),(lRet:=.T.,oDlg:End()),.F.) ENABLE OF oDlg
   DEFINE SBUTTON FROM 70,45 TYPE 2 ACTION {||(lRet:=.F.,oDlg:End())} ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg

Return aBanco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ValidaPortadorBaixa| Autor ³ Julio C.Guerato     ³ Data ³11/04/12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Validar Banco portador de baixa de documentos					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ValidaPortadorBaixa(<parametros>)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPort   = Código do Portador									   ³±±
±±³Entrada   | cAgen   = Código da Agencia									   ³±±
±±³			 | cCTA    = Numero da Conta									   ³±±
±±³			 | lCheck  = Check para Replicar 							       ³±±
±±³			 | aBanco = Array para Retorno de Informações do Banco			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPort   = Código do Portador									   ³±±
±±³Saída     | cAgen   = Código da Agencia									   ³±±
±±³			 | cCTA    = Numero da Conta									   ³±±
±±³			 | lCheck  = Check para Replicar 							       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidaPortadorBaixa(cPort, cAgen, cCta, lCheck, aBanco)
Local aArea :=GetArea()
Local lRet  :=.T.

aBanco:={}
DbSelectArea("SA6")
DbSetOrder(1)
DbSeek(xFilial("SA6")+cPort+cAgen+cCta)
If Eof()
	Aviso(STR0033,STR0084,{"Ok"},1)
	lRet:=.F.
Else
	aaDD(aBanco,cPort)
	aaDD(aBanco,cAgen)
	aaDD(aBanco,cCta)
	aaDD(aBanco,lCheck)
EndIf

RestArea(aArea)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldCtrForm ³ Autor ³ Marco Aurelio - Mano    ³ Data ³09/04/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida e atualiza tabela de controle de formularios em relacao ³±±
±±³          ³ao ultimo documento que esta sendo gerado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³VldCtrForm(ExpC1,ExpC2,ExpC3,ExpC4)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Serie da NF                                            ³±±
±±³          ³ExpC2 = Especie da NF                                          ³±±
±±³          ³ExpC3 = Numero NF atual a ser retornada como valida            ³±±
±±³          ³ExpC4 = Tipo de processamento                                  ³±±
±±³          ³			1=Pegar Numero NF                                    ³±±
±±³          ³			2=Atualizar tabela de controle de formularios        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Portugal                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldCtrForm(cSerie,cEspecie,cNumero,nTipo)
Local aArea     := GetArea()		// Salva area atual para posterior restauracao
Local cAliasTrb := GetNextAlias()	// Pega proxima area temporaria disponivel
Local cQuery    := ""				// Auxiliar para execucao de query
Local lRet      := .f.				// Conteudo de retorno
Local nPosIni   := 0				// Posicao inicial para busca de texto no combo do campo FP_ESPECIE
Local nInd      := 0				// Indexador de laco For/Next
Local cEspCombo := ""				// Texto correspondente a especie do documento
Local dUltNF    := CTOD("")			// Data da ultima NF gerada no periodo
Local cUltNF    := ""				// Numero da ultima NF gerada no periodo
Local cUltHora  := ""				// Hora da ultima NF gerada
Local aRegUso   := {}				// Array com numero dos registros dos periodos a serem retirados de uso
Local cMsg      := ""				// Mensagem de incosistencia ocorrido no processo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca posicao da descricao da especie da nota no combo da tabela SFP ³
//³(1=Fact;2=NCI;3=NDI;4=NCC;5=NDC;6=RFN;7=GRN;8=RET;9=RFD)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dbSeek("FP_ESPECIE"))

cEspCombo := Iif(AllTrim(cEspecie)=="NF","Fact",cEspecie)
nPosIni   := At(AllTrim(cEspCombo),AllTrim(SX3->X3_CBOX))
cEspCombo := Substr(AllTrim(SX3->X3_CBOX),nPosIni-2,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Colunas a serem exibidas como resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SFP.*, R_E_C_N_O_ REGSFP FROM "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela do filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += RetSqlName("SFP")+" SFP "	// Tabela de controle de formularios

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Condicoes para filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "WHERE "
cQuery += "FP_FILIAL  = '"+xFilial("SFP")+"' AND "
cQuery += "FP_FILUSO  = '"+cFilAnt       +"' AND "
cQuery += "FP_SERIE   = '"+cSerie        +"' AND "
cQuery += "FP_ESPECIE = '"+cEspCombo     +"' AND "
cQuery += "FP_ATIVO   = '1' AND "
cQuery += "SFP.D_E_L_E_T_ = ' ' "

cQuery += "ORDER BY FP_VIGINI "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

TcSetField(cAliasTrb,"FP_VIGINI","D",8,0)
TcSetField(cAliasTrb,"FP_VIGFIN","D",8,0)

(cAliasTRB)->(dbGoTop())

While !(cAliasTRB)->(EOF())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a nota gerada esta dentro de um periodo de vigencia valido no controle de formularios ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	( dDataBase >= (cAliasTRB)->FP_VIGINI .and. dDataBase <= (cAliasTRB)->FP_VIGFIN )

		If nTipo == 1

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca a data de emissao e o numero da ultima NF gerada para o periodo valido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			UltNFSer(cSerie,cEspecie,(cAliasTRB)->FP_VIGINI,(cAliasTRB)->FP_VIGFIN,@dUltNF,@cUltHora,@cUltNF)

			If ( (dDataBase < dUltNF) .or. ( dDataBase == dUltNF .and. Time() < cUltHora ) )
				cMsg := STR0093+"("+AllTrim(cUltNF)+") "+STR0094+"("+AllTrim(DTOC(dUltNF))+"-"+cUltHora+")." // "Existe fatura gerada para esta série com data posterior a data atual: NF"###"Data de Emissão"
			ElseIf ( !Empty(cUltNF) .and. Soma1(cUltNF,TamSX3("F2_DOC")[1]) < ( Iif((dDataBase<>Date()),(cAliasTRB)->FP_NUMATU,cNumero)))
				cMsg := STR0095+"("+Iif((dDataBase<>Date()),(cAliasTRB)->FP_NUMATU,cNumero)+"/"+AllTrim(cSerie)+"), "+STR0096 	// "Numero anterior da NF"###"não existe. Por favor, verifique!"
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Determina se a serie se refere a um documento manual para permitir ou nao a edicao dos campos F2_DOCMAN/F2_SERMAN ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lDocMan := Iif( ((cAliasTRB)->FP_PROCMAN == "1") .or. ((cAliasTRB)->FP_RESTBKP == "1"),.t.,.f.)

		EndIf

		If Empty(cMsg)

			If ( nTipo == 1 ) .and. !lVldForm .and. ( dDataBase>Date() .and. ( (dUltNF<Date()) .or. (dDataBase>dUltNF) ) )

				Aviso(STR0008,STR0114+"("+DtoC(Date())+"-"+Time()+"), "+STR0115+"("+DtoC(dDataBase)+"-"+Time()+") "+STR0116+".",{"OK"}) // ##"Atenção###"Este documento esta sendo gerado em data posterior a data/hora atual##"após esta operação não será mais permitido a geração de documentos desta série para datas anteriores a data/hora"##"informada"

				lVldForm := .t.

		    EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o periodo estiver fora de uso considera como numero da NF o numero atual do periodo encontrado ³
			//³em vez da numeracao sequencial do SX5.                                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumero := (cAliasTRB)->FP_NUMATU
			cNumero := Iif(nTipo==2,Soma1(cNumero,TamSX3("F2_DOC")[1]),cNumero)
	   		lRet    := .t.

			If nTipo == 2

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza a numeracao atual da proxima NF a ser gerada para o periodo ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SFP->(dbGoTo((cAliasTRB)->REGSFP))
				RecLock("SFP",.F.)
				SFP->FP_NUMATU := cNumero

				If ( SFP->(FieldPos("FP_DTULT")) > 0 ) .and. ( dDataBase > SFP->FP_DTULT )
					SFP->FP_DTULT := dDataBase
				EndIf

		 		SFP->(MsUnLock())

		    EndIf

		EndIf

		Exit

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda o numero dos registros dos periodos anteriores em uso que deverao ser encerrados ³
		//³caso se tratar da primeira NF gerada para o periodo vigente.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty((cAliasTRB)->FP_USO)
			aAdd(aRegUso,(cAliasTRB)->(REGSFP))
		EndIf

	EndIf

	(cAliasTRB)->(dbSkip())

EndDo

If !lRet

	cMsg := Iif(Empty(cMsg),STR0086+"("+AllTrim(cSerie)+"/"+AllTrim(cEspecie)+").",cMsg) // ##"Não foi encontrado controle de formulário ativo para a Série/Espécie"

	Aviso(STR0008,cMsg,{"OK"}) // ##"Atenção"
ELSE

	If nTipo == 2

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tira de uso periodos anteriores ao periodo da NF gerada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd:=1 To Len(aRegUso)

			SFP->(dbGoTo(aRegUso[nInd]))

			RecLock("SFP",.F.)
			SFP->FP_USO := "2"
			MsUnLock()

		Next

	EndIf

EndIf

(cAliasTRB)->(dbCloseArea())

RestArea(aArea)

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³UltNfSer   ³ Autor ³ Marco Aurelio - Mano    ³ Data ³16/04/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Busca a data de emissao da ultima NF gerada no periodo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³UltNfSer(ExpC1,ExpC2,ExpD1,ExpD2,ExpD3,ExpC3,ExpC4)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Serie da NF                                            ³±±
±±³          ³ExpC2 = Especie da NF                                          ³±±
±±³          ³ExpD1 = Data inicial do periodo                                ³±±
±±³          ³ExpD2 = Data final do periodo                                  ³±±
±±³          ³ExpD3 = Data da ultima nota do periodo retornada por referencia³±±
±±³          ³ExpC3 = Hora da ultima nota do periodo retornada por referencia³±±
±±³          ³ExpC4 = Ultima nota do periodo retornada por referencia        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Portugal                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UltNfSer(cSerie,cEspNF,dPerIni,dPerFin,dUltNF,cUltHora,cUltNF)
Local aArea     := GetArea()									 		// Salva area atual para posterior restauracao
Local cAliasTrb := GetNextAlias()								  		// Pega proxima area temporaria disponivel
Local cQuery    := ""											 		// Auxiliar para execucao de query
Local lGuiaTran := (AllTrim(FunName()) $ "MATA462N|MATA462AN")			// Determina se esta gerando uma Guia de Transporte
Local cAlias    := Iif(lGuiaTran,"SF2",Iif(cEspNF=="RFD","SF1","SF3"))	// Alias da tabela a ser considerado no filtro
Local cPrefTab  := Iif(lGuiaTran,"F2_",Iif(cEspNF=="RFD","F1_","F3_"))	// Prefixo da tabela da tabea a ser considerada no filtro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Colunas a serem exibidas como resultado da query ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "+cAlias+"."+cPrefTab+"EMISSAO EMISSAO, "+cAlias+"."+cPrefTab+"HORA HORA, "+cAlias+"."+Iif(lGuiaTran,"F2_DOC",Iif(cEspNF=="RFD","F1_DOC","F3_NFISCAL"))+" NOTA FROM "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela do filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += RetSqlName(cAlias)+" "+cAlias+" "	// Cabecalho de NFs(SF2/SF3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Condicoes para filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "WHERE "
cQuery += cPrefTab+"FILIAL='"+xFilial(cAlias)+"' AND "
cQuery += cPrefTab+"FORMUL = 'S' AND "
cQuery += cPrefTab+"HASH <> ' ' AND "
cQuery += cPrefTab+"SERIE = '"+cSerie+"' AND "
cQuery += cPrefTab+"EMISSAO BETWEEN '"+DTOS(dPerIni)+"' AND '"+DTOS(dPerFin)+"' AND "
cQuery += cPrefTab+"ESPECIE = '"+cEspNF+"' AND "
cQuery += cAlias+".D_E_L_E_T_ = ' ' "

If cAlias$"SF1|SF2"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Colunas a serem exibidas como resultado da query ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += "UNION "
	cQuery += "SELECT "+cAlias+"CAN"+"."+cPrefTab+"EMISSAO EMISSAO, "+cAlias+"CAN"+"."+cPrefTab+"HORA HORA, "+cAlias+"CAN"+"."+Iif(lGuiaTran,"F2_DOC","F1_DOC")+" NOTA "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tabela do filtro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += " FROM "+RetSqlName(cAlias)+"_CANC "+" "+cAlias+"CAN "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Condicoes para filtro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += "WHERE "
	cQuery += cPrefTab+"FILIAL='"+xFilial(cAlias)+"' AND "
	cQuery += cPrefTab+"FORMUL = 'S' AND "
	cQuery += cPrefTab+"HASH <> ' ' AND "
	cQuery += cPrefTab+"SERIE = '"+cSerie+"' AND "
	cQuery += cPrefTab+"EMISSAO BETWEEN '"+DTOS(dPerIni)+"' AND '"+DTOS(dPerFin)+"' AND "
	cQuery += cPrefTab+"ESPECIE = '"+cEspNF+"' AND "
	cQuery += cAlias+"CAN"+".D_E_L_E_T_ = ' ' "

EndIf

cQuery += "ORDER BY NOTA DESC "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

TcSetField(cAliasTrb,"EMISSAO","D",8,0)

(cAliasTRB)->(dbGoTop())

dUltNF   := (cAliasTRB)->EMISSAO
cUltHora := (cAliasTRB)->HORA
cUltNF   := (cAliasTRB)->NOTA

(cAliasTRB)->(dbCloseArea())

RestArea(aArea)

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldSerTipo ³ Autor ³ Marco Aurelio - Mano    ³ Data ³09/04/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida o tipo de formulario da serie informada                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³VldSerTipo(ExpC1,ExpC2,ExpC3)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Serie da NF                                            ³±±
±±³          ³ExpC2 = Especie da NF                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Portugal                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldSerTipo(cSerie,cEspecie)
Local aArea      := GetArea()	// Salva area atual para posterior restauracao
Local nPosIni    := 0			// Posicao inicial para busca de texto no combo do campo FP_ESPECIE
Local cEspCombo  := ""			// Texto correspondente a especie do documento
Local lRet       := .t.			// Conteudo de retorno
Local cMsg       := ""			// Mensagem de incosistencia

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca posicao da descricao da especie da nota no combo da tabela SFP ³
//³(1=Fact;2=NCI;3=NDI;4=NCC;5=NDC;6=RFN;7=GRN;8=RET;9=RFD)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dbSeek("FP_ESPECIE"))

cEspCombo := Iif(AllTrim(cEspecie)=="NF","Fact",cEspecie)
nPosIni   := At(AllTrim(cEspCombo),AllTrim(SX3->X3_CBOX))
cEspCombo := Substr(AllTrim(SX3->X3_CBOX),nPosIni-2,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a serie se refere a capacitacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Posicione("SFP",5,xFilial("SFP")+cFilAnt+cSerie+cEspCombo,"FP_CAPACIT") == "1"

	If ( GetMV("MV_EMPCAPA") <> cEmpAnt )
		cMsg := STR0098+" - MV_EMPCAPA"	// ##"Para geração de documentos em modo capacitação a filial logada deverá ser a mesma definida no parâmetro"
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao deve permitir informar uma serie de documento manual pela rotina de Faturas ou Guia de Transporte automaticas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cMsg) .and. AllTrim(FunName()) $ "MATA462AN|MATA468N"

	If Posicione("SFP",5,xFilial("SFP")+cFilAnt+cSerie+cEspCombo,"FP_PROCMAN") == "1"
		cMsg := STR0117 //##"Para documentos automáticas não pode ser informada série de documentos manuais."
	EndIf

EndIf

If !Empty(cMsg)
	Aviso(STR0033,cMsg,{"OK"}) // ##"Atenção"
	lRet := .f.
EndIf

RestArea(aArea)

Return(lRet)






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PosSerForm ³ Autor ³ Marco Aurelio - Mano    ³ Data ³09/04/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Posiciona serie da tabela SFP                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PosSerForm(ExpC1,ExpC2)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Serie da NF                                            ³±±
±±³          ³ExpC2 = Especie do documento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Portugal                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PosSerForm(cSerie,cEspecie)
Local aArea      := GetArea()	// Salva area atual para posterior restauracao
Local nPosIni    := 0			// Posicao inicial para busca de texto no combo do campo FP_ESPECIE
Local cEspCombo  := ""			// Texto correspondente a especie do documento

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca posicao da descricao da especie da nota no combo da tabela SFP ³
//³(1=Fact;2=NCI;3=NDI;4=NCC;5=NDC;6=RFN;7=GRN;8=RET;9=RFD)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dbSeek("FP_ESPECIE"))

cEspCombo := Iif(AllTrim(cEspecie)=="NF","Fact",cEspecie)
nPosIni   := At(AllTrim(cEspCombo),AllTrim(SX3->X3_CBOX))
cEspCombo := Substr(AllTrim(SX3->X3_CBOX),nPosIni-2,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca serie na tabela SFP ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SFP->(DbSetOrder(5))
SFP->(dbSeek(xFilial("SFP")+cFilAnt+cSerie+cEspCombo))

RestArea(aArea)

Return






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldPais    ³ Autor ³ Marco Aurelio - Mano    ³ Data ³14/06/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida codigo do pais                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³VldPais(ExpC1)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Codigo do pais a ser validado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Portugal                                           ³±±
±±³          ³Utilizado no X3_VALID do campo A1_PAISE e ou A2_PAISE          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldPais(cPais)
Local aArea := GetArea()	// Salva area atual para posterior restauracao
Local lRet  := .t.			// Conteudo de retorno

If Empty(Posicione("SYA",1,xFilial("SYA")+cPais,"YA_DESCR"))
	Help("  ",1,"REGNOIS")
	lRet := .f.
ElseIf Empty(SYA->YA_SGLLOC)
	Aviso(STR0033,STR0097,{"OK"})	//##Atenção##"Sigla do país não pode estar vazia, verifique."
	lRet := .f.
EndIf

RestArea(aArea)

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MTA462Can     ³ Autor ³ Vendas e CRM            ³ Data ³12/09/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Consulta de Guias de transporte canceladas - Portugal            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MTA462Can()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA462Can(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
DEFAULT lSeek	:=	.T.

PRIVATE aParamGer := {}

AJUSTASX3NF2()
nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .OR. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		nTipo := 50		// Guia de Transp.
	EndIf
Else

	If Pergunte("MT462CPER",.T.)

		nTipo := 50

		aAdd(aParamGer,2)
		aAdd(aParamGer,MV_PAR01)
		aAdd(aParamGer,MV_PAR02)
		aAdd(aParamGer,"F2_EMISSAO")
		aAdd(aParamGer,"F2_TIPODOC NOT IN('55','01')")

	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PesqTRB   ³ Autor ³Marco Aurelio          ³ Data ³ 06/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para pesquisa na mBrowse em tabela temporaria        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PesqTRB()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico de Guia Canceladas(Portugal)                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PesqTRB()
Local cCampo  := Space(40)		   		// Conteudo a ser pesquisado
Local oBrowse := GetObjBrow()	   		// objeto da tela da MBrowse
Local cAlias  := Alias()		  		// Numero referente a chave de indice selecionada para pesquisa
Local cOrd	  := ""				   		// Numero referente a chave de indice selecionada para pesquisa
Local nReg	  := (cAlias)->(Recno())	// Opcao selecionada para processamento
Local nOpca	  := 0				   		// Opcao selecionada para processamento
Local nOpt1	  := 1 				   		// Ordem da chave de indice a ser considerada para pesquisa
Local aOrd 	  := {}						// Texto identificador dos campos aserem utilizados na chave de indice
Local oDlg						   		// Objeto da Dialog
Local oCbx								// Objeto da ComboBox

Aadd(aOrd,AllTrim(Posicione("SIX",1,"SF2"+"1","SIXDescricao()")))
cOrd := aOrd[1]

DEFINE MSDIALOG oDlg FROM 5, 5 TO 14, 50 TITLE OemToAnsi("Pesquisar") // "Pesquisar"

	@ 0.6,1.3 COMBOBOX oCBX VAR cOrd ITEMS aOrd  SIZE 165,44 OF oDlg FONT oDlg:oFont
	@ 2.1,1.3	MSGET cCampo SIZE 165,10

	DEFINE SBUTTON FROM 055,122	  TYPE 1 ACTION (nOpca := 1,oDlg:End()) ENABLE OF oDlg 	// Botao de confirmacao
	DEFINE SBUTTON FROM 055,149.1 TYPE 2 ACTION (oDlg  :End())          ENABLE OF oDlg	// Botao de cancelamento

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1

	dbSelectArea(cAlias)

	nReg := RecNo()
	dbSetOrder(nOpt1)

	If !MsSeek(xFilial("SF2")+Alltrim(cCampo),.T.)
		Help(" ",1,"PESQ01")
		MsGoTo(nReg)
	EndIf

Else
	DbSelectArea(cAlias)
EndIf

oBrowse:Refresh()

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MTA462Can    ³ Autor ³ Aline S Damasceno       ³ Data ³20/05/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Consulta de Guias de devolucao canceladas - Portugal             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MTA462Can()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA462DCan(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem

DEFAULT lSeek	:=	.T.

PRIVATE aParamGer := {}

AJUSTASX3NF2()
nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .OR. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		nTipo := 51		// Guia de Devol.
	EndIf
Else

	dbSelectArea("SX1")
	dbSetOrder(1)

	If !SX1->(DbSeek('MT462DCN'))
		Aviso(STR0033,OemToAnsi(STR0112),{"OK"},2)
		Return(.f.)
	EndIf

	If Pergunte("MT462DCN",.T.)

		If mv_par01 == 1
			nTipo := 51
		Else
			nTipo := 53
		Endif

		aAdd(aParamGer,2)
		aAdd(aParamGer,MV_PAR02)
		aAdd(aParamGer,MV_PAR03)
		aAdd(aParamGer,"F1_EMISSAO")
		aAdd(aParamGer,"F1_TIPODOC IN('"+Alltrim(Str(nTipo))+"')")
	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MTA462RSC    ³ Autor ³ Aline S Damasceno       ³ Data ³20/05/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Consulta de Retorno Simbolico Canceladas - Portugal              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MTA462RSC()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFAT - Portugal                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA462RSC(xAutoCab,xAutoItens,nOpcAuto,lSeek,nTipoOper)
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .AND. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem
DEFAULT lSeek	:=	.T.

PRIVATE aParamGer := {}

AJUSTASX3NF2()
nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .OR. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		nTipo := 63		// Guia de Transp.
	EndIf
Else

	If Pergunte("MT462CPER",.T.)

		nTipo := 63

		aAdd(aParamGer,2)
		aAdd(aParamGer,MV_PAR01)
		aAdd(aParamGer,MV_PAR02)
		aAdd(aParamGer,"F1_EMISSAO")
		aAdd(aParamGer,"F1_TIPODOC IN('63')")

	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName,lSeek,nTipoOper)
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MsgCanc   ºAutor  ³Marivaldo           º Data ³  15/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para gravacao da mensagem de cancelamento PTG       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MsgCanc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis da rotina                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cMesag := " "
Local cAlias := " "

If Empty(cMesag)
	cMesag = space(TamSx3("F2_MOTCANC")[1])
EndIf

If SF3->F3_TES>= "500"
	cAlias:= "SD2"
Else
	cAlias:= "SD1"
EndIf

	DEFINE MSDIALOG oDlg TITLE "Motivo Cancelamento" FROM 250,300 TO 360,520 PIXEL

	@ 003,003 TO 038,110 LABEL "" PIXEL OF oDlg

	@ 008,007 Say "Informe o motivo do cancelamento" Size 200,010 COLOR CLR_BLACK OF oDlg Pixel
	@ 017,007 MSGET oGetMsg VAR cMesag Pict "@!" Valid !Empty(cMesag) SIZE 100,009 OF oDlg PIXEL

	Define SBUTTON FROM 040, 084 Type 1  ENABLE OF oDlg Action (nOpc := 1,oDlg:End())

	ACTIVATE MSDIALOG oDlg CENTERED

	If cAlias == "SD2"
   		RecLock("SF2",.F.)
			Replace SF2->F2_MOTCANC With cMesag
		MsUnlock()
	Else
		RecLock("SF1",.F.)
			Replace SF1->F1_MOTCANC With cMesag
		MsUnlock()
	EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VldCpo     ³ Autor ³ Marivaldo			   ³ Data ³20/05/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Valida conteudo do campo D1_VLUNIT                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³VldCpo (ExpC1)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Codigo do pais a ser validado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Portugal                                           ³±±
±±³          ³Utilizado no X3_WHEN do campo D1_VLUNIT                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldCpo()
Local aArea := GetArea()	// Salva area atual para posterior restauracao
Local lRet  := .t.			// Conteudo de retorno
Local nPosNf:=AScan(aHeader,{|x| Upper(Alltrim(x[2]))=="D1_NFORI"})
Local nPosRe:=AScan(aHeader,{|x| Upper(Alltrim(x[2]))=="D1_REMITO"})

If cPaisLoc == "PTG" .And. M->F1_ESPECIE == "NCC" .And. (!Empty(aCols[n][nPosNf]) .or.!Empty(aCols[n][nPosRe]))
	lRet := .F.
EndIf

RestArea(aArea)

Return(lRet)


Function MSAFTAT()
Local 	cCod:=Space(TAMSX3("F2_CODEID")[1])
Local 	dData:= dDataBAse
LOCAL 	oDlg
Local 	cAlias:=Alias()
Local	lMa:=.F.
Local	cAut:= cCod
If  cAlias=="SF2"
	If !Empty(F2_CODEID)
		cAut:=SF2->F2_CODEID
		lMa:=.T.
	EndIf
Else
	If !Empty(F1_CODEID)
		cAut:=SF1->F1_CODEID
		lMa:=.T.
	EndIf
EndIf



If lMa
	MsgStop("Doc. já possui autorizacao","HELP")
	If !MsgYesNo( "Deseja alterar a autorizacao: " + cAut )
		Return()
	EndIf
EndIf

SFP->(DbSetOrder(6)  )
lVldGuia:=.T.
cTipo:=""

   /*
	If  cAlias == "SF1"
			cTipo:=Iif(Alltrim( SF1->F1_ESPECIE)=="NF" ,"1",Iif(Alltrim( SF1->F1_ESPECIE)=="NCC","4","5"))
			cTipo:=Iif(Alltrim( SF1->F1_ESPECIE)=="NDI","3",Iif(Alltrim( SF1->F1_ESPECIE)=="NCI","2",cTipo))
				lVldExp:=Iif ( SFP->(FieldPos('FP_NFEEX'))   >0  .And. SFP->(DbSeek(xfilial("SFP")+cfilant+cTipo+SF1->F1_SERIE+Subs(SF1->F1_DOC,1,4)) ).And. SFP->FP_NFEEX$"2|3" ,.T.,.F.)

		If  !lVldExp

	   		MsGStop(STR0099 + 	Subs(SF1->F1_DOC,1,4)  + STR0100,"Tipo")
		    Return()
		EndiF
	Else
		cTipo:=Iif(Alltrim( SF2->F2_ESPECIE)=="NF","1",Iif(Alltrim( SF2->F2_ESPECIE)=="NCC","4","5"))
		cTipo:=Iif(Alltrim( SF2->F2_ESPECIE)=="NDI","3",Iif(Alltrim( SF2->F2_ESPECIE)=="NCI","2",cTipo))
		lVldExp:=Iif ( SFP->(FieldPos('FP_NFEEX'))   >0  .And. SFP->(DbSeek(xfilial("SFP")+cfilant+cTipo+SF2->F2_SERIE+Subs(SF2->F2_DOC,1,4)) ).And. SFP->FP_NFEEX$"2|3" ,.T.,.F.)
		If  !lVldExp
	   		MsGStop(STR0099 + 	Subs(SF2->F2_DOC,1,4)  + STR0100,"Tipo")
	     	Return()
		 EndiF
	EndIf
     */
DEFINE MSDIALOG oDlg FROM 00,00 TO 120,400 PIXEL TITLE  "Informe o num. de Autorização"
	@	005,003 	Say "Num. de Autorização"  OF oDlg PIXEL
	@	017,003		get cCod OF oDlg PIXEL

	DEFINE SBUTTON FROM 045,100	TYPE 1 ACTION GravaAt(cCod,oDlg) ENABLE OF oDlg

	ACTIVATE MSDIALOG oDlg CENTERED

Return()

Function GravaAt(cCod,oDlg)
Local aArea:=GetArea()
Local cAlias:=Alias()

Default oDlg		:= Nil


If !Empty(cCod)


		If  cAlias == "SF1"
			RecLock("SF1")
			F1_CODEID:=cCod
			MsUnlock()

	    Else
    		RecLock("SF2")
			F2_CODEID:=cCod
			MsUnlock()
		EndIf


Else

	MSgAlert(" Documento nao Atualizado","MSG") //" Documento nao Atualizado"

EndIf

RestArea(aArea)

If oDlg <> Nil
	oDlg:End()
endif

Return()
/*
±±ºPrograma  ³LOCXATUBASE  ºAutor  ³Laura Medina        º Data ³  29/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para limpar aCols en caso que el %BASE sea modificado.  º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LOCXATUBA2S(aHeader,aCols)
Local cVarCont	:= Right(aCfgNF[5],2)+"_ITEM"   // aCfgNF[SAliasCols]
Local cItem		:= ""
Local nX		:= 0
Local lDel		:=.T.
Local nLin		:= 1

If Len(aCols) > 0 .and. !Empty(aCols[1][2])
	aCols := {}
	MaFisClear()
	aAdd(aCols,Array(Len(aHeader)+1))
	For nX := 1 to Len(aHeader)
		If Trim(aHeader[nX][2]) == cVarCont
			cVarCont := aCfgNF[5]+"->"+cVarCont  // aCfgNf[SAliasCols]
			aCols[Len(aCols)][nX] 	:= IIF(cItem<>Nil .AND. !Empty(cItem),cItem,StrZero(1,Len(&cVarCont)))
		Else//If ( aHeader[nX][10] <> "V")   // existem campos vituais que devem aparecer na tela exp. Tipo de Operacao
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2],.T.)
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next nX
	oGetDados:Refresh()
    // Limpa Tela de Qtd. Total dos Produtos
    lDel := Iif(Len(oBSomaItens:AARRAY)>0,.T.,.F.)
	While lDel
		nLin:= Len(oBSomaItens:AARRAY)
		If Len(oBSomaItens:AARRAY) == 1
			oBSomaItens:AARRAY[nLin,1] := ''
			oBSomaItens:AARRAY[nLin,2] := 0
			lDel:=.F.
		Else
			Adel(oBSomaItens:AARRAY,nLin)
			ASize(oBSomaItens:AARRAY,Len(oBSomaItens:AARRAY)-1)
		EndIf
	EndDo

	nTotQtIte:= 0
	oBSomaItens:Refresh()
	ModxAtuObj()
EndIf
Return

/*
±±ºPrograma  ³LOCXCabNf2   ºAutor  ³Emanuel Villicaña   º Data ³  10/03/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica si valores adicionales fueron alterados y actualiza   º±±
±±º          ³aCabNota,aCabNotaOri                                           º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LOCXCabNf2(aCabNota,aCabNotaOri,nAliasHead)
Local nAdic5 := 0
Local nAdic61 := 0
Local nAdic62 := 0
Local nAdic7 := 0
Local cCfo := SuperGetMV("MV_CFO3668",.T.,"")

If !Empty(cCfo) .and. SA1->(FieldPos("A1_ADIC5")) >0 .and. (cFunName $ "MATA467N|MATA465N|MATA468N")
	nAdic5		:= Ascan(aCabNotaOri[1],PrefixoCpo(aCfgNf[nAliasHead])+ "_ADIC5")
	nAdic61	:= Ascan(aCabNotaOri[1],PrefixoCpo(aCfgNf[nAliasHead])+ "_ADIC61")
	nAdic62	:= Ascan(aCabNotaOri[1],PrefixoCpo(aCfgNf[nAliasHead])+ "_ADIC62")
	nAdic7		:= Ascan(aCabNotaOri[1],PrefixoCpo(aCfgNf[nAliasHead])+ "_ADIC7")

	If nAdic5 > 0 .and. aCfgNF[nAliasHead] == "SF1"
		If aCabNota[2][nAdic5] <> M->F1_ADIC5 .and. M->F1_ADIC5 == Space(TamSX3("A1_ADIC5")[1])
			aCabNota[2][nAdic5]   	:= M->F1_ADIC5
			aCabNotaOri[2][nAdic5]	:= M->F1_ADIC5

			aCabNota[2][nAdic61]   	:= M->F1_ADIC61
			aCabNotaOri[2][nAdic61]	:= M->F1_ADIC61

			aCabNota[2][nAdic62]   	:= M->F1_ADIC62
			aCabNotaOri[2][nAdic62]	:= M->F1_ADIC62

			aCabNota[2][nAdic7]   	:= M->F1_ADIC7
			aCabNotaOri[2][nAdic7]	:= M->F1_ADIC7
		Endif
	ElseIf nAdic5 > 0 .and. aCfgNF[nAliasHead] == "SF2"
		If aCabNota[2][nAdic5] <> M->F2_ADIC5 .and. M->F2_ADIC5 == Space(TamSX3("A1_ADIC5")[1])
			aCabNota[2][nAdic5]   	:= M->F2_ADIC5
			aCabNotaOri[2][nAdic5]	:= M->F2_ADIC5

			aCabNota[2][nAdic61]   	:= M->F2_ADIC61
			aCabNotaOri[2][nAdic61]	:= M->F2_ADIC61

			aCabNota[2][nAdic62]   	:= M->F2_ADIC62
			aCabNotaOri[2][nAdic62]	:= M->F2_ADIC62

			aCabNota[2][nAdic7]   	:= M->F2_ADIC7
			aCabNotaOri[2][nAdic7]	:= M->F2_ADIC7
		Endif
	Endif
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F4ForTOk³ Autor ³ Manuela Cavalcante    ³ Data ³12.03.2015³	±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ	±±
±±³Descri‡…o ³Função para validação ao confirmar a seleção de Pedidos de	±±
				Compra na Factura de entrada.									±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function F4ForTOk(aF4For)

Local lRet := .T.
Local cPe	:= ""

cPe	:=	LocxPE(78) //PE para validação da seleção de Pedidos de Compra na Factura de Entrada.
If !Empty(cPE)
	lRet := ExecBlock(cPe,.F.,.F.,{aF4For})
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FilToRemTop ³ Autor ³ Vendas/CRM		    ³ Data ³26.06.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecao de remitos para NF de entrada (TOPCONNECT)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF/MATA465N                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FilToRemTop(cCliFor,cLoja,cTipo,cTpDoc,nRemito,nSeriRem,nItemRem)
#IFDEF TOP
	Local aRet		:= {.T.}
	Local cQrySD1 	:= ""
	Local cQrySF1 	:= ""
	Local cAlias  	:= GetNextAlias()
	Local cAlias2 	:= "__LOCXSF1"
	Local cTempTab	:= ""
	Local cChaveInd	:= ""
	Local cArqIdx	:= ""
	Local aStruSF1	:= SF1->(dbStruct())
	Local nX		:= 0

	cQrySD1 := "SELECT * FROM "+RetSqlName("SD1")+" SD1  WHERE "
	cQrySD1 += "SD1.D1_FILIAL = '" + xFilial("SD1") + "' AND "
	cQrySD1 += "SD1.D1_FORNECE = '" + cCliFor + "' AND "
	cQrySD1 += "SD1.D1_LOJA = '" + cLoja + "' AND "
	cQrySD1 += "SD1.D1_DTDIGIT <= '" + DToS(dDataBase) + "' AND "
	cQrySD1 += "SD1.D1_QTDACLA > 0 AND "
	cQrySD1 += "SD1.D1_TIPO = '" + cTipo + "' AND "
	cQrySD1 += "SD1.D1_TIPODOC IN " + FormatIn(cTpDoc,"/") + " AND "
	cQrySD1 += "SD1.D_E_L_E_T_ = ' ' "
	cQrySD1 += "ORDER BY " + SqlOrder(SD1->(IndexKey(10)))

	cQrySD1 := ChangeQuery(cQrySD1)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQrySD1),cAlias,.T.,.T.)

	While !(cAlias)->(Eof())
		If Ascan(aColsSD1,{ |X| X[nRemito]+X[nSeriRem]+X[nItemRem] == (cAlias)->D1_DOC+(cAlias)->D1_SERIE+(cAlias)->D1_ITEM .And. !X[Len(aHeader)+1]}) == 0
			Aadd(aFiltro,{(cAlias)->D1_FILIAL+(cAlias)->D1_DOC+(cAlias)->D1_SERIE+(cAlias)->D1_FORNECE+(cAlias)->D1_LOJA+(cAlias)->D1_TIPO,(cAlias)->R_E_C_N_O_})
		EndIf
		(cAlias)->(dbSkip())
	EndDo

	(cAlias)->(dbCloseArea())

	If !Empty(aFiltro)
		If Select(cAlias2) > 0
			(cAlias2)->(dbCloseArea())
		EndIf
		cQrySF1 := "SELECT * FROM "+RetSqlName("SF1")+" SF1  WHERE "
		cQrySF1 += "SF1.F1_FILIAL = '" + xFilial("SF1") + "' AND "
		cQrySF1 += "SF1.F1_FORNECE = '" + cCliFor + "' AND "
		cQrySF1 += "SF1.F1_LOJA = '" + cLoja + "' AND "
		cQrySF1 += "SF1.F1_DTDIGIT <= '" + DToS(dDataBase) + "' AND "
		cQrySF1 += "SF1.F1_TIPO = '" + cTipo + "' AND "
		cQrySF1 += "SF1.F1_TIPODOC IN " + FormatIn(cTpDoc,"/") + " AND "
		cQrySF1 += "SF1.D_E_L_E_T_ = ' ' "
		cQrySF1 += "ORDER BY " + SqlOrder(SF1->(IndexKey(2)))

		cQrySF1 := ChangeQuery(cQrySF1)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQrySF1),cAlias2,.T.,.T.)

		For nX := 1 To Len(aStruSF1)
			If aStruSF1[nX,2 ]== "N"
				TcSetField(cAlias2,aStruSF1[nX,1],aStruSF1[nX,2],aStruSF1[nX,3],aStruSF1[nX,4])
			EndIf
		Next nX

		If !(cAlias2)->(Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria arquivo de dados temporário ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTempTab  := CriaTrab(Nil,.F.)
			COPY TO &cTempTab
			Iif(Select(cAlias2)>0,(cAlias2)->(dbCloseArea()),Nil)
			dbUseArea(.T.,,cTempTab,cAlias2,.T.,.T.)
			cArqIdx   := cTempTab+OrdBagExt()
			cChaveInd := "F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC"
			dbCreateIndex(cArqIdx,cChaveInd,{||&cChaveind},.F.)
			cTempTab  := cTempTab+GetDbExtension()
			(cAlias2)->(dbSetIndex(cArqIdx))
			aAdd(aRet,cTempTab)
			aAdd(aRet,cArqIdx)
		EndIf
	EndIf
#ELSE
	Local aRet := {.F.}
#ENDIF

Return aRet

/*
±±ºPrograma  ³ VldUUID     ºAutor  ³Laura Medina        º Data ³  01/07/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validaciones del campo de UUID, en el modulo de Factura de    º±±
±±º          ³ entrada.                                                      º±±*/

Function VldUUID()
Local _aArea  	:= GetArea()
Local lRet		:= .T.
DBSELECTAREA("SF1")
SF1->(DBSETORDER(RETORDEM("SF1","F1_FILIAL+F1_UUID"))) //F1_FILIAL+FI_UUID
If  SF1->(DbSeek(XFILIAL("SF1")+ M->F1_UUID)) .And. !Empty(M->F1_UUID)//verifica que la Pre-Factura no exista en la tabal SF1
	MsgStop("El Folio Fiscal ya se utilizó en la factura "+Alltrim(SF1->F1_DOC)+" "+Alltrim(SF1->F1_SERIE)+", Proveedor "+Alltrim(SA2->A2_COD)+" "+Alltrim(SA2->A2_LOJA))
	lRet		:= .F.
Endif
If  (lRet .And. !Empty(M->F1_UUID)) .And. Alltrim(SA2->A2_CGC) != Alltrim(_cRFC)
	MsgStop("El RFC del Proveedor "+Alltrim(SA2->A2_COD)+" "+Alltrim(SA2->A2_LOJA)+" no coincide con el RFC del documento XML, RFC: "+Alltrim(_cRFC))
	lRet		:= .F.
Endif
If lRet .And. Empty(M->F1_UUID)
	M->F1_FECTIMB	:= CTOD("//")
	M->F1_TIMBRE	:= SPACE(TAMSX3("F1_TIMBRE")[1])
	cPathXML        := SPACE(TAMSX3("F1_RUTDOC")[1])
Endif

RestArea( _aArea )
Return lRet

/*
±±ºPrograma  ³ VldWhen     ºAutor  ³Laura Medina        º Data ³  01/07/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Para permitir edita el Folio Fiscal/Timbre y Fecha            º±±*/
Function VldWhen()
Local _aArea	:= GetArea()
Local lRet 		:= .T.
If  Empty(M->F1_FORNECE) .OR. Empty(M->F1_LOJA)
	//MsgStop("Es necesario seleccionar el Proveedor/Tienda")
	lRet := .F.
Endif
RestArea( _aArea )
Return lRet

/*
±±ºPrograma  ³ F3_UUID     ºAutor  ³Laura Medina        º Data ³  01/07/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consulta especifica para los Folios Fiscales.                 º±±*/
Function F3_UUID()
Local _aArea	:= GetArea()
Local _cTipo	:= "Arquivos XML|*.XML"
Local cFName    := ""
Private _oXML	:= NIL	// XML que sera parseado
Private cXMLPro := SuperGetMV("MV_XMLPRO",.F.,"")
Private cPathSrv:= ""

_cArq := cGetFile(_cTipo,"Selecione el arquivo XML:",0,"",.F.,GETF_LOCALHARD + GETF_LOCALFLOPPY + GETF_NETWORKDRIVE,.T.,.T.)

If  Empty(_cArq)
	MsgStop("Archivo no seleccionado!")
	Return(.F.)
Else
	cFName   := ALLTRIM(Substr(_cArq,rat("\",_cArq) + 1))   //Obtener solo el nombre del archivo  (xxx.XML)
	cPathSrv := cXMLPro+"\"+cFName
	If  !File(cPathSrv)
		If __CopyFile(_cArq, cPathSrv)
		 	LeerXML() //Función para obtener el UUID, Timbre y Fecha Timbrado
			fErase(cPathSrv) //Eliminar el archivo de la ruta del servidor
		Else
			MsgStop("Falla en la copia del archivo XML para el RootPath de Protheus!")
			Return(.F.)
		Endif
	Else
		LeerXML() //Función para obtener el UUID, Timbre y Fecha Timbrado (cuando ya ha sido usado)
	Endif
EndIf
RestArea( _aArea )
Return( .T. )

/*
±±ºPrograma  ³ LeerXML     ºAutor  ³Laura Medina        º Data ³  02/07/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Lee el archivo XML para obtener la informacion                º±±*/
Static Function LeerXML()
Local _cErrMsg := ""
Local _cWrnMsg := ""
Local _cUUID   := ""	// UUID
Local _cCert   := ""	// Certificado
Local _dFchTim := ""	// Fecha timbrado
Local lRet     := .T.	// Nodo invalido
Local nCar 	 := 0
Local aCarEsp  := {}

_cRFC 		:= ""	// RFC Proveedor
cPathXML 	:= ""   // Path XML (local)
_oXml 		:= XmlParserFile( cPathSrv, "_", @_cErrMsg, @_cWrnMsg )

Aadd(aCarEsp,{"&","&amp;"})
Aadd(aCarEsp,{"&","&#38;"})


If  (_oXml == NIL ) .Or. (!Empty(_cErrMsg) .or. !Empty(_cWrnMsg) )
	MsgStop("El documento XML es invalido, verifique!")
	Return(.F.)
Else
	If !Type("_oXml:_CFDI_COMPROBANTE") == "U"
		If 	!Type("_oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL") == "U"
			If !Type("_oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID") == "U"
				_cUUID := _oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_UUID:TEXT   //Obtener UUID
			Else
				lRet := .F.
			EndIf
			If !Type("_oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT") == "U"
				_cCert := _oXML:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_NOCERTIFICADOSAT:TEXT  //Obtener Certificado
			Else
				lRet := .F.
			EndIf
			If !Type("_oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO") == "U"
				_dFchTim:= _oXml:_CFDI_COMPROBANTE:_CFDI_COMPLEMENTO:_TFD_TIMBREFISCALDIGITAL:_FECHATIMBRADO:TEXT     //Obtener Fecha Timbrado
				_dFchTim:= IIF(!Empty(_dFchTim),Ctod(substr(_dFchTim,9,2)+'/'+substr(_dFchTim,6,2)+'/'+substr(_dFchTim,3,2)),CTOD("//"))
			Else
				lRet := .F.
			EndIf
		Else
			lRet := .F.
		EndIf
		If !Type("_oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR") == "U"
			If !Type("_oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR:_RFC") == "U"
				_cRFC := _oXml:_CFDI_COMPROBANTE:_CFDI_EMISOR:_RFC:TEXT  //RFC Emisor

				For nCar := 1 To Len(aCarEsp)
             		_cRFC:= StrTran(_cRFC, aCarEsp[nCar,2] , aCarEsp[nCar,1] )
              Next
			EndIf
		Else
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf
EndIf
If  lRet
	M->F1_UUID   	:= _cUUID
	M->F1_FECTIMB	:= _dFchTim
	M->F1_TIMBRE	:= _cCert
	cPathXML        := SUBSTR(cPathSrv,1,RAT(".XML",UPPER(cPathSrv))-1)
Else
	MsgStop("El XML no tiene la estructura necesaria para obtener los datos!")
Endif
Return(lRet)

/*
±±ºPrograma  ³ copyXML     ºAutor  ³Laura Medina        º Data ³  06/07/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Copia el NF-XML a la carpeta de procesados                    º±±*/
Function copyXML()
Local cPDFo   := ""
Local cPDFd   := ""

If __CopyFile(_cArq,cPathXML+".XML")
	cPDFo := Substr(_cArq,1,rat(".",_cArq)) +"pdf"
	cPDFd := cPathXML + "." +"pdf"
	IF FILE(cPDFo) // Si existe la factura en pdf, se mueve a la ruta definida junto con el xml
		If File(cPDFd)
			Ferase(cPDFd)
		EndIF
		__CopyFile(cPDFo,cPDFd)
	Endif
Else
	MsgStop("Falla en la copia del archivo XML para el RootPath de Protheus!")
	Return(.F.)
EndIf

Return (.T.)

/*
±±ºPrograma  ³ AtuLotEnd   ºAutor  ³ Materiais          º Data ³  25/11/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o Lote / Endereco no Remito                          º±±*/
Function AtuLotEnd()

Local aAreaSD2		:= SD2->(GetArea())
Local aAreaSD5		:= SD5->(GetArea())

If Rastro(SD2->D2_COD) .And. Empty(SD2->D2_LOTECTL)
	SD5->(dbSetOrder(3))
	If SD5->(MsSeek(xFilial("SD5")+SD2->D2_NUMSEQ, .F.))
		Reclock("SD2",.F.)
		SD2->D2_LOTECTL := SD5->D5_LOTECTL
		SD2->D2_NUMLOTE := SD5->D5_NUMLOTE
		SD2->(MsUnlock())
	EndIf
EndIf

RestArea(aAreaSD5)
RestArea(aAreaSD2)

Return

/*
±±ºPrograma  ³ fBoxCPERNC  ºAutor  ³ Raul Ortiz         º Data ³  11/01/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna Combo para Perc. FC/NC de Estado vs Ing. Brutos       º±±*/
Function fBoxCPERNC(cIdi)
Local cOpcBox := ""

	If cIdi = "E"
		cOpcBox += ( "1=Siempre;"									)
		cOpcBox += ( "2=Dev. Total;"								)
		cOpcBox += ( "3=FC/NC Mismo Periodo;"						)
		cOpcBox += ( "4= Dev. Total y FC/NC Mismo Per.;"			)
		cOpcBox += ( "5=No Calcula;"								)
		cOpcBox += ( "6=Importe Máximo;"							)
		cOpcBox += ( "7=FC/NC Misma Quincena;"						)
		cOpcBox += ( "8=FC/NC Misma Quincena Dev. Total;"		)
		cOpcBox += ( "9=FC/NC Dentro 3 meses;"						)
		cOpcBox += ( "0=FC/NC Dentro 3 meses Dev. Total"			)
	ElseIf cIdi = "P"
		cOpcBox += ( "1=Sempe;"										)
		cOpcBox += ( "2=Dev. Total;"								)
		cOpcBox += ( "3=FC/NC Mesmo Periodo;"						)
		cOpcBox += ( "4= Dev. Total e FC/NC Mesmo Per.;"			)
		cOpcBox += ( "5=Nao Calcula;"								)
		cOpcBox += ( "6=Importe Máximo;"							)
		cOpcBox += ( "7=FC/NC Misma Quincena;"						)
		cOpcBox += ( "8=FC/NC Misma Quincena Dev. Total;"		)
		cOpcBox += ( "9=FC/NC Dentro 3 meses;"						)
		cOpcBox += ( "0=FC/NC Dentro 3 meses Dev. Total"			)
	ElseIf cIdi = "I"
		cOpcBox += ( "1=Always;"										)
		cOpcBox += ( "2=Total Ret.;"								)
		cOpcBox += ( "3=Same Period FC/NC;"						)
		cOpcBox += ( "4= Total Ret. and Same Per.FC/NC;"			)
		cOpcBox += ( "5=Does Not Calculate;"						)
		cOpcBox += ( "6=Importe Máximo;"							)
		cOpcBox += ( "7=FC/NC Misma Quincena;"						)
		cOpcBox += ( "8=FC/NC Misma Quincena Dev. Total;"		)
		cOpcBox += ( "9=FC/NC Dentro 3 meses;"						)
		cOpcBox += ( "0=FC/NC Dentro 3 meses Dev. Total"			)
	Endif

Return( cOpcBox )

/*
±±³Fun‡…o    ³ ValidaVig   ³ Autor ³ Raul Ortiz         ³ Data ³12.01.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida la vigencia de 3 meses de una NF                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ M100XIBP/M460XIBP/M100XIB2/M460XIB2                        ³±±*/
Function ValidaVig(dFechaO,dFechaV)
Local aDias := {31,28,31,30,31,30,31,31,30,31,30,31}
Local nMes := Month(dFechaO)
Local nMesD := nMes + 2
Local nDias := 0
Local nMesAux := 0
Local nAnio := Year(dFechaO)
Local nAnioAux := 0
Local lRet := .F.
Local dFechaAux := CTOD("//")

	For nMes:= nMes to nMesD
		If nMes > 12
			nMesAux := nMes - 12
			nAnioAux := nAnio + 1
		Else
			nMesAux := nMes
			nAnioAux := nAnio
		EndIf

		If nMesAux == 2
			If Mod(nAnioAux,4) == 0
				If Mod(nAnioAux,100) == 0
					If Mod(nAnioAux,400) == 0
						nDias += 29
					Else
						nDias += aDias[nMesAux]
					EndIf
				Else
					nDias += 29
				EndIf
			Else
				nDias += aDias[nMesAux]
			EndIf
		Else
			nDias += aDias[nMesAux]
		EndIf
	Next

	dFechaAux := dFechaO + nDias

	If dFechaV >= dFechaO .and. dFechaV < dFechaAux
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a410VldPMS

Rotina para validar as colunas do browse de itens na nota de saída.
Colunas de Projeto, EDT e Tarefa referentes ao sigapms

@param cD2_PROJPMS - projeto a ser validado
@param cD2_EDTPMS  - codigo da EDT a ser validada
@param cD2_TASKPMS - codigo da tarefa a ser validada

@return lógico

@author William Pianheri
@since 01/02/2016
/*/
//-------------------------------------------------------------------
Function a467VldPMS( cD2_PROJPMS ,cD2_EDTPMS ,cD2_TASKPMS)
Local lOk   := .F.
Local aArea := GetArea()

If Empty(cD2_PROJPMS)
    //nao esta amarrado ao projeto
    lOk := .T.
Else
	dbSelectArea('AF8')
    AF8->(dbSetOrder(1))
    If AF8->(dbSeek(xFilial("AF8")+cD2_PROJPMS ))

        Do Case
            Case (!Empty(cD2_EDTPMS) .AND. !Empty(cD2_TASKPMS))
                //EDT e Tarefa preenchidas
                HELP("   ",1,"VLDPMSFAT",,STR0136 + CRLF + STR0137 ,1) //"Não pode existir referência do Código da" " EDT e Codigo da Tarefa no mesmo item."

            Case (Empty(cD2_EDTPMS) .AND. Empty(cD2_TASKPMS))
                //EDT e Tarefa não preenchidas
                HELP("   ",1,"VLDTSKEXIST",,STR0138 ,1) //"O item de venda não pode estar amarrado unicamente a um projeto!"

            Case !Empty(cD2_EDTPMS)
                //EDT preenchida
                dbSelectArea('AFC')
                AFC->(DbSetOrder(1))
                If AFC->(DbSeek(xFilial("AFC")+AF8->AF8_PROJET+AF8->AF8_REVISA+cD2_EDTPMS ))
                    // a EDT eh faturavel
                    If AFC->AFC_FATURA=="1"
                        lOk := .T.
                    Else
                        HELP("   ",1,"VLDEDTFAT",,STR0139,1) //"Esta EDT nao tem permissao para ser faturada."
                    EndIf
                Else
                    HELP("   ",1,"VLDEDTEXIST",,STR0140 ,1) //"O Código da EDT informado não existe."
                EndIf

            Case !Empty(cD2_TASKPMS)
                //Tarefa preenchida
                dbSelectArea('AF9')
                AF9->(dbSetOrder(1))
                If AF9->(dbSeek(xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA+cD2_TASKPMS ))
                    // a TAREFA eh faturavel
                    If AF9->AF9_FATURA=="1"
                        lOk := .T.
                    Else
                        HELP("   ",1,"VLDTSKRFAT",,STR0141,1) //"Esta tarefa nao tem permissao para ser faturada."
                    EndIf
                Else
                    HELP("   ",1,"VLDTSKEXIST",,STR0142 ,1) //"O Código de Tarefa informado não existe."
                EndIf
        EndCase

    Else
        //O projeto nao existe
        HELP("   ",1,"VLDPRJEXIST",,STR0143 ,1) //"O Código de Projeto informado não existe."
    EndIf
EndIf

RestArea( aArea )

Return( lOk )

/*
±±³Fun‡…o    ³LxTESAutoCOL³ Autor ³ Marco Augusto Glz. R. ³ Data ³10/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Automatiza el uso de TES y CF en Compras y Facturacion. (COL)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ LxTESAutoCOL(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo de cliente o proveedor                        ³±±
±±³          ³ ExpC2 = Codigo de Tienda                                     ³±±
±±³          ³ ExpC3 = Codigo de Producto                                   ³±±
±±³          ³ ExpC4 = Identifica el retorno, ya sea TES o CF               ³±±
±±³          ³ ExpC5 = Identifica la tabla a utilizar, la cual es SD1 o SD2 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ cTES = Tipo de Entrada o Salida                              ³±±
±±³          ³ cCodFisc = Codigo Fiscal                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ En campos C6_PRODUTO, C7_PRODUTO, D1_COD y D2_COD            ³±±
*/
Function LxTESAutoCOL(cClieProve, cTienda, cProducto, cTipo, cMovimiento)

Local cOrigClien	:= ""
Local cOrigProve	:= ""
Local cRegiClien	:= ""
Local cRegiProve	:= ""

Local cFilSA1		:= ""
Local cFilSA2		:= ""
Local cFilSB1		:= xFilial("SB1")

Local cTES			:= ""
Local cCodFisc		:= ""

default cClieProve	:= ""
default cTienda		:= ""
default cProducto	:= ""
default cTipo		:= ""
default cMovimiento	:= ""

/* Descripcion de Rutinas:
 *
 * MATA410	-> Pedido de Venta/Salida
 * MATA467N	-> Factura de Venta/Salida
 * MATA462N	-> Remision de Venta/Salida
 * MATA465N	-> Nota de Debito/Credito Clientes (Ventas)
 * MATA121	-> Pedido de Compra/Entrada
 * MATA101N	-> Factura de Compra/Entrada
 * MATA102N	-> Remision de Compra/Entrada
 * MATA466N	-> Nota de Debito/Credito Proveedores (Compras)
 *
 */

If FunName() == 'MATA410' // Si se accede desde la rutina Pedido de Venta/Salida
	cFilSA1 := xFilial("SA1")
	If cTipo == "TES"
		cOrigClien	:= Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_EST") // Obtiene el Origen del cliente
		If cOrigClien == 'EX' // Si el cliente es Extranjero
			cTES := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_TS") //TES para venta a Clientes del Extranjero
		Else
			cRegiClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_TPESSOA") // Obtiene el Regimen del Cliente
			If cRegiClien == '1' // Si es Regimen Comun
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS") // TES para Regimen Comun
			ElseIf cRegiClien == '2' // Si es Regimen Simplificado
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS2") //TES para Regimen Simplificado
			EndIf
		EndIf
		Return cTES // Retorna TES de Pedido de Venta/Salida
	EndIf
	If cTipo == "CF"
		cRegiClien := IIF(Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_DECLAR") == "D", "D", "N") // Se valida el Regimen del Cliente
		If cRegiClien == 'D' // Si es Declarante
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO3") //Codigo Fiscal para Declarantes
		Else
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO4") //Codigo Fiscal para No Declarantes
		EndIf
		Return cCodFisc // Retorna CF de Pedido de Venta/Salida
	EndIf
EndIf

If FunName() == "MATA467N" // Si se accede desde la rutina Factura de Venta/Salida
	cFilSA1 := xFilial("SA1")
	If cTipo == "TES"
		cOrigClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_EST") // Obtiene el Origen del Cliente
		If cOrigClien == 'EX' // Si el cliente es Extranjero
			cTES := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda,"A1_TS") //TES para venta a Clientes del Extranjero
		Else
			cRegiClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_TPESSOA") // Obtiene el Regimen del Cliente
			If cRegiClien == '1' // Si es Regimen Comun
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS") // TES para Regimen Comun
			ElseIf cRegiClien == '2' // Si es Regimen Simplificado
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS2") //TES para Regimen Simplificado
			EndIf
		EndIf
		Return cTES // Retorna TES de Factura de Compra/Entrada
	EndIf
	If cTipo == "CF"
		cRegiClien := IIF(Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_DECLAR") == "D", "D", "N") // Se valida el Regimen del Cliente
		If cRegiClien == 'D' // Si es Declarante
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO3") //Codigo Fiscal para Declarantes
		Else
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO4") //Codigo Fiscal para No Declarantes
		EndIf
		Return cCodFisc // Retorna CF de Factura de Compra/Entrada
	EndIf
EndIf

If FunName() == 'MATA462N' // Si se accede desde la rutina Remision de Venta/Salida
	cFilSA1 := xFilial("SA1")
	If cTipo == 'TES'
		cOrigClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_EST") // Obtiene el Origen del Cliente
		If cOrigClien == 'EX' // Si el cliente es Extranjero
			cTES := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda,"A1_TS") //TES para venta a Clientes del Extranjero
		Else
			cRegiClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_TPESSOA") // Obtiene el Regimen del Cliente
			If cRegiClien == '1' // Si es Regimen Comun
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS") // TES para Regimen Comun
			ElseIf cRegiClien == '2' // Si es Regimen Simplificado
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS2") //TES para Regimen Simplificado
			EndIf
		EndIf
		Return cTES // Retorna TES
	EndIf
	If cTipo == 'CF'
		cRegiClien := IIF(Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_DECLAR") == "D", "D", "N") // Se valida el Regimen del Cliente
	    If cRegiClien == 'D' // Si es Declarante
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO3") //Codigo Fiscal para Declarantes
		Else
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO4") //Codigo Fiscal para No Declarantes
		EndIf
		Return cCodFisc // Retorna CF
	EndIf
EndIf

If FunName() == 'MATA465N' // Si se accede desde la rutina Nota de Debito/Credito Clientes (Ventas)
	cFilSA1 := xFilial("SA1")
	If cMovimiento == 'SD1' // Credito
		If cTipo == 'TES'
			cOrigClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_EST") // Obtiene el Origen del Cliente
			If cOrigClien == 'EX' // Si el cliente es Extranjero
				cTES := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda,"A1_TE") //TES para venta a Clientes del Extranjero
			Else
				cRegiClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_TPESSOA") // Obtiene el Regimen del Cliente
				If cRegiClien == '1' // Si es Regimen Comun
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE") // TES para Regimen Comun
				ElseIf cRegiClien == '2' // Si es Regimen Simplificado
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE2") //TES para Regimen Simplificado
				EndIf
			EndIf
			Return cTES
		EndIf
		If cTipo == 'CF'
			cRegiClien := IIF(Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_DECLAR") == "D", "D", "N") // Se valida el Regimen del Cliente
			If cRegiClien == 'D' // Si es Declarante
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO") //Codigo Fiscal para Declarantes
			Else
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO2") //Codigo Fiscal para No Declarantes
			EndIf
			Return cCodFisc // Retorna CF
		EndIf
	EndIf
	If cMovimiento == 'SD2' // Debito
		If cTipo == 'TES'
			cOrigClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_EST") // Obtiene el Origen del Cliente
			If cOrigClien == 'EX' // Si el cliente es Extranjero
				cTES := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda,"A1_TS") //TES para venta a Clientes del Extranjero
			Else
				cRegiClien := Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_TPESSOA") // Obtiene el Regimen del Cliente
				If cRegiClien == '1' // Si es Regimen Comun
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS") // TES para Regimen Comun
				ElseIf cRegiClien == '2' // Si es Regimen Simplificado
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS2") //TES para Regimen Simplificado
				EndIf
			EndIf
			Return cTES
		EndIf
		If cTipo == 'CF'
			cRegiClien := IIF(Posicione("SA1", 1, cFilSA1 + cClieProve + cTienda, "A1_DECLAR") == "D", "D", "N") // Se valida el Regimen del Cliente
		    If cRegiClien == 'D' // Si es Declarante
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO3") //Codigo Fiscal para Declarantes
			Else
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO4") //Codigo Fiscal para No Declarantes
			EndIf
			Return cCodFisc // Retorna CF
		EndIf
	EndIf
EndIf

If FunName() == "MATA121" // Si se accede desde la rutina Pedido de Compra/Entrada
	cFilSA2 := xFilial("SA2")
	If cTipo == "TES"
		cOrigProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_EST") // Se obtiene el Origen del Proveedor
		If cOrigProve == 'EX' // Si el Proveedor es Extranjero
			cTES := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda,"A2_TE") //TES para venta a Proveedores del Extranjero
		Else
			cRegiProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_TPESSOA") // Se obtiene el Regimen del Proveedor
			If cRegiProve == '1' // Si es Regimen Comun
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE") // TES para Regimen Comun
			ElseIf cRegiProve == '2' // Si es Regimen Simplificado
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE2") // TES para Regimen Simplificado
			EndIf
		EndIf
		Return cTES // Retorna TES de Pedido de Compra/Entrada
	EndIf
EndIf

If FunName() == "MATA101N" // Si se accede desde la rutina Factura de Compra/Entrada
	cFilSA2 := xFilial("SA2")
	If cTipo == "TES"
		cOrigProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_EST") // Se obtiene el Origen del Proveedor
		If cOrigProve == 'EX' // Si el Proveedor es Extranjero
			cTES := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_TE") //TES para venta a Proveedores del Extranjero
		Else
			cRegiProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_TPESSOA") // Se obtiene el Regimen del Proveedor
			If cRegiProve == '1' // Si es Regimen Comun
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE") // TES para Regimen Comun
			ElseIf cRegiProve == '2' // Si es Regimen Simplificado
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE2") // TES para Regimen Simplificado
			EndIf
		EndIf
		Return cTES // Retorna TES de Factura de Compra/Entrada
	EndIf
	If cTipo == "CF"
		cRegiProve := IIF(Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_DECLAR") == "D", "D", "N") // Se valida el Regimen del Proveedor
		If cRegiProve == 'D' // Si es Declarante
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO") //Codigo Fiscal para Declarantes
		Else
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO2") //Codigo Fiscal para No Declarantes
		EndIf
		Return cCodFisc // Retorna CF
	EndIf
EndIf

If FunName() == 'MATA102N' // Si se accede a la rutina Remision de Compra/Entrada
	cFilSA2 := xFilial("SA2")
	If cTipo == 'TES'
		cOrigProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_EST") // Se obtiene el Origen del Proveedor
		If cOrigProve == 'EX' // Si el Proveedor es Extranjero
			cTES := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda,"A2_TE") //TES para venta a Proveedores del Extranjero
		Else
			cRegiProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_TPESSOA") // Se obtiene el Regimen del Proveedor
			If cRegiProve == '1' // Si es Regimen Comun
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE") // TES para Regimen Comun
			ElseIf cRegiProve == '2' // Si es Regimen Simplificado
				cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE2") // TES para Regimen Simplificado
			EndIf
		EndIf
		Return cTES // Retorna TES
	EndIf
	If cTipo == 'CF'
		cRegiProve := IIF(Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_DECLAR") == "D", "D", "N") // Se valida el Regimen del Proveedor
		If cRegiProve == 'D' // Si es Declarante
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO") //Codigo Fiscal para Declarantes
		Else
			cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO2") //Codigo Fiscal para No Declarantes
		EndIf
		Return cCodFisc // Retorna CF
	EndIf
EndIf

If FunName() == 'MATA466N' // Si se accede desde la rutina Nota de Credito/Debito Proveedor (Compras)
	cFilSA2 := xFilial("SA2")
	If cMovimiento == 'SD1' // Debito
		If cTipo == 'TES'
			cOrigProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_EST") // Se obtiene el Origen del Proveedor
			If cOrigProve == 'EX' // Si el Proveedor es Extranjero
				cTES := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda,"A2_TE") //TES para venta a Proveedores del Extranjero
			Else
				cRegiProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_TPESSOA") // Se obtiene el Regimen del Proveedor
				If cRegiProve == '1' // Si es Regimen Comun
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE") // TES para Regimen Comun
				ElseIf cRegiProve == '2' // Si es Regimen Simplificado
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TE2") // TES para Regimen Simplificado
				EndIf
			EndIf
			Return cTES // Retorna TES
		EndIf
		If cTipo == 'CF'
			cRegiProve := IIF(Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_DECLAR") == "D", "D", "N") // Se valida el Regimen del Proveedor
			If cRegiProve == 'D' // Si es Declarante
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO") //Codigo Fiscal para Declarantes
			Else
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO2") //Codigo Fiscal para No Declarantes
			EndIf
			Return cCodFisc // Retorna CF
		EndIf
	EndIf
	If cMovimiento == 'SD2' // Credito
		If cTipo == 'TES'
			cOrigProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_EST") // Se obtiene el Origen del Proveedor
			If cOrigProve == 'EX' // Si el Proveedor es Extranjero
				cTES := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda,"A2_TS") //TES para venta a Proveedores del Extranjero
			Else
				cRegiProve := Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_TPESSOA") // Se obtiene el Regimen del Proveedor
		 		If cRegiProve == '1' // Si es Regimen Comun
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS") // TES para Regimen Comun
				ElseIf cRegiProve == '2' // Si es Regimen Simplificado
					cTES := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_TS2") // TES para Regimen Simplificado
				EndIf
			EndIf
			Return cTES // Retorna TES de Nota de Credito de Proveedor
		EndIf
		If cTipo == 'CF'
			cRegiProve := IIF(Posicione("SA2", 1, cFilSA2 + cClieProve + cTienda, "A2_DECLAR") == "D", "D", "N") // Se valida el Regimen del Proveedor
			If cRegiProve == 'D' // Si es Declarante
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO3") //Codigo Fiscal para Declarantes
			Else
				cCodFisc := Posicione("SB1", 1, cFilSB1 + cProducto, "B1_CFO4") //Codigo Fiscal para No Declarantes
			EndIf
			Return cCodFisc // Retorna CF
		EndIf
	EndIf
EndIf

Return

/*/{Protheus.doc} VldNFApoc()

Validar si el cliente o proveedor pertenece al padrón de facturas apócrifas

@param cTipContr - Tabla de Clientes o Proveedores
@author Luis Samaniego
@since 09/05/2016
/*/
Function VldNFApoc(cTipContr,cTblSF)
Local cCpoVar := ReadVar()
Local cContrib := ""

	If ("_LOJA" $ cCpoVar)
		If cTblSF == "SF1"
			cContrib := Alltrim(M->F1_FORNECE)
		Else
			cContrib := Alltrim(M->F2_CLIENTE)
		EndIf
	Else
		cContrib :=  Alltrim(&cCpoVar)
	EndIf

	If cContrib <> cFactApoc
		If cTipContr == "SA1"
			If SA1->A1_SITUACA == "4"
				MSGINFO(STR0145, STR0146 )
			EndIf
		ElseIf cTipContr == "SA2"
			If SA2->A2_SITUACA == "4"
				MSGINFO(STR0145, STR0146 )
			EndIf
		EndIf
		If cTblSF == "SF1"
			If Alltrim(M->F1_LOJA) != ""
				cFactApoc := cContrib
			EndIf
		Else
			If Alltrim(M->F2_LOJA) != ""
				cFactApoc := cContrib
			EndIf
		EndIf
	EndIf
Return

/*/{Protheus.doc} ValTipoOpe(nTipo)
Valida que para establecer un tipo de operación exista un cliente ya seleccionado y que dicho cliente cuente con el campo A1_IDFIS diferente de vacío.
@author Roberto González
@since 17/06/2016
/*/
Function ValTipoOpe(nTipo)
	If nTipo == 1 //Para notas de credito (NCC)
		If Empty(Alltrim(M->F1_FORNECE))
			MSGINFO(STR0147)
			M->F1_TIPOPE := ""
			Return .T.
		Else
			DBSelectArea("SA1")
			DBSetOrder(RetOrdem("SA1","A1_FILIAL+A1_COD+A1_LOJA"))
			If SA1->(DBSeek(xFilial("SA1") + M->F1_FORNECE + M->F1_LOJA))
				If Empty(SA1->A1_IDFIS)
					MSGINFO(STR0148)
					M->F1_TIPOPE := ""
					Return .T.	
				EndIf 
			EndIf
		EndIf
	ElseIf nTipo == 3 //Para Pedidos de Venta 
		If Empty(Alltrim(M->C5_CLIENTE))
			MSGINFO(STR0147)
			M->C5_TIPOPE := ""
			Return .T.
		Else
			DBSelectArea("SA1")
			DBSetOrder(RetOrdem("SA1","A1_FILIAL+A1_COD+A1_LOJA"))
			If SA1->(DBSeek(xFilial("SA1") + M->C5_CLIENTE + M->C5_LOJACLI))
				If Empty(SA1->A1_IDFIS)
					MSGINFO(STR0148)
					M->C5_TIPOPE := ""
					Return .T.	
				EndIf 
			EndIf
		EndIf	
	Else
		If Empty(Alltrim(M->F2_CLIENTE))
			MSGINFO(STR0149)
			M->F2_TIPOPE := ""
			Return .T.
		Else
			DBSelectArea("SA1")
			DBSetOrder(RetOrdem("SA1","A1_FILIAL+A1_COD+A1_LOJA"))
			If SA1->(DBSeek(xFilial("SA1") + M->F2_CLIENTE + M->F2_LOJA))
				If Empty(SA1->A1_IDFIS)
					MSGINFO(STR0150)
					M->F2_TIPOPE := ""
					Return .T.	
				EndIf 
			EndIf
		EndIf
	EndIf
Return .T.

/*/{Protheus.doc} ValCmObCE(nTipo)
Valida si los campos obligatorios para el comercio exterior. Cabecera y líneas.
@author Roberto González
@since 20/06/2016
/*/
Function ValCmObCE(nTipoNf, nLinha, aDadosI, aDadosD)
	Local nSumaUSDLin := 0
	Local nContDatA := 0
	Local nI
	Local nX
	Local cCampo
	Local nCanAdu
	Local nUsdAdu
	Local nFracca
	Local nTipoD
	
	If nTipoNf == "SF2"
		nTipoNf := "M->F2_"
		nTipoD := "D2_"
	Else
		nTipoNf := "M->F1_"
		nTipoD := "D1_"
	EndIf
	
	For nX := 1 To Len(aDadosI)
		cCampo := AllTrim(aDadosI[nx])
		Do Case
			Case cCampo == nTipoD + "CANADU"
				nCanAdu := nX
			Case cCampo == nTipoD + "USDADU"
				nUsdAdu := nX
			Case cCampo == nTipoD + "FRACCA"
				nFracca := nX
		EndCase
	Next nx
	
	If Empty(&(nTipoNf+"TIPOPE")) .And. (!Empty(&(nTipoNf+"CVEPED")) .Or. !Empty(&(nTipoNf+"CERORI")) .Or. !Empty(&(nTipoNf+"NUMCER")) .Or. !Empty(&(nTipoNf+"EXPCONF")) .Or. !Empty(&(nTipoNf+"INCOTER")) .Or. !Empty(&(nTipoNf+"SUBDIV")) .Or. !Empty(&(nTipoNf+"OBSERV")) .Or. !Empty(&(nTipoNf+"TCUSD")) .Or. !Empty(&(nTipoNf+"TOTUSD")))
		MSGINFO(STR0151)
		Return .F.
	EndIf
	
	If !Empty(&(nTipoNf+"TIPOPE"))
		If &(nTipoNf+"TIPOPE") == "A"
			If !Empty(&(nTipoNf+"CVEPED")) .Or. !Empty(&(nTipoNf+"CERORI")) .Or. !Empty(&(nTipoNf+"NUMCER")) .Or. !Empty(&(nTipoNf+"EXPCONF")) .Or. !Empty(&(nTipoNf+"INCOTER")) .Or. !Empty(&(nTipoNf+"SUBDIV")) .Or. !Empty(&(nTipoNf+"TCUSD")) .Or. !Empty(&(nTipoNf+"TOTUSD"))  
				MSGINFO(STR0152 + CRLF + STR0153 + CRLF + STR0154 + CRLF + STR0155 + CRLF + STR0156 + CRLF + STR0157 + CRLF +;
				STR0158 + CRLF + STR0159 + CRLF + STR0160 + CRLF + STR0161)
				Return .F.
			EndIf
		ElseIf &(nTipoNf+"TIPOPE") $ "1|2"
			If Empty(&(nTipoNf+"CVEPED")) .Or. Empty(&(nTipoNf+"CERORI")) .Or. Empty(&(nTipoNf+"INCOTER")) .Or. Empty(&(nTipoNf+"SUBDIV")) .Or. Empty(&(nTipoNf+"TCUSD")) .Or. Empty(&(nTipoNf+"TOTUSD"))
				MSGINFO(STR0162 + CRLF + STR0153 + CRLF + STR0154 + CRLF + STR0157 + CRLF + STR0158 + CRLF + STR0159 + CRLF +;
				STR0160 + CRLF + STR0161)
				Return .F.
			EndIf
		EndIf
	EndIf
	
	If &(nTipoNf+"CERORI") == "1" .And. Empty(&(nTipoNf+"NUMCER"))
		MSGINFO(STR0163)
		Return .F.
	EndIf
	
	If &(nTipoNf+"CERORI") == "0" .And. !Empty(&(nTipoNf+"NUMCER"))
		MSGINFO(STR0164)
		Return .F.
	EndIf
	
	nI := 0 //Varrendo todos os itens
	For nI := 1 to IIf(nLinha>0,nLinha,Len(aDadosD))
		If !Empty(aDadosD[nI][nCanAdu])
			nSumaUSDLin += aDadosD[nI][nUsdAdu]
			nContDatA += 1
		EndIf
	Next nI
		
	If nContDatA != 0 .And. nContDatA != nLinha
		MSGINFO(STR0165)
		Return .F.
	EndIf
	
	If (Abs(nSumaUSDLin - &(nTipoNf+"TOTUSD")) > 0.01) .And. nSumaUSDLin != 0 
		MSGINFO(STR0166)
		Return .F.
	EndIf
	
Return .T.

/*/{Protheus.doc} ValLinCO(nTipo)
Valida si los campos obligatorios para el comercio exterior. Líneas
@author Roberto González
@since 20/06/2016
/*/
Function ValLinCO(nTipoNF, nCanAdu, nUniAdu, nValAdu, nUsdAdu, aDadosI, nLinha, nFracca)
	If !Empty(aDadosI[nLinha][nCanAdu])
		If Empty(aDadosI[nLinha][nUniAdu])
			MSGINFO(STR0167)
			Return .F.
		EndIf
		
		If aDadosI[nLinha][nUniAdu] == "99"
			If !Empty(aDadosI[nLinha][nFracca])
				MSGINFO(STR0168)
				Return .F.
			EndIf
			If aDadosI[nLinha][nUsdAdu] > 0
				MSGINFO(STR0169)
				Return .F.
			EndIf
		Else
			If aDadosI[nLinha][nValAdu] <= 0 
				MSGINFO(STR0170)
				Return .F.
			EndIf
			If (Abs(Round((aDadosI[nLinha][nValAdu] * aDadosI[nLinha][nCanAdu]),2) - aDadosI[nLinha][nUsdAdu]) > 0.01) .And. aDadosI[nLinha][nUsdAdu] != 1
				MSGINFO(STR0171)
				Return .F.
			EndIf
			
		EndIf
	ElseIf !Empty(aDadosI[nLinha][nUniAdu]) .Or. !Empty(aDadosI[nLinha][nValAdu]) .Or. !Empty(aDadosI[nLinha][nUsdAdu])
		MSGINFO(STR0172)
		Return .F.
	EndIf
Return .T.

/*/{Protheus.doc} LxExSer2()
Validación para uso de serie 2 
@author Guadalupe Santacruz
@since 20/06/2016
/*/
Function LxExSer2
Local aArea    := GetArea()
Local cLisFun:='MATA467N/MATA462N/MATA465N' //factura de Venta/Remision de Venta/Nota de Debito/Credito
Local cVarAct:= readvar()
IF cPaisloc<> 'PER'
   RETURN .T.
ENDIF   
IF FunName() $ 'MATA467N/MATA462N'
     SFP->(DBSETORDER(5))//FP_FILIAL+FP_FILUSO+FP_SERIE+FP_ESPECIE
      if ALLTRIM(cVaract) $ "M->F2_DOC/M->F2_SERIE" //factura de Venta/Remision de Venta
                                                                                                                               
         IF SFP->(DBSEEK(XFILIAL("SFP")+CFILANT+M->F2_SERIE+'1'))
                  M->F2_SERIE2:= SFP->FP_SERIE2
            ELSE  
                  M->F2_SERIE2:= ''
            ENDIF 
      Endif
endif
IF FunName() $ 'MATA465N'//  Nota de Debito/Credito
     SFP->(DBSETORDER(5))//FP_FILIAL+FP_FILUSO+FP_SERIE+FP_ESPECIE
            if ALLTRIM(cVaract) $ "M->F1_DOC/M->F1_SERIE"  //NCC  CREDITO
                                                                                                                                       
               IF SFP->(DBSEEK(XFILIAL("SFP")+CFILANT+M->F1_SERIE+'2'))
                        M->F1_SERIE2:= SFP->FP_SERIE2
                  ELSE  
                        M->F1_SERIE2:= ''
                  ENDIF
            ELSE
                  if ALLTRIM(cVaract) $ "M->F2_DOC/M->F2_SERIE" //NDC  DEBITO
                                                                                                                               
                     IF SFP->(DBSEEK(XFILIAL("SFP")+CFILANT+M->F2_SERIE+'3'))
                              M->F2_SERIE2:= SFP->FP_SERIE2
                        ELSE  
                              M->F2_SERIE2:= ''
                        ENDIF 
                  Endif 
            ENDIF
ENDIF 
RestArea(aArea)
Return .T.

/*/{Protheus.doc} DatosSpr(cTabla, cDoc, cSerie)
Valida si para la tabla cTabla existe ya un documento (vigente o suprimido) con el número de documento cDoc y la serie cSerie.
@author Roberto González
@since 03/08/2016
/*/
Function DatosSpr(cTabla, cDoc, cSerie)
	Local cQueryR:= "" 
	Local nTotal := 0
	
	//Query para obtener los datos, incluyendo los eliminados, de la tabla correspondiente 
	cQueryR := "SELECT 1"
	cQueryR += "FROM " + RetSqlName(cTabla) + " "
	cQueryR += "WHERE " + PrefixoCpo(cTabla) + "_FILIAL = '" + xFilial(cTabla) + "' AND " + PrefixoCpo(cTabla) + "_DOC = '" + cDoc + "' AND " + PrefixoCpo(cTabla) + "_SERIE = '" + cSerie + "'"		
	
	cQueryR:=ChangeQuery(cQueryR)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryR),"TraR",.T.,.F.)
	
	Count To nTotal
	TraR->(dbCloseArea())
Return Iif(nTotal > 0, .F., .T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³BaixaAdt    ³ Rev.  ³Jonathan Glez Rivera   ³ Data ³ 20/09/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cancela Baixa dos Adiantamentos - Mexico                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico .T. para sucesso  - .F. falha                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BaixaAdt()
	Local aArea 	:= GetArea()
	Local lRet 		:= .T.
	Local aStrFR3 	:= {}
	Local aVetor 	:= {}
	Local nX 		:= 0
	Local cCpoQry 	:= ""
	Local cQ		:= ""
	Local nBaixa	:= 1	//Baixa selecionada para cancelar na rotina fina070
	Local nX := 0
	Private aBorra := {}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega array com titulos compensados nesta nota    ³
		//³fiscal, da tabela de Documento X Adiantamento       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aStrFR3 := FR3->(DbStruct())
		For nX := 1 to Len(aStrFR3)
			cCpoQry += aStrFR3[nX][1] +" , "
		Next nX

		cQ	:= " SELECT "+cCpoQry+" R_E_C_N_O_ AS FR3_RECNO "
		cQ += " FROM "+RetSqlName("FR3")+" "
		cQ += " WHERE FR3_FILIAL = '"+xFilial("FR3")+"' "
		cQ += " AND FR3_CART = 'P' "
		cQ += " AND FR3_TIPO IN " + FormatIn(MVPAGANT,"/")+" "
		cQ += " AND FR3_FORNEC = '"+SF1->F1_FORNECE+"' "
		cQ += " AND FR3_LOJA = '"+SF1->F1_LOJA+"' "
		cQ += " AND FR3_DOC = '"+SF1->F1_DOC+"' "
		cQ += " AND FR3_SERIE = '"+SF1->F1_SERIE+"' "
		cQ += " AND D_E_L_E_T_= ' ' "
		cQ := ChangeQuery(cQ)

		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQ),"TRBFR3",.T.,.T.)
		TcSetField("TRBFR3","FR3_VALOR","N",TamSX3("FR3_VALOR")[1],TamSX3("FR3_VALOR")[2])

		While !Eof()
			aVetor 	:= {}
			//Procura uma baixa não cancelada com o Valor igual ao relacionado ao adiantamento
			DbSelectArea("SE5")
			DbSetOrder(7)
			If MsSeek(XFilial("SE5")+TRBFR3->FR3_PREFIX+TRBFR3->FR3_NUM+TRBFR3->FR3_PARCEL+TRBFR3->FR3_TIPO+SF1->F1_FORNECE+SF1->F1_LOJA)
				nBaixa := 1
				While !Eof()
					if ALLTRIM( SUBSTR( SE5->E5_HISTOR , 6, TAMSX3("F1_DOC")[1] ) ) == ALLTRIM( TRBFR3->FR3_DOC )
							If SE5->E5_SITUACA == 'C'
								DbSkip()
								Loop
							EndIf
							If SE5->E5_VALOR == TRBFR3->FR3_VALOR
								Exit
							EndIf
						nBaixa++
						aBorra := {ALLTRIM( SUBSTR( SE5->E5_HISTOR , 6, TAMSX3("F1_DOC")[1] ) ),SE5->(recno())}
						DbSkip()
					else
						DbSkip()
					endif
				EndDo
			Else
				lRet := .F.
				Exit
			EndIf

			aVetor 	:= {{"E2_PREFIXO"	, TRBFR3->FR3_PREFIX			,Nil},;
						{"E2_NUM"		, TRBFR3->FR3_NUM      			,Nil},;
						{"E2_PARCELA"	, TRBFR3->FR3_PARCEL			,Nil},;
						{"E2_TIPO"	    , TRBFR3->FR3_TIPO				,Nil}}
			MSExecAuto({|x,y| Fina080(x,y,.F.,nBaixa)},aVetor,5)

			If lMsErroAuto
				DisarmTransaction()
				MostraErro()
				lRet := .F.
				Exit
			Else
				dbSelectArea("FR3")
				dbGoto(TRBFR3->FR3_RECNO)
				RecLock("FR3",.F.)
				DbDelete()
				MsUnlock()
			EndIf
			dbSelectArea("TRBFR3")
			DbSkip()
		EndDo

		TRBFR3->(dbCloseArea())
	RestArea(aArea)
Return lRet

Function nRetOrdem()
Local cUltCpo := ""
Local aCpos := {{"D2_TOTAL","D2_TES","D2_PROVENT"},{"IT_VALMERC","IT_TES","IT_PROVENT"}}
Local nCpo := 0
Local nUlt := 0
Local nCpoArray := 0
Local nUltTmp := 0

	For nCpo := 1 To Len(aCpos[1])
		nUltTmp := Val(RetAsc(Posicione("SX3",2,aCpos[1,nCpo],"X3_ORDEM"),3,.F.))
		If nUltTmp > nUlt
			nCpoArray := nCpo
			nUlt := nUltTmp
		EndIf
	Next nCpo 
	
	cUltCpo := aCpos[2,nCpoArray]
	
Return cUltCpo

/*
±
ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»
ºPrograma  ³CargaRATCCºAutor  ³Leandro C.G.        º Data ³  20/03/02   º
ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹
ºDesc.     ³Chama a tela que efetua o rateio por centro de custos       º
±
*/
Function CargaRatCC()
Local nPosItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEM"	 })
Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_CCUSTO"  })
Local nPosConta		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_CONTA"	 })
Local nPosItemCta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEMCC" }) 
Local nPosCLVL		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "D2_CLVL"	 })
Local nPosRateio	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_RATEIO"	 })
Local nPosRemito	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_REMITO"	 })
Local nPosItemRem	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEMREM" })

If nPosItem > 0 .And. nPosCC > 0 .And. nPosConta > 0 .And. nPosItemCta > 0 .And. nPosClVl > 0 .And. nPosRateio > 0
    If !lInclui
		aRatCC := BuscaAGH()[3]
    
	//Corroborar el funcionamiento
	/*ElseIf lInclui .And. FunName() == "MATA466N" .And. aCols[n][nPosRateio] == "1";
			.And. !Empty(aCols[n][nPosRemito]) .And. !Empty(aCols[n][nPosItemRem]) .And. lLeSDE .And. Len(aRatCC) == 0
		aRatCC := BuscaSDE()[3]
		lLeSDE := .F.
	*/
    EndIf 
	LxNCPRatCC()
Else
	Alert("Para utilizar esta opcion se requiere que los siguientes campos esten en uso y disponibles:" + CHR(10) + ;
	"D2_ITEM"    + CHR(10) + ;
	"D2_CC"      + CHR(10) + ;
	"D2_CONTA"   + CHR(10) + ;
	"D2_ITEMCTA" + CHR(10) + ;
	"D2_CLVL"    + CHR(10) + ;
	"D2_RATEIO")
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxNCPRatCC ³ Autor ³ Edson Maricate       ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela rateios por Conta Contabil / Centro de Custos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NCPRATCC(cRatVld)

Local bSavKeyF4 	:= SetKey(VK_F4,Nil)
Local bSavKeyF5 	:= SetKey(VK_F5,Nil)
Local bSavKeyF6 	:= SetKey(VK_F6,Nil)
Local bSavKeyF7 	:= SetKey(VK_F7,Nil)
Local bSavKeyF8 	:= SetKey(VK_F8,Nil)
Local bSavKeyF9 	:= SetKey(VK_F9,Nil)
Local bSavKeyF10	:= SetKey(VK_F10,Nil)
Local bSavKeyF11	:= SetKey(VK_F11,Nil)
Local cPe			:= ""
Local nPosItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEM"} )
Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_CCUSTO"} )
Local nPosConta		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_CONTA"} )
Local nPosItemCta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEMCC"} )
Local nPosCLVL		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "D2_CLVL"} )
Local nPosRateio	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_RATEIO"} )
Local nPosRemito	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_REMITO"	} )
Local nPosItemRem	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEMREM"	} )
Local nPosRat		:= aScan(aRatCC,{|x| x[1] == aCols[n][nPosItem]})
Local aSavaRotina	:= aClone(aRotina)
Local aSavCols		:= aCols
Local aSavHeader	:= aClone(aHeader)
Local nSavN			:= n
Local nUsado		:= 0
Local nOpc			:= 0
Local nTotPerc		:= 0
Local nPosPerc		:= 0
Local nX			:= 0
Local nY			:= 0
Local oDlg
Local oGetDados
Local lContinua 	:= .T.
Local aButtons 		:= {}
Local nNewTam
Local aColsPar		:= {}
Local lNovo			:= .T.
Local oSize

Private nPercRat    := 0
Private nPercARat	:= 100
Private oPercRat
Private oPercARat

/*If (!l103Visual .And. CtbInUse())
	aadd(aButtons,{'AUTOM',{|| AdmRatExt(aHeader,aCols,{ |x,y,z,w| NfeCarCC(x,y,@z,w) }) },STR0001,OemToAnsi(STR0002)}) //'Escolha de Rateio Pre-Configurado' # "Rat.Pre"
EndIf*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Existe tabela SCH ?  ³  Prorrateo de pedido de compra
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*If !AliasInDic("SCH")
	If !(Type('l103Auto') <> 'U' .And. l103Auto)
	    Aviso(STR0033,STR0066,{STR0041})
	EndIf
	lContinua:=.F.
EndIf  */

If lContinua
	If cRatVld <> Nil .And. cRatVLd == "2"
		SetKey(VK_F4,bSavKeyF4)
		SetKey(VK_F5,bSavKeyF5)
		SetKey(VK_F6,bSavKeyF6)
		SetKey(VK_F7,bSavKeyF7)
		SetKey(VK_F8,bSavKeyF8)
		SetKey(VK_F9,bSavKeyF9)
		SetKey(VK_F10,bSavKeyF10)
		SetKey(VK_F11,bSavKeyF11)
		Return .T.
	EndIf

	n       := 1
	aHeader	:= {}
	aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5}}
	aCols	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("AGH")
	While !EOF() .And. (x3_arquivo == "AGH")
		IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
			nUsado++
			AADD(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo,x3_context } )
			If AllTrim(x3_campo) == "AGH_PERC"
				nPosPerc	:= nUsado
			EndIf
		EndIf
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A rotina a seguir limpa o rateio digitado no item quando o mesmo for ³
	//³acionado pela validacao do campo D1_RATEIO com conteudo igual a NAO. ³
	//³Quando o rateio e disparado pela tecla F9, o D1_RATEIO sempre sera   ³
	//³igual a SIM e o lValidX3 assume o default .F., porem quando o rateio ³
	//³for acionado pela validacao do D1_RATEIO o lValidX3 sera .T. e aciona³
	//³a rotina a seguir para confirmar ou nao a exclusao do rateio no item.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosRat > 0
		If Type("M->D2_RATEIO")#"U"
			If M->D2_RATEIO == "2"
				If Aviso(STR0003,STR0004,{STR0005,STR0006})==1 // "Beneficiamento" # "Este item possue rateio, deseja excluir o rateio digitado ?" # "Sim" # "Nao"
					nNewTam   := Len(aRatCC)-1
					aRatCC  := aSize(aDel(aRatCC,nPosRat), nNewTam)
					nPosRat := aScan(aRatCC,{|x| x[1] == aSavCols[nSavN][nPosItem]})
					aSavCols[nSavN][nPosRateio]	:= '2'
				Else
					aSavCols[nSavN][nPosRateio]	:= '1'
		        EndIF
				M->D2_RATEIO:=aSavCols[nSavN][nPosRateio]
		    EndIf
		EndIf
    EndIf

	If nPosRat > 0
		If Len(aRatCC) # 0
			If Len(aRatCC[n][2]) # 0
				lNovo:=.F.
			EndIf
		EndIf
	EndIf

	If lNovo == .T.
		aadd(aCols,Array(nUsado+1))
		For ny := 1 to Len(aHeader)
			If Trim(aHeader[ny][2]) == "AGH_ITEM"
				aCols[1][ny] 	:= "01"
			Else
				aCols[1][ny] := CriaVar(aHeader[ny][2])
			EndIf
			aCols[1][nUsado+1] := .F.
		Next ny
	Else
		aCols	:= aClone(aRatCC[nPosRat][2])
	EndIf

	If lInclui
		If	aSavCols[nSavN][nPosRateio] == "1"
			For ny := 1 to Len(aHeader)
				If !Trim(aHeader[ny][2]) $ ("AGH_ITEM#AGH_PERC#AGH_CC#AGH_CONTA#AGH_ITEMCT#AGH_CLVL")
					aCols[1][ny] := CriaVar(aHeader[ny][2])
				EndIf
				aCols[1][nUsado+1] := .F.
			Next ny
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totaliza o % ja Rateado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPercRat := 0
	For nX   := 1  To  Len(aCols)
		nPercRat += aCols[nX][aScan(aHeader,{|x| AllTrim(x[2])=="AGH_PERC"})]
	Next nX

	nPercARat := 100 - nPercRat

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a chamada do ponto de entrada para atualizar dados no porrateo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPe	:= LocxPE(53)
	If !Empty(cPE)
		ExecBlock(cPE,.F.,.F.,{aSavCols,aSavHeader,nSavn,lNovo})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula dimensões                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSize := FwDefSize():New()
	oSize:aWorkArea := {000,000, 320, 120 }
	oSize:AddObject( "CABECALHO",  100, 10, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "GETDADOS" ,  100, 80, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "RODAPE"   ,  100, 10, .T., .T. ) // Totalmente dimensionavel

	oSize:lProp 	:= .T. // Proporcional
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3

	oSize:Process() 	   // Dispara os calculos
	If !(Type('l103Auto') <> 'U' .And. l103Auto)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Dialog                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlg FROM 000,000 TO 250,635 TITLE OemToAnsi(STR0007) Of oMainWnd PIXEL //"Rateio por Centro de Custo"

	 	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")     SAY OemToAnsi(STR0008) Of oDlg PIXEL SIZE 56 ,9 //"Documento : "
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+33  SAY cSerie+" "+cNFiscal Of oDlg PIXEL SIZE 56 ,9
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+93  SAY OemToAnsi(STR0009) Of oDlg PIXEL SIZE 60 ,9 //"Item :"
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+112 SAY aSavCols[nSavN][nPosItem] Of oDlg PIXEL SIZE 37 ,9

	    oGetDados := MSGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
	     							   oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
										IIF(l103Visual,2,3),'LxA103RNCOK','LxA103RTEA','+AGH_ITEM',.T.,,,,100,,,,)

		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")     Say OemToAnsi("% Rateada: ") FONT oDlg:oFont OF oDlg PIXEL	 // "% Rateada: "
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+30  Say oPercRat VAR nPercRat Picture PesqPict("SCH","CH_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+180  Say OemToAnsi("% A Ratear: ") FONT oDlg:oFont OF oDlg PIXEL	 // "% A Ratear: "
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+214 Say oPercARat VAR nPercARat Picture PesqPict("SCH","CH_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL

		ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||IIF(oGetDados:TudoOk(),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()},, aButtons)
	Else
		nOpc := 1
	EndIf

	aColsPar :={}
	AEval( aCols, { |x| If( !x[ nUsado + 1], AAdd( aColsPar, x ), ) } )
	aCols := aClone( aColsPar )

	If nOpc == 1 .And. !l103Visual
		For nx	:= 1 to Len(aCols)
			If !aCols[nx][Len(aCols[nx])]
				nTotPerc += aCols[nx][nPosPerc]
			EndIf
		Next
		If nTotPerc > 0
			If nPosRat > 0
				aRatCC[nPosRat][2]	:= aClone(aCols)
			Else
				aADD(aRatCC,{aSavCols[nSavN][nPosItem],aClone(aCols)})
			EndIf
			aSavCols[nSavN][nPosRateio]	:= '1'
			aSavCols[nSavN][nPosCC]		:= Space(Len(aSavCols[nSavN][nPosCC]))
			aSavCols[nSavN][nPosConta]	:= Space(Len(aSavCols[nSavN][nPosConta]))
			aSavCols[nSavN][nPosItemCta]	:= Space(Len(aSavCols[nSavN][nPosItemCta]))
			aSavCols[nSavN][nPosCLVL]		:= Space(Len(aSavCols[nSavN][nPosCLVL]))
		Else
			aSavCols[nSavN][nPosRateio]	:= '2'
		EndIf
	EndIf
Endif

If nOpc == 1  //Quando era escolhido cancelar os itens do Rateio tambem era alterados
	If nPosRat > 0
		aRatCC[nPosRat][2]:=aClone( aCols )
	EndIf
EndIf

aRotina	:= aClone(aSavaRotina)
aCols	:= aSavCols
aHeader	:= aClone(aSavHeader)
n		:= nSavN

SetKey(VK_F4,bSavKeyF4)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxaSD2AtuSDE ³ Autor ³                    ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a atualizacao do arquivo de Rateios por CC           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxaSD2AtuSDE(nOpc,aRatCC,aRecAGH,aHeaderAGH,aCustoEnt)

Local aArea		:= GetArea()
Local aTotCust	:= {}
Local lVer641	:= .F. //VerPadrao('641')	// Entrada de NF Devolucao/Beneficiamento ( Cliente ) - Itens do Rateio  ('641')
Local lVer613	:= VerPadrao('613')	// Entrada de NF Normal ( Fornecedor ) - Itens do Rateio('651')
Local lVer633	:= VerPadrao('633')	// Exclusao de NF ( Fornecedor ) - Itens do Rateio('656')
Local nP		:= 0
Local nCusto	:= 0
Local nX       := 0
Local ny       := 0
Local nz		:= 0
Local nD		:= 0
Local nM       := 0
Local aTam		:= {}
Local cArquivo	:= ""
Local cFilAGH := xFilial('AGH')

cLoteCom   := If(Type('cLoteCom') == 'U',"",cLoteCom)

dbSelectArea("SX5")
dbSetOrder(1)
If MsSeek(xFilial()+"09COM")
	cLoteCom := AllTrim(X5Descri())
Else
	cLoteCom := "COM "
EndIf

If nOpc == 1
	aTotCust		:= aClone(aCustoEnt)
	Afill(aTotCust,0)
	If SD2->D2_RATEIO == '1'
		nx	:= aScan(aRatCC,{|x| x[1] == SD2->D2_ITEM})
		If nx > 0
			For nD := 1 to Len(aCustoEnt)
				cVar := Trim("AGH_CUSTO" + Alltrim(str(nD)))
				If AGH->(FieldPos(cVar)) > 0
					AADD(aTam,(TamSX3(cVar)[2]))
				EndIF
			Next
			For nz := 1 to Len(aRatCC[nx][2])
				dbSelectArea('AGH')
				RecLock('AGH',.T.)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza os dados contidos na GetDados                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For ny := 1 to Len(aHeaderAGH)
					If aHeaderAGH[ny][10] # "V"
						cVar := Trim(aHeaderAGH[ny][2])
						AGH->(FieldPut(FieldPos(cVar),aRatCC[nx][2][nz][ny]))
					EndIf
				Next
				AGH->AGH_FILIAL	:= cFilAGH
				AGH->AGH_NUM		:= SD2->D2_DOC
				AGH->AGH_SERIE	:= SD2->D2_SERIE
				AGH->AGH_FORNEC	:= SD2->D2_CLIENTE
				AGH->AGH_LOJA	:= SD2->D2_LOJA
				AGH->AGH_ITEMPD	:= aRatCC[nx][1]
				nP              := 0
				For nP:= 1 to Len(aCustoEnt)
					cVar   := Trim("AGH_CUSTO" + Alltrim(str(nP)))
					If AGH->(FieldPos(cVar)) > 0
						If nZ <> Len(aRatCC[nx][2])
							nCusto := NoRound(aCustoEnt[nP] * (AGH->AGH_PERC/100),aTam[nP])
							AGH->(FieldPut(FieldPos(cVar),nCusto))
							aTotCust[nP] += nCusto
						Else
							AGH->(FieldPut(FieldPos(cVar),aCustoEnt[nP]-aTotCust[nP]))
						EndIf
					EndIf
				Next

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava os campos Memos Virtuais da Tabela SDE       				  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Type("aMemoSDE") == "A"
					For nM := 1 to Len(aMemoSDE)
						nPosMemo := aScan(aHeaderAGH,{|x| AllTrim(x[2])== aMemoSDE[nM][2] })
						If nPosMemo <> 0 .And. !Empty(aRatCC[nx][2][nz][nPosMemo])
							MSMM(&(aMemoSDE[nM][1]),,,aRatCC[nx][2][nz][nPosMemo],1,,,"AGH",aMemoSDE[nM][1])
						EndIf
					Next nM
				EndIf

				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera Lancamento contabil 641- Devolucao / Beneficiamento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGeraLanc
					/*If cTipo $ 'BD' .And. lVer641
						nTotalLcto	+= DetProva(nHdlPrv,'641','MATA103',cLoteCom)
					Else  */
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gera Lancamento contabil 613- NF Entrada- Itens          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lVer613
							nTotalLcto	+= DetProva(nHdlPrv,'613','MATA466N',cLoteCom)
						EndIf
				   //	EndIf
				EndIf
			Next
		EndIf
	EndIf
Else
	If Empty(nHdlPrv) .OR. nHdlPrv < 0
		nHdlPrv  := HeadProva(cLoteCom,"MATA520",Subs(cUsuario,7,6),@cArquivo)
	Endif
	If nOpc == 2
		aRecAGH := {}
	EndIf
	For nX	:= 1 to Len(aRecAGH)
		dbSelectArea('AGH')
		MsGoto(aRecAGH[nx])
		If AGH->AGH_ITEMPD == SD2->D2_ITEM
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera Lancamento contabil 633- Exclusao - Itens       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVer633 .And.!Empty(SF2->F2_DTLANC)
				nTotalLcto += DetProva(nHdlPrv,'633','MATA520',cLoteCom)
			EndIf
			RecLock('AGH',.F.,.T.)
			dbDelete()
			MsUnlock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui campos Memos Virtuais da tabela SYP vinculado aos memos SDE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemoSDE") == "A"
				If Len(aMemoSDE) > 0
					MSMM(&("AGH->"+aMemoSDE[1][1]),,,,2)
			    EndIf
			EndIf
		EndIf
	Next nX

EndIf
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103RTETDK³ Autor ³ Edson Maricate        ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³TudOk da GatDados da Tela de rateios por CC                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103RTEA()
Local nPPerc   := aScan(aHeader,{|x| AllTrim(x[2]) == "AGH_PERC"} )
Local nTotal   := 0
Local nX       := 0
Local lRetorno := .T.

For nX	:= 1 To Len(aCols)
	If !aCols[nX][Len(aCols[nX])]
		nTotal += aCols[nX][nPPerc]
	EndIf
Next
If lRetorno
	If nTotal > 0 .And. nTotal <> 100
		Help(" ",1,"A103TOTRAT")
		lRetorno := .F.
	EndIf
EndIf
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103RTELOK³ Autor ³ Edson Maricate        ³ Data ³02.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³LinOk da GatDados da Tela de rateios por CC                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LxA103RNCOK()

Local nPPerc	:= aScan(aHeader,{|x| AllTrim(x[2]) == "AGH_PERC"} )
Local lRetorno  := .T.
Local nX        := 0

_nLinhaR		:= N

If !aCols[N][Len(aCols[N])]
	If aCols[N][nPPerc] == 0
		Help(" ",1,"A103PERC")
		lRetorno := .F.
	EndIf
EndIf

If lRetorno
	nPercRat := 0
	nPercARat:= 0
	For nX	:= 1 To Len(aCols)
		If !aCols[nX][Len(aCols[nX])]
			nPercRat += aCols[nX][nPPerc]
		EndIf
	Next
	nPercARat := 100 - nPercRat
	If Type("oPercRat")=="O"
		oPercRat:Refresh()
		oPercARat:Refresh()
	Endif
EndIf

Return lRetorno

/*
ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»
ºPrograma  ³NFRATEIOCC    º Leandro C.G. ³Microsiga º Data ³  21/01/02  º
ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹
ºDesc.     ³Grava rateios por centro de custo para um item de uma NCC   º
ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹
ºUso       ³ GENERICO	                                                  º

Parametros
aRatCC	- array com os rateios de cada item
		  [1] - Item da NF
		  [2] - Itens de Rateios por centro de custo
nOpc	- indicador inclusao ou exclusao -- Default 1
  		  (1) - inclusao
  		  (2) - exclusao
aCusto	- Custo de todos os itens em todas as moedas
		  [1] - Custo moeda1
		  [2] - Custo moeda2
		  [3] - Custo moeda3
		  [4] - Custo moeda4
		  [5] - Custo moeda5
_lGeraLanc	- Indica se deve gerar lanç contabil
*/

Function NCRateioCC(aRatCC,nOpc,aCusto,nItem)
Local aArea  		:= GetArea()
Local nI							//flag para loop's
Local aRecAGH		:= {}			//array com numero dos registros do SDE que devem ser excluidos
Local lRet			:= .T.			//Indica consistencia da funcao
Local aHeaderAGH	:= {}			//Aheader sobre o arquivo de rateios por NF
Local aPars	   		:= {}			//Array para a funcao de validacao de param. (Olhar funcao LocxParam())
Default nOpc 		:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta variavel define se dentro da rotina Lxa103SD1AtuSDE, deve gerar os lanç. contabeis ou nao³
//³Neste caso, como na rotina de NF existe uma rotina que gera todos os lanç.					 ³
//³contabeis referentes a uma NF, nao pode ser gerado nenhum lanç em outra funcao     			 ³
//³Funcao que gera os lanç. contabeis : CtbilNF											 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lGeraLanc   := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"aRatCC"	, aRatCC	, SpEmpty})
lRet := LocxParam("NCRATEIOCC",aPars)
Aeval(aRatCC, { |x| Asize(x, 2) } )

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader para utilizacao na gravacao do SDE       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SX3")
	DBSetOrder(1)
	MsSeek("AGH")
	While !EOF() .AND. (X3_ARQUIVO == "AGH")
		If X3uso(X3_USADO) .AND. cNivel >= X3_NIVEL
			AADD(aHeaderAGH,{ 	Trim(x3titulo())	,X3_CAMPO	,X3_PICTURE	,;
								X3_TAMANHO			,X3_DECIMAL	,X3_VALID	,;
								X3_USADO			,X3_TIPO	,X3_ARQUIVO	,;
								X3_CONTEXT 										} )
		EndIf
		DBSkip()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica inclusao ou exclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LxaSD2AtuSDE(nOpc,aRatCC,aRecAGH,aHeaderAGH,aCusto)

EndIf //lRet (1)

RestArea(aArea)

Return

Function CTBOFFLND2(nRecno,lVer613,nTotalLcto,cFunNam,cLote)


	dbSelectArea("SF2")
	MsGoto(nRecno)
	If Recno() == nRecno .AND. lVer613
		dbSelectArea("SD2")
		dbSetOrder(RETORDEM("SD2","D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM"))
		If dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
			While !Eof() .AND. ;
				xFilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA == SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA
				dbSelectArea("AGH")
				dbSetOrder(RETORDEM("AGH","AGH_FILIAL+AGH_NUM+AGH_SERIE+AGH_FORNEC+AGH_LOJA+AGH_ITEMPD+AGH_ITEM"))
				If dbSeek(xFilial("AGH")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_ITEM)
					While !Eof() .AND. ;
						AGH->AGH_FILIAL+AGH->AGH_NUM+AGH->AGH_SERIE+AGH->AGH_FORNECE+AGH->AGH_LOJA+AGH->AGH_ITEMPD == xFilial("AGH")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_ITEM
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ lanç contabil 641- Devolucao / Beneficiamento ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ lanç contabil 651- NF Entrada- Itens          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nTotalLcto	+= DetProva(nHdlPrv,"613",cFunNam,cLote)
						dbSelectArea("AGH")
						dbSkip()
					End
				Endif
				dbSelectArea("SD2")
				dbSkip()
			End
		EndIf
	EndIf
	
Return

/*
±
ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»
ºPrograma  ³BUSCASDE  ºAutor  ³Leandro C.G.        º Data ³  19/03/02   º
ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹
ºDesc.     ³Retorna dados referentes ao Rateio por Centro de Custo      º
º          ³relacionado a uma determinada NF             				  º
±
Obs.: Considera que o arquivo de Notas Fiscais ja esta posicionado no registro correto
aRet	- 	Retorno da funcao
			[1] - aHeader do SDE
			[2] - Recno's do SDE
			[3] - aRatCC
*/

Function BuscaAGH()

Local nItemAGH		:= 0
Local nUsadoAGH 	:= 0
Local aHeaderAGH	:= {}
Local aRecAGH		:= {}
Local aRatCC		:= {}
Local cItemAGH		:= ""
Local aRet			:= Array(3)
Local nY			:= 0
Local bWhile
Local nPosDoc		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_REMITO"	})
Local nPosSerie		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D2_SERIREM"})

DBSelectArea("AGH")

If (FunName() == "MATA101N" .And. !IsInCallStack("A103GRVATF")) .And. lInclui .And. !Empty(aCols[n,nPosDoc]) //Factura de Entrada
	MsSeek(xFilial("AGH")+aCols[n,nPosDoc]+aCols[n,nPosSerie])

	bWhile := { || !Eof() .AND.;
				   xFilial('AGH')	 	== AGH->AGH_FILIAL 	.AND.;
				   aCols[n,nPosDoc] 	== AGH->AGH_NUM		.AND.;
				   aCols[n,nPosSerie] 	== AGH->AGH_SERIE	.AND.;
				   M->F2_FORNECE	 	== AGH->AGH_FORNECE	.AND.;
				   M->F2_LOJA 	 	 	== AGH->AGH_LOJA }
	lBuscaAGH := .F.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona arquivo SDE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsSeek(xFilial("AGH")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)

	bWhile := { || !Eof() .AND.;
		xFilial('AGH')	== AGH->AGH_FILIAL 		.AND.;
		SF2->F2_DOC 	== AGH->AGH_NUM 			.AND.;
		SF2->F2_SERIE 	== AGH->AGH_SERIE 		.AND.;
		SF2->F2_CLIENTE	== AGH->AGH_FORNECE		.AND.;
		SF2->F2_LOJA 	== AGH->AGH_LOJA }
EndIf

While Eval(bWhile)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nUsadoAGH==0
		DBSelectArea("SX3")
		DBSetOrder(1)
		MsSeek("AGH")
		While	!EOF() .AND. SX3->X3_ARQUIVO == "AGH"
			If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
				nUsadoAGH++
				Aadd(aHeaderAGH,{ 	TRIM(X3Titulo())	,;
									SX3->X3_CAMPO		,;
									SX3->X3_PICTURE		,;
									SX3->X3_TAMANHO		,;
									SX3->X3_DECIMAL		,;
									SX3->X3_VALID		,;
									SX3->X3_USADO		,;
									SX3->X3_TIPO		,;
									SX3->X3_ARQUIVO		,;
									SX3->X3_CONTEXT 	})
			EndIf
			DBSelectArea("SX3")
			DBSkip()
		End
	EndIf

	Aadd(aRecAGH,AGH->(RecNo()))
	If cItemAGH <> 	AGH->AGH_ITEMPD
		cItemAGH	:= AGH->AGH_ITEMPD
		Aadd(aRatCC,{cItemAGH,{}})
		nItemAGH++
	EndIf
	Aadd(aRatCC[nItemAGH][2],Array(nUsadoAGH+1))

	For nY := 1 to Len(aHeaderAGH)
		If aHeaderAGH[nY][10] <> "V"
			aRatCC[nItemAGH][2][Len(aRatCC[nItemAGH][2])][nY] := AGH->(FieldGet(FieldPos(aHeaderAGH[nY][2])))
		Else
			aRatCC[nItemAGH][2][Len(aRatCC[nItemAGH][2])][nY] := AGH->(CriaVar(aHeaderAGH[nY][2]))
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Lê campos Memos Virtuais da tabela SYP vinculado aos memos SDE ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("aMemoSDE") == "A"
			If Len(aMemoSDE) > 0
				If (AllTrim(aHeaderAGH[nY][2])==AllTrim(aMemoAGH[1][2]))
					aRatCC[nItemAGH][2][Len(aRatCC[nItemAGH][2])][nY]:= MSMM(&("AGH->"+aMemoSDE[1][1]))
		    	EndIf
			EndIf
		EndIf

		aRatCC[nItemAGH][2][Len(aRatCC[nItemAGH][2])][nUsadoAGH+1] := .F.
	Next nY
	DBSelectArea("AGH")
	DBSkip()
End

aRet[1] := aClone(aHeaderAGH)
aRet[2] := aClone(aRecAGH)
aRet[3] := aClone(aRatCC)

Return(aRet)
