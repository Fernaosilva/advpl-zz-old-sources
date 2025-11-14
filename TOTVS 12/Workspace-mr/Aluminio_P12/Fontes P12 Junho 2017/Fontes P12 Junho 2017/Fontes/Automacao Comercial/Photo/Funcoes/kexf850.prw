#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXF850  ºAutor  ³Ronaldo Ricardo     º Data ³  17/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o status do PA1 e apaga os dados da nota no PA2,	  º±±
±±º          ³ efetuando tambem a entrada no estoque dos componentes do   º±±
±±º          ³ quando o mesmo nao explodir e nao for do tipo "C" ou "R",  º±±
±±º          ³ porque ja foram baixados na precificacao.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ Fabio - 18/04/2001                                         º±±
±±º          ³ Colocar nos conteudos de PA2_NOTA e PA2_SERIE a funcao     º±±
±±º          ³ CRIAVAR() para evitar problemas quando o tamanho da        º±±
±±º          ³ Nota Fiscal mudar de acordo com a localizacao.             º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF850()

Local   aArea, lIntegra, cEnvelo, cCliente, cItem, cNota, cSerie, cLoja
Local   _cAreaSB1,_cAreaPB5
Local   cCliEnv, cLojEnv
Local   nContPA2 := 0, nContNotas := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKMSD2520 := ExistBlock("KMSD2520")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este ponto age antes da exclusao de cada item do SD2   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lIntegra := GetMV("MV_INTLJFT") // Verifica se deve sincronizar
aArea    := GetArea()
cCliente := SD2->D2_CLIENTE
cLoja    := SD2->D2_LOJA
cEnvelo  := SD2->D2_ENVELO
cCliEnv  := SD2->D2_CLIENV
cLojEnv  := SD2->D2_LOJENV
cItem    := SD2->D2_ITEM
cNota    := SD2->D2_DOC
cSerie   := SD2->D2_SERIE


DbSelectArea("SA1")              // Posiciona para checar se pode faturar em batch
DbSetOrder(1)
DbSeek(xFilial()+cCliente+cLoja)

//If (lIntegra .and. SA1->A1_FATBAT == "S")		//Retirada para que qualquer nota excluida pelo Faturamento possa
																//alterar a nota e serie no PA2 e o Status do Envelope no PA1_FLGSTA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca no PA2 os itens que foram cancelados na Nota Fiscal ³
//³para apagar a nota do PA2, caso todos os itens da nota    ³
//³ja tenha sido cancelados o status do envelo e alterado    ³
//³para 'Precificao' (PA1_FLGSTA == "P") e o historico de    ³
//³Envelopes tambem e atualizado.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("PA2")
DbSetOrder(1)
If DbSeek(xFilial("PA2")+cEnvelo+cCliEnv+cLojEnv)
	While !Eof() .And. PA2->PA2_FILIAL == xFilial("PA2") .And. PA2->PA2_ENVELO == cEnvelo .And. ;
		PA2->PA2_CLIENT == cCliEnv .And. PA2->PA2_LOJA == cLojEnv
		
		nContPA2 := nContPA2 + 1
		
		If (PA2->PA2_NOTA == cNota .And. PA2->PA2_SERIE == cSerie)  .Or. (Empty(PA2->PA2_NOTA) .And. Empty(PA2->PA2_SERIE))
			RecLock("PA2",.F.)
                        PA2->PA2_NOTA  := CriaVar("PA2_NOTA")
                        PA2->PA2_SERIE := CriaVar("PA2_SERIE")
			MsUnlock()
			nContNotas := nContNotas + 1
		EndIf
		
		DbSelectArea("PA2")
		DbSkip()
		
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se todos os itens do Envelope ja foram cancelados³
//³alterado o status do PA1 e atualizando o historico de     ³
//³Envelopes.															    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nContNotas > 0 .And. nContPA2 == nContNotas
	DbSelectArea("PA1")               // Busca no PA1 para ver se existe o envelope
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelo+cCliEnv+cLojEnv)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Encontrou envelope e atualiza³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("PA1",.F.)
		PA1->PA1_FLGSTA := "P"			//Retorna o Status para PRECIFICADO
		MsUnlock()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Historico do Envelope		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*		
		dbSelectArea("PA5")
		RecLock("PA5",.T.)
		Replace    PA5_FILIAL  With  xFilial("PA5")
		Replace    PA5_DATA    With  dDataBase
		Replace    PA5_ENVELO  With  PA1->PA1_ENVELO		//cEnvelo
		Replace    PA5_STATUS  With  "P"
		Replace    PA5_RESPON  With  Subs(cUsuario,7,13)
		Replace    PA5_CLIENT  With  PA1->PA1_CODCLI		//cCliEnv
		Replace    PA5_LOJA    With  PA1->PA1_LOJA		//cLojEnv
		MsUnlock()
*/
		GravaPA5(dDataBase,PA1->PA1_ENVELO,"P",SubStr(cUsuario,7,13),PA1->PA1_CODCLI,PA1->PA1_LOJA,xFilial("PA5"),Time())	         						
		
	EndIf
EndIf

//EndIf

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
			BxKit(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT) )
		    SD3Estoq(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas									   
		Else						//Baixa estruturas
			bEstru(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT) )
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
				BxKit(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->Pb5_QUANT) )
			    SD3Estoq(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas									   				
			Else								//Baixa estruturas
				bEstru(PB5->PB5_CODPRO,IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->Pb5_QUANT) )
			EndIf
		EndIf
		
		RestArea(_cAreaSB1)
		
		DbSelectArea("PB5")
		PB5->(DbSkip())
		
	EndDo
	
EndIf

RestArea(_cAreaPB5)

RestArea(aArea)

If lKMSD2520
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   KMSD2520()
EndIf

Return