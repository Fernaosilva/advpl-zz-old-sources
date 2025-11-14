#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFAPR1070.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFAPR1070
Função que efetua chamada da rotina de copia/apuração do evento R-1070

@return Nil

@author Helena Adrignoli Leal 
@since  19/02/2018
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFAPR1070( cEvento, cPeriodo , dDtIni, dDtFim, cIdLog, aFiliais, oProcess, lValid )
	Local lProc     as logical
	
	lProc := oProcess <> nil
	
	If lProc
		oProcess:IncRegua2(STR0002)
	EndIf
	TAFR1070COP( cEvento, cPeriodo , dDtIni, dDtFim, cIdLog, aFiliais, oProcess, lValid ) 	

Return Nil



//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA495COP
Função que copia registros Tabela C1G(Processo) - S-1070 e-Social 


@return Nil

@author Helena Adrignoli Leal
@since 19/02/2018
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function TAFR1070COP(cEvento, cPeriodo , dDtIni, dDtFim, cIdLog, aFiliais, oProcess, lValid )

Local cAliasQry		as character
Local cSelect		as character
Local cFrom			as character
Local cFilialQry 	as character
Local cWhere		as character
Local cErro			as character
Local cVerReg		as character
Local cVerAnt		as character
Local cProtAnt		as character
Local cKeyProc 		as character
Local cKeyLog		as character
Local cTpProc		as character
Local nTotReg		as numeric
Local nCont			as numeric
Local nItem			as numeric
Local nOper			as numeric
Local nX			as numeric
Local nLine 		as numeric 
Local oModel 		as object
Local AutoGrLog		as array
Local aErro 		as array
Local lErro 		as logical
Local lProc 		as logical
Local nRecnoOri		as numeric 
Local cLogErr		as character
Local aLogErro 		as array
Local aDadosUtil	as array

Default lValid		:= .F.		
Default aFiliais 	:= {}

cAliasQry 	:= GetNextAlias()
cFilialQry	:= ""
cErro		:= ""
lProc 		:= oProcess <> nil
nTotReg 	:= 0
nCont 		:= 1
nItem 		:= 0
nOper 		:= 3
nX	 		:= 0
nLine 		:= 0	
AutoGrLog 	:= aErro := {}
oModel 		:= Nil
cKeyProc	:= ""
cKeyLog		:= ""
lErro 		:= .F.
cFilBkp		:= SM0->M0_CODFIL
aDadosUtil	:= {}
cTpProc		:= ""

If !Empty(xFilial("C1G")) .And. Len(aFiliais) > 0
	
	For nX := 1 To Len(aFiliais)
		If nX <> 1 .And. nX < Len(cFilialQry)
			cFilialQry += ","
		EndIf

		cFilialQry += "'"+xFilial("C1G",aFiliais[nX][2])+"'" 
	Next
	cFilialQry := "("+cFilialQry+")"
Else
	cFilialQry := xFilial("C1G")
