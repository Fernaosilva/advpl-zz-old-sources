#INCLUDE "JURA095_F.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWBROWSE.CH'
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095_F
Functions de validação de rotinas envolvidas com FLUIG

@author Jorge Luis Branco Martins Junior
@since 23/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095_F() 

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef Functions de validação de processos

@author Jorge Luis Branco Martins Junior
@since 23/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Functions de validação de processos

@author Jorge Luis Branco Martins Junior
@since 23/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Functions de validação de processos

@author Jorge Luis Branco Martins Junior
@since 23/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J95FFluig
Valida alterações nos campos de valor e data dos valores
atualizáveis para ajustar o histórico conforme necessário.

@param 	oModel   Modelo de dados
@param 	cTabela   Tabela que está sendo alterada
 
@author André Spirigoni Pinto
@since 21/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95FFluig(oModel, nOpc)
Local lRet := .T.
Local nI   := 0
Local cDescFwApv := ""
Local lNZKInDic := FWAliasInDic("NZK") //Verifica se existe a tabela NZK no Dicionário
Local aDadFwApv := {}
Local cTipFwApv := ""
Local oView
Local nOpc := oModel:GetOperation()
Local nValorOld := IIF(nOpc==3,0,NSZ->NSZ_VLPROV)

	//*********************************************************************************************************************
	// Gera follow-up e tarefas de follow-up para aprovacao no fluig quando nao for uma aprovacao do fluig
	//*********************************************************************************************************************
	If lNZKInDic .And. !IsInCallStack("JA106ConfNZK") .And. !IsInCallStack("MTJurEncerraAssJur")

	//Inicializa variavel que ira definir se deve ser gerado follow-up de aprovacao de provisao ou encerramento de processo 
		aDadFwApv := {}
		cTipFwApv := ""

	//Verifica se alterou valor da provisao
		If oModel:IsFieldUpdated("NSZMASTER", "NSZ_VLPROV") .And. FwFldGet("NSZ_VLPROV") <> NSZ->NSZ_VLPROV .Or. ;
		   oModel:IsFieldUpdated("NSZMASTER", "NSZ_CPROGN") .And. FwFldGet("NSZ_CPROGN") <> NSZ->NSZ_CPROGN

			aDadFwApv 	:= {}
			cTipFwApv	:= "1"		//1=Alteracao Valor Provisao
			cDescFwApv 	:= STR0001 //"Valor de Provisão"
		
		//Verifica se existe o tipo de follow-up para aprovacao
			If Empty( JurGetDados("NQS", 3, xFilial("NQS") + cTipFwApv, "NQS_COD") )	//NQS_FILIAL + NQS_TAPROV	1=Alteracao Valor Provisao 2=Aprovacao de despesas 3=Aprovacao de Garantias 4=Aprovacao de Levantamento 5=Encerramento
				cTipFwApv := ""
			Else
			//Alterações que seram feitas quando for aprovada a alteracao do valor da provisao
				Aadd( aDadFwApv, {"NSZ_DTPROV", FwFldGet("NSZ_DTPROV")} )
				Aadd( aDadFwApv, {"NSZ_CMOPRO", FwFldGet("NSZ_CMOPRO")} )
				Aadd( aDadFwApv, {"NSZ_VLPROV", FwFldGet("NSZ_VLPROV")} ) // Novo valor de provisão
				Aadd( aDadFwApv, {"NSZ_CPROGN", FwFldGet("NSZ_CPROGN")} )
				Aadd( aDadFwApv, {"PROV_NTA"  , FwFldGet("NSZ_VLPROV")- NSZ->NSZ_VLPROV} ) // Valor de provisão a ser aprovado
			EndIf

		EndIf
	
	//Verifica se esta encerrando o processo
		If oModel:IsFieldUpdated("NSZMASTER", "NSZ_SITUAC") .And. FwFldGet("NSZ_SITUAC") == "2" .And. FwFldGet("NSZ_SITUAC") <> NSZ->NSZ_SITUAC
		
			aDadFwApv 	:= {}
			cTipFwApv	:= "5"		//5=Encerramento
			cDescFwApv 	:= STR0002 //"Encerramento"
		
		//Verifica se existe o tipo de follow-up para aprovacao
			If Empty( JurGetDados("NQS", 3, xFilial("NQS") + cTipFwApv, "NQS_COD") )	//NQS_FILIAL + NQS_TAPROV	1=Alteracao Valor Provisao 2=Aprovacao de despesas 3=Aprovacao de Garantias 4=Aprovacao de Levantamento 5=Encerramento
				cTipFwApv := ""
			Else
			//Alterações que seram feitas quando for aprovado o encerramento do processo
				Aadd( aDadFwApv, {"NSZ_SITUAC", FwFldGet("NSZ_SITUAC")	} )
				Aadd( aDadFwApv, {"NSZ_USUENC", FwFldGet("NSZ_USUENC")	} )
				Aadd( aDadFwApv, {"NSZ_DTENCE", FwFldGet("NSZ_DTENCE")	} )
				Aadd( aDadFwApv, {"NSZ_CMOFIN", FwFldGet("NSZ_CMOFIN")	} )
				Aadd( aDadFwApv, {"NSZ_VLFINA", FwFldGet("NSZ_VLFINA")	} )
				Aadd( aDadFwApv, {"NSZ_CMOENC", FwFldGet("NSZ_CMOENC")	} )
				Aadd( aDadFwApv, {"NSZ_DETENC", FwFldGet("NSZ_DETENC")	} )
				Aadd( aDadFwApv, {"NSZ_DTPROV", CtoD("")				} )
				Aadd( aDadFwApv, {"NSZ_CMOPRO", ""						} )
				Aadd( aDadFwApv, {"NSZ_VLPROV", 0						} )
				Aadd( aDadFwApv, {"NSZ_CPROGN", ""						} )
				
				oView := FWViewActive()		
				
				if oView != Nil //valida se existe view
					For nI := 1 to len(aDadFwApv) //Retira os campos que não estão disponíveis na view.
						if nI > 0
							if nI <= len(aDadFwApv) .And. !oView:HasField("NSZMASTER",aDadFwApv[nI][1])
								aDel(aDadFwApv,nI)
								aSize(aDadFwApv,len(aDadFwApv)-1)
								nI := nI - 1
							Endif
						Endif
					Next
				Endif
				
			EndIf
			 
		EndIf
	
	//Verifica se existe dados para enviar para aprovação
		If !Empty( cTipFwApv )
		
		//Verifica se existe algum resultado de follow-up com o tipo 4=Em Aprovacao 
			If Empty( JurGetDados("NQN", 3, xFilial("NQN") + "4", "NQN_COD") )	//NQN_FILIAL + NQN_TIPO
				JurMsgErro(	I18N( STR0003, {cDescFwApv}) )		//"Não existe resultado de follow-up com o tipo 4=Em Aprovacao cadastrado. Verifique o cadastro de tipos de follow-up!"
				lRet := .F.
			EndIf

		//Verifica se ja existe tarefa de follow-up em aprovacao
			If lRet .And. J95FTarFw( FwFldGet("NSZ_COD"), "1", cTipFwApv )
				JurMsgErro(	I18N( STR0004, {cDescFwApv}) )		//"Já existe follow-up para aprovação de #1 pendente. Não será possível prosseguir com a alteração."
				lRet := .F.
			EndIf
		
			If lRet
				//Volta dados da provisao antes de alteracao 
				If cTipFwApv == "1"
					//Busca dados da provisao antes da alteracao
					if nOpc == 4
						//Busca dados da provisao antes da alteracao
						oModel:LoadValue("NSZMASTER", "NSZ_DTPROV", NSZ->NSZ_DTPROV )
						oModel:LoadValue("NSZMASTER", "NSZ_CMOPRO", NSZ->NSZ_CMOPRO )
						oModel:LoadValue("NSZMASTER", "NSZ_VLPROV", NSZ->NSZ_VLPROV )
						oModel:LoadValue("NSZMASTER", "NSZ_CPROGN", NSZ->NSZ_CPROGN )
              					else 
						//Busca dados da provisao antes da alteracao. se for inclusão, não existe antes.
						oModel:LoadValue("NSZMASTER", "NSZ_DTPROV", SToD("") )
						oModel:LoadValue("NSZMASTER", "NSZ_CMOPRO", '' )
						oModel:LoadValue("NSZMASTER", "NSZ_VLPROV", 0 )
						oModel:LoadValue("NSZMASTER", "NSZ_CPROGN", '' )
					endif
				//Volta dados do encerramento antes de alteracao					
				ElseIf cTipFwApv == "5"
					
				//Busca dados do encerramento antes da alteracao
					oModel:LoadValue("NSZMASTER", "NSZ_SITUAC", NSZ->NSZ_SITUAC )
					oModel:LoadValue("NSZMASTER", "NSZ_USUENC", NSZ->NSZ_USUENC )
					oModel:LoadValue("NSZMASTER", "NSZ_DTENCE", NSZ->NSZ_DTENCE )
					oModel:LoadValue("NSZMASTER", "NSZ_CMOFIN", NSZ->NSZ_CMOFIN )
					oModel:LoadValue("NSZMASTER", "NSZ_VLFINA", NSZ->NSZ_VLFINA )
					oModel:LoadValue("NSZMASTER", "NSZ_CMOENC", NSZ->NSZ_CMOENC )
					oModel:LoadValue("NSZMASTER", "NSZ_DETENC", NSZ->NSZ_DETENC )
				EndIf
			EndIf
		EndIf
	EndIf
	
	//Gera follow-up de aprovacao de Valor de Provisao ou Encerramento 
	if lRet .And. (nOpc == MODEL_OPERATION_UPDATE .OR. nOpc == MODEL_OPERATION_INSERT)
		If !Empty( cTipFwApv )
			if (!J95FFwApv( oModel:GetValue("NSZMASTER", "NSZ_COD"), aDadFwApv, cTipFwApv, oModel ))
				lRet := .F.
			//JurMsgErro("Erro ao criar workflow no FLUIG. Verifique as configurações da integração.") //"Erro ao criar workflow no FLUIG. Verifique as configurações da integração."
			Endif
		EndIf
		cTipFwApv := ""
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95FFwApv
Gera follow-up de aprovacao
Uso geral.

