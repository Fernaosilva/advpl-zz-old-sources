#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA203I.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203I
Rotina para calcular o numero da fatura na geracao
e geral

@Params    cTpNum  Char  Tipo de fatura:
							FT - Fatura
							MF - Minuta de Fatura
							MP - Minuta de Pre-Fatura
							MS - Minuta de Sócio

cCodEscr    Char  Cod do Escritorio
cCodMoeda   Char  Cod da Moeda da Fatura
lHonor       Bool  Possui honorarios?
lDesp        Bool  Possui despesas?
cMsgProc    Char  Mensagem para barra de progresso
dDtEmiss    Date  Data de emissão da Fatura

@Return    aNumFat	aNumFat[1]: .T. ou .F. para o numero da fatura;
						aNumFat[2]: função JURA203I ou chave do tipo de numeração em caso de falha

@author Luciano Pereira dos Santos
@since 14/09/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203I( cTpNum, cCodEscr, cCodMoeda, lHonor, lDesp, cMsgProc, dDtEmiss)
//Parametros
Local lMV_JDFTINT := GetMv( "MV_JDFTINT", Nil, .F.                ) // Diferenciar Numeração de Faturas Internacionais? - Padrão .F.
Local lMV_JDFTHON := GetMv( "MV_JDFTHON", Nil, .F.                ) // Diferenciar Numeração de Faturas de Honorários? - Padrão .F.
Local lMV_JDFTDES := GetMv( "MV_JDFTDES", Nil, .F.                ) // Diferenciar Numeração de Faturas de Despesas? - Padrão .F.
Local cMV_JMOENAC := GetMv( "MV_JMOENAC", Nil, "01"               ) // Moeda Nacional
Local cMV_JNFTINT := GetMv( "MV_JNFTINT", Nil, CriaVar("NXA_COD",.F.) ) // Numeração Diferenciada para Faturas Internacionais
Local cMV_JNFTHON := GetMv( "MV_JNFTHON", Nil, CriaVar("NXA_COD",.F.) ) // Numeração Diferenciada para Faturas de Honorários
Local cMV_JNTDES  := GetMv( "MV_JNTDES" , Nil, CriaVar("NXA_COD",.F.) ) // Numeração Diferenciada para Faturas de Despesas

Local lFatIntl   := (cCodMoeda <> cMV_JMOENAC)
Local nTamCod    := TamSX3("NXA_COD")[1]
Local cNumFat    := ''

Local lRegraInt  := .F. //Usa Regra de Fat Internacional
Local lRegraHon  := .F. //Usa Regra de Fat Honorarios
Local lRegraDsp  := .F. //Usa Regra de Fat Despesas

Local lGetNext   := .T.
Local cFlagSXE   := ""
Local aNumFat    := {.T., "JURA203I" }

Local lCode      := .F.

Local cMaxRange  := '' //Número máximo do range da emissão de fatura.
Local lLog       := File('numfat.pfs') //Ativa o log atraves da criação do arquivo numfat.pfs na pasta system

//Privates utilizadas na rotina J203CriaSXE para inicializacao do controle de numeracao
Private cCodMin  := ""
Private cCodMax  := ""
Private aRegra   := {}

ProcRegua( 0 )
IncProc()
IncProc()
IncProc()
IncProc()
IncProc()

While !(lCode := MayIUseCode("JURA203I"))
	Sleep(1000)
EndDo

cCodMin := ""
cCodMax := ""

