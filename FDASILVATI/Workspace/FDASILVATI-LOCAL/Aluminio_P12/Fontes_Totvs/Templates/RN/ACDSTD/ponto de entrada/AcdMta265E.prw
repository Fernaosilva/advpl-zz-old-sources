#include "rwmake.ch" 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ CBMTA265E  º Autor ³ Anderson Rodrigues º Data ³Mon  16/09/02     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Faz Acerto do CB0 no estorno da Distribuicao  					 ¹±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAACD                        	                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CBMTA265E()
Local cEtiqueta
Local nX        := 0
Private nQtdCB0 := 0

If !SuperGetMV("MV_CBPE016",.F.,.F.)
	Return
EndIf

If Type("l265AUTO") =="L" .and. l265AUTO 
	Return
EndIf

If SDB->DB_ESTORNO # "S"
	Return
EndIf		
autogrlog("Quantidade das etiquetas informadas ultrapassa a quantidade a ser estornada")
autogrlog(Padr(OemToAnsi("Etiqueta"),20)+" "+;  	
		    PadL(OemToAnsi("Quantidade"),20)+" "+; 
		    PadL(OemToAnsi("Total"),20))
For nX:= 1 to SDB->DB_QUANT
   CB0->(DbSetOrder(6))
   If ! CB0->(DbSeek(xFilial("CB0")+SDB->DB_DOC+SDB->DB_SERIE+SDB->DB_CLIFOR+SDB->DB_LOJA+SDB->DB_PRODUTO))
      Return
   Endif   
	cEtiqueta := Space(20)
	@ 01,001 TO 170,295 DIALOG oDlg TITLE OemToAnsi("Estorno do Enderecamento da Etiqueta")
	@ 06,008 TO 076,140
		
	@ 15,016 SAY "Etiqueta"
	@ 15,045 GET cEtiqueta Valid VldEtiq(cEtiqueta) SIZE 70,150		
				
	@ 050,045 BMPBUTTON TYPE 01 ACTION Continua()// Substituido pelo assistente de conversao do AP5 IDE em 09/06/00 ==> @ 115,160 BMPBUTTON TYPE 01 ACTION Execute(Continua)
	@ 050,085 BMPBUTTON TYPE 02 ACTION Close(oDlg)
	Activate Dialog oDlg Centered		
	If nQtdCB0 >= SDB->DB_QUANT
	   Exit      
	Endif
Next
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
If CB0->CB0_CODPRO # SDB->DB_PRODUTO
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
If (nQtdCB0+CB0->CB0_QTDE) > SDB->DB_QUANT
	autogrlog(" ")
	autogrlog("Quantidade a ser estornada --> "+PadL(SDB->DB_QUANT,20))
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
CB0->CB0_LOCAL := SDB->DB_LOCAL
CB0->CB0_LOCALI:= " "
CB0->CB0_NUMSEQ:= " "
CB0->(CBLog("01",{CB0_CODPRO,CB0_QTDE,CB0_LOTE,CB0_SLOTE,CB0_LOCAL,CB0_LOCALI,CB0_NUMSEQ,CB0_NFENT,CB0_CODETI,"Estorno"}))
CB0->(MsUnlock()) 
Close(oDlg)
Return
