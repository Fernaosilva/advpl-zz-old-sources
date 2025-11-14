#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEJUR070 ³ Autor ³ Alexandre B. Silva    ³ Data ³17/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada do Cadastro de Casos                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JURA070()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static cNomeFonte := ""

User Function JURA070()

Local aArea    := GetArea()
Local xRet     := .T.
Local aParam   := {}
Local oObj     := ''
Local cIdPonto := ''
Local cIdModel := ''
Local oModel   := Nil


If PARAMIXB != Nil

	aParam := aClone(PARAMIXB)
	oObj		:= aParam[1]
	cIdPonto	:= aParam[2]
	cIdModel	:= aParam[3]

	Do Case
	Case cIdPonto == 'FORMPRE' // Antes da alteração de qualquer campo do formulário.
		/*
		Parâmetros Recebidos:
		1     O        Objeto do formulário ou do modelo, conforme o caso
		2     C        ID do local de execução do ponto de entrada
		3     C        ID do formulário
		Retorno:
		Requer um retorno lógico
		------------------------------------
		*/
		cNomeFonte := "JURA070"
		xRet := .T.

	Case cIdPonto == 'MODELCOMMITNTTS'
		/*
		Após a gravação total do modelo e fora da transação.
		1     O        Objeto do formulário ou do modelo, conforme o caso
		2     C        ID do local de execução do ponto de entrada
		3     C        ID do formulário
		Retorno:
		Não espera retorno
		*/
		//cNomeFonte := ""

	Case cIdPonto == 'FORMCANCEL'
		/*
		No cancelamento do botão.
		Parâmetros Recebidos:
		1     O        Objeto do formulário ou do modelo, conforme o caso
		2     C        ID do local de execução do ponto de entrada
		3     C        ID do formulário
		Retorno:
		Requer um retorno lógico
		*/
		cNomeFonte := ""

	Case cIdPonto == 'MODELPOS' //Quando finalizar
        
		If oObj:GetOperation() == 5 //Se for exclusao, apaga revisores
			U_AJR070MN(.T.)
		EndIf

	Case cIdPonto == "MODELCANCEL"

		If oObj:GetOperation() == 3
			U_AJR070MN(.T.)
		EndIf

	Case cIdPonto == "BUTTONBAR" //Barra de botoes

		xRet := { { "Revisores","BPMSREC",{ || U_AJR070MN() },"Manutenção de Revisores"} }

	Case cIdPonto == "FORMCOMMITTTSPOS" .And. cIdModel == 'NVEMASTER'	//Após a gravação do Formulário NVE

		If oObj:GetOperation() == 3 .or. oObj:GetOperation() == 4
			SetDivis(oObj)
		EndIf

	Case cIdPonto == "FORMCOMMITTTSPRE" .And. cIdModel == 'NUUDETAIL'	//Antes a gravação do Formulário NUU
		
		If oObj:GetOperation() == 3 .Or. oObj:GetOperation() == 4
			xRet := GravTpHon(oObj) //Rotina para atualizar o tipo do honorário no caso
		EndIf

	Case cIdPonto == "FORMCOMMITTTSPOS" 
  



	Case cIdPonto == "MODELCOMMITTTS"
		// Chamar a função integhon() neste momento, em substitução da validação no campo.

		If oObj:GetModel( "NVEMASTER" ):IsFieldUpdated("NVE_CTPHON")
			xRet := U_IntegHon() // Esta função estava sendo chamada na validação do campo NVE_CTPHON, só que dá insert em tabela.
		EndIf

	EndCase

EndIf

RestArea(aArea)

Return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SetDivis
Replica as informacoes de Divisao para os processos

@author Daniel Magalhaes
@since 01/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetDivis(oModel)
Local aAreaGer := GetArea()
Local aAreaNsz := NSZ->(GetArea())
Local cXClien  := oModel:GetValue("NVE_CCLIEN")
Local cXLojaC  := oModel:GetValue("NVE_LCLIEN")
Local cXNumCas := oModel:GetValue("NVE_NUMCAS")
Local cXDivis  := oModel:GetValue("NVE__DIVIS")

