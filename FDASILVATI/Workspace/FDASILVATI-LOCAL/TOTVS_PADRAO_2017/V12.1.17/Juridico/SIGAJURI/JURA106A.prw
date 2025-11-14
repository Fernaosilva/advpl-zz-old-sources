#INCLUDE "JURA106A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA106A
Follow-ups

@author Juliana Iwayama Velho
@since 10/08/09
@version 1.0
/*/
 
//-------------------------------------------------------------------
/*/{Protheus.doc} J106GFWAUT
Rotina para inclusão automática de follow-ups a partir do follow-up 
padrão

@param 	cAssJur  	Código do assunto jurídico
@param 	cCodFw  	Código do follow-up
@param 	dDtFw  		Data do follow-up
@param 	cTipoFw  	Tipo do follow-up

@author Juliana Iwayama Velho
@since 10/08/09
@version 1.0

@obs NTAMASTER - Dados do Follow-ups
@obs NTEDETAIL - Responsáveis

/*/
//-------------------------------------------------------------------
Function J106GFWAUT(cAssJur, cCodFw, dDtFw, cTipoFw)
Local aArea      := GetArea()
Local aAreaNRT   := NRT->( GetArea() )
Local aAreaNRR   := NRR->( GetArea() )
Local aAreaNVD   := NVD->( GetArea() )
Local oModelFw   := NIL
Local oStruct    := FWFormStruct( 1, "NTA" )
Local oStructNTE := FWFormStruct( 1, "NTE" )
Local cQuery     := ""
Local cQueryR    := ""
Local cAlias     := GetNextAlias()
Local cAliasR    := GetNextAlias()
Local nI         := 0
Local oAux       := NIL
Local cMVBlqFer  := SuperGetMV('MV_JBLQFER',, '2')
Local dNvDtFw    := ctod('') 
Local aDePara
Local aDetail
Local lRet       := .T.
Local aPartiNZ5	 := {}
Local nCont		 := 0
Local nPosDel	 := 0
Local cCodAn     := ''

//Retira estes campos para não serem apresentada na abertura da view, caso ocorra algum erro na inclusão do fw automático
oStructNTE:RemoveField("NTE_CFLWP")
oStructNTE:RemoveField("NTE_CAJURI")

//campos extras da 106 para o FLUIG.
oStruct:AddField( ;
                   STR0009        , ;     // [01] Titulo do campo   //"Obs Fluig"
                   STR0010        , ;     // [02] ToolTip do campo  //"Observacao do Executor Fluig"
                   "NTA__OBSER"   , ;     // [03] Id do Field
                   "C"            , ;     // [04] Tipo do campo
                   200            , ;     // [05] Tamanho do campo
                   0              , ;     // [06] Decimal do campo
                   NIL            , ;     // [07] Code-block de validação do campo
                   NIL            , ;     // [08] Code-block de validação When do campo
                   NIL            , ;     // [09] Lista de valores permitido do campo
                   .F.            )       // [10] Indica se o campo tem preenchimento obrigatório

oStruct:AddField( ;
                   STR0011       , ;     // [01] Titulo do campo   //"Valor Fluig"
                   STR0012	       , ;     // [02] ToolTip do campo  //"Valor aprovacao Fluig"
                   "NTA__VALOR"  , ;     // [03] Id do Field
                   "N"           , ;     // [04] Tipo do campo
                   12            , ;     // [05] Tamanho do campo
                   2             , ;     // [06] Decimal do campo
                   NIL           , ;     // [07] Code-block de validação do campo
                   NIL           , ;     // [08] Code-block de validação When do campo
                   NIL           , ;     // [09] Lista de valores permitido do campo
                   .F.           )       // [10] Indica se o campo tem preenchimento obrigatório  

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModelFw:= MPFormModel():New( "JURA106A", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModelFw:AddFields( "NTAMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModelFw:AddGrid( "NTEDETAIL", "NTAMASTER" /*cOwner*/, oStructNTE, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModelFw:SetDescription( STR0001 ) // "Modelo de Dados de Follow-ups"
oModelFw:GetModel( "NTAMASTER" ):SetDescription( STR0002 ) // "Dados de Follow-ups"
oModelFw:GetModel( "NTEDETAIL" ):SetUniqueLine( { "NTE_CPART" } )

