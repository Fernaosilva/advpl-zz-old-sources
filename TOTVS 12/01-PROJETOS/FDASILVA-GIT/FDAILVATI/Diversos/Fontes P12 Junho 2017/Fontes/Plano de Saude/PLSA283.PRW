
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA283 ³ Autor ³ Paulo Carnelossi     ³ Data ³ 24/03/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para Exclusao de lancamentos na Ficha de Matricula  ³±±
±±³          ³ e Controle  do Capital Social                              ³±±
±±³          ³ Mbrowse BAU com Filtro BAU_COPCRE = "1" Cooperados         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA283
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pedir a tabela que deseja ver...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := "Ficha de Matricula e Controle do Capital Social"
PRIVATE cFiltro
PRIVATE aMemos  := {	{"BZ4_CDMEM1","BZ4_OBSADM"},;
						{"BZ4_CDMEM2","BZ4_OBSDEM"},;
						{"BZ8_CODMEM","BZ8_OBSEXC"}}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao de browse dos dados...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a chamada de acordo com tipo...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BZ4")
DbSelectArea("BZ5")

cFiltro := "@BAU_FILIAL = '"+xFilial("BAU")+"' AND BAU_COPCRE = '1' AND D_E_L_E_T_ = ' '"
BAU->(DbSetOrder(1))
DbSelectArea("BAU")
SET FILTER TO &cFiltro
BAU->(DbSeek(xFilial("BAU")))

