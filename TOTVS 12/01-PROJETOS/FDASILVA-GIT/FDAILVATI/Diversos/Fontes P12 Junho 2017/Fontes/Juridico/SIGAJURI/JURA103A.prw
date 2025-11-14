#INCLUDE "JURA103A.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
//{Protheus.doc} JURA103
//Teste de Estresse - Assunto Juridico
//
//@author Daniel Magalhaes
//@since 15/06/2011
//@version 1.0
//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} J103GFWAUT
Rotina para inclusão automática de Assunto Juridico 

@param  aNSZData  Dados do Assunto Juridico         (NSZMASTER)
@param  aNUQData  Dados das Instancias do Processo  (NUQDETAIL)
@param  aNT9Data  Dados de Envolvidos               (NT9DETAIL)

@author Daniel Magalhaes
@since 16/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function J103GFWAUT(aNSZData, aNUQData, aNT9Data)
Local aArea      := GetArea()
Local aAreaNSZ   := NSZ->( GetArea() )
Local aAreaNUQ   := NUQ->( GetArea() )
Local aAreaNT9   := NT9->( GetArea() )
Local aErro      := {}
Local aLabelErro := {}
Local oModelFw   := NIL
Local oStruct    := FWFormStruct( 1, "NSZ" )
Local oStructNUQ := FWFormStruct( 1, "NUQ" )
Local oStructNT9 := FWFormStruct( 1, "NT9" )
Local cCampo     := ""
Local xValor
Local nPosCampo  := 0
Local nCt        := 0
Local nI         := 0
Local nFor       := 0
Local oAux       := NIL
Local aDePara    := {}
Local lRet       := .T.

