#INCLUDE "SMIniCfg.ch"
#Include "Protheus.ch"
#include "SDIC.CH"

#define _ASSISTCFG "AssistV6.exe"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMIniCFG ³ Autor ³ Edson Maricate        ³ Data ³ 14.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que dispara a execucao do Configurador inicial        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMIniCFG(lNoCheck)
DEFAULT lNoCheck := .T.

If lNoCheck 
	Return Processa({|| AuxIniCfg() },STR0001 )	
ElseIf CompanyInfo("CONFIGINIC","1") == "1"
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
 		DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0018 PIXEL  //RM First 	
 	else
		DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0017 PIXEL  //Protheus First
	endif
	      DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD		
	
	   	@ 13 ,43  TO 15 ,270 LABEL '' OF oDlg PIXEL
	   	@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 40,140 NOBORDER WHEN .F. PIXEL
	   If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	      @ 5  ,47  SAY STR0020 FONT oBold Of oDlg PIXEL SIZE 184,9  // "Assistente de Configuracoes RM First"
	   else
	  		@ 5  ,47  SAY STR0003 FONT oBold Of oDlg PIXEL SIZE 184,9  // "Assistente de Configuracoes Protheus First"
	   endif
	   If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	 		@ 22 ,47  SAY STR0019 +CHR(13)+CHR(10)+ ; // "Bem Vindo ao Assistente de Configurações do RM First ! " 
	 					     STR0005 +CHR(13)+CHR(10)+ ; // "Este assistente irá lhe ajudar nas configurações iniciais necessárias para a utilização do sistema como configurações de email, informaçoes fiscais, informações financeiras, etc. A chamada do assistente também está disponível através do Menu do Sistema ->  Miscelânea -> Assistente de Configurações e poderá ser utilizado quantas vezes forem necessárias."
	   				     STR0006 ; // "Você pode optar por baixar o assistente e executar agora, executar mais tarde ou não fazer esta pergunta novamente escolhendo uma da opções abaixo : " 
	   				     Of oDlg PIXEL SIZE 182,70
		else
			@ 22 ,47  SAY STR0004 +CHR(13)+CHR(10)+ ; // "Bem Vindo ao Assistente de Configurações do Protheus First ! "
						     STR0005 +CHR(13)+CHR(10)+ ; // "Este assistente irá lhe ajudar nas configurações iniciais necessárias para a utilização do sistema como configurações de email, informaçoes fiscais, informações financeiras, etc. A chamada do assistente também está disponível através do Menu do Sistema ->  Miscelânea -> Assistente de Configurações e poderá ser utilizado quantas vezes forem necessárias."
	   				     STR0006 ; // "Você pode optar por baixar o assistente e executar agora, executar mais tarde ou não fazer esta pergunta novamente escolhendo uma da opções abaixo : " 
	   				     Of oDlg PIXEL SIZE 182,70
	   endif
	   @113,190 BUTTON STR0007 SIZE 45 ,11  FONT oDlg:oFont ACTION (WriteCompInfo("CONFIGINIC","0"),Processa({|| AuxIniCfg() },STR0001 ),oDlg:End())  OF oDlg PIXEL   // "&Executar >>" ## "Carregando Assistente de Configuracoes..."
		@113,050 BUTTON STR0008 SIZE 65 ,11  FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL   // "Executar mais &tarde"
		@113,118 BUTTON STR0009 SIZE 70 ,11  FONT oDlg:oFont ACTION (WriteCompInfo("CONFIGINIC","0"),oDlg:End())  OF oDlg PIXEL   // "&Nao perguntar novamente" 

    
	ACTIVATE MSDIALOG oDlg CENTERED

	Return
Else
	Return
EndIf

Return 

Function AuxIniCFG()
Local cDir 

If GetRemoteType() == 2

	IniCFGLinux()	

Else 

	cDir := GETTEMPPATH()+"FIRST\"	
	
	dbSelectArea("SX6")
	ProcRegua(4)
	
	MAKEDIR(cDir)
	
	IncProc()
	
	// verifica se o assistente de configuracao existe
	If !File(cDir+_ASSISTCFG)
		SmCopy( _ASSISTCFG, cDir+_ASSISTCFG)
	EndIf
	
	IncProc(STR0010)  //"Verificando versão do Flash..."
	
	If !File(cDir+"flashplayer7.exe")
		SmCopy( "flashplayer7.exe", cDir+"flashplayer7.exe")
		WaitRun( cDir+"flashplayer7.exe" )
	EndIf
	
	IncProc(STR0011) //"Verificando configurações atuais..."
	
	// gera os arquivos textos para o assistente de configuracao
	SMOutTxtCfg( cDir )
	
	IncProc(STR0012)  //"Executando assistente..."
	
	// executa o assistente de configuracao
	WaitRun( cDir+_ASSISTCFG )
	               
	IncProc(STR0013)  //"Atualizando configurações do sistema..."
	
	// Importa os arquivos textos para o First
	SMInTxtCfg( cDir )
	
	IncProc()
	
EndIf

Return( .T. )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SmCopy   ³ Autor ³ Edson Maricate        ³ Data ³ 14.05.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que faz copia de arquivo.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmCopy(cOrigem,cDestino)

Processa({|| AuxSmCopy(cOrigem,cDestino) },STR0002 )

Return

Function AuxSmCopy( cOrigem ,cDestino )
Local nHandOri	:= 0
Local nHandDes	:= 0
Local nSize		:= 0
Local nBlock	:= 0
Local cBuffer	:= ''

// verifica se o arquivo origem existe.
If File(cOrigem)
	nHandOri	:= FOpen(cOrigem)
	nHandDes	:= FCreate(cDestino)
	nSize		:= Fseek( nHandOri, 0, 2 )
	nBlock	:= Max(nSize/100,64000)
	cBuffer	:= ''

	ProcRegua(Int(nSize/nBlock)-1)

	Fseek( nHandOri, 0, 0 )
	While FRead(nHandOri,@cBuffer,nBlock) > 0
		IncProc()
		FWrite(nHandDes,cBuffer)
	End

	FClose(nHandOri)
	FClose(nHandDes)
EndIf

Return( NIL )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³IniCFGLinux³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela Inicial do assistente de configuracao ADVPL            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function IniCFGLinux()
Local aConfig := {}
Local nC      := 1