oModelFw:SetRelation( "NTEDETAIL", { { "NTE_FILIAL", "XFILIAL('NTE')" }, { "NTE_CFLWP", "NTA_COD" },{ "NTE_CAJURI", "NTA_CAJURI" }  }, NTE->( IndexKey( 1 ) ) )
oModelFw:GetModel( "NTEDETAIL" ):SetDescription( STR0003 ) //"Responsaveis"
oModelFw:GetModel( "NTEDETAIL" ):SetUseOldGrid( .F. )

//----------------------------------------
//Verificação modelo padrão de follow-up para sugerir os campos no fw
//----------------------------------------

lRet := .T.

oModelFw:SetOperation( 3 )
oModelFw:Activate()

//----------------------------------------
//Caso o parametro para bloqueio de final de semana e feriado esteja ativo
//----------------------------------------
dNvDtFw := dDtFw
If cMVBlqFer == '1'

	//Calcula data do follow-up com dias uteis
	For nCont:=1 To NRT->NRT_QTDED
		//Retroativa
		If NRT->NRT_DATAT == "1"
			dNvDtFw := DataValida(dNvDtFw - 1)
		//Futura
		ElseIf NRT->NRT_DATAT == "2"
			dNvDtFw := DataValida(dNvDtFw + 1)
		//Data atual
		Else
			dNvDtFw := DataValida(dNvDtFw)
			Exit
		EndIf	
	Next nCont

Else

	If NRT->NRT_DATAT == "1"
		dNvDtFw := dDtFw - NRT->NRT_QTDED
	ElseIf NRT->NRT_DATAT == "2"
		dNvDtFw := dDtFw + NRT->NRT_QTDED
	EndIf
	
EndIf

If IsInCallStack( 'JURA100COM' )
	If NT4->NT4_DTPREV <> CToD('')
		dNvDtFw := IIF(cMVBlqFer == '1', DataValida(NT4->NT4_DTPREV), NT4->NT4_DTPREV)
	EndIf
EndIf
              
//----------------------------------------
//Preenche o array com as informações a serem inseridas
//----------------------------------------
aDePara := {}
aAdd( aDePara, { "NTA_CAJURI", cAssJur         } )
aAdd( aDePara, { "NTA_CTIPO" , NRT->NRT_CTIPOF } )
aAdd( aDePara, { "NTA_DTORIG", dNvDtFw         } )
aAdd( aDePara, { "NTA_DTFLWP", dNvDtFw         } )
aAdd( aDePara, { "NTA_HORA"  , AllTrim(StrTran(NRT->NRT_HORAF ,":","")) } )
aAdd( aDePara, { "NTA_DURACA", AllTrim(StrTran(NRT->NRT_DURACA,":","")) } )
aAdd( aDePara, { "NTA_CPREPO", NRT->NRT_CPREPO } )
//aAdd( aDePara, { "NTA_CADVCR", NRT->NRT_CADVGC } )
aAdd( aDePara, { "NTA_CRESUL", NRT->NRT_CRESUL } )
aAdd( aDePara, { "NTA_CATO"  , NRT->NRT_CSUATO } )
aAdd( aDePara, { "NTA_CFASE" , NRT->NRT_CFASE  } )

If NRT->NRT_SUGDES == "1" .And. (IsInCallStack( 'JURA020' ) .Or. IsInCallStack( 'JURA100COM' ))  //Gerando Fup através do andamento via importação de publicação
	aAdd( aDePara, { "NTA_DESC"  , NT4->NT4_DESC   } )//Descrição do modelo do followup
Else
	aAdd( aDePara, { "NTA_DESC"  , NRT->NRT_DESC   } )//Descrição do modelo do followup
EndIf

If IsInCallStack('JURA100COM') .and. Empty(cCodFw) 
	cCodFw:= M->NT4_CFWLP
	cCodAn:= M->NTA_CANDAM
	If IsInCallStack('JURA100COM') .and. Empty(cCodFw) .and. !Empty(M->NT4_COD)	
		cCodAn:= M->NT4_COD
	EndIF
EndIF
aAdd( aDePara, { "NTA_CANDAM", cCodAn          } )
aAdd( aDePara, { "NTA_CFLWPP", cCodFw          } )

