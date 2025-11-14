#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMVCDEF.CH'


Function __JURINSERE() // Function Dummy
	ApMsgInfo( 'JURINSERE -> Utilizar Classe ao inves da funcao' )
Return NIL

Function JURAINSERE()
Local oInsere := JURINSERE():New()

	oInsere:SetCliente("000014")
	oInsere:SetLoja("01")
	oInsere:SetPart("000012")
	
	oInsere:Show()

Return NIL 

Class JURINSERE From FWSerialize

	Data cCodUser
	Data cErro
	Data cPart
	Data cCliente
	Data cLoja
	Data aCaso
	Data aContrato
	Data aTimeSheet
	Data aDespesa
	Data aTabelado

	Data lTS
	Data lTSFirst
	Data nTSQtdInsere
	Data cTSAtiv
	Data dTSData
	Data nTSUT
	
	Data lDP
	Data lDPFirst
	Data nDPQtdInsere
	Data dDPData
	Data cDPMoeda
	Data nDPValor
	Data cDPTPDSP
	Data nDPQTD
	Data cDPDescri

	Data lLT
	Data lLTFirst
	Data nLTQtdInsere
	Data dLTData
	Data cLTTPSRV
	Data nLTQUANT
	Data cLTMoeda
	Data nLTValorH
	Data cLTDescri

	Method New() Constructor
	Method Show()
	Method GetError()
	Method SetCliente()
	Method GetCliente()
	Method SetLoja()
	Method GetLoja()
	Method SetCaso()
	Method GetCasos()
	Method GetLastCaso()
	Method SetContrato()
	Method GetContratos()
	Method GetLastContrato()
	Method SetTimeSheet()
	Method GetTimeSheets()
	Method GetLastTimeSheet()
	Method SetDespesa()
	Method GetDespesas()
	Method GetLastDespesa()
	Method SetTabelado()
	Method GetTabelados()
	Method GetLastTabelado()
	
	Method SetPart()
	Method GetPart()

	Method SetErro()
	Method GetErro()
	
	Method InsereCaso()
	Method InsereContrato()
	Method InsereTimeSheet()
	Method InsereDespesa()
	Method InsereTabelado()
	
	Method Insere()

End Class

Method New(cE, cF) Class JURINSERE

Default cE	:= ""
Default cF	:= ""

	If !Empty(cE) .And. !Empty(cF)
		RpcSetType(3)
		If !RpcSetEnv(cE, cF)
			Alert("Não Abriu!")
		EndIF
	EndIf

	::cCodUser		:= __CUSERID
	::cErro				:= ""
	::cCliente		:= ""
	::cLoja				:= ""
	::aCaso				:= {}
	::aContrato		:= {}
	::aTimeSheet	:= {}
	::aDespesa		:= {}
	::aTabelado		:= {}

	::lTS						:= .F.
	::lTSFirst			:= .T.
	::nTSQtdInsere	:= 0
	::cTSAtiv				:= ""
	::dTSData				:= Date()
	::nTSUT					:= ""

	::lDP						:= .F.
	::lDPFirst			:= .T.
	::nDPQtdInsere	:= 0
	::dDPData				:= Date()
	::cDPMoeda			:= ""
	::nDPValor			:= 0
	::cDPTPDSP			:= ""
	::nDPQTD				:= 0
	::cDPDescri			:= ""

	::lLT						:= .F.
	::lLTFirst			:= .T.
	::nLTQtdInsere	:= 0
	::dLTData				:= Date()
	::cLTTPSRV			:= ""
	::nLTQUANT			:= 0
	::cLTMoeda			:= ""
	::nLTValorH			:= 0
	::cLTDescri			:= ""
	
Return Self

Method Show() Class JURINSERE
Local oDlg, oPnlAll, oPnlBtn, oPnlCLICASO, oPnlTS, oBtnInsere, oBtnSair, oTS, oTSQtdI, oTSAtiv, oTSData, oTSUT
Local oPnlDP, oDP, oDPQtdI, oDPData, oDPMoeda, oDPvalor, oDPTPDSP, oDPQTD, oDPDESC
Local oPnlLT, oLT, oLTQtdI, oLTData, oLTMoeda, oLTvalorH, oLTTPSRV, oLTQUANT, oLTDESC
Local lInseriu 	:= .T.
Local cMVJCASO1 := SuperGetMV('MV_JCASO1',, '1')	

