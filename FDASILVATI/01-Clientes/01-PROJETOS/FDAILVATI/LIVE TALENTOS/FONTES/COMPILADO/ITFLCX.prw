#include "protheus.ch"
#include "TOPCONN.CH" 
#include "ap5mail.ch"                                                                                             
#include "tbiconn.ch" 

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ITFLCX  ≥ Por: Guilherme Coronado Rodrigues≥ Data ≥02.01.19≥ ±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±                                           
±±≥Descricao ≥ FunÁ„o para realizar a exportaÁ„o de uma tabela de preÁo   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Especifico CNA                                             ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

User Function ITFLCX()
	Local aParamBox   := {}
	Local aRet 		  := {}   
    Local dDt         := StoD("")    
    
    //Parametros iniciais.. 
	aAdd(aParamBox,{1,"Dt. Baixa de"       , dDt, "@E XX/XX/XXXX" , "", "", "", 50, .F.}) // Tipo caractere
	aAdd(aParamBox,{1,"Dt. Baixa ate"      , dDt, "@E XX/XX/XXXX" , "", "", "", 50, .F.}) // Tipo caractere
 	aAdd(aParamBox,{1,"Dt. LanÁamento de"  , dDt, "@E XX/XX/XXXX" , "", "", "", 50, .F.}) // Tipo caractere
	aAdd(aParamBox,{1,"Dt. LanÁamento ate" , dDt, "@E XX/XX/XXXX" , "", "", "", 50, .F.}) // Tipo caractere
	
	If ParamBox(aParamBox,"Par‚metros - Fluxo de Caixa",@aRet,,,,,,,,.F.)
	   Processa( {|| EXPFLCX(aRet[1],aRet[2],aRet[3],aRet[4]) }, "Aguarde a impress„o do relatÛrio...",,.F.)	
	EndIf	 	
    
Return   

Static Function EXPFLCX(dBaixaDe, dBaixaAte, dLancDe, dLancAte)

Local nArq        := 0
Local cQry        := "" 
Local cArqOrigem  := Criatrab(,.F.) + ".csv"  //cria arquivo com nome sequencial 
                                      
cQry := " SELECT DISTINCT "
cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E2_MULTNAT, '') = '1') THEN ISNULL(EZ_NATUREZ,'')  "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E2_MULTNAT, '') IN ('2','')) THEN ISNULL(E5_NATUREZ,'')  "
cQry += " 	END AS [CODNAT], "

cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E2_MULTNAT, '') = '1') THEN RTRIM(ISNULL(SEDNAT.ED_DESCRIC,'')) "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E2_MULTNAT, '') IN ('2','')) THEN RTRIM(ISNULL(SED.ED_DESCRIC,'')) "
cQry += " 	END AS [DESNAT], "

cQry += "   SA2.A2_NOME AS [NOME], "

cQry += "   CASE " 
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN E5_DATA "
cQry += "     WHEN E5_ORIGEM <> 'FINA100' THEN E2_EMISSAO "
cQry += "   END AS [LANC],  "

cQry += "   SE5.E5_DATA AS [BAIXA], "

cQry += "   CASE  "
cQry += "     WHEN E5_ORIGEM = 'FINA100' AND E5_TIPODOC = 'TR' THEN 'Transf. Bancaria' "
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN 'Mov. Bancaria' "
cQry += "     WHEN E5_TIPO = 'PA' THEN 'Pagamento Antecipado' "
cQry += "  	  WHEN E5_TIPODOC = 'CP' THEN 'CompensaÁ„o' "
cQry += "     WHEN E5_TIPO <> 'PA' THEN 'Baixa' "
cQry += "   END AS [TIPO],  "

cQry += "   CASE " 
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN E5_DOCUMEN "
cQry += "     WHEN E5_TIPO = 'PA' THEN E5_NUMERO "
cQry += "  	  WHEN E5_TIPODOC = 'CP' THEN 'TIT: ' + E5_NUMERO + ' | PA: ' + SUBSTRING(E5_DOCUMEN,4,9) "
cQry += "     WHEN E5_TIPO <> 'PA' THEN E5_NUMERO "
cQry += "   END AS [NUM],  "

cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E2_MULTNAT, '') = '1') THEN ISNULL(EZ_VALOR,'0')  "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E2_MULTNAT, '') IN ('2','')) THEN ISNULL(E5_VALOR,'0')  "
cQry += " 	END AS [VALOR],  "

cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E2_MULTNAT, '') = '1') THEN RTRIM(ISNULL(CTTNAT.CTT_CUSTO,'')) + ' - ' + RTRIM(ISNULL(CTTNAT.CTT_DESC01,'')) "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E2_MULTNAT, '') IN ('2','')) THEN RTRIM(ISNULL(CTT.CTT_CUSTO,'')) + ' - ' + RTRIM(ISNULL(CTT.CTT_DESC01,'')) "
cQry += " 	END AS [CCUSTO],  "

cQry += " 	RTRIM(SA6BAN.A6_NUMCON) + '-' + RTRIM(SA6BAN.A6_DVCTA) + ' - ' + RTRIM(SA6BAN.A6_NOME) AS [BANCO] ,  "

cQry += "   CASE  "
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN E5_HISTOR "
cQry += "     WHEN (E5_MULTNAT = '1' OR ISNULL(E2_MULTNAT, '') = '1') THEN ISNULL(SEZ.EZ_XHISTO,'')  "
cQry += "  	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E2_MULTNAT, '') IN ('2','')) THEN ISNULL(E2_HIST,'')  "
cQry += "   END AS [HIST]  "

cQry += "   FROM      " + RetSqlName("SE5") + " SE5 "

cQry += "   LEFT JOIN " + RetSqlName("SE2") + " SE2 ON E2_FILIAL = '" + xFilial("SE2") + "' AND E5_TIPO    = E2_TIPO    AND E5_PREFIXO     = E2_PREFIXO  "
cQry += "   		                               AND E5_NUMERO = E2_NUM                   AND E5_PARCELA = E2_PARCELA AND E5_CLIFOR      = E2_FORNECE  "
cQry += "   		                               AND E5_LOJA   = E2_LOJA	                AND E2_NUM    <> ''         AND SE2.D_E_L_E_T_ = '' "

cQry += "   LEFT JOIN " + RetSqlName("SED") + " SED ON ED_FILIAL = '" + xFilial("SED") + "' AND E5_NATUREZ = ED_CODIGO AND SED.D_E_L_E_T_ = '' "

cQry += "   LEFT JOIN " + RetSqlName("SEV") + " SEV ON EV_FILIAL = '" + xFilial("SEV") + "' AND E5_TIPO = EV_TIPO AND E5_PREFIXO = EV_PREFIXO "
cQry += "                                          AND E5_CLIFOR = EV_CLIFOR                AND E5_LOJA = EV_LOJA AND E5_NUMERO  = EV_NUM "
cQry += "                                          AND EV_NUM    <> ''                      AND SEV.D_E_L_E_T_ = '' "

cQry += "   LEFT JOIN " + RetSqlName("SEZ") + " SEZ ON EZ_FILIAL = '" + xFilial("SEZ") + "' AND E5_TIPO   = EZ_TIPO   AND E5_PREFIXO = EZ_PREFIXO "
cQry += "   		                               AND E5_NUMERO = EZ_NUM                   AND E5_CLIFOR = EZ_CLIFOR AND E5_LOJA    = EZ_LOJA "
cQry += "   		                               AND EZ_NUM    <> ''                      AND SEZ.D_E_L_E_T_ = '' " 

cQry += "   LEFT JOIN " + RetSqlName("SA6") + " SA6BAN ON SA6BAN.A6_FILIAL  = '" + xFilial("SA6") + "' AND SA6BAN.A6_COD    = E5_BANCO "
cQry += "   		                                  AND SA6BAN.A6_AGENCIA = E5_AGENCIA               AND SA6BAN.A6_NUMCON = E5_CONTA " 
cQry += "   		                                  AND SA6BAN.D_E_L_E_T_ = '' "

