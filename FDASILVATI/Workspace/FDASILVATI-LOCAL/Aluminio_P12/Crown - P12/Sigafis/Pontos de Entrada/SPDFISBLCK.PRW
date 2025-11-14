#INCLUDE "PROTHEUS.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SPDFISBLCK ³ Autor ³ Alex Borges        ³ Data ³  08/12/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ P.E. do SPEDFISCAL para a geração do bloco K.              ³±±
±±³			 ³ Projeto A028/16 - Chamado 355527                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                               ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPDFISBLCK() 

Local aRet := {} 
Local dDataIni := PARAMIXB[1] 
Local dDataFin := PARAMIXB[2] 

Local cAlias0210 := '' 
Local cAliasK200 := '' 
Local cAliasK220 := '' 
Local cAliasK230 := '' 
Local cAliasK235 := '' 
Local cAliasK250 := '' 
Local cAliasK255 := '' 
Local cAliasK210 := '' 
Local cAliasK215 := ''
Local cAliasK260 := '' 
Local cAliasK265 := ''
Local cAliasK270 := ''
Local cAliasK275 := '' 
Local cAliasK280 := '' 

Local l0210    := GetMv("CE_BL0210")
Local lK200    := GetMv("CE_BLK200") 
Local lK210    := GetMv("CE_BLK210")
Local lK215    := GetMv("CE_BLK215")
Local lK220    := GetMv("CE_BLK220") 
Local lK230    := GetMv("CE_BLK230") 
Local lK235    := GetMv("CE_BLK235") 
Local lK250    := GetMv("CE_BLK250") 
Local lK255    := GetMv("CE_BLK255") 

//----------------------------------------------------------------- 
//Cria alias e tabelas temporárias do bloco K 
//----------------------------------------------------------------- 
u_TmpBlcK(@cAlias0210,@cAliasK200,@cAliasK220,@cAliasK230,@cAliasK235,@cAliasK250,@cAliasK255,@cAliasK210, @cAliasK215, @cAliasK260, @cAliasK265, @cAliasK270,@cAliasK275,@cAliasK280 ) 

// Processa Bloco 0200
If lK200
	_cQuery  := "SELECT SB9.B9_FILIAL, SB9.B9_COD, SB9.B9_LOCAL, SB9.B9_DATA, SB9.B9_QINI, " 
	_cQuery  += " (SELECT DISTINCT 'SA1'||A1_COD||A1_LOJA CLIENTE " 
        _cQuery  += " FROM "+ RetSqlName("SA1")+" A1, "
        _cQuery  += "      "+ RetSqlName("SB6")+" B6 "
        _cQuery  += " WHERE B6_FILIAL = '"+xFilial("SB6")+"' "
        _cQuery  += " AND A1_COD = B6_CLIFOR "
        _cQuery  += " AND A1_LOJA = B6_LOJA "
        _cQuery  += " AND B6_TIPO = 'E' "
        _cQuery  += " AND B6_PRODUTO = SB9.B9_COD "
        _cQuery  += " AND A1_FILIAL = ' ' " 
        _cQuery  += " AND A1_DEPFECH = SB9.B9_LOCAL "
        _cQuery  += " AND A1_MSBLQL <> '1' " 
        _cQuery  += " AND A1_DEPFECH <> '01' "
        _cQuery  += " AND A1.D_E_L_E_T_ <> '*' "
        _cQuery  += " AND B6.D_E_L_E_T_ <> '*' ) TERC " 
	_cQuery  += "  FROM "+ RetSqlName("SB9")+" SB9 JOIN "+ RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND " 
	_cQuery  += "       SB1.B1_COD = SB9.B9_COD AND SB1.D_E_L_E_T_ = ' ' "
	_cQuery  += " WHERE SB9.B9_FILIAL = '"+xFilial("SB1")+"' " 
	_cQuery  += "   AND SB9.B9_DATA = '"+DTOS(Lastday(dDataFin),0)+"' " 
	_cQuery  += "   AND SB9.B9_QINI > 0  "
	_cQuery  += "   AND SB9.D_E_L_E_T_ = ' ' " 
	_cQuery  += "   AND SB1.D_E_L_E_T_ = ' ' "   
    _cQuery  += "   AND SB1.B1_A_TPBLK IN ('00','01','02','03','04','05','06','10') " 
	_cQuery  += " ORDER BY SB9.B9_FILIAL,SB9.B9_COD, SB9.B9_LOCAL "
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK200", .F., .F. )
		
	DbSelectArea("TRBK200")
	While TRBK200->(!Eof())
		cProd := TRBK200->B9_COD 
		cTerc := TRBK200->TERC 
		
		If TRBK200->B9_LOCAL = '51'
			 cTerc := "SA200006901" 
		EndIf 
		
		dbSelectArea((cAliasK200))
		If !dbSeek(TRBK200->B9_FILIAL+TRBK200->B9_DATA+TRBK200->B9_COD )
			If (cAliasK200)->(RecLock(cAliasK200,.T.))
				(cAliasK200)->FILIAL    := TRBK200->B9_FILIAL
				(cAliasK200)->REG       := 'K200' 
				(cAliasK200)->DT_EST    := StoD(TRBK200->B9_DATA) 
				(cAliasK200)->COD_ITEM  := TRBK200->B9_COD 
				(cAliasK200)->QTD       := TRBK200->B9_QINI 
				If !Empty(cTerc)
					(cAliasK200)->IND_EST  := '1' 
					(cAliasK200)->COD_PART := cTerc  
				Else				
					(cAliasK200)->IND_EST   := '0' 
				EndIf
				(cAliasK200)->(MsUnLock())
			EndIf
		Else
			If !Empty(cTerc)
				If (cAliasK200)->(RecLock(cAliasK200,.T.))
					(cAliasK200)->FILIAL    := TRBK200->B9_FILIAL
					(cAliasK200)->REG       := 'K200' 
					(cAliasK200)->DT_EST    := StoD(TRBK200->B9_DATA) 
					(cAliasK200)->COD_ITEM  := TRBK200->B9_COD 
					(cAliasK200)->QTD       := TRBK200->B9_QINI 
					(cAliasK200)->IND_EST  := '1' 
					(cAliasK200)->COD_PART := cTerc  
					(cAliasK200)->(MsUnLock())
				EndIf
			Else
				If !Empty((cAliasK200)->COD_PART)
					If (cAliasK200)->(RecLock(cAliasK200,.T.))
						(cAliasK200)->FILIAL    := TRBK200->B9_FILIAL
						(cAliasK200)->REG       := 'K200' 
						(cAliasK200)->DT_EST    := StoD(TRBK200->B9_DATA) 
						(cAliasK200)->COD_ITEM  := TRBK200->B9_COD 
						(cAliasK200)->QTD       := TRBK200->B9_QINI 
						(cAliasK200)->IND_EST   := '0' 
						(cAliasK200)->(MsUnLock())
					EndIf
				Else
					If (cAliasK200)->(RecLock(cAliasK200,.F.))
						(cAliasK200)->QTD       += TRBK200->B9_QINI
				   		(cAliasK200)->(MsUnLock())
			   		EndIf	
			   EndIf
			EndIf
		EndIf	
		TRBK200->(dbSkip())
	EndDo
	TRBK200->(dbclosearea()) 
