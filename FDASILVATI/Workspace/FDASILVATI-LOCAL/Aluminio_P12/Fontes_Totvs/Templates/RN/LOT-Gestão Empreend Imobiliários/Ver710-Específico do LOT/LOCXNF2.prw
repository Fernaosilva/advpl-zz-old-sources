#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATA103.CH"

Static nPasFunDel  := 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103VFold ³ Autor ³ Edson Maricate        ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exucuta o calculo de valores para campos Totalizadores.     ³±±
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
Local aArea	:= GetArea()
Local lRetorno := .T.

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
Local nX         := 0
Local nAtraso    := 0
Local nRecSD7    := 0
Local aRetQIE  := {"",.F.,""}
Local lRemito    := .F.
Local cSeekSD5
Local nQtd       := 0
Local lAtuSD7	 := .T.
Local aAreaSCM   := {}
Local cLotCtlQie := ''
Local cNumLotQie := ''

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SB1                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SB1')
dbSetorder(1)
If !MsSeek(xFilial('SB1')+cCod, .F.)
	lRet := .F.
EndIf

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
//³ Verifica se a A103ChkQuali autorizou o envio p/o CQ          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nOpc == 1
	lRet := lEnviaCQ
EndIf

If nOpc == 1 .And. lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a INCLUSAO no CQ                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa a Distribuicao Automatica do Produto                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			If SB1->B1_TIPOCQ == 'Q' 
			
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
				If D7_TIPO==0 .And. D7_ORIGLAN=='CP' .And. SB1->B1_TIPOCQ=='Q'
					SC7->(dbSetOrder(1))
					If SC7->(MsSeek(xFilial('SC7')+If(!lRemito,SD1->D1_PEDIDO+SD1->D1_ITEMPC,SCM->CM_PEDIDO+SCM->CM_ITEMPED), .F.))
						nAtraso := (If(!lRemito,SD1->D1_DTDIGIT,SCM->CM_EMISSAO)-SC7->C7_DATPRF)
					EndIf

					If SB1->B1_TIPOCQ == 'Q' 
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
Local nRegSD4 := 0
Local nRegSB2 := 0
Local nOrdSD4 := 0
Local nOrdSB2 := 0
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
	If MsSeek(xFilial()+SD1->D1_COD+SD1->D1_OP)
		nQuant := IIf(SD4->D4_QUANT < SD1->D1_QUANT,SD4->D4_QUANT,SD1->D1_QUANT)
		RecLock("SD4",.f.)
		SD4->D4_QUANT	:= SD4->D4_QUANT - nQuant
		SD4->D4_QTSEGUM	:= SD4->D4_QTSEGUM + ConvUM(SD4->D4_COD, nQuant, 0, 2)
		dbSelectArea("SB2")
		dbSetOrder(1)
		If MsSeek(xFilial()+SD4->D4_COD+SD4->D4_LOCAL)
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
	If lRet .And. !dbSeek(xFilial('SCM')+cDoc+cItem+cCliFor+cLoja, .F.)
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
dbSeek(xFilial("SF4")+IIf(lRemito,SCM->CM_TES,SD1->D1_TES))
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
		//³ *Itens de  NF's Normais  com o  D1_Local  preenchido  com um ³
		//³  Local igual ao do MV_CQ (o usuario esta for‡ando o envio).  ³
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
		If cTipoNF == 'N' .And. IIf(!lRemito,SD1->D1_LOCAL == cLocCQ,SCM->CM_LOCAL == cLocCQ)
			lEnviaCQ := .T.
		ElseIf SB1->B1_TIPOCQ $' úM' //-- Controle de CQ somente pelos m¢dulos de Materiais
			dbSelectArea('SA5')
			dbSetOrder(1)
			If MsSeek(xFilial('SA5')+cCliFor+cLoja+cCod, .F.) .And. (QtdComp(A5_NOTA)<QtdComp(SB1->B1_NOTAMIN).Or.QtdComp(A5_SKIPLOTE)>QtdComp(0))
				If QtdComp(Mod(A5_ENTREGA,A5_SKIPLOTE))==QtdComp(0) .Or. QtdComp(A5_NOTA)<QtdComp(SB1->B1_NOTAMIN)
					lEnviaCQ := .T.
				EndIf
				If QtdComp(A5_SKIPLOTE) > QtdComp(0) //-- Se parametrizado, Incrementa o SKIP-LOTE
					RecLock('SA5',.F.)
					Replace A5_ENTREGA With (A5_ENTREGA+1)
					MsUnlock()
				EndIf
			EndIf
		ElseIf SB1->B1_TIPOCQ == 'Q' .And. !(cTipoNf $ 'IP') //-- Controle de CQ simuntƒneo por Materiais/SIGAQIE

			lEnviaCQ := .T.

		ElseIf SB1->B1_TIPOCQ == 'Q' .And. cTipoNf $ 'IP'
			lEnviaCQ := .T.		
		EndIf
	EndIf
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
	If lRet .And. !dbSeek(xFilial('SCM')+cDoc+cItem+cCliFor+cLoja, .F.)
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
			RecLock('SD1', .F.)
			Replace D1_Local With cLocCQ
			MsUnlock()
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
			If dbSeek(xFilial('SB6')+SCM->CM_IDENTB6+SCM->CM_PRODUTO+SF4->F4_PODER3, .F.)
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
Local nX        := 0
Local ny        := 0
Local nz		:= 0
Local nD		:= 0
Local aTam		:= {}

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
				SDE->DE_FILIAL	:= xFilial('SDE')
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
	If MsSeek(xFilial()+SD1->D1_NUMSEQ+SD1->D1_COD+"R")
		RecLock("SB6",.F.,.T.)
		dbDelete()
		MsUnlock()
	EndIf
Else
	dbSelectArea("SB6")
	dbSetOrder(3)
	If MsSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD+"R")
		RecLock("SB6",.F.)
		SB6->B6_UENT	:= CTOD('  /  /  ')
		SB6->B6_SALDO	:= SB6->B6_SALDO + SD1->D1_QUANT
		SB6->B6_ATEND	:= IIf(SB6->B6_SALDO <= 0,"S","N")
		MsSeek(xFilial()+SD1->D1_IDENTB6+SD1->D1_COD)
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

Local bSavKeyF4 := SetKey(VK_F4,Nil)
Local bSavKeyF5 := SetKey(VK_F5,Nil)
Local bSavKeyF6 := SetKey(VK_F6,Nil)
Local bSavKeyF7 := SetKey(VK_F7,Nil)
Local bSavKeyF8 := SetKey(VK_F8,Nil)
Local bSavKeyF9 := SetKey(VK_F9,Nil)
Local bSavKeyF10:= SetKey(VK_F10,Nil)
Local bSavKeyF11:= SetKey(VK_F11,Nil)
Local nPosItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CC"} )
Local nPosConta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CONTA"} )
Local nPosItemCta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMCTA"} )
Local nPosCLVL		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_CLVL"} )
Local nPosRateio	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_RATEIO"} )
Local nPosRat		:= aScan(aRatCC,{|x| x[1] == aCols[n][nPosItem]})
Local aSavaRotina	:= aClone(aRotina)
Local aSavCols		:= aCols
Local aSavHeader	:= aClone(aHeader)
Local nSavN			:= n
Local nUsado		:= 0
Local nOpc			:= 0
Local nTotPerc		:= 0
Local nPosPerc		:= 0
Local oDlg
Local oGetDados
Local lContinua := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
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

	PRIVATE n       := 1
	PRIVATE aHeader	:= {}
	PRIVATE aRotina := {{"","",0,1},{"","",0,2},{"","",0,3}}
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

	If nPosRat > 0
		aCols	:= aClone(aRatCC[nPosRat][2])
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a montagem de uma linha em branco no aCols.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aCols,Array(nUsado+1))
		For ny := 1 to Len(aHeader)
			If Trim(aHeader[ny][2]) == "DE_ITEM"
				aCols[1][ny] 	:= "01"
			Else
				aCols[1][ny] := CriaVar(aHeader[ny][2])
			EndIf
			aCols[1][nUsado+1] := .F.
		Next ny
	EndIf

	If !(Type('l103Auto') <> 'U' .And. l103Auto)
		DEFINE MSDIALOG oDlg FROM 94 ,104 TO 310,590 TITLE OemToAnsi(STR0071) Of oMainWnd PIXEL //"Rateio por Centro de Custo"

		oGetDados := MSGetDados():New(30,2,105,243,IIF(l103Visual,2,3),'LxA103RTELOK','LxA103RTETDK','+DE_ITEM',.T.,,,,100)
		@ 6  ,116 SAY '' Of oDlg PIXEL SIZE 26 ,9
		@ 18 ,3   SAY OemToAnsi(STR0072) Of oDlg PIXEL SIZE 56 ,9 //"Documento : "
		@ 18 ,96  SAY OemToAnsi(STR0073) Of oDlg PIXEL SIZE 60 ,9 //"Item :"
		@ 18 ,36  SAY cSerie+" "+cNFiscal Of oDlg PIXEL SIZE 29 ,9
		@ 18 ,115 SAY aSavCols[nSavN][nPosItem] Of oDlg PIXEL SIZE 37 ,9

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||IIF(oGetDados:TudoOk(),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()} )
	Else
		nOpc := 1
	EndIf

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
Function LxA103Financ(cCondicao ,oDlg,lVisual,aRecSE2,nPosX,lWhenGet,aRecSE1,lInclui)

