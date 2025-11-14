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

SetSmallEnv()
LoadMenu(.T.)

__oMainApp := SApplication():New()
__oMainApp:bValid := {|| Final(,,.T.)}
__oMainApp:bKillApp := {|| Final()}
__oMainApp:bInit  := {|| Processa({|| MainInit()},"Inicializando ambiente...") }
__oMainApp:SetMenu(__aMainMenu)
__oMainApp:Activate(cUser,cPassword)
Return

//----------------------------------------

Function MainInit()
Local lIni400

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
M040CHECK()
IncProc()
M1A090Pop_Exerc()
IncProc()
ChkSF5()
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

DEFAULT lMain := .F.

If lMain
	aDocs := APDirDocs()

	SDMENU __aMainMenu
	
		SDMENUITEM STR0001 LOCKED	//"Cadastros"
		SDMENU
			SDMENUITEM STR0002	ACTION "SM1A010" //"Pessoas"
			SDMENUITEM STR0003	ACTION "SM1A040" //"Endereços Alternativos"
			SDMENUITEM STR0004	ACTION "SM1A020" //"Bancos"
			SDMENUITEM STR0005	ACTION "SM1A030" //"Categorias Financeiras"
			SDMENUITEM STR0120  ACTION "SM1A090" //"Exercicios" 
			SDMENUITEM STR0006	ACTION "SM1A050" //"Moedas"
			SDMENUITEM STR0007	ACTION "SM1A060" //"Feriados"
			SDMENUITEM STR0163	ACTION "SM1A170" //"Regioes"						
	        SDMENUITEM STR0008	ACTION "SM2A030" //"Unidades Medida"
	        SDMENUITEM STR0009	ACTION "SM2A020" //"Grupo de Produtos"
	        SDMENUITEM STR0010	ACTION "SM2A010" //"Produtos"
			SDMENUITEM STR0011	ACTION "SM2A040" //"Condição de Pagamento"
			SDMENUITEM STR0012	ACTION "SM2A050" PAISLOC "BRA"  //"Tipos de Entrada/Saida"
			SDMENUITEM STR0012	ACTION "SM2A051" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Tipos de Entrada/Saida"		
			SDMENUITEM STR0013	ACTION "SM2A060" //"CFOP"
			SDMENUITEM STR0068	ACTION "SM2A070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impostos"				
			SDMENUITEM STR0076	ACTION "SM2A080" PAISLOC "ARG" //"Ret. Percep. Imposto"
			SDMENUITEM STR0077	ACTION "SM2A081" PAISLOC "MEX/URU" //"Excecao Fiscal"   
			SDMENUITEM STR0098	ACTION "SM2A084" PAISLOC "PAR" //"Retencao de Impostos" 
			SDMENUITEM STR0078	ACTION "SM2A082" PAISLOC "COL" //"ImpostoxZ.Fiscal"      		     				    
			SDMENUITEM STR0078	ACTION "SM2A083" PAISLOC "EUA" //"ImpostoxZ.Fiscal"      		
			SDMENUITEM STR0103	ACTION "SM2A100" PAISLOC "DOM/URU" //"Grupo de Tributacao"    		
			SDMENUITEM STR0077	ACTION "SM2A090" PAISLOC "DOM" //"Excecao Fiscal"   	
	
			If CompanyInfo("OCCURS") == "S"
				SDMENUITEM STR0115 //"Ocorrências"
				SDMENU
					SDMENUITEM  STR0116 ACTION "SM1A070" // "Tipos de Ocorrências"
					SDMENUITEM  STR0117 ACTION "SM1A080" // "Registro de Ocorrências"
				SDENDMENU				
			EndIf        
