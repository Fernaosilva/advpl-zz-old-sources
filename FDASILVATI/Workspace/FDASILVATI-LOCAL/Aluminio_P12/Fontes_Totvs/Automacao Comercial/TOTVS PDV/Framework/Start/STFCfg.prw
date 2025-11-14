#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "STPOS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "STFCFG.CH"

//STFCFG - carrega configuracoes globais no inicio do sistema

Static lMobilePDV := Nil			// Verifica se é PDV Mobile


// O protheus necessita ter ao menos uma função pública para que o fonte seja exibido na inspeção de fontes do RPO.
Function STFCFG() ; Return

//-------------------------------------------------------------------
/*/{Protheus.doc} STFConfAmb
Classe de Inicialização do Sistema, carrega configuracoes
@param   	
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Self  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Class STFConfAmb

	Data lMultCoin
	Data lPafEcf
	Data lUseECF
	Data lUsesNotFiscal
	Data lTEFMex
	Data lConfCash 
	Data lEcfArg
	Data lImpExtChq
	Data lCredDF
	Data lSaveCmdFch
	Data lCanChoose
	Data lFiCanCancel
	Data lCanActSale
	Data lVldCanLastSale
	Data lseDocChoose
	Data lGlobFact
	Data lCtrlFol
	Data cRFDShowObs
	Data cRFDObrigat	
	Data lRuleDiscShow
	Data lSugRuleDisc
	Data nVlrRngSugRD
	Data cCtrlDesc
	Data lUsaDisplay
	Data lUsaTef
	Data lOnlyMenuFiscal
	Data lUseSAT
	Data lMobile
	Data cIntegration
	Data lNFCETSS
	Data cTypeOperation	
	Data lSaveOrc 
	
	Data cMobNFCETSS	
	Method New()				//Construtor
	Method LoadConfig()		//Carrega configuracoes gerais

EndClass


//-------------------------------------------------------------------
/*/{Protheus.doc} STFConfAmb
Metodo construtor
@param   	
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Self 
@obs     
@sample
/*/
//-------------------------------------------------------------------
Method New() Class STFConfAmb
Return Self


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadConfig
Carrega as configuracoes 
@param   	
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Self
@obs     
@sample
/*/
//-------------------------------------------------------------------
Method LoadConfig() Class STFConfAmb

// Versao Mobile verifica numero da estacao 
// no smartclient.ini ex: estacao=002
If STFIsMobile()		
	cEstacao := AllTrim(GetPvProfString("config","estacao","", "SMARTCLIENT.INI" )) 
	If !Empty(cEstacao)
		cEstacao := StrZero( Val(cEstacao), TamSX3("LG_CODIGO")[1] )
	EndIf	 
EndIf

// Trabalha com multimoeda
Self:lMultCoin := cPaisLoc <> "BRA"

// Configuracao para a NFC-e
If  IIF(STFGetStation("NFCE") == Nil,.F.,STFGetStation("NFCE")) 
	Self:lUseECF := .F.
Else
	// Trabalha com Impressora Fiscal ECF
	Self:lUseECF := STFProFile(3)[1] 
EndIf

//Configuração para SAT
If Iif(STFGetStation("USESAT") == NIL, .F., STFGetStation("USESAT"))
    Self:lUseECF := .F.
EndIf

//Salva venda como orcamento 
If SuperGetMv("MV_LJSVORC",,0) > 0
	Self:lSaveOrc := .T.
	//Orcamento Sempre considera nao fiscal
	Self:lUseECF 	:= .F.  
Else
	Self:lSaveOrc := .F.
EndIf

// Trabalha com Impressora nao Fiscal
Self:lUsesNotFiscal := STWVldEcfPtg()

// Trabalha com PAFECF 
Self:lPafEcf := STBIsPAF()

// Trabalha com TEF do Mexico
Self:lTEFMex := cPaisLoc == "MEX"

// Trabalha com conferencia de caixa
Self:lConfCash := SuperGetMV( "MV_LJCONFF",,.F. )

// Trabalha com ECF da argentina
Self:lEcfArg := cPaisLoc == "ARG"

// Trabalha com impressao extensa do cheque
Self:lImpExtChq := cPaisLoc <> "BRA"