EndIf	

//Processa o Bloco K210
If lK210
	
	cReqMv   := GETMV("CE_MVREQTP")
	
	_cQuery  := "SELECT D3_FILIAL, D3_OP,D3_COD,D3_UM,D3_QUANT, D3_EMISSAO"
	_cQuery  += "  FROM "+ RetSqlName("SD3")+" 
	_cQuery  += " WHERE D3_FILIAL = '"+xFilial("SD3")+"' " 
	_cQuery  += "   AND D3_EMISSAO >= '"+dToS(dDataIni)+"' " 
	_cQuery  += "   AND D3_EMISSAO <= '"+dToS(dDataFin)+"' "
	_cQuery  += "   AND D3_TM IN ('"+cReqMv+"') "
	_cQuery  += "   AND D_E_L_E_T_ <> '*' " 
	_cQuery  += " ORDER BY D3_FILIAL, D3_EMISSAO "
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK210", .F., .F. )
		
	DbSelectArea("TRBK210")
	While TRBK210->(!Eof())
		If (cAliasK210)->(RecLock(cAliasK210,.T.))
			(cAliasK210)->FILIAL       := TRBK210->D3_FILIAL
			(cAliasK210)->REG          := 'K210' 
			(cAliasK210)->COD_ITEM_ORI := TRBK210->D3_COD 
			(cAliasK210)->QTD_ORI      := TRBK210->D3_QUANT
			(cAliasK210)->(MsUnLock())
		EndIf 
		
		
		//Processa o Bloco K215
		If lK215

			_cQuery1  := "SELECT D3_FILIAL, D3_COD, D3_QUANT " 
		    _cQuery1  += "  FROM "+ RetSqlName("SD3")+" " 
		    _cQuery1  += " WHERE D3_FILIAL = '"+xFilial("SD3")+"' 
		    _cQuery1  += "   AND D3_EMISSAO >= '"+dToS(dDataIni)+"' " 
		    _cQuery1  += "   AND D3_EMISSAO <= '"+dToS(dDataFin)+"' "
		    _cQuery1  += "   AND D3_OP = '"+TRBK210->D3_OP+"' "
		    _cQuery1  += "   AND D3_TM = '001' "
		    _cQuery1  += "   AND D_E_L_E_T_ <> '*' " 
				    
			_cQuery1  := ChangeQuery(_cQuery1)
				
			DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery1), "TRBK215", .F., .F. )
				
			DbSelectArea("TRBK215")
			While TRBK215->(!Eof())  
				If (cAliasK215)->(RecLock(cAliasK215,.T.))
					(cAliasK215)->FILIAL       := TRBK215->D3_FILIAL
					(cAliasK215)->REG          := 'K215' 
					(cAliasK215)->COD_ITEM_DES := TRBK215->D3_COD 
					(cAliasK215)->QTD_DES      := TRBK215->D3_QUANT
					(cAliasK215)->(MsUnLock())
				EndIf 
				TRBK215->(dbSkip())
			EndDo
			TRBK215->(dbclosearea())	
		EndIf
			
		TRBK210->(dbSkip())
	EndDo
	TRBK210->(dbclosearea())
EndIf            