AAdd(aLabelErro, STR0007) //"Id do formulário de origem: "
AAdd(aLabelErro, STR0008) //"Id do campo de origem:      "
AAdd(aLabelErro, STR0009) //"Id do formulário de erro:   "
AAdd(aLabelErro, STR0010) //"Id do campo de erro:        "
AAdd(aLabelErro, STR0011) //"Id do erro:                 "
AAdd(aLabelErro, STR0012) //"Mensagem do erro:           "
AAdd(aLabelErro, STR0013) //"Mensagem da solução:        "
AAdd(aLabelErro, STR0014) //"Valor atribuido:            "
AAdd(aLabelErro, STR0015) //"Valor anterior:             "

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModelFw:= MPFormModel():New( "JURA103A", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModelFw:AddFields( "NSZMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModelFw:AddGrid( "NUQDETAIL", "NSZMASTER" /*cOwner*/, oStructNUQ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModelFw:AddGrid( "NT9DETAIL", "NSZMASTER" /*cOwner*/, oStructNT9, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModelFw:SetDescription( STR0002 ) //"Modelo de Dados de Assuntos Jurídicos"
oModelFw:GetModel( "NSZMASTER" ):SetDescription( STR0003 ) //"Dados de Assuntos Jurídicos"
oModelFw:GetModel( "NUQDETAIL" ):SetUniqueLine( { "NUQ_COD" } )
oModelFw:GetModel( "NT9DETAIL" ):SetUniqueLine( { "NT9_COD" } )

oModelFw:SetRelation( "NUQDETAIL", { { "NUQ_FILIAL", "XFILIAL('NUQ')" }, { "NUQ_CAJURI", "NSZ_COD" } }, NUQ->( IndexKey( 1 ) ) )
oModelFw:GetModel( "NUQDETAIL" ):SetDescription( "Instâncias" )

oModelFw:SetRelation( "NT9DETAIL", { { "NT9_FILIAL", "XFILIAL('NT9')" }, { "NT9_CAJURI", "NSZ_COD" } }, NT9->( IndexKey( 1 ) ) )
oModelFw:GetModel( "NT9DETAIL" ):SetDescription( "Envolvidos" )

//----------------------------------------
//Verificação modelo padrão de follow-up para sugerir os campos no fw
//----------------------------------------

lRet := !Empty(aNSZData) .And. !Empty(aNUQData) .And. !Empty(aNT9Data)

If lRet

	oModelFw:SetOperation( 3 )
	oModelFw:Activate()

	//----------------------------------------
	//Preenche o array com as informações a serem inseridas
	//----------------------------------------
	aDePara := aNSZData

	For nI := 1 To Len( aDePara )
		cCampo := aDePara[nI][1]
		xValor := aDePara[nI][2]

		If !Empty(xValor)				
			Do Case
				Case AllTrim(cCampo) == "NSZ_TIPOAS"
					//Alternativa para preenchimento do campo estando ele desabilitado para edição

					//Posiciona no modelo
					nPosCampo := aScan( oModelFw:aModelStruct[1][3]:oFormModelStruct:aFields , { |aX| aX[3] == cCampo } )

					//Backup da validacao
					bBkpBl := oModelFw:aModelStruct[1][3]:oFormModelStruct:aFields[nPosCampo][8]

					//Limpa a validacao do campo
					oModelFw:aModelStruct[1][3]:oFormModelStruct:aFields[nPosCampo][8] := Nil

					//Inclui o valor
					If !oModelFw:SetValue("NSZMASTER",cCampo,xValor)
						lRet := .F.
						JurMsgErro( STR0004 + cCampo + STR0005 + AllToChar( xValor ) ) //"Erro ao incluir o assunto jurídico: Campo = "###" Conteudo = "
						Exit
					EndIf

					//Retorna a validacao original
					oModelFw:aModelStruct[1][3]:oFormModelStruct:aFields[nPosCampo][8] := bBkpBl
				Otherwise
					If !oModelFw:SetValue("NSZMASTER",cCampo,xValor)
						lRet := .F.
						JurMsgErro( STR0004 + cCampo + STR0005 + AllToChar( xValor ) ) //"Erro ao incluir o assunto jurídico: Campo = "###" Conteudo = "
						Exit
					EndIf
			EndCase
		EndIf
	Next

	//----------------------------------------------------------------     
	//Atualiza as variáveis para utilizar na inclusão do próximo nível
	//----------------------------------------------------------------
	//cTipoFw := NRT->NRT_CTIPOF
	cCodFw  := oModelFw:GetValue("NSZMASTER","NSZ_COD")  

	//----------------------------------------
	//Verifica se há configuração no modelo para múltiplos responsáveis
	//----------------------------------------
	If lRet

		oAux := oModelFw:GetModel( "NUQDETAIL" )

		For nCt := 1 To Len(aNUQData)
			If nCt > 1
				If oAux:AddLine() <> nCt
					lRet := .F.
					JurMsgErro( STR0006 ) //"Erro ao incluir o assunto jurídico: Linha da Grid"
					Exit
				EndIf
			EndIf

			aDePara := {}
			aDePara := aNUQData[nCt]

			For nI := 1 To Len( aDePara )
				cCampo := aDePara[nI][1]
				xValor := aDePara[nI][2]
				
				If !Empty(xValor)
					If !oAux:SetValue(cCampo,xValor)
						lRet := .F.
						JurMsgErro( STR0004 + cCampo + STR0005 + AllToChar( xValor ) ) //"Erro ao incluir o assunto jurídico: Campo = "###" Conteudo = "
						Exit
					EndIf
				EndIf
			Next

		Next nCt

		If lRet
			oAux := oModelFw:GetModel( "NT9DETAIL" )

			For nCt := 1 To Len(aNT9Data)
				If nCt > 1
					If oAux:AddLine() <> nCt
						lRet := .F.
						JurMsgErro( STR0006 ) //"Erro ao incluir o assunto jurídico: Linha da Grid"
						Exit
					EndIf
				EndIf

				aDePara := {}
				aDePara := aNT9Data[nCt]

				For nI := 1 To Len( aDePara )
					cCampo := aDePara[nI][1]
					xValor := aDePara[nI][2]

					If !Empty(xValor)
						If !oAux:SetValue(cCampo,xValor)
							lRet := .F.
							JurMsgErro( STR0004 + cCampo + STR0005 + AllToChar( xValor ) ) //"Erro ao incluir o assunto jurídico: Campo = "###" Conteudo = "
							Exit
						EndIf
					EndIf
				Next

			Next nCt
		EndIf

		If lRet
			If ( lRet := oModelFw:VldData() )

				oModelFw:CommitData()

				If __lSX8
					ConfirmSX8()
				EndIf

			EndIf
		EndIf

	EndIf


	If !lRet
		aErro := oModelFw:GetErrorMessage()
		JurShowErro( aErro, aDePara )
		
		//Trata os detalhes do erro
		For nFor := 1 To Len(aErro)
			aErro[nFor] := IIf(Len(aLabelErro) >= nFor, aLabelErro[nFor], "") + AllTrim(aErro[nFor])
		Next nFor
		
	EndIf

	oModelFw:DeActivate()
Else
	lRet := .F.
	aErro := {STR0001} //"Os dados fornecidos estão incompletos."
EndIf

NSZ->( RestArea( aAreaNSZ )	)
NUQ->( RestArea( aAreaNUQ )	)
NT9->( RestArea( aAreaNT9 )	)
RestArea( aArea )

Return {lRet,aErro}