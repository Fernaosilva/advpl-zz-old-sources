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
	
	If     NRT->( dbSeek( xFilial( 'NRT' ) + NVD->NVD_CTFPAD + '1') )
	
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