If cTpNum == "FT"

	If !Empty(cMV_JNFTINT)
		cMV_JNFTINT := StrZero(Val(cMV_JNFTINT),nTamCod)
	EndIf
	If !Empty(cMV_JNFTHON)
		cMV_JNFTHON := StrZero(Val(cMV_JNFTHON),nTamCod)
	EndIf
	If !Empty(cMV_JNTDES)
		cMV_JNTDES  := StrZero(Val(cMV_JNTDES), nTamCod)
	EndIf

	lRegraInt := (lMV_JDFTINT .And. !Empty(cMV_JNFTINT))
	lRegraHon := (lMV_JDFTHON .And. !Empty(cMV_JNFTHON))
	lRegraDsp := (lMV_JDFTDES .And. !Empty(cMV_JNTDES ))

	If     !lRegraInt .And. !lRegraHon .And. !lRegraDsp //Não existe numeração diferenciada

		// "JURNFT"
		// |------------------|

		aRegra    := { .F., .F., .F., .F., cMV_JMOENAC}
		cCodMin   := StrZero(1,nTamCod)
		cCodMax   := Replicate("9",nTamCod)

		cFlagSXE  := "JURNFT"

	ElseIf  lRegraInt .And. !lRegraHon .And. !lRegraDsp //Numeração de faturas internacionais diferente

		// "JURNFT"           "JURNFTINT"
		// |------------------|

		aRegra    := { .F., .F., lRegraInt, lFatIntl, cMV_JMOENAC}

		If lFatIntl //Internacional
			cFlagSXE  := "JURNFTINT"
			cCodMin   := cMV_JNFTINT
			cCodMax   := Replicate("9",nTamCod)
		Else //Nacional
			cFlagSXE  := "JURNFT"
			cCodMin   := StrZero(1,nTamCod)
			cCodMax   := cMV_JNFTINT
		EndIf

	ElseIf  !lRegraInt .And. !lRegraHon .And. lRegraDsp //Diferença na numeração de faturas de despesas

		// "JURNFTHONDES"     "JURNFTDES"
		// |------------------|

		aRegra    := { lHonor, lDesp, .F., .F., cMV_JMOENAC}

		If lHonor //Hon ou Hon+Des
			cFlagSXE  := "JURNFTHONDES"
			cCodMin   := StrZero(1,nTamCod)
			cCodMax   := cMV_JNTDES
		Else //Des
			cFlagSXE  := "JURNFTDES"
			cCodMin   := cMV_JNTDES
			cCodMax   := Replicate("9",nTamCod)
		EndIf

	ElseIf !lRegraInt .And. lRegraHon .And. !lRegraDsp //Diferença na numeração de faturas de honorários ou honorários e despesas juntos

		// "JURNFTDES"        "JURNFTHONDES"
		// |------------------|

		aRegra    := { lHonor, lDesp, .F., .F., cMV_JMOENAC}

		If lHonor //Hon ou Hon+Des
			cFlagSXE  := "JURNFTHONDES"
			cCodMin   := cMV_JNFTHON
			cCodMax   := Replicate("9",nTamCod)
		Else //Des
			cFlagSXE  := "JURNFTDES"
			cCodMin   := StrZero(1,nTamCod)
			cCodMax   := cMV_JNFTHON
		EndIf

	ElseIf !lRegraInt .And. lRegraHon .And. lRegraDsp //Diferença na numeração de faturas de (honorários ou honorários e despesas juntos) e somente de despesas

		//                    "JURNFTHONDES"     "JURNFTDES"    (cMV_JNTDES > cMV_JNFTHON)
		// |------------------|------------------|
		//                    "JURNFTDES"        "JURNFTHONDES" (cMV_JNTDES < cMV_JNFTHON)

		aRegra    := { lHonor, lDesp, .F., .F., cMV_JMOENAC}

		If lHonor //Hon ou Hon+Des
			cFlagSXE  := "JURNFTHONDES"
			cCodMin   := cMV_JNFTHON
			cCodMax   := IIf(cMV_JNTDES > cMV_JNFTHON, cMV_JNTDES, Replicate("9",nTamCod) )
		Else //Des
			cFlagSXE  := "JURNFTDES"
			cCodMin   := cMV_JNTDES
			cCodMax   := IIf(cMV_JNTDES < cMV_JNFTHON, cMV_JNFTHON, Replicate("9",nTamCod) )
		EndIf

	ElseIf  lRegraInt .And. !lRegraHon .And. lRegraDsp //Diferença na numeração de faturas internacionais e de despesas

		// "JURNFTHONDES"     "JURNFTDES"        "JURNFTINTHONDES"  "JURNFTINTDES" (cMV_JNTDES < cMV_JNFTINT)
		// |------------------|------------------|------------------|
		// "JURNFTHONDES"     "JURNFTINTHONDES"  "JURNFTDES"        "JURNFTINTDES" (cMV_JNTDES > cMV_JNFTINT)

		aRegra    := { lHonor, lDesp, lRegraInt, lFatIntl, cMV_JMOENAC}

		If (!lFatIntl .and. lHonor) //Nacional de Hon ou Hon+Des (1º)
			cFlagSXE  := "JURNFTHONDES"
			cCodMin   := StrZero(1,nTamCod)
			cCodMax   := IIf(cMV_JNTDES < cMV_JNFTINT, cMV_JNTDES, cMV_JNFTINT) //Max do menor dos paramentros
		EndIf
		//determina o meio da numeração (2º e 3º posisões)
		If (cMV_JNTDES < cMV_JNFTINT)
			If (!lFatIntl .and. !lHonor) //Nacional de Des (2º)
				cFlagSXE  := "JURNFTDES"
				cCodMin   := cMV_JNTDES
				cCodMax   := cMV_JNFTINT
			EndIf

			If (lFatIntl .and. lHonor)
				cFlagSXE  := "JURNFTINTHONDES" //Internacional de Des (3º)
				cCodMin   := cMV_JNFTINT
				cCodMax   := StrZero(Val(cMV_JNFTINT)+ Val(cMV_JNTDES), nTamCod)
			EndIf

		Else
			If (!lFatIntl .and. !lHonor) //Nacional de Des (3º)
				cFlagSXE  := "JURNFTDES"
				cCodMin   := cMV_JNTDES
				cCodMax   := StrZero(Val(cMV_JNFTINT)+ Val(cMV_JNTDES), nTamCod)
			EndIf

			If (lFatIntl .and. lHonor)
				cFlagSXE  := "JURNFTINTHONDES" //Internacional de Des (2º)
				cCodMin   := cMV_JNFTINT
				cCodMax   := cMV_JNTDES
			EndIf

		EndIf

		If (lFatIntl .and. !lHonor) //Internacional de Des (4º)
			cFlagSXE  := "JURNFTINTDES"
			cCodMin   := StrZero(Val(cMV_JNFTINT)+ Val(cMV_JNTDES), nTamCod)
			cCodMax   := Replicate("9",nTamCod)
		EndIf

	ElseIf lRegraInt .And. lRegraHon .And. !lRegraDsp //Diferença na numeração de faturas internacionais e de honorários ou honorários e despesas juntos

		// "JURNFTDES"        "JURNFTHONDES"     "JURNFTINTDES"     "JURNFTINTHONDES" (cMV_JNFTHON < cMV_JNFTINT)
		// |------------------|------------------|------------------|
		// "JURNFTDES"        "JURNFTINTDES"     "JURNFTHONDES"     "JURNFTINTHONDES" (cMV_JNFTHON > cMV_JNFTINT)

		aRegra    := { lHonor, lDesp, lRegraInt, lFatIntl, cMV_JMOENAC}

		If (!lFatIntl .and. !lHonor) //Nacional de Des (1º)
			cFlagSXE  := "JURNFTDES"
			cCodMin   := StrZero(1,nTamCod)
			cCodMax   := IIf(cMV_JNFTHON < cMV_JNFTINT, cMV_JNFTHON, cMV_JNFTINT) //Max do menor dos paramentros
		EndIf
		//determina o meio da numeração (2º e 3º posisões)
		If (cMV_JNFTHON < cMV_JNFTINT)
			If (!lFatIntl .and. lHonor) //Nacional de Hon ou Hon+Des  (2º)
				cFlagSXE  := "JURNFTHONDES"
				cCodMin   := cMV_JNFTHON
				cCodMax   := cMV_JNFTINT
			EndIf

			If (lFatIntl .and. !lHonor)
				cFlagSXE  := "JURNFTINTDES" //Internacional de Des (3º)
				cCodMin   := cMV_JNFTINT
				cCodMax   := StrZero(Val(cMV_JNFTINT)+ Val(cMV_JNFTHON), nTamCod)
			EndIf

		Else
			If (!lFatIntl .and. lHonor) //Nacional de Hon ou Hon+Des (3º)
				cFlagSXE  := "JURNFTHONDES"
				cCodMin   := cMV_JNFTHON
				cCodMax   := StrZero(Val(cMV_JNFTINT)+ Val(cMV_JNFTHON), nTamCod)
			EndIf

			If (lFatIntl .and. !lHonor)
				cFlagSXE  := "JURNFTINTDES" //Internacional de Des (2º)
				cCodMin   := cMV_JNFTINT
				cCodMax   := cMV_JNFTHON
			EndIf

		EndIf

		If (lFatIntl .and. lHonor) //Internacional de Hon ou Hon+Des  (4º)
			cFlagSXE  := "JURNFTINTHONDES"
			cCodMin   := StrZero(Val(cMV_JNFTINT)+ Val(cMV_JNFTHON), nTamCod)
			cCodMax   := Replicate("9",nTamCod)
		EndIf

	ElseIf lRegraInt .And. lRegraHon .And. lRegraDsp //"Erro na configuração dos parametros de numeração de fatura."

		aNumFat  := {.F., STR0001 } //"Erro na configuração dos parametros de numeração de fatura. Somente dois paramentros de numeração pode ser habilitados ao mesmo tempo."
		Return aNumFat

	EndIf

	If lLog
		J203ILog('',cTpNum,cCodEscr,cCodMoeda,lHonor,lDesp,lFatIntl,cCodMin,cCodMax,cFlagSXE,dDtEmiss)
	EndIf

	cMaxRange := Replicate("9",nTamCod)

	While lGetNext

		cNumFat := GetSXEnum("NXA","NXA_COD",xFilial("NXA")+cCodEscr+cFlagSXE)

		If (cNumFat > cMaxRange) //Se o número da fatura é maior que o range máximo numérico, então contém letras (pode ser uma minuta ou extrapolou a numeração)
			aNumFat := {.F., I18N(STR0002 , {cCodMax, cCodEscr+cFlagSXE})} //"Erro no controle de numeração da fatura. Verifique o controle de numeração para chave '#2'."
			Exit
		EndIf

		lGetNext := J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss, aRegra, cCodMin, cCodMax)

		If lGetNext
			If cNumFat > cCodMax // Validação para o limite do intervalo da numeração de fatura
				aNumFat := {.F., I18N(STR0003 , {cCodMax, cCodEscr+cFlagSXE}) } //"A numeração máxima de #1 foi atingida. Verifique os parametros e o controle de numeração para chave '#2'."
				Exit
			Else
				ConfirmSX8() //Confirma para não deixar no controle de numeração, números pendentes
			EndIf
		EndIf

	EndDo

	If aNumFat[1]
		aNumFat := {.T., cNumFat}
	EndIf

