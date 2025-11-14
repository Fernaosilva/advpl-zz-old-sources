#include "PROTHEUS.CH"
#include "PLSA480.CH"
#include "PLSMGER.CH"

#define K_Proced 6
#define K_SitAdv 7
#define K_CoPart 6
#define K_Copiar 8
#define ARQUIVO_LOG "pls_nio_cobertura.log"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA480 ³ Autor ³ Tulio Cesar            ³ Data ³ 31.05.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Grupo de Cobertura                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA480
PRIVATE aRotina   := MenuDef()
PRIVATE cCadastro := Fundesc() //'Grupo de Cobertura'                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG7->(DbSetOrder(1))
BG7->(DbGoTop())
BG7->(mBrowse(06,01,22,75,"BG7"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL480MOV ³ Autor ³ Tulio Cesar           ³ Data ³ 31.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Movimentacao do Grupo de Cobertura                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL480MOV(cAlias,nReg,nOpc)
Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca	   := 0
LOCAL oDlg
LOCAL bOk      := {|| nOpca := 1,If(Obrigatorio(aGets,aTela) .And. PLSA480Del(nOpc),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
LOCAL aButtons := {}
LOCAL cOldCad  := cCadastro
Local lPlsExCo := GetNewPar("MV_PLSEXCO",.F.)
PRIVATE oEnchoice
PRIVATE aChave   := {}
PRIVATE aGets    := {}
PRIVATE aTela    := {}
PRIVATE nAlt := 015

aSize := MsAdvSize()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados...                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Incluir
	Copy "BG7" TO Memory Blank
Else
	Copy "BG7" TO MEMORY
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Val(GetVersao(.F.)) >= 12 // Caso a versao seja maior ou igual a 12
	nAlt := 030
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF oMainWnd Pixel
Else
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oEnchoice := MSMGET():New(cAlias,nReg,nOpc,,,,,{nAlt,001,196,355},,,,,,oDlg,,,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dialogo...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,bOk,{||oDlg:End()},.F.,aButtons) })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de gravacao dos dados...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Gravacao do grupo de cobertura...                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BG7->(DbGoTo(nReg))
   PLUPTENC("BG7",nOpc)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ No caso de exclusao devo excluir os itens...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nOpc == K_Excluir    
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ BG8 - Itens procedimentos...                                             ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BG8->(DbSetOrder(1))
      While BG8->(MsSeek(xFilial("BG8")+BG7->(BG7_CODINT+BG7_CODGRU)))
            BG8->(RecLock("BG8",.F.))
            BG8->(DbDelete())
            BG8->(MsUnLock())
      Enddo
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ BHK - Procedimentos X Co-Participacao                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      BHK->(DbSetOrder(1))
      While BHK->(MsSeek(xFilial("BHK")+BG7->(BG7_CODINT+BG7_CODGRU)))
            BHK->(RecLock("BHK",.F.))
            BHK->(DbDelete())
            BHK->(MsUnLock())
      Enddo                  
   Endif
EndIf        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := cOldCad
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL480COD ³ Autor ³ Tulio Cesar           ³ Data ³ 31.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta novo codigo...                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL480COD(cCodInt,cAlias,cCampo)
LOCAL nOrdBG7 	:= 0
LOCAL nRecBG7 	:= 0
LOCAL nRet		:= 0
DEFAULT cAlias 	:= "BG7"         
DEFAULT cCampo	:= "BG7_CODGRU"

nOrdBG7 := (cAlias)->( IndexOrd() )
nRecBG7 := (cAlias)->( Recno() )

(cAlias)->( MsSeek( xFilial(cAlias)+cCodInt+"999",.T.) )
(cAlias)->( DbSkip(-1) )

If (cAlias)->&( cAlias+"_FILIAL + " + cAlias+"_CODINT" ) <> xFilial(cAlias)+cCodInt
   nRet := StrZero(1,3)
Else
   nRet := StrZero( Val( (cAlias)->&(cCampo) )+1,3)
Endif

(cAlias)->( DbSetOrder(nOrdBG7) )
(cAlias)->( DbGoTo(nRecBG7) )

Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL480PRO ³ Autor ³ Tulio Cesar           ³ Data ³ 11.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona procedimentos para um grupo de cobettura         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL480PRO(cAlias,nReg,nOpc)
LOCAL cOldCad := cCadastro
LOCAL aAuxRot := {}
Local i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := { { STR0001	,"AxPesqui" , 0 , K_Pesquisar  },; //'Pesquisar' //"Pesquisar"
                        { STR0002	,"AxVisual" , 0 , K_Visualizar },; //'Visualizar' //"Visualizar"
                        { STR0003	,"PLSA480INC(cFil)" , 0 , K_Incluir    },; //'Incluir' //"Incluir"
                        { STR0004	,"PLSA480ALT(cFil)" , 0 , K_Alterar    },; //'Alterar' //"Alterar"
                        { STR0005	,"PLSA480EXC(cFil)" , 0 , K_Excluir    },; //'Excluir' //"Excluir"
                        { STR0009	,"PL480COP" , 0 , K_CoPart     }} //"Co-Participacao"                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fitlro...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cFil := "@BG8_FILIAL = '"+xFilial("BG8")+"' AND BG8_CODINT = '"+BG7->BG7_CODINT+"' AND "
        cFil += " BG8_CODGRU = '"+BG7->BG7_CODGRU+"' AND D_E_L_E_T_ = ' '"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define titulo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If PLSALIASEXI("B1Y")                                                                                 
	aadd(aRotina,{ OemtoAnsi(STR0029)	,'PlVigDifId("BG8","BG8->(BG8_FILIAL+BG8_CODINT+BG8_CODGRU+BG8_CODPAD+BG8_CODPSA+BG8_NIVEL)",BG8->BG8_DIFIDA)',0,K_Alterar})		//"Period. Dif. Idade"
EndIf

cCadastro   := STR0010+"   "+AllTrim(BG7->(BG7_CODINT+"."+BG7_CODGRU)+" - "+BG7->BG7_DESCRI) //"Procedimentos do Grupo de Cobertura "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para adicionar itens ao arotina...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL480RT2")
	aAuxRot := ExecBlock("PL480RT2",.F.,.F.,)
	If Valtype(aAuxRot) == "A" 
		If Len(aAuxRot) > 0
			For i := 1 To Len(aAuxRot)
				Aadd(aRotina, aAuxRot[i])
			Next
		Endif
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa filtro e monta browse...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG8->(DbSetOrder(1))   
DbSelectArea("BG8")
SET FILTER TO &cFil
BG8->(MsSeek(xFilial("BG8")))
BG8->(dbSetorder(1))
mBrowse(ndLinIni,ndColIni,ndLinFin,ndColFin,"BG8",,,,,,,,,,,.F.)
BG8->(DbClearFilter())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := cOldCad
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL480INC ³ Autor ³ Thiago Machado Correa ³ Data ³ 01.11.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de inclusao                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA480INC(cFil)
Local lPlsExCo := GetNewPar("MV_PLSEXCO",.F.)
BG8->(AxInclui("BG8",0,3,,,,))
DbSelectArea("BG8")
SET FILTER TO &cFil

If lPlsExCo .And. ProcSIP(BG8->BG8_CODPAD,BG8->BG8_CODPSA)
	If GetNewPar("MV_SIPSIN",.T.)
		StartJob("PLJOBBG8",GetEnvServer(),.F.,cEmpAnt,cFilAnt,"B3O",3,BG8->BG8_CODPAD,BG8->BG8_CODPSA,BG8->(BG8_CODINT+BG8_CODGRU))
	Else
		PLBG8NIO(5,BG8->BG8_CODPAD,BG8->BG8_CODPSA,BG8->(BG8_CODINT+BG8_CODGRU))
	EndIf
EndIf

Return
/*
Rotina de alteracao
*/
Function PLSA480ALT(cFil)
Local lPlsExCo := GetNewPar("MV_PLSEXCO",.F.)
BG8->(AxAltera("BG8",BG8->(Recno()),4,,,,,))
DbSelectArea("BG8")
SET FILTER TO &cFil

If lPlsExCo .And. ProcSIP(BG8->BG8_CODPAD,BG8->BG8_CODPSA)
	If GetNewPar("MV_SIPSIN",.T.)
		StartJob("PLJOBBG8",GetEnvServer(),.F.,cEmpAnt,cFilAnt,"B3O",4,BG8->BG8_CODPAD,BG8->BG8_CODPSA,BG8->(BG8_CODINT+BG8_CODGRU))
	Else
		PLBG8NIO(5,BG8->BG8_CODPAD,BG8->BG8_CODPSA,BG8->(BG8_CODINT+BG8_CODGRU))
	EndIf
EndIf

Return
/*
Rotina de exclusao
*/
Function PLSA480EXC(cFil)
Local lPlsExCo := GetNewPar("MV_PLSEXCO",.F.)
BG8->(AxDeleta("BG8",BG8->(Recno()),5,,,,,))
DbSelectArea("BG8")
SET FILTER TO &cFil

If lPlsExCo .And. ProcSIP(BG8->BG8_CODPAD,BG8->BG8_CODPSA)
	If GetNewPar("MV_SIPSIN",.T.)
		StartJob("PLJOBBG8",GetEnvServer(),.F.,cEmpAnt,cFilAnt,"B3O",5,BG8->BG8_CODPAD,BG8->BG8_CODPSA,BG8->(BG8_CODINT+BG8_CODGRU))
	Else
		PLBG8NIO(5,BG8->BG8_CODPAD,BG8->BG8_CODPSA,BG8->(BG8_CODINT+BG8_CODGRU))
	EndIf
EndIf

Return

/*
Funcao criada para chamar a atualizacao dos dados na central de obrigacoes
*/
Function PLBG8NIO(nOpcao,cCodPad,cCodPsa,cChvGru)
Local aMatricAux	:= {}
Local cMatric		:= ""
Local cTipReg		:= ""	
Default nOpcao 	:= 3
Default cCodPad	:= "" //_CODPAD
Default cCodPsa	:= "" //_CODPRO
Default cChvGru	:= "" //_CODINT+_CODGRU

//BFE - Grupo de cobertura no usuario
dbSelectArea("BFE")
BFE->(dbSetOrder(2))//BFE_FILIAL+BFE_CODINT+BFE_CODGRU
If BFE->(dbSeek(xFilial("BFE")+cChvGru))

	cMatric := BFE->(BFE_CODINT+BFE_CODEMP+BFE_MATRIC)
	cTipReg := BFE->BFE_TIPREG

EndIf
BFE->(dbCloseArea())

//BFC - Grupo de cobertura na familia
dbSelectArea("BFC")
BFC->(dbSetOrder(2))//BFC_FILIAL+BFC_CODINT+BFC_CODGRU
If BFC->(dbSeek(xFilial("BFC")+cChvGru))

	cMatric := BFC->(BFC_CODINT+BFC_CODEMP+BFC_MATRIC)
	cTipReg := ""

EndIf
BFC->(dbCloseArea())

If !Empty(cMatric)
	TrataFamUsr(nOpcao,cMatric,cTipReg,@aMatricAux)
EndIf

//BRV - Grupo de cobertura no produto
dbSelectArea("BRV")
BRV->(dbSetOrder(2))//BRV_FILIAL++BRV_CODGRU
If BRV->(dbSeek(xFilial("BRV")+cChvGru))

	dbSelectArea("BI3")
	BI3->(dbSetOrder(1))//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
	If BI3->(dbSeek(xFilial("BI3")+BRV->(BRV_CODPLA+BRV_VERSAO)))

		While !BI3->(Eof()) .And. BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO) == BRV->(BRV_CODPLA+BRV_VERSAO) 

			dbSelectArea("BA3")
			BA3->(dbSetOrder(11))//BA3_FILIAL+BA3_CODINT+BA3_CODPLA+BA3_VERSAO
			If BA3->(dbSeek(xFilial("BA3")+BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)))

				While !BA3->(Eof()) .And. BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) == BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)

					TrataFamUsr(nOpcao,BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),"",@aMatricAux)
					BA3->(dbSkip())

				EndDo//While !BA3->(Eof())

			EndIf//If BA3->(dbSeek(xFilial("BA3")+BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)))
			BI3->(dbSkip())

		EndDo//While !BI3->(Eof())

	EndIf//If BI3->(dbSeek(xFilial("BI3")+BRV->(BRV_CODPLA+BRV_VERSAO)))

	BA3->(dbCloseArea())
	BI3->(dbCloseArea())

