#include "apwebsrv.ch"
#include "topconn.ch"
#INCLUDE "SPEDNFE.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"
#DEFINE TAMMAXXML 400000 //- Tamanho maximo do XML em  bytes
#DEFINE VBOX       080
#DEFINE HMARGEM    030

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFATE3   ºAutor  ³Helio Ferreira     º Data ³  14/05/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa unificado de envios de informacoes para o sistema º±±
±±º          ³ O2P                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ENVIAO2P()

StartJob("U_O2PStartJob",GetEnvServer(),.F.)

//RpcClearEnv()
//U_O2PStartJob()

Return

User Function O2PStartJob()

Local aFil    := {"01","02","04","05","06"}
Local nFil    := 0

For nFil := 1 to len( aFil )
	
	RPCSETType(3) //Nao utiliza licenca
	RpcSetEnv( "01" , aFil[nFil] )
	
	SM0->( dbSetOrder(1) )
	SM0->( dbSeek( "01" + aFil[nFil] ) )
	
	//#MM20171218.bn - Tratativa para ativar a integracao com o O2P
	If !GetMv("CE_O2PERP",,.T.)
		Return
	EndIf
	
	fEnviaFilial()
	
	RpcClearEnv()
	
Next nFil

MsgYesNo("Processamento concluído")

Return

Static Function fEnviaFilial()

fClientes()   // Ok

fTransportadoras()  // ok

fProdutos()   // Ok

fOPfilha()    // Ok

// fEstoque()  Sem resiliencia

//fNFSF2()

Return


Static Function fClientes()

Local oWsdl        := WSIntegrationEngine():New()
Local o2pUsuario   := Alltrim( Upper(GetMv("CE_URSCRWO")) )
Local o2pSenha     := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
Local o2pOpc       := "Customer"
Local o2pEventData := " "
Local cQuery       := ""
Local aHeadOut     := {}

AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

// Conecta no WS
HTTPSetPass( o2pUsuario, o2pSenha )
WSDLDbgLevel( 3 )

oWsdl:csUserId := o2pUsuario
oWsdl:csEventId := o2pOpc

If SELECT("WSSA1") > 0
	WSSA1->( dbCloseArea() )
Endif

cQuery := " SELECT A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_END, A1_CEP, A1_MUN, A1_EST, A1_PAIS, YA_SIGLA, A1_DDD, A1_TEL, A1_CGC, A1_RISCO, A1_MSBLQL, A1_GRPCLI, ACY_A_NOME, A1_TPFRET "
cQuery += " FROM " + RetSqlName("SA1") + " A1 "
cQuery += " INNER JOIN "+ RetSqlName("SYA") +" YA ON YA_FILIAL=A1_FILIAL AND YA_CODGI=A1_PAIS AND YA.D_E_L_E_T_ = ' ' "
cQuery += " LEFT OUTER JOIN "+ RetSqlName("ACY") +" CY ON ACY_FILIAL=A1_FILIAL AND ACY_GRPVEN=A1_GRPCLI AND CY.D_E_L_E_T_ = ' ' "
cQuery += " WHERE A1.D_E_L_E_T_ = ' ' "
cQuery += " AND A1_MSEXP = '"+Space(8)+"'  "
cQuery += " AND A1_FILIAL = '"+xFilial("SA1")+"' "
cQuery += " ORDER BY A1_COD, A1_LOJA "

// ---------------------------------------------------
// | Eduardo Souza - 14/12/2017                      |
// | Grava o conteúdo da Query                       |
// ---------------------------------------------------
Memowrite("\system\alufatc6.sql" , cQuery )

TcQuery cQuery New Alias "WSSA1"