Private oWndP := GetMainWnd()
Private oBold
Private oBold14	
Private oBold21	
Private oItalic16
Private oNormal14

	DEFINE FONT oBold21   NAME "Arial" SIZE 0, -21 BOLD
	DEFINE FONT oBold14   NAME "Arial" SIZE 0, -14 BOLD
	DEFINE FONT oBold     NAME "Arial" SIZE 0, -11 BOLD
	DEFINE FONT oItalic16 NAME "Arial" SIZE 0, -16 ITALIC
	DEFINE FONT oNormal14 NAME "Arial" SIZE 0, -14
	
	
	// Tela de aviso
	If SmWizInic()	
		// Loop para o controle de ida e volta das telas do assiste de configuracao
		nC := 1
		While nC >0 .AND. nC <15
			//1.1 - Configurações iniciais -> Configurando e-mail
			If nC == 1
				iIf( confEmail( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//1.2 - Configurações iniciais -> Configurando moedas
			If nC == 2
				iIf( confMoedas( @aConfig ) ,nC++ ,nC--)
			Endif
					
			//1.2 - Configurações iniciais -> Configurando Fiscais
			If nC == 3
				iIf( confFiscais( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//2.1 - Financeiro -> Mascara
			If nC == 4
				iIf( ConfMascara( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//2.2 - Financeiro -> Categorias financeiras	
			If nC == 5
				iIf( ConfCatFin( @aConfig ) ,nC++ ,nC--)
			Endif
	
			//2.3 - Financeiro -> Cadastramento de contas bancarias.
			If nC == 6
				iIf( ConfBancos( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//3.1 - Estoque -> Cadastrando produtos
			If nC == 7
				iIf( ConfProdutos( @aConfig )  ,nC++ ,nC--)
			Endif
			
			//4.1 - Estoque -> Lote economico
			If nC == 8
				iIf( ConfLoteEcon( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//4.2 - Estoque -> Cadastrando tipos de movimentacao
			If nC == 9
				iIf( ConfTipMov( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//5.1 - Compras -> Configurando as condicoes de pagamento
			If nC == 10
				iIf( ConfCondPagto( @aConfig ),nC++ ,nC--)
			Endif
			
			//5.2 - Compras -> Calculo do custo de Entrada
			If nC == 11
				iIf( ConfCustEnt( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//6.1 - Faturamento ->  Configurando tabelas de preco
			If nC == 12
				iIf( ConfTabPreco( @aConfig ) ,nC++ ,nC--)
			Endif
			
			//6.2 - Faturamento -> Definindo Especie de Volume
			If nC == 13
				iIf( ConfEspVol( @aConfig ) ,nC++ ,nC--)
			Endif                
			
			//6.3 - Faturamento -> Configurando Numeracao de Notas fiscais
			If nC == 14
				iIf( ConfNumNF( @aConfig ) ,nC++ ,nC--)
			Endif
			
		End
		
	EndIf
		
Return .T. 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PainelTitu³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Painel no topo da tela que mostra o titulo e sub-titulo da ³±±
±±³            Tela de assistente de configuracao atual.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PainelTitulo( oDlg, cTitulo, cSubTitulo )
Local oPnlTop

	@ 1, 1 SCROLLBOX oPnlTop  SIZE 40,50 Of oDlg
	oPnlTop:Align := CONTROL_ALIGN_TOP
	
    @ 05 ,20 SAY cTitulo    of oPnlTop SIZE 200,15 PIXEL FONT oBold21 
    @ 17 ,30 SAY cSubTitulo of oPnlTop SIZE 200,11 PIXEL FONT oItalic16 

Return( .T. )
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PainelInst³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Painel a esquerda da tela que contem as informacoes sobre  ³±±
±±³            Tela de assistente de configuracao atual.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PainelInstr( oDlg, cMsg )
Local oPnlEsq

	@ 40, 1 SCROLLBOX oPnlEsq  SIZE 60,100 Of oDlg 
	oPnlEsq:Align := CONTROL_ALIGN_LEFT
    @ 30 ,05 SAY cMsg Of oPnlEsq SIZE 90 ,200 FONT oNormal14 PIXEL 

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmWizInic ³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela Inicial do assistente de configuracao ADVPL            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SmWizInic( )
Local lReturn := .T.
Local oDlg

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	
	oDlg:lMaximized := .T.

	 @ 10 ,10 TO 300,460 OF oDlg PIXEL
	 
     @ 30  ,20 SAY STR0021 of oDlg CENTERED SIZE 400,25 PIXEL FONT oBold21 //"Assistente de Configuração"
     @ 70  ,20 SAY STR0022 of oDlg SIZE 400,25 PIXEL FONT oNormal14  //"Este assistente irá auxiliar no processo de configuração do Protheus First."
     @ 90  ,20 SAY STR0023 of oDlg SIZE 400,25 PIXEL FONT oNormal14  //"Caso não possua um dado solicitado, você podera informar posteriormente no sistema."
     @ 110 ,20 SAY STR0024 of oDlg SIZE 400,25 PIXEL FONT oNormal14  //"Em alguns casos será apresentando o botão <Padrão>, a funcionalidade deste botão é disponibilizar o cadastro basico do sistema."

     @ 250, 130 BUTTON STR0025 SIZE 90,20 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold14 //"Continuar"
     @ 250, 240 BUTTON STR0026      SIZE 90,20 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold14 //"Sair"
      
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfEmail ³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao do email ADVPL            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfEmail( aConfig )

Local lReturn := .T.

Local oPnlCen
Local oDlg     
Local nTam := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")
Local cEMail := GetMv("MV_RELFROM") + space(nTam-len(AllTrim(GetMv("MV_RELFROM"))))
Local cConta := GetMv("MV_RELACNT") + space(nTam-len(AllTrim(GetMv("MV_RELACNT"))))
Local cSenha := GetMv("MV_RELPSW")  + space(nTam-len(AllTrim(GetMv("MV_RELPSW"))))
Local cSMTP  := GetMv("MV_RELSERV") + space(nTam-len(AllTrim(GetMv("MV_RELSERV"))))
	
	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0027 ,STR0028 ) //"Configurações Iniciais"###"Configurando e-mail"
    
    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0029 ; //"As consultas e relatórios podem ser enviados por e-mail, "
				 + STR0030 ; //"agilizando o fluxo da informação da sua empresa; "
				 + STR0031 ; //"para isso, é necessário informar os dados do servidor de e-mail; "
				 + STR0032 ; //"nome da conta origem, senha e o servidor de envio."
			   )
			

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// e-mail 
    @ 40 ,20 SAY STR0033 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"E-mail"
    @ 50 ,20 MSGET cEmail Picture "@!" When .T. OF oPnlCen PIXEL SIZE 75 ,9                                       

	//conta
    @ 70 ,20 SAY STR0034 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Conta de e-mail"
    @ 80 ,20 MSGET cConta  Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
     
	//senha
    @100 ,20 SAY STR0035 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Senha"
    @110 ,20 MSGET cSenha  Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
     
	//servidor smtp.
    @130 ,20 SAY STR0036 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Servidor SMTP"
    @140 ,20 MSGET cSMTP  Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
    
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)

	If lReturn
		PutMV("MV_RELFROM" , Lower(cEMail) ) //e-mail	
		PutMV("MV_RELACNT" , Lower(cConta) ) //Nome da conta	
		PutMV("MV_RELPSW"  , Lower(cSenha) ) //Senha	
		PutMV("MV_RELSERV" , Lower(cSMTP)  ) //Nome do servidor SMTP	
	EndIf
	
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³confMoedas³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao das moedas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function confMoedas( aConfig )

Local lReturn := .T.

Local oPnlCen
Local oDlg
Local aSimbolo := array(5)
Local aNome    := array(5)
Local aCotacao := array(5)
Local nCount   := 0
Local lNewEdt  := .F.
Local nTam     := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6") 

	For nCount := 1 to 5
	    aNome[nCount]    := GetMv("MV_MOEDA"+AllTrim(str(nCount))) + space(nTam-len(AllTrim(GetMv("MV_MOEDA"+AllTrim(str(nCount))))))
		aSimbolo[nCount] := GetMv("MV_SIMB"+AllTrim(str(nCount))) + space(nTam-len(AllTrim(GetMv("MV_SIMB"+AllTrim(str(nCount))))))   
	    aCotacao[nCount] := GetMV("MV_CENT"+AllTrim(str(nCount))) 
	Next nCount

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.
	
	// Titulo                
	PainelTitulo( oDlg ,STR0027 ,STR0038 ) //"Configurações Iniciais"###"Configurando Moedas"
    
    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0039 ; //"O Protheus 8 First está preparado para controlar os movimentos em até 5 moedas, "
    			+ STR0040 ; //"sendo uma de referência(moeda do país) e as outras alternativas. "
    			+ STR0041 ; //"Nesta janela, você pode configurar seus símbolos, nomes e cotações."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Moeda 1
    @ 40 ,20  SAY STR0042 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Moeda 1"
    @ 50 ,20  SAY STR0043 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Símbolo:"
    @ 50 ,50  MSGET aSimbolo[1] Picture "@!" OF oPnlCen PIXEL SIZE 25 ,9
    @ 50 ,80  SAY STR0044 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Nome:"
    @ 50 ,100 MSGET aNome[1] Picture "@!" OF oPnlCen PIXEL SIZE 75 ,9

	// Moeda 2
    @ 70 ,20  SAY STR0045 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Moeda 2"
    @ 80 ,20  SAY STR0043 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Símbolo:"
    @ 80 ,50  MSGET aSimbolo[2] Picture "@!"  OF oPnlCen PIXEL SIZE 25 ,9
    @ 80 ,80  SAY STR0044 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Nome:"
    @ 80 ,100 MSGET aNome[2] Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
    @ 80 ,180 SAY STR0046 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Cotação:"
    @ 80 ,210 MSGET aCotacao[2] Picture FieldDic( "M2_MOEDA2" ,SD_FPICTURE ,"SM2")  OF oPnlCen PIXEL SIZE 50 ,9 HASBUTTON
		
	// Moeda 3
    @100 ,20  SAY STR0047 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Moeda 3"
    @110 ,20  SAY STR0043 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Símbolo:"
    @110 ,50  MSGET aSimbolo[3] Picture "@!"  OF oPnlCen PIXEL SIZE 25 ,9
    @110 ,80  SAY STR0044 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Nome:"
    @110 ,100 MSGET aNome[3] Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
    @110 ,180 SAY STR0046 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Cotação:"
    @110 ,210 MSGET aCotacao[3] Picture FieldDic( STR0048 ,SD_FPICTURE ,"SM2")   OF oPnlCen PIXEL SIZE 50 ,9 HASBUTTON //"M2_MOEDA3"
       
	// Moeda 4
    @130 ,20  SAY STR0049 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Moeda 4"
    @140 ,20  SAY STR0043 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Símbolo:"
    @140 ,50  MSGET aSimbolo[4] Picture "@!"  OF oPnlCen PIXEL SIZE 25 ,9
    @140 ,80  SAY STR0044 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Nome:"
    @140 ,100 MSGET aNome[4] Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
    @140 ,180 SAY STR0046 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Cotação:"
    @140 ,210 MSGET aCotacao[4] Picture FieldDic( STR0050 ,SD_FPICTURE ,"SM2")   OF oPnlCen PIXEL SIZE 50 ,9 HASBUTTON //"M2_MOEDA4"

	// Moeda 5
    @160 ,20  SAY STR0051 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Moeda 5"
    @170 ,20  SAY STR0043 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Símbolo:"
    @170 ,50  MSGET aSimbolo[5] Picture "@!"  OF oPnlCen PIXEL SIZE 25 ,9
    @170 ,80  SAY STR0044 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Nome:"
    @170 ,100 MSGET aNome[5] Picture "@!"  OF oPnlCen PIXEL SIZE 75 ,9
    @170 ,180 SAY STR0046 of oPnlCen SIZE 400,25 PIXEL FONT oBold  //"Cotação:"
    @170 ,210 MSGET aCotacao[5] Picture FieldDic( STR0052 ,SD_FPICTURE ,"SM2")   OF oPnlCen PIXEL SIZE 50 ,9 HASBUTTON //"M2_MOEDA5"

	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	
	If lReturn
		aArea := GetArea()
		dbSelectArea( "SM2" )
		
		For nCount := 1 to 5
		
			// Simbolo moeda
			PutMV("MV_SIMB"+alltrim(str(nCount)) ,aSimbolo[nCount] )
			 
			//Nome da moeda	
			PutMV("MV_MOEDA"+alltrim(str(nCount)) ,aNome[nCount] )         

			//Valor da Cotacao	
			PutMV("MV_CENT"+alltrim(str(nCount)) ,aCotacao[nCount] )
			
			If nCount > 1
				lNewEdt := If(dbSeek(xFilial("SM2")+ DToS(date()) ),.F.,.T.)
				RecLock("SM2",lNewEdt)
					SM2->M2_DATA := date()	
   					SM2->&("M2_MOEDA"+alltrim(str(nCount)) ) := aCotacao[nCount]			   			   
   					SM2->M2_FILIAL := xFilial("SM2")
				MsUnlock()
			Endif
		Next nCount
		restArea( aArea )
	EndIf
		
Return lReturn
       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³confFiscai³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao das Notas Fiscai                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function confFiscais( aConfig )
       
Local lReturn := .T.

Local oDlg
Local nTam 		 := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")
Local cEstado    := GetMv("MV_ESTADO") + space(nTam-len(AllTrim(GetMv("MV_ESTADO")))) 
Local cReducICMS := GetMv("MV_BASERET") + space(nTam-len(AllTrim(GetMv("MV_BASERET")))) 
Local cICMSInd   := GetMv("MV_ICMSIND")
Local nAliqICMS  := GetMv("MV_ICMPAD")
Local nDiasICMS  := GetMv("MV_ICMVENC")
Local nAliqISS   := GetMv("MV_ALIQISS")
Local lIndustria := .F.  
Local lComercio  := .F.   
Local lServico	 := .F.                      
Local cAtivida	 := GetMv("MV_ATIVIDA") + space(nTam-len(AllTrim(GetMv("MV_ATIVIDA"))))

  
   	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0027 ,STR0054 ) //"Configurações Iniciais"###"Configurações Fiscais"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0055 ; //"Nesta janela você irá informar algumas configurações fiscais para decidir "
                 + STR0056 ; //"como será o cálculo do ICMS ISS e PIS ao realizar a emsissao de uma nota fiscal."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Estado 
    @ 40 ,20  SAY STR0057 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Sigla do Estado: "
    @ 40 ,130 MSGET cEstado Picture "@!"  OF oPnlCen PIXEL SIZE 25 ,9

	// Aliquota ICMS Interna
    @ 60 ,20  SAY STR0058 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Aliquota ICMS Interna: "
    @ 60 ,130 MSGET nAliqICMS Picture "@R 99.99" OF oPnlCen PIXEL SIZE 25 ,9 HASBUTTON

	// Numero de dias Pagamento do ICMS
    @ 80 ,20  SAY STR0059 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Numero de dias Pagamento do ICMS: "
    @ 80 ,130 MSGET nDiasICMS Picture "@R 999"  OF oPnlCen PIXEL SIZE 25 ,9 HASBUTTON

	// Aliquota interna do ISS
    @100 ,20  SAY STR0060 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Alíquota Interna do ISS: "
    @100 ,130 MSGET nAliqISS Picture "@R 99.99"  OF oPnlCen PIXEL SIZE 25 ,9 HASBUTTON
           
	// Considera Reducao da Base de ICMS no Solidario
    @120 ,20  SAY STR0061 of oPnlCen SIZE 100,18 PIXEL FONT oBold  //"Considera Redução da Base de ICMS no Solidário? "
    @120 ,130  COMBOBOX cReducICMS ITEMS {STR0062,STR0063} OF oPnlCen PIXEL SIZE 35 ,9 //"1-SIM"###"2-NÃO"
                      
    // Verifica se ja existe valor(es) atribuido(s) para cada ramo de atividade, 
    // caso existir passa para True o checkbox
	If At("I",cAtivida)>0
		lIndustria := .T.    
	EndIf

    If At("C",cAtivida)>0 
		lComercio := .T.   
	EndIf
		
    If At("S",cAtivida)>0 
		lServico := .T.   
	EndIf
 
	// Quai(s) o(s) ramo(s) de atividade da empresa
    @140 ,20  SAY STR0064 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Quai(s) o(s) ramo(s) de atividade da empresa: "
    @150 ,30  CHECKBOX lIndustria PROMPT STR0065 OF oPnlCen PIXEL SIZE 40 ,9 //"Indústria"
    @150 ,70  CHECKBOX lComercio  PROMPT STR0066  OF oPnlCen PIXEL SIZE 40 ,9 //"Comércio"
    @150 ,110 CHECKBOX lServico   PROMPT STR0067  OF oPnlCen PIXEL SIZE 40 ,9       //"Serviços"

	// Calcula ICMS nas Operações Indústria
    @170 ,20  SAY STR0068 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Calcula ICMS nas Operações Indústria? "
    @170 ,130 COMBOBOX cICMSInd ITEMS {STR0062,STR0063}  OF oPnlCen PIXEL SIZE 35 ,9 //"1-SIM"###"2-NÃO"
       
       
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
    
    // limpa o conteudo da variavel                  
    cAtivida := ""  
    
    // Compoe a variavel da tela para atualizacao do campo da tabela  
    If lIndustria
		cAtivida := cAtivida+"I"    
	EndIf

    If lComercio
		cAtivida := cAtivida+"C"   
	EndIf
		
    If lServico
		cAtivida := cAtivida+"S"   
	EndIf		
   
	If lReturn
		PutMV("MV_ESTADO" ,cEstado ) //Siga do Estado
		PutMV("MV_ICMPAD" ,nAliqICMS ) //ICMS Interna	
		PutMV("MV_ICMVENC" ,nDiasICMS ) //No. dias pagto ICMS	
		PutMV("MV_ALIQISS" ,nAliqISS ) //ISS Interna
		PutMV("MV_BASERET" ,cReducICMS ) //Redução ICMS           
        PutMV("MV_ATIVIDA" ,AllTrim(cAtivida)) //Ramos de atividade do cliente          		                      
		PutMV("MV_ICMSIND", cICMSInd ) //Calcula ICMS em operacao de industria
		ImpTxtTES(nil)  
	EndIf

	
Return lReturn
       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfMascar³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao da mascara das categorias financ.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfMascara( aConfig )
       
Local lReturn := .T.

Local oDlg 
Local nTam 	   := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")
Local cMascara := GetMv("MV_MASCNAT") + space(nTam-len(AllTrim(GetMv("MV_MASCNAT")))) 

	DEFINE FONT oNormal12 NAME "Arial" SIZE 0, -14
	
	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0069 ,STR0070 ) //"Financeiro"###"Configurando a Máscara"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0071 ; //"A máscara é o formato para apresentação dos códigos de identificação "
    		     + STR0072 ; //"das categorias financeiras em consultas gerencias do Protheus 8 First."
	           )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Mascara
    @ 40 ,20  SAY STR0073 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Máscara: "
    @ 40 ,130 MSGET cMascara Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9
	@ 40, 200 BUTTON STR0074 SIZE 50,10 ACTION {cMascara := "222"} OF oPnlCen PIXEL  //"Padrão"
	
    @ 80 ,20  SAY STR0075 ; //"A máscara é um recurso para estruturar o código da categoria financeira em níveis, "
                + STR0076 ; //"permitindo, que a cada nível, seja possível classificar a origem e o destino da "
                + STR0077 ; //"movimentação financeira."
		    of oPnlCen SIZE 300,27 PIXEL FONT oNormal12 
    @110 ,20  SAY STR0078 ; //"Exemplo:"
		    of oPnlCen SIZE 300,9 PIXEL FONT oNormal12  
    @120 ,20  SAY STR0079 ; //"Para que o código da categoria financeira, nas consultas gerenciais, "
                 + STR0080 ; //"tenha o formato 99.9999.99, a máscara deve ser definida como 242"
		    of oPnlCen SIZE 300,18 PIXEL FONT oNormal12 
    @150 ,20  SAY STR0081 ; //"O sistema, automaticamente, irá separar os níveis das categorias "
                 + STR0082 ; //"financeiras por pontos (.), na apresentação das consultas."
		    of oPnlCen SIZE 300,18 PIXEL FONT oNormal12 
    
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)

	If lReturn
		PutMV("MV_MASCNAT" ,cMascara ) //Mascara	
	EndIf

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfCatFin³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao das categorias financeiras.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfCatFin( aConfig )
       
Local lReturn := .T.
Local oDlg
Local cCateg  := space( FieldDic( "ED_CODCAT" ,SD_FSIZE ,"SED") )
Local cDescr  := space( FieldDic( "ED_DESCRI" ,SD_FSIZE ,"SED") )
Local cTipo   := space( FieldDic( "ED_TPCART" ,SD_FSIZE ,"SED") )           
                              
	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	
	// Titulo                
	PainelTitulo( oDlg ,STR0069 ,STR0083 ) //"Financeiro"###"Cadastrando Categorias Financeiras"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0084 ; //"As categorias financeiras permitem classificar a origem das receitas e das despesas, "
    		     + STR0085 ; //"agrupando as movimentações com características comuns."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Codigo da Categoria Financeira
    @ 40 ,20  SAY STR0086 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Categoria: "
    @ 40 ,130 MSGET cCateg Picture FieldDic( "ED_CODCAT" ,SD_FPICTURE ,"SED")  OF oPnlCen PIXEL SIZE 50 ,9
	
    @ 60 ,20  SAY STR0087 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Descrição: "
    @ 60 ,130 MSGET cDescr Picture FieldDic( "ED_DESCRI" ,SD_FPICTURE ,"SED")  OF oPnlCen PIXEL SIZE 100 ,9
	
    @ 80 ,20  SAY STR0088 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tipo :"
    @ 80 ,130 COMBOBOX cTipo ITEMS {STR0089,STR0090}  OF oPnlCen PIXEL SIZE 40 ,9 //"1-Receita"###"2-Despesa"
	       
	@200, 20  BUTTON STR0091 SIZE 90,15 ACTION { SmViewItens( oDlg ,"SED" ,{"ED_CODCAT","ED_DESCRI","ED_TPCART"},{40,100,20} )} FONT OF oPnlCen PIXEL  //"Visualizar Cadastrados"
	@200, 130 BUTTON STR0074                 SIZE 50,15 ACTION { SaveFinPadr() } FONT OF oPnlCen PIXEL  //"Padrão"
	@200, 200 BUTTON STR0092           SIZE 50,15 ACTION { If( AllTrim(cCateg) <> "" .And. AllTrim(cDescr) <> "", SaveCatFin( cCateg ,cDescr ,cTipo ), Eval( { || HELP(2,STR0014,STR0015,STR0016), lReturn := .F. } ) ) } FONT OF oPnlCen PIXEL  //"Incluir Item"

	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SaveFinPadr  ³ Autor ³ Thiago Cachello	   ³ Data ³ 07.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de itens (PADRAO) - categorias financeiras.      	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveFinPadr()
Local nCount  := 0
Local aCatFin := ExpCatFinPadr()
Local aArea	  := GetArea()
               
		// cadastro de novo item - PADRAO
		dbSelectArea( "SED" )
			For nCount := 1 to len(aCatFin)				
				If !dbSeek(xFilial("SED")+aCatFin[nCount][1] )
					RecLock("SED",.T.)
						SED->ED_CODCAT := aCatFin[nCount][1]
						SED->ED_DESCRI := aCatFin[nCount][2]
						SED->ED_TPCART := aCatFin[nCount][3]
						SED->ED_FILIAL := xFilial("SED")
					MsUnlock()
		        EndIf
			Next nCount		        
		        
        RestArea( aArea )
	
Return( .T. )    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SaveCatFin³ Autor ³Thiago Cachello        ³ Data ³04.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao de itens - categorias financeiras.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveCatFin( cCategoria ,cDescricao, cTipo )
  
Local aArea		:= GetArea()
                      
		// cadastro de novo item
		dbSelectArea( "SED" )				
		If !dbSeek(xFilial("SED")+cCategoria )
			RecLock("SED",.T.)
				SED->ED_CODCAT := cCategoria
				SED->ED_DESCRI := cDescricao
				SED->ED_TPCART := cTipo
				SED->ED_FILIAL := xFilial("SED")
			MsUnlock()
        EndIf
        
        RestArea( aArea )
        
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfBancos³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao das contas bancarias.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfBancos( aConfig )
       
Local lReturn := .T.

Local oDlg
Local cBanco    := space( FieldDic( "A6_BANCO" ,SD_FSIZE ,"SA6") )
Local cAgencia  := space( FieldDic( "A6_AGENCIA" ,SD_FSIZE ,"SA6") )  
Local cNome     := space( FieldDic( "A6_NOME" ,SD_FSIZE ,"SA6") )
Local cConta    := space( FieldDic( "A6_CONTA" ,SD_FSIZE ,"SA6") )
Local cFluxo    := space( FieldDic( "A6_FLUXO" ,SD_FSIZE ,"SA6") )
Local nSaldoIni := 0

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0069 ,STR0093 ) //"Financeiro"###"Cadastrando Contas Bancárias"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0094 ; //"Com o cadastramento das contas bancárias é possível o acompanhamento do fluxo "
                 + STR0095 ; //"de caixa e da movimentação bancária."
			   )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Codigo do banco
    @ 40 ,20  SAY STR0096 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Código do Banco: "
    @ 40 ,130 MSGET cBanco Picture FieldDic( "A6_BANCO" ,SD_FPICTURE ,"SA6")  OF oPnlCen PIXEL SIZE 25 ,9
	 
    @ 60 ,20  SAY STR0097 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Nome do Banco: "
    @ 60 ,130 MSGET cNome Picture FieldDic( "A6_NOME" ,SD_FPICTURE ,"SA6")  OF oPnlCen PIXEL SIZE 80 ,9	
	
    @ 80 ,20  SAY STR0098 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Número da Agência Bancária: "
    @ 80 ,130 MSGET cAgencia Picture FieldDic( "A6_AGENCIA" ,SD_FPICTURE ,"SA6")  OF oPnlCen PIXEL SIZE 40 ,9
	
    @ 100 ,20  SAY STR0099 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Número da Conta Corrente: "
    @ 100 ,130 MSGET cConta Picture FieldDic( "A6_CONTA" ,SD_FPICTURE ,"SA6")  OF oPnlCen PIXEL SIZE 40 ,9
	
	// Inclui no Fluxo de Caixa?
    @120 ,20  SAY STR0100 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Inclui no Fluxo de Caixa?"
    @120 ,130 COMBOBOX cFluxo ITEMS {STR0062,STR0063}  OF oPnlCen PIXEL SIZE 35 ,9 //"1-SIM"###"2-NÃO"
    
	// 
    @140 ,20  SAY STR0101 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Saldo Inicial:"
    @140 ,130 MSGET nSaldoIni Picture FieldDic( "E5_VALPAG" ,SD_FPICTURE ,"SE5") OF oPnlCen PIXEL SIZE 50 ,9 HASBUTTON
    
	@200, 20  BUTTON STR0091 SIZE 90,15 ACTION { SmViewItens( oDlg ,"SA6" ,{"A6_BANCO","A6_AGENCIA","A6_CONTA","A6_FLUXO","A6_NOME"},{50,50,50} )} FONT OF oPnlCen PIXEL  //"Visualizar Cadastrados"
	@200, 200 BUTTON STR0092           SIZE 50,15 ACTION { If( AllTrim(cBanco) <> "" .And. AllTrim(cAgencia) <> "" .And. AllTrim(cConta) <> "" .And. AllTrim(cNome) <> "", SaveBancos( cBanco ,cAgencia ,cConta ,cFluxo ,nSaldoIni ,cNome ), Eval( { || HELP(2,STR0014,STR0015,STR0016), lReturn := .F. } ) ) } FONT OF oPnlCen PIXEL  //"Incluir Item"
                  
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SaveBancos³ Autor ³Thiago Cachello        ³ Data ³04.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao de itens - bancos.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveBancos( cBanco ,cAgencia ,cConta ,cFluxo ,nSaldoIni ,cNome )
  
Local aArea		:= GetArea() 
                      
		// cadastro de novo item
		dbSelectArea( "SA6" )				
		If !dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta )
			RecLock("SA6",.T.)
				SA6->A6_BANCO   := cBanco
				SA6->A6_AGENCIA := cAgencia
				SA6->A6_CONTA   := cConta   
				SA6->A6_FLUXO   := cFluxo				
				SA6->A6_NOME    := cNome
				SA6->A6_MOEDA   := "1"							
				SA6->A6_FILIAL  := xFilial("SA6")
			MsUnlock()
        EndIf   
        
		// cadastro de novo saldo
		dbSelectArea( "SE5" )				
		If !dbSeek(xFilial("SE5")+dtos(date())+cBanco+cAgencia+cConta )
			RecLock("SE5",.T.)
				SE5->E5_DATA		:= date()
				SE5->E5_HISTORI	:= STR0102 //"SALDO INICIAL"
				SE5->E5_VALPAG		:= nSaldoIni
				SE5->E5_BANCO		:= cBanco
				SE5->E5_AGENCIA	:= cAgencia
				SE5->E5_CONTA		:= cConta
				SE5->E5_RECPAG		:= "R"
				SE5->E5_JUROS		:= 0
				SE5->E5_MULTA		:= 0
				SE5->E5_DESC		:= 0
				SE5->E5_MOVBCO		:= "1" 
				SE5->E5_FILIAL		:= xFilial("SE5")
				SE5->E5_FILORIG	:= cFilAnt
				SE5->E5_FLUXO		:= "1" //"Sim"
				SE5->E5_DTCRED	:= date()
			MsUnlock()
        EndIf        

		// Atualiza Saldo Bancario
		SmAtuSalBco(cBanco, cAgencia, cConta, date(), nSaldoIni, "+")
        
        RestArea( aArea )
        
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfProdut³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao dos produtos.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfProdutos( aConfig )	
       
Local lReturn := .T.

Local oDlg
Local cCodProduto := space( FieldDic( "B1_CODPROD" ,SD_FSIZE ,"SB1") )
Local cDescr      := space( FieldDic( "B1_DESCRI" ,SD_FSIZE ,"SB1") )
Local cTipo       := space( FieldDic( "B1_TIPO" ,SD_FSIZE ,"SB1") )
Local cUM         := space( FieldDic( "B1_CODUM" ,SD_FSIZE ,"SB1") )
Local cLocalEst   := space( FieldDic( "B1_LOCAL" ,SD_FSIZE ,"SB1") )
Local nSaldoIni   := 0
Local aTipoProd   := {STR0103,STR0104,STR0105; //"1-Material de Consumo"###"2-Materia Prima"###"3-Produto Acabado"
                     ,STR0106,STR0107,STR0108,STR0109} //"4-Produto Intermediário"###"5-Serviço"###"6-Serviço Intermediário"###"7-Outros"


	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0110 ,STR0111 ) //"Estoque"###"Cadastrando Produtos"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0112 ; //"Nesta janela, você pode cadastrar as principais informações sobre produtos "
                 + STR0113 ; //"e serviços de sua empresa."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Codigo do produto
    @ 40 ,20  SAY STR0114 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Código do Produto: "
    @ 40 ,130 MSGET cCodProduto Picture FieldDic( "B1_CODPROD" ,SD_FPICTURE ,"SB1")  OF oPnlCen PIXEL SIZE 50 ,9
	
    @ 60 ,20  SAY STR0115 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Descrição do Produto: "
    @ 60 ,130 MSGET cDescr Picture FieldDic( "B1_DESCRI" ,SD_FPICTURE ,"SB1")  OF oPnlCen PIXEL SIZE 100 ,9
	
    @ 80 ,20  SAY STR0116 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tipo do Produto: "
    @ 80 ,130 COMBOBOX cTipo ITEMS aTipoProd  OF oPnlCen PIXEL SIZE 100 ,9
	
	// Unidade de Medida Padrão
    @100 ,20  SAY STR0117 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Unidade de Medida Padrão: "
    @100 ,130 MSGET cUM Picture FieldDic( "B1_CODUM" ,SD_FPICTURE ,"SB1")  OF oPnlCen PIXEL SIZE 25 ,9
    
	// Código do local de estoque padrão
    @120 ,20  SAY STR0118 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Código do Local de Estoque Padrão: "
    @120 ,130 MSGET cLocalEst Picture FieldDic( "B1_LOCAL" ,SD_FPICTURE ,"SB1")  OF oPnlCen PIXEL SIZE 25 ,9
    
	// Saldo Inicial
    @140 ,20  SAY STR0101 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Saldo Inicial:"
    @140 ,130 MSGET nSaldoIni Picture FieldDic( "B2_QATU" ,SD_FPICTURE ,"SB2")  OF oPnlCen PIXEL SIZE 50 ,9 HASBUTTON
      
	@200, 20  BUTTON STR0091 SIZE 90,15 ACTION { SmViewItens( oDlg ,"SB1" ,{"B1_CODPROD","B1_DESCRI","B1_TIPO","B1_CODUM","B1_LOCAL"},{30,100,30} )} FONT OF oPnlCen PIXEL  //"Visualizar Cadastrados"
	@200, 200 BUTTON STR0092           SIZE 50,15 ACTION { If( AllTrim(cCodProduto) <> "" .And. AllTrim(cDescr) <> "" .And. AllTrim(cUM) <> "" .And. AllTrim(cLocalEst) <> "", SaveProdut( cCodProduto ,cDescr ,cTipo,cUM,cLocalEst,nSaldoIni ), Eval( { || HELP(2,STR0014,STR0015,STR0016), lReturn := .F. } ) ) } FONT OF oPnlCen PIXEL  //"Incluir Item"
                                                                         
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	
Return lReturn 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SaveProdut³ Autor ³Thiago Cachello        ³ Data ³04.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao de itens - produtos.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveProdut( cCodProduto ,cDescr ,cTipo,cUM,cLocalEst,nSaldoIni )
  
Local aArea      := GetArea()
                      
		// cadastro de novo produto
		dbSelectArea( "SB1" )				
		If !dbSeek(xFilial("SB1")+cCodProduto )
			RecLock("SB1",.T.)
				SB1->B1_CODPROD:= cCodProduto
				SB1->B1_DESCRI := cDescr
				SB1->B1_TIPO   := cTipo   
				SB1->B1_CODUM  := cUM
				SB1->B1_LOCAL  := cLocalEst								
				SB1->B1_FILIAL := xFilial("SB1")
			MsUnlock()
        EndIf      

		// cadastro de novo saldo
		dbSelectArea( "SB2" )				
		If !dbSeek(xFilial("SB2")+cCodProduto+cLocalEst )
			RecLock("SB2",.T.)
				SB2->B2_QATU    := nSaldoIni
				SB2->B2_CODPROD := cCodProduto
				SB2->B2_LOCAL   := cLocalEst	
				SB2->B2_FILIAL  := xFilial("SB2")
			
				SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
			
			MsUnlock()
        EndIf        
        
        RestArea( aArea )
        
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfLoteEc³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao do lote economico.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfLoteEcon( aConfig )	
       
Local lReturn := .T.

Local oDlg
Local nTam 	  := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")                        
Local cLoteOP := GetMv("MV_QUEBROP") + space(nTam-len(AllTrim(GetMv("MV_QUEBROP"))))
Local cLoteSC := GetMv("MV_QUEBRSC") + space(nTam-len(AllTrim(GetMv("MV_QUEBRSC")))) 
 
	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0110 ,STR0119 ) //"Estoque"###"Configurando Lote Econômico"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0120 ; //"Para reposição de materiais no estoque, seja pela produção ou compra, "
                 + STR0121 ; //"é possível utilizar o conceito de lote econômico."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// 
    @ 40 ,20  SAY STR0122 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Utiliza lote econômico na geração automática de Ordem de Produção?"
    @ 40 ,220 COMBOBOX cLoteOP ITEMS {STR0063,STR0062}  OF oPnlCen PIXEL SIZE 35 ,9 //"2-NÃO"###"1-SIM"
	
    @ 70 ,20  SAY STR0123 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Utiliza lote econômico na geração automática de Solicitação de Compra?"
    @ 70 ,220 COMBOBOX cLoteSC ITEMS {STR0063,STR0062}  OF oPnlCen PIXEL SIZE 35 ,9 //"2-NÃO"###"1-SIM"
	
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)

	If lReturn
		PutMV("MV_QUEBROP" ,cLoteOP ) 
		PutMV("MV_QUEBRSC" ,cLoteSC )		
	EndIf
	
Return lReturn


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfTipMov³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao dos Tipos de Movimento no estoque³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfTipMov( aConfig )
       
Local lReturn := .T.

Local oDlg
Local nTipo       := space( FieldDic( "F5_TIPO" ,SD_FSIZE ,"SF5") )
Local cCodTipMov  := space( FieldDic( "F5_CODTM" ,SD_FSIZE ,"SF5") )
Local cDescr      := space( FieldDic( "F5_DESCRI" ,SD_FSIZE ,"SF5") )
Local cEmpenho    := space( FieldDic( "F5_ATUEMP" ,SD_FSIZE ,"SF5") )  

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0110 ,STR0124 ) //"Estoque"###"Cadastrando Tipos de Movimentação"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0125 ; //"Para tratar as movimentações internas no estoque, você pode cadastrar as regras para as requisições, "
                 + STR0126 ; //"devoluções e produções."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
    @ 40 ,20  SAY STR0127 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tipo: "
   	@ 40 ,130  COMBOBOX nTipo ITEMS {STR0128,STR0129,STR0130} OF oPnlCen PIXEL SIZE 60 ,9   	  //"1-Produção"###"2-Requisição"###"3-Devolução"
   	
    @ 60 ,20  SAY STR0131 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Código do Tipo de Movimentação:"
    @ 60 ,130 MSGET cCodTipMov Picture FieldDic( STR0132 ,SD_FPICTURE ,"SF5")  OF oPnlCen PIXEL SIZE 50 ,9 //"F5_CODTM"
    	
    @ 80 ,20  SAY STR0133 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Descrição do Tipo de Movimentação:"
    @ 80 ,130 MSGET cDescr Picture FieldDic( STR0134 ,SD_FPICTURE ,"SF5")  OF oPnlCen PIXEL SIZE 100 ,9 //"F5_DESCRI"
    	
    @100 ,20  SAY STR0135 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Se deve atualizar o empenho: "
    @100 ,130 COMBOBOX cEmpenho ITEMS {STR0062,STR0063}  OF oPnlCen PIXEL SIZE 35 ,9 //"1-SIM"###"2-NÃO"
    
	@200, 20  BUTTON STR0091 SIZE 90,15 ACTION { SmViewItens( oDlg ,"SF5" ,{"F5_CODTM","F5_DESCRI","F5_ATUEMP","F5_TIPO"},{40,100,40} )} FONT OF oPnlCen PIXEL  //"Visualizar Cadastrados"
	@200, 200 BUTTON STR0092           SIZE 50,15 ACTION { If( AllTrim(cCodTipMov) <> "" .And. AllTrim(cDescr) <> "", SaveTipMov( cCodTipMov ,cDescr ,cEmpenho, nTipo ), Eval( { || HELP(2,STR0014,STR0015,STR0016), lReturn := .F. } ) ) } FONT OF oPnlCen PIXEL  //"Incluir Item"
    
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SaveTipMov³ Autor ³Thiago Cachello        ³ Data ³04.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao de itens - tipo de movimentacoes 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveTipMov( cCodTipMov ,cDescr ,cEmpenho ,nTipo )
  