cQry += "   LEFT JOIN " + RetSqlName("SED") + " SEDNAT ON SEDNAT.ED_FILIAL  = '" + xFilial("SED") + "' AND EZ_NATUREZ = SEDNAT.ED_CODIGO "
cQry += "   		                                  AND SEDNAT.D_E_L_E_T_ = '' " 

cQry += "   LEFT JOIN " + RetSqlName("SA2") + " SA2 ON A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = E5_CLIFOR "
cQry += "   		                               AND A2_LOJA   = E5_LOJA                  AND SA2.D_E_L_E_T_ = '' " 

cQry += "   LEFT JOIN " + RetSqlName("CTT") + " CTT ON CTT.CTT_FILIAL = '" + xFilial("CTT") + "' AND CTT.CTT_CUSTO = E5_CCUSTO  "
cQry += "   		                               AND CTT.D_E_L_E_T_ = '' "

cQry += "   LEFT JOIN " + RetSqlName("CTT") + " CTTNAT ON CTTNAT.CTT_FILIAL = '" + xFilial("CTT") + "' AND CTTNAT.CTT_CUSTO = EZ_CCUSTO "
cQry += "   		                                  AND CTTNAT.D_E_L_E_T_ = '' "
   
cQry += "   WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "' "

If !Empty(dBaixaDe) .And. !Empty(dBaixaAte)
   cQry += "     AND SE5.E5_DATA BETWEEN '" + DtoS(dBaixaDe) + "' AND '" + DtoS(dBaixaAte) + "' "
EndIf

If !Empty(dLancDe) .And. !Empty(dLancAte)
   cQry += "     AND ( SE5.E5_DATA BETWEEN '" + DtoS(dLancDe) + "' AND '" + DtoS(dLancAte) + "' "
   cQry += "        OR SE2.E2_EMISSAO BETWEEN '" + DtoS(dLancDe) + "' AND '" + DtoS(dLancAte) + "') "
EndIf

cQry += "     AND SE5.E5_MOTBX NOT IN ('FAT','DSD','LIQ','DAC') "
cQry += "     AND SE5.E5_RECPAG = 'P' "
cQry += "     AND SE5.E5_TIPODOC NOT IN ('DC','JR','MT', 'ES','BA')   "
cQry += "     AND SE5.E5_SITUACA = ''   "
cQry += "     AND SE5.E5_TIPO NOT IN ('TX') "
cQry += "     AND SE5.E5_KEY = '' "
cQry += "     AND SE5.E5_DTCANBX = '' "
cQry += "     AND SE5.D_E_L_E_T_ = '' "

cQry += " UNION ALL "

cQry += " SELECT DISTINCT  "
cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E1_MULTNAT, '') = '1') THEN ISNULL(EZ_NATUREZ,'')  "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E1_MULTNAT, '') IN ('2','')) THEN ISNULL(E5_NATUREZ,'')  "
cQry += " 	END AS [CODNAT], "

cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E1_MULTNAT, '') = '1') THEN RTRIM(ISNULL(SEDNAT.ED_DESCRIC,'')) "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E1_MULTNAT, '') IN ('2','')) THEN RTRIM(ISNULL(SED.ED_DESCRIC,'')) "
cQry += " 	END AS [DESNAT], "

cQry += " 	SA1.A1_NOME AS [NOME],  "

cQry += "   CASE " 
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN E5_DATA "
cQry += "     WHEN E5_ORIGEM <> 'FINA100' THEN E1_EMISSAO "
cQry += "   END AS [LANC],  "

cQry += "   SE5.E5_DATA AS [BAIXA],  "

cQry += "   CASE  "
cQry += "     WHEN E5_ORIGEM = 'FINA100' AND E5_TIPODOC = 'TR' THEN 'Transf. Bancaria' "
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN 'Mov. Bancaria' "
cQry += "  	  WHEN E5_TIPO = 'RA' THEN 'Recebimento Antecipado' "
cQry += "  	  WHEN E5_TIPODOC = 'CP' THEN 'CompensaÁ„o' "
cQry += "     WHEN E5_TIPO <> 'RA' THEN 'Baixa' "
cQry += "   END AS [TIPO],  "