//Processa o Bloco K220
If lK215

	_cQuery  := "SELECT SUM(SD3ORI.D3_QUANT) AS QUANT, " 
	_cQuery  += "       SD3ORI.D3_FILIAL, " 
	_cQuery  += "       SD3ORI.D3_EMISSAO, "
	_cQuery  += "       SD3ORI.D3_COD AS CODORI, " 
	_cQuery  += "       SD3DES.D3_COD AS CODDES " 
	_cQuery  += "  FROM "+RetSqlName("SD3")+" SD3ORI " 
	_cQuery  += "   JOIN "+RetSqlName("SD3")+" SD3DES ON SD3ORI.D3_NUMSEQ = SD3DES.D3_NUMSEQ AND SD3ORI.D3_FILIAL = SD3DES.D3_FILIAL AND SD3DES.D3_CF = 'DE4' "
	_cQuery  += "   JOIN "+RetSqlName("SB1")+" SB1ORI ON SB1ORI.B1_COD = SD3ORI.D3_COD AND SB1ORI.B1_FILIAL IN('"+xFilial("SB1")+"')  AND SB1ORI.D_E_L_E_T_ = ' ' " 
	_cQuery  += "   JOIN "+RetSqlName("SB1")+" SB1DES ON SB1DES.B1_COD = SD3DES.D3_COD AND SB1DES.B1_FILIAL IN('"+xFilial("SB1")+"')  AND SB1DES.D_E_L_E_T_ = ' ' " 
	_cQuery  += "  WHERE SD3ORI.D3_FILIAL IN('"+xFilial("SD3")+"') " 
	_cQuery  += "    AND SD3ORI.D3_COD <> SD3DES.D3_COD "  
	_cQuery  += "    AND SD3ORI.D3_CF = 'RE4' " 
	_cQuery  += "    AND SD3ORI.D3_EMISSAO >= '"+dToS(dDataIni)+"' " 
	_cQuery  += "    AND SD3ORI.D3_EMISSAO <= '"+dToS(dDataFin)+"' " 
	_cQuery  += "    AND SD3ORI.D3_ESTORNO = ' ' " 
	_cQuery  += "    AND SD3ORI.D_E_L_E_T_ = ' ' "
	_cQuery  += "GROUP BY SD3ORI.D3_EMISSAO, SD3ORI.D3_COD, SD3DES.D3_COD, SD3ORI.D3_FILIAL " 
	_cQuery  += " ORDER BY  3,4,5 "
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK220", .F., .F. )
		
	DbSelectArea("TRBK220")
	While TRBK220->(!Eof())
		If (cAliasK220)->(RecLock(cAliasK220,.T.))
			(cAliasK220)->FILIAL       := TRBK220->D3_FILIAL
			(cAliasK220)->REG          := 'K220' 
			(cAliasK220)->DT_MOV       := StoD(TRBK220->D3_EMISSAO)
			(cAliasK220)->COD_ITEM_O   := TRBK220->CODORI 
			(cAliasK220)->COD_ITEM_D   := TRBK220->CODDES
			(cAliasK220)->QTD          := TRBK220->QUANT
			(cAliasK220)->(MsUnLock())   		
		EndIf
		TRBK220->(dbSkip())
	EndDo
	TRBK220->(dbclosearea())
EndIf	


//Processa o Bloco K230
If lK230

	_cQuery  := " SELECT SD3.D3_FILIAL, SD3.D3_COD,SD3.D3_OP, SD3.D3_QUANT,SC2.C2_DATPRI, SC2.C2_DATPRF "
	_cQuery  += "  FROM "+RetSqlName("SD3")+" SD3 " 
	_cQuery  += "  JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = SD3.D3_FILIAL AND SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' "
	_cQuery  += "  JOIN "+RetSqlName("SC2")+" SC2 ON SD3.D3_OP = SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN AND SC2.C2_FILIAL = SD3.D3_FILIAL AND SC2.D_E_L_E_T_ = ' ' "
	_cQuery  += " WHERE SD3.D3_FILIAL = '"+xFilial("SD3")+"' " 
	_cQuery  += "   AND SD3.D_E_L_E_T_ = ' ' " 
	_cQuery  += "   AND SD3.D3_ESTORNO = ' ' " 
	_cQuery  += "   AND SD3.D3_OP <> ' ' " 
	_cQuery  += "   AND SD3.D3_CF IN ('PR0','PR1') " 
	_cQuery  += "   AND SUBSTR(SD3.D3_COD,1,3) <> 'MOD' " 
	_cQuery  += "   AND SD3.D3_EMISSAO >= '"+dToS(dDataIni)+"' " 
	_cQuery  += "   AND SD3.D3_EMISSAO <= '"+dToS(dDataFin)+"' " 
	_cQuery  += "   AND SD3.D3_LOCAL = '01' "
	_cQuery  += "   AND SD3.D3_TM IN ('001') "
	_cQuery  += "   AND SB1.B1_TIPO IN ('PA') " 
	_cQuery  += "   AND SD3.D_E_L_E_T_ = ' ' "
	_cQuery  += " ORDER BY SD3.D3_FILIAL, SD3.D3_OP "
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK230", .F., .F. )
		
	DbSelectArea("TRBK230")
	While TRBK230->(!Eof())
		If (cAliasK230)->(RecLock(cAliasK230,.T.))
			(cAliasK230)->FILIAL      := TRBK230->D3_FILIAL 
			(cAliasK230)->REG         := 'K230' 
			(cAliasK230)->DT_INI_OP   := StoD(TRBK230->C2_DATPRI)
			(cAliasK230)->DT_FIN_OP   := StoD(TRBK230->C2_DATPRF)
			(cAliasK230)->COD_DOC_OP  := TRBK230->D3_OP
			(cAliasK230)->COD_ITEM    := TRBK230->D3_COD
			(cAliasK230)->QTD_ENC     := TRBK230->D3_QUANT
			(cAliasK230)->(MsUnLock())   		
		EndIf
		TRBK230->(dbSkip())
	EndDo
	TRBK230->(dbclosearea())
EndIf	


