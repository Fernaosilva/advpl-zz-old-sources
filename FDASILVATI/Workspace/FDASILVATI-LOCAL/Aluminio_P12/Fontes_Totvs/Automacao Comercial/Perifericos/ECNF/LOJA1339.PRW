#INCLUDE "MSOBJECT.CH" 
#INCLUDE "DEFECF.CH"
#INCLUDE "AUTODEF.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "PROTHEUS.CH"
#Define _AUTORIZADA "0"
#Define _REJEITADA "1"
#Define _CANCELADA "2"
#Define _INUTILIZADA "3"
#Define _DENEGADA "4"
#Define _CONSULTA "5"
#Define _OUTROS "6"


Function LOJA1339 ; Return 	 // "dummy" function - Internal Use 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Classe    ≥LJANfDaruma      ∫Autor  ≥Vendas Clientes     ∫ Data ≥  05/05/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Classe abstrata, possui as funcoes comuns para todos os ECF'S do   ∫±±
±±∫			 ≥modelo LJANfDaruma											     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja / FrontLoja                                        		 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Class LJANfDaruma From LJAEcnf
	
	Data oFormasVen																//Formas da venda, objeto do tipo LJCFormasEcf
	Data aDeParaTags																//Tags De-Para (mobile)
	Data cNFCe_Num
	Data cNFCe_Serie
	Data cNFCe_Chave
	Data cNFCe_Prot
	Data cNFCe_Ret
	Data oFlagsFisc
	Data aNFCe_Info
	Data lAndroid
	Data lPrinterAtv
	Data cModelo
	Data lWinMobile
		
	Method New(oTotvsApi)														//Metodo construtor
	Method AbrirPorta(cPorta)													//Abre a porta serial para comunicacao com o ECF
	Method FechaPorta(cPorta)													//Fechar a porta serial	
   	Method InicVar()															//Inicializando variaveis
	Method ImpTextoNf(cTexto)
	Method StImp()
	Method CarregMsg()
	Method ImpCodeBar(cTipo,cTexto) 											//Imprime codigo de barras
	Method AbrirGavet()
	Method ImpBitMap(cArquivo)
	Method ConvParam(cTexto)
	Method CortaPapel()
	Method CarregTag()
	Method CrrNFCeInfo()
	Method NFCe_Inicializar()
	Method NFCe_Enviar(oXML , cDoc, cSerie, cChave, cProt)
	Method NFCe_Cancelar(cDoc, cSerie, cChave, cProt, cJust, lOnLine, lInutiliza )
	Method NFCe_StServico()
	Method NFCe_StNota()
	Method NFCe_RetInfo(cInfo)
	Method NFCe_Info(cInfo, cDefault)
	Method InfoEcf(cInfo)
	Method NFCe_OfWs(nTotNFCeOff, nTotCancOff)	
	Method NFCe_Cfg(cChave)
	Method NFCe_StCfg(cChave, cValor)
	Method CorrigRet(cTexto)
	Method NFCe_Imprimir(cXMLEnv, cXMLRec, cUrlQR, nColunas, nTpNFCE)
	Method NFCe_StatusImp(cInfo)
	Method NFCe_ConsInfo(cInfo, cTipoCons, cInterIni, cInterFim,  cSerie, cChave)
	Method NFCe_AvisoErro(cParam1, cParam2, cRetorno)
	Method NFCe_Inutiliz(cInterIni, cInterFim,  cSerie, cJust)
	Method NFCe_ReImprimir(cDoc, cSerie, cChave)
EndClass

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Metodo    ≥New   	       ∫Autor  ≥Vendas Clientes     ∫ Data ≥  05/05/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Metodo construtor da classe LJANfDaruma.     			    	     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja / FrontLoja                                        		 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥																	 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥Objeto														     ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Method New(oTotvsApi) Class LJANfDaruma
	Local lNFCETSS := .F.			//Envia NFCe por TSS (default .T.)
	Local aInfoRmt :=  {}
	lNFCETSS			:= STFGetCfg("lNFCETSS", .T.)
	lNFCETSS := IIF(ValType(lNFCETSS)="U", .T., lNFCETSS)

   
	//Executa o metodo construtor da classe pai
	_Super:New(oTotvsApi)
	::cNFCe_Num := ""
	::cNFCe_Serie := ""
	::cNFCe_Chave := ""
	::cNFCe_Prot  := ""
	::cNFCe_Ret := ""
    //Inicializando variaveis
    ::oFormasVen := Nil  
    ::cPathMFD   := "C:\LeituraMFD_ESP.txt"
    ::cPathMF    := "C:\LeituraMF.txt"
    ::cPathTipoE := "C:\Cotepe1704_CTP.txt"
    ::oFlagsFisc := LJCFlagsFiscaisECF():New()
    If FindFunction("GetRmtInfo")
    
    	aInfoRmt := &("GetRmtInfo()")
    	If ValType(aInfoRmt) == "A" .AND. Len(aInfoRmt) >= 2
			::lAndroid	:= Upper(aInfoRmt[2]) == "ANDROID" 
			::lWinMobile:=  Upper(aInfoRmt[2]) == "WINDOWS RUNTIME" //Windowns Mobile
		Else
	    	::lAndroid	:= .F.
	    	::lWinMobile:= .F.		
		EndIf
    Else
    	::lAndroid	:= .F.
    	::lWinMobile:= .F.
    EndIf
    
    ::lPrinterAtv := .T. //Impressora Ativa
    ::cModelo := "DARUMA"
    
    //Carrega as mensagens
	::CarregMsg()
	If ::lAndroid .or. !lNFCETSS
	//Metodos NFCe Daruma
		::CarregTag()
		::CrrNFCeInfo()
		If  !lNFCETSS
			::NFCe_Inicializar()
		EndIf
    Else
    	::aNFCe_Info := {}
    	::aDeParaTags := {}
    EndIf
	
