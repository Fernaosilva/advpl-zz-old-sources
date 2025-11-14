#include "BIDshProtocol.ch"

main function tstProtocol()
return protocol(5)

function protocol(qual)	
	
	Local oView
	Local oService := BIDshService():BIDshService()
	
	oService:addConnParameter("SERVERNAME", "bi-paulov")
	oService:addConnParameter("PORT", "1010")
	oService:addConnParameter("EMPRESA", "99")
	oService:addConnParameter("FILIAL", "01")
	
	If qual == 1
		oService:cType 			:= VIEW_TABLE
		oService:cName 			:= "CROSSTABLE"
		oService:cServiceEntry 	:= "sigaDwDshService"
		oService:cUsername 		:= "DWADMIN"
		oService:cPassword 		:= "A"
		oService:aParameters 	:= {BIDshParameter():BIDshParameter("",,,,, "", "dw=1 qry=1")}
		
		oService:addConnParameter("FUNCTION", "getDwDashboardServices")
		oService:addConnParameter("ENVIRONMENT", "DwEnv")
		
		oView := protocolPOC(VIEW_TABLE, oService)
	ElseIf qual == 2
		oService:cType 			:= VIEW_TABLE
		oService:cName 			:= "scoretable"
		oService:cServiceEntry 	:= "sigaSgiDshService"
		oService:cUserName 		:= "SGIADMIN"
		oService:cPassword 		:= "SGI"
		oService:aParameters 	:= {BIDshParameter():BIDshParameter("scorecard",,,,, "", "0000000014"), ;
			BIDshParameter():BIDshParameter("dataAlvo",,,,, "", "20091229"), ;
			BIDshParameter():BIDshParameter("dataDe",,,,, "", "20090101"), ;
			BIDshParameter():BIDshParameter("dataAte",,,,, "", "20091231") }
		
		oService:addConnParameter("FUNCTION", "getKpiDashboardServices")
		oService:addConnParameter("ENVIRONMENT", "SgiEnv")
		
		oView := protocolPOC(VIEW_TABLE, oService)
	ElseIf qual == 3
		oService:cType 			:= VIEW_GRAPH
		oService:cName 			:= "GRAPHIC"
		oService:cServiceEntry 	:= "sigaDwDshService"
		oService:cUserName 		:= "DWADMIN"
		oService:cPassword 		:= "A"
		oService:aParameters 	:= {BIDshParameter():BIDshParameter("",,,,, "", "dw=1 qry=1")}
		
		oService:addConnParameter("FUNCTION", "getDwDashboardServices")
		oService:addConnParameter("ENVIRONMENT", "DwEnv")
		
		oView := protocolPOC(VIEW_GRAPH, oService)
	ElseIf qual == 4
		oService:cType 			:= VIEW_GRAPH
		oService:cName 			:= "scorewidget"
		oService:cServiceEntry 	:= "sigaSgiDshService"
		oService:cUserName 		:= "SGIADMIN"
		oService:cPassword 		:= "SGI"
		oService:aParameters 	:= {BIDshParameter():BIDshParameter("scorecard",,,,, "", "0000000014"), ;
			BIDshParameter():BIDshParameter("dataAlvo",,,,, "", "20091229"), ;
			BIDshParameter():BIDshParameter("dataDe",,,,, "", "20090101"), ;
			BIDshParameter():BIDshParameter("dataAte",,,,, "", "20091231") }
		
		oService:addConnParameter("FUNCTION", "getKpiDashboardServices")
		oService:addConnParameter("ENVIRONMENT", "SgiEnv")
		
		oView := protocolPOC(VIEW_GRAPH, oService)
	ElseIf qual == 5
		oService:cType 			:= VIEW_GRAPH
		oService:cName 			:= "scoregraph"
		oService:cServiceEntry 	:= "sigaSgiDshService"
		oService:cUserName 		:= "SGIADMIN"
		oService:cPassword 		:= "SGI"
		oService:aParameters 	:= {BIDshParameter():BIDshParameter("scorecard",,,,, "", "0000000014"), ;
			BIDshParameter():BIDshParameter("dataAlvo",,,,, "", "20091229"), ;
			BIDshParameter():BIDshParameter("dataDe",,,,, "", "20090101"), ;
			BIDshParameter():BIDshParameter("dataAte",,,,, "", "20091231") }
		
		oService:addConnParameter("FUNCTION", "getKpiDashboardServices")
		oService:addConnParameter("ENVIRONMENT", "SgiEnv")
		
		oView := protocolPOC(VIEW_GRAPH, oService)
	EndIf
	
return oView

static function protocolPOC(viewType, oService)
	
	Local oOrch, oProps, oView, aServices
	Local nVisaoID 	:= 1
	
	// CRIA플O DA CLASSE PRINICPAL DE ORQUESTRA플O DO PROTOCOLO DASHBOARD
	oOrch 	:= BIDshOrchProtocol():BIDshOrchProtocol()
	
	// CRIA플O DE UM OBJETO PARA UMA REQUISI플O
	oProps	:= BIDshOperation():BIDshOperation(nVisaoID, viewType)
	oProps:oService := oService
	oProps:addCommand(LOAD)
	
	// REALIZA A REQUISI플O PARA A APLICA플O EXTERNA, RECUPERANDO O OBJETO DO TIPO BIBIDshView
	//oService:cServiceEntry := oService:getConnParameter("FUNCTION")
	//aServices 	:= oOrch:getDashboardServices(oService)
	oView 		:= oOrch:sendRequest(oProps)
	
	// CONTINUA A APLICA플O DASHBOARD
	// ..................
	
return oView