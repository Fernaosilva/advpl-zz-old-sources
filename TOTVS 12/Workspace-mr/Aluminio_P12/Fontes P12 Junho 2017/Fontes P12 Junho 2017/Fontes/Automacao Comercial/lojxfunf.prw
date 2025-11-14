#include "PROTHEUS.CH"
#include "LOJXFUNF.CH"

//****************************************************************************
//                             I M P O R T A N T E
//- Nใo inicializar variแveis com GETMV e SuperGetMV, ou outras fun- 
//็๕es que utilizem o dicionแrio pois a fun็ใo OnLoginLoj ้ executada ao abrir
// o sistema, para alterar o botใo da tela de login, e nenhum
// dicionแrio foi inicializado neste momento
//****************************************************************************

Static __cProcPyme

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบ Programa ณ ExecInLoj   บ Autor ณ Vendas Crm        บ Data ณ 02/02/2010 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบ Desc.    ณ Menus                                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ ExecInLoj(ExpN1)                                            บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpN1 = Nome                                        		   บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Nil                                                 		   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOA                                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function ExecInLoj( cName )


Local lChamIniPaf	:= .F.
Local lExecPAF		:= .F.
Local lCentPDV		:= IIf( FindFunction("LjGetCPDV"), LjGetCPDV()[1] , .F. ) // Eh Central de PDV 
Local cRotinas		:= "" // Retorno do ponto de entrada LJXF001

cName	:= Upper(cName) + '/'

If ( Subs( cName, 1, 1 ) $ '#&@' )
    Return(.T.)
EndIf

If FindFunction("LjxBGetPaf")
	lChamIniPaf := LjxBGetPaf()[1]
	lExecPAF	:= LjxBGetPaf()[2]
EndIf

If lChamIniPaf .AND. lExecPAF
	If ( __cProcPyme == NIL )
		__cProcPyme	:= ''
		__cProcPyme += 'LOJA701'	+ '/'	
		__cProcPyme += 'MATA030' 	+ '/'  
		__cProcPyme += 'FRTA080'   	+ '/'   
		__cProcPyme += 'EDAPP' 		+ '/'
		__cProcPyme += 'LOJA120'   	+ '/'   
		__cProcPyme += 'LOJA121'   	+ '/'   
		__cProcPyme += 'LOJA420'	+ '/'
		__cProcPyme += 'LOJA1104'	+ '/'   
		__cProcPyme += 'LOJA1105'	+ '/'   
		__cProcPyme += 'LOJA1106'	+ '/'
		__cProcPyme += 'LOJA1107'	+ '/'
		__cProcPyme += 'LOJA1108'	+ '/'
		__cProcPyme += 'LOJA1130'	+ '/'		  
		__cProcPyme += 'LOJA1415'	+ '/' 
		__cProcPyme += 'LJ1415LP'	+ '/'		
		__cProcPyme += 'LJROTTEF'	+ '/'		
		__cProcPyme += 'LOJA260'	+ '/'
		__cProcPyme += 'LOJA0047'	+ '/' 
		__cProcPyme += 'LOJA1156'	+ '/'
		__cProcPyme += 'LOJA1157'	+ '/'
		__cProcPyme += 'LOJA1158'	+ '/' 
		__cProcPyme += 'CRDA010'	+ '/'
		__cProcPyme += 'LJWVALCONF'	+ '/'			
		__cProcPyme += 'LOJA251'	+ '/'
		__cProcPyme += 'STBMENFIS'	+ '/'					
	EndIf
ElseIf lChamIniPaf .AND. !(lExecPAF)
	If ( __cProcPyme == NIL )
		__cProcPyme	:= ''
	EndIf
ElseIf lCentPDV  
	// Central de PDV 
	If ( __cProcPyme == NIL )  	
			__cProcPyme	:= ''
			__cProcPyme += 'LOJA701'	+ '/'	// Venda Assitida   			
			__cProcPyme += 'LOJA602'	+ '/'	// Estorno de venda 
			   
			__cProcPyme += 'LOJA120'   	+ '/'   // Perfil de Caixa
			__cProcPyme += 'LOJA121'   	+ '/'   // Cadastro de Estacao
			__cProcPyme += 'CFGA050'	+ '/' 	// Wizard do componente de comunicacao
			__cProcPyme += 'CFGA051'	+ '/' 	// Wizard do componente de comunicacao
			__cProcPyme += 'CFGA052'	+ '/' 	// Wizard do componente de comunicacao
			__cProcPyme += 'CFGA053'	+ '/' 	// Wizard do componente de comunicacao
			__cProcPyme += 'CFGA054'	+ '/' 	// Wizard do componente de comunicacao
			__cProcPyme += 'CFGA055'	+ '/' 	// Wizard do componente de comunicacao   
			
			__cProcPyme += 'LOJA1104'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1105'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1106'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1107'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1108'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1130'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA0047'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1156'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1157'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1158'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1176'	+ '/' 	// OffLine
			__cProcPyme += 'LOJA1415'	+ '/' 	// OffLine 
			
			If ExistBlock("LJXF001")
   
				cRotinas += ExecBlock("LJXF001",.F.,.F.)
			                                             
				If ValType( cRotinas ) == "C"
					__cProcPyme += cRotinas
				EndIf			
						
			Endif	
		
	EndIf
