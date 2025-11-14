#include "rwmake.ch" 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º  Funcao  ³ A175GRV  º Autor ³ Anderson Rodrigues º Data ³Mon  16/09/02     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Ponto de Entrada p/ Acerto do CB0 no estorno do CQ via Protheus ¹±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAACD                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CBA175GRV()
Local cEtiqueta
Local nX := 0
Private nQtdCB0 := 0

If !SuperGetMV("MV_CBPE003",.F.,.F.)
	Return
EndIf

If __cInternet == "AUTOMATICO"
	Return
Endif

If	!lEstorno
	CB0->(DbSetOrder(6)) //CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO+CB0_CODPRO
	If CB0->(DbSeek(xFilial("CB0")+SD7->D7_DOC+SD7->D7_SERIE+SD7->D7_FORNECE+SD7->D7_LOJA+SD7->D7_PRODUTO))
		While CB0->(!Eof()) .And. xFilial("CB0")+SD7->(D7_DOC+D7_SERIE+D7_FORNECE+D7_LOJA+D7_PRODUTO) == CB0->(CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO+CB0_CODPRO)
			If CB0->CB0_LOTE == SD7->D7_LOTECTL .And. CB0->CB0_SLOTE == SD7->D7_NUMLOTE
				RecLock("CB0",.F.)
				CB0->CB0_LOCAL  := SD7->D7_LOCDEST
				CB0->CB0_LOCALI := ""
				CB0->(MsUnlock())
			EndIf
			CB0->(DbSkip())
		EndDo
	EndIf
	Return
Else

	If GetMV("MV_PDEVLOC") # 0 
		Return
	Endif

	autogrlog("Quantidade das etiquetas informadas ultrapassa a quantidade a ser estornada")
	autogrlog(Padr(OemToAnsi("Etiqueta"),20)+" "+;
				PadL(OemToAnsi("Quantidade"),20)+" "+;
				PadL(OemToAnsi("Total"),20))
	For nX:= 1 to SD7->D7_QTDE
		CB0->(DbSetOrder(6))
		If ! CB0->(DbSeek(xFilial("CB0")+SD7->D7_DOC+SD7->D7_SERIE+SD7->D7_FORNECE+SD7->D7_LOJA+SD7->D7_PRODUTO))
			Return
		Endif

		cEtiqueta := Space(20)
		@ 01,001 TO 170,295 DIALOG oDlg TITLE OemToAnsi("Estorno da Baixa CQ da Etiqueta")
		@ 06,008 TO 076,140

		@ 15,016 SAY "Etiqueta"
		@ 15,045 GET cEtiqueta Valid VldEtiq(cEtiqueta) SIZE 70,150		

		@ 050,045 BMPBUTTON TYPE 01 ACTION Continua()
		@ 050,085 BMPBUTTON TYPE 02 ACTION Close(oDlg)
		Activate Dialog oDlg Centered
		If nQtdCB0 >= SD7->D7_QTDE
			Exit
		Endif
	Next
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ VldEtiq  º Autor ³ Anderson Rodrigues º Data ³  16/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao da etiqueta                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldEtiq(cEtiqueta)
CB0->(DbSetOrder(1))
If ! CB0->(DbSeek(xFilial("CB0")+cEtiqueta))
	MsgBox("Etiqueta nao encontrada","Atencao","Stop")
	Return .f.
Endif
If CB0->CB0_TIPO # "01"
	MsgBox("Etiqueta Invalida","Atencao","Stop")
	Return .f.
Endif
If CB0->CB0_CODPRO # SD7->D7_PRODUTO
	MsgBox("Etiqueta Invalida","Atencao","Stop")
	Return .f.
Endif
If !CBEndLib(CB0->CB0_LOCAL,CB0->CB0_LOCALI)
	MsgBox("Endereco bloqueado para inventario","Atencao","Stop")
	Return .f.
Endif
If !CBProdLib(CB0->CB0_LOCAL,CB0->CB0_CODPRO,.F.)
	MsgBox("Produto bloqueado para inventario","Atencao","Stop")
	Return .f.
Endif
If (nQtdCB0+CB0->CB0_QTDE) > SD7->D7_QTDE
	autogrlog(" ")
	autogrlog("Quantidade a ser estornada --> "+PadL(SD7->D7_QTDE,20))
	MostraErro()
	Return .f.
Endif
If CB0->CB0_STATUS == "1"
	MsgBox("Etiqueta encerrada por requisicao","Atencao","Stop")
	Return .f.
Endif
If CB0->CB0_STATUS == "2"
	MsgBox("Etiqueta encerrada por inventario","Atencao","Stop")
	Return .f.
Endif
If !Empty(CB0->CB0_OPREQ) 
	MsgBox("Etiqueta requisitada para a OP "+CB0->CB0_OPREQ,"Atencao","Stop")
	Return .f.
Endif
If !Empty(CB0->CB0_CC)
	MsgBox("Etiqueta requisitada para o Centro de Custo "+CB0->CB0_CC,"Atencao","Stop")
	Return .f.
Endif
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ Continua º Autor ³ Anderson Rodrigues º Data ³  16/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Prossegue com o estorno da etiqueta                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Continua()
nQtdCB0:= nQtdCB0+CB0->CB0_QTDE
autogrlog(padr(CB0->CB0_CODETI,20)+" "+;
			padL(CB0->CB0_QTDE,20)+" "+;
			padL(nQtdCB0,20))
RecLock("CB0",.f.)
CB0->CB0_LOCAL := SD7->D7_LOCAL
CB0->CB0_LOCALI:= " "
CB0->CB0_NUMSEQ:= " "
CB0->(CBLog("03",{CB0_CODPRO,CB0_QTDE,CB0_LOTE,CB0_SLOTE,CB0_LOCAL,CB0_LOCALI,CB0_NUMSEQ,CB0_NFENT,CB0_CODETI,"Estorno"}))
CB0->(MsUnlock())
Close(oDlg)
Return