cQry += "   CASE  "
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN E5_DOCUMEN "
cQry += "  	  WHEN E5_TIPO = 'RA' THEN E5_NUMERO "
cQry += "  	  WHEN E5_TIPODOC = 'CP' THEN 'TIT: ' + E5_NUMERO + ' | RA: ' + SUBSTRING(E5_DOCUMEN,4,9) "
cQry += "     WHEN E5_TIPO <> 'RA' THEN  E5_NUMERO "
cQry += "   END AS [NUM],  "

cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E1_MULTNAT, '') = '1') THEN ISNULL(EZ_VALOR,'0')  "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E1_MULTNAT, '') IN ('2','')) THEN ISNULL(E5_VALOR,'0')  "
cQry += " 	END AS [VALOR],  "

cQry += " 	CASE  "
cQry += " 	  WHEN (E5_MULTNAT = '1' OR ISNULL(E1_MULTNAT, '') = '1') THEN RTRIM(ISNULL(CTTNAT.CTT_CUSTO,'')) + ' - ' + RTRIM(ISNULL(CTTNAT.CTT_DESC01,'')) "
cQry += " 	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E1_MULTNAT, '') IN ('2','')) THEN RTRIM(ISNULL(CTT.CTT_CUSTO,'')) + ' - ' + RTRIM(ISNULL(CTT.CTT_DESC01,'')) "
cQry += " 	END AS [CCUSTO],  "

cQry += " 	RTRIM(SA6BAN.A6_NUMCON) + '-' + RTRIM(SA6BAN.A6_DVCTA) + ' - ' + RTRIM(SA6BAN.A6_NOME) AS [BANCO] ,  "

cQry += "   CASE  "
cQry += "     WHEN E5_ORIGEM = 'FINA100' THEN E5_HISTOR "
cQry += "  	  WHEN (E5_MULTNAT = '1' OR ISNULL(E1_MULTNAT, '') = '1') THEN ISNULL(SEZ.EZ_XHISTO,'')  "
cQry += "  	  WHEN (E5_MULTNAT IN ('2','') OR ISNULL(E1_MULTNAT, '') IN ('2','')) THEN ISNULL(E1_HIST,'')  "
cQry += "   END AS [HIST]  "

cQry += " FROM      " + RetSqlName("SE5") + " SE5 "
cQry += " LEFT JOIN " + RetSqlName("SE1") + " SE1 ON E1_FILIAL  = '" + xFilial("SE1") + "' AND E5_TIPO    = E1_TIPO   AND E5_PREFIXO = E1_PREFIXO   AND E5_NUMERO  = E1_NUM   AND E5_PARCELA = E1_PARCELA "
cQry += " 		                                 AND E5_CLIFOR  = E1_CLIENTE               AND E5_LOJA    = E1_LOJA	  AND E1_NUM    <> ''           AND SE1.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("SED") + " SED ON ED_FILIAL  = '" + xFilial("SED") + "' AND E5_NATUREZ = ED_CODIGO AND SED.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("SEV") + " SEV ON EV_FILIAL  = '" + xFilial("SEV") + "' AND E5_TIPO    = EV_TIPO   AND E5_PREFIXO = EV_PREFIXO   AND E5_CLIFOR  = EV_CLIFOR   AND E5_LOJA    = EV_LOJA "
cQry += "                                        AND E5_NUMERO  = EV_NUM                   AND EV_NUM    <> ''        AND SEV.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("SEZ") + " SEZ ON EZ_FILIAL  = '" + xFilial("SEZ") + "' AND E5_TIPO    = EZ_TIPO   AND E5_PREFIXO = EZ_PREFIXO   AND E5_NUMERO  = EZ_NUM  AND E5_CLIFOR  = EZ_CLIFOR "
cQry += " 		                                 AND E5_LOJA    = EZ_LOJA                  AND EZ_NUM    <> ''        AND SEZ.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("SA6") + " SA6BAN ON SA6BAN.A6_FILIAL  =  '" + xFilial("SA6") + "'  AND SA6BAN.A6_COD    = E5_BANCO AND SA6BAN.A6_AGENCIA = E5_AGENCIA AND SA6BAN.A6_NUMCON = E5_CONTA  AND SA6BAN.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("SED") + " SEDNAT ON SEDNAT.ED_FILIAL  =  '" + xFilial("SED") + "'  AND EZ_NATUREZ       = SEDNAT.ED_CODIGO   AND SEDNAT.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("SA1") + " SA1    ON SA1.A1_FILIAL     =  '" + xFilial("SA1") + "'  AND SA1.A1_COD       = E5_CLIFOR   AND A1_LOJA = E5_LOJA AND SA1.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("CTT") + " CTT    ON CTT.CTT_FILIAL    =  '" + xFilial("CTT") + "'  AND CTT.CTT_CUSTO    = E5_CCUSTO   AND CTT.D_E_L_E_T_ = '' "

