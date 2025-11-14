#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA081
Calculo de frete por faixa de Romaneios.
Generico.

@sample
GFEA081()

@author Israel A. Possoli
@since 17/06/2013
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA081()
	Private cFilIni
	Private cFilFim
	Private cTrpIni
	Private cTrpFim
	Private cRomIni
	Private cRomFim
	Private cClassIni
	Private cClassFim
	Private cTpOpIni
	Private cTpOpFim
	Private dDataIni
	Private dDataFim
	Private lConsCalculados
	Private lDetalheCalculos
	Private lLiberar := .F.

	Private GFEResult := GFEViewProc():New()
	
	If Pergunte("GFEA081", .T.)
		cFilialIni	  		:= MV_PAR01
		cFilialFim	  		:= MV_PAR02
		cTranspIni   	 	:= MV_PAR03
		cTranspFim   	 	:= MV_PAR04
		cRomaneioIni   	:= MV_PAR05
		cRomaneioFim	 	:= MV_PAR06
		cClassIni 		 	:= MV_PAR07
		cClassFim 		 	:= MV_PAR08
		cTpOpIni  		 	:= MV_PAR09
		cTpOpFim  		 	:= MV_PAR10
		dDataIni  		 	:= MV_PAR11
		dDataFim  		 	:= MV_PAR12
		lConsCalculados	:= MV_PAR13
		lDetalheCalculos	:= If(MV_PAR14 == 1, .T., .F.)
		If GFEA050EXPer("GFEA081","15","Liberar?")
			lLiberar      := If(MV_PAR15 == 1, .T.,.F.)
		EndIf
		//-------------------------------------------------------------------
		//Rotina para realizar o calculo de frete do romaneio
		//-------------------------------------------------------------------

		Processa({|| ProcessaRomaneios()},"Calculando...", "")

		GFEResult:Show("Cálculo de Romaneios", "Romaneios calculados", "Erros", "Um ou mais Romaneios não foram calculados, clique no botão 'Erros' para mais detalhes.")
	
	EndIf
Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} ProcessaRomaneios
Realiza a busca dos Romaneios pela faixa selecionada

