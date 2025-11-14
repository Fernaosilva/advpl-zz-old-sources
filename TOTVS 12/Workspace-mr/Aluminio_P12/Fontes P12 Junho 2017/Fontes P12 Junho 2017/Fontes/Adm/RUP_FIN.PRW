#Include 'Protheus.ch'

//------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_FIN()

Funções de compatibilização e/ou conversão de dados para as tabelas do sistema.

@sample		RUP_FIN("12", "2", "003", "005", "BRA")

@param		cVersion	- Versão do Protheus 
@param		cMode		- Modo de execução		- "1" = Por grupo de empresas / "2" =Por grupo de empresas + filial (filial completa)
@param		cRelStart	- Release de partida	- (Este seria o Release no qual o cliente está)
@param		cRelFinish	- Release de chegada	- (Este seria o Release ao final da atualização)
@param		cLocaliz	- Localização (país)	- Ex. "BRA"

@return		Nil

@author	Caique Bispo Ferreira
@since		12/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function RUP_FIN(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aArqUpd  := {}
Local nTam		 := 0
Local nX		 := 0

// Atualiza dicionario
If cRelFinish <= "006"

	SX3->(dbSetOrder(2)) // X3_CAMPO

	nTam := TamSX3("E5_HISTOR")[1]
	
	If SX3->(DbSeek("FK5_HISTOR")) 
		RecLock("SX3")
		Replace X3_TAMANHO With nTam
		MsUnlock()
		aAdd(	aArqUpd, "FK5")
	EndIF
	
	If SX3->(DbSeek("FK1_HISTOR")) 
		RecLock("SX3")
		Replace X3_TAMANHO With nTam
		MsUnlock()
		aAdd(	aArqUpd, "FK1")
	EndIF
	
	If SX3->(DbSeek("FK2_HISTOR")) 
		RecLock("SX3")
		Replace X3_TAMANHO With nTam
		MsUnlock()
		aAdd(	aArqUpd, "FK2")
	EndIF
	
	If SX3->(DbSeek("FK6_HISTOR"))
		RecLock("SX3")
		Replace X3_TAMANHO With nTam
		MsUnlock()
		aAdd(	aArqUpd, "FK6")
	EndIF
	
	If cLocaliz == "BRA"
		If SX3->(DbSeek("EL_TIPODOC")) 
			RecLock("SX3")
			Replace X3_VALID With 'pertence(MVCHEQUE+"|EF|TF|CC|DC")' 
			MsUnlock()
		EndIF
	EndIf

EndIf

//Corrige ordem dos campos do SIAFI
FINAtuSx3()

//Corrige os titulos dos campos da tabela de complemento do titulo
If cMode == "1" .and. cLocaliz == "BRA"
	FINATUTit()
EndIf	

If Len(aArqUpd) > 0
	For nX:=1 to Len(aArqUpd)
		DbSelectArea(aArqUpd[nX])
		&(aArqUpd[nX])->(DbCloseArea())
		X31UpdTable( aArqUpd[nX] )
	Next nX
EndIF
RestArea(aAreaSX3)
RestArea(aArea)

If cMode == "1" .and. cLocaliz == "BRA" .and. cRelFinish >= "007"
	FINAtuSX6()
EndIf	

//Atualiza relacionamentos entre tabelas
If cMode == "1"
	FINAtuSX9( cLocaliz )
Endif

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc}  FINAtuSx3()
Filtro 

@author Alvaro Camillo Neto
   