EndIf
	
	DBSelectArea( "C1G" )
	T9V->( DBSetOrder( 1 ) )
	
	cSelect	:= 	" C1G_FILIAL,"+;
				"C1G_ID,"+;
				"C1G_VERSAO,"+;
				"C1G_TPPROC,"+;
				"C1G_NUMPRO,"+;
				"C1G_DTINI,"+;
				"C1G_DTFIN,"+;
				"C1G_INDAUT,"+;
				"C1G_UFVARA,"+;
				"C1G_CODMUN,"+;
				"C1G_VARA,"+;
				"T5L_FILIAL,"+;
				"T5L_ID,"+;
				"T5L_VERSAO,"+;
				"T5L_CODSUS,"+;
				"T5L_INDDEC,"+;
				"T5L_DTDEC,"+;
				"T5L_INDDEP,"+;
				"C09_CODIGO,"+;
				"C09_UF,"+;
				"C09_DESCRI,"+;
				"C07_CODIGO,"+;
				"C07_DESCRI,"+;
				"C8S_CODIGO,"+;
				"C8S_DESCRI "
	
 	cFrom		:= RetSqlName( "C1G" ) + " C1G " 
	cFrom		+= " INNER JOIN " + RetSqlName( "T5L" ) + " T5L "
	cFrom		+= "  ON T5L.T5L_ID = C1G.C1G_ID "
	cFrom		+= " AND T5L.T5L_VERSAO = C1G.C1G_VERSAO "
	cFrom		+= " AND T5L.T5L_FILIAL = C1G.C1G_FILIAL "
	cFrom		+= " AND T5L.D_E_L_E_T_ = ' '"
	 
	cFrom		+= " LEFT JOIN " + RetSqlName( "C09" ) + " C09 "
	cFrom		+= "  ON C09.C09_ID = C1G.C1G_UFVARA "
	cFrom		+= " AND C09.C09_FILIAL = '" + xFilial( "C09" ) + "' "
	cFrom		+= " AND C09.D_E_L_E_T_ = ' ' "
	
	cFrom		+= " LEFT JOIN  " + RetSqlName( "C07" ) + " C07 "
	cFrom		+= "  ON C07.C07_ID = C1G.C1G_CODMUN "
	cFrom		+= " AND C07.C07_FILIAL = '" + xFilial( "C07" ) + "' "
	cFrom		+= " AND C07.D_E_L_E_T_ = ' ' "
		 
	cFrom		+= " LEFT JOIN " + RetSqlName( "C8S" ) + " C8S "
	cFrom		+= "  ON C8S.C8S_ID = T5L.T5L_INDDEC "
	cFrom		+= " AND C8S.C8S_FILIAL = '" + xFilial( "C8S" ) + "' "
	cFrom		+= " AND C8S.D_E_L_E_T_ = ' ' "
	
	cWhere		:= " C1G.C1G_ATIVO IN (' ', '1') AND C1G.D_E_L_E_T_ = ' ' "
	If !Empty( xFilial("C1G") )
		cWhere		+= " AND C1G.C1G_FILIAL IN " + cFilialQry + " "
	EndIf
	cWhere		+= " AND C1G.C1G_ESOCIA = '' "
	cWhere		+= " AND C1G.C1G_PROCID = '' "
	
	cSelect	:= "%" + cSelect 	+ "%"
	cFrom  	:= "%" + cFrom   	+ "%"
	cWhere 	:= "%" + cWhere  	+ "%"

	BeginSql Alias cAliasQry
		SELECT %Exp:cSelect% FROM %Exp:cFrom% WHERE %EXP:cWhere%
		ORDER BY %Order:C1G% 
	EndSql
	
	DBSelectArea(cAliasQry)	
	(cAliasQry )->(DBEVAL({|| ++nTotReg }))
	(cAliasQry)->(DbGoTop())

	If lProc
		oProcess:SetRegua2( nTotReg )
	EndIf

	If (cAliasQry )->(!Eof())
		oModel 		:= FWLoadModel("TAFA495")
		
		DbSelectArea("T9V")
		DbSetOrder(1)
		
		If lProc
			oProcess:IncRegua2(STR0003 + cValTochar(nCont) + "/" + cValTochar(nTotReg))
		EndIf 
		
		While (cAliasQry )->(!Eof())			

			oModel:DeActivate()		

			cKeyProc 	:= (cAliasQry)->C1G_FILIAL +(cAliasQry)->C1G_ID + (cAliasQry)->C1G_VERSAO 
			nLine		:= 0
			cTpProc 	:= IiF( (cAliasQry)->C1G_TPPROC=="1","2","1")
			
			cKeyLog		:= "Id.............: "+(cAliasQry)->C1G_ID + CRLF
			cKeyLog		+= "Versão.........: "+(cAliasQry)->C1G_VERSAO +CRLF
			cKeyLog		+= "Tipo Processo..: "+ IIf( cTpProc =="1","Administrativo",IIf( cTpProc =="2","Judicial","Inválido"))

			//---- Busca Apuração
			//lSeekT9V	:= T9V->(DbSeek( (cAliasQry)->C1G_FILIAL + (cAliasQry)->C1G_ID + (cAliasQry)->C1G_VERSAO))
			lSeekT9V := .F.
			nRecnoOri := foundVerOri("T9V",cFilAnt,(cAliasQry)->C1G_ID,(cAliasQry)->C1G_VERSAO )
			If nRecnoOri > 0
				T9V->(DBGoto(nRecnoOri) )
				lSeekT9V := .T.
			EndIf
			lGrava		:= .T.	  
			cKeyC1G		:= (cAliasQry)->C1G_FILIAL+(cAliasQry)->C1G_ID+"1"
			cFilAnt 	:= (cAliasQry)->C1G_FILIAL
			cVerAnt		:= ""
			cProtAnt	:= ""

			If lSeekT9V
				// Desativa
				If T9V->T9V_STATUS == "4" .And. T9V->T9V_EVENTO <>"E"
					cVerAnt	:= T9V->T9V_VERSAO
					cProtAnt:= T9V->T9V_PROTUL				
					FAltRegAnt( 'T9V', '2', .F. )
				ElseIf T9V->T9V_STATUS == "2"
					lGrava	:= .F.
				Else
				// Apaga o Registro
					cVerAnt	:= T9V->T9V_VERANT
					cProtAnt:= T9V->T9V_PROTPN

					oModel:SetOperation(MODEL_OPERATION_DELETE)
					oModel:Activate()
					FwFormCommit( oModel )
					oModel:DeActivate()
				EndIf
			EndIf

			nMatriz		:= aScan( aFiliais, {|x| x[07] }) 		
			cIdMatriz 	:= aFiliais[nMatriz][01]
			
			AADD( aDadosUtil, { cIdMatriz , ;
								(cAliasQry)->C1G_DTINI, ;
								(cAliasQry)->C1G_DTFIN,	;
								(cAliasQry)->C1G_ID  ;
								}  )

			cLogErr := ProcValid( @aLogErro, aDadosUtil )

			If !Empty( cLogErr ) 
				If lValid
					lGrava := .F.
				Else
					TafXLog( cIdLog, cEvento, "ALERTA"			, cLogErr+CRLF+ "Chave: "+CRLF+cKeyLog )																
				EndIf
			EndIf

			If lGrava

				cVerReg := xFunGetVer()
				
				//---- Sempre será uma inclusão
				oModel:SetOperation(MODEL_OPERATION_INSERT)
				oModel:Activate()

				oModel:GetModel( 'MODEL_T9V' )
				oModel:LoadValue('MODEL_T9V', "T9V_FILIAL"	, (cAliasQry)->C1G_FILIAL)
				oModel:LoadValue('MODEL_T9V', "T9V_ID"		, (cAliasQry)->C1G_ID)
				oModel:LoadValue('MODEL_T9V', "T9V_VERSAO"	, cVerReg )
				oModel:LoadValue('MODEL_T9V', "T9V_TPPROC"	, cTpProc  )
				oModel:LoadValue('MODEL_T9V', "T9V_NUMPRO"	, (cAliasQry)->C1G_NUMPRO)
				oModel:LoadValue('MODEL_T9V', "T9V_DTINI"	, (cAliasQry)->C1G_DTINI)
				oModel:LoadValue('MODEL_T9V', "T9V_DTFIN"	, (cAliasQry)->C1G_DTFIN)
				oModel:LoadValue('MODEL_T9V', "T9V_INDAUD"	, (cAliasQry)->C1G_INDAUT)
				oModel:LoadValue('MODEL_T9V', "T9V_IDUFVA"	, (cAliasQry)->C1G_UFVARA)
				oModel:LoadValue('MODEL_T9V', "T9V_CDUFVA"	, (cAliasQry)->C09_UF)
				oModel:LoadValue('MODEL_T9V', "T9V_DSUFVA"	, (cAliasQry)->C09_DESCRI)
				oModel:LoadValue('MODEL_T9V', "T9V_IDMUNI"	, (cAliasQry)->C1G_CODMUN)
				oModel:LoadValue('MODEL_T9V', "T9V_CDMUNI"	, (cAliasQry)->C07_CODIGO)
				oModel:LoadValue('MODEL_T9V', "T9V_DSMUNI"	, (cAliasQry)->C07_DESCRI)
				oModel:LoadValue('MODEL_T9V', "T9V_IDVARA"	, AllTrim((cAliasQry)->C1G_VARA))
				oModel:LoadValue('MODEL_T9V', "T9V_EVENTO"	, IIf( Empty( cVerAnt) ,"I","A") )
				oModel:LoadValue('MODEL_T9V', "T9V_ATIVO"	, "1" )
				oModel:LoadValue('MODEL_T9V', "T9V_PROTPN"	, AllTrim(cProtAnt) )
				oModel:LoadValue('MODEL_T9V', "T9V_VERANT"	, AllTrim(cVerAnt) )

				If TAFColumnPos("T9V_VERORI")	
					oModel:LoadValue('MODEL_T9V', "T9V_VERORI"	, (cAliasQry)->C1G_VERSAO )
				EndIf

				// Indica se um Filho está consistente
				lOkChild 	:= .T.
				cErroChild 	:= ""
				While cKeyProc == (cAliasQry)->C1G_FILIAL +(cAliasQry)->C1G_ID + (cAliasQry)->C1G_VERSAO .And. (cAliasQry )->(!Eof()) 						
					If !Empty( (cAliasQry)->T5L_ID )

						// Valida As regras do governo no Item

						If cTpProc == "1"
							If !( (cAliasQry)->C8S_CODIGO $ "03|90|92" )
								lOkChild := .F.
							EndIf	
						ElseIf cTpProc == "2"
							If !( (cAliasQry)->C8S_CODIGO $ "01|02|04|05|08|09|10|11|12|13|90|92" )
								lOkChild := .F.
							EndIf
						Else
							lOkChild := .F.
						EndIf
						If !lOkChild
							If Empty(cErroChild)
								cErroChild += "Validação: "+CRLF
								cErroChild += "Se {tpProc} = [Administrativo], deve ser preenchido com [03, 90, 92]. "+CRLF
								cErroChild += "Se {tpProc} = [Judicial], deve ser preenchido com [01, 02, 04, 05, 08, 09, 10, 11, 12, 13, 90, 92]. "+CRLF
								cErroChild += "Valores Válidos: 01, 02, 03, 04, 05, 08, 09, 10, 11, 12, 13, 90, 92."+CRLF+CRLF
							EndIf
							cErroChild += "Cod. Suspensão..: "+(cAliasQry)->T5L_CODSUS + CRLF
							cErroChild += "Ind. Suspensão..: "+(cAliasQry)->C8S_CODIGO + "-"+(cAliasQry)->C8S_DESCRI
						Else
							/*
							Indicativo de Depósito do Montante Integral: 
								S - Sim; 
								N - Não. 
								Validação: 
									Se {indSusp} = [90], preencher obrigatoriamente com [N]. 
									Se {indSusp} = [02, 03] preencher obrigatoriamente com [S]. 
									Valores Válidos: S, N.
							*/
							If ( (cAliasQry)->C8S_CODIGO $ "90" .And. (cAliasQry)->T5L_INDDEP <> "2" ) ;
								.Or. ( (cAliasQry)->C8S_CODIGO $ "02|03" .And. (cAliasQry)->T5L_INDDEP <> "1" ) ;
								.Or. Empty( (cAliasQry)->T5L_INDDEP ) 
								If Empty(cErroChild)
									cErroChild += "Validação: "+CRLF
									cErroChild += "Se {indSusp} = [90], preencher obrigatoriamente com [N]. "+CRLF
									cErroChild += "Se {indSusp} = [02, 03] preencher obrigatoriamente com [S]."+CRLF 
									cErroChild += "Valores Válidos: S, N. (Não pode ser vazio)"+CRLF+CRLF
								EndIf
								cErroChild += "Cod. Suspensão..: "+(cAliasQry)->T5L_CODSUS + CRLF
								cErroChild += "Ind. Suspensão..: "+(cAliasQry)->C8S_CODIGO + "-"+(cAliasQry)->C8S_DESCRI+ CRLF
								cErroChild += "Ind. Deposito...: "+IIf( (cAliasQry)->T5L_INDDEP =="1","S-Sim",IIf( (cAliasQry)->T5L_INDDEP=="2","N-Não","Vazio"))
								
								lOkChild := .F.
							EndIf

						EndIf

						If lOkChild .Or. !lValid
							If nLine > 0
								oModel:GetModel( "MODEL_T9X" ):lValid:= .T.
								oModel:GetModel( "MODEL_T9X" ):AddLine()
							EndIf
							oModel:LoadValue('MODEL_T9X', "T9X_FILIAL"	, (cAliasQry)->T5L_FILIAL)
							oModel:LoadValue('MODEL_T9X', "T9X_ID"		, (cAliasQry)->T5L_ID	)
							oModel:LoadValue('MODEL_T9X', "T9X_VERSAO"	, cVerReg )
							oModel:LoadValue('MODEL_T9X', "T9X_CODSUS"	, (cAliasQry)->T5L_CODSUS)
							oModel:LoadValue('MODEL_T9X', "T9X_IDSUSP"	, (cAliasQry)->T5L_INDDEC)
							oModel:LoadValue('MODEL_T9X', "T9X_CIDSUS"	, (cAliasQry)->C8S_CODIGO)
							oModel:LoadValue('MODEL_T9X', "T9X_DTDECI"	, Stod((cAliasQry)->T5L_DTDEC) )
							oModel:LoadValue('MODEL_T9X', "T9X_DIDSUS"	, (cAliasQry)->C8S_DESCRI)
							oModel:LoadValue('MODEL_T9X', "T9X_INDDEP"	, (cAliasQry)->T5L_INDDEP)
						
							nLine++
						EndIf
					EndIf
					( cAliasQry )->(DbSkip())
					If lProc 
						oProcess:IncRegua2(STR0003 + cValTochar(nCont++) + "/" + cValTochar(nTotReg))
					EndIf 	
				EndDo	
				
				If lOkChild .Or. !lValid
					If oModel:VldData() 
						FwFormCommit( oModel )
						oModel:DeActivate()
						
						TafEndGRV( "T9V","T9V_PROCID", cIdLog, T9V->(Recno())  )

						DBSelectArea("C1G") 
						C1G->( dbSetOrder(8) ) //C1G_FILIAL+C1G_ID+C1G_ATIVO
						If C1G->( DbSeek( cKeyC1G ) )
						
							While !C1G->(Eof()) .And. C1G->(C1G_FILIAL + C1G_ID + C1G_ATIVO) == cKeyC1G .And. C1G->C1G_ESOCIAL == "1" 
								C1G->(DbSkip())
							EndDo
							TafEndGRV( "C1G","C1G_PROCID", cIdLog, C1G->(Recno())  )
						EndIf
						//cFilAnt := cFilBkp
						TafXLog( cIdLog, cEvento, "MSG"			, "Registro Gravado com sucesso."+CRLF+cKeyProc )
					Else
						aErro   :={}
						cErro := TafRetEMsg( oModel )
						//cFilAnt := cFilBkp
						TafXLog( cIdLog, cEvento, "ERRO"		, "Mensagem do erro: " + CRLF + cErro )						
					EndIf
					If !lOkChild
						TafXLog( cIdLog, cEvento, "ALERTA"			, cErroChild+CRLF+ "Chave: "+CRLF+cKeyLog )					
					EndIf	
				Else

					TafXLog( cIdLog, cEvento, "ERRO"			, cErroChild+CRLF+ "Chave: "+CRLF+cKeyLog )					
					
				EndIf
				oModel:DeActivate()
			Else
				While cKeyProc == (cAliasQry)->C1G_FILIAL +(cAliasQry)->C1G_ID + (cAliasQry)->C1G_VERSAO .And. (cAliasQry )->(!Eof()) 						
					nLine++
					( cAliasQry )->(DbSkip())	
					If lProc
						oProcess:IncRegua2(STR0003 + cValTochar(nCont++) + "/" + cValTochar(nTotReg))
					EndIf 
				EndDo	

				cFilAnt := cFilBkp

				If !Empty( cLogErr ) 
					TafXLog( cIdLog, cEvento, "ERRO"			, cLogErr+CRLF+ "Chave: "+CRLF+cKeyLog )										
				Else
					TafXLog( cIdLog, cEvento, "ALERTA"			, "Evento transmitido e aguardando retorno:"+CRLF+ "Chave: "+CRLF+cKeyLog )										
				EndIf

			EndIf

		EndDo

	EndIf
	(cAliasQry)->(DbCloseArea())	
	cFilAnt := cFilBkp
