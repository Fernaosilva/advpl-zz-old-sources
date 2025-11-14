#INCLUDE "plsa496.ch"

#include "PLSMGER.CH"
#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA496 ³ Autor ³ Tulio Cesar          ³ Data ³ 05.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tipos de Guias                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA496
PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := STR0006 //"Tipos de Guias"
PRIVATE cAlias    := "BCL"
PRIVATE cFiltro
PRIVATE aCdCores  := {}
PRIVATE aCores    := {}
Private cCHV446 := ""
Private cCHV444 := ""
Private cCHV446a := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do aCores...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSMCorCM(aCores,aCdCores,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta filtro padrao...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "@BCL_FILIAL = '"+xFilial("BCL")+"' AND D_E_L_E_T_ = ' '"
BCL->(DbSetOrder(1))
DbSelectArea("BCL")
SET FILTER TO &cFiltro
BCL->(DbSeek(xFilial("BCL")))

BCL->(mBrowse(006,001,022,075,cAlias, , , , , nil, aCores))
BCL->(DbClearFilter())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA496MOV ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentacao                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA496()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA496MOV(cAlias,nReg,nOpc)
Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpcA      := 0
LOCAL nFor
LOCAL nTrb
LOCAL lAux
LOCAL oDlg
LOCAL oEnchoice
LOCAL bOK      	:= {|| nOpca := 1,If(Obrigatorio(oEnchoice:aGets,oEnchoice:aTela) .and. PLSA496Valid() ,oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
LOCAL bCancel  	:= {||oDlg:End()}
LOCAL oFolder		:= Nil
LOCAL aTitles  	:= {}
LOCAL aPages   	:= {}    
LOCAL nControl 	:= 0
LOCAL cAliasTrb	:=	""
LOCAL aCbos			:= { "1-GetDados","2-Enchoice" }
LOCAL bWhen    	:= { || &("lChk"+aFolders[oFolder:nOption,2]) }
Local aPosObj   	:= {}
Local aObjects  	:= {}
Local aSize     	:= {}
Local aInfo     	:= {}
Local cNameChk		:=	""
Local xSelChk		:=	""
Local xReadChk		:=	""
Local xGrvChk		:=	""
Local xObrChk		:=	""

PRIVATE aFolders := {} 
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa exclusao...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Excluir
   BCI->(DbSetOrder(3))
   If BCI->(DbSeek(xFilial("BCI")+BCL->(BCL_CODOPE+BCL_TIPGUI)))
      Help("",1,"PLSA496DEL")
      Return
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados para exibicao...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
   Copy "BCL" TO Memory Blank
Else
   Copy "BCL" TO Memory  
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a construcao do Dialogo com usuario...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize()
aObjects := {}       
AAdd( aObjects, { 1, aSize[4] * 0.33, .T., .F., .F. } )
AAdd( aObjects, { 1, 1, .T., .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEnchoice := MSMGET():New(cAlias,nReg,nOpc,,,,,aPosObj[1],,,,,,oDlg,,,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define folder...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BCQ->(DbSetOrder(1))
If BCQ->(DbSeek(xFilial("BCQ")+PLSINTPAD()))
   nFor := 1
   While ! BCQ->(Eof()) .And. BCQ->(BCQ_FILIAL+BCQ_CODOPE) == xFilial("BCQ")+PLSINTPAD()

         cX2Nome := PLSRetTit(BCQ->BCQ_ALIAS)
         aadd(aFolders,{AllTrim(OemtoAnsi(cX2Nome)),BCQ->BCQ_ALIAS})
         Aadd(aTitles,AllTrim(OemtoAnsi(cX2Nome)))                
         Aadd(aPages,"HEADER "+Trim(Str(nFor,2)))
         nControl++                         
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Dados do folder cabecalho da guia...                                     ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         &("oBrw"+BCQ->BCQ_ALIAS)    := ""
         &("aDad"+BCQ->BCQ_ALIAS)    := {}
         &("oChk"+BCQ->BCQ_ALIAS)    := ""
         &("lChk"+BCQ->BCQ_ALIAS)    := .F.
         &("lGrvAut"+BCQ->BCQ_ALIAS) := .T.
         &("lFldObr"+BCQ->BCQ_ALIAS) := .T.
         &("lRead"+BCQ->BCQ_ALIAS)   := .F.
         &("cOrdem"+BCQ->BCQ_ALIAS)  := StrZero(nFor,2)
         &("nFolder"+BCQ->BCQ_ALIAS) := StrZero(nFor,2)
         &("nLI"+BCQ->BCQ_ALIAS)     := 0
         &("nLF"+BCQ->BCQ_ALIAS)     := 0
         &("nCI"+BCQ->BCQ_ALIAS)     := 0
         &("nCF"+BCQ->BCQ_ALIAS)     := 0
         &("cOrdGrv"+BCQ->BCQ_ALIAS) := StrZero(nFor,2)
         &("bAjuBrw"+BCQ->BCQ_ALIAS) := Space(240)
         &("oOrd"+BCQ->BCQ_ALIAS)    := "" 
         &("cOrd"+BCQ->BCQ_ALIAS)    := Space(02)
         &("oUsu"+BCQ->BCQ_ALIAS)    := ""
         &("oChkIte"+BCQ->BCQ_ALIAS) := ""
         &("lAll"+BCQ->BCQ_ALIAS)    := .F.
         &("oCbx"+BCQ->BCQ_ALIAS)    := ""       
         &("cCbx"+BCQ->BCQ_ALIAS)    := ""
         &("oKey"+BCQ->BCQ_ALIAS)    := ""
         &("cKey"+BCQ->BCQ_ALIAS)    := ""
         &("aKey"+BCQ->BCQ_ALIAS)    := {"F8","F9","F10","F11"}

         &("aCbx"+BCQ->BCQ_ALIAS)    := aClone(aCbos)
         
         MontaDados(BCQ->BCQ_ALIAS,&("aDad"+BCQ->BCQ_ALIAS),nOpc)
         
         nFor ++
   BCQ->(DbSkip())
   Enddo      
Else
   Help("",1,"PLSA496BCQ")
   Return
Endif

oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlg,,,,.T.,.F.,aPosObj[2,3],aPosObj[2,4],)
oFolder:bChange := { || cAliasTrb := aFolders[oFolder:nOption,2], &("oBrw"+cAliasTrb):Refresh(),  &("oBrw"+cAliasTrb):SetFocus() }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados do cabecalho...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 TO Len(aFolders)               
	cAliasTrb 	:= aFolders[nFor,2]
	xSelChk		:=	"lChk"+cAliasTrb
	xReadChk		:=	"lRead"+cAliasTrb
	xGrvChk		:=	"lGrvAut"+cAliasTrb
	xObrChk		:=	"lFldObr"+cAliasTrb
    
	BCS->(DbSetOrder(1))
	&xSelChk := BCS->(DbSeek(xFilial("BCS")+M->BCL_CODOPE+M->BCL_TIPGUI+cAliasTRB))

	If BCS->(Found())                                                                          
		&xGrvChk	  					:=	If(BCS->BCS_GRVAUT=="1",.T.,.F.)
		&xObrChk						:=	If(BCS->BCS_OBRIG=="1",.T.,.F.)
		&xReadChk					:=	If(BCS->BCS_SOMLEI=="1",.T.,.F.)
      &("cOrdem"+cAliasTrb)  	:= BCS->BCS_ORDMON                         
      &("nFolder"+cAliasTrb) 	:= BCS->BCS_ORDFOL
      &("nLI"+cAliasTrb)     	:= BCS->BCS_LININI
      &("nLF"+cAliasTrb)     	:= BCS->BCS_LINFIN
      &("nCI"+cAliasTrb)     	:= BCS->BCS_COLINI
      &("nCF"+cAliasTrb)     	:= BCS->BCS_COLFIN
      &("cOrdGRV"+cAliasTrb) 	:= BCS->BCS_ORDGRV  
      &("bAjuBrw"+cAliasTrb) 	:= BCS->BCS_EXPF
      nTrb := Ascan(aCbos,{|x| Subs(x,1,1) == BCS->BCS_TIPO})
      &("cCbx"+cAliasTrb)   := aCbos[nTrb]                      
   Else
		&xGrvChk						:=	.T.
		&xObrChk						:=	.T.
		&xReadChk					:=	.F.
      &("cOrdem"+cAliasTrb)  	:= StrZero(nFor,2)
      &("nFolder"+cAliasTrb) 	:= StrZero(nFor,2)
      &("cOrdGrv"+cAliasTrb) 	:= StrZero(nFor,2)
      &("bAjuBrw"+cAliasTrb) 	:= Space(240)
      &("cCbx"+cAliasTrb)    	:= ""                              
      &("nLI"+cAliasTrb)     	:= 0
      &("nLF"+cAliasTrb)     	:= 0
      &("nCI"+cAliasTrb)     	:= 0
      &("nCF"+cAliasTrb)     	:= 0
   Endif   

	cNameChk 				:=	"oSel"+cAliasTrb
	&cNameChk				:= TCheckBox():Create(oFolder:aDialogs[nFor])
	&cNameChk:cCaption	:= STR0007//Em Uso
	&cNameChk:nLeft 		:= 005
	&cNameChk:nTop 		:= 005
	&cNameChk:nWidth 		:= 080
	&cNameChk:nHeight 	:= 009
	&cNameChk:bSetGet 	:= &("{|u| If(pCount() == 0, "+xSelChk+","+xSelChk+" :=u)}")    
	&cNameChk:bLClicked 	:= &("{|| oDlg:Refresh(), oFolder:Refresh()}")
	//
	cNameChk 				:=	"oRea"+cAliasTrb
	&cNameChk				:= TCheckBox():Create(oFolder:aDialogs[nFor])
	&cNameChk:cCaption	:= STR0010//"Somente Leitura"
	&cNameChk:nTop 		:= 005
	&cNameChk:nLeft 		:= 085
	&cNameChk:nWidth 		:= 120
	&cNameChk:nHeight 	:= 009
	&cNameChk:bSetGet 	:= &("{|u| If(pCount() == 0, "+xReadChk+","+xReadChk+" :=u)}")    
	&cNameChk:bWhen		:=	bWhen
	//
	cNameChk 				:=	"oGrv"+cAliasTrb
	&cNameChk				:= TCheckBox():Create(oFolder:aDialogs[nFor])
	&cNameChk:cCaption	:= STR0011//"Inclusao Automatica"
	&cNameChk:nTop 		:= 005
	&cNameChk:nLeft 		:= 205
	&cNameChk:nWidth 		:= 120
	&cNameChk:nHeight 	:= 009
	&cNameChk:bSetGet 	:= &("{|u| If(pCount() == 0, "+xGrvChk+","+xGrvChk+" :=u)}")    
	&cNameChk:bWhen		:=	bWhen
	//
	cNameChk 				:=	"oObr"+cAliasTrb
	&cNameChk				:= TCheckBox():Create(oFolder:aDialogs[nFor])
	&cNameChk:cCaption	:= STR0012//"Obrigatorio"
	&cNameChk:nTop 		:= 005
	&cNameChk:nLeft 		:= 345
	&cNameChk:nWidth 		:= 120
	&cNameChk:nHeight 	:= 009
	&cNameChk:bSetGet 	:= &("{|u| If(pCount() == 0, "+xObrChk+","+xObrChk+" :=u)}")    
	&cNameChk:bWhen		:=	bWhen	

   &("oBrw"+cAliasTrb) := TcBrowse():New( 018, 005, aPosObj[2,3] - 170, aPosObj[2,4] - 45,,,, oFolder:aDialogs[nFor],,,,,,,,,,,, .F.,, .T.,, .F., )
   &("oBrw"+cAliasTrb):bWhen := bWhen
    
   &("oBrw"+cAliasTrb):AddColumn(TcColumn():New("",{ || &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,7] },nil,nil,nil,nil,015,.T.,.F.,nil,nil,nil,.T.,nil))
   &("oBrw"+cAliasTrb):AddColumn(TcColumn():New("",{ || &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,1] },nil,nil,nil,nil,015,.T.,.F.,nil,nil,nil,.T.,nil))
   &("oBrw"+cAliasTrb):AddColumn(TcColumn():New("Ordem",{ || &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,3] },nil,nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))
   &("oBrw"+cAliasTrb):AddColumn(TcColumn():New("Campo",{ || &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,8] },nil,nil,nil,nil,045,.F.,.F.,nil,nil,nil,.F.,nil))
   &("oBrw"+cAliasTrb):AddColumn(TcColumn():New(STR0017,{ || &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,4] },nil,nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil)) //"Titulo"
   &("oBrw"+cAliasTrb):AddColumn(TcColumn():New(STR0018,{ || &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,9] },nil,nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil)) //"Descricao"
   &("oBrw"+cAliasTrb):SetArray(&("aDad"+cAliasTrb))

   &("oBrw"+cAliasTrb):bChange     := { || &("cOrd"+cAliasTrb) := &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,3], &("oOrd"+cAliasTrb):SetText(&("cOrd"+cAliasTrb)), &("oOrd"+cAliasTrb):Refresh() }
	&("oBrw"+cAliasTrb):bLDblClick  := { || IF( &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,6] , &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,1] := IF(&("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,1]=="LBOK","LBNO","LBOK"),MsgInfo(STR0019)) } //"Nao e permitido retirar este campo pois e obrigatorio no sistema"
   &("oBrw"+cAliasTrb):bGotFocus   := &("oBrw"+cAliasTrb):bChange
   &("oBrw"+cAliasTrb):bLostFocus  := &("oBrw"+cAliasTrb):bChange

   &("cKey"+cAliasTrb) := BCS->BCS_CKEY

   &("oBrw"+cAliasTrb):bChange := { || oUso:Refresh() }

   @ 005,aPosObj[2,3] -150 SAY STR0013 SIZE 50, 7  OF oFolder:aDialogs[nFor] PIXEL //"Ordem Visualizacao"
   @ 005,aPosObj[2,3] - 97 MSGET &("oOrdem"+cAliasTrb) VAR &("cOrdem"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen)

   @ 005,aPosObj[2,3] - 76 SAY STR0015 SIZE 50, 7  OF oFolder:aDialogs[nFor] PIXEL //"Ordem Gravacao"
   @ 004,aPosObj[2,3] - 23 MSGET &("oOrdGrv"+cAliasTrb) VAR &("cOrdGrv"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen)

   @ 016,aPosObj[2,3] -150 SAY STR0008  SIZE 60, 7  OF oFolder:aDialogs[nFor] PIXEL  //"Ordem do Campo"
   @ 016,aPosObj[2,3] - 97 MSGET &("oOrd"+cAliasTrb) VAR &("cOrd"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 15, 06 VALID PLSA496Ord(&("cOrd"+cAliasTrb),&("aDad"+cAliasTrb),&("oBrw"+cAliasTrb)) PIXEL WHEN Eval(bWhen)

   @ 016,aPosObj[2,3] - 76 SAY STR0014  SIZE 60, 7  OF oFolder:aDialogs[nFor] PIXEL  //"Numero Folder"
   @ 016,aPosObj[2,3] - 23 MSGET &("oFolder"+cAliasTrb) VAR &("nFolder"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen)

   @ 027,aPosObj[2,3] -150 SAY "Linha Inicial"  SIZE 45, 7  OF oFolder:aDialogs[nFor] PIXEL 
   @ 027,aPosObj[2,3] - 76 SAY "Coluna Inicial" SIZE 45, 7  OF oFolder:aDialogs[nFor] PIXEL 
   @ 038,aPosObj[2,3] -150 SAY "Linha Final"    SIZE 45, 7  OF oFolder:aDialogs[nFor] PIXEL 
   @ 038,aPosObj[2,3] - 76 SAY "Coluna Final"   SIZE 45, 7  OF oFolder:aDialogs[nFor] PIXEL 

   @ 027,aPosObj[2,3] -115.5 MSGET &("oLI"+cAliasTrb) VAR &("nLI"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen) PICTURE "@E 999.99"
   @ 027,aPosObj[2,3] - 41.5 MSGET &("oCI"+cAliasTrb) VAR &("nCI"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen) PICTURE "@E 999.99"
   @ 038,aPosObj[2,3] -115.5 MSGET &("oLF"+cAliasTrb) VAR &("nLF"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen) PICTURE "@E 999.99"
   @ 038,aPosObj[2,3] - 41.5 MSGET &("oCF"+cAliasTrb) VAR &("nCF"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 06, 06 PIXEL WHEN Eval(bWhen) PICTURE "@E 999.99"

   @ 049,aPosObj[2,3] -150 CHECKBOX oUso VAR &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,10] PROMPT STR0010 SIZE 66, 10 OF oFolder:aDialogs[nFor] PIXEL ON CLICK &("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,6] := IF(&("aDad"+cAliasTrb)[&("oBrw"+cAliasTrb):nAt,6],.T.,.F.) WHEN Eval(bWhen) //"Somente Leitura"

   @ 049,aPosObj[2,3] - 76 CHECKBOX &("oChkIte"+cAliasTrb) VAR &("lAll"+cAliasTrb) PROMPT STR0009 SIZE 76, 10 OF oFolder:aDialogs[nFor] PIXEL ON CLICK (AEval(&("aDad"+cAliasTrb),{|x| x[1] :=    IF(!&("lAll"+cAliasTrb) .And. x[6],"LBNO","LBOK") })    , &("oBrw"+cAliasTrb):Refresh())  WHEN Eval(bWhen) //"Marca/Desmarca Todos"

   @ 061,aPosObj[2,3] -150 SAY STR0020 SIZE 040, 7  OF oFolder:aDialogs[nFor] PIXEL     //"Tipo Edicao "
   @ 060,aPosObj[2,3] -100 COMBOBOX &("oCbx"+cAliasTrb) Var &("cCbx"+cAliasTrb) ITEMS &("aCbx"+cAliasTrb) SIZE 050,006 OF oFolder:aDialogs[nFor] PIXEL WHEN Eval(bWhen)
    
   @ 072,aPosObj[2,3] -150 SAY STR0021 SIZE 040, 7  OF oFolder:aDialogs[nFor] PIXEL     //"Tecla de Atalho "
   @ 071,aPosObj[2,3] -100 COMBOBOX &("oKey"+cAliasTrb) Var &("cKey"+cAliasTrb) ITEMS &("aKey"+cAliasTrb) SIZE 023,006 OF oFolder:aDialogs[nFor] PIXEL WHEN Eval(bWhen)

   @ aPosObj[2,4] - 24,005 SAY STR0016 SIZE 50, 7  OF oFolder:aDialogs[nFor] PIXEL //"Ajuste Browse"
   @ aPosObj[2,4] - 25,045 MSGET &("oFilter"+cAliasTrb) VAR &("bAjuBrw"+cAliasTrb) OF oFolder:aDialogs[nFor] SIZE 150, 06 PIXEL WHEN Eval(bWhen)
    
Next	             

cAliasTrb := aFolders[1,2]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para atualizacoes...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Trata a exclusao nao podendo haver modificacoes...                       ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .Or. ;
      ( nOpc == K_Excluir .And. .T. )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Inicia a transacao...                                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Begin Transaction
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Atualiza Enchoice...                                                     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      PLUPTENC("BCL",nOpc)   	
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Agora atualiza os dados do Cabecalho se existir...                       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BCS->(DbSetOrder(1))
      
      For nFor := 1 TO Len(aFolders)               
          cAliasTrb := aFolders[nFor,2]
          lAux      := &("lChk"+cAliasTrb)
          lRead     := &("lRead"+cAliasTrb)
          cOrdem    := &("cOrdem"+cAliasTrb)
          nFolder   := &("nFolder"+cAliasTrb)
          cOrdGrv   := &("cOrdGrv"+cAliasTrb)
          bAjuBrw   := &("bAjuBrw"+cAliasTrb)
          lGrvAut   := &("lGrvAut"+cAliasTrb)
          lFldObr   := &("lFldObr"+cAliasTrb)
          nLI       := &("nLI"+cAliasTrb)
          nLF       := &("nLF"+cAliasTrb)
          nCI       := &("nCI"+cAliasTrb)
          nCF       := &("nCF"+cAliasTrb)
          

          GravaDados(cAliasTrb,&("aDad"+cAliasTrb),nOpc)
          
          BCS->(DbSetOrder(1))
          lExist := BCS->(DbSeek(xFilial("BCS")+M->BCL_CODOPE+M->BCL_TIPGUI+cAliasTRB))

          If nOpc <> K_Excluir
             If lAux 
                BCS->(RecLock("BCS",!lExist))
                BCS->BCS_FILIAL := xFilial("BCS")      
                BCS->BCS_CODOPE := M->BCL_CODOPE
                BCS->BCS_TIPGUI := M->BCL_TIPGUI
                BCS->BCS_ALIAS  := cAliasTrb
                BCS->BCS_TIPO   := &("cCbx"+cAliasTrb)
                BCS->BCS_CKEY   := &("cKey"+cAliasTrb)
                BCS->BCS_SOMLEI := IF(lRead,"1","0")
                BCS->BCS_ORDMON := cOrdem
                BCS->BCS_ORDFOL := nFolder
                BCS->BCS_ORDGRV := cOrdGRV
                BCS->BCS_EXPF   := bAjuBrw
                BCS->BCS_GRVAUT := IF(lGrvAut,"1","0")
                BCS->BCS_OBRIG  := IF(lFldObr,"1","0")
                BCS->BCS_LININI := nLI
                BCS->BCS_LINFIN := nLF
                BCS->BCS_COLINI := nCI
                BCS->BCS_COLFIN := nCF
                BCS->(MsUnLock())
            Endif
         
            If ! lAux .And. lExist
                BCS->(RecLock("BCS",.F.))
                BCS->(DbDelete())
                BCS->(MsUnLock())
            Endif    
         Else
            If lExist
                BCS->(RecLock("BCS",.F.))
                BCS->(DbDelete())
                BCS->(MsUnLock())
            Endif    
         Endif   
      Next
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Fianliza a transacao...                                                  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      End Transaction
   Endif  
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA496PRO ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o proximo codigo disponivel                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA496()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA496PRO(cCodOpe)
LOCAL nRet    := 0
LOCAL nOrdBCL := BCL->(IndexOrd())
LOCAL nTam    := Len(BCL->BCL_TIPGUI)
LOCAL nReg    := BCL->(Recno())

BCL->(DbSetOrder(1))
BCL->(DbSeek(xFilial("BCL")+cCodOpe+Replicate("9",nTam),.T.))
BCL->(DbSkip(-1))
                                                           
If BCL->(BCL_FILIAL+BCL_CODOPE) <> xFilial("BCL")+cCodOpe
   nRet := StrZero(1,nTam)
Else
   nRet := StrZero(Val(BCL->BCL_TIPGUI)+1,nTam)
Endif

BCL->(DbSetOrder(nOrdBCL))
BCL	->(DbGoTo(nReg))

Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA496ORD ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera a ordem                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLSA496ORD()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA496Ord(cOrdem,aDados,oBrowse)
LOCAL nFor
LOCAL lRet  := .T.      
LOCAL aAux

If cOrdem == aDados[oBrowse:nAt,3]
   Return(lRet)
Endif   

lRet := ( Val(RetAsc(cOrdem,2,.F.)) > 0 .and. Val(RetAsc(cOrdem,2,.F.)) <= Len(aDados) )

If ! lRet
   Return(lRet)
Endif

aDados[oBrowse:nAt,3] := cOrdem

aAux := aSort(aDados,,, { |x, y| x[3] < y[3] })    

For nFor := 1 To Len(aDados)
    aAux[nFor,3] := StrZero(nFor,2)
Next

aDados := aClone(aAux)

oBrowse:SetArray(aDados)
oBrowse:Refresh()

Return(lRet)



Static Function GravaDados(cAlias,aDados,nOpc)
LOCAL nFor 

If     nOpc == K_Incluir
       For nFor := 1 To Len(aDados)
           If aDados[nFor,1] == "LBOK" .And. aDados[nFor,6]
              BCM->(RecLock("BCM",.T.))
              BCM->BCM_FILIAL := xFilial("BCM")
              BCM->BCM_CODOPE := M->BCL_CODOPE
              BCM->BCM_TIPGUI := M->BCL_TIPGUI
              BCM->BCM_ALIAS  := cAlias
              BCM->BCM_ORDEM  := aDados[nFor,3]
              BCM->BCM_CAMPO  := aDados[nFor,2]
              BCM->BCM_SOMLEI := If(aDados[nFor,10],"1","0")
              BCM->(MsUnLock())
           Endif   
       Next
ElseIf nOpc == K_Alterar
       For nFor := 1 To Len(aDados)
           If aDados[nFor,5] > 0 .And. aDados[nFor,6]
              BCM->(DbGoTo(aDados[nFor,5]))
              BCM->(RecLock("BCM",.F.))
              If aDados[nFor,1] == "LBNO"
                 BCM->(DbDelete())
              Else
                 BCM->BCM_FILIAL := xFilial("BCM")
                 BCM->BCM_CODOPE := M->BCL_CODOPE
                 BCM->BCM_TIPGUI := M->BCL_TIPGUI
                 BCM->BCM_ALIAS  := cAlias
                 BCM->BCM_ORDEM  := aDados[nFor,3]
                 BCM->BCM_CAMPO  := aDados[nFor,2]
                 BCM->BCM_SOMLEI := If(aDados[nFor,10],"1","0")
              Endif   
              BCM->(MsUnLock())
           ElseIf aDados[nFor,1] == "LBOK" .And. aDados[nFor,6]
                  BCM->(RecLock("BCM",.T.))
                  BCM->BCM_FILIAL := xFilial("BCM")
                  BCM->BCM_CODOPE := M->BCL_CODOPE
                  BCM->BCM_TIPGUI := M->BCL_TIPGUI
                  BCM->BCM_ALIAS  := cAlias
                  BCM->BCM_ORDEM  := aDados[nFor,3]
                  BCM->BCM_CAMPO  := aDados[nFor,2]
                  BCM->BCM_SOMLEI := If(aDados[nFor,10],"1","0")
                  BCM->(MsUnLock())
           Endif   
       Next
ElseIf nOpc == K_Excluir
       For nFor := 1 To Len(aDados)
           If aDados[nFor,5] > 0 .And. aDados[nFor,6]
              BCM->(DbGoTo(aDados[nFor,5]))
              BCM->(RecLock("BCM",.F.))
              BCM->(DbDelete())       
              BCM->(MsUnLock())
           Endif      
       Next
Endif

Return


Function MontaDados(cAlias,aDados,nOpc)
LOCAL nFor
LOCAL lAux
LOCAL lUso

SX3->(DbSetOrder(1))
If SX3->(DbSeek(cAlias))
   While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == cAlias
         lUso := X3Uso(SX3->X3_USADO)
         aadd(aDados,{If(lUso,"LBNO","LBOK"),SX3->X3_CAMPO,SX3->X3_ORDEM,SX3->X3_TITULO,0,lUso,IF(lUso,"ENABLE","DISABLE"),SX3->X3_CAMPO,SX3->X3_DESCRIC,.T.})
   SX3->(DbSkip())
   Enddo
Endif

If nOpc <> K_Incluir
   For nFor := 1 To Len(aDados)
       If aDados[nFor,6]
          BCM->(DbSetOrder(2))
          lAux := BCM->(DbSeek(xFilial("BCM")+M->BCL_CODOPE+M->BCL_TIPGUI+cAlias+aDados[nFor,2]))
       
          aDados[nFor,1]  := IF(lAux,"LBOK","LBNO")            
          aDados[nFor,3]  := IF(lAux,BCM->BCM_ORDEM,aDados[nFor,3])
          aDados[nFor,5]  := If(lAux,BCM->(Recno()),0)
          aDados[nFor,5]  := If(lAux,BCM->(Recno()),0)
          aDados[nFor,10] := If(!lAux,.F.,IF(BCM->BCM_SOMLEI=="1",.T.,.F.))
       Endif   
   Next    
   aSort(aDados,,, { |x, y| x[3] < y[3] })    
Endif


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³05/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ STR0001	,'AxPesqui'    , 0 , K_Pesquisar  , 0, .F.},; //'Pesquisar' //"Pesquisar"
						{ STR0002	,'PLSA496MOV'  , 0 , K_Visualizar , 0, Nil},; //'Visualizar' //"Visualizar"
						{ STR0003	,'PLSA496MOV'  , 0 , K_Incluir    , 0, Nil},; //'Incluir' //"Incluir"
						{ STR0004	,'PLSA496MOV'  , 0 , K_Alterar    , 0, Nil},; //'Alterar' //"Alterar"
						{ "Cfg. Imp. TISS"	,'VIEWDEF.PLSA446'  , 0 , K_Alterar    , 0, Nil},; //'Alterar' //"Alterar"
						{ STR0005	,'PLSA496MOV'  , 0 , K_Excluir    , 0, Nil} } //"Excluir"
Return(aRotina)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³PLSA496   ºAuthor ³Alexandre Silva     º Date ³  06/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao dos dados antes do cadastro                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PLSA496Valid()
	Local nFor 		:=	0
	Local nFolPos	:=	0
	Local lInUse	:=	.F.
	Local lRet		:=	.T.
	
	For nFor := 1 To Len(aFolders)               
		cAliasTrb	:= aFolders[nFor,2]
		lInUse      := &("lChk"+cAliasTrb)
		If lInUse 
			nFolPos	:= Val(&("nFolder"+cAliasTrb))
			If nFolPos > M->BCL_QTDFOL
				MsgInfo(STR0022 + aFolders[nFor][1] + STR0023,STR0024)//"O Valor do campo Numero Folder na pasta [" + aFolders[nFor][1] + "], não pode ser maior do que o campo BCL_QTDFOL na pasta [Parametrização].","Validação"
			 	lRet := .F. 		
				Exit
			EndIf
		EndIf
 	Next nFor
 	
Return lRet