/*
------------------------------------------------------------------------------------------
			SDMENUITEM STR0131 //"CNAB"
				SDMENU
					SDMENUITEM STR0132 	ACTION "SM1A100" //"Parametros Bancos"
					SDMENUITEM STR0133 	ACTION "SM1A110" //"Ocorrencias CNAB"
					SDMENUITEM STR0134 	ACTION "SM1A120" //"Rejeicoes CNAB"
					SDMENUITEM STR0135 	ACTION "SM1A130" //"Tipos de Titulos"
					SDMENUITEM STR0136 	ACTION "SM1A140" //"Ocorr.CNAB Bancos x Sistema"
					SDMENUITEM STR0137 ACTION "SM1A150"  //"Situacao de Cobranca"
					SDMENUITEM STR0142//"Configuracoes CNAB"
					SDMENU
						SDMENUITEM STR0139	ACTION "SM1G014"  //"Config.-CNAB a Receber"
						SDMENUITEM STR0140	ACTION "SM1G043"  //"Config.-CNAB a Pagar"
						SDMENUITEM STR0141	ACTION "SM1G049"  //"Config.-CNAB Modelo 2"
					SDENDMENU
				SDENDMENU
------------------------------------------------------------------------------------------
*/
		SDENDMENU                                                                            

		SDMENUITEM STR0014 MODNAME "COM" //"Compras"
		
		SDMENU
		
			SDMENUITEM STR0015 //"Atualizações"
			SDMENU
			
				SDMENUITEM STR0016	ACTION "SM2M010" //"Solicit. de Compras"
				SDMENUITEM STR0017	ACTION "SM2M020" //"Solic.p/Ponto Pedido"
				SDMENUITEM STR0018	ACTION "SM2M030" //"Pedido de Compra"
				SDMENUITEM {|| ChkRem(1)} ACTION "SM2M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
				SDMENUITEM {|| ChkRem(2)} ACTION "SM2M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      			
				SDMENUITEM STR0019	ACTION "SM2M040" //"Documento de Entrada"
				SDMENUITEM STR0070	ACTION "SM2M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Fornec."			   
				SDMENUITEM STR0071	ACTION "SM2M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Fornec."						
			SDENDMENU
	
			SDMENUITEM STR0020 //"Consultas"
			SDMENU
			
				SDMENUITEM STR0022	ACTION "SM2C010" //"Acomp.Solic.de Compras"
				SDMENUITEM STR0023	ACTION "SM2C020" //"Acomp.Ped. de Compras"
				SDMENUITEM STR0024	ACTION "SM2C040" //"Boletim de Entrada"
				SDMENUITEM STR0018	ACTION "SM2C050" //"Pedido de Compra"
				SDMENUITEM {|| ChkRem(3)} ACTION "SM2C070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Entrada"															
				SDMENUITEM STR0025	ACTION "SM2C060" //"Rel. Notas Fiscais"			
				SDMENUITEM {|| ChkRem(5)} ACTION "U_IMPRREM" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impressao de Remito"                        			
				SDMENUITEM STR0089  ACTION "U_IMPRNF" //"Impressao da NF"			
				SDMENUITEM STR0104  ACTION "SM2C080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
				SDMENUITEM STR0114  ACTION "U_IMPRCOMP" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    	
			SDENDMENU
		SDENDMENU
	
		SDMENUITEM STR0026 MODNAME "EST" //"Estoque"		
		
		SDMENU
	
			SDMENUITEM STR0015 //"Atualizações"
			SDMENU
			
				SDMENUITEM STR0062	ACTION "SM3M010" //"Tipo de Movimentação"
				SDMENUITEM STR0027	ACTION "SM3M020" //"Saldos Iniciais"
				SDMENUITEM STR0028	ACTION "SM3M030" //"Saldos em Estoque"
				SDMENUITEM STR0030	ACTION "SM3M040" //"Internos"
				SDMENUITEM STR0029	ACTION "SM3M050" //"Estrutura"
				SDMENUITEM STR0031	ACTION "SM3M060" //"Ordem de Produção"
				SDMENUITEM STR0032	ACTION "SM3M070" //"Ajuste de Empenhos"
				SDMENUITEM STR0033	ACTION "SM3M080" //"Transferência"
				SDMENUITEM STR0108  ACTION "SM3M100" //"Recálculo Sdo Estoque" 
				SDMENUITEM STR0127  ACTION "SM3M320" //"Custo de Reposição"
				SDMENUITEM STR0088	ACTION "SM3M090" //"Fechamento"
			SDENDMENU
	
			SDMENUITEM STR0020 //"Consultas"
			SDMENU
	
				SDMENUITEM STR0021	ACTION "SM3C010" //"Consulta Produto"
				SDMENUITEM STR0029	ACTION "SM3C020" //"Estrutura"
				SDMENUITEM STR0028	ACTION "SM3C050" //"Saldos em Estoque"
				SDMENUITEM STR0037	ACTION "SM3C900"  //"Kardex"                 
				SDMENUITEM STR0165	ACTION "SM3C910"  //"Kardex por Dia"								
				SDMENUITEM STR0031	ACTION "SM3C820"  //"Ordem de Produção"				
			SDENDMENU
		SDENDMENU
	
		SDMENUITEM STR0038 MODNAME "FAT" //"Faturamento"
		
		SDMENU
	
			SDMENUITEM STR0015 //"Atualizações"
			SDMENU
				SDMENUITEM STR0065 ACTION "SM4M010"  //"Pedido de Venda"
				SDMENUITEM {|| ChkRem(1)} ACTION "SM4M060" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Remito"									
				SDMENUITEM {|| ChkRem(2)} ACTION "SM4M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Devolucao Remito"      						
				SDMENUITEM STR0067 ACTION "SM4M030" //"Documento de Saida"
				SDMENUITEM STR0128 ACTION "SM3M110" //"Formação Preço de Venda"
				SDMENUITEM STR0087 ACTION "SM4M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Fat. Automatica"			
				SDMENUITEM STR0072 ACTION "SM4M040" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Credito Cliente"						
				SDMENUITEM STR0073 ACTION "SM4M050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Nota Debito Cliente"			      			
			SDENDMENU
	
			SDMENUITEM STR0020 //"Consultas"
	
			SDMENU
				SDMENUITEM {|| ChkRem(4)} ACTION "SM4C050" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Rel. Remito de Saida"														
				SDMENUITEM STR0084	ACTION "SM4C030" //"Consulta NF Saída"
				SDMENUITEM STR0085	ACTION "SM4C040" //"Relatorio Comissões"            
				SDMENUITEM STR0162	ACTION "SM4C070" //"Relatorio Vendas"												
				SDMENUITEM STR0125  ACTION "U_IMPRPED" //"Impressao do Pedido Venda"
				SDMENUITEM STR0089  ACTION "U_IMPRNF" //"Impressao da NF"
				SDMENUITEM STR0104  ACTION "SM4C060"   PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Listagem Nota Cred./Deb."        
				SDMENUITEM STR0114  ACTION "U_IMPRFAT" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Impr. Nota Cred/Deb." 	    				
			SDENDMENU
	
		SDENDMENU
	
		SDMENUITEM STR0039 MODNAME "FIN" //"Financeiro"
		SDMENU
	
			SDMENUITEM STR0015 //"Atualizações"
			SDMENU
	
				SDMENUITEM STR0040	ACTION "SM1M010" //"Ctas a Receber"
				SDMENUITEM STR0041	ACTION "SM1M020" //"Ctas a Pagar"
				SDMENUITEM STR0042	ACTION "SM1M060" //"Saldos Bancários"
				SDMENUITEM STR0043	ACTION "SM1M030" //"Mov. Bancário"
				SDMENUITEM STR0044	ACTION "SM1M040" //"Transações Prog."
