#include "gavm026.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM026   ºAutor  ³Alexandre B. Silva  º Data ³  07/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de transferência de apontamentos.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                             
Function GAVM026

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aArea			:= GetArea()
Local cPerg	 		:= 'GVM26A' // Pergunta padrão (SX1).

// Variável para armazenar valor da marca do markbrowse
Local cMarca		:= ""
Local aCabecBrw		:= {}

Private cCadastro := STR0001 //"Transferência de Apontamentos"

Private aRotina 	:= MenuDef()

// Variáveis para armazenar o alias da tabela que está sendo transferida e os recnos dos apontamentos selecionados
Private cAlias		:= ""
Private cAliasOri	:= "FSL"
Private aRecApon	:= {}
// Arquivos temporarios
Private cArqTmp		:= ""
Private cIndTmp		:= ""

// Privates para controle de contabilização on-line
Private lOnLineLC	:= .F.
Private lAglutLC	:= .F.
Private lMostraLC	:= .F.

Private oMarkApo 

//Carrega os valores das variaveis de contabilizacao on-line, conforme pergunta GVM26C
GVM26PergCtb()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! AmIIn(65)
	Return .F.
EndIf

// Chama funcao de parametros e montagem do arquivo de trabalho	
MsAguarde( { || cAlias := MontaTrb(cPerg,aCabecBrw) } , STR0006	)  // Executa filtro //"Aguarde. Filtrando registros."

If !Empty(cAlias) // Teve retorno

	cMarca := GetMark(,cAlias,cAliasOri+"_OK") // Recebe marca para utilização no borwse

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Habilita tecla F12 para contabilizacao, e valida os parametros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey( VK_F12, { || GVM26PergCtb( .T. ) } )
	
	MarkBrow(cAlias,cAliasOri+"_OK",,aCabecBrw,,cMarca,"GVM026MAll()",,,,"GVM026Mark()",{ | _oM | oMarkApo := GetMarkBrow() })
	
	(cAlias)->(DbCloseArea())

	If File(cIndTmp+OrdBagExt())
		FErase(cIndTmp+OrdBagExt())
	EndIf

	If File(cArqTmp+".DBF")
		FErase(cArqTmp+".DBF")
	EndIf
	
EndIf

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM026MAll  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 07/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, de todos os registros do Browse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026MAll()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM026MAll()

Local aArea	:= (cAlias)->(GetArea())

(cAlias)->(DbGoTop())

While !(cAlias)->(Eof())
	
	GVM026Mark()
	
	(cAlias)->(DbSkip())
	
Enddo

RestArea(aArea)

MarkBRefresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM026Mark  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 07/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, do registro atual do Browse          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026Mark()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM026                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM026Mark()

Local cMarca 	:= ThisMark()
Local nPosRec	:= 0
Local nTamOK	:= TamSX3(cAliasOri+"_OK")[1]

(cAlias)->(RecLock(cAlias,.F.))

If (cAlias)->&(cAliasOri+"_OK") == cMarca
	
	(cAlias)->&(cAliasOri+"_OK") := Space(nTamOK)
	
	nPosRec := aScan(aRecApon,(cAlias)->NUMREC )
	aDel(aRecApon,nPosRec)
	aSize(aRecApon,Len(aRecApon)-1)
	
Else
	
	(cAlias)->&(cAliasOri+"_OK") := cMarca
	
	aAdd(aRecApon,(cAlias)->NUMREC)
	
EndIf
	
(cAlias)->(MsUnlock())
	
MarkBRefresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM026Pesq | Autor ³ Alexandre B. Silva  ³ Data ³07/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa apontamentos                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026Pesq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Function GVM026Pesq( cAlias, nReg, nOpc)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM026Vis   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 07/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualização de apontamento(axvisual)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026Vis()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM026                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Function GVM026Vis(cAlias,nReg,nOpc)

(cAliasOri)->(DbGoTo((cAlias)->NUMREC))

AxVisual(cAliasOri,(cAlias)->NUMREC,nOpc)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM026Filt | Autor ³ Alexandre B. silva  ³ Data ³07/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro de registros                                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026Filt()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM026Filt(cAlias,nReg,nOpc)

Local cMarca 	:= ThisMark()

Static cFilNovo := ""

EndFilBrw(cAlias,aIndApon)	
cFilNovo := BuildExpr(cAlias,NIL,cFilNovo,.F.)
cFiltro := If(!Empty(cFilNovo),cFilNovo,".T.")

