#INCLUDE "fivewin.ch"     
#INCLUDE "ACAA170.CH"

Static oGreen    := LoadBitmap( GetResources(), "BR_VERDE" )    // "Nao comunicado"
Static oBlue     := LoadBitmap( GetResources(), "BR_AZUL" ) 	// "Comunicado da aprovacao"
Static oYellow   := LoadBitmap( GetResources(), "BR_AMARELO" ) 	// "Aguardando intervencao manual"
Static oRed      := LoadBitmap( GetResources(), "BR_VERMELHO" ) // "Finalizado processo de comunicacao"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acaa170  ³ Autor ³ Marco Aurelio         ³ Data ³28/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monitor de Comunicacao                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Acaa170()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acaa170()

Local oDlg
Local nOpc		 	:= 0
Local cVarAlun	 	:= ""
Local cVarLog      	:= ""
Local lRet         	:= .T.
Local nOpcB		    := 0

Private cProc		:= Space(TamSx3("JA6_CODIGO")[1])   // Para utilizar numa funcao chamada no SXB
Private cFase		:= Space(TamSx3("JAI_FASE")[1])     // Para utilizar numa funcao chamada no SXB
Private cCurso		:= Space(TamSx3("JAH_CODIGO")[1])   // Para utilizar numa funcao chamada no SXB
Private cChamad		:= Space(TamSx3("JAC_CODCHA")[1])   // Para utilizar numa funcao chamada no SXB
Private cNomCand    := Space(TamSX3("JA1_NOME")[1])     // Nome Candidatos
Private cCodCand    := Space(TamSX3("JA1_CODINS")[1])   // Nome Candidatos
Private cOpcao     	:= Space(TamSX3("JAI_ITEM")[1])     // Opcao
Private cProcSel	:= Space(TamSX3("JA6_CODIGO")[1]) // Processo Seletivo
Private cProDesc	:= Space(TamSX3("JA6_DESC")[1])   // Descrição
Private cCurso1    	:= Space(TamSX3("JAH_CODIGO")[1]) // Curso vigente
Private cChamada   	:= Space(TamSX3("JAC_CODCHA")[1]) // N. Chamada
Private cCursoDesc  := Space(TamSx3("JAH_DESC")[1])   // Para utilizar numa funcao chamada no SXB
Private aMemos      := 	{{ "JAV_MEMO1", "JAV_ESCOPO" }}
Private cCadastro   := STR0006							// "Monitor de Comunicacao"
Private aSize     	:= MsAdvSize(,.F.,430)
Private aObjects  	:= {}
Private aPosObj   	:= {}
Private oNomeCand
Private oCodCand
Private oFase
Private oCurso
Private oOpcao
Private oChamad
Private aListAluno  := {}
Private oListAl
Private lRetFunc    := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve o tamanho da tela atualmente no micro do usuario.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSizeAut 	:= MsAdvSize()