Return Nil


//---------------------------------------------------------------------
/*/{Protheus.doc} foundVerOri

Retorna o RecNo do registro original

@Param  cAliasEvt  - Alias do Evento anterior
@Param  cFilEvt    - Filial do Evento anterior
@Param  cIdEvt     - Id do Evento anterior
@Param  cReciboEvt - versao original do registro anterior

@Author		Evandro dos Santos O. Teixeira
@Since		18/03/2018
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function foundVerOri(cAliasEvt,cFilEvt,cIdEvt,cReciboEvt)

	Local nRecNo as numeric 
	Local cQuery as character 
	Local cAlias as character 
	
	nRecNo := 0
	cQuery := ""
	cAlias := GetNextAlias()

	cQuery := " SELECT R_E_C_N_O_ RECNO "
	cQuery += " FROM " + RetSqlName(cAliasEvt)
	cQuery += " WHERE " + cAliasEvt + "_FILIAL = '" + xFilial(cAliasEvt, cFilEvt) + "'"
	cQuery += " AND " + cAliasEvt + "_ID = '" + cIdEvt + "'"
	cQuery += " AND " + cAliasEvt + "_VERORI = '"+ cReciboEvt + "' "
	cQuery += " AND " + cAliasEvt + "_ATIVO = '1' "
	cQuery += " AND D_E_L_E_T_ = ' '

	cQuery := ChangeQuery(cQuery)

	TCQuery cQuery New Alias (cAlias)

		If !Empty((cAlias)->RECNO)
			nRecNo := (cAlias)->RECNO
		EndIf 

	(cAlias)->(dbCloseArea())

Return nRecNo

//---------------------------------------------------------------------
/*/{Protheus.doc} ProcValid