MsAguarde({ || Eval(bFiltro) },STR0006)  //"Aguarde. Filtrando registros."
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM026Tran | Autor ³ Alexandre B. silva  ³ Data ³07/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transferencia de apontamentos                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026Tran()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM026Tran(cAlias,nReg,nOpc)

Local cPerg		:= "GVM26B" // Grupo de perguntas do SX1
Local oProcess 				// Objeto do processo de transferência
Local cContrato := ''

If Len(aRecApon) > 0 // Existem apontamentos selecionados

	If Pergunte(cPerg,.T.)
	
		cContrato := GVM026Cont(mv_par01)
		
		If cContrato != Nil

			Processa({|lEnd| GVM026XTrf(mv_par01,mv_par02,aRecApon,nOpc,cContrato) }, ;
									STR0007, STR0008) //"Aguarde..."###"Transferindo apontamentos..."
			
			oMarkApo:oWnd:oParent:End()
			
		EndIf

	EndIf
	
Else

	MsgStop(STR0009) //"Não existem apontamentos selecionados para a transferência."

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM026XTrf | Autor ³ Alexandre B. silva  ³ Data ³07/04/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transferencia de apontamentos (processamento interno)      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026XTrf()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM026XTrf(cAssunto,nTpFalha,aRecApon,nOpc,cContrato)

Local nLoop			:= 0 					// Variavel de laco
Local nLenRec		:= Len(aRecApon)	// Quantidade de apontamentos a serem transferidos
Local aErros		:= {} 				// Array de erros
Local aRecTran		:= {} 				// Array com os Recnos que serão efetivamente transferidos.
Local aRetAux		:= {} 				// Array auxiliar para armazenar dados de validações
Local nRecnoFSB		:= 0
Local nRecnoFSC		:= 0
Local aDescErros	:= {	STR0010,; 	//"Assunto somente aceita despesas na data"
								STR0011,; 	//"Assunto não aceita apontamentos na data"
								STR0012,; 	//"Assunto não é válido (não cadastrado)"
								STR0013,; 	//"Problemas com a valorização do apontamento"
								STR0014,; 	//"Contrato não cadastrado ou fora da vigência"
								STR0015,; 	//"Cotação de moeda não cadastrada na data"
								STR0016} 	//"Moeda com valor nulo na data"
Local aValor		:= {} 				// Array de valorizacao de apontamentos

//Variaveis para contabilizacao
Local nHdlPrv		:= 0					// Handle para o arquivo
Local cLoteTrf		:= ""					// Numero do Lote para contabilizacao
Local cArqFat		:= ""					// Nome do arquivo a ser criado
Local nTotalCTB		:= 0.00				// Acumulador, com o valor total a ser contabilizado
Local aFlagCTB		:= {}					// Parametro a ser enviado para a funcao GVM002LC e cA100Incl
Local lUsaFlag 		:= GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil
Local cStatus1		:= GetMv("MV_GAVAPTR",,"13") 
Local cStatus2		:= GetMv("MV_GAVAPTF",,"136") 
//Parametros criado devido a solicitacao de melhoria da Demarest, para permitir que aponte 
//despesas conforme status dos Assuntos informados no Parametro MV_GAVAPTR. (Default = 1-Normal/3-Despesa)
//O parametro MV_GAVAPTF tem a mesma finalidade do MV_GAVAPTF, mas ele tambem verificar assuntos c/ o mesmo codigo

FTJ->(DbOrderNickName("FTJ_CODIGO"))

ProcRegua(nLenRec)

