#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "GPEM026.CH"
  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM026B ³ Autor ³ Eduardo Vicente F                           ³ Data ³ 10/05/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Relacionados a alteração salarial via JOB             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM026B()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Vicente³10/05/2017³DRHESOCP-985            ³Realizar a geração do evento S-2206       ³±±
±±³Eduardo Vicente³29/06/2017³DRHESOCP-520            ³Envio das info de Afastam(IntAfastSC)      ³±±
±±³Eduardo Vicente³03/07/2017³DRHESOCP-520            ³Ajuste de query, incluindo o campo D_E_L_E_T_  ³±±
±±³Marcia Moura   ³07/07/2017³DRHESOCP-579            ³Apenas para subir o fonte ambiente sistemico³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

function GPEM026B(aParam)

Private lIntegTAF := .T.

	RpcSetType(3)
	//Verifica se está sendo executado do schedule ou do menu
	If Len(aParam) > 0
		RPCsetEnv(aParam[1],aParam[2])
	EndIf
	//Checa se a rotina está em execução
	If LockByName("GPEM026B"+cEmpAnt+cFilAnt,.T.,.T.,.T.)
		lIntegTAF := If(cPaisLoc == 'BRA' ,SuperGetMv("MV_RHTAF",nil,.F.), .F.) ////Integracao com TAF
		//------------------------------------------------
		//Chamada da função responsável por analisar e
		// enviar as informações de alterações saláriais
		//------------------------------------------------
		conout("===============================================================")
		conout("| Iniciando o Processamento das Alterações Salariais   		  |")
		conout("===============================================================")
		IntAltSal(aParam)
		conout("===============================================================")
		conout("| Termino o Processamento das Alterações Salariais 		  	  |")
		conout("===============================================================")
	
		//------------------------------------------------
		//Chamada da função responsável por analisar e
		// enviar as informações de afastamento
		//------------------------------------------------
		conout("===============================================================")
		conout("| Iniciando o Processamento dos Afastamentos Vencidos		  |")
		conout("===============================================================")
		IntAfastSC(aParam)
		conout("===============================================================")
		conout("| Termino o Processamento dos Afastamentos Vencidos		  	  |")
		conout("===============================================================")
		/*
		* Destrava rotina após finalizar a execução das Threads
		*/
		UnLockByName("GPEM026B"+cEmpAnt+cFilAnt,.T.,.T.,.T.)
	Else
		Aviso(OemToAnsi(STR0053),OemToAnsi(STR0001),{"OK"})//"A rotina está sendo executada em outro processo."#ATENCAO
	EndIf
	If Len(aParam) > 0
		RpcClearEnv()
	EndIf
Return

