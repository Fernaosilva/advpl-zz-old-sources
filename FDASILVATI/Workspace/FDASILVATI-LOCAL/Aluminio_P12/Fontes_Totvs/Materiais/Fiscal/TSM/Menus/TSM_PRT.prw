#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMPRT.CH"

#DEFINE CONST_SEMIMPRESS "Nenhuma Impressora Disponivel"
#DEFINE CONST_SEMPORTAS  "Nao existem portas disponiveis"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TSM_PRT  ³ Autor ³Roberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa principal do Job de impressao do Totvs SPED Manager³±±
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
Main Function TSM_PRT() 

Local	oSpedM, oApp
Local	cURL		:= GetSrvProfString("TSMADRESS","")
Local   cPartner    := Upper(AllTrim(GetSrvProfString("TSMPARTNER","")))
Local   cIdEnt      := ""
Local   cLogo       := GetPartLogo()
Local	lValUrl		:=	.T.
Private	cAcesso	    := Replicate("S",255)
Private __CUSERID   := "000000"

Private	lJobNfe     := Iif(Val(GetSrvProfString("TSMJOBSLEEP","30"))>=5,.T.,.F.)
Private oPanel
Private lUrlMultEmp	:= IIF(Empty (cURL) ,  .T.  ,  .F. ) // Variável para validação se será usado  múltiplos endereços URL  
Private	lSetExact   :=  Iif(GetSrvProfString("TSM_SET_EXACT","0")=="1",.T.,.F.)

Set Date British 
If lSetExact
	Set Exact on 
EndIf

If !lUrlMultEmp // Se não for  múltiplos endereços URL faz a validação normal do serviço 
	 lValUrl :=	GENIsReady(cURL,cIdEnt,1,.T.)	
Endif	
     
If lValUrl
	oSpedM	:=	FWSmallApplication():New(STR0001, cLogo, 69,37 )
	cMsg	:=	STR0002	//"Auto Impressao"
	oSpedM:AddFolder(STR0002, cMsg, {|oPanel,oApp| TSM_MAINPT(oPanel,oApp)} )	//"Auto Impressao"

	oSpedM:Activate()

EndIf
Return                                                                                       



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_MAINPT³ Autor ³Roberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Interface do Job de impressao do Totvs SPED Manager         ³±±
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

Function TSM_MAINPT(oPanel,oApp)

Local oPn1, oPn2, oPn3, oPn4, oPn5, oPnGet, oPnSay, oMemo
Local oData1, oData2, oConfirma, oPrintDest , oLocalDest , oOrient, oConfig, oModelo, oVias
Local cRootPath     := GetSrvProfString("ROOTPATH","")
Local cStartPath    := GetSrvProfString("STARTPATH","")
Local cSession		:= GetPrinterSession()
Local cPrintDest   	:= GetProfString(cSession,"DEFAULT","vazio",.T.)
Local cLocalDest   	:= GetProfString(cSession,"LOCAL","vazio",.T.)
Local cOrient		:= GetProfString(cSession,"ORIENTATION","vazio",.T.)
Local oProcess      := nil
Local lOk      		:= .F.
Local cEnv          := GetEnvServer()
Local lEnd          := .F.
Local cModelo       := Space(Len("DEFAULT"))
Local cVias         := Space(3)
Local nEspera		:= 0
Private lJobNfe     := Iif(Val(GetSrvProfString("TSMPRINTSLEEP","0")) >= 10,.T.,.F.)
Private cFileTxt 
Private cMsg

cModelo      := GetPvProfString( cEnv ,"VERSAODANFE","DEFAULT","TSM.INI")+Space(7)
cVias        := GetPvProfString( cEnv ,"PRINTVIAS"  ,"1" ,"TSM.INI")+Space(2)
nEspera		 := Val(GetSrvProfString("TSMPRINTSLEEP","10"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Tela de Parametros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 000, 000 MSPANEL oPn1 OF oPanel SIZE 000,015
oPn1:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn1 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0003 SIZE 050,100 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"IMPRESSORA"
@ 000,070 MSGET oPrintDest VAR cPrintDest SIZE 140,010 PICTURE "@!" PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY


@ 000, 000 MSPANEL oPn2 OF oPanel SIZE 000,015
oPn2:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn2 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0004 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"LOCAL"
@ 000,070 MSGET oLocalDest VAR cLocalDest SIZE 140,010 PICTURE "@!" PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY


@ 000, 000 MSPANEL oPn3 OF oPanel SIZE 000,015
oPn3:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn3 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn3 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0005 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)//"Filial"	//"ORIENTACAO"
@ 000,070 MSGET oOrient VAR cOrient SIZE 140,010 PICTURE "@!" PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY


@ 000, 000 MSPANEL oPn7 OF oPanel SIZE 000,015
oPn7:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn7 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn7 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0006 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)//"Filial"	//"MODELO"
@ 000,070 MSGET oModelo VAR cModelo SIZE 140,010 PICTURE "@!" PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY


@ 000, 000 MSPANEL oPn8 OF oPanel SIZE 000,015
oPn8:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn8 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn8 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0007 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"VIAS"
@ 000,070 MSGET oVias VAR cVias SIZE 140,010 PICTURE "@!" PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY


@ 000, 000 MSPANEL oPn4 OF oPanel SIZE 000,015
oPn4:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn4 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn4 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0008 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"INTERVALO"
@ 000,070 MSGET oEspera VAR nEspera SIZE 030,010 PICTURE "9999" PIXEL OF oPnGet COLOR RGB(103, 103, 103)


@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,8 OF oPanel PIXEL NO BORDER
oImg2:lStretch := .F.
oImg2:Align := CONTROL_ALIGN_TOP


@ 000, 000 MSPANEL oPn6 OF oPanel SIZE 000,015
oPn6:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn6 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn6 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 000,010 SAY STR0009   SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"STATUS


If lJobNfe  
	cResource := "OK.PNG"
Else
	cResource := "CANCEL.PNG"
EndIf

@ 000,000 BITMAP oImg3 RESOURCE cResource SIZE 18,18 OF oPnSay PIXEL NO BORDER
oImg3:lStretch := .F.
oImg3:Align := CONTROL_ALIGN_TOP




@ 000, 000 MSPANEL oPn5 OF oPanel SIZE 000,015
oPn5:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn5 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn5 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT

oConfig:= TButton():New( 000, 000, STR0010, oPnGet,{|| TsmPrtSetup(oApp),;	//"CONFIGURAR"
cPrintDest  := GetProfString(cSession,"DEFAULT","vazio",.T.),;
cLocalDest  := GetProfString(cSession,"LOCAL","vazio",.T.),;
cOrient		:= GetProfString(cSession,"ORIENTATION","vazio",.T.),;
cModelo     := GetPvProfString(cEnv,"VERSAODANFE","DEFAULT","TSM.INI"),;
cVias       := GetPvProfString(cEnv,"PRINTVIAS"  ,"1" ,"TSM.INI"),;
nEspera		:= Val(GetSrvProfString("TSMPRINTSLEEP","10"))},50,10,,,,,,,,,,)


oConfirma:= TButton():New( 000, 000, STR0011, oPnGet,; 	//"INICIAR"
{|| WriteSrvProfString("TSMPRINTSLEEP",AllTrim(Str(nEspera))),;
GoPrint(lEnd,oPanel,oProcess) },50,10,,,,,,,,,,)                                    

oBreakJob:= TButton():New( 000, 000, "PARAR", oPnGet,{|| JobBreak("TSM_PRINT",0)},50,10,,,,,,,,,,)

oConfig:Align := CONTROL_ALIGN_LEFT
oConfig:SETCSS( STYLE_BTN_COMFIRM )

oConfirma:Align := CONTROL_ALIGN_LEFT
oConfirma:SETCSS( STYLE_BTN_COMFIRM )

oBreakJob:Align := CONTROL_ALIGN_LEFT
oBreakJob:SETCSS( STYLE_BTN_COMFIRM )

oPrintDest:Align := CONTROL_ALIGN_LEFT
oPrintDest:setCSS( STYLE_FORM )
oLocalDest:Align := CONTROL_ALIGN_LEFT
oLocalDest:setCSS( STYLE_FORM )
oOrient:Align := CONTROL_ALIGN_LEFT
oOrient:setCSS( STYLE_FORM )                          
oModelo:Align := CONTROL_ALIGN_LEFT
oModelo:setCSS( STYLE_FORM )                          
oVias:Align := CONTROL_ALIGN_LEFT
oVias:setCSS( STYLE_FORM )                          


oEspera:Align := CONTROL_ALIGN_LEFT
oEspera:setCSS( STYLE_FORM )                         