//				SDMENUITEM STR0045	ACTION "SM1M050" //"Orçamentos"
				SDMENUITEM STR0121	ACTION "SM1M110" //"OrctoXExercicio"
				SDMENUITEM STR0106	ACTION "SM1M070" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Ordem de Pago"			
				SDMENUITEM STR0092	ACTION "SM1M080" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Recibo"						
				SDMENUITEM STR0097	ACTION "SM1M090" PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU"  //"Compensacao de Titulos" 			
				SDMENUITEM STR0109  ACTION "SM1M100" //"Recálculo Sdo Bancário"
				SDMENUITEM STR0153  ACTION "SM1M300" //"Importação de Arquivos QIF"
/*
------------------------------------------------------------------------------------------
				SDMENUITEM STR0138	ACTION "SM1M120" //"Bordero Cobranca"
				SDMENUITEM STR0143 							//"Comunicacao Bancaria - CNAB"
				SDMENU
					SDMENUITEM STR0144 ACTION "SM1M150" //"Ger.Arquivo CNAB-Receber"
					SDMENUITEM STR0145 ACTION "SM1M200"	//"Retorno Arq. CNAB-Receber"
				SDENDMENU	
------------------------------------------------------------------------------------------ 
*/
			SDENDMENU	

			SDMENUITEM STR0020 //"Consultas"
			SDMENU
			
				SDMENUITEM STR0047	ACTION "SM1C020" //"Fluxo de Caixa"
				SDMENUITEM STR0048	ACTION "SM1C030" //"Extrato Bancário"
				SDMENUITEM STR0049	ACTION "SM1C040" //"Títulos a Receber"
				SDMENUITEM STR0050	ACTION "SM1C050" //"Títulos a Pagar"
				SDMENUITEM STR0051	ACTION "SM1C060" //"Títulos Baixados"
