#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"  
#INCLUDE "STFSTART.CH"

Static oSTConfig := STFConfAmb():New()				// Objeto de Configuracoes gerais

//-------------------------------------------------------------------
/*/{Protheus.doc} STFStart
Inicialização do Sistema

@param   	
@author  Varejo
@version P11.8
@since   29/03/2012
@return  lRet				Retorna se inicializou com sucesso  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFStart()

Local lRet 				:= .T.				// Retorna se inicializou com sucesso
Local nRet				:= -1  
Local aRet				:= {}
Local aDados			:= {"23", space(SLG->(TamSx3("LG_CRO")[1])) } 
Local cCRO				:= ""
Local cCOO				:= ""
Local lEmptySale		:= .F.				// Caso haja um cupom aberto, porem nao haja nada gravado, evita a chamada do cancelamento de uma venda que nao existe.
Local lFiscal			:= .F.				// Usa impressora fiscal
Local lUsesNotFiscal	:= .F.				// Usa impresora nao fiscal   
Local lFinServ    		:= AliasIndic("MG8") .AND. SuperGetMV("MV_LJCSF",,.F.)	// Define se habilita o controle de servicos financeiros
Local lJobConPrd		:= (SuperGetMV("MV_LJAJCP",,"2") == "1")					//Atualizacao da variavel global da consulta de produto será realizada por JOB 1=Sim e 2=Nao
Local lUpData			:= FindFunction("STWUpData") //Verifica se existe a rotina de subida de dados
Local lDowndata			:= FindFunction("STWDownData") //Verifica se existe a rotina de descida de dados
Local lFirst			:= .F. //Integração com o First
Local lMobile			:= FindFunction("STFIsMobile") .AND. STFIsMobile() //Pdv Mobile?
Local lNFCETSS			:= .T. //Envio de NFCe por TSS
Local cIntegration		:= "" //Tipo da Integração
Local cMobNFCETSS := "0" //tipo do TSS NFCE
Local lNFCEPar		:= .F. //Cria os parametros da nfce
Local IsFly01			:= FindFunction("ISFly01") .AND. ISFly01()
Local lNoJobData		:= FindFunction("STFNoJobData") .AND. STFNoJobData()
Local lSaveOrc	    := IIF( ValType(STFGetCfg( "lSaveOrc" , .F. )) == "L" , STFGetCfg( "lSaveOrc" , .F. )  , .F. )   //Salva venda como orcamento 
Local lPOS          := FindFunction("STFIsPOS") .AND. STFIsPOS()  //TO DO: Colocar a regra de como identificar de está sendo executado Front ou POS

/*
	!!!!!!!!!!    ATENCAO      !!!!!!!!!!!!
	
	NAO RETIRAR O METODO oSTConfig:LoadConfig()	DO INICIO DA FUNCAO.
	ESTE METODO TER SEMPRE QUE SER CARREGADO NO INICIO	
	
	!!!!!!!!!!    ATENCAO      !!!!!!!!!!!!
*/

//Configura estação como mobile antes do oSTConfig:LoadConfig(), pois o LoadConfig utiliza essa configuração
If lMobile //Mobile sempre será NFC-e
	If FindFunction("STFMobTSS")
		cMobNFCETSS := STFMobTSS()
		lNFCEPar := (cMobNFCETSS == "1" .or. cMobNFCETSS == "9")
	EndIf

	 AjstSX6Mbl(lNFCEPar, IsFly01) //Cria o parâmetro da integração mobile
EndIf

//Desabilita a subida de dados 
lUpData := .F.

//Carrega as configuracoes globais logo no inicio
oSTConfig:LoadConfig()  // Carrega configuracoes gerais	 

//Faz validacoes importantes para o PDV
If FindFunction("STFVldCfg")
	STFVldCfg()
EndIf

// verifica a propriedade do objeto verdadeiro se MDI
If oApp:lMDI															
	MsgStop(STR0001)	//"O acesso a rotina atendimento na interface SIGAMDI não é permitido."
	Return .F.
EndIf