ElseIf (cTpNum $ "MF|MP|MS") // Numeracao de Minuta de (Pre) Fatura

	// "JURNMF"                     "JURNMP"                     "JURNMS"
	// |------------------|         |------------------|         |------------------|

	aRegra   := {.F., .F., .F., .F., cMV_JMOENAC }
	cCodMin  := cTpNum + StrZero(1, nTamCod-Len(cTpNum) )
	cCodMax  := cTpNum + Replicate("9",nTamCod-Len(cTpNum))
	cFlagSXE := "JURN"+cTpNum

	If lLog
		J203ILog('',cTpNum,cCodEscr,cCodMoeda,lHonor,lDesp,lFatIntl,cCodMin,cCodMax,cFlagSXE,dDtEmiss)
	EndIf

	While lGetNext

		cNumFat := GetSXEnum("NXA","NXA_COD",xFilial("NXA") + cCodEscr + cFlagSXE)

		// Adiciona o prefixo de minuta
		If !(substr(cNumFat,1,2) $ cTpNum)
			cNumFat := cTpNum + StrZero(val(cNumFat), nTamCod-Len(cTpNum) )
		EndIf

		lGetNext := J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss, aRegra, cCodMin, cCodMax)

		If lGetNext
			ConfirmSX8()
		EndIf
	EndDo

	aNumFat := {.T., cNumFat}

