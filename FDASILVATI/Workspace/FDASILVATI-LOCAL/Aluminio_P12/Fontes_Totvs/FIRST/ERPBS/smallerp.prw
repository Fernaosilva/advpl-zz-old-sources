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
Public cPaisLoc := GetSmlString("PAISLOC","BRA")

If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM"
	__xchghcons({{"Protheus 8","RM"},{"Protheus","RM"},{"Microsiga","RM Sistemas"}})
EndIf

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
Local dData //projeto BSB
Local cDirBSB, cDirA, cDirB, cDirC //projeto BSB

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
//IncProc()
//SMCNAB()
IncProc()
M040CHECK()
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
If !ChkSmallLic(.T.)
	ChkSmallLic()
EndIf   

IncProc(STR0157)  //"Inicializando configurações do sistema"
SMIniCFG(.F.)

dbSelecTArea("SX6")
lIni400 := GetMv("MV_INIINDC") == "1"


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

DbCloseAll()
Disconnect()

aInfMnu := PswRet()

// Colocada verificacao temporaria "hard code" para liberar acesso ao Administrador 

If LEN(aInfMnu) > 2 .And. ( !Empty( Ascan( aInfMnu[4], "FIN" ) ) .Or. aInfMnu[1] == "000000" )  

	If lIni400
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
		
			SDMENUITEM STR0001  //"Cadastros"
			SDMENU
				SDMENUITEM STR0002 	LOCKED ACTION "SM1A010" //"Pessoas"
				SDMENUITEM STR0003 	LOCKED ACTION "SM1A040" //"Endereços Alternativos"
				SDMENUITEM STR0004 	LOCKED ACTION "SM1A020" //"Bancos"
			   SDMENUITEM STR0175 	LOCKED ACTION "SM1A190" //"Convenio Bco-Empresa"
				SDMENUITEM STR0005 	LOCKED ACTION "SM1A030" //"Categorias Financeiras"
				SDMENUITEM STR0120   LOCKED ACTION "SM1A090" //"Exercicios" 
				SDMENUITEM STR0006 	LOCKED ACTION "SM1A050" //"Moedas"
				SDMENUITEM STR0007 	LOCKED ACTION "SM1A060" //"Feriados"
				SDMENUITEM STR0163 	LOCKED ACTION "SM1A170" //"Regioes"						
				SDMENUITEM STR0166 	LOCKED ACTION "SM1A180" //"Ramo de Atividade"
		        SDMENUITEM STR0008 	LOCKED ACTION "SM2A030" //"Unidades Medida"  
		        SDMENUITEM STR0169 	LOCKED ACTION "SM2A110" //"Armazéns"
		        SDMENUITEM STR0009 	LOCKED ACTION "SM2A020" //"Grupo de Produtos"
		        SDMENUITEM STR0010 	LOCKED ACTION "SM2A010" //"Produtos"
				SDMENUITEM STR0011 	LOCKED ACTION "SM2A040" //"Condição de Pagamento"
				SDMENUITEM STR0012 	LOCKED ACTION "SM2A050" PAISLOC "BRA"  //"Tipos de Entrada/Saida"
				SDMENUITEM STR0012 	LOCKED ACTION "SM2A051" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Tipos de Entrada/Saida"		
				SDMENUITEM STR0013 	LOCKED ACTION "SM2A060" //"CFOP"
				SDMENUITEM STR0068 	LOCKED ACTION "SM2A070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impostos"				
				SDMENUITEM STR0076 	LOCKED ACTION "SM2A080" PAISLOC "ARG" //"Ret. Percep. Imposto"
				SDMENUITEM STR0077 	LOCKED ACTION "SM2A081" PAISLOC "MEX/URU" //"Excecao Fiscal"   
				SDMENUITEM STR0098 	LOCKED ACTION "SM2A084" PAISLOC "PAR" //"Retencao de Impostos" 
				SDMENUITEM STR0078 	LOCKED ACTION "SM2A082" PAISLOC "COL" //"ImpostoxZ.Fiscal"      		     				    
				SDMENUITEM STR0078 	LOCKED ACTION "SM2A083" PAISLOC "EUA" //"ImpostoxZ.Fiscal"      		
				SDMENUITEM STR0103 	LOCKED ACTION "SM2A100" PAISLOC "DOM/URU" //"Grupo de Tributacao"    		
				SDMENUITEM STR0077 	LOCKED ACTION "SM2A090" PAISLOC "DOM" //"Excecao Fiscal"   
		
				If CompanyInfo("OCCURS") == "S"
					SDMENUITEM STR0115  LOCKED//"Ocorrências"
					SDMENU
						SDMENUITEM  STR0116  LOCKED ACTION "SM1A070" // "Tipos de Ocorrências"
						SDMENUITEM  STR0117  LOCKED ACTION "SM1A080" // "Registro de Ocorrências"
					SDENDMENU				
				EndIf      
				
				/*
				SDMENUITEM STR0189 LOCKED //"Centro de custo"	  
				SDMENU
					SDMENUITEM STR0189 LOCKED ACTION "SM1A200" //"Centro de custo"	  
					SDMENUITEM STR0190 LOCKED ACTION "SM1A210" //"Criterios de Rateio	  
				SDENDMENU
				*/
				  
          /*
	   			SDMENUITEM STR0131  LOCKED //"CNAB"
					SDMENU
						SDMENUITEM STR0132  LOCKED ACTION "SM1A100" //"Parametros Bancos"
						SDMENUITEM STR0133  LOCKED ACTION "SM1A110" //"Ocorrencias CNAB"
						SDMENUITEM STR0134  LOCKED ACTION "SM1A120" //"Rejeicoes CNAB"
//						SDMENUITEM STR0135 	ACTION "SM1A130" //"Tipos de Titulos"
//						SDMENUITEM STR0136 	ACTION "SM1A140" //"Ocorr.CNAB Bancos x Sistema"
//						SDMENUITEM STR0137  ACTION "SM1A150"  //"Situacao de Cobranca" 
						SDMENUITEM STR0142  LOCKED //"Configuracoes CNAB"
						SDMENU
//						SDMENUITEM STR0139	ACTION "SM1G014"  //"Config.-CNAB a Receber"
							SDMENUITEM STR0173  LOCKED ACTION "CFGX044"  //"Arquivo Pagamentos (REM/RET)"
							SDMENUITEM STR0176  LOCKED ACTION "CFGX045"  //"Arquivo Cobranca (Remessa)"
							SDMENUITEM STR0177  LOCKED ACTION "CFGX046"  //"Arquivo Cobranca (Retorno)"
//							SDMENUITEM STR0140	ACTION "SM1G043"  //"Config.-CNAB a Pagar"   
//							SDMENUITEM STR0141	ACTION "SM1G049"  //"Config.-CNAB Modelo 2"
						SDENDMENU
					SDENDMENU  
					*/
					    
			SDENDMENU                                                                            
			   
		
			SDMENUITEM STR0014  LOCKED MODNAME "COM" //"Compras"
			SDMENU
			
				SDMENUITEM STR0015  LOCKED //"Atualizações"
				SDMENU
				
					SDMENUITEM STR0016  LOCKED ACTION "SM2M010" //"Solicit. de Compras"
					SDMENUITEM STR0017  LOCKED ACTION "SM2M020" //"Solic.p/Ponto Pedido"
					SDMENUITEM STR0018  LOCKED ACTION "SM2M030" //"Pedido de Compra"
					SDMENUITEM  {|| ChkRem(1)}  LOCKED ACTION "SM2M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
					SDMENUITEM  {|| ChkRem(2)}  LOCKED ACTION "SM2M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      			
					SDMENUITEM STR0019  LOCKED ACTION "SM2M040" //"Documento de Entrada"
					SDMENUITEM STR0070  LOCKED ACTION "SM2M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Fornec."			   
					SDMENUITEM STR0071  LOCKED ACTION "SM2M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Fornec."						
				SDENDMENU
		
				SDMENUITEM STR0020  LOCKED //"Consultas"
				SDMENU
				
					SDMENUITEM STR0022  LOCKED ACTION "SM2C010" //"Acomp.Solic.de Compras"
					SDMENUITEM STR0023  LOCKED ACTION "SM2C020" //"Acomp.Ped. de Compras"
					SDMENUITEM STR0024  LOCKED ACTION "SM2C040" //"Boletim de Entrada"
					SDMENUITEM STR0018  LOCKED ACTION "SM2C050" //"Pedido de Compra"
					SDMENUITEM {|| ChkRem(3)}  LOCKED ACTION "SM2C070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Entrada"															
					SDMENUITEM STR0025 	LOCKED ACTION "SM2C060" //"Rel. Notas Fiscais"			
					SDMENUITEM {|| ChkRem(5)}  LOCKED ACTION "U_IMPRREM" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impressao de Remito"                        			
					SDMENUITEM STR0089  LOCKED ACTION "U_IMPRNF" //"Impressao da NF"			
					SDMENUITEM STR0104  LOCKED ACTION "SM2C080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
					SDMENUITEM STR0114  LOCKED ACTION "U_IMPRCOMP" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    	
				SDENDMENU
			SDENDMENU
		
			SDMENUITEM STR0026  LOCKED MODNAME "EST" //"Estoque"
			SDMENU
		
				SDMENUITEM STR0015  LOCKED //"Atualizações"
				SDMENU
				
					SDMENUITEM STR0062  LOCKED ACTION "SM3M010" //"Tipo de Movimentação"
					SDMENUITEM STR0027  LOCKED ACTION "SM3M020" //"Saldos Iniciais"
					SDMENUITEM STR0028  LOCKED ACTION "SM3M030" //"Saldos em Estoque"
					SDMENUITEM STR0030  LOCKED ACTION "SM3M040" //"Internos"
					SDMENUITEM STR0029  LOCKED ACTION "SM3M050" //"Estrutura"
					SDMENUITEM STR0031  LOCKED ACTION "SM3M060" //"Ordem de Produção"
					SDMENUITEM STR0032  LOCKED ACTION "SM3M070" //"Ajuste de Empenhos"
					SDMENUITEM STR0033  LOCKED ACTION "SM3M080" //"Transferência"
					SDMENUITEM STR0108  LOCKED ACTION "SM3M100" //"Recálculo Sdo Estoque" 
					SDMENUITEM STR0127  LOCKED ACTION "SM3M320" //"Custo de Reposição"
					SDMENUITEM STR0088  LOCKED ACTION "SM3M090" //"Fechamento"
				SDENDMENU
		
				SDMENUITEM STR0020  LOCKED //"Consultas"
				SDMENU
		
					SDMENUITEM STR0021  LOCKED ACTION "SM3C010" //"Consulta Produto"
					SDMENUITEM STR0029  LOCKED ACTION "SM3C020" //"Estrutura"
					SDMENUITEM STR0028  LOCKED ACTION "SM3C050" //"Saldos em Estoque"
					SDMENUITEM STR0037  LOCKED ACTION "SM3C900"  //"Kardex"
					SDMENUITEM STR0165  LOCKED ACTION "SM3C910"  //"Kardex por Dia"				
	            	SDMENUITEM STR0031  LOCKED ACTION "SM3C820"  //"Ordem de Produção"          
				SDENDMENU
			SDENDMENU
		
			SDMENUITEM STR0038  LOCKED MODNAME "FAT" //"Faturamento"
			SDMENU
		
				SDMENUITEM STR0015  LOCKED //"Atualizações"
				SDMENU
					SDMENUITEM STR0065  LOCKED ACTION "SM4M010"  //"Pedido de Venda"
					SDMENUITEM {|| ChkRem(1)}  LOCKED ACTION "SM4M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
					SDMENUITEM {|| ChkRem(2)}  LOCKED ACTION "SM4M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      						
					SDMENUITEM STR0067  LOCKED ACTION "SM4M030" //"Documento de Saida"
					SDMENUITEM STR0128  LOCKED ACTION "SM3M110" //"Formação Preço de Venda"
					SDMENUITEM STR0087  LOCKED ACTION "SM4M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Fat. Automatica"			
					SDMENUITEM STR0072  LOCKED ACTION "SM4M040" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Cliente"						
					SDMENUITEM STR0073  LOCKED ACTION "SM4M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Cliente"			      			
				SDENDMENU
		
				SDMENUITEM STR0020  LOCKED //"Consultas"
		                           
				SDMENU
					SDMENUITEM {|| ChkRem(4)}  LOCKED ACTION "SM4C050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Saida"														
					SDMENUITEM STR0084 LOCKED ACTION "SM4C030" //"Consulta NF Saída"
					SDMENUITEM STR0085 LOCKED ACTION "SM4C040" //"Relatorio Comissões" 
					SDMENUITEM STR0162 LOCKED ACTION "SM4C070" //"Relatorio Vendas"								
					SDMENUITEM STR0125 LOCKED ACTION "U_IMPRPED" //"Impressao do Pedido Venda"
					SDMENUITEM STR0089 LOCKED ACTION "U_IMPRNF" //"Impressao da NF"
					SDMENUITEM STR0104 LOCKED ACTION "SM4C060"   PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
					SDMENUITEM STR0114 LOCKED ACTION "U_IMPRFAT" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    				
				SDENDMENU
		
			SDENDMENU
		
			SDMENUITEM STR0039  LOCKED MODNAME "FIN" //"Financeiro"
			SDMENU
		
				SDMENUITEM STR0015  LOCKED //"Atualizações"
				SDMENU
		
					SDMENUITEM STR0040  LOCKED ACTION "SM1M010" //"Ctas a Receber"
					SDMENUITEM STR0041  LOCKED ACTION "SM1M020" //"Ctas a Pagar" 
					SDMENUITEM STR0170  LOCKED ACTION "SM1M130" //"Manut. Comissões"
					SDMENUITEM STR0042  LOCKED ACTION "SM1M060" //"Saldos Bancários"
					SDMENUITEM STR0043  LOCKED ACTION "SM1M030" //"Mov. Bancário"
					SDMENUITEM STR0044  LOCKED ACTION "SM1M040" //"Transações Prog."
	//				SDMENUITEM STR0045 ACTION "SM1M050" //"Orçamentos"
					SDMENUITEM STR0121  LOCKED ACTION "SM1M110" //"OrctoXExercicio"
					SDMENUITEM STR0106  LOCKED ACTION "SM1M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Ordem de Pago"			
					SDMENUITEM STR0092  LOCKED ACTION "SM1M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Recibo"						
					SDMENUITEM STR0097  LOCKED ACTION "SM1M090" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Compensacao de Titulos" 			
					SDMENUITEM STR0109  LOCKED ACTION "SM1M100" //"Recálculo Sdo Bancário"
					SDMENUITEM STR0153  LOCKED ACTION "SM1M300" //"Importação de Arquivos QIF"