Local aTemp		:= {{"","","",CTOD("  /  /  "),0}}
Local cMoeda    := ""
Local cDescri 	:= ""
Local nx        := 0
Local nBaseDup  := 0
Local dDatCont	:= dDataBase
Local lDoVisual	:= !lVisual
Local oList
Local oMoeda
Local oNatu
Local oDescri
Local oCond

DEFAULT aRecSE1	:=	{}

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
			If SE2->E2_TIPO = 'NF ' .Or. cPaisLoc!="BRA"
				aAdd(aTemp,{E2_NUM,E2_PREFIXO,E2_PARCELA,E2_VENCTO,E2_VALOR})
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
			If SE1->E1_TIPO = 'NF ' .Or. cPaisLoc!="BRA"
				aAdd(aTemp,{E1_NUM,E1_PREFIXO,E1_PARCELA,E1_VENCTO,E1_VALOR})
			EndIf
		Next nX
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
If ((Type('lLocxAuto') == 'U' .Or. !lLocxAuto) .And. ( Type("l103Auto") == "U" .OR. !l103Auto ) .And. 	( Type("l116Auto") == "U" .OR. !l116Auto ) ) .Or. (lWhenGet .And. oDlg<>Nil )
	bDoRefresh	:= {||  LxA103Dupl(MaFisRet(,"NF_BASEDUP"),nMoedaCor,dDEmissao,cCondicao,@aTemp,oList,@oNatu,@oDescri,@oCond,@oMoeda,@cNatureza,@cDescri)}

	@ 05,04 SAY OemToAnsi(STR0108) Of oDlg PIXEL SIZE 39 ,9 //"Condicao"
	@ 04,31 MSGET oCond VAR cCondicao  PICTURE PesqPict('SF1','F1_COND') OF oDlg PIXEL SIZE 22,09 ;
		F3 CpoRetF3('F1_COND') ;
		WHEN VisualSX3('F1_COND') .And. MaFisFound("NF");
		VALID Vazio().Or.(LxA103Cond(cCondicao,@oDescri,@cDescri,lInclui) .And.CheckSX3('F1_COND') .And. Iif((Type("cFunName")=="C".And.cFunName<>'MATA467N'),.T.,IIf(SF2->(FieldPos("F2_TABELA"))>0,FaVldTabPrc(M->F2_TABELA,M->F2_EMISSAO),.T.)) .And. Eval(bDoRefresh))
	oCond:lReadOnly := !lDoVisual

	@ 19,04 SAY OemToAnsi(STR0109) Of oDlg PIXEL SIZE 19 ,9 //"Descr."
	@ 18,31 MSGET oDescri VAR cDescri  PICTURE PesqPict('SE4','E4_DESCRI') OF oDlg PIXEL SIZE 54,09	
	oDescri:lReadOnly := .T.

	@ 33,04 SAY OemToAnsi(STR0110) Of oDlg PIXEL SIZE 41 ,9 //"Natureza"
	@ 33,31 MSGET oNatu VAR cNatureza  PICTURE PesqPict('SE2','E2_NATUREZ') OF oDlg PIXEL SIZE 54,09 ;
		F3 CpoRetF3("E2_NATUREZ") ;
		VALID Vazio(cNatureza).Or.(ExistCpo('SED',cNatureza) .And. LxA103VFold("NF_NATUREZA",cNatureza))
	oNatu:lReadOnly := !lDoVisual

	@ 48,04 SAY OemToAnsi(STR0111) Of oDlg PIXEL SIZE 30,09 //"Moeda"
	@ 47,31 MSGET oMoeda VAR nMoedaCor SIZE 12,09 PIXEL OF oDlg ;
		VALID nMoedaCor<=MoedFin() .And. Eval(bDoRefresh) PICTURE X3Picture("F1_MOEDA")
	oMoeda:lReadOnly := !lDoVisual

	oList := TWBrowse():New( 4,95,nPosX,54,,{OemToAnsi(STR0101),OemToAnsi(STR0038),OemToAnsi(STR0112),OemToAnsi(STR0113),OemToAnsi(STR0114)},{35,35,20,35,60},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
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

Local nTotLin := 0
Local lRet    := .T.

If (Type("oGetDados") == "O") .And. (Type("cSerie") == "C") .And.;
   aCols[n][Len(aHeader)+1] .And. (nPasFunDel == 1)
   
	// Verifica se o usuario esta tentando desmarcar um item que ultrapassa a 
	// quantidade total de itens permitida para a fatura/nota. Caso esteja
	// nao permite que o item seja desmarcado.
	AEval(aCols,{|x| nTotLin += Iif(!x[Len(aHeader)+1]	,1,0) })
	If nTotLin >= LjGetMaxIt(cSerie)
		MsgInfo(STR0154) //"Essa linha tem que permanecer excluida pois ultrapassa a quantidade de itens permitidos na fatura/nota"
		lRet := .F.
	EndIf
Else
	If !MaFisFound("IT",n)
		MaFisAdd("","",0,0,0,CriaVar("D1_NFORI"),CriaVar("D1_SERIORI"),,0,0,0,0,0)
	EndIf
	
	MaFisDel(n,aCols[n][Len(aCols[n])])
	Eval(bRefresh)
EndIf
     
// Controla quantas vezes a funcao foi chamada em sequencia.
If nPasFunDel == 2
	nPasFunDel--
Else
	nPasFunDel++
EndIf

Return( lRet )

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

Local aArea	:= GetArea()

DEFAULT lAtuEstoq  := .T.

If nOpc == 1
	If !Empty(SD1->D1_PEDIDO)
		dbSelectArea("SC7")
		dbSetOrder(14)
		If MsSeek(xFilial()+SD1->D1_PEDIDO+SD1->D1_ITEMPC)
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
			dbSelectArea("SB2")
			dbSetOrder(1)
			If MsSeek(xFilial()+SC7->C7_PRODUTO+SC7->C7_LOCAL)
				RecLock("SB2",.F.)
				SB2->B2_SALPEDI := SB2->B2_SALPEDI - SD1->D1_QTDPEDI
				SB2->B2_SALPED2 := SB2->B2_SALPED2 - ConvUm(SD1->D1_COD,SD1->D1_QTDPEDI,0,2)
				MsUnlock()
			Endif			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o arquivo de pre-requisicoes.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LxA103SCQ(SD1->D1_QUANT)
		EndIf
	EndIf
Else
	If !Empty(SD1->D1_PEDIDO)
		dbSelectArea("SC7")
		dbSetOrder(14)
		If MsSeek(xFilial()+SD1->D1_PEDIDO+SD1->D1_ITEMPC)
			dbSelectArea("SC7")
			RecLock("SC7",.F.)
			SC7->C7_QUJE 	:= SC7->C7_QUJE - SD1->D1_QTDPEDI
			SC7->C7_ENCER 	:= IIF(C7_QUANT-C7_QUJE>0," ","E")
			MsUnlock()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o Saldo em Pedido do SB2                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SB2")
			dbSetOrder(1)
			If MsSeek(xFilial()+SC7->C7_PRODUTO+SC7->C7_LOCAL)
				RecLock("SB2",.F.)
				SB2->B2_SALPEDI := SB2->B2_SALPEDI + SD1->D1_QTDPEDI
				SB2->B2_SALPED2 := SB2->B2_SALPED2 + ConvUm(SD1->D1_COD,SD1->D1_QTDPEDI,0,2)
				MsUnlock()
		   Endif					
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

If nOpc == 1
	If SF4->F4_CIAP=="S" .And. SD1->D1_VALICM > 0 .And. SF4->F4_CREDICM == "S"
		dbSelectArea("SF9")
		dbSetOrder(1)
		While ( SF9->(MsSeek(xFilial("SF9")+CriaVar("F9_CODIGO"))) )
			If __lSX8
				ConfirmSX8()
			EndIf
		EndDo
		RecLock("SF9",.T.)
		SF9->F9_FILIAL := xFilial("SF9")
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
		If ( MsSeek(xFilial("SF9")+SD1->D1_CODCIAP) )
			dbSelectArea("SFA")
			dbSetOrder(1)
			If ( MsSeek(xFilial("SFA")+SF9->F9_CODIGO) )
				While ( !Eof() .And. xFilial("SFA")==SFA->FA_FILIAL .And.;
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

LxA103Cond(cCondicao,@oDescri,@cDescri)

If !Empty(cCondicao) .And. nBaseDup> 0
	nValor:= xMoeda(nBaseDup,MaFisRet(,"NF_MOEDA"),nMoeda,dConvert,,MaFisRet(,"NF_TXMOEDA"))
	nValIpi := xMoeda(MaFisRet(,"NF_VALIPI"),MaFisRet(,"NF_MOEDA"),nMoeda,dConvert,,MaFisRet(,"NF_TXMOEDA"))
	nValSol	:= xMoeda(MaFisRet(,"NF_VALSOL"),MaFisRet(,"NF_MOEDA"),nMoeda,dConvert,,MaFisRet(,"NF_TXMOEDA"))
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
	For nX := 1 To Len(aVenc)
		If nX == Len(aVenc)
			aADD(aRet,{cNFiscal,cSerie,cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,2)})
		Else
			aADD(aRet,{cNFiscal,cSerie,cParcela,aVenc[nX][1],aVenc[nX][2]})
			nTotDup += aVenc[nx][2]
		EndIf
		cParcela := IIF(cParcela==" ","A",MaParcela(cParcela))
	Next nX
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

Function LxA103ForF4(lUsaFiscal)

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
Local aButtons		:= { {'PESQUISA',{||A103VisuPC(aRecSC7[oListBox:nAt])},OemToAnsi(STR0059)} } //"Visualiza Pedido"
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
Local lMa103F4I     := ExistBlock( "MA103F4I" )
Local nLoop         := 0
Local lMt103Vpc     := ExistBlock("MT103VPC")
Local lRet103Vpc    := .T.
Local lContinua     := .T.
Local lMoedaIgual	:= .T.
Local aMoedaAux		:= {}
Local cFiltraQry    := ""
Local lFiltraQry    := .F.

cPeT := LocxPET(43)
cPe	:=	LocxPE(43)
lFiltraQry := If(!Empty(cPe) .Or. !Empty(cPet),.T.,.F.)
DEFAULT lUsaFiscal	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf

If lContinua

	If MaFisFound("NF") .Or. !lUsaFiscal
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aCols esta vazio, se o Tipo da Nota e'     ³
		//³ normal e se a rotina foi disparada pelo campo correto    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipo == "N"
			If lFiltraQry
				cFiltraQry	:= ""
				If !Empty(cPet)
					cFiltraQry	+=	ExecTemplate(cPet,.F.,.F.)
				EndIf
				If !Empty(cPe)
					cFiltraQry	+=	Iif(!Empty(cPet)," AND ","")+ExecBlock(cPe,.F.,.F.)
				EndIf
				If ValType(cFiltraQry) <> 'C'
					cFiltraQry	:=	''
				Endif	
			EndIf
			dbSelectArea("SA2")
			dbSetOrder(1)
			MsSeek(xFilial()+cA100For+cLoja)
			cNomeFor	:= SA2->A2_NOME

			#IFDEF TOP

				dbSelectArea("SC7")
				If TcSrvType() <> "AS/400"
					lQuery    := .T.
					cAliasSC7 := "QRYSC7"

					cQuery := "SELECT SC7.*, R_E_C_N_O_ RECSC7 FROM "
					cQuery += RetSqlName("SC7") + " SC7 "
					cQuery += "WHERE "
					cQuery += "C7_FILIAL = '"+xFilEnt(xFilial("SC7"))+"' AND "
					cQuery += "C7_FORNECE = '"+cA100For+"' AND "		    		
					If ( lConsLoja )		    		
						cQuery += "C7_LOJA = '"+cLoja+"' AND "		    							
					Endif						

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

				dbSelectArea("SC7")
				dbSetOrder(9)
				If ( lConsLoja )
					cChave := cA100For+CLOJA
				Else
					cChave := cA100For
				EndIf
				MsSeek(xFilEnt(xFilial())+cChave,.T.)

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
						cFiltraQry += Iif(!Empty(cPet)," AND ","")+Execblock(cPe,.F.,.F.)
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
					If ( Empty((cAliasSC7)->C7_RESIDUO) .And. nSldPed > 0 .And.;
							IIf(SuperGetMV("MV_RESTNFE")=="S",(cAliasSC7)->C7_CONAPRO <> "B",.T.).And.;
							(cAliasSC7)->C7_TPOP <> "P" )
						nF4For := aScan(aF4For,{|x|x[2]==(cAliasSC7)->C7_LOJA .And. x[3]==(cAliasSC7)->C7_NUM})
						If ( nF4For == 0 )

							aConteudos := {.F.,(cAliasSC7)->C7_LOJA,(cAliasSC7)->C7_NUM,DTOC((cAliasSC7)->C7_EMISSAO),IIF((cAliasSC7)->C7_TIPO==2,"AE","PC"),AllTrim(GetMV("MV_MOEDA" + AllTrim(Str(Max((cAliasSC7)->C7_MOEDA,1))))) }

							If lMa103F4I
								If ValType( aUsCont := ExecBlock( "MA103F4I", .F., .F. ) ) == "A"
									AEval( aUsCont, { |x| AAdd( aConteudos, x ) } )
								EndIf
							EndIf

							aadd(aF4For, aConteudos )
							aAdd(aRecSC7,Iif(lQuery,(cAliasSC7)->RECSC7,RecNo()))
						EndIf
					EndIf
				Endif

				(cAliasSC7)->(dbSkip())
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exibe os dados na Tela                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( !Empty(aF4For) )

				aTitCampos := {" ",OemToAnsi(STR0060),OemToAnsi(STR0061),OemToAnsi(STR0039),OemToAnsi(STR0062),STR0111} //"Loja"###"Pedido"###"Emissao"###"Origem"###"Moeda"

				cLine := "{If(aF4For[oListBox:nAt,1],oOk,oNo),aF4For[oListBox:nAT][2],aF4For[oListBox:nAT][3],aF4For[oListBox:nAT][4],aF4For[oListBox:nAT][5],aF4For[oListBox:nAT][6]"

				If ExistBlock( "MA103F4H" )
					If ValType( aUsTitu := ExecBlock( "MA103F4H", .F., .F. ) ) == "A"
						For nLoop := 1 To Len( aUsTitu )
							AAdd( aTitCampos, aUsTitu[ nLoop ] )
							cLine += ",aF4For[oListBox:nAT][" + AllTrim( Str( nLoop + 5 ) ) + "]"
						Next nLoop
					EndIf
				EndIf

				cLine += " } "

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta dinamicamente o bline do CodeBlock                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				bLine := &( "{ || " + cLine + " }" )


				DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0024+" - <F5> ") Of oMainWnd PIXEL //"Selecionar Pedido de Compra"

				oListBox := TWBrowse():New( 27,4,243,80,,aTitCampos,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oListBox:SetArray(aF4For)
				oListBox:bLDblClick := { || aF4For[oListBox:nAt,1] := !aF4For[oListBox:nAt,1] }
				oListBox:bLine := bLine

				@ 15  ,4   SAY OemToAnsi(STR0028) Of oDlg PIXEL SIZE 47 ,9 //"Fornecedor"
				@ 14  ,35  MSGET cNomeFor PICTURE PesqPict('SA2','A2_NOME') When .F. Of oDlg PIXEL SIZE 120,9


				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||(nOpc := 1,nF4For := oListBox:nAt,oDlg:End())},{||(nOpc := 0,nF4For := oListBox:nAt,oDlg:End())},,aButtons)


				If ( nOpc == 1 )  

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta Array somente com os pedidos selecionados para validacao da moedados pedidos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				    For nI := 1 To Len(aF4For)    
				    	If aF4For[nI][1]
				    		AAdd(aMoedaAux,aF4For[nI])
				    	EndIf
				    Next nI		
			   /*	    
				    If Len(aMoedaAux) > 0
					    For nJ := 1 To Len(aMoedaAux)
					       	If aMoedaAux[nJ][6] <> AllTrim(GetMV("MV_MOEDA" + AllTrim(Str(Max(M->F1_MOEDA,1)))))
					       		If FunName() == "MATA102N"
						   			Alert(STR0143 + STR0144 + AllTrim(RetTitle("FL_REMITO")) + ".")
						   		ElseIf	FunName() == "MATA101N"              
						   			Alert(STR0143 + STR0145)
						   		EndIf	
						   		Exit
						   	EndIf
						Next nI		
					EndIf
				 */	                           
					For nx	:= 1 to Len(aF4For)
						If aF4For[nx][1] // .and. aF4For[nx][6] == AllTrim(GetMV("MV_MOEDA" + AllTrim(Str(Max(M->F1_MOEDA,1)))))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Posiciona Fornecedor                                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							dbSelectArea("SA2")
							dbSetOrder(1)
							MsSeek(xFilial()+cA100For+cLoja)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Posiciona Pedido de Compra                               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							dbSelectArea("SC7")
							dbSetOrder(9)
							cSeek := ""
							cSeek += xFilEnt(xFilial())+cA100For
							cSeek += aF4For[nx][2]+aF4For[nx][3]
							MsSeek(cSeek)
							If lZeraCols
								aCols		:= {}
								lZeraCols	:= .F.
								MaFisClear()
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
										LxA103SC7ToaCols(SC7->(RecNo()),,nSlDPed,cItem)
										cItem := Soma1(cItem)
									EndIf
								Endif

								dbSelectArea("SC7")
								dbSkip()
							EndDo
						EndIf
					Next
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
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()
SetKey(VK_F4,bSavSetKey)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)