Aadd(aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj := MsObjSize(aInfo, aObjects)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o Dicionário de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

DEFINE MSDIALOG oDlg FROM  36,1 TO 500,468 TITLE STR0001 PIXEL

@ 15,007 SAY STR0012 SIZE 38,8 OF oDlg PIXEL
@ 15,043 MSGET oProc VAR cProc SIZE 41,7 OF oDlg PIXEL F3 "JAI" VALID ExistCpo( "JAI", cProc ) .and. AC170FilAl(@aListAluno,cProc,cFase,cCurso,.T.,1)

@ 15,090 SAY STR0017 SIZE 38,8 OF oDlg PIXEL
@ 15,125 MSGET if(!Empty(cProc),cProDesc:=Posicione("JA6",1,xFilial("JA6")+cProc,"JA6_DESC"),"") SIZE 100,7 OF oDlg PIXEL WHEN .F.

@ 30,007 SAY STR0013 SIZE 38,8 OF oDlg PIXEL
@ 30,043 MSGET oFase VAR if(!Empty(cProc),cFase:=Posicione("JAI",1,xFilial("JAI")+cProc,"JAI_FASE"),"") SIZE 41,7 OF oDlg PIXEL WHEN .F.

@ 30,090 SAY STR0018 SIZE 38,8 OF oDlg PIXEL
@ 30,125 MSGET  if(!Empty(cFase),Tabela("F6", cFase, .F.),"") SIZE 41,7 OF oDlg PIXEL WHEN .F.

@ 45,007 SAY STR0014 SIZE 38,8 OF oDlg PIXEL
@ 45,043 MSGET oCurso var cCurso SIZE 41,7 OF oDlg PIXEL F3 "J51" VALID ExistCpo( "JAH", cCurso ) .And. AC170FilAl(@aListAluno,cProc,cFase,cCurso,.T.,3)

@ 45,090 SAY STR0019 SIZE 38,8 OF oDlg PIXEL
@ 45,125 MSGET If(!Empty(cCurso),cCursoDesc:=Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC"),"") SIZE 100,7 OF oDlg PIXEL WHEN .F.

@ 60,007 SAY STR0015 SIZE 38,8 OF oDlg PIXEL
@ 60,043 MSGET oOpcao var cOpcao SIZE 2,7 OF oDlg PIXEL WHEN .T.

@ 60,090 SAY STR0016 SIZE 38,8 OF oDlg PIXEL
@ 60,125 MSGET oChamad var cChamad SIZE 41,7 OF oDlg PIXEL F3 "F7" VALID AC170FilAl(@aListAluno,cProc,cFase,cCurso,.T.,5)

@  75,007 SAY STR0011    SIZE 38,8 OF oDlg PIXEL
@  75,038 SAY oCodCand var cCodCand   SIZE 38,8 OF oDlg PIXEL
@  75,075 MSGET oNomeCand VAR cNomCand SIZE 120,7 OF oDlg PIXEL WHEN .T. VALID AC170FilAl(@aListAluno,cProc,cFase,cCurso,.T.,4)

@ 02,002 TO 220,231 LABEL STR0006 OF oDlg PIXEL

@ 220,007 BUTTON STR0002 SIZE 40,10 ACTION A170Manut("JAV",,2) OF oDlg PIXEL  // "Selecionar alunos"
@ 220,047 BUTTON STR0003 SIZE 30,10 ACTION A170Manut("JAV",,4) OF oDlg PIXEL  // "Alterar"
@ 220,077 BUTTON STR0004 SIZE 40,10 ACTION A170EMail("JAV",,4) OF oDlg PIXEL  // "Enviar-emails"
@ 220,117 BUTTON STR0005 SIZE 40,10 ACTION A170Legen("JAV",2)  OF oDlg PIXEL  // "Legenda"

DEFINE SBUTTON FROM 130,195 TYPE 2 ACTION (nOpc := 2,oDlg:End()) ENABLE OF oDlg

AC170FilAl(@aListAluno,cProc, cFase, cCurso, .F.)

@ 93,007 LISTBOX oListAl VAR cVarAlun Fields HEADER "  ","Código Candidato", "Nome Candidato" ;
SIZE 222, 120 OF oDlg PIXEL

if Len(aListAluno) > 0
	if !lRetFunc
		oListAl:SetArray(aListAluno)
		oListAl:bLine := { || {	aListAluno[oListAl:nAt,1],aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3] }}
		oListAl:blDblClick := { || A170TudoOk(cProc, cFase, cCurso, cChamad, aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3]) }
	endif 
else
        aAdd( aListAluno, { Space(Tamsx3("JA1_FILIAL")[1]),;
		Space(Tamsx3("JA1_CODINS")[1]),;
		Space(Tamsx3("JA1_NOME")[1]) } )    
		oListAl:SetArray(aListAluno)
		oListAl:bLine := { || {	aListAluno[oListAl:nAt,1],aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3] }}
		oListAl:blDblClick := { || A170TudoOk(cProc, cFase, cCurso, cChamad, aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3]) }
endif

ACTIVATE MSDIALOG oDlg CENTERED

Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A170Manut  ³ Autor ³ Marco Aurelio       ³ Data ³ 28/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para manutencao do Monitor de Comunicacao.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A170Manut(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A170Manut(cAlias,nReg,nOpc)
Local oDlg                	// Objeto da Dialog
Local aArea := GetArea() 	// Salva ambiente anterior
Local nOpca := 0			// Recebe o valor de saida da DIALOG - "1" operacao foi confirmada
Local cMemo := ""  			// Auxiliar para criacao da variavel de memoria referente ao campo MEMO
Local lValid := .T.
Local lRet   := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]
Private Inclui := nOpc == 3
Private Altera := nOpc == 4

if Empty(cCodCand)
	lValid := .F.
endif

