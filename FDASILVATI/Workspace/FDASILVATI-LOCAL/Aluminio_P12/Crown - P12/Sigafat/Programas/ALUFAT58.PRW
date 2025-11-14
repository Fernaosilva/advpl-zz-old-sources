#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFAT58  ºAutor  ³Luiz Cesar Silva        º Data ³  16/06/10     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao de arquivo - Armazem Externo                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Crown                                                 º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alterado Por      ³   Data   | Manutencao Efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto           ³ 08/04/11 | Alter.status da etiqueta do PIA.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ William Rodrigues ³ 04/04/18 | #370716 - Ajustado para realizar gravacao na ³±±
±±³                   ³          | tabela PAH sem IF na condicao de reclock     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function ALUFAT58(_cNota,_cSerie)

	Local _cxFilial	:=xFilial("CB0")
	Local _cQuery 	:= ""
	Local _cCliSF2 	:= ""
	// #370716.bn
	Local _cTRBCB0 	:= GetNextAlias()
	Local _cTRBX 	:= GetNextAlias()
	Local _cCliente	:= ""
	Local _cLojaCli	:= ""
	Local _cOper	:= ""
	local _cDepF	:= ""
	Local lQuery 	:= .T.
	Local _cPRDEP	:= ""
	Local _cUser	:= Substr(cUsername,1,10)
	// #370716.en

	// #370716.bn
	Default _cNota	:= TamSX3("F2_DOC")[1]
	Default _cSerie	:= TamSX3("F2_SERIE")[1]
	// #370716.en

	/*
	// #370716.bn
	SF2->(dbSetOrder(1))
	SF2->(dbSeek(xFilial("SF2")+_cNota+_cSERIE))

	SA1->(dbsetorder(1))
	SA1->(dbseek(xfilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA))
	// #370716.bo
	*/

	// #370716.bn
	DbSelectArea("SF2")
	SF2->(dbSetOrder(1))
	IF SF2->(dbSeek( xFilial("SF2") + _cNota + _cSERIE))
		_cCliente	:= SF2->F2_CLIENTE
		_cLojaCli	:= SF2->F2_LOJA
	ENDIF

	DbSelectArea("SA1")
	SA1->(dbsetorder(1))
	IF SA1->(dbseek(xfilial("SA1") + _cCliente + _cLojaCli))
		_cOper	:= SA1->A1_A_OPER
		_cDepF	:= SA1->A1_DEPFECH
	ENDIF

	DbSelectArea("PAG")
	PAG->(dbsetorder(1))
	if !PAG->(dbseek(xFilial("PAG") + _cOper))
		Return()
	endif
	// #370716.en

	// GERA PROXIMO NUMERO DE PROCESSO
	// lQuery := .T. // FLAG DE CONTROLE DO PROTHEUS // #370716.o
	// _cTRBX := GetNextAlias()						 // #370716.o

	BeginSql Alias _cTRBX
		SELECT MAX(F2_A_PRDEP) F2_A_PRDEP
		FROM %Table:SF2% SF2
		WHERE
		F2_FILIAL = %xFilial:SF2%
		AND SF2.%NotDel%
	EndSql

	(_cTRBX)->(dbgotop())

	_cPRDEP := STRZERO(VAL((_cTRBX)->F2_A_PRDEP)+1,6)

	/*
	#370716.bo
	// GRAVA NUMERO DO PROCESSO NA NOTA FISCAL GERADA
	if Reclock("SF2",.F.)
	SF2->F2_A_PRDEP := _cPRDEP
	SF2->(MsUnlock())
	endif
	#370716.eo
	*/

	// #370716.bn
	// GRAVA NUMERO DO PROCESSO NA NOTA FISCAL GERADA
	DbSelectArea("SF2")
	SF2->(dbSetOrder(1))
	IF SF2->(dbSeek( xFilial("SF2") + _cNota + _cSERIE))
		Reclock("SF2",.F.)
		SF2->F2_A_PRDEP := _cPRDEP
		SF2->(MsUnlock())
	ENDIF
	// #370716.en

	// BUSCA ETIQUETAS GERADAS PELA NOTA FISCAL

	// lQuery := .T. // FLAG DE CONTROLE DO PROTHEUS // #370716.o
	// _cTRBCB0 := GetNextAlias() 					// #370716.o

	/*
	// #370716.bo
	BeginSql Alias _cTRBCB0
	COLUMN CB0_DTNASC AS DATE
	SELECT CB0_CODPRO,CB0_CODETI,CB0_QTDE,CB0_DTNASC
	FROM %Table:CB0% CB0
	WHERE CB0_FILIAL = %xFilial:CB0%
	AND  CB0_NFSAI = %EXP:SF2->F2_DOC%
	AND CB0_SERIES = %EXP:SF2->F2_SERIE%
	AND CB0.%NotDel%
	ORDER BY %Order:CB0%
	EndSql

	(_cTRBCB0)->(Dbgotop())
	// #370716.bn
	*/

	// #370716.bn
	DbSelectArea("CB0")
	CB0->(DbsetOrder(1))

	_cQuery := "	SELECT CB0_CODPRO,CB0_CODETI,CB0_QTDE,CB0_DTNASC, 			 " + CRLF
	_cQuery += "	  F2_EMISSAO, F2_DOC, F2_SERIE, F2_A_PRDEP, D2_IDENTB6		 " + CRLF
	_cQuery += "	FROM "  + RetSqlName('CB0') + " CB0							 " + CRLF
	_cQuery += "	INNER JOIN "  + RetSqlName('SF2') + " SF2					 " + CRLF
	_cQuery += "	ON ( SF2.F2_FILIAL = CB0.CB0_FILIAL							 " + CRLF
	_cQuery += "		AND SF2.F2_DOC = CB0.CB0_NFSAI							 " + CRLF
	_cQuery += "		AND SF2.F2_SERIE = CB0.CB0_SERIES						 " + CRLF
	_cQuery += "		AND SF2.F2_CLIENTE = '" + _cCliente + "'				 " + CRLF
	_cQuery += "		AND SF2.F2_LOJA = '" + _cLojaCli + "' 					 " + CRLF
	_cQuery += "		AND SF2.D_E_L_E_T_ = ' ' 								 " + CRLF
	_cQuery += "	)															 " + CRLF
	_cQuery += "	INNER JOIN " + RetSqlName('SD2') + " SD2					 " + CRLF
	_cQuery += "	ON ( SD2.D2_FILIAL = CB0.CB0_FILIAL							 " + CRLF
	_cQuery += "		AND SD2.D2_DOC = CB0.CB0_NFSAI							 " + CRLF
	_cQuery += "		AND SD2.D2_SERIE = CB0.CB0_SERIES						 " + CRLF
	_cQuery += "		AND SD2.D2_CLIENTE = '" + _cCliente + "'				 " + CRLF
	_cQuery += "		AND SD2.D2_LOJA = '" + _cLojaCli + "' 					 " + CRLF
	_cQuery += "		AND SD2.D2_COD = CB0.CB0_CODPRO							 " + CRLF
	_cQuery += "		AND SD2.D_E_L_E_T_ <> '*' 								 " + CRLF
	_cQuery += "	)															 " + CRLF
	_cQuery += "	WHERE CB0_FILIAL = '" + xFilial("CB0") + "'					 " + CRLF
	_cQuery += "	 AND CB0_NFSAI = '" + _cNota + "'							 " + CRLF
	_cQuery += "	 AND CB0_SERIES = '" +  _cSERIE + "'						 " + CRLF
	_cQuery += "	 AND CB0.D_E_L_E_T_ <> '*'									 " + CRLF
	_cQuery += "	 ORDER BY CB0_CODPRO										 " + CRLF

	MemoWrite("\SYSTEM\QUERY\ALUFAT58.SQL",_cQuery)

	_cQuery := ChangeQuery(_cQuery)

	// Limpar a query se estiver em memoria
	IIF(Select(_cTRBCB0) > 0, (_cTRBCB0)->(dbCloseArea()), Nil)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),_cTRBCB0,.T.,.T.)

	TcSetField(_cTRBCB0,"CB0_DTNASC","D", 8, 0 )
	TcSetField(_cTRBCB0,"F2_EMISSAO","D", 8, 0 )
	// #370716.en

	While !(_cTRBCB0)->(eof())

		/*
		// #370716.bo
		SD2->(dbsetorder(3))
		SD2->(dbseek(xfilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA + (_cTRBCB0)->CB0_CODPRO) )

		SB1->(dbsetorder(1))
		SB1->(dbseek(xfilial("SB1") + (_cTRBCB0)->CB0_CODPRO) )

		PAH->(dbsetorder(1))
		IF !PAH->(dbseek(xfilial("PAH") + (_cTRBCB0)->CB0_CODETI)) .AND. ;
		PAH->(Reclock("PAH",.T.))
		// #370716.eo
		*/

		// #370716.bn
		DbSelectArea("PAH")
		PAH->(dbsetorder(1))
		IF !PAH->(dbseek(xfilial("PAH") + (_cTRBCB0)->CB0_CODETI))

			PAH->(Reclock("PAH",.T.))

			// #370716.en

			// GERA REGISTRO NA TABELA PAH
			PAH->PAH_FILIAL   := xFilial("PAH")
			/*
			//#370716.bo
			PAH->PAH_A_OPER   := SA1->A1_A_OPER
			PAH->PAH_A_ETIQ   := (_cTRBCB0)->CB0_CODETI
			PAH->PAH_A_DNFO   := SF2->F2_EMISSAO
			PAH->PAH_A_NFOR   := SF2->F2_DOC
			PAH->PAH_A_SERO   := SF2->F2_SERIE
			PAH->PAH_A_PROC   := SF2->F2_A_PRDEP
			PAH->PAH_IDENTB   := SD2->D2_IDENTB6
			PAH->PAH_A_PROD   := (_cTRBCB0)->CB0_CODPRO
			PAH->PAH_A_QTD    := (_cTRBCB0)->CB0_QTDE
			PAH->PAH_A_US     := Substr(cUsername,1,len(PAH->PAH_A_US))
			//    PAH->PAH_A_ST     := "T"
			PAH->PAH_A_ST     := "E" //Alberto - 08/04/11- Alteracao do status etiqueta projeto PIA
			PAH->PAH_A_DTNS   := (_cTRBCB0)->CB0_DTNASC
			PAH->PAH_A_ARM    := SA1->A1_DEPFECH
			//#370716.eo
			*/
			//#370716.bn
			PAH->PAH_A_OPER   := _cOPER
			PAH->PAH_A_ETIQ   := (_cTRBCB0)->CB0_CODETI
			PAH->PAH_A_DNFO   := (_cTRBCB0)->F2_EMISSAO
			PAH->PAH_A_NFOR   := (_cTRBCB0)->F2_DOC
			PAH->PAH_A_SERO   := (_cTRBCB0)->F2_SERIE
			PAH->PAH_A_PROC   := (_cTRBCB0)->F2_A_PRDEP
			PAH->PAH_IDENTB   := (_cTRBCB0)->D2_IDENTB6
			PAH->PAH_A_PROD   := (_cTRBCB0)->CB0_CODPRO
			PAH->PAH_A_QTD    := (_cTRBCB0)->CB0_QTDE
			PAH->PAH_A_US     := _cUser
			PAH->PAH_A_ST     := "E"
			PAH->PAH_A_DTNS   := (_cTRBCB0)->CB0_DTNASC
			PAH->PAH_A_ARM    := _cDEPF
			//#370716.en

			PAH->(MsUnlock())
		Endif

		(_cTRBCB0)->(dbskip())
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EXCPAH    ºAutor  ³Luiz Cesar Silva    º Data ³  16/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusao arquivo - Armazem Externo                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Crown                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³          ³        ³                                                   ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function ExcPAH(_cNota,_cSerie)

	Local _cRet := .T.
	Local _cxFilial:=xFilial("PAH")

	// #370716.bn
	Default _cNota	:= TamSX3("F2_DOC")[1]
	Default _cSerie	:= TamSX3("F2_SERIE")[1]
	// #370716.en

	SF2->(dbSetOrder(1))
	SF2->(dbSeek(xFilial("SF2")+_cNota+_cSERIE))

	SA1->(dbsetorder(1))
	//SA1->(dbseek(xfilial("SA1")+SF2->F2_DOC+_cSerieSF2->F2_LOJA)) // #370716.o
	SA1->( dbseek(xfilial("SA1") + SF2->F2_DOC + F2->F2_LOJA ) ) 	// #370716.n

	PAG->(dbsetorder(1))
	if !PAG->(dbseek(xFilial("PAG")+SA1->A1_A_OPER))
		Return(_cRet)
	endif

	lQuery := .T.
	_cTRBPAH := GetNextAlias()
	BeginSql Alias _cTRBPAH

		SELECT PAH_A_ETIQ,PAH_A_ST
		FROM %Table:PAH% PAH
		WHERE PAH_FILIAL = %xFilial:PAH%
		AND PAH_A_NFOR = %EXP:SF2->F2_DOC%
		AND PAH_A_SERO = %EXP:SF2->F2_SERIE%
		AND PAH_A_ST <> 'E'
		AND PAH.%NotDel%
		ORDER BY %Order:PAH%
	EndSql

	(_cTRBPAH)->(Dbgotop())

	// se encontrar etiqueta que nao esteja em TRANSITO nao exclui
	if !(_cTRBPAH)->(eof())
		_cRet := .F.
	else
		PAH->(dbsetorder(2))
		PAH->(dbseek(_cxFilial+SF2->F2_DOC+SF2->F2_SERIE))

		While !PAH->(eof()) ;
		.AND. PAH_FILIAL = _cxFilial ;
		.AND. PAH_A_NFOR = SF2->F2_DOC ;
		.AND. PAH_A_SERO = SF2->F2_SERIE

			if PAH->(Reclock("PAH",.F.))
				PAH->(dbdelete())
				PAH->(msunlock())
			endif

			PAH->(dbskip())
		end
	endif

return(_cRet)