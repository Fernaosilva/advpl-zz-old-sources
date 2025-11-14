#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"  
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"

//Programa responsável por agrupar as estruturas de dados dos webservices
Function TMSXWS()
Return
/*/{Protheus.doc} deliveryUnit
	Contém os itens da viagem
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct deliveryUnit
	wsdata identifier as string
	wsdata viagem as string
	wsdata RegionalSourceId as string
	wsdata orderSourceId as string
	wsdata orderTypeSourceId as string
	wsdata orderItemSourceId as string
	wsdata productSourceId as string
	wsdata sequenceComposition as integer OPTIONAL
	wsdata quantity as float
	wsdata price as float OPTIONAL
	wsdata deliveryDate as Date
	wsdata integrationSource as string
	wsdata classifications as array of classification OPTIONAL
	wsdata attributes as array of attribute OPTIONAL 
	wsmethod new
endwsstruct

wsmethod new wsclient deliveryUnit
	::classifications  := {}
	::attributes := {}
Return Self
/*/{Protheus.doc} shipmentUnit
	Dados quantitativos das unidades enviadas/recebidas
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct shipmentUnit
	wsdata identifier as integer
	wsdata shipmentUnitCategoryId as integer
	wsdata shipmentUnitDescription as string OPTIONAL
	wsdata shipmentUnitQty as float
	wsdata weight as float OPTIONAL
	wsdata volume as float OPTIONAL
	wsdata length as float OPTIONAL
	wsdata width as float OPTIONAL
	wsdata height as float OPTIONAL
	wsdata palletHeightTotal as float OPTIONAL
	wsdata deliveryUnitList as array of deliveryUnit
	wsmethod new
endwsstruct

wsmethod new wsclient shipmentUnit
	::deliveryUnitList := {}
Return Self
/*/{Protheus.doc} subStop
	Representa uma operação dentro de um conjunto de paradas
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct subStop
	wsdata identifier as integer
	wsdata arrivalTime as Date
	wsdata startServiceTime as Date OPTIONAL
	wsdata endServiceTime as Date OPTIONAL
	wsdata departureTime as Date
	wsdata dockId as string OPTIONAL
	wsdata dockDescription as string OPTIONAL
	wsdata loadedShipmentUnits as array of shipmentUnit OPTIONAL
	wsdata unloadedShipmentUnits as array of shipmentUnit OPTIONAL
	wsmethod new
endwsstruct

wsmethod new wsclient subStop
	::loadedShipmentUnits := {}
	::unloadedShipmentUnits := {}
Return Self
/*/{Protheus.doc} stop
	Agrupa as paradas
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct stop
	wsdata identifier as integer
	wsdata localitySourceId as string
	wsdata transportZoneId as string
	wsdata transportZoneDescription as string optional
	wsdata sequenceOnLoad as integer
	wsdata subStops as array of subStop
	wsmethod new
endwsstruct

wsmethod new wsclient stop
	::subStops := {}
Return Self
/*/{Protheus.doc} load
	Classifica a operação de carregamento/descarregamento para as paradas relacionadas
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct load
	wsdata identifier as integer
	wsdata serviceTypeId as integer
	wsdata serviceDescriptionType as string
	wsdata loadMode as integer
	wsdata modal as integer
	wsdata distance as float
	wsdata freight as float
	wsdata dispatchLimitTime as Date OPTIONAL
	wsdata stops as array of stop
	wsdata loadid as integer
	wsdata loadSourceId as STRING optional
	wsmethod new
endwsstruct

wsmethod new wsclient load
	::stops := {}
Return Self
/*/{Protheus.doc} classification
	Classe genérica para guardar atributos genéricos
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct classification
	wsdata type  AS string
	wsdata value AS string
	wsmethod new
endwsstruct

wsmethod new wsclient classification
Return Self
/*/{Protheus.doc} attribute
	Classe genérica para guardar atributos genéricos
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct attribute
	wsdata name  AS string
	wsdata value AS string
	wsmethod new
endwsstruct

wsmethod new wsclient attribute
Return Self
/*/{Protheus.doc} orderBreakPart
	Identifica as quebras de um pedido
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct orderBreakPart
	wsdata regionSourceId AS string 	
	wsdata orderBreakPartId AS integer 	
	wsdata orderSourceId AS string 		
	wsdata orderTypeSourceId AS string 	
	wsdata orderItemSourceId AS string 	
	wsdata loadId AS integer 			
	wsdata shipmentUnitId AS integer 	
	wsdata quantShipmUnits AS float 	
	wsdata quantProdUnits AS float 		
	wsdata attributes AS ARRAY OF attribute OPTIONAL
	wsmethod new
endwsstruct

wsmethod new wsclient orderBreakPart
	::attributes := {}
Return Self
/*/{Protheus.doc} tripReleaseRequest
	Solicitação de liberação de viagem, possui todos os dados da viagem
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct tripReleaseRequest
	wsdata regionSourceId AS string 	
	wsdata basketSourceId AS string OPTIONAL
	wsdata identifier AS integer 		
	wsdata freightValue AS float 	
	wsdata carrierId AS string 	
	wsdata vehicleId AS string 			
	wsdata vehicleDescription as string
	wsdata truckLicensePlate as string
	wsdata truckStateLicensePlate as string
	wsdata truckStatusId as string
	wsdata truckDescriptionStatus as string
	wsdata truckAxlesQuantity as integer
	wsdata tripClassificationSourceId as string
	wsdata classifications as array of classification
	wsdata attributes as array of attribute
	wsdata comments as string
 	wsdata loads as array of load
	wsmethod new
endwsstruct

wsmethod new wsclient tripReleaseRequest
	::classifications := {}
	::attributes := {}
	::loads := {}
Return Self
/*/{Protheus.doc} trip
	Classe que representa uma viagem do cockpit logístico
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct trip
	wsdata tripId AS integer
	wsdata loads as array of load
	wsmethod new
	wsmethod newload
endwsstruct

wsmethod new wsclient trip
	::loads := {}
Return Self

wsmethod newload wsclient trip
	Local oLoad := load():New()
	oLoad:loadid := 0
	oLoad:loadSourceId := ""
	aAdd(::loads,oLoad)
Return oLoad
/*/{Protheus.doc} ServiceReprogram
	Classe que representa a entrada das solicitações de cancelamento e reprogramação do cockpit logístico
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct ServiceReprogram
	wsdata basketSourceId as STRING
	wsdata regionSourceId as STRING
	wsdata trips as array of trip
	wsmethod new
	wsmethod newtrip
endwsstruct

wsmethod new wsclient ServiceReprogram
	::trips := {}
Return Self

wsmethod newtrip wsclient ServiceReprogram
	Local oTrip := trip():New()
	oTrip:tripId := 0
	aAdd(::trips,oTrip)
Return oTrip
/*/{Protheus.doc} ReprogramResponse
	Classe que representa a resposta das solicitações de cancelamento e reprogramação do cockpit logístico
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct ReprogramResponse
	wsdata Result as ReprogramResponse_Result
	wsmethod new
	WSMETHOD SOAPSEND
endwsstruct

wsmethod new WSCLIENT ReprogramResponse
	::Result := ReprogramResponse_Result():New()
Return Self 

WSMETHOD SOAPSEND WSCLIENT ReprogramResponse
	Local cSoap := ""
	cSoap += WSSoapValue("Result", ::Result, Result , "ReprogramResponse_Result", .F. , .F., 0 , NIL, .F.)
Return cSoap

wsstruct ReprogramResponse_Result
	wsData items as array of ReprogramResponse_item
	WSMETHOD SOAPSEND
	wsmethod new
	wsmethod newitem
endwsstruct

WSMETHOD new WSCLIENT ReprogramResponse_Result
	::items := {}
Return Self

WSMETHOD newitem WSCLIENT ReprogramResponse_Result
	Local oItem := ReprogramResponse_item():New()
	aAdd(::items,oItem)
Return oItem

WSMETHOD SOAPSEND WSCLIENT ReprogramResponse_Result
	Local cSoap := ""
	aEval( ::items , {|x| cSoap := cSoap  +  WSSoapValue("item", x , x , "item", .F. , .F., 0 , NIL, .F.)  } )
