#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "ICEA130.CH"
#DEFINE _PICTURE		16

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130    ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ CADASTRO DE Sub-Processos                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef()

Local aRotina   := { {OemToAnsi(STR0002) ,"AXPESQUI"		,0 ,1},;   //Pesquisar
                       {OemToAnsi(STR0003) ,"ICEA130VIS"	,0 ,2},;   //Visualizar
                       {OemToAnsi(STR0004) ,"ICEA130INC"	,0 ,3},;   //Incluir
                       {OemToAnsi(STR0005) ,"ICEA130ALT"	,0 ,4},;   //Alterar
                       {OemToAnsi(STR0006) ,"ICEA130EXC"	,0 ,5} }   //Excluir

Return aRotina

Function ICEA130(aRotAuto,nOpc)

QA_TRAVAICE()
AjustaSx3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := OemtoAnsi(STR0001)    // Cadastro de Sub-Processo
Private cDelFunc  := ".T."                 // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString   := "IC4"                 // Alias de Trabalho

Private aMemos    := {{"IC4_CODOBJ","IC4_OBJETI"},{"IC4_CODFUN","IC4_FUNBAS"},{"IC4_CODFOR","IC4_FORMUL"}} // Array resp. pela gravacao dos campos memo

Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private l130Auto := ( aRotAuto <> NIL )
nOpc := iif(nOpc == Nil, 3, nOpc)

DbSelectArea(cString)
DbSetOrder(1)

If l130Auto
   MsRotAuto(nOpc,aRotAuto,cString)
Else                                                                                     
   mBrowse(6,1,22,75,cString)