EndIf//If BRV->(dbSeek(xFilial("BRV")+cChvGru))
BRV->(dbCloseArea())

//BT7 - Grupo de cobertura no subcontrato
dbSelectArea("BT7")
BT7->(dbSetOrder(2))//BT7_FILIAL+BT7_CODINT+BT7_CODGRU
If BT7->(dbSeek(xFilial("BT7")+cChvGru))

	While !BT7->(Eof()) .And. BT7->(BT7_CODINT+BT7_CODGRU) == cChvGru

		dbSelectArea("BQC")
		BQC->(dbSetOrder(1))
		If BQC->(dbSeek(xFilial("BT7")+BT7->(BT7_FILIAL+BT7_CODIGO+BT7_NUMCON+BT7_VERCON+BT7_SUBCON+BT7_VERSUB)))

			While !BQC->(Eof()) .And. BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB) == BT7->(BT7_CODIGO+BT7_NUMCON+BT7_VERCON+BT7_SUBCON+BT7_VERSUB)

				dbSelectArea("BA3")
				BA3->(dbSetOrder(7))
				If BA3->(dbSeek(xFilial("BA3")+BQC->(BQC_CODINT+BQC_CODEMP+BQC_CONEMP+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)))

					While !BA3->(Eof()) .And. BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB) == BQC->(BQC_CODINT+BQC_CODEMP+BQC_CONEMP+BQC_VERCON+BQC_SUBCON+BQC_VERSUB) 

						TrataFamUsr(nOpcao,BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),"",@aMatricAux)
						BA3->(dbSkip())

					EndDo//While !BA3->(Eof())

				EndIf//If BA3->(dbSeek(xFilial("BA3")+BQC->(BQC_CODINT+BQC_CODEMP+BQC_CONEMP+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)))
				BQC->(dbSkip())

			EndDo//While !BQC->(Eof())

		EndIf//If BQC->(dbSeek(xFilial("BT7")+BT7->(BT7_FILIAL+BT7_CODIGO+BT7_NUMCON+BT7_VERCON+BT7_SUBCON+BT7_VERSUB)))
		BT7->(dbSkip())

	EndDo//While !BT7->(Eof())

	BA3->(dbCloseArea())
	BQC->(dbCloseArea())