Return cSoap
/*/{Protheus.doc} ReprogramResponse_item
	Classe que representa os itens das respostas das solicitações de cancelamento e reprogramação do cockpit logístico
@author siegklenes.beulke
@since 01/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
wsstruct ReprogramResponse_item
	wsdata Tripid as INTEGER
	wsdata Regionsourceid as STRING 
	WSDATA Status AS INTEGER
	WSDATA Errormessage AS ARRAY OF STRING OPTIONAL
	WSMETHOD SOAPSEND
	wsmethod new
	wsmethod newErrormessage
endwsstruct

WSMETHOD new WSCLIENT ReprogramResponse_item
	::Errormessage := {}
Return Self

WSMETHOD newErrormessage WSSEND cMsg WSCLIENT ReprogramResponse_item
	aAdd(::Errormessage,NoAcento(cMsg))
Return Len(::Errormessage)

WSMETHOD SOAPSEND WSCLIENT ReprogramResponse_item
	Local cSoap := ""
	cSoap += WSSoapValue("Tripid", ::Tripid, Tripid , "INTEGER", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("Regionsourceid", ::Regionsourceid, Regionsourceid , "STRING", .F. , .F., 0 , NIL, .F.)
	cSoap += WSSoapValue("Status", ::Status, Status , "INTEGER", .F. , .F., 0 , NIL, .F.)
	If !Empty(::Errormessage)
		aEval( ::Errormessage , {|x| cSoap := cSoap  +  WSSoapValue("Errormessage", x , x , "STRING", .F. , .F., 0 , NIL, .F.)  } )
	EndIf
Return cSoap
//Rotina chamada na criação de um nova thread para recebimento de informações.
//Enquanto a thread persistir, serão mantidos as informações de conexão com o ambiente/banco de dados

Static __aWsMethod := {}
Static __aWsWsdl   := {}
Static __TmsSoapFault := {"","",""}
Static __cStrEnv := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"><soapenv:Header/><soapenv:Body>'
Static __cEndEnv := '</soapenv:Body></soapenv:Envelope>'
Static __XmlDef := '<?xml version="1.0" encoding="UTF-8"?>'

Function WsdlReprogramService()
	Local cRet := ""
	cRet := GetWsdl("publishReprogrammingService")
	
	If Empty(cRet) //xml sem linhas, utilizando base64encode
		cRet += "PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiPz48d3NkbDpkZWZp"
		cRet += "bml0aW9ucyBuYW1lPSJwdWJsaXNoUmVwcm9ncmFtbWluZ1NlcnZpY2VSZXF1ZXN0"
		cRet += "IiB0YXJnZXROYW1lc3BhY2U9InVybjpuZW9sb2c6Y29ja3BpdDpUcmlwUmVwcm9n"
		cRet += "cmFtbWluZ1JlcXVlc3RTZXJ2aWNlIiB4bWxuczpwMT0idXJuOm5lb2xvZzpjb2Nr"
		cRet += "cGl0OlRyaXBSZXByb2dyYW1taW5nUmVxdWVzdFNlcnZpY2UiIHhtbG5zOndzZGw9"
		cRet += "Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwvIiB4bWxuczp4c2Q9Imh0"
		cRet += "dHA6Ly93d3cudzMub3JnLzIwMDEvWE1MU2NoZW1hIj48d3NkbDp0eXBlcz48eHNk"
		cRet += "OnNjaGVtYSB0YXJnZXROYW1lc3BhY2U9InVybjpuZW9sb2c6Y29ja3BpdDpUcmlw"
		cRet += "UmVwcm9ncmFtbWluZ1JlcXVlc3RTZXJ2aWNlIiB4bWxucz0idXJuOm5lb2xvZzpj"
		cRet += "b2NrcGl0OlRyaXBSZXByb2dyYW1taW5nUmVxdWVzdFNlcnZpY2UiPjwhLS0gUmVz"
		cRet += "dHJpw6fDtWVzIGRlIGlkcyBJbnRlZ2VyIC0tPjx4c2Q6c2ltcGxlVHlwZSBuYW1l"
		cRet += "PSJpZEludFR5cGUiPjx4c2Q6cmVzdHJpY3Rpb24gYmFzZT0ieHNkOmludGVnZXIi"
		cRet += "Pjx4c2Q6bWluRXhjbHVzaXZlIHZhbHVlPSIwIiAvPjx4c2Q6bWF4RXhjbHVzaXZl"
		cRet += "IHZhbHVlPSIxMDAwMDAwMDAwMCIgLz48L3hzZDpyZXN0cmljdGlvbj48L3hzZDpz"
		cRet += "aW1wbGVUeXBlPjwhLS0gUmVzdHJpw6fDtWVzIGRlIGlkcyBTdHJpbmcgLS0+PHhz"
		cRet += "ZDpzaW1wbGVUeXBlIG5hbWU9InNvdXJjZUlkVHlwZSI+PHhzZDpyZXN0cmljdGlv"
		cRet += "biBiYXNlPSJ4c2Q6c3RyaW5nIj48eHNkOndoaXRlU3BhY2UgdmFsdWU9ImNvbGxh"
		cRet += "cHNlIiAvPjx4c2Q6bWluTGVuZ3RoIHZhbHVlPSIxIiAvPjx4c2Q6bWF4TGVuZ3Ro"
		cRet += "IHZhbHVlPSIzMCIgLz48L3hzZDpyZXN0cmljdGlvbj48L3hzZDpzaW1wbGVUeXBl"
		cRet += "PjwhLS0gUmVzdHJpw6fDtWVzIGRlIHN0YXR1cyBkZSByZXByb2dyYW1hw6fDo28g"
		cRet += "KGVudW0pIC0tPjx4c2Q6c2ltcGxlVHlwZSBuYW1lPSJyZXByb2dyYW1taW5nU3Rh"
		cRet += "dHVzRW51bSI+PHhzZDpyZXN0cmljdGlvbiBiYXNlPSJ4c2Q6aW50ZWdlciI+PHhz"
		cRet += "ZDptaW5JbmNsdXNpdmUgdmFsdWU9IjAiIC8+PHhzZDptYXhJbmNsdXNpdmUgdmFs"
		cRet += "dWU9IjMiIC8+PC94c2Q6cmVzdHJpY3Rpb24+PC94c2Q6c2ltcGxlVHlwZT48IS0t"
		cRet += "IERlZmluacOnw6NvIGRvIGVsZW1lbnRvIExvYWQgLS0+PHhzZDpjb21wbGV4VHlw"
		cRet += "ZSBuYW1lPSJsb2FkIj48eHNkOnNlcXVlbmNlPjx4c2Q6ZWxlbWVudCBuYW1lPSJs"
		cRet += "b2FkSWQiIHR5cGU9ImlkSW50VHlwZSIJbWluT2NjdXJzPSIxIiBtYXhPY2N1cnM9"
		cRet += "IjEiIG5pbGxhYmxlPSJmYWxzZSIgLz48eHNkOmVsZW1lbnQgbmFtZT0ibG9hZFNv"
		cRet += "dXJjZUlkIiB0eXBlPSJzb3VyY2VJZFR5cGUiCW1pbk9jY3Vycz0iMCIgbWF4T2Nj"
		cRet += "dXJzPSIxIiBuaWxsYWJsZT0iZmFsc2UiIC8+PC94c2Q6c2VxdWVuY2U+PC94c2Q6"
		cRet += "Y29tcGxleFR5cGU+PCEtLSBEZWZpbmnDp8OjbyBkbyBlbGVtZW50byBUcmlwIC0t"
		cRet += "Pjx4c2Q6Y29tcGxleFR5cGUgbmFtZT0idHJpcCI+PHhzZDpzZXF1ZW5jZT48eHNk"
		cRet += "OmVsZW1lbnQgbmFtZT0idHJpcElkIiB0eXBlPSJpZEludFR5cGUiCW1pbk9jY3Vy"
		cRet += "cz0iMSIgbWF4T2NjdXJzPSIxIiBuaWxsYWJsZT0iZmFsc2UiPjx4c2Q6YW5ub3Rh"
		cRet += "dGlvbj48eHNkOmFwcGluZm8gc291cmNlPSJodHRwOi8vc2FwLmNvbS94aS9UZXh0"
		cRet += "SUQiPjhmMjZmMTMwNDQzZTExZTBiYTcxNTQ0YjdjNWQ0ODEwPC94c2Q6YXBwaW5m"
		cRet += "bz48L3hzZDphbm5vdGF0aW9uPjwveHNkOmVsZW1lbnQ+PHhzZDplbGVtZW50IG5h"
		cRet += "bWU9ImxvYWRzIiBtaW5PY2N1cnM9IjEiIG1heE9jY3Vycz0iMSIJbmlsbGFibGU9"
		cRet += "ImZhbHNlIj48eHNkOmNvbXBsZXhUeXBlPjx4c2Q6c2VxdWVuY2U+PHhzZDplbGVt"
		cRet += "ZW50IG5hbWU9ImxvYWQiIHR5cGU9ImxvYWQiCW1pbk9jY3Vycz0iMSIgbWF4T2Nj"
		cRet += "dXJzPSJ1bmJvdW5kZWQiIG5pbGxhYmxlPSJmYWxzZSIvPjwveHNkOnNlcXVlbmNl"
		cRet += "PjwveHNkOmNvbXBsZXhUeXBlPjwveHNkOmVsZW1lbnQ+PC94c2Q6c2VxdWVuY2U+"
		cRet += "PC94c2Q6Y29tcGxleFR5cGU+PCEtLSBSZXByb2dyYW1taW5nIFJlcXVlc3QgLS0+"
		cRet += "PHhzZDplbGVtZW50IG5hbWU9InB1Ymxpc2hSZXByb2dyYW1taW5nU2VydmljZSI+"
		cRet += "PHhzZDphbm5vdGF0aW9uPjx4c2Q6YXBwaW5mbyBzb3VyY2U9Imh0dHA6Ly9zYXAu"
		cRet += "Y29tL3hpL1RleHRJRCI+Y2QzOTc3ZTAyZWM3MTFlMDg5Njg1NDFmNTE5MmE2MTU8"
		cRet += "L3hzZDphcHBpbmZvPjwveHNkOmFubm90YXRpb24+PHhzZDpjb21wbGV4VHlwZT48"
		cRet += "eHNkOnNlcXVlbmNlPjx4c2Q6ZWxlbWVudCBuYW1lPSJyZWdpb25Tb3VyY2VJZCIg"
		cRet += "dHlwZT0ic291cmNlSWRUeXBlIgltaW5PY2N1cnM9IjEiIG1heE9jY3Vycz0iMSIg"
		cRet += "bmlsbGFibGU9ImZhbHNlIj48eHNkOmFubm90YXRpb24+PHhzZDphcHBpbmZvIHNv"
		cRet += "dXJjZT0iaHR0cDovL3NhcC5jb20veGkvVGV4dElEIj5iMDA5Njg4NTJlYzAxMWUw"
		cRet += "Yzk5ZTU0MWY1MTkyYTYxNTwveHNkOmFwcGluZm8+PC94c2Q6YW5ub3RhdGlvbj48"
		cRet += "L3hzZDplbGVtZW50Pjx4c2Q6ZWxlbWVudCBuYW1lPSJiYXNrZXRTb3VyY2VJZCIg"
		cRet += "dHlwZT0ic291cmNlSWRUeXBlIgltaW5PY2N1cnM9IjAiIG1heE9jY3Vycz0iMSIg"
		cRet += "bmlsbGFibGU9ImZhbHNlIj48eHNkOmFubm90YXRpb24+PHhzZDphcHBpbmZvIHNv"
		cRet += "dXJjZT0iaHR0cDovL3NhcC5jb20veGkvVGV4dElEIj44ZjI2ZjEzMDQ0M2UxMWUw"
		cRet += "YmE3MTU0NGI3YzVkNDgxMDwveHNkOmFwcGluZm8+PC94c2Q6YW5ub3RhdGlvbj48"
		cRet += "L3hzZDplbGVtZW50Pjx4c2Q6ZWxlbWVudCBuYW1lPSJ0cmlwcyIgbWluT2NjdXJz"
		cRet += "PSIxIiBtYXhPY2N1cnM9IjEiCW5pbGxhYmxlPSJmYWxzZSI+PHhzZDphbm5vdGF0"
		cRet += "aW9uPjx4c2Q6YXBwaW5mbyBzb3VyY2U9Imh0dHA6Ly9zYXAuY29tL3hpL1RleHRJ"
		cRet += "RCI+Y2QzOTc3ZTEyZWM3MTFlMDkxM2E1NDFmNTE5MmE2MTU8L3hzZDphcHBpbmZv"
		cRet += "PjwveHNkOmFubm90YXRpb24+PHhzZDpjb21wbGV4VHlwZT48eHNkOnNlcXVlbmNl"
		cRet += "Pjx4c2Q6ZWxlbWVudCBuYW1lPSJ0cmlwIiB0eXBlPSJ0cmlwIgltaW5PY2N1cnM9"
		cRet += "IjEiIG1heE9jY3Vycz0idW5ib3VuZGVkIiBuaWxsYWJsZT0iZmFsc2UiPjx4c2Q6"
		cRet += "YW5ub3RhdGlvbj48eHNkOmFwcGluZm8gc291cmNlPSJodHRwOi8vc2FwLmNvbS94"
		cRet += "aS9UZXh0SUQiPjhmMjZmMTMwNDQzZTExZTBiYTcxNTQ0YjdjNWQ0ODEwPC94c2Q6"
		cRet += "YXBwaW5mbz48L3hzZDphbm5vdGF0aW9uPjwveHNkOmVsZW1lbnQ+PC94c2Q6c2Vx"
		cRet += "dWVuY2U+PC94c2Q6Y29tcGxleFR5cGU+PC94c2Q6ZWxlbWVudD48L3hzZDpzZXF1"
		cRet += "ZW5jZT48L3hzZDpjb21wbGV4VHlwZT48L3hzZDplbGVtZW50PjwhLS0gUmVwcm9n"
		cRet += "cmFtbWluZyBSZXNwb25zZSAtLT48eHNkOmVsZW1lbnQgbmFtZT0icHVibGlzaFJl"
		cRet += "cHJvZ3JhbW1pbmdTZXJ2aWNlUmVzcG9uc2UiPjx4c2Q6YW5ub3RhdGlvbj48eHNk"
		cRet += "OmFwcGluZm8gc291cmNlPSJodHRwOi8vc2FwLmNvbS94aS9UZXh0SUQiPmNkYmFi"
		cRet += "ZDk2NDUwNzExZTBiM2IwMDA1MDU2OTU3NGIwPC94c2Q6YXBwaW5mbz48L3hzZDph"
		cRet += "bm5vdGF0aW9uPjx4c2Q6Y29tcGxleFR5cGU+PHhzZDpzZXF1ZW5jZT48eHNkOmVs"
		cRet += "ZW1lbnQgbmFtZT0iUmVzdWx0IiBtaW5PY2N1cnM9IjEiIG1heE9jY3Vycz0iMSIJ"
		cRet += "bmlsbGFibGU9ImZhbHNlIj48eHNkOmFubm90YXRpb24+PHhzZDphcHBpbmZvIHNv"
		cRet += "dXJjZT0iaHR0cDovL3NhcC5jb20veGkvVGV4dElEIj4zMGM4MzM1MTQ0M2YxMWUw"
		cRet += "YmVjZDU0NGI3YzVkNDgxMDwveHNkOmFwcGluZm8+PC94c2Q6YW5ub3RhdGlvbj48"
		cRet += "eHNkOmNvbXBsZXhUeXBlPjx4c2Q6c2VxdWVuY2U+PHhzZDplbGVtZW50IG5hbWU9"
		cRet += "Iml0ZW0iIG1heE9jY3Vycz0idW5ib3VuZGVkIiBtaW5PY2N1cnM9IjEiPjx4c2Q6"
		cRet += "Y29tcGxleFR5cGU+PHhzZDpzZXF1ZW5jZT48eHNkOmVsZW1lbnQgbmFtZT0iUmVn"
		cRet += "aW9uc291cmNlaWQiIHR5cGU9InNvdXJjZUlkVHlwZSIgbWF4T2NjdXJzPSIxIiBt"
		cRet += "aW5PY2N1cnM9IjEiIG5pbGxhYmxlPSJmYWxzZSIvPjx4c2Q6ZWxlbWVudCBuYW1l"
		cRet += "PSJUcmlwaWQiIHR5cGU9ImlkSW50VHlwZSIgbWF4T2NjdXJzPSIxIiBtaW5PY2N1"
		cRet += "cnM9IjEiIG5pbGxhYmxlPSJmYWxzZSIvPjx4c2Q6ZWxlbWVudCBuYW1lPSJTdGF0"
		cRet += "dXMiIHR5cGU9InJlcHJvZ3JhbW1pbmdTdGF0dXNFbnVtIiBtYXhPY2N1cnM9IjEi"
		cRet += "IG1pbk9jY3Vycz0iMSIgbmlsbGFibGU9ImZhbHNlIi8+PC94c2Q6c2VxdWVuY2U+"
		cRet += "PC94c2Q6Y29tcGxleFR5cGU+PC94c2Q6ZWxlbWVudD48L3hzZDpzZXF1ZW5jZT48"
		cRet += "L3hzZDpjb21wbGV4VHlwZT48L3hzZDplbGVtZW50PjwveHNkOnNlcXVlbmNlPjwv"
		cRet += "eHNkOmNvbXBsZXhUeXBlPjwveHNkOmVsZW1lbnQ+PC94c2Q6c2NoZW1hPjwvd3Nk"
		cRet += "bDp0eXBlcz48d3NkbDptZXNzYWdlIG5hbWU9InB1Ymxpc2hSZXByb2dyYW1taW5n"
		cRet += "U2VydmljZSI+PHdzZGw6cGFydCBuYW1lPSJwdWJsaXNoUmVwcm9ncmFtbWluZ1Nl"
		cRet += "cnZpY2UiCWVsZW1lbnQ9InAxOnB1Ymxpc2hSZXByb2dyYW1taW5nU2VydmljZSIg"
		cRet += "eG1sbnM6d3NkbD0iaHR0cDovL3NjaGVtYXMueG1sc29hcC5vcmcvd3NkbC8iIC8+"
		cRet += "PC93c2RsOm1lc3NhZ2U+PHdzZGw6bWVzc2FnZSBuYW1lPSJwdWJsaXNoUmVwcm9n"
		cRet += "cmFtbWluZ1NlcnZpY2VSZXNwb25zZSI+PHdzZGw6cGFydCBuYW1lPSJwdWJsaXNo"
		cRet += "UmVwcm9ncmFtbWluZ1NlcnZpY2VSZXNwb25zZSIJZWxlbWVudD0icDE6cHVibGlz"
		cRet += "aFJlcHJvZ3JhbW1pbmdTZXJ2aWNlUmVzcG9uc2UiIHhtbG5zOndzZGw9Imh0dHA6"
		cRet += "Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwvIiAvPjwvd3NkbDptZXNzYWdlPjx3"
		cRet += "c2RsOnBvcnRUeXBlIG5hbWU9InB1Ymxpc2hSZXByb2dyYW1taW5nU2VydmljZVJl"
		cRet += "cXVlc3QiPjx3c2RsOm9wZXJhdGlvbiBuYW1lPSJwdWJsaXNoUmVwcm9ncmFtbWlu"
		cRet += "Z1NlcnZpY2VSZXF1ZXN0Ij48d3NkbDppbnB1dCBtZXNzYWdlPSJwMTpwdWJsaXNo"
		cRet += "UmVwcm9ncmFtbWluZ1NlcnZpY2UiIC8+PHdzZGw6b3V0cHV0IG1lc3NhZ2U9InAx"
		cRet += "OnB1Ymxpc2hSZXByb2dyYW1taW5nU2VydmljZVJlc3BvbnNlIiAvPjwvd3NkbDpv"
		cRet += "cGVyYXRpb24+PC93c2RsOnBvcnRUeXBlPjx3c2RsOmJpbmRpbmcgbmFtZT0icHVi"
		cRet += "bGlzaFJlcHJvZ3JhbW1pbmdTZXJ2aWNlUmVxdWVzdEJpbmRpbmciCXR5cGU9InAx"
		cRet += "OnB1Ymxpc2hSZXByb2dyYW1taW5nU2VydmljZVJlcXVlc3QiIHhtbG5zOndzZGw9"
		cRet += "Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwvIj48c29hcDpiaW5kaW5n"
		cRet += "IHN0eWxlPSJkb2N1bWVudCIJdHJhbnNwb3J0PSJodHRwOi8vc2NoZW1hcy54bWxz"
		cRet += "b2FwLm9yZy9zb2FwL2h0dHAiIHhtbG5zOnNvYXA9Imh0dHA6Ly9zY2hlbWFzLnht"
		cRet += "bHNvYXAub3JnL3dzZGwvc29hcC8iIC8+PHdzZGw6b3BlcmF0aW9uIG5hbWU9InB1"
		cRet += "Ymxpc2hSZXByb2dyYW1taW5nU2VydmljZVJlcXVlc3QiPjxzb2FwOm9wZXJhdGlv"
		cRet += "biBzb2FwQWN0aW9uPSJodHRwOi8vc2FwLmNvbS94aS9XZWJTZXJ2aWNlL3NvYXAx"
		cRet += "LjEiCXhtbG5zOnNvYXA9Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwv"
		cRet += "c29hcC8iIC8+PHdzZGw6aW5wdXQ+PHNvYXA6Ym9keSB1c2U9ImxpdGVyYWwiIHht"
		cRet += "bG5zOnNvYXA9Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwvc29hcC8i"
		cRet += "IC8+PC93c2RsOmlucHV0Pjx3c2RsOm91dHB1dD48c29hcDpib2R5IHVzZT0ibGl0"
		cRet += "ZXJhbCIgeG1sbnM6c29hcD0iaHR0cDovL3NjaGVtYXMueG1sc29hcC5vcmcvd3Nk"
		cRet += "bC9zb2FwLyIgLz48L3dzZGw6b3V0cHV0Pjwvd3NkbDpvcGVyYXRpb24+PC93c2Rs"
		cRet += "OmJpbmRpbmc+PHdzZGw6c2VydmljZSBuYW1lPSJwdWJsaXNoUmVwcm9ncmFtbWlu"
		cRet += "Z1NlcnZpY2VSZXF1ZXN0U2VydmljZSI+PHdzZGw6cG9ydCBuYW1lPSJwdWJsaXNo"
		cRet += "UmVwcm9ncmFtbWluZ1NlcnZpY2VSZXF1ZXN0UG9ydCIJYmluZGluZz0icDE6cHVi"
		cRet += "bGlzaFJlcHJvZ3JhbW1pbmdTZXJ2aWNlUmVxdWVzdEJpbmRpbmciIHhtbG5zOndz"
		cRet += "ZGw9Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwvIj48c29hcDphZGRy"
		cRet += "ZXNzCWxvY2F0aW9uPSJbTE9DQVRJT05dIgl4bWxuczpzb2FwPSJodHRwOi8vc2No"
		cRet += "ZW1hcy54bWxzb2FwLm9yZy93c2RsL3NvYXAvIiAvPjwvd3NkbDpwb3J0Pjwvd3Nk"
		cRet += "bDpzZXJ2aWNlPjwvd3NkbDpkZWZpbml0aW9ucz4="
		cRet := Decode64(cRet)
	EndIf
	
	//Alteração da informação location para o endereço informado na requisição
	If !Empty(cRet)
		cRet := LocWsdl(cRet)
	EndIf
Return cRet

Function ReprogramService(oXmlBody,cConteudo)
	Local cRet := ""
	Local oRet
	Local bErrorF := Errorblock({|e| TmsLogMsg("WARN",'[Thread ' + cValToChar(ThreadId()) + '] ' + e:DESCRIPTION + CHR(13) + CHR(10) + e:ERRORSTACK + CHR(13) + CHR(10) + e:ERRORENV  ),SetFaultTMS('Falha ambiente',e:DESCRIPTION)})
	
	Begin Sequence
	oRet := TMSXFUNWCAN(oXmlBody,@cConteudo,'reprogram')
	End Sequence
	Errorblock(bErrorF)
	
	cRet += StrTran(__cStrEnv,'/"><', '/" xmlns:ns1="urn:neolog:cockpit:TripReprogrammingRequestService"><')
	cRet += WSSoapValue("ns1:publishReprogrammingServiceResponse", oRet, oRet , "publishReprogrammingService", .F. , .F., 0 , NIL, .F.)
	cRet += __cEndEnv
	
Return cRet

Function WsdlCancelService()
	Local cRet := ""
	cRet := GetWsdl("publishCancelService")
	
	If Empty(cRet) //xml sem linhas, utilizando base64encode
		cRet += "PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiPz48d3NkbDpkZWZp"
		cRet += "bml0aW9ucyBuYW1lPSJwdWJsaXNoQ2FuY2VsU2VydmljZVJlcXVlc3QiIHRhcmdl"
		cRet += "dE5hbWVzcGFjZT0idXJuOm5lb2xvZzpjb2NrcGl0OlRyaXBDYW5jZWxSZXF1ZXN0"
		cRet += "U2VydmljZSIgeG1sbnM6cDE9InVybjpuZW9sb2c6Y29ja3BpdDpUcmlwQ2FuY2Vs"
		cRet += "UmVxdWVzdFNlcnZpY2UiIHhtbG5zOndzZGw9Imh0dHA6Ly9zY2hlbWFzLnhtbHNv"
		cRet += "YXAub3JnL3dzZGwvIiB4bWxuczp4c2Q9Imh0dHA6Ly93d3cudzMub3JnLzIwMDEv"
		cRet += "WE1MU2NoZW1hIj48d3NkbDp0eXBlcz48eHNkOnNjaGVtYSB0YXJnZXROYW1lc3Bh"
		cRet += "Y2U9InVybjpuZW9sb2c6Y29ja3BpdDpUcmlwQ2FuY2VsUmVxdWVzdFNlcnZpY2Ui"
		cRet += "IHhtbG5zPSJ1cm46bmVvbG9nOmNvY2twaXQ6VHJpcENhbmNlbFJlcXVlc3RTZXJ2"
		cRet += "aWNlIj48IS0tIFJlc3RyacOnw7VlcyBkZSBpZHMgSW50ZWdlciAtLT48eHNkOnNp"
		cRet += "bXBsZVR5cGUgbmFtZT0iaWRJbnRUeXBlIj48eHNkOnJlc3RyaWN0aW9uIGJhc2U9"
		cRet += "InhzZDppbnRlZ2VyIj48eHNkOm1pbkV4Y2x1c2l2ZSB2YWx1ZT0iMCIgLz48eHNk"
		cRet += "Om1heEV4Y2x1c2l2ZSB2YWx1ZT0iMTAwMDAwMDAwMDAiIC8+PC94c2Q6cmVzdHJp"
		cRet += "Y3Rpb24+PC94c2Q6c2ltcGxlVHlwZT48IS0tIFJlc3RyacOnw7VlcyBkZSBpZHMg"
		cRet += "U3RyaW5nIC0tPjx4c2Q6c2ltcGxlVHlwZSBuYW1lPSJzb3VyY2VJZFR5cGUiPjx4"
		cRet += "c2Q6cmVzdHJpY3Rpb24gYmFzZT0ieHNkOnN0cmluZyI+PHhzZDp3aGl0ZVNwYWNl"
		cRet += "IHZhbHVlPSJjb2xsYXBzZSIgLz48eHNkOm1pbkxlbmd0aCB2YWx1ZT0iMSIgLz48"
		cRet += "eHNkOm1heExlbmd0aCB2YWx1ZT0iMzAiIC8+PC94c2Q6cmVzdHJpY3Rpb24+PC94"
		cRet += "c2Q6c2ltcGxlVHlwZT48IS0tIFJlc3RyacOnw7VlcyBkZSBzdGF0dXMgZGUgY2Fu"
		cRet += "Y2VsYW1lbnRvIChlbnVtKSAtLT48eHNkOnNpbXBsZVR5cGUgbmFtZT0iY2FuY2Vs"
		cRet += "U3RhdHVzRW51bSI+PHhzZDpyZXN0cmljdGlvbiBiYXNlPSJ4c2Q6aW50ZWdlciI+"
		cRet += "PHhzZDptaW5JbmNsdXNpdmUgdmFsdWU9IjAiIC8+PHhzZDptYXhJbmNsdXNpdmUg"
		cRet += "dmFsdWU9IjMiIC8+PC94c2Q6cmVzdHJpY3Rpb24+PC94c2Q6c2ltcGxlVHlwZT48"
		cRet += "IS0tIERlZmluacOnw6NvIGRvIGVsZW1lbnRvIExvYWQgLS0+PHhzZDpjb21wbGV4"
		cRet += "VHlwZSBuYW1lPSJsb2FkIj48eHNkOnNlcXVlbmNlPjx4c2Q6ZWxlbWVudCBuYW1l"
		cRet += "PSJsb2FkSWQiIHR5cGU9ImlkSW50VHlwZSIJbWluT2NjdXJzPSIxIiBtYXhPY2N1"
		cRet += "cnM9IjEiIG5pbGxhYmxlPSJmYWxzZSIgLz48eHNkOmVsZW1lbnQgbmFtZT0ibG9h"
		cRet += "ZFNvdXJjZUlkIiB0eXBlPSJzb3VyY2VJZFR5cGUiCW1pbk9jY3Vycz0iMCIgbWF4"
		cRet += "T2NjdXJzPSIxIiBuaWxsYWJsZT0iZmFsc2UiIC8+CQkJCQkJPC94c2Q6c2VxdWVu"
		cRet += "Y2U+PC94c2Q6Y29tcGxleFR5cGU+PCEtLSBEZWZpbmnDp8OjbyBkbyBlbGVtZW50"
		cRet += "byBUcmlwIC0tPjx4c2Q6Y29tcGxleFR5cGUgbmFtZT0idHJpcCI+PHhzZDpzZXF1"
		cRet += "ZW5jZT48eHNkOmVsZW1lbnQgbmFtZT0idHJpcElkIiB0eXBlPSJpZEludFR5cGUi"
		cRet += "CW1pbk9jY3Vycz0iMSIgbWF4T2NjdXJzPSIxIiBuaWxsYWJsZT0iZmFsc2UiIC8+"
		cRet += "PHhzZDplbGVtZW50IG5hbWU9ImxvYWRzIiBtaW5PY2N1cnM9IjEiIG1heE9jY3Vy"
		cRet += "cz0iMSIJbmlsbGFibGU9ImZhbHNlIj48eHNkOmNvbXBsZXhUeXBlPjx4c2Q6c2Vx"
		cRet += "dWVuY2U+PHhzZDplbGVtZW50IG5hbWU9ImxvYWQiIHR5cGU9ImxvYWQiCW1pbk9j"
		cRet += "Y3Vycz0iMSIgbWF4T2NjdXJzPSJ1bmJvdW5kZWQiIG5pbGxhYmxlPSJmYWxzZSI+"
		cRet += "PC94c2Q6ZWxlbWVudD48L3hzZDpzZXF1ZW5jZT48L3hzZDpjb21wbGV4VHlwZT48"
		cRet += "L3hzZDplbGVtZW50Pgk8L3hzZDpzZXF1ZW5jZT48L3hzZDpjb21wbGV4VHlwZT48"
		cRet += "IS0tIENhbmNlbCBSZXF1ZXN0IC0tPjx4c2Q6ZWxlbWVudCBuYW1lPSJwdWJsaXNo"
		cRet += "Q2FuY2VsU2VydmljZSI+PHhzZDpjb21wbGV4VHlwZT48eHNkOnNlcXVlbmNlPjx4"
		cRet += "c2Q6ZWxlbWVudCBuYW1lPSJiYXNrZXRTb3VyY2VJZCIgdHlwZT0ic291cmNlSWRU"
		cRet += "eXBlIgltaW5PY2N1cnM9IjAiIG1heE9jY3Vycz0iMSIgbmlsbGFibGU9ImZhbHNl"
		cRet += "IiAvPjx4c2Q6ZWxlbWVudCBuYW1lPSJyZWdpb25Tb3VyY2VJZCIgdHlwZT0ic291"
		cRet += "cmNlSWRUeXBlIgltaW5PY2N1cnM9IjEiIG1heE9jY3Vycz0iMSIgbmlsbGFibGU9"
		cRet += "ImZhbHNlIiAvPjx4c2Q6ZWxlbWVudCBuYW1lPSJ0cmlwcyIgbWluT2NjdXJzPSIx"
		cRet += "IiBtYXhPY2N1cnM9IjEiCW5pbGxhYmxlPSJmYWxzZSI+PHhzZDpjb21wbGV4VHlw"
		cRet += "ZT48eHNkOnNlcXVlbmNlPjx4c2Q6ZWxlbWVudCBuYW1lPSJ0cmlwIiB0eXBlPSJ0"
		cRet += "cmlwIgltaW5PY2N1cnM9IjEiIG1heE9jY3Vycz0idW5ib3VuZGVkIiBuaWxsYWJs"
		cRet += "ZT0iZmFsc2UiPjwveHNkOmVsZW1lbnQ+PC94c2Q6c2VxdWVuY2U+PC94c2Q6Y29t"
		cRet += "cGxleFR5cGU+PC94c2Q6ZWxlbWVudD48L3hzZDpzZXF1ZW5jZT48L3hzZDpjb21w"
		cRet += "bGV4VHlwZT48L3hzZDplbGVtZW50PjwhLS0gQ2FuY2VsIFJlc3BvbnNlIC0tPjx4"
		cRet += "c2Q6ZWxlbWVudCBuYW1lPSJwdWJsaXNoQ2FuY2VsU2VydmljZVJlc3BvbnNlIj48"
		cRet += "eHNkOmNvbXBsZXhUeXBlPjx4c2Q6c2VxdWVuY2U+PHhzZDplbGVtZW50IG5hbWU9"
		cRet += "IlJlc3VsdCIgbWluT2NjdXJzPSIxIiBtYXhPY2N1cnM9IjEiCW5pbGxhYmxlPSJm"
		cRet += "YWxzZSI+PHhzZDpjb21wbGV4VHlwZT48eHNkOnNlcXVlbmNlPjx4c2Q6ZWxlbWVu"
		cRet += "dCBuYW1lPSJpdGVtIiBtYXhPY2N1cnM9InVuYm91bmRlZCIgbWluT2NjdXJzPSIx"
		cRet += "Ij48eHNkOmNvbXBsZXhUeXBlPjx4c2Q6c2VxdWVuY2U+PHhzZDplbGVtZW50CW5h"
		cRet += "bWU9IlRyaXBpZCIgdHlwZT0iaWRJbnRUeXBlIiBtYXhPY2N1cnM9IjEiIG1pbk9j"
		cRet += "Y3Vycz0iMSIgbmlsbGFibGU9ImZhbHNlIj48L3hzZDplbGVtZW50Pjx4c2Q6ZWxl"
		cRet += "bWVudAluYW1lPSJSZWdpb25zb3VyY2VpZCIgdHlwZT0ic291cmNlSWRUeXBlIiBt"
		cRet += "YXhPY2N1cnM9IjEiCW1pbk9jY3Vycz0iMSIgbmlsbGFibGU9ImZhbHNlIj48L3hz"
		cRet += "ZDplbGVtZW50Pjx4c2Q6ZWxlbWVudAluYW1lPSJTdGF0dXMiIHR5cGU9ImNhbmNl"
		cRet += "bFN0YXR1c0VudW0iIG1heE9jY3Vycz0iMSIJbWluT2NjdXJzPSIxIiBuaWxsYWJs"
		cRet += "ZT0iZmFsc2UiPjwveHNkOmVsZW1lbnQ+PCEtLSBPcGNpb25hbCwgcG9kZSB0ZXIg"
		cRet += "dsOhcmlhcyAtLT48eHNkOmVsZW1lbnQJbmFtZT0iRXJyb3JtZXNzYWdlIiB0eXBl"
		cRet += "PSJ4c2Q6c3RyaW5nIiBtYXhPY2N1cnM9InVuYm91bmRlZCIgbWluT2NjdXJzPSIw"
		cRet += "Ij48L3hzZDplbGVtZW50PjwveHNkOnNlcXVlbmNlPjwveHNkOmNvbXBsZXhUeXBl"
		cRet += "PjwveHNkOmVsZW1lbnQ+PC94c2Q6c2VxdWVuY2U+PC94c2Q6Y29tcGxleFR5cGU+"
		cRet += "PC94c2Q6ZWxlbWVudD48L3hzZDpzZXF1ZW5jZT48L3hzZDpjb21wbGV4VHlwZT48"
		cRet += "L3hzZDplbGVtZW50PjwveHNkOnNjaGVtYT48L3dzZGw6dHlwZXM+PHdzZGw6bWVz"
		cRet += "c2FnZSBuYW1lPSJwdWJsaXNoQ2FuY2VsU2VydmljZSI+PHdzZGw6cGFydCBuYW1l"
		cRet += "PSJwdWJsaXNoQ2FuY2VsU2VydmljZSIJZWxlbWVudD0icDE6cHVibGlzaENhbmNl"
		cRet += "bFNlcnZpY2UiIHhtbG5zOndzZGw9Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3Jn"
		cRet += "L3dzZGwvIiAvPjwvd3NkbDptZXNzYWdlPjx3c2RsOm1lc3NhZ2UgbmFtZT0icHVi"
		cRet += "bGlzaENhbmNlbFNlcnZpY2VSZXNwb25zZSI+PHdzZGw6cGFydCBuYW1lPSJwdWJs"
		cRet += "aXNoQ2FuY2VsU2VydmljZVJlc3BvbnNlIgllbGVtZW50PSJwMTpwdWJsaXNoQ2Fu"
		cRet += "Y2VsU2VydmljZVJlc3BvbnNlIiB4bWxuczp3c2RsPSJodHRwOi8vc2NoZW1hcy54"
		cRet += "bWxzb2FwLm9yZy93c2RsLyIgLz48L3dzZGw6bWVzc2FnZT48d3NkbDpwb3J0VHlw"
		cRet += "ZSBuYW1lPSJwdWJsaXNoQ2FuY2VsU2VydmljZVJlcXVlc3QiPjx3c2RsOm9wZXJh"
		cRet += "dGlvbiBuYW1lPSJwdWJsaXNoQ2FuY2VsU2VydmljZVJlcXVlc3QiPjx3c2RsOmlu"
		cRet += "cHV0IG1lc3NhZ2U9InAxOnB1Ymxpc2hDYW5jZWxTZXJ2aWNlIiAvPjx3c2RsOm91"
		cRet += "dHB1dCBtZXNzYWdlPSJwMTpwdWJsaXNoQ2FuY2VsU2VydmljZVJlc3BvbnNlIiAv"
		cRet += "Pjwvd3NkbDpvcGVyYXRpb24+PC93c2RsOnBvcnRUeXBlPjx3c2RsOmJpbmRpbmcg"
		cRet += "bmFtZT0icHVibGlzaENhbmNlbFNlcnZpY2VSZXF1ZXN0QmluZGluZyIJdHlwZT0i"
		cRet += "cDE6cHVibGlzaENhbmNlbFNlcnZpY2VSZXF1ZXN0IiB4bWxuczp3c2RsPSJodHRw"
		cRet += "Oi8vc2NoZW1hcy54bWxzb2FwLm9yZy93c2RsLyI+PHNvYXA6YmluZGluZyBzdHls"
		cRet += "ZT0iZG9jdW1lbnQiCXRyYW5zcG9ydD0iaHR0cDovL3NjaGVtYXMueG1sc29hcC5v"
		cRet += "cmcvc29hcC9odHRwIiB4bWxuczpzb2FwPSJodHRwOi8vc2NoZW1hcy54bWxzb2Fw"
		cRet += "Lm9yZy93c2RsL3NvYXAvIiAvPjx3c2RsOm9wZXJhdGlvbiBuYW1lPSJwdWJsaXNo"
		cRet += "Q2FuY2VsU2VydmljZVJlcXVlc3QiPjxzb2FwOm9wZXJhdGlvbiBzb2FwQWN0aW9u"
		cRet += "PSJodHRwOi8vd3d3Lm5lb2xvZy5jb20uYnIvY3BsL3B1Ymxpc2hpbmcvcmVsZWFz"
		cRet += "ZVRyaXAiCXhtbG5zOnNvYXA9Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dz"
		cRet += "ZGwvc29hcC8iIC8+PHdzZGw6aW5wdXQ+PHNvYXA6Ym9keSB1c2U9ImxpdGVyYWwi"
		cRet += "IHhtbG5zOnNvYXA9Imh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzZGwvc29h"
		cRet += "cC8iIC8+PC93c2RsOmlucHV0Pjx3c2RsOm91dHB1dD48c29hcDpib2R5IHVzZT0i"
		cRet += "bGl0ZXJhbCIgeG1sbnM6c29hcD0iaHR0cDovL3NjaGVtYXMueG1sc29hcC5vcmcv"
		cRet += "d3NkbC9zb2FwLyIgLz48L3dzZGw6b3V0cHV0Pjwvd3NkbDpvcGVyYXRpb24+PC93"
		cRet += "c2RsOmJpbmRpbmc+PHdzZGw6c2VydmljZSBuYW1lPSJwdWJsaXNoQ2FuY2VsU2Vy"
		cRet += "dmljZVJlcXVlc3RTZXJ2aWNlIj48d3NkbDpwb3J0IG5hbWU9InB1Ymxpc2hDYW5j"
		cRet += "ZWxTZXJ2aWNlUmVxdWVzdFBvcnQiCWJpbmRpbmc9InAxOnB1Ymxpc2hDYW5jZWxT"
		cRet += "ZXJ2aWNlUmVxdWVzdEJpbmRpbmciIHhtbG5zOndzZGw9Imh0dHA6Ly9zY2hlbWFz"
		cRet += "LnhtbHNvYXAub3JnL3dzZGwvIj48c29hcDphZGRyZXNzCWxvY2F0aW9uPSJbTE9D"
		cRet += "QVRJT05dIgl4bWxuczpzb2FwPSJodHRwOi8vc2NoZW1hcy54bWxzb2FwLm9yZy93"
		cRet += "c2RsL3NvYXAvIiAvPjwvd3NkbDpwb3J0Pjwvd3NkbDpzZXJ2aWNlPjwvd3NkbDpk"
		cRet += "ZWZpbml0aW9ucz4="
		cRet := Decode64(cRet)
	EndIf
	
	//Alteração da informação location para o endereço informado na requisição
	If !Empty(cRet)
		cRet := LocWsdl(cRet)
	EndIf
Return cRet

Function CancelService(oXmlBody,cConteudo)
	Local cRet := ""
	Local oRet
	Local bErrorF := Errorblock({|e| TmsLogMsg("WARN",'[Thread ' + cValToChar(ThreadId()) + '] ' + e:DESCRIPTION + CHR(13) + CHR(10) + e:ERRORSTACK + CHR(13) + CHR(10) + e:ERRORENV  ),SetFaultTMS('Falha ambiente',e:DESCRIPTION)})
	
	Begin Sequence
	oRet := TMSXFUNWCAN(oXmlBody,@cConteudo,'cancel')
	End Sequence
	Errorblock(bErrorF)
	
	cRet += StrTran(__cStrEnv,'/"><', '/" xmlns:ns1="urn:neolog:cockpit:TripCancelRequestService"><')
	cRet += WSSoapValue("ns1:publishCancelServiceResponse", oRet, oRet , "publishCancelServiceResponse", .F. , .F., 0 , NIL, .F.)
	cRet += __cEndEnv
	
Return cRet

Function PublishReleasedTrip(oXmlBody,cConteudo)
	Local cRet := ""
	Local bErrorF := Errorblock({|e| lRet := .F.,TmsLogMsg("WARN",'[Thread ' + cValToChar(ThreadId()) + '] ' + e:DESCRIPTION + CHR(13) + CHR(10) + e:ERRORSTACK + CHR(13) + CHR(10) + e:ERRORENV  ),SetFaultTMS('Falha ambiente',e:DESCRIPTION)})
	Local lRet := .F.
	Begin Sequence
	lRet := TMSXFUNWADD(oXmlBody,@cConteudo)
	End Sequence
	Errorblock(bErrorF)
	cRet += __cStrEnv
	cRet += '<ns1:publishReleasedTripResponse xmlns:ns1="urn:neolog:cockpit:TripReleaseRequestPublishingService">' + If(lRet,"S","N") + '</ns1:publishReleasedTripResponse>'
	cRet += __cEndEnv
Return cRet

Function WsdlPublishReleasedTrip()
	Local cRet := ""
	cRet := GetWsdl("publishReleasedTripRequestService")
	If Empty(cRet)
		cRet += "PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiPz48ZGVmaW5pdGlv"
		cRet += "bnMgbmFtZT0icHVibGlzaFJlbGVhc2VkVHJpcFJlcXVlc3RTZXJ2aWNlIiB0YXJn"
		cRet += "ZXROYW1lc3BhY2U9InVybjpuZW9sb2c6Y29ja3BpdDpUcmlwUmVsZWFzZVJlcXVl"
		cRet += "c3RQdWJsaXNoaW5nU2VydmljZSIgeG1sbnM9Imh0dHA6Ly9zY2hlbWFzLnhtbHNv"
		cRet += "YXAub3JnL3dzZGwvIiB4bWxuczp0bnM9InVybjpuZW9sb2c6Y29ja3BpdDpUcmlw"
		cRet += "UmVsZWFzZVJlcXVlc3RQdWJsaXNoaW5nU2VydmljZSIgeG1sbnM6eHNkPSJodHRw"
		cRet += "Oi8vd3d3LnczLm9yZy8yMDAxL1hNTFNjaGVtYSIgeG1sbnM6c29hcD0iaHR0cDov"
		cRet += "L3NjaGVtYXMueG1sc29hcC5vcmcvd3NkbC9zb2FwLyI+PHR5cGVzPjx4czpzY2hl"
		cRet += "bWEgdGFyZ2V0TmFtZXNwYWNlPSJ1cm46bmVvbG9nOmNvY2twaXQ6VHJpcFJlbGVh"
		cRet += "c2VSZXF1ZXN0UHVibGlzaGluZ1NlcnZpY2UiIHZlcnNpb249IjEuMCIgeG1sbnM6"
		cRet += "dG5zPSJ1cm46bmVvbG9nOmNvY2twaXQ6VHJpcFJlbGVhc2VSZXF1ZXN0UHVibGlz"
		cRet += "aGluZ1NlcnZpY2UiIHhtbG5zOnhzPSJodHRwOi8vd3d3LnczLm9yZy8yMDAxL1hN"
		cRet += "TFNjaGVtYSI+PHhzOmVsZW1lbnQgbmFtZT0icHVibGlzaFJlbGVhc2VkVHJpcCI+"
		cRet += "PHhzOmNvbXBsZXhUeXBlPjx4czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBuYW1lPSJt"
		cRet += "ZXNzYWdlSWQiIHR5cGU9InhzOmxvbmciLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9"
		cRet += "IjAiIG5hbWU9Im9yZGVyQnJlYWtQYXJ0cyI+PHhzOmNvbXBsZXhUeXBlPjx4czpz"
		cRet += "ZXF1ZW5jZT48eHM6ZWxlbWVudCBtYXhPY2N1cnM9InVuYm91bmRlZCIgbmFtZT0i"
		cRet += "b3JkZXJCcmVha1BhcnQiIHR5cGU9InRuczpvcmRlckJyZWFrUGFydCIvPjwveHM6"
		cRet += "c2VxdWVuY2U+PC94czpjb21wbGV4VHlwZT48L3hzOmVsZW1lbnQ+PHhzOmVsZW1l"
		cRet += "bnQgbmFtZT0idHJpcFJlbGVhc2VSZXF1ZXN0cyI+PHhzOmNvbXBsZXhUeXBlPjx4"
		cRet += "czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBtYXhPY2N1cnM9InVuYm91bmRlZCIgbmFt"
		cRet += "ZT0idHJpcFJlbGVhc2VSZXF1ZXN0Ij48eHM6Y29tcGxleFR5cGU+PHhzOnNlcXVl"
		cRet += "bmNlPjx4czplbGVtZW50IG5hbWU9InJlZ2lvblNvdXJjZUlkIiB0eXBlPSJ4czpz"
		cRet += "dHJpbmciLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9IjAiIG5hbWU9ImJhc2tldFNv"
		cRet += "dXJjZUlkIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6ZWxlbWVudCBuYW1lPSJpZGVu"
		cRet += "dGlmaWVyIiB0eXBlPSJ4czpsb25nIi8+PHhzOmVsZW1lbnQgbmFtZT0iZnJlaWdo"
		cRet += "dFZhbHVlIiB0eXBlPSJ4czpmbG9hdCIvPjx4czplbGVtZW50IG5hbWU9ImNhcnJp"
		cRet += "ZXJJZCIgdHlwZT0ieHM6c3RyaW5nIi8+PHhzOmVsZW1lbnQgbmFtZT0idmVoaWNs"
		cRet += "ZUlkIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9IjAi"
		cRet += "IG5hbWU9InZlaGljbGVEZXNjcmlwdGlvbiIgdHlwZT0ieHM6c3RyaW5nIi8+PHhz"
		cRet += "OmVsZW1lbnQgbWluT2NjdXJzPSIwIiBuYW1lPSJ0cnVja0xpY2Vuc2VQbGF0ZSIg"
		cRet += "dHlwZT0ieHM6c3RyaW5nIi8+PHhzOmVsZW1lbnQgbWluT2NjdXJzPSIwIiBuYW1l"
		cRet += "PSJ0cnVja0xpY2Vuc2VQbGF0ZVN0YXRlIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6"
		cRet += "ZWxlbWVudCBtaW5PY2N1cnM9IjAiIG5hbWU9InRydWNrU3RhdHVzSWQiIHR5cGU9"
		cRet += "InhzOnN0cmluZyIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0idHJ1"
		cRet += "Y2tTdGF0dXNEZXNjcmlwdGlvbiIgdHlwZT0ieHM6c3RyaW5nIi8+PHhzOmVsZW1l"
		cRet += "bnQgbWluT2NjdXJzPSIwIiBuYW1lPSJ0cnVja0F4bGVzUXVhbnRpdHkiIHR5cGU9"
		cRet += "InhzOmxvbmciLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9IjAiIG5hbWU9InRyaXBD"
		cRet += "bGFzc2lmaWNhdGlvblNvdXJjZUlkIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6ZWxl"
		cRet += "bWVudCBtaW5PY2N1cnM9IjAiIG5hbWU9ImNsYXNzaWZpY2F0aW9ucyIgdHlwZT0i"
		cRet += "dG5zOmNsYXNzaWZpY2F0aW9ucyIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIg"
		cRet += "bmFtZT0iYXR0cmlidXRlcyIgdHlwZT0idG5zOmF0dHJpYnV0ZXMiLz48eHM6ZWxl"
		cRet += "bWVudCBtaW5PY2N1cnM9IjAiIG5hbWU9ImNvbW1lbnRzIiB0eXBlPSJ4czpzdHJp"
		cRet += "bmciLz48eHM6ZWxlbWVudCBuYW1lPSJsb2FkcyI+PHhzOmNvbXBsZXhUeXBlPjx4"
		cRet += "czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBtYXhPY2N1cnM9InVuYm91bmRlZCIgbmFt"
		cRet += "ZT0ibG9hZCIgdHlwZT0idG5zOmxvYWQiLz48L3hzOnNlcXVlbmNlPjwveHM6Y29t"
		cRet += "cGxleFR5cGU+PC94czplbGVtZW50PjwveHM6c2VxdWVuY2U+PC94czpjb21wbGV4"
		cRet += "VHlwZT48L3hzOmVsZW1lbnQ+PC94czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBl"
		cRet += "PjwveHM6ZWxlbWVudD48L3hzOnNlcXVlbmNlPjwveHM6Y29tcGxleFR5cGU+PC94"
		cRet += "czplbGVtZW50Pjx4czplbGVtZW50IG5hbWU9InB1Ymxpc2hSZWxlYXNlZFRyaXBS"
		cRet += "ZXNwb25zZSIgbmlsbGFibGU9InRydWUiIHR5cGU9InhzOnN0cmluZyIvPjx4czpj"
		cRet += "b21wbGV4VHlwZSBuYW1lPSJvcmRlckJyZWFrUGFydCI+PHhzOnNlcXVlbmNlPjx4"
		cRet += "czplbGVtZW50IG5hbWU9InJlZ2lvblNvdXJjZUlkIiB0eXBlPSJ4czpzdHJpbmci"
		cRet += "Lz48eHM6ZWxlbWVudCBuYW1lPSJvcmRlckJyZWFrUGFydElkIiB0eXBlPSJ4czps"
		cRet += "b25nIi8+PHhzOmVsZW1lbnQgbmFtZT0ib3JkZXJTb3VyY2VJZCIgdHlwZT0ieHM6"
		cRet += "c3RyaW5nIi8+PHhzOmVsZW1lbnQgbmFtZT0ib3JkZXJUeXBlU291cmNlSWQiIHR5"
		cRet += "cGU9InhzOnN0cmluZyIvPjx4czplbGVtZW50IG5hbWU9Im9yZGVySXRlbVNvdXJj"
		cRet += "ZUlkIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6ZWxlbWVudCBuYW1lPSJsb2FkSWQi"
		cRet += "IHR5cGU9InhzOmxvbmciLz48eHM6ZWxlbWVudCBuYW1lPSJzaGlwbWVudFVuaXRJ"
		cRet += "ZCIgdHlwZT0ieHM6bG9uZyIvPjx4czplbGVtZW50IG5hbWU9InF1YW50U2hpcG1V"
		cRet += "bml0cyIgdHlwZT0ieHM6ZmxvYXQiLz48eHM6ZWxlbWVudCBuYW1lPSJxdWFudFBy"
		cRet += "b2RVbml0cyIgdHlwZT0ieHM6ZmxvYXQiLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9"
		cRet += "IjAiIG5hbWU9ImF0dHJpYnV0ZXMiIHR5cGU9InRuczphdHRyaWJ1dGVzIi8+PC94"
		cRet += "czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBlPjx4czpjb21wbGV4VHlwZSBuYW1l"
		cRet += "PSJhdHRyaWJ1dGVzIj48eHM6c2VxdWVuY2U+PHhzOmVsZW1lbnQgbWF4T2NjdXJz"
		cRet += "PSJ1bmJvdW5kZWQiIG5hbWU9ImF0dHJpYnV0ZSI+PHhzOmNvbXBsZXhUeXBlPjx4"
		cRet += "czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBuYW1lPSJuYW1lIiB0eXBlPSJ4czpzdHJp"
		cRet += "bmciLz48eHM6ZWxlbWVudCBuYW1lPSJ2YWx1ZSIgdHlwZT0ieHM6c3RyaW5nIi8+"
		cRet += "PC94czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBlPjwveHM6ZWxlbWVudD48L3hz"
		cRet += "OnNlcXVlbmNlPjwveHM6Y29tcGxleFR5cGU+PHhzOmNvbXBsZXhUeXBlIG5hbWU9"
		cRet += "ImNsYXNzaWZpY2F0aW9ucyI+PHhzOnNlcXVlbmNlPjx4czplbGVtZW50IG1heE9j"
		cRet += "Y3Vycz0idW5ib3VuZGVkIiBuYW1lPSJjbGFzc2lmaWNhdGlvbiI+PHhzOmNvbXBs"
		cRet += "ZXhUeXBlPjx4czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBuYW1lPSJ0eXBlIiB0eXBl"
		cRet += "PSJ4czpzdHJpbmciLz48eHM6ZWxlbWVudCBuYW1lPSJ2YWx1ZSIgdHlwZT0ieHM6"
		cRet += "c3RyaW5nIi8+PC94czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBlPjwveHM6ZWxl"
		cRet += "bWVudD48L3hzOnNlcXVlbmNlPjwveHM6Y29tcGxleFR5cGU+PHhzOmNvbXBsZXhU"
		cRet += "eXBlIG5hbWU9ImxvYWQiPjx4czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBuYW1lPSJp"
		cRet += "ZGVudGlmaWVyIiB0eXBlPSJ4czpsb25nIi8+PHhzOmVsZW1lbnQgbmFtZT0ic2Vy"
		cRet += "dmljZVR5cGVJZCIgdHlwZT0ieHM6bG9uZyIvPjx4czplbGVtZW50IG5hbWU9InNl"
		cRet += "cnZpY2VUeXBlRGVzY3JpcHRpb24iIHR5cGU9InhzOnN0cmluZyIvPjx4czplbGVt"
		cRet += "ZW50IG5hbWU9ImxvYWRNb2RlIiB0eXBlPSJ4czppbnQiLz48eHM6ZWxlbWVudCBu"
		cRet += "YW1lPSJtb2RhbCIgdHlwZT0ieHM6aW50Ii8+PHhzOmVsZW1lbnQgbmFtZT0iZGlz"
		cRet += "dGFuY2UiIHR5cGU9InhzOmZsb2F0Ii8+PHhzOmVsZW1lbnQgbmFtZT0iZnJlaWdo"
		cRet += "dCIgdHlwZT0ieHM6ZmxvYXQiLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9IjAiIG5h"
		cRet += "bWU9ImRpc3BhdGNoTGltaXRUaW1lIiB0eXBlPSJ4czpkYXRlVGltZSIvPjx4czpl"
		cRet += "bGVtZW50IG5hbWU9InN0b3BzIj48eHM6Y29tcGxleFR5cGU+PHhzOnNlcXVlbmNl"
		cRet += "Pjx4czplbGVtZW50IG1heE9jY3Vycz0idW5ib3VuZGVkIiBuYW1lPSJzdG9wIiB0"
		cRet += "eXBlPSJ0bnM6c3RvcCIvPjwveHM6c2VxdWVuY2U+PC94czpjb21wbGV4VHlwZT48"
		cRet += "L3hzOmVsZW1lbnQ+PC94czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBlPjx4czpj"
		cRet += "b21wbGV4VHlwZSBuYW1lPSJzdG9wIj48eHM6c2VxdWVuY2U+PHhzOmVsZW1lbnQg"
		cRet += "bmFtZT0iaWRlbnRpZmllciIgdHlwZT0ieHM6bG9uZyIvPjx4czplbGVtZW50IG5h"
		cRet += "bWU9ImxvY2FsaXR5U291cmNlSWQiIHR5cGU9InhzOnN0cmluZyIvPjx4czplbGVt"
		cRet += "ZW50IG5hbWU9InRyYW5zcG9ydFpvbmVJZCIgdHlwZT0ieHM6c3RyaW5nIi8+PHhz"
		cRet += "OmVsZW1lbnQgbWluT2NjdXJzPSIwIiBuYW1lPSJ0cmFuc3BvcnRab25lRGVzY3Jp"
		cRet += "cHRpb24iIHR5cGU9InhzOnN0cmluZyIvPjx4czplbGVtZW50IG5hbWU9InNlcXVl"
		cRet += "bmNlT25Mb2FkIiB0eXBlPSJ4czpsb25nIi8+PHhzOmVsZW1lbnQgbmFtZT0ic3Vi"
		cRet += "U3RvcHMiPjx4czpjb21wbGV4VHlwZT48eHM6c2VxdWVuY2U+PHhzOmVsZW1lbnQg"
		cRet += "bWF4T2NjdXJzPSJ1bmJvdW5kZWQiIG5hbWU9InN1YlN0b3AiIHR5cGU9InRuczpz"
		cRet += "dWJTdG9wIi8+PC94czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBlPjwveHM6ZWxl"
		cRet += "bWVudD48L3hzOnNlcXVlbmNlPjwveHM6Y29tcGxleFR5cGU+PHhzOmNvbXBsZXhU"
		cRet += "eXBlIG5hbWU9InN1YlN0b3AiPjx4czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBuYW1l"
		cRet += "PSJpZGVudGlmaWVyIiB0eXBlPSJ4czpsb25nIi8+PHhzOmVsZW1lbnQgbmFtZT0i"
		cRet += "YXJyaXZhbFRpbWUiIHR5cGU9InhzOmRhdGVUaW1lIi8+PHhzOmVsZW1lbnQgbWlu"
		cRet += "T2NjdXJzPSIwIiBuYW1lPSJzdGFydFNlcnZpY2VUaW1lIiB0eXBlPSJ4czpkYXRl"
		cRet += "VGltZSIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0iZW5kU2Vydmlj"
		cRet += "ZVRpbWUiIHR5cGU9InhzOmRhdGVUaW1lIi8+PHhzOmVsZW1lbnQgbmFtZT0iZGVw"
		cRet += "YXJ0dXJlVGltZSIgdHlwZT0ieHM6ZGF0ZVRpbWUiLz48eHM6ZWxlbWVudCBtaW5P"
		cRet += "Y2N1cnM9IjAiIG5hbWU9ImRvY2tJZCIgdHlwZT0ieHM6c3RyaW5nIi8+PHhzOmVs"
		cRet += "ZW1lbnQgbWluT2NjdXJzPSIwIiBuYW1lPSJkb2NrRGVzY3JpcHRpb24iIHR5cGU9"
		cRet += "InhzOnN0cmluZyIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0ibG9h"
		cRet += "ZGVkU2hpcG1lbnRVbml0cyI+PHhzOmNvbXBsZXhUeXBlPjx4czpzZXF1ZW5jZT48"
		cRet += "eHM6ZWxlbWVudCBtYXhPY2N1cnM9InVuYm91bmRlZCIgbmFtZT0ic2hpcG1lbnRV"
		cRet += "bml0IiB0eXBlPSJ0bnM6c2hpcG1lbnRVbml0Ii8+PC94czpzZXF1ZW5jZT48L3hz"
		cRet += "OmNvbXBsZXhUeXBlPjwveHM6ZWxlbWVudD48eHM6ZWxlbWVudCBtaW5PY2N1cnM9"
		cRet += "IjAiIG5hbWU9InVubG9hZGVkU2hpcG1lbnRVbml0cyI+PHhzOmNvbXBsZXhUeXBl"
		cRet += "Pjx4czpzZXF1ZW5jZT48eHM6ZWxlbWVudCBtYXhPY2N1cnM9InVuYm91bmRlZCIg"
		cRet += "bmFtZT0ic2hpcG1lbnRVbml0IiB0eXBlPSJ0bnM6c2hpcG1lbnRVbml0Ii8+PC94"
		cRet += "czpzZXF1ZW5jZT48L3hzOmNvbXBsZXhUeXBlPjwveHM6ZWxlbWVudD48L3hzOnNl"
		cRet += "cXVlbmNlPjwveHM6Y29tcGxleFR5cGU+PHhzOmNvbXBsZXhUeXBlIG5hbWU9InNo"
		cRet += "aXBtZW50VW5pdCI+PHhzOnNlcXVlbmNlPjx4czplbGVtZW50IG5hbWU9ImlkZW50"
		cRet += "aWZpZXIiIHR5cGU9InhzOmxvbmciLz48eHM6ZWxlbWVudCBuYW1lPSJzaGlwbWVu"
		cRet += "dFVuaXRDYXRlZ29yeUlkIiB0eXBlPSJ4czpsb25nIi8+PHhzOmVsZW1lbnQgbWlu"
		cRet += "T2NjdXJzPSIwIiBuYW1lPSJzaGlwbWVudFVuaXREZXNjcmlwdGlvbiIgdHlwZT0i"
		cRet += "eHM6c3RyaW5nIi8+PHhzOmVsZW1lbnQgbmFtZT0ic2hpcG1lbnRVbml0UXR5IiB0"
		cRet += "eXBlPSJ4czpmbG9hdCIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0i"
		cRet += "d2VpZ2h0IiB0eXBlPSJ4czpmbG9hdCIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0i"
		cRet += "MCIgbmFtZT0idm9sdW1lIiB0eXBlPSJ4czpmbG9hdCIvPjx4czplbGVtZW50IG1p"
		cRet += "bk9jY3Vycz0iMCIgbmFtZT0ibGVuZ3RoIiB0eXBlPSJ4czpmbG9hdCIvPjx4czpl"
		cRet += "bGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0id2lkdGgiIHR5cGU9InhzOmZsb2F0"
		cRet += "Ii8+PHhzOmVsZW1lbnQgbWluT2NjdXJzPSIwIiBuYW1lPSJoZWlnaHQiIHR5cGU9"
		cRet += "InhzOmZsb2F0Ii8+PHhzOmVsZW1lbnQgbWluT2NjdXJzPSIwIiBuYW1lPSJwYWxs"
		cRet += "ZXRIZWlnaHRUb3RhbCIgdHlwZT0ieHM6ZmxvYXQiLz48eHM6ZWxlbWVudCBuYW1l"
		cRet += "PSJkZWxpdmVyeVVuaXRMaXN0Ij48eHM6Y29tcGxleFR5cGU+PHhzOnNlcXVlbmNl"
		cRet += "Pjx4czplbGVtZW50IG1heE9jY3Vycz0idW5ib3VuZGVkIiBuYW1lPSJkZWxpdmVy"
		cRet += "eVVuaXQiIHR5cGU9InRuczpkZWxpdmVyeVVuaXQiLz48L3hzOnNlcXVlbmNlPjwv"
		cRet += "eHM6Y29tcGxleFR5cGU+PC94czplbGVtZW50PjwveHM6c2VxdWVuY2U+PC94czpj"
		cRet += "b21wbGV4VHlwZT48eHM6Y29tcGxleFR5cGUgbmFtZT0iZGVsaXZlcnlVbml0Ij48"
		cRet += "eHM6c2VxdWVuY2U+PHhzOmVsZW1lbnQgbmFtZT0iaWRlbnRpZmllciIgdHlwZT0i"
		cRet += "eHM6c3RyaW5nIi8+PHhzOmVsZW1lbnQgbmFtZT0ib3JkZXJTb3VyY2VJZCIgdHlw"
		cRet += "ZT0ieHM6c3RyaW5nIi8+PHhzOmVsZW1lbnQgbmFtZT0ib3JkZXJUeXBlU291cmNl"
		cRet += "SWQiIHR5cGU9InhzOnN0cmluZyIvPjx4czplbGVtZW50IG5hbWU9Im9yZGVySXRl"
		cRet += "bVNvdXJjZUlkIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6ZWxlbWVudCBuYW1lPSJw"
		cRet += "cm9kdWN0U291cmNlSWQiIHR5cGU9InhzOnN0cmluZyIvPjx4czplbGVtZW50IG1p"
		cRet += "bk9jY3Vycz0iMCIgbmFtZT0ic2VxdWVuY2VDb21wb3NpdGlvbiIgdHlwZT0ieHM6"
		cRet += "bG9uZyIvPjx4czplbGVtZW50IG5hbWU9InF1YW50aXR5IiB0eXBlPSJ4czpmbG9h"
		cRet += "dCIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0icHJpY2UiIHR5cGU9"
		cRet += "InhzOmZsb2F0Ii8+PHhzOmVsZW1lbnQgbmFtZT0iZGVsaXZlcnlEYXRlIiB0eXBl"
		cRet += "PSJ4czpkYXRlVGltZSIvPjx4czplbGVtZW50IG5hbWU9ImludGVncmF0aW9uU291"
		cRet += "cmNlIiB0eXBlPSJ4czpzdHJpbmciLz48eHM6ZWxlbWVudCBtaW5PY2N1cnM9IjAi"
		cRet += "IG5hbWU9ImNsYXNzaWZpY2F0aW9ucyIgdHlwZT0idG5zOmNsYXNzaWZpY2F0aW9u"
		cRet += "cyIvPjx4czplbGVtZW50IG1pbk9jY3Vycz0iMCIgbmFtZT0iYXR0cmlidXRlcyIg"
		cRet += "dHlwZT0idG5zOmF0dHJpYnV0ZXMiLz48L3hzOnNlcXVlbmNlPjwveHM6Y29tcGxl"
		cRet += "eFR5cGU+PC94czpzY2hlbWE+PC90eXBlcz48bWVzc2FnZSBuYW1lPSJwdWJsaXNo"
		cRet += "UmVsZWFzZWRUcmlwUmVxdWVzdF9wdWJsaXNoUmVsZWFzZWRUcmlwUmVxdWVzdFJl"
		cRet += "c3BvbnNlIj48cGFydCBuYW1lPSJwdWJsaXNoUmVsZWFzZWRUcmlwUmVzcG9uc2Ui"
		cRet += "IGVsZW1lbnQ9InRuczpwdWJsaXNoUmVsZWFzZWRUcmlwUmVzcG9uc2UiPjwvcGFy"
		cRet += "dD48L21lc3NhZ2U+PG1lc3NhZ2UgbmFtZT0icHVibGlzaFJlbGVhc2VkVHJpcFJl"
		cRet += "cXVlc3RfcHVibGlzaFJlbGVhc2VkVHJpcFJlcXVlc3QiPjxwYXJ0IG5hbWU9InB1"
		cRet += "Ymxpc2hSZWxlYXNlZFRyaXAiIGVsZW1lbnQ9InRuczpwdWJsaXNoUmVsZWFzZWRU"
		cRet += "cmlwIj48L3BhcnQ+PC9tZXNzYWdlPjxwb3J0VHlwZSBuYW1lPSJwdWJsaXNoUmVs"
		cRet += "ZWFzZWRUcmlwUmVxdWVzdCI+PG9wZXJhdGlvbiBuYW1lPSJwdWJsaXNoUmVsZWFz"
		cRet += "ZWRUcmlwUmVxdWVzdCIgcGFyYW1ldGVyT3JkZXI9InB1Ymxpc2hSZWxlYXNlZFRy"
		cRet += "aXAiPjxpbnB1dCBtZXNzYWdlPSJ0bnM6cHVibGlzaFJlbGVhc2VkVHJpcFJlcXVl"
		cRet += "c3RfcHVibGlzaFJlbGVhc2VkVHJpcFJlcXVlc3QiPjwvaW5wdXQ+PG91dHB1dCBt"
		cRet += "ZXNzYWdlPSJ0bnM6cHVibGlzaFJlbGVhc2VkVHJpcFJlcXVlc3RfcHVibGlzaFJl"
		cRet += "bGVhc2VkVHJpcFJlcXVlc3RSZXNwb25zZSI+PC9vdXRwdXQ+PC9vcGVyYXRpb24+"
		cRet += "PC9wb3J0VHlwZT48YmluZGluZyBuYW1lPSJwdWJsaXNoUmVsZWFzZWRUcmlwUmVx"
		cRet += "dWVzdEJpbmRpbmciIHR5cGU9InRuczpwdWJsaXNoUmVsZWFzZWRUcmlwUmVxdWVz"
		cRet += "dCI+PHNvYXA6YmluZGluZyBzdHlsZT0iZG9jdW1lbnQiIHRyYW5zcG9ydD0iaHR0"
		cRet += "cDovL3NjaGVtYXMueG1sc29hcC5vcmcvc29hcC9odHRwIi8+PG9wZXJhdGlvbiBu"
		cRet += "YW1lPSJwdWJsaXNoUmVsZWFzZWRUcmlwUmVxdWVzdCI+PHNvYXA6b3BlcmF0aW9u"
		cRet += "IHNvYXBBY3Rpb249Imh0dHA6Ly9zYXAuY29tL3hpL1dlYlNlcnZpY2Uvc29hcDEu"
		cRet += "MSIvPjxpbnB1dD48c29hcDpib2R5IHVzZT0ibGl0ZXJhbCIvPjwvaW5wdXQ+PG91"
		cRet += "dHB1dD48c29hcDpib2R5IHVzZT0ibGl0ZXJhbCIvPjwvb3V0cHV0Pjwvb3BlcmF0"
		cRet += "aW9uPjwvYmluZGluZz48c2VydmljZSBuYW1lPSJwdWJsaXNoUmVsZWFzZWRUcmlw"
		cRet += "UmVxdWVzdFNlcnZpY2UiPjxwb3J0IG5hbWU9InB1Ymxpc2hSZWxlYXNlZFRyaXBS"
		cRet += "ZXF1ZXN0UG9ydCIgYmluZGluZz0idG5zOnB1Ymxpc2hSZWxlYXNlZFRyaXBSZXF1"
		cRet += "ZXN0QmluZGluZyI+PHNvYXA6YWRkcmVzcyBsb2NhdGlvbj0iW0xPQ0FUSU9OXSIv"
		cRet += "PjwvcG9ydD48L3NlcnZpY2U+PC9kZWZpbml0aW9ucz4="
		cRet := Decode64(cRet)
	EndIf
	//Alteração da informação location para o endereço informado na requisição
	If !Empty(cRet)
		cRet := LocWsdl(cRet)
	EndIf
	
Return cRet
/*/{Protheus.doc} TMSXStart
	