// Protege rotina para que seja usada apenas no SIGALOJA / Front Loja
If !AmIIn(12,23)
	Return .F.
EndIf

If !lPOS
    MsgStop(STR0039) //"Para utilização do TotvsPdv, adicione/altere o conteúdo da chave PosLight = 1 no AppServer.ini deste ambiente"      
    Return .F.
EndIf

lNFCETSS			:= STFGetCfg("lNFCETSS", .T.)
lNFCETSS := IIF(ValType(lNFCETSS)="U", .T., lNFCETSS)

If !lNFCETSS .AND. SL1->(FieldPos("L1_PRONFCE")) == 0
	STFMessage("STFStart", "STOP", STR0008) // "Para transmissão de NFCe direta pelo PDV, faz-se necessária a criação do campo L1_PRONFCE"
	STFShowMessage("STFStart")
	Return .F.

EndIf

If STFGetStation("NFCE") <> NIL .AND. STFGetStation("NFCE")
	AjustaSX5()	
EndIf

cIntegration := STFGetCfg("cIntegration", "DEFAULT")

If Valtype(cIntegration) <> "C"
	cIntegration := "DEFAULT"
EndIf   
lFirst := cIntegration  == "FIRST"

/*
	Versao Mobile abre telas especificas
*/
If lMobile .AND. !STFTypeOperation() == "DEMONSTRACAO"  .AND. lFirst
	
	//Valida se ja cadastrou a empresa
	If !STFVldCadEmp()
		STFCadEmp()//Abre cadastro de empresa		
		//Baixa informacoes na 1 vez q entra no sistema
		lDownData := .T.
	Else
		//Verifica se realizará a execução do download de dados
		lDownData := STDDwExc()		
	EndIf

EndIf

//Integração First 
If lFirst .AND. !STFTypeOperation() == "DEMONSTRACAO"  
	AjustaSX6()	
	//Execução da rotina de carga de dados
	If !lNoJobData .AND. lDowndata 	
		STFMobWizard()//Chama Wizard de Configurações 
		STFMessage("DonwData", "FWMSGRUN", STR0009, {|| STWDownData(  , , STFGetStat("CODIGO"),  5, .F. ) }) // "Executando carga de dados"
		STFShowMessage("DonwData")
	
	EndIf
	
	If !lNoJobData .AND.  lUpData
		STFMessage("UpData", "FWMSGRUN", STR0010, {|| STWUpData(  ,  , STFGetStat("CODIGO")) }) // "Executando subida de dados"
		STFShowMessage("UpData")
	
	EndIf
Endif

// Validacoes de usuario e estacao
If !STFVldUser(lMobile .AND. lFirst )
	Return .F.
EndIf


If STFGetCfg("lPafEcf")	.AND. Findfunction("LjGtIsPaf") .AND. !LjGtIsPaf()  .AND. !(Findfunction("LjEmitNFCe") .AND. LjEmitNFCe())
	Return  MsgStop( STR0007 + " [TOTVSPDV.exe]") //"Nos estados aonde é obrigatório o uso do PAF-ECF, o acesso deve ser realizado pelo executável homologado"
EndIf

//-------------------------------------------------------------------

// Permite o uso do sistema sem impressora fiscal 
lUsesNotFiscal := STFGetCfg("lUsesNotFiscal")

//Usa impressora fiscal
lFiscal := STFGetCfg("lUseECF")