For nLoop := 1 To nLenRec

	IncProc(STR0017) 						//"Validando dados de destino."
	
	(cAliasOri)->(DbGoTo(aRecApon[nLoop]))
	
	// Verifica validade do assunto

	If Empty(cContrato) // Vai trabalhar nas regras padrao do sistema
	
		nRecnoFSB := GavRecAssu(cAssunto,(cAliasOri)->&(cAliasOri+"_DATA"))[1]
		
	Else // Usuario selecionou contrato de destino
	
		FSB->(DbOrderNickName('FSB_CONTRA'))

		If FSB->(DbSeek(xFilial('FSB')+Padr(cContrato,TamSX3('FSB_CONTRA')[1])+cAssunto))

			nRecnoFSB := FSB->(Recno())
			
		EndIf
		
	EndIf
	
	If nRecnoFSB == 0
	
		aAdd(aErros,cAssunto+STR0018)	//" - Assunto inválido para a data"
		
	Else

		FSB->(DbGoTo(nRecnoFSB))
		
		// Verifica permissões do assunto/timekeeper
		
		If GavPermApt((cAliasOri)->&(cAliasOri+"_TIMEK"),FSB->FSB_CONTRA,FSB->FSB_CODIGO,;
							(cAliasOri)->&(cAliasOri+"_DATA"),If(cAliasOri=="FSL","1","2"),.F.)
							
			If cAliasOri == "FSL" // Honorários, utiliza a função genérica de verificação
			
				aRetAux := GavVerApon(FSB->FSB_CONTRA,FSB->FSB_CODIGO,;
												FSL->FSL_DATA,FSL->FSL_TIMEK,Nil,Empty(cContrato))
												
				If !Empty(aRetAux)
				
					aAdd(aErros,aRetAux[1] + " - " + aRetAux[2] + " - " + aDescErros[aRetAux[3]])
					
				Else
				  
					FSB->(DbGoTo(nRecnoFSB))
					aAdd(aRecTran,{FSL->(Recno()),FSB->(Recno())})
					
				EndIf // !Empty(aRetAux)
			
			Else // Despesas
			
				//If GavStatAss(FSB->FSB_CONTRA,FSB->FSB_CODIGO,FSI->FSI_DATA)[1] $ If(Empty(cContrato),"1|3","1|3|6")
				If GavStatAss(FSB->FSB_CONTRA,FSB->FSB_CODIGO,FSI->FSI_DATA)[1] $ If(Empty(cContrato),cStatus1,cStatus2)
					//Retorna o contrato valido na vigencia
					nRecnoFSC := GavContrato( FSB->FSB_CONTRA , FSI->FSI_DATA )
					
					If nRecnoFSC == 0
				
						aAdd(aErros,FSB->FSB_CONTRA + ' - ' + FSB->FSB_CODIGO + ' - ';
										 +STR0019) //"Data do apontamento fora da vigência do contrato."
				
					Else                   
					
						FSC->( DbGoto( nRecnoFSC ) )
					
						If FSC->FSC_MOEDA != "1"
					
							If !SM2->(DbSeek(FSI->FSI_DATA))
					
								aAdd(aErros,FSB->FSB_CONTRA + ' - ' + FSB->FSB_CODIGO + ' - ';
												 + STR0020) //"Cotacao da Moeda não cadastrada para esta data"
					
							ElseIf SM2->&("M2_MOEDA"+FSC->FSC_MOEDA) == 0 // Moeda com valor nulo
					
								aAdd(aErros,FSB->FSB_CONTRA + ' - ' + FSB->FSB_CODIGO + ' - ';
												 + STR0021) //"Cotacao da Moeda está nula para esta data"
												 
							Else
							
								aAdd(aRecTran,{FSI->(Recno()),FSB->(Recno())})
					
							EndIf
							
						Else
						
							aAdd(aRecTran,{FSI->(Recno()),FSB->(Recno())})
							
						EndIf
							
					EndIf // nRecnoFSC == 0

				Else
				
					aAdd(aErros,FSB->FSB_CONTRA + " - " + FSB->FSB_CODIGO + " - " + aDescErros[2] )
				

				EndIf // GavStatAss
			
			
			EndIf // cAliasOri == "FSL"

		Else
		
			aAdd(aErros,(cAliasOri)->&(cAliasOri+"_TIMEK") + STR0022) //" - Timekeeper não possui permissão para apontamentos neste assunto."
		
		EndIf // GavPermApt
		
	EndIf // nRecnoFSB == 0

Next nLoop