EndIf

If lLog
	J203ILog(cNumFat)
EndIf

Leave1Code("JURA203I")

Return aNumFat


//-------------------------------------------------------------------
/*/{Protheus.doc} J203TemNXA()
Funcao para verificar se o numero de fatura já esta sendo utilizado no banco,
e se resepeitas as regras de exeção de numeração.

@Param     cCodEscr  Código do escritório da Fatura
@Param     cNumFat   Código de fatura a ser testado
@Param     cTpNum    Tipo de fatura: Ex: FT -fatura; MF -Minuta de fatura; etc...
@Param     dDtEmiss  Data e emissão da fatura
@Param     aRegra    Array com as regras de numeração de fatura
			aRegra[1] .T. se tem honorários ou honorarios mais despesas
			aRegra[2] .T. se tem somente despesas
			aRegra[3] .T. se é fatura internacional
			aRegra[4] Moeda Nacional (paramentro MV_JMOENAC)
@Param     	cCodMin   Numeração minima da fatura
@Param     	cCodMax   Numeração maxima da fatura

@Return    lRet   .T. O número de fatura não contemplou alguma das regras de numeração;
					.F. O numero pode ser utilizado

@author Luciano Pereira dos Santos.
@since 11/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203TemNXA(cCodEscr, cNumFat, cTpNum, dDtEmiss, aRegra, cCodMin, cCodMax)
Local lRet      := .F.
Local cPrefixo  := PadR(SuperGetMV('MV_JPREFAT',,'PFS'), TamSX3('E1_PREFIXO')[1] )
Local aArea     := GetArea()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local cFilSE1   := ""
Local aExecFt   := {}
Local cExcIni   := ""
Local cExcFim   := ""
Local lFathon   := .F.
Local lFatDes   := .F.
Local lDifInt   := .F.
Local lFatInt   := .F.


Default aRegra  := {}

//Verifica o intervalo de numeração
lRet := (cNumFat < cCodMin .Or. cNumFat >= cCodMax)

If lRet //O número de fatura sendo menor que o do parametro, a rotina pai testa se maior
	IncProc(STR0010 + cNumFat+ " / "+cCodMin ) //#"Validando numeração inicial da fatura: "
EndIf

If !lRet //Verifica se existe fatura emitida com a nuemração
	NXA->(dbSetOrder(1))
	lRet := NXA->(dbSeek(xFilial('NXA') + cCodEscr + cNumFat))

	If lRet
		IncProc( I18N(STR0004,{Iif(cTpNum=="FT",STR0008,STR0009),cCodEscr+cNumFat})) //#"Localizando um número de #1 válido: '#2'" ##fatura ###minuta
	EndIf
EndIf

If cTpNum == "FT"

	If !lRet //Verificação quanto a execção de numeração
		aExecFt := J203IExcFt(cCodEscr,cNumFat,.T.)
		cExcIni := aExecFt[1]
		cExcFim := aExecFt[2]
		lRet    := aExecFt[4]

		If lRet
			IncProc(STR0005 +cNumFat+ " / "+cExcFim ) //#"Validando intervalo de exceção: "
		EndIf
	EndIf

	If !lRet //Verifica se exite titulo gerados para esse numero de fatura
		cFilSE1 := JurGetDados('NS7',1,xFilial('NS7')+cCodEscr,'NS7_CFILIA' )
		SE1->(dbSetOrder(1))
		lRet := SE1->(dbSeek(cFilSE1 + cPrefixo + cNumFat))

		If lRet
			IncProc(STR0006 +"'"+cFilSE1+cPrefixo+cNumFat+"'") //#"Localizando um número de título válido: "
		EndIf
	EndIf

EndIf

If !lRet //Verificação contra aproveitamento de lacunas

	cQuery := " Select NXA.R_E_C_N_O_ EXISTE"
	cQuery +=        " From " + RetSqlName("NXA") + " NXA"
	cQuery +=          " Where NXA.NXA_FILIAL = '" + xFilial('NXA') + "'"
	cQuery +=            " and NXA.NXA_CESCR = '" + cCodEscr + "'"
	cQuery +=            " and NXA.NXA_TIPO = '" + PadR( cTpNum , TamSX3("NXA_TIPO")[1] ) + "'"
	cQuery +=            " and NXA.NXA_DTEMI < '" + DtoS(dDtEmiss) + "'"
	cQuery +=            " and NXA.NXA_COD > '" + cNumFat + "'"
	If cTpNum == "FT"
		//Regra de numeração
		If !Empty(aRegra)
			lFathon := aRegra[1]
			lFatDes := aRegra[2]
			lDifInt := aRegra[3]
			lFatInt := aRegra[4]
			cMoeNat := aRegra[5]
		EndIf

		//Regra de diferenciação de numeração de honorarios e despesas
		If lFathon
			cQuery +=   " and NXA.NXA_VLFATH > 0" //Hon ou Hon+Desp
		ElseIf lFatDes
			cQuery +=   " and NXA.NXA_VLFATD > 0 and NXA.NXA_VLFATH = 0" // só Desp
		EndIf

		// Regra da diferenciação de Internacional / Nacional
		If lDifInt
			cQuery +=   " and NXA.NXA_CMOEDA " + Iif(lFatInt,'<>', '=')+ " '" + cMoeNat + "'" // Internacional / Nacional
		EndIf

		//Desconsidera as fatura da exceção de numeração de fatura
		If !Empty(cExcIni) .And. !Empty(cExcFim)
			cQuery +=   " and (NXA.NXA_COD < '" + cExcIni + "' or NXA.NXA_COD > '" + cExcFim  + "')"
		EndIf
	EndIf

	cQuery +=           " and NXA.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

	lRet := !(cAliasQry)->(Eof())

	(cAliasQry)->( dbCloseArea() )

	If lRet
		IncProc(I18N(STR0007,{Iif(cTpNum=="FT",STR0008,STR0009),cCodEscr+cNumFat})) //#"Localizando número de #1 diponível: '#2'"  ##fatura ###minuta
	EndIf

EndIf

RestArea(aArea)


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203CriaSXE
Funcao para calculo da numeracao das faturas quando o SXE estiver
zerado

@Param  PARAMIXB      Array com as informações da rotina CriaSXE, fonte MATXATU.PRX
         PARAMIXB[1]  Alias da tabela
         PARAMIXB[2]  Campo da tabela para numeração
         PARAMIXB[3]  Chave do controle de numeração

@Return cNextNum Proximo Numero de Fatura

@author Daniel Magalhaes
@since 01/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203CriaSXE(ParamIXB)
Local cAlias   := ""
Local cCampo   := ""
Local cChave   := ""

Local cNextNum := Nil

Local cIniNum  := ""
Local cFimNum  := ""

Local cQuery   := ""
Local cFilNXA  := ""
Local cEscrit  := ""

Local lFathon  := .F.
Local lFatDes  := .F.
Local lDifInt  := .F.
Local lFatInt  := .F.

Local cMoeNat  := ""

Local aExecFt  := {}
Local cExcIni  := ""
Local cExcFim  := ""

Local cAliasQr := GetNextAlias()

Default ParamIXB := {}

If Len(ParamIXB) == 0
	Return nil
EndIf

cAlias := ParamIXB[1]
cCampo := ParamIXB[2]
cChave := ParamIXB[3]

SetPrvt("cCodMin")
SetPrvt("cCodMax")
SetPrvt("aRegra" )

If cAlias == "NXA" .And. cCampo == "NXA_COD"

	cFilNXA := xFilial('NXA')
	cEscrit := SubStr(cChave,Len(cFilNXA)+1,TamSX3("NXA_CESCR")[1])

	If "JURNFT" $ cChave //Faturas

		//Variaveis Private da JURA203I
		If ValType(cCodMin) == "C"
			cIniNum := cCodMin
		EndIf

		If ValType(cCodMax) == "C"
			cFimNum := cCodMax
		EndIf

		If ValType(aRegra)  == "A"
			lFathon := aRegra[1]
			lFatDes := aRegra[2]
			lDifInt := aRegra[3]
			lFatInt := aRegra[4]
			cMoeNat := aRegra[5]
		EndIf

		aExecFt  := J203IExcFt(cEscrit)
		cExcIni  := aExecFt[1]
		cExcFim  := aExecFt[2]

		cQuery := " select max(NXA_COD) as MAX_COD"
		cQuery += " from " + RetSqlName("NXA") + " NXA"
		cQuery +=     " where NXA.NXA_FILIAL = '" + cFilNXA + "'"
		cQuery +=       " and NXA.NXA_CESCR = '" + cEscrit + "'"
		cQuery +=       " and NXA_TIPO = '" + PadR( "FT", TamSX3("NXA_TIPO")[1] ) + "' "
		//Intervalo de faturamento
		If !Empty(cIniNum) .And. !Empty(cFimNum)
			cQuery +=   " and NXA.NXA_COD between '" + cIniNum + "' and '" + cFimNum + "'"
		EndIf

		//Testa se o máximo não esta dentro da exceção de numeração de fatura
		If !Empty(cExcIni) .And. !Empty(cExcFim)
			cQuery +=   " and (NXA.NXA_COD < '" + cExcIni + "' or NXA.NXA_COD > '" + cExcFim + "')"
		EndIf
		//Regra de diferenciação de numeração de honorarios e despesas

		If lFathon
			cQuery +=   " and NXA.NXA_VLFATH > 0" //Hon ou Hon+Desp
		ElseIf lFatDes
			cQuery +=   " and NXA.NXA_VLFATD > 0 and NXA.NXA_VLFATH = 0" // só Desp
		EndIf

		// Regra da diferenciação de Internacional / Nacional
		If lDifInt
			cQuery +=   " and NXA.NXA_CMOEDA " + Iif(lFatInt,'<>', '=')+ " '" + cMoeNat + "'"
		EndIf
		cQuery +=      " and NXA.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )

		DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )

		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := Soma1((cAliasQr)->MAX_COD)
		ElseIf !Empty(cIniNum)
			cNextNum := cIniNum
		EndIf

		(cAliasQr)->(DbCloseArea())

		//Testa se o próximo número caiu na Exec. numeração de fatura
		cNextNum  := J203IExcFt(cEscrit,cNextNum )[3]

	ElseIf "JURNMF" $ cChave //Minuta Fatura

		cQuery := " select max(NXA_COD) as MAX_COD"
		cQuery += " from " + RetSqlName("NXA") + " NXA "
		cQuery += " where NXA.NXA_FILIAL = '" + cFilNXA + "'"
		cQuery +=      " and NXA.NXA_CESCR = '" + cEscrit + "'"
		cQuery +=      " and NXA_TIPO = '" + PadR( "MF", TamSX3("NXA_TIPO")[1] ) + "'"
		cQuery +=      " and NXA.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )

		DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )

		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := (cAliasQr)->MAX_COD
			cNextNum := '00'+Substr(cNextNum,3) //Retira o prefixo
			cNextNum := Soma1(cNextNum) //Incrementa o numero
		Else
			cNextNum := StrZero( 1, TamSX3("NXA_COD")[1] )
		EndIf

		(cAliasQr)->(DbCloseArea())

	ElseIf "JURNMP" $ cChave //Minuta Pre-Fatura

		cQuery := " select max(NXA_COD) as MAX_COD"
		cQuery += " from " + RetSqlName("NXA") + " NXA"
		cQuery +=     " where NXA.NXA_FILIAL = '" + cFilNXA + "'"
		cQuery +=       " and NXA.NXA_CESCR = '" + cEscrit + "'"
		cQuery +=       " and NXA_TIPO = '" + PadR( "MP", TamSX3("NXA_TIPO")[1] ) + "'"
		cQuery +=       " and NXA.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )

		DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )

		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := (cAliasQr)->MAX_COD
			cNextNum := '00'+Substr(cNextNum,3) //Retira o prefixo
			cNextNum := Soma1(cNextNum) //Incrementa o numero
		Else
			cNextNum := StrZero( 1, TamSX3("NXA_COD")[1] )
		EndIf

		(cAliasQr)->(DbCloseArea())

	ElseIf "JURNMS" $ cChave //Minuta Sócio

		cQuery := " select  max(NXA_COD) as MAX_COD"
		cQuery += " from " + RetSqlName("NXA") + " NXA"
		cQuery += " where NXA.NXA_FILIAL = '" + cFilNXA + "'"
		cQuery +=   " and NXA.NXA_CESCR = '" + cEscrit + "'"
		cQuery +=   " and NXA_TIPO = '" + PadR( "MS", TamSX3("NXA_TIPO")[1] ) + "'"
		cQuery +=   " and NXA.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery( cQuery )

		DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQr, .T., .T. )

		If !Empty((cAliasQr)->MAX_COD)
			cNextNum := (cAliasQr)->MAX_COD
			cNextNum := '00'+Substr(cNextNum,3) //Retira o prefixo
			cNextNum := Soma1(cNextNum) //Incrementa o numero
		Else
			cNextNum := StrZero( 1, TamSX3("NXA_COD")[1] )
		EndIf

		(cAliasQr)->(DbCloseArea())

	EndIf

EndIf

Return cNextNum


//-------------------------------------------------------------------
/*/{Protheus.doc} J203IExcFt
Função para verificar se o numero da fatura esta dentro exceção de numeração de fatura.