@author Israel A. Possoli
@since 17/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcessaRomaneios()
	Local lRomOk := .F.
	Local nTotalRomaneios := 0
	// Local cHoraIniTotal := Time()
	// Local cHoraIniTmp := Time()

	Private aAgrFrt    := {}
	Private aDocCarg   := {}
	Private aTrchDoc   := {}
	Private aItDoc     := {}
	Private aRetCalc   := {}
	Private nRomCount  := 0
	Private nCountOk   := 0
	Private nCountErro := 0
	Private cAliasGWN  := GetNextAlias()

	ProcRegua(0)
	IncProc("Buscando Romaneios")

	cQuery := "SELECT GWN.* FROM " + RetSQLName("GWN") + " GWN WHERE"
	cQuery += "		GWN.GWN_FILIAL >= '" + cFilialIni      	+ "' AND GWN.GWN_FILIAL <= '" + cFilialFim     	+ "' AND "
	cQuery += "		GWN.GWN_CDTRP  >= '" + cTranspIni      	+ "' AND GWN.GWN_CDTRP  <= '" + cTranspFim    	+ "' AND "
	cQuery += "		GWN.GWN_NRROM  >= '" + cRomaneioIni    	+ "' AND GWN.GWN_NRROM  <= '" + cRomaneioFim	+ "' AND "
	cQuery += "		GWN.GWN_CDCLFR >= '" + cClassIni    	+ "' AND GWN.GWN_CDCLFR <= '" + cClassFim		+ "' AND "
	cQuery += "		GWN.GWN_CDTPOP >= '" + cTpOpIni    		+ "' AND GWN.GWN_CDTPOP <= '" + cTpOpFim		+ "' AND "
	cQuery += "		GWN.GWN_DTIMPL >= '" + DTOS(dDataIni)	+ "' AND GWN.GWN_DTIMPL <= '" + DTOS(dDataFim) 	+ "' AND "
	If lConsCalculados == 2
		cQuery += "GWN_CALC != '1' AND "
	EndIf
	cQuery += "     GWN.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGWN, .F., .T.)

	dbSelectArea((cAliasGWN))
	(cAliasGWN)->( dbGoTop() )

	If (cAliasGWN)->( Eof() )
		GFEResult:SetWarningIcon()
		GFEResult:Add("** Nenhum romaneio encontrado para a faixa informada.")
		Return
	EndIf

	/*
	 Devido a limitação na busca SQL, não é possível identificar a quantidade de registros que um comando SQL retornou,
	 Desta forma, foi necessário realizar a varredura da tabela, incrementando a variável nTotalRomaneios
	*/
	While !(cAliasGWN)->( Eof() )
		nTotalRomaneios++
		(cAliasGWN)->(dbSkip())
	EndDo

	ProcRegua(nTotalRomaneios)

	// conout("Busca do Romaneio: " + ElapTime(cHoraIniTmp, Time()))

	(cAliasGWN)->( dbGoTop() )
	While !(cAliasGWN)->( Eof() )
		IncProc("Filial: " + (cAliasGWN)->GWN_FILIAL + ", Romaneio: " + AllTrim((cAliasGWN)->GWN_NRROM))
		nRomCount++
		// conout("Roamenio: " + AllTrim((cAliasGWN)->GWN_NRROM) + " [" + AllTrim(Str((cAliasGWN)->(RecNo()))) + "/" + AllTrim(Str(nTotalRomaneios)) + "]")


		aSize(aAgrFrt , 0)
		aSize(aDocCarg, 0)
		aSize(aTrchDoc, 0)
		aSize(aItDoc  , 0)
		aSize(aRetCalc, 0)

		// Romaneio
		aAdd(aAgrFrt,{(cAliasGWN)->GWN_NRROM,  ;	// Numero do Agrupador
			  		  (cAliasGWN)->GWN_CDTRP,  ;  	// Transportador
			  		  (cAliasGWN)->GWN_CDTPVC, ; 	// Tipo de Veiculo
					  (cAliasGWN)->GWN_CDCLFR, ; 	// Classificacao de Frete
					  (cAliasGWN)->GWN_CDTPOP, ; 	// Tipo de Operacao
					  (cAliasGWN)->GWN_DISTAN, ; 	// Distancia Percorrida
					  (cAliasGWN)->GWN_NRCIDD, ; 	// Cidade Destino
					  (cAliasGWN)->GWN_CEPD  , ;   	// CEP Destino
					  "0"})							// DELETE

		// Documentos de Carga
		dbSelectArea("GW1")
		dbSetOrder(09)
		dbSeek((cAliasGWN)->GWN_FILIAL + (cAliasGWN)->GWN_NRROM)
		While !GW1->(Eof()) .AND. ;
			   GW1->GW1_FILIAL == (cAliasGWN)->GWN_FILIAL .AND. ;
			   GW1->GW1_NRROM  == (cAliasGWN)->GWN_NRROM

				// Totaliza unitizadores do documento selecionado
				nQtde := 0
				dbSelectArea("GWB")
				dbSetOrder(02)
				dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
				While !GWB->(Eof()) .AND. ;
					  GWB->GWB_FILIAL == GW1->GW1_FILIAL .AND. ;
					  GWB->GWB_CDTPDC == GW1->GW1_CDTPDC .AND. ;
					  GWB->GWB_EMISDC == GW1->GW1_EMISDC .AND. ;
					  GWB->GWB_SERDC  == GW1->GW1_SERDC  .AND. ;
					  GWB->GWB_NRDC   == GW1->GW1_NRDC
					nQtde += GWB->GWB_QTDE
					GWB->(dbSkip())
				EndDo

				aAdd(aDocCarg,{GW1->GW1_EMISDC, ;	// Emitente do Documento
							   GW1->GW1_SERDC , ; 	// Serie do Documento
							   GW1->GW1_NRDC  , ; 	// Numero do Documento
							   GW1->GW1_CDTPDC, ; 	// Tipo do Documento
							   GW1->GW1_CDREM , ;  	// Remetente do Documento
							   GW1->GW1_CDDEST, ; 	// Destinatario do Documento
							   GW1->GW1_ENTEND, ; 	// Endereco de Entrega
							   GW1->GW1_ENTBAI, ; 	// Bairro de entrega
							   GW1->GW1_ENTNRC, ; 	// Cidade de Entrega
							   GW1->GW1_ENTCEP, ; 	// CEP de Entrega
							   GW1->GW1_NRREG , ;  	// Região de destino
							   GW1->GW1_TPFRET, ; 	// Tipo de Frete
							   GW1->GW1_ICMSDC, ; 	// ICMS?
							   GW1->GW1_USO   , ;  	// Finalidade da mercadoria
							   GW1->GW1_CARREG, ; 	// Número do carregamento
							   GW1->GW1_NRROM , ;  	// Numero do Agrupador
							   If(nQtde > 0, nQtde, GW1->GW1_QTVOL)}) //Quantidade

				// Trechos do Documento de Carga
				dbSelectArea("GWU")
				dbSetOrder(01)
				dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
				While GWU->(!Eof()) .AND. ;
					  GWU->GWU_FILIAL == GW1->GW1_FILIAL .AND. ;
					  GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .AND. ;
				   	  GWU->GWU_EMISDC == GW1->GW1_EMISDC .AND. ;
				   	  GWU->GWU_SERDC  == GW1->GW1_SERDC  .AND. ;
				   	  GWU->GWU_NRDC   == GW1->GW1_NRDC

					aAdd(aTrchDoc,{GWU->GWU_EMISDC, ;	// Emitente do Documento
								   GWU->GWU_SERDC , ;  	// Serie do Documento
								   GWU->GWU_NRDC  , ;  	// Numero do Documento
								   GWU->GWU_CDTPDC, ; 	// Tipo do Documento
								   GWU->GWU_SEQ   , ;  	// Sequencia do Trecho
								   GWU->GWU_CDTRP , ;  	// Transportador do Trecho
								   GWU->GWU_NRCIDD, ; 	// Cidade Destino
								   GWU->GWU_CDTPVC, ; 	// Tipo de Veiculo do Trecho
								   GWU->GWU_PAGAR})  	// Trecho eh pago ou nao?
					GWU->(dbSkip())
				EndDo

				// Itens do Documento
				dbSelectArea("GW8")
				dbSetOrder(01)
				dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
				While GW8->(!Eof()) .AND. ;
					  GW8->GW8_FILIAL == GW1->GW1_FILIAL .AND. ;
					  GW8->GW8_EMISDC == GW1->GW1_EMISDC .AND. ;
					  GW8->GW8_CDTPDC == GW1->GW1_CDTPDC .AND. ;
					  GW8->GW8_SERDC  == GW1->GW1_SERDC  .AND. ;
					  GW8->GW8_NRDC   == GW1->GW1_NRDC

					aAdd(aItDoc,{GW8->GW8_EMISDC, ;	// Emitente do Documento
							     GW8->GW8_SERDC , ;	// Serie do Documento
							     GW8->GW8_NRDC  , ;	// Numero do Documento
							     GW8->GW8_CDTPDC, ;	// Tipo do Documento
							     GW8->GW8_ITEM  , ;	// Item
							     GW8->GW8_CDCLFR, ;	// Classificacao de Frete
							     GW8->GW8_TPITEM, ;	// Classificacao de Frete
							     GW8->GW8_QTDE  , ;	// Quantidade do Item
							     GW8->GW8_PESOR , ;	// Peso do Item
							     GW8->GW8_PESOC , ;	// Peso Cubado
							     GW8->GW8_QTDALT, ;	// Quantidade/Peso Alternativo
							     GW8->GW8_VALOR , ;	// Valor do Item
							     GW8->GW8_VOLUME, ;	// Volume ocupado (m3)
							     GW8->GW8_TRIBP})  	// Frete tributado PIS

					GW8->(dbSkip())
				EndDo

			GW1->(dbSkip())
		EndDo


		lRomOk := .T.

		// Romaneio sem documento de carga
		If Len(aDocCarg) == 0 .OR. Len(aTrchDoc) == 0 .OR. Len(aItDoc) == 0
			lRomOk := .F.
			nCountErro++

			AddErro((cAliasGWN)->GWN_FILIAL, (cAliasGWN)->GWN_NRROM, "Não foi vinculado nenhum Documento de Carga ao Romaneio ou o Documento de Carga não possui item ou trecho.")
		EndIf

		// Valida se o Romaneio foi vinculado a documento de frete, pré-fatura ou possui frete combinado
		If lRomOk
			dbSelectArea("GW1")
			GW1->( dbSetOrder(9) )
			GW1->( dbSeek((cAliasGWN)->GWN_FILIAL + (cAliasGWN)->GWN_NRROM) )
			While !GW1->( Eof() ) .AND. ;
				   GW1->GW1_FILIAL == (cAliasGWN)->GWN_FILIAL .AND. ;
				   GW1->GW1_NRROM  == (cAliasGWN)->GWN_NRROM

				If GW1->GW1_SIT == "4" .OR. GW1->GW1_SIT == "5"
					// Documento de Frete
					dbSelectArea("GW4")
					GW4->( dbSetOrder(2) )
					If GW4->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
						lRomOk := .F.
						nCountErro++
						AddErro((cAliasGWN)->GWN_FILIAL, (cAliasGWN)->GWN_NRROM, "Romaneio possui Documento de Carga vinculado a Documento de Frete.")
						Exit
					EndIf

					dbSelectArea("GWH")
					GWH->( dbSetOrder(2) )
					GWH->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
					While !GWH->( Eof() ) .AND. ;
						   GWH->GWH_FILIAL == GW1->GW1_FILIAL .AND. ;
						   GWH->GWH_CDTPDC == GW1->GW1_CDTPDC .AND. ;
						   GWH->GWH_EMISDC == GW1->GW1_EMISDC .AND. ;
						   GWH->GWH_SERDC  == GW1->GW1_SERDC  .AND. ;
						   GWH->GWH_NRDC   == GW1->GW1_NRDC

						dbSelectArea("GWF")
						GWF->( dbSetOrder(1) )

						If GWF->( dbSeek(GWH->GWH_FILIAL + GWH->GWH_NRCALC) )
							// Frete Combinado
							If GWF->GWF_ORIGEM == "2" .AND. GWF->GWF_TPCALC $ "16"
								lRomOk := .F.
								nCountErro++
								AddErro((cAliasGWN)->GWN_FILIAL, (cAliasGWN)->GWN_NRROM, "Romaneio possui Frete Combinado.")
								Exit
							EndIf

							// Pré-Fatura
							If !Empty(GWF->GWF_NRPREF)
								lRomOk := .F.
								nCountErro++
								AddErro((cAliasGWN)->GWN_FILIAL, (cAliasGWN)->GWN_NRROM, "Romaneio de Carga vinculado a Pré-Fatura.")
								Exit
							EndIf

						EndIf

						If !lRomOk
							Exit
						EndIf

						GWH->( dbSkip() )
					EndDo

				EndIf

				If !lRomOk
					Exit
				EndIf

				GW1->( dbSkip() )
			EndDo
		EndIf


		// Executa a rotina de cálculo de romaneios
		If lRomOk
			CalculaRomaneios()
		EndIf

		(cAliasGWN)->(dbSkip())
	EndDo

	(cAliasGWN)->(DbCloseArea())
	GFEDElTab(cAliasGWN)

	If nCountOk == 0
		GFEResult:Add("Nenhum Romaneio calculado com sucesso.")
	EndIf

	GFEResult:Add("")
	GFEResult:Add(Replicate("-", 50))


	GFEResult:Add("Total de Romaneios processados: " + AllTrim(Str(nRomCount)))
	GFEResult:Add("Total de Romaneios calculados: "  + AllTrim(Str(nCountOk)))
	GFEResult:Add("Total de Romaneios com erros: "   + AllTrim(Str(nCountErro)))

	// conout("Total do Processo: " + ElapTime(cHoraIniTotal, Time()))
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} CalculaRomaneios
Executa o cálculo dos romaneios selecionados