/*/{Protheus.doc} IntAltSal
Rotina responsável pela leitura e processamento das alterações salariais.
@type function
@author Eduardo
@since 28/06/2017
@version 1.0
@param aParam, array, Parametros enviados pelo Schedule
/*/
Static function IntAltSal(aParam)

	Local dDtCorte	
	Local cCateg	:= '101*102*103*104*105*106*301*302*303*306*307*309'+'201*202*305*308*401*410*701*711*712*721*722*723*731*734*738*741*751*761*771*781*901*902*903'
	Local cAliasSR3	:= nil	
	Local cCPF		:= ""
	Local cStatus	:= ""
	Local cStat1	:= ""

	default aParam	:= {}	

	dDtCorte	:= SuperGetMV("MV_DTCGINI",nil,DDATABASE)

	
		//Realiza a Consulta na SR3 para checagem de atualizações salariais 
		cAliasSR3:= GPR3SAL(dDtCorte)

		DbSelectArea("SR3")
		DbSelectArea("SRA")
		SR3->(dbSetOrder(1))
		SRA->(dbSetOrder(1))

		//REALIZA A VARREDURA NO ALIAS, CHECANDO QUAIS FORAM OS NOVOS REGISTROS
		While (cAliasSR3)->(!Eof())

			//POSICIONA NA SRA PARA ENVIAR O REGISTRO CORRETO PARA O TAF
			If !Empty((cAliasSR3)->R3_FILIAL+(cAliasSR3)->R3_MAT) .And. SRA->(dbSeek((cAliasSR3)->R3_FILIAL+(cAliasSR3)->R3_MAT))

				//CHECAGEM SE É VIA SCHEDULE, APRESENTANDO A MENSAGEM DE REGISTRO SENDO PROCESSADO
				if Len(aParam) > 0
					// "Processando " #	 "Nome: "			 "Matricula: "					 " Filial: "					
					MSGINFO( STR0052 + " " + STR0010+": " +SRA->RA_NOME + " "+STR0009+": "+ SRA->RA_MAT + STR0051 + SRA->RA_FILIAL , STR0001)
				endIf
				//VALIDA CATEGORIA DO FUNCIONÁRIO
				If !Empty(SRA->RA_CATEFD) .And. (SRA->RA_CATEFD $ cCateg ) 
					cCPF 	:= AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC)

					//VERIFICA SE FUNCIONÁRIO JÁ FOI INTEGRADO
					cStatus := TAFGetStat( "S-2200", cCPF )//ADMISSAO POR CADASTRO
					cStat1 	:= TAFGetStat( "S-2100", cCPF )//ADMISSAO POR CARGA INICIAL

					If (cStatus  == "4" .Or. cStat1 == "4" )

						RegToMemory("SRA",.F.,.T.,.F.)

						If SR3->(DBSEEK((cAliasSR3)->R3_FILIAL+(cAliasSR3)->R3_MAT+(cAliasSR3)->R3_DATA+(cAliasSR3)->R3_TIPO+(cAliasSR3)->R3_PD))
							If fInt2206("SRA", , ,"S2206",,DTOS(SR3->R3_DATA))
								//ATUALIZA O CAMPO R3_INTGTAF
								GPR3INT((cAliasSR3)->R3_FILIAL+(cAliasSR3)->R3_MAT+(cAliasSR3)->R3_DATA+(cAliasSR3)->R3_TIPO+(cAliasSR3)->R3_PD)
								if Len(aParam) > 0
									// "Funcionário: " #	 "Nome: "					 "Matricula: "					" Filial: "						"Processado com Sucesso"
									MSGINFO( STR0035 + ":" + STR0010+": "+SRA->RA_NOME + " "+STR0009+": "+ SRA->RA_MAT + STR0051 + SRA->RA_FILIAL + " " +STR0049 , STR0001)
								EndIf
							Endif
						EndIf
					Else
						if Len(aParam) > 0
							msginfo( STR0050, STR0001)//"Verificar colaborador, pois o mesmo se encontra com a categoria em branco ou incorreta para o eSocial:"#ATENCAO
						endif
					EndIf
				EndIf
			EndIf
			(cAliasSR3)->(dbSkip())
		EndDo


return .T.

/*/{Protheus.doc} GPR3SAL
//Função responsável pela busca de alterações Salariais e retorno do alias
@author Eduardo
@since 11/05/2017
@param dDTCorte, date, descricao
@param cFilial, characters, descricao
@param cMat, characters, descricao
@return return, return_description
/*/
function GPR3SAL(dDTCorte, cFil , cMat)
	Local cQryWhere		:= ""
	Local cAliasSR3  	:= GetNextAlias()

	Default dDTCorte:= DDATABASE
	Default cFil	:= ""
	Default cMat	:= ""

	cQryWhere:="SR3.R3_INTGTAF = ''  AND SR3.R3_DATA >='"+DtoS(dDTCorte)+"'"

	if !Empty(cFil) .And. !Empty(cMat)
		cQryWhere	+= " AND SR3.R3_FILIAL= '"+cFil+"' AND SR3.R3_MAT = '"+cMat+"'"
	Else
		cQryWhere	+= " AND SR3.R3_FILIAL= '"+xFilial("SR3")+"'
	endIf

	cQryWhere:="%("+cQryWhere+")%"

	BeginSql alias cAliasSR3
		Select SR3.* from
		(SELECT R3_FILIAL, R3_MAT, MAX(R3_DATA) R3_DATA
		FROM  %table:SR3% SR3
		WHERE SR3.D_E_L_E_T_= ' ' AND   (%exp:cQryWhere%)
		GROUP BY R3_FILIAL,R3_MAT ) SR3V
		JOIN %table:SR3% SR3
		ON	SR3.R3_DATA = SR3V.R3_DATA 		AND
		SR3.R3_MAT	= SR3V.R3_MAT 		AND
		SR3.R3_FILIAL = SR3V.R3_FILIAL 	AND
		SR3.D_E_L_E_T_= ' ' 			AND
		SR3.R3_INTGTAF = ''				AND
		SR3.R3_PD = '000'
		ORDER BY
		R3_MAT
	EndSql
	(cAliasSR3)->(DBGotop())
	dbSelectArea(cAliasSR3)