EndIf//If BT7->(dbSeek(xFilial("BT7")+cChvGru))
BT7->(dbCloseArea())

Return .T.

/*
Funcao criada para fazer o tratamento na familia / usuario
*/
Static Function TrataFamUsr(nOpcao,cMatric,cTipReg,aMatricAux)
Default cMatric	:= ""
Default cTipReg	:= ""
Default nOpcao 	:= 3
Default aMatricAux	:= {}

If !Empty(cMatric)

	dbSelectArea("BA3")
	BA3->(dbSetOrder(1))//BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB 
	If BA3->(dbSeek(xFilial("BA3")+cMatric))

		While !BA3->(Eof()) .And. BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC) == cMatric

			dbSelectArea("BA1")
			BA1->(dbSetOrder(13))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB+BA1_MATRIC+BA1_TIPREG
			If BA1->(dbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_MATRIC)))

				While !BA1->(Eof()) .And. BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB+BA1_MATRIC) ==;
						BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_MATRIC)
				
					//Se eu ja tratei o usuario, posso pular ele aqui
					If Len(aMatricAux) > 0 .And. aScan(aMatricAux,{|x| x == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)}) > 0
						BA1->(DbSkip())
						Loop
					EndIf
	
					//Se o grupo de cobertura esta no usuario e ainda nao cheguei nele dentro da familia
					If !Empty(cTipReg) .And. BA1->BA1_TIPREG <> cTipReg
						BA1->(DbSkip())
						Loop
					EndIf

					aDadCob := {}
					aDadCobAux := {}
					cCodOpeSip := ""
					cCodProSip := ""
					//Primeiro monto o array com os dados do beneficiário
					aCmpSip := PlPrDadNio(@cCodOpeSip,@cCodProSip,'1',,,@aDadCobAux)
												
					//Carrega as coberturas do beneficiário.
					//O trabalho de levantar itens de cobertura cobertos é do sistema de origem (no caso o PLS)
					//Esta mesma função é usada na carga inicial de beneficiários.
					PlCenCarCob("B3O",aCmpSip[4][2],aDadCobAux[1]/*cContrato*/,aDadCobAux[2]/*cProduto*/,DTOS(aDadCobAux[3])/*cDatCarBen*/,/*nIncluidos*/,;
						aDadCobAux[4]/*lAtenOdon*/,{},aDadCobAux[5]/*lPodeBR8*/,aDadCobAux[6]/*cCodIntBen*/,;
						aDadCobAux[8]/*cDatInc*/,aDadCobAux[7]/*cRegAns*/,,,,.F.,@aDadCob,aDadCobAux[9]/*cSexo*/,aDadCobAux[10]/*dDatNasc*/,;
						aDadCobAux[11]/*cCodSeg*/,aDadCobAux[12]/*cForCon*/)
						
					//Chamo a rotina genérica que atualiza o Núcleo de Informações da Central de Obrigações
					PLSAtuNIO("B3O",aCmpSip,nOpcao,dDataBase,.F.,.F.,aDadCob)
					
					aAdd(aMatricAux,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO))
						
					BA1->(DbSkip())
	
				EndDo//Do While !BA1->(Eof())

			EndIf//If BA1->(dbSeek(xFilial("BA1")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_MATRIC)))
			
			BA3->(dbSkip())

		EndDo//While !BA3->(Eof())

	EndIf//If BA3->(dbSeek(xFilial("BA3")+cMatric))
	
	BA1->(dbCloseArea())
	BA3->(dbCloseArea())