Efetua as pré-validações do governo para evitar rejeição.

@Author		Roberto Souza
@Since		07/04/2018
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ProcValid( aLogErro, aDadosUtil )
	Local cLogErr 	as character
	Local aRegras 	as array
	Local Nx		as numeric

	Default aLogErro	:= {}
	Default aDadosUtil	:= {}

	cLogErr	:= ""
	aRegras	:= {}	
	Nx		:= 0

 
 
 
	//-------------------------------------
	// Estrutura aRegras
	// [01] - Regra do governo ou interna TAF tratada no ReinfRules()
	// [02] - Ativo - A regra é inativa quando a mesma já é tratada em algum momento anterior à apuração


	AADD( aRegras , {"REGRA_EXISTE_INFO_CONTRIBUINTE" , .T. } ) 
	/*	O evento somente pode ser recepcionado se existir evento de informações cadastrais do
		contribuinte vigente para a data do evento, ou seja, a data do evento (ou período de
		apuração, no caso de evento periódico) deve estar compreendida entre o {iniValid} e
		{fimValid} do evento de informações do contribuinte.
	*/

//	################################# Pendente
	AADD( aRegras , {"REGRA_PERMITE_ALT_EXCL_CODSUSP" , .T. } ) 
	/*	Não pode haver alteração ou exclusão de {nrProc} + {codSusp} que esteja sendo utilizado
		em outro evento.*/

	AADD( aRegras , {"REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE", .F. } ) 
	/*	Em caso de alteração de período de validade das informações, não deve existir outro
		registro na tabela com o mesmo código de identificação (chave) em período de vigência
		conflitante com o novo período de validade informado.
	
		o Xml Gera data de nova validade quando há alguma alteração então quando ocorre, somente transmitindo e recebendo a rejeição do governo. 
	*/

	AADD( aRegras , {"REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO", .F. } )  
	/*	Em caso de alteração, deve existir registro na tabela com o mesmo código e período de
		validade informados no evento.
		
		o Xml Gera data de nova validade quando há alguma alteração então quando ocorre, somente transmitindo e recebendo a rejeição do governo. 
	*/

	AADD( aRegras , {"REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO", .F. } )  
	/*	Em caso de exclusão, deve existir o registro na tabela com o mesmo código e período de
		validade informados no evento.

		o Xml Gera data de nova validade quando há alguma alteração então quando ocorre, somente transmitindo e recebendo a rejeição do governo. 	
	*/

	AADD( aRegras , {"REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE", .F. } ) 
	/*	Em caso de inclusão, não deve existir outro registro na tabela com o mesmo código de
		identificação (chave) em período de vigência conflitante com o período informado no
		registro atual.
		Tratado pelo modelo MVC / Apuração / Exclusão	
	*/

	AADD( aRegras , {"REGRA_TAB_PERMITE_EXCLUSAO" , .F. } ) 
	/*Em caso de {exclusao}, o registro identificado pelo período de validade deve existir e o
		registro somente pode ser excluído se não houver outros arquivos de eventos enviados
		anteriormente que façam referência ao mesmo. */

	AADD( aRegras , {"REGRA_VALIDA_ID_EVENTO", .F. } )
	/*A identificação única do evento (Id) é composta por 36 caracteres, conforme o que segue:
		IDTNNNNNNNNNNNNNNAAAAMMDDHHMMSSQQQQQ
		ID - Texto Fixo "ID";
		T - Tipo de Inscrição do Empregador (1 - CNPJ; 2 - CPF);
		NNNNNNNNNNNNNN - Número do CNPJ ou CPF do empregador - Completar com
		zeros à direita. No caso de pessoas jurídicas, o CNPJ informado deve conter 8 ou 14
		posições de acordo com o enquadramento do contribuinte para preenchimento do campo
		{ideEmpregador/nrInsc} do evento R-1000, completando-se com zeros à direita, se
		necessário.
		AAAAMMDD - Ano, mês e dia da geração do evento;
		HHMMSS - Hora, minuto e segundo da geração do evento;
		QQQQQ - Número sequencial da chave. Incrementar somente quando ocorrer geração de
		eventos na mesma data/hora, completando com zeros à esquerda.
		OBS.: No caso de pessoas jurídicas, o CNPJ informado deverá conter 8 ou 14 posições de
		acordo com o enquadramento do contribuinte para preenchimento do campo
		{ideEmpregador/nrInsc} do evento S-1000, completando-se com zeros à direita, se
		necessário. */

	AADD( aRegras , {"REGRA_TAF_PROCESSO_NUM_VALIDO", .F. } )
	/*	Informar o número do processo administrativo/judicial. Validação: Validar o número do processo
		NNNNNNN-DD.AAAA.J.TR.OOOO
		http://www.cnj.jus.br/programas-e-acoes/pj-numeracao-unica/perguntas-frequentes
	*/

	AADD( aRegras , {"REGRA_TAF_DTINI_EVENTO", .T. } )
	/*	Preencher com o mês e ano de início da validade das informações prestadas no evento, no formato AAAA-MM. Validação: Deve ser uma data válida, igual ou posterior à data inicial de implantação da EFD-Reinf, no formato AAAA-MM.*/

	AADD( aRegras , {"REGRA_TAF_DTFIM_EVENTO", .T. } )
	/*	Preencher com o mês e ano de término da validade das informações, se houver. Validação: Se informado, deve estar no formato AAAA-MM e ser um período igual ou posterior a {iniValid} */


	AADD( aRegras , {"REGRA_TAF_PROCESSO_IND_SUS", .F. } )
	// Tratado no item da apuração
	/*	Indicativo de suspensão da exigibilidade: 
			01 - Liminar em Mandado de Segurança; 
			02 - Depósito Judicial do Montante Integral; 
			03 - Depósito Administrativo do Montante Integral; 
			04 - Antecipação de Tutela; 
			05 - Liminar em Medida Cautelar; 
			08 - Sentença em Mandado de Segurança Favorável ao Contribuinte; 
			09 - Sentença em Ação Ordinária Favorável ao Contribuinte e Confirmada pelo TRF; 
			10 - Acórdão do TRF Favorável ao Contribuinte; 
			11 - Acórdão do STJ em Recurso Especial Favorável ao Contribuinte; 
			12 - Acórdão do STF em Recurso Extraordinário Favorável ao Contribuinte; 
			13 - Sentença 1ª instância não transitada em julgado com efeito suspensivo; 
			90 - Decisão Definitiva a favor do contribuinte; 
			92 - Sem suspensão da exigibilidade. 
			Validação: 
				Se {tpProc} = [1], deve ser preenchido com [03, 90, 92]. 
				Se {tpProc} = [2], deve ser preenchido com [01, 02, 04, 05, 08, 09, 10, 11, 12, 13, 90, 92]. 
				Valores Válidos: 01, 02, 03, 04, 05, 08, 09, 10, 11, 12, 13, 90, 92.
	*/

	AADD( aRegras , {"REGRA_TAF_PROCESSO_IND_DEP", .F. } )
	// Tratado no item da apuração	
	/* Indicativo de Depósito do Montante Integral: 
		S - Sim; 
		N - Não. 
		Validação: 
			Se {indSusp} = [90], preencher obrigatoriamente com [N]. 
			Se {indSusp} = [02, 03] preencher obrigatoriamente com [S]. 
			Valores Válidos: S, N.
	*/

	If FindFunction( "ReinfRules" )
		For Nx := 1 To Len( aRegras )
			If aRegras[nx][02]
				cLogErr += ReinfRules( "C1G", aRegras[Nx][01] , @aLogErro, aDadosUtil, "C1G", .F. )
			EndIf
		Next
	EndIf			
Return( cLogErr ) 