If !lUsesNotFiscal

	//Abertura de Disposivitos
	lRet := STWOpenDevi() 

	If STFGetCfg("lUseECF") 
	
		If lRet
			STBNSrAval() 							//Verifica o numero de série
			aRet := STFFireEvent(	ProcName(0)	,;		// Nome do processo
										"STPrinterStatus",;																	// Nome do evento
										aDados )  
						
			If Len(aRet) > 0 .AND. aRet[1] == 0  .AND. Len(aDados) > 1  .AND. !Empty(aDados[2])
				//Verifica o numero de série
				cCRO := aDados[2]
						
			EndIf  
		 
			aDados := {space(20), nil}
		
			aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
		 													  "StGetReceipt"																,;		// Nome do evento
		 													  aDados )
			
			If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 0 .AND. !Empty(aDados[1])
				cCOO := PadL(AllTrim(aDados[1]), TamSX3("L1_DOC")[1])	
			EndIf
			
			If !Empty(cCRO) .AND. !Empty(cCOO) 
				STBSerieAlt( cCOO, cCRO  )
			EndIf
			
			//Grava no INI as configurações de Arredondamento do ECF
			If FindFunction("STBTaxDec")     
				STBTaxDec("1") // 1 = Grava no  ini , 2 = Recupera informacao do ini
			EndIf			
			
		Else
			
			//Se for PAf ECF e nao conseguiu abrir os perifericos
			//Abre a tela inical so com o menu fiscal
			If STFGetCfg("lPafEcf")
				//Seta o a configuracao para somente Menu fiscal
				STFSetCfg( "lOnlyMenuFiscal" , .T. )
				//Retorna .T. mesmo nao abrindo os perifericos
				lRet := .T.
			EndIf
			  
		EndIf
		/*
		Nao utiliza impressora nao fiscal
	*/
	Else	
		STBNSrAval() 	//Verifica o numero de série      
		//Carrega as configuracoes globais logo no inicio
		oSTConfig:LoadConfig()  // Carrega configuracoes gerais
	EndIf
EndIf

//Inicializa componentes da venda
If lRet

 	STDInitPBasket()			// Inicializa Cesta
	STFTotUpd()		   		// Inicializa Totalizador
	STWCurrency() 	  		// Define Moeda Corrente Padrão
	STWMRIniVal()				// Verificação Registro de Midia
	STBStartTax()				// Inicia Funções fiscais
	
	/* Limpa informacoes do objeto de Garantia Estendida */
	If FindFunction("STWItemGarEst")
		STWItemGarEst(3) //(1=Set - 2=Get - 3=Clear)
	EndIf

	/* Tratamento Servico Financeiro */
	If lFinServ
		STWItemFin(3) 			// Limpa informacoes do objeto de Serviços Financeiros (1=Set - 2=Get - 3=Clear)
	EndIf

EndIf

If lRet .AND. !lUsesNotFiscal .AND. !STFGetCfg( "lOnlyMenuFiscal" )

	
	If !STWRecoverySale( @lEmptySale )
		If !lEmptySale 
			/*/
				Verifica cupom aberto. Caso haja um cupom aberto que nao pode ser recuperado o mesmo sera cancelado.
			/*/	
			aRet := STFFireEvent( ProcName(0),"STPrinterStatus",{ "5" , "" } )
			If Len(aRet) > 0 .AND. ValType(aRet[1]) == "N" .AND. aRet[1] == 7 
				STWCancelSale( .T. )
			EndIf
		EndIf
		

		
		//Verifica se pode haver a
		//Se for mobile e não TSS 
		If lMobile .AND. !lSaveOrc .AND. !FwIsAdmin() 
		
			If !lNFCETSS
				//Verifica se tem uma nfce em aberto para cancelar
				/*/
					erifica se tem uma nfce em aberto para cancelar. Caso haja e não pode ser recuperada o mesma sera cancelado.
				/*/	
				aRet := STFFireEvent( ProcName(0),"STPrinterStatus",{ "5" , "" } )
				If Len(aRet) > 0 .AND. ValType(aRet[1]) == "N" .AND. aRet[1] == 7 
					//Cancela a nfce que ficou em aberto por um erro da dll		 
					STWNFCECanc(lNFCETSS)
				EndIf
			EndIf
			//Processamento de envio documentos off-line, cancelamentos e consutla de nfce
			If FindFunction("STWNFCESend")
				STWNFCESend(lNFCETSS)
			EndIf
		EndIf
		
	EndIf
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao logar como admin, verifica se existe carga do server, para ser baixada    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (RetCodUsr() <> "000000") .AND.  SuperGetMV("MV_LJILOLE",,"0") == "1" .And. FindFunction("LOJA1157EXPRESS")
	LOJA1157Express()
EndIf


