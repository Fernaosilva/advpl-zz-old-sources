#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFAWIZD.CH" 
#INCLUDE "APWIZARD.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFAWizd
Configura o TSS para o e-Social e Nota Fiscal Eletrônica
*Função Original: SpedNFeCFG (Eduardo Rieira - 18.06.2007)

@author Evandro dos Santos Oliveira
@since 28/03/2014
@version 1.0	

@return Nil 
/*/
//-------------------------------------------------------------------
Function TAFAWizd() 

Local oWizard
Local oCombo 
Local cURL      := PadR(GetNewPar("MV_TAFSURL","http://"),250)
Local cCert     := Space(250)
Local cKey      := Space(250)
Local cModulo   := Space(250)
Local cPassWord := Space(24)
Local cCombo    := ""
Local cSlot     := Space(4)
Local cLabel    := Space(250)
Local cIdHex	:= Space(250)
Local cFunName := FunName() //Retorna o nome do programa em execução a partir do menu do Protheus
Local aTexto    := {}
Local aPerg     := {}
Local aParam    := {} 
Local aAuxPar	:= {}
Local lUsaIdHex := SuperGetMv("MV_TAFIDHX",.F.,.F.) 
Local lUltFunc	:= .T.
Local nI 		:= 1

aAdd(aParam,{PadR(SuperGetMv("MV_TAFSERV",.F.,""),250),"MV_TAFSERV",.F.})
If SuperGetMv("MV_TAFAUTH",,.F.)
	aAdd(aParam,{PadR(SuperGetMv("MV_TAFACNT",.F.,,""),250),"MV_TAFACNT",.F.})
Else
	aAdd(aParam,{PadR(SuperGetMv("MV_TAFFROM",.F.,,""),250),"MV_TAFFROM",.F.})
EndIf
aAdd(aParam,{PadR(Decode64(SuperGetMv("MV_TAFPSW",.F.,"")),250),"MV_TAFPSW",.T.})
aAdd(aParam,{PadR(SuperGetMv("MV_TAFFROM",.F.,""),250),"MV_TAFFROM",.F.})
aAdd(aParam,{SuperGetMv("MV_TAFAUTH",.F.,.F.),"MV_TAFAUTH",.F.})
aAdd(aParam,{PadR(SuperGetMv("MV_TAFENOT",.F.,""),250),"MV_TAFENOT",.F.})
aAdd(aParam,{SuperGetMv("MV_TAFSSL",.F.,.F.),"MV_TAFSSL",.F.})
aAdd(aParam,{SuperGetMv("MV_TAFTLS",.F.,.F.),"MV_TAFTLS",.F.})
aAdd(aParam,{SuperGetMv("MV_TAFDANF",.F.,.F.),"MV_TAFDANF",.F.}) 	// DANFE por e-mail

aAdd(aPerg,{1, STR0023 ,aParam[1,1],"",".T.","",".T.",120,.F.})	//"Servidor SMTP"
aAdd(aPerg,{1, STR0028 ,aParam[2,1],"",".T.","",".T.",120,.F.})	//"Login do e-mail"
aAdd(aPerg,{1, STR0029 ,aParam[3,1],"",".T.","",".T.",120,.F.})	//"Senha"
aAdd(aPerg,{1, STR0030 ,aParam[4,1],"",".T.","",".T.",120,.F.})	//"Conta de e-mail"
aAdd(aPerg,{4, STR0031 ,aParam[5,1],STR0035,040,".T.",.F.})     //"Autenticação"###"Requerida"
aAdd(aPerg,{1, STR0032 ,aParam[6,1],"",".T.","",".T.",120,.F.})	//"Conta de e-mail de notificação"
aAdd(aPerg,{4, STR0024 ,aParam[7,1],STR0036,040,".T.",.F.})     //"Utilizar conexão segura?"###"Sim"
aAdd(aPerg,{4, STR0025 ,aParam[8,1],STR0036,040,".T.",.F.})     //"Utilizar conexão segura TLS?"###"Sim"
aAdd(aPerg,{4, STR0026 ,aParam[9,1],STR0036,040,".T.",.F.})     //"Enviar DANFE por e-mail?"###"Sim"

If PswAdmin( /*cUser*/, /*cPsw*/,RetCodUsr()) == 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem da Interface                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aTexto,{})
	aTexto[1] :=  STR0037 + CRLF //"Esta rotina tem como objetivo ajuda-lo na configuração da integração com o Protheus com o serviço Totvs Services SPED. "
	aTexto[1] +=  STR0038 		 //"O primeiro passo é configurar a conexão do Protheus com o serviço."
	
	aAdd(aTexto,{})
	aTexto[2] := STR0046
	
	oWizard := ApWizard():New( STR0019, STR0020, STR0018, aTexto[1], {|| .T. }, {|| .T.}, .F. /*< lPanel >*/ , /*< cResHead >*/ , /*< bExecute >*/ , /*< lNoFirst >*/, { 300, 200, 480, 670 } )
	
	CREATE PANEL oWizard  ;
		HEADER STR0001 ; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| .F.} ;
		NEXT {|| IIf(TAFCTSpd(cURL,3,.T.),TAFCfAmb(oAmb:nAt,oServ:nAt),.F.)} ;
		PANEL  
		
	nCmbServ := ""
	nCmbAmb  := ""
	
  	oSaySrv := TSay():New(020,010,{||STR0006},oWizard:oMPanel[2],,/*oFont*/,,,,.T.,CLR_BLUE,,030,008) //Serviço
	oServ	:= TComboBox():New(030,010,{|u|if(PCount()>0,nCmbServ:=u,nCmbServ)},{STR0007,STR0008},080,020,oWizard:oMPanel[2],,{||oWizard:oMPanel[2]:Refresh()},,,,.T.,,,,,,,,,'nCmbServ')//E-Social#Nota fiscal eletrônica
 	oSayAmb := TSay():New(020,220,{||STR0033},oWizard:oMPanel[2],,/*oFont*/,,,,.T.,CLR_BLUE,,030,008) //Ambiente
	oAmb	:= TComboBox():New(030,220,{|u|if(PCount()>0,nCmbAmb :=u,nCmbAmb)} ,{STR0011,STR0012},060,020,oWizard:oMPanel[2],,{||oWizard:oMPanel[2]:Refresh()},,,,.T.,,,,,,,,,'nCmbAmb') //1-Produção#2-Homologação    
		                                            
	oSayUrl := TSay():New(080,010,{||STR0010},oWizard:oMPanel[2],,/*oFont*/,,,,.T.,CLR_BLUE,,060,008) //Url Totvs Sped
	oGetUrl := TGet():New(090,010,{|u| If(PCount()>0,cUrl:=u,cUrl)},oWizard:oMPanel[2],270,008,"",,,,,,,.T.,,,,,,,,,,"cUrl")
		
	CREATE PANEL oWizard  ;
		HEADER STR0001 ; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| .T.} ;
		NEXT {|| TAFCTrsf(@oCombo:nAt,@cCert,@cKey,@cPassWord,@cSlot,@cLabel,@cModulo,@cIdHex)} ;
		PANEL

	@ 005,010 SAY STR0013 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe o tipo de certificado digital"
	@ 005,105 COMBOBOX oCombo VAR cCombo ITEMS {STR0014,STR0015,STR0016} SIZE 120,010 OF oWizard:oMPanel[3] PIXEL //"Formato Apache(.pem)"###"Formato PFX(.pfx ou .p12)"###"HSM"
	@ 020,010 SAY STR0017 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe o nome do arquivo do certificado digital"
	@ 030,010 GET cCert SIZE 240,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt <> 3
	TButton():New( 030,250,STR0041,oWizard:oMPanel[3],{||cCert := cGetFile(IIF(oCombo:nAt == 1,STR0042,STR0044),STR0043,0,"",.T.,GETF_LOCALHARD),.T.},29,12,,oWizard:oMPanel[3]:oFont,,.T.,.F.,,.T., ,, .F.) //"Drive:"###"Arquivos .PEM |*.PEM","Selecione o certificado"
	@ 050,010 SAY STR0018 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe o nome do arquivo da private key"
	@ 060,010 GET cKey SIZE 240,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt == 1
	TButton():New( 060,250,STR0041,oWizard:oMPanel[3],{||cKey := cGetFile(STR0042,STR0043,0,"",.T.,GETF_LOCALHARD),.T.},29,12,,oWizard:oMPanel[3]:oFont,,.T.,.F.,,.T., ,, .F.) // //"Drive:"###"Arquivos .PEM |*.PEM","Selecione o certificado"
	@ 080,010 SAY STR0019 SIZE 100,010 PIXEL OF oWizard:oMPanel[3] //"Slot do certificado digital"
	@ 080,100 GET cSlot SIZE 060,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt == 3 PICTURE "9999"
	If lUsaIdHex
		@ 095,010 SAY STR0045 SIZE 100,010 PIXEL OF oWizard:oMPanel[3] //"ID Hex do certificado digital"
		@ 095,100 GET cIdHex SIZE 060,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt == 3
	Else
		@ 095,010 SAY STR0020 SIZE 100,010 PIXEL OF oWizard:oMPanel[3] //"Label do certificado digital"
		@ 095,100 GET cLabel SIZE 060,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt == 3          
	EndIF	
	@ 110,010 SAY STR0021 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe senha do arquivo digital"
	@ 110,110 GET cPassWord SIZE 060,010 PIXEL OF oWizard:oMPanel[3] PASSWORD
	@ 125,010 SAY STR0022 SIZE 270,010 PIXEL OF oWizard:oMPanel[3] //"Informe o nome do arquivo do modulo HSM"
	@ 125,120 GET cModulo SIZE 100,010 PIXEL OF oWizard:oMPanel[3] WHEN oCombo:nAt == 3
    
	aEval(aParam,{|x|aAdd(aAuxPar,x[1]),nI++})
		
	CREATE PANEL oWizard  ;
		HEADER STR0001 ; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE ""	;
		BACK {|| .T.} ;
		NEXT {||IIf(TAFCMail(1,aAuxPar[1],aAuxPar[2],aAuxPar[3],aAuxPar[4],aAuxPar[5],aAuxPar[6],aAuxPar[7],aAuxPar[8],aAuxPar[9]),FGravaSx6(aParam),.F.)} ;
		PANEL
	 		
	ParamBox(aPerg,"SPED - NFe",@aAuxPar,,,,,,oWizard:oMPanel[4],"SPEDNFESMTP",.T.,.T.)
	
	CREATE PANEL oWizard  ;
		HEADER STR0001; //"Assistente de configuração da Nota Fiscal Eletrônica"
		MESSAGE "";
		BACK {|| .T.} ;
		FINISH {|| lOk := .T.} ;
		PANEL
	@ 010,010 GET aTexto[2] MEMO SIZE 270, 115 READONLY PIXEL OF oWizard:oMPanel[5]
	
	ACTIVATE WIZARD oWizard CENTERED
Else
	Help( "", 1, "SEMPERM" )
EndIf

Return Nil     


//-------------------------------------------------------------------
/*/{Protheus.doc} FGravaSx6
Grava Informações na SX6

@author Evandro dos Santos Oliveira
@since 19/05/2014
@version 1.0 

@aParam - [1]Valor
		  [2]Nome do parâmetro
		  [3]Encode64?	

@return Nil 
/*/
//-------------------------------------------------------------------
Static Function FGravaSx6(aParam)  

	Local nX := 0
	
	For nX := 1 To Len(aParam)  
		PutMV(aParam[nX][2],IIf(aParam[nX][3],Encode64(&("mv_par" + StrZero(nX,2))),&("mv_par" + StrZero(nX,2))))
	Next nX   
	
Return .T.    
