#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMCI.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_CI    ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de cancelamento/inutilizacao por faixa de IDs        ³±±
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
Function TSM_CI(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,nTipo)
Local	lRet	:=	.T.
Local	oPn1, oPn2, oPnBut, oGetDe, oGetAte
Local	oConfirma
Local	bConfirmar	:=	{||MsgRun(STR0001,STR0002,{||Iif(ValIDs(2,cGetDe,cGetAte),(ProcCanc(cURL,cIdEnt,{cGetDe,cGetAte},cCNPJEnt,cUFEnt,.T.),.T.),.T.)})}	//"Cancelando os IDs solicitados..."###"Aguarde"
Local	bConfirmar2	:=	{||MsgRun("Processando a solicitacao...",STR0002,{||Iif(ValIDs(2,cGetDe,cGetAte),(ProcCanc(cURL,cIdEnt,{cSerie+cGetDe,cSerie+cGetAte},cCNPJEnt,cUFEnt,.T.,"2"),.T.,oDlgCI:End()),.T.)})}	//"Cancelando os IDs solicitados..."###"Aguarde"
Local	cSerie		:=	"   "
Local	cGetDe		:=	Space(12)
Local	cGetAte		:=	Space(12)
Local	lCertificado:=	.F.
Local   oBmp1 , oDlgCI , oPsw, oButOk, oButCanc
Local   lOpc := .F.
Local   oFont08    := TFont():New("Arial",08,14,,.T.,,,,.T.,.F.)                                       


