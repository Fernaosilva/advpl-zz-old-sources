#INCLUDE "PROTHEUS.CH"      


//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JA201CEmi(oParams, cCodPre)

Rotina para Totalizar os Valores e Gravar a Pre

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201CEmi(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD)
Local aRet      := {.T., "JA201CRcTS" }
Local cCMOEDFT  := ""
Local cFatCanc  := oParams:GetCodEscr()+oParams:GetCodFatur()
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,'01' )
Local nVTAXA2   := 0   
Local aArea     := GetArea()   
Local aNW2      := {}

//Adicionado para não afetar a performance da tela quando o parâmetro de fila de integração está desativado
Local lIntegracao := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') 

//Verificar Escritório e Filial de emissão (se houver junção é da junção)
If !Empty(cNW2COD)
	// O escritório só é utilizado para obter a filial
	aNW2 := JurGetDados("NW2", 1, xFilial("NW2") + cNW2COD, {"NW2_CMOE", "NW2_CRELAT"})
	If !Empty(aNW2)
	  cCMOEDFT := aNW2[1]
  	cCRELAT	 := aNW2[2]
 	EndIf
Else
	cCRELAT	:= JurGetDados("NT0", 1, xFilial("NT0") + cNT0COD, "NT0_CRELAT")
	If !Empty(cNVVCOD)
    cCMOEDFT := JurGetDados("NVV", 1, xFilial("NVV") + cNVVCOD, "NVV_CMOE3")
	Else
		cCMOEDFT := JurGetDados("NT0", 1, xFilial("NT0") + cNT0COD, "NT0_CMOE")
	EndIF
EndIf

//Insere a cotação da moeda da pré:

If cCMOEDFT <> cMoedaNac
	// Verifica cotação dos Honorários da Fatura Acicional
	aConvLanc 	:= JA201FConv(cCMOEDFT, cMoedaNac, 1000, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
	//nVTAXA1		:= aConvLanc[2]  // Moeda da Condição (Honorários)
	nVTAXA2		:= aConvLanc[3]  // Moeda da Pré

	IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
		J201DCotac(cCodPre, cCMOEDFT, nVTAXA2  )
	EndIf	
	
EndIf

// A filial só era usada para obter a taxa de conversão pelo DB
//Totaliza Caso
oParams:PtInternal("Emitindo - Totaliza Caso")
aRet := JA201DCaso(oParams, cCodPre, cCMOEDFT, cNVVCOD, cNW2COD, cNT0COD)

//Totaliza Contrato
If aRet[1]
	oParams:PtInternal("Emitindo - Totaliza Contrato")
	aRet := JA201ECont(oParams, cCodPre, cCMOEDFT, cNVVCOD, cNW2COD, cNT0COD)
EndIf

//Totaliza Pré
If aRet[1]
	oParams:PtInternal("Emitindo - Totaliza Pré")
	aRet := JA201HPreF(oParams, cCodPre, cCMOEDFT, cNVVCOD, cNW2COD, cNT0COD, cCRELAT)
EndIf

//Vincula os Pagadores à pré
If aRet[1]
	oParams:PtInternal("Emitindo - Vincula os Pagadores à pré")
	aRet := JA201CPag(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD,cFatCanc)
EndIf

//Vincula os Encaminhamentos de Fatura à pré
If aRet[1]
	oParams:PtInternal("Emitindo - Vincula os Encaminhamentos de Fatura à pré")
	aRet := JA201CEnc(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD,cFatCanc)
EndIf

//Processa as customizações na emissão da pré:
If aRet[1] .AND. ExistBlock('J201CPF')
	aRet := ExecBlock('J201CPF',.F.,.F.,{cCodPre})

EndIf

If aRet[1] .And. lIntegracao .And. !(oParams:GetSituac() == '1')

	//Grava na fila de sincronização a alteração de pré-fatura
	If oParams:GetSituac() == "6"
		J170GRAVA("NX0", xFilial("NX0") + cCodPre, "3")
	Else
		J170GRAVA("JURA202E", xFilial("NX0") + cCodPre, "3")
	EndIf
	
EndIf

RestArea(aArea)
Return(aRet)
           
//-------------------------------------------------------------------
/*/{Protheus.doc} JA201CPag(cCodPre, cNVVCOD, cNW2COD, cNT0COD)	

Rotina para Vincular os pagadores da junção ou do contrato à pré-fatura

@author David G. Fernandes
@since 17/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201CPag(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD,cFatCanc)
Local aRet		  := {.F., "JA201CPag (cCodPre, cNVVCOD, cNW2COD, cNT0COD): " + cCodPre +"-"+ cNVVCOD +"-"+ cNW2COD +"-"+ cNT0COD }
Local cQuery 	  := " "
Local aArea     := GetArea()
Local cQryRes	  := GetNextAlias()  
Local aConvLanc := {}
Local nVTAXA1		:= 0
Local	nVTAXA2		:= 0
Local cTipoRF       := ''

//If Empty(cFatCanc)

If Empty(cNVVCOD)

	cQuery	:= "	SELECT	NXP.NXP_CJCONT 	CJCONT,  " + CRLF
	cQuery	+= "			NXP.NXP_FILIAL 	FILIAL,  " + CRLF
	cQuery	+= "			NXP.NXP_COD 	COD,  " + CRLF
	cQuery	+= "			NXP.NXP_CLIPG 	CLIPG,  " + CRLF
	cQuery	+= "			NXP.NXP_LOJAPG 	LOJAPG, " + CRLF
	cQuery	+= "			NXP.NXP_PERCEN 	PERCEN,  " + CRLF
	cQuery	+= "			NXP.NXP_CCONT 	CCONT,  " + CRLF
	cQuery	+= "			NXP.NXP_FPAGTO 	FPAGTO,  " + CRLF
	cQuery	+= "			NXP.NXP_CCDPGT 	CCDPGT , " + CRLF
	cQuery	+= "			NXP.NXP_CBANCO 	CBANCO, " + CRLF
	cQuery	+= "			NXP.NXP_CAGENC 	CAGENC,  " + CRLF
	cQuery	+= "			NXP.NXP_CCONTA 	CCONTA,  " + CRLF
	cQuery	+= "			NXP.NXP_DESPAD 	DESPAD,  " + CRLF
	cQuery	+= "			NXP.NXP_CMOE 	CMOE,  " + CRLF
	cQuery	+= "			NXP.NXP_CRELAT 	CRELAT, " + CRLF
	cQuery	+= "			NXP.NXP_CCARTA 	CCARTA, " + CRLF
	cQuery	+= "			NXP.NXP_CIDIO 	CIDIO,  " + CRLF
	cQuery	+= "			NXP.NXP_CIDIO2 	CIDIO2,  " + CRLF
	If NXP->(ColumnPos("NXP_TXADM")) > 0 .And. NXP->(ColumnPos("NXP_GROSUP")) > 0 // Proteção
		cQuery	+= "		NXP.NXP_TXADM 	TXADM, " + CRLF
		cQuery	+= "		NXP.NXP_GROSUP 	GROSUP, " + CRLF
	EndIf
	cQuery	+= "			NXP.NXP_CCONTR 	CCONTR " + CRLF
	cQuery	+= "	FROM 	" + RetSqlName("NXP") + " NXP (NOLOCK) " + CRLF
	cQuery	+= "	WHERE	NXP.NXP_FILIAL = '"+ xFilial("NXA") +"'  " + CRLF
	If!Empty(cNW2COD)
		cQuery	+= "	AND		NXP.NXP_CJCONT = '"+ cNW2COD +"'  " + CRLF
	Else
		If!Empty(cNT0COD)
			cQuery	+= "	AND		NXP.NXP_CCONTR = '"+ cNT0COD +"' " + CRLF
		EndIf
	EndIf
	cQuery	+= "	AND		NXP.D_E_L_E_T_ = ' ' " + CRLF	
	
	cQuery := ChangeQuery(cQuery, .F.)
	DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
	While !(cQryRes)->(EOF())
		aRet		:= {.F., "JA201CPag (cCodPre, cNVVCOD, cNW2COD, cNT0COD): " + cCodPre +"-"+ cNVVCOD +"-"+ cNW2COD +"-"+ cNT0COD }
		
		cTipoRF := oParams:GetTipRel()  // Tipo de relatorio de fatura especifico
		
		RecLock("NXG", .T.)
		NXG->NXG_FILIAL      := xFilial("NXG")
		NXG->NXG_COD         := JurGetNum('NXG', 'NXG_COD')
		NXG->NXG_CPREFT 	 := cCodPre
		NXG->NXG_CFIXO  	 := ""
		NXG->NXG_CFATAD		 := ""
		NXG->NXG_CLIPG       := (cQryRes)->CLIPG
		NXG->NXG_LOJAPG      := (cQryRes)->LOJAPG
		NXG->NXG_PERCEN      := (cQryRes)->PERCEN
		NXG->NXG_CCONT       := (cQryRes)->CCONT
		NXG->NXG_FPAGTO      := (cQryRes)->FPAGTO
		NXG->NXG_CCDPGT      := (cQryRes)->CCDPGT
		NXG->NXG_CBANCO      := (cQryRes)->CBANCO
		NXG->NXG_CAGENC      := (cQryRes)->CAGENC
		NXG->NXG_CCONTA      := (cQryRes)->CCONTA
		NXG->NXG_DESPAD      := (cQryRes)->DESPAD
		NXG->NXG_CMOE        := (cQryRes)->CMOE
		NXG->NXG_CRELAT      := If(Empty(cTipoRF), (cQryRes)->CRELAT, cTipoRF)   // Tipo de relatorio de fatura especifico
		NXG->NXG_CCARTA      := (cQryRes)->CCARTA
		NXG->NXG_CIDIO       := (cQryRes)->CIDIO
		NXG->NXG_CIDIO2      := (cQryRes)->CIDIO2
		NXG->NXG_CCONTR      := (cQryRes)->CCONTR
		If NXG->(ColumnPos("NXG_TXADM")) > 0 .And. NXG->(ColumnPos("NXG_GROSUP")) > 0 // Proteção
			NXG->NXG_TXADM  	 := (cQryRes)->TXADM
			NXG->NXG_GROSUP 	 := (cQryRes)->GROSUP
		EndIf
		NXG->(MsUnlock())
		NXG->(DbCommit())
		
		// Verifica cotação 
		aConvLanc := JA201FConv('01', (cQryRes)->CMOE, 1000, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre )
		nVTAXA1		:= aConvLanc[2] // Moeda da condição (TS)
		nVTAXA2		:= aConvLanc[3] // Moeda da pré

		J201DCotac(cCodPre, (cQryRes)->CMOE, nVTAXA1, "1" )

		(cQryRes)->(DBSkip())
		
		aRet		:= {.T., "JA201CPag" }
	EndDo
	
	(cQryRes)->(dbCloseArea())	
	
Else

	cQuery	:= "	SELECT	NXG.R_E_C_N_O_ RECNONXG" + CRLF
	cQuery	+= "	FROM	" + RetSqlName("NXG") + " NXG " + CRLF
	cQuery	+= "		WHERE	NXG.NXG_FILIAL = '"+ xFilial("NXG") +"'  " + CRLF
	cQuery	+= "		AND		NXG.NXG_CFATAD =  '"+ cNVVCOD +"' " + CRLF
	cQuery	+= "		AND		NXG.D_E_L_E_T_ = ' ' " + CRLF


	cQuery := ChangeQuery(cQuery, .F.)
	DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
    
	DbSelectArea("NXG")
	

	While !(cQryRes)->(EOF())
		NXG->(DbGoTo( (cQryRes)->RECNONXG ) )
			
		RecLock("NXG", .F.)
		NXG->NXG_CPREFT 	 := cCodPre

		NXG->(MsUnlock())
		NXG->(DbCommit())
		
		(cQryRes)->(DBSkip())
		
		aRet		:= {.T., "JA201CPag" }
	EndDo
	
	(cQryRes)->(dbCloseArea())	

EndIf

RestArea( aArea )

Return (aRet)   

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201CEnc(cCodPre, cNVVCOD, cNW2COD, cNT0COD)	

Rotina para vincular os encaminhamentos de fatura da junção, do contrato ou da fatura adicional à pré-fatura.

@author Cristina Cintra
@since 12/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201CEnc(oParams, cCodPre, cNVVCOD, cNW2COD, cNT0COD,cFatCanc)
Local aRet      := {.F., "JA201CEnc (cCodPre, cNVVCOD, cNW2COD, cNT0COD): " + cCodPre +"-"+ cNVVCOD +"-"+ cNW2COD +"-"+ cNT0COD }
Local cQuery 	:= " "
Local aArea     := GetArea()
Local cQryRes	:= GetNextAlias()  
Local cNum      := ""
Local nQtde     := 1 
Local cClie     := ""
Local cLoja     := ""

cQuery	:= "	SELECT	NVN.NVN_CJCONT 	CJCONT,  " + CRLF
cQuery	+= "			NVN.NVN_FILIAL 	FILIAL,  " + CRLF
cQuery	+= "			NVN.NVN_COD 	COD,     " + CRLF
cQuery	+= "			NVN.NVN_CLIPG 	CLIPG,   " + CRLF
cQuery	+= "			NVN.NVN_LOJPG 	LOJAPG,  " + CRLF
cQuery	+= "			NVN.NVN_DESC   	DESCRI,  " + CRLF
cQuery	+= "			NVN.NVN_CCONT 	CCONT,   " + CRLF
cQuery	+= "			NVN.NVN_CCONTR 	CCONTR   " + CRLF
cQuery	+=  " FROM " + RetSqlName("NVN") +  " NVN " + CRLF
cQuery	+= "	WHERE	NVN.NVN_FILIAL = '"+ xFilial("NXA") +"'  " + CRLF

If Empty(cNVVCOD)
	If!Empty(cNW2COD)
  		cQuery	+= "	AND		NVN.NVN_CJCONT = '"+ cNW2COD +"'     " + CRLF
	Else
		If!Empty(cNT0COD)
			cQuery	+= "	AND		NVN.NVN_CCONTR = '"+ cNT0COD +"' " + CRLF
		EndIf
	EndIf
Else
	cQuery	+= "	AND		NVN.NVN_CFATAD = '"+ cNVVCOD +"' " + CRLF	
EndIf
cQuery	+= "	AND		NVN.D_E_L_E_T_ = ' ' " + CRLF
cQuery	+= " ORDER BY NVN.NVN_CLIPG, NVN.NVN_LOJPG " + CRLF

cQuery := ChangeQuery(cQuery, .F.)
DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da transação)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
While !(cQryRes)->(EOF())
	aRet := {.F., "JA201CEnc (cCodPre, cNVVCOD, cNW2COD, cNT0COD): " + cCodPre +"-"+ cNVVCOD +"-"+ cNW2COD +"-"+ cNT0COD }
		
    If cClie == (cQryRes)->CLIPG .And. cLoja == (cQryRes)->LOJAPG
      cNum := StrZero( nQtde, TamSX3("NVN_COD")[1] )	    
    Else 
      nQtde:= 1
      cNum := StrZero( nQtde, TamSX3("NVN_COD")[1] )			
    EndIf

	RecLock("NVN", .T.)
	NVN->NVN_FILIAL      := xFilial("NVN")
	NVN->NVN_CPREFT 	 := cCodPre
	NVN->NVN_CLIPG       := (cQryRes)->CLIPG
	NVN->NVN_LOJPG       := (cQryRes)->LOJAPG
	NVN->NVN_COD         := cNum
	NVN->NVN_DESC        := (cQryRes)->DESCRI
	NVN->NVN_CCONT       := (cQryRes)->CCONT

	NVN->(MsUnlock())
	NVN->(DbCommit())
		
	cClie := (cQryRes)->CLIPG
	cLoja := (cQryRes)->LOJAPG   
	nQtde++

	(cQryRes)->(DBSkip())
EndDo
	
(cQryRes)->(dbCloseArea())	
	
RestArea( aArea )

aRet := {.T., "JA201CEnc" }

Return (aRet)
