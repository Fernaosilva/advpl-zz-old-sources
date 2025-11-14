#INCLUDE "sm2a083.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "sdic.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A083  ³ Autor ³ Fernando Machima      ³ Data ³ 30-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Programa de manutencao de Cadastro de Impostos x Zona Fiscal ³±±
±±³          ³ (Localizacao EUA)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2A083()

Local cTitulo  := ""

Private aRotina:={{OemToAnsi(STR0004),"AxPesqui",1} ,;  //"Pesquisar"
            {OemToAnsi(STR0005),"M2A083Visual",2},;  //"Visualizar"
            {OemToAnsi(STR0006),"M2A083Inclui",3},;  //"Incluir"
            {OemToAnsi(STR0007),"M2A083Altera",4},;  //"Alterar"
            {OemToAnsi(STR0008),"M2A083Exclui",5}}   //"Excluir"

cTitulo  := OemToAnsi(STR0001)  //"Cadastro de Impostos x Zona Fiscal"    

dbSelectArea("SFG")
dbSetOrder(1)

mBrowse("SFG",cTitulo,aRotina,,)  

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A083Visu³ Autor ³ Fernando Machima      ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualizacao                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A083Visual()								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A083Visual(cAlias,nReg,nOpc)

LOCAL oDlg

LOCAL nContador := 0

LOCAL cImposto
//Campos que nao serao visualizados na GetDados
LOCAL aNotUsed := {"FG_ITEM","FG_IMPOSTO"}
LOCAL aRecnos  := {}

PRIVATE oGetDados

cImposto  := SFG->FG_IMPOSTO
dbSelectArea("SFG")
dbSetOrder(1)
dbSeek(xFilial("SFG")+cImposto)
While SFG->FG_FILIAL == xFilial("SFG") .And. !EOF() .And. FG_IMPOSTO == cImposto
    nContador := nContador + 1
	dbSkip()
End

DEFINE MSDIALOG oDlg FROM 100,20 TO 362,650 TITLE OemToAnsi(STR0003) PIXEL //"Impostos x Zona Fiscal"

   	@ 09, 010 SAY OemToAnsi(STR0009) SIZE 35, 7 OF oDlg PIXEL  //"Imposto"   
   	@ 09, 052 MSGET cImposto PICTURE "@!" SIZE 35,7 WHEN .F. OF oDlg PIXEL

    oGetDados := MsGetDados():New(35,5,100,310,"SFG",nOpc,,aNotUsed,,,)
    
    PreencheaCols(@nContador,cImposto,@aRecnos)
     
    @110,260 BUTTON OemToAnsi(STR0010) SIZE 35,15   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL    //"Fechar"   
    
ACTIVATE DIALOG oDlg CENTERED

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PreencheaC³ Autor ³ Fernando Machima      ³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Preenche o aCols na visualizacao, alteracao e exclusao      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PreencheaCols(nContador,cImposto,aRecnos)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PreencheaCols(nContador,cImposto,aRecnos)

LOCAL nPosNum      := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_NUM"})
LOCAL nPosZonFis   := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_ZONFIS"})
LOCAL nPosAliq     := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_ALIQ"})
LOCAL nPosCFO_C    := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_CFO_C"})
LOCAL nPosCFO_V    := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_CFO_V"})
LOCAL nPosConcept  := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_CONCEPT"})

oGetDados:aCols := Array(nContador,8)

nContador := 0
dbSelectArea("SFG")
dbSetOrder(1)
dbSeek(xFilial("SFG")+cImposto)
While SFG->FG_FILIAL == xFilial("SFG") .And. !EOF() .And. SFG->FG_IMPOSTO == cImposto
   nContador := nContador + 1
   oGetDados:aCOLS[nContador][nPosNum]     := SFG->FG_NUM
   oGetDados:aCOLS[nContador][nPosZonFis]  := SFG->FG_ZONFIS
   oGetDados:aCOLS[nContador][nPosAliq]    := SFG->FG_ALIQ
   oGetDados:aCOLS[nContador][nPosCFO_C]   := SFG->FG_CFO_C
   oGetDados:aCOLS[nContador][nPosCFO_V]   := SFG->FG_CFO_V
   oGetDados:aCOLS[nContador][nPosConcept] := SFG->FG_CONCEPT
   oGetDados:aCOLS[nContador][Len(oGetdados:aCols[1])] := .F.
   Aadd(aRecnos,Recno())
   dbSkip()
End

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A083Incl³ Autor ³ Fernando Machima      ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A083Inclui()								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A083Inclui(cAlias,nReg,nOpc)

LOCAL oDlg

LOCAL nContador    := 0
Local nOpcao      := 0
Local nMaxArray   := 0
Local nTamaHeader := 0
Local nI, nY

LOCAL cImposto  := CriaVar("SFG","FG_IMPOSTO")
LOCAL cCpoImp   := "01"
//Campos que nao serao visualizados na GetDados
LOCAL aNotUsed := {"FG_ITEM","FG_IMPOSTO"}