Default nTipo := 2

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,@lCertificado))
	If nTipo == 1

		@ 000, 000 MSPANEL oPn1 OF oPanel SIZE 000,015
		oPn1:Align := CONTROL_ALIGN_TOP
		@ 000, 000 MSPANEL oPnGet OF oPn1 SIZE 000,000
		oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
		@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 080,000
		oPnSay:Align := CONTROL_ALIGN_LEFT
		@ 004,000 SAY STR0003 SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"ID inicial ?"
		@ 000,000 MSGET oGetDe VAR cGetDe SIZE 050,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)
		
		@ 000, 000 MSPANEL oPn2 OF oPanel SIZE 000,015
		oPn2:Align := CONTROL_ALIGN_TOP
		@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
		oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
		@ 000, 000 MSPANEL oPnSay OF oPn2 SIZE 080,000
		oPnSay:Align := CONTROL_ALIGN_LEFT
		@ 004,000 SAY STR0004 SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"ID Final ?"
		@ 000,000 MSGET oGetAte VAR cGetAte SIZE 050,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) VALID ValIDs(1,cGetDe,cGetAte)
	
		@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
		oImg2:lStretch := .T.
		oImg2:Align := CONTROL_ALIGN_TOP
		
		@ 000, 000 MSPANEL oPnBut OF oPanel SIZE 000,015
		oPnBut:Align := CONTROL_ALIGN_TOP
		@ 000, 000 MSPANEL oPnGet OF oPnBut SIZE 000,000
		oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
		@ 000, 000 MSPANEL oPnSay OF oPnBut SIZE 080,000
		oPnSay:Align := CONTROL_ALIGN_LEFT
		oConfirma	:= TButton():New( 000, 000, STR0005, oPnGet,bConfirmar,40,10,,,,,,,,,,)	//"Confirmar"
	
		oGetAte:Align := CONTROL_ALIGN_LEFT
		oGetAte:SETCSS( STYLE_FORM )
		oGetDe:Align := CONTROL_ALIGN_LEFT
		oGetDe:SETCSS( STYLE_FORM )
		oConfirma:Align := CONTROL_ALIGN_LEFT
		oConfirma:SETCSS( STYLE_BTN_COMFIRM )
	Else
	
		DEFINE MSDIALOG oDlgCI TITLE "Inutilizacao" FROM 0,0 TO 290,310 OF oDlgCI PIXEL STYLE DS_MODALFRAME
		
		oBmp1          := TBITMAP():Create(oDlgCI)
		oBmp1:cName    := "oBmp1"
		oBmp1:nWidth   := 520
		oBmp1:nHeight  := 60
		oBmp1:cBmpFile := "bg_header.png"
		oBmp1:lStretch := .T.   
		oBmp1:nTop     := 0                     
		oBmp1:nLeft    := 0                     
		
		oBmp2          := TBITMAP():Create(oDlgCI)
		oBmp2:cName    := "oBmp2"
		oBmp2:nWidth   := 180
		oBmp2:nHeight  := 60
		oBmp2:cBmpFile := "logo_totvs.png"
		oBmp2:lStretch := .T.   
		oBmp2:nTop     := 0                     
		oBmp2:nLeft    := 0                     
		
		oBmp3          := TBITMAP():Create(oDlgCI)
		oBmp3:cName    := "oBmp2"
		oBmp3:nWidth   := 120
		oBmp3:nHeight  := 60
		oBmp3:cBmpFile := GetPartLogo()//"logo_moore.png"
		oBmp3:lStretch := .T.   
		oBmp3:nTop     := 0                     
		oBmp3:nLeft    := 180                     
		
		@ 048,020 SAY "Serie" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08
		@ 045,075 MSGET oSerie VAR cSerie   PICTURE "999" SIZE 030,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) 
		
		@ 068,020 SAY "Nota Inicial" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08
		@ 065,075 MSGET oGetDe VAR cGetDe   PICTURE "999999999" SIZE 060,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) 
		
		@ 088,020 SAY "Nota Final" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08 
		@ 085,075 MSGET oGetAte VAR cGetAte  PICTURE "999999999" SIZE 060,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103)  //VALID ValIDs(1,cSerie+cGetDe,cSerie+cGetAte)
		
		oButOk	    := TButton():New( 011.2  , 012, "Confirmar" , oDlgCI, bConfirmar2               ,45,20,,,,,,,,,,)	//"Confirmar"	         
		oButCanc    := TButton():New( 011.2  , 025, "Sair"      , oDlgCI,{|| oDlgCI:End()},45,20,,,,,,,,,,)	//"Cancelar"	         
		
		@ 037,005 TO 108,150 OF oDlgCI PIXEL  
		@ 038,006 TO 107,149 OF oDlgCI PIXEL 
		
		@ 110,005 TO 138,150 OF oDlgCI PIXEL 
		@ 111,006 TO 137,149 OF oDlgCI PIXEL 
		
		oDlgCI:setCSS( STYLE_FORM )
		oSerie:setCSS( STYLE_FORM )
		oGetDe:setCSS( STYLE_FORM )
		oGetAte:setCSS( STYLE_FORM )		                           
		
		oButOk:SETCSS( STYLE_BTN_COMFIRM )
		oButCanc:SETCSS( STYLE_BTN_COMFIRM )
		
		ACTIVATE MSDIALOG oDlgCI CENTERED
	
	EndIf
Else
	If lCertificado
		oApp:SetPanel(2)
	Else
		oApp:SetPanel(1)
	EndIf
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValIDs    ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao do range informado no cancelamento/inu- ³±±
±±³Descri‡…o ³ tilizacao.                                                 ³±±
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
Static Function ValIDs(nTipo,cGetDe,cGetAte)
Local	lRet	:=	.T.

If nTipo==2 .And. (Empty(cGetDe) .Or. Empty(cGetAte))
	MyAviso(STR0006,STR0007,{"Ok"},3)	//"Atenção"###"Conteúdo é obrigatório para se executar a solicitação."
	lRet	:=	.F.
EndIf

If lRet .And. Left(cGetDe,3)<>Left(cGetAte,3)
	MyAviso(STR0006,STR0008,{"Ok"},3)	//"Atenção"###"Os três primeiros dígitos dos IDs (inicial/final) devem ser os mesmos, pois representam a série reservada a nota fiscal eletrônica."
	lRet	:=	.F.
EndIf

If lRet .And. nTipo==2 .And. (Empty(Right(PadR(cGetDe,12),9)) .Or. Empty(Right(PadR(cGetAte,12),9)))
	MyAviso(STR0006,STR0009,{"Ok"},3)	//"Atenção"###"Os nove ultimos dígitos dos IDs (inicial/final) devem ser numéricos e representar a numeração da nota fiscal eletrônica."
	lRet	:=	.F.