Return Self

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥AbrirPorta∫Autor  ≥Vendas Clientes     ∫ Data ≥  06/03/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Metodo responsavel pela abertura da porta serial.           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja / FrontLoja                                  	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥Numero da porta COM (nao utilizado)						  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥Objeto LJCRetornoEcf										  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Method AbrirPorta(cPorta) Class LJANfDaruma
	
	Local oParams 	:= Nil			//Objeto para passagem dos parametros
	Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
	Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
	Local lNFCETSS := .F.			//Envia NFCe por TSS (default .T.)
	Local lAbre := .T.				//Abre impressora (default .T.)
	
	lNFCETSS			:= STFGetCfg("lNFCETSS", .T.)
	lNFCETSS := IIF(ValType(lNFCETSS)="U", .T., lNFCETSS)
	
	//Prepara os parametros de envio
		
	If !::lAndroid 
			
		If lAbre
			If ::lWinMobile

				LjGrvLog("TotvsApi","Abrindo Porta Mobile " + CpORTA + " Android " + cValTochar(::lAndroid) )
    			oRetorno := Self:StImp(cPorta)
			Else
				
				If lNFCETSS
					oParams := ::PrepParam({DARUMANF,"rStatusImpressora_DUAL_DarumaFramework"}) 
					LjGrvLog("TotvsApi","Abrindo porta windows")
				     //Envia o comando
				    cRetorno := ::EnviarCom(oParams)    
				    
				 	//Trata o retorno
				    oRetorno := ::TratarRet(cRetorno)
			    Else
			    	oRetorno := ::NFCe_StatusImp()			    			    	
			    	If oRetorno:cAcao <> OK 
						oRetorno := ::NFCe_Cfg("CONFIGURACAO\ImpressaoCompleta")
						LjGrvLog("TotvsApi","CONFIGURACAO\ImpressaoCompleta" + cValtochar(oRetorno:oRetorno))
						lAbre := Val(oRetorno:oRetorno) <> 2 
						LjGrvLog("TotvsApi","lAbre" + cValtochar(labre))
						::lPrinterAtv := lAbre
						If !lAbre
							oRetorno := ::TratarRet("1")
						Else
							oRetorno := ::TratarRet("0")
						EndIf			    		
			    	EndIf
			    	::NFCe_StCfg(_NFCE_TIMEOUT_SERVICO, Alltrim(Str(SuperGetMv( "MV_LJNFCET",.f., 10 )))) 
			    EndIf
			
			EndIf
	
	   	Else
	   		oRetorno := ::TratarRet("1")
	   	EndIf
	    
    ElseIf lAbre
		LjGrvLog("TotvsApi 2 ","Abrindo Porta Mobile " + CpORTA + " Android " + cValTochar(::lAndroid ))
    	oRetorno := Self:StImp(cPorta)
    	//Android, configura timeout do WS 
    	If oRetorno:cAcao == OK 
    		::NFCe_StCfg(_NFCE_TIMEOUT_SERVICO, Alltrim(Str(SuperGetMv( "MV_LJNFCET",.f., 10 )))) 
		EndIf
    Endif

    
Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} LJANfDaruma
MÈtodo respons·vel pelo retorno do status da impressora.     
@author  	Varejo
@version 	P11.8
@since   	13/02/2017
@sample
@return  	oRetorno
/*/
//-------------------------------------------------------- 
Method FechaPorta(cPorta) Class LJANfDaruma
	
	Local oParams 	:= Nil			//Objeto para passagem dos parametros
	Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
	Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
	
	//Prepara os parametros de envio
	oParams := ::PrepParam({DARUMANF,"rStatusImpressora_DUAL_DarumaFramework"}) 
    
	//Envia o comando
	cRetorno := ::EnviarCom(oParams)    
    
 	//Trata o retorno
	oRetorno := ::TratarRet(cRetorno)
    
Return oRetorno

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥InicVar   ∫Autor  ≥Vendas Clientes     ∫ Data ≥  06/03/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Metodo responsavel em inicializar variaveis                 ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja / FrontLoja                                  	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥															  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥Objeto LJCRetornoEcf										  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Method InicVar() Class LJANfDaruma

	::oFormasVen := Nil

Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥AbrirPorta∫Autor  ≥Vendas Clientes     ∫ Data ≥  06/03/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Metodo responsavel pela abertura da porta serial.           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja / FrontLoja                                  	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥Numero da porta COM (nao utilizado)						  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥Objeto LJCRetornoEcf										  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Method StImp(cPorta) Class LJANfDaruma 
	
	Local oParams 	:= Nil			//Objeto para passagem dos parametros
	Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
	Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
	Local lBlue		:= ""
	Local aParams		:= {}
	Local nPosSep := 0
	Local cCharSep := ">"
	Local cParam1 := ""
	Local cParam2 := space(618)
	
	Default cPorta := NIL	
	
	//Prepara os parametros de envio
	If cPorta <> NIL
		lBlue := Left(cPorta,1) == "@"
	
		If ::lWinMobile
			//Configura a porta comm
			nPosSep := At(cCharSep, cPorta)
			If nPosSep = 0
				cParam2 := cPorta
				cParam1 := "DUAL\PortaComunicacao"
				oParams		:= ::PrepParam({DARUMANF, "regAlterarValor_Daruma", cParam1, cParam2 }) 		
				cRetorno 	:= ::EnviarCom(oParams)
				oRetorno := ::TratarRet(cRetorno)
				
				If oRetorno:cAcao <> OK 
					Return oRetorno
				EndIf
				
				//Porta de comunicaÁ„o

				cParam2 := cPorta
				cParam1 := "NFCE\IMPRESSORA\PortaComunicacao"
				oParams		:= ::PrepParam({DARUMANF, "regAlterarValor_Daruma", cParam1, cParam2 }) 		
				cRetorno 	:= ::EnviarCom(oParams)
				oRetorno := ::TratarRet(cRetorno)
				
				If oRetorno:cAcao <> OK 
					Return oRetorno
				EndIf
			
			Else
				cParam2 := "1"
				cParam1 := "DUAL\AtivaRota"

				oParams		:= ::PrepParam({DARUMANF, "regAlterarValor_Daruma", cParam1, cParam2 }) 		
				cRetorno 	:= ::EnviarCom(oParams)
				oRetorno := ::TratarRet(cRetorno)
				
				If oRetorno:cAcao <> OK 
					Return oRetorno
				Else
					cParam2 := cPorta
					cParam1 := "DUAL\Rota1"

					oParams		:= ::PrepParam({DARUMANF, "regAlterarValor_Daruma", cParam1, cParam2 }) 		
					cRetorno 	:= ::EnviarCom(oParams)
					oRetorno := ::TratarRet(cRetorno)
					If oRetorno:cAcao <> OK 
						Return oRetorno	
					Else
						cPorta := Left(cPorta, nPosSep-1)
					EndIf		
				EndIf

			EndIf
		ElseIf lBlue

			aParams :=  StrTokArr(Substr(cPorta,2), ":")
	
			Do Case 
				Case Len(aParams) = 0
					aAdd(aParams, "")
					aAdd(aParams, "")
				Case Len(aParams) = 1
					aAdd(aParams, "") //timeOut
			EndCase
			
			If Empty(	aParams[1])
				aParams[1] := "Daruma"       
			EndIf
		
			If Empty(aParams[2])
				aParams[2] := "500"
			EndIf	
			
			cPorta := "@BLUETOOTH(NAME=" + aParams[1]+";TIMEOUT="+aParams[2]+")		

		EndIf
		
		oParams := ::PrepParam({DARUMANF,"regPortaComunicacao_DUAL_DarumaFramework", cPorta})
	else
	
		oParams := ::PrepParam({DARUMANF,"regPortaComunicacao_DUAL_DarumaFramework"})
	EndIf
    //Envia o comando
    cRetorno := ::EnviarCom(oParams)
    //Trata o retorno
    oRetorno := ::TratarRet(cRetorno)
        
Return oRetorno

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±∫Metodo    ≥ImpTextoNf       ∫Autor  ≥Vendas Clientes     ∫ Data ≥  05/05/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Responsavel por enviar texto a impresora						     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja 			                                        		 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥EXPC1 (1 - cTexto) - Modelo do ecf selecionado.		   	         ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥Objeto														     ∫±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Method ImpTextoNf(cTexto) Class LJANfDaruma 
	
	Local oParams 	:= Nil			//Objeto para passagem dos parametros
	Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
	Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao      
	Local cTxtAux	:= ""
	Local cTxtAux_1 := ""
	Local cCmdCorre := ""           //comando de correÁ„o quando utilizado QrCode
	Local nPos		:= 0
	Local nPosCodBar:= 0			//Codigo de barras
	Local lUseSat	:= 	IIF(FindFunction("LjUseSat"),LjUseSat(),.F.)  //Utiliza SAT
	Local nPos2		:= 0
	Local nTamanho	:= 0
	Local cValor 	:= ""
	Local nC		:= 0
	Local cTmp		:= ""
	Local lContinua := .T.
	Local aTextoImp := {}
	
	Default cTexto	:= ""
	
	If ::lAndroid //Retira a acentuÁ„o 
		cTxtAux := FwNoAccent(cTexto)	
	Else

		cTxtAux := cTexto
	EndIf
	
	//Insere a Tag que define o tamanho do QrCode na Daruma	
	nPos := At(TAG_QRCODE_INI,cTxtAux)
	If nPos > 0	//codigo do tipo QRCODE
		If !::lAndroid 
			cCmdCorre	:= TAG_NIVELQRCD_INI + "M" + TAG_NIVELQRCD_FIM
			cTxtAux := StrTran(cTxtAux,TAG_QRCODE_FIM,cCmdCorre+TAG_QRCODE_FIM)
		Else
			nPos2 := RAt(TAG_QRCODE_FIM,cTxtAux)
			nTamanho := nPos2 - (nPos+Len(TAG_QRCODE_INI)) 
			cValor := I2bIN(nTamanho)
			If Len(cValor) = 1
				cValor :=  Chr(Asc(cValor)+2) + Chr(0)
			Else
				cValor :=  Chr(Asc(Left(cValor,1))+2) + Right(cValor,1)
			EndIf
			cValor += CHR(5)+"M"
			
			cTmp := MTAG_QRCODE_INI+cValor
			For nC := 1 to Len(cTmp)
				LjGrvLog("TotvsApi","String do QRCode " + cValTochar(nC) + " valor:" + cValTochar(Asc(Substr(cTmp, nC, 1))))
			Next
			
			cTxtAux := Left(cTxtAux, nPos-1)+MTAG_QRCODE_INI+cValor+Substr(cTxtAux, (nPos+Len(TAG_QRCODE_INI)), nTamanho) + Substr(cTxtAux, nPos2+Len(TAG_QRCODE_FIM))
		EndIf
	EndIf
	
	If lUseSAT
		nPosCodBar := At(TAG_COD128_INI,cTxtAux)
		If nPosCodBar > 0
			cCmdCorre := "<w2><h50>"
			cTxtAux := Stuff(cTxtAux,nPosCodBar+Len(TAG_COD128_INI),0,cCmdCorre)
			
			cCmdCorre := "</h50></w2>"
			nPosCodBar := At(TAG_COD128_FIM,cTxtAux)
			cTxtAux := Stuff(cTxtAux,nPosCodBar,0,cCmdCorre)
			
			//Centralizar
			cTxtAux := "<ce>" + cTxtAux + "</ce>"
		EndIf
	EndIf	
	
    
    //Tratamento para nao enviar Tag <fe> quando NFC-e, a inclusao da Tag <fe> causa conflito em conjunto com demais Tags utilizadas na NFC-e
	If cTexto == "<GUI></GUI>"
	    oParams		:= ::PrepParam({DARUMANF,"iImprimirTexto_DUAL_DarumaFramework",  Self:ConvParam(TAG_GUIL_INI+TAG_GUIL_FIM), "0"}) 	
	Else
		If Len(cTxtAux) >= 12000
			cTxtAux_1 := ""
			aTextoImp := {}
			nC	:= At(CHR(10),cTxtAux)
			
			While nC > 0
				nC	:= At(CHR(10),cTxtAux)
				cTxtAux_1+= Substr(cTxtAux,1,nC)
				cTxtAux	 := Substr(cTxtAux,nC+1,Len(cTxtAux)) 
				cTxtAux_1:= Self:ConvParam(cTxtAux_1)
				
				If Len(cTxtAux_1) >= 5000
					Aadd(aTextoImp,cTxtAux_1)
					cTxtAux_1 := ""
				EndIf
			EndDo
			
			If Len(cTxtAux_1) > 0
				Aadd(aTextoImp,cTxtAux_1)
			EndIf

			For nC:= 1 to Len(aTextoImp)
				oParams	 := ::PrepParam({DARUMANF,"iImprimirTexto_DUAL_DarumaFramework", aTextoImp[nC], "0"})
				cRetorno := ::EnviarCom(oParams)
			Next nX
			
			oParams := NIL
		EndIf
		
		If !Empty(cTxtAux)
			cTxtAux	:=  Self:ConvParam(cTxtAux)
		EndIf
		oParams	:= ::PrepParam({DARUMANF,"iImprimirTexto_DUAL_DarumaFramework", cTxtAux, "0"})
    EndIf
	
	If oParams <> NIL
		cRetorno 	:= ::EnviarCom(oParams)	
		//Trata o retorno
		oRetorno := ::TratarRet(cRetorno)
	Else
		oRetorno := ::TratarRet("1") //Resultado sem erro*/
	EndIf
    
Return oRetorno

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±∫Programa  ≥CarregMsg ∫Autor  ≥Vendas Clientes     ∫ Data ≥  06/03/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Metodo responsavel pelo carregamento das mensagens de    	  ∫±±
±±∫          ≥resposta possiveis da impressora.			  		  	  	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja / FrontLoja                                  	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥nenhum													  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥nenhum													  ∫±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Method CarregMsg() Class LJANfDaruma
	::AdicMsgECF("0", "Erro interno", ERRO)
	::AdicMsgECF("1", "Resultado sem erro", OK)
