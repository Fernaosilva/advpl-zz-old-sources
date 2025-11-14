#INCLUDE "PROTHEUS.CH"
#DEFINE TotProp  4 //Quantidade de propriedades que cada Campo (aParams) irá ter
//-------------------------------------------------------------------
/*/{Protheus.doc} JurFilaExe
Classa para controle da fila de processamento de dados (OH1), utilizada na emissão de pré-fatura e impressão de relatório em segundo plano.
	Data cRotina    -Valor usado para inserir na tabela OH1 no Insert() e consequentemente no filtro do GetNext() exemplo: "JURA202"
	Data cTipo      1=Impressão;2=Relatório
	Data cCodUser   -Código do usuário é usado como filtro, assim não criamos concorrência na leitura da tabela, 
	                pois criamos uma fila por usuário/rotina/tipo
	Data cSituacao  -Controle de Status do processamento, o GetNext só busca registros com Situação = 1-Pendente
	                1=Pendente;2=Execução;3=Concluído;4=Cancelado
	Data aParams    -Parâmetros utilizados no processamento,
	                utilizar o AddParams() para acresentar os parâmetros antes de executar o Insert()
	                -Os Parâmetros são gravados em XML no banco de dados e depois convertidos novamente para Array pelo GetNext()
	                -Utilizar a função Encode64() para gravar um objeto serializado, pois Serialize() transforma o objeto em um XML.
	                Estrutura: aParams[nI][1] "Codigo Usuario" -Nome do campo
	                           aParams[nI][2] "00000000" -Valor do campo
	                           aParams[nI][3] .T. -Se o campo será visivel para o usuário em uma futura tela de consulta (Opcional)
	                           aParams[nI][4] "C" -Tipo do campo (Inserido automáticamente pelo AddParams())
	                                               Utilizado para conversão do valor

@author Bruno Ritter
@since 01/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Class JurFilaExe
	Data cRotina
	Data cTipo
	Data cCodUser
	Data cSituacao
	Data aParams
	
	Method New(cRotina, cTipo) Constructor 
	Method GetXmlPar()
	Method AddParams(cCampo, xValor, lVisivel)
	Method RmvParams()
	Method GetParams()
	Method Insert()
	Method GetRotina()
	Method GetTipo()
	Method GetNext()
	Method SetConcl(nRec)
	Method SetExec(nRec)

EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New()
Metodo construtor
@author Bruno Ritter
@since 01/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method New(cRotina, cTipo) class JurFilaExe
Default cRotina := ""
Default cTipo   := ""

	Self:aParams   := {}
	Self:cCodUser  := __cUserID
	Self:cRotina   := cRotina
	Self:cTipo     := cTipo
	
return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} GetParams()
Método para retornar os Parâmetros informados

@author Bruno Ritter
@since 24/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetParams() Class JurFilaExe
Return Self:aParams
//-------------------------------------------------------------------
/*/{Protheus.doc} GetRotina()
Método para retornar a Rotina

@author Bruno Ritter
@since 24/10/2016
/*/
//-------------------------------------------------------------------
Method GetRotina() Class JurFilaExe
Return Self:cRotina
//-------------------------------------------------------------------
/*/{Protheus.doc} GetTipo()
Método para retornar o Tipo

@author Bruno Ritter
@since 24/10/2016
/*/
//-------------------------------------------------------------------
Method GetTipo() Class JurFilaExe
Return Self:cTipo

//-------------------------------------------------------------------
/*/{Protheus.doc} AddParams()
Método para adicionar parâmetro na estrutura para inclusão de processamento
	cCampo    Ex:"Codigo Usuario" -Nome do campo
	xValor    Ex:"00000000"       -Valor do campo
	lVisivel  Ex:.T.              -Se o campo será visivel para o usuário em uma futura tela de consulta (Opcional)

@author Bruno Ritter
@since 24/10/2016
/*/
//-------------------------------------------------------------------
Method AddParams(cCampo, xValor, lVisivel) Class JurFilaExe
Local   lRet      := .F.
Default lVisivel  := .T.

	If  ValType(cCampo) == "C"  .AND. ValType(xValor) $("C|D|L|M|N") .AND. ValType(lVisivel) == "L"
		Aadd(Self:aParams, {cCampo, xValor, lVisivel, ValType(xValor)})
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RmvParams()
Método para remover os parâmetros

@author Bruno Ritter
@since 24/10/2016
/*/
//-------------------------------------------------------------------
Method RmvParams() Class JurFilaExe
Local   lRet      := .F.

