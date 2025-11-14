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

AjustaSx3("CQC_DATA",	 	{ { "X3_BROWSE", 'S' } }, { }, { }, {|| X3_BROWSE == 'N'} )

AjustaSx3("CQC_DESCR",	 	{ { "X3_BROWSE", 'S' } }, { }, { }, {|| X3_BROWSE == 'N'} )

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