If (Len(aErros)==0) .or. (Len(aRecTran)!=0 .and. nTpFalha == 2)

	ProcRegua(Len(aRecTran))
	
	Begin Transaction
	
		If (nHdlPrv := HeadProva(cLoteTrf,"GAVM026",Subs(cUsuario,7,6),@cArqFat)) <= 0

			HELP(" ",1,"HDLNAOGERA")

		Else

         //Lancamento Padrao - Honorarios
			cLoteTrf := "008820" //If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

			For nLoop := 1 to Len(aRecTran)
			
				IncProc(STR0008) //"Transferindo apontamentos..."
				
				FSB->(DbGoTo(aRecTran[nLoop][2]))
				(cAliasOri)->(DbGoTo(aRecTran[nLoop][1]))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Contabilizacao On Line ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lOnLineLC

					nTotalCTB += NoRound( GVM026LC( cAliasOri, &(cAliasOri)->( RecNo() ) , 1,  nHdlPrv, cLoteTrf, "GAVM026",lUsaFlag,aFlagCTB) , 2 )
		
				EndIf
				
				(cAliasOri)->(RecLock(cAliasOri,.F.))
				
				(cAliasOri)->&(cAliasOri+"_CONTRA")	:= FSB->FSB_CONTRA
				(cAliasOri)->&(cAliasOri+"_ASSUNT")	:= FSB->FSB_CODIGO
				(cAliasOri)->&(cAliasOri+"_CODCLI")	:= FSB->FSB_CODCLI
				(cAliasOri)->&(cAliasOri+"_LOJA")		:= FSB->FSB_LOJA
				
				// Tratamento de revalorização
				If cAliasOri == "FSL" // Honorarios
	
					FSB->(DbGoTo(GavRecAssu(FSL->FSL_ASSUNT,FSL->FSL_DATA)[1]))
		
					FSA->(DbOrderNickName("FSA_CODIGO"))
					FSA->(DbSeek(xFilial("FSA")+FSL->FSL_TIMEK))
		
					aValor := GavCTabHon(FSL->FSL_ASSUNT, FSL->FSL_DATA, FSL->FSL_TIMEK, ;
												FSA->FSA_LOCAL, FSL->FSL_AREAPR, FSA->FSA_CLASSE,, FSL->FSL_DATA)
	
					FSL->FSL_VLRUNI := aValor[1]
					FSL->FSL_VLUREA := aValor[3]
					FSL->FSL_MOEDA  := aValor[4]
					FSL->FSL_DTREVA := FSL->FSL_DATA
	
				Else // Despesas
	
					FTJ->(DbSeek(xFilial("FTJ")+FSI->FSI_CODDOC))
			
					aValor	:= GavVluDesp(	FSI->FSI_ASSUNT,FSI->FSI_TIPOD,;
													FSI->FSI_VLRORI,FSI->FSI_DATA,;
													FSI->FSI_CONTRA,FTJ->FTJ_MOEDA,,FTJ->FTJ_TIPDOC)
			
					FSI->FSI_QUANT	 := aValor[1]
					FSI->FSI_SALDO	 := FSI->FSI_QUANT
					FSI->FSI_VLRUNI := aValor[2]
					FSI->FSI_VLUREA := aValor[3]
					FSI->FSI_MOEDA  := aValor[4]	

				EndIf
			
				(cAliasOri)->(MsUnlock())
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Contabilizacao On Line ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lOnLineLC
					
					nTotalCTB += NoRound( GVM026LC( cAliasOri, &(cAliasOri)->( RecNo() ) , 2,  nHdlPrv, cLoteTrf, "GAVM026",lUsaFlag,aFlagCTB) , 2 )
		
				EndIf
			
			Next nLoop
			
			If nTotalCTB > 0 .And. lOnLineLC
	
				RodaProva(nHdlPrv,nTotalCTB)
				cA100Incl(cArqFat,nHdlPrv,nOpc,cLoteTrf,lMostraLC,lAglutLC,,,,aFlagCTB)
				nTotalCTB := 0
				
			EndIf
			
		EndIf // headprova
		
	End Transaction

EndIf

If Len(aErros) > 0

	BMKLogErr(aErros, .T.)
	
Else

	Aviso( STR0023 , STR0024 , { "OK"  } ) //"Sucesso"###"Todos os apontamentos foram transferidos"
	
EndIf
/*
aEval(aRecApon,{ | _nRec |	(cAliasOri)->(DbGoTo(_nRec)), ;
									(cAliasOri)->(RecLock(cAliasOri,.F.)),;
									(cAliasOri)->&(cAliasOri+"_OK") := "",;
									(cAliasOri)->(MsUnlock()) } )
									*/
aRecApon := {}

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM26PergCtbº Autor ³Ronald Piscioneri   º Data ³ 12/11/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Atribui valores as variaveis de contabilizacao, atraves da    º±±
±±º          ³funcao Pergunte(). Este tratamento e' necessario caso o usua- º±±
±±º          ³rio seta as perguntas da opcao "Transferir" e clique em cance-º±±
±±º          ³lar, deixando os parametros em memoria.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAV - Gestao Advocaticia                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM26PergCtb(lMostraPerg)