// Trabalha com programa de credito para DF
Self:lCredDF := cPaisLoc $ "BRA" .AND. SM0->M0_ESTCOB $ "DF"		

// Trabalha com armazenamento do comando de fechamento
Self:lSaveCmdFch := cPaisLoc $ "EUA|POR"	

// Verifica se pode escolher a venda a ser cancelada
Self:lCanChoose := cPaisLoc <> "BRA"
	
// Verifica se pode cancelar vendas ja finalizadas
Self:lFiCanCancel := cPaisLoc $ "CHI|COL"	
	
// Verifica se pode cancelar venda atual em andamento
Self:lCanActSale := cPaisLoc $ "CHI|COL"	

// Valida se pode cancelar somente a ultima venda
Self:lVldCanLastSale := cPaisLoc == "BRA"	

// Verifica se escolhe venda a ser Cancelada a Partir do doc
Self:lseDocChoose := cPaisLoc == "MEX"

// Valida se faz verificacao de factura global
Self:lGlobFact := cPaisLoc == "MEX"

// Trabalha com controle de formularios
Self:lCtrlFol := SuperGetMv("MV_CTRLFOL",,.F.) .AND. cPaisLoc $ "CHI|COL"

// Motivo de desconto Exibe observação na interface 
// "N" - Não Aparece	"B" - Aparece e é obrigatório	"P" - Aparece e é opcional
Self:cRFDShowObs := "N"

// Motivo de desconto Exibe observação na interface obrigatoriamente
// "N" - Não Aparece	"B" - Aparece e é obrigatório	"P" - Aparece e é opcional
Self:cRFDObrigat := "B"	

// Mostra regras de descontos aplicadas
Self:lRuleDiscShow := .T.

// Exibe sugestao de regra de desconto
Self:lSugRuleDisc := .F.

// Valor do range para exibicao da sugestao de regra de desconto
Self:nVlrRngSugRD := 50 

// Fazer Facilitador para configuração se usa desconto via usuário, via regra ou ambos
// "U" - Usuário	"R" - Regra de Desconto	"A" - Ambos
Self:cCtrlDesc := SuperGetMV("MV_LJCFDES",.T.,"A")

// Verifica se a estacao possui Display
Self:lUsaDisplay 	:= !Empty(STFGetStation("DISPLAY")) 	

// Verifica se usa TEF 
Self:lUsaTef 	:= STFProFile(2,,,,,.T.)[1]

// Verifica se habilita somente o menu fiscal na tela
// Padrao sempre falso, alterado na entrado do sistema 
Self:lOnlyMenuFiscal 	:= .F.
                           
// Verifica se utiliza SAT 
If (SLG->(FieldPos("LG_USESAT")))>0
	Self:lUseSAT 	:= IIF(STFGetStation("USESAT") == Nil,.F.,STFGetStation("USESAT"))
Else
	Self:lUseSAT 	:= .F.
Endif

//Utilização do PDV atraves de dispositivos Móveis
Self:lMobile := STFIsMobile()

If !Self:lMobile
	Self:cMobNFCETSS := "0" //Sem NFCE TSS Mobile
Else
	Self:cMobNFCETSS := STFMobTSS()
EndIf

// Usa NFC-e com TSS
Self:lNFCETSS := !Self:lMobile .OR. (Self:cMobNFCETSS == "1" .OR. Self:cMobNFCETSS == "9")

// Define o tipo de integração usada DEFAULT = "Protheus" 
Self:cIntegration := STFCfgIntegration()

//Tipos de Transacao: "VENDA|TROCADEVOLUCAO|DEMONSTRACAO|"	
Self:cTypeOperation := STFTypeOperation() //Seta o mode de operacao 


Return Self