//Conout(cQuery)
While !WSSA1->(EOF())
	
	/*/o2pEventData := '{' + ;
	'"code":"' + WSSA1->A1_COD  + '",' + ;  // <string10>
	'"description":"' + Substr(Alltrim(WSSA1->A1_NOME),1,35) + '",' + ;  // <string35>
	'"commercialDescription":"' + Substr(Alltrim(WSSA1->A1_NREDUZ),1,35) + '",' + ;  // <string35>
	'"address":"' + Substr(Alltrim(WSSA1->A1_END),1,35)  + '",' + ;  // <string35>
	'"zipCode":"' + Alltrim(WSSA1->A1_CEP)  + '",' + ;  // <string10>
	'"city":"' + Alltrim(WSSA1->A1_MUN)  + '",' + ;  // <string35>
	'"state":"' + Alltrim(WSSA1->A1_EST)  + '",' + ;  // <string3>
	'"country":"' + Alltrim(WSSA1->YA_SIGLA) + '",' + ;  // <string3>
	'"phone":"' + "(" + Alltrim(WSSA1->A1_DDD) + ")" + Alltrim(WSSA1->A1_TEL) + '",' + ;  // <string16>
	'"fiscalId":"' + Alltrim(WSSA1->A1_CGC)  + '",' + ;  // <string20>
	'"riskrating":"'+ Alltrim(WSSA1->A1_RISCO) +'",' + ; // <string01>
	'"IsBlocked":"'+ iif(WSSA1->A1_MSBLQL="1","true","false") +'",' + ;  // <boolean>
	'"CustomerGroup": "'+ Alltrim(WSSA1->ACY_A_NOME) +'", ' + ;
	'"allowTriangulation":"true",' + ;                   // <boolean>
	'"customerTriangulation":[' + ;
	']' + ;
	'}'
	
	/*/
	// ---------------------------------------------------------------------------------------
	// | Eduardo Souza - 14/12/2017                                                          |
	// | Nova estrutura	webservice do cadastro de cliente - solicitação do Guilherme Maculan |
	// ---------------------------------------------------------------------------------------
	o2pEventData := '{' + ;
	'"code":"' + WSSA1->A1_COD + WSSA1->A1_LOJA  + '",' + ;  // <string10>
	'"description":"' + Substr(Alltrim(WSSA1->A1_NOME),1,35) + '",' + ;  // <string35>
	'"commercialDescription":"' + Substr(Alltrim(WSSA1->A1_NREDUZ),1,35) + '",' + ;  // <string35>
	'"address":"' + Substr(Alltrim(StrTran(WSSA1->A1_END,'"','')),1,35)  + '",' + ;  // <string35>
	'"zipCode":"' + Alltrim(WSSA1->A1_CEP)  + '",' + ;  // <string10>
	'"city":"' + Alltrim(WSSA1->A1_MUN)  + '",' + ;  // <string35>
	'"state":"' + Alltrim(WSSA1->A1_EST)  + '",' + ;  // <string3>
	'"country":"' + Alltrim(WSSA1->YA_SIGLA) + '",' + ;  // <string3>
	'"ShipmentType":"' + IIF(WSSA1->A1_TPFRET=="C","CIF","FOB") + '",' + ;  // <string3>
	'"phone":"' + "(" + Alltrim(WSSA1->A1_DDD) + ")" + Alltrim(WSSA1->A1_TEL) + '",' + ;  // <string16>
	'"fiscalId":"' + Alltrim(WSSA1->A1_CGC)  + '",' + ;  // <string20>
	'"riskrating":"'+ Alltrim(WSSA1->A1_RISCO) +'",' + ; // <string01>
	'"IsBlocked":"'+ iif(WSSA1->A1_MSBLQL="1","true","false") +'",' + ;  // <boolean>
	'"CustomerGroup": "'+ Alltrim(WSSA1->ACY_A_NOME) +'", ' + ;
	'"allowTriangulation":"true",' + ;                   // <boolean>
	'"customerTriangulation":[' + ;
	']' + ;
	'}'
	
	o2pEventData := "<![CDATA[ [ "+ o2pEventData +" ] ]]>"
	
	SA1->( DbSetOrder(1) )
	if SA1->( DbSeek( xFilial("SA1") + WSSA1->A1_COD + WSSA1->A1_LOJA ) )
		If RecLock("SA1")
			SA1->A1_XO2PINT := '0'
			SA1->( MsUnlock() )
		EndIf
	EndIf
	
	oWsdl:csEventData := o2pEventData
	Memowrite("\O2P\"+ WSSA1->A1_COD + "-" + WSSA1->A1_LOJA +"_CLIENTE.json" , o2pEventData )
	oWsdl:TriggerEvent()
	
	If !oWsdl:lTriggerEventResult
		If oWsdl:csResultData <> nil
			conout( "Erro no processamento: " + oWsdl:csResultData )
			conout( "Erro no processamento: " + oWsdl:csResultCode )
			conout( "Erro no processamento: " + oWsdl:csResultMessage )
		EndIf
		//conout( "Erro no processamento: " + WSSA1->A1_COD + " - 01, " + WSSA1->A1_NOME )
	Else
		If !Empty(oWsdl:csResultData)
			SA1->( DbSetOrder(1) )
			If SA1->( DbSeek( xFilial("SA1") + WSSA1->A1_COD + WSSA1->A1_LOJA ) )
				If RecLock("SA1")
					SA1->A1_XO2PINT := '1'
					SA1->A1_MSEXP   := oWsdl:csResultData
					SA1->( MsUnlock() )
				EndIf
			endif
		EndIf
		conout( "Registro Integrado ao WS O2P, Cliente: " + WSSA1->A1_COD + " - 01, " + WSSA1->A1_NOME )
	EndIf
	WSSA1->(dbSkip())
EndDo

// Return fClientes()
Return

Static Function fTransportadoras()

Local oWsdl         := WSIntegrationEngine():New()
Local o2pUsuario    := Alltrim( Upper(GetMv("CE_URSCRWO")) )
Local o2pSenha      := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
Local o2pOpc        := "Vendor"
Local o2pEventData  := ""
Local cQuery        := ""

// Variaveis para autenticacao no HTTP
Local aHeadOut := {}

AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

// Conecta no WS
HTTPSetPass(o2pUsuario, o2pSenha )
WSDLDbgLevel( 3 )

oWsdl:csUserId := o2pUsuario
oWsdl:csEventId := o2pOpc

If Select("TRB") > 0
	TRB->(dbCloseArea())
EndIf

cQuery := " SELECT A4_FILIAL, A4_COD, A4_NOME, A4_END, A4_CEP, A4_MUN, A4_EST, SUBSTR(A4_CODPAIS,2,3) A4_CODPAIS, YA_SIGLA, A4_DDD, A4_TEL, A4_CGC, A4_MSBLQL "
cQuery += " FROM "+ RetSqlName("SA4") +" A4 "
cQuery += " LEFT OUTER JOIN "+ RetSqlName("SYA") +" YA ON YA_FILIAL=' ' AND YA_CODGI=SUBSTR(A4_CODPAIS,2,3) AND YA.D_E_L_E_T_ = ' ' "
cQuery += " WHERE A4.D_E_L_E_T_= ' ' "
cQuery += " AND A4_MSEXP = '"+Space(8)+"' "
cQuery += " AND A4_FILIAL = '"+xFilial("SA4")+"' "
cQuery += " ORDER BY A4_FILIAL, A4_COD "

cQuery := ChangeQuery(cQuery)
TcQuery cQuery New Alias "TRB"

While !TRB->(EOF())
	
	o2pEventData := '{' + ;
	'"code": "'+ Alltrim( TRB->A4_COD ) +'",' + ;
	'"description": "'+ Alltrim( TRB->A4_NOME ) +'",' + ;
	'"address": "'+ Alltrim( TRB->A4_END ) +'",' + ;
	'"zipCode": "'+ Alltrim( TRB->A4_CEP ) +'",' + ;
	'"city": "'+ Alltrim( TRB->A4_MUN ) +'",' + ;
	'"state": "'+ Alltrim( TRB->A4_EST ) +'",' + ;
	'"country": "'+ Alltrim( TRB->YA_SIGLA ) +'",' + ;
	'"phone": "'+ "(" + Alltrim( TRB->A4_DDD ) + ")" + Alltrim(TRB->A4_TEL) +'",' + ;
	'"fiscalId": "'+ Alltrim( TRB->A4_CGC ) +'",' + ;
	'"IsBlocked":"'+ iif(TRB->A4_MSBLQL="1","true","false") +'"' + ;  // <boolean>
	'}'
	
	// Cria e alimenta uma nova instancia do cliente
	o2pEventData := "<![CDATA[ [ "+ o2pEventData +" ] ]]>"
	oWsdl:csEventData := o2pEventData
	
	Memowrite("\O2P\"+ ALLTRIM(TRB->A4_COD) +"_TRANSPORTADORA.json",o2pEventData)
	
	SA4->( DbSetOrder(1) )
	If SA4->( DbSeek( xFilial("SA4") + TRB->A4_COD ) )
		If RecLock("SA4")
			SA4->A4_XO2PINT := '0'
			SA4->( MsUnlock() )
		EndIf
	endif
	
	// Executa a operação TriggerEvent.
	oWsdl:TriggerEvent()
	
	if !oWsdl:lTriggerEventResult
		If oWsdl:csResultData <> nil
			conout( "Erro no processamento: " + oWsdl:csResultData )
			conout( "Erro no processamento: " + oWsdl:csResultCode )
			conout( "Erro no processamento: " + oWsdl:csResultMessage )
		EndIf
		conout( "Erro no processamento: " + TRB->A4_COD + " | " + Alltrim(TRB->A4_NOME) )
	ELSE
		If !Empty(oWsdl:csResultData)
			SA4->( DbSetOrder(1) )
			If SA4->( DbSeek( xFilial("SA4") + TRB->A4_COD ) )
				If RecLock("SA4")
					SA4->A4_XO2PINT := '1'
					SA4->A4_MSEXP   := oWsdl:csResultData
					SA4->( MsUnlock() )
				EndIf
			EndIf
		EndIf
		conout( "Registro Integrado ao WS O2P, Transportadora: "+ TRB->A4_COD + " | " + Alltrim(TRB->A4_NOME) )
	endif
	TRB->(dbSkip())
EndDo

// Return fTransportadoras()
Return

Static Function fProdutos()

Local oWsdl         := WSIntegrationEngine():New()
Local o2pUsuario    := Alltrim( Upper(GetMv("CE_URSCRWO")) )
Local o2pSenha      := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
Local o2pOpc        := "Material"
Local o2pEventData  := " "
Local cQuery        := ""
Local cQuery2       := ""
Local cQuery3       := ""
Local cQuery4       := ""
Local o2pDataA7     := ""
Local o2pDataA1     := ""
Local o2pData2A7    := ""
Local dDataUserLGI
Local aHeadOut      := {}
Local cDescType     := ""
Local cVerDesc      := ""
Local cPosVl
Local cDtprod
Local cDesSB1       := ""

AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

// Conecta no WS
HTTPSetPass( o2pUsuario, o2pSenha)
WSDLDbgLevel( 3 )

oWsdl:csUserId := o2pUsuario
oWsdl:csEventId := o2pOpc

If Select("WSSB1") <> 0
	WSSB1->( dbCloseArea() )
Endif

cQuery := " SELECT B1_FILIAL, B1_COD, B1_DESC, B1_MSBLQL, PBU_A_DESP, B1_TIPO, B1_UM, ZZL_DESC, B1_A_BLQOP, B1_USERLGI, BM_A_TIPO, BM_A_VEXTE, B1_A_OKCOM, B1_A_FIS, B1_A_OKLOG, B1_A_OKCON, B1_A_NRART "
cQuery += " FROM "+ RetSqlName("SB1") +" B1 "
cQuery += " LEFT JOIN "+ RetSqlName("SBM") +" SBM ON BM_FILIAL=B1_FILIAL AND BM_GRUPO=B1_GRUPO AND SBM.D_E_L_E_T_ = ' ' "
cQuery += " LEFT JOIN "+ RetSqlName("PBU") +" PBU ON PBU_FILIAL=BM_FILIAL AND PBU_A_COD=BM_A_SUBG AND PBU.D_E_L_E_T_ = ' ' "
cQuery += " LEFT JOIN "+ RetSqlName("ZZL") +" ZZL ON ZZL_CODIGO=B1_A_VOLUM AND ZZL.D_E_L_E_T_ = ' ' "
cQuery += " WHERE B1_TIPO = 'PA' "
cQuery += " AND B1_MSEXP = '"+Space(8)+"' "
cQuery += " AND B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += " AND B1.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY B1_COD "

TcQuery cQuery New Alias "WSSB1"

//Memowrite( "\O2P\MATERIAL.SQL" , cQuery )

While !WSSB1->(EOF())
	
	cDescType := ""
	if  "SM" $ upper( Alltrim(WSSB1->ZZL_DESC))
		cDescType := 'Small'
	elseif "SL" $ Upper( Alltrim(WSSB1->ZZL_DESC) )
		cDescType := 'Sleek'
	else
		cDescType := 'Standard'
	endif
	
	cVerDesc := ""
	if WSSB1->BM_A_VEXTE = '1'
		cVerDesc := "Fosco"
	Elseif WSSB1->BM_A_VEXTE = '2'
		cVerDesc := "Brilho"
	Elseif WSSB1->BM_A_VEXTE = '3'
		cVerDesc := "Tactil"
	endif
	
	dDataUserLGI := FWLeUserlg("WSSB1->B1_USERLGI", 2)
	
	If Valtype(dDataUserLGI) == "D"
		cDtprod := dtos(ctod(dDataUserLGI))
	Else
		cDtprod := ""
	EndIf
	
	If !empty(cDtprod)
		cDtprod := substr(cDtprod,1,4)+"-"+substr(cDtprod,5,2)+"-"+substr(cDtprod,7,2)+"T00:00:00"
	else
		cDtprod := "2000-01-01T00:00:00"
	endif
	
	cPosVl := At( 'oz', alltrim(WSSB1->ZZL_DESC) )
	
	cDesSB1 := StrTran( WSSB1->B1_DESC , '"', "" )
	
	o2pEventData := '{' + ;
	'"code": "'+ Alltrim(WSSB1->B1_COD) +'",' + ;  									// <string18>
	'"description": "'+ Substr(ALLTRIM(cDesSB1),1,40) +'",' + ;       				// <string40>
	'"active": "'+ IIF( WSSB1->B1_MSBLQL='1' , 'false' , 'true' ) +'",' + ;			// <boolean> true or false
	'"beer": "'+ IIF( ALLTRIM(WSSB1->PBU_A_DESP) $ "CERVEJA" , 'true' , 'false' ) +'",' + ;	// <boolean> true or false
	'"type": "'+ Alltrim(cDescType) +'",' + ;  										// <string10>
	'"uom": "'+ Alltrim(WSSB1->B1_UM) +'",' + ;  									// <string3>
	'"volume": "'+ iif(empty(Alltrim(WSSB1->ZZL_DESC)),"",Substr(Alltrim(WSSB1->ZZL_DESC),1,cPosVl-1)) +'",' + ;			// <string6>
	'"volumeUom": "OZ",' + ;														// <string6>
	'"width": "00000000",' + ;    													// <string8>
	'"packingtype": "'+ IIF( WSSB1->BM_A_TIPO = 'T' , 'Tampa' , 'Lata' ) +'",' + ;	// <string10>
	'"varnish": "'+ cVerDesc +'",' + ;   											// <string10>
	'"ProductionBlocked": "'+ IIF( WSSB1->B1_A_BLQOP = 'S' , 'true' , 'false' ) +'",' + ;  // <boolean> true or false
	'"stockBlocked": "'+ IIF( WSSB1->B1_MSBLQL = '1' , 'true' , 'false' ) +'",' + ; // <boolean>  true or false
	'"CommercialRelease": "'+ IIF( WSSB1->B1_A_OKCOM = '1' , 'true' , 'false' ) +'",' + ;
	'"FiscalRelease": "'+ IIF( WSSB1->B1_A_FIS = '1' , 'true' , 'false' ) +'",' + ;
	'"LogisticsRelease": "'+ IIF( WSSB1->B1_A_OKLOG = '1' , 'true' , 'false' ) +'",' + ;
	'"ControllerRelease": "'+ IIF( WSSB1->B1_A_OKCON = '1' , 'true' , 'false' ) +'",' + ;
	'"artNumber": "'+ WSSB1->B1_A_NRART+'",' + ;  									// <string>
	'"creationDate": "'+ cDtprod +'",' + ;											// <datetime>
	'"materialCustomerList":['
	
	If SELECT("WSSA7") > 0
		WSSA7->( dbCloseArea() )
	Endif
	
	cQuery2 := " SELECT DISTINCT A7_CLIENTE, A1_MSBLQL "
	cQuery2 += " FROM "+ RetSqlName("SA7") +" A7 "
	cQuery2 += " INNER JOIN "+ RetSqlName("SA1") +" A1 ON A1_COD=A7_CLIENTE AND A1.D_E_L_E_T_ = ' ' "
	cQuery2 += " WHERE A7_PRODUTO = '"+ Alltrim(WSSB1->B1_COD) +"' AND A7.D_E_L_E_T_ = ' ' "
	If Alltrim(funname()) = 'MATA370' //Se for Produto X Cliente
		If !INCLUI .AND. !ALTERA // Verifica se é exclusao
			cQuery2 += " AND A7_CLIENTE NOT IN ( '"+SA7->A7_CLIENTE+"') "
		EndIf
	EndIf
	cQuery2 += " ORDER BY A7_CLIENTE "
	TcQuery cQuery2 New Alias "WSSA7"
	
	While !WSSA7->(EOF())
		o2pDataA7 += '{"customer": "'+ WSSA7->A7_CLIENTE +'","active": "'+ IIF( WSSA7->A1_MSBLQL='2' , 'true' , 'false' ) +'"},'
		WSSA7->(dbSkip())
	EndDo
	o2pDataA7 := substr(alltrim(o2pDataA7),1,len(alltrim(o2pDataA7)) -1)
	
	o2pEventData +=	o2pDataA7
	o2pEventData +=						    '],' + ;
	'"materialPlantList":['
	
	If SELECT("WSB1") > 0
		WSB1->( dbCloseArea() )
	Endif
	
	cQuery3 := " SELECT B1_FILIAL, B1_COD, B1_LOCPAD, B1_A_CURVA "
	cQuery3 += " FROM "+ RetSqlName("SB1") +" "
	cQuery3 += " WHERE B1_COD = '"+ Alltrim(WSSB1->B1_COD) +"' AND D_E_L_E_T_ = ' ' "
	TcQuery cQuery3 New Alias "WSB1"
	
	While !WSB1->(EOF())
		o2pDataA1 += '{"plant": "'+ WSB1->B1_FILIAL +'","warehouseDefaul": "'+ WSB1->B1_LOCPAD +'","AbcCurve": "'+ WSB1->B1_A_CURVA +'"},'
		WSB1->(dbSkip())
	EndDo
	o2pDataA1 := Substr(ALLTRIM(o2pDataA1),1,len(ALLTRIM(o2pDataA1)) -1)
	
	o2pEventData += o2pDataA1
	o2pEventData += 					 '],' + ;
	'"materialCustomerPlantList":['
	
	If SELECT("WSA7") > 0
		WSA7->( dbCloseArea() )
	Endif
	
	cQuery4 := " SELECT DISTINCT A7_CLIENTE, A7_FILIAL "
	cQuery4 += " FROM "+ RetSqlName("SA7") +" A7 "
	cQuery4 += " INNER JOIN "+ RetSqlName("SA1") +" A1 ON A1_COD=A7_CLIENTE AND A1.D_E_L_E_T_ = ' ' "
	cQuery4 += " WHERE A7_PRODUTO = '"+ Alltrim(WSSB1->B1_COD) +"' "
	If Alltrim(funname()) = 'MATA370' //Se for Produto X Cliente
		If !INCLUI .AND. !ALTERA // Verifica se é exclusao
			cQuery4 += " AND A7_CLIENTE NOT IN ( '"+SA7->A7_CLIENTE+"') "
		EndIf
	EndIf
	cQuery4 += " AND A7.D_E_L_E_T_ = ' ' "
	cQuery4 += " ORDER BY A7_CLIENTE, A7_FILIAL "
	TcQuery cQuery4 New Alias "WSA7"
	
	While !WSA7->(EOF())
		o2pData2A7 += '{"customer": "'+ WSA7->A7_CLIENTE +'","plant": "'+ WSA7->A7_FILIAL +'"},'
		WSA7->(dbSkip())
	EndDo
	o2pData2A7 := Substr(ALLTRIM(o2pData2A7),1,len(ALLTRIM(o2pData2A7)) -1)
	
	o2pEventData += o2pData2A7
	o2pEventData +=								']' + ;
	'}'
	
	o2pEventData := "<![CDATA[ [ "+ o2pEventData +" ] ]]>"
	oWsdl:csEventData := o2pEventData
	
	Memowrite("\O2P\"+ Alltrim(WSSB1->B1_COD) +"_MATERIAL.json",o2pEventData)
	
	SB1->( dbSetOrder(1) )
	If SB1->( DbSeek( xFilial() + WSSB1->B1_COD  ) )
		If RecLock("SB1",.F.)
			SB1->B1_XO2PINT := '0'
			SB1->( MsUnlock() )
		EndIf
	EndIf
	
	/* Realiza a integracao no WS do O2P */
	oWsdl:TriggerEvent()
	
	If !oWsdl:lTriggerEventResult
		If oWsdl:csResultData <> nil
			conout( "Erro no processamento: " + oWsdl:csResultData )
			conout( "Erro no processamento: " + oWsdl:csResultCode )
			conout( "Erro no processamento: " + oWsdl:csResultMessage )
		EndIf
		//conout( "Erro no processamento: " + WSSB1->B1_COD + " " + ALLTRIM(SUBSTR(WSSB1->B1_DESC,1,40)) )
	else
		SB1->( dbSetOrder(1) )
		If SB1->( DbSeek( xFilial("SB1") + WSSB1->B1_COD  ) )
			//alterado forma de recebimento do retono para gravaçao de numero unico no protheus
			If !Empty(oWsdl:csResultData)
				RecLock("SB1")
				SB1->B1_XO2PINT := '1'
				SB1->B1_MSEXP   := oWsdl:csResultData
				SB1->( MsUnlock() )
			EndIf
		EndIf
		//conout( "Registro Integrado ao WS O2P, Material: " + WSSB1->B1_COD + " " + ALLTRIM(SUBSTR(WSSB1->B1_DESC,1,40)) )
	endif
	
	WSSB1->(dbSkip())
	o2pDataA7    := ""
	o2pDataA1    := ""
	o2pData2A7   := ""
	o2pEventData := ""
	
Enddo

// Return fProdutos()
Return


Return

Static Function fNFSF2()

Local oWsdl
Local o2pUsuario   := ""
Local o2pSenha     := ""
Local o2pOpc       := "NotaFiscal"
Local o2pEventData := " "
Local cQuery       := ""
Local cRetXML      := ""
Local dDtInO2P     := ""
Local aHeadOut := {}

oWsdl       := WSIntegrationEngine():New()
o2pUsuario  := Alltrim( Upper(GetMv("CE_URSCRWO")) )
o2pSenha    := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
dDtInO2P    := GetMv("CE_DTINO2P")

AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

// Conecta no WS
HTTPSetPass( o2pUsuario, o2pSenha )
WSDLDbgLevel( 3 )

oWsdl:csUserId  := o2pUsuario
oWsdl:csEventId := o2pOpc

cQuery := "SELECT F2_FILIAL, F2_DOC, F2_SERIE FROM " + RetSqlName("SF2")
cQuery += " WHERE F2_FILIAL = '"+xFilial("SF2")+"' AND F2_EMISSAO >= '"+ DtoS(Date()-90) +"' AND F2_MSEXP = '"+Space(8)+"'
cQuery += " AND F2_CHVNFE <> '"+Space(44)+"' AND D_E_L_E_T_ = ' ' "

If Select("WSSF2") <> 0
	WSSF2->( dbCloseArea() )
EndIf

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery  NEW ALIAS "WSSF2"

cQuery := "SELECT ID_ENT FROM SPED001 WHERE CNPJ = '"+SM0->M0_CGC+"' "
If Select("TMPSPED001") <> 0
	TMPSPED001->( dbCloseArea() )
EndIf
TCQUERY cQuery NEW ALIAS "TMPSPED001"
cIdEnt := TMPSPED001->ID_ENT

While !WSSF2->( EOF() )
	SF2->( DbSetOrder(1) )
	If SF2->( DbSeek( WSSF2->F2_FILIAL + WSSF2->F2_DOC + WSSF2->F2_SERIE ) )
		
		//         GerXMLPDV(cIdEnt,cSerie,cNotaIni,cNotaFim,lEnd, dDataDe,dDataAte,cCnpjDIni,cCnpjDFim)
		cRetXML := U_GerXMLPDV(cIdEnt,WSSF2->F2_SERIE,WSSF2->F2_DOC,WSSF2->F2_DOC,.F., stod('20000101'),date()+100,'','zzzzzz') //fNFSD2( WSSF2->F2_FILIAL,WSSF2->F2_DOC,WSSF2->F2_SERIE )
		
		cType := Valtype(cRetXML)
		If MsgYesNo(cRetXML)
			If 0 = 'a'
			EndIf
		EndIf
		
		o2pEventData := "<![CDATA["+ cRetXML +"]]>"
		
		oWsdl:csEventData := o2pEventData
		
		SF2->( DbSetOrder(1) )
		If SF2->( DbSeek( WSSF2->F2_FILIAL + WSSF2->F2_DOC + WSSF2->F2_SERIE ) )
			If RecLock("SF2")
				SF2->F2_XO2PINT := '0'
				SF2->( MsUnlock() )
			EndIf
		endif
		
		// Envia o xml para o WS O2P
		if !empty(o2pEventData)
			
			/* Realiza a integracao no WS do O2P */
			oWsdl:TriggerEvent()
			
			Memowrite("\O2P\XML_NOTA_"+ alltrim(SF2->F2_FILIAL) + "_" + alltrim(SF2->F2_DOC) + "_" + alltrim(SF2->F2_SERIE) +".XML",cRetXML)
			
			If !oWsdl:lTriggerEventResult
				If oWsdl:csResultData <> nil
					conout( "Erro no processamento: " + oWsdl:csResultData )
					conout( "Erro no processamento: " + oWsdl:csResultCode )
					conout( "Erro no processamento: " + oWsdl:csResultMessage )
					conout( "Erro no processamento da NF-e: " + SF2->F2_DOC )
				else
					If !Empty(oWsdl:csResultData)
						SF2->( DbSetOrder(1) )
						If SF2->( DbSeek( WSSF2->F2_FILIAL + WSSF2->F2_DOC + WSSF2->F2_SERIE ) )
							If RecLock("SF2")
								SF2->F2_XO2PINT := '1'
								SF2->F2_MSEXP   := oWsdl:csResultData
								SF2->( MsUnlock() )
							EndIf
						endif
					EndIf
					conout( "Registro Integrado ao WS O2P, Filial: "+ SF2->F2_FILIAL +", NF-e: " + SF2->F2_DOC + ", Serie: " + SF2->F2_SERIE )
				endif
			Endif
		endif
	endif
	WSSF2->( dbSkip() )
End

// Return fNFSF2
Return


Static Function fNFSD2( FilParNF , F2DOC , F2SERIE )
Local _Retorno

cQuery := "SELECT ID_ENT FROM SPED001 WHERE CNPJ = '"+SM0->M0_CGC+"' "

If Select("TMPSPED001") <> 0
	TMPSPED001->( dbCloseArea() )
EndIf

TCQUERY cQuery NEW ALIAS "TMPSPED001"

cIdEnt := TMPSPED001->ID_ENT




cQuery := "SELECT XML_SIG, XML_SIGCAN FROM SPED050 WHERE ID_ENT = '"+cIdEnt+"' AND NFE_ID = '"+F2SERIE+F2DOC+"' "

If Select("TMPSPED050") <> 0
	TMPSPED050->( dbCloseArea() )
EndIf

TCQUERY cQuery NEW ALIAS "TMPSPED050"

_Retorno := TMPSPED050->XML_SIG

Return _Retorno

/*
Local aListBox := {}
Local aMsg     := {}
Local nX       := 0
Local nY       := 0
//Local nSX3SF2  := TamSx3("F2_DOC")[1]
Local nLastXml := 0
Local cURL     := PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local lOk      := .T.
Local oOk      := LoadBitMap(GetResources(), "ENABLE")
Local oNo      := LoadBitMap(GetResources(), "DISABLE")
Local oWS
Local oRetorno
//Local cTextInut:= GetNewPar("MV_TXTINUT","")
Local aXML       := {}
Local aNotas     := {}
Local cModalidade:= ""
Local aParam := {"","",""}
Local cIdEnt := GetIdEnt(.T.)
Local nModelo := 1
Local cXmlNfe := ""
Local cModel		:= "55"
*/

Private oXml
Private lCTe := .F.
Private lMsg := .T.
//Private cerror

Default lCTe   := .F.
Default lMsg   := .T.

aParam[01] := F2SERIE
aParam[02] := F2DOC
aParam[03] := F2DOC

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN	:= "TOTVS"
oWS:cID_ENT		:= cIdEnt
oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
oWS:cModelo		:= cModel
If nModelo == 1
	oWS:cIdInicial    := aParam[01]+aParam[02]
	oWS:cIdFinal      := aParam[01]+aParam[03]
	lOk := oWS:MONITORFAIXA()
	oRetorno := oWS:oWsMonitorFaixaResult
Else
	If VALTYPE(aParam[01]) == "N"
		oWS:nIntervalo := Max((aParam[01]),60)
	Else
		oWS:nIntervalo := Max(Val(aParam[01]),60)
	EndIf
	lOk := oWS:MONITORTEMPO()
	oRetorno := oWS:oWsMonitorTempoResult
EndIf

oXml := oWS:RETORNAFAIXA()

If lOk
	dbSelectArea("SF3")
	dbSetOrder(5)
	For nX := 1 To Len(oRetorno:oWSMONITORNFE)
		aMsg := {}
		oXml := oRetorno:oWSMONITORNFE[nX]
		If Type("oXml:OWSERRO:OWSLOTENFE")<>"U"
			//nLastRet := Len(oXml:OWSERRO:OWSLOTENFE)
			For nY := 1 To Len(	oXml:OWSERRO:OWSLOTENFE)
				If oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
					aadd(aMsg,{oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
					oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
					oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
					oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
					oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
				EndIf
			Next nY
			DbSelectArea("SF3")
			DbSetOrder(5)
			If SF3->(MsSeek( FilParNF + oXml:Cid , .T. ))
				If (SubStr(SF3->F3_CFO,1,1)>="5" .Or. SF3->F3_FORMUL=="S")
					aNotas 	:= {}
					aXml2	:= {}
					aadd(aNotas,{})
					aadd(Atail(aNotas),.F.)
					aadd(Atail(aNotas),IIF(SF3->F3_CFO<"5","E","S"))
					aadd(Atail(aNotas),SF3->F3_ENTRADA)
					aadd(Atail(aNotas),SF3->F3_SERIE)
					aadd(Atail(aNotas),SF3->F3_NFISCAL)
					aadd(Atail(aNotas),SF3->F3_CLIEFOR)
					aadd(Atail(aNotas),SF3->F3_LOJA)
					aXml2 := GetXmlNf(cIdEnt,aNotas,@cModalidade) //GetXMLNFE(cIdEnt,aNotas,@cModalidade)
					
					If ( Len(aXml2) > 0 )
						aAdd(aXml,aXml2[1])
					EndIf
					
					nLastXml := Len(aXml)
				Else
					nLastXml:= Len(aXml)
				EndIf
			EndIf
		EndIf
		aadd(aListBox,{ IIf(Empty(oXml:cPROTOCOLO),oNo,oOk),;
		oXml:cID,;
		IIf(oXml:nAMBIENTE==1,STR0056,STR0057),; //"Produção"###"Homologação"
		IIf(oXml:nMODALIDADE==1 .Or. oXml:nMODALIDADE==4 .Or. oXml:nModalidade==6,STR0058,STR0059),; //"Normal"###"Contingência"
		oXml:cPROTOCOLO,;
		PadR(oXml:cRECOMENDACAO,250),;
		oXml:cTEMPODEESPERA,;
		oXml:nTEMPOMEDIOSEF,;
		aMsg})
		
		aXml 		:= {}
		nLastXml	:= 0
	Next nX
	
	cXmlNfe := Bt3NFeMnt(cIdEnt,aListBox[ 1,2 ])
	
EndIf

Return(cXmlNfe)

/*
// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : Bt3NFeMnt
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Recupera XML da Nota do Parametro para envio ao O2P      |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################
*/

Static Function Bt3NFeMnt(cIdEnt,cIdNFe,nTipo)

Local cURL := PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local CXML := ""

Local oWS

DEFAULT nTipo  := 1

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:oWSNFEID          := NFESBRA_NFES2():New()
oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
oWS:nDIASPARAEXCLUSAO := 0
oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"

If oWS:RETORNANOTAS()
	If Len(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
		If nTipo == 1
			Do Case
				Case oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
					CXML := oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML
				OtherWise
					CXML := '<?xml version="1.0" encoding="UTF-8"?>' + ;
					'<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="3.10">'
					CXML += oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML
					CXML += oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXMLPROT
					CXML += '</nfeProc>'
			EndCase
		EndIf
	EndIf
Else
	CXML := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
EndIf
Return(CXML)

/*
// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : GetIdEnt
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Obtem o codigo da entidade apos enviar o post para o     |
//          |                   | Totvs Service                                            |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################
*/

Static Function GetIdEnt(lConsulta)

Local aArea  := GetArea()
Local cIdEnt := ""
Local oWs
Local cURL   := PadR(GetNewPar("MV_SPEDURL","http://"),250)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWS 						:= WsSPEDAdm():New()
oWS:cUSERTOKEN 				:= "TOTVS"

oWS:oWSEMPRESA:cCNPJ       	:= IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
oWS:oWSEMPRESA:cCPF        	:= IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
oWS:oWSEMPRESA:cIE         	:= SM0->M0_INSC
oWS:oWSEMPRESA:cIM         	:= SM0->M0_INSCM
oWS:oWSEMPRESA:cNOME       	:= SM0->M0_NOMECOM
oWS:oWSEMPRESA:cFANTASIA   	:= SM0->M0_NOME
oWS:oWSEMPRESA:cENDERECO   	:= FisGetEnd(SM0->M0_ENDENT)[1]
oWS:oWSEMPRESA:cNUM        	:= FisGetEnd(SM0->M0_ENDENT)[3]
oWS:oWSEMPRESA:cCOMPL      	:= FisGetEnd(SM0->M0_ENDENT)[4]
oWS:oWSEMPRESA:cUF         	:= SM0->M0_ESTENT
oWS:oWSEMPRESA:cCEP        	:= SM0->M0_CEPENT
oWS:oWSEMPRESA:cCOD_MUN    	:= SM0->M0_CODMUN
oWS:oWSEMPRESA:cCOD_PAIS   	:= "1058"
oWS:oWSEMPRESA:cBAIRRO     	:= SM0->M0_BAIRENT
oWS:oWSEMPRESA:cMUN        	:= SM0->M0_CIDENT
oWS:oWSEMPRESA:cCEP_CP     	:= Nil
oWS:oWSEMPRESA:cCP         	:= Nil
oWS:oWSEMPRESA:cDDD        	:= Str(FisGetTel(SM0->M0_TEL)[2],3)
oWS:oWSEMPRESA:cFONE       	:= AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
oWS:oWSEMPRESA:cFAX        	:= AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
oWS:oWSEMPRESA:cEMAIL      	:= UsrRetMail(RetCodUsr())
oWS:oWSEMPRESA:cNIRE       	:= SM0->M0_NIRE
oWS:oWSEMPRESA:dDTRE       	:= SM0->M0_DTRE
oWS:oWSEMPRESA:cNIT        	:= IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
oWS:oWSEMPRESA:cINDSITESP  	:= ""
oWS:oWSEMPRESA:cID_MATRIZ  	:= ""
oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
oWS:_URL 					:= AllTrim(cURL)+"/SPEDADM.apw"
If oWs:ADMEMPRESAS()
	cIdEnt  := oWs:cADMEMPRESASRESULT
Else
	if lConsulta
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{""},3)
	endif
EndIf

RestArea(aArea)

Return(cIdEnt)

/*
// ########################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : GetXmlNf
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Obtem o codigo da entidade apos enviar o post para o     |
//          |                   | Totvs Service                                            |
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################
*/

Static Function GetXmlNf(cFile)

Local nAt1    := 0
Local nAt2    := 0
Local cXml    := ""
Local lOk     := .T.
Local cNfe    := ""
Local cNfeAss := ""
Local cSign   := ""
Local cProt   := ""

cXml := MemoRead(cFile)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NF-e                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt1:=At("<NFe xmlns=",cXml)
nAt2:=At("</infNFe>",cXml)

If nAt1 > 0 .And. nAt2 > 0
	nAtNfe :=nAt2-nAt1 +9
	cNfe :=Substr(cXml,nAt1,nAtNfe)+"</NFe>"
Else
	lOk := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NF-e Assinada                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt1:=At("<NFe xmlns=",cXml)
nAt2:=At("</NFe>",cXml)

If nAt1 > 0 .And. nAt2 > 0
	nAtNfe  :=nAt2-nAt1 +6
	cNfeAss :=Substr(cXml,nAt1,nAtNfe)
Else
	lOk := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Assinatura                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt3:=At("<Signature xmlns=",cXml)
nAt4:=At("</Signature>",cXml)
If nAt3 > 0 .And. nAt4 > 0
	nAtSig :=nAt2-nAt3
	cSign:=Substr(cXml,nAt3,nAtSig)
Else
	lOk := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Protocolo                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAt5:=At("<protNFe",cXml)
nAt6:=At("</protNFe>",cXml)

If nAt5 > 0 .And. nAt6 > 0
	nAtProt :=nAt6-nAt5 +10
	cProt:=Substr(cXml,nAt5,nAtProt)
Else
	lOk := .F.
EndIf


Return({lOk,cNfe,cNfeAss,cSign,cProt})

User Function GerXMLPDV(cIdEnt,cSerie,cNotaIni,cNotaFim,lEnd, dDataDe,dDataAte,cCnpjDIni,cCnpjDFim)

Local aDeleta  := {}
Local nHandle  := 0
Local cURL     := PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local cChvNFe  := ""
Local cDestino := "/pdv/xml/"
Local cDrive   := ""
Local cModelo  := ""
Local cPrefixo := ""
Local cCNPJDEST := Space(14)
Local cNFes     := ""
Local cIdflush  := cSerie+cNotaIni
Local cXmlInut  := ""
Local cXml		:= ""
Local cAnoInut  := ""
Local cAnoInut1 := ""
Local nX        := 0
Local oWS
Local oRetorno
Local oXML
Local lOk      := .F.
Local lFlush   := .T.
Local lFinal   := .F.

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"
oWS:cIdInicial        := cIdflush // cNotaIni
oWS:cIdFinal          := cSerie+cNotaFim
oWS:dDataDe           := dDataDe
oWS:dDataAte          := dDataAte
oWS:cCNPJDESTInicial  := cCnpjDIni
oWS:cCNPJDESTFinal    := cCnpjDFim
oWS:nDiasparaExclusao := 0
lOk:= oWS:RETORNAFX()
oRetorno := oWS:oWsRetornaFxResult
If lOk
	For nX := 1 To Len(oRetorno:OWSNOTAS:OWSNFES3)
		
		oXml    := oRetorno:OWSNOTAS:OWSNFES3[nX]
		oXmlExp := XmlParser(oRetorno:OWSNOTAS:OWSNFES3[nX]:OWSNFE:CXML,"","","")
		cXML	:= ""
		If Type("oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ")<>"U"
			cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ:TEXT)
		ElseIF Type("oXmlExp:_NFE:_INFNFE:_DEST:_CPF")<>"U"
			cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CPF:TEXT)
		Else
			cCNPJDEST := ""
		EndIf
		cVerNfe := IIf(Type("oXmlExp:_NFE:_INFNFE:_VERSAO:TEXT") <> "U", oXmlExp:_NFE:_INFNFE:_VERSAO:TEXT, '')
		cVerCte := Iif(Type("oXmlExp:_CTE:_INFCTE:_VERSAO:TEXT") <> "U", oXmlExp:_CTE:_INFCTE:_VERSAO:TEXT, '')
		If !Empty(oXml:oWSNFe:cProtocolo)
			cNotaIni := oXml:cID
			cIdflush := cNotaIni
			cNFes := cNFes+cNotaIni+CRLF
			cChvNFe  := NfeIdSPED(oXml:oWSNFe:cXML,"Id")
			cModelo := cChvNFe
			cModelo := StrTran(cModelo,"NFe","")
			cModelo := StrTran(cModelo,"CTe","")
			cModelo := SubStr(cModelo,21,02)
			
			Do Case
				Case cModelo == "57"
					cPrefixo := "CTe"
				OtherWise
					cPrefixo := "NFe"
			EndCase
			
			cCab1 := '<?xml version="1.0" encoding="UTF-8"?>'
			If cModelo == "57"
				cCab1  += '<cteProc xmlns="http://www.portalfiscal.inf.br/cte" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/cte procCTe_v'+cVerCte+'.xsd" versao="'+cVerCte+'">'
				cRodap := '</cteProc>'
			Else
				Do Case
					Case cVerNfe <= "1.07"
						cCab1 += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/nfe procNFe_v1.00.xsd" versao="1.00">'
					Case cVerNfe >= "2.00" .And. "cancNFe" $ oXml:oWSNFe:cXML
						cCab1 += '<procCancNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="' + cVerNfe + '">'
					OtherWise
						cCab1 += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="' + cVerNfe + '">'
				EndCase
				cRodap := '</nfeProc>'
			EndIf
			cXML := AllTrim(cCab1)+AllTrim(oXml:oWSNFe:cXML)+AllTrim(cRodap)
		EndIf
		
	Next nX
	
	If MsgYesNo(cXML)
	EndIf
	
EndIf

Return cXML

Static Function fOPfilha()

Local oWsdl        := WSIntegrationEngine():New()
Local oCadastro
Local oLista
Local o2pUsuario   := Alltrim( Upper(GetMv("CE_URSCRWO")) )
Local o2pSenha     := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
Local o2pOpc       := "ProductionOrder"
Local o2pEventData := " "
Local cQuery       := ""

Local aHeadOut := {}
Local cHeadRet := ""
Local cPostRet := ""


AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

// Conecta no WS
HTTPSetPass( o2pUsuario, o2pSenha)

WSDLDbgLevel( 3 )

oWsdl:csUserId := o2pUsuario
oWsdl:csEventId := o2pOpc

//cQuery := "SELECT C2_FILIAL, C2_NUM, C2_ITEM, C2_SEQUEN, C2_PRODUTO, C2_QUANT "
//cQuery += ",(SELECT C2_NUM+C2_ITEM+C2_SEQUEN FROM "+RetSqlName("SC2")+" WHERE C2_FILIAL = '"+xFilial("SC2")+"' AND C2_A_OPFIL = SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN AND D_E_L_E_T_ = ' '  ) OP_PAI  "
//cQuery += ",(SELECT C2_QUANT                 FROM "+RetSqlName("SC2")+" WHERE C2_FILIAL = '"+xFilial("SC2")+"' AND C2_A_OPFIL = SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN AND D_E_L_E_T_ = ' '  ) QTD_PAI "
//cQuery += " FROM " + RetSqlName("SC2") + " SC2 WHERE "
//cQuery += " C2_FILIAL = '"+xFilial("SC2")+"' AND C2_MSEXP = '"+Space(8)+"' "
//cQuery += " AND C2_FILIAL + C2_NUM + C2_ITEM + C2_SEQUEN IN "
//cQuery += "( SELECT C2_FILIAL, C2_A_OPFIL FROM " +RetSqlName("SC2")+ " WHERE C2_FILIAL = '"+xFilial("SC2")+"' AND C2_A_OPFIL <> '' AND D_E_L_E_T_ = '') "
//cQuery += " AND D_E_L_E_T_ = '' "

cQuery := "SELECT C2_FILIAL, C2_NUM, C2_ITEM, C2_SEQUEN, C2_A_OPFIL, C2_QUANT FROM " +RetSqlName("SC2")+ " WHERE C2_FILIAL = '"+xFilial("SC2")+"' AND C2_A_OPFIL <> '"+Space(11)+"' AND D_E_L_E_T_ = ' ' AND C2_MSEXP = '"+Space(8)+"' "

/*
If SC2->(Reclock("SC2",.F.))
SC2->C2_A_OPFIL := _numOP+SC2->C2_ITEM+SC2->C2_SEQUEN
SC2->(MsUnlock())
EndIf

//u_ALUEST71(produto      ,op filha , op pai      , quantidade filha,SC2->C2_FILIAL,SC2->C2_LINHA,qtd op pai    )
u_ALUEST71(SC2->C2_PRODUTO,_numOP   , SC2->C2_NUM , SC2->C2_A_QTFIL ,SC2->C2_FILIAL,SC2->C2_LINHA,SC2->C2_QUANT )
ALUEST71(cPrd           ,numOPf   , C2NUM       , C2QUANT         ,CXFILIAL      ,CLINHA       ,C2QTD         )
*/

If Select("WSSC2") <> 0
	WSSC2->( dbCloseArea() )
EndIf

cQuery := ChangeQuery(cQuery)

TCQUERY cQuery NEW ALIAS "WSSC2"

While !WSSC2->( EOF() )
	cOPPai   := WSSC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	cOPfilha := WSSC2->C2_A_OPFIL
	nQtdPai  := WSSC2->C2_QUANT
	
	SC2->( DbSetOrder(1) )
	If SC2->( DbSeek( WSSC2->C2_FILIAL + cOPfilha ) )
		
		o2pEventData := '{' + ;
		'"action": "I",'    + ;
		'"SkuCode": "'      + SC2->C2_PRODUTO + '",' +;
		'"quantity": "'     + Alltrim(Str(nQtdPai))  +'",' + ;
		'"uom": "MI"'       +',' + ;
		'"plant": "'        +WSSC2->C2_FILIAL+'",' + ;
		'"ProductionLine": "1"' +',' + ;
		'"childOrder": "'   +cOPFilha +'",' + ;
		'"ChildOrderquantity": "'+ Alltrim( str(SC2->C2_QUANT) ) +'",' + ;
		'"mainOrder": "'    + cOPpai +'"}'
		
		o2pEventData := "<![CDATA[ [ "+ o2pEventData +" ] ]]>"
		oWsdl:csEventData := o2pEventData
		
		Memowrite("\O2P\" + Alltrim(cOPfilha) + "_OP.json",o2pEventData)
		
		
		oWsdl:TriggerEvent()
		
		if !oWsdl:lTriggerEventResult
			
			If oWsdl:csResultData <> nil
				conout( "Erro no processamento: " + oWsdl:csResultData )
				conout( "Erro no processamento: " + oWsdl:csResultCode )
				conout( "Erro no processamento: " + oWsdl:csResultMessage )
			EndIf
		else
			SC2->( DbSetOrder(1) )
			If SC2->( DbSeek( WSSC2->C2_FILIAL + cOPpai ) )
				If RecLock("SC2",.F.)
					//SC2->C2_XO2PINT := '1'
					SC2->C2_MSEXP   := oWsdl:csResultData
					SC2->( MsUnlock() )
				EndIf
			endif
			conout( "Registro Integrado ao WS OP do O2P, OP Filha: " + cOPfilha )
		endif
	Else
		SC2->( DbSetOrder(1) )
		If SC2->( DbSeek( WSSC2->C2_FILIAL + cOPpai ) )
			If RecLock("SC2",.F.)
				SC2->C2_MSEXP   := "ERROOPFI"
				SC2->( MsUnlock() )
			EndIf
		endif
	EndIf
	
	WSSC2->( dbSkip() )
End

Return