//Processa o Bloco K235
If lK235

	_cQuery  := " SELECT SUM(CASE WHEN SD3.D3_CF LIKE ('DE%') THEN (SD3.D3_QUANT*-1) WHEN SD3.D3_CF LIKE ('RE%') THEN (SD3.D3_QUANT) ELSE 0 END) AS QUANT, "
	_cQuery  += "        SD3.D3_COD, SD3.D3_OP, SD3.D3_EMISSAO, SD3.D3_FILIAL, SD3.D3_DOC "
	_cQuery  += "   FROM "+RetSqlName("SD3")+" SD3 JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = SD3.D3_FILIAL AND SB1.B1_COD = SD3.D3_COD AND SB1.D_E_L_E_T_ = ' ' " 
	_cQuery  += "  WHERE SD3.D3_FILIAL = '"+xFilial("SD3")+"' "  
	_cQuery  += "    AND SD3.D_E_L_E_T_ = ' ' "
	_cQuery  += "    AND SD3.D3_ESTORNO = ' ' " 
	_cQuery  += "    AND SD3.D3_OP <> ' ' "
	_cQuery  += "    AND (SD3.D3_CF LIKE ('RE%') OR SD3.D3_CF LIKE ('DE%')) " 
	_cQuery  += "    AND SUBSTR(SB1.B1_COD,1,3) <> 'MOD' " 
	_cQuery  += "    AND D3_EMISSAO >= '"+dToS(dDataIni)+"' " 
	_cQuery  += "    AND D3_EMISSAO <= '"+dToS(dDataFin)+"' "
	_cQuery  += "    AND SB1.B1_TIPO NOT IN ( 'PA','SC') "
	_cQuery  += "    AND SD3.D_E_L_E_T_ = ' ' " 
	_cQuery  += "GROUP BY SD3.D3_EMISSAO, SD3.D3_OP, SD3.D3_COD, SD3.D3_FILIAL ,D3_DOC "
	_cQuery  += " ORDER BY SD3.D3_FILIAL, SD3.D3_OP, SD3.D3_COD "
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK235", .F., .F. )
		
	DbSelectArea("TRBK235")
	While TRBK235->(!Eof())
		If (cAliasK235)->(RecLock(cAliasK235,.T.))
			(cAliasK235)->FILIAL     := TRBK235->D3_FILIAL  
			(cAliasK235)->REG        := 'K235' 
			(cAliasK235)->DT_SAIDA   := StoD(TRBK235->D3_EMISSAO) 
			(cAliasK235)->COD_ITEM   := TRBK235->D3_COD
			(cAliasK235)->QTD        := TRBK235->QUANT 
			(cAliasK235)->COD_INS_SU := '' 
			(cAliasK235)->COD_DOC_OP := TRBK235->D3_OP 
			(cAliasK235)->(MsUnLock())   		
		EndIf
		TRBK235->(dbSkip())
	EndDo
	TRBK235->(dbclosearea())
EndIf

//Processa o Bloco K250
If lK250

	cIndustr	:= SuperGetMv("MV_CFOPIND",.F.,"'1124','2124'")
	
	_cQuery  := " SELECT SUM(SD1.D1_QUANT) AS QUANT, SD1.D1_FILIAL, SD1.D1_DTDIGIT, SD1.D1_COD, "
	_cQuery  += "        SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA ,SD1.D1_EMISSAO " 
	_cQuery  += " FROM "+RetSqlName("SD1")+" SD1 JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = SD1.D1_FILIAL AND SB1.B1_COD = SD1.D1_COD AND SB1.D_E_L_E_T_ = ' ' "
	_cQuery  += "      JOIN "+RetSqlName("SF4")+" SF4 ON SF4.F4_FILIAL = SD1.D1_FILIAL AND SF4.F4_CODIGO = SD1.D1_TES AND SF4.D_E_L_E_T_ = ' ' " 
	_cQuery  += " WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"' " 
	_cQuery  += "   AND SD1.D1_DTDIGIT >= '"+dToS(dDataIni)+"' " 
	_cQuery  += "   AND SD1.D1_DTDIGIT <= '"+dToS(dDataFin)+"' " 
	_cQuery  += "   AND SD1.D1_CF IN ("+cIndustr+") " 
	_cQuery  += "   AND SD1.D1_ORIGLAN <> 'LF' " 
	_cQuery  += "   AND SD1.D1_TIPO <> 'I' " 
	_cQuery  += "   AND SF4.F4_ESTOQUE = 'S' " 
	_cQuery  += "   AND SD1.D_E_L_E_T_ = ' ' " 
	_cQuery  += "GROUP BY SD1.D1_DTDIGIT, SD1.D1_COD, SD1.D1_DOC,SD1.D1_SERIE,SD1.D1_FORNECE,SD1.D1_LOJA , SD1.D1_FILIAL, SD1.D1_EMISSAO "  
	_cQuery  += " ORDER BY 3,4 " 
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK250", .F., .F. )
		
	DbSelectArea("TRBK250")
	While TRBK250->(!Eof())
		If (cAliasK250)->(RecLock(cAliasK250,.T.))
			(cAliasK250)->FILIAL    := TRBK250->D1_FILIAL  
			(cAliasK250)->REG       := 'K250' 
			(cAliasK250)->CHAVE     := TRBK250->D1_DOC+TRBK250->D1_SERIE+TRBK250->D1_FORNECE+TRBK250->D1_LOJA
			(cAliasK250)->DT_PROD   := StoD(TRBK250->D1_EMISSAO)
			(cAliasK250)->COD_ITEM  := TRBK250->D1_COD 
			(cAliasK250)->QTD       := TRBK250->QUANT 
			(cAliasK250)->(MsUnLock()) 
		EndIf
		TRBK250->(dbSkip())
	EndDo
	TRBK250->(dbclosearea())