cQry += " LEFT JOIN " + RetSqlName("CTT") + " CTTNAT ON CTTNAT.CTT_FILIAL =  '" + xFilial("CTT") + "'  AND CTTNAT.CTT_CUSTO = EZ_CCUSTO   AND CTTNAT.D_E_L_E_T_ = '' "

cQry += " WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "'  "

If !Empty(dBaixaDe) .And. !Empty(dBaixaAte)
   cQry += "     AND SE5.E5_DATA BETWEEN '" + DtoS(dBaixaDe) + "' AND '" + DtoS(dBaixaAte) + "' "
EndIf

If !Empty(dLancDe) .And. !Empty(dLancAte)
   cQry += "     AND ( SE5.E5_DATA BETWEEN '" + DtoS(dLancDe) + "' AND '" + DtoS(dLancAte) + "' "
   cQry += "        OR SE1.E1_EMISSAO BETWEEN '" + DtoS(dLancDe) + "' AND '" + DtoS(dLancAte) + "') "
EndIf

cQry += "   AND SE5.E5_MOTBX NOT IN ('FAT','DSD','LIQ','DAC') "
cQry += "   AND SE5.E5_RECPAG = 'R' "
cQry += "   AND SE5.E5_TIPODOC NOT IN ('DC','JR','MT', 'ES','BA') "
cQry += "   AND SE5.E5_SITUACA = ''   "
cQry += "   AND SE5.E5_TIPO NOT IN ('TX') "
cQry += "   AND SE5.E5_KEY = '' "
cQry += "   AND SE5.E5_DTCANBX = '' "
cQry += "   AND SE5.D_E_L_E_T_ = ''  "

cQry += " ORDER BY BAIXA, CODNAT, NUM "


If Select("TRBFLCX") > 0
	TRBFLCX->(DbCloseArea())
EndIf  
                                                                  
TcQuery cQry New Alias "TRBFLCX"    

TRBFLCX->(DbGoTop())                                                    

If TRBFLCX->(Eof())   
   Conout("N„o h· dados para exportar.")
   MsgAlert("N„o h· dados para exportar.")
   Return