EndIf            

If lRet .And. (Val(cGetAte) - Val(cGetDe)) >= 10
	MyAviso(STR0006,"Por seguranca so e permitido o cancelamento / inutilizacao de no maximo 10 notas por execucao.",{"Ok"},3)	//"Atenção"###"Os três primeiros dígitos dos IDs (inicial/final) devem ser os mesmos, pois representam a série reservada a nota fiscal eletrônica."
	lRet	:=	.F.
EndIf

Return lRet




Main Function TSTODLG

Local oBmp1 , oDlgCI , oPsw, oButOk, oButCanc
Local cPsw :=Space(20)           
Local lOpc := .F.
Local lPsw := .F.
Local lOk  := .F.
Local lRet  := .F.
Local nOpc := 2
Local cRetPsw := ""
Local cNewPass := ""
Local cPswNew1 := cPswNew2 := Space(120)
Local	cGetDe		:=	Space(9)
Local	cGetAte		:=	Space(9)  
Local cSerie := Space(3)

Local oFont08    := TFont():New("Arial",08,14,,.T.,,,,.T.,.F.)                                       
      
DEFINE MSDIALOG oDlgCI TITLE "Cancelamento / Inutilizacao" FROM 0,0 TO 290,310 OF oDlgCI PIXEL STYLE DS_MODALFRAME

oBmp1          := TBITMAP():Create(oDlgCI)
oBmp1:cName    := "oBmp1"
oBmp1:nWidth   := 520
oBmp1:nHeight  := 60
oBmp1:cBmpFile := "bg_header.png"
oBmp1:lStretch := .T.   
oBmp1:nTop     := 0                     
oBmp1:nLeft    := 0                     

oBmp2          := TBITMAP():Create(oDlgCI)
oBmp2:cName    := "oBmp2"
oBmp2:nWidth   := 180
oBmp2:nHeight  := 60
oBmp2:cBmpFile := "logo_totvs.png"
oBmp2:lStretch := .T.   
oBmp2:nTop     := 0                     
oBmp2:nLeft    := 0                     

oBmp3          := TBITMAP():Create(oDlgCI)
oBmp3:cName    := "oBmp2"
oBmp3:nWidth   := 120
oBmp3:nHeight  := 60
oBmp3:cBmpFile := GetPartLogo()//"logo_moore.png"
oBmp3:lStretch := .T.   
oBmp3:nTop     := 0                     
oBmp3:nLeft    := 180                     

@ 048,020 SAY "Serie" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08
@ 045,075 MSGET oPsw     VAR cSerie     SIZE 030,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) 

@ 068,020 SAY "Nota Inicial" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08
@ 065,075 MSGET oPsw     VAR cGetDe     SIZE 060,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) 

@ 088,020 SAY "Nota Final" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08 
@ 085,075 MSGET oPsw     VAR cGetAte     SIZE 060,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) 

oButOk	    := TButton():New( 011.2  , 012, "Confirmar" , oDlgCI,{|| lOpc:=.T.,oDlgCI:End()},45,20,,,,,,,,,,)	//"Confirmar"	         
oButCanc    := TButton():New( 011.2  , 025, "Cancelar"  , oDlgCI,{|| lOpc:=.F.,oDlgCI:End()},45,20,,,,,,,,,,)	//"Cancelar"	         

@ 037,005 TO 108,150 OF oDlgCI PIXEL  
@ 038,006 TO 107,149 OF oDlgCI PIXEL 

@ 110,005 TO 138,150 OF oDlgCI PIXEL 
@ 111,006 TO 137,149 OF oDlgCI PIXEL 

oDlgCI:setCSS( STYLE_FORM )
oPsw:setCSS( STYLE_FORM )

oButOk:SETCSS( STYLE_BTN_COMFIRM )
oButCanc:SETCSS( STYLE_BTN_COMFIRM )

ACTIVATE MSDIALOG oDlgCI CENTERED
                                

Return




