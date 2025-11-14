#INCLUDE 'MATR280.CH'
#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"


/*

B2_DINVENT  / BF_DINVENT    02/08/2018

824


B2_LOCNITE

#INCLUDE "PROTHEUS.CH"
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR280  ³ Autor ³ Ricardo Berti         ³ Data ³20.06.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Listagem do pre'-inventario                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAEST                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function NITER281()

Local oReport
Private cAliasSB1 := "SB1"
Private cAliasSB2 := "SB2"


If MsgBox("ATUALIZA LOCALIZAÇÕES " + substr(cUsuario,7,15) + "  Confirme atualização de localizações" ,"CONFIRME PROCESSAMENTO","YESNO") == .T.
   Processa( {|| Fun1120AtualizaLocalizacao() },"Atualizando Localizações NItere" )
Endif          



Return Nil










/** ------------------------------------------------------------------------------------------
{Protheus.doc} INVENTARIO     Projetado para Nitere
Inicia processo de atualizar as localizações na atbela SB2 campo B2_LOCNITE que contera as localizações de origem tabela ZZA

@param: Nil
@author: Prima - Paulo Melo
@since: 07/12/2018
@version:  1.0
@Uso: Inventario Processo
*/

Static Function Fun1120AtualizaLocalizacao()

Local cB2_LOCNITE			:= ""	
Local cQUERYZZA 				:= ""
Local cQUERY			 				:= ""
Local cZZA_COD 					:= ""
Local cZZA_LOCAL				:= ""



cQUERY := " update " + RetSqlName('SB2') + " SET B2_LOCNITE = '         ' " 
cQUERY += " where B2_FILIAL='"+xFilial("SB2")+"' "
TcSQLExec(cQUERY)


// MsgBox("Primeira etapa concluida. Sera iiciada proxima etapa")


dbSelectArea("ZZA")
dbSetOrder(1)
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()

// Atualiza variaveis de comparação
cZZA_COD 					:= ZZA->ZZA_COD
cZZA_LOCAL				:= ZZA->ZZA_LOCAL

While !eof()
						IncProc("Atualizando Localizações " )
						If cZZA_COD + cZZA_LOCAL =  ZZA->ZZA_COD + ZZA->ZZA_LOCAL
									If !AllTrim(ZZA->ZZA_LOCALI) $ cB2_LOCNITE
												cB2_LOCNITE	:= AllTrim(cB2_LOCNITE) + "|" + AllTrim(ZZA->ZZA_LOCALI)
									Endif			
									dbSelectArea("ZZA")
									dbSkip()
									Loop
						EndIf
						// Mudou. Então atualiza registro em SB2
						dbSelectArea("SB2")
						dbSetOrder(1)
						dbGotop()
						If dbSeek(xFilial("SB2") + cZZA_COD + cZZA_LOCAL )
									RecLock('SB2',.F.)	
									SB2->B2_LOCNITE	:= AllTrim(cB2_LOCNITE)
									SB2->(MsUnlock())		
						EndIf
						dbSelectArea("ZZA")
						cB2_LOCNITE			:= ""	
						// Atualiza variaveis de comparação
						cZZA_COD 					:= ZZA->ZZA_COD
						cZZA_LOCAL				:= ZZA->ZZA_LOCAL
						cB2_LOCNITE	:= AllTrim(cB2_LOCNITE) + "|" + AllTrim(ZZA->ZZA_LOCALI)									
						dbSkip()
EndDo

// Verifica se Variavel acumulado tem conteudo
If !Empty(cB2_LOCNITE)
			// Mudou. Então atualiza registro em SB2
			dbSelectArea("SB2")
			dbSetOrder(1)
			dbGotop()
			If dbSeek(xFilial("SB2") + cZZA_COD + cZZA_LOCAL )
						RecLock('SB2',.F.)	
						 B2->B2_LOCNITE	:= AllTrim(cB2_LOCNITE)
						SB2->(MsUnlock())		
			EndIf
Endif

dbSelectArea("SB1")
Return()

								