RestArea(aAreaSA2)
RestArea(aAreaSC7)
RestArea(aArea)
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
Local aButtons	  := { {'PESQUISA',{||A103VisuPC(aArrSldo[oQual:nAt][2])},OemToAnsi(STR0059)} } //"Visualiza Pedido"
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

If lContinua

	If MaFisFound('NF') .Or. !lUsaFiscal
		If cTipo == 'N'
			#IFDEF TOP

				If lFiltraQry
					cFiltraQry	:=	""
					cPet	:= LocxPEt(43)
					cFiltraQry	+=	ExecTemplate(cPet,.F.,.F.)
					cPe	:= LocxPE(43)
					cFiltraQry	+= Iif(!Empty(cPet)," AND ","") + ExecBlock(cPe,.F.,.F.)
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
					cQuery += "C7_FILIAL = '"+xFilEnt(xFilial("SC7"))+"' AND "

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
					If (SuperGetMV("MV_RESTNFE") == "S" .And. (cAliasSC7)->C7_CONAPRO == "B") .Or. (cAliasSC7)->C7_TPOP == "P"
						dbSkip()
						Loop
					EndIf

					If Empty((cAliasSC7)->C7_RESIDUO)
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
								cFiltraQry += Iif(!Empty(cPet)," AND ","") + Execblock(cPe,.F.,.F.)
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
											SB1->(MsSeek(xFilial("SB1")+(cAliasSC7)->C7_PRODUTO))
											aArrayF4[Len(aArrayF4)][nX] := SB1->B1_GRUPO                            									
										EndIf
										If Alltrim(aCampos[nX][1]) == "C7_CODITE"
											SB1->(dbSetOrder(1))
											SB1->(MsSeek(xFilial("SB1")+(cAliasSC7)->C7_PRODUTO))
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
					EndIf
					(cAliasSC7)->(dbSkip())
				EndDo

				If !Empty(aArrayF4)

					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE OemToAnsi(STR0025+" - <F6> ") Of oMainWnd PIXEL //"Selecionar Pedido de Compra ( por item )"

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
						@ 15  ,4   SAY OemToAnsi(STR0063) Of oDlg PIXEL SIZE 47 ,9 //"Produto"
						@ 14  ,30  MSGET cVar PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
					Else
						@ 15  ,4   SAY OemToAnsi(STR0064) Of oDlg PIXEL SIZE 120 ,9 //"Selecione o Pedido de Compra"
					EndIf


					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()},,aButtons)

					If nOpca == 1   
						dbSelectArea("SC7")
						MsGoto(aArrSldo[nSavQual][2])
			/*			If AllTrim(GetMV("MV_MOEDA" + AllTrim(Str(SC7->C7_MOEDA)))) <> AllTrim(GetMV("MV_MOEDA" + AllTrim(Str(M->F1_MOEDA))))
							If FunName() == "MATA102N"
						   		Alert(STR0143 + STR0144 + AllTrim(RetTitle("FL_REMITO")) + ".")
						   	ElseIf	FunName() == "MATA101N"              
						   		Alert(STR0143 + STR0145)
						   	EndIf	
						Else	*/					   	
							LxA103SC7ToaCols(aArrSldo[nSavQual][2],n,aArrSldo[nSavQual][1])
			//			EndIf	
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
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()