If !SuperGetMV("MV_LJPESPC",,.F.)
	If lRet .AND. FindFunction("STDStartProd")
		If lJobConPrd
			StartJob("STDJobCPrd", GetEnvServer(), .F., cEmpAnt, cFilAnt)
		Else
			MsgRun ( STR0005, STR0006, { || STDStartProd() } ) // "Inicializando! Esse processo pode levar alguns minutos..." ### "Aguarde"
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STFGetCfg
Pega as configuracoes do parametro solicitado 
@param   	
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Self
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFGetCfg( cParam , xDefault )

Local uRet			:= Nil  // Parametro a ser retornado

Default cParam 		:= ""
Default xDefault 	:= Nil

If !Empty(cParam) .AND. Type("oSTConfig:" + cParam) <> "U"
	uRet := &( "oSTConfig:" + cParam )
EndIf

// tratamento para usar o valor default
If ValType(uRet) == "U" .AND. ValType(xDefault) <> "U"
	uRet := xDefault
EndIf

Return uRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STFSetCfg
Seta as configuracoes do parametro solicitado 
@param   	
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Self
@obs     Cuidado ao alterar esse conteudo pois o mesmo é refletido para todo sistema
@sample
/*/
//-------------------------------------------------------------------
Function STFSetCfg( cParam , uValue )

Local uRet 		:= Nil  // Parametro a ser retornado

Default cParam := ""
Default uValue := Nil

If !Empty(cParam) .AND. Type("oSTConfig:" + cParam) <> "U" .AND. ValType(uValue) <> "U"

	//Macroexecuta	
	&("oSTConfig:" + cParam) := uValue	
	
EndIf

Return uRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STFVldUser
Verifica diversas atributos para liberar o acesso a venda 
para o caixa que esta tentando entrar na rotina de venda
@param  lMobFrst - Usuário Mobile e First (default .f.) 	
@author  Varejo
@version P11.8
@since   07/05/2012
@return  Retorna se permiti abrir o sistema 
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STFVldUser(lMobFrst)

Local lRet 			:= .T.			//Retorno
Local aAreaSLF		:= {}             //WorkArea SLF
Local cStrAcesso		:= ""				//Acessos do Totvs PDV, exceto gaveta
Local lMobile			:= STFGetCfg("lMobile", .F.)	//Smart Client Mobile
Local aRet				:= {}  

lMobile := ValType(lMobile) == "L" .AND. lMobile  

Default lMobFrst := .F. 

// Se for administrador nao deixa fazer a venda 
If __cUserID == "000000"
	
	MsgInfo( STR0002			+; // O administrador nao podera efetuar vendas. Utilize a opcao
				STR0003 		+; // Senhas/Caixas no Menu Miscelanea para incluir um Caixa. Caso
				STR0004  	)  // ja exista um cadastrado, reentre no sistema com a senha de Caixa
	
	//Versao Mobile Adm pode entrar no sistema para configurar
	lRet := !lMobFrst .AND. lMobile 
	
EndIf

If lRet
	aRet := STFProFile( 3 )	//Valida se usuario eh caixa (SLF-3 - Usuario Caixa)
		
	If !aRet[1]
		MsgInfo( STR0035+SA6->A6_COD+STR0036 +Chr(13)+; 	//"Usuário logado [Caixa:" ## "] não possui permissão de Caixa."
				  STR0037+Chr(13)+;							//"Verifique na rotina de Caixas (LOJA120) a permissão para o acesso: Usuário Caixa."
				  STR0038)										//"(Totvs PDV não será iniciado)" 
		lRet := .F.
	EndIf
EndIf

// A ocorrencia 25 (ACS), verifica se o usuario 
// podera ou nao efetuar um Atendimento        
If lRet
	If !ChkPsw(25)
		lRet := .F.
	EndIf
EndIf


// Validacoes de estacao e caixa
If lRet

	xNumCaixa()
	DbSelectArea("SLF")
	DbSetOrder(1)
	If lMobFrst .AND. DbSeek(xFilial("SLF")+SA6->A6_COD)
		aAreaSLF := GetArea()
		cStrAcesso := LF_ACESSO
		

		
		If Empty(cStrAcesso) .OR. LF_DESCPER = 0 .OR. LF_DESCVAL = 0 .OR. LF_TOTDESP = 0 .OR. LF_TOTDESP = 0 .OR. LF_TOTDESV = 0 
	
			RecLock("SLF", .F.)
			
			cStrAcesso := replicate("S", SLF->(TamSX3("LF_ACESSO")[1]))
			
			cStrAcesso := Substr(cStrAcesso, 1,12) + space(1) + Substr(cStrAcesso, 14)
			
			Replace LF_ACESSO With cStrAcesso
			

			Replace LF_DESCPER With  Val(replicate("9", SLF->(TamSX3("LF_DESCPER"))[1]-1 ))/(10**SLF->(TamSX3("LF_DESCPER"))[2])
			
			Replace LF_TOTDESP With Val(replicate("9", SLF->(TamSX3("LF_TOTDESP"))[1]-1 ))/(10**SLF->(TamSX3("LF_TOTDESP"))[2])
			
			Replace LF_DESCVAL With  Val(replicate("9", SLF->(TamSX3("LF_DESCVAL"))[1]-1 ))/(10**SLF->(TamSX3("LF_DESCVAL"))[2])
			
			Replace LF_TOTDESV With  Val(replicate("9", SLF->(TamSX3("LF_DESCVAL"))[1]-1 ))/(10**SLF->(TamSX3("LF_DESCVAL"))[2])
			
			SLF->(MsUnLock())
			
			//Realimenta configurações
			oSTConfig:LoadConfig() 
	
		EndIf 

		

	ElseIf lMobFrst
		Help(" ",1,"NOESTACAO")
		lRet := .F.	
	EndIf

	If Empty(cEstacao)
		cEstacao := "001"
	EndIf
	
	DbSelectArea("SLG")
	If !DbSeek(xFilial("SLG")+cEstacao)
		
		lRet := .F.  
		
		If lMobile 
			// Usuario é Adm 
			If FwIsAdmin()
				lRet := .T.  
			Else					
				FWAlertInfo(STR0024)//"Estação não encontrada na base de dados verifique o smartclient.ini"
			EndIf	
		Else
			Help(" ",1,"NOESTACAO")
		EndIF	

	EndIf
	
EndIf	

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} AjstSX6Mbl
Criação de parâmetros se PDV for Mobile
@param   	
@author  Varejo
@version P11.8
@since   28/04/2015
@return   
@obs     
@sample
/*/
//-------------------------------------------------------------------