Local xMvPar01		:=	MV_PAR01		// Guarda valor do parametro 1 que esta' na memoria, a ser restaurado ao fim desta funcao
Local xMvPar02		:=	MV_PAR02		// Guarda valor do parametro 2 que esta' na memoria, a ser restaurado ao fim desta funcao
Local xMvPar03 		:=	MV_PAR03		// Guarda valor do parametro 3 que esta' na memoria, a ser restaurado ao fim desta funcao

Default lMostraPerg	:=	.F.			// Mostra a tela do Pergunte ?

//Cadastra as perguntas
PutSx1("GVM26C    ","01","Lanc. Contab. On-Line ?"	,"","","mv_ch1" ,"N",01,0,0,"C","",""   	,"","","MV_PAR01"	,"Sim","","","","Não","" ,"","","","","","","","","","")
PutSx1("GVM26C    ","02","Aglut. Lancamentos ?"		,"","","mv_ch2" ,"N",01,0,0,"C","",""   	,"","","MV_PAR02"	,"Sim","","","","Não","" ,"","","","","","","","","","")
PutSx1("GVM26C    ","03","Mostra Lanc. Contabil ?"	,"","","mv_ch3" ,"N",01,0,0,"C","",""   	,"","","MV_PAR03"	,"Sim","","","","Não","" ,"","","","","","","","","","")

Pergunte("GVM26C    ", lMostraPerg )

//Atribui valores 'as variaveis de contabilizacao

If MV_PAR01 == 1			//"Lanc.Contab. On-Line ?"	- 1=Sim / 2=Nao
	
	If  __TTSInUse

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		HELP(" ",1,"460TTSLANC")

		lOnLineLC	:= .F.
		lAglutLC	:= .F.
		lMostraLC	:= .F.
   
	Else

		lOnLineLC	:= .T.				//"Lanc.Contab. On-Line ?"	- 1=Sim (.T.)
		lAglutLC	:= MV_PAR02 == 1	//"Aglut. Lancamentos ?"	- 1=Sim (.T.) / 2=Nao (.F.)
		lMostraLC	:= MV_PAR03 == 1	//"Mostra Lanc. Contabil ?"	- 1=Sim (.T.) / 2=Nao (.F.)
		
	EndIf
		
Else

	lOnLineLC	:= .F.
	lAglutLC		:= .F.
	lMostraLC	:= .F.
	
Endif

//Restaura os parametros que estavam na memoria
MV_PAR01:= xMvPar01		// Restaura valor do parametro 1
MV_PAR02 := xMvPar02	// Restaura valor do parametro 2
MV_PAR03 := xMvPar03 	// Restaura valor do parametro 3

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM026LC   | Autor ³ Alexandre B. Silva  ³ Data ³18/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para Lancamentos contabeis.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM026LC(cAliasOri,nRec, nTpOper, nHdlPrv, cLoteFat,cRotina, lUsaFlag, aFlagCTB, dDtLanc)

Local aArea := BMKArea("FSI","FSL")

// Controle de lancamentos contabeis
Local lLancPad81	:= VerPadrao("981") // Inclusao por itens (FSI)
Local lLancPad85	:= VerPadrao("985") // Estorno por itens (FSI)
Local lLancPad90	:= VerPadrao("990") // Inclusao por itens (FSL)
Local lLancPad92	:= VerPadrao("992") // Estorno por itens (FSL)

Local nTotalLC		:= 0.00

DEFAULT lUsaFlag	:= .F.
DEFAULT aFlagCTB	:= {}
DEFAULT dDtLanc		:= dDataBase

(cAliasOri)->(DbGoTo(nRec))