SetKey(VK_F4,bSavSetKey)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)
RestArea(aAreaSA2)
RestArea(aAreaSC7)
RestArea(aAreaSB1)
RestArea(aArea)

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
Function LxA103SC7ToaCols(nRecSC7,nItem,nSalPed,cItem,lPreNota,aRateio)

Local aArea		:= GetArea()
Local aAreaSC7	:= SC7->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aRefSC7   := MaFisSXRef("SC7")
Local nX        := 0
Local lRateioPC := SuperGetMv("MV_NFEDAPC")
Local nValItem	:= 0
Local cTipConv := GetNewPar("MV_ALTTXNF",'1')
Local nTaxaNf	:= 0   
Local nTaxaPed	:= 0
DEFAULT lPreNota := .F.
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
		ElseIf ( aHeader[nX][10] <> "V")
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2],.T.)
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next nX
	nItem := Len(aCols)
EndIf

dbSelectArea("SC7")
MsGoto(nRecSC7)

dbSelectArea("SB1")
dbSetOrder(1)
MsSeek(xFilial("SB1")+SC7->C7_PRODUTO)

dbSelectArea("SF4")
dbSetOrder(1)
MsSeek(xFilial()+SC7->C7_TES)

If SC7->(!Eof())
	cCondicao := SC7->C7_COND
	If MaFisFound()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia a Carga do item nas funcoes MATXFIS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaFisIniLoad(nItem)
		nTaxaNF		:= Iif(MaFisRet(,'NF_TXMOEDA')==0,Recmoeda(dDatabase,M->F1_MOEDA),MaFisRet(,'NF_TXMOEDA'))
		nTaxaPed	:= Iif(cTipConv=='1',Iif(SC7->C7_TXMOEDA=0,RecMoeda(SC7->C7_EMISSAO,SC7->C7_MOEDA),SC7->C7_TXMOEDA),RecMoeda(dDatabase,SC7->C7_MOEDA))
		nValItem:= xMoeda(LxA103CReaj(SC7->C7_REAJUST,lReajuste),SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3('D1_VUNIT')[2],nTaxaPed,nTaxaNF)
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
					MaFisLoad(aRefSc7[nX][2],NoRound(nSalPed*nValItem,TamSX3('D1_TOTAL')[2]),nItem)
				Endif
			Case aRefSc7[nX][2] == "IT_DESCONTO"
				If !lPreNota
					MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_VLDESC,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF) ,nItem)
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
				If lRateioPC
					MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_SEGURO,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[1] +=xMoeda(SC7->C7_SEGURO,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )   
				EndIf
			Case aRefSc7[nX][2] == "IT_DESPESA" 
				If lRateioPC
					MaFisLoad(aRefSc7[nX][2],xMoeda(SC7->C7_DESPESA,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[2] +=xMoeda(SC7->C7_DESPESA,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )   
				EndIf
			Case aRefSc7[nX][2] == "IT_FRETE" 
				If lRateioPC
					MaFisLoad(aRefSc7[nX][2],xMoeda( SC7->C7_VALFRE,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),nItem)
				Else
					aRateio[3] +=xMoeda( SC7->C7_VALFRE,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF )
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
	For nCntFor := 1 To Len(aHeader)
		Do Case
		Case Trim(aHeader[nCntFor,2]) == "D1_COD"
			aCols[nItem,nCntFor] := SC7->C7_PRODUTO
		Case Trim(aHeader[nCntFor,2]) == "D1_TOTAL"
			If !lPreNota
				aCols[nItem,nCntFor] :=  NoRound(nSalPed*xMoeda( LxA103CReaj(SC7->C7_REAJUST,lReajuste),SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,,nTaxaPed,nTaxaNF),TamSX3('D1_TOTAL')[2])
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_TES" .And. !Empty(SC7->C7_TES)
			aCols[nItem,nCntFor] := SC7->C7_TES
		Case Trim(aHeader[nCntFor,2]) == "D1_PEDIDO"
			aCols[nItem,nCntFor] := SC7->C7_NUM
		Case Trim(aHeader[nCntFor,2]) == "D1_QUANT"
			If !lPreNota
				aCols[nItem,nCntFor] := nSalPed
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_VUNIT"
			If !lPreNota
				aCols[nItem,nCntFor] := xMoeda(LxA103CReaj(SC7->C7_REAJUST,lReajuste),SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VUNIT")[2],nTaxaPed,nTaxaNF)    
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_ITEMPC"
			aCols[nItem,nCntFor] := SC7->C7_ITEM
		Case Trim(aHeader[nCntFor,2]) == "D1_LOCAL"
			aCols[nItem,nCntFor] := SC7->C7_LOCAL
		Case Trim(aHeader[nCntFor,2]) == "D1_CC"
			aCols[nItem,nCntFor] := SC7->C7_CC
		Case Trim(aHeader[nCntFor,2]) == "D1_ITEMCTA"			// Item Contabil
			aCols[nItem,nCntFor] := Iif( Empty(SC7->C7_ITEMCTA), SB1->B1_ITEMCC, SC7->C7_ITEMCTA )
		Case Trim(aHeader[nCntFor,2]) == "D1_CONTA"				// Conta Contabil
			aCols[nItem,nCntFor] := Iif( Empty(SC7->C7_CONTA), SB1->B1_CONTA, SC7->C7_CONTA )
		Case Trim(aHeader[nCntFor,2]) == "D1_CLVL"				// Classe de Valor
			aCols[nItem,nCntFor] := Iif( Empty(SC7->C7_CLVL), SB1->B1_CLVL, SC7->C7_CLVL )
		Case Trim(aHeader[nCntFor,2]) == "D1_UM"
			aCols[nItem,nCntFor] := SC7->C7_UM
		Case Trim(aHeader[nCntFor,2]) == "D1_SEGUM"
			aCols[nItem,nCntFor] := SC7->C7_SEGUM
		Case Trim(aHeader[nCntFor,2]) == "D1_QTSEGUM"
			If !lPreNota
				aCols[nItem,nCntFor] := SC7->C7_QTSEGUM
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_DESC"
			If !lPreNota
				aCols[nItem,nCntFor] := SC7->C7_DESC
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_VALDESC"
			If !lPreNota
				aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VLDESC,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VALDESC")[2],nTaxaPed,nTaxaNF)  
			EndIf
		Case Trim(aHeader[nCntFor,2]) == "D1_CODGRP" 	
			aCols[nItem,nCntFor] := SB1->B1_GRUPO
		Case Trim(aHeader[nCntFor,2]) == "D1_CODITE" 	
			aCols[nItem,nCntFor] := SB1->B1_CODITE
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP1"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP1,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_BASIMP1")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP2"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP2,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_BASIMP2")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP3"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP3,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_BASIMP3")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP4"    
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP4,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_BASIMP4")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_BASIMP5"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_BASIMP5,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_BASIMP5")[2],nTaxaPed,nTaxaNF)  

		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP1"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP1,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VALIMP1")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP2"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP2,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VALIMP2")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP3"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP3,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VALIMP3")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP4"    
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP4,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VALIMP4")[2],nTaxaPed,nTaxaNF)  
		Case Trim(aHeader[nCntFor,2]) == "D1_VALIMP5"
			aCols[nItem,nCntFor] :=xMoeda(SC7->C7_VALIMP5,SC7->C7_MOEDA,M->F1_MOEDA,dDatabase,TamSX3("D1_VALIMP5")[2],nTaxaPed,nTaxaNF)  
		EndCase

	Next nCntFor	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a chamada do ponto de entrada                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "MT103IPC" )
		ExecBlock( "MT103IPC", .F., .F.,{nItem})
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizar os arrays do Fiscal (Matxfis)                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaColsToFis(aHeader,aCols,nItem,"MT100",.T.)
Eval(bDoRefresh) //Atualiza o folder financeiro.
Eval(bListRefresh)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Produto possui TE Padrao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisFound()
	Do Case
	Case Empty(SC7->C7_TES) .And. !Empty(SB1->B1_TE)
		MaFisAlt("IT_TES",SB1->B1_TE,nItem)
		MaFisToCols(aHeader,aCols,,"MT100")	
	Case !Empty(SC7->C7_TES)
		MaFisAlt("IT_TES",SC7->C7_TES,nItem)
		MaFisToCols(aHeader,aCols,,"MT100")	
	EndCase	
