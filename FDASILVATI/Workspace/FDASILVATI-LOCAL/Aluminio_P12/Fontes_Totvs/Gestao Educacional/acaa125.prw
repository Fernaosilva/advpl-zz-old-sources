#INCLUDE "ACAA125.ch"
#include 'Protheus.ch'
/*                                                                                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA125  ³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento de Notas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Permitir o lancamento de notas referentes as provas realiza³±±
±±³          ³ das nos Concursos para Monitoria                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional - Monitoria                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA125()
Private cCadastro	:= OemToAnsi( STR0001 ) //'Lançamento de Notas'
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Simplesmente Mostra os Campos                                  ³
//³    3 - Inclui registros no Bancos de Dados                            ³
//³    4 - Altera o registro corrente                                     ³
//³    5 - Remove o registro corrente do Banco de Dados                   ³
//³    6 - Alteracao sem inclusao de registro                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina:= {	{STR0002,'AxPesqui'  ,0,1},; //'Pesquisar'
							{STR0003,'ACAA125Mnt',0,2},; //'Visualizar'
							{STR0004,'ACAA125Mnt',0,3} } //'Lançar Notas'
							
//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JEO' )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA125Mnt³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao - Lancamento de Notas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA125Mnt( cAlias, nReg, nOpcx )
//-- Controle de dimensoes de objetos
Local aSize			:= {}
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
//-- MSDialog
Local oDlg
//-- EnchoiceBar
Local nOpca			:= 0
//-- Controles Gerais
Local nA          := 0
Local cSeekJEP    := ""
//-- Enchoice
Private aTela[0][0]
Private aGets[0]
Private oEnch
//-- GetDados
Private aHeader	:= {}
Private aCols		:= {}
Private oGetD

//-- Apenas para executar o inicializador padrão dos campos visuais.
Inclui := .F.

RegToMemory( "JEO", .F. )

SX3->( DbSetOrder(1) )
SX3->( MsSeek('JEQ') )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JEQ' )
	If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .and. AllTrim( SX3->X3_CAMPO )#"JEQ_TIPPRO" 
		Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
	EndIf

	SX3->( DbSkip() )
EndDo

dbSelectArea('JEP')
JEP->( dbSetOrder( 3 ) )
If JEP->( MsSeek( cSeekJEP := xFilial("JEP") + M->( JEO_CODCON + JEO_CODDIS + JEO_CODCUR ) ) )

	While JEP->( !Eof() .And. JEP_FILIAL + JEP_CODCON + JEP_CODDIS + JEP_CODCUR ==  cSeekJEP )

		//-- Carrega as notas que ja foram apontadas.
		If JEQ->( MsSeek( xFilial("JEQ") + JEP->JEP_NUMINS + M->JEO_TIPPRO ) )
			Aadd( aCols, Array( Len( aHeader ) + 1 ) )
			For nA := 1 To Len( aHeader )
				If	aHeader[nA,10] != "V"
					aCols[Len( aCols ), nA] := JEQ->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
				Else
					aCols[Len( aCols ), nA] := Iif(AllTrim(aHeader[nA,2])=="JEQ_NUMRA",JEP->JEP_NUMRA,CriaVar( aHeader[nA,2] ))
				EndIf
			Next nA
			aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.
		Else
			//-- Carrega as notas  alunos inscritos no concurso.
			Aadd( aCols, Array( Len( aHeader ) + 1 ) )
			GdFieldPut( 'JEQ_NUMINS', JEP->JEP_NUMINS       , Len( aCols ) )
			GdFieldPut( 'JEQ_SITPR' , CriaVar('JEQ_SITPR')  , Len( aCols ) )
			GdFieldPut( 'JEQ_NOTPRO', CriaVar('JEQ_NOTPRO') , Len( aCols ) )
			GdFieldPut( 'JEQ_NUMRA' , JEP->JEP_NUMRA        , Len( aCols ) )
			GdFieldPut( 'JEQ_NOME'  , Posicione("JA2",1,xFilial("JA2")+JEP->JEP_NUMRA,"JA2_NOME"), Len( aCols ) )
			aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.
		EndIf
	
		JEP->( dbSkip() )

	EndDo	

Else

	MsgStop( OemToAnsi( STR0005 ) ) //"Não existem alunos inscritos!"

	Return Nil

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a nota pode ser apontada em relacao a proficiencia da prova anterior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpcx == 2) .or. ACAA125Nota(.f.) 

	//-- Calcula as dimensoes dos objetos
	aSize  := MsAdvSize(.T.)
		
	AAdd( aObjects, { 100,50,.T.,.T. } )
	AAdd( aObjects, { 100,50,.T.,.T. } )
		
	aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
		
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
		oEnch := MsMGet():New( cAlias, nReg,2,,,,, aPosObj[1],, 3, , , , , ,.T. )
		//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos  ,lDeleta , aAlter,nFreeze,lEmpty,                       nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
		oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], Iif( nOpcx==5, 4,Iif( nOpcx==7, 2, nOpcx ) ),'AllWaysTrue','AllWaysTrue',, .F.,,,, Len( aCols ) )
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif( Obrigatorio(aGets,aTela) .And. oGetD:TudoOk(), (nOpca:= 1, oDlg:End()), nOpca:=0 ) }, {|| oDlg:End() } )
		
	//-- Apos confirmar
	If	nOpca == 1 .And. nOpcx != 2  	   
		Begin Transaction
			ACAA125Grv( nOpcx )
		End Transaction
	EndIf

EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA125Grv³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Alunos x Provas                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA125Grv( nOpcx )
Local nA      := 0
Local nB      := 0
Local cSitApr := ""

//-- Grava JEQ - Alunos X Provas.
For nA := 1 To Len( aCols )
	If !GDdeleted( nA )
	   If JEQ->( MsSeek( xFilial("JEQ") + GDFieldGet( "JEQ_NUMINS", nA )+M->JEO_TIPPRO ) )
			RecLock( "JEQ", .F. )		                                          
	   Else
			RecLock( "JEQ", .T. )		                                          					  
	   EndIf

	   For nB := 1 To Len( aHeader )
	    	If aHeader[nB, 10] <>"V"
	    		JEQ->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
	   	EndIf
	   Next nB                                                      

		//-- Se o Aluno nao compareceu.
		If Empty( GdFieldGet( "JEQ_NOTPRO", nA ) )
			cSitApr := StrZero( 4, Len( JEQ->JEQ_SITPR ) ) //-- Nao Compareceu.
  		Else
  			//-- Calcula a situacao do aluno, com base na nota minima do concurso.
  			If JEL->( MsSeek( xFilial("JEL") + M->JEO_CODCON + M->JEO_CODDIS ) )
  				If GdFieldGet( "JEQ_NOTPRO", nA ) >= JEL->JEL_NOTMIN
  					cSitApr := StrZero( 1, Len( JEQ->JEQ_SITPR ) ) //-- Aprovado.
  				Else
					cSitApr := StrZero( 2, Len( JEQ->JEQ_SITPR ) ) //-- Reprovado.
  				EndIf
  			EndIf
  		EndIf
		//-- Se o aluno nao compareceu ou foi reprovado, verifica o proficiente.
 		If ( cSitApr       == StrZero( 4, Len( JEQ->JEQ_SITPR ) )    .Or.;
  		     cSitApr       == StrZero( 2, Len( JEQ->JEQ_SITPR ) ) ) .And.;
  		     M->JEO_PROFIC == StrZero( 1, Len( M->JEO_PROFIC ) )
    			     
  		     cSitApr := StrZero( 5, Len( JEQ->JEQ_SITPR ) ) //-- Nao Classificado.
  		EndIf
		JEQ->JEQ_FILIAL := xFilial("JEQ")
		JEQ->JEQ_SITPR := cSitApr
		JEQ->JEQ_TIPPRO := M->JEO_TIPPRO
	   JEQ->(MsUnLock())
	Else                
	   If JEQ->( MsSeek( xFilial("JEQ") + GDFieldGet( "JEQ_NUMINS", nA ) + M->JEO_TIPPRO ) )
			RecLock("JEQ", .F.)		    
		   JEQ->(dbDelete())
		   JEQ->(MsUnLock())													  		    
		EndIf   
	EndIf    
Next nA

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA125Vld³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA125Vld()
Local lRet   := .T.
Local cCampo := ReadVar()

If AllTrim( cCampo ) == "M->JEQ_NOTPRO" .And. !Empty( GdFieldGet( "JEQ_SITPR", n ) )
	GdFieldPut( "JEQ_SITPR", Space( Len( JEQ->JEQ_SITPR ) ), n )
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACAA125Nota | Autor ³ Marco Aurelio       ³ Data ³17/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida regra de proficiencia no apontamento das notas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA125Nota(ExpL1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Determina se a chamada desta rotina foi efetuada a ³±±
±±³          ³         partir do valid                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA125 - Chamada a partir do X3_VALID do campo JEQ_NOTPRO ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA125Nota(lValid)
Local lRet     := .T.      			// Conteudo de retorno
Local aArea    := GetArea()			// Ambiente a ser restaurado no retorno desta funcao da area atual ativa
Local aAreaJEO := JEO->(GetArea())	// Ambiente a ser restaurado no retorno desta funcao da tabela JEO
Local cKeyJEO  := ""				// Chave para comparacao do concurso X prova

DEFAULT lValid := .t.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda dados do registro anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cKeyJEO := JEO->(JEO_FILIAL+JEO_CODCON+JEO_CODCUR+JEO_PERLET+JEO_CODHAB+JEO_CODDIS)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na prova anterior do calendario para validar se foi determinado proficiencia para ³
//³apontamento de nota em proximas provas.                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JEO->(dbSkip(-1))

If 	JEO->(JEO_FILIAL+JEO_CODCON+JEO_CODCUR+JEO_PERLET+JEO_CODHAB+JEO_CODDISS) == cKeyJEO .and.;
	JEO->JEO_PROFIC == "1"	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona na tabela de apontamento de notas para verificar a situacao do aluno na prova anterior³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JEQ->( MsSeek( xFilial("JEQ") + GDFieldGet("JEQ_NUMINS",Iif(lValid,n,1)) + JEO->JEO_TIPPRO ) )

		If lValid

			If JEQ->JEQ_SITPR == StrZero(5,Len( JEQ->JEQ_SITPR )) 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³STR0007 - Nota nao pode ser apontada, pois o aluno nao foi classificado na prova proficiente       ³
				//³          anterior.                                                                                ³
				//³STR0008 - Atencao                                                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsgStop(STR0007,STR0008)	
	
				lRet := .f.
				
			EndIf	
	
		Else
		
			If JEQ->JEQ_SITPR == StrZero(3,Len( JEQ->JEQ_SITPR ))

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³STR0006 - Apontamento de nota nao pode ser efetuado nesta prova, pois a prova proficiente anterior ³
				//³          nao teve suas notas lancadas.                                                                ³
				//³STR0008 - Atencao                                                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsgStop(STR0006,STR0008)	
		
				lRet := .f.
	
			EndIf
			
		EndIf	
		
	EndIf	
	
EndIf

JEO->(RestArea(aAreaJEO))
RestArea(aArea)

Return( lRet )