return cAliasSR3

/*/{Protheus.doc} GPR3INT
//Rotina de preenchimento do campo de flag da SR3
@author Eduardo
@since 15/05/2017
@param cChave, characters, chave de busca
/*/
function GPR3INT(cChave)

	DbSelectArea("SR3")
	SR3->(dbSetOrder(1))
	If SR3->(DbSeek(cChave))
		If Empty(SR3->R3_INTGTAF)
			//ATUALIZA O CAMPO R3_INTGTAF
			RecLock("SR3",.F.)
			SR3->R3_INTGTAF:= DDATABASE
			SR3->(MsUnlock())
		EndIf
	EndIf
Return

/*/{Protheus.doc} IntAfastSC
Função responsável pela tratativa dos afastamentos.
@author Eduardo
@since 28/06/2017
@param aParam, array, Parametros enviados via schedule
/*/
Static function IntAfastSC(aParam)

	Local dDtCorte
	Local cCateg	:= "101|102|103|104|105|106|107|301|302|303|304|306|901" //Trabalhador com vinculo
	Local cAliasSR8	:= nil
	Local cCPF		:= ""
	Local cStatus	:= ""
	Local cStat1	:= ""
	
	default aParam	:= {}

	dDtCorte	:= DDATABASE

	//Realiza a Consulta na SR8 para checagem de atualizações salariais 
	cAliasSR8:= GPR8AFAST(dDtCorte)
	DbSelectArea("SR8")
	DbSelectArea("SRA")
	SR8->(dbSetOrder(1))
	SRA->(dbSetOrder(1))

	//REALIZA A VARREDURA NO ALIAS, CHECANDO QUAIS FORAM OS NOVOS REGISTROS
	While (cAliasSR8)->(!Eof())
		//POSICIONA NA SRA PARA ENVIAR O REGISTRO CORRETO PARA O TAF
		If !Empty((cAliasSR8)->R8_FILIAL+(cAliasSR8)->R8_MAT) .And. SRA->(dbSeek((cAliasSR8)->R8_FILIAL+(cAliasSR8)->R8_MAT))

				//CHECAGEM SE É VIA SCHEDULE, APRESENTANDO A MENSAGEM DE REGISTRO SENDO PROCESSADO
			if Len(aParam) > 0
					// "Processando " #	 "Nome: "			 "Matricula: "					 " Filial: "					
				MSGINFO( STR0052 + " " + STR0010+": " +SRA->RA_NOME + " "+STR0009+": "+ SRA->RA_MAT + STR0051 + SRA->RA_FILIAL , STR0001)
			endIf
				//VALIDA CATEGORIA DO FUNCIONÁRIO
			If !Empty(SRA->RA_CATEFD) .And. (SRA->RA_CATEFD $ cCateg )
				cCPF 	:= AllTrim(SRA->RA_CIC) + ";" + ALLTRIM(SRA->RA_CODUNIC)
					//VERIFICA SE FUNCIONÁRIO JÁ FOI INTEGRADO
				cStatus := TAFGetStat( "S-2200", cCPF )//ADMISSAO POR CADASTRO
				cStat1 	:= TAFGetStat( "S-2100", cCPF )//ADMISSAO POR CARGA INICIAL

				If (cStatus  == "4" .Or. cStat1 == "4" )
					If SR8->(DBSEEK((cAliasSR8)->R8_FILIAL+(cAliasSR8)->R8_MAT+(cAliasSR8)->R8_DATAINI+(cAliasSR8)->R8_TIPO))
						If IntEnvAf()
							//ATUALIZA O CAMPO R8_INTGTAF
							GPR8INT((cAliasSR8)->R8_FILIAL+(cAliasSR8)->R8_MAT+(cAliasSR8)->R8_DATAINI+(cAliasSR8)->R8_TIPO)
								
							if Len(aParam) > 0
									// "Funcionário: " #	 "Nome: "					 "Matricula: "					" Filial: "						"Processado com Sucesso"
								MSGINFO( STR0035 + ":" + STR0010+": "+SRA->RA_NOME + " "+STR0009+": "+ SRA->RA_MAT + STR0051 + SRA->RA_FILIAL + " " +STR0049 , STR0001)
							EndIf
						Endif
					EndIf
				Else
					if Len(aParam) > 0
						msginfo( STR0050, STR0001)//"Verificar colaborador, pois o mesmo se encontra com a categoria em branco ou incorreta para o eSocial:"#ATENCAO
					endif
				EndIf
			EndIf
		EndIf
		(cAliasSR8)->(dbSkip())
	EndDo