Private cCliente := ""
Private cLoja 	 := ""

	oDlg := MSDialog():New(0,0,300,730,"Inserir lançamentos",,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oDlg:lEscClose := .F.

	oPnlBtn := tPanel():New(0,0,'',oDlg,,,,,,0,25, .T., .T.)
	oPnlAll := tPanel():New(0,0,'',oDlg,,,,,, 0,0, .T., .T.)
	oPnlAll:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlBtn:Align := CONTROL_ALIGN_BOTTOM

	oPnlCLICASO := tPanel():New(0,0,'',oPnlAll,,,,,, 0,25, .T., .T.)
	oPnlCLICASO:Align := CONTROL_ALIGN_TOP
		
	oCliente := TJurPnlCampo():New(1,1,40,20,oPnlCLICASO,"Cliente", 'A1_COD',{|| },{|| },,,,'SA1')
	oCliente:oCampo:bValid 	:= {|| Vazio(oCliente:Valor) .Or. ExistCpo('SA1',oCliente:Valor) }
	oCliente:oCampo:bChange	:= {|| cCliente := oCliente:Valor, ::SetCliente(oCliente:Valor)}

	If !Empty(::GetCliente())
		oCliente:Valor	:= ::GetCliente()
		cCliente				:= oCliente:Valor
	EndIf

	oLoja := TJurPnlCampo():New(1,43,15,20,oPnlCLICASO,"Loja",'NVE_LCLIEN',{|| },{|| },,,,)
	oLoja:oCampo:bValid := {|| (Vazio(oLoja:Valor) .Or. ExistCpo('SA1', oCliente:Valor+oLoja:Valor) )}
	oLoja:oCampo:bChange := {|| cCliente := oCliente:Valor, cLoja := oLoja:Valor, ::SetCliente(oCliente:Valor), ::SetLoja(oLoja:Valor)}

	If !Empty(::GetLoja())
		oLoja:Valor	:= ::GetLoja()
		cLoja 			:= oLoja:Valor
	EndIf
	
	oCaso := TJurPnlCampo():New(1,60,40,20,oPnlCLICASO,"Caso",'NVE_NUMCAS',{|| },{|| },,,,'NVETS')
	oCaso:oCampo:bValid := {|| Vazio(oCaso:Valor) .Or. ValidCaso(oCliente, oLoja, oCaso)}
	oCaso:oCampo:bWhen  := {|| oCaso:Refresh(), !Empty(oCliente:Valor+oLoja:Valor) .Or. cMVJCASO1 == '2' }

	oPart	:= TJurPnlCampo():New(1,102,45,20,oPnlTS,"Participante","NUE_CPART1",{|| },{|| },,,,'RD0')
	oPart:oCampo:bChange := {|| ::SetPart(oPart:Valor)}

	If !Empty(::GetPart())
		oPart:Valor	:= ::GetPart()
	EndIf


	oPnlTS := tPanel():New(0,0,'',oPnlAll,,,,,, 0,25, .T., .T.)
	oPnlTS:Align := CONTROL_ALIGN_TOP

	oTS 		:= TJurCheckBox():New(1,1,"Time-Sheet",,oPnlTS,60,20,,,,,,,,.T.,,,)
	oTS:bChange := {|| ::lTS := oTS:lCheckJur, SetFocusObj({oTSUT,oTSAtiv,oTSData,oTSQtdI})}
	oTS:lCheckJur := .F.
	oTSQtdI	:= TJurPnlCampo():New(1,42,45,20,oPnlTS,"Quantidade","",{|| },{|| ::nTSQtdInsere := oTSQtdI:Valor },0,,,,)
	oTSData	:= TJurPnlCampo():New(1,92,38,20,oPnlTS,"Data","NUE_DATATS",{|| },{|| ::dTSData := oTSData:Valor },,,,,)
	oTSAtiv	:= TJurPnlCampo():New(1,135,38,20,oPnlTS,"Atividade","NUE_CATIVI",{|| },{|| ::cTSAtiv := oTSAtiv:Valor },,,,,)
	oTSUT		:= TJurPnlCampo():New(1,178,42,20,oPnlTS,"UT","NUE_UTL",{|| },{|| ::nTSUT := oTSUT:Valor },,,,,)
	
	oTSQtdI:oCampo:bWhen := {|| oTS:lCheckJur}
	oTSData:oCampo:bWhen := {|| oTS:lCheckJur}
	oTSAtiv:oCampo:bWhen := {|| oTS:lCheckJur}
	oTSUT:oCampo:bWhen   := {|| oTS:lCheckJur}

	oPnlDP := tPanel():New(0,0,'',oPnlAll,,,,,, 0,25, .T., .T.)
	oPnlDP:Align := CONTROL_ALIGN_TOP

	oDP := TJurCheckBox():New(1,1,"Despesa",,oPnlDP,60,20,,,,,,,,.T.,,,)
	oDP:bChange	:= {|| ::lDP := oDP:lCheckJur, SetFocusObj({oDPDESC,oDPQTD,oDPTPDSP,oDPvalor,oDPMoeda,oDPData,oDPQtdI})}
	oDP:lCheckJur := .F.
	oDPQtdI	:= TJurPnlCampo():New(1,42,45,20,oPnlDP,"Quantidade","",{|| },{|| ::nDPQtdInsere := oDPQtdI:Valor },0,,,,)
	oDPData	:= TJurPnlCampo():New(1,92,38,20,oPnlDP,"Data","NVY_DATA",{|| },{|| ::dDPData := oDPData:Valor },,,,,)
	oDPMoeda:= TJurPnlCampo():New(1,135,38,20,oPnlDP,"Moeda","NVY_CMOEDA",{|| },{|| ::cDPMoeda := oDPMoeda:Valor },,,,,)
	oDPvalor:= TJurPnlCampo():New(1,178,42,20,oPnlDP,"valor","NVY_VALOR",{|| },{|| ::nDPValor := oDPvalor:Valor },,,,,)
	oDPTPDSP:= TJurPnlCampo():New(1,222,42,20,oPnlDP,"TP Despesa","NVY_CTPDSP",{|| },{|| ::cDPTPDSP	:= oDPTPDSP:Valor },,,,,)
	oDPQTD	:= TJurPnlCampo():New(1,268,42,20,oPnlDP,"Qtd Despesa","NVY_QTD",{|| },{|| ::nDPQTD := oDPQTD:Valor },,,,,)
	oDPDESC	:= TJurPnlCampo():New(1,312,42,20,oPnlDP,"Descrição","NVY_DESCRI",{|| },{|| ::cDPDescri := oDPDESC:Valor },,,,,)

	oDPQtdI:oCampo:bWhen  := {|| oDP:lCheckJur}
	oDPData:oCampo:bWhen  := {|| oDP:lCheckJur}
	oDPMoeda:oCampo:bWhen := {|| oDP:lCheckJur}
	oDPvalor:oCampo:bWhen := {|| oDP:lCheckJur}
	oDPTPDSP:oCampo:bWhen := {|| oDP:lCheckJur}
	oDPQTD:oCampo:bWhen   := {|| oDP:lCheckJur}
	oDPDESC:oCampo:bWhen  := {|| oDP:lCheckJur}

	oPnlLT := tPanel():New(0,0,'',oPnlAll,,,,,, 0,25, .T., .T.)
	oPnlLT:Align := CONTROL_ALIGN_TOP

	oLT := TJurCheckBox():New(1,1,"Tabelado",,oPnlLT,60,20,,,,,,,,.T.,,,)
	oLT:bChange	:= {|| ::lLT := oLT:lCheckJur, SetFocusObj({oLTDESC,oLTQUANT,oLTTPSRV,oLTvalorH,oLTMoeda,oLTData,oLTQtdI})}
	oLT:lCheckJur := .F.
	oLTQtdI	 := TJurPnlCampo():New(1,42,45,20,oPnlLT,"Quantidade","",{|| },{|| ::nLTQtdInsere := oLTQtdI:Valor },0,,,,)
	oLTData	 := TJurPnlCampo():New(1,92,38,20,oPnlLT,"Data","NV4_DTLANC",{|| },{|| ::dLTData := oLTData:Valor },,,,,)
	oLTMoeda := TJurPnlCampo():New(1,135,38,20,oPnlLT,"Moeda","NV4_CMOEH",{|| },{|| ::cLTMoeda := oLTMoeda:Valor },,,,,)
	oLTvalorH:= TJurPnlCampo():New(1,178,42,20,oPnlLT,"valor","NV4_VLHFAT",{|| },{|| ::nLTValorH := oLTvalorH:Valor },,,,,)
	oLTTPSRV := TJurPnlCampo():New(1,222,42,20,oPnlLT,"TP Serviço","NV4_CTPSRV",{|| },{|| ::cLTTPSRV	:= oLTTPSRV:Valor },,,,,)
	oLTQUANT := TJurPnlCampo():New(1,268,42,20,oPnlLT,"Qtd Serviço","NV4_QUANT",{|| },{|| ::nLTQUANT := oLTQUANT:Valor },,,,,)
	oLTDESC	 := TJurPnlCampo():New(1,312,42,20,oPnlLT,"Descrição","NV4_DESCRI",{|| },{|| ::cLTDescri := oLTDESC:Valor },,,,,)

	oLTQtdI:oCampo:bWhen   := {|| oLT:lCheckJur}
	oLTData:oCampo:bWhen   := {|| oLT:lCheckJur}
	oLTMoeda:oCampo:bWhen  := {|| oLT:lCheckJur}
	oLTvalorH:oCampo:bWhen := {|| oLT:lCheckJur}
	oLTTPSRV:oCampo:bWhen  := {|| oLT:lCheckJur}
	oLTQUANT:oCampo:bWhen  := {|| oLT:lCheckJur}
	oLTDESC:oCampo:bWhen   := {|| oLT:lCheckJur}

	@ 5, 4 Button oBtnInsere Prompt "Inserir" Size 30, 18 Of oPnlBtn Pixel
	oBtnInsere:cToolTip := "Inserir"
	oBtnInsere:bAction  := {|| Processa( {||::Insere(oCaso:Valor)} ), ApMsgInfo("Terminou!") }

	@ 5, 37 Button oBtnSair Prompt "Sair" Size 30, 18 Of oPnlBtn Pixel
	oBtnSair:cToolTip := "Sair"
	oBtnSair:bAction  := {|| oDlg:End() }

	oDlg:Activate(,,,.T.,{|| lInseriu},,)

Return Nil

Static Function ValidCaso(oCliente, oLoja, oCaso)
Local lRet := .T.

	If SuperGetMV('MV_JCASO1',, '1') == '1'
	  lRet := Vazio(oCliente:Valor+oLoja:Valor+oCaso:Valor) .Or. ExistCpo('NVE',oCliente:Valor+oLoja:Valor+oCaso:Valor,1)
	Else
	  lRet := Vazio(oCaso:Valor) .Or. ExistCPo('NVE', oCaso:Valor, 3)
	  If lRet
	  	oCliente:Valor := JurGetDados("NVE",3,XFILIAL("NVE")+oCaso:Valor, "NVE_CCLIEN")
	  	oLoja:Valor    := JurGetDados("NVE",3,XFILIAL("NVE")+oCaso:Valor, "NVE_LCLIEN")
	  	oCliente:Refresh()
	  	oLoja:Refresh()
	  EndIF
	Endif
	if !lRet
	  Alert("Caso invÃ¡lido") // "Caso invÃ¡lido"
	Endif

Return lRet

Method SetCliente(cCliente) Class JURINSERE
Local lRet := .T.
	
	IF !empty(cCliente) 
		::cCliente := cCliente
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetCliente() Class JURINSERE
Return ::cCliente

Method SetLoja(cLoja) Class JURINSERE
Local lRet := .T.
	
	IF !Empty(cLoja) 
		::cLoja := cLoja
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetLoja() Class JURINSERE
Return ::cLoja

Method SetCaso(cCaso, cStatus) Class JURINSERE
Local lRet := .T.

Default cStatus := "P" 
	
	IF !Empty(cCaso)
		aAdd(::aCaso, {cCaso, cStatus})
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetCasos() Class JURINSERE
Return ::aCaso

Method GetLastCaso() Class JURINSERE
Return ::GetCasos()[LEN(::GetCasos())][1]

Method SetContrato(cContrato, cStatus) Class JURINSERE
Local lRet := .T.

Default cStatus := "P"

	IF !Empty(cContrato)
		aAdd(::aContrato, {cContrato, cStatus})
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetContratos() Class JURINSERE
Return ::aContrato

Method GetLastContrato() Class JURINSERE
Return 	::GetContratos()[LEN(::GetContratos())][1]

Method SetTimeSheet(cTimeSheet, cStatus) Class JURINSERE
Local lRet := .T.

Default cStatus := "P"

	IF !Empty(cTimeSheet)
		aAdd(::aTimeSheet, {cTimeSheet, cStatus})
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetTimeSheets() Class JURINSERE
Return ::aTimeSheet

Method GetLastTimeSheet() Class JURINSERE
Return 	::GetTimeSheets()[LEN(::GetTimeSheets())][1]

Method SetDespesa(cDespesa, cStatus) Class JURINSERE
Local lRet := .T.

Default cStatus := "P"

	IF !Empty(cDespesa)
		aAdd(::aDespesa, {cDespesa, cStatus})
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetDespesas() Class JURINSERE
Return ::aDespesa

Method GetLastDespesa() Class JURINSERE
Return ::GetDespesas()[LEN(::GetDespesas())][1]

Method SetTabelado(cTabelado, cStatus) Class JURINSERE
Local lRet := .T.

Default cStatus := "P"

	IF !Empty(cTabelado)
		aAdd(::aTabelado, {cTabelado, cStatus})
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetTabelados() Class JURINSERE
Return ::aTabelado

Method GetLastTabelado() Class JURINSERE
Return 	::GetTabelados()[LEN(::GetTabelados())][1]

Method SetPart(cPart) Class JURINSERE
Local lRet := .T.
	
	IF !empty(cPart) 
		::cPart := cPart
	Else
		lRet := .F.		
	EndIf

Return lRet

Method GetPart() Class JURINSERE
Return ::cPart

Method SetErro(oModel, cCod) Class JURINSERE

	::cErro +=	"Cód: " + cCod + " - Erro" + CRLF 
	::cErro +=	"Campo: " + oModel:AERRORMESSAGE[4] + CRLF + ;
				  			"Razão: " + oModel:AERRORMESSAGE[5] + CRLF + ;
								CRLF + oModel:AERRORMESSAGE[6] + CRLF

Return ::cErro

Method GetErro() Class JURINSERE
Return ::cErro

Method InsereCaso(cTitulo, dDate, cTabH, cIdioma) Class JURINSERE
local lRet 			:= .T.
Local aArea			:= GetArea()
Local oModelNVE	:= FWLoadModel('JURA070')

Default cTitulo	:= "INSERÇÃO AUTOMATICA DE CASO"
Default dDate   := Date()
Default cTabH		:= ""
Default cIdioma	:= "01"

	DbSelectArea("NVE")

	oModelNVE:SetOperation(MODEL_OPERATION_INSERT)
	oModelNVE:Activate()
	oModelNVE:SetValue('NVEMASTER', 'NVE_CCLIEN', ::GetCliente())
	oModelNVE:SetValue('NVEMASTER', 'NVE_LCLIEN', ::GetLoja())
	oModelNVE:SetValue('NVEMASTER', "NVE_TITULO", cTitulo)
	oModelNVE:LoadValue('NVEMASTER', 'NVE_SIGLA1', ::GetPart() )
	oModelNVE:LoadValue('NVEMASTER', 'NVE_SIGLA2', ::GetPart() )

	oModelNVE:LoadValue('NVEMASTER', 'NVE_DTENTR', dDate )
	
	oModelNVE:SetValue('NVEMASTER', 'NVE_SITUAC', "1")
	
	If Empty(oModelNVE:GetValue('NVEMASTER', 'NVE_CTABH'))  
		oModelNVE:SetValue('NVEMASTER', 'NVE_CTABH', cTabH)
	EndIf

	If Empty(oModelNVE:GetValue('NVEMASTER', 'NVE_CIDIO'))
		oModelNVE:SetValue('NVEMASTER', 'NVE_CIDIO', cIdioma)
	EndIf

	::SetCaso(oModelNVE:GetValue('NVEMASTER', 'NVE_NUMCAS'))

	if oModelNVE:VldData()
		oModelNVE:CommitData()
		SetStatus(::GetContrato(), ::GetLastContrato(), "C")
	Else
		::SetErro(oModelNVE, ::GetLastCaso())
		SetStatus(::GetCaso(), ::GetLastCaso(), "E")
		lRet := .F.
	EndIF
	oModelNVE:DeActivate()
	
	RestArea(aArea)

Return lRet

Method InsereContrato(cTitulo, dDate, cMoeda, cIdioma, cTPHonor) Class JURINSERE
local lRet 			:= .T.
Local aArea			:= GetArea()
Local oModelNT0	:= FWLoadModel('JURA096')

Default cTitulo		:= "INSERÇÃO AUTOMATICA DE CONTRATO"
Default dDate   		:= Date()
Default cMoeda			:= "01"
Default cIdioma		:= "01"
Default cTPHonor	:= "001"

	DbSelectArea("NT0")

	oModelNT0:SetOperation(MODEL_OPERATION_INSERT)
	oModelNT0:Activate()

	::SetContrato(GetSxEnum('NT0', 'NT0_COD'))			
	
	oModelNT0:SetValue('NT0MASTER','NT0_COD', ::GetLastContrato() )
	oModelNT0:SetValue('NT0MASTER','NT0_NOME', cTitulo )
	oModelNT0:SetValue('NT0MASTER','NT0_CCLIEN', ::GetCliente() )
	oModelNT0:SetValue('NT0MASTER','NT0_CLOJA', ::GetLoja() )
	oModelNT0:SetValue('NT0MASTER','NT0_SIGLA1', JurGetDados("RD0", 1, ::GetPart(), "RD0_SIGLA") )
	If Empty(oModelNT0:GetValue('NT0MASTER', 'NT0_CMOE'))
		oModelNT0:SetValue('NT0MASTER','NT0_CMOE', cMoeda )
	EndIf
	If Empty(oModelNT0:GetValue('NT0MASTER', 'NT0_CIDIO'))
		oModelNT0:SetValue('NT0MASTER','NT0_CIDIO', cIdioma )
	EndIf
	If Empty(oModelNT0:GetValue('NT0MASTER', 'NT0_CTPHON'))
		oModelNT0:SetValue('NT0MASTER','NT0_CTPHON', cTPHonor )
	EndIf
	oModelNT0:SetValue('NT0MASTER','NT0_DTINC', dDate)	
	oModelNT0:LoadValue('NT0MASTER','NT0_DTBASE',dDate)


	If oModelNT0:VldData()
		oModelNT0:CommitData()
		SetStatus(::GetContrato(), ::GetLastContrato(), "C")
	Else
		::SetErro(oModelNT0, ::GetLastContrato())
		SetStatus(::GetContrato(), ::GetLastContrato(), "E")
		lRet := .F.
	EndIF
	oModelNT0:DeActivate()
	
	RestArea(aArea)
                                                      
Return lRet

Method InsereTimeSheet(oModelNUE, cCaso, cAtividade, dData, nUT) Class JURINSERE
Local lRet	:= .T.
Local aArea	:= GetArea()

Default cCaso				:= ::GetLastCaso()
Default cAtividade	:= ""
Default dData				:= Date()

	DbSelectArea("NUE")

	oModelNUE:SetOperation(MODEL_OPERATION_INSERT)
	oModelNUE:Activate()
	IIF(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_DATATS', dData), )
	IIF(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_CCLIEN', ::GetCliente()), )
	IIF(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_CLOJA', ::GetLoja()), )
	IIF(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_CCASO', cCaso), )
	IIF(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_CATIVI', cAtividade), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_SIGLA1', JurGetDados("RD0", 1, xFilial("RD0") + ::GetPart(), "RD0_SIGLA")), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_SIGLA2', JurGetDados("RD0", 1, xFilial("RD0") + ::GetPart(), "RD0_SIGLA")), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_CPART1', ::GetPart()), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_CPART2', ::GetPart()), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_UTL', VAL( JURA144C1(1 , 1, str(round(nUt,0)) ) )), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_UTR', VAL( JURA144C1(1 , 1, str(round(nUt,0)) ) )), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_HORAL', JURA144C1(1 , 3, str(round(nUt,0)) )), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_HORAR', JURA144C1(1 , 3, str(round(nUt,0)) )), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_TEMPOL', VAL( JURA144C1(1 , 2, str(round(nUt,0)) ) )), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_TEMPOR', VAL( JURA144C1(1 , 2, str(round(nUt,0)) ) )), )
	IIF(lRet, lRet := oModelNUE:LoadValue('NUEMASTER', 'NUE_DESC', "INSERE"), )

 	::SetTimeSheet(oModelNUE:GetValue('NUEMASTER', 'NUE_COD'))

	If lRet 
		If ::lTSFirst
			lRet 		   := oModelNUE:VldData()
			::lTSFirst := .F.
		Else
			oModelNUE:lValid := .T.
		EndIf
	EndIf

	If lRet
		oModelNUE:CommitData()
		SetStatus(::GetTimeSheets(), ::GetLastTimeSheet(), "C")
	Else
	 	::SetErro(oModelNUE, ::GetLastTimeSheet())
	 	SetStatus(::GetTimeSheets(), ::GetLastTimeSheet(), "E")
		lRet := .F.
	EndIf
	oModelNUE:DeActivate()

	RestArea(aArea)

Return lRet

Method InsereDespesa(oModelNVY, cCaso) Class JURINSERE
Local lRet			:= .T.
Local aArea			:= GetArea()

Default cCaso	:= ::GetLastCaso()

	DbSelectArea("NVY")

	oModelNVY:SetOperation(MODEL_OPERATION_INSERT)
	oModelNVY:Activate()
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_CCLIEN', ::GetCliente()), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_CLOJA', ::GetLoja()), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_CCASO', cCaso), )
	IIF(lRet, lRet := oModelNVY:LoadValue('NVYMASTER', 'NVY_SIGLA', JurGetDados("RD0", 1, xFilial("RD0") + ::GetPart(), "RD0_SIGLA")), )
	IIF(lRet, lRet := oModelNVY:LoadValue('NVYMASTER', 'NVY_CPART', ::GetPart()), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_DATA', ::dDPData), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_CMOEDA', ::cDPMoeda), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_VALOR', ::nDPValor), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_CTPDSP', ::cDPTPDSP), )
	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_QTD', ::nDPQTD), )
	If !Empty(::cDPDescri)
		IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_DESCRI', ::cDPDescri), )
	EndIf

	IIF(lRet, lRet := oModelNVY:SetValue('NVYMASTER', 'NVY_OBS', ""), )

	::SetDespesa(oModelNVY:GetValue('NVYMASTER', 'NVY_COD'))

	If lRet
		If ::lDPFirst
			lRet 		   := oModelNVY:VldData()
			::lDPFirst := .F.
		Else
			oModelNVY:lValid := .T.
		EndIf
	EndIf

	If lRet
		oModelNVY:CommitData()
	  SetStatus(::GetDespesas(), ::GetLastDespesa(), "C")
	Else
		::SetErro(oModelNVY, ::GetLastDespesa())
		SetStatus(::GetDespesas(), ::GetLastDespesa(), "E")
		lRet := .F.
	EndIf
	oModelNVY:DeActivate()

	RestArea(aArea)