@author Israel A. Possoli
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CalculaRomaneios()
	Local cMotivoErro
	Local aErr
	Local nY
	Local nZ := 0
	Local lLog := IIF(SuperGetMv("MV_LOGCALC",,'1') == '2',.F., .T.)//Indica se será gerado ou não o log de cálculo, de acordo com os parametros do módulo	
	
	Private _lSemHelp := .F. // Variável usada para não exibir os Help's da função GFEA50LIB()
	 
	cFilAtual := cFilAnt
	cFilAnt := (cAliasGWN)->GWN_FILIAL
	
	aRetCalc := GFECLCFRT(aAgrFrt, aDocCarg, aTrchDoc, aItDoc, /*aTblFrt*/, .T. /*lReal*/ , 0 /*iLogProc*/, /*lTabProv*/, /*lParCons*/, /*iTpSimul*/, .T. /*lCalcLote*/, .T. /* HideProgress */, lLog)
	
	cFilAnt := cFilAtual
	
	If aRetCalc[1]
		nCountOk++

		GFEResult:Add("Filial: " + (cAliasGWN)->GWN_FILIAL + ", Romaneio: " + AllTrim((cAliasGWN)->GWN_NRROM))

		If lDetalheCalculos
			dbSelectArea("GWF")
			dbSetOrder(4)
			dbSeek((cAliasGWN)->GWN_FILIAL + (cAliasGWN)->GWN_NRROM)
			While !GWF->(Eof()) .AND. ;
				   GWF->GWF_FILIAL == (cAliasGWN)->GWN_FILIAL .AND. ;
				   GWF->GWF_NRROM  == (cAliasGWN)->GWN_NRROM
				
				GFEResult:Add("Cálculo: " + GWF->GWF_NRCALC + ", Valor: R$ " + AllTrim(Str(VLTOTFRET())), 2)
				If aScan(aRetCalc[3],{|x| x[1] == GWF->GWF_NRCALC .And. AllTrim(x[3]) == AllTrim((cAliasGWN)->GWN_NRROM) .And. x[5] == .T.}) != 0
					GFEResult:Add("Alertas:",2)
					For nY:= 1 to Len(aRetCalc[3])
						If	aRetCalc[3][nY][1] == GWF->GWF_NRCALC ;
							.And. AllTrim(aRetCalc[3][nY][3]) == AllTrim((cAliasGWN)->GWN_NRROM);
							.And. aRetCalc[3][nY][5] == .T.
							
							aErr:=GFECalcErr(aRetCalc[3][nY][2]) 
					 		For nZ:= 1 to Len(aRetCalc[3][nY][4])
								aErr[3] := StrTran(aErr[3],"[" + cValToChar(nZ) + "]",aRetCalc[3][nY][4][nZ]) 
							Next
							GFEResult:Add(aErr[3],4)
						EndIf
					Next nY
				EndIf
				GFEResult:Add("")
				GWF->(dbSkip())
			EndDo
			// conout(" > Detalhes Calculo: " + ElapTime(cHoraIniTmp, Time()))
		EndIf

		// Atualiza o romaneio como calculado e a Data/Hora como atual
		dbSelectArea("GWN")
		dbSetOrder(1)
		If dbseek((cAliasGWN)->GWN_FILIAL + (cAliasGWN)->GWN_NRROM)
			RecLock('GWN', .F. )
			GWN->GWN_CALC := "1"
			GWN->GWN_MTCALC := ""
			GWN->GWN_DTCALC := DDATABASE
			GWN->GWN_HRCALC := TIME()
			If lLiberar 
				cMsg := ""
				GFEA050LIB (.T.,@cMsg)
				If Empty(cMsg) // Não retornou menssagem de erro
					GFEResult:Add(Space(4)+"Romaneio liberado.")
				Else 
					GFEResult:AddErro(Space(4) + "Filial: " + xFilial("GWN") + ", Romaneio " + GWN->GWN_NRROM)
					GFEResult:AddErro(Space(7) + "Motivo: " + cMsg)
				EndIf
			EndIf
			GWN->( MsUnLock() )
			
		Endif
		
	Else
		nCountErro++
 
		aErr:=GFECalcErr(aRetCalc[3][1][2]) 
 		For nY:= 1 to Len(aRetCalc[3][1][4])
			aErr[1] := StrTran(aErr[1],"[" + cValToChar(nY) + "]",aRetCalc[3][1][4][nY]) 
		Next
		 
		AddErro((cAliasGWN)->GWN_FILIAL, (cAliasGWN)->GWN_NRROM, aErr[1], aRetCalc[2])

		dbSelectArea("GWN")
		dbSetOrder(1)
		If dbseek((cAliasGWN)->GWN_FILIAL + (cAliasGWN)->GWN_NRROM)
			RecLock('GWN', .F.)
				GWN->GWN_CALC := "3"
				GWN->GWN_MTCALC := cMotivoErro
				GWN->GWN_DTCALC := nil
				GWN->GWN_HRCALC := " "
			GWN->( MsUnLock() )
	    Endif
	Endif
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} AddErro
Adiciona os romaneios com erros

@author Israel A. Possoli
@since 21/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddErro(cFil, cRom, cMot, cLog)
	Default cLog := ""

	If (nCountErro > 1)
		GFEResult:AddErro("")
		GFEResult:AddErro(Replicate("-", 50))
	EndIf

	GFEResult:AddErro("Filial: " + cFil + ", Romaneio: " + AllTrim(cRom))
	GFEResult:AddErro("- Motivo: " + cMot, 1)
	If !Empty(cLog)
		GFEResult:AddErro("- Log: " + cLog, 1)
	EndIf
Return