@author siegklenes.beulke
@since 01/09/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXStart()
	Local lRet := TMSWSInit(,"TMSWS")
Return lRet

Function TMSXConnect()
 	Local cHtml := ""
 	Local cContent := HttpOtherContent()
 	Local cError
	Local cWarning
	Local oXmlSoap
	Local nX
	Local cScan
	Local cFault
	Local aNs := {}
	Local aTmp
	Local nY
	Local cStr
	Local bError := Errorblock({|e|})
	Private XMLREC
	If HTTPHEADIN->MAIN == "TMSXCONNECT"
		//TODO Listar os webservices de recepção disponíveis
		Return ""
	EndIf
	
 	httpHeadOut->CONTENT_TYPE := "application/xml"
 	If 	"WSDL" $ UPPER(HTTPHEADIN->AHEADERS[1]) .And. Empty(cContent)
 		//Requisição de WSDL
 		cScan := "WSDL" + HTTPHEADIN->MAIN
 		nX := aScan(__aWsWsdl, {|x| x == cScan})
 		
 		If nX == 0
 			If FindFunction(cScan)
 				aAdd(__aWsWsdl,cScan)
 				nX := Len(__aWsWsdl)
 			Else
 				SetFaultTMS('Falha ambiente',"Metodo " + cScan + " não encontrado")
 			EndIf
 		EndIf
 		
 		If nX != 0
 			cHtml := &cScan.()
 		EndIf
 	
	Else
		cScan := HTTPHEADIN->MAIN
 		nX := aScan(__aWsMethod, {|x| x == cScan})
 		
 		If nX == 0
 			If FindFunction(cScan)
 				aAdd(__aWsMethod,cScan)
 				nX := Len(__aWsMethod)
 			Else
 				SetFaultTMS('Falha ambiente',"Metodo " + cScan + " não encontrado")
 			EndIf
 		EndIf
 		
 		If nX != 0
				
			cError := ""
			cWarning := ""
			oXmlSoap := XmlParser(cContent, "NS1", @cError,  @cWarning )
			
			If !Empty(cWarning)
				TmsLogMsg("WARN",'[Thread ' + cValToChar(ThreadId()) + '] Aviso ' + cWarning)
			EndIf
			
			If Empty(cError)
				XMLREC := oXmlSoap
 				cHtml := &cScan.(TMSXGetItens("Envelope:Body","O"),@cContent)
 			Else
 				Begin Sequence
				OMSXGRVLOG("TMSXWS",@cContent,"DJZ")
				End Sequence
				ErrorBlock(oError)
				SetFaultTMS('Erro ao interpretar o xml recebido',cError)
			EndIf
		EndIf
		
	EndIf

	cFault := GetFaultTMS()
	If !Empty(cFault)
		cHtml := cFault
		TmsLogMsg("WARN",'[Thread ' + cValToChar(ThreadId()) + '] ' + cHtml)
	EndIf
	