Return Nil


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±∫Metodo    ≥ImpCodeBar      ∫Autor  ≥Varejo				   ∫ Data ≥  31/10/13 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Responsavel por imprimir codigo de barras na impressora	    	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥SigaLoja 			                                        		  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥EXPC1 (1 - cTexto) - Tipo do Codigo de barras		   	         	  ∫±±
±±∫Parametros≥EXPC1 (1 - cTexto) - Conteudo do codigos de barras.			   	  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Retorno   ≥Objeto														     ∫±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Method ImpCodeBar(cTipo,cTexto) Class LJANfDaruma 
	
	Local oParams 	:= Nil			//Objeto para passagem dos parametros
	Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao	
	Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
	Local cTextoAux 	:= ""			
	Local cComando	:= ""
	Local nLen			:= 0
	Local lConfigDef	:= .T.

	Default cTexto	:= ""
	Default cTipo		:= ""
	
	cTextoAux := cTexto
	
	If cTipo == TAG_COD128_INI

		cComando := "ImprimeCodigoBarrasCODE128"

		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 28
		nLen	:= Len(cTextoAux)
		If nLen > 28
			cTextoAux := Substr(cTextoAux,1,28)
		EndIf
		
	ElseIf cTipo == TAG_UPCA_INI
		cComando := "ImprimeCodigoBarrasUPCA" 
		      
	ElseIf cTipo == "UPCE"
		cComando := "ImprimeCodigoBarrasUPCE"
		
	ElseIf cTipo == TAG_EAN13_INI

		cComando := "ImprimeCodigoBarrasEAN13"
		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 9
		nLen	:= Len(cTextoAux)
		If nLen > 12
			cTextoAux := Substr(cTextoAux,1,12)
		EndIf
		
	ElseIf cTipo == TAG_EAN8_INI

		cComando := "ImprimeCodigoBarrasEAN8"
		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 9
		nLen	:= Len(cTextoAux)
		If nLen > 7
			cTextoAux := Substr(cTextoAux,1,7)
		EndIf
		
	ElseIf cTipo == TAG_CODE39_INI
		
		cComando := "ImprimeCodigoBarrasCODE39"
		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 9
		nLen	:= Len(cTextoAux)
		If nLen > 9
			cTextoAux := Substr(cTextoAux,1,9)
		EndIf
		
	ElseIf cTipo == TAG_CODE93_INI
	
		cComando := "ImprimeCodigoBarrasCODE93"
		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 9
		nLen	:= Len(cTextoAux)
		If nLen > 9
			cTextoAux := Substr(cTextoAux,1,9)
		EndIf
		
	ElseIf cTipo == TAG_ITF
		
		cComando := "ImprimeCodigoBarrasITF"
		
	ElseIf cTipo == TAG_CODABAR_INI
		
		cComando:= "ImprimeCodigoBarrasCODABAR"
		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 12
		nLen	:= Len(cTextoAux)
		If nLen > 12
			cTextoAux := Substr(cTextoAux,1,12)
		EndIf
		
	ElseIf cTipo == TAG_ISBN
		cComando := "ImprimeCodigoBarrasISBN"

	ElseIf cTipo == TAG_MSI_INI

		cComando := "ImprimeCodigoBarrasMSI"
		//Como a largura padr„o È 1, a qtde de caracteres do codbar È 10
		nLen	:= Len(cTextoAux)
		If nLen > 10
			cTextoAux := Substr(cTextoAux,1,10)
		EndIf
		
	ElseIf cTipo == TAG_PLESSEY
		cComando := "ImprimeCodigoBarrasPLESSEY"
		
	ElseIf cTipo == TAG_QRCODE_INI
	    cComando := "ImprimeCodigoQRCODE"
		lConfigDef := .F.
		
	ElseIf cTipo == TAG_PDF_INI
		cComando := "ImprimeCodigoBarrasPDF147"
		lConfigDef := .F.
		
	Else
		oRetorno := NIL
	EndIf
	
	oRetorno := ::VerPapel()
	
	If oRetorno:cAcao == OK
		oRetorno	:= Nil	

		//Prepara os parametros de envio
		oParams := ::PrepParam({DARUMANF,"iImprimirTexto_DUAL_DarumaFramework",  Self:ConvParam("<fe>"+cTexto+"</fe>"), "0"})
		
	    //Envia o comando
	    cRetorno := ::EnviarCom(oParams)
	    //Trata o retorno
	    oRetorno := ::TratarRet(cRetorno)		
    EndIf
    
Return oRetorno

//--------------------------------------------------------
/*/
Efetua o envio do comando de abrir gaveta
@param   Sem parametro
@author  Varejo
@version P11.8
@since   09/12/2014
@return  oRetorno
/*/
//-------------------------------------------------------
Method AbrirGavet() Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao	
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial

oParams := ::PrepParam({DARUMANF,"iAcionarGaveta_DUAL_DarumaFramework"})

//Envia o comando
cRetorno := ::EnviarCom(oParams)

//Trata o retorno
oRetorno := ::TratarRet(cRetorno)

Return oRetorno

//--------------------------------------------------------
/*/
Efetua o envio do comando de corte de papel
@param   Sem parametro
@author  Varejo
@version P11.8
@since   30/03/2016
@return  oRetorno
/*/
//-------------------------------------------------------
Method CortaPapel() Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao	
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial

oParams	:= ::PrepParam({DARUMANF,"iImprimirTexto_DUAL_DarumaFramework",  Self:ConvParam(TAG_GUIL_INI+TAG_GUIL_FIM), "0"})
cRetorno:= ::EnviarCom(oParams)
oRetorno:= ::TratarRet(cRetorno)

Return oRetorno

//--------------------------------------------------------
/*/
Efetua o envio do comando para impressao de arquivo .BMP
@param   
  cArquivo: contem o caminho e o nome do arquivo .BMP que 
            ser· impresso  
@author  Varejo
@version P11.8
@since   09/12/2014
@return  oRetorno
/*/
//-------------------------------------------------------
Method ImpBitMap(cArquivo) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao

Default cArquivo	:= ""
    
oRetorno := NIL
    	
//cArquivo : caminho com nome do arquivo com extens„o .bmp / "0" : refere-se a orientaÁ„o da imagem a ser impressa, neste caso retrato
oParams		:= ::PrepParam({DARUMANF,"iImprimirBMP_DUAL_DarumaFramework", cArquivo}) 		
cRetorno 	:= ::EnviarCom(oParams)
oRetorno	:= ::TratarRet(cRetorno)

Return oRetorno
//--------------------------------------------------------
/*/{Protheus.doc} InfoEcf
Retorna o Status da NFCe
@param   	cInfo - InformaÁ„o do ECF/NFCe
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@return  	cTexto - Texto covertido
@sample
/*/
//--------------------------------------------------------
Method InfoEcf(cInfo) Class LJANfDaruma
Local oRetorno := NIL

Default cInfo := ""

	oRetorno := ::NFCe_RetInfo(cInfo)

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} ConvParam
Realiza a conversao de tag para comandos diretos, devido ‡ plataforma Mobile
@param   	cTexto - Texto de Envio
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@return  	cTexto - Texto covertido
@sample
/*/
//--------------------------------------------------------
Method ConvParam(cTexto) Class LJANfDaruma
local nC := 0 //Contador

Default cTexto := ""

If ::lAndroid .AND. Len(cTexto) > 3 .AND. At("<", cTexto) > 0 .AND. At(">", cTexto) > 0 // Existe tag?
	For nC := 1 to Len(Self:aDeParaTags )
		If At(Self:aDeParaTags[nC, 01], cTexto) > 0
			cTexto := StrTran(cTexto, Self:aDeParaTags[nC, 01], Self:aDeParaTags[nC, 02])
			cTexto := StrTran(cTexto, Self:aDeParaTags[nC, 03], Self:aDeParaTags[nC, 04])
		EndIf
	Next nC
EndIf

Return cTexto

//--------------------------------------------------------
/*/{Protheus.doc} CrrNFCeInfo
Realiza a alimentaÁ„o do array de dados de configuraÁ„o da NFCe
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
/*/
//--------------------------------------------------------
Method CrrNFCeInfo() Class LJANfDaruma


::aNFCe_Info := Array(LjNFCEDTIt())

//esta dando erro na dll
//InformaÁıes de NFCe
If !Self:lAndroid
	::aNFCe_Info[01] := { _NFCE_AVISO_CONTINGENCIA, "NFCE\AvisoContingencia", "regRetornaValorChave_DarumaFramework",  "regAlterarValor_Daruma"} //Habilita e retorna erro de timeout
Else
	::aNFCe_Info[01] := { _NFCE_AVISO_CONTINGENCIA, "CONFIGURACAO\AvisoContingencia", "regRetornaValorChave_DarumaFramework",  "regAlterarValor_Daruma"} //Habilita e retorna erro de timeout
EndIf

If !Self:lAndroid
	::aNFCe_Info[02] := {_NFCE_ENCONTRAR_IMPRESSORA, "NFCE\EncontrarImpressora", "regRetornaValorChave_DarumaFramework", "regAlterarValor_Daruma"} //N„o habilita

Else
	::aNFCe_Info[02] := {"", "", "", ""}
EndIf

::aNFCe_Info[03] := {_NFCE_TIMEOUT_SERVICO , "NFCE\TimeOutWS", "regRetornaValorChave_DarumaFramework", "regAlterarValor_Daruma"}  //Segundos



If !Self:lAndroid
	::aNFCe_Info[04] := {_NFE_MARCA_IMPRESSORA,  "NFCE\IMPRESSORA\MarcaImpressora", "regRetornaValorChave_DarumaFramework", "regAlterarValor_Daruma"} 	//N„o habilita		
Else
	::aNFCe_Info[04] := {_NFE_MARCA_IMPRESSORA,  "CONFIGURACAO\Impressora", "regRetornaValorChave_DarumaFramework", "regAlterarValor_Daruma"} 	//N„o habilita		
EndIf
	
::aNFCe_Info[05] := {_NFCE_TIPO_AMBIENTE, "CONFIGURACAO\TipoAmbiente", "", ""}
::aNFCe_Info[06] := {_NFCE_CODIGO_PARCEIRO, "CONFIGURACAO\EmpPK","", ""}
::aNFCe_Info[07] := {_NFCE_CODIGO_PDV, "CONFIGURACAO\EmpCO", "", ""}
::aNFCe_Info[08] := {_NFCE_CODIGO_EMPRESA, "CONFIGURACAO\EmpCK", "", ""}
If !Self:lAndroid
	::aNFCe_Info[09] := {_NFCE_TOKEN_SEFAZ, "CONFIGURACAO\IDTokenSefaz", "", ""}
Else
	::aNFCe_Info[09] := {_NFCE_TOKEN_SEFAZ, "CONFIGURACAO\IdToken", "", ""}
EndIf
::aNFCe_Info[10] := {_NFCE_AJUSTAR_PAGTO_TOTAL, "CONFIGURACAO\AjustarValorFPgto", "", ""} //N„o habilita
::aNFCe_Info[11] :=  {_NFCE_NUMERACAO_AUTOMATICA , "CONFIGURACAO\NumeracaoAutomatica", "", ""} //N„o habilita
::aNFCe_Info[12] := 	{_NFCE_HABILITA_LEI_IMPOSTO, "NFCE\LEIDOIMPOSTO\Habilitar", "", ""}//N„o habilita
::aNFCe_Info[13] :=  {_NFCE_MENSAGEM_COMPLEMENTAR, "NFCE\MSGPROMOCIONAL\Imprimir", "", ""} //Habilita
::aNFCe_Info[14] := 	 {_NFCE_EMIENTE_CNPJ_CPF, "EMIT\CNPJ" , "", ""}
::aNFCe_Info[15] := 	 {_NFCE_EMITENTE_NOME, "EMIT\xNome", "", ""}
::aNFCe_Info[16] := 	 {_NFCE_EMITENTE_IE, "EMIT\IE", "", ""}
::aNFCe_Info[17] := 	 {_NFCE_EMITENTE_IM, "EMIT\IM", "", ""}	
::aNFCe_Info[18] := 	 { _NFCE_EMITENTE_CRT ,"EMIT\CRT" , "", ""}	
::aNFCe_Info[19] := 	 {_NFCE_EMITENTE_CUF, "IDE\cUF", "", ""}		
::aNFCe_Info[20] := 	 {_NFCE_EMTIENTE_CNUMFG,"IDE\cMunFG", "", ""}		

//Dados do EndereÁo
::aNFCe_Info[21] := 	 {_NFCE_EMITENTE_ENDERECO_LOGR, "EMIT\ENDEREMIT\xLgr", "", ""}	
::aNFCe_Info[22] := 	 {_NFCE_EMITENTE_ENDERECO_NUMERO, "EMIT\ENDEREMIT\Nro", "", ""}	
::aNFCe_Info[23] := 	 {_NFCE_EMITENTE_ENDERECO_BAIRRO, "EMIT\ENDEREMIT\xBairro", "", ""}	
::aNFCe_Info[24] := 	 {_NFCE_EMITENTE_ENDERECO_CNUM, "EMIT\ENDEREMIT\cMun", "", ""}	
::aNFCe_Info[25] := 	 {_NFCE_EMITENTE_ENDERECO_XNUM , "EMIT\ENDEREMIT\xMun", "", ""}	
::aNFCe_Info[26] := 	{_NFCE_EMITENTE_ENDERECO_UF, "EMIT\ENDEREMIT\UF", "", ""}	
::aNFCe_Info[27] := 	{_NFCE_EMITENTE_ENDERECO_CEP, "EMIT\ENDEREMIT\CEP", "", ""}

If Self:lAndroid
	::aNFCe_Info[28] :=  {_NFCE_CANC_INUTILIZA_AUTOMATICO, "CONFIGURACAO\CancInutilizaAutomatico", "", ""} //Habilita
Else
	::aNFCe_Info[28] :=   {"", "", "", ""}
EndIf

Return


//--------------------------------------------------------
/*/{Protheus.doc} CarregTag
Realiza a alimentaÁ„o do array de de-para de tags
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
/*/
//--------------------------------------------------------
Method CarregTag() Class LJANfDaruma
Self:aDeParaTags := Array(30)
Self:aDeParaTags[1] := { TAG_NEGRITO_INI	/*ini de */, MTAG_NEGRITO_INI	/*ini para*/, TAG_NEGRITO_FIM/*fim de /*/, MTAG_NEGRITO_FIM/*fim para*/ }
Self:aDeParaTags[2] := { TAG_ITALICO_INI	/*ini de */, MTAG_ITALICO_INI	/*ini para*/, TAG_ITALICO_FIM/*fim de /*/, MTAG_ITALICO_FIM/*fim para*/ }
Self:aDeParaTags[3] := { TAG_CENTER_INI	/*ini de */, MTAG_CENTER_INI	/*ini para*/, TAG_CENTER_FIM/*fim de /*/, MTAG_CENTER_FIM/*fim para*/ }
Self:aDeParaTags[4] := {  TAG_SUBLI_INI	/*ini de */, MTAG_SUBLI_INI	/*ini para*/, TAG_SUBLI_FIM/*fim de /*/, MTAG_SUBLI_FIM/*fim para*/ }
Self:aDeParaTags[5] := { TAG_EXPAN_INI	/*ini de */, MTAG_EXPAN_INI	/*ini para*/, TAG_EXPAN_FIM/*fim de /*/, MTAG_EXPAN_FIM/*fim para*/ }
Self:aDeParaTags[6] := {  TAG_CONDEN_INI	/*ini de */, MTAG_CONDEN_INI	/*ini para*/, TAG_CONDEN_FIM/*fim de /*/, MTAG_CONDEN_FIM/*fim para*/ }
Self:aDeParaTags[7] := { TAG_NORMAL_INI	/*ini de */, MTAG_NORMAL_INI	/*ini para*/, TAG_NORMAL_FIM	/*fim de /*/, MTAG_NORMAL_FIM	/*fim para*/ }
Self:aDeParaTags[8] := {  TAG_PULALI_INI	/*ini de */, MTAG_PULALI_INI	/*ini para*/, TAG_PULALI_FIM	/*fim de /*/, MTAG_PULALI_FIM	/*fim para*/ }
Self:aDeParaTags[9] := {  TAG_PULANL_INI	/*ini de */, MTAG_PULANL_INI	/*ini para*/, TAG_PULANL_FIM	/*fim de /*/, MTAG_PULANL_FIM	/*fim para*/ }
Self:aDeParaTags[10] := { TAG_RISCALN_INI	/*ini de */, MTAG_RISCALN_INI	/*ini para*/, TAG_RISCALN_FIM	/*fim de /*/, MTAG_RISCALN_FIM	/*fim para*/ }
Self:aDeParaTags[11] := {  TAG_TABS_INI	/*ini de */, MTAG_TABS_INI	/*ini para*/, TAG_TABS_FIM	/*fim de /*/, MTAG_TABS_FIM	/*fim para*/ }
Self:aDeParaTags[12] := {  TAG_DIREITA_INI	/*ini de */, MTAG_DIREITA_INI	/*ini para*/, TAG_DIREITA_FIM	/*fim de /*/, MTAG_DIREITA_FIM/*fim para*/ }
Self:aDeParaTags[13] := {  TAG_ELITE_INI	/*ini de */, MTAG_ELITE_INI	/*ini para*/, TAG_ELITE_FIM	/*fim de /*/, MTAG_ELITE_FIM	/*fim para*/ }
Self:aDeParaTags[14] := {  TAG_TXTEXGG_INI	/*ini de */, MTAG_TXTEXGG_INI	/*ini para*/, TAG_TXTEXGG_FIM	/*fim de /*/, MTAG_TXTEXGG_FIM	/*fim para*/ }
Self:aDeParaTags[15] := {  TAG_EAN13_INI	/*ini de */, MTAG_EAN13_INI	/*ini para*/, TAG_EAN13_FIM	/*fim de /*/, MTAG_EAN13_FIM	/*fim para*/ }
Self:aDeParaTags[16] := { TAG_EAN8_INI	/*ini de */, MTAG_EAN8_INI	/*ini para*/, TAG_EAN8_FIM	/*fim de /*/, MTAG_EAN8_FIM	/*fim para*/ }
Self:aDeParaTags[17] := {  TAG_UPCA_INI	/*ini de */, MTAG_UPCA_INI	/*ini para*/, TAG_UPCA_FIM	/*fim de /*/, MTAG_UPCA_FIM	/*fim para*/ }
Self:aDeParaTags[18] := {  TAG_CODE39_INI	/*ini de */, MTAG_CODE39_INI	/*ini para*/, TAG_CODE39_FIM	/*fim de /*/, MTAG_CODE39_FIM	/*fim para*/ }
Self:aDeParaTags[19] := {  TAG_CODE93_INI	/*ini de */, MTAG_CODE93_INI	/*ini para*/, TAG_CODE93_FIM	/*fim de /*/, MTAG_CODE93_FIM	/*fim para*/ }
Self:aDeParaTags[20] := {  TAG_CODABAR_INI	/*ini de */, MTAG_CODABAR_INI	/*ini para*/, TAG_CODABAR_FIM	/*fim de /*/, MTAG_CODABAR_FIM	/*fim para*/ }
Self:aDeParaTags[21] := { TAG_MSI_INI	/*ini de */, MTAG_MSI_INI	/*ini para*/, TAG_MSI_FIM	/*fim de /*/, MTAG_MSI_FIM	/*fim para*/ }
Self:aDeParaTags[22] := {  TAG_CODE11_INI	/*ini de */, MTAG_CODE11_INI	/*ini para*/, TAG_CODE11_FIM	/*fim de /*/, MTAG_CODE11_FIM	/*fim para*/ }
Self:aDeParaTags[23] := {  TAG_PDF_INI	/*ini de */, MTAG_PDF_INI	/*ini para*/, TAG_PDF_FIM	/*fim de /*/, MTAG_PDF_FIM	/*fim para*/ }
Self:aDeParaTags[24] := {  TAG_COD128_INI	/*ini de */, MTAG_COD128_INI	/*ini para*/, TAG_COD128_FIM	/*fim de /*/, MTAG_COD128_FIM	/*fim para*/ }
Self:aDeParaTags[25] := {  TAG_I2OF5_INI	/*ini de */, MTAG_I2OF5_INI	/*ini para*/, TAG_I2OF5_FIM	/*fim de /*/, MTAG_I2OF5_FIM	/*fim para*/ }
Self:aDeParaTags[26] := {  TAG_S2OF5_INI	/*ini de */, MTAG_S2OF5_INI	/*ini para*/, TAG_S2OF5_FIM	/*fim de /*/, MTAG_S2OF5_FIM	/*fim para*/ }
Self:aDeParaTags[27] := {  TAG_QRCODE_INI	/*ini de */, MTAG_QRCODE_INI	/*ini para*/, TAG_QRCODE_FIM	/*fim de /*/, MTAG_QRCODE_FIM	/*fim para*/ }
Self:aDeParaTags[28] := { TAG_BMP_INI	/*ini de */, MTAG_BMP_INI	/*ini para*/, TAG_BMP_FIM	/*fim de /*/, MTAG_BMP_FIM	/*fim para*/ }
Self:aDeParaTags[29] := {  TAG_NIVELQRCD_INI	/*ini de */, MTAG_NIVELQRCD_INI	/*ini para*/, TAG_NIVELQRCD_FIM	/*fim de /*/, MTAG_NIVELQRCD_FIM	/*fim para*/ }
Self:aDeParaTags[30] := { TAG_GUIL_INI	/*ini de */, MTAG_GUIL_INI	/*ini para*/, TAG_GUIL_FIM/*fim de /*/, MTAG_GUIL_FIM/*fim para*/ }

Return

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Inicializar
Realiza a alimentaÁ„o do array de mensagens da NFCe
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
/*/
//--------------------------------------------------------
Method NFCe_Inicializar() Class LJANfDaruma
::AdicMsgECF("2", "OperaÁ„o realizada em ContingÍncia Offline", ALERTA)	
::AdicMsgECF("3", "OperaÁ„o realizada em ContingÍncia OnLine.", ALERTA)	
::AdicMsgECF("4", "Retorno TimeOut ao enviar.", ERRO)
::AdicMsgECF("-1", "Erro encontrado na execuÁ„o do mÈtodo.", ERRO)
::AdicMsgECF("-2", "Chave Inv·lida.", ERRO)
::AdicMsgECF("-3", "Falha no schema XML.", ERRO)
::AdicMsgECF("-4", "XML fora do padr„o.", ERRO)
::AdicMsgECF("-5", "Erro genÈrico.", ERRO)
::AdicMsgECF("-6", "Nota j· cadastrada na base de dados.", ERRO)
::AdicMsgECF("-8", "Usu·rio n„o Autorizado.", ERRO)
::AdicMsgECF("-9", "Usu·rio n„o Licenciado.", ERRO)
::AdicMsgECF("-10", "Documento e Ambiente n„o identificados.", ERRO)
::AdicMsgECF("-13", "Tipo de Documento n„o identificado.", ERRO)
::AdicMsgECF("-14", "Erro retornado pelo WebService.", ERRO)
::AdicMsgECF("-27", "N„o foi possÌvel comunicar com a impressora n„o fiscal.", ERRO)
::AdicMsgECF("-34", "Valor Total j· foi pago.", ERRO)
::AdicMsgECF("-35", "Desconto/ AcrÈscimo n„o pode ser igual ou maior que o valor total.", ERRO)
::AdicMsgECF("-40", "Tag XML n„o encontrada.", ERRO)
::AdicMsgECF("-49", "Impressora com pouco papel.", OK)
::AdicMsgECF("-50", "Impressora OFF-LINE.", ERRO)
::AdicMsgECF("-51", "Impressora sem papel.", ERRO)
::AdicMsgECF("-52", "Erro ao gravar em arquivo tempor·rio.", ERRO)
::AdicMsgECF("-99", "Par‚metros inv·lidos ou ponteiro nulo de par‚metro.", ERRO)
::AdicMsgECF("-103", "N„o foram encontradas as DLLs auxiliares (WS_Framework.dll e GNE_Framework.dll).", ERRO)
::AdicMsgECF("-120", "Encontrada tag inv·lida.", ERRO)
::AdicMsgECF("-121", "Estrutura Invalida.", ERRO)
::AdicMsgECF("-122", "Tag obrigatÛria n„o foi informada.", ERRO)
::AdicMsgECF("-123", "Tag obrigatÛria n„o tem valor preenchido.", ERRO)
::AdicMsgECF("-130", "NFCe j· aberta.", ERRO)
::AdicMsgECF("-132", "NFCe n„o em fase de venda", ERRO)
::AdicMsgECF("-133", "NFCe n„o em fase de totalizaÁ„o", ERRO)
::AdicMsgECF("-134", "NFCe n„o em fase de pagamento.", ERRO)
::AdicMsgECF("-135", "NFCe n„o em fase de encerramento.", ERRO)
::AdicMsgECF("-213", "Erro, impressora configurada n„o È Daruma.", ERRO)
::AdicMsgECF("-E", "Erro ao gerar String de registro do Item.", ERRO)
::AdicMsgECF("S0", "Cupom Fechado.", OK)	
::AdicMsgECF("S1", "NFC-e Aberta, sem itens.", OK)	
::AdicMsgECF("S2", "NFC-e Aberta e com itens registrados.", OK)
::AdicMsgECF("S3", "NFC-e Totalizada.", OK)	
::AdicMsgECF("S4", "NFC-e Totalmente Paga.", OK)	
::AdicMsgECF("S5", "NFC-e j· Encerrada.", OK)
::AdicMsgECF("S6", "NFC-e Cancelada.", OK)
::AdicMsgECF("W1", "Sem comunicaÁ„o com servidor NFCe", ERRO)
::AdicMsgECF("D0", "Erro de comunicaÁ„o, n„o foi possÌvel enviar o mÈtodo.", ERRO)
::AdicMsgECF("D-1", "Erro de atualizaÁ„o de Chave.", ERRO)
::AdicMsgECF("D-2", "Linhas e Colunas inv·lidas.", ERRO)
::AdicMsgECF("D-5", "Erro genÈrico.", ERRO)
::AdicMsgECF("D-27", "Erro GenÈrico.", ERRO)
::AdicMsgECF("D-0", "Erro, n„o foi possÌvel comunicar com a impressora n„o fiscal.", ERRO)
::AdicMsgECF("D-49", "Impressora Pouco papel.", OK)
::AdicMsgECF("D-50", "Impressora OFF-LINE.", ERRO)
::AdicMsgECF("D-51", "Impressora sem papel.", ALERTA)
::AdicMsgECF("D-52", "Impressora inicializando.", ALERTA)
::AdicMsgECF("D-99", "MÈtodo n„o executado, par‚metro inv·lido.", ERRO)
::AdicMsgECF("C-1", "NFCe n„o est· autorizada no SEF", ERRO)
Return


//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Enviar
MÈtodo Respons·vel pelo Envio da NFCe
@param   	ExpO1 (Objeto XML) - Objeto XML gerado pela rotina LOJNFCE
@param   	cDoc - Documento da NFCe (retorno)
@param   	cSerie  - SÈrie da NFCe (retorno)
@param   	cChave  - Chave  da NFCe (retorno)
@param   	cProt  - Protocolo da NFCe (retorno)
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@return  	nStatus = 0 Sucesso, 1 - Erro, -1 rejeitada 
@sample
/*/
//-------------------------------------------------------- 
Method NFCe_Enviar(oXML, cDoc, cSerie, cChave, cProt) Class LJANfDaruma

Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao	
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local cParam1		:= ""			//Parametro 1 de envio
Local cParam2		:= ""			//Parametro 2 de envio
Local cParam3		:= ""			//Parametro 3 de envio
Local cParam4		:= ""			//Parametro 4 de envio
Local cParam5		:= ""			//Parametro 5 de envio
Local cParam6		:= ""			//Parametro 6 de envio
Local cParam7		:= ""			//Parametro 7 de envio
Local cParam8		:= ""			//Parametro 8 de envio
Local cParam9		:= ""			//Parametro 9 de envio
Local cParam10	:= ""			//Parametro 10 de envio
Local cParam11	:= ""			//Parametro 11 de envio		
Local oParam		:= ""			//Objeto dos par‚metros
Local nC 			:= 0			//Contador
Local nItens 		:= 0 			//Itens NFCe
Local nPos 		:= 0			//Contador
Local nTotItens 	:= 0			//Total de Itens


Default oXML := NIL
Default cDoc := ""
Default cSerie := ""
Default cChave := ""
Default cProt := ""

cChave := ""
cProt := ""

::cNFCe_Num := cDoc
::cNFCe_Serie := cSerie
::cNFCe_Chave := cChave
::cNFCe_Prot  := cProt  



//WorkFlow de envio da nfc-e (Daruma Migrate)
//Abrir
//RegistarItem
//totalizar
//Pagar
//Encerrar

cParam1 := LjNFXInfo(@oXML, 1) //Numero da Nota
	::cNFCe_Num := cParam1

cParam2 := LjNFXInfo(@oXML, 2) //Serie da Nota

	::cNFCe_Serie := cParam2

cParam3 := AllTrim(LjNFXInfo(@oXML, 3)) //CPF
If Empty(cParam3)
	cParam3 := Alltrim(LjNFXInfo(@oXML, 12)) //CNPJ
	If !Empty(cParam3)
		cParam3 := PadL(AllTrim(cParam3),14,"0") //CNPJ
	EndIf
Else
	PadL(AllTrim(cParam3),11,"0")
EndIf
cParam4 := LjNFXInfo(@oXML, 4) //Nome do Cliente
cParam5 := LjNFXInfo(@oXML, 5)//Logradouro
cParam6 := LjNFXInfo(@oXML, 6)//Numero
cParam7 := LjNFXInfo(@oXML, 7)//Bairoo
cParam8 := LjNFXInfo(@oXML, 8)//Codigo IBGE Nunicipio
cParam9 := LjNFXInfo(@oXML, 9)//Municipio
cParam10 := LjNFXInfo(@oXML, 10)//UF
cParam11 := LjNFXInfo(@oXML, 11)//CEP

oParams := ::PrepParam({DARUMANF,"aCFAbrirNumSerie_NFCe_Daruma", cParam1, cParam2, cParam3, cParam4, cParam5, cParam6, cParam7, cParam8, cParam9, cParam10, cParam11})

//Envia o comando
cRetorno := ::EnviarCom(oParams)

//Trata o retorno
oRetorno := ::TratarRet(cRetorno)

::cNFCe_Ret := "-1" //Rejeitada 

If oRetorno:cAcao == OK

