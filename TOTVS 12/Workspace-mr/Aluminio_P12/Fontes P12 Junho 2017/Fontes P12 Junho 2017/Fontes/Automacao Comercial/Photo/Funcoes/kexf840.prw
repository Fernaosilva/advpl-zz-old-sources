#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF840   ºAutor  ³Marcos Farineli     º Data ³  17/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Sincroniza os dados do SD2 com o SC6, caso esteja selecio- º±±
±±º          ³ nado o parametro MV_INTLJFT, cria os dados no PA1, caso naoº±±
±±º          ³ estejam criados, para manter a integracao LOJA/FATURAMENTO º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÌAlteracao ³ 17/01/01 - Ronaldo Ricardo                                 º±±
±±Ì			 ³ Inclusao das baixas dos componentes do Kit quando o mesmo  º±±
±±Ì			 ³ nao explodir e nao for do tipo "C" ou "R", porque ja foram º±±
±±Ì			 ³ baixados na precificacao.								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÌAlteracao ³ 05/04/01 - Sergio Morilo                                   º±±
±±Ì			 ³ Inclusao de um ponto de entrada KMSD2460, para permitir    º±±
±±Ì			 ³ compatibilidade com ERP customizado, se esse ponto ja esti-º±±
±±Ì			 ³ ver em uso quando KRMS for instalado.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÌAlteracao ³ 24/07/01 - Marcelo Luis Hruschka                           º±±
±±Ì			 ³ Gravacao do campo D2_ROMANEI, com o conteudo da variavel   º±±
±±Ì			 ³ _cProxLot, que foi criada no ponto de entrada KEXF740     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF840(cAliasSD2,lForceEst)

Local   aArea, lIntegra, cEnvelo, cCliente, cItem, cNota, cSerie, cLoja, cCliEnv,	cLojEnv, _i
Local   _cAreaSB1,_cAreaPB5, lGravaPA5 := .F.
Local aAreaSF2 := SF2->(GetArea())
Local aAreaSA1 := SA1->(GetArea())
Local lKMSD2460 := ExistBlock("KMSD2460")
//
// checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)
// caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado
// no erp para KMSD2460. Assim, ele sera executado apos as rotinas do KRMS.
//
// sergio morilo, 05/04/01
//

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este ponto age logo após a gravaçao de cada item do SD2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lIntegra := GetMV("MV_INTLJFT") // Verifica se deve sincronizar

aArea := GetArea()

cCliente:= SD2->D2_CLIENTE
cLoja   := SD2->D2_LOJA
cItem   := SD2->D2_ITEMPV		//SD2->D2_ITEM
cNota   := SD2->D2_DOC
cSerie  := SD2->D2_SERIE

DbSelectArea("SA1")              // Posiciona para checar se pode faturar em batch
DbSetOrder(1)
DbSeek(xFilial("SA1")+cCliente+cLoja)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se sincroniza Envelope com pedido de vendas e se o cliente e 	 ³
//³faturamento em batch.																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (lIntegra .and. SA1->A1_FATBAT == "S")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no SC5 para pegar o vendedor³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+SD2->D2_PEDIDO)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Sincroniza Envelope do SC6 no SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC6")
	DbSetOrder(1)
	If DbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)
		If !Empty(SC6->C6_ENVELO)
			cEnvelo := SC6->C6_ENVELO    // Criadas porque o sistema se perdia no SD2
			cCliEnv := SC6->C6_CLI
			cLojEnv := SC6->C6_LOJA
			DbSelectArea("SD2")
			RecLock("SD2",.F.)
			SD2->D2_ENVELO := cEnvelo
			SD2->D2_CLIENV := cCliEnv
			SD2->D2_LOJENV := cLojEnv
			SD2->D2_VEND1  := SC5->C5_VEND1
			MsUnlock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe o envelope registrado no PA1, caso nao exista, inclui.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+cCliente+cLoja) // Posiciona para obter dados do cliente
			
			DbSelectArea("SF2")
			DbSetOrder(1)
			DbSeek(xFilial("SF2")+cNota+cSerie)    // Posiciona para obter dados  da Nota
			
			DbSelectArea("PA1")               // Busca no PA1 para ver se existe o envelope
			DbSetOrder(1)
			If !DbSeek(xFilial("PA1")+cEnvelo+cCliente+cLoja)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cabecalho de envelopes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("PA1",.T.)
				PA1->PA1_DTAINC := dDataBase
				PA1->PA1_RESPON := Substr(cUsuario,7,13)
				PA1->PA1_VEND   := SF2->F2_VEND1
				PA1->PA1_CODCLI := SD2->D2_CLIENTE
				PA1->PA1_NOMCLI := SA1->A1_NOME
				PA1->PA1_TELCLI := SA1->A1_TEL
				PA1->PA1_ENVELO := SD2->D2_ENVELO
				PA1->PA1_FLGSTA := "F"			//Grava Status como FATURADO
				PA1->PA1_LOJA   := SD2->D2_LOJA
				MsUnlock()
				lGravaPA5 := .T.	//Como foi inclusao do Envelope no PA1, grava o historico do Envelope
			Else
				If PA1->PA1_FLGSTA <> "F"
					lGravaPA5 := .T.	 //Se ainda nao tinha gravado como Faturado o Envelope, atualiza o historico no PA5
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Encontrou envelope e atualiza³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("PA1",.F.)
				PA1->PA1_FLGSTA := "F"		//Grava Status como FATURADO
				MsUnlock()
			EndIf
			
			If lGravaPA5
