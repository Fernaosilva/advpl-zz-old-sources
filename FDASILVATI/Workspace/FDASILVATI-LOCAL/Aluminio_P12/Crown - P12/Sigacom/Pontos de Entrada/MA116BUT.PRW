#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MA116BUT ³ Autor ³ RICARDO LIMA          ³ Data ³ 01/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui botao para selecionar pedido de compra              ³±±
±±³          ³ Chamado:   325062                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Sigacom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data    ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³23/05/17³357402 ³ considera descricao do pedido para o    ³±±
±±³            ³        ³       ³ lancamento.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MA116BUT()

Local nOpcX    := PARAMIXB[1]
Local aBut     := PARAMIXB[2]

AAdd(aBut,{ 'PEDIDO' ,{|| ATUPEDC() }, 'Pedido Compras','Pedido' } ) 

Return aBut


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ATUPEDC  ³ Autor ³ RICARDO LIMA          ³ Data ³ 01/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui botao para selecionar pedido de compra              ³±±
±±³          ³ Chamado:   325062                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION ATUPEDC


Private cCRWPed := space(6)
Private cCRWItem := space(4)

				DEFINE MSDIALOG oDlg2 Title "PEDIDO DE COMPRA" from 00,00 TO 200,250 pixel
				@ 022,010 Say "Pedido de Compra..: " Size 50,07 Of oDlg2 Pixel
				@ 022,070 Msget cCRWPed F3("SC7") Size 20,07 of oDlg2 Pixel 
				@ 042,010 Say "Item..............: " Size 50,07 Of oDlg2 pixel 
				@ 042,070 Msget cCRWItem Size 50,07 Of oDlg2 pixel
				DEFINE SBUTTON FROM 065,090 TYPE 1 ACTION GrPedFrete() ENABLE OF oDlg2
				ACTIVATE MSDIALOG oDlg2 CENTER
                                                                                                                 
RETURN



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GrPedFrete³ Autor ³ RICARDO LIMA          ³ Data ³ 01/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui botao para selecionar pedido de compra              ³±±
±±³          ³ Chamado:   325062                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrPedFrete()

Local _nPed   := Ascan(aHeader, { |x| Alltrim(x[2]) == "D1_PEDIDO" } )
Local _nItPed := Ascan(aHeader, { |x| Alltrim(x[2]) == "D1_ITEMPC" } )
Local _ntotnf := Ascan(aHeader, { |x| Alltrim(x[2]) == "D1_TOTAL" } )
Local _nItNfDsc := Ascan(aHeader, { |x| Alltrim(x[2]) == "D1_CDESCRI" } ) // Ricardo Lima - 23/05/17
Local _nItNfNCm := Ascan(aHeader, { |x| Alltrim(x[2]) == "D1_A_NCM" } )   // Ricardo Lima - 23/05/17
Local nCRWDif   := 0


DbSelectArea("SC7")
DbSetOrder(1)
If DbSeek(xFilial("SC7") + cCRWPed + cCRWItem)
	nCRWDif := ACOLS[N][_ntotnf] - (SC7->C7_TOTAL-SC7->C7_QUJE)
	If CA100FOR + CLOJA <> SC7->C7_FORNECE + SC7->C7_LOJA 
		Alert("O fornecedor do PC selecionado e diferente da NF digitada!!")
		Return .f.
	ElseIf SC7->C7_CONAPRO == "B"
		Alert("PC Bloqueado. Favor verificar!")
		Return .f. 
	ElseIf SC7->C7_QUJE >= SC7->C7_TOTAL 
		Alert("Pedido Encerrado, Verifique!")
		
			ACOLS[N][_nPed]     := SC7->C7_NUM
			ACOLS[N][_nItPed]   := SC7->C7_ITEM
			ACOLS[N][_nItNfDsc] := SC7->C7_DESCRI // Ricardo Lima - 23/05/17
			ACOLS[N][_nItNfNCm] := "0000.00.00" // Ricardo Lima - 23/05/17
			CCONDICAO           := SC7->C7_COND		

	ElseIf nCRWDif > 0.01
		Alert("PC com saldo insuficiente.")
	
			ACOLS[N][_nPed]     := SC7->C7_NUM
			ACOLS[N][_nItPed]   := SC7->C7_ITEM
			ACOLS[N][_nItNfDsc] := SC7->C7_DESCRI // Ricardo Lima - 23/05/17
			ACOLS[N][_nItNfNCm] := "0000.00.00" // Ricardo Lima - 23/05/17
			CCONDICAO           := SC7->C7_COND		
	Else
		    ACOLS[N][_nPed]     := SC7->C7_NUM
			ACOLS[N][_nItPed]   := SC7->C7_ITEM
			ACOLS[N][_nItNfDsc] := SC7->C7_DESCRI // Ricardo Lima - 23/05/17
			ACOLS[N][_nItNfNCm] := "0000.00.00" // Ricardo Lima - 23/05/17
			CCONDICAO           := SC7->C7_COND
					
	Endif
	Close(oDlg2)
Else
	Alert("Pedido nao Encontrado")
EndIf

Return