EndIf   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130VIS ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Visualiza‡Æo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130VIS(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opção selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130VIS(cAlias,nReg,nOpc)

Local nOpcao := 0
Local aButtons:= {} 
Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"
Local lVisual := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao para Visualizacao do Documento anexo ao Ensaio		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntQDO
	Aadd(aButtons,{"VERNOTA",{||If(!lVisual,Help(" ",1,"QPNVIEWDOC"),QDOVIEW(,M->IC4_DOCTO,QA_UltRvDc(M->IC4_DOCTO,dDataBase,.f.,.f.)))},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
Else
	Aadd(aButtons,{"VERNOTA",{||aFluxo:=ICEA130QDO()},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
EndIf 

nOpcao := AxVisual(cAlias,nReg,nOpc,nil,nil,nil,nil,aButtons,nil,nil)

DbSelectarea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130INC ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Inclusao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130INC(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opção selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130INC(cAlias,nReg,nOpc)

Local nOpcao := 0
Local aFluxo := {}
Local aButtons:= {} 
Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao para Visualizacao do Documento anexo ao Ensaio		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntQDO
	Aadd(aButtons,{"VERNOTA",{||If(!Inclui,Help(" ",1,"QPNVIEWDOC"),QDOVIEW(,M->IC4_DOCTO,QA_UltRvDc(M->IC4_DOCTO,dDataBase,.f.,.f.)))},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
Else
//	Aadd(aButtons,{"VERNOTA",{||If(Empty(M->IC4_CODTP).OR.Empty(M->IC4_NOMDOC),Help(" ",1,"ICEA130FLW"),aFluxo:=ICEA130QDO())},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
	Aadd(aButtons,{"VERNOTA",{||aFluxo:=ICEA130QDO()},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
EndIf

If ( Type("l130Auto") == "U" ) .or. !l130Auto
    nOpcao := AxInclui(cAlias,nReg,nOpc,,,,,,,aButtons)      
//	nOpcao :=AxInclui( cAlias, nReg, nOpc)
Else
   nOpcao := AxIncluiAuto(cAlias,nil,nil,nil,nil,nil,nil,nil,nil,aButtons)
EndIf 
If lIntQDO .and. nOpcao == 1
	DbSelectArea("QDH")
	If DbSeek(xFilial("QDH")+IC4->IC4_DOCTO+IC4->IC4_RV)
		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)
	    Replace IC4_CODTP		With QDH->QDH_CODTP 
    	Replace IC4_TITULO		With QDH->QDH_TITULO
	    Replace IC4_NOMDOC		With QDH->QDH_NOMDOC
    	MsUnLock()
	EndIf		
Else
	If Len(aFluxo) > 0  	
		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)
	    Replace IC4_CODTP		With aFluxo[1]
    	Replace IC4_TITULO		With aFluxo[2]
	    Replace IC4_NOMDOC		With aFluxo[3]
    	MsUnLock()
	EndIf
EndIf	    
DbSelectarea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130ALT ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Alteracao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130ALT(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opção selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130ALT(cAlias,nReg,nOpc)

Local nOpcao := 0
Local aFluxo := {}
Local lRet   := .T.
Local aButtons:= {}
Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao para Visualizacao do Documento anexo ao Ensaio		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntQDO
	Aadd(aButtons,{"VERNOTA",{||If(!Altera,Help(" ",1,"QPNVIEWDOC"),QDOVIEW(,M->IC4_DOCTO,QA_UltRvDc(M->IC4_DOCTO,dDataBase,.f.,.f.)))},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
Else
//	Aadd(aButtons,{"VERNOTA",{||If(Empty(M->IC4_CODTP).OR.Empty(M->IC4_NOMDOC),Help(" ",1,"ICEA130FLW"),aFluxo:=ICEA130QDO())},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
	Aadd(aButtons,{"VERNOTA",{||aFluxo:=ICEA130QDO()},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
EndIf

// Verificar se este sub-processo já não possui respostas
//lRet := ICExVldOpc(nOpc,IC4->IC4_CODQT,nil)

If lRet
   nOpcao := AxAltera(cAlias,nReg,nOpc,nil,nil,nil,nil,nil,nil,nil,aButtons)

	If lIntQDO .and. nOpcao == 1
		DbSelectArea("QDH")
		If DbSeek(xFilial("QDH")+IC4->IC4_DOCTO+IC4->IC4_RV)
			DbSelectArea(cAlias)
			RecLock(cAlias,.F.)
		    Replace IC4_CODTP		With QDH->QDH_CODTP 
	    	Replace IC4_TITULO		With QDH->QDH_TITULO
		    Replace IC4_NOMDOC		With QDH->QDH_NOMDOC
    		MsUnLock()
		EndIf		
	Else
		If Len(aFluxo) > 0  	
			DbSelectArea(cAlias)
			RecLock(cAlias,.F.)
		    Replace IC4_CODTP	  		With aFluxo[1]
    		Replace IC4_TITULO			With aFluxo[2]
		    Replace IC4_NOMDOC		    With aFluxo[3]
    		MsUnLock()
		EndIf
	EndIf	    
EndIf   

DbSelectarea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130EXC ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Exclusao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130EXC(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opção selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130EXC(cAlias,nReg,nOpc)

Local lRet   := .T.
Local aButtons:= {} 
Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"
Local lExclui := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao para Visualizacao do Documento anexo ao Ensaio		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntQDO
	Aadd(aButtons,{"VERNOTA",{||If(!lExclui,Help(" ",1,"QPNVIEWDOC"),QDOVIEW(,M->IC4_DOCTO,QA_UltRvDc(M->IC4_DOCTO,dDataBase,.f.,.f.)))},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
Else
//	Aadd(aButtons,{"VERNOTA",{||If(Empty(IC4->IC4_CODTP).OR.Empty(M->IC4_NOMDOC),Help(" ",1,"ICEA130FLW"),aFluxo:=ICEA130QDO())},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
	Aadd(aButtons,{"VERNOTA",{||aFluxo:=ICEA130QDO()},STR0012,STR0013}) //"Visualizar o conteudo do Documento..." ### "Fluxo"
EndIf

// Verificar se este questionário já não possui respostas
//lRet := ICExVldOpc(nOpc,IC4->IC4_CODQT,nil,nil,nil,aButtons)

If lRet
	// Vou Verificar se ha perguntas para este sub-processo
	cSeekFil := xFilial("IC9") + IC6->IC6_CODQT + IC4->IC4_PROCES
	DbSelectArea("IC9")
	DbSetOrder(6) // FILIAL - PROCESSO - SUB-PROCESSO
	If DbSeek( cSeekFil )
	   MsgStop(STR0010) //"Impossível efetuar a exclusão, pois existem questões relacionadas ao Sub-Processo."
	Else
	   If MsgNoYes(STR0011) // "Confirma a exclusão do sub-processo ?")    
			//Apaga sub-processo
			DbSelectArea("IC4")
			If RecLock("IC4",.F.)
				DbDelete()
				MsUnLock()
			EndIf
	   EndIf
	EndIf
EndIf	
	
DbSelectarea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130PRO ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o sub-processo de associacao do grupo a um processo ³±±
±±³          ³ pertencente a uma pesquisa ativa.                          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130PRO()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA130 - SX3                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130PRO()

Local aArea 	:= GetArea() 
Local lRet  	:= .T. // Variavel para controle da existencia de Respostas
Local cSeekPai  := ""  // Variavel utilizada para o seek na tabela Pai, para otimizar o sub-processo
Local cSeekFil  := ""  // Variavel utilizada para o seek na tabela Filha, para otimizar o sub-processo

DbSelectArea("IC6")
DbSetOrder(3) // FILIAL - PESQUISA - PROCESSO
cSeekPai := xFilial("IC6") + M->IC4_CODQT
If DbSeek( cSeekPai )
   // Tentando localizar alguma resposta para a pesquisa
   cSeekFil := xFilial("ICC") + IC6->IC6_CODPQ
   DbSelectArea("ICC")
   DbSetOrder(2) // FILIAL - PESQUISA
   If DbSeek( cSeekFil )
	   DbSelectArea("ICD")
	   DbSetOrder(1) // FILIAL - PESQUISA
	   // Se não foram encontradas respostas para o processo e a Pesquisa estiver com o Status Ativa alertar o usuário
       If DbSeek( xFilial("ICD") + ICC->ICC_RESPPQ )
	  	   MsgStop(STR0007) // "Impossível vincular novos Grupos a este Questionário, pois já existem respostas cadastradas."
	  	   lRet := .F.
	   EndIf
   Else
      // Vou verificar se a Pesquisa encontra-se ativa para alertar o usuario
	  DbSelectArea("IC5")
	  DbSetOrder(1)
  	  If DbSeek( xFilial("IC5") + IC6->IC6_CODPQ )
  	      If IC5->IC5_STATUS == "1"  			// Se a pesquisa estiver Ativa
			 MsgStop(STR0008+chr(13)+chr(10)+; 	// "A Pesquisa a qual pertence este Grupo de Questionário encontra-se Ativa, porém sem respostas."
			 		 STR0009) 				    // "Faça a desativação da mesma antes de prosseguir com a operação."
			 lRet := .F.
		  EndIf
	  EndIf
   EndIf
EndIf   

RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA130QT  ³Autor  ³ Lucas                ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o Processo + Sub-Processo							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130QT()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA130 - SX3                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130QT()

Local aArea 	:= GetArea() 
Local lRet  	:= .T. // Variavel para controle da existencia de Respostas

If !Empty(M->IC4_CODQT) .AND. !Empty(M->IC4_PROCES)
	DbSelectArea("IC4")
	DbSetOrder(1)	  // FILIAL + PROCESSO + SUB-PROCESSO
	If DbSeek( xFilial("IC4")+M->IC4_CODQT+IC4_PROCES )
 	   Help("",1,"ICEA13001")
	   lRet := .F.
    EndIf
ElseIf !Empty(M->IC4_CODQT) .AND. Empty(M->IC4_PROCES)    
	DbSelectArea("IC6")
	DbSetOrder(3)	  // FILIAL + PROCESSO
	If !DbSeek( xFilial("IC6")+M->IC4_CODQT )
 	   Help("",1,"ICEA13002")
	   lRet := .F.
    EndIf
EndIf   
RestArea(aArea)
Return(lRet)
                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEA130QDO ³ Autor ³ Lucas               ³ Data ³ 14/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o sub-processo de associacao do grupo a um processo ³±±
±±³          ³ pertencente a uma pesquisa ativa.                          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA130QDO()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA130 - SX3                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA130QDO()

Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"
Local oDlgFlow
Local oComboFlow
Local oTitleFlow
Local oNameFlow
Local oFolder
Local cTitleFlow := CriaVar("IC4_TITULO")
Local cNameFlow := CriaVar("IC4_NOMDOC")
Local aComboFlow := {"Aplicativo WordPad MFC",;			//"Aplicativo WordPad MFC"
					 "Bloco de Notas",;	        		//"Bloco de Notas"
					 "Microsoft Office Power Point",;	//"Microsoft Office Power Point"
					 "Microsoft Office Word",;			//"Microsoft Office Word"
					 "Microsoft Visio",;				//"Microsoft Visio"
					 "Outros"}                          //"Outros"...
					 
Local cComboFlow := aComboFlow[1]
Local aPathFile  := QDOPATH()
Local cPathDocs  := aPathFile[1]		// Diretorio que contem os arquivos documentos
Local cPathMods  := aPathFile[2]		// Diretorio que contem os arquivos modelos
Local cPathTrms  := aPathFile[3]		// Diertorio que contem os arquivos temporarios		
Local aFluxo := {}            
Local nPosCBox := 0

//Local oOpc1 := LoadBitMap(GetResources(), "PARAMETROS")
///Local oOpc2 := LoadBitMap(GetResources(), "MSVISIO")

//oOpc1:cCaption	:= PADR(OemToAnsi("Microsoft Visio"),28)	

//aComboFlow[5] :=  oOpc1

Private aUsrMat := QA_USUARIO()
Private cMatFil := aUsrMat[2]
Private cMatCod := aUsrMat[3]
Private cMatDep := aUsrMat[4]
Private lSolicitacao:= .F.
Private cCadastro   := OemToAnsi( "Cadastro de Documentos" )

If ! lIntQDO	// Sem integracao com controle de documentos

	If ! Inclui
    	cComboFlow := aComboFlow[Val(Iif(Empty(M->IC4_CODTP),"01",M->IC4_CODTP))]
      	cTitleFlow := IC4->IC4_TITULO
      	cNameFlow  := IC4->IC4_NOMDOC
    EndIf   
      
	DEFINE MSDIALOG oDlgFlow FROM 100,000 TO 340,633 STYLE nOr(DS_MODALFRAME,WS_POPUP,WS_CAPTION) TITLE cCadastro+" - "+"Fluxos" PIXEL

		@ 015,000 FOLDER oFolder PROMPTS OemToAnsi("Fluxos") SIZE 317,100 OF oDlgFlow PIXEL // "Fluxos" 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botoes definidos apenas para o folder nao perder o Foco na troca de Folders     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE SBUTTON FROM 5000,5000 TYPE 6 ACTION .T. ENABLE OF oFolder:aDialogs[1] // botao oculto Folder 1

		//oFolder:bChange := {|| IF(QDO050ChFo(oFolder:nOption,lDuplDoc),"",oFolder:nOption:=1) } 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos, Tipo do Documento, Titulo e Nome do Arquivo... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        @ 005,002 SAY "Tipo do Documento"	OF oFolder:aDialogs[1] PIXEL SIZE 80,09 COLOR CLR_HBLUE
		@ 005,060 COMBOBOX oComboFlow	VAR cComboFlow ITEMS aComboFlow;
							SIZE 90, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE ICECboxOk() WHEN .T.
        
		@ 017,002 SAY "Titulo do Documento" OF oFolder:aDialogs[1] PIXEL SIZE 80,09 COLOR CLR_HBLUE
		@ 017,060 MSGET oTitleFlow		VAR cTitleFlow OF oFolder:aDialogs[1] PIXEL SIZE 105,09		VALID NaoVazio(cTitleFlow)
        
       	@ 029,002 SAY "Nome do Arquivo" OF oFolder:aDialogs[1] PIXEL SIZE 80,09 COLOR CLR_HBLUE
		@ 029,060 MSGET oNameFlow		VAR cNameFlow PICT "@!" OF oFolder:aDialogs[1] PIXEL SIZE 105,09	VALID NaoVazio(cNameFlow)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre Documentos (Fluxo)...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 100,020 BTNBMP oFlowButtom	 RESOURCE "PARAMETROS" SIZE 172,24 OF oFolder:aDialogs[1] PIXEL ;
						 ACTION ICExCallFlw(cPathTrms,cPathDocs,cNameFlow,cComboFlow)

		oFlowButtom:cCaption:= PADR(OemToAnsi("Fluxo"),20)	// "Fluxo"
		oFlowButtom:cToolTip:= OemToAnsi("Digite/Visualize o conteudo do Documento...")

		@ 118,010 SAY OemToAnsi("Clicando sobre o botao, abrira o documento") OF oFolder:aDialogs[1] PIXEL // "Selecione a op‡„o clicando sobre os botoes"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativando a Tela                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlgFlow ON INIT EnchoiceBar(oDlgFlow,{||nOpcA := 1,;
		If(ICEEnchoOk(),oDlgFlow:End(),nOpcA:=0)},{||oDlgFlow:End()})
    
    nPosCbox := Ascan(aComboFlow,cComboFlow)
    AADD(aFluxo,StrZero(nPosCbox,1))
    AADD(aFluxo,cTitleFlow)
    AADD(aFluxo,cNameFlow)
EndIf
Return(aFluxo)            

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3  ³Autor  ³ Sergio S. Fuzinaka   ³ Data ³ 14/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta SX3                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx3()

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("IC4_FCS")
	If SX3->X3_VALID <> "ExistCpo('IC3',M->IC4_FCS,1)"
		RecLock("SX3",.F.)
		X3_VALID := "ExistCpo('IC3',M->IC4_FCS,1)"
		MsUnlock()
	Endif
Endif

RestArea(aAreaSX3)
RestArea(aArea)

Return Nil