Static Function AjstSX6Mbl(lNFCePar, lIsFy01)
Local aArea := GetArea() //WorkArea
Local aEstu := {}			//Estrutura do Sx6
Local aSX6		:= {} //Parametros
Local nI		:= 0 //Contadora
Local nX		:= 0 //Contadora


Default lNFCePar := .F. //Cria os parametos da nfce tss
Default lIsFy01	:= .F. //Versao Fly01


aEstru := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

			 
///		   				X6_FIL,			X6_VAR	,X6_TIPO,	X6_DESCRIC		,				X6_DSCSPA		,			X6_DSCENG		,				X6_DESC1		,X6_DSCSPA1	,X6_DSCENG1	,X6_DESC2		,X6_DSCSPA2	,X6_DSCENG2 ,	X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJRETIN","C"	, STR0011,							STR0011,					STR0011,""				,""				,""				,""				,""				,""				,IIF(lIsFy01, "FIRST", "DEFAULT")		,""		,""		,"S"		,"S"}) //"Retaguarda da Integração"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJEMPPK","C"	, STR0012,							STR0012,					STR0012,""				,""				,""				,""				,""				,""				,"edWAil9NxzyzJb0IRbVIgQ=="		,""		,""		,"S"		,"S"}) //"Chave da Empresa Parceira - Daruma Migrate"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJEMPCK","C"	, STR0013,							 STR0013,					STR0013,""				,""				,""				,""				,""				,""				,""		,""		,""		,"S"		,"S"}) //"Chave da Empresa - Daruma Migrate"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_NFCEIDT","C"	, STR0018,							 STR0018,					STR0018,""				,""				,""				,""				,""				,""				,"000001"		,""		,""		,"S"		,"S"}) //"ID Token (SCS) fornecido ao Cliente pelo SEFAZ."
//PARA TESTES ESTE AMBIENTE É 3 DESENVOLVIMENTO, MAS DEVE SER CONFIGURADO COMO 1 - PRODUCAO  
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_AMBNFCE","C"	, STR0019,							STR0019,					STR0019,STR0020		,STR0020	    ,STR0020		,""				,""				,""				,"1"		,""		,""		,"S"		,"S"}) //"Define Ambiente 1=Produção,2=Homologação," "3=Desenvolvimento(Daruma Migrate)"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJNFCET","N"	, STR0021,							STR0021,					STR0021,""				,""				,""				,""				,""				,""				,"10"		,""		,""		,"S"		,"S"}) // "TimeOut(seg) do WebService NFCe TotvsApi"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJQTITE","N"	, STR0022,							STR0022,					STR0022,""				,""				,""				,""				,""				,""				,"9"		,""		,""		,"S"		,"S"}) //"Qtd inicial de itens na grid do TOTVS PDV"
If lNFCePar
	aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_NFCEURL","C"	, STR0025,		              STR0025,					STR0025,""				,""				,""				,""				,""				,""				,""			,""		,""		,"S"		,"S"}) //"Define Ambiente 1=Produção,2=Homologação," "3=Desenvolvimento(Daruma Migrate)"
	aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_NFCETOC ","C"	, STR0026,						STR0026,					STR0026,""				,""				,""				,""				,""				,""				,""			,""		,""		,"S"		,"S"}) // "TimeOut(seg) do WebService NFCe TotvsApi"
	aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_NFCEIDT ","C"	, STR0027 ,					STR0027,					STR0027,""				,""				,""				,""				,""				,""				,"000001"	,""		,""		,"S"		,"S"}) //"Qtd inicial de itens na grid do TOTVS PDV"
