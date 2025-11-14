#Include "Protheus.ch"
#Include "Topconn.ch"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ ALUFIN53 ³ Autor ³ Alex Borges          ³ Data ³03/06/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³Bloqueio Automático de fornecedor. PROJ A001/16 - CH 348446 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA    ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Bruno Silva   ³ 20160819 ³ Foi colocado na validação a data, a data de³±±  
±±³                            analise do financeiro                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ALUFIN53()

Private lAuto   := IIF(Select("SM0") > 0, .F., .T.)

IF lAuto
	CONOUT("INICIO EXECUCAO ALUFIN53 - "+ Dtoc(MsDate())+" "+Time()) 

	RpcSetType(03)
	RpcSetEnv("01","01") 

	Processa( { || 	fProcessa() } , "Bloqueio automático de Fornecedor...") 

   	RpcClearEnv() // Fecha Ambiente

Else
	Processa( { || 	fProcessa() } , "Bloqueio automático de Fornecedor...")
EndIf

	
If lAuto
	CONOUT("FIM EXECUCAO ALUFIN53 - "+ Dtoc(MsDate())+" "+Time())   
EndIf


Return


Static Function fProcessa

Local cNumMeses      := GETMV("CE_MESINAT")

_cQuery := "SELECT 'N' TIPO,FORNECE,DATA "+CRLF
_cQuery += "   FROM ( "+CRLF
_cQuery += "         SELECT (CASE WHEN FORNECE IS NULL THEN A2_COD ELSE FORNECE END) FORNECE, MAX((CASE WHEN DATA IS NOT NULL THEN DATA WHEN A2_A_DTINC = ' ' THEN A2_A_DTC ELSE A2_A_DTINC END)) DATA ,A2_A_DTAN ANALISE "+CRLF
_cQuery += "           FROM ( "+CRLF
_cQuery += "                   SELECT E2_FORNECE FORNECE,MAX(E2_EMISSAO) DATA  "+CRLF
_cQuery += "                     FROM "+ RetSqlName("SE2")
_cQuery += "                    WHERE D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "                   GROUP BY E2_FORNECE "+CRLF
_cQuery += "                   UNION "+CRLF
_cQuery += "                   SELECT E2_FORNECE FORNECE,MAX(E2_EMISSAO) DATA "+CRLF 
_cQuery += "                     FROM ALUMINIO.SE2030 "+CRLF 
_cQuery += "                    WHERE D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "                   GROUP BY E2_FORNECE "+CRLF
_cQuery += "                   UNION "+CRLF 
_cQuery += "                   SELECT F1_FORNECE FORNECE,MAX(F1_EMISSAO) DATA  "+CRLF 
_cQuery += "                     FROM "+ RetSqlName("SF1")
_cQuery += "                    WHERE D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "                   GROUP BY F1_FORNECE "+CRLF
_cQuery += "                   UNION "+CRLF
_cQuery += "                   SELECT F1_FORNECE FORNECE,MAX(F1_EMISSAO) DATA "+CRLF  
_cQuery += "                     FROM ALUMINIO.SF1030 "+CRLF 
_cQuery += "                    WHERE D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "                   GROUP BY F1_FORNECE "+CRLF
_cQuery += "                   UNION "+CRLF
_cQuery += "                   SELECT C7_FORNECE FORNECE,MAX(C7_EMISSAO) DATA "+CRLF  
_cQuery += "                     FROM "+ RetSqlName("SC7")
_cQuery += "                    WHERE D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "                   GROUP BY C7_FORNECE "+CRLF
_cQuery += "                   UNION "+CRLF
_cQuery += "                   SELECT C7_FORNECE FORNECE,MAX(C7_EMISSAO) DATA "+CRLF  
_cQuery += "                     FROM ALUMINIO.SC7030 "+CRLF 
_cQuery += "                    WHERE D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "                   GROUP BY C7_FORNECE) TAB "+CRLF
_cQuery += "                RIGHT JOIN "+ RetSqlName("SA2")+" ON A2_COD = FORNECE "+CRLF
_cQuery += "         WHERE A2_FILIAL = ' ' "+CRLF 
_cQuery += "           AND A2_MSBLQL <> '1' "+CRLF 
_cQuery += "           AND D_E_L_E_T_ <> '*' "+CRLF
_cQuery += "         GROUP BY (CASE WHEN FORNECE IS NULL THEN A2_COD ELSE FORNECE END),A2_A_DTAN) "+CRLF
_cQuery += "  WHERE DATA <= TO_CHAR(add_months(sysdate,-"+cNumMeses+"),'YYYYMMDD') AND  ANALISE <= TO_CHAR(add_months(sysdate,-"+cNumMeses+"),'YYYYMMDD') "+CRLF
_cQuery += " UNION "+CRLF
// Fornecedores de risco acima de 30 dias vencidos da data de análise
_cQuery += " SELECT 'R' TIPO, A2_COD FORNECE, A2_A_DTAN DATA "+CRLF
_cQuery += "   FROM "+ RetSqlName("SA2")+CRLF 
_cQuery += "  WHERE A2_FILIAL = ' ' "+CRLF 
_cQuery += "    AND A2_A_RISCO = 'S' "+CRLF
_cQuery += "    AND A2_A_DTAN < TO_CHAR(add_months(sysdate,-13),'YYYYMMDD') "+CRLF
_cQuery += "    AND A2_MSBLQL <> '1' "+CRLF 
_cQuery += "    AND D_E_L_E_T_ <> '*' "+CRLF  
_cQuery += "  ORDER BY FORNECE "+CRLF

cAliasX  := GetNextAlias()

IF SELECT(cAliasX) > 0 
	(cAliasX)->( dbclosearea() )
Endif 

TcQuery _cQuery New Alias (cAliasX)

// Para cada fornecedor bloqueia
Do While !(cAliasX)->(Eof())
	
	dbSelectArea("SA2")
	IF dbSeek(xFilial("SA2")+(cAliasX)->FORNECE)
		
		If (cAliasX)->TIPO = 'R'
			cMsg := "INATIVACAO POR RISCO - ULTIMA ANALISE "+dtoc(stod((cAliasX)->DATA))
		Else
			cMsg := "INATIVACAO AUTOMATICA - "
			
			If !Empty((cAliasX)->DATA)
				cMsg += "ULTIMA MOVIMENTACAO "+dtoc(stod((cAliasX)->DATA))
			Else
				cMsg += "SEM REGISTRO DE MOVIMENTACAO."		
			EndIf
		EndIf
		
		If RecLock("SA2",.F.)
			SA2->A2_A_MDESB := cMsg
			SA2->A2_MSBLQL  := "1"
			SA2->A2_A_DTC   := Date()
			SA2->(MsUnlock())
		Endif
	EndIf
	(cAliasX)->(dbSkip())
	
EndDo

Return