//				SDMENUITEM STR0091	ACTION "SM1C070" //"Orcado x Real"
				SDMENUITEM STR0121	ACTION "SM1C100" //"Relatorio OrctoXExercicio"
	            SDMENUITEM STR0160  ACTION "SM1C110" //"Rastreamento de recebimentos"
	            SDMENUITEM STR0161  ACTION "SM1C120" //"Rastreamento por baixas" 				
				SDMENUITEM STR0159	ACTION "u_IMPRBOL" //"Boleto Bancario"
				SDMENUITEM STR0090	ACTION "SM1C080"      PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Listagem Ordem Pago
				SDMENUITEM STR0111	ACTION "SM1C090"      PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Listagem Recibo
				SDMENUITEM STR0105	ACTION "U_IMPROP"     PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Impr. Ordem Pago
				SDMENUITEM STR0107	ACTION "U_IMPRREC"    PAISLOC "ARG/CHI/PAR/MEX/URU/POR/DOM/EUA/COL/VEN/PER/COS/BOL/PAN/SAL/EQU" //Impr. Recibo
				SDMENUITEM STR0110	ACTION "U_IMPRRETIB"  PAISLOC "ARG"  //"Certif. Retenc. IB"
				SDMENUITEM STR0112	ACTION "U_IMPRRETGAN" PAISLOC "ARG"  //"Certif. Retenc. Gananc."
			SDENDMENU
	
		SDENDMENU
		
		SDMENUITEM "Loja" MODNAME "LOJA" //"Loja"
		
		SDMENU
	
			SDMENUITEM STR0166  ACTION "SM5A100" //"Estação"
			SDMENUITEM STR0167  ACTION "SM5A120" //"Caixas"
			SDMENUITEM STR0168	ACTION "SM5A210" //"Abrir/Fechar Caixa"
			SDMENUITEM STR0169  ACTION "SM5A220" //"Venda"
			SDMENUITEM STR0170  ACTION "SM5A400" //"Caixa de ferramentas ECF"