//Prossegue com o registro de item
	::oFlagsFisc:lCFAberto := .T.
	oParam := LjNFXObj(1)//Itens da NFCe </det>
	
	nC := 1
	nItens := Len(oParam)
	nTotItens += nItens
	Do While  oRetorno:cAcao == OK .AND. nC <=  nItens  //Retora os itens do XML 
		SAVE oParam[nC] XMLSTRING cParam2 
		//Retira o atributo item
		nPos := At("<prod>", cParam2) 
		If  nPos > 0
			//Le os filhos da tag Del
			cParam1 := Substr(cParam2, nPos)
			
			nPos := At("></", cParam1) 
			
			If nPos > 0
				cParam1 := StrTran( cParam1, "></", "> </")
			EndIf

			LjGrvLog("TotvsApi","aCFVenderXml_NFCe_Daruma [ " + cParam1 + "]")
			oParams := ::PrepParam({DARUMANF,"aCFVenderXml_NFCe_Daruma", cParam1})
			
			//Envia o comando
			cRetorno := ::EnviarCom(oParams)
			
			//Trata o retorno
			oRetorno := ::TratarRet(cRetorno)
			sleep(500)
			
			nC++
		Else
				oRetorno := ::TratarRet("-E")
		Endif
	EndDo
	
	If oParam <> NIL
		oParam := NIL
	EndIf
	
	If  oRetorno:cAcao == OK
		cParam1 := "D$"
		cParam2 := "0.00"
		oParams := ::PrepParam({DARUMANF,"aCFTotalizar_NFCe_Daruma", cParam1, cParam2})	
		//Envia o comando
		cRetorno := ::EnviarCom(oParams)
			
		//Trata o retorno
		oRetorno := ::TratarRet(cRetorno)
		
		If  oRetorno:cAcao == OK
			//paga a nfc-e
			oParam := LjNFXObj(2)//Pagamentos da NFC-e <pag>	
			nC := 1
			nItens := Len(oParam)
			nTotItens += nItens
			Do While  oRetorno:cAcao == OK .AND. nC <=  nItens  //Retora os itens do XML 
				cParam1 :=  LjNFXInfo(@oParam[nC], 15) //oParam[nC]:_TPAG:TEXT //codigo da forma COLOCAR NO LJNFCE
				cParam2 := LjNFXInfo(@oParam[nC], 16) //oParam[nC]:_VPAG:TEXT //codigo da forma COLOCAR NO LJNFCE
				oParams := ::PrepParam({DARUMANF,"aCFEfetuarPagamento_NFCe_Daruma", cParam1, cParam2})
				
				//Envia o comando
				cRetorno := ::EnviarCom(oParams)
				
				//Trata o retorno
				oRetorno := ::TratarRet(cRetorno)
				
				nC++
			EndDo
			
			If oParam <> NIL
				oParam := NIL
			EndIf
			
			If  oRetorno:cAcao == OK
				//finaliza a Nota
				cParam1 := LjNFXInfo(@oXML, 13)//InformaÁıes Adicionais
				If cParam1 = NIL
					cParam1 := ""
				EndIf
				cParam2 := LjNFXInfo(@oXML, 14)//Mensagem do Fisco
				If cParam2 = NIL
					cParam2 := ""
				EndIf
				oParams := ::PrepParam({DARUMANF,"tCFEncerrarConfigMsg_NFCe_Daruma", cParam1, cParam2, space(1)})
					
				//Envia o comando
				cRetorno := ::EnviarCom(oParams)
					
				//Trata o retorno, se der erro na impressora , verifica o retorno
				If Val(cRetorno) = 0

				  	cParam1 := space(4)
				  	cParam2 := space(600)
					cParam3 := AllTrim(oRetorno:cMensagem)
				  	
				  	oRetorno := ::NFCe_AvisoErro(@cParam1, @cParam2, cRetorno)
					If oRetorno:cAcao <> ERRO
							
							cParam3 += CRLF + " [" + cParam1 + "] " + AllTrim(cParam2)


							/*Nota emitida com sucesso: 100 - Autorizado o uso da NF-e
							Nota em contingÍncia Offline: -14 - Nota emitida em contingÍncia Offline
							Nota emitida em contingÍncia Online: 105 - Documento Pendente*/
												
							Do Case
							Case Val(cParam1) = 100 //Autorizado  uso da nfce
								cRetorno := "1" //Sucesso
								cParam3 += CRLF + "Solicite a reimpress„o do documento"
								oRetorno := ::TratarRet(cRetorno)
								oRetorno:cMensagem := cParam3
								LjGrvLog("TotvsApi","Anomalia na emiss„o da NFCe [" +cParam1 + "]" + cParam3)
							Case Val(cParam1) = -14
								cRetorno := "2" //ctG Off-line
								oRetorno := ::TratarRet(cRetorno)
								oRetorno:cMensagem := cParam3
								LjGrvLog("TotvsApi","Anomalia na emiss„o da NFCe[" +cParam1 + "]" + cParam3)

							Otherwise //105 - documento pendente d· erro
								LjGrvLog("TotvsApi","Problemas na NFCe [" +cParam1 + "]" + cParam3)
								oRetorno := ::TratarRet(cRetorno)
							EndCase
					Else
							
						oRetorno := ::TratarRet(cRetorno)
					EndIf
					
				Else
					oRetorno := ::TratarRet(cRetorno)
				EndIf
				//Aguarda a impressao da nfc-e
				sleep(1000)	
				Do Case
					Case oRetorno:cAcao == OK 
					::oFlagsFisc:lCFAberto := .F.
						//NFc-e Transmitida com sucesso
						//Retorna a chave
						// Protocolo de autoziaÁ„o
						//numero
						//SÈrie
						sleep(500)	
						::cNFCe_Chave := ::NFCe_Info("3","")	
						//Aguarda a impressao da nfc-e
						sleep(500)				
						::cNFCe_Prot  := ::NFCe_Info("4","")		
						sleep(500)	
						::cNFCe_Num := ::NFCe_Info("2", ::cNFCe_Num )
						sleep(500)	
						::cNFCe_Serie := ::NFCe_Info("5", ::cNFCe_Serie )	
						If Empty(::cNFCe_Prot)
						
							If AllTrim(oRetorno:cCodigo) $ "2|3"
								::cNFCe_Ret := AllTrim(oRetorno:cCodigo)
							Else
							
								::cNFCe_Ret := "2" //Ctg off-line
							EndIf
						Else
							::cNFCe_Ret := "0"
						EndIf
												
					Case oRetorno:cAcao == ALERTA
						::oFlagsFisc:lCFAberto := .F. 

						
						If AllTrim(oRetorno:cCodigo) $ "2|3"
							::cNFCe_Ret := oRetorno:cCodigo
							//pega o numero da nota pois pode  mudar
								//Aguarda a impressao da nfc-e, pois foi enviada em contingÍncia
								sleep(500)	
								::cNFCe_Num := ::NFCe_Info("2", ::cNFCe_Num )
								sleep(500)	
								::cNFCe_Serie := ::NFCe_Info("5", ::cNFCe_Serie )								
								sleep(500)	
								::cNFCe_Chave := ::NFCe_Info("3")
								sleep(500)				
								::cNFCe_Prot  := ""
						Else
							cRetorno := "0" //Erro
							oRetorno := ::TratarRet(cRetorno)
						EndIf	  					  
						
									  		
			  		OtherWise
						If oRetorno:cAcao == ERRO
							cParam1 := space(4)
						  	cParam2 := space(600)
						  	cParam3 := AllTrim(oRetorno:cMensagem) 
						  	
						  	oRetorno := ::NFCe_AvisoErro(@cParam1, @cParam2, cRetorno)
							
							If  oRetorno:cAcao <> ERRO
								cParam3 += CRLF+  "[" + cParam1 + "] " + cParam2
								LjGrvLog("TotvsApi","erro na transmiss„o da NFCe - " + cParam3)
							EndIf
	
							oRetorno := ::TratarRet(cParam1)
							oRetorno:cMensagem := cParam3
							
							//Verifica se tem nfce em aberto para cancelar a venda
							//Verfica o status da nfce
							oRetorno := ::NFCe_StNota()
		
							If !(Val(oRetorno:oRetorno) = 0 .or. Val(oRetorno:oRetorno) = 5 .or. Val(oRetorno:oRetorno) == 6) 
								::NFCe_Cancelar("", "", "", "", "", .T., .F. )
								LjGrvLog("TotvsApi","NFCe em aberto cancelada")
								cParam3 += CRLF + "NFCe em aberto cancelada"
								
							EndIf
							
							oRetorno := ::TratarRet(cRetorno)
							oRetorno:cMensagem := cParam3
							
						Else
							LjGrvLog("TotvsApi","erro na transmiss„o da NFCe - " + cRetorno)
							cRetorno := "0" //Erro
							oRetorno := ::TratarRet(cRetorno)
						EndIf
					
				End Case
				
			EndIf
			
		EndIf
				 
	EndIf
	
	
EndIf
If ValType(oParams) == "O"
	oParams := FreeObj(oParams)
EndIf

If ::cNFCe_Ret   <> "-1"
	cDoc := ::cNFCe_Num  
	cSerie := ::cNFCe_Serie 
	cChave := ::cNFCe_Chave 
	cProt := ::cNFCe_Prot 
	oRetorno:oRetorno := ::cNFCe_Ret 
EndIf

Return oRetorno
	
	
//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Cancelar
MÈtodo Respons·vel pelo Cancelamento da NFCe
@param   	ExpO1 (Objeto XML) - Objeto XML gerado pela rotina LOJNFCE
@param   	cDoc - Documento da NFCe (retorno)
@param   	cSerie  - SÈrie da NFCe (retorno)
@param   	cChave  - Chave  da NFCe (retorno)
@param   	cProt  - Protocolo da NFCe (retorno)
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - objeto do retorno
/*/
//-------------------------------------------------------- 	
Method NFCe_Cancelar(cDoc, cSerie, cChave, cProt, cJust, lOnLine, lInutiliza ) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local lOffLine	:= .F.			//Ambiente Offline
Local lCancela	:= .T.			//Realiza o cancelamento?
Local oRetorno2	:= NIL			//Retorno do erro
Local cTipoCons	:= "CHAVE"		//Tipo de consulta
Local cInterIni := ""		//Intervalo da consulta
Local cInterFim	:= "" //Intervalo Final
Local cSerieCons := "" //Serie da Consulta
Local cNotaSit	:= "" //SituaÁl„o da Nota
Local cMensagem := "" //Mensagem
Local lConsSitua := .F. //Consulta da situaÁao
Local cParam1	:= "" //Parametro 1
Local cParam2 	:= "" //Parametro 2
Local cParam3 	:= "" //Parametro 3

Default cDoc := ""
Default cSerie := ""
Default cChave := ""
Default cProt := ""
Default cJust := ""
Default lOnLine :=  .F.
Default lInutiliza := .F.

lOffLine := !lOnLine

oRetorno := NIL
   	
//Verifca o status do serviÁo

//Se esitver offline, envia o cancelamento offline

//Cancelamento OffLine
If !lInutiliza
	cDoc := AllTrim(cDoc)
	cSerie := Alltrim(cSerie)
	cChave := AllTrim(cChave)
	cProt := AllTrim(cProt)
	cJust :=  AllTrim(cJust)
	
	If Len(cChave) < 44
		//Chave inv·lida, envia somente o protocolo
		cChave := ""
		cTipoCons := "NUM"
		cInterIni := cDoc
		cInterFim := cDoc
		cSerieCons := cSerie 
	Else
		cSerieCons := ""	 
	EndIf
	
	If !lOffLine
		oRetorno	:= ::NFCe_StServico()
		If  oRetorno:cAcao == ERRO
			lCancela := .f.
			If oRetorno:cCodigo == "-14"
				lOffLine := .T.
				lCancela := .F.
			Else
				lCancela := .F. //Demais erros, aborta a execuÁ„o
			EndIf
		EndIf
		
		If lCancela 
			//Verifica se o status da nfce est· em processamento
			If ( !Empty(cInterIni) .AND. !Empty(cInterFim)  .AND. !Empty(cSerieCons) ) .OR. !Empty(cChave)
				oRetorno := ::NFCe_ConsInfo("2", cTipoCons, cInterIni, cInterFim,  cSerieCons, cChave)	
				cRetorno := oRetorno:oRetorno
				If FindFunction("STDNFCdSt")
					cNotaSit := STDNFCdSt(cRetorno, @cMensagem)
					lConsSitua := .T.
				EndIf
			EndIf
					
			If !lOffLine .and. (Empty(cRetorno) .OR. (cNotaSit == _AUTORIZADA .OR. Alltrim(cRetorno) = "107" ) )
				oParams		:= ::PrepParam({DARUMANF,"tCFCancelar_NFCe_Daruma", cDoc, cSerie, cChave, cProt, cJust}) 		
				cRetorno 	:= ::EnviarCom(oParams)
				oRetorno	:= ::TratarRet(cRetorno)
			ElseIf !lOffLine .AND. !Empty(cRetorno) .AND. cNotaSit = _CANCELADA 
				oRetorno	:= ::TratarRet("1")//Nota j· cancelada - atualiza status de sucesso, para o cancelamento ser processado na retaguarda
			
			ElseIf !lOffLine .AND. !Empty(cRetorno) .AND. cNotaSit <> _AUTORIZADA 
				oRetorno	:= ::TratarRet("C-1")
				oREtorno:cMensagem :=  "NFCE " + cTipoCons + " [" + cDoc + "] Serie [" + cSerie + "] Chave [" + cChave + "]" +;
											 CRLF + oRetorno:cMensagem + " " + "SituaÁ„o NFCE SEFAZ [ " +cRetorno + "] DescriÁ„o: " +  cMensagem
			EndIf
		EndIf
	Else
			oParams		:= ::PrepParam({DARUMANF,"tCFCancelarOffline_NFCe_Daruma", cDoc, cSerie, cChave, cJust}) 		
			cRetorno 	:= ::EnviarCom(oParams)
			oRetorno	:= ::TratarRet(cRetorno)
	EndIf

EndIf

If oRetorno:cAcao == ERRO .AND. !lConsSitua
	cParam1 := space(4)
  	cParam2 := space(600)
  	cParam3 := AllTrim(oRetorno:cMensagem) 

	oRetorno2 := ::NFCe_AvisoErro(@cParam1, @cParam2, cRetorno) 
	
	If  oRetorno2:cAcao <> ERRO
		cParam3 +=  "[" +cParam1 + "] " + cParam2
		LjGrvLog("TotvsApi","erro no cancelamento da NFCe - " + cParam3)
	EndIf

	oRetorno:cMensagem := cParam3
EndIf

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_StServico
MÈtodo Respons·vel pelo retorno do Status do ServiÁo NFCe
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Status do ServiÁo (.T. - Ativo, .F. - Inativo)
/*/
//-------------------------------------------------------- 	
Method NFCe_StServico() Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao

oParams		:= ::PrepParam({DARUMANF,"rStatusWS_NFCe_Daruma", ""}) 		
cRetorno 	:= ::EnviarCom(oParams)
If cRetorno == "-1" .OR. cRetorno == "-14"
	oRetorno	:= ::TratarRet("W1") //Trata para n„o exibir mensagem offline

Else
	oRetorno	:= ::TratarRet(cRetorno)
EndIf
oRetorno:oRetorno := oRetorno:cAcao == OK

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_StNota
MÈtodo Respons·vel pelo retorno do Status da nota
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - 7 - Aberta , 0 - Fechada
/*/
//-------------------------------------------------------- 	
Method NFCe_StNota() Class LJANfDaruma

Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao

oParams		:= ::PrepParam({DARUMANF,"rCFVerificarStatus_NFCe_Daruma", ""}) 		
cRetorno 	:= ::EnviarCom(oParams)
oRetorno	:= ::TratarRet("S"+AllTrim(cRetorno))

If  oRetorno:cAcao <> ERRO
	If oRetorno:cCodigo $ "S1#S2#S3#S4"
			oRetorno:oRetorno := "7"
	Else
			oRetorno:oRetorno := "0"		
	EndIf

Else
	oRetorno:oRetorno := ""
EndIf 

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_RetInfo
MÈtodo Respons·vel pelo retorno de informaÁıes internas da APi
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//-------------------------------------------------------- 
Method NFCe_RetInfo(cInfo) Class LJANfDaruma
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local lNFCeTSS := STFGetCfg("lNFCETSS", .T.)  //NFCE TSS?
Local lMobile := FindFunction("STFIsMobile") .AND. STFIsMobile() //PDV Mobile?

Default cInfo := ""

lNFCETSS := IIF(ValType(lNFCETSS)="U", .T., lNFCETSS)	
	
    	
	Do Case
		Case cInfo == "5" 
			If lMobile .and. !lNFCeTSS
				oRetorno := ::NFCe_StNota()
			
				::oFlagsFisc:lCFAberto := !(Val(oRetorno:oRetorno) = 0 .or. Val(oRetorno:oRetorno) = 5 .or. Val(oRetorno:oRetorno) == 6) 
				oRetorno:oRetorno :=  ::oFlagsFisc
			Else
				oRetorno := ::TratarRet("1") //Ok
				::oFlagsFisc:lCFAberto := .f.
				oRetorno:oRetorno :=  ::oFlagsFisc
			EndIf
		Case cInfo == "9"
			If lMobile .and. !lNFCeTSS
				oRetorno :=  ::NFCe_StatusImp()
				::oFlagsFisc:lPapelAcab := .F.
				::oFlagsFisc:lFimPapel := .F.
				::oFlagsFisc:lECFOff := .F.
				
				Do Case
				Case Val(oRetorno:oRetorno) == -49
					::oFlagsFisc:lPapelAcab := .T.
					//Pouco Papel
				Case  Val(oRetorno:oRetorno) == -51
					 //Fim Papel
					 ::oFlagsFisc:lFimPapel := .T.
				Case Val(oRetorno:oRetorno) <> 1
					//ECF Offline
					::oFlagsFisc:lECFOff := .T.
				EndCase
				oRetorno := ::TratarRet("1") //Ok
				oRetorno:oRetorno :=  ::oFlagsFisc
			Else
				oRetorno := ::TratarRet("1") //Ok
			EndIf			
		Case cInfo == "N1"
			//Tipo de Ambiente NFC-e
			//CONFIGURACAO\TipoAmbiente
			//1 - Producao
			//2- Homologacao
			//3- Daruma Migrate
			If lMobile .and. !lNFCeTSS
				oRetorno := ::NFCe_Cfg("CONFIGURACAO\TipoAmbiente")
			Else
				oRetorno := ::TratarRet("1") //Ok
			EndIf
		
	EndCase


	
Return oRetorno


//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Cfg
MÈtodo Respons·vel pelo retorno da configuraÁ„o da NFCe
@param   	cChave - Indice da Chave
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@return  	oRetorno - Chave da NFCE
@sample
/*/
//--------------------------------------------------------
Method NFCe_Cfg(cChave) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local cParam1		:= ""			//Parametro 1 de envio
Local cParam2		:=  space(60) //Parametro 2 de envio
Local cParam3		:=  space(60) //Parametro 3 de envio
Local lDoisPar	:= .T.			// Rotina trabalha com 2 par‚metros?
Local nPos := 0					//PosiÁ„o de Quebra do par‚metro
Local cFunction := "regRetornarValor_NFCe_Daruma" //rotina de API

Default cChave := ""

If Len(::aNFCe_Info) = 0
	::CrrNFCeInfo()
EndIf