Main Function TSM_INUT(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt)
Local	lRet	:=	.T.
Local	oPn1, oPn2, oPnBut, oGetDe, oGetAte
Local	oConfirma
Local	cSerie		:=	"   "
Local	cGetDe		:=	Space(12)
Local	cGetAte		:=	Space(12)
Local	lCertificado:=	.F.
Local   oBmp1 , oDlgCI , oPsw, oButOk, oButCanc
Local   lOpc := .F.
Local   oFont08    := TFont():New("Arial",08,14,,.T.,,,,.T.,.F.)                                       



		DEFINE MSDIALOG oDlgCI TITLE "Inutilizacao" FROM 0,0 TO 290,310 OF oDlgCI PIXEL STYLE DS_MODALFRAME
		
		oBmp1          := TBITMAP():Create(oDlgCI)
		oBmp1:cName    := "oBmp1"
		oBmp1:nWidth   := 520
		oBmp1:nHeight  := 60
		oBmp1:cBmpFile := "bg_header.png"
		oBmp1:lStretch := .T.   
		oBmp1:nTop     := 0                     
		oBmp1:nLeft    := 0                     
		
		oBmp2          := TBITMAP():Create(oDlgCI)
		oBmp2:cName    := "oBmp2"
		oBmp2:nWidth   := 180
		oBmp2:nHeight  := 60
		oBmp2:cBmpFile := "logo_totvs.png"
		oBmp2:lStretch := .T.   
		oBmp2:nTop     := 0                     
		oBmp2:nLeft    := 0                     
		
		oBmp3          := TBITMAP():Create(oDlgCI)
		oBmp3:cName    := "oBmp2"
		oBmp3:nWidth   := 120
		oBmp3:nHeight  := 60
		oBmp3:cBmpFile := GetPartLogo()//"logo_moore.png"
		oBmp3:lStretch := .T.   
		oBmp3:nTop     := 0                     
		oBmp3:nLeft    := 180                     
		
		@ 048,010 SAY "Serie / Nota" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08
		@ 045,055 GET oSerie VAR cSerie   PICTURE "999" SIZE 030,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) 
		
//		@ 068,020 SAY "Numero NFe " SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08
		@ 045,085 GET oGetDe VAR cGetDe   PICTURE "999999999" SIZE 060,012 PIXEL OF oDlgCI COLOR RGB(103, 103, 103)
		
		@ 068,010 SAY "Motivo" SIZE 80,7 PIXEL OF oDlgCI COLOR CLR_BLUE FONT oFont08 
		@ 068,075 GET oGetAte VAR cGetAte   SIZE 080,060 PIXEL OF oDlgCI COLOR RGB(103, 103, 103) MEMO
//		@ 16 ,38  GET oGet VAR cMensagem Of oDlgAviso PIXEL SIZE aSize[nLinha][6],aSize[nLinha][5] READONLY MEMO		           
		
		oButOk	    := TButton():New( 011.2  , 012, "Confirmar" , oDlgCI, {|| oDlgCI:End(), lOpc:= .T.},45,20,,,,,,,,,,)	//"Confirmar"	         
		oButCanc    := TButton():New( 011.2  , 025, "Sair"      , oDlgCI, {|| oDlgCI:End()},45,20,,,,,,,,,,)	//"Cancelar"	         
		
		@ 037,005 TO 108,150 OF oDlgCI PIXEL  
		@ 038,006 TO 107,149 OF oDlgCI PIXEL 
		
		@ 110,005 TO 138,150 OF oDlgCI PIXEL 
		@ 111,006 TO 137,149 OF oDlgCI PIXEL 
		
		oDlgCI:setCSS( STYLE_FORM )
		oSerie:setCSS( STYLE_FORM )
		oGetDe:setCSS( STYLE_FORM )
		oGetAte:setCSS( STYLE_FORM )		                           
		
		oButOk:SETCSS( STYLE_BTN_COMFIRM )
		oButCanc:SETCSS( STYLE_BTN_COMFIRM )
		
		ACTIVATE MSDIALOG oDlgCI CENTERED

		If lOpc .And. MyAviso("Inutilizacao","Deseja realmente inutilizar a nota a seguir?"+CRLF+cSerie+"-"+cGetDe,{"CONTINUA","CANCELA"})==1

		cXml:=""

		
		Endif
		
		                 
Return
