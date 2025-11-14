#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
//Static oExeculte
Static __PATHGravada := "\nfe\gravadas\"
Static aContrib
Static oFWFormCreate
Static __lDebugMode := .F.
//Static __cEntidade 
Main Function TSTDIGITA()
__lDebugMode  := .t.                                                  
TSM_InitDig()
TSM_DIGITA(,,"DEBUG",,,,"DEBUG")
REturn 

Function TSM_InitDig(oApp)
Local cError := ""
Local cWarning := ""
Local oParsedXML                      
Local cFileName := "\layout\nfe_rc2.xml"

//Local cFileName  := "\nfe\FirstNFE.xml"
//Local oFWFormCreate
Public cUserName:=""
Public help := .f.     
Public nModulo := 1
PUBLIC dDataBase := CToD("01/01/09")
SET EPOCH TO 1950         
//Abre as tabelas de lookup
//NFE_CHKFILE()
MakeDir("\nfe")
MakeDir("\nfe\totvLayout\")
MakeDir("\nfe\gravadas\")  
MakeDir("\nfe\db\")

TSM_OPENTABLES()

If oFWFormCreate == Nil
	CursorWait()
	oParsedXML := XmlParserFile( cFileName, "_", @cError, @cWarning )		
	CursorArrow()
	If Empty(cError) .And. Empty(cWarning )
		oFWFormCreate := FWFormCreate():New()
		CursorWait()
		oFWFormCreate:Deserializer(oParsedXML)		
		CursorArrow()
	Endif
	
Endif	
RETURN


Function TSM_DIGITA(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt)
//Local oExeculte
Local oView
Local cUserLogin := Iif (!__lDebugMode,oAPP:cUserLogin,"DEBUG")
Local bOk := {|oModel| TSM_PROCDIG(oModel,oExeculte,oView,cURL,cIdEnt,__PATHGravada,cUserLogin,oPanel,lLoad)}
Local _oJanela
Local aCNPJs := {{cCNPJEnt}}                    
Local oExeculte := FWMVCEngineExeculte():New(oFWFormCreate)
Local aEnableBottons := {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.F.,Nil},{.F.,Nil},{.T.,"Valida e Salva a Nota"},{.T.,"Fecha a digitação"}}
Local bAction  
Local oFWMVCWindow 
Local nHeight      
Local nWidth
Local lLoad :=.F.
If Empty(cIEEnt) .Or. Empty(cCNPJEnt)
	MsgStop("Nenhuma entidade selecionada.")
	Return
Endif 
__SetMVCLookUp(.T.)                           
//Set o Bloco que será utilizado pela FWLookUP para se determnar qual consulta usar
__SetMVCFillStruct({|cKey|SmallLookUP(cKey)}) 
__SetMVCRetFields ({|cKey|SmallReturnLookUp(cKey,oView)}) 
aContrib := BuscaContr(cURL,aCNPJs,cIEEnt,cUFEnt,Nil,.T.)

SetSkinDefault()                                
//__cEntidade := cCNPJEnt

/*oPanel:nHEIGHT := 340*2
oPanel:NWIDTH  := 1000*/
If !__lDebugMode
	oApp:oMainWnd:ReadClientCoors()
	If (!Empty(aContrib[1]))
//		oApp:setCenterMessage("Cnpj: " + aContrib[1][1] + " - Razão Social: " + aContrib[1][5])
		oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+aContrib[1][1]+" -- Razão Social: "+aContrib[1][5])
	Else
		oApp:setCenterMessage("")
	Endif                             
	
	nHeight := oApp:oMainWnd:NCLIENTHEIGHT
	nWidth  := oApp:oMainWnd:NCLIENTWIDTH
Else
	nHeight := 750
	nWidth  := 1000
Endif	
nWndTop := 220
nWndLeft := 15
//DEFINE MSDIALOG _oJanela TITLE "Digitacao" FROM nWndTop,nWndLeft TO oApp:oMainWnd:NCLIENTHEIGHT -30,oApp:oMainWnd:NCLIENTWIDTH -nWndLeft STYLE nOR(268435456,2147483648) PIXEL
//	oPanel:SetCSS("")
	oView := oExeculte:BuildView()	
//	oView:oModel:LoadXMLData("\nfe\FirstNFE.xml")
	oView:SetUseCursor(.F.)
	oView:EnableControlBar(.T.)
	oView:SetOperation(3)
//	oView:SetOwner(_oJanela,.T.)
	oView:addUserButton("Nova","bmpincluir",{|oView|NovaNFE(oView)})
	oView:addUserButton("Carregar","BTNOPEN",{|oView|LoadNFE(oView),lLoad:=.T.})
	oView:addUserButton("Comple. NFE","pcocube",{|oView|TSM_CMPNFE(oView,oExeculte)})
//	oView:addUserButton("INUTILIZAÇÃO","PMSINFO",{|oView|TSM_Inut(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt)})
	
	oView:AddIncrementField("H01","H02")	
//	oView:setPrePareLookUP({||SmallLookUP()})
//	oView:Activate()//,Iif (File("\nfe\FirstNFE.xml"),"\nfe\FirstNFE.xml",Nil))

	If !Empty(aContrib)
		//TODO: Verificar como saber qual foi seleciona, se tiver mais do que 1
		
	Endif
//  oView:MakeControlBar(bOk,.F.)  
If !__lDebugMode
	bAction := {||FillEmitente(,oView,aContrib[1])}
Else
	bAction := {||.t.}
Endif
oFWMVCWindow := FWMVCWindow():New()
				oFWMVCWindow:setView(oView)
				If !__lDebugMode
					oView:oModel:SetActivate({|oModel|FillEmitente(oModel,oView,aContrib[1])})
				Endif
				oFWMVCWindow:setPos(nWndTop,nWndLeft )
				oFWMVCWindow:setSize( nHeight -30,nWidth-nWndLeft )
				oFWMVCWindow:SetTitle("")	
				oFWMVCWindow:SetStyle(nOR(268435456,2147483648) )
				oFWMVCWindow:Show(bAction,bOk,aEnableBottons)	  
//				oView:ClearPanel()
				oView:DeActivate()			
//ACTIVATE MSDIALOG _oJanela ON INIT(	oView:MakeControlBar(bOk,.T.,aEnableBottons))

__FWGridFree()       
__ClearFWLookUp()
oView := Nil
	//oView:Refresh()
RETURN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche as informações do emitente com as informaços,³
//³ja disponiveis                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function FillEmitente(oModel,oView,aInfo)
Local nX   
Local lView  := .t.
Local nQtd
Local lRet   := .T.
Local aKeys := {  {"C02"	, 1,"CNPJ"},; //
			{"C02a" , 2,"CPF"},; //CPF
			{"C03" 	, 5,"RAZAO SOCIAL"},; //RAZAO SOCIAL
			{"C17" 	, 3,"IE"},; //IE
			{"C19" 	, 4,"IM"},; //IM
			{"C04" 	, 6,"Fantasia"},; //
			{"C06" 	, 7,"Endereço"},; //Endereco
			{"C07" 	, 8,"Numero"},; //Numero
			{"C08" 	, 9,"Complemento"},; //Complemento
			{"C09" 	, 10,"Bairro"},; //Bairro
			{"C10" 	, 12,"Cod Municipio"},; //Cod Municipio
			{"C11" 	, 11,"Nome Municipuo"},; //Nome Municipuo
			{"C12" 	, 13,"UF"},; //UF            
			{"C13" 	, 14,"CEP"},; //CEP            
			{"C14" 	, 24,"COD Pais"},; //COD Pais
			{"C16" 	, 18,"Telefone"},; //Telefone
			{"B12"  , 12, "Código do município de ocorrencia do fato gerador"},;
			{"B10a" , 0 , "Hora Saída/Entrada mercadoria",Time()}}
//			{"E18" 	, 25}} //Suframa

			
//Traz o model onde esta os emitente - Obs: A01, olhar layout
If oModel == Nil
	oModel := oView:GetModel("A01")
Else
	oModel := oModel:GetModel("A01")
	lView := .F.
Endif          
nQtd := Len (aKeys)
For nX := 1 to nQtd
	If aKeys[nX][2]==0
		If !oModel:LoadValue(aKeys[nX][1],aKeys[nX][4])
			MsgStop("O campo " + aKeys[nX][3] + " está invalido no cadastro de Entidade, por favor verificar.")	
			lRet := .F.
			Exit
		Endif	
	Else
		If !oModel:LoadValue(aKeys[nX][1],Alltrim(aInfo[aKeys[nX][2]])) //CNPJ
			MsgStop("O campo " + aKeys[nX][3] + " está invalido no cadastro de Entidade, por favor verificar.")	
			lRet := .F.
			Exit
		Endif
	EndIf
Next nX
If lRet .And. lView
	oView:Refresh()
Endif  
Return lRet

Static Function LoadNFE(oView)
Local cFileName
Local cXML
cFileName	:= cGetFile("Arquivo XML |*.xml",;
				  "Selecione uma nota para Abrir",;
				  0,"SERVIDOR"+__PATHGravada,.T.,GETF_ONLYSERVER+GETF_NOCHANGEDIR, )
If !Empty(cFileName)         
	cXML := __Load(cFilename)
	oView:DeActivate(.T.)
	oView:Activate(,cXML)
	FillEmitente(,oView,aContrib[1])
Endif
RETURN

Function NovaNFE(oView,lAuto)
Local lRet    := .T.   
Default lAuto := .F.


If oView:oModel:lModify .And. !lAuto
	lRet := MsgYesNo("A nota fiscal Atual não foi salva, desejá realmente iniciar outra? Todos os dados informados dessa NFE serão Perdidos.")
Endif
If lRet
	oView:DeActivate(.T.)
	oView:Activate()
	FillEmitente(,oView,aContrib[1])
Endif          

//------------------------------------------------------------------------
// Funcao que monta um mini view para a digitacao do complementa da nota
//------------------------------------------------------------------------
Function TSM_CMPNFE(oViewPai,oExeculte)
Local oView          
Local oModel := oViewPai:oModel
Local oFWMVCWindow
Local bOk := {|oModel| TSM_VLDCMP(oModel,oView)}


oView := FWFormView():New(oViewPai)
oView:SetModel(oModel)

oExeculte:MakeChildrenView(oView,"B12A",15)
oExeculte:MakeChildrenView(oView,"B14",30)
oExeculte:MakeChildrenView(oView,"B20A",30)
oExeculte:MakeChildrenView(oView,"B20J",25)

oView:SetOperation(oModel:GetOPeration())

oFWMVCWindow := FWMVCWindow():New()
oFWMVCWindow:setView(oView)
oFWMVCWindow:SetCenterEd(.T.)
//oFWMVCWindow:SetOwner(oView:oOwner,.T.)
oFWMVCWindow:setPos(0,0 )
oFWMVCWindow:setSize(600,800)

oFWMVCWindow:SetTitle("Complemento da Nota")	
oFWMVCWindow:Show(,bOk)

RETURN

Function TSM_VLDCMP(oModel,oView)
//Local aErro             
lRet := oModel:VldData("B12A")
/*
If !lRet
	aErro :=oView:getValidMsg()
	FwHelpShow(aErro[1],aErro[2],aErro[3],aErro[4])  
Else
	oModel:CommitData()
Endif       */
oView:oOwner:End() //Exclusão fecha
RETURN .F.


//------------------------------------------------
Static Function __Load(cFilename)
Local cXML		 := ""
Local nHandle    := 0
Local nTamanho   := 0
nHandle := FOpen(cFilename)
If nHandle > 0
	nTamanho := Fseek(nHandle,0,FS_END)
	FSeek(nHandle,0,FS_SET)
	FRead(nHandle,@cXML,nTamanho)
	FClose(nHandle)
EndIf
Return(cXML)


Function ExistTrigger()
Return .F.