EndIf


aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJSVORC","N"		, STR0028 ,	 				STR0028,					STR0028 ,""				,""				,""			,""				,""				,""				,"0"		,""		,""		,"S"		,"S"}) //"Salva venda como Orcamento 0 DESLIG, 1 OFFLINE ,2 OFFLINE"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJPDVEN","L"		, STR0029 ,	 				STR0029,					STR0029 ,""				,""				,""			,""				,""				,""				,".F."		,""		,""		,"S"		,"S"}) //"Seleciona Vendedor"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJCMP"  ,"C"		, STR0030 ,	 				STR0030,					STR0030 ,""				,""				,""			,""				,""				,""				,""		,""		,""		,"S"		,"S"}) //"Campos da busca de produtos"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJILLTD","N"		, STR0031 ,	 				STR0031,					STR0031 ,STR0033			,STR0033		,STR0031	,""				,""				,""				,"240"		,"240"		,"240"		,"S"		,"S"})//"Intervalo de execução do Job de Descida de Dados " ### "STWDownData. Informar o intervalo em minutos."
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJILLTU","N"		, STR0032 ,	 				STR0032,					STR0032 ,STR0034			,STR0034		,STR0034	,""				,""				,""				,"5"		,"5"		,"5"		,"S"		,"S"})//"Intervalo de execução do Job de Subida de Dados "  ### "STWUpData. Informar o intervalo em minutos."



dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For nI := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[nI][1] + PadR(aSX6[nI][2],Len(SX6->X6_VAR))))		
		RecLock("SX6",.T.)
		For nX := 1 to Len(aEstru)
			If SX6->(FieldPos(aEstru[nx])) > 0
				SX6->&(aEstru[nX]) := aSX6[nI][nX]
			Endif
		Next nX
		dbCommit()		
		MsUnlock()
		LjGrvLog("AjstSX6Mbl", aSX6[nI][2])
	Endif 	

Next nI	