EndIf	

//Processa o Bloco K255
If lK255

	cConsumo	:= SuperGetMv("MV_CFOPCON",.F.,"'1902','2902'")
	
	_cQuery  := "SELECT SUM(SD1.D1_QUANT) AS QUANT, SD1.D1_FILIAL, SD1.D1_DTDIGIT, SD1.D1_COD, " 
	_cQuery  += "       SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA " 
	_cQuery  += "  FROM ALUMINIO.SD1010 SD1 " 
	_cQuery  += "       JOIN ALUMINIO.SB1010 SB1 ON SB1.B1_FILIAL = SD1.D1_FILIAL AND SB1.B1_COD = SD1.D1_COD AND SB1.D_E_L_E_T_ = ' ' "
	_cQuery  += "       JOIN ALUMINIO.SF4010 SF4 ON SF4.F4_FILIAL = SD1.D1_FILIAL AND SF4.F4_CODIGO = SD1.D1_TES AND SF4.D_E_L_E_T_ = ' ' " 
	_cQuery  += " WHERE SD1.D1_FILIAL = '"+xFilial("SD3")+"' " 
	_cQuery  += "   AND SD1.D1_DTDIGIT >= '"+dToS(dDataIni)+"' "
	_cQuery  += "   AND SD1.D1_DTDIGIT <= '"+dToS(dDataFin)+"' " 
	_cQuery  += "   AND SD1.D1_CF IN ("+cConsumo+") " 
	_cQuery  += "   AND SD1.D1_ORIGLAN <> 'LF' " 
	_cQuery  += "   AND SD1.D1_TIPO <> 'I' " 
	_cQuery  += "   AND SD1.D_E_L_E_T_ = ' ' " 
	_cQuery  += "GROUP BY SD1.D1_DTDIGIT, SD1.D1_COD, SD1.D1_DOC,SD1.D1_SERIE,SD1.D1_FORNECE,SD1.D1_LOJA , SD1.D1_FILIAL "
	_cQuery  += "ORDER BY 3,4 "
	
	_cQuery  := ChangeQuery(_cQuery)
		
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBK255", .F., .F. )
		
	DbSelectArea("TRBK255")
	While TRBK255->(!Eof())
		If (cAliasK255)->(RecLock(cAliasK255,.T.))
			(cAliasK255)->FILIAL      := TRBK255->D1_FILIAL  
			(cAliasK255)->REG         := 'K255' 
			(cAliasK255)->CHAVE       := TRBK250->D1_DOC+TRBK250->D1_SERIE+TRBK250->D1_FORNECE+TRBK250->D1_LOJA 
			(cAliasK255)->DT_PROD     := StoD(TRBK255->D1_EMISSAO)
			(cAliasK255)->COD_ITEM    := TRBK255->D1_COD 
			(cAliasK255)->QTD         := TRBK255->QUANT 
			(cAliasK255)->COD_INS_SU  := ''		
			(cAliasK255)->(MsUnLock()) 
		EndIf
		TRBK255->(dbSkip())
	EndDo
	TRBK255->(dbclosearea())
EndIf	

//Adiciona alias das tabelas temporárias criadas 
aAdd(aRet,cAlias0210) 
aAdd(aRet,cAliasK200) 
aAdd(aRet,cAliasK220) 
aAdd(aRet,cAliasK230) 
aAdd(aRet,cAliasK235) 
aAdd(aRet,cAliasK250) 
aAdd(aRet,cAliasK255) 
aAdd(aRet,cAliasK210)
aAdd(aRet,cAliasK215)
aAdd(aRet,cAliasK260)
aAdd(aRet,cAliasK265)
aAdd(aRet,cAliasK270)
aAdd(aRet,cAliasK275)
aAdd(aRet,cAliasK280) 

Return aRet 

//------------------------------------------------------------------- 
/*/{Protheus.doc} TmpBlcK 
Função para criação das tabelas temporárias para geração do bloco K 
/*/ 
//------------------------------------------------------------------- 
User Function TmpBlcK(cAlias0210,cAliasK200,cAliasK220,cAliasK230,cAliasK235,cAliasK250,cAliasK255,cAliasK210, cAliasK215, cAliasK260, cAliasK265, cAliasK270,cAliasK275,cAliasK280 ) 

Local aCampos    := {} 
Local nTamFil    := TamSX3("D1_FILIAL")[1] 
Local nTamDt     := TamSX3("D1_DTDIGIT")[1] 
Local aTamQtd    := TamSX3("B2_QATU") 
Local nTamOP     := TamSX3("D3_OP")[1] 
Local nTamCod    := TamSX3("B1_COD")[1] 
Local nTamChave  := TamSX3("D1_COD")[1] + TamSX3("D1_SERIE")[1] + TamSX3("D1_FORNECE")[1] + TamSX3("D1_LOJA")[1]
Local nTamPar    := 3+TamSX3("A1_COD")[1] +TamSX3("A1_LOJA")[1] 
Local nTamReg    := 4 
Local cArq0210   := '' 
Local cArqK200   := '' 
Local cArqK220   := '' 
Local cArqK230   := '' 
Local cArqK235   := '' 
Local cArqK250   := '' 
Local cArqK255   := '' 
Local cArqK210   := '' 
Local cArqK215   := ''
Local cArqK260   := '' 
Local cArqK265   := ''
Local cArqK270   := ''
Local cArqK275   := '' 
Local cArqK280   :=''  

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO 0210 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     ,"C", nTamFil   ,0           }) 
AADD(aCampos,{"REG"        ,"C", nTamReg   ,0           }) //Campo 01 do registro 0210
AADD(aCampos,{"COD_ITEM"   ,"C", nTamCod   ,0           }) //***Código do produto que fará o relacionamento com registro pai 0200
AADD(aCampos,{"COD_I_COMP" ,"C", nTamCod   ,0           }) //Campo 02 do registro 0210 
AADD(aCampos,{"QTD_COMP"   ,"N", aTamQtd[1],aTamQtd[2]  }) //Campo 03 do registro 0210
AADD(aCampos,{"PERDA"      ,"N", 5         ,2           }) //Campo 04 do registro 0210 

