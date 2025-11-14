#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TopConn.ch'

#Define STR_PULA	chr(13)+chr(10)

/*/{Protheus.doc} zEXSLDIN
//Acerto dos Saldos Iniciais
@author Fernando Silva - Global
@since 14/08/2018
@version 1.0

@type function
/*/

user function --SLDIN()

Local aArea 	:= GetArea()
Local cQuery	:= ''
Local cArquivo	:=CriaTab(,.F.)
Local cTeste	:= ''

//Montando a Consulta... na tabela SB9
	cQuery := " SELECT "							+ STR_PULA
	cQuery += " RTRIM(SB9.B9_FILIAL)+RTRIM(SB9.B9_COD)+RTRIM(SB9.B9_LOCAL)+RTRIM(SB9.B9_DATA) AS B9CHAVE," + STR_PULA
	cQuery += " SB9.B9_FILIAL,SB9.B9_COD,SB9.B9_LOCAL,SB9.B9_DATA,SB9.B9_QINI" + STR_PULA
	cQuery += " FROM 								"+ STR_PULA
	cQuery += "   "+RetSQLName("SB9")+" SB9 		"+ STR_PULA
	cQuery += " WHERE 								"+ STR_PULA
	cQuery += "   SB9.D_E_L_E_T_ = '' 				"+ STR_PULA
	cQuery += "   AND SB9.B9_DATA='20180731'		"+ STR_PULA
	cQuery += "   GROUP BY							"+ STR_PULA
	cQuery += "   SB9.B9_FILIAL,					"+ STR_PULA
	cQuery += "   SB9.B9_COD,						"+ STR_PULA
	cQuery += "   SB9.B9_LOCAL,						"+ STR_PULA
	cQuery += "   SB9.B9_DATA,						"+ STR_PULA
	cQuery += "   SB9.B9_QINI						"+ STR_PULA
	cQuery += "   ORDER BY							"+ STR_PULA
	cQuery += "   SB9.B9_FILIAL,					"+ STR_PULA
	cQuery += "   SB9.B9_COD,						"+ STR_PULA
	cQuery += "   SB9.B9_LOCAL,						"+ STR_PULA
	cQuery += "   SB9.B9_DATA						"+ STR_PULA
	cQuery := ChangeQuery(cQuery)
	
//Executando consulta
	TCQuery cQuery New Alias "QRY_SB9"
	
	MsgInfo("Query SB9 realizada")
	
//Montando a Consulta... na tabela SBJ para comparação
	cQuery := " SELECT "							+ STR_PULA
	cQuery += " RTRIM(SBJ.BJ_FILIAL)+RTRIM(SBJ.BJ_COD)+RTRIM(SBJ.BJ_LOCAL)+RTRIM(SBJ.BJ_DATA) AS BJCHAVE," + STR_PULA
	cQuery += " SUM(SBJ.BJ_QINI) AS BJTOTAL,		"+ STR_PULA		
	cQuery += " SBJ.BJ_FILIAL,SBJ.BJ_COD,SBJ.BJ_LOCAL,SBJ.BJ_DATA" + STR_PULA
	cQuery += " FROM 								"+ STR_PULA
	cQuery += "   "+RetSQLName("SBJ")+" SBJ 		"+ STR_PULA
	cQuery += " WHERE 								"+ STR_PULA
	cQuery += "   SBJ.D_E_L_E_T_ = '' 				"+ STR_PULA
	cQuery += "   AND SBJ.BJ_DATA='20180731'		"+ STR_PULA
	cQuery += "   GROUP BY							"+ STR_PULA
	cQuery += "   SBJ.BJ_FILIAL,					"+ STR_PULA
	cQuery += "   SBJ.BJ_COD,						"+ STR_PULA
	cQuery += "   SBJ.BJ_LOCAL,						"+ STR_PULA
	cQuery += "   SBJ.BJ_DATA,						"+ STR_PULA
	cQuery += "   SBJ.BJ_QINI						"+ STR_PULA
	cQuery += "   ORDER BY							"+ STR_PULA
	cQuery += "   SBJ.BJ_FILIAL,					"+ STR_PULA
	cQuery += "   SBJ.BJ_COD,						"+ STR_PULA
	cQuery += "   SBJ.BJ_LOCAL,						"+ STR_PULA
	cQuery += "   SBJ.BJ_DATA						"+ STR_PULA
	cQuery := ChangeQuery(cQuery)
	
//Executando consulta
	TCQuery cQuery New Alias "QRY_SBJ"

MsgInfo("Query SBJ realizada")


IndRegua("QRY_SB9",cArquivo,QRY_SB9->B9CHAVE,,)
DbSelectArea("QRY_SB9")
DbGoTop()	
cTeste := QRY_SB9->B9CHAVE

DbSelectArea("QRY_SBJ")
DbGoTop()

MsgAlert(STR(cTeste))	
//While !QRY_SB9->(EoF())
	//DbSelectArea("QRY_SBJ")
	//DbSeek(xFilial("SB9")+QRY_SB9->B9CHAVE)
	//MsAlert("ENCONTRADO" + STR(QRY_SBJ->BJCHAVE))
//End Do	

MsAlert()
	
return