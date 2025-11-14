#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "FINA460.CH"


Static nTamLiq 	:= 0
Static lF460NUM	:= NIL
Static __cMarca 	:=  GetMark()

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA460LOAD()
Funções para a carga do modelo de liquidação a receber

@author Pâmela Bernardo
@since 15/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function FINA460LOAD()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F460Mtela()
Funções para a carga do modelo de liquidação a receber

@author Pâmela Bernardo
@since 15/10/2015
@version P12.1.8
@param cAliasFO1: tabela temporária, para carga de dados
@param oModelLiq: Modelo Ativo
@param cCLient: Cliente usado para geração dos títulos
@param cLoja: Loja do cliente usado para geração dos títulos
@param nMoeda: Moeda usada na geração de títulos
@param cNaturez: Natureza usada na geração de títulos
@param nOpc: 1 para load de gravação de liquidação/simulação ou 2 para simulação já existente

/*/
//-------------------------------------------------------------------

Function F460Mtela(cAliasFO1, oModelLiq, cCLient, cLoja, nMoeda,cNaturez, lCmC7 )
	
	Local nX		:= 0
	Local oFO0		:= Nil
	Local oFO1		:= Nil
	Local cChaveFK7	:= ""
	Local cChaveTit	:= ""
	Local cNomeCli	:= ""
	Local aArea		:= GetArea()
	Local cProcesso	:= ""
	Local cVersao 	:= '0001'
	Local cMvJurTipo	:= SuperGetMv("MV_JURTIPO",,"")  // calculo de Multa do Loja , se JURTIPO == L
	Local lMulLoj	:= SuperGetMv("MV_LJINTFS", ,.F.)
	Local nLimVld   := SuperGetMV("MV_LMVLDLQ",.F.,0)
	Local nTxMulta 	:= 0 
	Local nTxJuros  := 0
	Local nTotLiq	:= 0
	Local cNLiquid	:= ""
	Local lUsaMark	:= (FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("A460Liquid"))
	Local cOrigem:= ""
	
	If FwIsInCallStack("A460Liquid") 
		cNLiquid := F460NumLiq()
		
	EndIf
	
	Default cAliasFO1	 := ""
	Default cCLient	     := ""
	Default cLoja		 := ""
	Default nMoeda	 	 := 1
	Default cNaturez	 := ""
	Default lCMC7		 := .F.
	
	oFO0 := oModelLiq:GetModel('MASTERFO0')
	oFO1 := oModelLiq:GetModel('TITSELFO1')
	
	If SubStr(FunName(),1,8) $ "FINA740|FINA460"
		cOrigem:= "FINA460"
	Else
		cOrigem := SubStr(FunName(),1,8)
	EndIf
	
	cNomeCli:= Posicione("SA1",1,xFilial("SA1") + cClient + cLoja, "A1_NOME")
	
	If cMvJurTipo == "L"
		nTxJuros := SuperGetMV("MV_LJJUROS", NIL, 0)
	Endif
	
	If cMvJurTipo == "L" .Or. lMulLoj
		nTxMulta := SuperGetMV("MV_LJMULTA",.F.,0)
	EndIf
	
	cProcess := FINIDPROC("FO0","FO0_PROCES",cVersao)
	
	oFO0:LoadValue("FO0_PROCES"	, cProcess	)
	oFO0:LoadValue("FO0_VERSAO"	, cVersao		)
	oFO0:LoadValue("FO0_RAZAO"  , cNomeCli   )
	oFO0:LoadValue("FO0_CLIENT"	, cClient	)
	oFO0:LoadValue("FO0_LOJA"	, cLoja  	)
	oFO0:LoadValue("FO0_NATURE"	, cNaturez	)
	oFO0:LoadValue("FO0_MOEDA"	, nMoeda	)
	oFO0:LoadValue("FO0_DATA"	, dDataBase	)
	oFO0:LoadValue("FO0_DTVALI"	, dDataBase+nLimVld	)//Data atual + Limite de dias para vencimento 
	oFO0:LoadValue("FO0_TXJUR"	, nTxJuros	)
	oFO0:LoadValue("FO0_TXMUL"	, nTxMulta	)
	oFO0:LoadValue("FO0_NUMLIQ"	, cNLiquid	)
	oFO0:LoadValue("FO0_ORIGEM"	, cOrigem	)
	
	If FwIsInCallStack("TMKA271D") .And. Type("cCodLig") == "C"
		oFO0:LoadValue("FO0_CODLIG" , cCodLig )
	EndIf
	
	dbSelectArea(cAliasFO1)		
	If nValorMax > 0
		DbEval({ |a| FA460DBEVA(cAliasFO1, nValorMax, @nQtdTit)})
	EndIf		
	(cAliasFO1)->(dbGoTop())

	While !(cAliasFO1)->(Eof())
	
		cChaveTit := xFilial("SE1",(cAliasFO1)->FO1_FILORI) + "|" + (cAliasFO1)->FO1_PREFIX + "|" + (cAliasFO1)->FO1_NUM     + "|" + (cAliasFO1)->FO1_PARCEL + "|" + ;
			  			(cAliasFO1)->FO1_TIPO    + "|" + (cAliasFO1)->FO1_CLIENTE + "|" + (cAliasFO1)->FO1_LOJA
		cChaveFK7 := FINGRVFK7("SE1", cChaveTit,  xFilial("SE1",(cAliasFO1)->FO1_FILORI))
	
		If !oFO1:IsEmpty()
			oFO1:AddLine()
		EndIf
						
		oFO1:LoadValue("FO1_MARK"	,  (cAliasFO1)->FO1_MARK/*!lUsaMark*/	)			
		oFO1:LoadValue("FO1_PROCES"	,  oFO0:GetValue("FO0_PROCES")	)
		oFO1:LoadValue("FO1_VERSAO"	,  oFO0:GetValue("FO0_VERSAO")	)
		oFO1:LoadValue("FO1_FILORI"	, (cAliasFO1)->FO1_FILORI	)
		oFO1:LoadValue("FO1_PREFIX"	, (cAliasFO1)->FO1_PREFIX	)
		oFO1:LoadValue("FO1_NUM"		, (cAliasFO1)->FO1_NUM		)
		oFO1:LoadValue("FO1_PARCEL"	, (cAliasFO1)->FO1_PARCEL	)
		oFO1:LoadValue("FO1_TIPO"	, (cAliasFO1)->FO1_TIPO		)
		oFO1:LoadValue("FO1_CLIENT"	, (cAliasFO1)->FO1_CLIENT	)
		oFO1:LoadValue("FO1_LOJA"	, (cAliasFO1)->FO1_LOJA		)
		oFO1:LoadValue("FO1_NATURE"	, (cAliasFO1)->FO1_NATURE	)
		oFO1:LoadValue("FO1_IDDOC"	, cChaveFK7					)
		oFO1:LoadValue("FO1_MOEDA"	, (cAliasFO1)->FO1_MOEDA		)
		oFO1:LoadValue("FO1_TXMOED"	, (cAliasFO1)->FO1_TXMOED	)
		oFO1:LoadValue("FO1_EMIS"	, (cAliasFO1)->FO1_EMIS		)
		oFO1:LoadValue("FO1_VENCTO"	, (cAliasFO1)->FO1_VENCTO	)
		oFO1:LoadValue("FO1_VENCRE"	, (cAliasFO1)->FO1_VENCRE	)
		oFO1:LoadValue("FO1_SALDO"  , (cAliasFO1)->FO1_SALDO		)
		oFO1:LoadValue("FO1_BAIXA"	, (cAliasFO1)->FO1_BAIXA		)
		oFO1:LoadValue("FO1_VLBAIX"	, (cAliasFO1)->FO1_VLBAIX	)
		oFO1:LoadValue("FO1_HIST"	, (cAliasFO1)->FO1_HIST		)
		oFO1:LoadValue("FO1_TXJUR"	, (cAliasFO1)->FO1_TXJUR		)
		oFO1:LoadValue("FO1_VLDIA"	, (cAliasFO1)->FO1_VLDIA		)
		oFO1:LoadValue("FO1_VLJUR"	, (cAliasFO1)->FO1_VLJUR		)
		oFO1:LoadValue("FO1_TXMUL"	, (cAliasFO1)->FO1_TXMUL		)
		oFO1:LoadValue("FO1_VLMUL"	, (cAliasFO1)->FO1_VLMUL		)
		oFO1:LoadValue("FO1_DESCON"	, (cAliasFO1)->FO1_DESCON   )
		oFO1:LoadValue("FO1_VLABT"	, (cAliasFO1)->FO1_VLABT		)
		oFO1:LoadValue("FO1_ACRESC"	, (cAliasFO1)->FO1_ACRESC	)
		oFO1:LoadValue("FO1_DECRES"	, (cAliasFO1)->FO1_DECRES	)
		oFO1:LoadValue("FO1_VALCVT"	, (cAliasFO1)->FO1_VALCVT	)
		oFO1:LoadValue("FO1_TOTAL"	, (cAliasFO1)->FO1_TOTAL		)		
		oFO1:LoadValue("FO1_VACESS" , (cAliasFO1)->FO1_VACESS	)
		
		If FwIsInCallStack("TMKA271D")
			oFO1:LoadValue("FO1_DESJUR"	, (cAliasFO1)->FO1_DESJUR	)
		EndIf

		//Totalizador de valor a liquidar
		If (cAliasFO1)->FO1_MARK .or. !lUsaMark
			nTotLiq += (cAliasFO1)->FO1_TOTAL
		Endif
	
		(cAliasFO1)->(dbSkip())
	
	Enddo

	oFO0:LoadValue("FO0_VLRLIQ"	,nTotLiq )
	oFO0:LoadValue("FO0_VLRNEG"	, 0)

	oFO1:SetNoInsertLine(.T.)
	oFO1:SetNoDeleteLine(.T.)
		
	RestArea(aArea)
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} F460TitGer()