// alternativa para preencher o campo de assunto jurídico, estando ele desabilitado para edição
nPosCAJURI := aScan( oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS , { |aX| aX[3] == "NTA_CAJURI" } )
bBkpBl := oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS[nPosCAJURI][8]
oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS[nPosCAJURI][8] := NIL
oModelFw:SetValue("NTAMASTER",aDePara[1][1],aDePara[1][2])
oModelFw:AMODELSTRUCT[1][3]:OFORMMODELSTRUCT:AFIELDS[nPosCAJURI][8] := bBkpBl

For nI := 2 To Len( aDePara )
	If !oModelFw:SetValue("NTAMASTER",aDePara[nI][1],aDePara[nI][2])
		lRet := .F.
		JurMsgErro( STR0004 + aDePara[nI][1] + STR0005 + AllToChar( aDePara[nI][2] ) ) // "Erro ao incluir follow-up: Campo = " " Conteúdo = "
		Exit
	EndIf
Next

//----------------------------------------------------------------     
//Atualiza as variáveis para utilizar na inclusão do próximo nível
//----------------------------------------------------------------
cTipoFw := NRT->NRT_CTIPOF
cCodFw  := oModelFw:GetValue("NTAMASTER","NTA_COD")  

//----------------------------------------
//Verifica se há configuração no modelo para múltiplos responsáveis
//----------------------------------------
If lRet

	DbSelectArea("RD0")
	cQueryR := ChangeQuery ( JURA106NRR(NRT->NRT_COD) )
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryR),cAliasR,.T.,.F.)
	
	(cAliasR)->( dbSelectArea( cAliasR ) )
	(cAliasR)->( dbGoTop() )
	
	nCt := 0
	
	oAux := oModelFw:GetModel( "NTEDETAIL" )
	aDetail := {}
	
	While !(cAliasR)->( EOF() )
		
		nCt++
		
		If nCt > 1
			If oAux:AddLine() <> nCt
				lRet := .F.
				JurMsgErro( STR0006 ) // "Erro ao incluir follow-up: Linha da Grid"
				Exit
			EndIf
		EndIf
		
		If !(lRet := oAux:SetValue("NTE_CPART", (cAliasR)->NRR_CPART))
			//Valida se o participante esta ativo
			DbSelectArea("RD0")
			RD0->( DbSetOrder(1) )	//RD0_FILIAL+RD0_CODIGO
			If RD0->( FieldPos("RD0_MSBLQL") ) > 0 .And. RD0->( DbSeek(xFilial("RD0") + (cAliasR)->NRR_CPART ) ) .And. RD0->RD0_MSBLQL == "1"  
				cMsgErro := I18N( STR0007, { AllTrim((cAliasR)->NRR_SIGLA) + " - " + AllTrim(RD0->RD0_NOME)} )	//"O responsável do Follow-up #1 está inativo."
			
			Else	
				cMsgErro := STR0004 + "NTE_CPART" + STR0005 + AllToChar( (cAliasR)->NRR_CPART ) // "Erro ao incluir follow-up: Campo = " " Conteúdo = "
			EndIf
			JurMsgErro( cMsgErro )
			aAdd( aDetail, {"NTE_CPART", (cAliasR)->NRR_CPART})
			Exit
		EndIf    
		
		If lRet
			If !(lRet := oAux:LoadValue("NTE_SIGLA", Alltrim((cAliasR)->NRR_SIGLA) ) )
				JurMsgErro( STR0004 + "NTE_SIGLA" + STR0005 + AllToChar( (cAliasR)->NRR_SIGLA ) ) // "Erro ao incluir follow-up: Campo = " " Conteúdo = "
				aAdd( aDetail, { "NTE_SIGLA", (cAliasR)->NRR_SIGLA } )
				Exit
			EndIf		
		EndIf
		
		(cAliasR)->( dbSkip() )
	End
	
	(cAliasR)->(dbCloseArea())
	
	If lRet
	
		//Carrega os participantes relacionados a tabela NZ5
		aPartiNZ5 := JURA106NZ5( NRT->NRT_COD, oModelFw:GetValue("NTAMASTER", "NTA_CAJURI") )
		
		//Remove participantes do array aPartiNZ5 que ja estao no grid 
		If Len(aPartiNZ5) > 0 .AND. !Empty( oModelFw:GetValue("NTEDETAIL", "NTE_CPART") )
		 
			For nCont:=1 To oAux:GetQtdLine()
						
				oAux:GoLine( nCont )
								
				If !oAux:IsDeleted()
				
					nPosDel := 1
					While nPosDel > 0
					 
						nPosDel := Ascan(aPartiNZ5, { |x| x[1] == oModelFw:GetValue("NTEDETAIL" ,"NTE_CPART") } )
						If nPosDel > 0
							Adel( aPartiNZ5, nPosDel)
							Asize( aPartiNZ5, Len(aPartiNZ5) - 1)
						EndIf
					EndDo					
				EndIf		
			Next nCont
		EndIf
		
		//Carrega grid com participantes da NZ5
		For nCont:=1 To Len(aPartiNZ5)
	
			If !Empty( oModelFw:GetValue("NTEDETAIL", "NTE_CPART") )
				oAux:AddLine()
			EndIf	

			If !( lRet := oModelFw:SetValue("NTEDETAIL", "NTE_CPART", aPartiNZ5[nCont][1]) )
				//Valida se o participante esta ativo
				RD0->( DbSetOrder(1) )	//RD0_FILIAL+RD0_CODIGO
				If RD0->( FieldPos("RD0_MSBLQL") ) > 0 .And. RD0->( DbSeek(xFilial("RD0") + aPartiNZ5[nCont][1]) ) .And. RD0->RD0_MSBLQL == "1"  
					cMsgErro := I18N( STR0007, { AllTrim(aPartiNZ5[nCont][2]) + " - " + AllTrim(RD0->RD0_NOME)} )	//"O responsável do Follow-up #1 está inativo."
				Else	
					cMsgErro := STR0004 + "NTE_CPART" + STR0005 + AllToChar( aPartiNZ5[nCont][1] ) // "Erro ao incluir follow-up: Campo = " " Conteúdo = "
				EndIf
			
				JurMsgErro( cMsgErro )	
				aAdd( aDetail, { "NTE_CPART", aPartiNZ5[nCont][1] } )
				Exit
			EndIf    
			
			If lRet
				If !( lRet := oModelFw:LoadValue("NTEDETAIL", "NTE_SIGLA", Alltrim( aPartiNZ5[nCont][2] ) ) )
					JurMsgErro( STR0004 + "NTE_SIGLA" + STR0005 + AllToChar( aPartiNZ5[nCont][2] ) )	// "Erro ao incluir follow-up: Campo = " " Conteúdo = "
					aAdd( aDetail, { "NTE_SIGLA", aPartiNZ5[nCont][2] } )
					Exit
				EndIf		
			EndIf
		
		Next nCont
	EndIf
	
	If	 lRet
		If ( lRet := oModelFw:VldData() )
			
			oModelFw:CommitData()
			
			If __lSX8
				ConfirmSX8()
			EndIf
			
		EndIf
	EndIf
	