Return                                          

        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JobBreak ³ Autor ³Roberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa que forca a parada de servicos do TSM              ³±±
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

Function JobBreak(cJobName,nWait)
Local lRet := .F. 
Default cJobName := ""    
Default nWait  := ""    

If Empty(cJobName)
	Return(.F.)
EndIf               
                                            
Do Case
	Case cJobName == "TSM_PRINT" 
		cDesc := STR0012	//"Impressao Automatica"
		cIdJob:= 2
	Case cJobName == "TSM_JOB" 
		cDesc := STR0013	//"Transmissao Automatica"
		cIdJob:= 1
EndCase

If MsgYesNo(STR0038+cDesc+" ?" )	//"Deseja Encerrar o Servico de "
	If !File(cJobName+".lck")
	    Sleep(nWait)
		MemoWrit(cJobName+".lck","")
		lRet:= .T.
		MyAviso("",STR0014,{"OK"})	//"Servico sera encerrado em alguns segundos..."
	
	Else                                                                 
		MyAviso("",STR0015,{"OK"})		//"Ja existe uma ordem de parada do servico..."
	EndIf
EndIf	

Return(lRet)                                                   



                                                
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GoPrint  ³ Autor ³Roberto Souza          ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa que inicia o servico de impressao automatica.      ³±±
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

Static Function GoPrint(lEnd,oPanel,oProcess)
     
If MsgYesNo(STR0016)	//"Deseja iniciar o Servico de impressao automatica ?"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a janela de processamento 2 reguas                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oProcess := MsNewProcess():New( {|lEnd| TSM_PRINT(oPanel,@lEnd,oProcess)} ,STR0017,STR0018,.T.)	//"Processando..."###"Verificando registros..."
	oProcess:Activate()
	
	DelClassIntF()
	MyAviso("",STR0019,{"Ok"})	//"Servico encerrado manualmente."
EndIf	                                   

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TsmPrtSetup³ Autor ³Roberto Souza         ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa que ajusta o ambiente de impressao no TSM.         ³±±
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

Main Function TsmPrtSetup()
Local oDlg, aImpServer, aImpClient, oLocal, aImpressoras, cImpressora, oImpressora
Local oDevice ,cDevice 
Local aDevice := {}
Local aDisp   := {}
Local oButOk
Local oButCanc

Local oOrientation ,oModelo, oVias
Local nOrientation := 1
Local nLocal       := 1
Local oOk,oCancel,lOk:=.F.
Local oMargem1 ,oMargem2, oMargem3, oMargem4
Local cSession     := GetPrinterSession()
Local oBold
Local cImp, cLocal, cOrient 
Local cModelo      := Space(Len("DEFAULT"))
Local cVias        := Space(3)
Local lSrvUnix     := .T.
Local cRootPath    := GetSrvProfString("ROOTPATH","")
Local cStartPath   := GetSrvProfString("STARTPATH","")
Local cEnv         := GetEnvServer()
Local nMargem1:=nMargem2:=nMargem3:=nMargem4 := 0
Local cPathPDF		:=	""
Local oPathPDF		:=	Nil
Local	cMaskFile	:=	"Todos os arquivos |*.*"
Local	oButDir		:=	Nil
Local	cPathOldPDF	:=	""
Local	cArqIni		:=	"TSM.INI"
Local	aFrentVers	:=	{"1=Frente e Verso","0=Somente Frente"}
Local	cFrentVers	:=	""
Local	oFrentVers	:=	Nil
  
