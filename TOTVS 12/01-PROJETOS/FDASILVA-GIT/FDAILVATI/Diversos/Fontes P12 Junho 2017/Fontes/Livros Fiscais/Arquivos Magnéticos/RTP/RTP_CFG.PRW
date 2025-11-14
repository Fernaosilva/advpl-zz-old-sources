#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH" 
#INCLUDE "RTP.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RTP_CFG  ³ Autor ³Roberto Souza          ³ Data ³06/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de parametros do Relatório de                     ³±±
±±³          ³ Transferencia de Preços                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RTP                                                        ³±±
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
Function RTP_CFG(oPanel,oApp)

Local oPn1, oPn2, oPn3, oPn4, oPn5, oPnGet, oPnSay
Local oData1, oData2, oConfirma, oArq1 , oArq2 , oFilProc
Local cMask   := "Arquivos de Texto(*.txt) |*.txt|"
Local cArq1   := ""
Local cArq2   := ""
Local dData1  := Stod(Space(8))
Local dData2  := Stod(Space(8))
Local cFilProc:= Space(2)
Local lOk      := .F.
Private cFileTxt 
Private cMsg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Tela de Parametros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 000, 000 MSPANEL oPn1 OF oPanel SIZE 000,015
oPn1:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn1 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0005 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)
@ 000,070 MSGET oArq1 VAR cArq1 SIZE 140,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103)  READONLY
oBtDir1	:=	TButton():New( 030,150,"...",oPnGet,{||cArq1:=AllTrim(cGetFile(cMask,STR0004)),ValidGet(cArq1,lOk)}) //"Inserir arquivo"

@ 000, 000 MSPANEL oPn2 OF oPanel SIZE 000,015
oPn2:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn2 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0006 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)
@ 000,070 MSGET oArq2 VAR cArq2 SIZE 140,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) READONLY
oBtDir2	:=	TButton():New( 060,150,"...",oPnGet,{||cArq2:=AllTrim(cGetFile(cMask,STR0004)),ValidGet(cArq2,lOk)}) //"Inserir arquivo"

@ 000, 000 MSPANEL oPn3 OF oPanel SIZE 000,015
oPn3:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn3 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn3 SIZE 70,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0007 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103) //"Data Inicial"
@ 000,070 MSGET oData1 VAR dData1 SIZE 50,010 PICTURE "@D" PIXEL OF oPnGet COLOR RGB(103, 103, 103) Valid !Empty(dData1)

@ 000, 000 MSPANEL oPn4 OF oPanel SIZE 000,015
oPn4:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn4 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn4 SIZE 70,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0008 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103) //"Data Final"
@ 000,070 MSGET oData2  VAR dData2 SIZE 50,010 PICTURE "@D" PIXEL OF oPnGet COLOR RGB(103, 103, 103) Valid !Empty(dData2) .And. dData2 >= dData1

@ 000, 000 MSPANEL oPn5 OF oPanel SIZE 000,015
oPn5:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn5 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn5 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
@ 004,010 SAY STR0009 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)//"Filial"
@ 000,070 MSGET oFilProc VAR cFilProc SIZE 020,010 PICTURE "@!" PIXEL OF oPnGet COLOR RGB(103, 103, 103) VALID AllTrim(cFilProc) <> ""

@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,8 OF oPanel PIXEL NO BORDER
oImg2:lStretch := .T.
oImg2:Align := CONTROL_ALIGN_TOP

@ 000, 000 MSPANEL oPn5 OF oPanel SIZE 000,015
oPn5:Align := CONTROL_ALIGN_TOP
@ 000, 000 MSPANEL oPnGet OF oPn5 SIZE 000,000
oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
@ 000, 000 MSPANEL oPnSay OF oPn5 SIZE 070,000
oPnSay:Align := CONTROL_ALIGN_LEFT
oConfirma:= TButton():New( 000, 000, STR0010, oPnGet,;  //"Confirmar"
{|| IIF((AllTrim(cFilproc) <> "" ;
		.And. AllTrim(cArq1) <> "" ; 
		.And. AllTrim(cArq2) <> "" ; 
		.And. dData1 <> sToD(Space(8)) ;
		.And. dData2 <> sToD(Space(8))),;
		RTP_933(oPanel,oApp,@dData1,@dData2,@cArq1,@cArq2,@cFilProc),;
		MyAviso(STR0001,STR0013,{"Ok"},3))},40,10,,,,,,,,,,)//"Preencha todos os campos!"

oData1:Align := CONTROL_ALIGN_LEFT
oData1:setCSS( STYLE_FORM )
oData2:Align := CONTROL_ALIGN_LEFT
oData2:SETCSS( STYLE_FORM )
oConfirma:Align := CONTROL_ALIGN_LEFT
oConfirma:SETCSS( STYLE_BTN_COMFIRM )
oArq1:Align := CONTROL_ALIGN_LEFT
oArq1:setCSS( STYLE_FORM )
oBtDir1:Align := CONTROL_ALIGN_LEFT
oBtDir1:SETCSS( STYLE_BTN_COMFIRM )
oArq2:Align := CONTROL_ALIGN_LEFT
oArq2:setCSS( STYLE_FORM )
oBtDir2:Align := CONTROL_ALIGN_LEFT
oBtDir2:SETCSS( STYLE_BTN_COMFIRM )
oFilProc:Align := CONTROL_ALIGN_LEFT
oFilProc:setCSS( STYLE_FORM )                          

Return                                          


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidGet    ³ Autor ³Roberto Souza       ³ Data ³31/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a seleção dos arquivos a serem importados.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RTP_CFG()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidGet(cFiletxt)
lOk := .F.

If !Empty(cFiletxt)
	cMsg:=(STR0011+cFiletxt+".")//"Arquivo Selecionado "
	lOk := .T.
//	MyAviso(STR0001,cMsg,{"Ok"},3)
Else        
	cMsg:=(STR0012) // "Nenhum Arquivo Selecionado!!"
	lOk := .F.
	MyAviso(STR0001,cMsg,{"Ok"},3)
EndIf

Return(lOk)