EndIf//If !Empty(cMatric)

Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL480CLO ³ Autor ³ Thiago Machado Correa ³ Data ³ 01.11.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Parametros para a clonagem do Grupo de Cobertura.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL480CLO(cAlias,nReg,nOpc)

Local oDlg
Local nOpca   := 0
Local cCodInt := BG7->BG7_CODINT
Local cCodGru := BG7->BG7_CODGRU
Local cDesGru := BG7->BG7_DESCRI
Local cNewCod := Space(3)
Local cNewDes := Space(40)

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()

	@ 20,05 Say STR0014		PIXEL //"Operadora"
	@ 35,05 Say STR0015	PIXEL //"Cod. Grupo"
	@ 50,05 Say STR0016		PIXEL //"Descricao"
	@ 65,05 Say STR0017	PIXEL COLOR CLR_HBLUE //"Cod. Destino"
	@ 80,05 Say STR0018	PIXEL COLOR CLR_HBLUE //"Desc. Destino"
	@ 20,45 MsGet cCodInt Picture X3Picture("BG7_CODINT") When .F. Size 20,08 PIXEL
	@ 35,45 MsGet cCodGru Picture X3Picture("BG7_CODGRU") When .F. Size 25,08 PIXEL
	@ 50,45 MsGet cDesGru Picture X3Picture("BG7_DESCRI") When .F. Size 140,08 PIXEL
	@ 65,45 MsGet cNewCod Picture X3Picture("BG7_CODGRU") Valid VldGru(cCodInt,cNewCod) Size 20,08 PIXEL COLOR CLR_HBLUE
	@ 80,45 MsGet cNewDes Picture X3Picture("BG7_DESCRI") Size 140,08 PIXEL COLOR CLR_HBLUE

ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End(),.T. },{||oDlg:End()},.F.,{})  })

If nOpca == 1    
	If AllTrim(cNewCod) == "" .OR. AllTrim(cNewDes) == ""
		Help("",1,"OBRIGAT")
	else
		ClonaTab(cCodInt,cCodGru,cNewCod,cNewDes)
		BG7->(MsSeek(xFilial("BG7")+cCodInt+cNewCod))
		PL480MOV("BG7",BG7->(Recno()),4)
	Endif
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ClonaTab ºAutor  ³Thiago Machado Correa º Data ³  01/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Clona Grupo de Cobertura                                     º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ClonaTab(cCodInt,cCodGru,cNewCod,cNewDes)

Local aArea 	:= sGetArea()
Local aDaDbG7 	:= {}
Local nColBG7   := Len(BG7->(DbStruct()))
Local aDaDbG8 	:= {}
Local nColBG8   := Len(BG8->(DbStruct()))
Local aDaDbHK 	:= {}
Local nColBHK   := Len(BHK->(DbStruct()))
Local nI		:= 0 
Local nJ		:= 0 	
Local nCont 	:= 0
Local nCont2	:= 0
Local cCodPad   := ""
Local cCodPsa   := ""

sGetArea(aArea,"BG7")
sGetArea(aArea,"BG8")
sGetArea(aArea,"BHK")

DbSelectArea("BG7")
MsSeek(xFilial("BG7")+cCodInt+cCodGru)
While (!Eof()) .AND. (xFilial("BG7")+cCodInt+cCodGru == BG7->(BG7_FILIAL+BG7_CODINT+BG7_CODGRU))
	nCont++
	aadd(aDaDbG7,Array(nColBG7))
	For nI := 1 to nColBG7
		aDaDbG7[nCont,nI] := FieldGet(nI)
	Next
	DbSkip()
End

nCont := 0

nCont  := 0
DbSelectArea("BG8")
MsSeek(xFilial("BG8")+cCodInt+cCodGru)
While (!Eof()) .AND. (xFilial("BG8")+cCodInt+cCodGru == BG8->(BG8_FILIAL+BG8_CODINT+BG8_CODGRU))

	nCont++
	aadd(aDaDbG8,Array(nColBG8))
	For nI := 1 to nColBG8
		aDaDbG8[nCont,nI] := FieldGet(nI)
		If FieldName(nI) == "BG8_CODPSA"
			cCodPsa := aDaDbG8[nCont,nI]
		Endif
		If FieldName(nI) == "BG8_CODPAD"
			cCodPad := aDaDbG8[nCont,nI]
		Endif
	Next
	
		DbSelectArea("BHK")
	MsSeek(xFilial("BHK")+cCodInt+cCodGru+cCodPad+cCodPsa)
	While (!Eof()) .AND. (xFilial("BHK")+cCodInt+cCodGru+cCodPad+cCodPsa == BHK->(BHK_FILIAL+BHK_CODINT+BHK_CODGRU+BHK_CODPAD+BHK_CODPSA))
		nCont2++
		aadd(aDaDbHK,Array(nColBHK))
		For nJ := 1 to nColBHK
			aDaDbHK[nCont2,nJ] := FieldGet(nJ)
		Next
		DbSkip()
	End
		
	DbSelectArea("BG8")
	DbSkip()