cAlias0210 := '0210' 
cArq0210 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArq0210, cAlias0210, .T. ) 
DbSelectArea(cAlias0210) 
IndRegua(cAlias0210,cArq0210,"FILIAL+COD_ITEM+COD_I_COMP") 
DbSetOrder(1) 

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K200 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     , "C" , nTamFil     , 0          }) 
AADD(aCampos,{"REG"        , "C" , nTamReg     , 0          }) //Campo 01 do registro K200 
AADD(aCampos,{"DT_EST"     , "D" , nTamDt      , 0          }) //Campo 02 do registro K200 
AADD(aCampos,{"COD_ITEM"   , "C" , nTamCod     , 0          }) //Campo 03 do registro K200 
AADD(aCampos,{"QTD"        , "N" , aTamQtd[1]  , aTamQtd[2] }) //Campo 04 do registro K200 
AADD(aCampos,{"IND_EST"    , "C" , 1           , 0          }) //Campo 05 do registro K200 
AADD(aCampos,{"COD_PART"   , "C" , nTamPar     , 0          }) //Campo 06 do registro K200 

cAliasK200 := 'K200' 
cArqK200 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver,cArqK200, cAliasK200, .F., .F. ) 
IndRegua(cAliasK200,cArqK200,"FILIAL+DTOS(DT_EST)+COD_ITEM") 
DbSelectArea(cAliasK200) 
DbSetOrder(1) 

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K220 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     ,"C" , nTamFil     , 0          }) 
AADD(aCampos,{"REG"        ,"C" , nTamReg     , 0          }) //Campo 01 do registro K220 
AADD(aCampos,{"DT_MOV"     ,"D" , nTamDt      , 0          }) //Campo 02 do registro K220 
AADD(aCampos,{"COD_ITEM_O" ,"C" , nTamCod     , 0          }) //Campo 03 do registro K220 
AADD(aCampos,{"COD_ITEM_D" ,"C" , nTamCod     , 0          }) //Campo 04 do registro K220 
AADD(aCampos,{"QTD"        ,"N" , aTamQtd[1]  , aTamQtd[2] }) //Campo 05 do registro K220 

cAliasK220 := 'K220' 
cArqK220 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver,cArqK220, cAliasK220, .F., .F. ) 
IndRegua(cAliasK220,cArqK220,"FILIAL") 
DbSelectArea(cAliasK220) 
DbSetOrder(1) 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K230 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     , "C" , nTamFil    ,0           }) 
AADD(aCampos,{"REG"        , "C" , nTamReg    ,0           }) //Campo 01 do registro K230 
AADD(aCampos,{"DT_INI_OP"  , "D" , nTamDt     ,0           }) //Campo 02 do registro K230 
AADD(aCampos,{"DT_FIN_OP"  , "C" , nTamDt     ,0           }) //Campo 03 do registro K230 
AADD(aCampos,{"COD_DOC_OP" , "C" , nTamOP     ,0           }) //***Campo 04 do registro K230. Campo utilizado para fazer relacionamento com registro filho K230 
AADD(aCampos,{"COD_ITEM"   , "C" , nTamCod    ,0           }) //Campo 05 do registro K230 
AADD(aCampos,{"QTD_ENC"    , "N" , aTamQtd[1] ,aTamQtd[2]  }) //Campo 06 do registro K230 

cAliasK230 := 'K230' 
cArqK230 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver,cArqK230, cAliasK230, .F., .F. ) 
IndRegua(cAliasK230,cArqK230,"FILIAL+COD_DOC_OP") 
DbSelectArea(cAliasK230) 
DbSetOrder(1) 

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K235 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     , "C" , nTamFil    ,0          }) 
AADD(aCampos,{"REG"        , "C" , nTamReg    ,0          }) //Campo 01 do registro K235 
AADD(aCampos,{"DT_SAIDA"   , "D" , nTamDt     ,0          }) //Campo 02 do registro K235 
AADD(aCampos,{"COD_ITEM"   , "C" , nTamCod    ,0          }) //Campo 03 do registro K235 
AADD(aCampos,{"QTD"        , "N" , aTamQtd[1] ,aTamQtd[2] }) //Campo 04 do registro K235 
AADD(aCampos,{"COD_INS_SU" , "C" , nTamCod    ,0          }) //Campo 05 do registro K235 
AADD(aCampos,{"COD_DOC_OP" , "C" , nTamOP     ,0          }) //***Campo de ligação com registro K230, o relacionamento de K230 e K235 será feito por este campo 

