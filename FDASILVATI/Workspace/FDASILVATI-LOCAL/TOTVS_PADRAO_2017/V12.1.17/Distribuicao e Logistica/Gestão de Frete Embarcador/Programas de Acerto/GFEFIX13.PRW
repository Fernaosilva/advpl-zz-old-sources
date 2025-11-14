#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.ch"
#Include "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"

/*-------------------------------------------------------------------                                                                            
{Protheus.doc} GFEFIX13
Acerto da data de entrega nas notas de saída do protheus com os documentos de carga

@author Equipe Frete Embarcador
@since 10/11/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEFIX13()
	Local cMsg := ""
	Local aAreaGU3
	Local lExec := .T.

	If !SuperGetMv("MV_INTGFE",.F.,.F.)
		MsgInfo("Integração com o GFE deve estar ativa!(MV_INTGFE)","INFO")
		Return
	EndIf
	
	If SuperGetMv("MV_ERPGFE",.F.,"1") != "2"
		MsgInfo("ERP Integrado deve ser o Protheus!(MV_ERPGFE)","INFO")
		Return
	EndIf
	
	If SuperGetMv("MV_INTGFE2",.F.,"2") != "1"
		MsgInfo("Modo de integração deve ser Direto!(MV_INTGFE2)","INFO")
		Return
	EndIf
	
	If !SuperGetMv("MV_GFEIDTE",.F.,.F.)
		MsgInfo("O parâmetro Registrar Entrega deve estar ativo!(MV_GFEIDTE)","INFO")
		Return
	EndIf
	
	
	If MsgYesNo("É de EXTREMA IMPORTÂNCIA que seja feito um Backup (Cópia) da Base antes de executar o programa de acerto GFEFIX13!"+CRLF+CRLF+" Confirmar operação?","ATENÇÃO")
		MsgRun("Aguarde Processando...","Processando",{||AtuDtEntr()})
		//AtuDtEntr()// Atualiza a data de entrega dos documetnos de saída do protheus
	
		GFEUFIXATU("GFEFIX13")
		MsgInfo("Operação Concluída!","INFO")
	EndIf
Return()

Static Function AtuDtEntr()
	Local cQuery := ""
			
	cQuery += "Update " + RetSqlName("SF2")
	cQuery += "		Set F2_DTENTR = GWU.GWU_DTENT "
	cQuery += "  		FROM " + RetSqlName("SF2") + " SF2"
	cQuery += " 		INNER JOIN " + RetSqlName("GW1") + " GW1 ON GW1.GW1_NRDC = SF2.F2_DOC"
	cQuery += "  				      AND GW1.GW1_SERDC = SF2.F2_SERIE"
	cQuery += "					  AND GW1.GW1_FILIAL = SF2.F2_FILIAL"
	cQuery += "					  AND EXISTS ("
	cQuery += "					  	SELECT X5_DESCRI" 
	cQuery += "							FROM " + RetSqlName("SX5")
	cQuery += "					   		WHERE X5_TABELA = 'MQ' AND X5_CHAVE IN (SF2.F2_TIPO, SF2.F2_TIPO+'S')" 
	cQuery += "					  AND X5_DESCRI LIKE GW1.GW1_CDTPDC+'%')  "
	cQuery += "					  AND GW1.GW1_SIT = '5' "
	cQuery += "					  AND GW1.GW1_ORIGEM = '2' "
	cQuery += " 		INNER JOIN " + RetSqlName("GWU") + " GWU "
	cQuery += "					  ON GWU.R_E_C_N_O_ = (SELECT MAX(R_E_C_N_O_) FROM "	+ RetSqlName("GWU") + " GWUA"
	cQuery += "					  WHERE GWUA.GWU_FILIAL = GW1.GW1_FILIAL"
	cQuery += "							AND GWUA.GWU_CDTPDC = GW1.GW1_CDTPDC"
	cQuery += "							AND GWUA.GWU_EMISDC = GW1.GW1_EMISDC"
	cQuery += "							AND GWUA.GWU_SERDC = GW1.GW1_SERDC"
	cQuery += "							AND GWUA.GWU_NRDC = GW1.GW1_NRDC "
	cQuery += "							AND GWUA.GWU_PAGAR = '1' "
	cQuery += "							AND GWUA.D_E_L_E_T_ = '')"
	cQuery += "		INNER JOIN " + RetSqlName("GU3") + " GU3 "
	cQuery += "						ON GU3.GU3_FILIAL = '" + xFilial("GU3") + "'"
	cQuery += "						AND GU3.GU3_CDEMIT = GW1.GW1_CDDEST"
	If SuperGetMv("MV_EMITMP",.F.,"0") == "1"//numeração própria
		cQuery += "					   AND GU3.GU3_CDERP = SF2.F2_CLIENTE"
		cQuery += "					   AND GU3.GU3_CDCERP = SF2.F2_LOJA"
	Else
		cQuery += "					LEFT JOIN " + RetSqlName("SA2") + " SA2 ON "
		cQuery += "					GU3.GU3_IDFED = SA2.A2_GCG"
		cQuery += "					AND SF2.F2_CLIENTE = SA2.A2_COD "
		cQuery += "					AND SF2.F2_LOJA = SA2.A2_LOJA "
		cQuery += "					AND SF2.F2_TIPO IN('D','B')"
		cQuery += "					AND SA2.D_E_L_E_T_ = ''"
		cQuery += "					LEFT JOIN " + RetSqlName("SA1") + " SA1 ON "
		cQuery += "					GU3.GU3_IDFED = SA1.A1_GCG"
		cQuery += "					AND SF2.F2_CLIENTE = SA1.A1_COD "
		cQuery += "					AND SF2.F2_LOJA = SA1.A1_LOJA "
		cQuery += "					AND SF2.F2_TIPO NOT IN('D','B')"
		cQuery += "					AND SA1.D_E_L_E_T_ = ''"
	EndIf
	
	cQuery += "		WHERE SF2.D_E_L_E_T_ = '' AND GW1.D_E_L_E_T_ = '' AND GU3.D_E_L_E_T_ = '' AND SF2.F2_DTENTR = ''"
	TCSQLExec(cQuery)
Return