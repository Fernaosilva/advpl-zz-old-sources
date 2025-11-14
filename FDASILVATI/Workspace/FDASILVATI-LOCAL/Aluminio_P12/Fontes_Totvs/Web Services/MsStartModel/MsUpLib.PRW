#INCLUDE "MsUpLib.ch"
#Include "Protheus.ch"


/*/
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦Funçäo    ¦FsUpAddMod¦ Autor ¦ Eduardo Riera         ¦ Data ¦06.07.2006 ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦          ¦Wizard de implantaþao automatica dos dados - atualizacao     ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Parametros¦                                                             ¦¦¦
¦¦¦          ¦                                                             ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Retorno   ¦Nenhum                                                       ¦¦¦
¦¦¦          ¦                                                             ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Descriçäo ¦                                                             ¦¦¦
¦¦¦          ¦                                                             ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ FsUpAddModel                                                ¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
Function FsUpAddModel (c_Ambiente,c_Grupo,c_Modulo,c_Rotina,c_Model_ID,c_Model_Desc,c_ModelFile,c_PreviewFile,c_Idioma,c_Table,c_TipoImp)
Local oWs         	:= WSMsFastStartModel():New()
Local aModulos    	:= RetModName ( .T. )
Local cDrive      	:= ""
Local cPath       	:= ""
Local cExt        	:= ""
Local cPreviewFile	:= ""
Local cPreviewComp	:= ""
Local cModelFile  	:= ""
Local cModelComp  	:= ""
Local cRead       	:= Space(65535)
Local cXML        	:= ""
Local nHdl        	:= 0
Local lHasPreview	:= .t.
Default c_Ambiente	:=	"" 
Default c_Modulo	:=	""
Default c_Rotina	:=	""
Default c_Model_ID	:=	""
Default c_TipoImp	:=	""

If ! Empty(c_Grupo) .And. !Empty(c_Model_Desc) .And. !Empty(c_ModelFile) 
	
	if empty(c_PreviewFile) 
		c_PreviewFile	:=	"\noPreview.txt"
		lHasPreview		:=	.f.
	endif
	SplitPath(c_PreviewFile, @cDrive, @cPath, @cPreviewFile, @cExt )
	if ! Empty(c_Modulo)
		c_Modulo := aModulos[aScan(aModulos,{|x| x[2] == "SIGA"+c_Modulo})][3]
	endif
	//+------------------------------------------------------------------------+
	//¦Envia os dados para atualizaþa§                                         ¦
	//+------------------------------------------------------------------------+
	oWS:cHandShakeID := "MSALPHA"
	oWS:oWSModel := MsFastStartModel_MODELVIEW():New()
	
	oWS:oWsModel:cENVIRONMENT      	:= c_Ambiente
	oWS:oWsModel:cModuleID         	:= c_Modulo
	oWS:oWsModel:cModuleName       	:= c_Modulo
	oWS:oWsModel:cRoutine          	:= c_Rotina
	oWS:oWsModel:cGroupID          	:= c_Grupo
	oWS:oWsModel:cModelID          	:= c_Model_ID
	oWS:oWsModel:cModelDescription 	:= c_Model_Desc
	oWS:oWsModel:cModelPreviewName 	:= AllTrim(cPreviewFile)+AllTrim(cExt)
	oWS:oWsModel:cModelPreviewFile 	:= ""
	oWS:oWsModel:cModelFile			:= ""
	oWS:oWsModel:cTable				:= c_Table
	oWS:oWsModel:cLanguage			:= c_Idioma	
	oWS:oWsModel:cVersion			:= ""
	oWS:oWsModel:cImportType		:= c_TipoImp
	
	//+------------------------------------------------------------------------+
	//¦Carrega o arquivo de preview                                            ¦
	//+------------------------------------------------------------------------+
    if 	lHasPreview	
 		cPreviewComp := cDrive+cPath+cPreviewFile+".MZP"
		MSCOMPRESS (c_PreviewFile,cPreviewComp,"MSALPHA")
		nHdl := FOpen(cPreviewComp)
		If nHdl > 0
			While !KillApp() .And. FRead(nHdl,@cRead,65535)>0	
				oWS:oWsModel:cModelPreviewFile += cRead
				cRead := ""
			EndDo	
		EndIf
		FClose(nHdl)
		FErase(cPreviewComp)
		cRead := Space(65535)
	else
		oWS:oWsModel:cModelPreviewFile := STR0001 //"Arquivo de modelo não disponível."
	endif		
	//+------------------------------------------------------------------------+
	//¦Carrega o arquivo de dados                                              ¦
	//+------------------------------------------------------------------------+
	c_ModelFile := AllTrim(c_ModelFile)
	cDrive :=	""
	cPath  :=	""
	cExt   :=	""
	SplitPath( c_ModelFile, @cDrive, @cPath, @cModelFile, @cExt )
	cModelComp := cDrive+cPath+cModelFile+".MZP"
	MSCOMPRESS (c_ModelFile,cModelComp,"MSALPHA")
	nHdl := FOpen(cModelComp)
	If nHdl > 0
		While !KillApp() .And. FRead(nHdl,@cRead,65535)>0	
			oWS:oWsModel:cModelFile += cRead
			cRead := ""
		EndDo	
	EndIf
	FClose(nHdl)
	FErase(cModelComp)
	
	//+------------------------------------------------------------------------+
	//¦Envia os dados                                                          ¦
	//+------------------------------------------------------------------------+
	If oWS:PutFileModel()
//		Aviso("AtenþÒo", "Modelo de arquivo enviado com sucesso",{"Ok"})
	Else
//		Aviso("AtenþÒo" ,"Modelo de arquivo nÒo enviado, tente novamente mais tarde",{"Ok"})
	EndIf
EndIf

Return(.T.)


/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³oGetObjByN³ Autor ³ Alexandre Silva       ³ Data ³30.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Retorna o nome de um objeto recebendo com parametro o nome   ³±±
±±³          ³da tela que ele esta contido e seu nome.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Tela com os objetos                                   ³±±
±±³          ³ExpC2: Nome do objeto                                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FsUpGetObjByName(oDlg,cObjName)
	local oTempObj	:=	nil
	local nObjPos	:=	ascan(oDlg:aControls, {|x| if(valtype(x)=="U",0,upper(x:cName) == alltrim(cObjName))})
	
	if nObjPos > 0
		oTempObj := oDlg:aControls[nObjPos]
	elseif ! valtype(oDlg:oWnd:aControls)=="U"//Adaptacao para tratamento dos wizards
		nObjPos	:=	ascan(oDlg:oWnd:aControls,{|x| if(valtype(x)=="U",0,upper(x:cName)==alltrim(cObjName))})	
		if nObjPos > 0	
			oTempObj := oDlg:oWnd:aControls[nObjPos]
		endif
	endif

return oTempObj 


Function FsUpGetPnlByName(oWizard,cPnlName)
	local oTmpPnl := nil
	local nObjPos	:=	ascan(oWizard:oMPanel,{|x| if(valtype(x)=="U",0,upper(x:cName)==alltrim(cPnlName))})

	if nObjPos > 0
		oTmpPnl := oWizard:oMPanel[nObjPos]
	endif

return oTmpPnl 


/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³getObjValu| Autor ³ Alexandre Silva       ³ Data ³21.08.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Retorna o valor de um objeto.recebendo com parametro o nome  ³±±
±±³          ³da tela que ele esta contido e seu nome.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto que conteo o valor.      				       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1=Valor de retorno do objeto                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FsUpObjValue(oObjeto)
	local xRetorno := nil
	
	if valtype(oObjeto) == "O"
		xRetorno :=	Eval(oObjeto:bSetGet)
	endif
	
return xRetorno


/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o 	  FsUpSetObj| Autor ³ Alexandre Silva       ³ Data ³30.07.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Retorna o nome de um objeto recebendo com parametro o nome   ³±±
±±³          ³da tela que ele esta contido e seu nome.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto para alterar o valor					       ³±±
±±³          ³ExpX2: Valor para alteracao                                  ³±±
±±³          ³ExpL3: Indica se deve ser executado o metodo de change       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FsUpSetObjVal(oObjeto,xValue,lDoChanged,lDoValid)
	default lDoChanged	:= .f.
	default lDoValid 	:= .f.
	
	if valtype(oObjeto) == "O"
		Eval(oObjeto:bSetGet,xValue)
		if lDoChanged
			Eval(oObjeto:bChange)
		endif
		if lDoValid
			Eval(oObjeto:bValid)
		endif
	endif
		
	return .t.
	
	
/*/±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FsUpLoadWs³ Autor ³Alexandre Silva        ³ Data ³15.10.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Cria o objeto do ws para utilizacao do Fast StartUP          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FsUpLoadWs                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FsUpLoadWs()
	local aArea    	:=	GetArea()
	local aAreaSM0 	:=	SM0->(GetArea())
	local oWs      	:=	WSMsFastStartModel():New()
	local lOk      	:=	.F.
	local nX       	:=	0
	local oCompany	:=	nil