@Param  cCodEscr   Código de escritório com para numeração.
@Param  cNumFat    Código da fatura para ser validado.
@Param  lTest      .T. Somente veirifica se o número esta no periodo;
					.F. Incrementa até o proximo número válido.

@Return aRet       aRet[1] número inicial da exceção;
                     aRet[2] número final da exceção;
                     aRet[3] número da fatura que foi testado ou número válido (se lTest == .F.);
                     aRet[4] .T. se for um número válido, .F. o numero esta dentro da exceção

@author Luciano Pereira dos Santos
@since 10/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203IExcFt(cCodEscr,cNumFat, lTest)
Local aRet      := Array(4)
Local aArea     := GetArea()
Local nTamCod   := 0
Local cNumIni   := ''
Local cNumFin   := ''
Local lNumExc   := .F.

Default cNumFat := ''
Default lTest   := .F.

NSE->(Dbsetorder(2)) //NSE_FILIAL+NSE_CESC
If NSE->(DbSeek(xFilial("NSE")+cCodEscr))

	nTamCod := TamSX3("NXA_COD")[1]

	cNumIni := StrZero(Val(NSE->NSE_NUMINI), nTamCod )
	cNumFin := StrZero(Val(NSE->NSE_NUMFIN), nTamCod )

	If !Empty(cNumFat) .and. ((cNumIni <= cNumFat) .and. (cNumFat <= cNumFin))
		If !lTest
			While (cNumFat <= cNumFin)
				cNumFat := Soma1(cNumFat)
			EndDo
		EndIf
		lNumExc  := .T.
	EndIf