Return lRet

Method InsereTabelado(oModelNV4, cCaso) Class JURINSERE
Local lRet			:= .T.
Local aArea			:= GetArea()

Default cCaso	:= ::GetLastCaso()

	DbSelectArea("NV4")

	oModelNV4:SetOperation(MODEL_OPERATION_INSERT)
	oModelNV4:Activate()
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_DTLANC', ::dLTData), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_CCLIEN', ::GetCliente()), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_CLOJA', ::GetLoja()), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_CCASO', cCaso), )
	IIF(lRet, lRet := oModelNV4:LoadValue('NV4MASTER', 'NV4_SIGLA', JurGetDados("RD0", 1, xFilial("RD0") + ::GetPart(), "RD0_SIGLA")), )
	IIF(lRet, lRet := oModelNV4:LoadValue('NV4MASTER', 'NV4_CPART', ::GetPart()), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_CTPSRV', ::cLTTPSRV), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_QUANT', ::nLTQUANT), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_CMOEH', ::cLTMoeda), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_VLHFAT', ::nLTValorH), )
	IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_CONC', "1"), )
	If !Empty(::cLTDescri)
		IIF(lRet, lRet := oModelNV4:SetValue('NV4MASTER', 'NV4_DESCRI', ::cLTDescri), )
	EndIf
	
	::SetTabelado(oModelNV4:GetValue('NV4MASTER', 'NV4_COD'))

	If lRet
		If ::lLTFirst
			lRet 		   := oModelNV4:VldData()
			::lLTFirst := .F.
		Else
			oModelNV4:lValid := .T.
		EndIf
	EndIf

	If lRet
		oModelNV4:CommitData()
		SetStatus(::GetTabelados(), ::GetLastTabelado(), "C")
	Else
		::SetErro(oModelNV4, ::GetLastTabelado())
		SetStatus(::GetTabelados(), ::GetLastTabelado(), "E")
		lRet := .F.
	EndIf
	oModelNV4:DeActivate()

	RestArea(aArea)