/*			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava Historico do Envelope	   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("PA5")
				RecLock("PA5",.T.)
				Replace    PA5_FILIAL  With  xFilial("PA5")
				Replace    PA5_DATA    With  dDataBase
				Replace    PA5_ENVELO  With  PA1->PA1_ENVELO		//cEnvelo
				Replace    PA5_STATUS  With  "F"
				Replace    PA5_RESPON  With  Subs(cUsuario,7,13)
				Replace    PA5_CLIENT  With  PA1->PA1_CODCLI		//cCliente
				Replace    PA5_LOJA    With  PA1->PA1_LOJA		//cLoja
				MsUnlock()
*/
				GravaPA5(dDataBase,PA1->PA1_ENVELO,"F",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	         				
				
				lGravaPA5 := .F.
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Itens do Envelope³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("PA2")
			DbSetOrder(1)
			If !DbSeek(xFilial("PA2")+cEnvelo+cCliente+cLoja+cItem)
				RecLock("PA2",.T.)
				PA2->PA2_ENVELO := SD2->D2_ENVELO
				PA2->PA2_ITEM   := SD2->D2_ITEM
				PA2->PA2_PRODUT := SD2->D2_COD
				PA2->PA2_QUANT  := SD2->D2_QUANT
				PA2->PA2_VRUNIT := SD2->D2_PRCVEN
				PA2->PA2_NOTA   := SD2->D2_DOC
				PA2->PA2_SERIE  := SD2->D2_SERIE
				PA2->PA2_CLIENT := SD2->D2_CLIENTE
				PA2->PA2_LOJA   := SD2->D2_LOJA
				MsUnlock()
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Encontrou o item e grava a nota	³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("PA2",.F.)
				PA2->PA2_NOTA   := SD2->D2_DOC		//Grava Nota Fiscal no PA2
				PA2->PA2_SERIE  := SD2->D2_SERIE
				MsUnlock()
			EndIf // PA2
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o Captador com base no PA1 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("SD2",.F.)
			SD2->D2_VEND2 := PA1->PA1_VEND
			MsUnlock()
			
		EndIf // C6_ENVELO
		
		//
		// Procura se existe o campo D2_ROMANEI, para se verdadeiro... grava-lo;
		//
		If Alltrim(FunName()) == "MATA460A" .OR. Alltrim(FunName()) == "MATA468N"
			DbSelectArea("SD2")
			aStruSD2 := DbStruct()
			For _i:= 1 to Len(aStruSD2)
				If Upper(Alltrim(aStruSD2[_i,1])) == "D2_ROMANEI"
					RecLock("SD2",.F.)
					SD2->D2_ROMANEI := _cProxLot
					MsUnlock()
					Exit
				Endif
			Next
		Endif
	EndIf // Se encontrou o SC6 correspondente
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao for faturamento em batch gravo no D2_VEND1  ³
	//³o conteudo do C5_VEND1.									   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no SC5 para pegar o vendedor³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC5")
	DbSetOrder(1)
	If DbSeek(xFilial("SC5")+SD2->D2_PEDIDO)
		DbSelectArea("SD2")
		RecLock("SD2",.F.)
		SD2->D2_VEND1  := SC5->C5_VEND1	
		MsUnlock()
	EndIf	
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Baixa de estoque dos componentes do Kit quando o mesmo nao for explodido ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
dbSelectArea("PB5")
_cAreaPB5 := GetArea()
dbSetOrder(1)
dbSeek(xFilial("PB5")+ SD2->D2_COD)	     
		
If Found() .And. Empty(SD2->D2_ENVELO)	//Nao e Envelope
		      
   Do While !PB5->(Eof()) .And. PB5->PB5_CODKIT == SD2->D2_COD
        
   	DbSelectArea("SB1")
		_cAreaSB1 := GetArea()
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
				  
		If B1_PROD == "P" 		//Baixa produtos
		   BxKit(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)) )
		   SD3Estoq(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas								   
		Else						//Baixa estruturas
		   bEstru(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)) )
		EndIf
	           
	   RestArea(_cAreaSB1)   
		        
	   DbSelectArea("PB5")
	   PB5->(DbSkip())
	           
	EndDo
	        
ElseIf Found() .And. !Empty(SD2->D2_ENVELO)	//E Envelope
	     
   Do While !PB5->(Eof()) .And. PB5->PB5_CODKIT == SD2->D2_COD
	        
	   DbSelectArea("SB1")
		_cAreaSB1 := GetArea()
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
				  
		If SB1->B1_PROD <> "R"  .And. SB1->B1_PROD <> "C"			//Ja foi baixado na precificacao
		   If SB1->B1_PROD == "P"		//Baixa produtos
			   BxKit(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->Pb5_QUANT)) )
			   SD3Estoq(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->Pb5_QUANT)),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas								   			   
			Else								//Baixa estruturas
			   bEstru(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->Pb5_QUANT)) )					  
			EndIf
	   EndIf
	           
		RestArea(_cAreaSB1)   
	        
	   DbSelectArea("PB5")
	   PB5->(DbSkip())
           
   EndDo
	        
EndIf
	
RestArea(_cAreaPB5)
RestArea(aAreaSF2)
RestArea(aAreaSA1)

RestArea(aArea)

If lKMSD2460                                  
   //
   // o ponto de entrada de customizacoes de erp sera
   // executado. sergio morilo, 05/04/01
   //
   KMSD2460()
EndIf

Return