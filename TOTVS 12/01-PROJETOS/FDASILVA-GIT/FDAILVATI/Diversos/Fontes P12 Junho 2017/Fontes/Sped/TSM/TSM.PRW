#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSM.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³    TSM   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa principal do Totvs SPED Manager                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function TSM() 

Local	oSpedM, oApp
Local	cURL		:=	GetSrvProfString("TSMADRESS","")
Local	cCNPJCPFLog	:=	""
Local	cIdEnt		:=	Space(6)
Local	cCNPJEnt	:=	Space(14)
Local	cUFEnt		:=	Space(2)
Local 	cDirRec		:=	""
Local   cIEEnt      :=	Space(20)
Local   cRazaoS     :=	Space(250)
Local	aCNPJs		:=	{}
Local   bFunction1  := {||}
Local   bFunction2  := {||}
Local   bDefault    := {|oPanel,oApp| MyAviso("TSM", STR0018+CRLF+STR0019,{"OK"})}	//"Funcao Desabilitada."###"Para habilita-la acesse o painel de controle."
Local	nX			:=	0
Local   cLogo       :=  GetPartLogo()
Local   lInit       :=  .T.
Local   aMenu       :=  {}
Local   lNewMenu    :=  .F.        
Local   cPartner    :=  Upper(AllTrim(GetSrvProfString("TSMPARTNER","")))
Local  lValUrl		:= .T.			// Substitui validação da Função GENIsReady para  múltiplos endereços URL quado cURL estiver preenchida 
Local  lSetExact   :=  Iif(GetSrvProfString("TSM_SET_EXACT","0")=="1",.T.,.F.)

Private	lJobNfe     :=  Iif(Val(GetSrvProfString("TSMJOBSLEEP","30"))>=5,.T.,.F.)
Private oPanel
Private lUrlMultEmp	:= IIF(Empty (cURL) ,  .T.  ,  .F. ) // Variável para validação se será usado  múltiplos endereços URL  
Private aAuxCont	:= Array(1,26)
Private nMultItem	:= 1

Set Date British 

If lSetExact
	Set Exact on 
EndIf

SetSkinDefault()   
CriaPublica()

If !lUrlMultEmp // Se não for  múltiplos endereços URL faz a validação normal do serviço 
	 lValUrl :=	GENIsReady(cURL,cIdEnt,1,.T.)	
Endif	