If ( nPos := aScan(::aNFCe_Info, { |a| a[1] == cChave})) > 0

	cParam1 := ::aNFCe_Info[nPos, 02]
	If !Empty(::aNFCe_Info[nPos, 03])
		cFunction := ::aNFCe_Info[nPos, 03] //regRetornaValorChave
		If !::lAndroid .AND. Upper(cFunction) == Upper("regRetornaValorChave")
			cParam2 := Substr(cParam1, At("\", cParam1)+1)
			cParam1 := Left(cParam1,  At("\", cParam1)-1)
			lDoisPar := .F.
		EndIf
	EndIf
Else
	cParam1 := cChave
	nPos := At("\", cParam1)
EndIf


If nPos > 0 .and. !( cChave == _NFCE_TIMEOUT_SERVICO .AND. ::lAndroid)

	If lDoisPar
		oParams		:= ::PrepParam({DARUMANF, cFunction, cParam1, cParam2 }) 		
	Else
		oParams		:= ::PrepParam({DARUMANF, cFunction, cParam1, cParam2, cParam3 }) 
	EndIf
	cRetorno 	:= ::EnviarCom(oParams)
	oRetorno := ::TratarRet(cRetorno)

	If  oRetorno:cAcao <> ERRO

			If !Empty( ::CorrigRet(AllTrim(oParams:Elements(3):cParametro)))
				cParam2 := AllTrim(::CorrigRet(oParams:Elements(3):cParametro))
			Else
				cParam2 := ""
			EndIf	
		
		oRetorno:oRetorno := cParam2		
	EndIf
Else
	oRetorno := ::TratarRet("1")
	oRetorno:oRetorno := ""
EndIf		


Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_StCfg
MÈtodo Respons·vel pela configuraÁ„o da NFCe
@param   	cChave - Indice da Chave
@param   	cValor - Valor da Chave
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@return  	oRetorno
@sample
/*/
//--------------------------------------------------------
Method NFCe_StCfg(cChave, cValor) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local cParam1		:= ""			//Parametro 1
Local cParam2		:=  space(100) //parametro 2
Local nPos := 0 //Posicao
Local cFunction := "regAlterarValor_NFCe_Daruma" //FunÁ„o

Default cChave := ""
Default cValor := ""

If Len(::aNFCe_Info) = 0
	::CrrNFCeInfo()
EndIf

If cChave = _NFE_MARCA_IMPRESSORA .AND.  ::lAndroid
		cValor := ::cModelo
EndIf

If ( nPos := aScan(::aNFCe_Info, { |a| a[1] == cChave})) > 0
	cParam1 := ::aNFCe_Info[nPos, 02]
	If !Empty(::aNFCe_Info[nPos, 04])
		If ::lAndroid
			cFunction := ::aNFCe_Info[nPos, 04]
		Else
			//erro na funÁ„o dll, configurar xml
			oRetorno := ::TratarRet("1")//sucesso
			Return oRetorno
		EndIf
	EndIf
Else
	cParam1 := cChave

EndIf


If nPos > 0
	cParam2 := cValor
	
	oParams		:= ::PrepParam({DARUMANF, cFunction, cParam1, cParam2 }) 		
	cRetorno 	:= ::EnviarCom(oParams)
	oRetorno := ::TratarRet(cRetorno)
Else
oRetorno := ::TratarRet("1")
EndIf


Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Info
MÈtodo Respons·vel pelo retorno de informaÁıes estendida e internas da APi
@param   	cInfo - Codigo da InformaÁ„o
@param   	cDefault - Valor Default
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//-------------------------------------------------------- 
Method NFCe_Info(cInfo, cDefault) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao	
Local cRetorno 	:= space(60)       	//String contendo o retorno da funcao que envia o comando para a serial


Default cInfo := ""
Default cDefault := ""

cRetorno := space(20)
oParams := ::PrepParam({DARUMANF,"rInfoEstendida_NFCe_Daruma", cInfo, cRetorno })

//Envia o comando
cRetorno := ::EnviarCom(oParams)

//Trata o retorno
oRetorno := ::TratarRet(cRetorno)

If  oRetorno:cAcao == OK
	cRetorno := AllTrim(::CorrigRet(oParams:Elements(3):cParametro))
	If !Empty(cRetorno)
		cDefault := cRetorno
	EndIf
EndIf

oParams := FreeObj(oParams)
oRetorno := FreeObj(oRetorno)

Return cDefault

		
//--------------------------------------------------------
/*/{Protheus.doc} NFCe_OfWs
MÈtodo Respons·vel pelo Envio da ContingÍncia OffLine
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
/*/
//--------------------------------------------------------
Method NFCe_OfWs(nTotNFCeOff, nTotCancOff) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local lEnvia		:= .T.			//Envia os dados
    
oRetorno := NIL

Default nTotCancOff := 0
Default nTotNFCeOff := 0
    	
oRetorno	:= ::NFCe_StServico()

lEnvia := oRetorno:oRetorno

If lEnvia 

	oParams		:= ::PrepParam({DARUMANF,"tEnviarContingenciaOffline_NFCe_Daruma", AllTrim(Str(nTotNFCeOff))}) 	//est· com erro
	cRetorno 	:= ::EnviarCom(oParams)

	
	Do Case
	
	Case Val(cRetorno) == 0
		oRetorno	:= ::TratarRet("1")	
	OtherWise
			oRetorno	:= ::TratarRet(cRetorno)	
		If oRetorno:cAcao == "ERRO"
			lEnvia := .F.
		EndIf
		If Val(cRetorno) == -14 //Off-line, n„o exibe a mensagem
			oRetorno	:= ::TratarRet("1")
			lEnvia := .F.
		EndIf
	EndCase
	
EndIf
If lEnvia

	oParams		:= ::PrepParam({DARUMANF,"tEnviarContingenciaCancOffline_NFCe_Daruma", AllTrim(Str(nTotCancOff))}) 		
	cRetorno 	:= ::EnviarCom(oParams)

	
	Do Case
	
	Case Val(cRetorno) == 0
		oRetorno	:= ::TratarRet("1")	
	OtherWise
			oRetorno	:= ::TratarRet(cRetorno)	
		If oRetorno:cAcao == "ERRO"
			lEnvia := .F.
		EndIf
		If Val(cRetorno) == -14 //Off-line, n„o exibe a mensagem
			oRetorno	:= ::TratarRet("1")
		EndIf
	EndCase
EndIf


	
Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} CorrigRet
MÈtodo Respons·vel pelo retorno de informaÁıes estendida e internas da APi
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//--------------------------------------------------------
Method CorrigRet(cRetorno) Class LJANfDaruma

	Local cRet := ""
	
	Default cRetorno := ""
	
	cRetorno := AllTrim(cRetorno)    
	
	cRetorno := StrTran(cRetorno, Chr(13), "")
	
	cRetorno := StrTran(cRetorno, Chr(10), "")
	
	cRetorno := StrTran(cRetorno, Chr(152), "")
	
	cRet := LjAsc2Hex(cRetorno)

	cRet := StrTran(cRet, "00")
	
	cRet := LjHex2Asc(cRet)

	cRetorno := AllTrim(cRetorno)    
	
	cRetorno := StrTran(cRetorno, Chr(13), "")
	
	cRetorno := StrTran(cRetorno, Chr(10), "")
	
	cRetorno := StrTran(cRetorno, Chr(152), "")
		
	
Return cRet

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Imprimir
MÈtodo Respons·vel pela impress„o do Danfe NFCE Daruma
@param cXMLEnv - XML envio
@param cXMLRec - XML REtorno
@param cUrlQR - URL QR Code 
@param nColunas - Numero de Colunas
@param nTpNFCE - Tipo NFCE
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//--------------------------------------------------------
Method NFCe_Imprimir(cXMLEnv, cXMLRec, cUrlQR, nColunas, nTpNFCE) Class LJANfDaruma

Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao	
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local lProssegue := .t. //Prossegue com a impress„o

Default cXMLEnv := ""
Default cXMLRec := ""
Default cUrlQR := ""
Default nColunas := 0
Default nTpNFCE := 0

//Grava o arquivo na pasta da dll

If lProssegue
	oParams := ::PrepParam({DARUMANF,"iCFImprimir_NFCe_Daruma", cXMLEnv, cXMLRec, cUrlQR, AllTrim(Str(nColunas)), Alltrim(str(nTpNFCE))})

	//Envia o comando
	cRetorno := ::EnviarCom(oParams)

	//Trata o retorno
	oRetorno := ::TratarRet(cRetorno)
Else
	oRetorno := ::TratarRet("0") //ERRO
EndIf

Return oRetorno
//--------------------------------------------------------
/*/{Protheus.doc} NFCe_StatusImp
MÈtodo Respons·vel pelo retonro do Status da Impressora NFCE
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//--------------------------------------------------------

Method NFCe_StatusImp() Class LJANfDaruma

Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local cRet			:= ""

oParams		:= ::PrepParam({DARUMANF,"rStatusImpressora_NFCe_Daruma", ""}) 		
cRetorno 	:= ::EnviarCom(oParams)
cRet := cRetorno

oRetorno	:= ::TratarRet("D"+cRetorno)
oRetorno:oRetorno := AllTrim(cRet)


Return oRetorno 

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_ConsInfo
MÈtodo Respons·vel pela consulta de informaÁıes da NFCe
@param cInfo - InformaÁ„o
@param cTipoCons - Tipo da Consulta
@param cInterIni - Intervalo Inicial
@param cInterFim - Intervalo Final
@param cSerie - Serie do Documento
@param cChave - Chave NFCe
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//--------------------------------------------------------
Method NFCe_ConsInfo(cInfo, cTipoCons, cInterIni, cInterFim,  cSerie, cChave) Class LJANfDaruma

Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local cDelimit 	:= ">"			//Delimitador Inicial
Local cDelimit2 := "<"			//Delimitador Final
Local nPos 		:= 0					//Posicao 
Local nPos2 	:= 0				//Posicao 2

Default cInfo:= ""
Default cTipoCons := "NUM"
Default cInterIni := "0"
Default cInterFim := cInterIni
Default cSerie := ""
Default cChave := ""


oParams		:= ::PrepParam({DARUMANF,"rRetornarInformacao_NFCe_Daruma", cTipoCons, cInterIni, ;
									cInterFim, cSerie, cChave, cInfo}) 		
cRetorno 	:= ::EnviarCom(oParams)
oRetorno	:= ::TratarRet(cRetorno)


If  oRetorno:cAcao <>  ERRO
	oRetorno:oRetorno := AllTrim(::CorrigRet(oParams:Elements(3):cParametro))
	If (nPos := At( cDelimit, oRetorno:oRetorno)) > 0	 .AND. ((nPos2 := At( cDelimit2, oRetorno:oRetorno, nPos+1))) > 0
		oRetorno:oRetorno := Substr(oRetorno:oRetorno,nPos+1, (nPos2 - (nPos+1) ))
	EndIf
Else
	oRetorno:oRetorno := ""
	oRetorno	:= ::TratarRet("1")	


EndIf

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_AvisoErro
MÈtodo Respons·vel pelo retorno do Erro do WS da NFCe
@param cParam1 - Parameto 1
@param cParam2 - Parametro 2
@param cRet - Retorno da rotina
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//--------------------------------------------------------
Method NFCe_AvisoErro(cParam1, cParam2, cRet) Class LJANfDaruma
Local oParams := NIL
Local oXMLTmp := NIl
Local oRetorno := NIL
Local cWarning := ""
Local cError := ""
Local cParam1 := space(4)
Local cParam2 := space(600)
Local cRetorno := space(1)

Default cRet := "0"
Default cParam1 := ""
Default cParam2 := ""


oParams := ::PrepParam({DARUMANF,"rAvisoErro_NFCe_Daruma", cParam1, cParam2})
	
//Envia o comando
cRetorno := ::EnviarCom(oParams)

oRetorno := ::TratarRet(cRetorno)

If  oRetorno:cAcao <> ERRO
	cParam1 := AllTrim(::CorrigRet(oParams:Elements(3):cParametro))
	cParam2 := AllTrim(::CorrigRet(oParams:Elements(4):cParametro))
	
	oXMLTmp := XmlParser( cParam2, "_", @cError, @cWarning )
	
	If Empty(cError) .and. oXMLTmp <> NIL
		If ValType(oXMLTmp:_SoapErro:_SEcodigo) == "O"
			cParam1 := oXMLTmp:_SoapErro:_SEcodigo:TEXT
			
		EndIf
		If ValType(oXMLTmp:_SoapErro:_SEdescricao) == "O"
			cParam2 := oXMLTmp:_SoapErro:_SEdescricao:TEXT
		EndIf
		
		
		FreeObj(oXMLTmp)
	EndIf
	
EndIf

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} NFCe_Inutiliz
MÈtodo Respons·vel pelo inutilizaÁ„o da nfce
@param cInterIni - Intervalo Inicial
@param cInterFim - Intervalo Final
@param cSerie - Serie do Documento
@param cJust - Justificativa
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - Valor do Retorno
/*/
//-------------------------------------------------------
Method NFCe_Inutiliz(cInterIni, cInterFim,  cSerie, cJust) Class LJANfDaruma

Local oParams := NIL //parametro
Local oRetorno := NIL //Retorno

Default cInterIni := ""
Default cInterFim := ""
Default cSerie := ""
Default cJust := ""

oParams := ::PrepParam({DARUMANF,"tCFInutilizar_NFCe_Daruma", cInterIni, cInterFim, cSerie, cJust})
	
//Envia o comando
cRetorno := ::EnviarCom(oParams)

oRetorno := ::TratarRet(cRetorno)

Return oRetorno 


//--------------------------------------------------------
/*/{Protheus.doc} NFCe_ReImprimir
MÈtodo Respons·vel pela Reimpress„o da NFCe
@param   	cDoc - Documento da NFCe (retorno)
@param   	cSerie  - SÈrie da NFCe (retorno)
@param   	cChave  - Chave  da NFCe (retorno)
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	oRetorno - objeto do retorno
/*/
//-------------------------------------------------------- 	
Method NFCe_ReImprimir(cDoc, cSerie, cChave) Class LJANfDaruma
Local oParams 	:= Nil			//Objeto para passagem dos parametros
Local cRetorno 	:= ""       	//String contendo o retorno da funcao que envia o comando para a serial
Local oRetorno 	:= Nil      	//Objeto que sera retornado pela funcao
Local oRetorno2	:= NIL			//Objeto retorno do erro
Local cParam1		:= ""		//Parametro 1
Local cParam2 	:= ""			//Parametro 2
Local cParam3 	:= ""			//Parametro 3

oParams		:= ::PrepParam({DARUMANF,"iCFReimprimir_NFCe_Daruma", cDoc, cSerie, cChave}) 		
cRetorno 	:= ::EnviarCom(oParams)
oRetorno	:= ::TratarRet(cRetorno)

Default cDoc := ""
Default cSerie := ""
Default cChave := ""

If oRetorno:cAcao == ERRO
	cParam1 := space(4)
  	cParam2 := space(600)
  	cParam3 := AllTrim(oRetorno:cMensagem) 

	oRetorno2 := ::NFCe_AvisoErro(@cParam1, @cParam2, cRetorno) 
	
	If  oRetorno2:cAcao <> ERRO
		cParam3 +=  "[" +cParam1 + "] " + cParam2
		LjGrvLog("TotvsApi","erro na reimpress„o NFCe - " + cParam3)
	EndIf

	oRetorno:cMensagem := cParam3
EndIf

Return oRetorno

//--------------------------------------------------------
/*/{Protheus.doc} LjNFCEDTIt
Retorna o total de itens da NFCe a serem configurados
@author  	Varejo
@version 	P11.8
@since   	08/05/2015
@sample
@return  	nItens - Total de Itens
/*/
//-------------------------------------------------------- 
Function LjNFCEDTIt()
Return 28
