#include "PROTHEUS.CH"
#include "TOPCONN.CH"

//Função para ajustar os BD5/BD6/BEA de guias executadas simulttaneamente no portal
function BD6_DEL_Z()

Local cSql := ""
Local nReg := 0
Local cMsg := ""

//Query pra pegar os Recnos do BD5, BD6 e BEA, não pegamos o BE2, nem o BD7 pq 
//Não vai ter criado
cSql := " Select BD6.R_E_C_N_O_ REC6, BD5.R_E_C_N_O_ REC5, BEA.R_E_C_N_O_ RECA "
cSql += " from " + RetSqlName("BD6") + " BD6 "

cSql += " Inner Join " + RetSqlName("BD5") + " BD5 On "
cSql += "BD5_CODOPE = BD6.BD6_CODOPE AND "
cSql += "BD5_CODLDP = BD6.BD6_CODLDP AND "
cSql += "BD5_ANOPAG = BD6.BD6_ANOPAG AND "
cSql += "BD5_MESPAG = BD6.BD6_MESPAG AND "
cSql += "BD5_CODPEG = BD6.BD6_CODPEG AND "
cSql += "BD5_NUMERO = BD6.BD6_NUMERO "

cSql += " Inner Join " + RetSqlName("BEA") + " BEA On "
cSql += "BEA_OPEPEG = BD5_CODOPE AND "
cSql += "BEA_CODLDP = BD5_CODLDP AND "
cSql += "BEA_ANOPAG = BD5_ANOPAg AND "
cSql += "BEA_MESPAG = BD5_MESPAG AND "
cSql += "BEA_CODPEG = BD5_CODPEG AND "
cSql += "BEA_NUMGUI = BD5_NUMERO "

//Guias Ativas, sem código do procedimento, do local genérico de digitação e não deletadas
//referentes à BEAs sem status (fica assim quando não gera o BE2 da BEA)
cSql += " Where BD6_CODPRO = '' AND BD6_SITUAC = '1' "
cSql += " AND BD6_CODLDP = '" + PLSRETLDP(9) + "' AND BD6.D_E_L_E_T_ = ' ' "
cSql += " AND BD5.D_E_L_E_T_ = ' ' AND BEA.D_E_L_E_T_ = ' ' AND BEA.BEA_STATUS = '' "

cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"BD6_DEL_Z",.F.,.T.)
BD6_DEL_Z->(DbGoTop())

//Confirmação
If !(BD6_DEL_Z->(EoF()))
	If !(MsgYesNo("Deseja Prosseguir o ajuste de base?"))
		Return
	Endif
EndIf

//Daí deletamos os registros
While !(BD6_DEL_Z->(EoF()))

	Begin Transaction
	
		BD5->(DbGoTo(BD6_DEL_Z->REC5))
		BD5->(RecLock("BD5", .F.))
			BD5->(DbDelete())
			//BD5->(DbRecall()) se precisar recuperar de volta o que foi deletado.. altere as cláusulas do DELETE na query também
		BD5->(MsUnLock())
		
		BD6->(DbGoTo(BD6_DEL_Z->REC6))
		BD6->(RecLock("BD6", .F.))
			BD6->(DbDelete())
			//BD6->(dbRecall()) se precisar recuperar de volta o que foi deletado.. altere as cláusulas do DELETE na query também
		BD6->(MsUnlock())
		
		BEA->(DbGoTo(BD6_DEL_Z->RECA))
		BEA->(RecLock("BEA", .F.))
			BEA->(DbDelete())
			//BEA->(DbRecall()) se precisar recuperar de volta o que foi deletado.. altere as cláusulas do DELETE na query também
		BEA->(MsUnLock())
		
	End Transaction
	nReg++
	
	BD6_DEL_Z->(DbSkip())
EndDo

BD6_DEL_Z->(dbCloseArea())

//Mensagem pro usuário
If nReg == 0
	cMsg := " Processo finalizado, não foram identificados registros com problemas "
Else
	cMsg := " Processo finalizado, foram ajustados " + AllTrim(Str(nReg)) + " registros "
EndIf

MsgInfo(cMsg)

return



