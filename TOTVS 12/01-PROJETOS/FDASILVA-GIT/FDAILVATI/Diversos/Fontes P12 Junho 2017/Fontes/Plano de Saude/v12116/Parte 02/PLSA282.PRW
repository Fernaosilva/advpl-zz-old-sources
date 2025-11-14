
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA282 ³ Autor ³ Paulo Carnelossi     ³ Data ³ 24/03/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para lancamentos de movimentos na ficha de Matricula³±±
±±³          ³  e Controle do Capital Social                              ³±±
±±³          ³ Mbrowse BAU com Filtro BAU_COPCRE = "1" Cooperados         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA282
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pedir a tabela que deseja ver...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := "Lancamentos na Ficha de Matricula e Controle do Capital Social"
PRIVATE cFiltro
PRIVATE aMemos  := {	{"BZ4_CDMEM1","BZ4_OBSADM"},;
						{"BZ4_CDMEM2","BZ4_OBSDEM"}}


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
±±³Funcao    ³PLSA282Mov³ Autor ³ Paulo Carnelossi    ³ Data ³ 22/03/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Modulo de Manutencao Ficha de Matricula/Contr.Capital Soc. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PLSA282Mov(cAlias,nReg,nOpc)                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA282Mov(cAlias,nReg,nOpc)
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
Local nIncrDlg     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cadastro RDA  (BAU) - FICHA MATRICULA (BZ4)  - DET.LANCAMENTOS (BZ5)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCabBAU := {}
Local aCabBZ4 := {}

Local aCabBZ5 := {}
Local aDadBZ5 := {}
Local aTrbBZ5 := {}

Local aCabTrbBZ5 := {}
Local aDadTrbBZ5 := {}
Local aTrbTrbBZ5 := {}

Local aCabBBF := {}
Local aDadBBF := {}
Local aTrbBBF := {}
Local aSaldo,nTotDeb:=0, nTotCred:=0, nX

PRIVATE aHeader      := {}
PRIVATE aCols        := {}
PRIVATE oBrwBZ5
PRIVATE oBrwTrbBZ5
PRIVATE oBrwBBF
//arotina se faz necessario para 
PRIVATE aRotina :=      { 	{ "",'AxPesqui' , 0 ,K_Pesquisar },; // Pesquisar
                           	{ "",'AxPesqui' , 0 ,K_Visualizar},;
       			    	   	{ "",'AxInclui' , 0 ,K_Incluir   },;
							{ "",'AxAltera' , 0 ,K_Alterar   },;
                           	{ "",'AxDeleta' , 0 ,K_Excluir   }}


DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE FONT oFontAutor NAME "Courier New" SIZE 000,-017 BOLD
Inclui := .F.
Altera := .T.

BZ4->(dbSeek(xFilial("BZ4")+BAU->BAU_CODIGO))

If BZ4->(Eof())
	MsgStop("Ficha de Matricula nao Existente! - Utilize a Opcao Editar Ficha de Matricula")
	Return
EndIf

If nOpcx != K_Visualizar 
		nOpcx := K_Incluir
EndIf	

Store Header "BAU" TO aCabBAU For .T.   
Store Header "BZ4" TO aCabBZ4 For .T.   

Store Header "BZ5" TO aCabBZ5 For .T.   

If nOpcx == K_Visualizar //POSSIBILITAR ENXERGAR O NUMERO DO LANCAMENTO
	ASize(aCabBZ5, Len(aCabBZ5)+1)
	aCabBZ5[Len(aCabBZ5)] 		:= aClone(aCabBZ5[1])
	aCabBZ5[Len(aCabBZ5)][1] 	:= "Num.Lancto."
	aCabBZ5[Len(aCabBZ5)][2] 	:= "BZ5_NUMLCT"
	aCabBZ5[Len(aCabBZ5)][4] 	:= 8
EndIf	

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
//Novos Lancamentos
aCabTrbBZ5 := aClone(aCabBZ5)
If (nPos := ASCAN(aCabTrbBZ5, {|aVal| aVal[2] == "BZ5_SALDO"})) > 0
	ADEL(aCabTrbBZ5, nPos)
	ASIZE(aCabTrbBZ5, Len(aCabTrbBZ5)-1)// para nao mostrar saldo
EndIf	
Store COLS Blank "BZ5" TO aDadTrbBZ5 FROM aCabTrbBZ5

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
//lock do registro para nao permitir lancamento para mesmo cooperado simultaneamente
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