@version P12
@since   27/03/2015
@return  Nil
@obs
/*/
//-------------------------------------------------------------------
Static Function FINAtuSx3()

AjustaSx3("FV6_FILIAL",	 	{ { "X3_ORDEM", '01' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_ITEM",	 	{ { "X3_ORDEM", '02' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_FAVORE",	 	{ { "X3_ORDEM", '03' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_LOJA",	 	{ { "X3_ORDEM", '04' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_NFAVOR",	 	{ { "X3_ORDEM", '05' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_TIPO",	 	{ { "X3_ORDEM", '06' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_CGC",	 		{ { "X3_ORDEM", '07' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_VLREAL",	 	{ { "X3_ORDEM", '08' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_CODPRO",	 	{ { "X3_ORDEM", '09' } }, { }, { }, {|| .T.} )
AjustaSx3("FV6_VALOR",		{ { "X3_ORDEM", '10' } }, { }, { }, {|| .T.} )


AjustaSx3("FVE_FILIAL",	 	{ { "X3_ORDEM", '01' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_CODPRO",	 	{ { "X3_ORDEM", '02' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_ITEM",	 	{ { "X3_ORDEM", '03' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_SITUAC",	 	{ { "X3_ORDEM", '04' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_FORNEC",	 	{ { "X3_ORDEM", '05' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_LOJA",	 	{ { "X3_ORDEM", '06' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_NFORNE",	 	{ { "X3_ORDEM", '07' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_TIPO",	 	{ { "X3_ORDEM", '08' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_CGC"	,	 	{ { "X3_ORDEM", '09' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_VLRINS",	 	{ { "X3_ORDEM", '10' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_VLROEN",	 	{ { "X3_ORDEM", '11' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_VLRACR",	 	{ { "X3_ORDEM", '12' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_ITETAB",	 	{ { "X3_ORDEM", '13' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_BSCALC",	 	{ { "X3_ORDEM", '14' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_VLRMUL",	 	{ { "X3_ORDEM", '15' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_VLRJUR",	 	{ { "X3_ORDEM", '16' } }, { }, { }, {|| .T.} )
AjustaSx3("FVE_TABREL",	 	{ { "X3_ORDEM", '17' } }, { }, { }, {|| .T.} )

AjustaSx3("FV5_FILIAL",	 	{ { "X3_ORDEM", '01' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_ITEM  ",	 	{ { "X3_ORDEM", '02' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_NEMPE ",	 	{ { "X3_ORDEM", '03' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_SUBEMP",	 	{ { "X3_ORDEM", '04' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_ITEMP",	 	{ { "X3_ORDEM", '05' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_FONREC",	 	{ { "X3_ORDEM", '06' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_NFONRE",	 	{ { "X3_ORDEM", '07' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_RPLIQU",	 	{ { "X3_ORDEM", '08' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_EVALOR",	 	{ { "X3_ORDEM", '09' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_CODPRO",	 	{ { "X3_ORDEM", '10' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_SITUAC",		{ { "X3_ORDEM", '11' } }, { }, { }, {|| .T.} )
AjustaSx3("FV5_ITEFV2",		{ { "X3_ORDEM", '12' } }, { }, { }, {|| .T.} )


Return

//-------------------------------------------------------------------
/*/{Protheus.doc}  FINAtuTit()
Filtro 

@author Karen Yoshie Honda
   
@version P12.1.17
@since   12/06/2017
@return  Nil
@obs
/*/
//-------------------------------------------------------------------
Static Function FINAtuTit()

AjustaSx3("FKE_IDFKE",	 	{ { "X3_TITULO", 'Código' }, { "X3_DESCRIC", 'Cod. complemento imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_DESCR",	 	{ { "X3_TITULO", 'Descrição' }, { "X3_DESCRIC", 'Desc. Complemento imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_TPIMP",	 	{ { "X3_TITULO", 'Tipo Imposto' }, { "X3_DESCRIC", 'Tipo do Imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_DEDACR",	 	{ { "X3_TITULO", 'Ação' }, { "X3_DESCRIC", 'Deduz ou Adic. ao Imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_APLICA",	 	{ { "X3_TITULO", 'Aplicação' }, { "X3_DESCRIC", 'Ap.regra na base ou valor' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_CARTEI",	 	{ { "X3_TITULO", 'Carteira' }, { "X3_DESCRIC", 'Regra valida p/ carteira' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_TPATRB",	 	{ { "X3_TITULO", 'Tipo Ação' }, { "X3_DESCRIC", 'Tipo ação do complem. imp' } }, { }, { }, {|| .T.} )
AjustaSx3("FKE_DESATR",	 	{ { "X3_TITULO", 'Descr.Compl' }, { "X3_DESCRIC", 'Descrição complemento' } }, { }, { }, {|| .T.} )


AjustaSx3("FKF_CPRB",	 	{ { "X3_TITULO", 'Ret. CPRB' }, { "X3_DESCRIC", 'Indicativo Retenção CPRB' } }, { }, { }, {|| .T.} )
AjustaSx3("FKF_CNAE",	 	{ { "X3_TITULO", 'CNAE' }, { "X3_DESCRIC", 'Código atividade econômic' } }, { }, { }, {|| .T.} )
AjustaSx3("FKF_TPREPA",	 	{ { "X3_TITULO", 'Tp. Repasse' }, { "X3_DESCRIC", 'Tipo de Repasse' } }, { }, { }, {|| .T.} )
AjustaSx3("FKF_INDSUS",	 	{ { "X3_TITULO", 'Susp. INSS' }, { "X3_DESCRIC", 'Ind.Exigibilidade Suspens' } }, { }, { }, {|| .T.} )
AjustaSx3("FKF_INDDEC",	 	{ { "X3_TITULO", 'Ind 13o. Sal' }, { "X3_DESCRIC", 'Indicativo de 13o Salário' } }, { }, { }, {|| .T.} )
AjustaSx3("FKF_TPSERV",	 	{ { "X3_TITULO", 'Tipo serviço' }, { "X3_DESCRIC", 'Classif tipo de serviço' } }, { }, { }, {|| .T.} )
AjustaSx3("FKF_CNO",	 		{ { "X3_TITULO", 'Cod. CNO' }, { "X3_DESCRIC", 'Código do CNO' } }, { }, { }, {|| .T.} )

AjustaSx3("FKG_IDFKE",	 	{ { "X3_TITULO", 'Código' }, { "X3_DESCRIC", 'Cod. complemento imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_TPIMP",	 	{ { "X3_TITULO", 'Tipo Imposto' }, { "X3_DESCRIC", 'Tipo do Imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_DEDACR",	 	{ { "X3_TITULO", 'Ação' }, { "X3_DESCRIC", 'Deduz ou Adic. ao Imposto' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_APLICA",	 	{ { "X3_TITULO", 'Aplicação' }, { "X3_DESCRIC", 'Ap.regra na base ou valor' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_TPATRB",	 	{ { "X3_TITULO", 'Tipo Ação' }, { "X3_DESCRIC", 'Tipo ação do complem. imp' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_DESATR",	 	{ { "X3_TITULO", 'Descr.Compl' }, { "X3_DESCRIC", 'Descrição complemento' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_DESCR",	 	{ { "X3_TITULO", 'Descrição' }, { "X3_DESCRIC", 'Descrição' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_VALOR",	 	{ { "X3_TITULO", 'Valor' }, { "X3_DESCRIC", 'Valor de dedução/adição' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_NUMPRO", 		{ { "X3_TITULO", 'Processo Jud' }, { "X3_DESCRIC", 'Numero Processo Judicial' } }, { }, { }, {|| .T.} )
AjustaSx3("FKG_TPPROC", 		{ { "X3_TITULO", 'Tipo Process' }, { "X3_DESCRIC", 'Tipo Processo' } }, { }, { }, {|| .T.} )

Return 
//-------------------------------------------------------------------
/*/{Protheus.doc}  AjustaSX3(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)
Filtro 