Else                     
   ProcRegua(TRBFLCX->(LastRec()))
   nArq := FCreate( cArqOrigem )
   
   aCab  := {}
   Aadd(aCab, { "EMPRESA"           , "FIL", "@!", 040, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })
   Aadd(aCab, { "NATUREZA"          , "NAT", "@!", 010, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " }) 
   Aadd(aCab, { "DESC. NATUREZA"    , "DES", "@!", 060, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })
   Aadd(aCab, { "FORNECEDOR/CLIENTE", "NOM", "@!", 065, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })   
   Aadd(aCab, { "DATA LAN«AMENTO"   , "EMI", "@!", 008, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "D", "   ", "R", " ", " " })
   Aadd(aCab, { "DATA BAIXA"        , "BAI", "@!", 008, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "D", "   ", "R", " ", " " }) 
   Aadd(aCab, { "TIPO"              , "TIP", "@!", 040, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })
   Aadd(aCab, { "TITULO/ADTO"       , "ADT", "@!", 030, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })
   Aadd(aCab, { "VALOR"             , "VAL", "@!", 016, 002, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "N", "   ", "R", " ", " " })
   Aadd(aCab, { "CENTRO DE CUSTO"   , "CCC", "@!", 055, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " }) 
   Aadd(aCab, { "BANCO"             , "BAN", "@!", 060, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })
   Aadd(aCab, { "HISTORICO"         , "HIS", "@!", 250, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })
   Aadd(aCab, { "DESP/REC/COMP"     , "REC", "@!", 015, 000, "", "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†", "C", "   ", "R", " ", " " })            
	          
   aCols := {}
   
   While TRBFLCX->(!Eof())    
      IncProc("Preparando exportaÁ„o dos dados...")                                
      
      cDtBaixa := SubStr(TRBFLCX->BAIXA ,7,2) + "/" + SubStr(TRBFLCX->BAIXA ,5,2) + "/" + SubStr(TRBFLCX->BAIXA ,1,4)
      cDtEmis  := SubStr(TRBFLCX->LANC,7,2) + "/" + SubStr(TRBFLCX->LANC,5,2) + "/" + SubStr(TRBFLCX->LANC,1,4)
      cDesp    := ""
      
      If Upper(AllTrim(TRBFLCX->TIPO)) == "COMPENSA«√O"
         cDesp := "C - COMPENSA«√O"      
      ElseIf Upper(AllTrim(TRBFLCX->TIPO)) == "PAGAMENTO ANTECIPADO"
         cDesp := "D - DESPESA"
      ElseIf Upper(AllTrim(TRBFLCX->TIPO)) == "RECEBIMENTO ANTECIPADO"
         cDesp := "R - RECEITA" 
      ElseIf (Upper(AllTrim(TRBFLCX->TIPO)) == "BAIXA" .And. SubStr(TRBFLCX->CCUSTO,1,1) <> '1')
         cDesp := "D - DESPESA"                        
      ElseIf (Upper(AllTrim(TRBFLCX->TIPO)) == "BAIXA" .And. SubStr(TRBFLCX->CCUSTO,1,1) == '1')
         cDesp := "R - RECEITA"
      ElseIf "BANCARIA" $ Upper(AllTrim(TRBFLCX->TIPO))
         cDesp := "D - DESPESA"
      EndIf
      
      If Upper(AllTrim(TRBFLCX->TIPO)) == "COMPENSA«√O"
         cQry := " SELECT COUNT(*) AS TOTBX "
         cQry += " FROM " + RetSqlName("SE5") + " SE5 "
         cQry += " WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "' "
         cQry += " AND SUBSTRING(SE5.E5_DOCUMEN,4,9) = '" + SUBSTR(TRBFLCX->NUM,6,9) + "' "
         cQry += " AND SE5.E5_TIPODOC = 'BA' "
         cQry += " AND SE5.D_E_L_E_T_ = '' "
         
         If Select("TRBBX") > 0
         	TRBBX->(DbCloseArea())
         EndIf  
                                                                           
         TcQuery cQry New Alias "TRBBX"    
         
         TRBBX->(DbGoTop())                                                    
         
         If TRBBX->(!Eof())         
            nTotBx := TRBBX->TOTBX
         Else
            nTotBx := 0
         EndIf
         
         TRBBX->(DbCloseArea())
         
         cQry := " SELECT COUNT(*) AS TOTES "
         cQry += " FROM " + RetSqlName("SE5") + " SE5 "
         cQry += " WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "' "
         cQry += " AND SUBSTRING(SE5.E5_DOCUMEN,4,9) = '" + SUBSTR(TRBFLCX->NUM,22,9) + "' "
         cQry += " AND SE5.E5_TIPODOC = 'ES' "
         cQry += " AND SE5.D_E_L_E_T_ = '' "  

         If Select("TRBES") > 0
         	TRBES->(DbCloseArea())
         EndIf  
                                                                           
         TcQuery cQry New Alias "TRBES"    
         
         TRBES->(DbGoTop())                                                    
         
         If TRBES->(!Eof())         
            nTotEs := TRBES->TOTES
         Else
            nTotEs := 0
         EndIf
         
         TRBES->(DbCloseArea())
      
         If nTotBx > nTotES
            aAdd(aCols, { SM0->M0_FILIAL, TRBFLCX->CODNAT, TRBFLCX->DESNAT, TRBFLCX->NOME  , cDtEmis        , cDtBaixa     ,; 
                          TRBFLCX->TIPO , TRBFLCX->NUM   , TRBFLCX->VALOR , TRBFLCX->CCUSTO, TRBFLCX->BANCO ,TRBFLCX->HIST ,; 
                          cDesp   })
         
         EndIf
      Else
         aAdd(aCols, { SM0->M0_FILIAL, TRBFLCX->CODNAT, TRBFLCX->DESNAT, TRBFLCX->NOME  , cDtEmis        , cDtBaixa     ,; 
                       TRBFLCX->TIPO , TRBFLCX->NUM   , TRBFLCX->VALOR , TRBFLCX->CCUSTO, TRBFLCX->BANCO ,TRBFLCX->HIST ,; 
                       cDesp   })
      EndIf                                                   
      TRBFLCX->(dbSkip())
   EndDo 
   
   IncProc("Exportando dados...")
   Processa({|| (GDToExcel(aCab,aCols,"Fluxo de Caixa",,.F.,.F.,.F.) ) })
   
EndIf

Return


Static Function GDToExcel(aHeader,aCols,cWorkSheet,cTable,lTotalize,lPicture,_lPula1)	
	Local oFWMSExcel := FWMSExcel():New()	
	Local oMsExcel	
	Local aCells	
	Local cType
	Local cColumn	
	Local cFile
	Local cFileTMP	
	Local cPicture	
	Local lTotal	
	Local nRow
	Local nRows
	Local nField
	Local nFields	
	Local nAlign
	Local nFormat	
	Local uCell	
	DEFAULT cWorkSheet := "GETDADOS"
	DEFAULT cTable := cWorkSheet
	DEFAULT lTotalize := .T.
	DEFAULT lPicture := .F.	
	BEGIN SEQUENCE	
		oFWMSExcel:AddworkSheet(cWorkSheet)
		oFWMSExcel:AddTable(cWorkSheet,cTable)
		nFields := Len( aHeader )-iif(_lPula1,1,0)
		For nField := 1 To nFields
			cType := aHeader[nField+Iif(_lPula1,1,0)][2]
			nAlign := IF(cType=="C",1,IF(cType=="N",3,2))
			nFormat := IF(cType=="D",8,IF(cType=="N",2,1))
			cColumn := aHeader[nField+Iif(_lPula1,1,0)][1]
			lTotal := ( lTotalize .and. cType == "N" )
			oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
		Next nField				
		aCells := Array(nFields)		
		nRows := Len( aCols )
		For nRow := 1 To nRows
			For nField := 1 To nFields
				uCell := aCols[nRow][nField+Iif(_lPula1,1,0)]
				IF ( lPicture )
					cPicture := aHeader[nField+Iif(_lPula1,1,0)][3]
					IF .NOT.( Empty(cPicture) )
						uCell := Transform(uCell,cPicture)
					EndIF
				EndIF
				aCells[nField] := uCell
			Next nField
			oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
		Next nRow				
		oFWMSExcel:Activate()		
		cFile := ( CriaTrab( NIL, .F. ) + ".xml" )		
		While File( cFile )
			cFile := ( CriaTrab( NIL, .F. ) + ".xml" )
		End While		
		oFWMSExcel:GetXMLFile( cFile )
		oFWMSExcel:DeActivate()		
		IF .NOT.( File( cFile ) )
			cFile := ""
			BREAK
		EndIF		                  
		
		cFileTMP := ( GetTempPath() + CriaTrab( NIL, .F. )+'.xml' )
		Do While File( cFileTmp )
			cFileTmp := ( GetTempPath() + CriaTrab( NIL, .F. )+'.xml' )
		End Do
		IF .NOT.( __CopyFile( cFile , cFileTMP ) )
			fErase( cFile )
			cFile := ""                                                       
			BREAK
		EndIF		
		fErase( cFile )		
		cFile := cFileTMP		
		IF .NOT.( File( cFile ) )
			cFile := ""
			BREAK
		End If	 
		WinExec("explorer.exe "+cFile)		
	END SEQUENCE	
Return  
 