EndIf
RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSC7)
RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103NFORI³ Autor ³ Edson Maricate        ³ Data ³16.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a chamada da Tela de Consulta a NF original            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103                                                    ³±±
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
	MsSeek(xFilial()+aCols[n][nPosTes])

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
			Help('   ',1,'A103TPNFOR')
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
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()

SetKey(VK_F4,bSavKeyF4)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)
SetKey(VK_F9,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)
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
MaFisAlt("IT_RECORI",nRecSD2,nItem)
MaFisAlt("NF_UFORIGEM",SF2->F2_EST)         
Eval(bDoRefresh) //Atualiza o folder financeiro.
Eval(bListRefresh)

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
Local nValorTotal:= aCols[n][aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) == "TOTAL"})]
Local nValorUnit := aCols[n][aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "PRCVEN|VUNIT"})]
Local nQuant	 := aCols[n][aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) == "QUANT"})]                          
Local nValorDesc := aCols[n][aScan(aHeader,{|x| AllTrim(Subs(x[2],4)) $ "DESCON|VALDESC"})]
DbSelectArea("SD1")

If nRecSD1 <> 0
	MsGoto(nRecSD1)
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
MaFisLoad("IT_NFORI",SD1->D1_DOC,nItem)
MaFisLoad("IT_SERORI",SD1->D1_SERIE,nItem)
MaFisLoad("IT_RECORI",nRecSD1,nItem)
MaFisLoad("IT_QUANT",nQuant,nItem)
MaFisLoad("IT_PRCUNI",nValorUnit ,nItem)
MaFisLoad("IT_DESCONTO",nValorDesc,nItem)
MaFisEndLoad(nItem)
MaFisRef("IT_VALMERC","MT100",nValorTotal)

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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o prefixo do titulo a ser gerado                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cPrefixo)
	cPrefixo := &(SuperGetMV("MV_2DUPREF"))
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
			MsSeek(xFilial()+cNatureza)
			dbSelectArea("SE2")
			RecLock("SE2",.T.)
			SE2->E2_FILIAL		:= xFilial('SE2')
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
			SE2->E2_VLCRUZ := xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMIS1)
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
		MsSeek(xFilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD+SD1->D1_ITEMORI)
		RecLock("SD2",.F.)
		Replace D2_QTDEDEV With IIf( D2_QTDEDEV - SD1->D1_QUANT > 0 , D2_QTDEDEV - SD1->D1_QUANT , 0 )
		Replace D2_VALDEV  With IIf( D2_VALDEV  - SD1->D1_TOTAL > 0 , D2_VALDEV  - SD1->D1_TOTAL , 0 )
		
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
MsSeek(xFilial()+SD1->D1_NUMSEQ)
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
	Replace D3_FILIAL  With xFilial()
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
	If MsSeek(xFilial()+SD1->D1_COD+SD1->D1_OP)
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
If !MsSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inverte a TES para que a funcao B2ATUCOMD1 entanda como estorno. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD1")
	RecLock("SD1",.F.)
	SD1->D1_TES := Soma1("5"+SubStr(SD1->D1_TES,2))
	MsUnlock()
	dbSelectArea("SB2")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o controle de Poder de 3os.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ESTOQUE=='S'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o saldo atual (VATU) com os dados do SD1     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		B2AtuComD1(-1,SD1->D1_SKIPLOTE)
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
	If MsSeek(xFilial()+cA100For+cLoja+SD1->D1_COD)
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
	If MsSeek(xFilial()+cA100For+cLoja+SD1->D1_COD)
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
Function LxMaCanDelF1(nRecSF1,aRecSC5,aRecSE2,lCanDelFr,lCanDelDp,lRemito,lRSAuto,cOrigFin)
Local lEofSD3  := .T.
Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSF8	:= SF8->(GetArea())
Local aStruSD1  := {}
Local aStruSE2  := {}

Local lQuery    := .F.
Local lRetorno		:= .F.
Local l100Del	:= ExistBlock('A100DEL')
Local lEstNeg   := (SuperGetMv('MV_ESTNEG')=='S')
Local lExcluiNeg:= SuperGetMV("MV_EXCLNFN")
Local dDataFec	:= SuperGetMV("MV_ULMES")
Local nPosLote	:= 0
Local nX		:= 0
Local aLotes	:= {}
Local cPrefixo  := ""
Local cSeekDCF  := ""
Local cQuery    := ""
Local cAliasSD1 := "SD1"
Local cAliasSE2 := "SE2"
Local nRecSD1	
Local aAreaSCU  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aRecSC5 := {}
DEFAULT aRecSE2 := {}
DEFAULT lCanDelFr	:=	.F.
DEFAULT lCanDelDp	:=	.F.
DEFAULT lRemito  	:=	.F.
DEFAULT cOrigFin 	:=	"MATA100"