@author Alvaro Camillo Neto
   
@version P12
@since   27/03/2015
@return  Nil
@obs
/*/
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

/*/{Protheus.doc}  FinAtuSX6()
Atualiza Valid do SX6

@author Karen Honda
   
@version P12.1.7
@since   05/08/2016
@return  Nil
@obs
/*/
//-------------------------------------------------------------------
Static Function FinAtuSX6()
Local nTamFil := 0
dbSelectArea("SX6")
dbSetOrder(1)
nTamFil := Len(SX6->X6_FIL)
//colocado validaao nos parametros MV_ISS,MV_IRF,MV_INSS para que o mesmo retorne caracter na macro execução
If SX6->(dbSeek(SPACE(nTamFil)+"MV_ISS")) .and. Empty(SX6->X6_VALID) 
	RecLock("SX6",.F.)	
	SX6->X6_VALID:= 'ValParFin(X6_CONTEUD, X6_CONTSPA, X6_CONTENG)'
	SX6->(MsUnlock())
Endif

If SX6->(dbSeek(SPACE(nTamFil)+"MV_IRF")) .and. Empty(SX6->X6_VALID) 
	RecLock("SX6",.F.)	
	SX6->X6_VALID:= 'ValParFin(X6_CONTEUD, X6_CONTSPA, X6_CONTENG)'
	SX6->(MsUnlock())
Endif

If SX6->(dbSeek(SPACE(nTamFil)+"MV_INSS")) .and. Empty(SX6->X6_VALID) 
	RecLock("SX6",.F.)	
	SX6->X6_VALID:= 'ValParFin(X6_CONTEUD, X6_CONTSPA, X6_CONTENG)'
	SX6->(MsUnlock())
Endif

Return 

/*/{Protheus.doc} FINAtuSX9()
Atualiza relacionamentos entre tabelas

@author Pedro Alencar
@version P12.1.17
@since 23/06/2017
@return Nil
/*/
Static Function FINAtuSX9( cLocaliz )
	
	//Caso não seja argentina, exclui o relacionamento do campo FB_NATUREZ com a SED, pois esse campo só existe na Argentina (em bases migradas da 11 o campo e relacionamento era ALL, por isso precisa desse ajuste)
	If cLocaliz <> "ARG"
		SX9->( dbSetOrder( 2 ) ) //X9_CDOM+X9_DOM
		If SX9->( DbSeek( "SFB" + "SED" ) )
			While SX9->( !EOF() .AND. X9_CDOM == "SFB" .AND. X9_DOM == "SED" )
				If AllTrim( SX9->X9_EXPCDOM ) == "FB_NATUREZ"
					RecLock( "SX9", .F. )
					SX9->( dbDelete() )
					SX9->( MsUnlock() )
					Exit
				EndIf
				SX9->( dbSkip() )
			EndDo
		Endif
	Endif
	
Return Nil