End

For nI := 1 to Len(aDaDbG7)
	RecLock("BG7",.T.)
	For nJ := 1 To nColBG7
		FieldPut(nJ,aDaDbG7[nI,nJ])
	Next
	BG7->BG7_CODGRU := cNewCod
	BG7->BG7_DESCRI := cNewDes
	DbUnlock()
Next


For nI := 1 to Len(aDaDbG8)
	RecLock("BG8",.T.)
	For nJ := 1 To nColBG8
		FieldPut(nJ,aDaDbG8[nI,nJ])
	Next
	BG8->BG8_CODGRU := cNewCod
	DbUnlock()
Next 

For nI := 1 to Len(aDaDbHK)
	RecLock("BHK",.T.)
	For nJ := 1 To nColBHK
		FieldPut(nJ,aDaDbHK[nI,nJ])
	Next
	BHK->BHK_CODGRU := cNewCod
	DbUnlock()
Next

sRestArea(aArea)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VldGru   ºAutor  ³Thiago Machado Correa º Data ³  01/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida inclusao do novo Grupo de Cobertura        		 	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldGru(cCodInt,cCodGru)
Local lRet := .T.

BG7->(DbSetOrder(1))
If BG7->(MsSeek(xFilial("BG7")+cCodInt+cCodGru))
	MsgStop(STR0019) //"Codigo ja cadastrado!"
 	lRet := .F.
Endif       


Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSA480Del ³ Autor ³ Helio F R lecchi    ³ Data ³ 12.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de delecao do cadastro de Grupo de Cobertura     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA480Del(nOpc)

LOCAL lRet		:= .T.
LOCAL aChaves 	:= {}

If nOpc # K_Excluir
	Return .T.
Endif

aadd(aChaves,{"BRV","BRV_CODGRU",BG7->(BG7_CODGRU)}) //Planos X Grupos de Cobertura
aadd(aChaves,{"BT7","BT7_CODGRU",BG7->(BG7_CODGRU)}) //Grp/Emp X Grupos de Cobertura
aadd(aChaves,{"BG7","BG7_GRUVIN",BG7->(BG7_CODGRU)}) //Grupos de Cobertura X Grupo Principal
aadd(aChaves,{"BFC","BFC_CODGRU",BG7->(BG7_CODGRU)}) //Grupos de Cobertura/Familias
aadd(aChaves,{"BFE","BFE_CODGRU",BG7->(BG7_CODGRU)}) //Grupos de Cobertura/Usuarios

lRet := PLSCHKDEL(aChaves)