Return lRet

Method Insere(cCaso) Class JURINSERE
Local lRet		:= .T.
Local nCount	:= 0
Local oModelNUE := FWLoadModel('JURA144')
Local oModelNVY	:= FWLoadModel('JURA049')
Local oModelNV4	:= FWLoadModel('JURA027')

Default cCaso := ::GetLastCaso()

	ProcRegua(0)

	IIF(Empty(cCaso), cCaso := ::GetLastCaso(), )

	If !Empty(::GetCliente()) .And. !Empty(::GetLoja()) .And. !Empty(cCaso)

		If lRet .And. ::lTS
			::lTSFirst := .T.
			While nCount < ::nTSQtdInsere

				IF ::InsereTimeSheet(oModelNUE, cCaso, ::cTSAtiv, ::dTSData, ::nTSUT)
					nCount++		
				Else
					If !MsgYesNo(::GetErro() + CRLF + "Continuar?")
						lRet := .F.
						Exit
					EndIF
				EndIf

				IncProc(" Time-Sheet "+AllTrim(Str(nCount))+" de "+AllTrim(Str(::nTSQtdInsere))+" Cod: " + ::GetLastTimeSheet())
			End
			nCount := 0
		EndIf

		If lRet .And. ::lDP
			::lDPFirst := .T.
			While nCount < ::nDPQtdInsere

				IF ::InsereDespesa(oModelNVY, cCaso)
					nCount++		                                                 
				Else
					If !MsgYesNo(::GetErro() + CRLF + "Continuar?")
						lRet := .F.
						Exit
					EndIF
				EndIf

				IncProc(" Despesa "+AllTrim(Str(nCount))+" de "+AllTrim(Str(::nDPQtdInsere))+" Cod: " + ::GetLastDespesa())

			End
			nCount := 0
		EndIf

		If lRet .And. ::lLT
			::lLTFirst := .T.
			While nCount < ::nLTQtdInsere

				IF ::InsereTabelado(oModelNV4, cCaso)
					nCount++		
				Else
					If !MsgYesNo(::GetErro() + CRLF + "Continuar?")
						lRet := .F.
						Exit
					EndIF
				EndIf

				IncProc(" Tabelado "+AllTrim(Str(nCount))+" de "+AllTrim(Str(::nLTQtdInsere))+" Cod: " + ::GetLastTabelado())
	
			End
			nCount := 0
		EndIf

	EndIf

Return lRet

Static Function SetStatus(aDados, cCod, cValor)
Local nQtd := LEN(aDados)
Local nI

Default cValor := "P"

	For nI := 1 to nQtd
		If aDados[nI][1] == cCod
			aDados[nI][2] := cValor
			Exit
		EndIf
	Next
	
Return aDados

Static Function SetFocusObj(aObj)
Local nI
	For nI:=1 to LEN(aObj)
 	 	If !aObj[nI] == NIL
		 	aObj[nI]:oCampo:SetFocus()
		 	aObj[nI]:Refresh()
		 	Exit
		EndIf
	Next
Return Nil