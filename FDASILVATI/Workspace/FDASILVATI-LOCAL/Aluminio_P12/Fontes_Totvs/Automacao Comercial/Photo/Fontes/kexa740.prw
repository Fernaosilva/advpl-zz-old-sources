#include "KEXA740.ch"    
#include "rwmake.ch"
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA740  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 25.02.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Chama a rotina de configuracao de caixa, e verifica se foi ³±±
±±³          ³ alterado para utilizar a rotina de recuperacao de erros,   ³±±
±±³          ³ caso sim, sao alterados os campos SLF->LF_LOGERRO = "NNNN" ³±±
±±³          ³ e SLF->LF_FRTAUTO = "N", e exibida uma mensagem para o 	  ³±±
±±³          ³ usuario que esta opcao ainda nao esta disponivel.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA740()  

Local aArea
Local lAlterado := .F. //Guarda se foi alterado o campo LF_LOGERRO

//Chama a rotina de Configuracao do Caixa
LOJA120()

aArea := SLF->(GetArea())

DbSelectArea("SLF")
DbSetOrder(1)
DbGoTop()
If DbSeek(xFilial("SLF"))
	While !SLF->(Eof()) .And. SLF->LF_FILIAL == xFilial("SLF")
      
      If "S" $ SLF->LF_LOGERRO
			lAlterado := .T.      
			Reclock("SLF",.F.)
			SLF->LF_LOGERRO := "NNNN"
			MsUnlock()
      EndIf
	
		DbSelectArea("SLF")
		DbSkip()
		
	End
Endif

//Se foi alterado exibe a mensagem que o Log de Erro ainda nao esta disponivel para o KRMS
If lAlterado
	//"A opcao de Recuperacao de Erros nao e utilizada no KRMS."
	//"Foi desabilitada a Recuperacao de Erros do Caixa."		 ###   "Atencao!"
	MsgInfo(STR0002+CHR(13)+STR0003,STR0001)
EndIf

RestArea(aArea)

Return