cAliasK235 := 'K235' 
cArqK235 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK235, cAliasK235, .F., .F. ) 
IndRegua(cAliasK235,cArqK235,"FILIAL+COD_DOC_OP") 
DbSelectArea(cAliasK235) 
DbSetOrder(1) 

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K250 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"    , "C" , nTamFil    , 0           }) 
AADD(aCampos,{"REG"       , "C" , nTamReg    , 0           }) //Campo 01 do registro K250 
AADD(aCampos,{"CHAVE"     , "C" , nTamChave  , 0           }) //***Campo de ligação com registros filho K255 
AADD(aCampos,{"DT_PROD"   , "D" , nTamDt     , 0           }) //Campo 02 do registro K250 
AADD(aCampos,{"COD_ITEM"  , "C" , nTamCod    , 0           }) //Campo 03 do registro K250 
AADD(aCampos,{"QTD"       , "N" , aTamQtd[1] , aTamQtd[2]  }) //Campo 04 do registro K250 

cAliasK250 := 'K250' 
cArqK250 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK250, cAliasK250, .F., .F. ) 
IndRegua(cAliasK250,cArqK250,"FILIAL+DTOS(DT_PROD)+COD_ITEM") 
DbSelectArea(cAliasK250) 
DbSetOrder(1) 

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K255 
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"       , "C" , nTamFil    , 0          }) 
AADD(aCampos,{"REG"          , "C" , nTamReg    , 0          }) //Campo 01 do registro K255 
AADD(aCampos,{"CHAVE"        , "C" , nTamChave  , 0          }) //***Campo de ligação com registros pai K250 
AADD(aCampos,{"DT_CONS"      , "D" , nTamDt     , 0          }) //Campo 02 do registro K255 
AADD(aCampos,{"COD_ITEM"     , "C" , nTamCod    , 0          }) //Campo 03 do registro K255 
AADD(aCampos,{"QTD"          , "N" , aTamQtd[1] , aTamQtd[2] }) //Campo 04 do registro K255 
AADD(aCampos,{"COD_INS_SU"   , "C" , nTamCod    , 0          }) //Campo 05 do registro K250 

cAliasK255 := 'K255' 
cArqK255 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK255, cAliasK255, .F., .F. ) 
IndRegua(cAliasK255,cArqK255,"FILIAL+CHAVE") 
DbSelectArea(cAliasK255) 
DbSetOrder(1)
 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K210
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"       , "C" , nTamFil    ,0          }) //Filial
AADD(aCampos,{"DT_INI_OS"    , "C" , nTamReg    ,0          }) //Campo 01 do Registro K210
AADD(aCampos,{"DT_FIN_OS"    , "C" , nTamChave  ,0          }) //Campo 02 do Registro K210 
AADD(aCampos,{"COD_DOC_OS"   , "D" , nTamDt     ,0          }) //Campo 03 do Registro K210
AADD(aCampos,{"COD_ITEM_O"   , "C" , nTamCod    ,0          }) //Campo 04 do Registro K210 
AADD(aCampos,{"QTD_ORI"      , "N" , aTamQtd[1] ,aTamQtd[2] }) //Campo 05 do Registro K210

cAliasK210 := 'K210'
cArqK210 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK210, cAliasK210, .F., .F. ) 
IndRegua(cAliasK210,cArqK210,"FILIAL+COD_ITEM_O") 
DbSelectArea(cAliasK210) 
DbSetOrder(1)
 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K215
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     , "C" , nTamFil    ,0 }) //Filial
AADD(aCampos,{"REG"        , "C" , nTamReg    ,0 }) //Campo 01 do Registro K215
AADD(aCampos,{"COD_DOC_OS" , "C" , nTamChave  ,0 }) // Campo chave de ligação com o registro pai K210
AADD(aCampos,{"COD_ITEM_D" , "D" , nTamDt     ,0 }) //Campo 02 do Registro K215
AADD(aCampos,{"QTD_DES"    , "C" , nTamCod    ,0 }) //Campo 03 do Registro K215 

cAliasK215 := 'K215'
cArqK215 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK215, cAliasK215, .F., .F. ) 
IndRegua(cAliasK215,cArqK215,"FILIAL+COD_DOC_OS") 
DbSelectArea(cAliasK215) 
DbSetOrder(1)

//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K260
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"     , "C" , nTamFil   ,0}) //Filial
AADD(aCampos,{"REG"        , "C" , nTamReg   ,0}) //Texto fixo contendo "K260" 
AADD(aCampos,{"COD_OP_OS"  , "C" , nTamChave ,0}) // Código de identificação da ordem de produção, no reprocessamento, ou da ordem de serviço, no reparo
AADD(aCampos,{"COD_ITEM"   , "D" , nTamDt    ,0}) //Código do produto/insumo a ser reprocessado/reparado ou já reprocessado/reparado
AADD(aCampos,{"DT_SAIDA"   , "C" , nTamCod   ,0}) //Data de saída do estoque
AADD(aCampos,{"QTD_SAIDA"  , "C" , nTamCod   ,0}) //Quantidade de saída do estoque
AADD(aCampos,{"DT_RET"     , "C" , nTamCod   ,0}) //Data de retorno ao estoque (entrada) 
AADD(aCampos,{"QTD_RET"    , "C" , nTamCod   ,0}) //Quantidade de retorno ao estoque (entrada)
 