Return cHtml

Function SetFaultTMS(cCod,cMsg,cTipo)
	Default cTipo := "Server"
	If LOWER(cTipo) != "client" .And. LOWER(cTipo) != "server"
		TmsLogMsg("WARN",'[Thread ' + cValToChar(ThreadId()) + '] SetFaultTMS:Tipo de mensagem pode nao ser suportado ' + cTipo)
	Else
		If LOWER(cTipo) == "client"
			cTipo := "Client"
		Else
			cTipo := "Server"
		EndIf
	EndIf
	__TmsSoapFault := {EncodeUtf8(cCod),EncodeUtf8(cMsg),cTipo}
Return

Function GetFaultTMS()
	Local cRet := ""
	If !Empty(__TmsSoapFault[1]) .And. !Empty(__TmsSoapFault[2]) .And. !Empty(__TmsSoapFault[3])
		cRet += __XmlDef
		cRet += __cStrEnv
		cRet += "<soapenv:Fault>"
		cRet += "<faultcode>" + __TmsSoapFault[1] + ":" + __TmsSoapFault[3] + "</faultcode>"
		cRet += "<faultstring>" + __TmsSoapFault[2] + "</faultstring>"
		cRet += "</soapenv:Fault>"
		cRet += __cEndEnv
	EndIf