PRIVATE oGetDados

dbSelectArea("SFG")
dbSetOrder(1)

DEFINE MSDIALOG oDlg FROM 100,20 TO 362,650 TITLE OemToAnsi(STR0003) PIXEL //"Impostos x Zona Fiscal"

   	@ 09, 010 SAY OemToAnsi(STR0009) SIZE 35, 7 OF oDlg PIXEL  //"Imposto"   
   	@ 09, 052 MSGET cImposto PICTURE "@!" VALID VldImps(cImposto) SIZE 35,7 WHEN .T. OF oDlg PIXEL

    oGetDados := MsGetDados():New(35,5,100,310,"SFG",nOpc,,aNotUsed,,,)
    
    aColsInc()

    @110,220 BUTTON OemToAnsi(STR0012) SIZE 35 ,15   FONT oDlg:oFont ACTION (nOpcao := 1,oDlg:End())  OF oDlg PIXEL    //"Gravar"        
    @110,260 BUTTON OemToAnsi(STR0013) SIZE 35 ,15   FONT oDlg:oFont ACTION (nOpcao := 0,oDlg:End())  OF oDlg PIXEL    //"Cancelar"   
    
ACTIVATE DIALOG oDlg CENTERED

If nOpcao == 1
   DbSelectArea("SFG")
   nMaxArray := Len(oGetDados:aCols)
   nTamaHeader := Len(oGetDados:aHeader)
   SFB->(DbSetOrder(1))
   If SFB->(DbSeek(xFilial("SFB")+cImposto))
      cCpoImp  := StrZero(Val(SFB->FB_CPOIMP),2)
   EndIf
   For nI := 1 to nMaxArray
      If !oGetDados:aCols[nI][Len(oGetDados:aCols[nI])]
		 RecLock("SFG",.T.)
		 Replace FG_IMPOSTO With cImposto
		 Replace FG_ITEM    With cCpoImp
         For nY := 1 To nTamaHeader
		    If (oGetDados:aHeader[nY][10] != "V") 
			   FieldPut(FieldPos(oGetDados:aHeader[nY][2]),oGetDados:aCols[nI][nY])
			EndIf
         Next nY
         SFG->FG_FILIAL   := xFilial("SFG")
		 MsUnLock()
	  EndIf	 
   Next nI
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³aColsInc  ³ Autor ³ Fernando Machima      ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche o aCols na inclusao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ aColsInc()           								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function aColsInc()

LOCAL nPosNum      := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_NUM"})
LOCAL nPosZonFis   := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_ZONFIS"})
LOCAL nPosAliq     := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_ALIQ"})
LOCAL nPosCFO_C    := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_CFO_C"})
LOCAL nPosCFO_V    := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_CFO_V"})
LOCAL nPosConcept  := Ascan(oGetdados:aHeader,{|x|Alltrim(x[2])=="FG_CONCEPT"})

oGetDados:aCols := Array(1,8)

oGetDados:aCols[1][nPosNum]     := CriaVar("SFG","FG_NUM")
oGetDados:aCols[1][nPosZonFis]  := CriaVar("SFG","FG_ZONFIS")
oGetDados:aCols[1][nPosAliq]    := 0.00
oGetDados:aCols[1][nPosCFO_C]   := CriaVar("SFG","FG_CFO_C")
oGetDados:aCols[1][nPosCFO_V]   := CriaVar("SFG","FG_CFO_V")
oGetDados:aCols[1][nPosConcept] := CriaVar("SFG","FG_CONCEPT")
oGetDados:aCols[1][Len(oGetdados:aCols[1])] := .F.

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³VldImps   ³ Autor ³ Fernando Machima      ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se impostos ja existe no arquivo                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ VldImps()           								          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldImps(cImposto)
Local lRet  := .T.

dbSelectArea("SFG")
dbSetOrder(1)
If !Empty(cImposto) .And. DbSeek(xFilial("SFG")+cImposto)
   HELP(2,"JAGRAVADO",STR0015,STR0016) //"Imposto ja cadastrado no arquivo"###"Verifique se o codigo do imposto esta correto"
   lRet  := .F.
EndIf