//				SDMENUITEM STR0138	ACTION "SM1M120" //"Bordero Cobranca"
					SDMENUITEM STR0143 	LOCKED 						//"Comunicacao Bancaria - CNAB"
					SDMENU
						SDMENUITEM STR0179  LOCKED  							//"Pagamentos"
						SDMENU
							SDMENUITEM STR0171  LOCKED ACTION "SM1M240" //"Bordero de Pagamentos"
							SDMENUITEM STR0172  LOCKED ACTION "M240SIS" //"Gera Arq.Remessa Pagamentos"
							SDMENUITEM STR0174  LOCKED ACTION "SM1M250" //"Trata Arq.Retorno Pagamentos"
							SDMENUITEM STR0183  LOCKED ACTION "SM1M251" //"Historico Remessa Pagamentos"
						SDENDMENU
						SDMENUITEM STR0180  LOCKED 						//"Cobranca"
						SDMENU
							SDMENUITEM STR0178  LOCKED ACTION "SM1M260" //"Bordero de Cobranca"
							SDMENUITEM STR0181  LOCKED ACTION "M260SIS" //"Gera Arq.Remessa Cobranca"
							SDMENUITEM STR0182  LOCKED ACTION "SM1M280"	//"Trata Arq.Retorno Cobranca" 
							SDMENUITEM STR0184  LOCKED ACTION "SM1M281" //"Historico titulos tratados"
						SDENDMENU
					SDENDMENU	
				SDENDMENU	
	
				SDMENUITEM STR0020  LOCKED //"Consultas"
				SDMENU
				
					SDMENUITEM STR0047  LOCKED ACTION "SM1C020" //"Fluxo de Caixa"
					SDMENUITEM STR0048  LOCKED ACTION "SM1C030" //"Extrato Bancário"
					SDMENUITEM STR0049  LOCKED ACTION "SM1C040" //"Títulos a Receber"
					SDMENUITEM STR0050  LOCKED ACTION "SM1C050" //"Títulos a Pagar"
					SDMENUITEM STR0051  LOCKED ACTION "SM1C060" //"Títulos Baixados"
	//				SDMENUITEM STR0091	ACTION "SM1C070" //"Orcado x Real"
					SDMENUITEM STR0121  LOCKED ACTION "SM1C100" //"Relatorio OrctoXExercicio"
	           		SDMENUITEM STR0160  LOCKED ACTION "SM1C110" //"Rastreamento de recebimentos"
	            	SDMENUITEM STR0161  LOCKED ACTION "SM1C120" //"Rastreamento por baixas" 
					SDMENUITEM STR0159  LOCKED ACTION "u_IMPRBOL" //"Boleto Bancario"
					SDMENUITEM STR0090  LOCKED ACTION "SM1C080"      PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Listagem Ordem Pago
					SDMENUITEM STR0111  LOCKED ACTION "SM1C090"      PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Listagem Recibo
					SDMENUITEM STR0105  LOCKED ACTION "U_IMPROP"     PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Impr. Ordem Pago
					SDMENUITEM STR0107  LOCKED ACTION "U_IMPRREC"    PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Impr. Recibo
					SDMENUITEM STR0110  LOCKED ACTION "U_IMPRRETIB"  PAISLOC "ARG"  //"Certif. Retenc. IB"
					SDMENUITEM STR0112  LOCKED ACTION "U_IMPRRETGAN" PAISLOC "ARG"  //"Certif. Retenc. Gananc."    
					SDMENUITEM STR0185  LOCKED ACTION "SM1C150" //"Títulos - Bordero"
					SDMENUITEM STR0186  LOCKED ACTION "SM1C160" //"Títulos - CNAB"
					SDMENUITEM STR0192  LOCKED ACTION "SM1C140" //"Cheques"
					SDMENUITEM STR0193  LOCKED ACTION "SM1C170" //"Lanc. C.Custo"
				SDENDMENU
		
			SDENDMENU
		
			SDMENUITEM STR0146  LOCKED MODNAME "TOOLS" //"Ferramentas"
			SDMENU
	
	
			If nRemoteType == 1
		   		SDMENUITEM STR0122  LOCKED ACTION "Sm_Word"          //"Integracao Microsoft Word"
				SDMENUITEM STR0124  LOCKED ACTION "M1A010Imp()"      //"Integracao Microsoft OutLook"
				SDMENUITEM STR0123  LOCKED //"Integracao Microsoft Excel"
				SDMENU
	
					SDMENUITEM STR0150  LOCKED ACTION "APEXCEL" //"Abrir planilha pelo MS-Excel"
					SDMENUITEM STR0151  LOCKED // "Planilhas padrões" 
						SDMENU
						For ni := 1 To Len(aDocs)
							SDMENUITEM Capital(APDocName(aDocs[ni])) ACTION "APDOCEXEC('" + aDocs[ni] + "')"
						Next
						SDENDMENU
			
				SDENDMENU
			EndIf
				// Caso haja alteracao na ordem do menu Financeira(0004) analisar
				// este fonte e o SM1M400.PRW
				SDMENUITEM STR0158  LOCKED ACTION "SM1M400" //"Indicadores de Gestão"    
				//SDMENUITEM STR0191 LOCKED ACTION "SMView" //"Consulta relacional" 
				SDMENUITEM "Exportar dados" LOCKED ACTION "SMExpTXT" //"Exportar Dados"
			
			SDENDMENU		
			
			
			
			SDMENUITEM STR0129  LOCKED //"Miscelânea"
			SDMENU
				If !lIsRm
					SDMENUITEM STR0130  LOCKED ACTION "SMEXPORT"  //"Exp.Dados p/ Master/PyME" 
				Endif
	//				SDMENUITEM STR0164 ACTION "SMGERINFO"  //"Bonagura"								
					SDMENUITEM STR0147  LOCKED ACTION "SM4A010" //"Configurador Layout Impressao"
					SDMENUITEM STR0148  LOCKED ACTION "SM1A160"  //"Campos para Layout de Impressao"
					SDMENUITEM STR0152  LOCKED ACTION "SMIniCFG" //"Assistente de Configuracoes"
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

	For ni := 1 To Len(__aMainMenu)
		//If __aMainMenu[ni][4] .or. IsAdmin(cUsuario()) codigo antigo que nao funcionava
		If (aScan(aInfo[4],__aMainMenu[ni,6]) > 0) .or. IsAdmin(cUsuario())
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
Return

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