Return cRet

Static Function GetWsdl(cNome)
	Local cRet := ""
	If !File("\system\TMSXWSDL\TMSXWSDL" + cNome + ".wsdl")
		TMSXFWSDL()
		If !File("\system\TMSXWSDL\TMSXWSDL" + cNome + ".wsdl")
			//SetFaultTMS('Falha geração WSDL', 'Falha ao ler o arquivo \system\TMSXWSDL\TMSXWSDL' + cNome + '.wsdl. Verifique permissão de criação de pastas e se o arquivo está no repositório')
		Else
			cRet := MemoRead("\system\TMSXWSDL\TMSXWSDL" + cNome + ".wsdl")
			If Ferror() != 0
				//SetFaultTMS('Falha leitura WSDL', 'Falha ao ler o arquivo \system\TMSXWSDL\TMSXWSDL' + cNome + '.wsdl')
				cRet := ""
			EndIf
		EndIf
	Else
		cRet := MemoRead("\system\TMSXWSDL\TMSXWSDL" + cNome + ".wsdl")
		If Ferror() != 0
			//SetFaultTMS('Falha leitura WSDL', 'Falha ao ler o arquivo \system\TMSXWSDL\TMSXWSDL' + cNome + '.wsdl')
			cRet := ""
		EndIf
	EndIf
Return cRet

Static Function LocWsdl(cRet)
	
	Local cEnd := ""
	Local cStr := ""
	Local nRat
	
	cStr := StrToKarr(HTTPHEADIN->AHEADERS[1]," ")[2]
	nRat :=  Rat("?",cStr)
	If nRat > 0
		cStr := SubStr(cStr,1,nRat-1)
	EndIf
	cEnd := "http://" + httpHeadIn->HOST + cStr	
	cRet := StrTran(cRet,"[LOCATION]",cEnd)
	
Return cRet