//-------------------------------------------------------------------
/*/{Protheus.doc} STFIsFrs
Verifica se está integrando com o FIRST
@param 
@author  Varejo
@version P11.8
@since   16/04/2015
@return  STFIsMobile()
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFIsFrs() //Se integra com first
Local cIntegration := Upper(SuperGetMv("MV_LJRETIN", .F.,  "DEFAULT")) //Parâmetro que indica a integração com retaguarda
Local lRet := .F. //Retorno da rotina


If Empty(cIntegration)
	cIntegration := "DEFAULT"
EndIf

lRet := cIntegration == "FIRST"

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STFCfgIntegration
Verifica se está integrando com o FIRST ou com a RMS
@param 
@author  Varejo
@version P11.8
@since   16/04/2015
@return  cIntegration
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFCfgIntegration()

Local cIntegration := "DEFAULT"  // Nome da integração "DEFAULT" = Protheus

	Do Case
	
		Case STFIsFrs() 
			cIntegration := "FIRST"
			
		Case SuperGetMv("MV_LJRMS",,.F.)
			cIntegration := "RMS"
				
		Otherwise
			cIntegration := "DEFAULT"	// Protheus Padrão
			
	EndCase

Return cIntegration


//-------------------------------------------------------------------
/*/{Protheus.doc} STFIsMobile
Verifica a informação do Mobile
@param 
@author  Varejo
@version P11.8
@since   16/04/2015
@return  STFGetMobile()
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFIsMobile()

Local aInfoRmt := {}			// Informações do remote
Local lMobile := .F.		// Verificação do mobile

If STFGetMobile() = Nil

	If !IsBlind()
		If FindFunction("GetRmtInfo")
			aInfoRmt := &("GetRmtInfo()")
		EndIf	
		
		If ValType(aInfoRmt) == "A" .AND. Len(aInfoRmt) >= 2
			lMobile :=	(Upper(aInfoRmt[2]) == "ANDROID"       	)	.OR. ; //Android
						(Upper(aInfoRmt[2]) == "WINDOWS RUNTIME"	) 	.OR. ;	//Windowns Mobile
						(Upper(aInfoRmt[2]) == "IPHONEOS"	)   		// IOS Mobile
		EndIf
	Else
		lMobile := ISFly01()
	EndIf
	
	//Temporario. 
	//Usado apenas para testes no Windows onde nao se tem aparelho mobile disponivel
	lMobile := lMobile .OR. AllTrim(GetSrvProfString("PDVMOBILE","0")) == "1" 

	STFSetMobile(lMobile)

Else 
	lMobile := STFGetMobile()
EndIf

Return lMobile


//-------------------------------------------------------------------
/*/{Protheus.doc} STFGetMobile
Retorna a flag se for Mobile
@param
@author  Varejo
@version P11.8
@since   16/04/2015
@return  lMobilePDV
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFGetMobile()

Return lMobilePDV


//-------------------------------------------------------------------
/*/{Protheus.doc} STFSetMobile
Atribui a flag se for Mobile
@param   lValue
@author  Varejo
@version P11.8
@since   16/04/2015
@return  lMobilePDV
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFSetMobile(lValue)

Default lValue := .F.

lMobilePDV := lValue

Return lMobilePDV