if lValid
	Posicione("JAV",1,xFilial("JAV")+cCodCand+cProc+cFase+cCurso,"JAV_CODCAN")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina para geracao de variaveis de memoria.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AcaMemory(cAlias)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog.                                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	
	EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1], , , , , , , , .T.)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()})
	
	If ( Altera ) .and. (nOpcA == 1) // ( Alteracao ) e ( Operacao de alteracao confirmada )
		
		Begin Transaction
		
		dbSelectArea("JAV") // Candidato X Fases do vestibular
		
		RecLock("JAV",.F.)
		
		JAV->JAV_STATUS := M->JAV_STATUS
		
		If JAV->JAV_STATUS == "02"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o Status for correspondente a "Comunicado da Aprovacao" ³
			//³ atualiza data e hora da efetivacao do comunicado             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			JAV->JAV_DATA := dDataBase
			JAV->JAV_HORA := Time()
			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o Status foi alterado para outro diferente de "02-Comunicado da Aprovacao"  ³
			//³ limpa data e hora                                        						 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			JAV->JAV_DATA := CtoD("")
			JAV->JAV_HORA := Space(5)
			
		EndIf
		
		cMemo := aMemos[1][2]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza campos memo(Ocorrencias) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM(&(aMemos[1,1]),TamSx3(aMemos[1][2])[1],,&cMemo,1,,,"JAV",aMemos[1][1])
		
		JAV->(MsUnLock())
		
		End Transaction

		AC170FilAl(@aListAluno,cProc, cFase, cCurso, .F.)
		oListAl:Refresh() 
	Endif
else
	Aviso(STR0022,STR0024,{"OK"})
	lRet := .F.
endif

RestArea(aArea)

dbSelectArea(cAlias)

Return lRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A170VerOpcao³ Autor ³ Marco Aurelio      ³ Data ³26/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a opcao de curso passada como parametro.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A170VerOpcao()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A170VerOpcao()
Local lRet := .f.	// Conteudo de retorno

dbSelectArea("JAX")	// Candidatos X Opcoes de Cursos
dbSetOrder(1)		// Candidato X Item X Codigo do Curso

If dbSeek(xFilial("JAX")+cCodCand+cOpcao)
	If JAX->JAX_CODCUR >= cCurso .And. JAX->JAX_CODCUR <= cCurso
		lRet := .t.
	EndIf
EndIf

dbSelectArea("JAV") // Candidato X Fases do vestibular

Return lRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A170Legen ³ Autor ³ Marco Aurelio         ³ Data ³26/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta as perguntas que definem o conteudo da mBrowse.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A170Legen                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A170Legen(cAlias,nOpc)
Local aLegenda := 	{ 	{"BR_VERDE"   , STR0007 },; //	"Nao comunicado"
{"BR_AZUL"    , STR0008 },;	// "Comunicado da aprovacao"
{"BR_AMARELO" , STR0009 },;	// "Aguardando intervencao manual"
{"BR_VERMELHO", STR0010 }}	// "Finalizado processo de comunicacao"

uRetorno := {}

If cAlias == Nil
	
	Aadd(uRetorno, { 'JAV_STATUS = "01"', aLegenda[1][1] } )
	Aadd(uRetorno, { 'JAV_STATUS = "02"', aLegenda[2][1] } )
	Aadd(uRetorno, { 'JAV_STATUS = "03"', aLegenda[3][1] } )
	Aadd(uRetorno, { 'JAV_STATUS = "04"', aLegenda[4][1] } )
	
Else
	BrwLegenda(cCadastro,STR0005, aLegenda)	// "Legenda"
Endif