//			SDMENUITEM STR0171  ACTION "SM5A360" //"Reproc.livro - ECF"          
   			SDMENUITEM STR0176 ACTION "SM5A450" //"Bordero"
			SDMENUITEM STR0020 //"Consultas"
			SDMENU  
   			SDMENUITEM STR0173 ACTION "SM5C020" //"Ranking de Produtos"
   			SDMENUITEM STR0174 ACTION "SM5C030" //"mapa de Vendas"
   			SDMENUITEM STR0175 ACTION "SM5C040" //"Resumo de Caixa"
			SDENDMENU			    
		SDENDMENU
		
	
		SDMENUITEM STR0146 MODNAME "TOOLS" //"Ferramentas"
		SDMENU

		If nRemoteType == 1
	   	SDMENUITEM STR0122 ACTION "Sm_Word"          //"Integracao Microsoft Word"
			SDMENUITEM STR0124 ACTION "M1A010Imp()"      //"Integracao Microsoft OutLook"
			SDMENUITEM STR0123  //"Integracao Microsoft Excel"
			SDMENU

				SDMENUITEM STR0150 ACTION "APEXCEL" //"Abrir planilha pelo MS-Excel"
	
					SDMENUITEM STR0151 // "Planilhas padrões" 
					SDMENU
					For ni := 1 To Len(aDocs)
						SDMENUITEM Capital(APDocName(aDocs[ni])) ACTION "APDOCEXEC('" + aDocs[ni] + "')"
					Next
					SDENDMENU
		
			SDENDMENU
		EndIf
			// Caso haja alteracao na ordem do menu Financeira(0004) analisar
			// este fonte e o SM1M400.PRW
			SDMENUITEM STR0158 ACTION "SM1M400" //"Indicadores de Gestão"
		
		SDENDMENU		
		
		SDMENUITEM STR0129 LOCKED //"Miscelânea"
		SDMENU
				SDMENUITEM STR0130 ACTION "SMEXPORT"  //"Exp.Dados p/ Master/PyME"
				SDMENUITEM STR0164 ACTION "SMGERINFO"  //"Bonagura"																
				SDMENUITEM STR0147 ACTION "SM4A010" //"Configurador Layout Impressao"
				SDMENUITEM STR0148 ACTION "SM1A160"  //"Campos para Layout de Impressao"
				SDMENUITEM STR0152 ACTION "SMIniCFG" //"Assistente de Configuracoes"
		SDENDMENU
		
	SDENDMENU
Else
	aInfo := PswRet()
	For ni := 1 To Len(__aMainMenu)
		If __aMainMenu[ni][4] .or. IsAdmin(cUsuario())
			Aadd(aNewMnu,__aMainMenu[ni])
		Else
			If Ascan(aInfo[4],__aMainMenu[ni][6]) > 0
				Aadd(aNewMnu,__aMainMenu[ni])
			EndIf
		EndIf
	Next
	
	__oMainApp:SetMenu(aNewMnu)
	
	If Len(aInfo) > 4
		cAcesso := aInfo[5]
	Else
		cAcesso := ""
	EndIf
	cAcesso := Padr(cAcesso,512,"N")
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

//Venda Rapida - LOJA
NewMv("MV_CONFCLI","N","C",	"Indica se Ú para utilizar a configuraþÒo do cliente na venda. (S = Utiliza) (N = NÒo Utiliza).",;		//PORTUGUES
								"Indica si se debe usar configuracion del cliente en la venta. (S = Usa), (N = No Usa).",;	//ESPANHOL
								"Indicate if customer and sales setup is to be used (S = Use); (N = Do Not Use).")	//INGLES

NewMv("MV_LJNSECF","F","L",	"Indica se o controle de Arquivo Criptografado com o numero de serie do ECF sera utilizado. Conforme Convenio ICMS 50/00 clausula 80 alineas c e d.",;		//PORTUGUES
								"Indica si el control de Archivo Criptografado con nro. de serie del ECF se utilizara. De acuerdo con Convenio ICMS 50/00 clausula 80 parrafos c y d.",;	//ESPANHOL
								"It indicates if the control of the Encrypted File with ECF series number will be used. Agreement ICMS 50/00, clause 80 lines c and d.")	//INGLES

NewMv("MV_LJFORMD","1","C",	"Define como o desconto no total sera tratado no modulo LOJA. 1 - Validar percentu al ou valor, 2 - Validar percentual e tambem valor",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_TABPAD","1","C",	"Numero da tabela de Preco Padrao a ser utilizada no modulo LOJA.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_CLIPAD","000001","C",	"Cliente padrao de cheques pre-datados",;		//PORTUGUES
								"Cliente Estandar para cheques diferidos",;	//ESPANHOL
								"Standard customer for predated checks.")	//INGLES

