#INCLUDE "smallerp.ch"
#include "protheus.ch"
#include "sdmenu.ch"
#include "sdic.ch"
#include "shell.ch"

Static __oMainApp
Static __aMainMenu := {}
Static aAcessos
Static cAcesso := ""

//----------------------------------------

Main Function FirstJuri(cUser,cPassword)
Return SmallErp(cUser,cPassword)

//----------------------------------------

Function SmallERP(cUser,cPassword)


Public dDataBase := DATE()
Public cPaisLoc  := GetSmlString("PAISLOC","BRA")
Public cAliasEsp := GetAliasEsp()   //Variável Pública que conterá todas as tabelas específicas do Juridico Serie 1
									//Usado na função xFilial - por Daniel Matos em 06/06/08
									
//If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" - comentado (Daniel M.) - Unificacao 
	__xchghcons({{"Protheus 8","Juridico Serie 1"},{"Protheus","Juridico Serie 1"},{"Microsiga","Juridico Serie 1"}})
//EndIf


	SetSmallEnv()

__oMainApp := SApplication():New()
__oMainApp:bValid := {|| Final(,,.T.)}
			__oMainApp:bKillApp := {|| Final()}
__oMainApp:bInit  := {|| Processa({|| MainInit()},STR0167) }

__oMainApp:SetMenu()
	__oMainApp:Activate(cUser,cPassword)

Return

//----------------------------------------

Function MainInit()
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
/*//SMUpdate()
IncProc()
ChkCFO()
IncProc()
ChkSAC()
IncProc()
ChkSAH()
*/
IncProc()
ChkSA8()
/*
IncProc()
SMCNAB()

IncProc()
M1A090Pop_Exerc()
IncProc()
ChkSF5() 
IncProc()
ChkRMO()
*/

IncProc(STR0156)  //"Verificando licença da empresa"
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|JURI" //inserido (Daniel M.) - Unificacao 
	ChkSmallLic()     // Apenas para testar o arquivo de licenças do cliente
Else
	If !ChkSmallLic(.T.)
		ChkSmallLic()
	EndIf 
EndIf

//IncProc(STR0157)  //"Inicializando configurações do sistema"
//SMIniCFG(.F.)

dbSelecTArea("SX6")

If FindFunction("FWGetProduct") .And. FWGetProduct() <> "RM" .And. FWGetProduct() <> "JURI" //inserido (Daniel M.) - Unificacao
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

DbCloseAll()
Disconnect()

aInfMnu := PswRetAll()