//-------------------------------------------------------------------	
/*/{Protheus.doc} STFIniMobile
Faz alteracoes nos ini do PDV mobile

@param 
@author  Varejo
@version P11.8
@since   13/05/2015
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Main Function STFIniMobile()

Local oButton1			:= Nil			//Botao 
Local oButton2			:= Nil			//Botao 
Local oButton3			:= Nil			//Botao 
Local oSay1				:= Nil			//Say 
Local oSay2				:= Nil			//Say
Local oSay3				:= Nil			//Say 
Local oSay4				:= Nil			//Say 
Local oSay5				:= Nil			//Say 
Local oSay6				:= Nil			//Say 
Local oDlg					:= Nil			//Dialog Principal			
Local lHideParams 		:= AllTrim(GetPvProfString("config","HideParamsForm","", "SMARTCLIENT.INI" )) == "1" //Esconde parametros
Local lLaunchAsServer 	:= AllTrim(GetPvProfString("Local","LaunchAsServer","", "SMARTCLIENT.INI" ) ) == "1" //Executa server
Local lLogMessage 		:= AllTrim(GetPvProfString("General","LogMessages","",GetAdv97()) ) == "1"			 //habilita log de mensagem
Local lLicenseServer 	:= AllTrim(GetPvProfString("LicenseServer","enable","",GetAdv97()) ) == "1"          //Licence
Local serverLcClient		:= AllTrim(GetPvProfString("LicenseClient","server","",GetAdv97()) )					 //Licence	
Local portLcClient		:= AllTrim(GetPvProfString("LicenseClient","port","",GetAdv97()) )						 //Licence

Local bBlock1 := {|| WritePProString("config"		,"HideParamsForm"	,IIF(lHideParams		,"0","1"),"SMARTCLIENT.INI" ), lHideParams:=!lHideParams }//Bloco de Codigo 
Local bBlock2 := {|| WritePProString("Local"	,"LaunchAsServer"	,IIF(lLaunchAsServer	,"0","1"),"SMARTCLIENT.INI" ), lLaunchAsServer:=!lLaunchAsServer }//Bloco de Codigo
Local bBlock3 := {|| WritePProString("General"	,"LogMessage"		,IIF(lLogMessage		,"0","1"),GetAdv97() ), lLogMessage:=!lLogMessage }//Bloco de Codigo
Local bBlock4 := {|| WritePProString("LicenseServer"	,"enable"		,IIF(lLicenseServer		,"0","1"),GetAdv97() ), lLicenseServer:=!lLicenseServer }//Bloco de Codigo


DEFINE MSDIALOG oDlg TITLE "TOTVS FATCLIENT" FROM 000, 000  TO 500, 300 COLORS 0, 16777215 PIXEL //"TOTVS FATCLIENT"

@ 020, 009 BUTTON oButton1 PROMPT "On/Off" SIZE 062, 022 OF oDlg ACTION Eval(bBlock1) PIXEL //"On/Off"
@ 075, 009 BUTTON oButton2 PROMPT "On/Off" SIZE 062, 022 OF oDlg ACTION Eval(bBlock2) PIXEL //"On/Off"
@ 120, 009 BUTTON oButton3 PROMPT "On/Off" SIZE 062, 022 OF oDlg ACTION Eval(bBlock3) PIXEL //"On/Off"
@ 165, 009 BUTTON oButton4 PROMPT "On/Off" SIZE 062, 022 OF oDlg ACTION Eval(bBlock4) PIXEL //"On/Off"

@ 020, 081 SAY oSay1 PROMPT IIF(lHideParams,"On","Off") SIZE 062, 022 OF oDlg COLORS 0, 16777215 PIXEL //"On/Off"
@ 075, 080 SAY oSay2 PROMPT IIF(lLaunchAsServer,"On","Off") SIZE 062, 022 OF oDlg COLORS 0, 16777215 PIXEL //"On/Off"
@ 130, 080 SAY oSay3 PROMPT IIF(lLogMessage,"On","Off") SIZE 062, 022 OF oDlg COLORS 0, 16777215 PIXEL //"On/Off"
@ 185, 080 SAY oSay3 PROMPT IIF(lLicenseServer,"On","Off") SIZE 062, 022 OF oDlg COLORS 0, 16777215 PIXEL //"On/Off"

@ 005, 008 SAY oSay4 PROMPT "HideParamsForm" SIZE 136, 014 OF oDlg COLORS 0, 16777215 PIXEL
@ 060, 008 SAY oSay5 PROMPT "LaunchAsServer" SIZE 136, 014 OF oDlg COLORS 0, 16777215 PIXEL
@ 115, 008 SAY oSay6 PROMPT "LogMessage" SIZE 137, 014 OF oDlg COLORS 0, 16777215 PIXEL
@ 170, 008 SAY oSay6 PROMPT "LicenseServer" SIZE 137, 014 OF oDlg COLORS 0, 16777215 PIXEL


oButton1:SetCSS( POSCSS (GetClassName(oButton1), CSS_BTN_FOCAL )) 
oButton2:SetCSS( POSCSS (GetClassName(oButton2), CSS_BTN_FOCAL )) 
oButton3:SetCSS( POSCSS (GetClassName(oButton3), CSS_BTN_FOCAL ))
oButton4:SetCSS( POSCSS (GetClassName(oButton3), CSS_BTN_FOCAL )) 

ACTIVATE MSDIALOG oDlg CENTERED

Return Nil



//-------------------------------------------------------------------	
/*/{Protheus.doc} ISFly01
Retorna se está com a versão Fly ativa

@param 
@author  Varejo
@version P11.8
@since   13/05/2015
@return  Retorna se está com a versão Fly ativa
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Function ISFly01()

Local := lIsFly01 := .F. //Controla se é versão Fly01

lIsFly01 := GetSrvProfString("FLY01","0") == "1" 