NewMv("MV_LJABRCX","T","L","Indica se a abertura do caixa do modulo LOJA pode ser efetuada no momento da venda ou obrigatoriamente pela opcao de menu.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_LJCHKPP","F","L",	"Indica se faz a checagem de fim de papel para a Bematech.",;		//PORTUGUES
								"Indica si comprueba fin de papel para la Bematech.",;	//ESPANHOL
								"Indicates if the paper quantity is checked for Benatech.")	//INGLES

NewMv("MV_LJSEMPR","2","C","Indica se e permitida a venda de produtos sem preco de lista ou tabela no modulo LOJA. 1 - Sim,2 - Nao",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_TESSAI","","C",	"Codigo do Tipo de Saida Padrao a ser utilizado nas vendas do modulo LOJA. ",;		//PORTUGUES
								"Codigo do Tipo de Saida Padrao a ser utilizado nas vendas do modulo LOJA. ",;	//ESPANHOL
								"Codigo do Tipo de Saida Padrao a ser utilizado nas vendas do modulo LOJA. ")	//INGLES

NewMv("MV_INFCHEQ","T","L",	"Verifica se o usußrio do Sistema utiliza a Rotina de Cheques, para guardar os dados do Cheque e imprimi-los em Impressora de Cheque.",;		//PORTUGUES
								"Verifica si el usuario del Sistema utiliza la Rutina de Cheques, para grabar los datos del Cheque e imprimirlos en Impresora de Cheque.",;	//ESPANHOL
								"Check if the user executes the check routine for storing the check data and print them on a check printer.")	//INGLES

NewMv("MV_FORMPAD","1","C",  "Forma de Pagamento padrao a ser utilizada no modulo LOJA.",;      //PORTUGUES
								"Forma de pago estandar.",;	//ESPANHOL
								"Standard payment modality.")	//INGLES

NewMv("MV_CONDPAD","001","C",  "Codigo da Condicao de Pagamento Padrao a ser utilizada no modulo LOJA.",;     //PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_ARREFAT","S","C",	"Arredonda Valor total no Pedido de Venda ?",;		//PORTUGUES
								"Redondea el valor total del pedido de venta?",;	//ESPANHOL
								"Round up total in sales order")	//INGLES

NewMv("MV_ENTFIN",".T.","L",	"Indica se a entrada do financiamento será FI",;		//PORTUGUES
								"Indica si la entrada de la financiacion sera FI",;	//ESPANHOL
								"Indicate if the financing entry will be fi.")	//INGLES

NewMv("MV_PRXPARC","CH;CC","C",	"Define se o checkbox que aparece nas telas de condicao de pagamento, 'Utiliza nas proximas parcelas', vira marcado ou nÒo.",;		//PORTUGUES
								"Define si el checkbox que aparece en las pantallas de condicion de pago, 'Utiliza en las proximas tas', aparece marcado o no.",;	//ESPANHOL
								"It defines if the checkbox that appears in the payment terms screen 'It will be used in the next installments' will be marked or not.")	//INGLES


// REVISAR ESTE PARAMETRO 

//NewMv("MV_LJTROCO","F","L",	"Define se sera utilizada a rotina de troco padrao do Brasil ou a rotina de troco localizada. Para True (T) sera utilizada a rotina localizada.",;		//PORTUGUES
//								"Define si se utilizara rutina de vuelto estandar de Brasil o la rutina de vuelto localizada. Para true (T) se utilizara la rutina localizada.",;	//ESPANHOL
//								"Determine if it will be used the Brazil standard change routine or the localized one. True (T), the localized one will be used.")	//INGLES

NewMv("MV_FISNOTA","F","L",	"Define se Utiliza a pergunta - Imprime Cupom Fiscal , Onde o usußrio poderß imprimir uma nota fiscal , desde que nÒo seja um usußrio fiscal",;		//PORTUGUES
								"Define si usa la pregunta: Imprime comprobante fiscal, donde el usuario podra imprimir una fact. siempre que no usuario fiscal",;	//ESPANHOL
								"Define if the question: Print Ticket 1, where the user can print an invoice, since the user is not a  fiscal user.")	//INGLES