cImpressora  	:= 	GetProfString(cSession,"DEFAULT","",.T.)
nLocal       	:= 	If(GetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
nOrientation 	:= 	If(GetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
cModelo      	:= 	GetPvProfString(cEnv ,"VERSAODANFE","DEFAULT",cArqIni)+Space(7)
cVias        	:= 	Val(GetPvProfString( cEnv ,"PRINTVIAS"  ,"0" , cArqIni))
nMargem1     	:= 	Val(GetPvProfString( cEnv ,"MESQUERDA"  ,"0" , cArqIni))
nMargem2     	:= 	Val(GetPvProfString( cEnv ,"MSUPERIOR"  ,"0" , cArqIni))
nMargem3     	:= 	Val(GetPvProfString( cEnv ,"MDIREITA"   ,"0" , cArqIni))
nMargem4     	:= 	Val(GetPvProfString( cEnv ,"MINFERIOR"  ,"0" , cArqIni))
nDevice      	:= 	Val(GetPvProfString( cEnv ,"DEVICE"     ,"2" , cArqIni))
cPathPDF     	:= 	PadR(GetPvProfString(cEnv ,"PATHPDF"    ,"C:\",cArqIni),100)
cPathOldPDF	 	:=	cPathPDF
cFrentVers		:=	GetPvProfString( cEnv ,"PRINTFRENTEVERSO"     ,"1" , cArqIni)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Destinos disponiveis em 30/06/2010                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//AADD(aDevice,"DISCO") // 1
AADD(aDevice,"SPOOL") // 2
//AADD(aDevice,"EMAIL") // 3
//AADD(aDevice,"EXCEL") // 4
//AADD(aDevice,"HTML" ) // 5
AADD(aDevice,"PDF"  ) // 6

AADD(aDisp,"DISCO")
AADD(aDisp,"SPOOL")
AADD(aDisp,"EMAIL")
AADD(aDisp,"EXCEL")
AADD(aDisp,"HTML" )
AADD(aDisp,"PDF"  )

cDevice := aDisp[nDevice]


aImpServer := GetImpWindows( .T. )  // Funcao em C++ para retornar as impressoras
aImpClient := GetImpWindows( .F. )  // Funcao em C++ para retornar as impressoras

If lSrvUnix // ser for server Linux/Unix, força impressão local
	nLocal := 2
Endif

if nLocal==1
         aImpressoras:= AClone( aImpServer )
else    
         aImpressoras:= AClone( aImpClient )
endif
         
DEFINE MSDIALOG oDlg FROM 0,0 TO 548,400 OF GetWndDefault() PIXEL TITLE STR0020	//"Configuracao de Impressora"

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

@ 003, 010 SAY STR0021 FONT oBold PIXEL //"Dados da impressão"
@ 014, 000 TO 016 ,400 LABEL '' OF oDlg  PIXEL

@ 020, 005 TO 055 ,080 LABEL STR0022 OF oDlg  PIXEL	//"Local"
@ 030, 010 RADIO oLocal VAR nLocal ITEMS STR0023,STR0024 SIZE 40,9 PIXEL OF oDlg ON CHANGE If( nLocal==1,oImpressora:aItems:=aImpServer,oImpressora:aItems:=aImpClient );		//"Servidor"###"Cliente"
                                             WHEN ( !lSrvUnix )

@ 020, 085 TO 055 ,195 LABEL STR0025 OF oDlg  PIXEL	//"Orientacao"
@ 030, 095 RADIO oOrientation VAR nOrientation ITEMS STR0026,STR0027 SIZE 40,9 OF oDlg PIXEL WHEN .F.//"Retrato###"Paisagem
                  
@ 055, 005 TO 105 ,080 LABEL STR0039 OF oDlg  PIXEL	//"Destino"
@ 070, 010 COMBOBOX oDevice VAR cDevice ITEMS aDevice SIZE 060,170 OF oDlg PIXEL
@ 085, 010 COMBOBOX oFrentVers VAR cFrentVers ITEMS aFrentVers SIZE 060,170 OF oDlg PIXEL
 
@ 055, 085 TO 105 ,195 LABEL STR0040 OF oDlg  PIXEL	//"     Modelo         /         Nº Vias"

@ 068, 095 GET oModelo VAR cModelo SIZE 40,013 PICTURE "@!" OF oDlg PIXEL
@ 068, 140 GET oVias VAR cVias SIZE 30,013 PICTURE "99"  OF oDlg PIXEL

@ 105, 005 TO 155,195 LABEL STR0030 OF oDlg PIXEL	//"Margem"
    
@ 115, 010 GET oMARGEM1 VAR nMargem1 PICTURE '999' SIZE 40,12 OF oDlg PIXEL //ESQUERDA
@ 115, 095 GET oMARGEM2 VAR nMargem2 PICTURE '999' SIZE 40,12 OF oDlg PIXEL //SUPERIOR
@ 135, 010 GET oMARGEM3 VAR nMargem3 PICTURE '999' SIZE 40,12 OF oDlg PIXEL //DIREITA         
@ 135, 095 GET oMARGEM4 VAR nMargem4 PICTURE '999' SIZE 40,12 OF oDlg PIXEL //INFERIOR        

@ 119, 050 SAY STR0031 OF oDlg PIXEL	//"Esquerda"
@ 139, 050 SAY STR0032  OF oDlg PIXEL	//"Direita"
@ 119, 135 SAY STR0033 OF oDlg PIXEL	//"Superior"
@ 139, 135 SAY STR0034 OF oDlg PIXEL	//"Inferior"

@ 155, 005 TO 190,195 LABEL STR0035 OF oDlg PIXEL //Impressora                	//"Impressora"
@ 170, 010 COMBOBOX oImpressora VAR cImpressora ITEMS aImpressoras SIZE 180,170 OF oDlg PIXEL
    
@ 190, 005 TO 230,195 LABEL "Caminho PDF" OF oDlg PIXEL
@ 205, 010 GET oPathPDF VAR cPathPDF SIZE 153,013 PICTURE "@!"  OF oDlg PIXEL
oButDir	    := TButton():New( 020.2  , 041, "..." , oDlg,{|| cPathPDF := cGetFile(cMaskFile,"Selecione o diretório",,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD),cPathPDF := Iif(Empty(cPathPDF),cPathOldPDF,cPathPDF)},23,16,,,,,,,,,,)

@ 233, 005 TO 268,195 OF oDlg PIXEL

oButOk	    := TButton():New( 023.8  , 024, STR0036 , oDlg,{|| lOk:=TsmPrtVld(cPathPDF,cDevice),Iif(lOk,oDlg:End(),)},45,20,,,,,,,,,,)	//"Confirmar"	         
oButCanc    := TButton():New( 023.8  , 036, STR0037  , oDlg,{|| oDlg:End()},45,20,,,,,,,,,,)	//"Cancelar"	         

oButDir:setCSS( STYLE_BTN_COMFIRM )
oPathPDF:setCSS( STYLE_FORM )
oModelo:setCSS( STYLE_FORM )
oVias:setCSS( STYLE_FORM )
oMargem1:setCSS( STYLE_FORM )
oMargem2:setCSS( STYLE_FORM )
oMargem3:setCSS( STYLE_FORM )    
oMargem4:setCSS( STYLE_FORM )  
oButOk:SETCSS( STYLE_BTN_COMFIRM )                                                   
oButCanc:SETCSS( STYLE_BTN_COMFIRM )
         
ACTIVATE MSDIALOG oDlg CENTERED                         

If lOk 
 	If Alltrim( cImpressora ) <> CONST_SEMIMPRESS // Verifca se existe impressora para guardar no INI caso contrário não grava.
    	WriteProfString( cSession, "DEFAULT", cImpressora, .T. )
        WriteProfString( cSession, "LOCAL", If(nLocal==1,"SERVER","CLIENT"),.T. )
        WriteProfString( cSession, "ORIENTATION", If(nOrientation==1,"PORTRAIT","LANDSCAPE"), .T. )

	Endif
	 
	nDevice := aScan(aDisp,{|x| x == cDevice })
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Parametros no TSM.INI                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    WritePProString(cEnv, "VERSAODANFE",     cModelo,					cArqIni)
	WritePProString(cEnv, "PRINTVIAS",       AllTrim(Str(cVias)),		cArqIni)
	WritePProString(cEnv, "MESQUERDA",       AllTrim(Str(nMargem1)),	cArqIni)	
	WritePProString(cEnv, "MSUPERIOR",       AllTrim(Str(nMargem2)),	cArqIni)	
	WritePProString(cEnv, "MDIREITA",        AllTrim(Str(nMargem3)),	cArqIni)	
	WritePProString(cEnv, "MINFERIOR",       AllTrim(Str(nMargem4)), 	cArqIni)
	WritePProString(cEnv, "DEVICE",          AllTrim(Str(nDevice)),  	cArqIni)
	WritePProString(cEnv, "PATHPDF",         cPathPDF,                	cArqIni)
	WritePProString(cEnv, "PRINTFRENTEVERSO",cFrentVers,              	cArqIni)
Endif

Return lOk
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TsmPrtVld  ³ Autor ³Roberto Souza         ³ Data ³01.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada para validar o OK do gerenciador de impressao³±±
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
Static Function TsmPrtVld(cPathPDF,cDevice)
Local	lRet	:=	.T.

If "PDF"$cDevice .And. !":"$cPathPDF
	MyAviso("Totvs SPED Manager","Um caminho válido de uma pasta 'local' deve ser informado para salvar o arquivo .PDF.",{"OK"})
	lRet	:=	.F.
EndIf

Return lRet