BAU->(mBrowse(06,01,22,75,"BAU",nil,nil,nil,nil,2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BAU")
DbSetOrder(1)
SET FILTER TO

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA283Mov³ Autor ³ Paulo Carnelossi    ³ Data ³ 22/03/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Modulo de Manutencao Ficha de Matricula/Contr.Capital Soc. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PLSA283Mov(cAlias,nReg,nOpc)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA283Mov(cAlias,nReg,nOpc)
Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca := 0
Local oDlg, ni

Local oFont
Local oFontAutor
Local lLock := .F.

Local oEncBAU
Local oEncBZ4

Local oFolder

Local nOpcx        := nOpc
Local oDlgFolder
Local aCampos      := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cadastro RDA  (BAU) - FICHA MATRICULA (BZ4)  - DET.LANCAMENTOS (BZ5)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCabBAU := {}
Local aCabBZ4 := {}

Local aCabBZ5 := {}
Local aDadBZ5 := {}
Local aTrbBZ5 := {}

Local aCabBBF := {}
Local aDadBBF := {}
Local aTrbBBF := {}
Local aSaldo, nTotDeb:=0, nTotCred:=0, nX, nZ

PRIVATE aHeader      := {}
PRIVATE aCols        := {}
PRIVATE oBrwBZ5
PRIVATE oBrwBBF
PRIVATE oSayDeb, oSayCre, oSaySal, oLblSal
PRIVATE aDadBZ8 := {}

//arotina se faz necessario para 
PRIVATE aRotina :=      { 	{ "",'AxPesqui' , 0 ,K_Pesquisar },; // Pesquisar
                           	{ "",'AxPesqui' , 0 ,K_Visualizar},;
       			    	   	{ "",'AxInclui' , 0 ,K_Incluir   },;
							{ "",'AxAltera' , 0 ,K_Alterar   },;
                           	{ "",'AxDeleta' , 0 ,K_Excluir   }}


DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-017 BOLD
Inclui := .F.
Altera := .T.

BZ4->(dbSeek(xFilial("BZ4")+BAU->BAU_CODIGO))

If BZ4->(Eof())
   MsgStop("Ficha de Matricula nao Existente! - Utilize a Opcao Editar Ficha de Matricula")
   Return
EndIf   

If nOpcx != K_Visualizar 
	nOpcx := K_Excluir
EndIf	

Store Header "BAU" TO aCabBAU For .T.   
Store Header "BZ4" TO aCabBZ4 For .T.   

Store Header "BZ5" TO aCabBZ5 For .T.   

BZ5->(DbSetOrder(1))
If ! BZ5->(DbSeek(xFilial("BZ5")+BAU->BAU_CODIGO))
   Store COLS Blank "BZ5" TO aDadBZ5 FROM aCabBZ5
Else
   Store COLS "BZ5" TO aDadBZ5 FROM aCabBZ5 VETTRAB aTrbBZ5 ;
   While BZ5->(BZ5_FILIAL+BZ5_CODIGO) == xFilial("BZ5")+BAU->BAU_CODIGO
Endif
If Len(aDadBZ5) == 0
   Store COLS Blank "BZ5" TO aDadBZ5 FROM aCabBZ5
EndIf

ASize(aDadBZ8, Len(aTrbBZ5))

Store Header "BBF" TO aCabBBF For .T.   

BBF->(DbSetOrder(1))
If ! BBF->(DbSeek(xFilial("BBF")+BAU->BAU_CODIGO))
   Store COLS Blank "BBF" TO aDadBBF FROM aCabBBF
Else
   Store COLS "BBF" TO aDadBBF FROM aCabBBF VETTRAB aTrbBBF ;
   While BBF->(BBF_FILIAL+BBF_CODIGO) == xFilial("BBF")+BAU->BAU_CODIGO
Endif
If Len(aDadBBF) == 0
   Store COLS Blank "BBF" TO aDadBBF FROM aCabBBF
EndIf

Copy "BAU" TO Memory 
 
A281CposBAU(aCampos)

Copy "BZ4" TO Memory 
If ! BZ4->(RecLock("BZ4",.F.))
   Return
Else
   lLock := .T.
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFolder TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ENCHOICE (BZ4)                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 015,003 FOLDER oFolder SIZE 350,175 OF oDlgFolder ;
          PIXEL	PROMPTS	"Lancamentos", "Ficha de Matricula","R.D.A.-Cadastro",;
          				"Especialidades","Resumo Lancamentos"

oFolder:bSetOption := { |nFolder| AcertaResumo(nFolder) }

cAlias:="BZ4"
nReg:=BZ4->(RecNo())
oEncBZ4 := MSMGet():New(cAlias,nReg,K_Visualizar,,,,,{005,005,175,345},,,,,,oFolder:aDialogs[2],,,.F.)

cAlias:="BAU"
nReg:=BAU->(RecNo())
oEncBAU := MSMGet():New(cAlias,nReg,K_Visualizar,,,,aCampos,{005,005,175,345},,,,,,oFolder:aDialogs[3],,,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Browse para Itens da Ficha de Matricula e Controle Capital Social   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwBBF := TPLSBrw():New(005,005,345,170,nil,oFolder:aDialogs[4],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabBBF,aDadBBF,.F.,"BBF",K_Visualizar,"Especialidades",nil,nil,nil,aTrbBBF,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Browse para Itens da Ficha de Matricula e Controle Capital Social   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwBZ5 := TPLSBrw():New(005,005,345,170,nil,oFolder:aDialogs[1],nil,{||.T.},nil,nil,nil,.T.,nil,.T.,nil,aCabBZ5,aDadBZ5,.F.,"BZ5",nOpcx,"Lancamentos (Capital Social)",nil,nil,nil,aTrbBZ5,,If(nOpcx==K_Excluir,"A283DEL",NIL),)

aSaldo 		:= A282SaldoBZ5(.F.)
nTotCred 	:= aSaldo[1]
nTotDeb 	:= aSaldo[2]

@ 020,030 SAY oSay PROMPT "Total de Debitos  : " SIZE 220,010 OF oFolder:aDialogs[5] PIXEL COLOR CLR_HRED FONT oFontAutor
@ 020,180 SAY oSayDeb PROMPT Transform(nTotDeb, "@E 999,999,999,999.9999") SIZE 220,010 OF oFolder:aDialogs[5] PIXEL COLOR CLR_HRED FONT oFontAutor
@ 040,030 SAY oSay PROMPT "Total de Creditos : " SIZE 220,010 OF oFolder:aDialogs[5] PIXEL COLOR CLR_HBLUE FONT oFontAutor
@ 040,180 SAY oSayCre PROMPT +Transform(nTotCred, "@E 999,999,999,999.9999") SIZE 220,010 OF oFolder:aDialogs[5] PIXEL COLOR CLR_HBLUE FONT oFontAutor
@ 060,030 SAY oLblSal PROMPT "Saldo : " SIZE 220,010 OF oFolder:aDialogs[5] PIXEL COLOR If(nTotCred-nTotDeb<0, CLR_HRED, CLR_HBLUE)  FONT oFontAutor
@ 060,180 SAY oSaySal PROMPT Transform(nTotCred-nTotDeb, "@E 999,999,999,999.9999") SIZE 220,010 OF oFolder:aDialogs[5] PIXEL COLOR If(nTotCred-nTotDeb<0, CLR_HRED, CLR_HBLUE)  FONT oFontAutor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ACTIVATE MSDIALOG oDlgFolder ON INIT EnchoiceBar(oDlgFolder,{|| If( P283TudoOk(nOpcx) ,(PlsEndBrw(),nOpca := 1,oDlgFolder:End()),.F.)},{|| PlsEndBrw(), nOpca :=2 , oDlgFolder:End() },K_MsgDel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata atualizacao dos dados...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK

   If nOpcx <> K_Visualizar
      	BEGIN TRANSACTION
   		For nX := 1 TO Len(oBrwBZ5:aCols)
   			If oBrwBZ5:IsDeleted(nX)
   				dbSelectArea("BZ8")
   		    	BZ8->(RecLock("BZ8",.T.)) 
				For nZ := 1 TO Len(aDadBZ8[nX])
				    If aDadBZ8[nX][nZ][1] != "BZ8_OBSEXC"
				    	nCampo := FieldPos(aDadBZ8[nX][nZ][1])
				    	If nCampo > 0
							FieldPut(nCampo, aDadBZ8[nX][nZ][2])
						EndIf
					Else
						M->BZ8_OBSEXC := aDadBZ8[nX][nZ][2]
					EndIf	
				Next nx
   		    	MsUnLock()
   		    	MSMM(,TamSx3("BZ8_OBSEXC")[1],,M->BZ8_OBSEXC,1,,,"BZ8","BZ8_CODMEM")	

   		    	dbSelectArea("BZ5")
   		    	BZ5->(dbGoto(oBrwBZ5:aVetTrab[nX]))
   		    	BZ5->(RecLock("BZ5",.F.)) 
   		    	BZ5->(dbDelete()) 
   		    	MsUnLock()
   		    EndIf	
   		Next
   		END TRANSACTION
   		
   		A282SaldoBZ5(.T.)

   EndIf

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ P283TudoOk ³ Autor ³ Marco Paulo         ³ Data ³ 03.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz a checagem dos campos e pastas obrigatorias            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ P283Tudook(nOpc)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc - Opcao do aRotina                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function P283TudoOk(nOpc)
Local lRet := .T.

If ! (oBRWBZ5:TudoOk())
  	lRet    := .F.
EndIf 

Return lRet
   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA283   ºAutor  ³Microsiga           º Data ³  06/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA283Imp(cAlias,nReg,nOpc)
Local cCdOper := PLSINTPAD()
PLSR261(cCdOper, BAU->BAU_CODIGO, BAU->BAU_CODIGO, dDataBase)
Return

Static Function AcertaResumo(nFolder)
Local aSaldo := {0, 0}
Local nX
If nFolder == 5

   	For nX := 1 TO Len(oBrwBZ5:aCols)
   		If ! oBrwBZ5:IsDeleted(nX)
			If oBrwBZ5:FieldGet("BZ5_TIPLCT",nX)=="1"
				aSaldo[1] += oBrwBZ5:FieldGet("BZ5_VLRLCT",nX)
			Else
				aSaldo[2] += oBrwBZ5:FieldGet("BZ5_VLRLCT",nX)
			EndIf
	   	EndIf	
   	Next
   	
   	oSayDeb:cCaption := Transform(aSaldo[2], "@E 999,999,999,999.9999")
	oSayCre:cCaption := Transform(aSaldo[1], "@E 999,999,999,999.9999") 
	oSaySal:cCaption := Transform(aSaldo[1]-aSaldo[2], "@E 999,999,999,999.9999")
	oSaySal:nClrText := If(aSaldo[1]-aSaldo[2]<0, CLR_HRED, CLR_HBLUE)
	oLblSal:nClrText  := If(aSaldo[1]-aSaldo[2]<0, CLR_HRED, CLR_HBLUE)
	oSayDeb:Refresh()
	oSayCre:Refresh()
	oSaySal:Refresh()
	oLblSal:Refresh()

EndIf

Return
//--------------------------------------------//
Static nCount := 1
Function A283DEL()
Local I__f := 0
Local lDeleta
Local nOpca:=0, oDlg, oEnchoice, nX
Local bCampo 	:= {|n| FieldName(n) }
Local aCpoMemo

//Controles para passar apenas uma vez pela funcao
nCount++
lDeleta := (nCount%2 == 0)

If lDeleta 
	If !oBrwBZ5:IsDeleted(oBrwBZ5:Linha())
		//Alert(If(oBrwBZ5:IsDeleted(oBrwBZ5:Linha()),".t.",".f.")+"-"+StrZero(nCount,3))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega as variaveis de memoria BZ5                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("BZ5")
		dbGoto(oBrwBZ5:aVetTrab[oBrwBZ5:Linha()])
		dbSelectArea("BZ8")
  		Inclui := .T.
  		Copy "BZ8" TO Memory Blank
		
		DEFINE MSDIALOG oDlg TITLE "Exclusao de Lancamentos - Controle Capital Social" FROM 8,0 TO 30,78 OF oMainWnd 
			oEnchoice := MsMGet():New("BZ8", 0, K_Incluir,,,,,{16,1,150,307},,,,,,oDlg,,,)
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||If(Empty(M->BZ8_OBSEXC),.F.,(nOpca:=1,oDlg:End()))},{|| nOpca:=0,oDlg:End()}) CENTERED
		
		If nOpca == K_OK
		   	// colocar memo no array
		   	aCpoMemo := {}
			For nx := 1 TO FCount()
			    cCampo := EVAL(bCampo,nx)
				aAdd(aCpoMemo, { cCampo, M->&(cCampo)})
			Next nx
			aAdd(aCpoMemo, { "BZ8_OBSEXC", M->BZ8_OBSEXCL})
			aDadBZ8[oBrwBZ5:Linha()] := aClone(aCpoMemo)
		Else
			nOpca := 0
		EndIf
    Else 
    	//tirar elemento do array que armazena campo memo
    	aDadBZ8[oBrwBZ5:Linha()] := NIL
    	nOpca:=1
    Endif
Else
	nOpca := 1
EndIf

dbSelectArea("BZ5")
dbGoto(oBrwBZ5:aVetTrab[oBrwBZ5:Linha()])
Inclui := .F.

Return If(nOpca==1, .T., .F.)

//-------------------------------------------------//

Function PLSA283Exc(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca := 0
Local oDlg

Local oFont
Local oEncBZ8
Local nOpcx        := nOpc

PRIVATE aRotina :=      { 	{ STRPL01,'AxPesqui' , 0 ,K_Pesquisar },; 
                           	{ STRPL02,'AxVisual' , 0 ,K_Visualizar}}

cFiltro := "@BZ8_FILIAL = '"+xFilial("BZ8")+"' AND BZ8_CODIGO = '"+BAU->BAU_CODIGO+"' AND D_E_L_E_T_ = ' '"
BZ8->(DbSetOrder(1))
DbSelectArea("BZ8")
SET FILTER TO &cFiltro
BZ8->(DbSeek(xFilial("BZ8")))

BZ8->(mBrowse(06,01,22,75,"BZ8",nil,nil,nil,nil,2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BZ8")
DbSetOrder(1)
SET FILTER TO

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³04/01/2007³±±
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
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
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
Private aRotina := {	{ STRPL01			,	'AxPesqui'	, 0, K_Pesquisar	, 0, .F.},; //'Pesquisar'
						{ STRPL02			,	'PLSA283Mov', 0, K_Visualizar	, 0, Nil},;
						{ "Excluir Lanctos" 	,	'PLSA283Mov', 0, K_Alterar		, 0, Nil},;
						{ "Cons.Lcto.Excluidos"	,	'PLSA283Exc', 0, K_Alterar		, 0, Nil},;
						{ "Imprimir"			,	'PLSA283Imp', 0, K_Visualizar	, 0, Nil} }
Return(aRotina)