RestArea(aArea)


Return


//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX6
Criação de parâmetros se PDV for First
@param   	
@author  Varejo
@version P11.8
@since   28/04/2015
@return   
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function AjustaSX6()
Local aArea := GetArea() //WorkArea
Local aEstu := {} //Estrutura de Parâmetros
Local aSX6		:= {} //Parametros
Local nI		:= 0 //Contador
Local nX		:= 0 //Contador


aEstru := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

			 
///		   X6_FIL,X6_VAR	,X6_TIPO,X6_DESCRIC		,X6_DSCSPA		,X6_DSCENG		,X6_DESC1		,X6_DSCSPA1		,X6_DSCENG1		,X6_DESC2		,X6_DSCSPA2		,X6_DSCENG2 ,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJFRSET","C"	, STR0014,	STR0014,STR0014,""				,""				,""				,""				,""				,""				,""		,""		,""		,"S"		,"S"}) //"Token da Integração First"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJFRSEP","C"	, STR0015,STR0015,STR0015,""				,""				,""				,""				,""				,""				,""		,""		,""		,"S"		,"S"}) //"Codigo da Entidade PDV"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJFRSEF","C"	, STR0016,STR0016,STR0016,""				,""				,""				,""				,""				,""				,""		,""		,""		,"S"		,"S"}) //"Codigo da Entidade First"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJFRFIL","N"	, STR0017,STR0017,STR0017,""				,""				,""				,""				,""				,""				,"4"		,""		,""		,"S"		,"S"}) //"Tamanho do campo filial no First"
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJFILIN","C"	, STR0023,STR0023,STR0023,""				,""				,""				,""				,""				,""				,"01"		,""		,""		,"S"		,"S"}) //"Filial da Integração"



dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For nI := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[nI][1] + PadR(aSX6[nI][2],Len(SX6->X6_VAR))))
		RecLock("SX6",.T.)
		For nX := 1 to Len(aEstru)
			If SX6->(FieldPos(aEstru[nx])) > 0
				SX6->&(aEstru[nX]) := aSX6[nI][nX]
			Endif
		Next nX
		dbCommit()
		MsUnlock()
	Endif 	

Next nI	

RestArea(aArea)


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX5
Criação de tabelas para numeradores NFCe
@param   	
@author  Varejo
@version P11.8
@since   28/04/2015
@return   
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function AjustaSX5()
Local aArea := GetArea() //WorkArea
Local nTamTab   := Len( SX5->X5_TABELA) //Tabela
Local cSerie	 := SuperGetMv("MV_LJSERE5", .F., "SE5")	//Serie da Sangria/Suprimento de ECNF		
Local cSerieNF := STFGetStat("SERIE") //Serie da Estação
Local aSX5      := {} //Campos SX5
Local cAlias    := "" //Alias
Local nI        := 0 //Contador 1
Local nJ        := 0 //Contador
Local cNumIni   := StrZero(1, TamSx3("L1_DOC")[1]) //Numeração Inicial da Nota


aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

aAdd( aSX5, { ;
	Space(FWSIZEFILIAL())																	, ; //X5_FILIAL
	PadR('01',nTamTab)																	, ; //X5_TABELA
	cSerie																	, ; //X5_CHAVE
	cNumIni																	, ; //X5_DESCRI
	cNumIni																	, ; //X5_DESCSPA
	cNumIni																	} ) //X5_DESCENG
	
If !Empty(cSerieNF)
	aAdd( aSX5, { ;
		Space(FWSIZEFILIAL())																	, ; //X5_FILIAL
		PadR('01',nTamTab)																	, ; //X5_TABELA
		cSerieNF																	, ; //X5_CHAVE
		cNumIni																	, ; //X5_DESCRI
		cNumIni																	, ; //X5_DESCSPA
		cNumIni																	} ) //X5_DESCENG
EndIf

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )


	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		RecLock( "SX5", .T. )
		For nJ := 1 To Len( aSX5[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
			EndIf
		Next nJ
	
		MsUnLock()

	EndIf


Next nI

RestArea(aArea)
Return