Self:aParams := {}

lRet := Len(Self:aParams) == 0

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} Insert()
Método para inserir um registro na tabela OH1 - Fila de Processamento

@param lSegPlano - Informa se a execução será em segundo plano ( thread ) (Padrão = .T.)
@param cRotina   - Rotina do processamento (opcional)
@param cTipo     - Tipo de processamento (1-Emissão, 2-Impressão) (opcional)

@author Bruno Ritter
@since 25/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method Insert(lSegPlano, cRotina, cTipo) Class JurFilaExe
Local aArea    := GetArea()
Local nRet     := 0
Local nI       := 1
Local aParams  := Self:GetParams()
Local cCod     := "0"
Local cStatus  := "1"

Default lSegPlano := .T.
Default cRotina   := Self:GetRotina()
Default cTipo     := Self:GetTipo()

Iif(lSegPlano,cStatus := "1", cStatus := "2") 


If ( !Empty(aParams)             .AND. ValType(aParams) == "A";
     .AND. !Empty(Self:cCodUser) .AND. ValType(Self:cCodUser) == "C";
     .AND. !Empty(cRotina)       .AND. ValType(cRotina) == "C";
     .AND. !Empty(cTipo)         .AND. ValType(cTipo) == "C")

	RecLock("OH1",.T.)
	cCod := GetSXENum("OH1","OH1_CODIGO")
	OH1->OH1_CODIGO := cCod
	OH1->OH1_FILIAL := xFilial('OH1')
	OH1->OH1_SITUAC := cStatus //1=Pendente;2=Execução;3=Concluído;4=Cancelado
	OH1->OH1_CODUSE := Self:cCodUser
	OH1->OH1_TIPO   := cTipo
	OH1->OH1_ROTINA := cRotina
	OH1->OH1_PARAME := Self:GetXmlPar()
	OH1->OH1_DTINIC := DATE()
	OH1->OH1_HRINIC := TIME()
	OH1->(MsUnlock())
	OH1->(DbCommit())
	ConfirmSX8()
	nRet := OH1->(Recno())
EndIf


RestArea( aArea )
return nRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GetXmlPar()
Método para montar o XML dos parâmetros informados na classe.

@Obs Se for alterado a as propriedades do <CAMPO>, alterar também:
     #DEFINE TotProp com o total de propriedades de cada campo

@author Bruno Ritter
@since 26/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetXmlPar() Class JurFilaExe
Local cXML    := ""
Local nI      := 1
Local aParams := Self:GetParams()

	cXML += "<?xml version='1.0' encoding='iso-8859-1'?>"
	cXML += "<PARAMETROS>"
	For nI := 1 To Len(aParams)
		cXML += "<CAMPO>"
			cXML += "<ALIAS>"   +cValToChar( aParams[nI][1] )+ "</ALIAS>"
			cXML += "<VALOR>"   +cValToChar( aParams[nI][2] )+ "</VALOR>"
			cXML += "<VISIVEL>" +cValToChar( aParams[nI][3] )+ "</VISIVEL>"
			cXML += "<TIPO>"    +cValToChar( aParams[nI][4] )+ "</TIPO>"
		cXML += "</CAMPO>"
	Next
	cXML += "</PARAMETROS>"

Return cXML

