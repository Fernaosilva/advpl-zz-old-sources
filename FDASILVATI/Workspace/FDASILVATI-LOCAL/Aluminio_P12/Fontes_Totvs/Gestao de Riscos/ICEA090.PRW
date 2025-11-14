#INCLUDE "PROTHEUS.CH"
#INCLUDE "ICEA090.CH"
//#INCLUDE "GPRDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEA090   ³ Autor ³ Lucas                | Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ CADASTRO DE PESQUISAS                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                                 
Static Function MenuDef()

Local  aRotina   := {  {STR0006 ,"AXPESQUI" 	,0 ,1 },; //Pesquisar
						{STR0007 ,"ICEA090VIS"	,0 ,2 },; //Visualizar
						{STR0008 ,"ICEA090INC"	,0 ,3 },; //Incluir
						{STR0009 ,"ICEA090ALT"	,0 ,4 },; //Alterar
						{STR0010 ,"ICEA090EXC"	,0 ,5 },; //Excluir
						{STR0032 ,"ICEA090Cop"	,0 ,6 },; //Copiar
						{STR0023 ,"ICEA090LEG"	,0 ,7,,.F. } } //Legenda

Return aRotina

Function ICEA090(aRotAuto,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adicionando as Cores como Semáforo para ver Inativação              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores 	  := {	{'IC5_STATUS == "1" .AND. IC5_DTATE >= dDataBase'   , "BR_VERDE" },;
						{'IC5_STATUS == "2" .AND. IC5_DTATE >= dDataBase'   , "BR_VERMELHO"	},;
						{'IC5_DTATE < dDataBase'  							 , "BR_PRETO"	}   }
						

QA_TRAVAICE()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0001    	// Cadastro de Pesquisas
Private cDelFunc  := ".T."      	// Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cString   := "IC5"      	// Alias de Trabalho

Private aMemos    := {{"IC5_CODLST","IC5_LISTA"},{"IC5_CODOBJ","IC5_OBJETI"}} // Array resp. pela gravacao dos campos memo

Private aRotina := MenuDef()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private l010Auto := ( aRotAuto <> NIL )

AjustaSx3()
AjustaSxB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetuar Selects para que os arquivos sejam criados.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC4")
DbSelectArea("IC5")
DbSelectArea("IC6")
DbSelectArea("IC7")
DbSelectArea("IC8")
DbSelectArea("IC9")
DbSelectArea("ICA")
DbSelectArea("ICB")
DbSelectArea("ICC")
DbSelectArea("ICD")
DbSelectArea("ICG")
DbSelectArea("ICQ")
DbSelectArea("ICP")
DbSelectArea("ICR")
DbSelectArea("ICS")
DbSelectArea("ICT")
DbSelectArea("ICU")

nOpc := IIF(nOpc == NIL, 3, nOpc)

DbSelectArea(cString)
DbSetOrder(1)

If l010Auto
	MsRotAuto(nOpc,aRotAuto,cString)
Else
	mBrowse(6,1,22,75,cString,,,,,,aCores)
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090VIS ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Visualiza‡ao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090VIS(ExpC1,ExpN1,ExpN2)                              ³±±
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
Function ICEA090VIS(cAlias,nReg,nOpc)

AxVisual(cAlias,nReg,nOpc,NIL,NIL,NIL,NIL,NIL,NIL,NIL)

DbSelectarea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090INC ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Inclusao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090INC(ExpC1,ExpN1,ExpN2)                              ³±±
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
Function ICEA090INC(cAlias,nReg,nOpc)

// Inserindo o Botao com a opcao de contrutor de filtros
Local aButtons  := {}
//Local cFiltro   := ""
Local nOpcao    := 0
Local nI := 0

Private aArrayICE := {}

//AAdd(aButtons,{"FILTRO", { || ICEA090FIL(@cfiltro) } , STR0002 } ) // "Construtor Filtros"

If ( Type("l010Auto") == "U" ) .OR. !l010Auto
	nOpcao := AxInclui(cAlias,nReg,nOpc,NIL,NIL,NIL,NIL,NIL,NIL,aButtons)
Else
	nOpcao := AxIncluiAuto(cAlias,NIL,NIL,NIL,NIL)
Endif

If nOpcao == 1 
    For nI := 1 To Len(aArrayICE)
 
   		If aArrayICE[nI][Len(aArrayICE[nI])]
    		If DbSeek(xFilial("ICE")+IC5->IC5_CODPQ+aArrayICE[nI][1]+aArrayICE[nI][2]+aArrayICE[nI][3])
    			RecLock("ICE",.F.)
    			DbDelete()
    			MsUnLock()
    		EndIf
    	Else		
    			
	      	If !Empty(aArrayICE[nI][4]) .and. !Empty(aArrayICE[nI][6]) .or. aArrayICE[nI][4] == "TODOS(*)"
		    	DbSelectArea("ICE")
    			If ! DbSeek(xFilial("ICE")+IC5->IC5_CODPQ+aArrayICE[nI][1]+aArrayICE[nI][2]+aArrayICE[nI][3])
    				RecLock("ICE",.T.)
		    	Else 
    				RecLock("ICE",.F.)
    			EndIf
	    		Replace ICE_FILIAL	With xFilial("ICE")
	    		Replace ICE_CODPQ	With IC5->IC5_CODPQ
    			Replace ICE_SEQFLD	With aArrayICE[nI][1]
	    		Replace ICE_ARQUIVO	With aArrayICE[nI][2]
    			Replace ICE_SEQUEN	With aArrayICE[nI][3]
	    		Replace ICE_CAMPO	With aArrayICE[nI][4]
		    	Replace ICE_OPER1	With aArrayICE[nI][5]
    			Replace ICE_CONT1	With aArrayICE[nI][6]
    			Replace ICE_CONT2	With aArrayICE[nI][7]
		    	MsUnLock()
		    EndIf
		EndIf    	
    Next nI
EndIf 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar perguntas automaticamente...                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IC5->IC5_STATUS == "1" .AND. nOpcao == 1
	ICEXAfill(IC5->IC5_GESTAO)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processar regra e enviar email para Destinatarios...        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IC5->IC5_STATUS == "1" .AND. IC5->IC5_MIDIA == "2"
	ICEWF090() 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o cabeçalho das respostas                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IC5->IC5_STATUS == "1" .AND. IC5->IC5_MIDIA == "1"  .AND. nOpcao == 1
	ICEA110ICC()
EndIf

DbSelectarea(cAlias)
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090ALT ³ Autor ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Alteracao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090ALT(ExpC1,ExpN1,ExpN2)                              ³±±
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
Function ICEA090ALT(cAlias,nReg,nOpc)

Local aButtons  := {}		// Array com os Botoes da Toolbar
Local cFiltro   := ""		// Filtro do botao de Construtor de Filtros
Local nOpcao    := 0		// Retorno da opcao de Confirmacao da alteracao	
Local nI := 0
Local lAppend   := .F.

Private aArrayICE := {}

//AAdd(aButtons,{"FILTRO", { || ICEA090FIL(@cfiltro) } , STR0002 } ) // "Construtor Filtros"

nOpcao := AxAltera(cAlias,nReg,nOpc,NIL,NIL,NIL,NIL,NIL,NIL,NIL,aButtons)

If nOpcao == 1 
    For nI := 1 To Len(aArrayICE)
 
   		If aArrayICE[nI][Len(aArrayICE[nI])]
    		If DbSeek(xFilial("ICE")+IC5->IC5_CODPQ+aArrayICE[nI][1]+aArrayICE[nI][2]+aArrayICE[nI][3])
    			RecLock("ICE",.F.)
    			DbDelete()
    			MsUnLock()
    		EndIf
    	Else		
    			
	      	If !Empty(aArrayICE[nI][4]) .and. !Empty(aArrayICE[nI][6]) .or.;
				aArrayICE[nI][4] == "TODOS(*)"
		    	DbSelectArea("ICE")
    			If ! DbSeek(xFilial("ICE")+IC5->IC5_CODPQ+aArrayICE[nI][1]+aArrayICE[nI][2]+aArrayICE[nI][3])
    				lAppend := .T.
		    	Else 
    				lAppend := .F.
    			EndIf
    			RecLock("ICE",lAppend)
	    		Replace ICE_FILIAL	With xFilial("ICE")
	    		Replace ICE_CODPQ	With IC5->IC5_CODPQ
    			Replace ICE_SEQFLD	With aArrayICE[nI][1]
	    		Replace ICE_ARQUIVO	With aArrayICE[nI][2]
    			Replace ICE_SEQUEN	With aArrayICE[nI][3]
	    		Replace ICE_CAMPO	With aArrayICE[nI][4]
		    	Replace ICE_OPER1	With aArrayICE[nI][5]
    			Replace ICE_CONT1	With aArrayICE[nI][6]
    			Replace ICE_CONT2	With aArrayICE[nI][7]
		    	MsUnLock()
		    EndIf
		EndIf    	
    Next nI
EndIf 	

If IC5->IC5_STATUS == "1" .AND. ICEXHaGestao(IC5->IC5_GESTAO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carregar perguntas automaticamente...                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ICEXAfill(IC5->IC5_GESTAO)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processar regra e enviar email para Destinatarios...        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If IC5->IC5_MIDIA == "2"
		MsgRun(OemtoAnsi(STR0033),"",{|| ICEWF090()})   //   "Enviando e-mails aos destinatarios da pesquisa..."
	EndIf
EndIf      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o cabeçalho das respostas                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IC5->IC5_STATUS == "1" .AND. IC5->IC5_MIDIA == "1" .and. nOpcao != 3
		ICEA110ICC()
EndIf

DbSelectarea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090EXC ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Exclusao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090EXC(ExpC1,ExpN1,ExpN2)                              ³±±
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
Function ICEA090EXC(cAlias,nReg,nOpc)
Local lRet := .T.

// Verificar se este questionario ja nao possui respostas
lRet := ICExVldOpc(nOpc,NIL,IC5->IC5_CODPQ)

If lRet
	// So posso Excluir se a Pesquisa estiver Inativa
	If VAL(IC5->IC5_STATUS) != 2
		MsgStop(STR0015) // "A exclusao não podera ser efetuada, pois esta pesquisa encontra-se ativa"
	Else
		If MsgNoYes(STR0016) // "Deseja realmente efetuar o processo de exclusão da pesquisa e toda sua hierarquia ?"
			Processa({ || ICEA090LIM(cAlias,nReg,nOpc) })
		Endif
	Endif
Endif

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090LIM ³Autor  ³ Lucas                ³ Data ³ 17/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Limpeza da Base de Pesquisa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090LIM(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opção selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090LIM(cAlias,nReg,nOpc)

Local nTotQt    := 0   // Conta o numero de questionarios para movimentar a Regua

// Conta os registros para o processamento da regua
DbSelectArea("IC6")
DbSetOrder(1) 
If DbSeek(xFilial("IC6") + IC5->IC5_CODPQ) //FILIAL + PESQUISA
	While !Eof() .AND. (IC6->IC6_FILIAL + IC6->IC6_CODPQ == xFilial("IC6") + IC5->IC5_CODPQ) //PESQUISA
		nTotQt ++
		DbSkip()
	End
Endif

// Existem Questionarios para essa pesquisa
If  nTotQt > 0
	
	BEGIN TRANSACTION
		
		// Controle de Regua para exibicao
		ProcRegua(nTotQt)
		
		// Passa por todos os Questionarios para apagar os Relacionados a Esta Pesquisa

		DbSelectArea("IC6")
		DbSetOrder(1) // FILIAL + PESQUISA
		DbSeek( xFilial("IC6") + IC5->IC5_CODPQ )
		While  !Eof() .AND. (IC6->IC6_FILIAL + IC6->IC6_CODPQ == xFilial("IC6") + IC5->IC5_CODPQ)
			
			// Apaga Cabecalho das Respostas
			DbSelectArea("ICC") 
			DbSetOrder(2)  // FILIAL + PESQUISA
			If DbSeek( xFilial("ICC") + IC5->IC5_CODPQ )
				While  !Eof() .AND. (ICC->ICC_FILIAL + ICC->ICC_CODPQ == xFilial("ICC") + IC5->IC5_CODPQ)
					If RecLock("ICC")
						DbDelete()
						MsUnlock()
					Endif
					ICC->(DbSkip())
				End
			Endif
			
			// Apaga as Alternativas
			DbSelectArea("ICA") 
			DbSetOrder(1) 
			If DbSeek( xFilial("ICA") + IC6->IC6_CODQT ) // FILIAL + QUESTIONARIO
				While  !Eof() .AND. (ICA->ICA_FILIAL + ICA->ICA_CODQT == xFilial("ICA") + IC6->IC6_CODQT)
					If RecLock("ICA")
						DbDelete()
						MsUnlock()
					Endif
					ICA->(DbSkip())
				End
			Endif
			
			// Apaga as Colunas das Alternativas (Controle de Alternativa com Colunas)
			DbSelectArea("ICB")
			DbSetOrder(1) // FILIAL - QUESTIONARIO
			If DbSeek( xFilial("ICB") + IC6->IC6_CODQT )
				While  !Eof() .AND. (ICB->ICB_FILIAL + ICB->ICB_CODQT == xFilial("ICB") + IC6->IC6_CODQT)
					If RecLock("ICB")
						DbDelete()
						MsUnlock()
					Endif
					ICB->(DbSkip())
				End
			Endif
			
			// Vou Apagar os Subgrupos dos Questionarios
			DbSelectArea("IC8") 
			DbSetOrder(1) // FILIAL - QUESTIONARIO
			If DbSeek( xFilial("IC8") + IC6->IC6_CODQT )
				While  !Eof() .AND. (IC8->IC8_FILIAL + IC8->IC8_CODQT == xFilial("IC8") + IC6->IC6_CODQT)
					If RecLock("IC8")
						DbDelete()
						MsUnlock()
					Endif
					IC8->(DbSkip())
				End
			Endif
			
			// Apaga os Grupos dos Questionários
			DbSelectArea("IC7")
			DbSetOrder(1) // FILIAL - QUESTIONARIO - GRUPO
			If DbSeek( xFilial("IC7") + IC6->IC6_CODQT )
				While  !Eof() .AND. (IC7->IC7_FILIAL + IC7->IC7_CODQT == xFilial("IC7") + IC6->IC6_CODQT)
					If RecLock("IC7")
						DbDelete()
						MsUnlock()
					Endif
					IC7->(DbSkip())
				End
			Endif
			
			// Apaga as Questoes
			DbSelectArea("IC9")
			DbSetOrder(1) // FILIAL - QUESTIONARIO - QUESTAO
			If DbSeek( xFilial("IC9") + IC6->IC6_CODQT )
				While  !Eof() .AND. (IC9->IC9_FILIAL + IC9->IC9_CODQT == xFilial("IC9") + IC6->IC6_CODQT)
					If RecLock("IC9")
						DbDelete()
						MsUnlock()
					Endif
					IC9->(DbSkip())
				End
			Endif

			// Apaga os Processos (Objetivo de Controle)
			DbSelectArea("IC4")
			DbSetOrder(1) // FILIAL - QUESTIONARIO - PROCESSO
			If DbSeek( xFilial("IC4") + IC4->IC4_CODQT )
				While  !Eof() .AND. (IC4->IC4_FILIAL + IC4->IC4_CODQT == xFilial("IC4") + IC6->IC6_CODQT)
					If RecLock("IC4")
						DbDelete()
						MsUnlock()
					Endif
					IC4->(DbSkip())
				End
			Endif
			
			// Apaga o proprio Questionario onde esta posicionado
			DbSelectArea("IC6")
			If RecLock("IC6")
				DbDelete()
				MsUnlock()
			Endif
			
			// Movimentando a Barra
			IncProc(STR0022) // "Aguarde... Excluindo a pesquisa e toda sua hierarquia..."
			
			IC6->(DbSkip())
			
		End
		
		// Apos ter apagado os Questionarios e toda a hierarquia vou apagar a Pesquisa
		DbSelectArea("IC5")
		If RecLock("IC5")
			DbDelete()
			MsUnlock()
		Endif
		
	END TRANSACTION
	
Else

	BEGIN TRANSACTION
		// Apaga a Pesquisa
		DbSelectArea("IC5")
		If RecLock("IC5")
			DbDelete()
			MsUnlock()
		Endif
		
	END TRANSACTION
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090VLD ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa criado para validacao dos campos do SX3           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090VLD(cTipo)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo - "H"ora ou "D"ata                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090VLD(cTipo)

Local lRet    := .T.
Local cCampo  := Readvar()

If !Vazio(&cCampo)
	If Upper(cTipo) == 'H'
		If AtVldHora(&cCampo) // A Hora e Valida
			// Verifica se a hora inicial é maior que a final
			If (cCampo == 'M->IC5_INICIO' .AND. !Empty(M->IC5_FINAL)) .OR. cCampo == 'M->IC5_FINAL'
				If Empty(AtTotHora(dDataBase,M->IC5_INICIO,dDataBase,M->IC5_FINAL,"99:99"))
					MsgStop(OemToAnsi(STR0012)) //CH-  "Intervalo de horas inválido. Verifique a hora inicial e final."
					lRet := .F.
				Endif
			Endif
		Endif
	ElseIf upper(cTipo) == 'D'
		If (cCampo == 'M->IC5_DTDE' .AND. !Empty(M->IC5_DTATE)) .OR. cCampo == 'M->IC5_DTATE'
			If !empty(M->IC5_DTATE)
				If M->IC5_DTDE > M->IC5_DTATE
					MsgStop(OemToAnsi(STR0013)) //CH-  "Período de datas inválido. Verifique a data inicial e final."
					lRet := .F.
				Endif
			Endif
		Endif
	Endif
Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090STA ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa criado para validacao dos campos do SX3           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090STA()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA090 - SX3                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090STA()
Local lRet := .F.

If M->IC5_STATUS == "2"
	Processa({ || lRet := ICEA090HIS() })
Else
	lRet := .T.
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090HIS ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o historico da Pesquisa                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090HIS()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090HIS()

Local lRet      := .T. // Retorno da Função
Local cSeekFil  := ""  // Variavel utilizada para o seek na tabela Filha, para otimizar o processo
Local cSeekPai  := ""  // Variavel utilizada para o seek na tabela Pai, para otimizar o processo
Local nTotQt    := 0   // Contador de Questionários
Local nTotQst   := 0   // Contador de Questoes para exibição da Mensagem
Local cString   := ""  // Mensagem a ser exibida ao usuário

// Vou contar os registros para o processamento da regua
DbSelectArea("IC6")
DbSetOrder(1) // FILIAL - PESQUISA - QUESTIONARIO
cSeekPai := xFilial("IC6") + M->IC5_CODPQ
If DbSeek( cSeekPai )
	While  !Eof() .AND. IC6->IC6_FILIAL + IC6->IC6_CODPQ == cSeekPai
		nTotQt := nTotQt + 1
		DbSkip()
	End
Endif

// Controle de Regua para exibicao
ProcRegua(nTotQt)

If nTotQt > 0
	
	DbSelectArea("IC6")
	DbSetOrder(1) // FILIAL - PESQUISA - QUESTIONARIO
	DbSeek( cSeekPai )
	While  !Eof() .AND. IC6->IC6_FILIAL + IC6->IC6_CODPQ == cSeekPai
		
		// Verificando a Existência de Questões
		cSeekFil := xFilial("IC9") + IC6->IC6_CODQT
		DbSelectArea("IC9")
		DbSetOrder(1) // FILIAL - QUESTIONARIO - QUESTAO
		If DbSeek( cSeekFil )
			While  !Eof() .AND. IC9->IC9_FILIAL + IC9->IC9_CODQT == cSeekFil
				nTotQst := nTotQst + 1
				DbSkip()
			End
		Endif
		
		IC6->(DbSkip())
		
		IncProc(STR0021) // "Verificando dados da Pesquisa"
		
	End
	
	cString := STR0017 + ; // "Foram encontradas atreladas à pesquisa as seguintes informações: "
	chr(13)+chr(10)+ ;
	chr(13)+chr(10)+ ;
	Alltrim(Str(nTotQt)) +;
	Space(02) +;
	STR0018 +; // "Questionário(os)"
	chr(13)+chr(10)
	
	If nTotQst > 0
		cString := cString + Alltrim(Str(nTotQst)) + Space(02) + STR0019 +chr(13)+chr(10) // Questão(ões)
	Endif
	
Endif

// Alertar o usuário qto ao número de informações vinculadas a Pesquisa
If !Empty(cString)
	MsgInfo(cString)
Endif

lRet := MsgNoYes(STR0014) // "Confirma a inativação da pesquisa ?"

// Vou Gravar da data da última desativação
If lRet
	M->IC5_DATINA := dtoc(dDatabase) + " " + Substr(Time(),1,5)
Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA090LEG ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a Legenda das Pesquisas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090LEG()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090LEG()

Local aLegenda := {	{"BR_VERMELHO",STR0035},; 	//"Bloqueio a Modificacoes" 
{"BR_VERDE",	STR0028},;	//"Liberada a modificacoes"
{"BR_PRETO",	STR0029}} 	//"Vencida"

BrwLegenda(STR0030,STR0023,aLegenda) //"Pesquisas"###"Legenda"

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±ºFuncao   ³ICEA090Cop³Autor  ³Lucas                  ³ Data ³05.12.2003º±±
±±ÌÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºDesc.    ³Faz a chamada ao procedimento de duplicação de pesquisas... º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno  ³Logico.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro³EXPC1: Alias proveniente da MBrowse                         º±±
±±º         ³EXPN2: Registro posicionado na MBrowse                      º±±
±±º         ³EXPN3: Opcao de Menu Selecionada.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ ICEA090                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090Cop(cAlias, nReg, nOpc)

If MsgNoYes(STR0031) // "Deseja realmente efetuar a cópia da pesquisa e toda sua hierarquia ?"
	Processa({ || ICEA090Dup(cAlias,nReg,nOpc) })
Endif

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±ºFuncao   ³ICEA090Dup³Autor  ³Lucas                  ³ Data ³05.12.2003º±±
±±ÌÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºDesc.    ³Permite a copia da pesquisa e toda a sua estrutura hierárquiº±±
±±º         ³ca, questionarios, questoes, grupos, subgrupos ...          º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno  ³Logico.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro³EXPC1: Alias proveniente da MBrowse                         º±±
±±º         ³EXPN2: Registro posicionado na MBrowse                      º±±
±±º         ³EXPN3: Opcao de Menu Selecionada.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ ICEA090                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA090Dup(cAlias, nReg, nOpc)

Local cCodPq     := ""					// Codigo da Pesquisa
Local cCodPqNew  := ""					// Novo código da pesquisa
Local cCodQt     := ""					// Codigo do Questionário
Local cCodQtNew  := ""					// Novo código do questionário
Local cCodQst    := ""					// Codigo da Questao
Local cCodGrpNew := ""                  // Novo codigo do grupo
Local cCodSubNew := ""                  // Novo codigo do subgrupo
Local cSeek		 := ""  				// Variavel utilizada para o seek nas tabelas Filhas, para otimizar o processo
Local cSeekFil   := ""  				// Variavel utilizada para o seek na tabela Filha, para otimizar o processo
Local cSeekPai   := ""  				// Variavel utilizada para o seek na tabela Pai, para otimizar o processo
Local nTotQt     := 0   				// Conta o número de questionarios para movimentar a Régua
Local nCampo     := 0					// Campo para FieldPut
Local nRecord    := 0					// Controle
Local aCampos    := Array(1,FCount())	// Array com campos para copia
Local aGrupos    := {}                  // Array com os dados dos grupos antigos e novos
Local aSubGrp    := {}                  // Array com os dados dos SubGrupos antigos e novos
Local lRet       := .F.					// Retorno da funcao
Local nRecKD     := 0                  	// Posicão na tabela dos questionarios
Local nRecKG     := 0                  	// Posicão na tabela das questões      
Local nSaveSX8	 := GetSX8Len()

DbSelectarea(cAlias)
If Eof()
	HELP("",1,"ARQVAZIO")
	lRet := .F.
Else
	// Salvando Codigo da Pesquisa de Trabalho a ser copiada
	cCodPq := IC5->IC5_CODPQ
	
	// Vou contar os registros para o processamento da regua
	DbSelectArea("IC6")
	DbSetOrder(1) // FILIAL - PESQUISA - QUESTIONARIO
	cSeekPai := xFilial("IC6") + cCodPq
	If DbSeek( cSeekPai )
		While  !Eof() .AND. IC6->IC6_FILIAL + IC6->IC6_CODPQ == cSeekPai
			nTotQt := nTotQt + 1
			DbSkip()
		End
	Endif
	
	BEGIN TRANSACTION
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Copia o IC5 - Pesquisa  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("IC5")
		
		aCampos := Array(1,FCount())
		For nCampo := 1 To FCount()
			aCampos[1,nCampo]:= FieldGet(nCampo)
		Next nCampo
		
		RecLock("IC5",.T.)
		
		For nCampo:=1 To FCount()
			If (Field(nCampo) == "IC5_CODPQ")
				cCodPqNew := GetSxeNum("IC5","IC5_CODPQ")
				FieldPut(nCampo,cCodPqNew)
				ConfirmSx8()
			ElseIf (Field(nCampo) == "IC5_STATUS")
				FieldPut(nCampo,"2") // Vou efetuar a cópia como Inativa
			ElseIf (Field(nCampo) == "IC5_DATINA")
				FieldPut(nCampo,space(01)) // Data de Inativação
			Else
				FieldPut(nCampo,aCampos[1,nCampo])
			Endif
		Next nCampo
		
		MsUnLock()
		DbCommit()
		
		If nTotQt > 0
			
			// Controle de Regua para exibicao
			ProcRegua(nTotQt)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Copia o IC6 - Questionarios |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			// Vou localizar os questionarios da pesquisa antiga
			cSeekPai := xFilial("IC6") + cCodPq
			
			DbSelectArea("IC6")
			DbSetOrder(1) // FILIAL - PESQUISA - QUESTIONARIO
			DbSeek( cSeekPai )
			While  !Eof() .AND. IC6->IC6_FILIAL + IC6->IC6_CODPQ == cSeekPai
				
				// Salvando codigo do questionario a ser copiado
				cCodQt := IC6->IC6_CODQT
				// Sanvando o Registro Anterior, para voltar a este qdo eu gravar o novo
				nRecKD := Recno()
				
				aCampos := Array(1,FCount())
				For nCampo := 1 To FCount()
					aCampos[1,nCampo] := FieldGet(nCampo)
				Next nCampo
				
				lAchou := .F.
				cCodQtNew := GetSxeNum("IC6","IC6_CODQT",,2)
				dbSelectArea("IC6")
				dbSetOrder(3)                         
				If dbSeek(xFilial("IC6")+cCodQtNew)
					lAchou :=.T.
					While lAchou
						lAchou := .F.
	   					While ( GetSX8Len() > nSaveSx8 )
							ConfirmSX8()
						EndDo
		
						cCodQtNew := GetSxeNum("IC6","IC6_CODQT",,2)
						dbSelectArea("IC6")
						dbSetOrder(3)
				
						If dbSeek(xFilial("IC6")+cCodQtNew)
							lAchou :=.T.
	                    EndIf
					EndDo
	            EndIf
				While ( GetSX8Len() > nSaveSx8 )
					ConfirmSX8()
				EndDo

				RecLock("IC6",.T.)
				
				For nCampo:= 1 To FCount()
					If (Field(nCampo) == "IC6_CODPQ")
						FieldPut(nCampo,cCodPqNew)
					ElseIf (Field(nCampo) == "IC6_CODQT")
						FieldPut(nCampo,cCodQtNew)
					Else
						FieldPut(nCampo,aCampos[1,nCampo])
					Endif
				Next nCampo
				
				MsUnLock()
				DbCommit()   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Copia o IC4 - Sub-Processos |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cSeek := xFilial("IC4") + cCodQt
				
				DbSelectArea("IC4")
				DbSetOrder(1) // FILIAL + PROCESSO + SUB-PROCESSO
				If DbSeek( cSeek )
					aCampos := {}
					While !Eof() .AND. ( IC4->IC4_FILIAL + IC4->IC4_CODQT == cSeek )
						Aadd(aCampos,Array(FCount()))
						For nCampo := 1 To FCount()
							aCampos[Len(aCampos),nCampo]:= FieldGet(nCampo)
						Next nCampo
						DbSkip()
					End  
					For nRecord:=1 To Len(aCampos)
						RecLock("IC4",.T.)
						For nCampo:= 1 To FCount()
							If (Field(nCampo) == "IC4_CODQT")
								FieldPut(nCampo,cCodQtNew)
							Else
								FieldPut(nCampo,aCampos[nRecord,nCampo])
							Endif
						Next nCampo
						MsUnLock()
						DbCommit()
					Next nRecord					
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Copia o IC7 - Grupos        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cSeek := xFilial("IC7") + cCodQt
				
				aCampos := {}
				aGrupos := {}
				
				DbSelectArea("IC7")
				DbSetOrder(1) // FILIAL + QUESTIONARIO + GRUPO
				If DbSeek( cSeek )
					While !Eof() .AND. ( IC7->IC7_FILIAL + IC7->IC7_CODQT == cSeek )
						Aadd(aCampos,Array(FCount()))
						For nCampo := 1 To FCount()
							aCampos[Len(aCampos),nCampo]:= FieldGet(nCampo)
						Next nCampo
						DbSkip()
					End
					For nRecord:=1 To Len(aCampos)
						RecLock("IC7",.T.)
						For nCampo:= 1 To FCount()
							If (Field(nCampo) == "IC7_CODQT")
								FieldPut(nCampo,cCodQtNew)
							ElseIf (Field(nCampo) == "IC7_CODGRP")
								cCodGrpNew := GetSxeNum("IC7","IC7_CODGRP")
								FieldPut(nCampo,cCodGrpNew)
								ConfirmSx8()
								// Gravando a Array com os códigos anteriores e novos
								Aadd(aGrupos, {aCampos[nRecord,nCampo],cCodGrpNew} )
							Else
								FieldPut(nCampo,aCampos[nRecord,nCampo])
							Endif
						Next nCampo
						MsUnLock()
						DbCommit()
					Next nRecord
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Copia o IC8 - SubGrupos     |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cSeek := xFilial("IC8") + cCodQt
				
				aCampos := {}
				aSubGrp := {}
				
				DbSelectArea("IC8")
				DbSetOrder(1) // FILIAL + QUESTIONARIO + GRUPO + SUBGRUPO
				If DbSeek( cSeek )
					While !Eof() .AND. ( IC8->IC8_FILIAL + IC8->IC8_CODQT == cSeek )
						Aadd(aCampos,Array(FCount()))
						For nCampo := 1 To FCount()
							aCampos[Len(aCampos),nCampo]:= FieldGet(nCampo)
						Next nCampo
						DbSkip()
					End
					For nRecord:=1 To Len(aCampos)
						RecLock("IC8",.T.)
						For nCampo:= 1 To FCount()
							If (Field(nCampo) == "IC8_CODQT")
								FieldPut(nCampo,cCodQtNew)
							ElseIf (Field(nCampo) == "IC8_CODGRP")
								nPos := Ascan( aGrupos, { |x| x[1] == aCampos[nRecord,nCampo] } )
								If nPos > 0
									FieldPut(nCampo,aGrupos[nPos,2])
								Endif
							ElseIf (Field(nCampo) == "IC8_CODSUB")
								cCodSubNew := GetSxeNum("IC8","IC8_CODSUB")
								FieldPut(nCampo,cCodSubNew)
								ConfirmSx8()
								// Gravando a Array com os códigos anteriores e novos
								Aadd(aSubGrp, {aCampos[nRecord,nCampo],cCodSubNew} )
							Else
								FieldPut(nCampo,aCampos[nRecord,nCampo])
							Endif
						Next nCampo
						MsUnLock()
						DbCommit()
					Next nRecord
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Copia o IC9 - Questões      |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cSeekFil := xFilial("IC9") + cCodQt
				
				DbSelectArea("IC9")
				DbSetOrder(1) // FILIAL + QUESTIONARIO + QUESTAO
				If DbSeek( cSeekFil )
					// Preparando a cópia das Questões
					While  !Eof() .AND. IC9->IC9_FILIAL + IC9->IC9_CODQT == cSeekFil
						
						// Salvando codigo do questionario a ser copiado para utilização no seek
						cCodQst := IC9->IC9_CODQST
						nRecKG  := Recno()
						
						aCampos := Array(1,FCount())
						For nCampo := 1 To FCount()
							aCampos[1,nCampo] := FieldGet(nCampo)
						Next nCampo
						
						RecLock("IC9",.T.)
						
						For nCampo:= 1 To FCount()
							If (Field(nCampo) == "IC9_CODQT")
								FieldPut(nCampo,cCodQtNew)
							ElseIf (Field(nCampo) == "IC9_CODGRP")
								nPos := Ascan( aGrupos, { |x| x[1] == aCampos[1,nCampo] } )
								If nPos > 0
									FieldPut(nCampo,aGrupos[nPos,2])
								Endif
							ElseIf (Field(nCampo) == "IC9_CODSUB")
								nPos := Ascan( aSubGrp, { |x| x[1] == aCampos[1,nCampo] } )
								If nPos > 0
									FieldPut(nCampo,aSubGrp[nPos,2])
								Endif
							Else
								FieldPut(nCampo,aCampos[1,nCampo])
							Endif
						Next nCampo
						
						MsUnLock()
						DbCommit()
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Copia o ICA - Alternativas  |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cSeek := xFilial("ICA") + cCodQt + cCodQst
						aCampos := {}
						
						DbSelectArea("ICA")
						DbSetOrder(1) // FILIAL + QUESTIONARIO + QUESTAO
						If DbSeek( cSeek )
							While !Eof() .AND. ( ICA->ICA_FILIAL + ICA->ICA_CODQT + ICA->ICA_CODQST == cSeek )
								Aadd(aCampos,Array(FCount()))
								For nCampo := 1 To FCount()
									aCampos[Len(aCampos),nCampo]:= FieldGet(nCampo)
								Next nCampo
								DbSkip()
							End
							For nRecord:=1 To Len(aCampos)
								RecLock("ICA",.T.)
								For nCampo:= 1 To FCount()
									If (Field(nCampo) == "ICA_CODQT")
										FieldPut(nCampo,cCodQtNew)
									Else
										FieldPut(nCampo,aCampos[nRecord,nCampo])
									Endif
								Next nCampo
								MsUnLock()
								DbCommit()
							Next nRecord
						Endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Copia o ICB - Linhas/Colunas|
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cSeek := xFilial("ICB") + cCodQt + cCodQst
						aCampos := {}
						
						DbSelectArea("ICB")
						DbSetOrder(1) // FILIAL + QUESTIONARIO + QUESTAO
						If DbSeek( cSeek )
							While !Eof() .AND. ( ICB->ICB_FILIAL + ICB->ICB_CODQT + ICB->ICB_CODQST == cSeek )
								Aadd(aCampos,Array(FCount()))
								For nCampo := 1 To FCount()
									aCampos[Len(aCampos),nCampo]:= FieldGet(nCampo)
								Next nCampo
								DbSkip()
							End
							For nRecord:=1 To Len(aCampos)
								RecLock("ICB",.T.)
								For nCampo:= 1 To FCount()
									If (Field(nCampo) == "ICB_CODQT")
										FieldPut(nCampo,cCodQtNew)
									Else
										FieldPut(nCampo,aCampos[nRecord,nCampo])
									Endif
								Next nCampo
								MsUnLock()
								DbCommit()
							Next nRecord
						Endif
						
						// Vou para a próxima questão
						DbSelectArea("IC9")
						DbGoto(nRecKG)
						DbSkip()
					End
				Endif
				
				// Vou voltar ao registro copiado
				DbSelectArea("IC6")
				DbGoto(nRecKD)
				DbSkip()
			End
		Endif
	END TRANSACTION
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ICEA090FIL³ Autor ³ Lucas                ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permite ao usuario selecionar ou alterar o Numero do Lote e³±±
±±³          ³ Localização na Liberacao Manual de Estoque...	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090FIL()...                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ (Completar)...                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090FIL()

Local aArea       := GetArea()
Local lInverte    := .F.
Local oOk		  := LoadBitMap(GetResources(), "LBOK")
Local oNo		  := LoadBitMap(GetResources(), "LBNO")
Local oMark
Local aTabela 	  := {{"T5",.T.},{"T8",.F.}} 	// Contem as tabelas com ou sem contatos - Formato:[Nome da tabela, .T. (Com contato)]
Local aCposSX5    := {}
Local aFieldSX5   := {}
Local lRet		  := .F.
Local nI := 0
Local nX := 0
Local aEntidade   := {} //Array de Entidades, exemplo: SA1, SA2, QDO, AC4, QAA...
Local aSizes      := {5,60,60,60,60}

Private aEntidOk  := {} //Array com Entidades selecionados (Maximo 3)
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quais as entidades que possuem contatos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX5")
DbSetOrder(1)
For nI := 1 TO Len(aTabela)
	If DbSeek(xFilial("SX5") + aTabela[nI,1]) //"T5,T8"
		cEntidade := AllTrim(SX5->X5_CHAVE)
		While !Eof() .AND. (xFilial("SX5") == SX5->X5_FILIAL) .AND. (SX5->X5_TABELA == aTabela[nI,1])
			//If AllTrim(SX5->X5_CHAVE) $ "AC4|QAA|IC2"
				Aadd(aEntidade,{-1,AllTrim(X5DESCRI()),AllTrim(SX5->X5_CHAVE)})
			//EndIf
			DbSkip()
		End
	Endif
Next nI
If Len(aEntidade) == 0
	MsgStop(STR0003) // "Nao existem entidades parametrizadas nesta filial para a utilização do Construtor de Filtros"
	Return(lRet)
Endif

ICE->(DbSetOrder(1))
If ICE->(DbSeek(xFilial("ICE")+M->IC5_CODPQ))
	WHile !Eof() .and. ICE->ICE_CODPQ == M->IC5_CODPQ
		nPos := Ascan(aEntidade,{|x| x[3]==AllTrim(ICE->ICE_ARQUIV)})
		If nPos > 0
			aEntidade[nPos][1] := 1
		EndIf
		ICE->(DbSkip())
	End		
EndIf 

AADD(aCposSX5,{"X5_OK"    ,"","",""})
AADD(aCposSX5,{"X5_DESCRI","",OemToAnsi("Entidades"),"@!"}) 	//"Entidade"
AADD(aCposSX5,{"X5_CHAVE" ,"",OemToAnsi("Apelido"),"@!"}) 		//"Apelido"
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos do ListBox para a tabela T5 e T8         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
AADD(aCposSX5,{"X5_OK"    ,"","",""})
AADD(aCposSX5,{"X5_DESCRI","",OemToAnsi("Entidades"),"@!"}) 	//"Entidade"
AADD(aCposSX5,{"X5_CHAVE" ,"",OemToAnsi("Apelido"),"@!"}) 		//"Apelido"

For nX := 1 To Len(aCposSX5)
	AAdd(aFieldSX5,aCposSX5[nX,3])
Next	
    
Set Key VK_F4 To ShowF4()
		
DEFINE MSDIALOG oDlg FROM  05,10 TO 27,72 TITLE OemToAnsi("Destinatarios") //"Selecao de Destinatarios"

	DEFINE SBUTTON FROM 009, 208 TYPE 1 ACTION ( nOpca := 1, oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 025, 208 TYPE 2 ACTION ( nOpca := 2, oDlg:End()) ENABLE OF oDlg
       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada do Browse com as Entidades (tabela T5, SX5)... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark:=TWBrowse():New( 10,05,190,130,,aFieldSX5,aSizes,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oMark:SetArray(aEntidade)
	oMark:bLDblClick := { || ICEA090Inverte(@oMark,@aEntidade,.T.) }
	oMark:bLine 	 := { || IIf(Len(aEntidade)>0,{If(aEntidade[oMark:nAt,1]>0,oOk,oNo),aEntidade[oMark:nAt][2],aEntidade[oMark:nAt][3]},{"","",""})}
    
ACTIVATE MSDIALOG oDlg VALID (nOpca == 1 .And. ICEA090OK(aEntidade))
		
Set Key VK_F4 To
		
If nOpca == 1
//	ICEA090FLD(aEntidade)
EndIf		    

RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ICEA090FLD³ Autor ³ Lucas                ³ Data ³ 16.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta tela com Folder e CheckBox para selecao de campos de ³±±
±±³          ³ cada entidade para uso do Filtro para destinatários...     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090FLD(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ (Completar...)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090FLD(aEntidade)
Local aPages      := {}	//Pagina do Folder
Local aTitles     := {} //Titulo do Folder 
Local aTitleFld   := {} //Titulos do ListBox do Folder
Local aFieldFld   := {} //Campos do ListBox do Folder
Local aArrayFld   := {} //Array com dados da Entidade para ser usado no ListBox do Folder
Local aFolder     := { "FOLDER1","FOLDER2","FOLDER3" } 
Local nUsado	  := 0
Local nCnt  	  := 1
Local nI          := 0
Local nJ          := 0
Local oChkTodos   
Local oGet
Local aGet        := { {oGet,.F.}, {oGet,.F.}, {oGet,.F.} }
Local lTodos      := .F.
Local cSeqFolder  := ""

Private nOpca      := 4
Private aSizes     := {5,60,60,60,60}
Private aHeader	   := {}
Private aCampos    := {}
Private aEntBackup := {}
Private aColsFld   := {{},{},{}}
Private nPosEntid  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos do ListBox dos campos da entidade a ser  ³
//³ apresentada no Folder.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ICE")
While !Eof() .And. (x3_arquivo == "ICE")
	
	If AllTrim(x3_campo) $ "ICE_CAMPO|ICE_OPER1|ICE_CONT1|ICE_CONT2"
		If X3USO(x3_usado) .And. cNivel >= x3_nivel
			nUsado ++
			Aadd(aHeader,{ Trim(x3_titulo), x3_campo, x3_picture,;
											x3_tamanho, x3_decimal, x3_valid,;
											x3_usado, x3_tipo, x3_arquivo, x3_context } )
			Aadd(aTitleFld,AllTrim(x3_titulo))
			Aadd(aFieldFld,AllTrim(x3_campo))								
		EndIf
	EndIf	
    DbSkip()
End

If nUsado > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ICE")
	DbSetOrder(1)
	If DbSeek(xFilial("ICE")+M->IC5_CODPQ)
		aCols:={}
		nCnt := 0
		While !Eof() .And. ICE->ICE_CODPQ == M->IC5_CODPQ
			cSeqFolder := ICE->ICE_SEQFLD
			aCols := {}
			While !Eof() .And. ICE->ICE_CODPQ == M->IC5_CODPQ .and. ICE->ICE_SEQFLD == cSeqFolder	
		   		nCnt++
			   	nUsado:=0
			   	AADD(aCols,Array(Len(aHeader)+1))
			   	If ICE->ICE_CAMPO != "TODOS(*)  "
			    	For nI := 1 To Len(aHeader)
		 	  			cCampo:=Alltrim(aHeader[nI,2])
			       		If aHeader[nI,10] # "V"
			       			If cCampo == "ICE_CAMPO"
			       				aCOLS[Len(aCols)][nI] := ICEA090Pos(ICE->ICE_CAMPO)
			       			Else	
					           aCOLS[Len(aCols)][nI] := FieldGet(FieldPos(cCampo))
					        EndIf   
					    ElseIf aHeader[nI,10] == "V"
	   		    		   aCOLS[Len(aCols)][nI] := CriaVar(cCampo)
		        		EndIf
	  	      	   	Next nI
	  	      	Else 
	  	      		For nI := 1 To Len(aHeader) 		
				       	If aHeader[nI,8] == "C"
							aCOLS[1][nI] := Space(aHeader[nI,4])
						ElseIf aHeader[nI,8] == "N"
    	    	       		aCOLS[1][nI] := 0
			    	    ElseIf aHeader[nI,8] == "D" 
            			    aCOLS[1][nI] := dDataBase
			            ElseIf aHeader[nI,8] == "M"
    	    		   	    aCOLS[1][nI] := ""
				        Else
        			       aCOLS[1][nI] := .F.
        			    EndIf
        			Next nI      
        			aGet[Val(cSeqFolder)][2] := .T.
		        EndIf
		      	aCOLS[Len(aCols)][Len(aHeader)+1] := .F.   
 		   		DbSelectArea("ICE")
				DbSkip()
			End
			aColsFld[Val(cSeqFolder)] := AClone(aCOLS)	
		End
		For nJ := 1 To Len(aEntidOk)
			If Len(aColsFld[nJ]) == 0
				aCols := {}	
			   	AADD(aCols,Array(Len(aHeader)+1))
	  	      	For nI := 1 To Len(aHeader) 		
				   	If aHeader[nI,8] == "C"
						aCOLS[1][nI] := Space(aHeader[nI,4])
					ElseIf aHeader[nI,8] == "N"
    	    	   		aCOLS[1][nI] := 0
			        ElseIf aHeader[nI,8] == "D" 
            		    aCOLS[1][nI] := dDataBase
			        ElseIf aHeader[nI,8] == "M"
    	    	   	    aCOLS[1][nI] := ""
					Else
        				aCOLS[1][nI] := .F.
     				EndIf
        		Next nI
 		      	aCOLS[Len(aCols)][Len(aHeader)+1] := .F.
   				aColsFld[nJ] := AClone(aCOLS)	
 		    EndIf  	   
        Next nJ
		aCols := {}
		For nI := 1 To Len(aColsFld[1])
			AADD(aCols,{aColsFld[1][nI][1],aColsFld[1][nI][2],aColsFld[1][nI][3],aColsFld[1][nI][4],aColsFld[1][nI][5]})
		Next nI       
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aCols                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PRIVATE aCOLS[1][Len(aHeader)+1]

	    For nI:=1 to Len(aHeader)
        	cCampo:=Alltrim(aHeader[nI,2])
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Monta Array de 1 elemento vazio. Se inclus†o.  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If aHeader[nI,8] == "C"
				aCOLS[1][nI] := Space(aHeader[nI,4])
			ElseIf aHeader[nI,8] == "N"
                aCOLS[1][nI] := 0
            ElseIf aHeader[nI,8] == "D" 
                aCOLS[1][nI] := dDataBase
            ElseIf aHeader[nI,8] == "M"
                aCOLS[1][nI] := ""
            Else
                aCOLS[1][nI] := .F.
            EndIf
   		Next nI
      	aCOLS[1][Len(aHeader)+1] := .F.
      	aColsFld[1] := AClone(aCols)
      	aColsFld[2] := AClone(aCols)
      	aColsFld[3] := AClone(aCols)
	EndIf
EndIf

For nI := 1 To Len(aEntidOk)
	AADD(aPages,aFolder[nI])
	AADD(aTitles,OemToAnsi(aEntidOk[nI][1]))
Next nI	

DEFINE MSDIALOG oDlgFld FROM  12,20 TO 32,95 TITLE OemToAnsi("Selecao de Destinatarios") //"Selecao de Destinatarios"

	DEFINE SBUTTON FROM 130, 226 TYPE 1 ACTION ( nOpca := 1, oDlgFld:End()) ENABLE OF oDlgFld
	DEFINE SBUTTON FROM 130, 260 TYPE 2 ACTION ( nOpca := 2, oDlgFld:End()) ENABLE OF oDlgFld

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder para o rodape ( Totais, Impostos e Livro).             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder := TFolder():New(10,10,aTitles, aPages,oDlgFld,,,, .T., .F.,276,110,)
	oFolder:bSetOption := ({|nNewOption| ICEA090Head(nNewOption,oFolder:nOption,aGet)})
	For nI := 1 To Len(oFolder:aDialogs)
		oFolder:aDialogs[nI]:oFont := oDlgFld:oFont
		oFolder:aPrompts[nI]:= aTitles[nI]
    Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Getdados para selecao dos campos do destinatario [Folder 1].  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGet:=MsGetDados():New(18,05,093,270,nOpca,"ICEA090LinOk","ICEA090TudOk","+ICE_CAMPO/ICE_OPER1/ICE_CONT1/ICE_CONT2",.T.,,1,,,,,,"ICEA090GDel",oFolder:aDialogs[1])
    aGet[1][1] := oGet
    
    If aGet[1][2]	//JOSEHLUCAS
		oGet:oBrowse:Disable()		
	Else
		oGet:oBrowse:Enable()		
	EndIf  	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CheckBox para definir todos os campos do destinatario [Folder 1]. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05,05 CHECKBOX oChkTodos     VAR aGet[1][2]	     PROMPT "Todos" OF oFolder:aDialogs[1] SIZE 56,7 PIXEL OF oDlgFld ON CHANGE ICEA090Chk(aGet[1][2],aGet,1)
                             
ACTIVATE MSDIALOG oDlgFld VALID (nOpca == 1 .And. ICEA0902Ok())

If nOpca == 1

	//Verificar conteudo do aCols
	//aArrayICE := {}
	If Len(aEntidOk) > 0
		If !aGet[1][2] 
			For nI := 1 to Len(aColsFld[1])
				AADD(aArrayICE,{"1",aEntidOk[1][2],aColsFld[1][nI][1],ICEA090Name(aEntidOk[1][2],aColsFld[1][nI][1]),;
								aColsFld[1][nI][2],aColsFld[1][nI][3],aColsFld[1][nI][4],aColsFld[1][nI][5]})
				If Empty(aColsFld[1][nI][1])
					aArrayICE[Len(aArrayICE)][4] := "TODOS(*)"
					aArrayICE[Len(aArrayICE)][3] := "01"
					aArrayICE[LeN(aArrayICE)][8] := !aGet[1][2]
				EndIf
			Next nI						
		Else 
			AADD(aArrayICE,{"1",aEntidOk[1][2],"01","TODOS(*)","","","",!aGet[1][2]})
		EndIf
	EndIf
	If Len(aEntidOk) > 1			                
		If !aGet[2][2] 
			For nI := 1 to Len(aColsFld[2])
				AADD(aArrayICE,{"2",aEntidOk[2][2],aColsFld[2][nI][1],ICEA090Name(aEntidOk[2][2],aColsFld[2][nI][1]),;
								aColsFld[2][nI][2],aColsFld[2][nI][3],aColsFld[2][nI][4],aColsFld[2][nI][5]})
				If Empty(aColsFld[2][nI][1])
					aArrayICE[Len(aArrayICE)][4] := "TODOS(*)"
					aArrayICE[Len(aArrayICE)][3] := "01"
					aArrayICE[LeN(aArrayICE)][8] := !aGet[2][2]
				EndIf					
			Next nI
		Else 
			AADD(aArrayICE,{"2",aEntidOk[2][2],"01","TODOS(*)","","","",!aGet[2][2]})
		EndIf
	EndIf
	If Len(aEntidOk) > 2			                
		If !aGet[3][2] 
			For nI := 1 to Len(aColsFld[3])
				AADD(aArrayICE,{"3",aEntidOk[3][2],aColsFld[3][nI][1],ICEA090Name(aEntidOk[3][2],aColsFld[3][nI][1]),;
								aColsFld[3][nI][2],aColsFld[3][nI][3],aColsFld[3][nI][4],aColsFld[3][nI][5]})
				If Empty(aColsFld[3][nI][1])
					aArrayICE[Len(aArrayICE)][4] := "TODOS(*)"
					aArrayICE[Len(aArrayICE)][3] := "01"
					aArrayICE[LeN(aArrayICE)][8] := !aGet[3][2]
				EndIf					
			Next nI
		Else 
			AADD(aArrayICE,{"3",aEntidOk[3][2],"01","TODOS(*)","","","",!aGet[3][2]})
		EndIf
	EndIf			                
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ICEA090Inv³ Autor ³ Lucas                ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inverte e grava a marcacao no objeto oMark.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090Inv(ExpO1,ExpA1)					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto oMark                                      ³±±
±±³          ³ ExpA1 := Array com datos das Entidades                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Inv(oMark,aEntidade)

//Local oOk := LoadBitMap(GetResources(), "LBOK")
//Local oNo := LoadBitMap(GetResources(), "LBNO")
Local nI, nEnt
Local lRefresh := .T.
          
nEnt:=0 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Permitir marcar apenas 3 Entidades ao mesmo Tempo			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aEntidade)
   If aEntidade[nI][1] == 1
		nEnt++         
   EndIf 
Next nI

If Len(aEntidade) > 0
   If aEntidade[oMark:nAt][1] == 1
 	  aEntidade[oMark:nAt][1] := -1 
   Else 
	  If nEnt >= 3
		 Return		
   	  Endif 	  
 	  aEntidade[oMark:nAt][1] := 1
   EndIf	
EndIf
ICEA090Mark(@oMark,@aEntidade,lRefresh)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090Mark| Autor ³ Lucas                ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inverte e grava a marcacao na MsSelect() para oMark        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090Mark(Exp01,ExpA1,ExpL1)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto da MsSelect()                              ³±±
±±³          ³ ExpA1 := Array de Entidades                                ³±±
±±³          ³ ExpL1 := Variavel de controle para Refresh                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Mark(oMark,aEntidade,lRefresh)
Local nPCount := PCount()
Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")
oMark:SetArray(aEntidade)
oMark:bLine := { || IIf(Len(aEntidade)>0,{If(aEntidade[oMark:nAt,1]>0,oOk,oNo),aEntidade[oMark:nAt][2],aEntidade[oMark:nAt][3]},{"","",""})}
oMark:Refresh()
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090Ok  | Autor ³ Lucas                ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a marca e encerra Dialogo.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090Ok()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Ok(aEntidade)
Local nI := 1
aEntidOk := {}
For nI := 1 To Len(aEntidade)
	If aEntidade[nI][1] == 1
		AADD(aEntidOk,{aEntidade[nI][2],aEntidade[nI][3]})
	EndIf
Next nI		
ICEA090FLD(aEntidade)
Return .T.

Function ICEA0902Ok()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090bLine | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa objeto bLine do ListBox                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090Ok()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090bLine()
Return .T. 
          
  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090LinOk | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a funcao de validacao LinOk na GetDados.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090LinOk()                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                        
Function ICEA090LinOk()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090LinOk | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a funcao de validacao LinOk na GetDados.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090TudOk()                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                        
Function ICEA090TudOk()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ICEA090Chk  | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa variavel de Controle ao teclar o objeto CheckBox  ³±±
±±³          ³ e efetua Refresh no objeto da Getdados corrente.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := ICEA090Chk()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 (cOpcBox) := String com as opcoes do ComboBox.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Chk(lTodos,aGet,nNewOption)

oGet := aGet[nNewOption][1]
aGet[nNewOption][2] := lTodos

If lTodos
	oGet:oBrowse:Disable()		
Else
	oGet:oBrowse:Enable()		
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090CBox  | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta Combo com base nas Entidades do MarkBrowse e campos  ³±±
±±³          ³ ICE_CAMPO, ICE_CONT1 e ICE_CONT2.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := ICEA090CBox()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 (cOpcBox) := String com as opcoes do ComboBox.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090CBox()
Local nI := 1
Local cOpcBox := ""
Local aArea := GetArea()
Local cVar := AllTrim(SX3->X3_CAMPO)
Local aOperador := { "Igual a",;
					 "Diferente de",;
					 "Menor que",;
					 "Menor ou igual a",;
					 "Maior que",;
					 "Maior ou igual a",;
					 "Contem a expressao",;
					 "Nao contem",;
					 "Esta contido em",;
					 "Nao esta contido em",;
					 "Entre" }		 
		 
If cVar == "ICE_CAMPO"

	aCampos := {}

	If nPosEntid > 0
		cArquivo := aEntidOk[nPosEntid][2]
		DbSelectArea("SX3")
		DbSetOrder(1)
		DbSeek(cArquivo)
		While !Eof() .and. X3_ARQUIVO == cArquivo
		  cOpcBox += SX3->X3_ORDEM+'='+SX3->X3_TITULO+';'
   		  AADD(aCampos,{SX3->X3_ARQUIVO,SX3->X3_ORDEM,SX3->X3_CAMPO,SX3->X3_TITULO,SX3->X3_PICTURE})
		  DbSkip()
		End
	EndIf
ElseIf cVar == "ICE_OPER1"	
	For nI := 1 To Len(aOperador)
	  	cOpcBox += Str(nI,2)+'='+aOperador[nI]+';'
	Next nI
EndIf
RestArea( aArea )
Return( cOpcBox )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090XVld  | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua validacao para os campos ICE_CAMPO, ICE_CONT1,      ³±±
±±³          ³ ICE_CONT2.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090XVld()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 (lRet) := .T. ou .F.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090XVld()
Local nI   := 1
Local nPos := 0       
Local lRet := .T.
Local cVar := AllTrim(ReadVar())
Local cPosCpo := &(cVar)
Local cConteudo := &(cVar)
Local cArqCpo := aEntidOk[oFolder:nOption][2]
Local cNomeCpo := ""

If cVar == "M->ICE_CAMPO"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando ja existir conteudo nos campos M->ICE_CONT1 e M->ICE_CONT2, ³
	//³ nao permitir alteracao do campo, usar a exlcusao da linha. 		   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !Empty(aCols[n][3]) .and. !Empty(aCols[n][4])
   		HELP("",1,"ICEA09005") //Nao e possivel alterar dado, use a tecla <DEL>!
   		lRet := .F.
   	EndIf	
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Forcar brancos nas demais colunas do aCols e inicializar Picture ³
	//³ com base no conteudo do campo M->ICE_CAMPO. Ex: "A1_COD".		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(aHeader)
		If AllTrim(aHeader[nI][2]) == "ICE_CONT1" .or. AllTrim(aHeader[nI][2]) == "ICE_CONT2"
			cNomeCpo := ICEA090Name(cArqCpo,cPosCpo) 
			aHeader[nI][3] := PesqPict(cArqCpo,cNomeCpo)
		    If Empty(aCols[n][2]) 
				aCols[n][3]:= CriaVar(cNomeCpo)
				aCols[n][4]:= CriaVar(cNomeCpo)
			EndIf	
		EndIf
	Next nI
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validar a existencia do mesmo aCols, caso exista nao permitir a  ³
	//³ digitacao (Duplicidades).										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos := Ascan(aCols,{ |x| AllTrim(x[1]) == cPosCpo })
    If nPos > 0 .and. ( nPos <> n )
   		HELP("",1,"ICEA09001") //Campo ja Informado!
   		lRet := .F.
   	EndIf	
ElseIf cVar == "M->ICE_OPER1"
	If cConteudo != "11"
		cNomeCpo := ICEA090Name(cArqCpo,aCols[n][1]) 
		aCols[n][4] := CriaVar(cNomeCpo)
	EndIf
ElseIf cVar == "M->ICE_CONT1"
	If Empty(cConteudo)
   		HELP("",1,"ICEA09002") //Favor digitar conteudo!
   		lRet := .F.
	EndIf		
	aColsFld[oFolder:nOption]:= aCols
ElseIf cVar == "M->ICE_CONT2"
	If aCols[n][2] == "11"	//Opcao do CBox == Entre
		If Empty(cConteudo)
   			HELP("",1,"ICEA09002") //Favor digitar conteudo!
	   		lRet := .F.
		EndIf
	Else
		If !Empty(cConteudo)
   			HELP("",1,"ICEA09003") //Nao e necessario digitar o segundo conteudo!
   			lRet := .F.
			cNomeCpo := ICEA090Name(cArqCpo,aCols[n][1]) 
   			aCols[n][4] := CriaVar(cNomeCpo)
		EndIf		
	EndIf			
	aColsFld[oFolder:nOption]:= aCols
EndIf			
Return( lRet )       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090Head  | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Refazer aHeader, aCols montar MsGetDados, CheckBox na  mu- ³±±
±±³          | danca do Folder.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA090Head(ExpN1,ExpN2,ExpA1)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1(nNewOption):= Numero do Folder Corrente.			  ³±±
±±³          ³ ExpN2(nOldOption):= Numero do Folder Anterior			  ³±±
±±³          ³ ExpA1(aGet) := Array com os Objetos aGet/GetDados e vari-  ³±±
±±³          ³ avel de controle lTodos (CheckBox).                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Head(nNewOption,nOldOption,aGet)
Local nOpca  := 4
Local lTodos := aGet[nNewOption][2]

nPosEntid := nNewOption
                
aColsFld[nOldOption] := AClone(aCols)
aCols := {}
aCols := AClone(aColsFld[nNewOption])
    
oGet:=MsGetDados():New(18,05,093,270,nOpca,"ICEA090LinOk","ICEA090TudOk","+ICE_CAMPO/ICE_OPER1/ICE_CONT1/ICE_CONT2",.T.,,1,,,,,,"ICEA090GDel",oFolder:aDialogs[nNewOption])
If lTodos
	oGet:oBrowse:Disable()		
Else
	oGet:oBrowse:Enable()		
EndIf
oGet:ForceRefresh()  //Efetua o refresh na GetDados na mudanca do Folder
aGet[nNewOption][1] := oGet

aColsFld[nNewOption] := AClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CheckBox para definir todos os campos do destinatario.	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,05 CHECKBOX oChkTodos     VAR lTodos	     PROMPT "Todos" OF oFolder:aDialogs[nNewOption] SIZE 56,7 PIXEL OF oDlgFld ON CHANGE ICEA090Chk(lTodos,aGet,nNewOption)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090Name  | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retornar o nome do campo do SX3, com base no arquivo e     ³±±
±±³          | posicao.     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := ICEA090Name(ExpC2,ExpN1)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Nome do campo...								  ³±±
±±³          ³ ExpC2 := Nome do Arquivo, exemplo SA1, SAA...			  ³±±
±±³          ³ ExpN1 := Posicao do campo no SX3 (X3_ORDEM)...			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Name(cArquivo,cPos)
Local aArea := GetArea()
Local cNome := ""
SX3->(DbSetOrder(1))
If SX3->(DbSeek(cArquivo+cPos))
   cNome := SX3->X3_CAMPO
EndIf
RestArea(aArea)
Return( cNome ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA090Pos   | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retornar a posicao do campo do SX3, com base no nome do    ³±±
±±³          | campo.        											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := ICEA090Pos(ExpC1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Posicao do campo (X3_ORDEM)...					  ³±±
±±³          ³ ExpC1 := Nome do campo...		                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 :=                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090Pos(cCampo)
Local aArea := GetArea()
Local cPos := ""
SX3->(DbSetOrder(2))
If SX3->(DbSeek(cCampo))
   cPos := SX3->X3_ORDEM
EndIf
RestArea(aArea)
Return( cPos ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ICEA090GDel | Autor ³ Lucas              ³ Data ³ 20.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa e atualiza o array aColsFld quando o elemento do  ³±±
±±³          ³ aCols e apagado (Tecla <DEL>).                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA090GDel()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := Expressao Logica...                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA090FIL()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA090GDel()
Local lRet :=.T.
If aCols[n][Len(aCols[n])]
	aColsFld[oFolder:nOption]:= aCols
EndIf			
Return( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX3 ³ Autor ³ Leandro de S. Sabino  ³ Data ³ 16/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta o X3_VALID do campo IC5_INICIO E IC5_FINAL			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ICEA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()
Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())

dbSelectArea("SX3")
dbsetOrder(2)
If dbSeek("IC5_INICIO")
	If SX3->X3_VALID <> "ICEA090VLD('H')"
		Reclock("SX3",.F.)
        SX3->X3_VALID := "ICEA090VLD('H')"
		MsUnlock()
	Endif	
Endif

If dbSeek("IC5_FINAL")
	If SX3->X3_VALID <> "ICEA090VLD('H')"
		Reclock("SX3",.F.)
        SX3->X3_VALID := "ICEA090VLD('H')"
		MsUnlock()
	Endif	
Endif

RestArea(aAreaSX3)
RestArea(aAreaAnt)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSXB ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 31.08.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta a Consulta Padrao                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ICEA090                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()

Local aAreaSXB	:= SXB->(GetArea())
Local cSeek		:= PadR("IC1",6)+"30101"	//Inclusao

dbSelectArea("SXB")
dbSetOrder(1)

If !SXB->(dbSeek(cSeek))
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= "IC1"
	SXB->XB_TIPO	:= "3"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Cadastra Novo"
	SXB->XB_DESCSPA	:= "Registra Nuevo"
	SXB->XB_DESCENG	:= "Add New"
	SXB->XB_CONTEM	:= "01#ICEA010('ICEA010INC',NIL,3)"
	MsUnlock()
EndIf

RestArea(aAreaSXB)

Return Nil