Else   
	Return (.T.)
EndIf

If ( cName $ __cProcPyme )
	Return(.T.)
Else
	Return(.F.)	
EndIf

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบ Programa ณ LjxDataBar  บ Autor ณ Varejo		       บ Data ณ 29/03/2013 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบ Desc.    ณ Faz a leitura a interpretacao do codigo de barras 		   บฑฑ
ฑฑบ			 ณ GS1 Data Bar.                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 = Codigo capiturado pelo leitor               		   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjxDataBar(cCodDtaBar) 

Local cSymbolId := ""	// Simbolo identificador do tipo de cod bar
Local cAI		:= ""   // Application Identifiers
Local aReturn	:= {}   // Retorno da funcao em 2 dimensoes
Local cCodBar	:= ""   // Codigo de barras no padrao EAN 13
Local dDtValid	:= ""   // Data de validade do produto

DEFAULT cCodDtaBar := ""
//Separa os simbolos do databar, verifique o documento 
//Databar_GS1_General_Specifications_v13_Identificador_de_Simbologia.pdf (deve ser solicitado a GS1)
cSymbolId  	:= Substr(cCodDtaBar,1,3) 
cCodDtaBar 	:= Substr(cCodDtaBar,4,Len(cCodDtaBar)) 
cCodBar 	:= cCodDtaBar

If UPPER(cSymbolId) == "[E0" 	//GS1 DataBar

	While Len(cCodDtaBar) > 0
		cAI 	:= Substr(cCodDtaBar,1,2)

		If cAI == "01" 				// Tradicional EAN 13
			cCodBar		:= Substr(cCodDtaBar,4,13)
			cCodDtaBar  := Substr(cCodDtaBar,17,Len(cCodDtaBar))// Remove o trecho capiturado
			
		ElseIf cAI == "17"			// Data de Validade YYMMDD
			dDtValid	:=  STOD("20"+Substr(cCodDtaBar,3,6) )
			cCodDtaBar  := Substr(cCodDtaBar,9,Len(cCodDtaBar))	// Remove o trecho capiturado
		Else
			//Para esse primeiro modelo nao foram desenvolvidos todos os codigos AIs
			cCodDtaBar  := ""
		EndIf
	End
Else
	cCodBar 	:= cSymbolId + cCodDtaBar   // Caso nao encontre retorna o mesmo cod
EndIf

AAdd( aReturn, { cCodBar  }) // Tradicional EAN 13
AAdd( aReturn, { dDtValid }) // Data de Validade

Return(aReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบ Programa ณ LjxMsgVenc  บ Autor ณ Varejo		       บ Data ณ 09/04/2013 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบ Desc.    ณ Mostra a mensage na tela informando que o produto 		   บฑฑ
ฑฑบ			 ณ nao pode ser vendido, nesse caso esta vencido.	           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjxMsgVenc() 

Local oDlg		:= Nil								//Objeto dialog
local oFontText	:= Nil								//Fonte 
Local oFntMsg	:= Nil								//Fonte da mensagem
	
//Define as fontes
DEFINE FONT oFontText NAME "Courier New" SIZE 15,30 BOLD 
DEFINE FONT oFntMsg NAME "Arial" SIZE 10, 20 

DEFINE MSDIALOG oDlg TITLE STR0001 FROM 323,412 TO 560,798 PIXEL STYLE DS_MODALFRAME STATUS //"Controle de Produtos"
		@ 005, 005 TO 50, 189 LABEL "" PIXEL OF oDlg  
		@ 003, 001 SAY STR0002+STR0003 PIXEL SIZE 180,040 FONT oFontText COLOR CLR_BLUE CENTERED //" PRODUTO NรO PODE "+"SER VENDIDO "

		oDlg:lEscClose := .F.
		@ 055,005 GET oMsgDet VAR STR0004 FONT oFntMsg MEMO SIZE 184,45 PIXEL WHEN .F.//"Necessแrio solicitar um superior para realizar a troca do produto."
	
		DEFINE SBUTTON FROM 105, 164 TYPE 1 ENABLE OF oDlg ACTION (oDlg:End())
	
ACTIVATE MSDIALOG oDlg CENTERED    
	
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑณFuno    | OnLoginLoj ณ Autor ณ Vendas Clientes     ณ Data ณ 14/06/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณFun็ใo que executa ponto de entrada para habilitar menu 	ณฑฑ
ฑฑณ				fiscal na tela de Login do SIGALOJA							ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetornoณ Bloco contendo nome do botใo e fun็๕es que serใo executadas   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑ
ฑฑณ Uso      ณ SIGAFRT                                                    ณฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function OnLoginLoj()
//Parametros:
//{ Nome do botใo , fun็ใo(๕es) }
Local bExcMenu := { "" , {|| .F. } }

//Habilita Menu Somente no PDV-PAF
If FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2] //Indica se ้ pdv
	bExcMenu := {STR0005 , {|| LjMenFiLog(),MsgAlert(STR0006),__QUIT()}} //"Menu Fiscal" , "Sessใo encerrada"
