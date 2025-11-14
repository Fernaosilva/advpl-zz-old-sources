#INCLUDE "smallerp.ch" 
#include "protheus.ch"
#include "sdmenu.ch"
#include "sdic.ch"
#include "shell.ch"
#include "ISAMQry.ch"

Static __oMainApp
Static __aMainMenu := {}
Static aAcessos
Static cAcesso := ""

//----------------------------------------

Main Function First(cUser,cPassword)

Return SmallErp(cUser,cPassword)

//----------------------------------------

Function SmallERP(cUser, cPassword)
//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	//Inicializa as variáveis principais
	CriaPublica()
Else
Public dDataBase := DATE()
Public cPaisLoc  := GetSmlString("PAISLOC","BRA")
Public cAliasEsp := GetAliasEsp()   //Variável Pública que conterá todas as tabelas específicas do First
									//Usado na função xFilial - por Daniel Matos em 06/06/08
									
//If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO" - comentado (Daniel M.) - Unificacao 
	__xchghcons({{"Protheus 8","First"},{"Protheus","First"},{"Microsiga","First"}})
//EndIf

SetSmallEnv()
EndIf
LoadMenu(.T.)

__oMainApp := SApplication():New()
__oMainApp:bValid := {|| Final(,,.T.)}
__oMainApp:bKillApp := {|| Final()}
__oMainApp:bInit  := {|| Processa({|| MainInit()},STR0167) }
If !FindFunction("FWPoliceLoad")
__oMainApp:SetMenu(__aMainMenu)
EndIf
__oMainApp:Activate(cUser,cPassword)

Return

//----------------------------------------

Function MainInit()
Local lIni400
Local dData //projeto BSB - descomentado (Daniel M.) - Unificacao 
Local cDirBSB, cDirA, cDirB, cDirC //projeto BSB - descomentado (Daniel M.) - Unificacao
Local cGrupos	:=	""
Local cTmp		:=	""
Local aInfo	:=	{}
Local nX
Local oUser := SmUserUtil():New()
cAliasEsp := GetAliasEsp()

If cPaisLoc <> "BRA"
	ProcRegua(19)
Else
	ProcRegua(16)
EndIf

//Se está com novo patch de lib
If !FindFunction("FWPoliceLoad")
IncProc(STR0154)  //"Efetuando conexao com o servidor"
Connect() 									   
EndIf
IncProc()
DelArqTmp()
IncProc(STR0155)  //"Verificando banco de dados"
OpenData()
IncProc()
SMChkVer()
IncProc()
SMUpdate()
IncProc()
ChkCFO()
ChkGRPCST()
IncProc()
ChkSAC()
IncProc()
ChkSAH()
IncProc()
ChkSA8()

IncProc()
SMCNAB()

DbSelectArea("DA0")
DA0->(dbSetOrder(1))
If DA0->(!dbSeek(xFilial("DA0")+"001")) .And. DA0->(!dbSeek(xFilial("DA0")+"002"));
	.And. DA0->(!dbSeek(xFilial("DA0")+"003")) 
		FAtuTabPrc()
EndIf

IncProc()
M1A090Pop_Exerc()
IncProc()
ChkSF5() 
IncProc()
ChkRMO()
If cPaisLoc <> "BRA"
	IncProc() 
	CriaSFB()
	IncProc()
	CriaSF4()
	IncProc()
	CriaSFC()
	IncProc()
	CriaSFG()
EndIf

IncProc(STR0156)  //"Verificando licença da empresa"
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO" //inserido (Daniel M.) - Unificacao 
	ChkSmallLic()     // Apenas para testar o arquivo de licenças do cliente
Else
	If !ChkSmallLic(.T.)
		ChkSmallLic()
	EndIf 
EndIf

//IncProc(STR0157)  //"Inicializando configurações do sistema"
//SMIniCFG(.F.)

dbSelecTArea("SX6")
lIni400 := GetMv("MV_INIINDC", .F., "2") == "1"


If FindFunction("FWGetProduct") .And. !(FWGetProduct() $ "RM|UO") //inserido (Daniel M.) - Unificacao
	// projeto BSB
	dData := CtoD(GetMv("MV_DATARQ"))
	If Date() != dData
		GetMv( "MV_DATARQ" )
		RecLock( "SX6",.F. )
		SX6->X6_CONTEUD := DtoC(Date())
		msUnlock()
	
		GetMv( "MV_NROARQ" )
		RecLock( "SX6",.F. )
		SX6->X6_CONTEUD := "000000"
		msUnlock()
	EndIf
	
	cDirBSB := GetMv( "MV_DRCNAB" )
	If Right( Alltrim( cDirBSB ),1 ) != "\"
		cDirBSB += "\"
	EndIF
	
	cDirA := cDirBSB + GetEnvServer() + "\" + "REMESSA\"
	cDirB := cDirBSB + GetEnvServer() + "\" + "RETORNO\"
	cDirC := cDirBSB + GetEnvServer() + "\" + "EXTRATO\"
	MakeDir( cDirBSB )
	MakeDir( cDirA   )
	MakeDir( cDirB   )
	MakeDir( cDirC   )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Usuario                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PswOrder(1)
PswSeek(__oMainApp:cUserID)
AAdd(aInfo,PswRet())
cGrupos		:=	RETPROFDEF(cUsuario(),"GRUPOS","ACCESS",cUsuario())        
While !Empty(cGrupos)
	cTmp	:=	Substr(cGrupos,1,6)
	cGrupos	:=	Substr(cGrupos,8)     
	If PswSeek(cTmp)
		AAdd(aInfo,PswRet())
	Endif
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona Usuario                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PswOrder(1)
PswSeek(__oMainApp:cUserID)

