//-------------------------------------------------------------------
/*{Protheus.doc}  Rup_CTB( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Filtro 

@author Simone Mie Sato Kakinoana
   
@version P12
@since   27/03/2015
@return  Nil
@obs

Função exemplo de compatibilização do release incremental. Esta função é relativa ao módulo contabilidade gerencial 
Serão chamadas todas as funções compiladas referentes aos módulos cadastrados do Protheus 
Será sempre considerado prefixo "RUP_" acrescido do nome padrão do módulo sem o prefixo SIGA. 
Ex: para o módulo SIGACTB criar a função RUP_CTB   

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002  
@param  cRelFinish - Release de chegada Ex: 005 
@param  cLocaliz   - Localização (país). Ex: BRA 
*/
//-------------------------------------------------------------------
Function Rup_CTB( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

//Atualiza SX3	
CtbAtuSX3()      

//Atualiza SX7
CtbAtuSX7(cVersion, cMode, cRelStart, cRelFinish, cLocaliz )      

//Correcao da tabela CTB
CTBAtuCTB(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

Return

//-------------------------------------------------------------------
/*{Protheus.doc}  CtbAtuSX3()
Filtro 

@author Simone Mie Sato Kakinoana
   
@version P12
@since   27/03/2015
@return  Nil
@obs
*/
//-------------------------------------------------------------------
Static Function CtbAtuSx3()

Local aDados := {}

// Atualiza dicionario
aAdd( aDados, { { 'CVC_CODREL' 	}, { { 'X3_WHEN'	, '', 'a016TabRel()' } } } )
aAdd( aDados, { { 'CW1_CLVL' 	}, { { 'X3_VALID'	, '', '(Vazio(M->CW1_CLVL).or.ExistCpo("CTH",M->CW1_CLVL,1)).AND.Ctb276FPrc("CW1_CLVL").AND.CT276VLCl() ' } } } )

AAdd( aDados, { { 'CTS_NORMAL' 	}, { { 'X3_USADO'	, '€€€€€€€€€€€€€€ ', '€€€€€€€€€€€€€€€' } } } )
AAdd( aDados, { { 'CTS_CLASSE' 	}, { { 'X3_USADO'	, '€€€€€€€€€€€€€€ ', '€€€€€€€€€€€€€€€' } } } )

EngSX3117( aDados )


AjustaSx3("CVD_FILIAL",	 	{ { "X3_ORDEM", '01' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_CONTA",	 	{ { "X3_ORDEM", '02' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_ENTREF",	 	{ { "X3_ORDEM", '03' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_CODPLA",	 	{ { "X3_ORDEM", '04' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_VERSAO",	 	{ { "X3_ORDEM", '05' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_CTAREF",	 	{ { "X3_ORDEM", '06' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_CUSTO",	 	{ { "X3_ORDEM", '07' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_COLUNA",	 	{ { "X3_ORDEM", '08' } }, { }, { }, {|| .T.} )
AjustaSx3("CVD_TPUTIL",	 	{ { "X3_ORDEM", '09' } }, { }, { }, {|| .T.} )
//CVN
AjustaSx3("CVN_CODPLA",	 	{ { "X3_WHEN", 'Ctb025WCD()' } }, { }, { }, {|| .T.} )

// CQC
AjustaSx3("CQC_DATA",	 	{ { "X3_BROWSE", 'S' } }, { }, { }, {|| X3_BROWSE == 'N'} )
AjustaSx3("CQC_DESCR",	 	{ { "X3_BROWSE", 'S' } }, { }, { }, {|| X3_BROWSE == 'N'} )
// ajusta o folder das entidades adicionais de 7 para 2
AjustaSx3("CT5_EC05DB",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC05CR",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC06DB",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC06CR",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC07DB",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC07CR",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC08DB",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC08CR",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC09DB",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )
AjustaSx3("CT5_EC09CR",	 	{ { "X3_FOLDER", '2' } }, { }, { }, {|| X3_FOLDER == '7'} )

// Ajusta o folder das entidades adicionais
AjustaSx3("CT1_ACET05",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_05OBRG",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_ACET06",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_06OBRG",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_ACET07",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_07OBRG",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_ACET08",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_08OBRG",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_ACET09",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )
AjustaSx3("CT1_09OBRG",	 	{ { "X3_FOLDER", '3' } }, { }, { }, {|| Empty(SX3->X3_FOLDER)} )


// ajuste do WHEN para o MVC do CTB080
AjustaSx3("CT5_SBLOTE",	 	{ { "X3_WHEN", 'Empty(SuperGetMv("MV_SUBLOTE"))' } }, { }, { }, {|| ALLTRIM(UPPER(X3_WHEN)) == 'CTBA080SB()'} )
AjustaSx3("CVK_SBLOTE",	 	{ { "X3_WHEN", 'Empty(SuperGetMv("MV_SUBLOTE"))' } }, { }, { }, {|| ALLTRIM(UPPER(X3_WHEN)) == 'CTBA080SB()'} )

AjustaSx3("CT1_AJ_INF",	 	{ { "X3_WHEN", 'FWFldGet("CT1_CLASSE")=="2"' } }, { }, { }, {|| ALLTRIM(X3_WHEN) == "M->CT1_CLASSE=='2'"} )
AjustaSx3("CT1_CTPART",	 	{ { "X3_WHEN", 'FWFldGet("CT1_LCCMPL") == "1"' } }, { }, { }, {|| ALLTRIM(X3_WHEN) == "(M->CT1_LCCMPL == '1')"} )
AjustaSx3("CT1_CTCPAR",	 	{ { "X3_WHEN", 'FWFldGet("CT1_LCCMPL") == "1")' } }, { }, { }, {|| ALLTRIM(X3_WHEN) == "(M->CT1_LCCMPL == '1')"} )

Return
//-------------------------------------------------------------------
/*{Protheus.doc}  AjustaSX3(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)
Filtro 

@author Simone Mie Sato Kakinoana
   
@version P12
@since   27/03/2015
@return  Nil
@obs
*/
//-------------------------------------------------------------------
Static Function AjustaSx3(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)

Local aArea := GetArea(), nIndice, lCondicao

If ValType(aCpoPor) = "C"		// A variavel pode ser passada tambem como string
	aCpoPor := { { "X3_CBOX", aCpoPor } }		// Pois eh convertida para matriz
	aCpoSpa := { { "X3_CBOXSPA", aCpoSpa } }
	aCpoEng := { { "X3_CBOXENG", aCpoEng } }
Endif

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek(cCampo)

If ValType(cCondicao) = "B"
	lCondicao := Eval(cCondicao)
Else
	lCondicao := ! cCondicao $ AllTrim(&(aCpoPor[1][1]))
Endif
If Found() .And. lCondicao
	RecLock("SX3", .F.)
	For nIndice := 1 To Len(aCpoPor)
		Replace &(aCpoPor[nIndice][1]) With aCpoPor[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoSpa)
		Replace &(aCpoSpa[nIndice][1]) With aCpoSpa[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoEng)
		Replace &(aCpoEng[nIndice][1]) With aCpoEng[nIndice][2]
	Next
	MsUnLock()
Endif

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc}  AjustaSX7(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)
Filtro 

@author Totvs
   
@version P12
@since   30/09/2015
@return  .T.
@obs
*/
//-------------------------------------------------------------------
Static Function CtbAtuSX7(cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

Local aArea    := GetArea()
Local aAreaSX7 := SX7->(GetArea())

/* Atualiza dicionario */
If cMode == "1"  /* Atualizo por Empresa */

	If cRelStart >= '006' .and. cRelFinish <= '007'  /* Release de partida menor ou igual '007'*/  
		dbSelectArea("SX7")		
		SX7->(dbSetOrder(1))                        /* X7_CAMPO + X7_SEQUENC */
		If SX7->(DbSeek("CTJ_PERCEN")) 
			RecLock("SX7",.F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIF
		If SX7->(DbSeek("CTJ_QTDDIS")) 
			RecLock("SX7", .F.)
			SX7->(dbDelete())
			SX7->(MsUnlock())
		EndIF
	EndIf
EndIf

RestArea(aAreaSX7)
RestArea(aArea)

Return

//--------------------------------------------------------------------------
/*{Protheus.doc} CTBAtuCTB
Ajuste da tabela CTB campo CTB_CT2FIL este campo foi criado posteriormente
e houve correção no preenchimento para gestao corporativa.

@author Totvs

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002  
@param  cRelFinish - Release de chegada Ex: 005 
@param  cLocaliz   - Localização (país). Ex: BRA 

@version P12.1.17
@since   25/05/2018
*/
//--------------------------------------------------------------------------
Static Function CTBAtuCTB(cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local aSaveArea	:= {}
Local cEmpOri	:= ""
Local cFilOri	:= ""
Local cFilComp	:= ""
Local cModoEmp	:= ""
Local cModoUn	:= ""
Local cModoFil	:= ""
Local lTabExcl	:= .T.

//--------------------------------
// Execucao por grupo de empresas
//--------------------------------
If cMode == "1"

	aSaveArea := GetArea()

	DBSelectArea("CTB")
	CTB->(DBSetOrder(1))
	CTB->(DBGoTop())

	While CTB->(!EOF()) 

		//-------------------------------------------------------------------------
		// Obtem a estrutura de compartilhamento da CT2 no Grupo de Empresa origem
		//-------------------------------------------------------------------------
		If cEmpOri != CTB->CTB_EMPORI

			cEmpOri	:= CTB->CTB_EMPORI

			cModoEmp	:= FWModeAccess("CT2",1,cEmpOri) //Empresa
			cModoUn		:= FWModeAccess("CT2",2,cEmpOri) //Unidade de Negocio
			cModoFil	:= FWModeAccess("CT2",3,cEmpOri) //Filial

			cFilOri		:= ""
			cFilComp	:= ""

			//---------------------------------------------------------------------------------
			// Avalia se a tabela é total ou parcialmente exclusiva, para executar o FWXFilial
			//---------------------------------------------------------------------------------
			lTabExcl :=  "E" $ (cModoEmp+cModoUn+cModoFil)

		EndIf

		//-----------------------------------------------------------------------
		// Obtem a filial da empresa origem já tratada conforme compartilhamento
		//-----------------------------------------------------------------------
		If lTabExcl .And. cFilOri != CTB->CTB_FILORI
			
			cFilOri := CTB->CTB_FILORI
			
			cFilComp := FWXFilial("CT2",cFilOri,cModoEmp,cModoUn,cModoFil)
		EndIf

		//-----------------------------
		// Atualiza o campo CTB_CT2FIL
		//-----------------------------
		If cFilComp != CTB->CTB_CT2FIL
			RecLock("CTB",.F.)
			CTB->CTB_CT2FIL := cFilComp
			CTB->(MSUnlock())
		EndIf

	CTB->(DBSkip())
	EndDo

	RestArea(aSaveArea)

EndIf

Return