EndIf

If !lRet
	if !IsBlind()
		//Limpa mensagem de erro para nao ser apresentada novamente na abertura da tela de follow-up
		For nCont:=1 To Len(oModelFw:AERRORMESSAGE)
			oModelFw:AERRORMESSAGE[nCont] := ""
		Next nCont
		
		If (FWExecView(STR0003,'JURA106',3,,{||lRet := .T.},,,,,,,oModelFw) == 1)
			lRet := .T.
		EndIf
		
		//determina se houve erro na inclusão do followup para avisar a rotina de conciliação.
		if valtype("__JurConErr") != "U"
			__JurConErr := .T.
		Endif
		
	Else
		aErro := oModelFw:GetErrorMessage()
		JurShowErro( aErro, aDePara )
	Endif 	
EndIf

oModelFw:DeActivate()
oModelFw:Destroy()
oModelFw := Nil

//-----------------------------------------                      
//Rotina para verificar o próximo nível
//-----------------------------------------
NVD->( dbSetOrder( 1 ) )
NVD->( dbSeek( xFilial( 'NVD' ) + cTipoFw ) )

While !NVD->( EOF() ) .And. xFilial( 'NVD' ) + cTipoFw == NVD->NVD_FILIAL + NVD->NVD_CTIPOF
	
	NRT->( dbSetOrder( 2 ) )
	
	If NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD + '1') )
	
		lRet := J106GFWAUT(cAssJur, cCodFw, dNvDtFw, NRT->NRT_CTIPOF)    
		
	ElseIf NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD + '2') )

		JA106GFWIU(cAssJur, cCodFw, dNvDtFw , NRT->NRT_CTIPOF, cCodFw )		
		
	EndIf
	
	NVD->( dbSkip() )
					