Return(lRet) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL480COP ³ Autor ³ Tulio Cesar           ³ Data ³ 11.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona co-participacoes p/ um procedimento              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL480COP(cAlias,nReg,nOpc)
LOCAL cOldCad := cCadastro
LOCAL aAuxRot := {}
Local i
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := { { STR0001	,'AxPesqui' , 0 , K_Pesquisar  },; //'Pesquisar' //"Pesquisar"
                        { STR0002	,'AxVisual' , 0 , K_Visualizar },; //'Visualizar' //"Visualizar"
                        { STR0003	,'TudoOkBHK', 0 , K_Incluir    },; //'Incluir' //"Incluir"  'AxInclui'
                        { STR0004	,'TudoOkBHK' , 0 , K_Alterar    },; //'Alterar' //"Alterar"
                        { STR0005	,'AxDeleta' , 0 , K_Excluir    } } //'Excluir' //"Excluir"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fitlro...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cFil := "@BHK_FILIAL = '"+xFilial("BHK")+"' AND "
        cFil += " BHK_CODINT = '"+BG8->BG8_CODINT+"' AND "
        cFil += " BHK_CODGRU = '"+BG8->BG8_CODGRU+"' AND "
        cFil += " BHK_CODPAD = '"+BG8->BG8_CODPAD+"' AND "
        cFil += " BHK_CODPSA = '"+BG8->BG8_CODPSA+"' AND "
        cFil += " D_E_L_E_T_ = ' '"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define titulo...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro   := STR0012+"   "+BG8->(BG8_CODINT+"."+BG8_CODGRU)+; //"Co-Participacao "
               " - "+AllTrim(BG7->BG7_DESCRI)+STR0013+BG8->BG8_CODPAD+"-"+AllTrim(BG8->BG8_CODPSA)+" "+; //"  Procedimento  "
               AllTrim(Posicione("BR8",1,xFilial("BR8")+BG8->(BG8_CODPAD+BG8_CODPSA),"BR8_DESCRI"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para adicionar itens ao arotina...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL480RT4")
	aAuxRot := ExecBlock("PL480RT4",.F.,.F.,)
	If Valtype(aAuxRot) == "A" 
		If Len(aAuxRot) > 0
			For i := 1 To Len(aAuxRot)
				Aadd(aRotina, aAuxRot[i])
			Next                                                                                         
		Endif
	Endif
Endif
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa filtro e monta browse...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BHK->(DbSetOrder(1))   
DbSelectArea("BHK")
SET FILTER TO &cFil
BHK->(MsSeek(xFilial("BHK")))
BHK->(dbSetorder(1))
BHK->(mBrowse(ndLinIni,ndColIni,ndLinFin,ndColFin,"BHK",,,,,,,,,,, .T. ))
BHK->(DbClearFilter())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := cOldCad
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
LOCAL aAuxRot := {}
LOCAL i
Private aRotina := { 	{ STR0001	, 'AxPesqui' , 0 , K_Pesquisar  , 0, .F.},; //'Pesquisar' //"Pesquisar"
                      	{ STR0002	, 'PL480MOV' , 0 , K_Visualizar , 0, Nil},; //'Visualizar' //"Visualizar"
                      	{ STR0003	, 'PL480MOV' , 0 , K_Incluir    , 0, Nil},; //'Incluir' //"Incluir"
                      	{ STR0004	, 'PL480MOV' , 0 , K_Alterar    , 0, Nil},; //'Alterar' //"Alterar"
                      	{ STR0005	, 'PL480MOV' , 0 , K_Excluir    , 0, Nil},; //'Excluir' //"Excluir"
                      	{ STR0006	, 'PL480PRO' , 0 , K_Proced     , 0, Nil},; //"Procedimentos"
                      	{ STR0008 	, 'PL480CLO' , 0 , K_Copiar     , 0, Nil} } //"Clonar"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para adicionar itens ao arotina...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL480RT1")
	aAuxRot := ExecBlock("PL480RT1",.F.,.F.,)
	If Valtype(aAuxRot) == "A" 
		If Len(aAuxRot) > 0
			For i := 1 To Len(aAuxRot)
				Aadd(aRotina, aAuxRot[i])
			Next
		Endif
	Endif
Endif
Return(aRotina)        

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA010   ºAutor  ³Microsiga           º Data ³  17/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funca de validacao das datas de vigencia, chamada no       º±±
±±º          ³ botao de OK da Rotina Cobertura / Co-Participacao.         º±±
±±º          ³ Tabela - BHK - Grupo Cob x Co-participacao. 				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TudoOkBHK(cAlias,nReg,nOpc)
Local nRet  := 0

Private INCLUI := .F.
Private ALTERA := .F.
Private EXCLUI := .F.

If nOpc == K_Incluir
	//INCLUSAO
	INCLUI := .T.
	ALTERA := .F.
	EXCLUI := .F.
	
	nRet   := AxInclui(cAlias,nReg,K_Incluir,,,,"PlsVldBHK(cAlias,nReg,nOpc)")     
ElseIf nOpc == K_Alterar
	//ALTERACAO
	INCLUI := .F.
	ALTERA := .T.
	EXCLUI := .F.
	
	nRet   := AxAltera(cAlias,nReg,K_Alterar,,,,,"PlsVldBHK(cAlias,nReg,nOpc)")  

EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsVldBHK ºAutor  ³Microsiga           º Data ³  17/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funca de validacao das datas de vigencia, chamada no       º±±
±±º          ³ botao de OK da Rotina Cobertura / Co-Participacao.         º±±
±±º          ³ Tabela - BHK - Grupo Cob x Co-participacao. 				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PlsVldBHK(cAlias,nReg,nOpc)
Local lRet    := .T.
Local cQuery  := ""
Local cCodInt := M->BHK_CODINT
Local cCodGru := M->BHK_CODGRU
Local cCodPad := M->BHK_CODPAD
Local cCodPsa := M->BHK_CODPSA 
Local nQTD	  := M->BHK_QTD	
Local nRecno  := BHK->(Recno())
LOCAL lFinAte := (BHK->( FieldPos("BHK_FINATE") ) > 0)

If BHK->( FieldPos("BHK_VIGINI") ) > 0 .And. BHK->( FieldPos("BHK_VIGFIN") ) > 0

	If nOpc == K_Incluir
		cQuery  := " SELECT BHK_VIGINI,BHK_VIGFIN,BHK_CODINT,BHK_CODGRU,BHK_CODPAD, "
		cQuery  += " BHK_CODPSA,BHK_QTD,BG8_CODINT,BG8_CODGRU,BG8_CODPAD,BG8_CODPSA, BHK_TIPO, BHK_CODTAB "
		
		If lFinAte
			cQuery  += ", BHK_FINATE "
		Endif		
		
		cQuery  += " FROM "
		cQuery  +=  RetSqlName("BHK")+ " BHK, " + CRLF
		cQuery  +=  RetSqlName("BG8")+ " BG8 " + CRLF
		cQuery  += " WHERE "
		cQuery  += "     BHK.BHK_FILIAL = '" + xFilial("BHK") + "' "
		cQuery  += " AND BG8.BG8_FILIAL = '" + xFilial("BG8") + "' "
		cQuery  += " AND BHK.BHK_CODINT = '" + cCodInt + "' "
		cQuery  += " AND BHK.BHK_CODGRU = '" + cCodGru + "' "
		cQuery  += " AND BHK.BHK_CODPAD = '" + cCodPad + "' "
		cQuery  += " AND BHK.BHK_CODPSA = '" + cCodPsa + "' "
		cQuery  += " AND BHK.BHK_CODINT = BG8.BG8_CODINT "
		cQuery  += " AND BHK.BHK_CODGRU = BG8.BG8_CODGRU "
		cQuery  += " AND BHK.BHK_CODPAD = BG8.BG8_CODPAD "
		cQuery  += " AND BHK.BHK_CODPSA = BG8.BG8_CODPSA "
		cQuery += "  AND BHK.D_E_L_E_T_ =' ' "
		cQuery += "  AND BG8.D_E_L_E_T_ =' ' "
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),"TRBBHK",.T.,.T.)
		
	ElseIf nOpc == K_Alterar
		cQuery  := " SELECT BHK_VIGINI,BHK_VIGFIN,BHK_CODINT,BHK_CODGRU,BHK_CODPAD,BHK_QTD, "
		cQuery  += " BHK_CODPSA,BHK.R_E_C_N_O_ AS REC,BG8_CODINT,BG8_CODGRU,BG8_CODPAD,BG8_CODPSA, BHK_TIPO, BHK_CODTAB "
		
		If lFinAte 
			cQuery  += ", BHK_FINATE "
		Endif
		
		cQuery  += " FROM "
		cQuery  +=  RetSqlName("BHK")+ " BHK, " + CRLF
		cQuery  +=  RetSqlName("BG8")+ " BG8 " + CRLF
		cQuery  += " WHERE "
		cQuery  += "     BHK.BHK_FILIAL = '" + xFilial("BHK") + "' "
		cQuery  += " AND BG8.BG8_FILIAL = '" + xFilial("BG8") + "' "
		cQuery  += " AND BHK.BHK_CODINT = '" + cCodInt + "' "
		cQuery  += " AND BHK.BHK_CODGRU = '" + cCodGru + "' "
		cQuery  += " AND BHK.BHK_CODPAD = '" + cCodPad + "' "
		cQuery  += " AND BHK.BHK_CODPSA = '" + cCodPsa + "' "
		cQuery  += " AND BHK.BHK_CODINT = BG8.BG8_CODINT "
		cQuery  += " AND BHK.BHK_CODGRU = BG8.BG8_CODGRU "
		cQuery  += " AND BHK.BHK_CODPAD = BG8.BG8_CODPAD "
		cQuery  += " AND BHK.BHK_CODPSA = BG8.BG8_CODPSA "
		cQuery += "  AND BHK.D_E_L_E_T_ =' ' "
		cQuery += "  AND BG8.D_E_L_E_T_ =' ' "
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),"TRBBHK",.T.,.T.)
		
	EndIf
	
	If nOpc == K_Incluir
		
		If TRBBHK->(EOF())
			If !M->BHK_VIGFIN == STOD(" / / ") .And. M->BHK_VIGINI > M->BHK_VIGFIN
				Aviso(STR0020,STR0021,{STR0022},2) //"Vigência Inicial"###"A vigência inicial deve ser menor ou igual a vigência final."###"Ok"
				lRet := .F.
				TRBBHK->(dbCloseArea())
				Return .F.
			EndIf
		Else
			While TRBBHK->(!EOF())
			
				If !M->BHK_VIGFIN == STOD(" / / ") .And. M->BHK_VIGINI > M->BHK_VIGFIN
					Aviso(STR0020,STR0021,{STR0022},2) //"Vigência Inicial"###"A Vigência Inicial deve ser menor ou igual a Vigência Final."###"Ok"
					lRet := .F.
					TRBBHK->(dbCloseArea())
					Return .F.
				EndIf
			
				If !Empty(TRBBHK->BHK_VIGINI)
					If Empty(TRBBHK->BHK_VIGFIN) .And. ( nQTD == TRBBHK->BHK_QTD .AND.;
														 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
														 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
														 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
						Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
						lRet := .F.
						TRBBHK->(dbCloseArea())
						Return .F.
					EndIf
				EndIf
				
				If M->BHK_VIGINI <= STOD(TRBBHK->BHK_VIGFIN) .And. ( nQTD == TRBBHK->BHK_QTD .AND.;
																	 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
																	 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
																	 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
					Aviso(STR0020,STR0025,{STR0022},2) //"Vigência Inicial"###"A Data Incial da Nova Vigência Precisa ser Maior que a Data Final da Ultima Vigência!"###"Ok"
					lRet := .F.
					TRBBHK->(dbCloseArea())
					Return .F.
				EndIf
				
				
				If !M->BHK_VIGINI == STOD(" / / ")
					If TRBBHK->BHK_CODINT == cCodInt .And. TRBBHK->BHK_CODGRU == cCodGru .And. TRBBHK->BHK_CODPAD == cCodPad .And.;
						TRBBHK->BHK_CODPSA == cCodPsa .And. M->BHK_VIGINI >= STOD(TRBBHK->BHK_VIGINI) .And.;
						M->BHK_VIGINI <= STOD(TRBBHK->BHK_VIGFIN) .And. ( nQTD == TRBBHK->BHK_QTD .AND.;
																		 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
																		 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
																		 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
						Aviso(STR0026,STR0027,{STR0022},2) //"Vigência Informada"###"Já existe um intervalo de data que compreende a data selecionada!"###"Ok"
						lRet := .F.
						TRBBHK->(dbCloseArea())
						Return .F.
					Endif
				Endif
				
				If !M->BHK_VIGINI == STOD(" / / ")
					If TRBBHK->BHK_CODINT == cCodInt .And. TRBBHK->BHK_CODGRU == cCodGru .And. TRBBHK->BHK_CODPAD == cCodPad .And.;
						TRBBHK->BHK_CODPSA == cCodPsa .And. !Empty(TRBBHK->BHK_VIGINI) .And. Empty(TRBBHK->BHK_VIGFIN) .AND.;
														 (nQTD == TRBBHK->BHK_QTD .AND.;
														 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
														 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
														 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.))
						Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
						lRet := .F.
						TRBBHK->(dbCloseArea())
						Return .F.
					Endif
				Endif
				
				TRBBHK->(dbSkip())
			EndDo
		Endif
		
	ElseIf nOpc == K_Alterar
		
		While TRBBHK->(!EOF())
			
			If !Empty(TRBBHK->BHK_VIGINI) .And. !M->BHK_VIGINI == STOD(" / / ")
				If Empty(TRBBHK->BHK_VIGFIN) .And. REC <> nRecno .And. ( nQTD == TRBBHK->BHK_QTD .AND.;
														 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
														 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
														 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
					Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
					lRet := .F.
					TRBBHK->(dbCloseArea())
					Return .F.
				EndIf
			EndIf
			
			If REC <> nRecno
				If M->BHK_VIGINI <= STOD(TRBBHK->BHK_VIGFIN) .And. ( nQTD == TRBBHK->BHK_QTD .AND.;
																	 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
																	 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
																	 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
					Aviso(STR0020,STR0025,{STR0022},2) //"Vigência Inicial"###"A Data Incial da Nova Vigência Precisa ser Maior que a Data Final da Ultima Vigência!"###"Ok"
					lRet := .F.
					TRBBHK->(dbCloseArea())
					Return .F.
				EndIf
			EndIf
			
			If !M->BHK_VIGFIN == STOD(" / / ") .And. M->BHK_VIGINI > M->BHK_VIGFIN
				Aviso(STR0020,STR0021,{STR0022},2) //"Vigência Inicial"###"A vigência inicial deve ser menor ou igual a vigência final."###"Ok"
				lRet := .F.
				TRBBHK->(dbCloseArea())
				Return .F.
			EndIf
			
			If !M->BHK_VIGINI == STOD(" / / ").And. REC <> nRecno
				If TRBBHK->BHK_CODINT == cCodInt .And. TRBBHK->BHK_CODGRU == cCodGru .And. TRBBHK->BHK_CODPAD == cCodPad .And.;
					TRBBHK->BHK_CODPSA == cCodPsa .And. 	M->BHK_VIGINI >= STOD(TRBBHK->BHK_VIGINI) .And.;
					M->BHK_VIGINI <= STOD(TRBBHK->BHK_VIGFIN) .And. ( nQTD == TRBBHK->BHK_QTD .AND.;
																	 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
																	 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
																	 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
					Aviso(STR0026,STR0027,{STR0022},2) //"Vigência Informada"###"Já existe um intervalo de data que compreende a data selecionada!"###"Ok"
					lRet := .F.
					TRBBHK->(dbCloseArea())
					Return .F.
				Endif
			Endif

			If !M->BHK_VIGINI == STOD(" / / ")
				If TRBBHK->BHK_CODINT == cCodInt .And. TRBBHK->BHK_CODGRU == cCodGru .And. TRBBHK->BHK_CODPAD == cCodPad .And.;
					TRBBHK->BHK_CODPSA == cCodPsa .And. REC <> nRecno .And. !Empty(TRBBHK->BHK_VIGINI) .And. Empty(TRBBHK->BHK_VIGFIN) .AND.;
						( nQTD == TRBBHK->BHK_QTD .AND.;
						 M->BHK_TIPO 	== TRBBHK->BHK_TIPO 	.AND.;
						 M->BHK_CODTAB	== TRBBHK->BHK_CODTAB   .AND.;
						 Iif(lFinAte, M->BHK_FINATE == TRBBHK->BHK_FINATE, .T.) )
					
					Aviso(STR0023,STR0024,{STR0022},2) //"Vigência em Aberto"###"Já existe uma Vigência em Aberto!"###"Ok"
					lRet := .F.
					TRBBHK->(dbCloseArea())
					Return .F.
				Endif
			Endif
			
			TRBBHK->(dbSkip())
		EndDo
	EndIf
EndIf

If Select("TRBBHK") > 0
	TRBBHK->( DbcloseArea())
EndIf

Return(lRet)       

/*
Funcao criada para verificar se este procedimento devera ser considerado para calculo de carencia no SIP
*/
Static Function ProcSIP(cCodPad,cCodPsa)
Local lRetorno		:= .F.
Local cQuery		:= ""
Default cCodPad	:= ""
Default cCodPsa	:= ""

cQuery := "SELECT R_E_C_N_O_ FROM " + RetSqlName("BR8") + " WHERE BR8_FILIAL = '" + xFilial("BR8") + "' "
cQuery += "AND BR8_CODPSA = '" + cCodPsa + "' AND BR8_CODPAD = '" + cCodPad + "' AND BR8_BENUTL = '1' AND D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRBP",.F.,.T.)

If TRBP->(Eof())
	lRetorno := .F.
Else
	lRetorno := .T.
EndIf

TRBP->(dbCloseArea())

Return lRetorno
/*/{Protheus.doc} PLJOBBG8

Job de atualização de coberturas no NIO apos uma alteração no PLS

@paramc cEmp		Empresa que iniciouo JOB
@paramc cFil		Filial que iniciouo JOB
@paramc cAlias		Nome da tabela que será atualizada no NIO
@paramc aCmpSIP		Lista dos campos que serao atualizados
@paramc nOpcx		Operacao que sera executada

@return lRet Retorna .T. Verdadeiro para atualizacao realizada com sucesso, senao retorna .F. Falso

@author timoteo.bega
@since 08/01/2016
/*/
Function PLJOBBG8(cEmp,cFil,cAlias,nOpcao,cCodPad,cCodPsa,cChvGru)
Default cAlias		:= ""
Default nOpcao		:= ""
Default cCodPad	:= ""
Default cCodPsa	:= ""
Default cChvGru	:= ""

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLJOBBG8",ARQUIVO_LOG)

RpcSetType(3)
RpcSetEnv(cEmp,cFil,,,'PLS')

PlsAtuMonitor(1,"PLJOBBG8")
PLBG8NIO(nOpcao,cCodPad,cCodPsa,cChvGru)

PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Fim PLJOBBG8",ARQUIVO_LOG)

Return .T.
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nQtdeReg		Quantidade de registros processados
@param cMsg			Mensagem informativa 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nTerminal,cMsg)
Default nTerminal	:= 0
Default cMsg		:= ""

	If nTerminal % 1 == 0

		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil