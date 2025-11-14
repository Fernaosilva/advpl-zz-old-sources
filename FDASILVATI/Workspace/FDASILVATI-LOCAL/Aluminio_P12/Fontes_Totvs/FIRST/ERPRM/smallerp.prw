#INCLUDE "smallerp.ch"
#include "protheus.ch"
#include "sdmenu.ch"
#include "sdic.ch"

Static __oMainApp
Static __aMainMenu := {}
Static aAcessos
Static cAcesso := ""

//----------------------------------------

Function First(cUser,cPassword)
Return SmallErp(cUser,cPassword)

//----------------------------------------

Function SmallERP(cUser,cPassword)

Public dDataBase := DATE()
Public cPaisLoc  := GetSmlString("PAISLOC","BRA")
Public cAliasEsp := GetAliasEsp()   //Variável Pública que conterá todas as tabelas específicas do First
									//Usado na função xFilial - por Daniel Matos em 06/06/08
									
//If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" - comentado (Daniel M.) - Unificacao 
	__xchghcons({{"Protheus 8","First"},{"Protheus","First"},{"Microsiga","First"}})
//EndIf

SetSmallEnv()
LoadMenu(.T.)

__oMainApp := SApplication():New()
__oMainApp:bValid := {|| Final(,,.T.)}
__oMainApp:bKillApp := {|| Final()}
__oMainApp:bInit  := {|| Processa({|| MainInit()},STR0167) }
__oMainApp:SetMenu(__aMainMenu)
__oMainApp:Activate(cUser,cPassword)

Return

//----------------------------------------

Function MainInit()
Local lIni400
Local dData //projeto BSB - descomentado (Daniel M.) - Unificacao 
Local cDirBSB, cDirA, cDirB, cDirC //projeto BSB - descomentado (Daniel M.) - Unificacao

If cPaisLoc <> "BRA"
	ProcRegua(19)
Else
	ProcRegua(16)
EndIf

IncProc(STR0154)  //"Efetuando conexao com o servidor"
Connect() 									   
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
IncProc()
ChkSAC()
IncProc()
ChkSAH()
IncProc()
ChkSA8()

IncProc()
SMCNAB()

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
If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" //inserido (Daniel M.) - Unificacao 
	ChkSmallLic()     // Apenas para testar o arquivo de licenças do cliente
Else
	If !ChkSmallLic(.T.)
		ChkSmallLic()
	EndIf 
EndIf

//IncProc(STR0157)  //"Inicializando configurações do sistema"
//SMIniCFG(.F.)

dbSelecTArea("SX6")
lIni400 := GetMv("MV_INIINDC") == "1"


If FindFunction("FWGetProduct") .And. FWGetProduct() <> "RM" //inserido (Daniel M.) - Unificacao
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

If Substr(PswRet()[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() == "RM",4,5),1) == "S"
	M040CHECK() // Transacoes programadas
EndIf

DbCloseAll()
Disconnect()

aInfMnu := PswRet()

// Colocada verificacao temporaria "hard code" para liberar acesso ao Administrador 

If LEN(aInfMnu) > 2 .And. ( !Empty( Ascan( aInfMnu[4], "FIN" ) ) .Or. aInfMnu[1] == "000000" )  
	If lIni400 .And. Substr(PswRet()[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() == "RM",3,4),1) == "S"
		__oMainApp:Execute("Indicadores de Gestão","SM1M400") 
	EndIf
EndIf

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
Return __oMainApp:dDataBase

//----------------------------------------

Function cUsuario()
Return __oMainApp:cUser

//----------------------------------------

Function GetMainApp()
Return __oMainApp

//----------------------------------------

Function FunName()
Return __oMainApp:cFunName

//----------------------------------------

Function SetFunName(cFunName)
Local cFunOld := __oMainApp:cFunName

__oMainApp:cFunName := cFunName
Return cFunOld 

//----------------------------------------

Function Abertura()

ValPsw(.F.)
LoadMenu() 
Connect()
OpenData()

SET KEY VK_F1 TO HelProg()
Return

//----------------------------------------

Function ValPsw(lMainThread)
Local lValPsw := .F.
Local cExec
Local lMsg

DEFAULT lMainThread := .T.

PswOrder(2)
If PswSeek(__oMainApp:cUser) .and. PswName(__oMainApp:cPassword)
	__oMainApp:cUserID := PswRet()[1]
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

//----------------------------------------

Function LoadMenu(lMain)
Local ni,nj
Local aInfo
Local aNewMnu := {}
Local aDocs
Local nRemoteType := GetRemoteType()	//-1 = sem remote/ 0 = delphi/ 1 = QT windows/ 2 = QT Linux
Local aUsrAcs
Local lIsRm := (FindFunction("FWGetProduct") .And. FWGetProduct() == "RM")

DEFAULT lMain := .F.

If lMain

	aDocs := APDirDocs()
			
		SDMENU __aMainMenu
		
			SDMENUITEM STR0001 ID "010" //"Cadastros"
			SDMENU
				SDMENUITEM STR0002 ID "010010"	LOCKED ACTION "SM1A010" //"Pessoas"
				SDMENUITEM STR0003 ID "010020"	LOCKED ACTION "SM1A040" //"Endereços Alternativos"
				SDMENUITEM STR0004 ID "010030" 	LOCKED ACTION "SM1A020" //"Bancos"
				SDMENUITEM STR0200 ID "010040"	LOCKED ACTION "SM1A190" //"Convenio Bco-Empresa"
				SDMENUITEM STR0005 ID "010050"	LOCKED ACTION "SM1A030" //"Categorias Financeiras"
				SDMENUITEM STR0120 ID "010060"  LOCKED ACTION "SM1A090" //"Exercicios"
				SDMENUITEM STR0006 ID "010070"	LOCKED ACTION "SM1A050" //"Moedas"
				SDMENUITEM STR0007 ID "010080"	LOCKED ACTION "SM1A060" //"Feriados"
				SDMENUITEM STR0163 ID "010090"	LOCKED ACTION "SM1A170" //"Regioes"						
				SDMENUITEM STR0166 ID "010100"	LOCKED ACTION "SM1A180" //"Ramo de Atividade"
		      	SDMENUITEM STR0008 ID "010110"	LOCKED ACTION "SM2A030" //"Unidades Medida"  
		      	SDMENUITEM STR0169 ID "010120"	LOCKED ACTION "SM2A110" //"Armazéns"
		      	SDMENUITEM STR0009 ID "010130"	LOCKED ACTION "SM2A020" //"Grupo de Produtos"
		      	SDMENUITEM STR0010 ID "010140"	LOCKED ACTION "SM2A010" //"Produtos"
				SDMENUITEM STR0011 ID "010150"	LOCKED ACTION "SM2A040" //"Condição de Pagamento"
				SDMENUITEM STR0012 ID "010160"	LOCKED ACTION "SM2A050" PAISLOC "BRA"  //"Tipos de Entrada/Saida"
				SDMENUITEM STR0012 ID "010170"	LOCKED ACTION "SM2A051" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Tipos de Entrada/Saida"		
				SDMENUITEM STR0013 ID "010180"	LOCKED ACTION "SM2A060" //"CFOP"
				SDMENUITEM STR0068 ID "010200"	LOCKED ACTION "SM2A070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impostos"				
				SDMENUITEM STR0076 ID "010210"	LOCKED ACTION "SM2A080" PAISLOC "ARG" //"Ret. Percep. Imposto"
				SDMENUITEM STR0077 ID "010220"	LOCKED ACTION "SM2A081" PAISLOC "MEX/URU" //"Excecao Fiscal"   
				SDMENUITEM STR0098 ID "010230"	LOCKED ACTION "SM2A084" PAISLOC "PAR" //"Retencao de Impostos" 
				SDMENUITEM STR0078 ID "010240"	LOCKED ACTION "SM2A082" PAISLOC "COL" //"ImpostoxZ.Fiscal"      		     				    
				SDMENUITEM STR0078 ID "010250"	LOCKED ACTION "SM2A083" PAISLOC "EUA" //"ImpostoxZ.Fiscal"      		
				SDMENUITEM STR0103 ID "010260"	LOCKED ACTION "SM2A100" PAISLOC "DOM/URU" //"Grupo de Tributacao"    		
				SDMENUITEM STR0077 ID "010270"	LOCKED ACTION "SM2A090" PAISLOC "DOM" //"Excecao Fiscal"
				If lIsRm
					SDMENUITEM STR0171 ID "010280"	LOCKED ACTION "SM2A170" PAISLOC "BRA" //"Substituicao Tributaria"
				EndIf
					
				If CompanyInfo("OCCURS") == "S"
					SDMENUITEM STR0115 ID "010290" LOCKED//"Ocorrências"
					SDMENU
						SDMENUITEM  STR0116 ID "010290010" LOCKED ACTION "SM1A070" // "Tipos de Ocorrências"
						SDMENUITEM  STR0117 ID "010290020" LOCKED ACTION "SM1A080" // "Registro de Ocorrências"
					SDENDMENU	   			
				EndIf        
				
				SDMENUITEM STR0174 ID "010300"	LOCKED //"Centro de custo"	  
				SDMENU                          
					SDMENUITEM STR0174 ID "010300010"	LOCKED ACTION "SM1A200" //"Centro de custo"	  
					SDMENUITEM STR0175 ID "010300020"	LOCKED ACTION "SM1A210" //"Criterios de Rateio	  
				SDENDMENU

				//Daniel Matos
				SDMENUITEM STR0179 ID "010310"	LOCKED ACTION "SM4A020" PAISLOC "BRA" //"Numeração Doc."
 				SDMENUITEM STR0184 ID "010320"	LOCKED //"Grade de Produtos"	  
				SDMENU
					SDMENUITEM STR0185 ID "010320010" LOCKED ACTION "SM2A121" //"Tabelas de Grade"
					SDMENUITEM STR0184 ID "010320020" LOCKED ACTION "SM2A120" //"Grade de Produtos"
				SDENDMENU
								
				SDMENUITEM STR0198 ID "010330"	LOCKED
				SDMENU                          
					SDMENUITEM STR0193 ID "010330010"	LOCKED ACTION "SM1A220" //"Plano de Contas"
					SDMENUITEM STR0194 ID "010330020"	LOCKED ACTION "SM1A240" //"Tipos de Lançamento Padrão"
					SDMENUITEM STR0195 ID "010330030"	LOCKED ACTION "SM1A230" //"Lançamento Padrão"
				SDENDMENU
				
				SDMENUITEM STR0199 ID "010340"	LOCKED ACTION "SM4A040"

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
					SDMENUITEM STR0070 ID "020010070" LOCKED ACTION "SM2M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Fornec."			   
					SDMENUITEM STR0071 ID "020010080" LOCKED ACTION "SM2M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Fornec."						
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
					SDMENUITEM STR0182 ID "020020110" LOCKED ACTION "SM2C090"
					SDMENUITEM "Cotação de Compras" ID "020020120" LOCKED ACTION "SM2C100"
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
					SDMENUITEM STR0031 ID "030010060" LOCKED ACTION "SM3M060" //"Ordem de Produção"
					SDMENUITEM STR0032 ID "030010070" LOCKED ACTION "SM3M070" //"Ajuste de Empenhos"
					SDMENUITEM STR0033 ID "030010080" LOCKED ACTION "SM3M080" //"Transferência"
					SDMENUITEM STR0176 ID "030010090" LOCKED ACTION "SM3M120" //"Inventário"
					SDMENUITEM STR0108 ID "030010100" LOCKED ACTION "SM3M100" //"Recálculo Sdo Estoque" 
					SDMENUITEM STR0127 ID "030010110" LOCKED ACTION "SM3M320" //"Custo de Reposição"
					SDMENUITEM STR0088 ID "030010120" LOCKED ACTION "SM3M090" //"Fechamento"
				SDENDMENU
		
				SDMENUITEM STR0020 ID "030020" LOCKED //"Consultas"
				SDMENU
		
					SDMENUITEM STR0021 ID "030020010" LOCKED ACTION "SM3C010" //"Consulta Produto"
					SDMENUITEM STR0029 ID "030020020" LOCKED ACTION "SM3C020" //"Estrutura"
					SDMENUITEM STR0028 ID "030020030" LOCKED ACTION "SM3C050" //"Saldos em Estoque"
					SDMENUITEM STR0037 ID "030020040" LOCKED ACTION "SM3C900"  //"Kardex"
					SDMENUITEM STR0165 ID "030020050" LOCKED ACTION "SM3C910"  //"Kardex por Dia"				
	            	SDMENUITEM STR0031 ID "030020060" LOCKED ACTION "SM3C820"  //"Ordem de Produção"          
	            	SDMENUITEM STR0188 ID "030020070" LOCKED ACTION "SM3C340"  //"Poder de/Em Terc."  	            	
	            	SDMENUITEM STR0196 ID "030020080" LOCKED ACTION "SM3C350"  //"Reg. Kardex Mod 3"
	            	SDMENUITEM STR0197 ID "030020090" LOCKED ACTION "SM3C360"  //"Reg. Invent. Mod 7"
				SDENDMENU
			SDENDMENU
		
			SDMENUITEM STR0038 ID "040" LOCKED MODNAME "FAT" //"Faturamento"
			SDMENU
		
				SDMENUITEM STR0015 ID "040010" LOCKED //"Atualizações"
				SDMENU
					SDMENUITEM STR0065 ID "040010010" LOCKED ACTION "SM4M010"  //"Pedido de Venda"
					SDMENUITEM {|| ChkRem(1)} ID "040010020" LOCKED ACTION "SM4M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
					SDMENUITEM {|| ChkRem(2)} ID "040010030" LOCKED ACTION "SM4M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      						
					SDMENUITEM STR0067 ID "040010040" LOCKED ACTION "SM4M030" //"Documento de Saida"
					SDMENUITEM STR0128 ID "040010050" LOCKED ACTION "SM3M110" //"Formação Preço de Venda"
					SDMENUITEM STR0087 ID "040010060" LOCKED ACTION "SM4M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Fat. Automatica"			
					SDMENUITEM STR0072 ID "040010070" LOCKED ACTION "SM4M040" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Cliente"						
					SDMENUITEM STR0073 ID "040010080" LOCKED ACTION "SM4M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Cliente"			      			
					SDMENUITEM STR0181 ID "040010090" LOCKED ACTION "SM4A030" PAISLOC "BRA" //"NFe."
				SDENDMENU
		
				SDMENUITEM STR0020 ID "040020" LOCKED //"Consultas"
		                           
				SDMENU
					SDMENUITEM STR0084 ID "040020010" LOCKED ACTION "SM4C030" //"Consulta NF Saída"
					SDMENUITEM STR0085 ID "040020020" LOCKED ACTION "SM4C040" //"Relatorio Comissões" 
					SDMENUITEM STR0162 ID "040020030" LOCKED ACTION "SM4C070" //"Relatorio Vendas"								
					SDMENUITEM STR0125 ID "040020040" LOCKED ACTION "U_IMPRPED" //"Impressao do Pedido Venda"
					SDMENUITEM STR0089 ID "040020050" LOCKED ACTION "U_IMPRNF" //"Impressao da NF"
					SDMENUITEM STR0104 ID "040020060" LOCKED ACTION "SM4C060"   PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
					SDMENUITEM STR0114 ID "040020070" LOCKED ACTION "U_IMPRFAT" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    				
					SDMENUITEM {|| ChkRem(4)} ID "040020080" LOCKED ACTION "SM4C050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Saida"																		
					
					//Daniel Matos				
					SDMENUITEM STR0180 ID "040020090" LOCKED ACTION "SM4C100" PAISLOC "BRA" //"Correlação NF NSU"
					SDMENUITEM STR0183 ID "040020100" LOCKED ACTION "SM4C110"					
				SDENDMENU
		
			SDENDMENU
		
			SDMENUITEM STR0039 ID "050" LOCKED MODNAME "FIN" //"Financeiro"
			SDMENU
		
				SDMENUITEM STR0015 ID "050010" LOCKED //"Atualizações"
				SDMENU
		
					SDMENUITEM STR0040 ID "050010010" LOCKED ACTION "SM1M010" //"Ctas a Receber"
					SDMENUITEM STR0041 ID "050010020" LOCKED ACTION "SM1M020" //"Ctas a Pagar" 
					SDMENUITEM STR0170 ID "050010030" LOCKED ACTION "SM1M130" //"Manut. Comissões"
					SDMENUITEM STR0042 ID "050010040" LOCKED ACTION "SM1M060" //"Saldos Bancários"
					SDMENUITEM STR0043 ID "050010050" LOCKED ACTION "SM1M030" //"Mov. Bancário"
					SDMENUITEM STR0044 ID "050010060" LOCKED ACTION "SM1M040" //"Transações Prog."
					//SDMENUITEM STR0045 ACTION "SM1M050" //"Orçamentos"
					SDMENUITEM STR0121 ID "050010070" LOCKED ACTION "SM1M110" //"OrctoXExercicio"
					SDMENUITEM STR0106 ID "050010080" LOCKED ACTION "SM1M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Ordem de Pago"			
					SDMENUITEM STR0092 ID "050010090" LOCKED ACTION "SM1M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Recibo"						
//					SDMENUITEM STR0097 ID "050010100" LOCKED ACTION "SM1M090" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Compensacao de Titulos" 			
					SDMENUITEM STR0109 ID "050010110" LOCKED ACTION "SM1M100" //"Recálculo Sdo Bancário"
					SDMENUITEM STR0153 ID "050010120" LOCKED ACTION "SM1M300" //"Importação de Arquivos QIF"   
					SDMENUITEM STR0173 ID "050010130" LOCKED ACTION "SM1M021" //"Cheque Avulso"

					
		   			SDMENUITEM STR0143 ID "050010130" LOCKED //"Comunicacao Bancaria - CNAB"
					SDMENU
						//SDMENUITEM "Arquivo Retorno Cobranca"  ID "05001013010" LOCKED ACTION "SM1M200" //"Trata Arq.Retorno Cobranca"       
						//SDMENUITEM "Arquivo Retorno Pagamentos" ID "05001013010" LOCKED ACTION "SM1M210" //"Trata Arq.Retorno Pagamentos"
						SDMENUITEM STR0132 ID "05001013010" LOCKED ACTION "SM1A100" //"Parametros Bancos"
						SDMENUITEM STR0133 ID "05001013020" LOCKED ACTION "SM1A110" //"Ocorrencias CNAB"
						SDMENUITEM STR0134 ID "05001013030" LOCKED ACTION "SM1A120" //"Rejeicoes CNAB"
						SDMENUITEM STR0135 ID "05001013040" LOCKED ACTION "SM1A130" //"Tipos de Titulos"
						SDMENUITEM STR0136 ID "05001013050" LOCKED ACTION "SM1A140" //"Ocorr.CNAB Bancos x Sistema"
						SDMENUITEM STR0137 ID "05001013060" LOCKED ACTION "SM1A150"  //"Situacao de Cobranca" 
						If lIsRm .Or. File("gdpcnab.txt")
							SDMENUITEM "Config.-CNAB" ID "05001013070" LOCKED	ACTION "SM1G049"  //"Config.-CNAB Modelo 2"
						EndIf
					SDENDMENU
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
				
					SDMENUITEM STR0047 ID "050020010" LOCKED ACTION "SM1C020" //"Fluxo de Caixa"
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
					//SDMENUITEM "Historico CNAB" ID "050020190" LOCKED ACTION "SM1C160" //"Historico Remessa Pagamentos"
					SDMENUITEM "Títulos - Bordero" ID "050020200" LOCKED ACTION "SM1C150" //"Títulos - Bordero"
					SDMENUITEM "Títulos - CNAB"	ID "050020210"	LOCKED ACTION "SM1C160" //"Títulos - CNAB"	
					SDMENUITEM "Historico CNAB Cobrança"  ID "050020220" LOCKED ACTION "SM1M281" //"Historico titulos tratados"
					SDMENUITEM "Historico CNAB Pagamento" ID "050020230" LOCKED ACTION "SM1M251" //"Historico Remessa Pagamentos"
				SDENDMENU
		
			SDENDMENU
		
			SDMENUITEM STR0146 ID "060" LOCKED MODNAME "TOOLS" //"Ferramentas"
			SDMENU
	
	
			If nRemoteType == 1
		   	SDMENUITEM STR0122 ID "060010" LOCKED ACTION "Sm_Word"          //"Integracao Microsoft Word"
				SDMENUITEM STR0124 ID "060020" LOCKED ACTION "M1A010Imp()"      //"Integracao Microsoft OutLook"
				SDMENUITEM STR0123 ID "060030" LOCKED 									 //"Integracao Microsoft Excel"
				SDMENU
	
					SDMENUITEM STR0150 ID "060030010" LOCKED ACTION "APEXCEL" //"Abrir planilha pelo MS-Excel"
					SDMENUITEM STR0151 ID "060030020" LOCKED // "Planilhas padrões" 
						
						if Len(aDocs) <> 0						
							SDMENU
								For ni := 1 To Len(aDocs)
									SDMENUITEM Capital(APDocName(aDocs[ni])) ID "060030020" + STRZERO(ni,2) + "0" ACTION "APDOCEXEC('" + aDocs[ni] + "')"
								Next
							SDENDMENU
						EndIf
			
				SDENDMENU
			EndIf
				// Caso haja alteracao na ordem do menu Financeira(0004) analisar
				// este fonte e o SM1M400.PRW
				SDMENUITEM STR0158 ID "060030030" LOCKED ACTION "SM1M400" //"Indicadores de Gestão"
				SDMENUITEM "Consulta Relacional" ID "060030070" LOCKED ACTION "SMView" //"Consulta relacional"
				SDMENUITEM "Exportar dados" ID "060030040" LOCKED ACTION "SMExpTXT" //"Indicadores de Gestão"
				SDMENUITEM "Exportar com layout" ID "060030045" LOCKED ACTION "SMExpLay" //"Exportação"
				SDMENUITEM "Exp. Nota Fiscal" ID "060030050" LOCKED ACTION "SMExpNF"     //"Exp. Nota Fiscal"
				
				If lIsRm
					SDMENUITEM "Backup / Restore" ID "060030060" LOCKED ACTION "SMBKREST"     //"Backup / Restore"
				EndIf
				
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
				SDMENUITEM STR0186 ID "070050" LOCKED ACTION "SM4M100" //"Instruções Normativas"
				SDMENUITEM STR0187 ID "070060" LOCKED ACTION "SM4M110" //"Reprocessamento"
				SDMENUITEM "Configurador de Boleto Bancario" ID "070070" LOCKED ACTION "SMBOLETO"
			SDENDMENU
			
		SDENDMENU
Else
	aInfo := PswRet()
                                           	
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

    If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM"
    	__oMainApp:SetMenu(__aMainMenu) 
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
EndIf

Return __aMainMenu

//----------------------------------------

Function OpenData()
Local ni
Local aDic := SmallDic()

CursorWait()
For ni := 1 To Len(aDic)
	EvalRule(aDic[ni][SD_TALIAS],-512)
Next
CursorArrow()
Return

//----------------------------------------

Function CreateSX6()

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

NewMv("MV_NUMNF"," =000001;UNI=000001;A=000001;B=000001","C",	"Este parametro contem as series de Notas Fiscais e suas respectivas sequencias. Ex: UNI=210340;A=203910.",;	// PORTUGUES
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

NewMv("MV_ICMPAD","18","N","Aliquota de ICMS interna de acordo com o Estado.",;
                            "Alicuota de ICMS interna de acuerdo con la Provincia.",;
							"ICMS internal tax rate according to the State.") 

NewMv("MV_ESTNEG","1","C",	"Identifica se o sistema permitira que os saldos em estoque dos produtos fique negativo atraves de movimentacao. Conteudo deve ser (1)Sim ou (2)Nao.",;	  //PORTUGUES
							"Identifica si el sistema permitira que los saldos en stock de los productos quede negativo durante las transacciones. Contenido debe ser (1)Si o (2)No.",; //ESPANHOL
							"It identifies if the system will allow that balan ces in stock of products remains negative through movement.Content must be (1)Yes or (2)No.")		  //INGLES

NewMv("MV_CUSTENT","1","C",	"Define se calculo do custo de entrada sera calculado Off-Line(1) ou On-Line (2). ",;	// PORTUGUES
							"Define si el calculo del costo de entrada sera Off-Line(1) ou On-Line (2).",; // ESPANHOL
							"Define if calculation of the inflow cost. will be calculated Off-Line(1) ou On-Line (2)." )	// INGLES

NewMv("MV_LOGPDV","","C",	"Caminho onde se encontra o Logotipo para a impressão gráfica do Pedido de Venda ",;	// PORTUGUES
							"Caminho onde se encontra o Logotipo para a impressão gráfica do Pedido de Venda ",;	// ESPANHOL
							"Caminho onde se encontra o Logotipo para a impressão gráfica do Pedido de Venda " )	// INGLES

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
								
NewMv("MV_INDBONA","2","C",	"Indica se possui integração com a Empresa BONAGURA (1-Sim | 2-Não).",;	// PORTUGUES
							"Indica se possui integração com a Empresa BONAGURA (1-Sim | 2-Não).",; // ESPANHOL
							"Indica se possui integração com a Empresa BONAGURA (1-Sim | 2-Não)." )	// INGLES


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

NewMv("MV_CODBAR","N","C","Define se utiliza leitor de codigo de barras para dar entrada e saida de NF e producao N-Nao utiliza, S-Utiliza ",;// PORTUGUES
"Define se utiliza leitor de codigo de barras para dar entrada e saida de NF e producao N-Nao utiliza, S-Utiliza ",; // ESPANHOL
"Define se utiliza leitor de codigo de barras para dar entrada e saida de NF e producao N-Nao utiliza, S-Utiliza " )// INGLES

NewMv("MV_PEDCRE","N","C","Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao.",;	 // PORTUGUES
								   "Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao.",; // ESPANHOL
								   "Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao." ) // INGLES

NewMv("MV_DIRBMP","\system\imagens\","C",	"Nome do diretorio de armazenamento das imagens .BMP e .JPG",;	// PORTUGUES
														"Nome do diretorio de armazenamento das imagens .BMP e .JPG",; // ESPANHOL
														"Nome do diretorio de armazenamento das imagens .BMP e .JPG" )	// INGLES

NewMv("MV_VALNFE","2","C",	"Indica se deseja validar o total da NF de Entrada (1-Sim | 2-Não).",;	// PORTUGUES
									"¿Desea convalidar el total de entrada NF (1-Si | 2-No).",; // ESPANHOL
									"Want to validate the total NF of Entry (1-Yes | 2-No)." )	// INGLES

NewMv("MV_PRXRER","000000","C",	"Numero Sequencial do Lançamento Renegociado (A Receber)",;	// PORTUGUES
											"Numero Sequencial do Lançamento Renegociado (A Receber)",; // ESPANHOL
											"Numero Sequencial do Lançamento Renegociado (A Receber)" )	// INGLES

NewMv("MV_PRXPGR","000000","C",	"Numero Sequencial do Lançamento Renegociado (A Pagar)",;	// PORTUGUES
											"Numero Sequencial do Lançamento Renegociado (A Pagar)",; // ESPANHOL
											"Numero Sequencial do Lançamento Renegociado (A Pagar)" )	// INGLES
NewMv("MV_SPEDURL","http://","C","URL SPED NFe",;	 // PORTUGUES
								  "URL SPED NFe",; // ESPANHOL
								  "URL SPED NFe" ) // INGLES											
NewMv("MV_MASCGRD","11,02,02","C","Indica a mascara da grade. 1o Parametro - Tamanho do Codigo Fixo. 2o e 3o Parametros - Tamanho dos Codigos Variaveis.",;	 // PORTUGUES
								 "Indica la mascara de la cuadricula. 1er parametro - Tamano codigo fijo. 2do y 3er Parametros-Tamano de los codigos variabl",; // ESPANHOL
								 "Indicate the grid mask. 1st parameter - Size of Fixed Code; 2nd and 3rd parameters - Size of Variable Codes" ) // INGLES								  

											
NewMv("MV_SUBTRIB","SP103238426117/CE069328366/BA31375849/GO10054920","C",	"Inscrições Estaduais para operações de Substituição Tributária com outros Estados.",;	// PORTUGUES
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
												
If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM"	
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
																										
NewMv("MV_TAMGETDB",99 ,"N","Tamanho máximo de linhas da MsGetDados",;              // PORTUGUES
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
NewMv("MV_BANCO", "033","C","Codigo do Banco",;	// PORTUGUES
							"Codigo do Banco",;  // ESPANHOL
							"Codigo do Banco" )	// INGLES

NewMv("MV_IMPNFC","2","C","Indica se deseja emitir as NFs Canceladas nos relatórios que fazem referência a Nota Fiscal de Entrada e Saída. (1-Sim | 2-Não).",;	// PORTUGUES
						  "Indica se deseja emitir as NFs Canceladas nos relatórios que fazem referência a Nota Fiscal de Entrada e Saída. (1-Si | 2-No).",;	// ESPANHOL
						  "Indica se deseja emitir as NFs Canceladas nos relatórios que fazem referência a Nota Fiscal de Entrada e Saída. (1-Yes | 2-No)." )	// INGLES
Return( .T. )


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
         	      				{ "00" ,"05   " 	, "   " , "TIPOS DE TITULOS BR" },;
              	      			{ "00" ,"06   " 	, "   " , "TIPOS DE TITULOS" },;
								{ "00" ,"09   " 	, "   " , "LOTES CONTABILIDADE" },;
								{ "00" ,"42   " 	, "   " , "ESPÉCIES NOTA FISCAL" },;								
								{ "00" ,"96   " 	, "   " , "CODIGOS DE PROTESTO POR BANCO" },;								  
								{ "00" ,"97   " 	, "   " , "CODIGO DE SITUACAO TRIBUTARIA IPI" },;								  
								{ "00" ,"98   " 	, "   " , "LISTA DE SERVICOS LEI COMPLEMENTAR 116- 03" },;
								{ "00" ,"99   " 	, "   " , "CODIGO DE SITUACAO TRIBUTARIA PIS COFINS" },;
              	      			{ "05" ,"1    " 	, "   " , "NF ENTRADA" },;
              	      			{ "05" ,"2    " 	, "   " , "NF SAIDA" },;
              	      			{ "05" ,"3    " 	, "   " , "DUPLICATA" },;
              	      			{ "05" ,"4    " 	, "   " , "CARNET" },;
              	      			{ "05" ,"5    " 	, "   " , "FATURA" },;
              	      			{ "05" ,"6    " 	, "   " , "NOTA PROMISSORIA" },;
              	      			{ "05" ,"7    " 	, "   " , "CHEQUE" },;
              	      			{ "05" ,"8    " 	, "   " , "DOCUMENTO" },;
              	      			{ "05" ,"9    " 	, "   " , "COMISSAO" },;
              	      			{ "05" ,"0    " 	, "   " , "IMPOSTOS" },;
              	      			{ "05" ,"A    " 	, "   " , "RA" },;
              	      			{ "05" ,"B    " 	, "   " , "PA" },;
              	      			{ "05" ,"C    " 	, "   " , "AB-" },;
              	      			{ "05" ,"M    " 	, "   " , "NCC" },;
              	      			{ "05" ,"N    " 	, "   " , "NDC" },;
              	      			{ "05" ,"O    " 	, "   " , "NCF" },;
              	      			{ "05" ,"P    " 	, "   " , "NDF" },;
              	      			{ "06" ,"1    " 	, "   " , "NF ENTRADA" },;
              	      			{ "06" ,"2    " 	, "   " , "NF SAIDA" },;
              	      			{ "06" ,"3    " 	, "   " , "CHEQUE" },;
              	      			{ "06" ,"4    " 	, "   " , "LETRA" },;
              	      			{ "06" ,"5    " 	, "   " , "NCC" },;
              	      			{ "06" ,"6    " 	, "   " , "NDC" },;
              	      			{ "06" ,"7    " 	, "   " , "NCF" },;
           	      				{ "06" ,"8    " 	, "   " , "NDF" },;
        	      				{ "06" ,"9    " 	, "   " , "DOCUMENTO" },; 
        	      				{ "06" ,"0    " 	, "   " , "IMPOSTOS" },;
        	      				{ "06" ,"A    " 	, "   " , "RA" },;
        	      				{ "06" ,"B    " 	, "   " , "PA" },;
        	      				{ "06" ,"C    " 	, "   " , "AB-" },;
								{ "09" ,"COM  " 	, "001" , "8810" },;
								{ "09" ,"FAT  " 	, "002" , "8820" },;
								{ "09" ,"EST  " 	, "003" , "8840" },;										
								{ "09" ,"FIN  " 	, "004" , "8850" },;
								{ "42" ,"NF   " 	, "001" , "NOTA FISCAL" },;
								{ "42" ,"NFCF " 	, "002" , "NOTA FISCAL DE VENDA A CONSUMIDOR" },;
								{ "42" ,"NFE  " 	, "003" , "NOTA FISCAL DE ENTRADA" },;
								{ "42" ,"NFP  " 	, "004" , "NOTA FISCAL DE PRODUTOR" },;
								{ "42" ,"NFPS " 	, "005" , "NOTA FISCAL DE PRESTAÇÃO DE SERVIÇO" },;
								{ "42" ,"NFS  " 	, "006" , "NOTA FISCAL DE DE SERVIÇO" },;
								{ "42" ,"SPED " 	, "007" , "NOTA FISCAL ELETRÔNICA DO SEFAZ" },;	
								{ "58" ,"01   " 	, "000" , "CREDITO EM CONTA CORRENTE" },;
								{ "58" ,"03   " 	, "700" , "TRASNFERENCIAS BANCARIAS - DOC" },;
								{ "58" ,"03   " 	, "018" , "TRASNFERENCIAS BANCARIAS - TED CIP" },;
								{ "58" ,"05   " 	, "   " , "CREDITO EM CONTA POUPACA" },;
								{ "58" ,"10   " 	, "   " , "ORDEM DE PAGAMENTO" },;
								{ "58" ,"11   " 	, "   " , "PAGAMENTO DE CONTAS E TRIBUTOS COM COD.BARRAS" },;
								{ "58" ,"30   " 	, "   " , "LIQUIDACAO DE TITULOS SANTANDER" },;
								{ "58" ,"31   " 	, "   " , "LIQUIDACAO DE TITULOS OUTRO BANCO" },;
								{ "59" ,"01   " 	, "   " , "CREDITO EM CONTA CORRENTE" },;
								{ "59" ,"02   " 	, "   " , "PAGAMENTO DE ALUGUEL/CONDOMINIO" },;
								{ "59" ,"03   " 	, "   " , "PAGAMENTO DE DUPLICATAS E TITULOS" },;
								{ "59" ,"04   " 	, "   " , "PAGAMENTO DE DIVIDENDOS" },;
								{ "59" ,"05   " 	, "   " , "PAGAMENTO DE MENSALIDADES ESCOLARES" },;
								{ "59" ,"06   " 	, "   " , "PAGAMENTO DE SALARIOS" },;
								{ "59" ,"07   " 	, "   " , "PAGAMENTO A FORNECEDORES / HONORARIOS" },;
								{ "59" ,"08   " 	, "   " , "PAGAMENTO DE CAMBIO / FUNDOS / BOLSAS" },;
								{ "59" ,"09   " 	, "   " , "REPASSE DE ARRECADACAO / PAGAMENTO DE TRIBUTOS" },;
								{ "59" ,"11   " 	, "   " , "DOC / TED PARA POUPANCA" },;
								{ "59" ,"12   " 	, "   " , "DOC / TED PARA DEPOSITO JUDICIAL" },;
								{ "59" ,"13   " 	, "   " , "PENSAO ALIMENTICIA" },;
								{ "59" ,"14   " 	, "   " , "RESTITUICAO DE IMPOSTO DE RENDA" },;
								{ "59" ,"99   " 	, "   " , "OUTROS" },;
								{ "60" ,"01   " 	, "   " , "ENTRADA DE TITULOS" },;
								{ "60" ,"02   " 	, "   " , "PEDIDO DE BAIXA" },;
								{ "60" ,"04   " 	, "   " , "CONCESSAO DE ABATIMENTO" },;
								{ "60" ,"05   " 	, "   " , "CANCELAMENTO DE ABATIMENTO" },;
								{ "60" ,"06   " 	, "   " , "ALTERACAO DE VENCIMENTO" },;
								{ "60" ,"07   " 	, "   " , "ALTERACAO SEU NUMERO" },;
								{ "60" ,"09   " 	, "   " , "PEDIDO DE PROTESTO" },;
								{ "60" ,"18   " 	, "   " , "PEDIDO DE SUSTACAI DE PROTESTO" },;
								{ "60" ,"10   " 	, "   " , "CONCESSAO DE DESCONTO" },;
								{ "60" ,"11   " 	, "   " , "CANCELAMENTO DE DESCONTO" },;
								{ "60" ,"02   " 	, "   " , "ALTERACAO DE OUTROS DADOS" },;
								{ "61" ,"02   " 	, "   " , "DM - DUPLICATA MERCANTIL" },;
								{ "61" ,"04   " 	, "   " , "DS - DUPLICATA DE SERVICO" },;
								{ "61" ,"12   " 	, "   " , "NP - NOTA PROMISSORIA" },;
								{ "61" ,"13   " 	, "   " , "NR - NOTA PROMISSORIA RURAL" },;
								{ "61" ,"17   " 	, "   " , "RC - RECIBO" },;
								{ "61" ,"20   " 	, "   " , "AP - APOLICE DE SEGURO" },;
								{ "61" ,"97   " 	, "   " , "CH - CHEQUE" },;
								{ "61" ,"98   " 	, "   " , "ND - NOTA PROMISSORIA DIRETA" },;   
								{ "96" ,"356  " 	, "1"   , "PROTESTAR DIAS CORRIDOS" },;   
								{ "96" ,"356  " 	, "2"   , "PROTESTAR DIAS UTEIS" },;   
								{ "96" ,"356  " 	, "3"   , "NAO PROTESTAR" },;   								
								{ "96" ,"033  " 	, "0"   , "NAO PROTESTAR" },;   								
								{ "96" ,"033  " 	, "1"   , "PROTESTAR DIAS CORRIDOS" },;   
								{ "96" ,"033  " 	, "2"   , "PROTESTAR DIAS UTEIS" },;   
								{ "96" ,"033  " 	, "3"   , "USAR PERFIL CEDENTE" },;   																
								{ "97" ,"00   " 	, "   " , "ENTRADA COM RECUPERACAO DE CREDITO" },;
								{ "97" ,"01   " 	, "   " , " ENTRADA TRIBUTADA COM ALIQUOTA ZERO" },;
								{ "97" ,"02   " 	, "   " , "ENTRADA ISENTA" },;
								{ "97" ,"03   " 	, "   " , "ENTRADA NAO TRIBUTADA" },;
								{ "97" ,"04   " 	, "   " , "ENTRADA IMUNE" },;
								{ "97" ,"05   " 	, "   " , "ENTRADA COM SUSPENSAO" },;
								{ "97" ,"49   " 	, "   " , "OUTRAS ENTRADAS" },;
								{ "97" ,"50   " 	, "   " , "SAIDA TRIBUTADA" },;
								{ "97" ,"51   " 	, "   " , "SAIDA TRIBUTADA ALIQUOTA ZERO" },;
								{ "97" ,"52   " 	, "   " , "SAIDA ISENTA" },;
								{ "97" ,"53   " 	, "   " , "SAIDA NAO TRIBUTADA" },;
								{ "97" ,"54   " 	, "   " , "SAIDA IMUNE" },;
								{ "97" ,"55   " 	, "   " , "SAIDA COM SUSPENSAO" },;
								{ "97" ,"99   " 	, "   " , "OUTRAS SAIDAS" },;					  
								{ "98" ,"101  " 	, "   " , "ANÁLISE E DESENVOLVIMENTO DE SISTEMAS." },;   
								{ "98" ,"102  " 	, "   " , "PROGRAMAÇÃO." },;   
								{ "98" ,"103  " 	, "   " , "PROCESSAMENTO DE DADOS E CONGÊNERES." },;   
								{ "98" ,"104  " 	, "   " , "ELABORAÇÃO DE PROGRAMAS DE COMPUTADORES, INCLUSIVE DE JOGOS ELETRÔNICOS." },;   
								{ "98" ,"105  " 	, "   " , "LICENCIAMENTO OU CESSÃO DE DIREITO DE USO DE PROGRAMAS DE COMPUTAÇÃO." },;   
								{ "98" ,"106  " 	, "   " , "ASSESSORIA E CONSULTORIA EM INFORMÁTICA." },;   
								{ "98" ,"107  " 	, "   " , "SUPORTE TÉCNICO EM INFORMÁTICA, INCLUSIVE INSTALAÇÃO, CONFIGURAÇÃO E MANUTENÇÃO DE PROGRAMAS DE COMPUTAÇÃO E BANCOS DE DADOS." },;   
								{ "98" ,"108  " 	, "   " , "PLANEJAMENTO, CONFECÇÃO, MANUTENÇÃO E ATUALIZAÇÃO DE PÁGINAS ELETRÔNICAS." },;   
								{ "98" ,"201  " 	, "   " , "SERVIÇOS DE PESQUISAS E DESENVOLVIMENTO DE QUALQUER NATUREZA." },;   
								{ "98" ,"302  " 	, "   " , "CESSÃO DE DIREITO DE USO DE MARCAS E DE SINAIS DE PROPAGANDA." },;   
								{ "98" ,"303  " 	, "   " , "EXPLORAÇÃO SALÕES DE FESTAS, ESCRITÓRIOS VIRTUAIS, STANDS, ESTÁDIOS,  E CONGÊNERES, PARA REALIZAÇÃO DE EVENTOS OU NEGÓCIOS DE QUALQUER NATUREZA" },;   
								{ "98" ,"304  " 	, "   " , "LOCAÇÃO, ARRENDAMENTO, DIREITO DE PASSAGEM, COMPARTILHADO OU NÃO, DE FERROVIA, RODOVIA, POSTES, CABOS, DUTOS DE QUALQUER NATUREZA." },;   
								{ "98" ,"305  " 	, "   " , "CESSÃO DE ANDAIMES, PALCOS, COBERTURAS E OUTRAS ESTRUTURAS DE USO TEMPORÁRIO." },;   
								{ "98" ,"401  " 	, "   " , "MEDICINA E BIOMEDICINA." },;   
								{ "98" ,"402  " 	, "   " , "ANÁLISES CLÍNICAS, PATOLOGIA,  RADIOTERAPIA, QUIMIOTERAPIA, ULTRA-SONOGRAFIA, RESSONÂNCIA MAGNÉTICA, RADIOLOGIA, TOMOGRAFIA E CONGÊNERES." },;   
								{ "98" ,"403  " 	, "   " , "HOSPITAIS, CLÍNICAS, LABORATÓRIOS, SANATÓRIOS, MANICÔMIOS, CASAS DE SAÚDE, PRONTOS-SOCORROS, AMBULATÓRIOS E CONGÊNERES." },;   
								{ "98" ,"404  " 	, "   " , "INSTRUMENTAÇÃO CIRÚRGICA." },;   
								{ "98" ,"405  " 	, "   " , "ACUPUNTURA." },;   
								{ "98" ,"406  " 	, "   " , "ENFERMAGEM, INCLUSIVE SERVIÇOS AUXILIARES." },;   
								{ "98" ,"407  " 	, "   " , "SERVIÇOS FARMACÊUTICOS." },;   
								{ "98" ,"408  " 	, "   " , "TERAPIA OCUPACIONAL, FISIOTERAPIA E FONOAUDIOLOGIA." },;   
								{ "98" ,"409  " 	, "   " , "TERAPIAS DE QUALQUER ESPÉCIE DESTINADAS AO TRATAMENTO FÍSICO, ORGÂNICO E MENTAL." },;   
								{ "98" ,"410  " 	, "   " , "NUTRIÇÃO." },;   
								{ "98" ,"411  " 	, "   " , "OBSTETRÍCIA." },;   
								{ "98" ,"412  " 	, "   " , "ODONTOLOGIA." },;   
								{ "98" ,"413  " 	, "   " , "ORTÓPTICA." },;   
								{ "98" ,"414  " 	, "   " , "PRÓTESES SOB ENCOMENDA." },;   
								{ "98" ,"415  " 	, "   " , "PSICANÁLISE." },;   
								{ "98" ,"416  " 	, "   " , "PSICOLOGIA." },;   
								{ "98" ,"417  " 	, "   " , "CASAS DE REPOUSO E DE RECUPERAÇÃO, CRECHES, ASILOS E CONGÊNERES." },;   
								{ "98" ,"418  " 	, "   " , "INSEMINAÇÃO ARTIFICIAL, FERTILIZAÇÃO IN VITRO E CONGÊNERES." },;   
								{ "98" ,"419  " 	, "   " , "BANCOS DE SANGUE, LEITE, PELE, OLHOS, ÓVULOS, SÊMEN E CONGÊNERES." },;   
								{ "98" ,"420  " 	, "   " , "COLETA DE SANGUE, LEITE, TECIDOS, SÊMEN, ÓRGÃOS E MATERIAIS BIOLÓGICOS DE QUALQUER ESPÉCIE." },;   
								{ "98" ,"421  " 	, "   " , "UNIDADE DE ATENDIMENTO, ASSISTÊNCIA OU TRATAMENTO MÓVEL E CONGÊNERES." },;   
								{ "98" ,"422  " 	, "   " , "PLANOS DE MEDICINA DE GRUPO OU INDIVIDUAL E CONVÊNIOS PARA PRESTAÇÃO DE ASSISTÊNCIA MÉDICA, HOSPITALAR, ODONTOLÓGICA E CONGÊNERES." },;   
								{ "98" ,"423  " 	, "   " , "OUTROS PLANOS DE SAÚDE QUE SE CUMPRAM ATRAVÉS DE SERVIÇOS TERCEIROS OU APENAS PAGOS PELO OPERADOR DO PLANO MEDIANTE INDICAÇÃO DO BENEFICIÁRIO." },;   
								{ "98" ,"501  " 	, "   " , "SERVIÇOS DE MEDICINA E ASSISTÊNCIA VETERINÁRIA E CONGÊNERES E ZOOTECNIA." },;   
								{ "98" ,"502  " 	, "   " , "HOSPITAIS, CLÍNICAS, AMBULATÓRIOS, PRONTOS-SOCORROS E CONGÊNERES, NA ÁREA VETERINÁRIA." },;   
								{ "98" ,"503  " 	, "   " , "LABORATÓRIOS DE ANÁLISE NA ÁREA VETERINÁRIA." },;   
								{ "98" ,"504  " 	, "   " , "INSEMINAÇÃO ARTIFICIAL, FERTILIZAÇÃO IN VITRO E CONGÊNERES." },;   
								{ "98" ,"505  " 	, "   " , "BANCOS DE SANGUE E DE ÓRGÃOS E CONGÊNERES." },;   
								{ "98" ,"506  " 	, "   " , "COLETA DE SANGUE, LEITE, TECIDOS, SÊMEN, ÓRGÃOS E MATERIAIS BIOLÓGICOS DE QUALQUER ESPÉCIE." },;   
								{ "98" ,"507  " 	, "   " , "UNIDADE DE ATENDIMENTO, ASSISTÊNCIA OU TRATAMENTO MÓVEL E CONGÊNERES." },;   
								{ "98" ,"508  " 	, "   " , "GUARDA, TRATAMENTO, AMESTRAMENTO, EMBELEZAMENTO, ALOJAMENTO E CONGÊNERES." },;   
								{ "98" ,"509  " 	, "   " , "PLANOS DE ATENDIMENTO E ASSISTÊNCIA MÉDICO-VETERINÁRIA." },;   
								{ "98" ,"601  " 	, "   " , "BARBEARIA, CABELEIREIROS, MANICUROS, PEDICUROS E CONGÊNERES." },;   
								{ "98" ,"602  " 	, "   " , "ESTETICISTAS, TRATAMENTO DE PELE, DEPILAÇÃO E CONGÊNERES." },;   
								{ "98" ,"603  " 	, "   " , "BANHOS, DUCHAS, SAUNA, MASSAGENS E CONGÊNERES." },;   
								{ "98" ,"604  " 	, "   " , "GINÁSTICA, DANÇA, ESPORTES, NATAÇÃO, ARTES MARCIAIS E DEMAIS ATIVIDADES FÍSICAS." },;   
								{ "98" ,"605  " 	, "   " , "CENTROS DE EMAGRECIMENTO, SPA E CONGÊNERES." },;   
								{ "98" ,"701  " 	, "   " , "ENGENHARIA, AGRONOMIA, AGRIMENSURA, ARQUITETURA, GEOLOGIA, URBANISMO, PAISAGISMO E CONGÊNERES." },;   
								{ "98" ,"702  " 	, "   " , "EXECUÇÃO, POR ADMINISTRAÇÃO, EMPREITADA DE OBRAS DE CONSTRUÇÃO CIVIL." },;   
								{ "98" ,"703  " 	, "   " , "ELABORAÇÃO DE PLANOS DIRETORES, ESTUDOS DE VIABILIDADE, ESTUDOS ORGANIZACIONAIS E OUTROS, RELACIONADOS COM OBRAS E SERVIÇOS DE ENGENHARIA." },;   
								{ "98" ,"704  " 	, "   " , "DEMOLIÇÃO." },;   
								{ "98" ,"705  " 	, "   " , "REPARAÇÃO, CONSERVAÇÃO E REFORMA DE EDIFÍCIOS, ESTRADAS, PONTES, PORTOS E CONGÊNERES." },;   
								{ "98" ,"706  " 	, "   " , "INSTALAÇÃO DE TAPETES, CARPETES, ASSOALHOS, CORTINAS, REVESTIMENTOS DE PAREDE E CONGÊNERES, COM MATERIAL FORNECIDO PELO TOMADOR DO SERVIÇO." },;   
								{ "98" ,"707  " 	, "   " , "RECUPERAÇÃO, RASPAGEM, POLIMENTO E LUSTRAÇÃO DE PISOS E CONGÊNERES." },;   
								{ "98" ,"708  " 	, "   " , "CALAFETAÇÃO." },;   
								{ "98" ,"709  " 	, "   " , "VARRIÇÃO, COLETA, REMOÇÃO, INCINERAÇÃO, TRATAMENTO, RECICLAGEM, SEPARAÇÃO E DESTINAÇÃO FINAL DE LIXO, REJEITOS E OUTROS RESÍDUOS QUAISQUER." },;   
								{ "98" ,"710  " 	, "   " , "LIMPEZA, MANUTENÇÃO E CONSERVAÇÃO DE VIAS E LOGRADOUROS PÚBLICOS, IMÓVEIS, CHAMINÉS, PISCINAS, PARQUES, JARDINS E CONGÊNERES." },;   
								{ "98" ,"711  " 	, "   " , "DECORAÇÃO E JARDINAGEM, INCLUSIVE CORTE E PODA DE ÁRVORES." },;   
								{ "98" ,"712  " 	, "   " , "CONTROLE E TRATAMENTO DE EFLUENTES DE QUALQUER NATUREZA E DE AGENTES FÍSICOS, QUÍMICOS E BIOLÓGICOS." },;   
								{ "98" ,"713  " 	, "   " , "DEDETIZAÇÃO, DESINFECÇÃO, DESINSETIZAÇÃO, IMUNIZAÇÃO, HIGIENIZAÇÃO, DESRATIZAÇÃO, PULVERIZAÇÃO E CONGÊNERES." },;   
								{ "98" ,"716  " 	, "   " , "FLORESTAMENTO, REFLORESTAMENTO, SEMEADURA, ADUBAÇÃO E CONGÊNERES." },;   
								{ "98" ,"717  " 	, "   " , "ESCORAMENTO, CONTENÇÃO DE ENCOSTAS E SERVIÇOS CONGÊNERES." },;   
								{ "98" ,"718  " 	, "   " , "LIMPEZA E DRAGAGEM DE RIOS, PORTOS, CANAIS, BAÍAS, LAGOS, LAGOAS, REPRESAS, AÇUDES E CONGÊNERES." },;   
								{ "98" ,"719  " 	, "   " , "ACOMPANHAMENTO E FISCALIZAÇÃO DA EXECUÇÃO DE OBRAS DE ENGENHARIA, ARQUITETURA E URBANISMO." },;   
								{ "98" ,"720  " 	, "   " , "AEROFOTOGRAMETRIA (INCLUSIVE INTERPRETAÇÃO), CARTOGRAFIA, LEVANTAMENTOS TOPOGRÁFICOS, BATIMÉTRICOS, GEOGRÁFICOS, GEOLÓGICOS E CONGÊNERES." },;   
								{ "98" ,"721  " 	, "   " , "PESQUISA, TESTEMUNHAGEM, ESTIMULAÇÃO E OUTROS SERVIÇOS RELACIONADOS COM A EXPLORAÇÃO DE PETRÓLEO, GÁS NATURAL E DE OUTROS RECURSOS MINERAIS." },;   
								{ "98" ,"722  " 	, "   " , "NUCLEAÇÃO E BOMBARDEAMENTO DE NUVENS E CONGÊNERES." },;   
								{ "98" ,"801  " 	, "   " , "ENSINO REGULAR PRÉ-ESCOLAR, FUNDAMENTAL, MÉDIO E SUPERIOR." },;   
								{ "98" ,"802  " 	, "   " , "INSTRUÇÃO, TREINAMENTO, ORIENTAÇÃO PEDAGÓGICA E EDUCACIONAL, AVALIAÇÃO DE CONHECIMENTOS DE QUALQUER NATUREZA." },;   
								{ "98" ,"901  " 	, "   " , "HOSPEDAGEM DE QUALQUER NATUREZA EM HOTÉIS E CONGÊNERES; OCUPAÇÃO POR TEMPORADA COM FORNECIMENTO DE SERVIÇO." },;   
								{ "98" ,"902  " 	, "   " , "AGENCIAMENTO, ORGANIZAÇÃO, PROMOÇÃO, INTERMEDIAÇÃO E EXECUÇÃO DE PROGRAMAS DE TURISMO, PASSEIOS, VIAGENS, EXCURSÕES, HOSPEDAGENS E CONGÊNERES." },;   
								{ "98" ,"903  " 	, "   " , "GUIAS DE TURISMO." },;   
								{ "98" ,"1001  " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE CÂMBIO, DE SEGUROS, DE CARTÕES DE CRÉDITO, DE PLANOS DE SAÚDE E DE PLANOS DE PREVIDÊNCIA PRIVADA." },;   
								{ "98" ,"1002  " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE TÍTULOS EM GERAL, VALORES MOBILIÁRIOS E CONTRATOS QUAISQUER." },;   
								{ "98" ,"1003  " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE DIREITOS DE PROPRIEDADE INDUSTRIAL, ARTÍSTICA OU LITERÁRIA." },;   
								{ "98" ,"1004  " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE CONTRATOS DE ARRENDAMENTO MERCANTIL (LEASING), DE FRANQUIA (FRANCHISING) E DE FACTORING." },;   
								{ "98" ,"1005  " 	, "   " , "AGENCIAMENTO, CORRETAGEM OU INTERMEDIAÇÃO DE BENS MÓVEIS OU IMÓVEIS, NÃO ABRANGIDOS EM OUTROS ITENS OU SUBITENS." },;   
								{ "98" ,"1006  " 	, "   " , "AGENCIAMENTO MARÍTIMO." },;   
								{ "98" ,"1007  " 	, "   " , "AGENCIAMENTO DE NOTÍCIAS." },;   
								{ "98" ,"1008  " 	, "   " , "AGENCIAMENTO DE PUBLICIDADE E PROPAGANDA, INCLUSIVE O AGENCIAMENTO DE VEICULAÇÃO POR QUAISQUER MEIOS." },;   
								{ "98" ,"1009  " 	, "   " , "REPRESENTAÇÃO DE QUALQUER NATUREZA, INCLUSIVE COMERCIAL." },;   
								{ "98" ,"1010  " 	, "   " , "DISTRIBUIÇÃO DE BENS DE TERCEIROS." },;   
								{ "98" ,"1101  " 	, "   " , "GUARDA E ESTACIONAMENTO DE VEÍCULOS TERRESTRES AUTOMOTORES, DE AERONAVES E DE EMBARCAÇÕES." },;   
								{ "98" ,"1102  " 	, "   " , "VIGILÂNCIA, SEGURANÇA OU MONITORAMENTO DE BENS E PESSOAS." },;   
								{ "98" ,"1103  " 	, "   " , "ESCOLTA, INCLUSIVE DE VEÍCULOS E CARGAS." },;   
								{ "98" ,"1104  " 	, "   " , "ARMAZENAMENTO, DEPÓSITO, CARGA, DESCARGA, ARRUMAÇÃO E GUARDA DE BENS DE QUALQUER ESPÉCIE." },;   
								{ "98" ,"1201  " 	, "   " , "ESPETÁCULOS TEATRAIS." },;   
								{ "98" ,"1202  " 	, "   " , "EXIBIÇÕES CINEMATOGRÁFICAS." },;   
								{ "98" ,"1203  " 	, "   " , "ESPETÁCULOS CIRCENSES." },;   
								{ "98" ,"1204  " 	, "   " , "PROGRAMAS DE AUDITÓRIO." },;   
								{ "98" ,"1205  " 	, "   " , "PARQUES DE DIVERSÕES, CENTROS DE LAZER E CONGÊNERES." },;   
								{ "98" ,"1206  " 	, "   " , "BOATES, TAXI-DANCING E CONGÊNERES." },;   
								{ "98" ,"1207  " 	, "   " , "SHOWS, BALLET, DANÇAS, DESFILES, BAILES, ÓPERAS, CONCERTOS, RECITAIS, FESTIVAIS E CONGÊNERES." },;   
								{ "98" ,"1208  " 	, "   " , "FEIRAS, EXPOSIÇÕES, CONGRESSOS E CONGÊNERES." },;   
								{ "98" ,"1209  " 	, "   " , "BILHARES, BOLICHES E DIVERSÕES ELETRÔNICAS OU NÃO." },;   
								{ "98" ,"1210  " 	, "   " , "CORRIDAS E COMPETIÇÕES DE ANIMAIS." },;   
								{ "98" ,"1211  " 	, "   " , "COMPETIÇÕES ESPORTIVAS OU DE DESTREZA FÍSICA OU INTELECTUAL, COM OU SEM A PARTICIPAÇÃO DO ESPECTADOR." },;   
								{ "98" ,"1212  " 	, "   " , "EXECUÇÃO DE MÚSICA." },;   
								{ "98" ,"1213  " 	, "   " , "PRODUÇÃO, MEDIANTE OU SEM ENCOMENDA PRÉVIA, DE EVENTOS, ESPETÁCULOS, ENTREVISTAS, SHOWS, DANÇAS, DESFILES, TEATROS, CONCERTOS E CONGÊNERES." },;   
								{ "98" ,"1214  " 	, "   " , "FORNECIMENTO DE MÚSICA PARA AMBIENTES FECHADOS OU NÃO, MEDIANTE TRANSMISSÃO POR QUALQUER PROCESSO." },;   
								{ "98" ,"1215  " 	, "   " , "DESFILES DE BLOCOS CARNAVALESCOS OU FOLCLÓRICOS, TRIOS ELÉTRICOS E CONGÊNERES." },;   
								{ "98" ,"1216  " 	, "   " , "EXIBIÇÃO DE FILMES, ENTREVISTAS, MUSICAIS, ESPETÁCULOS, CONCERTOS, DESFILES, COMPETIÇÕES ESPORTIVAS, DE DESTREZA INTELECTUAL OU CONGÊNERES." },;   
								{ "98" ,"1217  " 	, "   " , "RECREAÇÃO E ANIMAÇÃO, INCLUSIVE EM FESTAS E EVENTOS DE QUALQUER NATUREZA." },;   
								{ "98" ,"1302  " 	, "   " , "FONOGRAFIA OU GRAVAÇÃO DE SONS, INCLUSIVE TRUCAGEM, DUBLAGEM, MIXAGEM E CONGÊNERES." },;   
								{ "98" ,"1303  " 	, "   " , "FOTOGRAFIA E CINEMATOGRAFIA, INCLUSIVE REVELAÇÃO, AMPLIAÇÃO, CÓPIA, REPRODUÇÃO, TRUCAGEM E CONGÊNERES." },;   
								{ "98" ,"1304  " 	, "   " , "REPROGRAFIA, MICROFILMAGEM E DIGITALIZAÇÃO." },;   
								{ "98" ,"1305  " 	, "   " , "COMPOSIÇÃO GRÁFICA, FOTOCOMPOSIÇÃO, CLICHERIA, ZINCOGRAFIA, LITOGRAFIA, FOTOLITOGRAFIA." },;   
								{ "98" ,"1401  " 	, "   " , "LUBRIFICAÇÃO, LIMPEZA, LUSTRAÇÃO, REVISÃO, RECARGA, CONSERTO, BLINDAGEM, MANUTENÇÃO DE MÁQUINAS, VEÍCULOS, ELEVADORES OU DE QUALQUER OBJETO." },;   
								{ "98" ,"1402  " 	, "   " , "ASSISTÊNCIA TÉCNICA." },;   
								{ "98" ,"1403  " 	, "   " , "RECONDICIONAMENTO DE MOTORES (EXCETO PEÇAS E PARTES EMPREGADAS, QUE FICAM SUJEITAS AO ICMS)." },;   
								{ "98" ,"1404  " 	, "   " , "RECAUCHUTAGEM OU REGENERAÇÃO DE PNEUS." },;   
								{ "98" ,"1405  " 	, "   " , "RESTAURAÇÃO, RECONDICIONAMENTO, BENEFICIAMENTO, LAVAGEM, SECAGEM, TINGIMENTO, GALVANOPLASTIA, ANODIZAÇÃO, CORTE, PLASTIFICAÇÃO E CONGÊNERES." },;   
								{ "98" ,"1406  " 	, "   " , "INSTALAÇÃO E MONTAGEM DE APARELHOS, INCLUSIVE MONTAGEM INDUSTRIAL, PRESTADOS AO USUÁRIO FINAL, EXCLUSIVAMENTE COM MATERIAL POR ELE FORNECIDO." },;   
								{ "98" ,"1407  " 	, "   " , "COLOCAÇÃO DE MOLDURAS E CONGÊNERES." },;   
								{ "98" ,"1408  " 	, "   " , "ENCADERNAÇÃO, GRAVAÇÃO E DOURAÇÃO DE LIVROS, REVISTAS E CONGÊNERES." },;   
								{ "98" ,"1409  " 	, "   " , "ALFAIATARIA E COSTURA, QUANDO O MATERIAL FOR FORNECIDO PELO USUÁRIO FINAL, EXCETO AVIAMENTO." },;   
								{ "98" ,"1410  " 	, "   " , "TINTURARIA E LAVANDERIA." },;   
								{ "98" ,"1411  " 	, "   " , "TAPEÇARIA E REFORMA DE ESTOFAMENTOS EM GERAL." },;   
								{ "98" ,"1412  " 	, "   " , "FUNILARIA E LANTERNAGEM." },;   
								{ "98" ,"1413  " 	, "   " , "CARPINTARIA E SERRALHERIA." },;   
								{ "98" ,"1501  " 	, "   " , "ADMINISTRAÇÃO DE FUNDOS QUAISQUER, DE CONSÓRCIO, DE CARTÃO DE CRÉDITO OU DÉBITO E CONGÊNERES, DE CARTEIRA DE CLIENTES E CONGÊNERES." },;   
								{ "98" ,"1502  " 	, "   " , "ABERTURA DE CONTAS EM GERAL, INCLUSIVE CONTA-CORRENTE, CONTA DE INVESTIMENTOS E APLICAÇÃO E CADERNETA DE POUPANÇA, NO PAÍS E NO EXTERIOR." },;   
								{ "98" ,"1503  " 	, "   " , "LOCAÇÃO E MANUTENÇÃO DE COFRES PARTICULARES, DE TERMINAIS ELETRÔNICOS, DE TERMINAIS DE ATENDIMENTO E DE BENS E EQUIPAMENTOS EM GERAL." },;   
								{ "98" ,"1504  " 	, "   " , "FORNECIMENTO OU EMISSÃO DE ATESTADOS EM GERAL, INCLUSIVE ATESTADO DE IDONEIDADE, ATESTADO DE CAPACIDADE FINANCEIRA E CONGÊNERES." },;   
								{ "98" ,"1505  " 	, "   " , "CADASTRO, RENOVAÇÃO CADASTRAL E CONGÊNERES, INCLUSÃO OU EXCLUSÃO NO CADASTRO DE EMITENTES DE CHEQUES SEM FUNDOS CCF OU EM QUAISQUER OUTROS." },;   
								{ "98" ,"1506  " 	, "   " , "FORNECIMENTO DE DOCUMENTOS EM GERAL; ABONO DE FIRMAS; COLETA E ENTREGA DE VALORES; LICENCIAMENTO ELETRÔNICO DE VEÍCULOS; TRANSFERÊNCIA DE VEÍCULOS." },;   
								{ "98" ,"1507  " 	, "   " , "ATENDIMENTO E CONSULTA A CONTAS EM GERAL, POR QUALQUER MEIO OU PROCESSO, FORNECIMENTO DE SALDO, EXTRATO E DEMAIS INFORMAÇÕES RELATIVAS A CONTAS." },;   
								{ "98" ,"1508  " 	, "   " , "EMISSÃO, REEMISSÃO, ALTERAÇÃO, CESSÃO, SUBSTITUIÇÃO, CANCELAMENTO E REGISTRO DE CONTRATO DE CRÉDITO; ESTUDO, ANÁLISE DE OPERAÇÕES DE CRÉDITO." },;   
								{ "98" ,"1509  " 	, "   " , "LEASING DE QUAISQUER BENS, INCLUSIVE CESSÃO DE DIREITOS E OBRIGAÇÕES, ALTERAÇÃO DE CONTRATO, E DEMAIS SERVIÇOS RELACIONADOS AO LEASING." },;   
								{ "98" ,"1510  " 	, "   " , "SERVIÇOS RELACIONADOS A RECEBIMENTOS OU PAGAMENTOS EM GERAL, DE TÍTULOS QUAISQUER." },;   
								{ "98" ,"1511  " 	, "   " , "DEVOLUÇÃO DE TÍTULOS, PROTESTO DE TÍTULOS, SUSTAÇÃO DE PROTESTO, MANUTENÇÃO DE TÍTULOS, REAPRESENTAÇÃO DE TÍTULOS." },;   
								{ "98" ,"1512  " 	, "   " , "CUSTÓDIA EM GERAL, INCLUSIVE DE TÍTULOS E VALORES MOBILIÁRIOS." },;   
								{ "98" ,"1513  " 	, "   " , "SERVIÇOS RELACIONADOS A OPERAÇÕES DE CÂMBIO EM GERAL." },;   
								{ "98" ,"1514  " 	, "   " , "FORNECIMENTO, EMISSÃO, REEMISSÃO E MANUTENÇÃO DE CARTÃO MAGNÉTICO, CARTÃO DE CRÉDITO, CARTÃO DE DÉBITO, CARTÃO SALÁRIO E CONGÊNERES." },;   
								{ "98" ,"1515  " 	, "   " , "COMPENSAÇÃO DE CHEQUES E TÍTULOS QUAISQUER; SERVIÇOS RELACIONADOS A DEPÓSITO, INCLUSIVE DEPÓSITO IDENTIFICADO." },;   
								{ "98" ,"1516  " 	, "   " , "EMISSÃO, REEMISSÃO, LIQUIDAÇÃO, ALTERAÇÃO, CANCELAMENTO E BAIXA DE ORDENS DE PAGAMENTO, ORDENS DE CRÉDITO E SIMILARES." },;   
								{ "98" ,"1517  " 	, "   " , "EMISSÃO, FORNECIMENTO, DEVOLUÇÃO, SUSTAÇÃO, CANCELAMENTO E OPOSIÇÃO DE CHEQUES QUAISQUER, AVULSO OU POR TALÃO." },;   
								{ "98" ,"1518  " 	, "   " , "SERVIÇOS RELACIONADOS A CRÉDITO IMOBILIÁRIO, AVALIAÇÃO E VISTORIA DE IMÓVEL OU OBRA." },;   
								{ "98" ,"1601  " 	, "   " , "SERVIÇOS DE TRANSPORTE DE NATUREZA MUNICIPAL." },;   
								{ "98" ,"1701  " 	, "   " , "CONSULTORIA DE QUALQUER NATUREZA, NÃO CONTIDA EM OUTROS ITENS DESTA LISTA; ANÁLISE, PESQUISA, COMPILAÇÃO E FORNECIMENTO DE DADOS E INFORMAÇÕES." },;   
								{ "98" ,"1702  " 	, "   " , "DIGITAÇÃO, ESTENOGRAFIA, EXPEDIENTE, SECRETARIA EM GERAL, RESPOSTA AUDÍVEL, REDAÇÃO, EDIÇÃO, INTERPRETAÇÃO, REVISÃO, TRADUÇÃO E CONGÊNERES." },;   
								{ "98" ,"1703  " 	, "   " , "PLANEJAMENTO, COORDENAÇÃO, PROGRAMAÇÃO OU ORGANIZAÇÃO TÉCNICA, FINANCEIRA OU ADMINISTRATIVA." },;   
								{ "98" ,"1704  " 	, "   " , "RECRUTAMENTO, AGENCIAMENTO, SELEÇÃO E COLOCAÇÃO DE MÃO-DE-OBRA." },;   
								{ "98" ,"1705  " 	, "   " , "FORNECIMENTO DE MÃO-DE-OBRA, MESMO EM CARÁTER TEMPORÁRIO, INCLUSIVE DE EMPREGADOS, AVULSOS OU TEMPORÁRIOS, CONTRATADOS PELO PRESTADOR DE SERVIÇO." },;   
								{ "98" ,"1706  " 	, "   " , "PROPAGANDA E PUBLICIDADE, PLANEJAMENTO DE CAMPANHAS OU SISTEMAS DE PUBLICIDADE, ELABORAÇÃO DE DEMAIS MATERIAIS PUBLICITÁRIOS." },;   
								{ "98" ,"1708  " 	, "   " , "FRANQUIA (FRANCHISING)." },;   
								{ "98" ,"1709  " 	, "   " , "PERÍCIAS, LAUDOS, EXAMES TÉCNICOS E ANÁLISES TÉCNICAS." },;   
								{ "98" ,"1710  " 	, "   " , "PLANEJAMENTO, ORGANIZAÇÃO E ADMINISTRAÇÃO DE FEIRAS, EXPOSIÇÕES, CONGRESSOS E CONGÊNERES." },;   
								{ "98" ,"1711  " 	, "   " , "ORGANIZAÇÃO DE FESTAS E RECEPÇÕES; BUFÊ (EXCETO O FORNECIMENTO DE ALIMENTAÇÃO E BEBIDAS, QUE FICA SUJEITO AO ICMS)." },;   
								{ "98" ,"1712  " 	, "   " , "ADMINISTRAÇÃO EM GERAL, INCLUSIVE DE BENS E NEGÓCIOS DE TERCEIROS." },;   
								{ "98" ,"1713  " 	, "   " , "LEILÃO E CONGÊNERES." },;   
								{ "98" ,"1714  " 	, "   " , "ADVOCACIA." },;   
								{ "98" ,"1715  " 	, "   " , "ARBITRAGEM DE QUALQUER ESPÉCIE, INCLUSIVE JURÍDICA." },;   
								{ "98" ,"1716  " 	, "   " , "AUDITORIA." },;   
								{ "98" ,"1717  " 	, "   " , "ANÁLISE DE ORGANIZAÇÃO E MÉTODOS." },;   
								{ "98" ,"1718  " 	, "   " , "ATUÁRIA E CÁLCULOS TÉCNICOS DE QUALQUER NATUREZA." },;   
								{ "98" ,"1719  " 	, "   " , "CONTABILIDADE, INCLUSIVE SERVIÇOS TÉCNICOS E AUXILIARES." },;   
								{ "98" ,"1720  " 	, "   " , "CONSULTORIA E ASSESSORIA ECONÔMICA OU FINANCEIRA." },;   
								{ "98" ,"1721  " 	, "   " , "ESTATÍSTICA." },;   
								{ "98" ,"1722  " 	, "   " , "COBRANÇA EM GERAL." },;   
								{ "98" ,"1723  " 	, "   " , "ASSESSORIA, ANÁLISE, CONSULTA, CADASTRO, GERENCIAMENTO DE INFORMAÇÕES, ADMINISTRAÇÃO DE CONTAS A RECEBER OU A PAGAR, RELACIONADOS A FACTORING." },;   
								{ "98" ,"1724  " 	, "   " , "APRESENTAÇÃO DE PALESTRAS, CONFERÊNCIAS, SEMINÁRIOS E CONGÊNERES." },;   
								{ "98" ,"1801  " 	, "   " , "SERVIÇOS DE REGULAÇÃO DE SINISTROS VINCULADOS A CONTRATOS DE SEGUROS; AVALIAÇÃO DE RISCOS PARA COBERTURA DE CONTRATOS DE SEGUROS E CONGÊNERES." },;   
								{ "98" ,"1901  " 	, "   " , "SERVIÇOS DE DISTRIBUIÇÃO E VENDA DE BILHETES E DEMAIS PRODUTOS DE LOTERIA, BINGOS, CARTÕES, PULES OU CUPONS DE APOSTAS, SORTEIOS E CONGÊNERES." },;   
								{ "98" ,"2001  " 	, "   " , "SERVIÇOS PORTUÁRIOS, FERROPORTUÁRIOS, SERVIÇOS DE PRATICAGEM, CAPATAZIA, ARMAZENAGEM DE QUALQUER NATUREZA E CONGÊNERES." },;   
								{ "98" ,"2002  " 	, "   " , "SERVIÇOS AEROPORTUÁRIOS, UTILIZAÇÃO DE AEROPORTO, ARMAZENAGEM DE QUALQUER NATUREZA, CAPATAZIA,  SERVIÇOS ACESSÓRIOS, LOGÍSTICA E CONGÊNERES." },;   
								{ "98" ,"2003  " 	, "   " , "SERVIÇOS DE TERMINAIS RODOVIÁRIOS, FERROVIÁRIOS, METROVIÁRIOS, LOGÍSTICA E CONGÊNERES." },;   
								{ "98" ,"2101  " 	, "   " , "SERVIÇOS DE REGISTROS PÚBLICOS, CARTORÁRIOS E NOTARIAIS." },;   
								{ "98" ,"2201  " 	, "   " , "SERVIÇOS DE EXPLORAÇÃO DE RODOVIA MEDIANTE COBRANÇA DE PREÇO OU PEDÁGIO DOS USUÁRIOS. " },;   
								{ "98" ,"2301  " 	, "   " , "SERVIÇOS DE PROGRAMAÇÃO E COMUNICAÇÃO VISUAL, DESENHO INDUSTRIAL E CONGÊNERES." },;   
								{ "98" ,"2401  " 	, "   " , "SERVIÇOS DE CHAVEIROS, CONFECÇÃO DE CARIMBOS, PLACAS, SINALIZAÇÃO VISUAL, BANNERS, ADESIVOS E CONGÊNERES." },;   
								{ "98" ,"2501  " 	, "   " , "FUNERAIS, INCLUSIVE FORNECIMENTO DE CAIXÃO; ALUGUEL DE CAPELA; TRANSPORTE DO CORPO CADAVÉRICO; FORNECIMENTO DE FLORES E OUTROS PARAMENTOS." },;   
								{ "98" ,"2502  " 	, "   " , "CREMAÇÃO DE CORPOS E PARTES DE CORPOS CADAVÉRICOS." },;   
								{ "98" ,"2503  " 	, "   " , "PLANOS OU CONVÊNIO FUNERÁRIOS." },;   
								{ "98" ,"2504  " 	, "   " , "MANUTENÇÃO E CONSERVAÇÃO DE JAZIGOS E CEMITÉRIOS." },;   
								{ "98" ,"2601  " 	, "   " , "SERVIÇOS DE COLETA, REMESSA OU ENTREGA DE CORRESPONDÊNCIAS, DOCUMENTOS, OBJETOS, BENS OU VALORES; COURRIER E CONGÊNERES." },;
								{ "98" ,"2701  " 	, "   " , "SERVIÇOS DE ASSISTÊNCIA SOCIAL." },;   
								{ "98" ,"2801  " 	, "   " , "SERVIÇOS DE AVALIAÇÃO DE BENS E SERVIÇOS DE QUALQUER NATUREZA." },;   
								{ "98" ,"2901  " 	, "   " , "SERVIÇOS DE BIBLIOTECONOMIA." },;   
								{ "98" ,"3001  " 	, "   " , "SERVIÇOS DE BIOLOGIA, BIOTECNOLOGIA E QUÍMICA." },;   
								{ "98" ,"3101  " 	, "   " , "SERVIÇOS TÉCNICOS EM EDIFICAÇÕES, ELETRÔNICA, ELETROTÉCNICA, MECÂNICA, TELECOMUNICAÇÕES E CONGÊNERES." },;   
								{ "98" ,"3201  " 	, "   " , "SERVIÇOS DE DESENHOS TÉCNICOS." },;   
								{ "98" ,"3301  " 	, "   " , "SERVIÇOS DE DESEMBARAÇO ADUANEIRO, COMISSÁRIOS, DESPACHANTES E CONGÊNERES." },;   
								{ "98" ,"3401  " 	, "   " , "SERVIÇOS DE INVESTIGAÇÕES PARTICULARES, DETETIVES E CONGÊNERES." },;   
								{ "98" ,"3501  " 	, "   " , "SERVIÇOS DE REPORTAGEM, ASSESSORIA DE IMPRENSA, JORNALISMO E RELAÇÕES PÚBLICAS." },;   
								{ "98" ,"3601  " 	, "   " , "SERVIÇOS DE METEOROLOGIA." },;   
								{ "98" ,"3701  " 	, "   " , "SERVIÇOS DE ARTISTAS, ATLETAS, MODELOS E MANEQUINS." },;   
								{ "98" ,"3801  " 	, "   " , "SERVIÇOS DE MUSEOLOGIA." },;   
								{ "98" ,"3901  " 	, "   " , "SERVIÇOS DE OURIVESARIA E LAPIDAÇÃO (QUANDO O MATERIAL FOR FORNECIDO PELO TOMADOR DO SERVIÇO)." },;   
								{ "98" ,"4001  " 	, "   " , "OBRAS DE ARTE SOB ENCOMENDA." },;   
								{ "99" ,"01   " 	, "   " , "OPERACAO TRIBUTAVEL (BASE DE CALCULO = VALOR DA OPERACAO ALIQUOTA NORMAL (CUMULATIVO/NAO CUMULATIVO))" },;
								{ "99" ,"02   " 	, "   " , "OPERACAO TRIBUTAVEL (BASE DE CALCULO = VALOR DA OPERACAO (ALIQUOTA DIFERENCIADA))" },;
								{ "99" ,"03   " 	, "   " , "OPERACAO TRIBUTAVEL (BASE DE CALCULO = QUANTIDADE VENDIDA X ALIQUOTA POR UNIDADE DE PRODUTO)" },;
								{ "99" ,"04   " 	, "   " , "OPERACAO TRIBUTAVEL (TRIBUTACAO MONOFASICA (ALIQUOTA ZERO))" },;
								{ "99" ,"06   " 	, "   " , "OPERACAO TRIBUTAVEL (ALIQUOTA ZERO)" },;
								{ "99" ,"07   " 	, "   " , "OPERACAO ISENTA DA CONTRIBUICAO" },;
								{ "99" ,"08   " 	, "   " , "OPERACAO SEM INCIDENCIA DA CONTRIBUICAO" },;
								{ "99" ,"09   " 	, "   " , "OPERACAO COM SUSPENSAO DA CONTRIBUICAO" } }

nARegs := Len( aRegs )

SX5->(dbSetOrder(1))

FOR nI := 1 TO nARegs
	IF !SX5->(dbSeek(xFilial("SX5")+aRegs[nI][1]+aRegs[nI][2]+aRegs[nI][3]))
		RecLock('SX5',.T.)
		SX5->X5_FILIAL	:= xFilial("SX5")
		SX5->X5_TABELA	:= aRegs[nI][1]
		SX5->X5_CHAVE	:= aRegs[nI][2]
		SX5->X5_ITEM	:= aRegs[nI][3]
		SX5->X5_DESCRI	:= aRegs[nI][4]
		MsUnlock()
	ENDIF
NEXT nI		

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
	Aadd(aAcessos,{.T.,STR0149})	//"Alterar Data-base"
  	If FindFunction("FWGetProduct") .And. FWGetProduct() != "RM"
    	Aadd(aAcessos,{.T.,STR0168})	//"Alterar Cadastros"
    EndIf
	Aadd(aAcessos,{.F.,"Controle de Crédito"})	//"Controle de Crédito"
	Aadd(aAcessos,{.F.,"Visualiza Indicadores de Gestão"})	//"Apresenta Painel"
	Aadd(aAcessos,{.F.,"Visualiza Transações Programadas"})	//"Apresenta Transacoes"	
	Aadd(aAcessos,{.T.,"Liberação de Orçamento"})	//"Liberação de Orçamento"
	Aadd(aAcessos,{.F.,"Liberação de Pedido de Compra"})
	Aadd(aAcessos,{.F.,"Liberação de Contas a Pagar"})
	Aadd(aAcessos,{.F.,"Altera Lançamento Contábil"})
EndIf
Return aAcessos

Function VerSenha(nOper)

If nOper > 0
	Return Subs(cAcesso,nOper,1) == "S"
Else
	Return .F.
EndIf

Function RetModName()
Local aModName := {}

Aadd(aModName,{"COM",STR0014})	//"Compras"
Aadd(aModName,{"EST",STR0026})	//"Estoque"
Aadd(aModName,{"FAT",STR0038})	//"Faturamento"
Aadd(aModName,{"FIN",STR0039})	//"Financeiro"
Aadd(aModName,{"TOOLS",STR0146})	//"Ferramentas"

Return aModName