If nRecSF1 <> Nil
	dbSelectArea("SF1")
	MsGoto(nRecSF1)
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
Case Empty(SF1->F1_STATUS)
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
If (cPaisLoc <> "BRA") .And. SuperGetMv('MV_SOLNCP')
	aAreaSCU := SCU->(GetArea())
	SCU->(dbSetOrder(2))
	If SCU->(MsSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE))
		Help(" ",1,"MA055007")
		lRetorno :=	.F.
	EndIf
	RestArea(aAreaSCU)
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
While !Eof().And. (cAliasSD1)->D1_FILIAL == xFilial('SD1') .And.;
		(cAliasSD1)->D1_DOC == SF1->F1_DOC .And.;
		(cAliasSD1)->D1_SERIE == SF1->F1_SERIE .And.;
		(cAliasSD1)->D1_FORNECE == SF1->F1_FORNECE .And.;
		(cAliasSD1)->D1_LOJA == SF1->F1_LOJA .And. lRetorno
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o Arquivo SF4.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SF4')
	dbSetOrder(1)
	MsSeek(xFilial()+(cAliasSD1)->D1_TES)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a posicao do Pedido de Vendas  (Devolucao)          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_NUMPV)
		dbSelectArea('SC5')
		If MsSeek(xFilial()+(cAliasSD1)->D1_NUMPV)
			aAdd(aRecSC5,SC5->(RecNo()))
		EndIf
		dbSelectArea('SC6')
		dbSetOrder(1)
		If MsSeek(xFilial()+(cAliasSD1)->D1_NUMPV+(cAliasSD1)->D1_ITEMPV)
			If SC6->C6_QTDLIB+SC6->C6_QTDVEN+SC6->C6_QTDENT <> 0
				If Aviso(OemToAnsi(STR0115),OemToAnsi(STR0116),OemToAnsi(STR0117)) == 2 //"O pedido de vendas gerado pelo Docto. de devolucao ja foi liberado ou atendido e nao sera excluido. Deseja continuar ?"###"Continua"###"Abandona"
					lRetorno := .F.
					Exit
				EndIf
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trava os registros do SC7.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_PEDIDO)
		dbSelectArea('SC7')
		dbSetOrder(14)
		If MsSeek(xFilial()+(cAliasSD1)->D1_PEDIDO+(cAliasSD1)->D1_ITEMPC)
			If !SoftLock('SC7')
				lRetorno := .F.
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trava os registros do SD7 e SD3                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_NUMCQ)
		dbSelectArea("SD7")
		dbSetOrder(1)
		If MsSeek(xFilial("SD7")+(cAliasSD1)->D1_NUMCQ+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL)
			While !Eof() .And.lRetorno .And. xFilial("SD7") == SD7->D7_FILIAL .And.;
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
					If lRetorno .And. MsSeek(xFilial("SD3")+SD7->D7_NUMSEQ)
						While !Eof() .And. lRetorno .And. SD3->D3_FILIAL == xFilial("SD3") .And.;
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
	If lRetorno .And. SF4->F4_PODER3=="R"
		dbSelectArea("SB6")
		dbSetOrder(3)
		MsSeek(xFilial()+(cAliasSD1)->D1_NUMSEQ+(cAliasSD1)->D1_COD+'R')
		While ( !Eof() .And. lRetorno .And. xFilial("SB6") == SB6->B6_FILIAL .And.;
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
	If lRetorno .And. !Empty((cAliasSD1)->D1_CBASEAF)
		dbSelectArea('SN1')
		dbSetOrder(1)
		If MsSeek(xFilial()+(cAliasSD1)->D1_CBASEAF)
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
	If lRetorno .And. !Empty((cAliasSD1)->D1_CODCIAP)
		dbSelectArea('SF9')
		dbSetOrder(1)
		If MsSeek(xFilial()+(cAliasSD1)->D1_CODCIAP)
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
		Help("  ",1,"BLQINVENT",,(cAliasSD1)->D1_COD+STR0118+(cAliasSD1)->D1_LOCAL,1,11) //"Armazem: "
		lRetorno := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se algum produto ja foi distribuido                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Localiza((cAliasSD1)->D1_COD)
		dbSelectArea('SDA')
		dbSetOrder(1)
		If lRetorno .And. MsSeek(xFilial()+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL+(cAliasSD1)->D1_NUMSEQ+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA)
			If !(SDA->DA_QTDORI == SDA->DA_SALDO)
				Help(" ",1,"SDAJADISTR")
				lRetorno := .F.
			EndIf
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
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. lRemito
		#IFNDEF TOP
			nRecSD1	:=	(cAliasSD1)->(Recno())
		#ENDIF
		SD1->(DbSetOrder(10))
		If SD1->(MsSeek(xFilial()+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_DOC))
			Help(' ',1,'NAOEXCLREM',,SD1->D1_ESPECIE+" "+SD1->D1_SERIE+"/"+SD1->D1_DOC,1,11)
			lRetorno := .F.
		Endif
		#IFNDEF TOP
			(cAliasSD1)->(DbGoTo(nRecSD1))
		#ENDIF
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Servico do WMS - Se necessario, trava o DCF.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno .And. !Empty((cAliasSD1)->D1_SERVIC) .And. (SuperGetMV('MV_INTDL')=='S')
		DCF->(dbSetOrder(2)) //-- FILIAL+SERVIC+DOCTO+SERIE+CLIFOR+LOJA+CODPRO
		If DCF->(MsSeek(cSeekDCF:=xFilial('DCF')+(cAliasSD1)->D1_SERVIC+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_COD, .F.))
			Do While !DCF->(Eof()) .And. cSeekDCF==DCF->DCF_FILIAL+DCF->DCF_SERVIC+DCF->DCF_DOCTO+DCF->DCF_SERIE+DCF->DCF_CLIFOR+DCF->DCF_LOJA+DCF->DCF_CODPRO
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
		If lRetorno .And. Rastro((cAliasSD1)->D1_COD).And. SF4->F4_ESTOQUE=='S'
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
		If lRetorno .And. !lEstNeg .And. SF4->F4_ESTOQUE == "S"
			SB2->(dbSetOrder(1))
			If SB2->(dbSeek(xFilial('SB2')+(cAliasSD1)->D1_COD+(cAliasSD1)->D1_LOCAL, .F.))
				nSaldoB2 := (SB2->B2_QATU-(cAliasSD1)->D1_QUANT)
				If QtdComp(nSaldoB2)<QtdComp(0)
					If lExcluiNeg
						lRetorno := (Aviso(STR0119,'O Saldo do Prod/Loc ' + AllTrim((cAliasSD1)->D1_COD)+'/'+(cAliasSD1)->D1_LOCAL + ' ficara negativo apos a Exclusao (' + AllTrim(Str(nSaldoB2)) + '). Continua?',{'Aborta',STR0116}) == 2) //"Atencao"###"Continua"
					Else
						Aviso(STR0119,'O Saldo do Prod/Loc ' + AllTrim(SD1->D1_COD)+'/'+SD1->D1_LOCAL + ' ficara negativo apos a Exclusao (' + AllTrim(Str(nSaldoB2))+") ",{'Aborta'}) //"Atencao"
						lRetorno := .F.
					EndIf					
				ElseIf QtdComp(nSaldoB2)<QtdComp(SB2->B2_RESERVA)
					If lExcluiNeg
						lRetorno := (Aviso(STR0119,'O Saldo do Prod/Loc ' + AllTrim((cAliasSD1)->D1_COD)+'/'+(cAliasSD1)->D1_LOCAL + ' ficara Menor que o Saldo em Reserva apos a Exclusao (' + AllTrim(Str(nSaldoB2)) + '). Continua?',{'Aborta',STR0116}) == 2) //"Atencao"###"Continua"
					Else
						Aviso(STR0119,'O Saldo do Prod/Loc ' + AllTrim(SD1->D1_COD)+'/'+SD1->D1_LOCAL + ' ficara Menor que o Saldo em Reserva apos a Exclusao (' + AllTrim(Str(nSaldoB2))+")",{'Aborta'}) //"Atencao"
						lRetorno := .F.
					EndIf
				EndIf
			EndIf	
		EndIf				
	Endif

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
				dbSeek(xFilial()+aLotes[nx,6])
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
If lRetorno
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Prefixo correto da Nota fiscal de Entrada         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPrefixo	:= IIf(Empty(SF1->F1_PREFIXO),&(SuperGetMV("MV_2DUPREF")),SF1->F1_PREFIXO)	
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
			cQuery    += "SE2.E2_TIPO='NF ' AND "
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
		MsSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DUPL)
		#IFDEF TOP
		EndIf
		#ENDIF
	aRecSE2	:=	{}
	While ( !Eof() .And. lRetorno .And.;
			xFilial("SE2") == (cAliasSE2)->E2_FILIAL .And.;
			SF1->F1_FORNECE == (cAliasSE2)->E2_FORNECE .And.;
			SF1->F1_LOJA == (cAliasSE2)->E2_LOJA .And.;
			cPrefixo == (cAliasSE2)->E2_PREFIXO .And.;
			SF1->F1_DUPL == (cAliasSE2)->E2_NUM )
		If (cAliasSE2)->E2_TIPO == IIf(cPaisLoc == "BRA",MVNOTAFIS,Substr(SF1->F1_ESPECIE,1,3))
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
	If MsSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DOC)
		While !Eof().And. lRetorno .And. xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DOC==;
				E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM
			If !(SE1->E1_TIPO$ MV_CRNEG)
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
Local nPosPerc	:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local lRet 		:= .T.

If !aCols[n][Len(aCols[n])]
	If aCols[n][nPosPerc] == 0
		Help('   ',1,'A103PERC')  // Percentual invalido
		lRet	:= .F.
	EndIf
EndIf

Return lRet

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
Local nPosPerc	:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local nTotPerc	:= 0
Local lRet 		:= .T.

For nx	:= 1 to Len(aCols)
	If !aCols[nx][Len(aCols[nx])]
		nTotPerc += aCols[nx][nPosPerc]
	EndIf
Next

If nTotPerc > 0 .And. nTotPerc <> 100
	Help('   ',1,'A103TOTRAT') // Total do rateio nao bate 100%
	lRet	:= .F.
EndIf

Return lRet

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
Function LxA103Cond(cCondicao,oDescri,cDescri,lInclui)

Local lRet := Empty(cCondicao)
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

dbSelectArea("SCQ")
dbSetOrder(2)
If !Empty(SC7->C7_NUMCOT)
	dbSelectArea("SC1")
	dbSetOrder(5)
	MsSeek(xFilial() + SC7->C7_NUMCOT + SC7->C7_PRODUTO)
	While !EOF() .and. xFilial()+SC7->C7_NUMCOT+SC7->C7_PRODUTO==C1_FILIAL+C1_COTACAO+C1_PRODUTO
		AADD( aLibera, {C1_DATPRF,C1_QUJE,Recno()} )
		dbSkip()
	EndDo
	aLibera:=aSort( aLibera,,, { | x , y | x[1] < y[1] } )
	For nx:=Len(aLibera) to 1 Step -1
		MsGoto(aLibera[nx][3])
		dbSelectArea("SCQ")
		MsSeek(xFilial()+SC1->C1_NUM+SC1->C1_ITEM)
		nQuantLib := SD1->D1_QUANT
		While !Eof() .And. CQ_FILIAL+CQ_NUMSC+CQ_ITSC==xFilial()+SC1->C1_NUM+SC1->C1_ITEM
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
				MsSeek(xFilial()+SCQ->CQ_PRODUTO+SCQ->CQ_LOCAL)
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
		MsSeek(xFilial()+SC7->C7_NUM+SC7->C7_ITEM)
		nQuantLib := SD1->D1_QUANT
		cCondicao := "CQ_FILIAL+CQ_NUMAE+CQ_ITAE==xFilial()+SC7->C7_NUM+SC7->C7_ITEM"
	Else
		dbSelectArea("SC1")
		If MsSeek(xFilial()+SC7->C7_NUMSC+SC7->C7_ITEMSC)
			dbSelectArea("SCQ")
			MsSeek(xFilial()+SC1->C1_NUM+SC1->C1_ITEM)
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
			MsSeek(xFilial()+SCQ->CQ_PRODUTO+SCQ->CQ_LOCAL)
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A103Custo³ Autor ³ Edson Maricate         ³ Data ³27.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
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
Function LxA103Custo(nItem)
Local aCusto := {}
Local aRet   := {}
Local nPos   := 0
Local nValIV := 0
Local nX     := 0