End					

RestArea( aAreaNRT )
RestArea( aAreaNRR )
RestArea( aAreaNVD )
RestArea( aArea )

FWFreeObj(oStruct)
FWFreeObj(oStructNTE)
FWFreeObj(oAux)
FWFreeObj(aDePara)
FWFreeObj(aDetail)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAINCFWAUT(oModel)
Função utilizada para incluir follow-up automatico a partir do cadastro de follow-up automatico (JURA250)
Uso Geral.
@Param oModel - Modelo ativo do processo
@author Beatriz Gomes Alves
@since 19/01/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAINCFWAUT(oModel,cTpMov)
	Local lRet    := .T.
	Local cCajuri := oModel:GetValue("NSZMASTER","NSZ_COD")
	Local cCobjet := oModel:GetValue("NSZMASTER","NSZ_COBJET") 
	Local cCareaj := oModel:GetValue("NSZMASTER","NSZ_CAREAJ")
	Local cTpAss  := oModel:GetValue("NSZMASTER","NSZ_TIPOAS")
	Local cQrySelect := ""
	Local cQryFrom   := ""
	Local cQryWhere  := ""
	Local cQuery     := ""
	Local aArea      := GetArea()
	Local cAlias     := GetNextAlias()
	Local dDtFw      := dDataBase
	Local aDePara    := {}
	Local aDePResp   := {}
	Local dNvDtFw    := cToD('')
	Local cMVBlqFer  := SuperGetMV('MV_JBLQFER',, '2')
	Local nResp      := 0
	Local nI         := 0
	Local oModel106  := Nil
	Local aErro      := {}
	Local lO0JInDic  := FWAliasInDic("O0J")
	Local lO0KInDic  := FWAliasInDic("O0K")
	//verifica se há as tabelas O0J E O0K
	If lO0JInDic .AND. lO0KInDic
	
		cQrySelect := "SELECT O0J.O0J_COD COD, "
		cQrySelect +=        "O0K.O0K_CODMOD CODMOD, "
		cQrySelect +=        "O0K.O0K_CODMOV MOVI, "
		cQrySelect +=        "NRT.NRT_COD MODELO, "
		cQrySelect +=        "NRT.NRT_CTIPOF TIPOFU, "
		cQrySelect +=        "NRT.NRT_CRESUL CRESUL, "
		cQrySelect +=        "NRT.NRT_TIPOGF TIPOGF, "
		cQrySelect +=        "NRT.NRT_CADVGC CADVGC, "
		cQrySelect +=        "NRT.NRT_HORAF HORAF, "
		cQrySelect +=        "NRT.NRT_DURACA DURACA, "
		cQrySelect +=        "NRT.NRT_CPREPO CPREPO, "
		cQrySelect +=        "NRT.NRT_CSUATO CSUATO, "
		cQrySelect +=        "NRT.NRT_CFASE CFASE, "
		cQrySelect +=        "NRT.NRT_SUGDES SUGDES, "
		cQrySelect +=        "NRT.NRT_DESC DESCRIC, "
		cQrySelect +=        "NRT.NRT_DATAT DATAT, "
		cQrySelect +=        "NRT.NRT_QTDED QTDED "
		
		cQryFrom   := "FROM "  + RetSqlName('O0J') + " O0J INNER JOIN " + RetSqlName('O0K') +" O0K ON (O0K.O0K_CFWAUT = O0J.O0J_COD
		cQryFrom   +=                                                                        " AND O0K.O0K_CODMOV = '"+ cTpMov +"'"
		cQryFrom   +=                                                                        " AND O0K.O0K_FILIAL ='" + xFilial('O0K')+ "'"
		cQryFrom   +=                                                                        " AND O0K.D_E_L_E_T_ = '')"
		cQryFrom   +=                                    " INNER JOIN " + RetSqlName('NRT') +" NRT ON (NRT.NRT_FILIAL = '" + xFilial('NRT')+ "'"
		cQryFrom   +=                                                                            " AND NRT.NRT_COD = O0K.O0K_CODMOD"
		cQryFrom   +=                                                                            " AND NRT.D_E_L_E_T_ = '')"
		cQryWhere  := " WHERE O0J.O0J_FILIAL = '" + xFilial('O0J')+ "'"
		cQryWhere  += " AND O0J.O0J_TIPOAS IN ('','"+ cTpAss +"')"
		cQryWhere  += " AND O0J.O0J_CAREAJ IN ('','"+cCareaj+"')"
		cQryWhere  += " AND O0J.O0J_COBJET IN ('','"+cCobjet+"')"
		cQryWhere  += " AND O0J.D_E_L_E_T_ = ' ' 
		
		cQuery := cQrySelect + cQryFrom + cQryWhere
			
		cQuery := ChangeQuery(cQuery)
		DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F. )
			
		While !(cAlias)->( EOF() )
			//Se for intervenção de usuario e estiver utilizando a rotina automatica ele pula
			IF (cAlias)->TIPOGF == '2' .AND. JurAuto()
				(cAlias)->( dbSkip() )
				Loop
			EndIF		
		
			If (cAlias)->DATAT == '2'
				dNvDtFw := dDtFw + (cAlias)->QTDED
			ElseIf (cAlias)->DATAT == '1'
				dNvDtFw := dDtFw - (cAlias)->QTDED
			Else
				dNvDtFw := dDtFw
			EndIf
			//Caso o parametro para bloqueio de final de semana e feriado esteja ativo
			If cMVBlqFer == '1'
				dNvDtFw := DataValida( dNvDtFw )
			EndIf
			
			aSize(aDePara, 0)
			aSize(aDePResp, 0)
			
			aAdd( aDePara, {'NTAMASTER','NTA_CAJURI', cCajuri         } )
			aAdd( aDePara, {'NTAMASTER','NTA_CTIPO' , (cAlias)->TIPOFU})
			aAdd( aDePara, {'NTAMASTER',"NTA_DTORIG", dNvDtFw         } )
			aAdd( aDePara, {'NTAMASTER',"NTA_DTFLWP", dNvDtFw         } )
			aAdd( aDePara, {'NTAMASTER','NTA_HORA'  , AllTrim(StrTran((cAlias)->HORAF ,":","")) } )
			aAdd( aDePara, {'NTAMASTER','NTA_DURACA', AllTrim(StrTran((cAlias)->DURACA,":","")) } )
			aAdd( aDePara, {'NTAMASTER','NTA_CPREPO', (cAlias)->CPREPO})
			aAdd( aDePara, {'NTAMASTER','NTA_CADVCR', (cAlias)->CADVGC})
			aAdd( aDePara, {'NTAMASTER','NTA_CRESUL', (cAlias)->CRESUL})
			aAdd( aDePara, {'NTAMASTER','NTA_CATO'  , (cAlias)->CSUATO})
			aAdd( aDePara, {'NTAMASTER','NTA_CFASE' , (cAlias)->CFASE} )
			
			If (cAlias)->SUGDES == "1" .And. (IsInCallStack( 'JURA020' ) .Or. IsInCallStack( 'JURA100COM' ))  //Gerando Fup através do andamento via importação de publicação
				aAdd( aDePara, { 'NTAMASTER',"NTA_DESC"  , NT4->NT4_DESC   } )//Descrição do modelo do followup
			Else
				aAdd( aDePara, { 'NTAMASTER',"NTA_DESC"  , NRT->NRT_DESC   } )//Descrição do modelo do followup
			EndIf
			//busca os responsaveis cadastrados no modelo
			aDePResp := JARESPMOD((cAlias)->MODELO) 
		
			oModel106 := FWLoadModel("JURA106")
			oModel106:SetOperation(3)
			oModel106:Activate()
	
			
			oAux := oModel106:GetModel( "NTEDETAIL" )
			//setando os valores vindos do modelo
			For nI := 2 To Len( aDePara )		
				oModel106:SetValue(aDePara[nI][1], aDePara[nI][2], aDePara[nI][3])
			Next				 
			//Setando os responsaveis vindos do modelo
			For nResp := 1 To Len( aDePResp )
					oAux:AddLine()
					oModel106:SetValue('NTEDETAIL','NTE_CPART',aDePResp[nResp][1])
					oModel106:LoadValue('NTEDETAIL','NTE_SIGLA',aDePResp[nResp][2])
			Next
	
			If (cAlias)->TIPOGF == '2'//Com intervenção de usuário
				lRet:= (FWExecView(STR0001,'JURA106',3,,{||.T.},,,,,,,oModel106) == 0) //"Incluir"
			Else//automatico
				If (lRet := oModel106:VldData() )
					oModel106:CommitData()
					If __lSX8
						ConfirmSX8()
					EndIf
				Else
					aErro := oModel106:GetErrorMessage()
				EndIF
			EndIf
			
			(cAlias)->( dbSkip() )
			oModel106:DeActivate()
			oModel106:Destroy() 
		End
		
		(cAlias)->( dbcloseArea() )
	EndIf
		
	aSize(aDePResp, 0)
	aSize(aDePara, 0)
	
	RestArea(aArea)
	
	