EndIf

aRet := {cNumIni, cNumFin, cNumFat, lNumExc}

RestArea(aArea)

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J203ILog
Rotina para exibir o log de diagnóstico de teste da rotina da J203I

@Return Nil

@Param Nil

@author Luciano Pereira dos Santos
@since 17/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203ILog(cNumFat,cTpNum,cCodEscr,cCodMoeda,lHonor,lDesp,lFatIntl,cCodMin,cCodMax,cFlagSXE,dDtEmiss)
Local cMsgLog := ""
Local lMV_JDFTINT := .F.// Diferenciar Numeração de Faturas Internacionais? - Padrão .F.
Local lMV_JDFTHON := .F.// Diferenciar Numeração de Faturas de Honorários? - Padrão .F.
Local lMV_JDFTDES := .F.// Diferenciar Numeração de Faturas de Despesas? - Padrão .F.
Local cMV_JMOENAC := '' // Moeda Nacional
Local cMV_JNFTINT := '' // Numeração Diferenciada para Faturas Internacionais
Local cMV_JNFTHON := '' // Numeração Diferenciada para Faturas de Honorários
Local cMV_JNTDES  := '' // Numeração Diferenciada para Faturas de Despesas
Local nTamCod     := 0
Local aRet        := {}
Local nHandle     := 0