return .T.

/*/{Protheus.doc} GPR3SAL
//Função responsável pela busca de alterações Salariais e retorno do alias
@author Eduardo
@since 11/05/2017
@param dDTCorte, date, descricao
@param cFilial, characters, descricao
@param cMat, characters, descricao
@return return, return_description
/*/
function GPR8AFAST(dDTCorte, cFil , cMat)
	Local cQryWhere		:= ""
	Local cAliasSR8  	:= GetNextAlias()

	Default dDTCorte:= DDATABASE
	Default cFil	:= ""
	Default cMat	:= ""
	
	cQryWhere:="SR8.R8_DATAFIM <= '"+DtoS(dDTCorte)+"' AND SR8.R8_INTGTAF < SR8.R8_DATAFIM "
	cQryWhere+="AND  SR8.R8_DATAFIM != ''  AND  SR8.R8_INTGTAF != ''  AND  SR8.R8_INTGTAF < SR8.R8_DATAFIM AND D_E_L_E_T_= ' '"
	 
	if !Empty(cFil) .And. !Empty(cMat)
		cQryWhere	+= " AND SR8.R8_FILIAL= '"+cFil+"' AND SR8.R8_MAT = '"+cMat+"'"
	Else
		cQryWhere	+= " AND SR8.R8_FILIAL= '"+xFilial("SR8")+"'
	endIf

	cQryWhere:="%("+cQryWhere+")%"

	BeginSql alias cAliasSR8
		Select SR8.R8_FILIAL, SR8.R8_MAT, SR8.R8_DATAINI, SR8.R8_TIPO
		FROM  %table:SR8% SR8
		Where
		(%exp:cQryWhere%)
		ORDER BY
		R8_MAT
	EndSql
	(cAliasSR8)->(DBGotop())
	dbSelectArea(cAliasSR8)
return cAliasSR8

/*/{Protheus.doc} GPR8INT
//Rotina de preenchimento do campo de flag da SR8
@author Eduardo
@since 27/06/2017
@param cChave, characters, chave de busca
/*/
function GPR8INT(cChave)

	DbSelectArea("SR8")
	SR8->(dbSetOrder(1))
	If SR8->(DbSeek(cChave))
		If !Empty(SR8->R8_INTGTAF)
			//ATUALIZA O CAMPO R8_INTGTAF
			RecLock("SR8",.F.)
			SR8->R8_INTGTAF:= DDATABASE
			SR8->(MsUnlock())
		EndIf
	EndIf
Return