If nTpOper == 2 // Inclusao ou alteração

	If lLancPad81 .and. cAliasOri == "FSI"
	
		nTotalLC += DetProva(nHdlPrv,"981",cRotina,cLoteFat)
		
	ElseIf lLancPad90 .and. cAliasOri == "FSL"
	
		nTotalLC += DetProva(nHdlPrv,"990",cRotina,cLoteFat)

	EndIf
	
	If lUsaFlag

		If lLancPad81 .And. cAliasOri == "FSI"

			aAdd(aFlagCTB,{"FSI_DTLANC",dDtLanc,"FSI",FSI->(Recno()),0,0,0})
			
		ElseIf lLancPad90 .And. cAliasOri == "FSL"

			aAdd(aFlagCTB,{"FSL_DTLANC",dDtLanc,"FSL",FSL->(Recno()),0,0,0})
			
		EndIf

	Else

		If lLancPad81 .And. cAliasOri == "FSI"

			FSI->(RecLock("FSI",.F.))
			FSI->FSI_DTLANC := dDtLanc
			FSI->(MsUnlock())
			
		ElseIf lLancPad90 .And. cAliasOri == "FSL"
		
			FSL->(RecLock("FSL",.F.))
			FSL->FSL_DTLANC := dDtLanc
			FSL->(MsUnlock())
									
		EndIf

	EndIf

Else 

	If lLancPad85 .and. cAliasOri == "FSI"
	
		nTotalLC += DetProva(nHdlPrv,"985",cRotina,cLoteFat)
		
	ElseIf lLancPad92 .and. cAliasOri == "FSL"
	
		nTotalLC += DetProva(nHdlPrv,"992",cRotina,cLoteFat)

	EndIf
	
	If lUsaFlag

		If lLancPad85 .And. cAliasOri == "FSI"

			aAdd(aFlagCTB,{"FSI_DTLANC",ctod(" "),"FSI",FSI->(Recno()),0,0,0})
			
		ElseIf lLancPad92 .And. cAliasOri == "FSL"

			aAdd(aFlagCTB,{"FSL_DTLANC",ctod(" "),"FSL",FSL->(Recno()),0,0,0})
			
		EndIf

	Else

		If lLancPad85 .And. cAliasOri == "FSI"

			FSI->(RecLock("FSI",.F.))
			FSI->FSI_DTLANC := ctod(" ")
			FSI->(MsUnlock())
			
		ElseIf lLancPad92 .And. cAliasOri == "FSL"
		
			FSL->(RecLock("FSL",.F.))
			FSL->FSL_DTLANC := ctod(" ")
			FSL->(MsUnlock())
									
		EndIf

	EndIf
	
EndIf 

BMKArea(aArea)