If Empty(cNumFat)

	lMV_JDFTINT := GetMv( "MV_JDFTINT", Nil, .F.                )
	lMV_JDFTHON := GetMv( "MV_JDFTHON", Nil, .F.                )
	lMV_JDFTDES := GetMv( "MV_JDFTDES", Nil, .F.                )
	cMV_JMOENAC := GetMv( "MV_JMOENAC", Nil, "01"               )
	cMV_JNFTINT := GetMv( "MV_JNFTINT", Nil, CriaVar("NXA_COD",.F.) )
	cMV_JNFTHON := GetMv( "MV_JNFTHON", Nil, CriaVar("NXA_COD",.F.) )
	cMV_JNTDES  := GetMv( "MV_JNTDES" , Nil, CriaVar("NXA_COD",.F.) )

	nTamCod :=  TamSX3("NXA_COD")[1]
	If !Empty(cMV_JNFTINT)
		cMV_JNFTINT := StrZero(Val(cMV_JNFTINT),nTamCod)
	EndIf
	If !Empty(cMV_JNFTHON)
		cMV_JNFTHON := StrZero(Val(cMV_JNFTHON),nTamCod)
	EndIf
	If !Empty(cMV_JNTDES)
		cMV_JNTDES  := StrZero(Val(cMV_JNTDES), nTamCod)
	EndIf
	If Empty(cCodMin)
		cCodMin     := StrZero(0, nTamCod)
	EndIf
	aRet    := J203IExcFt(cCodEscr)

	cMsgLog += "========================================"          + CRLF
	cMsgLog += OemToAnsi(STR0011)                                  + CRLF //"Rotina numeração de fatura JURA203I"
	cMsgLog += OemToAnsi(I18N(STR0012,{AllToChar(Date()),AllToChar(Time())})) + CRLF //"Data: #1  horário: #2"
	cMsgLog += "========================================"          + CRLF
	cMsgLog += OemToAnsi(STR0013)                                  + CRLF //"Parametros de entrada da rotina: "
	cMsgLog += OemToAnsi(STR0031) + AllToChar(dDtEmiss)            + CRLF //"Data de emissão      := "
	cMsgLog += OemToAnsi(STR0014) + "'" + cTpNum + "'"             + CRLF //"Tipo de fatura       := "
	cMsgLog += OemToAnsi(STR0015) + "'" + cCodEscr + "'"           + CRLF //"Código do Escritório := "
	cMsgLog += OemToAnsi(STR0016) + cCodMoeda                      + CRLF //"Moeda da Fatura      := "
	cMsgLog += OemToAnsi(STR0017) + Iif(lHonor,STR0018,STR0019)    + CRLF //"Tem honorários?      := "
	cMsgLog += OemToAnsi(STR0020) + Iif(lDesp,STR0018,STR0019)     + CRLF //"Tem despesas?        := "
	cMsgLog += OemToAnsi(STR0021) + Iif(lFatIntl,STR0018,STR0019)  + CRLF //"É internacional?     := "
	If !Empty(aRet[1]) .And. !Empty(aRet[2])
		cMsgLog += "----------------------------------------"          + CRLF
		cMsgLog += OemToAnsi(STR0022)                              + CRLF //"Controle de Exceção de Fatura: "
		cMsgLog += OemToAnsi(STR0023) + aRet[1]                    + CRLF //"Inicio da exceção    := "
		cMsgLog += OemToAnsi(STR0024) + aRet[2]                    + CRLF //"Final da exceção     := "
	EndIf
	cMsgLog += "----------------------------------------"          + CRLF
	cMsgLog += OemToAnsi(STR0025)                                  + CRLF //"Configuração dos parametros do sistema: "
	cMsgLog += "MV_JDFTINT := " + alltochar(lMV_JDFTINT) + CRLF
	cMsgLog += "MV_JNFTINT := " + cMV_JNFTINT            + CRLF
	cMsgLog += "MV_JDFTHON := " + alltochar(lMV_JDFTHON) + CRLF
	cMsgLog += "MV_JNFTHON := " + cMV_JNFTHON            + CRLF
	cMsgLog += "MV_JDFTDES := " + alltochar(lMV_JDFTDES) + CRLF
	cMsgLog += "MV_JNTDES  := " + cMV_JNTDES             + CRLF
	cMsgLog += "MV_JMOENAC := " + cMV_JMOENAC            + CRLF

	cMsgLog += "----------------------------------------"          + CRLF
	cMsgLog += OemToAnsi(STR0026)                                  + CRLF //"Condições para gerar o número: "
	cMsgLog += OemToAnsi(STR0027) + cCodMin                        + CRLF //"Inicio do intervalo := "
	cMsgLog += OemToAnsi(STR0028) + cCodMax                        + CRLF //"Fim do intervalo    := "
	cMsgLog += OemToAnsi(STR0029) + cFlagSXE                       + CRLF //"Chave de controle   := "