Local aArea		:= GetArea()
                      
		// cadastro de novo tipo
		dbSelectArea( "SF5" )				
		If !dbSeek(xFilial("SF5")+cCodTipMov )
			RecLock("SF5",.T.)
				SF5->F5_CODTM  := cCodTipMov
				SF5->F5_DESCRI := cDescr
				SF5->F5_ATUEMP := cEmpenho   
				SF5->F5_TIPO   := AllTrim(nTipo) 												
				SF5->F5_FILIAL := xFilial("SF5")
			MsUnlock()
        EndIf      
        
        RestArea( aArea )
        
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfCondPa³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao das Condiçoes de Pagamento.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfCondPagto( aConfig )
       
Local lReturn := .T.

Local oDlg
Local nTipo   := space( FieldDic( "E6_TIPO" ,SD_FSIZE ,"SE6") )
Local cCodigo := space( FieldDic( "E6_CODCND" ,SD_FSIZE ,"SE6") )
Local cDescr  := space( FieldDic( "E6_DESCTP" ,SD_FSIZE ,"SE6") )
Local cParam  := space( FieldDic( "E6_COND" ,SD_FSIZE ,"SE6") )

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0136 ,STR0137 ) //"Compras"###"Cadastrando Condições de Pagamento"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0138 ; //"As condições de pagamento definem a forma pela qual um pagamento será efetuado, "
                 + STR0139 ; //"ou seja, como e quando o valor será pago ou recebido."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	//
    @ 40 ,20  SAY STR0140 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tipo de condição de pagamento: "
   	@ 40 ,130  COMBOBOX nTipo ITEMS ;
									  { STR0141 ; //"1 - Informe o deslocamento em dias a partir da Data Base. Ex.:00,30 - 1a. parc. à vista - 2a. parc. 30 dias."
		                               ,STR0142 ; //"2 - Intervalo entre a primeira x multiplicador(7), nr. de dupl. e intervalo de dias entre duplicatas.: Ex.341"
		                               ,STR0143 ;  //"3 - Parcelas fixas com intervalos e dias de pagamentos padronizados. Ex.: 3,42,7,14,21,28"
		                               ,STR0144 ; //"4 - Parcelas fixas com intervalos de dias, com vencimento fixo pelo dia da semana. Ex.: 4,17,2"
		                               ,STR0145 ; //"5 - Informe a carência, nr. de parcelas e intervalos entre as parcelas. Ex.: 10,12,30"
		                               ,STR0146 ; //"6 - Parcelas com intervalos de dias até o pagto com intervalos entre as parcelas. Ex.:6,15,4,30"
		                               ,STR0147 } OF oPnlCen PIXEL SIZE 260 ,9 //"7 - Dias fixos de vencto. mês a mês. Ex.:03,05,10,15,20,25,30,05,10,15,20,25,30."
		        					 	
    @ 60 ,20  SAY STR0148 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Código da Condição de Pagamento: "
    @ 60 ,130 MSGET cCodigo Picture FieldDic( "E6_CODCND" ,SD_FPICTURE ,"SE6")  OF oPnlCen PIXEL SIZE 50 ,9
    	
    @ 80 ,20  SAY STR0149 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Descricão da Condição de Pagamento: "
    @ 80 ,130 MSGET cDescr Picture FieldDic( "E6_DESCRI" ,SD_FPICTURE ,"SE6")  OF oPnlCen PIXEL SIZE 100 ,9
    
    @ 100 ,20  SAY STR0150 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Parâmetro: "
    @ 100 ,130 MSGET cParam Picture FieldDic( "E6_COND" ,SD_FPICTURE ,"SE6")  OF oPnlCen PIXEL SIZE 100 ,9
    	
	@200, 20  BUTTON STR0091 SIZE 90,15 ACTION { SmViewItens( oDlg ,"SE6" ,{"E6_TIPO","E6_CODCND","E6_DESCTP","E6_COND"},{40,40,100} )} FONT OF oPnlCen PIXEL  //"Visualizar Cadastrados"
	@200, 200 BUTTON STR0092           SIZE 50,15 ACTION { If( AllTrim(cCodigo) <> "" .And. AllTrim(cDescr) <> "" .And. AllTrim(cParam) <> "", SaveCondPa( nTipo ,cCodigo , cDescr, cParam ), Eval( { || HELP(2,STR0014,STR0015,STR0016), lReturn := .F. } ) ) } FONT OF oPnlCen PIXEL 	 //"Incluir Item"
    
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	
Return lReturn