Rotina que realiza carga das parcelas no grid de títulos gerados

@author julio.teixeira
@since 21/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460TitGer(oModel, cCampo, nLinFO1,lUsaCmC7,lMarkAll)

Local lRet			:= .T.
Local lFA460Con	:= ExistBlock("FA460Con")
Local lClear		:= .T.
Local oModelFO0 	:= oModel:GetModel('MASTERFO0')
Local oModelFO1 	:= oModel:GetModel('TITSELFO1')
Local oModelFO2	:= oModel:GetModel('TITGERFO2')
Local oView 		:= FWViewActive()

Local cCondicao 	:= oModelFO0:GetValue("FO0_COND")
Local cPrefix		:= ''
Local cNum			:= ''
Local cTipoTit	:= ''
Local cLastParc	:= ''
Local cMensagem	:= ''
Local cQuery		:= ''
Local cTMPNum	   	:= ''
Local cNumLiq		:= ''

Local nMarcas		:= 0
Local nCount		:= 0
Local nValParc	:= 0
Local nDifer		:= 0
Local nCond		:= 0
Local nTxJrg		:= oModelFO0:GetValue("FO0_TXJRG")
Local nMoedaFO0	:= oModelFO0:GetValue("FO0_MOEDA")
Local nValJur		:= 0
Local nTxJur		:= 0
Local nTxMul		:= 0
Local nLinAtu		:= 0

Local cE1Chv		:= ""
Local cCliente	:= ''
Local cLoja		:= ''
Local cNumRa		:= ''
Local cPerLet		:= ''
Local cTurma		:= ''
Local cIDAPLIC	:= ''
Local nRecAux		:= 0
Local nZ			:= 0
Local nOpera		:= oModel:GetOperation()
Local nTotNeg		:= 0
Local nTotLiq		:= 0
Local cPfrTMK		:= SuperGetMv("MV_TMKPRTR",.F.,"REN")
Local lGeraSEF	:= SuperGetMv("MV_GRSEFLQ",.F., .F. )
Local aAreaAtu	:= {}
Local lNoAltGrid 	:= (!(FwIsInCallStack("F460AIncl")) .and. !(FwIsInCallStack("A460Liquid")) .and. !(FwIsInCallStack("F460AltSim")) .and. !(FwIsInCallStack("F460VerSim")) .and. !(FwIsInCallStack("TMKA271D")) ) 

Default cCampo		:= ""
Default nLinFO1		:= 0
Default lUsaCmC7	:= .F.
Default lMarkAll	:= .F.
nRecAux			:= SE1->(Recno())

cE1Chv 			:=  xFilial("SE1",oModelFO1:GetValue("FO1_FILORI"))+oModelFO1:GetValue("FO1_PREFIX")+oModelFO1:GetValue("FO1_NUM")+oModelFO1:GetValue("FO1_PARCEL")+oModelFO1:GetValue("FO1_TIPO")

SE1->(DbSetOrder(1))
SE1->(MsSeek(cE1Chv))

cCliente		:= SE1->E1_CLIENTE
cLoja			:= SE1->E1_LOJA
cPrefix			:= mv_par08

If GetNewPar("MV_RMCLASS",.F.)
	cNumRa		:= SE1->E1_NUMRA
	cPerLet		:= SE1->E1_PERLET
	cTurma		:= SE1->E1_TURMA
	cIDAPLIC	:= SE1->E1_IDAPLIC
EndIf

If GetNewPar('MV_RMBIBLI',.F.) .And. AllTrim(Upper(Posicione("SE1", 1, cE1Chv, "E1_ORIGEM") ) ) == 'L' .And. (oModelFO1:GetValue("FO1_MARK"))
	Aviso(STR0188,STR0189,{STR0190}) //"Não é permitido liquidar/renegociar títulos nativos do RM Biblios"
	lRet := .F.
	oModelFO1:SetValue("FO1_MARK", .F.)
	If !lOpcAuto
		oView:Refresh()
	EndIf