NSZ->( DbSetOrder(2) )
If NSZ->(DbSeek(xFilial("NSZ") + cXClien + cXLojaC + cXNumCas))

	While !NSZ->(Eof()) .And. NSZ->( NSZ_FILIAL + NSZ_CCLIEN + NSZ_LCLIEN + NSZ_NUMCAS ) == xFilial("NSZ") + cXClien + cXLojaC + cXNumCas
		RecLock("NSZ",.F.)
		NSZ->NSZ__DIVIS := cXDivis
		MsUnlock()

		NSZ->( DbSkip() )
	EndDo
EndIf

RestArea(aAreaNsz)
RestArea(aAreaGer)

Return Nil

/*/
*------------------------------------------------------------------------------*
* Função: JA70ModNFonte() Autor: Julio de Paula Paz     Data 04/12/2013        *
*------------------------------------------------------------------------------*
* Descrição: Define e Retorna o nome do fonte que esta rodando no modelo de    *
*            dados.                                                            *
*                                                                              *
*                                                                              *
*                                                                              *
*------------------------------------------------------------------------------*
* Sintaxe:  JA70ModNFonte(lLer,cFonte)                                         *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Especifico PNA - JURA070/JURA096                             *
*------------------------------------------------------------------------------*
/*/
User Function JA70ModNFonte(lLer,cFonte)
Local lRet := .T.

Begin Sequence
	If lLer
		If AllTrim(cNomeFonte) <> AllTrim(cFonte)
			lRet := .F.
		EndIf
	Else
		cNomeFonte := AllTrim(cFonte)
	EndIf

End Sequence

Return lRet


/*/
*------------------------------------------------------------------------------*
* Função: J70PNAVld()     Autor: Julio de Paula Paz     Data 17/02/2015        *
*------------------------------------------------------------------------------*
* Descrição: Permite definir validações customizadas para campos da manutenção *
*            de casos.                                                         *
*                                                                              *
*                                                                              *
*                                                                              *
*------------------------------------------------------------------------------*
* Sintaxe:  J70PNAVld(cCampoPNA)                                               *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Especifico PNA - JURA070                                     *
*------------------------------------------------------------------------------*
/*/
User Function J70PNAVld(cCampoPNA)
Local lRet := .T.
Local oModel, oModelNVE, oModelNUT
Local cCTPHON
Local cContr

Begin Sequence
	If ! IsInCallStack("JURA070")
		Break
	EndIf

	Do Case
	Case cCampoPNA == 'NUT_CCONTR'
		oModel := FwModelActive()
		oModelNUT := oModel:GetModel( "NUTDETAIL" )
		cContr := oModelNUT:GetValue('NUT_CCONTR')

		cCTPHON := JurGetDados("NT0",1,xFilial("NT0")+cContr,"NT0_CTPHON")
		If Empty(cCTPHON)
			MsgStop("Código do tipo de honorário não informado.","Atenção")
			lRet := .F.
			Break
		EndIf

		oModelNVE := oModel:GetModel( "NVEMASTER" )
		lRet := oModelNVE:LoadValue('NVE_CTPHON', cCTPHON)

	EndCase
End Sequence

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} GravTpHon
Ajusta o tipo de honorário no histórico do caso.

@author TOTVS
@since 21/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GravTpHon(oModelNUU)
Local lRet  := .T.
Local nI    := 0
Local nLine := oModelNUU:GetLine()

For nI := 1 To oModelNUU:Length()
	If !oModelNUU:IsDeleted(nI) .And. Empty(oModelNUU:GetValue('NUU_AMFIM', nI)) //Localiza e atualiza o histórico corrente com o tipo de honorário do caso
		oModelNUU:GoLine(nI)
		lRet := oModelNUU:SetValue('NUU_CTPHON', M->NVE_CTPHON ) //atualiza a nova linha do histórico com o tipo de honorário do caso
		Exit
	EndIf
Next nI

oModelNUU:GoLine(nLine) //devolve para a posição inicial 

Return lRet