Return lIsFly01


//-------------------------------------------------------------------	
/*/{Protheus.doc} STFTypeOperation
Retorna o tipo de operacao em uso, venda, troca demonstracao etc

@param 
@author  Varejo
@version P11.8
@since   13/05/2015
@return  Retorna a operacao em uso no momento
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Function STFTypeOperation()

Local cTypeOperation := "VENDA" //Tipos de operação "VENDA|TROCADEVOLUCAO|DEMONSTRACAO|"	


//Valida versao demostrativa
If UPPER(AllTrim(STFGetStation("LG_TIPTELA") )) == "D" // D = versao demostrativa
	cTypeOperation := "DEMONSTRACAO"

Else
	cTypeOperation := "VENDA"
EndIf	

Return cTypeOperation

//-------------------------------------------------------------------	
/*/{Protheus.doc} STFMobTSS
Retorna o tipo do Tipo do TSS, conforme a chave no appserver.ini
@author  Varejo
@version P11.8
@since   01/12/2016
@return  cTipo do TSS
0 - Inativo - Usa a lib da impressora não-fiscal
1 - Ativo - Usa o TSS somente on-line
9 - Demo - Usa o TSS offline
@obs     
@sample
/*/
//-------------------------------------------------------------------	

Function STFMobTSS()
Local cValor := "0" //Valor do Tipo do TSS
If AllTrim(SM0->M0_CGC) == "53113791000122" //So le a chave se for CNPJ Totvs
	cValor := GetSrvProfString("TSSMOBILE","0")
EndIf

Return AllTrim(cValor) 

//-------------------------------------------------------------------	
/*/{Protheus.doc} STFNoJobData
Retorna se não executa do Job/Rotina de Subida/Descida de dados automaticamente
@author  Varejo
@version P11.8
@since   01/12/2016
@return  0 - Executa o job/rotina automaticamente
		  1 - Não executa automaticamente
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Function STFNoJobData()
Local lRet := .F.
If AllTrim(SM0->M0_CGC) == "53113791000122" //So le a chave se for CNPJ Totvs 
	lRet := AllTrim(GetSrvProfString("NOLJJOBDATA","0")) == "1"
EndIf
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STFConfig
Realiza Configurações Gerais

@param   	
@author  	rafael.pessoa
@version 	P11.8
@since   	09/06/2015
@return  	Nil  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFConfig()

Local aRes				:= GetScreenRes()	// Recupera Resolução atual
Local nWidth			:= aRes[1]		// Largura 
Local nHeight			:= aRes[2]		// Altura 
Local oModal			:= Nil			//Dialog Modal
Local oContainer		:= Nil			//Container	
Local oPanel			:= Nil			//Painel
Local oFont 			:= TFont():New("Verdana",,014,,.T.,,,,,.F.,.F.)//Fontes
Local oGetNomeParam	:= Nil			// Obj Nome  Param
Local oGetValParam	:= Nil			// Obj Valor Param
Local oGetDescParam	:= Nil			// Obj Descricao Param
Local oSayNomeParam	:= Nil			// Obj Nome  Param
Local oSayValParam	:= Nil			// Obj Valor Param
Local oSayDescParam	:= Nil			// Obj Descricao Param
Local oButPesq	   	:= Nil			// Obj Descricao Param
Local cNomeParam		:= Space(10) 	//Nome do parametro
Local cValParam		:= Space(250)	//Nome do parametro
Local cDescParam		:= Space(150) 	//Nome do parametro	
Local nColL			:= 20			//Coluna Esquerda padrao
Local bFind			:= {||}		//Bloco do botao pesquisar

bFind			:= { || IIF( Empty(cNomeParam) , ;
							 (MsgStop(STR0001), cValParam := Space(250) , cDescParam	:= Space(150)  , oGetNomeParam:SetFocus() )  ,; //"Valor Inválido"
							  IIF(STFLoadSx6(cNomeParam , @cValParam , @cDescParam), oGetValParam:SetFocus() , MsgStop(STR0002) ))}//"Parâmetro não encontrado"

oModal := FWDialogModal():New()
	