Return uRetorno




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A170EMail ³ Autor ³ Marco Aurelio         ³ Data ³28/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia e-mail para os candidatos com esta opcao na forma de ³±±
±±³          ³ comunicacao                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A170EMail                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A170EMail(cAlias,nReg,nOpc)
Local lResult   := .f.			// Resultado da tentativa de comunicacao com servidor de E-Mail
Local lAdiciona := .f.			// Determina se gera ou nao array de email
Local aEmails   := {}           // Matriz de e-mails a serem enviados
Local nInd      := 0        	// Contador de laco For/Next
Local i         := 0
Local aInterv	:= {}
Local cAccount :=GetMV( "MV_RELACNT" )
Local cPassword := GetMV( "MV_RELPSW"  )
Local cServer := GetMV( "MV_RELSERV" )
Local cFrom :=GetMV( "MV_RELACNT" )
Local cError := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no Aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAV->( dbSetOrder(1) )
if JAV->( dbSeek( xFilial("JAV")+cCodCand+cProc+cFase+cCurso ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Loop para filtrar candidatos que usam e-mail como forma de comunicacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While JAV->( !eof() .and. JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_CODCUR == xFilial("JAV")+cCodCand+cProc+cFase+cCurso )
		
		if JAV->JAV_STATUS <> "01"
			JAV->( dbSkip() )
			loop
		endif
		
		lAdiciona := .f.
		
		JAQ->( dbSetOrder(1) )			// Ordem: Codigo do Candidato + Codigo da Forma
		JAQ->( dBSeek(xFilial("JAQ")+JAV->JAV_CODCAN) )
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Loop para pegar candidatos que usam e-mail como forma de comunicacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While JAQ->( !eof() .and. JAQ_FILIAL+JAQ_CODCAN == xFilial("JAQ")+JAV->JAV_CODCAN .and. !lAdiciona )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona P.S. para pegar codigo do Grupo comunicacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JA6->( dbSetOrder(1) )			// Ordem: Codigo do Candidato + Codigo da Forma
			JA6->( dBSeek(xFilial("JA6")+JAV->JAV_CODPRO) )
			
			JAO->( dbSetOrder(1) )    	// Ordem: Codigo da Forma
			lAdiciona := JAO->( dbSeek(xFilial("JAO")+JA6->JA6_FORCOM+JAQ->JAQ_FORMA) .and. JAO_TIPO == "2" )
			
			JAQ->( dbSkip() )
		EndDo
		
		If lAdiciona
			JA1->( dbSetOrder(1) )    // Ordem: Codigo de Inscricao
			JA1->( dbSeek(xFilial("JA1")+JAV->JAV_CODCAN) )
			
			Aadd(aEmails,{AllTrim(JA1->JA1_EMAIL),JAV->(Recno())})
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao conseguiu enviar o E-Mail, entao adiciona na lista de      ³
			//³ intervencao.                                	               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd( aInterv, JAV->( RecNo() ) )
		EndIf
		
		JAV->( dbSkip() )
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coloca os candidatos marcados em status 03³
	//³"Aguardando Intervencao Manual"           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for i := 1 to len( aInterv )
		JAV->( dbGoTo( aInterv[i] ) )
		
		RecLock("JAV",.f.)
		JAV->JAV_STATUS := "03"
		JAV->( msUnlock() )
	next i
	
	If Len(aEmails) > 0
		For nInd:=1 To Len(aEmails)
				
				dbSelectArea("JAV") // Candidato X Fases do vestibular
				dbGoTo(aEmails[nInd][2])
				
				// Posiciona a tabela de PROCESSO SELETIVO x FASES
				JAI->( dbSetOrder(1) )	// JAI_FILIAL+JAI_CODIGO+JAI_FASE
				if JAI->( dbSeek( xFilial("JAI")+JAV->JAV_CODPRO+JAV->JAV_CODFAS ) )
					
					lResult := ACSendMail(cAccount,cPassword,cServer,cFrom,aEmails[nInd][1]+Chr(59),JAI->JAI_ASSUNT,MSMM( JAI->JAI_MEMO1 ),"",.T.,@cError)
					
				else
					
					lResult := .F.
					
				endif
				
				RecLock("JAV",.f.)
				
				If !lResult
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Nao conseguiu enviar o E-Mail por este motivo altera o status ³
					//³ para "03-(Aguardando intevencao manual)"					  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JAV->JAV_STATUS := "03"
					
				Else
					
					JAV->JAV_STATUS := "02"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza data e hora da efetivacao do comunicado ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					JAV->JAV_DATA := dDataBase
					JAV->JAV_HORA := Time()
					
				EndIf
				
				JAV->( MsUnLock() )
			
		Next nInd
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nenhum e-mail a ser enviado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA170_02") // Nenhum e-mail a ser enviado
		
	EndIf
else
	Aviso(STR0022,STR0024,{"OK"})
endif


Return lResult

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A170RetCom³ Autor ³ Marco Aurelio         ³ Data ³01/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se houve retorno por parte do candidato apos a      ³±±
±±³          ³ comunicacao                                                ³±±
±±³          ³ Esta e chamada a partir do JOB do SERVER                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A170RetCom                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/



/*/

Function A170RetCom(cEmpresa,cFilial)
Local nQtdHoras := 0 // Quantidade de horas do periodo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exemplo do AP6SRV.INI        ³
//³                              ³
//³ [OnStart]                    ³
//³ Jobs=ACAMonitor              ³
//³                              ³
//³ [ACAMonitor]                 ³
//³ Main=A170RetCom              ³
//³ Environment=APGE             ³
//³ nParms=<nNumerodeParametros> ³
//³ Parm1=<cACAEmp>              ³
//³ Parm2=<cACAFil>              ³
//³ Parm3=<cEstacao>             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre tabelas do SIGA pelo Server independente da abertura de algum modulo ³
//³ pelo AP6RMT																  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//QOUT("Inicializando ambiente PPA ...")
//PREPARE ENVIRONMENT EMPRESA cACAEmp FILIAL cACAFil TABLES "JAV","JAO","JA6"
//QOUT("Ambiente PPA OK, job inicializado ...")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Apos ser acionada pelo ON START esta rotina somente sera interrompida se  |
//| desconectada pelo AP6MONITOR onde KillApp() retorna .T.                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !KillApp()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Temporizador para nao sobrecarregar o Servidor Protheus  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Inkey(3)
	
	dbSelectArea("JAV") // Candidato X Fases do vestibular
	dbSetOrder(2)       // Ordem: Status X Candidato
	
	If dbSeek(xFilial("JAV")+"02")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|Posiciona JAV ara nao sobrecarregar o Servidor Protheus  |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While JAV_JAV_FILIAL+JAV_STATUS == xFilial("JAV")+"02"
			
			nQtdHoras := ATTotHora(JAV->JAV_DATA,JAV->JAV_HORA,dDataBase,Left(Time(),5),.f.,"9999")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona P.S. para pegar codigo do Grupo comunicacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JA6")		// Candidato X Formas de Comunicacao
			dbSetOrder(1)			// Ordem: Codigo do Candidato + Codigo da Forma
			
			MsSeek(xFilial("JA6")+JAV->JAV_CODPRO)
			
			dbSelectArea("JAO") // Grupo de Formas de Comunicacao
			dbSetOrder(1)    	// Ordem: Codigo da Forma
			
			If MsSeek(xFilial("JAO")+JA6->JA6_FORCOM+JAQ->JAQ_FORMA)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se o tempo decorrido desde a comunicacao com o candidato for maior que ³
				//³ o prazo estabelecido para retorno, atualiza o Status para que proceda  ³
				//³ Intervencao Manual(03)												   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nQtdHoras > JAO->JAO_RETORN
					
					dbSelectArea("JAV") // Candidato X Fases do vestibular
					
					RecLock("JAV",.F.)
					
					JAV->JAV_STATUS := "03"
					
					JAV->(MsUnLock())
					
				EndIf
				
			EndIf
			
			dbSkip()
			
		Enddo
		
	EndIf
	
Enddo

Return(Nil)
/*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A170TudoOkºAutor  ³Denis Dias          º Data ³  12/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua Verificacoes na rotina inicial                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A170TudoOk( cProcesso, cFase, cCurso, cChamada, cCodAl, cNomeAl)
Local lRet := .T.

cNomCand := cNomeAl
cCodCand := cCodAl
oNomeCand:Refresh()
oNomeCand:SetFocus()
oListAl:Refresh()
oListAl:SetFocus()

if Empty(cCurso)
	cCurso  := Space(TamSX3("JAH_CODIGO")[1])
endif

JAV->( dbSetOrder(1) )
lRet := JAV->( dbSeek( xFilial("JAV")+cCodAl+cProcesso+cFase+cCurso ) ) // Verifica se Processo Seletivo encontra-se
if !lRet
	Aviso(STR0022,STR0023, {"OK"})
	lRet := .F.
endif

dbSelectArea("JAX")	// Candidatos X Opcoes de Cursos
dbSetOrder(1)		// Candidato X Item X Codigo do Curso

If dbSeek(xFilial("JAX")+cCodCand+cOpcao)
	If !( JAX->JAX_CODCUR >= cCurso .And. JAX->JAX_CODCUR <= cCurso )
		lRet := .F.
	EndIf
EndIf

dbSelectArea("JAV") // Candidato X Fases do vestibular

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |AC170FilAlºAutor  ³Denis Dias          º Data ³  13/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua filtros distintos conforme seleção de informações    º±±
±±º          ³na tela incial                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educaional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC170FilAl(aListAluno, cProc, cFase, cCurso, lRefresh, nType)
Local cQuery       	:= ""
Local cArqTrbAl    	:= CriaTrab(,.F.) // Cria Arquivo de trabalho Temporario
Local cLengend      := ""
Local cNomCan       := ""

Default lRefresh := .F.

cQuery := "SELECT JA1.JA1_CODINS, "
cQuery += "JA1.JA1_NOME, JAV.JAV_STATUS "
cQuery += "FROM "+RetSqlName("JA1")+" JA1, "+RetSqlName("JAV")+" JAV, "+RetSqlName("JA6")+" JA6 "
cQuery += "WHERE JA1.JA1_FILIAL='"+xFilial("JA1")+"' "
cQuery += "AND 	JA1.D_E_L_E_T_<>'*' "
cQuery += "AND 	JAV.JAV_FILIAL='"+xFilial("JAV")+"' "
cQuery += "AND 	JAV.D_E_L_E_T_<>'*' "
cQuery += "AND 	JA6.JA6_FILIAL='"+xFilial("JA6")+"' "
cQuery += "AND 	JA6.D_E_L_E_T_<>'*' "
cQuery += "AND 	JA1.JA1_CODINS = JAV.JAV_CODCAN "
cQuery += "AND 	JA6.JA6_CODIGO = JAV.JAV_CODPRO "
if !Empty(cNomCand)
	cQuery += "AND 	JA1.JA1_NOME LIKE '"+Alltrim(cNomCand)+"%' "
endif
cQuery += "AND 	JAV.JAV_PROCES <> '' "
if !Empty( cProc )
	cQuery += "AND 	JA6.JA6_CODIGO = '"+cProc+"' "
endif
if !Empty( cFase )
	cQuery += "AND 	JAV.JAV_CODFAS = '"+cFase+"' "
endif
if !Empty( cCurso )
	cQuery += "AND 	JAV.JAV_CODCUR = '"+cCurso+"' "
endif
if !Empty( cChamad )
	cQuery	+= "AND JAV.JAV_CHAMAD = '"+cChamad+"' "
endif
cQuery += "AND 	JAV.JAV_STATUS <> '' "
cQuery += "GROUP BY "
cQuery += "JA1.JA1_CODINS, "
cQuery += "JA1.JA1_NOME, JAV.JAV_STATUS "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrbAl, .F., .F. )

aListAluno := {}

(cArqTrbAl)->( dbGoTop() )
while (cArqTrbAl)->( !eof() )
	Do case
		Case (cArqTrbAl)->JAV_STATUS == "01"
			cLengend := oGreen
		Case (cArqTrbAl)->JAV_STATUS == "02"
			cLengend := oBlue
		Case (cArqTrbAl)->JAV_STATUS == "03"
			cLengend := oYellow
		Case (cArqTrbAl)->JAV_STATUS == "04"
			cLengend := oRed
	EndCase
	aAdd( aListAluno, { cLengend,(cArqTrbAl)->JA1_CODINS, (cArqTrbAl)->JA1_NOME } )
	(cArqTrbAl)->( dbSkip() )
end
(cArqTrbAl)->( dbCloseArea() )

if lRefresh
	Do Case
		case nType = 1
			cNomCand    := Space(TamSX3("JA1_NOME")[1])     // Nome Candidatos
			cCodCand    := Space(TamSX3("JA1_CODINS")[1])   // Nome Candidatos
			If Empty(cCurso)
				cCurso 		:= Space(TamSX3("JAH_CODIGO")[1])
			Endif
		case nType = 3
			cNomCand    := Space(TamSX3("JA1_NOME")[1])     // Nome Candidatos
			cCodCand    := Space(TamSX3("JA1_CODINS")[1])   // Nome Candidatos
			If Empty(cCurso)
				cCurso 		:= Space(TamSX3("JAH_CODIGO")[1])
			Endif
			oCurso:Refresh()
			oOpcao:SetFocus()
		case nType = 4 .and. Empty(cNomCand)
			cNomCand    := Space(TamSX3("JA1_NOME")[1])     // Nome Candidatos
			cCodCand    := Space(TamSX3("JA1_CODINS")[1])   // Nome Candidatos
			oListAl:SetFocus()
		case nType = 4 .and. !Empty(cNomCand)
			oListAl:SetFocus()
		case nType = 5
			cNomCand    := Space(TamSX3("JA1_NOME")[1])     // Nome Candidatos
			cCodCand    := Space(TamSX3("JA1_CODINS")[1])   // Nome Candidatos
			oListAl:SetFocus()
	EndCase
	JA1->( dbSetOrder(1) )
	if JA1->( dbSeek( xFilial("JA1")+cCodCand ) )
		cNomCan := Alltrim(JA1->JA1_NOME)
		if cNomCan # Alltrim(cNomCand)
			cCodCand    := Space(TamSX3("JA1_CODINS")[1])
		else
			cCodCand    := cCodCand
		endif
	endif
	if !Empty(cCodCand)
		if Len(aListAluno) > 0
			aListAluno := ASort( aListAluno,,, {|x,y| x[3] < y[3] } )
			lRetFunc := .T.
			oListAl:SetArray(aListAluno)
			oListAl:bLine := { || {	aListAluno[oListAl:nAt,1],aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3] }}
			oListAl:blDblClick := { || A170TudoOk(cProc, cFase, cCurso, cChamad, aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3] ) }
			oListAl:Refresh()
		endif
	else
		if nType = 4 .and. !Len(aListAluno) > 0
			aListAluno := {}
		endif
		aAdd( aListAluno, { Space(Tamsx3("JA1_FILIAL")[1]),;
		Space(Tamsx3("JA1_CODINS")[1]),;
		Space(Tamsx3("JA1_NOME")[1]) } )	
		oListAl:SetArray(aListAluno)
		oListAl:bLine := { || {	aListAluno[oListAl:nAt,1],aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3] }}
		oListAl:blDblClick := { || A170TudoOk(cProc, cFase, cCurso, cChamad, aListAluno[oListAl:nAt,2],aListAluno[oListAl:nAt,3] ) }
		oListAl:Refresh()
	endif
endif

dbSelectArea("JAI")
dbSelectArea("JAV")
dbSelectArea("JA1")
dbSelectArea("JAH")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJustaSX  ºAutor  ³Denis Dias          º Data ³  14/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Dicionário de Dados                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local i 	:= 0
Local aAux  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CRIA CONSULTA SXB J51 - CLONE DA JAH                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SXB")
dbSetOrder(1)

IF SXB->( !dbSeek( "J51" ) )
	SXB->( dbSeek( "JAH" ) )
	While SXB->( !Eof() .and. Alltrim(XB_ALIAS) == "JAH" )
		nRecno := SXB->( Recno() )
		
		aAux := {}
		for i := 1 to SXB->( FCount() )
			aAdd( aAux, SXB->( FieldGet(i) ) )
		next i
		
		RecLock( "SXB", .T. )
		for i := 1 to SXB->( FCount() )
			if Alltrim( SXB->( FieldName(i) ) ) == "XB_ALIAS"
				SXB->XB_ALIAS	:= "J51"
			else
				SXB->( FieldPut(i, aAux[i]) )
			endif
		next i
		SXB->( MsUnlock() )
		
		SXB->( dbGoTo( nRecno ) )
		SXB->( dbSkip() )
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³inclui novos retornos no SXB J51       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SXB->( ! dbSeek("J51   502") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "J51"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_CONTEM	:= "JAH->JAH_DESC"
	SXB->XB_WCONTEM	:= "JAH->JAH_DESC"
	SXB->( msUnlock() )
endif


SX3->(DBSetOrder(2))

If SX3->(DBSeek("JAV_STATUS")) .AND. SX3->X3_VISUAL == "V"
	
	RecLock("SX3", .F.)
	Replace SX3->X3_VISUAL  With " ", ;
	SX3->X3_CBOX    With "01=NÃO COMUNICADO;02=COMUNICADO DA APROVAÇÃO;03=AGUARDANDO INTERVENÇÃO MANUAL;04=FINALIZADO PROCESSO DE COMUNICAÇÃO", ;
	SX3->X3_CBOXSPA With "01=NO COMUNICADO;02=COMUNICADO DE LA APROBACION;03=ESPERANDO INTERVENCION MANUAL;04=PROCESO DE COMUNICACION FINALIZADO", ;
	SX3->X3_CBOXENG With "01=NOT NOTICED;02=APPROVAL NOTICE;03=WAITING FOR MANUAL INTERFERENCE;04=ENDING COMMUNICATION PROCESS"
	SX3->(MsUnLock())
	
EndIf

Return