// Colocada verificacao temporaria "hard code" para liberar acesso ao Administrador 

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
	__oMainApp:cUserID := PswRetAll()[1]  		
    
	If(!__oMainApp:cUserID=="000000")
		If (!FindProfDef(AllTrim(__oMainApp:cUser),"MENU","ACCESS",AllTrim(__oMainApp:cUser)) .AND.;
			!FindProfDef(AllTrim(__oMainApp:cUser),"GRUPOS","ACCESS",AllTrim(__oMainApp:cUser))	 )			
			MsgInfo(STR0058) //"Usuário ou Senha inválido"
			return .F.
		EndIf
	EndIf      
		

	If lMainThread .and. ChkSmallLic(.T.)
		//inutilizado, firstJuri - cExec := "U_SMLICMSG"
		If FindFunction(cExec)
			lMsg := &cExec.(CompanyInfo("M0_CNPJ"),,)
			If ValType(lMsg) <> "L"
				lMsg := NIL
			EndIf
		EndIf

		If CheckStation(CompanyName(.T.),GetLicense(),lMsg)
		  //inutilizado, firstJuri - 	cExec := "U_SMLOGIN"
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
			SDMENUITEM "&Atualizações" ID "001"
			SDMENU 
					SDMENUITEM "&Cadastros" ID "00101"	LOCKED //"Básico"
					SDMENU
						SDMENUITEM "&Administrativo" ID "0010101"	LOCKED //"Básico"
						SDMENU
							SDMENUITEM "Escritório" ID "0010101001" LOCKED ACTION "JURA068()"
							SDMENUITEM "Área Jurídica" ID "0010101002" LOCKED ACTION "JURA038()"
							SDMENUITEM "Subárea Jurídica" ID "0010101003" LOCKED ACTION "JURA048()"
							SDMENUITEM "Moeda" ID "0010101004" LOCKED ACTION "JS1A050()"
							SDMENUITEM "Participantes" ID "0010101005" LOCKED ACTION "JURA159()"
							SDMENUITEM "Grupo de Empresas" ID "0010101006" LOCKED ACTION "JURA086()"
							SDMENUITEM "Clientes" ID "0010101007" LOCKED ACTION "MATA030_MVC()"
							SDMENUITEM "Contatos" ID "0010101008" LOCKED ACTION "JS1A070()"  
							SDMENUITEM "Feriados" ID "0010101009" LOCKED ACTION "SM1A060" 
						SDENDMENU
						SDMENUITEM "&Jurídico" ID "0010102"	LOCKED 
						SDMENU
							SDMENUITEM "&Assuntos Jurídicos" ID "001010201"	LOCKED 
							SDMENU
								SDMENUITEM "Rito" ID "001010201001" LOCKED ACTION "JURA018()"
								SDMENUITEM "Prognóstico" ID "001010201002" LOCKED ACTION "JURA006()"
								SDMENUITEM "Objeto Jurídico" ID "001010201003" LOCKED ACTION "JURA004()"
								SDMENUITEM "Natureza" ID "001010201004" LOCKED ACTION "JURA001()"
								SDMENUITEM "Tipo de Ação" ID "001010201005" LOCKED ACTION "JURA022()"
								SDMENUITEM "Comarca" ID "001010201006" LOCKED ACTION "JURA005()"
								SDMENUITEM "Decisão" ID "001010201007" LOCKED ACTION "JURA019()"
								SDMENUITEM "Motivo Encerramento" ID "001010201008" LOCKED ACTION "JURA013()"
								SDMENUITEM "Motivo Alteração" ID "001010201009" LOCKED ACTION "JURA025()"   
							SDENDMENU
							SDMENUITEM "&Envolvidos" ID "001010202"	LOCKED 
							SDMENU
								SDMENUITEM "Tipo de Envolvimento" ID "001010202001" LOCKED ACTION "JURA009()"
								SDMENUITEM "Advogado Parte Contraria" ID "001010202002" LOCKED ACTION "JURA054()"
								SDMENUITEM "Cargo" ID "001010202003" LOCKED ACTION "JURA052()"
								SDMENUITEM "Local de Trabalho" ID "001010202004" LOCKED ACTION "JURA107()"
							SDENDMENU
							SDMENUITEM "&Andamentos" ID "001010203"	LOCKED 
							SDMENU
								SDMENUITEM "Ato Processual" ID "001010203001" LOCKED ACTION "JURA051()"
								SDMENUITEM "Fase Processual" ID "001010203002" LOCKED ACTION "JURA011()"
								SDMENUITEM "Especialidade" ID "001010203003" LOCKED ACTION "JURA010()"
								SDMENUITEM "Especialista" ID "001010203004" LOCKED ACTION "JURA015()"
								SDMENUITEM "Juiz" ID "001010203005" LOCKED ACTION "JURA012()"
							SDENDMENU
							SDMENUITEM "&Follow Ups" ID "001010204"	LOCKED 
							SDMENU
								SDMENUITEM "Tipo" ID "001010204001" LOCKED ACTION "JURA021()"
								SDMENUITEM "Preposto" ID "001010204002" LOCKED ACTION "JURA016()"
								SDMENUITEM "Resultado" ID "001010204003" LOCKED ACTION "JURA017()"
								SDMENUITEM "Modelo" ID "001010204004" LOCKED ACTION "JURA173()"
							SDENDMENU
							SDMENUITEM "&Garantias" ID "001010205"	LOCKED 
							SDMENU                               
								SDMENUITEM "Tipo" ID "001010205001" LOCKED ACTION "JURA024()"
							SDENDMENU
							SDMENUITEM "&Valores" ID "001010206"	LOCKED 
							SDMENU
								SDMENUITEM "Tipo" ID "001010206001" LOCKED ACTION "JURA085()"  
							SDENDMENU	
							SDMENUITEM "&Despesas" ID "001010207"	LOCKED 
							SDMENU
								SDMENUITEM "Tipo" ID "001010207001" LOCKED ACTION "JURA087()"  
							SDENDMENU	
						SDENDMENU
						SDMENUITEM "&Correção Monetária" ID "0010103"	LOCKED //"Básico"
						SDMENU
							SDMENUITEM "Valores do Índice" ID "0010103002" LOCKED ACTION "JURA060()"
							SDMENUITEM "Forma de correçao" ID "0010103004" LOCKED ACTION "JURA061()"
							SDMENUITEM "Valores Atualizáveis" ID "0010103003" LOCKED ACTION "JURA062()"
						SDENDMENU	
						SDMENUITEM "&Time Sheet" ID "0010104"	LOCKED //"Básico"
						SDMENU
							SDMENUITEM "Tipo de Atividades" ID "0010104001" LOCKED ACTION "JURA039()"
						SDENDMENU	
					SDENDMENU
            		
            		SDMENUITEM "&Consultas" ID "00102" //"Cadastros"
					SDMENU
						SDMENUITEM "Pesquisa de Processos"			ID "00102001" LOCKED ACTION "JS1A095()"
					SDENDMENU	
               		SDMENUITEM "&Movimentos" ID "00103"	LOCKED //"Básico"
					SDMENU
						SDMENUITEM "&Assuntos Jurídicos" ID "0010301"	LOCKED //"Básico"
						SDMENU
							SDMENUITEM "Processos" ID "0010301001" LOCKED ACTION "JURA095()"
							SDMENUITEM "Andamentos" ID "0010301002" LOCKED ACTION "JURA100()"
							SDMENUITEM "Follow-Ups" ID "0010301003" LOCKED ACTION "JURA106()"
							SDMENUITEM "Garantia / Alvará" ID "0010301004" LOCKED ACTION "JURA098()"
							SDMENUITEM "Despesas" ID "0010301005" LOCKED ACTION "JURA099()"
     	 				    SDMENUITEM "Lançamentos Time Sheet" ID "0010301006" LOCKED ACTION "JURA157()"
   			    		SDENDMENU
   			    	SDENDMENU
			SDENDMENU	
			SDMENUITEM "&Relatórios" ID "002" //"Cadastros"
			SDMENU
				SDMENUITEM "Lista de Processos"				ID "002001" LOCKED ACTION "JURR095()"
				SDMENUITEM "Pauta de Compromissos"				ID "002002" LOCKED ACTION "JURR106()"
				SDMENUITEM "Extrato de Garantias"				ID "002003" LOCKED ACTION "JURR098()"
				SDMENUITEM "Extrato de Despesas"				ID "002004" LOCKED ACTION "JURR099()"
				SDMENUITEM "Extrato Time-Sheet"				ID "002005" LOCKED ACTION "JURR157()"
				
			SDENDMENU
			SDMENUITEM "&Miscelânea" ID "003" //"Cadastros"
			SDMENU
				//SDMENUITEM "Restrições de Acesso"				ID "003001" LOCKED ACTION "JS1A010()"
				SDMENUITEM "Gerenciador de Arquivos"		ID "003002" LOCKED ACTION "SMGERENC()"
				SDMENUITEM "Atendimento via Chat"			ID "003003" LOCKED ACTION "OpenChat()"
				SDMENUITEM "Carga"    						ID "003004" LOCKED ACTION "ATUVER()"
			SDENDMENU	
     SDENDMENU			
Else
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

    //If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM"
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
/*NewMv("MV_DOCSEQ","000001","C","Ultimo numero sequencial utilizado para movimentos do First.",;	// PORTUGUES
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
*/
NewMv("MV_RELT","\SPOOL\","C",	"Diretório especificado para impressão de relatório",;	// PORTUGUES
									"Directorio para grabacion de informes.",;				// ESPANHOL
									"Directory specific of report printing.")				// INGLES
/*									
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

*/
NewMv("MV_MARK","0000","N",	"Flag de marcação dos registros para MarkBrowse.",;
								"Flag de Anotacion de registros para MarkBrowse.",;
								"Marking of registers in the function markbrowse.")     

NewMv("MV_MARK4","0000","N",	"Flag de marcação dos registros para Markbrowse com 4 bytes.",;
								"Flag de Anotacion de registros para MarkBrowse com 4 bytes.",;
								"Marking of registers in the function markbrowse with 4 bytes.")

/*
NewMv("MV_ALIQISS","5","N","Aliquota de ISS interna de acordo com o municipio da empresa.",;
                            "Alicuota de ISS interna de acuerdo con el municipio de la empresa.",;
							"ISS internal tax rate according to the company´s city.")

NewMv("MV_ALIQIRRF","5","N","Aliquota de IRRF.",;
                            "Aliquota de IRRF.",;
							"Aliquota de IRRF.")

NewMv("MV_ALIQINSS","5","N","Aliquota de INSS.",;
                            "Aliquota de INSS.",;
							"Aliquota de INSS.")

NewMv("MV_ALIQCSLL","5","N","Aliquota de CSLL.",;
                            "Aliquota de CSLL",;
							"Aliquota de CSLL")
																					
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

NewMv("MV_AUTVOL","2","C",	"Define se o campo do volume no pedido de venda e NF de saída será automático de acordo com a quantidade de cada item.(1=Sim,2=Não) ",;	// PORTUGUES
							"Define se o campo do volume no pedido de venda e NF de saída será automático de acordo com a quantidade de cada item.(1=Sim,2=Não) ",;	// ESPANHOL
							"Define se o campo do volume no pedido de venda e NF de saída será automático de acordo com a quantidade de cada item.(1=Sim,2=Não) " )	// INGLES

NewMv("MV_VLMTED","3000","N",	"Define o valor minimo para transferencias bancarias via CNAB do tipo TED.",;	// PORTUGUES
							"Define o valor minimo para transferencias bancarias via CNAB do tipo TED.",;	// ESPANHOL
							"Define o valor minimo para transferencias bancarias via CNAB do tipo TED." )	// INGLES
  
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

/*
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
*/
NewMv("MV_RELACNT","","C",	"Conta a ser utilizada no envio de relatórios por e-mail.",;		//PORTUGUES
							"Cuenta a ser utilizada en el envio de informes por e-mail.",;	//ESPANHOL
							"Account to be used to send reports by e-mail.")					//INGLES

NewMv("MV_RELPSW","","C",	"Senha da conta de e-mail para envio de relatórios.",;	//PORTUGUES
							"Clave de cuenta de e-mail para envio de informes.",;	//ESPANHOL
							"Password of email's account to send reports.")			//INGLES

NewMv("MV_RELSERV","","C",	"Nome do servidor de envio de e-mail utilizado nos relatórios.",;	//PORTUGUES
							"Nombre de servidor de envio de e-mail utilizado en los informes.",;	//ESPANHOL
							"Reports e-mails server name.")										//INGLES

NewMv("MV_RELFROM","","C",	'Endereço usado no "From" do relatório enviado por e-mail.',;	//PORTUGUES
							'Dirección usada en el "From" del informe enviado por e-mail.',;	//ESPANHOL
							'Addressee "From" of the report sent via e-mail.')				//INGLES

NewMv("MV_RELAUTH","","L",	'Servidor de e-mail necessita de Autenticação?',;	//PORTUGUES
							'¿El servidor de e-mail requiere Autenticacion?',;	//ESPANHOL
							'Does the e-mail Server need Authentication?')				//INGLES

/*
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
/*										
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

NewMv("MV_INIINDC","1","C",	"Este parâmetro informa se os indicadores de gestão serão visualizados automaticamente após a inicialização do sistema. Configura : 1 = Sim ou 2= Não.",;			//PORTUGUES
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
NewMv("MV_BANCO", "","C","Codigo do Banco",;	// PORTUGUES
							"Codigo do Banco",;  // ESPANHOL
							"Codigo do Banco" )	// INGLES

NewMv("MV_IMPNFC","2","C","Indica se deseja emitir as NFs Canceladas nos relatórios que fazem referência a Nota Fiscal de Entrada e Saída. (1-Sim | 2-Não).",;	// PORTUGUES
						  "Indica se deseja emitir as NFs Canceladas nos relatórios que fazem referência a Nota Fiscal de Entrada e Saída. (1-Si | 2-No).",;	// ESPANHOL
						  "Indica se deseja emitir as NFs Canceladas nos relatórios que fazem referência a Nota Fiscal de Entrada e Saída. (1-Yes | 2-No)." )	// INGLES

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
						  
NewMv("MV_VLRETIR",0,"N","Valor minimo para dispensa de retencao de IRRF.",;	// PORTUGUES
						  "Valor minimo para dispensa de retencao de IRRF.",;	// ESPANHOL
						  "Valor minimo para dispensa de retencao de IRRF." )	// INGLES						  

NewMv("MV_NFESERV","1","C","Tipo de mensagem a ser mostrada na nfe de serviço.1=Desc. Serv;2=Desc.Serv+Msg NF;3=Desc.Serv+Msg NF+Impostos;4=Desc.Produto",;	// PORTUGUES
"Indica qual tipo de mensagem deve ser mostrada na nfe de serviço",;	// ESPANHOL
"Indica qual tipo de mensagem deve ser mostrada na nfe de serviço" )	// INGLES							  

NewMv("MV_TIPORET","1","C","1=Retenção de impostos no valor total da Nota Fiscal. 2=Retenção de impostos somente no financeiro.",;	// PORTUGUES
"1=Retenção de impostos no valor total da Nota Fiscal. 2=Retenção de impostos somente no financeiro.",;	// ESPANHOL
"1=Retenção de impostos no valor total da Nota Fiscal. 2=Retenção de impostos somente no financeiro." )	// INGLES						  


NewMv("MV_OSHRFAT","1","C","Indica o tipo de horas usadas para cálcular o valor do serviço: 1=Livre, 2=Sugere Previsto, 3=Sugere Realizado,4=Usa Previsto,5=Usa Realizado",;	// PORTUGUES
						   "Indica o tipo de horas usadas para cálcular o valor do serviço: 1=Livre, 2=Sugere Previsto, 3=Sugere Realizado,4=Usa Previsto,5=Usa Realizado",;	// ESPANHOL
						   "Indica o tipo de horas usadas para cálcular o valor do serviço: 1=Livre, 2=Sugere Previsto, 3=Sugere Realizado,4=Usa Previsto,5=Usa Realizado" )	// INGLES						  
						   
NewMv("MV_NCOLNCM",2,"N","1=Imprime 1 coluna na legenda do NCM, 2=Imprime 2 colunas na legenda do NCM.",;	// PORTUGUES
"1=Imprime 1 coluna na legenda do NCM, 2=Imprime 2 colunas na legenda do NCM.",;	// ESPANHOL
"1=Imprime 1 coluna na legenda do NCM, 2=Imprime 2 colunas na legenda do NCM." )	// INGLES						  

NewMv("MV_NDIASMB",3,"N","Quantidade de dias para pesquisar titulos no movimento bancario",;	// PORTUGUES
"Quantidade de dias para pesquisar titulos no movimento bancario",;	// ESPANHOL
"Quantidade de dias para pesquisar titulos no movimento bancario" )	// INGLES						  
								 
NewMv("MV_SIMPLES","N","C","Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// PORTUGUES
"Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// ESPANHOL
"Empresa optante pelo SIMPLES (S-SIM/N-NAO)" )	// INGLES						  
  */     
NewMv("MV_USELOCK","T","L","Indica se utiliza o semaforo de códigos do sistema.",;		//PORTUGUES
"Indica si utiliza semaforo de codigos del sistema.",;	//ESPANHOL
"Indicate if the system codes signs are used.")	//INGLES

NewMv("MV_TAMGETDB",99 ,"N","Tamanho máximo de linhas da MsGetDados",;              // PORTUGUES
							"Tamanho máximo de linhas da MsGetDados",; 				// ESPANHOL
							"Tamanho máximo de linhas da MsGetDados" )              // INGLES

NewMv("MV_DIRDOC","\DIRDOC","C","Diretorio destino onde serao armazenados os arquivos do banco de conhecimentos.",;
"Diretorio destino onde serao armazenados os arquivos do banco de conhecimentos.",;
"Diretorio destino onde serao armazenados os arquivos do banco de conhecimentos.")
  
  
//**************************
//Parametros - juridico
//**************************
NewMv("MV_JTVENPR","1","C","Bloqueia as operações na tela de Processo quando o mesmo estiver encerrado?(1=Sim;2=Não)",;	// PORTUGUES**
"Bloqueia as operaþ§es na tela de Processo quando o mesmo estiver encerrado?(1=Sim;2=NÒo)",;	// ESPANHOL
"Bloqueia as operaþ§es na tela de Processo quando o mesmo estiver encerrado?(1=Sim;2=NÒo)" )	// INGLES		

NewMv("MV_JTVENJF","1","C","Permitir alterar com justificativa as telas bloqueadas no encerramento do processo? (1=Sim;2=Não)",;	// PORTUGUES
"Permitir alterar com justificativa as telas bloqueadas no encerramento do processo? (1=Sim;2=NÒo)",;	// ESPANHOL
"Permitir alterar com justificativa as telas bloqueadas no encerramento do processo? (1=Sim;2=NÒo)" )	// INGLES						  


NewMv("MV_JVLENOB","2","C","Obrigar o preenchimento dos campos de valor envolvido (1=Sim;2=Não)",;	// PORTUGUES*
"Obrigar o preenchimento dos campos de valor envolvido (1=Sim;2=NÒo)",;	// ESPANHOL
"Obrigar o preenchimento dos campos de valor envolvido (1=Sim;2=NÒo)" )	// INGLES	

NewMv("MV_JDTENTR",1000,"N","Numero de dias para lançamento da data de entrada",;	// PORTUGUES*
"N·mero de dias para lanþamento da data de entrada",;	// ESPANHOL
"N·mero de dias para lanþamento da data de entrada" )	// INGLES						  

NewMv("MV_JDTENCE",0,"N","Numero de dias uteis para lançamento da data de encerramento",;	// PORTUGUES*
"N·mero de dias para lanþamento da data de encerramento",;	// ESPANHOL
"N·mero de dias para lanþamento da data de encerramento" )	// INGLES				

NewMv("MV_JOBRENC","2","C","Obrigar o preenchimento dos campos de valor de encerramento? (1=Sim;2=Não)",;	// PORTUGUES*
"Obrigar o preenchimento dos campos de valor de encerramento? (1=Sim;2=NÒo)",;	// ESPANHOL
"Obrigar o preenchimento dos campos de valor de encerramento? (1=Sim;2=NÒo)" )	// INGLES						  

NewMv("MV_JENCINC","1","C","Encerramento automático de incidentes	1 = 'Sim , 2 = 'Não'",;	// PORTUGUES*
"Encerramento automatico de incidentes	1 = 'Sim , 2 = 'Nao'",;	// ESPANHOL
"Encerramento automatico de incidentes	1 = 'Sim , 2 = 'Nao'" )	// INGLES						  

NewMv("MV_JQMES1A",0,"N","Numero de meses para calcular a previsão de término do processo a partir da data da sentença de 1a instancia",;	// PORTUGUES*
"Numero de meses para calcular a previsÒo de tÚrmino do processo a partir da data da sentenþa de 1a instancia",;	// ESPANHOL
"Numero de meses para calcular a previsÒo de tÚrmino do processo a partir da data da sentenþa de 1a instancia" )	// INGLES						  

NewMv("MV_JQMES2A",0,"N","Numero de meses para calcular a previsão de término do processo a partir da data da sentença de 2a instancia",;	// PORTUGUES*
"Numero de meses para calcular a previsÒo de tÚrmino do processo a partir da data da sentenþa de 2a instancia",;	// ESPANHOL
"Numero de meses para calcular a previsÒo de tÚrmino do processo a partir da data da sentenþa de 2a instancia" )	// INGLES						  

NewMv("MV_JQMESTS",0,"N","Numero de meses para calcular a previsão de término do processo a partir da data da sentença de tribunal superior",;	// PORTUGUES*
"Numero de meses para calcular a previsÒo de tÚrmino do processo a partir da data da sentenþa de tribunal superior",;	// ESPANHOL
"Numero de meses para calcular a previsÒo de tÚrmino do processo a partir da data da sentenþa de tribunal superior" )	// INGLES						  

NewMv("MV_JNUMPRO","2","C","Travar a inclusão duplicada de numero de processo(1=Habilitado; 2=Desabilitado)",;	// PORTUGUES*
"Travar a inclusao duplicada de numero de processo(1=Habilitado; 2=Desabilitado)",;	// ESPANHOL
"Travar a inclusao duplicada de numero de processo(1=Habilitado; 2=Desabilitado)" )	// INGLES						  

NewMv("MV_JANDCAN","2","C","Restringe a manipulação de andamentos(1=Sim;2=Não)",;	// PORTUGUES
"Restringe a manipulacao de andamentos(1=Sim;2=Nao)",;	// ESPANHOL
"Restringe a manipulacao de andamentos(1=Sim;2=Nao)" )	// INGLES						  

NewMv("MV_JTRVADT","1","C","Bloquear a inclusão de andamentos com data futura ou inferior a data de distribuição?(1=Sim;2=Não)",;	// PORTUGUES
"Bloquear a inclusao de andamentos com data futura ou inferior a data de distribuicao?(1=Sim;2=Nao)",;	// ESPANHOL
"Bloquear a inclusao de andamentos com data futura ou inferior a data de distribuicao?(1=Sim;2=Nao)" )	// INGLES		

NewMv("MV_JTVENAN","1","C","Bloqueia as operações na tela de Andamento quando o processo estiver encerrado? (1=Sim;2=Não)",;	// PORTUGUES
"Bloqueia as operaþ§es na tela de Andamento quando o processo estiver encerrado? (1=Sim;2=NÒo)",;	// ESPANHOL
"Bloqueia as operaþ§es na tela de Andamento quando o processo estiver encerrado? (1=Sim;2=NÒo)" )	// INGLES		

NewMv("MV_JTVENPD","1","C","Bloquear as operações na tela de Pedidos quando o processo estiver encerrado? (1=Sim;2=Não)",;
"Bloquear as operaþ§es na tela de Pedidos quando o processo estiver encerrado? (1=Sim;2=NÒo)",;
"Bloquear as operaþ§es na tela de Pedidos quando o processo estiver encerrado? (1=Sim;2=NÒo)")
			
NewMv("MV_JBLQDIS","1","C","Bloquear inclusão/alteração de registro com data inferior a data de distribuição? (1=Sim;2=Não)",;			
"Bloquear inclusÒo/alteraþÒo de registro com data inferior a data de distribuiþÒo? (1=Sim;2=NÒo)",;
"Bloquear inclusÒo/alteraþÒo de registro com data inferior a data de distribuiþÒo? (1=Sim;2=NÒo)")

NewMv("MV_JTPSGAR",1,"N","Tipo de relacionamento entre garantia e alvará para calcular o saldo em juízo: <1> Com Vinculo ou <2> Sem Vinculo",;
"Tipo de relacionamento entre garantia e alvara para calcular o saldo em juizo: <1> Com Vinculo ou <2> Sem Vinculo",;
"Tipo de relacionamento entre garantia e alvara para calcular o saldo em juizo: <1> Com Vinculo ou <2> Sem Vinculo")

NewMv("MV_JTVENGA","1","C","Bloquear as operações na tela de Garantias quando o processo estiver encerrado? (1=Sim;2=Não)",;
"Bloquear as operaþ§es na tela de Garantias quando o processo estiver encerrado? (1=Sim;2=NÒo)",;
"Bloquear as operaþ§es na tela de Garantias quando o processo estiver encerrado? (1=Sim;2=NÒo)")

NewMv("MV_JTPLEAU","001","C","Código do Tipo que será usado no Levantamento	Automático das Garantias",;
"Codigo do Tipo que sera usado no Levantamento	Automatico das Garantias",;
"Codigo do Tipo que sera usado no Levantamento	Automatico das Garantias")         

NewMv("MV_JTVENFW","1","C","Bloqueia as operações na tela de Follow-up quando o processo estiver encerrado? (1=Sim;2=Não)",;
"Bloqueia as operaþ§es na tela de Follow-up quando o processo estiver encerrado? (1=Sim;2=NÒo)",;
"Bloqueia as operaþ§es na tela de Follow-up quando o processo estiver encerrado? (1=Sim;2=NÒo)")

NewMv("MV_JRESUFW","001","C","Define o código padrão do resultado do follow-up para inclusão",;
"Define o c¾digo padrÒo do resultado do follow-up para inclusÒo",;
"Define o c¾digo padrÒo do resultado do follow-up para inclusÒo")

NewMv("MV_JBLQFER","2","C","Permitir que seja realizada a inclusão de follow-ups aos finais de semana e feriados? (1=Sim;2=Não)",;
"Permitir que seja realizada a inclusÒo de follow-ups aos finais de semana e feriados? (1=Sim;2=NÒo)",;
"Permitir que seja realizada a inclusÒo de follow-ups aos finais de semana e feriados? (1=Sim;2=NÒo)")

NewMv("MV_JTRFWDR","1","C","Bloqueia follow-up com data retroativa? (1=Sim;2=Não)",;
"Bloqueia follow-up com data retroativa? (1=Sim;2=NÒo)",;
"Bloqueia follow-up com data retroativa? (1=Sim;2=NÒo)")

NewMv("MV_JDIASFW",2,"N","Numero de dias de antecedência para envio do aviso de compromisso",;
"Numero de dias de antecedência para envio do aviso de compromisso",;
"Numero de dias de antecedência para envio do aviso de compromisso")
			  
NewMv("MV_JURTS1",10,"N","Define a quantidade de minutos referentes a 1 UT",;
"Define a quantidade de minutos referentes a 1 UT",;
"Define a quantidade de minutos referentes a 1 UT")

NewMv("MV_JURTS2",2,"N","Indiqua qual o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Tempo (HH:MM)",;
"Indiqua qual o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Tempo (HH:MM)",;
"Indiqua qual o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Tempo (HH:MM)")

NewMv("MV_JURTS3",.T.,"L","Indica se as uts ou o tempo pode possuir frações da unidade de tempo",;
"Indica se as uts ou o tempo pode possuir frações da unidade de tempo",;
"Indica se as uts ou o tempo pode possuir frações da unidade de tempo")

//Parametro não utilizado
NewMv("MV_JURTS4",.F.,"L","Zera o tempo revisado de atividades nao cobraveis",;
"Zera o tempo revisado de atividades nao cobraveis",;
"Zera o tempo revisado de atividades nao cobraveis")
//Parametro não utilizado
NewMv("MV_JURTS5","","C","Codigo do Cliente para lançamento de tempos complementares",;
"Codigo do Cliente para lançamento de tempos complementares",;
"Codigo do Cliente para lançamento de tempos complementares")
//Parametro não utilizado
NewMv("MV_JURTS6","","C","Codigo da Loja para lançamento de tempos complementares",;
"Codigo da Loja para lançamento de tempos complementares",;
"Codigo da Loja para lançamento de tempos complementares")
//Parametro não utilizado.
NewMv("MV_JURTS7",.T.,"L","Mostra o campo para vinculo do time sheet com o lançamento tabelado",;
"Mostra o campo para vinculo do time sheet com o lançamento tabelado",;
"Mostra o campo para vinculo do time sheet com o lançamento tabelado")

NewMv("MV_JLANC1",10,"N","Quantidade de dias para permitir lançamentos após o encerramento do caso",;
"Quantidade de dias para permitir lançamentos após o encerramento do caso",;
"Quantidade de dias para permitir lançamentos após o encerramento do caso")

NewMv("MV_JOBRENV","2","C","Obriga preencher campos cliente e loja no envolvido. (1 - Habilitado; 2 - Desesabilitado)",;
"Obriga preencher campos cliente e loja no envolvido. (1 - Habilitado; 2 - Desesabilitado)",;
"Obriga preencher campos cliente e loja no envolvido. (1 - Habilitado; 2 - Desesabilitado)")

NewMv("MV_JQMESDT",10,"N","Numero de meses para calcular a previsão de término do processo a partir da data de distribuição.",;
"Numero de meses para calcular a previsão de término do processo a partir da data de distribuição.",;
"Numero de meses para calcular a previsão de término do processo a partir da data de distribuição.")

