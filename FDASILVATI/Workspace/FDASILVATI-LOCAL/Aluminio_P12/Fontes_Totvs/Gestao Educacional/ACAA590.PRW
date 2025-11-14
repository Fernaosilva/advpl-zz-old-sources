#INCLUDE "TBICONN.CH"   
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ACAA590.CH"
#INCLUDE "APWEBEX.CH"

Static lAbona 		:= .F.
Static lACFalta		:= GetNewPar( "MV_ACFALTA" , .F. ) //permite apontar mais que o limite de faltas   


                                               
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA590  ³ Autor ³ Edney S. Souza        ³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamento de Faltas do Aluno                             ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite ao usuario informar as faltas dos Alunos em        ³±±
±±³          ³ um determinado dia.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila P. ³20/01/03³----- ³Permitir o apont. de faltas por avaliacao.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA590()
Local cMsg := ""
            
Private lExistJHU 	:= TCCanOpen(RetSqlName("JHU"))
Private lExistJHT 	:= TCCanOpen(RetSqlName("JHT"))   
Private lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
Private lJCGMatprf	:= JCG->( FieldPos( "JCG_MATPRF" ) ) > 0

Private aRotina := MenuDef(JCH->( FieldPos("JCH_ABNQTD") ) > 0) //Implementa menu funcional


Private aMemos 	  := 	{{ "JCH_MEMO1", "JCH_JUSTIF" }}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³************* ATENCAO ********************³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a Instituicao utiliza grade diaria                                            ³
//³Caso positivo, obriga a executar o UPDATE para alterar o tamanho do campo ITEM de 2 para 3³
//³Vale lembrar que isso tornara obrigatorio somente se existir o campo JCH_ITEM na base     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Essa exigencia de atualizar a base, tem por objetivo zerar os erros que ocorriam na rotina de apontamento de faltas.        ³
//³E, tambem por motivo da rotina de apontamento de faltas ter passado por uma retificacao completa durante o mes de Marco/2008³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Os campo envolvidos sao os seguintes:³
//³- JBL_ITEM                           ³
//³- JD2_ITEM                           ³
//³- JCG_ITEM                           ³
//³- JCH_ITEM                           ³
//³- JCW_ITEM                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta funcao faz toda a verificacao necessaria e alerta o usuario caso seja necessario atualizar a rotina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


if !A590VerBase()
	cMsg := "A rotina de Apontamento de Faltas passou por uma atualização."
	cMsg += " Para utilizar a rotina é necessário efetuar atualização na base de dados."+Chr(13)+Chr(10)
	cMsg += " Por favor, entre em contato com o Suporte TOTVS-Educacional para orientação sobre essa atualização."
	MsgStop(cMsg)
	Return	
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o SX7³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX7()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o SXB³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSXB()

dbSelectarea("JCG")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"JCG")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA590Man ³ Autor ³ Edney S. Souza        ³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao do apontamento de faltas do Aluno.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA590Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA590                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590Man(cAlias,nReg,nOpc)
Local aExibe 	   	:= {"JCG_CODCUR","JCG_DCURSO","JCG_PERLET","JCG_HABILI","JCG_DHABIL","JCG_TURMA","JCG_DATA","JCG_TIPO","JCG_DISCIP","JCG_DDISCI","JCG_CODAVA","JCG_DCODAV", "JCG_SUBTUR", "JCG_ITEM", "JCG_HRAULA", "JCG_MATPRF", "JCG_NOMEPF"}  // Auxiliar para criacao das colunas do aCols
Local cKeyJCH 	   	:= xFilial("JCH")+JCG->(JCG_CODCUR+JCG_PERLET+JCG_HABILI+JCG_TURMA+iif(lJCGItem,DTOS(JCG_DATA)+JCG_ITEM,"")+JCG_DISCIP+JCG_CODAVA+iif(lJCGMatprf,JCG_MATPRF,""))	// Chave de pesquisa para preenchimento do aCols
Local nInd         	:= 0  				// Contador de laco For/Next
Local nOpca        	:= 0  				// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada
Local i            	:= 0
Local aButtons	   	:= {	{ 'BRANCO' , { || ACA590Leg() }, STR0046 } } //Legenda
Local cString      	:= ""  //String contera os campos que nao serao exibidos na GetDados
Local nRecJBE		
Local nRecJC7		
Local cSitJC7  		
Local aRet		   	:= {}
Local nPos 			:=0
Local nC			
Local cGrade	   	:= ""
Local nPosQtd		:= 0
Local aButPe		:= 0

Private cCadastro  	:= STR0071 //"Apontamento de Faltas"
Private aObjects   	:= {}
Private aSize	   	:= MsAdvSize(,.F.,450)
Private aPosObj    	:= {}
Private aSizeAut   	:= MsAdvSize() //"devolve o tamanho da tela atualmente no micro do usuario"
Private aHeader    	:= {}
Private aCols      	:= {}
Private aColsOri    := {}
Private oGetD		
Private aGets[0]	
Private aTela[0][0]	
Private lSubTurma  	:= JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0
Private lVisualiza 	:= ( nOpc == 2 ) //Visualizacao
Private Inclui     	:= ( nOpc == 3 ) //Inclusão
Private Altera     	:= ( nOpc == 4 ) //Alteração
Private lExclui     := ( nOpc == 5 ) //Exclusao
Private lAbonoFalta := ( nOpc == 6 ) //Abono de Faltas
Private nQtdMax 	:= 0			 //Numero maximo de faltas que pode ser apontado
Private lDisTemSub  := .F.
Private cItemAula   := "" //Variavel responsavel por armazenar o item da aula retornado da consulta padrao JBL001 (Consulta do campo AULA)

//Verifica se exibe o campo com o numero de chamada do aluno
if !GetNewPar( "MV_ACNCHAM", .F. )
	cString := "JCH_CHAMAD" //Adiciona o campo para nao exibir na GetDados
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada Ac590But³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("AC590But")
	aButPe :=  ExecBlock("AC590But")
	For i := 1 to len(aButPe)
		aAdd(aButtons,aButPe[i]	)
	Next i
Endif

if nOpc == 4 .Or. nOpc == 5

	If ExistBlock("AC590ALT")
		If !ExecBlock("AC590ALT")
			Return
		Endif
	EndIf
	
	if !SoftLock("JCG")
		Return
	endif
	
	if ! ACNivSec( , JCG->JCG_CODCUR )
		Return( NIL )
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³6=Abono de Faltas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 6
	lAbona := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajuste de Discionário para nos casos de ABono de Faltas não ocorrer a alteração do Campo JCH_QTD³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaFal(1)   
else
	if JCH->( FieldPos("JCH_ABNQTD") ) > 0 .and. JCH->( FieldPos("JCH_HISQTD") ) > 0
		cString += "/JCH_ABNQTD/JCH_HISQTD" //Adiciona os campos para nao exibir na GetDados
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria ou carrega as variaveis de memoria.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory(cAlias,Inclui)

cGrade := A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)

// Calcula as dimensoes dos objetos.
AAdd( aObjects, { 100, 65,.T.,.T.,.F. } )	// Enchoice
AAdd( aObjects, { 100,95,.T.,.T.,.F. } )	// GetDados
aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )

SX3->(dbSetOrder(1))
SX3->(dBSeek("JCH"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "JCH"
	
	If X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		
		If !AllTrim(SX3->X3_CAMPO) $ cString
			
			if !( AllTrim(SX3->X3_CAMPO) == "JCH_MATPRF" )
				Aadd(aHeader,{ If(AllTrim(SX3->X3_CAMPO) == "JCH_FLGSIT", "", alltrim( X3Titulo() ) ) ,;
				AllTrim(SX3->X3_CAMPO)	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_ARQUIVO	,;
				SX3->X3_CONTEXT } )
			Endif
			
		Endif
		
	EndIf
	
	SX3 -> ( dbSkip() )
	
End   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca alunos para alimentar o aCols    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACA590Alu(cKeyJCH,.F.)

if nOpc == 4 .or. nOpc == 6 //Alteracao ou Abono de Faltas
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera copia do aCols para mapear alteracoes e obrigar digitacao do campo memo de motivo da edicao   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsOri := aClone(aCols)
endif

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg,nOpc,,,,If(Len(aExibe)#0,aExibe,Nil), aPosObj[1],, , , , , , ,.T. )

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA590LOk","ACA590TOk",,.T.,,,,Len(aCols),,,,)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .and. A590TelaOk(nOpc) .and. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,If(GdFieldPos("JCH_FLGSIT")>0,aButtons,NIL))

IF ( nOpcA == 1 ) .And. ( nOpc # 2 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA590Grava(nOpc)
	
Endif
JCG->( msUnLock() )
dbSelectArea("JCG")
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA590TOk³ Autora³ Eduardo de Souza      ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida todas as linhas da GetDados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA590TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA590                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA590TOK()
Local lRet		:= .T.
Local nInd		:= 0
Local nPosQtd	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_QTD"   } )
Local cGrade 	:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)

For nInd := 1 To Len(aCols)
	If !ACA590LOk(nInd)
		lRet := .F.
		Exit                                      	
	Endif
Next nInd  

If ExistBlock("AC590TOK")
	lRet := ExecBlock("AC590TOK", .F., .F., )
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA590LOk³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA590LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA590                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590LOk(nLin)

Local lRet		:= .T.  // Conteudo de retorno
Local nPosRA	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_NUMRA"  } )
Local nPosJust	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_JUSTIF"  } )
Local nPosQtd	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_QTD"   } )

nLin := If( ValType( nLin ) == "N", nLin, n )

if Len(aCols) == 0
	Return .F.
endif

If  !GDDeleted(nLin) .And. Empty( aCols[nLin][nPosRA] )
	
	Help(" ",1,"OBRIGAT")
	lRet := .F.
	
else
	if M->JCG_TIPO == "1" .and. GDFieldGet("JCH_QTD") > 0 // diario 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³verifica se o aluno nao esta em regime domiciliar³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		lRet := !AC590RDom( GDFieldGet("JCH_NUMRA"), M->JCG_DATA )
		if !lRet
		   MsgStop(STR0044) // "Este aluno esta em regime domiciliar"
		endif
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nos casos de alterações efetua validação da digitação do campo Memo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Altera .or. lAbonoFalta) .and. lRet //Alteracao ou Abono de Faltas
	
	If	aColsOri[nLin,nPosQtd] # aCols[nLin,nPosQtd] //Se foi alterada a qtde. de faltas
		If allTrim(aColsOri[nLin,nPosJust]) == alltrim(aCols[nLin,nPosJust]) .or. empty(aCols[nLin,nPosJust])
			MsgStop(STR0064) //"Campo Justificativa de preenchimento obrigatório!" 
			lRet := .F.
		EndIf
	EndIf
	
EndIf

Return lRet

/*ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA590Alu³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 05/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera o aCols com todos os alunos do curso.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA590Alu()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA590                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACA590Alu(cChave, lRefresh)
Local lRet       	:= .T.  //Conteudo de retorno
Local lAchou     	:= .F.  //Indica se achou o aluno na tabela JBE
Local nInd       	:= 0
Local bWhile     	:= {||.F.}
Local nPosRA     	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_NUMRA" } )
Local nPosNome   	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_NOME" 	} )
Local nPosCham   	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_CHAMAD"} )
Local aArea      	:= GetArea()
Local nLoop      	:= 0
Local cCampo     	:= ""
Local lMVCham		:= GetMv( "MV_ACNCHAM", .F. )
Local nLinha 		:= 0    //Guarda a linha do aCols para efetuar o controle de legenda
Local cSituacao  	:= If(GdFieldPos("JCH_FLGSIT")>0,"A","7/8/9/A")	//Situacoes para filtro, se houver controle de legenda nao trazer somente os aprovados
Local lExistSubT 	:= .F.
Local lMVACPerAP 	:= GetNewPar( "MV_ACPERAP", .F. )
Local lJCHExst	 	:= .F.
Local nC			:= 0
Local lLinJCHVazia 	:= .F.  // Linha vazia no aCols do arquivo JCH quando .T.
Local lBuscaAlu   	:= .T.
Local lSeq          := JBE->(FieldPos("JBE_SEQ") > 0)     
Local nRecJBE		:= 0
Local lSubTurma  	:= JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0

Default lRefresh 	:= .T.

JCH->(dbSetOrder(3))	// Ordem: JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP+JCH_CODAVA+JCH_NUMRA

if Inclui
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes de buscar os alunos para alimentar o aCols, verifica se os campos da tabela JCG foram informados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lBuscaAlu := A590VerDados()
	
	if lBuscaAlu
		//Verifica se pode usar a chave em questao para fazer o apontamento e faz a reserva para que outro usuario nao faca o mesmo apontamento simultaneamente
		lBuscaAlu := A590Chave()
	endif
endif

if Inclui .or. empty(cChave)
	lLinJCHVazia := .T.
else
	lLinJCHVazia := !JCH->(dbSeek(cChave))
endif

aCols := {}

if lBuscaAlu //Busca alunos
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca alunos que ja possuem apontamentos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lLinJCHVazia
	
		While cChave == JCH->(JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+iif(lJCGItem, DTOS(JCH_DATA) + JCH_ITEM, "")+JCH_DISCIP+JCH_CODAVA+iif(lJCGMatprf, JCH_MATPRF, "")) .and. JCH->( !eof() )
			
			nRecJC7	:= 0
			cSitJC7	:= "z"
			
			//Busca o SEQ da JC7 a ser considerado para o aluno em questao
			cSeq := ACSeqJC7(JCH->JCH_NUMRA, JCH->JCH_CODCUR, JCH->JCH_PERLET, JCH->JCH_TURMA, JCH->JCH_HABILI, JCH->JCH_DISCIP, .F.)
		
			// Posiciona a JC7
			JC7->( dbSetOrder(1) )  // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP
			JC7->( dbSeek( xFilial("JC7")+JCH->(JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP) ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+JCH->(JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP) )
				if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
					JC7->( dbSkip() )
					Loop
				endif

				if JC7->JC7_SITUAC < cSitJC7
					nRecJC7 := JC7->( Recno() )
					cSitJC7	:= JC7->JC7_SITUAC
				endif
				JC7->( dbSkip() )
			end
			

			//Busca o SEQ da JC7 a ser considerado para o aluno em questao
			cSeq := ACSeqJC7(JCH->JCH_NUMRA, JCH->JCH_CODCUR, JCH->JCH_PERLET, JCH->JCH_TURMA, JCH->JCH_HABILI, JCH->JCH_DISCIP, .T.)

			JC7->( dbSetOrder(8) )  // JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP
			JC7->( !dbSeek( xFilial("JC7")+JCH->(JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP) ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP == xFilial("JC7")+JCH->(JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP) )
				if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
					JC7->( dbSkip() )
					Loop
				endif
			
				if JC7->JC7_SITUAC < cSitJC7
					nRecJC7 := JC7->( Recno() )
					cSitJC7	:= JC7->JC7_SITUAC
				endif
				JC7->( dbSkip() )
			end
			
			if nRecJC7 == 0
				JCH->( dbSkip() )
				loop
			endif
			
			JC7->( dbGoTo(nRecJC7) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JBE (Header da Alocacao do Aluno).           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("JBE")
			//Busca RECNO mais atual na JBE
			nRecJBE := A590SeekREC("JBE", JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, "", .F.)
            JBE->( dbGoTo(nRecJBE) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ verifica a data.                     								 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JCH->JCH_DATA <> JCG->JCG_DATA .or. ( ACSubTurma( M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, M->JCG_DISCIP, , 2, .F. ) .and. JC7->JC7_SUBTUR <> M->JCG_SUBTUR )
				JCH->( dbSkip() )
				Loop
			Endif
			
			if lJCGItem .and. JCH->JCH_ITEM <> M->JCG_ITEM
				JCH->( dbSkip() )
				Loop
			Endif
			
			aAdd(aCols,Array(Len(aHeader)+1))
			
			For nInd:=1 To Len(aHeader)
				If aHeader[nInd,10] == "V"
					if Alltrim( aHeader[nInd,2] ) == "JCH_FLGSIT"
						ACA590SetC(Len(aCols),Iif(JBE->JBE_ATIVO $ "1|2|4|5",JC7->JC7_SITUAC, "9"),"JCH_FLGSIT")
					elseif Alltrim( aHeader[nInd,2] ) == "JCH_CHAMAD"
						aCols[Len(aCols)][nInd] := JBE->JBE_CHAMAD
		            else
						aCols[Len(aCols)][nInd] := CriaVar(aHeader[nInd,2])
					endif
				Else
					aCols[Len(aCols)][nInd] := JCH->(FieldGet(FieldPos(aHeader[nInd,2])))
				Endif
				
			Next nInd
			aCols[Len(aCols)][Len(aHeader)+1] := .F.
			
			JCH->( dbSkip() )
			
		End
	
	endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca novos alunos que ainda nao possuem apontamentos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	For nLoop := 1 To 2
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca dados do aluno na JC7.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLoop == 1
			JC7->(dbSetOrder(2))  // JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP
		Else
			JC7->(dbSetOrder(6))  // JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTTUR+JC7_DISCIP
		EndIf
		
		If JC7->(dbSeek( xFilial("JC7")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+M->JCG_DISCIP ))
			
			if nLoop == 1
				bWhile := {|| JC7->(JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) ==;
				xFilial("JC7")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+M->JCG_DISCIP }
			ElseIf nLoop == 2
				bWhile := {|| JC7->(JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP) ==;
				xFilial("JC7")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+M->JCG_DISCIP }
			EndIf
			
			Do While Eval( bWhile ) .and. JC7->( !Eof() )
				//Busca o SEQ da JC7 a ser considerado para o aluno em questao
				cSeq := ACSeqJC7(JC7->JC7_NUMRA, M->JCG_CODCUR, M->JCG_PERLET, M->JCG_TURMA, M->JCG_HABILI, M->JCG_DISCIP, nLoop == 2)
	
				if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
					JC7->( dbSkip() )
					Loop
				endif
				
				If ! lMVACPerAP // verifica se permite apontar faltas para alunos dispensados, trancados e cancelados
					If JC7->JC7_SITUAC $ "7|8|9|A" .OR. JC7->JC7_SITDIS = "006" // Ignora os dispensados, trancados e cancelados - 08/10/02 || e em tutoria - 16/12
						JC7->(dbSkip())
						Loop
					Endif                                             
			    Else
					If JC7->JC7_SITUAC $ "7|8|9|A" .And. !Empty(JC7->JC7_NUMPRO)
						JC7->(dbSkip())
						Loop
					EndIf					    
				Endif                                             
                    
				If nLoop == 1 .and. !Empty( JC7->JC7_OUTCUR )
					//se estiver cursando em outras grades nao exibir no curso origem
					JC7->( dbSkip() )
					Loop
				EndIF
                    
				If lSubTurma .And. JC7->JC7_SUBTUR <> M->JCG_SUBTUR
					JC7->( dbSkip() )
					Loop
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JBE (Header da Alocacao do Aluno).           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAchou := .F.
                    dbSelectArea("JBE")
				//Busca RECNO mais atual na JBE
				nRecJBE := A590SeekREC("JBE", JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, "", .F.)
	            JBE->( dbGoTo(nRecJBE) )
				lAchou := nRecJBE > 0 .and. JBE->JBE_ATIVO $ "12345A" //1=Sim; 2=Nao; 3=Transferido; 4=Trancado; 5=Formado; A=Integralizado
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Permite apontamento para alunos matriculados ou pre-matriculados³
				//³ cujo curso da disciplina for um curso especial de ferias.       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Ignora os alunos que nao estejam matriculados ou ativos
				If !lAchou .or. (JBE->JBE_SITUAC == "1" .and. !ACFerias(JC7->JC7_CODCUR,JC7->JC7_PERLET,JC7->JC7_HABILI,JC7->JC7_OUTCUR,JC7->JC7_OUTPER,JC7->JC7_OUTHAB))
					JC7->(dbSkip())
					Loop
				EndIF
				
				if lJCGItem 	//Com a melhoria de apont. por professor: JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF
					JCH->(dbSetOrder(3))
				ELSE	
					JCH->(dbSetOrder(1))//Sem a melhoria de apont. por professor: JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA+JCH_HORA1
				ENDIF
			
				If ( nLinha := Ascan( aCols, { | x | x[nPosRA] == JC7->JC7_NUMRA } ) ) == 0
	
					AADD(aCols,Array(Len(aHeader)+1))
	                lJCHExst := .F.
	
					For nInd:=1 To Len(aHeader)
						cCampo := Alltrim(aHeader[nInd,2])
						If cCampo == "JCH_NUMRA"
							aCols[Len(aCols)][nInd] := JC7->JC7_NUMRA
						ElseIf cCampo == "JCH_NOME"
							aCols[Len(aCols)][nInd] := Posicione("JA2",1,xFilial("JA2")+JC7->JC7_NUMRA,"JA2_NOME")
						ElseIf cCampo == "JCH_FLGSIT"
							ACA590SetC(Len(aCols),Iif(JBE->JBE_ATIVO $ "1|2|4|5",JC7->JC7_SITUAC, "9"),"JCH_FLGSIT")
						ElseIf cCampo == "JCH_QTD"
							if lJCGItem
								//JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF++JCH_NUMRA
								if JCH->( dbSeek( xFilial("JCH")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+DTOS(M->JCG_DATA)+M->JCG_ITEM+M->JCG_DISCIP+M->JCG_CODAVA+M->JCG_MATPRF+JC7->JC7_NUMRA ) )
									aCols[Len(aCols)][nInd] := JCH->JCH_QTD
									lJCHExst := .T.
								else
									aCols[Len(aCols)][nInd] := 0
								endif
							else
								//JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA+JCH_HORA1
								if JCH->( dbSeek( xFilial("JCH")+JC7->JC7_NUMRA+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+DTOS(M->JCG_DATA)+iif(lJCGItem, M->JCG_ITEM, "")+M->JCG_DISCIP+M->JCG_CODAVA+ iif(lJCGMatprf, M->JCG_MATPRF, "") ) )
									aCols[Len(aCols)][nInd] := JCH->JCH_QTD
									lJCHExst := .T.
								else
									aCols[Len(aCols)][nInd] := 0
								endif
							endif
						ElseIf cCampo == "JCH_ABNQTD"
							aCols[Len(aCols)][nInd] := Iif(lJCHExst,JCH->JCH_ABNQTD,0)
						ElseIf cCampo == "JCH_HISQTD"
							aCols[Len(aCols)][nInd] := Iif(lJCHExst,JCH->JCH_HISQTD,0)
						ElseIf cCampo == "JCH_CHAMAD"
							aCols[Len(aCols)][nInd] := JBE->JBE_CHAMAD
						Else
							aCols[Len(aCols)][nInd] := CriaVar(cCampo)
						Endif
					Next nInd
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols[Len(aCols)][Len(aHeader)+1] := .F.
				
				EndIf
			
				JC7->( dbSkip() )
			Enddo
		EndIf
	Next nLoop
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o aCols estiver em branco cria uma linha para visualização em tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len( aCols ) == 0                  
	lRet := .F. //Para indicar que nao encontrou nenhum aluno
	aCols := Array( 1, Len(aHeader) +  1 )
	For nInd := 1 to Len( aHeader )
		If Alltrim( aHeader[nInd,2] ) == "JCH_FLGSIT"
			aCols[1][nInd] := "BR_BRANCO"
       	ElseIf Alltrim( aHeader[nInd,2] ) == "JCH_CHAMAD"
	       	aCols[1][nInd] := Space(TamSX3("JCH_CHAMAD")[1])
       	Else
			aCols[1][nInd] := CriaVar(aHeader[nInd][2])
		EndIf	
	Next nInd
	aCols[1][len(aHeader)+1] := .F.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula quantas faltas podem ser apontadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQtdMax := A590QtdMax(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, M->JCG_DISCIP, M->JCG_TIPO, M->JCG_DATA, if(lSubTurma,M->JCG_SUBTUR,""), if(lJCGItem,M->JCG_ITEM,""), if(lJCGMatPrf,M->JCG_MATPRF,""))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o aCols por Nome do Aluno.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMVCham
	Asort(aCols,,, { |x,y| x[nPosCham] < y[nPosCham] })
else
	Asort(aCols,,, { |x,y| x[nPosNome] < y[nPosNome] })
endif

if lRefresh
	oGetd:Refresh()
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada Ac590Fil						 ³
//³Permite editar os registros presentes na aCols    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("AC590Fil")
	aCols := ExecBlock("AC590Fil",.F.,.F.,{aCols,M->JCG_CODCUR,M->JCG_PERLET,M->JCG_HABILI,M->JCG_TURMA,M->JCG_DISCIP,M->JCG_TIPO})
endif

RestArea( aArea )

Return lRet

/*ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA590Grava³ Autor ³ Elizabeth A.E.Tamaoki ³ Data ³ 20/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes ao cadastro de     ³±±
±±³          ³horarios (JCH)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA590Grava(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590Grava(nOpc)
Local nInd      	:= 0	// Indexador de laco For/Next
Local nCpo      	:= 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   	:= 0	// Posicao de um determinado campo no aCols
Local nPosRA    	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_NUMRA"} )	// Posicao do campo RA no aCols
Local nPosFlag		:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_FLGSIT"} )	// Posicao do flag no aCols
Local nPosQtd		:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_QTD"} )	// Posicao do flag no aCols
Local nPosAbn    	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_ABNQTD"} )	// Posicao do campo Abono no aCols
Local nPosFaltux 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_FALTUX"} )	// Posicao do campo JCH_FALTUX
Local aAlunos 		:= {}
Local cNotaUni 		:= ""
Local nInd1     	:= 0
Local cMemo     	:= ""
Local lFaltaCur 	:= Iif(Posicione("JAR",1,xFilial("JAR")+M->(JCG_CODCUR + JCG_PERLET + JCG_HABILI), "JAR_FALTAS") == "2", .T., .F.)
Local lGeraLog		:= .F.	// determina se ha necessidade de gerar log (JHT e JHU)
Local nLenSX8		
Local cQuery		
Local cArqTrb		
Local nC			
Local cFindKey		
Local cGrade 		:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local lAC590GRAVA	:= ExistBlock( "AC590GRAVA" )                  
Local nRecJBE		:= 0
Local lGrvZero		:= GetNewPar( "MV_ACAPTZR", .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede inclusao, alteracao ou exclusao do Header do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Begin Transaction

JCH->(dbSetOrder(1)) //JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF
JCG->(dbSetOrder(1)) //JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_HABILI+JCG_TURMA+DTOS(JCG_DATA)+JCG_ITEM+JCG_DISCIP+JCG_CODAVA+JCG_SUBTUR+JCG_MATPRF

//Se o processamento nao for de Exclusao
If nOpc != 5
	
	cFindKey := xFilial("JCG") + M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI + M->JCG_TURMA + DTOS( M->JCG_DATA)
	cFindKey += iif( lJCGItem, M->JCG_ITEM, "" )
	cFindKey += M->JCG_DISCIP + M->JCG_CODAVA
	cFindKey += iif( lSubTurma, M->JCG_SUBTUR, "" )
	cFindKey += iif( lJCGMatprf, M->JCG_MATPRF, "")

	JCG->( dbSeek( cFindKey ) )

	RecLock( "JCG", !JCG->( Found() ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos campos do JCG - Header de Aluno x faltas               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCpo := 1 To JCG->(FCount())
		If "FILIAL" $ JCG->(Field(nCpo))
			JCG->(FieldPut(nCpo,xFilial("JCG")))
		Elseif ! Type("M->"+Field(nCpo)) == "U"
			JCG->(FieldPut(nCpo,M->&(JCG->(Field(nCpo)))))
		EndIf
	Next
	JCG->( msUnlock() )
	
EndIf

JCH->(dbSetOrder(1)) //JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao dos campos do JCH - Item de Aluno x faltas                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAlunos	:= {}

For nInd:=1 To Len(aCols)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuar a gravação somente dos itens que estiverem liberados para digitação³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc <> 5 .and. nPosFlag > 0 .And. AllTrim(Upper(aCols[nInd][nPosFlag])) <> "BR_VERDE"
	   Loop
	EndIf
	
	JC7->(dbSetOrder(8))	// Ordem: RA + Outro Curso + Outro Periodo + Outra Turma + Disciplina
	cFindKey := xFilial("JC7") + aCols[nInd][nPosRA]
	cFindKey += M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI + M->JCG_TURMA + M->JCG_DISCIP
	
	If JC7->( dbSeek( cFindKey ) )
		aadd(aAlunos,{aCols[nInd][nPosRA],"1"})
	Else
		aadd(aAlunos,{aCols[nInd][nPosRA],"2"})
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nOpc == 5) .or. GDDeleted(nInd)
		if ! Empty(nPosRA)				
			cFindKey := xFilial("JD8") + aCols[nInd][nPosRA]
			cFindKey += M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI + M->JCG_TURMA
			cFindKey += M->JCG_DISCIP + DTOS(M->JCG_DATA) 

			JD8->( dbSeek( cFindKey ) )
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³deletar o historico de apontamento da nota para manter integridade³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			while !JD8->( Eof() ) .AND. ;
				( JD8->JD8_FILIAL + JD8->JD8_NUMRA + JD8->JD8_CODCUR + JD8->JD8_PERLET + JD8->JD8_HABILI + ;
				JD8->JD8_TURMA + JD8->JD8_DISCIP + Dtos(JD8->JD8_DATA) == cFindKey )

				if JD8->( FieldPos("JD8_MATPRF") ) > 0 .and. lJCGMatprf
					if !( Alltrim(JD8->JD8_MATPRF) == M->JCG_MATPRF )
						JD8->( dbSkip() )
						loop
					EndIf
				EndIf
				
				RecLock("JD8",.F.)
				JD8->( dbDelete() )
				JD8->( msUnlock() )
				JD8->( dbSkip() )
			EndDo

			cFindKey :=	xFilial("JCH") + aCols[nInd][nPosRA]
			cFindKey += M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI + M->JCG_TURMA + DTOS(M->JCG_DATA) 
			cFindKey += iif( lJCGItem, M->JCG_ITEM,"" )
			cFindKey += M->JCG_DISCIP + M->JCG_CODAVA                   
			cFindKey += iif( lJCGMatprf, M->JCG_MATPRF,"" )				
			JCH->( dbSeek( cFindKey ) )
			
			while !JCH->( Eof() ) .AND. ;
				( JCH->JCH_FILIAL + JCH->JCH_NUMRA + JCH->JCH_CODCUR + JCH->JCH_PERLET + JCH->JCH_HABILI + ;
				  JCH->JCH_TURMA + DTOS(JCH->JCH_DATA) + if( lJCGItem, JCH->JCH_ITEM, "" ) + JCH->JCH_DISCIP + ;
				  JCH->JCH_CODAVA + iif( lJCGMatprf, JCH->JCH_MATPRF,"" ) == cFindKey )

				JCH->(RecLock("JCH",.F.))    
				If Type("aMemos") == "A"
					For nInd1 := 1 To Len(aMemos)
						JCH->( MSMM(&(aMemos[nInd1,1]),,,,2) )
					Next
				EndIf                    				
				
				JCH->( dbDelete() )
				JCH->( msUnlock() )
				JCH->( dbSkip() )
			EndDo
			
		EndIf
		
	Else
		If (!lGrvZero .And. aCols[nInd][nPosFaltux] == "1" ) .Or. lGrvZero
			IF lJCGItem
				JCH->( dbSeek( xFilial("JCH") + aCols[nInd][nPosRA] + M->(JCG_CODCUR + JCG_PERLET + JCG_HABILI + JCG_TURMA + DTOS(JCG_DATA))+M->JCG_ITEM+M->JCG_DISCIP+M->JCG_CODAVA+iif( lJCGMatprf, M->JCG_MATPRF, "" ) ) )
			ELSE
				JCH->( dbSeek( xFilial("JCH") + aCols[nInd][nPosRA] + M->(JCG_CODCUR + JCG_PERLET + JCG_HABILI + JCG_TURMA + DTOS(JCG_DATA) + JCG_DISCIP + JCG_CODAVA)))
			ENDIF
			
			RecLock( "JCH", !JCH->( Found() ) )
			JCH->JCH_FILIAL := xFilial("JCH")
			JCH->JCH_CODCUR := M->JCG_CODCUR
			JCH->JCH_PERLET := M->JCG_PERLET
			JCH->JCH_HABILI := M->JCG_HABILI
			JCH->JCH_TURMA  := M->JCG_TURMA
			JCH->JCH_DATA   := M->JCG_DATA
			JCH->JCH_DISCIP := M->JCG_DISCIP
			JCH->JCH_CODAVA := M->JCG_CODAVA    
			JCH->JCH_HORA1  := "  :  "
	        
			if lJCGItem
				JCH->JCH_ITEM := Substr(M->JCG_ITEM,1,TamSX3("JCH_ITEM")[1])
			endif
			
			if JCH->( FieldPos("JCH_MATPRF") ) > 0
				JCH->JCH_MATPRF := M->JCG_MATPRF
			EndIf
			
			lGerarLog := .f.
		
			For nCpo:=1 To JCH->(FCount())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava somente se o campo da estrutura existe no aCols³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosCpo := Ascan(aHeader, { |x| x[2] == AllTrim(JCH->(FieldName(nCpo))) })
				
				If nPosCpo > 0
					if AllTrim(JCH->(FieldName(nCpo))) == "JCH_QTD"
						// Verifico se o valor lançado de faltas for diferente do que ja se encontra na base.
						if !( aCols[nInd][nPosCpo] == JCH->JCH_QTD )
							lGerarLog := .t.  // se estiver diferente, deve ser gerado o log.
						endif
						JCH->JCH_QTD 	:=  aCols[nInd][nPosCpo]
						
						//Campo Historico do Abono de Faltas
						if JCH->( FieldPos("JCH_HISQTD") ) > 0 .or.	JCH->( FieldPos("JCH_ABNQTD") ) > 0
							if nOpc == 6 .and. nPosAbn > 0 //Abono
								JCH->JCH_ABNQTD := aCols[nInd][nPosAbn]
							endif
							JCH->JCH_HISQTD := JCH->JCH_QTD+JCH->JCH_ABNQTD
						endif
					else
						JCH->(FieldPut(nCpo,aCols[nInd][nPosCpo]))
					endif
				EndIf
				
			Next nCpo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza campos Memo durante alteração de Notas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				For nInd1 := 1 To Len(aMemos)
					cMemo := aCols[nInd][GDFieldPos("JCH_JUSTIF")]
					If	nOpc == 3		//Inclusao
						MSMM(,TamSx3(aMemos[nInd1][2])[1],,cMemo,1,,,"JCH",aMemos[nInd1][1])
					Else
						MSMM(&(aMemos[nInd1,1]),TamSx3(aMemos[nInd1,2])[1],,cMemo,1,,,"JCH",aMemos[nInd1][1])
					EndIf
				Next
			EndIf
	
			JCH->( msUnLock() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nos casos onde existam as tabelas de Log grava Nota Apontada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lExistJHT .and. lExistJHU
				if ( lGerarLog )
					nLenSX8 := GetSX8Len()
					
					nRecJBE := A590SeekREC("JBE", aCols[nInd,nPosRA], M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI,  M->JCG_TURMA, "", .F.)
					JBE->( dbGoTo(nRecJBE) )					
					
					RecLock( "JHT", .T. )
					JHT->JHT_FILIAL	:= xFilial("JHT")
					JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
					JHT->JHT_TIPO	:= "312"
					JHT->JHT_NUMRA	:= aCols[nInd,nPosRA]
					JHT->JHT_CODCUR	:= M->JCG_CODCUR
					JHT->JHT_PERLET	:= M->JCG_PERLET
					JHT->JHT_HABILI	:= M->JCG_HABILI
					JHT->JHT_TURMA	:= M->JCG_TURMA
					JHT->JHT_DATA	:= Date()
					JHT->JHT_HORA	:= Time()
					JHT->JHT_USER	:= cUserName
					JHT->JHT_NUMREQ	:= Space(Tamsx3("JBH_NUM")[1])
					JHT->JHT_CURDES	:= Space(Tamsx3("JBE_CODCUR")[1])
					JHT->JHT_PERDES	:= Space(Tamsx3("JBE_PERLET")[1])
					JHT->JHT_HABDES	:= Space(Tamsx3("JBE_HABILI")[1])
					JHT->JHT_TURDES	:= Space(Tamsx3("JBE_TURMA")[1])
					
					if JBE->( Found() )
						JHT->JHT_BEATIV	:= JBE->JBE_ATIVO
						JHT->JHT_BESITU	:= JBE->JBE_SITUAC
						JHT->JHT_BETIPO	:= JBE->JBE_TIPO
					endif
					JHT->( MSUnlock() )
					
					while GetSX8Len() > nLenSX8
						ConfirmSX8()
					end
					
					cQuery := "Select Min( JHU_SEQDIS ) SEQ "
					cQuery += "  from "
					cQuery += RetSQLName("JHT") + " JHT, "
					cQuery += RetSQLName("JHU") + " JHU "
					cQuery += " where JHT_FILIAL = '" + xFilial("JHT") + "' and JHT.D_E_L_E_T_ = ' '"
					cQuery += "   and JHU_FILIAL = '" + xFilial("JHU") + "' and JHU.D_E_L_E_T_ = ' '"
					cQuery += "   and JHT_NUM    = JHU_NUM "
					cQuery += "   and JHT_NUMRA  = '" + aCols[nInd,nPosRA] + "' "
					cQuery += "   and JHT_CODCUR = '" + M->JCG_CODCUR + "' "
					cQuery += "   and JHT_PERLET = '" + M->JCG_PERLET + "' "
					cQuery += "   and JHT_HABILI = '" + M->JCG_HABILI + "' "
					cQuery += "   and JHT_TURMA  = '" + M->JCG_TURMA + "' "
					cQuery += "   and JHU_CODDIS = '" + M->JCG_DISCIP + "' "
					cArqTrb	:= CriaTrab(,.F.)         
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
					
					if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
						cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
					else
						cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
					endif
					(cArqTrb)->( dbCloseArea() )
					dbSelectArea("JA2")
					
					RecLock( "JHU", .T. )
					JHU->JHU_FILIAL	 := xFilial("JHU")
					JHU->JHU_NUM	 := JHT->JHT_NUM
					JHU->JHU_CODDIS	 := M->JCG_DISCIP
					JHU->JHU_SEQDIS	 := cSeq
					JHU->JHU_C7SITD	 := Posicione("JC7",4,xFilial("JC7")+aCols[nInd,nPosRA]+M->JCG_CODCUR+M->JCG_DISCIP,"JC7_SITDIS")
					JHU->JHU_C7SITU	 := Posicione("JC7",4,xFilial("JC7")+aCols[nInd,nPosRA]+M->JCG_CODCUR+M->JCG_DISCIP,"JC7_SITUAC")
					if JHU->( FieldPos("JHU_FALANT") ) > 0
						JHU->JHU_FALANT  := aCols[nInd][nPosQtd]
					endif
					if JHU->( FieldPos("JHU_TPFALT") ) > 0
						JHU->JHU_TPFALT  := iif(nOpc == 3,"Inclusao","Alteração")
					endif
					JHU->( msUnlock() )
				endif
			endif	
		Endif
	endIf

	If lAC590GRAVA
		ExecBlock( "AC590GRAVA", .F., .F., {nOpc} )
	Endif
	
Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Log de alteracao de faltas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A590HisFaltas( nOpc,, M->JCG_TIPO ) 

JCG->(dbSetOrder(1))

// Se o processamento for de Exclusao apaga header do apontamento de faltas
If (nOpc == 5)
	cFindKey := xFilial("JCG") + M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI
	cFindKey += M->JCG_TURMA + DTOS(M->JCG_DATA) 
	cFindKey += iif( lJCGItem, M->JCG_ITEM, "" )
	cFindKey += M->JCG_DISCIP + M->JCG_CODAVA
	cFindKey += iif( lSubTurma, M->JCG_SUBTUR, "" )
	cFindKey += iif( lJCGMatprf, M->JCG_MATPRF, "")

	JCG->( dbSeek( cFindKey ) )

	if JCG->( Found() )
		JCG->(RecLock("JCG",.F.))
		JCG->( dbDelete() )
		JCG->( msUnlock() )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a reprovacao de falta for por curso, devera chamar³
//³o calculo da media para todas as disciplinas         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFaltaCur
	JAS->(DbSetOrder(1))
	If JAS->(DbSeek(xFilial("JAS")+ M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI))
		cNotaUni := Posicione("JAS",2,xFilial("JAS")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+JAS->JAS_CODDIS,"JAS_TIPNOT")
		Processa( { || AcaCalcMedia(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, JAS->JAS_CODDIS, aAlunos, Posicione("JBQ",1,xFilial("JBQ")+M->JCG_CODCUR+M->JCG_PERLET,"JBQ_TIPO"),.F.,nOpc,.T.) }, STR0045 + " " + JAS->JAS_CODDIS)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o aluno informado esta em um curso que promove cursando e o mesmo ja esta no periodo     ³
		//³superior a que esta apontando a nota.                                                                ³
		//³Se o mesmo estiver nessa condição devera ser verificado se se ele esta reprovado, caso esteja deverá ³
		//³ser retirado ele do periodo superior a esse e reprovalo, ou coloca-lo como cursando somente DEP      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While JAS->(!Eof()) .And. JAS->(JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI) == xFilial("JAS")+ M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI
			ACRepCursa(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, JAS->JAS_CODDIS, aAlunos)
	    	JAS->(DbSkip())
		End
	Endif		
Else
	cNotaUni := Posicione("JAS",2,xFilial("JAS")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_DISCIP,"JAS_TIPNOT")
	Processa( { || AcaCalcMedia(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, M->JCG_DISCIP, aAlunos, Posicione("JBQ",1,xFilial("JBQ")+M->JCG_CODCUR+M->JCG_PERLET,"JBQ_TIPO"),.F.,nOpc,.T.) }, STR0045 )
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o aluno informado esta em um curso que promove cursando e o mesmo ja esta no periodo     ³
	//³superior a que esta apontando a nota.                                                                ³
	//³Se o mesmo estiver nessa condição devera ser verificado se se ele esta reprovado, caso esteja deverá ³
	//³ser retirado ele do periodo superior a esse e reprovalo, ou coloca-lo como cursando somente DEP      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACRepCursa(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, JAS->JAS_CODDIS, aAlunos)
		
Endif
	
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590FalºAutor  ³Rafael Rodrigues    º Data ³  06/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma matriz contendo os dados da tabela de apontamentosº±±
±±º          ³de faltas do hypersite.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Codigo do Curso                                  º±±
±±º          ³. ExpC02 : Periodo Letivo                                   º±±
±±º          ³. ExpC03 : Turma                                            º±±
±±º          ³. ExpC04 : Codigo da Disciplina                             º±±
±±º          ³. ExpC05 : Codigo do Local                                  º±±
±±º          ³. ExpC06 : Numero RA do Aluno                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Array variavel: A primeira posicao do array sera uma string º±±
±±º          ³informando o status da funcao, podendo ser                  º±±
±±º          ³ aRet[1] = 4A - Sucesso.                                    º±±
±±º          ³                Neste caso, o retorno tem o formato aRetA   º±±
±±º          ³ aRet[1] = 4B - Existe lote pendente de confirmacao para    º±±
±±º          ³                esta turma.                                 º±±
±±º          ³                Neste caso, vide funcao ACAW590Eml()        º±±
±±º          ³ aRet[1] = 4C - Erro (outros)                               º±±
±±º          ³ aRet[1] = 4D - Existe lote pendente de processamento para  º±±
±±º          ³                esta turma.                                 º±±
±±º          ³------------------------------------------------------------º±±
±±º          ³ Array de retorno aRetA:                                    º±±
±±º          ³ aRetA[1]            String: Status de Retorno              º±±
±±º          ³ aRetA[2]            Array: Grade de Apontamentos de Faltas º±±
±±º          ³   aRetA[2,1]        Array: Header da grade                 º±±
±±º          ³     aRetA[2,1,1]    String: "Numero RA"                    º±±
±±º          ³     aRetA[2,1,2]    String: "Nome"                         º±±
±±º          ³     aRetA[2,1,3]    String: "Editar"                       º±±
±±º          ³     aRetA[2,1,4]    Array: 1o. Mes do Periodo              º±±
±±º          ³     aRetA[2,1,4,1]  String: Nome do Mes (Jan/Fev/Mar...)   º±±
±±º          ³     aRetA[2,1,4,2]  String: Valor do Mes (01/02/03...)     º±±
±±º          ³     aRetA[2,1,N]    Array: Enesimo Mes do Periodo          º±±
±±º          ³     aRetA[2,1,N,1]  String: Nome do Mes (Jan/Fev/Mar...)   º±±
±±º          ³     aRetA[2,1,N,2]  String: Valor do Mes (01/02/03...)     º±±
±±º          ³   aRetA[2,2]        Array: Primeira linha de dados da gradeº±±
±±º          ³     aRetA[2,2,1]    String: RA do 1o. Aluno                º±±
±±º          ³     aRetA[2,2,2]    String: Nome do 1o. Aluno              º±±
±±º          ³     aRetA[2,2,3]    Logigo: Flag de Edicao das Faltas      º±±
±±º          ³     aRetA[2,2,4]    String: Num de Faltas no 1o. mes...    º±±
±±º          ³     aRetA[2,2,N]    String: Num de Faltas no enesimo mes...º±±
±±º          ³   aRetA[2,N]        Array: Primeira linha de dados da gradeº±±
±±º          ³     aRetA[2,N,1]    String: RA do enesimo Aluno            º±±
±±º          ³     aRetA[2,N,2]    String: Nome do enesimo Aluno          º±±
±±º          ³     aRetA[2,N,3]    Logigo: Flag de Edicao das Faltas      º±±
±±º          ³     aRetA[2,N,4]    String: Num de Faltas no 1o. mes...    º±±
±±º          ³     aRetA[2,N,N]    String: Num de Faltas no enesimo mes...º±±
±±º          ³------------------------------------------------------------º±±
±±º          ³ Array de retorno aRetC:                                    º±±
±±º          ³ aRetA[1]            String: Status de Retorno              º±±
±±º          ³ aRetA[2]            Array: Vazio                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Fal(cCodCur, cPerLet, cTurma, cDiscip, cCodLoc, cNumRA, lRelat, cMes, cAno, cHabili, cCodProf, lLocal, cDiaSem, cSubTur)

Local aArea		:= GetArea()
Local aReturn	:= {"4C", {}}
Local cDiaAnt   := ""
Local cDias     := ""
Local dData     := CTOD("1/"+cMes+"/"+cAno)
Local dDataSeek	:= ctod(space(8))
Local dDtAnt	:= ctod(space(8))
Local nDiaIni   := 1
Local nDiaFim   := 0
Local aHead		:= {STR0017, STR0018, STR0019}		// "Numero RA"###"Nome"###"Editar"
Local aMeses	:= {STR0021, STR0022, STR0023, ;	// Jan###Fev###Mar
					STR0024, STR0025, STR0026, ;	// Abr###Mai###Jun
					STR0027, STR0028, STR0029, ;	// Jul###Ago###Set
					STR0030, STR0031, STR0032}		// Out###Nov###Dez
Local dData1, dData2
Local aTurma 	:= {}
Local nIndex 	:= 0
Local nMeses 	:= 0
Local cTipo  	:= ""
Local aDatas 	:= {}
Local cQuery 	:= ""
Local cAlias  	:= GetNextAlias()
Local lDepende 	:= .T.
Local i        	:= 0
Local x        	:= 0
Local j		   	:= 0	
Local w		   	:= 0	
Local lCoord   	:= .F.
Local aHrDia    := {}
Local nPos		
Local aItemLote	:= {}
Local aAulas    := {}
Local cDescSit	:= ""
Local aDatasAva	:= {}
Local nContDt	:= 0
Local lAbono 	:= .F.
Local lWeb  	:= IsBlind() // Verifica se foi chamada pela web
Local nTam 		:= 0
Local cGrade 	:= ""
Local nQtdLimFal:= 0
Local aDayOff   := {}
Local lSubTur	:= JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0
Local cAula     := ""
Local cMesAux  	:= ""
Local nMesAnt   := 0
Local cAnoAux  	:= ""
Local cDescMes 	:= ""
Local nMesAux   := 0
Local lDtEsp	:= .F.
Local aAulaEsp	:= {}      
Local nPosAula	:= 0
Local cDiasSem  := ""
Local cItens    := ""
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
Local lJCGMatprf	:= JCG->( FieldPos( "JCG_MATPRF" ) ) > 0


Default cNumRA 	:= ""
Default lRelat 	:= .F.
Default lLocal 	:= .F. // apontamento por local
Default cCodProf:= ""
Default cHabili	:= ""
Default cDiaSem := ""
Default cSubTur := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodCur	:= Padr(cCodCur, TamSX3("JAR_CODCUR")[1])
cPerLet	:= Padr(cPerLet, TamSX3("JAR_PERLET")[1])
cHabili	:= Padr(cHabili, TamSX3("JC7_HABILI")[1])
cTurma 	:= Padr(cTurma , TamSX3("JC7_TURMA" )[1])
cDiscip	:= Padr(cDiscip, TamSX3("JC7_DISCIP")[1])
cCodLoc	:= Padr(cCodLoc, TamSX3("JC7_CODLOC")[1])

// verificar se o campo não eh composicao de filtro ( string separada por ; )
if At(";",cNumra) == 0
   cNumRA := Padr(cNumRA , TamSX3("JC7_NUMRA" )[1])
endif   

if ValType(HttpSession->lCoord) == "L"
	lCoord := HttpSession->lCoord
else
	JAJ->(dbSetOrder(2))
	lCoord := JAJ->( dbSeek(xFilial("JAJ")+cCodCur+cCodProf ) )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o numero de colunas da Matriz                                  ³
//³Procura o periodo letivo do curso e o tipo de apontamento para contar ³
//³quantos periodos serao utilizados                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAR")	// Curso Vigente x Periodo Letivo
dbSetOrder(1)		// JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
If dbSeek(xFilial()+cCodCur+cPerLet+cHabili)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array aDayOut com os feriados do calendario academico        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBV")
	JBV->( dbSetOrder(1) )
	JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )
	while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+JAR->JAR_CALACA
		aAdd( aDayOff, { JBV->JBV_DTINI, JBV->JBV_DTFIM } )
		JBV->( dbSkip() )
	end
    
    //Busca o tipo de grade de aulas do curso (1=Semanal ou 2=Diaria)
    cGrade := A590BuscaGrade(cCodCur)
    
    dbSelectArea("JAR")
    
    cTipo := JAR->JAR_APFALT
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³1=Apont. Diario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if JAR->JAR_APFALT == "1"
		
		if cGrade == "1" //Tratamento para Grade Semanal
		
			dbSelectArea("JBL")
			
			cQuery := "SELECT DISTINCT JBL_DIASEM, JBL_DATA1, JBL_DATA2, JBL_ITEM"
			cQuery += "  FROM " + RetSQLName("JBL")
			cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
			cQuery += "   AND JBL_CODCUR = '"+cCodCur+"'"
			cQuery += "   AND JBL_PERLET = '"+cPerLet+"'"
			cQuery += "   AND JBL_HABILI = '"+cHabili+"'"
			cQuery += "   AND JBL_TURMA  = '"+cTurma+"'"
			cQuery += "   AND JBL_CODDIS = '"+cDiscip+"'"
			if !empty(cDiaSem)
				cQuery += "      AND JBL_DIASEM = '"+cDiaSem+"'"
			endif
			if lSubTur .and. !empty(cSubTur)
				cQuery += "      AND JBL_SUBTUR = '"+cSubTur+"'"
			endif
			if JCH->( FieldPos("JCH_MATPRF") ) > 0 .and. !empty(cCodProf)
				cQuery += "      AND JBL_MATPRF = '"+cCodProf+"'"
			endif
			cQuery += "   AND D_E_L_E_T_ = ' '"
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
			
			cDiaAnt := " "
			
			While (cAlias)->( !Eof() )
				lDtEsp := .F.
				
				if cDiaAnt <> (cAlias)->JBL_DIASEM
				
					aAdd( aHrDia, { (cAlias)->JBL_DIASEM, 0 , (cAlias)->JBL_DATA1 , (cAlias)->JBL_DATA2, lDtEsp } )
					cDias   +="|"+(cAlias)->JBL_DIASEM+"|"
					cDiaAnt := (cAlias)->JBL_DIASEM    
				endif
				If Empty(cDiasSem)
					cDiasSem += "'"+(cAlias)->JBL_DIASEM+"'"
				Else
					cDiasSem += ",'"+(cAlias)->JBL_DIASEM+"'"
				EndIf
				If Empty(cItens)
					cItens += "'"+(cAlias)->JBL_ITEM+"'"
				Else
					cItens += ",'"+(cAlias)->JBL_ITEM+"'"
				EndIf
				(cAlias)->( dbSkip() )
			End
			(cAlias)->( dbCloseArea() )
			
			// verifica se existe aulas especificas cadastrada
			cQuery := "SELECT DISTINCT JD2_DATA, JD2_DIASEM, JD2_HORA1, JD2_HORA2 "
			cQuery += "  FROM " + RetSQLName("JD2")
			cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
			cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
			cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
			cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
			cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
			cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
			cQuery += "   AND JD2_DIASEM in ("+cDiasSem+")"				
			if lSubTur .and. !empty(cSubTur)
				cQuery += "      AND JD2_SUBTUR = '"+cSubTur+"'"
			endif
			if JBL->(FieldPos("JBL_ITEM")) > 0
				cQuery += "      AND JD2_ITEM   in ("+cItens+")"
			endif
			cQuery += "   AND D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY JD2_DATA "
	
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery), "QRYDTESP", .F., .F. )
					
			While QRYDTESP->(!Eof())
				lDtEsp := .T.
				Aadd(aAulaEsp, {QRYDTESP->JD2_DIASEM, QRYDTESP->JD2_DATA,QRYDTESP->JD2_HORA1,QRYDTESP->JD2_HORA2})
				If (nPos := Ascan( aHrdia, {|x| AllTrim(x[1]) == QRYDTESP->JD2_DIASEM } )) > 0
					aHrDia[nPos,5] := lDtEsp
				EndIf
				QRYDTESP->(DBSkip())
			EndDo                
			QRYDTESP->(DBCloseArea())

			dbSelectArea("JAR")
			
			//Define o dia final a ser considerada para o mes em questao
			nDiaFim := Day(LastDay(dData))
			if Month(JAR->JAR_DATA1) == Month(dData)
				dData := JAR->JAR_DATA1
				nDiaIni := Day(JAR->JAR_DATA1)
			endif
			
			if Month(JAR->JAR_DATA2) == Month(dData)
				nDiaFim := Day(JAR->JAR_DATA2)
			endif
			
			
			if cGrade == "1" //Semanal
				nTam := TamSX3("JBL_ITEM")[1]
			else //Diaria
				nTam := TamSX3("JD2_AULA")[1]
			endif
			
			//Percorre os dias do mes em questao
			for i:=nDiaIni to nDiaFim
				If Str(Dow(dData),1) $ cDias//Verifica se eh um dia da semana que existe aula
					
					//Verifica se nao eh feriado
					if aScan( aDayOff, {|x| dData >= x[1] .and. dData <= x[2]} ) == 0 //Verifica se esta data eh um dia letivo
					
						nPos := aScan( aHrDia, {|x| x[1] == Str(Dow(dData),1) } )
						nPosAula := aScan( aAulaEsp, {|x| dData = stod( x[2] ) } ) 
//						If !aHrDia[nPos,5] .or. (aHrDia[nPos,5] .and. nPosAula > 0 )
							If !Empty(aHrdia[npos,3]) .and. !empty(aHrdia[npos,4])
								If dData >= stod( aHrdia[npos,3] ) .and. dData <= stod(aHrdia[npos,4])
									//Se existir o campo JCG_ITEM na base, nao conta o limite de faltas permitido p/ apontamento neste momento
									//Sera feita esta contagem para cada aula logo abaixo
									aAdd(aHead, {DtoC(dData), StrZero(Day(dData), 2, 0), if(lJCGItem,0,A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, "", cCodProf)) })
									aAdd(aDatas,{DtoC(dData)})
								
								
									if lJCGItem //Se existir o campo JCG_ITEM na base
										//Busca as aulas existentes na grade para o dia da semana em questao
										aAulas 	:= Ac590Aula(cCodCur, cPerLet, cHabili, cTurma, cDiscip, dData, cSubTur, cCodProf)
										aAux 	:= {}
									
										for J:=1 to len(aAulas)
											cAula := aAulas[J]
											If nPosAula > 0   
												// Se existir aula especifica, verifica horario da aula especifica
												If aScan(aAulaEsp, { |x| dData = stod( x[2] ) .and. ( x[3] + " - " + x[4] ) $ cAula   }   ) > 0
													//Conta o limite de faltas permitido para apontamento para a aula em questao
													nQtdLimFal := A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, SubStr(cAula,1,nTam), cCodProf)
													aAdd( aAux, {cAula, nQtdLimFal } )
											    EndIf
											Else 
												//Conta o limite de faltas permitido para apontamento para a aula em questao
												nQtdLimFal := A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, SubStr(cAula,1,nTam), cCodProf)
												aAdd( aAux, {cAula, nQtdLimFal } )
											EndIf	
										next J
									
										aAdd(aHead[len(aHead)], aAux)
									endif
								
								EndIf
							Else
								//Se existir o campo JCG_ITEM na base, nao conta o limite de faltas permitido p/ apontamento neste momento
								//Sera feita esta contagem para cada aula logo abaixo
								aAdd(aHead, {DtoC(dData), StrZero(Day(dData), 2, 0), if(lJCGItem,0,A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, "", cCodProf)) })
								aAdd(aDatas,{DtoC(dData)})
							
								if lJCGItem //Se existir o campo JCG_ITEM na base
									//Busca as aulas existentes na grade para o dia da semana em questao
									aAulas 	:= Ac590Aula(cCodCur, cPerLet, cHabili, cTurma, cDiscip, dData, cSubTur, cCodProf)
									aAux 	:= {}
								
									for J:=1 to len(aAulas)
										cAula := aAulas[J]
										If nPosAula > 0   
											// Se existir aula especifica, verifica horario da aula especifica
											If aScan(aAulaEsp, { |x| dData = stod( x[2] ) .and. ( x[3] + " - " + x[4] ) $ cAula   }   ) > 0
												//Conta o limite de faltas permitido para apontamento para a aula em questao
												nQtdLimFal := A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, SubStr(cAula,1,nTam), cCodProf)
												aAdd( aAux, {cAula, nQtdLimFal } )
										    EndIf
										Else 
											//Conta o limite de faltas permitido para apontamento para a aula em questao
											nQtdLimFal := A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, SubStr(cAula,1,nTam), cCodProf)
											aAdd( aAux, {cAula, nQtdLimFal } )
										EndIf
									next J
								
									aAdd(aHead[len(aHead)], aAux)
								endif
							
							EndIf
					
//						endif 
					EndIf	
					
				EndIf
				dData++
			next i
		
		else //Tratamento para Grade Diaria

			dbSelectArea("JD2")
			
			cQuery := "SELECT DISTINCT JD2_DATA, JD2_AULA, JD2_HORA1, JD2_HORA2 "
			cQuery += "  FROM " + RetSQLName("JD2")
			cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
			cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
			cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
			cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
			cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
			cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
			cQuery += "   AND JD2_DATA BETWEEN '"+dToS(FirstDay(dData))+"' AND '"+dToS(LastDay(dData))+"'"
			if lSubTur .and. !empty(cSubTur)
				cQuery += "      AND JD2_SUBTUR = '"+cSubTur+"'"
			endif
			if JCH->( FieldPos("JCH_MATPRF") ) > 0 .and. !empty(cCodProf)
				cQuery += "      AND JD2_MATPRF = '"+cCodProf+"'"
			endif
			cQuery += "   AND JD2_AULA <> ' ' " 
			cQuery += "   AND JD2_REALIZ <> '2'"
			cQuery += "   AND D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY JD2_DATA, JD2_AULA"
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
			
			While (cAlias)->( !Eof() )
				
				dData := sToD((cAlias)->JD2_DATA)
				
				//Verifica se nao eh feriado
				if aScan( aDayOff, {|x| dData >= x[1] .and. dData <= x[2]} ) == 0 //Verifica se esta data eh um dia letivo
					
					//Conta o limite de faltas permitido para apontamento para a aula em questao
					nQtdLimFal := A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, dData, cSubTur, (cAlias)->JD2_AULA, cCodProf)
					cAula := (cAlias)->JD2_AULA+" - "+(cAlias)->JD2_HORA1+" - "+(cAlias)->JD2_HORA2

                    if dDtAnt == dData
						aAdd( aHead[len(aHead)][4], { cAula, nQtdLimFal } )
                    else
	                    dDtAnt := dData
						aAdd(aHead, {DtoC(dData), StrZero(Day(dData), 2, 0), nQtdLimFal, { { cAula, nQtdLimFal } } })
						aAdd(aDatas,{DtoC(dData)})
					endif

				endif
				
				(cAlias)->( dbSkip() )
			End
			
			(cAlias)->( dbCloseArea() )
			dbSelectArea("JCG")
			
		endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³2=Apont. Mensal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Elseif JAR->JAR_APFALT == "2"
		dData1 :=  JAR->JAR_DATA1
		dData2 :=  JAR->JAR_DATA2
		
		// -->	nMeses calcula o numero de meses existentes entre o inicio do periodo e o fim
		nMeses		:= 1 + ((Year(dData2)*12) + Month(dData2)) - ((Year(dData1)*12) + Month(dData1))
		
		for i := 0 to if(nMeses > 1, nMeses-1, 0)	// Seguranca contra datas finais menores que datas iniciais.
			if i < 17
				if Month(dData1) + i <= 12
					cMesAux 	:= StrZero(Month(dData1)+i, 2)
					cDescMes 	:= aMeses[Month(dData1)+i]
				else
					cMesAux 	:= StrZero(Month(dData1)+i-12, 2)
					cDescMes 	:= aMeses[Month(dData1)+i-12]
				endif
				
				//Controla virada de ano, caso ocorrer
				if val(cMesAux) < nMesAnt .or. empty(cAnoAux)
					cAnoAux := StrZero( if(empty(cAnoAux),Year(dData1),val(cAnoAux)+1) ,4)
				endif
				
				nMesAnt := val(cMesAux)
				
				if cGrade == "2" //Grade Diaria
					//Verifica se existe aula cadastrada para o mes em questao
					cQuery := " SELECT DISTINCT JD2_DATA, JD2_AULA, JD2_HORA1, JD2_HORA2"
					cQuery += "  FROM " + RetSQLName("JD2")
					cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
					cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
					cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
					cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
					cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
					cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
					cQuery += "   AND JD2_DATA BETWEEN '"+dToS(FirstDay(cToD("01/"+cMesAux+"/"+cAnoAux)))+"' AND '"+dToS(LastDay(cToD("01/"+cMesAux+"/"+cAnoAux)))+"'"
					if lSubTurma
						cQuery += "   AND JD2_SUBTUR = '"+cSubTur+"'"
					endif
					if lJCGMatPrf
						cQuery += "   AND JD2_MATPRF = '"+cCodProf+"'"
					endif
					cQuery += "   AND JD2_REALIZ <> '2'"
					cQuery += "   AND D_E_L_E_T_ = ' '"
					
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .t., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
					
					if (cAlias)->( !Eof() ) //Se existir aula cadastrada para o mes em questao
						aAdd(aHead, {cDescMes, cMesAux, A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, LastDay(ctod("28/"+cMesAux+"/"+cAnoAux)), cSubTur, "", cCodProf) })
						aAdd(aDatas,{"28/"+cMesAux+"/"+cAnoAux})
						nMesAux++
					endif
					
					(cAlias)->( dbCloseArea() )
					dbSelectArea("JCG")
				else
					aAdd(aHead, {cDescMes, cMesAux, A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, LastDay(ctod("28/"+cMesAux+"/"+cAnoAux)), cSubTur, "", cCodProf) })
					aAdd(aDatas,{"28/"+cMesAux+"/"+cAnoAux})
					nMesAux++
				endif
				
			else
				exit
			Endif
		next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³3=Apont. Periodo Letivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Elseif JAR->JAR_APFALT == "3"
		aAdd(aHead, {DtoC(JAR->JAR_DATA2), StrZero(Day(JAR->JAR_DATA2), 2, 0), A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, CTOD("  /  /  "), cSubTur, "", cCodProf) })
		aAdd(aDatas,{DtoC(JAR->JAR_DATA2)})
		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³4=Apont. Por Avaliacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	else
		cTipNota   :=   WebTipoNota(cCodCur, cPerLet, cDiscip, cHabili) //Busca o Tipo da Nota para fazer o apontamento da Falta
		aDatasAva  :=   WebPerAval(cCodCur, cPerLet, cDiscip, cTipNota, cHabili) // Busca as Datas das Avaliações
		if len(aDatasAva) > 0
			
			//Calcula quantas faltas podem ser apontadas
			nQtdLimFal := A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTipo, CTOD("  /  /  "), cSubTur, "", cCodProf)
			nCont:=len(aDatasAva)
			
			for x:=1 to nCont
				cMesFinal := substr(aDatasAva[x][1],5,2)
				aAdd(aHead, {aDatasAva[x][1], cMesFinal, aDatasAva[x][2], aDatasAva[x][5], nQtdLimFal })
			next
		endif
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe lote de apontamentos aguardando confirmacao.³
//³Caso exista, retorna o array pronto para o envio do e-mail.    ³
//³                                                               ³
//³Se lRelat for verdadeiro, nao executa a verificacao.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JCV")	// Lotes de Apontamentos de Faltas
dbSetOrder(2)		// JCV_FILIAL+JCV_CODCUR+JCV_PERLET+JCV_TURMA+JCV_DISCIP+JCV_CODLOC+JCV_OK

if !lRelat
	cQuery := " SELECT JCV.JCV_LOTE, JCV_OK,  JCW.JCW_NUMRA, JCW.JCW_OK "
	cQuery += " FROM " + RetSqlName("JCV") + " JCV, " +  RetSqlName("JCW") + " JCW "
	cQuery += " WHERE JCV.JCV_FILIAL = '" + xFilial("JCV") + "' "
	cQuery += " AND   JCW.JCW_FILIAL = '" + xFilial("JCW") + "' "
	if ! lLocal
		
		cQuery += " AND JCV.JCV_CODCUR = '" + cCodCur + "'"
		cQuery += " AND JCV.JCV_PERLET = '" + cPerLet + "'"
		cQuery += " AND JCV.JCV_HABILI = '" + cHabili + "'"
		cQuery += " AND JCV.JCV_TURMA = '" + cTurma + "'"
		
	endif
	
	cQuery += " AND JCV.JCV_DISCIP = '" + cDiscip + "'"
	cQuery += " AND JCV.JCV_CODLOC = '" + cCodLoc + "'"
	if !lCoord
		cQuery += " AND RTRIM(LTRIM(JCV_MATPRF)) = '" + Alltrim(cCodProf) + "' "
	endif
	cQuery += " AND JCV.JCV_OK <> '2' "
	cQuery += " AND JCV.D_E_L_E_T_ = ' ' "
	cQuery += " AND JCW.JCW_LOTE = JCV.JCV_LOTE "
	cQuery += " AND JCW.D_E_L_E_T_ = ' ' "
	
	OPEN QUERY cQuery ALIAS "CurLotFal"
	
	
	// verifica as ocorrencias onde há apontamento de faltas
	// a descricao do texto em asterisco (*) indica ao aph q esta eh uma mensagem especial e devera
	// portanto ter um tratamento específico
	
	While ! CurLotFal->( Eof() )
		If Empty(CurLotFal->JCV_OK)
			AADD(aItemLote,{CurLotFal->JCW_NUMRA,"***Bloqueado, as faltas não foram confirmadas via EMAIL"})
		Else
			AADD(aItemLote,{CurLotFal->JCW_NUMRA,"***Bloqueado, aguardando que o sistema disponibilize as faltas"})
		Endif
		CurLotFal->(dbskip())
	End
	
	If !CurLotFal->(Eof())
		aReturn		:= ACAW590Eml(JCV->JCV_LOTE)
		Return aReturn
	Endif
	
	CLOSE QUERY "CurLotFal"
endif
//Abre Area na tabela de Notas
DbSelectArea("JCH")

// Adiciona o cabecalho aa matriz de retorno
aAdd(aReturn[2], aClone(aHead))

// --- chamada da função genérica de turma --------------------------------------------------
lDepende := .T. // Trazer alunos dependentes ?
aTurma := AcRetAluDi(cCodCur, cPerlet, cTurma, cDiscip, cNumRa, lDepende, cHabili, Iif( lCoord, "", cCodProf ), cDiaSem, .T., cSubTur )

for nIndex := 1 to len(aTurma)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nos casos onde Existe o Campo para inclusão de Abono de Faltas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if JCH->( FieldPos("JCH_ABNQTD") ) > 0
		lAbono := .T.
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existe campo de Abono de Faltas para posterior edição na array hipersite³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lAbono
		aHead	:= Array(len(aReturn[2][1])+4) 
	else
		aHead	:= Array(len(aReturn[2][1])+3)
	endif
	
	aHead[1]	:= Alltrim(aTurma[nIndex][1])
	aHead[2]	:= Alltrim(aTurma[nIndex][2])
	aHead[3]	:= Alltrim(aTurma[nIndex][9])
	aHead[4]	:= Alltrim(aTurma[nIndex][3])
	aHead[5]	:= .F.						// Ate aqui nao tem dados a serem editados
	
	// verifica se o aluno corrente ( cursor ) esta aguardando confirmacao do email ou do sistema
	nPosLote := aScan( aItemLote, { |y| y[1] == aTurma[nIndex, 1] } )
	// carrega a descricao da situacao com a descricao do
	if nPosLote > 0 // existe o RA do aluno no array do aItemLote - Aguardando Confirmaçao
		cDescSit := aItemLote[nPosLote][2]
	endif
	
	
	// dDataSeek inicia com o ultimo dia do primeiro mes do periodo letivo.
	// verifica o tipo de apontamento para trazer o valor digitado
	
	dbSelectArea("JCH")	// Apontamento de Faltas x Aluno
	
	if FieldPos("JCH_MATPRF") > 0 
		dbSetOrder(4)	// JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+CH_TURMA+ DTOS(JCH_DATA)+JCH_DISCIP+JCH_MATPRF+JCH_HORA1
	elseif FieldPos("JCH_ITEM") > 0 	
		dbSetOrder(5)
	else
		dbSetOrder(1)	// JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_TURMA+ DTOS(JCH_DATA)+JCH_DISCIP+JCH_HORA1
	endif
	
	dDataSeek	:= LastDay(JAR->JAR_DATA1)
	dLastPer    := JAR->JAR_DATA2
	
	// verifica qual eh o tipo de apontamento para falta :::::::::::::::::::::::::::
	if cTipo == "1" // APONTAMENTO DIÁRIO
		
		for i := 1 to len(aDatas)
			dDataSeek := CTOD(aDatas[i][1])
			
			if FieldPos("JCH_MATPRF") > 0 
				dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+dtos(dDataSeek)+left(aTurma[nIndex][6]+space(15),15)+cCodProf)
			else
				dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+dtos(dDataSeek)+aTurma[nIndex][6])
			endif
			
			if Found()
				aHead[5+i] 		:= Alltrim(Str(JCH->JCH_QTD))
				aHead[5]   		:= .T.			// Ja tem dados a serem editados
				aHead[5+i+1]	:= cDescSit
			else
				aHead[5+i] 		:= if(dDataSeek > LastDay(dDatabase), "-", " ")
				aHead[5+i+1]	:= cDescSit
			endif		
			
			If Alltrim(Str(JCH->JCH_QTD))=="0"
				//Nos casos onde existe apontamento de Abono de Faltas
				if lAbono
					aHead[5+i+2] := " "
				endif 
			endif
			
		next i
		
		
	elseif cTipo=="2" // APONTAMENTO MENSAL
		nMeses := nMesAux
		dDataSeek := LastDay(CTOD(aDatas[1][1]))
		for i := 0 to nMeses-1
			if i < 18
			    // Caso haja algum apontamento para o aluno, nao podera liberar edicao ate desbloquei pelo professor
			    // portanto foi acrescentado o tratamento do NPOSLOTE == 0 (nao ha bloqueio) neste IF
				if FieldPos("JCH_MATPRF") > 0 
					dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+dtos(dDataSeek)+left(aTurma[nIndex][6]+space(15),15)+cCodProf)
				else
					dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+dtos(dDataSeek)+aTurma[nIndex][6])
				endif
	
				if Found()
					nPosLote := 0 
					aHead[6+i]	:= Alltrim(Str(JCH->JCH_QTD))
					aHead[5]		:= .T.			// Ja tem dados a serem editados
					aHead[6+i+1]	:= cDescSit
				else
					aHead[6+i]	:= if(dDataSeek > LastDay(dDatabase), "-", " ")
					aHead[5+i+1]	:= cDescSit
				endif
			endif                                               
			// Ultimo Dia do Mês + 28 == Ultimo Dia do Mês Seguinte
			dDataSeek	:= LastDay(dDataSeek + 28)              
			
			//Caso o mês selecionado seja o final do período letivo, pegar o ultimo dia do período letivo e não
			//o ultimo dia do mês de apontamento.
			If Month(dDataSeek) == Month(JAR->JAR_DATA2)  
				dDataSeek	:= JAR->JAR_DATA2  
			Endif
			
		next i
		
	elseif cTipo=="3"//Apont. Periodo Letivo
	
		dDataSeek	:=  CTOD(aDatas[1][1])

		if FieldPos("JCH_MATPRF") > 0 
			dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+dtos(dDataSeek)+left(aTurma[nIndex][6]+space(15),15)+cCodProf)
		else
			dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+dtos(dDataSeek)+aTurma[nIndex][6])
		endif

		if Found()
			aHead[5]	:= .T.			// Ja tem dados a serem editados
			aHead[6]	:= Alltrim(Str(JCH->JCH_QTD))
			aHead[7]	:= cDescSit
			//Nos casos onde existe apontamento de Abono de Faltas
			if lAbono
				aHead[8] := Alltrim(Str(JCH->JCH_ABNQTD)) 								
			endif 
		else
			aHead[5]	:= .F.
			aHead[6]	:= " "
			aHead[7]	:= cDescSit  
			//Nos casos onde existe apontamento de Abono de Faltas
			if lAbono
				aHead[8] := " "
			endif 
		endif
		
	else // Avaliação
		
		nContDt:=len(aDatasAva)
		if nContDt > 0
			
			For i := 0 to nContDt-1
				
				if FieldPos("JCH_MATPRF") > 0 
					dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+aDatasAva[i+1][1]+left(aTurma[nIndex][6]+space(15),15)+cCodProf)
				else
					dbSeek(xFilial("JCH")+aTurma[nIndex][1]+aTurma[nIndex][3]+aTurma[nIndex][4]+aTurma[nIndex][13]+aTurma[nIndex][5]+aDatasAva[i+1][1]+aTurma[nIndex][6])
				endif
		
				if Found()
					aHead[6+i] 		:= Alltrim(Str(JCH->JCH_QTD))
					aHead[5]		:= .T.			// Ja tem dados a serem editados
					aHead[6+i+1]	:= cDescSit
				else      
					aHead[6+i] 		:= if(ctod(substr(aDatasAva[i+1][3],7,2) +"/"+substr(aDatasAva[i+1][3],5,2)+"/"+substr(aDatasAva[i+1][3],1,4)) >= dDatabase, " ", "-")
					aHead[6+i+1]	:= cDescSit
				endif
				
			Next i
		Endif
	endif
	
	
	// Adiciona os dados deste aluno no array de retorno
	if aScan(aReturn[2], {|x| x[1] == aHead[1]}) == 0
		aAdd(aReturn[2], aClone(aHead))
	endif
	cDescSit:= ""
next nIndex

if len(aReturn[2]) > 1
	aReturn[1] := "4A"
else
	aReturn[1] := "4C"
	aReturn[2] := {}
endif

RestArea(aArea)
Return aReturn


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590EmlºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma matriz contendo os dados referentes ao lote de    º±±
±±º          ³apontamentos solicitado.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Numero de Lote                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Array com 12 posicoes: a primeira posicao do array sera uma º±±
±±º          ³string informando o status da funcao, podendo ser           º±±
±±º          ³ aRet[1] = 6A - Sucesso.                                    º±±
±±º          ³                Neste caso, o retorno tem o formato aRetA   º±±
±±º          ³ aRet[1] = 6B - Este lote ja foi confirmado.                º±±
±±º          ³ aRet[1] = 6C - Lote nao encontrado.                        º±±
±±º          ³ aRet[1] = 6D - Erro (outros)                               º±±
±±º          ³                Nestes 3 casos, vide o formato aRetB        º±±
±±º          ³------------------------------------------------------------º±±
±±º          ³ Array de retorno aRetA:                                    º±±
±±º          ³ aRetA[1]            String: Status de Retorno              º±±
±±º          ³ aRetA[2]            String: Numero do Lote criado          º±±
±±º          ³ aRetA[3]            String: Codigo do Curso                º±±
±±º          ³ aRetA[4]            String: Descricao do Curso             º±±
±±º          ³ aRetA[5]            String: Ano Letivo                     º±±
±±º          ³ aRetA[6]            String: Periodo Letivo                 º±±
±±º          ³ aRetA[7]            String: Turma                          º±±
±±º          ³ aRetA[8]            String: Codigo da Disciplina           º±±
±±º          ³ aRetA[9]            String: Descricao da Disciplina        º±±
±±º          ³ aRetA[10]           String: Local                          º±±
±±º          ³ aRetA[11]           String: Check Key para link do e-mail  º±±
±±º          ³ aRetA[12]           Array: Grade de Faltas deste Lote      º±±
±±º          ³   aRetA[12,1]       Array: Primeiro valor apontado         º±±
±±º          ³     aRetA[12,1,1]   String: RA do primeiro valor           º±±
±±º          ³     aRetA[12,1,2]   String: Mes de apontamento             º±±
±±º          ³     aRetA[12,1,3]   String: Valor Apontado (num de faltas) º±±
±±º          ³     aRetA[12,1,4]   String: Nome do Aluno                  º±±
±±º          ³   aRetA[12,N]       Array: Enesimo valor apontado          º±±
±±º          ³     aRetA[12,N,1]   String: RA do enesimo valor            º±±
±±º          ³     aRetA[12,N,2]   String: Mes de apontamento             º±±
±±º          ³     aRetA[12,N,3]   String: Valor Apontado (num de faltas) º±±
±±º          ³     aRetA[12,N,4]   String: Nome do Aluno                  º±±
±±º          ³------------------------------------------------------------º±±
±±º          ³ Array de retorno aRetB:                                    º±±
±±º          ³ aRetB[1]            String: Status de Retorno              º±±
±±º          ³ aRetB[2]            Nulo                                   º±±
±±º          ³ aRetB[3]            Nulo                                   º±±
±±º          ³ aRetB[4]            Nulo                                   º±±
±±º          ³ aRetB[5]            Nulo                                   º±±
±±º          ³ aRetB[6]            Nulo                                   º±±
±±º          ³ aRetB[7]            Nulo                                   º±±
±±º          ³ aRetB[8]            Nulo                                   º±±
±±º          ³ aRetB[9]            Nulo                                   º±±
±±º          ³ aRetB[10]           Nulo                                   º±±
±±º          ³ aRetB[11]           Nulo                                   º±±
±±º          ³ aRetB[12]           Array: Vazio                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite (para o envio de e-mail)     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo³20/06/06³----- ³Inclusao do parametro 14 no aRet para     ³±±
±±³Cinalli     ³        ³----- ³tratamento da sub-turma.				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Eml(cLote,cOpcao, aDatasava)
Local   aArea		:= GetArea()
Local   aReturn	    := Array(14)
Local   aGrade	    := {} 
Local 	lSubTurma	:= JCW->( FieldPos( "JCW_SUBTUR" ) ) > 0
Local	cSubTur		:= ""
Local   lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
Local   cTipNota    := ""

Default cOpcao      := "" // Usado para verificar o tipo de lancamento de faltas (1=Diario; 2=Mensal; 3=Periodo Letivo; 4=Avaliacao)
Default aDatasava   := {} // utilizado para buscar as descrições das avaliações (1ºGQ, 2ºGQ)

aReturn[1] := "6D"	// Erro (outros)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLote := Padr(cLote, TamSX3("JCV_LOTE")[1])

dbSelectArea("JCV")	// Lotes de Apontamentos de Faltas
dbSetOrder(1)		// Filial + Lote + Status
if !dbSeek(xFilial()+cLote)
	
	aReturn[1] := "6C"
	
elseif !Empty(JCV_OK) .AND. ( HttpSession->lSendMail == nil .or. HttpSession->lSendMail )
	
	aReturn[1] := "6B"
	
else
	
	dbSelectArea("JAR")	// Curso Vigente x Periodos
	dbSetOrder(1)		// JAR_FILIAL+JAR_CODCUR+JAR_PERLET
	dbSeek(xFilial()+JCV->JCV_CODCUR+JCV->JCV_PERLET+JCV->JCV_HABILI)
	
	cOpcao := JAR->JAR_APFALT //Tipo de Apontamento de falta (1=Diario; 2=Mensal; 3=Periodo Letivo; 4=Avaliacao)
	
	if cOpcao == "4" //4=Apont. por Avaliacao
		if len(aDatasava) == 0
			cTipNota   :=   WebTipoNota(JCV->JCV_CODCUR, JCV->JCV_PERLET, JCV->JCV_DISCIP, JCV->JCV_HABILI) //Busca o Tipo da Nota
			aDatasAva  :=   WebPerAval(JCV->JCV_CODCUR, JCV->JCV_PERLET, JCV->JCV_DISCIP, cTipNota, JCV->JCV_HABILI) // Busca as Datas das Avaliações			
		endif
	endif
	
	dbSelectArea("JAH")	// Curso Vigente
	dbSetOrder(1)		// JAH_FILIAL+JAH_CODIGO
	dbSeek(xFilial()+JCV->JCV_CODCUR)
	
	dbSelectArea("JAE")	// Disciplinas
	dbSetOrder(1)		// JAE_FILIAL+JAE_DISCIP
	dbSeek(xFilial()+JCV->JCV_DISCIP)
	
	dbSelectArea("JCW")	// Itens de Lotes de Apontamentos de Faltas
	dbSetOrder(1)		// Filial + Lote + Aluno + Data
	dbSeek(xFilial()+JCV->JCV_LOTE)
	
	cSubTur	:= Iif(lSubTurma,JCW->JCW_SUBTUR, "")	
	
	while !eof() .and. JCW_FILIAL+JCW_LOTE == xFilial()+JCV->JCV_LOTE
		
		if !Empty(JCW_OK) .AND. ( HttpSession->lSendMail == nil .or. HttpSession->lSendMail )
			dbSkip()
			loop
		endif
		
		dbSelectArea("JA2")	// Alunos
		dbSetOrder(1)		// Filial + RA
		dbSeek(xFilial()+JCW->JCW_NUMRA)
		
		dbSelectArea("JCW")
		if lJCGItem
			aAdd(aGrade, { JCW_NUMRA, JCW_DATA, JCW_ITEM, Alltrim(Str(JCW_QTD, 3, 0)), JA2->JA2_NOME, aDatasava, JCW_CODCUR, JCW_PERLET, JCW_TURMA })
		else
			aAdd(aGrade, { JCW_NUMRA, JCW_DATA, Alltrim(Str(JCW_QTD, 3, 0)), JA2->JA2_NOME, aDatasava, JCW_CODCUR, JCW_PERLET, JCW_TURMA })			    
		endif
		
		dbSkip()
		
	end
	
	aReturn[1]	:= "6A"
	aReturn[2]	:= JCV->JCV_LOTE
	aReturn[3]	:= JCV->JCV_CODCUR
	aReturn[4]	:= JAH->JAH_DESC
	aReturn[5]	:= JAR->JAR_ANOLET
	aReturn[6]	:= JCV->JCV_PERLET
	aReturn[7]	:= JCV->JCV_TURMA
	aReturn[8]	:= JCV->JCV_DISCIP
	aReturn[9]	:= JAE->JAE_DESC
	aReturn[10]	:= JCV->JCV_CODLOC
	aReturn[11]	:= JCV->JCV_CHECK
	aReturn[12]	:= aClone(aGrade)
	aReturn[13]	:= JCV->JCV_HABILI
	aReturn[14]	:= if( lSubTurma, cSubTur, "" )
	
	
endif

RestArea(aArea)
Return aReturn

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590GrvºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma matriz contendo os dados referentes ao lote de    º±±
±±º          ³apontamentos solicitado.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Codigo do Curso                                  º±±
±±º          ³. ExpC02 : Periodo Letivo                                   º±±
±±º          ³. ExpC03 : Turma                                            º±±
±±º          ³. ExpC04 : Codigo da Disciplina                             º±±
±±º          ³. ExpC05 : Codigo do Local                                  º±±
±±º          ³. ExpC06 : Motivo da Alteracao, em caso de alteracao        º±±
±±º          ³. ExpA07 : Array com a grade dos apontamentos               º±±
±±º          ³  . ExpA07[n][1] : RA do aluno                              º±±
±±º          ³  . ExpA07[n][2] : Mes de Apontamento                       º±±
±±º          ³  . ExpA07[n][3] : Quantidade de Faltas                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Array: Vide retorno da funcao ACAW590Eml()                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Grv(cCodCur, cPerLet, cTurma, cDiscip, cCodLoc, cMotivo, aGrade, cOpcao, cHabili, cSubTur, cType)

local aArea		:= GetArea()
local aReturn	:= ACAW590Eml("")
local aDatas	:= {}
local dData		:= ctod(space(8))
local cCheck	:= ACAWCheck(TamSX3("JCV_CHECK")[1])
local i         := 0
local cLote
local nSaveSX8  := GetSX8Len()
local nTamGrade	:= 0		// Tamanho do vetor das faltas da grade
local lSubTurma := JCW->( FieldPos( 'JCW_SUBTUR' ) ) > 0
local cAbonoInt := ""
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
Local lJCGMatprf	:= JCG->( FieldPos( "JCG_MATPRF" ) ) > 0


Default cOpcao  := ""
Default cHabili := ""
Default cSubTur := ""
Default cType   := ""

//Busca o Tipo de Apontamento de falta (1=Diario; 2=Mensal; 3=Periodo Letivo; 4=Avaliacao)
cOpcao  := ACAW590Tip(cCodCur, cPerlet, cHabili)

aReturn[1] := if(Empty(cMotivo), "1B", "2B")	// Erro na Gravacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! Empty(cCodCur) .and. ! Empty(cPerLet) .and. ! Empty(cTurma)
	cCodCur	:= Padr(cCodCur, TamSX3("JAR_CODCUR")[1])
	cPerLet	:= Padr(cPerLet, TamSX3("JAR_PERLET")[1])
	cHabili	:= Padr(cHabili, TamSX3("JC7_HABILI")[1])
	cTurma 	:= Padr(cTurma , TamSX3("JC7_TURMA" )[1])
endif
cDiscip	:= Padr(cDiscip, TamSX3("JC7_DISCIP")[1])
cCodLoc	:= Padr(cCodLoc, TamSX3("JC7_CODLOC")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula os ultimos dias de cada mes do periodo para gravar³
//³a data de apontamento.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAR")	// Curso Vigente x Periodo Letivo
dbSetOrder(1)		// JAR_FILIAL+JAR_CODCUR+JAR_PERLET
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³o array aGrade esta sendo usado no seek nos casos em que o apontamento³
//³foi feito para várias turmas na mesma tela                            ³
//³Melhoria : VANZOLINI                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if ! Empty(cCodCur)
	dbSeek(xFilial()+cCodCur+cPerLet+cHabili)
else
	// assumir o 1º curso para fazer o seek
	dbSeek(xFilial()+aGrade[1][5]+aGrade[1][6])
endif

// -->	nMeses calcula o numero de meses existentes entre o inicio do periodo e o fim
nMeses	:= 1 + ((Year(JAR->JAR_DATA2)*12) + Month(JAR->JAR_DATA2)) - ((Year(JAR->JAR_DATA1)*12) + Month(JAR->JAR_DATA1))

// Ajusta dData para o ultimo dia do primeiro mes do periodo
dData	:= LastDay(JAR->JAR_DATA1)



for i := 1 to if(nMeses > 0, nMeses, 1)	// Seguranca contra datas finais menores que datas iniciais. Vai saber...
	
	aAdd(aDatas, dData)
	dData := LastDay(dData + 28)
	
next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso abaixo, ocorre a mesma situacao informada acima.                       ³
//³O curso vem no array, caso o apontamento inserido foi feito pela tela por local³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cOpcao == "4" //falta por avaliação
	If ! Empty(cCodCur)
		cTipNota   :=   WebTipoNota(cCodCur, cPerLet, cDiscip, cHabili) //Busca o Tipo da Nota para fazer o apontamento da Falta
		aDatasAva  :=   WebPerAval(cCodCur, cPerLet, cDiscip, cTipNota, cHabili) // Busca as Datas das Avaliações
	Else
		cTipNota   :=   WebTipoNota(aGrade[1][5], aGrade[1][6], cDiscip,cHabili) //Busca o Tipo da Nota para fazer o apontamento da Falta
		aDatasAva  :=   WebPerAval(aGrade[1][5], aGrade[1][6], cDiscip, cTipNota,cHabili) // Busca as Datas das Avaliações
	Endif
endif


if len(aGrade) == 0
	
	Return aReturn
	
endif

//begin transaction

dbSelectArea("JCV")	// Lotes de Apontamentos
dbSetOrder(4)		// Filial + Check + Status

while dbSeek(xFilial()+cCheck+Space(1))
	cCheck	:= ACAWCheck(TamSX3("JCV_CHECK")[1])
end

JCV->( dbSetOrder(1) )	//JCV_FILIAL+JCV_LOTE+JCV_OK+DTOS(JCV_EMISS)
cLote := GetSXENum("JCV", "JCV_LOTE")
while JCV->( dbSeek( xFilial("JCV")+cLote ) )
	While (GetSX8Len() > nSaveSX8)
		ConfirmSX8()
	End
	cLote := GetSXENum("JCV", "JCV_LOTE")
end
While (GetSX8Len() > nSaveSX8)
	ConfirmSX8()	// Confirma a numeracao do Lote no semaforo
End
Begin transaction

dbSelectArea("JCV")	// Lotes de Apontamentos
RecLock("JCV", .T.)

JCV->JCV_FILIAL	:= xFilial()
JCV->JCV_LOTE	:= cLote
if !Empty(cCodCur) .AND. !Empty(cPerlet) .AND. !Empty(cTurma)
	JCV->JCV_CODCUR	:= cCodCur
	JCV->JCV_PERLET	:= cPerLet
	JCV->JCV_HABILI	:= cHabili
	JCV->JCV_TURMA	:= cTurma
endif
JCV->JCV_DISCIP	:= cDiscip
JCV->JCV_CODLOC	:= cCodLoc
JCV->JCV_OK		:= Space(1)
JCV->JCV_EMISS	:= dDatabase
JCV->JCV_CHECK	:= cCheck
JCV->JCV_MATPRF := Httpsession->prof_mat
JCV->JCV_HORA   := time()
// confirma o lote automatico, caso a opcao do sistema = "NAO ENVIAR EMAIL AO PROFESSOR"
if ( HttpSession->lSendMail <> nil .and. !HttpSession->lSendMail )
   JCV->JCV_OK	:= "1"
endif

// GRAVA SOMENTE SE EXISTIR MOTIVO
if ! Empty( cMotivo )
	// Grava o motivo no memo.
	MSMM(, TamSX3("JCV_MOTIVO")[1],, cMotivo, 1,,, "JCV", "JCV_MEMO1")
endif

If JCV->( FieldPos( 'JCV_SUBTUR' ) ) > 0 .And. ! Empty( cSubTur )
	JCV->JCV_SUBTUR := cSubTur
endif

msUnlock()

end transaction
dbSelectArea("JCW")

nTamGrade := len(aGrade)
for i := 1 to nTamGrade

	begin transaction
	
	RecLock("JCW", .T.)
	
	JCW->JCW_FILIAL	:= xFilial("JCW")
	JCW->JCW_LOTE	:= JCV->JCV_LOTE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se os parametros CodCur, Perlet, Turma estiverem em branco ou nulo     ³
	//³o apontamento foi feito por local, e os conteudos destes campos estarao³
	//³no array aGrade[]                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	if !Empty(cCodCur) .AND. !Empty(cPerLet) .AND. !Empty(cTurma)
		JCW->JCW_CODCUR	:= JCV->JCV_CODCUR
		JCW->JCW_PERLET	:= JCV->JCV_PERLET
		JCW->JCW_HABILI	:= JCV->JCV_HABILI
		JCW->JCW_TURMA	:= JCV->JCV_TURMA
	else
		JCW->JCW_CODCUR	:= iif(lJCGItem, aGrade[i][6], aGrade[i][5])
		JCW->JCW_PERLET	:= iif(lJCGItem, aGrade[i][7], aGrade[i][6])
		JCW->JCW_HABILI := iif(lJCGItem, aGrade[i][8], aGrade[i][7])
		JCW->JCW_TURMA	:= iif(lJCGItem, aGrade[i][9], aGrade[i][8])
	endif
	JCW->JCW_DISCIP	:= JCV->JCV_DISCIP
	JCW->JCW_CODLOC	:= JCV->JCV_CODLOC
	if ( HttpSession->lSendMail <> nil .and. !HttpSession->lSendMail )
		JCW->JCW_OK	 := ""    		
	endif
	JCW->JCW_NUMRA	:= aGrade[i][1]
	
	if cOpcao == "1" // lancamento diario
		//lancamento por diario
		JCW->JCW_DATA	:= CTOD(aGrade[i][2]+"/"+HttpSession->prof_fa_mes+"/"+HttpSession->prof_fa_ano)
	elseif cOpcao == "4"
		//lancamento por avaliação
		JCW->JCW_DATA	:= stod(aGrade[i][2])
		//aAdd(aReturn[2], aClone(aHead))
	elseif cOpcao == "3"
		//lancamento por período
		JCW->JCW_DATA	:= stod(aGrade[i][2])
	else
		//Mensal - 	Caso seja o mês de apontamento seja o final do período a Data de Apontamento deverá ser igual
		//			ao ultimo dia do período letivo.
		If Val(aGrade[i][2]) == Month(JAR->JAR_DATA2)  
			JCW->JCW_DATA	:= JAR->JAR_DATA2
		else
			JCW->JCW_DATA	:= aDatas[aScan(aDatas, { |x| Month(x) == Val(aGrade[i][2]) })]
		Endif
	endif

	If lJCGItem .and. cOpcao == "1"
		JCW->JCW_ITEM := Iif(Len(aGrade[i][3]) < TAMSX3("JCW_ITEM")[1],;	//condição
		                      StrZero(Val(aGrade[i][3]),TAMSX3("JCW_ITEM")[1]),;
		                      aGrade[i][3] )
	EndIf
	
	If lJCGMatprf
		JCW->JCW_MATPRF := Httpsession->prof_mat
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nas chamadas de Gravação pelo sistema insere o campo Abono como Zero³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !cType == "GRV"
		if JCH->( FieldPos("JCH_ABNQTD") ) > 0 .and. JCW->( FieldPos("JCW_ABONO") ) > 0   	   
			JCW->JCW_ABONO := iif(cOpcao == "1", aGrade[i][11], aGrade[i][10] )
		endif 
	else
		if JCH->( FieldPos("JCH_ABNQTD") ) > 0 .and. JCW->( FieldPos("JCW_ABONO") ) > 0  
			if !Empty(cCodCur) .AND. !Empty(cPerLet) .AND. !Empty(cTurma) 
				if cAbonoInt <> JCW->JCW_NUMRA	   
					JCW->JCW_ABONO := Posicione("JCH",1,xFilial("JCH")+JCW->JCW_NUMRA+JCW->JCW_CODCUR+JCW->JCW_PERLET+JCW->JCW_HABILI+JCW->JCW_TURMA+DTOS(JCW->JCW_DATA)+if( lJCGItem, JCW->JCW_ITEM,"" )+JCW->JCW_DISCIP,"JCH_ABNQTD")
					cAbonoInt := JCW->JCW_NUMRA	   
				endif
			else                                                   
				JCW->JCW_ABONO := 0
			endif
		endif 
	endif
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o Total de Abonos cadastrados no Site para posterior atualização ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !cType == "GRV"
		JCW->JCW_QTD := iif(cOpcao == "1", aGrade[i][4], aGrade[i][3])
	else                               
		JCW->JCW_QTD := iif(cOpcao == "1", aGrade[i][4], aGrade[i][3])
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravação de valores Totais de Faltas no momento das alterações inclusões pelo Hipersite³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !cType == "GRV"
		if JCH->( FieldPos("JCH_HISQTD") ) > 0 .and. JCW->( FieldPos("JCW_HISQTD") ) > 0
			JCW->JCW_HISQTD := JCW->JCW_QTD+JCW->JCW_ABONO
		endif
	else                                                                            
		if JCH->( FieldPos("JCH_HISQTD") ) > 0 .and. JCW->( FieldPos("JCW_HISQTD") ) > 0
			JCW->JCW_HISQTD := JCW->JCW_QTD
		endif
	endif
		
	JCW->JCW_CODAVA  := iif(len(aGrade[i]) > 3,iif(cOpcao == "1", aGrade[i][5], aGrade[i][4]),"")
	
	If lSubTurma .And. !Empty( cSubTur )
		JCW->JCW_SUBTUR := cSubTur
	EndIf            

	JCW->(msUnlock())
	end transaction 

	// gravar histórico, independente do motivo ( motivo em branco = inclusao )
	A590HisFaltas( "", .T., "", DTOC(JCW->JCW_DATA), cMotivo )
	
next i

if cOpcao == "4" //Apont. Por Avaliacao
	aReturn		:= ACAW590Eml(JCV->JCV_LOTE, cOpcao, aDatasava)
else //Apont. Periodo Letivo
	aReturn		:= ACAW590Eml(JCV->JCV_LOTE, cOpcao)
endif

aReturn[1]	:= if(Empty(cMotivo), "1A", "2A")

RestArea(aArea)
Return aReturn

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590ExcºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui um Lote de Apontamento de Faltas                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Lote                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String: Status da operacao, podendo ser:                    º±±
±±º          ³        5A: Sucesso                                         º±±
±±º          ³        5B: Lote ja confirmado nao pode ser excluido        º±±
±±º          ³        5C: Lote nao encontrado                             º±±
±±º          ³        5D: Erro (outros)                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Exc(cLote)
local aArea		:= GetArea()
local cReturn	:= "5D"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLote := Padr(cLote, TamSX3("JCV_LOTE")[1])

dbSelectArea("JCV")	// Lotes de Apontamento de Faltas
dbSetOrder(1)		// Filial + Lote + Status + Data
if !dbSeek(xFilial()+cLote)
	
	cReturn := "5C"
	
elseif !Empty(JCV_OK)
	
	cReturn := "5B"
	
else
	
	begin transaction
	
	dbSelectArea("JCW")	// Itens de Lotes de Apontamentos de Faltas
	dbSetOrder(1)		// Filial + Lote + RA
	while dbSeek(xFilial()+JCV->JCV_LOTE)
		RecLock("JCW", .F.)
		dbDelete()
		msUnlock()
	end
	
	dbSelectArea("JCV")
	RecLock("JCV", .F.)
	
	// Exclui o motivo do memo.
	MSMM(, TamSX3("JCV_MOTIVO")[1],,, 2,,, "JCV", "JCV_MEMO1")
	
	dbDelete()
	msUnlock()
	
	end transaction
	
	cReturn := "5A"
	
endif

RestArea(aArea)
Return cReturn

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590LotºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os lotes de apontamento de faltas pendentes para    º±±
±±º          ³um determinado professor.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Matricula do Professor                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Array com 2 posicoes: a primeira posicao do array sera uma  º±±
±±º          ³string informando o status da funcao, podendo ser           º±±
±±º          ³ aRet[1] = 8A - Sucesso.                                    º±±
±±º          ³                Neste caso, o retorno tem o formato aRetA   º±±
±±º          ³ aRet[1] = 8B - Erro (outros)                               º±±
±±º          ³                Neste caso, o retorno tem o formato aRetB   º±±
±±º          ³------------------------------------------------------------º±±
±±º          ³ Array de retorno aRetA:                                    º±±
±±º          ³ aRetA[1]            String: Status de Retorno              º±±
±±º          ³ aRetA[2]            Array: Lotes para este professor       º±±
±±º          ³   aRetA[2,n]        Array: Dados do enesimo lote           º±±
±±º          ³     aRetA[2,n,1]    String: Codigo do Professor            º±±
±±º          ³     aRetA[2,n,2]    String: Lote                           º±±
±±º          ³     aRetA[2,n,3]    String: Data do Lote                   º±±
±±º          ³     aRetA[2,n,4]    String: Codigo do Curso                º±±
±±º          ³     aRetA[2,n,5]    String: Descricao do Curso             º±±
±±º          ³     aRetA[2,n,6]    String: Periodo Letivo                 º±±
±±º          ³     aRetA[2,n,7]    String: Turma                          º±±
±±º          ³     aRetA[2,n,8]    String: Codigo da Disciplina           º±±
±±º          ³     aRetA[2,n,9]    String: Descricao da Disciplina        º±±
±±º          ³     aRetA[2,n,10]   String: Local                          º±±
±±º          ³------------------------------------------------------------º±±
±±º          ³ Array de retorno aRetB:                                    º±±
±±º          ³ aRetB[1]            String: Status de Retorno              º±±
±±º          ³ aRetB[2]            Array: Vazio                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Lot(cProf, lLocal, dDataFil)
local aArea		:= GetArea()
local aReturn	:= {"8B", {}}
Local cQuery	:= ""
Local dDataLim

Default lLocal := .F. // lancamento por local/unidade

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProf := Padr(cProf, TamSX3("JBL_MATPRF")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³se o apontamento foi feito pela pagina que permite o lancamento de varias turmas³
//³ao se clicar no local, o tratamento eh feito em cima da JCV                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! lLocal
	cQuery := " SELECT JCV.JCV_LOTE, JCV.JCV_CODCUR, JCV.JCV_EMISS, JCV.JCV_PERLET, JCV.JCV_HABILI, JCV.JCV_TURMA, "
	cQuery += " JCV.JCV_DISCIP, JCV.JCV_CODLOC, JAH.JAH_DESC, JAE.JAE_DESC "
	cQuery += " FROM " + RetSqlName("JCV") + " JCV, "
	cQuery += " " + RetSqlName("JAH") + " JAH, "
	cQuery += " " + RetSqlName("JAE") + " JAE "
	cQuery += " WHERE JCV.JCV_FILIAL = '" + xFilial("JCV") + "' "
	cQuery += " AND JCV.JCV_MATPRF = '" + cProf + "'"
	
	if ( HttpSession->lSendMail == nil .or. HttpSession->lSendMail )
		cQuery += " AND JCV.JCV_OK = '' " // Pendente de confirmação
	endif
	
	// caso tenha data como filtro, passar o parametro na query
	if !Empty(dDataFil)
		cQuery += " AND JCV.JCV_EMISS = "+valtosql( dDataFil )
	endif
	
	cQuery += " AND JCV.JCV_CODCUR <> '' " // qdo eh local separar os lotes
	cQuery += " AND JCV.D_E_L_E_T_ = ' ' "
	
	cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += " AND JAH.JAH_CODIGO = JCV.JCV_CODCUR "
	cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
	
	cQuery += " AND JAE.JAE_FILIAL = '" + xFilial("JAE") + "' "
	cQuery += " AND JAE.JAE_CODIGO = JCV.JCV_DISCIP "
	cQuery += " AND JAE.D_E_L_E_T_ = ' ' "
else
	cQuery := " SELECT JCV.JCV_LOTE, JCV.JCV_CODCUR, JCV.JCV_EMISS, JCV.JCV_PERLET, JCV.JCV_TURMA, "
	cQuery += " JCV.JCV_DISCIP, JCV.JCV_CODLOC "
	cQuery += " FROM " + RetSqlName("JCV") + " JCV "
	cQuery += " WHERE JCV.JCV_FILIAL = '" + xFilial("JCV") + "' "
	cQuery += " AND JCV.JCV_MATPRF = '" + cProf + "'"
	
	if ( HttpSession->lSendMail == nil .or. HttpSession->lSendMail )
		cQuery += " AND JCV.JCV_OK = '' " // Pendente de confirmação
	endif
	
	// caso tenha data como filtro, passar o parametro na query
	if !Empty(dDataFil)
		cQuery += " AND JCV.JCV_EMISS = "+valtosql( dDataFil )
	endif
	
	cQuery += " AND JCV.JCV_CODCUR = '' " // qdo eh local separar os lotes  ( cursos em branco )
	cQuery += " AND JCV.D_E_L_E_T_ = ' ' "
endif
     

OPEN QUERY cQuery ALIAS "CurLFaltas"

While !CurLFaltas->(Eof())
	// data limite será do periodo letivo
	dDataLim := Posicione("JAR",1,xFilial("JAR")+CurLFaltas->JCV_CODCUR+CurLFaltas->JCV_PERLET +CurLFaltas->JCV_HABILI,"JAR_DATA2") 
    
	If dDataBase <= dDataLim
		if ! lLocal
			aAdd(aReturn[2], {cProf, ;
			CurLFaltas->JCV_LOTE, ;
			CurLFaltas->JCV_EMISS, ;
			CurLFaltas->JCV_CODCUR, ;
			CurLFaltas->JAH_DESC, ;
			CurLFaltas->JCV_PERLET, ;
			CurLFaltas->JCV_HABILI, ;
			CurLFaltas->JCV_TURMA, ;
			CurLFaltas->JCV_DISCIP, ;
			CurLFaltas->JAE_DESC, ;
			CurLFaltas->JCV_CODLOC})
		else
			aAdd(aReturn[2], {cProf, ;
			CurLFaltas->JCV_LOTE, ;
			CurLFaltas->JCV_EMISS, ;
			CurLFaltas->JCV_CODCUR, ;
			"", ;
			CurLFaltas->JCV_PERLET, ;
			CurLFaltas->JCV_TURMA, ;
			CurLFaltas->JCV_DISCIP, ;
			"", ;
			CurLFaltas->JCV_CODLOC})
		endif
	EndIf	
	CurLFaltas->(DbSkip())
End

CLOSE QUERY "CurLFaltas"

aReturn[1] := "8A"

RestArea(aArea)
Return aReturn

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590CnfºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca um Lote de Apontamento de Faltas como Confirmado      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Check Key do Lote                                º±±
±±º          ³. ExpL01 : Flag para consulta ou confirmacao                º±±
±±º          ³           Quando .F., somente retorna o status do lote,    º±±
±±º          ³           Quanto .T., confirma realmente o lote.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String: Status da operacao, podendo ser:                    º±±
±±º          ³        3A: Sucesso / Lote ok                               º±±
±±º          ³        3B: Lote ja confirmado nao pode ser excluido        º±±
±±º          ³        3C: Lote nao encontrado                             º±±
±±º          ³        3D: Erro (outros)                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Cnf(cCheck, lConf)
local aArea		:= GetArea()
local cReturn	:= "3D"

default lConf	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLote := Padr(cCheck, TamSX3("JCV_CHECK")[1])

dbSelectArea("JCV")	// Lotes de Apontamento de Faltas
dbSetOrder(4)		// Filial + Check + Status
if !dbSeek(xFilial()+cCheck)
	
	cReturn := "3C"
	
elseif !Empty(JCV_OK)
	
	cReturn := "3B"
	
else
	
	if lConf
		begin transaction
		
		// Atualiza o status do Lote
		dbSelectArea("JCV")
		RecLock("JCV", .F.)
		JCV->JCV_OK	:= "1"
		msUnlock()
		
		end transaction
	endif
	
	cReturn := "3A"
	
endif

RestArea(aArea)
Return cReturn

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590ClnºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina os Lotes de Apontamento de Faltas expirados         º±±
±±º          ³Utiliza o parametro "MV_ACVLLOT" para calculo do prazo.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Empresa de Trabalho                              º±±
±±º          ³. ExpC02 : Filial de Trabalho                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Job do Servidor                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Cln(cEmpTrb, cFilTrb)
local dData	:= ctod(space(8))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o SX6 nao estiver aberto, eh necessario carregar o ambiente   ³
//³Neste caso a funcao esta sendo chamada por Job do Servidor.      ³
//³                                                                 ³
//³Se o ambiente estiver carregado (SX6 aberto), checa o status das ³
//³demais tabelas utilizadas pela rotina                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if select("SX6") == 0
	RPCSetType(3)  // Nao utilizar licenca
	PREPARE ENVIRONMENT EMPRESA cEmpTrb FILIAL cFilTrb TABLES "JCW", "JCV", "SYP"
else
	ChkFile("JCW")	// Lotes de Apontamento de Faltas
	ChkFile("JCV")	// Itens dos Lotes
	ChkFile("SYP")	// Base de campos Memo
endif

dData := dDatabase - GetMV("MV_ACVLLOT")

dbSelectArea("JCV")	// Lote de Apontamentos de Faltas
dbSetOrder(3)		// JCV_FILIAL+JCV_OK+DTOS(JCV_EMISS)
dbSeek(xFilial())
while !eof() .and. JCV_FILIAL == xFilial() .and. Empty(JCV_OK) .and. JCV_EMISS < dData
	ACAW590Exc(JCV_LOTE)	// Exclui o Lote
	dbSkip()
end

RpcClearEnv()	// Libera o Environment

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590AtuºAutor  ³Rafael Rodrigues    º Data ³  08/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza nas bases de faltas os apontamentos dos lotes      º±±
±±º          ³confirmados.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpA01 : Array com a seguinte estrutura                   º±±
±±º          ³  ExpC02[1] : Empresa de Trabalho                           º±±
±±º          ³  ExpC02[2] : Filial de Trabalho                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Job do Servidor                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Atu( aEmpTrb )
Local _aDataEsp := {"JCW", "JCV", "JCG", "JCH", "JD8", "JBQ", "JC7"}
Local cTipo     := ""
Local aAlunos   := {}
Local cTipoAval := ""
Local cNotaUni  := ""
Local nHdlLock       
Local lSubTurma := JCG->( FieldPos( 'JCG_SUBTUR' ) ) > 0 .and. JCW->( FieldPos( 'JCW_SUBTUR' ) ) > 0 .and. JCH->( FieldPos( 'JCH_SUBTUR' ) ) > 0
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
Local lJCGMatprf	:= JCG->( FieldPos( "JCG_MATPRF" ) ) > 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o SX6 nao estiver aberto, eh necessario carregar o ambiente   ³
//³Neste caso a funcao esta sendo chamada por Job do Servidor.      ³
//³                                                                 ³
//³Se o ambiente estiver carregado (SX6 aberto), checa o status das ³
//³demais tabelas utilizadas pela rotina                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If select("SX6") == 0
	RPCSetType(3)
	
	// Prepara o ambiente NO ERP, já abrindo as tabelas
	RpcSetEnv ( aEmpTrb[1], aEmpTrb[2],,,,,_aDataEsp)
endif

JCV->( dbSetOrder(3) )	// JCV_FILIAL+JCV_OK+DTOS(JCV_EMISS)
while JCV->( dbSeek( xFilial("JCV")+"1" ) )
	while JCV->( !eof() ) .and. JCV->JCV_OK == "1" .and. ( nHdlLock := msFCreate("FT"+Alltrim(JCV->JCV_LOTE)+".L"+aEmpTrb[1]) ) < 0
		JCV->( dbSkip() )
	End
	
	if JCV->JCV_OK <> "1"
		Exit
	endif
	
	aAlunos := {}
	
	JCW->( dbSetOrder(1) )	// Filial + Lote + RA
	JCW->( dbSeek( xFilial("JCW")+JCV->JCV_LOTE ) )
	
	// :: PESQUISAR QUAL EH O TIPO DE APONTAMENTO  -=-=-=--=
	cTipo := ACAW590Tip(JCW->JCW_CODCUR,JCW->JCW_PERLET,JCW->JCW_HABILI)
	
	JCG->( dbSetOrder(1) )	//JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_TURMA+DTOS(JCG_DATA)+JCG_DISCIP
	if JCG->( !dbSeek(xFilial("JCG")+JCW->(JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA+DTOS(JCW_DATA)+if( lJCGItem, JCW_ITEM,"" )+JCW_DISCIP ) ) ) 
		RecLock("JCG", .T.)
		JCG->JCG_FILIAL	:= xFilial("JCG")
		JCG->JCG_CODCUR	:= JCW->JCW_CODCUR
		JCG->JCG_PERLET	:= JCW->JCW_PERLET
		JCG->JCG_HABILI	:= JCW->JCW_HABILI
		JCG->JCG_TURMA	:= JCW->JCW_TURMA
		JCG->JCG_DISCIP	:= JCW->JCW_DISCIP
		JCG->JCG_TIPO	:= cTipo
		JCG->JCG_DATA	:= JCW->JCW_DATA
		JCG->JCG_CODAVA := JCW->JCW_CODAVA
		If lSubTurma
			JCG->JCG_SUBTUR := JCW->JCW_SUBTUR
		Endif                  
		
		if lJCGItem
			JCG->JCG_ITEM   := JCW->JCW_ITEM
		Endif                  
		
		if lJCGMatprf
			JCG->JCG_MATPRF   := JCW->JCW_MATPRF
		Endif                  
		
		JCG->(MsUnlock())
	endif
	
	while JCW->( !eof() ) .and. JCW->( JCW_FILIAL+JCW_LOTE ) == xFilial("JCW")+JCV->JCV_LOTE
		if !Empty(JCW->JCW_OK)
			JCW->( dbSkip() )
			loop
		endif
		
		JCH->( dbSetOrder(1) )	//JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP
		JCH->( dbSeek(xFilial()+JCW->JCW_NUMRA+JCW->JCW_CODCUR+JCW->JCW_PERLET+JCW->JCW_HABILI+JCW->JCW_TURMA+DTOS(JCW->JCW_DATA)+if( lJCGItem, JCW->JCW_ITEM,"" )+JCW->JCW_DISCIP) )
		while JCH->( !eof() ) .and. JCH->( JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+if( lJCGItem, JCH_ITEM,"" )+JCH_DISCIP ) == xFilial()+JCW->JCW_NUMRA+JCW->JCW_CODCUR+JCW->JCW_PERLET+JCW->JCW_HABILI+JCW->JCW_TURMA+DTOS(JCW->JCW_DATA)+if( lJCGItem,JCW->JCW_ITEM,"" )+JCW->JCW_DISCIP
		RecLock("JCH", .F.)
			MSMM( JCH->JCH_MEMO1,,,,2 )
			JCH->( dbDelete() )
			JCH->( msUnlock() )
			JCH->( dbSkip() )
		end
		
		RecLock("JCH", .T.)
		JCH->JCH_FILIAL	:= xFilial()
		JCH->JCH_NUMRA	:= JCW->JCW_NUMRA
		JCH->JCH_CODCUR	:= JCW->JCW_CODCUR
		JCH->JCH_PERLET	:= JCW->JCW_PERLET
		JCH->JCH_HABILI	:= JCW->JCW_HABILI
		JCH->JCH_TURMA	:= JCW->JCW_TURMA
		JCH->JCH_DATA	:= JCW->JCW_DATA
		JCH->JCH_DISCIP	:= JCW->JCW_DISCIP
		JCH->JCH_HORA1	:= "  :  "
		JCH->JCH_TIPO	:= "1"
		JCH->JCH_QTD	:= JCW->JCW_QTD
		JCH->JCH_CODAVA := JCW->JCW_CODAVA
		
		If lJCGItem
			JCH->JCH_ITEM := JCW->JCW_ITEM
		Endif 
				
		if lJCGMatprf
			JCH->JCH_MATPRF := JCW->JCW_MATPRF
		endif

     	cMemo := MSMM(JCV->JCV_MEMO1)
		
		if !Empty(cMemo)
			MSMM(, TamSX3("JCH_JUSTIF")[1],, cMemo, 1,,, "JCH", "JCH_MEMO1")
		endif
		
		JCH->( msUnlock() )
		
		// carregar o array que sera passado no acalcmedia
		// ------------------------------------------------
		JC7->( dbSetOrder(8) )	// Ordem: RA + Outro Curso + Outro Periodo + Outra Turma + Disciplina
		If JC7->(dbSeek(xFilial("JC7") + JCH->JCH_NUMRA + JCH->JCH_CODCUR + JCH->JCH_PERLET + JCH->JCH_HABILI + JCH->JCH_TURMA + JCH->JCH_DISCIP))
			aadd(aAlunos,{JCH->JCH_NUMRA,"1"})
		Else
			aadd(aAlunos,{JCH->JCH_NUMRA,"2"})
		EndIf
		
		RecLock("JCW", .F.)
		JCW->JCW_OK	:= "2"
		JCW->( msUnlock() )
		JCW->( dbSkip() )
		
	end
	
	// Atualiza o status do Lote
	RecLock("JCV", .F.)
	JCV->JCV_OK	:= "2"
	JCV->( msUnlock() )
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a reprovacao de falta for por curso, devera chamar³
	//³o calculo da media para todas as disciplinas         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/    
	If Posicione("JAR",1,xFilial("JAR")+JCH->(JCH_CODCUR + JCH_PERLET + JCH_HABILI), "JAR_FALTAS") == "2"
		JAS->(DbSetOrder(1))
		If JAS->(DbSeek(xFilial("JAS")+ M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI))
			While JAS->(!Eof()) .And. JAS->(JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI) == xFilial("JAS")+ M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI
				cNotaUni := Posicione("JAS",2,xFilial("JAS")+JCG->JCG_CODCUR+JCG->JCG_PERLET+JCG->JCG_HABILI+JAS->JAS_CODDIS, "JAS_TIPNOT")
				AcaCalcMedia( JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_HABILI, JCG->JCG_TURMA,JAS->JAS_CODDIS, aAlunos, cTipoAval,.T., 3)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³verifica se o aluno informado esta em um curso que promove cursando e o mesmo ja esta no periodo     ³
				//³superior a que esta apontando a nota.                                                                ³
				//³Se o mesmo estiver nessa condição devera ser verificado se se ele esta reprovado, caso esteja deverá ³
				//³ser retirado ele do periodo superior a esse e reprovalo, ou coloca-lo como cursando somente DEP      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ACRepCursa(JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_HABILI, JCG->JCG_TURMA,JAS->JAS_CODDIS, aAlunos)
		    	JAS->(DbSkip())
			End
		Endif
	Else
		cNotaUni := Posicione("JAS",2,xFilial("JAS")+JCG->JCG_CODCUR+JCG->JCG_PERLET+JCG->JCG_HABILI+JCG->JCG_DISCIP, "JAS_TIPNOT")	
		AcaCalcMedia( JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_HABILI, JCG->JCG_TURMA,JCG->JCG_DISCIP, aAlunos, cTipoAval,.T., 3)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o aluno informado esta em um curso que promove cursando e o mesmo ja esta no periodo     ³
		//³superior a que esta apontando a nota.                                                                ³
		//³Se o mesmo estiver nessa condição devera ser verificado se se ele esta reprovado, caso esteja deverá ³
		//³ser retirado ele do periodo superior a esse e reprovalo, ou coloca-lo como cursando somente DEP      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACRepCursa(JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_HABILI, JCG->JCG_TURMA,JCG->JCG_DISCIP, aAlunos)
	Endif
	
	FClose(nHdlLock)
	Ferase("FT"+Alltrim(JCV->JCV_LOTE)+".L"+aEmpTrb[1])
	
end

RpcClearEnv()	// Libera o Environment

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590JobºAutor  ³Rafael Rodrigues    º Data ³  08/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Job para inicializacao do Scheduler do Workflow.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. ExpC01 : Empresa de Trabalho                              º±±
±±º          ³. ExpC02 : Filial de Trabalho                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Logico: .T.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Job do Servidor                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Job(cEmpTrb, cFilTrb)
local bBlocked := isLockAdm()

// verifica se o site esta bloqueado para manutencao
if ! bBlocked
	
	RPCSetType(3)
	WFScheduler({cEmpTrb, cFilTrb})
	
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACAWHisFaltas ³ Autor ³ Gustavo Henrique  ³ Data ³ 26/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com o historico de alteracoes de faltas para   ³±±
±±³          ³ o site da Web.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACAWHisFaltas                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do Curso     									³±±
±±³          ³ EXPC2 - Periodo Letivo      									³±±
±±³          ³ EXPC3 - Turma               									³±±
±±³          ³ EXPC4 - Disciplina          									³±±
±±³          ³ EXPC5 - Numero do RA            								³±±
±±³          ³ EXPC6 - Mes inicial do periodo para buscar faltas			³±±
±±³          ³ EXPC7 - Mes final do periodo para buscar faltas	  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[ 01 ] - Data da Alteracao 								³±±
±±³          ³ aRet[ 02 ] - Numero de Faltas					 			³±±
±±³          ³ aRet[ 03 ] - Motivo       									³±±
±±³          ³ aRet[ 04 ] - RA do Aluno  									³±±
±±³          ³ aRet[ 05 ] - Nome do Aluno									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAC - Apontamento de Faltas                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAWHisFaltas( cCurso, cPerLet, cHabili, cTurma, cCodDis, cRA, cMesIni, cMesFim )

Local aRet 		:= {}
Local cMotivo	:= ""
Local cAluno	:= ""
Local dDataIni  := CtoD( "01/" + cMesIni + "/" + AllTrim( Str( Year( dDataBase ) ) ) )
Local dDataFim  := LastDay( Ctod("01/" + cMesFim + "/" + AllTrim( Str( Year( dDataBase ) ) ) ) )

cRa := PadR( cRa, TamSx3("JD8_NUMRA")[1] )

// JD8_FILIAL + JD8_NUMRA + JD8_CODCUR + JD8_PERLET + JD8_TURMA + JD8_DISCIP + JD8_DATA + JD8_HORA1
JD8->( dbSetOrder( 1 ) )
JD8->( dbSeek( xFilial( "JD8" ) + cRA + cCurso + cPerLet + cHabili  + cTurma + cCodDis + DtoS( dDataIni ), .T. ) )

Do While JD8->( ! EoF() .and. xFilial( "JD8" ) + cRa + cCurso + cPerLet + cHabili + cTurma + cCodDis ==;
	JD8_FILIAL + JD8_NUMRA + JD8_CODCUR + JD8_PERLET + JD8_HABILI + JD8_TURMA + JD8_DISCIP .and.;
	DtoS( JD8_DATA ) <= DtoS( dDataFim ) )
	
	cMotivo	:= MSMM( JD8->JD8_MEMO1 )
	cAluno	:= Posicione( "JA2", 1, xFilial( "JA2" ) + cRA, "JA2_NOME" )
	
	JD8->( AAdd( aRet, { JD8_DTALTE, JD8_QTD, cMotivo, cRA, cAluno, JD8_DATA } ) )
	
	JD8->( dbSkip() )
	
EndDo

Return( aRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A590HisFaltas³ Autor ³ Gustavo Henrique   ³ Data ³ 26/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava tabela de historico de faltas (JD8) quando houver      ³±±
±±³          ³ exclusao ou alteracao de falta.                          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A590HisFaltas                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 - Opcao da mBrowse    									³±±
±±³          ³ EXPL1 - Se esta sendo chamada da rotina de gravacao da Web   ³±±
±±³          ³ EXPC1 - Tipo do apontamento: 1=Diario;2=Mensal;3=Per.Letivo  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAC - Apontamento de Faltas                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A590HisFaltas( nOpc, lWeb, cTipo, cData, cMotivo )
Local cMemo		:= ""
Local nCont     := 0
Local nRecJBE   := 0
Local lExistJHU 	:= TCCanOpen(RetSqlName("JHU"))
Local lExistJHT 	:= TCCanOpen(RetSqlName("JHT"))   


Default lWeb	:= .F.
Default cData   := ""
Default cMotivo := ""


If ! lWeb
	
	RecLock( "JD8", .T. )
	
	JD8->JD8_FILIAL := xFilial( "JD8" )
	JD8->JD8_CODCUR := M->JCG_CODCUR
	JD8->JD8_PERLET := M->JCG_PERLET
	JD8->JD8_HABILI := M->JCG_HABILI
	JD8->JD8_TURMA  := M->JCG_TURMA
	JD8->JD8_DATA   := M->JCG_DATA
	JD8->JD8_DTALTE := dDataBase
	JD8->JD8_HRALTE := Time()
	JD8->JD8_USUA   := SubStr(cUsuario,7,15)
	
	If cTipo == "1"
		JD8->JD8_DISCIP	:= M->JCG_DISCIP
		JD8->JD8_TIPO	:= "2"		// Deferido
		JD8->JD8_QTD	:= 1
		cMemo			:= STR0043 //"*** INCLUSÄO ***"
	Else
		JD8->JD8_DISCIP		:= M->JCG_DISCIP
		JD8->JD8_TIPO		:= "1"
		JD8->JD8_QTD		:= 1
		If nOpc == 5
			cMemo			:= STR0034		// Exclusao
		Else
			cMemo			:= ""
		EndIf
	EndIf
	
	MSMM(,TamSx3("JD8_JUSTIF")[1],,cMemo,1,,,"JD8","JD8_MEMO1")

	if JD8->( FieldPos("JD8_MATPRF") ) > 0 .AND. JCG->( FieldPos("JCG_MATPRF") ) > 0
		JD8->JD8_MATPRF := M->JCG_MATPRF
	endif
		
	JD8->(MsUnlock())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nos casos de Exclusão efetua a gravação dos Logs para todos os³
	//³Alunos Da Turma Correspondente                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nOpc == 5
	
		For nCont := 1 to Len(aCols)
		
			if lExistJHT .and. lExistJHU
				nLenSX8 := GetSX8Len()
				nRecJBE := A590SeekREC("JBE", aCols[nCont,GDFieldPos("JCH_NUMRA")], M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI,  M->JCG_TURMA, "", .F.)
				JBE->( dbGoTo(nRecJBE) )					

				RecLock( "JHT", .T. )
				JHT->JHT_FILIAL	:= xFilial("JHT")
				JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
				JHT->JHT_TIPO	:= "312"
				JHT->JHT_NUMRA	:= aCols[nCont,GDFieldPos("JCH_NUMRA")]
				JHT->JHT_CODCUR	:= M->JCG_CODCUR
				JHT->JHT_PERLET	:= M->JCG_PERLET
				JHT->JHT_HABILI	:= M->JCG_HABILI
				JHT->JHT_TURMA	:= M->JCG_TURMA
				JHT->JHT_DATA	:= Date()
				JHT->JHT_HORA	:= Time()
				JHT->JHT_USER	:= cUserName
				JHT->JHT_NUMREQ	:= Space(Tamsx3("JBH_NUM")[1])
				JHT->JHT_CURDES	:= Space(Tamsx3("JBE_CODCUR")[1])
				JHT->JHT_PERDES	:= Space(Tamsx3("JBE_PERLET")[1])
				JHT->JHT_HABDES	:= Space(Tamsx3("JBE_HABILI")[1])
				JHT->JHT_TURDES	:= Space(Tamsx3("JBE_TURMA")[1])
				if JBE->( Found() )
					JHT->JHT_BEATIV	:= JBE->JBE_ATIVO
					JHT->JHT_BESITU	:= JBE->JBE_SITUAC
					JHT->JHT_BETIPO	:= JBE->JBE_TIPO
				endif
				JHT->( MSUnlock() )
				
				while GetSX8Len() > nLenSX8
					ConfirmSX8()
				end
				
				cQuery := "Select Min( JHU_SEQDIS ) SEQ "
				cQuery += "  from "
				cQuery += RetSQLName("JHT") + " JHT, "
				cQuery += RetSQLName("JHU") + " JHU "
				cQuery += " where JHT_FILIAL = '" + xFilial("JHT") + "' and JHT.D_E_L_E_T_ = ' '"
				cQuery += "   and JHU_FILIAL = '" + xFilial("JHU") + "' and JHU.D_E_L_E_T_ = ' '"
				cQuery += "   and JHT_NUM    = JHU_NUM "
				cQuery += "   and JHT_NUMRA  = '" + aCols[nCont,GDFieldPos("JCH_NUMRA")] + "' "
				cQuery += "   and JHT_CODCUR = '" + M->JCG_CODCUR + "' "
				cQuery += "   and JHT_PERLET = '" + M->JCG_PERLET + "' "
				cQuery += "   and JHT_HABILI = '" + M->JCG_HABILI + "' "
				cQuery += "   and JHT_TURMA  = '" + M->JCG_TURMA + "' "
				cQuery += "   and JHU_CODDIS = '" + M->JCG_DISCIP + "' "
				cArqTrb	:= CriaTrab(,.F.)         
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
				
				if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
					cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
				else
					cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
				endif
				
				(cArqTrb)->( dbCloseArea() )
				
				RecLock( "JHU", .T. )
				JHU->JHU_FILIAL	 := xFilial("JHU")
				JHU->JHU_NUM	 := JHT->JHT_NUM
				JHU->JHU_CODDIS	 := M->JCG_DISCIP
				JHU->JHU_SEQDIS	 := cSeq
				JHU->JHU_C7SITD	 := Posicione("JC7",4,xFilial("JC7")+aCols[nCont,GDFieldPos("JCH_NUMRA")]+M->JCG_CODCUR+M->JCG_DISCIP,"JC7_SITDIS")
				JHU->JHU_C7SITU	 := Posicione("JC7",4,xFilial("JC7")+aCols[nCont,GDFieldPos("JCH_NUMRA")]+M->JCG_CODCUR+M->JCG_DISCIP,"JC7_SITUAC")
				if JHU->( FieldPos("JHU_FALANT") ) > 0
					JHU->JHU_FALANT  := aCols[nCont,GDFieldPos("JCH_QTD")]
				endif
				if JHU->( FieldPos("JHU_TPFALT") ) > 0
					JHU->JHU_TPFALT  := "Exclusao"
				endif
				JHU->( msUnlock() )
			endif
		Next nCont
		
	endif
	
Else
	
	RecLock( "JD8", .T. )
	
	JD8->JD8_FILIAL := xFilial( "JD8" )
	JD8->JD8_NUMRA  := JCW->JCW_NUMRA
	JD8->JD8_CODCUR := JCW->JCW_CODCUR
	JD8->JD8_PERLET := JCW->JCW_PERLET
	JD8->JD8_HABILI := JCW->JCW_HABILI
	JD8->JD8_TURMA  := JCW->JCW_TURMA
	JD8->JD8_DATA   := CTOD(cData)
	JD8->JD8_DTALTE := MsDate()
	JD8->JD8_HRALTE := Time()
	JD8->JD8_USUA   := SubStr(cUsuario,7,15)
	JD8->JD8_DISCIP	:= JCW->JCW_DISCIP
	JD8->JD8_TIPO	:= "1"		// Deferido
	JD8->JD8_QTD	:= JCW->JCW_QTD
	
	if !Empty( cMotivo )
		MSMM(,TamSx3("JD8_JUSTIF")[1],,cMotivo,1,,,"JD8","JD8_MEMO1")
	else
		MSMM(,TamSx3("JD8_JUSTIF")[1],,STR0043,1,,,"JD8","JD8_MEMO1")
	endif
	
	if JD8->( FieldPos("JD8_MATPRF") ) > 0 .And. JCW->( FieldPos("JCW_MATPRF") ) > 0
		JD8->JD8_MATPRF := JCW->JCW_MATPRF
	endif
	
	JD8->(MsUnlock())
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A590ValJust  ³ Autor ³ Gustavo Henrique   ³ Data ³ 30/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permitir alterar a falta somente se a justificativa for      ³±±
±±³          ³ preenchida.                                              	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A590ValJust                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 - Opcao da mBrowse    									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ EXPL1 - Sucesso na validacao									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAC - Apontamento de Faltas                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A590ValJust(nOpc)
Local lRet := .T.

If nOpc == 4 .and. JCH->JCH_QTD # M->JCG_QTD .and. Empty( M->JCG_JUSTIF )
	
	// A justificativa de alteração da falta deve ser informada.
	MsgStop( STR0035 )
	lRet := .F.
	
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³RetMesesFalºAutor  ³ WILKER VALLADARES  º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna meses para montagem do combo de selecionar combo   º±±
±±º          ³ de faltas por diario                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Apont. de faltas                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION RetMesesFal(cCodCur,cPerlet,cDiscip, cTurma, cHabili)
Local aRetorno 	:= {}
Local nMeses   	:= 0
Local i        	:= 0
Local cQuery	:= ""
Local aDatas	:= {}
Local aMeses	:= {STR0021, STR0022, STR0023, ;	// Jan###Fev###Mar
					STR0024, STR0025, STR0026, ;	// Abr###Mai###Jun
					STR0027, STR0028, STR0029, ;	// Jul###Ago###Set
					STR0030, STR0031, STR0032}		// Out###Nov###Dez

Default cHabili := Padr(cHabili, TamSX3("JC7_HABILI")[1])

cQuery := " SELECT JBL_DATA1, JAR_DATA1, JBL_DATA2, JAR_DATA2 "
cQuery += "   FROM " + RetSqlName("JBL") + " JBL, " +  RetSqlName("JAR") + " JAR "      
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' "
cQuery += "   AND JAR_FILIAL = '" + xFilial("JAR") + "' "    
cQuery += "   AND JBL_CODCUR = '" + cCodCur + "'"  
cQuery += "   AND JBL_PERLET = '" + cPerlet + "'"
cQuery += "   AND JBL_HABILI = '" + cHabili + "'"
cQuery += "   AND JBL_TURMA  = '" + cTurma + "'"
cQuery += "   AND JBL_CODDIS = '" + cDiscip + "'"     
cQuery += "   AND JAR_CODCUR = '" + cCodCur + "'"
cQuery += "   AND JAR_PERLET = '" + cPerlet + "'"     
cQuery += "   AND JAR_HABILI = '" + cHabili + "'"     
cQuery += "   AND JAR.D_E_L_E_T_ = ' '  "     
cQuery += "   AND JBL.D_E_L_E_T_ = ' '  "  

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "RetMeses", .F., .F. )
TCSetField( "RetMeses", "JAR_DATA1", "D" )
TCSetField( "RetMeses", "JAR_DATA2", "D" )
TCSetField( "RetMeses", "JBL_DATA1", "D" )
TCSetField( "RetMeses", "JBL_DATA2", "D" )

while RetMeses->( !eof() ) 
	if !empty(RetMeses->JBL_DATA1) 
		nMeses := 1 + ((Year(RetMeses->JBL_DATA2)*12) + Month(RetMeses->JBL_DATA2)) - ((Year(RetMeses->JBL_DATA1)*12) + Month(RetMeses->JBL_DATA1))
		for i := 0 to if(nMeses > 1, nMeses-1, 0)	// Seguranca contra datas finais menores que datas iniciais. Vai saber...
			if Month(RetMeses->JBL_DATA1) + i <= 12
				if aScan( aRetorno, {|x| x[2]+x[3] == StrZero(Month(RetMeses->JBL_DATA1) + i, 2, 0)+alltrim(Str(Year(RetMeses->JBL_DATA1))) } ) == 0
					aAdd(aRetorno, {aMeses[Month(RetMeses->JBL_DATA1) + i], StrZero(Month(RetMeses->JBL_DATA1) + i, 2, 0),alltrim(Str(Year(RetMeses->JBL_DATA1)))})
				endif
			else
				if aScan( aRetorno, {|x| x[2]+x[3] == StrZero(Month(RetMeses->JBL_DATA1) + i - 12, 2, 0) + alltrim(Str(Year(RetMeses->JBL_DATA1))) } ) == 0
					aAdd(aRetorno, {aMeses[Month(RetMeses->JBL_DATA1) + i - 12], StrZero(Month(RetMeses->JBL_DATA1) + i - 12, 2, 0),alltrim(Str(Year(RetMeses->JBL_DATA1)))})
				endif
			endif
		next i
    else
		nMeses := 1 + ((Year(RetMeses->JAR_DATA2)*12) + Month(RetMeses->JAR_DATA2)) - ((Year(RetMeses->JAR_DATA1)*12) + Month(RetMeses->JAR_DATA1))
		for i := 0 to if(nMeses > 1, nMeses-1, 0)	// Seguranca contra datas finais menores que datas iniciais. Vai saber...
			if Month(RetMeses->JAR_DATA1) + i <= 12
				if aScan( aRetorno, {|x| x[2]+x[3] == StrZero(Month(RetMeses->JAR_DATA1) + i, 2, 0)+alltrim(Str(Year(RetMeses->JAR_DATA1))) } ) == 0
					aAdd(aRetorno, {aMeses[Month(RetMeses->JAR_DATA1) + i], StrZero(Month(RetMeses->JAR_DATA1) + i, 2, 0),alltrim(Str(Year(RetMeses->JAR_DATA1)))})
				endif
			else
				if aScan( aRetorno, {|x| x[2]+x[3] == StrZero(Month(RetMeses->JAR_DATA1) + i - 12, 2, 0) + alltrim(Str(Year(RetMeses->JAR_DATA1))) } ) == 0
					aAdd(aRetorno, {aMeses[Month(RetMeses->JAR_DATA1) + i - 12], StrZero(Month(RetMeses->JAR_DATA1) + i - 12, 2, 0),alltrim(Str(Year(RetMeses->JAR_DATA1)))})
				endif
			endif
		next i
	endif 
	RetMeses->( dbSkip() )
end	
  
RetMeses->( dbCloseArea() )
dbSelectArea("JA2")

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ DESCMES  ºAutor  ³Microsiga           º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a descricao do Mes                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION DESCMES(nMes)
Local cDesc 	:= "" // retorno da funcao de mes
Local aMeses	:= {STR0021, STR0022, STR0023, ;	// Jan###Fev###Mar
					STR0024, STR0025, STR0026, ;	// Abr###Mai###Jun
					STR0027, STR0028, STR0029, ;	// Jul###Ago###Set
					STR0030, STR0031, STR0032}		// Out###Nov###Dez
					
if ValType(nMes) == "N"
	if nMes >= 1 .AND. nMes <= 12
		cDesc := aMeses[nMes]
	endif
endif
Return cDesc

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A590ValAVA³ Autor ³ Priscila A. Prado     ³ Data ³ 29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada do codigo da avaliacao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A590ValAva()          							    	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA590		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A590ValAva()
Local lRet    := .T. 			// Conteudo de retorno

If Empty(M->JCG_CODAVA) .And. M->JCG_TIPO == "4"
	lRet := .f.
Endif

Return ( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC590TIP ºAutor  ³Edney S. Souza      º Data ³  31/05/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se é possivel mudar o tipo de apontamento de falta  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Validacao do JAR_APFALT                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC590TIP()

JCG->(dbSetOrder(1))

IF JCG->(dbSeek(xfilial("JCG")+M->JAH_CODIGO+acols[n][GdFieldPos("JAR_PERLET")]+acols[n][GdFieldPos("JAR_HABILI")]))
	MsgStop(STR0016) // "Já foram lançadas faltas para esse curso nesse período"
	Return (.F.)
EndIf

Return (.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW590TipºAutor  ³Rafael Rodrigues    º Data ³  06/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica qual o tipo de apontamento de faltas para o curso  º±±
±±º          ³recebido nos parametros                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³. cCodCur: Codigo do Curso                                  º±±
±±º          ³. cPerLet: Periodo Letivo                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Caractere, contendo o codigo do tipo de apontamento, sendo: º±±
±±º          ³. " " Curso/Periodo Letivo nao cadastrados                  º±±
±±º          ³. "1" Diario                                                º±±
±±º          ³. "2" Mensal                                                º±±
±±º          ³. "3" Periodo                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAW590Tip(cCodCur, cPerLet, cHabili)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros                  ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

JAR->(dbSetOrder(1))
if JAR->(dbSeek(xFilial("JAR")+Padr(cCodCur, TamSX3("JAR_CODCUR")[1])+Padr(cPerLet, TamSX3("JAR_PERLET")[1])+Padr(cHabili, TamSX3("JAR_HABILI")[1])))
	Return JAR->JAR_APFALT
endif

Return Space(1)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590Nota ºAutor  ³Rafael Rodrigues    º Data ³  27/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe apontamento de notas para esta disciplinaº±±
±±º          ³e so calcula a media dos alunos se ja existir algum apont.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC590Nota( cCodCur, cPerLet, cHabili, cTurma, cDiscip, lNotaUni )
Local aAreaJBQ	:= JBQ->( GetArea() )
Local aAreaJBR	:= JBR->( GetArea() )
Local cCodAva	:= Space( TamSX3("JBQ_CODAVA")[1] )
Local lRet

JBQ->( dbSetOrder(3) )	//JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_CODAVA
JBQ->( dbSeek( xFilial("JBQ")+cCodCur+cPerLet+cHabili ) )
while JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI ) == xFilial("JBQ")+cCodCur+cPerLet+cHabili
	if lNotaUni .and. JBQ->JBQ_TIPO == "4"
		cCodAva := JBQ->JBQ_CODAVA
		exit
	elseif !lNotaUni .and. JBQ->JBQ_TIPO $ "13"
		cCodAva := JBQ->JBQ_CODAVA
	endif
	JBQ->( dbSkip() )
end

JBR->( dbSetOrder(1) )	//JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_TURMA+JBR_CODDIS+JBR_CODAVA
lRet := JBR->( dbSeek( xFilial("JBR")+cCodCur+cPerLet+cHabili+cTurma+cDiscip+cCodAva ) )

JBR->( RestArea( aAreaJBR ) )
JBQ->( RestArea( aAreaJBQ ) )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³Rafael Rodrigues    º Data ³ 23/Set/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Corrige o SX3                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()

local cUsado  	:= ""
local cReserv 	:= ""  
local cUsado1 	:= ""
local cReserv1	:= ""
local nLen    	:= 0   
local nLen2    	:= 0
local nInd    	:= 0
local aCpos   	:= { "JCG_CODCUR", "JCG_TURMA", "JCG_PERLET", "JCG_DISCIP" } 
local aCpos1   	:= { "JCH_JUSTIF" }
local cOrd      := "00"
local lReodCmp 	:= .F.
local aReodCmp 	:= { "JCG_SUBTUR", "JCG_ITEM", "JCG_HRAULA", "JCG_MATPRF", "JCG_NOMEPF" }

SX3->( dbSetOrder(2) ) //X3_CAMPO
if SX3->( DbSeek( "JCH_FLGSIT" ) )
	If RecLock("SX3", .F.)
		SX3->X3_ORDEM := "02"
		SX3->(MsUnlock())
	Endif	
	if SX3->( DbSeek( "JCH_NUMRA" ) )
		If RecLock("SX3", .F.)
			SX3->X3_ORDEM := "03"
			SX3->(MsUnlock())
		Endif	
	endif
	if SX3->( DbSeek( "JCH_NOME" ) )
		If RecLock("SX3", .F.)
			SX3->X3_ORDEM := "04"
			SX3->(MsUnlock())
		Endif	
	endif
endif

//Inclui o campo Virtual para exibir a descricao da aula qdo. existir o campo JCG_ITEM na base
if !SX3->( dbSeek("JCG_HRAULA") ) .and. SX3->( dbSeek("JCG_ITEM") )
	cOrd := StrZero((Val(SX3->X3_ORDEM)+1),2)
	
	if SX3->( dbSeek("JCG_DCURSO") )
		cUsado  := SX3->X3_USADO
		cReserv := SX3->X3_RESERV
    endif
    
	RecLock("SX3", .T.)
	SX3->X3_ARQUIVO := "JCG"
	SX3->X3_ORDEM 	:= cOrd
	SX3->X3_CAMPO 	:= "JCG_HRAULA"
	SX3->X3_TIPO  	:= "C"
	SX3->X3_TAMANHO := 30
	SX3->X3_DECIMAL := 0
	SX3->X3_TITULO 	:= "Hor. Aula"
	SX3->X3_TITSPA 	:= "Hor. Aula"
	SX3->X3_TITENG 	:= "Hor. Aula"
	SX3->X3_DESCRIC := "Horario da Aula"
	SX3->X3_DESCSPA := "Horario da Aula"
	SX3->X3_DESCENG := "Horario da Aula"
	SX3->X3_PICTURE := "@!"
	SX3->X3_VALID 	:= ""
	SX3->X3_USADO 	:= cUsado
	SX3->X3_RELACAO := 'Iif(Inclui,"",A590HRAULA())'
	SX3->X3_F3 		:= ""
	SX3->X3_NIVEL 	:= 1
	SX3->X3_RESERV 	:= cReserv
	SX3->X3_CHECK 	:= ""
	SX3->X3_TRIGGER := ""
	SX3->X3_PROPRI 	:= ""
	SX3->X3_BROWSE 	:= "N"
	SX3->X3_VISUAL 	:= "V"
	SX3->X3_CONTEXT := "V"
	SX3->X3_OBRIGAT := ""
	SX3->X3_VLDUSER := ""
	SX3->X3_CBOX 	:= ""
	SX3->X3_CBOXSPA := ""
	SX3->X3_CBOXENG := ""
	SX3->X3_PICTVAR := ""
	SX3->X3_WHEN 	:= ""
	SX3->X3_INIBRW 	:= ""
	SX3->X3_PYME	:= "S"
	SX3->(MsUnlock())
	
	lReodCmp := .T.
endif

SX3->( dbSetOrder(2) ) //X3_CAMPO
//Inclui o campo Virtual para exibir a descricao do professor qdo. existir o campo JCG_MATPRF na base
if !SX3->( dbSeek("JCG_NOMEPF") ) .and. SX3->( dbSeek("JCG_MATPRF") )
	
	cOrd := StrZero((Val(SX3->X3_ORDEM)+1),2)
	
	if SX3->( dbSeek("JCG_DCURSO") )
		cUsado  := SX3->X3_USADO
		cReserv := SX3->X3_RESERV
    endif
	
	RecLock("SX3", .T.)
	SX3->X3_ARQUIVO := "JCG"
	SX3->X3_ORDEM 	:= cOrd
	SX3->X3_CAMPO 	:= "JCG_NOMEPF"
	SX3->X3_TIPO  	:= "C"
	SX3->X3_TAMANHO := 30
	SX3->X3_DECIMAL := 0
	SX3->X3_TITULO 	:= "Nome Prof."
	SX3->X3_TITSPA 	:= "Nome Prof."
	SX3->X3_TITENG 	:= "Nome Prof."
	SX3->X3_DESCRIC := "Nome do Professor"
	SX3->X3_DESCSPA := "Nome do Professor"
	SX3->X3_DESCENG := "Nome do Professor"
	SX3->X3_PICTURE := "@!"
	SX3->X3_VALID 	:= ""
	SX3->X3_USADO 	:= cUsado
	SX3->X3_RELACAO := 'Iif(Inclui,"",Posicione("SRA",1,xFilial("SRA")+JCG->JCG_MATPRF, "RA_NOME"))'
	SX3->X3_F3 		:= ""
	SX3->X3_NIVEL 	:= 1
	SX3->X3_RESERV 	:= cReserv
	SX3->X3_CHECK 	:= ""
	SX3->X3_TRIGGER := ""
	SX3->X3_PROPRI 	:= ""
	SX3->X3_BROWSE 	:= "N"
	SX3->X3_VISUAL 	:= "V"
	SX3->X3_CONTEXT := "V"
	SX3->X3_OBRIGAT := ""
	SX3->X3_VLDUSER := ""
	SX3->X3_CBOX 	:= ""
	SX3->X3_CBOXSPA := ""
	SX3->X3_CBOXENG := ""
	SX3->X3_PICTVAR := ""
	SX3->X3_WHEN 	:= ""
	SX3->X3_INIBRW 	:= ""
	SX3->X3_PYME	:= "S"
	SX3->(MsUnlock())
	
	lReodCmp := .T.
endif

//Reordena campos da tabela JCG
if lReodCmp
	if SX3->( dbSeek("JCG_DATA") )
		cOrd := SX3->X3_ORDEM
	endif
	
	for nInd:=1 to len(aReodCmp)
		if SX3->( dbSeek(aReodCmp[nInd]) )
			cOrd := StrZero((Val(cOrd)+1),2)
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := cOrd
			SX3->( msUnlock() )
		endif
	next nInd
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza periodo letivo, turma, avaliacao e disciplina para serem editados apenas na inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JBR_CODCUR" ) )
	
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nLen	:= Len( aCpos )                     
	
for nInd := 1 to nLen                      
	if SX3->( dbSeek( aCpos[nInd] ) ) .And. (SX3->X3_USADO <> cUsado .Or. SX3->X3_RESERV <> cReserv)
		RecLock("SX3", .F.) 
		SX3->X3_USADO  := cUsado  
		SX3->X3_RESERV := cReserv
		SX3->( msUnlock() )
	endif
next nInd

SX3->( dbSetOrder(2) )
If SX3->( dbSeek("JCG_DHABIL") )
	if ! ( 'Posicione("JDK",1,xFilial("JDK") + JCG->JCG_HABILI,"JDK_DESC")' == alltrim(SX3->X3_INIBRW) )
		RecLock("SX3",.F.)
		SX3->X3_INIBRW := 'Posicione("JDK",1,xFilial("JDK") + JCG->JCG_HABILI,"JDK_DESC")'
		SX3->( msUnlock() )
	endif
	
	if alltrim(SX3->X3_RELACAO) <> 'Iif(INCLUI,"",Posicione("JDK",1,xFilial("JDK")+JCG->JCG_HABILI,"JDK_DESC"))'
		RecLock("SX3",.F.)
		SX3->X3_RELACAO := 'Iif(INCLUI,"",Posicione("JDK",1,xFilial("JDK")+JCG->JCG_HABILI,"JDK_DESC"))'
		SX3->( msUnlock() )	
	endif
endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza periodo letivo, turma, avaliacao e disciplina para serem editados apenas na inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JAE_FINALI" ) )                                            

cUsado1  := SX3->X3_USADO
cReserv1 := SX3->X3_RESERV                                                 
nLen2	 := Len( aCpos1 )        

for nInd := 1 to nLen2                                                                              
	if SX3->( dbSeek( aCpos1[nInd] ) ) .And. (SX3->X3_USADO <> cUsado1 .Or. SX3->X3_RESERV <> cReserv1)
		RecLock("SX3", .F.) 
		SX3->X3_USADO  := cUsado1  
		SX3->X3_RESERV := cReserv1
		SX3->( msUnlock() )
	endif
next nInd

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_CODCUR
if SX3->( dbSeek( "JCG_CODCUR" ) )
	if AllTrim(SX3->X3_VALID) <> 'A590Valid("JCG_CODCUR")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_CODCUR")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> "Inclui"
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := "Inclui"
		SX3->( msUnlock() )
	endif

	if AllTrim(SX3->X3_F3) <> 'JBK'
		RecLock("SX3",.F.)
		SX3->X3_F3 := 'JBK'
		SX3->( msUnlock() )
	endif
	
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_PERLET
if SX3->( dbSeek( "JCG_PERLET" ) )
	if AllTrim(SX3->X3_VALID) <> 'A590Valid("JCG_PERLET")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_PERLET")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_PERLET")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_PERLET")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_HABILI
if SX3->( dbSeek( "JCG_HABILI" ) )
	if AllTrim(SX3->X3_VALID) <> 'A590Valid("JCG_HABILI")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_HABILI")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_HABILI")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_HABILI")'
		SX3->( msUnlock() )	
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_TURMA
if SX3->( dbSeek( "JCG_TURMA" ) )
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_TURMA")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_TURMA")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_TURMA")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_TURMA")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_DISCIP
if SX3->( dbSeek("JCG_DISCIP") )
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_DISCIP")'
		RecLock("SX3",.F.)  
		SX3->X3_VALID := 'A590Valid("JCG_DISCIP")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_DISCIP")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_DISCIP")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_TIPO
if SX3->( dbSeek( "JCG_TIPO" ) )
	if !empty(SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := ""
		SX3->( msUnlock() )
	endif
	if Alltrim( SX3->X3_WHEN ) <> ".F."
		RecLock("SX3",.F.)
		SX3->X3_WHEN := ".F."
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_CODAVA
if SX3->( dbSeek("JCG_CODAVA") )
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_CODAVA")'
		RecLock("SX3",.F.)  
		SX3->X3_VALID := 'A590Valid("JCG_CODAVA")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_CODAVA")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_CODAVA")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_DATA
if SX3->( dbSeek( "JCG_DATA" ) )
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_DATA")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_DATA")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_DATA")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_DATA")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_SUBTUR
if SX3->( dbSeek( "JCG_SUBTUR" ) )
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_SUBTUR")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_SUBTUR")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_SUBTUR")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_SUBTUR")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_ITEM
if SX3->( dbSeek( "JCG_ITEM" ) )
	if AllTrim(SX3->X3_F3) <> 'JBL002'
		RecLock("SX3",.F.)
		SX3->X3_F3 := 'JBL002'
		SX3->( msUnlock() )
	endif
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_ITEM")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_ITEM")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_ITEM")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_ITEM")'
		SX3->( msUnlock() )
	endif
endif

//Alteracao do X3_WHEN e do X3_VALID do campo JCG_MATPRF
if SX3->( dbSeek( "JCG_MATPRF" ) )
	if AllTrim(SX3->X3_F3) <> 'SRA002'
		RecLock("SX3",.F.)
		SX3->X3_F3 := 'SRA002'
		SX3->( msUnlock() )
	endif
	if Alltrim(SX3->X3_VALID) <> 'A590Valid("JCG_MATPRF")'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A590Valid("JCG_MATPRF")'
		SX3->( msUnlock() )
	endif
	if AllTrim(SX3->X3_WHEN) <> 'Ac590When("JCG_MATPRF")'
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := 'Ac590When("JCG_MATPRF")'
		SX3->( msUnlock() )
	endif
endif 

//Corrige o X3_WHEN do campo JCH_NUMRA, que nao deve ser editado nunca
if SX3->( dbSeek( "JCH_NUMRA" ) ) .and. Alltrim( SX3->X3_WHEN ) <> ".F."
	RecLock("SX3",.F.)
	SX3->X3_WHEN := ".F."
	SX3->( msUnlock() )
endif

If SX3->( DbSeek( "JCH_FLGSIT" ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se existe o campo virtual e acrescento a clausula When para impedir a ³
	//³digitação da nota                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SX3->( DbSeek( "JCH_QTD   " ) )  .And.  ! ( "ACA590WLEG()" == AllTrim(Upper(SX3->X3_WHEN)) )
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := "ACA590WLEG()"
		SX3->( msUnlock() )
	EndIf
EndIf

if SX3->( dbSeek("JCH_CHAMAD") ) .and. !empty(SX3->X3_RELACAO)
	RecLock("SX3", .F.) 
	SX3->X3_RELACAO := ""
	SX3->( msUnlock() )
endif

If SX3->( dbSeek("JCH_QTD") ) .and. alltrim(SX3->X3_VALID) <> 'AC590VlQtd() .And. Ac590NotAux()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'AC590VlQtd() .And. Ac590NotAux()'
	SX3->( msUnlock() )
EndIf
 


If SX3->( DbSeek( "JCH_ABNQTD" ) )
	if AllTrim(SX3->X3_VALID) <> 'Positivo() .And. ACAbonFalt().And. Ac590NotAux()'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'Positivo() .And. ACAbonFalt().And. Ac590NotAux()'
		SX3->(MsUnlock())
	endif
	
	if !empty(SX3->X3_WHEN)
		RecLock("SX3",.F.)
		SX3->X3_WHEN := ""
		SX3->(MsUnlock())
	endif
Endif

If SX3->( DbSeek( "JCH_HISQTD" ) ) .and. !Alltrim(SX3->X3_WHEN) == ".F."
	RecLock("SX3",.F.)
	SX3->X3_WHEN := ".F."
	SX3->(MsUnlock())
Endif

SX3->( dbSetOrder(2) ) //X3_CAMPO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica e atualiza se necessario o Segundo indice da tabela JCW							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SIX->( dbSetOrder(1) )  
	
if SIX->( dbSeek("JCW2") ) .and. Alltrim(SIX->CHAVE) <> "JCW_FILIAL+JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA"
	Reclock("SIX",.F.)
	SIX->CHAVE := "JCW_FILIAL+JCW_CODCUR+JCW_PERLET+JCW_HABILI+JCW_TURMA"
	SIX->( MSUnlock() )
endif

SX3->( dbSetOrder(2) ) //X3_CAMPO

SX3->( dbSeek( "JCH_QTD" ) )
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV

If SX3->( !DbSeek( "JCH_FALTUX" ) )
	RecLock("SX3", .T.) 
	SX3->X3_ARQUIVO	:= "JCH"
	SX3->X3_CAMPO	:= "JCH_FALTUX"
	SX3->X3_ORDEM	:= "24"
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 1
	SX3->X3_TITULO	:= "Inform. falta?"
	SX3->X3_DESCRIC	:= "Informou a falta (Sim/Nao)"
	SX3->X3_BROWSE 	:= "N"
	SX3->X3_PYME   	:= "S"
	SX3->X3_RELACAO	:= "'2'"
	SX3->X3_CONTEXT	:= "V"
	SX3->X3_VISUAL  := "V"	
	SX3->X3_WHEN	:= ".F."
	SX3->X3_CBOX	:= "1=Sim;2=Nao"	
	SX3->X3_USADO	:= cUsado
	SX3->X3_RESERV	:= cReserv
	SX3->X3_NIVEL	:= 1
	SX3->(msUnlock())
EndIf  

SX6->(dbSetOrder(1))
if SX6->(dbSeek(xFilial("SX6") + "MV_ACAPTZR"))
	RecLock("SX6", .F.)

	SX6->X6_DESCRIC	:= "Indica se ao realizar apontamento de nota/falta"
	SX6->X6_DESC1	:= " o sistema devera lancar '0' para os alunos sem"
	SX6->X6_DESC2	:= " notas/faltas apontadas ou nao gravar estes alunos"
		
	MsUnLock()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX7 ºAutor  ³Otacilio A. Junior  º Data ³ 28/Dez/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige o gatilho do campo JCH_DISCIP, para posicionar na   º±±
±±º          ³descrição da disciplina correta.		                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX7() 

IF SX7->( dbSeek("JCG_DISCIP001") ) 
   If ! SX7->X7_SEEK == 'S'
		Reclock( "SX7", .F.)
		SX7->X7_SEEK	:= 'S'
		SX7->X7_ALIAS 	:= 'JAE' 
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= 'xFilial("JAE")+M->JCG_DISCIP'
		SX7->X7_PROPRI	:= 'S'	
		SX7->(MsUnlock())
	EndIf
Else
	Reclock( "SX7", .T.)
	SX7->X7_CAMPO	:= 'JCG_DISCIP'
	SX7->X7_SEQUENC	:= '001'
	SX7->X7_REGRA	:= 'JAE->JAE_DESC'
	SX7->X7_CDOMIN	:= 'JCG_DDISCI'
	SX7->X7_TIPO	:= 'P'
	SX7->X7_SEEK	:= 'S'
	SX7->X7_ALIAS 	:= 'JAE' 
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= 'xFilial("JAE")+M->JCG_DISCIP'
	SX7->X7_PROPRI	:= 'S'	
	SX7->(MsUnlock())
EndIf

IF !SX7->( dbSeek("JCG_CODCUR002") ) 
	Reclock( "SX7", .T.)
	SX7->X7_CAMPO	:= 'JCG_CODCUR'
	SX7->X7_SEQUENC	:= '002'
	SX7->X7_REGRA	:= 'CTOD("  /  /  ")'
	SX7->X7_CDOMIN	:= 'JCG_DATA'
	SX7->X7_TIPO	:= 'P'
	SX7->X7_SEEK	:= 'N'
	SX7->X7_PROPRI	:= 'S'	
	SX7->(MsUnlock())
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SetData   ºAutor  ³Rafael Rodrigues    º Data ³ 17/Mar/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Determina a data do apontamento, quando este nao for do tipoº±±
±±º          ³diario.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SetData()
Local dData		:= if(Empty( M->JCG_DATA ), dDatabase, M->JCG_DATA)
Local lLimpaData:= .F.

if Inclui
	
	JAR->( dbSetOrder(1) )
	JAR->( dbSeek( xFilial("JAR")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³1=Apont. Diario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if M->JCG_TIPO == "1"
		
		//Verifica se a data eh valida
		lLimpaData := !A590VlData(dData, .F.)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³2=Apont. Mensal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif M->JCG_TIPO == "2"
		//Considera o ultimo dia do mes
		dData := LastDay(dData)
	    If dData > JAR->JAR_DATA2
			dData := JAR->JAR_DATA2
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³3=Apont. por Periodo Letivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif M->JCG_TIPO == "3"
		//Considera o ultimo dia letivo da disciplina ou do periodo letivo
		JBL->( dbSetOrder(1) )
		JBL->( dbSeek( xFilial("JBL")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+M->JCG_DISCIP) )
		If (Empty(JBL->JBL_DATA2) .or. JBL->JBL_DATA2 > JAR->JAR_DATA2)
			dData := JAR->JAR_DATA2
		Else	
			dData := JBL->JBL_DATA2
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³4=Apont. por Avaliacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif M->JCG_TIPO == "4"
		//Considera o ultimo dia da avaliacao selecionada
		JBQ->( dbSetOrder( 3 ) )
		if JBQ->( dbSeek( xFilial("JBQ")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_CODAVA ) )
			dData := JBQ->JBQ_DATA2
		endif
		
	elseif ExistBlock("AC590TIP")
		aData := ExecBlock("AC590TIP",.F.,.F.,{M->JCG_TIPO,M->JCG_DATA})
		dData := Min(Max(aData[2],JAR->JAR_DATA1),JAR->JAR_DATA2)
		if ValType(dData) == "C"
			dData	:= StoD(dData)
		endif
	endif
endif

if lLimpaData //Limpa o campo data para obrigar o usuario a digitar uma nova data
	M->JCG_DATA := CTOD("  /  /  ")
else
	M->JCG_DATA	:= dData
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590RDOM ºAutor  ³WILKER VALLADARES   º Data ³ 09/Nov/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifique se o aluno está em regime domiciliar              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC590RDom( cNumRA, dData )
Local lRet := .F.

JCM->( dbsetorder(1) ) // filial + numra

JCM->( dbseek( xfilial("JCM")+cNumRa ) )
While !lRet .and. JCM->( !eof() .and. JCM_FILIAL+JCM_NUMRA == xFilial("JCM")+cNumRa )
	lRet := dData >= JCM->JCM_DATA1 .and. dData <= JCM->JCM_DATA2
	JCM->( dbskip() )
End

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA590WLegºAutora ³Solange Zanardi     º Data ³ 03/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao utilizada na clausula when do campo JCH_QTD para  º±±
±±º          ³para efetuar a troca de cores da legenda                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590WLeg()

Local lRet := .T.	//Controla se permite ou nao a edicao das faltas de acordo com a situacao do aluno

If Len(aCols) > 0 .And. GDFieldPos("JCH_FLGSIT") > 0 .And. GDFieldGet("JCH_FLGSIT") <> "BR_VERDE"
	lRet := .F.
EndIf

Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA590Leg ºAutora ³Solange Zanardi     º Data ³ 03/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda para verificação do status do aluno                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590Leg()

//Legenda //Status de Matricula
BrwLegenda( STR0046, STR0051,{  {'BR_VERDE'    	, STR0047},;  	//"Regular"
								{'BR_VERMELHO'	, STR0050},;  	//"Cancelado"
								{'BR_AZUL'		, STR0049},; 	//"Dispensado"
								{'BR_AMARELO' 	, STR0048}} )  	//"Trancado"
Return(NIL)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA590SetCºAutora ³Solange Zanardi     º Data ³ 03/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Seta a cor da legenda de acordo com a situacao do aluno     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de notas e faltas                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590SetC(nLinha,cSituacao,cCampo)
Local nPosFlag := Ascan( aHeader, { | x | AllTrim(x[2]) == cCampo } )

If nPosFlag > 0 .And. nLinha > 0

	Do Case
		Case cSituacao == "7"
			aCols[nLinha][nPosFlag] := "BR_AMARELO"
		Case cSituacao == "8"
			aCols[nLinha][nPosFlag] := "BR_AZUL"
		Case cSituacao == "9"
			aCols[nLinha][nPosFlag] := "BR_VERMELHO"
		OtherWise
			aCols[nLinha][nPosFlag] := "BR_VERDE"
	EndCase	

EndIf

Return(NIL)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA590StAlºAutora ³Solange Zanardi     º Data ³ 03/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a situacao de todos os alunos para a legenda       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590StAl()
Local lRet		:= .F.															//Variavel de retorno da função
Local cQuery	:= ""															//Expressao da query
Local cArqTrb	:= CriaTrab(,.F.)												//Alias temporario para a query
Local cAlias   	:= Alias()														//Alias antes da chamada da rotina
Local cStringRA	:= ""															//Contem todos os Ras que deverão entrar no processamento
Local nFor		:= 0															//Contador de laço para clausula where do array
Local nPosRA	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_NUMRA"  } )    //Posicao do campo RA no aCols
Local cNumRA	:= ""															//Controla o numero de RA para criacao da legenda
Local cSrtSit	:= ""															//Controla a situacao do aluno para criação da legenda
Local cSituacao	:= ""															//Situacao prioritaria do aluno para exibicao da legenda
Local nLinha	:= 0															//Linha do aCols onde a informação deve ser alterada 	

CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a string com os RAS do aCols para localização³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval( aCols, {|x| cStringRA += If( !x[Len(x)], "'"+x[nPosRA]+"'," , "" ) } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retirar a ultima virgula³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cStringRA := "("+SubStr(cStringRA,1,Len(cStringRA)-2)+"')"

cQuery := " SELECT JC7_NUMRA, JC7_SITUAC "
cQuery += " FROM "
cQuery += RetSQLName( "JC7" )+" JC7 "
cQuery += " WHERE JC7_FILIAL = '" + xFilial("JC7")+ "' "
cQuery += "   AND JC7_CODCUR = '" + M->JCG_CODCUR + "' "
cQuery += "   AND JC7_PERLET = '" + M->JCG_PERLET + "' "
cQuery += "   AND JC7_HABILI = '" + M->JCG_HABILI + "' "
cQuery += "   AND JC7_TURMA  = '" + M->JCG_TURMA  + "' "
cQuery += "   AND JC7_DISCIP = '" + M->JCG_DISCIP + "' "
cQuery += "   AND JC7_OUTCUR = ' ' "
cQuery += "   AND JC7_NUMRA IN "+cStringRA+" "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " UNION "
cQuery += " SELECT JC7_NUMRA, JC7_SITUAC "
cQuery += " FROM "
cQuery += RetSQLName( "JC7" )+" JC7 "
cQuery += " WHERE JC7_FILIAL = '" + xFilial("JC7")+ "' "
cQuery += "   AND JC7_OUTCUR = '" + M->JCG_CODCUR + "' "
cQuery += "   AND JC7_OUTPER = '" + M->JCG_PERLET + "' "
cQuery += "   AND JC7_OUTHAB = '" + M->JCG_HABILI + "' "
cQuery += "   AND JC7_OUTTUR = '" + M->JCG_TURMA  + "' "
cQuery += "   AND JC7_DISCIP = '" + M->JCG_DISCIP + "' "
cQuery += "   AND JC7_NUMRA IN "+cStringRA+" "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JC7_NUMRA, JC7_SITUAC "

cQuery := ChangeQuery(cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

While !(cArqTrb)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Concateno as situacoes para o RA   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSrtSit += (cArqTrb)->JC7_SITUAC
	cNumRa  := (cArqTrb)->JC7_NUMRA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Proximo registro                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cArqTrb)->(DbSkip())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Na troca de RA efetuar o tratamento da nova legenda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cNumRa <> (cArqTrb)->JC7_NUMRA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico a prioridade para todas as situacoes que o aluno possui³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If "1"$cSrtSit
			cSituacao := "1"			
		ElseIf "2"$cSrtSit
			cSituacao := "2"					
		ElseIf "3"$cSrtSit
			cSituacao := "3"							
		ElseIf "4"$cSrtSit
			cSituacao := "4"									
		ElseIf "5"$cSrtSit
			cSituacao := "5"
		Else
			cSituacao := If( "8"$cSrtSit , "8" , If( "7"$cSrtSit , "7", If( "9"$cSrtSit , "9", (cArqTrb)->JC7_SITUAC) ) )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico qual linha do aCols devo alterar a cor          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLinha := Ascan( aCols, { | x | x[nPosRA] == cNumRA } )
		If nLinha > 0
			ACA590SetC(nLinha,cSituacao,"JCH_FLGSIT")
		EndIf			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpo a string de situacoes para acúmulo do proximo aluno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSrtSit := ""
	EndIf
End

(cArqTrb)->( DbCloseArea() )
dbSelectArea("JA2")

If !Empty(cAlias)
	DbSelectArea( cAlias )
EndIf		
             
CursorArrow()

Return lRet

/*ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA590LGrv³Autora ³Solange Zanardi Camilo ³ Data ³ 10/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Varre a aCols e verifica se existem dados liberados para    ³±±
±±³          ³gravacao somente quando utilizada a legenda                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA590LGrv(cExp1,nExp2)                                    ³±±
±±³          ³ cExp1 - Nome do campo relacionado ao flag de legenda       ³±±
±±³          ³ nExp2 - Valor do nOpc para validar se e exlusao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA590 / ACAA290 / ACAA760                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA590LGrv(cCampo,nOpc)
Local lRet		:= .T.  												// Conteudo de retorno
Local nPosFlag	:= Ascan( aHeader, {|x| AllTrim(x[2]) == cCampo } ) 	// Posicao do campo relacionado flag de legenda
Local nQtdLib	:= 0													// Quantidade de registros liberados para gravação
Local nC

if FunName() == "ACAA290" .or. FunName() == "ACAA760" //Se for chamada pela rotina de "Apont. de Notas" ou pela rotina de "Apot. de Notas por Atividade"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for inclusao ou alteração sistema valida se existe algum registro para gravação, pois somente devemos gravar os regulares ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nOpc == 3 .Or. nOpc == 4 ) .And. nPosFlag > 0 .And. Len(aCols) > 0
		aEval( aCols, {|x| nQtdLib += If( x[nPosFlag] == "BR_VERDE" , 1 , 0 ) } )
		lRet := ( nQtdLib > 0 )
		If !lRet
			MsgInfo(STR0052) //"Não foram efetuados apontamentos de alunos com matrículas regulares para gravação. Verifique a legenda."
		EndIf
	endif
else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for inclusao ou alteração sistema valida se existe algum registro para gravação, pois somente devemos gravar os regulares ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nOpc == 3 .Or. nOpc == 4 ) .And. nPosFlag > 0 .And. Len(aCols) > 0
		aEval( aCols, {|x| nQtdLib += If( x[nPosFlag] == "BR_VERDE" , 1 , 0 ) } )
		lRet := ( nQtdLib > 0 )
	
		If !lRet
			MsgInfo(STR0052) //"Não foram efetuados apontamentos de alunos com matrículas regulares para gravação. Verifique a legenda."
		EndIf
	endif
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590VlChvºAutor  ³Microsiga           º Data ³  03/16/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se ja existe o resgistro para nao sobrepor o      º±±
±±º          ³ registro existente.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC590VlChv()
Local lRet 		:= .T.
Local cChaveJCG := ""
                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for inclusao, verifica se ja existe o resgistro para nao sobrepor o registro existente   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cChaveJCG := xFilial("JCG") + M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI + M->JCG_TURMA + Dtos(M->JCG_DATA)
cChaveJCG += if( lJCGItem, M->JCG_ITEM, "")
cChaveJCG += M->JCG_DISCIP + M->JCG_CODAVA
cChaveJCG += if( lSubTurma, M->JCG_SUBTUR, "")
cChaveJCG += if( lJCGMatprf, M->JCG_MATPRF, "")

JCG->(dbSetOrder(1))
if JCG->(dbSeek(cChaveJCG))
	Help("",1,"JAGRAVADO")
	lRet := .F.
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaFal ºAutor  ³Denis D. Almeida    º Data ³  20/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o Dicionário de Dados para não permitir a Edição do  º±±
±±º          ³campo JCH_QTD nos casos de Abono de Faltas                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaFal(nType)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cUsado  := ""
Local cReserv := ""
Local nLen    := 0
Local nInd    := 0
Local aCpos   := { "JCH_QTD" }

SX3->( dbSetOrder(2) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera o WHEN do campo JCH_QTD para soh permitir edicao nos Abonos de Faltas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( "JCH_QTD" ) ) .And. ! ( "Altera .or. Inclui" $ SX3->X3_WHEN )
	RecLock("SX3", .F.) 
	if Empty( SX3->X3_WHEN )
		SX3->X3_WHEN := "Altera .or. Inclui"
	else                
		if Len( AllTrim( SX3->X3_WHEN ) + " .And. Altera .or. Inclui" ) <= 60
			SX3->X3_WHEN := AllTrim( SX3->X3_WHEN ) + " .And. Altera .or. Inclui"
		endif
	endif
	SX3->( msUnlock() )
endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza periodo letivo, turma, avaliacao e disciplina para serem editados apenas na inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JBR_CODCUR" ) )                                            
cUsado  := SX3->X3_USADO        
cReserv := SX3->X3_RESERV
nLen	:= Len( aCpos )                     
                      
for nInd := 1 to nLen                  
  	if SX3->( dbSeek( aCpos[nInd] ) ) .And. (SX3->X3_USADO <> cUsado .Or. SX3->X3_RESERV <> cReserv)
		RecLock("SX3", .F.) 
		SX3->X3_USADO  := cUsado		
		SX3->X3_RESERV := cReserv
		SX3->( msUnlock() )
	endif   
next nInd

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAbonFaltºAutor  ³Denis D. Almeida    º Data ³  20/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza Linha do aCols, sempre que forem inclusos valores  º±±
±±º          ³no Campo Abono de Faltas                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestão Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAbonFalt()
Local lRet   		:= .T.
Local nPosQtdFal	:= Ascan(aHeader, { |x| AllTrim(x[2]) == "JCH_QTD" 	  })
Local nPosHisFal	:= Ascan(aHeader, { |x| AllTrim(x[2]) == "JCH_HISQTD" }) 
Local nPosRA		:= Ascan(aHeader, { |x| AllTrim(x[2]) == "JCH_NUMRA"  })
Local nAbonoLan 	:= 0 //Quantidade de abono lancado na tela
Local nQtdAbnAnt 	:= 0 //Quantidade de abono anterior
Local nQtdFaltas	:= 0 //Quantidade de faltas
Local nHisFaltas	:= 0 //Historico de faltas lancadas (Total de faltas)
Local nQtdAbnNew  	:= 0 //Diferenca do abono apontado
Local lSoma    		:= .F.

if !Empty( aCols[n][nPosRA] )
	
	nQtdAbnAnt 	:= GDFieldGet("JCH_ABNQTD") //Quantidade de abono que jah estava no campo [Abono]
	nAbonoLan 	:= &(ReadVar()) 			//Quantidade de abono lancado no campo [Abono]
	nQtdFaltas 	:= aCols[n][nPosQtdFal]		//Quantidade de faltas do campo [Faltas]
	nHisFaltas  := aCols[n][nPosHisFal]		//Quantidade total de faltas ja apontada [Hist. Faltas]
	
	//Somente valida se o valor do campo [Abono] foi alterado
	if nQtdAbnAnt <> nAbonoLan
		
		//Calcula a quantidade de abono que foi informada, ou re-informada no campo
		if nAbonoLan == 0
			nQtdAbnNew := nQtdAbnAnt
			lSoma := .T.
		elseif nAbonoLan < nQtdAbnAnt
			nQtdAbnNew := nQtdAbnAnt-nAbonoLan
			lSoma := .T.
		else
			nQtdAbnNew := (nAbonoLan-nQtdAbnAnt)
			lSoma := .F.
		endif
		
		//Se o valor do Abono for maior do que o valor de Faltas lançadas bloqueia confirmaão
		if !lSoma .and. nQtdAbnNew != 0 .and. nQtdAbnNew > nQtdFaltas
			if nQtdAbnAnt != 0
				Aviso(STR0053,STR0088+AllTrim(Str(nQtdAbnNew))+STR0086+AllTrim(Str(nQtdFaltas))+STR0087,{"OK"}) //"Problema"###"Não é possível abonar mais "###" falta(s), pois este aluno possui "###" falta(s)."
			else
				Aviso(STR0053,STR0085+AllTrim(Str(nQtdAbnNew))+STR0086+AllTrim(Str(nQtdFaltas))+STR0087,{"OK"}) //"Problema"###"Não é possível abonar "###" falta(s), pois este aluno possui "###" falta(s)."
			endif
	
			lRet := .F.
		else
			//Recalcula o valor do campo [Faltas]
			if lSoma
				nQtdFaltas := nQtdFaltas+nQtdAbnNew
			else
				//Recalcula o valor do campo [Faltas]
				nQtdFaltas := nQtdFaltas-nQtdAbnNew
			endif
			
			aCols[n][nPosQtdFal] := nQtdFaltas
		endif
	
	endif
	
endif

//Atualização da GetDados
if lRet
	oGetd:oBrowse:Refresh(.T.)
endif

Return lRet     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590VlQtdºAutor  ³Rafael Rodrigues    º Data ³ 17/Mar/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a quantidade de aulas digitadas                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC590VlQtd()
Local lRet := Positivo()

if lRet .and. M->JCH_QTD > nQtdMax
	If lACFalta
		If Aviso(STR0053, STR0056+Alltrim(Str(nQtdMax)) +". "+ STR0060, {STR0061,STR0062} ) == 1	//"Problema"###"O número máximo de faltas que se pode apontar para este período de aulas é ###. "Número de faltas apontadas maior que o máximo permitido.Deseja continuar?""
			lRet := .T.		
		Else
			lRet := .F.		
		EndIf
	Else
		lRet := .F.
		Aviso(STR0053, STR0056+Alltrim(Str(nQtdMax)), {"Ok"} )	//"Problema"###"O número máximo de faltas que se pode apontar para este período de aulas é "
	EndIf	
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590PosicºAutor  ³Denis D. Almeida    º Data ³  11/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona na avaliação                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC590Posic()
Return Posicione("JBQ",3,xFilial("JBQ")+JCG->JCG_CODCUR+JCG->JCG_PERLET+JCG->JCG_HABILI+JCG->JCG_CODAVA,"JBQ_DESC")


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590ExDelºAutor  ³Wilker Valladares   º Data ³  20/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Bloqueio para exclusao da linha na GetDados                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC590ExDel()
Local nTam := len(aCols[n])

if GDDeleted(n)
	Aviso("Atenção","Não é permitido excluir a falta !",{"Ok"})
	aCols[n][nTam] := .F. // nao marcar
	oGetd:Refresh()
endif 

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590TpApt ºAutor  ³Eduardo de Souza    º Data ³12/Out/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica o tipo de avaliacao para REALIZr o valid correto  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A590TpApt(nOpc)

Local lRet := .T.

If nOpc == 3 .Or. nOpc == 4
	If M->JCG_TIPO == "4"
		If Empty(M->JCG_CODAVA)
			Aviso(STR0053, STR0059, {"Ok"} ) //Problema - Informe o codigo da avaliacao
			lRet := .F.
		Else //Garante que p/ apt. por avaliacao a data a ser cadastrada eh a mesma definida no cadastro de avaliacoes			
			M->JCG_DATA := Posicione("JBQ",3, xFilial("JBQ")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_CODAVA, "JBQ_DATA2")
		Endif
	Endif
Endif 

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma|A590BuscaGradeºAutor³ Viviane Miam       º Data ³27/Fev/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca o tipo da grade do curso (1 - Semanal / 2 - Diaria    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A590BuscaGrade(cCodCur)
Local aArea := GetArea()
Local cRet 	:= "1" //Semanal

Default cCodCur := ""

if JAF->( FieldPos("JAF_TIPGRD") ) > 0 //Verifica se existe o campo na base
	
	JAH->(dbSetOrder( 1 ))
	JAH->(dbSeek( xFilial("JAH")+ cCodCur ))
	
	JAF->(dbSetOrder( 1 ))
	JAF->(dbSeek( xFilial("JAF") + JAH->(JAH_CURSO + JAH_VERSAO)))
	
	cRet := JAF->JAF_TIPGRD
endif

RestArea(aArea)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590TelaOkºAutor  ³ Alberto Deviciente º Data ³ 26/Fev/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida dados digitados na tela no momento da confirmacao   º±±
±±º          ³ da tela.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590TelaOk(nOpc)
Local lRet 		:= .T.
Local nPosRA	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JCH_NUMRA"  } )

if nOpc <> 2 .and. nOpc <> 5 //Qdo. for Visualizacao ou Exclusao, nao efetua validacao
	if Inclui
		//Verifica se pode usar a chave em questao para fazer o apontamento e faz a reserva para que outro usuario nao faca o mesmo apontamento simultaneamente
		lRet := A590Chave()
	endif
	
	if lRet .and. (len(aCols) == 0 .or. empty(aCols[1][nPosRA]))
		MsgStop(STR0038) // Não foram encontrados alunos para os dados informados.
		lRet := .F.
	endif

	if lRet
		lRet := ACA590LGrv("JCH_FLGSIT",nOpc) .And. if(nOpc==3,AC590VlChv(),.T.) .and. A590TpApt(nOpc)
	endif
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³ Alberto Deviciente º Data ³ 28/Fev/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Corrige o SXB                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()

DbSelectArea("SXB")
SXB->( dbSetOrder(1) )

if JCG->( FieldPos( "JCG_MATPRF" ) ) > 0
	//Cria Nova consulta padrao Especifica (SRA002) - Filtro para selecao de professores para apontamento de faltas
	if !SXB->( dbSeek("SRA002") )
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA002"
	    SXB->XB_TIPO	:= "1"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= "RE"
	    SXB->XB_DESCRI	:= "Professor/Faltas"
	    SXB->XB_CONTEM	:= "SX5"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA002"
	    SXB->XB_TIPO	:= "2"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= "01"
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "A590MATPRF()"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA002"
	    SXB->XB_TIPO	:= "5"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= ""
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "SRA->RA_MAT"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA002"
	    SXB->XB_TIPO	:= "5"
	    SXB->XB_SEQ		:= "02"
	    SXB->XB_COLUNA	:= ""
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "SRA->RA_NOME"
	    SXB->( MsUnlock() )
	endif
endif

if JCG->( FieldPos( "JCG_ITEM" ) ) > 0
	//Cria Nova consulta padrao Especifica (JBL002) - Filtro para selecao de aulas para apontamento de faltas
	// Alterado a consulta JBL001 para JBL002 pois a JBL001 é utilizada no IBTA
	if !SXB->( dbSeek("JBL002") )
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "JBL002"
	    SXB->XB_TIPO	:= "1"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= "RE"
	    SXB->XB_DESCRI	:= "Aulas/Faltas"
	    SXB->XB_CONTEM	:= "SX5"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "JBL002"
	    SXB->XB_TIPO	:= "2"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= "01"
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "Ac590Aula()"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "JBL002"
	    SXB->XB_TIPO	:= "5"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= ""
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "cItemAula"
	    SXB->( MsUnlock() )
	endif
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac590Aula ºAutor  ³Alberto Deviciente  º Data ³ 10/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem de Consulta tipo RE relativa a seleção de         º±±
±±º          ³ aula para apontamento de Faltas.                           º±±
±±º          ³                                                            º±±
±±º          ³ Retorna as aulas disponiveis.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Apont. de Faltas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function Ac590Aula(cCodCur, cPerLet, cHabili, cTurma, cDiscip, dData, cSubTur, cMatPrf)
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRB590AU := ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local lRet 		:= .T. //Conteudo de retorno para consulta padrao personalizada
Local aRet      := {}  //Conteudo de retorno para WEB
Local cGrade 	:= ""
Local lWeb 		:= IsBlind() //Verifica se estah chamando a funcao a partir da WEB
Local lSubTur  	:= JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0

Default cCodCur := M->JCG_CODCUR
Default cPerLet := M->JCG_PERLET
Default cHabili := M->JCG_HABILI
Default cTurma  := M->JCG_TURMA
Default cDiscip := M->JCG_DISCIP
Default dData  	:= M->JCG_DATA
Default cSubTur := if(lSubTur, M->JCG_SUBTUR, "")
Default cMatPrf := ""


cGrade 	:= A590BuscaGrade(cCodCur) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)

if !lWeb
	//Estrutura do Arquivo
	AADD(aStru,{ "AULA", 	"C", TamSx3("JCG_ITEM")[1], 0})
	AADD(aStru,{ "HORARIO",	"C", TamSx3("JCG_HRAULA")[1], 0})
	AADD(aStru,{ "RECAULA",	"N", 20, 0})
	
	//Campos
	aAdd( aCpos, { "AULA"	,, "Aula", 	  PesqPict("JCG","JCG_ITEM") } )
	aAdd( aCpos, { "HORARIO",, "Horário", PesqPict("JCG","JCG_HRAULA") } )
	
	
	cTRB590AU := CriaTrab( aStru, .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a area estiver aberta, fecha   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select("TRB590AU") > 0
		TRB590AU->( dbCloseArea() )
	EndIf
	
	dbUseArea( .T., "DBFCDX", cTRB590AU, "TRB590AU", .F., .F. )
endif

//Seleciona as aulas diponiveis
if cGrade == "1" //1=Grade semanal
	
	dbSelectArea("JBL")
	
	cQuery := "SELECT DISTINCT JBL_ITEM AULA, JBL_HORA1 HORA1, JBL_HORA2 HORA2, R_E_C_N_O_ REC"
	cQuery += "  FROM " + RetSQLName("JBL")
	cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
	cQuery += "   AND JBL_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JBL_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JBL_HABILI = '"+cHabili+"'"
	cQuery += "   AND JBL_TURMA  = '"+cTurma+"'"
	cQuery += "   AND JBL_CODDIS = '"+cDiscip+"'"
	cQuery += "   AND JBL_DIASEM = '"+Str(Dow(dData),1)+"'"
	if lSubTur
		cQuery += "   AND JBL_SUBTUR = '"+cSubTur+"'"
	endif
	if !empty(cMatPrf)
		cQuery += "   AND JBL_MATPRF = '"+cMatPrf+"'"
	endif
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY AULA"
	
else //2=Grade diaria
	
	dbSelectArea("JD2")
	
	cQuery := "SELECT DISTINCT JD2_AULA AULA, JD2_HORA1 HORA1, JD2_HORA2 HORA2, R_E_C_N_O_ REC"
	cQuery += "  FROM " + RetSQLName("JD2")
	cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
	cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
	cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
	cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
	cQuery += "   AND JD2_DATA   = '"+dToS(dData)+"'"
	cQuery += "   AND JD2_REALIZ <> '2'"
	if lSubTur
		cQuery += "   AND JD2_SUBTUR = '"+cSubTur+"'"
	endif
	if !empty(cMatPrf)
		cQuery += "   AND JD2_MATPRF = '"+cMatPrf+"'"
	endif
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY AULA"
	
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

if lWeb
	While (cAlias)->( !Eof() )
		aAdd( aRet, (cAlias)->AULA+" - "+(cAlias)->HORA1+" - "+(cAlias)->HORA2 )
	  	(cAlias)->( dbSkip() )
	Enddo
else

	dbSelectArea("SRA")
	SRA->( dbSetOrder(3) ) //JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM
	
	//Adiciona registros no TRB590AU
	if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
		RecLock( "TRB590AU", .T. )
		TRB590AU->AULA 		:= Space(TamSX3("JCG_ITEM")[1])
		TRB590AU->HORARIO	:= Space(TamSX3("JCG_HRAULA")[1])
		TRB590AU->RECAULA		:= 0
	  	TRB590AU->( MsUnlock() )
	else
		While (cAlias)->( !Eof() )
			RecLock( "TRB590AU", .T. )
			TRB590AU->AULA 		:= (cAlias)->AULA
			TRB590AU->HORARIO 	:= (cAlias)->HORA1+" - "+(cAlias)->HORA2
			TRB590AU->RECAULA		:= (cAlias)->REC
		  	TRB590AU->( MsUnlock() )
		  	(cAlias)->( dbSkip() )
		Enddo
	endif
	
	(cAlias)->( dbCloseArea() )
	
	TRB590AU->( dbGoTop() )
	
	oDlgSXB	:= MSDIALOG():Create()
	oDlgSXB:cName := "oDlgSXB"
	oDlgSXB:cCaption := STR0058 //"Aula"
	oDlgSXB:nLeft := 0
	oDlgSXB:nTop := 0
	oDlgSXB:nWidth := 450
	oDlgSXB:nHeight := 380
	oDlgSXB:lShowHint := .F.
	oDlgSXB:lCentered := .F.
	
	@ 10,02 Say STR0072 Size 120,21 PIXEL OF oDlgSXB //"Selecione a aula:"
	
	oGridSel := MsSelect():New( "TRB590AU", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
	oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T., A590SeekAU(cGrade, TRB590AU->RECAULA), oDlgSXB:End() } 
	
	oBtnOk:= TButton():Create(oDlgSXB)
	oBtnOk:cName := "oBtnOk"
	oBtnOk:cCaption := STR0055 //"Ok"
	oBtnOk:nLeft := 05
	oBtnOk:nTop  := 315
	oBtnOk:nHeight := 20
	oBtnOk:nWidth := 90
	oBtnOk:lShowHint := .F.
	oBtnOk:lReadOnly := .F.
	oBtnOk:Align := 0
	oBtnOk:bAction := {|| lRet := .T., A590SeekAU(cGrade, TRB590AU->RECAULA), oDlgSXB:End() } 
	
	oBtnCancel := TButton():Create(oDlgSXB)
	oBtnCancel:cName := "oBtnCancel"
	oBtnCancel:cCaption := STR0073 //"Cancelar"
	oBtnCancel:nLeft := 100
	oBtnCancel:nTop  := 315
	oBtnCancel:nHeight := 20
	oBtnCancel:nWidth := 90
	oBtnCancel:lShowHint := .F.
	oBtnCancel:lReadOnly := .F.
	oBtnCancel:Align := 0
	oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 
	
	oDlgSXB:lCentered := .T.
	oDlgSXB:Activate()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apaga o arquivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB590AU->( dbCloseArea() )
	FErase( cTRB590AU + GetDBExtension() )
	
endif

RestArea( aArea )

Return if(lWeb, aRet, lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590SeekAUºAutor  ³Alberto Deviciente  º Data ³ 10/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca a aula selecionada na tabela JBL ou JD2              º±±
±±º          ³ Utilizada na consulta padrao JBL002                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Apont. de Faltas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Static Function A590SeekAU(cGrade, nRecAula)

if cGrade == "1" //Grade Semanal
	dbSelectArea("JBL")
	JBL->( dbGoTo(nRecAula) )
	if JBL->( EoF() )
		cItemAula := Space(TamSX3("JCG_ITEM")[1])
	else
		cItemAula := JBL->JBL_ITEM
	endif
else //Grade Diaria
	dbSelectArea("JD2")
	JD2->( dbGoTo(nRecAula) )
	if JD2->( EoF() )
		cItemAula := Space(TamSX3("JCG_ITEM")[1])
	else
		cItemAula := JD2->JD2_AULA
	endif
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590MATPRFºAutor  ³Alberto Deviciente  º Data ³ 28/Fev/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem de Consulta tipo RE relativa a seleção de         º±±
±±º          ³ Professor para apontamento de Faltas.                      º±±
±±º          ³ Utilizada na consulta padrao SRA002                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Apont. de Faltas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function A590MATPRF()
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRB590PF := ""
Local cGrade 	:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.

//Estrutura do Arquivo
AADD(aStru,{ "RA_MAT",	"C", TamSx3("RA_MAT")[1], 0})
AADD(aStru,{ "RA_NOME",	"C", TamSx3("RA_NOME")[1], 0})

//Campos
SX3->( dbSetOrder(2))
SX3->( dbSeek("RA_MAT") )
aAdd( aCpos, { "RA_MAT"	,, Trim(SX3->(X3Titulo())), PesqPict("SRA","RA_MAT"	) } )

SX3->( dbSeek("RA_NOME") )
aAdd( aCpos, { "RA_NOME"	,, Trim(SX3->(X3Titulo())), PesqPict("SRA","RA_NOME") } )


cTRB590PF := CriaTrab( aStru, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a area estiver aberta, fecha   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB590PF") > 0
	TRB590PF->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTRB590PF, "TRB590PF", .F., .F. )

//Seleciona os Professores diponiveis
if cGrade == "1" //1=Grade semanal

	if M->JCG_TIPO == "1" //1=Apontamento Diario
		cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
		cQuery += "  FROM " 
		cQuery += RetSQLName("JBL")+ " JBL, "
		cQuery += RetSQLName("SRA")+ " SRA "
		cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
		cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
		cQuery += "   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JBL_DIASEM = '"+Str(Dow(M->JCG_DATA),1)+"'"
		cQuery += "   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JBL_MATPRF <> '"+Space(TamSx3("JBL_MATPRF")[1])+"'"
		if lSubTurma
			cQuery += "   AND JBL_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif
		If lJCGItem
			cQuery += "   AND JBL_ITEM   = '"+M->JCG_ITEM+"'"
		EndIf
		cQuery += "   AND JBL_MATPRF = RA_MAT"
		cQuery += "   AND JBL.D_E_L_E_T_ = ' '"
		cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY RA_MAT"
	else
		cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
		cQuery += "  FROM " 
		cQuery += RetSQLName("JBL")+ " JBL, "
		cQuery += RetSQLName("SRA")+ " SRA "
		cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
		cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
		cQuery += "   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JBL_MATPRF <> '"+Space(TamSx3("JBL_MATPRF")[1])+"'"
		if lSubTurma
			cQuery += "   AND JBL_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif
		cQuery += "   AND JBL_MATPRF = RA_MAT"
		cQuery += "   AND JBL.D_E_L_E_T_ = ' '"
		cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY RA_MAT"
	endif
	
else //2=Grade diaria

	if M->JCG_TIPO == "1" //1=Apontamento Diario
		cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
		cQuery += "  FROM " 
		cQuery += RetSQLName("JD2")+ " JD2, "
		cQuery += RetSQLName("SRA")+ " SRA "
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
		cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JD2_DATA   = '"+dToS(M->JCG_DATA)+"'"
		cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JD2_MATPRF <> '"+Space(TamSx3("JD2_MATPRF")[1])+"'" 
		cQuery += "   AND JD2_REALIZ <> '2'"
		if lSubTurma
			cQuery += "   AND JD2_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif      
		If lJCGItem
			cQuery += "   AND JD2_AULA   = '"+M->JCG_ITEM+"'"
		EndIf
		cQuery += "   AND JD2_MATPRF = RA_MAT"
		cQuery += "   AND JD2.D_E_L_E_T_ = ' '"
		cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY RA_MAT"
	else
		cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
		cQuery += "  FROM " 
		cQuery += RetSQLName("JD2")+ " JD2, "
		cQuery += RetSQLName("SRA")+ " SRA "
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
		cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JD2_MATPRF <> '"+Space(TamSx3("JD2_MATPRF")[1])+"'"
		cQuery += "   AND JD2_REALIZ <> '2'"
		if lSubTurma
			cQuery += "   AND JD2_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif
		cQuery += "   AND JD2_MATPRF = RA_MAT"
		cQuery += "   AND JD2.D_E_L_E_T_ = ' '"
		cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY RA_MAT"
	endif
	
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

dbSelectArea("SRA")
SRA->( dbSetOrder(1) ) //RA_FILIAL+RA_MAT

//Adiciona registros no TRB590PF
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRB590PF", .T. )
	TRB590PF->RA_MAT 	:= Space(TamSX3("RA_MAT")[1])
	TRB590PF->RA_NOME 	:= Space(TamSX3("RA_NOME")[1])
  	TRB590PF->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRB590PF", .T. )
		if (cAlias)->RA_MAT == M->JCG_MATPRF
			nRecno := TRB590PF->( RECNO() ) //Pega o Recno para ja posicionar no professor escolhido anteriormente
		endif
		TRB590PF->RA_MAT 	:= (cAlias)->RA_MAT
		TRB590PF->RA_NOME  	:= (cAlias)->RA_NOME
	  	TRB590PF->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRB590PF->( dbGoTop() )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0074 //"Professor"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0075 Size 120,21 PIXEL OF oDlgSXB //"Selecione o(a) professor(a):"

oGridSel := MsSelect():New( "TRB590PF", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T., SRA->( dbSeek(xFilial("SRA")+TRB590PF->RA_MAT) ), oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := STR0055 //"Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T., SRA->( dbSeek(xFilial("SRA")+TRB590PF->RA_MAT) ), oDlgSXB:End() } 

//Posiciona no TRB caso a matricula do professor ja tenha sido informado antes
if nRecno > 0
	TRB590PF->( dbGoTo(nRecno) )
	SRA->( dbSeek(xFilial("SRA")+TRB590PF->RA_MAT) )
else
	//Desposiciona do primeiro registro a tabela SRA, pois qdo. monta o botao [OK] ja deixa posicionado no primeiro registro da SRA
	SRA->( dbSeek(xFilial("SRA")+Space(TamSX3("RA_MAT")[1])) )
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0073 //"Cancelar"
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB590PF->( dbCloseArea() )
FErase( cTRB590PF + GetDBExtension() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC590When ºAutor  ³ Alberto Deviciente º Data ³ 28/Fev/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento para o X3_WHEN dos campos da tabela JCG.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC590When(cCampo)
Local lRet 		:= .T.

if cCampo == "JCG_PERLET"
	lRet := Inclui .And. !empty(M->JCG_CODCUR)
elseif cCampo == "JCG_HABILI"
	lRet := Inclui .And. !empty(M->JCG_PERLET)
	//Somente habilita o campo HABILITACAO para edicao se existir Habilitacao para este curso e periodo letivo
	if lRet
		lRet := .F.
		dbSelectArea("JAR")
		JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
		if JAR->( dbSeek(xFilial("JAR")+M->JCG_CODCUR+M->JCG_PERLET) )
			while JAR->( !EoF() .and. JAR_FILIAL+JAR_CODCUR+JAR_PERLET == xFilial("JAR")+M->JCG_CODCUR+M->JCG_PERLET )
				if !empty(JAR->JAR_HABILI)
					lRet := .T.
					exit
				endif
				JAR->( dbSkip() )
			end
		endif
	endif
elseif cCampo == "JCG_TURMA"
	lRet := Inclui .And. !empty(M->JCG_PERLET)
elseif cCampo == "JCG_DISCIP"
	lRet := Inclui .And. !empty(M->JCG_TURMA)
elseif cCampo == "JCG_CODAVA"
	lRet := Inclui  .And. !empty(M->JCG_DISCIP) .And. M->JCG_TIPO == "4" //Apontamento por Avaliacao
elseif cCampo == "JCG_DATA"
	lRet := Inclui .And. !empty(M->JCG_DISCIP) .And. M->JCG_TIPO == "1" //1=Apont. Diario
elseif cCampo == "JCG_SUBTUR"
	//Somente habilita o campo SUB-TURMA para edicao se existir Sub-turma para esta disciplina
	lRet := Inclui .And. !empty(M->JCG_DATA) .and. lDisTemSub
elseif cCampo == "JCG_ITEM"
	lRet := Inclui .And. !empty(M->JCG_DATA) .And. M->JCG_TIPO == "1" .and. if (lDisTemSub,!empty(M->JCG_SUBTUR),.T.) //1=Apont. Diario
elseif cCampo == "JCG_MATPRF"
	lRet := Inclui .And. !empty(M->JCG_DATA) .And. if(lDisTemSub,!empty(M->JCG_SUBTUR),.T.) .And. if(M->JCG_TIPO=="1",!empty(JCG_ITEM),.T.) //1=Apont. Diario
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590Valid ºAutor  ³ Alberto Deviciente º Data ³ 28/Fev/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua validacao de campos da tabela JCG.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A590Valid(cCampo)
Local lRet 		:= .T.
Local aCmps		:= {}
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()
Local dData1	
Local dData2 
Local lSubTurma := JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
	

if Inclui //Someente faz validacao quando for inclusao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_CODCUR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cCampo == "JCG_CODCUR"
		
		lRet := GEExistCpo("JAH") .and. NaoVazio() .and. ACNivSec(,M->JCG_CODCUR)
		
		if lRet
			//Campos a serem inicializados
			aCmps := {"JCG_DISCIP","JCG_DDISCI","JCG_TIPO","JCG_CODAVA","JCG_DCODAV"}
	
		   	JBK->( DbSetOrder( 1 ) )
		   	If JBK->(!DbSeek(xFilial("JBK")+ M->JCG_CODCUR + M->JCG_PERLET ))
			   aAdd( aCmps, "JCG_PERLET" )
			   aAdd( aCmps, "JCG_HABILI" )
			   aAdd( aCmps, "JCG_TURMA" )
			Elseif 	JBK->(!DbSeek(xFilial("JBK")+ M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI))
				aAdd( aCmps, "JCG_HABILI" )
			    aAdd( aCmps, "JCG_TURMA" )
			Elseif JBK->(!DbSeek(xFilial("JBK")+ M->JCG_CODCUR + M->JCG_PERLET + M->JCG_HABILI + M->JCG_TURMA ))
			    aAdd( aCmps, "JCG_TURMA" )
			Endif	 
			
			if lSubTurma
				aAdd( aCmps, "JCG_SUBTUR" )
			endif
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
	   		aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
	  		M->JCG_DATA := CTOD("  /  /  ")
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_PERLET³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	elseif cCampo == "JCG_PERLET"
	
		lRet := GEExistCpo("JAR",M->JCG_CODCUR+M->JCG_PERLET) .and. NaoVazio()
		
		if lRet
			//Campos a serem inicializados
			aCmps := {"JCG_HABILI","JCG_DHABIL","JCG_TURMA","JCG_DISCIP","JCG_DDISCI","JCG_TIPO","JCG_CODAVA","JCG_DCODAV"}
	
			if lSubTurma
				aAdd( aCmps, "JCG_SUBTUR" )
			endif
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
			aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			M->JCG_DATA := CTOD("  /  /  ")
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_HABILI³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_HABILI"
	
		lRet := Iif(Empty(M->JCG_HABILI), .T., GEExistCpo("JDK",M->JCG_HABILI))
		
		if lRet
			//Campos a serem inicializados
			aCmps := {"JCG_TURMA","JCG_DISCIP","JCG_DDISCI","JCG_TIPO","JCG_CODAVA","JCG_DCODAV"}
	
			if lSubTurma
				aAdd( aCmps, "JCG_SUBTUR" )
			endif
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
			aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			M->JCG_DATA := CTOD("  /  /  ")
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_TURMA ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_TURMA"
	
		lRet := GEExistcpo("JBO",M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA) .and.NaoVazio()
		
		if lRet
			//Campos a serem inicializados
			aCmps := {"JCG_DISCIP","JCG_DDISCI","JCG_TIPO","JCG_CODAVA","JCG_DCODAV"}
	
			if lSubTurma
				aAdd( aCmps, "JCG_SUBTUR" )
			endif
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
			aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			M->JCG_DATA := CTOD("  /  /  ")
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_DISCIP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_DISCIP"
		
		lRet:= ExistCpo("JAE")
		
		if lRet
			//Verifica se a data base do sistema estah dentro da vigencia do periodo letivo
			dbSelectArea("JAR")
			JAR->( dbSetOrder(1) ) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
			JAR->( dbSeek(xFilial("JAR")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI) )
			
			if JAR->JAR_APFALT == "2" //2=Apont. Mensal
				
				//Verifica se a data-base do sistema estah fora da vigencia do curso
				if JAR->JAR_DATA1 > dDataBase .or. JAR->JAR_DATA2 < dDataBase
					MsgStop(STR0076) //"A data-base do sistema está fora da vigência do período letivo deste curso."
					lRet := .F.
				else
					
					//Verifica se existem aulas cadastradas na grade de aulas para o periodo de apontamento de faltas em questao.
					//Faz esta validacao somente se o curso for com grade diaria
					
					//Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
					if A590BuscaGrade(M->JCG_CODCUR) == "2" //1=Grade Diaria 
						
						dData1 := FirstDay(dDataBase)
						dData2 := LastDay(dDataBase)
						
						cQuery := " SELECT JD2_DATA"
						cQuery += "  FROM " + RetSQLName("JD2")
						cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
						cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
						cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
						cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
						cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
						cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
						cQuery += "   AND JD2_DATA BETWEEN '"+dToS(dData1)+"' AND '"+dToS(dData2)+"'"
						cQuery += "   AND D_E_L_E_T_ = ' '"
						
						cQuery := ChangeQuery( cQuery )
						dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
						
						if (cAlias)->( EoF() )
							MsgStop(STR0077) //"Não foi encontrada aula prevista para este mês."
							lRet := .F.
						endif
	
						(cAlias)->( dbCloseArea() )
						
						dbSelectArea("JCG")
						
					endif
					
				endif
				
			endif
		endif
		
		if lRet
		    //Campos a serem inicializados
			//aCmps := {"JCG_TIPO","JCG_CODAVA","JCG_DCODAV"}
	
			if lSubTurma
				aAdd( aCmps, "JCG_SUBTUR" )
			endif
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
		 	aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			M->JCG_DATA := CTOD("  /  /  ")
	
			//Busca o tipo de apontamento de faltas configurado para o curso e alimenta o campo JCG_TIPO
			M->JCG_TIPO := Posicione("JAR",1,xFilial("JAR")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI, "JAR_APFALT")
			
			if M->JCG_TIPO <> "4" //4=Apont. por Avaliacao
				//Determina a data do apontamento
				SetData()
			endif
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
			
			//Verifica se para esta disciplina existe Sub-Turma
			if lSubTurma
				lDisTemSub := A590SubTur(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, M->JCG_DISCIP, M->JCG_TIPO, M->JCG_DATA, "", .T.)
			endif
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_CODAVA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_CODAVA"
		
		JBQ->( dbSetOrder( 3 ) ) //JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI+JBQ_CODAVA
		if JBQ->( !dbSeek( xFilial("JBQ")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_CODAVA ) )
			MsgStop(STR0078+AllTrim(M->JCG_CODAVA)+STR0079) //"A avaliação "###" não foi encontrada para este curso e período letivo."
			lRet := .F.
		elseif JBQ->JBQ_TIPO == "2"
		    if ExistBlock("AC590EXA")
			   lRet:= ExecBlock("AC590EXA",.F.,.F.,{M->JCG_CODCUR,M->JCG_PERLET,M->JCG_HABILI,M->JCG_CODAVA})	
			else
			   MsgStop(STR0039) // "Não é permitido apontar faltas para a avaliação do tipo exame."
			   lRet := .F.
			endif
		endif
		
		if lRet
			//Determina a data do apontamento
			SetData()
		endif
		
		if lRet
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_DATA  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_DATA"
		
		//Verifica se a data informada eh valida
        lRet := A590VlData(M->JCG_DATA, .T.)
		
		if lRet
			//Campos a serem inicializados
			if lSubTurma
				aAdd( aCmps, "JCG_SUBTUR" )
			endif
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
			aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			
			//Atualiza Acols carregando os Alunos do curso
			ACA590Alu("", .T.)
		endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_SUBTUR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_SUBTUR"
		//Verifica se existe a SubTurma informada
		lRet := A590SubTur(M->JCG_CODCUR, M->JCG_PERLET, M->JCG_HABILI, M->JCG_TURMA, M->JCG_DISCIP, M->JCG_TIPO, M->JCG_DATA, M->JCG_SUBTUR, .F.)

		if lRet
			//Campos a serem inicializados
			if lJCGItem
				aAdd( aCmps, "JCG_ITEM" )
				aAdd( aCmps, "JCG_HRAULA" )
			endif
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
			aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_ITEM  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_ITEM"

		lRet := if(M->JCG_TIPO=="1",A590VlAula(),.T.)

		if lRet
			//Campos a serem inicializados
			if lJCGMatprf
				aAdd( aCmps, "JCG_MATPRF" )
				aAdd( aCmps, "JCG_NOMEPF" )
			endif
			
			//Inicializa os campos Limpando todos
			aEval( aCmps, {|x| M->&(x) := Space(TamSX3(x)[1])  } )
			
			//Alimenta o campo JCG_HRAULA
			M->JCG_HRAULA := A590HRAULA()
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao do campo JCG_MATPRF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cCampo == "JCG_MATPRF"
	
		lRet := ExistCpo("SRA") .And. AC180VlPr(M->JCG_MATPRF) //Valida se este professor pode ser selecionado de acordo com a situacao da folha e categoria funcional.
		
		//Verifica se o professor digitado existe para o curso/disciplina
		if lRet
			lRet := A590ValPRF()
			if !lRet
				MsgStop(STR0080) //"Professor não encontrado para os dados informados."
			endif
		endif
		
		if lRet

			//Alimenta o campo JCG_NOMEPF
			M->JCG_NOMEPF := Posicione("SRA",1,xFilial("SRA")+M->JCG_MATPRF, "RA_NOME")
			
			//Atualiza Acols carregando os Alunos do curso
			Aca590Alu("", .T.)
		endif
		
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590VlDataºAutor  ³ Alberto Deviciente º Data ³ 03/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a data informada eh valida.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590VlData(dData, lMsg)
Local lRet 		:= .T.
Local cQuery 	:= ""
Local cAlias  	:= GetNextAlias()
Local cGrade 	:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)

dbSelectArea("JAR")
JAR->( dbSetOrder(1) )
JAR->( dbSeek( xFilial("JAR")+M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI ) )

//Verifica se a data esta fora da vigencia do periodo letivo
if dData < JAR->JAR_DATA1 .or. dData > JAR->JAR_DATA2
	lRet := .F.
	if lMsg
		MsgStop(STR0054) //"A data informada encontra-se fora da vigência do período letivo."
	endif
endif

//Verifica se o dia da semana referente a esta data eh um dia valido para aula
if lRet
	lRet := ACDiaValido(dData,M->JCG_CODCUR,M->JCG_PERLET,M->JCG_HABILI)
	if !lRet
		if lMsg
			MsgStop(STR0070) //"Dia Não Letivo para a Disciplina cadastrada."
		endif
	endif
endif

if lRet
	
	if cGrade == "1" //Grade Semanal
		cQuery := "SELECT JBL_CODDIS, JBL_DATA1, JBL_DATA2 "
		cQuery += "  FROM "+RetSQLName("JBL")+" JBL "
		cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
		cQuery += "   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JBL_DIASEM = '"+Str(Dow(dData),1)+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
		
		lRet := (cAlias)->( !EoF() )
	
		
	
		if !lRet
			if lMsg
				MsgStop(STR0081) //"Não existe aula para essa disciplina nesta data. Informe uma nova data."
			endif
		Else               
			If !Empty((cAlias)->JBL_DATA1) .and. !Empty((cAlias)->JBL_DATA2) .and.  ( dData < stod( (cAlias)->JBL_DATA1 )  .or. dData > stod( (cAlias)->JBL_DATA2 ) )
				lRet := .F.                                                                                    
				if lMsg
					MsgStop(STR0089) //"A data informada encontra-se fora da vigência do período da disciplina."		
				endif
				
			EndIf 
	
			(cAlias)->( dbCloseArea() )
			dbSelectArea("JCG")
			
			If lRet
				// verifica se existe aulas especificas cadastrada
				cQuery := "SELECT DISTINCT JD2_DATA, JD2_DIASEM, JD2_HORA1, JD2_HORA2 "
				cQuery += "  FROM " + RetSQLName("JD2")
				cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
				cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
				cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
				cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
				cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
				cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
				cQuery += "   AND JD2_DIASEM = '"+Str(Dow(dData),1)+"'"				
				cQuery += "   AND D_E_L_E_T_ = ' ' "
				
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
				
				While (cAlias)->( !Eof() ) 
					lRet := .F.
					If stod( (cAlias)->JD2_DATA ) == dData
						lRet := .T.
						Exit
				    EndIf 
					(cAlias)->( DBSkip() )
				EndDo
				
				(cAlias)->( dbCloseArea() )
				dbSelectArea("JCG")
                If !lRet
   					if lMsg
						MsgStop(STR0081) //"Não existe aula para essa disciplina nesta data. Informe uma nova data."
					endif
                EndIf

			EndIf
		endif
		
	else //Grade Diaria
	
		cQuery := "SELECT JD2_CODDIS "
		cQuery += "  FROM "+RetSQLName("JD2")+" JD2 "
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JD2_DATA = '"+dToS(dData)+"'"  
		cQuery += "   AND JD2_REALIZ <> '2'"		
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
		
		lRet := (cAlias)->( !EoF() )
	
		(cAlias)->( dbCloseArea() )
		dbSelectArea("JCG")
	
		if !lRet
			if lMsg
				MsgStop(STR0081) //"Não existe aula para essa disciplina nesta data. Informe uma nova data ou foi substituida."
			endif
		endif
		
	endif
	
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590SubTurºAutor  ³ Alberto Deviciente º Data ³ 03/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe a SubTurma para a disciplina em questao  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590SubTur(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTpApont, dData, cSubTur, lVerExitSub)
Local aArea 	:= GetArea()
Local lRet 		:= .F.
Local lTemSUB 	:= .F. //Variavel para indicar se achou pelo menos uma disciplina com a sub-turma informada para a data informada
Local cGrade 	:= A590BuscaGrade(cCodCur) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()

Default cSubTur := ""

if cGrade == "1" //Grade Semanal
	
	cQuery := "SELECT JBL_SUBTUR "
	cQuery += "  FROM "+RetSQLName("JBL")+" JBL "
	cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
	cQuery += "   AND JBL_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JBL_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JBL_HABILI = '"+cHabili+"'"
	cQuery += "   AND JBL_TURMA  = '"+cTurma+"'"
	cQuery += "   AND JBL_CODDIS = '"+cDiscip+"'"
	if lVerExitSub //Somente verifica se existe alguma sub-turma cadastrada para esta disciplina
		cQuery += "   AND JBL_SUBTUR <> '"+Space(TamSX3("JBL_SUBTUR")[1])+"'"
	else
		if cTpApont == "1" //Apont. Diario
			cQuery += "   AND JBL_DIASEM = '"+Str(Dow(dData),1)+"'"
		endif
	endif
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
	
	if !lVerExitSub
		while (cAlias)->( !EoF() )
			lTemSUB := .T.
			if AllTrim((cAlias)->JBL_SUBTUR) == AllTrim(cSubTur)
				lRet := .T.
			endif
			(cAlias)->( dbSkip() )
		end
	else
		lRet := (cAlias)->( !EoF() )
	endif
	
else //Grade Diaria

	cQuery := "SELECT JD2_SUBTUR "
	cQuery += "  FROM "+RetSQLName("JD2")+" JD2 "
	cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
	cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
	cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
	cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
	if lVerExitSub //Somente verifica se existe alguma sub-turma cadastrada para esta disciplina
		cQuery += "   AND JD2_SUBTUR <> '"+Space(TamSX3("JD2_SUBTUR")[1])+"'"
	else
		if cTpApont == "1" //Apont. Diario
			cQuery += "   AND JD2_DATA = '"+dToS(dData)+"'"
		endif
	endif
	cQuery += "   AND JD2_REALIZ <> '2'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
	
	if !lVerExitSub
		while (cAlias)->( !EoF() )
			lTemSUB := .T.
			if AllTrim((cAlias)->JD2_SUBTUR) == AllTrim(cSubTur)
				lRet := .T.
			endif
			(cAlias)->( dbSkip() )
		end
	else
		lRet := (cAlias)->( !EoF() )
	endif
	
endif

if !lVerExitSub
	if !lTemSUB //Se nao encontrou nenhuma sub-turma para a disciplina na data informada
		MsgStop(STR0082) //"Nenhuma Sub-Turma foi encontrada nesta data. Informe a data correta."
		//Limpa os campos JCG_SUBTUR e JCG_DATA para forcar o usuario digitar a data correta
		M->JCG_SUBTUR 	:= Space(TamSX3("JCG_SUBTUR")[1])
		M->JCG_DATA 	:= CTOD("  /  /  ")
		lRet := .T.
	elseif !lRet
		MsgStop(STR0083) //"A Sub-Turma informada não foi encontrada. Verifique os dados informados."
	endif
endif

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590VlAulaºAutor  ³ Alberto Deviciente º Data ³ 03/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe a Aula Informada.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590VlAula()
Local aArea 	:= GetArea()
Local lRet 		:= .F. //Variavel para indicar se achou a aula informada
Local lTemAula  := .F. //Variavel para indicar se achou pelo menos uma aula para a data informada
Local cGrade 	:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()
Local lSubTurma  	:= JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
            

if cGrade == "1" //Grade Semanal
	
	cQuery := "SELECT JBL_ITEM "
	cQuery += "  FROM "+RetSQLName("JBL")+" JBL "
	cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
	cQuery += "   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
	cQuery += "   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
	cQuery += "   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
	cQuery += "   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
	cQuery += "   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
	cQuery += "   AND JBL_DIASEM = '"+Str(Dow(M->JCG_DATA),1)+"'"
	if lSubTurma
		cQuery += "   AND JBL_SUBTUR = '"+M->JCG_SUBTUR+"'"
	endif
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
	
	while (cAlias)->( !EoF() )
		lTemAula := .T.
		if AllTrim((cAlias)->JBL_ITEM) == AllTrim(M->JCG_ITEM)
			lRet := .T.
		endif
		(cAlias)->( dbSkip() )
	end
	
else //Grade Diaria
	
	cQuery := "SELECT JD2_AULA "
	cQuery += "  FROM "+RetSQLName("JD2")+" JD2 "
	cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
	cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
	cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
	cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
	cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
	cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
	if lSubTurma
		cQuery += "   AND JD2_SUBTUR = '"+M->JCG_SUBTUR+"'"
	endif
	cQuery += "   AND JD2_DATA = '"+dToS(M->JCG_DATA)+"'" 
	cQuery += "   AND JD2_REALIZ <> '2'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
	
	while (cAlias)->( !EoF() )
		lTemAula := .T.
		if AllTrim((cAlias)->JD2_AULA) == AllTrim(M->JCG_ITEM)
			lRet := .T.
		endif
		(cAlias)->( dbSkip() )
	end
	
endif

if !lTemAula //Se nao encontrou pelo menos uma aula para a data informada
	MsgStop(STR0081) //"Não existe aula para essa disciplina nesta data. Informe uma nova data."
	//Limpa os campos JCG_ITEM e JCG_DATA para forcar o usuario digitar a data correta
	If lJCGItem
		M->JCG_ITEM := Space(TamSX3("JCG_ITEM")[1])
	EndIf
	M->JCG_DATA := CTOD("  /  /  ")
	lRet := .T.
elseif !lRet
	MsgStop( STR0084) //"Esta aula não existe ou foi substituida. Verifique os dados informados." ) 
endif

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590ValPRFºAutor  ³ Alberto Deviciente º Data ³ 04/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o professor informado no campo JCG_MATPRF           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590ValPRF()
Local lRet 		:= .F.
Local cGrade 	:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local cQuery  	:= ""

dbSelectArea("SRA")

if cGrade == "1" //1=Grade semanal

	if M->JCG_TIPO == "1" //1=Apontamento Diario
		cQuery := "SELECT JBL_MATPRF "
		cQuery += "  FROM " +RetSQLName("JBL")
		cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
		cQuery += "   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JBL_DIASEM = '"+Str(Dow(M->JCG_DATA),1)+"'"
		cQuery += "   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JBL_MATPRF = '"+M->JCG_MATPRF+"'"
		if lSubTurma
			cQuery += "   AND JBL_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif         
		If lJCGItem
			cQuery += "   AND JBL_ITEM   = '"+M->JCG_ITEM+"'"
		EndIf	
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY590PRF", .F., .F. )
	else
		cQuery := "SELECT JBL_MATPRF "
		cQuery += "  FROM " +RetSQLName("JBL")
		cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
		cQuery += "   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JBL_MATPRF = '"+M->JCG_MATPRF+"'"
		if lSubTurma
			cQuery += "   AND JBL_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY590PRF", .F., .F. )
	endif
	
else //2=Grade diaria

	if M->JCG_TIPO == "1" //1=Apontamento Diario
		cQuery := "SELECT JD2_MATPRF "
		cQuery += "  FROM " +RetSQLName("JD2")
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JD2_DATA   = '"+dToS(M->JCG_DATA)+"'"
		cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JD2_MATPRF = '"+M->JCG_MATPRF+"'"
		if lSubTurma
			cQuery += "   AND JD2_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif    
		If lJCGItem
			cQuery += "   AND JD2_AULA   = '"+M->JCG_ITEM+"'"
		EndIf
		cQuery += "   AND JD2_REALIZ <> '2'"	
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY590PRF", .F., .F. )
	else
		cQuery := "SELECT JD2_MATPRF "
		cQuery += "  FROM " +RetSQLName("JD2")
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
		cQuery += "   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
		cQuery += "   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
		cQuery += "   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
		cQuery += "   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
		cQuery += "   AND JD2_MATPRF = '"+M->JCG_MATPRF+"'"
		if lSubTurma
			cQuery += "   AND JD2_SUBTUR = '"+M->JCG_SUBTUR+"'"
		endif
		cQuery += "   AND JD2_REALIZ <> '2'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY590PRF", .F., .F. )
	endif
	
endif

lRet := QRY590PRF->( !EoF() )

QRY590PRF->( dBCloseArea() )

dbSelectArea("SRA")

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A590VerDadosºAutor ³ Alberto Deviciente º Data ³ 04/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se os dados informados estao corretos antes de     º±±
±±º          ³buscar os alunos.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590VerDados()
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foram preenchidos todos os campos necessarios³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := !Empty(M->JCG_CODCUR) .and. !Empty(M->JCG_PERLET) .and. !Empty(M->JCG_TURMA) .and. !Empty(M->JCG_DISCIP)
if M->JCG_TIPO == "4" //Por Avaliacao
	lRet := !Empty(M->JCG_CODAVA)
endif
lRet := !Empty(M->JCG_DATA)
if lSubTurma .and. lDisTemSub
	lRet := !Empty(M->JCG_SUBTUR)
endif
if lJCGItem .and. M->JCG_TIPO == "1" //Diario
	lRet := !Empty(M->JCG_ITEM)
endif
if lJCGMatprf
	lRet := !Empty(M->JCG_MATPRF)
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590Chave ºAutor  ³ Alberto Deviciente º Data ³ 06/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se pode ser utilizada a chave em questao para     º±±
±±º          ³ efetuar o apontamento de faltas                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A590Chave()
Local lRet := .T.

//Verifica se ja existe registro gravado na base com os dados informados
lRet := ExistChav("JCG",M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+DTOS(M->JCG_DATA)+If( lJCGItem, M->JCG_ITEM, "" )+M->JCG_DISCIP+M->JCG_CODAVA+If( lSubTurma, M->JCG_SUBTUR, "" )+if( lJCGMatprf, M->JCG_MATPRF, "" ),1)

//Verifica se esta chave estah livre para' uso, ou seja, verifica se nao tem outro usuario afetuando o mesmo apontamento ao mesmo tempo
lRet := lRet .And. FreeForUse("JCG",M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI+M->JCG_TURMA+DTOS(M->JCG_DATA)+If( lJCGItem, M->JCG_ITEM,"")+M->JCG_DISCIP+M->JCG_CODAVA+If( lSubTurma, M->JCG_SUBTUR,"")+if( lJCGMatprf, M->JCG_MATPRF,""))

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590HRAULAºAutor  ³ Alberto Deviciente º Data ³ 07/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca informacao para alimentar o campo JCG_HRAULA         º±±
±±º          ³ (Horario da aula)                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A590HRAULA()
Local cRet 		:= Space(TamSX3("JCG_HRAULA")[1])
Local cQuery  	:= ""
Local cAlias 	:= GetNextAlias()
Local cGrade	:= A590BuscaGrade(M->JCG_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local lSubTurma  	:= JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) ) > 0
          

if cGrade == "2" //Grade Diaria
	cQuery := "	SELECT JD2_HORA1 HORA1, JD2_HORA2 HORA2 "
	cQuery += "	  FROM " + RetSqlName("JD2")
	cQuery += "  WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
	cQuery += "	   AND JD2_CODCUR = '"+M->JCG_CODCUR+"'"
	cQuery += "	   AND JD2_PERLET = '"+M->JCG_PERLET+"'"
	cQuery += "	   AND JD2_HABILI = '"+M->JCG_HABILI+"'"
	cQuery += "	   AND JD2_TURMA  = '"+M->JCG_TURMA+"'"
	cQuery += "	   AND JD2_CODDIS = '"+M->JCG_DISCIP+"'"
	cQuery += "	   AND JD2_DATA   = '"+DTOS(M->JCG_DATA)+"'"
	if lSubTurma
		cQuery += "	   AND JD2_SUBTUR = '"+IiF(inclui,M->JCG_SUBTUR,JCG->JCG_SUBTUR)+"'"
	endif
	If lJCGITem
		cQuery += "	   AND JD2_AULA   = '"+IiF(inclui,M->JCG_ITEM,JCG->JCG_ITEM)+"'"
	EndIf
	cQuery += "   AND JD2_REALIZ <> '2'"	
	cQuery += "	   AND D_E_L_E_T_ = ' '"
    
else //Grade Semanal
	cQuery := "	SELECT JBL_HORA1 HORA1, JBL_HORA2 HORA2 "
	cQuery += "	  FROM " + RetSqlName("JBL")
	cQuery += "  WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
	cQuery += "	   AND JBL_CODCUR = '"+M->JCG_CODCUR+"'"
	cQuery += "	   AND JBL_PERLET = '"+M->JCG_PERLET+"'"
	cQuery += "	   AND JBL_HABILI = '"+M->JCG_HABILI+"'"
	cQuery += "	   AND JBL_TURMA  = '"+M->JCG_TURMA+"'"
	cQuery += "	   AND JBL_CODDIS = '"+M->JCG_DISCIP+"'"
	cQuery += "	   AND JBL_DIASEM = '"+Str(Dow(M->JCG_DATA),1)+"'"
	if lSubTurma
		cQuery += "    AND JBL_SUBTUR = '"+IiF(inclui,M->JCG_SUBTUR,JCG->JCG_SUBTUR)+ "'"
	endif             
	If lJCGItem
		cQuery += "	   AND JBL_ITEM   = '"+IiF(inclui,M->JCG_ITEM,JCG->JCG_ITEM)+"'"
	EndIf	
	cQuery += "	   AND D_E_L_E_T_ = ' '"
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

if (cAlias)->( !EoF() )
	cRet := (cAlias)->HORA1+" - "+(cAlias)->HORA2
endif

(cAlias)->( dbCloseArea() )
dbSelectArea("JCG")
	
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A590QtdMaxºAutor  ³ Alberto Deviciente º Data ³ 12/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define a quantidade maxima de faltas que podem ser         º±±
±±º          ³ apontadas para os alunos.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Remote e WEB                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A590QtdMax(cCodCur, cPerLet, cHabili, cTurma, cDiscip, cTpApont, dDtApon, cSubTur, cAula, cMatPrf)
Local aArea  	:= GetArea()
Local nQtd	 	:= 0
Local nQtdAulas := 0
Local lWeb 		:= IsBlind() //Verifica se estah chamando a funcao a partir da WEB
Local nPos  	:= 0
Local cQuery 	:= ""
Local cAlias  	:= GetNextAlias()
Local cAlias2  	:= GetNextAlias()
Local cDiaSem 	:= ""
Local cInDiaSem := "'1','2','3','4','5','6','7'" // 7 Dias da semana (1=Dom. 2=Seg. 3=Ter. 4=Qua. 5=Qui. 6=Sex. 7=Sab.)
Local cGrade  	:= A590BuscaGrade(cCodCur) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
Local dDtIni	
Local dDtFim	
Local dData1	
Local dData2	
Local dDtAux
Local aAulas   	:= {}
Local aDayOff   := {}
Local cCodAva 	:= if(!lWeb,M->JCG_CODAVA,"")
Local lSubTurma := JCG->( FieldPos( "JCG_SUBTUR" ) ) > 0 //Verifica se existe o campo JCG_SUBTUR na base
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM"   ) ) > 0 //Verifica se existe o campo JCG_ITEM na base
Local lJCGMatPrf:= JCG->( FieldPos( "JCG_MATPRF" ) ) > 0 //Verifica se existe o campo JCG_MATPRF na base

dbSelectArea("JAR")
JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
JAR->( dbSeek(xFilial("JAR")+cCodCur+cPerLet+cHabili) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array aDayOut com os feriados do calendario academico        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBV")
JBV->( dbSetOrder(1) )
JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )
while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+JAR->JAR_CALACA
	aAdd( aDayOff, { JBV->JBV_DTINI, JBV->JBV_DTFIM } )
	JBV->( dbSkip() )
end

if cTpApont == "1" //Apont. Diario
	dDtIni := dDtApon
	dDtFim := dDtApon
elseif cTpApont == "2" //Apont. Mensal
	
	if cGrade == "1" //Grade Semanal
		JBL->( dbSetOrder(1) )
		JBL->( dbSeek( xFilial("JBL")+cCodCur+cPerLet+cHabili+cTurma+cDiscip ) )
		dData1 := if( !Empty(JBL->JBL_DATA1) .and. JBL->JBL_DATA1 >= JAR->JAR_DATA1, JBL->JBL_DATA1, JAR->JAR_DATA1 )
		dData2 := if( !Empty(JBL->JBL_DATA2) .and. JBL->JBL_DATA2 <= JAR->JAR_DATA2, JBL->JBL_DATA2, JAR->JAR_DATA2 )
	else
		dData1 := JAR->JAR_DATA1
		dData2 := JAR->JAR_DATA2
	endif
	
	//Define a data Inicial a ser considerada
	if Month(dDtApon) == Month(dData1)
		dDtIni := dData1
	else
		dDtIni := FirstDay(dDtApon)
	endif
	
	//Define a data Final a ser considerada
	if Month(dDtApon) == Month(dData2)
		dDtFim := dData2
	else
		dDtFim := LastDay(dDtApon)
	endif
	
elseif cTpApont $ "3|4" //3=Apont. por Avaliacao; 4=Apont. por Periodo Letivo
	
	if cGrade == "1" //Grade Semanal
		JBL->( dbSetOrder(1) )
		JBL->( dbSeek( xFilial("JBL")+cCodCur+cPerLet+cHabili+cTurma+cDiscip ) )
		dData1 := if( !Empty(JBL->JBL_DATA1) .and. JBL->JBL_DATA1 > JAR->JAR_DATA1, JBL->JBL_DATA1, JAR->JAR_DATA1 )
		dData2 := if( !Empty(JBL->JBL_DATA2) .and. JBL->JBL_DATA2 < JAR->JAR_DATA2, JBL->JBL_DATA2, JAR->JAR_DATA2 )
	else
		dData1 := JAR->JAR_DATA1
		dData2 := JAR->JAR_DATA2
	endif
    
	dDtIni := dData1
	dDtFim := dData2
	
else
	Return nQtd
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Grade Semanal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cGrade == "1"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apont. Diario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cTpApont == "1"
		
		cQuery := " SELECT DISTINCT JBL_DIASEM, JBL_ITEM, JBL_HORA1, JBL_HORA2"
		cQuery += "  FROM " + RetSQLName("JBL")
		cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
		cQuery += "   AND JBL_CODCUR = '"+cCodCur+"'"
		cQuery += "   AND JBL_PERLET = '"+cPerLet+"'"
		cQuery += "   AND JBL_HABILI = '"+cHabili+"'"
		cQuery += "   AND JBL_TURMA  = '"+cTurma+"'"
		cQuery += "   AND JBL_CODDIS = '"+cDiscip+"'"
		cQuery += "   AND JBL_DIASEM = '"+Str(Dow(dDtIni),1)+"'"
		if lSubTurma
			cQuery += "   AND JBL_SUBTUR = '"+cSubTur+"'"
		endif
		if lJCGItem
			cQuery += "   AND JBL_ITEM   = '"+cAula+"'"
		endif
		if lJCGMatPrf
			cQuery += "   AND JBL_MATPRF = '"+cMatPrf+"'"
		endif
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY JBL_DIASEM, JBL_ITEM"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. ) 
		
		cQuery := " SELECT DISTINCT JD2_DIASEM, JD2_ITEM, JD2_HORA1, JD2_HORA2"
		cQuery += "  FROM " + RetSQLName("JD2")
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
		cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
		cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
		cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
		cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
		cQuery += "   AND JD2_DATA   = '"+dToS(dDtIni)+"'"
		if lSubTurma .And. !Empty(cSubTur)
			cQuery += "   AND JD2_SUBTUR = '"+cSubTur+"'"
		endif
		if lJCGMatPrf
			cQuery += "   AND JD2_MATPRF = '"+cMatPrf+"'"
		endif
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY JD2_DIASEM, JD2_ITEM"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias2, .F., .F. )

		//Verifica se eh considerado um dia letivo
		if aScan( aDayOff, {|x| dDtIni >= x[1] .and. dDtIni <= x[2]} ) == 0 //Verifica se esta data eh um dia letivo
	        if (cAlias2)->( BoF() ) .And. (cAlias2)->( EoF() )
				while (cAlias)->( !EoF() )
					//Calcula a quantidade de aulas efetivas num intervalo de horas, de acordo com o tipo de horas do curso informado
					nQtdAulas += ACHoras(cCodCur, (cAlias)->JBL_HORA1, (cAlias)->JBL_HORA2, ,cPerLet, cHabili)
					(cAlias)->( dbSkip() )
				end
			Else
				while (cAlias2)->( !EoF() )                                                                                        
					If (cAlias)->JBL_ITEM == (cAlias2)->JD2_ITEM .Or. !lJCGItem
						//Calcula a quantidade de aulas efetivas num intervalo de horas, de acordo com o tipo de horas do curso informado
						nQtdAulas += ACHoras(cCodCur, (cAlias2)->JD2_HORA1, (cAlias2)->JD2_HORA2, ,cPerLet, cHabili)
					EndIf
					(cAlias2)->( dbSkip() )
				end
				
			EndIf
		EndIf
		nQtd := nQtdAulas
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³2=Apont. Mensal; 3=Apont. por Periodo Letivo; 4=Apont. por Avaliacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cTpApont $ "2|3|4"
		
		//4=Apont. por Avaliacao
		if cTpApont == "4" .and. ExistBlock( "Ac590Ava" ) //Se existir o PE AC590Ava, ira fazer o tratamento diferenciado para os apontamentos de faltas por avaliacao
			nQtd := ExecBlock( "Ac590Ava", .F., .F., { cTpApont, cCodCur, cPerLet, cTurma, cHabili, cCodDis, cCodAva, cSubTur, lWeb } )
		else
		
			//Se a diferenca das datas Inicial e Final for menor que 7 dias, entao verifica quais dias da semana serao considerados
			//Isso pode ocorrer no caso qdo. eh o primeiro ou o ultimo mes de aula e apenas alguns dias desse mes for letivo
			if (dDtFim-dDtIni) < 7
				dDtAux := dDtIni
				cInDiaSem := ""
				while dDtAux <= dDtFim
					cDiaSem = Str(Dow(dDtAux),1)
					if !(cDiaSem $ cInDiaSem)
						cInDiaSem += "'"+cDiaSem+"',"
					endif
					dDtAux++
				end
				//Tira a ultima virgula
				if empty(cInDiaSem)
					cInDiaSem := "''"
				else
					cInDiaSem := SubStr(cInDiaSem,1,len(cInDiaSem)-1)
				endif
			endif
			
			cQuery := " SELECT DISTINCT JBL_DIASEM, JBL_ITEM, JBL_HORA1, JBL_HORA2"
			cQuery += "  FROM " + RetSQLName("JBL")
			cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
			cQuery += "   AND JBL_CODCUR = '"+cCodCur+"'"
			cQuery += "   AND JBL_PERLET = '"+cPerLet+"'"
			cQuery += "   AND JBL_HABILI = '"+cHabili+"'"
			cQuery += "   AND JBL_TURMA  = '"+cTurma+"'"
			cQuery += "   AND JBL_CODDIS = '"+cDiscip+"'"
			cQuery += "   AND JBL_DIASEM IN ("+cInDiaSem+")"
			if lSubTurma
				cQuery += "   AND JBL_SUBTUR = '"+cSubTur+"'"
			endif
			if lJCGMatPrf
				cQuery += "   AND JBL_MATPRF = '"+cMatPrf+"'"
			endif
			cQuery += "   AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY JBL_DIASEM, JBL_ITEM"
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
			
			while (cAlias)->( !EoF() )
				//Calcula a quantidade de aulas efetivas num intervalo de horas, de acordo com o tipo de horas do curso informado
				nQtdAulas := ACHoras(cCodCur, (cAlias)->JBL_HORA1, (cAlias)->JBL_HORA2, ,cPerLet, cHabili)
				
				//Armazena no array os dias da semana que possuem aulas e a quantidade de aulas em cada dia da semana
				nPos := Ascan(aAulas, { |x| x[1] == (cAlias)->JBL_DIASEM })
				if nPos > 0
					aAulas[nPos][2] += nQtdAulas
				else
					aAdd( aAulas, { (cAlias)->JBL_DIASEM, nQtdAulas } )
				endif
				(cAlias)->( dbSkip() )
			end
		    
			//Percorre todos os dias do periodo de data Inicial e Final para contar quantas faltas podem ser apontadas
			dDtAux := dDtIni
			while dDtAux <= dDtFim
				//Verifica se eh considerado um dia letivo
				if aScan( aDayOff, {|x| dDtAux >= x[1] .and. dDtAux <= x[2]} ) == 0 //Verifica se esta data eh um dia letivo
	
					//Faz a busca no array aAulas verificando se esta data eh um dia da semana que existe aula na grade deste curso
					nPos := Ascan(aAulas, { |x| x[1] == Str(Dow(dDtAux),1) })
					if nPos > 0
						nQtd += aAulas[nPos][2]
					endif
					
				endif
				dDtAux++
			end
			
		endif
		
	endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Grade Diaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apont. Diario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cTpApont == "1"
		
		cQuery := " SELECT DISTINCT JD2_DIASEM, JD2_AULA, JD2_HORA1, JD2_HORA2"
		cQuery += "  FROM " + RetSQLName("JD2")
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
		cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
		cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
		cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
		cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
		cQuery += "   AND JD2_DATA   = '"+dToS(dDtIni)+"'"
		if lSubTurma
			cQuery += "   AND JD2_SUBTUR = '"+cSubTur+"'"
		endif
		if lJCGItem
			cQuery += "   AND JD2_AULA   = '"+cAula+"'"
		endif
		if lJCGMatPrf
			cQuery += "   AND JD2_MATPRF = '"+cMatPrf+"'"
		endif 
		cQuery += "   AND JD2_REALIZ <> '2'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY JD2_DIASEM, JD2_AULA"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

		//Verifica se eh considerado um dia letivo
		if aScan( aDayOff, {|x| dDtIni >= x[1] .and. dDtIni <= x[2]} ) == 0 //Verifica se esta data eh um dia letivo
			while (cAlias)->( !EoF() )
				//Calcula a quantidade de aulas efetivas num intervalo de horas, de acordo com o tipo de horas do curso informado
				nQtdAulas += ACHoras(cCodCur, (cAlias)->JD2_HORA1, (cAlias)->JD2_HORA2, ,cPerLet, cHabili)
				(cAlias)->( dbSkip() )
			end
		endif
		
		nQtd := nQtdAulas
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³2=Apont. Mensal; 3=Apont. por Periodo Letivo; 4=Apont. por Avaliacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif cTpApont $ "2|3|4"

		//4=Apont. por Avaliacao
		if cTpApont == "4" .and. ExistBlock( "Ac590Ava" ) //Se existir o PE AC590Ava, ira fazer o tratamento diferenciado para os apontamentos de faltas por avaliacao
			nQtd := ExecBlock( "Ac590Ava", .F., .F., { cTpApont, cCodCur, cPerLet, cTurma, cHabili, cCodDis, cCodAva, cSubTur, lWeb } )
		else
		
			cQuery := " SELECT DISTINCT JD2_DATA, JD2_AULA, JD2_HORA1, JD2_HORA2"
			cQuery += "  FROM " + RetSQLName("JD2")
			cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
			cQuery += "   AND JD2_CODCUR = '"+cCodCur+"'"
			cQuery += "   AND JD2_PERLET = '"+cPerLet+"'"
			cQuery += "   AND JD2_HABILI = '"+cHabili+"'"
			cQuery += "   AND JD2_TURMA  = '"+cTurma+"'"
			cQuery += "   AND JD2_CODDIS = '"+cDiscip+"'"
			cQuery += "   AND JD2_DATA BETWEEN '"+dToS(dDtIni)+"' AND '"+dToS(dDtFim)+"'"
			if lSubTurma
				cQuery += "   AND JD2_SUBTUR = '"+cSubTur+"'"
			endif
			if lJCGMatPrf
				cQuery += "   AND JD2_MATPRF = '"+cMatPrf+"'"
			endif 
			cQuery += "   AND JD2_REALIZ <> '2'"
			cQuery += "   AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY JD2_DATA, JD2_AULA"
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
			
			while (cAlias)->( !EoF() )
				
				//Verifica se eh considerado um dia letivo
				if aScan( aDayOff, {|x| sToD((cAlias)->JD2_DATA) >= x[1] .and. sToD((cAlias)->JD2_DATA) <= x[2]} ) == 0 //Verifica se esta data eh um dia letivo
					//Calcula a quantidade de aulas efetivas num intervalo de horas, de acordo com o tipo de horas do curso informado
					nQtdAulas += ACHoras(cCodCur, (cAlias)->JD2_HORA1, (cAlias)->JD2_HORA2, ,cPerLet, cHabili)
				endif
				
				(cAlias)->( dbSkip() )
			end
		    
		    nQtd := nQtdAulas
        
		endif
		
	endif

endif

(cAlias)->( dbCloseArea() )


RestArea(aArea)

Return nQtd

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A590SeekRECºAutor  ³Alberto Deviciente  º Data ³ 14/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o R_E_C_N_O_ do registro encontrado de acordo com  º±±
±±º          ³ os valores passados por parametro.                         º±±
±±º          ³ Faz busca nas tabelas JBE e JC7                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Apont. de Faltas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Static Function A590SeekREC(cTabela, cNumRa, cCodCur, cPerLet, cHabili, cTurma, cDiscip, lOutCur)
Local aArea 	:= GetArea()
Local nRet		:= 0
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()

if cTabela == "JBE"

	//Busca o registro mais atual gravado na tabela JBE
	cQuery := "SELECT MAX(R_E_C_N_O_) REC"
	cQuery += "  FROM " + RetSQLName("JBE")
	cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
	cQuery += "   AND JBE_NUMRA  = '"+cNumRa+"'"
	cQuery += "   AND JBE_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JBE_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JBE_HABILI = '"+cHabili+"'"
	cQuery += "   AND JBE_TURMA  = '"+cTurma+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	if (cAlias)->( !EoF() )
		nRet := (cAlias)->REC
	endif
	
	(cAlias)->( dbCloseArea() )

elseif cTabela == "JC7"
	
    if lOutCur //Busca pelo OUTCUR
    
		//Busca o registro mais atual gravado na tabela JC7
		cQuery := "SELECT MAX(R_E_C_N_O_) REC"
		cQuery += "  FROM " + RetSQLName("JC7")
		cQuery += " WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
		cQuery += "   AND JC7_NUMRA  = '"+cNumRa+"'"
		cQuery += "   AND JC7_OUTCUR = '"+cCodCur+"'"
		cQuery += "   AND JC7_OUTPER = '"+cPerLet+"'"
		cQuery += "   AND JC7_OUTHAB = '"+cHabili+"'"
		cQuery += "   AND JC7_OUTTUR = '"+cTurma+"'"
		cQuery += "   AND JC7_DISCIP = '"+cDiscip+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
    else //Busca pelo CODCUR
    
		//Busca o registro mais atual gravado na tabela JC7
		cQuery := "SELECT MAX(R_E_C_N_O_) REC"
		cQuery += "  FROM " + RetSQLName("JC7")
		cQuery += " WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
		cQuery += "   AND JC7_NUMRA  = '"+cNumRa+"'"
		cQuery += "   AND JC7_CODCUR = '"+cCodCur+"'"
		cQuery += "   AND JC7_PERLET = '"+cPerLet+"'"
		cQuery += "   AND JC7_HABILI = '"+cHabili+"'"
		cQuery += "   AND JC7_TURMA  = '"+cTurma+"'"
		cQuery += "   AND JC7_DISCIP = '"+cDiscip+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
	endif
	
	if (cAlias)->( !EoF() )
		nRet := (cAlias)->REC
	endif
	
	(cAlias)->( dbCloseArea() )
	
endif

RestArea(aArea)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A590VerBaseºAutor  ³Alberto Deviciente  º Data ³ 14/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Esta funcao ter por objetivo apenas efetuar uma verificacaoº±±
±±º          ³ na base e dicionarios para alertar o usuario sobre a       º±±
±±º          ³ atualizacao da rotina e base caso necessario.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Apont. de Faltas                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A590VerBase()
Local lRet 		:= .T.
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()
Local lJCGItem	:= JCG->( FieldPos( "JCG_ITEM"   ) ) > 0 //Verifica se existe o campo JCG_ITEM na base

if lJCGItem .and. JAF->( FieldPos("JAF_TIPGRD") ) > 0 //Verifica se existem os campos na base (JCG_ITEM e JAF_TIPGRD)
	
	//1o. Passo: Verifica se a Instituicao de Ensino utiliza curso com grade diaria
	cQuery := "SELECT COUNT(JAF_COD) QTD"
	cQuery += "  FROM "+ RetSQLName("JAF")
	cQuery += " WHERE JAF_FILIAL = '"+xFilial("JAF")+"'"
	cQuery += "   AND JAF_TIPGRD = '2'" //Grade Diaria
	cQuery += "   AND D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	if (cAlias)->QTD > 0 //Se encontrar pelo menos um curso de utiliza Grade Diaria
		
		//2o. Passo: Verifica se todos os campos ITEM envolvidos na melhoria de apont. de faltas por aulas/professor ja estao com o tamanho alterado para 3 posicoes
		dbSelectArea("SX3")
		SX3->( dbSetOrder(2) ) //X3_CAMPO
		if SX3->( dbSeek("JBL_ITEM") ) .and. SX3->X3_TAMANHO != 3
			lRet := .F.
		elseif SX3->( dbSeek("JD2_ITEM") ) .and. SX3->X3_TAMANHO != 3
			lRet := .F.
		elseif SX3->( dbSeek("JCG_ITEM") ) .and. SX3->X3_TAMANHO != 3
			lRet := .F.
		elseif SX3->( dbSeek("JCH_ITEM") ) .and. SX3->X3_TAMANHO != 3
			lRet := .F.
		elseif SX3->( dbSeek("JCW_ITEM") ) .and. SX3->X3_TAMANHO != 3
			lRet := .F.
		endif
		
	endif
	
	(cAlias)->( dbCloseArea() )
	
endif

Return lRet        

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ±±
±±³Programa  ³Ac590NotAux³Autor  ³ Fernando Amorim       ³ Data ³25/mar/09 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ±±
±±³Descri‡ao ³ Auxiliara a utilizacao do parametro MV_ACAPTZR - quando    ³±±
±±³          ³ igual a .F. - 										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestao Educacional - X3_VALID do campo JCH_QTD			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC590NotAux()

M->JCH_FALTUX	:= "1"
aCols[n,GdFieldPos("JCH_FALTUX")] := "1" 

	
Return( .T. )
                                                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef(lAbono)
Local aButPe	:= {}
Local nI		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local   aRotina 	:= 	{ 	{ STR0001, "AxPesqui" , 0, 1},;	 		//"Pesquisar"
							{ STR0002, "ACA590Man", 0, 2},;	 		//"Visualizar"
							{ STR0003, "ACA590Man", 0, 3, 81},;	//"Incluir"
							{ STR0004, "ACA590Man", 0, 4, 82},;	//"Alterar"   							
							{ STR0005, "ACA590Man", 0, 5, 3}}   	//"Excluir"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nos casos onde existe o Abono de Faltas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAbono
	aAdd( aRotina, { "Abono de Faltas","ACA590Man",0,6 } )
endif

If ExistBlock("AC590Men")
	aButPe := ExecBlock("AC590Men")
	For nI := 1 to len(aButPe)
		aAdd( aRotina, aButPe[nI])
	Next nI
Endif


Return aRotina