Return aErro

//-------------------------------------------------------------------
/*/{Protheus.doc} JARESPMOD(cCodMod)
Retorna um array com os participantes responsáveis pelo Fup cadastrado no modelo

@param cCodMod  Código do modelo

@Return aSigla  array de participantes responsáveis pelo FUP.

@author Beatriz Gomes
@since 20/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JARESPMOD(cCodMod) 
Local aSigla := {}
Local cSQL   := ''
Local aArea  := GetArea()
Local cAlias := GetNextAlias()

	cSQL  := "SELECT RD0.RD0_CODIGO RD0_COD "
	cSQL  +=      " ,RD0.RD0_SIGLA  RD0_SIGLA "
	cSQL  +=      " ,RD0.RD0_NOME   RD0_NOME "
	cSQL  += " FROM "+ RetSqlname('NRR') +" NRR INNER JOIN " + RetSqlname('RD0') + " RD0 ON (NRR.NRR_CPART = RD0.RD0_CODIGO) "
	cSQL  +=                                                                       " AND (RD0.D_E_L_E_T_ = ' ') "
	cSQL  += " WHERE NRR.D_E_L_E_T_ = ' ' " 
	cSQL  +=   " AND NRR.NRR_FILIAL = '" + xFilial('NRR') + "' "
	cSQL  +=   " AND NRR.NRR_CFOLWP  = '" + cCodMod + "' " 
	cSQL  +=   " AND RD0.RD0_FILIAL = '" + xFilial('RD0') + "' "
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
	  	aAdd( aSigla, { (cAlias)->RD0_COD,(cAlias)->RD0_SIGLA} )
		(cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)
	
Return aSigla

//-------------------------------------------------------------------
/*/{Protheus.doc} JADESCMOD(cCodMod)
Retorna o tipo de geração do Fup e o tipo fup do modelo incluido na linha