For nX:= 1 To Len(aInfo)
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		If isAdmin(cUsuario()) .Or. Substr(aInfo[nX, 2, 5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",4,5),1) == "S" 
			cAliasEsp := GetAliasEsp()
			M040CHECK() // Transacoes programadas
			Exit
		EndIf
	Else
		If Substr(aInfo[nX,5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",4,5),1) == "S" 
			cAliasEsp := GetAliasEsp()
			M040CHECK() // Transacoes programadas
			Exit
		EndIf
	EndIf
Next

//Verifica se deve exibir a tela com as atualizacoes
If FindFunction("M4A070Str")
	M4A070Str(.T.)
EndIf

//Roda todos os aceleradores do sistema
//Tabelas atualizadas:
//SF4, SE6, CTT, SED, SA7, CC2, CT1, CT5, CVA, SEI, SEJ, SEO, ST3, SXV, SZ6, SZ7

Acelerador()
If FindFunction("FWdbCloseAll")
	FWdbCloseAll()
Else
	dbCloseAll()
	Disconnect()
EndIf
// Colocada verificacao temporaria "hard code" para liberar acesso ao Administrador 
If lIni400 
	For nX:= 1 To Len(aInfo)
		//Se está com novo patch de lib
		If FindFunction("FWPoliceLoad")
			//If LEN(aInfo[nX]) > 2 .And. ( !Empty( Ascan( aInfo[nX,4], "FIN" ) ) .Or. aInfo[nX,1] == "000000" )  
				If Substr(aInfo[nX, 2,5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",3,4),1) == "S"
					__oMainApp:Execute("Indicadores de Gestão","SM1M400") 
					Exit	
				EndIf
			//EndIf
		Else
		If LEN(aInfo[nX]) > 2 .And. ( !Empty( Ascan( aInfo[nX,4], "FIN" ) ) .Or. aInfo[nX,1] == "000000" )  
			If Substr(aInfo[nX,5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",3,4),1) == "S"
				__oMainApp:Execute("Indicadores de Gestão","SM1M400") 
				Exit	
			EndIf
		EndIf
		EndIf
	Next
Endif

Return

//----------------------------------------

Function SetMainApp(oApp)
__oMainApp := oApp
Return

//----------------------------------------

Function GetMainWnd()
Return __oMainApp:oWnd

//----------------------------------------

Function dDataBase()
Local dRet

//Quando for job, sempre irá assumir a data atual
If GetRemotetype() == -1
	dRet := Date()
Else
	dRet := __oMainApp:dDataBase
EndIf

Return  dRet

//----------------------------------------

Function cUsuario()
Local cUser := "admin"

If ValType(__oMainApp) == "O"
	cUser := __oMainApp:cUser
	If Empty(cUser)
		cUser := "admin"
	EndIf
EndIf


Return cUser

//----------------------------------------

Function GetMainApp()
Return __oMainApp

//----------------------------------------

Function FunName()
Local cFunName  := ""

If ValType(__oMainApp) == "O"
	cFunName := __oMainApp:cFunName
EndIf

Return cFunName

//----------------------------------------

Function VersaoRPO()
Return "12.04"

//----------------------------------------

Function SetFunName(cFunName)
Local cFunOld := __oMainApp:cFunName

__oMainApp:cFunName := cFunName
Return cFunOld 

//----------------------------------------

Function Abertura(cCredential)
//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	__oMainApp:cCredential := cCredential
EndIf
ValPsw(.F.)
LoadMenu() 
Connect()
OpenData()

SET KEY VK_F1 TO HelProg()
Return

//----------------------------------------

Function ValPsw(lMainThread)
Local cMsg
Local lValPsw := .T.
//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	If !__oMainApp:VldCredential(@cMsg)
		Final(cMsg) //"Usuário ou Senha inválido"
	EndIf
Else
	lValPsw := ValPsw_(lMainThread)
EndIf
Return lValPsw

Static Function ValPsw_(lMainThread)
Local lValPsw := .F.
Local cExec
Local lMsg

DEFAULT lMainThread := .T.

PswOrder(2)
If PswSeek(__oMainApp:cUser) .and. PswName(__oMainApp:cPassword)
	__oMainApp:cUserID := PswRetAll()[1]  		
    
	If(!__oMainApp:cUserID=="000000")
		If (InvalidUser(__oMainApp:cUser))			
			MsgInfo(STR0058) //"Usuário ou Senha inválido"
			return .F.
		EndIf
	EndIf      
		

	If lMainThread .and. ChkSmallLic(.T.)
		cExec := "U_SMLICMSG"
		If FindFunction(cExec)
			lMsg := &cExec.(CompanyInfo("M0_CNPJ"),,)
			If ValType(lMsg) <> "L"
				lMsg := NIL
			EndIf
		EndIf

		If CheckStation(CompanyName(.T.),GetLicense(),lMsg)
			cExec := "U_SMLOGIN"
			If FindFunction(cExec)
				lValPsw := &cExec.(CompanyInfo("M0_CNPJ"),,)
				If ValType(lValPsw) <> "L"
					lValPsw := .F.
				EndIf
			Else
				lValPsw := .T.
			EndIf
		Else
			If lMainThread
				MsgStop(STR0086)	//"O número de estações simultaneas permitidas foi excedido"
			Else
				Final(STR0086)	//"O número de estações simultaneas permitidas foi excedido"
			EndIf
		EndIf
	Else
		lValPsw := .T.
	EndIf
Else
	If lMainThread
		MsgInfo(STR0058) //"Usuário ou Senha inválido"
	Else
		Final(STR0058) //"Usuário ou Senha inválido"
	EndIf
EndIf
Return lValPsw


//-------------------------------------------------------------------
/*/{Protheus.doc} InvalidUser
Verifica se o usuário tem acesso ao sistema, se existir o usuário/senha
mas não existir profile, é criado um registro novo na tabela de profile

@param cUser Tipo: CHARACTER nome do usuário
@author Felipe Leno
@since 10/09/2012

/*/
//-------------------------------------------------------------------
Static Function InvalidUser(cUser)
Local lInvalid:= .F.


//Procura usuário no profile
If(!FindProfDef(AllTrim(cUser),"MENU","ACCESS",AllTrim(cUser)) .AND.;
			!FindProfDef(AllTrim(cUser),"GRUPOS","ACCESS",AllTrim(cUser)))
			
	//Se não encontrou, recria profile e tenta novamente.
	UpdProfUsr({},cUser)
	
	//Se não encontrar novamente, é porque realmente não existe
	If(!FindProfDef(AllTrim(__oMainApp:cUser),"MENU","ACCESS",AllTrim(__oMainApp:cUser)) .AND.;
			!FindProfDef(AllTrim(__oMainApp:cUser),"GRUPOS","ACCESS",AllTrim(__oMainApp:cUser)))
		lInvalid:= .T.
	EndIf	
EndIf	

Return lInvalid

//----------------------------------------
Function LoadMenu(lMain, lNoLoad)
Local ni,nj
Local aInfo
Local aNewMnu := {}
Local aDocs
Local nRemoteType := GetRemoteType()	//-1 = sem remote/ 0 = delphi/ 1 = QT windows/ 2 = QT Linux
Local aUsrAcs
Local lIsRm := (FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO")
Local oLicence := SmGetLicense()
Local cHomolog := " (HOMOLOGAÇÃO)"
DEFAULT lMain := .F.
Default lNoLoad := .F.

If lMain .Or. Len(__aMainMenu) == 0

	aDocs := APDirDocs()
			
		SDMENU __aMainMenu
		
			SDMENUITEM STR0001 ID "010" //"Cadastros"
			SDMENU
				SDMENUITEM STR0211 ID "010010"	LOCKED //"Básico"
				SDMENU
					SDMENUITEM STR0002 ID "010010010" LOCKED ACTION "SM1A010" //"Pessoa"
					If FindFunction("SM2A230")
						SDMENUITEM STR0269 ID "010010230" LOCKED ACTION "SM2A230" //"Cliente"
					EndIf
					If FindFunction("SM2A240")
						SDMENUITEM STR0270 ID "010010240" LOCKED ACTION "SM2A240" //"Fornecedor"
					EndIf
					If FindFunction("SM2A250")
						SDMENUITEM STR0271 ID "010010250" LOCKED ACTION "SM2A250" //"Vendedor"
					EndIf
					If FindFunction("SM2A260")
						SDMENUITEM STR0272 ID "010010260" LOCKED ACTION "SM2A260" //"Transportadora"
					EndIf
					SDMENUITEM STR0010 ID "010010020" LOCKED ACTION "SM2A010" //"Produto"
					If oLicence:Homolog()
						SDMENUITEM STR0010 + cHomolog ID "010010025" LOCKED ACTION "SM2A290MVC" //"Produto (Homologação)"
					EndIf
					SDMENUITEM STR0009 ID "010010030" LOCKED ACTION "SM2A020" //"Grupo de Produto"
					SDMENUITEM STR0257 ID "010010210" LOCKED ACTION "SM2A210" //"Produto X Fornecedor"
					SDMENUITEM STR0317 ID "010010330" LOCKED ACTION "SM2A320" //"Produto X Cliente"
					SDMENUITEM STR0012 ID "010010040" LOCKED ACTION "SM2A050MVC" PAISLOC "BRA"  //"Tipos de Entrada Saida"
					SDMENUITEM STR0281 ID "010010270" LOCKED ACTION "SM2A280" //"TES Inteligente"
					SDMENUITEM STR0012 ID "010010041" LOCKED ACTION "SM2A051" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Tipos de Entrada Saida"
					SDMENUITEM STR0013 ID "010010050" LOCKED ACTION "SM2A060" //"CFOP"
					SDMENUITEM STR0011 ID "010010060" LOCKED ACTION "SM2A040" //"Condição de Pagamento"
					SDMENUITEM STR0174 ID "010010070" LOCKED //"Centro de Custo"	  
					SDMENU                          
						SDMENUITEM STR0174 ID "010010070010" LOCKED ACTION "SM1A200" //"Centro de Custo"	  
						SDMENUITEM STR0175 ID "010010070020" LOCKED ACTION "SM1A210" //"Criterios de Rateio	  
					SDENDMENU
					SDMENUITEM STR0005 ID "010010080" LOCKED ACTION "SM1A030" //"Categoria Financeira"
					SDMENUITEM STR0212 ID "010010090" LOCKED ACTION "SM4M120" //"Tabela de Preço"
					SDMENUITEM STR0004 ID "010010100" LOCKED ACTION "SM1A020" //"Banco"
					SDMENUITEM STR0003 ID "010010110" LOCKED ACTION "SM1A040" //"Endereço Alternativo"
					SDMENUITEM STR0120 ID "010010120" LOCKED ACTION "SM1A090" //"Exercício"
					SDMENUITEM STR0006 ID "010010130" LOCKED ACTION "SM1A050" //"Moeda"
					SDMENUITEM STR0007 ID "010010140" LOCKED ACTION "SM1A060" //"Feriado"
					SDMENUITEM STR0163 ID "010010150" LOCKED ACTION "SM1A170" //"Região"
					SDMENUITEM STR0166 ID "010010160" LOCKED ACTION "SM1A180" //"Ramo de Atividade"
					SDMENUITEM STR0008 ID "010010170" LOCKED ACTION "SM2A030" //"Unidade de Medida"
					SDMENUITEM STR0169 ID "010010180" LOCKED ACTION "SM2A110" //"Armazém"
					SDMENUITEM STR0247 ID "010010190" LOCKED ACTION "SM2A160" //"Regra de Comissão"
					SDMENUITEM STR0254 ID "010010200" LOCKED ACTION "SM2A200" //"Tecnico"
					SDMENUITEM STR0260 ID "010010220" LOCKED ACTION "SM2A220MVC" //"Município"
					SDMENUITEM STR0279 ID "010010270" LOCKED ACTION "SM2A270" //"NCM e NBS"
					SDMENUITEM STR0307 ID "010010280" LOCKED ACTION "SM2A310" //"Departamento de produtos"
					If oLicence:nProdID == 18 //Apenas se for Fly01
						SDMENUITEM STR0310 ID "010010290" LOCKED ACTION "SMBANDCARD" //"Bandeiras de Cartão"
						SDMENUITEM STR0311 ID "010010300" LOCKED ACTION "SMOPERACARD" //"Operadoras de pagamento"
						SDMENUITEM STR0312 ID "010010310" LOCKED ACTION "SMFORMAPAG" //"Formas de pagamento"
						SDMENUITEM STR0314 ID "010010320" LOCKED ACTION "SMSERIES" //"Séries de nota"
					EndIf
				SDENDMENU
				SDMENUITEM STR0213 ID "010020" LOCKED //"Avançado"
				SDMENU
					SDMENUITEM STR0214 ID "010020010"	LOCKED 
					SDMENU
						SDMENUITEM STR0103 ID "010020010010" LOCKED ACTION "SM2A100" PAISLOC "BRA" //"Grupo de Tributacao"    		
						SDMENUITEM STR0077 ID "010020010020" LOCKED ACTION "SM2A090" PAISLOC "BRA" //"Excecao Fiscal"  
						SDMENUITEM STR0171 ID "010020010030" LOCKED ACTION "SM2A170" PAISLOC "BRA" //"Substituicao Tributaria"
						SDMENUITEM STR0068 ID "010020010040" LOCKED ACTION "SM2A070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impostos"
						SDMENUITEM STR0076 ID "010020010050" LOCKED ACTION "SM2A080" PAISLOC "ARG" //"Ret. Percep. Imposto"
						SDMENUITEM STR0077 ID "010020010060" LOCKED ACTION "SM2A081" PAISLOC "MEX/URU" //"Excecao Fiscal"
						SDMENUITEM STR0098 ID "010020010070" LOCKED ACTION "SM2A084" PAISLOC "PAR" //"Retencao de Impostos"
						SDMENUITEM STR0078 ID "010020010080" LOCKED ACTION "SM2A082" PAISLOC "COL" //"ImpostoxZ.Fiscal"
						SDMENUITEM STR0078 ID "010020010090" LOCKED ACTION "SM2A083" PAISLOC "EUA" //"ImpostoxZ.Fiscal"
					SDENDMENU
	 				SDMENUITEM STR0184 ID "010020020" LOCKED //"Grade de Produto"
					SDMENU
						SDMENUITEM STR0185 ID "010020020010" LOCKED ACTION "SM2A121" //"Tabelas de Grade"
						SDMENUITEM STR0184 ID "010020020020" LOCKED ACTION "SM2A120" //"Grade de Produto"
					SDENDMENU
		   			SDMENUITEM STR0215 ID "010020030" LOCKED //"Comunicacao Bancaria - CNAB"
					SDMENU
						SDMENUITEM STR0200 ID "010020030010" LOCKED ACTION "SM1A190" //"Convênio Banco Empresa"
						SDMENUITEM STR0132 ID "010020030020" LOCKED ACTION "SM1A100" //"Parametros Bancos"
						SDMENUITEM STR0216 ID "010020030030" LOCKED ACTION "SM1A120" //"Rejeicoes CNAB"
						SDMENUITEM STR0135 ID "010020030040" LOCKED ACTION "SM1A130" //"Tipos de Títulos"
						SDMENUITEM STR0137 ID "010020030050" LOCKED ACTION "SM1A150"  //"Situacao de Cobranca"						
						SDMENUITEM STR0217 ID "010020030060" LOCKED ACTION "SM1A140MVC" //"Ocorr.CNAB Bancos x Sistema"
						//SDMENUITEM "Arquivo Retorno Cobranca"  ID "05001013010" LOCKED ACTION "SM1M200" 
						//"Trata Arq.Retorno Cobranca"
						//SDMENUITEM "Arquivo Retorno Pagamentos" ID "05001013010" LOCKED ACTION "SM1M210" //"Trata Arq.Retorno Pagamentos"
						//SDMENUITEM STR0133 ID "05001013020" LOCKED ACTION "SM1A110" //"Ocorrencias CNAB"
					SDENDMENU
					SDMENUITEM STR0199 ID "010020040" LOCKED ACTION "SM4A040" //"Fórmula"
					SDMENUITEM STR0308 ID "010020090" LOCKED ACTION "SM1A270"//"Enquadramento Legal IPI"
					SDMENUITEM STR0219 ID "010020050" LOCKED ACTION "SM1A260"//"Tipo de Serviço"
					SDMENUITEM STR0198 ID "010020060" LOCKED
					SDMENU
						SDMENUITEM STR0193 ID "010020060010" LOCKED ACTION "SM1A220" //"Plano de Contas"
						SDMENUITEM STR0194 ID "010020060020" LOCKED ACTION "SM1A240" //"Tipos de Lançamento Padrão"
						SDMENUITEM STR0195 ID "010020060030" LOCKED ACTION "SM1A230" //"Lançamento Padrão"
					SDENDMENU
					SDMENUITEM STR0179 ID "010020070" LOCKED ACTION "SM4A020" PAISLOC "BRA" //"Numeração Documento"
					If CompanyInfo("OCCURS") == "S"
						SDMENUITEM STR0115 ID "010020080" LOCKED//"Ocorrências"
						SDMENU
							SDMENUITEM  STR0116 ID "010020080010" LOCKED ACTION "SM1A070" // "Tipos de Ocorrências"
							SDMENUITEM  STR0117 ID "010020080020" LOCKED ACTION "SM1A080" // "Registro de Ocorrências"
						SDENDMENU
					EndIf
				SDENDMENU
			SDENDMENU                                                                            
			
		
			SDMENUITEM STR0014 ID "020" LOCKED MODNAME "COM" //"Compras"
			SDMENU
			
				SDMENUITEM STR0015 ID "020010" LOCKED //"Atualizações"
				SDMENU
					SDMENUITEM STR0016 ID "020010010" LOCKED ACTION "SM2M010" //"Solicit. de Compras"
					SDMENUITEM STR0017 ID "020010020" LOCKED ACTION "SM2M020" //"Solic.p/Ponto Pedido"
					SDMENUITEM STR0189 ID "020010025" LOCKED //"Cotação de Compras"
					SDMENU
						SDMENUITEM STR0190 ID "02001002510" LOCKED ACTION "SM2A130" //"Gera Cotação"
						SDMENUITEM STR0191 ID "02001002520" LOCKED ACTION "SM2A140" //"Atualiza Cotação"
						SDMENUITEM STR0192 ID "02001002530" LOCKED ACTION "SM2A150" //"Analisa Cotação"
					SDENDMENU	   								
					SDMENUITEM STR0018 ID "020010030" LOCKED ACTION "SM2M030" //"Pedido de Compra"
					SDMENUITEM  {|| ChkRem(1)} ID "020010040" LOCKED ACTION "SM2M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
					SDMENUITEM  {|| ChkRem(2)} ID "020010050" LOCKED ACTION "SM2M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      			
					SDMENUITEM STR0019 ID "020010060" LOCKED ACTION "SM2M040" //"Documento de Entrada"
					If oLicence:Homolog()
						SDMENUITEM STR0019 + cHomolog ID "020010061" LOCKED ACTION "SM2M040MVC" //"Documento de Entrada"
					EndIf
					SDMENUITEM STR0070 ID "020010070" LOCKED ACTION "SM2M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Fornec."			   
					SDMENUITEM STR0071 ID "020010080" LOCKED ACTION "SM2M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Fornec."						
					SDMENUITEM STR0237 ID "020010090" LOCKED ACTION "SM2M116" //"Conhecimento de Frete"
				SDENDMENU
		
				SDMENUITEM STR0020 ID "020020" LOCKED //"Consultas"
				SDMENU
					SDMENUITEM STR0022 ID "020020010" LOCKED ACTION "SM2C010" //"Acomp.Solic.de Compras"
					SDMENUITEM STR0023 ID "020020020" LOCKED ACTION "SM2C020" //"Acomp.Ped. de Compras"
					SDMENUITEM STR0024 ID "020020030" LOCKED ACTION "SM2C040" //"Boletim de Entrada"
					SDMENUITEM STR0018 ID "020020040" LOCKED ACTION "SM2C050" //"Pedido de Compra"
					SDMENUITEM {|| ChkRem(3)} ID "020020050" LOCKED ACTION "SM2C070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Entrada"															
					SDMENUITEM STR0025 ID "020020060"	LOCKED ACTION "SM2C060" //"Rel. Notas Fiscais"			
					SDMENUITEM {|| ChkRem(5)} ID "020020070" LOCKED ACTION "U_IMPRREM" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impressao de Remito"                        			
					SDMENUITEM STR0089 ID "020020080" LOCKED ACTION "U_IMPRNF" //"Impressao da NF"			
					SDMENUITEM STR0104 ID "020020090" LOCKED ACTION "SM2C080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
					SDMENUITEM STR0114 ID "020020100" LOCKED ACTION "U_IMPRCOMP" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    	
					SDMENUITEM STR0182 ID "020020110" LOCKED ACTION "SM2C090" //"Pedido de Compra (Layout de Impressão)"
					SDMENUITEM STR0251 ID "020020120" LOCKED ACTION "SM2C100"//"Cotação de Compras"
					SDMENUITEM STR0252 ID "020010121" LOCKED ACTION "sm2c110" //"Ponto de Pedido"
					SDMENUITEM STR0235 ID "020020130" LOCKED ACTION "SM4C140" //"Curva ABC por fornecedor" 
					SDMENUITEM STR0238 ID "020020140" LOCKED ACTION "SM2C116" //"NFs Originais X NFs Frete"					
				SDENDMENU
			SDENDMENU
		
			SDMENUITEM STR0026 ID "030" LOCKED MODNAME "EST" //"Estoque"
			SDMENU
		
				SDMENUITEM STR0015 ID "030010" LOCKED //"Atualizações"
				SDMENU
					SDMENUITEM STR0062 ID "030010010" LOCKED ACTION "SM3M010" //"Tipo de Movimentação"
					SDMENUITEM STR0027 ID "030010020" LOCKED ACTION "SM3M020" //"Saldos Iniciais"
					SDMENUITEM STR0028 ID "030010030" LOCKED ACTION "SM3M030" //"Saldos em Estoque"
					SDMENUITEM STR0030 ID "030010040" LOCKED ACTION "SM3M040" //"Internos"
					SDMENUITEM STR0029 ID "030010050" LOCKED ACTION "SM3M050" //"Estrutura"
					If oLicence:HasProduction()
						SDMENUITEM STR0031 ID "030010060" LOCKED ACTION "SM3M060" //"Ordem de Produção"
						SDMENUITEM STR0240 ID "030010130" LOCKED ACTION "SM3M140" //"Geração de Ordem de Produção"
						SDMENUITEM STR0032 ID "030010070" LOCKED ACTION "SM3M070" //"Ajuste de Empenhos"
					Endif
					SDMENUITEM STR0033 ID "030010080" LOCKED ACTION "SM3M080" //"Transferência"
					SDMENUITEM STR0176 ID "030010090" LOCKED ACTION "SM3M120" //"Inventário"
					If oLicence:Homolog()
						SDMENUITEM STR0176 + cHomolog ID "030010090" LOCKED ACTION "SM3M120MVC" //"Inventário"
					EndIf
					SDMENUITEM STR0108 ID "030010100" LOCKED ACTION "SM3M100" //"Recálculo Sdo Estoque" 
					SDMENUITEM STR0127 ID "030010110" LOCKED ACTION "SM3M320" //"Custo de Reposição"
					SDMENUITEM STR0088 ID "030010120" LOCKED ACTION "SM3M090" //"Fechamento"
					If oLicence:HasProduction()
						SDMENUITEM STR0265 ID "030010140" LOCKED ACTION "SM3M350" //"Explosão"
					EndIf
				SDENDMENU
		
				SDMENUITEM STR0020 ID "030020" LOCKED //"Consultas"
				SDMENU
					SDMENUITEM STR0021 ID "030020010" LOCKED ACTION "SM3C010" //"Consulta Produto"
					SDMENUITEM STR0029 ID "030020020" LOCKED ACTION "SM3C020" //"Estrutura"
					SDMENUITEM STR0028 ID "030020030" LOCKED ACTION "SM3C050" //"Saldos em Estoque"
					SDMENUITEM STR0037 ID "030020040" LOCKED ACTION "SM3C900"  //"Kardex"
					SDMENUITEM STR0165 ID "030020050" LOCKED ACTION "SM3C910"  //"Kardex por Dia"
					If oLicence:HasProduction()
	            		SDMENUITEM STR0031 ID "030020060" LOCKED ACTION "SM3C820"  //"Ordem de Produção"
	            	EndIf          
	            	SDMENUITEM STR0188 ID "030020070" LOCKED ACTION "SM3C340"  //"Poder de/Em Terc."  	            	
	            	SDMENUITEM STR0196 ID "030020080" LOCKED ACTION "SM3C350"  //"Reg. Kardex Mod 3"
	            	SDMENUITEM STR0197 ID "030020090" LOCKED ACTION "SM3C360"  //"Reg. Invent. Mod 7"
					SDMENUITEM STR0228 ID "030020100" LOCKED ACTION "SM3C930"  //"Rastro"
					SDMENUITEM STR0232 ID "030020110" LOCKED ACTION "SM1C210" //"Consumo Mensal"
					SDMENUITEM STR0236 ID "030020120" LOCKED ACTION "SM3C400" //"Fechamento"
					SDMENUITEM STR0241 ID "030020130" LOCKED ACTION "SM3C285" //"Conf. Inventário"
					If oLicence:HasProduction()
						SDMENUITEM STR0266 ID "030020140" LOCKED ACTION "SM3C940" //"Explosão por Item"
						SDMENUITEM STR0267 ID "030020150" LOCKED ACTION "SM3C950" //"Explosões"
						SDMENUITEM STR0268 ID "030020160" LOCKED ACTION "SM3C960" //"Apontamentos de Produção"
					EndIf
					SDMENUITEM STR0306 ID "030020170" LOCKED ACTION "SmPergSelo" //"Relatório de selos"
				SDENDMENU
			SDENDMENU
		
			SDMENUITEM STR0038 ID "040" LOCKED MODNAME "FAT" //"Faturamento"
			SDMENU
		
				SDMENUITEM STR0015 ID "040010" LOCKED //"Atualizações"
				SDMENU
					If oLicence:HasServiceOrder()
						SDMENUITEM "Ordem de Serviço" ID "040010010"	LOCKED ACTION "SMOS"
					EndIf 
					SDMENUITEM STR0065 ID "040010020" LOCKED ACTION "SM4M010"  //"Pedido de Venda"
					SDMENUITEM {|| ChkRem(1)} ID "040010030" LOCKED ACTION "SM4M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
					SDMENUITEM {|| ChkRem(2)} ID "040010040" LOCKED ACTION "SM4M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      						
					SDMENUITEM STR0067 ID "040010050" LOCKED ACTION "SM4M030" //"Documento de Saida"
					SDMENUITEM STR0128 ID "040010060" LOCKED ACTION "SM3M110" //"Formação Preço de Venda"
					SDMENUITEM STR0087 ID "040010070" LOCKED ACTION "SM4M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Fat. Automatica"			
					SDMENUITEM STR0072 ID "040010080" LOCKED ACTION "SM4M040" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Cliente"						
					SDMENUITEM STR0073 ID "040010090" LOCKED ACTION "SM4M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Cliente"			      			
					SDMENUITEM STR0181 ID "040010100" LOCKED ACTION "SM4A030" PAISLOC "BRA" //"NFe."   
					SDMENUITEM "NFSe"  ID "040010110" LOCKED ACTION "FISA022" PAISLOC "BRA"
					SDMENUITEM STR0249 ID "040010120" LOCKED ACTION "SM4M130" PAISLOC "BRA"   
					SDMENUITEM STR0282 ID "040010130" LOCKED ACTION "SPEDMANIFE" PAISLOC "BRA" //"Manifestação do Destinatário."
					SDMENUITEM STR0285 ID "040010140" LOCKED ACTION "SM4M400" PAISLOC "BRA"  // "Gestão de Venda"
				SDENDMENU
		
				SDMENUITEM STR0020 ID "040020" LOCKED //"Consultas"
		                           
				SDMENU
					SDMENUITEM STR0084 ID "040020010" LOCKED ACTION "SM4C030" //"Consulta NF Saída"
					SDMENUITEM STR0085 ID "040020020" LOCKED ACTION "SM4C040" //"Relatorio Comissões" 
					SDMENUITEM STR0162 ID "040020030" LOCKED ACTION "SM4C070" //"Relatorio Vendas"								
					SDMENUITEM STR0125 ID "040020040" LOCKED ACTION "SM4C150" //"Impressao do Pedido Venda"
					SDMENUITEM STR0089 ID "040020050" LOCKED ACTION "SMIMPNFFAT" //"Impressao da NF"
					SDMENUITEM STR0104 ID "040020060" LOCKED ACTION "SM4C060"   PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
					SDMENUITEM STR0114 ID "040020070" LOCKED ACTION "U_IMPRFAT" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    				
					SDMENUITEM {|| ChkRem(4)} ID "040020080" LOCKED ACTION "SM4C050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Saida"																		
					
					//Daniel Matos				
					SDMENUITEM STR0180 ID "040020090" LOCKED ACTION "SM4C100" PAISLOC "BRA" //"Correlação NF NSU"
					SDMENUITEM STR0183 ID "040020100" LOCKED ACTION "SM4C110"					
					SDMENUITEM STR0227 ID "040020110" LOCKED ACTION "SM4C120" //"Relatório de Pedido de Venda"
					SDMENUITEM STR0231 ID "040020120" LOCKED ACTION "SM1C200" //"Curva ABC"
					
					SDMENUITEM "Curva ABC por Produto Mensal" ID "040020260" LOCKED ACTION "SM4C270" //"Curva ABC por Produto Mensal"
					
					SDMENUITEM STR0234 ID "040020130" LOCKED ACTION "SM4C130" //"Curva ABC por cliente"
					SDMENUITEM STR0295 ID "040020250" LOCKED ACTION "SM4C260" //"Curva ABC por Vendedor"
					SDMENUITEM STR0233 ID "040020140" LOCKED ACTION "SM1C220" //"N.F. emitidas por cliente"
					SDMENUITEM STR0239 ID "040020150" LOCKED ACTION "SM1C230" //"Notas Fiscais emitidas"
					SDMENUITEM STR0243 ID "040020160" LOCKED ACTION "SM1C240" //"Etiquetas de Expedição(Layout de Impressão)"
					If oLicence:HasServiceorder()
						SDMENUITEM STR0246 ID "040020170" LOCKED ACTION "SM1C250" //"Relatório de Ordens de Serviço"
					Endif
					SDMENUITEM STR0248 ID "040020180" LOCKED ACTION "SM1C270" //"Minuta de Despacho"
					SDMENUITEM STR0250 ID "040020190" LOCKED ACTION "SM1C280" //"Impressão da Rotade Entrega"
					SDMENUITEM STR0277 ID "040020270" LOCKED ACTION "SM4C200" //"Faturamento/Venda Diária"
					SDMENUITEM STR0255 ID "040020200" LOCKED ACTION "SM4C160" //"Faturamento/Vendas Mensal"
					SDMENUITEM STR0256 ID "040020210" LOCKED ACTION "SM4C170" //"Tabela de Preço"
					If FindFunction("SM4C180")
						SDMENUITEM STR0261 ID "040020220" LOCKED ACTION "SM4C180" //"Resumo Fiscal da Faturamento"
					EndIf
					SDMENUITEM STR0264 ID "040020230" LOCKED ACTION "SM4C190" //"Laudo de análise"
					SDMENUITEM STR0284 ID "040020240" LOCKED ACTION "SM4C240" //"Comparativo tabela de preços"
					SDMENUITEM STR0286 ID "040020241" LOCKED ACTION "SM4C250" //"Relatório de Separação de Pedido de Venda"
				SDENDMENU
		
			SDENDMENU
		
			SDMENUITEM STR0039 ID "050" LOCKED MODNAME "FIN" //"Financeiro"
			SDMENU
		
				SDMENUITEM STR0015 ID "050010" LOCKED //"Atualizações"
				SDMENU
		
					SDMENUITEM STR0040 ID "050010010" LOCKED ACTION "SM1M010" //"Ctas a Receber"
					If oLicence:Homolog()
						SDMENUITEM STR0040 + cHomolog ID "050010011" LOCKED ACTION "SM1M010MVC" //"Ctas a Receber MVC"
					EndIf
					SDMENUITEM STR0041 ID "050010020" LOCKED ACTION "SM1M020" //"Ctas a Pagar"
					If oLicence:Homolog() 
						SDMENUITEM STR0041 + cHomolog ID "050010021" LOCKED ACTION "SM1M020MVC" //"Ctas a Pagar MVC"
					EndIf
					SDMENUITEM STR0242 ID "050010140" LOCKED ACTION "SM1M140" //"Manut. CNAB" 
					SDMENUITEM STR0170 ID "050010030" LOCKED ACTION "SM1M130" //"Manut. Comissões"
					SDMENUITEM STR0042 ID "050010040" LOCKED ACTION "SM1M060" //"Saldos Bancários"
					SDMENUITEM STR0043 ID "050010050" LOCKED ACTION "SM1M030" //"Mov. Bancário"
					SDMENUITEM STR0044 ID "050010060" LOCKED ACTION "SM1M040" //"Transações Prog."
					If oLicence:Homolog()
						SDMENUITEM STR0044 + cHomolog ID "050010190" LOCKED ACTION "SM1M040MVC" //"Transações Prog."
						SDMENUITEM "Histórico de transações programadas" + cHomolog ID "050010200" LOCKED ACTION "SMLANCAGEN" //"Transações Prog."
					EndIf
//					SDMENUITEM STR0045 ACTION "SM1M050" //"Orçamentos"
					SDMENUITEM STR0121 ID "050010070" LOCKED ACTION "SM1M110" //"OrctoXExercicio"
					SDMENUITEM STR0106 ID "050010080" LOCKED ACTION "SM1M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Ordem de Pago"			
					SDMENUITEM STR0092 ID "050010090" LOCKED ACTION "SM1M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Recibo"						
//					SDMENUITEM STR0097 ID "050010100" LOCKED ACTION "SM1M090" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Compensacao de Titulos" 			
					SDMENUITEM STR0109 ID "050010110" LOCKED ACTION "SM1M100" //"Recálculo Sdo Bancário"
					SDMENUITEM STR0153 ID "050010120" LOCKED ACTION "SM1M300" //"Importação de Arquivos QIF"   
					If oLicence:Homolog()
						SDMENUITEM STR0153 + cHomolog ID "050010170" LOCKED ACTION "SMIMPEXTR" //"Importação de Arquivos OFC/OFX"
						SDMENUITEM STR0315 + cHomolog ID "050010180" LOCKED ACTION "SMDRE" //"DRE"
					EndIf   
					SDMENUITEM STR0173 ID "050010130" LOCKED ACTION "SM1M021" //"Cheque Avulso"
					If FindFunction("SM1M310")
						SDMENUITEM STR0262 ID "050010150" LOCKED ACTION "SM1M310" //"Lançamentos Contábeis"
					EndIf
					SDMENUITEM STR0303 ID "050010160" LOCKED //"Rede"
					SDMENU
						SDMENUITEM STR0304 ID "050010160010" LOCKED ACTION "SmExEl" //"Extrato Eletronico"
					SDENDMENU 
					SDMENUITEM STR0316 ID "050010170" LOCKED ACTION "SmCheques" //"Importação de Arquivos QIF" 
					/*Else
						SDMENUITEM STR0143 	LOCKED 							  //"Comunicacao Bancaria - CNAB"
						SDMENU
							SDMENUITEM STR0201  LOCKED  						  //"Pagamentos"
							SDMENU
								SDMENUITEM STR0202  LOCKED ACTION "SM1M240" //"Bordero de Pagamentos"
								SDMENUITEM STR0203  LOCKED ACTION "M240SIS" //"Gera Arq.Remessa Pagamentos"
								SDMENUITEM STR0204  LOCKED ACTION "SM1M250" //"Trata Arq.Retorno Pagamentos"
								SDMENUITEM STR0205  LOCKED ACTION "SM1M251" //"Historico Remessa Pagamentos"
							SDENDMENU
							SDMENUITEM STR0206  LOCKED 						  //"Cobranca"
							SDMENU
								SDMENUITEM STR0207  LOCKED ACTION "SM1M260" //"Bordero de Cobranca"
								SDMENUITEM STR0208  LOCKED ACTION "M260SIS" //"Gera Arq.Remessa Cobranca"
								SDMENUITEM STR0209  LOCKED ACTION "SM1M280" //"Trata Arq.Retorno Cobranca" 
								SDMENUITEM STR0210  LOCKED ACTION "SM1M281" //"Historico titulos tratados"
							SDENDMENU
						SDENDMENU
					EndIf*/

				SDENDMENU
	
				SDMENUITEM STR0020 ID "050020" LOCKED //"Consultas"
				SDMENU
					SDMENUITEM STR0253 ID "050020001" LOCKED ACTION "SM1C010" //"Fluxo de Caixa Realizado"
					SDMENUITEM STR0047 ID "050020010" LOCKED ACTION "SM1C020" //"Fluxo de Caixa"
					SDMENUITEM STR0258 ID "050020220" LOCKED ACTION "SM1C290"//"Fluxo de Caixa por Cat.Fin."
					SDMENUITEM STR0048 ID "050020020" LOCKED ACTION "SM1C030" //"Extrato Bancário"
					SDMENUITEM STR0049 ID "050020030" LOCKED ACTION "SM1C040" //"Títulos a Receber"
					SDMENUITEM STR0050 ID "050020040" LOCKED ACTION "SM1C050" //"Títulos a Pagar"
					SDMENUITEM STR0051 ID "050020050" LOCKED ACTION "SM1C060" //"Títulos Baixados"
					//SDMENUITEM STR0091	ACTION "SM1C070" //"Orcado x Real"
					SDMENUITEM STR0121 ID "050020060" LOCKED ACTION "SM1C100" //"Relatorio OrctoXExercicio"
		           	SDMENUITEM STR0160 ID "050020070" LOCKED ACTION "SM1C110" //"Rastreamento de recebimentos"
		            SDMENUITEM STR0161 ID "050020080" LOCKED ACTION "SM1C120" //"Rastreamento por baixas" 
					SDMENUITEM STR0159 ID "050020090" LOCKED ACTION "u_IMPRBOL" //"Boleto Bancario"
					SDMENUITEM STR0090 ID "050020100" LOCKED ACTION "SM1C080"      PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Listagem Ordem Pago
					SDMENUITEM STR0111 ID "050020110" LOCKED ACTION "SM1C090"      PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Listagem Recibo
					SDMENUITEM STR0105 ID "050020120" LOCKED ACTION "U_IMPROP"     PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Impr. Ordem Pago
					SDMENUITEM STR0107 ID "050020130" LOCKED ACTION "U_IMPRREC"    PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Impr. Recibo
					SDMENUITEM STR0110 ID "050020140" LOCKED ACTION "U_IMPRRETIB"  PAISLOC "ARG"  //"Certif. Retenc. IB"
					SDMENUITEM STR0112 ID "050020150" LOCKED ACTION "U_IMPRRETGAN" PAISLOC "ARG"  //"Certif. Retenc. Gananc."
					SDMENUITEM STR0172 ID "050020160" LOCKED ACTION "SM1C130"  //"Tributos"   				
					SDMENUITEM STR0177 ID "050020170" LOCKED ACTION "SM1C140" //"Cheques"
					SDMENUITEM STR0178 ID "050020180" LOCKED ACTION "SM1C170" //"Lanc. C.Custo"  
					SDMENUITEM STR0229 ID "050020190" LOCKED ACTION "SM1C180" //"Títulos a receber por Venc/Pessoa"
					SDMENUITEM STR0230 ID "050020200" LOCKED ACTION "SM1C190" //"Títulos a Pagar por Venc/Pessoa"
					SDMENUITEM STR0215 ID "050020210" LOCKED //"Comunicacao Bancaria - CNAB"
					SDMENU
						SDMENUITEM "Títulos - Bordero" ID "050020210010" LOCKED ACTION "SM1C150" //"Títulos - Bordero"
						SDMENUITEM "Títulos - CNAB"	ID "050020210020"	LOCKED ACTION "SM1C160" //"Títulos - CNAB"	
						SDMENUITEM "Histórico CNAB Cobrança"  ID "050020210030" LOCKED ACTION "SM1M281" //"Historico titulos tratados"
						SDMENUITEM "Histórico CNAB Pagamento" ID "050020210040" LOCKED ACTION "SM1M251" //"Historico Remessa Pagamentos"
						If FindFunction("SM1C300")
							SDMENUITEM STR0275 ID "050020210050" LOCKED ACTION "SM1C300" //"Impressão de Retorno CNAB"
						EndIf
					SDENDMENU
					SDMENUITEM STR0316 ID "050020230" LOCKED ACTION "SmChequeR" //"Controle de cheques"
				SDENDMENU
		
			SDENDMENU
		
			SDMENUITEM STR0146 ID "060" LOCKED MODNAME "TOOLS" //"Ferramentas"
			SDMENU
	
	
			If nRemoteType == 1 .Or. nRemoteType == -1 //Se obter via job deve carregar tudo tb
		   		SDMENUITEM STR0122 ID "060010" LOCKED ACTION "Sm_Word"          //"Integracao Microsoft Word"
				SDMENUITEM STR0124 ID "060020" LOCKED ACTION "M1A010Imp"      //"Integracao Microsoft OutLook"
				SDMENUITEM STR0123 ID "060030" LOCKED //"Integracao Microsoft Excel"
				SDMENU
	
					SDMENUITEM STR0150 ID "060030010" LOCKED ACTION "APEXCEL" //"Abrir planilha pelo MS-Excel"
					SDMENUITEM STR0151 ID "060030020" LOCKED // "Planilhas padrões" 
						
						If !FindFunction("FWPoliceLoad")
							if Len(aDocs) <> 0
								SDMENU
									For ni := 1 To Len(aDocs)
										SDMENUITEM Capital(APDocName(aDocs[ni])) ID "060030020" + STRZERO(ni,2) + "0" ACTION "APDOCEXEC('" + aDocs[ni] + "')"
									Next
								SDENDMENU
							EndIf
						EndIf
			
				SDENDMENU
			EndIf
				// Caso haja alteracao na ordem do menu Financeira(0004) analisar
				// este fonte e o SM1M400.PRW
				SDMENUITEM STR0158 ID "060030030" LOCKED ACTION "SM1M400" //"Indicadores de Gestão"
				SDMENUITEM STR0220 ID "060030070" LOCKED ACTION "SMView" //"Consulta relacional"
				SDMENUITEM STR0221 ID "060030040" LOCKED ACTION "SMExpTXT" //"Exportar dados"
				SDMENUITEM STR0222 ID "060030045" LOCKED ACTION "SMExpLay" //"Exportar com layout"
				SDMENUITEM STR0223 ID "060030050" LOCKED ACTION "SMExpNF" //"Exp. Nota Fiscal"
				If SmIsSaaS() .Or. !Empty(GetPvProfString("General","MASTERADDRESS","",GetADV97()))
					SDMENUITEM STR0300 ID "060030055" LOCKED ACTION "SmMonitor" //Monitor de Conexões (apenas saas)
				EndIf
				
				If lIsRm
					SDMENUITEM STR0224 ID "060030060" LOCKED ACTION "SMBKREST" //"Backup / Restore"
				EndIf

				SDMENUITEM "Exporta arquivo texto etiquetas" ID "060030080" LOCKED ACTION "SMExpetq" //"Exp. Arquivo texto Etiquetas"
				SDMENUITEM STR0244 ID "060030071" LOCKED ACTION "SM4A060" //"Exportação de arquivo texto para Série 3"
				If FindFunction("SMGERENC")
					SDMENUITEM STR0276 ID "060030085" LOCKED ACTION "SMGERENC" //"Gerenciador de arquivos"
				EndIf
				If File("/system/GenExport.xml")
					SDMENUITEM STR0280 ID "060030090" LOCKED ACTION "SM4A080" //"Exportação genérica"
				EndIf
				SDMENUITEM STR0313 ID "060030095" LOCKED ACTION "SMDOMINIO" //"Exportação software DOMINIO"
			SDENDMENU

			SDMENUITEM STR0287 ID "065" LOCKED //"Meu Fly01"
			SDMENU
				If !Empty(Val(oLicence:GetPRDSerie()))
					SDMENUITEM STR0288 ID "065010" LOCKED ACTION "SMS1CONTRT" //"Meus contratos"
				EndIf
				If GetRemoteType()!=2 // Esta opção não é suportada em MacOs e Linux
					SDMENUITEM STR0283 ID "065200" LOCKED ACTION 'OPENCHAT' //"Atendimento via Chat"
				EndIf
				SDMENUITEM STR0259 ID "065300" LOCKED ACTION "SM4A070" //"Atualizações do sistema"
				SDMENUITEM STR0296 ID "065400" LOCKED ACTION "SmRmtAsist" //"Atualizações do sistema"
				SDMENUITEM STR0319 ID "065600" LOCKED ACTION "SMFISTRIB" //"Parâmetros tributários"
				
				SDMENUITEM STR0305 ID "065500" LOCKED //Integração PDV
				SDMENU
					SDMENUITEM STR0298 ID "065510" LOCKED ACTION "SmIPDV510" //"Gera Token para Integração com o PDV"										
					SDMENUITEM STR0292 + " - " + STR0305 ID "065520" LOCKED ACTION "SmIPDVLogE" //"Log de Exportação"
					SDMENUITEM STR0291 + " - " + STR0305 ID "065530" LOCKED ACTION "SmIPDVLogI" //"Log de Importação"
					SDMENUITEM STR0299 ID "065540" LOCKED ACTION "Smtstpdv" //"Atualiza estoque para o PDV"
					SDMENUITEM STR0309 ID "065550" LOCKED ACTION 'SmMsgRun(, {|| SmIPDV530() }, "Verificando vendas pendentes enviadas pelo PDV. Por favor aguarde...")' //"Baixar Vendas Pendentes PDV"
					SDMENUITEM STR0318 ID "065560" LOCKED ACTION "SmAutoExec" //"Importação Automática"
				SDENDMENU
				
				SDMENUITEM STR0289 ID "065410" LOCKED //"UmovMe"
				SDMENU
					SDMENUITEM STR0290 + " - " + STR0289 ID "06541010" LOCKED ACTION "SmUMov030" //"Configurador"
					SDMENUITEM STR0292 + " - " + STR0289 ID "06541020" LOCKED ACTION "SmUMov060E" //"Log de Importação"
					SDMENUITEM STR0291 + " - " + STR0289 ID "06541030" LOCKED ACTION "SmUMov060I" //"Log de Exportação"
				SDENDMENU

				SDMENUITEM STR0301 ID "065700" LOCKED //"Loja virtual"
				SDMENU
					SDMENUITEM STR0302 + " - " + STR0301 ID "065710" LOCKED ACTION "SmCShopCnf" //"Configurador"
					SDMENUITEM STR0292 + " - " + STR0301 ID "065720" LOCKED ACTION "SmCshopExp" //"Log de Exportação"
					SDMENUITEM STR0291 + " - " + STR0301 ID "065730" LOCKED ACTION "SmCshopImp" //"Log de Importação"						
				SDENDMENU
				
			SDENDMENU

			SDMENUITEM STR0129 ID "070" LOCKED //"Miscelânea"
			SDMENU
				/*If !lIsRm
					SDMENUITEM STR0130 ID "070010" LOCKED ACTION "SMEXPORT"  //"Exp.Dados p/ Master/PyME" 
				Endif*/
				//SDMENUITEM STR0164 ACTION "SMGERINFO"  //"Bonagura"								
				SDMENUITEM STR0147 ID "070020" LOCKED ACTION "SM4A010" //"Configurador Layout Impressao"
				SDMENUITEM STR0148 ID "070030" LOCKED ACTION "SM1A160"  //"Campos para Layout de Impressao"
				//SDMENUITEM STR0152 ID "070040" LOCKED ACTION "SMIniCFG" //"Assistente de Configuracoes"  
				SDMENUITEM STR0226 ID "070040" LOCKED ACTION "ImprDic"  //"Campos para Layout de Impressao"	
				If FindFunction("SM4A180")
					SDMENUITEM STR0273 ID "0700110" LOCKED ACTION "SM4A180" //"Campos para Configuração CNAB"
				EndIf
				If FindFunction("SM4A190")
					SDMENUITEM STR0274 ID "0700120" LOCKED ACTION "SM4A190" //"Campos para Configuração de Boleto"
				EndIf			
				SDMENUITEM "Arquivos Magnéticos" ID "070050" LOCKED
					SDMENU
						SDMENUITEM STR0186 ID "070050010" LOCKED ACTION "SM4M100" //"Instruções Normativas"
						SDMENUITEM STR0187 ID "070050020" LOCKED ACTION "SM4M110" //"Reprocessamento"       
						SDMENUITEM "Sintegra" ID "070050030" LOCKED ACTION "SMSintegra" 
						SDMENUITEM "Importação NFS-e" ID "070050040" LOCKED ACTION "SMIMPNFE" //"Importação NFS-e"
						//------------------------------------------------------------
						//Apenas adiciona essa rotina caso seja ambiente windows
						//(integração ms-office nao homologada para mac)
						//------------------------------------------------------------
						If(isWindows() .Or. nRemoteType == -1)
							SDMENUITEM "Impressão RPS" ID "070050050" LOCKED ACTION "SMIMPRPS" //"Impressão RPS"
						EndIf
						If FindFunction("SMPROSOFT")
							SDMENUITEM STR0263 ID "070050060" LOCKED ACTION "SMPROSOFT" //"Exp Contabil Prosoft"
						EndIf
						SDMENUITEM STR0278 ID "070050070" LOCKED ACTION "FISA061" //"FCI"
					SDENDMENU				
				SDMENUITEM STR0225 ID "070070" LOCKED ACTION "SMBOLETO" //"Configurador de Boleto Bancario"
				SDMENUITEM STR0218 ID "070090" LOCKED	ACTION "SM1G049"  //"Configuração CNAB Modelo 2"
				SDMENUITEM STR0245 ID "070080" LOCKED ACTION "SM4A050" //"Configuração de exportação para Série 3"												
			SDENDMENU
		SDENDMENU
ElseIf !FindFunction("FWPoliceLoad") .Or. (!lNoLoad .And. Type("cFilAnt") == "C" .And. !Empty(cFilAnt))
	//Se está com novo patch de lib
	If !FindFunction("FWPoliceLoad")
	aInfo := PswRetAll()
                                           	
	If Len(aInfo) > 4
		cAcesso := aInfo[5]
		aUsrAcs := GetAccessList()
		If Len(cAcesso) < Len(aUsrAcs)
			For ni := Len(cAcesso)+1 To Len(aUsrAcs)
				cAcesso += If(aUsrAcs[ni][1],"S","N")
			Next
		EndIf
	Else
		cAcesso := ""
	EndIf
	cAcesso := Padr(cAcesso,512,"N") 

    //If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
    	__oMainApp:SetMenu(__aMainMenu) 
    /*	
    Else  		
		   	
		For ni := 1 To Len(__aMainMenu)
			If __aMainMenu[ni][4] .or. IsAdmin(cUsuario())		
					Aadd(aNewMnu,__aMainMenu[ni])
			ElseIf ni == 1
				If VerSenha(2)
					Aadd(aNewMnu,__aMainMenu[ni])
				EndIf
			Else
				If Ascan(aInfo[4],__aMainMenu[ni][6]) > 0
					Aadd(aNewMnu,__aMainMenu[ni])
				EndIf
			EndIf
		Next
		
		__oMainApp:SetMenu(aNewMnu) 
	EndIf
	*/
	Else
		If __oMainApp != nil
			cAcesso := __oMainApp:cAccess
			If !__oMainApp:lBPM
	    	__oMainApp:SetMenu(__aMainMenu) 
					EndIf
		EndIf
	EndIf
EndIf

Return __aMainMenu

//----------------------------------------

Function OpenData()
Local ni
Local aDic := SmallDic(, 5)

CursorWait()
For ni := 1 To Len(aDic)
	EvalRule(aDic[ni][SD_TALIAS],-512)
Next

If FindFunction("SmDicCache") .And. !SmDicCache()
	FWFreeObj(aDic)
Endif

CursorArrow()
Return

//----------------------------------------

Function CreateSX6()
Local oLic     := SmGetlicense()
Local cMoeda1  := ""
Local cMoeda2  := ""
Local cMoeda3  := ""
Local cMoeda4  := ""
Local cMoeda5  := ""
Local nDecimal := 2
Local cSimb1   := ""
Local cSimb2   := ""
Local cSimb3   := ""
Local cSimb4   := ""
Local cSimb5   := ""
Local cMoedaPl1:= ""
Local cMoedaPl2:= ""
Local cMoedaPl3:= ""
Local cMoedaPl4:= ""
Local cMoedaPl5:= ""
Local nCalcImpV:= 0
Local cCustoRem:= "12"  
Local cEstado  := ""

dbSelectArea("SX6")

If cPaisLoc != "BRA"
   nCalcImpV  := 1    //Por default, habilitar calculo de impostos variaveis (Localizacoes)   
EndIf
//EXEMPLO PARA CRIAR PARAMETROS
//NewMv(<parametro>,<conteudo>,<tipo>,<descricao>,<descricao espanhol>,<descricao ingles>)
NewMv("MV_DOCSEQ","000001","C","Ultimo numero sequencial utilizado para movimentos do First.",;	// PORTUGUES
										"Ultimo numero secuencial utilizado para movimientos del First.",; // ESPANHOL
										"Last sequence number used in First." )	// INGLES

NewMv("MV_GERIMPV",nCalcImpV,"N","Determina se a Empresa vai utilizar roteiro para calculo de Impostos Variaveis (Internacionalizaþõo)",;	// PORTUGUES
										"Determina si sera utilizada la funcion para Tratamiento y Calculo de los Impuestos Variables.",; // ESPANHOL
										"Define if will be used route for calculation of  variable taxes (internacionalization)." )	// INGLES

NewMv("MV_LISTDEV","F","L","Indica se os movimentos de devolucao devem ser listados na mesma coluna que os movimentos originais",;	// PORTUGUES
										"Indica si los movimientos de devolucion deben ser listados en la misma columna que los movimientos",; // ESPANHOL
										"Indicate if the return transactions should be listed in the same column as the original" )	// INGLES


NewMv("MV_ICMVENC","03,1","C","Informar a quantidade de dias uteis para pgto.ICMS e periodo de apuracao, a ser utilizado no calculo do custo de entrada nas moedas 2, 3, 4 e 5.",;	// PORTUGUES
										"Informar el numero de dias utiles para el pago del IVA y para el periodo de computo usado en el calculo de entrada en las monedas 2, 3, 4, 5.",; // ESPANHOL
										"Inform the number of working days for payment of value added tax and the period of calculation used in calculation of entry cost in curr.2,3,4,5." )	// INGLES

NewMv("MV_IPIVENC","01,2","C","Informar a quantidade de dias a ser considerada para recolhimento do IPI e periodo de apuracao para calculo do custo de entrada.",;	// PORTUGUES
										"Informar la  cantidad de dias a considerar en la percepcion del IPI y el periodo de computo del calculo del costo de entrada.",; // ESPANHOL
										"Inform the number of days to be considered for the payment of the excise tax and the period of apuration for the calculation of the entry cost." )	// INGLES

NewMv("MV_PISVENC","01,1","C","Informar a quantidade de dias a ser considerada para recolhimento do PIS e periodo de apuracao para calculo do custo de entrada.",;	// PORTUGUES
										"Informar la  cantidad de dias a considerar en la percepcion del PIS y el periodo de computo del calculo del costo de entrada.",; // ESPANHOL
										"Inform the number of days to be considered for the payment of the excise tax and the period of apuration for the calculation of the entry cost." )	// INGLES

NewMv("MV_CUSENT","1","C",	"Define o calculo do custo de entrada sera calculado por Vencimento (2) ou Diario (1) (Moedas 2345). ",;	// PORTUGUES
									"Define si el calculo del costo de entrada sera por vencimiento (2) o sera diario (1).",; // ESPANHOL
									"Define the calculation of the inflow cost. will be calculated based on (maturity date - 2) or (dayly - 1).(currencies 2345)." )	// INGLES

NewMv("MV_NUMNF","1=000000001;PDV=000000001;=000000001","C",	"Este parametro contem as series de Notas Fiscais e suas respectivas sequencias. Ex: UNI=210340;A=203910.",;	// PORTUGUES
																"Este parametro contiene las series de las Facturas y sus respectivas secuencias. Ej.: UNI=210340;A=203910.",; // ESPANHOL
																"This parameter contains the Invoices series and their respective sequences. e.g.: UNI=210340;A=203910." )	// INGLES
NewMv("MV_RELT","\SPOOL\","C",	"Diretorio especificado para impressao de relatorio",;	// PORTUGUES
									"Directorio para grabacion de informes.",;				// ESPANHOL
									"Directory specific of report printing.")				// INGLES
									
NewMv("MV_GERAOPI","T","L",	"Gera ordens de producao para os produtos intermediarios na inclusão da ordem de produção ao produto principal.",;	//PORTUGUES
										"Genera ordenes de produccion para los productos intermedios al incluir la orden de produccion del producto principal.",;			//ESPANHOL
										"It generates production orders for intermediary products when inserting a production order in the main product.")		//INGLES

NewMv("MV_GERASC","T","L",	"Gera automaticamente as solicitacoes de compras a partir da inclusao da ordem de producao.",;				//PORTUGUES
							"Emite solicitud de compras a partir de la inclusion de una orden de produccion.",;		//ESPANHOL
							"Generate purchase requis. from the inclusion of the production order.")					//INGLES

NewMv("MV_QUEBROP","N","C",	"Indica se deve quebrar as ordens de producao em lotes economicos, ou gerar uma unica ordem de producao.  S = quebra, N = nao quebra.",;				//PORTUGUES
								"Indica si las ordenes de produccion se dividen en lotes economicos, o si se genera una orden de produccion unica. S = Dividir; N = No Dividir.",;			//ESPANHOL
								"Indicate whether the orders of production must be splited or not in economic lots, or generate on sole order of production. y = break, n = not break.")		//INGLES

NewMv("MV_QUEBRSC","N","C",	"Indica se deve quebrar as solicitacoes de compra em lotes economicos, ou gerar uma unica solicitacao. S = quebra, N = nao quebra.",;	//PORTUGUES
								"Indica si debe dividir en lotes economicos las Solicitudes de Compra, o si genera una solicitud unica. S=Dividir; N=No Dividir.",;			//ESPANHOL
								"Indicate whether the purchase requests must be broken in economic lots, or generate one sole request. s = break, n = not break.")			//INGLES

NewMv("MV_MARK","0000","N",	"Flag de marcacao dos registros para MarkBrowse.",;
								"Flag de Anotacion de registros para MarkBrowse.",;
								"Marking of registers in the function markbrowse.")     

NewMv("MV_MARK4","0000","N",	"Flag de .arcacao dos registros para Markbrowse com 4 bytes.",;
								"Flag de Anotacion de registros para MarkBrowse com 4 bytes.",;
								"Marking of registers in the function markbrowse with 4 bytes.")


NewMv("MV_ALIQISS","5","N","Aliquota de ISS interna de acordo com o municipio da empresa.",;
                            "Alicuota de ISS interna de acuerdo con el municipio de la empresa.",;
							"ISS internal tax rate according to the company´s city.")

NewMv("MV_ALIQIRR","5","N","Aliquota de IRRF.",;
                            "Aliquota de IRRF.",;
							"Aliquota de IRRF.")

NewMv("MV_ALIQINS","5","N","Aliquota de INSS.",;
                            "Aliquota de INSS.",;
							"Aliquota de INSS.")

NewMv("MV_ALIQCSL","5","N","Aliquota de CSLL.",;
                            "Aliquota de CSLL",;
							"Aliquota de CSLL")  
							

NewMv("MV_CLIINAD","0","N","Quantidade de dias para considerar um cliente inadimplente com base nos títutlos vencidos.",;
                            "Quantidade de dias para considerar um cliente inadimplente com base nos títutlos vencidos.",;
							"Quantidade de dias para considerar um cliente inadimplente com base nos títutlos vencidos.")							
																					
NewMv("MV_ICMPAD","18","N","Aliquota de ICMS interna de acordo com o Estado.",;
                            "Alicuota de ICMS interna de acuerdo con la Provincia.",;
							"ICMS internal tax rate according to the State.") 

NewMv("MV_ESTNEG","2","C",	"Identifica se o sistema permitira que os saldos em estoque dos produtos fique negativo atraves de movimentacao. Conteudo deve ser (1)Sim ou (2)Nao.",;	  //PORTUGUES
							"Identifica si el sistema permitira que los saldos en stock de los productos quede negativo durante las transacciones. Contenido debe ser (1)Si o (2)No.",; //ESPANHOL
							"It identifies if the system will allow that balan ces in stock of products remains negative through movement.Content must be (1)Yes or (2)No.")		  //INGLES

NewMv("MV_CUSTENT","1","C",	"Define se calculo do custo de entrada sera calculado Off-Line(1) ou On-Line (2). ",;	// PORTUGUES
							"Define si el calculo del costo de entrada sera Off-Line(1) ou On-Line (2).",; // ESPANHOL
							"Define if calculation of the inflow cost. will be calculated Off-Line(1) ou On-Line (2)." )	// INGLES

NewMv("MV_LOGPDV","","C",	"Caminho onde se encontra o Logotipo para a impressão gráfica do Pedido de Venda ",;	// PORTUGUES
							"Caminho onde se encontra o Logotipo para a impressão gráfica do Pedido de Venda ",;	// ESPANHOL
							"Caminho onde se encontra o Logotipo para a impressão gráfica do Pedido de Venda " )	// INGLES

NewMv("MV_AUTVOL","2","C",	"Define se o campo do volume no pedido de venda e NF de saída será automático de acordo com a quantidade de cada item.(1=Sim,2=Não) ",;	// PORTUGUES
							"Define se o campo do volume no pedido de venda e NF de saída será automático de acordo com a quantidade de cada item.(1=Sim,2=Não) ",;	// ESPANHOL
							"Define se o campo do volume no pedido de venda e NF de saída será automático de acordo com a quantidade de cada item.(1=Sim,2=Não) " )	// INGLES

NewMv("MV_VLMTED","3000","N",	"Define o valor minimo para transferencias bancarias via CNAB do tipo TED.",;	// PORTUGUES
							"Define o valor minimo para transferencias bancarias via CNAB do tipo TED.",;	// ESPANHOL
							"Define o valor minimo para transferencias bancarias via CNAB do tipo TED." )	// INGLES

NewMv("MV_ALICMSN","0","N",	"Define a aliquota de icms para empresas optantes pelo simples nacional",;	// PORTUGUES
							"Define a aliquota de icms para empresas optantes pelo simples nacional",;	// ESPANHOL
							"Define a aliquota de icms para empresas optantes pelo simples nacional" )	// INGLES							
If cPaisLoc $ "ARG|URU|CHI|COL|MEX|DOM"
	cMoeda1  := "PESO"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "PAR"
	cMoeda1  := "GUARANI"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc $ "EUA|POR|EQU"
	cMoeda1  := "DOLAR"
ElseIf cPaisLoc == "PER"
	cMoeda1  := "SOL"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "VEN"
	cMoeda1  := "BOLIVAR"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "BOL"
	cMoeda1  := "BOLIVIANO"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "PAN"
	cMoeda1  := "BALBOA"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "SAL"
	cMoeda1  := "SALVADORAN COLON"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "COS"
	cMoeda1  := "COLON"
	cMoeda2  := "DOLAR"
ElseIf cPaisLoc == "BRA"
	cMoeda1  := "REAL"
	cMoeda2  := "DOLAR"
	cMoeda3	:= "PESO"
	cMoeda4  := "EURO"
	cMoeda5	:= "IENE"
EndIf

NewMv("MV_MOEDA1",cMoeda1,"C",	"Titulo da moeda 1.",;	// PORTUGUES
								"Titulo de la moneda 1.",; // ESPANHOL
								"Title of Currency 1.")	// INGLES

NewMv("MV_MOEDA2",cMoeda2,"C",	"Titulo da moeda 2.",;	// PORTUGUES
								"Titulo de la moneda 2.",; // ESPANHOL
								"Title of Currency 2.")	// INGLES

NewMv("MV_MOEDA3",cMoeda3,"C",	"Titulo da moeda 3.",;	// PORTUGUES
								"Titulo de la moneda 3.",; // ESPANHOL
								"Title of Currency 3.")	// INGLES

NewMv("MV_MOEDA4",cMoeda4,"C",	"Titulo da moeda 4.",;	// PORTUGUES
								"Titulo de la moneda 4.",; // ESPANHOL
								"Title of Currency 4.")	// INGLES

NewMv("MV_MOEDA5",cMoeda5,"C",	"Titulo da moeda 5.",;	// PORTUGUES
								"Titulo de la moneda 5.",; // ESPANHOL
								"Title of Currency 5.")	// INGLES

If cPaisLoc $ "CHI|PAR"
	nDecimal  := 0
EndIf

NewMv("MV_CENT1",nDecimal,"N",	"Quantidade de casas decimais na moeda 1.",;	// PORTUGUES
								"Cantidad de casas decimales en la moneda 1.",; // ESPANHOL
								"Number of decimal places in currency 1.")	// INGLES

NewMv("MV_CENT2",2,"N","Quantidade de casas decimais na moeda 2.",;	// PORTUGUES
						"Cantidad de casas decimales en la moneda 2.",; // ESPANHOL
						"Number of decimal places in currency 2.")	// INGLES

NewMv("MV_CENT3",2,"N","Quantidade de casas decimais na moeda 3.",;	// PORTUGUES
						"Cantidad de casas decimales en la moneda 3.",; // ESPANHOL
						"Number of decimal places in currency 3.")	// INGLES

NewMv("MV_CENT4",2,"N","Quantidade de casas decimais na moeda 4.",;	// PORTUGUES
						"Cantidad de casas decimales en la moneda 4.",; // ESPANHOL
						"Number of decimal places in currency 4.")	// INGLES

NewMv("MV_CENT5",2,"N","Quantidade de casas decimais na moeda 5.",;	// PORTUGUES
						"Cantidad de casas decimales en la moneda 5.",; // ESPANHOL
						"Number of decimal places in currency 5.")	// INGLES

If cPaisLoc <> "BRA"
	NewMv("MV_NUMREM","000001","C",	"Este parametro contem a sequencia de numeracao do Remito.",;	// PORTUGUES
										"Este parametro contiene la secuencia de numeracion del Remito.",; // ESPANHOL
										"This parameter contains the Remito's sequential number." )	// INGLES
EndIF

NewMv("MV_ULMES","20020101","D",	"Data ultimo fechamento do estoque.",;			//PORTUGUES
									"Fecha del ultimo cierre del stock.",;			//ESPANHOL
									"Date of last closing of inventory.")			//INGLES

NewMv("MV_DTRETRO","","D",	"Data de referência para fechamento de estoque retroativo. Mantenha sempre em branco.",;			//PORTUGUES
									"fecha de referencia para el cierre de inventario retroactiva. Siempre mantenga en blanco.",;			//ESPANHOL
									"Reference date for closing retroactive stock. Always keep blank.")			//INGLES									

If cPaisLoc == "POR"
	NewMv("MV_SRVPOR","T0P5N7","C","Aliquotas da retencao do Imposto sobre Servicos de acordo com os tipos de isencao: Total, Parcial ou Nenhuma.",; // PORTUGUES
									"Alicuotas de la retencions de Impuesto sobre Servicios segun el tipo exencion: Total, Parcial o Ninguna.",;      // ESPANHOL
									"Withholding for Services Rendered according with the types exemptions: Full, Parcial or None." )	             // INGLES
	
	
	NewMv("MV_ACESAI","55#1.00#0.60","C",	"Parametros para calculo do imposto sobre venda de oleo em Porto Rico - Lei 172",; // PORTUGUES
											"Parametros para el cargo del aceite en Puerto Rico - Ley 172",;                   // ESPANHOL
											"Parameters for calculation of oil outflow tax in Porto Rico - Law # 172" )	    // INGLES
EndIf

NewMv("MV_RELACNT","","C",	"Conta a ser utilizada no envio de relatorios por e-mail.",;		//PORTUGUES
							"Cuenta a ser utilizada en el envio de informes por e-mail.",;	//ESPANHOL
							"Account to be used to send reports by e-mail.")					//INGLES

NewMv("MV_RELPSW","","C",	"Senha da conta de e-mail para envio de relatorios.",;	//PORTUGUES
							"Clave de cuenta de e-mail para envio de informes.",;	//ESPANHOL
							"Password of email's account to send reports.")			//INGLES

NewMv("MV_RELSERV","","C",	"Nome do servidor de envio de e-mail utilizado nos relatorios.",;	//PORTUGUES
							"Nombre de servidor de envio de e-mail utilizado en los informes.",;	//ESPANHOL
							"Reports e-mails server name.")										//INGLES

NewMv("MV_RELFROM","","C",	'Endereço usado no "From" do relatorio enviado por e-mail.',;	//PORTUGUES
							'Dirección usada en el "From" del informe enviado por e-mail.',;	//ESPANHOL
							'Addressee "From" of the report sent via e-mail.')				//INGLES

NewMv("MV_RELAUTH","","L",	'Servidor de e-mail necessita de Autenticacão?',;	//PORTUGUES
							'¿El servidor de e-mail requiere Autenticacion?',;	//ESPANHOL
							'Does the e-mail Server need Authentication?')				//INGLES

If cPaisLoc == "ARG"
	NewMv("MV_RETOP","GAN=000001;IBP=000001","C",	"Este parametro contem a sequencia de numeracao da retencao na Ordem de Pago",;	// PORTUGUES
													"Este parametro contiene la secuencia de numeracion de la retencion de la Orden de Pago",; // ESPANHOL
													"Este parametro contem a sequencia de numeracao da retencao na Ordem de Pago" )	// INGLES

	NewMv("MV_AGENTE","11111","C",	"Determina se a empresa usuaria é Agente de Retencao de Impostos",;	// PORTUGUES
									"Determina si la empresa usuaria es Agente de Retencion de Impuestos",; // ESPANHOL
									"Determine if the company has a tax agent")	// INGLES
ElseIf cPaisLoc == "MEX"									
	NewMv("MV_IMPSDEP","IVC;SUC","C", "Este parametro determina quais impostos sao dependentes entre si",;	// PORTUGUES
									  "Este parametro determina que impuestos son dependientes entre si",; // ESPANHOL
									  "This pa	rameter determines which taxes are linked to each other.")	// INGLES   
EndIf

If cPaisLoc $ "ARG|URU|CHI|COL|MEX"
	cSimb1  := "$"
	cSimb2  := "US$"
ElseIf cPaisLoc == "PAR"
	cSimb1  := "Gs."
	cSimb2  := "US$"
ElseIf cPaisLoc == "DOM"
	cSimb1  := "RD$"
	cSimb2  := "US$"
ElseIf cPaisLoc $ "EUA|POR|EQU"
	cSimb1  := "US$"
ElseIf cPaisLoc == "BRA"
	cSimb1  := "R$"
	cSimb2  := "US$"
	cSimb3  := "$"                     
	cSimb4  := "EUR"
	cSimb5  := "¥" 
EndIf                            

NewMv("MV_SIMB1",cSimb1,"C",	"Simbolo utilizado pela moeda 1 do sistema.",;	// PORTUGUES
								"Simbolo usado por la moneda 1 del sistema.",; // ESPANHOL
								"Simbol used by currency 1 of system.")	// INGLES

NewMv("MV_SIMB2",cSimb2,"C",	"Simbolo utilizado pela moeda 2 do sistema.",;	// PORTUGUES
								"Simbolo usado por la moneda 2 del sistema.",; // ESPANHOL
								"Simbol used by currency 2 of system.")	// INGLES
								
NewMv("MV_SIMB3",cSimb3,"C",	"Simbolo utilizado pela moeda 3 do sistema.",;	// PORTUGUES
								"Simbolo usado por la moneda 3 del sistema.",; // ESPANHOL
								"Simbol used by currency 3 of system.")	// INGLES
								
NewMv("MV_SIMB4",cSimb4,"C",	"Simbolo utilizado pela moeda 4 do sistema.",;	// PORTUGUES
								"Simbolo usado por la moneda 4 del sistema.",; // ESPANHOL
								"Simbol used by currency 4 of system.")	// INGLES
								
NewMv("MV_SIMB5",cSimb5,"C",	"Simbolo utilizado pela moeda 5 do sistema.",;	// PORTUGUES
								"Simbolo usado por la moneda 5 del sistema.",; // ESPANHOL
								"Simbol used by currency 5 of system.")	// INGLES
										
NewMv("MV_MASCNAT","0","C",	"Mascara do codigo da natureza do titulo financeiro. Devera ser informado o numero de digitos para cada nível. Ex.: '242' = '99.9999.99'.",;			//PORTUGUES
								"Mascara del  codigo de la modalidad del titulo financiero, debe ser informado el numero de dígito para cada nivel. Ex.: '242' = '99.9999.99'.",;	//ESPANHOL
								"Mask of the class code of the financial bill, the number of digits for each level must be informed. Ex.: '242' = '99.9999.99'.")					//INGLES
								

NewMv("MV_PRCVEN1","Padrao","C","Descricao da tabela de precos de venda 1.",;	//PORTUGUES
								"Descripcion de la tabla de precios de venta 1.",;	//ESPANHOL
								"Sale price table description 1.")		//INGLES

NewMv("MV_PRCVEN2","Promocional","C","Descricao da tabela de precos de venda 2. ",;	//PORTUGUES
								"Descripcion de la tabla de precios de venta 2.",;	//ESPANHOL
								"Sale price table description 2.")		//INGLES

NewMv("MV_PRCVEN3","Preferencial","C","Descricao da tabela de precos de venda 3. ",;	//PORTUGUES
								"Descripcion de la tabla de precios de venta 3.",;	//ESPANHOL
								"Sale price table description 3.")		//INGLES

If cPaisLoc != "BRA"
	If cPaisLoc $ "ARG|URU|CHI|COL|MEX|DOM"
		cMoedaPl1  := "PESOS"
		cMoedaPl2  := "DOLARES"
	ElseIf cPaisLoc == "PAR"
		cMoedaPl1  := "GUARANIES"
		cMoedaPl2  := "DOLARES"
	ElseIf cPaisLoc $ "EUA|POR"
		cMoedaPl1  := "DOLLARS"
	EndIf
	
	NewMv("MV_MOEDAP1",cMoedaPl1,"C",	"Titulo da moeda 1 no plural.",;	// PORTUGUES
										"Titulo de la moneda 1 en el plural.",; // ESPANHOL
										"Title of Currency 1 in plural.")	// INGLES
										
	NewMv("MV_MOEDAP2",cMoedaPl2,"C",	"Titulo da moeda 2 no plural.",;	// PORTUGUES
										"Titulo de la moneda 2 en el plural.",; // ESPANHOL
										"Title of Currency 2 in plural.")	// INGLES
										
	NewMv("MV_MOEDAP3",cMoedaPl3,"C",	"Titulo da moeda 3 no plural.",;	// PORTUGUES
										"Titulo de la moneda 3 en el plural.",; // ESPANHOL
										"Title of Currency 3 in plural.")	// INGLES
										
	NewMv("MV_MOEDAP4",cMoedaPl4,"C",	"Titulo da moeda 4 no plural.",;	// PORTUGUES
										"Titulo de la moneda 4 en el plural.",; // ESPANHOL
										"Title of Currency 4 in plural.")	// INGLES
										
	NewMv("MV_MOEDAP5",cMoedaPl5,"C",	"Titulo da moeda 5 no plural.",;	// PORTUGUES
										"Titulo de la moneda 5 en el plural.",; // ESPANHOL
										"Title of Currency 5 in plural.")	// INGLES
										
	NewMv("MV_CUSTREM",cCustoRem,"C",	"Modo de calculo do custo de entrada para o Remito",;	// PORTUGUES
										"Modo de calculo del costo de entrada para el Remito",; // ESPANHOL
    									"Calculation mode of inflow cost to Remito")	        // INGLES										
    //"1"-custo digitado    									
    //"2"-custo medio    
    //"3"-ultimo preco de compra
    //"4"-ultimo custo de entrada
    //"5"-preco do pedido de compra
    If cPaisLoc == "DOM"
       cEstado   := "05"
    EndIf   
	NewMv("MV_ESTADO",cEstado,"C",	"Sigla do estado da empresa usuaria do Sistema, para efeito de calculo de Imposto.",;                   // PORTUGUES
								"Abreviatura de la provincia de la empresa usuaria del Sistema, para efecto de calculo del Impuesto.",; // ESPANHOL
								"Abbreviation of state of the company user of the System, for the purpose of calculation of the tax." ) // INGLES
    
Else
   NewMv("MV_ESTADO","SP","C",	"Sigla do estado da empresa usuaria do Sistema, para efeito de calculo de ICMS (7, 12 ou 18%).",;	// PORTUGUES
      							"Sigla o abreviatura de la provincia de la empresa usuaria del Sistema, para calculo de ICMS (7, 12 u 18%).",; // ESPANHOL
	     						"State abbreviation related to the system user company used in order to calculated ICMS (7, 12 or 18%)." )	// INGLES
EndIf

NewMv("MV_BASERET","N","C",	"Define se as Reducoes de Base de Calculo do ICMS normal aplicam-se tambem na Base de Calculo do ICMS Solidario (retido)",;	// PORTUGUES
							"Define si las Reducciones de Base de Calculo del ICMS normal se aplican tambien a la Base de Calculo del ICMS Solidario (retenido)",; // ESPANHOL
							"Determine whether the standard ICMS Calculation Basis Reduction is also applied in the mutual ICMS Calculation Basis  (withheld)." )	// INGLES

NewMv("MV_ATIVIDA","","C",	"Ramo(s) de atividade(s) da empresa usuaria do Sistema sendo I=Industria, S=Serviços e C=Comercio.",;
							"Ramo(s) de actividad(es) de la empresa usuaria del Sistema son: I=Industria, S=Servicios y C=Comercio.",;
							"Area(s) of activity(ies) related to the sytem user company: I=Industry, S=Services and C=Trading." )

NewMv("MV_ICMSIND","0","N",	"Se deve calcular ICMS nas operacões de industria.",;
							"Se debe calcular ICMS en las operaciones de industria.",;
							"If ICMS must be calculated for industrial operations." )

NewMv("MV_ESPPADS","               ","C",	"Especie de volumes padrao utilizada no Pedido de Venda/Nota Fiscal de Saida.",;	// PORTUGUES
											"Especie de volumenes estandar utilizada en el Pedido de Venta/Factura de salida.",; // ESPANHOL
											"Type of standard volumes used in Sales Order/Outflow Invoice." )	// INGLES

NewMv("MV_MARPADS","               ","C",	"Marca padrao utilizada no Pedido de Venda/Nota Fiscal de Saida.",;	// PORTUGUES
											"Marca estandar utilizada en el Pedido de Venta/Factura de salida.",; // ESPANHOL
											"Standard brand used in Sales Order/Outflow Invoice." )	// INGLES
	
NewMv("MV_ESPPADE","               ","C",	"Especie de volumes padrao utilizada no Documento de Entrada.",;	// PORTUGUES
											"Especie de volumenes estandar utilizada en el Documento de entrada.",; // ESPANHOL
											"Type of standard volumes used in the Inflow Document." )	// INGLES
	                        		
NewMv("MV_MARPADE","               ","C",	"Marca padrao utilizada no Documento de Entrada.",;	// PORTUGUES
											"Marca estandar utilizada en el Documento de entrada.",; // ESPANHOL
											"Standard brand used in the Inflow Document." )	// INGLES

NewMv("MV_TXPIS",0.65,"N",	"Taxa para Calculo do PIS",;	// PORTUGUES
							"Tasa para calculo del PIS.",; // ESPANHOL
							"Rate for PIS calculation." )	// INGLES

NewMv("MV_TXCOFIN",2,"N",	"Taxa para Calculo do COFINS",;	// PORTUGUES
							"Tasa para calculo del COFINS.",; // ESPANHOL
							"Rate for COFINS calculation." )	// INGLES

NewMv("MV_DEDBPIS","N","C",	"Indica se retira o valor do ICMS/IPI creditavel da base de calculo do PIS. Conteudos : I/P/S/N",;	// PORTUGUES
							"Indica si retira el valor del ICMS de la base de calculo del PIS.Contenidos: I/P/S/N",; // ESPANHOL
							"Ind. if deducts ICMS/IPI value to be credited from the PIS tax basis. Contents : I/P/S/N" )	// INGLES

NewMv("MV_DEDBCOF","N","C",	"Indica se retira o valor do ICMS/IPI creditavel da base de calculo do COFINS. Conteudos : I/P/S/N",;	// PORTUGUES
							"Indica si retira el valor del ICMS de la base de calculo del COFINS.Contenidos: I/P/S/N",; // ESPANHOL
							"Ind. if deducts ICMS/IPI value to be credited from the COFINS tax basis. Contents : I/P/S/N" )	// INGLES

NewMv("MV_INIINDC","1","C",	"Este parametro informa se os indicadores de gestão serão visualizados automaticamente após a inicialização do sistema. Configura : 1 = Sim ou 2= Nao.",;			//PORTUGUES
								"Este parametro informa se os indicadores de gestão serão visualizados automaticamente após a inicialização do sistema. Configura : 1 = Sim ou 2= Nao.",;	//ESPANHOL
								"Este parametro informa se os indicadores de gestão serão visualizados automaticamente após a inicialização do sistema. Configura : 1 = Sim ou 2= Nao.")					//INGLES
								

NewMv("MV_CIDCHK","","C",	"Nome da Cidade a ser impressa no cheque.",; // PORTUGUES
							"Nome da Cidade a ser impressa no cheque.",; // ESPANHOL
							"Nome da Cidade a ser impressa no cheque." ) // INGLES
							
NewMv("MV_MODECHK","","C",	"Modelo da Impressoa de Cheques.",; // PORTUGUES
							"Modelo da Impressoa de Cheques.",; // ESPANHOL
							"Modelo da Impressoa de Cheques.")  // INGLES
							
NewMv("MV_PORTCHK","","C",	"Porta serial da impressora de Cheques.",; // PORTUGUES
							"Porta serial da impressora de Cheques.",; // ESPANHOL
							"Porta serial da impressora de Cheques.")  // INGLES		

// Parametro utilizado para configurar o centro de custo
NewMv("MV_MASCCUS","1123","C","Definicao da mascara do Centro de Custo. Informar o número de digitos para cada nivel",; // PORTUGUES
							"Devera ser	Definicion de la mascara del centro de costo. Informarse el numero de digitos para cada nivel.",; // ESPANHOL
							"Define the Cost Center mask. The number of digits for each level must be informed.")  // INGLES		


NewMv("MV_PEDCRE","N","C","Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao.",;	 // PORTUGUES
								   "Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao.",; // ESPANHOL
								   "Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao." ) // INGLES

NewMv("MV_DIRBMP","\system\imagens\","C",	"Nome do diretorio de armazenamento das imagens .BMP e .JPG",;	// PORTUGUES
														"Nome do diretorio de armazenamento das imagens .BMP e .JPG",; // ESPANHOL
														"Nome do diretorio de armazenamento das imagens .BMP e .JPG" )	// INGLES

NewMv("MV_VALNFE","2","C",	"Indica se deseja validar o total da NF de Entrada (1-Sim | 2-Não).",;	// PORTUGUES
									"¿Desea convalidar el total de entrada NF (1-Si | 2-No).",; // ESPANHOL
									"Want to validate the total NF of Entry (1-Yes | 2-No)." )	// INGLES

NewMv("MV_PRXRER","000000000","C",	"Numero Sequencial do Lançamento Renegociado (A Receber)",;	// PORTUGUES
											"Numero Sequencial do Lançamento Renegociado (A Receber)",; // ESPANHOL
											"Numero Sequencial do Lançamento Renegociado (A Receber)" )	// INGLES

NewMv("MV_PRXPGR","000000000","C",	"Numero Sequencial do Lançamento Renegociado (A Pagar)",;	// PORTUGUES
											"Numero Sequencial do Lançamento Renegociado (A Pagar)",; // ESPANHOL
											"Numero Sequencial do Lançamento Renegociado (A Pagar)" )	// INGLES
NewMv("MV_SPEDURL","http://tss5-cloud.totvs.com.br/nfe/","C","URL SPED NFe",;	 // PORTUGUES
								  "URL SPED NFe",; // ESPANHOL
								  "URL SPED NFe" ) // INGLES											
NewMv("MV_MASCGRD","11,02,02","C","Indica a mascara da grade. 1o Parametro - Tamanho do Codigo Fixo. 2o e 3o Parametros - Tamanho dos Codigos Variaveis.",;	 // PORTUGUES
								 "Indica la mascara de la cuadricula. 1er parametro - Tamano codigo fijo. 2do y 3er Parametros-Tamano de los codigos variabl",; // ESPANHOL
								 "Indicate the grid mask. 1st parameter - Size of Fixed Code; 2nd and 3rd parameters - Size of Variable Codes" ) // INGLES								  

											
NewMv("MV_SUBTRIB","","C",	"Inscrições Estaduais para operações de Substituição Tributária com outros Estados.",;	// PORTUGUES
									"Inscrições Estaduais para operações de Substituição Tributária com outros Estados.",; // ESPANHOL
									"Inscrições Estaduais para operações de Substituição Tributária com outros Estados." )	// INGLES
									
NewMv("MV_SERIE","UNI/000","C",	"Configuração da série a ser apresentada pelas notas fiscais emitidas.",;	// PORTUGUES
									"Configuração da série a ser apresentada pelas notas fiscais emitidas.",; // ESPANHOL
									"Configuração da série a ser apresentada pelas notas fiscais emitidas." )	// INGLES

NewMv("MV_DATAFIS","","D","Ultima data de encerramento de operacoes fiscais.",;	// PORTUGUES
									"Ultima Fecha de Cierre de las Operaciones Fiscales.",; // ESPANHOL
									"Last fiscal operation closing date." )	// INGLES
																																			
NewMv("MV_NUMBORP","000000","C","Numero Sequencia de Borderos de Pagamentos",;	// PORTUGUES
								"Numero Sequencia de Borderos de Pagamentos",; // ESPANHOL
								"Numero Sequencia de Borderos de Pagamentos" )	// INGLES				 
NewMv("MV_NUMLOTS","0000","C",		"Numero Sequencial de Identificacao de um Lote de Servico" ,;	// PORTUGUES
												"Numero Sequencial de Identificacao de um Lote de Servico" ,; // ESPANHOL
												"Numero Sequencial de Identificacao de um Lote de Servico" )	// INGLES

NewMv("MV_NUMREGL","00000","C",		"Numero Sequencial do Registro no Lote" ,;	// PORTUGUES
												"Numero Sequencial do Registro no Lote" ,; // ESPANHOL
												"Numero Sequencial do Registro no Lote" )	// INGLES

NewMv("MV_NROARQ","000000","C",		"Numero Sequencial adotado na nomenclatura do arquivo CNAB" ,;	// PORTUGUES
												"Numero Sequencial adotado na nomenclatura do arquivo CNAB" ,; // ESPANHOL
												"Numero Sequencial adotado na nomenclatura do arquivo CNAB" )	// INGLES

NewMv("MV_DATARQ","00/00/00","C",	"Data para controlar nome adotado no arquivo CNAB" ,;	// PORTUGUES
												"Data para controlar nome adotado no arquivo CNAB" ,; // ESPANHOL
												"Data para controlar nome adotado no arquivo CNAB" )	// INGLES				 
												
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	NewMv("MV_DRCNAB","C:\CNAB_TOTVS\"	,"C",	"Nome do diretorio de armazenamento dos arquivos .CNAB",;	// PORTUGUES
																	"Nome do diretorio de armazenamento dos arquivos .CNAB",; // ESPANHOL
																	"Nome do diretorio de armazenamento dos arquivos .CNAB" )	// INGLES
Else
	NewMv("MV_DRCNAB","C:\SANTANDER_TOTVS\"	,"C",	"Nome do diretorio de armazenamento dos arquivos .CNAB",;	// PORTUGUES
																	"Nome do diretorio de armazenamento dos arquivos .CNAB",; // ESPANHOL
																	"Nome do diretorio de armazenamento dos arquivos .CNAB" )	// INGLES
EndIf

NewMv("MV_LIMCOM","N","C",	"Controla Limite de Compras na inclusão de Pedido de Compras",;	// PORTUGUES
							"Controla Limite de Compras na inclusão de Pedido de Compras",;	// ESPANHOL
							"Controla Limite de Compras na inclusão de Pedido de Compras" )	// INGLES

NewMv("MV_LIMPAG","N","C",	"Controla Limite de Pagamento na inclusão de Título a Pagar",;	// PORTUGUES
							"Controla Limite de Pagamento na inclusão de Título a Pagar",; 	// ESPANHOL
							"Controla Limite de Pagamento na inclusão de Título a Pagar" )	// INGLES

// Parametro utilizado para configurar o centro de custo
NewMv("MV_MASCCTA","1112","C","Definicao da mascara da Conta Contábil. Informar o número de digitos para cada nivel",; // PORTUGUES
							"Devera ser	Definicion de la mascara del Conta Contábil. Informarse el numero de digitos para cada nivel.",; // ESPANHOL
							"Define the Conta Contábil mask. The number of digits for each level must be informed.")  // INGLES																																																								
																										
NewMv("MV_TAMGETDB",99999 ,"N","Tamanho máximo de linhas da MsGetDados",;              // PORTUGUES
							"Tamanho máximo de linhas da MsGetDados",; 				// ESPANHOL
							"Tamanho máximo de linhas da MsGetDados" )              // INGLES

NewMv("MV_ENDUPD","webshare.rm.com.br","C","Endereço da UPDATE Automático",;              // PORTUGUES
						  				   "Endereço da UPDATE Automático",; 			   // ESPANHOL
						  				   "Endereço da UPDATE Automático" )              // INGLES

NewMv("MV_USUUPD","anonymous","C","Login para o endereço da UPDATE Automático",;              // PORTUGUES
								  "Login para o endereço da UPDATE Automático",; 			  // ESPANHOL
								  "Login para o endereço da UPDATE Automático" )              // INGLES
						  								
NewMv("MV_PSWUPD","","C","Senha para o endereço da UPDATE Automático",;            // PORTUGUES
						 "Senha para o endereço da UPDATE Automático",; 		   // ESPANHOL
						 "Senha para o endereço da UPDATE Automático" )            // INGLES
						 						 
//Projeto BSB  
NewMv("MV_BANCO", "","C","Codigo do Banco",;	// PORTUGUES
							"Codigo do Banco",;  // ESPANHOL
							"Codigo do Banco" )	// INGLES

NewMv("MV_IMPNFC","2","C","Indica se deseja emitir as NFs Canceladas nos relatórios de Nota Fiscal de Entrada. (1-Sim | 2-Não).",;	// PORTUGUES
						  "Indica se deseja emitir as NFs Canceladas nos relatórios de Nota Fiscal de Entrada. (1-Si | 2-No).",;	// ESPANHOL
						  "Indica se deseja emitir as NFs Canceladas nos relatórios de Nota Fiscal de Entrada. (1-Yes | 2-No)." )	// INGLES

NewMv("MV_GERCOM","1","C","Indica se deseja gerar a comissão dos Vendedores levando em consideração os Impostos da Movimentação ou não. (1-Sim | 2-Não).",;	// PORTUGUES
						  "Indica se deseja gerar a comissão dos Vendedores levando em consideração os Impostos da Movimentação ou não. (1-Si | 2-No).",;	// ESPANHOL
						  "Indica se deseja gerar a comissão dos Vendedores levando em consideração os Impostos da Movimentação ou não. (1-Yes | 2-No)." )	// INGLES						  

NewMv("MV_CONTSOC","2.2/2.3/2.7","C","Percentagens referente Contr.Seguridade Social: Pessoa Fisica:=2.2,Seg.Especial 2.3,Juridica:= 2.7",;	// PORTUGUES
						  			 "Porcentajes referentes a Contribucion Seguridad Social: Persona fisica=2.2, Seg. Especial =2.7; Juridica =2.7",;	// ESPANHOL
						  			 "Percentages refering to Social Security Contrib: Natural Person:=2.2, Special Security 2.3, Legal Entity:=2.7" )	// INGLES						  
				  
NewMv("MV_BXTITBO","2","C","Indica se sera permitida a baixa do titulo manual que esta em bordero(1-Sim | 2-Não).",;	// PORTUGUES
						  "Indica se sera permitida a baixa do titulo manual que esta em bordero(1-Sim | 2-Não).",;	// ESPANHOL
						  "Indica se sera permitida a baixa do titulo manual que esta em bordero(1-Sim | 2-Não)." )	// INGLES						  

NewMv("MV_VL10925",0,"N","Valor maximo de pagamentos no periodo para dispensa da retencao de PIS/COFINS/CSLL",;	// PORTUGUES
						  "Valor maximo de pagamentos no periodo para dispensa da retencao de PIS/COFINS/CSLL",;	// ESPANHOL
						  "Valor maximo de pagamentos no periodo para dispensa da retencao de PIS/COFINS/CSLL" )	// INGLES						  
						  
NewMv("MV_VLRETIR",0,"N",	"Valor minimo para dispensa de retencao de IRRF.",;	// PORTUGUES
							"Valor minimo para dispensa de retencao de IRRF.",;	// ESPANHOL
							"Valor minimo para dispensa de retencao de IRRF." )	// INGLES						  

NewMv("MV_NFESERV","1","C",	"Tipo de mensagem a ser exibida na nfse.1=Desc. Serv;2=Desc.Serv+Msg NF;3=Desc.Serv+Imp+Msg NF;4=Desc.Prod;5=Desc.Prod+Imp+Msg NF;6=Msg NF+Imp;7=Desc.Prod+Desc.Aux+Msg NF",;	// PORTUGUES
							"Tipo de mensagem a ser exibida na nfse.1=Desc. Serv;2=Desc.Serv+Msg NF;3=Desc.Serv+Imp+Msg NF;4=Desc.Prod;5=Desc.Prod+Imp+Msg NF;6=Msg NF+Imp;7=Desc.Prod+Desc.Aux+Msg NF",;	// ESPANHOL
							"Tipo de mensagem a ser exibida na nfse.1=Desc. Serv;2=Desc.Serv+Msg NF;3=Desc.Serv+Imp+Msg NF;4=Desc.Prod;5=Desc.Prod+Imp+Msg NF;6=Msg NF+Imp;7=Desc.Prod+Desc.Aux+Msg NF")	// INGLES							  

NewMv("MV_TIPORET","1","C",	"1=Retenção de impostos no valor total da Nota Fiscal. 2=Retenção de impostos somente no financeiro.",;	// PORTUGUES
							"1=Retenção de impostos no valor total da Nota Fiscal. 2=Retenção de impostos somente no financeiro.",;	// ESPANHOL
							"1=Retenção de impostos no valor total da Nota Fiscal. 2=Retenção de impostos somente no financeiro." )	// INGLES						  


NewMv("MV_OSHRFAT","1","C",	"Indica o tipo de horas usadas para cálcular o valor do serviço: 1=Livre, 2=Sugere Previsto, 3=Sugere Realizado,4=Usa Previsto,5=Usa Realizado",;	// PORTUGUES
							"Indica o tipo de horas usadas para cálcular o valor do serviço: 1=Livre, 2=Sugere Previsto, 3=Sugere Realizado,4=Usa Previsto,5=Usa Realizado",;	// ESPANHOL
							"Indica o tipo de horas usadas para cálcular o valor do serviço: 1=Livre, 2=Sugere Previsto, 3=Sugere Realizado,4=Usa Previsto,5=Usa Realizado" )	// INGLES						  
						   
NewMv("MV_NCOLNCM",2,"N",	"1=Imprime 1 coluna na legenda do NCM, 2=Imprime 2 colunas na legenda do NCM.",;	// PORTUGUES
							"1=Imprime 1 coluna na legenda do NCM, 2=Imprime 2 colunas na legenda do NCM.",;	// ESPANHOL
							"1=Imprime 1 coluna na legenda do NCM, 2=Imprime 2 colunas na legenda do NCM." )	// INGLES						  

NewMv("MV_NDIASMB",3,"N",	"Quantidade de dias para pesquisar titulos no movimento bancario",;	// PORTUGUES
							"Quantidade de dias para pesquisar titulos no movimento bancario",;	// ESPANHOL
							"Quantidade de dias para pesquisar titulos no movimento bancario" )	// INGLES						  
								 
NewMv("MV_SIMPLES","N","C",	"Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// PORTUGUES
							"Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// ESPANHOL
							"Empresa optante pelo SIMPLES (S-SIM/N-NAO)" )	// INGLES						  

NewMv("MV_DECVUNI",5,"N",	"Decimais para precisão do campo Valor unitário da Danfe",;	// PORTUGUES
							"Decimais para precisão do campo Valor unitário da Danfe",;	// ESPANHOL
							"Decimais para precisão do campo Valor unitário da Danfe" )	// INGLES						  

// Permitir a entrada de CPF/CNPJ duplicados no cadastro mediante paramatros abaixo:
// Frasson - 23/06/2010

NewMv("MV_VALCNPJ","2","C",	"Parametro que informa se permite CNPJ duplicado no cadastro de pessoas. 1=Permite, 2=Não Permite (Padrão = 2)",;	// PORTUGUES
							"Parametro que informa se permite CNPJ duplicado no cadastro de pessoas. 1=Permite, 2=Não Permite (Padrão = 2)",;	// ESPANHOL
							"Parametro que informa se permite CNPJ duplicado no cadastro de pessoas. 1=Permite, 2=Não Permite (Padrão = 2)" )	// INGLES						  

NewMv("MV_VALCPF","2","C",	"Parametro que informa se permite CPF duplicado no cadastro de pessoas. 1=Permite, 2=Não Permite (Padrão = 2)",;	// PORTUGUES
							"Parametro que informa se permite CPF duplicado no cadastro de pessoas. 1=Permite, 2=Não Permite (Padrão = 2)",;	// ESPANHOL
							"Parametro que informa se permite CPF duplicado no cadastro de pessoas. 1=Permite, 2=Não Permite (Padrão = 2)" )	// INGLES						  

NewMv("MV_VLOTPED","N","C",	"Valida lote no pedido de venda / documento de saída (S-SIM/N-NAO)",;	// PORTUGUES
							"Valida lote no pedido de venda / documento de saída (S-SIM/N-NAO)",;	// ESPANHOL
							"Valida lote no pedido de venda / documento de saída (S-SIM/N-NAO)" )	// INGLES						  

NewMv("MV_DANTADE",45,"N",	"Determina o tamanho da descrição do produto do item da DANFE para quebra de linha da descrição",;	// PORTUGUES
							"Determina o tamanho da descrição do produto do item da DANFE para quebra de linha da descrição",;	// ESPANHOL
							"Determina o tamanho da descrição do produto do item da DANFE para quebra de linha da descrição" )	// INGLES

NewMv("MV_DANTIDE","1","C",	"Determina a descrição do produto do item da DANFE a ser impressa (1-Item NF, 2-Item NF+Desc. Auxiliar, 3-Item+Desc. Aux.+NF Origem)",;	// PORTUGUES
							"Determina a descrição do produto do item da DANFE a ser impressa (1-Item NF, 2-Item NF+Desc. Auxiliar, 3-Item+Desc. Aux.+NF Origem)",;	// ESPANHOL
							"Determina a descrição do produto do item da DANFE a ser impressa (1-Item NF, 2-Item NF+Desc. Auxiliar, 3-Item+Desc. Aux.+NF Origem)" )	// INGLES

NewMv("MV_CNPJAUT","","C","Cnpj da matriz para validacao do certificado digital",;	// PORTUGUES
							"Cnpj da matriz para validacao do certificado digital",;	// ESPANHOL
							"Cnpj da matriz para validacao do certificado digital" )	// INGLES

// Criar parâmetro para determinar o tipo de nomenclatura do arquivo de remessa de cnab:
// Frasson - 08/07/2010

NewMv("MV_TIPCNAB","1","C",	"Tp Arq.CNAB Rec/Pag. (1=Tipo+Data+Seqüenc., 2=Tipo+Seqüenc., 3=Tipo+Banco+Seqüenc., 4=Banco+Seqüenc., 5=Seqüenc)",;	// PORTUGUES
							"Tp Arq.CNAB Rec/Pag. (1=Tipo+Data+Seqüenc., 2=Tipo+Seqüenc., 3=Tipo+Banco+Seqüenc., 4=Banco+Seqüenc., 5=Seqüenc)",;	// ESPANHOL
							"Tp Arq.CNAB Rec/Pag. (1=Tipo+Data+Seqüenc., 2=Tipo+Seqüenc., 3=Tipo+Banco+Seqüenc., 4=Banco+Seqüenc., 5=Seqüenc)") 	// INGLES


NewMv("MV_PVALTPR","S","C",	"Permite alterar o preço unitário do item do pedido de venda (S-SIM/N-NAO)",;	// PORTUGUES
							"Permite alterar o preço unitário do item do pedido de venda (S-SIM/N-NAO)",;	// ESPANHOL
							"Permite alterar o preço unitário do item do pedido de venda (S-SIM/N-NAO)") 	// INGLES

NewMv("MV_PVALTCO","N","C",	"Permite alterar a comissão do produto no pedido de venda (S-SIM/N-NAO)",;	// PORTUGUES
							"Permite alterar a comissão do produto no pedido de venda (S-SIM/N-NAO)",;	// ESPANHOL
							"Permite alterar a comissão do produto no pedido de venda (S-SIM/N-NAO)") 	// INGLES

NewMv("MV_PVSALDO","1","C",	"Utiliza saldo em estoque no pedido de venda (1=Saldo Atual, 2=Saldo Atual - Empenho, 3= Valida Saldo Atual - Empenho)",;	// PORTUGUES
				  			"Utiliza saldo em estoque no pedido de venda (1=Saldo Atual, 2=Saldo Atual - Empenho, 3= valida Saldo Atual - Empenho)",;	// ESPANHOL
							"Utiliza saldo em estoque no pedido de venda (1=Saldo Atual, 2=Saldo Atual - Empenho, 3= valida Saldo Atual - Empenho)") 	// INGLES

NewMv("MV_CODSERV","","C",	"Informar o código de serviço utilizado para gerar ordem de serviço pelo pedido",;	// PORTUGUES
				  			"Informar o código de serviço utilizado para gerar ordem de serviço pelo pedido",;	// ESPANHOL
							"Informar o código de serviço utilizado para gerar ordem de serviço pelo pedido") 	// INGLES

NewMv("MV_SINCODP","1","C",	"Parametro para tratamento do cadigo do produto para o arquivo sintegra. (1=Para retirar primeiro caracter / 2=Para retirar ultimo caracter.)",;	// PORTUGUES
							"Parametro para tratamento do cadigo do produto para o arquivo sintegra. (1=Para retirar primeiro caracter / 2=Para retirar ultimo caracter.)",;	// ESPANHOL
							"Parametro para tratamento do cadigo do produto para o arquivo sintegra. (1=Para retirar primeiro caracter / 2=Para retirar ultimo caracter.)") 	// INGLES

NewMv("MV_INCREST","1","C",	"Parametro para tratamento da inscrição estadual para o cadastro de pessoas. (1=Não permite repetir IE previamente cadastrada / 2=Permite repetir IE previamente cadastrada.)",;	// PORTUGUES
							"Parametro para tratamento da inscrição estadual para o cadastro de pessoas. (1=Não permite repetir IE previamente cadastrada / 2=Permite repetir IE previamente cadastrada.)",;	// ESPANHOL
							"Parametro para tratamento da inscrição estadual para o cadastro de pessoas. (1=Não permite repetir IE previamente cadastrada / 2=Permite repetir IE previamente cadastrada.)") 	// INGLES
														
NewMv("MV_REGESIM",".F.","L",	"Habilita o Registro Simplificado MT(.T.=Habilita / .F.=Não habilita).",;	// PORTUGUES
								"Habilita o Registro Simplificado MT(.T.=Habilita / .F.=Não habilita).",;	// ESPANHOL
								"Habilita o Registro Simplificado MT(.T.=Habilita / .F.=Não habilita).") 	// INGLES
								
NewMv("MV_STBONIF",".T.","L",	"Define se ST de produto com bonificação é calculada no financeiro(.T.=SIM / .F.=NÃO).",;	// PORTUGUES
									"Define se ST de produto com bonificação é calculada no financeiro(.T.=SIM / .F.=NÃO).",;	// ESPANHOL
									"Define se ST de produto com bonificação é calculada no financeiro(.T.=SIM / .F.=NÃO).") 	// INGLES
									
NewMv("MV_DTCOMIS","1","N",	"Define se a data da comissão será igual a do extrato ou a data base (1=EXTRATO / 2=DATA BASE).",;	// PORTUGUES
									"Define se a data da comissão será igual a do extrato ou a data base (1=EXTRATO / 2=DATA BASE).",;	// ESPANHOL
									"Define se a data da comissão será igual a do extrato ou a data base (1=EXTRATO / 2=DATA BASE).") 	// INGLES									

NewMv("MV_PERCATM","0","N","Percentual da Carga Tributaria Media, do destinatario MT.",;	// PORTUGUES
							"Percentual da Carga Tributaria Media, do destinatario MT.",;	// ESPANHOL
							"Percentual da Carga Tributaria Media, do destinatario MT.") 	// INGLES
							
NewMv("MV_PERCOMS","1","C","Considera Percentual de Comissão? (1= Documento / 2= Cadastro de Pessoa.) ",;   // PORTUGUES
						   "Considera Percentual de Comissão? (1= Documento / 2= Cadastro de Pessoa.)",;    // ESPANHOL
						   "Considera Percentual de Comissão? (1= Documento / 2= Cadastro de Pessoa.)")	    // INGLES 
						   
NewMv("MV_NOMENFE","1","C","Define Nomenclatura do XML? (1= Chave de Acesso da NF-e, 2= Protocolo de uso)",;   // PORTUGUES
					 	   "Define Nomenclatura do XML? (1= Chave de Acesso da NF-e, 2= Protocolo de uso)",;   // ESPANHOL
					   	   "Define Nomenclatura do XML? (1= Chave de Acesso da NF-e, 2= Protocolo de uso)")	// INGLES

NewMv("MV_LOTEVEN","0","N",	"Sequencia numerica do lote",;	// PORTUGUES
							"Sequencia numerica do lote",;
							"Sequencia numerica do lote")
							
NewMv("MV_TVAROS","","C",	"Tabela Variável da Ordem de Serviço (Chaves: 01, 02, 03 e 04)",;	// PORTUGUES
							"Tabela Variável da Ordem de Serviço (Chaves: 01, 02, 03 e 04)",;
							"Tabela Variável da Ordem de Serviço (Chaves: 01, 02, 03 e 04)")

NewMv("MV_TVARPES","","C",	"Tabelas Variáveis do Cadastro de Pessoa (Chaves: 05, 06, 07 e 08)",;	// PORTUGUES
							"Tabelas Variáveis do Cadastro de Pessoa (Chaves: 05, 06, 07 e 08)",;
							"Tabelas Variáveis do Cadastro de Pessoa (Chaves: 05, 06, 07 e 08)")

NewMv("MV_TVARPRO","","C",	"Tabelas Variáveis do Cadastro de Produto (Chaves: 09, 10, 11 e 12)",;	// PORTUGUES
							"Tabelas Variáveis do Cadastro de Produto (Chaves: 09, 10, 11 e 12)",;
							"Tabelas Variáveis do Cadastro de Produto (Chaves: 09, 10, 11 e 12)")

NewMv("MV_TREPORT","2","N","Habilita impressão dos relatórios utilizando componente gráfico (TReport). Opções: 1 - Não Utiliza | 2 – Utiliza | 3 – Pergunta se utiliza",;   // PORTUGUES
					 	   "Habilita impressão dos relatórios utilizando componente gráfico (TReport). Opções: 1 - Não Utiliza | 2 – Utiliza | 3 – Pergunta se utiliza",;      // ESPANHOL
					   	   "Habilita impressão dos relatórios utilizando componente gráfico (TReport). Opções: 1 - Não Utiliza | 2 – Utiliza | 3 – Pergunta se utiliza")	    // INGLES
													
NewMv("MV_ESTICM","AC17AL17AM17AP17BA17CE17DF17ES17GO17MA17MG18MS17MT17PA17PB17PE17PI17PR18RJ18RN17RO17RR17RS18SC17SE17SP18TO17","C","Aliquota de ICMS de cada estado. Informar a sigla e em seguida a aliquota, para calculo de ICMS complementar.",;	// PORTUGUES
							"Aliquota de ICMS de cada estado. Informar a sigla e em seguida a aliquota, para calculo de ICMS complementar.",;
							"Aliquota de ICMS de cada estado. Informar a sigla e em seguida a aliquota, para calculo de ICMS complementar.")

NewMv("MV_RELTLS",.F.,"L","Informe se o servidor de SMTP possui conexão do tipo segura(TLS)",;	//PORTUGUES
							'Informi se el servidor de SMTP tiene conexion del tipo segura(TLS)',;	//ESPANHOL
							'Enter if the SMTP server has a safe-type connection (TLS)')				//INGLES
					
NewMv("MV_RELSSL",.F.,"L","Define se o envio e recebimento de e-mails utilizará conexão segura (SSL)",;	//PORTUGUES
							'Define si debe habilitarse el SSL en el envio y recepcion de e-mails',;	//ESPANHOL
							'Difene whether SSL is enabled when receiving e-mails.')				//INGLES

NewMv("MV_DESCZF",.T.,"L","Indica se calcula o desconto Suframa. (.T.-Calcula,.F.-Não Calcula)",;	// PORTUGUES
							"Indica si calcula descuento Suframa. (.T.-Calcula,.F.-No Calcula)",;
							"Indicates if calculates SUFRAMA discount. (T.-Calculate,.F.-Do not Calculate)")
							
NewMv("MV_DESCALC","N","C","Considera Desconto Calculado",;   // PORTUGUES
 					 	       "Considera Desconto Calculado",;  // ESPANHOL
 					   	       "Considera Desconto Calculado")	 // INGLES

NewMv("MV_ULTPRST",.F.,"L","Indica se considera a ST para o último preço de compra. (.T.-Considera,.F.-Não Considera)",;	// PORTUGUES
							"Indica se considera a ST para o último preço de compra. (.T.-Considera,.F.-Não Considera)",;
							"Indica se considera a ST para o último preço de compra. (.T.-Considera,.F.-Não Considera)")
							
NewMv("MV_IMPNFE","C:\FIRST_IMP_NFE\","C","Diretório de armazenamento dos arquivos XML e TXT de importação",;   // PORTUGUES
												"Diretório de armazenamento dos arquivos XML e TXT de importação",;  // ESPANHOL
												"Diretório de armazenamento dos arquivos XML e TXT de importação")	 // INGLES

NewMv("MV_ALIQR50",.T.,"L","Indica se o Sistema irá gerar a alíquota de ICMS no registro 54 da mesma maneira que é gerado no registro 50, para operações isentas ou outras.",;   // PORTUGUES
												"Indica se o Sistema irá gerar a alíquota de ICMS no registro 54 da mesma maneira que é gerado no registro 50, para operações isentas ou outras.",;  // ESPANHOL
												"Indica se o Sistema irá gerar a alíquota de ICMS no registro 54 da mesma maneira que é gerado no registro 50, para operações isentas ou outras. ")	 // INGLES
						 					   	      
NewMv("MV_REGIESP","","C","Informar o Regime especial de tributação :  1 – ME Municipal; 2 – Estimativa; 3 – Sociedade de Profissionais; 4 – Cooperativa; 5 – MEI; 6 – ME ou EPP",;   // PORTUGUES
 					 	       "Informar o Regime especial de tributação :  1 – ME Municipal; 2 – Estimativa; 3 – Sociedade de Profissionais; 4 – Cooperativa; 5 – MEI; 6 – ME ou EPP",;  // ESPANHOL
 					   	       "Informar o Regime especial de tributação :  1 – ME Municipal; 2 – Estimativa; 3 – Sociedade de Profissionais; 4 – Cooperativa; 5 – MEI; 6 – ME ou EPP")	 // INGLES						   
							   
NewMv("MV_INCECUL","2","C","Informar se o contribuinte é optante do incentivo a cultura para que seja gerada a TAG <IncentivadorCultural>. 1 – Sim; 2 – Não",;   // PORTUGUES
 					 	    "Informar se o contribuinte é optante do incentivo a cultura para que seja gerada a TAG <IncentivadorCultural>. 1 – Sim; 2 – Não",;  // ESPANHOL
 					   	    "Informar se o contribuinte é optante do incentivo a cultura para que seja gerada a TAG <IncentivadorCultural>. 1 – Sim; 2 – Não")	 // INGLES							   

NewMv("MV_IMPPED","SM4C090","C","Informe o fonte de impressão Gráfica do Pedido de Venda.",;   // PORTUGUES
								"Informe o fonte de impressão Gráfica do Pedido de Venda.",;  // ESPANHOL
								"Informe o fonte de impressão Gráfica do Pedido de Venda.")	// INGLES
								
NewMv("MV_SPEDEXC","24","N","Prazo em horas para cancelamento da NFe conforme determinação da Sefaz de cada estado.",;	// PORTUGUES
										"Prazo em horas para cancelamento da NFe conforme determinação da Sefaz de cada estado.",; // ESPANHOL
										"Prazo em horas para cancelamento da NFe conforme determinação da Sefaz de cada estado." )	// INGLES

NewMv("MV_NFECAEV","T","L","Ativar o Cancelamento da NF-e como Evento",;	// PORTUGUES
										"Ativar o Cancelamento da NF-e como Evento",; // ESPANHOL
										"Ativar o Cancelamento da NF-e como Evento" )	// INGLES
								
NewMv("MV_CODPROS","","C","Informe seu código da Prosoft para compor o nome do arquivo de Exportação",;   // PORTUGUES
 					 	    "Informe seu código da Prosoft para compor o nome do arquivo de Exportação",;  // ESPANHOL
 					   	    "Informe seu código da Prosoft para compor o nome do arquivo de Exportação")	 // INGLES	
 					   	    
NewMv("MV_SEQPROS","","C","Última Sequência da Exportação Prosoft",;   // PORTUGUES
 					 	    "Última Sequência da Exportação Prosoft",;  // ESPANHOL
 					   	    "Última Sequência da Exportação Prosoft")	 // INGLES
							
NewMv("MV_SR54IPI","F","L",	"Habilita/Desabilita a soma do valor do IPI no Registro 54, quando tiver calculo do IPI na Nota Fiscal, mas este não gera credito no livro.",;	//PORTUGUES
								"Habilita/Desabilita a soma do valor do IPI no Registro 54, quando tiver calculo do IPI na Nota Fiscal, mas este não gera credito no livro.",;			//ESPANHOL
								"Habilita/Desabilita a soma do valor do IPI no Registro 54, quando tiver calculo do IPI na Nota Fiscal, mas este não gera credito no livro.")		//INGLES

// Parâmetros para o requisito 001417 do projeto F11.5.4_FI
// Criar uma função para definir se a SA1 estiver vazio o parâmetro é igual a S,  se estiver preenchido deve ser igual a N.
IF !GetMv("MV_NUMAUTP",.T.)
	NewMv("MV_NUMAUTP",Numautp(),"C",	"Utiliza numeração automática na inclusão de Cliente, Fornecedor, Vendedor e Transportadora(S/N).",;	//PORTUGUES
											"Utiliza numeração automática na inclusão de Cliente, Fornecedor, Vendedor e Transportadora(S/N).",;			//ESPANHOL
											"Utiliza numeração automática na inclusão de Cliente, Fornecedor, Vendedor e Transportadora(S/N).")		//INGLES
EndIf
NewMv("MV_NUMAUTC","C00000","C",	"Código do último cliente incluído por numeração automática.",;	//PORTUGUES
										"Código do último cliente incluído por numeração automática.",;	//ESPANHOL
										"Código do último cliente incluído por numeração automática.")		//INGLES

NewMv("MV_NUMAUTF","F00000","C",	"Código do último fornecedor incluído por numeração automática.",;	//PORTUGUES
										"Código do último fornecedor incluído por numeração automática.",;	//ESPANHOL
										"Código do último fornecedor incluído por numeração automática.")	//INGLES

NewMv("MV_NUMAUTV","V00000","C",	"Código do último vendedor incluído por numeração automática.",;	//PORTUGUES
										"Código do último vendedor incluído por numeração automática.",;	//ESPANHOL
										"Código do último vendedor incluído por numeração automática.")	//INGLES

NewMv("MV_NUMAUTT","T00000","C",	"Código da última transportadora incluída por numeração automática.",;	//PORTUGUES
										"Código da última transportadora incluída por numeração automática.",;	//ESPANHOL
										"Código da última transportadora incluída por numeração automática.")		//INGLES
										
NewMv("MV_TPRETPC","1","N",	"Define se o acumulador da retenção do PCC será baseada no(s): 1 - Documentos Fiscais; 2 - Títulos Financeiros",;	//PORTUGUES
										"Define se o acumulador da retenção do PCC será baseada no(s): 1 - Documentos Fiscais; 2 - Títulos Financeiros",;	//ESPANHOL
										"Define se o acumulador da retenção do PCC será baseada no(s): 1 - Documentos Fiscais; 2 - Títulos Financeiros")	//INGLES										

NewMv("MV_VALTPRO","S","C",	"Permite alterar o preço unitário do subitem na ordem de serviço (S-SIM/N-NAO)",;	// PORTUGUES
							"Permite alterar o preço unitário do subitem na ordem de serviço (S-SIM/N-NAO)",;	// ESPANHOL
							"Permite alterar o preço unitário do subitem na ordem de serviço (S-SIM/N-NAO)") 	// INGLES
							
NewMv("MV_QUADCUB","N","C","Permite informar a quantidade do produto ou serviço no pedido de venda através da grandeza física do m² ou m³: M2 = Metro quadrado – M3 = metro cúbico – N = Normal.",;	// PORTUGUES
							"Permite informar a quantidade do produto ou serviço no pedido de venda através da grandeza física do m² ou m³: M2 = Metro quadrado – M3 = metro cúbico – N = Normal.",;	// ESPANHOL
							"Permite informar a quantidade do produto ou serviço no pedido de venda através da grandeza física do m² ou m³: M2 = Metro quadrado – M3 = metro cúbico – N = Normal.") 	// INGLES

NewMv("MV_LTDANFE","S","C","Informa se deve incluir o Lote no XML da DANFE. S=SIM e N=NAO",;	// PORTUGUES
							"Informa se deve incluir o Lote no XML da DANFE. S=SIM e N=NAO",;	// ESPANHOL
							"Informa se deve incluir o Lote no XML da DANFE. S=SIM e N=NAO") 	// INGLES

NewMv("MV_FCICFOP","101|105|107|109|111|113|116|118|122|124|125",;
		"C","Informa os CFOPs que implicarão em FCI (apenas os últimos três dígitos de cada)",;	// PORTUGUES
							"Informa os CFOPs que implicarão em FCI (apenas os últimos três dígitos de cada)",;	// ESPANHOL
							"Informa os CFOPs que implicarão em FCI (apenas os últimos três dígitos de cada)") 	// INGLES

NewMv("MV_FCIDANF",".F.","L",".T. Se deve imprimir FCI na DANFE, .F. caso contrário",;	// PORTUGUES
							".T. Se deve imprimir FCI na DANFE, .F. caso contrário",;	// ESPANHOL
							".T. Se deve imprimir FCI na DANFE, .F. caso contrário") 	// INGLES

NewMv("MV_PRCBRUT","N","C","Determina se utiliza preço bruto no pedido de venda",;	// PORTUGUES
							"Determina se utiliza preço bruto no pedido de venda",;	// ESPANHOL
							"Determina se utiliza preço bruto no pedido de venda") 	// INGLES

NewMv("MV_IPIBRUT","","C","Informar o tipo da base de cálculo para o Vlr. de IPI, sendo (S) para considerar sobre o valor bruto ou (N) para considerar sobre o valor líquido do Pedido de Venda.",;	// PORTUGUES
						  "Informar o tipo da base de cálculo para o Vlr. de IPI, sendo (S) para considerar sobre o valor bruto ou (N) para considerar sobre o valor líquido do Pedido de Venda.",;	// ESPANHOL
						  "Informar o tipo da base de cálculo para o Vlr. de IPI, sendo (S) para considerar sobre o valor bruto ou (N) para considerar sobre o valor líquido do Pedido de Venda.") 	// INGLES							

NewMv("MV_QUBRAOS",".F.","L","Determina se a partir do Ordem de Serviço cria o orçamento separado para as mercadorias e outro para serviços",;	// PORTUGUES
								 "Determina se a partir do Ordem de Serviço cria o orçamento separado para as mercadorias e outro para serviços",;	// ESPANHOL
								 "Determina se a partir do Ordem de Serviço cria o orçamento separado para as mercadorias e outro para serviços") 	// INGLES
NewMv("MV_FRMPRC","1","C",	"Determina o tipo de formação de preço utilizada: 1 - Antiga, 2 - Nova",;	// PORTUGUES
							"Determina o tipo de formação de preço utilizada: 1 - Antiga, 2 - Nova",;	// ESPANHOL
							"Determina o tipo de formação de preço utilizada: 1 - Antiga, 2 - Nova") 	// INGLES

IF !GetMv("MV_DEFSPEC",.T.)
	NewMv("MV_DEFSPEC",SmDefSpec(),"C",	"Determina o valor default para o campo Espécie do cabeçalho do Pedido de Venda, Documento de Saída e Documento de Entrada",;	// PORTUGUES
								"Determina o valor default para o campo Espécie do cabeçalho do Pedido de Venda, Documento de Saída e Documento de Entrada",;	// ESPANHOL
								"Determina o valor default para o campo Espécie do cabeçalho do Pedido de Venda, Documento de Saída e Documento de Entrada") 	// INGLES
EndIf

NewMv("MV_CODPROD","000000000000001","C","Númeração automática do Código do Produto (também usado na importação do arquivo xml)",;	// PORTUGUES
							"Númeração automática do Código do Produto (também usado na importação do arquivo xml)",;	// ESPANHOL
							"Determina o valor para código do produto na importação do arquivo xml") 	// INGLES
NewMv("MV_LOCALXML","","C","Determina o valor para armazem na importação do arquivo xml",;	// PORTUGUES
							"Determina o valor para armazem na importação do arquivo xml",;	// ESPANHOL
							"Determina o valor para armazem na importação do arquivo xml") 	// INGLES
NewMv("MV_TESXML","","C","Determina o valor para TES de Entrada na importação do arquivo xml",;	// PORTUGUES
							"Determina o valor para TES de Entrada na importação do arquivo xml",;	// ESPANHOL
							"Determina o valor para TES de Entrada na importação do arquivo xml") 	// INGLES

NewMv("MV_ALTCOMV","S","C",	"Permite alterar a comissão do vendedor no pedido de venda/documento de saída (S-SIM/N-NAO)",;	// PORTUGUES
							"Permite alterar a comissão do vendedor no pedido de venda/documento de saída (S-SIM/N-NAO)",;	// ESPANHOL
							"Permite alterar a comissão do vendedor no pedido de venda/documento de saída (S-SIM/N-NAO)") 	// INGLES
									
NewMv("MV_QATUPV","N","C",	"Determina se o Saldo em Estoque estará atualizado ao alterar/vizualizar o pedido de venda: (S-SIM/N-NAO)",;	// PORTUGUES
							"Determina se o Saldo em Estoque estará atualizado ao alterar/vizualizar o pedido de venda: (S-SIM/N-NAO)",;	// ESPANHOL
							"Determina se o Saldo em Estoque estará atualizado ao alterar/vizualizar o pedido de venda: (S-SIM/N-NAO)") 	// INGLES

NewMv("MV_NFELIMI","0","N",	"Limite mensal de envio de nfe",;	// PORTUGUES
							"Limite mensal de envio de nfe",;	// ESPANHOL
							"Limite mensal de envio de nfe") 	// INGLES
													
NewMv("MV_RELPEDC","1","N",	"Tipo do relatório do pedido de compra",;	// PORTUGUES
							"Tipo do relatório do pedido de compra",;	// ESPANHOL
							"Tipo do relatório do pedido de compra") 	// INGLES

NewMv("MV_INFOLOT","1","N",	"Determina no PV se produto com lote virá preenchido automaticamente. Informe 1 para Sim e 2 para Não",; //PORTUGUES
							"Determina no PV se produto com lote virá preenchido automaticamente. Informe 1 para Sim e 2 para Não",; //ESPANHOL
							"Determina no PV se produto com lote virá preenchido automaticamente. Informe 1 para Sim e 2 para Não")  //INGLES
							
NewMv("MV_TVARPV","","C",	"Tabela Variável do Pedido de Venda (Chaves: 13, 14, 15 e 16)",;	// PORTUGUES
							"Tabela Variável do Pedido de Venda (Chaves: 13, 14, 15 e 16)",;		//ESPANHOL
							"Tabela Variável do Pedido de Venda (Chaves: 13, 14, 15 e 16)")		//INGLES
							
NewMv("MV_ALTPVPA","1","N",	"Define se permite alterar PV faturados parcialmente. Informe 1 para Não ou 2 para Sim",;	// PORTUGUES
							"Define se permite alterar PV faturados parcialmente. Informe 1 para Não ou 2 para Sim",;		//ESPANHOL
							"Define se permite alterar PV faturados parcialmente. Informe 1 para Não ou 2 para Sim")		//INGLES

NewMv("MV_AGRSERV","1","C",	"Define se os serviços serão agrupados na Nfs-e e RPS. Informe 1 para Não ou 2 para Sim",;	// PORTUGUES
							"Define se os serviços serão agrupados na Nfs-e e RPS. Informe 1 para Não ou 2 para Sim",;		//ESPANHOL
							"DDefine se os serviços serão agrupados na Nfs-e e RPS. Informe 1 para Não ou 2 para Sim")		//INGLES

NewMv("MV_WFSRVDV"," ","C",	"URL do Servidor WF",;	// PORTUGUES
							"URL do Servidor WF",;		//ESPANHOL
							"URL do Servidor WF")		//INGLES

NewMv("MV_MULTRAT"," ","C",	"Permite a manipulação múltipla de rateios de títulos",;	// PORTUGUES
							"Permite la manipulación múltipla de rateos de facturas",;		//ESPANHOL
							"Allows the manipulation of multiples apportionment of fares")		//INGLES

NewMv("MV_ESTCOMI","0","N",	"Número de dias aceitos para a devolução para que o desconto de comissão seja lançado automaticamente (-1 para sem limite, 0 para nunca lançar)",;	// PORTUGUES
							"Número de dias aceitos para a devolução para que o desconto de comissão seja lançado automaticamente (-1 para sem limite, 0 para nunca lançar)",;		//ESPANHOL
							"Número de dias aceitos para a devolução para que o desconto de comissão seja lançado automaticamente (-1 para sem limite, 0 para nunca lançar)")		//INGLES

NewMv("MV_DOCCOMI","C00000000","C",	"Numeração de comissão manual",;	// PORTUGUES
									"Numeração de comissão manual",;	//ESPANHOL
									"Numeração de comissão manual")		//INGLES

NewMv("MV_DANFTSS","","C",	"Determina a pasta onde a DANFE do TSS será salva",;	// PORTUGUES
							"Determina a pasta onde a DANFE do TSS será salva",;	//ESPANHOL
							"Determina a pasta onde a DANFE do TSS será salva")		//INGLES

NewMv("MV_PRCPAD","   ","C",	"Define Tabela de Preço padrão para importação do arquivo .txt no Pedido de Venda",;	// PORTUGUES
								"Define Tabela de Preço padrão para importação do arquivo .txt no Pedido de Venda",;	//ESPANHOL
								"Define Tabela de Preço padrão para importação do arquivo .txt no Pedido de Venda")		//INGLES

If !GetMv("MV_OBRICGC",.T.)
	NewMv("MV_OBRICGC",SmObgCgc(),"C",	"Determina se o CNPJ/CPF será obrigatório no cadastro de Pessoa/Cli/Forn/Vend e Transp. Informe 1 para Sim e 2 para Não",;	// PORTUGUES
								"Determina se o CNPJ/CPF será obrigatório no cadastro de Pessoa/Cli/Forn/Vend e Transp. Informe 1 para Sim e 2 para Não",;	//ESPANHOL
								"Determina se o CNPJ/CPF será obrigatório no cadastro de Pessoa/Cli/Forn/Vend e Transp. Informe 1 para Sim e 2 para Não")		//INGLES
EndIf

NewMv("MV_FATUNI","4","C",	"Determina o nível de unificação do faturamento. 0 – Nenhum, 1 – Até Envio de NFe, 2 – Validação de Inconsistências, 3 – Impressão de DANFe, 4 – Impressão de Boleto",;	// PORTUGUES
							"Determina o nível de unificação do faturamento. 0 – Nenhum, 1 – Até Envio de NFe, 2 – Validação de Inconsistências, 3 – Impressão de DANFe, 4 – Impressão de Boleto",;	//ESPANHOL
							"Determina o nível de unificação do faturamento. 0 – Nenhum, 1 – Até Envio de NFe, 2 – Validação de Inconsistências, 3 – Impressão de DANFe, 4 – Impressão de Boleto")		//INGLES
							
NewMv("MV_MOEDAPV","1","N", "Determina qual a moeda do Pedido de Venda. 1=Real 2=Dolar 3=Peso 4=Euro 5=Iene",; //PORTUGUES
							"Determina qual a moeda do Pedido de Venda. 1=Real 2=Dolar 3=Peso 4=Euro 5=Iene",; //ESPANHOL
							"Determina qual a moeda do Pedido de Venda. 1=Real 2=Dolar 3=Peso 4=Euro 5=Iene") //INGLES
							
NewMv("MV_LOGPDC","","C",	"Caminho onde se encontra o Logotipo para a impressão do Pedido de Compra ",;	// PORTUGUES
							"Caminho onde se encontra o Logotipo para a impressão do Pedido de Compra ",;	// ESPANHOL
							"Caminho onde se encontra o Logotipo para a impressão do Pedido de Compra " )	// INGLES

NewMv("MV_TABLOG",".F.","L",	"Determina se deve ou não gravar log de tabelas.",;				//PORTUGUES
							"Determina se deve ou não gravar log de tabelas.",;		//ESPANHOL
							"Determina se deve ou não gravar log de tabelas.")		//INGLES
							
NewMv("MV_TPDANFE","1","N",   "Tipo DANFE 1=Padrão 2=Novo Retrato 3=Novo Paisagem",; //PORTUGUES
							  "Tipo DANFE 1=Padrão 2=Novo Retrato 3=Novo Paisagem",; //ESPANHOL
							  "Tipo DANFE 1=Padrão 2=Novo Retrato 3=Novo Paisagem") //INGLES


NewMv("MV_GETUPRC","1","C",	"Atualiza os campos de Preço Unitário e TES com base na última compra com o mesmo fornecedor. Informe 1 para Sim e 2 para Não",;	// PORTUGUES
							"Atualiza os campos de Preço Unitário e TES com base na última compra com o mesmo fornecedor. Informe 1 para Sim e 2 para Não",;	//ESPANHOL
							"Atualiza os campos de Preço Unitário e TES com base na última compra com o mesmo fornecedor. Informe 1 para Sim e 2 para Não")		//INGLES

NewMv("MV_DIMLBL","","C",	"Define o nome das dimensões. Ex: COMPRIMENTO=Comprimento;ALTURA=Altura;PROFUNDIDADE=Profundidade",;	// PORTUGUES
							"Define o nome das dimensões. Ex: COMPRIMENTO=Comprimento;ALTURA=Altura;PROFUNDIDADE=Profundidade",;	//ESPANHOL
							"Define o nome das dimensões. Ex: COMPRIMENTO=Comprimento;ALTURA=Altura;PROFUNDIDADE=Profundidade")	//INGLES
							
NewMv("MV_DIMMULT","","C",	"Define o múltiplo mínimo de cada medida (0 para sem tratamento). Ex: COMPRIMENTO=1;ALTURA=1;PROFUNDIDADE=0",;	// PORTUGUES
							"Define o múltiplo mínimo de cada medida (0 para sem tratamento). Ex: COMPRIMENTO=1;ALTURA=1;PROFUNDIDADE=0",;	//ESPANHOL
							"Define o múltiplo mínimo de cada medida (0 para sem tratamento). Ex: COMPRIMENTO=1;ALTURA=1;PROFUNDIDADE=0")	//INGLES
							
NewMv("MV_OSORC","1","C",	"Define se OS sempre exigem sub-itens para geração do orçamento 1-Sim, 2-Não",;	// PORTUGUES
							"Define se OS sempre exigem sub-itens para geração do orçamento 1-Sim, 2-Não",;	//ESPANHOL
							"Define se OS sempre exigem sub-itens para geração do orçamento 1-Sim, 2-Não")	//INGLES
							
NewMv("MV_FRETDEV","2","C",	"Define se o frete será condiderado na devolução de nota de saída 1-Não, 2-Sim",;	// PORTUGUES
							"Define se o frete será condiderado na devolução de nota de saída 1-Não, 2-Sim",;	//ESPANHOL
							"Define se o frete será condiderado na devolução de nota de saída 1-Não, 2-Sim")	//INGLES
							
NewMv("MV_DTCOM","20301231","D", "Define a data para mudança do calculo de comissão sem imposto.",;	// PORTUGUES
								 "Define a data para mudança do calculo de comissão sem imposto.",;	//ESPANHOL
								 "Define a data para mudança do calculo de comissão sem imposto.")	//INGLES
NewMv("MV_UMOVMAN",".F.","L",	"Define se a exportação para mobilidade é síncrona (.t.) ou assíncrona (.f.)",;	// PORTUGUES
								"Define se a exportação para mobilidade é síncrona (.t.) ou assíncrona (.f.)",;	//ESPANHOL
								"Define se a exportação para mobilidade é síncrona (.t.) ou assíncrona (.f.)")	//INGLES

NewMv("MV_UMOVMAI",".F.","L",	"Define se a importação para mobilidade é síncrona (.t.) ou assíncrona (.f.)",;	// PORTUGUES
								"Define se a importação para mobilidade é síncrona (.t.) ou assíncrona (.f.)",;	//ESPANHOL
								"Define se a importação para mobilidade é síncrona (.t.) ou assíncrona (.f.)")	//INGLES

NewMv("MV_URLSAAS","http://serie1.totvs.com.br:88","C",	"URL dos serviços de SaaS",;	// PORTUGUES
								"URL dos serviços de SaaS",;	//ESPANHOL
								"URL dos serviços de SaaS")	//INGLES

NewMv("MV_LOCETQ","","C",	"Define local onde as etiquetas impressas serão salvas.",;	// PORTUGUES
							"Define local onde as etiquetas impressas serão salvas.",;	//ESPANHOL
							"Define local onde as etiquetas impressas serão salvas.")	//INGLES

NewMv("MV_PRCENT", "","C",	"Define tabela de preço padrão para entrada.",;	// PORTUGUES
							"Define tabela de preço padrão para entrada.",;	//ESPANHOL
							"Define tabela de preço padrão para entrada.")	//INGLES

NewMv("MV_ARQBALA","","C",	"Define local e arquivo para integração da balança.",;	// PORTUGUES
							"Define local e arquivo para integração da balança.",;	//ESPANHOL
							"Define local e arquivo para integração da balança.")	//INGLES
							
NewMv("MV_ALTTOT","2","C",	"Indica se é permitida a alteração do valor total no Pedido de Compra e Documento de Entrada. 1-Sim, 2-Não",;	// PORTUGUES
							"Indica se é permitida a alteração do valor total no Pedido de Compra e Documento de Entrada. 1-Sim, 2-Não",;	//ESPANHOL
							"Indica se é permitida a alteração do valor total no Pedido de Compra e Documento de Entrada. 1-Sim, 2-Não")	//INGLES						

NewMv("MV_ALTVENC","1","C",	"Indica se é permitida a alteração do vencimento no contas a receber. 1-Sim, 2-Não",;	// PORTUGUES
							"Indica se é permitida a alteração do vencimento no contas a receber. 1-Sim, 2-Não",;	//ESPANHOL
							"Indica se é permitida a alteração do vencimento no contas a receber. 1-Sim, 2-Não")	//INGLES						

NewMv("MV_CFOPBEF","901","C",	"Indica quais CFOP são de beneficiamento. Informar apenas os 3 últimos dígitos de cada uma",;	// PORTUGUES
							"Indica quais CFOP são de beneficiamento. Informar apenas os 3 últimos dígitos de cada uma",;	//ESPANHOL
							"Indica quais CFOP são de beneficiamento. Informar apenas os 3 últimos dígitos de cada uma")	//INGLES
							
NewMv("MV_VENDCOM","1","C",	"Indica se o vendedor sempre irá ter comissão  1-Sim, 2-Não",;	// PORTUGUES
							"Indica se o vendedor sempre irá ter comissão  1-Sim, 2-Não",;	//ESPANHOL
							"Indica se o vendedor sempre irá ter comissão  1-Sim, 2-Não")	//INGLES

NewMv("MV_MENPADE","SO ACEITAREMOS A MERCADORIA SE NA SUA NOTA FISCAL CONSTAR O NUMERO DO NOSSO PEDIDO DE COMPRAS.", "C",	"Mensagem padrão ao incluir pedido de compra",;	// PORTUGUES
							"Mensagem padrão ao incluir pedido de compra",;	//ESPANHOL
							"Mensagem padrão ao incluir pedido de compra")	//INGLES

NewMv("MV_UKCBAR","S", "C", "Define se o código de barras deverá ser único no produto",;	// PORTUGUES
							"Define se o código de barras deverá ser único no produto",;	//ESPANHOL
							"Define se o código de barras deverá ser único no produto")	//INGLES

NewMv("MV_ALTDATA","0", "C", "Número de dias anteriores a data base permitidos para alteração da data de emissão de pedidos. (Número negativo para deixar ilimitado).",;	// PORTUGUES
							"Número de dias anteriores a data base permitidos para alteração da data de emissão de pedidos. (Número negativo para deixar ilimitado).",;	//ESPANHOL
							"Número de dias anteriores a data base permitidos para alteração da data de emissão de pedidos. (Número negativo para deixar ilimitado).")	//INGLES

NewMv("MV_IPDVSER","PDV", "C", "Serie para geração de Notas Fiscais na integração do PDV",;	// PORTUGUES
							"Número de dias anteriores a data base permitidos para alteração da data de emissão de pedidos. (Número negativo para deixar ilimitado).",;	//ESPANHOL
							"Número de dias anteriores a data base permitidos para alteração da data de emissão de pedidos. (Número negativo para deixar ilimitado).")	//INGLES
NewMv("MV_HRVERAO","1", "C", "Indica se haverá ajuste automático de horário de verão. 1-Sim, 2-Não",;	// PORTUGUES
							"Indica se haverá ajuste automático de horário de verão. 1-Sim, 2-Não",;	//ESPANHOL
							"Indica se haverá ajuste automático de horário de verão. 1-Sim, 2-Não")	//INGLES

NewMv("MV_JSONPED","", "C", "Define layout para impressão de pedido em HTML",;	// PORTUGUES
							"Define layout para impressão de pedido em HTML",;	//ESPANHOL
							"Define layout para impressão de pedido em HTML")	//INGLES

NewMv("MV_QRNFSE","", "C",  "Define quebra para descrição do serviço.",;	// PORTUGUES
							    "Define quebra para descrição do serviço.",;	//ESPANHOL
							    "Define quebra para descrição do serviço.")	//INGLES

NewMv("MV_IMPCI",".F.", "L",  "Imprimir conteudo de importação no DANFE junto ao FCI.",;	// PORTUGUES
							    "Imprimir conteudo de importação no DANFE junto ao FCI.",;	//ESPANHOL
							    "Imprimir conteudo de importação no DANFE junto ao FCI.")	//INGLES
							    
NewMv("MV_PRUNTNF","S", "C",	"Realiza cálculo reverso do pr. unit. NFE",;	// PORTUGUES
							    	"Realiza cálculo reverso do pr. unit. NFE",;	//ESPANHOL
							    	"Realiza cálculo reverso do pr. unit. NFE")	//INGLES							    

NewMv("MV_ORDEMFT","", "C",		"Ordena produtos conforme PV no Faturamento",;	// PORTUGUES
							    	"Ordena produtos conforme PV no Faturamento",;	//ESPANHOL
							    	"Ordena produtos conforme PV no Faturamento")		//INGLES

IF !GetMv("MV_LOCAL",.T.)
	NewMv("MV_LOCAL  ", mvlocal(),"C",	"Determina armazém padrão.",;	// PORTUGUES
										"Determina armazém padrão.",; // ESPANHOL
										"Determina armazém padrão." )	// INGLES
EndIf
							    					
NewMv("MV_CSVENC","30;10", "C",  "Dias de fechamento e pagamento de títulos do CIASHOP respectivamente",;	// PORTUGUES
							    "Dias de fechamento e pagamento de títulos do CIASHOP respectivamente",;	//ESPANHOL
							    "Dias de fechamento e pagamento de títulos do CIASHOP respectivamente")	//INGLES							

NewMv("MV_INCEFIS","2","C",	"Indicador de incentivo Fiscal. 1= Sim; 2=Não",;	// PORTUGUES
								"Indicador de incentivo Fiscal. 1= Sim; 2=Não",;	// ESPANHOL
								"Indicador de incentivo Fiscal. 1= Sim; 2=Não" )	// INGLES

NewMv("MV_UTC","","C",     "Indicador de Fuso Horario. 2=UTC2 3=UTC3 4=UTC4 5=UTC5 ",;	// PORTUGUES
								"Indicador de Fuso Horario. 2=UTC2 3=UTC3 4=UTC4 5=UTC5 ",;	// PORTUGUES
								"Indicador de Fuso Horario. 2=UTC2 3=UTC3 4=UTC4 5=UTC5 " )	// PORTUGUES

NewMv("MV_REDEDIR","", "C",	"Diretório dos arquivos de extrato eletrônico Rede",;	// PORTUGUES
							    	"Diretório dos arquivos de extrato eletrônico Rede",;	//ESPANHOL
							    	"Diretório dos arquivos de extrato eletrônico Rede")	//INGLES

NewMv("MV_REDEAI",".T.", "L",	"Identifica se a importação será automática",;	// PORTUGUES
							    	"Identifica se a importação será automática",;	//ESPANHOL
							    	"Identifica se a importação será automática")	//INGLES

NewMv("MV_REDECAT","", "C",	"Categoria financeira para Extrato Eletronico Rede",;	// PORTUGUES
							    "Categoria financeira para Extrato Eletronico Rede",;	//ESPANHOL
							    "Categoria financeira para Extrato Eletronico Rede")	//INGLES

NewMv("MV_PDVCATO","","C","Categoria Origem da Transferência Bancária da Integração PDV.",;	// PORTUGUES
										"Categoría Origen de la transferencia bancária de la integración POS",; // ESPANHOL
										"Category Source from POS Integration Transfer Bank" )	// INGLES

NewMv("MV_PDVCATD","","C","Categoria Destino da Transferência Bancária da Integração PDV.",;	// PORTUGUES
										"Categoría Origen de la transferencia bancária de la integración POS",; // ESPANHOL
										"Category Destination from POS Integration Transfer Bank" )	// INGLES
										
NewMv("MV_JSONRPS","", "C", "Define layout para impressão de RPS em HTML",;	// PORTUGUES
								"Define layout para impressão de RPS em HTML",;	//ESPANHOL
								"Define layout para impressão de RPS em HTML")	//INGLES										

NewMv("MV_CONSUMO", "2", "C", "Regra para definir item de consumo: 1 - campo Mat. Consumo, 2 - Pelo CFOP (6107, 6108 ou 6929)",;	// PORTUGUES
								"Regra para definir item de consumo: 1 - campo Mat. Consumo, 2 - Pelo CFOP (6107, 6108 ou 6929)",;	//ESPANHOL
								"Regra para definir item de consumo: 1 - campo Mat. Consumo, 2 - Pelo CFOP (6107, 6108 ou 6929)")	//INGLES

NewMv("MV_DATALOT","2","C",	"Informe se lotes zerados devem ou não aparecer como opção no PV. Apenas para TES que não calcula estoque. 1=SIM; 2=NÃO",;	// PORTUGUES
							"Informe se lotes zerados devem ou não aparecer como opção no PV. Apenas para TES que não calcula estoque. 1=SIM; 2=NÃO",;		//ESPANHOL
							"Informe se lotes zerados devem ou não aparecer como opção no PV. Apenas para TES que não calcula estoque. 1=SIM; 2=NÃO")		//INGLES

NewMv("MV_DEVOLZF",.F.,"L","Indica se calcula o desconto Suframa em documentos de Devolução. (.T.-Calcula,.F.-Não Calcula)",;	// PORTUGUES
							"Indica se calcula o desconto Suframa em documentos de Devolução. (.T.-Calcula,.F.-Não Calcula)",;
							"Indica se calcula o desconto Suframa em documentos de Devolução. (.T.-Calcula,.F.-Não Calcula)")	

NewMv("MV_TABITEM",.F.,"L","Indica se a opção de Tabela de Preço por itens está ativa. (.T.-Ativa,.F.-Não ativa)",;	// PORTUGUES
							"Indica se a opção de Tabela de Preço por itens está ativa. (.T.-Ativa,.F.-Não ativa)",;
							"Indica se a opção de Tabela de Preço por itens está ativa. (.T.-Ativa,.F.-Não ativa)")	
							
NewMv("MV_LAYNFSE","","C","Informe o layout da NFSe. 001: DSFNET, 002: ABRASF - WebIss, 003: Egoverne, 004: ISSWEB, 101: ABRASF - Publica, 102: XML",;	// PORTUGUES
							"Informe o layout da NFSe. 001: DSFNET, 002: ABRASF - WebIss, 003: Egoverne, 004: ISSWEB, 101: ABRASF - Publica, 102: XML",; //ESPANHOL
							"Informe o layout da NFSe. 001: DSFNET, 002: ABRASF - WebIss, 003: Egoverne, 004: ISSWEB, 101: ABRASF - Publica, 102: XML")  //INGLES

NewMv("MV_VL13137",10,"N","Define o valor mínimo para retenção do Pis/Cofins/Csll de acordo com a Lei 13.137",;	// PORTUGUES
							"Define o valor mínimo para retenção do Pis/Cofins/Csll de acordo com a Lei 13.137",; //ESPANHOL
							"Define o valor mínimo para retenção do Pis/Cofins/Csll de acordo com a Lei 13.137")  //INGLES
							
NewMv("MV_ALIQRED",.F.,"L","Indica se os campos de alíquota de desconto CSLL e IR estão ativos no cadastro de produto. (.T.-Ativo,.F.-Não ativo)",;	// PORTUGUES
							"Indica se os campos de alíquota de desconto CSLL e IR estão ativos no cadastro de produto. (.T.-Ativo,.F.-Não ativo)",;
							"Indica se os campos de alíquota de desconto CSLL e IR estão ativos no cadastro de produto. (.T.-Ativo,.F.-Não ativo)")

NewMv("MV_RATDESP","FR=1;DESP=1","C","Indica se nas NFs de Saída o rateio do frete/despesas será efetuado por: 1 - Valor; 2 - Peso.",;	// PORTUGUES
							"Indica se nas NFs de Saída o rateio do frete/despesas será efetuado por: 1 - Valor; 2 - Peso.",;
							"Indica se nas NFs de Saída o rateio do frete/despesas será efetuado por: 1 - Valor; 2 - Peso.")

NewMv("MV_WFCSTM",.F.,"L","Define se WorkFlow de cotação utiliza layout customizado",;	// PORTUGUES
							"Define se WorkFlow de cotação utiliza layout customizado",; //ESPANHOL
							"Define se WorkFlow de cotação utiliza layout customizado")  //INGLES

NewMv("MV_DANDESC",.F.,"L","Indica se os valores de desconto do produto devem ou não ser impressos no DANFE. (.T.-Ativo,.F.-Não ativo)",;	// PORTUGUES
							"Indica se os valores de desconto do produto devem ou não ser impressos no DANFE. (.T.-Ativo,.F.-Não ativo)",;
							"Indica se os valores de desconto do produto devem ou não ser impressos no DANFE. (.T.-Ativo,.F.-Não ativo)")

NewMv("MV_TRNSMLT",.F.,"L","Utilizar transferencia múltipla de estoque",;	// PORTUGUES
							"Utilizar transferencia múltipla de estoque",; //ESPANHOL
							"Utilizar transferencia múltipla de estoque")  //INGLES

NewMv("MV_TRNDOC","000001","C","Número sequencial do documento para transferência múltipla de estoque",;	// PORTUGUES
							"Número sequencial do documento para transferência múltipla de estoque",; //ESPANHOL
							"Número sequencial do documento para transferência múltipla de estoque")  //INGLES
							
NewMv("MV_MENRET","Valor recebido s/ titulo","C","Mensagem padrão que será gravada no campo Histório, nas movimentações Bancárias, ao realizar Retorno CNAB",;	// PORTUGUES
							"Mensagem padrão que será gravada no campo Histório, nas movimentações Bancárias, ao realizar Retorno CNAB",; //ESPANHOL
							"Mensagem padrão que será gravada no campo Histório, nas movimentações Bancárias, ao realizar Retorno CNAB")  //INGLES

NewMv("MV_CALCDOU","S","C","Define se o calculo do PIS/COFINS no custo do produto será de acordo com o DOU",;	// PORTUGUES
							"Define se o calculo do PIS/COFINS no custo do produto será de acordo com o DOU",; //ESPANHOL
							"Define se o calculo do PIS/COFINS no custo do produto será de acordo com o DOU")  //INGLES

NewMv("MV_ARRITNF",.F.,"L","Define a correção dos arredondamentos do item da NF",;	// PORTUGUES
							"Define a correção dos arredondamentos do item da NF",; //ESPANHOL
							"Define a correção dos arredondamentos do item da NF")  //INGLES

NewMv("MV_VIDEOS",.T.,"L","Define se os vídeos de treinamento devem ser ou não exibidos (.T. para SIM, .F. para NÃO)",;	// PORTUGUES
							"Define se os vídeos de treinamento devem ser ou não exibidos (.T. para SIM, .F. para NÃO)",; //ESPANHOL
							"Define se os vídeos de treinamento devem ser ou não exibidos (.T. para SIM, .F. para NÃO)")  //INGLES

NewMv("MV_BOLPDF",.F.,"L","Define se os boletos serão gerados em PDF (.T. para SIM, .F. para NÃO)",;	// PORTUGUES
							"Define se os boletos serão gerados em PDF  (.T. para SIM, .F. para NÃO)",; //ESPANHOL
							"Define se os boletos serão gerados em PDF  (.T. para SIM, .F. para NÃO)")  //INGLES
							
NewMv("MV_BOLLOC","","C","Define o local onde os boletos em PDF serão salvos.",;	// PORTUGUES
							"Define o local onde os boletos em PDF serão salvos.",; //ESPANHOL
							"Define o local onde os boletos em PDF serão salvos.")//INGLES

NewMv("MV_FTPNFSE",.F.,"L","Define se irá utilizar o FTP para notas fiscais de serviço no TSS.",;	// PORTUGUES
							"Define se irá utilizar o FTP para notas fiscais de serviço no TSS.",; //ESPANHOL
							"Define se irá utilizar o FTP para notas fiscais de serviço no TSS.")//INGLES
							
NewMv("MV_DESCSRV",.T.,"L","Define se, para NFSE, o desconto deve ser calculado em TAGs de Totais. (Base Calculo ISS, Valor total da nota, etc...)",;	// PORTUGUES
							"Define se, para NFSE, o desconto deve ser calculado em TAGs de Totais. (Base Calculo ISS, Valor total da nota, etc...)",; //ESPANHOL
							"Define se, para NFSE, o desconto deve ser calculado em TAGs de Totais. (Base Calculo ISS, Valor total da nota, etc...)")//INGLES

NewMv("MV_VALOP",.F.,"L","Define se o valor das movimentações geradas pela OP será o custo médio do produto.",;	// PORTUGUES
							"Define se o valor das movimentações geradas pela OP será o custo médio do produto.",; //ESPANHOL
							"Define se o valor das movimentações geradas pela OP será o custo médio do produto.")//INGLES

NewMv("MV_BXVEN",.T.,"L","Se .T. baixa as vendas envidas pelo PDV ao acessar as rotinas de PV e Documento de Saída. Se .F. baixa manual.",;	// PORTUGUES
							"Se .T. baixa as vendas envidas pelo PDV ao acessar as rotinas de PV e Documento de Saída. Se .F. baixa manual.",; //ESPANHOL
							"Se .T. baixa as vendas envidas pelo PDV ao acessar as rotinas de PV e Documento de Saída. Se .F. baixa manual.")//INGLES

NewMv("MV_LOCALTX","","C","Determina o valor para armazem na importação do arquivo txt",;	// PORTUGUES
							"Determina o valor para armazem na importação do arquivo txt",;	// ESPANHOL
							"Determina o valor para armazem na importação do arquivo txt") 	// INGLES

NewMv("MV_TESTXT","","C","Determina o valor para TES de Entrada na importação do arquivo txt",;	// PORTUGUES
							"Determina o valor para TES de Entrada na importação do arquivo txt",;	// ESPANHOL
							"Determina o valor para TES de Entrada na importação do arquivo txt") 	// INGLES
							  
NewMv("MV_CRGTRIB",.F.,"L","Define se deverá ser apresentada a mensagem da Carga Tributária - Lei da Transparência para NFSe.",; // PORTUGUES
							   "Define se deverá ser apresentada a mensagem da Carga Tributária - Lei da Transparêcia para NFSe.",; // ESPANHOL
							   "Define se deverá ser apresentada a mensagem da Carga Tributária - Lei da Transparêcia para NFSe.") // INGLES
							   
NewMv("MV_NFSEMOD",.F.,"L","Informar se será utilizado o novo modelo único de XML a ser enviado ao TSS para NFS-e. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Informar se será utilizado o novo modelo único de XML a ser enviado ao TSS para NFS-e. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Informar se será utilizado o novo modelo único de XML a ser enviado ao TSS para NFS-e. .T. = Sim; .F. = Não") // INGLES
							   
NewMv("MV_DESCIST",.F.,"L","Informar se o desconto SUFRAMA deve ser aplicado antes do MVA no cálculo da base do ICMS-ST. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Informar se o desconto SUFRAMA deve ser aplicado antes do MVA no cálculo da base do ICMS-ST. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Informar se o desconto SUFRAMA deve ser aplicado antes do MVA no cálculo da base do ICMS-ST. .T. = Sim; .F. = Não") // INGLES
							   
NewMv("MV_CONSORC",.F.,"L","Define se deve considerar o valor do orçamento no saldo antes de liberá-lo. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Define se deve considerar o valor do orçamento no saldo antes de liberá-lo. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Define se deve considerar o valor do orçamento no saldo antes de liberá-lo. .T. = Sim; .F. = Não") // INGLES								   							   
							   
NewMv("MV_URLMSHP","http://mashups-proxy.cloudtotvs.com.br:8055/TOTVSSoa.Host/SOAManager.svc","C",	"URL dos serviços de MASHUP",;	// PORTUGUES
								"URL dos serviços de MASHUP",;	//ESPANHOL
								"URL dos serviços de MASHUP")	//INGLES

NewMv("MV_RATOBR","PedCom=2;DocEnt=2;MovInt=2;PedVen=2;DocSai=2;ConRec=2;ConPag=2;MovBan=2;TrnPrg=2","C","Define em quais rotinas o rateio é obrigatorio. 1 = Sim, 2 = Não",; // PORTUGUES
							   "Define em quais rotinas o rateio é obrigatorio. 1 = Sim, 2 = Não",; // ESPANHOL
							   "Define em quais rotinas o rateio é obrigatorio. 1 = Sim, 2 = Não") // INGLES								   							   

NewMv("MV_VENCREA",.F.,"L","Utilizar na transmissão o campo VENCIMENTO REAL ao invez do campo VENCIMENTO. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Utilizar na transmissão o campo VENCIMENTO REAL ao invez do campo VENCIMENTO. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Utilizar na transmissão o campo VENCIMENTO REAL ao invez do campo VENCIMENTO. .T. = Sim; .F. = Não") // INGLES

IF !GetMv("MV_FORMAPG",.T.)
	NewMv("MV_FORMAPG", SmFormaPG(),"N", "Se forma de pagamento é obrigatória em documentos, pedidos e títulos (1 - Sim, 2 - Não)",; // PORTUGUES
							"Se forma de pagamento é obrigatória em documentos, pedidos e títulos (1 - Sim, 2 - Não)",; // ESPANHOL
							"Se forma de pagamento é obrigatória em documentos, pedidos e títulos (1 - Sim, 2 - Não)") // INGLES
EndIf

NewMv("MV_QTDLOTE",.F.,"L","Indica se no Ajuste de Empenho o campo D4_LOTE deve ou não exibir lotes sem saldo. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se no Ajuste de Empenho o campo D4_LOTE deve ou não exibir lotes sem saldo. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se no Ajuste de Empenho o campo D4_LOTE deve ou não exibir lotes sem saldo. .T. = Sim; .F. = Não") // INGLES

NewMv("MV_CUSTADD",.F.,"L","Indica se o campo de custo adicional na fabricação deve ser utilizado na OP. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se o campo de custo adicional na fabricação deve ser utilizado na OP. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se o campo de custo adicional na fabricação deve ser utilizado na OP. .T. = Sim; .F. = Não") // INGLES

NewMv("MV_COMBAIX",.F.,"L","Indica se a comissão será calculada com base no valor da baixa do título. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se a comissão será calculada com base no valor da baixa do título. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se a comissão será calculada com base no valor da baixa do título. .T. = Sim; .F. = Não") // INGLES

NewMv("MV_ALTCSPV",.F.,"L","Indica se é permitido editar os Pedidos de Venda importados do e-commerce. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se é permitido editar os Pedidos de Venda importados do e-commerce. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se é permitido editar os Pedidos de Venda importados do e-commerce. .T. = Sim; .F. = Não") // INGLES

NewMv("MV_ISSMV","3543402-3518800-3106705-3548807-3549904","C",;
					"Define quais municípios devem utilizar o parâmetro MV_ALIQISS na tag de Alíquota do ISS, para NFSE, quando a nota não possuir um valor de Base de ISS",; // PORTUGUES
					"Define quais municípios devem utilizar o parâmetro MV_ALIQISS na tag de Alíquota do ISS, para NFSE, quando a nota não possuir um valor de Base de ISS",; // ESPANHOL
					"Define quais municípios devem utilizar o parâmetro MV_ALIQISS na tag de Alíquota do ISS, para NFSE, quando a nota não possuir um valor de Base de ISS") // INGLES
					
NewMv("MV_DESCDAN",.F.,"L","Indica se as informações do LOTE do produto devem ser impressas na mesma linha que a descrição do produto. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se as informações do LOTE do produto devem ser impressas na mesma linha que a descrição do produto. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se as informações do LOTE do produto devem ser impressas na mesma linha que a descrição do produto. .T. = Sim; .F. = Não") // INGLES								   							   

NewMv("MV_1M040PR","AT","C",;
					"Define o Prefixo dos Títulos gerados pela Rotina de Transações Programadas (Fixo em 2 caracteres)",; // PORTUGUES
					"Establece el prefijo de Duplicatas generadas por la rutina de Transacción Prevista (Fijado en 2 caracteres)",; // ESPANHOL
					"Sets the prefix for Financial Bonds generated by Scheduled Transactions routine (Set at 2 characters)") // INGLES

NewMv("MV_LOCCNAB","","C",	"Define o nome da subpasta do armazenamento dos arquivos .CNAB",;	// PORTUGUES
								"Define o nome da subpasta do armazenamento dos arquivos .CNAB",; // ESPANHOL
								"Define o nome da subpasta do armazenamento dos arquivos .CNAB" )	// INGLES
								
NewMv("MV_FORMXML",.F.,"L","Indica se, ao importar XML, a NFe será transmitida ou não. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se, ao importar XML, a NFe será transmitida ou não. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se, ao importar XML, a NFe será transmitida ou não. .T. = Sim; .F. = Não") // INGLES

NewMv("MV_EXEAUT",5,"N","Define, em minutos, o tempo que a rotina de Integração Automática deve aguardar para realizar uma nova integração com o PDV",;	// PORTUGUES
							"Define, em minutos, o tempo que a rotina de Integração Automática deve aguardar para realizar uma nova integração com o PDV",; //ESPANHOL
							"Define, em minutos, o tempo que a rotina de Integração Automática deve aguardar para realizar uma nova integração com o PDV")  //INGLES

NewMv("MV_IESTICM",.F.,"L","Indica se a TAG <IEST> deve ser apresentada no XML sem considerar se a NF cálcula ICMS. .T. = Sim; .F. = Não",; // PORTUGUES
							   "Indica se a TAG <IEST> deve ser apresentada no XML sem considerar se a NF cálcula ICMS. .T. = Sim; .F. = Não",; // ESPANHOL
							   "Indica se a TAG <IEST> deve ser apresentada no XML sem considerar se a NF cálcula ICMS. .T. = Sim; .F. = Não") // INGLES

NewMv("MV_CFOPREF","1117|","C",	"Define quais CFOP geram a tag <refNFe> na rotina de NFe. Exemplo: 1117|1118|1119",;	// PORTUGUES
								"Define quais CFOP geram a tag <refNFe> na rotina de NFe. Exemplo: 1117|1118|1119",; // ESPANHOL
								"Define quais CFOP geram a tag <refNFe> na rotina de NFe. Exemplo: 1117|1118|1119" )	// INGLES

NewMv("MV_SINTVIT","","C",	"Define o caminho onde estão salvos os arquivos do Sintegra gerados no sistema Vitrine. Exemplo: C:\SINTEGRA",;	// PORTUGUES
								"Define o caminho onde estão salvos os arquivos do Sintegra gerados no sistema Vitrine. Exemplo: C:\SINTEGRA",; // ESPANHOL
								"Define o caminho onde estão salvos os arquivos do Sintegra gerados no sistema Vitrine. Exemplo: C:\SINTEGRA" )	// INGLES

NewMv("MV_PDVTENT",5,"N","Define o número de tentativas de exportação de dados para o PDV",;	// PORTUGUES
							"Define o número de tentativas de exportação de dados para o PDV",; //ESPANHOL
							"Define o número de tentativas de exportação de dados para o PDV")  //INGLES

NewMv("MV_TRPROG", IIF(oLic:nProdId == 18, 549, 0), "N", "Antecedência padrão para lançamento de transações programadas",;	// PORTUGUES
								"Antecedência padrão para lançamento de transações programadas",; // ESPANHOL
								"Antecedência padrão para lançamento de transações programadas" )	// INGLES
								
NewMv("MV_PCODISS", 0, "N", "Indica se o código do ISS será potuado automaticamente ou não. (0 = Padrão, 1 = Sempre pontuar, 2 = Nunca pontuar)",;	// PORTUGUES
								"Indica se o código do ISS será potuado automaticamente ou não. (0 = Padrão, 1 = Sempre pontuar, 2 = Nunca pontuar)",; // ESPANHOL
								"Indica se o código do ISS será potuado automaticamente ou não. (0 = Padrão, 1 = Sempre pontuar, 2 = Nunca pontuar)" )	// INGLES

NewMv("MV_DESCPRD", .F., "L", "Determina se utiliza limite de desconto pelo cadastro do produto",;	// PORTUGUES
								"Determina se utiliza limite de desconto pelo cadastro do produto",; // ESPANHOL
								"Determina se utiliza limite de desconto pelo cadastro do produto" )	// INGLES

//Final dos MVs

Return( .T. )

Static Function mvlocal()
Local cRet       := ""
Local aAreas
Local nCount

If !SmExistVer( "20150521" )
	Processa({|| SmAuxChkVer({"SB1","SAG"},"20150521")},"Processando atualizações")
EndIf

aAreas := GetAreas({"SB1"})

DbSelectArea("SB1")
dbSetOrder(1)
If !DbSeek(xFilial("SB1"))
	dbSelectArea("SAG")
	nCount := XSELECT #COUNT(.T.) FROM (TAB SAG WHERE AG_FILIAL == ?xFilial("SAG")?)
	If nCount <= 1 //Só tem armazém CQ ou nenhum
		RecLock("SAG", .T.)
		AG_FILIAL := xFilial("SAG")
		AG_LOCAL := cRet := "01"
		AG_DESCRI := "PADRAO"
		AG_ATIVO := "1"
		MSUnlock()
	EndIf
EndIf

If Empty(cRet)
	cRet := XSELECT #(AG_LOCAL) FROM (TAB SAG ;
					WHERE AG_FILIAL == ?xFilial("SAG")? ;
						.And. AG_LOCAL != "CQ" ;
						.And. AG_ATIVO == "1" ;
					ORDER 1) ;
				TOP 1
Endif
Default cRet := ""


RestAreas( aAreas )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ CreateSX1  º Autor ³ Wanderley       º Data ³  07/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Verifica as perguntas, inclu¡ndo-as caso n„o existam	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   ³ CreateSX1( ExpA1 )										  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros³ ExpA1 - Array com os parametros abaixo : 				  º±±
±±º        01 ³ 	Nome da Pergunta			// X1_GRUPO	  			  º±±
±±º        02 ³ 	Sequencia da Pergunta  		// X1_ORDEM				  º±±
±±º        03 ³ 	Titulo Perg. Padrao			// X1_PERGUNT			  º±±
±±º        04 ³ 	Titulo Perg. Espanhol 	 	// X1_PERSPA			  º±±
±±º        05 ³ 	Titulo Perg. Ingles		 	// X1_PERENG			  º±±
±±º        06 ³ 	Variavel					// X1_VARIAVL			  º±±
±±º        07 ³ 	Tipo						// X1_TIPO  	 		  º±±
±±º        08 ³ 	Tamanho						// X1_TAMANHO			  º±±
±±º        09 ³ 	Decimais					// X1_DECIMAL			  º±±
±±º        10 ³ 	Opcao Pre Selecionada       // X1_PRESEL 			  º±±
±±º        11 ³ 	Tipo da Pergunta			// X1_GSC    			  º±±
±±º        12 ³ 	Validacao					// X1_VALID  			  º±±
±±º        13 ³ 	Nome Var  1	      	  	 	// X1_VAR01 			  º±±
±±º        14 ³ 	Definicao 1	Padrao		 	// X1_DEF01  			  º±±
±±º        15 ³ 	Definicao 1 Espanhol		// X1_DEFSPA1			  º±±
±±º        16 ³ 	Definicao 1 Ingles 		 	// X1_DEFENG1			  º±±
±±º        17 ³ 	Conteudo  1					// X1_CNT01				  º±±
±±º        18 ³ 	Nome Var  2       	  	 	// X1_VAR02 			  º±±
±±º        19 ³ 	Definicao 2	Padrao		 	// X1_DEF02  			  º±±
±±º        20 ³ 	Definicao 2 Espanhol		// X1_DEFSPA2			  º±±
±±º        21 ³ 	Definicao 2 Ingles 	 		// X1_DEFENG2			  º±±
±±º        22 ³ 	Conteudo  2					// X1_CNT02				  º±±
±±º        23 ³ 	Nome Var  3       		 	// X1_VAR03  			  º±±
±±º        24 ³ 	Definicao 3	Padrao		 	// X1_DEF03  			  º±±
±±º        25 ³ 	Definicao 3 Espanhol		// X1_DEFSPA3			  º±±
±±º        26 ³ 	Definicao 3 Ingles 		 	// X1_DEFENG3			  º±±
±±º        27 ³ 	Conteudo  3					// X1_CNT03				  º±±
±±º        28 ³ 	Nome Var  4       		 	// X1_VAR04 			  º±±
±±º        29 ³ 	Definicao 4	Padrao		 	// X1_DEF04  			  º±±
±±º        30 ³ 	Definicao 4 Espanhol		// X1_DEFSPA4			  º±±
±±º        31 ³ 	Definicao 4 Ingles 		 	// X1_DEFENG4			  º±±
±±º        32 ³ 	Conteudo  4					// X1_CNT05				  º±±
±±º        33 ³ 	Nome Var  5       		 	// X1_VAR05				  º±± 
±±º        34 ³ 	Definicao 5	Padrao		 	// X1_DEF05  			  º±±
±±º        35 ³ 	Definicao 5 Espanhol		// X1_DEFSPA5			  º±±
±±º        36 ³ 	Definicao 5 Ingles 		 	// X1_DEFENG5			  º±±
±±º        37 ³ 	Conteudo  5					// X1_CNT05				  º±±
±±º        38 ³ 	Consulta F3					// X1_F3				  º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   ³ NIL                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ SMALLERP                         						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CreateSX1(aRegs)
                         
LOCAL nSX1Order:= SX1->(IndexOrd())
LOCAL nFCount	:= SX1->( Fcount() )
LOCAL nARegs 
LOCAL nI

Default aRegs := {}
                
nARegs := Len( aRegs )

SX1->(dbSetOrder(1))

FOR nI := 1 TO nARegs
	IF !SX1->(dbSeek(aRegs[nI][1]+aRegs[nI][2]))
		RecLock('SX1',.T.)
		Aeval( aRegs[nI], {|e,n| SX1->( FieldPut( n, e ) ) },, nFCount )
		MsUnlock()
	ENDIF
NEXT nI		
                                        
SX1->(dbSetOrder(nSX1Order))

RETURN NIL

Return .T.

//--------------------------------------
Function CreateSX5()
                         
LOCAL nARegs 
LOCAL nI
LOCAL	aRegs	 	:=	{ ;
         	      				{ "00" ,"05       " 	, "   " , "TIPOS DE TITULOS BR"	,"S", "N" },;
              	      			{ "00" ,"06       " 	, "   " , "TIPOS DE TITULOS" ,"S", "N" },;
								{ "00" ,"09       " 	, "   " , "LOTES CONTABILIDADE" ,"S", "N" },;
								{ "00" ,"10       " 	, "   " , "TABELAS VARIÁVEIS" ,"S", "S" },;
								{ "00" ,"42       " 	, "   " , "ESPÉCIES NOTA FISCAL" ,"S", "N"},;								
 								{ "00" ,"51       " 	, "   " , "SITUACAO TRIBUTARA SIMPLES NACIONAL","S", "N" },;
 								{ "00" ,"89       " 	, "   " , "CAMPOS PARA RETORNO CNAB","S", "N" },;		
 								{ "00" ,"90       " 	, "   " , "TIPO DE INSTRUCAO" ,"S", "S"},;		
 								{ "00" ,"91       " 	, "   " , "TIPO DE BAIXA","S", "S" },;		
 								{ "00" ,"92       " 	, "   " , "TIPO DE JUROS","S", "S" },;		
 								{ "00" ,"93       " 	, "   " , "TIPO DE DESCONTO","S", "S" },;		 								
 								{ "00" ,"94       " 	, "   " , "CARTEIRA","S", "S" },;		
 								{ "00" ,"95       " 	, "   " , "LOCAL DE IMPRESSÃO DO BOLETO","S", "S" },;									
								{ "00" ,"96       " 	, "   " , "CODIGOS DE PROTESTO POR BANCO" ,"S", "S"},;								  
								{ "00" ,"97       " 	, "   " , "CODIGO DE SITUACAO TRIBUTARIA IPI" ,"S", "N"},;								  
								{ "00" ,"98       " 	, "   " , "LISTA DE SERVICOS LEI COMPLEMENTAR 116- 03" ,"S", "S"},;
								{ "00" ,"99       " 	, "   " , "CODIGO DE SITUACAO TRIBUTARIA PIS COFINS" ,"S", "N"},;
								{ "00" ,"DJ       " 	, "   " , "TIPOS DE OPERACAO" ,"S", "S"},;
              	      			{ "05" ,"1        " 	, "   " , "NF ENTRADA" ,"S", "N"},;
              	      			{ "05" ,"2        " 	, "   " , "NF SAIDA" ,"S", "N"},;
              	      			{ "05" ,"3        " 	, "   " , "DUPLICATA" ,"S", "N"},;
              	      			{ "05" ,"4        " 	, "   " , "CARNET" ,"S", "N"},;
              	      			{ "05" ,"5        " 	, "   " , "FATURA" ,"S", "N"},;
              	      			{ "05" ,"6        " 	, "   " , "NOTA PROMISSORIA" ,"S", "N"},;
              	      			{ "05" ,"7        " 	, "   " , "CHEQUE" ,"S", "N"},;
              	      			{ "05" ,"8        " 	, "   " , "DOCUMENTO" ,"S", "N"},;
              	      			{ "05" ,"9        " 	, "   " , "COMISSAO" ,"S", "N"},;
              	      			{ "05" ,"0        " 	, "   " , "IMPOSTOS" ,"S", "N"},;
              	      			{ "05" ,"A        " 	, "   " , "RA - RECEBIMENTO ANTECIPADO" ,"S", "N"},;
              	      			{ "05" ,"B        " 	, "   " , "PA - PAGAMENTO ANTECIPADO" ,"S", "N"},;
              	      			{ "05" ,"C        " 	, "   " , "AB- ABATIMENTO" ,"S", "N"},;
              	      			{ "05" ,"M        " 	, "   " , "NCC - NOTA DE CRÉDITO CLIENTE" ,"S", "N"},;
              	      			{ "05" ,"N        " 	, "   " , "NDC - NOTA DE DÉBITO CLIENTE" ,"S", "N"},;
              	      			{ "05" ,"O        " 	, "   " , "NCF - NOTA DE CRÉDITO FORNECEDOR" ,"S", "N"},;
              	      			{ "05" ,"P        " 	, "   " , "NDF - NOTA DE DÉBITO FORNECEDOR" ,"S", "N"},;
              	      			{ "06" ,"1        " 	, "   " , "NF ENTRADA" ,"S", "N"},;
              	      			{ "06" ,"2        " 	, "   " , "NF SAIDA" ,"S", "N"},;
              	      			{ "06" ,"3        " 	, "   " , "CHEQUE" ,"S", "N"},;
              	      			{ "06" ,"4        " 	, "   " , "LETRA" ,"S", "N"},;
              	      			{ "06" ,"5        " 	, "   " , "NCC - NOTA CRÉDITO CLIENTE" ,"S", "N"},;
              	      			{ "06" ,"6        " 	, "   " , "NDC - NOTA DÉBITO CLIENTE" ,"S", "N"},;
              	      			{ "06" ,"7        " 	, "   " , "NCF - NOTA CRÉDITO FORNECEDOR" ,"S", "N"},;
           	      				{ "06" ,"8        " 	, "   " , "NDF - NOTA DÉBITO FORNECEDOR" ,"S", "N"},;
        	      				{ "06" ,"9        " 	, "   " , "DOCUMENTO" ,"S", "N"},; 
        	      				{ "06" ,"0        " 	, "   " , "IMPOSTOS" ,"S", "N"},;
        	      				{ "06" ,"A        " 	, "   " , "RA - RECEBIMENTO ANTECIPADO" ,"S", "N"},;
        	      				{ "06" ,"B        " 	, "   " , "PA - PAGAMENTO ANTECIPADO" ,"S", "N"},;
        	      				{ "06" ,"C        " 	, "   " , "AB- ABATIMENTO" ,"S", "N"},;
								{ "09" ,"COM      " 	, "001" , "8810" ,"S", "N"},;
								{ "09" ,"FAT      " 	, "002" , "8820" ,"S", "N"},;
								{ "09" ,"EST      " 	, "003" , "8840" ,"S", "N"},;		
								{ "09" ,"FIN      " 	, "004" , "8850" ,"S", "N"},;
								{ "42" ,"NF       " 	, "001" , "NOTA FISCAL (01)" ,"S", "N"},;
								{ "42" ,"NFCF     " 	, "002" , "NOTA FISCAL DE VENDA A CONSUMIDOR (02) " ,"S", "N"},;
								{ "42" ,"NFE      " 	, "003" , "NOTA FISCAL DE ENTRADA (01)" ,"S", "N"},;
								{ "42" ,"NFP      " 	, "004" , "NOTA FISCAL DE PRODUTOR (04)" ,"S", "N"},;
								{ "42" ,"NFPS     " 	, "005" , "NOTA FISCAL DE PRESTAÇÃO DE SERVIÇO (  )" ,"S", "N"},;
								{ "42" ,"NFS      " 	, "006" , "NOTA FISCAL DE DE SERVIÇO (  )" ,"S", "N"},;
								{ "42" ,"SPED     " 	, "007" , "NOTA FISCAL ELETRÔNICA DO SEFAZ (55)" ,"S", "N"},;	
								{ "42" ,"RPS      " 	, "008" , "RECIBO PROVISÓRIO DE SERVIÇOS (  ) " ,"S", "N"},;									
								{ "42" ,"CTR      "		, "009" , "NOTA FISCAL CONHECIMENTO DE FRETE RODOVIARIO (11) ", "S","N"},;
								{ "42" ,"CTA      "		, "010" , "NOTA FISCAL CONHECIMENTO DE FRETE AQUAVIARIO (09) ", "S","N"},;
								{ "42" ,"CTF      "		, "011" , "NOTA FISCAL CONHECIMENTO DE FRETE FERROVIARIO (11)","S","N"},;
								{ "42" ,"CA       "		, "012" , "CONHECIMENTO AEREO (10) ","S","N"},;	
								{ "42" ,"NFCEE    "		, "014" , "CONTA DE ENERGIA ELETRICA (06) ","S","N"},;
								{ "42" ,"NFCFG    "		, "015" , "NOTA FISCAL/CONTA FORNECIMENTO DE GÁS (01) ","S","N"},;
								{ "42" ,"NFFA     "		, "016" , "NOTA FISCAL DE FORNECIMENTO DE ÁGUA (01)","S","N"},;
								{ "42" ,"NFSC     "		, "016" , "NOTA FISCAL DE SERVICO DE COMUNICACAO (21)","S","N"},;
								{ "42" ,"NTST     "		, "018" , "NOTA FISCAL DE SERVICO DE TELECOMUNICACOES (22) ","S","N"},;
								{ "42" ,"NFST     "		, "017" , "NOTA FISCAL DE SERVICO DE TRANSPORTE (07) ","S","N"},;
								{ "42" ,"CTE      "		, "019" , "CONHECIMENTO DE TRANSPORTE ELETRÔNICO (57) ","S","N"},;								
								{ "42" ,"PDV      "		, "020" , "INTEGRADO PDV ( ) ","S","N"},;								
								{ "51" ,"101      "     , "001" , "Tributada pelo Simples Nacional com permissão de crédito","S","N"},;
								{ "51" ,"102      "     , "002" , "Tributada pelo Simples Nacional sem permissão de crédito","S","N"},;
								{ "51" ,"103      "     , "003" , "Isenção do ICMS no Simples Nacional para faixa de receita bruta","S","N"},;
								{ "51" ,"201      "     , "004" , "Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária","S","N"},;
								{ "51" ,"202      "     , "005" , "Tributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária","S","N"},;
								{ "51" ,"203      "     , "006" , "Isenção do ICMS no Simples Nacional para faixa de receita bruta e com cobrança do ICMS por substituição tributária","S","N"},;
								{ "51" ,"300      "     , "007" , "Imune","S","N"},;
								{ "51" ,"400      "     , "008" , "Não tributada pelo Simples Nacional","S","N"},;
								{ "51" ,"500      "     , "009" , "ICMS cobrado anteriormente por substituição tributária (substituído) ou por antecipação","S","N"},;
								{ "51" ,"900      "     , "010" , "Outros","S","N"},;
								{ "58" ,"01       " 	, "000" , "CREDITO EM CONTA CORRENTE" ,"S", "N"},;
								{ "58" ,"02       " 	, "018" , "TRASNFERENCIAS BANCARIAS - TED CIP" ,"S", "N"},;
								{ "58" ,"03       " 	, "700" , "TRASNFERENCIAS BANCARIAS - DOC" ,"S", "N"},;
								{ "58" ,"05       " 	, "   " , "CREDITO EM CONTA POUPACA" ,"S", "N"},;
								{ "58" ,"10       " 	, "   " , "ORDEM DE PAGAMENTO" ,"S", "N"},;
								{ "58" ,"11       " 	, "   " , "PAGAMENTO DE CONTAS E TRIBUTOS COM COD.BARRAS" ,"S", "N"},;
								{ "58" ,"30       " 	, "   " , "LIQUIDACAO DE TITULOS SANTANDER" ,"S", "N"},;
								{ "58" ,"31       " 	, "   " , "LIQUIDACAO DE TITULOS OUTRO BANCO" ,"S", "N"},;
								{ "59" ,"01       " 	, "   " , "CREDITO EM CONTA CORRENTE" ,"S", "N"},;
								{ "59" ,"02       " 	, "   " , "PAGAMENTO DE ALUGUEL/CONDOMINIO" ,"S", "N"},;
								{ "59" ,"03       " 	, "   " , "PAGAMENTO DE DUPLICATAS E TITULOS" ,"S", "N"},;
								{ "59" ,"04       " 	, "   " , "PAGAMENTO DE DIVIDENDOS" ,"S", "N"},;
								{ "59" ,"05       " 	, "   " , "PAGAMENTO DE MENSALIDADES ESCOLARES" ,"S", "N"},;
								{ "59" ,"06       " 	, "   " , "PAGAMENTO DE SALARIOS" ,"S", "N"},;
								{ "59" ,"07       " 	, "   " , "PAGAMENTO A FORNECEDORES / HONORARIOS" ,"S", "N"},;
								{ "59" ,"08       " 	, "   " , "PAGAMENTO DE CAMBIO / FUNDOS / BOLSAS" ,"S", "N"},;
								{ "59" ,"09       " 	, "   " , "REPASSE DE ARRECADACAO / PAGAMENTO DE TRIBUTOS" ,"S", "N"},;
								{ "59" ,"11       " 	, "   " , "DOC / TED PARA POUPANCA" ,"S", "N"},;
								{ "59" ,"12       " 	, "   " , "DOC / TED PARA DEPOSITO JUDICIAL" ,"S", "N"},;
								{ "59" ,"13       " 	, "   " , "PENSAO ALIMENTICIA" ,"S", "N"},;
								{ "59" ,"14       " 	, "   " , "RESTITUICAO DE IMPOSTO DE RENDA" ,"S", "N"},;
								{ "59" ,"99       " 	, "   " , "OUTROS" ,"S", "N"},;
								{ "60" ,"01       " 	, "   " , "ENTRADA DE TITULOS" ,"S", "N"},;
								{ "60" ,"02       " 	, "   " , "PEDIDO DE BAIXA" ,"S", "N"},;
								{ "60" ,"04       " 	, "   " , "CONCESSAO DE ABATIMENTO" ,"S", "N"},;
								{ "60" ,"05       " 	, "   " , "CANCELAMENTO DE ABATIMENTO" ,"S", "N"},;
								{ "60" ,"06       " 	, "   " , "ALTERACAO DE VENCIMENTO" ,"S", "N"},;
								{ "60" ,"07       " 	, "   " , "ALTERACAO SEU NUMERO" ,"S", "N"},;
								{ "60" ,"09       " 	, "   " , "PEDIDO DE PROTESTO" ,"S", "N"},;
								{ "60" ,"18       " 	, "   " , "PEDIDO DE SUSTACAI DE PROTESTO" ,"S", "N"},;
								{ "60" ,"10       " 	, "   " , "CONCESSAO DE DESCONTO" ,"S", "N"},;
								{ "60" ,"11       " 	, "   " , "CANCELAMENTO DE DESCONTO" ,"S", "N"},;
								{ "60" ,"02       " 	, "   " , "ALTERACAO DE OUTROS DADOS" ,"S", "N"},;
								{ "61" ,"02       " 	, "   " , "DM - DUPLICATA MERCANTIL" ,"S", "N"},;
								{ "61" ,"04       " 	, "   " , "DS - DUPLICATA DE SERVICO" ,"S", "N"},;
								{ "61" ,"12       " 	, "   " , "NP - NOTA PROMISSORIA" ,"S", "N"},;
								{ "61" ,"13       " 	, "   " , "NR - NOTA PROMISSORIA RURAL" ,"S", "N"},;
								{ "61" ,"17       " 	, "   " , "RC - RECIBO" ,"S", "N"},;
								{ "61" ,"20       " 	, "   " , "AP - APOLICE DE SEGURO" ,"S", "N"},;
								{ "61" ,"97       " 	, "   " , "CH - CHEQUE" ,"S", "N"},;
								{ "61" ,"98       " 	, "   " , "ND - NOTA PROMISSORIA DIRETA" ,"S", "N"},;
								{ "70" ,"0        " 	, "   " , "Tributada integralmente" ,"S", "N"},;
								{ "70" ,"01       " 	, "   " , "Tributada integralmente e sujeita ao regime do Simples Nacional" ,"S", "N"},;
								{ "70" ,"02       " 	, "   " , "Tributada integralmente e com ISQN retido na fonte" ,"S", "N"},;
								{ "70" ,"03       " 	, "   " , "Tributada integralmente, sujeita ao regime do Simples Nacional e com o ISQN retido na fonte" ,"S", "N"},;
								{ "70" ,"04       " 	, "   " , "Tributada integralmente e sujeita ao regime da substituição tributária" ,"S", "N"},;
								{ "70" ,"05       " 	, "   " , "Tributada integralmente e sujeita ao regime da substituição tributária pelo agenciador ou intermediário da prestação do serviço" ,"S", "N"},;
								{ "70" ,"06       " 	, "   " , "Tributada integralmente, sujeita ao regime do Simples Nacional e da substituição tributária" ,"S", "N"},;
								{ "70" ,"07       " 	, "   " , "Tributada integralmente e com o ISQN retido anteriormente pelo substituto tributário" ,"S", "N"},;
								{ "70" ,"08       " 	, "   " , "Tributada com redução da base de cálculo ou alíquota" ,"S", "N"},;
								{ "70" ,"09       " 	, "   " , "Tributada com redução da base de cálculo ou alíquota e com ISQN retido na fonte" ,"S", "N"},;
								{ "70" ,"10       " 	, "   " , "Tributada com redução da base de cálculo ou alíquota e sujeita ao regime da substituição tributária" ,"S", "N"},;
								{ "70" ,"11       " 	, "   " , "Tributada com redução da base de cálculo  ou alíquota e com o ISQN retido anteriormente pelo substituto tributário" ,"S", "N"},;
								{ "70" ,"12       " 	, "   " , "Isenta ou Imune" ,"S", "N"},;																																																																								
								{ "70" ,"13       " 	, "   " , "Não Tributada" ,"S", "N"},;	
								{ "70" ,"14       " 	, "   " , "Tributada por meio do imposto fixo" ,"S", "N"},;	                                                                                                                   	                                                                                                                       	
								{ "70" ,"15       " 	, "   " , "Não Tributada em razão do destino dos bens ou objetos – Mercadorias para a industrialização ou comercialização" ,"S", "N"},;
								{ "70" ,"16       " 	, "   " , "Não Tributada em razão do diferimento da prestação do serviço." ,"S", "N"},;
								{ "89" ,"         " 	, "01" , "TITULO" ,"S", "N"},;
								{ "89" ,"         " 	, "02" , "ESPECIE" ,"S", "N"},;
								{ "89" ,"         " 	, "03" , "OCORRENCIA" ,"S", "N"},;
								{ "89" ,"         " 	, "04" , "DATA" ,"S", "N"},;
								{ "89" ,"         " 	, "05" , "VALOR" ,"S", "N"},;
								{ "89" ,"         " 	, "06" , "DESPESA" ,"S", "N"},;
								{ "89" ,"         " 	, "07" , "DESCONTO" ,"S", "N"},;
								{ "89" ,"         " 	, "08" , "ABATIMENTO" ,"S", "N"},;
								{ "89" ,"         " 	, "09" , "JUROS" ,"S", "N"},;
								{ "89" ,"         " 	, "10" , "MULTA" ,"S", "N"},;
								{ "89" ,"         " 	, "11" , "IOF" ,"S", "N"},;
								{ "89" ,"         " 	, "12" , "OUTROSCREDITOS" ,"S", "N"},;
								{ "89" ,"         " 	, "13" , "DATACREDITO" ,"S", "N"},;
								{ "89" ,"         " 	, "14" , "MOTIVO" ,"S", "N"},;
								{ "89" ,"         " 	, "15" , "NOSSONUMERO" ,"S", "N"},;
								{ "89" ,"         " 	, "16" , "RESERVADO" ,"S", "N"},;
								{ "89" ,"         " 	, "17" , "SEGMENTO" ,"S", "N"},;
								{ "89" ,"         " 	, "18" , "SEUNUMERO" ,"S", "N"},;   
								{ "90" ,"341      " 	, "02" , "DEVOLVER APÓS 05 DIAS DO VENCIMENTO","S", "S" },;
								{ "90" ,"341      " 	, "03" , "DEVOLVER APÓS 30 DIAS DO VENCIMENTO","S", "S" },;
								{ "90" ,"341      " 	, "05" , "RECEBER CONFORME INSTRUÇÕES NO PRÓPRIO TÍTULO","S", "S" },;
								{ "90" ,"341      " 	, "06" , "DEVOLVER APÓS 10 DIAS DO VENCIMENTO","S", "S" },;
								{ "90" ,"341      " 	, "07" , "DEVOLVER APÓS 15 DIAS DO VENCIMENTO","S", "S" },;
								{ "90" ,"341      " 	, "08" , "DEVOLVER APÓS 20 DIAS DO VENCIMENTO","S", "S" },;
								{ "90" ,"341      " 	, "09" , "PROTESTAR (emite aviso ao sacado após XX dias do vencimento, e envia ao cartório após 5 dias úteis)","S", "S" },;
								{ "90" ,"341      " 	, "10" , "NÃO PROTESTAR (inibe protesto, quando houver instrução permanente na conta corrente) ","S", "S" },;
								{ "90" ,"341      " 	, "11" , "DEVOLVER APÓS 25 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "12" , "DEVOLVER APÓS 35 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "13" , "DEVOLVER APÓS 40 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "14" , "DEVOLVER APÓS 45 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "15" , "DEVOLVER APÓS 50 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "16" , "DEVOLVER APÓS 55 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "17" , "DEVOLVER APÓS 60 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "18" , "DEVOLVER  APÓS 90 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "19" , "NÃO RECEBER APÓS 05 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "20" , "NÃO RECEBER APÓS 10 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "21" , "NÃO RECEBER APÓS 15 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "22" , "NÃO RECEBER APÓS 20 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "23" , "NÃO RECEBER APÓS 25 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "24" , "NÃO RECEBER APÓS 30 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "25" , "NÃO RECEBER APÓS 35 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "26" , "NÃO RECEBER APÓS 40 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "27" , "NÃO RECEBER APÓS 45 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "28" , "NÃO RECEBER APÓS 50 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "29" , "NÃO RECEBER APÓS 55 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "30" , "IMPORTÂNCIA DE DESCONTO POR DIA" ,"S", "S"},;
								{ "90" ,"341      " 	, "31" , "NÃO RECEBER APÓS 60 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "32" , "NÃO RECEBER APÓS 90 DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "33" , "CONCEDER ABATIMENTO REF. À PIS-PASEP/COFIN/CSSL, MESMO APÓS VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "37" , "RECEBER ATÉ O ÚLTIMO DIA DO MÊS DE VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "38" , "CONCEDER DESCONTO MESMO APÓS VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "39" , "NÃO RECEBER APÓS O VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "40" , "CONCEDER DESCONTO CONFORME NOTA DE CRÉDITO" ,"S", "S"},;
								{ "90" ,"341      " 	, "42" , "PROTESTO PARA FINS FALIMENTARES" ,"S", "S"},;
								{ "90" ,"341      " 	, "43" , "SUJEITO A PROTESTO SE NÃO FOR PAGO NO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "44" , "IMPORTÂNCIA POR DIA DE ATRASO A PARTIR DE DDMMAA" ,"S", "S"},;
								{ "90" ,"341      " 	, "45" , "TEM DIA DA GRAÇA" ,"S", "S"},;
								{ "90" ,"341      " 	, "47" , "DISPENSAR JUROS/COMISSÃO DE PERMANÊNCIA" ,"S", "S"},;
								{ "90" ,"341      " 	, "51" , "RECEBER SOMENTE COM A PARCELA ANTERIOR QUITADA" ,"S", "S"},;
								{ "90" ,"341      " 	, "52" , "FAVOR EFETUAR PGTO  SOMENTE ATRAVÉS DESTA COBRANÇA BANCÁRIA" ,"S", "S"},;
								{ "90" ,"341      " 	, "54" , "APÓS VENCIMENTO PAGÁVEL SOMENTE NA EMPRESA" ,"S", "S"},;
								{ "90" ,"341      " 	, "57" , "SOMAR VALOR DO TÍTULO AO VALOR DO CAMPO MORA/MULTA CASO EXISTA" ,"S", "S"},;
								{ "90" ,"341      " 	, "58" , "DEVOLVER APÓS 365 DIAS DE VENCIDO" ,"S", "S"},;
								{ "90" ,"341      " 	, "59" , "COBRANÇA NEGOCIADA. PAGÁVEL SOMENTE POR ESTE BLOQUETO NA REDE BANCÁRIA" ,"S", "S"},;
								{ "90" ,"341      " 	, "61" , "TÍTULO ENTREGUE EM PENHOR EM FAVOR DO CEDENTE ACIMA" ,"S", "S"},;
								{ "90" ,"341      " 	, "62" , "TÍTULO TRANSFERIDO A FAVOR DO CEDENTE" ,"S", "S"},;
								{ "90" ,"341      " 	, "78" , "VALOR DA IDA ENGLOBA MULTA DE 10% PRO RATA" ,"S", "S"},;
								{ "90" ,"341      " 	, "79" , "COBRAR JUROS APÓS 15 DIAS DA EMISSÃO (para títulos com vencimento à vista)" ,"S", "S"},;
								{ "90" ,"341      " 	, "80" , "PAGAMENTO EM CHEQUE: SOMENTE RECEBER COM CHEQUE DE EMISSÃO DO SACADO" ,"S", "S"},;
								{ "90" ,"341      " 	, "81" , "PROTESTAR APÓS XX DIAS CORRIDOS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "82" , "PROTESTAR APÓS XX DIAS ÚTEIS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "83" , "OPERAÇÃO REF A VENDOR" ,"S", "S"},;
								{ "90" ,"341      " 	, "84" , "APÓS VENCIMENTO CONSULTAR A AGÊNCIA CEDENTE" ,"S", "S"},;
								{ "90" ,"341      " 	, "86" , "ANTES DO VENCIMENTO OU APÓS 15 DIAS, PAGÁVEL SOMENTE EM NOSSA SEDE" ,"S", "S"},;
								{ "90" ,"341      " 	, "88" , "NÃO RECEBER ANTES DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "90" , "NO VENCIMENTO PAGÁVEL EM QUALQUER AGÊNCIA BANCÁRIA" ,"S", "S"},;
								{ "90" ,"341      " 	, "91" , "NÃO RECEBER APÓS XX DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "92" , "DEVOLVER APÓS XX DIAS DO VENCIMENTO" ,"S", "S"},;
								{ "90" ,"341      " 	, "93" , "MENSAGENS NOS BLOQUETOS COM 30 POSIÇÕES" ,"S", "S"},;
								{ "90" ,"341      " 	, "94" , "MENSAGENS NOS BLOQUETOS COM 40 POSIÇÕES" ,"S", "S"},;
								{ "90" ,"341      " 	, "98" , "DUPLICATA / FATURA Nº" ,"S", "S"},;
								{ "90" ,"001      " 	, "00" , "O SISTEMA DE COBRANÇA DO BANCO ASSUMIRÁ O PRAZO DE PROTESTO DE 5 DIAS ÚTEIS" ,"S", "S"},;
								{ "90" ,"001      " 	, "01" , "COBRAR JUROS (DISPENSÁVEL SE INFORMADO O VALOR A SER COBRADO POR DIA DE ATRASO)","S", "S" },;
								{ "90" ,"001      " 	, "03" , "PROTESTAR NO 3º DIA ÚTIL APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "04" , "PROTESTAR NO 4º DIA ÚTIL APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "05" , "PROTESTAR NO 5º DIA ÚTIL APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "06" , "INDICA PROTESTO EM DIAS CORRIDOS, COM PRAZO DE 6 A 29, 35 OU 40 DIAS CORRIDOS" ,"S", "S"},;
								{ "90" ,"001      " 	, "10" , "PROTESTAR NO 10º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "15" , "PROTESTAR NO 15º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "20" , "PROTESTAR NO 20º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "25" , "PROTESTAR NO 25º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "30" , "PROTESTAR NO 30º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "35" , "PROTESTAR NO 35º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "40" , "PROTESTAR NO 40º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"001      " 	, "45" , "PROTESTAR NO 45º DIA CORRIDO APÓS VENCIDO" ,"S", "S"},;
								{ "90" ,"237      " 	, "00" , "SEM INSTRUÇÃO" ,"S", "S"},;
								{ "90" ,"237      " 	, "01" , "REMESSA" ,"S", "S"},;
								{ "90" ,"237      " 	, "02" , "PEDIDO DE BAIXA" ,"S", "S"},;
								{ "90" ,"237      " 	, "03" , "PEDIDO DE PROTESTO FALIMENTAR" ,"S", "S"},;
								{ "90" ,"237      " 	, "04" , "CONCESSÃO DE ABATIMENTO" ,"S", "S"},;
								{ "90" ,"237      " 	, "05" , "CANCELAMENTO DE ABATIMENTO CONCEDIDO" ,"S", "S"},;
								{ "90" ,"237      " 	, "06" , "ALTERAÇÃO DE VENCIMENTO" ,"S", "S"},;
								{ "90" ,"237      " 	, "07" , "ALTERAÇÃO DO CONTROLE DO PARTICIPANTE" ,"S", "S"},;
								{ "90" ,"237      " 	, "08" , "ALTERAÇÃO DE SEU NÚMERO" ,"S", "S"},;
								{ "90" ,"237      " 	, "09" , "PEDIDO DE PROTESTO" ,"S", "S"},;
								{ "90" ,"237      " 	, "18" , "SUSTAR PROTESTO E BAIXAR TÍTULO" ,"S", "S"},;
								{ "90" ,"237      " 	, "19" , "SUSTAR PROTESTO E MANTER EM CARTEIRA" ,"S", "S"},;
								{ "90" ,"237      " 	, "22" , "TRANSFERÊNCIA CESSÃO CRÉDITO ID. PROD. 10" ,"S", "S"},;
								{ "90" ,"237      " 	, "23" , "TRANSFERÊNCIA ENTRE CARTEIRAS" ,"S", "S"},;
								{ "90" ,"237      " 	, "24" , "DEV. TRANSFERÊNCIA ENTRE CARTEIRAS" ,"S", "S"},;
								{ "90" ,"237      " 	, "31" , "ALTERAÇÃO DE OUTROS DADOS" ,"S", "S"},;
								{ "90" ,"237      " 	, "68" , "ACERTO NOS DADOS DO RATEIO DE CRÉDITO" ,"S", "S"},;
								{ "90" ,"237      " 	, "69" , "CANCELAMENTO DO RATEIO DE CRÉDITO" ,"S", "S"},;
								{ "91" ,"         " 	, "1  " , "BAIXAR" ,"S", "S"},;		
 								{ "91" ,"         " 	, "2  " , "NAO BAIXAR" ,"S", "S"},;		
  								{ "91" ,"         " 	, "3  " , "USAR PERFIL CEDENTE" ,"S", "S"},;		
								{ "92" ,"         " 	, "1  " , "DIA" ,"S", "S"},;		
								{ "92" ,"         " 	, "2  " , "MES" ,"S", "S"},;		
 								{ "93" ,"         " 	, "0  " , "NAO CONSTA DESCONTO" ,"S", "S"},;		 								
								{ "93" ,"         " 	, "1  " , "VALOR FIXO ATE A DATA INFORMADA" ,"S", "S"},;		 								
 								{ "93" ,"         " 	, "2  " , "PERCENTUAL ATE A DATA INFORMADA" ,"S", "S"},;		 								
 								{ "93" ,"         " 	, "3  " , "DESCONTO POR DIA CORRIDO" ,"S", "S"},;		 								 	
 								{ "93" ,"         "  	, "4  " , "DESCONTO POR DIA UTIL" ,"S", "S"},;	        								
 								{ "94" ,"         " 	, "1  " , "SIMPLES SEM REGISTRO" ,"S", "S"},;		
 								{ "94" ,"         " 	, "2  " , "SIMPLES COM REGISTRO" ,"S", "S"},;		
								{ "94" ,"         " 	, "3  " , "PENHOR COM REGISTRO" ,"S", "S"},;		
 								{ "94" ,"         " 	, "4  " , "DESCONTO" ,"S", "S"},;		
 								{ "94" ,"         " 	, "8  " , "CARTEIRA" ,"S", "S"},;		 								
								{ "95" ,"         " 	, "1  " , "CARTEIRA" ,"S", "S"},;		
 								{ "95" ,"         " 	, "2  " , "BANCO" ,"S", "S"},;		
								{ "96" ,"001      " 	, "1  " , "PROTESTAR DIAS CORRIDOS" ,"S", "S"},;   
								{ "96" ,"001      " 	, "2  " , "PROTESTAR DIAS UTEIS" ,"S", "S"},;   
								{ "96" ,"001      " 	, "3  " , "NAO PROTESTAR" ,"S", "S"},;
								{ "96" ,"033      " 	, "0  " , "NAO PROTESTAR" ,"S", "S"},;   								
								{ "96" ,"033      " 	, "1  " , "PROTESTAR DIAS CORRIDOS" ,"S", "S"},;   
								{ "96" ,"033      " 	, "2  " , "PROTESTAR DIAS UTEIS" ,"S", "S"},;   
								{ "96" ,"033      " 	, "3  " , "USAR PERFIL CEDENTE" ,"S", "S"},;							   								
								{ "96" ,"237      " 	, "1  " , "PROTESTAR DIAS CORRIDOS" ,"S", "S"},;   
								{ "96" ,"237      " 	, "2  " , "PROTESTAR DIAS UTEIS" ,"S", "S"},;   
								{ "96" ,"237      " 	, "3  " , "NAO PROTESTAR" ,"S", "S"},;	
								{ "96" ,"341      " 	, "1  " , "PROTESTAR DIAS CORRIDOS" ,"S", "S"},;   
								{ "96" ,"341      " 	, "2  " , "PROTESTAR DIAS UTEIS" ,"S", "S"},; 
								{ "96" ,"341      " 	, "3  " , "NAO PROTESTAR" ,"S", "S"},;  
								{ "96" ,"356      " 	, "1  " , "PROTESTAR DIAS CORRIDOS" ,"S", "S"},;   
								{ "96" ,"356      " 	, "2  " , "PROTESTAR DIAS UTEIS" ,"S", "S"},;   
								{ "96" ,"356      " 	, "3  " , "NAO PROTESTAR" ,"S", "S"},; 
								{ "97" ,"00       " 	, "   " , "ENTRADA COM RECUPERACAO DE CREDITO" ,"S", "N"},;
								{ "97" ,"01       " 	, "   " , "ENTRADA TRIBUTADA COM ALIQUOTA ZERO" ,"S", "N"},;
								{ "97" ,"02       " 	, "   " , "ENTRADA ISENTA" ,"S", "N"},;
								{ "97" ,"03       " 	, "   " , "ENTRADA NAO TRIBUTADA" ,"S", "N"},;
								{ "97" ,"04       " 	, "   " , "ENTRADA IMUNE" ,"S", "N"},;
								{ "97" ,"05       " 	, "   " , "ENTRADA COM SUSPENSAO" ,"S", "N"},;
								{ "97" ,"49       " 	, "   " , "OUTRAS ENTRADAS" ,"S", "N"},;
								{ "97" ,"50       " 	, "   " , "SAIDA TRIBUTADA" ,"S", "N"},;
								{ "97" ,"51       " 	, "   " , "SAIDA TRIBUTADA ALIQUOTA ZERO" ,"S", "N"},;
								{ "97" ,"52       " 	, "   " , "SAIDA ISENTA" ,"S", "N"},;
								{ "97" ,"53       " 	, "   " , "SAIDA NAO TRIBUTADA" ,"S", "N"},;
								{ "97" ,"54       " 	, "   " , "SAIDA IMUNE" ,"S", "N"},;
								{ "97" ,"55       " 	, "   " , "SAIDA COM SUSPENSAO" ,"S", "N"},;
								{ "97" ,"99       " 	, "   " , "OUTRAS SAIDAS" ,"S", "N"},;					  
								{ "98" ,"101      " 	, "   " , "ANÁLISE E DESENVOLVIMENTO DE SISTEMAS." ,"S", "S"},;   
								{ "98" ,"102      " 	, "   " , "PROGRAMAÇÃO." ,"S", "S"},;   
								{ "98" ,"103      " 	, "   " , "PROCESSAMENTO DE DADOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"104      " 	, "   " , "ELABORAÇÃO DE PROGRAMAS DE COMPUTADORES, INCLUSIVE DE JOGOS ELETRÔNICOS." ,"S", "S"},;   
								{ "98" ,"105      " 	, "   " , "LICENCIAMENTO OU CESSÃO DE DIREITO DE USO DE PROGRAMAS DE COMPUTAÇÃO." ,"S", "S"},;   
								{ "98" ,"106      " 	, "   " , "ASSESSORIA E CONSULTORIA EM INFORMÁTICA." ,"S", "S"},;   
								{ "98" ,"107      " 	, "   " , "SUPORTE TÉCNICO EM INFORMÁTICA, INCLUSIVE INSTALAÇÃO, CONFIGURAÇÃO E MANUTENÇÃO DE PROGRAMAS DE COMPUTAÇÃO E BANCOS DE DADOS." ,"S", "S"},;   
								{ "98" ,"108      " 	, "   " , "PLANEJAMENTO, CONFECÇÃO, MANUTENÇÃO E ATUALIZAÇÃO DE PÁGINAS ELETRÔNICAS." ,"S", "S"},;   
								{ "98" ,"201      " 	, "   " , "SERVIÇOS DE PESQUISAS E DESENVOLVIMENTO DE QUALQUER NATUREZA." ,"S", "S"},;   
								{ "98" ,"302      " 	, "   " , "CESSÃO DE DIREITO DE USO DE MARCAS E DE SINAIS DE PROPAGANDA." ,"S", "S"},;   
								{ "98" ,"303      " 	, "   " , "EXPLORAÇÃO SALÕES DE FESTAS, ESCRITÓRIOS VIRTUAIS, STANDS, ESTÁDIOS,  E CONGÊNERES, PARA REALIZAÇÃO DE EVENTOS OU NEGÓCIOS DE QUALQUER NATUREZA" ,"S", "S"},;   
								{ "98" ,"304      " 	, "   " , "LOCAÇÃO, ARRENDAMENTO, DIREITO DE PASSAGEM, COMPARTILHADO OU NÃO, DE FERROVIA, RODOVIA, POSTES, CABOS, DUTOS DE QUALQUER NATUREZA." ,"S", "S"},;   
								{ "98" ,"305      " 	, "   " , "CESSÃO DE ANDAIMES, PALCOS, COBERTURAS E OUTRAS ESTRUTURAS DE USO TEMPORÁRIO." ,"S", "S"},;   
								{ "98" ,"401      " 	, "   " , "MEDICINA E BIOMEDICINA." ,"S", "S"},;   
								{ "98" ,"402      " 	, "   " , "ANÁLISES CLÍNICAS, PATOLOGIA,  RADIOTERAPIA, QUIMIOTERAPIA, ULTRA-SONOGRAFIA, RESSONÂNCIA MAGNÉTICA, RADIOLOGIA, TOMOGRAFIA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"403      " 	, "   " , "HOSPITAIS, CLÍNICAS, LABORATÓRIOS, SANATÓRIOS, MANICÔMIOS, CASAS DE SAÚDE, PRONTOS-SOCORROS, AMBULATÓRIOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"404      " 	, "   " , "INSTRUMENTAÇÃO CIRÚRGICA." ,"S", "S"},;   
								{ "98" ,"405      " 	, "   " , "ACUPUNTURA." ,"S", "S"},;   
								{ "98" ,"406      " 	, "   " , "ENFERMAGEM, INCLUSIVE SERVIÇOS AUXILIARES." ,"S", "S"},;   
								{ "98" ,"407      " 	, "   " , "SERVIÇOS FARMACÊUTICOS." ,"S", "S"},;   
								{ "98" ,"408      " 	, "   " , "TERAPIA OCUPACIONAL, FISIOTERAPIA E FONOAUDIOLOGIA." ,"S", "S"},;   
								{ "98" ,"409      " 	, "   " , "TERAPIAS DE QUALQUER ESPÉCIE DESTINADAS AO TRATAMENTO FÍSICO, ORGÂNICO E MENTAL." ,"S", "S"},;   
								{ "98" ,"410      " 	, "   " , "NUTRIÇÃO." ,"S", "S"},;   
								{ "98" ,"411      " 	, "   " , "OBSTETRÍCIA." ,"S", "S"},;   
								{ "98" ,"412      " 	, "   " , "ODONTOLOGIA." ,"S", "S"},;   
								{ "98" ,"413      " 	, "   " , "ORTÓPTICA." ,"S", "S"},;   
								{ "98" ,"414      " 	, "   " , "PRÓTESES SOB ENCOMENDA." ,"S", "S"},;   
								{ "98" ,"415      " 	, "   " , "PSICANÁLISE." ,"S", "S"},;   
								{ "98" ,"416      " 	, "   " , "PSICOLOGIA." ,"S", "S"},;   
								{ "98" ,"417      " 	, "   " , "CASAS DE REPOUSO E DE RECUPERAÇÃO, CRECHES, ASILOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"418      " 	, "   " , "INSEMINAÇÃO ARTIFICIAL, FERTILIZAÇÃO IN VITRO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"419      " 	, "   " , "BANCOS DE SANGUE, LEITE, PELE, OLHOS, ÓVULOS, SÊMEN E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"420      " 	, "   " , "COLETA DE SANGUE, LEITE, TECIDOS, SÊMEN, ÓRGÃOS E MATERIAIS BIOLÓGICOS DE QUALQUER ESPÉCIE." ,"S", "S"},;   
								{ "98" ,"421      " 	, "   " , "UNIDADE DE ATENDIMENTO, ASSISTÊNCIA OU TRATAMENTO MÓVEL E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"422      " 	, "   " , "PLANOS DE MEDICINA DE GRUPO OU INDIVIDUAL E CONVÊNIOS PARA PRESTAÇÃO DE ASSISTÊNCIA MÉDICA, HOSPITALAR, ODONTOLÓGICA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"423      " 	, "   " , "OUTROS PLANOS DE SAÚDE QUE SE CUMPRAM ATRAVÉS DE SERVIÇOS TERCEIROS OU APENAS PAGOS PELO OPERADOR DO PLANO MEDIANTE INDICAÇÃO DO BENEFICIÁRIO." ,"S", "S"},;   
								{ "98" ,"501      " 	, "   " , "SERVIÇOS DE MEDICINA E ASSISTÊNCIA VETERINÁRIA E CONGÊNERES E ZOOTECNIA." ,"S", "S"},;   
								{ "98" ,"502      " 	, "   " , "HOSPITAIS, CLÍNICAS, AMBULATÓRIOS, PRONTOS-SOCORROS E CONGÊNERES, NA ÁREA VETERINÁRIA." ,"S", "S"},;   
								{ "98" ,"503      " 	, "   " , "LABORATÓRIOS DE ANÁLISE NA ÁREA VETERINÁRIA." ,"S", "S"},;   
								{ "98" ,"504      " 	, "   " , "INSEMINAÇÃO ARTIFICIAL, FERTILIZAÇÃO IN VITRO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"505      " 	, "   " , "BANCOS DE SANGUE E DE ÓRGÃOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"506      " 	, "   " , "COLETA DE SANGUE, LEITE, TECIDOS, SÊMEN, ÓRGÃOS E MATERIAIS BIOLÓGICOS DE QUALQUER ESPÉCIE." ,"S", "S"},;   
								{ "98" ,"507      " 	, "   " , "UNIDADE DE ATENDIMENTO, ASSISTÊNCIA OU TRATAMENTO MÓVEL E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"508      " 	, "   " , "GUARDA, TRATAMENTO, AMESTRAMENTO, EMBELEZAMENTO, ALOJAMENTO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"509      " 	, "   " , "PLANOS DE ATENDIMENTO E ASSISTÊNCIA MÉDICO-VETERINÁRIA." ,"S", "S"},;   
								{ "98" ,"601      " 	, "   " , "BARBEARIA, CABELEIREIROS, MANICUROS, PEDICUROS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"602      " 	, "   " , "ESTETICISTAS, TRATAMENTO DE PELE, DEPILAÇÃO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"603      " 	, "   " , "BANHOS, DUCHAS, SAUNA, MASSAGENS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"604      " 	, "   " , "GINÁSTICA, DANÇA, ESPORTES, NATAÇÃO, ARTES MARCIAIS E DEMAIS ATIVIDADES FÍSICAS." ,"S", "S"},;   
								{ "98" ,"605      " 	, "   " , "CENTROS DE EMAGRECIMENTO, SPA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"701      " 	, "   " , "ENGENHARIA, AGRONOMIA, AGRIMENSURA, ARQUITETURA, GEOLOGIA, URBANISMO, PAISAGISMO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"702      " 	, "   " , "EXECUÇÃO, POR ADMINISTRAÇÃO, EMPREITADA DE OBRAS DE CONSTRUÇÃO CIVIL." ,"S", "S"},;   
								{ "98" ,"703      " 	, "   " , "ELABORAÇÃO DE PLANOS DIRETORES, ESTUDOS DE VIABILIDADE, ESTUDOS ORGANIZACIONAIS E OUTROS, RELACIONADOS COM OBRAS E SERVIÇOS DE ENGENHARIA." ,"S", "S"},;   
								{ "98" ,"704      " 	, "   " , "DEMOLIÇÃO." ,"S", "S"},;   
								{ "98" ,"705      " 	, "   " , "REPARAÇÃO, CONSERVAÇÃO E REFORMA DE EDIFÍCIOS, ESTRADAS, PONTES, PORTOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"706      " 	, "   " , "INSTALAÇÃO DE TAPETES, CARPETES, ASSOALHOS, CORTINAS, REVESTIMENTOS DE PAREDE E CONGÊNERES, COM MATERIAL FORNECIDO PELO TOMADOR DO SERVIÇO." ,"S", "S"},;   
								{ "98" ,"707      " 	, "   " , "RECUPERAÇÃO, RASPAGEM, POLIMENTO E LUSTRAÇÃO DE PISOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"708      " 	, "   " , "CALAFETAÇÃO." ,"S", "S"},;   
								{ "98" ,"709      " 	, "   " , "VARRIÇÃO, COLETA, REMOÇÃO, INCINERAÇÃO, TRATAMENTO, RECICLAGEM, SEPARAÇÃO E DESTINAÇÃO FINAL DE LIXO, REJEITOS E OUTROS RESÍDUOS QUAISQUER." ,"S", "S"},;   
								{ "98" ,"710      " 	, "   " , "LIMPEZA, MANUTENÇÃO E CONSERVAÇÃO DE VIAS E LOGRADOUROS PÚBLICOS, IMÓVEIS, CHAMINÉS, PISCINAS, PARQUES, JARDINS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"711      " 	, "   " , "DECORAÇÃO E JARDINAGEM, INCLUSIVE CORTE E PODA DE ÁRVORES." ,"S", "S"},;   
								{ "98" ,"712      " 	, "   " , "CONTROLE E TRATAMENTO DE EFLUENTES DE QUALQUER NATUREZA E DE AGENTES FÍSICOS, QUÍMICOS E BIOLÓGICOS." ,"S", "S"},;   
								{ "98" ,"713      " 	, "   " , "DEDETIZAÇÃO, DESINFECÇÃO, DESINSETIZAÇÃO, IMUNIZAÇÃO, HIGIENIZAÇÃO, DESRATIZAÇÃO, PULVERIZAÇÃO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"716      " 	, "   " , "FLORESTAMENTO, REFLORESTAMENTO, SEMEADURA, ADUBAÇÃO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"717      " 	, "   " , "ESCORAMENTO, CONTENÇÃO DE ENCOSTAS E SERVIÇOS CONGÊNERES." ,"S", "S"},;
								{ "98" ,"718      " 	, "   " , "LIMPEZA E DRAGAGEM DE RIOS, PORTOS, CANAIS, BAÍAS, LAGOS, LAGOAS, REPRESAS, AÇUDES E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"719      " 	, "   " , "ACOMPANHAMENTO E FISCALIZAÇÃO DA EXECUÇÃO DE OBRAS DE ENGENHARIA, ARQUITETURA E URBANISMO." ,"S", "S"},;   
								{ "98" ,"720      " 	, "   " , "AEROFOTOGRAMETRIA (INCLUSIVE INTERPRETAÇÃO), CARTOGRAFIA, LEVANTAMENTOS TOPOGRÁFICOS, BATIMÉTRICOS, GEOGRÁFICOS, GEOLÓGICOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"721      " 	, "   " , "PESQUISA, TESTEMUNHAGEM, ESTIMULAÇÃO E OUTROS SERVIÇOS RELACIONADOS COM A EXPLORAÇÃO DE PETRÓLEO, GÁS NATURAL E DE OUTROS RECURSOS MINERAIS." ,"S", "S"},;   
								{ "98" ,"722      " 	, "   " , "NUCLEAÇÃO E BOMBARDEAMENTO DE NUVENS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"801      " 	, "   " , "ENSINO REGULAR PRÉ-ESCOLAR, FUNDAMENTAL, MÉDIO E SUPERIOR." ,"S", "S"},;   
								{ "98" ,"802      " 	, "   " , "INSTRUÇÃO, TREINAMENTO, ORIENTAÇÃO PEDAGÓGICA E EDUCACIONAL, AVALIAÇÃO DE CONHECIMENTOS DE QUALQUER NATUREZA." ,"S", "S"},;   
								{ "98" ,"901      " 	, "   " , "HOSPEDAGEM DE QUALQUER NATUREZA EM HOTÉIS E CONGÊNERES; OCUPAÇÃO POR TEMPORADA COM FORNECIMENTO DE SERVIÇO." ,"S", "S"},;   
								{ "98" ,"902      " 	, "   " , "AGENCIAMENTO, ORGANIZAÇÃO, PROMOÇÃO, INTERMEDIAÇÃO E EXECUÇÃO DE PROGRAMAS DE TURISMO, PASSEIOS, VIAGENS, EXCURSÕES, HOSPEDAGENS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"903      " 	, "   " , "GUIAS DE TURISMO." ,"S", "S"},;   
								{ "98" ,"1001     " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE CÂMBIO, DE SEGUROS, DE CARTÕES DE CRÉDITO, DE PLANOS DE SAÚDE E DE PLANOS DE PREVIDÊNCIA PRIVADA." ,"S", "S"},;   
								{ "98" ,"1002     " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE TÍTULOS EM GERAL, VALORES MOBILIÁRIOS E CONTRATOS QUAISQUER." ,"S", "S"},;   
								{ "98" ,"1003     " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE DIREITOS DE PROPRIEDADE INDUSTRIAL, ARTÍSTICA OU LITERÁRIA." ,"S", "S"},;   
								{ "98" ,"1004     " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE CONTRATOS DE ARRENDAMENTO MERCANTIL (LEASING), DE FRANQUIA (FRANCHISING) E DE FACTORING." ,"S", "S"},;   
								{ "98" ,"1005     " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE BENS MÓVEIS OU IMÓVEIS, NÃO ABRANGIDOS EM OUTROS ITENS OU SUBITENS." ,"S", "S"},;   
								{ "98" ,"1006     " 	, "   " , "AGENCIAMENTO MARÍTIMO." ,"S", "S"},;   
								{ "98" ,"1007     " 	, "   " , "AGENCIAMENTO DE NOTÍCIAS." ,"S", "S"},;   
								{ "98" ,"1008     " 	, "   " , "AGENCIAMENTO DE PUBLICIDADE E PROPAGANDA, INCLUSIVE O AGENCIAMENTO DE VEICULAÇÃO POR QUAISQUER MEIOS." ,"S", "S"},;   
								{ "98" ,"1009     " 	, "   " , "REPRESENTAÇÃO DE QUALQUER NATUREZA, INCLUSIVE COMERCIAL." ,"S", "S"},;   
								{ "98" ,"1010     " 	, "   " , "DISTRIBUIÇÃO DE BENS DE TERCEIROS." ,"S", "S"},;   
								{ "98" ,"1101     " 	, "   " , "GUARDA E ESTACIONAMENTO DE VEÍCULOS TERRESTRES AUTOMOTORES, DE AERONAVES E DE EMBARCAÇÕES." ,"S", "S"},;   
								{ "98" ,"1102     " 	, "   " , "VIGILÂNCIA, SEGURANÇA OU MONITORAMENTO DE BENS E PESSOAS." ,"S", "S"},;   
								{ "98" ,"1103     " 	, "   " , "ESCOLTA, INCLUSIVE DE VEÍCULOS E CARGAS." ,"S", "S"},;   
								{ "98" ,"1104     " 	, "   " , "ARMAZENAMENTO, DEPÓSITO, CARGA, DESCARGA, ARRUMAÇÃO E GUARDA DE BENS DE QUALQUER ESPÉCIE." ,"S", "S"},;   
								{ "98" ,"1201     " 	, "   " , "ESPETÁCULOS TEATRAIS." ,"S", "S"},;   
								{ "98" ,"1202     " 	, "   " , "EXIBIÇÕES CINEMATOGRÁFICAS." ,"S", "S"},;   
								{ "98" ,"1203     " 	, "   " , "ESPETÁCULOS CIRCENSES." ,"S", "S"},;   
								{ "98" ,"1204     " 	, "   " , "PROGRAMAS DE AUDITÓRIO." ,"S", "S"},;   
								{ "98" ,"1205     " 	, "   " , "PARQUES DE DIVERSÕES, CENTROS DE LAZER E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1206     " 	, "   " , "BOATES, TAXI-DANCING E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1207     " 	, "   " , "SHOWS, BALLET, DANÇAS, DESFILES, BAILES, ÓPERAS, CONCERTOS, RECITAIS, FESTIVAIS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1208     " 	, "   " , "FEIRAS, EXPOSIÇÕES, CONGRESSOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1209     " 	, "   " , "BILHARES, BOLICHES E DIVERSÕES ELETRÔNICAS OU NÃO." ,"S", "S"},;   
								{ "98" ,"1210     " 	, "   " , "CORRIDAS E COMPETIÇÕES DE ANIMAIS." ,"S", "S"},;   
								{ "98" ,"1211     "  	, "   " , "COMPETIÇÕES ESPORTIVAS OU DE DESTREZA FÍSICA OU INTELECTUAL, COM OU SEM A PARTICIPAÇÃO DO ESPECTADOR." ,"S", "S"},;   
								{ "98" ,"1212     " 	, "   " , "EXECUÇÃO DE MÚSICA." ,"S", "S"},;   
								{ "98" ,"1213     " 	, "   " , "PRODUÇÃO, MEDIANTE OU SEM ENCOMENDA PRÉVIA, DE EVENTOS, ESPETÁCULOS, ENTREVISTAS, SHOWS, DANÇAS, DESFILES, TEATROS, CONCERTOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1214     " 	, "   " , "FORNECIMENTO DE MÚSICA PARA AMBIENTES FECHADOS OU NÃO, MEDIANTE TRANSMISSÃO POR QUALQUER PROCESSO." ,"S", "S"},;   
								{ "98" ,"1215     " 	, "   " , "DESFILES DE BLOCOS CARNAVALESCOS OU FOLCLÓRICOS, TRIOS ELÉTRICOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1216     " 	, "   " , "EXIBIÇÃO DE FILMES, ENTREVISTAS, MUSICAIS, ESPETÁCULOS, CONCERTOS, DESFILES, COMPETIÇÕES ESPORTIVAS, DE DESTREZA INTELECTUAL OU CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1217     " 	, "   " , "RECREAÇÃO E ANIMAÇÃO, INCLUSIVE EM FESTAS E EVENTOS DE QUALQUER NATUREZA." ,"S", "S"},;   
								{ "98" ,"1302     " 	, "   " , "FONOGRAFIA OU GRAVAÇÃO DE SONS, INCLUSIVE TRUCAGEM, DUBLAGEM, MIXAGEM E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1303     " 	, "   " , "FOTOGRAFIA E CINEMATOGRAFIA, INCLUSIVE REVELAÇÃO, AMPLIAÇÃO, CÓPIA, REPRODUÇÃO, TRUCAGEM E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1304     " 	, "   " , "REPROGRAFIA, MICROFILMAGEM E DIGITALIZAÇÃO." ,"S", "S"},;   
								{ "98" ,"1305     " 	, "   " , "COMPOSIÇÃO GRÁFICA, FOTOCOMPOSIÇÃO, CLICHERIA, ZINCOGRAFIA, LITOGRAFIA, FOTOLITOGRAFIA." ,"S", "S"},;   
								{ "98" ,"1401     " 	, "   " , "LUBRIFICAÇÃO, LIMPEZA, LUSTRAÇÃO, REVISÃO, RECARGA, CONSERTO, BLINDAGEM, MANUTENÇÃO DE MÁQUINAS, VEÍCULOS, ELEVADORES OU DE QUALQUER OBJETO." ,"S", "S"},;   
								{ "98" ,"1402     " 	, "   " , "ASSISTÊNCIA TÉCNICA." ,"S", "S"},;   
								{ "98" ,"1403     " 	, "   " , "RECONDICIONAMENTO DE MOTORES (EXCETO PEÇAS E PARTES EMPREGADAS, QUE FICAM SUJEITAS AO ICMS)." ,"S", "S"},;   
								{ "98" ,"1404     " 	, "   " , "RECAUCHUTAGEM OU REGENERAÇÃO DE PNEUS." ,"S", "S"},;   
								{ "98" ,"1405     " 	, "   " , "RESTAURAÇÃO, RECONDICIONAMENTO, BENEFICIAMENTO, LAVAGEM, SECAGEM, TINGIMENTO, GALVANOPLASTIA, ANODIZAÇÃO, CORTE, PLASTIFICAÇÃO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1406     " 	, "   " , "INSTALAÇÃO E MONTAGEM DE APARELHOS, INCLUSIVE MONTAGEM INDUSTRIAL, PRESTADOS AO USUÁRIO FINAL, EXCLUSIVAMENTE COM MATERIAL POR ELE FORNECIDO." ,"S", "S"},;   
								{ "98" ,"1407     " 	, "   " , "COLOCAÇÃO DE MOLDURAS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1408     " 	, "   " , "ENCADERNAÇÃO, GRAVAÇÃO E DOURAÇÃO DE LIVROS, REVISTAS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1409     " 	, "   " , "ALFAIATARIA E COSTURA, QUANDO O MATERIAL FOR FORNECIDO PELO USUÁRIO FINAL, EXCETO AVIAMENTO." ,"S", "S"},;   
								{ "98" ,"1410     " 	, "   " , "TINTURARIA E LAVANDERIA." ,"S", "S"},;   
								{ "98" ,"1411     " 	, "   " , "TAPEÇARIA E REFORMA DE ESTOFAMENTOS EM GERAL." ,"S", "S"},;   
								{ "98" ,"1412     " 	, "   " , "FUNILARIA E LANTERNAGEM." ,"S", "S"},;   
								{ "98" ,"1413     " 	, "   " , "CARPINTARIA E SERRALHERIA." ,"S", "S"},;   
								{ "98" ,"1501     " 	, "   " , "ADMINISTRAÇÃO DE FUNDOS QUAISQUER, DE CONSÓRCIO, DE CARTÃO DE CRÉDITO OU DÉBITO E CONGÊNERES, DE CARTEIRA DE CLIENTES E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1502     " 	, "   " , "ABERTURA DE CONTAS EM GERAL, INCLUSIVE CONTA-CORRENTE, CONTA DE INVESTIMENTOS E APLICAÇÃO E CADERNETA DE POUPANÇA, NO PAÍS E NO EXTERIOR." ,"S", "S"},;   
								{ "98" ,"1503     " 	, "   " , "LOCAÇÃO E MANUTENÇÃO DE COFRES PARTICULARES, DE TERMINAIS ELETRÔNICOS, DE TERMINAIS DE ATENDIMENTO E DE BENS E EQUIPAMENTOS EM GERAL." ,"S", "S"},;   
								{ "98" ,"1504     " 	, "   " , "FORNECIMENTO OU EMISSÃO DE ATESTADOS EM GERAL, INCLUSIVE ATESTADO DE IDONEIDADE, ATESTADO DE CAPACIDADE FINANCEIRA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1505     " 	, "   " , "CADASTRO, RENOVAÇÃO CADASTRAL E CONGÊNERES, INCLUSÃO OU EXCLUSÃO NO CADASTRO DE EMITENTES DE CHEQUES SEM FUNDOS CCF OU EM QUAISQUER OUTROS." ,"S", "S"},;   
								{ "98" ,"1506     " 	, "   " , "FORNECIMENTO DE DOCUMENTOS EM GERAL; ABONO DE FIRMAS; COLETA E ENTREGA DE VALORES; LICENCIAMENTO ELETRÔNICO DE VEÍCULOS; TRANSFERÊNCIA DE VEÍCULOS." ,"S", "S"},;   
								{ "98" ,"1507     " 	, "   " , "ATENDIMENTO E CONSULTA A CONTAS EM GERAL, POR QUALQUER MEIO OU PROCESSO, FORNECIMENTO DE SALDO, EXTRATO E DEMAIS INFORMAÇÕES RELATIVAS A CONTAS." ,"S", "S"},;   
								{ "98" ,"1508     " 	, "   " , "EMISSÃO, REEMISSÃO, ALTERAÇÃO, CESSÃO, SUBSTITUIÇÃO, CANCELAMENTO E REGISTRO DE CONTRATO DE CRÉDITO; ESTUDO, ANÁLISE DE OPERAÇÕES DE CRÉDITO." ,"S", "S"},;   
								{ "98" ,"1509     " 	, "   " , "LEASING DE QUAISQUER BENS, INCLUSIVE CESSÃO DE DIREITOS E OBRIGAÇÕES, ALTERAÇÃO DE CONTRATO, E DEMAIS SERVIÇOS RELACIONADOS AO LEASING." ,"S", "S"},;   
								{ "98" ,"1510     " 	, "   " , "SERVIÇOS RELACIONADOS A RECEBIMENTOS OU PAGAMENTOS EM GERAL, DE TÍTULOS QUAISQUER." ,"S", "S"},;   
								{ "98" ,"1511     " 	, "   " , "DEVOLUÇÃO DE TÍTULOS, PROTESTO DE TÍTULOS, SUSTAÇÃO DE PROTESTO, MANUTENÇÃO DE TÍTULOS, REAPRESENTAÇÃO DE TÍTULOS." ,"S", "S"},;   
								{ "98" ,"1512     " 	, "   " , "CUSTÓDIA EM GERAL, INCLUSIVE DE TÍTULOS E VALORES MOBILIÁRIOS." ,"S", "S"},;   
								{ "98" ,"1513     " 	, "   " , "SERVIÇOS RELACIONADOS A OPERAÇÕES DE CÂMBIO EM GERAL." ,"S", "S"},;   
								{ "98" ,"1514     " 	, "   " , "FORNECIMENTO, EMISSÃO, REEMISSÃO E MANUTENÇÃO DE CARTÃO MAGNÉTICO, CARTÃO DE CRÉDITO, CARTÃO DE DÉBITO, CARTÃO SALÁRIO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1515     " 	, "   " , "COMPENSAÇÃO DE CHEQUES E TÍTULOS QUAISQUER; SERVIÇOS RELACIONADOS A DEPÓSITO, INCLUSIVE DEPÓSITO IDENTIFICADO." ,"S", "S"},;   
								{ "98" ,"1516     " 	, "   " , "EMISSÃO, REEMISSÃO, LIQUIDAÇÃO, ALTERAÇÃO, CANCELAMENTO E BAIXA DE ORDENS DE PAGAMENTO, ORDENS DE CRÉDITO E SIMILARES." ,"S", "S"},;   
								{ "98" ,"1517     " 	, "   " , "EMISSÃO, FORNECIMENTO, DEVOLUÇÃO, SUSTAÇÃO, CANCELAMENTO E OPOSIÇÃO DE CHEQUES QUAISQUER, AVULSO OU POR TALÃO." ,"S", "S"},;   
								{ "98" ,"1518     " 	, "   " , "SERVIÇOS RELACIONADOS A CRÉDITO IMOBILIÁRIO, AVALIAÇÃO E VISTORIA DE IMÓVEL OU OBRA." ,"S", "S"},;   
								{ "98" ,"1601     " 	, "   " , "SERVIÇOS DE TRANSPORTE DE NATUREZA MUNICIPAL." ,"S", "S"},;   
								{ "98" ,"1701     " 	, "   " , "CONSULTORIA DE QUALQUER NATUREZA, NÃO CONTIDA EM OUTROS ITENS DESTA LISTA; ANÁLISE, PESQUISA, COMPILAÇÃO E FORNECIMENTO DE DADOS E INFORMAÇÕES." ,"S", "S"},;   
								{ "98" ,"1702     " 	, "   " , "DIGITAÇÃO, ESTENOGRAFIA, EXPEDIENTE, SECRETARIA EM GERAL, RESPOSTA AUDÍVEL, REDAÇÃO, EDIÇÃO, INTERPRETAÇÃO, REVISÃO, TRADUÇÃO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1703     " 	, "   " , "PLANEJAMENTO, COORDENAÇÃO, PROGRAMAÇÃO OU ORGANIZAÇÃO TÉCNICA, FINANCEIRA OU ADMINISTRATIVA." ,"S", "S"},;   
								{ "98" ,"1704     " 	, "   " , "RECRUTAMENTO, AGENCIAMENTO, SELEÇÃO E COLOCAÇÃO DE MÃO-DE-OBRA." ,"S", "S"},;   
								{ "98" ,"1705     " 	, "   " , "FORNECIMENTO DE MÃO-DE-OBRA, MESMO EM CARÁTER TEMPORÁRIO, INCLUSIVE DE EMPREGADOS, AVULSOS OU TEMPORÁRIOS, CONTRATADOS PELO PRESTADOR DE SERVIÇO." ,"S", "S"},;   
								{ "98" ,"1706     " 	, "   " , "PROPAGANDA E PUBLICIDADE, PLANEJAMENTO DE CAMPANHAS OU SISTEMAS DE PUBLICIDADE, ELABORAÇÃO DE DEMAIS MATERIAIS PUBLICITÁRIOS." ,"S", "S"},;   
								{ "98" ,"1708     " 	, "   " , "FRANQUIA (FRANCHISING)." ,"S", "S"},;   
								{ "98" ,"1709     " 	, "   " , "PERÍCIAS, LAUDOS, EXAMES TÉCNICOS E ANÁLISES TÉCNICAS." ,"S", "S"},;   
								{ "98" ,"1710     " 	, "   " , "PLANEJAMENTO, ORGANIZAÇÃO E ADMINISTRAÇÃO DE FEIRAS, EXPOSIÇÕES, CONGRESSOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1711     " 	, "   " , "ORGANIZAÇÃO DE FESTAS E RECEPÇÕES; BUFÊ (EXCETO O FORNECIMENTO DE ALIMENTAÇÃO E BEBIDAS, QUE FICA SUJEITO AO ICMS)." ,"S", "S"},;   
								{ "98" ,"1712     " 	, "   " , "ADMINISTRAÇÃO EM GERAL, INCLUSIVE DE BENS E NEGÓCIOS DE TERCEIROS." ,"S", "S"},;   
								{ "98" ,"1713     " 	, "   " , "LEILÃO E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1714     " 	, "   " , "ADVOCACIA." ,"S", "S"},;   
								{ "98" ,"1715     " 	, "   " , "ARBITRAGEM DE QUALQUER ESPÉCIE, INCLUSIVE JURÍDICA." ,"S", "S"},;   
								{ "98" ,"1716     " 	, "   " , "AUDITORIA." ,"S", "S"},;   
								{ "98" ,"1717     " 	, "   " , "ANÁLISE DE ORGANIZAÇÃO E MÉTODOS." ,"S", "S"},;   
								{ "98" ,"1718     " 	, "   " , "ATUÁRIA E CÁLCULOS TÉCNICOS DE QUALQUER NATUREZA." ,"S", "S"},;   
								{ "98" ,"1719     " 	, "   " , "CONTABILIDADE, INCLUSIVE SERVIÇOS TÉCNICOS E AUXILIARES." ,"S", "S"},;   
								{ "98" ,"1720     " 	, "   " , "CONSULTORIA E ASSESSORIA ECONÔMICA OU FINANCEIRA." ,"S", "S"},;   
								{ "98" ,"1721     " 	, "   " , "ESTATÍSTICA." ,"S", "S"},;   
								{ "98" ,"1722     " 	, "   " , "COBRANÇA EM GERAL." ,"S", "S"},;   
								{ "98" ,"1723     " 	, "   " , "ASSESSORIA, ANÁLISE, CONSULTA, CADASTRO, GERENCIAMENTO DE INFORMAÇÕES, ADMINISTRAÇÃO DE CONTAS A RECEBER OU A PAGAR, RELACIONADOS A FACTORING." ,"S", "S"},;   
								{ "98" ,"1724     " 	, "   " , "APRESENTAÇÃO DE PALESTRAS, CONFERÊNCIAS, SEMINÁRIOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1801     " 	, "   " , "SERVIÇOS DE REGULAÇÃO DE SINISTROS VINCULADOS A CONTRATOS DE SEGUROS; AVALIAÇÃO DE RISCOS PARA COBERTURA DE CONTRATOS DE SEGUROS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"1901     " 	, "   " , "SERVIÇOS DE DISTRIBUIÇÃO E VENDA DE BILHETES E DEMAIS PRODUTOS DE LOTERIA, BINGOS, CARTÕES, PULES OU CUPONS DE APOSTAS, SORTEIOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"2001     " 	, "   " , "SERVIÇOS PORTUÁRIOS, FERROPORTUÁRIOS, SERVIÇOS DE PRATICAGEM, CAPATAZIA, ARMAZENAGEM DE QUALQUER NATUREZA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"2002     " 	, "   " , "SERVIÇOS AEROPORTUÁRIOS, UTILIZAÇÃO DE AEROPORTO, ARMAZENAGEM DE QUALQUER NATUREZA, CAPATAZIA,  SERVIÇOS ACESSÓRIOS, LOGÍSTICA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"2003     " 	, "   " , "SERVIÇOS DE TERMINAIS RODOVIÁRIOS, FERROVIÁRIOS, METROVIÁRIOS, LOGÍSTICA E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"2101     " 	, "   " , "SERVIÇOS DE REGISTROS PÚBLICOS, CARTORÁRIOS E NOTARIAIS." ,"S", "S"},;   
								{ "98" ,"2201     " 	, "   " , "SERVIÇOS DE EXPLORAÇÃO DE RODOVIA MEDIANTE COBRANÇA DE PREÇO OU PEDÁGIO DOS USUÁRIOS. " ,"S", "S"},;   
								{ "98" ,"2301     " 	, "   " , "SERVIÇOS DE PROGRAMAÇÃO E COMUNICAÇÃO VISUAL, DESENHO INDUSTRIAL E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"2401     " 	, "   " , "SERVIÇOS DE CHAVEIROS, CONFECÇÃO DE CARIMBOS, PLACAS, SINALIZAÇÃO VISUAL, BANNERS, ADESIVOS E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"2501     " 	, "   " , "FUNERAIS, INCLUSIVE FORNECIMENTO DE CAIXÃO; ALUGUEL DE CAPELA; TRANSPORTE DO CORPO CADAVÉRICO; FORNECIMENTO DE FLORES E OUTROS PARAMENTOS." ,"S", "S"},;   
								{ "98" ,"2502     " 	, "   " , "CREMAÇÃO DE CORPOS E PARTES DE CORPOS CADAVÉRICOS." ,"S", "S"},;   
								{ "98" ,"2503     " 	, "   " , "PLANOS OU CONVÊNIO FUNERÁRIOS." ,"S", "S"},;   
								{ "98" ,"2504     " 	, "   " , "MANUTENÇÃO E CONSERVAÇÃO DE JAZIGOS E CEMITÉRIOS." ,"S", "S"},;   
								{ "98" ,"2601     " 	, "   " , "SERVIÇOS DE COLETA, REMESSA OU ENTREGA DE CORRESPONDÊNCIAS, DOCUMENTOS, OBJETOS, BENS OU VALORES; COURRIER E CONGÊNERES." ,"S", "S"},;
								{ "98" ,"2701     " 	, "   " , "SERVIÇOS DE ASSISTÊNCIA SOCIAL." ,"S", "S"},;   
								{ "98" ,"2801     " 	, "   " , "SERVIÇOS DE AVALIAÇÃO DE BENS E SERVIÇOS DE QUALQUER NATUREZA." ,"S", "S"},;   
								{ "98" ,"2901     " 	, "   " , "SERVIÇOS DE BIBLIOTECONOMIA." ,"S", "S"},;   
								{ "98" ,"3001     " 	, "   " , "SERVIÇOS DE BIOLOGIA, BIOTECNOLOGIA E QUÍMICA." ,"S", "S"},;   
								{ "98" ,"3101     " 	, "   " , "SERVIÇOS TÉCNICOS EM EDIFICAÇÕES, ELETRÔNICA, ELETROTÉCNICA, MECÂNICA, TELECOMUNICAÇÕES E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"3201     " 	, "   " , "SERVIÇOS DE DESENHOS TÉCNICOS." ,"S", "S"},;   
								{ "98" ,"3301     " 	, "   " , "SERVIÇOS DE DESEMBARAÇO ADUANEIRO, COMISSÁRIOS, DESPACHANTES E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"3401     " 	, "   " , "SERVIÇOS DE INVESTIGAÇÕES PARTICULARES, DETETIVES E CONGÊNERES." ,"S", "S"},;   
								{ "98" ,"3501     " 	, "   " , "SERVIÇOS DE REPORTAGEM, ASSESSORIA DE IMPRENSA, JORNALISMO E RELAÇÕES PÚBLICAS." ,"S", "S"},;   
								{ "98" ,"3601     " 	, "   " , "SERVIÇOS DE METEOROLOGIA." ,"S", "S"},;   
								{ "98" ,"3701     " 	, "   " , "SERVIÇOS DE ARTISTAS, ATLETAS, MODELOS E MANEQUINS." ,"S", "S"},;   
								{ "98" ,"3801     " 	, "   " , "SERVIÇOS DE MUSEOLOGIA." ,"S", "S"},;   
								{ "98" ,"3901     " 	, "   " , "SERVIÇOS DE OURIVESARIA E LAPIDAÇÃO (QUANDO O MATERIAL FOR FORNECIDO PELO TOMADOR DO SERVIÇO)." ,"S", "S"},;   
								{ "98" ,"4001     " 	, "   " , "OBRAS DE ARTE SOB ENCOMENDA." ,"S", "S"},;   
								{ "99" ,"01       " 	, "   " , "OPERACAO TRIBUTAVEL (BASE DE CALCULO = VALOR DA OPERACAO ALIQUOTA NORMAL (CUMULATIVO/NAO CUMULATIVO))" ,"S", "N"},;
								{ "99" ,"02       " 	, "   " , "OPERACAO TRIBUTAVEL (BASE DE CALCULO = VALOR DA OPERACAO (ALIQUOTA DIFERENCIADA))","S", "N" },;
								{ "99" ,"03       " 	, "   " , "OPERACAO TRIBUTAVEL (BASE DE CALCULO = QUANTIDADE VENDIDA X ALIQUOTA POR UNIDADE DE PRODUTO)" ,"S", "N"},;
								{ "99" ,"04       " 	, "   " , "OPERACAO TRIBUTAVEL (TRIBUTACAO MONOFASICA (ALIQUOTA ZERO))" ,"S", "N"},;
								{ "99" ,"06       " 	, "   " , "OPERACAO TRIBUTAVEL (ALIQUOTA ZERO)" ,"S", "N"},;
								{ "99" ,"07       " 	, "   " , "OPERACAO ISENTA DA CONTRIBUICAO" ,"S", "N"},;
								{ "99" ,"08       " 	, "   " , "OPERACAO SEM INCIDENCIA DA CONTRIBUICAO" ,"S", "N"},;
								{ "99" ,"09       " 	, "   " , "OPERACAO COM SUSPENSAO DA CONTRIBUICAO" ,"S", "N"},;
								{ "99" ,"49       " 	, "   " , "OUTRAS OPERACOES DE SAIDA" ,"S", "N"},;
								{ "99" ,"50       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA EXCLUSIVAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO" ,"S", "N"},;
								{ "99" ,"51       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA EXCLUSIVAMENTE A RECEITA NAO TRIBUTADA NO MERCADO INTERNO" ,"S", "N"},;
								{ "99" ,"52       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA EXCLUSIVAMENTE A RECEITA DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"53       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA A RECEITAS TRIBUTADAS E NAO-TRIBUTADAS NO MERCADO INTERNO" ,"S", "N"},;
								{ "99" ,"54       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA A RECEITAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"55       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA A RECEITAS NAO-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"56       " 	, "   " , "OPERACAO COM DIREITO A CREDITO - VINCULADA A RECEITAS TRIBUTADAS E NAO-TRIBUTADAS NO MERCADO INTERNO,E DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"60       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA EXCLUSIVAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO" ,"S", "N"},;
								{ "99" ,"61       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA EXCLUSIVAMENTE A RECEITA NÃO-TRIBUTADA NO MERCADO INTERNO" ,"S", "N"},;
								{ "99" ,"62       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA EXCLUSIVAMENTE A RECEITA DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"63       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA A RECEITAS TRIBUTADAS E NAO-TRIBUTADAS NO MERCADO INTERNO" ,"S", "N"},;
								{ "99" ,"64       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA A RECEITAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"65       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA A RECEITAS NAO-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"66       " 	, "   " , "CREDITO PRESUMIDO - OPERACAO DE AQUISICAO VINCULADA A RECEITAS TRIBUTADAS E NAO-TRIBUTADAS NO MERCADO INTERNO, E DE EXPORTACAO" ,"S", "N"},;
								{ "99" ,"67       " 	, "   " , "CREDITO PRESUMIDO - OUTRAS OPERACAES" ,"S", "N"},;
								{ "99" ,"70       " 	, "   " , "OPERACAO DE AQUISICAO SEM DIREITO A CREDITO" ,"S", "N"},;
								{ "99" ,"71       " 	, "   " , "OPERACAO DE AQUISICAO COM ISENCAO" ,"S", "N"},;
								{ "99" ,"72       " 	, "   " , "OPERACAO DE AQUISICAO COM SUSPENSAO" ,"S", "N"},;
								{ "99" ,"73       " 	, "   " , "OPERACAO DE AQUISICAO A ALIQUOTA ZERO" ,"S", "N"},;
								{ "99" ,"74       " 	, "   " , "OPERACAO DE AQUISICAO SEM INCIDENCIA DA CONTRIBUICAO" ,"S", "N"},;																																																																								
								{ "99" ,"75       " 	, "   " , "OPERACAO DE AQUISICAO POR SUBSTITUICAO TRIBUTARIA" ,"S", "N"},;	
								{ "99" ,"98       " 	, "   " , "OUTRAS OPERACOES DE ENTRADA" ,"S", "N"},;	                                                                                                                   	                                                                                                                       	
								{ "99" ,"99       " 	, "   " , "OUTRAS OPERACOES" ,"S", "N"},;
								{ "DJ" , "01" , "" , "VENDA DE MERCADORIA" , "S" , "S"},;
								{ "DJ" , "02" , "" , "SIMPLES REMESSA DE MATERIAL" , "S" , "S"},;
								{ "DJ" , "03" , "" , "VENDA PARA CONSUMIDOR FINAL" , "S" , "S"},;
								{ "DJ" , "04" , "" , "BONIFICACAO" , "S" , "S"},;
								{ "DJ" , "05" , "" , "TRANSFERENCIA DE IMPOSTO - VENDA" , "S" , "S"},;
								{ "DJ" , "06" , "" , "CONSIGNACAO MERCANTIL" , "S" , "S"},;
								{ "DJ" , "07" , "" , "PRESTACAO DE SERVICO" , "S" , "S"},;
								{ "DJ" , "1" , "" , "*USO RESERVADO DISTRIBUTION*" , "S" , "S"},;
								{ "DJ" , "2" , "" , "FATURADA" , "S" , "S"},;
								{ "DJ" , "3" , "" , "NOTA ASSINADA" , "S" , "S"},;
								{ "DJ" , "4" , "" , "CORTESIA" , "S" , "S"},;
								{ "DJ" , "5" , "" , "SIMPLES REMESSA" , "S" , "S"},;
								{ "DJ" , "51" , "" , "AQUISICAO DE MERCADORIA" , "S" , "S"},;
								{ "DJ" , "52" , "" , "RETORNO DE SIMPLES REMESSA DE MATERIAL" , "S" , "S"},;
								{ "DJ" , "53" , "" , "AQUISICAO DE CONSUMIDOR FINAL" , "S" , "S"},;
								{ "DJ" , "54" , "" , "DEVOLUCAO DE BONIFICACAO" , "S" , "S"},;
								{ "DJ" , "55" , "" , "TRANSFERENCIA DE IMPOSTO - AQUISICAO" , "S" , "S"},;
								{ "DJ" , "56" , "" , "RETORNO DE CONSIGNACAO MERCANTIL" , "S" , "S"},;
								{ "DJ" , "6" , "" , "TROCA" , "S" , "S"},;
								{ "DJ" , "7" , "" , "GRATIS" , "S" , "S"},;
								{ "DJ" , "8" , "" , "EMPRESTIMOS" , "S" , "S"},;
								{ "DJ" , "9" , "" , "CONSIGNACAO" , "S" , "S"},;
								{ "DJ" , "A" , "" , "REMESSA PARA CONSERTO" , "S" , "S"},;
								{ "DJ" , "B" , "" , "COMODATO" , "S" , "S"},;
								{ "DJ" , "C" , "" , "RETORNO DE EMPRESTIMO" , "S" , "S"},;
								{ "DJ" , "D" , "" , "CONSUMO INTERNO" , "S" , "S"},;
								{ "DJ" , "F" , "" , "TRANSFERENCIA DE PRODUTOS" , "S" , "S"},;
								{ "DJ" , "G" , "" , "DEVOLUCAO DE CONSIGNACAO" , "S" , "S"},;
								{ "DJ" , "H" , "" , "ACERTOS" , "S" , "S"},;
								{ "DJ" , "L" , "" , "REM. P/VENDA FORA ESTABELECIMENTO" , "S" , "S"},;
								{ "DJ" , "M" , "" , "VENDA EFETUADA FORA DA ESTABELECIMENTO" , "S" , "S"},;
								{ "DJ" , "O" , "" , "OUTROS" , "S" , "S"},;
								{ "DJ" , "Q" , "" , "PARA IDENTIFICACAO AS QUEBRAS" , "S" , "S"},;
								{ "DJ" , "R" , "" , "REMESSA GRATIS" , "S" , "S"},;
								{ "DJ" , "T1" , "" , "ICMS Normal" , "S" , "S"},;
								{ "DJ" , "T2" , "" , "Isento" , "S" , "S"},;
								{ "DJ" , "T3" , "" , "Substituicao Tributaria" , "S" , "S"},;
								{ "DJ" , "T4" , "" , "ISS" , "S" , "S"},;
								{ "DJ" , "U" , "" , "PARA IDENIFICACAO DE VENDAS FUTURAS" , "S" , "S"},;
								{ "DJ" , "V" , "" , "PARA IDENTIFICACAO DE ENTREGAS FUTURAS" , "S" , "S"},;
								{ "DJ" , "W" , "" , "REM. PROMOCIONAL" , "S" , "S"}}
                                                                           
nARegs := Len( aRegs )

SX5->(dbSetOrder(1))

If SmExistVer( "20110311" )
	FOR nI := 1 TO nARegs
		IF !SX5->(dbSeek(xFilial("SX5")+aRegs[nI][1]+SubStr(aRegs[nI][2],1,5)+aRegs[nI][3]))
			If !SX5->(dbSeek(xFilial("SX5")+aRegs[nI][1]+aRegs[nI][2]+aRegs[nI][3]))
				RecLock('SX5',.T.)
				SX5->X5_FILIAL	:= xFilial("SX5")
				SX5->X5_TABELA	:= aRegs[nI][1]
				SX5->X5_CHAVE	:= aRegs[nI][2]
				SX5->X5_ITEM	:= aRegs[nI][3]
				SX5->X5_DESCRI	:= aRegs[nI][4]  
				If Type("SX5->X5_TIPO") <> "U"
					SX5->X5_TIPO	:= aRegs[nI][5]
					SX5->X5_LIBINC	:= aRegs[nI][6]				
				EndIf
				MsUnlock()
			EndIf
		ENDIF
	NEXT nI		
EndIf
Return .T.
            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ ChkRem     º Autor ³Fernando Machima º Data ³  12/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Altera a nomenclatura do remito de acordo com o pais      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   ³ ChkRem(nTipo)             							      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   ³ Nome do remito de acordo com pais                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ SMALLERP                         						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkRem(nTipo)

Local cNome   := STR0081   //"Remito"									   

If CheckSDic()  //Verifica se o dicionario foi carregado
   If nTipo == 1  
      cNome  := FieldDIC("D2_REMITO",SD_FTITLE,"SD2")
   ElseIf nTipo == 2   //Devolucao
      cNome  := STR0082+FieldDIC("D2_REMITO",SD_FTITLE,"SD2")   //"Devolucao "									      
   ElseIf nTipo == 3   //Rel. Remito Entrada
      cNome  := STR0099+FieldDIC("D1_REMITO",SD_FTITLE,"SD1")+STR0100
   ElseIf nTipo == 4   //Rel. Remito Saida
      cNome  := STR0099+FieldDIC("D2_REMITO",SD_FTITLE,"SD2")+STR0101      
   ElseIf nTipo == 5   //Impressao de Remito
      cNome  := STR0113+FieldDIC("D2_REMITO",SD_FTITLE,"SD2")
   EndIf   
EndIf

Return cNome

Function GetAccessList()

If aAcessos == Nil
	aAcessos := {}
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		Aadd(aAcessos,{001, STR0149, "S"})	//"Alterar Data-base"
		Aadd(aAcessos,{002, "Controle de Crédito", "N"})	//"Controle de Crédito"
		Aadd(aAcessos,{003, "Visualiza Indicadores de Gestão", "N"})	//"Apresenta Painel"
		Aadd(aAcessos,{004, "Visualiza Transações Programadas", "N"})	//"Apresenta Transacoes"	
		Aadd(aAcessos,{005, "Liberação de Orçamento", "N"})	//"Liberação de Orçamento"
		Aadd(aAcessos,{006, "Liberação de Pedido de Compra", "N"})
		Aadd(aAcessos,{007, "Liberação de Contas a Pagar", "N"})
		Aadd(aAcessos,{008, "Altera Lançamento Contábil", "N"})
		Aadd(aAcessos,{009, "Ordem de Serviço Full", "N"})
		Aadd(aAcessos,{010, "Inclui Ordem de serviço", "N"})
		Aadd(aAcessos,{011, "Altera Ordem de serviço", "N"})
		Aadd(aAcessos,{012, "Exclui Ordem de serviço", "N"})
		Aadd(aAcessos,{013, "Inclui Apontamentos", "N"})
		Aadd(aAcessos,{014, "Exclui Apontamentos", "N"})
		Aadd(aAcessos,{015, "Faturar Pedido de Venda", "S"})
		Aadd(aAcessos,{016, "Limite Máximo de Desconto", "N"})//"Limite m´ximo de Desconto	
		Aadd(aAcessos,{017, "Liberação de Pedido de Vendas", "S"})
	Else
		AcsList_()
	EndIf
EndIf
Return aAcessos

Static Function AcsList_()
	Aadd(aAcessos,{.T.,STR0149})	//"Alterar Data-base"
  	If FindFunction("FWGetProduct") .And. !(FWGetProduct() $ "RM|UO")
    	Aadd(aAcessos,{.T.,STR0168})	//"Alterar Cadastros"
    EndIf
	Aadd(aAcessos,{.F.,"Controle de Crédito"})	//"Controle de Crédito"
	Aadd(aAcessos,{.F.,"Visualiza Indicadores de Gestão"})	//"Apresenta Painel"
	Aadd(aAcessos,{.F.,"Visualiza Transações Programadas"})	//"Apresenta Transacoes"	
	Aadd(aAcessos,{.T.,"Liberação de Orçamento"})	//"Liberação de Orçamento"
	Aadd(aAcessos,{.F.,"Liberação de Pedido de Compra"})
	Aadd(aAcessos,{.F.,"Liberação de Contas a Pagar"})
	Aadd(aAcessos,{.F.,"Altera Lançamento Contábil"})
	Aadd(aAcessos,{.F.,"Ordem de Serviço Full"})
	Aadd(aAcessos,{.F.,"Inclui Ordem de serviço"})
	Aadd(aAcessos,{.F.,"Altera Ordem de serviço"})
	Aadd(aAcessos,{.F.,"Exclui Ordem de serviço"})
	Aadd(aAcessos,{.F.,"Inclui Apontamentos"})
	Aadd(aAcessos,{.F.,"Exclui Apontamentos"})
	Aadd(aAcessos,{.T.,"Faturar Pedido de Venda"})
	Aadd(aAcessos,{.F.,"Limite Máximo de Desconto"})//"Limite m´ximo de Desconto	
	Aadd(aAcessos,{.T.,"Liberação de Pedido de Vendas"})
Return aAcessos

Function VerSenha(nOper)

If nOper > 0
	Return Subs(cAcesso,nOper,1) == "S"
Else
	Return .F.
EndIf

Static aModName := {}

Function RetModName()

If Len(aModName) == 0
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		Aadd(aModName,{1, "CAD", "Cadastro", .T., "", 0, "", 1, .T., "010"})	//"FIRST"
		Aadd(aModName,{2, "COM", STR0014, .T., "", 0, "", 1, .T., "020"})	//"Compras"
		Aadd(aModName,{3, "EST", STR0026, .T., "", 0, "", 1, .T., "030"})	//"Estoque"
		Aadd(aModName,{4, "FAT", STR0038, .T., "", 0, "", 1, .T., "040"})	//"Faturamento"
		Aadd(aModName,{5, "FIN", STR0039, .T., "", 0, "", 1, .T., "050"})	//"Financeiro"
		Aadd(aModName,{6, "TOOLS", STR0146, .T., "", 0, "", 1, .T., "060"})	//"Ferramentas"
		Aadd(aModName,{7, "MSER1", "Meu Fly01", .T., "", 0, "", 1, .T., "065"})	//"Meu Fly01"
		Aadd(aModName,{8, "MISCE", "Miscelânea", .T., "", 0, "", 1, .T., "070"})	//"Miscelânea"
	Else
		Aadd(aModName,{"COM",STR0014})	//"Compras"
		Aadd(aModName,{"EST",STR0026})	//"Estoque"
		Aadd(aModName,{"FAT",STR0038})	//"Faturamento"
		Aadd(aModName,{"FIN",STR0039})	//"Financeiro"
		Aadd(aModName,{"TOOLS",STR0146})	//"Ferramentas"
	EndIf
EndIf

Return aModName

Function SmRetMods(cKey, nIndex)
Local aMName := RetModName()
Local aMenus := {}
Local nI

Default nIndex := 2
cKey := Upper(Alltrim(cKey))

If nIndex == 2
	If Right(cKey, 4) == ".XNU"
		cKey := Left(cKey, Len(cKey) - 4)
	EndIf
EndIf

nI := aScan(aMName, {|aLine| aLine[nIndex] == cKey})

If nI > 0
	aAdd(aMenus, {aMName[nI, 10], aMName[nI, 2], aMName[nI, 1], aMName[nI, 3]})
EndIf

Return aMenus

Function GetMainMenu()
Return __aMainMenu

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Numautp  ³ Autor ³Wilson Jorge Tedokon   ³ Data ³ 14-01-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o valor do parametro MV_NUMAUTP - S/N               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Numautp()
Local cRet       := "S"
Local aArea

If !SmExistVer( "20150523" )
	Processa({|| SmAuxChkVer({"SA1"},"20150523")},"Processando atualizações")
EndIf

aArea := SA1->( GetArea() )

DbSelectArea("SA1")

If RecCount() > 0
	cRet := "N" 
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} OpenChat
Abre uma tela do browser padrão com o chat.

@author Jefferson Dias
@since 31/01/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Function OpenChat()
Local url := "http://suporte.fly01.com.br/chat/index.html?name=" + Trim(cUsuario()) + "&email=&product=Fly01 Manufatura" 
ShellExecute("open", url,"","",SW_SHOWNORMAL)
Return

/*/{Protheus.doc} SmRmtAsist
Abre uma tela para iniciar sessão remota

@author thiago.santos
@since 03/10/2014
@version 1.0
/*/
Function SmRmtAsist(lPanel)
Local cUrl := "https://secure.logmeinrescue.com/customer/code.aspx"
Local oPanel
Default lPanel := .T.

If lPanel
	oPanel := SmPanelUtil():New("Assistência remota")

oPanel:AddLayerC("BROWSER", 100)
	oPanel:AddIBrowser("IBROWSER", "BROWSER", cUrl)
OPanel:Activate()
Else
	ShellExecute("open", cUrl, "", "", SW_SHOWNORMAL)
EndIf

Return

Function SMIMPNFFAT()

Return U_IMPRNF()

Function Smtstpdv()
Local lIntPDV    := SmPDV()
Local oLoggerPDV := Logger():New()

DbSelectArea("SB2") 
dbSetOrder(1)      		
cFilter:=	"B2_FILIAL=='"+xFilial("SB2")+"'"
SB2->( dbSetFilter({|| &cFilter },cFilter)  ) 
SB2->( dbGoTop() )

Do While SB2->( !Eof() ) .And. lIntPDV
	If SB2->B2_LOCAL == Posicione("SB1",1,SB2->B2_CODPROD,"B1_LOCAL")
		cIntegra := Posicione("SB1",1,SB2->B2_CODPROD,"B1_IPDV")
	Else
		cIntegra := ""
	EndIf
	
	If !Empty(cIntegra) .Or. cIntegra == "1"
		RecLock("SB2")
		SB2->B2_MSEXP := ""
		SB2->B2_QESTINT := 0
		SB2->(MsUnLock())
	EndIf
	
	dbSkip()
EndDo

SmMsgRun(, {|| SmIntegEst(,, .F., @oLoggerPDV) }, "Por favor aguarde. O envio do estoque está sendo executado...")

If !oLoggerPDV:IsEmpty()
	oLoggerPDV:Show()
	oLoggerPDV:Finalize()
EndIf

Return

Function SmIsSaaS()

Return (AllTrim(GetPvProfString("Environment","SCOPE","",GetADV97())) == "TOTVS_SAAS")


/*/{Protheus.doc} UrlMshpFIRST
Retorna qual URL a busca do MASHUP deve utilizar

@author mateus.barbosa
@since 10/05/2016
@version 1.0
/*/
Function UrlMshpFIRST()

Return GetMV("MV_URLMSHP")

/*/{Protheus.doc} SmObgCgc
Usado na criação do Parâmetro MV_OBRICGC para definir se o valor inicial será 1(Sim) ou 2(Não)

@author paulo.barbosa
@since 23/06/2016
@version 1.0
/*/
Function SmObgCgc()
//Para ambientes do Saúde, o valor padrão deve ser "2"
Return IIF(SmRamoAtiv() == "003", "2", "1")

/*/{Protheus.doc} SmDefSpec
Usado na criação do Parâmetro MV_DEFSPEC para definir se o valor inicial será SPED ou RPS

@author paulo.barbosa
@since 23/06/2016
@version 1.0
/*/
Function SmDefSpec()
//Para ambientes do Saúde, o valor padrão deve ser "RPS"
Return IIF(SmRamoAtiv() == "003", "RPS", "SPED")

/*/{Protheus.doc} SmFormaPG
Usado na criação do Parâmetro MV_FORMAPG para definir se o valor inicial 0 ou 2

@author paulo.barbosa
@since 23/06/2016
@version 1.0
/*/
Function SmFormaPG()
//Para ambientes do Saúde, o valor padrão deve ser "RPS"
Return IIF(SmRamoAtiv() == "003", 2, 0)