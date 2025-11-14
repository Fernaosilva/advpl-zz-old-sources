#INCLUDE "Protheus.ch"
#include "AJTQDO001.CH"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJTQDO001³ Autor ³Cicero Odilio Cruz     ³ Data ³ 19.03.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adequa as tabelas do sistema a mudança estrutural causada  ³±±
±±³          ³ pela inclusão da tabela QDV no sistema.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Inspeção de Entrada				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AJTQDO001
If MsgYesNo(OemToAnsi(STR0001),OemToAnsi(STR0002)) // "Deseja efetuar o ajuste para as tabelas QDV e QDH? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atencao" 
		Processa({|lEnd| AJTQDOProc()})
EndIf

Return Nil

Static Function AJTQDOProc
Local lUsaQDV	:= AliasInDic("QDV")

If lUsaQDV
	dbSelectArea("QDV")  
	dbSelectArea("QDH")  
   	ProcRegua(QDH->(LastRec()))
	dbSetorder(1)
	dbGoTop()
	
	While QDH->(!Eof()) .And. QDH->QDH_FILIAL==xFilial("QDH") 
	       
	    dbSelectArea("QDV")
	    dbSetOrder(1)
	    If !DbSeek(xFilial("QDV")+QDH->QDH_DOCTO+QDH->QDH_RV+QDH->QDH_NORMA)
			RecLock("QDV",.T.)                           
			Replace QDV->QDV_FILIAL	With xFilial("QDV")  
			Replace QDV->QDV_DOCTO 	With QDH->QDH_DOCTO   
			Replace QDV->QDV_RV		With QDH->QDH_RV   			
			Replace QDV->QDV_NORMA	With QDH->QDH_NORMA   
			MsUnLock()
		EndIf
		If Empty(Alltrim(QDH->QDH_SIGILO))	
			RecLock("QDH",.F.)
			QDH->QDH_SIGILO := "2"
			MsUnLock()			
		EndIf
		IncProc(STR0003)
		QDH->(dbSkip())
		
	EndDo 

	MsgAlert(STR0003) // "Atualização Finalizada!"
Else
	MsgAlert(STR0004) // "Ajuste não executado, tabela QDV não localizada!"
EndIf
	  
Return Nil                  