Return (lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A083Alte³ Autor ³ Fernando Machima      ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alteracao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A083Altera()								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A083Altera(cAlias,nReg,nOpc)

LOCAL oDlg

LOCAL nContador := 0
Local nOpcao    := 0
LOCAL nTamaHeader := 0
LOCAL nMaxArray   := 0
LOCAL nY 		  := 0 
Local nI		  := 0

LOCAL cImposto
LOCAL cCpoImp   := "01"
//Campos que nao serao visualizados na GetDados
LOCAL aNotUsed := {"FG_ITEM","FG_IMPOSTO"}
LOCAL aRecnos  := {}

PRIVATE oGetDados

cImposto  := SFG->FG_IMPOSTO
dbSelectArea("SFG")
dbSetOrder(1)
dbSeek(xFilial("SFG")+cImposto)
While SFG->FG_FILIAL == xFilial("SFG") .And. !EOF() .And. FG_IMPOSTO == cImposto
    nContador := nContador + 1
	dbSkip()
End

DEFINE MSDIALOG oDlg FROM 100,20 TO 362,650 TITLE OemToAnsi(STR0003) PIXEL //"Impostos x Zona Fiscal"

   	@ 09, 010 SAY OemToAnsi(STR0009) SIZE 35, 7 OF oDlg PIXEL  //"Imposto"   
   	@ 09, 052 MSGET cImposto PICTURE "@!" SIZE 35,7 WHEN .F. OF oDlg PIXEL

    oGetDados := MsGetDados():New(35,5,100,310,"SFG",nOpc,,aNotUsed,,,)
    
    PreencheaCols(@nContador, cImposto, @aRecnos)

    @110,220 BUTTON OemToAnsi(STR0012) SIZE 35,15   FONT oDlg:oFont ACTION (nOpcao := 1,oDlg:End())  OF oDlg PIXEL    //"Gravar"        
    @110,260 BUTTON OemToAnsi(STR0013) SIZE 35,15   FONT oDlg:oFont ACTION (nOpcao := 0,oDlg:End())  OF oDlg PIXEL    //"Cancelar"   
    
ACTIVATE DIALOG oDlg CENTERED

If nOpcao == 1
   DbSelectArea("SFG")
   nMaxArray := Len(oGetDados:aCols)
   nTamaHeader := Len(oGetDados:aHeader)
   SFB->(DbSetOrder(1))
   If SFB->(DbSeek(xFilial("SFB")+cImposto))
      cCpoImp  := StrZero(Val(SFB->FB_CPOIMP),2)
   EndIf   
   For nI := 1 to nMaxArray
      If !oGetDados:aCols[nI][Len(oGetDados:aCols[nI])]
         If nI > nContador
		    RecLock("SFG",.T.)
		 Else
		    DbGoTo(aRecnos[nI])
			RecLock("SFG",.F.)
		 Endif
		 Replace FG_IMPOSTO With cImposto
		 Replace FG_ITEM    With cCpoImp
         For nY := 1 To nTamaHeader
		    If (oGetDados:aHeader[nY][10] != "V") 
			   FieldPut(FieldPos(oGetDados:aHeader[nY][2]),oGetDados:aCols[nI][nY])
			EndIf
         Next nY
         SFG->FG_FILIAL   := xFilial("SFG")
		 MsUnLock()
	  Else
         If nI <= nContador
		    DbGoTo(aRecnos[nI])
			RecLock("SFG",.F.)
			DbDelete()
			MsUnLock()
         Endif
      EndIf		 	   
   Next nI   
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A083Excl³ Autor ³ Fernando Machima      ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A083Exclui()								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A083Exclui(cAlias,nReg,nOpc)

LOCAL oDlg

LOCAL nContador := 0
Local nOpcao    := 0

LOCAL cImposto
LOCAL cCpoImp   := "01"
//Campos que nao serao visualizados na GetDados
LOCAL aNotUsed := {"FG_ITEM","FG_IMPOSTO"}
LOCAL aRecnos  := {}

PRIVATE oGetDados

cImposto  := SFG->FG_IMPOSTO
dbSelectArea("SFG")
dbSetOrder(1)
dbSeek(xFilial("SFG")+cImposto)
While SFG->FG_FILIAL == xFilial("SFG") .And. !EOF() .And. FG_IMPOSTO == cImposto
    nContador := nContador + 1
	dbSkip()
End

DEFINE MSDIALOG oDlg FROM 100,20 TO 362,650 TITLE OemToAnsi(STR0003) PIXEL //"Impostos x Zona Fiscal"

   	@ 09, 010 SAY OemToAnsi(STR0009) SIZE 35, 7 OF oDlg PIXEL  //"Imposto"   
   	@ 09, 052 MSGET cImposto PICTURE "@!" SIZE 35,7 WHEN .F. OF oDlg PIXEL

    oGetDados := MsGetDados():New(35,5,100,310,"SFG",nOpc,,aNotUsed,,,)
    
    PreencheaCols(@nContador, cImposto, @aRecnos)

    @110,220 BUTTON OemToAnsi(STR0014) SIZE 35,15   FONT oDlg:oFont ACTION (nOpcao := 1,oDlg:End())  OF oDlg PIXEL    //"Excluir"        
    @110,260 BUTTON OemToAnsi(STR0013) SIZE 35,15   FONT oDlg:oFont ACTION (nOpcao := 0,oDlg:End())  OF oDlg PIXEL    //"Cancelar"   
    
ACTIVATE DIALOG oDlg CENTERED

If nOpcao == 1
	dbSelectArea("SFG")
	dbSetOrder(1)
	dbSeek(xFilial("SFG")+cImposto)
	If Found()
		While SFG->FG_FILIAL == xFilial("SFG") .And. !Eof() .And. FG_IMPOSTO == cImposto
			RecLock("SFG",.F.)
			dbDelete()
			MsUnLock()
			dbSkip()
		End
	EndIf   
EndIf