/*/

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SaveCondPa³ Autor ³Thiago Cachello        ³ Data ³04.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao de itens - condiçoes de pagamento 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveCondPa( nTipo ,cCodigo , cDescr, cParam )
  
Local aArea		:= GetArea()
                      
		// cadastro de novo tipo
		dbSelectArea( "SE6" )				
		If !dbSeek(xFilial("SE6")+cCodigo )
			RecLock("SE6",.T.)
				SE6->E6_TIPO   := AllTrim(nTipo)
				SE6->E6_CODCND := cCodigo
				SE6->E6_DESCTP := cDescr   
				SE6->E6_COND   := cParam												
				SE6->E6_FILIAL := xFilial("SE6")
			MsUnlock()
        EndIf      

        RestArea( aArea )
        
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfCustEn³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao do Cálculo do custo de entrada.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfCustEnt( aConfig )
       
Local lReturn := .T.

Local oDlg
Local nTam 		 := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")
Local nParametro := GetMv("MV_CUSENT") + space(nTam-len(AllTrim(GetMv("MV_CUSENT")))) 

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo                
	PainelTitulo( oDlg ,STR0136 ,STR0151 ) //"Compras"###"Cálculo do Custo de Entrada"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0152 ; //"O cálculo do custo médio é influenciado pelo custo de entrada, assim, a parametrização do "
    		     + STR0153 ; //"cálculo deste custo é fundamental para que o sistema efetue o custo médio de acordo com a "
    		     + STR0154 ; //"necessidade da empresa."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT

    @ 70 ,20  SAY STR0155 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Parametrização do Custo de Entrada: "
   	@ 70 ,130  COMBOBOX nParametro ITEMS {STR0156,STR0157} OF oPnlCen PIXEL SIZE 60 ,9   //"Diario"###"Vencimento"

	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)

	If lReturn
		PutMV("MV_CUSENT" ,nParametro ) 		
	EndIf
	
Return lReturn


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfTabPre³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao das tabelas de preço.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfTabPreco( aConfig )
       
Local lReturn := .T.

Local oDlg
Local nTam 	:= FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")
Local cTab1 := GetMv("MV_PRCVEN1") + space(nTam-len(AllTrim(GetMv("MV_PRCVEN1")))) 
Local cTab2 := GetMv("MV_PRCVEN2") + space(nTam-len(AllTrim(GetMv("MV_PRCVEN2")))) 
Local cTab3 := GetMv("MV_PRCVEN3") + space(nTam-len(AllTrim(GetMv("MV_PRCVEN3")))) 

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo
	PainelTitulo( oDlg ,STR0069 ,STR0158 ) //"Financeiro"###"Configurando Tabelas de Preço"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0159 ; //"Há três tabelas de preços distintas utilizadas pelo sistema, e você pode definir "
                 + STR0160 ; //"a nomenclatura de cada uma delas conforme sua necessidade."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// 
    @ 40 ,20  SAY STR0161 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tabela 1: "
    @ 40 ,130 MSGET cTab1 Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9

    @ 60 ,20  SAY STR0162 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tabela 2: "
    @ 60 ,130 MSGET cTab2 Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9

    @ 80 ,20  SAY STR0163 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Tabela 3: "
    @ 80 ,130 MSGET cTab3 Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9
    
	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	                          
	If lReturn
		PutMV("MV_PRCVEN1" ,cTab1 ) 		
		PutMV("MV_PRCVEN2" ,cTab2 ) 
		PutMV("MV_PRCVEN3" ,cTab3 ) 
	EndIf
		
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfEspVol³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao da Especime de Volume.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfEspVol( aConfig )
       
Local lReturn := .T.

Local oDlg
Local nTam 	  := FieldDic( "X6_CONTEUD" ,SD_FSIZE ,"SX6")
Local cEspVol := GetMv("MV_ESPPADS") + space(nTam-len(AllTrim(GetMv("MV_ESPPADS")))) 

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo
	PainelTitulo( oDlg ,STR0069 ,STR0164 ) //"Financeiro"###"Configurando Espécie de Volume"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0165 ; //"A descrição da espécie de volume utilizada nos documentos de saída e pedidos de "
                 + STR0166 ; //"venda gerados pode ser padronizada no sistema, a seu critério."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// 
    @ 40 ,20  SAY STR0167 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Espécie de Volume : "
    @ 40 ,130 MSGET cEspVol Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9

	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0037 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Avançar"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
	   
	If lReturn
		PutMV("MV_ESPPADS" ,cEspVol ) 		
	EndIf
	
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ConfNumNF ³ Autor ³Reynaldo Miyashita     ³ Data ³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Assistente de configuracao da numeração de notas fiscais.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfNumNF( aConfig )
       
Local lReturn := .T.

Local oDlg
Local cSerie := space(len(AllTrim(GetMv("MV_NUMNF")))) 
Local cNumer := space(len(AllTrim(GetMv("MV_NUMNF"))))

	DEFINE MSDIALOG oDlg FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlg:lMaximized := .T.

	// Titulo
	PainelTitulo( oDlg ,STR0069 ,STR0168 ) //"Financeiro"###"Configurando Numeração de Nota Fiscal"

    // painel de instrucoes da tela                                     
	PainelInstr( oDlg, STR0169 ; //"O sistema permite a você configurar a numeração e a série das notas fiscais geradas "
                 + STR0170 ; //"no sistema, podendo alterá-las a qualquer momento, quando necessário."
               )

	oPnlCen := TPanel():New(2,2,'',oDlg, , .T., .F.,, ,30,30,.F.,.F. )
	oPnlCen:Align := CONTROL_ALIGN_ALLCLIENT
	
	// 
    @ 40 ,20  SAY STR0171 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Série : "
    @ 40 ,130 MSGET cSerie Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9

	// 
    @ 60 ,20  SAY STR0172 of oPnlCen SIZE 400,9 PIXEL FONT oBold  //"Numeração Atual da Série : "
    @ 60 ,130 MSGET cNumer Picture "@!"  OF oPnlCen PIXEL SIZE 50 ,9
                                                                                         
	@200, 20  BUTTON STR0091 SIZE 90,15 ACTION { SmViewItens( oDlg ,,{STR0173,STR0174},{10,30},SmRegNF() )} FONT OF oPnlCen PIXEL  //"Visualizar Cadastrados"###"Serie"###"Numeracao"
	@200, 200 BUTTON STR0092           SIZE 50,15 ACTION { If( AllTrim(cSerie) <> "" .And. AllTrim(cNumer) <> "", SaveNumNF( cSerie, cNumer ), Eval( { || HELP(2,STR0014,STR0015,STR0016), lReturn := .F. } ) ) } FONT OF oPnlCen PIXEL 	 //"Incluir Item"

	@280, 350 BUTTON STR0053  SIZE 50,15 ACTION {lReturn := .F. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Voltar"
	@280, 410 BUTTON STR0175 SIZE 50,15 ACTION {lReturn := .T. ,oDlg:End()} OF oDlg PIXEL FONT oBold //"Gravar e Sair"

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
		
Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SaveNumNF    ³ Autor ³ Thiago Cachello	   ³ Data ³ 07.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de numeração de notas fiscais.      				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SaveNumNF( cSerie,cNumer )

Local cNumNF := ""
          
// obtem a numeracao das series das notas fiscais
cNumNF := GetMV( "MV_NUMNF" )      
                                             
If Empty( cNumNF)                                      
	// adiciona o nova serie e numeracao da nota fiscal.
	cNumNF := cSerie + "=" +cNumer         
Else
	// adiciona o nova serie e numeracao da nota fiscal.
	cNumNF := cNumNF + ";" + cSerie + "=" +cNumer
EndIf

// grava no parametro MV_NUMNF (tabela SX6- Parametros)
PutMv( "MV_NUMNF" ,cNumNF )
	
Return( .T. )    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmRegNF   ³ Autor ³Reynaldo Miyashita     ³ Data ³03.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as series e numeracao das notas fiscais³±±
±±³          ³que estao no parametro MV_NUMNF                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ (nenhum)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRegistro                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmRegNF()
Local aRetorno := {}
Local cValor := ""
Local cLinha := ""
Local cSeparador := ";"
Local cAttrib := "="
Local cSerie :=  ""
Local cNumer :=  ""

	cSeparador := ";"
	cAttrib := "="
	//Parametrização da especie no documento de saida
	cValor := GetMv( "MV_NUMNF" )
	cValor += cSeparador
	While At(cSeparador,cValor)>0 
		// obtem a serie e a numeracao da serie
		cLinha := Substr(cValor,1,At(cSeparador,cValor)-1)
		
		// serie da nota fiscal
		cSerie :=  Substr(cLinha,1,At(cAttrib,cLinha)-1)
		// numeracao da nota fiscal
		cNumer :=  Substr(cLinha,At(cAttrib,cLinha)+1 ,len(cLinha))
		
		// adiciona a serie no array de retorno
		aadd( aRetorno, {cSerie,cNumer})
		                                                                                    
		// exclui a especie de nota fiscal (processado)
		cValor := Substr(cValor,At(cSeparador,cValor)+1,Len(cValor)-At(cSeparador,cValor))		
	End

Return aRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmViewIten³ Autor ³Reynaldo Miyashita     ³ Data ³03.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Browse com os registros da tabela.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oDlgPrinc - Objeto da dialog Principal                     ³±±
±±³          ³ cArea     - Nome o Alias desejado                          ³±±
±±³          ³ aCampos   - Nome dos campos do alias desejado              ³±±
±±³          ³ aTam      - Tamanho de cada coluna do browse               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SmViewItens( oDlgPrinc ,cArea ,aCampos,aTam ,aRegistros )

Local oDlg
Local oBrowse
Local aArea := GetArea()   
Local cExpressao := "'"
Local nCount     := 0 
Local aTitulos := {}

Local cTitle := STR0176 //"Itens cadastrados"

DEFAULT cArea := ""
DEFAULT aRegistros := {}
Private cPrefArea  := ""
Private cFilArea   := ""

	If ! Empty(cArea)
		dbSelectArea( cArea )
		xFilial()
		cFilArea := xFilial(cArea)
		cPrefArea := SubStr(cArea,2,2)
		While cArea->cPrefArea+"_FILIAL" == cFilArea .And. ! EOF()
			aTmp := {}
			For nCount := 1 to len(aCampos)
				aAdd(aTmp ,Transform( &(aCampos[nCount]), FieldDic( aCampos[nCount] ,SD_FPICTURE ,cArea) ) )
			Next nCount
			
			aAdd( aRegistros, aTmp )
			dbSkip()
		End
		
		RestArea(aArea)

		For nCount := 1 to len(aCampos)
			aAdd( aTitulos ,FieldDic( aCampos[nCount] ,SD_FTITLE ,cArea) ) 
		Next nCount
		
	EndIf

 	If ! (Empty(aRegistros)) 
	
		If ! (Empty(aCampos))
		
			DEFINE MSDIALOG oDlg FROM 0,0  TO 350,400 TITLE cTitle Of oDlgPrinc PIXEL 
			
			@ 1, 1 SCROLLBOX oPanel  SIZE 25,50 Of oDlg
			oPanel:Align := CONTROL_ALIGN_BOTTOM
			@ 5, 80 BUTTON STR0053 SIZE 50,15 ACTION {oDlg:End()} OF oPanel PIXEL FONT oBold //"Voltar"
			
			oBrowse := TwBrowse():New(000,000,000,000,,aTitulos,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
			oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
			oBrowse:SetArray(aRegistros)
			oBrowse:bLine := { || aRegistros[oBrowse:nAT] }
			oBrowse:refresh()
	
		  	ACTIVATE MSDIALOG oDlg CENTERED ON INIT(.T.)
					
  		EndIf
	 
	EndIf	
	

Return( .T. )