ElseIf GetNewPar('MV_RMCLASS',.F.)

	//Validação para integração do Protheus x RM Classis via mensagem única
	//A validação na verdade ocorre antes da chamda da integdef, durante a seleção dos títulos para liquidação
	If SE1->(MsSeek(cE1Chv))
	
		If (Empty(cNumRa) .And. Empty(cPerLet) .And. Empty(cTurma) .And. Empty(cIDAPLIC)) .And.;
			(!Empty(SE1->E1_NUMRA) .And. !Empty(SE1->E1_PERLET) .And. !Empty(SE1->E1_TURMA) .And. !Empty(E1_IDAPLIC))
			Aviso(STR0221,STR0222,{'Ok'})	//'Integração Protheus x RM Classis'###'Não é permitido selecionar títulos oriundos da integração com títulos distintos'
			lRet := .F.
		EndIf
	
		If SE1->(E1_CLIENTE+E1_LOJA) != cCliente+cLoja
			Aviso(STR0221,STR0223,{'Ok'})	//'Integração Protheus x RM Classis'###'Não é permitido selecionar títulos de clientes diferentes'
			lRet := .F.
		EndIf
	
		If SE1->E1_NUMRA != cNumRa
			Aviso(STR0221,STR0224,{'Ok'})	//'Integração Protheus x RM Classis'###'É permitido renegociar apenas títulos que pertençam a um mesmo número de RA'
			lRet := .F.				
		EndIf
	
		If SE1->E1_PERLET != cPerLet
			Aviso(STR0221,STR0225,{'Ok'})	//'Integração Protheus x RM Classis'###'É permitido renegociar apenas títulos que pertençam a um mesmo Período Letivo'
			lRet := .F.				
		EndIf
	
		If SE1->E1_TURMA != cTurma
			Aviso(STR0221,STR0226,{'Ok'})	//'Integração Protheus x RM Classis'###'É permitido renegociar apenas títulos que pertençam a uma mesma Turma'
			lRet := .F.								
		EndIf
	
		If SE1->E1_IDAPLIC != cIDAPLIC
			Aviso(STR0221,STR0227,{'Ok'})	//'Integração Protheus x RM Classis'###'É permitido renegociar apenas títulos que pertençam a uma mesma Matriz Aplicada'
			lRet := .F.								
		EndIf
						
	EndIf
	
EndIf

If  cCampo == "FO1_MARK" .And. oModelFO1:GetValue("FO1_TOTAL") < 0
	cMensagem	:= STR0231 + CRLF
	cMensagem	+= STR0232
	  
	lRet	:= .F.
	Help(" ",1,"F460ANEG",,cMensagem, 1, 0) 	//"Não é possivel selecionar esse titulo. O valor a negociar está negativo.  "	
	oModelFO1:SetValue("FO1_MARK", .F.)		//"Favor verificar os valores acessorios cadastrados para esse títuo. "                                                                                                                                                                                                                                                                                                                                                                                                                                               
	If !lOpcAuto
		oView:Refresh()
	EndIf	
EndIf

If cCampo == "FO1_MARK" .And. lRet
	
	If (SE1->( SimpleLock())) .And. oModelFO1:GetValue("FO1_MARK") .AND. (Empty(SE1->E1_TIPOLIQ) .OR. SE1->E1_SALDO <> 0)
		lRet := .T.
	ElseIf (SE1->( SimpleLock())) .and. !oModelFO1:GetValue("FO1_MARK") .And. (Empty(SE1->E1_TIPOLIQ) .OR. SE1->E1_SALDO <> 0)
		SE1->(MsUnlock())
		lRet := .T.
	ElseIf !(SE1->( SimpleLock())) .Or. !Empty(SE1->E1_TIPOLIQ)
		
		If !lMarkAll 
			Help(" ",1,"F460MARCA",,STR0239, 1, 0) 
		EndIf	
		oModelFO1:SetValue("FO1_MARK", .F.)
	//	lNoMark := .T.
		If !lOpcAuto
			oView:Refresh()
		Endif		      
		lRet := .F.
	EndIF
	
Endif	
If eMPTY(oModelFO0:GetValue("FO0_TIPO"))
	cTipoTit	:= oModelFO2:GetValue("FO2_TIPO")	
Else
	cTipoTit	:= oModelFO0:GetValue("FO0_TIPO")
EndIf

If lRet 
	aAreaAtu 	:= GetArea()
	//Query verifica qual o codigo MAX da SE1 com o prefixo LIQ e TIPO FT para o cliente.
	cQuery := " SELECT MAX(E1_NUM) AS NUMMAX " 		+ CRLF
	cQuery += " FROM " + RetSqlName("SE1") + " SE1 "	+ CRLF
	cQuery += " WHERE " 									+ CRLF
	cQuery += " SE1.E1_FILIAL 	= '" + xFilial("SE1",oModelFO1:GetValue("FO1_FILORI")) + "' AND " + CRLF
	cQuery += " SE1.E1_TIPO 		= '" + cTipoTit   + "' AND " + CRLF
	cQuery += " SE1.E1_PREFIXO 	= '" + cPrefix + "' AND " + CRLF
	cQuery += " SE1.D_E_L_E_T_	= ''                     " + CRLF

	cQuery 	:= ChangeQuery(cQuery)
	cTMPNum	:= GetNextAlias()
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTMPNum, .F., .T.)
	
	cNumLiq	:= SOMA1((cTMPNum)->NUMMAX)
	
	While !MayIUseCode( oModelFO1:GetValue("FO1_FILORI") + cPrefix + cNumLiq)  //verifica se esta na memoria, sendo usado
			// busca o proximo numero disponivel 
			cNumLiq := Soma1(cNumLiq)
	EndDo
	
	(cTMPNum)->( dbCloseArea() )
	
	If !Empty(cTipoTit)
		cNum		:= cNumLiq //oModelFO2:GetValue("FO2_NUM")
	EndIf
	RestArea(aAreaAtu)

	oModelFO2:Goline(1)
	oModelFO2:SetNoInsertLine(.F.)
	oModelFO2:SetNoDeleteLine(.F.)
		
	If cCampo == "FO0_COND" .AND. nOpera == MODEL_OPERATION_INSERT
		oModelFO2:ClearData( .T. )//Limpa o grid com as parcelas calculadas
		oModelFO0:LoadValue("FO0_VLRNEG", 0 )
		
	ElseIf cCampo == "FO1_MARK"
	
		nTotLiq := oModelFO0:GetValue("FO0_VLRLIQ")
	
		If oModelFO1:GetValue("FO1_MARK")
			nTotLiq += oModelFO1:GetValue("FO1_TOTAL")
		Else
			nTotLiq -= oModelFO1:GetValue("FO1_TOTAL")
			
			If !lUsaCmC7
				nLinAtu	:= oModelFO1:GetLine()
				For nCount := 1 To oModelFO1:Length()
					oModelFO1:GoLine(nCount)
					If oModelFO1:GetValue("FO1_MARK")
						nMarcas++
					EndIf
				Next nCount
				oModelFO1:GoLine(nLinAtu)
				
				If nMarcas == 0
					oModelFO2:ClearData( .T. )//Limpa o grid com as parcelas calculadas
					oModelFO0:LoadValue("FO0_VLRNEG", 0 )
				EndIf
			Endif
		EndIf
		
		oModelFO0:LoadValue("FO0_VLRLIQ", nTotLiq)
		
	EndIf
	
	SE4->( dbSetOrder( 1 ) )
	If SE4->( MsSeek( xFilial("SE4") + cCondicao  ) )
	
		If SE4->E4_TIPO == "9"
			oModelFO0:LoadValue("FO0_COND",Space(3))
			If !lOpcAuto
				oView:Refresh()
			EndIf		
			Help(" ",1,"FA460TIPO",,STR0219, 1, 0) 	//'Condição não permitida'
			lRet:= .F.
		ElseIf SE4->E4_TIPO == "A"
			oModelFO0:LoadValue("FO0_COND",Space(3))
			Help(" ",1,"FA460TIPO",,STR0186, 1, 0)	// As condicoes de pagamento do tipo A são exclusivas dos modulos SIGAVEI e SIGAOFI.
			If !lOpcAuto
				oView:Refresh()
			EndIf
			lRet:= .F.
		EndIf
		
		If Empty(cCondicao) .AND. lRet
			aParcelas := {{dDataBase,nValor}}
		ElseIf !Empty(cCondicao) .AND. lRet
			nValor := 0
			nLinAtu	:= oModelFO1:GetLine()
			For nCond := 1 to oModelFO1:Length()
				oModelFO1:GoLine(nCond)
				If oModelFO1:GetValue("FO1_MARK")
					nValor += oModelFO1:GetValue("FO1_TOTAL")
				EndIf
			Next nCond
			oModelFO1:GoLine(nLinAtu)
			
			aParcelas := Condicao( nValor, cCondicao, , dDataBase )
			//------------------------------------------------------------------------------------------------------------
			// Corrige possiveis diferencas entre o valor selecionado e o apurado após a divisao das parcelas
			//------------------------------------------------------------------------------------------------------------
			For nCond := 1 to Len(aParcelas)
				nValParc += aParcelas [ nCond, 2]
			Next nCond
			If nValParc != nValor
				nDifer := round(nValor - nValParc,2)
				aParcelas [ Len(aParcelas), 2 ] += nDifer
			EndIf
		EndIf
		
		If nValor > 0 .AND. lRet
		
			nTotNeg := 0
		
			For nCond := 1 To Len(aParcelas)
				// Alterar Verificar quando houve alteração na condição de pagamento para não limpar o submodelo. Ao inves disso apenas alterar os valores
				If cCampo == "FO0_COND" .AND. nOpera == MODEL_OPERATION_INSERT
					If !oModelFO2:IsEmpty()
				 		oModelFO2:AddLine()
				 		oModelFO2:GoLine(nCond)
				 	EndIf
				Else
					If nCond > 1 .AND. nCond > oModelFO2:Length()
						oModelFO2:AddLine()
					EndIf
					oModelFO2:GoLine(nCond)
					If oModelFO2:IsDeleted()
						oModelFO2:UnDeleteLine()
					EndIf
				EndIf
				
				If !Empty(cPrefix)
					oModelFO2:LoadValue("FO2_PREFIX", Alltrim(cPrefix))
				EndIf
				
				If FwIsInCallStack("TMKA271D") .And. Type("cPrfTMK") == "C"
					oModelFO2:LoadValue("FO2_PREFIX",cPrfTMK)
				EndIf
				
				If !Empty(cNum) 
								
					//Gero numero da Parcela
					F460GerParc(oModelFO2,oModelFO2:GetLine(),cPrefix,@cNum,cTipoTit,@cLastParc,.T.)
					oModelFO2:LoadValue("FO2_TIPO", Alltrim(cTipoTit))
					oModelFO2:LoadValue("FO2_NUM", Alltrim(cNum))
					oModelFO2:LoadValue("FO2_PARCEL",cLastParc)
				Endif

				If Alltrim(oModelFO2:GetValue("FO2_TIPO")) == Alltrim(MVCHEQUE) .And. !lGeraSEf
					oModelFO2:LoadValue("FO2_NUMCH",Alltrim(cNum))
				EndIf			
				oModelFO2:LoadValue("FO2_IDSIM" ,FWUUIDV4() ) //Chave ID tabela FK1.
				oModelFO2:LoadValue("FO2_PROCES",oModelFO0:GetValue("FO0_PROCES")) //Processo
				oModelFO2:LoadValue("FO2_VERSAO",oModelFO0:GetValue("FO0_VERSAO")) //Versão
				oModelFO2:LoadValue("FO2_VENCTO",aParcelas[nCond,1])	// data
				oModelFO2:LoadValue("FO2_VALOR" ,aParcelas[nCond,2])		// valor da parcela
				
				oModelFO2:LoadValue("FO2_TXJUR" ,nTxJrg)
				nValJur := faJuros(	oModelFO2:GetValue("FO2_VALOR"),oModelFO2:GetValue("FO2_VALOR"),oModelFO2:GetValue("FO2_VENCTO"),;
									, oModelFO2:GetValue("FO2_TXJUR"),oModelFO0:GetValue("FO0_MOEDA"),,dDatabase,,,;
									oModelFO2:GetValue("FO2_VENCTO"),,,,,,/*Recalculo .T. */ , .T. /*Liquidação*/)
				oModelFO2:LoadValue("FO2_VLJUR" ,Round(NoRound(xMoeda(nValJur,nMoedaFO0,nMoedaFO0,,3),3),2))
				
				oModelFO2:LoadValue("FO2_VLPARC",aParcelas[nCond,2] + oModelFO2:GetValue("FO2_VLJUR")	)
				oModelFO2:LoadValue("FO2_TOTAL" ,aParcelas[nCond,2] + oModelFO2:GetValue("FO2_VLJUR")	)// valor total negociado
				
				nTotNeg += oModelFO2:GetValue("FO2_TOTAL")

			Next nCond
			
			oModelFO0:LoadValue("FO0_VLRNEG" ,nTotNeg)	// valor total negociado
			
			If Len(aParcelas) < oModelFO2:Length()
				For nCond:= Len(aParcelas)+1 To oModelFO2:Length()
					oModelFO2:GoLine(nCond)
					
					oModelFO2:DeleteLine()
				
				Next nCond
			EndIf
		EndIf
		nValorLiq	:= 0
		nNroParc	:= 0
	EndIf
	
	oModelFO1:SetNoInsertLine(.T.)
	oModelFO1:SetNoDeleteLine(.T.)
	
	If cCampo == "FO0_COND" .OR. cCampo == "FO0_TXMUL" .OR. cCampo == "FO0_TXJUR"
		oModelFO1:GoLine(1)
	EndIf
	
	If lNoAltGrid 
		oModelFO2:SetNoInsertLine(.T.)
		oModelFO2:SetNoDeleteLine(.T.)
	Endif
	oModelFO2:GoLine(1)
	
	// Ponto de Entrada para validacao ao confirmar selecao de titulos para liquidacao
	If lRet .And. ExistBlock( "F460LQOK" )
		lRet := ExecBlock( "F460LQOK" )
		
		oModelFO1:SetValue("FO1_MARK", lRet )
		
		If !lRet
			nTotLiq := oModelFO0:GetValue("FO0_VLRLIQ")
			nTotLiq -= oModelFO1:GetValue("FO1_TOTAL")
			oModelFO0:LoadValue("FO0_VLRLIQ", nTotLiq)
		Endif
		
	EndIf
	
	If !lOpcAuto 
		oView:Refresh()
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FA460LOAD()
Funções para a carga do modelo de liquidação a receber	

@author Pâmela Bernardo
@since 15/10/2015
@version P12.1.8
@param oModelLiq: Modelo Ativo

//-------------------------------------------------------------------
/*/
Function FA460LOAD(oModelLiq )
	Local nX			:= 0
	Local oFO0			:= Nil
	Local oFO1			:= Nil
	Local oFO2			:= Nil
	Local cChaveFK7		:= ""
	Local cChaveTit		:= ""
	Local cNLiquid		:= ""
	Local aArea			:= GetArea()
	Local nMoeda		:= 0
	Local nValorNeg		:= 0
	Local nValorLiq		:= 0
	Local nValTotal		:= 0
	Local nValParc		:= 0
	Local lUsaMark		:= (FwIsInCallStack("F460AEfet")  .Or. FwIsInCallStack("F460AltSim"))
	Local lVerSimul		:= (FwIsInCallStack('F460VerSim') .or. FwIsInCallStack('F460ABlqCan'))
	Local INCLUI		:= oModelLiq:GetOperation() == MODEL_OPERATION_INSERT
	Default oModelLiq	:= FWLoadModel("FINA460A")
	
	
	oFO0 := oModelLiq:GetModel('MASTERFO0')
	oFO1 := oModelLiq:GetModel('TITSELFO1')
	oFO2 := oModelLiq:GetModel('TITGERFO2')
	
	If FwIsInCallStack("F460AEfet")
		cNLiquid := F460NumLiq()
	ElseIf FwIsInCallStack("A460Liquid") .And. lF460NUM
		cNLiquid := ExecBlock("F460NUM",.F.,.F.,{cNLiquid})
	Else
		cNLiquid := FO0->FO0_NUMLIQ
	Endif
	nMoeda := oFO0:GetValue("FO0_MOEDA")

	oFO0:LoadValue("FO0_NUMLIQ"	, cNLiquid	)
	
	dbSelectArea("SE1")
	SE1->(DbSetOrder(1))
	dbSelectArea("FK7")
	FK7->(DbSetOrder(1))
	
	For nX := 1 To oFO1:Length()
		oFO1:Goline(nX)
		If FK7->(MsSeek(xFilial("FK7",oFO1:GetValue("FO1_FILORI"))+ oFO1:GetValue("FO1_IDDOC")))
			cChaveTit:= FinFK7Key(FK7->FK7_CHAVE,"")
			
			If SE1->(DbSeek(AllTrim(cChaveTit)))
				If lUsaMark .or. lVerSimul
					If lUsaMark
						oFO1:LoadValue("FO1_MARK",  .T.	)
					Endif
					nValorLiq += oFO1:GetValue("FO1_TOTAL")	
				EndIf
				
				oFO1:LoadValue("FO1_PREFIX"	, SE1->E1_PREFIXO				)
				oFO1:LoadValue("FO1_NUM"	, SE1->E1_NUM					)
				oFO1:LoadValue("FO1_PARCEL"	, SE1->E1_PARCELA				)
				oFO1:LoadValue("FO1_TIPO"	, SE1->E1_TIPO					)
				oFO1:LoadValue("FO1_CLIENT"	, SE1->E1_CLIENTE				)
				oFO1:LoadValue("FO1_LOJA"	, SE1->E1_LOJA					)
				oFO1:LoadValue("FO1_EMIS"	, SE1->E1_EMISSAO				)
				oFO1:LoadValue("FO1_VENCTO"	, SE1->E1_VENCTO				)
				oFO1:LoadValue("FO1_VENCRE"	, SE1->E1_VENCREA				)
				oFO1:LoadValue("FO1_BAIXA"	, SE1->E1_BAIXA					)
				oFO1:LoadValue("FO1_VLBAIX"	, SE1->E1_VALOR - SE1->E1_SALDO	)
				oFO1:LoadValue("FO1_VALCVT"	, Round(NoRound(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,nMoeda,,3),3),2))
				oFO1:LoadValue("FO1_HIST"	, SE1->E1_HIST					)
				oFO1:LoadValue("FO1_NATURE"	, SE1->E1_NATUREZ				)
				
			Endif
		Endif
	
	Next nX

	If !INCLUI
		For nX := 1 To oFO2:Length()
			oFO2:Goline(nX)
			nValParc := oFO2:GetValue("FO2_VALOR") + oFO2:GetValue("FO2_VLJUR")
			oFO2:LoadValue("FO2_VLPARC", nValParc)
			nValTotal := nValParc + oFO2:GetValue("FO2_ACRESC") - oFO2:GetValue("FO2_DECRES")
			nValorNeg += oFO2:GetValue("FO2_TOTAL")
		Next
	Endif	

	oFO0:LoadValue("FO0_VLRLIQ"	, nValorLiq	)
	oFO0:LoadValue("FO0_VLRNEG"	, nValorNeg	)
		
	RestArea(aArea)
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} FA460GRV()
Funções para gravação da simulação

@author Pâmela Bernardo
@since 27/10/2015
@version P12.1.8
@param oModel: Modelo Ativo

//-------------------------------------------------------------------
/*/
Function FA460GRV(oModel )

	Local oSubFO0		:= oModel:GetModel("MASTERFO0")
	Local oSubFO1		:= oModel:GetModel("TITSELFO1")
	Local oSubFO2		:= oModel:GetModel("TITGERFO2")
	Local aFO0Fields	:= oModel:GetModel("MASTERFO0"):oFormModelStruct:GetFields()
	Local aFO1Fields	:= oModel:GetModel("TITSELFO1"):oFormModelStruct:GetFields()
	Local aFO2Fields	:= oModel:GetModel("TITGERFO2"):oFormModelStruct:GetFields()
	Local nCampo		:= 0
	Local nDados		:= 0			
	Local aArea		:= GetArea()
	Local cCampo		:= ""
	
	//inicia a gravação da FO0
	FO0->(RecLock("FO0",.T.))
	
	For nCampo := 1 To Len(aFO0Fields) 
		cCampo := aFO0Fields[nCampo][3]
		FO0->&(cCampo) := oSubFO0:GetValue(cCampo)
	Next nX
	
	FO0->FO0_FILIAL	:= xFilial("FO0")
	If lRecalcula .And. FwIsInCallStack("F460AEfet")	//Efetivação com recalculo, status é gravado como gerado
		FO0->FO0_STATUS := "4"
	EndIf
	FO0->(MsUnLock())
	
	//Inicia a gravação da FO1
	For nDados := 1 to oSubFO1:Length()
		oSubFO1:GoLine(nDados)
		FO1->(RecLock("FO1" , .T.))
		
		For nCampo := 1 to Len(aFO1Fields)
			cCampo := aFO1Fields[nCampo][3]
			FO1->&(cCampo) := oSubFO1:GetValue(cCampo)
		Next nCampo
		
		FO1->FO1_FILIAL := xFilial("FO1")
		FO1->(MsUnlock("FO1"))
	Next nDados

	//Inicia a gravação da FO2
	For nDados := 1 to oSubFO2:Length()
		oSubFO2:GoLine(nDados)
		If !oSubFO2:IsDeleted()
			FO2->(RecLock("FO2" , .T.))
			
			For nCampo := 1 To Len(aFO2Fields)
				cCampo := aFO2Fields[nCampo][3]
				FO2->&(cCampo) := oSubFO2:GetValue(cCampo)
			Next nCampo
			
			FO2->FO2_FILIAL := xFilial("FO2")
			FO2->(MsUnlock("FO2"))
		EndIf
	Next nDados
	
	RestArea(aArea)
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} FinxRJur
Funções para gravação da simulação

@author Rodrigo Pirolo
@since 11/11/2015
@version P12.1.8
@param nPerJuros, nDias, nSaldo, nMoeda, dDataRef, dDtVencRea
/*/
//-------------------------------------------------------------------

Function FinxRJur( nPerJuros, nDias, nSaldo, nMoeda, dDataRef, dDtVencRea, nValJur )

Local cMvJurTipo	:= SuperGetMV("MV_JURTIPO",,"")	//Forma de calculo de Juros

Local nSaldoTit		:= 0	//Saldo do titulo
Local nJuros		:= 0	//Valor de Juros
Local nAcrescimo	:= 0
Local nMVFINJRTP	:= SuperGetMv("MV_FINJRTP",,1)
Local nAtrSimp		:= 0
Local nDiasAtraso	:= 0
Local nSaldoC		:= 0

Local lMV_LJCALJM	:= SuperGetMV("MV_LJCALJM", NIL, .F.)	//Calcula Juros, conforme regra do Financeiro?
Local lCalcLoj		:= .T.									//Calcula juros conforme o loja
Local lRegraFin		:= SuperGetMV("MV_LJJUFIN", , .F.)
Local lAcresVlTit	:= ( FindFunction("Lj950Acres") .AND. Lj950Acres(SM0->M0_CGC)) .OR. (GetRpoRelease("R5") .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")   

Default nPerJuros	:= SuperGetMV("MV_LJJUROS", NIL, 0)
Default nSaldo		:= 0
Default nMoeda		:= 0
Default dDataRef	:= dDataBase
Default nValJur		:= 0

lCalcLoj := !lRegraFin .OR. cMvJurTipo == "L" //Incluído para calcular regra do loja

nSaldoTit :=  nSaldo

If lAcresVlTit
	nSaldoTit += nAcrescimo
EndIf

If ( nDias != 0 .AND. !Empty(nPerJuros) )
	If !Empty( nValJur ) .AND. nMVFINJRTP == 1 		//  MV_FINJRTP = 1.Tx Perm
		nJuros := nValJur * nDias
	Else //MV_FINJRTP = 2.Juros ou 3.Ambos
		nTxPer := nPerJuros

		// Calcula os juros compostos caso o parƒmetro seja "C"
		// Calcula os juros simples caso o parametro seja "S"
		// Calcula os juros mistos  caso o parametro seja "M".
		If cMvJurTipo == "M" .OR. cMvJurTipo == "S" .OR. cMvJurTipo == "L"

			//³ Calcula os juros simples
			If ( cMvJurTipo == "M")
				nAtrSimp := If( nDias > 30 , 30 , nDias )
			Else
				nAtrSimp := nDias
			EndIf
			nJuros := nSaldo*(1+(nAtrSimp*(nTxPer/100)))
			nDiasAtraso := nDias
			nDias := Iif(cMvJurTipo == "M", nDias-30, nDias )
		EndIf
		If ( cMvJurTipo=="M" .AND. nDias > 0 ) .OR. cMvJurTipo == "C"

			//Calcula os juros compostos
			If cMvJurTipo == "C" .OR. cMvJurTipo == "L"
				nSaldoC := nSaldo
			Else
				nSaldoC := nJuros
			EndIf
			nJuros := nSaldoC *( (1+( nTxPer/100 ) ) ** nDias )
		EndIf
		
		nJuros := nJuros - nSaldo
		
		If nMVFINJRTP == 3 .and. !Empty( nValJur )  // MV_FINJRTP = 3.Ambos
			nJuros := nJuros + (nValJur * nDiasAtraso)
  	  	EndIf
  	  	
  	  	//Integração TIN x PROTHEUS
  	  	If AllTrim(SE1->E1_ORIGEM) == "FINI055"
  	  		nJuros := (nSaldo*(1+(nAtrSimp*(nValJur/100)))) - nSaldo
  	  		nMulta := (nPerJuros/100) * nSaldo
  	  	Endif
	EndIf
EndIf

If lCalcLoj .OR. cMvJurTipo == "L"

	If dDtVencRea > dDataRef .OR. lMV_LJCALJM

		nJuros	:= NoRound(( ( nSaldoTit * ( nPerJuros * nDias ) ) / 100 ), 2)
	
	EndIf
	
EndIf

Return nJuros

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa460Repl
Grava registros no arquivo temporario

Observacao
Migrada do fonte FINA460

@author Mauricio Pequim Jr
@since 20/02/97
@version P12.1.8
@param nPerJuros, nDias, nSaldo, nMoeda, dDataRef, dDtVencRea
/*/
//-------------------------------------------------------------------

Function Fa460Repl(cAliasSE1, cAliasTMP)

Local nAbat		:= 0
Local nJuros	:= 0
Local nDescon	:= 0
Local nValBxd	:= 0
Local lF460DES	:= ExistBlock("F460DES")
Local lF460JUR	:= ExistBlock("F460JUR")
Local nMulta	:= 0
Local cMvJurTipo:= SuperGetMv("MV_JURTIPO",,"")  // calculo de Multa do Loja , se JURTIPO == L
Local lMulLoj	:= SuperGetMv("MV_LJINTFS", ,.F.) //Calcula multa conforme regra do loja, se integração com financial estiver habilitada
Local nPerMulta	:= SuperGetMv("MV_LJMULTA", ,0)
Local nPerJuros	:= SuperGetMv("MV_TXPER", ,0)
Local nCalcJur	:= 0
Local lConverte	:= .F.
Local nValCvt	:= 0
Local nTotal	:= 0
Local nVlJur	:= 0
Local nVlMul	:= 0
Local nMoeda460	:= 0
Local nTxMoeda	:= 0
Local nSdAcres	:= 0
Local nSdDecre	:= 0
Local nCount	:= 0
Local nVA		:= 0
Local nVlAcess	:= 0  
Local l460load 	:= ExistBlock("FA460LD")
Local cChave	:= ""
Local nLjJuros	:= SuperGetMV("MV_LJJUROS", NIL, 0)
//639.04 Base Impostos diferenciada
Local lBaseImp		:= F040BSIMP(2)
Local nTotAbImp		:= 0
Local cNatImpPcc	:= ""
Local lAbateIss 	:= .F.
Local aAreaSE1 		:= {}

//Gestao
Local cFilAtu		:= cFilAnt
Local cNomeFil		:= ""
Local cFilTit		:= ""
//Valores Acessorios
Local lValAcess   := ExistFunc("FValAcess")

DEFAULT cAliasSE1	:= "SE1"

If l460Load
	cChave	:= ExecBlock("FA460LD",.F.,.F.,{"SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO"})	
EndIf


dbSelectArea(cAliasSE1)

dbGotop()

While !(cAliasSE1)->(Eof())
	//------------------------------------------------------------------------------
	// Posiciono no SE1 original para uso das rotinas de calculo de juros, 
	// abatimento e desconto. Principalmente por conta de FA070JUROS() e   
	// FA070DESCF() se utilizarem do SE1 para os calculos.                 
	//------------------------------------------------------------------------------
	dbSelectArea("SE1")
	
	If !lOpcAuto
		SE1->(DbGoTo((cAliasSE1)->RECNO))
	EndIf

    If cFilTit != SE1->E1_FILORIG
		cNomeFil := FWFilialName(,SE1->E1_FILORIG)
		cFilTit  := SE1->E1_FILORIG
		cFilAnt := cFilTit
	Endif
	
	If SE1->E1_MOEDA <> nMoeda// Precisa converter os valores dos titulos
		lConverte	:= .T.
		
		If Empty(SE1->E1_TXMOEDA)
			nTxMoeda := RecMoeda(dDataBase, nMoeda)
		Else
			nTxMoeda := SE1->E1_TXMOEDA
		EndIf
	EndIf
	
	//------------------------------------------------------------------------------
	// Mexico - Manejo de Anticipo                              
	// Validacao para nao selecionar os titulos das notas de adiantamento e 
	// os titulos do tipo RA gerados pela rotina recebimentos diversos.                            
	//------------------------------------------------------------------------------
	If cPaisLoc == "MEX" .And. X3Usado("ED_OPERADT") .And.;
		Upper(Alltrim(SE1->E1_ORIGEM)) $ "FINA087A|MATA467N" .And. GetAdvFVal("SED","ED_OPERADT",xFilial("SED")+SE1->E1_NATUREZ,1,"") == "1"
		(cAliasSE1)->(dbSkip())
		Loop
	EndIf

	SA1->(dbSetOrder(1))
	SA1->(MsSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))
	
	lAbateIss	:= (SA1->A1_RECISS == "1" .And. GetNewPar("MV_DESCISS",.F.))

	nTotAbImp	:= 0
	aAreaSE1	:= SE1->(GetArea())
	nAbat		:= SumAbatRec(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"S",dDatabase,@nTotAbImp)
	SE1->(RestArea(aAreaSE1))
	//Impostos PCC com calculo para o Cliente/Natureza
	cNatImpPcc	:= F460NatImp()

	//639.04 Base Impostos diferenciada
	If lBaseImp .and. !Empty(cNatImpPcc)
		nAbat	 -= nTotAbImp
	EndIf

	If lF460JUR
		nJuros := ExecBlock("F460JUR",.F.,.F.)
	Else
		nPerJuros := SE1->E1_PORCJUR
		//Somente irá considerar o parâmetro MV_LJJUROS, se o E1_PORCJUR não estiver preenchido.
		If nPerJuros = 0  
			If cMvJurTipo == "L"
				nPerJuros := nLjJuros
			Endif
		EndIf
		nJuros := FA070JUROS(SE1->E1_MOEDA,SE1->E1_SALDO)
	Endif
	If lF460DES
		nDescon := ExecBlock("F460DES",.F.,.F.)
	Else
		nDescon := FaDescFin("SE1",dDataBase,SE1->E1_VALOR,SE1->E1_MOEDA)
	Endif
	If cMvJurTipo == "L" .Or. lMulLoj
		//*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//*³ Calcula o valor da Multa  :funcao LojxRMul :fonte Lojxrec          ³
		//*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nMulta := LojxRMul(,,,SE1->E1_SALDO,SE1->E1_ACRESC,SE1->E1_VENCREA,dDataBase,,SE1->E1_MULTA,,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,"SE1",.T.)
	EndIf
	//Valores acessórios
	If lValAcess
		nVa := FValAcess(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_NATUREZ, Iif(Empty(SE1->E1_BAIXA),.F.,.T.),"","R",dDataBase,,SE1->E1_MOEDA,nMoeda,SE1->E1_TXMOEDA)
	Endif
	nValBxd := SE1->E1_VALOR - SE1->E1_SALDO
	
	RecLock(cAliasTMP, .T.)
	Replace FO1_FILORI	With cFilant//cNomeFil
	Replace	FO1_PREFIX	With SE1->E1_PREFIXO
	Replace	FO1_NUM	    With SE1->E1_NUM
	Replace	FO1_PARCEL	With SE1->E1_PARCELA
	Replace	FO1_TIPO	With SE1->E1_TIPO
	Replace	FO1_NATURE	With SE1->E1_NATUREZ
	Replace	FO1_CLIENT	With SE1->E1_CLIENTE
	Replace	FO1_LOJA	With SE1->E1_LOJA
	Replace	FO1_EMIS	With SE1->E1_EMISSAO
	Replace	FO1_VENCTO	With SE1->E1_VENCTO
	Replace	FO1_VENCRE	With SE1->E1_VENCREA
	Replace	FO1_BAIXA	With SE1->E1_BAIXA
	Replace	FO1_SALDO	With SE1->E1_SALDO
	
	If lConverte
		Replace	FO1_VLDIA	With Round(NoRound(xMoeda(SE1->E1_VALJUR, SE1->E1_MOEDA, nMoeda, dDataBase, 2, , nTxMoeda), 3), 2)
		
		nVlJur	:= Round(NoRound(xMoeda(nJuros, SE1->E1_MOEDA, nMoeda, dDataBase, 2, , nTxMoeda), 3), 2)
		Replace	FO1_VLJUR	With nVlJur
		Replace FO1_TXJUR With nPerJuros
				
		If SE1->E1_VENCREA < dDataBase .AND. cMvJurTipo == "L"

			nVlMul	:= Round(NoRound(xMoeda(nMulta, SE1->E1_MOEDA, nMoeda, dDataBase, 3, ,nTxMoeda), 3), 2)			
			
			Replace	FO1_TXMUL	With nPerMulta
			Replace	FO1_VLMUL	With nVlMul
		EndIf
		
		nDescon	:= Round(NoRound(xMoeda(nDescon,SE1->E1_MOEDA,nMoeda, dDataBase, 3, , nTxMoeda),3),2)
		Replace	FO1_DESCON	With nDescon
		
		nAbat	:= Round(NoRound(xMoeda(nAbat,SE1->E1_MOEDA,nMoeda, dDataBase, 3, , nTxMoeda),3),2)
		Replace	FO1_VLABT	With nAbat
		
		nValBxd	:= Round(NoRound(xMoeda(nValBxd, SE1->E1_MOEDA, nMoeda, dDataBase, 3, , nTxMoeda),3),2)
		Replace	FO1_VLBAIX	With nValBxd
		
		//nVlAcess	:= Round(NoRound(xMoeda(nVa, SE1->E1_MOEDA, nMoeda, dDataBase, 3, , nTxMoeda),3),2)
				
		Replace	FO1_VACESS	With nVa
		
		Replace FO1_MOEDA  	With SE1->E1_MOEDA
		Replace FO1_TXMOED 	With If( Empty(SE1->E1_TXMOEDA), RecMoeda(dDataBase, SE1->E1_MOEDA), SE1->E1_TXMOEDA)
		
		If !Empty(SE1->E1_TXMOEDA)
			Replace FO1_VALCVT	With Round(NoRound((SE1->E1_SALDO * SE1->E1_TXMOEDA), 3), 2)						
		Else
			Replace FO1_VALCVT	With Round(NoRound(xMoeda(SE1->E1_SALDO, SE1->E1_MOEDA, nMoeda, dDataBase, 3, , nTxMoeda), 3), 2)			
		EndIf
		nTotal	:= Round(NoRound(xMoeda(SE1->E1_VALOR-nAbat-nValBxd+nMulta+nJuros+SE1->E1_SDACRES-SE1->E1_SDDECRE, SE1->E1_MOEDA, nMoeda, dDataBase, 2, , nTxMoeda), 3), 2)+nVa-nDescon	
		Replace	FO1_TOTAL	With nTotal
		
		nSdAcres := Round(NoRound(xMoeda( SE1->E1_SDACRES,SE1->E1_MOEDA,nMoeda, dDataBase,3, ,nTxMoeda),3),2)
		Replace	FO1_ACRESC	With nSdAcres
		
		nSdDecre := Round(NoRound(xMoeda(SE1->E1_SDDECRE,SE1->E1_MOEDA,nMoeda, dDataBase, 3, , nTxMoeda),3),2)
		Replace	FO1_DECRES	With nSdDecre
		
	Else

		Replace FO1_VALCVT	With Round(NoRound(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2) 
		Replace	FO1_TOTAL	With xMoeda(SE1->E1_VALOR - nAbat - nValBxd - nDescon + nMulta+nJuros+SE1->E1_SDACRES-SE1->E1_SDDECRE+nVA,SE1->E1_MOEDA,SE1->E1_MOEDA,,3)
		Replace	FO1_VLDIA	With SE1->E1_VALJUR
		Replace	FO1_VLJUR	With Round(NoRound(xMoeda(nJuros,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2)
		Replace FO1_TXJUR With nPerJuros
		
		If SE1->E1_VENCREA < dDataBase .AND. cMvJurTipo == "L"
			Replace	FO1_TXMUL	With nPerMulta
			Replace	FO1_VLMUL	With Round(NoRound(xMoeda(nMulta,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2)
		EndIf
		
		Replace	FO1_DESCON	With Round(NoRound(xMoeda(nDescon,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2) 
		Replace	FO1_VLABT	With Round(NoRound(xMoeda(nAbat,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2)
		Replace	FO1_VLBAIX	With Round(NoRound(xMoeda(nValBxd,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2)
		Replace FO1_MOEDA  	With SE1->E1_MOEDA
		Replace FO1_TXMOED 	With If( Empty(SE1->E1_TXMOEDA), RecMoeda(dDataBase, SE1->E1_MOEDA), SE1->E1_TXMOEDA)
		Replace	FO1_ACRESC	With Round(NoRound(xMoeda( SE1->E1_SDACRES,SE1->E1_MOEDA,nMoeda,,3),3),2)
		Replace	FO1_DECRES	With Round(NoRound(xMoeda(SE1->E1_SDDECRE,SE1->E1_MOEDA,nMoeda,,3),3),2)
		Replace	FO1_VACESS	With Round(NoRound(xMoeda(nVA,SE1->E1_MOEDA,SE1->E1_MOEDA,,3),3),2)
	EndIf
	
	Replace	FO1_HIST	With SE1->E1_HIST
	If l460load
		Replace	CHAVE 		With  &(cChave)
	Else
		Replace	CHAVE 		With SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO 
	EndIf
	Replace	CHAVE2 		With SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
	Replace	TITPAI		With SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA
	
	//639.04 Base Impostos diferenciada
	If lBaseImp

		Replace OUTRIMP	With	If (nTotAbImp > 0, SE1->(E1_IRRF+E1_INSS)+(If(lAbateIss,SE1->E1_ISS,0)), 0)			

		If SE1->(E1_PIS+E1_CSLL+E1_COFINS) > 0
			Replace BASEIMP	With If (SE1->E1_BASEPIS > 0 , 	SE1->E1_BASEPIS, SE1->E1_VALOR )
			Replace PIS		With If (nTotAbImp > 0, SE1->E1_PIS, 0)
			Replace COFINS	With If (nTotAbImp > 0, SE1->E1_COFINS, 0)
			Replace CSLL	With If (nTotAbImp > 0, SE1->E1_CSLL, 0)
		Endif
	Endif
		
	dbselectArea(cAliasSE1)
	dbSkip()
End

cFilAnt  := cFilAtu

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} FA460DBEVA
Trata o dbeval para marcar e desmarcar item

Observacao
Migrada do fonte FINA460

@author Mauricio Pequim Jr
@since 18/12/00
@version P12.1.8
@param cAliasFO1, nValorMax, nQtdTit
/*/
//-------------------------------------------------------------------
Static Function Fa460DbEva(cAliasFO1, nValorMax, nQtdTit)

If (cAliasFO1)->(MsRLock()) // Se conseguir travar o registro
	If nValor < nValorMax .And. ((cAliasFO1)->FO1_TOTAL+nValor) <= nValorMax
		nValor += (cAliasFO1)->FO1_TOTAL
		(cAliasFO1)->FO1_MARK := .T.
		nQtdTit++
	Else
		(cAliasFO1)->FO1_MARK := .F.
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} F460NumLiq
Controla numeração da Liquidação

@author Mauricio Pequim Jr
@since 06/07/2016
@version P12.1.8

/*/
//-------------------------------------------------------------------
Function F460NumLiq()

Local cLiquid		:= ""
Local aAreaSE1	:= SE1->(GetArea())

If lF460NUM == NIL
	lF460NUM 	:= ExistBlock("F460NUM")
Endif

//Ponto de Entrada para tratamento do usuário
If lF460NUM
	cLiquid := ExecBlock("F460NUM",.F.,.F.,{cLiquid})
Else
	//Trata numero da liquidacao
	SE1->(dbSetOrder(15))
	cLiquid := GetMv("MV_NUMLIQ",,.T.)
	cLiquid := Soma1(cLiquid,nTamLiq)

	// Verifica na memoria se esta sendo usado por outro usuario e
	// verifica se ja existe liquidacao com o mesmo numero
	While (!Empty(cLiquid) .and. ( SE1->(MsSeek(xFilial("SE1")+cLiquid)) .or. !MayIUseCode("E1_NUMLIQ"+xFilial("SE1")+cLiquid) ))
		cLiquid := Soma1(cLiquid,nTamLiq)	// busca o proximo numero disponivel 
	Enddo

	//--------------------------------------------------------------------------------
	// Avalia se o codigo esta sendo usado 
	//--------------------------------------------------------------------------------
	While .T.
		If MayIUseCode("E1_NUMLIQ"+xFilial("SE1")+cLiquid)
			Exit
		Else
			cLiquid := Soma1(cLiquid,nTamLiq)
		EndIf
	Enddo
Endif
SE1->(RestArea(aAreaSE1))
	
Return cLiquid	


//--------------------------------------------------------------------------------
/*/{Protheus.doc} F460TamLiq
Retorna o tamanHo do campo E1_NUMLIQ
@author Mauricio Pequim Jr
@since  06/07/2016
@version P12
/*/
//--------------------------------------------------------------------------------	
Function F460TamLiq()

If nTamLiq == 0
	nTamLiq 	:= TamSx3('E1_NUMLIQ')[1]
Endif

Return nTamLiq 


//--------------------------------------------------------------------------------
/*/{Protheus.doc} FINIDPROC
Função para definir o ID usando GETSXENUM
@author Mauricio Pequim Jr
@since  06/07/2016
@version P12
/*/
//--------------------------------------------------------------------------------
Function FINIDPROC(cAliasFO0, cCampo, cVersao)
Local cIdFO0	:= ""
Local aArea	:= GetArea()

DbSelectArea(cAliasFO0)
DbSetOrder(1)

While .T.
	cIdFO0 := GetSxENum(cAliasFO0, cCampo )
	ConfirmSX8()
	If !(Dbseek(xFilial(cAliasFO0) + cIdFO0 + cVersao))
	 	Exit 
	Endif
Enddo

RestArea(aArea)

Return cIdFO0
