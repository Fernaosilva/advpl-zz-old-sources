#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshService
Abastração de uma coneção genérica. Será extendida para cada tipo de conexão específico.

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshService from bifwObject
	
	data cName
	data cDescription
	data cType
	data aParameters
	data cServiceEntry
	data cServiceToken
	data cUsername
	data cPassword
	data aConnParameter
	
	method BIDshService() constructor
	method _new() constructor
	
	method loadServices(xml)
	method addParameter()
	method addConnParameter(cParmName, cParmValue)
	method getConnParameter(cParmName)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshService
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshService() class BIDshService

	::bifwObject()
	aAdd(::FClassesName, "BIDSHSERVICE")
	
	::aParameters 		:= {}
	::aConnParameter 	:= {}
	::cServiceToken		:= ""
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshService
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} loadServices
Esté método será o responsável por ler e validar o Xml passado como parâmetro e montar
o objeto serviço correspondente

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009
@return    	Serviços disponíveis
@parameter	XML a ser validado e retornado a estrutura
/*/
//-------------------------------------------------------------------------------------
method loadServices(xml) class BIDshService
	
	Local oXml
	Local nServices, oService, aServices, nInd, nParms, oParm, aParms, nInd2
	Local cSrvEntryGeneric := "", cSrvTokenGeneric := "", oOptions, aOptions
	
	// valida o Xml passado
	oXml := BIDshValidXml(xml)
	
	cSrvEntryGeneric := BIDshRetrieveNode(oXml:_Dashboard:_Services, "_GenericServiceEntry", .T.)
	If empty(cSrvEntryGeneric)
		cSrvEntryGeneric := "dashboardServicesEntry" // TODO possibilitar ser cadastrável
	EndIf
	cSrvTokenGeneric := BIDshRetrieveNode(oXml:_Dashboard:_Services, "_GenericServiceToken", .T.)
	
	aServices := BIDshRetrieveNode(oXml:_Dashboard:_Services, "_Service", , .F.)
	aServices := iif(valType(aServices) == "O", { aServices }, aServices)
	nServices := len(aServices)
	For nInd := 1 to nServices
		oService := aServices[nInd]
		
		// objeto do Serviço
		aServices[nInd] := BIDshService():BIDshService()
		
		aServices[nInd]:cName		:= BIDshRetrieveNode(oService, "_Name")
		aServices[nInd]:cDescription:= BIDshRetrieveNode(oService, "_Description")
		aServices[nInd]:cType		:= BIDshRetrieveNode(oService, "_Type")
		
		aParms := BIDshRetrieveNode(oService:_Parameters, "_Parameter", , .F.)
		aParms := iif(valType(aParms) == "O", { aParms }, aParms)
		nParms := len(aParms)
		
		For nInd2 := 1 to nParms
			oParm := aParms[nInd2]
			
			aOptions := BIDshRetrieveNode(oParm:_OPTIONS, "_Option", .T., .F.)
			aOptions := iif(valType(aOptions) == "O", {aOptions}, iif(valType(aOptions) == "C", {}, aOptions) )
			
			aEval(aOptions, {|x, i| aOptions[i] := { BIDshRetrieveNode(x, "_Label"), BIDshRetrieveNode(x, "_Value")}})
			
			aParms[nInd2] := BIDshParameter():BIDshParameter( BIDshRetrieveNode(oParm, "_Name"), ;
				BIDshRetrieveNode(oParm, "_Description", .T.), BIDshRetrieveNode(oParm, "_Type", .T.), ;
					BIDshRetrieveNode(oParm, "_Required", .T.), BIDshRetrieveNode(oParm, "_defaultValue", .T.), ;
						aOptions )
		Next
		aServices[nInd]:aParameters		:= aParms
		
		aServices[nInd]:cServiceEntry	:= BIDshRetrieveNode(oService, "serviceEntry", .T.)
		// verifica se foi definido um ponto de entrada específico para o serviço ou se será o genericServiceEntry
		If empty(aServices[nInd]:cServiceEntry)
			aServices[nInd]:cServiceEntry := cSrvEntryGeneric
		EndIf
		
		aServices[nInd]:cServiceToken	:= BIDshRetrieveNode(oService, "serviceToken", .T.)
		// verifica se foi definido um ponto um token específico para o serviço ou se será o genericServiceToken
		If empty(aServices[nInd]:cServiceToken)
			aServices[nInd]:cServiceToken := cSrvTokenGeneric
		EndIf
	Next
	
return aServices

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addParameter
Adiciona um parâmetro a lista de parâmetros deste serviço

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009
@parameter	Parâmetro a ser adicionado à lista. Deve ser do um objeto BIDshParameter
/*/
//-------------------------------------------------------------------------------------
method addParameter(dshParameter) class BIDshService

	aAdd(::aParameters, dshParameter)

return

method addConnParameter(cParmName, cParmValue) class BIDshService
	
	aAdd(::aConnParameter, {cParmName, cParmValue})
	
return 

method getConnParameter(cParmName) class BIDshService
	
	Local cRet, nPos
	
	nPos := aScan(::aConnParameter, {|x| x[1] == cParmName})
	If nPos > 0
		cRet := ::aConnParameter[nPos, 2]
	EndIf
	
return cRet