cAliasK260 := 'K260''
cArqK260 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK260, cAliasK260, .F., .F. ) 
IndRegua(cAliasK260,cArqK260,"FILIAL+COD_OP_OS") 
DbSelectArea(cAliasK260) 
DbSetOrder(1)
 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K265
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"    , "C" , nTamFil   ,0 }) //Filial
AADD(aCampos,{"REG"       , "C" , nTamReg   ,0 }) //Texto fixo contendo "K265" 
AADD(aCampos,{"COD_OP_OS" , "C" , nTamChave ,0 }) // Campo chave que liga ao registro Pai K260
AADD(aCampos,{"COD_ITEM"  , "D" , nTamDt    ,0 }) //Código da mercadoria (campo 02 do Registro 0200) 
AADD(aCampos,{"QTD_CONS"  , "C" , nTamCod   ,0 }) //Quantidade consumida – saída do estoque
AADD(aCampos,{"QTD_RET"   , "C" , nTamCod   ,0 }) //Quantidade retornada – entrada em estoque 

cAliasK265 := 'K265''
cArqK265 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK265, cAliasK265, .F., .F. ) 
IndRegua(cAliasK265,cArqK265,"FILIAL+COD_OP_OS") 
DbSelectArea(cAliasK265) 
DbSetOrder(1)
 
 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K270
//-------------------------------------------- 
aCampos := {}                   
AADD(aCampos,{"FILIAL"     ,"C" , nTamFil   ,0 }) //Filial
AADD(aCampos,{"REG"        ,"C" , nTamReg   ,0 }) //Texto fixo contendo "K270" 
AADD(aCampos,{"DT_INI_AP"  ,"C" , nTamChave ,0 }) // Data inicial do período de apuração em que ocorreu o apontamento que está sendo corrigido
AADD(aCampos,{"DT_FIN_AP"  ,"D" , nTamDt    ,0 }) //Data final do período de apuração em que ocorreu o apontamento que está sendo corrigido
AADD(aCampos,{"COD_OP_OS"  ,"C" , nTamCod   ,0 }) //Código de identificação da ordem de produção ou da ordem de serviço que está sendo corrigida
AADD(aCampos,{"COD_ITEM"   ,"C" , nTamCod   ,0 }) //Código da mercadoria que está sendo corrigido (campo 02 do Registro 0200)
AADD(aCampos,{"QTD_COR_P"  ,"C" , nTamCod   ,0 }) //Quantidade de correção positiva de apontamento ocorrido em período de apuração anterior
AADD(aCampos,{"QTD_COR_N"  ,"C" , nTamCod   ,0 }) //Quantidade de correção negativa de apontamento ocorrido em período de apuração anterior
AADD(aCampos,{"ORIGEM "    ,"C" , nTamCod   ,0 }) //Origem da correção, conforme manual do Sped
 
cAliasK270 := 'K270''
cArqK270 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK270, cAliasK270, .F., .F. ) 
IndRegua(cAliasK270,cArqK270,"FILIAL+COD_OP_OS") 
DbSelectArea(cAliasK270) 
DbSetOrder(1)
 
 
 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K275
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"      , "C" , nTamFil    ,0}) //Filial
AADD(aCampos,{"REG"         , "C" , nTamReg    ,0}) //Texto fixo contendo "K275" 
AADD(aCampos,{"COD_OP_OS"   , "C" , nTamChave  ,0}) // Campo chave que liga ao registro Pai K270
AADD(aCampos,{"COD_ITEM"    , "D" , nTamDt     ,0}) //Código da mercadoria (campo 02 do Registro 0200) 
AADD(aCampos,{"QTD_COR_P"   , "C" , nTamCod    ,0}) //Quantidade de correção positiva de apontamento ocorrido em período de apuração anterior
AADD(aCampos,{"QTD_COR_N"   , "C" , nTamCod    ,0}) //Quantidade de correção negativa de apontamento ocorrido em período de apuração anterior
AADD(aCampos,{"COD_INS_SU"  , "C" , nTamCod    ,0}) //Código do insumo que foi substituído, caso ocorra a substituição, relativo aos Registros K235/K255

cAliasK275 := 'K275''
cArqK275 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver, cArqK275, cAliasK275, .F., .F. ) 
IndRegua(cAliasK275,cArqK275,"FILIAL+COD_OP_OS") 
DbSelectArea(cAliasK275) 
DbSetOrder(1)
 
//-------------------------------------------- 
//Criacao do Arquivo de Trabalho - BLOCO K280
//-------------------------------------------- 
aCampos := {} 
AADD(aCampos,{"FILIAL"    , "C" , nTamFil     ,0          }) 
AADD(aCampos,{"REG"       , "C" , nTamReg     ,0          }) //Texto fixo contendo "K280"
AADD(aCampos,{"DT_EST"    , "D" , nTamDt      ,0          }) //Data do estoque final escriturado que está sendo corrigido 
AADD(aCampos,{"COD_ITEM"  , "C" , nTamCod     ,0          }) //Código do item (campo 02 do Registro 0200) 
AADD(aCampos,{"QTD_COR_P" , "C" , nTamCod     ,0          }) //Quantidade de correção positiva de apontamento ocorrido em período de apuração anterior
AADD(aCampos,{"QTD_COR_N" , "N" , aTamQtd[1]  ,aTamQtd[2] }) //Quantidade de correção negativa de apontamento ocorrido em período de apuração anterior 
AADD(aCampos,{"IND_EST"   , "N" , aTamQtd[1]  ,aTamQtd[2] }) //Indicador do tipo de estoque 
AADD(aCampos,{"COD_PART"  , "N" , nTamPar     ,0          }) //Código do participante  
 
cAliasK280 := 'K280' 
cArqK280 := CriaTrab(aCampos) 
dbUseArea(.T.,__LocalDriver,cArqK280, cAliasK280, .F., .F. ) 
IndRegua(cAliasK280,cArqK280,"FILIAL") 
DbSelectArea(cAliasK280) 
DbSetOrder(1)

Return