NewMv("MV_GERIMPV",nCalcImpV,"N","Determina se a Empresa vai utilizar roteiro para calculo de Impostos Variaveis (Internacionalização)",;	// PORTUGUES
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


// Parametro utilizado para configurar o centro de custo
NewMv("MV_MASCCUS","222","C","Definicao da mascara do Centro de Custo. Informar o número de digitos para cada nivel",; // PORTUGUES
							"Devera ser	Definicion de la mascara del centro de costo. Informarse el numero de digitos para cada nivel.",; // ESPANHOL
							"Define the Cost Center mask. The number of digits for each level must be informed.")  // INGLES		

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


//Projeto BSB  
NewMv("MV_BANCO", "033","C",			"Codigo do Banco Santander",;	// PORTUGUES
									 			"Codigo do Banco Santander",; // ESPANHOL
												"Codigo do Banco Santander" )	// INGLES

NewMv("MV_DIRLOC","\Arquivos_BSB\","C",	"Nome do diretorio de armazenamento dos arquivos .txt BSB",;	// PORTUGUES
												"Nome do diretorio de armazenamento dos arquivos .txt BSB",; // ESPANHOL
												"Nome do diretorio de armazenamento dos arquivos .txt BSB" )	// INGLES
												
NewMv("MV_DRCNAB","C:\SANTANDER_TOTVS\"	,"C",	"Nome do diretorio de armazenamento dos arquivos .CNAB",;	// PORTUGUES
																"Nome do diretorio de armazenamento dos arquivos .CNAB",; // ESPANHOL
																"Nome do diretorio de armazenamento dos arquivos .CNAB" )	// INGLES

NewMv("MV_NUMBORP","000000","C",		"Numero Sequencia de Borderos de Pagamentos",;	// PORTUGUES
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


NewMv("MV_CODBAR","N","C","Define se utiliza leitor de codigo de barras para dar entrada e saida de NF e producao N-Nao utiliza, S-Utiliza ",;// PORTUGUES
"Define se utiliza leitor de codigo de barras para dar entrada e saida de NF e producao N-Nao utiliza, S-Utiliza ",; // ESPANHOL
"Define se utiliza leitor de codigo de barras para dar entrada e saida de NF e producao N-Nao utiliza, S-Utiliza " )// INGLES

NewMv("MV_PEDCRE","N","C","Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao.",;	 // PORTUGUES
								   "Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao.",; // ESPANHOL
								   "Considera pedidos de venda colocados e em aberto para compor o limite de credito. Conteudo deve ser (S) Sim ou (N) Nao." ) // INGLES
											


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


Function CreateSX5()
                         
//{ "58" ,"11" , "   " , "PAGAMENTO DE CONTAS E TRIBUTOS COM COD.BARRAS" },;
                         
LOCAL nARegs 
LOCAL nI
LOCAL	aRegs	 	:=	{	{ "58" ,"01" , "000" , "CREDITO EM CONTA CORRENTE" },;
							{ "58" ,"03" , "700" , "TRASNFERENCIAS BANCARIAS - DOC" },;
							{ "58" ,"03" , "018" , "TRASNFERENCIAS BANCARIAS - TED CIP" },;
							{ "58" ,"05" , "   " , "CREDITO EM CONTA POUPACA" },;
							{ "58" ,"10" , "   " , "ORDEM DE PAGAMENTO" },;
							{ "58" ,"30" , "   " , "LIQUIDACAO DE TITULOS SANTANDER" },;
							{ "58" ,"31" , "   " , "LIQUIDACAO DE TITULOS OUTRO BANCO" },;
							{ "59" ,"01" , "   " , "CREDITO EM CONTA CORRENTE" },;
							{ "59" ,"02" , "   " , "PAGAMENTO DE ALUGUEL/CONDOMINIO" },;
							{ "59" ,"03" , "   " , "PAGAMENTO DE DUPLICATAS E TITULOS" },;
							{ "59" ,"04" , "   " , "PAGAMENTO DE DIVIDENDOS" },;
							{ "59" ,"05" , "   " , "PAGAMENTO DE MENSALIDADES ESCOLARES" },;
							{ "59" ,"06" , "   " , "PAGAMENTO DE SALARIOS" },;
							{ "59" ,"07" , "   " , "PAGAMENTO A FORNECEDORES / HONORARIOS" },;
							{ "59" ,"08" , "   " , "PAGAMENTO DE CAMBIO / FUNDOS / BOLSAS" },;
							{ "59" ,"09" , "   " , "REPASSE DE ARRECADACAO / PAGAMENTO DE TRIBUTOS" },;
							{ "59" ,"11" , "   " , "DOC / TED PARA POUPANCA" },;
							{ "59" ,"12" , "   " , "DOC / TED PARA DEPOSITO JUDICIAL" },;
							{ "59" ,"13" , "   " , "PENSAO ALIMENTICIA" },;
							{ "59" ,"14" , "   " , "RESTITUICAO DE IMPOSTO DE RENDA" },;
							{ "59" ,"99" , "   " , "OUTROS" },;
							{ "60" ,"01" , "   " , "ENTRADA DE TITULOS" },;
							{ "60" ,"02" , "   " , "PEDIDO DE BAIXA" },;
							{ "60" ,"04" , "   " , "CONCESSAO DE ABATIMENTO" },;
							{ "60" ,"05" , "   " , "CANCELAMENTO DE ABATIMENTO" },;
							{ "60" ,"06" , "   " , "ALTERACAO DE VENCIMENTO" },;
							{ "60" ,"07" , "   " , "ALTERACAO SEU NUMERO" },;
							{ "60" ,"09" , "   " , "PEDIDO DE PROTESTO" },;
							{ "60" ,"18" , "   " , "PEDIDO DE SUSTACAI DE PROTESTO" },;
							{ "60" ,"10" , "   " , "CONCESSAO DE DESCONTO" },;
							{ "60" ,"11" , "   " , "CANCELAMENTO DE DESCONTO" },;
							{ "60" ,"02" , "   " , "ALTERACAO DE OUTROS DADOS" },;
							{ "61" ,"02" , "   " , "DM - DUPLICATA MERCANTIL" },;
							{ "61" ,"04" , "   " , "DS - DUPLICATA DE SERVICO" },;
							{ "61" ,"12" , "   " , "NP - NOTA PROMISSORIA" },;
							{ "61" ,"13" , "   " , "NR - NOTA PROMISSORIA RURAL" },;
							{ "61" ,"17" , "   " , "RC - RECIBO" },;
							{ "61" ,"97" , "   " , "CH - CHEQUE" },;
							{ "61" ,"98" , "   " , "ND - NOTA PROMISSORIA DIRETA" } }

nARegs := Len( aRegs )

SX5->(dbSetOrder(1))

FOR nI := 1 TO nARegs
	IF !SX5->(dbSeek(xFilial("SX5")+aRegs[nI][1]+aRegs[nI][2]+aRegs[nI][3]))
		RecLock('SX5',.T.)
		SX5->X5_FILIAL := xFilial("SX5")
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
	Aadd(aAcessos,{.T.,STR0168})	//"Alterar Cadastros"
	Aadd(aAcessos,{.F.,"Controle de Crédito"})	//"Controle de Crédito"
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