/*/{Protheus.doc} IntEnvAf
Função responsável pela montagem XML e envio das informações via função do TAF 
@type function
@author Eduardo
@since 28/06/2017
@version 1.0
/*/
Static Function IntEnvAf()

	Local aAreaSRA		:= SRA->(GetArea())
	Local aAreaSR8		:= SR8->(GetArea())
	Local cXml			:= ""
	Local cMsgLog		:= ""
	Local nIndex 	 	:= 2
	Local nI			:= 0
	Local nX			:= 0
	Local nPosCmp 	 	:= 0
	Local aIncons	 	:= {}
	Local aChave	 	:= {}
	Local aCmpsCM7		:= {}
	Local aFilInTaf 	:= {}
	Local aArrayFil 	:= {}
	Local aEstb			:= {}
	Local cFilEnv	 	:= ""
	Local lAltDtIni		:= .F.
	Local lAltDtFim		:= .F.
	Local lContinua		:= .T.
	Local lRet			:= .T.
	Local aDados		:= {}
	Local lExec:= .T.
	Local cMsgErro		:= ""
	Default  oModel	 	:= Nil

	If lIntegTAF
		aEstb	:= fGM23SM0()
	
		fGp23Cons(@aFilInTaf, @aArrayFil)
		cFilEnv := aFilInTaf[1,2]

		//LOCAL DE TRABALHO
		cTpInscr	:= ""
		cInscr		:= ""
		If !EMPTY(SRA->RA_CC)
			aCC := fGM26CTT(SRA->RA_CC)
			If Len(aCC) > 0
				If aCC[4] $ '|02|03|04|05|06|08|09|21|22|23|'
					cTpInscr	:= aCC[2]
					cInscr		:= aCC[3]
				EndIf
			EndIf
		EndIf
		nPosCmp := 0
		If Empty(cTpInscr) .OR. Empty(cInscr)
			nPosCmp 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(FWCodFil())})
			If nPosCmp > 0
				cTpInscr	:= aEstb[nPosCmp,3]
				cInscr		:= aEstb[nPosCmp,2]
			EndIf
		EndIf
		//Efetua a integracao com TAF
		If !Empty(cFilEnv) .AND. lContinua
			cXml := ""
			cXml +='<eSocial>'
			cXml +='<evtAfastTemp>'
			cXml +='<ideVinculo>'
			cXml +='<cpfTrab>'+SRA->RA_CIC+'</cpfTrab>'
			cXml +='<nisTrab>'+SRA->RA_PIS+'</nisTrab>'
			if SRA->RA_CATEFD != "901"
				cXml +='<matricula>'+SRA->RA_CODUNICO+'</matricula>'
			EndIf
			cXml +='</ideVinculo>'
			cXml +='<infoAfastamento>'
			cXml +='<iniAfastamento>'
			cXml +='<dtIniAfast>'+ DTOS(SR8->R8_DATAINI)+'</dtIniAfast>'
			cXml +='<codMotAfast>'+ SR8->R8_TPEFD +'</codMotAfast>'
			if Empty(SR8->R8_CONTAFA) .or. Alltrim(SR8->R8_CONTAFA) $ "0/000/00/"
				cXml +='<infoMesmoMtv>N</infoMesmoMtv>'
			else
				cXml +='<infoMesmoMtv>S</infoMesmoMtv>'
			EndIf

			If SR8->R8_TPEFD $ "01/03"
				cXml += '<tpAcidTransito>'+ SR8->R8_TIPOAT+'</tpAcidTransito>'
			EndIf
			//cXml +='<observacao>'+ SR8->R8_MEMO +'</observacao>'

			if SR8->R8_TPEFD $ "01/03"
				cXml +='<infoAtestado>'
				cXml +='<codCID>'+ SR8->R8_CID+'</codCID>'
				cXml +='<qtdDiasAfast>'+ Alltrim(Str(SR8->R8_DURACAO))+'</qtdDiasAfast>'
				cXml +='<emitente>'
				cXml +='<nmEmit>'+ SubStr(SR8->R8_NMMED,1,70)+'</nmEmit>'
				cXml +='<ideOC>'+ SR8->R8_IDEOC+'</ideOC>'
				cXml +='<nrOc>'+ SR8->R8_CRMMED+'</nrOc>'
				cXml +='<ufOC>'+ SR8->R8_UFCRM+'</ufOC>'
				cXml +='</emitente>'
				cXml +='</infoAtestado>'
			EndIf
			If SR8->R8_TPEFD == "14"
				cXml +='<infoCessao>'
				cXml +='<cnpjCess>'+ SR8->R8_CNPJCES+'</cnpjCess>'
				cXml +='<infOnus>'+ SR8->R8_TPCES +'</infOnus>'
				cXml +='</infoCessao>'
			EndIf
			If SR8->R8_TPEFD $ "22/23/24"
				cXml +='<infoMandSind>'
				cXml +='	<cnpjSind>'+ SR8->R8_CNPJSIN+'</cnpjSind>'
				cXml +='	<infOnusRemun>'+ SR8->R8_TPSIND+'</infOnusRemun>'
				cXml +='</infoMandSind>'
			EndIf
			cXml +='</iniAfastamento>'
			cXml +='<fimAfastamento>'
			cXml +='<dtTermAfast>'+ dtos(SR8->R8_DATAFIM)+' </dtTermAfast>'
			cXml +='<codMotAfast>'+ SR8->R8_TPEFD+' </codMotAfast>'
			if Empty(SR8->R8_CONTAFA) .or. Alltrim(SR8->R8_CONTAFA) $ "0/000/00/   "
				cXml +='<infoMesmoMtv>N</infoMesmoMtv>'
			else
				cXml +='<infoMesmoMtv>S</infoMesmoMtv>'
			EndIf
			cXml +='</fimAfastamento>'
			cXml +='</infoAfastamento>'
			cXml +='</evtAfastTemp>'
			cXml +='</eSocial>'
		EndIf
	EndIf
	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2230")
	if 	Len(aErros)> 0
		FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
		fEFDMsgErro(cMsgErro)
		lRet:= IIF(aErros[1]!='000026',.F.,.T.)
	EndIf

	RestArea(aAreaSRA)
	RestArea(aAreaSR8)


Return lRet