#INCLUDE 'MATR280.CH'
#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"


/*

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


User Function NITER282()

If MsgBox("ATUALIZA TABELA DE INVENTARIOS " + substr(cUsuario,7,15) + "  Confirme atualização de campos tabela inventario" ,"CONFIRME PROCESSAMENTO","YESNO") == .T.
   Processa( {|| Fun1120AtualizaInventario() },"Atualizando tabela inventario NItere" )
Endif          

Return Nil










/** ------------------------------------------------------------------------------------------
{Protheus.doc} INVENTARIO     Projetado para Nitere
Inicia processo de atualizar as localizações na atbela SB7 campo B7_LOCNITE que contera as localizações de origem tabela ZZA

@param: Nil
@author: Prima - Paulo Melo
@since: 07/12/2018
@version:  1.0
@Uso: Inventario Processo
*/

Static Function Fun1120AtualizaInventario()


						
Local cQUERY 					:= ""					

// Processa Saida
cQuery := "	SELECT SB7.R_E_C_N_O_ SB7RECNO,  SB1.R_E_C_N_O_ SB1RECNO, SB2.R_E_C_N_O_ SB2RECNO  " 
cQuery += " FROM " +RetSqlName("SB7")+" SB7 "
cQuery += " LEFT JOIN "+ RetSqlName("SB1")+" SB1 ON  SB1.B1_FILIAL 	='"+xFILIAL("SB1")	+"' AND SB1.D_E_L_E_T_ = ' ' AND SB1.B1_COD = SB7.B7_COD "
cQuery += " LEFT JOIN "+ RetSqlName("SB2")+" SB2 ON  SB2.B2_FILIAL 	='"+xFILIAL("SB2")	+"' AND SB2.D_E_L_E_T_ = ' ' AND SB2.B2_COD + SB2.B2_LOCAL 	= SB7.B7_COD + SB7.B7_LOCAL  "
cQuery += " WHERE SB7.D_E_L_E_T_  = ' '    AND SB7.B7_FILIAL='"+xFILIAL("SB7")+"'   AND SB7.B7_DOC = '309001' "

cQUERY := ChangeQuery(cQUERY)
MsAguarde({|| dbUseArea(.T., "TOPCONN", TCGenQry(,,cQUERY),'Sb7Query', .F., .T.)},"Preparando Base de Dados") 
dBSelectArea('Sb7Query')
dbGotop()
While !Eof()					
						// Posiciona Tabelas
						dbSelectArea("SB7")
						dbGoto(Sb7Query->SB7RECNO)
						
						dbSelectArea("SB1")
						dbGoto(Sb7Query->SB1RECNO)

						dbSelectArea("SB2")
						dbGoto(Sb7Query->SB2RECNO)
						
						dbSelectArea("SB7")
						Reclock("SB7",.F.)
						SB7->B7_LOCNITE				:= SB2->B2_LOCNITE
						SB7->B7_SLDATU					:= SB2->B2_QATU			
						// SB7->B7_DESC							:= SB1->B1_DESC
						SB7->B7_SLDDIV					:= 0

						Do Case	
						Case SB7->B7_SLDATU 	=  0
											SB7->B7_SLDDIV		:= SB7->B7_QUANT
						Case SB7->B7_SLDATU 	>  SB7->B7_QUANT
						     SB7->B7_SLDDIV		:= SB7->B7_SLDATU - SB7->B7_QUANT
						Case SB7->B7_SLDATU 	<  SB7->B7_QUANT
						     SB7->B7_SLDDIV		:= SB7->B7_QUANT - SB7->B7_SLDATU
						EndCase

						MsUnlock()						     
						dBSelectArea('Sb7Query')
						dbSkip()
Enddo

dBSelectArea('Sb7Query')
Sb7Query->(dbCloseArea())
dBSelectArea("SB1")
Return()						