If lValUrl
	oSpedM	:=	FWSmallApplication():New(STR0001, cLogo, 69,37 )	//"Totvs Sped Manager"

	If oSpedM:Login()
	
		TSM_INIT(lInit)         
		If lInit
			aMenu       :=  TsmMontaMenu()
		EndIf
		lNewMenu    :=  !Empty(aMenu)


	
		aAux	:=	oSpedM:GetCNPJs()
		For nX := 1 To Len(aAux)
			aAdd(aCNPJs,{aAux[nX]})
		Next nX
		                                                                                                          	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita o menu classico.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lNewMenu
			cMsg	:=	STR0002	//"Selecionar a entidade(contribuinte) responsável pelos documentos fiscais a serem transmitidos pelo Totvs SPED Manager."
			oSpedM:AddFolder(STR0003, cMsg, {|oPanel,oApp| TSM_CONT(oApp:oMainWnd,oApp,@cURL,aCNPJs,@cIdEnt,@cCNPJEnt,@cUFEnt,@cIEEnt,@cRazaoS)})	//"Entidade"
	
			cMsg	:=	STR0006	//"Esta opção permite verificar o status da comunicação entre o TSS e a SEFAZ."
			oSpedM:AddFolder(STR0007,cMsg,, {|oPanel,oApp| TSM_STAT(oPanel,oApp,cURL,cIdEnt,cRazaoS,cCNPJEnt)})	//"Status SEFAZ"
	
			If !lJobNfe		
				cMsg	:=	STR0004	//"Nesta opção deveremo apontar o servidor Totvs SPED Service, além de configurar o certificado e os serviços de e-mail."
				oSpedM:AddFolder(STR0005, cMsg,, {|oPanel,oApp| TSM_CFG(oPanel,oApp,@cURL,cIdEnt,cCNPJEnt,cRazaoS)})	//"Configuração"
	
			EndIf      
				cMsg	:=	STR0008	//"Esta opção permite informar os parâmetros de transmissão dos documentos fiscais e a impressão da DANFE através do menu Monitoramento."
				oSpedM:AddFolder(STR0009,cMsg,, {|oPanel,oApp| TSM_PAR(oPanel,oApp,cIdEnt,cURL,cCNPJEnt,cRazaoS)})	//"Parâmetros"
	
			If !lJobNfe	
				cMsg	:=	STR0010	//"Devemos utilizar esta opção para enviar os documentos fiscais a SEFAZ."
				oSpedM:AddFolder(STR0011,cMsg,, {|oPanel,oApp| TSM_TRF(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cRazaoS)})	//"Transmissão"
			EndIf		
	
			cMsg	:=	STR0012	//"Nesta opção temos a possibilidade de monitorar os documentos fiscais transmitidos, veririfcar as mensagens retornadas pela SEFAZ e validar os Schemas."
			oSpedM:AddFolder(STR0013,cMsg,, {|oPanel,oApp| TSM_MON(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cRazaoS)})	//"Monitor"
	
			cMsg	:=	STR0016//"Nesta opção é permitido a digitação manual de notas"
			oSpedM:AddFolder(STR0017,cMsg,{|oApp| TSM_InitDig(oApp)}, {|oPanel,oApp| TSM_DIGITA(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt)})	//"Digitação"
	
		Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita o novo menu                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If aMenu[1][2] .Or. IsUserAdv(oSpedM)
		    	bFunction1 := {|oPanel,oApp| TSM_CONT(oPanel,oApp,@cURL,aCNPJs,@cIdEnt,@cCNPJEnt,@cUFEnt,@cIEEnt,@cRazaoS)}
		    	bFunction2 := {||}
		    Else
		    	bFunction1 := {|oPanel,oApp| TSM_CONT(oPanel,oApp,@cURL,aCNPJs,@cIdEnt,@cCNPJEnt,@cUFEnt,@cIEEnt,@cRazaoS)}
		    	bFunction2 := {||}
		    EndIf			    
			cMsg	:=	STR0002	//"Selecionar a entidade(contribuinte) responsável pelos documentos fiscais a serem transmitidos pelo Totvs SPED Manager."
			oSpedM:AddFolder(STR0003, cMsg, bFunction1)	//"Entidade"
	                                                                                            
	                                  
		    If aMenu[2][2] .Or. IsUserAdv(oSpedM)
		    	bFunction1 := {|oPanel,oApp| TSM_CFG(oPanel,oApp,@cURL,cIdEnt,cCNPJEnt,cRazaoS)}
		    	bFunction2 := {||}
		    Else
			    bFunction1 := bDefault
			    bFunction2 := {||}
		    EndIf			    
			cMsg	:=	STR0004	//"Nesta opção deveremo apontar o servidor Totvs SPED Service, além de configurar o certificado e os serviços de e-mail."
			oSpedM:AddFolder(STR0005, cMsg,, bFunction1)	//"Configuração"

		    If aMenu[3][2] .Or. IsUserAdv(oSpedM)
		    	bFunction1 := {|oPanel,oApp| TSM_PAR(oPanel,oApp,cIdEnt,cURL,cCNPJEnt,cRazaoS)}
		    	bFunction2 := {||}
		    Else
			    bFunction1 := bDefault
			    bFunction2 := {||}
		    EndIf			    
			cMsg	:=	STR0008	//"Esta opção permite informar os parâmetros de transmissão dos documentos fiscais e a impressão da DANFE através do menu Monitoramento."
			oSpedM:AddFolder(STR0009,cMsg,, bFunction1)	//"Parâmetros"

		    If aMenu[4][2] .Or. IsUserAdv(oSpedM)
		    	bFunction1 := {|oPanel,oApp| TSM_TRF(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cRazaoS)}
		    	bFunction2 := {||}
		    Else
			    bFunction1 := bDefault
			    bFunction2 := {||}
		    EndIf			    
			cMsg	:=	STR0010	//"Devemos utilizar esta opção para enviar os documentos fiscais a SEFAZ."
			oSpedM:AddFolder(STR0011,cMsg,, bFunction1)	//"Transmissão"

		    If aMenu[5][2] .Or. IsUserAdv(oSpedM)
		    	bFunction1 := {|oPanel,oApp| TSM_MON(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cRazaoS)}
		    	bFunction2 := {||}
		    Else
			    bFunction1 := bDefault
			    bFunction2 := {||}
		    EndIf			    
	
			cMsg	:=	STR0012	//"Nesta opção temos a possibilidade de monitorar os documentos fiscais transmitidos, veririfcar as mensagens retornadas pela SEFAZ e validar os Schemas."
			oSpedM:AddFolder(STR0013,cMsg,, bFunction1)	//"Monitor"

		    If aMenu[6][2] .Or. IsUserAdv(oSpedM)
		    	bFunction1 := {|oPanel,oApp| TSM_DIGITA(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt)}
		    	bFunction2 := {|oApp| TSM_InitDig(oApp)}
		    Else
			    bFunction1 := bDefault
			    bFunction2 := {||}
		    EndIf			    
	
			cMsg	:=	STR0016//"Nesta opção é permitido a digitação manual de notas"
			oSpedM:AddFolder(STR0017,cMsg,bFunction2, bFunction1)	//"Digitação"

		    bFunction1 := {|oPanel,oApp| TSM_PANEL(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cRazaoS,cIEEnt)}
			cMsg	:=	STR0020	//"Painel de Controle"
			oSpedM:AddFolder(STR0020,cMsg,,bFunction1)	//"Painel de Controle"
		EndIf	
		oSpedM:Activate()
	Else
		oSpedM:DeActivate()
	EndIf
EndIf
Return



Function VerTsm()
Local aVersion := {}
Local cVersion := ""
Local Nx       := 0

Aadd(aVersion, {STR0021, 	"2.00",.T.}) // Versao TSM
Aadd(aVersion, {STR0022, 	"2.00",.T.}) // Versao Digitador
Aadd(aVersion, {STR0023, 	"2.00",.T.}) // Versao COnversor TXT
Aadd(aVersion, {STR0024, 	"1.00",.T.}) // Versao AutoPrint  

For Nx := 1 to Len(aVersion)
	cVersion +=  aVersion[Nx][1] +" : " + aVersion[Nx][2] + CRLF +Replicate("_",50)+ CRLF
Next

Return({aVersion,cVersion})
         