Else
	bExcMenu := {STR0005 , {|| MsgAlert(STR0007) } } //"Menu Fiscal" , "Fun็ใo habilitada somente para PDV PAF-ECF"
EndIf

Return ( bExcMenu )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑณFuno    | LjMenFiLog ณ Autor ณ Vendas Clientes     ณ Data ณ 14/06/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณFun็ใo que executa o menu 								  ณฑฑ
ฑฑณ				fiscal na tela de Login do SIGALOJA						  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ ดฑฑ
ฑฑณRetornoณ lRet														  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAFRT                                                    ณฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function LjMenFiLog(lLoadAmb)                                 
Local cArqINI	:= GetAdv97()                       							//Retorna o nome do arquivo INI do server
Local cRPCEmp 	:= GetPvProfString("Loja1115", "Parm1", "99", cArqINI) 			// Empresa
Local cRPCFil 	:= GetPvProfString("Loja1115", "Parm2", "01", cArqINI) 			// Filial
Local cEstacao	:= GetPvProfString("Loja1115", "Parm3", "001", cArqINI)			// Estacao
Local aTabelas	:= {'SM0','SL1', 'SL2', 'SL4', 'SF2', 'SD2', 'SLG', 'SFI', 'SF3', 'SFT', 'SA6'}

Default lLoadAmb	:= .T.  //Valida se carrega o ambiente pois na nova interface nใo hแ Menu Fiscal na tela de login

//Necessแrio declarar estas duas variaveis para que seja possivel o acesso ao ECF
Private nHdlEcf := 0
Private nModulo := 12

If lLoadAmb
	RPCSetType(3)
	LjMsgRun(STR0008 ,, {|| RpcSetEnv(cRPCEmp,cRPCFil,,,"LOJA",,aTabelas) } )	//"Iniciando Ambiente ...."
EndIf

LjMsgRun(STR0009 ,, {|| OpenLoja() } ) //"Carregando Ambiente ...."	
LjxArqIdPaf()
LjxMenFis(.F.)

If lLoadAmb
	EnvClose()
EndIf

Return .T.


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณLjGetCPDV ณ Autor ณ Vendas Cliente        ณ Data ณ10/06/13  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณValida entrada no sistema sendo Central de PDV              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ LjGetCPDV()    										      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNil                                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณExpA1 - Se eh Central de PDV         						  ณฑฑ
ฑฑณRetorno   ณExpA2 - Se comunica com a Central de PDV (Usado nos PDVs)	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณVenda Assistida											  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Function LjGetCPDV()

Local aRet 			:= {} 				// Array de retorno
Local lIsCPDV		:= .F.				// Eh central de PDV
Local lComCPDV		:= .F.				// Se comunica com a central de PDV (Usado no PDVs)
Local cArqINI   	:= GetAdv97()      	// Retorna o nome do arquivo INI do server
Local cIsCPDV 		:= GetPvProfString("CPDV", "ISCPDV"		, "", cArqINI) // Identifica no INI se eh Central de PDV
Local cComCPDV 		:= GetPvProfString("CPDV", "COMCPDV"	, "", cArqINI) // Identifica no INI se comunica com a  Central de PDV
       
If AllTrim(cIsCPDV) = "1" 
	// Indica que o sistema foi iniciado como Central de PDV
	lIsCPDV := .T.
EndIf   

If AllTrim(cComCPDV) = "1" 
	// Indica que o sistema se comunica com a Central de PDV
	lComCPDV := .T.
EndIf 

If lIsCPDV .AND. lComCPDV                                          
	//Um ambiente nใo pode ser ao mesmo tempo Central e se comunicar com uma Central
	MsgAlert("Aten็ใo, Verifique as Configura็๕es do [CPDV] no .INI ")
EndIf

// Iniciou do executavel da Central de PDV
Aadd(aRet,lIsCPDV ) // 1 - Iniciou como Central de PDV
Aadd(aRet,lComCPDV) // 2 - Faz comunicao com a Central de PDV
 
Return aRet     