NewMv("MV_JTVENDP","1","C","Bloquear as operações na tela de Despesas quando o processo estiver encerrado? (1=Sim;2=NÒo)",;
"Bloquear as operações na tela de Despesas quando o processo estiver encerrado? (1=Sim;2=NÒo)",;
"Bloquear as operações na tela de Despesas quando o processo estiver encerrado? (1=Sim;2=NÒo)")

NewMv("MV_JBSIZE","60,70,80","C","Define o percentual para o grid em uma FWMBrowse, para resoluções de 800, 1024 e 1280 dpi.",;
"Define o percentual para o grid em uma FWMBrowse, para resoluções de 800, 1024 e 1280 dpi.",;
"Define o percentual para o grid em uma FWMBrowse, para resoluções de 800, 1024 e 1280 dpi.")

NewMv("MV_ACENTO","S","C","Utilza Acento no sistema. (S=Sim;N=Não)",;
"Utilza Acento no sistema. (S=Sim;N=Não)",;
"Utilza Acento no sistema. (S=Sim;N=Não)")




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
								{ "00" ,"JW       " 	, "   " , "TIPOS DE ASSUNTOS JURIDICOS" ,"S", "N"},;
								{ "JW" ,"01       " 	, "   " , "CONTENCIOSO" ,"S", "N"},;
								{ "JW" ,"02       " 	, "   " , "CRIMINAL" ,"S", "N"},;
								{ "JW" ,"03       " 	, "   " , "ADMINISTRATIVO" ,"S", "N"},;
 								{ "JW" ,"04       " 	, "   " , "CADE" ,"S", "N"},;
								{ "JW" ,"05       " 	, "   " , "CONSULTIVO" ,"S", "N"},;
								{ "JW" ,"06       " 	, "   " , "CONTRATOS" ,"S", "N"},;								                                                                           
								{ "JW" ,"07       " 	, "   " , "PROCURAÇÕES" ,"S", "N"},;
								{ "JW" ,"08       " 	, "   " , "SOCIETÁRIO" ,"S", "N"}}

nARegs := Len( aRegs )

SX5->(dbSetOrder(1))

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
  	Aadd(aAcessos,{.F.,"Cria restrições de acesso"})
	//Aadd(aAcessos,{.F.,"Visualiza Indicadores de Gestão"})	//"Apresenta Painel"
	//Aadd(aAcessos,{.F.,"Visualiza Transações Programadas"})	//"Apresenta Transacoes"	
	//Aadd(aAcessos,{.T.,"Liberação de Orçamento"})	//"Liberação de Orçamento"
	//Aadd(aAcessos,{.F.,"Liberação de Pedido de Compra"})
	//Aadd(aAcessos,{.F.,"Liberação de Contas a Pagar"})
	//Aadd(aAcessos,{.F.,"Altera Lançamento Contábil"})
	//Aadd(aAcessos,{.F.,"Ordem de Serviço Full"})
	//Aadd(aAcessos,{.F.,"Inclui Ordem de serviço"})
	//Aadd(aAcessos,{.F.,"Altera Ordem de serviço"})
	//Aadd(aAcessos,{.F.,"Exclui Ordem de serviço"})
	//Aadd(aAcessos,{.F.,"Inclui Apontamentos"})
	//Aadd(aAcessos,{.F.,"Exclui Apontamentos"})
	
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



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Tabela   ³ Autor ³ Jorge Queiroz         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolve o conteudo da tabela de acordo com a chave         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := Tabela(ExpC2,ExpC3)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Conteudo da Tabela                                 ³±±
±±³          ³ ExpC2 = Codigo da Tabela                                   ³±±
±±³          ³ ExpC3 = Chave para a Tabela                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION Tabela(cTab,cXav,lPrint)
Local cRet:="",xAlias
Local cMens := ""
Iif(lPrint==NIL,lPrint:=.T.,lPrint)
xAlias:=Alias()
DbSelectArea("SX5")
DbSeek(xFilial("SX5") + cTab + cXav)

If !Found() .and. lPrint
   MSgStop(cFilial + "|"+ cTab +"|"+  cXav)
	cMens := "SX5"+" "+"TABELA"+" "+cTab+" "+"Chave"+" "+cXav  				//Tabela#Chave
	Help(" ",1,"NOTAB",,cMens,4,1)
Else
	cRet := AllTrim(X5_DESCRI)
EndIf

DbSelectArea(xAlias)
Return cRet
Function USRRETNAME(cCodUsr)
Return cCodUsr

//-------------------------------------------------------------------
/*/{Protheus.doc} OpenChat
Abre uma tela do browser padrão com o chat.

@author Guilherme SPadaccia
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function OpenChat()
ShellExecute("open", "http://cloud.aloweb.com.br/website/?cl=46483200&dp=205632000","","",SW_SHOWNORMAL)
Return