@param cCodMod  Código do modelo

@Return cDesc Informação concatenada (Automático/Intervenção + Tipo Fup)

@author Beatriz Gomes
@since 30/01/18
@version 1.0
/*/
//-------------------------------------------------------------------
Function JADESCMOD(cCodMod) 
Local cDesc  := ''
Local cSQL   := ''
Local aArea  := GetArea()
Local cAlias := GetNextAlias()

	If !Empty(cCodMod)
		cSQL  := "SELECT NRT.NRT_TIPOGF TIPOGF,"
		cSQL  +=       " NRT.NRT_CTIPOF TIPOF, "
		cSQL  +=       " NQS.NQS_DESC DESCR "
		cSQL  += "FROM "+ RetSqlname('NRT') +" NRT "
		cSQL  +=        "INNER JOIN " + RetSqlName('NQS') + " NQS ON (NQS.NQS_COD = NRT.NRT_CTIPOF "
		cSQL  +=              " AND NQS.NQS_FILIAL = '" + xFilial('NQS') + "' " 
		cSQL  +=              " AND NQS.D_E_L_E_T_ = ' ') "  
		cSQL  += " WHERE NRT.D_E_L_E_T_ = ' ' " 
		cSQL  +=   " AND NRT.NRT_FILIAL = '" + xFilial('NRT') + "' "
		cSQL  +=   " AND NRT.NRT_COD = '" + cCodMod + "' " 
		
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
		
		If (cAlias)->TIPOGF == '1'
			cDesc := STR0013 + " - " + AllTrim((cAlias)-> DESCR)
		Else
			cDesc := STR0014 + " - " + AllTrim((cAlias)-> DESCR)
		EndIf 
		
		(cAlias)->( dbcloseArea() )
		
		RestArea(aArea)
	EndIF
Return cDesc

