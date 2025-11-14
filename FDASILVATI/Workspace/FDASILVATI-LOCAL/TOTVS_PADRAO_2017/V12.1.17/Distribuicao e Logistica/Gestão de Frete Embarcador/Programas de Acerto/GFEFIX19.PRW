#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX19

Programa de acerto para corrigir a base e o valor de PIS/COFINS 
no fiscal do ERP Datasul. 


@author  Ana Claudia da Silva
@since   13/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEFIX19()
Local oDlg   := Nil
Local oCancel  := Nil
Local oConfirm := Nil
Local dDtEmiIN   := Ctod(Space(8))
Local dDtEmiFI   := Ctod(Space(8))
	
	DEFINE MSDIALOG oDlg FROM 0, 0 TO 150, 350 TITLE 'Correção de base e valores de PIS/COFINS' PIXEL

	@ 10, 20  SAY 'Data Inicial:' OF oDlg PIXEL		
	@ 08, 65  MSGET dDtEmiIN When .T. Picture "@!" PIXEL OF oDlg PICTURE '@!' PIXEL
	@ 30, 20  SAY 'Data Final:' OF oDlg PIXEL
	@ 30, 65  MSGET dDtEmiFI When .T. Picture "@!" PIXEL OF oDlg PICTURE '@!' PIXEL	
	
	@ 60, 20 BUTTON oConfirm PROMPT "Processar" SIZE 040,012 OF oDlg PIXEL ACTION (GFEFIX19_Conf(dDtEmiIN,dDtEmiFI),oDlg:End())
	@ 60, 65 BUTTON oCancel  PROMPT "Cancelar"  SIZE 040,012 OF oDlg PIXEL ACTION oDlg:End()

	ACTIVATE MSDIALOG oDlg CENTERED

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX19_Conf