Return nTotalLC

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaTrb   | Autor ³ Alexandre B. Silva  ³ Data ³16/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para montagem do arquivo temporario de markbrowse   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Privates da rotina chamadora: cAlias, cAliasOri, cArqTmp, aStruTmp, cIndTmp
/*/
Static Function MontaTrb(cPerg,aCabecBrw)

//Query para selecao e criacao do arquivo temporario
Local cQuery		:= ""
Local cAliasQry		:= ""
Local aStruTmp		:= {}

// Variáveis de seleção de área e de filtros, com inicializadores default
Local cCliDe		:= Space(TamSX3("A1_COD")[1])
Local cLojaDe		:= Space(TamSX3("A1_LOJA")[1])
Local cCliAte		:= Replicate("z",TamSX3("A1_COD")[1])
Local cLojaAte		:= Replicate("z",TamSX3("A1_LOJA")[1])
Local cContraDe		:= Space(TamSX3("FSC_CODIGO")[1])
Local cContraAte	:= Replicate("z",TamSX3("FSC_CODIGO")[1])
Local cAssuntoDe	:= Space(TamSX3("FSB_CODIGO")[1])
Local cAssuntoAte	:= Replicate("z",TamSX3("FSB_CODIGO")[1])
Local dDataDe		:= ctod(" ")
Local dDataAte		:= dDataBase

Local nLoop			:= 0
Local nNumCampo		:= 0

If Pergunte(cPerg,.T.)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis utilizadas para parametros                                           ³
  ³ mv_par01        //  Honorários / Despesas                                      ³
  ³ mv_par02        //  Cliente de                                                 ³
  ³ mv_par03        //  Loja de                                                    ³
  ³ mv_par04        //  Cliente ate                                                ³
  ³ mv_par05        //  Loja ate                                                   ³
  ³ mv_par06        //  Contrato de                                                ³
  ³ mv_par07        //  Contrato ate                                               ³
  ³ mv_par08        //  Assunto de                                                 ³
  ³ mv_par09        //  Assunto ate                                                ³
  ³ mv_par10        //  Data de                                                    ³
  ³ mv_par11        //  Data Até                                                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

	cAliasOri := If(mv_par01==1,"FSL","FSI")
	cCliDe		:= mv_par02
	cLojaDe		:= mv_par03
	cCliAte		:= mv_par04
	cLojaAte	:= mv_par05
	cContraDe	:= mv_par06
	cContraAte	:= mv_par07
	cAssuntoDe	:= mv_par08
	cAssuntoAte	:= mv_par09
	dDataDe		:= mv_par10
	dDataAte	:= mv_par11

	cAlias := "TRBAPO"
	
	aStruTmp := (cAliasOri)->(DbStruct())
	aAdd(aStruTmp,	{ "NUMREC", "N", 12, 0} )

	// Monta query
	cQuery := "Select * "
	cQuery += "  From " + RetSqlName(cAliasOri) + " " + cAliasOri + " "
	cQuery += " Where " + cAliasOri + "_FILIAL = '" + xFilial(cAliasOri) + "' "
	cQuery += "   And " + cAliasOri + "_CODCLI Between '" + cCliDe + "' And '" + cCliAte + "' "
	cQuery += "   And " + cAliasOri + "_LOJA Between '" + cLojaDe + "' And '" + cLojaAte + "' "
	cQuery += "   And " + cAliasOri + "_CONTRA Between '" + cContraDe + "' And '" + cContraAte + "' "
	cQuery += "   And " + cAliasOri + "_ASSUNT Between '" + cAssuntoDe + "' And '" + cAssuntoAte + "' "
	cQuery += "   And " + cAliasOri + "_DATA Between '" + Dtos(dDataDe) + "' And '" + Dtos(dDataAte) + "' "
	cQuery += "   And " + cAliasOri + "_IDPFAT = ' ' "
	cQuery += "   And " + cAliasOri + "_APPRIM != '1' "
	cQuery += "   And D_E_L_E_T_ = ' ' "

	cAliasQry := GetNextAlias()
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAliasQry) > 0
		(cAliasQry)->(DbCloseArea())
	EndIf
	
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

	aEval(aStruTmp,{ | _Stru | If(_Stru[2] != "C",TcSetField(cAliasQry,_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	TcSetField(cAliasQry,"R_E_C_N_O_","N",12,0)
	
	// Inicializa array de cabecalho
	aCabecBrw := {{ cAliasOri + "_OK", "", "","" }}

	// Cria Estrutura para a exibicao do markbrowse
	SX3->(DbSetOrder(1))
	SX3->(DbSeek(cAliasOri))
	SX3->(DbEval( { || If((aScan(aStruTmp,{ | _aStru | AllTrim(_aStru[1])==AllTrim(SX3->X3_CAMPO) } ) > 0) ;
													.And. SX3->(X3uso(SX3->X3_USADO)) .And. ;
													cNivel >= SX3->X3_NIVEL .And. SX3->X3_BROWSE == "S" ;
													.And. SX3->X3_CONTEXT != "V",;
								aAdd(aCabecBrw,{  SX3->X3_CAMPO,"", SX3->(X3Titulo()), SX3->X3_PICTURE } ),;
								Nil) },;
						Nil, { || SX3->X3_ARQUIVO == cAliasOri }, Nil, Nil, .T. ))
								
	// Cria arquivo temporário para markbrowse
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	cArqTmp := CriaTrab(aStruTmp,.T.)
	DbUseArea(.T.,,cArqTmp,cAlias)
	cIndTmp := CriaTrab(Nil,.F.)
	IndRegua(cAlias,cIndTmp,"Dtos("+cAliasOri+"_DATA)",,.T.,STR0025) // "Gerando arquivo temporário"
	
	nNumCampo := Len(aStruTmp)-1 // Exclui o campo NUMREC

	(cAliasQry)->(DbGoTop())
	While !(cAliasQry)->(Eof())
	
		(cAlias)->(RecLock(cAlias,.T.))
		
		For nLoop := 1 To nNumCampo
		
			(cAlias)->(FieldPut(nLoop,(cAliasQry)->&(aStruTmp[nLoop][1])))
					
		Next nLoop

		(cAlias)->&(cAliasOri+"_OK") := " "
		(cAlias)->NUMREC := (cAliasQry)->R_E_C_N_O_

		(cAlias)->(MsUnlock())

		(cAliasQry)->(DbSkip())
		
	EndDo
	
	(cAliasQry)->(DbCloseArea())

	DBSelectArea(cAlias)
	(cAlias)->(DbGoTop())

EndIf

Return cAlias

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM026Cont | Autor ³ Alexandre B. Silva  ³ Data ³20/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se existe mais de um assunto com o mesmo codigo.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM026Cont(cAssunto)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM026                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Function GVM026Cont( cAssunto )

Local cQuery	:= ""
Local aContrato	:= {}
Local cAliasQry	:= GetNextAlias()
Local aArea		:= GetArea()
Local aAreaAux	:= {}
Local cRet		:= ""
                                   
Local oOk      	:= LoadBitmap( GetResources(), "CHECKED" )  	//Bitmap "Marcado", se lMark == .T.
Local oNo      	:= LoadBitmap( GetResources(), "UNCHECKED" )	//Bitmap "Nao Marcado", se lMark == .F.
Local oDlg																		//Objeto tela principal
Local oLbx																		//Objeto listbox
Local cLbxHdr  	:= ""															//Header da Listbox
Local nOpt		:= 0 // Retorno do dialog
Local bClkLbx	:= { || aEval(aContrato,{ | _aC, _nI | aContrato[_nI][1] := .F. } ),;
								aContrato[oLbx:nAt][1] := .T., oLbx:Refresh() }

//Selecao de assuntos com o mesmo codigo
cQuery := "Select FSB.FSB_CONTRA, FSC.FSC_DESCRI, FSB.FSB_CODIGO, FSB.FSB_STATUS "
cQuery += "  From " + RetSqlName('FSB') + " FSB "
cQuery += " Inner Join " + RetSqlName('FSC') + " FSC "
cQuery += "         On FSB.FSB_CONTRA = FSC.FSC_CODIGO "
cQuery += "        And FSC.FSC_FILIAL = '" + xFilial("FSC") + "' "
cQuery += "        And FSC.D_E_L_E_T_ = ' ' "
cQuery += " Where FSB.FSB_FILIAL = '" + xFilial('FSB') + "' "
cQuery += "   And FSB.FSB_CODIGO = '" + cAssunto + "' "
cQuery += "   And FSB.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

aAreaAux := GetArea()

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

// Gera array para verificacao
(cAliasQry)->(DbEval( { || aAdd(aContrato,{ .F.,(cAliasQry)->FSB_CONTRA, (cAliasQry)->FSC_DESCRI,(cAliasQry)->FSB_CODIGO, AvCombo("FSB_STATUS",(cAliasQry)->FSB_STATUS ) } ) } ))

(cAliasQry)->(DbCloseArea())

RestArea(aAreaAux)

If Len(aContrato) > 1 // Tem mais de um assunto com o mesmo codigo

	aAdd(aContrato,{ .T., " ", STR0026,"","" } ) // "DEFINIDO PELAS REGRAS DO SISTEMA"

	Define msDialog oDlg Title STR0027 From 0,0 To 275,580 Pixel //275,550 // "Seleção de Contrato"
   
	@ 05,05 ListBox oLbx Var cLbxHdr Fields HEADER " ", STR0028 , STR0029 ,STR0030,STR0031 ; // "Contrato"##"Descrição"##"Cód. Assunto"##"Situação"
	Size 250,135 Of oDlg Pixel On dblClick Eval(bClkLbx) ColSizes 6,20,60 //250,095
	
	oLbx:SetArray( aContrato )
	oLbx:bLine := {|| {If(	aContrato[oLbx:nAt,01],oOk,oNo),;	//	lMark
   	                 		aContrato[oLbx:nAt,02],;					//	"Codigo"
   	                 		aContrato[oLbx:nAt,03],;					//	"Descricao"   	                 		
      	              		aContrato[oLbx:nAt,04],;					//	"Cód. Assunto"
      	              		aContrato[oLbx:nAt,05] } }					//	"Situaçaõ do Assunto"      	              		
      	              		
	AlignObject(oDlg,{oLbx},1,1,{100})

	Activate msDialog oDlg ON INIT EnchoiceBar(oDlg,{|| nOpt := 1,oDlg:End()},{|| nOpt := 0,oDlg:End()}) Center

	If nOpt == 1 // Confirmou
	
		aEval(aContrato,{ | _aCont | If(_aCont[1],cRet := _aCont[2],Nil) } )

	Else
	
		cRet := Nil

	EndIf

EndIf                                           	

RestArea(aArea)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := { 	{ STR0003, "GVM026Vis",		0,	2,	0 },;		//"Visualizar"  
					{ STR0005, "GVM026Tran",	0,	8,	0 } }		//"Transferir"
									
Return aRotina									