oModal:SetBackground(.F.)
oModal:SetTitle(STR0003)//"Configurações de Parâmetros"
//Monta tela com 70% do tamanho Total
nWidth  := (nWidth/2)  * 0.7
nHeight := (nHeight/2) * 0.7

oModal:SetFreeArea(nWidth,nHeight)
oModal:createDialog()
oModal:createFormBar()

oPanel := oModal:getPanelMain()

oModal:AddButton( STR0004 + CRLF + STR0005 , {|| IIF( STFSetSx6(cNomeParam , cValParam  ) ,MSGINFO(STR0006) , ;//"Salvar" "Configurações"  "Configurações Salvas"
					 MsgStop(STR0007)) } , "", , .T., .F., .T., {||.T.} )//"Erro ao inserir informações no parâmetro"

oModal:addCloseButton({||oModal:Deactivate()}, STR0008 )//"Sair"

@ 20,nColL SAY oSayNomeParam PROMPT STR0009 SIZE 200,50  FONT oFont OF oPanel PIXEL //"Digite o nome do parâmetro"

//"Get Nome Parametro"
@ 40,nColL MSGET oGetNomeParam VAR cNomeParam SIZE 200 , 20 OF oPanel PIXEL PICTURE "@!" 
oGetNomeParam:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

//"Botao pesquisar"
oButPesq	:= TButton():New(	40,(nColL+5)+(oGetNomeParam:nWidth/2),"",oPanel, bFind ,20,20,,,,.T.,,,,)
oButPesq:SetCSS( POSCSS (GetClassName(oButPesq), CSS_BTN_LUPA ))

@ 70,nColL SAY oSayValParam PROMPT STR0010 SIZE 200,50  FONT oFont OF oPanel PIXEL //"Valor do parâmetro"

//"Get valor Parametro"
@ 90,nColL MSGET oGetValParam VAR cValParam SIZE 200 , 20 OF oPanel PIXEL
oGetValParam:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

@ 120,nColL SAY oSayDescParam PROMPT STR0011 SIZE 200,50  FONT oFont OF oPanel PIXEL //"Descrição do parâmetro"

//"MultGet Descricao Parametro"
oGetDescParam := TMultiget():Create(oPanel,{|u|if(Pcount()>0,cDescParam:=u,cDescParam)},140,nColL,200,50,,,,,,.T.,,,,,,.T.)
oGetDescParam:SetCSS( POSCSS(CSS_GET_FOCAL) ) 

oModal:Activate()

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} STFLoadSx6
Retorna informações do parametro

@param     cNomeParam Nome do Parametro
@param     cValParam  Valor do parametro retorna por referencia
@param   	cDescParam Descricao do parametro retorna por referencia
@author  	rafael.pessoa
@version 	P11.8
@since   	09/06/2015
@return  	Nil  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STFLoadSx6(cNomeParam , cValParam , cDescParam )

Local aArea := GetArea()		// Guarda area
Local lRet  := .F.  			// Retorno

Default cNomeParam := ""
Default cValParam  := "" //retorna por referencia
Default cDescParam := "" //retorna por referencia

DbSelectArea("SX6")
SX6->(DbSetOrder(1))
If SX6->(DbSeek(xFilial("SX6")+cNomeParam))
	cValParam  := SX6->X6_CONTEUD
	cDescParam := AllTrim(SX6->X6_DESCRIC) + AllTrim(SX6->X6_DESC1) + AllTrim(SX6->X6_DESC2)
	lRet  := .T.
EndIf

RestArea(aArea)
		
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STFSetSx6
Insere Valores do parametro

@param     cNomeParam Nome do Parametro
@param     cValParam  Valor do parametro 
@author  	rafael.pessoa
@version 	P11.8
@since   	09/06/2015
@return  	Nil  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STFSetSx6(cNomeParam , cValParam  )

Local aArea := GetArea()		// Guarda area
Local lRet  := .F.  			// Retorno

Default cNomeParam := ""
Default cValParam  := "" 

DbSelectArea("SX6")
SX6->(DbSetOrder(1))
If SX6->(DbSeek(xFilial("SX6")+cNomeParam))
	RecLock("SX6",.F.)
	REPLACE SX6->X6_CONTEUD WITH AllTrim(cValParam)
	SX6->(MsUnlock())	
	lRet  := .T. 
EndIf

RestArea(aArea)
		
Return lRet
