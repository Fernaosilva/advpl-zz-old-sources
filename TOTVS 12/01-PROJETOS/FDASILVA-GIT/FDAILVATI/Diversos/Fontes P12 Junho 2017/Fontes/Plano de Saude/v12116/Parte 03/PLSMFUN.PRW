#INCLUDE "plsmfun.ch"
#INCLUDE "PLSMCCR.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "PLSMCCR.CH" 
#INCLUDE "TOPCONN.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE 'APWEBEX.CH'
#INCLUDE 'fileio.ch'

STATIC aDadUsr   := {}
STATIC aDadRda   := {}
STATIC aDadGen   := {}
STATIC __aTipTab := {}
STATIC cChaveTab := "SAUDE"//chave das tabelas que serao geradas
STATIC cPath     := "\TabelasBanco\"//diretorio aonde as tabelas serao geradas
STATIC cSenhaGer := "SAUDETAB201003"//senha de geracao do arquivo MZP
STATIC cDirRaiz  := "\TabelasBaseDemoSAUDE\"//caminho no servidor que serao descompactadas as tabelas
STATIC cArqMZIP  := "SAUDEPROTHEUS.MZP"//nome do arquivo MZP
STATIC aBuffer	 := {}

#define __aCdCri032 {"540",STR0001} //"Erro controlado SIGAPLS."
#define __aCdCri095 {"541",STR0002} //"Operador do sistema nao habilitado a acessar o usuario."
#define __aCdCri180 {"09G",STR0207} //"Não existe Vigência Ativa para esta rede de atendimento para a operadora informada"
#define __aCdCri500 {"011","O produto do beneficiario nao atende a esta cidade ou estado, verifique a area de abrangencia do plano."}
#define __aCdCri09S {"09S",STR0241} //"Quantidade de dias permitido para execução da guia foi ultrapassado"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSPOSCONT ³ Autor ³ Tulio Cesar          ³ Data ³ 08.05.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Posiciona tabelas default em relacao ao contratos.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 5.08                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cMatric    -> Matricula da Familia                            ³±±
±±³            ³ lHelp      -> Exibir help ou nao caso haja NC                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPOSCont(cMatric,lHelp)
DEFAULT lHelp   := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na Familia...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->(DbSetOrder(1))
If ! BA3->(MsSeek(xFilial("BA3")+Subs(cMatric,1,14)))
   If lHelp
      Help("",1,"PLSPOSC01")
   Endif
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto da familia...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BI3->(DbSetOrder(1))

If ! BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODPLA+BA3_VERSAO)))

   If lHelp
       Help("",1,"PLSPOSC02")
   Endif

   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na forma de pagamento da familia...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BJ3->(DbSetOrder(1))

If ! BJ3->(MsSeek(xFilial("BJ3")+BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)+BA3->BA3_FORPAG))
   If lHelp
      Help("",1,"PLSPOSC03")
   Endif
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agora busco a forma de pagamento do contrato...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BJ1->(DbSetOrder(1))

If ! BJ1->(MsSeek(xFilial("BJ1")+BA3->BA3_FORPAG))
   If lHelp
      Help("",1,"PLSPOSC04")
   Endif
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Todos os arquivos foram posicionados...                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSDIFANOS ³ Autor ³ Tulio Cesar          ³ Data ³ 08.05.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a quantidades de meses ou anos entre dois meses/anos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 5.08                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cAnoIni    -> Ano Inicial                                     ³±±
±±³            ³ cMesIni    -> Mes Inicial                                     ³±±
±±³            ³ cAnoFin    -> Ano Final                                       ³±±
±±³            ³ cMesFin    -> Mes Final                                       ³±±
±±³            ³ cModelo    -> (M) retorna a quantidade de meses               ³±±
±±³            ³               (A) retorna a quantidade de anos                ³±±
±±ÀÄÄÄ ÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSDIFANOS(cAnoIni,cMesini,cAnoFim,cMesFim,cModelo)

LOCAL nAnos   := Val(cAnoFim)-Val(cAnoIni)
LOCAL nMeses  := Val(cMesFim)-Val(cMesIni)
LOCAL nRes

If     nMeses > 0
       nRes    := (nAnos*12)+nMeses
ElseIf nMeses < 0
       nRes    := (nAnos*12)-ABS(nMeses)
ElseIf nMeses == 0
       nRes    := nAnos*12
Endif

Return(IF(cModelo=="M",nRes,nRes/12))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSSTRMES  ³ Autor ³ Tulio Cesar          ³ Data ³ 08.05.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o Mes de uma expressao data.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 5.08                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ dData      -> Data                                            ³±±
±±ÀÄÄ ÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSSTRMES(dData)
Return(subs(dtos(dData),5,2))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSSTRANO  ³ Autor ³ Tulio Cesar          ³ Data ³ 08.05.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a Ano de uma expressao data.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 5.08                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ dData      -> Data                                            ³±±
±±³            ³ lAno2000   -> True -> 4 Digitos | False 2 Digitos             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSSTRANO(dData,lAno2000)

Default lAno2000 := .F.

If ! lAno2000
   cRet := subs(dtos(dData),3,2)
Else
   cRet := subs(dtos(dData),1,4)
Endif

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSVALCOB  ³ Autor ³ Tulio Cesar          ³ Data ³ 08.05.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Busca o Valor de Cobranca                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 5.08                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cMatric    -> Matricula do Usuario                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVerCob()
LOCAL cMatric := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
LOCAL cAno
LOCAL cMes
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca dados dos parametros pelo usuario...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Pergunte("PLSCOB",.T.)
   Return
Endif

cAno       := mv_par01
cMes       := mv_par02
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao de cobranca...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSVLRCOB(cMatric,cAno,cMes,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsCabItem³Autor  ³ Eduardo Motta               ³ Data ³ 18.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para geracao de MODELO 3 com VIS/INC/ALT/EXC               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PlsCabItem(cAlias1,cTitulo,cAlias2,nOrdem2,cChav2,cCond2,aChavCab)³±±
±±³ cAlias1  ³Alias do cabecalho                                                ³±±
±±³ cTitulo  ³Titulo da Janela                                                  ³±±
±±³ uAlias2  ³Alias dos itens do cabecalho                                      ³±±
±±³ uOrdem2  ³Numero da ordem do arquivo de cabecalho                           ³±±
±±³ cChav2   ³Chave com o conteudo do cabecalho a pesquisar nos itens           ³±±
±±³ uCond2   ³String contendo as variaveis a comparar com o cChav2              ³±±
±±³ aChavCab ³Array contendo os campos e variaveis do cabecalho a gravar no item³±±
±±³bLDblClick³Code block com evento a executar quando se der double click na GD ³±±
±±³bSaidaDlg ³Code block contendo funcao a executar na saida do dialogo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
OBS: Quando for uma enchoice para varias getdados a estrutura de algumas variaveis mudam:
uAlias2 - array - [1]-Alias [2]-Descricao do Folder [3]-Code block com evento gotfocus [4]-code block evento lostfocus [5]-bFilter [6]-Menu
uOrdem2 - array - Ordem de cada alias referenciado no uAlias2
uCond2  - array - Condicao para cada alias referenciado no uAlias2s

Exemplo:
Ver Fonte: PLSA350.PRW (Exemplo com varias GetDados e controle de GOTFOCUS e LOSTFOCUS)
           PLSA380.PRW (Exemplo simples, com 1 enchoice e 1 getdados)


/*/
Function PlsCabItem(cAlias1,cTitulo,uAlias2,uOrdem2,uChav2,cCond2,aChavCab,bLDblClick,bSaidaDlg,xAutoCab,xAutoItens,xOpcAuto,nReg,bAfterUpt,bFunDel,aButtons,bInit,lForce,lReadOnly,lRotAux,aRotAux,lSemaforo)
LOCAL  cFiltro   := ""
LOCAL nTamRot
Local nI			:= 1

Private aRotina := {	{ STR0133	, 'AxPesqui'	, 0 , K_Pesquisar  },;
                      	{ STR0134	, 'MntPlsCI'	, 0 , K_Visualizar },;
                        { STR0135	, 'MntPlsCI'	, 0 , K_Incluir    },;
                        { STR0136	, 'MntPlsCI'	, 0 , K_Alterar    },;
                        { STR0137	, 'MntPlsCI'	, 0 , K_Excluir    } }
Private cCadastro  := cTitulo
Private uAliasItem := uAlias2

Private uOrdemItem := uOrdem2
Private uKeyItem   := uChav2
Private cCondItem  := cCond2
Private aKeyCab    := aChavCab
Private bDoubleCli := bLDblClick
Private bExitDlg   := bSaidaDlg
Private lFolder    := (Valtype(uAlias2)=="A")   // se o conteudo de uAlias2 for array e' porque tem varias itens para o mesmo cabecalho
Private lRotAuto   := (xAutoCab<>Nil)
Private aAutoCab   := xAutoCab
Private aAutoItens := xAutoItens
Private nOpcAuto   := xOpcAuto
PRIVATE xAfterUpt  := bAfterUpt
PRIVATE xbFunDel   := bFunDel
PRIVATE xaButtons  := {}
DEFAULT aButtons   := {}
Private bInitDlg   := bInit
Private lForceGRV  := lForce
PRIVATE xSemaforo  := lSemaforo

DEFAULT bFunDel := { || .T. }
DEFAULT lForce  := .F.
DEFAULT lSemaforo	:= .F.
Default lRotAux := .F.
DEFAULT lReadOnly := .F.
DEFAULT aRotAux    := {}

If lRotAux == .T.

	If cAlias1 == 'BSW'
		aadd(aRotina, {"Alterar Senha" , 'PLSPORSEN(Nil,"BSW_SENHA")', 0,6})
	else
		aadd(aRotina, {"Vinculo TISS" , "MsgRun('',,{||PLVINCTIS('BAQ',BAQ->BAQ_CODESP, 1)})", 0 ,K_Visualizar})
		aadd(aRotina, {"Excluir Vinculo TISS" , "MsgRun('',,{||PLVINCTIS('BAQ',BAQ->BAQ_CODESP, 0)})", 0 ,K_Visualizar})
	endIf

EndIf

nTamRot := Len(aRotAux)
If nTamRot > 0
	For nI := 1 to nTamRot
		aadd(aRotina, aRotAux[nI])
	Next
EndIf 
If lReadOnly
    aRotina   := { { STRPL01	, 'AxPesqui'	, 0 , K_Pesquisar  },;
    			   { STRPL02	, 'MntPlsCI'	, 0 , K_Visualizar }}
Endif
xaButtons := aClone(aButtons)

If ! lRotAuto
	If ExistBlock('PLSMFIL')
		cFiltro:= Execblock('PLSMFIL',.F.,.F.,{cAlias1})
	Endif
	If Val(GetVersao(.F.)) >= 12 //Valida versão 12
		mBrowse(026,001,022,075,cAlias1,,,,,,,,,,,,,,cFiltro)
	Else
		mBrowse(006,001,022,075,cAlias1,,,,,,,,,,,,,,cFiltro)
	Endif
Else
	DbSelectArea(cAlias1)
	If nOpcAuto == K_Alterar .Or. nOpcAuto == K_Excluir
		DbGoTo(nReg)
	Endif

	MsRotAuto(nOpcAuto,aAutoCab,cAlias1)
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ MntPlsCI ³Autor  ³ Eduardo Motta               ³ Data ³ 18.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para manutencao da MODELO 3 gerada pela PlsCabItem         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³MntPlsCI(cAlias,nReg,nOpc)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ MntCabItem                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MntPlsCI(cAlias,nReg,nOpc)
LOCAL I__f := 0
LOCAL aPosObj   := {}
LOCAL aObjects  := {}
LOCAL aSize     := {}
LOCAL aInfo     := {}
Local aDifSize:= {,,,,35,3,,}//array com dimenções para correção de telas na versão 12

LOCAL aPages	:= {}, aTitles:= {}
LOCAL nOpca	 	:= 0
LOCAL oDlg
LOCAL nFolder 	:= If(lFolder,len(uAliasItem),0)
LOCAL nI 		:= 1
LOCAL nJ      	:= 1
LOCAL aAux
LOCAL oFolder
LOCAL bFilter
LOCAL aBotao	:= {}
LOCAL bOKAuto 	:= { || nOpca := 1 }
LOCAL cVldLine
LOCAL cVldDel
LOCAL _nH			:= nil
Local aArea	:= GetArea()
LOCAL lIniPad := Type("nIniPad") <> "U"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis para GetDados...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nOpcx    := nOpc
PRIVATE aObjGD   := {}
PRIVATE oGetDados
PRIVATE aHeader  := {}
PRIVATE aCols    := {}
PRIVATE aChave   := {}
PRIVATE aVetTrab := {}
PRIVATE aHeadF   := {}
PRIVATE aColsF   := {}
PRIVATE aColsAut := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis para Enchoice...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oEnchoice
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for exclusao testa se pode excluir...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Excluir
   If (!Empty(xbFunDel) .AND. !Eval(xbFunDel))
      Return
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lRotAuto
   If nOpc == K_Incluir
      Copy cAlias TO Memory Blank
   Else
       Copy cAlias TO MEMORY
   Endif
Endif

If lFolder
   aHeadF   := Array(nFolder)
   aColsF   := Array(nFolder)
   aVetTrab := Array(nFolder)
   For nI := 1 to nFolder
      aAux := {}
      Store Header uAliasItem[nI,1] TO aHeadF[nI] For .T.
      If nOpc == K_Incluir
      	  If lIniPad 
        	 nIniPad := nI
         EndIf
  	     Store COLS Blank uAliasItem[nI,1] TO aColsF[nI] FROM aHeadF[nI]
      Else
         DbSelectArea(uAliasItem[nI,1])
         DbSetOrder(uOrdemItem[nI])
         If MsSeek(xFilial(uAliasItem[nI,1])+&(uKeyItem[nI]))
            Store COLS uAliasItem[nI,1] TO aColsF[nI] FROM aHeadF[nI] VETTRAB aAux While xFilial(uAliasItem[nI,1]) == &(uAliasItem[nI,1]+"->"+uAliasItem[nI,1]+"_FILIAL") .and. &(cCondItem[nI]) == &(uKeyItem[nI])
	        aVetTrab[nI] := aClone(aAux)
         Else
           If lIniPad 
         		nIniPad := nI
         	 EndIf
	        Store COLS Blank uAliasItem[nI,1] TO aColsF[nI] FROM aHeadF[nI]
	     EndIf
	  EndIf

      If lRotAuto
         aadd(aColsAut,{})
         If Len(aAutoItens[nI]) > 0
            DbSelectArea(uAliasItem[nI,1])
            For nJ := 1 To Len(aColsF[nI])
               aadd(aColsAut[nJ],MSARRAYXDB(aAutoItens[nI,nJ],nil,nOpcAuto,.T.))
            Next
            xAutoItens := aClone(aAutoItens)
            aAutoItens := aClone(aAutoItens[nI])
            aCols   := aClone(aColsF[nI])
            aHeader := aClone(aHeadF[nI])
            MsAuto2Acols()
            aColsF[nI] := aClone(aCols)
            aHeadF[nI] := aClone(aHeader)
            aAutoItens  := aClone(xAutoItens)
            aColsAut[nI]:= aClone(aCols)
         Else
            aColsAut[nI] := {}
            aColsF[nI]   := {}
         EndIf
      Endif
   Next
   If lRotAuto
      aColsAut := aClone(aColsF )
   Endif
Else
   Store Header uAliasItem TO aHeadF For .T.
   If nOpc == K_Incluir
	  Store COLS Blank uAliasItem TO aColsF FROM aHeadF
   Else
 	  DbSelectArea(uAliasItem)
	  DbSetOrder(uOrdemItem)
	  If MsSeek(xFilial(uAliasItem)+&uKeyItem)
	    Store COLS uAliasItem TO aColsF FROM aHeadF VETTRAB aVetTrab While xFilial(uAliasItem) == &(uAliasItem+"->"+uAliasItem+"_FILIAL") .and. &cCondItem == &uKeyItem
     Else
		Store COLS Blank uAliasItem TO aColsF FROM aHeadF
	  EndIf
   EndIf

   If lRotAuto
      aadd(aColsAut,{})
      If Len(aAutoItens[nI]) > 0
         DbSelectArea(uAliasItem)
         For nJ := 1 To Len(aColsF)
            aadd(aColsAut[1],MSARRAYXDB(aAutoItens[1,nJ],nil,nOpcAuto,.T.))
         Next
         xAutoItens := aClone(aAutoItens)
         aAutoItens := aClone(aAutoItens[1])
         aCols      := aClone(aColsF)
         aHeader    := aClone(aHeadF)
         MsAuto2Acols()
         aColsF     := aClone(aCols)
         aHeadF     := aClone(aHeader)
         aAutoItens := aClone(xAutoItens)
         aColsAut[1]:= aClone(aColsF)
      Else
         aColsAut[1]	:= {}
         aColsF   	:= {}
      EndIf

   Endif
EndIf

//Proteção apra caso ele desposicione durante a montagem dos Folders
//Esse desposicionamento estava impactando a rotina de Usuários do Portal (PLSA226)
RestArea(aArea) 

aCols   := {}
aHeader := {}

For nI := 1 to nFolder
   Aadd(aTitles,uAliasItem[nI,2])
   Aadd(aPages,"HEADER 1")
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lRotAuto
	
	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .t. } )

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	If aArea[1] == "BSW" //O a Grid da tela de usuários do portal estava cortando a parte inferior da Grid
		aSize[6] := aSize[6] + 70
	EndIF

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM  aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Enchoice...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Zero();oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,,{aPosObj[1][1],aPosObj[1][2],aPosObj[1][3],aPosObj[1][4]},,,,,,oDlg,,,.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta GetDados...                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFolder
		
		If Val(GetVersao(.F.)) >= 12 //Valida versão 12 
		
			oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlg,,,,.T.,.F.,aPosObj[2,4],aPosObj[2,3]/2.3,)
		Else
			
			oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlg,,,,.T.,.F.,aPosObj[2,4],aPosObj[2,3],)
		EndIf
		
		For nI := 1 to nFolder

			cVldLine 	:= If(ValType(uAliasItem[nI,3])=="C",uAliasItem[nI,3],NIL)
			cVldDel  	:= If(ValType(uAliasItem[nI,4])=="C",uAliasItem[nI,4],NIL)
			bFilter  	:= If(Len(uAliasItem[nI])>=5,uAliasItem[nI,5],NIL)

			aBotao  	:= If(Len(uAliasItem[nI])>=6,aClone(uAliasItem[nI,6]),{})

			if Val(GetVersao(.F.)) >= 12 //Valida versão 12
				oGetDados 	:= TPLSBrw():New(003,003,aPosObj[2][4]-5,(aPosObj[2,3]/2.3) - 20,nil,oFolder:aDialogs[nI],nil,bDoubleCli ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadF[nI],aColsF[nI],.F.,uAliasItem[nI,1],nOpc,uAliasItem[nI,2],nil,nil,nil,aVetTrab[nI],cVldLine,cVldDel,bFilter,,aBotao,,,,,,,,aDifSize) 
			Else
				oGetDados 	:= TPLSBrw():New(003,003,aPosObj[2][4]-5,aPosObj[2][3]/2,nil,oFolder:aDialogs[nI],nil,bDoubleCli ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadF[nI],aColsF[nI],.F.,uAliasItem[nI,1],nOpc,uAliasItem[nI,2],nil,nil,nil,aVetTrab[nI],cVldLine,cVldDel,bFilter,,aBotao)
			Endif

			If ( Len( uAliasItem[nI] ) >= 7 )
				oGetDados:bGotFocus				:= If(ValType(uAliasItem[nI,7])#"B",{||.t.},uAliasItem[nI,7])
				oGetDados:bLostFocus			:= If( Len( uAliasItem[nI] ) >= 8,If(ValType(uAliasItem[nI,8]) # "B",{||.t.},uAliasItem[nI,8]),{||.t.})
			Else
				oGetDados:bGotFocus				:= If(ValType(uAliasItem[nI,3])#"B",{||.t.},uAliasItem[nI,3])
				oGetDados:bLostFocus			:= If(ValType(uAliasItem[nI,4])#"B",{||.t.},uAliasItem[nI,4])
			EndIf

			If ( Len( uAliasItem[nI] ) >= 9 )
				oGetDados:bBeforeEdit			:= If( ValType(uAliasItem[nI,9])#"B",{||.t.},uAliasItem[nI,9] )
			EndIf
			oGetDados:oBrowse:oBrowse:Cargo	:= AllTrim(Str(nI,10))

			aadd(aObjGD,oGetDados)
		Next
		oFolder:bChange := { |nFolder| nIniPad := nFolder }
	Else

		If Val(GetVersao(.F.)) >= 12 // Caso a versao seja maior ou igual a 12
			aDifSize:= {,,,,35,3,,}
			oGetDados := TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],nil  ,oDlg,nil    , bDoubleCli ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadF,aColsF,.F.,uAliasItem,nOpc,cCadastro,nil,nil,nil,aVetTrab,,,,,,,,,,,,,aDifSize)
		Else
			oGetDados := TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],nil  ,oDlg,nil    , bDoubleCli ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadF,aColsF,.F.,uAliasItem,nOpc,cCadastro,nil,nil,nil,aVetTrab)
		EndIf

		//oGetDados := TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],nil  ,oDlg,nil    , bDoubleCli ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadF,aColsF,.F.,uAliasItem,nOpc,cCadastro,nil,nil,nil,aVetTrab)
		oGetDados:oBrowse:oBrowse:Cargo := "1"
		oGetDados:bGotFocus := {||.t.}
		oGetDados:bLostFocus := {||.t.}
		aadd(aObjGD,oGetDados)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa o Dialogo...                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If bInitDlg <> Nil
		Eval(bInitDlg, oDlg, nOpc)
	Endif
	ACTIVATE MSDIALOG oDlg ON INIT (Eval(aObjGD[1]:bGotFocus,aObjGD[1]:oBrowse:oBrowse),Eval({ || EnchoiceBar(oDlg,{|| nOpca := 1,PlsEndBrw(),If(oFolder#nil,/*Eval(aObjGd[oFolder:nOption]:bLostFocus,aObjGd[oFolder:nOption] )*/.t.,.t.),IIf(existblock("PLSMNCIVLD"),Execblock("PLSMNCIVLD",.F.,.F.),.T.),If(Obrigatorio(aGets,aTela),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) },{||oDlg:End()},.F.,xaButtons)  }))
Else
	Eval(bOKAuto)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de gravacao dos dados...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If bExitDlg == NIL  // se nao existir executa procedimento padrao
	If nOpca == K_OK

		// Em alguns casos será necessário o controle de semaforo.
		If xSemaforo
			_nH := PLSAbreSem("PlsCabItem.SMF")
		Endif		
		If ValType(xAfterUpt) == "B"
			Eval(xAfterUpt)
		Endif

		BEGIN TRANSACTION
		PLUPTENC(cAlias,nOpc)
		DbSelectArea(cAlias)

		If lFolder
			For nI := 1 to nFolder
				aChave := PlsSepKey(IndexKey(),"+",cAlias,uAliasItem[nI,1],If(aKeyCab#NIL,aKeyCab[nI],NIL))
				If !lRotAuto
					oGetDados := aObjGD[nI]
					oGetDados:Grava(aChave,lForceGRV)
				Else
					If Len(aColsAut[nI]) > 0
						PLUPTCOLS(uAliasItem[nI,1],aColsAut[nI],aHeadF[nI],aVetTrab[nI],nOpcAuto,aChave)
					EndIf
				Endif
			Next
		Else
			aChave := PlsSepKey(IndexKey(),"+",cAlias,uAliasItem,aKeyCab)
			If ! lRotAuto
				oGetDados:Grava(aChave,lForceGRV)
			Else
				If Len(aColsAut[nI]) > 0
					PLUPTCOLS(uAliasItem,aColsAut[1],aHeadF,aVetTrab,nOpcAuto,aChave)
				EndIf
			Endif
		EndIf
		END TRANSACTION		
		// Em alguns casos será necessário o controle de semaforo.
		If xSemaforo
			PLSFechaSem(_nH,"PlsCabItem.SMF")
		Endif		
	EndIf
Else
	// passa parametros para o COD BLOCK
	// 1=Opcao do aRotina
	// 2=Opcao selecionada na enchoice bar (confirmou=1,cancelou=0)
	// 3=array contendo todos os objetos GETDADOS do dialogo
	Eval(bExitDlg,nOpc,nOpca,aObjGD)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsSepKey ³Autor  ³ Eduardo Motta               ³ Data ³ 18.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna array com as chaves do cabecalho a gravar no   ³±±
±±³          ³item                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PlsSepKey(cString,cSep,cAlias,uAliasItem,aKeyCab)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsSepKey(cString,cSep,cAlias,uAliasItem,aKeyCab)
LOCAL aRet	:= {}
LOCAL nI	:= 0
LOCAL cStr	:= ""
LOCAL cCar	:= ""
If aKeyCab == Nil
   cString := StrTran(cString,cAlias+"_",uAliasItem+"_")
   For nI := 1 to Len(cString)
      cCar := SubStr(cString,nI,1)
      cStr+=If(cCar#cSep,cCar,"")
      If cCar == cSep .or. nI == Len(cString)
         If "_FILIAL" $ cStr
            aadd(aRet,{cStr,xFilial(uAliasItem)})
         Else
            aadd(aRet,{cStr,&("M->"+cAlias+SubStr(cStr,4))})
         EndIf
         cStr := ""
      EndIf
   Next
Else
   For nI := 1 to len(aKeyCab)
      aadd(aRet,{aKeyCab[nI,1],&(aKeyCab[nI,2])})
   Next
EndIf
Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsSeek   ³Autor  ³ Eduardo Motta               ³ Data ³ 04.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que faz a pesquisa no arquivo verificando se existe, seme- ³±±
±±³          ³lhante o EXISTCPO, mas deixa posicionado e tambem iguala uma      ³±±
±±³          ³variavel a um campo do arquivo.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PlsSeek(cAlias,nOrd,cKey,cVarDest,cCpoOri)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias  - Alias a pesquisar                                       ³±±
±±³          ³nOrd    - Ordem a pesquisar, se for omitido se considera a atual  ³±±
±±³          ³cKey    - Conteudo a pesquisar, se omitido se considera o READVAR ³±±
±±³          ³cVarDest- Variavel a receber o conteudo do campo                  ³±±
±±³          ³cCpoOri- Nome do campo a enviar o seu conteudo a cVarDest         ³±±
±±³          ³lHelp  - Informa se o Help sera mostrado caso o retorno seja .F.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
CODIGO SEMELHANTE AO EXISTCPO com a diferenca que deixa posicionado o arquivo e iguala
uma variavel a determinado campo, foi desenvolvido para facilitar o uso em casos que se precisa,
por exemplo, digitar o CODIGO DO CLIENTE e em outro campo aparecer o NOME, no caso se for feito
com gatilho sao feitos 2 MsSeeks no alias, pois como o ExistCpo nao deixa posicionado e o gatilho
tem que dar outro SEEK.
/*/
Function PlsSeek(cAlias,nOrd,cKey,cVarDest,cCpoOri,lHelp)
LOCAL aAliasAnt := GetArea()
LOCAL lRet := .T.
LOCAL nI
LOCAL aVarDest := {}
LOCAL aCpoOri  := {}
cKey := If(cKey==Nil,&(ReadVar()),cKey)
lHelp := If(lHelp==NIL,.T.,lHelp)
DbSelectArea(cAlias)
If nOrd # Nil
   DbSetOrder(nOrd)
EndIf
If !MsSeek(xFilial(cAlias)+cKey)
   If lHelp
      HELP(" ",1,"REGNOIS")
   EndIf
   lRet := .F.
EndIf
If cVarDest # NIL .and. cCpoOri # NIL
   aVarDest := SepStr(cVarDest,",")
   aCpoOri  := SepStr(cCpoOri,",")
   For nI := 1 to Len(aVarDest)
      &(aVarDest[nI]) := &(aCpoOri[nI])
   Next
EndIf

RestArea(aAliasAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³SepStr    ³Autor  ³ Eduardo Motta               ³ Data ³ 30.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³separa string retornando array de acordo com o delimitador        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SepStr(cStr,cDelimi)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ PlsSeek                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SepStr(cStr,cDelimi)
LOCAL aRet := {}
LOCAL nI
LOCAL cCar
LOCAL cCampo := ""

For nI := 1 to Len(cStr)
   cCar := SubStr(cStr,nI,1)
   If cCar == ","
      aadd(aRet,cCampo)
      cCampo := ""
   Else
      cCampo+=cCar
   EndIf
Next
aadd(aRet,cCampo)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsFaixaEt³Autor  ³ Eduardo Motta               ³ Data ³ 13.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a faixa etaria pertencente a idade fornecida.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PlsFaixaEt(nIdade)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nIdade - Idade que se deseja obter a faixa etaria                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsFaixaEt(nIdade)
LOCAL aArea := sGetArea()
LOCAL cFaixa
Private Inclui := .F.
sGetArea(aArea,"BL9")
BL9->(DbSetOrder(1))
BL9->(MsSeek(xFilial()))
While !BL9->(Eof()) .and. BL9->BL9_FILIAL == xFilial("BL9")
   M->BL9_IDADEI := CriaVar("BL9_IDADEI",.T.)
   If nIdade >= M->BL9_IDADEI .and. nIdade <= BL9->BL9_IDADEF
      cFaixa := BL9->BL9_SEQUEN
      Exit
   EndIf
   BL9->(DbSkip())
EndDo
sRestArea(aArea)
Return cFaixa
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PlsIncre  ³Autor  ³ Eduardo Motta               ³ Data ³ 12.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz o incremento de um campo em uma GETDADOS                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsIncre(_cCampo, _oObj , lConDel, cExpCond)
LOCAL _nTam      := TamSX3(_cCampo)[1]
LOCAL _cRet      := StrZero(1,_nTam)
LOCAL _nInd      := 1
LOCAL _nPos      := 0
LOCAL _cMaior    := PadL('0', _nTam, '0')
LOCAL _cAux
LOCAL _aAux      := {}
LOCAL _aHeader	 := {}
LOCAL bCond

Default lConDel  := .T.
Default cExpCond := ""

bCond := "{||" + cExpCond + "}"

If Type('aCols') == "A"

	If Type('oObj') == "O" .And. ValType(_oObj) <> "O"
	   _aAux	:= aClone(oObj:aCols)
	   _aHeader := aClone(oObj:aHeader)

	ElseIf ValType(_oObj) <> "O"
	   _aAux    := aClone(aCols)
  	   _aHeader := aClone(aHeader)

	Else
		_aAux	 := aClone(_oObj:aCols)
	   	_aHeader := aClone(_oObj:aHeader)

	Endif

   _nPos    := PLRETPOS(_cCampo,_aHeader,.F.)

Endif

If ( _nPos > 0 )
	For _nInd := 1 To Len(_aAux)
		If Len(_aAux[_nInd])< _nPos .or. ValType(_aAux[_nInd,_nPos])#"C"
			Loop
		EndIf

		// So considera linhas do acols que possuir a coluna a ser incrementada preenchida.
		// Acols com filtro geram linhas vazias e estas linhas estão quebrando a sequencia da forma como foi implementada.
		If Empty(_aAux[_nInd,_nPos])
			Loop
		Endif

		//Verifica se atende condicao passada como parametro
		If !Empty(cExpCond) .And. ! Eval(&bCond)
			Loop
		EndIf

		_cAux := _aAux[_nInd,_nPos]
		If _cAux > _cMaior .And. (Len(_aAux[_nInd])#Len(_aHeader)+1 .or. ! _aAux[_nInd,Len(_aHeader)+1] .or. !lConDel)
			_cMaior := _cAux
		EndIf
	Next
	_cRet   := PadL(Soma1(_cMaior), _nTam,'0')
Endif

Return(_cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSSQLCOLS³Autor  ³ Tulio e Eduardo             ³ Data ³ 24.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta expressao SQL para utilizacao da STORE COLS                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ PLSMGER.CH COMANDO STORE COLS TOPCONN                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSSQLCols(aHeader,aCols,cAlias,cWhere,aVetTrab)
LOCAL cSQL
LOCAL nI
LOCAL aArea        := GetArea()
PRIVATE lPlsSQLCls := .T.
PRIVATE Inclui     := .F.
DEFAULT aVetTrab   := {}

#IFDEF TOP

aVetor := {}
SX3->(DbSetOrder(2))
cSQL := "SELECT "
For nI := 1 To Len(aHeader)
    If aHeader[nI,10] <> "V"
       cSQL += aHeader[nI,2]+","
    Else
       SX3->(MsSeek(aHeader[nI,2]))
       If "PLSPOSIC" $ SX3->X3_RELACAO
          aadd(aVetor,&(AllTrim(SX3->X3_RELACAO)))

          cSQL += aVetor[Len(aVetor),4]+" "+aVetor[Len(aVetor),7]+","
       Endif
    Endif
Next

cSQL := Subs(cSQL,1,Len(cSQL)-1)

cSQL += " FROM "+RetSQLName(cAlias)+" "+cAlias

For nI := 1 To Len(aVetor)
    cSQL += ", "+RetSQLName(aVetor[nI,1])+" "+aVetor[nI,1]
Next

cSQL += " WHERE "+cWhere+" AND "+cAlias+".D_E_L_E_T_ = ' ' "

For nI := 1 To Len(aVetor)
    cSQL += " AND "+aVetor[nI,3]+ " = "+aVetor[nI,5]+" AND "+aVetor[nI,1]+".D_E_L_E_T_ = ''"
Next

cSQL += " ORDER BY "+&(cAlias)->(IndexKey())

cSQL := PLSAvaSQL(cSQL)
TCQUERY cSQL New ALIAS "TrbCols"

DbSelectArea("TrbCols")

DBEval({|| AaDd(aCols,{}),aEval(aHeader,{|eH|;
            AaDd(aCols[len(aCols)],If(Empty(FieldPos(AllTrim(eH [2 ]))),CriaVar(AllTrim(eH [2 ])),FieldGet(FieldPos(AllTrim(eH [2])))))}),;
           AaDd(aCols[len(aCols)],.f.), If(ValType(aVetTrab)=="A",aadd(aVetTrab,Recno()),nil) },nil, nil,nil, nil, nil)

TrbCols->(DbCloseArea())
RestArea(aArea)

#ELSE
   PLSRelTop()
#ENDIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSPOSIC  ºAutor  ³Tulio Cesar         º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posicine do PLS                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSPOSIC(cAlias,nOrdem,cChavePes,cConteud,cChaveOri,cAliasPos,cCampo)
LOCAL cRet
LOCAL cSQLExp
LOCAL cTypeRet

If Type("lPlsSQLCls") = "L" .And. lPlsSQLCls
   cTypeRet := "A"
Else
   cRet    := Posicione(cAlias,nOrdem,xFilial(cAlias)+&(cAliasPos+"->("+cChavePes+")"),cConteud)
   cTypeRet := "E"
Endif

Return(IF(cTypeRet=="A",{cAlias,nOrdem,cChavePes,cConteud,cChaveOri,cAliasPos,cCampo},cRet))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAbreSemºAutor  ³Tulio Cesar         º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Abre arquivo solicitado                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSAbreSem(cFile,lTenta)
LOCAL nH
LOCAL uRet 		:= 1
LOCAL lOk 		:= .F.
LOCAL cLog 		:= ""
LOCAL nHoraBase := Seconds()
DEFAULT lTenta 	:= .T.

If GetNewPar("MV_PLSMDSF","0") == "1"

   cLog += "-> " + STR0121+DtoC( Date() ) + STR0122 + Time() + STR0123+Funname()+Chr(13) + Chr(10)  //"Entrou no AbreSem Data : "###" Hora : "###" Funcao: "

   While !( lOk := LockByName(cFile,.T.,.F.) )
	     If !lTenta
		    EXIT
     	 Endif
     	 cLog := "-> " + STR0124+DtoC( Date() ) + STR0122 + Time() + STR0123+Funname()+Chr(13) + Chr(10)  //"Preso no semaforo : "###" Hora : "###" Funcao: "

	     Sleep(200) // Espera < 1/4 de segundo
	     If KillApp()
		    // Se alguem derrubar a thread pelo Monitor do Protheus OU
		    // mandar o serviço do protheus "baixar", a funcao retorna .T.
		    // e a gente sai do looping com uma ocorrencia de erro
		    cLog += "-> " + "UserException : "+AllTrim(Str(Seconds()-nHoraBase,12,3))+STR0126+ Chr(13) + Chr(10)  //" segundos."
   			If PLSLGPLS()
   				coNout(cLog)
		    Endif
		    UserException(STR0087+cFile+"] ***") //"*** Processo Interrompido em PLSAbreSem : Semaforo ["
	     Endif

   Enddo
   If lOk
   		uRet := 1
   Else
   		uRet := 0
   Endif
   cLog += "-> " + STR0125+AllTrim(Str(Seconds()-nHoraBase,12,3))+STR0126+ Chr(13) + Chr(10)  //"Saiu no AbreSem : "###" segundos."
   If PLSLGPLS()
   		coNout(cLog)
   Endif
Else
   If  lTenta
       While (nH := FCreate(cFile)) == -1
             Sleep(200)
       Enddo
   Else
       If (nH := FCreate(cFile)) == -1
          Return(0)
       Endif
   Endif
   uRet := nH
Endif

Return uRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSFechaSem ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Fecha arquivo                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSFechaSem(nH,cFile)
DEFAULT cFile := ""
If GetNewPar("MV_PLSMDSF","0") == "1"
   UnLockByName(cFile) // Libera Lock
Else
   FCLOSE(nH)
   If ValType(cFile) == "C"
      Ferase(cFile)
   Endif
Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAltEnc   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica estrutura de um determinado alias                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSAltEnc(cAlias)
LOCAL aStruc
LOCAL nI
LOCAL lRet   := .F.

DbSelectArea(cAlias)
aStruc := DbStruct()

For nI := 1 To Len(aStruc)
    If Type("M->"+AllTrim(aStruc[nI,1])) == aStruc[nI,2] .Or. (aStruc[nI,2] == "M" .And. Type("M->"+AllTrim(aStruc[nI,1])) == "C")
       If !( &(AllTrim(aStruc[nI,1])) == &("M->"+AllTrim(aStruc[nI,1])) )
          lRet := .T.
          Exit
       Endif
    Endif
Next

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlsProcTDE ³ Autor ³ Michele Tatagiba    ³ Data ³ 23.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Edita itens da TDE                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsProcTDE(aHeadTDE,aColsTDE,aVetTDE,nOpc,bScan,bFilter,cAlias,aVet,cValida,cCodOpc,cCodTab)
Local oDlg
Local nPos        := 1
Local nI,nJ,nInd
Local nOpca       := 0
Local oScroll
Local oBtnBaca
Local nTamCols
Private oGet
Private aHeader   := aClone(aHeadTDE)
Private aCols     := aClone(aColsTDE)
Private aVetConf  := aClone(aVet)
Private lCarTDE   := .F.
Private lConfirma := .F.
//DEFAULT lValida   := .F.

   If Len(aVetConf) == 0
      aadd(aVetConf,{cCodOpc,cCodTab,lConfirma})
      nPos := 1
   Else
      nPos := ascan(aVetConf,{|x| x[1]==cCodOpc .and. x[2]==cCodTab } )
      If nPos == 0
         aadd(aVetConf,{cCodOpc,cCodTab,lConfirma})
         nPos := Len(aVetConf)
      Endif
   Endif

   If !aVetConf[nPos,3] .And. (nOpc == K_Incluir .Or. (nOpc == K_Alterar .And. aScan(aCols,bScan)==0))

      lCarTDE  := .T.
      nTamCols := Len(aCols)

      DbSelectArea("BD4")
      BD4->(DbSetOrder(2))
      If BD4->(MsSeek(xFilial("BD4")+cCodOpc+cCodInt+cCodTab))

         If Len(aCols) == 0
            nJ := 1
         Else
            nJ := Len(aCols)+1
         Endif

         While xFilial("BD4") == BD4->BD4_FILIAL .and. cCodInt+cCodTab == BD4->BD4_CODTAB .and. cCodOpc == BD4->BD4_CODPRO

               If nTamCols < nJ
                  aadd(aCols,{})
                  nTamCols := Len(aCols)
                  nInd     := 1

                  For nInd :=  1 To Len(aHeader)+1
                      aadd(aCols[nTamCols],nInd)
                      If nInd <= Len(aHeader)
                         aCols[nTamCols,nInd] := CriaVar(aHeader[nInd,2])
                         If Subs(aHeader[nInd,2],5,6) == "DESCRI"
                            aCols[nJ,nInd] := Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_DESCRI")
                         Endif
                         If Subs(aHeader[nInd,2],5,6) == "UNIDAD"
                            aCols[nJ,nInd] := Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_UNIDAD")
                         Endif
                      Else
                         aCols[nTamCols,nInd] := .F.
                      Endif
                  Next
               Else
                  aCols[nJ,1] := CriaVar(aHeader[1,2])
                  aCols[nJ,2] := CriaVar(aHeader[2,2])
                  For nI := 1 to Len(aHeader)
                      If Subs(aHeader[nI,2],5,6) == "CODREC"
                         aCols[nJ,nI] := BD4->BD4_CODIGO
                      Endif
                      If Subs(aHeader[nI,2],5,6) == "DESCRI"
                         aCols[nJ,nI] := Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_DESCRI")
                      Endif
                      If Subs(aHeader[nI,2],5,6) == "VALREF"
                         aCols[nJ,nI] := BD4->BD4_VALREF
                      Endif
                      If Subs(aHeader[nI,2],5,6) == "UNIDAD"
                         aCols[nJ,nI] := Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_UNIDAD")
                      Endif
                      If Subs(aHeader[nI,2],5,6) == "VLMED "
                         aCols[nJ,nI] := BD4->BD4_VLMED
                      Endif
                      If Subs(aHeader[nI,2],5,6) == "PERACI"
                         aCols[nJ,nI] := BD4->BD4_PERACI
                      Endif
                  Next

                  aCols[nJ,nI] := .F.
               Endif

               nJ++

         BD4->(DbSkip())
         EndDo

         aSize(aCols,nJ-1)
      Endif
   EndIf

   If Len(aCols) == 0
      aadd(aCols,{})
      nInd     := 1

      For nInd :=  1 To Len(aHeader)+1
          aadd(aCols[1],nInd)
          If nInd <= Len(aHeader)
             aCols[1,nInd] := CriaVar(aHeader[nInd,2])
             If Subs(aHeader[nInd,2],5,6) == "DESCRI"
                aCols[1,nInd] := Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_DESCRI")
             Endif
             If Subs(aHeader[nInd,2],5,6) == "UNIDAD"
                aCols[1,nInd] := Posicione("BD3",1,xFilial("BD3")+BD4->BD4_CODIGO,"BD3_UNIDAD")
             Endif
          Else
             aCols[1,nInd] := .F.
          Endif
      Next

   Endif

DEFINE MSDIALOG oDlg TITLE STR0003 FROM 0,0 TO 400,600 PIXEL //"Procedimentos"
oDlg:lEscClose := .F.

DEFINE SBUTTON oBtnBaca FROM 100000,100000 TYPE 1 ACTION (oDlg:GoNextCtrl(oDlg:hWnd)) OF oDlg ENABLE PIXEL
oBtnBaca:bGotFocus := {||oDlg:GoNextCtrl(oBtnBaca:hWnd)}  // pula para o proximo controle - EDUARDO MOTTA - 04/07/2001
oGet := TPLSBrw():New(15,0,300,200,nil  ,oDlg,nil    ,          ,nil    ,nil  ,nil , .T.   ,nil ,.T.   ,nil    ,aHeader   ,aCols   ,.F.     ,cAlias,nOpc,STR0003,nil    ,nil    ,nil,aVetTDE,,,bFilter) //"Procedimentos"

ACTIVATE DIALOG oDlg CENTERED ON INIT ( EnchoiceBar(oDlg, {|| nOpca:=1/*,PlsEndBrw()*/,oDlg:End()},{|| nOpca:= 0,oDlg:End()} ))
If nOpca == 1
   aVetConf[nPos,3] := .T.
   aVet              := aClone(aVetConf)
   lConfirma         := .T.

   aColsTDE  := aClone(oGet:aCols)
   aVetTDE   := aClone(oGet:aVetTrab)

   If !Empty(cValida)
      &(cValida)
   Endif

EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XPrepareColsºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara aCols                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function XPrepareCols(aHeader,aCols,cAlias,cWhile,cKey,bFor,aVet)
LOCAL   cCondPes
LOCAL   cSQL
LOCAL   aVetor     := {}
Local nI
Local aArea      := GetArea()
PRIVATE lSQLCls  := .T.
DEFAULT aVet     := {}
DEFAULT bFor     := { || .T. }

IF (cAlias)->(Rddname()) != "TOPCONN"
    cCondPes := cAlias+"_FILIAL+"+cKey+" == '"+xFilial(cAlias)+cKey+"'"
    MsSeek(cCondPes,.T.)
    DBEval({|| AaDd(aCols,{}),aEval(aHeader,{|eH|;
                AaDd(aCols[len(aCols)],If(Empty(FieldPos(AllTrim(eH [2 ]))),CriaVar(AllTrim(eH [2 ])),FieldGet(FieldPos(AllTrim(eH [2])))))}),;
                AaDd(aCols[len(aCols)],.f.), If(ValType(aVet)=="A",aadd(aVet,Recno()),nil) },Eval(bfor), cwhile,nil, nil, nil)
Else
    aVetor := {}
    SX3->(DbSetOrder(2))
    cSQL := "SELECT "
    For nI := 1 To Len(aHeader)
        If aHeader[nI,10] <> "V"
          cSQL += aHeader[nI,2]+","
        Else
           SX3->(MsSeek(aHeader[nI,2]))
           If "ESPPOSIC" $ SX3->X3_RELACAO
              aadd(aVetor,&(AllTrim(SX3->X3_RELACAO)))

              cSQL += aVetor[Len(aVetor),4]+" "+aVetor[Len(aVetor),7]+","
           Endif
        Endif
    Next

    cSQL := Subs(cSQL,1,Len(cSQL)-1)

    cSQL += " FROM "+RetSQLName(cAlias)+" "+cAlias

    For nI := 1 To Len(aVetor)
        cSQL += ", "+RetSQLName(aVetor[nI,1])+" "+aVetor[nI,1]
    Next

    cSQL += "WHERE "+MontaWhere(cAlias,cKey,cWhile)

    For nI := 1 To Len(aVetor)
        cSQL += " AND "+aVetor[nI,3]+ " = "+aVetor[nI,5]+" AND "+aVetor[nI,1]+".D_E_L_E_T_ = ''"
    Next

    cSQL += " ORDER BY "+StrTran((&(cAlias)->(IndexKey())),"+",",")

    cSQL := ChangeQuery(cSQL)
    TCQUERY cSQL New ALIAS "TrbCols"

    DbSelectArea("TrbCols")

    If ! TrbCols->(Eof())
       DBEval({|| AaDd(aCols,{}),aEval(aHeader,{|eH|;
                   AaDd(aCols[len(aCols)],If(Empty(FieldPos(AllTrim(eH [2 ]))),CriaVar(AllTrim(eH [2 ])),FieldGet(FieldPos(AllTrim(eH [2])))))}),;
                   AaDd(aCols[len(aCols)],.f.), If(ValType(aVet)=="A",aadd(aVet,Recno()),nil) },bfor, nil,nil, nil, nil)
    Else
       STORE COLS BLANK cALias TO aCols	FROM aHeader
    Endif

    TrbCols->(DbCloseArea())
    RestArea(aArea)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XEspPosic   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara aCols                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function XESPPOSIC(cAlias,nOrdem,cChavePes,cConteud,cChaveOri,cAliasPos,cCampo)
LOCAL cRet
LOCAL cSQLExp
LOCAL cTypeRet

If Type("lSQLCls") = "L" .And. lSQLCls
   cTypeRet := "A"
Else
   cRet    := Posicione(cAlias,nOrdem,xFilial(cAlias)+&(cAliasPos+"->("+cChavePes+")"),cConteud)
   cTypeRet := "E"
Endif

Return(IF(cTypeRet=="A",{cAlias,nOrdem,cChavePes,cConteud,cChaveOri,cAliasPos,cCampo},cRet))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³XMontaWhere ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta where                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function XMontaWhere(cAlias,cKey,cWhile)
LOCAL cWhere
LOCAL cField
LOCAL aField
LOCAL nI
LOCAL nDe
LOCAL uField
LOCAL cDado

cWhere := cAlias+"_FILIAL = '"+xFilial(cAlias)+"' "
cField := ""
aField := {}
For nI := 1 To Len(cKey)
    If Subs(cKey,nI,1) == "+"
       AADD(aField,cField)
       cField := ""
    Else
       cField += Subs(cKey,nI,1)
    Endif
Next

AADD(aField,cField)
nDe := 1
For Ni := 1 to Len(aField)
    cWhere += " AND " + aField[ni]+" = '"
    uField := &(cAlias+"->"+aField[ni])
    cDado  := Subs(cWhile,nDe,Len(uField))
    cWhere += cDado+"'"
    nDe    := Len(cDado)+1
Next

cWhere += " AND "+cAlias+".D_E_L_E_T_ = ' ' "

Return(cWhere)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsQuery    ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta query do PLS                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSQuery(cSQL,cAlias,lGerarLOG,cArqLog)
LOCAL aStruc
LOCAL nInd
LOCAL nRegSX3 := SX3->(Recno())
LOCAL nOrdSX3 := SX3->(IndexOrd())
LOCAL nHorIni
DEFAULT lGerarLOG := .F.
DEFAULT cArqLog   := "plslogqry.log"

If ! lGerarLOG .And. GetNewPar("MV_PLSQURY","0") == "1"
   lGerarLOG := .T.
Endif

cSQL := PLSAvaSQL(cSQL)

If lGerarLOG
   nHorIni := Seconds()
   PlsLogFil("",cArqLog)
   PlsLogFil(Space(10)+STR0004+ProcName(1)+" - "+ProcName(2)+" - "+ProcName(3)+" - "+ProcName(4)+" - "+ProcName(5),cArqLog) //"Log de Execucao de Query - Chamadas "
   PlsLogFil("",cArqLog)
   PlsLogFil(Space(10)+cSQL,cArqLog)
   PlsLogFil("",cArqLog)
Endif

IF SELECT(cAlias) > 0
	(cAlias)->(DBCLOSEAREA())
ENDIF
TCQUERY cSQL New Alias &(cAlias)

If lGerarLog
   PlsLogFil(Space(10)+STR0005+Str(PlsHorIni(),10,3),cArqLog) //"Tempo da query "
   PlsLogFil("",cArqLog)
Endif

DbSelectArea(cAlias)
aStruc := DbStruct()

SX3->(DbSetOrder(2))
For nInd := 1 To Len(aStruc)

    If SX3->(MsSeek(aStruc[nInd,1])) .And. SX3->X3_TIPO <> "C"
       TCSETField(cAlias,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL)
    Endif
Next

SX3->(DbGoTo(nRegSX3))
SX3->(DbSetorder(nOrdSX3))

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsSomaHor  ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ soma horario                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsSomaHor(cHor1,cHor2)
LOCAL cHora := Space(05)
LOCAL nMin1 := 0
LOCAL nMin2 := 0
LOCAL nMin  := 0
LOCAL nHor  := 0
nMin1 := (Val(SubStr(cHor1,1,2))*60)+Val(SubStr(cHor1,4,2))
nMin2 := (Val(SubStr(cHor2,1,2))*60)+Val(SubStr(cHor2,4,2))
nHor  := Int((nMin1 + nMin2) / 60)
nMin  := nMin1 + nMin2 - (nHor*60)
cHora := StrZero(nHor,2)+":"+StrZero(nMin,2)
Return cHora
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuAge   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza a agenda                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSAtuAge(aDados)
LOCAL nH := PLSAbreSem("PLSATAGE.SMF")
LOCAL nI
LOCAL cCampo
LOCAL cDado

BBD->(RecLock("BBD",.T.))
BBD->BBD_FILIAL := xFilial("BBD")

For nI := 1 To Len(aDados)
    cCampo             := aDados[nI,1]
    cDado              := aDados[nI,2]
    &("BBD->"+cCampo) := cDado
Next
BBD->(MsUnLock())

If ExistBlock("PLSATUAG")
   ExecBlock("PLSATUAG",.F.,.F.)
Endif

PLSFechaSem(nH,"PLSATAGE.SMF")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsCanAge   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cancela agenda                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCanAge(aDados)
LOCAL nH := PLSAbreSem("PLSCANAGE.SMF")
LOCAL nI
LOCAL cCampo
LOCAL cDado

BHY->(RecLock("BHY",.T.))
BHY->BHY_FILIAL := xFilial("BHY")

For nI := 1 To Len(aDados)
    cCampo             := aDados[nI,1]
    cDado              := aDados[nI,2]
    &("BHY->"+cCampo) := cDado
Next
BHY->(MsUnLock())

PLSFechaSem(nH,"PLSCANAGE.SMF")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsAtuPro   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao de regra de usu x produto                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSAtuPro(aDados)
LOCAL nH := PLSAbreSem("PLSATUPRO.SMF")
LOCAL nI
LOCAL cCampo
LOCAL cDado

BJ7->(RecLock("BJ7",.T.))
BJ7->BJ7_FILIAL := xFilial("BJ7")

For nI := 1 To Len(aDados)
    cCampo             := aDados[nI,1]
    cDado              := aDados[nI,2]
    &("BJ7->"+cCampo) := cDado
Next
BJ7->(MsUnLock())

PLSFechaSem(nH,"PLSATUPRO.SMF")

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSDADUSR³ Autor ³ Tulio Cesar           ³ Data ³ 25.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna dados do usuario...                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
[01] Valido ou Invalido
[02] Matricula Microsiga
[03] Matricula Antiga
[04] Matricula Empresa
[05] Matricula Vida
[06] Nome
[07] Descricao da Empresa
[08] Tipo Empresa
[09] Contrato (Juridico)
[10] Data Contrato (Juridico)
[11] Codigo Produto
[12] Versao
[13] Forma Pagamento
[13] Descricao Produto
[14] Livre para uso
[15] Livre para uso
[16] Livre para uso
[17] Data Bloqueio Familia
[18] Motivo Bloqueio Familia
[19] livre
[20] livre
[21] Descricao da Operadora
[22] livre
[23] Produto Todos os Tipos de locais de atendimentos
[24] Sexo do usuario
[25] Data de Nascimento
[26] Idade
[27] Data Base Carencia
[28] Informacoes Usuario Nivel Cobertura
[29] Informacoes Usuario Nivel Grupo Cobertura
[30] Informacoes Usuario Pre-existencia
[31] Informacoes Familia Nivel Cobertura
[32] Informacoes Familia Nivel Grupo Cobertura
[33] Informacoes produto nivel cobertura
[34] Informacoes produto nivel grupo cobertura
[35] Informacoes produto nivel cobertura especifica usuario
[36] Operadora Usuario
[37] Matricula Usuario
[38] Versao do Grupo/Empresa
[39] Nome do Titular
[40] Sub-Contrato
[41] Versao do Sub-Contrato
[42] Tipo Usuario
                            "1" - Eventual
                            "2" - Repasse
                            "3" - Quando ele for um usuario da operadora padrao
[43] Operadora Intercambio
[44] Operadora Origem
[45] Operadora Destino
[46] Operadora Responsavel
[47] Todos os grupos de coberturas deste usuario no nivel PRODUTO
[48] Todos os grupos de coberturas deste usuario no nivel SUBCONTRATO

cMatrUsr - Matricula
cTipo    - "1" Matricula Microsiga
           "2" Matricula Antiga
           "3" Matricula Empresa
           "4" Matricula Vida

/*/
Function PLSDADUSR(cMatrUsr,cTipo,lHelp,dData,cCodPad,cCodPro,cViaCartao,aBD6,lLoadArray,lValCartao)
LOCAL cCodInt
LOCAL cCodEmp
LOCAL cMatric
LOCAL cTipReg
LOCAL cDigito
LOCAL cSQL
LOCAL aRet    	:= {}
LOCAL aAux    	:= { {"1",2},{"2",5},{"3",6},{"4",7} }
LOCAL nOrdPes 	:= Eval({ || nPes := AsCan(aAux,{|x| x[1] = cTipo } ), aAux[nPes,2] })
LOCAL _cOpePad	:= BX4->(PLSINTPAD())
LOCAL cAux
LOCAL aCodCri 	:= {}
LOCAL cSubCon 	:= Space(Len(BQC->BQC_SUBCON))
LOCAL cVerSub 	:= Space(Len(BQC->BQC_VERSUB))
LOCAL cNameBED	:= If (IsInCallStack("Hs_Integr").AND. GetNewPar("MV_HSPPLS", .F.), "BED" + GetNewPar("MV_EMPRPLS", " ") + "0", RetSQLName("BED"))
LOCAL cFilBED 	:= xFilial("BED")
LOCAL lFlagUsr	:= .F.
LOCAL lPerReem	:= .T.
LOCAL cNomTit 	:= ""
LOCAL cCC     	:= ""
LOCAL cCodTit 	:= AllTrim(GetNewPar("MV_PLCDTIT",""))
LOCAL cInfCobBT6:= ""
LOCAL cInfGrCBT6:= ""
LOCAL dDatNas
LOCAL cTratLim 	:= ""
LOCAL nLimCH   	:= 0
LOCAL nRegBI3Slv
LOCAL aRetCli
LOCAL cCodCLi  	:= ""
LOCAL cLoja    	:= ""
LOCAL cNomCli  	:= ""
LOCAL cNivel   	:= ""
LOCAL nRecCli  	:= 1
LOCAL nOrdBA1  	:= BA1->(IndexOrd())
LOCAL nOrdBI3  	:= BI3->(IndexOrd())
LOCAL nOrdBG9  	:= BG9->(IndexOrd())
LOCAL nOrdBA3  	:= BA3->(IndexOrd())
LOCAL nOrdBQC  	:= BQC->(IndexOrd())
LOCAL nOrdSlvBA1
LOCAL nRecSlvBA1
LOCAL nFor
LOCAL cCrGuiPOS	:= ''
LOCAL nRecBA1  	:= BA1->(Recno())
LOCAL nRecBI3  	:= BI3->(Recno())
LOCAL nRecBG9  	:= BG9->(Recno())
LOCAL nRecBA3  	:= BA3->(Recno())
LOCAL nRecBQC  	:= BQC->(Recno())
LOCAL bRest    	:= { || BA3->(DbSetOrder(nOrdBA3)), BA1->(DbSetOrder(nOrdBA1)),BI3->(DbSetOrder(nOrdBI3)),BG9->(DbSetOrder(nOrdBG9)),BQC->(DbSetOrder(nOrdBQC)) }
LOCAL bRest2   	:= { || BA3->(DbGoTo(nRecBA3)), BA1->(DbGoTo(nRecBA1)), BI3->(DbGoTo(nRecBI3)), BG9->(DbGoTo(nRecBG9)),BQC->(DbGoTo(nRecBQC)) }
LOCAL aProdVinc	:= {}
LOCAL cCodPla  	:= ""
LOCAL cVersao  	:= ""
LOCAL aCarRDA  	:= {}
LOCAL aViasCart	:= {}
LOCAL i		   	:= 0
LOCAL cREGGOP  	:= ""
LOCAL cGRUOPE  	:= ""
LOCAL cTpAcom  	:= ""
LOCAL cPadCon  	:= ""
LOCAL cRetGui  	:= "0"
LOCAL cSomInt  	:= ""
LOCAL cGuiPOS  	:= ""
LOCAL cTipFlag 	:= ""
LOCAL cStrFil	:= ""
LOCAL cCarSaud 	:= ""
LOCAL cDig1    	:= ""
LOCAL cDig2    	:= ""
LOCAL lUnimeds 	:= IiF(AllTrim(GETNEWPAR("MV_PLSUNI","1"))=="1",.T.,.F.)
LOCAL aRetPtoEnt:= {}
LOCAL cCodPlaBA1:= ""
LOCAL cVersaoBA1:= ""
LOCAL cUndPerUs	:= ""
LOCAL nQtdUS	:= 0
LOCAL nQtdPerUs	:= 0
LOCAL dDatCont  := ctod("")
LOCAL lMatrAnt  := GetNewPar("MV_PLMATAP","0") == "1" //Mostra Matricula Antiga Portal
LOCAL cMatGenSUS := GetNewPar('MV_MATGSUS',"99999999999999999") //Matrícula Generica - Ressarcimento SUS

DEFAULT cTipo      := "1"
DEFAULT cCodPad    := ""
DEFAULT cCodPro    := ""
DEFAULT cViaCartao := ""
DEFAULT aBD6       := {}
DEFAULT lLoadArray := .T.
DEFAULT lValCartao := .T.//Variavel criada pois na importacao PTU A500, nao realizo validacao de via de cartao no momento da criacao da guia

//TISS 2.2 - Requisitos minimos é a existencia da tabela BRI e a existencia da função PLSRETLDP
If ! ( PLSALIASEX("BRI") .And. FindFunction("PLSRETLDP") )
   Final("Necessário atualizar pacote da TISS 2.2 para se utilizar esta funcionalidade.")
Endif

If lUnimeds
	If ValType(cMatrUsr) <> "C" .Or. Empty(AllTrim(cMatrUsr)) .or. isAlpha(cMatrUsr)
	   PLSPOSGLO(PLSINTPAD(),__aCdCri011[1],__aCdCri011[2])
	   If Len(aBD6) == 0
	      aadd(aCodCri,{__aCdCri011[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
	      aadd(aCodCri,{__aCdCri011[1],STR0008,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro}) //"Matricula com caracteres entre o numero ou em branco"
	   Else
		  For nFor := 1 To Len(aBD6)
		      cCodPad := aBD6[nFor,3]
		      cCodPro := aBD6[nFor,4]
		      aadd(aCodCri,{__aCdCri011[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
		      aadd(aCodCri,{__aCdCri011[1],STR0008,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro}) //"Matricula com caracteres entre o numero ou em branco"
	      Next
	   Endif
	   Return({.F.,aCodCri})
	Endif
EndIf

cCodInt := Subs(cMatrUsr,atCodOpe[1],atCodOpe[2])
cCodEmp := Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
cMatric := Subs(cMatrUsr,atMatric[1],atMatric[2])
cTipReg := Subs(cMatrUsr,atTipReg[1],atTipReg[2])
cDigito := Subs(cMatrUsr,atDigito[1],atDigito[2])

If cTipo == "1"
	If Len(Alltrim(Str(Val(cCodInt+cCodEmp+cMatric+cTipReg+cDigito)))) >= 13 //matricula completa e sem letars no meio
		If       Empty(cDigito) .And. cTipo == "1"
			cDigito := Modulo11(cCodInt+cCodEmp+cMatric+cTipReg)
		ElseIf ! Empty(cDigito) .And. cTipo == "1" .And. Modulo11(cCodInt+cCodEmp+cMatric+cTipReg) <> cDigito

			PLSPOSGLO(PLSINTPAD(),__aCdCri038[1],__aCdCri038[2])

			If Len(aBD6) == 0
				aadd(aCodCri,{__aCdCri038[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
				aadd(aCodCri,{""   ,STR0012,cDigito,"","",cCodPad,cCodPro}) //"Digito informado"
				aadd(aCodCri,{""   ,STR0013,Modulo11(cCodInt+cCodEmp+cMatric+cTipReg),"","",cCodPad,cCodPro}) //"Digito correto"
			Else
				For nFor := 1 To Len(aBD6)
					cCodPad := aBD6[nFor,3]
					cCodPro := aBD6[nFor,4]
					aadd(aCodCri,{__aCdCri038[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
					aadd(aCodCri,{""   ,STR0012,cDigito,"","",cCodPad,cCodPro}) //"Digito informado"
					aadd(aCodCri,{""   ,STR0013,Modulo11(cCodInt+cCodEmp+cMatric+cTipReg),"","",cCodPad,cCodPro}) //"Digito correto"
				Next
			Endif

			Return({.F.,aCodCri})
		Endif
	Else
		PLSPOSGLO(PLSINTPAD(),__aCdCri011[1],__aCdCri011[2])
		aadd(aCodCri,{__aCdCri011[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO})
	    aadd(aCodCri,{__aCdCri011[1],STR0008,"",BCT->BCT_NIVEL,BCT->BCT_TIPO}) //"Matricula com caracteres entre o numero ou em branco"
   	  	Return({.F.,aCodCri})

	Endif
Endif


//Posiciona na operadora...                                          
BA0->(dbSetOrder(1)) //BA0_FILIAL+BA0_CODIDE+BA0_CODINT
BA0->(msSeek( xFilial("BA0") + cCodInt) )

if lUnimeds
 
	if len( allTrim(cMatrUsr) ) == 17 .and. !BA0->(found())
	
		PLSPOSGLO(PLSINTPAD(),__aCdCri010[1],__aCdCri010[2])
	
		if len(aBD6) == 0
		
			aadd(aCodCri,{__aCdCri010[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
			aadd(aCodCri,{"",STR0014,Subs(cMatrusr,1,ntCodOpe),"","",cCodPad,cCodPro}) //"Operadora do Usuario Informada incorretamente"
			
		else
		
			for nFor := 1 To Len(aBD6)
				cCodPad := aBD6[nFor,3]
				cCodPro := aBD6[nFor,4]
				aadd(aCodCri,{__aCdCri010[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
				aadd(aCodCri,{"",STR0014,Subs(cMatrusr,1,ntCodOpe),"","",cCodPad,cCodPro}) //"Operadora do Usuario Informada incorretamente"
			next
			
		endIf
	
		return({.F.,aCodCri})
		
	endIf
		
elseIf !BA0->(found())

	PLSPOSGLO(PLSINTPAD(),__aCdCri010[1],__aCdCri010[2])
	
	aadd(aCodCri,{__aCdCri010[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
	aadd(aCodCri,{"",STR0014,Subs(cMatrusr,1,ntCodOpe),"","",cCodPad,cCodPro}) //"Operadora do Usuario Informada incorretamente"
	
	return({.f.,aCodCri})
			
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no BA1...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "1"
	BA1->(DbSetOrder(2))
	lFlagUsr := (cMatrUsr != cMatGenSUS .AND. cMatrUsr+cDigito != cMatGenSUS) .and. BA1->(MsSeek(xFilial("BA1")+cCodInt+cCodEmp+cMatric+cTipReg+cDigito))

	If ! lFlagUsr .And. lMatrAnt
		BA1->(DbSetOrder(5))
   		lFlagUsr := IIF(BA1->(MsSeek(xFilial("BA1")+cMatrUsr)), alltrim(BA1->BA1_MATANT) == cMatrUsr, .F.) //Somente se a busca for exata dá .T., ficou assim pq o segundo parâmetro do MsSeek não estava funcionando
	Endif
ElseIf cTipo == "2"
	BA1->(DbSetOrder(5))
	lFlagUsr := IIF(BA1->(MsSeek(xFilial("BA1")+cMatrUsr)), alltrim(BA1->BA1_MATANT) == cMatrUsr, .F.) //Somente se a busca for exata dá .T., ficou assim pq o segundo parâmetro do MsSeek não estava funcionando
Endif
If !lFlagUsr 
	cTipFlag := STR0015 //"Nao localizado na busca ao arquivo de usuarios (BA1)"
Endif

If FindFunction("PlsRestOp")
	cStrFil := PlsRestOp("U",.f.)   // retorna string com filtro para restricao do operador
	If !Empty(cStrFil)
		If AT("||",cStrFil)> 0
			cStrFil := StrTran(cStrFil,'||'," + ")
		Endif
		lFlagUsr := BA1->(&cStrFil)
		If ! lFlagUsr
			cTipFlag := __aCdCri095[2]
		EndIf
	EndIf
EndIf

If lFlagUsr
	BA3->(DbSetOrder(1))
	lFlagUsr := BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))

	If ExistBlock("PLSXRGCP")
		aRetPtoEnt := ExecBlock("PLSXRGCP",.F.,.F.,{BA3->BA3_CODPLA,BA3->BA3_VERSAO,BA1->BA1_CODPLA,BA1->BA1_VERSAO,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)})
		cCodPla    := aRetPtoEnt[1]
		cVersao    := aRetPtoEnt[2]
		cCodPlaBA1 := aRetPtoEnt[3]
		cVersaoBA1 := aRetPtoEnt[4]
	Else
		cCodPla    := BA3->BA3_CODPLA
		cVersao    := BA3->BA3_VERSAO
		cCodPlaBA1 := BA1->BA1_CODPLA
		cVersaoBA1 := BA1->BA1_VERSAO

		If !Empty(cCodPlaBA1) .and. !Empty(cVersaoBA1) // Tem casos que o usuario possui produto direferente dos demais configurado no BA1
			cCodPla := BA1->BA1_CODPLA
			cVersao := BA1->BA1_VERSAO
		Endif



	Endif

	If lFlagUsr
		BI3->(DbSetOrder(1))
		lFlagUsr := BI3->(MsSeek(xFilial("BI3")+BA3->BA3_CODINT+cCodPla))

		If lFlagUsr
			BG9->(DbSetOrder(1))
			lFlagUsr := BG9->(MsSeek(xFilial("BG9")+BA3->(BA3_CODINT+BA3_CODEMP)))

			If ! lFlagUsr
				cTipFlag := STR0016 //"Nao localizado na busca ao arquivo de grupo empresa (BG9).Verifique os campos BA3_CODEMP/BA1_CODEMP."
			Endif
		Else
			cTipFlag := STR0017 //"Nao localizado na busca ao arquivo de produto (BI3).Verifique os campos BA3_CODPLA/BA1_CODPLA."
		Endif
	Else
		cTipFlag := STR0018 //"Nao localizado na busca ao arquivo de familia (BA3).Verifique os campos BA1_CODEMP+BA1_MATRIC."
	Endif
Endif

If ! lFlagUsr
	Eval(bRest)
	Eval(bRest2)
	PLSPOSGLO(PLSINTPAD(),__aCdCri011[1],__aCdCri011[2])

	If Len(aBD6) == 0
		aadd(aCodCri,{__aCdCri011[1],PLSBCTDESC(),cCodInt+"."+cCodEmp+"."+cMatric+"-"+cTipReg,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
		aadd(aCodCri,{__aCdCri011[1], cTipFlag  ,cCodInt+"."+cCodEmp+"."+cMatric+"-"+cTipReg,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
	Else
		For nFor := 1 To Len(aBD6)
			cCodPad := aBD6[nFor,3]
			cCodPro := aBD6[nFor,4]
			aadd(aCodCri,{__aCdCri011[1],PLSBCTDESC(),cCodInt+"."+cCodEmp+"."+cMatric+"-"+cTipReg,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
			aadd(aCodCri,{__aCdCri011[1],cTipFlag,cCodInt+"."+cCodEmp+"."+cMatric+"-"+cTipReg,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
		Next
	Endif

	Return({.F.,aCodCri})
Else
	If BG9->BG9_TIPO == "2"
		BT5->(DbSetOrder(1))
		BT5->(MsSeek(xFilial("BT5")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP)))

		BQC->(DbSetOrder(1))
		BQC->(MsSeek(xFilial("BQC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)))

		If BQC->(FieldPos("BQC_REGGOP")) > 0 .And. BQC->(FieldPos("BQC_GRUOPE")) > 0
			cREGGOP  := BQC->BQC_REGGOP
			cGRUOPE  := BQC->BQC_GRUOPE
		Endif

		If BQC->(FieldPos("BQC_GUIPOS")) > 0
			cGuiPOS := BQC->BQC_GUIPOS
			If BQC->(FieldPos("BQC_CRGPOS")) > 0
				cCrGuiPOS := BQC->BQC_CRGPOS
			Endif
		Endif

		If BQC->(FieldPos("BQC_QTDUS")) > 0
			nQtdUS		:= BQC->BQC_QTDUS
			nQtdPerUs	:= BQC->BQC_QTDPUS
			cUndPerUs	:= BQC->BQC_UNIPUS
		Endif

		BT6->(DbSetOrder(1))
		BT6->(MsSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+cCodPla+cVersao)))

		cCC := BT6->BT6_CC

		If BT6->(FieldPos("BT6_INFCOB")) > 0
			cInfCobBT6 := BT6->BT6_INFCOB
		Endif

		If BT6->(FieldPos("BT6_INFGRC")) > 0
			cInfGrCBT6 := BT6->BT6_INFGRC
		Endif

		cSubCon  := BQC->BQC_SUBCON
		cVerSub  := BQC->BQC_VERSUB

		If BT6->(FieldPos("BT6_RETGUI")) > 0 .And. BT6->(FieldPos("BT6_SOMINT")) > 0
			cRetGui := BT6->BT6_RETGUI
			cSomInt := BT6->BT6_SOMINT
		Endif

		If BQC->(FieldPos("BQC_CONSLI")) > 0 .And. BQC->(FieldPos("BQC_LIMCH")) > 0
			cTratLim := BQC->BQC_CONSLI
			nLimCH   := BQC->BQC_LIMCH
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se permite reembolso
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If BA3->(FieldPos("BA3_PODREM")) > 0 .And. BQC->(FieldPos("BQC_PODREM")) > 0 .And. BT5->(FieldPos("BT5_PODREM")) > 0 .And. BG9->(FieldPos("BG9_PODREM")) > 0
			lPerReem := BA3->BA3_PODREM == '1' .Or. BQC->BQC_PODREM == '1' .Or. BT5->BT5_PODREM == '1' .Or. BG9->BG9_PODREM == '1' .Or. BI3->BI3_REEMB == '1'
		EndIf

		// Grava a Data do contrato
		dDatCont := BQC->BQC_DATCON
	Else
		// Pessoa Fisica
		cCC := BI3->BI3_CC

		// Regra de quantidade de US.
		If BI3->(FieldPos("BI3_QTDUS")) > 0
			nQtdUS		:= BI3->BI3_QTDUS
			nQtdPerUs	:= BI3->BI3_QTDPUS
			cUndPerUs	:= BI3->BI3_UNIPUS
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se permite reembolso
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		lPerReem := BA3->(FieldPos("BA3_PODREM")) > 0 .And. BA3->BA3_PODREM == '1'

		// Grava a Data do contrato
		dDatCont := BA3->BA3_DATBAS
	Endif

	IF BA1->BA1_TIPUSU == cCodTit
		cNomTit := BA1->BA1_NOMUSR
	Else
		nOrdSlvBA1 := BA1->(IndexOrd())
		nRecSlvBA1 := BA1->(Recno())

		cNomTit := Posicione("BA1",1,xFilial("BA1")+cCodInt+cCodEmp+cMatric+cCodTit,"BA1_NOMUSR")

		BA1->(DbSetOrder(nOrdSlvBA1))
		BA1->(DbGoTo(nRecSlvBA1))
	Endif
Endif

If ! AllTrim(BA3->BA3_MODPAG) $ "1,2,9"
	Eval(bRest)
	Eval(bRest2)
	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2])

	If Len(aBD6) == 0
		aadd(aCodCri,{__aCdCri032[1],STR0019,cCodInt+"."+cCodEmp+"."+cMatric+"-"+cTipReg,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro}) //"Campo do cadastro da familia 'Mod.Cobr.' (BA3_MODPAG) Folder ANS invalido"
	Else
		For nFor := 1 To Len(aBD6)
			cCodPad := aBD6[nFor,3]
			cCodPro := aBD6[nFor,4]
			aadd(aCodCri,{__aCdCri032[1],STR0019,cCodInt+"."+cCodEmp+"."+cMatric+"-"+cTipReg,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})    //"Campo do cadastro da familia 'Mod.Cobr.' (BA3_MODPAG) Folder ANS invalido"
		Next
	Endif
	Return({.F.,aCodCri})
Endif

If ! PLSVldInt(BA1->BA1_CODINT,.T.)
	Eval(bRest)
	Eval(bRest2)
	PLSPOSGLO(PLSINTPAD(),__aCdCri095[1],__aCdCri095[2])

	If Len(aBD6) == 0
		AaDd(aCodCri,{__aCdCri095[1],__aCdCri095[2],BA1->BA1_CODINT,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
	Else
		For nFor := 1 To Len(aBD6)
			cCodPad := aBD6[nFor,3]
			cCodPro := aBD6[nFor,4]
			aadd(aCodCri,{__aCdCri095[1],__aCdCri095[2],BA1->BA1_CODINT,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
		Next
	Endif
	Return({.F.,aCodCri})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta retorno...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(BA1->BA1_DATNAS)
   dDatNas := dData-1
Else
   dDatNas := BA1->BA1_DATNAS
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca os produtos relacionados e vinculados ao usuario...           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BF4->(DbSetOrder(1))
If BF4->(MsSeek(xFilial("BF4")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)))
   nRegBI3Slv := BI3->(Recno())
   While ! BF4->(Eof()) .And. BF4->(BF4_FILIAL+BF4_CODINT+BF4_CODEMP+BF4_MATRIC+BF4_TIPREG) == ;
                               xFilial("BF4")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
         BI3->(DbSetOrder(1))
         If BI3->(MsSeek(xFilial("BI3")+BF4->(BF4_CODINT+BF4_CODPRO+BF4_VERSAO)))
            // Quando nao for Brasil, pegar o produto selecionado apenas cCodPlaBA1
            If cPaisLoc == "BRA" .Or. (!Empty(cCodPlaBA1) .And. cCodPlaBA1 == BF4->BF4_CODPRO)
            	if (empty(BF4->BF4_DATBLO) .OR. BF4->BF4_DATBLO > dData) .and. BF4->BF4_DATBAS <= dData 
            		aadd(aProdVinc,{BF4->BF4_CODPRO,BF4->BF4_VERSAO,BI3->BI3_INFCOB,BI3->BI3_INFGCB,BI3->BI3_TODOS})
            	endif
         	Endif
         Endif
   BF4->(DbSkip())
   Enddo
   BI3->(DbGoTo(nRegBI3Slv))
Endif

BI3->(DbSetOrder(1))
BI3->(MsSeek(xFilial("BI3")+BA3->BA3_CODINT+cCodPla+cVersao))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Todo tipo de rede de atendimento quer dizer o plano que esta definido na RDA
//³ e nao o produto do usuario. BI3_ALLRED=1
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BI3->BI3_ALLRED <> "1"
	aCarRDA := PLSRDAREF('BB6',BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO))
Endif


aRetCli := PLSRETNCB(BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_MATRIC,BA1->BA1_OPEORI)
If aRetCli[1]
   cCodCli := aRetCli[2]
   cLoja   := aRetCli[3]
   cNomCli := aRetCli[4]
   cNivel  := aRetCli[5]
   nRecCli := aRetCli[6]
Endif

BTS->( DbSetOrder(1) ) //BTS_FILIAL + BTS_MATVID
If BTS->( MsSeek(xFilial("BTS")+BA1->BA1_MATVID) ) .and. BTS->(FieldPos("BTS_NRCRNA")) > 0
   cCarSaud :=  BTS->BTS_NRCRNA
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario tem dados biometricos								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PLSALIASEX("BIO") .And. BIO->( FieldPos("BIO_DIG1") ) > 0 .And. BIO->( FieldPos("BIO_DIG2") ) > 0
	BIO->( DbSetOrder(1) ) //BIO_FILIAL+BIO_ALIAS+BIO_ID+BIO_DIG
	If BIO->( MsSeek(xFilial("BIO")+"BTS"+BA1->BA1_MATVID) )
		While !BIO->( Eof() ) .And.  xFilial("BIO")+"BTS"+BIO->BIO_ID == xFilial("BIO")+"BTS"+BA1->BA1_MATVID
			If BIO->( FieldPos("BIO_DIG3") ) > 0 .And. BIO->( FieldPos("BIO_DIG4") ) > 0
			   	cDig1 += AllTrim(BIO->BIO_DIG)+AllTrim(BIO->BIO_DIG1)+AllTrim(BIO->BIO_DIG3)+AllTrim(BIO->BIO_DIG5)+AllTrim(BIO->BIO_DIG7)+AllTrim(BIO->BIO_DIG9)+AllTrim(BIO->BIO_DIG11)+AllTrim(BIO->BIO_DIG13)+AllTrim(BIO->BIO_DIG15)+AllTrim(BIO->BIO_DIG17)+AllTrim(BIO->BIO_DIG19)+'@'
				//cDig2 += AllTrim(BIO->BIO_DIG2)+AllTrim(BIO->BIO_DIG4)+AllTrim(BIO->BIO_DIG6)+AllTrim(BIO->BIO_DIG8)+AllTrim(BIO->BIO_DIG10)+AllTrim(BIO->BIO_DIG12)+AllTrim(BIO->BIO_DIG14)+AllTrim(BIO->BIO_DIG16)+AllTrim(BIO->BIO_DIG18)+AllTrim(BIO->BIO_DIG20)+'@'
			Else
			   cDig1 += AllTrim(BIO->BIO_DIG1)+'@'
			   cDig2 += AllTrim(BIO->BIO_DIG2)+'@'
			EndIf
		   	BIO->( DbSkip() )
		EndDo
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o tipo de acomodacao e o padrao de conforto						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTpAcom := PLSACOMUSR(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO)
DesAcom := AllTrim( Posicione("BI4",1,xFilial("BI4")+cTpAcom,"BI4_DESCRI") )
cPadCon := PLSACOMUSR(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO,"2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna dados do usuario												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet :=  {.T.,;//01
			BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO,;//02
			BA1->BA1_MATANT,;//03
			BA1->BA1_MATEMP,;//04
			BA1->BA1_MATVID,;//05
			BA1->BA1_NOMUSR,;//06
			BG9->BG9_DESCRI,;//07
			BG9->BG9_TIPO,;//08
			If(BG9->BG9_TIPO == "1","",BT5->BT5_NUMCON),;//09
			BT5->BT5_DATCON,;//10
			cCodPla,;//11
			cVersao,;//12
			BA3->BA3_FORPAG,;//13
			BI3->BI3_DESCRI,;//14
			cTratLim,;//15
			nLimCH,;//16
			cTpAcom,;//17
			BA3->BA3_DATBLO,;//18
			BA3->BA3_MOTBLO,;//19
			cPadCon,;//20
			DesAcom,;//21
			BA0->BA0_NOMINT,;//22
			"",;//23
			BI3->BI3_ALLRED,;//24
			BA1->BA1_SEXO,;//25
			BA1->BA1_DATNAS,;//26
			Calc_Idade(dData,dDatNas),;//27
			BA1->BA1_DATCAR,;//28
			BA1->BA1_INFCOB,;//29
			BA1->BA1_INFGCB,;//30
			BA1->BA1_INFPRE,;//31
			BA3->BA3_INFCOB,;//32
			BA3->BA3_INFGCB,;//33
			BI3->BI3_INFCOB,;//34
			BI3->BI3_INFGCB,;//35
			"",;//36
			BA1->BA1_CODINT,;//37
			BA1->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG),;//38
			BA3->BA3_VERCON,;//39
			cNomTit,;//40
			cSubCon,;//41
			cVerSub,;//42
			If(BG9->BG9_TIPO=="1","99",If(BT5->BT5_INTERC$"0, ","99",AllTrim(BT5->BT5_TIPOIN))),;//43
			BT5->BT5_OPEINT,;//44
			BA1->BA1_OPEORI,;//45
			BA1->BA1_OPEDES,;//46
			BA1->BA1_OPERES,;//47
			BA3->BA3_MODPAG,;//48
			BI3->BI3_TODOS,;//49
			cInfCobBT6,;//50
			cInfGrCBT6,;//51
			BA0->BA0_GRUOPE,;//52
			BA1->BA1_VIACAR,;//53
			cCC,;//54
			BI3->BI3_NATURE,;//55
			aProdVinc,;//56
			aCarRDA,;//57
			cCodCli,;//58
			cLoja,;//59
			cNomCli,;//60
			cNivel,;//61
			nRecCli,;//62
			cREGGOP,;//63
			cGRUOPE,;//64
			BI3->BI3_ABRANG,;	//65
			BA1->BA1_DATINC,;	//66
			cRetGui,;			//67
			cSomInt,;			//68
			cGuiPOS,;			//69
			cCrGuiPOS,;			//70
			Iif( BI3->( FieldPos("BI3_CODGRU") ) > 0 ,BI3->BI3_CODGRU,""),;//71
			Iif( BA0->( FieldPos("BA0_BASCOP") ) > 0 ,BA0->BA0_BASCOP,""),;//72
			BI3->BI3_NREDUZ,;	//73
			BA1->BA1_DTVLCR,;	//74
			BA1->BA1_DATTRA,;	//75
			BA1->BA1_TRAORI,;	//76
			cCarSaud,;			//77
			Iif(BI3->(FieldPos("BI3_REEMB"))>0,BI3->BI3_REEMB,""),;//78
			BA1->BA1_TELEFO,;	//79
			cDig1,;		  		//80
			cDig2,;          	//81
			BA1->BA1_TIPUSU,; 	//82
			nQtdUS,; 			// 83
			nQtdPerUs,; 		// 84
			cUndPerUs,;			// 85
			Iif( BI3->( FieldPos("BI3_TPCONT") ) > 0 ,BI3->BI3_TPCONT,""),;// 86
			lPerReem,;          // 87
            BA1->BA1_DATBLO,;	// 88
            dDatCont}    		// 89

__cOpePad := BA1->BA1_CODINT

If lLoadArray
	aDadUsr := aClone(aRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se não foi informado a via pega do ba1								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cViaCartao)
   If cViaCartao == "NAO_VALIDAR_CARTAO"
		cViaCartao	:=	""
	Else
	   cViaCartao := AllTrim( Str(BA1->BA1_VIACAR) )
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testo a via do cartao do usuario									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cViaCartao) .And. Val(cViaCartao) <> 0 .And. BED->(FieldPos("BED_DATBLO")) > 0 .And. BA1->BA1_OPEORI == PlsIntPad() .And. lValCartao
	cSQL := "SELECT BED_CODINT, BED_CODEMP, BED_MATRIC, BED_TIPREG, BED_VIACAR, BED_DATVAL, BED_BLOIDE, BED_CODBLO, BED_DATBLO "
	cSQL += " FROM " + cNameBED + " Where "
	cSQL += " BED_FILIAL = '" + xFilial("BED")  + "' AND "
	cSQL += " BED_CODINT = '" + BA1->BA1_CODINT + "' AND "
	cSQL += " BED_CODEMP = '" + BA1->BA1_CODEMP + "' AND "
	cSQL += " BED_MATRIC = '" + BA1->BA1_MATRIC + "' AND "
	cSQL += " BED_TIPREG = '" + BA1->BA1_TIPREG + "' AND "
	cSQL += " D_E_L_E_T_ <> '*'"
	PLSQuery(cSQL,"TrbIdent")
	If TrbIdent->( Eof() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Via de cartao magnetico invalida.									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   		If PLSPOSGLO(PLSINTPAD(),__aCdCri079[1],__aCdCri079[2])
            If Len(aBD6) == 0
   			   aadd(aCodCri,{__aCdCri079[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   			   aadd(aCodCri,{"",STR0020,"",,,cCodPad,cCodPro}) //"Nao foram encontradas vias de cartao geradas para este usuario."
   			Else
	           For nFor := 1 To Len(aBD6)
	               cCodPad := aBD6[nFor,3]
	               cCodPro := aBD6[nFor,4]
   			       aadd(aCodCri,{__aCdCri079[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   			       aadd(aCodCri,{"",STR0020,"",,,cCodPad,cCodPro}) //"Nao foram encontradas vias de cartao geradas para este usuario."
   			   Next
   			Endif
   			TrbIdent->(DbCloseArea())


   			Return({.F.,aCodCri})
   		Else
   		    TrbIdent->(DbCloseArea())
   		Endif
	Else
		While !TrbIdent->( Eof() )
		     AaDd(aViasCart,{TrbIdent->BED_VIACAR,TrbIdent->BED_BLOIDE,TrbIdent->BED_DATVAL,TrbIdent->BED_CODBLO,TrbIdent->BED_DATBLO})
		     TrbIdent->( DbSkip() )
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Via de cartao magnetico nao existente..								³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If PLSPOSGLO(PLSINTPAD(),__aCdCri076[1],__aCdCri076[2]) .And. ;
		   aScan(aViasCart, {|x| x[1] == val(cViaCartao)}) == 0
		   If Len(aBD6) == 0
		      aadd(aCodCri,{__aCdCri076[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   		      aadd(aCodCri,{"",STR0021,"",,,cCodPad,cCodPro}) //"Entre as vias geradas para este usuario, nao existe via com este numero."
		      aadd(aCodCri,{"",STR0022,cViaCartao,,,cCodPad,cCodPro}) //"Numero da via do cartao do usuario: "
		   Else
	          For nFor := 1 To Len(aBD6)
	              cCodPad := aBD6[nFor,3]
	              cCodPro := aBD6[nFor,4]
		          aadd(aCodCri,{__aCdCri076[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   			      aadd(aCodCri,{"",STR0021,"",,,cCodPad,cCodPro}) //"Entre as vias geradas para este usuario, nao existe via com este numero."
			      aadd(aCodCri,{"",STR0022,cViaCartao,,,cCodPad,cCodPro}) //"Numero da via do cartao do usuario: "
			  Next
		   Endif
		   TrbIdent->(DbCloseArea())


   		   Return({.F.,aCodCri})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Via de cartao magnetico bloqueada.	  								³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Elseif PLSPOSGLO(PLSINTPAD(),__aCdCri077[1],__aCdCri077[2]) .And. ;
		       (i := aScan(aViasCart, {|x| x[1] == val(cViaCartao) .and. x[2] == "1" .and. x[5] <= dData })) <> 0
				If Len(aBD6) == 0
				   aadd(aCodCri,{__aCdCri077[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   				   aadd(aCodCri,{"",STR0023,cViaCartao,,,cCodPad,cCodPro}) //"Numero da via do cartao magnetico do usuario: "
				   aadd(aCodCri,{"",STR0024,aViasCart[i][4],,,cCodPad,cCodPro})  //"Codigo do Bloqueio:  "
				   aadd(aCodCri,{"",STR0025+ Posicione("SX5",1,xFilial("SX5")+"BG"+aViasCart[i][4],"X5_DESCRI"),,,,cCodPad,cCodPro}) //"Motivo do Bloqueio:  "
				   aadd(aCodCri,{"",STR0026,dtoc(aViasCart[i][5]),,,cCodPad,cCodPro})  //"Data do Bloqueio: "
				Else
	               For nFor := 1 To Len(aBD6)
	                   cCodPad := aBD6[nFor,3]
	                   cCodPro := aBD6[nFor,4]
				       aadd(aCodCri,{__aCdCri077[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   				       aadd(aCodCri,{"",STR0023,cViaCartao,,,cCodPad,cCodPro}) //"Numero da via do cartao magnetico do usuario: "
				       aadd(aCodCri,{"",STR0024,aViasCart[i][4],,,cCodPad,cCodPro})  //"Codigo do Bloqueio:  "
				       aadd(aCodCri,{"",STR0025+ Posicione("SX5",1,xFilial("SX5")+"BG"+aViasCart[i][4],"X5_DESCRI"),,,,cCodPad,cCodPro}) //"Motivo do Bloqueio:  "
				       aadd(aCodCri,{"",STR0026,dtoc(aViasCart[i][5]),,,cCodPad,cCodPro})  //"Data do Bloqueio: "
				   Next
				Endif

				TrbIdent->(DbCloseArea())


	   			Return({.F.,aCodCri})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Via de cartao magnetico vencida		  								³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Elseif PLSPOSGLO(PLSINTPAD(),__aCdCri078[1],__aCdCri078[2]) .And. ;
		       (i := aScan(aViasCart, {|x| x[1] == val(cViaCartao) .and. x[3] < dData})) <> 0
				If Len(aBD6) == 0
				   aadd(aCodCri,{__aCdCri078[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   				   aadd(aCodCri,{"",STR0023,cViaCartao,,,cCodPad,cCodPro}) //"Numero da via do cartao magnetico do usuario: "
				   aadd(aCodCri,{"",STR0028,dtoc(aViasCart[i][3]),,,cCodPad,cCodPro}) 		 //"Data do Vencimento: "
				Else
	               For nFor := 1 To Len(aBD6)
	                   cCodPad := aBD6[nFor,3]
	                   cCodPro := aBD6[nFor,4]
				       aadd(aCodCri,{__aCdCri078[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   				       aadd(aCodCri,{"",STR0023,cViaCartao,,,cCodPad,cCodPro}) //"Numero da via do cartao magnetico do usuario: "
				       aadd(aCodCri,{"",STR0028,dtoc(aViasCart[i][3]),,,cCodPad,cCodPro}) 		 //"Data do Vencimento: "
				   Next
				Endif

				TrbIdent->(DbCloseArea())

   				Return({.F.,aCodCri})
		Else
			TrbIdent->(DbCloseArea())
		Endif
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BA1")
If ExistBlock("PLSDDUSR")
   ExecBlock("PLSDDUSR",.F.,.F.,{BA1->BA1_CODINT})
Endif

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSDADRDA³ Autor ³ Tulio Cesar           ³ Data ³ 25.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna dados de uma rede de atendimento...                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
[01] Valido ou Invalido
[02] Codigo Microsiga
[03] Codigo Antigo
[04] Estado + Registro + Sigla
[05] Codigo Profissional Saude
[06] Nome Rede Atendimento
[07] Nome Reduzido Rede Atendimento
[08] Tipo Empresa
[09] Data Bloqueio
[10] Motivo Bloqueio
[11] Parametro obsoleto //RDA Externo (Sim/Nao)
[12] Codigo + Local do Local de Atendimento Selecionado
[13] Codigo da Especialidade Selecionada
[14] Operadora RDA
[15] Codigo da sub-especialidade (opcional)
[16] CPF/CGC da Rede de atendimento

cCodigo  - Codigo
cCodInt  - Cod Operadora
cTipo    - "1" Codigo Microsiga
           "2" Codigo Antigo
           "3" Estado + Registro + Sigla
           "4" Codigp Profissional Saude
lPosic   - Mantem posicionado os arquivos ou nao
/*/
Function PLSDADRDA(cCodInt,cCodigo,cTipo,dData,cCodLoc,cCodEsp,cCodPad,cCodPro,aBD6,lLoadRda,cEspSol,cEspExe,lDesEsp)
LOCAL nFor     := 0
LOCAL cTrtExe  := ""
LOCAL aRet     := {}
LOCAL aCodCri  := {}
LOCAL aCarRDA  := {}
LOCAL aRetFun  := {}
LOCAL lRDAInt  := .F.
LOCAL lRet     := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros default...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT cTipo    := "1"
DEFAULT cCodLoc  := ""
DEFAULT cCodEsp  := ""
DEFAULT cCodPad  := ""
DEFAULT cCodPro  := ""
DEFAULT aBD6     := {}
DEFAULT lLoadRda := .F.
DEFAULT cEspSol  := ""
DEFAULT cEspExe  := ""
DEFAULT lDesEsp	  := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na operadora...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSetOrder(1))
If ! BA0->(MsSeek(xFilial("BA0")+Subs(cCodInt,1,ntCodOpe)))
   PLSPOSGLO(PLSINTPAD(),__aCdCri012[1],__aCdCri012[2])

   If Len(aBD6) == 0
      aadd(aCodCri,{__aCdCri012[1],PLSBCTDESC(),Subs(cCodInt,1,ntCodOpe),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
   Else
	  For nFor := 1 To Len(aBD6)
	      cCodPad := aBD6[nFor,3]
	      cCodPro := aBD6[nFor,4]
          aadd(aCodCri,{__aCdCri012[1],PLSBCTDESC(),Subs(cCodInt,1,ntCodOpe),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
      Next
   Endif

   If !lLoadRda
	   Return({.F.,aCodCri})
   Else
   	   lRet 	:= .F.
       aRetFun 	:= {.F.,aCodCri}
   EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seja qual for o metodo de pesquisa deve se posicionar no BAU...     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "1" .And. lRet
   BAU->(DbSetOrder(1))
   If ! BAU->(MsSeek(xFilial("BAU")+cCodigo))
      PLSPOSGLO(PLSINTPAD(),__aCdCri013[1],__aCdCri013[2])

      If Len(aBD6) == 0
         aadd(aCodCri,{__aCdCri013[1],PLSBCTDESC(),cCodigo,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
      Else
	     For nFor := 1 To Len(aBD6)
	         cCodPad := aBD6[nFor,3]
	         cCodPro := aBD6[nFor,4]
             aadd(aCodCri,{__aCdCri013[1],PLSBCTDESC(),cCodigo,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
         Next
      Endif

	  If !lLoadRda
	      Return({.F.,aCodCri})
	  Else
	      lRet 	  := .F.
	      aRetFun := {.F.,aCodCri}
	  EndIf
   Endif
Else
   //outros cTipo devem ser inseridos aqui...
Endif

aRetBAW := PLSVldBAW(cCodInt,aBD6,aCodCri,cCodPad,cCodPro,lLoadRda,dData,cCodigo)
If ! aRetBAW[1]
   Return(aRetBAW)
Endif

If lRet
	aRetFun := PLSVDLOCRD(BAU->BAU_CODIGO,cCodInt,dData,cCodLoc,cCodPad,cCodPro,aBD6)

	If !aRetFun[1]
		If !lLoadRda
			Return(aRetFun)
		Else
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet
	aRetFun := PLSVDESPRD(BAU->BAU_CODIGO,cCodInt,BB8->BB8_CODLOC,cCodEsp,dData,cCodPad,cCodPro,aBD6,cEspSol,cEspExe,lDesEsp)

	If !aRetFun[1]
		If !lLoadRda
			Return(aRetFun)
		Else
			lRet := .F.
		EndIf
	EndIf

	If BB8->(FieldPos("BB8_TRTEXE")) > 0
	   cTrtExe := BB8->BB8_TRTEXE
	   If Empty(cTrtExe)
	      cTrtExe := "1"
	   Endif
	   //"1" Checar executante
	   //"0" Nao checar executante e sim na especialidade da RDA da guia...
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta caracterizacao desse local de atendimento para a rda...       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCarRDA := PLSRDAREF('BBK',BAU->BAU_CODIGO+cCodInt+BB8->BB8_CODLOC+BAX->BAX_CODESP)
EndIf
//Verifica se e uma RDA de intercambio...
lRDAInt := ( BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE") )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta retorno...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := {.T.,;				//01
          BAU->BAU_CODIGO,;	//02
          BAW->BAW_CODANT,;	//03
          BAU->(BAU->BAU_ESTCR+BAU->BAU_CONREG+BAU->BAU_SIGLCR),;//04
          BAU->BAU_CODBB0,;	//05
          BAU->BAU_NOME,;	//06
          BAU->BAU_NREDUZ,;	//07
          BAU->BAU_TIPPE,;	//08
          BAU->BAU_DATBLO,;	//09
          BAU->BAU_CODBLO,;	//10
          .F.,;				//11
          BB8->BB8_CODLOC,;	//12
          BB8->BB8_LOCAL,;	//13
          cCodInt,;			//14
          BAX->BAX_CODESP,;	//15
          BAU->BAU_CPFCGC,;	//16
          BAQ->BAQ_DESCRI,;	//17
          BB8->(BB8_CODLOC+BB8_LOCAL),;//18
          BB8->BB8_DESLOC,;	//19
          AllTrim(BB8->BB8_END)+"+"+AllTrim(BB8->BB8_NR_END)+"-"+AllTrim(BB8->BB8_COMEND)+"-"+AllTrim(BB8->BB8_BAIRRO),;//20
          BAX->BAX_CODSUB,;	//21
          BA0->BA0_GRUOPE,;	//22
          BB8->BB8_OBRCLI,;	//23
          cTrtExe,;			//24
          BAU->BAU_CATHOS,;	//25
          aCarRDA,;			//26
          BAU->BAU_TIPPRE,;	//27
          BAU->BAU_CODOPE,;	//28
          lRdaInt,;			//29
          BAU->BAU_ALTCUS,; //30
          BAU->BAU_SIGLCR,; //31
          BAU->BAU_CONREG,;//32
          Iif(BAU->(FieldPos("BAU_ACEPAR") ) > 0,BAU->BAU_ACEPAR,"0"),; //33
          Iif(BAU->(FieldPos("BAU_QTDUS")  ) > 0,BAU->BAU_QTDUS, 0 )}   //34

aDadRda := aClone(aRet)

If !lRet
	aRet := aClone(aRetFun)
EndIf

Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsRDAOpe   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava RDA da operadora                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRDAOpe(cOpeRda,cCodRda,cNomRda,cEstCr,cSigCr,cNumCr)

BM3->(DbSetOrder(1))
If ! BM3->(MsSeek(xFilial("BM3")+cOpeRda+cOpeRda))
   BM3->(RecLock("BM3",.T.))
   BM3->BM3_CODINT := cOpeRda
   BM3->BM3_MATRIC := cCodRda
   BM3->BM3_NOMCRE := cNomRda
   BM3->BM3_ESTCR  := cEstCr
   BM3->BM3_SIGCR  := cSigCr
   BM3->BM3_NUMCR  := cNumCr
   BM3->(MsUnLock())
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsRtCdUsr  ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRtCdUsr()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Para garantir que tem uma arae aberta
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DbSelectArea("BA0")

Return(StrZero(Val(RetCodUsr()),6))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsConCri   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSConCri(cDado)
LOCAL nPos := AsCan(__aTipCri,{|x| x[1] == cDado})
Return(__aTipCri[nPos,2])
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSESPNIV³ Autor ³ Tulio Cesar           ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Espelha os niveis de acordo com a Tabela de honorarios...  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSESPNIV(cCdTbPd)
LOCAL aNivRet := { 0, {} }, aNiveis := {}
LOCAL nInd    := 0
LOCAL nMax    := 0
LOCAL nJ 	  := 0
LOCAL nI 	  := 1
LOCAL lTeDig  := .F.
LOCAL nPos    := 0
LOCAL aFunRet

nPos := Ascan(__aTipTab,{ |x| x[1] == cCdTbPd})
If nPos == 0
   BR4->(DbSetOrder(1))
   BR4->(MsSeek(xFilial("BR4")+cCdTbPd))
   While ! BR4->(Eof()) .And. BR4->(BR4_FILIAL+BR4_CODPAD) == xFilial("BR4")+cCdTbPd
       AaDd(aNiveis,Val(BR4->BR4_DIGITO))
       If BR4->BR4_DIGVER <> '0' .AND. !Empty(BR4->BR4_DIGVER) // tratamento para codigos que nao tenha digitos
   	      lTeDig := .T.
	   Endif
   BR4->( DbSkip() )
   EndDo
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //| Alteracao Daher: ele nao funcionava correto para + de 3 niveis		 	|
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lTeDig
   	  For nInd := Len(aNiveis)-2 To 1 Step - 1
		  nI := nInd
		  while nI >= 1
		        nJ += aNiveis[nI]
		   	    nI--
		  enddo
		  aadd(aNivRet[2],{1, nJ, Str(nInd, 1), "" })
		  aNivRet[1] ++
		  nJ := 0
	  Next
   Else
	  For nInd := Len(aNiveis)-1 To 1 Step - 1
		  nI := nInd
		  while nI >= 1
		        nJ += aNiveis[nI]
			    nI--
		  enddo
		  aadd(aNivRet[2],{1, nJ, Str(nInd, 1), "" })
		  aNivRet[1] ++
		  nJ := 0
	  Next
   Endif

   nMax := Len(aNivRet[2])
   nInd := 1
   While nMax >= nInd
         aNivRet[2,nInd,4] := "CDNV0"+StrZero(nInd,1)
	     nInd ++
   Enddo
   aadd(__aTipTab,{cCdTbPd,aNivRet})
   aFunRet := aClone(aNivRet)
Else
   aFunRet := aClone(__aTipTab[nPos,2])
Endif

Return(aFunRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsGatNiv   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGatNiv(cCodTab,cCodPro,cAlias,lMemory,lNivel,nRecnoBd6)
LOCAL aRet    := PLSESPNIV(cCodTab)
LOCAL nInd    := 0
LOCAL cMacro  := ""
LOCAL nOrdBR8 := 0
LOCAL nPosBR8 := 0
DEFAULT lMemory   := .F.
DEFAULT lNivel	  := .F.
DEFAULT nRecnoBd6 := 0

If nRecnoBd6 > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratar Situacao Adversa x Regra no Contas Medicas	   	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSSITADV(cCodTab,cCodPro,nRecnoBd6)
Endif

If !lMemory
	For nInd := 1 To aRet[1]
	    cMacro     := "M->"+cAlias+"_CDNV0"+StrZero(nInd,1)
	    &(cMacro)  := Subs(cCodPro,aRet[2,nInd,1],aRet[2,nInd,2])
	Next
	If lNivel

		nOrdBR8 := BR8->(IndexOrd())
		nPosBR8 := BR8->(Recno())

		BR8->(DbSetOrder(1))
		BR8->(MsSeek(xFilial("BR8")+cCodTab+cCodPro))

		cMacro     := "M->"+cAlias+"_NIVEL"
		&(cMacro)  := BR8->BR8_NIVEL

		BR8->(DbSetOrder(nOrdBR8))
		BR8->(DbGoTo(nPosBR8))

	Endif
Else
	For nInd := 1 To aRet[1]
	    cMacro     := cAlias+"->"+cAlias+"_CDNV0"+StrZero(nInd,1)
	    &(cMacro)  := Subs(cCodPro,aRet[2,nInd,1],aRet[2,nInd,2])
	Next
	If lNivel

		nOrdBR8 := BR8->(IndexOrd())
		nPosBR8 := BR8->(Recno())

		BR8->(DbSetOrder(1))
		BR8->(MsSeek(xFilial("BR8")+cCodTab+cCodPro))

		cMacro     := cAlias+"->"+cAlias+"_NIVEL"
		&(cMacro)  := BR8->BR8_NIVEL

		BR8->(DbSetOrder(nOrdBR8))
		BR8->(DbGoTo(nPosBR8))
	Endif
Endif

lRefresh := .T.

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsUpCpoNv  ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSUpCpoNv(cCodTab,cCodPro,cAlias)
LOCAL aRet    := PLSESPNIV(cCodTab)
LOCAL nInd
LOCAL cMacro
LOCAL aRetFun    := {}

For nInd := 1 To aRet[1]
    cMacro     := cAlias+"->"+cAlias+"_CDNV0"+StrZero(nInd,1)
    aadd(aRetFun,{cMacro,Subs(cCodPro,aRet[2,nInd,1],aRet[2,nInd,2])})
Next

Return(aRetFun)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsPRNFld   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSPRNFld(aCampos)
LOCAL aRet := {}
LOCAL nInd

For nInd := 1 To Len(aCampos)
    SX3->(DbSetOrder(2))
    If SX3->(MsSeek(aCampos[nInd,1]))

       If Empty(SX3->X3_CBOX)
          aadd(aRet,X3TITULO()+" : "+TransForm(aCampos[nInd,2],AllTrim(SX3->X3_PICTURE)))
       Else
          aadd(aRet,X3TITULO()+" : "+X3COMBO(aCampos[nInd,1],aCampos[nInd,2]))
       Endif
    Endif
Next

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³PLSPARANA ³ Autor ³ J£lio Wittwer         ³ Data ³ 17.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza an lise estrutural de parƒmetros / delimitadores   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ParAnalise(cExpressao)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Vetor [1] cStack -> Se preenchido, indica qual caracter na ³±±
±±³          ³ estrutura n„o est  coerente com a mesma.                   ³±±
±±³          ³ Vetor [2] aParam -> Array com os textos correspondentes    ³±±
±±³          ³ dentro das estruturas.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA080                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ expC1 = Texto a ser analisado.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSParAna(cTexto)
Local cStack:=""  , cAspas:=""
Local aSepFunc:={"()","[]","{}"}, aParam:={}
Local nPosAt:=1 , uLastPar:=1 , cPosAtual
Local uAbre , uFecha , cSeparador:=","
// Arranca os caracteres da esquerda se forem 'espa‡o' ou 'TAB'
While left(cTexto,1)==" " .or. left(cTexto,1)==chr(9)
   cTexto:=right(cTexto,len(cTexto)-1)
EndDo
While nPosAt<=len(cTexto)
   cPosAtual:=substr(cTexto,nPosAt,1)
   If cPosAtual==chr(34) .or. cPosAtual==chr(39)	// Achou "ASPAS"
		cAspas:=If(empty(cAspas),cPosAtual,If(cAspas == cPosAtual,"",cAspas))
   Endif
   If empty(cAspas)			// Apenas analiza a estrutura caso nao esteja entre aspas
      uAbre :=ascan(aSepFunc,{|_v|  left(_v,1) == cPosAtual})
      uFecha:=ascan(aSepFunc,{|_v| right(_v,1) == cPosAtual})
      If uAbre+uFecha>0		// Abriu ou Fechou uma estrutura
         If uAbre>0	// Abriu uma estrutura ! Acrescenta no STACK
            If !empty(substr(cTexto,uLastPar,nPosAt-uLastPar))
               aadd(aParam,substr(cTexto,uLastPar,nPosAt-uLastPar))
            Endif
	         uLastPar:=nPosAt+1	 ; cStack:=cStack+cPosAtual
         Else			// Fechou uma estrutura : Checa o STACK
            If right(cStack,1)==Left(aSepFunc[uFecha],1)	// Se fechou certo, tira do Stack
               cStack:=left(cStack,len(cStack)-1)
				Else	// Estrutura fechada incorretamente
					cStack:=right(aSepFunc[uFecha],1)
					EXIT
            Endif
            If !empty(substr(cTexto,uLastPar,nPosAt-uLastPar))
               aadd(aParam,substr(cTexto,uLastPar,nPosAt-uLastPar))
            Endif
	         uLastPar:=nPosAt+1
         Endif
      Else	// Verifica separador
			If cPosAtual==cSeparador
            aadd(aParam,substr(cTexto,uLastPar,nPosAt-uLastPar))
            uLastPar:=nPosAt+1
         Endif
      Endif
   Endif
	nPosAt++
EndDo
IF !empty(cTexto) .and. len(aParam) == 0
	aadd(aParam,alltrim(cTexto))
Endif
cStack+=if(empty(cAspas),"",cAspas)
Return {cStack,aParam}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSEXPIVL³ Autor ³ Tulio Cesar           ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o valor de uma identificacao (Cartao Magnetico)    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSEXPIVL(	cCodInt,cCodEmp,cConEmp,cVerCon,cCodPla,cVerPla,cTipoGru,nViaTot,;
					cTipUsr,cGrauPar,cMatric,cTipReg,cSUBCON,cVERSUB,cMotivo)
LOCAL cSQL, cArea := Alias()
LOCAL cBJAName 	:= BJA->(RetSQLName("BJA"))
LOCAL cFilBJA  	:= xFilial("BJA")
LOCAL cBJBName 	:= BJB->(RetSQLName("BJB"))
LOCAL cFilBJB  	:= xFilial("BJB")
LOCAL cBJCName 	:= BJC->(RetSQLName("BJC"))
LOCAL cFilBJC  	:= xFilial("BJC")
LOCAL aValor   	:= { 0, "0", "", "", "", "", 0, .T., 0, "", cCodInt,cCodEmp,cMatric,cTipReg }
LOCAL lFound   	:= .F., nVia := 0
Local aVetor	:= {}, nOldMod
Local aNumero	:= {}
Local aArea     := GetArea()

cSQL := "SELECT COUNT(*) CONTADOR FROM "+BED->(RetSQLName("BED"))+" WHERE "
cSQL += "BED_FILIAL = '"+xFilial("BED")+"' AND "
cSQL += "BED_CODINT = '"+cCodInt+"' AND "
cSQL += "BED_CODEMP = '"+cCodEmp+"' AND "
cSQL += "BED_MATRIC = '"+cMatric+"' AND "
cSQL += "BED_TIPREG = '"+cTipReg+"' AND "
cSQL += "BED_CONEMP = '"+cConEmp+"' AND "
cSQL += "BED_VERCON = '"+cVerCon+"' AND "
cSQL += "BED_SUBCON = '"+cSubCon+"' AND "
cSQL += "BED_VERSUB = '"+cVerSub+"' AND "
cSQL += "BED_MOTIVO = '"+cMotivo+"' AND "
cSQL += "BED_DTSOLI <= '"+Dtos(dDataBase)+"' AND D_E_L_E_T_ = ''"

PLSQuery(cSQL,"TrbBED")
nVia := CONTADOR + 1
aValor[7] := nVia
DbCloseArea()
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for do pessoa juridica procuro algo nos contratos...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoGru == "2" .And. ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura no Nivel Sub-Contrato - BJC                       ³
    //³ O sistema ira buscar a parametrizacao na seguinte ordem:  ³
    //³                  |  Tipo Usuario  ³  Grau Parentesco      ³
    //³       Preechido  |       Sim      ³          Sim          ³
    //³                  |       Nao      ³          Sim          ³
    //³                  |       Sim      ³          Nao          ³
    //³                  |       Nao      ³          Nao          ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Sub-Contrato - Tp Usuario Preenchido / Grau Parentesco Preenchido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJC_VALOR, BJC_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJCName+" WHERE "
	cSQL += "BJC_FILIAL = '"+cFilBJC+"' AND "
	cSQL += "BJC_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJC_CODEMP = '"+cCodEmp+"' AND "
	cSQL += "BJC_NUMCON = '"+cConEmp+"' AND "
	cSQL += "BJC_VERCON = '"+cVerCon+"' AND "
	cSQL += "BJC_SUBCON = '"+cSubCon+"' AND "
	cSQL += "BJC_VERSUB = '"+cVerSub+"' AND "
	cSQL += "BJC_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJC_TIPUSR = '"+cTipUsr+"' AND "
	cSQL += " BJC_GRAUPA = '"+cGrauPar+"') AND "
	cSQL += Str(nVia)+" >= BJC_EMIDE AND "+Str(nVia)+" <= BJC_EMIATE AND "
	cSQL += cBJCName+".D_E_L_E_T_ = ''"
	PLSQuery(cSQL,"TrbBJC")

	If !  TrbBJC->(Eof())
		aValor[1] 	:= TrbBJC->BJC_VALOR
		aValor[2] 	:= TrbBJC->BJC_COBRAR
		aValor[9]   := TrbBJC->REG
		aValor[10]  := "BJC"
		lFound 		:= .T.
	Endif
	TrbBJC->(DbCloseArea())
	RestArea(aArea)

	If ! lFound
     	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Nivel Sub-Contrato - Tp Usuario Vazio / Grau Parentesco Preenchido     ³
     	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSQL := "SELECT BJC_VALOR, BJC_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJCName+" WHERE "
		cSQL += "BJC_FILIAL = '"+cFilBJC+"' AND "
		cSQL += "BJC_CODINT = '"+cCodInt+"' AND "
		cSQL += "BJC_CODEMP = '"+cCodEmp+"' AND "
		cSQL += "BJC_NUMCON = '"+cConEmp+"' AND "
		cSQL += "BJC_VERCON = '"+cVerCon+"' AND "
		cSQL += "BJC_SUBCON = '"+cSubCon+"' AND "
		cSQL += "BJC_VERSUB = '"+cVerSub+"' AND "
		cSQL += "BJC_MOTIVO = '"+cMotivo+"' AND "
    	cSQL += "(BJC_TIPUSR = '"+Space(Len(cTipUsr))+"' AND "
     	cSQL += " BJC_GRAUPA = '"+cGrauPar+"') AND "
		cSQL += Str(nVia)+" >= BJC_EMIDE AND "+Str(nVia)+" <= BJC_EMIATE AND "
		cSQL += cBJCName+".D_E_L_E_T_ = ''"
		PLSQuery(cSQL,"TrbBJC")

		If !  TrbBJC->(Eof())
			aValor[1] 	:= TrbBJC->BJC_VALOR
			aValor[2] 	:= TrbBJC->BJC_COBRAR
			aValor[9]   := TrbBJC->REG
			aValor[10]  := "BJC"
			lFound 		:= .T.
		Endif
		TrbBJC->(DbCloseArea())
		RestArea(aArea)
	Endif

	If ! lFound
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Nivel Sub-Contrato - Tp Usuario Preenchido / Grau Parentesco Vazio     ³
     	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSQL := "SELECT BJC_VALOR, BJC_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJCName+" WHERE "
		cSQL += "BJC_FILIAL = '"+cFilBJC+"' AND "
		cSQL += "BJC_CODINT = '"+cCodInt+"' AND "
		cSQL += "BJC_CODEMP = '"+cCodEmp+"' AND "
		cSQL += "BJC_NUMCON = '"+cConEmp+"' AND "
		cSQL += "BJC_VERCON = '"+cVerCon+"' AND "
		cSQL += "BJC_SUBCON = '"+cSubCon+"' AND "
		cSQL += "BJC_VERSUB = '"+cVerSub+"' AND "
		cSQL += "BJC_MOTIVO = '"+cMotivo+"' AND "
    	cSQL += "(BJC_TIPUSR = '"+cTipUsr+"' AND "
     	cSQL += " BJC_GRAUPA = '"+Space(Len(cGrauPar))+"') AND "
		cSQL += Str(nVia)+" >= BJC_EMIDE AND "+Str(nVia)+" <= BJC_EMIATE AND "
		cSQL += cBJCName+".D_E_L_E_T_ = ''"
		PLSQuery(cSQL,"TrbBJC")

		If !  TrbBJC->(Eof())
			aValor[1] 	:= TrbBJC->BJC_VALOR
			aValor[2] 	:= TrbBJC->BJC_COBRAR
			aValor[9]   := TrbBJC->REG
			aValor[10]  := "BJC"
			lFound 		:= .T.
		Endif
		TrbBJC->(DbCloseArea())
		RestArea(aArea)
	Endif

	If ! lFound
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Nivel Sub-Contrato - Tp Usuario Vazio / Grau Parentesco Vazio          ³
     	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSQL := "SELECT BJC_VALOR, BJC_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJCName+" WHERE "
		cSQL += "BJC_FILIAL = '"+cFilBJC+"' AND "
		cSQL += "BJC_CODINT = '"+cCodInt+"' AND "
		cSQL += "BJC_CODEMP = '"+cCodEmp+"' AND "
		cSQL += "BJC_NUMCON = '"+cConEmp+"' AND "
		cSQL += "BJC_VERCON = '"+cVerCon+"' AND "
		cSQL += "BJC_MOTIVO = '"+cMotivo+"' AND "
		cSQL += "BJC_SUBCON = '"+cSubCon+"' AND "
		cSQL += "BJC_VERSUB = '"+cVerSub+"' AND "
    	cSQL += "(BJC_TIPUSR = '"+Space(Len(cTipUsr))+"' AND "
     	cSQL += " BJC_GRAUPA = '"+Space(Len(cGrauPar))+"') AND "
		cSQL += Str(nVia)+" >= BJC_EMIDE AND "+Str(nVia)+" <= BJC_EMIATE AND "
		cSQL += cBJCName+".D_E_L_E_T_ = ''"
		PLSQuery(cSQL,"TrbBJC")

		If !  TrbBJC->(Eof())
			aValor[1] 	:= TrbBJC->BJC_VALOR
			aValor[2] 	:= TrbBJC->BJC_COBRAR
			aValor[9]   := TrbBJC->REG
			aValor[10]  := "BJC"
			lFound 		:= .T.
		Endif
		TrbBJC->(DbCloseArea())
		RestArea(aArea)
	Endif

Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Procura no Nivel Produto - BJB                            ³
   //³ O sistema ira buscar a parametrizacao na seguinte ordem:  ³
   //³                  |  Tipo Usuario  ³  Grau Parentesco      ³
   //³       Preechido  |       Sim      ³          Sim          ³
   //³                  |       Nao      ³          Sim          ³
   //³                  |       Sim      ³          Nao          ³
   //³                  |       Nao      ³          Nao          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Produto - Tp Usuario Preenchido / Grau Parentesco Preenchido     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJB_VALOR, BJB_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJBName+" WHERE "
	cSQL += "BJB_FILIAL = '"+cFilBJB+"' AND "
	cSQL += "BJB_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJB_CODIGO = '"+cCodPla+"' AND "
	cSQL += "BJB_VERSAO = '"+cVerPla+"' AND "
	cSQL += "BJB_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJB_TIPUSR = '"+cTipUsr+"' AND "
	cSQL += " BJB_GRAUPA = '"+cGrauPar+"') AND "
	cSQL += Str(nVia)+" >= BJB_EMIDE AND "+Str(nVia)+" <= BJB_EMIATE AND "
	cSQL += cBJBName+".D_E_L_E_T_ = ''"
	PLSQuery(cSQL,"TrbBJB")

	If !  TrbBJB->(Eof())
		aValor[1] 	:= TrbBJB->BJB_VALOR
		aValor[2] 	:= TrbBJB->BJB_COBRAR
		aValor[9]   := TrbBJB->REG
		aValor[10]  := "BJB"
		lFound 		:= .T.
	Endif
	TrbBJB->(DbCloseArea())
	RestArea(aArea)
Endif

If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Produto - Tp Usuario Vazio / Grau Parentesco Preenchido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJB_VALOR, BJB_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJBName+" WHERE "
	cSQL += "BJB_FILIAL = '"+cFilBJB+"' AND "
	cSQL += "BJB_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJB_CODIGO = '"+cCodPla+"' AND "
	cSQL += "BJB_VERSAO = '"+cVerPla+"' AND "
	cSQL += "BJB_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJB_TIPUSR = '"+Space(Len(cTipUsr))+"' AND "
	cSQL += " BJB_GRAUPA = '"+cGrauPar+"') AND "
	cSQL += Str(nVia)+" >= BJB_EMIDE AND "+Str(nVia)+" <= BJB_EMIATE AND "
	cSQL += cBJBName+".D_E_L_E_T_ = ''"
	PLSQuery(cSQL,"TrbBJB")

	If !  TrbBJB->(Eof())
		aValor[1] 	:= TrbBJB->BJB_VALOR
		aValor[2] 	:= TrbBJB->BJB_COBRAR
		aValor[9]   := TrbBJB->REG
		aValor[10]  := "BJB"
		lFound 		:= .T.
	Endif
	TrbBJB->(DbCloseArea())
	RestArea(aArea)
Endif

If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Produto - Tp Usuario Preenchido / Grau Parentesco Vazio          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJB_VALOR, BJB_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJBName+" WHERE "
	cSQL += "BJB_FILIAL = '"+cFilBJB+"' AND "
	cSQL += "BJB_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJB_CODIGO = '"+cCodPla+"' AND "
	cSQL += "BJB_VERSAO = '"+cVerPla+"' AND "
	cSQL += "BJB_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJB_TIPUSR = '"+cTipUsr+"' AND "
	cSQL += " BJB_GRAUPA = '"+Space(Len(cGrauPar))+"') AND "
	cSQL += Str(nVia)+" >= BJB_EMIDE AND "+Str(nVia)+" <= BJB_EMIATE AND "
	cSQL += cBJBName+".D_E_L_E_T_ = ''"
	PLSQuery(cSQL,"TrbBJB")

	If !  TrbBJB->(Eof())
		aValor[1] 	:= TrbBJB->BJB_VALOR
		aValor[2] 	:= TrbBJB->BJB_COBRAR
		aValor[9]   := TrbBJB->REG
		aValor[10]  := "BJB"
		lFound 		:= .T.
	Endif
	TrbBJB->(DbCloseArea())
    RestArea(aArea)
Endif

If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Produto - Tp Usuario Vazio / Grau Parentesco Vazio               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJB_VALOR, BJB_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJBName+" WHERE "
	cSQL += "BJB_FILIAL = '"+cFilBJB+"' AND "
	cSQL += "BJB_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJB_CODIGO = '"+cCodPla+"' AND "
	cSQL += "BJB_VERSAO = '"+cVerPla+"' AND "
	cSQL += "BJB_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJB_TIPUSR = '"+Space(Len(cTipUsr))+"' AND "
	cSQL += " BJB_GRAUPA = '"+Space(Len(cGrauPar))+"') AND "
	cSQL += Str(nVia)+" >= BJB_EMIDE AND "+Str(nVia)+" <= BJB_EMIATE AND "
	cSQL += cBJBName+".D_E_L_E_T_ = ''"
	PLSQuery(cSQL,"TrbBJB")

	If !  TrbBJB->(Eof())
		aValor[1] 	:= TrbBJB->BJB_VALOR
		aValor[2] 	:= TrbBJB->BJB_COBRAR
		aValor[9]   := TrbBJB->REG
		aValor[10]  := "BJB"
		lFound 		:= .T.
	Endif
	TrbBJB->(DbCloseArea())
    RestArea(aArea)
Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Procura no Nivel Operadora - BJA                          ³
    //³ O sistema ira buscar a parametrizacao na seguinte ordem:  ³
    //³                  |  Tipo Usuario  ³  Grau Parentesco      ³
    //³       Preechido  |       Sim      ³          Sim          ³
    //³                  |       Nao      ³          Sim          ³
    //³                  |       Sim      ³          Nao          ³
    //³                  |       Nao      ³          Nao          ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Operadora - Tp Usuario Preenchido / Grau Parentesco Preenchido   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJA_VALOR, BJA_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJAName+" WHERE "
	cSQL += "BJA_FILIAL = '"+cFilBJA+"' AND "
	cSQL += "BJA_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJA_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJA_TIPUSR = '"+cTipUsr+"' AND "
	cSQL += " BJA_GRAUPA = '"+cGrauPar+"') AND "
	cSQL += Str(nVia)+" >= BJA_EMIDE AND "+Str(nVia)+" <= BJA_EMIATE AND "
	cSQL += "  (BJA_VIGINI <= '"+DTOS(dDataBase)+"' OR BJA_VIGINI = ' ' ) AND "
	cSQL += "  (BJA_VIGFIN >= '"+DTOS(dDataBase)+"' OR BJA_VIGFIN = ' ') AND "
	cSQL += cBJAName+".D_E_L_E_T_ = ''"

	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBJA",.F.,.T.)

	If !  TrbBJA->(Eof())
		aValor[1] 	:= TrbBJA->BJA_VALOR
		aValor[2] 	:= TrbBJA->BJA_COBRAR
		aValor[9]   := TrbBJA->REG
		aValor[10]  := "BJA"
		lFound 		:= .T.
	Endif
	TrbBJA->(DbCloseArea())
    RestArea(aArea)
Endif

If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Operadora - Tp Usuario Vazio  / Grau Parentesco Preenchido       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJA_VALOR, BJA_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJAName+" WHERE "
	cSQL += "BJA_FILIAL = '"+cFilBJA+"' AND "
	cSQL += "BJA_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJA_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJA_TIPUSR = '"+Space(Len(cTipUsr))+"' AND "
	cSQL += " BJA_GRAUPA = '"+cGrauPar+"') AND "
	cSQL += Str(nVia)+" >= BJA_EMIDE AND "+Str(nVia)+" <= BJA_EMIATE AND "
	cSQL += "  (BJA_VIGINI <= '"+DTOS(dDataBase)+"' OR BJA_VIGINI = ' ' ) AND "
	cSQL += "  (BJA_VIGFIN >= '"+DTOS(dDataBase)+"' OR BJA_VIGFIN = ' ') AND "
	cSQL += cBJAName+".D_E_L_E_T_ = ''"
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBJA",.F.,.T.)

	If !  TrbBJA->(Eof())
		aValor[1] 	:= TrbBJA->BJA_VALOR
		aValor[2] 	:= TrbBJA->BJA_COBRAR
		aValor[9]   := TrbBJA->REG
		aValor[10]  := "BJA"
		lFound 		:= .T.
	Endif
	TrbBJA->(DbCloseArea())
    RestArea(aArea)
Endif

If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Operadora - Tp Usuario Preenchido / Grau Parentesco Vazio        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJA_VALOR, BJA_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJAName+" WHERE "
	cSQL += "BJA_FILIAL = '"+cFilBJA+"' AND "
	cSQL += "BJA_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJA_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJA_TIPUSR = '"+cTipUsr+"' AND "
	cSQL += " BJA_GRAUPA = '"+Space(Len(cGrauPar))+"') AND "
	cSQL += Str(nVia)+" >= BJA_EMIDE AND "+Str(nVia)+" <= BJA_EMIATE AND "
	cSQL += "  (BJA_VIGINI <= '"+DTOS(dDataBase)+"' OR BJA_VIGINI = ' ' ) AND "
	cSQL += "  (BJA_VIGFIN >= '"+DTOS(dDataBase)+"' OR BJA_VIGFIN = ' ') AND "
	cSQL += cBJAName+".D_E_L_E_T_ = ''"
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBJA",.F.,.T.)

	If !  TrbBJA->(Eof())
		aValor[1] 	:= TrbBJA->BJA_VALOR
		aValor[2] 	:= TrbBJA->BJA_COBRAR
		aValor[9]   := TrbBJA->REG
		aValor[10]  := "BJA"
		lFound 		:= .T.
	Endif
	TrbBJA->(DbCloseArea())
    RestArea(aArea)
Endif

If ! lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nivel Operadora - Tp Usuario Vazio / Grau Parentesco Vazio             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "SELECT BJA_VALOR, BJA_COBRAR, R_E_C_N_O_ AS REG FROM "+cBJAName+" WHERE "
	cSQL += "BJA_FILIAL = '"+cFilBJA+"' AND "
	cSQL += "BJA_CODINT = '"+cCodInt+"' AND "
	cSQL += "BJA_MOTIVO = '"+cMotivo+"' AND "
	cSQL += "(BJA_TIPUSR = '"+Space(Len(cTipUsr))+"' AND "
	cSQL += " BJA_GRAUPA = '"+Space(Len(cGrauPar))+"') AND "
	cSQL += Str(nVia)+" >= BJA_EMIDE AND "+Str(nVia)+" <= BJA_EMIATE AND "
	cSQL += "  (BJA_VIGINI <= '"+DTOS(dDataBase)+"' OR BJA_VIGINI = ' ' ) AND "
	cSQL += "  (BJA_VIGFIN >= '"+DTOS(dDataBase)+"' OR BJA_VIGFIN = ' ') AND "	
	cSQL += cBJAName+".D_E_L_E_T_ = ''"
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBJA",.F.,.T.)

	If !  TrbBJA->(Eof())
		aValor[1] 	:= TrbBJA->BJA_VALOR
		aValor[2] 	:= TrbBJA->BJA_COBRAR
		aValor[9]   := TrbBJA->REG
		aValor[10]  := "BJA"
		lFound 		:= .T.
	Endif
	TrbBJA->(DbCloseArea())
    RestArea(aArea)
Endif

If ExistBlock("PLSCTVL")
   aValor := ExecBlock("PLSCTVL",.F.,.F.,{aValor,cCodInt,cCodEmp,cConEmp,cVerCon,cCodPla,cVerPla,cTipoGru,nViaTot,;
					cTipUsr,cGrauPar,cMatric,cTipReg,cSUBCON,cVERSUB,cMotivo})
Endif

If aValor[1] > 0 .And. aValor[2] = "2"		// Direto para o usuario

	aNumero 	:= PLSA625MDa(Str(Year(dDataBase), 4),StrZero(Month(dDataBase), 2),"1","6")
	BA3->(MsSeek(xFilial("BA3") + cCodInt + cCodEmp + cMatric))
	aCliente 	:= PLSAVERNIV(	cCodInt,cCodEmp,cMatric,BA3->BA3_TIPOUS,cConEmp,cVerCon,cSubCon,cVerSub,1,cTipReg)

	aVetor :={ 	{"E1_PREFIXO", aNumero[1],Nil},;
				{"E1_NUM", aNumero[2],Nil},;
				{"E1_PARCELA", Space(Len(SE1->E1_PARCELA)),Nil},;
  				{"E1_TIPO", GetMv("MV_PLSTIP", .F., "DP "),Nil},;
    			{"E1_CLIENTE", aCliente[1][1],Nil},;
    			{"E1_LOJA", aCliente[1][2],Nil},;
			    {"E1_VENCTO"   ,dDataBase,Nil},;
			    {"E1_VENCREA"   ,DataValida(dDataBase),Nil},;
			    {"E1_EMISSAO"  ,dDataBase,Nil},;
			    {"E1_NATUREZ"  ,GetMv("MV_PLSNAT", .F., "PLS"),Nil},;
			    {"E1_VALOR"    ,aValor[1],Nil},;
			    {"E1_SALDO"    ,aValor[1],Nil},;
			    {"E1_ANOBASE"  ,Str(Year(dDataBase), 4),Nil},;
			    {"E1_MESBASE"  ,StrZero(Month(dDataBase), 2),Nil},;
			    {"E1_CODINT"   ,cCodInt,Nil},;
			    {"E1_CODEMP"   ,cCodEmp,Nil},;
			    {"E1_MATRIC"   ,cMatric,Nil},;
			    {"E1_TIPREG"   ,cTipReg,Nil},;
			    {"E1_CONEMP"   ,cConEmp,Nil},;
			    {"E1_VERCON"   ,cVerCon,Nil},;
			    {"E1_SUBCON"   ,cSubCon,Nil},;
			    {"E1_VERSUB"   ,cVerSub,Nil}}
   			    If SE1->( Fieldpos("E1_PLORIG") ) > 0
   			    	Aadd( aVetor, {"E1_PLORIG",'6',Nil})
   			    Endif

	aValor[3] := aVetor[1][2]
	aValor[4] := aVetor[2][2]
	aValor[5] := aVetor[3][2]
	aValor[6] := aVetor[4][2]
	lMsErroAuto := .F.
	lMsHelpAuto := .T.

	nOldMod := nModulo
	nModulo := 6
	MSExecAuto({|x,y| Fina040(x,y)},aVetor,3)
	If ! lMsErroAuto

		__cCodigo := PLSA510Cd()
		BBT->(RecLock("BBT",.T.))
		BBT->BBT_FILIAL := xFilial("BBT")
		BBT->BBT_CODIGO := __cCodigo
		BBT->BBT_CODOPE := cCodInt
		BBT->BBT_CODEMP := cCodEmp
		BBT->BBT_CONEMP := cConEmp
		BBT->BBT_VERCON := cVerCon
		BBT->BBT_SUBCON := cSubCon
		BBT->BBT_VERSUB := cVerSub
		BBT->BBT_MATRIC := cMatric
		BBT->BBT_CLIFOR := aCliente[1][1]
		BBT->BBT_LOJA   := aCliente[1][2]
		BBT->BBT_VALOR  := aValor[1]
		BBT->BBT_NIVEL  := "4"
		BBT->BBT_ANOTIT := Str(Year(dDataBase), 4)
		BBT->BBT_MESTIT := StrZero(Month(dDataBase), 2)
		BBT->BBT_PREFIX := aNumero[1]
		BBT->BBT_NUMTIT := aNumero[2]
		BBT->BBT_TIPTIT := GetMv("MV_PLSTIP", .F., "DP ")
		BBT->BBT_RECPAG := "0"
		BBT->BBT_CODPLA := cCodPla
		BBT->BBT_VERSAO := cVerPla
		BBT->BBT_CODTIP := "107"	// Identificador de geracao direta ao usuario Cobranca
		BBT->(MsUnlock())          // Taxa de Adesao
	Else
	   aValor[8] := .F.
	Endif

	nModulo := nOldMod
Endif

If ! Empty(cArea)
	DbSelectArea(cArea)
Endif

Return(aValor)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSTROOPE³ Autor ³ Tulio Cesar           ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Troca a operadora...                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTROOPE()
LOCAL oDlg      := nil
LOCAL oBrw      := nil
LOCAL aDados  	:= {}
LOCAL bOK     	:= { || nReg := oBrw:nAt, nOpca := 1, oDlg:End() }
LOCAL bCancel 	:= { || nOpca := 0, oDlg:End() }
LOCAL oSay      := nil
LOCAL nOpca   	:= 0
LOCAL nReg		:= 0
LOCAL cSQL		:= ""
LOCAL cCodUsr 	:= PLSRtCdUsr()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ busca todas as operadoras deste usuario...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BX4->(DbSetOrder(1))
If BX4->(MsSeek(xFilial("BX4")+cCodUsr))
   While ! BX4->(Eof()) .And. BX4->(BX4_FILIAL+BX4_CODOPE) == xFilial("BX4")+cCodUsr
         aadd(aDados,{TransForm(BX4->BX4_CODINT,__cPictOpe)+" - "+Posicione("BA0",1,xFilial("BA0")+BX4->BX4_CODINT,"BA0_NOMINT"),IF(BX4->BX4_PADRAO=="1","ENABLE","DISABLE"),BX4->(Recno())})
   BX4->(DbSkip())
   Enddo
Else
   MsgInfo(STR0029) //"Nao existe operadoras vinculadas a este operador do sistema"
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0030 FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault() //"Operadoras Disponiveis"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados do usuario...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 020,005 SAY oSay PROMPT STR0031  SIZE 220,010 OF oDlg PIXEL  //"Codigo Operador "
@ 020,058 SAY oSay PROMPT cCodUsr SIZE 220,010 OF oDlg PIXEL

@ 040,005 SAY oSay PROMPT STR0032  SIZE 220,010 OF oDlg PIXEL  //"Nome Operador "
@ 040,058 SAY oSay PROMPT PLRETOPE() SIZE 220,010 OF oDlg PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objeto browse...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrw := TcBrowse():New( 060, 008, 340, 130,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )

oBrw:AddColumn(TcColumn():New("",nil,;
         nil,nil,nil,nil,015,.T.,.F.,nil,nil,nil,.T.,nil))
         oBrw:ACOLUMNS[1]:BDATA     := { || aDados[oBrw:nAt,2] }
oBrw:AddColumn(TcColumn():New(STR0033,nil,; //"Operadora"
         nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrw:ACOLUMNS[2]:BDATA     := { || aDados[oBrw:nAt,1] }

oBrw:SetArray(aDados)
oBrw:BLDBLCLICK := bOK
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT xEnChoiceBar(oDlg,bOK,bCancel)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso ele tenha confirmado a opcao grava na base de dados...         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
   Begin Transaction
   cSQL := "UPDATE "+RetSQLName("BX4")+" SET BX4_PADRAO = '0' WHERE BX4_FILIAL = '"+xFilial("BX4")+"' AND "
   cSQL += "BX4_CODOPE = '"+cCodUsr+"' AND D_E_L_E_T_ = ''  AND R_E_C_N_O_ <> "+Str(nReg)
   TCSQLExec(cSQL)

   BX4->(DbGoTo(nReg))
   BX4->(RecLock("BX4",.F.))
   BX4->BX4_PADRAO := "1"
   BX4->(MsUnLock())

   __cOpePad := PLSLOGUSR()
   End Transaction
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSLISOPE³ Autor ³ Tulio Cesar           ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Lista as operadoras...                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLISOPE(cCodOpe)
LOCAL cRet := ""
DEFAULT cCodOpe := PLSRtCdUsr()

BX4->(DbSetOrder(1))
If BX4->(MsSeek(xFilial("BX4")+cCodOpe))
   While ! BX4->(Eof()) .And. BX4->(BX4_FILIAL+BX4_CODOPE) == xFilial("BX4")+cCodOpe
         cRet += BX4->BX4_CODINT
   BX4->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSLOGUSR³ Autor ³ Tulio Cesar           ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Loga o operador do sistema                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLOGUSR(cCodOpe)
LOCAL cRet := ""
LOCAL nRecno
DEFAULT cCodOpe := PLSRtCdUsr()

If SIX->(MsSeek("BX42"))
	nRecno := BX4->( Recno() )

	BX4->( DbSetOrder(2) )//BX4_FILIAL + BX4_CODOPE + BX4_PADRAO

	If BX4->(MsSeek(xFilial("BX4")+cCodOpe+"1"))
	   cRet := BX4->BX4_CODINT
	Endif
	//quando eh rpc, ou seja, tissonlie, ptu online, o sistema pode nao retornar
	//corretamente o operador do sistema do pls dai o sistema se perde
	//gerando por exemplo um monte de bct com operadora vazia..
	If ("RPC" $ Funname()) .and. Empty(cRet)
		If BX4->(MsSeek(xFilial("BX4")))
			While !BX4->(Eof())
				If BX4->BX4_PADRAO == '1'
					cRet := BX4->BX4_CODINT
					exit
				Endif
				BX4->(DbSkip())
			Enddo
		Endif
	Endif
	BX4->( DbGoto(nRecno) )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsINICIA   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSINICIA()

If FindFunction('PLSCLSOP')
	PLSCLSOP()
Endif
__cOpePad := PLSLOGUSR()

Return(__cOpePad)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsMCorCM   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSMCorCM(aCores,aCdCores,cAlias)
LOCAL aArea		:= getArea()
LOCAL nOrdBCL 	:= BCL->(IndexOrd())
LOCAL nRecBCL 	:= BCL->(Recno())
LOCAL cOpePad	:= PLSINTPAD()
local cTipGui	:= getNewPar("MV_PLTPVIS","01|02|03|04|05|06|10")
DEFAULT aCores	:= {}

aCdCores := {}
BCL->(DbGoTop())
BCL->(DbSetOrder(1))
BCL->(MsSeek(xFilial("BCL")+cOpePad))

while ! BCL->(eof()) .And. BCL->(BCL_FILIAL+BCL_CODOPE) == xFilial("BCL")+cOpePad
	
	if allTrim(BCL->BCL_TIPGUI) $ cTipGui

		BJX->(DbSetOrder(1))
		if BJX->(MsSeek(xFilial("BJX")+BCL->(BCL_CODOPE+BCL_CODCOR)))
		
			aadd(aCdCores,{allTrim(BJX->BJX_IMGSIG),allTrim(BCL->BCL_DESCRI),BCL->BCL_TIPGUI})
			aadd(aCores,{cAlias+"->"+cAlias+'_CODCOR = "'+BCL->BCL_CODCOR+'"',AllTrim(BJX->BJX_IMGSIG)})
			
		endIf
		
	endIf	
    
BCL->( DbSkip() )
EndDo

BCL->(DbGoTo(nRecBCL))
BCL->(DbSetOrder(nOrdBCL))

RestArea(aArea)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSMONLEG  ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta legenda padrao...                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSMONLEG(oBrw,aCdCores,cTipoPer)
LOCAL nColIni := 055
LOCAL nLinIni := 005
LOCAL nAux    := 0
LOCAL nItens  := Len(aCdCores)
LOCAL nFor
If PlsGetVersao() >= 8
   Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefine o tamanho do mbrowse...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     nItens <= 6
       oBrw:oBrowse:nTop    := 32
ElseIf nItens <= 12
       oBrw:oBrowse:nTop    := 60
ElseIf nItens <= 18
       oBrw:oBrowse:nTop    := 80
Endif

oBrw:oBrowse:nBottom := oBrw:oBrowse:nBottom-oBrw:oBrowse:nTop
oBrw:oBrowse:nLeft   := oBrw:oBrowse:nLeft+018
oBrw:oBrowse:NRIGHT  := oBrw:oBrowse:NRIGHT-18

For nFor  := 1 To Len(aCdCores)

    If ( ! Empty(cTipoPer) ) .And. ( ! ( aCdCores[nFor,3] $ cTipoPer ) )
       Loop
    Endif

    If     nFor == 1
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[1,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[1,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 2
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[2,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[2,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 3
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[3,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[3,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 4
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[4,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[4,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 5
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[5,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[5,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 6
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[6,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[6,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 7
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[7,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[7,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 8
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[8,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[8,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 9
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[9,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[9,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 10
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[10,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[10,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 11
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[11,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[11,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 12
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[12,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[12,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 13
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[13,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[13,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 14
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[14,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[14,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 15
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[15,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[15,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 16
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[16,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[16,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 17
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[17,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[17,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 18
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[18,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[18,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 19
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[19,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[19,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    ElseIf nFor == 20
           @ nLinIni,nColIni BITMAP oBmp RESNAME aCdCores[20,1]  OF oBrw:oBrowse:OWND SIZE 20,20 NOBORDER WHEN .F. PIXEL
           @ nLinIni,nColIni+11 Say oSay PROMPT aCdCores[20,2] SIZE 070,010 OF oBrw:oBrowse:OWND PIXEL
    Endif

    nColIni := nColIni + 090
    nAux ++
    If nAux >= 6
       nLinIni += 013
       nColIni := 055
       nAux    := 0
    Endif
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSVLDHOR  ³ Autor ³ Tulio Cesar       ³ Data ³ 15.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida um horario digitado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDHOR(cHora)
LOCAL lRet := .F.

If ExistBlock("PLSVLDHR")
   lRet := ExecBlock("PLSVLDHR",.F.,.F.,{cHora})
Else
   If ( Subs(cHora,1,2) >= "00" .And. Subs(cHora,1,2) <= "23" ) .And. ;
      ( Subs(cHora,3,2) >= "00" .And. Subs(cHora,3,2) <= "60" )
      lRet := .T.
   Else
      Help("",1,"PLSVLDHOR")
   Endif
Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSNUMSE2  ³ Autor ³ Tulio Cesar       ³ Data ³ 23.11.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o proximo numero do SE2->E2_NUM. MV_PLNUME2        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSNUMSE2()
LOCAL cSQL
LOCAL cNum
LOCAL cPrefixo
Local aArea := GetArea()

cPrefixo := GetNewPar("MV_PLPREE2","")
cPrefixo := Eval({|| &cPrefixo })

dbSelectArea("SE2") // a funcao xFilial() precisa do arquivo aberto
cSQL := "SELECT MAX(E2_NUM) NUMERO "
cSQL += "FROM "+RetSQLName("SE2")+" "
cSQL += "WHERE E2_FILIAL = '"+xFilial("SE2")+"' AND "
If 'MSSQL' $ AllTrim(TcGetDB())
	cSQL += "LEN(RTRIM(E2_NUM)) = " + Str(TamSX3("E2_NUM")[1]) +" AND "
Else
 	cSQL += "LENGTH(TRIM(E2_NUM)) = " + Str(TamSX3("E2_NUM")[1]) +" AND "
EndIf
cSQL += "E2_PREFIXO = '"+cPrefixo+"' "
cSQL += "AND D_E_L_E_T_ = '' "

If AllTrim(TcGetDb()) = 'DB2'
	cSQL := strtran(cSQL,"TRIM","RTRIM")
EndIf

cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbNumSE2",.F.,.T.)

cNum :=  Soma1(TrbNumSE2->NUMERO,Len(SE2->E2_NUM))

TrbNumSE2->(DbCloseArea())
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Veritica tambem no BMW, pois sao pagamentos enviados para calculo de     ³
//³ impostos na folha de pagamento e pode ainda nao haver retornado          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("BMW") // a funcao xFilial() precisa do arquivo aberto
cSQL := "SELECT MAX(BMW_NUM) NUMERO "
cSQL += "FROM "+RetSQLName("BMW")+" "
cSQL += "WHERE BMW_FILIAL = '"+xFilial("BMW")+"' AND "
If 'MSSQL' $ AllTrim(TcGetDB())
	cSQL += "LEN(RTRIM(BMW_NUM)) = " + Str(TamSX3("BMW_NUM")[1]) +" AND "
Else
 	cSQL += "LENGTH(TRIM(BMW_NUM)) = " + Str(TamSX3("BMW_NUM")[1]) +" AND "
EndIf
cSQL += "BMW_PREFIX = '"+cPrefixo+"' "
cSQL += "AND D_E_L_E_T_ = '' "

If AllTrim(TcGetDb()) = 'DB2'
	cSQL := strtran(cSQL,"TRIM","RTRIM")
EndIf

cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbNumBMW",.F.,.T.)

If  TrbNumBMW->NUMERO >= cNum
    cNum :=  Soma1(TrbNumBMW->NUMERO,Len(SE2->E2_NUM))
Endif

TrbNumBMW->(DbCloseArea())
RestArea(aArea)

Return(cNum)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA600VI  ³ Autor ³ Tulio Cesar       ³ Data ³ 16.01.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao que valida os dados do intercambio no BT5           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA600VI()
LOCAL cSQL
LOCAL lRet := .T.
Local aArea := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja um contrato de intercambio analisa consistencia...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->BT5_INTERC == "1"
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se for parametrizado um generico (todas as operadoras) verifica se       ³
   //³ ja nao existe um assim...                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If M->BT5_ALLOPE == "1" .And. ! Empty(M->BT5_TIPOIN)
      cSQL := "SELECT BT5_FILIAL FROM "+RetSQLName("BT5")+" WHERE "
      cSQL += "BT5_FILIAL = '"+xFilial("BT5")+"' AND "
      cSQL += "BT5_CODINT = '"+BG9->BG9_CODINT+"' AND "
      cSQL += "BT5_INTERC = '1' AND "
      cSQL += "BT5_TIPOIN = '"+M->BT5_TIPOIN+"' AND "
      cSQL += "BT5_ALLOPE = '1' AND "
      cSQL += "D_E_L_E_T_ = ''"
      PLSQuery(cSQL,"PLSA600VI")

      If ! PLSA600VI->(Eof())
         lRet := .F.
         Help("",1,"PLS600VI01")
      Endif

      PLSA600VI->(DbCloseArea())
      RestArea(aArea)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se NAO for parametrizado um generico (todas as operadoras) verifica se   ³
   //³ ja nao existe um assim para a operadora informada...                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   ElseIf M->BT5_ALLOPE == "0" .And. ! Empty(M->BT5_OPEINT)
      cSQL := "SELECT BT5_FILIAL FROM "+RetSQLName("BT5")+" WHERE "
      cSQL += "BT5_FILIAL = '"+xFilial("BT5")+"' AND "
      cSQL += "BT5_CODINT = '"+BG9->BG9_CODINT+"' AND "
      cSQL += "BT5_INTERC = '1' AND "
      cSQL += "BT5_TIPOIN = '"+M->BT5_TIPOIN+"' AND "
      cSQL += "BT5_ALLOPE = '0' AND "
      cSQL += "BT5_OPEINT = '"+M->BT5_OPEINT+"' AND "
      cSQL += "D_E_L_E_T_ = ''"
      PLSQuery(cSQL,"PLSA600VI")

      If ! PLSA600VI->(Eof())
         lRet := .F.
         Help("",1,"PLS600VI02")
      Endif

      PLSA600VI->(DbCloseArea())
      RestArea(aArea)
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSUSRIEVE ³ Autor ³ Tulio Cesar         ³ Data ³ 17.01.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca dados de um usuario eventual...                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
[1] Status - "0" Usuario ja existe na base da operadora.
             "1" Usuario nao existe na base e pode ser incluido como intercambio eventual
             "2" nao existe paranetrizacao
[2] Tp Paramametrizacao - (.T. ou .F.) Foi um contrato generica a todas as operadoras ou especifico (Logico)
[3] Operadora do Contrato
[4] Codigo Grupo Empresa
[5] Contrato
[6] Versao Ocntrato
[7] SubContrato
[8] Versao SubContrato
[9] Tipo de Intercambio     "1" - Eventual
                            "2" - Repasse
                            "3" - Quando ele for um usuario da operadora padrao
/*/
Function PLSUSRIEVE(cMatrUsr,cTipo,dData)
Local aArea      := GetArea()
LOCAL cStatus    := "0"
LOCAL aRetUsrGen
LOCAL cSQL
LOCAL cOpeUsr
LOCAL lGeneric
LOCAL cOpeCont
LOCAL cCodEmp
LOCAL cConEmp
LOCAL cVerCon
LOCAL cSubCon
LOCAL cVerSub
LOCAL cTipoUsr
LOCAL cNReduz
LOCAL cOpePad    := PLSINTPAD()
LOCAL cGrpEmpInt := GetNewPar("MV_PLSGEIN","0050")
LOCAL cCodInE    := GetNewPar("MV_PLSCDIE","1")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros default...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT dData := dDataBase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o usuario e da base da operadora padrao de um retorno...              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetUsrGen := PLSDADUSR(cMatrUsr,cTipo,.F.,dData)

If aRetUsrGen[1]
   cTipoUsr := aRetUsrGen[43]
   Return({cStatus,lGeneric,cOpeCont,cCodEmp,cConEmp,cVerCon,cSubCon,cVerSub,cTipoUsr})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a operadora do usuario eventual...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "1"
   cOpeUsr := Subs(cMatrUsr,1,ntCodOpe)
Else
   cOpeUsr := "0"+Subs(cMatrUsr,1,3)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca o contrato de eventtual especifico para a operadora do usuario     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT BT5_CODINT, BT5_CODIGO, BT5_NUMCON, BT5_VERSAO, BT5_INTERC,BT5_TIPOIN,BT5_ALLOPE,BT5_OPEINT "
cSQL += "FROM "+BT5->(RetSQLName("BT5"))+" WHERE "
cSQL += "BT5_FILIAL = '"+xFilial("BT5")+"' AND "
cSQL += "BT5_CODINT = '"+cOpePad+"' AND "
cSQL += "BT5_CODIGO = '"+cGrpEmpInt+"' AND "
cSQL += "BT5_INTERC = '1' AND "
cSQL += "BT5_TIPOIN = '"+cCodInE+"' AND "
cSQL += "BT5_ALLOPE <> '1' AND "
cSQL += "BT5_OPEINT = '"+cOpeUsr+"' AND "
cSQL += "D_E_L_E_T_ = ''"
PLSQuery(cSQL,"PLSUSRIEVE")

If ! PLSUSRIEVE->(Eof())
   BQC->(DbSetOrder(1))
   BQC->(MsSeek(xFilial("BQC")+PLSUSRIEVE->(BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO)))
   cStatus  := "1"
   lGeneric := .F.
   cOpeCont := PLSUSRIEVE->BT5_CODINT
   cCodEmp  := PLSUSRIEVE->BT5_CODIGO
   cConEmp  := PLSUSRIEVE->BT5_NUMCON
   cVerCon  := PLSUSRIEVE->BT5_VERSAO
   cSubCon  := BQC->BQC_SUBCON
   cVerSub  := BQC->BQC_VERSUB
   cNReduz	:= BQC->BQC_NREDUZ
   PLSUSRIEVE->(DbCloseArea())
   RestArea(aArea)
Else
   PLSUSRIEVE->(DbCloseArea())
   RestArea(aArea)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Busca o contrato de eventtual generalizado...                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cSQL := "SELECT BT5_CODINT, BT5_CODIGO, BT5_NUMCON, BT5_VERSAO, BT5_INTERC,BT5_TIPOIN,BT5_ALLOPE,BT5_OPEINT "
   cSQL += "FROM "+BT5->(RetSQLName("BT5"))+" WHERE "
   cSQL += "BT5_FILIAL = '"+xFilial("BT5")+"' AND "
   cSQL += "BT5_CODINT = '"+cOpePad+"' AND "
   cSQL += "BT5_CODIGO = '"+cGrpEmpInt+"' AND "
   cSQL += "BT5_INTERC = '1' AND "
   cSQL += "BT5_TIPOIN = '"+Alltrim(cCodInE)+"' AND "
   cSQL += "BT5_ALLOPE = '1' AND "
   cSQL += "D_E_L_E_T_ = ''"
   PLSQuery(cSQL,"PLSUSRIEVE")

   If ! PLSUSRIEVE->(Eof())
      BQC->(DbSetOrder(1))
      BQC->(MsSeek(xFilial("BQC")+PLSUSRIEVE->(BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO)))
      cStatus  := "1"
      lGeneric := .T.
      cOpeCont := PLSUSRIEVE->BT5_CODINT
      cCodEmp  := PLSUSRIEVE->BT5_CODIGO
      cConEmp  := PLSUSRIEVE->BT5_NUMCON
      cVerCon  := PLSUSRIEVE->BT5_VERSAO
      cSubCon  := BQC->BQC_SUBCON
      cVerSub  := BQC->BQC_VERSUB
      cNReduz  := BQC->BQC_NREDUZ
   Endif
   PLSUSRIEVE->(DbCloseArea())
   RestArea(aArea)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se eu nao achar a parametrizacao no sistema devo emitir uma msg...       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cStatus == "0"
   cStatus := "2"
Endif

Return({cStatus,lGeneric,cOpeCont,cCodEmp,cConEmp,cVerCon,cSubCon,cVerSub,cTipoUsr,cNReduz})
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsVldInd   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsVldInd()
DbSelectarea("SX2")
DbClearFilter()
SIX->(DbSetOrder(1))
SX2->(DbSetOrder(1))
If SX2->(MsSeek("B"))
   SX2->(DbSkip(500))
   While ! SX2->(Eof()) .And. Subs(SX2->X2_CHAVE,1,1) == "B"

         CHKFILE(SX2->X2_CHAVE)
         DbSelectArea(SX2->X2_CHAVE)

         IF SIX->(MsSeek(SX2->X2_CHAVE))
            While ! SIX->(Eof()) .And. SIX->INDICE == SX2->X2_CHAVE
                  DbSetOrder(Val(SIX->ORDEM))
                  If AllTrim(StrTran(SIX->CHAVE," ","")) <> AllTrim(IndexKey())
                     CONOUT(STR0034+SX2->X2_CHAVE+STR0035+SIX->ORDEM+Space(01)+STR0036) //"ARQUIVO "###" INDICE "###" INCONSISTENTE"
                  Endif
            SIX->(DbSkip())
            Enddo
         Endif
   SX2->(DbSkip())
   Enddo
Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsCriaInd  ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCriaInd()
LOCAL nQtd := 0
Local aArea := GetArea()
DbSelectarea("SX2")
DbClearFilter()
SX2->(DbGoTop())
While ! SX2->(Eof())

      If ! ( SX2->X2_CHAVE $ cFOpened ) .And. Subs(SX2->X2_CHAVE,1,1) == "B"
         SX3->(DbSetOrder(1))
         If SX3->(MsSeek(SX2->X2_CHAVE))
            CONOUT(STR0037+SX2->X2_CHAVE+Space(01)+StrZero(nQtd++,3)) //"ABRINDO ARQUIVO "
            DbSelectArea(SX2->X2_CHAVE)

            SIX->(DbSetOrder(1))
            IF SIX->(MsSeek(SX2->X2_CHAVE))
               While ! SIX->(Eof()) .And. SIX->INDICE == SX2->X2_CHAVE
                     DbSetOrder(Val(SIX->ORDEM))
                     CONOUT(STR0037+SX2->X2_CHAVE+STR0035+SIX->ORDEM+Space(01)+StrZero(nQtd++,3)) //"ABRINDO ARQUIVO "###" INDICE "
               SIX->(DbSkip())
               Enddo
            Endif
            CONOUT(STR0038+SX2->X2_CHAVE+Space(01)+StrZero(nQtd++,3)) //"FECHANDO "
            DbCloseArea()
         Endif
      Endif
SX2->(DbSkip())
Enddo
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSXCADUNC ³ Autor ³ Tulio Cesar         ³ Data ³ 29.01.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inclui um usuario nao cadastrado/exame admissional         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSXCADUNC()
Local I__f := 0
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL aButtons  := {}
LOCAL bOK       := {|| nOpca := 1,If(Obrigatorio(oEncInt:aGets,oEncInt:aTela),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
LOCAL bCancel   := {|| oDlg:End() }
LOCAL oEncInt
LOCAL cMatric
LOCAL lIncluido := .F.
LOCAL aOldTela  := aClone(aTela)
LOCAL aOldGets  := aClone(aGets)
Local cTipReg	:= GetNewPar("MV_PLTRTIT","00")

PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE cCadastro := STR0039 //"Inclusao de Usuarios - "
PRIVATE aRotina := { { STR0040  ,'AxPesqui'    , 0 , K_Pesquisar  },; //"Pesquisar"
                      { STR0041 ,'naodisp' , 0 , K_Visualizar },; //"Visualizar"
                      { STR0042    ,'naodisp' , 0 , K_Incluir    } } //"Incluir"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca a parametrizacao...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG9->(DbSetOrder(3))
If ! BG9->(MsSeek(xFilial("BG9")+"2"))
   Help("",1,"PLSXCADUNC")
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados da enchoice...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Copy "BES" To Memory Blank

M->BES_CODINT := BG9->BG9_CODINT
M->BES_CODEMP := BG9->BG9_CODIGO

lRefresh := .F.
oEncInt  := BES->(MSMGET():New("BES",0,K_Incluir,,,,,{015,005,205,350},,,,,,oDlg,,,.F.))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa Dialog...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia processo de gravacao                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca = K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicia Transacao...                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Begin Transaction
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao existir inclui...                                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cMatric := PLPROXMAT(BG9->BG9_CODINT,BG9->BG9_CODIGO)

   BA3->(RecLock("BA3",.T.))
   BA3->BA3_FILIAL := xFilial("BA3")
   BA3->BA3_CODINT := M->BES_CODINT
   BA3->BA3_CODEMP := M->BES_CODEMP
   BA3->BA3_ROTINA := "PLSPORFAI"
   BA3->BA3_CONEMP := ""
   BA3->BA3_VERCON := ""
   BA3->BA3_SUBCON := ""
   BA3->BA3_VERSUB := ""
   BA3->BA3_MATRIC := cMatric
   BA3->BA3_MATANT := ""
   BA3->BA3_HORACN := SubStr(Time(),1,5)
   BA3->BA3_COBNIV := "0"
   BA3->BA3_VENCTO := 0
   BA3->BA3_DATBAS := dDataBase
   BA3->BA3_DATCIV := dDataBase
   BA3->BA3_TIPOUS := "2"
   BA3->BA3_CODPLA := GetNewPar("MV_PLSPLPE","0001")
   BA3->BA3_VERSAO := GetNewPar("MV_PLSVRPE","001")
   BA3->BA3_FORPAG := GetNewPar("MV_PLSFCPE","101")
   BA3->BA3_DATCON := Date()
   BA3->BA3_HORCON := SubStr(Time(),1,5)
   BA3->(MsUnLock())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Agora inclui o usuario...                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BA1->(RecLock("BA1",.T.))
   BA1->BA1_FILIAL := xFilial("BA1")
   BA1->BA1_CODINT := M->BES_CODINT
   BA1->BA1_CODEMP := M->BES_CODEMP
   BA1->BA1_MATRIC := cMatric
   BA1->BA1_CONEMP := ""
   BA1->BA1_VERCON := ""
   BA1->BA1_SUBCON := ""
   BA1->BA1_VERSUB := ""
   BA1->BA1_IMAGE  := "ENABLE"
   BA1->BA1_TIPREG := cTipReg
   BA1->BA1_DIGITO := Modulo11(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG)
   BA1->BA1_NOMUSR := M->BES_NOME
   BA1->BA1_TIPUSU := GetNewPar("MV_PLCDTIT","T")
   BA1->BA1_GRAUPA := GetNewPar("MV_PLCDTGP","01")
   BA1->BA1_ENDCLI := "0"
   BA1->BA1_SEXO   := ""
   BA1->BA1_MATEMP := ""
   BA1->BA1_MATANT := ""
   BA1->BA1_TIPANT := ""
   BA1->BA1_ESTCIV := ""
   BA1->BA1_CPFUSR := ""
   BA1->BA1_DRGUSR := ""
   BA1->BA1_DATINC := dDataBase
   BA1->BA1_DATNAS := ctod("")
   BA1->BA1_DATCAR := dDataBase
   BA1->BA1_CBTXAD := "1"
   BA1->BA1_OPEORI := PLSINTPAD()
   BA1->BA1_OPEDES := PLSINTPAD()
   BA1->BA1_OPERES := PLSINTPAD()
   BA1->BA1_LOCATE := "1"
   BA1->BA1_LOCCOB := "1"
   BA1->BA1_LOCEMI := "1"
   BA1->BA1_LOCANS := "1"
   BA1->(MsUnLock())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Esta funcao analise a criacao de uma nova vida ou nao...                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   PLSA766ANV()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava no usuario a vida criada ou a ja existente...                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BA1->(RecLock("BA1",.F.))
   BA1->BA1_MATVID := BTS->BTS_MATVID
   BA1->(MsUnLock())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inclui no arquivo de movimento...                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BES->(PLUPTENC("BES",K_Incluir))
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Exibe mensagem informativa...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsgInfo(STR0043+BA1->(BA1_CODINT+"."+BA1_CODEMP+"."+BA1_MATRIC+"-"+BA1_TIPREG+"-"+BA1_DIGITO)) //"O usuario foi criado na base sob a matricula temporaria : "
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Finaliza Transacao...                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   End Transaction
Endif

aTela := aClone(aOldTela)
aGets := aClone(aOldGets)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSXANAFAI ³ Autor ³ Tulio Cesar         ³ Data ³ 09.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analisa consistencias em faixas etarias                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSXANAFAI(_aCampos, cCpoIni, cCpoFin, nLinha)
LOCAL nFor
LOCAL nUltInd
LOCAL nPos
LOCAL nForCpo
LOCAL cMacro
LOCAL aCposTrb   := {}
LOCAL cIfDin
LOCAL nPosFaiIni
LOCAL nPosFaiFin
LOCAL nVlFaiIni
LOCAL nVlFaiFin
//LOCAL nLinha   := n
LOCAL nForAux
LOCAL lFlag
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta valor digitado na linha atual da faixa inicial e final...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosFaiIni := PLRETPOS(cCpoIni,aHeader)
nPosFaiFin := PLRETPOS(cCpoFin,aHeader)

nVlFaiIni := &("M->"+aHeader[nPosFaiIni,2])
nVlFaiFin := &("M->"+aHeader[nPosFaiFin,2])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O primeiro aCols deve ser igual a zero a faixa inicial...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCols) <= 1
   If     Type('nVlFaiIni') == "N" .And. nVlFaiIni <> 0
          Help("",1,"PLSANAFAI1")
          Return(.F.)
   ElseIf Type('nVlFaiIni') == "D" .And. !Empty(nVlFaiIni)
          Help("",1,"PLSANAFAI1")
          Return(.F.)
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a faixa inicial for maior que a final critico...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nVlFaiIni > nVlFaiFin .And. ! Empty(nVlFaiFin)
   Help("",1,"PLSANAFAI2")
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta vetor de apoio...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nForCpo := 1 To Len(_aCampos)
    aadd(aCposTrb,{_aCampos[nForCpo],&("M->"+_aCampos[nForCpo])})
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Liga flags e contadores...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFlag   := .T.
nUltInd := 0
nQtdInd := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Naveja por toda a matriz...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 To Len(aCols)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Zera contador do if Dinamico para esta linha do for...                   ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cIfDin     := "{ || "
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Se a linha for diferente...                                              ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nFor <> nLinha .And. ! aCols[nFor,Len(aHeader)+1]
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Monta "If" dinamico...                                                   ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       For nForCpo := 1 To Len(aCposTrb)
           nPos   := PLRETPOS(aCposTrb[nForCpo,1],aHeader)
           If      ValType(aCposTrb[nForCpo,2]) == "C"
                   cIfDin += " ( M->"+aCposTrb[nForCpo,1]+" = '"+aCols[nFor,nPos]+"' ) .And. "
           ElseIf  ValType(aCposTrb[nForCpo,2]) == "D"
                   cIfDin += " ( dtos(M->"+aCposTrb[nForCpo,1]+") = '"+dtos(aCols[nFor,nPos])+"' ) .And. "
           ElseIf  ValType(aCposTrb[nForCpo,2]) == "N"
                   cIfDin += " ( M->"+aCposTrb[nForCpo,1]+" = "+Str(aCols[nFor,nPos])+" ) .And. "
           Endif
       Next
       If Len(aCposTrb) > 0
          cMacro := Subs(cIfDin,1,Len(cIfDin)-7)+" } "
       Else
          cMacro := "{ || .T. }"
       Endif
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Se achou a mesma chave com um zero na faixa inicial liga flag...         ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If Eval(&cMacro)
          If     Type('aCols[nFor,nPosFaiIni]') == "N" .And. aCols[nFor,nPosFaiIni] == 0
                 lFlag := .T.
          ElseIf Type('aCols[nFor,nPosFaiIni]') == "D" .And. Empty(aCols[nFor,nPosFaiIni])
                 lFlag := .T.
          Endif
       Endif
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Acumula dados para a mesma chave...                                      ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If Eval(&cMacro)
          nUltInd := nFor
          nQtdInd ++
       Endif
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Analisa chave em duplicidade...                                          ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If Eval(&cMacro) .And. (	( nVlFaiIni >= aCols[nFor,nPosFaiIni] .And. nVlFaiIni <= aCols[nFor,nPosFaiFin] ) .Or.;
	       					   	( nVlFaiIni <= aCols[nFor,nPosFaiIni] .And. nVlFaiFin >= aCols[nFor,nPosFaiIni] ) )
          lFlag := .F.
          Help("",1,"PLSANAFAI5")
          Exit
       Endif
    Endif
Next

If ! lFlag
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao achou a mesma chave com conteudo zero esta errado...              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lFlag .And. nQtdInd > 0
   Help("",1,"PLSANAFAI3")
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se e a primeira chave e nao e zero sai...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nUltInd == 0
   If     Type('nVlFaiIni') == "N" .And. nVlFaiIni <> 0
          Help("",1,"PLSANAFAI5")
          Return(.F.)
   ElseIf Type('nVlFaiIni') == "D" .And. !Empty(nVlFaiIni)
          Help("",1,"PLSANAFAI5")
          Return(.F.)
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVLDCID  ³ Autor ³ Tulio Cesar         ³ Data ³ 09.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a obrigatorioedade do CID...                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDCID(cCodRDA,cCid)
LOCAL nOrdBAU := BAU->(IndexOrd())
LOCAL nRecBAU := BAU->(Recno())
LOCAL lPosBAU := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a rede de atendimento nao esta posicionada posiciono...               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCodRDA <> BAU->BAU_CODIGO
   lPosBAU := .T.
   BAU->(DbSetOrder(1))
   If ! BAU->(MsSeek(xFilial("BAU")+cCodRDA))
      Help("",1,"PLSVLDCID1")
      Return(.F.)
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca o tipo de prestador...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAG->(DbSetOrder(1))
If ! BAG->(MsSeek(xFilial("BAG")+BAU->BAU_TIPPRE))
   Help("",1,"PLSVLDCID2")
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso tenha desposicionado posiciona no original (BAU)                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPosBAU
   BAU->(DbSetOrder(nOrdBAU))
   BAU->(DbGoTo(nRecBAU))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa a obrigatoriedade ou nao...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BAG->BAG_OBRCID == "1" .And. Empty(cCid)
   Help("",1,"PLSVLDCID0")
   Return(.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSLOG     ³ Autor ³ Tulio Cesar         ³ Data ³ 09.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Loja alerta para o Log (console)                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLOG(cFuncao,cCodigo,cConteudo)

Conout(STR0044+" -> "+cFuncao+" ; "+STR0045+" -> "+cCodigo+" ; "+STR0046+" -> "+cConteudo) //"Alerta SIGAPLS: Funcao"###"Codigo"###"Conteudo"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSEXTPRE  ³ Autor ³ Tulio Cesar         ³ Data ³ 22.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna as msg de extrato para um prestador                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSEXTPRE(cCodCre,cCodOpe,cAno,cMes, cTpPrest)
LOCAL cSQL := ""
LOCAL aRetExt := {}
Local aArea   := GetArea()

cSQL := "SELECT BN4_MSG1, BN4_MSG2, BN4_MSG3 "

If BN4->(FieldPos("BN4_COPCRE")) > 0
	cSQL += ", BN4_COPCRE "
EndIf

cSQL += " FROM "+RetSQLName("BN4")+" WHERE "
cSQL += "BN4_FILIAL =  '"+xFilial("BN4")+"' AND "
cSQL += "BN4_CODINT =  '"+cCodOpe+"' AND "
cSQL +=  "'"+cAno+cMes+"' BETWEEN BN4_ANODE+BN4_MESDE  AND BN4_ANOATE+BN4_MESATE AND "
cSQL += "'"+cCodCre+"' BETWEEN BN4_RDADE AND BN4_RDAATE AND "
cSQL += "D_E_L_E_T_ = ''"

PLSQuery(cSQL,"PLSEXTPRE")

While ! PLSEXTPRE->(Eof())

	If (PLSEXTPRE->BN4_COPCRE == cTpPrest .OR. PLSEXTPRE->BN4_COPCRE $ " 4")
	      If ! Empty(PLSEXTPRE->BN4_MSG1)
	         aadd(aRetExt,PLSEXTPRE->BN4_MSG1)
	      Endif

	      If ! Empty(PLSEXTPRE->BN4_MSG2)
	         aadd(aRetExt,PLSEXTPRE->BN4_MSG2)
	      Endif

	      If ! Empty(PLSEXTPRE->BN4_MSG3)
	         aadd(aRetExt,PLSEXTPRE->BN4_MSG3)
	      Endif

	EndIf

	PLSEXTPRE->(DbSkip())
Enddo

PLSEXTPRE->(DbCloseArea())
RestArea(aArea)

Return(aRetExt)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA260GFC  ³ Autor ³ Tulio Cesar         ³ Data ³ 05.04.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ BA3_CODPLA - Validacao de campo...                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA260GCF(lDireto)
DEFAULT lDireto := .F.

If Readvar() == "M->BA3_CODPLA"
	LDireto := .T.

	// Verifica se a versao selecionada esta ativa ou nao...
ElseIf Readvar() == "M->BA3_VERSAO"
	BI3->( dbSetorder(01) )
	If BI3->( MsSeek(xFilial("BI3")+M->BA3_CODINT+M->BA3_CODPLA+M->BA3_VERSAO) ) .and. BI3->BI3_STATUS == '2'
		If BI3->(FieldPos("BI3_SITANS")) > 0 .And. BI3->BI3_SITANS $ "2,3"
			Help("",1,"PLSSITANS")
		Else
			Help("",1,"PLSA260003")
		Endif
		Return(.F.)
	Endif

Elseif Readvar() == "M->BA1_VERSAO"
	BI3->( dbSetorder(01) )
	If BI3->( MsSeek(xFilial("BI3")+M->BA3_CODINT+M->BA1_CODPLA+M->BA1_VERSAO) ) .and. BI3->BI3_STATUS == '2'
		If BI3->(FieldPos("BI3_SITANS")) > 0 .And. BI3->BI3_SITANS $ "2,3"
			Help("",1,"PLSSITANS")
		Else
			Help("",1,"PLSA260003")
		Endif
		Return(.F.)
	Else
		Return(.T.)
	Endif

Endif

If  M->BA3_TIPOUS == "1".And. Empty(M->BA3_CODEMP)
	MsgInfo(STR0047) //"Informe o Grupo Empresa"
	Return(.F.)
ElseIf M->BA3_TIPOUS == "2" .And. ( Empty(M->BA3_CODEMP) .Or. Empty(M->BA3_CONEMP) .Or. Empty(M->BA3_SUBCON) )
	MsgInfo(STR0048) //"Informe o Grupo Empresa/Contrato/Subcontrato"
	Return(.F.)
Endif

If M->BA3_TIPOUS == "1" //PF
	aRet := PLFORPAGPF(M->BA3_CODPLA, M->BA3_VERSAO, M->BA3_FORPAG, M->BA3_FORCTX, lDireto, M->BA3_CODINT)
			//PLFORPAGPF(cCodPla, cCodVer, cForPag, cForCtx, lDireto)
	M->BA3_FORPAG := aRet[1]
	M->BA3_DESFOR := BJ1->(Posicione("BJ1",1,xFilial("BJ1")+aRet[1],"BJ1_DESCRI"))
	M->BA3_ROTINA := aRet[2]
	M->BA3_FORCTX := aRet[3]
	M->BA3_DEFOTX := BJ1->(Posicione("BJ1",1,xFilial("BJ1")+aRet[3],"BJ1_DESCRI"))
	M->BA3_MODPAG := aRet[4]
	M->BA3_RATSAI := aRet[5]
	
Else //PJ
	//Forma de Cobranca Grp Empresa	
	aRet := PLFORPAGPJ(M->BA3_CODPLA, M->BA3_VERSAO, M->BA3_FORPAG, M->BA3_FORCTX, lDireto, M->BA3_CODEMP, M->BA3_CONEMP, M->BA3_VERCON, M->BA3_SUBCON, M->BA3_VERSUB, M->BA3_CODINT)
			//PLFORPAGPJ(cCodPla, cCodVer, cForPag, cForCtx, lDireto, cCodEmp, cConemp, cVerCon, cSubCon, cVerSub)
	M->BA3_FORPAG := aRet[1]
	M->BA3_DESFOR := BJ1->(Posicione("BJ1",1,xFilial("BJ1")+aRet[1],"BJ1_DESCRI"))
	M->BA3_ROTINA := aRet[2]
	M->BA3_FORCTX := aRet[3]
	M->BA3_DEFOTX := BJ1->(Posicione("BJ1",1,xFilial("BJ1")+aRet[3],"BJ1_DESCRI"))
	M->BA3_MODPAG := aRet[4]
	M->BA3_RATSAI := aRet[5]
Endif

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCOLSBL ºAutor  ³Microsiga           º Data ³  05/26/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCOLSBL(cAlias,aHeader,aCols)
LOCAL nLin
Local nInd

aCols := {{}}

nLin := Len(aHeader)+1
For nInd :=  1 To nLin
    If nInd <= Len(aHeader)
       If     aHeader[nInd,8] == "C"
              aadd(aCols[Len(aCols)],Space(aHeader[nInd,4]))
       ElseIf aHeader[nInd,8] == "D"
              aadd(aCols[Len(aCols)],ctod(""))
       ElseIf aHeader[nInd,8] == "N"
              aadd(aCols[Len(aCols)],0)
       Else
              aadd(aCols[Len(aCols)],nInd)
       Endif
    Else
       aadd(aCols[Len(aCols)],.F.)
    Endif
Next

For nInd := 1 To Len(aHeader)
    If nInd <= Len(aHeader)
       aCols[Len(aCols),nInd] := Criavar(aHeader[nInd,2],.T.)
    Endif
Next

Return(aCols)
	/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSSQLNAME ³ Autor ³ Tulio Cesar          ³ Data ³ 08.06.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o nome do arquivo no SX2.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSSQLNAME(cAlias)
Local cRet    := ""
Local cFilSX2 := NIL
LOCAL _cFilX2 := SX2->(DbFilter())
DbSelectArea(cAlias)
DbSelectArea("SX2")
SX2->(DbClearFilter())
DbSetOrder(1)
MsSeek(cAlias)
cRet := AllTrim(SX2->X2_ARQUIVO)
Set Filter To &_cFilX2

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsDiaSem   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDIASEM(dData)

LOCAL aDias := {STR0088,STR0089,STR0090,STR0091,STR0092,STR0093,STR0094} //"Domingo"###"Segunda"###"Terca"###"Quarta"###"Quinta"###"Sexta"###"Sabado"

If Empty(dData)  //Tratamento para que não ocorra error.log
	dData:=dDatabase
Endif

Return(aDias[Dow(dData)])

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsRAND     ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRAND(nMax)
STATIC nSeed
LOCAL m    := Val(Subs('900000000000000000000',1,If(Len(AllTrim(Str(ABS(nMax))))>9,Len(AllTrim(Str(ABS(nMax)+1))),10)))
LOCAL b    := Randomize( 1, 32766 )
LOCAL nRet := 0
LOCAL nOrdBE4 := BE4->(IndexOrd())
LOCAL nRecBE4 := BE4->(Recno())
LOCAL nOrdBEA := BEA->(IndexOrd())
LOCAL nRecBEA := BEA->(Recno())
LOCAL nOrdBD6 := BD6->(IndexOrd())
LOCAL nRecBD6 := BD6->(Recno())
LOCAL bRest   := { || BE4->(DbSetorder(nOrdBE4)), BE4->(DbGoTo(nRecBE4)) ,;
                      BEA->(DbSetorder(nOrdBEA)), BEA->(DbGoTo(nRecBEA)) ,;
                      BD6->(DbSetorder(nOrdBD6)), BD6->(DbGoTo(nRecBD6)) }

nSeed := iif( nSeed == NIL .OR. nSeed < 1, seconds(), nSeed )
nRet  := Int( ABS(nMax * ( ( nSeed := mod( nSeed*b+1, m ) ) / m ) ) )

While nRet <= 0
	nRet := Int( ABS( nMax * ( ( nSeed := mod( Seconds()*b +1, m ) ) / m ) ) )
EndDo
nRet:= IIf(Len(Str(nRet)) > Len(Str(nMax)), Val(Subs(Str(nRet),1,Len(nMax))), nRet)
   
BE4->(DbSetOrder(7))  //BE4_FILIAL + BE4_SENHA
BEA->(DbSetOrder(14)) //BEA_FILIAL + BEA_SENHA
BD6->(DbSetOrder(15)) //BD6_FILIAL + BD6_SENEVO
While BE4->(MsSeek(xFilial("BE4")+alltrim(strzero(nRet,9)))) .or. BEA->(MsSeek(xFilial("BEA")+alltrim(strzero(nRet,9)))) .or. BD6->(MsSeek(xFilial("BD6")+alltrim(strzero(nRet,9))))
	nRet := Int( ABS( nMax * ( ( nSeed := mod( Seconds()*b +1, m ) ) / m ) ) )
	nRet := IIf(Len(Str(nRet)) > Len(Str(nMax)), Val(Subs(Str(nRet),1,Len(nMax))), nRet)
Enddo

Eval(bRest)

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSWhPdr   ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 01.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se pode ser inativado o procedimento nos niveis de   ³±±
±±³          ³ Usuario/Familia/Produto/Sub-Contrato de acordo c/tabela padrao³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSWhPdr(cAlias)

Local lRet := .T.

BR8->(DbSetOrder(1))
BR8->(MsSeek(xFilial("BR8") + &("M->" + cAlias + "_CODPAD") + &("M->" + cAlias + "_CODPSA" )))

Return Empty(BR8->BR8_CODROL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSGUIAORI ³ Autor ³ Tulio Cesar          ³ Data ³ 07.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a guia original de uma movimentacao.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGUIAORI(cCodSol,dDatPro,cMatric,cQuery1,cQuery2)
Local cSQL     := ""
Local cGuiaOri := ""
Local nRecBD6  := 0
Local cOpeUsr  := Subs(cMatric,01,4)
Local cCodEmp  := Subs(cMatric,05,4)
Local cMatrUsr := Subs(cMatric,09,6)
Local cTipReg  := Subs(cMatric,15,2)
Local nOrdBAU  := BAU->(IndexOrd())
Local nRecBAU  := BAU->(Recno())
Local aArea    := GetArea()

BAU->(DbSetOrder(5))
If BAU->(MsSeek(xFilial("BAU")+cCodSol))

	cSQL := "SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, R_E_C_N_O_ AS BD6REC FROM "+RetSQLName("BD6")+" WHERE "
	cSQL += "BD6_FILIAL = '" + xFilial("BD6") + "' AND "
	cSQL += "BD6_OPEUSR = '" + cOpeUsr  + "' AND "
	cSQL += "BD6_CODEMP = '" + cCodEmp  + "' AND "
	cSQL += "BD6_MATRIC = '" + cMatrUsr + "' AND "
	cSQL += "BD6_TIPREG = '" + cTipReg  + "' AND "
	cSQL += "BD6_CODRDA = '" + BAU->BAU_CODIGO + "' AND "
	cSQL += "BD6_DATPRO <= '" + dtos(dDatPro) + "' AND "
	cSQL += "BD6_SITUAC = '1' AND "
	cSQL += cQuery1+" AND "
	cSQL += cQuery2+" AND "
	cSQL += "D_E_L_E_T_ = '' "
	cSQL += "ORDER BY BD6_DATPRO DESC"

	PLSQuery(cSQL,"PLSGUIAORI")

	cGuiaOri := PLSGUIAORI->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
	nRecBD6  := PLSGUIAORI->BD6REC

	PLSGUIAORI->(DbCloseArea())
	RestArea(aArea)

Endif

BAU->(DbGoTo(nRecBAU))
BAU->(DbSetOrder(nOrdBAU))

Return({cGuiaOri, nRecBD6})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSEXISPAC ³ Autor ³ Tulio Cesar          ³ Data ³ 07.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe pacote e seta como sim o Flag              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSEXISPAC(cOpeRDA,cCodRDA,cCodPad,cCodPro,cCpoMac,cValor)
LOCAL cSQL
Local aArea := GetArea()
LOCAL bErro
Private bmfunErr := .T.
DEFAULT cOpeRDA := ""
DEFAULT cCodRDA := ""
DEFAULT cCodPad := ""
DEFAULT cCodPro := ""

bErro := ErrorBlock( { |e| PLSErr(e) } )
BEGIN SEQUENCE

cSQL := "SELECT BLY_VALFIX FROM "+RetSQLName("BLY")+" WHERE "
cSQL += "BLY_FILIAL = '"+xFilial("BLY")+"' AND "
cSQL += "BLY_CODINT = '"+cOpeRDA+"' AND "
cSQL += "BLY_CODRDA = '"+cCodRDA+"' AND "
cSQL += "BLY_CODPRO = '"+cCodPro+"' AND "
cSQL += "BLY_CODPAD = '"+cCodPad+"' AND "
cSQL += "D_E_L_E_T_ = '' "
cSQL += "ORDER BY BLY_FILIAL"

PLSQuery(cSQL,"PLSEXISPAC")

&(cCpoMac) := IF(PLSEXISPAC->(Eof()),"0","1")
If ! PLSEXISPAC->(Eof())
   &(cValor) := PLSEXISPAC->BLY_VALFIX
Endif

PLSEXISPAC->(DbCloseArea())
RestArea(aArea)

lRefresh := .T.

End Sequence

Errorblock(bErro)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSACOMUSR ³ Autor ³ Tulio Cesar          ³ Data ³ 20.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o padrao de acomodacao de um usuario.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSACOMUSR(cMatricUsr,cTipo)
LOCAL cCodAco   := ""
LOCAL cPadCon   := ""
LOCAL lOKPadCon := .F.
LOCAL cCodPla   := ""
DEFAULT cTipo := "1"
//"1" acomodacao
//"2"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no usuario familia e subcontrato...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
BA1->(MsSeek(xFilial("BA1")+cMatricUsr))

BA3->(DbSetOrder(1))
BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))

If BA3->(FieldPos("BA3_PADSAU")) > 0
   cPadCon   := BA3->BA3_PADSAU
   If ! Empty(cPadCon)
      lOKPadCon := .T.
   Endif
Endif

BG9->(DbSetOrder(1))
BG9->(MsSeek(xFilial("BG9")+BA3->(BA3_CODINT+BA3_CODEMP)))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica opcional do usuario...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BF4->(DbSetOrder(1))
If BF4->(MsSeek(xFilial("BF4")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)))
   While ! BF4->(Eof()) .And. BF4->(BF4_FILIAL+BF4_CODINT+BF4_CODEMP+BF4_MATRIC+BF4_TIPREG) == ;
                               xFilial("BF4")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
         BI3->(DbSetOrder(1))
         If BI3->(MsSeek(xFilial("BI3")+BF4->(BF4_CODPRO+BF4_VERSAO)))
            If cTipo == "1"
               cCodAco := BI3->BI3_CODACO
            Else
               If ! lOKPadCon
                  cPadCon   := BI3->BI3_PADSAU
                  If ! Empty(cPadCon)
                     lOKPadCon := .T.
                  Endif
               Endif
            Endif
         Endif
   BF4->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica opcional do familia...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BF1->(DbSetOrder(1))
If BF1->(MsSeek(xFilial("BF1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
   While ! BF1->(Eof()) .And. BF1->(BF1_FILIAL+BF1_CODINT+BF1_CODEMP+BF1_MATRIC) == ;
                               xFilial("BF1")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
         BI3->(DbSetOrder(1))
         If BI3->(MsSeek(xFilial("BI3")+BF1->(BF1_CODPRO+BF1_VERSAO)))
            If cTipo == "1"
               cCodAco := BI3->BI3_CODACO
            Else
               If ! lOKPadCon
                  cPadCon   := BI3->BI3_PADSAU
                  If ! Empty(cPadCon)
                     lOKPadCon := .T.
                  Endif
               Endif
            Endif
         Endif
   BF1->(DbSkip())
   Enddo
Endif

If Empty(BA1->BA1_CODPLA)
   cCodPla := BA3->(BA3_CODPLA+BA3_VERSAO)
Else
   cCodPla := BA1->(BA1_CODPLA+BA1_VERSAO)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa no Produto (PF) ou SubContrato (PJ)...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BG9->BG9_TIPO == "1"
   BI3->(DbSetOrder(1))
   If BI3->(MsSeek(xFilial("BI3")+BA3->BA3_CODINT+cCodPla))
      If cTipo == "1"
         cCodAco := BI3->BI3_CODACO
      Else
         If ! lOKPadCon
            cPadCon   := BI3->BI3_PADSAU
            If ! Empty(cPadCon)
               lOKPadCon := .T.
            Endif
         Endif
      Endif
   Endif
Else
   BT6->(DbSetOrder(1))
   If BT6->(MsSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+;
                                         BA3_VERSUB+cCodPla)))
      If cTipo == "1"
         cCodAco := BT6->BT6_CODACO
      Else
         BI3->(DbSetOrder(1))
         If BI3->(MsSeek(xFilial("BI3")+BA3->BA3_CODINT+cCodPla))
            If ! lOKPadCon
               cPadCon   := BI3->BI3_PADSAU
               If ! Empty(cPadCon)
                  lOKPadCon := .T.
               Endif
            Endif
         Endif
      Endif
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno...                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(If(cTipo=="1",cCodAco,cPadCon))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSCLACAR  ³ Autor ³ Tulio Cesar          ³ Data ³ 29.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a classe de carencia de um usuario.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCLACAR(cCodOpe,cMatricUsr,dDataCar)
LOCAL aRet     := {.F.,{}}
LOCAL aClasses := {}
LOCAL aNivCar  := {}
LOCAL aDadUsr  := PLSDADUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),'1',.F.,dDatabase,,,"NAO_VALIDAR_CARTAO")
LOCAL dDataCarAux
Local lImpCls  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Usuario criticado...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !aDadUsr[1]
	Return(aRet)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no usuario...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
If ! BA1->(MsSeek(xFilial("BA1")+cMatricUsr))
   Return(aRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no familia...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->(DbSetOrder(1))
If ! BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
   Return(aRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta todas as classes de carencias...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BDL->(DbSetOrder(1))
If ! BDL->(MsSeek(xFilial("BDL")+cCodOpe))
   Return(aRet)
Endif

While ! BDL->(Eof()) .And. BDL->(BDL_FILIAL+BDL_CODINT) == xFilial("BDL")+cCodOpe

	aNivCar := PlsClasCar({BDL->BDL_UNCAR,BDL->BDL_CARENC,"1",BDL->BDL_CODIGO,BDL->BDL_CODINT,dDataCar},;
						  aDadUsr,'','',BA1->BA1_CODINT,BA3->BA3_CODPLA,BA3->BA3_VERSAO)

	If Len(aNivCar) >= 6 .And. ! Empty(aNivCar[6])
   	   dDataCarAux := aNivCar[6]
   	Else
   	   dDataCarAux := BA1->BA1_DATCAR
   	Endif

   	If BDL->(FieldPos("BDL_IMPCLS")) > 0 .And. BDL->BDL_IMPCLS == "1"
   		lImpCls := .T.
   	Else
   		lImpCls := .F.
   	EndIf

	aadd(aClasses,{BDL->BDL_CODIGO,BDL->BDL_DESCRI,;
			  	   dDataCarAux+PLSCarDias(aNivCar[2],aNivCar[1]),;
			  	   If(dDataCarAux+PLSCarDias(aNivCar[2],aNivCar[1])<=dDataBase,STR0051,STR0052),; //"Carencia Cumprida"###"Em Carencia"
			  	   If(dDataCarAux+PLSCarDias(aNivCar[2],aNivCar[1])<=dDataBase,.T.,.F.),;
			  	   lImpCls,IIf(BDL->(FieldPos("BDL_DESMSG")) > 0,BDL->BDL_DESMSG,""),;
			  	   IIf(BDL->(FieldPos("BDL_CODEDI")) > 0,BDL->BDL_CODEDI,"")})
	BDL->(DbSkip())

Enddo

If ExistBlock("PLSCLACA")
   aClasses := ExecBlock("PLSCLACA",.F.,.F.,{aClasses,aDadUsr})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ monta retorno...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := {If(Len(aClasses)>0,.T.,.F.),aClasses}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSDIAMES ºAutor  ³Geraldo Felix Juniorº Data ³  24-07-03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a quantidade de dias no mes...                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Futuramente vou tratar anos bi-sextos                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDIAMES(nMes,cAno)
LOCAL dLastDay  := cTod('')
LOCAL nRet 		:= 0

// Valida parametros informados...
If nMes < 1 .or. nMes > 12
	nRet := 0
Else

	// Obtem o ultimo dia do mes...
	dLastDay := LastDay(cTod('01/'+StrZero(nMes,2)+'/'+cAno))

	// Conver em numeros...
	nRet := Val( Substr(dToc(dLastDay),1,2) )
Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSFiltP6  ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 07.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao generica para filtro tipo 6 via SXB (baseado ReadVar())³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSFilTp6(cAlias)
Local lRet 		:= .T.
Local cFunName	:= ""
Local dBloqueio	:=	FsDateConv(dDataBase,"YYYYMMDD")

If ReadVar() = "M->BJL_CODFOR"
	lRet := "2" $ BJ1->BJ1_USO .And. BJ1->BJ1_TIPO = "2"	// Filtra Familia e Taxa de Adesao
ElseIf (cFunName := FunName()) = "PLSA627"
    If cAlias = "BG9"
		lRet := BT5->(MsSeek(xFilial("BT5") + BG9->BG9_CODINT + BG9->BG9_CODIGO))
	ElseIf cAlias = "BT5"
		lRet := BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO) == xFilial("BT5")+BG9->(BG9_CODINT+BG9_CODIGO) .And. BT5->BT5_INTERC <> "1"
	ElseIf cAlias = "BQC"
		lRet := BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO) == xFilial("BQC")+BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON)
	Endif
ElseIf FunName() == "PLSA101"
 	If cAlias == "BG9" .And. Type("M->BHW_CODINT") == "C" .And. !Empty(M->BHW_CODINT)
       lRet := BG9->BG9_CODINT == M->BHW_CODINT
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5_CODIGO >= MV_PAR02 .And. BT5_CODIGO <= MV_PAR03
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR02 .And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR03 ;
       .And. BQC->BQC_NUMCON >= MV_PAR04 .And. BQC->BQC_NUMCON <= MV_PAR05
    EndIf
ElseIf FunName() == "PLSR038"
    If cAlias == "BG9"
       lRet := BG9_CODINT == MV_PAR01
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5_CODIGO >= MV_PAR04 .And. BT5_CODIGO <= MV_PAR05
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR04 .And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR05 ;
       .And. BQC->BQC_NUMCON >= MV_PAR06 .And. BQC->BQC_NUMCON <= MV_PAR07
    EndIf
ElseIf FunName() == "PLSR039"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR03 .And. BG9->BG9_CODINT <=MV_PAR04
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR03 .And. BT5->BT5_CODINT <= MV_PAR04 .And. BT5_CODIGO >= MV_PAR05 .And. BT5_CODIGO <= MV_PAR06
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR03+MV_PAR05 .And. BQC->BQC_CODIGO <= MV_PAR04+MV_PAR06 ;
               .And. BQC->BQC_NUMCON >= MV_PAR07 .And. BQC->BQC_NUMCON <= MV_PAR08
    EndIf
ElseIf FunName() == "PLSR096"
    If cAlias == "BIL"
       lRet := BIL->BIL_CODIGO >= MV_PAR01+MV_PAR02 .And. BIL->BIL_CODIGO <= MV_PAR01+MV_PAR03
    EndIf

ElseIf FunName() = "PLSA262"
	If      ReadVar() $ "M->BDE_CONDE,M->BDE_CONATE"
		lRet := BT5->BT5_CODINT == M->BDE_CODINT .and. ;
				BT5->BT5_CODIGO >= M->BDE_EMPDE .and. ;
				BT5->BT5_CODIGO <= M->BDE_EMPATE
	ElseIf  ReadVar() $ "M->BDE_SUBDE,M->BDE_SUBATE"
		lRet := BQC->BQC_CODIGO+BQC->BQC_NUMCON >= M->BDE_CODINT+M->BDE_EMPDE+M->BDE_CONDE .and. ;
				BQC->BQC_CODIGO+BQC->BQC_NUMCON <= M->BDE_CODINT+M->BDE_EMPATE+M->BDE_CONATE
	ElseIf  ReadVar() $ "M->BDE_MATDE,M->BDE_MATATE"
		lRet := BA1->BA1_CODINT == M->BDE_CODINT .and. ;
				BA1->BA1_CODEMP >= M->BDE_EMPDE .and. BA1->BA1_CODEMP <= M->BDE_EMPATE .and. ;
				BA1->BA1_CONEMP >= M->BDE_CONDE .and. BA1->BA1_CONEMP <= M->BDE_CONATE .and. ;
		BA1->BA1_SUBCON >= M->BDE_SUBDE .and. BA1->BA1_SUBCON <= M->BDE_SUBATE
	Endif
ElseIf FunName() = "PLSA067"
	If      ReadVar() $ "M->BH1_CONDE"
		lRet := "BT5_CODINT =  '"+M->BH1_CODINT+"' .And. BT5_CODIGO = '"+M->BH1_EMPDE+"'

	Elseif ReadVar() $ "M->BH1_CONATE"
		lRet := "BT5_CODINT =  '"+M->BH1_CODINT+"' .And. BT5_CODIGO = '"+M->BH1_EMPATE+"'

	ElseIf  ReadVar() $ "M->BH1_SUBDE"
		lRet := "BQC_CODIGO+BQC_NUMCON = '"+M->BH1_CODINT+M->BH1_EMPDE+M->BH1_CONDE+"' "

	Elseif 	ReadVar() $ "M->BH1_SUBATE"
		lRet := "BQC_CODIGO+BQC_NUMCON = '"+M->BH1_CODINT+M->BH1_EMPATE+M->BH1_CONATE+"' "

	ElseIf  ReadVar() $ "M->BH1_MATDE"
		lRet := "BA1_CODINT = '"+M->BH1_CODINT+"'	.and. BA1_CODEMP = '"+M->BH1_EMPDE+"' .and. "+;
				"BA1_CONEMP = '"+M->BH1_CONDE +"'	.and. BA1_SUBCON = '"+M->BH1_SUBDE+"' "

	Elseif 	ReadVar() $ "M->BH1_MATATE"
		lRet := "BA1_CODINT = '"+M->BH1_CODINT+"'	.and. BA1_CODEMP = '"+M->BH1_EMPDE+"' .and. "+;
				"BA1_CONEMP = '"+M->BH1_CONATE+"'	.and. BA1_SUBCON = '"+M->BH1_SUBATE+"' "
	Endif
ElseIf FunName() == "PLSA772" .OR. FunName() == "PLSR407"
    If cAlias == "BG9"
       lRet := (BG9->BG9_TIPO == AllTrim(STR(MV_PAR01)) .OR. MV_PAR01 == 3) .AND. BG9->BG9_CODINT >= MV_PAR02 .And. BG9->BG9_CODINT <= MV_PAR03
    ElseIf cAlias == "BT5"
       lRet := (AllTrim(STR(MV_PAR01)) $ ("2/3")) .AND. BT5->BT5_CODINT >= MV_PAR02 .And. BT5->BT5_CODINT <= MV_PAR03 .And. BT5_CODIGO >= MV_PAR04 .And. BT5_CODIGO <= MV_PAR05
    ElseIf cAlias == "BQC"
       lRet := (AllTrim(STR(MV_PAR01)) $ ("2/3")) .AND. BQC->BQC_CODIGO >= MV_PAR02+MV_PAR04 .And. BQC->BQC_CODIGO <= MV_PAR03+MV_PAR05 ;
               .And. BQC->BQC_NUMCON >= MV_PAR06 .And. BQC->BQC_NUMCON <= MV_PAR07
	EndIf
ElseIf FunName() $ "PLSM150,PLSM151"
   	If cAlias == "BG9"
       	lRet := BG9->BG9_CODINT == MV_PAR03
	ElseIf cAlias == "BT5"
		lRet := BT5->(BT5_FILIAL+BT5_CODINT) == xFILIAL("BT5")+MV_PAR03 .And.;
				BT5->BT5_CODIGO >= MV_PAR04 .And. BT5->BT5_CODIGO <= MV_PAR05
	ElseIf cAlias == "BQC"
		lRet := BQC->(BQC_FILIAL+BQC_CODINT) == xFILIAL("BQC")+MV_PAR03 .And.;
			    Substr(BQC->(BQC_CODIGO),5,4)+BQC->BQC_NUMCON >= MV_PAR04+MV_PAR06 .and. ;
			    Substr(BQC->(BQC_CODIGO),5,4)+BQC->BQC_NUMCON <= MV_PAR05+MV_PAR07
	EndIf
ElseIf FunName() $ "PLSM135,PLSM132,PLSM130,PLSM180,PLSR251"
	lRet := .T.
ElseIf FunName() == "PLSR026"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT ==MV_PAR01
    EndIf
ElseIf FunName() == "PLSR163"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR01 .And. BG9->BG9_CODINT <=MV_PAR02
    ElseIf cAlias == "BAQ"
       lRet := BAQ_CODINT  >=MV_PAR01 .And. BAQ_CODINT  <=MV_PAR02
    EndIf
ElseIf FunName() == "PLSR199"
    If cAlias == "BG9"
       lRet := BG9_CODINT == MV_PAR01
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5_CODIGO >= MV_PAR02 .And. BT5_CODIGO <= MV_PAR03
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR02 .And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR03 ;
       .And. BQC->BQC_NUMCON >= MV_PAR04 .And. BQC->BQC_NUMCON <= MV_PAR05
    EndIf
ElseIf FunName() == "PLSR250"
    If cAlias == "BG9"
       lRet := BG9_CODINT == PLSINTPAD()
    ElseIf cAlias == "BA1"
        lRet := BA1->BA1_CODINT == PLSINTPAD() .And. BA1->BA1_CODEMP >= MV_PAR02 .And. BA1->BA1_CODEMP <= MV_PAR03
    EndIf
ElseIf FunName() == "PLSR256"
    If cAlias == "BG9"
    	Do Case
    		Case MV_PAR05 < 3
	        	lRet := BG9->BG9_CODINT == MV_PAR04 .And. BG9->BG9_TIPO == AllTrim(Str(MV_PAR05))
	     	Case MV_PAR05 == 3
	        	lRet := BG9->BG9_CODINT == MV_PAR04
    	EndCase
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR04 .And. BT5_CODIGO >= MV_PAR06 .And. BT5_CODIGO <= MV_PAR07
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR04+MV_PAR06 .And. BQC->BQC_CODIGO <= MV_PAR04+MV_PAR07 ;
       .And. BQC->BQC_NUMCON >= MV_PAR08 .And. BQC->BQC_NUMCON <= MV_PAR09
    ElseIf cAlias == "BA1"
        lRet := BA1->BA1_CODINT == MV_PAR04 .And. BA1->BA1_CODEMP >= MV_PAR06 .And. BA1->BA1_CODEMP <= MV_PAR07
    ElseIf cAlias == "BI3"
    	lRet := BI3->BI3_CODINT == AllTrim(MV_PAR04)
    EndIf
ElseIf FunName() == "PLSR266"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR05 .And. BG9->BG9_CODINT <=MV_PAR06	.And. BG9->BG9_TIPO == AllTrim(Str(MV_PAR01))
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR05 .And. BT5->BT5_CODINT <= MV_PAR06 .And. BT5_CODIGO >= MV_PAR07 .And. BT5_CODIGO <= MV_PAR08
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR05+MV_PAR07 .And. BQC->BQC_CODIGO <= MV_PAR06+MV_PAR08 ;
               .And. BQC->BQC_NUMCON >= MV_PAR09 .And. BQC->BQC_NUMCON <= MV_PAR10
    ElseIf cAlias == "BA1"
        lRet := BA1->BA1_CODINT >= MV_PAR05 .And. BA1->BA1_CODINT <= MV_PAR06 .And. BA1->BA1_CODEMP >= MV_PAR07 .And. BA1->BA1_CODEMP <= MV_PAR08
    EndIf
ElseIf FunName() == "PLSR315"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR01 .And. BG9->BG9_CODINT <=MV_PAR02
    ElseIf cAlias == "BA1"
        lRet := BA1->BA1_CODINT >= MV_PAR01 .And. BA1->BA1_CODINT <= MV_PAR01 .And. BA1->BA1_CODEMP >= MV_PAR08 .And. BA1->BA1_CODEMP <= MV_PAR09
    EndIf
ElseIf FunName() == "PLSR580"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR05 .And. BG9->BG9_CODINT <=MV_PAR06
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR05 .And. BT5->BT5_CODINT <= MV_PAR06 .And. BT5_CODIGO >= MV_PAR07 .And. BT5_CODIGO <= MV_PAR08
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR05+MV_PAR07 .And. BQC->BQC_CODIGO <= MV_PAR06+MV_PAR08 ;
               .And. BQC->BQC_NUMCON >= MV_PAR09 .And. BQC->BQC_NUMCON <= MV_PAR10
    ElseIf cAlias == "BA1"
        lRet := BA1->BA1_CODINT >= MV_PAR05 .And. BA1->BA1_CODINT <= MV_PAR06 .And. BA1->BA1_CODEMP >= MV_PAR07 .And. BA1->BA1_CODEMP <= MV_PAR08
    EndIf
ElseIf FunName() == "PLSR595"
    If cAlias == "BG9" //Grupos empresas
       lRet := BG9->BG9_CODINT >=MV_PAR01 .And. BG9->BG9_CODINT <=MV_PAR02
    ElseIf cAlias == "BT5" //Grupo de empresa contrato
       lRet := BT5->BT5_CODINT >= MV_PAR01 .And. BT5->BT5_CODINT <= MV_PAR02 .And. BT5_CODIGO >= MV_PAR05 .And. BT5_CODIGO <= MV_PAR06
    ElseIf cAlias == "BQC" //Subcontrato
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR05 .And. BQC->BQC_CODIGO <= MV_PAR02+MV_PAR06 ;
               .And. BQC->BQC_NUMCON >= MV_PAR07 .And. BQC->BQC_NUMCON <= MV_PAR08
    ElseIf cAlias == "BA1" //Usuario
        lRet := BA1->BA1_CODINT >= MV_PAR01 .And. BA1->BA1_CODINT <= MV_PAR02 .And. BA1->BA1_CODEMP >= MV_PAR05 .And. BA1->BA1_CODEMP <= MV_PAR06
    ElseIf cAlias == "BDC" //Lotes de cobranca
    	lRet := BDC->BDC_CODOPE >= MV_PAR01 .And. BDC->BDC_CODOPE <= MV_PAR02
    EndIf
ElseIf FunName() == "PLSR614"
    If cAlias == "BG9"
       lRet := BG9_CODINT == MV_PAR08
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR08 .And. BT5_CODIGO >= MV_PAR09 .And. BT5_CODIGO <= +MV_PAR10
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR08+MV_PAR09 .And. BQC->BQC_CODIGO <= MV_PAR08+MV_PAR10 ;
       .And. BQC->BQC_NUMCON >= MV_PAR11 .And. BQC->BQC_NUMCON <= MV_PAR12
    EndIf
ElseIf FunName() == "PLSR671"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR01 .And. BG9->BG9_CODINT <=MV_PAR02
    EndIf
ElseIf FunName() == "PLSR761"
    If cAlias == "BG9"
       lRet := BG9_CODINT == PLSINTPAD()
    EndIf
ElseIf FunName() == "PLSR198"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR02 .And. BG9->BG9_CODINT <=MV_PAR03
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR02 .And. BT5->BT5_CODINT <= MV_PAR03 .And. BT5_CODIGO >= MV_PAR04 .And. BT5_CODIGO <= MV_PAR05
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR02+MV_PAR04 .And. BQC->BQC_CODIGO <= MV_PAR03+MV_PAR05 ;
               .And. BQC->BQC_NUMCON >= MV_PAR06 .And. BQC->BQC_NUMCON <= MV_PAR07
    EndIf
ElseIf FunName() == "PLSR101"
    If cAlias == "BG9"
       lRet := BG9_CODINT == MV_PAR01
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5_CODIGO >= MV_PAR02 .And. BT5_CODIGO <= MV_PAR03
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR02 .And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR03 ;
       .And. BQC->BQC_NUMCON >= MV_PAR04 .And. BQC->BQC_NUMCON <= MV_PAR05
    ElseIf cAlias == "BA3"
       lRet := .T.
    EndIf
ElseIf FunName() == "PLSR161"
    If cAlias == "BG9"
       lRet := (BG9->BG9_TIPO == AllTrim(STR(MV_PAR01)) .OR. MV_PAR01 == 3) .AND. BG9->BG9_CODINT >=MV_PAR03 .And. BG9->BG9_CODINT <=MV_PAR04
    ElseIf cAlias == "BT5"
       lRet := (AllTrim(STR(MV_PAR01)) $ ("2/3")) .AND. BT5->BT5_CODINT >= MV_PAR03 .And. BT5->BT5_CODINT <= MV_PAR04 .And. BT5_CODIGO >= MV_PAR05 .And. BT5_CODIGO <= MV_PAR06
    ElseIf cAlias == "BQC"
       lRet := (AllTrim(STR(MV_PAR01)) $ ("2/3")) .AND. BQC->BQC_CODIGO >= MV_PAR03+MV_PAR05 .And. BQC->BQC_CODIGO <= MV_PAR04+MV_PAR06 ;
               .And. BQC->BQC_NUMCON >= MV_PAR07 .And. BQC->BQC_NUMCON <= MV_PAR08
    ElseIf cAlias == "BI3"
       lRet := BI3->BI3_CODINT >= MV_PAR03 .And. BI3->BI3_CODINT <= MV_PAR04
    EndIf
ElseIf FunName() == "PLSR166"
    If cAlias == "BG9"
       lRet := (BG9->BG9_TIPO == AllTrim(STR(MV_PAR01)) .OR. MV_PAR01 == 3) .AND. BG9->BG9_CODINT >= MV_PAR03 .And. BG9->BG9_CODINT <= MV_PAR04
    ElseIf cAlias == "BT5"
       lRet := (AllTrim(STR(MV_PAR01)) $ ("2/3")) .AND. BT5->BT5_CODINT >= MV_PAR03 .And. BT5->BT5_CODINT <= MV_PAR04 .And. BT5_CODIGO >= MV_PAR05 .And. BT5_CODIGO <= MV_PAR06
    ElseIf cAlias == "BQC"
       lRet := (AllTrim(STR(MV_PAR01)) $ ("2/3")) .AND. BQC->BQC_CODIGO >= MV_PAR03+MV_PAR05 .And. BQC->BQC_CODIGO <= MV_PAR04+MV_PAR06 ;
               .And. BQC->BQC_NUMCON >= MV_PAR07 .And. BQC->BQC_NUMCON <= MV_PAR08
    ElseIf cAlias == "BI3"
       lRet := BI3->BI3_CODINT >= MV_PAR03 .And. BI3->BI3_CODINT <= MV_PAR04
    EndIf
ElseIf FunName() == "PLSA771"
    If cAlias == "BG9"
       lRet :=  BG9->BG9_TIPO $ ("1/3") .And. BG9->BG9_CODINT >= MV_PAR01 .And. BG9->BG9_CODINT <= MV_PAR02
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR01 .And. BT5->BT5_CODINT <= MV_PAR02 .And. BT5_CODIGO >= MV_PAR03 .And. BT5_CODIGO <= MV_PAR04
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR03 .And. BQC->BQC_CODIGO <= MV_PAR02+MV_PAR04 ;
               .And. BQC->BQC_NUMCON >= MV_PAR05 .And. BQC->BQC_NUMCON <= MV_PAR06
    ElseIf cAlias == "BA1"
		lRet := BA1->BA1_CODINT >= MV_PAR01 .And. BA1->BA1_CODINT <= MV_PAR02 .And. BA1->BA1_CODEMP >= MV_PAR03 .And. BA1->BA1_CODEMP <= MV_PAR04
	EndIf
ElseIf FunName() == "PLSR400"
    If cAlias == "BA8"
        lRet := BA8->BA8_CODPAD >=MV_PAR01 .And. BA8->BA8_CODPAD <=MV_PAR02 .And. Substr(BA8->BA8_CODTAB,1,4) == PLSINTPAD() .And. BA8->BA8_NIVEL == "3"
    EndIf
ElseIf FunName() == "PLSR453"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR01 .And. BG9->BG9_CODINT <=MV_PAR02
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR01 .And. BT5->BT5_CODINT <= MV_PAR02 .And. BT5_CODIGO >= MV_PAR03 .And. BT5_CODIGO <= MV_PAR04
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR03 .And. BQC->BQC_CODIGO <= MV_PAR02+MV_PAR04 ;
               .And. BQC->BQC_NUMCON >= MV_PAR05 .And. BQC->BQC_NUMCON <= MV_PAR06
    EndIf
ElseIf FunName() == "PLSR504"
    If cAlias == "BA8"
       If !Empty(MV_PAR02)
	       lRet := BA8->BA8_CODTAB == MV_PAR02
	   EndIf
    EndIf
ElseIf FunName() == "PLSR615"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR05 .And. BG9->BG9_CODINT <=MV_PAR06
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR05 .And. BT5->BT5_CODINT <= MV_PAR06 .And. BT5_CODIGO >= MV_PAR07 .And. BT5_CODIGO <= MV_PAR08
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR05+MV_PAR07 .And. BQC->BQC_CODIGO <= MV_PAR06+MV_PAR08 ;
               .And. BQC->BQC_NUMCON >= MV_PAR09 .And. BQC->BQC_NUMCON <= MV_PAR10
    EndIf
ElseIf FunName() == "PLSR022"
    If cAlias == "BT5"
      	 lRet := BT5->BT5_CODIGO == MV_PAR02
    ElseIf cAlias == "BQC"
    	 lRet := BQC->BQC_NUMCON == MV_PAR03 .AND. BQC->BQC_CODEMP == MV_PAR02 .AND. BQC->BQC_CODINT == MV_PAR01
    ElseIf cAlias == "BA1"
    	 lRet := BA1->BA1_SUBCON == MV_PAR04 .AND. BA1->BA1_CODEMP == MV_PAR02 .AND. BA1->BA1_CONEMP == MV_PAR03 .AND. BA1->BA1_CODINT == MV_PAR01
    EndIf
ElseIf FunName() == "PLSR618"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR04 .And. BG9->BG9_CODINT <=MV_PAR05
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR04 .And. BT5->BT5_CODINT <= MV_PAR05 .And. BT5_CODIGO >= MV_PAR06 .And. BT5_CODIGO <= MV_PAR07
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR04+MV_PAR06 .And. BQC->BQC_CODIGO <= MV_PAR05+MV_PAR07 ;
               .And. BQC->BQC_NUMCON >= MV_PAR08 .And. BQC->BQC_NUMCON <= MV_PAR09
    EndIf
ElseIf FunName() == "PLSR629"
    If cAlias == "BG7"
       lRet := BG7->BG7_CODINT >=MV_PAR01 .And. BG7->BG7_CODINT <=MV_PAR02
    EndIf
ElseIf FunName() == "PLSR660"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == PLSINTPAD() .And. BG9->BG9_TIPO == "2"
    EndIf
ElseIf FunName() == "PLSR816"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT >=MV_PAR01 .And. BG9->BG9_CODINT <=MV_PAR02
    EndIf
ElseIf FunName() == "PLSR820"
    If cAlias == "BAQ"
       lRet := BAQ->BAQ_CODINT == PLSINTPAD()
    EndIf
ElseIf FunName() == "PLSR097"
	If cAlias == "BG9"
		lRet := BG9->BG9_CODINT == MV_PAR01
	ElseIf cAlias == "BT5"
		lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= MV_PAR02 .And. BT5->BT5_CODIGO <= MV_PAR03
	ElseIf cAlias == "BQC"
		lRet	:=	BQC->BQC_CODIGO >= MV_PAR01+MV_PAR02 	.And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR03 .And. ;
       			BQC->BQC_NUMCON >= MV_PAR04 				.And. BQC->BQC_NUMCON <= MV_PAR05
	EndIf
ElseIf FunName() == "PLSR510"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == MV_PAR01
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= MV_PAR06 .And. BT5->BT5_CODIGO <= MV_PAR07
    ElseIf cAlias == "BQC"
		lRet	:=	BQC->BQC_CODIGO >= MV_PAR01+MV_PAR06 	.And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR07 .And. ;
       			BQC->BQC_NUMCON >= MV_PAR08 				.And. BQC->BQC_NUMCON <= MV_PAR09
    EndIf
ElseIf FunName() == "PLSR511"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == MV_PAR01
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= MV_PAR04 .And. BT5->BT5_CODIGO <= MV_PAR05
    ElseIf cAlias == "BQC"
		lRet	:=	BQC->BQC_CODIGO >= MV_PAR01+MV_PAR04 	.And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR05 .And. ;
       			BQC->BQC_NUMCON >= MV_PAR06 				.And. BQC->BQC_NUMCON <= MV_PAR07
    EndIf
ElseIf FunName() == "PLSR415"
	If cAlias == "BG9"
		lRet := BG9->BG9_CODINT == MV_PAR02
	EndIf
ElseIf FunName() == "PLSR987"
	If cAlias == "BG9"
		lRet := BG9->BG9_CODINT == MV_PAR01
	ElseIf cAlias == "BT5"
		lRet := BT5_CODINT == MV_PAR01 .And. BT5_CODIGO >= MV_PAR02 .And. BT5_CODIGO <= MV_PAR03
	ElseIf cAlias == "BQC"
		lRet := BQC_CODIGO >= MV_PAR01 + MV_PAR02 .And. BQC_CODIGO <= MV_PAR01 + MV_PAR03 .And. BQC_NUMCON >= MV_PAR04 .And. BQC_NUMCON <= MV_PAR05
	EndIf
ElseIf FunName() == "PLSR674"
	If cAlias == "BCI"
		lRet := AllTrim(BCI->BCI_CODOPE) == AllTrim(MV_PAR02) .And. BCI->BCI_ANO = MV_PAR04 .And. BCI->BCI_MES = MV_PAR05	.And. BCI->BCI_CODRDA == MV_PAR03
	EndIf
	If cAlias == "BAF"
		lRet := AllTrim(BAF->BAF_CODOPE) == AllTrim(MV_PAR02)
	EndIf
ElseIf FunName() == "PLSR673"
	If cAlias == "BDC"
		lRet := AllTrim(BDC->BDC_CODOPE) == AllTrim(MV_PAR01)
	ElseIf cAlias == "BCI"
		lRet := AllTrim(BCI->BCI_CODOPE) == AllTrim(MV_PAR01) .And.;
				BCI->BCI_CODRDA >= MV_PAR02 .And. BCI->BCI_CODRDA <= MV_PAR03 .And.;
				BCI->BCI_ANO == MV_PAR04 .And. BCI->BCI_MES == MV_PAR05

	ElseIf cAlias == "BAQ"
		lRet := AllTrim(BAQ->BAQ_CODINT) == AllTrim(MV_PAR01)
	ElseIf cAlias == "BG9"
		lRet := AllTrim(BG9->BG9_CODINT) == AllTrim(MV_PAR01)
	ElseIf cAlias == "BT5"
		lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= MV_PAR28 .And. BT5->BT5_CODIGO <= MV_PAR29
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR28 .And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR29 ;
               .And. BQC->BQC_NUMCON >= MV_PAR30 .And. BQC->BQC_NUMCON <= MV_PAR31
    ElseIf cAlias == "BI3"
    	lRet := BI3->BI3_CODINT == AllTrim(MV_PAR01)
    ElseIf cAlias == "BD1"
    	lRet := BD1->BD1_CODINT == AllTrim(MV_PAR01)
	EndIf
ElseIf FunName() == "PLSR454"
	If cAlias == "BAQ"
		lRet := AllTrim(BAQ->BAQ_CODINT) >= AllTrim(MV_PAR01) .And. AllTrim(BAQ->BAQ_CODINT) <= AllTrim(MV_PAR02)
	ElseIf cAlias == "BG9"
		lRet := AllTrim(BG9->BG9_CODINT) >= AllTrim(MV_PAR01) .And. AllTrim(BG9->BG9_CODINT) <= AllTrim(MV_PAR02)
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT >= MV_PAR01 .And. BT5->BT5_CODINT <= MV_PAR02 .And. BT5->BT5_CODIGO >= MV_PAR11 .And. BT5->BT5_CODIGO <= MV_PAR12
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR11 .And. BQC->BQC_CODIGO <= MV_PAR02+MV_PAR12 ;
               .And. BQC->BQC_NUMCON >= MV_PAR13 .And. BQC->BQC_NUMCON <= MV_PAR14
    ElseIf cAlias == "BD1"
    	lRet := BD1->BD1_CODINT >= MV_PAR01 .And. BD1->BD1_CODINT <= MV_PAR02
	EndIf
ElseIf FunName() == "PLSR023"
	If cAlias == "BDC"
		lRet := BDC->BDC_CODOPE == MV_PAR01 .And.;
		BDC->BDC_ANOINI >= MV_PAR05 .And. BDC->BDC_ANOFIM <= MV_PAR06 .And.;
		BDC->BDC_MESINI >= MV_PAR07 .And. BDC->BDC_MESFIM <= MV_PAR08
	EndIf
ElseIf FunName() == "PLSR760"
	If cAlias == "BDC"
		lRet := .T.
	EndIf
ElseIf FunName() == "PLSR025"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == MV_PAR01
    ElseIf cAlias == "BT5"
       lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= MV_PAR02 .And. BT5->BT5_CODIGO <= MV_PAR03
    ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+MV_PAR02 .And. BQC->BQC_CODIGO <= MV_PAR01+MV_PAR03 ;
               .And. BQC->BQC_NUMCON >= MV_PAR04 .And. BQC->BQC_NUMCON <= MV_PAR05
    ElseIf cAlias == "BA1"
    	If Empty(MV_PAR04) .And. Empty(MV_PAR05)
	    	lRet := BA1->BA1_CODINT == MV_PAR01 .And. BA1->BA1_CODEMP >= MV_PAR02 .And. BA1->BA1_CODEMP <= MV_PAR03
	    Else
	    	lRet := BA1->BA1_CODINT == MV_PAR01 .And. BA1->BA1_CODEMP >= MV_PAR02 .And. BA1->BA1_CODEMP <= MV_PAR03 .And.;
	    			BA1->BA1_CONEMP >= MV_PAR04 .And. BA1->BA1_CONEMP <= MV_PAR05 .And. BA1->BA1_SUBCON >= MV_PAR06 .And. BA1->BA1_SUBCON <= MV_PAR07
	    EndIf
	ElseIf cAlias == "BR81"
		lRet := BR8->BR8_CODPAD == MV_PAR18
	ElseIf cAlias == "BR82"
		lRet := BR8->BR8_CODPAD == MV_PAR20
    EndIf
ElseIf FunName() == "PLSR732" .Or. FunName() == "PLSR733"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == MV_PAR01
	ElseIf cAlias == "BT5"
		lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= AllTrim(MV_PAR04) .And. BT5->BT5_CODIGO <= AllTrim(MV_PAR05)
	ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+AllTrim(MV_PAR04) .And. BQC->BQC_CODIGO <= MV_PAR01+AllTrim(MV_PAR05);
               .And. BQC->BQC_NUMCON >= MV_PAR06 .And. BQC->BQC_NUMCON <= MV_PAR07
	EndIf
ElseIf FunName() == "PLSR734"
    If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == MV_PAR01
	ElseIf cAlias == "BT5"
		lRet := BT5->BT5_CODINT == MV_PAR01 .And. BT5->BT5_CODIGO >= AllTrim(MV_PAR02) .And. BT5->BT5_CODIGO <= AllTrim(MV_PAR03)
	ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO >= MV_PAR01+AllTrim(MV_PAR02) .And. BQC->BQC_CODIGO <= MV_PAR01+AllTrim(MV_PAR03);
               .And. BQC->BQC_NUMCON >= MV_PAR04 .And. BQC->BQC_NUMCON <= MV_PAR05
	ElseIf cAlias == "BA3"
		If Empty(MV_PAR04) .And. Empty(MV_PAR05)
			lRet := BA3->BA3_CODINT == MV_PAR01 .And. BA3->BA3_CODEMP >= MV_PAR02 .And. BA3->BA3_CODEMP <= MV_PAR03
		Else
			lRet := BA3->BA3_CODINT == MV_PAR01 .And. BA3->BA3_CODEMP >= MV_PAR02 .And. BA3->BA3_CODEMP <= MV_PAR03 .And.;
					BA3->BA3_CONEMP >= MV_PAR04 .And. BA3->BA3_CONEMP <= MV_PAR05 .And.;
					BA3->BA3_SUBCON >= MV_PAR06 .And. BA3->BA3_SUBCONEMP <= MV_PAR07
		EndIf
	EndIf
ElseIf FunName() = "PLSA268"

	If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == M->B52_CODINT
	ElseIf cAlias == "BT5"
	 	lRet := BT5->BT5_CODINT == M->B52_CODINT .And. BT5->BT5_CODIGO >= AllTrim(M->B52_EMPDE) .And. BT5->BT5_CODIGO <= AllTrim(M->B52_EMPATE)
	ElseIf cAlias == "BQC"
	 lRet := BQC->BQC_CODIGO >= M->B52_CODINT+AllTrim(M->B52_EMPDE ) .And. BQC->BQC_CODIGO <= M->B52_CODINT+AllTrim(M->B52_EMPATE );
               .And. BQC->BQC_NUMCON >= M->B52_CONDE .And. BQC->BQC_NUMCON <= M->B52_CONATE
    Endif
ElseIf FunName() = "PLSA101"
 	If cAlias == "BG9" .And. Type("M->BHW_CODINT") == "C" .And. !Empty(M->BHW_CODINT)
       lRet := BG9->BG9_CODINT == M->BHW_CODINT
	Endif
ElseIf FunName() = "PLSA226"

	If cAlias == "BT5"
		lRet := BT5->BT5_CODINT == cCodInt .And. BT5->BT5_CODIGO == cCodEmp

	ElseIf cAlias == "BQC"
       lRet := BQC->BQC_CODIGO == cCodInt+cCodEmp .And. BQC->(BQC_NUMCON+BQC_VERCON) == cCodConVer .And. (BQC->BQC_CODBLO == Space( TamSx3("BQC_CODBLO")[1] ) .Or. dBloqueio < DToS(BQC->BQC_DATBLO) )

	ElseIf cAlias == "BAU"
       lRet := BAU->BAU_CODBLO == Space( TamSx3("BAU_CODBLO")[1] ) .Or. dBloqueio < DToS(BAU->BAU_DATBLO)
    EndIf

ElseIf FunName() == "PLSR446"
	If cAlias == "BG9"
       lRet := BG9->BG9_CODINT == MV_PAR05
	ElseIf cAlias == "BT5"    //CONTRATO
		lRet := BT5->BT5_CODINT == MV_PAR05 .And. BT5->BT5_CODIGO >= AllTrim(MV_PAR16) .And. BT5->BT5_CODIGO <= AllTrim(MV_PAR17)

	ElseIf cAlias == "BQC"      //SUBCONTRATO
       lRet := BQC->BQC_CODIGO >= MV_PAR05+AllTrim(MV_PAR16) .And. BQC->BQC_CODIGO <= MV_PAR05+AllTrim(MV_PAR17);
               .And. BQC->BQC_NUMCON >= MV_PAR18 .And. BQC->BQC_NUMCON <= MV_PAR19 ;
               .And. BQC->BQC_VERCON >= MV_PAR20 .And. BQC->BQC_VERCON <= MV_PAR21 ;

    ElseIf cAlias =="BT5VER"      //VERSAO CONTRATO

    	lRet := BT5->BT5_CODINT == MV_PAR05 .And. BT5->BT5_CODIGO >= AllTrim(MV_PAR16) .And. BT5->BT5_CODIGO <= AllTrim(MV_PAR17);
    		.And. BT5->BT5_NUMCON >= MV_PAR18 .And. BT5->BT5_NUMCON <= MV_PAR19
	Elseif cAlias=="BQCVER"
		       lRet := BQC->BQC_CODIGO >= MV_PAR05+AllTrim(MV_PAR16) .And. BQC->BQC_CODIGO <= MV_PAR05+AllTrim(MV_PAR17);
               .And. BQC->BQC_NUMCON >= MV_PAR18 .And. BQC->BQC_NUMCON <= MV_PAR19 ;
               .And. BQC->BQC_VERCON >= MV_PAR20 .And. BQC->BQC_VERCON <= MV_PAR21 ;
               .And. BQC->BQC_SUBCON >= MV_PAR22 .And. BQC->BQC_SUBCON <= MV_PAR23 ;


	EndIf

Else
 	If  cFunName = "PLSA980"
		lRet := .T.
	ElseIf FunName() = "PLSA756"
   	  If cAlias = "BG9"
   		  lRet := BG9->BG9_CODINT == M->BSQ_CODINT
  	  ElseiF cAlias = "BT5"
   	      lRet := BT5->BT5_CODINT == M->BSQ_CODINT .and. ;
   				  BT5->BT5_CODIGO == M->BSQ_CODEMP
      ElseiF cAlias = "BQC"
   	      lRet := BQC->BQC_CODIGO == M->BSQ_CODINT+M->BSQ_CODEMP .and. ;
   				  BQC->BQC_NUMCON == M->BSQ_CONEMP
   	  Endif
 	Endif
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSRETIP   ³ Autor ³ Luciano Aparecido    ³ Data ³ 25.10.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se e pessoa fisica ou Jurídica para ser usado no      ³±±
±±³          ³ retorno XB para tratar filtro pessoa Fisica(baseado ReadVar())³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETIP()
Local cTipo:=""
//tratar filtro do contrato e sub-contrato, para pessoa física não trazer conteudo
// pois o filtro fica posicionado no primeiro registro.
If IndexOrd() = 1 .And. ReadVar() = "M->BXR_CONEMP"
	If !Empty(M->BXR_CODEMP)
		cTipo:=	Posicione("BG9",1,xFilial("BG9")+M->(BX4_CODINT+BXR_CODEMP),"BG9_TIPO")
    Else
    	cTipo:="1"//atribui pessoa fisica para não trazer nada no filtro
    Endif
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BXR_SUBCON"
	If !Empty(M->BXR_CODEMP)
		cTipo:=	Posicione("BG9",1,xFilial("BG9")+M->(BX4_CODINT+BXR_CODEMP),"BG9_TIPO")
    Else
    	cTipo:="1"//atribui pessoa fisica para não trazer nada no filtro
    Endif
Endif

Return cTipo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSFilTp7  ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 01.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao generica para filtro tipo 7 via SXB (baseado ReadVar())³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSFilTp7(cAlias,cSeq)

Local cFiltro := ""

If IndexOrd() = 1 .And. ReadVar() = "M->BJA_MOTIVO"
	cFiltro := M->BA0_CODIDE + M->BA0_CODINT
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BJB_MOTIVO"
	cFiltro := M->BI3_CODINT
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BJC_MOTIVO"
	cFiltro := M->BQC_CODINT
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BHW_CODEMP"
	cFiltro := M->BHW_CODINT
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BHW_CONEMP"
	cFiltro := M->BHW_CODINT + M->BHW_CODEMP
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BHW_SUBCON"
	cFiltro := M->BHW_CODINT + M->BHW_CODEMP + M->BHW_CONEMP + M->BHW_VERCON
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BDW_CODEMP"
	cFiltro := cCodInt
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BDW_CONEMP"
	cFiltro := cCodInt + M->BDW_CODEMP
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BDW_SUBCON"
	cFiltro := cCodInt + M->BDW_CODEMP + M->BDW_CONEMP + M->BDW_VERCON
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BDW_CODEMF"
	cFiltro := cCodInt
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BDW_CONEMF"
	cFiltro := cCodInt + M->BDW_CODEMF
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BDW_SUBCOF"
	cFiltro := cCodInt + M->BDW_CODEMF + M->BDW_CONEMF + M->BDW_VERCOF
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BXR_CODEMP"
	cFiltro := M->BX4_CODINT
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BXR_CONEMP"
	BT5->(MsSeek(xFilial("BT5") + M->BX4_CODINT + M->BXR_CODEMP))
	cFiltro := M->BX4_CODINT + M->BXR_CODEMP
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BXR_SUBCON"
	BQC->(MsSeek(xFilial("BQC") + M->BX4_CODINT + M->BXR_CODEMP + M->BXR_CONEMP + M->BXR_VERCON))
	cFiltro := M->BX4_CODINT + M->BXR_CODEMP + M->BXR_CONEMP + M->BXR_VERCON
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->BDE_CONDE,M->BDE_CONATE"
       If  cSeq == "1"
           cFiltro := M->BDE_CODINT + M->BDE_EMPDE
       Else
           cFiltro := M->BDE_CODINT + M->BDE_EMPATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->BDE_SUBDE,M->BDE_SUBATE"
       If  cSeq == "1"
           cFiltro := M->BDE_CODINT + M->BDE_EMPDE + M->BDE_CONDE
       Else
           cFiltro := M->BDE_CODINT + M->BDE_EMPATE + M->BDE_CONATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->BDE_MATDE,M->BDE_MATATE"
       If  cSeq == "1"
           cFiltro := M->BDE_CODINT + M->BDE_EMPDE
       Else
           cFiltro := M->BDE_CODINT + M->BDE_EMPATE
       Endif
//----------------------------------------------------------------------
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->BH1_CONDE,M->BH1_CONATE"
       If  cSeq == "1"
           cFiltro := M->BH1_CODINT + M->BH1_EMPDE
       Else
           cFiltro := M->BH1_CODINT + M->BH1_EMPATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->BH1_SUBDE,M->BH1_SUBATE"
       If  cSeq == "1"
           cFiltro := M->BH1_CODINT + M->BH1_EMPDE + M->BH1_CONDE
       Else
           cFiltro := M->BH1_CODINT + M->BH1_EMPATE + M->BH1_CONATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->BH1_MATDE,M->BH1_MATATE"
       If  cSeq == "1"
           cFiltro := M->BH1_CODINT + M->BH1_EMPDE
       Else
           cFiltro := M->BH1_CODINT + M->BH1_EMPATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BSQ_CONEMP"
	BT5->(MsSeek(xFilial("BT5") +  M->BSQ_CODINT + M->BSQ_CODEMP))
	cFiltro := M->BSQ_CODINT + M->BSQ_CODEMP
ElseIf IndexOrd() = 1 .And. ReadVar() = "M->BSQ_SUBCON"
	BQC->(MsSeek(xFilial("BQC") + M->BSQ_CODINT + M->BSQ_CODEMP + M->BSQ_CONEMP))
	cFiltro := M->BSQ_CODINT + M->BSQ_CODEMP+M->BSQ_CONEMP
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->B52_CONDE,M->B52_CONATE"
        If cSeq == "1"
           cFiltro := M->B52_CODINT + M->B52_EMPDE
       Else
           cFiltro := M->B52_CODINT + M->B52_EMPATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() $ "M->B52_SUBDE,M->B52_SUBATE"
       If  cSeq == "1"
       		cFiltro := M->B52_CODINT + M->B52_EMPDE + M->B52_CONDE
       Else
       		cFiltro := M->B52_CODINT + M->B52_EMPATE + M->B52_CONATE
       Endif
ElseIf IndexOrd() = 1 .And. ReadVar() == "M->B40_NUMCON"
	If Select('BT5') <= 0
		dbSelectArea('BT5')
		BT5->(dbSetOrder(1))
		BT5->( MsSeek( xFilial('BT5') + cCodInt + cCodEmp ) )
	EndIf
	
	cFiltro := cCodInt + cCodEmp

ElseIf IndexOrd() = 1 .And. ReadVar() == "M->B40_SUBCON"
	If Select('BQC') <= 0
		dbSelectArea('BQC')
		BQC->(dbSetOrder(1))
		BQC->( MsSeek( xFilial('BQC') + cCodInt + cCodEmp + cCodConVer ) )
	EndIf
	
	cFiltro := cCodInt + cCodEmp + cCodConVer
EndIf

Return xFilial(cAlias) + cFiltro
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsLISESP   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSLISESP(cCodRda)
LOCAL nRecBBF  := BBF->(Recno())
LOCAL nOrdBBF  := BBF->(IndexOrd())
LOCAL cListEsp := ""

BBF->(DbSetOrder(1))
If BBF->(MsSeek(xFilial("BBF")+cCodRDA))
   While ! BBF->(Eof()) .And. BBF->(BBF_FILIAL+BBF_CODIGO) == xFilial("BBF")+cCodRDA

         cListEsp += AllTrim(Posicione("BAQ",1,xFilial("BAQ")+BBF->(BBF_CODINT+BBF_CDESP),"BAQ_DESCRI"))+" | "

   BBF->(DbSkip())
   Enddo
   cListEsp := Subs(cListEsp,1,Len(cListEsp)-3)
Endif

BBF->(DbGoTo(nRecBBF))
BBF->(DbSetOrder(nOrdBBF))

Return(cListEsp)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSVldCb   ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 25.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para verificar se forma de cobranca pode ser digitada  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVldCb(cTipo, cUso, cCpoDescri, uCampos)
Local lRet := .T.
Local cDesUsu := ""

If ! BJ1->(MsSeek(xFilial("BJ1") + &(ReadVar())))
	lRet := .F.
	Help("",1,"REGNOIS")
Else
	If BJ1->BJ1_TIPO <> cTipo
		ApMsgAlert(	STR0053 +; //"Codigo da Cobranca invalido. Somente podera ser informado "
					AllTrim(QA_CBOX("BJ1_TIPO",cTipo)) + ".")
		lRet := .F.
	Endif
	If ! cUso $ BJ1->BJ1_USO
		If cUso = "1"
			cDesUsu := STR0054 //"no Produto"
		ElseIf cUso = "2"
			cDesUsu := STR0055 //"no Grupo/Empresa"
		ElseIf cUso = "3"
			cDesUsu := STR0056 //"na Familia"
		ElseIf cUso = "4"
			cDesUsu := STR0057 //"no Usuario"
		Endif
		ApMsgAlert(	STR0058 +; //"Codigo da Cobranca invalido. Nao pode ser informado "
					cDesUsu)
		lRet := .F.
	Endif
Endif

If lRet
	lRet := PlsVldGd(If(uCampos = Nil, SubStr(ReadVar(),4), uCampos))
Endif

If lRet .And. cCpoDescri # Nil
	&("M->" + cCpoDescri) := BJ1->BJ1_DESCRI
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsRetPae   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRETPA(cCodInt,cAno,cMes,aRet,cCodEmp,cCodRDA,cCodLoc,cCdProduto,cVrProduto,cEspec,aVlBloq,paramixb)
LOCAL nRet := 0
LOCAL nFor
LOCAL aBloqAux := {}
LOCAL aRetAux  := {}
DEFAULT aRet := {}
DEFAULT aVlBloq := {}
DEFAULT paramixb := {}

aBloqAux := aClone(aVlBloq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca valor de US baseado no CH da unidade que acompanha o PA.      ³
//³ Caso o procedimento tenha somente o porte no cadastro (aRet vazio)  ³
//³ e realizada a busca para encontrar o nivel da US.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aRet) > 0
    //procura no aRet
    For nFor := 1 To Len(aRet)
        If AllTrim(aRet[nFor,1]) $ PLSCHMP()
            If Len(aRet[nFor,5]) > 0
                nRet := aRet[nFor,5,1,3]
                Exit
            Endif
        Endif
    Next
Else
    aRetAux := PLSRETUSNV(paramixb)
    If Len(aRetAux) > 0 .and. Len(aRetAux[4]) > 0
        nRet := aRetAux[4,1,3]
    EndIf
EndIf

If nRet == 0 .And. Len(aBloqAux) >= 1
   aBloqAux := aClone(aBloqAux)[1]
   For nFor := 1 To Len(aBloqAux)
       If AllTrim(aBloqAux[nFor,1]) $ PLSCHMP()
          If Len(aBloqAux[nFor,5]) > 0
             nRet := aBloqAux[nFor,5,1,3]
             Exit
          Endif
       Endif
   Next
Endif

IF nRet == 0
   BFM->(DBSetOrder(1))
   If BFM->(MsSeek(xFilial("BFM")+cCodInt+cAno+cMes))
      nRet := BFM->BFM_VALRDA
   Endif
Endif

If ExistBlock("PLSPAESP")
   nRet := ExecBlock("PLSPAESP",.F.,.F.,{nRet,cCodInt,cAno,cMes,aRet,cCodEmp,cCodRDA,cCodLoc,cCdProduto,cVrProduto,cEspec,aVlBloq})
Endif

Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSIdeVld  ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 16.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida digitacao da cobranca de identificacao de usuario      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSIdeVld(cAlias)

Return PlsVldGd({ 	cAlias + "_MOTIVO", cAlias + "_EMIDE", cAlias + "_EMIATE",;
					cAlias + "_TIPUSR", cAlias + "_GRAUPA" })

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSChkChav ³ Autor ³ Wagner Mobile Costa  ³ Data ³ 02.10.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Verifica se a chave ja exista na tabela / semaforo            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cAlias     -> Alias a ser verificado                          ³±±
±±³            ³ cChave     -> Chave para verificacao                          ³±±
±±³            ³ nOrdem     -> Ordem para verificacao                          ³±±
±±³            ³ lChkSem    -> Define se deve verificar semaforo (Default True)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSChkChav(cAlias, cChave, nOrdem, lChkSem)
Local lRet := .F.

DEFAULT lChkSem := .T.

If ValType(cChave) = "U"
	cChave := &(ReadVar())
EndIf

lRet := ExistChav(cAlias, cChave, nOrdem)

If lRet .And. lChkSem
	lRet := FreeForUse(cAlias, cChave)
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSCHKDEL  ³ Autor ³ Tulio Cesar          ³ Data ³ 02.10.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ valida se existe movimentacao ou nao                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCHKDEL(aChaves,lHelp)
LOCAL cName
LOCAL cSQL
LOCAL lRet  := .T.
LOCAL lErro
LOCAL lTem
LOCAL cAlias
LOCAL aCampo
LOCAL aChave
LOCAL i
LOCAL aMsg  := {}
Local nFor
LOCAL aArea := GetArea()

DEFAULT lHelp := .T.

For nFor := 1 To Len(aChaves)

    cAlias := aChaves[nFor,1]
    cName  := RetSQLName(cAlias)
    aCampo := {}
    aChave := {}
    i := 1

    // Monta array com campos a serem pesquisados
    While .T.
       aadd(aCampo,aChaves[nFor,i+1])
       aadd(aChave,aChaves[nFor,i+2])
       i += 2
       If  len(aChaves[nFor]) > i
           loop
       Endif
       Exit
    End

    // Verifica se existe alguma chave com tipo de campo nao previsto
    lErro := .F.
    For i := 1 to len(aChave)
        If  ! ValType(aChave[i]) $ "C,D,N"
            lErro := .T.
        Endif
    Next
    If  lErro
        If  lHelp
            Help("",1,"PLSCHKDL1")
        Endif
        Return(.F.)
    Endif

    DbSelectArea(cAlias)
    cSQL := "SELECT "+FieldName(1)+" FROM "+cName+" WHERE "

    For i := 1 to len(aChave)
        If     ValType(aChave[i]) $ "C"
               cSQL += aCampo[i] + " = '" + aChave[i] + "' AND "
        Elseif ValType(aChave[i]) == "D"
               cSQL += aCampo[i] + " = '" + dtos(aChave[i]) + "' AND "
        Elseif ValType(aChave[i]) == "N"
               cSQL += aCampo[i] + " = " + Str(aChave[i]) + " AND "
        Endif
    Next

    cSQL += "D_E_L_E_T_ = ' '"

    PLSQuery(cSQL,"PLSCHKDEL")

    lTem := IF(PLSCHKDEL->(Eof()),.F.,.T.)
    lRet := IF(lTem,.F.,lRet)

    PLSCHKDEL->(DbCloseArea())
    RestArea(aArea)

    If lTem
       aadd(aMsg,{cAlias,PLSRETTIT(cAlias)})
    Endif
Next

If ! lRet .and. lHelp
   PLSCRIGEN(aMsg,{ {STR0059,"@C",24} , {STR0060,"@C",200 } },STR0061) //"Tabela"###"Descrição da tabela"###"Não é possível fazer a exclusão por existir movimentação na(s) tabelas(s) abaixo relacionadas:"
Endif

RestArea(aArea)
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpCriGen  ³ Autor ³ Tulio Cesar         ³ Data ³ 18.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime uma critica                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImpCriGen(aDados,aCabec,cTit,cTpRel,nTmRel)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nFor
LOCAL nFor2
LOCAL cDado         := ""
LOCAL uDado
LOCAL nTamanho := 0
LOCAL nTotReg := 0
PRIVATE nQtdLin     := 58       // Qtd de Linhas Por Pagina
PRIVATE Limite      := 132       // Limite de Colunas
PRIVATE Tamanho     := "M"       // P=Pequeno;M=Medio;G=Grande -> P=80;M=132;G=220 (colunas)
PRIVATE cTitulo     := cTit // Titulo do Relatorio
PRIVATE cDesc1      := cTitulo // Descritivo para o usuario
PRIVATE cDesc2      := "" // Descritivo para o usuario
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1" // Alias
PRIVATE cPerg       := nil // Pergunta padrao (SX1) dos parametros
PRIVATE cRel        := "IMPCRIGEN" // Nome do Relatorio
PRIVATE nLi         := 01   // Variavel padrao para controlar numero de linha
PRIVATE nQtdini     := nLi  // Variavel para controlar numero de linha inicial
PRIVATE m_pag       := 1    // Variavel padrao para contar numero da pagina
PRIVATE lCompres    := .F. // nao mude e padrao
PRIVATE lDicion     := .F. // nao mude e padrao
PRIVATE lFiltro     := .F. // Habilitar o filtro ou nao
PRIVATE lCrystal    := .F. // nao mudar controle do crystal reports
PRIVATE aOrdens  	:= {}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } // padrao nao mude
PRIVATE lAbortPrint := .F. // Controle para abortar (sempre como esta aqui)
PRIVATE cCabec1     := "" // Primeira linha do cabecalho ;
PRIVATE cCabec2     := "" // utilizado pela funcao cabec...
PRIVATE nColuna     := 00 // Numero da coluna que sera impresso as colunas

DEFAULT cTpRel     := "M"
DEFAULT nTmRel     := 132

Limite     := nTmRel
Tamanho    := cTpRel
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint (padrao)                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,lCompres,Tamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao (padrao)                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27 // Verifica o cancelamento...
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora (padrao)                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)

For nFor := 1 To Len(aCabec)
    If  Alltrim(aCabec[nFor,1])=="Filler"
	    nTamanho:= 16
	ElseIf ValType(aCabec[nFor,3])=="C"
		nTamanho:= Val(Alltrim(aCabec[nFor,3]))
	Elseif	ValType(aCabec[nFor,3])=="N"
		nTamanho:= If(aCabec[nFor,3]==0,25,19)
	Endif
	cDado += aCabec[nFor,1]+Space(nTamanho-Len(aCabec[nFor,1]))
Next

nLi := Cabec(cTitulo,cDado,cCabec2,cRel,Tamanho,IIF(aReturn[4]==1,GetNewPar("MV_COMP","15"),GetNewPar("MV_NORM","18")))

nTamanho:=0
For nFor := 1 To Len(aDados)
	If Len(aDados[nFor])>1 .And. ValType(aDados[nFor,2]) <> "U"
		nTotReg+=1
	Endif
    cDado := ""
    For nFor2 := 1 To Len(aCabec)
        uDado := aDados[nFor,nFor2]

		If   Alltrim(aCabec[nFor2,1])=="Filler"
			nTamanho:=8
			If ValType(uDado)=="U"
				cDado += Space(nTamanho)
			Else
				cDado += str(uDado,8,2)+Space(01)
			Endif
		Elseif ValType(aCabec[nFor2,3])=="C"
			nTamanho:= Val(Alltrim(aCabec[nFor2,3]))

		Elseif	ValType(aCabec[nFor2,3])=="N"
			nTamanho:= 19//aCabec[nFor2,3]
		Endif

		If ValType(uDado) == "C"
			cDado += Alltrim(uDado)+Space(nTamanho-Len(Alltrim(uDado)))
		ElseIf ValType(uDado) == "D"
			cDado += dtoc(uDado)+Space(02)
		ElseIf ValType(uDado) == "N".and. Alltrim(aCabec[nFor2,1])<>"Filler"
			cDado += str(uDado,17,4)+Space(02)
		Elseif ValType(uDado)=="U"
			cDado += Space(nTamanho)
        Endif
    Next
    @ ++nLi, nColuna pSay cDado
    If nLi > nQtdLin
       	nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,Tamanho,IIF(aReturn[4]==1,GetNewPar("MV_COMP","15"),GetNewPar("MV_NORM","18")))
    EndIf
Next

If nLi > nQtdLin
 	nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,Tamanho,IIF(aReturn[4]==1,GetNewPar("MV_COMP","15"),GetNewPar("MV_NORM","18")))
EndIf
@ ++nLi, nColuna pSay Replicate("*",Limite-nColuna)
@ ++nLi, nColuna pSay StrZero(nTotReg,2)+STR0062 //" Registro(s) Listado(s)"
@ ++nLi, nColuna pSay Replicate("*",Limite-nColuna)

If  aReturn[5] == 1
    Set Printer To
    Ourspool(cRel)
End

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGRVTCP  ³ Autor ³ Tulio Cesar         ³ Data ³ 18.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria um titulo a receber baseado numa guia comprada...     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGRVTCP(cPrefixo,cNumero,cCodCli,cLoja,cTipTit,dVencto,cCodInt,cCodEmp,cMatric,nOpc,nValor,cConEmp,cVerCon,;
                   cSubCon,cVerSub)

LOCAL cCodEve
LOCAL __cCodigo
DEFAULT nValor := 0

If nOpc == K_Incluir
	SA1->(DbSetOrder(1))
	SA1->(MsSeek(xFilial("SA1")+cCodCli+cLoja))

	// Grava o arquivo BBT, complemento do SE1 com informacoes do Plano de Saude.
	__cCodigo := GetSx8Num("BBT","BBT_CODIGO")

	BBT->(RecLock("BBT",.T.))
	BBT->BBT_FILIAL := xFilial("BBT")
	BBT->BBT_CODIGO := __cCodigo
	BBT->BBT_CODOPE := cCodInt
	BBT->BBT_CODEMP := cCodEmp

	BBT->BBT_CONEMP := cConEmp
	BBT->BBT_VERCON := cVerCon
	BBT->BBT_SUBCON := cSubCon
	BBT->BBT_VERSUB := cVerSub
	BBT->BBT_MATRIC := cMatric
	BBT->BBT_TIPREG := BA1->BA1_TIPREG
	BBT->BBT_NIVEL  := "7"

	BBT->BBT_CLIFOR := cCodCli
	BBT->BBT_LOJA   := cLoja
	BBT->BBT_VALOR  := nValor

	BBT->BBT_ANOTIT := subs(dtos(dDataBase),1,4)
	BBT->BBT_MESTIT := subs(dtos(dDataBase),5,2)

	BBT->BBT_PREFIX := cPrefixo
	BBT->BBT_NUMTIT := cNumero
	BBT->BBT_TIPTIT := cTipTit
	BBT->BBT_RECPAG := "0"
	If !Empty(BA1->BA1_CODPLA)
		BBT->BBT_CODPLA := BA1->BA1_CODPLA
		BBT->BBT_VERSAO := BA1->BA1_VERSAO
	Else
		BBT->BBT_CODPLA := BA3->BA3_CODPLA
		BBT->BBT_VERSAO := BA3->BA3_VERSAO
	Endif
	BBT->BBT_INTERC := '0'
	If BBT->( FieldPos("BBT_MODPAG") ) > 0
		BBT->BBT_MODPAG := BA3->BA3_MODPAG
	Endif

	BBT->(MsUnlock())
	BBT->( ConfirmSx8() )

	// Grava o titulo a receber...
	SE1->(RecLock("SE1",.T.))
	SE1->E1_FILIAL   := xFilial("SE1")
	SE1->E1_TIPO     := cTipTit
	SE1->E1_CLIENTE  := cCodCli
	SE1->E1_LOJA     := cLoja
	SE1->E1_NATUREZ  := SA1->A1_NATUREZ
	SE1->E1_EMISSAO  := dDataBase
	SE1->E1_EMIS1    := dDataBase
	SE1->E1_SITUACA  := "0"
	SE1->E1_MOEDA    := 1
	SE1->E1_OCORREN  := "01"
	SE1->E1_FLUXO    := "S"
	SE1->E1_STATUS   := "A"
	SE1->E1_PROJPMS  := "2"
	SE1->E1_VENCORI  := dVencto
	SE1->E1_VENCTO   := dVencto
	SE1->E1_PREFIXO  := cPrefixo
	SE1->E1_NUM      := cNumero
	SE1->E1_VENCREA  := DataValida(dVencto)
	SE1->E1_VLCRUZ   := nValor
	SE1->E1_IRRF	    := 0
	SE1->E1_VALOR    := nValor
	SE1->E1_NOMCLI   := SA1->A1_NOME
	SE1->E1_SALDO    := SE1->E1_VALOR
	SE1->E1_DECRESC  := 0
	SE1->E1_SDDECRE  := 0
	SE1->E1_ACRESC   := 0
	SE1->E1_SDACRES  := 0
	SE1->E1_VALLIQ   := 0
	SE1->E1_NUMBCO   := ""
	SE1->E1_PLNUCOB  := ""
	SE1->E1_VALJUR   := 0
	SE1->E1_PORCJUR  := 0
	SE1->E1_CODINT   := cCodInt
	SE1->E1_CODEMP   := cCodEmp
	SE1->E1_MATRIC 	 := cMatric
	SE1->E1_CONEMP   := cConEmp
	SE1->E1_VERCON   := cVerCon
	SE1->E1_SUBCON   := cSubCon
	SE1->E1_VERSUB   := cVerSub
	SE1->E1_MESBASE  := subs(dtos(dDataBase),5,2)
	SE1->E1_ANOBASE  := subs(dtos(dDataBase),1,4)
	SE1->E1_MULTNAT  := "2"
	SE1->E1_NUMCON   := BA3->BA3_NUMCON
	SE1->E1_TIPREG   := BA1->BA1_TIPREG
	SE1->E1_ORIGEM   := "PLSA090"

	If SE1->( FieldPos("E1_PLORIG") ) > 0
		SE1->E1_PLORIG := '5'
	Endif

	SE1->(MsUnLock())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada apos a geracao de uma guia comprada e paga no ato      ³
	//³ Exemplos de Uso:                                                        ³
	//³ Alterar prefixo, conta contabil, natureza, etc...                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("PLSGERTG")
		execblock("PLSGERTG",.F.,.F.)
	Endif

	BD5->(RecLock("BD5"),.F.)
	BD5->BD5_PREFIX := cPrefixo
	BD5->BD5_NUMTIT := cNumero
	BD5->BD5_TIPTIT := cTipTit

	BD5->(MsUnlock())

	BD6->(DbSetorder(1))
	If BD6->(DbSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))

		If BD6->BD6_TPPF == "1" //Co-Part
			cCodEve := "121"
		Else
			cCodEve := "120"
		Endif
		BD6->(RecLock("BD6",.F.))
		BD6->BD6_PREFIX := cPrefixo
		BD6->BD6_NUMTIT := cNumero
		BD6->BD6_TIPTIT := cTipTit
		BD6->(MsUnlock())
	Endif

	GravaBM1Esp(cCodEve,cCodInt,cCodEmp,cCodCli,cLoja,nValor,cPrefixo,cNumero,;
	BA1->BA1_TIPREG,BA1->BA1_DIGITO,;
	cTipTit,subs(dtos(dDataBase),5,2),subs(dtos(dDataBase),1,4))

	If BD6->BD6_VLRTAD > 0
		cCodEve := "122"
		nValor  := BD6->BD6_VLRTAD
		GravaBM1Esp(cCodEve,cCodInt,cCodEmp,cCodCli,cLoja,nValor,cPrefixo,cNumero,;
		BA1->BA1_TIPREG,BA1->BA1_DIGITO,;
		cTipTit,subs(dtos(dDataBase),5,2),subs(dtos(dDataBase),1,4))
	Endif

Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaBM1Esp ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaBM1Esp(cCodTip,cCodInt,cCodEmp,cCodCli,cLoja,nValor,cPrefixo,cNumero,cTipReg,;
                            cDigito,cTipTit,cMes,cAno)
LOCAL cSeq := PLSA625Cd("BM1_SEQ","BM1",1,"BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_ANO+BM1_MES+BM1_TIPREG)",;
                         cCodInt+cCodEmp+ba3->ba3_matric+Space(4)+Space(2)+cTipReg)

BFQ->(DbSetOrder(1))
BFQ->(MsSeek(xFilial("BGQ")+cCodInt+cCodTip))

BM1->(RecLock("BM1",.T.))
BM1->BM1_FILIAL := xFilial("BM1")
BM1->BM1_CODINT := cCodInt
BM1->BM1_CODEMP := cCodEmp
BM1->BM1_MATRIC := BA3->BA3_MATRIC
BM1->BM1_TIPREG := cTipReg
BM1->BM1_DIGITO := cDigito
BM1->BM1_NOMUSR := PLNOMUSR(BM1->BM1_CODINT+BM1->BM1_CODEMP+BM1->BM1_MATRIC+BM1->BM1_TIPREG)
BM1->BM1_SEQ    := cSeq
BM1->BM1_CONEMP := BA1->BA1_CONEMP
BM1->BM1_VERCON := BA1->BA1_VERCON
BM1->BM1_SUBCON := BA1->BA1_SUBCON
BM1->BM1_VERSUB := BA1->BA1_VERSUB
BM1->BM1_ANO    := cAno
BM1->BM1_MES    := cMes
BM1->BM1_TIPO   := BFQ->BFQ_DEBCRE
BM1->BM1_VALOR  := nValor
BM1->BM1_CODTIP := BFQ->(BFQ_PROPRI+BFQ_CODLAN)
BM1->BM1_DESTIP := BFQ->BFQ_DESCRI
BM1->BM1_CODEVE := ""
BM1->BM1_DESEVE := ""
BM1->BM1_ALIAS  := ""
BM1->BM1_ORIGEM := ""
BM1->BM1_BASEIR := 0
BM1->BM1_MATUSU := BM1->BM1_CODINT+BM1->BM1_CODEMP+BM1->BM1_MATRIC+BM1->BM1_TIPREG
BM1->BM1_PLNUCO := ""
BM1->BM1_LTOTAL := "1"
BM1->BM1_SEXO   := BA1->BA1_SEXO
BM1->BM1_GRAUPA := BA1->BA1_GRAUPA
BM1->BM1_CODFAI := ""
BM1->BM1_NIVFAI := ""
BM1->BM1_TIPUSU := BA3->BA3_TIPOUS
BM1->BM1_CARGO  := STR0063 //"COMPRA DE PROCEDIMENTOS PAGO NO ATO"
BM1->BM1_PREFIX := cPrefixo
BM1->BM1_NUMTIT := cNumero
BM1->BM1_TIPTIT := cTipTit
BM1->BM1_NIVCOB := "7"
BM1->BM1_INTERC := "0"
BM1->BM1_NUMPAR := "001"
BM1->(MsUnLock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSTOTPEG  ³ Autor ³ Angelo/Tulio        ³ Data ³ 22.11.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Totaliza a Pegs os campos de valores de proced, mat, med et³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSTOTPEG(nRecno)
LOCAL nOrdBCI := BCI->(IndexOrd())
LOCAL nRecBD7 := BD7->(Recno())
LOCAL nOrdBD7 := BD7->(IndexOrd())

LOCAL cCodOpe
LOCAL cCodLDP
LOCAL cCodPEG
LOCAL lRest   := .F.
LOCAL cFasePeg
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente posiciona no PEG se nao estiver posicinado...                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRecno <> BCI->(Recno())
   BCI->(DbGoTo(nRecno))
   lRest := .T.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totaliza valores ...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodOpe := BCI->BCI_CODOPE
cCodLDP := BCI->BCI_CODLDP
cCodPEG := BCI->BCI_CODPEG
cFasePeg:= BCI->BCI_FASE
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nova implementacao... agora iremos mudar a fase da peg automaticamente   ³
//³ de acordo com as suas respectivas guias ficarem prontas ou em digitacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SIX->(DbSetOrder(1))
If SIX->(MsSeek("BD73")) //indice criado apos versao de sxs, tratar existencia
   BD7->(DbSetOrder(3))
   If ! BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+"1"))
      cFasePeg := "1"
   Else
      If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+"11")) .Or. ;
         BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+"12"))
         cFasePeg := "1" //fase deve ser digitacao por existem guias em digitacao ou
                         //em conferencia
      Else
         cFasePeg := "3" //fase deve estar pronto porque nao existem guias nem em dig.
                         //nem como prontas
      Endif
  Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja necessario restaura posicao...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRest
   BCI->(DbSetOrder(nOrdBCI))
   BCI->(DbGoTo(nRecno))
Endif

BD7->(DbSetOrder(nOrdBD7))
BD7->(DbGoTo(nRecBD7))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSUSRCC   ³ Autor ³ Tulio Cesar         ³ Data ³ 09.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o centro de custo do usuario...                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSUSRCC(cMatricUsr)
LOCAL nOrdBA1 := BA1->(IndexOrd())
LOCAL nRecBA1 := BA1->(Recno())
LOCAL nOrdBA3 := BA3->(IndexOrd())
LOCAL nRecBA3 := BA3->(Recno())
LOCAL nOrdBI3 := BI3->(IndexOrd())
LOCAL nRecBI3 := BI3->(Recno())
LOCAL nOrdBT6 := BT6->(IndexOrd())
LOCAL nRecBT6 := BT6->(Recno())
LOCAL cCC     := ""
LOCAL bRest   := { || BA1->(DbSetorder(nOrdBA1)), BA1->(DbGoTo(nRecBA1)) ,;
                      BA3->(DbSetorder(nOrdBA3)), BA3->(DbGoTo(nRecBA3)) ,;
                      BI3->(DbSetorder(nOrdBI3)), BI3->(DbGoTo(nRecBI3)) ,;
                      BT6->(DbSetorder(nOrdBT6)), BT6->(DbGoTo(nRecBT6)) }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no usuario e familia...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
If BA1->(MsSeek(xFilial("BA1")+cMatricUsr))
   BA3->(DbSetorder(1))
   If BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se for PF pega do produto e se for PJ pega do subcontrato x produto...   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If BA3->BA3_TIPOUS == "1"
         BI3->(DbSetOrder(1))
         If BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODPLA+BA3_VERSAO)))
            cCC := BI3->BI3_CC
         Endif
      Else
         BT6->(DbSetOrder(1))
         If BT6->(MsSeek(xFilial("BT6")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+;
                                               BA1_VERSUB)+BA3->(BA3_CODPLA+BA3_VERSAO)))
            cCC := BT6->BT6_CC
         Endif
      Endif
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cCC)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSALIASEX ³ Autor ³ Tulio Cesar         ³ Data ³ 12.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna se um alias ja existe ou nao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSALIASEX(cAlias)
LOCAL lRet		:= .F.
LOCAL nRecno    := Recno()
LOCAL nRegSX3 	:= SX3->(Recno())
LOCAL nOrdSX3 	:= SX3->(IndexOrd())
LOCAL cOldAlias := Alias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe o alias no sx3										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(1) )
lRet := SX3->( dBSeek(cAlias) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Volta para posicao original												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(nOrdSX3) )
SX3->( dbGoto(nRegSX3) )

If ! Empty(cOldAlias)
   DbSelectArea(cOldAlias)
   DbGoTo(nRecno)
Endif

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSPACINT  ³ Autor ³ Tulio Cesar         ³ Data ³ 16.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna se um paciente estava internado em uma data.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSPACINT(cMatricUsr, dData, lTratRecNas, lSadtInt, lIncDt, cHora) //17-11
LOCAL cSQL	:= ""
LOCAL cCodOpe	:= Subs(cMatricUsr,1,4)
LOCAL cCodEmp := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
LOCAL cMatric := Subs(cMatricUsr,atMatric[1],atMatric[2])
LOCAL cTipReg := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
LOCAL lRet	:= .F.
Local aArea   := GetArea()
Local aDadInt := {}
Local cTipGui := ""
Local cHorPro	:= ""

Default lSadtInt    := .F.
Default lTratRecNas:= .F.   // Trata recem nascido
Default lIncDt		:= .F.
Default cHora       := TIME() //17-11

cSQL := "SELECT * FROM "+RetSQLName("BE4")+" WHERE "
cSQL += "BE4_FILIAL = '"+xFilial("BE4")+"' AND "
cSQL += "BE4_OPEUSR = '"+cCodOpe+"' AND "
cSQL += "BE4_CODEMP = '"+cCodEmp+"' AND "
cSQL += "BE4_MATRIC = '"+cMatric+"' AND "
cSQL += "BE4_TIPREG = '"+cTipReg+"' AND "
If lTratRecNas
	cSQL += "BE4_ATERNA = '1' AND "
Endif

//Caso for informada, a consulta deve considerar a Hora
If !EMPTY(cHora)
	cHora := SUBSTR( STRTRAN(cHora,":",""),1,4)
EndIf

If lSadtInt
	cSQL += " (BE4_DATPRO <= '"+dtos(dData)+"'"
	cSQL += " AND BE4_DTALTA >= '" + dtos(dData) + "'" 
	cSQL += " AND BE4_HRALTA >= '" + cHora + "') "
	cSQL += " AND BE4_DATPRO <= '"+dtos(dData)+"' AND "
Else
	cSQL += " ( ( BE4_DATPRO <= '"+dtos(dData)+"' AND BE4_DTALTA >= '"+dtos(dData)+"' AND BE4_HRALTA >= '" + cHora + "') "
	cSQL += " OR ( BE4_DATPRO <> '' AND BE4_DATPRO <= '"+dtos(dData)+"' AND BE4_DTALTA = '' ) ) AND "
EndIf

//Desconsidera guias canceladas.
cSQL += "BE4_CANCEL <> '1' AND "
cSQL += "BE4_SITUAC <> '2' AND "

cSQL += "D_E_L_E_T_ = ''"

PLSQuery(cSQL,"PLSPACINT")

If lSadtInt .And. !PLSPACINT->(Eof())
	
	While !PLSPACINT->(Eof())
		
		If Empty(PLSPACINT->BE4_GUIINT)
			cTipGui := '03' //Internação
		Else
			cTipGui := '05' //Resumo
		EndIf
		
		aadd(aDadInt,{PLSPACINT->BE4_OPEUSR,PLSPACINT->BE4_CODEMP,PLSPACINT->BE4_MATRIC,PLSPACINT->BE4_TIPREG,PLSPACINT->BE4_DIGITO, PLSPACINT->BE4_DATPRO,PLSPACINT->BE4_DTALTA, PLSPACINT->BE4_HRALTA, PLSPACINT->BE4_TIPALT,cTipGui, PLSPACINT->BE4_HORPRO})
		
		PLSPACINT->(dbSkip())
  	EndDo
  	
ElseIf PLSPACINT->(Eof())
   lRet := .F.
Else
	If lIncDt
		
		While !PLSPACINT->(Eof())
			//Caso for a mesma iternacao e nao existir prorrogacao, permite alterar a data.
			If !Empty(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT))
				
				nHorPro := Val(SubStr(StrTran(PLSPACINT->BE4_HORPRO,":",""),1,4))
				
				If BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT) <> PLSPACINT->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
                
   lRet := .T.
					Exit
				ElseIf (Date() <= PLSPACINT->BE4_DATPRO .And. nHorPro <= Val(SubStr(StrTran(Time(),":",""),1,4))) .Or. Date() > PLSPACINT->BE4_DATPRO
				
					lRet := .T.
					Exit
				EndIf
				
				BQV->( DbSetOrder(1) )//BQV_FILIAL + BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN
				
				If BQV->( MsSeek(xFilial("BQV")+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)) )
					lRet := .T.
					Exit
				EndIf
			Else
				lRet := .T.
			EndIf		
			
			PLSPACINT->(dbSkip())
		EndDo
	Else
		lRet := .T.
	EndIf
Endif

PLSPACINT->(DbCloseArea())
RestArea(aArea)

If lSadtInt
	Return(aDadInt)
Else
	Return(lRet)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVLDDAT  ³ Autor ³ Eduardo Motta       ³ Data ³ 18.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna .F. caso a DATA/HORA final seja maior que a inicial³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSVLDDAT(dData1,cHora1,dData2,cHora2)
Local lRet := .T.

If dData2 < dData1 .and. !Empty(dData2)
   lRet := .F.
ElseIf dData2 == dData1
   If cHora2 < cHora1
      lRet := .F.
   EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVLDMES  ³ Autor ³ Eduardo Motta       ³ Data ³ 18.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se o mes digitado esta entre 01 e 12                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsVldMes()
Local lRet := .T.
Local xMes := &(ReadVar())

If ValType(xMes) == "C"
   xMes := Val(xMes)
EndIf

If ValType(xMes) # "N"   // para o sistema nao cair
   Return .T.
EndIf

If ! (xMes >= 1 .and. xMes <= 12)
   lRet := .F.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGETUSR  ³ Autor ³ Tulio Cesar         ³ Data ³ 08.01.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o conteudo padrao do aDadUsr                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGETUsr()
Return(aDadUsr)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGETRDA  ³ Autor ³ Tulio Cesar         ³ Data ³ 08.01.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o conteudo padrao do aDadRda                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGETRDA()
Return(aDadRda)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSCLORDA  ³ Autor ³ Alexander           ³ Data ³ 25.09.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz a matriz apontar para outro enderece de memoria		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCLORDA(aRda)
aDadRda := NIL
aDadRda := aRda
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsPutRda   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSPUTRDA(nIndice,uDado)
aDadRda[nIndice] := uDado
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsChkNiv   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCHKNIV(lFor)
LOCAL bIF    := { || (cNivel >= SX3->X3_NIVEL) .And. (X3Uso(SX3->X3_USADO)) }
LOCAL bBlock := { || ( lFor .And. Eval(bIF) ) .Or. ( SX3->X3_PROPRI == "U" .And. Eval(bIF) ) }
Return(Eval(bBlock))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsChkNi2   ºAutor  ³Fernando Separovicº Data ³  30/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCHKNI2(lFor)
LOCAL bIF    := { || (cNivel >= SX3->X3_NIVEL) .And. (X3Uso(SX3->X3_USADO)) }
LOCAL bBlock := { || ( lFor .And. Eval(bIF) ) }
Return(Eval(bBlock))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsFeriado  ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSFeriado(dData, lFerMun, cCodRDA, cCodLoc)
LOCAL aFeriados := RetFeriados()
LOCAL nPos
LOCAL lRet
DEFAULT lFerMun := .F.

nPos := Ascan(aFeriados,dtos(dData))
lRet := (nPos > 0)

IF (lFerMun .AND. !lRet )  //Se lret for falso, não encontrou feriado nacional e agora vai partir para o municipal)
	lRet := PlsDcLocl(cCodRDA, cCodLoc, dData)	
ENDIF

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsMGFL     ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSMGFL(lLogico)
LOCAL I
For I:=1 To FCount()
    M->&(Eval({|nCPO| Field(nCPO)},I)):=If(lLogico,CriaVar(Eval({|nCPO| Field(nCPO)},I),.T.),FieldGet(I))
Next
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsBusInd   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSBUSIND(cCodInd,cAno,cMes)
LOCAL nInd    := 0
DEFAULT cAno  := ""
DEFAULT cMes  := ""

If Empty(cAno) .And. Empty(cMes)
   cAno  := subs(dtos(dDataBase),1,4)
   cMes := subs(dtos(dDataBase),5,2)
Endif

AAE->(DbSetOrder(1))
If AAE->(MsSeek(xFilial("AAE")+cCodInd+AllTrim(cAno+cMes)))
	While ! AAE->(Eof()) .And. AAE->(AAE_FILIAL+AAE_CODIND+Subs(dtos(AAE_DATA),1,IIf(!Empty(cMes),6,4))) == xFilial("AAE")+cCodInd+AllTrim(cAno+cMes)
		AAE->(DbSkip())
	Enddo
	AAE->(DbSkip(-1))
	nInd := AAE->AAE_INDICE
	// Se o indice for Negativo, converto a variavel de rotorno.
	If AAE->AAE_SINAL == '2' .and. nInd > 0
		nInd := (nInd * -1)
	Endif
Endif

Return(nInd)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSBRWGEN  ³ Autor ³ Tulio Cesar         ³ Data ³ 29.04.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibe um browse generico dentro de uma oDlg generica...    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSBRWGEN(aDados,aCabec,oDlg,oCritica,nPosLI,nPosCI,nPosCF,nPosLF)
LOCAL nFor
LOCAL bBlock
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o browse...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCritica := TcBrowse():New( nPosLI,nPosCI,nPosCF,nPosLF,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )

For nFor := 1 To Len(aCabec)

     bBlock := "{ || aDados[oCritica:nAt, "+Str(nFor,4)+"] }"
     bBlock := &bBlock
     oCritica:AddColumn(TcColumn():New(aCabec[nFor,1],bBlock,;
                    aCabec[nFor,2],nil,nil,nil,aCabec[nFor,3],.F.,.F.,nil,nil,nil,.F.,nil))

Next
oCritica:SetArray(aDados)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º PlsVldPerg º Autor º Eduardo Motta      º Data º 20/05/04 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º   Verifica as perguntas, incluindo-as caso nao existam                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º PlsVldPerg( aRegs, aNewSx1Stru )                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                                           º±±
±±º         01 º  aRegs       - Array com cada linha contendo uma pergunta º±±
±±º         02 º  aNewSx1Stru - Caso MUDE O SX1 DEPOIS DA 6.09             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º pls                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º - O 2o  parametro, aNewSx1Stru, SOMENTE deve ser passado  º±±
±±º            º caso ocorra uma MUDANCA DE ESTRUTURA no SX1 DEPOIS DA 6.09º±±
±±º            º , pois o DEFAULT para este parametro JAH EH a Estrutura doº±±
±±º            º da versao 6.09.                                           º±±
±±º            º - Abaixo a Estrutra UTILIZADA, que EH O DA VERSAO 6.09 :  º±±
±±º            º                                                           º±±
±±º Posicao 01 º  cAlias     - Alias                                       º±±
±±º         02 º 	Sequencia da Pergunta,;	 // X1_ORDEM                   º±±
±±º         03 º 	Titulo Perg. Padrao	,;	 // X1_PERGUNT                 º±±
±±º         04 º 	Titulo Perg. Espanhol,;	 // X1_PERSPA                  º±±
±±º         05 º 	Titulo Perg. Ingles	,;	 // X1_PERENG                  º±±
±±º         06 º 	Variavel					,;	 // X1_VARIAVL         º±±
±±º         07 º 	Tipo						,;	 // X1_TIPO            º±±
±±º         08 º 	Tamanho					,;	 // X1_TAMANHO             º±±
±±º         09 º 	Decimais					,;	 // X1_DECIMAL         º±±
±±º         10 º 	Opcao Pre Selecionada,;	 // X1_PRESEL                  º±±
±±º         11 º 	Tipo da Pergunta		,;	 // X1_GSC                 º±±
±±º         12 º 	Validacao				,;	 // X1_VALID               º±±
±±º         13 º 	Nome Var  1	      	,;	 // X1_VAR01                   º±±
±±º         14 º 	Definicao 1	Padrao	,;	 // X1_DEF01                   º±±
±±º         15 º 	Definicao 1 Espanhol	,;	 // X1_DEFSPA1             º±±
±±º         16 º 	Definicao 1 Ingles 	,;	 // X1_DEFENG1                 º±±
±±º         17 º 	Conteudo  1				,;	 // X1_CNT01               º±±
±±º         18 º 	Nome Var  2       	,;	 // X1_VAR02                   º±±
±±º         19 º 	Definicao 2	Padrao	,;	 // X1_DEF02                   º±±
±±º         20 º 	Definicao 2 Espanhol	,;	 // X1_DEFSPA2             º±±
±±º         21 º 	Definicao 2 Ingles 	,;	 // X1_DEFENG2                 º±±
±±º         22 º 	Conteudo  2				,;	 // X1_CNT02               º±±
±±º         23 º 	Nome Var  3       	,;	 // X1_VAR03                   º±±
±±º         24 º 	Definicao 3	Padrao	,;	 // X1_DEF03                   º±±
±±º         25 º 	Definicao 3 Espanhol	,;	 // X1_DEFSPA3             º±±
±±º         26 º 	Definicao 3 Ingles 	,;	 // X1_DEFENG3                 º±±
±±º         27 º 	Conteudo  3				,;	 // X1_CNT03               º±±
±±º         28 º 	Nome Var  4       	,;	 // X1_VAR04                   º±±
±±º         29 º 	Definicao 4	Padrao	,;	 // X1_DEF04                   º±±
±±º         30 º	Definicao 4 Espanhol	,;	 // X1_DEFSPA4             º±±
±±º         31 º 	Definicao 4 Ingles 	,;	 // X1_DEFENG4                 º±±
±±º         32 º 	Conteudo  4				,;	 // X1_CNT05               º±±
±±º         33 º 	Nome Var  5       	,;	 // X1_VAR05                   º±±
±±º         34 º 	Definicao 5	Padrao	,;	 // X1_DEF05                   º±±
±±º         35 º 	Definicao 5 Espanhol	,;	 // X1_DEFSPA5             º±±
±±º         36 º 	Definicao 5 Ingles 	,;	 // X1_DEFENG5                 º±±
±±º         37 º 	Conteudo  5				,;	 // X1_CNT05               º±±
±±º         38 º 	Consulta F3				,;	 // X1_F3                  º±±
±±º         39 º 	Grupo SXG   			,;  // X1_GRPS                 º±±
±±º         40 º 	Pequena Y Media Empr. }  // X1_PYME                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º   Nava     º22/10/01ºxxxxxxº Clientes com SX1 em Ordem DIFERENTE       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION PlsVldPerg( aRegs, aNewSx1Stru )
LOCAL aArea		:= GetArea()
LOCAL nFCount	:= SX1->( Fcount() )
LOCAL nARegs	:= Len( aRegs )
LOCAL aSx1Stru := SX1->( DbStruct() )
LOCAL nI
LOCAL nPos
LOCAL cSx1Field
LOCAL nTamPerg := aSx1Stru[1,3]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do SX1 da Versao 6.09³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aNewSx1Stru := { 	;
							  		'X1_GRUPO  ', ;
							  		'X1_ORDEM  ', ;
							  		'X1_PERGUNT', ;
							  		'X1_PERSPA ', ;
							  		'X1_PERENG ', ;
							  		'X1_VARIAVL', ;
							  		'X1_TIPO   ', ;
							  		'X1_TAMANHO', ;
							  		'X1_DECIMAL', ;
							  		'X1_PRESEL ', ;
							  		'X1_GSC    ', ;
							  		'X1_VALID  ', ;
							  		'X1_VAR01  ', ;
							  		'X1_DEF01  ', ;
							  		'X1_DEFSPA1', ;
							  		'X1_DEFENG1', ;
							  		'X1_CNT01  ', ;
							  		'X1_VAR02  ', ;
							  		'X1_DEF02  ', ;
							  		'X1_DEFSPA2', ;
							  		'X1_DEFENG2', ;
							  		'X1_CNT02  ', ;
							  		'X1_VAR03  ', ;
							  		'X1_DEF03  ', ;
							  		'X1_DEFSPA3', ;
							  		'X1_DEFENG3', ;
							  		'X1_CNT03  ', ;
							  		'X1_VAR04  ', ;
							  		'X1_DEF04  ', ;
							  		'X1_DEFSPA4', ;
							  		'X1_DEFENG4', ;
							  		'X1_CNT04  ', ;
							  		'X1_VAR05  ', ;
							  		'X1_DEF05  ', ;
							  		'X1_DEFSPA5', ;
							  		'X1_DEFENG5', ;
							  		'X1_CNT05  ', ;
							  		'X1_F3     ', ;
							  		'X1_PYME   ', ;
							  		'X1_GRPSXG '  ;
						  		}

SX1->(dbSetOrder(1))

FOR nI := 1 TO nARegs
    aRegs[nI][1] := aRegs[nI][1] + space(nTamPerg - len(aRegs[nI][1]))
	IF !SX1->(MsSeek(aRegs[nI][1]+aRegs[nI][2]))
		RecLock('SX1',.T.)
		Aeval( aNewSx1Stru, { |cField, nJ| cSx1Field := cField, ;
														IF( ( nPos := Ascan( aSx1Stru, { |aField| aField[1] == ;
																Rtrim( cSx1Field ) } ) ) > 0 , ;
																If(Len(aRegs[nI])>=nJ,FieldPut( nPos, aRegs[nI][nJ] ),Nil), NIL ) } )
		MsUnlock()
	ENDIF
NEXT nI

RestArea( aArea )

RETURN NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSRETRC   ³ Autor ³ Tulio Cesar         ³ Data ³ 29.04.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a receita e despesa...                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
cTipo    == "0" - Operadora
            "1" - Operadora + Grupo Empresa
            "2" - Operadora + Grupo Empresa + Numero do Contrato + Versao
            "3" - Operadora + Grupo Empresa + Numero do Contrato + Versao + SubContrato + Versao
            "4" - Operadora + Grupo Empresa + Familia
            "5" - Operadora + Grupo Empresa + Familia + Usuario
*/
Function PLSRETRC(cTipo,cMes,cAno,cCodOpe,cCodEmp,cNumCon,cVerCon,cSubCon,cVerSub,cMatric,cTipReg)
LOCAL nReceita := 0
LOCAL nCusto   := 0
LOCAL cMacro

If     cTipo == "0"
       BX9->(DbSetOrder(1))
       BX9->(MsSeek(xFilial("BX9")+"0"+cAno+cCodOpe))
ElseIf cTipo == "1"
       BX9->(DbSetOrder(2))
       BX9->(MsSeek(xFilial("BX9")+"1"+cAno+cCodOpe+cCodEmp))
ElseIf cTipo == "2"
       BX9->(DbSetOrder(3))
       BX9->(MsSeek(xFilial("BX9")+"2"+cAno+cCodOpe+cCodEmp+cNumCon+cVerCon))
ElseIf cTipo == "3"
       BX9->(DbSetOrder(4))
       BX9->(MsSeek(xFilial("BX9")+"3"+cAno+cCodOpe+cCodEmp+cNumCon+cVerCon+cSubCon+cVerSub))
ElseIf cTipo == "4"
       BX9->(DbSetOrder(5))
       BX9->(MsSeek(xFilial("BX9")+"4"+cAno+cCodOpe+cCodEmp+cMatric))
ElseIf cTipo == "5"
       BX9->(DbSetOrder(6))
       BX9->(MsSeek(xFilial("BX9")+"5"+cAno+cCodOpe+cCodEmp+cMatric+cTipReg))
Endif

If BX9->(Found())
   nCusto   := &("BX9->BX9_VRC"+PLSBusMeses(cMes))
   nReceita := &("BX9->BX9_VRR"+PLSBusMeses(cMes))
Endif

Return({nCusto,nReceita})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSBusMeses ³ Autor ³ Tulio Cesar         ³ Data ³ 29.05.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Devolve a descricao do mes de acordo com o mes(numero)     ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBusMeses(cMes)
LOCAL aParseMeses := { {"JAN","01"},{"FEV","02"},{"MAR","03"},{"ABR","04"},{"MAI","05"},{"JUN","06"},;
                       {"JUL","07"},{"AGO","08"},{"SET","09"},{"OUT","10"},{"NOV","11"},{"DEZ","12"} }
LOCAL nPos
LOCAL cRet := ""

nPos := Ascan(aParseMeses,{ |x| x[2] == cMes})

If nPos > 0
   cRet := aParseMeses[nPos,1]
Endif

Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PLSAJUARQ ³ Autor ³ Alexander Santos      ³ Data ³ 03/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste no arquivo de incluido database e a thread 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSAJUARQ(cName)
LOCAL cFileLog := ""
DEFAULT cName := "REGLOG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta o arquivo com a database e a thread								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFileLog := cName+DtoS(Date())+AllTrim(Str(THREADID()))+"_"+ALLTRIM(GetComputerName())+".log"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return cFileLog
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PLsLogFil ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava um log generico                             		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsLogFil(cLogErro,cLog,lBuffer,lAjArq,lQLinha,cDirMod,lCDir)
LOCAL nHdlLog	:= 0
LOCAL nPos      := 0
LOCAL nI        := 0
LOCAL cStrGrv   := ""
LOCAL cDesLog	:= ""
LOCAL cArqlog 	:= PLSMUDSIS( cLog )
LOCAL lMudDir   := Iif( At( PLSMUDSIS("\"),PLSMUDSIS(cLog) ) > 0 ,.F.,.T.)
LOCAL cDate		:= DtoS(Date())+"\"
DEFAULT lBuffer := .F.
DEFAULT lAjArq 	:= .F.
DEFAULT lQLinha := .T.
DEFAULT cDirMod	:= PLSMUDSIS( "\logpls\" )
DEFAULT lCDir	:= .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se permitir incluir data no diretorio
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !lCDir
	cDate := ""
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao existe o diretorio de log's do modulo cria						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExistDir(cDirMod+cDate)
	If !ExistDir(cDirMod)
		If MakeDir( cDirMod ) <> 0
			cONout("Impossivel criar diretorio ["+cDirMod+"]")
			cDirMod := ""
		EndIf
	EndIf
	If !Empty(cDirMod)
		cDirMod := PLSMUDSIS( cDirMod+cDate )
		If MakeDir( cDirMod ) <> 0
			cONout("Impossivel criar diretorio ["+cDirMod+"]")
			cDirMod := ""
		EndIf
	EndIf
else
	cDirMod := PLSMUDSIS( cDirMod+cDate )
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Ajusta nome do arquivo de log
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lAjArq
	cArqlog := PLSMUDSIS( PLSAJUARQ( cArqlog ) )
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Nome do arquivo mais diretorio
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lMudDir
	cArqlog := PLSMUDSIS( cDirMod+cLog )
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Gravacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nPos := aScan(aBuffer,{|x| allTrim(upper(x[1])) == allTrim(upper(cLog))})

if lBuffer
   if nPos > 0
      if len(aBuffer[nPos,2]) > 1000
         lBuffer := .F.
      endIf
   endIf
endIf

if !lBuffer

   if nPos > 0

      cDesLog := ""

      for nI := 1 to len(aBuffer[nPos,2])

        if lQLinha
	         cDesLog += aBuffer[nPos,2,nI]+chr(13)+chr(10)
	     else
	         cDesLog += aBuffer[nPos,2,nI]
	     endIf

   		  //verificar se a string esta maior que 1mb
   	 	  if len(cDesLog) > 1000000

		      if !file(cArqLog)
			       if (nHdlLog := fCreate(cArqlog,0)) == -1
					   cONout("Impossivel criar arquivo ["+cArqlog+"]")
					   return
				   endIf
			   else
				   if (nHdlLog := fOpen(cArqlog,2)) == -1
					   cONout("Impossivel abrir arquivo ["+cArqlog+"]")
					   return
				   endIf
			   endIf

			   fSeek(nHdlLog,0,2)

				fWrite(nHdlLog,cDesLog)

			   fClose(nHdlLog)

   		  		cDesLog := ''
   		  endIf

      next

      cLogErro 		  	:= cDesLog + cLogErro
      aBuffer[nPos,2]	:= {}
   endIf

   if !File(cArqLog)
       if (nHdlLog := fCreate(cArqlog,0)) == -1
		   cONout("Impossivel criar arquivo ["+cArqlog+"]")
		   return
	   endIf
   else
	   if (nHdlLog := fOpen(cArqlog,2)) == -1
		   cONout("Impossivel abrir arquivo ["+cArqlog+"]")
		   return
	   endIf
   endIf

   fSeek(nHdlLog,0,2)

   if lQLinha
	   fWrite(nHdlLog, cLogErro + chr(13) + chr(10))
   else
	   fWrite(nHdlLog,cLogErro)
   endIf

   fClose(nHdlLog)
else
   if nPos > 0
      aadd(aBuffer[nPos,2],cLogErro)
   else
      aadd(aBuffer,{cLog,{cLogErro}})
   endIf
endIf

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsMPre     ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSMPRE()
Local lOk := .F.

lOk := M->BAU_TIPPRE=GetNewPar("MV_PLSTPIN","OPE")
If ! lOk
	M->BAU_CODOPE := Space(Len(M->BAU_CODOPE))
Endif

Return(lOk)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A260PutGenºAutor  ³Geraldo Felix Juniorº Data ³  05/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alimente array generico, utilizado para armazenar informa- º±±
±±º          ³coes de campos de alias em Getdados para utilizacoes futurasº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A260PutGen(cCampo, xConteudo)
LOCAL nPosGen := 0

If ( nPosGen := Ascan(aDadGen, {|x| x[1] == cCampo}) ) == 0
	Aadd( aDadGen, {cCampo, xConteudo} )
Else
	aDadGen[nPosGen][2] := xConteudo
Endif

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A260GetGenºAutor  ³Geraldo Felix Juniorº Data ³  05/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna dado do array generico de acondo com o campo       º±±
±±º          ³informado como parametro...                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A260GetGen(cCampo)
LOCAL nPosGen := 0

If ( nPosGen := Ascan(aDadGen, {|x| x[1] == cCampo}) ) == 0
	Final(STR0064) //"Uso incorreto da funcao A260GetGen"
Else
	xReturn := aDadGen[nPosGen][2]
Endif

Return(xReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsIsCon    ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSISCON(cCodPad,cCodPro,lInterc)
Local aConsultas 	:= {AllTrim(GetNewPar("MV_PLSCDCO",""))}
Local aRet			:=	{}
Local nFor			:=	0
Local nPos			:=	0
Local aArea 		:= GetArea()
Local aAreaBR8		:= BR8->(GetArea())
Default cCodPad	:=	""
Default cCodPro	:=	""
Default lInterc :=  .F.

If ExistBlock("PLSISCON")
   aRet := ExecBlock("PLSISCON",.F.,.F.)
   For nFor := 1 To Len(aRet)
       AaDd(aConsultas,aRet[nFor])
   Next nFor
Endif

BR8->(dbSetOrder(1))
If	BR8->(DbSeek(xFilial("BR8")+cCodPad+cCodPro)) .And. BR8->BR8_TPCONS $ GetNewPar("MV_PLSTPCO","1,2")
	AaDd(aConsultas,AllTrim(BR8->BR8_CODPAD+BR8->BR8_CODPSA))
EndIf

If !Empty(cCodPad) .And. !Empty(cCodPro)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Segundo o manual de intercambio, para verificao de periodicidade na      ³
	//³ solicitacao, sera considerado somente a consulta 10101012                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lInterc .Or. (lInterc .And. Alltrim(cCodPro) $ GetNewPar("MV_PTCELET","10101012"))
		nPos := Ascan(aConsultas,AllTrim(cCodPad)+AllTrim(cCodPro))
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaBR8)

Return(nPos>0)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsRqCon    ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRQCon(cCodPad,cCodPro)
LOCAL aConsultas := {AllTrim(GetNewPar("MV_PLSCDCO",""))}
LOCAL cRet1      := cCodPad+" IN ("
LOCAL cRet2      := cCodPro+" IN ("
LOCAL nFor

If ExistBlock("PLSISCON")
   aRet := ExecBlock("PLSISCON",.F.,.F.)
   For nFor := 1 To Len(aRet)
       aadd(aConsultas,aRet[nFor])
   Next
Endif

For nFor := 1 To Len(aConsultas)
    cRet1 += "'"+Subs(aConsultas[nFor],1,2)+"',"
    cRet2 += "'"+AllTrim(Subs(aConsultas[nFor],3,16))+"',"
Next

cRet1 := Subs(cRet1,1,Len(cRet1)-1)+")"
cRet2 := Subs(cRet2,1,Len(cRet2)-1)+")"

Return({cRet1,cRet2})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsRtCdCed  ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRTCDCED(cCodOpe,cCodCri,nRet)
LOCAL cRet
DEFAULT nRet := 1

If     nRet == 1
       BCT->(DbSetOrder(3))
       BCT->(MsSeek(xFilial()+cCodOpe+AllTrim(cCodCri)))
ElseIf nRet == 2
       BCT->(DbSetOrder(1))
       BCT->(MsSeek(xFilial()+cCodOpe+AllTrim(cCodCri)))
ElseIf nRet == 3 .Or. nRet == 4  .Or. nRet == 5
       SIX->(DbSetOrder(1))
       If SIX->(MsSeek("BCT4"))
          BCT->(DbSetOrder(4))
          BCT->(MsSeek(xFilial()+cCodOpe+AllTrim(cCodCri)))
       Else
          BCT->(DbSetOrder(3))
          BCT->(MsSeek(xFilial()+cCodOpe+AllTrim(cCodCri)))
       Endif
Endif

If     nRet == 1 .Or. nRet == 3
       cRet := IF(BCT->(Found()), BCT->BCT_DESCRI, cCodCri+" - "+PadR(STR0065,20) ) //"VERIFICAR TABELA EDI"
ElseIf nRet == 2
       cRet := IF(BCT->(Found()), BCT->BCT_CODEDI,"000" )
ElseIf nRet == 4
       cRet := IF(BCT->(Found()), BCT->(BCT_PROPRI+BCT_CODGLO),"000" )
ElseIf nRet == 5                                 
	   		
       cRet := IF(BCT->(Found()), Posicione("SX5",1,xFilial("SX5")+"CM"+BCT->BCT_CODED2,"X5_DESCRI"),"" )
Endif

Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSVLDNIV ºAutor  ³Geraldo Felix Juniorº Data ³  16/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a troca do nivel de cobranca...                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSVLDNIV()
LOCAL cVar  := ReadVar()
LOCAL lRet	:= .T.
LOCAL cSql	:= ''
LOCAL cSql2	:= ''
Local aArea := GetArea()
// Somente para auteracao...
If !Altera
	Return(.T.)
Endif

cSql := "Select Count(R_E_C_N_O_) NBSQ From "+RetSqlName("BSQ")+" Where "
cSql2:= "Select BSQ_NUMCOB From "+RetSqlName("BSQ")+" Where "

If cVar == "M->BG9_COBNIB"
	cWhere := "BSQ_CODINT = '"+BG9->BG9_CODINT+"' 	AND "
	cWhere += "BSQ_CODEMP = '"+BG9->BG9_CODIGO+"' 	AND "
	cWhere += "BSQ_COBNIV = '1' 					AND "
	cWhere += "D_E_L_E_T_ = '' "

Elseif cVar == "M->BT5_COBNIV"
	If M->BT5_COBNIV <> '0'
		Return(.T.)
	Endif
	cWhere := "BSQ_CODINT = '"+BT5->BT5_CODINT+"' 	AND "
	cWhere += "BSQ_CODEMP = '"+BT5->BT5_CODIGO+"' 	AND "
	cWhere += "BSQ_CONEMP = '"+BT5->BT5_NUMCON+"'	AND "
	cWhere += "BSQ_VERCON = '"+BT5->BT5_VERSAO+"'	AND "
	cWhere += "BSQ_COBNIV = '2' 					AND "
	cWhere += "D_E_L_E_T_ = '' "

Elseif cVar == "M->BQC_COBNIV"
	If M->BQC_COBNIV <> '0'
		Return(.T.)
	Endif
	cWhere := "BSQ_CODINT+BSQ_CODEMP = '"+BQC->BQC_CODIGO+"' 	AND "
	cWhere += "BSQ_CONEMP = '"+BQC->BQC_NUMCON+"'	AND "
	cWhere += "BSQ_VERCON = '"+BQC->BQC_VERCON+"'	AND "
	cWhere += "BSQ_SUBCON = '"+BQC->BQC_SUBCON+"'	AND "
	cWhere += "BSQ_VERSUB = '"+BQC->BQC_VERSUB+"'	AND "
	cWhere += "BSQ_COBNIV = '3' 					AND "
	cWhere += "D_E_L_E_T_ = '' "

Elseif cVar == "M->BA3_COBNIV"
	If M->BA3_COBNIV <> '0'
		Return(.T.)
	Endif
	If lJuridico						// Variavel definida no cadastro de Familia/usuario.
		cWhere := "BSQ_CODINT = '"+BA3->BA3_CODINT+"'	AND "
		cWhere += "BSQ_CODEMP = '"+BA3->BA3_CODEMP+"' 	AND "
		cWhere += "BSQ_CONEMP = '"+BA3->BA3_NUMCON+"'	AND "
		cWhere += "BSQ_VERCON = '"+BA3->BA3_VERCON+"'	AND "
		cWhere += "BSQ_SUBCON = '"+BA3->BA3_SUBCON+"'	AND "
		cWhere += "BSQ_VERSUB = '"+BA3->Ba3_VERSUB+"'	AND "
		cWhere += "BSQ_MATRIC = '"+BA3->BA3_MATRIC+"'	AND "
		cWhere += "BSQ_COBNIV = '4' 					AND "
		cWhere += "D_E_L_E_T_ = '' "
	Endif
Endif

PlsQuery((cSql+cWhere),"TRBBSQ1")
PlsQuery((cSql2+cWhere),"TRBBSQ2")

If TRBBSQ1->NBSQ <> 0 .And. AllTrim(TRBBSQ2->BSQ_NUMCOB) == ''
	MsgStop(STR0066) //"Existe lancamento de Debito ou Credito em aberto para este nivel de cobranca... Verifique!"
   	lRet := .F.
Endif

TRBBSQ1->( dbCloseArea() )
TRBBSQ2->( dbCloseArea() )
RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETNCB  ³ Autor ³ Tulio Cesar          ³ Data ³ 10.03.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o nivel de cobranca de uma familia.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETNCB(cCodOpe,cCodEmp,cMatric,cOpeOri,lChkFam)
LOCAL aRet    := {.F.}
LOCAL lOK     := .F.
LOCAL cCodCli := ""
LOCAL cLoja   := ""
LOCAL cNivel  := ""
LOCAL nOrdBA0 := BA0->(IndexOrd())
LOCAL nRecBA0 := BA0->(Recno())
LOCAL cAlias  := ""
DEFAULT cOpeOri := PLSINTPAD()
DEFAULT lChkFam := .T.

If Type("M->BA3_TIPOUS") <> "U"
	cAlias := "M"
Else
	cAlias := "BA3"
EndIf

If     &(cAlias+"->BA3_TIPOUS") == "1" //PF
       If &(cAlias+"->BA3_COBNIV") == "1"
          lOK := .T.
       	  If ! Empty(&(cAlias+"->BA3_CODCLI"))
          	cCodCli := &(cAlias+"->BA3_CODCLI")
          	cLoja   := &(cAlias+"->BA3_LOJA")
          	cNivel  := "4" //Familia
          EndIf
       Endif
ElseIf &(cAlias+"->BA3_TIPOUS") == "2" //PJ
      BQC->(dbsetOrder(1))
      BT5->(dbsetOrder(1))
      If     lChkFam .And. &(cAlias+"->BA3_COBNIV") == "1" .And. ! Empty(&(cAlias+"->BA3_CODCLI"))
             cCodCli := &(cAlias+"->BA3_CODCLI")
             cLoja   := &(cAlias+"->BA3_LOJA")
             lOK     := .T.
             cNivel  := "4" //Familia
      ElseIf BQC->(msSeek(xFilial("BQC")+&(cAlias+"->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)"))) .And.;
      		 BQC->BQC_COBNIV == "1" .And.  ! Empty(BQC->BQC_CODCLI)
             cCodCli := BQC->BQC_CODCLI
             cLoja   := BQC->BQC_LOJA
             lOK     := .T.
             cNivel  := "3" //SubContrato
      ElseIf BT5->(MsSeek(xFilial("BT5")+&(cAlias+"->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON)"))) .And.;
             BT5->BT5_COBNIV == "1" .And.  ! Empty(BT5->BT5_CODCLI)
             If BT5->BT5_INTERC == "1" .And. AllTrim(BT5->BT5_TIPOIN) == GetNewPar("MV_PLSCDIE","1")// Eventual
                BA0->(DbSetOrder(1))
                If BA0->(MsSeek(xFilial("BA0")+cOpeOri)) .And. ! Empty(BA0->BA0_CODCLI)
                   cCodCli := BA0->BA0_CODCLI
                   cLoja   := BA0->BA0_LOJA
                   lOK     := .T.
                   cNivel  := "5" //Operadora

                   BA0->(DbSetOrder(nOrdBA0))
                   BA0->(DbGoTo(nRecBA0))
                Endif
             Else
                cCodCli := BT5->BT5_CODCLI
                cLoja   := BT5->BT5_LOJA
                lOK     := .T.
                cNivel  := "2" //Contrato
             Endif
      ElseIf ! Empty(BG9->BG9_CODCLI)
             cCodCli := BG9->BG9_CODCLI
             cLoja   := BG9->BG9_LOJA
             lOK     := .T.
             cNivel  := "1" //Grupo Empresa
      ElseIf &(cAlias+"->BA3_COBNIV") == "1" .And. ! Empty(&(cAlias+"->BA3_CODCLI"))
             cCodCli := &(cAlias+"->BA3_CODCLI")
             cLoja   := &(cAlias+"->BA3_LOJA")
             lOK     := .T.
             cNivel  := "4" //Familia
      Endif
Endif

If  ! Empty(cCodCli)
   SA1->(DbSetOrder(1))
   If SA1->(MsSeek(xFilial("SA1")+cCodCli+cLoja))
      aRet := {lOK,SA1->A1_COD,SA1->A1_LOJA,SA1->A1_NOME,cNivel,SA1->(Recno()),;
      			Iif(!EMPTY(SA1->A1_CEINSS),SA1->A1_CEINSS,SA1->A1_CGC),SA1->A1_INSCR,SA1->A1_END,SA1->A1_BAIRRO,SA1->A1_CEP,SA1->A1_MUN,;
      			SA1->A1_EST,SA1->A1_DDD,SA1->A1_TEL,SA1->A1_FAX}
   Endif
Else
      aRet := {lOK,Space(TamSx3("A1_COD")[1]),Space(TamSx3("A1_LOJA")[1]),Space(TamSx3("A1_NOME")[1]),cNivel,0,;
      			Space(TamSx3("A1_CGC")[1]),Space(TamSx3("A1_INSCR")[1]),Space(TamSx3("A1_END")[1]),Space(TamSx3("A1_BAIRRO")[1]),Space(TamSx3("A1_CEP")[1]),Space(TamSx3("A1_MUN")[1]),;
      			Space(TamSx3("A1_EST")[1]),Space(TamSx3("A1_DDD")[1]),Space(TamSx3("A1_TEL")[1]),Space(TamSx3("A1_FAX")[1])}
Endif

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSPICPRO³ Autor ³ Tulio Cesar           ³ Data ³ 31.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta a picture de acordo com o tipo de tabela.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPICPRO(cCdTbPd,cCodPro)
LOCAL cPicture := "@R "
BR4->(DbSetOrder(1))
BR4->(MsSeek(xFilial("BR4")+cCdTbPd))
While ! BR4->(Eof()) .And. BR4->(BR4_FILIAL+BR4_CODPAD) == xFilial("BR4")+cCdTbPd
    cPicture += Replicate("9",Val(BR4->BR4_DIGITO))+BR4->BR4_SEPARA
	BR4->(DbSkip())
Enddo

Return(TransForm(cCodPro,cPicture))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSVDLOCRD³ Autor ³ Tulio Cesar           ³ Data ³ 13.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao do local de atendimento...                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVDLOCRD(cCodRda,cOpeRda,dData,cCodLoc,cCodPad,cCodPro,aBD6,cCep, cCodPla, cVerPla)
LOCAL cChavePes := ""
LOCAL aCodCri   := {}
LOCAL lFlag     := .F.
LOCAL lFound    := .F.
LOCAL nFor
LOCAL cSQL		  := ""
DEFAULT dData   := dDataBase
DEFAULT cCodLoc := ""
DEFAULT aBD6    := {}
DEFAULT cCep	:= ""
DEFAULT cCodPla := ""
DEFAULT cVerPla := ""

If Empty(dData)
   dData := dDataBase
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento de área de abrangência do plano do beneficiário			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF PLSPOSGLO(PLSINTPAD(),__aCdCri500[1],__aCdCri500[2],"1", "1")

	DbSelectArea("BCZ")

	IF !EMPTY(BCZ->(IndexKey(2)))

		DbSelectArea("BB8")
		DbSetOrder(1)

		if dbSeek(xFilial("BB8")+cCodRda+cOpeRda+cCodLoc)

			If !Empty(cCodPla) .AND. !Empty(cVerPla)
					cSQL := "SELECT BCZ_EST, BCZ_CODMUN  FROM " + RetSQLName("BCZ") + " WHERE BCZ_FILIAL = '" +xFilial("BCZ")
					cSQL += "' AND BCZ_CODIGO = '" + PlsIntPad()+cCodPla + "' AND BCZ_VERSAO = '" + cVerPla + "' AND BCZ_EST = '" + BB8->BB8_EST
					cSQL += "' AND BCZ_CODMUN = '" + BB8->BB8_CODMUN + "' AND D_E_L_E_T_ <> '*' OR "

					cSQL += "BCZ_FILIAL = '" +xFilial("BCZ")
					cSQL += "' AND BCZ_CODIGO = '" + PlsIntPad()+cCodPla + "' AND BCZ_VERSAO = '" + cVerPla + "' AND BCZ_EST = '" + BB8->BB8_EST
					cSQL += "' AND BCZ_CODMUN = '' AND D_E_L_E_T_ <> '*'"

					DbSelectArea("BCZ")
					DbSetOrder(2)

					cSQL := ChangeQuery(cSQL)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),"tmpMunEst",.F.,.T.)

					tmpMunEst->(DbGoTop())
					dbSelectArea("tmpMunEst")

					If !tmpMunEst->(EOF())
						dbSelectArea("tmpMunEst")
						dbCloseArea()
					Else
						DbSelectArea("BCZ")
						DbSetOrder(1)
						If BCZ->(DbSeek(xFilial("BCZ")+PlsIntPad()+cCodPla+cVerPla))
							dbSelectArea("tmpMunEst")
							dbCloseArea()
							aadd(aCodCri,{__aCdCri500[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
							Return({.F.,aCodCri})
						Else
							dbSelectArea("tmpMunEst")
							dbCloseArea()
						EndIf
					EndIf
			 EndIf
		EndIf
	 EndIf
EndIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no primeiro local de atendimento...                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCodLoc)
   cChavePes := xFilial("BB8")+cCodRda+cOpeRda
Else
   cChavePes := xFilial("BB8")+cCodRda+cOpeRda+cCodLoc
Endif

BB8->(DbSetOrder(1))
If ! BB8->(MsSeek(cChavePes))
   If Empty(cCodLoc)
      cChavePes := xFilial("BB8")+cCodRda+PLSINTPAD()
   Else
      cChavePes := xFilial("BB8")+cCodRda+PLSINTPAD()+cCodLoc
   Endif
   If ! BB8->(MsSeek(cChavePes))
      PLSPOSGLO(PLSINTPAD(),__aCdCri006[1],__aCdCri006[2])

      If Len(aBD6) == 0
         aadd(aCodCri,{__aCdCri006[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
      Else
	     For nFor := 1 To Len(aBD6)
	         cCodPad := aBD6[nFor,3]
	         cCodPro := aBD6[nFor,4]
             aadd(aCodCri,{__aCdCri006[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
         Next
      Endif

      Return({.F.,aCodCri})
   Endif
Endif

If BB8->(FieldPos("BB8_DATBLO")) > 0 .And. PLSPOSGLO(PLSINTPAD(),__aCdCri084[1],__aCdCri084[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri084[1]} ) .And. ;
   ! Empty(BB8->BB8_DATBLO) .And. dtos(dData) >= dtos(BB8->BB8_DATBLO) .and. !IsInCallStack('PLSA974') // não posso bloquear vindo da importação da tiss esse item sera passado novamente na mudanaça de fase, ai irá criticar caso esteje bloqueado

   lFlag := .T.

   If ! Empty(cCodLoc)
      lFlag := .F.
   Else
      lFlag := .F.
      BB8->(DbSkip())
      While ! BB8->(Eof()) .And. BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT) == ;
                                  xFilial("BB8")+cCodRda+PLSINTPAD()

            If dtos(dData) < dtos(BB8->BB8_DATBLO) .Or. Empty(BB8->BB8_DATBLO)
               lFlag := .T.
               Exit
            Endif

      BB8->(DbSkip())
      Enddo
   Endif

   If ! lFlag

      If Len(aBD6) == 0
         aadd(aCodCri,{__aCdCri084[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
      Else
	     For nFor := 1 To Len(aBD6)
	         cCodPad := aBD6[nFor,3]
	         cCodPro := aBD6[nFor,4]
             aadd(aCodCri,{__aCdCri084[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
         Next
      Endif

      Return({.F.,aCodCri})
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento da pesquisa inteligente por CEP							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCep) .and. alltrim(BB8->BB8_CEP) <> alltrim(cCep)

    nRecBB8 := BB8->(Recno())

    If PLSPOSGLO(PLSINTPAD(),__aCdCri084[1],__aCdCri084[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri084[1]} )
		BB8->(DbSetOrder(1))
		If BB8->(MsSeek(xFilial("BB8")+cCodRda+cOpeRda))
			While ! BB8->(Eof()) .And. (BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT) == xFilial("BB8")+cCodRda+cOpeRDA .or.;
		                               	 BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT) == xFilial("BB8")+cCodRda+PlsIntPad())
		            If (dtos(dData) < dtos(BB8->BB8_DATBLO) .Or. Empty(BB8->BB8_DATBLO)) .and. alltrim(BB8->BB8_CEP) == alltrim(cCep)
		               lFound := .T.
		               Exit
		            Endif

		      BB8->(DbSkip())
		 	Enddo
		Endif
	Else
		BB8->(DbSetOrder(1))
		If BB8->(MsSeek(xFilial("BB8")+cCodRda+cOpeRda))
			While ! BB8->(Eof()) .And. (BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT) == xFilial("BB8")+cCodRda+cOpeRDA .or. ;
		                               	 BB8->(BB8_FILIAL+BB8_CODIGO+BB8_CODINT) == xFilial("BB8")+cCodRda+PlsIntPad())

		            If alltrim(BB8->BB8_CEP) == alltrim(cCep)
		               lFound := .T.
		               Exit
		            Endif

		      BB8->(DbSkip())
		 	Enddo
		Endif
	Endif
	If !lFound
		BB8->(DbGoTo(nRecBB8))
	Endif
Endif

Return({.T.,{}})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSVDESPRD³ Autor ³ Tulio Cesar           ³ Data ³ 13.05.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao especialidade                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVDESPRD(cCodRda,cOpeRda,cCodLoc,cCodEsp,dData,cCodPad,cCodPro,aBD6,cEspSol,cEspExe,lDesEsp)
LOCAL cChavePes
LOCAL lFlag     := .F.
LOCAL lBaxFlag  := .F.
LOCAL aCodCri   := {}
LOCAL nFor
LOCAL nRecBAX	:= 0
LOCAL cMV_PLSREGE := " "

DEFAULT dData 	:= dDataBase
DEFAULT cCodEsp := ""
DEFAULT aBD6    := {}
DEFAULT cEspSol := ""
DEFAULT cEspExe := ""
DEFAULT lDesEsp := .F.

If Empty(dData)
   dData := dDataBase
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Chave da Especialidade
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Empty(cCodEsp)
   cChavePes := xFilial("BAX")+cCodRda+cOpeRda+BB8->BB8_CODLOC
Else
   cChavePes := xFilial("BAX")+cCodRda+cOpeRda+cCodLoc+cCodEsp
Endif

BAX->(DbSetOrder(1)) //BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
If ! BAX->(MsSeek(cChavePes))
   If Empty(cCodEsp)
      cChavePes := xFilial("BAX")+cCodRda+plsintpad()+BB8->BB8_CODLOC
   Else
      cChavePes := xFilial("BAX")+cCodRda+plsintpad()+cCodLoc+cCodEsp
   Endif
   If ! BAX->(MsSeek(cChavePes))
   		cChavePes := xFilial("BAX")+cCodRda+plsintpad()+cCodLoc+cCodEsp
   		If ! BAX->(MsSeek(cChavePes))

		      //se nao encontou a especialidade na RDA principal e a rda do solicitante esta preenchida, significa que
		      //basta eu selecionar a especialidade principal da RDA pq a do silicitante que eu vou usar para validacao
		      lEntrou := .F.
		      lFlag   := .F.
		      lBaxFlag:= .F.
		      If (!empty(cEspSol) .or. !Empty(cEspExe) .or. lDesEsp) .and. (cCodEsp == cEspSol .or. cCodEsp == cEspExe .or. lDesEsp) .or. GetNewPar("MV_PLSCTES","0") == "1" //COMO ESTA ATIVO PRECISO PERCORRER ATE A PRINCIPAL PRINIPALMENTE  PARA BAU_TIPPRE ="LAB" quw não precisa enviar o executante no arquivo
		      		cChavePes := xFilial("BAX")+cCodRda+plsintpad()+cCodLoc
		      		If BAX->(MsSeek(cChavePes))
		      			While ! BAX->(Eof()) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda+PLSINTPAD()+cCodLoc

							If BAX->(FieldPos("BAX_ESPPRI")) > 0 .and. (dtos(dData) < dtos(BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO)) .and. BAX->BAX_ESPPRI == '1'
								lFlag 		:= .T.
								lBaxFlag    := .F.
								lEntrou     := .T.
								Exit
							Elseif (dtos(dData) < dtos(BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO)) .and. !lFlag

								lFlag 	:= .T.
								lBaxFlag:= .T.
								lEntrou := .T.
								nRecBAX := BAX->( Recno() )
							Endif

							BAX->(DbSkip())
						Enddo
						If lBaxFlag
							BAX->( dbGoto(nRecBAX) )
						Endif
		      		Endif
		      Endif

		      If !lEntrou
		      		PLSPOSGLO(PLSINTPAD(),__aCdCri016[1],__aCdCri016[2])

				      If Len(aBD6) == 0
				         aadd(aCodCri,{__aCdCri016[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
				         aadd(aCodCri,{""   ,STR0095,cCodRda,"","",cCodPad,cCodPro})  //"Codigo da Rda"
				         aadd(aCodCri,{""   ,STR0096,cOpeRda,"","",cCodPad,cCodPro})  //"Operadora da Rda"
				         aadd(aCodCri,{""   ,STR0097,cCodLoc,"","",cCodPad,cCodPro})  //"Local de Atendimento"
				         aadd(aCodCri,{""   ,STR0098,cCodEsp,"","",cCodPad,cCodPro})  //"Codigo da Especialidade"
				         aadd(aCodCri,{""   ,STR0099,"BAX","","",cCodPad,cCodPro})  //"Entidade"
				      Else
					     For nFor := 1 To Len(aBD6)
					         cCodPad := aBD6[nFor,3]
					         cCodPro := aBD6[nFor,4]
					         aadd(aCodCri,{__aCdCri016[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
				             aadd(aCodCri,{""   ,STR0095,cCodRda,"","",cCodPad,cCodPro})  //"Codigo da Rda"
				             aadd(aCodCri,{""   ,STR0096,cOpeRda,"","",cCodPad,cCodPro})  //"Operadora da Rda"
				             aadd(aCodCri,{""   ,STR0097,cCodLoc,"","",cCodPad,cCodPro})  //"Local de Atendimento"
				             aadd(aCodCri,{""   ,STR0098,cCodEsp,"","",cCodPad,cCodPro})  //"Codigo da Especialidade"
				             aadd(aCodCri,{""   ,STR0099,"BAX","","",cCodPad,cCodPro}) //"Entidade"
				         Next
				      Endif

		           cChavePes := xFilial("BAX")+cCodRda+cOpeRda
				   If ! BAX->(MsSeek(cChavePes))
				   		While BAX->(!Eof()) .AND. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT)==cChavePes
					   		IF BAX->BAX_ESPPRI="1"
					   			Exit
					   		Endif
				   		EndDo
				   Endif

				   Return({.F.,aCodCri})
		      Else
					If IsInCallStack('PLSA090MOV') // Foi digitado uma especialidade que nao existe no cadastro (BAX) somente posiciono na principal se chegou ate aqui e porque o que ele digitou nao existe.
		      			Return({.F.,{}})
					Endif
		      Endif	

   		Endif
   Endif
Else
	If PLSPOSGLO(PLSINTPAD(),__aCdCri083[1],__aCdCri083[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri083[1]} ) .And. !Empty(BAX->BAX_DATBLO) .And. ;
		dtos(dData) >= dtos(BAX->BAX_DATBLO)

		lFlag := .T.

		If ! Empty(cCodEsp)
			lFlag := .F.
		Else
			lFlag 		:= .F.
			lBaxFlag	:= .F.

			BAX->(DbSkip())
			While ! BAX->(Eof()) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda+PLSINTPAD()+BB8->BB8_CODLOC

				If BAX->(FieldPos("BAX_ESPPRI")) > 0 .and. (dtos(dData) < dtos(BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO)) .and. BAX->BAX_ESPPRI == '1'
					lFlag 		:= .T.
					lBaxFlag	:= .F.
					Exit
				Elseif (dtos(dData) < dtos(BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO)) .and. !lFlag

					lFlag 	:= .T.
					lBaxFlag:= .T.
					nRecBAX := BAX->( Recno() )
				Endif

				BAX->(DbSkip())
			Enddo

			If lBaxFlag
				BAX->( dbGoto(nRecBAX) )
			Endif
		Endif

		If ! lFlag

			cMV_PLSREGE := GetNewPar("MV_PLSREGE","1")
			If cMV_PLSREGE == "0"
				If Len(aBD6) == 0
					aadd(aCodCri,{__aCdCri083[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
				Else
					For nFor := 1 To Len(aBD6)
						cCodPad := aBD6[nFor,3]
						cCodPro := aBD6[nFor,4]
						aadd(aCodCri,{__aCdCri083[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
					Next
				Endif
				Return({.F.,aCodCri})

			EndIf
		Endif
	Else
		If BAX->( FieldPos("BAX_ESPPRI") ) > 0

         	If Empty(cCodEsp)

         		nRecBAX := BAX->( Recno() )
				lFlag := .F.

	         	While ! BAX->(Eof()) .And. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAW")+cCodRda+PLSINTPAD()+BB8->BB8_CODLOC

					If (dtos(dData) < dtos(BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO)) .and. BAX->BAX_ESPPRI == '1'
						lFlag := .T.
						Exit
					Endif

					BAX->(DbSkip())
				Enddo

				If !lFlag
					BAX->( dbGoto(nRecBAX) )
				Endif

			Endif
		Endif
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na especialidade...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAQ->(DbSetOrder(1))
If ! BAQ->(MsSeek(xFilial("BAQ")+BAX->BAX_CODINT+BAX->BAX_CODESP))
   PLSPOSGLO(PLSINTPAD(),__aCdCri016[1],__aCdCri016[2])

   If Len(aBD6) == 0
      aadd(aCodCri,{__aCdCri016[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
      aadd(aCodCri,{""   ,STR0095,cCodRda,"","",cCodPad,cCodPro})  //"Codigo da Rda"
      aadd(aCodCri,{""   ,STR0096,cOpeRda,"","",cCodPad,cCodPro})  //"Operadora da Rda"
      aadd(aCodCri,{""   ,STR0097,cCodLoc,"","",cCodPad,cCodPro})  //"Local de Atendimento"
      aadd(aCodCri,{""   ,STR0098,cCodEsp,"","",cCodPad,cCodPro})  //"Codigo da Especialidade"
      aadd(aCodCri,{""   ,STR0099,"BAQ","","",cCodPad,cCodPro})  //"Entidade"
   Else
	  For nFor := 1 To Len(aBD6)
	      cCodPad := aBD6[nFor,3]
	      cCodPro := aBD6[nFor,4]
	      aadd(aCodCri,{__aCdCri016[1],PLSBCTDESC(),cOpeRda,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
          aadd(aCodCri,{""   ,STR0095,cCodRda,"","",cCodPad,cCodPro})  //"Codigo da Rda"
          aadd(aCodCri,{""   ,STR0096,cOpeRda,"","",cCodPad,cCodPro})  //"Operadora da Rda"
          aadd(aCodCri,{""   ,STR0097,cCodLoc,"","",cCodPad,cCodPro})  //"Local de Atendimento"
          aadd(aCodCri,{""   ,STR0098,cCodEsp,"","",cCodPad,cCodPro})  //"Codigo da Especialidade"
          aadd(aCodCri,{""   ,STR0099,"BAQ","","",cCodPad,cCodPro})  //"Entidade"
      Next
   Endif

   Return({.F.,aCodCri})
Endif

Return({.T.,{}})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsGatNic   ºAutor  ³Tulio Cesar       º Data ³  12/22/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGatNiC(cCodTab,cCodPro,cAlias)
LOCAL aRet    := {5}//temporario
LOCAL aPos    := {1,2,3,4,5} // temporario
LOCAL nInd
LOCAL cMacro
LOCAL nAux    := 0
LOCAL cAnt    := ""

For nInd := 1 To aRet[1]
    cMacro     := "M->"+cAlias+"_CDCD0"+StrZero(nInd,1)
    if alltrim(cAnt) == alltrim(Subs(cCodPro,1,aPos[nInd]))
	    &(cMacro)  := ""
    else
    	&(cMacro)  := Subs(cCodPro,1,aPos[nInd])
    endif
    cAnt       := Subs(cCodPro,1,aPos[nInd])
Next
lRefresh := .T.
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSGetCamp³ Autor ³ Daher		            ³ Data ³ 13.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao que fala se o campo esta ou nao sendo usado      ³±±
±±³			 ³ os campos aqui nesta rotina sao buscados pela UpdPlcnu     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGetCamp(lPrint)
LOCAL cReadVar := ReadVar()
LOCAL cAlias   := subs(cReadVar,4,3)
LOCAL cCampo   := subs(cReadVar,4,10)
LOCAL j    	   := 0
LOCAL lRet	   := .T.
DEFAULT lPrint := .T.

If Empty(&cReadVar)
	return .T.
Endif

If Type('aCamPLS') <> 'A'
	PUBLIC aCamPLS  := {}
	aadd(aCamPLS,{'BA0',{'BA0_VLRIOF','BA0_VLCSOP','BA0_LOCEMC','BA0_VALIDA','BA0_UNIVAL','BA0_ENVPTU','BA0_RECPTU','BA0_EMAPTU','BA0_RESPTU','BA0_NDIARN','BA0_NPERRN','BA0_CODBL1','BA0_CODBL2','BA0_CODBL3','BA0_CAMARA',''}})
	aadd(aCamPLS,{'BA1',{'BA1_PISPAS','BA1_ORGEM','BA1_NOMPRE','BA1_DDD','BA1_DATMAE','BA1_DATPAI','BA1_CORNAT','BA1_PRICON','BA1_ULTCON','BA1_PROCON','BA1_INSALU','BA1_RGIMP','BA1_NSUBFT','BA1_BANCO','BA1_AGENCI','BA1_CONTA','BA1_ATUSIB','BA1_IMPORT','BA1_CDORIG','BA1_PSORIG','BA1_SOBRN','BA1_OBSERV','BA1_LETANT','BA1_PLAINT','BA1_PRIENV','BA1_DATALT',''}})
	aadd(aCamPLS,{'BA3',{'BA3_GRPCAR','BA3_FAIDES','BA3_FAILIM','BA3_ROTSAL','BA3_DESMUN','BA3_RGIMP','BA3_MOTDEM','BA3_NSUBFT','BA3_IMPORT','BA3_RATMAI',''}})
	aadd(aCamPLS,{'BA4',{'BA4_ENDER','BA4_NUMERO','BA4_BAIRRO','BA4_CIDADE','BA4_EST','BA4_CONTAT',''}})
	aadd(aCamPLS,{'BA5',{'BA5_TIPO','BA5_CODOSI','BA5_NOMOSI','BA5_DATAOP','BA5_HORAOP','BA5_OBS01','BA5_OBS02','BA5_OBS03',''}})
	aadd(aCamPLS,{'BA8',{'BA8_CODANT',''}})
	aadd(aCamPLS,{'BA9',{'BA9_VALAGR','BA9_MESAGR','BA9_UNAGR','BA9_NIVEL',''}})
	aadd(aCamPLS,{'BAF',{'BAF_VLRIR','BAF_VLRLIQ',''}})
	aadd(aCamPLS,{'BAG',{'BAG_FORCON',''}})
	aadd(aCamPLS,{'BAI',{'BAI_DOCOBR',''}})
	aadd(aCamPLS,{'BAK',{'BAK_FUNADV',''}})
	aadd(aCamPLS,{'BAO',{'BAO_DESCRI','BAO_PESO','BAO_NOTA','BAO_REGRA','BAO_NOMCAR',''}})
	aadd(aCamPLS,{'BAU',{'BAU_USRCFG','BAU_NFANTA','BAU_NOMGUI','BAU_RGIMP','BAU_APRPRO','BAU_DESLEG','BAU_FAX','BAU_TEL','BAU_INSCR','BAU_INSCRM','BAU_TELEX','BAU_ISS','BAU_INTERC','BAU_OBSTET','BAU_AMBULA','BAU_WEBAUT','BAU_WEBLIB','BAU_WEBALT','BAU_WEBEXT','BAU_WEBBLO','BAU_TABIR','BAU_NUMDEP','BAU_IRMAT','BAU_IRMED','BAU_TPCONT','BAU_FPAGTO','BAU_CODFUN','BAU_DEPBAN','BAU_RECIBO','BAU_ADIPAG','BAU_PERADI','BAU_VLRADI','BAU_PAGCA','BAU_PERPCA','BAU_VLRPCA','BAU_CONJUG','BAU_NUMPER','BAU_CC','BAU_ITECTA','BAU_CLVL','BAU_SUGLOC','BAU_STAEDI','BAU_CONTRA','BAU_CLAEST','BAU_CNES','BAU_DTINSE','BAU_DTINCT',''}})
	aadd(aCamPLS,{'BAW',{'BAW_FLAG','BAW_CODHOR',''}})
	aadd(aCamPLS,{'BAX',{'BAX_ESPPRI',''}})
	aadd(aCamPLS,{'BB3',{'BB3_LIMUSR','BB3_PERREJ',''}})
	aadd(aCamPLS,{'BB4',{'BB4_CODINT','BB4_EMPDE','BB4_EMPATE','BB4_DATDE','BB4_DATATE','BB4_PROSEQ','BB4_ENDERE',''}})
	aadd(aCamPLS,{'BB8',{'BB8_FAX','BB8_CONTAT','BB8_CARCON','BB8_CODIDE','BB8_PAGEQU','BB8_MODPAG','BB8_PERACR','BB8_PERDES',''}})
	aadd(aCamPLS,{'BBA',{'BBA_BLOQUE',''}})
	aadd(aCamPLS,{'BBC',{'BBC_INCPIS','BBC_INCCOF','BBC_INCCSL',''}})
	aadd(aCamPLS,{'BBD',{'BBD_USUEXT','BBD_SEXO',''}})
	aadd(aCamPLS,{'BBE',{'BBE_TIPDIR',''}})
	aadd(aCamPLS,{'BBF',{'BBF_RQE',''}})
	aadd(aCamPLS,{'BBG',{'BBG_NOME',''}})
	aadd(aCamPLS,{'BBJ',{'BBJ_OBSERV',''}})
	aadd(aCamPLS,{'BBM',{'BBM_MESUSR',''}})
	aadd(aCamPLS,{'BBO',{'BBO_NREDUZ',''}})
	aadd(aCamPLS,{'BBR',{'BBR_SEQUEN',''}})
	aadd(aCamPLS,{'BBT',{'BBT_MSG01','BBT_MSG02','BBT_MSG03','BBT_VENCTO','BBT_DATEMI','BBT_RGIMP','BBT_NUMSEQ','BBT_ENV700',''}})
	aadd(aCamPLS,{'BBW',{'BBW_RGIMP',''}})
	aadd(aCamPLS,{'BBX',{'BBX_VLRADE','BBX_QTDMIN','BBX_VLSLFN','BBX_VLSLIN',''}})
	aadd(aCamPLS,{'BBY',{'BBY_VLSLFN','BBY_VLRADE',''}})
	aadd(aCamPLS,{'BBZ',{'BBZ_COBJAN','BBZ_ACUJAN','BBZ_COBFEV','BBZ_ACUFEV','BBZ_COBMAR','BBZ_ACUMAR','BBZ_COBABR','BBZ_ACUABR','BBZ_COBMAI','BBZ_ACUMAI','BBZ_COBJUN','BBZ_ACUJUN','BBZ_COBJUL','BBZ_ACUJUL','BBZ_COBAGO','BBZ_ACUAGO','BBZ_COBSET','BBZ_ACUSET','BBZ_COBOUT','BBZ_ACUOUT','BBZ_COBNOV','BBZ_ACUNOV','BBZ_COBDEZ','BBZ_ACUDEZ',''}})
	aadd(aCamPLS,{'BC1',{'BC1_CDLCRD','BC1_CDESRD',''}})
	aadd(aCamPLS,{'BC2',{'BC2_NOTAVA',''}})
	aadd(aCamPLS,{'BC3',{'BC3_TIPREG',''}})
	aadd(aCamPLS,{'BC4',{'BC4_OBS','BC4_USUOPE',''}})
	aadd(aCamPLS,{'BC7',{'BC7_DESBLO',''}})
	aadd(aCamPLS,{'BC9',{'BC9_EST',''}})
	aadd(aCamPLS,{'BCB',{'BCB_CODFAI','BCB_SEXO','BCB_IDAINI','BCB_IDAFIN','BCB_VALFAI','BCB_LIMUSR',''}})
	aadd(aCamPLS,{'BCE',{'BCE_VLRCAL',''}})
	aadd(aCamPLS,{'BCI',{'BCI_VTOGUI','BCI_VLRPRO','BCI_VTOPRO','BCI_VLRMAT','BCI_VTOMAT','BCI_VLRMED','BCI_VTOMED','BCI_VLRTAX','BCI_VTOTAX','BCI_VLRDIA','BCI_VTODIA',''}})
	aadd(aCamPLS,{'BCO',{'BCO_ATIVO',''}})
	aadd(aCamPLS,{'BCR',{'BCR_CODIGO','BCR_EMAIL','BCR_FAX','BCR_TELCON','BCR_RAMAL',''}})
	aadd(aCamPLS,{'BCW',{'BCW_CODINT','BCW_LIMFRA',''}})
	aadd(aCamPLS,{'BD0',{'BD0_DATGER','BD0_USUOPE','BD0_HORA','BD0_HORAF','BD0_INTERC',''}})
	aadd(aCamPLS,{'BD1',{'BD1_END','BD1_NR_END','BD1_COMEND','BD1_MUN','BD1_EST','BD1_BAIRRO','BD1_TEL','BD1_FAX',''}})
	aadd(aCamPLS,{'BD2',{'BD2_DOCOBR','BD2_TIPO','BD2_OBRREE',''}})
	aadd(aCamPLS,{'BD8',{'BD8_DATGER','BD8_USUOPE','BD8_HORA','BD8_ANO','BD8_MES','BD8_EXPFIC','BD8_EXPFIF','BD8_IMPORT',''}})
	aadd(aCamPLS,{'BD9',{'BD9_CODEMP','BD9_MATRIC','BD9_CONEMP','BD9_CODCRI','BD9_CRITIC',''}})
	aadd(aCamPLS,{'BDA',{'BDA_TIPO','BDA_VALOR','BDA_CONGER','BDA_CONCRI','BDA_VALPAG','BDA_VALREC','BDA_NOMSFT','BDA_IMPORT',''}})
	aadd(aCamPLS,{'BDB',{'BDB_CODEMP','BDB_MATRIC','BDB_CONEMP','BDB_DATLAN','BDB_VALLAN','BDB_IMPORT',''}})
	aadd(aCamPLS,{'BDC',{'BDC_USUOPE','BDC_CODBL1','BDC_CODBL2','BDC_CODBL3',''}})
	aadd(aCamPLS,{'BDD',{'BDD_BSECOM','BDD_VLRCOM',''}})
	aadd(aCamPLS,{'BDJ',{'BDJ_LOCATE',''}})
	aadd(aCamPLS,{'BDN',{'BDN_CODSUB','BDN_CDNV02',''}})
	aadd(aCamPLS,{'BDO',{'BDO_QTDCH','BDO_VALUS',''}})
	aadd(aCamPLS,{'BDW',{'BDW_CODBL1','BDW_CODBL2','BDW_CODBL3',''}})
	aadd(aCamPLS,{'BE0',{'BE0_CDNV04',''}})
	aadd(aCamPLS,{'BE6',{'BE6_VALCH','BE6_PERDES',''}})
	aadd(aCamPLS,{'BEB',{'BEB_VALOR','BEB_QTD','BEB_VLTOT','BEB_VLRIR','BEB_VLRISS','BEB_VLRINS','BEB_VLRLIQ',''}})
	aadd(aCamPLS,{'BEC',{'BEC_VALOR','BEC_SEQUEN','BEC_DESCRI','BEC_VALUE',''}})
	aadd(aCamPLS,{'BEE',{'BEE_CDIDEN',''}})
	aadd(aCamPLS,{'BEF',{'BEF_TMPATD','BEF_VLRPRO','BEF_VLRPAC','BEF_VLMTMD','BEF_VLRTOT','BEF_OPEPRE','BEF_ANOPRE','BEF_MESPRE','BEF_NUMPRE','BEF_CODSOL','BEF_ANOFAT','BEF_MESFAT','BEF_TIPPAC','BEF_CDEXCE','BEF_ATEAMB','BEF_CRRESP','BEF_SIGRES','BEF_IMPORT','BEF_NOMRES','BEF_OPEPEG','BEF_CODLDP','BEF_CDPFRE','BEF_CODPEG','BEF_NUMGUI','BEF_PARTIC','BEF_VIAACE','BEF_VALPAG','BEF_DATPAG',''}})
	aadd(aCamPLS,{'BEH',{'BEH_OPERDA','BEH_CODLOC','BEH_LOCAL','BEH_CODESP','BEH_CONEMP','BEH_MATVID','BEH_PRFSOL','BEH_DESPRO','BEH_QTDPRO','BEH_SIGLA','BEH_ESTSOL','BEH_REGSOL','BEH_CDPFSO',''}})
	aadd(aCamPLS,{'BEI',{'BEI_USUOPE','BEI_DESOPE','BEI_CODLOC','BEI_LOCAL','BEI_DESLOC','BEI_ENDLOC','BEI_CODESP','BEI_DESESP','BEI_CID','BEI_DESCID','BEI_DTDIGI','BEI_HHDIGI','BEI_MATVID','BEI_SIGLA','BEI_ESTSOL','BEI_REGSOL','BEI_NOMSOL','BEI_CDPFSO','BEI_NOMTIT','BEI_DATVAL','BEI_CODPAD',''}})
	aadd(aCamPLS,{'BEK',{'BEK_UNICAR',''}})
	aadd(aCamPLS,{'BEL',{'BEL_INFGLO',''}})
	aadd(aCamPLS,{'BET',{'BET_ATERNA',''}})
	aadd(aCamPLS,{'BEX',{'BEX_LIMMIN','BEX_VALINI','BEX_VALFIM','BEX_REJAPL',''}})
	aadd(aCamPLS,{'BEY',{'BEY_UNICAR',''}})
	aadd(aCamPLS,{'BF1',{'BF1_RGIMP',''}})
	aadd(aCamPLS,{'BF4',{'BF4_RGIMP',''}})
	aadd(aCamPLS,{'BF6',{'BF6_QTDUSU','BF6_USUADI','BF6_PERDES','BF6_PERAUM',''}})
	aadd(aCamPLS,{'BF8',{'BF8_CODNIV',''}})
	aadd(aCamPLS,{'BF9',{'BF9_DATEXP','BF9_USUOPE','BF9_HORA','BF9_QTDCON','BF9_VLRTOT','BF9_LAYOUT','BF9_BORINI','BF9_BORATE',''}})
	aadd(aCamPLS,{'BFD',{'BFD_NIVQTD','BFD_UNCACO','BFD_NIVPER','BFD_UNPECO','BFD_QTMAAU','BFD_LIMCOP','BFD_TABCOP','BFD_TIPLIM',''}})
	aadd(aCamPLS,{'BFF',{'BFF_VALOR',''}})
	aadd(aCamPLS,{'BFG',{'BFG_NIVQTD','BFG_UNCACO','BFG_NIVPER','BFG_UNPECO','BFG_UNVAL','BFG_QTMAAU','BFG_LIMCOP','BFG_TABCOP','BFG_TIPLIM',''}})
	aadd(aCamPLS,{'BFH',{'BFH_CODGRU','BFH_CARENC','BFH_UNCAR',''}})
	aadd(aCamPLS,{'BFI',{'BFI_CARENC','BFI_UNCAR','BFI_CODGRU',''}})
	aadd(aCamPLS,{'BFL',{'BFL_FT02','BFL_FT03','BFL_FT04','BFL_FT05','BFL_FT06','BFL_FT07','BFL_FT08','BFL_FT09','BFL_FT10','BFL_FT11','BFL_FT12',''}})
	aadd(aCamPLS,{'BFN',{'BFN_IDAMAX','BFN_SEXO',''}})
	aadd(aCamPLS,{'BFP',{'BFP_AUTORI',''}})
	aadd(aCamPLS,{'BFU',{'BFU_TIPO','BFU_PERPAD','BFU_TIPOPE',''}})
	aadd(aCamPLS,{'BFV',{'BFV_TIPDES','BFV_VALLIM','BFV_SEQUEN',''}})
	aadd(aCamPLS,{'BG4',{'BG4_FONTE',''}})
	aadd(aCamPLS,{'BGA',{'BGA_VERSAO','BGA_DATFIN',''}})
	aadd(aCamPLS,{'BGB',{'BGB_IDAINI','BGB_UNIMIN','BGB_IDAFIN','BGB_UNIMAX','BGB_VALFAI',''}})
	aadd(aCamPLS,{'BGD',{'BGD_LIMFRA',''}})
	aadd(aCamPLS,{'BGE',{'BGE_VLFAMI','BGE_NMAX','BGE_NMIN','BGE_IDAMAX','BGE_UNIMAX','BGE_APOSLI','BGE_VLFFAM','BGE_EXPADV','BGE_VALFIX','BGE_ANOMES','BGE_MUDFAI',''}})
	aadd(aCamPLS,{'BGG',{'BGG_VALUS','BGG_VALUSA',''}})
	aadd(aCamPLS,{'BGI',{'BGI_NVVLCO',''}})
	aadd(aCamPLS,{'BGJ',{'BGJ_TIPOGR','BGJ_INDRSM',''}})
	aadd(aCamPLS,{'BGL',{'BGL_LIMFRA',''}})
	aadd(aCamPLS,{'BGM',{'BGM_NMAUSR','BGM_UNIMIN','BGM_IDAMAX','BGM_UNIMAX','BGM_ATIVO',''}})
	aadd(aCamPLS,{'BGN',{'BGN_DATPRO','BGN_NUMMAT','BGN_INDEVE','BGN_VLFTMD','BGN_VLFMIS','BGN_IMPORT',''}})
	aadd(aCamPLS,{'BGP',{'BGP_VALUS','BGP_VALUSA',''}})
	aadd(aCamPLS,{'BGQ',{'BGQ_GUIA',''}})
	aadd(aCamPLS,{'BGS',{'BGS_TABREM','BGS_LIMFRA',''}})
	aadd(aCamPLS,{'BGX',{'BGX_OBS1','BGX_OBS2','BGX_OBS3','BGX_OBS4','BGX_OBS5','BGX_OBS6',''}})
	aadd(aCamPLS,{'BH3',{'BH3_TIPOGR','BH3_INDRSM',''}})
	aadd(aCamPLS,{'BH5',{'BH5_USUOPE',''}})
	aadd(aCamPLS,{'BH6',{'BH6_USUOPE',''}})
	aadd(aCamPLS,{'BH9',{'BH9_TIPOPE',''}})
	aadd(aCamPLS,{'BHA',{'BHA_PREPRE',''}})
	aadd(aCamPLS,{'BHB',{'BHB_MAPREC',''}})
	aadd(aCamPLS,{'BHC',{'BHC_LIMFRA',''}})
	aadd(aCamPLS,{'BHD',{'BHD_SOMPRO',''}})
	aadd(aCamPLS,{'BHE',{'BHE_GRPINT',''}})
	aadd(aCamPLS,{'BHF',{'BHF_LIMFRA','BHF_TABREM',''}})
	aadd(aCamPLS,{'BHH',{'BHH_OBS7','BHH_OBS8','BHH_OBS9','BHH_OBS10','BHH_OBS11','BHH_OBS12',''}})
//	aadd(aCamPLS,{'BHI',{'BHI_VLRCOP','BHI_TABREM',''}})
	aadd(aCamPLS,{'BHJ',{'BHJ_VALCOP','BHJ_CODTAB',''}})
	aadd(aCamPLS,{'BHK',{'BHK_TIPO','BHK_VALUS','BHK_TXADM','BHK_LIMFRA','BHK_CODTAB','BHK_PAGATO',''}})
	aadd(aCamPLS,{'BHN',{'BHN_ATIVO',''}})
	aadd(aCamPLS,{'BHR',{'BHR_UNCAR',''}})
	aadd(aCamPLS,{'BHS',{'BHS_RGIMP',''}})
	aadd(aCamPLS,{'BHU',{'BHU_CONDEB','BHU_CONCRD',''}})
	aadd(aCamPLS,{'BHY',{'BHY_CONEMP',''}})
	aadd(aCamPLS,{'BI3',{'BI3_DATINC','BI3_DATBLO','BI3_RATMAI','BI3_ANOMES','BI3_MODCON','BI3_IMPCAR','BI3_DSSPTU','BI3_MMAAAP','BI3_CONTA','BI3_ITECTA','BI3_CLVL','BI3_NPERRN','BI3_CLAOPC','BI3_TPREDI','BI3_CODCAR','BI3_FAIDES','BI3_FAILIM','BI3_DESMEN',''}})
	aadd(aCamPLS,{'BI6',{'BI6_PCONTA',''}})
	aadd(aCamPLS,{'BIF',{'BIF_DESPRF','BIF_VALOR','BIF_LANCPR',''}})
	aadd(aCamPLS,{'BII',{'BII_CODSIB','BII_PCONTA',''}})
	aadd(aCamPLS,{'BIM',{'BIM_NOME','BIM_EMAIL','BIM_FAX','BIM_TELCON','BIM_RAMAL',''}})
	aadd(aCamPLS,{'BIN',{'BIN_DISSER',''}})
	aadd(aCamPLS,{'BIP',{'BIP_DATAAT',''}})
	aadd(aCamPLS,{'BIX',{'BIX_CARENC','BIX_UNCAR',''}})
	aadd(aCamPLS,{'BJ1',{'BJ1_MEMO',''}})
	aadd(aCamPLS,{'BJ7',{'BJ7_DESGRA','BJ7_DTNASC','BJ7_DTADOC','BJ7_DTCASA',''}})
	aadd(aCamPLS,{'BJ8',{'BJ8_DESGRA','BJ8_DTNASC','BJ8_DTADOC','BJ8_DTCASA',''}})
	aadd(aCamPLS,{'BJC',{'BJC_DESUSR','BJC_DESGRA',''}})
	aadd(aCamPLS,{'BJI',{'BJI_TIPO',''}})
	aadd(aCamPLS,{'BJJ',{'BJJ_FATURA','BJJ_AGRUPA','BJJ_COBGRP',''}})
	aadd(aCamPLS,{'BJM',{'BJM_NR_END','BJM_COMEND','BJM_INIVIG','BJM_ANIVER','BJM_REAJUS','BJM_CONFUN','BJM_NUMVID','BJM_FATMOD','BJM_DENTAL','BJM_REMISA','BJM_TXCART','BJM_MESREA','BJM_LIMTEC','BJM_COBERT',''}})
	aadd(aCamPLS,{'BJN',{'BJN_ELEGIB',''}})
	aadd(aCamPLS,{'BJP',{'BJP_NR_END','BJP_COMEND','BJP_EMAIL','BJP_INIVIG','BJP_NUMVID','BJP_FATMOD','BJP_CONFUN','BJP_REMISA','BJP_DENTAL','BJP_TXCART','BJP_CONSUL',''}})
	aadd(aCamPLS,{'BJQ',{'BJQ_TITULO','BJQ_DESADC',''}})
	aadd(aCamPLS,{'BJR',{'BJR_TITULO','BJR_DESINF',''}})
	aadd(aCamPLS,{'BJT',{'BJT_CAMPO1','BJT_CAMPO2','BJT_CAMPO3',''}})
	aadd(aCamPLS,{'BJU',{'BJU_CAMPO1','BJU_CAMPO2','BJU_CAMPO3',''}})
	aadd(aCamPLS,{'BK2',{'BK2_DESCON','BK2_DESMES','BK2_ABATI','BK2_SALDO2',''}})
	aadd(aCamPLS,{'BK5',{'BK5_DEPART','BK5_FAX','BK5_TEL','BK5_EMAIL',''}})
	aadd(aCamPLS,{'BK6',{'BK6_TEL','BK6_ENDER','BK6_CGC','BK6_CPF',''}})
	aadd(aCamPLS,{'BKA',{'BKA_VALUSA',''}})
	aadd(aCamPLS,{'BKB',{'BKB_VALUSA','BKB_CDNV01','BKB_CDNV02','BKB_CDNV03','BKB_CDNV04',''}})
	aadd(aCamPLS,{'BKE',{'BKE_COEFIC',''}})
	aadd(aCamPLS,{'BKI',{'BKI_MOTDES',''}})
	aadd(aCamPLS,{'BL1',{'BL1_NEWEMP',''}})
	aadd(aCamPLS,{'BL2',{'BL2_ACOMOD',''}})
	aadd(aCamPLS,{'BL4',{'BL4_DATINC','BL4_COEFIC','BL4_UNIMAX',''}})
	aadd(aCamPLS,{'BL5',{'BL5_NOMVEN','BL5_REGIAO','BL5_DATA','BL5_CODIGO','BL5_CONTAT','BL5_TELEFO','BL5_FAX','BL5_CGC','BL5_CODPRO','BL5_DESPRO','BL5_STATUS','BL5_DATRET',''}})
	aadd(aCamPLS,{'BL6',{'BL6_NOMVEN','BL6_META',''}})
	aadd(aCamPLS,{'BLA',{'BLA_CONTAT','BLA_TELEFO',''}})
	aadd(aCamPLS,{'BLF',{'BLF_PRTIPO','BLF_VIGMED',''}})
	aadd(aCamPLS,{'BLH',{'BLH_VALREF','BLH_VLMED','BLH_PERACI',''}})
	aadd(aCamPLS,{'BLN',{'BLN_VIGMAT',''}})
	aadd(aCamPLS,{'BLO',{'BLO_VIGTAX',''}})
	aadd(aCamPLS,{'BLQ',{'BLQ_VIGDIA','BLQ_QTDDIA',''}})
	aadd(aCamPLS,{'BLR',{'BLR_ALIQIR','BLR_ALIQIN',''}})
	aadd(aCamPLS,{'BLT',{'BLT_BENUTL','BLT_NIVEL','BLT_AUTORI','BLT_UNCAR','BLT_NIVCAR','BLT_UNCA','BLT_UNQSOL','BLT_QTDSOL','BLT_QTDCON','BLT_UNCACO','BLT_UNPERI','BLT_PERSOL','BLT_UNPSOL','BLT_PERCON','BLT_UNPECO','BLT_APOSQT','BLT_APOSPE','BLT_IDAMIN','BLT_UNIMIN','BLT_IDAMAX','BLT_UNIMAX','BLT_APQTSO','BLT_NIVQTD','BLT_APPESO','BLT_NIVPER','BLT_FAIDES','BLT_QTMIAU','BLT_QTMAAU','BLT_SEXO','BLT_TABREM','BLT_CDNV01','BLT_CDNV02','BLT_CDNV03','BLT_CDNV04','BLT_TIPLIM','BLT_LIMITE',''}})
	aadd(aCamPLS,{'BLU',{'BLU_BENUTL','BLU_NIVEL','BLU_AUTORI','BLU_UNCAR','BLU_NIVCAR','BLU_UNCA','BLU_QTDSOL','BLU_UNQSOL','BLU_QTDCON','BLU_UNCACO','BLU_UNPERI','BLU_PERSOL','BLU_UNPSOL','BLU_PERCON','BLU_UNPECO','BLU_APOSQT','BLU_APOSPE','BLU_IDAMIN','BLU_UNIMIN','BLU_IDAMAX','BLU_UNIMAX','BLU_APQTSO','BLU_NIVQTD','BLU_APPESO','BLU_NIVPER','BLU_FAIDES','BLU_QTMIAU','BLU_QTMAAU','BLU_SEXO','BLU_TABREM','BLU_CDNV01','BLU_CDNV02','BLU_CDNV03','BLU_CDNV04','BLU_TIPLIM','BLU_LIMITE',''}})
	aadd(aCamPLS,{'BLW',{'BLW_LIMFRA',''}})
	aadd(aCamPLS,{'BLX',{'BLX_LIMFRA','BLX_CDNV01','BLX_CDNV02','BLX_CDNV03','BLX_CDNV04',''}})
	aadd(aCamPLS,{'BLY',{'BLY_QTD',''}})
	aadd(aCamPLS,{'BM1',{'BM1_ANOBAI','BM1_MESBAI','BM1_AGFTFU','BM1_RGIMP','BM1_AGMTFU',''}})
	aadd(aCamPLS,{'BM2',{'BM2_TELEFO','BM2_BITMAP',''}})
	aadd(aCamPLS,{'BM3',{'BM3_IMPORT',''}})
	aadd(aCamPLS,{'BMJ',{'BMJ_QTD',''}})
	aadd(aCamPLS,{'BMP',{'BMP_NOME',''}})
	aadd(aCamPLS,{'BMQ',{'BMQ_CDNV04',''}})
	aadd(aCamPLS,{'BMT',{'BMT_DESESP','BMT_CDNV04',''}})
	aadd(aCamPLS,{'BMZ',{'BMZ_VERCON','BMZ_SUBCON','BMZ_VERSUB',''}})
	aadd(aCamPLS,{'BN1',{'BN1_VALCH','BN1_PERDES',''}})
	aadd(aCamPLS,{'BN2',{'BN2_ATIVO',''}})
	aadd(aCamPLS,{'BN3',{'BN3_ATIVO',''}})
	aadd(aCamPLS,{'BN7',{'BN7_NIVEL','BN7_CDNV01','BN7_CDNV02','BN7_CDNV03','BN7_CDNV04',''}})
	aadd(aCamPLS,{'BNX',{'BNX_FER',''}})
	aadd(aCamPLS,{'BNZ',{'BNZ_QTD','BNZ_LIMFRA',''}})
	aadd(aCamPLS,{'BOR',{'BOR_PERM',''}})
	aadd(aCamPLS,{'BOS',{'BOS_PERM',''}})
	aadd(aCamPLS,{'BPJ',{'BPJ_DATA','BPJ_PESO','BPJ_PA','BPJ_IG','BPJ_FU','BPJ_BCF','BPJ_EDEMA','BPJ_MF','BPJ_OBS1','BPJ_OBS2',''}})
	aadd(aCamPLS,{'BPX',{'BPX_TIPLAN',''}})
	aadd(aCamPLS,{'BQ2',{'BQ2_TOTFAT',''}})
	aadd(aCamPLS,{'BQL',{'BQL_BCOCLI','BQL_BCOOPE',''}})
	aadd(aCamPLS,{'BQM',{'BQM_VALCH','BQM_AUTORI','BQM_PERDES',''}})
	aadd(aCamPLS,{'BQN',{'BQN_VALREF','BQN_VLMED','BQN_PERACI',''}})
	aadd(aCamPLS,{'BQO',{'BQO_VLRMED','BQO_PRTIPO','BQO_PERMED','BQO_NIVVAL','BQO_VIGMED','BQO_FLAG',''}})
	aadd(aCamPLS,{'BQQ',{'BQQ_COMCAR','BQQ_DATCPT',''}})
	aadd(aCamPLS,{'BR6',{'BR6_RGIMP',''}})
	aadd(aCamPLS,{'BR8',{'BR8_QTMIAU','BR8_QTMAAU','BR8_QTDGEN','BR8_QTDSOL','BR8_QTDCON','BR8_UNCACO','BR8_PERSOL','BR8_UNPSOL','BR8_PERCON','BR8_UNPECO','BR8_APOSQT','BR8_UNIMIN','BR8_ATOCOP','BR8_UNIMAX','BR8_APQTSO','BR8_FAIDES','BR8_QTMAAU','BR8_PARCOR','BR8_DIAPD1','BR8_DIAPD2','BR8_DIAPD3','BR8_TABREM','BR8_CODTAB','BR8_REGATD','BR8_TRTSER','BR8_CTREQU','BR8_TIPADC','BR8_CRR','BR8_OBSOD1',''}})
	aadd(aCamPLS,{'BRD',{'BRD_PARINI','BRD_PARFIN','BRD_DAPOPR','BRD_DATBAS','BRD_PORCTN','BRD_PARANT',''}})
	aadd(aCamPLS,{'BRE',{'BRE_CODFOR',''}})
	aadd(aCamPLS,{'BRH',{'BRH_NDIAS','BRH_NPROR','BRH_PROAUD','BRH_PARMED',''}})
	aadd(aCamPLS,{'BRL',{'BRL_IDAINI','BRL_UNIMIN','BRL_IDAFIN','BRL_UNIMAX','BRL_VALFAI',''}})
	aadd(aCamPLS,{'BRM',{'BRM_VALFAM',''}})
	aadd(aCamPLS,{'BRQ',{'BRQ_DESREG','BRQ_METFAM','BRQ_METUSU','BRQ_METVLR',''}})
	aadd(aCamPLS,{'BRR',{'BRR_QTDINI','BRR_QTDFIM','BRR_TIPQTD',''}})
	aadd(aCamPLS,{'BRS',{'BRS_DESCOM','BRS_CODPAR','BRS_PERCEN','BRS_CODREG',''}})
	aadd(aCamPLS,{'BRT',{'BRT_DESEQP','BRT_PORCTG',''}})
	aadd(aCamPLS,{'BS1',{'BS1_DATIMP','BS1_APFLAG','BS1_APIPI',''}})
	aadd(aCamPLS,{'BS2',{'BS2_LAFLAG','BS2_DATIMP',''}})
	aadd(aCamPLS,{'BS3',{'BS3_MEFLAG','BS3_MESOLU','BS3_DATIMP',''}})
	aadd(aCamPLS,{'BS4',{'BS4_PRTIPO','BS4_PRFLAG','BS4_PREDIS','BS4_PRPORT','BS4_PRGENE','BS4_RECPD1','BS4_RECPD2','BS4_RECPD3','BS4_PRDATA',''}})
	aadd(aCamPLS,{'BS8',{'BS8_DESSIG','BS8_CODPTU','BS8_DESPTU',''}})
	aadd(aCamPLS,{'BSC',{'BSC_TMPLIM',''}})
	aadd(aCamPLS,{'BSL',{'BSL_MSG02','BSL_MSG03','BSL_FORMUL',''}})
	aadd(aCamPLS,{'BSM',{'BSM_DESPLA','BSM_CDNV04',''}})
	aadd(aCamPLS,{'BSP',{'BSP_CONTA',''}})
	aadd(aCamPLS,{'BSQ',{'BSQ_CC','BSQ_ITECTA','BSQ_CLVL','BSQ_GUIA',''}})
	aadd(aCamPLS,{'BSY',{'BSY_QTD','BSY_LIMFRA',''}})
	aadd(aCamPLS,{'BSZ',{'BSZ_SALDO','BSZ_SEQBGQ',''}})
	aadd(aCamPLS,{'BT0',{'BT0_NMAUSR','BT0_UNIMIN','BT0_UNIMAX','BT0_ATIVO',''}})
	aadd(aCamPLS,{'BT1',{'BT1_ATIVO',''}})
	aadd(aCamPLS,{'BT8',{'BT8_TIPAUT','BT8_QTMAAU','BT8_CARENF',''}})
	aadd(aCamPLS,{'BT9',{'BT9_RGIMP','BT9_ARQIMP',''}})
	aadd(aCamPLS,{'BTA',{'BTA_IDAINI','BTA_UNIMIN','BTA_IDAFIN','BTA_UNIMAX','BTA_VALFAI','BTA_LIMUSR',''}})
	aadd(aCamPLS,{'BTB',{'BTB_CARENC','BTB_UNCAR',''}})
	aadd(aCamPLS,{'BTC',{'BTC_NIVEL','BTC_BENUTL','BTC_AUTORI','BTC_SEXO','BTC_UNCAR','BTC_NIVCAR','BTC_UNCA','BTC_NIVQTD','BTC_QTDSOL','BTC_UNQSOL','BTC_QTDCON','BTC_UNCACO','BTC_UNPERI','BTC_NIVPER','BTC_PERSOL','BTC_UNPSOL','BTC_PERCON','BTC_UNPECO','BTC_APOSQT','BTC_APOSPE','BTC_IDAMIN','BTC_UNIMIN','BTC_IDAMAX','BTC_UNIMAX','BTC_PERCOP','BTC_VALCOP','BTC_APQTSO','BTC_APPESO','BTC_FAIDES','BTC_QTMAAU',''}})
	aadd(aCamPLS,{'BTE',{'BTE_IDAINI','BTE_UNIMIN','BTE_IDAFIN','BTE_UNIMAX','BTE_VALFAI','BTE_LIMUSR',''}})
	aadd(aCamPLS,{'BTG',{'BTG_INTERC',''}})
	aadd(aCamPLS,{'BTH',{'BTH_TEMPO','BTH_SOLICI','BTH_RECEIT','BTH_LOJA',''}})
	aadd(aCamPLS,{'BTI',{'BTI_QTD','BTI_LAUDO','BTI_DATA',''}})
	aadd(aCamPLS,{'BTK',{'BTK_RGIMP',''}})
	aadd(aCamPLS,{'BTL',{'BTL_NSALA','BTL_HORLIV','BTL_HOROCU',''}})
	aadd(aCamPLS,{'BTN',{'BTN_RGIMP',''}})
	aadd(aCamPLS,{'BTO',{'BTO_CAMARA',''}})
	aadd(aCamPLS,{'BTR',{'BTR_NOME','BTR_TELEFO','BTR_HORINI','BTR_HORFIN','BTR_STATUS','BTR_TIPO','BTR_ENCAIX','BTR_CODCON','BTR_TIPCON','BTR_LOCAL','BTR_NUMATE','BTR_SIGLA','BTR_ESTCR','BTR_NUMREG','BTR_CODPRF','BTR_CONEMP',''}})
	aadd(aCamPLS,{'BTS',{'BTS_SOBRN','BTS_RGEMIS','BTS_DDD','BTS_INSALU','BTS_PESO','BTS_ALTURA','BTS_OBESO','BTS_EMAIL','BTS_TUTELA','BTS_INVALI','BTS_DATOBI','BTS_CPFMAE','BTS_DATMAE','BTS_CPFPAI','BTS_DATPAI','BTS_NOMPRE','BTS_DOADOR',''}})
	aadd(aCamPLS,{'BTT',{'BTT_CODCRE','BTT_LOJA','BTT_NOMCRE','BTT_CODINT','BTT_CODLOC','BTT_DESLOC',''}})
	aadd(aCamPLS,{'BTV',{'BTV_NATURE','BTV_PORTAD','BTV_AGEDEP','BTV_CLIENT','BTV_LOJA','BTV_NOMCLI','BTV_EMISSA','BTV_VENCTO','BTV_VENCRE','BTV_VALOR','BTV_IRRF','BTV_ISS','BTV_NUMBCO','BTV_INDICE','BTV_BAIXA','BTV_NUMBOR','BTV_DATABO','BTV_EMIS1','BTV_HIST','BTV_LA','BTV_LOTE','BTV_MOTIVO','BTV_MOVIME','BTV_OP','BTV_SITUAC','BTV_CONTRA','BTV_SALDO','BTV_SUPERV','BTV_VEND1','BTV_VEND2','BTV_VEND3','BTV_VEND4','BTV_VEND5','BTV_COMIS1','BTV_COMIS2','BTV_COMIS3','BTV_COMIS4','BTV_DESCON','BTV_COMIS5','BTV_MULTA','BTV_JUROS','BTV_CORREC','BTV_VALLIQ','BTV_VENCOR','BTV_CONTA','BTV_VALJUR','BTV_PORCJU','BTV_MOEDA','BTV_FATPRE','BTV_FATURA','BTV_PROJET','BTV_CLASCO','BTV_OCORRE','BTV_INSTR1','BTV_INSTR2','BTV_PEDIDO','BTV_DTVARI',;
						  'BTV_VARURV','BTV_VLCRUZ','BTV_DTFATU','BTV_NUMNOT','BTV_SERIE','BTV_STATUS','BTV_ORIGEM','BTV_IDENTE','BTV_NUMCAR','BTV_FLUXO','BTV_DESCFI','BTV_DIADES','BTV_CARTAO','BTV_CARTVA','BTV_CARTAU','BTV_ADM','BTV_VLRREA','BTV_TRANSF','BTV_BCOCHQ','BTV_AGECHQ','BTV_CTACHQ','BTV_NUMLIQ','BTV_ORDPAG','BTV_INSS','BTV_FILORI','BTV_TIPOFA','BTV_PLLOTE','BTV_PLOPEL','BTV_TIPOLI','BTV_CSLL','BTV_COFINS','BTV_PIS','BTV_FLAGFA','BTV_MESBAS','BTV_ANOBAS','BTV_CODINT','BTV_CODEMP','BTV_MATRIC','BTV_TIPREG','BTV_ACRESC','BTV_SDACRE','BTV_DECRES','BTV_SDDE','BTV_MULTNA','BTV_MSFIL','BTV_MSEMP','BTV_PROJPM','BTV_CODCOR','BTV_PLTPCO','BTV_CONEMP','BTV_VERCON','BTV_SUBCON','BTV_VERSUB','BTV_NUMCON',''}})
	aadd(aCamPLS,{'BTX',{'BTX_PERPAD',''}})
	aadd(aCamPLS,{'BU0',{'BU0_SEQRED','BU0_DESRED',''}})
	aadd(aCamPLS,{'BU2',{'BU2_CONTCR',''}})
	aadd(aCamPLS,{'BU3',{'BU3_LIMINI','BU3_LIMFIN',''}})
	aadd(aCamPLS,{'BU4',{'BU4_OBSUSO',''}})
	aadd(aCamPLS,{'BU5',{'BU5_CPOSIS','BU5_DESCRI',''}})
	aadd(aCamPLS,{'BU8',{'BU8_PERGUN','BU8_TIPOPR','BU8_TAMANH','BU8_PESQUI',''}})
	aadd(aCamPLS,{'BUA',{'BUA_VALPTU',''}})
	aadd(aCamPLS,{'BUB',{'BUB_VALPTU',''}})
	aadd(aCamPLS,{'BUC',{'BUC_DETIPP','BUC_VALPTU',''}})
	aadd(aCamPLS,{'BUD',{'BUD_VALPTU',''}})
	aadd(aCamPLS,{'BUE',{'BUE_VALPTU',''}})
	aadd(aCamPLS,{'BUF',{'BUF_VALPTU',''}})
	aadd(aCamPLS,{'BUG',{'BUG_VALPTU',''}})
	aadd(aCamPLS,{'BUH',{'BUH_VALPTU',''}})
	aadd(aCamPLS,{'BUI',{'BUI_VALPTU','BUI_INTINI','BUI_INTFIN',''}})
	aadd(aCamPLS,{'BUJ',{'BUJ_TIPOTR',''}})
	aadd(aCamPLS,{'BUK',{'BUK_MASCAR','BUK_SEQS_N',''}})
	aadd(aCamPLS,{'BUL',{'BUL_SEQESP',''}})
	aadd(aCamPLS,{'BUM',{'BUM_SEQCOB',''}})
	aadd(aCamPLS,{'BUN',{'BUN_SEQPRO','BUN_DESPLA','BUN_COMBIN','BUN_DESCAT','BUN_DESTIP',''}})
	aadd(aCamPLS,{'BUQ',{'BUQ_SEQGSE','BUQ_DESGSE',''}})
	aadd(aCamPLS,{'BUR',{'BUR_SEQRED','BUR_DESRED',''}})
	aadd(aCamPLS,{'BUX',{'BUX_POSINI',''}})
	aadd(aCamPLS,{'BUY',{'BUY_SEQPRO','BUY_DESPLA','BUY_NMPROD','BUY_DESCAT',''}})
	aadd(aCamPLS,{'BUZ',{'BUZ_SEQRED','BUZ_DESRED',''}})
	aadd(aCamPLS,{'BV0',{'BV0_CARENC','BV0_UNCAR',''}})
	aadd(aCamPLS,{'BV1',{'BV1_QTDCAR','BV1_UNCAR',''}})
	aadd(aCamPLS,{'BV2',{'BV2_QTD','BV2_PERCOP','BV2_VALCOP','BV2_LIMFRA','BV2_TABREM',''}})
	aadd(aCamPLS,{'BV3',{'BV3_BENUTL','BV3_AUTORI','BV3_TIPAUT','BV3_SEXO','BV3_UNCAR','BV3_NIVCAR','BV3_UNCA','BV3_NIVQTD','BV3_QTDSOL','BV3_UNQSOL','BV3_QTDCON','BV3_UNCACO','BV3_UNPERI','BV3_NIVPER','BV3_PERSOL','BV3_UNPSOL','BV3_PERCON','BV3_UNPECO','BV3_APOSQT','BV3_APOSPE','BV3_IDAMIN','BV3_UNIMIN','BV3_IDAMAX','BV3_UNIMAX','BV3_APQTSO','BV3_APPESO','BV3_FAIDES','BV3_QTMIAU','BV3_QTMAAU','BV3_TIPLIM','BV3_LIMITE','BV3_CLACAR',''}})
	aadd(aCamPLS,{'BV4',{'BV4_SEQUEN','BV4_BENUTL','BV4_AUTORI','BV4_UNCAR','BV4_NIVCAR','BV4_UNCA','BV4_QTDSOL','BV4_UNQSOL','BV4_QTDCON','BV4_UNCACO','BV4_UNPERI','BV4_PERSOL','BV4_UNPSOL','BV4_PERCON','BV4_UNPECO','BV4_APOSQT','BV4_APOSPE','BV4_IDAMIN','BV4_UNIMIN','BV4_IDAMAX','BV4_UNIMAX','BV4_APQTSO','BV4_NIVQTD','BV4_APPESO','BV4_NIVPER','BV4_FAIDES','BV4_QTMIAU','BV4_QTMAAU','BV4_SEXO','BV4_TABREM','BV4_TIPLIM','BV4_LIMITE',''}})
	aadd(aCamPLS,{'BV5',{'BV5_PERCOP','BV5_VALCOP','BV5_LIMFRA','BV5_TABREM','BV5_CODTAB',''}})
	aadd(aCamPLS,{'BV6',{'BV6_BENUTL','BV6_AUTORI','BV6_UNCAR','BV6_NIVCAR','BV6_UNCA','BV6_UNQSOL','BV6_QTDSOL','BV6_QTDCON','BV6_UNCACO','BV6_UNPERI','BV6_PERSOL','BV6_UNPSOL','BV6_PERCON','BV6_UNPECO','BV6_APOSQT','BV6_APOSPE','BV6_IDAMIN','BV6_UNIMIN','BV6_IDAMAX','BV6_UNIMAX','BV6_APQTSO','BV6_NIVQTD','BV6_APPESO','BV6_NIVPER','BV6_FAIDES','BV6_QTMAAU','BV6_SEXO','BV6_TABREM','BV6_TIPLIM','BV6_LIMITE',''}})
	aadd(aCamPLS,{'BV7',{'BV7_PERCOP','BV7_VALCOP','BV7_LIMFRA','BV7_TABREM','BV7_CODTAB',''}})
	aadd(aCamPLS,{'BV8',{'BV8_PERCOP','BV8_VALCOP','BV8_LIMFRA','BV8_TABREM','BV8_CODTAB',''}})
	aadd(aCamPLS,{'BVA',{'BVA_QTD','BVA_PERCOP','BVA_VALCOP','BVA_LIMFRA','BVA_TABREM',''}})
	aadd(aCamPLS,{'BVC',{'BVC_QTD','BVC_LIMFRA','BVC_TABREM',''}})
	aadd(aCamPLS,{'BVF',{'BVF_LIMFRA','BVF_VALUS','BVF_TXADM','BVF_CODTAB',''}})
	aadd(aCamPLS,{'BVH',{'BVH_PERCOP','BVH_VALCOP','BVH_LIMFRA','BVH_TABREM','BVH_CODTAB',''}})
	aadd(aCamPLS,{'BVJ',{'BVJ_QTD','BVJ_LIMFRA','BVJ_TABREM','BVJ_VIGDE','BVJ_VIGATE',''}})
	aadd(aCamPLS,{'BVM',{'BVM_VALUS','BVM_LIMFRA','BVM_TXADM','BVM_CODTAB','BVM_VIGDE','BVM_VIGATE',''}})
	aadd(aCamPLS,{'BVW',{'BVW_DOCOBR','BVW_DOCENT',''}})
	aadd(aCamPLS,{'BVX',{'BVX_USUOPE',''}})
	aadd(aCamPLS,{'BW5',{'BW5_TIPLIM','BW5_LIMITE',''}})
	aadd(aCamPLS,{'BWA',{'BWA_VALUS','BWA_TXADM','BWA_LIMFRA','BWA_VIGDE','BWA_VIGATE',''}})
	aadd(aCamPLS,{'BWC',{'BWC_QTD','BWC_UNCA',''}})
	aadd(aCamPLS,{'BWE',{'BWE_QTD','BWE_UNCA',''}})
	aadd(aCamPLS,{'BWG',{'BWG_QTD','BWG_UNCA',''}})
	aadd(aCamPLS,{'BWH',{'BWH_QTD','BWH_UNCA',''}})
	aadd(aCamPLS,{'BWJ',{'BWJ_QTD','BWJ_UNCA','BWJ_CARENC','BWJ_UNICAR',''}})
	aadd(aCamPLS,{'BWU',{'BWU_CODIGO','BWU_NOME','BWU_FONE','BWU_ENDERE','BWU_BAIRRO','BWU_CIDADE',''}})
	aadd(aCamPLS,{'BWW',{'BWW_LIMFRA',''}})
	aadd(aCamPLS,{'BX9',{'BX9_VRRJAN','BX9_VRCJAN','BX9_VRRFEV','BX9_VRCFEV','BX9_VRRMAR','BX9_VRCMAR','BX9_VRRABR','BX9_VRCABR','BX9_VRRMAI','BX9_VRCMAI','BX9_VRRJUN','BX9_VRCJUN','BX9_VRRJUL','BX9_VRCJUL','BX9_VRRAGO','BX9_VRCAGO','BX9_VRRSET','BX9_VRCSET','BX9_VRROUT','BX9_VRCOUT','BX9_VRRNOV','BX9_VRCNOV','BX9_VRRDEZ','BX9_VRCDEZ',''}})
	aadd(aCamPLS,{'BXA',{'BXA_MATVID','BXA_DATAUD',''}})
	aadd(aCamPLS,{'BXH',{'BXH_ROTINA',''}})
	aadd(aCamPLS,{'BXI',{'BXI_COMPL1','BXI_COMPL2','BXI_COMPL3',''}})
	aadd(aCamPLS,{'BXN',{'BXN_QTOT','BXN_RTOT','BXN_VTOT',''}})
	aadd(aCamPLS,{'BYA',{'BYA_TIPOGR','BYA_INDRSM',''}})
	aadd(aCamPLS,{'BYK',{'BYK_CARENC','BYK_UNICAR','BYK_VALCOP','BYK_AUTORI',''}})
	aadd(aCamPLS,{'BYQ',{'BYQ_QTDCON','BYQ_QTDPRO','BYQ_PERAUG','BYQ_PEREXE','BYQ_VLRBRU','BYQ_VLRDES',''}})
	aadd(aCamPLS,{'BYY',{'BYY_CARENC','BYY_UNIDAD',''}})
	aadd(aCamPLS,{'BZ1',{'BZ1_PERCOP','BZ1_VALCOP','BZ1_LIMFRA','BZ1_TABREM',''}})
	aadd(aCamPLS,{'BZ4',{'BZ4_DEMISS','BZ4_INIPAG',''}})
	aadd(aCamPLS,{'BZ5',{'BZ5_VLRUFI',''}})
	aadd(aCamPLS,{'BZ7',{'BZ7_TIPCLA',''}})
	aadd(aCamPLS,{'BZ8',{'BZ8_FICMAT','BZ8_DATLCT','BZ8_VLRLCT','BZ8_TIPLCT','BZ8_SALDO','BZ8_TIPCLA',''}})
	aadd(aCamPLS,{'BZB',{'BZB_CODSUB','BZB_CODPAD',''}})
	aadd(aCamPLS,{'BZC',{'BZC_CARENC','BZC_UNCAR',''}})
	aadd(aCamPLS,{'BZD',{'BZD_QTDCAR','BZD_UNCAR',''}})
	aadd(aCamPLS,{'BZF',{'BZF_BENUTL','BZF_AUTORI','BZF_TIPAUT','BZF_SEXO','BZF_UNCAR','BZF_NIVCAR','BZF_UNCA','BZF_NIVQTD','BZF_QTDSOL','BZF_UNQSOL','BZF_QTDCON','BZF_UNCACO','BZF_UNPERI','BZF_NIVPER','BZF_PERSOL','BZF_UNPSOL','BZF_PERCON','BZF_UNPECO','BZF_APOSQT','BZF_APOSPE','BZF_IDAMIN','BZF_UNIMIN','BZF_IDAMAX','BZF_UNIMAX','BZF_APQTSO','BZF_APPESO','BZF_FAIDES','BZF_CDNV01','BZF_CDNV02','BZF_CDNV03','BZF_CDNV04','BZF_TIPLIM','BZF_LIMITE','BZF_CLACAR',''}})
	aadd(aCamPLS,{'BZG',{'BZG_SEQUEN','BZG_BENUTL','BZG_NIVEL','BZG_AUTORI','BZG_UNCAR','BZG_NIVCAR','BZG_UNCA','BZG_QTDSOL','BZG_UNQSOL','BZG_QTDCON','BZG_UNCACO','BZG_UNPERI','BZG_PERSOL','BZG_UNPSOL','BZG_PERCON','BZG_UNPECO','BZG_APOSQT','BZG_APOSPE','BZG_IDAMIN','BZG_UNIMIN','BZG_IDAMAX','BZG_UNIMAX','BZG_APQTSO','BZG_NIVQTD','BZG_APPESO','BZG_NIVPER','BZG_FAIDES','BZG_QTMIAU','BZG_QTMAAU','BZG_SEXO','BZG_TABREM','BZG_TIPLIM','BZG_LIMITE',''}})
	aadd(aCamPLS,{'BZH',{'BZH_SEQUEN','BZH_BENUTL','BZH_NIVEL','BZH_AUTORI','BZH_UNCAR','BZH_NIVCAR','BZH_UNCA','BZH_UNQSOL','BZH_QTDSOL','BZH_QTDCON','BZH_UNCACO','BZH_UNPERI','BZH_PERSOL','BZH_UNPSOL','BZH_PERCON','BZH_UNPECO','BZH_APOSQT','BZH_APOSPE','BZH_IDAMIN','BZH_UNIMIN','BZH_IDAMAX','BZH_UNIMAX','BZH_APQTSO','BZH_NIVQTD','BZH_APPESO','BZH_NIVPER','BZH_FAIDES','BZH_QTMAAU','BZH_SEXO','BZH_TABREM','BZH_TIPLIM','BZH_LIMITE',''}})
	aadd(aCamPLS,{'BZJ',{'BZJ_CODINT','BZJ_QTD','BZJ_UNCA','BZJ_TIPLIM','BZJ_LIMITE',''}})
	aadd(aCamPLS,{'BZK',{'BZK_CODINT','BZK_QTD','BZK_PERCOP','BZK_VALCOP','BZK_LIMFRA','BZK_TABREM',''}})
	aadd(aCamPLS,{'BZL',{'BZL_NIVEL','BZL_PERCOP','BZL_VALCOP','BZL_LIMFRA','BZL_TABREM','BZL_CODTAB',''}})
	aadd(aCamPLS,{'BZM',{'BZM_NIVEL','BZM_PERCOP','BZM_VALCOP','BZM_LIMFRA','BZM_TABREM','BZM_CODTAB',''}})
	aadd(aCamPLS,{'BZN',{'BZN_CARENC','BZN_UNCAR',''}})
	aadd(aCamPLS,{'BZO',{'BZO_QTDCAR','BZO_UNCAR',''}})
	aadd(aCamPLS,{'BZP',{'BZP_QTD','BZP_PERCOP','BZP_VALCOP','BZP_LIMFRA','BZP_TABREM',''}})
	aadd(aCamPLS,{'BZQ',{'BZQ_BENUTL','BZQ_AUTORI','BZQ_TIPAUT','BZQ_SEXO','BZQ_UNCAR','BZQ_NIVCAR','BZQ_UNCA','BZQ_NIVQTD','BZQ_QTDSOL','BZQ_UNQSOL','BZQ_QTDCON','BZQ_UNCACO','BZQ_UNPERI','BZQ_NIVPER','BZQ_PERSOL','BZQ_UNPSOL','BZQ_PERCON','BZQ_UNPECO','BZQ_APOSQT','BZQ_APOSPE','BZQ_IDAMIN','BZQ_UNIMIN','BZQ_IDAMAX','BZQ_UNIMAX','BZQ_APQTSO','BZQ_APPESO','BZQ_FAIDES','BZQ_QTMIAU','BZQ_QTMAAU','BZQ_TIPLIM','BZQ_LIMITE','BZQ_CLACAR',''}})
	aadd(aCamPLS,{'BZR',{'BZR_SEQUEN','BZR_BENUTL','BZR_AUTORI','BZR_UNCAR','BZR_NIVCAR','BZR_UNCA','BZR_QTDSOL','BZR_UNQSOL','BZR_QTDCON','BZR_UNCACO','BZR_UNPERI','BZR_PERSOL','BZR_UNPSOL','BZR_PERCON','BZR_UNPECO','BZR_APOSQT','BZR_APOSPE','BZR_IDAMIN','BZR_UNIMIN','BZR_IDAMAX','BZR_UNIMAX','BZR_APQTSO','BZR_NIVQTD','BZR_APPESO','BZR_NIVPER','BZR_FAIDES','BZR_QTMIAU','BZR_QTMAAU','BZR_SEXO','BZR_TABREM','BZR_TIPLIM','BZR_LIMITE',''}})
	aadd(aCamPLS,{'BZS',{'BZS_PERCOP','BZS_VALCOP','BZS_LIMFRA','BZS_TABREM','BZS_CODTAB',''}})
	aadd(aCamPLS,{'BZT',{'BZT_BENUTL','BZT_AUTORI','BZT_UNCAR','BZT_NIVCAR','BZT_UNCA','BZT_UNQSOL','BZT_QTDSOL','BZT_QTDCON','BZT_UNCACO','BZT_UNPERI','BZT_PERSOL','BZT_UNPSOL','BZT_PERCON','BZT_UNPECO','BZT_APOSQT','BZT_APOSPE','BZT_IDAMIN','BZT_UNIMIN','BZT_IDAMAX','BZT_UNIMAX','BZT_APQTSO','BZT_NIVQTD','BZT_APPESO','BZT_NIVPER','BZT_FAIDES','BZT_QTMAAU','BZT_SEXO','BZT_TABREM','BZT_TIPLIM','BZT_LIMITE',''}})
	aadd(aCamPLS,{'BZU',{'BZU_PERCOP','BZU_VALCOP','BZU_LIMFRA','BZU_TABREM','BZU_CODTAB',''}})
	aadd(aCamPLS,{'BZV',{'BZV_PERCOP','BZV_VALCOP','BZV_LIMFRA','BZV_TABREM','BZV_CODTAB',''}})
	aadd(aCamPLS,{'BZY',{'BZY_COBJAN','BZY_ACUJAN','BZY_COBFEV','BZY_ACUFEV','BZY_COBMAR','BZY_ACUMAR','BZY_COBABR','BZY_ACUABR','BZY_COBMAI','BZY_ACUMAI','BZY_COBJUN','BZY_ACUJUN','BZY_COBJUL','BZY_ACUJUL','BZY_COBAGO','BZY_ACUAGO','BZY_COBSET','BZY_ACUSET','BZY_COBOUT','BZY_ACUOUT','BZY_COBNOV','BZY_ACUNOV','BZY_COBDEZ','BZY_ACUDEZ',''}})
	aadd(aCamPLS,{'BZZ',{'BZZ_BASICO','BZZ_LETBAS','BZZ_VERSAO','BZZ_ACUAGO','BZZ_COBSET','BZZ_ACUSET',''}})
Endif
If ((j:= aScan(aCamPLS, { |x| x[1] == cAlias})) > 0) .and. (aScan(aCamPLS[j][2], { |x| alltrim(x) == alltrim(cCampo)}) > 0) .and. lPrint
 			MsgAlert("["+cCampo+"]"+STR0067) //" - Campo nao tratado, caso necessario, entre em contato com a equipe de suporte do plano de saude."
			lRet := .F.
Endif

return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSX1DIFF³ Autor ³ Alexander			    ³ Data ³ 05/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se tem diferenca no sx1 e deleta				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSX1DIFF(cPerg,aregs)                                     ³±±
±±³			 ³ OBS.: So utilizar quando tiver alteracao no SX1 depois 	  ³±±
±±³			 ³ retirar													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSX1DIFF(cPerg,aRegs)
LOCAL lDelete 	:= .F.
LOCAL aSx1 		:= {}
LOCAL nI,nRecno
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se tem alteracao												 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX1->( DbSetorder(01) )
	If SX1->( MsSeek(cPerg) )
	   nRecno := SX1->( Recno() )
	   While !SX1->( Eof() ) .And. SX1->X1_GRUPO == cPerg
	   		AaDd( aSx1,{SX1->X1_PERGUNT} )
	   		SX1->( DbSkip() )
	   Enddo
	   If Len(aRegs) <> Len(aSx1)
		  lDelete := .T.
	   EndIf
	   If !lDelete
		   SX1->( DbGoto(nRecno) )
		   For nI := 1 To Len(aRegs)
			   If Alltrim(aRegs[nI,3])  <> Alltrim(SX1->X1_PERGUNT) .Or.;
			   	  Alltrim(aRegs[nI,13]) <> Alltrim(SX1->X1_VAR01)
	   		      lDelete := .T.
	              Exit
			   EndIf
		       SX1->( DbSkip() )
		   Next
	   EndIf
	   If lDelete
			SX1->( DbGoto(nRecno) )
			While !SX1->( Eof() ) .And. SX1->X1_GRUPO == cPerg
				SX1->( RecLock("SX1", .F.) )
					SX1->( dbDelete() )
				SX1->( MsUnlock() )

				SX1->( DbSkip() )
			Enddo
	   EndIf
	Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsExiNiNa³ Autor ³ Daher				    ³ Data ³ 05/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica a existencia de um nickname						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 							                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsExiNiNa(cAlias,cNickName)
LOCAL lExist  := .F.
LOCAL nOrdAli := &(cAlias+"->(IndexOrd())")
LOCAL nRecAli := &(cAlias+"->(Recno())")
LOCAL bRest   := { || &(cAlias+"->(DbSetorder("+alltrim(str(nOrdAli))+"))"),;
					  &(cAlias+"->(DbGoTo("+alltrim(str(nRecAli))+"))") }

SIX->(DbSetOrder(1))
SIX->(MsSeek(cAlias))
While !SIX->(Eof()) .And. cAlias == SIX->(INDICE) .and. !lExist
	If  cNickName == alltrim(SIX->(NICKNAME))
		lExist := .T.
	Endif
 	SIX->(DbSkip())
Enddo

Eval(bRest)

return lExist
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsEspPad ³ Autor ³ Daher				    ³ Data ³ 05/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Espelha um procedimento na tabela padrão					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsEspPad(cCodPad,cCodPro,cAtiBen)
LOCAL cDado  := ""
LOCAL cCampo := ""
DEFAULT cAtiBen := "0"

BR8->(DBSetOrder(1))
If !BR8->(DBSeek(xFilial("BR8")+cCodPad+cCodPro))
	BR8->(RecLock("BR8",.T.))
	BR8->BR8_FILIAL := xFilial("BR8")
	BR7->(DBGoTop())
	While ! BR7->(Eof())
		If BR7->BR7_PROCES == "3"
	 		cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	   		cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	     	&cCampo := cDado
	    Else
	    	If BR7->BR7_PROCES == "1"
	     		cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	       		cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	         	&cCampo := cDado
	        Endif
	    Endif
	    BR7->(DbSkip())
	Enddo

	BR8->BR8_BENUTL := cAtiBen
	BR8->(MsUnLock())
Endif
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlsGetVersao³ Autor ³ Eduardo Motta       ³ Data ³ 08/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que retorna versao do Protheus (5,6,7,8,...)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsGetVersao()
Local cVersao := PTINTERNAL(6, "")
Local cVerSis := ""
Local nI
If cVersao == NIL
   cVersao := "AP5"
EndIf
cVerSis := ""
For nI := 1 to Len(cVersao)
   If SubStr(cVersao,nI,1) $ "0123456789"
      cVerSis+=SubStr(cVersao,nI,1)
   ElseIf alltrim(cVersao) == "TOTVS"
      cVerSis+= "9"
      Exit
   ElseIf alltrim(cVersao) == "ByYou"
      cVerSis+= "9"
      Exit
   ElseIf !Empty(cVerSis)
      Exit
   EndIf
Next
Return Val(cVerSis)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLANREDE  ³ Autor ³ Daher		            ³ Data ³ 08/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analisa a base e retorna os registros deletados            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLANREDE()
	PLAnaDel(nil,nil,"3")
Return

Function PLAnaDel(oObj,aTabela,cTipo)
LOCAL aTabs	   := {}
LOCAL cFilter  := ""
LOCAL bButtBlo := {|oObjeto,aTabs| PLAnaDel(oObjeto,aTabs,"2") }
LOCAL nLinha   := 0
LOCAL cTabela  := ""
LOCAL cDbTipo  := AllTrim(TCGetDB())
LOCAL aButtons := {{"POSCLI"  ,{|oObjeto,aTabs| PLAnaDel(oObjeto,aTabs,"4") },STR0068}} //"Exclusao de todos os registros."
LOCAL ncount   := 1
LOCAL aFiles   := PLSCHKST("",.F.,.T.)
LOCAL cArquivo := ""
Local nI
DEFAULT oObj   := nil
DEFAULT aTabela:= {}
DEFAULT cTipo  := "1"

if cTipo == "1"

	BarGauge1Set(len(aFiles))
	for nI := 1 to len(aFiles)

        cArquivo := AllTrim(aFiles[nI,1])
		IncProcG1(STR0069 + cArquivo + " ] ") //"Verificando tabela: [ "
        ProcessMessage()

 	  	If Upper(SubStr(cArquivo,1,3))$"SIN/SX1/SX2/SX3/SX4/SX5/SX6/SX7/SX8/SX9/SXA/SXB/SXC/SXD/SXE/SXF/SXG"
       		loop
        Endif

		dbUseArea(.t.,"TOPCONN",cArquivo,'ARQ1')
		If NetErr()
		   loop
		Else
			ARQ1->(dbCloseArea())
		Endif

        dBSelectArea(Upper(SubStr(cArquivo,1,3)))

		cSql := "SELECT COUNT(*) CONTADOR FROM "+RetSqlName(Upper(SubStr(cArquivo,1,3)))
		cSql += " WHERE D_E_L_E_T_ = '*'"
		PLSQuery(cSQL,"PLCOUNT")

		If PLCOUNT->(!Eof()) .and. PLCOUNT->(CONTADOR) > 0
			aadd(aTabs,{Upper(SubStr(cArquivo,1,3)),Posicione("SX2",1,Upper(SubStr(cArquivo,1,3)),"X2_NOME"),alltrim(str(PLCOUNT->(CONTADOR)))})
		Endif

		&(Upper(SubStr(cArquivo,1,3))+"->(DbCloseArea())")

		PLCOUNT->(DbCloseArea())

	next

	If Len(aTabs) > 0
		PLSCRIGEN(aTabs,{ {STR0059,"@C",030},{STR0070,"@C",150} ,{STR0071,"@C",030} }, STR0072,.T.,NIL,NIL,aButtons,nil,nil,nil,nil,bButtBlo,aTabs) //"Tabela"###"Descricao"###"Registros deletados"###"Tabelas e Registros deletados."
	Else
	    MsgAlert(STR0073) //"Nao foram encontrados registros deletados na base de dados."
	Endif

Elseif cTipo == "2"
    nLinha := oObj:nAt
	If Len(oObj:aArray[nLinha]) >= 1
		cTabela  := alltrim(oObj:aArray[nLinha][1])
		If valType(cTabela) == 'C' .and. MsgYesNo(STR0074+cTabela+"] ?")  //"Deseja excluir os registros deletados da tabela ["
			TCSQLEXEC("DELETE FROM "+RetSQLName(cTabela)+" WHERE D_E_L_E_T_ = '*'")
			If cDbTipo == "ORACLE"
	        		TCSQLExec("COMMIT")
	  		Endif
	  		oObj:aArray[nLinha][3] := 0
		Endif
	Endif
Elseif cTipo == "3"

	Proc2BarGauge( { || PLAnaDel(nil,nil,"1")},STR0075) //"Processamento de registros deletados."

Elseif cTipo == "4"

	If MsgYesNo(STR0076) //"Deseja excluir os registros deletados do banco de dados ? Esta operacao pode ser demorada..."
		For nI := 1 to Len (aFiles)

	        cArquivo := AllTrim(aFiles[nI,1])

	 	  	If Upper(SubStr(cArquivo,1,3))$"SIN/SX1/SX2/SX3/SX4/SX5/SX6/SX7/SX8/SX9/SXA/SXB/SXC/SXD/SXE/SXF/SXG"
	       		loop
	        Endif

			dbUseArea(.t.,"TOPCONN",cArquivo,'ARQ1')
			If NetErr()
			   loop
			Else
				ARQ1->(dbCloseArea())
			Endif

	        dBSelectArea(Upper(SubStr(cArquivo,1,3)))

			TCSQLEXEC("DELETE FROM "+RetSQLName(Upper(SubStr(cArquivo,1,3)))+" WHERE D_E_L_E_T_ = '*'")
			If cDbTipo == "ORACLE"
		 		TCSQLExec("COMMIT")
		 	Endif

			&(Upper(SubStr(cArquivo,1,3))+"->(DbCloseArea())")

		Next
		Final(STR0077) //"Todos registros deletados foram excluidos do banco de dados. O protheus deve ser reiniciado."
	Endif
Endif

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PlsDeReDel³ Autor ³ Daher				 ³ Data ³ 03.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Faz o delete dos registros deletados da base               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PlsDeReDel(aAlias)
LOCAL cAlias   := ""
LOCAL cQuery   := ""
LOCAL nMin     := 0
LOCAL nMax     := 0
LOCAL cChave   := ""
LOCAL nI	   := 0
LOCAL nX	   := 0
DEFAULT aAlias := {}

If Len(aAlias) > 0
	For nI:=1 to Len(aAlias)
		cAlias := upper(aAlias[nI])
		cQuery := "SELECT MIN(R_E_C_N_O_) MINRECNO,"
		cQuery +=       "MAX(R_E_C_N_O_) MAXRECNO "
		cQuery += "FROM "+RetSqlName(cAlias)+" "+cAlias
		cQuery += " WHERE "+cAlias+"."+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
		cQuery +=       cAlias+".D_E_L_E_T_ = '*'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"DELE")

		//Pega o registro minimo e máximo do range de deleção
		nMax := DELE->MAXRECNO
		nMin := DELE->MINRECNO
		dbCloseArea()
		dbSelectArea(cAlias)

		//³Monta a string de execucao no banco³

		cQuery := "DELETE FROM "+RetSqlName(cAlias)+" "
		cQuery += " WHERE "+cAlias+"_FILIAL='"+xFilial(cAlias)+"' AND "
		cQuery +=       "D_E_L_E_T_='*' AND "

		//Executa a string de execucao no banco para os proximos 1024 registro a fim de nao estourar o log do SGBD³

		For nX := nMin To nMax STEP 1024
			cChave := " R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+1023,10,0)+""
			TcSqlExec(cQuery+cChave)
		Next nX

		dbSelectArea(cAlias)
		dbCloseArea()
		ChkFile(cAlias,.F.)
	Next
Endif

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSRgAtWeb³ Autor ³ Tulio Cesar          ³ Data ³ 15.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna regime de atendimento para atendimento na web      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSRgAtWeb(dData,cHora,cTipPre)
LOCAL cTipo   := "1"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³cTipo "1" Normal															 ³
//³	     "2" Emergencia por ser um hospital									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipPre == GetNewPar("MV_PLSTPHS","HOS")
   cTipo := "2"
Else
   BAS->(DbSetOrder(1))
   If BAS->(MsSeek(xFilial("BAS")))
      While ! BAS->(Eof()) .And. BAS->BAS_FILIAL == xFilial("BAS")
            If ( Dow(dData) == Val(BAS->BAS_DIASEM) ) .Or. ( PLSFeriado(dData, .T., BB8->BB8_CODIGO, BB8->BB8_CODLOC ) .And. BAS->BAS_DIASEM == "8" ) //Registro na BB8 fica posicionado, logo, posso passar RDA e Local
               BAR->(DbSetOrder(1))
               If BAR->(MsSeek(xFilial("BAR")+BAS->BAS_CODIGO))
                  If ( cHora >= BAR->BAR_HORINI .And. cHora <= BAR->BAR_HORFIN ) .And. ;
                     ( ( dtos(dData) >= dtos(BAR->BAR_VIGINI) ) .And. ( dtos(dData) <= dtos(BAR->BAR_VIGFIN) .Or. Empty(BAR->BAR_VIGFIN) ) )
                     cTipo := "2" //Emergencia
                     Exit
                  Endif
               Endif
            Endif
      BAS->(DbSkip())
      Enddo
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da Funcaoc															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cTipo)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSRETAULI³ Autor ³ Tulio Cesar          ³ Data ³ 15.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna dados de uma liberacao em aberto.  				   ³±±
±± cAltera: se pode alterar alguns campos após Autorização                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSRETAULI(cMatricUsr,cNumAut,cTp,cRdaExec,cCodLoc,cCodEsp,cCodPRFExe,cLocalExec,lWeb,aRda,aUsr,cTipo,cEspSol,cEspExe,cAltera)
LOCAL nI		 := 0
LOCAL nQtdUs	 := 0
LOCAL nVlrCon	 := 0
LOCAL nVlrTPF	 := 0
LOCAL lFound   	 := .F.
LOCAL lContinua  := .T.
LOCAL lTrtExe	 := .F.
LOCAL lChkExe	 := .T.
LOCAL lHaveOne	 := .F.
LOCAL cMsgCriEsp := ""
LOCAL dDatPro    := dDataBase
LOCAL lLogExe    := IiF(FindFunction("PLSLGEXE"),PLSLGEXE(),.F.)
LOCAL cMsg	   	 := ""
LOCAL cOpeSol	 := ""
LOCAL cProSol	 := ""
LOCAL cNomeSol 	 := ""
LOCAL cCodSigSol := ""
LOCAL cNumCrSol  := ""
LOCAL cEstSigSol := ""
LOCAL cOpeExe	 := ""
LOCAL cProExe	 := ""
LOCAL cNomeExe 	 := ""
LOCAL cCodSigExe := ""
LOCAL cNumCrExe  := ""
LOCAL cEstSigExe := ""
LOCAL cMacroIte  := ""
LOCAL cBE2Valid  := "0"
LOCAL cTipoU	 := "1"
LOCAL cFilLog    := "PLSTREXE.LOG"
LOCAL cMacro     := Iif(cTp=="L","BEA->BEA_TIPO " + Iif(cTipo<="2","<=","=") + "'"+cTipo+"' .And. BEA->BEA_STATUS <> '5' .And. BEA->BEA_ORIGEM == '2' .And. BEA->BEA_STALIB == '1' .And. BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO) == '"+cMatricUsr+"'","1=1")
LOCAL cMacroA    := IIF(cAltera == "Altcmp", "BEA->BEA_TIPO <='2' .AND. BEA->BEA_STATUS <> '5'", "") //Iif(cTp=="L","BEA->BEA_TIPO " + Iif(cTipo<="2","<=","=") + "'"+cTipo+"' .And. BEA->BEA_STATUS <> '5' .And. BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO) == '"+cMatricUsr+"'","1=1")
LOCAL cTransNum  := "@R !!!!.!!!!.!!-!!!!!!!!"
LOCAL cTransMat  := "@R !!!!.!!!!.!!!!!!-!!-!"
LOCAL cTissVer	 := PLSTISSVER(cRdaExec)
LOCAL aRetExec   := {}
LOCAL aCabec   	 := {}
LOCAL aItens   	 := {}
LOCAL aCriticas	 := {}
LOCAL aDadUsr    := {}
LOCAL aDadRDA    := {}
LOCAL aRetFun    := {}
LOCAL aRetCri  	 := {}
LOCAL aCriGer    := {}
LOCAL lIntercambio := .F.
LOCAL cNomPla    := ""
LOCAL dDtVldCar  := CTOD("")
LOCAL cCarSaud   := ""
DEFAULT cTipo      := "1"
DEFAULT cMatricUsr := ""
DEFAULT cNumAut    := ""
DEFAULT cRdaExec   := ""
DEFAULT cCodLoc    := ""
DEFAULT cCodEsp	   := ""
DEFAULT cCodPRFExe := ""
DEFAULT cLOCALExec := "1"
DEFAULT lWeb	   := .T.
DEFAULT aRda	   := {}
DEFAULT aUsr	   := {}
DEFAULT cEspSol   := ""
DEFAULT cEspExe   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Primeira verificacao de matricula de usuario de intercambio (cMatricUsr preenchido)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
If  !BA1->( MsSeek( xFilial("BA1")+AllTrim(cMatricUsr) ) )
    BA1->( DbSetOrder(5) )//BA1_FILIAL + BA1_MATANT + BA1_TIPANT
    If !BA1->( MsSeek( xFilial("BA1")+AllTrim(cMatricUsr) ) )
        If  SubStr(cMatricUsr,1,4) <> PLSINTPAD()
            lIntercambio := .T.
         Endif
    Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se na web ou nao															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lWeb
  cMacroIte := Iif(cTp=="L","BE2->BE2_SALDO > 0 .And. BE2->BE2_STATUS == '1'","1=1")
Else
  cMacroIte := Iif(cTp=="L","BE2->BE2_STATUS == '1'","1=1")
EndIf
IF ( cAltera == "Altcmp" )   //Alteração de alguns campos na guia
  cMacroIte := Iif(cTp=="L","BE2->BE2_STATUS == '1'","1=1")
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a chave																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cNumAut)
	nIndex := 1 //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT
	cChave := cNumAut
Else
	nIndex := 10 //BEA_FILIAL + BEA_OPEMOV+ BEA_OPEUSR + BEA_CODEMP + BEA_MATRIC + BEA_TIPREG + BEA_DIGITO + BEA_ORIGEM
	cChave := PlsIntPad()+cMatricUsr+"2"
EndIf
If lLogExe
   PlsLogFil("",cFilLog)
   PlsLogFil("PLSRETAULI - " + ;
             "cMatricUsr[" + cMatricUsr + "] " + ;
             "cNumAut[" + cNumAut + "] " + ;
             "cTp[" + cTp + "] " + ;
             "cRdaExec[" + cRdaExec + "] " + ;
             "cCodLoc[" + cCodLoc + "] " ,cFilLog)
   PlsLogFil("",cFilLog)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for liberacao															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTp = "L"
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Dados do usuatio															   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Len(aUsr)==0
	   aRetFun := PLSDADUSR(cMatricUsr,cTipoU,.F.,dDatPro,nil,nil,nil)
	   If aRetFun[1]
	      aUsr := PLSGETUSR()
	   Else
	      If lWeb
			  For nI:=1 To Len(aRetFun[2])
			    cMsg += aRetFun[2,nI,1]+" - "+AllTrim(aRetFun[2,nI,2])+Iif(nI!=1," - "+AllTrim(aRetFun[2,nI,3]),"")+Chr(13)+Chr(10)
			  Next
		  Else
			  aCriticas := aRetFun[2]
		  EndIf
	      lContinua := .F.
	   EndIf
   EndIf
   If Len(aRda)==0
	   If lContinua

		  BB8->( MsSeek(xFilial("BB8")+cRdaExec+PlsIntPad()+cCodLoc) )
		  lTrtExe := Iif(BB8->BB8_TRTEXE=='1',.T.,.F.)

	      aRetFun := PLSDADRDA(PlsIntPad(),cRdaExec,"1",dDatPro,cCodLoc,cCodEsp,,,,lTrtExe)
	      If aRetFun[1] .Or. lTrtExe
	         aRda := PLSGETRDA()
	      Else
	         If lWeb
				For nI:=1 To Len(aRetFun[2])
				    cMsg += aRetFun[2,nI,1]+" - "+AllTrim(aRetFun[2,nI,2])+Iif(nI!=1," - "+AllTrim(aRetFun[2,nI,3]),"")+Chr(13)+Chr(10)
				Next
		     Else
			     aCriticas := aRetFun[2]
		     EndIf
	         lContinua := .F.
	      EndIf
	   EndIf
   Else
		lTrtExe := Iif( Len(aRda)>=24,Iif(aRda[24]=='1',.T.,.F.) ,.F.)
   EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o indice para pesquisa por matricula existe						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SIX->(DbSetOrder(1))
If lContinua .And. SIX->(MsSeek("BEAA"))
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona no cabecalho               									   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BEA->( DbSetOrder(nIndex) )
   If BEA->( MsSeek(xFilial("BEA")+cChave) ) .And. ( IIF(!Empty(cMacroA), &cMacroA, &cMacro) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	//³ Segunda verificacao de matricula de usuario de intercambio (cMatricUsr vazio)   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lIntercambio
			BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
			If !BA1->( MsSeek( xFilial("BA1")+AllTrim(BEA->BEA_MATANT)))
				BA1->( DbSetOrder(5) )//BA1_FILIAL + BA1_MATANT + BA1_TIPANT
				If BA1->( MsSeek( xFilial("BA1")+AllTrim(BEA->BEA_MATANT)))
					If  SubStr(AllTrim(BEA->BEA_MATANT),1,4) <> PLSINTPAD()
						lIntercambio := .T.
					Endif
				Endif
			EndIf
		Endif

	  If !Empty(DToS(BEA->BEA_VALSEN)) .And. BEA->BEA_VALSEN < dDataBase .And. PLSPOSGLO(BEA->BEA_OPEMOV,__aCdCri09S[1],__aCdCri09S[2],,,) .And. GetNewPar("MV_PLGSENW",".T.") == .T.
	  	lContinua := .f.
	  	cMsg := __aCdCri09S[1] +" - "+ __aCdCri09S[2] + Chr(13)+Chr(10) + Chr(13)+Chr(10)//"09P" - "Quantidade de dias permitido para execução da guia ultrapassado"
	  	cMsg += STR0238 + " - " + Transform(BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT),cTransNum)  + Chr(13)+Chr(10)//Guia Liberacao
	  	cMsg += STR0239 + " - " + Transform(BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO),cTransMat) + Chr(13)+Chr(10)//Matricula do Usuario
	  	cMsg += STR0240 + " - " + AllTrim(BEA->BEA_NOMUSR) + Chr(13)+Chr(10)//Nome do Usuario
	  	cMsg += STR0028 + " - " + DtoC(BEA->BEA_VALSEN)

	  EndIf

      If lContinua .And. lWeb
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Ordem																		  ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  BAU->( DbSetOrder(1) )//BAU_FILIAL + BAU_CODIGO
		  BB0->( DbSetOrder(1) )//BB0_FILIAL + BB0_CODIGO
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Posiciona na rda															  ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  If !BAU->( MsSeek(xFilial("BAU")+BEA->BEA_CODRDA) )
			  cMsg := STR0080+BEA->BEA_CODRDA //"Rda nao encontrada ->"
		  Else
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Solicitante																  ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  If !BB0->( MsSeek(xFilial("BB0")+Iif(!Empty(BEA->BEA_CDPFSO),BEA->BEA_CDPFSO,BAU->BAU_CODBB0)) )
				  If cTp=="L"
					  cMsg := STR0081+" ->"+BEA->BEA_CDPFSO //"Solicitante nao encontrado"
				  EndIf
			  Else
				  cOpeSol	 := BB0->BB0_CODOPE
				  cProSol    := BB0->BB0_CODIGO
				  cNomeSol 	 := BB0->BB0_NOME
				  cCodSigSol := BB0->BB0_CODSIG
				  cNumCrSol  := BB0->BB0_NUMCR
				  cEstSigSol := BB0->BB0_ESTADO
			  EndIf
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Executante																  ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  If BB0->( MsSeek(xFilial("BB0")+BEA->BEA_CDPFRE) )
				  cOpeExe	 := BB0->BB0_CODOPE
				  cProExe    := BB0->BB0_CODIGO
				  cNomeExe 	 := BB0->BB0_NOME
				  cCodSigExe := BB0->BB0_CODSIG
				  cNumCrExe  := BB0->BB0_NUMCR
				  cEstSigExe := BB0->BB0_ESTADO
			  EndIf
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Informacao da solicitacao													  ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  BAQ->( DbSetOrder(1) )
			  BAQ->( MsSeek( xFilial("BAQ")+BEA->(BEA_OPEMOV+BEA_CODESP) ) )

			  BB8->( DbSetOrder(1) )
			  BB8->( MsSeek( xFilial("BB8")+BEA->(BEA_CODRDA+BEA_OPEMOV+BEA_CODLOC) ) )
		  EndIf
	  EndIf
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ cabecalho																	  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  If Empty(cMsg)
		  BA3->( DbSetOrder(1) ) //BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
		  If BA3->( MsSeek( xFilial("BA3")+BEA->(BEA_OPEMOV+BEA_CODEMP+BEA_MATRIC) ) )
			  BI3->( DbSetOrder(1) )//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
			  BI3->( MsSeek( xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA) ) )
			  cNomPla := BI3->BI3_NREDUZ
		  EndIf
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Validade da Carteirinha													  ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  BA1->( DbSetOrder(2) )//BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
		  If BA1->( MsSeek( xFilial("BA1")+BEA->(BEA_OPEMOV+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG) ) )
			  dDtVldCar := BA1->BA1_DTVLCR
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Validade da Carteirinha													  ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  BTS->( DbSetOrder(1) ) //BTS_FILIAL + BTS_MATVID
			  If BTS->( MsSeek(xFilial("BTS")+BA1->BA1_MATVID) ) .And. BTS->(FieldPos("BTS_NRCRNA")) > 0
			     cCarSaud :=  BTS->BTS_NRCRNA
			  EndIf
		  EndIf

	      If lContinua .And. lWeb
		      aCabec := {BEA->BEA_CODRDA,;														//1-cRda
		       			 Posicione("BA0",1,xFilial("BA0")+BEA->BEA_OPEMOV,"BA0_SUSEP"),; 		//2-cRegAns
		      			 BAU->BAU_NOME,;   														//3-cNomeRda
		      			 BAU->BAU_CPFCGC,;   													//4-cCnpfCpfSol
						 BB8->BB8_CNES,;   														//5-cCnesSol
						 IiF(BB8->(FieldPos("BB8_TIPLOG"))>0,AllTrim(BB8->BB8_TIPLOG),""),;	//6-Tipo de Logradouro
						 AllTrim(BB8->BB8_END),;   												//7-Endereco
						 IiF(BB8->(FieldPos("BB8_NR_END"))>0,AllTrim(BB8->BB8_NR_END),""),;	//8-Numero
						 IiF(BB8->(FieldPos("BB8_COMEND"))>0,AllTrim(BB8->BB8_COMEND),""),;	//9-Complemento
						 Posicione("BID",1,xFilial("BID")+BB8->BB8_CODMUN,"BID_DESCRI") ,;		//10-Municipio
						 BB8->BB8_BAIRRO,;   													//11-Bairro
						 BB8->BB8_EST,;   														//12-Estado
						 BB8->BB8_CODMUN,;   													//13-IBGE
						 BB8->BB8_CEP,;   														//14-Cep
						 BB8->BB8_TEL,;   														//15-Tel
		       			 BEA->BEA_DATPRO,;														//16-dDtAut
		       			 BEA->BEA_HORPRO,;														//17-cHorAut
		      			 BEA->BEA_SENHA,;  	   													//18-cSenha
		      			 BEA->BEA_VALSEN,;														//19-dDtValid
		       			 BEA->BEA_DATSOL,;														//20-dDtSolicit
		       			 BEA->BEA_HORSOL,;														//21-cHrSolicit
		       			 Iif(cTissVer>='3',AllTrim(BEA->BEA_TIPADM),IF(AllTrim(BEA->BEA_TIPADM) $ GetNewPar("MV_PLSCDIU","4,5"),"U","E")),;//22-cCarSolicit
		       			 BEA->BEA_CID,;															//23-cCid
						 cProSol,; 	   															//24-cProSol
						 cOpeSol,; 		   														//25-Operadora solicitante
						 cNomeSol,; 		   													//26-cNomeSol
						 cCodSigSol,;  		   													//27-cCodSigSol
						 cNumCrSol,; 		   													//28-cNumCrSol
						 cEstSigSol,; 		   													//29-cEstSigSol
						 BEA->BEA_CODESP+BAQ->BAQ_CBOS,;										//30-cCbosSol ESPECIALIDADE
						 AllTrim(BAQ->BAQ_DESCBO),;												//31-Descricao da ESPECIALIDADE
						 cProExe,; 	   															//32-cProExe
						 cOpeExe,; 		   														//33-Operadora Executante
						 cNomeExe,; 		   													//34-cNomeExe
						 cCodSigExe,;  		   													//35-cCodSigExe
						 cNumCrExe,; 		   													//36-cNumCrExe
						 cEstSigExe,; 		   													//37-cEstSigExe
						 AllTrim(BEA->BEA_MSG01+BEA->BEA_MSG02),;								//38-Observacao
						 Iif(!Empty(BEA->BEA_MATANT).and. lIntercambio,AllTrim(BEA->BEA_MATANT),AllTrim(BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO)) ),;//39-Matricula
						 BEA->BEA_NOMUSR,;                                                 		//40-Nome do usuario
						 BEA->BEA_STATUS,;  										            //41-Status da autorizacao
						 BEA->(BEA_INDCLI+BEA_INDCL2),;											//42-Indicacao de Cliente
						 BEA->BEA_ORIGEM,;														//43-Se e uma liberacao ou
						 BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV),;		//44-Chave BD6 Indice 6
						 BEA->BEA_TIPATO,;														//45-Tipo atendimento odontologico
						 BEA->BEA_TIPFAT,;														//46-Tipo de faturamento
						 BEA->BEA_NUMIMP,;														//47-Numero Impresso
						 '',;//48
						 '',;//49
						 0,;//50
						 '',;//51
						 '',;//52
						 '',;//53
						 '',;//54
						 '',;//55
						 '',;//56
						 '',;//57
						 CToD(""),;//58
						 0,;//59
						 '',;//60
						 '',;//61
						 '',;//62
						 '',;//63
						 '',;//64
						 '',;//65
						 '',;//66
						 '',;//67
						 '',;//68
						 Date(),;//69
						 CToD(""),;//70
						 '',;//71
						 '',;//72
						 '',;//73
						 '',;//74
						 cNomPla,;//75
						 dDtVldCar,;//76
						 cCarSaud,;//77
						 '',;//78
						 '',;//79
						 0,;//80
						 '',;//81
						 '',;//82
						 '',;//83
						 '',;//84
						 '',;//85
						 BEA->BEA_ATERNA,;//86
						 ctod(''),;//87
						 ctod(''),;//88
						 BEA->BEA_DTRLZ,;//89
						 BEA->BEA_DTRLZ2,;//90
						 BEA->BEA_DTRLZ3,;//91
						 BEA->BEA_DTRLZ4,;//92
						 BEA->BEA_DTRLZ5,;//93
						 BEA->BEA_DTRLZ6,;//94
						 BEA->BEA_DTRLZ7,;//95
						 BEA->BEA_DTRLZ8,;//96
						 BEA->BEA_DTRLZ9,;//97
						 BEA->BEA_DTRLZ1,;//98
						 BAU->BAU_GRALAU,;//99
						 BEA->BEA_TIPSAI,;//100
						 BEA->BEA_TIPCON,;//101
						 BEA->BEA_TIPATE,;//102
						 BEA->BEA_ESTEXE,;//103
						 BEA->BEA_REGEXE,;//104
						 BEA->BEA_SIGEXE,;//105
						 BEA->BEA_CODESP,;//106
						 BEA->BEA_CDPFRE,;//107
						 BEA->BEA_INDACI,;//108
						 BEA->BEA_PROATE}//109
		  EndIf
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Itens																		  ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  BD7->( DbSetOrder(1) )//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
	      BR8->( DbSetOrder(1) )//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
	      BE2->( DbSetOrder(1) )//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN
	      If BE2->( MsSeek(xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)) )
	         While ! BE2->( Eof() ) .And. BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT) == ;
	                                       xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Matriz de itens															    ³
					//³ execucao, testa se a RDA e executante podem executar o procedimento....	    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    cBE2Valid := "1"
                    cMsgCriEsp:= ""
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				    //³ Br8																		    ³
				    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    BR8->(MsSeek(xFilial("BR8")+BE2->(BE2_CODPAD+BE2_CODPRO)))
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				    //³ Validacao																	³
				    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    If cTp == "L"
                    	If FindFunction("PLLimpCCri")
	                       PLLimpCCri(.T.)
	                   	EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Checa se o executante pode executar											³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        aRetExec := PLSTratExe(BE2->BE2_CODPAD,BE2->BE2_CODPRO,.T.,.T.,.F.,cLocalExec,cCodPRFExe,;
                        					   NIL,aRda,aUsr,NIL,BE2->BE2_DATPRO,cCodEsp,cCodLoc,nil,;
                        					   nil,nil,cEspSol,cEspExe)

                        If ValType(aRetExec) == "A"
	                          If Len(aRetExec) >= 1 .And. ValType(aRetExec[1]) == "L"
	                             If !aRetExec[1]
	                              	cBE2Valid := "0"

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Pega as criticas															³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                                For nI:=1 To Len(aRetExec[2])
	                                	If !Empty(aRetExec[2,nI,1])
		                                	aRetCri := PLSRETCRI( AllTrim( aRetExec[2,nI,1] ) )
	    									AaDd(aCriGer,{ "["+allTrim(aRetExec[2,nI,7])+"] - "+aRetCri[1,1],PadR( AllTrim( aRetCri[1,2] ),75 ) } )
		                               	EndIf
		                               	AADD(aCriticas,aclone(aRetExec[2,nI]))
	                                Next
	                             EndIf
	                          Else
	                             cMsgCriEsp := STR0082 //"SIGAPLS -> Erro controlado PLSRETAULI chamada PLSTRATEXE. Confira informacoes geradas no PLSXMOV.LOG"
	                          EndIf
                        Else
	                          cMsgCriEsp := STR0082 //"SIGAPLS -> Erro controlado PLSRETAULI chamada PLSTRATEXE. Confira informacoes geradas no PLSXMOV.LOG"
                        EndIf
                    EndIf

                    If ! Empty(cMsgCriEsp)
                       cOnOut(cMsgCriEsp)
                    EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Validacao de itens															³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                If &cMacroIte
					   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Valor do procedimento caso guia odontologica								   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   If cTipo =='4'
					        cChkBD7 := xFilial("BD7")+BEA->( BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV ) + BE2->BE2_SEQUEN
					   		nQtdUs :=0
							nVlrCon:=0
							nVlrTPF:=0
						    If BD7->( MsSeek( cChkBD7 ) )
						   	    While !BD7->( Eof() ) .And. cChkBD7 == xFilial("BD7")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
							   		nQtdUs	+= BD7->BD7_REFTDE
									nVlrCon	+= BD7->BD7_VLRMAN
									nVlrTPF	+= BD7->BD7_VLRTPF
								BD7->( DbSkip() )
								EndDo
						    EndIf
					   EndIf
					   If cBE2Valid <> '0'
					        lHaveOne := .T. //tem pelo mnos um procedimento liberado
					   Endif
	                   AaDd(aItens,{		"S",;														//1  - Tipo de Servico (Servico ou OPM)
	                   					BE2->BE2_SEQUEN,; 				   							//2  - Sequencia
	                   					BE2->BE2_CODPAD,; 				   							//3  - Tabela
	                   				  	AllTrim(BE2->BE2_CODPRO),;   	   							//4  - Procedimento
	                   				 	AllTrim(BE2->BE2_DESPRO),; 									//5  - Descricao
	                   				 	AllTrim(Str(Iif(BE2->BE2_QTDSOL==0,BE2->BE2_QTDPRO,BE2->BE2_QTDSOL))),;//6  - Qtd Solicitada
	                   				 	AllTrim(Str(BE2->BE2_QTDPRO)),;							//7  - Qtd Autorizada
											IIf(BR8->(FieldPos("BR8_FABRIC"))>0,BR8->BR8_FABRIC,""),; 	//8  - Fabricante...
	                   				 	BE2->BE2_VLRAPR,;											//9  - Vlr Unitario
	                   				 	cBE2Valid,;                                                 //10 - podera ser exibido sim ou nao
	                   				 	BE2->BE2_NUMINT,;											//11 - Se e item de uma internacao
	                   				 	BE2->(Recno()),;											//12 - Recno
	                   				 	BE2->BE2_SALDO,;											//13 - Saldo
	                   				 	aRetExec,;													//14 - Matriz de tratamento do executante
	                   				 	BE2->BE2_NIVAUT,;											//15 - Nivel da Autorizacao
	                   				 	BE2->BE2_NIVCRI,;											//16 - Nivel da Critica
	                   				 	BE2->BE2_CHVNIV,;                                        	//17 - Chave do Nivel
	                   				 	AllTrim(BE2->BE2_DENREG)+'-'+AllTrim(BE2->BE2_DESREG),;   //18 - Dente - Descricao
	                   				 	AllTrim(BE2->BE2_FADENT)+'-'+AllTrim(BE2->BE2_FACDES),;   //19 - Face - Descricao
								   		nQtdUs,; 		                                       		//20 - Valor Us
										nVlrCon,; 													//21 - Valor Contratado
										nVlrTPF,;                                        			//22 - Valor Participacao
										Iif(BE2->BE2_STATUS=='1','S','N'),; 						//23 - Autorizado sim ou nao
	                   				 	AllTrim(BE2->BE2_DENREG),;    								//24 - Dente
	                   				 	AllTrim(BE2->BE2_FADENT),;    								//25 - Face
	                   				 	BE2->BE2_DATPRO,; 											//26 - Data do Evento
	                   				 	"",;    													//27
	                   				 	"",;    													//28
	                   				 	"",;														//29 - Grau de Participacao
	                   				 	"",;														//30 - Hora Inicio
										"",;                                           				//31 - Hora Fim
										"",;                                           				//32 - Via
										"",;                                           				//33 - Tec
										0,;                                           				//34 - Red Acre
										Iif( BE2->BE2_QTDSOL==0,BE2->BE2_QTDPRO,BE2->BE2_QTDSOL )*BE2->BE2_VLRAPR} )//35 - Valor apr total
					   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Criticas																	   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   If lWeb
						   BEG->( DbSetOrder(1) ) //BEG_FILIAL + BEG_OPEMOV + BEG_ANOAUT + BEG_MESAUT + BEG_NUMAUT + BEG_SEQUEN
						   If BEG->( MsSeek( xFilial("BEG")+BE2->(BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN) ) )
						     While !BEG->(Eof()) .And. BEG->(BEG_FILIAL+BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT+BEG_SEQUEN) == BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN)
								   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								   //³ Matriz de itens															   ³
								   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				                   AaDd(aCriticas,{	AllTrim(BEG->BEG_SEQUEN),; //Sequencia
				                   					AllTrim(BEG->BEG_CODGLO),; //Codigo Glosa
				                   					AllTrim(BEG->BEG_DESGLO),; 	//Tabela
				                   					AllTrim(BEG->BEG_INFGLO)} )	//Procedimento
					         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					         //³ Skip																		 ³
					         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					         BEG->( DbSkip() )
					         EndDo
					       EndIf
					   EndIf
	                EndIf
			        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			        //³ Skip																		³
			        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                BE2->( DbSkip() )
	          Enddo
	      EndIf
 	  EndIf
   EndIf
EndIf

lFound := Len(aItens) > 0 .and. lHaveOne

If BEA->BEA_STALIB == "2" 
	cMsg := STR0248 //Esta guia não possui procedimentos com saldo disponível
EndIf 

//Limpo as mensagens e possiveis críticas existenes, pois queremos apenas os valores em tela, sem nenhuma validação,
//pois somente alguns campos não críticos são passíveis de alteração.
IF (cAltera == "Altcmp")
	cMsg 	:= ""
	aCriticas 	:= {}
	aCriGer		:= {}
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da Funcao															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {lFound,cMsg,aCabec,aItens,aCriticas,aCriGer,BEA->(Recno()),BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) } )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSDADINT ³ Autor ³ Alexander Santos     ³ Data ³ 04.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna dados de uma internacao							   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSDADINT(cNumAut,lCab,TipoAut)
LOCAL nQtdUs	 := 0
LOCAL nVlrCon	 := 0
LOCAL nVlrTPF	 := 0
LOCAL lFound   	 := .F.
LOCAL cCarSaud	 := ""
LOCAL cNomPla	 := ""
LOCAL cMsg	   	 := ""
LOCAL cOpeSol	 := ""
LOCAL cProSol	 := ""
LOCAL cNomeSol 	 := ""
LOCAL cCodSigSol := ""
LOCAL cNumCrSol  := ""
LOCAL cEstSigSol := ""
LOCAL cOpeExe	 := ""
LOCAL cProExe	 := ""
LOCAL cNomeExe 	 := ""
LOCAL cCodSigExe := ""
LOCAL cNumCrExe  := ""
LOCAL cEstSigExe := ""
LOCAL cBEJValid  := "1"
LOCAL cCGCSolT	 := ""
LOCAL cNomeSolT	 := ""
LOCAL cCnesSolT	 := ""
LOCAL cRdaSolT	 := ""
LOCAL cProfSolT  := ""
LOCAL cOpeSolT   := ""
LOCAL cDesStaAut := ""
LOCAL dDtVldCar	 := CToD("")
LOCAL aRetBox	 := {}
LOCAL aRetExec   := {}
LOCAL aCabec   	 := {}
LOCAL aItens   	 := {}
LOCAL aCriticas	 := {}

DEFAULT cNumAut    	:= ""
DEFAULT lCab		:= .F.
DEFAULT TipoAut		:= 'L'
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cabecalho               									    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BE4->( DbSetOrder(2) )//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
If BE4->( MsSeek(xFilial("BE4")+cNumAut) )
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Posiciona no bea referente												  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  BEA->( DbSetOrder(6) )//BEA_FILIAL + BEA_OPEINT + BEA_ANOINT + BEA_MESINT + BEA_NUMINT + DTOS(BEA_DATPRO) + BEA_HORPRO
  BEA->( MsSeek( xFilial("BEA")+BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT) ) )
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifica se ainda existe registro sem participacao						  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  //o tratamento de saldo no BD7 ainda nao esta implementado na versao 11 - DAHER 06/09/2013
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Procura a rda solicitada													  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  cCGCSolT := BE4->BE4_CGCRDA
  If !Empty(cCGCSolT)
	  BAU->( DbSetOrder(4) )//BAU_FILIAL + BAU_CPFCGC
	  If !BAU->( MsSeek(xFilial("BAU")+cCGCSolT) )
			cMsg := STR0080+STR0139+cCGCSolT+"]" //"Rda nao encontrada ->"
	  Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dados do solicitado = executante											³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cRdaSolT  := BAU->BAU_CODIGO
			cCGCSolT  := BAU->BAU_CPFCGC
			cNomeSolT := BAU->BAU_NREDUZ
			cCnesSolT := BAU->BAU_CNES
			cProfSolT := BAU->BAU_CODBB0
			cOpeSolT  := Iif(Empty(BAU->BAU_CODOPE),PlsIntPad(),BAU->BAU_CODOPE)
 	  EndIf
  EndIf
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Ordem																		  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  BAU->( DbSetOrder(1) )//BAU_FILIAL + BAU_CODIGO
  BB0->( DbSetOrder(1) )//BB0_FILIAL + BB0_CODIGO
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Posiciona na rda															  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  If !BAU->( MsSeek(xFilial("BAU")+BE4->BE4_CODRDA) )
	  cMsg := STR0080+BE4->BE4_CODRDA //"Rda nao encontrada ->"
  Else
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Solicitante																  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  If !BB0->( MsSeek(xFilial("BB0")+Iif(!Empty(BE4->BE4_CDPFSO),BE4->BE4_CDPFSO,BAU->BAU_CODBB0)) )
		  cMsg := STR0081+" ->"+BE4->BE4_CDPFSO //"Solicitante nao encontrado"
	  Else
		  cOpeSol	 := BB0->BB0_CODOPE
		  cProSol    := BB0->BB0_CODIGO
		  cNomeSol 	 := BB0->BB0_NOME
		  cCodSigSol := BB0->BB0_CODSIG
		  cNumCrSol  := BB0->BB0_NUMCR
		  cEstSigSol := BB0->BB0_ESTADO
	  EndIf
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Executante																  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  If BB0->( MsSeek(xFilial("BB0")+BE4->BE4_CDPFRE) )
		  cOpeExe	 := BB0->BB0_CODOPE
		  cProExe    := BB0->BB0_CODIGO
		  cNomeExe 	 := BB0->BB0_NOME
		  cCodSigExe := BB0->BB0_CODSIG
		  cNumCrExe  := BB0->BB0_NUMCR
		  cEstSigExe := BB0->BB0_ESTADO
	  EndIf
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Informacao da solicitacao													  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  BAQ->( DbSetOrder(1) )
	  BAQ->( MsSeek( xFilial("BAQ")+BE4->(BE4_CODOPE+BE4_CODESP) ) )

	  BB8->( DbSetOrder(1) )
	  BB8->( MsSeek( xFilial("BB8")+BE4->(BE4_CODRDA+BE4_CODOPE+BE4_CODLOC) ) )
  EndIf
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Status da guia															  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  aRetBox := RetSx3Box(  Posicione('SX3',2,"BE4_STATUS",'X3_CBOX') ,,,Val(BE4->BE4_STATUS) )

  If (nPos := AsCan( aRetBox , {|x| AllTrim(x[2]) == BE4->BE4_STATUS} ))>0
		cDesStaAut:= aRetBox[nPos,3]
  EndIf
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Plano do usuario															  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  BA3->( DbSetOrder(1) ) //BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
  If BA3->( MsSeek( xFilial("BA3")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC) ) )
	  BI3->( DbSetOrder(1) )//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
	  BI3->( MsSeek( xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA) ) )
	  cNomPla := BI3->BI3_NREDUZ
  EndIf
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Validade da Carteirinha													  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  BA1->( DbSetOrder(2) )//BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
  If BA1->( MsSeek( xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO) ) )
	  dDtVldCar := BA1->BA1_DTVLCR
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Validade da Carteirinha													  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  BTS->( DbSetOrder(1) ) //BTS_FILIAL + BTS_MATVID
	  If BTS->( MsSeek(xFilial("BTS")+BA1->BA1_MATVID) ) .And. BTS->(FieldPos("BTS_NRCRNA")) > 0
	     cCarSaud :=  BTS->BTS_NRCRNA
	  EndIf
  EndIf
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Se ja existe evolucao														  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  lFindEvo := BQV->( MsSeek(xFilial("BQV")+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)) )
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ cabecalho																	  ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  If Empty(cMsg)
      aCabec := {BE4->BE4_CODRDA,;															 //1-cRda
       			 Posicione("BA0",1,xFilial("BA0")+BE4->BE4_CODOPE,"BA0_SUSEP"),; 			 //2-cRegAns
      			 BAU->BAU_NOME,;   															 //3-cNomeRda
      			 BAU->BAU_CPFCGC,;   														 //4-cCnpfCpfSol
				 BB8->BB8_CNES,;   															 //5-cCnesSol
				 IiF(BB8->(FieldPos("BB8_TIPLOG"))>0,AllTrim(BB8->BB8_TIPLOG),""),;		 //6-Tipo de Logradouro
				 AllTrim(BB8->BB8_END),;   													 //7-Endereco
				 IiF(BB8->(FieldPos("BB8_NR_END"))>0,AllTrim(BB8->BB8_NR_END),""),;		 //8-Numero
				 IiF(BB8->(FieldPos("BB8_COMEND"))>0,AllTrim(BB8->BB8_COMEND),""),;		 //9-Complemento
				 Posicione("BID",1,xFilial("BID")+BB8->BB8_CODMUN,"BID_DESCRI") ,;			 //10-Municipio
				 BB8->BB8_BAIRRO,;   														 //11-Bairro
				 BB8->BB8_EST,;   															 //12-Estado
				 BB8->BB8_CODMUN,;   														 //13-IBGE
				 BB8->BB8_CEP,;   															 //14-Cep
				 BB8->BB8_TEL,;   															 //15-Tel
       			 BE4->BE4_DTDIGI,;															 //16-dDtAut
       			 Iif(!Empty(BE4->BE4_HORPRO),Left(BE4->BE4_HORPRO,2)+":"+Right(Alltrim(BE4->BE4_HORPRO),2),Left(Time(),5)),;//17-cHorAut       			 
      			 BE4->BE4_SENHA,;  	   														 //18-cSenha
      			 BEA->BEA_VALSEN,;															 //19-dDtValid
       			 BEA->BEA_DATSOL,;															 //20-dDtSolicit
       			 Iif(!Empty(BEA->BEA_HORSOL),Left(BEA->BEA_HORSOL,2)+":"+Right(BEA->BEA_HORSOL,2),''),;//21-cHrSolicit
       			 Iif(AllTrim(BE4->BE4_TIPADM) $ GetNewPar("MV_PLSCDIU","4,5"),"U","E"),;	 //22-cCarSolicit
       			 BE4->BE4_CID,;																 //23-cCid
				 cProSol,; 	   																 //24-cProSol
				 cOpeSol,; 		   															 //25-Operadora solicitante
				 cNomeSol,; 		   														 //26-cNomeSol
				 cCodSigSol,;  		   														 //27-cCodSigSol
				 cNumCrSol,; 		   														 //28-cNumCrSol
				 cEstSigSol,; 		   														 //29-cEstSigSol
				 BE4->BE4_CODESP+BAQ->BAQ_CBOS,;											 //30-cCbosSol ESPECIALIDADE
				 AllTrim(BAQ->BAQ_DESCBO),;													 //31-Descricao da ESPECIALIDADE
				 cProExe,; 	   																 //32-cProExe
				 cOpeExe,; 		   															 //33-Operadora Executante
				 cNomeExe,; 		   														 //34-cNomeExe
				 cCodSigExe,;  		   														 //35-cCodSigExe
				 cNumCrExe,; 		   														 //36-cNumCrExe
				 cEstSigExe,; 		   														 //37-cEstSigExe
				 AllTrim(BE4->BE4_MSG01+BE4->BE4_MSG02),;									 //38-Observacao
				 AllTrim(BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO)),;  //39-Matricula
				 BE4->BE4_NOMUSR,;                                                 			 //40-Nome do usuario
				 BE4->BE4_STATUS,;  										            	 //41-Status da autorizacao
				 BE4->(BE4_INDCLI+BE4_INDCL2),;												 //42-Indicacao de Cliente
				 BEA->BEA_ORIGEM,;															 //43-Se e uma liberacao ou
				 BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO),;	 					//44-Chave BD6 Indice 6
				 BEA->BEA_TIPATO,;															 //45-Tipo atendimento odontologico
				 BE4->BE4_TIPFAT,;															 //46-Tipo de faturamento
				 BE4->BE4_NUMIMP,;															 //47-Numero Impresso
				 BE4->BE4_TIPINT,;															 //48-Tipo de Internacao
				 BE4->BE4_REGINT,;															 //49-Regime da Internacao
				 BE4->BE4_DIASSO,;															 //50-Qtd Diarias Solicitadas
				 BE4->BE4_TIPDOE,;															 //51-Tipo de Doenca
				 AllTrim(Str(BE4->BE4_TPODOE)),;											 //52-Tempo Doenca
				 BE4->BE4_UTPDOE,;															 //53-Unidade Doenca
				 BE4->BE4_INDACI,;															 //54-Indicacao de Acidente
				 BE4->BE4_CIDSEC,;															 //55-Cid2
				 BE4->BE4_CID3,;															 //56-Cid3
				 BE4->BE4_CID4,;															 //57-Cid4
				 BE4->BE4_PRVINT,;															 //58-Data Prev Adm Hosp
				 BE4->BE4_DIASIN,;															 //59-Diarias Autorizadas
				 BE4->BE4_PADINT,;											 				 //60-Tipo de Acomodacao
                 BE4->BE4_PADCON,;															 //61-Padrao de Conforto
				 cCGCSolT,;																	 //62-Cgc Rda Solicitada
				 cNomeSolT,;																 //63-Nome Rda Solicitada
				 cCnesSolT,;	  													 		 //64-Cnes Rda Solicitada
				 AllTrim( Posicione("BI4",1,xFilial("BI4")+BE4->BE4_PADINT,"BI4_DESCRI") ),;//65-Descricao de Tipo de Acomodacao
				 cRdaSolt,;																	 //66-Codigo Rda Solicitada
				 cProfSolT,;																 //67-Codigo do Profissional
				 cOpeSolT,;																	 //68-Operadora do Profissinal
				 Iif(!Empty(BE4->BE4_DATPRO),BE4->BE4_DATPRO,Iif(TipoAut=="A" .And. !lCab,ctod(' '),Date())),;//69-Data da Internacao
				 BE4->BE4_DTALTA,;															 //70-Data da Alta
				 Iif(!Empty(BE4->BE4_HRALTA),Left(BE4->BE4_HRALTA,2)+":"+Right(BE4->BE4_HRALTA,2),''),;//71-Hora da Alta
				 Iif(BE4->BE4_CANCEL=="1","SIM","NÃO"),;									 //72-Cancelada
				 cDesStaAut,;																 //73-Descricao do Status Guia
				 Iif(lFindEvo,'1','0'),;                                        			 //74-Ja existe evolucao
				 cNomPla,;																	 //75-Plano
				 dDtVldCar,;														 		 //76-Validade da carteirinha
				 cCarSaud,;																	 //77-Carteira nacional de saude
				 BE4->BE4_CODOPE,;															 //78-Operadora
				 "",;															 			 //79-Operadora
				 BE4->BE4_DIASPR,;															 //80-Qtd dia prorrogada
				 AllTrim( BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO) ),;//81-Matricula
				 '',;//82
				 '',;//83
				 '',;//84
				 '',;//85
				 '',;//86
				 cTod(''),;//87
				 cTod(''),;//88
				 Iif(BE4->(FieldPos('BE4_PREOPE'))>0,BE4->BE4_PREOPE,''),;//89-Previsao OPME
				 Iif(BE4->(FieldPos('BE4_PREQUI'))>0,BE4->BE4_PREQUI,''),;//90-Previsao Quimio
				 Iif(BE4->(FieldPos('BE4_ATERNA'))>0,BE4->BE4_ATERNA,''),;//91-Atend RN?
				 BE4->BE4_TIPADM,;//92-Tipo de Admissao
				 BE4->BE4_GRPINT,;//93-Grupo Internacao
				 BAU->BAU_GRALAU,;//94-CodLoc
				 BE4->BE4_CODLOC,;//95-CodLoc
				 BE4->BE4_TIPALT} //96-CodLoc
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Se carrega somente o cabecalho ou cab e item								  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  If !lCab
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Itens																		  ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      BR8->( DbSetOrder(1) )//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
	      BEJ->( DbSetOrder(1) )//BEJ_FILIAL + BEJ_CODOPE + BEJ_ANOINT + BEJ_MESINT + BEJ_NUMINT + BEJ_SEQUEN
	      If BEJ->( MsSeek(xFilial("BEJ")+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)) )
	         While ! BEJ->( Eof() ) .And. BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT) == ;
	                                       BE4->(BE4_FILIAL+BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
		               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Br8																		   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		               BR8->(MsSeek(xFilial("BR8")+BEJ->(BEJ_CODPAD+BEJ_CODPRO)))
		               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Itens																	   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                   AaDd(aItens,{	If(BR8->BR8_TPPROC=="5","O","S"),;							//1  - Tipo de Servico (Servico ou OPM)
	                   					BEJ->BEJ_SEQUEN,; 				   							//2  - Sequencia
	                   					BEJ->BEJ_CODPAD,; 				   							//3  - Tabela
	                   				  	AllTrim(BEJ->BEJ_CODPRO),;   	   							//4  - Procedimento
	                   				 	AllTrim(BEJ->BEJ_DESPRO),; 									//5  - Descricao
	                   				 	AllTrim(Str(Iif(BEJ->BEJ_QTDSOL==0,BEJ->BEJ_QTDPRO,BEJ->BEJ_QTDSOL))),;//6 - Qtd Solicitada
	                   				 	Iif( BEJ->BEJ_STATUS == '1',AllTrim(Str(BEJ->BEJ_QTDPRO)),'0'),;	//7  - Qtd Autorizada
											IIf(BR8->(FieldPos("BR8_FABRIC"))>0,BR8->BR8_FABRIC,""),; 	//8  - Fabricante...
	                   				 	0,;								   							//9  - Vlr Unitario
	                   				 	cBEJValid,;                                                 //10 - Podera ser exibido sim ou nao
	                   				 	"",;														//
	                   				 	BEJ->(Recno()),;											//12 - Recno
	                   				 	AllTrim(Str(Iif(BEJ->BEJ_QTDSOL==0,BEJ->BEJ_QTDPRO,BEJ->BEJ_QTDSOL))),;//13 - Saldo
	                   				 	aRetExec,;													//14 - Matriz de tratamento do executante
	                   				 	BEJ->BEJ_NIVAUT,;											//15 - Nivel da Autorizacao
	                   				 	BEJ->BEJ_NIVCRI,;											//16 - Nivel da Critica
	                   				 	BEJ->BEJ_CHVNIV,;                                        	//17 - Chave do Nivel
	                   				 	"",;   														//18 -
	                   				 	"",;   														//19 -
								   		nQtdUs,; 		                                       		//20 - Valor Us
										nVlrCon,; 													//21 - Valor Contratado
										nVlrTPF,;                                        			//22 - Valor Participacao
										Iif(BEJ->BEJ_STATUS=='1','S','N'),; 						//23 - Autorizado sim ou nao
	                   				 	"",;    													//24 -
	                   				 	"",;                                                        //25 -
	                   				 	Date(),; 						   							//26 - Data Execucao
	                   				 	"",;														//27 - Senha
	                   				 	"",;														//28 - Res. Autorizacao
	                   				 	"",;														//29 - Grau de Participacao
	                   				 	"",;														//30 - Hora Inicio
										"",;                                           				//31 - Hora Fim
										"",;                                           				//32 - Via
										"",;                                           				//33 - Tec
										0,;                                           				//34 - Red Acre
										0} )														//35 - Valor apr total

					   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Criticas																	   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   BEL->( DbSetOrder(1) ) //BEL_FILIAL + BEL_CODOPE + BEL_ANOINT + BEL_MESINT + BEL_NUMINT + BEL_SEQUEN + BEL_CODGLO
					   If BEL->( MsSeek( xFilial("BEL")+BEJ->(BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN) ) )
					     While !BEL->(Eof()) .And. BEL->(BEL_FILIAL+BEL_CODOPE+BEL_ANOINT+BEL_MESINT+BEL_NUMINT+BEL_SEQUEN) == BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN)
							   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							   //³ Matriz de itens															   ³
							   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			                   AaDd(aCriticas,{	AllTrim(BEL->BEL_SEQUEN),; //Sequencia
			                   					AllTrim(BEL->BEL_CODGLO),; //Codigo Glosa
			                   					AllTrim(BEL->BEL_DESGLO),; 	//Tabela
			                   					AllTrim(BEL->BEL_INFGLO)} )	//Procedimento
				         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				         //³ Skip																		 ³
				         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				         BEL->( DbSkip() )
				         Enddo
				       EndIf
			        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			        //³ Skip																		³
			        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                BEJ->( DbSkip() )
	          EndDo
	      EndIf
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Itens da prorrogacao														  ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      BQV->( DbSetOrder(1) )//BQV_FILIAL + BQV_CODOPE + BQV_ANOINT + BQV_MESINT + BQV_NUMINT + BQV_SEQUEN
	      If BQV->( MsSeek(xFilial("BQV")+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)) )

	         While ! BQV->( Eof() ) .And. BQV->(BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT) == ;
	                                       BE4->(BE4_FILIAL+BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
		               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Br8																		   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		               BR8->(MsSeek(xFilial("BR8")+BQV->(BQV_CODPAD+BQV_CODPRO)))
		               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Itens																	   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                   AaDd(aItens,{	If(BR8->BR8_TPPROC=="5","PO","PS"),;						//1  - Tipo de Servico (Servico ou OPM)
	                   					BQV->BQV_SEQUEN,; 				   							//2  - Sequencia
	                   					BQV->BQV_CODPAD,; 				   							//3  - Tabela
	                   				  	AllTrim(BQV->BQV_CODPRO),;   	   							//4  - Procedimento
	                   				 	AllTrim(BQV->BQV_DESPRO),; 									//5  - Descricao
	                   				 	AllTrim(Str(Iif(BQV->BQV_QTDSOL==0,BQV->BQV_QTDPRO,BQV->BQV_QTDSOL))),;//6 - Qtd Solicitada
	                   				 	Iif( BQV->BQV_STATUS == '1',AllTrim(Str(BQV->BQV_QTDPRO)),'0'),;	//7  - Qtd Autorizada
	                   				 	IIf(BR8->(FieldPos("BR8_FABRIC"))>0,BR8->BR8_FABRIC,""),; 	//8  - Fabricante...
	                   				 	0,;								   							//9  - Vlr Unitario
	                   				 	"1",;		                                                 //10 - podera ser exibido sim ou nao
	                   				 	"",;														//
	                   				 	BQV->(Recno()),;											//12 - Recno
	                   				 	AllTrim(Str(Iif(BQV->BQV_QTDSOL==0,BQV->BQV_QTDPRO,BQV->BQV_QTDSOL))),;//13 - Saldo
	                   				 	aRetExec,;													//14 - Matriz de tratamento do executante
	                   				 	BQV->BQV_NIVAUT,;											//15 - Nivel da Autorizacao
	                   				 	BQV->BQV_NIVCRI,;											//16 - Nivel da Critica
	                   				 	BQV->BQV_CHVNIV,;                                        	//17 - Chave do Nivel
	                   				 	"",;   														//18 -
	                   				 	"",;   														//19 -
								   		nQtdUs,; 		                                       		//20 - Valor Us
										nVlrCon,; 													//21 - Valor Contratado
										nVlrTPF,;                                        			//22 - Valor Participacao
										Iif(BQV->BQV_STATUS=='1','S','N'),; 						//23 - Autorizado Sim ou Nao
	                   				 	"",;    													//24 -
	                   				 	"",;                                                        //25 -
	                   				 	BQV->BQV_DATPRO,; 						   					//26 - Data Execucao
	                   				 	AllTrim(BQV->BQV_SENHA),;									//27 - Senha
	                   				 	AllTrim(BQV->BQV_RESAUT),;									//28 - Res. Autorizacao
	                   				 	"",;														//29 - Grau de Participacao
	                   				 	"",;														//30 - Hora Inicio
										"",;                                           				//31 - Hora Fim
										"",;                                           				//32 - Via
										"",;                                           				//33 - Tec
										0,;                                           				//34 - Red Acre
										0,;																	//35 - Valor apr total
										BQV->BQV_DIAGNO} )											 	//36 - Diagnostico
					   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   //³ Criticas																	   ³
					   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   BQZ->( DbSetOrder(1) ) //BQZ_FILIAL + BQZ_CODOPE + BQZ_ANOINT + BQZ_MESINT + BQZ_NUMINT + BQZ_SEQUEN
					   If BQZ->( MsSeek( xFilial("BQZ")+BQV->(BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT+BQV_SEQUEN) ) )
					     While !BQZ->( Eof() ) .And. BQZ->(BQZ_FILIAL+BQZ_CODOPE+BQZ_ANOINT+BQZ_MESINT+BQZ_NUMINT+BQZ_SEQUEN) == BQV->(BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT+BQV_SEQUEN)
							   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							   //³ Matriz de itens															   ³
							   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			                   AaDd(aCriticas,{AllTrim(BQZ->BQZ_SEQUEN),; //Sequencia
			                   					AllTrim(BQZ->BQZ_CODGLO),; //Codigo Glosa
			                   					AllTrim(BQZ->BQZ_DESGLO),; 	//Tabela
			                   					AllTrim(BQZ->BQZ_INFGLO)} )	//Procedimento
				         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				         //³ Skip																		 ³
				         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				         BQZ->( DbSkip() )
				         EndDo
				       EndIf
			        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			        //³ Skip																		³
			        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	          BQV->( DbSkip() )
	          EndDo
	      EndIf
	   EndIf
  EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se encontrou algum item													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFound := Len(aItens) > 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da Funcao															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {lFound,cMsg,aCabec,aItens,aCriticas} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSDADHON ³ Autor ³ Alexander Santos     ³ Data ³ 14.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna dados de um honorario individual				   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSDADHON(cNumAut,nOrdB0D)
LOCAL lFound   	 := .F.
LOCAL cCarSaud	 := ""
LOCAL cNomPla	 := ""
LOCAL cMsg	   	 := ""
LOCAL cB0EValid  := "1"
LOCAL dDtVldCar	 := CToD("")
LOCAL aCabec   	 := {}
LOCAL aItens   	 := {}
LOCAL aCriticas	 := {}
LOCAL aExec		:={}

DEFAULT cNumAut  := ""
DEFAULT nOrdB0D  := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cabecalho               									    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B0D->( DbSetOrder(nOrdB0D) )//B0D_FILIAL + B0D_NUMSOL
If B0D->( dbSeek(xFilial("B0D")+cNumAut) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no bea referente												  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BE4->( DbSetOrder(1) )//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
	BE4->( MsSeek( xFilial("BE4")+B0D->B0D_NUMINT ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validade da Carteirinha													  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA1->( DbSetOrder(2) )//BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
	If BA1->( MsSeek( xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO) ) )
		dDtVldCar := BA1->BA1_DTVLCR
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Validade da Carteirinha													  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BTS->( DbSetOrder(1) ) //BTS_FILIAL + BTS_MATVID
		If BTS->( MsSeek(xFilial("BTS")+BA1->BA1_MATVID) ) .And. BTS->(FieldPos("BTS_NRCRNA")) > 0
			cCarSaud :=  BTS->BTS_NRCRNA
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Plano do usuario															  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA3->( DbSetOrder(1) ) //BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
	If BA3->( MsSeek( xFilial("BA3")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC) ) )
		BI3->( DbSetOrder(1) )//BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
		BI3->( MsSeek( xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA) ) )
		cNomPla := BI3->BI3_NREDUZ
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ cabecalho																	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cMsg)
		aCabec := {	Posicione("BAU",1,xFilial('BAU')+alltrim(B0D->B0D_CODRDA),'BAU_CPFCGC'),; //[1]	- CAMPO [10] NA GHI
					B0D->B0D_REGANS,; //[2]	- CAMPO [01] NA GHI
					B0D->B0D_NOMCON,; //[3] - CAMPO [11] NA GHI
					Posicione("BAU",1,xFilial('BAU')+alltrim(B0D->B0D_RDAEXE),'BAU_CPFCGC'),; //[4] - CAMPO [13] NA GHI
					B0D->B0D_CNES,;   //[5] - CAMPO [12] NA GHI
					'',; //[6]
					'',; //[7]
					'',; //[8]
					'',; //[9]
					'',; //[10]
					'',; //[11]
					'',; //[12]
					'',; //[13]
					'',; //[14]
					'',; //[15]
					ctod(''),; //[16]
					'',; //[17]
					B0D->B0D_NUMSOL,; //[18]
					ctod(''),; //[19]
					B0D->B0D_DATGUI,; //[20]
					'',; //[21]
					'',; //[22]
					'',; //[23]
					'',; //[24]
					'',; //[25]
					PadR(B0D->B0D_RDAEXE,6),; //[26] - CAMPO [14] NA GHI
					'',; //[27]
					'',; //[28]
					'',; //[29]
					'',; //[30]
					'',; //[31]
					B0D->B0D_CPFEXE,; //[32]	  - CAMPO [22] NA GHI
					'',; //[33]
					'',; //[34]
					B0D->B0D_SICONS,; //[35]   	 - CAMPO [21] NA GHI
					B0D->B0D_NUCONS,; //[36]   	 - CAMPO [20] NA GHI
					B0D->B0D_SICONS,; //[37]	 - CAMPO [19] NA GHI
					B0D->B0D_OBSERV,; //[38] - OBSERVAÇÃO
					BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG,; //[39] - CAMPO [05] NA GHI
					BA1->BA1_NOMUSR,; //[40]  - CAMPO [08] NA GHI
					'',; //[41]
					'',; //[42]
					'',; //[43]
					'',; //[44]
					'',; //[45]
					'',; //[46]
					'',; //[47]
					'',; //[48]
					'',; //[49]
					0,; //[50]
					'',; //[51]
					'',; //[52]
					'',; //[53]
					'',; //[54]
					'',; //[55]
					'',; //[56]
					'',; //[57]
					CTOD(''	),; //[58]
					0,; //[59]
					BE4->BE4_PADINT,; //[60]
					'',; //[61]
					'',; //[62]
					B0D->B0D_NOMEXE,; //[63] - CAMPO [18] NA GHI
					B0D->B0D_CNESEX,; //[64] - CAMPO [15] NA GHI
					'',; //[65]
					'',; //[66]
					'',; //[67]
					'',; //[68]
					CTOD(''),; //[69]
					CTOD(''),; //[70]
					'',; //[71]
					'',; //[72]
					'',; //[73]
					'',; //[74]
					cNomPla,; //[75]   - CAMPO [06] NA GHI
					dDtVldCar,; //[76] - CAMPO [07] NA GHI
					cCarSaud,; //[77]  - CAMPO [09] NA GHI
					'',; //[78]
					B0D->B0D_GRAPAR,; //[79]  - CAMPO [17] NA GHI
					0,; //[80]
					'',;//[81]
					'',;//[82]
					'',;//[83]
					'',;//[84]
					'',;//[85]
					IIF(B0D->(FieldPos("B0D_ATENRN"))>0,B0D->B0D_ATENRN,'1'),;  //[86]
					IIF(B0D->(FieldPos("B0D_DTFTIN"))>0,B0D->B0D_DTFTIN,ctod('')),;  //[87]
					IIF(B0D->(FieldPos("B0D_DTFTFN"))>0,B0D->B0D_DTFTFN,ctod(''))}  //[88]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Itens																		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BR8->( DbSetOrder(1) )//BR8_FILIAL + BR8_CODPAD + BR8_CODPSA + BR8_ANASIN
		B0E->( DbSetOrder(2) )//B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT +B0E_SEQUEN
		If B0E->( MsSeek(xFilial("B0E")+cNumAut) )
			While ! B0E->( Eof() ) .And. B0E->(B0E_FILIAL+B0E_OPEMOV+B0E_ANOAUT+B0E_MESAUT+B0E_NUMAUT) == xFilial("B0E")+cNumAut
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Br8																		   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BR8->(MsSeek(xFilial("BR8")+B0E->(B0E_CODPAD+B0E_CODPRO)))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Itens																	   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AaDd(aItens,{	If(BR8->BR8_TPPROC=="5","O","S"),;							//1  - Tipo de Servico (Servico ou OPM)
				B0E->B0E_SEQUEN,; 				   							//2  - Sequencia
				B0E->B0E_CODPAD,; 				   							//3  - Tabela
				AllTrim( B0E->B0E_CODPRO ),;   	   							//4  - Procedimento
				AllTrim( B0E->B0E_DESPRO ),; 								//5  - Descricao
				AllTrim( Str( B0E->B0E_QTDPRO ) ),;						//6  - Qtd Solicitada
				AllTrim( Str( B0E->B0E_QTDPRO ) ),;						//7  - Qtd Autorizada
				"",;														//8  - Fabricante...
				B0E->B0E_VALOR,;				   							//9  - Vlr Unitario
				cB0EValid,;                                                 //10 - Podera ser exibido sim ou nao
				"",;														//
				B0E->(Recno()),;											//12 - Recno
				AllTrim(Str(B0E->B0E_QTDPRO)),;							//13 - Saldo
				{},;														//14 - Matriz de tratamento do executante
				"",;														//15 - Nivel da Autorizacao
				"",;														//16 - Nivel da Critica
				"",;                                        				//17 - Chave do Nivel
				"",;   														//18 -
				"",;   														//19 -
				0,; 		                                       			//20 - Valor Us
				0,; 														//21 - Valor Contratado
				0,;                                   						//22 - Valor Participacao
				Iif(B0E->B0E_STATUS=='1','S','N'),; 						//23 - Autorizado sim ou nao
				B0E->B0E_DATPRO,;					   						//24 - Data do Evento
				"",;    													//25
				B0E->B0E_DATPRO,;													//26
				"",;                                                        //27
				"",;														//28
				"",;														//29 - Grau de Participacao
				B0E->B0E_HORINI,;											//30 - Hora Inicio
				B0E->B0E_HORFIM,;                                           //31 - Hora Fim
				B0E->B0E_VIACES,;                                           //32 - Via
				B0E->B0E_TECUTI,;                                           //33 - Tec
				B0E->B0E_REDACR,;                                           //34 - Red Acre
				B0E->B0E_VALTOT} )											 //35 - Valor apr total
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Criticas																	   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				B2D->( DbSetOrder(1) ) //B2D_FILIAL+B2D_OPEMOV+B2D_ANOAUT+B2D_MESAUT+B2D_NUMAUT+B2D_SEQUEN
				If B2D->( MsSeek( xFilial("B2D")+B2D->(B2D_OPEMOV+B2D_ANOAUT+B2D_MESAUT+B2D_NUMAUT+B2D_SEQUEN) ) )

					While !B2D->(Eof()) .And. B2D->(B2D_FILIAL+B2D_OPEMOV+B2D_ANOAUT+B2D_MESAUT+B2D_NUMAUT+B2D_SEQUEN) ==;
						B0E->(B0E_FILIAL+B0E_OPEMOV+B0E_ANOAUT+B0E_MESAUT+B0E_NUMAUT+B0E_SEQUEN)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Matriz de itens															   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						AaDd(aCriticas,{	AllTrim(B2D->B2D_SEQUEN),; //Sequencia
						AllTrim(B2D->B2D_CODGLO),; //Codigo Glosa
						AllTrim(B2D->B2D_DESGLO),; 	//Tabela
						AllTrim('')} )	//Procedimento
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Skip																		 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						B2D->( DbSkip() )
					Enddo
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Skip																		³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				B0E->( DbSkip() )
			EndDo
		EndIf
		If FindFunction('PGetTisVer') .and. PGetTisVer() >= '3' .and. PLSALIASEXI("B4B")
	       DbSelectArea("B4B")
	       B4B->(DbSetOrder(1))
	       If B4B->(MsSeek(xFilial("B4B")+cNumAut))
				While !B4B->( Eof() ) .And. ;
	          			xFilial("B4B")+cNumAut == B4B->(B4B_FILIAL+B4B_OPEMOV+B4B_ANOAUT+B4B_MESAUT+B4B_NUMAUT)
	          		AaDd(aExec,{	AllTrim(B4B->B4B_SEQUEN),; //Sequencia
						AllTrim(B4B->B4B_GRAUPA),; //Grau Par.
						AllTrim(B4B->B4B_CGC),; 	//CPF
						AllTrim(B4B->B4B_CDPFPR) +"*"+ AllTrim(B4B->B4B_NOMPRF),; 	//Cod Exec
						AllTrim(B4B->B4B_SICONS),; 	//Sigla Cr
						AllTrim(B4B->B4B_NUCONS),; 	//Num Cr
						AllTrim(B4B->B4B_UFCONS),; 	//UF
						AllTrim(B4B->B4B_CODESP)} )	//CBO
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Skip																		 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					B4B->( DbSkip() )
	          EndDo
	EndIf
       Endif


	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se encontrou algum item													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFound := Len(aItens) > 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fim da Funcao															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {lFound,cMsg,aCabec,aItens,aCriticas,aExec} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSRetEPro³ Autor ³ Tulio Cesar          ³ Data ³ 15.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna estrutura de um procedimento                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSRetEPro(cCodPad,cCodPro,cCodRda,dData,cCodLoc,cTipPre)
LOCAL aVetTab
LOCAL cCodTab
LOCAL aComEve := {}
LOCAL aRet    := {}
LOCAL aComp	  := {}
LOCAL nFor
LOCAL nPos

AaDD(aComp,{"HM",STR0110}) 		//"Medico"
AaDD(aComp,{"HMR",STR0110})	 	//"Medico"
AaDD(aComp,{"PPM",STR0110}) 	//"Medico"
AaDD(aComp,{"PA",STR0111}) 		//"Anestesista"
AaDD(aComp,{"PAP",STR0111})		//"Anestesista"
AaDD(aComp,{"PAR",STR0111})		//"Anestesista"
AaDD(aComp,{"AUR",STR0112})		//"Auxiliar1"
AaDD(aComp,{"AUX",STR0113})		//"Auxiliar2"
AaDD(aComp,{"CIR",STR0114})		//"Cirurgiao"

aVetTab := PLSRETTAB(cCodPad,cCodPro,dData,PLSINTPAD(),cCodRDA,"","",cCodLoc,dData,"1",nil,nil,nil,"2",nil,cTipPre)
If aVetTab[1]
   cCodTab := aVetTab[3]

   aRet := {BR8->BR8_DESCRI,{}}

   aComEve := PLSCOMEVE(cCodTab,cCodPad,cCodPro,PLSINTPAD(),dData,"02",nil,.F.,cCodRDA,"","",cCodLoc,'1')
   For nFor := 1 To Len(aComEve)
       nPos := aScan(aComp,{|x| x[1] == aComEve[nFor,1]} )
       If nPos > 0
	       AaDd(aRet[2],{ aComEve[nFor,1],aComp[nPos,2] } )
	   EndIf
   Next
EndIf

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSRetEPac³ Autor ³ Tulio Cesar          ³ Data ³ 15.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna a estrutura de um pacote                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSRetEPac(cCodPad,cCodPro,cCodRda,dData,cCodLoc,cTipPre)
LOCAL aRet 		:= {}
LOCAL bQtd 		:= { || If(BLE->(FieldPos("BLE_QTD"))>0,BLE->BLE_QTD,1) }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ oRDER																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BLD->(DbSetOrder(1))
If BLD->(DbSeek(xFilial("BLD")+PLSINTPAD()))
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ While																	   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   While ! BLD->(Eof()) .And. BLD->(BLD_FILIAL+BLD_CODINT) == xFilial("BLD")+PLSINTPAD()
         BLE->(DbSetOrder(1))
         If BLE->(DbSeek(xFilial("BLE")+BLD->(BLD_CODINT+BLD_CODPAD+BLD_CODPRO+BLD_CODPAC)))
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ Matriz principal														    ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AaDd(aRet,{ BLD->BLD_CODPAC,BLD->BLD_DESCRI , {} } )
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ Procedimentos																³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            While ! BLE->(Eof()) .And. BLE->(BLE_FILIAL+BLE_CODINT+BLE_CODPAD+BLE_CODPRO+BLE_CODPAC) == ;
                                        xFilial("BLE")+BLD->(BLD_CODINT+BLD_CODPAD+BLD_CODPRO+BLD_CODPAC)
				  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Procedimentos																  ³
			      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  AaDd(aRet[Len(aRet),3],{BLE->BLE_CODPAD,BLE->BLE_CODOPC,;
                                           BR8->(Posicione("BR8",1,xFilial("BR8")+BLE->(BLE_CODPAD+BLE_CODOPC),"BR8_DESCRI")),;
                                		   Eval(bQtd)} )
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ Skip																		³
	        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            BLE->(DbSkip())
            Enddo
         Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Skip																		   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BLD->(DbSkip())
   Enddo
Endif

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSWREQ   ³ Autor ³ Alexander			 ³ Data ³ 17.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Gravacao de requisitante								   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSWREQ(cNome,cSigla,cNumero,cEstado)
LOCAL aRet := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Order BB0																	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BB0->( DbSetOrder(2) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seek																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BB0->( MsSeek(xFilial("BB0")+cNome) )
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Retorno																	   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aAdD(aRet,{ BB0->BB0_CODOPE,BB0->BB0_CODIGO,Modulo11( BB0->(BB0_CODOPE+BB0_CODIGO) ) , {} } )
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Feito assim para poder colocar mais criticas								   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aAdD(aRet[1,4], {"900",STR0083} ) //"Ja existe um requisitante com este nome"
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclusao																	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BB0->(RecLock("BB0",.T.))
		BB0->BB0_VINC     := "2"
		BB0->BB0_CODIGO   := GetSx8Num("BB0","BB0_CODIGO")
		BB0->BB0_NOME     := cNome
		BB0->BB0_CODSIG   := cSigla
		BB0->BB0_NUMCR    := cNumero
		BB0->BB0_ESTADO   := cEstado
		BB0->BB0_CODOPE   := PlsIntPaD()
	BB0->(MsUnLock())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Confirma o sequencial	SX8													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConfirmSX8()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracao																	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BB0->(RecLock("BB0",.F.))
		BB0->BB0_CODORI  := BB0->(BB0_CODOPE+BB0_CODIGO) + Modulo11( BB0->(BB0_CODOPE+BB0_NUMCR) )
	BB0->(MsUnLock())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Matriz retorno																³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdD(aRet,{ BB0->BB0_CODOPE,BB0->BB0_CODIGO,Modulo11( BB0->(BB0_CODOPE+BB0_NUMCR) ) , {} } )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSRtGAtd ³ Autor ³ Tulio Cesar                                              ³ Data ³ 19.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna a partir de uma rda as guias que ele deve prestar atendimento a consulta ja autorizada ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSRtGAtd(cCodRda,dDataAtd)
LOCAL cSQL := ""
LOCAL aDados := {}
LOCAL cCodOld
LOCAL cOpeSol
LOCAL cNumSol
LOCAL cDigSol
DEFAULT dDataAtd := dDataBase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT "
cSQL += "BEA_CODRDA , BEA_MATANT, BEA_OPEUSR, BEA_CODEMP, BEA_MATRIC, BEA_TIPREG, BEA_DIGITO, BEA_CODLOC, BEA_TIPPRE ,BEA_NOMUSR, BEA_OPEMOV, BEA_ANOAUT, BEA_MESAUT, BEA_NUMAUT "
cSQL += "FROM "+BEA->(RetSqlName("BEA"))+"  "
cSQL += "WHERE "
cSQL += "BEA_FILIAL = '"+xFilial("BEA")+"' AND "
cSQL += "BEA_DATPRO >= '"+dtos(dDataAtd)+"' AND BEA_DATPRO <= '"+dtos(dDataAtd)+"' AND "
cSQL += "BEA_CODRDA = '"+cCodRda+"' AND "
cSQL += "BEA_TIPGUI = '"+GetNewPar("MV_PLSTPGC","01")+"' AND "
cSQL += "BEA_CID = '"+Space(Len(BEA->BEA_CID))+"' AND "

cSQL += "D_E_L_E_T_ = ' ' "
cSQL += "ORDER BY BEA_FILIAL , BEA_DATPRO , BEA_HORPRO , BEA_OPEMOV , BEA_ANOAUT , BEA_MESAUT , BEA_NUMAUT "
PLSQuery(cSQL,"TrbGuiAtd")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordem																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAU->(DbSetOrder(1))
BB0->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ While monta matriz															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! TrbGuiAtd->(Eof())
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ Posiciona na rda															  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  If TrbGuiAtd->BEA_CODRDA <> cCodOld
	     cCodOld := TrbGuiAtd->BEA_CODRDA
		 BAU->(MsSeek(xFilial("BAU")+cCodOld))
		 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 //³ Pega o codori																 ³
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 BB0->(MsSeek(xFilial("BB0")+BAU->BAU_CODBB0))
		 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 //³ Solicitante																 ³
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 cOpeSol := SubStr(BB0->BB0_CODORI,1,4)
		 cNumSol := SubStr(BB0->BB0_CODORI,5,Len(AllTrim(BB0->BB0_CODORI))-5)
		 cDigSol := SubStr(BB0->BB0_CODORI,Len(AllTrim(BB0->BB0_CODORI)),1)
	  EndIf
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³ monta matriz																  ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If TrbGuiAtd->BEA_CODEMP<>GetNewPar("MV_PLSGEIN","0050")
         cOpeUsr := TrbGuiAtd->BEA_OPEUSR
         cCodEmp := TrbGuiAtd->BEA_CODEMP
         cMatric := TrbGuiAtd->BEA_MATRIC
         cTipReg := TrbGuiAtd->BEA_TIPREG
      Else
         cOpeUsr := Subs(TrbGuiAtd->BEA_MATANT,atCodOpe[1],atCodOpe[2])
         cCodEmp := Subs(TrbGuiAtd->BEA_MATANT,atCodEmp[1],atCodEmp[2])
         cMatric := Subs(TrbGuiAtd->BEA_MATANT,atMatric[1],atMatric[2])
         cTipReg := Subs(TrbGuiAtd->BEA_MATANT,atTipReg[1],atTipReg[2])
      Endif

      aadd(aDados,{cOpeUsr,;
                   cCodEmp,;
                   cMatric,;
                   cTipReg,;
                   TrbGuiAtd->BEA_NOMUSR,;
                   TrbGuiAtd->BEA_OPEMOV,;
                   TrbGuiAtd->BEA_ANOAUT,;
                   TrbGuiAtd->BEA_MESAUT,;
                   TrbGuiAtd->BEA_NUMAUT,;
				   TrbGuiAtd->BEA_CODRDA,;
				   TrbGuiAtd->BEA_DIGITO,;
				   TrbGuiAtd->BEA_CODLOC,;
				   TrbGuiAtd->BEA_TIPPRE,;
				   cOpeSol,;
				   cNumSol,;
		 		   cDigSol,;
		 		   Iif(TrbGuiAtd->BEA_CODEMP==GetNewPar("MV_PLSGEIN","0050"),'Sim','Nao')})
TrbGuiAtd->(DbSkip())
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area																	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TrbGuiAtd->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aDados)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ PLSHISTLOG³ Autor ³ Alexander               ³ Data ³ 19.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna historio de acesso de um usuario web				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSHISTLOG(cCodLog,cDataDe,cDataAte,cHoraDe,cHoraAte)
LOCAL aRet := {}
DEFAULT cCodLog := ""
DEFAULT cDataDe := ""
DEFAULT cDataAte := ""
DEFAULT cHoraDe := ""
DEFAULT cHoraAte := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Select																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT * "
cSQL += " FROM " + RetSQLName("BX1")
cSQL += " WHERE BX1_FILIAL = '" + xFilial("BX1") +"' "
cSQL += "   AND BX1_USUARI = '" + cCodLog +"' "
cSQL += "   AND BX1_DATA BETWEEN '" + DTOS(CTOD(cDataDe)) + "' AND '"+ DTOS(CTOD(cDataAte)) +"' "
cSQL += "   AND SUBSTRING(BX1_HORA,1,5) BETWEEN '" + cHoraDe + "' AND '"+ cHoraAte +"' "
cSQL += "   AND D_E_L_E_T_ <> '*'"
PLSQuery(cSQL,"Trb")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta a matriz															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Trb->(Eof())
	AaDd(aRet,{Trb->BX1_DATA,Trb->BX1_HORA,Iif(AllTrim(Trb->BX1_ESTTRB)=='THIS','MAQUINA LOCAL',Trb->BX1_ESTTRB)} )
Trb->(DbSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha a area de trabalho													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Trb->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSPORSEN  ³ Autor ³Alexander	 		³ Data ³ 08.02.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Senha de acesso ao portal								  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPORSEN(oObj,cCampo,lSempre, lGatilho)
LOCAL oFont
LOCAL oDlg
LOCAL nLinha
LOCAL cSenha 	 := Space(12)
LOCAL cSenConf 	 := Space(12)
LOCAL nOpca		 := 0
LOCAL cCripto	 := ""
LOCAL dDataB		:= DATE()
DEFAULT lSempre  := .F.
DEFAULT lGatilho := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se gatilho, executar apenas quando chamado da rotina Rede de Atendimento	³
//³ Se deve porque a rotina chama o AxCadastro pela pesquisa padrao (Incluir)	³
//³ Nas demais rotinas, a função PLSPORSEN eh chamada pelo botao OK				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGatilho .AND. !IsInCallStack("PLSA360") .AND. cCampo == 'BSW_SENHA'
	Return(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Arial" SIZE 000,-012 BOLD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Dialog...                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0084 FROM 008.2,003.3 TO 016,055 OF GetWndDefault() //"Senha de Acesso"

@ 05,10 Say oSay PROMPT STR0085 SIZE 160,10 OF oDlg PIXEL FONT oFont COLOR CLR_HBLUE //"Senha"
@ 18,10 MSGET oGet1 VAR cSenha SIZE 070,10 OF oDlg FONT oFont PIXEL PASSWORD

@ 05,110 Say oSay PROMPT STR0086 SIZE 160,10 OF oDlg PIXEL FONT oFont COLOR CLR_HBLUE //"Confirmar Senha"
@ 18,110 MSGET oGet2 VAR cSenConf SIZE 070,10 OF oDlg FONT oFont PIXEL PASSWORD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TButton():New(38,020,'Confirmar',,{||Iif(PLSVALSE(cSenha,cSenConf),Eval({||nOpca:=1,oDlg:End()}),.F.)},040,012,,,,.T.)
TButton():New(38,140,'Fechar'   ,,{||Iif(PLSVALSE(cSenha,cSenConf),Eval({||nOpca:=2,oDlg:End()}), IiF(lSempre, Eval({||Iif( PLSVALSE(cSenha,cSenConf),Eval({||nOpca:=2,oDlg:End()}),.F.)}),Eval({||nOpca:=2,oDlg:End()}) ) )},040,012,,,,.T.)

ACTIVATE MSDIALOG oDlg CENTERED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica e criptografa													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
    cCripto := PLSCRIDEC(1,AllTrim(cSenha))
    If Type("oObj") <> 'U'
		oObj:aCols[oObj:Linha(),oObj:PlRetPos(cCampo)] := cCripto
	EndIf
	If Type("M->"+cCampo) == "C"
		&("M->"+cCampo) := cCripto
	Else
		RecLock('BSW')
		BSW_SENHA := cCripto
		BSW_DTSEN := dDataB
		MsUnlock()
	EndIf

	If BSW->(FieldPos("BSW_DTSEN")) > 0 .And. Type("M->BSW_DTSEN") == "D"
		&("M->BSW_DTSEN") := dDataB
	EndIf
    If Type("oObj") <> 'U'
		nLinha := oObj:Linha()
		oObj:Atualiza()
		oObj:SetPos(nLinha)
	EndIf
ElseIf nOpca == 0 .And. lSempre
	PLSPORSEN(oObj,cCampo,lSempre)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVALSE   ³ Autor ³Luciano Aparecido	³ Data ³ 27.08.14 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Validação Senha Portal									  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSVALSE(cSenha,cSenConf)
Local lRet       := .T.
Local nX         := 0
Default cSenha 	 := ""
Default cSenConf := ""

If Empty(cSenha)
	MsgAlert('Senha em branco')
	lRet := .F.
Else
	// Verifica Tamanho minimo Senha
	If Len(Alltrim(cSenha)) < 8
		lRet:= .F.
	Endif
	// Verifica se existe pelo menos 1 digito
	If lRet
		lRet:= .F.
		FOR nX := 1 TO Len(Alltrim(cSenha))
			IF ISDIGIT((SUBSTR(Alltrim(cSenha),nX,1))) .Or.;
				!LETTERORNUM(SUBSTR(Alltrim(cSenha),nX,1))
				lRet := .T.
		    	Exit
		    ENDIF
		NEXT nX
	Endif
	If !lRet
		MsgAlert('Por segurança a senha deve ter 8 caracteres, sendo pelo menos 1 caractere não-alfabético (numérico ou caractere especial)')
	ElseIf cSenConf <> cSenha
		MsgAlert('Por favor, verifique a confirmação da senha. Senha não confere!')
		lRet := .F.
	Endif
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSCRIDEC  ³ Autor ³Alexander	 		³ Data ³ 08.02.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Criptografa e Descriptograva senha						  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCRIDEC(nTipo,cText)
LOCAL oObj
LOCAL cTexto      := ""
Local I		      := 0

If Select("SX3") > 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criptografa em HASH														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipo == 1
		//Valida se foi executado o compatibilizador UPDPLSEN
		IF (BX1->(FieldPos("BX1_CODUSR")) > 0 .AND. BX1->(FieldPos("BX1_QTACES")) > 0 .AND. BSW->(FieldPos("BSW_DTSEN")) > 0)
			cTexto:= MD5(cText)
		ELSE
			For I := 1 To Len(cText)
				cCar := SubStr(cText, I, 1)
				cTexto += AllTrim( Str( ( ( Asc(cCar)+1)*3 ) ) )
			Next
		ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ De-Cripta																 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		//Ja gravado com MD5, nao necessario descriptografar
		If len(cText) == 32 .OR. !(BX1->(FieldPos("BX1_CODUSR")) > 0 .AND. BX1->(FieldPos("BX1_QTACES")) > 0 .AND. BSW->(FieldPos("BSW_DTSEN")) > 0 )
			cTexto:= cText
		Else
			// Gravado SEM Formato MD5 - Descriptografar para calculo hash
			For I := 1 To Len(cText) Step 3
				cCar := SubStr(cText, I, 3)
				cTexto += ( Chr(  ( Val(cCar)/3 )-1 ) )
			Next
			// Apos Descriptografar gera Hash
			cTexto:= MD5(cTexto)
		Endif
	EndIf
Else
	oObj := WSPLSXFUN():New()
	WsChgURL( @oObj, "PLSXFUN.APW" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Parametros
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oObj:cUserCode	:= "MSALPHA"
	oObj:cTipoVld	:= Str(nTipo)
	oObj:cSenhaVld	:= cText

	If oObj:CriPsw()
		cTexto := oObj:cCriPswResult
	EndIf

	FreeObj(oObj)
EndIf
Return(cTexto)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSRETCRI ³Autor  ³ Alexander Santos            ³ Data ³ 31.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a critica do tiss											³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETCRI(cCod,cTissVer,lAlerBenf)
LOCAL cCodOpe := PlsIntPad()
LOCAL lAudt   := .F.
LOCAL aRet    := { {"9999 ("+ cCod + ")",STR0115,lAudt} } //"Codigo De/Para nao cadastrado"
LOCAL cCdTerm := ""
LOCAL cDesTer := ""
Default cTissVer := ""//Via parametro deve vir a versao da tiss do prestador no portal
Default lAlerBenf := .F. //a critica deve ser exibida para o beneficiário no portal

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se vazia retorna Testa													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCod)
   Return aRet
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o codigo no BCT													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BCT->(FieldPos("BCT_GLTISS")) > 0 .And. BCT->(FieldPos("BCT_DESTIS")) > 0
	BCT->( DbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
	If BCT->( MsSeek( xFilial('BCT')+cCodOpe+cCod ) ) .Or. Empty(BCT->BCT_GLTISS)
	   
		   aRet  := {}
		   lAudt := Iif(BCT->BCT_AUDITO<>"1",.F.,.T.)
		   If !lAudt
			   lAudt :=  ( cCod == __aCdCri051[1] .Or. cCod == __aCdCri052[1] )
		   EndIf

		   If (PGETTISVER() >= "3") .And. (Empty(cTissVer) .Or. cTissVer >= "3")//Se o prestador esta na tiss 2, no portal vou retornar a critica da tiss 2
				//através da tabela de De/Para(BTU) seleciona os dados da Terminologia da TISS
			   	cCdTerm := PLSGETVINC("BTU_CDTERM", "BCT", .F.,"38")
				cDesTer := PLSGETVINC("BTQ_DESTER", "BCT", .F.,"38")

				If (!Empty(AllTrim(cCdTerm)))
					AaDd(aRet,{ AllTrim(cCdTerm),AllTrim(cDesTer),lAudt } )
				Else
					AaDd(aRet,{ AllTrim(BCT->BCT_GLTISS),AllTrim(BCT->BCT_DESTIS),lAudt } )//se nao tiver preenchido eu mantendo o que tinha antes, na versao 2
				EndIf
			Else
				AaDd(aRet,{ AllTrim(BCT->BCT_GLTISS),AllTrim(BCT->BCT_DESTIS),lAudt } )
			
		EndIf
	EndIf
EndIf
//Se exibe informação ao beneficiário
IF (BCT->(FieldPos("BCT_EXBENF")) > 0)
	if ( (lAlerBenf .AND. BCT->BCT_EXBENF == "0") .OR. (lAlerBenf .AND. Empty(BCT->BCT_EXBENF)) ) //verifico se devo avaliar se deve exibir ou não ao beneficiário
		aRet := { {"9999",STR0247,lAudt} } //"A crítica não está disponível para visualização no Portal do Beneficiário. Consulte a Operadora para maiores detalhes sobre a crítica."
	endif
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return aRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSVLDOBS ³Autor  ³ Alexander Santos            ³ Data ³ 31.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da OBS													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDOBS()
LOCAL cTipInt := ""

If ExistBlock("PLS500EX")
   cTipInt := ExecBlock("PLS500EX",.F.,.F.,{ M->BE4_GRPINT, M->BE4_TIPINT })
Else
	If BQR->(FieldPos("BQR_CODEDI")) > 0
		BQR->(dbSetOrder(1))
		If BQR->(MsSeek(xFilial("BQR")+M->(BE4_GRPINT+BE4_TIPINT)))
			cTipInt := AllTrim(BQR->BQR_CODEDI)
		Else
			cTipInt := " "
		EndIf
	Else
	   	Do Case
	      Case M->BE4_GRPINT == "1" .And. M->BE4_TIPINT == "01"
	           cTipInt := "1" //Internacao Clinica
    	  Case M->BE4_GRPINT == "1" .And. M->BE4_TIPINT == "02"
	           cTipInt := "6" //Pediatrica
	      Case M->BE4_GRPINT == "1" .And. M->BE4_TIPINT == "03"
	           cTipInt := "7" //Psiquiatrica
	      Case M->BE4_GRPINT == "1" .And. M->BE4_TIPINT == "05"
	           cTipInt := "3" //Internacao Obstetrica
	      Case M->BE4_GRPINT == "2" .And. M->BE4_TIPINT == "01"
	           cTipInt := "2" //Internacao Cirurgica
	      Case M->BE4_GRPINT == "2" .And. M->BE4_TIPINT == "03"
	           cTipInt := "3" //Internacao Obstetrica
    	  Otherwise
        	   cTipInt := M->BE4_GRPINT + "." + M->BE4_TIPINT
	   	EndCase
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cTipInt=="3")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSLastOX3³Autor  ³ Tulio Cesar                 ³ Data ³ 28.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca o ultimo X3_ORDEM para um determinado Alias do SX2       	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLastOX3(cAlias)
LOCAL cOrdem := "01"

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek(cAlias+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
   cOrdem := SX3->X3_ORDEM
EndIf

Return(cOrdem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSBIOMET ³Autor  ³ David de Oliveira           ³ Data ³ 07.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Função de Validação Bimétrica                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBIOMET(cAlias,cId,lValidOpe,cTipo)
/*
cTipo = 1 Verificação e Cadastro de Digitais Cadastradas
cTipo = 2 Validacao ou Cadastro de Digitais Cadastradas
*/
Local lRet			:= .T.
Local cUsr			:= PLSRtCdUsr()
Local aVldOper		:= {}
Local nRecBX4
LOCAL aArea         := GetArea()
Local lValBio       := .T.
Default lValidOpe 	:= .F.
Default cTipo		:= "2"

If ExistBlock("PLBiomet")
   lValBio:= ExecBlock('PLBiomet',.F.,.F.,{cAlias,cId,lValidOpe,cTipo, cUsr})
EndIf

If cTipo = "1" .And. lValBio
	DbSelectArea("BX4")
	BX4->(DbSetOrder(1))

	If BX4->(MsSeek(xFilial("BX4")+cUsr)) .and. BX4->(FieldPos("BX4_ALTBIO")) > 0 .and. BX4->BX4_ALTBIO = '0'

		nRecBx4  := BX4->(Recno())
		aVldOper := PlsVldOper(cUsr)
		If aVldOper[1] .and. BX4->(MsSeek(xFilial("BX4")+aVldOper[2])) .and. BX4->BX4_ALTBIO = '1'
			If GetNewPar("MV_BIONEW",.F.)
				BioGetAllFingersNew(cAlias,cId,nil,.T.)
			Else
				BioGetHandFingers(cAlias,cId,nil,.T.)
			EndIf
			lRet := .T.
		Else
			Aviso( STR0128, STR0129+UsrRetName(aVldOper[2])+STR0130 , {"Ok"} )
			If GetNewPar("MV_BIONEW",.F.)
				BioGetAllFingersNew(cAlias,cId,nil,.F.)
			Else
				BioGetHandFingers(cAlias,cId,nil,.F.)
			EndIf
			lRet := .T.
		EndIf
		BX4->(DbGoTo(nRecBx4))

	Else
		If GetNewPar("MV_BIONEW",.F.)
			BioGetAllFingersNew(cAlias,cId)
		Else
			BioGetHandFingers(cAlias,cId)
		EndIF
		lRet := .T.
	EndIf

ElseIf cTipo = "2" .And. lValBio

	lRet := BioVorCFingers(cAlias,cId)

	// Para Tratar quando da Erro de DLL e retorno da funcao acima é NIL.
	If !GetNewPar("MV_BIONEW",.F.)
		If ValType(lRet) <> "L"
			MsgInfo(STR0187)//"Ocorreu uma Falha no cadastro de digitais!"
			lRet := .T.
		Endif

		If !lRet .and. lValidOpe

			DbSelectArea("BX4")
			BX4->(DbSetOrder(1))

			If BX4->(MsSeek(xFilial("BX4")+cUsr)) .and. BX4->(FieldPos("BX4_ALTBIO")) > 0  .and. BX4->(FieldPos("BX4_CANBIO")) > 0

				If MsgYesNo(STR0132)

					nRecBx4  := BX4->(Recno())
					aVldOper := PlsVldOper(cUsr)
					If aVldOper[1]
						If BX4->(MsSeek(xFilial("BX4")+aVldOper[2])) .and. BX4->BX4_CANBIO = '1'
							lRet := .T.
						Else
							Aviso( STR0128, STR0129+UsrRetName(aVldOper[2])+STR0131, {"Ok"} )
						EndIf
					EndIf
					BX4->(DbGoTo(nRecBx4))
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSVLDOPER³Autor  ³ David de Oliveira           ³ Data ³ 07.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Função de Validação de Usuário Para Biometria                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsVldOper(cUsuario)
Local lRet			:= .F.
Local cUsrAlc       := ""
Local cNomeUsr		:= ""
Local oDlgBio
Local oMainPanel
Local nOpc
Local cPassw		:= Space(20)
Default cUsuario 	:= "000001"

If Existblock("PLSUSRBIO")
	aRetUsr:= Execblock("PLSUSRBIO",.F.,.F.)
	If Valtype(aRetUsr) =="A" .and. len(aRetUsr) == 2
		cUsrAlc := aRetUsr[1]
	   cNomeUsr :=aRetUsr[2]
	Endif
Endif

DEFINE MSDIALOG oDlgBio TITLE STR0116   FROM 0,0 TO 100,300  PIXEL

	@00,00 MSPANEL oMainPanel SIZE 120,25 of oDlgBio
	oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT
	@ 06 , 10  	Say STR0117	PIXEL of oMainPanel
	@ 20 , 10  	Say STR0118	PIXEL of oMainPanel

	@ 06 , 40	MSGET oUsuario 	VAR cUsrAlc		SIZE 40,09	when .F. PIXEL of oMainPanel
	@ 06 , 80   BUTTON "..."                    SIZE 13,10           PIXEL OF oDlgBio ACTION (PLSUSRBIO(@cUsrAlc,@cNomeUsr))
	@ 06 , 94	MSGET oNomeUsr 	VAR cNomeUsr	SIZE 40,09	when .F. PIXEL of oMainPanel
	@ 20 , 40  	MSGET opassw	VAR cPassw		SIZE 40,09	PASSWORD VALID VldUser(cUsrAlc,cPassw) PIXEL of oMainPanel

	DEFINE SBUTTON FROM 35,26 TYPE 1 ACTION (nOpc := 1,oDlgBio:End()) when iiF(!Empty(cUsrAlc) .and. !Empty(cPassw),.T.,.F.)  OF oDlgBio PIXEL
	DEFINE SBUTTON FROM 35,56 TYPE 2 ACTION (nOpc := 2,oDlgBio:End()) ENABLE OF oDlgBio PIXEL

ACTIVATE MSDIALOG oDlgBio CENTER

If nOpc = 1
	lRet := .T.
Else
	lRet := .F.
EndIf

Return{lRet,cUsrAlc}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VLDUSER   ³Autor  ³ David de Oliveira           ³ Data ³ 07.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Função de Validação de Usuário Para Biometria                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldUser(cUsuario,cPassw)

PswOrder(1)
If PswSeek(cUsuario,.T.)

	If !PswName(cpassw)
		MsgAlert(STR0119)
		Return .F.
	EndIf

Else

	MsgAlert(STR0117+cUsuario+STR0120)
	Return .F.

EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSARRAYF ³Autor  ³ Alexander Santos            ³ Data ³ 27.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Coloca dados de uma matriz em um arquivo em disco					³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSARRAYF(aMat,cDirFile)
DEFAULT cDirFile := "PLSARRAYF.DAT"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o conteudo do array. Pasta default logpls						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aMat)>0
	PLSLOGFIL( Array2Str(aMat,.F.) ,cDirFile)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSFARRAY ³Autor  ³ Alexander Santos            ³ Data ³ 27.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna dados de um arquivo em disco para uma matriz				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSFARRAY(cDirFile,nTotLNF)
LOCAL nTotLid	:= 0
LOCAL cArray  	:= ""
LOCAL aMatAux 	:= {}
DEFAULT nTotLNF := -1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o arquivo existe										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDirFile)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo														   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdl := FOpen( cDirFile, 2 )

	fseek(nHdl,0)
	nBuffer := (64 * 1024)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le todo o arquivo													   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While .T.
		cArray 	:= Space(nBuffer)
		lRead 	:= FReadLn(nHdl, @cArray, nBuffer)

		If !lRead
			Exit
		EndIf
		AaDd(aMatAux , STR2Array( cArray, .F. ) )
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo														   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FClose( nHdl )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta arquivo														   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FErase(cDirFile)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificacao															   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotLid := Len(aMatAux)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificando se a carga foi ok											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTotLid > 0
		If nTotLNF <> - 1 .And. nTotLNF <> nTotLid
			CoNout(STR0182)//"Transferencia de registro arquivo/array, falhou!"
			CoNout(STR0183+AllTrim(Str(nTotLNF))+STR0184+AllTrim(Str(nTotLid))+STR0185+AllTrim(Str((nTotLNF-nTotLid)))+"]")//"Enviado [" "] Lido [" "] Diferenca ["
		EndIf
	Else
		CoNout(STR0181)//"Tratamento de array em disco, falhou!"
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aMatAux)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SAUDEBSDEMO ³ Autor ³ Daher	     		    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 											     		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAUDE                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SAUDE_BSDE

LOCAL aTabelas  := {}
LOCAL cCamOut
LOCAL nI
LOCAL nTotTab
LOCAL cFileTrb
LOCAL cArqImp  := ""
LOCAL lOk 	   := .T.
LOCAL cLOCAL   := ""
LOCAL cExt	   := ""
LOCAL aErro	   := {}
LOCAL aParSau  :=   {;
	{'MV_PLATIOD' , '1' 		 ,'C' },;
	{'MV_PLSCDCO' , '0110101012','C'},;
	{'MV_PLSNFBR' , '0','C'},;
	{'MV_PLSATIV' , '.T.'		 ,'L'},;
	{'MV_PLSREGE' , '2'		 ,'C'},;
	{'MV_AUDMEST' , '1'		 ,'C'},;
	{'MV_CPAGHSP' , '001'		 ,'C'},;
	{'MV_HSPPRE'  , '000001'    ,'C'},;
	{'MV_HSPSERI' , 'HSP'		 ,'C'},;
	{'MV_IMPTISS' , 'S'		 ,'C'},;
	{'MV_LOCCONT' , '0'		 ,'C'},;
	{'MV_LOJAHSP' , 'T'		 ,'C'},;
	{'MV_PREVIMP' , 'S'		 ,'C'},;
	{'MV_REPCDSC' , 'F'		 ,'C'},;
	{'MV_SB1MATM' , 'SB1PROC'	 ,'C'},;
	{'MV_SB1PROC' , 'SB1PROC'	 ,'C'},;
	{'MV_SB1SEXT' , 'SB1PROC'	 ,'C'},;
	{'MV_SB1TAXD' , 'SB1PROC'	 ,'C'},;
	{'MV_TMEEENT' , '001'		 ,'C'},;
	{'MV_TMEESAI' , '501'		 ,'C'},;
	{'MV_TMESENT' , '001'		 ,'C'},;
	{'MV_TMESSAI' , '501'		 ,'C'},;
	{'MV_TMPADM'  , '501'		 ,'C'},;
	{'MV_TMVACE'  , '001'		 ,'C'},;
	{'MV_TMVACS'  , '501'		 ,'C'},;
	{'MV_TPMADM'  , '501'		 ,'C'},;
	{'MV_TPMVEN'  , '001'		 ,'C'},;
	{'MV_TPMVSA'  , '501'		 ,'C'}}

If lOk .and. ! MsgYesNo(STR0165)//"Confirma a execução do [SAÚDE BASE DE DEMONSTRAÇÃO] Versão Protheus 11?"
	lOk := .F.
Endif

If lOk .and. ! MsgYesNo(STR0166)//"Esse processo irá carregar dados de exemplo na empresa que você esta utilizando neste momento. Ele vai manipular a sua base de dados atual. Confirma  a execução ?"
	lOk := .F.
Endif

If lOk
	cArqImp := cGetFile(STR0167,STR0168,0,"",.T.,GETF_LOCALHARD) //"Arquivos Microsiga ZIP (*.MZP) |*.mzp|"  "Selecione o arquivo MZP fornecido pela TOTVS"
Endif

If lOk .and. Empty(cArqImp)
	lOk := .F.
Endif

If lOk .and. !ExistDir(cDirRaiz)
	If MakeDir( cDirRaiz ) <> 0
		MsgStop(STR0169+cDirRaiz+STR0170)//"Diretorio " " não encontrado e não foi possivel cria-lo."
		lOk := .F.
	Endif
EndIf

If lOk
	If !CpyT2S( cArqImp, cDirRaiz )//copia do cliente para o servidor
		MsgStop(STR0171+cArqImp+STR0172+cDirRaiz+"]")//"Não foi possível copiar o arquivo de [" "] para ["
		lOk := .F.
	Endif
Endif

If lOk .and. !MsDecomp( cDirRaiz+cArqMZIP, cDirRaiz, cSenhaGer )//senha para descompatar os arquivos
	MsgStop(STR0173+cDirRaiz+cArqMZIP+STR0174+cDirRaiz+"]") //"Não foi possível descompactar o arquivo [" "] na pasta ["
	lOk := .F.
Endif

cLOCAL := AllTrim(Upper(GetPvProfString(GetEnvServer(), "LocalFiles", "ADS", GetADV97())))
Do Case
Case cLOCAL == "ADS"
	cExt := ".DBF"
Case cLOCAL == "CTREE"
	cExt := ".DTC"
OtherWise
	cExt := ".DBF"
EndCase

If lOk .and.  Aviso(STR0175, STR0176, {STR0177,STR0178}) == 1	//"SAÚDE Base de Demonstração" "Confirma a criação da base de demonstração ?" "Sim" "Não"
	Processa({|| lOk := UpdEmp3(aErro,aTabelas,cExt)},STR0151,STR0152,.F.)	//"Processando" "Aguarde, processando preparação dos arquivos"
Else
	lOk := .F.
Endif

If lOk
	Proc2BarGauge({|| UpdEmp(aTabelas,cDirRaiz,cExt,aParSau) },STR0151)// "Processando"
	MsgAlert(STR0179)//"Processamento concluido"
Else
	MsgAlert(STR0180)//"Processamento abortado"
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function UpdEmp3(aErro,aTabelas,cExt)

local lOk 	      := .T.
local nI 	      := 1
LOCAL aPLTab      := PlRePlTb()
LOCAL nInicio     := 1
LOCAL cTabPartida := GetNewPar("MV_PLSLDIN","")

ADIR( cDirRaiz+"\*"+cExt, aTabelas )
ProcRegua(Len(aTabelas))

If ! Empty(cTabPartida)
   nInicio := ascan(aTabelas,cTabPartida)
Endif

For nI := nInicio To Len(aTabelas)

	If Len(aTabelas[nI]) == 16 //tabelas do DW
		aTabelas[nI] := subs(alltrim(aTabelas[nI]),1,7)
	Else

		aTabelas[nI] := subs(alltrim(aTabelas[nI]),1,3)
		SX2->(DbSetOrder(1))
		If ! SX2->(DbSeek(aTabelas[nI]))
		   Loop
		Endif

		SIX->(DbSetOrder(1))
		If ! SIX->(DbSeek(aTabelas[nI]))
		   Loop
		Endif

		SX3->(DbSetOrder(1))
		If ! SX3->(DbSeek(aTabelas[nI]))
		   Loop
		Endif

	    dbUseArea(.t.,"TOPCONN",ALLTRIM(SX2->X2_ARQUIVO),'ARQ1')
		If NetErr()
		   loop
		Endif
		ARQ1->(DbCloseArea())

		IncProc(STR0164+aTabelas[nI]+"] ["+alltrim(upper(Posicione("SX2",1,aTabelas[nI],"X2_NOME")))+"]")//"Processando ["
		If aScan(aPLTab,{|x| aTabelas[nI] == x}) == 0 .and. !(aTabelas[nI] $ "SX5,AE9,AEA,BID,CC2,SYA,RE8,CVJ,CVG,CVA")
		   DbSelectArea(aTabelas[nI])
		   If MsSeek(xFilial(aTabelas[nI]))
		   	  aadd(aErro,{aTabelas[nI],upper(Posicione("SX2",1,aTabelas[nI],"X2_NOME"))})
		   Endif
		Endif
	Endif
Next

If Len(aErro) > 0
	MsgStop(STR0160)//"Não é possível fazer o processamento devido a existência de registros na sua base de dados. Por definição, este processo deve ser realizado em um banco sem dados."
	PLSCRIGEN(aErro,{ {STR0161,"@C",24} , {STR0162,"@C",200 } },STR0163) //"Tabela" "Descrição da tabela" "Tabelas encontradas com dados:"
	lOk := .F.
Endif

return lOk
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aTabelas,cCamOut,cExt,aParSau)
local nX 		:= 1
local nI 		:= 1
local cAliasTrb := ""
local nJ		:= 0
local nTot		:= RecCount()
local lAchou	:= .T.
LOCAL nInicio     := 1
LOCAL cTabPartida := GetNewPar("MV_PLSLDIN","")

BarGauge1Set(len(aTabelas))

DbSelectArea("SX6")
DbSetOrder(1)
For nI:=1 to Len(aParSau)

	lAchou := MsSeek(xFilial("SX6")+aParSau[nI][1])

	SX6->(Reclock("SX6",!lAchou))
	SX6->X6_FIL     := xFilial("SX6")
	SX6->X6_VAR  	  := aParSau[nI][1]
	SX6->X6_TIPO 	  := aParSau[nI][3]
	SX6->X6_CONTEUD := aParSau[nI][2]
	SX6->X6_CONTSPA := aParSau[nI][2]
	SX6->X6_CONTENG := aParSau[nI][2]
	SX6->(MsUnlock())

Next

If ! Empty(cTabPartida)
	nInicio := ascan(aTabelas,cTabPartida)
Endif

For nI:=nInicio to Len(aTabelas)

	If Len(aTabelas[nI]) == 7 //tabelas do DW
		IncProcG1(STR0156+aTabelas[nI]+"] ["+"TABELA DW"+"]")//"Processando tabela ["
		ProcessMessage()

		cAliasTrb := aTabelas[nI]+cChaveTab
		If !File(cCamOut+aTabelas[nI]+cChaveTab+cExt)
			MsgStop(STR0157+aTabelas[nI]+cChaveTab+"]")//"Arquivo não encontrado! ["
			Loop
		Endif
		dbUseArea(.T.,, cCamOut+aTabelas[nI]+cChaveTab+cExt, cAliasTrb, .F., .F. )
		COPY TO &aTabelas[nI] VIA "TOPCONN"
		(cAliasTrb)->( dbClosearea() )
	Else
		SX2->(DbSetOrder(1))
		If ! SX2->(DbSeek(aTabelas[nI]))
			Loop
		Endif

		SIX->(DbSetOrder(1))
		If ! SIX->(DbSeek(aTabelas[nI]))
			Loop
		Endif

		SX3->(DbSetOrder(1))
		If ! SX3->(DbSeek(aTabelas[nI]))
			Loop
		Endif

		DbSelectArea(aTabelas[nI])
		IncProcG1(STR0156+aTabelas[nI]+"] ["+alltrim(upper(Posicione("SX2",1,aTabelas[nI],"X2_NOME")))+"]")//"Processando tabela ["
		ProcessMessage()

		cAliasTrb := aTabelas[nI]+cChaveTab
		If !File(cCamOut+aTabelas[nI]+cChaveTab+cExt)
			MsgStop(STR0157+aTabelas[nI]+cChaveTab+"]")//"Arquivo não encontrado! ["
			loop
		Endif

		dbUseArea(.t.,"TOPCONN",ALLTRIM(SX2->X2_ARQUIVO),'ARQ1')
		If NetErr()
			loop
		Endif
		ARQ1->(DbCloseArea())

		dbUseArea(.T.,, cCamOut+aTabelas[nI]+cChaveTab+cExt, cAliasTrb, .F., .F. )
		aStru := (cAliasTrb)->(dbStruct())
		DbSelectArea(cAliasTrb)
		BarGauge2Set(1)
		IncProcG2(STR0158+aTabelas[nI]+"]")//"Excluindo dados da tabela ["
		ProcessMessage()
		TCSQLEXEC("DELETE FROM "+RetSqlName(aTabelas[nI]))

		DbSelectArea(cAliasTrb)
		nTot:= RecCount()
		BarGauge2Set(nTot)
		nJ:=0
		NK:=0
		DbSelectArea(cAliasTrb)
		DbGoTop()
		While !Eof()

			IncProcG2(STR0159+alltrim(str(nJ))+" de "+alltrim(str(nTot))+"]")//"Processando registros ["
			ProcessMessage()

			aTrb := {}

			For nX := 1 to Len(aStru)
				cConteudo := FieldGet(FieldPos(aStru[nX][1]))
				DbSelectArea(cAliasTrb)
				Aadd(aTrb,{FieldName(nX),cConteudo})
			Next

			PlsLoadAlias(aTabelas[nI],aTrb)

			DbSelectArea(cAliasTrb)
			dbSkip()
			nJ++
			NK++
		Enddo
		(cAliasTrb)->( dbClosearea() )
		(aTabelas[nI])->( dbClosearea() )
	Endif
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PlsLoadAlias | Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³					     								          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsLoadAlias(cAlias,aTrab)

Local nY
Local nX
Local aArea := GetArea()

dbSelectArea("SX2")
dbSeek(cAlias)

dbSelectArea(cAlias)
(cAlias)->( dbSetorder(01) )


RecLock(cAlias,.T.)
For nX := 1 to Len(aTrab)
	If &(cAlias)->(FieldPos(aTrab[nX][1])) > 0
		If ValType(&(aTrab[nX][1])) == ValType(aTrab[nX][2])
			If !("_FILIAL" $ aTrab[nX][1])
				&(aTrab[nX][1]) := aTrab[nX][2]
			Else
				&(aTrab[nX][1]) := xFilial(cAlias)
			Endif
		Endif
	Endif
Next nX
MsUnlock()

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp2  | Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function UpdEmp2(cPath,cChaveTab,cExt)

ProcRegua(SX2->(Reccount()))

SX2->(DbGoTop())
While !SX2->(Eof())

	IncProc("Processando ["+SX2->X2_CHAVE+"] ["+upper(padr(alltrim(SX2->X2_NOME),20))+"]")
	ProcessMessage()
			//tratamento para pegar erros de dicionario
	If Select('ARQ1') > 0
		ARQ1->(dbCloseArea())
	Endif

	dbUseArea(.t.,"TOPCONN",ALLTRIM(SX2->X2_ARQUIVO),'ARQ1')
	If NetErr()
		SX2->(DbSkip())
		loop
	Else
		ARQ1->(dbCloseArea())
	Endif
			//fim tratamento
	If ChkFile(SX2->X2_CHAVE)
		DbSelectArea(SX2->X2_CHAVE)
		If MsSeek(xFilial(SX2->X2_CHAVE)) //SE TEM PELO MENOS UM REGISTRO
			If !File(cPath+SX2->X2_CHAVE+cChaveTab+cExt)
				Copy To &(cPath+SX2->X2_CHAVE+cChaveTab) For .T.
			Endif
		Endif
		(SX2->X2_CHAVE)->( dbClosearea() )
	Endif

	SX2->(DbSkip())
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SaudeTab³ Autor ³ Daher				    ³ Data ³ 15.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³													          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SAÚDE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PSaudeTab()
LOCAL aNome := {}
LOCAL lOk 	:= .T.
LOCAL cRet  := ""
LOCAL nI	:= 1

cLOCAL := AllTrim(Upper(GetPvProfString(GetEnvServer(), "LocalFiles", "ADS", GetADV97())))
Do Case
Case cLOCAL == "ADS"
	cExt := ".DBF"
Case cLOCAL == "CTREE"
	cExt := ".DTC"
OtherWise
	cExt := ".DBF"
EndCase

If ! MsgYesNo(STR0147+cExt+STR0148+cPath+"] ?")//"Confirma a geração em ["##"] das tabelas do banco na pasta ["
	lOk := .F.
Endif

If lOk .and. !ExistDir(cPath)
	If MakeDir( cPath ) <> 0
		MsgStop(STR0149+cPath+STR0150)//"Diretorio "##" não encontrado e não foi possivel criá-lo."
		lOk := .F.
	Endif
EndIf

If lOk

	Processa({||UpdEmp2(cPath,cChaveTab,cExt)},STR0151,STR0152,.F.)//"Processando" "Aguarde, processando preparação dos arquivos"

	If MsgYesNo(STR0153+cPath+"] ?")//"Deseja compactar os arquivos gerados, no formato MZP, na pasta ["

		aNome := {}
		ADIR( cPath+"\*.*", aNome )

		For nI:=1 to Len(aNome)
			aNome[nI] := cPath+aNome[nI]
		Next

		cRet := MsCompress ( aNome,cPath+cArqMZIP,cSenhaGer )

		If Empty(cRet)
			MsgStop(STR0154)//"Nao foi possivel compactar os arquivos. "
			lOk := .F.
		Endif

	Endif
Endif

If lOk
	MsgStop(STR0155)//"Processamento concluido com sucesso"
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSVLDVIG ³Autor  ³ Alexander Santos            ³ Data ³ 22.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da vigencia												³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDVIG(cAlias,nOpc,oObj,cCampoDe,cCampoAte,aChave,lHelp,aMat,cCampoCod,lDtvigI,lDtvigF,cTipp)
LOCAL nPos    	  := 0
LOCAL nI      	  := 0
LOCAL nX      	  := 0
LOCAL nY      	  := 0
LOCAL nC      	  := 0
LOCAL lAltera 	  := .F.
LOCAL nRecno  	  := 0
LOCAL dVigDe  	  := CToD('')
LOCAL dVigAte 	  := CToD('')
LOCAL aCampos 	  := {}
Local cCampos     := ""
Local nColCD	  := 0
Local nColDi	  := 0
Local nColDv	  := 0
Local nPos2		  := 0
LOCAL nColTR 	  := 0
LOCAL lBCP		  := .T.
LOCAL nPos3		  := 0

DEFAULT oObj  	  := NIL
DEFAULT nOpc      := 0
DEFAULT cCampoDe  := ""
DEFAULT cCampoAte := ""
DEFAULT aChave	  := {}
DEFAULT lHelp 	  := .F.
DEFAULT aMat 	  := {}
DEFAULT cCampoCod := ""
DEFAULT lDtvigI	  := .f.
DEFAULT lDtvigF	  := .f.
DEFAULT cTipp := ""

If nOpc == 0
	If inclui
		nOpc := 3		// Incluir
	Elseif Altera
		nOpc := 4		// Alterar
	Else
		nOpc := 5		// Excluir
	Endif
Endif

// Nao valida exclusao porque nao existe relacionamento.
If nOpc == K_Excluir
	Return(.T.)
Endif

lAltera := (nOpc == K_Alterar)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica fim e maior que o inicio										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("M->"+cCampoDe) <> "U" .and. Type("M->"+cCampoAte) <> "U"
	If !Empty( &("M->"+cCampoAte) ) .And. &("M->"+cCampoDe) > &("M->"+cCampoAte)
		If lHelp
			Help( ,, 'HELP',,STR0141, 1, 0)
		Else
			MsgAlert(STR0141)//'Vigência final menor que a inicial!'
		Endif

		Return .F.
	EndIf
Endif

If !Empty(cAlias)
	nRecno := &(cAlias)->( Recno() )
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a matriz foi passada por parametro							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aMat) == 0 .and. !Empty(cAlias)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ja cadastrado												 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oObj == NIL

		If Len(aChave) == 0
			&(cAlias)->( DbSetOrder(1) )
			&(cAlias)->( DbGoTop() )
			While !&(cAlias)->( Eof() )
				If ( lAltera .And. nRecno == &(cAlias)->( Recno() ) )
					&(cAlias)->( DbSkip() )
					Loop
				EndIf
				AaDd( aMat,{ &(cAlias+"->"+cCampoDe),&(cAlias+"->"+cCampoAte) } )
				&(cAlias)->( DbSkip() )
			EndDo
		Else
			&(cAlias)->( DbSetOrder(aChave[1]) )
			If &(cAlias)->( DbSeek(aChave[2]) )
				While !(&(cAlias)->(Eof())) .and. &(cAlias)->(&(aChave[3])) == aChave[2]
					// Ignora o proprio registro.
					If ( lAltera .And. nRecno == &(cAlias)->(Recno()) )
						&(cAlias)->( dbSkip() )
						Loop
					EndIf
					AaDd( aMat,{ &(cAlias+"->"+cCampoDe),&(cAlias+"->"+cCampoAte) } )
					&(cAlias)->( DbSkip() )
				EndDo
			Endif
		Endif
	Else
		For nI := 1 To Len(oObj:oBrowse:aCols)
			cCampos := ""
			If (!EMPTY(cCampoCod) .AND. AllTrim(oObj:oBrowse:aCols[nI,6]) != AllTrim(&("M->"+cCampoCod))) .OR. n == nI .OR. Len(oObj:oBrowse:aCols) == 1
				Loop
			EndIf

			// Chave seletiva - So considera os registros com a mesma chave.
			If Len(aChave) > 0

				aCampos:= {}
				nY := 1

				For nX := 1 To Len(aChave[3])+1
					If Substr(aChave[3],nX,1) == "+" .Or. Empty(Substr(aChave[3],nX,1))
						Aadd( aCampos, SubStr(aChave[3],nY,nX - nY))
						nY := nX + 1
					Endif
				Next nX

				For nC := 1 To Len(aCampos)
					nPos := PLRETPOS(aCampos[nC],oObj:aHeader,.F.)
					If nPos > 0
						If Valtype(oObj:oBrowse:aCols[nI,nPos]) == "N"
							cCampos += cValToChar(oObj:oBrowse:aCols[nI,nPos])
						Else
							cCampos += oObj:oBrowse:aCols[nI,nPos]
						EndIf
					EndIf
				Next nC


				If !Empty(cCampos)
					If ValType(aChave[2]) == "N"
						If !(AllTrim(cCampos) == cValToChar(aChave[2]))
							Loop
						EndIf
					ElseIf !(AllTrim(cCampos) == AllTrim(aChave[2]))
						Loop
					Endif
				Endif
			Endif

			// Vigencia de
			If cAlias == "BCP"  // verificando doc obrigatorio registros vazios na grid
				nColCD := PLRETPOS("BCP_CODDOC",oObj:aHeader,.F.)
				If EMPTY(oObj:aCols[nI,nColCD])
					lBCP:=.F.
				Endif
			Endif
			nPos := PLRETPOS(cAlias+cCampoDe,oObj:aHeader,.F.)
			nPos2 := PLRETPOS(cAlias+aChave[3],oObj:aHeader,.F.)
			
			If nPos > 0 .and. nPos2>0
				dVigDe := oObj:oBrowse:aCols[nI,nPos]
			EndIf

			// Vigencia Ate
			nPos := PLRETPOS(cAlias+cCampoAte,oObj:aHeader,.F.)
			If nPos > 0 .and. nPos2>0
				dVigAte := oObj:oBrowse:aCols[nI,nPos]
			EndIf
			If nPos2>0 .and.   lBCP
				AaDd( aMat,{ dVigDe,dVigAte } )
			Endif
		Next
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja cadastrado												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos := AsCan(aMat,{ |x| Empty(x[2])} )
nPos2 := AsCan(aMat,{ |x| Empty(x[2]).AND. &("M->"+cCampoDe) >= x[2]  .AND. &("M->"+cCampoDe) >= x[1] } )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se tem vigencia com data final em aberta verifica se a data final e menor que a inicial³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAlias == "BCP"
	nPos3 := AsCan(aMat,{ |x| Empty(x[2]) .AND.  &("M->"+cCampoAte) == x[2] .AND. &("M->"+cCampoDe) >= x[2]  } )
	If nPos3 > 0 .AND. lDtvigF
		If lHelp
			Help( ,, 'HELP',,STR0142, 1, 0)
		Else
			MsgAlert(STR0142)//'Já existe uma vigência em aberto'
			
		Endif
	Return .F.

	Endif
Endif
	
If nPos > 0 .AND. nPos2  > 0

	If Empty( &("M->"+cCampoAte) )
		If lHelp
			Help( ,, 'HELP',,STR0142, 1, 0)
		Else
			MsgAlert(STR0142)//'Já existe uma vigência em aberto'
			
		Endif
		Return .F.
	EndIf

	If &("M->"+cCampoAte) >= aMat[nPos,1] 
		If lHelp
			Help( ,, 'HELP',,STR0143, 1, 0)
		Else
			MsgAlert(STR0143)//'Data final maior que a data inicial em aberto!'
		Endif
		Return .F.
	EndIf

	nPos := AsCan(aMat,{ |x| &("M->"+cCampoDe) >= x[1] .And. &("M->"+cCampoDe) <= x[2] .Or. &("M->"+cCampoDe) < x[1] .And. &("M->"+cCampoAte) > x[1] } )
	If nPos > 0
		If lHelp
			Help( ,, 'HELP',,STR0144, 1, 0)
		Else
			MsgAlert(STR0144)//'Já existe um intervalo de data que compreende a data selecionada!'
		Endif

		Return .F.
	EndIf

	nPos := AsCan(aMat,{ |x| &("M->"+cCampoAte) >= x[1] .And. &("M->"+cCampoAte) <= x[2]  } )
	If nPos > 0
		If lHelp
			Help( ,, 'HELP',,STR0144, 1, 0)
		Else
			MsgAlert(STR0144)//'Já existe um intervalo de data que compreende a data selecionada!'
		Endif
		Return .F.
	EndIf

Elseif ValType(oObj) == "O"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se e valido o intervalo																   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos := AsCan(aMat,{ |x| &("M->"+cCampoDe) <= x[2]  } )
	If nPos > 0 .and. !lDtvigI
		If lHelp
			Help( ,, 'HELP',,STR0146, 1, 0)
		Else
			MsgAlert(STR0146)  //'A data incial da nova vigência precisa ser maior que a data final da ultima vigência!'
		Endif
		Return .F.
	EndIf
	If lDtvigF 
		aMat:={}
		nColCD := PLRETPOS("BCP_CODDOC",oObj:aHeader,.F.)
		nColDi := PLRETPOS("BCP_DATINC",oObj:aHeader,.F.)
		nColDv := PLRETPOS("BCP_DATVAL",oObj:aHeader,.F.)
		nColTR := PLRETPOS("BCP_ENTREG",oObj:aHeader,.F.)
		IF nColCD > 0
			For nI := 1 To Len(oObj:aCols)
				If ( lAltera .And. nRecno == (cAlias)->( Recno() )  )
					loop
				Endif
				If !EMPTY(oObj:aCols[nI,nColCD])
					AaDd( aMat,{oObj:aCols[nI,nColCD],oObj:aCols[nI,nColDi],oObj:aCols[nI,nColDv],oObj:aCols[nI,nColTR],(cAlias)->( Recno() )} )
				Endif
			NEXT

			IF M->BCP_ENTREG == "1" .AND. EMPTY(M->BCP_DATINC)
				If lHelp
					Help( ,, 'HELP',,STR0144, 1, 0)
				Else
					MsgAlert(	STR0253 ) //'Informar a Data de Inclusão!'
				Endif
				Return .F.
			ENDIF
		ENDIF
		IF nColCD == 0 .OR. M->BCP_ENTREG == "1" .OR. !EMPTY(M->BCP_DATINC)
			nPos2 := AsCan(aMat,{ |x| &("M->"+"BCP_CODDOC")  == x[1]  } )
			nPos  := AsCan(aMat,{ |x| &("M->"+cCampode) == x[3]  .and. &("M->"+"BCP_CODDOC")  == x[1]   } )	//	.AND. M->BCP_ENTREG  == x[4]
			If nPos > 0 .AND. nPos2 > 0
				If lHelp
					Help( ,, 'HELP',,STR0249, 1, 0)
				Else
					MsgAlert(STR0254) //"A data Final da nova vigência não pode ser vazia ou igual a data Inicial da ultima vigência!"
				Endif
				Return .F.
			endif

			nPos := AsCan(aMat,{ |x| &("M->"+cCampoAte) >= x[2] .and. &("M->"+cCampoAte) == x[3] .AND. &("M->"+"BCP_CODDOC")  == x[1]  } )//nPos := AsCan(aMat,{ |x| &("M->"+cCampoAte) >= x[2] .and. &("M->"+cCampoAte) <= x[3] .AND. M->BCP_ENTREG  == x[4] .AND. &("M->"+"BCP_CODDOC")  == x[1]  } )
			If nPos > 0 .AND. nPos <> nPos2
				If lHelp
					Help( ,, 'HELP',,STR0144, 1, 0)
				Else
					MsgAlert(STR0144)//'Já existe um intervalo de data que compreende a data selecionada!'
				Endif
				Return .F.
			EndIf

			nPos := AsCan(aMat,{ |x| &("M->"+cCampode) == x[3] .or.  &("M->"+cCampode) == x[2]   .AND. &("M->"+"BCP_CODDOC")  == x[1]   } )//.AND. M->BCP_ENTREG  == x[4]
			If nPos > 0 .AND. nPos <> nPos2
				If lHelp
					Help( ,, 'HELP',,STR0144, 1, 0)
				Else
					MsgAlert(STR0144)//'Já existe um intervalo de data que compreende a data selecionada!'
				Endif
				Return .F.
			EndIf

			nPos := AsCan(aMat,{ |x| &("M->"+cCampode) <= x[3] .AND.  &("M->"+cCampode) >= x[2]   .AND. &("M->"+"BCP_CODDOC")  == x[1]   } )//.AND. M->BCP_ENTREG  == x[4]
			If nPos > 0 .AND. nPos <> nPos2
				If lHelp
					Help( ,, 'HELP',,STR0144, 1, 0)
				Else
					MsgAlert(STR0144)//'Já existe um intervalo de data que compreende a data selecionada!'
				Endif
				Return .F.
			EndIf

			nPos := AsCan(aMat,{ |x| &("M->"+cCampoAte) == x[2] .AND. &("M->"+"BCP_CODDOC")  == x[1]   } )//.AND. M->BCP_ENTREG  == x[4]
			If nPos > 0 .AND. nPos <> nPos2
				If lHelp
					Help( ,, 'HELP',,STR0144, 1, 0)
				Else
					MsgAlert(STR0144)//'Já existe um intervalo de data que compreende a data selecionada!'
				Endif
				Return .F.
			EndIf
		ENDIF

		aMat:={}
	Endif
EndIf

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PLSINTVAL ³Autor  ³ Alexander Santos            ³ Data ³ 22.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao de intervalo de datas									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSINTVAL(cAlias,cDatDe,cDatAte,dDatAnalise,dMDatDe,dMDatAte)
LOCAL lRet 		   := .F.
DEFAULT dDatAnalise	:= iIf(GetNewPar("MV_PLSRADP","1")=="1",Date(),dDataBase)
DEFAULT dMDatDe 		:= nil
DEFAULT dMDatAte 	:= nil
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida se a data esta entre um intervalo valido
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if &(cAlias)->(FieldPos(cDatDe)) > 0 .and. &(cAlias)->(FieldPos(cDatAte)) > 0

	if dMDatDe <> nil .and. dMDatAte <> nil

		if empty(&(cAlias+"->"+cDatDe))
			lRet := dtos(dDatAnalise) <= dtos(&(cAlias+"->"+cDatAte)) .and. dtos(dMDatDe) <= dtos(&(cAlias+"->"+cDatAte))

		elseif empty(&(cAlias+"->"+cDatAte)) .and. empty(dMDatDe)
			lRet := dtos(dMDatAte) >= dtos(&(cAlias+"->"+cDatDe))

		elseif empty(dDatAnalise)
			if empty(dMDatAte)
				lRet := dtos(&(cAlias+"->"+cDatAte)) >= dtos(dMDatDe) .or. empty(&(cAlias+"->"+cDatAte))
			else
				lRet := dtos(&(cAlias+"->"+cDatAte)) <= dtos(dMDatAte)
			endIf
		else
			lRet := (dtos(dDatAnalise) >= dtos(&(cAlias+"->"+cDatDe))) .and. (dtos(dDatAnalise) <= dtos(&(cAlias+"->"+cDatAte)) .or. empty(&(cAlias+"->"+cDatAte)))
		endIf

	else
		lRet := (dtos(dDatAnalise) >= dtos(&(cAlias+"->"+cDatDe))) .and. (dtos(dDatAnalise) <= dtos(&(cAlias+"->"+cDatAte)) .or. empty(&(cAlias+"->"+cDatAte)))
	endIf
else
	lRet := .T.
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SeekB24   ºAutor  ³Geraldo Felix Jr.   º Data ³  08/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe tabela de preço generica vinculada a RDA º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise)
LOCAL aRet	:= {}

If B24->(MsSeek(xFilial("B24")+cCodRDA+cCodInt+Subs(cCodLoc,1,3)))

	While !B24->( Eof() ) .and.;
		 B24->B24_CODINT == cCodInt .and. B24->B24_CODIGO == cCodRDA .and. B24->B24_CODLOC == Subs(cCodLoc,1,3)

		If PLSINTVAL("B24","B24_VIGINI","B24_VIGFIN",dDatAnalise)
			Aadd(aRet, B24->B24_TABPRE)
		Endif

		B24->( dbSkip() )
	Enddo
Endif

Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSFORHIS ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravacao do historico de autorizacao forcada			      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSFORHIS(nOpc,cOrigem,cAliasCab,aAutFor,aCopHCri)
LOCAL nFor  	:= 1
LOCAL nCri		:= 1
LOCAL lInc  	:= .F.
LOCAL cSequen 	:= ""
LOCAL cCodPad 	:= ""
LOCAL cCodPro 	:= ""
LOCAL cCodCri 	:= ""
LOCAL cDesCri 	:= ""
LOCAL cInfCri	:= ""
LOCAL aControl	:= {{},{}}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Numero da autorizacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cOpeMov := &(cAliasCab+"->"+cAliasCab+"_OPEMOV")
cAnoAut := &(cAliasCab+"->"+cAliasCab+"_ANOAUT")
cMesAut := &(cAliasCab+"->"+cAliasCab+"_MESAUT")
cNumAut := &(cAliasCab+"->"+cAliasCab+"_NUMAUT")

BDS->( DbSetOrder(1) ) //BDS_FILIAL + BDS_OPEMOV + BDS_ANOAUT+ BDS_MESAUT + BDS_NUMAUT + BDS_ORIGEM + BDS_CODPAD + BDS_CODPRO + BDS_SEQUEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Cabecalho da autorizacao forcada
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

If Len(aAutFor) > Len(aCopHCri)

	For nFor := 1 To Len(aAutFor) - Len(aCopHCri)

		If Len(aCopHCri) > 0
			AAdd(aCopHCri,aCopHCri[Len(aCopHCri)])
		Endif

	Next nFor

ElseIf Len(aAutFor) < Len(aCopHCri)

	For nFor := 1 To Len(aCopHCri) - Len(aAutFor)

		If Len(aAutFor) > 0
			AAdd(aAutFor,aAutFor[Len(aAutFor)])
		EndIf

	Next nFor

EndIf

For nFor := 1 To Len(aAutFor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se ja existir posiciono
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If aAutFor[nFor,8] > 0
		BDS->( DbGoTo( aAutFor[nFor,8] ) )
	Else
		lInc := .T.
	EndIf

	If lInc
		lInc := !BDS->( MsSeek( xFilial("BDS") + cOpeMov + cAnoAut + cMesAut + cNumAut + cOrigem + aAutFor[nFor,2] + aAutFor[nFor,3] + Iif( Len(aAutFor[nFor])>=14,aAutFor[nFor,14],"") ) )
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Sequen
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cSequen := Iif( Len(aAutFor[nFor])>=14,aAutFor[nFor,14],"")
	cCodPad := aAutFor[nFor,2]
	cCodPro := aAutFor[nFor,3]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se nao for exclusao
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If nOpc <> K_Excluir

		If lInc .And. AScan(aControl[1], {|x| x == xFilial("BDS")+cOpeMov+cAnoAut+cMesAut+cNumAut+cOrigem+cCodPad+cCodPro+DTOS(aAutFor[nFor,10])+Subs(StrTran(aAutFor[nFor,11],":",""),1,4) } ) == 0
			BDS->(RecLock("BDS",.T.) )
			BDS->BDS_FILIAL := xFilial("BDS")

			BDS->BDS_OPEMOV := cOpeMov
			BDS->BDS_ANOAUT := cAnoAut
			BDS->BDS_MESAUT := cMesAut
			BDS->BDS_NUMAUT := cNumAut

			If BDS->(FieldPos("BDS_SEQUEN")) > 0
				BDS->BDS_SEQUEN := cSequen
			EndIf

			BDS->BDS_CODPAD := cCodPad
			BDS->BDS_CODPRO := cCodPro
			BDS->BDS_OPESIS := PLSRtCdUsr()
			BDS->BDS_NOMOPE := PLRETOPE()
			BDS->BDS_DATA   := aAutFor[nFor,10]
			BDS->BDS_HORA   := Subs(StrTran(aAutFor[nFor,11],":",""),1,4)
			BDS->BDS_ORIGEM := cOrigem //1=Consulta;2=SADT;3=Internacao;4=Odontologico;5=Reembolso

			If BDS->(FieldPos("BDS_USUARI")) > 0
				BDS->BDS_USUARI	:= &(cAliasCab+"->"+cAliasCab+"_OPEUSR")+&(cAliasCab+"->"+cAliasCab+"_CODEMP")+&(cAliasCab+"->"+cAliasCab+"_MATRIC")+&(cAliasCab+"->"+cAliasCab+"_TIPREG")
			EndIf

			If BDS->(FieldPos("BDS_DESUSU")) > 0
				BDS->BDS_DESUSU	:= &(cAliasCab+"->"+cAliasCab+"_NOMUSR")
			EndIf

			If BDS->(FieldPos("BDS_CODRDA")) > 0

				If cAliasCab == "B4A"
					BDS->BDS_CODRDA	:= ""
				Else
					BDS->BDS_CODRDA	:= &(cAliasCab+"->"+cAliasCab+"_CODRDA")
				EndIf
			EndIf

			If BDS->(FieldPos("BDS_NOMRDA")) > 0

				If cAliasCab == "B4A"
					BDS->BDS_NOMRDA	:= ""
				Else
					BDS->BDS_NOMRDA	:= &(cAliasCab+"->"+cAliasCab+"_NOMRDA")
				EndIf
			EndIf

			If BDS->(FieldPos("BDS_CODMOT")) > 0
				BDS->BDS_CODMOT	:= If(Len(aAutFor[nFor])>=12,aAutFor[nFor,12],"")
			EndIf

			If BDS->(FieldPos("BDS_OBSMOT")) > 0
				BDS->BDS_OBSMOT	:= If(Len(aAutFor[nFor])>=13,aAutFor[nFor,13],"")
			EndIf

			BDS->( MsunLock() )

			AAdd(aControl[1],xFilial("BDS")+cOpeMov+cAnoAut+cMesAut+cNumAut+cOrigem+cCodPad+cCodPro+DTOS(aAutFor[nFor,10])+Subs(StrTran(aAutFor[nFor,11],":",""),1,4))

		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Itens
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If PLSALIASEXI("B67")
			B67->( DbSetOrder(1) ) //B67_FILIAL + B67_OPEMOV + B67_ANOAUT + B67_MESAUT + B67_NUMAUT + B67_ORIGEM + B67_SEQUEN + B67_CODPAD + B67_CODPRO + B67_CODCRI + B67_DESCRI + B67_INFORM

			For nCri := 1 To Len(aCopHCri[nFor])
				B67->(DbGoTop())

				If Empty(aAutFor[nFor,2])
					aAutFor[nFor,2]:=Space(TamSX3("B67_CODPAD")[1])
				Endif
				If Empty(aAutFor[nFor,3])
					aAutFor[nFor,3]:=Space(TamSX3("B67_CODPRO")[1])
				Endif

				If Len(aAutFor[nFor])>=14
					If Empty(aAutFor[nFor,14])
						aAutFor[nFor,14]:=Space(TamSX3("B67_SEQUEN")[1])
					Endif
				Endif
				//³Codigo da Critica
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				cCodCri := aCopHCri[nFor,nCri,1]
				cDesCri := Iif( !Empty(aCopHCri[nFor,nCri,2]), aCopHCri[nFor,nCri,2],BCT->( Posicione("BCT",1,xFilial("BCT") + &(cAliasCab+"->"+cAliasCab+"_OPEMOV") + aCopHCri[nFor,nCri,1],"BCT_DESCRI") ) )
				cInfCri	:= aCopHCri[nFor,nCri,3]

				// So grava o cabeçalho das criticas.
				If Empty(cCodCri)
					Loop
				Endif

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³Verifica se nao existe
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

				If AScan(aControl[2], {|x| x == xFilial("B67")+cSequen+cCodPad+cCodPro+cOpeMov+cAnoAut+cMesAut+cNumAut+cOrigem+cCodCri+cDesCri+cInfCri}) == 0

					If !B67->(DbSeek(xFilial("B67")+cOpeMov+cAnoAut+cMesAut+cNumAut+cOrigem+cCodPad+cCodPro+cCodCri+cDesCri+cInfCri+SPACE((Len(B67->B67_INFORM)-Len(Alltrim(cInfCri))))+cSequen  ))
						B67->( RecLock("B67",.T.) )
						B67->B67_FILIAL := xFilial("B67")
						B67->B67_SEQUEN := cSequen
						B67->B67_CODPAD := cCodPad
						B67->B67_CODPRO := cCodPro
						B67->B67_OPEMOV := cOpeMov
						B67->B67_ANOAUT := cAnoAut
						B67->B67_MESAUT := cMesAut
						B67->B67_NUMAUT := cNumAut
						B67->B67_ORIGEM := cOrigem
						B67->B67_CODCRI	:= cCodCri
						B67->B67_DESCRI	:= cDesCri
						B67->B67_INFORM	:= cInfCri
						B67->( dbCommit() )
						B67->( MsunLock() )

						AAdd(aControl[2],xFilial("B67")+cSequen+cCodPad+cCodPro+cOpeMov+cAnoAut+cMesAut+cNumAut+cOrigem+cCodCri+cDesCri+cInfCri)
					EndIf
				EndIf
			Next
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se for exclusao e o registro existir
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	ElseIf nOpc == K_Excluir .And. !lInc
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Deleta o iten
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If PLSALIASEXI("B67")
			B67->( DbSetOrder(1) ) //B67_FILIAL + B67_OPEMOV + B67_ANOAUT + B67_MESAUT + B67_NUMAUT + B67_ORIGEM + B67_SEQUEN + B67_CODPAD + B67_CODPRO + B67_CODCRI + B67_DESCRI + B67_INFORM

			If B67->( MsSeek( xFilial("B67") + BDS->(BDS_OPEMOV+BDS_ANOAUT+BDS_MESAUT+BDS_NUMAUT+BDS_ORIGEM+BDS_SEQUEN+BDS_CODPAD+BDS_CODPRO) ) )
				While !B67->( Eof() ) .And. BDS->(BDS_FILIAL+BDS_OPEMOV+BDS_ANOAUT+BDS_MESAUT+BDS_NUMAUT+BDS_ORIGEM+BDS_SEQUEN+BDS_CODPAD+BDS_CODPRO) == B67->(B67_FILIAL+B67_OPEMOV+B67_ANOAUT+B67_MESAUT+B67_NUMAUT+B67_ORIGEM+B67_SEQUEN+B67_CODPAD+B67_CODPRO)

					B67->( RecLock("B67",.F.) )
					B67->( DbDelete() )
					B67->( MsUnLock() )

					B67->( DbSkip() )
				EndDo

			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Deleta o cabecalho
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		BDS->( RecLock("BDS",.F.) )
		BDS->( DbDelete() )
		BDS->( MsUnLock() )
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSErr     ³ Autor ³                     ³ Data ³ 11/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tratamento de Erro para QUERY            				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSErr(e)
	Help(" ",1,"ERR_FORM",,e:Description,3,1)
BREAK
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSINFPRO ºAutor  ³Totvs				 º Data ³  03/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a informacao do procedimento					      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSINFPRO()

LOCAL aArea  := GetArea()
LOCAL cAlias
LOCAL cRet := " " 
Local cTipGener := GETNEWPAR("MV_PLSTIPG","7,8,9")

IF !(AllTrim(B53->B53_TIPO) $ cTipGener) // Rotina Genéricas - OUTROS
	If AllTrim(B53->B53_TIPO) $ "1,2,4"
		cAlias := "BE2"
	ElseIf AllTrim(B53->B53_TIPO) == "3"

		If Alias() $ "BQZ|B4A"
			cAlias := "BQV"
		Else
			cAlias := "BEJ"
		EndIf
	ElseIf AllTrim(B53->B53_TIPO) == "5"
		cAlias := "B45"
	ElseIf AllTrim(B53->B53_TIPO) == "6"
		cAlias := "B4C"
	ElseIf AllTrim(B53->B53_TIPO) == "11"
		cAlias := "BQV"		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se o campo existe
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If BR8->(FieldPos("BR8_INFPRO")) > 0
		BR8->(DbSetOrder(3))
		If BR8->(MsSeek(xFilial("BR8")+(cAlias)->&(cAlias+"_CODPRO")))
			cRet := BR8->BR8_INFPRO
		Endif
	EndIf
EndIf
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | PlsCkInd ºAutor  ³ TOTVS              º Data ³  20/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao verifica a existencia de um indice no SIX            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCkInd(cIndex,cAviso,cTitulo)
Default cAviso := ""
Default cTitulo := ""

SIX->(dbSetOrder(1))
If !SIX->(dbSeek(cIndex))
	If !Empty(cAviso)
		MsgInfo(cAviso,cTitulo)
	EndIf
	Return .F.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | PlsCkCon ºAutor  ³ TOTVS              º Data ³  20/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se procedimento é Consulta                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCkCon(cTipGui,cCodTab,cCodPro)

PutHelp("PPLSCKCON",{STR0188},{},{},.f.) //"Procedimento Invalido."
PutHelp("SPLSCKCON",{STR0189,STR0190},{},{},.f.) //"Para este tipo de guia, deve-se "###"informar procedimento de consulta."

IF !PlsIsCon(cCodTab,cCodPro).and.cTipGui=="01"
	Help("",1,"PLSCKCON")
	Return .F.
EndIf

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PL790NMAUD³ Autor ³ Totvs		            ³ Data ³ 26.09.11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna Movimentacao da auditoria						  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL790NMAUD(cAliMov,cRecMov,cSeqPro)
LOCAL cChave  	:= ""
LOCAL aMatDad 	:= {}
DEFAULT cSeqPro := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona no registro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cChave := xFilial("B72") + cAliMov + cRecMov + Iif( Empty(cSeqPro),"",cSeqPro )

oGEN := PLSREGIC():New()
oGEN:GetDadReg("B72",1,cChave )

If oGEN:lFound
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Monta lista de procedimentos
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	While !B72->( Eof() ) .And. cChave == B72->(B72_FILIAL + B72_ALIMOV + B72_RECMOV) + Iif( Empty(cSeqPro),"",B72->B72_SEQPRO )

		AaDd(aMatDad,{	B72->B72_DATMOV,;
						USRRETNAME(B72->B72_OPERAD),;
						RETCBOX("B72_PARECE",B72->B72_PARECE),;
						RETCBOX("B72_ACOTOD",B72->B72_ACOTOD),;
						AllTrim(B72->(B72_CODPAD + "-" + B72_CODPRO))+" - "+PadR(Posicione("BR8",1,xFilial("BR8")+B72->(B72_CODPAD+B72_CODPRO),"BR8_DESCRI"),80),;
						B72->B72_CODGLO + " - " + Posicione("BCT",1,xFilial("BCT")+B53->B53_CODOPE+B72->B72_CODGLO,"BCT_DESCRI"),;
						B72->B72_MOTIVO + " - " + Posicione("SX5",1, xFilial("SX5") + "BU" + B72->B72_MOTIVO,"X5DESCRI()"),;
						B72->B72_VLRAUT,;
						B72->B72_QTDAUT,;
						B72->B72_OBSANA} )

	B72->( DbSkip() )
	EndDo

EndIf

oGEN:Destroy()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra os dados															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aMatDad) > 0

	nTam := Len( aMatDad[1] )

	DEFINE MSDIALOG oDlg TITLE "Movimentação da Auditoria" FROM ndLinIni,ndColIni TO ndLinFin+10,ndColFin+32 OF GetWndDefault()

		oBrw := TcBrowse():New( ndLinIni+25,ndColIni-8,480,160,,,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.)

		oBrw:AddColumn(TcColumn():New("Data"			,{|| aMatDad[oBrw:nAt,1] },"@D",nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Auditor"			,{|| OemToAnsi(aMatDad[oBrw:nAt,2]) },"@!",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Parecer"			,{|| OemToAnsi(aMatDad[oBrw:nAt,3]) },"@!",nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Cons. Todos"		,{|| OemToAnsi(aMatDad[oBrw:nAt,4]) },"@!",nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Procedimento"	,{|| OemToAnsi(aMatDad[oBrw:nAt,5]) },"@!",nil,nil,nil,180,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Glosa"			,{|| OemToAnsi(aMatDad[oBrw:nAt,6]) },"@!",nil,nil,nil,180,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Motivo"			,{|| OemToAnsi(aMatDad[oBrw:nAt,7]) },"@!",nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Valor Aut."		,{|| aMatDad[oBrw:nAt,8] },"@E 999,999,999.9999",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
		oBrw:AddColumn(TcColumn():New("Qtd. Aut."		,{|| aMatDad[oBrw:nAt,9] },"9999.99",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))

		oBrw:SetArray(aMatDad)
		oBrw:bChange    := {|| cMemo := aMatDad[oBrw:nAt,10], Eval(oMemo:bSetGet),oMemo:Refresh() }
		cMemo 			:= aMatDad[oBrw:nAt,10]

		@ 200,ndColIni-8 SAY "Obs. Analise" PIXEL SIZE 55,9 OF oDlg

		oMemo := TMultiGet():New(210,ndColIni-8,{|u| If( PCount()>0, cMemo:=u, cMemo ) },oDlg,480,60,,,,,,.T.,,,,,,.T.)
		oMemo:lWordWrap := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Ativa o dialogo...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	ACTIVATE MSDIALOG oDlg On Init Eval({|| EnChoiceBar(oDlg,{|| oDlg:End() },{|| oDlg:End() },.F.,)}) CENTER
Else
    MsgAlert("Nao existe movimentacao!")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RETCBOX		ºAutor  ³Totvs           º Data ³  22/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o conteudo ou uma matriz do box do campo		 	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RETCBOX(cCampo,cConteudo)
LOCAL nI 	:= 0
LOCAL aRet  := {}
LOCAL cRet	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Monta matriz do box
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aRet := RetSx3Box( X3CBox( Posicione('SX3',2,cCampo,'X3_CBOX') ),,,1 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Verifica se o conteudo existe
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nPos := aScan(aRet,{|x| x[2] = cConteudo})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Retorna o texto
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nPos>0
	cRet := AllTrim(aRet[nPos,3])
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLR997Fil ºAutor  ³Microsiga           º Data ³  01/16/12       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para montar Pagamentos efetuados para calculo do        º±±
±±º          ³ Demonstrativo de imposto de Renda  Folha Pagam e Contas Receberº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLR997Fil(cOper,cEmpDe,cEmpAte,cConDe,cConAte,cSubDe,cSubAte,cMatDe,cMatAte,nAno,nTipo,nListar,lWeb,lReemb)
Local 	cQuery	:=	""
Local 	nValor	:=	0
Local 	nValorJ	:=0
local	nValorD	:=0
local	nvalSald:=0
Local 	nPos1	:=	0
Local 	lFlag   := .F.
Local 	aRecDes	:=	{}
Local 	arecDes1:=	{}
Local 	cSE5Pre := 	""
Local 	cSE5Num :=	""
Local 	cSE5Parc :=	""
Local 	cSE5Tipo :=	""
Local	aRecDesT :=	{}
Local 	aRecDesR := {}
Local 	aInfReem := {}
Local 	aRecDes3:=	{}
Local	cSrcNumCo:=	""
Local 	nperc	:=0
Local 	npercJ	:=1
Local 	npercD	:=1
Local 	npercM	:=0
Local 	aRecSE5	:=	{}
Local 	aRecDes2:=	{}
Local   cTpDoc	 := GetNewPar('MV_PLDM001','VL') //Indica quais tipos de titulos o sistema deve considerar para somatoria do valor financeiro. Sem parâmetro considera o tipo 'VL' (E5_TIPODOC)
Local 	cTpBaixa := GetNewPar('MV_PLDM002','DAC') //Indica motivos de baixa de títulos a receber que não serão considerados no valor financeiro. Sem o parâmetro considera o motivo DAC - E5_MOTBX
Local 	cCodNEve := GetNewPar("MV_PLDM003","") //Indica códigos de lançamentos de cobrança que não serão considerados na composição do custo BM1_CODTIP
Local 	cCodEve	 := GetNewPar("MV_PLDM004","") //Indica códigos de eventos de lançamentos da cobrança que não serão considerados na composição do custo BM1_CODEVE
Local 	cTpLanc  := GetNewPar("MV_PLDM006","") //Verbas da gestão de pessoal que não deverão ser consideradas para geração da DMED
Local 	lRetSe5	 :=.T.
Local 	lRetSRC	 :=.T.
Local	cDtBaixa :=Space(TamSx3("E1_BAIXA")[1])
Local 	nSaldo:=0
Local cSe5Ano	:=0
Local cSe5Mes	:=""
Local nDifer	:=1
Local nValbm1:=0
Local nItebm1:=0
Local nI:=0
local aRegSE5:={}
lOCAL nSe5	:=0
Local lJur	:=.f.
Local aCliReemb := {}

Default cOper	:=	""
Default cEmpDe	:=	""
Default cEmpAte	:=	""
Default cConDe	:=	""
Default cConAte	:=	""
Default cSubDe	:=	""
Default cSubAte	:=	""
Default cMatDe	:=	""
Default cMatAte	:=	""
Default nAno	:=	""
Default nTipo	:=	""
Default nListar	:=	""
Default lReemb	:= .T.

cTpDoc   := IIf(!Empty(cTpDoc),"'" + Replace(AllTrim(cTpDoc),",","','") + "'","")
cTpBaixa := IIf(!Empty(cTpBaixa),"'" + Replace(AllTrim(cTpBaixa),",","','") + "'","")
cTpLanc  := IIf(!Empty(cTpLanc),"'" + Replace(AllTrim(cTpLanc),",","','") + "'","")
cCodNeve := IIf(!Empty(cCodNeve),"'" + Replace(AllTrim(cCodNEve),",","','") + "'","")
cCodEve  := IIf(!Empty(cCodEve),"'" + Replace(AllTrim(cCodEve),",","','") + "'","")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa o arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BUSCA INFORMAÇÕES REFERENTE A SE1- CONTAS A RECEBER                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "SELECT     DISTINCT BBT.BBT_CODOPE, BBT.BBT_CODEMP, BBT.BBT_CONEMP, BBT.BBT_VERCON,BBT.BBT_SUBCON, BBT.BBT_VERSUB ,SE1.E1_CLIENTE,   "
cQuery += "           SE1.E1_LOJA, SE1.E1_CODEMP, SE1.E1_MATRIC,SE1.E1_EMISSAO, SE1.E1_VENCTO, SE1.E1_BAIXA, "
cQuery += "			  SE1.E1_PREFIXO PREFIXO, SE1.E1_TIPO TIPO, SE1.E1_NUM NUMERO, SE5.E5_VALOR,SE5.E5_PARCELA PARC,SE1.E1_CLIENTE CLIENTE,SE1.E1_VALJUR ,SE5.E5_DTDIGIT E5DATA    "
cQuery += "   FROM  "+ RetSqlName("BBT")+" BBT "
cQuery += "   JOIN " + RetSqlName("SE1") + "  SE1 ON BBT.BBT_CLIFOR = SE1.E1_CLIENTE AND BBT.BBT_PREFIX=SE1.E1_PREFIXO  AND  BBT.BBT_NUMTIT = SE1.E1_NUM   "
cQuery += "   AND E1_FILIAL='" + xFilial("SE1") +"' AND SE1.D_E_L_E_T_ = ''  "
cQuery += "   JOIN "+ RetSqlName("SE5") +"  SE5 ON SE1.E1_CLIENTE = SE5.E5_CLIENTE AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_PARCELA = SE5.E5_PARCELA AND SE1.E1_NUM = SE5.E5_NUMERO  "
cQuery += "   AND  SE1.E1_LOJA = SE5.E5_LOJA AND SE1.E1_BAIXA <> '"+ cDtBaixa  +"' AND SE5.E5_FILIAL='" + xFilial("SE5") +"'  AND SE5.D_E_L_E_T_ = '' "
If !Empty(cTpDoc)
	cQuery += "AND SE5.E5_TIPODOC IN ("+cTpDoc+") "
EndIf

If !Empty(cTpBaixa)
	cQuery += "AND SE5.E5_MOTBX NOT IN ("+cTpBaixa+") "
EndIf
cQuery += "   AND SUBSTRING(SE5.E5_DATA  ,1,4)    = '" + cvaltochar(nAno)   + "' "
cQuery += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "
cQuery += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
cQuery += "   AND BBT.BBT_CODEMP >= '" + cEmpDe    + "' AND BBT.BBT_CODEMP <= '" + cEmpAte + "' "
cQuery += "   AND BBT.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SE1.E1_CLIENTE, SE1.E1_PREFIXO, SE1.E1_TIPO, SE1.E1_NUM, SE1.E1_BAIXA "
cSql := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB2",.F.,.T.)


If TRB2->(Eof())
	lRetSe5	 :=.F.
Endif

While !TRB2->(Eof())

	If !EMPTY(TRB2->PREFIXO)
		cSE5Pre 	+= TRB2->PREFIXO +'/'
	Endif
	If !EMPTY(TRB2->NUMERO)
		cSE5Num 	+=TRB2->NUMERO 	+'/'
	Endif
	If !EMPTY(TRB2->PARC)
		cSE5Parc 	+=TRB2->PARC 	+'/'
	Endif
	If !EMPTY(TRB2->TIPO)
		cSE5Tipo 	+=TRB2->TIPO 	+'/'
	Endif
	If !EMPTY(TRB2->E5DATA)
		cSe5Mes 	+= SUBSTR(TRB2->E5DATA,5,2) 	+'/'
	Endif

	TRB2->(dbSkip())

EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB2->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BUSCA INFORMAÇÕES REFERENTE A SRC- FOLHA DE PAGAMENTO                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery:=""
cQuery := "	SELECT  SRC.RC_PLNUCO ,SRC.RC_MAT CLIENTE,BBT.BBT_CODOPE, BBT.BBT_PREFIX PREFIXO,BBT.BBT_PARCEL PARC,"
cQuery += " 		BBT.BBT_CODEMP, BBT.BBT_CONEMP, BBT.BBT_VERCON,BBT.BBT_SUBCON, BBT.BBT_VERSUB,BBT_NUMTIT NUMERO,SRC.RC_TIPO1,SRC.RC_MAT   "
cQuery += "   FROM  "+ RetSqlName("BBT")+" BBT "
cQuery += "   JOIN " + RetSqlName("SRC") + "  SRC ON BBT.BBT_AGMTFU = SRC.RC_MAT AND BBT.BBT_NUMCOB =SRC.RC_PLNUCO AND RC_FILIAL  = '" + xFilial("SRC") + "'  AND SRC.D_E_L_E_T_ = '' "
cQuery += "   AND SRC.RC_TIPO1 = 'V'    "
cQuery += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "
cQuery += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
cQuery += "   AND BBT.BBT_CODEMP >= '" + cEmpDe    + "' AND BBT.BBT_CODEMP <= '" + cEmpAte + "' "
cQuery += "   AND BBT.BBT_ANOTIT    = '" + cvaltochar(nAno)   + "' "
cQuery += "   AND BBT.D_E_L_E_T_ = ' ' "

cQuery += " ORDER BY BBT.BBT_CODOPE, BBT.BBT_CODEMP, BBT.BBT_CONEMP, BBT.BBT_VERCON,BBT.BBT_SUBCON, BBT.BBT_VERSUB "
cSql := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)


If TRB1->(Eof())
	lRetSRC	 :=.F.
Endif

While !TRB1->(Eof())
	If !EMPTY(TRB1->PREFIXO)
	cSE5Pre 	+= TRB1->PREFIXO +'/'
	Endif
	If !EMPTY(TRB1->NUMERO)
	cSE5Num 	+=TRB1->NUMERO 	+'/'
	Endif
	TRB1->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB1->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Levantamento da Composição                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !lRetSe5 .and. !lRetSRC
	if !lWeb
		MsgInfo(STR0206, STR0200)    //"Nenhuma informação foi encontrada para a seleção!"###"Atenção"
		Return({aRecDes,aRecDesT,aRecDesR})
	eLSE
		Return({aRecDes,aRecDesT,aRecDesR})
	eNDIF

Endif

nVlrBx  := 0
nVlrBM1 := 0
aRegSE5 := {}

cSQL := " SELECT "
cSQL += " 	E5_VALOR, E5_RECPAG,E5_DATA,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_TIPODOC,E5_CLIFOR,E5_LOJA "
cSQL += " FROM " + RetSQLName("SE5")
cSQL += " WHERE E5_FILIAL  = '" +xFilial("SE5")+ "' AND "

If !Empty(AllTrim(cSE5Pre))

	cSQL += " (E5_PREFIXO IN ("

		cSQL += "SELECT SE1.E1_PREFIXO PREFIXO "

		cSQL += "   FROM  "+ RetSqlName("BBT")+" BBT "

		cSQL += "   JOIN " + RetSqlName("SE1") + "  SE1 ON BBT.BBT_CLIFOR = SE1.E1_CLIENTE AND BBT.BBT_PREFIX = SE1.E1_PREFIXO AND BBT.BBT_NUMTIT = SE1.E1_NUM AND E1_FILIAL = '" + xFilial("SE1") +"' AND SE1.D_E_L_E_T_ = ''  "
		cSQL += "   JOIN " + RetSqlName("SE5") + "  SE5 ON SE1.E1_CLIENTE = SE5.E5_CLIENTE AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_PARCELA = SE5.E5_PARCELA AND SE1.E1_NUM = SE5.E5_NUMERO AND SE1.E1_LOJA = SE5.E5_LOJA AND SE1.E1_BAIXA <> '"+ cDtBaixa  +"' AND SE5.E5_FILIAL = '" + xFilial("SE5") +"'  AND SE5.D_E_L_E_T_ = '' "
					If !Empty(cTpDoc)
						cSQL += "AND SE5.E5_TIPODOC IN ("+cTpDoc+") "
					EndIf

					If !Empty(cTpBaixa)
						cSQL += "AND SE5.E5_MOTBX NOT IN ("+cTpBaixa+") "
					EndIf
		cSQL += "   AND SUBSTRING(SE5.E5_DATA  ,1,4)    = '" + cvaltochar(nAno)   + "' "

		cSQL += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "

		cSQL += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
		cSQL += "   AND BBT.BBT_CODEMP BETWEEN '" + cEmpDe    + "' AND '" + cEmpAte + "' "
		cSQL += "   AND BBT.BBT_MATRIC BETWEEN '" + cMatDe    + "' AND '" + cMatAte + "' "
		cSQL += "   AND BBT.D_E_L_E_T_ = ' ' "

		cSQL += " GROUP BY SE1.E1_PREFIXO) "

	cSQL += "	OR E5_PREFIXO IN ("

		cSQL += "	SELECT BBT.BBT_PREFIX PREFIXO "
		cSQL += "   FROM  "+ RetSqlName("BBT")+" BBT "
		cSQL += "   JOIN " + RetSqlName("SRC") + "  SRC ON BBT.BBT_AGMTFU = SRC.RC_MAT AND BBT.BBT_NUMCOB = SRC.RC_PLNUCO AND RC_FILIAL  = '" + xFilial("SRC") + "'  AND SRC.RC_TIPO1 = 'V' AND SRC.D_E_L_E_T_ = '' "
		cSQL += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "
		cSQL += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
		cSQL += "   AND BBT.BBT_CODEMP BETWEEN '" + cEmpDe    + "' AND '" + cEmpAte + "' "
		cSQL += "   AND BBT.BBT_MATRIC BETWEEN '" + cMatDe    + "' AND '" + cMatAte + "' "
		//cSQL += "   AND BBT.BBT_ANOTIT    = '" + cvaltochar(nAno)   + "' "
		cSQL += "   AND BBT.D_E_L_E_T_ = ' ' )"

	cSQL += ") AND  "

Endif

If !Empty(AllTrim(cSE5Num))

	cSQL += " (E5_NUMERO IN ("

		cSQL += "SELECT SE1.E1_NUM NUMERO "

		cSQL += "   FROM  "+ RetSqlName("BBT")+" BBT "

		cSQL += "   JOIN " + RetSqlName("SE1") + "  SE1 ON BBT.BBT_CLIFOR = SE1.E1_CLIENTE AND BBT.BBT_PREFIX = SE1.E1_PREFIXO AND BBT.BBT_NUMTIT = SE1.E1_NUM AND E1_FILIAL = '" + xFilial("SE1") +"' AND SE1.D_E_L_E_T_ = ''  "
		cSQL += "   JOIN " + RetSqlName("SE5") + "  SE5 ON SE1.E1_CLIENTE = SE5.E5_CLIENTE AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_PARCELA = SE5.E5_PARCELA AND SE1.E1_NUM = SE5.E5_NUMERO AND SE1.E1_LOJA = SE5.E5_LOJA AND SE1.E1_BAIXA <> '"+ cDtBaixa  +"' AND SE5.E5_FILIAL = '" + xFilial("SE5") +"'  AND SE5.D_E_L_E_T_ = '' "
					If !Empty(cTpDoc)
						cSQL += "AND SE5.E5_TIPODOC IN ("+cTpDoc+") "
					EndIf

					If !Empty(cTpBaixa)
						cSQL += "AND SE5.E5_MOTBX NOT IN ("+cTpBaixa+") "
					EndIf
		cSQL += "   AND SUBSTRING(SE5.E5_DATA  ,1,4)    = '" + cvaltochar(nAno)   + "' "

		cSQL += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "

		cSQL += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
		cSQL += "   AND BBT.BBT_CODEMP BETWEEN '" + cEmpDe    + "' AND '" + cEmpAte + "' "
		cSQL += "   AND BBT.BBT_MATRIC BETWEEN '" + cMatDe    + "' AND '" + cMatAte + "' "
		cSQL += "   AND BBT.D_E_L_E_T_ = ' ' "

		cSQL += " GROUP BY SE1.E1_NUM) "

	cSQL += "	OR E5_NUMERO IN ("

		cSQL += "	SELECT BBT_NUMTIT NUMERO "
		cSQL += "   FROM  "+ RetSqlName("BBT")+" BBT "
		cSQL += "   JOIN " + RetSqlName("SRC") + "  SRC ON BBT.BBT_AGMTFU = SRC.RC_MAT AND BBT.BBT_NUMCOB = SRC.RC_PLNUCO AND RC_FILIAL  = '" + xFilial("SRC") + "'  AND SRC.RC_TIPO1 = 'V' AND SRC.D_E_L_E_T_ = '' "
		cSQL += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "
		cSQL += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
		cSQL += "   AND BBT.BBT_CODEMP BETWEEN '" + cEmpDe    + "' AND '" + cEmpAte + "' "
		cSQL += "   AND BBT.BBT_MATRIC BETWEEN '" + cMatDe    + "' AND '" + cMatAte + "' "
		//cSQL += "   AND BBT.BBT_ANOTIT    = '" + cvaltochar(nAno)   + "' "
		cSQL += "   AND BBT.D_E_L_E_T_ = ' ' )"

	cSQL += ") AND  "

Endif

If !Empty(AllTrim(cSE5Parc))

	cSQL += " (E5_PARCELA IN ("

		cSQL += "SELECT SE5.E5_PARCELA PARC "

		cSQL += "   FROM  "+ RetSqlName("BBT")+" BBT "

		cSQL += "   JOIN " + RetSqlName("SE1") + "  SE1 ON BBT.BBT_CLIFOR = SE1.E1_CLIENTE AND BBT.BBT_PREFIX = SE1.E1_PREFIXO AND BBT.BBT_NUMTIT = SE1.E1_NUM AND E1_FILIAL = '" + xFilial("SE1") +"' AND SE1.D_E_L_E_T_ = ''  "
		cSQL += "   JOIN " + RetSqlName("SE5") + "  SE5 ON SE1.E1_CLIENTE = SE5.E5_CLIENTE AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_PARCELA = SE5.E5_PARCELA AND SE1.E1_NUM = SE5.E5_NUMERO AND SE1.E1_LOJA = SE5.E5_LOJA AND SE1.E1_BAIXA <> '"+ cDtBaixa  +"' AND SE5.E5_FILIAL = '" + xFilial("SE5") +"'  AND SE5.D_E_L_E_T_ = '' "
					If !Empty(cTpDoc)
						cSQL += "AND SE5.E5_TIPODOC IN ("+cTpDoc+") "
					EndIf

					If !Empty(cTpBaixa)
						cSQL += "AND SE5.E5_MOTBX NOT IN ("+cTpBaixa+") "
					EndIf
		cSQL += "   AND SUBSTRING(SE5.E5_DATA  ,1,4)    = '" + cvaltochar(nAno)   + "' "

		cSQL += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "

		cSQL += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
		cSQL += "   AND BBT.BBT_CODEMP BETWEEN '" + cEmpDe    + "' AND '" + cEmpAte + "' "
		cSQL += "   AND BBT.BBT_MATRIC BETWEEN '" + cMatDe    + "' AND '" + cMatAte + "' "
		cSQL += "   AND BBT.D_E_L_E_T_ = ' ' "

		cSQL += " GROUP BY SE5.E5_PARCELA )"

	cSQL += ") AND  "

Endif

If !Empty(AllTrim(cSE5Tipo))

	cSQL += " (E5_TIPO IN ("

		cSQL += "SELECT SE1.E1_TIPO TIPO "

		cSQL += "   FROM  "+ RetSqlName("BBT")+" BBT "

		cSQL += "   JOIN " + RetSqlName("SE1") + "  SE1 ON BBT.BBT_CLIFOR = SE1.E1_CLIENTE AND BBT.BBT_PREFIX = SE1.E1_PREFIXO AND BBT.BBT_NUMTIT = SE1.E1_NUM AND E1_FILIAL = '" + xFilial("SE1") +"' AND SE1.D_E_L_E_T_ = ''  "
		cSQL += "   JOIN " + RetSqlName("SE5") + "  SE5 ON SE1.E1_CLIENTE = SE5.E5_CLIENTE AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_PARCELA = SE5.E5_PARCELA AND SE1.E1_NUM = SE5.E5_NUMERO AND SE1.E1_LOJA = SE5.E5_LOJA AND SE1.E1_BAIXA <> '"+ cDtBaixa  +"' AND SE5.E5_FILIAL = '" + xFilial("SE5") +"'  AND SE5.D_E_L_E_T_ = '' "
					If !Empty(cTpDoc)
						cSQL += "AND SE5.E5_TIPODOC IN ("+cTpDoc+") "
					EndIf

					If !Empty(cTpBaixa)
						cSQL += "AND SE5.E5_MOTBX NOT IN ("+cTpBaixa+") "
					EndIf
		cSQL += "   AND SUBSTRING(SE5.E5_DATA  ,1,4)    = '" + cvaltochar(nAno)   + "' "

		cSQL += "   WHERE BBT_FILIAL  = '" + xFilial("BBT") + "' "

		cSQL += "   AND BBT.BBT_CODOPE =  '" + cOper     + "' "
		cSQL += "   AND BBT.BBT_CODEMP BETWEEN '" + cEmpDe    + "' AND '" + cEmpAte + "' "
		cSQL += "   AND BBT.BBT_MATRIC BETWEEN '" + cMatDe    + "' AND '" + cMatAte + "' "
		cSQL += "   AND BBT.D_E_L_E_T_ = ' ' "

		cSQL += " GROUP BY SE1.E1_TIPO )"

	cSQL += ") AND  "

Endif

cSQL += " E5_SITUACA <> 'C'"
cSQL += " AND D_E_L_E_T_ = ' '   "
cSQL += " ORDER BY  E5_NUMERO,E5_DATA,E5_VALOR ,E5_TIPO"

cSQL := ChangeQuery(cSQL)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),"TRBANA",.T.,.F.)

TRBANA->(dbEval({|| If(AllTrim(TRBANA->E5_RECPAG)='P',aAdd(aRegSE5,{0,TRBANA->E5_VALOR, TRBANA->E5_RECPAG,TRBANA->E5_DATA,TRBANA->E5_PREFIXO,TRBANA->E5_NUMERO,TRBANA->E5_PARCELA,TRBANA->E5_TIPO,TRBANA->E5_TIPODOC,TRBANA->E5_CLIFOR,TRBANA->E5_LOJA}),aAdd(aRegSE5,{TRBANA->E5_VALOR,0, TRBANA->E5_RECPAG,TRBANA->E5_DATA,TRBANA->E5_PREFIXO,TRBANA->E5_NUMERO,TRBANA->E5_PARCELA,TRBANA->E5_TIPO,TRBANA->E5_TIPODOC,TRBANA->E5_CLIFOR,TRBANA->E5_LOJA}))}))

TRBANA->(dbCloseArea())

For nI := 1 to Len(aRegSE5)
	nVlrBx += aRegSE5[nI,1]
	nVlrBx -= aRegSE5[nI,2]
Next nI


For nSe5 := 1 to Len(aRegSE5)

	iF aRegSE5[nSe5][1] ==0
		LOOP
	Endif

	IF  nSe5+1<= Len(aRegSE5)
		IF aRegSE5[nSe5][1] == aRegSE5[nSe5+1][2] .and. aRegSE5[nSe5+1][3]=='P'
			LOOP
		Endif
	Endif


	cSql := " SELECT BM1_SEQ,BM1_CODEMP, BM1_CONEMP,BM1_VERCON, BM1_SUBCON,BM1_VERSUB, BM1_MATRIC, BM1_TIPREG, BM1_ANO, BM1_MES, BM1_TIPO,BM1_CODTIP,BM1_DESTIP, BM1_VALOR VALOR,BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT "

	cSql += "FROM "+RetSqlName("BM1")+" BM1 "
	cSql += "WHERE BM1.BM1_FILIAL = '"+xFilial("BM1")+"' "
	cSql += "   AND BM1.BM1_CODINT =  '" + cOper     + "' "
	If !Empty(AllTrim(cSE5Pre))
		cSql += "AND BM1.BM1_PREFIX =  '" + aRegSE5[nSe5][5]     + "' "
	Endif

	IF !Empty(AllTrim(cSE5Num))
		cSql += "AND BM1.BM1_NUMTIT =  '" + aRegSE5[nSe5][6]     + "' "
	Endif
	IF !Empty(AllTrim(cSE5Parc))
		cSql += "AND BM1.BM1_PARCEL =  '" + aRegSE5[nSe5][7]     + "' "
	Endif
	IF !Empty(AllTrim(cSE5Tipo))
		cSql += "AND BM1.BM1_TIPTIT =  '" + aRegSE5[nSe5][8]     + "' "
	Endif

	cSql += "AND BM1.D_E_L_E_T_ = ' ' "


	If !Empty(AllTrim(cTpLanc))
		cSql += "AND BM1.BM1_CODTIP NOT IN (" + cTpLanc + ") " // MV_PLDM006 Verbas da gestão de pessoal que não deverão ser consideradas para geração do Relatorio
	EndIf

	If !Empty(AllTrim(cCodNEve))
		cSql += "AND BM1.BM1_CODEVE NOT IN (" + cCodNEve + ") " // MV_PLDM003 Indica códigos de lançamentos de cobrança que não serão considerados na composição do custo BM1_CODTIP
	EndIf

	If !Empty(AllTrim(cCodEve))
		cSql += "AND BM1.BM1_CODEVE IN (" + cCodEve + ") " //MV_PLDM004 Indica códigos de eventos de lançamentos da cobrança que não serão considerados na composição do custo BM1_CODEVE
	EndIf

	cSql += "   AND BM1.BM1_CODINT =  '" + cOper     + "' "
	cSql += "   AND BM1.BM1_CODEMP >= '" + cEmpDe    + "' AND BM1.BM1_CODEMP <= '" + cEmpAte + "' "
	cSql += "   AND BM1.BM1_CONEMP >= '" + cConDe    + "' AND BM1.BM1_CONEMP <= '" + cConAte + "' "
	cSql += "   AND BM1.BM1_VERCON >= '   ' "
	cSql += "   AND BM1.BM1_SUBCON >= '" + cSubDe    + "' AND BM1.BM1_SUBCON <= '" + cSubAte + "' "
	cSql += "   AND BM1.BM1_VERSUB >= '   ' "
	cSql += "   AND BM1.BM1_MATRIC >= '" + cMatDe    + "' AND BM1.BM1_MATRIC <= '" + cMatAte + "' "
	cSql += " ORDER BY BM1_NUMTIT,BM1_PREFIX,BM1_PARCEL,BM1_CODEMP, BM1_CONEMP,BM1_VERCON, BM1_SUBCON,BM1_VERSUB, BM1_MATRIC, BM1_TIPREG, BM1_ANO, BM1_MES, BM1_TIPO "

	cSql := ChangeQuery(cSql)

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)

	If !lWeb
		If TRB->(Eof())
			// Apresentrá a mensagem somente se não houver movimentações no SE5
			IF !lRetSe5 .and. !lRetSRC
			MsgInfo(STR0206, STR0200)    //"Nenhuma informação foi encontrada para a seleção!"###"Atenção"
			Endif
			TRB->(DbCloseArea())
			Loop
		EndIf
	Endif


	While ! TRB->(EOF())


		nValbm1+= iif(TRB->BM1_TIPO <> "1",(TRB->VALOR *-1),TRB->VALOR)
		nItebm1++

		dbskip()
	Enddo


	TRB->( dbGotop() )
	While ! TRB->(EOF())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salta registros                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/* Excluso o codigo para não saltar o registro.
		If  TRB->BM1_ANO+SUBSTR(aRegSE5[nSe5][4],5,2) < cvaltochar(nAno)+cMesIni .or. ;
			TRB->BM1_ANO+SUBSTR(aRegSE5[nSe5][4],5,2) > cvaltochar(nAno)+cMesFim
			TRB->(dbSkip())
			Loop
		Endif
		*/

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh debito ou credito                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


		If 	aRegSE5[nSe5][1] < nValbm1 .and. aRegSE5[nSe5,9]=='VL'
			nDifer:=(nValbm1/aRegSE5[nSe5][1])
		Endif


		If  TRB->BM1_TIPO <> "1"
			nValor := TRB->VALOR * -1
		eLSE

			nValor := TRB->VALOR / nDifer

		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona array                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Subcontrato Possui  Participação da Empresa             ³
		//³ se Sim o Valor pago  é  Diferenciado com a Porcentagem da participacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BQC->( DbSetorder(01) )//BQC_FILIAL + BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
		IF BQC->( MsSeek( xFilial("BQC")+cOper+TRB->BM1_CODEMP+TRB->BM1_CONEMP+TRB->BM1_VERCON + TRB->BM1_SUBCON + TRB->BM1_VERSUB) )
			If	BQC->(FieldPos("BQC_PERPAT")) > 0
				If  BQC->BQC_PATROC =='1'
					BFQ->(DbSetOrder(1))
					BFQ->(MsSeek(xFilial("BFQ")+cOper+TRB->BM1_CODTIP))
					If  BFQ->BFQ_PATROC =='1
						nperc:= (100 - BQC->BQC_PERPAT)/100
						nValor:=nValor*nperc
					Endif
				Endif
			Endif
		Endif



		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona o titulo para calculo da Taxa permanencia e Juros                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aRegSE5[nSe5,9]$'MT,JR,DC'
			lJur:=.T.
			nValorJ:=(aRegSE5[nSe5,1] / nItebm1 )
			IF aRegSE5[nSe5,9]='DC'
				nValorJ:=nValorJ * -1
			Endif

			If 	!Empty(nValorJ)
				nPos1 := aScan(aRecDesT,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
				x[2] == TRB->BM1_CONEMP .and. ;
				x[3] == TRB->BM1_SUBCON .and. ;
				x[4] == TRB->BM1_MATRIC .and. ;
				x[5] == TRB->BM1_TIPREG .and. ;
				x[6] == IIF(aRegSE5[nSe5,9]='MT', "991",IIF(aRegSE5[nSe5,9]='JR' ,"992","993 ")) )})
				If  nPos1 == 0
					aadd(aRecDesT,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,TRB->BM1_MATRIC,TRB->BM1_TIPREG,IIF(aRegSE5[nSe5,9]='MT', "991",IIF(aRegSE5[nSe5,9]='JR' ,"992","993 ")), IIF(aRegSE5[nSe5,9]='MT', "Multa Financeiro    ",IIF(aRegSE5[nSe5,9]='JR' ,"Juros Financeiro    ","Desconto Financeiro ")),lFlag,;
					0,0,0,0,0,0,0,0,0,0,0,0,;
					0,0,0,0,0,0,0,0,0,0,0,0,;
					0,0,0,0,0,0,0,0,0,0,0,0})
					nPos1 := len(aRecDesT)
					aRecDesT[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] :=  nValorJ
				Else
					aRecDesT[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValorJ
				Endif
			Endif

		EndIf



		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona array para Incluir a soma total da Familia                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
		x[2] == TRB->BM1_CONEMP .and. ;
		x[3] == TRB->BM1_SUBCON .and. ;
		x[4] == TRB->BM1_MATRIC .and. ;
		x[5] == "")})
		If  nPos1 == 0
			aadd(aRecDes,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,TRB->BM1_MATRIC,"","","",lFlag,;
			0,0,0,0,0,0,0,0,0,0,0,0,;
			0,0,0,0,0,0,0,0,0,0,0,0,;
			0,0,0,0,0,0,0,0,0,0,0,0})
			nPos1 := len(aRecDes)
			If lJur
				aRecDes[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValorJ
			Else
				aRecDes[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValor
			Endif

		Else
			If lJur
				aRecDes[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValorJ
			Else
				aRecDes[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValor
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona array para Incluir a soma total por Beneficiario          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  nListar == 1
			lFlag := .T.
		Else
			lFlag := .F.
		Endif
		nPos1 := aScan(aRecDes,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
		x[2] == TRB->BM1_CONEMP .and. ;
		x[3] == TRB->BM1_SUBCON .and. ;
		x[4] == TRB->BM1_MATRIC .and. ;
		x[5] == TRB->BM1_TIPREG)})
		If  nPos1 == 0
			aadd(aRecDes,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,TRB->BM1_MATRIC,TRB->BM1_TIPREG,"","",lFlag,;
			0,0,0,0,0,0,0,0,0,0,0,0,;
			0,0,0,0,0,0,0,0,0,0,0,0,;
			0,0,0,0,0,0,0,0,0,0,0,0})
			nPos1 := len(aRecDes)
		Endif
		if lJur
			aRecDes[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValorJ
		Else
			aRecDes[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValor
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona array para Incluir Os itens de Registro Referente ao BM1 por  Beneficiario  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos1 := aScan(aRecDesT,{|x| (x[1] == TRB->BM1_CODEMP .and. ;
		x[2] == TRB->BM1_CONEMP .and. ;
		x[3] == TRB->BM1_SUBCON .and. ;
		x[4] == TRB->BM1_MATRIC .and. ;
		x[5] == TRB->BM1_TIPREG .and. ;
		x[6] == TRB->BM1_CODTIP  )})


		If  nPos1 == 0
			aadd(aRecDesT,{TRB->BM1_CODEMP,TRB->BM1_CONEMP,TRB->BM1_SUBCON,TRB->BM1_MATRIC,TRB->BM1_TIPREG,TRB->BM1_CODTIP,TRB->BM1_DESTIP,lFlag,;
			0,0,0,0,0,0,0,0,0,0,0,0,;
			0,0,0,0,0,0,0,0,0,0,0,0,;
			0,0,0,0,0,0,0,0,0,0,0,0})
			nPos1 := len(aRecDesT)
			If  !lJur
				aRecDesT[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] := nValor
			Else
				aRecDesT[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] := nValorJ
			Endif

		Else
			If  !lJur
				aRecDesT[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValor
			Else
				aRecDesT[nPos1,8+val(SUBSTR(aRegSE5[nSe5][4],5,2))] += nValorj
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		npercJ:=1
		npercD:=1
		nValorD:=0
		nValorJ:=0
		lJur	:=.f.

		TRB->(dbSkip())
	EndDo
	TRB->(DbCloseArea())
	nValbm1:=0
	nItebm1:=0
	nItebm1:=0
	nDifer:=1
	nValor:=0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona array para Incluir o Reembolso por Beneficiario caso já 	³
	//³	não tenha incluso. Preenche-se o array aRecDesR para o Beneficiario	³
	//³	uma so vez com todos os reembolso durante o ano.	   				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lReemb .AND. ( aScan(aCliReemb,{|x| (x[1] == aRegSE5[nSe5][10] .and. x[2] == aRegSE5[nSe5][11])}) = 0 )

		aAdd(aCliReemb,{aRegSE5[nSe5][10],aRegSE5[nSe5][11]})

		cQuery := "	SELECT	B44.B44_CODEMP,B44.B44_CONEMP,B44.B44_SUBCON,B44.B44_MATRIC,B44.B44_TIPREG, "
		cQuery += " 	B44.B44_VLRPAG,B44.B44_VLRGLO,B44.B44_VLRPAG+B44_VLRGLO+B44_VLABPF B44TOTAL,SE5.E5_DATA, "
		cQuery += " 	B44.B44_OPEEXE, B44_REGEXE, B44.B44_ESTEXE, B44.B44_SIGEXE, B44.B44_CDPFRE "
		cQuery += " FROM  "+ RetSqlName("SE5")+" SE5 "
		cQuery += " INNER JOIN " + RetSqlName("B44") + " B44 "
		cQuery += " 	ON B44.B44_FILIAL = '" + xFilial("B44") + "' "
		cQuery += " 	AND B44.B44_PREFIX = SE5.E5_PREFIXO AND B44.B44_NUM= SE5.E5_NUMERO AND B44.B44_PARCEL = SE5.E5_PARCELA "
		cQuery += " 	AND B44.B44_TIPO = SE5.E5_TIPO AND B44.B44_CODCLI = SE5.E5_CLIFOR AND B44.B44_LOJA = SE5.E5_LOJA "
		cQuery += " WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "' "
		cQuery += " 	AND SE5.E5_TIPO = 'NCC' "
		cQuery += " 	AND SE5.E5_CLIFOR	= '"+ aRegSE5[nSe5][10] +"' "
		cQuery += " 	AND SE5.E5_LOJA		= '"+ aRegSE5[nSe5][11] +"' "
		cQuery += " 	AND SUBSTRING(SE5.E5_DATA ,1,4) = '" + cValToChar(nAno)   + "' "
		cQuery += " 	AND B44.B44_OPEUSR =  '" + cOper     + "' "
		cQuery += "		AND B44.B44_CODEMP >= '" + cEmpDe    + "' AND B44.B44_CODEMP <= '" + cEmpAte + "' "
		//cQuery += " 	AND B44.B44_CONEMP = '" + TRB->BM1_CONEMP + "' "
		//cQuery += " 	AND B44.B44_SUBCON = '" + TRB->BM1_SUBCON + "' "
		//cQuery += " 	AND B44.B44_MATRIC = '" + TRB->BM1_MATRIC + "' "
		//cQuery += " 	AND B44.B44_TIPREG = '" + TRB->BM1_TIPREG + "' "
		cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "

		cSql := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBREM",.F.,.T.)

		While !TRBREM->(Eof())
			nPos1 := aScan(aRecDesR,{|x| (x[1] == TRBREM->B44_CODEMP .and. ;
			x[2] == TRBREM->B44_CONEMP .and. ;
			x[3] == TRBREM->B44_SUBCON .and. ;
			x[4] == TRBREM->B44_MATRIC .and. ;
			x[5] == TRBREM->B44_TIPREG)})
			If  nPos1 == 0
				aadd(aRecDesR,{TRBREM->B44_CODEMP,TRBREM->B44_CONEMP,TRBREM->B44_SUBCON,TRBREM->B44_MATRIC,TRBREM->B44_TIPREG,"","",.F.,;
				{},{},{},{},{},{},{},{},{},{},{},{}})
				nPos1 := Len(aRecDesR)
			Endif
			IF !EMPTY(TRBREM->B44_CDPFRE)
				aInfReem := { 																		;
					Posicione("BB0",1,xFilial("BB0")+TRBREM->B44_CDPFRE,"BB0_NOME"),				;
					Posicione("BB0",1,xFilial("BB0")+TRBREM->B44_CDPFRE,"BB0_CGC"),				;
					TRBREM->B44TOTAL,																;
					TRBREM->B44_VLRPAG																;
					}
			Else
				aInfReem := { 																		;
					Posicione("BB0",4,xFilial("BB0")+TRBREM->(B44_ESTEXE+B44_REGEXE+B44_SIGEXE),"BB0_NOME"),				;
					Posicione("BB0",4,xFilial("BB0")+TRBREM->(B44_ESTEXE+B44_REGEXE+B44_SIGEXE),"BB0_CGC"),				;
					TRBREM->B44TOTAL,																;
					TRBREM->B44_VLRPAG																;
					}
			EndIF
			aAdd( aRecDesR[nPos1,8+val(SUBSTR(TRBREM->E5_DATA,5,2))], aInfReem)
			TRBREM->(dbSkip())
		EndDo

		TRBREM->(DbCloseArea())
	EndIf


Next nSe5

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena array  de Valores Somados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecDes1 := aSort(aRecDes,,, { |x, y| x[1]+x[2]+x[3]+x[4]+x[5] < y[1]+y[2]+y[3]+y[4]+y[5] })
aRecDes  := {}
aRecDes  := arecDes1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena array de Itens                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecDes2 := aSort(aRecDesT,,, { |x, y| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7] < y[1]+y[2]+y[3]+y[4]+y[5]+y[6]+y[7] })
aRecDesT  := {}
aRecDesT  := arecDes2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena array de Reembolsos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecDes3 := aSort(aRecDesR,,, { |x, y| x[1]+x[2]+x[3]+x[4]+x[5] < y[1]+y[2]+y[3]+y[4]+y[5] })
aRecDesR := {}
aRecDesR := aRecDes3

Return({aRecDes,aRecDesT,aRecDesR})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pls_InSql ºAutor  ³Microsiga           º Data ³  01/18/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para substituição de Caracteres para Filtro de Dadosº±±
±±º          ³ Em Query                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pls_InSql(cInSql, nLenCpo, cChrSep)
Local cInRet := "", nForIn := 0

Default nLenCpo := 1
Default cChrSep := "/"


If At(cChrSep, cInSql) == 0
	For nForIn := 1 To Len(cInSql) Step nLenCpo
		If Len(cInRet) > 0
			cInRet += ", "
		Endif

		cInRet += "'" + SubStr(cInSql, nForIn, nLenCpo) + "'"

	Next
Else
	cInRet := "'" + StrTran(cInSql, cChrSep, "', '") + "'"
EndIf
cInRet:=SUBSTR(cInRet,1,len(cInRet)-4)

Return(cInRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R97Memo   ºAutor  ³Microsiga           º Data ³  01/20/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função criada para que seja gravada  a Informações referenteº±±
±±º          ³Ao Relatorio Informe de Rendimento PLSR997                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R97Memo()
Local cEnvServ := GetEnvServer()
Local cDirRaiz 	:= Upper(GetPvProfString(cEnvServ, "RootPath", "C:\MP811\Protheus_Data", GetADV97()))
Local cdirweb	:= PLSMUDSIS( getWebDir() + getSkinPls() + "\relatorios\")
Local cNomArq	:= ""
Local cNomArqw	:= ""
Local cArqNf    := ""

Private cTxtLab := ""
Private cTxtLabw := ""

If SubString (cDirRaiz,Len(cDirRaiz),Len(cDirRaiz)) == "\"
	cNomArq := cDirRaiz + "OBSIMPRENDA.txt"
Else
	cNomArq := cDirRaiz + "\OBSIMPRENDA.txt"
EndIf

If SubString (cdirweb,Len(cdirweb),Len(cdirweb)) == "\"
	cNomArqW := cdirweb + "obsimprenda.txt"
Else
	cNomArqW := cdirweb + "\obsimprenda.txt"
EndIf
cTxtLab := MemoRead(cNomArq)
FErase(cNomArq)
cArqNf:=fCreate(cNomArq)
FS_EMemo(STR0191,.T.,@cTxtLab) //"Complemento de Informe de Rendimento"
FWrite(cArqNf,cTxtLab)
FClose(cArqNf)
__CopyFile(cNomArq, cNomArqW)
Return(Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FS_EMemo º Autor ³                    º Data ³  19/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Insere em Campo Memo campos pre-definidos para o Relatorio º±±
±±º          ³ de Informe de Rendimento PLSR997                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_EMemo( cLabel, lEdit, cTexto)
Local nPos := 0, nPosCtrl := 0
Private aUsers	:= {}
Private oDlgM, oLbx, oTexto

//Default cTexto := ""


lEdit  := IIf(lEdit  == Nil,           .T., lEdit)
cLabel := IIf(cLabel == Nil,            "", cLabel)

DEFINE MSDIALOG oDlgM FROM	62,100 TO 280,850 TITLE STR0191 PIXEL //"Complemeto de Informe de Rendimento" //"Complemento de Informe de Rendimento"

@ 015, 004 TO 085, 200 Label cLabel OF oDlgM PIXEL
@ 025, 010 GET oTexto VAR cTexto MEMO When lEdit  SIZE 178.64, 051 OF oDlgM PIXEL

@ 5,220 LISTBOX oLbx FIELDS HEADER ;
STR0192, STR0193; //"Titulo"###"Campo"
SIZE 150,100 OF oDlgM PIXEL ON DblClick(FS_ADDMEMO(cTexto) )

AADD(aUsers, {STR0194,"BA1->BA1_NOMUSR"}) //"Nome do Beneficiario"
AADD(aUsers, {STR0195,"BA1->BA1_CPFUSR"}) //"CPF"
AADD(aUsers, {STR0196,"BA1->BA1_CONEMP"}) //"Contrato"
AADD(aUsers, {STR0197,"BA0->BA0_CODINT"}) //"Codigo da Operadora"
AADD(aUsers, {STR0198,"BA0->BA0_NOMINT"}) //"Nome da Operadora"
AADD(aUsers, {STR0205,"BA0->BA0_CGC   "}) //"CGC"

oLbx:SetArray( aUsers )
oLbx:bLine := {|| {		aUsers[oLbx:nAt,1],;
aUsers[oLbx:nAt,2]}}

oBtnAd := tButton():New(45,200," < "   ,oDlgM,{|| FS_ADDMEMO(@cTexto)}    ,020,012,,,,.T.)    //"Adicionar"

DEFINE SBUTTON FROM 90,170 TYPE 1 ACTION (oDlgM:End()) ENABLE OF oDlgM

ACTIVATE MSDIALOG oDlgM CENTERED VALID IIf(Empty(Alltrim(cTexto)).OR. !R97VldTxt(cTexto),.F.,.T.)

Return(Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ADDMEMO  ºAutor  ³Microsiga         º Data ³  01/26/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Adiciona os Campos Selecionados no MEMo                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ADDMEMO(cText)

cText := cText + "[" +  aUsers[oLbx:nAt,2] + "]"

Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R97VldTxt ºAutor  ³Microsiga           º Data ³  01/26/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza validação do Texto digitado                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R97VldTxt(cTexto)
Local cStr:=""
Local nPos1:=0
Local nPos2:=0
Local xValor
Local cQryAux := ""
local nLinhas   := 0
local lRet      := .T.


nLinhas := nLines := MLCount(cTexto)

if nLinhas > 20
	HS_MSGINF(STR0202 + ; // //"A observação informada excede o número máximo de linhas que podem ser exibidas no relatório (20)."
	chr(13) + chr(10) + chr(13) + chr(10) + STR0203  ; // //"Ajuste o texto a ser impresso."
	,STR0200, STR0204)// , 			 //"Atenção"###"Validação Complemeto de Informe de Rendimento"
	lRet := .F.
endif


While (nPos1 := At("[", cTexto)) > 0
	If (nPos2 := At("]", cTexto)) > 0
		cStr   := Substr(cTexto, nPos1 + 1 , nPos2 - nPos1 - 1 )

		If !(substr(cStr,1,3) $ "BA1/BA0")
			HS_MsgInf(STR0199, STR0200,STR0201)
			lRet:=.F.
			Return(lRet)
		Endif
		xValor := &(cStr)
		cQryAux := "'" + xValor + "'"

		cTexto := StrTran(cTexto, "[" + cStr, cQryAux,,1)
		cTexto := StrTran(cTexto, "]", "",,1)
		skip
	EndIf
End

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R97EXMMO  ºAutor  ³Microsiga        	 º Data ³  01/20/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para ler Informações de Campo Memo                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R97EXMMO(cText)

cText := R97INDQRY(cText)

Return(cText)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R97INDQRY ºAutor  ³Microsiga           º Data ³  01/20/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que executa a Macro dentro de  um campo Memo         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R97INDQRY(cQuery)
Local cStr := "", xValor, cQryAux := ""

While (nPos1 := At("[", cQuery)) > 0
	If (nPos2 := At("]", cQuery)) > 0

		cStr   := Substr(cQuery, nPos1 + 1 , nPos2 - nPos1 - 1 )
		xValor := &(cStr)

		If ValType(xValor) == "C"
			cQryAux := xValor
		ElseIf ValType(xValor) == "N"
			cQryAux := Str(xValor)
		ElseIf ValType(xValor) == "D"
			cQryAux := "'" + DtoS(xValor) + "'"
		Else
			cQryAux := "'" + xValor + "'"
		EndIf

		cQuery := StrTran(cQuery, "[" + cStr, cQryAux,,1)
		cQuery := StrTran(cQuery, "]", "",,1)

		xValor := Nil
	Else
		HS_MsgInf(STR0199, STR0200,STR0201) //"Campo incorreto na Observação do Relatorio"###"Atenção"###"Análise"
		Exit
	EndIf
End
RETURN(cQuery)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSVldBAW		ºAutor  ³Totvs           º Data ³  22/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida uma RDA de acordo com suas operadoras vinculadas	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSVldBAW(ccodInt,aBD6,aCodCri,cCodPad,cCodPro,lLoadRda,dData,cCodigo)
LOCAL nFor
LOCAL aRetFun    := {.T.,{}}
Local lCri       := .T.
DEFAULT aBD6     := {}
DEFAULT lLoadRda := .F.
DEFAULT dData    := dDataBase
DEFAULT aCodCri  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Mesmo que a dData chegue com '  /  /   ' seja atribuido o dDataBase
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Empty(DToS(dData))
	dData := dDataBase
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na Rede de Atendimento X Operadora...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAW->(DbSetOrder(1))
If !BAW->(MsSeek(xFilial("BAW")+BAU->BAU_CODIGO+cCodInt))
   If !BAW->(MsSeek(xFilial("BAW")+BAU->BAU_CODIGO+PLSINTPAD()))
      PLSPOSGLO(PLSINTPAD(),__aCdCri014[1],__aCdCri014[2])

      If Len(aBD6) == 0
         aadd(aCodCri,{__aCdCri014[1],PLSBCTDESC(),cCodInt,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
      Else
	     For nFor := 1 To Len(aBD6)
	         cCodPad := aBD6[nFor,3]
	         cCodPro := aBD6[nFor,4]
	         aadd(aCodCri,{__aCdCri014[1],PLSBCTDESC(),cCodInt,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
	     Next
      Endif

	  If !lLoadRda
      	Return({.F.,aCodCri})
	  Else
	      aRetFun := {.F.,aCodCri}
	  EndIf

   Endif
ElseIf PLSPOSGLO(PLSINTPAD(),__aCdCri180[1],__aCdCri180[2],nil,"0") .And. PLSCHKCRI( {'BAU',cCodigo,__aCdCri180[1]} )

	If BAW->( FieldPos("BAW_VIGINI") ) > 0 .And. BAW->( FieldPos("BAW_VIGFIN") ) > 0

		If BAW->(MsSeek(xFilial("BAW")+BAU->BAU_CODIGO+cCodInt))
			While BAW->BAW_CODIGO ==  BAU->BAU_CODIGO .And. BAW->BAW_CODINT == cCodInt
				If (BAW->BAW_VIGINI == CTOD(" / / ") .Or. BAW->BAW_VIGINI <= dData) .And.;
					(BAW->BAW_VIGFIN == CTOD(" / / ") .Or. BAW->BAW_VIGFIN >= dData)
					lCri := .F.
				EndIf
				BAW->(dbSkip())
			EndDo
			//Caso nao encontre vigencia ativa.
			If lCri
				aadd(aCodCri,{__aCdCri180[1],PLSBCTDESC(),cCodInt,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCodPad,cCodPro})
				aRetFun := {.F.,aCodCri}
			EndIf
		Endif
	Endif
Endif

Return(aRetFun)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSPCBO    ³ Autor ³ Totvs              ³ Data ³ 03.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa generica de CBOS...                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPCBO()
LOCAL cChave     := Space(40)
LOCAL oDlgPesCbo
LOCAL oTipoPes
LOCAL oSayCre
LOCAL nOpca      := 0
LOCAL aBrowCbo   := {}
LOCAL aVetPad    := { {"","","","","",""} }
LOCAL oBrowCbo
LOCAL bRefresh   := { || If(!Empty(cChave),PLSAPCRE(AllTrim(cChave),Subs(cTipoPes,1,1),lChkChk,aBrowCbo,aVetPad,oBrowCbo,cCodInt),.T.), If( Empty(aBrowCbo[1,2]) .And. !Empty(cChave),.F.,.T. )  }
LOCAL cValid     := "{|| Eval(bRefresh) }"
LOCAL bOK        := { || IF(!Empty(cChave),(nLin := oBrowCbo:nAt, nOpca := 1,oDlgPesCbo:End()),Help("",1,"PLSMCON")) }
LOCAL bCanc      := { || nOpca := 3,oDlgPesCbo:End() }
LOCAL nReg
LOCAL oGetChave
LOCAL aTipoPes   := {}
LOCAL nOrdem     := 1
LOCAL cTipoPes   := ""
LOCAL oChkChk
LOCAL lChkChk    := .F.
LOCAL nLin       := 1
LOCAL cCodInt  := PLSINTPAD()
LOCAL cFunAadd := ""
PRIVATE aOpcoes  := {}

aBrowCbo         := aClone(aVetPad)
aTipoPes := {"1-Codigo","2-Descricao"} //"1-Codigo"###"2-Descricao"

   aadd(aOpcoes,{"B82_CODIGO"})
   aadd(aOpcoes,{"B82_DESCBO "})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgPesCbo TITLE "Pesquisa de CBO-S" FROM 008.2,000 TO 025,ndColFin OF GetWndDefault() //"Pesquisa de Rede de Atendimento"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta objeto que recebera o a chave de pesquisa  ...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetChave := TGet():New(020,085,{ | U | IF( PCOUNT() == 0, cChave, cChave := U ) },oDlgPesCbo,210,008 ,"@!",&cValid,nil,nil,nil,nil,nil,.T.,nil,.F.,nil,.F.,nil,nil,.F.,nil,nil,cChave)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oBrowCbo := TcBrowse():New( 043, 008, 378, 075,,,, oDlgPesCbo,,,,,,,,,,,, .F.,, .T.,, .F., )

oBrowCbo:AddColumn(TcColumn():New("",nil,;
         nil,nil,nil,nil,015,.T.,.F.,nil,nil,nil,.T.,nil))
         oBrowCbo:ACOLUMNS[1]:BDATA     := { || IF(Empty(aBrowCbo[oBrowCbo:nAt,1]),LoadBitmap( GetResources(), "ENABLE" ),LoadBitmap( GetResources(), "DISABLE" )) }
oBrowCbo:AddColumn(TcColumn():New("Versao TISS",nil,; //"Versao TISS"
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowCbo:ACOLUMNS[2]:BDATA     := { || aBrowCbo[oBrowCbo:nAt,1] }
oBrowCbo:AddColumn(TcColumn():New("Codigo",nil,; //"Codigo"
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowCbo:ACOLUMNS[3]:BDATA     := { || aBrowCbo[oBrowCbo:nAt,2] }
oBrowCbo:AddColumn(TcColumn():New("Descricao",nil,; //"Descricao"
         nil,nil,nil,nil,040,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowCbo:ACOLUMNS[4]:BDATA     := { || aBrowCbo[oBrowCbo:nAt,3] }
oBrowCbo:AddColumn(TcColumn():New("Data Inicial",nil,; //"Data Inicial"
         nil,nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowCbo:ACOLUMNS[5]:BDATA     := { || aBrowCbo[oBrowCbo:nAt,4] }
oBrowCbo:AddColumn(TcColumn():New("Data Final",nil,; //"Data Final"
         nil,nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))
         oBrowCbo:ACOLUMNS[6]:BDATA     := { || aBrowCbo[oBrowCbo:nAt,5] }

 @ 020,008 COMBOBOX oTipoPes  Var cTipoPes ITEMS aTipoPes SIZE 070,010 OF oDlgPesCbo PIXEL COLOR CLR_HBLUE
 @ 020,315 CHECKBOX oChkChk   Var lChkChk PROMPT "Pesquisar Palavra Chave" PIXEL SIZE 080, 010 OF oDlgPesCbo //"Pesquisar Palavra Chave"

oBrowCbo:SetArray(aBrowCbo)
oBrowCbo:BLDBLCLICK := bOK
oGetChave:SetFocus()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgPesCbo ON INIT Eval({ || oGetChave:SetFocus(), EnChoiceBar(oDlgPesCbo,bOK,bCanc,.F.) })

If nOpca == K_OK
   If !Empty(aBrowCbo[nLin,1])
      B82->(DbGoTo(aBrowCbo[nLin,6]))
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(nOpca==K_OK)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSA300PQ  ³ Autor ³ Tulio Cesar        ³ Data ³ 18.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa a credenciados na base de dados...               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAPCre(cChave,cTipoPes,lChkChk,aBrowCbo,aVetPad,oBrowCbo,cCodInt)
Local aArea      := GetArea()
LOCAL cSQL  	 := ""
LOCAL cRetB82	 := ""
LOCAL lAdd       := .T.

cRetB82 := B82->(RetSQLName("B82"))

If '"' $ cChave .Or. ;
   "'" $ cChave
   Aviso( "Caracter Invalido", ;
          "Existem caracteres invalidos em sua pesquisa.",;
          { "Ok" }, 2 )
   Return(.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa resultado...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aBrowCbo := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua busca...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT  B82_FILIAL , B82_VERSAO , B82_CODIGO , B82_DESCBO , B82_DATDE  , B82_DATATE, "+cRetB82+".R_E_C_N_O_ AS B82REG "
	cSQL += " FROM "+cRetB82+" "
    cSQL += " WHERE B82_FILIAL = '"+xFilial("B82")+"'"
	cSQL += " AND B82_DATDE <= '"+DtoS(DdataBase)+"'"
    cSQL += " AND (B82_DATATE >='"+DtoS(DdataBase)+"'"+" OR B82_DATATE= ''"+")"
  	cSQL += " AND "+cRetB82+".D_E_L_E_T_ = ' '"
	cSQL += " AND "

If lChkChk
   cSQL += aOpcoes[Val(cTipoPes),1]+" LIKE '%"+AllTrim(cChave)+"%' "
Else
   cSQL += aOpcoes[Val(cTipoPes),1]+" LIKE '"+AllTrim(cChave)+"%' "
Endif

cSQL += "GROUP BY B82_FILIAL , B82_VERSAO, B82_CODIGO , B82_DESCBO , B82_DATDE  , B82_DATATE, "+aOpcoes[Val(cTipoPes),1]+", "+cRetB82+".R_E_C_N_O_ "

cSQL += "ORDER BY B82_FILIAL , B82_VERSAO, "+aOpcoes[Val(cTipoPes),1]

PLSQuery(cSQL,"TrbPes")

TrbPes->(DbGoTop())
While ! TrbPes->(Eof())
      lAdd := .T.
      TrbPes->(aadd(aBrowCbo,{B82_VERSAO, B82_CODIGO ,Alltrim(B82_DESCBO) ,B82_DATDE ,B82_DATATE, B82REG}))
	  TrbPes->(DbSkip())
Enddo

TrbPes->(DbCloseArea())
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa resultado da pesquisa...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aBrowCbo) == 0
   aBrowCbo := aClone(aVetPad)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza browse...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowCbo:nAt := 1 // Configuro nAt para um 1 pois estava ocorrendo erro de "array out of bound" qdo se fazia
                  // uma pesquisa mais abrangante e depois uma uma nova pesquisa menos abrangente
                  // Exemplo:
                  // 1a. Pesquisa: "A" - Tecle <END> para ir ao final e retorne ate a primeira linha do browse
                  // (via seta para cima ou clique na primeira linha)
                  // 2a. Pesquisa: "AV" - Ocorria o erro
oBrowCbo:SetArray(aBrowCbo)
oBrowCbo:Refresh()
oBrowCbo:SetFocus()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVLDCBO  ³ Autor ³ Tulio Cesar        ³ Data ³ 18.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida cbos												 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSVLDCBO()
LOCAL lRet  := .T.
LOCAL dData := StoD(" ")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Salva area anterior...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aAreaAnt := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Processamento....
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
B82->(DbSetorder(2))

If B82->(MsSeek(xFilial("B82")+M->B82_CODIGO))
	While !B82->(Eof()) .And. B82->B82_CODIGO = M->B82_CODIGO
		dData := B82->B82_DATATE
		B82->(DbSkip())
	EndDo
	If Empty(dData)
		MsgAlert("Existe Vigencia aberta para este CBOS "+ M->B82_CODIGO)
		lRet:=.F.
	ElseIf !Empty(M->B82_DATDE) .And. lRet
		If M->B82_DATDE <= dData
			MsgAlert("Data da Vigencia inicial nao pode ser menor que a data final da vigencia anterior para este CBOS "+ M->B82_CODIGO)
			lRet:=.F.
		EndIf
	ElseIf Empty(M->B82_DATDE)
		MsgAlert("Digite uma data valida para este CBOS "+ M->B82_CODIGO)
		lRet:=.F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Restaura area anterior...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
RestArea(aAreaAnt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLLISPLA ³ Autor ³ Alexander				³ Data ³ 23.03.12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Devolve todos os planos									  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLISPLA(cCodOpe)
LOCAL aRetorno := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Todos os planos da operadora
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BI3->( DbSetOrder(1) ) //BI3_FILIAL + BI3_CODINT + BI3_CODIGO + BI3_VERSAO
If BI3->( MsSeek( xFilial("BI3") + cCodOpe ) )
	While ! BI3->( Eof() ) .And. BI3->(BI3_FILIAL+BI3_CODINT) == xFilial("BI3") + cCodOpe
		AaDd(aRetorno,{BI3->BI3_CODIGO,BI3->BI3_DESCRI})
	BI3->( DbSkip() )
	EndDo
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(aRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlsRelB45  ³ Autor ³ TOTVS              ³ Data ³ 05.04.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao do campo B45_VALAPT							 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsRelB45()
Local nVal := 0

If Type("M->B45_QTDPRO") == "N" .And.;
   Type("M->B45_VLRAPR") == "N"
   nVal := M->B45_QTDPRO*M->B45_VLRAPR
EndIf

Return nVal
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTrtMAILºAutor  ³ Microsiga          º Data ³  04/18/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Prepara o envio do e-mail e chama a PLSEnvMail            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSTrtMAIL(cDestino,cArquivo)
Local nTentativas := 0
Local cSMTPServer := GetNewPar("MV_RELSERV","")
Local cAccount    := GetNewPar("MV_RELFROM","")
Local cPassword   := GetNewPar("MV_RELPSW" ,"")
Local lEnviado    := .F.
Local cSubject    := "No Subject (ENVMAIL)"

DEFAULT	cDestino  := ""
DEFAULT cArquivo  := ""

Processa({||PLSEnvMail(cDestino,cSubject,cArquivo,@lEnviado,cSMTPServer,cAccount,cPassword)},"Enviando EMail...")

If !lEnviado
	Aviso("Atenção","Erro no envio de EMail!!!",{"Ok"},1)
EndIf

Return lEnviado
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSEnvMailºAutor  ³Microsiga           º Data ³  04/18/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envia e-mail de acordo com os parametros recebidos         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSEnvMail(cDestino,cSubject,cArquivo,lEnviado,cSMTPServer,cAccount,cPassword)
Local nTentMax := 50  // Tentativas máximas
Local nSecMax  := 30  // Segundos máximos
Local cTime    := (Val(Substr(Time(),1,2))*60*60)+(Val(Substr(Time(),4,2))*60)+Val(Substr(Time(),7,2))
Local nTentat  := 0
Local cBody	   := "Enviado por rotina automática SIGAPLS-PROTHEUS"
DEFAULT cDestino	:= ""
DEFAULT cSubject	:= ""
DEFAULT cArquivo	:= ""
DEFAULT cSMTPServer	:= ""
DEFAULT cAccount	:= ""
DEFAULT cPassword	:= ""

cTime += nSecMax

ProcRegua(nTentMax)

For nTentat := 1 To nTentMax

	IncProc("Tentativa "+AllTrim(Str(nTentat)))

	CONNECT SMTP SERVER cSMTPServer ACCOUNT cAccount PASSWORD cPassword RESULT lEnviado

	If lEnviado
		SEND MAIL FROM cAccount TO cDestino SUBJECT cSubject BODY cBody ATTACHMENT cArquivo FORMAT TEXT RESULT lEnviado

		DISCONNECT SMTP SERVER
	EndIf

	If lEnviado .Or. cTime <= (Val(Substr(Time(),1,2))*60*60)+(Val(Substr(Time(),4,2))*60)+Val(Substr(Time(),7,2))
		nTentat := nTentMax
	EndIf
Next

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSCLEAUSR ³ Autor ³ TOTVS    	        ³ Data ³ 14.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Limpa o conteudo do aDadUsr                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSCLEAUSR()
aDadUsr:={}
return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVDPEGU  ³ Autor ³ TOTVS    	        ³ Data ³ 14.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se ainda tem guia a ser transferida				  ³±±
±±³          ³ Utilizada quando nao exibe no portal as guias para selecao ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSVDPEGU(aMat)
LOCAL nI		:= 0
LOCAL cSql 	 	:= ""
LOCAL cAlias 	:= "BD5"
LOCAL lContinua	:= .t.
LOCAL aWhere 	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BD5_CODRDA,BD5_TIPGUI,BD5_CODOPE,BD5_CODLDP,BD5_CODPEG,BD5_NUMERO, R_E_C_N_O_ IDENLINHA "
cSql += "  FROM " + RetSQLName(cAlias)
cSql += " WHERE BD5_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "   AND D_E_L_E_T_ = ' ' "
cSql += "   AND BD5_CODOPE = '" + PLSINTPAD() + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aMat)

	aWhere := strToArray(aMat[nI],'=')

	do case
		case aWhere[1] == 'Field_CODRDA' .and. len(aWhere)>1
			cSql += " AND BD5_CODRDA = '" + aWhere[2] + "' "
			cSql += " AND BD5_CODLDP = '" + If(PLSOBRPRDA(aWhere[2]),PLSRETLDP(9),GetNewPar("MV_PLSPEGE","0000")) + "' "
		case aWhere[1] == 'Field_DTDE' .and. len(aWhere)>1
			cSql += " AND BD5_DATPRO BETWEEN '" + dtos(ctod(aWhere[2])) + "' "
		case aWhere[1] == 'Field_DTATE' .and. len(aWhere)>1
			cSql += " AND '" + dtos(ctod(aWhere[2])) + "' "
		case aWhere[1] == 'Field_TIPGUI' .and. len(aWhere)>1
			cSql += " AND BD5_TIPGUI = '" + aWhere[2] + "' "
	endCase

next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Executa query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
OPEN QUERY cSql ALIAS "PLSVDPEGU"

lContinua := PLSVDPEGU->(!eof())

CLOSE QUERY "PLSVDPEGU"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lContinua)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSDELPAG  ³ Autor ³ Bruno Iserhardt     ³ Data ³ 26.03.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se é possível excluir a PEG                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSDELPEG(aMat)
LOCAL cSql 	 	:= ""
LOCAL cAlias 	:= "BD5"
LOCAL lExcluiPEG	:= .t.
local nRecCanBCI := val(strToArray(aMat[1],'=')[2])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BD5_FASE "
cSql += "  FROM " + RetSQLName(cAlias)
cSql += " WHERE BD5_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "   AND D_E_L_E_T_ = ' ' "

BCI->( dbGoTo(nRecCanBCI) )

if !BCI->(eof())
	cSql += " AND BD5_CODOPE = '" + BCI->BCI_CODOPE + "' "
	cSql += " AND BD5_CODLDP = '" + BCI->BCI_CODLDP + "' "
	cSql += " AND BD5_CODPEG = '" + BCI->BCI_CODPEG + "' "
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Executa query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
OPEN QUERY cSql ALIAS "PLSDELPEG"

While !PLSDELPEG->(eof()) .AND. lExcluiPEG

	//PEGs que tenham guias faturadas não podem ser excluidas
	If PLSDELPEG->BD5_FASE == "4"
		lExcluiPEG := .F.
	EndIf

	PLSDELPEG->(dbSkip())
EndDo

CLOSE QUERY "PLSDELPEG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return lExcluiPEG

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSPEGGUI  ³ Autor ³ TOTVS    	        ³ Data ³ 14.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria PEG de guias									 	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSPEGGUI(aMat,colsCk,colsUnCk,cSemaforo,lMosGui, cManP, lVlrApr)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ inicia processo assincrono
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
startJob("PLSTRANGU",getEnvServer(),.f.,cEmpAnt,cFilAnt,aMat,colsCk,colsUnCk,cSemaforo,lMosGui, cManP,lVlrApr)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSTRANGU  ³ Autor ³ TOTVS    	        ³ Data ³ 14.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Transfere guias in job de processamento					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function PLSTRANGU(cEmpAnt,cFilAnt,aMat,colsCk,colsUnCk,cSemaforo,lMosGui, cManP,lVlrApr)
LOCAL nI		:= 0
LOCAL nQtdTotEve:= 0
LOCAL nQtdGui	:= 0
LOCAL nVlrTotGui:= 0
LOCAL nRecBCI	:= 0
LOCAL nRecCanBCI:= 0
LOCAL nInd1		:= 0
LOCAL nH		:= 0
LOCAL nHoraBase := 0
LOCAL nQtdGuiT  := 0
LOCAL cAlias	:= "BD5"
LOCAL cLotGui	:= ""
LOCAL cFase		:= "1"
LOCAL cArqImp	:= ""
LOCAL cSql		:= ""
LOCAL cCodLDP	:= ""
LOCAL cCodPeg	:= ""
LOCAL cCodPegOri:= ""
LOCAL cOrigem	:= "1" //0=Remote;1=Portal
LOCAL cCodOpe	:= ""
LOCAL cMaiorGui	:= "0"
LOCAL lLog		:= .f.
LOCAL lGerPeg	:= .t.
LOCAL cMes		:= strZero(month(date()),2)
LOCAL cAno		:= strZero(year(date()),4)
LOCAL dDTRec	:= date()
LOCAL aDatPag	:= {}
LOCAL aWhere	:= {}
Local aInfRed		:= {}
LOCAL nIndUt:=	0
LOCAL cRda		:= ""
LOCAL cOffLine	:= "0" //Se é off-Line - digitação de guias
Local lRcMF		:= ""
Local cRdaMf		:= ""
Local cCodoff		:= ""
Local aCodPeg		:= {}  //1ª posição: PEG padrão, 2ª PEG off-line
Local aLocaisP	:= {}
Default lVlrApr := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ job sem consumo de licenca
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
rpcSetType(3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ empresa e filial (ambiente)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
rpcSetEnv(cEmpAnt,cFilAnt,,,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Operadora
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lRcMF 	:= GetNewPar("MV_PLSRCMF",.F.) //Se Redutor de Custo deve ser aplicado na MF
cCodoff	:= GetNewPar("MV_PLSDIGP")  //Local da Digitação de Guia Off-Line
cCodOpe := PLSINTPAD()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BD5_CODRDA,BD5_TIPGUI,BD5_CODOPE,BD5_CODLDP,BD5_CODPEG,BD5_NUMERO,BD5_ORIMOV, R_E_C_N_O_ IDENLINHA "
cSql += "  FROM " + RetSQLName(cAlias)
cSql += " WHERE BD5_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "   AND BD5_LIBERA <> '1' "
cSql += "   AND D_E_L_E_T_ = ' ' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aMat)

	aWhere := strToArray(aMat[nI],'=')

	do case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ veio do cancelamento
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		case aWhere[1] == 'Field_RECNO' .and. len(aWhere)>1

			lGerPeg := .f.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ posiciona na bci e pega os parametros para selecao das guaiss
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			nRecCanBCI := val(aWhere[2])

			BCI->( dbGoTo(nRecCanBCI) )
			cOffLine := BCI->BCI_DIGOFF

			if !BCI->(eof())
				cSql += " AND BD5_CODOPE = '" + BCI->BCI_CODOPE + "' "
				cSql += " AND BD5_CODLDP = '" + BCI->BCI_CODLDP + "' "
				cSql += " AND BD5_CODPEG = '" + BCI->BCI_CODPEG + "' "
				cRda := BCI->BCI_CODRDA				
			endIf

		case aWhere[1] == 'Field_CODRDA' .and. len(aWhere)>1
			cSql += " AND BD5_CODOPE = '" + cCodOpe + "' "
			cSql += " AND BD5_CODLDP IN ('" + If(PLSOBRPRDA(aWhere[2]),PLSRETLDP(9),GetNewPar("MV_PLSPEGE","0000")) + "', '" + cCodOff + "') "
			cSql += " AND BD5_CODRDA = '" + aWhere[2] + "' "
		case aWhere[1] == 'Field_DTDE' .and. len(aWhere)>1
			cSql += " AND BD5_DATPRO BETWEEN '" + dtos(ctod(aWhere[2])) + "' "
		case aWhere[1] == 'Field_DTATE' .and. len(aWhere)>1
			cSql += " AND '" + dtos(ctod(aWhere[2])) + "' "
		case aWhere[1] == 'Field_TIPGUI' .and. len(aWhere)>1
			cSql += " AND BD5_TIPGUI = '" + aWhere[2] + "' "
	endCase

next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³itens marcados ou desmarcados no browse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lGerPeg .and. lMosGui
	if !empty(colsUnCk)
		cSql += " AND R_E_C_N_O_ NOT IN (" + colsUnCk + ") "
	elseif !empty(colsCk)
		cSql += " AND R_E_C_N_O_ IN (" + colsCk + ") "
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³controle de semaforo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nH := PLSAbreSem(cSemaforo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Executa query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
OPEN QUERY cSql ALIAS "PLSTRANGU"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Total de guias
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lGerPeg
	PLSTRANGU->( dbEval({|| nQtdGuiT++}) )
	PLSTRANGU->( dbGoTop() )
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³verifica se existe registro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !PLSTRANGU->(eof())

	cONout("Iniciando transferencia de guias ["+PLSTRANGU->BD5_CODLDP+"-"+PLSTRANGU->BD5_CODPEG+"-"+PLSTRANGU->BD5_CODRDA+"]...")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³begin transaction
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	begin transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ cria Peg
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if lGerPeg
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ local codldp INCLUSAO MANUAL
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cCodLDP	:= PLSRETLDP(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ CRIA PEG
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		PLSIPP(PLSTRANGU->BD5_CODOPE,cCodLDP,PLSTRANGU->BD5_CODOPE,PLSTRANGU->BD5_CODRDA,cMes,cAno,dDTRec,PLSTRANGU->BD5_TIPGUI,cLotGui,aDatPag,cFase,cArqImp,nQtdTotEve,nQtdGui,nVlrTotGui,cOrigem,NIL,NIL,cManP) 
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ local codldp MOVIMENTACAO ELETRONICA
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cCodLDP := If(PLSOBRPRDA(cRda),PLSRETLDP(9),GetNewPar("MV_PLSPEGE","0000")) // PLSRETLDP(9)
		aLocaisP := {cCodLDP, cCodOff}
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ POSICIONA NO PEG
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//		BCI->( dbSetOrder(12) ) //BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV
		If nInd1 == 0
			nIndUt := PLSBUIND("BCI","BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV") /// Busca da Ordem do indice pela descrição
			nInd1  := nIndUt
		Endif
		BCI->( DbSetOrder(nInd1) )//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_TIPGUI + BCI_CODRDA + BCI_ARQUIV
		//se nao achei o peg por algum motivo .... eu crio o 9999 denovo
		
		For nI := 1 To Len(aLocaisP)  //1ª posição: código PEG normal, 2ª código da PEG off-line
			If !BCI->( msSeek(xFilial("BCI") + PLSTRANGU->BD5_CODOPE + aLocaisP[nI] + PLSTRANGU->BD5_TIPGUI + PLSTRANGU->BD5_CODRDA) )
				PLSIPP(PLSTRANGU->BD5_CODOPE,cCodLDP,PLSTRANGU->BD5_CODOPE,PLSTRANGU->BD5_CODRDA,cMes,cAno,dDTRec,PLSTRANGU->BD5_TIPGUI,cLotGui,aDatPag,cFase,cArqImp,nQtdTotEve,nQtdGui,nVlrTotGui,cOrigem,NIL,NIL,cManP)
				aAdd(aCodPeg, BCI->BCI_CODPEG)
			Else
				aAdd(aCodPeg, BCI->BCI_CODPEG)
			Endif
		Next
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ retorna o numero do peg
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	cCodPeg := BCI->BCI_CODPEG
	cRdaMf	:= BCI->BCI_CODRDA
	if lGerPeg
		nRecBCI := BCI->(recno())
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ transferencia
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	while !PLSTRANGU->(eof()) .and. !BCI->(eof())
		cCodLdpOri := PLSTRANGU->BD5_CODLDP
		cCodPegOri := PLSTRANGU->BD5_CODPEG
		cCodOpe		:= PLSTRANGU->BD5_CODOPE
		cCodLDP 	:= IIF(lGerPeg, cCodLDP, IIF(PLSTRANGU->BD5_ORIMOV == "5", aLocaisP[2], aLocaisP[1]))
		cCodPeg		:= IIF(lGerPeg, cCodPeg, IIF(PLSTRANGU->BD5_ORIMOV == "5", aCodPeg[2] , aCodPeg[1] ))

		PLSATUPEG(PLSTRANGU->BD5_CODOPE,PLSTRANGU->BD5_CODLDP,cCodPegOri,PLSTRANGU->BD5_NUMERO,PLSTRANGU->BD5_CODOPE,cCodLDP,cCodPeg,"BD5")

	PLSTRANGU->(dbSkip())
	endDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ atualiza status peg
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if !lGerPeg
		BCI->(dbGoto(nRecCanBCI))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Deleta chave da peg
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If PlsAliasExi('B0Y') .And. GetNewPar("MV_PLSNNUM","1") == "1"
			PLSB0YDEL('BD5_NUMERO',BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG))
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Deleta o peg
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		BCI->(recLock("BCI",.f.))
			BCI->(dbDelete())
		BCI->(msUnLock())
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³end transaction
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	end transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ atualiza totais do peg
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lGerPeg
		PLSATUPP(,,nQtdGuiT,.t.,cCodOpe,cCodLDP,cCodPeg,(cCodOpe + cCodLdpOri + cCodPegOri),lVlrApr)
		
		//Rodar a rotina de Redução de Custos para o protocolo gerado	
		IF (lRcMF) 
			aAdd(aInfRed, { cRdaMf  })
			aAdd(aInfRed, { cCodOpe })
			aAdd(aInfRed, { 0 })
			aAdd(aInfRed, { 0 })
			aAdd(aInfRed, { 0 })
			aAdd(aInfRed, { cCodPeg })
			aAdd(aInfRed, { 0 })
			aAdd(aInfRed, { 0 })
			PLSM250Pro("PLSM250   ", .T., "2", aInfRed, .F.)
		ENDIF	
   EndIf
	
   cONout("Finalizado transferencia de guias")
endIf

CLOSE QUERY "PLSTRANGU"

//DbCommit
BD5->( DbCommit() )

PLSFechaSem(nH,cSemaforo)

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PLSDPExcel ³ Autor ³ Túlio Cesar		     ³ Data ³ 28.01.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ De parao do prestador em planilha no FWMsExcel    		   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDPExcel(cTipo,nDecimal)
LOCAL nRet := 1
If     cTipo == "C"
       nRet := 1
ElseIf cTipo == "N" .And. nDecimal == 0
       nRet := 2
ElseIf cTipo == "N" .And. nDecimal <> 0
       nRet := 3
ElseIf cTipo == "D"
       nRet := 4
Else
       nRet := 1
Endif
Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSB0YNUM  ³ Autor ³ Totvs			     ³ Data ³ 26.02.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Controle de numeracao 										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSB0YNUM(cCampo,cChave,cAlias,cCodOpe,cCodLDP,cCodPEG)
LOCAL aArea 	:= getArea()
LOCAL nH		:= nil
LOCAL nTam		:= SX3->(tamSX3(cCampo)[1])
LOCAL nTamCHV	:= 50
LOCAL cRet 		:= ''
LOCAL cChvMvt   := xFilial(cAlias)+cCodOpe+cCodLDP+cCodPEG
LOCAL cDataBase := AllTrim(TCGetDB())
LOCAL lUp		:= .t.
LOCAL cAnoMov := ""
LOCAL cMesMov := ""
LOCAL cBusDat := ""
LOCAL cAnoBas := Subs(DTOS(dDataBase),1,4)
LOCAL cMesBas := Subs(DTOS(dDataBase),5,2)
LOCAL nFilMov :=Len(xFilial(cAlias))
DEFAULT cChave 	:= ''
DEFAULT cAlias 	:= ''
DEFAULT cCodOpe := ''
DEFAULT cCodLDP := ''
DEFAULT cCodPEG := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³cria semaforo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nH := PLSAbreSem("PLSB0YNUM_"+cCampo+allTrim(cChave)+".SMF")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³espacos na chave para busca
//³OBS:Nao utilizar o tamsx3 para o tamanho da chave no B0Y (economia de recurso)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cChave 		:= allTrim(cChave)
cChave 		:= cChave + space( nTamCHV-len(cChave) )
cSlvChave 	:= cChave
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Forcando atualizacao da tabela realizando a reabertura...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B0Y->(dbCloseArea())
dbSelectArea("B0Y")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Retorna o proximo numero
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
B0Y->(dbSetOrder(1)) //B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE
if B0Y->( msSeek( xFilial("B0Y") + cCampo + cChave ) )
	cRet := B0Y->B0Y_PROXIM
	lUp	 := .F.
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre semaforo															 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nH2 := PLSAbreSem("PLSA500N.SMF")

 	If cDataBase <> "ORACLE"
	   nOrd := Eval( { || DbSelectArea(cAlias), IndexOrd() } )
	   nRec := Eval( { || DbSelectArea(cAlias), Recno() } )
	   DbSelectarea(cAlias)
	   DbSetOrder(1)
	   MsSeek(cChvMvt+Replicate("9",nTam),.T.)
	   DbSkip(-1)

	   __cIndex := Eval( { || DbSelectArea(cAlias), IndexKey() } )
	   cChave   := &(cAlias+"->("+__cIndex+")")
	   cBusDat  := Subs(cChave,nFilMov,Len(cChave))
	   cAnoMov  := Subs(cBusDat,28,4)
	   cMesMov  := Subs(cBusDat,32,2)

	   If Subs(cChave,1,Len(cChvMvt)) <> cChvMvt
	      cRet := StrZero(1,nTam)
	   Else
	      cRet := StrZero(Val(&(cAlias+"_NUMERO"))+1,nTam)
	      If cAnoBas <> cAnoMov .And. cMesBas <> cMesMov
	      	cRet := StrZero(1,nTam)
	      EndIf
	   Endif
	   DbSetOrder(nOrd)
	   DbGoTo(nRec)
	Else
	   cSQL := "SELECT MAX("+cAlias+"_NUMERO) NUM FROM "+RetSQLName(cAlias)+" WHERE "
	   cSQL += cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND "
	   cSQL += cAlias+"_CODOPE = '"+cCodOpe+"' AND "
	   cSQL += cAlias+"_CODLDP = '"+cCodLDP+"' AND "
	   cSQL += cAlias+"_CODPEG = '"+cCodPEG+"' AND "
       If cAlias == "BE4"
		   cSQL += cAlias+"_MESINT = '"+cMesBas+"' AND "
		   cSQL += cAlias+"_ANOINT = '"+cAnoBas+"' AND "
		Else
		   cSQL += cAlias+"_MESAUT = '"+cMesBas+"' AND "
		   cSQL += cAlias+"_ANOAUT = '"+cAnoBas+"' AND "
		EndIf
	   cSQL += "D_E_L_E_T_ = ' ' "
	   PLSQuery(cSQL,"Trb500Num")

	   cRet := StrZero(Val(Trb500Num->NUM)+1,nTam)

	   Trb500Num->(DbCloseArea())
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha SemaForo															 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSFechaSem(nH2,"PLSA500N.SMF")
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Grava o proximo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
B0Y->( recLock("B0Y",lUp) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³so atualiza estes campos quando for inclusao
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if lUp
		B0Y->B0Y_FILIAL := xFilial("B0Y")
		B0Y->B0Y_CAMPO  := cCampo
		B0Y->B0Y_CHAVE  := allTrim(cSlvChave)
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³atualiza o proximo numero
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	B0Y->B0Y_PROXIM := strZero(val(cRet) + 1,nTam)
B0Y->( msUnLock() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fecha SemaForo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSFechaSem(nH,"PLSB0YNUM_"+cCampo+allTrim(cChave)+".SMF")

restArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSB0YATU  ³ Autor ³ Totvs			     ³ Data ³ 26.02.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a numeracao no Controle de numeracao 				 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSB0YATU(cCampo,cChave,cNum)
LOCAL aArea 	:= getArea()
LOCAL nH		:= nil
LOCAL nTam		:= SX3->(tamSX3(cCampo)[1])
LOCAL nTamCHV	:= 50
DEFAULT cChave 	:= ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³cria semaforo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nH := PLSAbreSem("PLSB0YNUM_"+cCampo+allTrim(cChave)+".SMF")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³espacos na chave para busca
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cChave := cChave + space( nTamCHV-len(cChave) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Este seek somente por garantia mais nunca deve entrar aqui com chave duplicado
//³pois na transferencia e sempre para um peg novo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
DbSelectArea("B0Y")
B0Y->(dbSetOrder(1)) //B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE
if !B0Y->( msSeek( xFilial("B0Y") + cCampo + cChave ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Grava o proximo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	B0Y->( recLock("B0Y",.t.) )
		B0Y->B0Y_FILIAL := xFilial("B0Y")
		B0Y->B0Y_CAMPO  := cCampo
		B0Y->B0Y_CHAVE  := allTrim(cChave)
		B0Y->B0Y_PROXIM := strZero(val(cNum) + 1,nTam)
	B0Y->( msUnLock() )
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fecha SemaForo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSFechaSem(nH,"PLSB0YNUM_"+cCampo+allTrim(cChave)+".SMF")

restArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSB0YDEL  ³ Autor ³ Totvs			     ³ Data ³ 26.02.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Deleta chave nao mais utilizada								 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSB0YDEL(cCampo,cChave)
LOCAL aArea 	:= getArea()
LOCAL nH		:= nil
LOCAL nTamCHV	:= 50
DEFAULT cChave 	:= ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³cria semaforo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nH := PLSAbreSem("PLSB0YNUM_"+cCampo+allTrim(cChave)+".SMF")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³espacos na chave para busca
//³OBS:Nao utilizar o tamsx3 para o tamanho da chave no B0Y (economia de recurso)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cChave := cChave + space( nTamCHV-len(cChave) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Este seek somente por garantia mais nunca deve entrar aqui com chave duplicado
//³pois na transferencia e sempre para um peg novo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
B0Y->(dbSetOrder(1)) //B0Y_FILIAL + B0Y_CAMPO + B0Y_CHAVE
if B0Y->( msSeek( xFilial("B0Y") + cCampo + cChave ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Grava o proximo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	B0Y->( recLock("B0Y",.f.) )
		B0Y->(dbDelete())
	B0Y->( msUnLock() )
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fecha SemaForo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PLSFechaSem(nH,"PLSB0YNUM_"+cCampo+allTrim(cChave)+".SMF")

restArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³fim da rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSOBRPRDA  ³ Autor ³ Totvs			     ³ Data ³ 26.02.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Deleta chave nao mais utilizada								 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSOBRPRDA(cCodRda)
LOCAL lObrPto   := .F.
LOCAL nOrdBAU
LOCAL nRecBAU
LOCAL lContinua := .T.

If GetNewPar("MV_PLSOBPT","0") == "1"
   lObrPto := .T.
Else
   If BAU->(FieldPos("BAU_OBRPTO")) > 0
      If ! Empty(cCodRDA) .And. BAU->BAU_CODIGO <> cCodRDA
         nOrdBAU := BAU->(IndexOrd())
         nRecBAU := BAU->(Recno())
         BAU->(DbSetOrder(1))
         lContinua := BAU->(DbSeek(xFilial("BAU")+cCodRda))
			If lContinua .And. BAU->BAU_OBRPTO == "1"  //Validacao para quando a RDA for PJ. Ela nao tera BB0
				lObrPto := .T.
			Endif     			
         BAU->(DbSetOrder(nOrdBAU))
         BAU->(DbGoTo(nRecBAU))
      Endif

      If lContinua .And. BAU->BAU_OBRPTO == "1"
         lObrPto := .T.
      Endif
   Endif
Endif

Return(lObrPto)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSCHKRP   ³ Autor ³ Alexander		     ³ Data ³ 29.05.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa se o arquivo PDF gerado esta valido para exibicao		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSCHKRP(cDirFile,cArqName)
LOCAL nJ 	:= 1
LOCAL nHIn 	:= -1
LOCAL nTam	:= 0
DEFAULT cArqName := ''

//Aguardamos aqui pois o arquivo ainda pode estar sendo gerado
//ex: o FWMSPrinteGera um .pd_ antes de gerar um .pdf, se conseguirmos abrir o arquivo .pdf antes do frame criar, o arquivo vai ser gerado vazio.
sleep(2000)  

//Verifica se o arquivo existe
while (nHIn := fopen(cDirFile+cArqName)) == -1 .and. nJ < 1000
    nJ++
    sleep(1000)
endDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Verifica quando o arquivo tem conteudo.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if nHIn <> -1
	nJ := 1

   while ( nTam := fSeek(nHIn, 0, 2) ) == 0 .and. nJ < 1000
	    sleep(1000)
	    nJ++
    enddo

	sleep(1000)

   while fSeek(nHIn, 0, 2) <> nTam
   		 nTam := fSeek(nHIn, 0, 2)
	    sleep(1000)
   endDo

    if nHIn <> -1
	    fClose(nHIn)
    endIf
endIf

return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSRDAREF  ³ Autor ³ Alexander		     	 ³ Data ³ 13.06.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rede referenciada de atendimento									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSRDAREF(cAlias,cChave)
LOCAL aCarRDA := {}

if cAlias == 'BBK'
	BBK->(DbSetOrder(1))
	If BBK->(MsSeek(xFilial(cAlias)+cChave))

		BG2->(DbSetOrder(1))//BG2_FILIAL + BG2_CODRED
		While ! BBK->(Eof()) .And. BBK->(BBK_FILIAL+BBK_CODIGO+BBK_CODINT+BBK_CODLOC+BBK_CODESP) == xFilial(cAlias)+cChave

			aadd(aCarRDA,BBK->BBK_CODRED)

			If BG2->(MsSeek(xFilial("BG2")+BBK->BBK_CODRED))
				While ! BG2->(Eof()) .And. BG2->(BG2_FILIAL+BG2_CODRED) == xFilial("BG2")+BBK->BBK_CODRED
					aadd(aCarRDA,BG2->BG2_REDREL)
					BG2->(DbSkip())
				Enddo
			Endif

			BBK->(DbSkip())
		Enddo
	Endif
elseIf cAlias == 'BB6'
   BB6->(DbSetOrder(1))//BB6_FILIAL + BB6_CODIGO + BB6_VERSAO
   If BB6->(MsSeek(xFilial(cAlias)+cChave))

      BG2->(DbSetOrder(1))//BG2_FILIAL + BG2_CODRED

      While ! BB6->(Eof()) .And. BB6->(BB6_FILIAL+BB6_CODIGO+BB6_VERSAO) == xFilial(cAlias)+cChave

            aadd(aCarRDA,{BB6->BB6_CODRED,BB6->BB6_ATIVO})

            If BG2->(MsSeek(xFilial("BG2")+BB6->BB6_CODRED))
				While ! BG2->(Eof()) .And. BG2->(BG2_FILIAL+BG2_CODRED) == xFilial("BG2")+BB6->BB6_CODRED
               		aadd(aCarRDA,{BG2->BG2_REDREL,BB6->BB6_ATIVO})
              	BG2->(DbSkip())
              	Enddo
            Endif
      BB6->(DbSkip())
      Enddo
   Endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(aCarRDA)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlvldMoG   ³ Autor ³ Daher		     	 ³ Data ³ 13.06.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rede referenciada de atendimento									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PlvldMoG()
LOCAL lRet := .T.

If ReadVar() == 'M->BVX_MOTIVO'
	//se o cara digitou 3 caracteres eu procuro na chave principal senao eu pego a
	If len(alltrim(M->BVX_MOTIVO)) <= 3
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BVX_MOTIVO),1) )
		If lRet .and. !vazio()
			M->BVX_DESMOT := UPPER(Posicione("BCT",1,xFilial('BCT')+PLSINTPAD()+alltrim(M->BVX_MOTIVO),'BCT_DESCRI'))
		Elseif lRet .and. vazio()
			M->BVX_DESMOT := ''
		Endif
	Else
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BVX_MOTIVO),5) )
		If lRet .and. !vazio()
			M->BVX_DESMOT := UPPER(Posicione("BCT",5,xFilial('BCT')+PLSINTPAD()+alltrim(M->BVX_MOTIVO),'BCT_DESCRI'))
			M->BVX_MOTIVO := padr(BCT->BCT_PROPRI+BCT->BCT_CODGLO,4)
		Elseif lRet .and. vazio()
			M->BVX_DESMOT := ''
		Endif
	Endif
Endif

If ReadVar() == 'M->BD6_MOTBPG'
	//se o cara digitou 3 caracteres eu procuro na chave principal senao eu pego a
	If len(alltrim(M->BD6_MOTBPG)) <= 3
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD6_MOTBPG),1) ) .And. PLSA720BPG()
		If lRet .and. !vazio()
			M->BD6_DESBPG := UPPER(Posicione("BCT",1,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD6_MOTBPG),'BCT_DESCRI'))
		Elseif lRet .and. vazio()
			M->BD6_DESBPG := ''
		Endif
	Else
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD6_MOTBPG),5) ) .And. PLSA720BPG()
		If lRet .and. !vazio()
			M->BD6_DESBPG := UPPER(Posicione("BCT",5,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD6_MOTBPG),'BCT_DESCRI'))
			M->BD6_MOTBPG := padr(BCT->BCT_PROPRI+BCT->BCT_CODGLO,4)
		Elseif lRet .and. vazio()
			M->BD6_DESBPG := ''
		Endif
	Endif
Endif

If ReadVar() == 'M->BD7_MOTBLO'
	//se o cara digitou 3 caracteres eu procuro na chave principal senao eu pego a
	If len(alltrim(M->BD7_MOTBLO)) <= 3
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD7_MOTBLO),1) )
		If lRet .and. !vazio()
			M->BD7_DESBLO := UPPER(Posicione("BCT",1,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD7_MOTBLO),'BCT_DESCRI'))
		Elseif lRet .and. vazio()
			M->BD7_DESBLO := ''
		Endif
	Else
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD7_MOTBLO),5) )
		If lRet .and. !vazio()
			M->BD7_DESBLO := UPPER(Posicione("BCT",5,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD7_MOTBLO),'BCT_DESCRI'))
			M->BD7_MOTBLO := padr(BCT->BCT_PROPRI+BCT->BCT_CODGLO,4)
		Elseif lRet .and. vazio()
			M->BD7_DESBLO := ''
		Endif
	Endif
Endif

If ReadVar() == 'M->BD5_MOTBPG'
	//se o cara digitou 3 caracteres eu procuro na chave principal senao eu pego a
	If len(alltrim(M->BD5_MOTBPG)) <= 3
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD5_MOTBPG),1) )
		If lRet .and. !vazio()
			M->BD5_DESBPG := UPPER(Posicione("BCT",1,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD5_MOTBPG),'BCT_DESCRI'))
		Elseif lRet .and. vazio()
			M->BD5_DESBPG := ''
		Endif
	Else
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD5_MOTBPG),5) )
		If lRet .and. !vazio()
			M->BD5_DESBPG := UPPER(Posicione("BCT",5,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD5_MOTBPG),'BCT_DESCRI'))
			M->BD5_MOTBPG := padr(BCT->BCT_PROPRI+BCT->BCT_CODGLO,4)
		Elseif lRet .and. vazio()
			M->BD5_DESBPG := ''
		Endif
	Endif
Endif

If ReadVar() == 'M->BE4_MOTBPG'
	//se o cara digitou 3 caracteres eu procuro na chave principal senao eu pego a
	If len(alltrim(M->BE4_MOTBPG)) <= 3
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BE4_MOTBPG),1) )
		If lRet .and. !vazio()
			M->BE4_DESBPG := UPPER(Posicione("BCT",1,xFilial('BCT')+PLSINTPAD()+alltrim(M->BE4_MOTBPG),'BCT_DESCRI'))
		Elseif lRet .and. vazio()
			M->BE4_DESBPG := ''
		Endif
	Else
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BE4_MOTBPG),5) )
		If lRet .and. !vazio()
			M->BE4_DESBPG := UPPER(Posicione("BCT",5,xFilial('BCT')+PLSINTPAD()+alltrim(M->BE4_MOTBPG),'BCT_DESCRI'))
			M->BE4_MOTBPG := padr(BCT->BCT_PROPRI+BCT->BCT_CODGLO,4)
		Elseif lRet .and. vazio()
			M->BE4_DESBPG := ''
		Endif
	Endif
Endif

If ReadVar() == 'M->BD6_MOTBPF'
	//se o cara digitou 3 caracteres eu procuro na chave principal senao eu pego a
	If len(alltrim(M->BD6_MOTBPF)) <= 3
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD6_MOTBPF),1) )
		If lRet .and. !vazio()
			M->BD6_DESBPF := UPPER(Posicione("BCT",1,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD6_MOTBPF),'BCT_DESCRI'))
		Elseif lRet .and. vazio()
			M->BD6_DESBPF := ''
		Endif
	Else
		lRet := vazio() .or. BCT->( ExistCpo("BCT",PLSINTPAD()+alltrim(M->BD6_MOTBPF),5) )
		If lRet .and. !vazio()
			M->BD6_DESBPF := UPPER(Posicione("BCT",5,xFilial('BCT')+PLSINTPAD()+alltrim(M->BD6_MOTBPF),'BCT_DESCRI'))
			M->BD6_MOTBPF := padr(BCT->BCT_PROPRI+BCT->BCT_CODGLO,4)
		Elseif lRet .and. vazio()
			M->BD6_DESBPF := ''
		Endif
	Endif
Endif

return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLGTBE2SL  ³ Autor ³ Victor Ferreira      ³ Data ³ 16.01.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a o saldo dos itens de uma liberacao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		   ³ PLSA097  - Confirm. Liberacao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cNumLib -> Numero da liberacao                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLGTBE2SL(cNumLib,cSequen)
Local aAreaBE2 	:= BE2->(GetArea())
Local nSaldo	:= 0

BE2->(DbSetOrder(1))//BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_SEQUEN
If BE2->(DbSeek(xFilial("BE2")+cNumLib))
	cChave := BE2->(BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT)
	While !BE2->(EoF()) .And. BE2->(BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT) == cChave

		If cSequen == BE2->BE2_SEQUEN
			nSaldo := BE2->BE2_SALDO
		Endif

		BE2->(DbSkip())
	EndDo
Endif

RestArea(aAreaBE2)

Return nSaldo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSPRNB0Y  ³ Autor ³ Victor Ferreira      ³ Data ³ 10.02.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPRNB0Y(cAliasPEG,cCodOpe,cCodLDP,cCodPEG)
Local cEmpAtu		:= SM0->M0_CODIGO
Local cCTB020		:= Iif(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cMSSTRZERO	:= Iif(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAtu, "MSSTRZERO")
Local cMSSOMA1		:= Iif(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAtu, "MSSOMA1")
Local cPLNUMGUI		:= "PLNUMGUI" + SubStr(cMSSOMA1,Len(cMSSOMA1)-5,Len(cMSSOMA1))
Local cNumGui		:= ""
Local cCampo      	:= ""
Local lPlNumPr		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procedure do CTB utilizada para a gravacao da soma das proximas transacoes nao encontrada	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !TCSPExist(cMSSOMA1)
	coNout(STR0244 + cMSSOMA1)//"Procedure nao encontrada "
	lPlNumPr := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera procedure 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPlNumPr
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre semaforo	    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHP := PLSAbreSem("P500"+cCodOpe+cCodLDP+cCodPEG+".SMF")

	If cAliasPEG == "BE4"
		cCampo := "BE4_NUMERO"
	Else
		cCampo := "BD5_NUMERO"
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao e/ou Execucao da procedure de controle de numeracao de transacoes do contas medicas	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aResult := PlNPrB0Y(cAliasPEG, cCampo, cCodOpe, cCodLDP, cCodPEG, cMSSTRZERO, cMSSOMA1, cPLNUMGUI)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificando resultados do returno	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("aResult[1]") == 'U' .Or. (Type("aResult[1]") == 'L' .And. !aResult[1])  .Or. Len(aResult) == 0
		//Caso o resultado nao for conforme o esperado, exibir aviso e proceguir a transacao atraves do metodo legado do sistema
		coNout(STR0245 + Iif(Type("aResult[1]") == 'U',TCSQLERROR(),aResult[2])+"]")//"Erro no retorno da procedure PLNUMGUI ->["
		lPlNumPr := .F.
	Else
		cNumGui := aResult[1]
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha semaforo	    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSFechaSem(nHP,"P500"+cCodOpe+cCodLDP+cCodPEG+".SMF")
Endif

Return {cNumGui,lPlNumPr}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PlNPrB0Y   ³ Autor ³ Victor Ferreira      ³ Data ³ 10.02.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlNPrB0Y(cAliasPEG, cCampo, cCodOpe, cCodLDP, cCodPEG, cMSSTRZERO, cMSSOMA1, cPLNUMGUI)

Local cProc   := ""
Local cErro   := ""
Local cTabB0Y := ""
Local cTabBD5 := ""
Local cTabBE4 := ""
Local aArea := GetArea()
If PLSALIASEXI("B0Y")
dbSelectArea("B0Y")
B0Y->(dbSetOrder(1))

If !TcSpExist(cPLNUMGUI) .and. TcSrvType() <> "AS/400"

	SX2->(dbSetOrder(1))
	If SX2->(MsSeek("B0Y"))
		cTabB0Y := alltrim(SX2->(X2_ARQUIVO))
	EndIf
	If SX2->(MsSeek("BD5"))
		cTabBD5 := alltrim(SX2->(X2_ARQUIVO))
	EndIf
	If SX2->(MsSeek("BE4"))
		cTabBE4 := alltrim(SX2->(X2_ARQUIVO))
	Endif

	cProc   := "CREATE PROCEDURE " + cPLNUMGUI + " ( "+CRLF
	cProc   += "@IN_FILIAL           Char( " + Alltrim(Str(TamSx3("BD5_FILIAL")[1])) + " ) , "+CRLF
	cProc   += "@IN_CAMPO            Char( " + Alltrim(Str(Len("B0Y_PROXIM"))) + " ) , "+CRLF
	cProc   += "@IN_CODOPE           Char( " + Alltrim(Str(TamSx3("BD5_CODOPE")[1])) + " ) , "+CRLF
	cProc   += "@IN_CODLDP           Char( " + Alltrim(Str(TamSx3("BD5_CODLDP")[1])) + " ) , "+CRLF
	cProc   += "@IN_CODPEG           Char( " + Alltrim(Str(TamSx3("BD5_CODPEG")[1])) + " ) , "+CRLF
	cProc   += "@OUT_RETORNO         Char( " + Alltrim(Str(TamSx3("B0Y_PROXIM")[1])) + " ) OUTPUT ) AS "+CRLF
	cProc   += "DECLARE @CPROXIMO    Char( "+alltrim(Str(TamSx3("B0Y_PROXIM")[1]))+" ) "+CRLF
	cProc   += "DECLARE @CPROPROXIMO Char( "+alltrim(Str(TamSx3("B0Y_PROXIM")[1]))+" ) "+CRLF
	cProc   += "DECLARE @NR_E_C_N_O  Integer "+CRLF
	cProc   += "DECLARE @CNUMGUI     Char( "+alltrim(Str(TamSx3("B0Y_PROXIM")[1]))+") "+CRLF
	cProc   += CRLF
	cProc   += "DECLARE @CFILIAL     Char( "+alltrim(Str(TamSx3("BD5_FILIAL")[1]))+" ) "+CRLF
	cProc   += "DECLARE @CCAMPO      Char( "+alltrim(Str(Len("B0Y_PROXIM")))+" ) "+CRLF
	cProc   += "DECLARE @CCODOPE     Char( "+alltrim(Str(TamSx3("BD5_CODOPE")[1]))+" ) "+CRLF
	cProc   += "DECLARE @CCODLDP     Char( "+alltrim(Str(TamSx3("BD5_CODLDP")[1]))+" ) "+CRLF
	cProc   += "DECLARE @CCODPEG     Char( "+alltrim(Str(TamSx3("BD5_CODPEG")[1]))+" ) "+CRLF
	cProc   += "DECLARE @CCHVPEG     Char( "+alltrim(Str(TamSx3("BD5_CODOPE")[1]+TamSx3("BD5_CODLDP")[1]+TamSx3("BD5_CODPEG")[1]))+" ) "+CRLF
	cProc   += "BEGIN "+CRLF
	cProc   += CRLF
	cProc   += "  SELECT @CFILIAL = @IN_FILIAL "+CRLF
	cProc   += "  SELECT @CCAMPO  = @IN_CAMPO "+CRLF
	cProc   += "  SELECT @CCODOPE = @IN_CODOPE "+CRLF
	cProc   += "  SELECT @CCODLDP = @IN_CODLDP "+CRLF
	cProc   += "  SELECT @CCODPEG = @IN_CODPEG "+CRLF
	cProc   += "  SELECT @CCHVPEG = @CCODOPE || @CCODLDP || @CCODPEG "+CRLF
	cProc   += CRLF
	cProc   += "  SELECT @CPROXIMO = B0Y_PROXIM
	cProc   += "  FROM "+cTabB0Y+" "+CRLF
	cProc   += "  WHERE B0Y_FILIAL = @CFILIAL "+CRLF
	cProc   += "  AND   B0Y_CAMPO  = @CCAMPO "+CRLF
	cProc   += "  AND   B0Y_CHAVE  = @CCHVPEG "+CRLF
	cProc   += "  AND   D_E_L_E_T_ = ' ' "+CRLF
	cProc   += "  IF @CPROXIMO IS NULL "+CRLF
	cProc   += "  BEGIN "+CRLF
	cProc   += "    SELECT @NR_E_C_N_O = ISNULL(MAX(R_E_C_N_O_),0) FROM "+cTabB0Y+" "+CRLF

	cProc   += "	EXEC " + cMSSOMA1 + " @NR_E_C_N_O,  '0', @NR_E_C_N_O OUTPUT  "+CRLF // 50

	cProc   += CRLF
	cProc   += "    INSERT INTO "+cTabB0Y+" (B0Y_FILIAL,B0Y_CAMPO,B0Y_CHAVE,B0Y_PROXIM,R_E_C_N_O_) "+CRLF
	cProc   += "    VALUES (@CFILIAL,@CCAMPO,@CCHVPEG,'00000001',@NR_E_C_N_O) "+CRLF
	cProc   += CRLF
	cProc   += "    IF @IN_CAMPO = 'BE4_NUMERO' "+CRLF
	cProc   += "    BEGIN "+CRLF
	cProc   += "      SELECT @CNUMGUI = ISNULL(MAX(BE4_NUMERO),'00000000') "+CRLF
	cProc   += "      FROM "+cTabBE4+" "+CRLF
	cProc   += "      WHERE BE4_FILIAL = @CFILIAL "+CRLF
	cProc   += "      AND   BE4_CODOPE = @CCODOPE "+CRLF
	cProc   += "      AND   BE4_CODLDP = @CCODLDP "+CRLF
	cProc   += "      AND   BE4_CODPEG = @CCODPEG "+CRLF
	cProc   += "      AND   D_E_L_E_T_ = ' ' "+CRLF
	cProc   += "    END "+CRLF
	cProc   += "    ELSE   "+CRLF
	cProc   += "    BEGIN "+CRLF
	cProc   += "      SELECT @CNUMGUI = ISNULL(MAX(BD5_NUMERO),'00000000') "+CRLF
	cProc   += "      FROM "+cTabBD5+" "+CRLF
	cProc   += "      WHERE BD5_FILIAL = @CFILIAL "+CRLF
	cProc   += "      AND   BD5_CODOPE = @CCODOPE "+CRLF
	cProc   += "      AND   BD5_CODLDP = @CCODLDP "+CRLF
	cProc   += "      AND   BD5_CODPEG = @CCODPEG "+CRLF
	cProc   += "      AND   D_E_L_E_T_ = ' ' "+CRLF
	cProc   += "    END "+CRLF
	cProc   += CRLF
	cProc   += "    BEGIN "+CRLF
	cProc   += "      EXEC " + cMSSOMA1 + " @CNUMGUI,  '0', @CPROXIMO OUTPUT  "+CRLF // 50
	cProc   += "      EXEC " + cMSSOMA1 + " @CPROXIMO, '0', @CPROPROXIMO OUTPUT  "+CRLF
	cProc   += "      UPDATE "+cTabB0Y+" SET B0Y_PROXIM = @CPROPROXIMO WHERE R_E_C_N_O_ = @NR_E_C_N_O "+CRLF
	cProc   += "      SELECT @OUT_RETORNO = @CPROXIMO "+CRLF
	cProc   += "    END "+CRLF
	cProc   += "  END "+CRLF
	cProc   += "  ELSE "+CRLF
	cProc   += "  BEGIN "+CRLF
	cProc   += "    EXEC " + cMSSOMA1 + " @CPROXIMO, '0', @CPROPROXIMO OUTPUT  "+CRLF
	cProc   += CRLF
	cProc   += "    UPDATE "+cTabB0Y+CRLF
	cProc   += "    SET   B0Y_PROXIM  = @CPROPROXIMO   " +CRLF
	cProc   += "    WHERE B0Y_FILIAL = @CFILIAL "+CRLF
	cProc   += "    AND   B0Y_CAMPO  = @CCAMPO "+CRLF
	cProc   += "    AND   B0Y_CHAVE  = @CCHVPEG "+CRLF
	cProc   += "    AND   D_E_L_E_T_ = ' ' "+CRLF
	cProc   += CRLF
	cProc   += "    SELECT @OUT_RETORNO = @CPROXIMO "+CRLF
	cProc   += "  END "+CRLF
	cProc   += "  COMMIT "+CRLF
	cProc   += "END "+CRLF

	cProc   := MsParse(cProc, Alltrim(TcGetDB()))

	cErro   := MsParseError()

	If !Empty(cErro)
	
		coNout(STR0242 + Alltrim(TcGetDB()) + "->["+cErro+"]")//"Erro ao converter a string SQL para o banco "
		coNout(STR0246)//"A Gravacao da numeracao foi realizada atraves do processo legado"
		RestArea(aArea)
		Return {.F.,cErro}
	Endif

	If (TCSQLEXEC(cProc)) < 0
		cErro:= TCSQLERROR()
		coNout(STR0243 +cErro+"]")//"Erro na criacao da procedure PLNUMGUI ->["
		coNout(STR0246)//"A Gravacao da numeracao foi realizada atraves do processo legado"
		RestArea(aArea)
		Return {.F.,cErro}
	Endif
Endif

RestArea(aArea)
EndIf
Return TCSPEXEC(xProcedures(SubStr(cPLNUMGUI,1,Len(cPLNUMGUI)-3)), xFilial(cAliasPEG), cCampo, cCodOpe, cCodLDP, cCodPEG)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PlsSub1   ³ Autor ³ Rogerio Tabosa        ³ Data ³ 10.02.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Substrai um valor (contrario do Soma1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsSub1(cValAtu, nTam)
Local cValue := ""
default nTam := len(cValAtu)
If Val(cValAtu) > 0
	cValue := StrZero(Val(cValAtu) - 1, nTam)
EndIf
Return(cValue)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLVLNGUI   ³ Autor ³ TOTVS S/A            ³ Data ³ 04/11/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Verifica se o numero da guia informado no portal existe       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVLNGUI(cChvGui,cTipGui)
Local lRet := .T.
Local aBkp := GetArea()
Default cChvGui := ""
Default cTipGui := ""

Do Case

Case cTipGui $ '01,02'

	dbSelectArea("BEA")
	BEA->(dbSetOrder(1))
	If !BEA->(msSeek(xFilial("BEA")+ALLTRIM(cChvGui))) 
		lRet := .F.
	EndIf

EndCase

RestArea(aBkp)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PlsEstBC
retorna o codigo do estado

@author  PLS TEAM
@version P11
@since   15/07/2015
/*/
//-------------------------------------------------------------------  
function PlsEstBC(cSigla)
Local cEstado	:= ""
local nPos		:= 0
Local aUF		:=	{	{"RO","11"},;
						{"AC","12"},;
						{"AM","13"},;
					 	{"RR","14"},;
						{"PA","15"},;
						{"AP","16"},;
						{"TO","17"},;
						{"MA","21"},;
						{"PI","22"},;
						{"CE","23"},;
						{"RN","24"},;
						{"PB","25"},;
						{"PE","26"},;
						{"AL","27"},;
						{"MG","31"},;
						{"ES","32"},;
						{"RJ","33"},;
						{"SP","35"},;
						{"PR","41"},;
						{"SC","42"},;
						{"RS","43"},;
						{"MS","50"},;
						{"MT","51"},;
						{"GO","52"},;
						{"DF","53"},;
						{"SE","28"},;
						{"BA","29"},;
						{"EX","99"},;
					}
					
nPos := aScan(aUF,{|x| x[1]==cSigla})

if nPos>0
	cEstado := aUF[nPos,2]
endIf	

Return cEstado


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLFORPAGPF ³ Autor ³ Karine Riquena Limp  ³ Data ³ 04/12/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³Retorna a forma de pagamento para pessoa fisica                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLFORPAGPF(cCodPla, cCodVer, cForPag, cForCtx, lDireto, cCodInt)
local aRet := {"","","","",""}
Default cCodInt := PLSINTPAD()
default lDireto := .F.
default cForPag := ""
default cForCtx := ""
	//Forma de Cobranca Produto
	BJ3->(DbSetOrder(1))
	If BJ3->(MsSeek(xFilial("BJ3")+cCodInt+cCodPla+cCodVer+Alltrim(cForPag)))
		aRet[1] := BJ3->BJ3_CODFOR
		aRet[2] := BJ0->(Posicione("BJ0",1,xFilial("BJ0")+BJ3->BJ3_CODFOR,"BJ0_ROTINA"))
	Else
		// Caso nao encontre a informada, busca pela forma de cobranca padrao.
		If !Empty(cCodPla) .AND. !Empty(cCodVer)
			If BJ3->(MsSeek(xFilial("BJ3")+cCodInt+cCodPla+cCodVer)) .and. lDireto
				aRet[1] := BJ3->BJ3_CODFOR
				aRet[2] := BJ0->(Posicione("BJ0",1,xFilial("BJ0")+BJ3->BJ3_CODFOR,"BJ0_ROTINA"))
			Else
				MsgStop(STR0049) //"Nao existe forma de cobranca para este produto."
			Endif
		Endif
	Endif

	//Taxa Adesao Produto
	BJ9->(DbSetOrder(1))
	If BJ9->(MsSeek(xFilial("BJ9")+cCodInt+cCodPla+cCodVer+alltrim(cForCtx)))
		aRet[3] := BJ9->BJ9_CODFOR
	Else
		// Caso nao encontre a informada, busca pela taxa de adesao padrao.
		If BJ9->(MsSeek(xFilial("BJ9")+cCodInt+cCodPla+cCodVer))
			aRet[3] := BJ9->BJ9_CODFOR
		Endif
	Endif

	// Modalidade de cobranca
	BI3->(MsSeek(xFilial("BI3")+cCodInt+cCodPla+cCodVer))
	aRet[4] := BI3->BI3_MODPAG

	// Pro rata na saida do usuario
	If BA3->BA3_RATSAI == "0"
		aRet[5] := BI3->BI3_RATSAI
	Else 
		aRet[5] := BA3->BA3_RATSAI
	Endif
	//aRet 
		//[1] Forma de pagamento
		//[2] Rotina
		//[3] Taxa de adesão do produto
		//[4] Modalidade de cobrança
		//[5] Pro rata na saida do usuario
return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLFORPAGPJ ³ Autor ³ Karine Riquena Limp  ³ Data ³ 07/12/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³Retorna a forma de pagamento para pessoa juridica              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLFORPAGPJ(cCodPla, cCodVer, cForPag, cForCtx, lDireto, cCodEmp, cConemp, cVerCon, cSubCon, cVerSub, cCodInt)
local aRet := {}
Default cCodInt := PLSINTPAD()
default lDireto := .F.
	//Forma de Cobranca Produto
	//Forma de Cobranca Grp Empresa
	BT9->(DbSetOrder(1))
	If BT9->(MsSeek(xFilial("BT9")+cCodInt+cCodEmp+cConemp+;
									cVerCon+cSubCon+cVerSub+;
									cCodPla+cCodVer+Alltrim(cForPag)))
		aadd(aRet, BT9->BT9_CODFOR)
		aadd(aRet, BJ0->(Posicione("BJ0",1,xFilial("BJ0")+BT9->BT9_CODFOR,"BJ0_ROTINA"))) 
	Else
		// Caso nao encontre a informada, busca pela forma de cobranca padrao.
		If !Empty(cCodPla) .AND. !Empty(cCodVer)
			If BT9->(MsSeek(xFilial("BT9")+cCodInt+cCodEmp+cConemp+;
										cVerCon+cSubCon+cVerSub+;
										cCodPla+cCodVer)) .and. lDireto
				aadd(aRet, BT9->BT9_CODFOR)
				aadd(aRet, BJ0->(Posicione("BJ0",1,xFilial("BJ0")+BT9->BT9_CODFOR,"BJ0_ROTINA"))) 
			Else
				MsgStop(STR0050) //"Nao existe forma de cobranca para este produto do subcontrato."
				aadd(aRet, CriaVar('BA3_FORPAG'))
				aadd(aRet, CriaVar('BA3_ROTINA'))
			Endif
		Endif
	Endif

	//Taxa Adesao Grp Empresa
	BTK->(DbSetOrder(1))
	If BTK->(MsSeek(xFilial("BTK")+cCodInt+cCodEmp+cConemp+;
									cVerCon+cSubCon+cVerSub+;
									cCodPla+cCodVer+Alltrim(cForCtx)))
		aadd(aRet, BTK->BTK_CODFOR)
	Else
		// Caso nao encontre a informada, busca pela taxa de adesao padrao.
		If BTK->(MsSeek(xFilial("BTK")+cCodInt+cCodEmp+cConemp+;
										cVerCon+cSubCon+cVerSub+;
										cCodPla+cCodVer))
			aadd(aRet, BTK->BTK_CODFOR)
		Else
			aadd(aRet, CriaVar('BA3_FORCTX'))
		Endif
	Endif

	// Modalidade de cobranca...
	BT6->(MsSeek(	xFilial("BT6")+cCodInt+cCodEmp+cConemp+;
	cVerCon+cSubCon+cVerSub+cCodPla+cCodVer))
	aadd(aRet, BT6->BT6_MODPAG)

	// Pro rata na saida do usuario
	If	BA3->(FieldPos("BA3_RATSAI")) > 0 .and.;
		BT6->(FieldPos("BT6_RATSAI")) > 0
		aadd(aRet, BT6->BT6_RATSAI)
	Endif
	//aRet 
		//[1] Forma de pagamento
		//[2] Rotina
		//[3] Taxa de adesão do produto
		//[4] Modalidade de cobrança
		//[5] Pro rata na saida do usuario
return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETOPC ³ Autor ³ Thiago Ribas  ³ Data ³ 05/04/2016 		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³Função utilizada na consulta padrão do campo BHS_CODPLA		   ³±±
				para retornar os opcionais que foram cadastrados no produto que³±± 
				está vinculado ao subcontrato de onde está sendo chamada está  ³±±
				função             											   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION PLSRETOPC() 

LOCAL lRet 		:= .F.
LOCAL lCadOpPrd := GetNewPar("MV_PLCDPRD", .F.)
LOCAL cCodProd  := oBrwPro:aCols[oBrwPro:OBROWSE:nAt][GdFieldPos("BT6_CODPRO",oBrwPro:aHeader)]

//com o parâmetro MV_PLCDPRD alterado para TRUE, a consulta padrão retorna apenas os opcionais que foram cadastrados no produto que
//está vinculado ao subcontrato de onde está sendo chamada está função.
If lCadOpPrd
	
	BT3->(dbSetOrder(1))
    If BT3->(DBSEEK(XFILIAL("BT3") + M->BQC_CODINT + cCodProd + M->BQC_VERSUB + BI3->BI3_CODIGO + BI3->BI3_VERSAO))
		lRet := .T.
	EndIf 
Else

//Caso o parâmetro esteja com o valor FALSE, o sistema retorna o resultado de acordo com a função abaixo, está função retornará
//os opcionais de acordo com a regra da função sem verificar o vinculo com o produto do subcontrato.
	
	lRet :=	PLSA800Agr()
EndIf

RETURN lRet 

//-----------------------------------------------------------------------------
/*/{Protheus.doc} PLSALERTA 
Faz a separação das críticas e dos alertas. Esta função é utilizada
para exibir os alertas referente as rotinas de atendimento (remote e portal)

@author  PLS TEAM
@version P11
@since    04.04.16
/*/
//-----------------------------------------------------------------------------
Function PLSALERTA(aHisCri,AretCri,aAlerta,aProcAut,aPrcoNeg,lConsPort,aCritMDF,lCritica)
LOCAL aTmpCri     := {} 
LOCAL nI		  := 0
LOCAL nCout		  := 0
LOCAL nCtCri      := 0
LOCAL nScan       := 0
LOCAL lDigOff := .F.

DEFAULT aProcAut  := {} 
DEFAULT aPrcoNeg  := {} 
DEFAULT lCritica  := .F.
DEFAULT lConsPort := .F. 
DEFAULT aCritMDF  := {}

//se for chamado pela tela de consulta do portal do prestador, a tratativa é diferente
//das demais rotinas. Se possuir críticas da mudança de fase da digitação off-line atribuímos essas críticas.
If lConsPort
	if len(aCritMDF) > 0
		aTmpCri := aCritMDF
		lDigOff := .T.
	else
		aTmpCri := IIF( Len(AretCri) >= 4,AretCri[4], {})
	endif
Else 
	aTmpCri := IIF( Len(AretCri) >= 2, AretCri[2], {} )
EndIf 

aHisCri := {}

//Se o procedimento não possui críticas não irá fazer a separação entre alerta e critica.
If ValType(aTmpCri) == "A" .AND. !EMPTY(aTmpCri)
	BCT->( DbSetOrder(1) ) //BCT_FILIAL + BCT_CODOPE + BCT_PROPRI + BCT_CODGLO
	   
	For nI := 1 To LEN(aTmpCri)
	   
		If !EMPTY(aTmpCri[nI,1]) .AND. !EMPTY(aTmpCri[nI,2])
	   
			If BCT->( MsSeek( xFilial("BCT")+PlsIntPad()+aTmpCri[nI,2] )) .OR. BCT->( MsSeek( xFilial("BCT")+PlsIntPad()+aTmpCri[nI,1] )) 
				
				nScan := AsCan(aTmpCri,{|x|  !empty(x[1])  } ,nI + 1) - 1
				nCout := If( nScan <= 0, LEN(aTmpCri), nScan )
				
				If BCT->BCT_ALERTA == "1"				
		   			For nCtCri := nI To nCout		   			
		   				AADD(aAlerta, aTmpCri[nCtCri])
		   			Next
		   			
		   			If lConsPort .and. !lDigOff		   			
		   				AADD(aProcAut, ACLONE(AretCri[6][AsCan(AretCri[6],{|x|  x[1]  ==  aTmpCri[nI][1]} )]))
		   			EndIf 
		   		ElseIf !lDigOff		   			
		   			For nCtCri := nI To nCout		   			
		   				AADD(aHisCri, aTmpCri[nCtCri])
		   			Next
		   			
		   			If lConsPort 
		   				//Correção para evitar que adicione o mesmo procedimento duas vezes no array de não autorizados
		   				cPad := (AretCri[6][AsCan(AretCri[6],{|x|  x[1]  ==  aTmpCri[nI][1]} )])[2]
		   				cPro := (AretCri[6][AsCan(AretCri[6],{|x|  x[1]  ==  aTmpCri[nI][1]} )])[3]
		   				If ( Ascan(aPrcoNeg,{|y| y[2] == cPad .AND. y[3] == cPro } ) == 0 )
		   				AADD(aPrcoNeg, ACLONE(AretCri[6][AsCan(AretCri[6],{|x|  x[1]  ==  aTmpCri[nI][1]} )])) 
		   				EndIf
		   			EndIf
		   			
		   			lCritica := .T.
		   		EndIf
		   		
		   		nI := nCtCri - 1
		    EndIf
	    EndIf
	Next
	
	If !lCritica .and. !lDigOff
		AretCri[1] := .T.
	EndIf
EndIf	

if ValType(aTmpCri) != "A" .AND. lConsPort .OR. EMPTY(aTmpCri) .AND. lConsPort
	
	aHisCri   := AretCri[4] //Critica
	aProcAut  := AretCri[5] //Eventos autorizados
	aPrcoNeg  := AretCri[6] //Eventos nao autorizados
EndIf 

Return 

//-----------------------------------------------------------------------------
/*/{Protheus.doc} PLSEXIBD6 
Verifica se determinado procedimento existe na BD6 levando em consideração o
índice 5 da BD6 mais 

@author  PLS TEAM
@version P11
@since    04.04.16
/*/
//-----------------------------------------------------------------------------
Function PLSEXIBD6(cMatric, dDatPro, cCodTab, cCodPro, cCodRDA, cChvBD6)  

LOCAL lRet := .F.
Local nProc	:= 0
Local aArea	:= BD6->(GetArea())

Default cChvBD6 := ""

//Se a quantidade é maior que um, já dá crítica direto
If BD6->BD6_QTDPRO > 1
	Return .T.
EndIf

BD6->(dbSetOrder(5))
If BD6->(MsSeek(xFilial("BD6") + cMatric + DTOS(dDatPro) + cCodTab + cCodPro))
	
	While ALLTRIM(BD6->(BD6_FILIAL + BD6_OPEUSR + BD6_CODEMP + BD6_MATRIC + BD6_TIPREG + BD6_DIGITO + DTOS(BD6_DATPRO) + BD6_CODPAD + BD6_CODPRO)) ==;
		  ALLTRIM(xFilial("BD6") + cMatric + DTOS(dDatPro) + cCodTab + cCodPro) 
		
		If BD6->BD6_CODRDA == cCodRDA .AND. BD6->BD6_SITUAC == "1" .AND. BD6->BD6_LIBERA == "0" .AND. IIF(EmpTy(cChvBD6), .T., BD6->(BD6_CODOPE + BD6_CODPEG + BD6_CODLDP + BD6_NUMERO) == cChvBD6)
			
			nProc++
			
			if nProc > 1
				lRet := .T.
				EXIT
			EndIf
		EndIf
		
		BD6->(dbSkip())
	EndDo
EndIf

restArea(aArea)

Return lRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSCRIBNF

Exibir críticas no Portal do beneficiário para os procedimentos negados
@author Renan Martins
@since 03/06/2016
@version P12
@obs 
/*/
//-------------------------------------------------------------------
Function PLSCRIBNF (cChave)
LOCAL nRecBD5
LOCAL aCrit 	:= {}
LOCAL aPosic	:= {}
LOCAL cCodPro	:= ""
LOCAL cTipGui	:= ""
LOCAL cAliasC	:= ""
LOCAL cAliOpe	:= ""
LOCAL cAliAno	:= ""
LOCAL cAliMes	:= ""
LOCAL cAliNum	:= ""
LOCAL cAliSeq	:= "_SEQUEN"
LOCAL cAliasGui := ""     
LOCAL cChaveBEG := "" 
LOCAL lParecNeg := .F. 
LOCAL cRecno    := "" 
LOCAL nLenRecno := 0 

aPosic := SEPARA(cChave,"~",.F.)

IF ( aPosic[2] $ ("BE2,B4C") )
	cAliasC := "BEG"
ELSE
	cAliasC := "BEL"
ENDIF

&(cAliasC)->(DbSetOrder(1))
&(cAliasC)->(MsSeek(xFilial(cAliasC) + aPosic[1]))

//Monta parte da chave com os dados da BEG
cChaveBEG := (cAliasC)->&(cAliasC+"_SEQUEN") + AllTrim((cAliasC)->&(cAliasC+"_CODGLO")) 

If aPosic[2] == "BE2"

	cAliasGui := "BEA"
	&(cAliasGui)->(DbSetOrder(1))

ElseIf aPosic[2] == "B4C"

	cAliasGui := "B4A"
	&(cAliasGui)->(DbSetOrder(1))

Else
	cAliasGui := "BE4"
	&(cAliasGui)->(DbSetOrder(2))
EndIf

//faz o seek na tabela onde a guia foi criada para pegar o recno que será usado na B72.
If &(cAliasGui)->(MsSeek(xFilial(cAliasGui) + substr(aPosic[1],1,18))) 
	
	cRecno    := ALLTRIM(STR(&(cAliasGui)->(RECNO())))
	nLenRecno := LEN(cRecno)
	
	//o cRecno deve receber exatamente o tamanho do campo para o localizar o registro da B72.
	cRecno    += Space(TAMSX3("B72_RECMOV")[1] - nLenRecno)
	
	B72->(dbSetOrder(1))
	If B72->(MsSeek(xFilial("B72") + cAliasGui + cRecno + cChaveBEG ))
		
		// se o procedimento foi negado e possui motivo.
		If B72->B72_PARECE == "1" .AND. !EMPTY(B72->B72_MOTIVO)
			
			BCT->(dbSetOrder(1))
			If BCT->(MsSeek(xFilial("BCT") + PlsIntPad() + B72->B72_MOTIVO))
				
				aAdd( aCrit, {{{B72->B72_MOTIVO,BCT->BCT_DESCRI,.T.}}} )
			Else
				aAdd( aCrit, {{{STR0251,STR0252,.F.}}} ) //"ERRO"##"Não foi possível exibir o motivo da negativa, entre em contato com a operadora."
			EndIf
			
			lParecNeg := .T.
		EndIf
	EndIf

EndIf 

//apenas será exibida as críticas do procedimento caso não tenha um parecer.
If !lParecNeg

cAliOpe	:= IIF( (aPosic[2] $ "BE2,B4C"), cAliasC+"_OPEMOV", cAliasC+ "_CODOPE" )
cAliAno	:= IIF( (aPosic[2] $ "BE2,B4C"), cAliasC+"_ANOAUT", cAliasC+"_ANOINT" )
cAliMes	:= IIF( (aPosic[2] $ "BE2,B4C"), cAliasC+"_MESAUT", cAliasC+"_MESINT" )
cAliNum	:= IIF( (aPosic[2] $ "BE2,B4C"), cAliasC+"_NUMAUT", cAliasC+"_NUMINT" )
cAliSeq	:= cAliasC+cAliSeq

While !&(cAliasC)->(EOF()) .AND. (cAliasC)->&(cAliOpe) + (cAliasC)->&(cAliAno) + (cAliasC)->&(cAliMes) + (cAliasC)->&(cAliNum) + (cAliasC)->&(cAliSeq)  == aPosic[1]
		
	IF ( Alltrim((cAliasC)->&(cAliasC+"_CODGLO")) <> "" )
			
		aAdd( aCrit, {PLSRETCRI (AllTrim((cAliasC)->&(cAliasC+"_CODGLO")),,.T.)} )
	ENDIF
	
		&(cAliasC)->(DbSkip())
ENDDO
EndIf
Return aCrit

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSADtAltºAutor  ³Roberto Vanderlei	 º Data ³  02/09/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Data de Alta    		  									  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSADtAlt(lRpc,dDatAlt,cHorAlt, cMotAlt)
	//Se foi cancelada
	If BE4->BE4_SITUAC == '2'
		If lRpc
			cMsg := STR0164//"A Guia selecionada foi cancelada."
			Return {cMsg,"",""}
		Else
			Help("",1,"PLSA092CAN")
			Return
		EndIf
	EndIf
	
	//Se nao foi autorizada
	If BE4->BE4_STATUS == "3" .OR. BE4->BE4_STATUS == "6" 
		If !lRpc
			Aviso( STR0096, STR0100 , {  STR0099  }, 2 ) //"A guia nao foi autorizada."
		Else
			cMsg := STR0100 //"A guia nao foi autorizada."
		EndIf
		Return {cMsg,"",""}
	EndIf

	Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a data de internacao										     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BE4->( RecLock("BE4", .F.) )
			BE4->BE4_DTALTA := dDatAlt
			BE4->BE4_HRALTA := cHorAlt
			BE4->BE4_TIPALT := alltrim(PLSVARVINC('39', nil, cMotAlt) )
		BE4->( MsUnLock() )
	End Transaction
return cMsg
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSRETMAT

Retorna a matricula antiga ou nova do beneficiário
@author Thiago Guilherme
@since 31/01/2017
@version P12
/*/
//-------------------------------------------------------------------
Function PLSMATBEN(cMatric) 

LOCAL lCoMatAnt   := GetNewPar("MV_PLMANT",.F.)

If lCoMatAnt
	
	BA1->(DbSetOrder(2))
	If BA1->(MsSeek(xFilial("BA1") + cMatric))
		
		If !EMPTY(BA1->BA1_MATANT)
			
			BED->(DbSetorder(5))
			If !BED->(MsSeek(xFilial("BED") + BA1->BA1_MATANT))
				cMatric := BA1->BA1_MATANT
			EndIf
		EndIf
	EndIf
EndIf

Return cMatric


//-------------------------------------------------------------------
/*/{Protheus.doc} PLMFEMJOB - PLS MUDA FASE EM JOB

Prepara para Mudar a fase  em segundo plano após a execução de uma guia no portal
Essa opção foi criada para não haver necessidade de um prestador gravar uma autorizão e ter que esperar a mudança de fase
nesse momento
		 
@author  Rogério Tabosa	
@version P12
@since   01/2017
/*/
//-------------------------------------------------------------------

Function PLMFEMJOB(nRecBCL, nRecAliCab, nRecAliPri,nRecBCI,cAliasCab,cAliasPri, aParMF)
LOCAL cEmpPls		:= GetNewPar("MV_EMPRPLS", "99")	// Pega a empresa de trabalho do PLS
LOCAL cFilPls		:= PADR(GetNewPar("MV_FILIPLS", "01"),FWSizeFilial())	// Pega a filial de trabalho do PLS
LOCAL cPathSrv 	:= lower(getMV("MV_RELT"))
Local oServer		:= nil
Local cRpcServer	:= GetNewPar("MV_PLSSRV", "")
Local nRPCPort 	:= GetNewPar("MV_PLSPRT", 0)
Local cRPCEnv 	:= GetNewPar("MV_PLSENV", GetEnvServer())


startJob("PLMFEXJOB",GetEnvServer(),.F.,cEmpPls, cFilPls, nRecBCL, nRecAliCab, nRecAliPri,nRecBCI,cAliasCab,cAliasPri,aParMF)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLMFEXJOB - PLS MUDA FASE EM JOB

Efetivo a execução do JOB após preparar o enviroment

@author  Rogério Tabosa	
@version P12
@since   01/2017
/*/
//-------------------------------------------------------------------
Function PLMFEXJOB(cEmpTrab, cFilTrab,nRecBCL, nRecAliCab, nRecAliPri,nRecBCI,cAliasCab,cAliasPri,aParMF)
//Não consumir licença
lJob := .T.
lWeb := .T.
rpcSetType(3)
RpcSetEnv( cEmpTrab, cEmpTrab,,,'PLS')   


BCL->(DbSetOrder(1))     
BCL->(DbGoTo(nRecBCL))         

BCI->(DbSetOrder(1))     
BCI->(DbGoTo(nRecBCI)) 

&(cAliasCab+"->(DbSetOrder(1))") 
&(cAliasCab+"->(DbGoTo("+Str(nRecAliCab)+"))")   

&(cAliasPri+"->(DbSetOrder(1))") 
&(cAliasPri+"->(DbGoTo("+Str(nRecAliPri)+"))")   
//1
Begin Transaction
PLSXMUDFAS(aParMF[1],aParMF[2],aParMF[3],aParMF[4],aParMF[5],aParMF[6],aParMF[7],aParMF[8],aParMF[9],aParMF[10],aParMF[11],aParMF[12],aParMF[13],aParMF[14],;
			 aParMF[15],aParMF[16],aParMF[17],aParMF[18],aParMF[19],aParMF[20],aParMF[21],aParMF[22],aParMF[23],aParMF[24],aParMF[25],aParMF[26],aParMF[27], aParMF[28],aParMF[29])
End Transaction	
RpcClearEnv()		
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLVALAUDT

Verifica se a guia está em auditoria e altera corretamente o status
se necessário.

@author  Thiago Ribas	
@version P12
@since   02/2017
/*/
//-------------------------------------------------------------------
Function PLVALAUDT(cAlicab, cNumGuia, cStatus,lInterna) 

LOCAL cSQL    	 := ""
LOCAL nAut    	 := 0
LOCAL nNeg       := 0

DEFAULT lInterna := .F.

If cStatus == "6"
	
	If lInterna
		cAlicab := "BE4"
	EndIf
	
	B53->(dbSetOrder(1))
	If !B53->(msSeek(xFilial("B53") + cNumGuia))

		If cAlicab == "BEA"
		
			cSQL := " SELECT BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT GUIA, CASE WHEN BE2_STATUS = '1' THEN '1' ELSE '' END APROVADO, "
			cSQL += " CASE WHEN BE2_STATUS = '0' THEN '1' ELSE '' END NEGADO "
			cSQL += " FROM " + RetSQLName("BEA") + " BEA "
			cSQL += " INNER JOIN " + RetSQLName("BE2") + " BE2 "
			cSQL += " ON BEA_FILIAL = '" + xFilial("BEA") + "' AND BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT = BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT "
			cSQL += " WHERE BEA.D_E_L_E_T_  <>'*' AND BE2.D_E_L_E_T_  <> '*' AND BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT = '" + cNumGuia + "' "
			cSQL += " GROUP BY BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT,BE2_STATUS"
		
		ElseIf cAlicab == "BE4"
		
			cSQL := " SELECT BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT GUIA, CASE WHEN BEJ_STATUS = '1' THEN '1' ELSE '' END APROVADO, "
			cSQL += " CASE WHEN BEJ_STATUS = '0' THEN '1' ELSE '' END NEGADO "
			cSQL += " FROM " + RetSQLName("BE4") + " BE4 "
			cSQL += " INNER JOIN " + RetSQLName("BEJ") + " BEJ "
			cSQL += " ON BE4_FILIAL = '" + xFilial("BE4") + "' AND BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT = BEJ_CODOPE + BEJ_ANOINT + BEJ_MESINT + BEJ_NUMINT "
			cSQL += " WHERE BE4.D_E_L_E_T_  <>'*' AND BEJ.D_E_L_E_T_  <> '*' AND BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT = '" + cNumGuia + "' "
			cSQL += " GROUP BY BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT,BEJ_STATUS"
		
		ElseIf cAlicab == "B4A"
		
			cSQL := " SELECT B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT GUIA, CASE WHEN B4C_STATUS = '1' THEN '1' ELSE '' END APROVADO, "
			cSQL += " CASE WHEN B4C_STATUS = '0' THEN '1' ELSE '' END NEGADO "
			cSQL += " FROM " + RetSQLName("B4A") + " B4A "
			cSQL += " INNER JOIN " + RetSQLName("B4C") + " B4C "
			cSQL += " ON B4A_FILIAL = '" + xFilial("B4A") + "' AND B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT = B4C_OPEMOV + B4C_ANOAUT + B4C_MESAUT + B4C_NUMAUT "
			cSQL += " WHERE B4A.D_E_L_E_T_  <> '*' AND B4C.D_E_L_E_T_  <> '*' AND B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT = '" + cNumGuia + "' "
			cSQL += " GROUP BY B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT,B4C_STATUS"
		EndIf
		
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRB",.F.,.T.)
		
		While !Trb->(EOF())
		
			If TRB->APROVADO == "1"
		
				nAut++
			ElseIf TRB->NEGADO == "1"
		
				nNeg++	
			EndIf
			
			TRB->(dbSkip())
		EndDo
		
		Trb->(DbCloseArea())
		
		&(cAlicab+"->(RecLock('"+cAlicab+"',.F.))")
		
			If nAut > 0 .and. nNeg == 0
		
				&(cAlicab+"->"+cAlicab+"_STATUS") := "1"
				&(cAlicab+"->"+cAlicab+"_AUDITO") := "0"
				
				If cAlicab == "BEA"
					&(cAlicab+"->"+cAlicab+"_STALIB") := "1"
				EndIf

			ElseIf nAut > 0 .ANd. nNeg > 0
				
				&(cAlicab+"->"+cAlicab+"_STATUS") := "2"
				&(cAlicab+"->"+cAlicab+"_AUDITO") := "0"
								
				If cAlicab == "BEA"
					&(cAlicab+"->"+cAlicab+"_STALIB") := "1"
				EndIf

			ElseIf nAut == 0 .ANd. nNeg > 0
				
				&(cAlicab+"->"+cAlicab+"_STATUS") := "3"
				&(cAlicab+"->"+cAlicab+"_AUDITO") := "0"
								
				If cAlicab == "BEA"
					&(cAlicab+"->"+cAlicab+"_STALIB") := "2"
				EndIf

			EndIf
		
		&(cAlicab+"->(MsUnlock())")
	EndIf
EndIf
Return 