@return	aCampos - Campos que seram gravados na NZK
@author Rafael Tenorio da Costa
@since 16/06/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95FFwApv( cProcesso, aCampos, cTipoFwApr, oModelAtu )
	Local aArea		:= GetArea()
	Local lRet		:= .T.
	Local oModelFw	:= Nil
	Local aTipoFw	:= JurGetDados("NQS", 3, xFilial("NQS") + cTipoFwApr, {"NQS_COD", "NQS_DPRAZO"} )	//NQS_FILIAL + NQS_TAPROV	1=Alteracao Valor Provisao 2=Aprovacao de despesas 3=Aprovacao de Garantias 4=Aprovacao de Levantamento 5=Encerramento
	Local cTipoFw	:= ""
	Local nDiaPrazo	:= 0
	Local cResultFw	:= JurGetDados("NQN", 3, xFilial("NQN") + "4", "NQN_COD")					//NQN_FILIAL + NQN_TIPO		4=Em Aprovacao
	Local cPart		:= JurUsuario(__cUserId)
	Local cSigla	:= JurGetDados("RD0", 1, xFilial("RD0") + cPart, "RD0_SIGLA")				//RD0_FILIAL + RD0_CODIGO
	Local aNTA		:= {}
	Local aNTE		:= {}
	Local aNZK		:= {}
	Local aNZM		:= {}
	Local aAux		:= {}
	Local nCont		:= 0
	Local nReg		:= 0
	Local nOpc  := 3
	Local cConteudo	:= ""
	Local cCodErro	:= ""
	Local cErro		:= ""
	Local nPosValor := aScan(aCampos,{|x| x[1] == "NSZ_VLPROV"})
	Local nPosValNTA := aScan(aCampos,{|x| x[1] == "PROV_NTA"})
	Local nValor := IIF(nPosValor>0,aCampos[nPosValor][2],0)
	Local nValorNTA := IIF(nPosValNTA>0,aCampos[nPosValNTA][2],0) // No caso de ser valor de provisão essa variável guardará o valor da diferença. Por exemplo, se estamos alterando a provisão de 15.000 para 20.000, esta variável guardará 5.000
	Local cNQNTipoF := "" //variável que vai guardar o tipo do resultado após incluir o WF no FLUIG.
	Local lFwPen := .F.
	Local lFwAprov := .F.
	Local cComplemento := ""
	Local dDataFu
	
	//Carerga follow-up
	If !Empty(aTipoFw)
		cTipoFw		:= aTipoFw[1]
		nDiaPrazo	:= Val( aTipoFw[2] ) //Verificar se o campo NQS_DPRAZO sera mesmo caracter
	EndIf

	// Verifica se já existe um follow-up com resultado PENDENTE e que possuí código de WF, ou seja, 
	// um follow-up de uma aprovação que foi recusado, logo o follow-up teve seu resultado alterado para pendente.
	// Portanto não deve ser criado um novo follow-up. Os fluxos devem ter continuidade nesse mesmo follow-up.
	DbSelectArea("NTA")
	NTA->(DbSetOrder(2))

	If NTA-> ( DbSeek(xFilial("NTA") + cProcesso ) ) //NTA_FILIAL+NTA_CAJURI
		While !NTA->(eof()) .And. !lFwPen .And. !lFwAprov .And. NTA->NTA_FILIAL == xFilial("NTA") .And. NTA->NTA_CAJURI == cProcesso
			//Valida o tipo de aprovação do follow-up e se ele está como pendente
			If JurGetDados("NQS", 1, xFilial("NQS") + NTA->NTA_CTIPO, "NQS_TAPROV") == cTipoFwApr .And. NTA->NTA_CRESUL == JurGetDados("NQN", 3, xFilial("NQN") + "1", "NQN_COD") .And. !Empty(AllTrim(NTA->NTA_CODWF))
				lFwPen := .T.
				nOpc := 4
				cResultFw	:= JurGetDados("NQN", 3, xFilial("NQN") + "2", "NQN_COD")					//NQN_FILIAL + NQN_TIPO		2=Concluido
			ElseIf JurGetDados("NQS", 1, xFilial("NQS") + NTA->NTA_CTIPO, "NQS_TAPROV") == cTipoFwApr .And. NTA->NTA_CRESUL == JurGetDados("NQN", 3, xFilial("NQN") + "4", "NQN_COD") .And. !Empty(AllTrim(NTA->NTA_CODWF))
				lFwAprov := .T.
			Else
				NTA->(dbSkip())
			EndIf
		End
	EndIf
	
	
	If !lFwAprov // Valida se já existe um follow-up em aprovação
		//se for domingo, acrescenda um dia
		if DOW(Date() + nDiaPrazo) == 1
			nDiaPrazo++
		Endif
		
		//se for sábado, acrescenda dois dias
		if DOW(Date() + nDiaPrazo) == 7
			nDiaPrazo := nDiaPrazo + 2
		Endif

		dDataFu := DataValida(Date() + nDiaPrazo,.T.)
			
		Aadd(aNTA, {"NTA_CAJURI", cProcesso			} )
		Aadd(aNTA, {"NTA_CTIPO" , cTipoFw				} )
		Aadd(aNTA, {"NTA_DTFLWP", dDataFu				} )
		Aadd(aNTA, {"NTA_CRESUL", cResultFw			} )
		Aadd(aNTA, {"NTA__VALOR", nValorNTA			} ) // Quando for valor de provisão, guarda o valor de diferença que esá na variável nValorNTA
		
		If lFwPen //se for pendente, atualiza o texto do follow-up
			cComplemento := CRLF + STR0005 + Transform(NSZ->NSZ_VLPROV, "@E 9999,999.99" ) // "Valor de provisão atual: "
			cComplemento += CRLF + STR0006 + Transform(nValorNTA, "@E 9999,999.99" ) // "Valor para aprovação: "
			cComplemento += CRLF + STR0007 + Transform(nValor, "@E 9999,999.99" ) //"Valor da provisão após aprovação: "
			
			Aadd(aNTA, {"NTA_DESC", cComplemento} )
						
			aAdd(aNZM, {"NZM_CODWF",AllTrim(NTA->NTA_CODWF)})
			aAdd(aNZM, {"NZM_CAMPO","sObsExecutor"})
			aAdd(aNZM, {"NZM_CSTEP","16"})
			aAdd(aNZM, {"NZM_STATUS","2"})
			
		EndIf

		//Valida se a aprovação é do tipo de encerramento para usar o texto do detalhamento do encerramento como descrição do follow-up
		if (aScan(aCampos,{|x| x[1] == "NSZ_DETENC"}) > 1)
			Aadd(aNTA, {"NTA_DESC", aCampos[aScan(aCampos,{|x| x[1] == "NSZ_DETENC"})][2]	} )
		Endif
	
		//Carerga participante
		Aadd(aNTE, {"NTE_SIGLA", cSigla	} )
		Aadd(aNTE, {"NTE_CPART", cPart	} )
		
		//Carrega Tarefas do Follow-up
		For nCont:=1 To Len( aCampos )
			
			If aCampos[nCont][1] <> "PROV_NTA" // Como é um campo de valor de aprovação que é usado na NTA, não é necessário incluir na NZK
			
				Do Case
				
				Case ValType( aCampos[nCont][2] ) == "D"
					cConteudo := DtoS( aCampos[nCont][2] )
						
				Case ValType( aCampos[nCont][2] ) == "N"
					cConteudo := cValToChar( aCampos[nCont][2] )
						
				OtherWise
					cConteudo := aCampos[nCont][2]
				End Case
			
				aAux := {}
				Aadd(aAux, {"NZK_STATUS", "1"							} )		//1=Em Aprovacao
				Aadd(aAux, {"NZK_FONTE"	, "JURA095"						} )
				Aadd(aAux, {"NZK_MODELO", "NSZMASTER"					} )
				Aadd(aAux, {"NZK_CAMPO" , aCampos[nCont][1]				} )
				Aadd(aAux, {"NZK_VALOR" , cConteudo						} )
				Aadd(aAux, {"NZK_CHAVE" , xFilial("NSZ") + cProcesso	} )		//Chave da NSZ
				Aadd(aNZK, aAux)
			
			EndIf
		Next nCont
	
		//Prepara follow-up para inclusao
		oModelFw  := FWLoadModel("JURA106")
		oModelFw:SetOperation( nOpc )
		oModelFw:Activate()
	
		//Atualiza follow-up
		For nCont:=1 To Len( aNTA )
		
			If aNTA[nCont][1] == "NTA_CAJURI"
				
				If nOpc == 3
					oModelFw:LoadValue("NTAMASTER", aNTA[nCont][1], aNTA[nCont][2])
				EndIf
				
				Loop
				
			EndIf
				
			If aNTA[nCont][1] == "NTA_CRESUL"
				If nOpc == 4 
					oModelFw:LoadValue("NTAMASTER", aNTA[nCont][1], aNTA[nCont][2])
				Else
					If !( oModelFw:SetValue("NTAMASTER", aNTA[nCont][1], aNTA[nCont][2]) )
						lRet := .F.
						Exit
					EndIf
				EndIf
			Else
				If !( oModelFw:SetValue("NTAMASTER", aNTA[nCont][1], aNTA[nCont][2]) )
					lRet := .F.
					Exit
				EndIf
			EndIf

		Next nCont
	
		If lRet
			
			If nOpc == 3 //Somente se for uma inclusão
				//Atualiza participante
				For nCont:=1 To Len( aNTE )
					If !( oModelFw:SetValue("NTEDETAIL", aNTE[nCont][1], aNTE[nCont][2]) )
						lRet := .F.
						Exit
					EndIf
				Next nCont
			EndIf
			
			If nOpc == 4 //Somente se for uma alteração
				//Atualiza participante
				For nCont:=1 To Len( aNZM )
					If !( oModelFw:SetValue("NZMDETAIL", aNZM[nCont][1], aNZM[nCont][2]) )
						lRet := .F.
						Exit
					EndIf
				Next nCont
			EndIf
			
			If lRet
									
				//Atualiza tarefas do follow-up
				For nReg:=1 To Len( aNZK )
				
					If nReg > 1
						oModelFw:GetModel("NZKDETAIL"):AddLine()
					EndIf
				
					For nCont:=1 To Len( aNZK[nReg] )
						If !( oModelFw:SetValue("NZKDETAIL", aNZK[nReg][nCont][1], aNZK[nReg][nCont][2]) )
							lRet := .F.
							Exit
						EndIf
					Next nCont
				Next nReg
				
				//Inclui follow-up
				If lRet
					If ( lRet := oModelFw:VldData() )
						lRet := oModelFw:CommitData()
					EndIf
				EndIf
			EndIf
		EndIf
					
		If lRet
		
			//valida se o follow-up está concluído ou em aprovação
			
			cNQNTipoF := JurGetDados('NQN',1,xFilial('NQN')+oModelFw:GetValue("NTAMASTER","NTA_CRESUL"),"NQN_TIPO")
			
			if (cNQNTipoF == "2")
				//Volta os valores pois o FW foi concluído.
				For nCont := 1 to Len(aCampos)
					If aCampos[nCont][1] != "PROV_NTA"
						oModelAtu:LoadValue("NSZMASTER",aCampos[nCont][1],aCampos[nCont][2])
					Endif
				Next
			Else
			 	//Exibe mensagem de aprovação
				ApMsgInfo(	STR0008 + CRLF + CRLF +;	//"Aprovação enviada para o FLUIG."
				STR0009, ProcName(0) )		//"Os dados alterados serão atualizados quando a aprovação for concluída."
			Endif
		Else
		
			cCodErro	:= oModelFw:GetErrorMessage()[4]
			cErro		:= oModelFw:GetErrorMessage()[6]
		 	
			If !Empty(cCodErro) .AND. !Empty(cErro)
				JurMsgErro(	STR0010 + CRLF + CRLF + AllTrim(cCodErro) + " - " + AllTrim(cErro), ProcName(0) )		//"Não foi possível incluír o follow-up de aprovação. Verifique!"
			EndIf
		EndIf
		
		oModelFw:DeActivate()
		oModelFw:Destroy()
		
		FWModelActive( oModelAtu )
		oModelAtu:Activate()
	
	Else //já existe um follow-up que está pendente com a mesma aprovação
		lRet := .F.
		JurMsgErro(STR0011,,STR0012) //"Já existe uma aprovação pendente" - "Encerre a solicitação atual antes de solicitar nova aprovação. Você pode consultar na rotina de follow-ups as solicitações pendentes."
	EndIf
	
	RestArea( aArea )
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95FTarFw
Verifica se existe tarefa de follow-up para o processo.
Uso geral.

@param	cProcesso	- Codigo do processo que sera procurado
@param	cStatus		- Status da tarefa do follow-up que sera procurada na tabela NZK.
@param	cTipFwApv
@return	lRetorno 	- Informando se existe ou nao tarefa de follow-up.
@author Rafael Tenorio da Costa
@since 17/06/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95FTarFw( cProcesso, cStatus, cTipFwApv )

	Local aArea		:= GetArea()
	Local lRetorno	:= .F.
	Local cTabela	:= GetNextAlias()
	Local cQuery	:= ""

	cQuery := " SELECT NTA_COD " + CRLF
	cQuery += " FROM " +RetSqlName("NTA")+ " NTA INNER JOIN " +RetSqlName("NZK")+ " NZK " + CRLF
	cQuery +=	" ON NTA_FILIAL = NZK_FILIAL AND NTA_COD = NZK_CFLWP " + CRLF
	cQuery += " INNER JOIN " +RetSqlName("NQS")+ " NQS " +CRLF
	cQuery += 	" ON NQS_FILIAL = '" +xFilial("NQS")+ "' AND NTA_CTIPO = NQS_COD " + CRLF
	cQuery += " INNER JOIN " +RetSqlName("NQN")+ " NQN " +CRLF
	cQuery += 	" ON NQN_FILIAL = '" +xFilial("NQN")+ "' AND NTA_CRESUL = NQN_COD AND (NQN_TIPO <> '2' AND NQN_TIPO <> '3') " + CRLF
	cQuery += " WHERE NTA_FILIAL = '" +xFilial("NTA")+ "' " + CRLF
	cQuery += 	" AND NTA_CAJURI = '" +cProcesso+ "' " 		+ CRLF
	cQuery += 	" AND NZK_STATUS = '" +cStatus+ "' "		+ CRLF		//0=Em Execucao; 1=Em Aprovacao; 2=Aprovada; 3=Reprovada
	cQuery += 	" AND NQS_TAPROV = '" +cTipFwApv+ "' "		+ CRLF		//1=Alteracao Valor Provisao; 2=Aprovacao de despesas; 3=Aprovacao de Garantias; 4=Aprovacao de Levantamento; 5=Encerramento
	cQuery += 	" AND NTA.D_E_L_E_T_ = ' ' "				+ CRLF
	cQuery += 	" AND NZK.D_E_L_E_T_ = ' ' "				+ CRLF
	cQuery += 	" AND NQS.D_E_L_E_T_ = ' ' "
							
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cTabela, .F., .T.)
	
	If !(cTabela)->( Eof() )
		lRetorno := .T.
	EndIf
	
	(cTabela)->( DbCloseArea() )
	RestArea( aArea )

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J95WFEnd
Obtém do workflow do fluig o status atual.

@param cIDwF Número da solicitação do workflow
@param cState Estado que deve ser validado. Informar sempre o último status.
@Return lRet .T./.F. As informações são válidas ou não

@author André Spirigoni Pinto
@since 17/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95WFEnd(cIdWF)

	Local aArea       := GetArea()
	Local nA          := 0
	Local nB          := 0
	Local nC          := 0
	Local cSolicitId  := ''
	Local cUsuario    := SuperGetMV('MV_ECMUSER',,'')
	Local cSenha      := SuperGetMV('MV_ECMPSW',,'')
	Local cEmpresa    := SuperGetMV('MV_ECMEMP',,'0')
	Local cMensagem   := ''
	Local aValores    := {}
	Local aCardData   := {}
	Local aSubs       := {}
	Local xRet        := ''
	Local cMsg        := ''
	Local oXml        := nil
	Local cErro       := ''
	Local cAviso      := ''
	Local cTag        := ''

	Begin Sequence

    //Solicitante como o usuario logado.
	cSolicitId        := JColId(cUsuario,cSenha,cEmpresa,UsrRetMail(__cUserID))

	If  Empty( cSolicitId )
		cMensagem := "Problema para obter id do solicitante!"  //"Problema para obter id do solicitante!"
		Break
	EndIf

	aadd(aValores, {"username"          , cUsuario   })
	aadd(aValores, {"password"          , cSenha     })
	aadd(aValores, {"companyId"         , cEmpresa   })
	aadd(aValores, {"processInstanceId" , cIdWF      })
	aadd(aValores, {"userId"            , cSolicitId })

  //Retirado o elemento da tag devido o obj nao suportar
	aadd( aSubs, {'"', "'"})
	aadd( aSubs, {" xmlns='http://ws.workflow.ecm.technology.totvs.com/'", ""})
	aadd( aSubs, {"<item />", ""})
  
	If  !( JA106TWSDL("ECMWorkflowEngineService", "getAllActiveStates", aValores, aCardData, aSubs, @xRet, @cMensagem) )
		Break
	EndIf

  //Obtem somente a Tag do XML de retorno
	cTag := '</States>'
	nC   := At(StrTran(cTag,"/",""),xRet)
	xRet := SubStr(xRet, nC, Len(xRet))
	nC   := At(cTag,xRet) + Len(cTag) - 1
	xRet := Left(xRet, nC)

  //Gera o objeto do Result Tag  
	oXml := XmlParser( xRet, "_", @cErro, @cAviso )
     
	If  Empty(oXml) .And. !Empty(cMensagem)
		cMensagem := "Problema para obter o XML de retorno do WS Fluig!"  //"Problema para obter o XML de retorno do WS Fluig!"
		Break
	EndIf

    //Verifica se esta concluido ou nao.
	if oXml != nil .And. !Empty(oXml) .And. Empty(cMensagem)
		lRet := .F. //retorna falso pois não houve retorno
	Endif
    
    //valida se o processo ja foi concluído e o retorno é vazio
	if (oXml == nil .Or. Empty(oXml)) .And. Empty(cMensagem)
		lRet := .T.
	Endif

End Sequence

If  !( Empty(cMensagem) )
	ConOut('J95WFEnd: ' + "Erro: " + cMensagem) //"Erro: "
EndIf

RestArea( aArea )

Return lRet