@author  Ana Claudia da Silva
@since   13/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEFIX19_Conf(dDtEmiIN,dDtEmiFI)
	Local cCriRat  := SuperGetMv("MV_CRIRAT",, "1") 
	Local nBASEPIS := 0
	Local nBASECOF := 0	
	Local nTOTPIS  := 0
	Local nTOTCOF  := 0	
	Local cTOTPIS
	Local cQuery1
	Local cQuery
	Local cAliasGW3 := GetNextAlias()
	Local cAliasGWM := GetNextAlias()
	Local aRat := {}	
	Local nI
	Local chorach := strtran(TIME(), ":", "")
	Local cdatach := DTOS(DDATABASE)
	Local nGWM_SEQGW8 := 10
	Private cNomeArq19	
	
	cQuery := "	SELECT *"
	cQuery += "	FROM " + RetSQLName("GW3") + " GW3"
	cQuery += "	WHERE GW3.GW3_DTENT >= " + DToS(dDtEmiIN)
	cQuery += "   AND GW3.GW3_DTENT <= " + DToS(dDtEmiFI)
	cQuery += "   AND D_E_L_E_T_ <> '*'"


	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasGW3,.T.,.T.)

	dbSelectArea((cAliasGW3))	
	(cAliasGW3)->( dbGoTop() )	

	If (cAliasGW3)->( Eof() )
		Help( ,, 'Help',, "Não foram encontrados documentos de frete para a faixa informada.", 1, 0 )
		(cAliasGW3)->( dbCloseArea() )
		Return Nil
	EndIf

	While !(cAliasGW3)->( Eof() )
		nTOTPIS := 0
		nTOTCOF := 0
		nGWM_SEQGW8 := 0
		
		cQuery1 := " SELECT * FROM " + RetSQLName("GWM") + " GWM WHERE"
		cQuery1 += " GWM.GWM_FILIAL  = '"+(cAliasGW3)->GW3_FILIAL+"' AND "
		cQuery1 += " GWM.GWM_CDESP   = '"+(cAliasGW3)->GW3_CDESP+"' AND "
		cQuery1 += " GWM.GWM_CDTRP   = '"+(cAliasGW3)->GW3_EMISDF+"' AND "
		cQuery1 += " GWM.GWM_SERDOC  = '"+(cAliasGW3)->GW3_SERDF+"' AND "
		cQuery1 += " GWM.GWM_NRDOC   = '"+(cAliasGW3)->GW3_NRDF+"' AND "
		cQuery1 += " D_E_L_E_T_ <> '*' "

		If cCriRat == "1" //Peso
			cQuery1 += " ORDER BY GWM.GWM_VLCOFI "			
					
		ElseIf cCriRat == "2" //Valor
			cQuery1 += " ORDER BY GWM.GWM_VLCOF1 "	
				
		ElseIf cCriRat == "3" //Volume
			cQuery1 += " ORDER BY GWM.GWM_VLCOF3 "				
				
		ElseIf cCriRat == "4" //Qtde					
			cQuery1 += " ORDER BY GWM.GWM_VLCOF2 "	
		EndIf
				

		cQuery1 := ChangeQuery(cQuery1)
	
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery1),cAliasGWM,.T.,.T.)

		dbSelectArea((cAliasGWM))	
		(cAliasGWM)->( dbGoTop() )	
	

			While !(cAliasGWM)->(Eof()) .AND. ;
				(cAliasGWM)->GWM_FILIAL == (cAliasGW3)->GW3_FILIAL	.AND. ;
				(cAliasGWM)->GWM_CDESP  == (cAliasGW3)->GW3_CDESP	.AND. ;
				(cAliasGWM)->GWM_CDTRP  == (cAliasGW3)->GW3_EMISDF 	.AND. ;				
				(cAliasGWM)->GWM_SERDOC == (cAliasGW3)->GW3_SERDF  	.AND. ;
				(cAliasGWM)->GWM_NRDOC  == (cAliasGW3)->GW3_NRDF  	.And. ;
				(cAliasGWM)->GWM_DTEMIS == (cAliasGW3)->GW3_DTEMIS
				
				
				cGWM_FILIAL := alltrim((cAliasGWM)->GWM_FILIAL)
				cGWM_SERDOC := alltrim((cAliasGWM)->GWM_SERDOC)		
				cGWM_NRDOC  := alltrim((cAliasGWM)->GWM_NRDOC)
				cGWM_CDTRP  := alltrim((cAliasGWM)->GWM_CDTRP)
				nGWM_SEQGW8 += 10
				
								
				If cCriRat == "1" //Peso
					nBASEPIS		:= GFETratDec(((cAliasGWM)->GWM_VLPIS / (GetNewPar('MV_PCPIS' , 0) / 100)),0,.T.)
					nBASECOF		:= GFETratDec(((cAliasGWM)->GWM_VLCOFI / (GetNewPar('MV_PCCOFI', 0) / 100)),0,.T.)	
					cGWM_VLPIS		:= alltrim(Replace(str((cAliasGWM)->GWM_VLPIS), ".", ","))
					cVLCOFI		:= alltrim(Replace(str((cAliasGWM)->GWM_VLCOFI), ".", ","))
					
				ElseIf cCriRat == "2" //Valor
					nBASEPIS 		:= GFETratDec(((cAliasGWM)->GWM_VLPIS1 / (GetNewPar('MV_PCPIS' , 0) / 100)),0,.T.)
					nBASECOF		:= GFETratDec(((cAliasGWM)->GWM_VLCOF1 / (GetNewPar('MV_PCCOFI', 0) / 100)),0,.T.)	
					cGWM_VLPIS		:= alltrim(Replace(str((cAliasGWM)->GWM_VLPIS1), ".", ","))
					cVLCOFI		:= alltrim(Replace(str((cAliasGWM)->GWM_VLCOF1), ".", ","))
			
				ElseIf cCriRat == "3" //Volume
					nBASEPIS 		:= GFETratDec(((cAliasGWM)->GWM_VLPIS3 / (GetNewPar('MV_PCPIS' , 0) / 100)),0,.T.)
					nBASECOF		:= GFETratDec(((cAliasGWM)->GWM_VLCOF3 / (GetNewPar('MV_PCCOFI', 0) / 100)),0,.T.)		
					cGWM_VLPIS		:= alltrim(Replace(str((cAliasGWM)->GWM_VLPIS3), ".", ","))
					cVLCOFI		:= alltrim(Replace(str((cAliasGWM)->GWM_VLCOF3), ".", ","))
										
				ElseIf cCriRat == "4" //Qtde													
					nBASEPIS 		:= GFETratDec(((cAliasGWM)->GWM_VLPIS2 / (GetNewPar('MV_PCPIS' , 0) / 100)),0,.T.)
					nBASECOF		:= GFETratDec(((cAliasGWM)->GWM_VLCOF2 / (GetNewPar('MV_PCCOFI', 0) / 100)),0,.T.)						
					cGWM_VLPIS		:= alltrim(Replace(str((cAliasGWM)->GWM_VLPIS2), ".", ","))
					cVLCOFI		:= alltrim(Replace(str((cAliasGWM)->GWM_VLCOF2), ".", ","))										
 
				EndIf
						
			dbSelectArea((cAliasGWM))							     
			(cAliasGWM)->( dbSkip() )
			
			 
			IF (cAliasGWM)->(Eof())		
				cBASEPIS := alltrim((Replace(str((cAliasGW3)->GW3_BASPIS - nTOTPIS), ".", ",")))
				cBASECOF := alltrim((Replace(str((cAliasGW3)->GW3_BASCOF - nTOTCOF), ".", ",")))	
				AAdd(aRat,{"" + cGWM_FILIAL + ";" + cGWM_SERDOC + ";" + cGWM_NRDOC + ";" + cGWM_CDTRP + ";" + alltrim(str(nGWM_SEQGW8))+ ";" + cBASEPIS + ";" + cBASECOF + ";" + cGWM_VLPIS + ";" +cVLCOFI })				
			Else 

				nTOTPIS += nBASEPIS
				nTOTCOF += nBASECOF
				cTOTPIS := alltrim(Replace(str(nBASEPIS), ".", ","))
				cTOTCOF :=	alltrim(Replace(str(nBASECOF), ".", ","))
				
				AAdd(aRat,{"" + cGWM_FILIAL + ";" + cGWM_SERDOC + ";" + cGWM_NRDOC + ";" + cGWM_CDTRP + ";" + alltrim(str(nGWM_SEQGW8))+ ";" + cTOTPIS + ";" + cTOTCOF + ";" + cGWM_VLPIS + ";" +cVLCOFI })				
			EndIf
		EndDo	
		
		(cAliasGWM)->( dbCloseArea() )
		dbSelectArea((cAliasGW3))
		(cAliasGW3)->( dbSkip() )
	EndDo
	
	cDiretorio  := AllTrim("C:\Temp\GFE")
	cFile := cDiretorio + "\"+ "ProgAcerto-" + cdatach + chorach + ".P"

	nH := fCreate(cFile)
	If nH == -1
		MsgStop("Falha ao criar arquivo - erro "+ alltrim(str(ferror())))
		Return
	Endif

	fWrite(nH,"DEFINE VARIABLE c-array-dados AS CHARACTER EXTENT " + alltrim(str(Len(aRat)))+ "  NO-UNDO."+ CRLF)
	fWrite(nH,"DEFINE VARIABLE i-cont        AS INTEGER               NO-UNDO."+ CRLF)
	fWrite(nH,"DEFINE VARIABLE i-total       AS INTEGER               NO-UNDO."+ CRLF)
	fWrite(nH,"DEFINE VARIABLE c-estabelec   AS CHARACTER             NO-UNDO."+ CRLF)
	fWrite(nH,""+ CRLF)
	fWrite(nH,"/* Posições do Array"+ CRLF)
	fWrite(nH,"1 - FILIAL"+ CRLF)
	fWrite(nH,"2 - SERDOC"+ CRLF)
	fWrite(nH,"3 - NRDOC"+ CRLF)	
	fWrite(nH,"4 - CDTRP"+ CRLF)
	fWrite(nH,"5 - SEQGW8"+ CRLF)
	fWrite(nH,"6 - BASEPIS"+ CRLF)	
	fWrite(nH,"7 - BASECOF"+ CRLF)
	fWrite(nH,"8 - VLPIS"+ CRLF)
	fWrite(nH,"9 - VLCOFI"+ CRLF)			
	fWrite(nH,"*/"+ CRLF)	
	fWrite(nH,""+ CRLF)				
		
	For nI := 1 To Len(aRat)
		cRat := aRat[nI][1]
		If nI == 1
			fWrite(nH,"ASSIGN c-array-dados[" + alltrim(str(nI)) + "] = "+'"' + cRat + '"' + CRLF)
		Else
			fWrite(nH,"       c-array-dados[" + alltrim(str(nI)) + "] = "+'"' + cRat + '"' + CRLF)
		Endif 
	Next nI
		fWrite(nH,"       i-total = "+ alltrim(str(Len(aRat)))+"."+ CRLF)
		fWrite(nH,""+ CRLF)	
		
		fWrite(nH,"DO i-cont = 1 TO i-total:"+ CRLF)
		fWrite(nH,"    FIND FIRST tab-generica NO-LOCK"+ CRLF)
		fWrite(nH,"        WHERE tab-generica.utilizacao = "+'"' + "DPESTAB" + '"' +":U" + CRLF)
		fWrite(nH,"        AND   tab-generica.char-2     = TRIM(STRING(ENTRY(01,c-array-dados[i-cont],"+'";"'+"))) NO-ERROR."+ CRLF)
		fWrite(nH,"    ASSIGN c-estabelec = IF AVAILABLE tab-generica AND TRIM(tab-generica.char-1) <> "+'""'+":U THEN "+ CRLF)
		fWrite(nH,"                            TRIM(tab-generica.char-1)"+ CRLF)
		fWrite(nH,"                         ELSE"+ CRLF)
		fWrite(nH,"                            TRIM(STRING(ENTRY(01,c-array-dados[i-cont],"+'";"'+")))."+ CRLF)
		fWrite(nH,""+ CRLF)
		fWrite(nH,"    FOR FIRST it-doc-fisc"+ CRLF)
		fWrite(nH,"        WHERE it-doc-fisc.cod-estabel  = c-estabelec"+ CRLF)
		fWrite(nH,"        AND   it-doc-fisc.serie        = TRIM(STRING(ENTRY(02,c-array-dados[i-cont],"+'";"'+")))"+ CRLF)
		fWrite(nH,"        AND   it-doc-fisc.nr-doc-fis   = TRIM(STRING(ENTRY(03,c-array-dados[i-cont],"+'";"'+")))"+ CRLF)
		fWrite(nH,"        AND   it-doc-fisc.cod-emitente = INT(TRIM(STRING(ENTRY(04,c-array-dados[i-cont],"+'";"'+"))))"+ CRLF)
		fWrite(nH,"        AND   it-doc-fisc.nr-seq-doc   = INT(TRIM(STRING(ENTRY(05,c-array-dados[i-cont],"+'";"'+")))) EXCLUSIVE-LOCK:"+ CRLF)	
		fWrite(nH,""+ CRLF)
		fWrite(nH,"        ASSIGN it-doc-fisc.val-base-calc-pis		= DECIMAL(TRIM(STRING(ENTRY(06,c-array-dados[i-cont],"+'";"'+"))))"+ CRLF)
		fWrite(nH,"               it-doc-fisc.val-base-calc-cofins	= DECIMAL(TRIM(STRING(ENTRY(07,c-array-dados[i-cont],"+'";"'+"))))"+ CRLF)
		fWrite(nH,"               it-doc-fisc.val-pis					= DECIMAL(TRIM(STRING(ENTRY(08,c-array-dados[i-cont],"+'";"'+"))))"+ CRLF)	
		fWrite(nH,"               it-doc-fisc.val-cofins				= DECIMAL(TRIM(STRING(ENTRY(09,c-array-dados[i-cont],"+'";"'+"))))."+ CRLF)
		fWrite(nH,"    END."+ CRLF)
		fWrite(nH,"END."+ CRLF)	
		fWrite(nH," MESSAGE "  +'"Processo terminado."' + CRLF)	
    	fWrite(nH,"	VIEW-AS ALERT-BOX INFO BUTTONS OK."+ CRLF)		
	fClose(nH)

	Msginfo("Arquivo criado :" + cFile)
	
	
	
Return