NewMv("MV_TXPER","0","N",	"Define a taxa de permanencia diaria a ser gravada no Contas a Receber gerado pelo Faturamento.",;		//PORTUGUES
								"Define la tasa de permanencia diaria a ser graba-da en el Modulo Cobranzas generado por Factu-racion.",;	//ESPANHOL
								"Define the daily permanence rate to be recorded in the collection to be generated by invoicing")	//INGLES
								
NewMv("MV_TXVISTA","1","C","Define se a taxa de juros incidira ou nao na parcela a vista. (1) - Sim, (2) - Nao.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_LOJANF","UNI","C",	"Serie da Nota Fiscal - LOJA",;		//PORTUGUES
								"Serie de la Factura - LOJA.",;	//ESPANHOL
								"Invoice Series - Point of Sales")	//INGLES

NewMv("MV_LJFISMS","Obrigado! Volte Sempre!","C",	"Mensagem padrao para impressao no rodape do cupom fiscal do modulo LOJA.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_CVALE","F","L",	"Indica se utiliza a impressao do contra vale",;		//PORTUGUES
								"Indica si usa la impresion del Vale",;	//ESPANHOL
								"Indicate if the printing of voucher will be used.")	//INGLES


NewMv("MV_DATAFIS","19800101","D","Ultima data de encerramento de operacoes fiscais",;		//PORTUGUES
								"Ultima Fecha de Cierre de las Operaciones Fiscales",;	//ESPANHOL
								"Last fiscal operation closing date.")	//INGLES

NewMv("MV_MAPARES","O","C","Define a forma de utilizacao do mapa resumo. U - utiliza mapa resumo mas nao e obrigatorio, O - uso obrigatorio e N - Nao utiliza.",;		//PORTUGUES
								"Define la forma de utilizacion del mapa resumen. U-Utiliza mapa resumen pero no es obligatorio, O -Uso obligatorio y N -No utiliza.",;	//ESPANHOL
								"Detrmine the way the summary map will be used. U-uses summary map but it is not mandatory, O is mandatory and N does not use it.")	//INGLES

NewMv("MV_USELOCK","T","L","Indica se utiliza o semaforo de c¾digos do sistema.",;		//PORTUGUES
								"Indica si utiliza semaforo de codigos del sistema.",;	//ESPANHOL
								"Indicate if the system codes signs are used.")	//INGLES

NewMv("MV_SCRCUP","BOLETO","C","Arquivo com Script de impressao de Cupom de Venda",;		//PORTUGUES
								"Archivo con script de impresion del cupon de vta.",;	//ESPANHOL
								"File with printing script of sales tickets")	//INGLES 
								
// Avaliar. Provavelmente sera retirado 								

NewMv("MV_CMC7CHQ",1,"N","Muda o processo de Leitura e ImpressÒo de Cheques",;		//PORTUGUES
								"Cambia proceso de Lectura e Impresion de Cheques",;	//ESPANHOL
								"Change the reading and check printing process Checks")	//INGLES

NewMv("MV_LJSERIE","","C","Permite que seja criado uma regra para a gravacao do Numero de Serie do cupom.",;		//PORTUGUES
								"Permite crear una regla para grabar el numero de serie del cupon.",;	//ESPANHOL
								"It allows the creation of a rule to record the coupon Series Number.")	//INGLES

NewMv("MV_CODBAR","2","C","Define se no cupom fiscal sera impresso o codigo de Barra '1' ou o codigo do cadastro de produtos SB1 '2'.",;		//PORTUGUES
								"Define si en compr.fiscal se imprimira el codigo y Barra '1' o el codigo estand.de FIRST (SB1) '2'.",;	//ESPANHOL
								"It defines which code will be printed on the receipt, the barcode '1' or FIRST standard code (SB1) '2'.")	//INGLES