//	oWs:_URL 	   := "http://bi-alexandre112:8913/ws/msfaststartmodel.apw"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o handshake com a Microsiga                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:oWSCOMPANIES:oWSCOMPANY := MsFastStartModel_ARRAYOFCOMPANYVIEW():New()
	oWS:oWSCOMPANIES:oWSCOMPANY:oWSCOMPANYVIEW := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega as empresas do cliente                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SM0")
	dbGotop()
	oCompany	:= oWS:oWSCOMPANIES:oWSCOMPANY:oWSCOMPANYVIEW
	While !Eof() 
	
		nX++
		aadd(oWS:oWSCOMPANIES:oWSCOMPANY:oWSCOMPANYVIEW,MsFastStartModel_COMPANYVIEW():New())
		oCompany[nX]:cCode        := SM0->M0_CODIGO
		oCompany[nX]:cBranch      := SM0->M0_CODFIL
		oCompany[nX]:cFederalId   := SM0->M0_CGC
		oCompany[nX]:cName        := SM0->M0_NOMECOM
		oCompany[nX]:cNickName    := SM0->M0_NOME+"/"+SM0->M0_FILIAL
		oCompany[nX]:cStateID     := SM0->M0_ESTCOB
		oCompany[nX]:oWSAddresses := MsFastStartModel_ARRAYOFADDRESSVIEW():New()
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW := {}
		aadd(oCompany[nX]:oWSAddresses:oWSADDRESSVIEW,MsFastStartModel_ADDRESSVIEW():New())
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cTypeOfAddress := "1"
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cAddress       := FisGetEnd(SM0->M0_ENDCOB)[1]
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cAddressNumber := Str(FisGetEnd(SM0->M0_ENDCOB)[2],10)
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cDistrict      := SM0->M0_CIDCOB
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cState         := SM0->M0_ESTCOB
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cZipCode       := SM0->M0_CEPCOB
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[1]:cZone          := SM0->M0_BAIRCOB
		aadd(oCompany[nX]:oWSAddresses:oWSADDRESSVIEW,MsFastStartModel_ADDRESSVIEW():New())
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cTypeOfAddress := "2"
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cAddress       := FisGetEnd(SM0->M0_ENDENT)[1]
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cAddressNumber := Str(FisGetEnd(SM0->M0_ENDENT)[2],10)
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cDistrict      := SM0->M0_CIDENT
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cState         := SM0->M0_ESTENT
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cZipCode       := SM0->M0_CEPENT
		oCompany[nX]:oWSAddresses:oWSADDRESSVIEW[2]:cZone          := SM0->M0_BAIRENT
		oCompany[nX]:oWSPhones := MsFastStartModel_ARRAYOFPHONEVIEW():New()
		oCompany[nX]:oWSPhones:oWsPhoneView := {}		
		aadd(oCompany[nX]:oWSPhones:oWSPhoneView,MsFastStartModel_PHONEVIEW():New())
		oCompany[nX]:oWSPhones:oWSPhoneView[1]:cTypeOfPhone      := "1"
		oCompany[nX]:oWSPhones:oWSPhoneView[1]:cPhoneNumber      := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
		oCompany[nX]:oWSPhones:oWSPhoneView[1]:cLocalAreaCode    := AllTrim(Str(FisGetTel(SM0->M0_TEL)[2],15))
		oCompany[nX]:oWSPhones:oWSPhoneView[1]:cCountryAreaCode  := AllTrim(Str(FisGetTel(SM0->M0_TEL)[1],15))
		aadd(oCompany[nX]:oWSPhones:oWSPhoneView,MsFastStartModel_PHONEVIEW():New())
		oCompany[nX]:oWSPhones:oWSPhoneView[2]:cTypeOfPhone      := "2"
		oCompany[nX]:oWSPhones:oWSPhoneView[2]:cPhoneNumber      := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
		oCompany[nX]:oWSPhones:oWSPhoneView[2]:cLocalAreaCode    := AllTrim(Str(FisGetTel(SM0->M0_FAX)[2],15))
		oCompany[nX]:oWSPhones:oWSPhoneView[2]:cCountryAreaCode  := AllTrim(Str(FisGetTel(SM0->M0_FAX)[1],15))
	
		dbSelectArea("SM0")
		dbSkip()
	EndDo

	RestArea(aAreaSM0)
	RestArea(aArea)
	
Return 	oWs