Else
	cMsgLog := OemToAnsi(STR0030) + cNumFat                        + CRLF //"Número gerado       := "
	cMsgLog += CRLF
EndIf

If (nHandle := FOpen('numfat.pfs', 2 )) > 0
	FSeek(nHandle, 0, 2)
	FWrite(nHandle, cMsgLog)
	Fclose(nHandle)
EndIf

ConOut(cMsgLog)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} J203ITest
Funcao de usuario para teste da rotina J203ITest

@Return Nil

@Param Nil

@author Daniel Magalhaes
@since 29/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203ITest(cEscrit, dDtEmit, aTest, lConfirm)
Local aRet   := {}
Local nI     := 0
Local cMsg   := ''

Default cEscrit  := CriaVar("NXA_CESCR",.F.)
Default dDtEmit  := Date()
Default lConfirm := .F.
Default aTest    := {"JURA203I( 'MF', cEscrit, '01', .T., .F. ,'', dDtEmit)",;
						"JURA203I( 'MP', cEscrit, '01', .T., .F. ,'', dDtEmit)",;
						"JURA203I( 'MS', cEscrit, '01', .T., .F. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '01', .T., .T. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '01', .T., .F. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '01', .F., .T. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '01', .F., .F. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '02', .T., .T. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '02', .T., .F. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '02', .F., .T. ,'', dDtEmit)",;
						"JURA203I( 'FT', cEscrit, '02', .F., .F. ,'', dDtEmit)"}

cMsg += OemToAnsi(STR0032)                               + CRLF //"Rotina de teste do controle de numeração"
cMsg += CRLF
cMsg += "J203ITest(cEscrit, dDtEmit, aTeste, lConfirm)"  + CRLF
cMsg += OemToAnsi(STR0013)                               + CRLF //"Parametros de entrada da rotina: "
cMsg += "cEscrit  : " + OemToAnsi(STR0033)               + CRLF //"Código do escritório da fatura "
cMsg += "dDtEmit  : " + OemToAnsi(STR0034)               + CRLF //"Data de emissão da fatura "
cMsg += "aTeste   : " + OemToAnsi(STR0035)               + CRLF //"Array com as strings de macro execução da rotina, ver exemplos no resultado do log abaixo."
cMsg += "lConfirm : " + OemToAnsi(STR0036)               + CRLF //"Se .T. confirma o(s) gerados pelo teste no controle de numeração "
cMsg += "---------------------------------------------------------------------------------------------" + CRLF
cMsg += CRLF

For nI := 1 to Len(aTest)

	Begin Transaction

		Processa({|| aRet := &(+aTest[nI])}, STR0037, STR0038, .T.) //#"Aguarde..."  ##"Excutando rotina de teste"

		If aRet[1]
			If lConfirm
				While __lSX8
					ConfirmSX8()
				EndDo
			Else
				While __lSX8
					RollBackSX8()
				EndDo
			EndIf
			cMsg := cMsg + '{"'+aTest[nI]+'"}' + " -> '" + allTochar(aRet[2])+"'"+ CRLF
		EndIf

	End Transaction

Next nI

JurErrLog(cMsg)

Return cMsg