//-------------------------------------------------------------------
/*/{Protheus.doc} GetNext()
Método para achar o próximo registro na tabela OH1 levando em consideração Filial/Situacao = 1-Pendente/Usuario/Tipo/Rotina

@return Retorna um array contendo {aParam(OH1_PARAME), R_E_C_N_O_}

@author Bruno Ritter
@since 26/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetNext() Class JurFilaExe
Local aRet    := {}
Local aArea   := GetArea()
Local cRotina := Self:GetRotina()
Local cTipo   := Self:GetTipo()
Local nRecno  := 0
Local aParam  := {}

If ( !Empty(Self:cCodUser) .AND. ValType(Self:cCodUser) == "C";
     .AND. !Empty(cRotina)       .AND. ValType(cRotina) == "C";
     .AND. !Empty(cTipo)         .AND. ValType(cTipo) == "C")

	dbSelectArea( 'OH1' )
	OH1->( dbSetOrder( 2 ) ) //OH1_FILIAL+OH1_SITUAC+OH1_CODUSE+OH1_TIPO+OH1_ROTINA

	If ( DbSeek(xFilial('OH1')+"1"+Self:cCodUser+cTipo+cRotina) )  //1=Pendente
		nRecno := OH1->(Recno())
		aParam := XmlToArray(OH1->(OH1_PARAME))
	EndIf
EndIf

aRet := {aParam, nRecno}
RestArea(aArea)
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetConcl()
Método para registrar que foi concluído o processamento de um registro
@param nRec  ->Número do R_E_C_N_O_ do registro que foi concluido;

@author Bruno Ritter
@since 01/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetConcl(nRec) Class JurFilaExe
Local lRet    := .F.
Local aArea   := GetArea()
	dbSelectArea("OH1")	
	OH1->(dbGoto(nRec))
	
	IF !EOF()
		RecLock("OH1",.F.)
		OH1->OH1_SITUAC := "3"
		OH1->OH1_DTFIM  := Date()
		OH1->OH1_HRFIM  := Time()
		OH1->(MsUnlock())
		lRet := .T.
	EndIf
	
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetExec()
Método para registrar que o registro está em execução
@param nRec  ->Número do R_E_C_N_O_ do registro que está em execução;

@author Bruno Ritter
@since 01/11/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetExec(nRec) Class JurFilaExe
Local lRet    := .F.
Local aArea   := GetArea()
	dbSelectArea("OH1")	
	OH1->(dbGoto(nRec))
	
	IF !EOF()
		RecLock("OH1",.F.)
		OH1->OH1_SITUAC := "2"
		OH1->(MsUnlock())
		lRet := .T.
	EndIf
	
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} XmlToArray()
Método para montar um array apartir do XML.

@author Bruno Ritter
@since 26/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function XmlToArray(cXml)
Local oXML     := TXmlManager():New()
Local nCampo   := 0
Local nI       := 1
Local nZ       := 1
Local aRet     := {}
Local aValores := {}
Local lOk     := .T.

Iif( RIGHT(cXml,1) != ">", cXml += ">",)
Iif (lOk .AND. oXml:Parse(cXML)                , lOk := .T., lOk := .F.)
Iif (lOk .AND. oXml:XPathHasNode("/PARAMETROS"), lOk := .T., lOk := .F.)

If( lOk .AND. oXML:DOMChildNode() )
	nCampo := oXml:DOMSiblingCount()
	For nI := 1 To nCampo // Percorrer os campos
		Iif ( lOk .AND. oXml:XPathHasNode("/PARAMETROS/CAMPO["+cValToChar( nI )+"]") , lOk := .T., lOk := .F.)
		Iif ( lOk .AND. oXml:DOMChildNode(), lOk := .T., lOk := .F.)

		If ( lOk .AND. oXml:DOMSiblingCount() == TotProp ) //Entra no nível de propriedades do Campo
			For  nZ := 1 To TotProp //Percorrer as propriedades do Campo
				aAdd(aValores, oXml:cText)
				oXml:DOMNextNode()
			Next nZ

			Aadd(aRet, xConvCampo(aValores))
			aValores := {}
			oXML:DOMParentNode()
			oXml:DOMNextNode()
		EndIf
	Next nI
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} XmlToArray()
Função para auxiliar a função XmlToArray, convertendo o valor do xml para o que foi definido na propriedade do campo.
E converter o valor do lVisivel

@author Bruno Ritter
@since 26/10/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function xConvCampo(aCampo)
Local aRet       := {}
Local xVlConv    := Nil
Local xValor     := aCampo[2]
Local lVisivel   := aCampo[3] == ".T."
Local xTpValor   := aCampo[4]

	If ( xTpValor == "N" )
		xVlConv := CtoN(xValor)

	ElseIf( xTpValor == "D" )
		xVlConv := Ctod(xValor)

	ElseIf( xTpValor == "L" )
		xVlConv := xValor == ".T."

	Else
		xVlConv := xValor
	EndIf

	aRet := {aCampo[1], xVlConv, lVisivel, aCampo[4]}

return aRet