NewMv("MV_CATVEND","","C","Categoria generica a ser gravada no titulo gerado pelas vendas do modulo LOJA.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_CATDINH","","C","Categoria a ser gravada no titulo gerado para uma forma de pagamento dinheiro.",;		//PORTUGUES
								"Naturaleza que se grabara en el titulo generado para una forma de pago fuera de estandar.",;	//ESPANHOL
								"Class to be recorded in the bill generated for a non-standard payment modality..")	//INGLES

NewMv("MV_CATCHEQ","","C","Determina qual categoria financeira sera utilizada na geracao de titulos referentes a cheques pre datados recebidos atraves da rotina de vendas.",;		//PORTUGUES
								"Determina que modalidad se usara en la generacion de titulos referentes a venta con cheques diferido recibidos a traves de la rutina de ventas.",;	//ESPANHOL
								"Determine which class will be used in the generation of bills referring to pre dated checks received through the sales routine.")	//INGLES

NewMv("MV_CATCCRD","","C","Categoria a ser gravada no titulo gerado para uma forma de pagamento Cartao de credito.",;		//PORTUGUES
								"Naturaleza que se grabara en el titulo generado para una forma de pago fuera de estandar.",;	//ESPANHOL
								"Class to be recorded in the bill generated for a non-standard payment modality.")	//INGLES

NewMv("MV_CATCDEB","","C","Categoria a ser gravada no titulo gerado para uma forma de pagamento Cartao de debito.",;		//PORTUGUES
								"Naturaleza que se grabara en el titulo generado para una forma de pago fuera de estandar.",;	//ESPANHOL
								"Class to be recorded in the bill generated for a non-standard payment modality.")	//INGLES

NewMv("MV_CATVALE","","C","Categoria a ser gravada no titulo gerado para uma forma de pagamento Vales.",;		//PORTUGUES
								"Naturaleza que se grabara en el titulo generado para una forma de pago fuera de estandar.",;	//ESPANHOL
								"Class to be recorded in the bill generated for a non-standard payment modality.")	//INGLES


NewMv("MV_CATCXEN","","C","Categoria a ser gravada nos movimentos de recebimento gerados a partir da Sangria do caixa.Categoria de receita.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

NewMv("MV_CATCXSA","","C","Categoria a ser gravada nos movimentos de pagamentos gerados devido a entrada de troco do caixa.Categoria de despesa.",;		//PORTUGUES
								"",;	//ESPANHOL
								"")	//INGLES

// Verificar. Provavelmente retirar 

NewMv("MV_LJGRMR","N","C","Define se na operacao da Reducao Z, grava o Mapa Resumo (SFI)",;		//PORTUGUES
								"Define si en operacion de Reduccion Z graba el Mapa Resumen (SFI).",;	//ESPANHOL
								"Determine if the Summary Map (SFI) is saved during the Reduction Z operation.")	//INGLES

NewMv("MV_INDCXGER","2","C", "Indica se utiliza caixa geral no modulo loja (1-Sim | 2-Não).",;	// PORTUGUES
							  "",;	// ESPANHOL
							  "" )	// INGLES 
							  
NewMv("MV_CXLOJA","CX1/00001/0000000001","C",	"Caixa/Agencia/Conta que define o CAIXA geral do modulo Loja",;		//PORTUGUES
								"Codigo caja/agencia/cuenta que define la caja general en el modulo Loja.",;	//ESPANHOL
								"Cashier/agency/account that defines the general cashier in Loja.")	//INGLES
                                                                                                                  

NewMv("MV_NUMBORC","000001","C",	"Identifica a numeracao sequencial do bordero",;		//PORTUGUES
								"Identifica la numeracion secuencial del bordero.",;	//ESPANHOL
								"Identify the borderos sequential numbering ")	//INGLES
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
	Aadd(aAcessos,{.T.,STR0149})	//"Altetar Data-base"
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
Aadd(aModName,{"LOJA",STR0172})	//"Loja" 
Return aModName