If (Type('l103Auto') <> 'U' .And. l103Auto) .and. (nPos:= aScan(aAutoItens[nItem],{|x|Trim(x[1])== "D1_CUSTO" })) > 0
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
Else
	//Tirar o valor dos impostos variaveis que incidem na nota
	nValIV	:=	MaRetIncIV(nItem,'2')
	If SD1->D1_COD == Left(SuperGetMV('MV_PRODIMP'), Len(SD1->D1_COD))
		aADD(aCusto,{MaFisRet(nItem,"IT_TOTAL")-IIF(cTipo == "P".Or.SF4->F4_IPI=="R",0,MaFisRet(nItem,"IT_VALIPI"))+MaFisRet(nItem,"IT_VALICM")+MaFisRet(nItem,"IT_VALCMP")-If(SF4->F4_INCSOL=="S",MaFisRet(nItem,"IT_VALSOL"),0)-nValIV,;
			{},;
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

	Else
		aADD(aCusto,{MaFisRet(nItem,"IT_TOTAL")-IIF(cTipo == "P".Or.SF4->F4_IPI=="R",0,MaFisRet(nItem,"IT_VALIPI"))+MaFisRet(nItem,"IT_VALCMP")-If(SF4->F4_INCSOL=="S",MaFisRet(nItem,"IT_VALSOL"),0)-nValIV,;
			{},;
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao considerar o custo de uma entrada por devolucao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Sergio Fuzinaka - 06.06.02 ÄÙ
If SD1->D1_TIPO == "D" .And. SF4->F4_DEVZERO == "2"
	aRet := {{0,0,0,0,0}}
Else
	aRet := RetCusEnt(aDupl,aCusto,cTipo)
	If SF4->F4_AGREG == "N"
		For nX := 1 to Len(aRet[1])
			aRet[1][nX] := If(aRet[1][nX]>0,aRet[1][nX],0)
		Next nX
	EndIf
Endif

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
Local cZerar 	:= GetNewPar("MV_ZERADIG","12")
Local cVarCont	:= Right(aCfgNF[5],2)+"_ITEM"
Local cItem		:= ""
Local lZerar	:= .F.

If (aCfgNF[2]  == "SA1" .And. Right(cZerar,1) == "1") .Or.;
	   (aCfgNF[2]  == "SA2" .And. Left(cZerar,1) == "1") 
	lZerar	:= .T.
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
			cVarCont := aCfgNF[5]+"->"+cVarCont
			aCols[Len(aCols)][nX] 	:= IIF(cItem<>Nil,cItem,StrZero(1,Len(&cVarCont)))
		ElseIf ( aHeader[nX][10] <> "V")
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2],.T.)
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
	Next nX
	oGetDados:Refresh()
EndIf   


Return aCols
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TotalQtd  ºAutor  ³Alexandre Silva     º Data ³  20/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona o browse de contador de quantidade                 º±±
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

oBSomaQtd:Disable()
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
If cMemVar == 'M->'+cPref+'_COD'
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
	If Empty(cMemVar) 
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
			If nIteFound <> 0
				nOldQtd	:= aCols[OGETDADOS:OBROWSE:NAT,nPosQtd]
				nNewQtd := &cMemVar
				lAltera	:= .T.
			Else
				cNewPro := aCols[OGETDADOS:OBROWSE:NAT,nPosCod]
				nNewQtd := &cMemVar
				lInclui	:= .T.				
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
			oBSomaItens:AARRAY[nIteFound,2] += nNewQtd 
			oBSomaItens:AARRAY[nIteFound,2] -= nOldQtd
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
Function AtuLoadQt()
Local cPref		:= 	Right(aCfgNF[5],2)
Local nPosQtd 	:= 	aScan(aHeader,{|x| AllTrim(x[2]) == (cPref + '_QUANT')} )
Local nPosCod	:=	aScan(aHeader,{|x| AllTrim(x[2]) == (cPref + '_COD')} )
Local nItem		:=	0
Local nVlrTot	:=	0
           

For nItem := 1 to Len(aCols)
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
Next nItem

nTotQtIte := nVlrTot
oBSomaItens:Refresh()

If ! aoSbx[1]:lActive .Or. ! oBSomaItens:lActive
	aoSbx[1]:Enable()
	oBSomaItens:Enable()			
EndIf		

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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LxN466ForF6 ³ Autor ³ Gilson da Silva     ³ Data ³07.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de importacao de Nota Fiscal de Entrada/Saida para o  ³±±
±±³			   rateio do custo dos produtos na emissao da Nota de Debito/Credito ³±±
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
Local aAreaSF1 		:= SF1->(GetArea())
Local aAreaSD2 		:= SD2->(GetArea())
Local aAreaSF2 		:= SF2->(GetArea())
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
Local cPerg			:= "MT466E"
Local cPe			:= LocxPE(45)
Local cPet			:= LocxPEt(45)
Local cOldFilter    := ' ' 
Local cAlias		:= ' '
Local nIndex        := 0
Local lPerg			:=	.F.
#IFDEF TOP
	lQuery	:=	TcSrvType()<>"AS/400"
#ENDIF

//Cria as perguntas no SX1
CriaSX1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os campos de cabeçalho obrigatorios  ³
//³para o calculo de impostos  estão preenchidos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DBSetOrder(2))
If  (StrZero(nTipo,2) $ '06/07')    // NCP / NDI
	If Empty(M->F2_CLIENTE).Or.Empty(M->F2_LOJA).Or. Empty(M->F2_DOC).Or. Iif(cPaisLoc=="ARG",Empty(M->F2_SERIE),.F.)
		Aviso(STR0038,STR0075,{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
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
	SX1->(DbSeek(cPerg+'02'))
	Reclock('SX1',.F.)
	Replace	X1_CNT01	With	M->F2_CLIENTE
	MsUnLock()
	SX1->(DbSeek(cPerg+'03'))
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
				SF4->(MsSeek(xFilial()+mv_par04))
				If SF4->F4_ESTOQUE <> "S" .Or. ( SF4->F4_QTDZERO <> "1" )
					Aviso(STR0119,STR0155, {STR0148},2)
					lPerg	:=	.F.
				Endif
			Else
				Aviso(STR0119,STR0156, {STR0148},2)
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
			
		aCols	 :=	{}
		For nSF1:=1 To Len(aRecs)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os itens da nota de origem                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF1->(DbGoto(aRecs[nSF1]))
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
				MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			EndIf
			While !Eof() .And. (cAliasSD1)->D1_FILIAL==xFilial("SD1") .And.;
				(cAliasSD1)->D1_DOC 	== SF1->F1_DOC 		.And.;
				(cAliasSD1)->D1_SERIE 	== SF1->F1_SERIE 	.And.;
				(cAliasSD1)->D1_FORNECE	== SF1->F1_FORNECE 	.And.;
				(cAliasSD1)->D1_LOJA 	== SF1->F1_LOJA
				
				If SF1->F1_FORMUL==(cAliasSD1)->D1_FORMUL .And. 	Empty((cAliasSD1)->D1_ORIGLAN)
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

					If	!Empty(cPet)
						ExecTemplate(cPet,.F.,.F.)
					Endif
					If	!Empty(cPe)
						ExecBlock(cPe,.F.,.F.)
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
	Endif
	
ElseIf (StrZero(nTipo,2)  $ '08/09')     // NCI/NDP
	If Empty(M->F1_FORNECE).Or.Empty(M->F1_LOJA).Or. Empty(M->F1_DOC).Or. Iif(cPaisLoc=="ARG",Empty(M->F1_SERIE),.F.)
		Aviso(STR0038,STR0075,{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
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
	SX1->(DbSeek(cPerg+'02'))
	Reclock('SX1',.F.)
	Replace	X1_CNT01	With	M->F1_FORNECE
	MsUnLock()
	SX1->(DbSeek(cPerg+'03'))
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
				SF4->(MsSeek(xFilial()+mv_par04))
				If SF4->F4_ESTOQUE <> "S" .Or. ( SF4->F4_QTDZERO <> "1" )
					Aviso(STR0119,STR0155, {STR0148},2)
					lPerg	:=	.F.
				Endif
			Else
				Aviso(STR0119,STR0156, {STR0148},2)
				lPerg	:=	.F.
			Endif
		Endif
	EndDo
	
	SX3->(DbSetOrder(1))
	SX3->(dbSeek("SF1"))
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
		aCols	 :=	{}
		For nSF1:=1 To Len(aRecs)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os itens da nota de origem                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF1->(DbGoto(aRecs[nSF1]))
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
				MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			EndIf
			While !Eof() .And. (cAliasSD1)->D1_FILIAL==xFilial("SD1") .And.;
				(cAliasSD1)->D1_DOC 	== SF1->F1_DOC 		.And.;
				(cAliasSD1)->D1_SERIE 	== SF1->F1_SERIE 	.And.;
				(cAliasSD1)->D1_FORNECE	== SF1->F1_FORNECE 	.And.;
				(cAliasSD1)->D1_LOJA 	== SF1->F1_LOJA
				
				If SF1->F1_FORMUL==(cAliasSD1)->D1_FORMUL .And. 	Empty((cAliasSD1)->D1_ORIGLAN)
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
					If nPConta 	>	0	;	aCols[nX,nPConta]		:= (cAliasSD1)->D1_CONTA	; 	Endif
					If nPItemCta>	0 	; 	aCols[nX,nPItemCta]	:= (cAliasSD1)->D1_ITEMCTA	; 	Endif
					If nPCCusto >	0 	; 	aCols[nX,nPCCusto] 	:= (cAliasSD1)->D1_CC 		; 	Endif 
					If nPNfOri >	0 	; 	aCols[nX,nPNfOri]		:= (cAliasSD1)->D1_DOC  	; 	Endif
					If nPSeriOri >	0 	; 	aCols[nX,nPSeriOri]	:= (cAliasSD1)->D1_SERIE	; 	Endif
   				If nPItemOri >	0 	; 	aCols[nX,nPItemOri]	:= (cAliasSD1)->D1_ITEM 	; 	Endif
					If nPPeso	<>	0	;	aCols[nX,nPPeso]  	+= (cAliasSD1)->D1_PESO		; 	EndIf 
					If nPLote    >	0 	; 	aCols[nX,nPLote]		:= (cAliasSD1)->D1_LOTECTL	; 	Endif
					If nPSubLote >	0 	; 	aCols[nX,nPSubLote]	:= (cAliasSD1)->D1_NUMLOTE	; 	Endif
   				If nPDtLote  >	0 	; 	aCols[nX,nPDtLote]	:= (cAliasSD1)->D1_DTVALID	; 	Endif
					If nPLocaliz >	0	;	aCols[nX,nPLocaliz] 	:= (cAliasSD1)->D1_LOCALIZ	; 	EndIf
					aCols[nX,nPUM]    := (cAliasSD1)->D1_UM
					aCols[nX,nPTotal] += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))
										
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza os acumuladores do rateio                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrTotal  += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))

					If	!Empty(cPet)
						ExecTemplate(cPet,.F.,.F.)
					Endif
					If	!Empty(cPe)
						ExecBlock(cPe,.F.,.F.)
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
	Endif
EndIf

aRecsSF1	:=	AClone(aRecs)	 
MaFisClear()
MaColsToFis(aHeader,aCols,,"MT100",.T.)
Eval(bDoRefresh) //Atualiza o folder financeiro.
oGetDados:obrowse:refresh()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Atualiza o browse de quantidade de produtos.³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()
RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaSF2)
RestArea(aAreaSD2)
Return       

Static Function CriaSX1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   01 -  Valor da nota de Debito/Credito  mv_par01            ³
//³   02 -  Fornecedor/Cliente   mv_par02            		    	  ³
//³   03 -  Loja                 mv_par03            			     ³
//³   04 -  TES                  mv_par04            			     ³
//³   05 -  Data Inicial         mv_par05            			     ³
//³   06 -  Data Final           mv_par06            			     ³
//³   07 -  Aglutina produtos    mv_par07 Sim x Nao  			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SX1")
If MsSeek("MT466E") // Se encontrar a pergunta , não faz nada, pois ja foi criada.
	Return
Endif	                 

aPergs := {}
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Informar o Valor da nota de Debito/"  	)
AADD(aHelpPor,"Credito. Estevalor não deve incluir"  	)
AADD(aHelpPor,"impostos, pois estes serão "          	)
AADD(aHelpPor,"calculados automaticamente."			 	)
AADD(aHelpSpa,"Informar el valor de la factura Debito/" )
AADD(aHelpSpa,"Credito. Este valor no debe incluir "    )
AADD(aHelpSpa,"impuestos, pues estos seran calculados " )
AADD(aHelpSpa,"automaticamente." 						)
AADD(aHelpEng,"Enter the value of the invoice Credit/"  )
AADD(aHelpEng,"Debit.This value must not contain taxes" )
AADD(aHelpEng,"for they will be automatically "         )
AADD(aHelpEng,"calculated. "							)
Aadd(aPergs  ,{ "Valor da Nota Debito/Credito?","Valor p/Fact. Debito/Credito?","Invoice Debit/Credit value ?","mv_ch1","N",14,2,0,"G","Positivo()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}                                          
AADD(aHelpPor,"Informe o código do fornecedor das "     )
AADD(aHelpPor,"notas originais. "					    )
AADD(aHelpPor,"Se preferir pode deixar vazio e serão "  )
AADD(aHelpPor,"trazidas as notas de todos fornecedores.")
AADD(aHelpSpa,"Informe el código del proveedor de las " )
AADD(aHelpSpa,"facturas originales. "			        )
AADD(aHelpSpa,"Si prefiere puede dejar vacio y serán "  )
AADD(aHelpSpa,"traidas las fact. de todos proveedores." )
AADD(aHelpEng,"Enter the code of the supplier related " )
AADD(aHelpEng,"to the original invoice. If you keep "   )
AADD(aHelpEng,"this field empty all invoices of all "   )       
AADD(aHelpEng,"suppliers will be brought."  		    ) 
Aadd(aPergs,{ "Codigo Fornec. Original ?","Codigo Proveedor Orig. ?","Original Supplier Code ?","mv_ch2","C",6,0,0,"G","Vazio() .Or. ExistCpo('SA2')","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA2","S","001","",aHelpPor,aHelpEng,aHelpSpa})
              
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Informe a loja do fornecedor das notas " )
AADD(aHelpPor,"originais. Se preferir pode deixar "     )     
AADD(aHelpPor,"vazio e serão trazidas as notas de "		)
AADD(aHelpPor,"todas as lojas. "						)
AADD(aHelpSpa,"Informe la sucursal del proveedor de "   )
AADD(aHelpSpa,"las facturas originales. Si prefiere "   )    
AADD(aHelpSpa,"puede dejar vacio y serán traidas las "  )
AADD(aHelpSpa,"facturas de todas las sucursales. "      )
AADD(aHelpEng,"Enter the original Unit supplier code."  )
AADD(aHelpEng,"if you keep this field empty, all Unit " )
AADD(aHelpEng,"of all suppliers will be brought . "     )
Aadd(aPergs,{ "Loja Fornec. Original ?","¿Sucursal Proveedor Orig.?","Original Supplier Unit ?","mv_ch3","C",2,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","S","002","",aHelpPor,aHelpEng,aHelpSpa})
              
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Informe o tipo de entrada/saida que  "   )
AADD(aHelpPor,"deve ser utilizado para os itens da  "   )
AADD(aHelpPor,"Nota de Debito/Credito. "    			)
AADD(aHelpSpa,"Informe el tipo de entrada/salida que  " )
AADD(aHelpSpa,"debe ser utilizadas p/los items de la "  )
AADD(aHelpSpa,"fact.Debito/Credito." 				    )
AADD(aHelpEng,"Enter the type of inflow/outflow that"   )
AADD(aHelpEng,"must be used to the items in the "		)
AADD(aHelpEng,"invoice debit/credit."                   )
Aadd(aPergs,{ "Tes P/Nota Debito/Credito ?","¿Tes p/Fact. Debito/Credito ?","Tes for invoice Debit/Credit ?","mv_ch4","C",3,0,0,"G","ExistCpo('SF4')","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SF4","S","","",aHelpPor,aHelpEng,aHelpSpa})
              
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AADD(aHelpPor,"Informe a data de digitação inicial  "  )
AADD(aHelpPor,"para as notas fiscais originais. " 	   )
AADD(aHelpSpa,"Informe la fecha de digitación inicial ")
AADD(aHelpSpa,"para  las facturas originales. "		   )
AADD(aHelpEng,"Enter the date of the initial typing "  )
AADD(aHelpEng,"to the  original invoices. "	  		   )
Aadd(aPergs,{ "Data Digitacao inicial ?","¿Fecha digitacion inicial ?","Initial typing Date ?","mv_ch5","D",8,0,0,"G","NaoVazio()","mv_par05","","","","'01/01/04'","","","","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})
              
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}  
AADD(aHelpPor,"Informe a data de digitação final "    )
AADD(aHelpPor,"para as notas fiscais originais. "  	  )
AADD(aHelpSpa,"Informe la fecha de digitación final " )
AADD(aHelpSpa,"para las facturas originales. "		  )
AADD(aHelpEng,"Enter the date of the final typing "   )
AADD(aHelpEng,"to the original invoices. "  		  )
Aadd(aPergs,{ "Data Digitacao final ?","¿Fecha digitacion final ?","Final typing Date ?","mv_ch6","D",8,0,0,"G","NaoVazio()","mv_par06","","","","'31/12/05'","","","","","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}  
AADD(aHelpPor,"Considerar a aglutinacao dos itens das")
AADD(aHelpPor,"notas fiscais."						  )
AADD(aHelpSpa,"Considerar la aglutinacion de los "    )
AADD(aHelpSpa,"items de las facturas. " 			  )
AADD(aHelpEng,"Consider the invoice items grouping"   )
Aadd(aPergs,{ "Aglutina Produtos ?","¿Aglutina productos ?","Group Products ?","mv_ch7","N",1,0,0,"C","","mv_par07","Sim","Si","Yes","'31/12/04'","","Nao","No","No","","","","","","","","","","","","","","","","","","S","","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("MT466E", aPergs)



Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aDupNaoExiste ³ Autor ³ Paulo Augusto    ³ Data ³13/08/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a numeracao da duplicata existe               ³±±
±±³          ³                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA101N (Integracao com Modulo de Importacao)            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function aDupNaoExiste(cAliasC,cSerie,cnFiscal,cCliFor,cLoja,cTipoNf,aDuplicata)

Local lRet := .T.
Local aArea := GetArea()
Local cSerieNf :=""
If ValType(aDuplicata) == "A" .and. len(aDuplicata) >0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controla a a existencia da Duplicata  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasC == "SF2" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a Nota fiscal esta sendo digitada em outra estacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cSerieNf :=	Padr(cSerie,Len(Criavar("F2_SERIE",.F.))) 
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o controle de numeracao eh o mesmo   ³
		//³para todos os documentos ou se eh independente   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   cSerieNf := 	Padr(cSerie,Len(Criavar("F1_SERIE",.F.))) 
	EndIf   
	   
	
	If aCfgNf[7] =="SE1"
		DbSelectArea("SE1")
		DbSetOrder(2)
		If DbSeek( xFilial("SE1")+cCliFor+cLoja+cSerieNF +cNFiscal,.F. )
			While !Eof() .and. lRet .and. xFilial("SE1")+cCliFor+cLoja+cSerieNF +cNFiscal == ;
											 E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_PREFIXO  + E1_NUM
	   			If cTipoNF == E1_TIPO
					lRet := .F. 
				EndIf
			DbSkip()
			EndDo	
		EndIf
	Else
		DbSelectArea("SE2")
		DbSetOrder( 6 )
		If DbSeek( xFilial("SE2")+cCliFor+cLoja+cSerieNF +cNFiscal,.F. )
			While !Eof() .and. lRet .and. xFilial("SE2")+cCliFor+cLoja+cSerieNF +cNFiscal == ;
											 E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO  + E2_NUM
				If cTipoNF == E2_TIPO
					lRet := .F. 
				EndIf
				DbSkip()
			EndDo	
	    EndIf
	EndIf	
	
	RestArea(aArea) 
EndIf	

If !lRet
	Aviso(STR0119,STR0157+"("+cNFiscal+" / "+cSerieNF+") " +STR0158+ STR0159 ,{STR0148}) //"ATENCAO"###"A Duplicata ."### "ja existe "###"OK"
EndIF
Return (lRet)        