If nOpcx == K_Visualizar
	@ 015,003 FOLDER oFolder SIZE 350,175 OF oDlgFolder ;
    	      PIXEL	PROMPTS	"Ficha de Matricula","R.D.A.-Cadastro",;
        	  				"Especialidades","Lancamentos","Resumo Lancamentos"
Else
	nIncrDlg++
	@ 015,003 FOLDER oFolder SIZE 350,175 OF oDlgFolder ;
    	      PIXEL	PROMPTS	"Novos Lancamentos", "Ficha de Matricula",;
    	      				"R.D.A.-Cadastro","Especialidades","Lancamentos Atuais"
EndIf

cAlias:="BZ4"
nReg:=BZ4->(RecNo())
oEncBZ4 := MSMGet():New(cAlias,nReg,K_Visualizar,,,,,{005,005,175,345},,,,,,oFolder:aDialogs[1+nIncrDlg],,,.F.)

cAlias:="BAU"
nReg:=BAU->(RecNo())
oEncBAU := MSMGet():New(cAlias,nReg,K_Visualizar,,,,aCampos,{005,005,175,345},,,,,,oFolder:aDialogs[2+nIncrDlg],,,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Browse para Itens da Ficha de Matricula e Controle Capital Social   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwBBF := TPLSBrw():New(005,005,345,170,nil,oFolder:aDialogs[3+nIncrDlg],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabBBF,aDadBBF,.F.,"BBF",K_Visualizar,"Especialidades",nil,nil,nil,aTrbBBF,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Browse para Itens da Ficha de Matricula e Controle Capital Social   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwBZ5 := TPLSBrw():New(005,005,345,170,nil,oFolder:aDialogs[4+nIncrDlg],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabBZ5,aDadBZ5,.F.,"BZ5",K_Visualizar,"Lancamentos (Capital Social)",nil,nil,nil,aTrbBZ5,,,)

If nOpcx != K_Visualizar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Browse para Novos lancamentos da Ficha de Matricula e Controle Capital Social   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oBrwTrbBZ5 := TPLSBrw():New(005,005,345,170,nil,oFolder:aDialogs[1],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabTrbBZ5,aDadTrbBZ5,.F.,"BZ5",K_Incluir,"Lancamentos (Capital Social)",nil,nil,nil,aTrbTrbBZ5,,,)
EndIf

If nOpcx == K_Visualizar

    aSaldo 		:= A282SaldoBZ5(.F.)
	nTotCred 	:= aSaldo[1]
	nTotDeb 	:= aSaldo[2]

	@ 020,030 SAY oSay PROMPT "Total de Debitos  : " SIZE 220,010 OF oFolder:aDialogs[5+nIncrDlg] PIXEL COLOR CLR_HRED FONT oFontAutor
	@ 020,180 SAY oSay PROMPT Transform(nTotDeb, "@E 999,999,999,999.9999") SIZE 220,010 OF oFolder:aDialogs[5+nIncrDlg] PIXEL COLOR CLR_HRED FONT oFontAutor
	@ 040,030 SAY oSay PROMPT "Total de Creditos : " SIZE 220,010 OF oFolder:aDialogs[5+nIncrDlg] PIXEL COLOR CLR_HBLUE FONT oFontAutor
	@ 040,180 SAY oSay PROMPT +Transform(nTotCred, "@E 999,999,999,999.9999") SIZE 220,010 OF oFolder:aDialogs[5+nIncrDlg] PIXEL COLOR CLR_HBLUE FONT oFontAutor
	@ 060,030 SAY oSay PROMPT "Saldo : " SIZE 220,010 OF oFolder:aDialogs[5+nIncrDlg] PIXEL COLOR If(nTotCred-nTotDeb<0, CLR_HRED, CLR_HBLUE)  FONT oFontAutor
	@ 060,180 SAY oSay PROMPT Transform(nTotCred-nTotDeb, "@E 999,999,999,999.9999") SIZE 220,010 OF oFolder:aDialogs[5+nIncrDlg] PIXEL COLOR If(nTotCred-nTotDeb<0, CLR_HRED, CLR_HBLUE)  FONT oFontAutor

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ACTIVATE MSDIALOG oDlgFolder ON INIT EnchoiceBar(oDlgFolder,{|| If( P282TudoOk(nOpcx) ,(PlsEndBrw(),nOpca := 1,oDlgFolder:End()),.F.)},{|| PlsEndBrw(), nOpca :=2 , oDlgFolder:End() },K_MsgDel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata atualizacao dos dados...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK

   If nOpcx <> K_Visualizar
   		BEGIN TRANSACTION

   		For nX := 1 TO Len(oBrwTrbBZ5:aCols)
   			If ! oBrwTrbBZ5:IsDeleted(nX)
	   			M->BZ5_NUMLCT := GETSX8Num("BZ5","BZ5_NUMLCT",,2)
   	  			BZ5->(ConfirmSX8())

   		    	dbSelectArea("BZ5")
   		    	BZ5->(RecLock("BZ5",.T.)) 
   		    	BZ5->BZ5_FILIAL := xFilial("BZ5")
				BZ5->BZ5_CODIGO := oBrwTrbBZ5:FieldGet("BZ5_CODIGO",nX)
				BZ5->BZ5_FICMAT := oBrwTrbBZ5:FieldGet("BZ5_FICMAT",nX)
				BZ5->BZ5_NUMLCT := M->BZ5_NUMLCT
				BZ5->BZ5_DATLCT := oBrwTrbBZ5:FieldGet("BZ5_DATLCT",nX)
				BZ5->BZ5_CODLCT := oBrwTrbBZ5:FieldGet("BZ5_CODLCT",nX)
				BZ5->BZ5_VLRLCT := oBrwTrbBZ5:FieldGet("BZ5_VLRLCT",nX)
				BZ5->BZ5_TIPLCT := oBrwTrbBZ5:FieldGet("BZ5_TIPLCT",nX)
				BZ5->BZ5_TIPCLA := oBrwTrbBZ5:FieldGet("BZ5_TIPCLA",nX)
   		    	MsUnLock()
   		    EndIf	
   		Next
   		END TRANSACTION
   		
   		A282SaldoBZ5(.T.)
   		
   Endif   

Else

      If nOpcx == K_Incluir
	      RollBackSX8()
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
±±³Funcao    ³ P282TudoOk ³ Autor ³ Marco Paulo         ³ Data ³ 03.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz a checagem dos campos e pastas obrigatorias            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ P282Tudook(nOpc)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc - Opcao do aRotina                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function P282TudoOk(nOpc)
Local lRet := .T.

If nOpc != K_Visualizar .And. ! (oBRWTrbBZ5:TudoOk())
  	lRet    := .F.
EndIf 

Return lRet
   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA282   ºAutor  ³Microsiga           º Data ³  06/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA282Imp(cAlias,nReg,nOpc)
Local cCdOper := PLSINTPAD()

PLSR261(cCdOper, BAU->BAU_CODIGO, BAU->BAU_CODIGO, dDataBase)

Return
  
Function A282SaldoBZ5(lAtualiza, dSaldo)
Local nSaldo := 0, aSaldo := {0, 0}
Local nReg := BZ5->(Recno())
Local bSaldo := {||If(dSaldo==NIL, .T., BZ5->BZ5_DATLCT <= dSaldo)}

If dSaldo != NIL
	lAtualiza := .F.
EndIf

BZ5->(dbSetOrder(1))
BZ5->(dbSeek(xFilial("BZ4")+BZ4->BZ4_CODIGO+BZ4->BZ4_FICMAT))

While BZ5->(!Eof() .And. BZ5_FILIAL+BZ5->BZ5_CODIGO+BZ5->BZ5_FICMAT== ;
							xFilial("BZ4")+BZ4->BZ4_CODIGO+BZ4->BZ4_FICMAT)
	If Eval(bSaldo)						
		nSaldo += (BZ5->BZ5_VLRLCT*If(BZ5->BZ5_TIPLCT=="1", 1, -1))
		If BZ5->BZ5_TIPLCT=="1"
			aSaldo[1] += BZ5->BZ5_VLRLCT
		Else
			aSaldo[2] += BZ5->BZ5_VLRLCT
		EndIf
		If lAtualiza
			dbSelectArea("BZ5")
	   		BZ5->(RecLock("BZ5",.F.)) 
		   	BZ5->BZ5_SALDO := nSaldo
			MsUnLock()
		EndIf
	EndIf	
	BZ5->(dbSkip())
End

BZ5->(dbGoto(nReg))


Return aSaldo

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
Private aRotina := {	{ STRPL01		,	'AxPesqui' 	, 0, K_Pesquisar	, 0, .F.},; //'Pesquisar'
						{ STRPL02		,	'PLSA282Mov', 0, K_Visualizar	, 0, Nil},;
						{ "Novos Lanctos"	,	'PLSA282Mov', 0, K_Alterar 		, 0, Nil},;
						{ "Imprimir"		,	'PLSA282Imp', 0, K_Visualizar	, 0, Nil} }
Return(aRotina)