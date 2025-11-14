#include "ACAA760.CH"
#include "PROTHEUS.CH"
                                                                                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACAA760  ณ Autor ณ Rafael Rodrigues      ณ Data ณ 27/08/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Apontamento de Notas por Atividade.                        ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                   					      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Void                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAESP                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA760()

Private aRotina     := MenuDef() // Implementa menu funcional
private cCadastro 	:= STR0006 //"Apontamento de Notas de Atividade"
private aSize	  	:= MsAdvSize(,.F.,430)
private aObjects  	:= {}
private aPosObj   	:= {}
private aSizeAut  	:= MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private lSeq := JBE->(FieldPos("JBE_SEQ") > 0)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()


aAdd( aObjects, { 100,  90, .T., .F. } )
aAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ajusta o dicionario SX3 para nao permitir editar os campos chave na alteracao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACmBrowse( 6, 1,22,75,"JDB")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA760Man บAutor  ณRafael Rodrigues    บ Data ณ  23/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA760Man(cAlias, nReg, nOpc)
Local oDlg
Local i		   	:= 0
Local nOpca	   	:= 0
Local aAux
Local nPosNome
Local bWhile   	:= { || }
Local lUsaProf 	:= JDB->( FieldPos( "JDB_MATPRF" ) # 0 )
Local lOk      	:= .T.
Local aButtons	:= {{ 'BRANCO' , { || ACA590Leg() }, STR0015 }} 								// Legenda
Local cSituacao	:= If(Posicione("SX3",2,"JDC_FLGSIT","X3_CAMPO" )=="JDC_FLGSIT","A","7/8/9/A")	// Valida a exist๊ncia do campo para exibir ou nใo o flag de alunos trancados
Local nPosCham  := 0 
Local cSeq      := ""

Private aTela[0][0]
Private aGets[0]
Private oGetd
Private aHeader	:= {}
Private aCols	:= {}
Private cEqvCon
Private lConceito
Private aColsOriJDC
Private lSubTurma	:= JDA->( FieldPos( "JDA_SUBTUR" ) ) > 0
Private lExistSubT	:= .F.


if nOpc == 4 .Or. nOpc == 5
	If ExistBlock("AC760ALT")
		If !ExecBlock("AC760ALT")
			Return
		Endif  
	Endif
	if !SoftLock("JDB") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
	
	if !ACExcApo(JDB->JDB_CODCUR,JDB->JDB_PERLET,JDB->JDB_HABILI,JDB->JDB_TURMA)   // verifica se e permitido alterar/excluir apontamentos   
	    Return
	endif

	if ! ACNivSec( , JDB->JDB_CODCUR )
		Return( NIL )
	endif
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria variaveis de memoria do Header ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory( cAlias, nOpc == 3 )

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JDC") )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera o aHeader para os campos da GetDados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
while SX3->( !eof() .and. X3_ARQUIVO == "JDC" )
	
	if X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL           
	
		If AllTrim(SX3->X3_CAMPO) <> "JDC_CHAMAD" .or. GetNewPar( "MV_ACNCHAM", .T. )
		
			SX3->( Aadd(aHeader,{ If(AllTrim(SX3->X3_CAMPO) == "JDC_FLGSIT", " " , alltrim( X3Titulo() ) )	,;
			AllTrim(X3_CAMPO)	,;
			iif(Upper(Substr(X3_PICTVAR,1,2))=="U_",Eval({||&X3_PICTVAR}),X3_PICTURE)	,;
			X3_TAMANHO			,;
			X3_DECIMAL			,;
			X3_VALID			,;
			X3_USADO			,;
			X3_TIPO				,;
			X3_ARQUIVO			,;
			X3_CONTEXT			} ))
		
		Endif
		
	endIf
	
	SX3->( dbSkip() )
	
end

nPosNome := aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JDC_NOMALU"} )

if nOpc <> 3	// Nao sendo inclusao
	
	JDC->( dbSetOrder(1) )
	JDC->( dbSeek(xFilial("JDC")+JDB->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID)) )
	
	while !JDC->( eof() ) .and. JDC->( JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID) == xFilial("JDC")+JDB->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID)
		
		// Procura alguma linha ativa desta disciplina na JC7 do aluno.

		if JDC->JDC_OUTRAT == '1'	// Aluno de outra turma  
			//Busca o SEQ da JC7 a ser considerado para o aluno em questao
			cSeq := ACSeqJC7(JDC->JDC_NUMRA, JDC->JDC_CODCUR, JDC->JDC_PERLET, JDC->JDC_TURMA, JDC->JDC_HABILI, JDC->JDC_CODDIS, .T.)

			JC7->( dbSetOrder(8) )
			JC7->( dbSeek( xFilial("JC7")+JDC->(JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS) ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP == xFilial("JC7")+JDC->( JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS ) .and. M->JDB_TIPATI == "1" .and. (JC7_SITUAC $ cSituacao .or. iif(lSeq .and. alltrim(JC7_SEQ) <> alltrim(cSeq), .T. , .F. ) ) )  
				JC7->( dbSkip() )
			end
			
			if JC7->( JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP ) <> xFilial("JC7")+JDC->( JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS )
				JDC->( dbSkip() )
				loop
			endif
		else
			//Busca o SEQ da JC7 a ser considerado para o aluno em questao
			cSeq := ACSeqJC7(JDC->JDC_NUMRA, JDC->JDC_CODCUR, JDC->JDC_PERLET, JDC->JDC_TURMA, JDC->JDC_HABILI, JDC->JDC_CODDIS, .F.)

			JC7->( dbSetOrder(1) )
			JC7->( dbSeek( xFilial("JC7")+JDC->(JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS) ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+JDC->( JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS ) .and. M->JDB_TIPATI == "1" .and. ( JC7_SITUAC $ cSituacao .or. iif(lSeq .and. alltrim(JC7_SEQ) <> alltrim(cSeq), .T. , .F. )) )
				JC7->( dbSkip() )
			end
			
			if JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) <> xFilial("JC7")+JDC->( JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS )
				JDC->( dbSkip() )
				loop
			endif
		endif
		
		//-- Se existir o conceito de Sub-Turmas, carrega o aCols somento com os alunos da mesma turma (JC7_SUBTUR).
		If lSubTurma .And. ( ACSubTurma( M->JDB_CODCUR, M->JDB_PERLET, M->JDB_HABILI, M->JDB_TURMA, M->JDB_CODDIS, , 2, .F. ) .And. JC7->JC7_SUBTUR <> M->JDB_SUBTUR )
			JDC->( dbSkip() )
			loop
		EndIf
		             
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Trazer os alunos apenas do professor informado no campo JCG_MATPRF ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lUsaProf

			M->JDB_MATPRF := If( nOpc == 5, Space( TamSX3("JDB_MATPRF")[1] ), M->JDB_MATPRF )

	  		lOk := Empty(M->JDB_MATPRF)
	  		
			If ! lOk        
	
				JC7->(dbSetOrder(1))  // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP
			
				If JC7->(dbSeek( xFilial("JC7")+JDC->JDC_NUMRA+JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS)))
					bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+JDC->JDC_NUMRA+JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS) }
				Else
					JC7->(dbSetOrder(8))  // JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTTUR+JC7_OUTHAB+JC7_DISCIP           
					JC7->(dbSeek( xFilial("JC7")+JDC->JDC_NUMRA+JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS)))
					bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP) == xFilial("JC7")+JDC->JDC_NUMRA+JDC->(JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS) }
				EndIf
		                   
				Do While Eval( bWhile ) .and. JC7->( !Eof() ) .and. !lOk
					if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
						JC7->( dbSkip() )
						Loop
					endif

				
		            lOk := ( M->JDB_MATPRF $ JC7->( JC7_CODPRF + "/" + JC7_CODPR2 + "/" + JC7_CODPR3 + "/" + JC7_CODPR4 + "/" + JC7_CODPR5 + "/" + JC7_CODPR6 + "/" + JC7_CODPR7 + "/" + JC7_CODPR8 ) )
			        JC7->( dbSkip() )
				EndDo
				
			EndIf
		
		EndIf
		
		If lOk .Or. ! lUsaProf
			JBE->(dbSetOrder(1)) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_SEQ, R_E_C_N_O_, D_E_L_E_T_
			JBE->(dbSeek(xFilial() + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA + Iif(lSeq, cSeq, "") ))
 
			aAux := Array( len(aHeader)+1 )
			
			for i := 1 to len( aHeader )
				if aHeader[i][10] == "V"  // Campo virtual

						if AllTrim(aHeader[i][2]) == "JDC_FLGSIT"
							If  JBE->JBE_ATIVO $ "1|2|5" 
								Do Case
									Case JC7->JC7_SITUAC == "7"
										aAux[i] := "BR_AMARELO"
									Case JC7->JC7_SITUAC == "8"
										aAux[i] := "BR_AZUL"
									Case JC7->JC7_SITUAC == "9"
										aAux[i] := "BR_VERMELHO"
									OtherWise
										aAux[i] := "BR_VERDE"
								EndCase	
							Else
										aAux[i] := "BR_VERMELHO"
							EndIf			
								
						else
							if AllTrim(aHeader[i][2]) == "JDC_CHAMAD"
								aAux[i] := Ac290NrCh(JBE->JBE_NUMRA,M->JDB_CODCUR,M->JDB_PERLET,M->JDB_TURMA,M->JDB_HABILI)
							else
								aAux[i] := CriaVar( AllTrim(aHeader[i][2]) )
							endif
						endIf

				else
					aAux[i] := JDC->( FieldGet( FieldPos( aHeader[i][2] ) ) )
				endIf
			next i
			
			aAux[len(aHeader)+1] := .F.
			
			aAdd( aCols, aClone(aAux) )    
			
		EndIf	
		
		
		JDC->( dbSkip() )
		
	end
	
	If nOpc == 2 .Or. nOpc == 4
		MontaCols(.F.)
	EndIf
	
	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrdena a aCols por numero de chamada ou ordem alfabeticaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if getNewPar('MV_ACNCHAM',.F.)
		nPosCham := aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JDC_CHAMAD"} )
		aCols := aSort( aCols,,, { |x,y| x[nPosCham] < y[nPosCham] } )
	else
		aCols := aSort( aCols,,, { |x,y| x[nPosNome] < y[nPosNome] } )
	endif
	
	A760Concei()
	
endif

if Empty( aCols )
	ZeraCols()
endif

n := 1

dbSelectArea( cAlias )

Define MsDialog oDlg title cCadastro from aSize[7],0 to aSize[6],aSize[5] of oMainWnd pixel
EnChoice( cAlias, nReg,nOpc,,,,, aPosObj[1], , , , , , , ,.T. )

// Gera copia do aCols para mapear alteracoes e abrir o campo memo de motivo para edicao
aColsOriJDC := aClone(aCols)

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AC760LOk","AC760TOk",,.T.,,,,Len(aCols))
oGetd:oBrowse:bGotFocus := {||A760Concei()}

Activate MsDialog oDlg on init EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. ACA590LGrv("JDC_FLGSIT",nOpc) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,If(GdFieldPos("JDC_FLGSIT")>0,aButtons,NIL))

If ( nOpcA == 1 ) .and. ( nOpc # 2 )
	ACA760Grv( nOpc )
Endif

JDB->( msUnlock() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760Lok  บAutor  ณRafael Rodrigues    บ Data ณ  27/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao da linha da GetDados.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760LOk()
local lRet := .T.

if !GDDeleted( n )
	if Empty( GDFieldGet( "JDC_NUMRA" ) ) .or. Empty( GDFieldGet( "JDC_COMPAR" ) )
		Help("", 1, "OBRIGAT")
		lRet := .F.
	elseif GDFieldGet("JDC_COMPAR",n) == "2" .and. GDFieldGet("JDC_NOTA",n) > 0
		Aviso( STR0007, STR0009, {"Ok"} )	// "Nใo ้ permitido apontar nota maior que zero para um aluno que nใo compareceu."
		lRet := .F.
	endif
	
	if lRet .and. altera	// Verifica se houve alteracao e pede a digitacao do log.
		JDC->( dbSetOrder(1) )
		if JDC->( dbSeek(xFilial("JDC")+M->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID)+GDFieldGet("JDC_NUMRA")) )
			if	Empty(GDFieldGet("JDC_MOTALT"))				.and.	;
				(GDFieldGet("JDC_NOTA")	 <> JDC->JDC_NOTA	.or.	;
				GDFieldGet("JDC_COMPAR")<> JDC->JDC_COMPAR	.or.	;
				GDFieldGet("JDC_DTCHAM")<> JDC->JDC_DTCHAM			)
				
				Aviso( STR0007, STR0011, {"Ok"} )	//"Problema"###"Informe o motivo da altera็ใo deste apontamento."
				lRet := .F.
			endif
		endif
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760Tok  บAutor  ณRafael Rodrigues    บ Data ณ  27/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao da linha da GetDados.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760Tok()
local lRet := AC760LOk()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA760Grv บAutor  ณRafael Rodrigues    บ Data ณ  26/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao das informacoes.                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA760Grv( nOpc )

Local i
Local j
Local aAtivids	  := {}
Local aCalcMed	  := {}
Local lFezTodas
Local nNotas
Local nPesos
Local nNota
Local nJDCAnt
Local cNumRA
Local cChavePesq := ""
Local cChaveComp := ""
Local nPosNumRA  := Ascan(aHeader, { |x| x[2] == "JDC_NUMRA" })
Local nA         := 0
Local lSemIntegrada := .F.
Local lAC760Alu	 := ExistBlock("AC760Alu")
Local lAC760VerAt:= ExistBlock("AC760VerAt")
Local lNovo
Local lCompar	 := .F.	// Indica se o aluno compareceu em pelo menos uma atividade
Local aAreaJDA
Local lConsNCA   := JDA->( FieldPos( "JDA_CONSNC" ) # 0 )
Local nTotnota   := 0 //-- Variavel utilizada pelo P.E. AC760VERAT/AC760CALCM, responsavel pelo calculo de media aritmetica.
Local nTotaval   := 0 //-- Variavel utilizada pelo P.E. AC760VERAT/AC760CALCM, responsavel pelo calculo de media aritmetica.
Local lNovoCM    := GetNewPar( "MV_ACCALCM", .F. )
Local aDelJDC    := {}
Local cSeekJDC   := ""      
Local cSeekJDA	 := ""	
Local nPosLeg	 := Ascan(aHeader, { |x| x[2] == "JDC_FLGSIT" }) 
Local cDiscip
Local cAtivid  
Local cCodAva
Local cQuery
Local cTipoAti
Local cTipoAva

If nOpc == 5	// Excluir

	If Select("JDB") > 0
		JDB->(Dbclosearea())
	EndIf	
/*	JDB->( dbSetOrder(1) )
	
	If JDB->( dbSeek( xFilial("JDB")+M->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID) ) )*/
   	   
   	    cQuery := " SELECT JDB_CODCUR, JDB_PERLET, JDB_HABILI, JDB_TURMA, JDB_CODDIS, JDB_CODAVA, JDB_ATIVID, R_E_C_N_O_ JDBREC"
   	    if lSubTurma
	   	    cQuery += ", JDB_SUBTUR"
   	    endif
   	    cQuery += "  FROM " + retsqlname('JDB')
		cQuery += " WHERE JDB_FILIAL = '" + xFilial('JDB')  + "'"
 		cQuery += " AND JDB_CODCUR = '" +  M->JDB_CODCUR  + "'" 
		cQuery += " AND JDB_PERLET = '" +  M->JDB_PERLET + "'" 
		cQuery += " AND JDB_HABILI = '" +  M->JDB_HABILI + "'" 
		cQuery += " AND JDB_TURMA = '"  +  M->JDB_TURMA + "'" 
		cQuery += " AND JDB_CODAVA = '" +  M->JDB_CODAVA+ "'" 
        If M->JDB_TIPATI <> "2"
	        cQuery += " AND JDB_CODDIS = '"+M->JDB_CODDIS+ "'"
        EndIf
		cQuery += " AND JDB_ATIVID = '" +  M->JDB_ATIVID + "'" 
		if lSubTurma
			cQuery += " AND JDB_SUBTUR = '" +  M->JDB_SUBTUR + "'" 
		endif
		cQuery += " AND D_E_L_E_T_ <> '*' 
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"JDB1", .F., .T.)

	dbSelectArea("JDB1")      
	dbGoTop()	         
	
	While !JDB1->(Eof())
	   cMatPRF := Posicione("JD9",1,xFilial("JD9")+JDB1->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)+if(lSubTurma .And. !Empty(JDB1->JDB_SUBTUR), JDB1->JDB_SUBTUR ,""),"JD9_MATPRF")
       cTipoAti:= Posicione("JDA",1,xFilial("JDA") + JDB1->JDB_CODCUR + JDB1->JDB_PERLET + JDB1->JDB_HABILI + JDB1->JDB_TURMA + JDB1->JDB_CODDIS + JDB1->JDB_CODAVA + JDB1->JDB_ATIVID + if(lSubTurma .And. !Empty(JDB1->JDB_SUBTUR), JDB1->JDB_SUBTUR ,""),"JDA_TIPO")
       cTipoAva:= POSICIONE("JBQ",3,XFILIAL("JBQ")+JDB1->JDB_CODCUR+JDB1->JDB_PERLET+JDB1->JDB_HABILI+JDB1->JDB_CODAVA,"JBQ_TIPO")                             

		JDC->( dbSetOrder(1) )
	    
	    JDC->( dbSeek( cSeekJDC := xFilial("JDC")+JDB1->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID ) ) )
		
		While JDC->( !Eof() .And. JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID == cSeekJDC )

			//-- Se existir o conceito de Sub-Turmas, exclui apenas os apontamento dos alunos da mesma turma (JC7_SUBTUR).
			If lSubTurma .And. ( ACSubTurma( JDB1->JDB_CODCUR, JDB1->JDB_PERLET, JDB1->JDB_HABILI, JDB1->JDB_TURMA, JDB1->JDB_CODDIS, , 2, .F. ) .And. Posicione("JC7",1,xFilial("JC7")+JDC->( JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS ), "JC7_SUBTUR" ) <> JDB1->JDB_SUBTUR )
				JDC->( dbSkip() )
				loop
			EndIf

			Aadd( aDelJDC, JDC->( Recno() ) )
			
			JDC->( dbSkip() )
		EndDo
		
		For nA := 1 To Len( aDelJDC )
		
			JDC->( dbGoto( aDelJDC[nA ] ) )

			// Verifica se existe nota ja apontada a partir desta atividade, e exclui o apontamento tambem.
			JBS->( dbSetOrder(1) )	// JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
			
			If JBS->( dbSeek(xFilial("JBS")+JDB1->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)+JDC->JDC_NUMRA) )
				Aadd( aCalcMed, { JDC->JDC_NUMRA, JDC->JDC_OUTRAT })
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณdeleta o historico da nota - integridade referencialณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				while JD7->( dbSeek(xFilial("JD7")+JDB1->JDB_CODCUR+JDB1->JDB_PERLET+JDB1->JDB_HABILI+JDB1->JDB_TURMA+JDB1->JDB_CODDIS+cMatPRF+JDC->JDC_NUMRA ) )
					JD7->(RecLock("JD7",.F.))
					JD7->( dbDelete() )
					JD7->( msUnlock() )
				end
				
				RecLock("JBS", .F.)
				JBS->( dbDelete() )
				JBS->( msUnlock() )
				
				// Se nao restar mais itens neste apontamento, elimina o cabecalho do apontamento.
				If JBS->( !dbSeek(xFilial("JBS")+JDB1->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)) )
					JBR->( dbSetOrder(1) )
					
					If JBR->( dbSeek(xFilial("JBR")+JDB1->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)) )
						RecLock("JBR", .F.)
						JBR->( dbDelete() )
						JBR->( msUnlock() )
					EndIf
				EndIf
			EndIf
			
			RecLock("JDC", .F.)
			
			MSMM(JDC->JDC_CODMOT,,,,2)	// Exclui o memo.
			
			JDC->( dbDelete() )
			JDC->( msUnlock() )
			
			if ! lNovoCM
				AC760CALCM(JDB1->JDB_CODCUR, JDB1->JDB_PERLET, JDB1->JDB_HABILI, JDB1->JDB_TURMA, JDB1->JDB_CODDIS, @aCalcMed, cTipoAva,nOpc)
			endif	
		Next nA
		         
		if lNovoCM
			AC760CALCM(JDB1->JDB_CODCUR, JDB1->JDB_PERLET, JDB1->JDB_HABILI, JDB1->JDB_TURMA, JDB1->JDB_CODDIS, @aCalcMed, M->JDB_TIPAVA,nOpc)
		endif	
		
		JDB->( dbSetOrder(1) )
	
		JDB->( dbGoto( JDB1->JDBREC ) )
		RecLock( "JDB", .F. )
		JDB->( dbDelete() )
		JDB->( msUnlock() )
		
	  	JDB1->(dbskip())
		
		// Executa gravacao do Log de alteracao
		A760HistNotas(nOpc,.f. )
		
	EndDo
	JDB1->(Dbclosearea())
	
Else

	// Alimenta o array aAtivids com as atividades existenstes para esta avaliacao.
	// este array sera utilizado para saber se o aluno ja fez todas as atividades e calcular a nota para a avaliacao.

	if M->JDB_TIPATI <> "2"
		If lSubturma
  			JDA->( dbSetOrder(6) ) //JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_SUBTUR+JDA_ATIVID
	   		cSeekJDA := xFilial("JDA") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + M->JDB_CODDIS + M->JDB_CODAVA + Iif(lSubTurma, M->JDB_SUBTUR, "")
						
	 	Else
			JDA->( dbSetOrder(1) ) //JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_ATIVID
			cSeekJDA :=  xFilial("JDA") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + M->JDB_CODDIS + M->JDB_CODAVA 

		EndIf	

		JDA->( dbSeek( cSeekJDA ) )
		While JDA->( !Eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA ) + Iif(lSubTurma, JDA->JDA_SUBTUR, "") == cSeekJDA
			aAdd( aAtivids, {JDA->JDA_ATIVID, JDA->JDA_PESO, JDA->JDA_TIPO, If(lConsNCA,JDA->JDA_CONSNC,"1")} )
			JDA->( dbSkip() )
		EndDo
	endif
	
	For i := 1 To Len( aCols )
	
		//So efetuar grava็๕es dos alunos regulares
		If nPosLeg > 0 .And. aCols[i][nPosLeg] <> "BR_VERDE"
			Loop
		EndIf
	
		nTotNota := 0
		nTotAval := 0
   	
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Pesquisa o Arquivo JDA.                                                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//		dbSelectArea("JDA")
//		dbSetOrder(5)


		cQuery := " SELECT * FROM " + retsqlname('JDA')
		cQuery += " WHERE JDA_FILIAL = '" + xFilial('JDA')  + "'"
		cQuery += " AND JDA_CODCUR = '" +  M->JDB_CODCUR  + "'" 
		cQuery += " AND JDA_PERLET = '" +  M->JDB_PERLET + "'" 
		cQuery += " AND JDA_HABILI = '" +  M->JDB_HABILI + "'" 
		cQuery += " AND JDA_TURMA = '"  +  M->JDB_TURMA + "'" 
		cQuery += " AND JDA_CODAVA = '" +  M->JDB_CODAVA+ "'" 
        If M->JDB_TIPATI <> "2"
	        cQuery += " AND JDA_CODDIS = '"+M->JDB_CODDIS+ "'"
        EndIf
		cQuery += " AND JDA_ATIVID = '" +  M->JDB_ATIVID + "'" 
		cQuery += " AND D_E_L_E_T_ <> '*' 

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"JDA1", .F., .T.)

	dbSelectArea("JDA1")      
	dbGoTop()	         

  			cDiscip:= M->JDB_CODDIS
	  		cAtivid:=M->JDB_ATIVID		
            cCodAva:=M->JDB_CODAVA
			While JDA1->(!Eof()) .And. JDA1->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODAVA+ Iif(M->JDB_TIPATI <> "2",JDA_CODDIS+JDA_ATIVID,"") ) == xFilial("JDA") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA +M->JDB_CODAVA + Iif(M->JDB_TIPATI <> "2",M->JDB_CODDIS + M->JDB_ATIVID,"")

			   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Se o tipo da avaliacao for Integrada, o tipo da Atividade tambem deve ser.        ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If (M->JDB_TIPATI <> "2" .And. JDA1->JDA_TIPO == "2" )
				    JDA1->(dbSkip())   
					Loop
				EndIf
				
		  		cDiscip:= JDA1->JDA_CODDIS


				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Realiza a gravacao do apontamento.                                                ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			   	
				JDB->( dbSetOrder(1) )
				if JDB->( !dbSeek( xFilial("JDB") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + cDiscip + cCodAva + cAtivid + If( lSubTurma, M->JDB_SUBTUR, "" ) ) )
					RecLock( "JDB", .T. )			
				
					For nA := 1 To FCount()
						If Type("M->" + FieldName(nA)) <> "U"
							If     FieldName(nA) == "JDB_CODDIS"
								JDB->( FieldPut(nA, cDiscip) )
							ElseIf FieldName(nA) == "JDB_ATIVID"
								JDB->( FieldPut(nA,  cAtivid ) )
							Else
								JDB->( FieldPut(nA, &("M->" + FieldName(nA)) ) )
							EndIf
						EndIf
					Next nA				
					/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณO campo FILIAL deve ser gravado apos a sequencia de FIELDPUT,ณ
					//ณpara que o mesmo nao seja sobrescrito                        ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
					JDB->JDB_FILIAL := xFilial("JDB")				
					JDB->( msUnlock() )
				elseif JDB->( FieldPos( "JDB_MATPRF" ) # 0 )
					RecLock( "JDB", .F. )
					JDB->JDB_MATPRF := M->JDB_MATPRF
					JDB->( MsUnlock() )				
				endif
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Pesquisa o Arquivo JDC (Itens das Notas por atividade).                           ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				JDC->( dbSetOrder(1) )
				lNovo := JDC->( !dbSeek( xFilial("JDC") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + cDiscip + M->JDB_CODAVA + cAtivid + aCols[i][nPosNumRA] ) )
				
				RecLock( "JDC", lNovo )
				
				If GDDeleted( i ) .and. JDC->( !lNovo )
					// Verifica se existe nota ja apontada a partir desta atividade, e exclui o apontamento tambem.
					JBS->( dbSetOrder(1) )	// JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
					
					If JBS->( dbSeek(xFilial("JBS") + JDB->JDB_CODCUR + JDB->JDB_PERLET + JDB->JDB_HABILI + JDB->JDB_TURMA + M->JDB_CODDIS + JDB->JDB_CODAVA + JDC->JDC_NUMRA) )
						If Empty(Ascan(aCalcMed, { |x| x[1] == JDC->JDC_NUMRA }))
							Aadd( aCalcMed, { JDC->JDC_NUMRA, JDC->JDC_OUTRAT })
						EndIf
						
						RecLock("JBS", .F.)
						JBS->( dbDelete() )
						JBS->( msUnlock() )
						
						// Se nao restar mais itens neste apontamento, elimina o cabecalho do apontamento.
						If JBS->( !dbSeek(xFilial("JBS") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + M->JDB_CODDIS + M->JDB_CODAVA))
							JBR->( dbSetOrder(1) )
							
							If JBR->( dbSeek(xFilial("JBR") + JDB->JDB_CODCUR + JDB->JDB_PERLET + JDB->JDB_HABILI + JDB->JDB_TURMA + M->JDB_CODDIS + JDB->JDB_CODAVA))
								RecLock("JBR", .F.)
								JBR->( dbDelete() )
								JBR->( msUnlock() )
							EndIf
						EndIf
					EndIf
					
					JDC->( dbDelete() )
					
					AC760CALCM(JDA1->JDA_CODCUR,  JDA1->JDA_PERLET,  JDA1->JDA_HABILI,  JDA1->JDA_TURMA, JDA1->JDA_CODDIS, @aCalcMed, M->JDB_TIPAVA,nOpc)
					
				ElseIf !GDDeleted( i )
					
					If lNovo
						JDC->JDC_FILIAL := xFilial("JDC")
						JDC->JDC_CODCUR := JDB->JDB_CODCUR
						JDC->JDC_PERLET := JDB->JDB_PERLET
						JDC->JDC_HABILI := JDB->JDB_HABILI
						JDC->JDC_TURMA  := JDB->JDB_TURMA
						JDC->JDC_CODDIS := cDiscip
						JDC->JDC_CODAVA := JDB->JDB_CODAVA
						JDC->JDC_ATIVID := cAtivid
					EndIf
					
					For j := 1 To Len(aHeader)
						If Alltrim( aHeader[j,2] ) <> "JDC_FLGSIT"
							JDC->( FieldPut( FieldPos(aHeader[j][2]), aCols[i][j] ) )
						EndIf						
					Next j
					
					if !Empty( GDFieldGet("JDC_MOTALT", i) )
						MSMM(JDC->JDC_CODMOT, TamSX3("JDC_MOTALT")[1],, GDFieldGet("JDC_MOTALT", i) , 1, ,,"JDC","JDC_CODMOT")	// Inclui/Altera o memo.
					endif
					
				EndIf
				
				JDC->( msUnlock() )
				
				if lAC760Alu
					ExecBlock( "AC760Alu", .F., .F., lNovo )
				endif
				aAreaJDA := JDA1->( GetArea() )
				// Verifica se o aluno ja teve apontamento para todas as atividades e grava a nota da avaliacao caso afirmativo.
				lFezTodas := .T.
				nNotas    := 0
				nPesos    := 0
				cNumRA    := JDC->JDC_NUMRA
				nJDCAnt   := JDC->( Recno() )
				lSemIntegrada := Iif(JDC->JDC_OUTRAT == "1", .T., .F.)
				
				
				AcaLanJBS( M->JDB_CODCUR, M->JDB_PERLET, M->JDB_TURMA, JDA1->JDA_CODDIS, M->JDB_CODAVA, M->JDB_MATPRF, JDC->JDC_NUMRA, JDC->JDC_OUTRAT, M->JDB_HABILI, If( lSubTurma, M->JDB_SUBTUR, "" ) )
				JDA1->( RestArea(aAreaJDA) )
				
				If Empty(Ascan(aCalcMed, { |x| x[1] == JDC->JDC_NUMRA }))
					Aadd( aCalcMed, { JDC->JDC_NUMRA, JDC->JDC_OUTRAT })
				EndIf						
				

				AC760CALCM(JDA1->JDA_CODCUR,  JDA1->JDA_PERLET,  JDA1->JDA_HABILI,  JDA1->JDA_TURMA, JDA1->JDA_CODDIS, @aCalcMed, M->JDB_TIPAVA,nOpc)			
				JDA1->(dbSkip())
			EndDo
	 JDA1->(dbclosearea())	
	Next i

//	AC760CALCM(JDB->JDB_CODCUR, JDB->JDB_PERLET, JDB->JDB_HABILI, JDB->JDB_TURMA, JDB->JDB_CODDIS, @aCalcMed, M->JDB_TIPAVA, nOpc )
	// Executa gravacao do Log de alteracao
	A760HistNotas(nOpc,.f. )
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760Chav บAutor  ณRafael Rodrigues    บ Data ณ  27/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se ja existe registro com a chave informada.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760Chav()
local lRet := .T.
local lUsaProf := JDB->( FieldPos( "JDB_MATPRF" ) # 0 )

if lSubTurma .And. AllTrim( ReadVar() ) == "M->JDB_SUBTUR"
	M->JDB_ATIVID := Space(TamSX3("JDB_ATIVID")[1])
	M->JDB_DATIVI := Space(TamSX3("JDB_DATIVI")[1])
	M->JDB_MATPRF := Space(TamSX3("JDB_MATPRF")[1])
	M->JDB_NOME := Space(TamSX3("JDB_NOME")[1])
	M->JDB_TIPATI := Space(TamSX3("JDB_TIPATI")[1])
	ZeraCols()
	oGetd:Refresh()
EndIf

If AllTrim( ReadVar() ) == "M->JDB_CODDIS"
	lExistSubT := .F.
endif

if !Empty( M->JDB_CODCUR ) .and. !Empty( M->JDB_PERLET ) .and. !Empty( M->JDB_TURMA ) .and. !Empty( M->JDB_CODDIS ) .and. !Empty( M->JDB_CODAVA ) .and. !Empty( M->JDB_ATIVID )

	lRet := ExistChav( "JDB", M->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID )+if(lSubTurma, M->JDB_SUBTUR ,"") ) .And. FreeForUse( "JDB", M->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID)+if(lSubTurma, M->JDB_SUBTUR ,"") )

	if lRet  		
		If !lUsaProf
			M->JDB_MATPRF := Posicione("JD9",1,xFilial("JD9")+M->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)+if(lSubTurma .And. !Empty(M->JDB_SUBTUR), M->JDB_SUBTUR ,""),"JD9_MATPRF")
			M->JDB_NOME	  := Posicione("SRA",1,xFilial("SRA")+M->JDB_MATPRF,"RA_NOME")
		EndIf	
		
//		If ( !lUsaProf .And. !lSubTurma ) .Or. (lUsaProf .And. ReadVar() == "M->JDB_MATPRF") .Or. ( lSubTurma .And. AllTrim( ReadVar() ) == "M->JDB_ATIVID" .And. !lExistSubT ) .Or. ( lSubTurma .And. AllTrim( ReadVar() ) == "M->JDB_SUBTUR" )
		If ( !lUsaProf .And. !lSubTurma ) .Or. (lUsaProf .And. ReadVar() == "M->JDB_MATPRF") .Or. (AllTrim( ReadVar() ) == "M->JDB_ATIVID")
			MontaCols()
		EndIf	
	else
		M->JDB_MATPRF := Space(TamSX3("JDB_MATPRF")[1])
		M->JDB_NOME := Space(TamSX3("JDB_NOME")[1])

		ZeraCols()
	endif
endif

If lRet .And. ReadVar() == "M->JDB_HABILI"
	If (!Empty(M->JDB_PERLET) .And. !ExistCpo("JAR",M->JDB_CODCUR+M->JDB_PERLET+&(ReadVar()),1)) .Or.;
		(!Empty(M->JDB_TURMA)  .And. !ExistCpo("JBO",M->JDB_CODCUR+M->JDB_PERLET+&(ReadVar())+M->JDB_TURMA,1))  .Or.;
		(!Empty(M->JDB_CODDIS) .And. !ExistCpo("JAS",M->JDB_CODCUR+M->JDB_PERLET+&(ReadVar())+M->JDB_CODDIS,2)) .Or.;
		(!Empty(M->JDB_CODAVA) .And. !ExistCpo("JBQ",M->JDB_CODCUR+M->JDB_PERLET+&(ReadVar())+M->JDB_CODAVA,3))
		lRet := .F.
	endif
ElseIf lRet .And. lSubTurma .And. AllTrim( ReadVar() ) == "M->JDB_CODDIS"
		lExistSubT    := ACSubTurma( M->JDB_CODCUR, M->JDB_PERLET, M->JDB_HABILI, M->JDB_TURMA, M->JDB_CODDIS, , 2 )
		M->JDB_SUBTUR := Space( Len( M->JDB_SUBTUR ) )
		
		ZeraCols()
		If Type("oGetD") =="O"
			oGetD:ForceRefresh()
		EndIf

ElseIf lRet .And. lSubTurma
		If AllTrim( ReadVar() ) == "M->JDB_SUBTUR"
			If ACSubTurma( M->JDB_CODCUR, M->JDB_PERLET, M->JDB_HABILI, M->JDB_TURMA, M->JDB_CODDIS, M->JDB_SUBTUR , 1 )
				Return( .F. )
			EndIf
		EndIf
endif


/*
		if lSubTurma .And. lExistSubT
			//-- verifica se a subturma eh a mesma que foi definida na estrutura de atividades da avaliacao
			JDA->( dbSetOrder(1) )
			if JDA->( !dbSeek(xFilial("JDA")+M->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID+JDB_SUBTUR )) )
				MsgStop( STR0016 )//"A Sub-Turma informada nใo corresponde a Sub-Turma da Atividade escolhida!"
				Return( .F. )
			endif
		endif
*/

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760DAva บAutor  ณRafael Rodrigues    บ Data ณ  22/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o conteudo de browse (X3_INITBRW) para o campo virtual บฑฑ
ฑฑบ          ณJDB_DCODAV.                                                 บฑฑ
ฑฑบ          ณFoi utilizada funcao porque a expressao eh maior que o campoบฑฑ
ฑฑบ          ณX3_INITBRW.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_INITBRW do campo JDB_DCODAV                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760DAva()
local cRet

cRet := Posicione("JBQ",3,xFilial("JBQ")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI+JDB->JDB_CODAVA,"JBQ_DESC")

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760DAva บAutor  ณRafael Rodrigues    บ Data ณ  22/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o conteudo de browse (X3_INITBRW) para o campo virtual บฑฑ
ฑฑบ          ณJDB_TIPACA.                                                 บฑฑ
ฑฑบ          ณFoi utilizada funcao porque a expressao eh maior que o campoบฑฑ
ฑฑบ          ณX3_INITBRW.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_INITBRW do campo JDB_TIPAVA                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760TAva()
local cRet

cRet := Posicione("JBQ",3,xFilial("JBQ")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI+JDB->JDB_CODAVA,"JBQ_TIPO")

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760Ativ บAutor  ณRafael Rodrigues    บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao no campo JDB_ATIVID.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760Ativ()

local lRet := .T.

Local cSubTur := if(lSubTurma, M->JDB_SUBTUR, "")

lRet := ExistCpo("JDA", M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + M->JDB_CODDIS + M->JDB_CODAVA + M->JDB_ATIVID + cSubTur, 1 )

If lRet
	M->JDB_TIPATI := Posicione("JDA",1,xFilial("JDA") + M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + M->JDB_CODDIS + M->JDB_CODAVA + M->JDB_ATIVID + cSubTur,"JDA_TIPO")
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760Desc บAutor  ณRafael Rodrigues    บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o conteudo de browse (X3_INITBRW) para o campo virtual บฑฑ
ฑฑบ          ณJDB_DESC.                                                   บฑฑ
ฑฑบ          ณFoi utilizada funcao porque a expressao eh maior que o campoบฑฑ
ฑฑบ          ณX3_INITBRW.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_INITBRW do campo JDB_DESC                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760Desc()
local cRet

cRet := Posicione("JDA",1,xFilial("JDA")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI+JDB->JDB_TURMA+JDB->JDB_CODDIS+JDB->JDB_CODAVA+JDB->JDB_ATIVID,"JDA_DESC")

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760Desc บAutor  ณRafael Rodrigues    บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o conteudo de browse (X3_INITBRW) para o campo virtual บฑฑ
ฑฑบ          ณJDB_DESC.                                                   บฑฑ
ฑฑบ          ณFoi utilizada funcao porque a expressao eh maior que o campoบฑฑ
ฑฑบ          ณX3_INITBRW.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_INITBRW do campo JDB_DESC                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760Prof()
local cRet

//cRet := Iif( JDB->( FieldPos( "JDB_SUBTUR" ) ) > 0, JDB->JDB_MATPRF, Posicione("JD9",1,xFilial("JD9")+JDB->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)+if(lSubTurma .And. !Empty(JDB->JDB_SUBTUR), JDB->JDB_SUBTUR ,""),"JD9_MATPRF") )
//cRet := Iif( JDB->( FieldPos( "JDB_SUBTUR" ) ) > 0, JDB->JDB_MATPRF, Posicione("JD9",1,xFilial("JD9")+JDB->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA),"JD9_MATPRF") )

CRet := Posicione("JD9",1,xFilial("JD9")+JDB->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA)+if(!Empty( JDB->( FieldPos( "JDB_SUBTUR" ) )) .And. !Empty(JDB->JDB_SUBTUR), JDB->JDB_SUBTUR ,""),"JD9_MATPRF")

/*
if JDB->( FieldPos( "JDB_SUBTUR" ) ) > 0
   //-- Acha o Professor da Sub-Turma.

	cRet := " "
	JBL->( dbSetOrder(1) )
	JBL->( dbSeek(xFilial("JBL")+JDB->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS )) )
	while JBL->( !Eof() ) .And. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS ) == xFilial("JBL")+JDB->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS )
		if JDB->JDB_SUBTUR == JBL->JBL_SUBTUR
			cRet := JBL->JBL_MATPRF
			exit
		endif
		JBL->( dbSkip() )
	enddo
	
else
	cRet := Posicione("JD9",1,xFilial("JD9")+JDB->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA),"JD9_MATPRF")
endif
*/


Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760SegC บAutor  ณRafael Rodrigues    บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณWhen do campo JDC_DTCHAM.                                   บฑฑ
ฑฑบ          ณSomente permite a digitacao da data de segunda chamada se   บฑฑ
ฑฑบ          ณa atividade permitir uma segunda chamada.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760SegC()
local lRet := .T.

lRet := lRet .and. ( Posicione( "JDA", 1, xFilial("JDA")+M->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID ), "JDA_CHAMAD" ) == "1" )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณZeraCols  บAutor  ณRafael Rodrigues    บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณZera o aCols, colocando apenas uma linha em branco.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ZeraCols()
local aAux
local i
aCols := {}

aAux := Array( len(aHeader)+1 )

for i := 1 to len( aHeader )
	if Alltrim( aHeader[i,2] ) == "JDC_FLGSIT"
		aAux[i] := "BR_BRANCO"
	else	
		aAux[i] := CriaVar( aHeader[i][2] )
	endif	
next i

aAux[len(aHeader)+1] := .F.

aAdd( aCols, aClone( aAux ) )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaCols บAutor  ณRafael Rodrigues    บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAlimenta o aCols com os alunos da turma.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaCols(lZera)

Local i
Local aColsAnt   := aClone( aCols )
Local nPosNome   := aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JDC_NOMALU"})
Local nPosRA     := aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JDC_NUMRA"})
Local nPosCham	 := aScan( aHeader, {|x| Upper(Alltrim(x[2])) == "JDC_CHAMAD"})
Local nLenChave  := 0
Local cChavePesq := ""
Local nA         := 0
Local lIntegrada := (M->JDB_TIPATI == "2")
Local lExisteJBE := .F.
Local cMatPrfs   := ""
Local cCampo     := ""
Local lUsaProf   := JDB->( FieldPos( "JDB_MATPRF" ) # 0 )
Local cSituacao	 := If(Posicione("SX3",2,"JDC_FLGSIT","X3_CAMPO" )=="JDC_FLGSIT","A","7/8/9/A")	// Valida a exist๊ncia do campo para exibir ou nใo o flag de alunos trancados
Local lMVACPerAP := GetNewPar( "MV_ACPERAP", .F. )
Local lAC760Fil	 := ExistBlock("AC760Fil")
Local lMVCham	 := GetMv( "MV_ACNCHAM", .F. )
Local cSeq		 := ""	  
Local aAreaJC7	 := {}    



Default lZera := .T.

If lIntegrada
	nLenChave  := Len( xFilial("JC7")+M->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA ) )
	cChavePesq := M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA
Else
	nLenChave  := Len( xFilial("JC7")+M->( JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS ) )
	cChavePesq := M->JDB_CODCUR + M->JDB_PERLET + M->JDB_HABILI + M->JDB_TURMA + M->JDB_CODDIS
EndIf

If lZera 
	aCols := {}
EndIf

For nA := 1 To 2
	
	JC7->( dbSetOrder( if(nA == 1, 2, 6 ) ) )
	JC7->( dbSeek( xFilial("JC7") + cChavePesq ) )
	
	while JC7->( !eof() ) .and. Left( &("JC7->("+JC7->(IndexKey())+")" ), nLenChave ) == xFilial("JC7") + cChavePesq
	               
		//Busca o SEQ da JC7 a ser considerado para o aluno em questao
		cSeq := ACSeqJC7(JC7->JC7_NUMRA, M->JDB_CODCUR, M->JDB_PERLET, M->JDB_TURMA, M->JDB_HABILI, M->JDB_CODDIS, JC7->JC7_OUTCUR <> ' ')             

		if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
			JC7->( dbSkip() )
			Loop
		endif		
		
		JBE->(dbSetOrder(1))
		JBE->(dbSeek(xFilial() + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA+Iif(lSeq, cSeq, "")))

		if ! lMVACPerAP // verifica se permite apontar notas para alunos dispensados, trancados e cancelados
		
			If JC7->JC7_SITUAC $ cSituacao .Or.; 			// Ignora os dispensados, trancados, cancelados e a cursar quando nใo utilizar legenda
				(nA == 2 .And. lIntegrada) .Or.; 			// Ignora quando Avaliacao Integrada
				(nA == 1 .And. ! Empty(JC7->JC7_OUTCUR)) .or.;	// Ignora DP's na primeira itera็ใo
				!(JBE->JBE_ATIVO $ "1|2|5")
				JC7->(dbSkip())
				Loop
			Endif
			
		EndIF
		
		If aScan( aCols, {|x| Alltrim(x[nPosRA]) == Alltrim(JC7->JC7_NUMRA) } ) > 0
			JC7->( dbSkip() )
			Loop
		Endif
		
		If lSubTurma .And. JC7->JC7_SUBTUR <> M->JDB_SUBTUR
			JC7->( dbSkip() )
			Loop
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Pesquisa o Arquivo JBE (Header da Alocacao do Aluno).           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JBE->(dbSetOrder(1))
		if JBE->(dbSeek(xFilial("JBE") + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA))
			
			lExisteJBE := .F.
			While JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA) == xFilial("JBE") + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA .and. ! JBE->(Eof())
				if lSeq .and. alltrim(JBE->JBE_SEQ) <> alltrim(cSeq)
					JBE->( dbSkip() )
					Loop
				endif		
 
				IF JBE->JBE_ATIVO $ "12345A" // 1=Ativo;2=Inativo;4=Trancado;5=Formado
					lExisteJBE := .T.
					Exit
				EndIf
				JBE->(dbSkip())
			EndDO
		EndIF
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Considera apenas os alunos nas seguintes condicoes:   ณ
		//ณ 1=Ativo; 2=Inativo; 5=Formado                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If ! lExisteJBE .or.;  // Ignora os alunos que nao estejam matriculados ou ativos
			(JBE->JBE_SITUAC <> "2" .and. ! ACFerias(JC7->JC7_CODCUR,JC7->JC7_PERLET,JC7->JC7_HABILI,JC7->JC7_OUTCUR,JC7->JC7_OUTPER,JC7->JC7_OUTHAB))
			JC7->(dbSkip())
			Loop
		EndIf
		
		If lUsaProf
			cMatPrfs := JC7->( JC7_CODPRF + "/" + JC7_CODPR2 + "/" + JC7_CODPR3 + "/" + JC7_CODPR4 + "/" + JC7_CODPR5 + "/" + JC7_CODPR6 + "/" + JC7_CODPR7 + "/" + JC7_CODPR8 )
		EndIf
		
		If len(aColsAnt) >= len(aCols)+1 .and. aColsAnt[len(aCols)+1][nPosRA] == JC7->JC7_NUMRA
			
			If !lUsaProf .Or. (Empty(M->JDB_MATPRF) .Or. M->JDB_MATPRF $ cMatPrfs)
				aAdd(aCols, aClone(aColsAnt[len(aCols)+1]))
			Endif
			
		Else
			
			If !lUsaProf .Or. (Empty(M->JDB_MATPRF) .Or. M->JDB_MATPRF $ cMatPrfs)
				
				aAdd( aCols, Array( len(aHeader)+1 ) )
				
				JDC->( dbSetOrder( 2 ) )
				
				for i := 1 to len( aHeader )
					
					cCampo := Alltrim(aHeader[i,2])
					
					if JDC->( dbSeek( xFilial("JDC") + JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA)+M->JDB_CODDIS+M->JDB_CODAVA+M->JDB_ATIVID) )
						if alltrim(cCampo) == "JDC_FLGSIT"
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณDefine a legenda da aColsณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if alltrim(JC7->JC7_SITUAC) == '8' .and. alltrim(M->JDB_TIPATI) == '2'
								//Se disciplina esta dispensada e a atividade for integrada.
								aCols[Len(aCols)][i] := "BR_VERDE"
							else
								ACA590SetC(Len(aCols),JC7->JC7_SITUAC,"JDC_FLGSIT")
							endif
						
						
						elseif alltrim(cCampo) == "JDC_CHAMAD"
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณDefine o numero de chamada do alunoณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							aCols[Len(aCols)][i] := Ac290NrCh(JBE->JBE_NUMRA,M->JDB_CODCUR,M->JDB_PERLET,M->JDB_TURMA,M->JDB_HABILI)
						
						
						else
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณDefine os demais campos da aColsณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							aCols[Len(aCols)][i] := JDC->(FieldGet(FieldPos(cCampo)))
						endif
					
					
					else
						if alltrim(cCampo) == "JDC_FLGSIT"
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณDefine a legenda da aColsณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if alltrim(JC7->JC7_SITUAC) == '8' .and. alltrim(M->JDB_TIPATI) == '2'
								//Se disciplina esta dispensada e a atividade for integrada.
								aCols[Len(aCols)][i] := "BR_VERDE"
							else
								ACA590SetC(Len(aCols),Iif(JBE->JBE_ATIVO $"1|2|5", JC7->JC7_SITUAC, "9" ),"JDC_FLGSIT")
							endif
												

						elseif alltrim(cCampo) == "JDC_CHAMAD"								
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณDefine o numero de chamada do alunoณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							aCols[Len(aCols)][i] := Ac290NrCh(JBE->JBE_NUMRA,M->JDB_CODCUR,M->JDB_PERLET,M->JDB_TURMA,M->JDB_HABILI)
						
						
						else
						
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณDefine os demais campos da aColsณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู							
							aCols[len(aCols)][i] := CriaVar( aHeader[i][2] )
						endif
					endif
					
				next i
				
				aCols[len(aCols)][len(aHeader)+1] := .F.
				
				GDFieldPut("JDC_NUMRA"	, JC7->JC7_NUMRA, len(aCols))
				GDFieldPut("JDC_NOMALU"	, Posicione("JA2",1,xFilial("JA2")+JC7->JC7_NUMRA,"JA2_NOME"), len(aCols))
				GDFieldPut("JDC_OUTRAT"	, if( nA == 1, "2", "1" ), len(aCols))
				
			Endif
			
		Endif
		
		JC7->( dbSkip() )
	EndDo
Next nA

if Empty( aCols )
	If !lSubTurma .Or. ( lSubTurma .And. !lExistSubT )
		ZeraCols()
		Aviso( STR0007, STR0010, {"Ok"} )
	EndIf
else
	If lMVCham
 		aCols := Asort(aCols,,, { |x,y| x[nPosCham] < y[nPosCham] })
 	Else
	 	aCols := Asort(aCols,,, { |x,y| x[nPosNome] < y[nPosNome] })
	Endif
	
	If lUsaProf .And. Empty(M->JDB_MATPRF)
		aColsOriJDC := aClone(aCols)
	EndIf
EndIf

If Type("oGetD") =="O"
	oGetD:ForceRefresh()
EndIf

n := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama o ponto de entrada para filtrar os alunos que serใo exibidos no aCols ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lAC760Fil
	ACA760FIL()
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ A760VerCon     ณ Autor ณ Marco Aurelio   ณ Data ณ 11/09/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Verifica se o campo JDC_CONCEI pode ser editado conforme   ณฑฑ
ฑฑณ          ณ criterio de avaliacao determinado no periodo do curso.     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ A760VerCon()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Academico - Chamado a partir do X3_WHEN do campo JDC_CONCEIณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A760VerCon()
Local lRet := .f.

If lConceito // Se nao for conceito
	lRet := .t.
EndIf

Return(lRet)

/*/
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณA760Conceiณ Autor ณ Marco Aurelio         ณ Data ณ 17/10/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณVerifica se o criterio de avaliacao do curso eh conceito    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ A760Concei()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ ACAA670                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A760Concei()
Local lRet := .T.  // Conteudo de retorno

If Posicione("JAR",1,xFilial("JAR")+M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI,"JAR_CRIAVA") == "2" // Se for conceito
	cEqvCon   := Posicione("JAR",1,xFilial("JAR")+M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI,"JAR_EQVCON")
	lConceito := .t.
Else
	lConceito := .f.
EndIf

Return ( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Ac760TipAti บ Autor ณ Marcos Cesar    บ Data ณ  26/12/02   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza o campo JDB_TIPATI na ACmBrowse.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ X3_INIBRW do campo JDB_TIPATI                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac760TipAti()

Local cRet := Posicione("JDA",1,xFilial("JDA") + JDB->JDB_CODCUR + JDB->JDB_PERLET + JDB->JDB_HABILI + JDB->JDB_TURMA + JDB->JDB_CODDIS + JDB->JDB_CODAVA + JDB->JDB_ATIVID,"JDA_TIPO")

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ A760HisNotasณ Autor ณ Marco Aurelio       ณ Data ณ 06/01/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Grava tabela de historico de notas (JD7) quando houver       ณฑฑ
ฑฑณ          ณ exclusao ou alteracao de nota, compareceu ou data de 2a. 	ณฑฑ
ฑฑณ			 ณ chamada        												ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ A760HisNotas                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPN1 - Opcao da ACmBrowse    									ณฑฑ
ฑฑณ          ณ EXPL1 - Se esta sendo chamada da rotina de gravacao da Web   ณฑฑ
ฑฑณ          ณ EXPC1 - Codigo da matricula do professor (apenas web)        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ SIGAGAC - Apontamento de Notas por Atividade                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A760HistNotas( nOpc, lWeb, cMatPrf )

Local nCont		:= 0
Local nNota		:= 0
Local cMemo		:= ""
Local lGrava	:= (nOpc == 5 .or. nOpc == 3)		// Sempre .T. quando exclusao / inclusใo

cMatPrf := If(cMatPrf==Nil,"",cMatPrf)

If ! lWeb
	
	For nCont := 1 to Len( aCols )
		
		// Caso seja alteracao soh grava quando alterar a nota, compareceu ou data 2a. chamada
		If nOpc == 4
			lGrava :=	aColsOriJDC[nCont,GDFieldPos("JDC_NOTA")]   # aCols[nCont,GDFieldPos("JDC_NOTA")]   .or.;
			aColsOriJDC[nCont,GDFieldPos("JDC_COMPAR")] # aCols[nCont,GDFieldPos("JDC_COMPAR")] .or.;
			aColsOriJDC[nCont,GDFieldPos("JDC_DTCHAM")] # aCols[nCont,GDFieldPos("JDC_DTCHAM")]
		EndIf
		
		// Na exclusao sempre grava com movito igual a 'Exclusao'
		If lGrava
			
			// Criterios de arredondamento
			nNota := aCols[nCont,GDFieldPos("JDC_NOTA")]
			If ExistBlock("ACAA760N")
				nNota := U_ACAA760N(nNota) // Criterios de arredondamento
			EndIf
			
			RecLock( "JD7", .T. )
			
			JD7->JD7_FILIAL := xFilial( "JD7" )
			JD7->JD7_CODCUR := M->JDB_CODCUR
			JD7->JD7_PERLET := M->JDB_PERLET
			JD7->JD7_HABILI := M->JDB_HABILI
			JD7->JD7_TURMA  := M->JDB_TURMA
			JD7->JD7_CODDIS := M->JDB_CODDIS
			JD7->JD7_CODAVA := M->JDB_CODAVA
			JD7->JD7_ATIVID	:= M->JDB_ATIVID
			JD7->JD7_MATPRF := M->JDB_MATPRF
			JD7->JD7_NUMRA  := aCols[nCont,GDFieldPos("JDC_NUMRA" )]
			JD7->JD7_DTALTE := MsDate()
			JD7->JD7_HORA   := Time()
			JD7->JD7_NOTA   := nNota
			JD7->JD7_COMPAR := aCols[nCont,GDFieldPos("JDC_COMPAR" )]
			JD7->JD7_DTCHAM := aCols[nCont,GDFieldPos("JDC_DTCHAM" )]
			JD7->JD7_OUTRAT := aCols[nCont,GDFieldPos("JDC_OUTRAT" )]
			JD7->JD7_USUA   := SubStr(cUsuario,7,15)
			
			cMemo := aCols[nCont,GDFieldPos("JDC_MOTALT")]
			
			// Exclusao
			MSMM(,TamSx3("JD7_MOTALT")[1],,If( nOpc == 5, STR0013, If( nOpc == 3 , STR0014, cMemo) ),1,,,"JD7","JD7_CODMOT")
			
			MsUnlock()
			
		EndIf
		
	Next nCont
	
Else
	
	// Criterios de arredondamento
	nNota := JDC->JDC_NOTA
	If ExistBlock("ACAA760N")
		nNota := U_ACAA760N(nNota)
	EndIf
	
	RecLock( "JD7", .T. )
	
	JD7->JD7_FILIAL := xFilial( "JD7" )
	JD7->JD7_CODCUR := JDC->JDC_CODCUR
	JD7->JD7_PERLET := JDC->JDC_PERLET
	JD7->JD7_HABILI := JDC->JDC_HABILI
	JD7->JD7_TURMA  := JDC->JDC_TURMA
	JD7->JD7_CODDIS := JDC->JDC_CODDIS
	JD7->JD7_CODAVA := JDC->JDC_CODAVA
	JD7->JD7_ATIVID	:= JDC->JDC_ATIVID
	JD7->JD7_MATPRF := cMatPrf
	JD7->JD7_NUMRA  := JDC->JDC_NUMRA
	JD7->JD7_DTALTE := MsDate()
	JD7->JD7_HORA   := Time()
	if ! bOpcao
		JD7->JD7_NOTA   := nNota
	else
		JD7->JD7_NOTA   := nNotaAtual
	endif
	
	JD7->JD7_SITUAC := cSit
	JD7->JD7_COMPAR := JDC->JDC_COMPAR
	JD7->JD7_DTCHAM := JDC->JDC_DTCHAM
	JD7->JD7_OUTRAT := JDC->JDC_OUTRAT
	JD7->JD7_USUA   := "" // SubStr(cUsuario,7,15) // Nao existe usuario logado na web
	
	MSMM(,TamSx3("JD7_MOTALT")[1],,cMotivo,1,,,"JD7","JD7_CODMOT")
	
	MsUnlock()
	
EndIf

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC760MEDIAบAutor  ณEdney Souza         บ Data ณ  05/16/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula M้dia da disciplina                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA760                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC760CALCM(cCODCUR, cPERLET, cHabilitacao, cTURMA, cCODDIS, aCalcMed, cTIPAVA,nOpc)

If !Empty(aCalcMed)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Chama rotina para validacao de data valida para calculo da media ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JBR")
	Processa( { |lEnd| AcaCalcMedia(cCODCUR, cPERLET, cHabilitacao, cTURMA, cCODDIS, aCalcMed, cTIPAVA,,nOpc) }, OemToAnsi(STR0012))  // "Apurando a media final"
	
	aCalcMed := {}

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณverifica se o aluno informado esta em um curso que promove cursando e o mesmo ja esta no periodo     ณ
	//ณsuperior a que esta apontando a nota.                                                                ณ
	//ณSe o mesmo estiver nessa condi็ใo devera ser verificado se se ele esta reprovado, caso esteja deverแ ณ
	//ณser retirado ele do periodo superior a esse e reprovalo, ou coloca-lo como cursando somente DEP      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACRepCursa(cCodCur, cPerLet, cHabilitacao, cTurma, cCODDIS, aCalcMed)
	
EndIf

Return NIL   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA760WLegบAutora ณSolange Zanardi     บ Data ณ 03/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao utilizada na clausula when do campo JDC_NOTA para บฑฑ
ฑฑบ          ณefetuar a troca de cores da legenda                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณApontamento de notas                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA760WLeg()

Local lRet := .T.	//Controla se permite ou nao a edicao das faltas de acordo com a situacao do aluno

If Len(aCols) > 0 .And. GDFieldPos("JDC_FLGSIT") > 0 .And. GDFieldGet("JDC_FLGSIT") <> "BR_VERDE"
	lRet := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe aluno esta dispensado na disciplina mas a atividade ้ do tipo integrada,ณ
//ณentao legenda continua azul porem campo esta livre para edicao             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if GDFieldPos("JDC_FLGSIT") > 0 .and. alltrim(GDFieldGet("JDC_FLGSIT")) == "BR_AZUL"  .and. alltrim(M->JDB_TIPATI) == '2'
    lRet := .T.
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACA760Fil   บAutor ณ Michelle Grecco  บ Data ณ  25/07/07   บฑฑ
ฑฑฬออออออออออุอออออออออออออสออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Filtrar os RAs dos alunos do aCols de acordo com a regra   บฑฑ
ฑฑบ          ณ definida no PE AC760Fil                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA760                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA760FIL()

Local nPosRA 	 := aScan( aHeader, { |x| AllTrim(x[2]) == "JDC_NUMRA" } )	// Posicao no aCols do numero do RA
Local nPosOutTur := aScan( aHeader, { |x| AllTrim(x[2]) == "JDC_OUTRAT" } )	// Posicao no aCols do campo de outra turma
Local nLen	     := 0	// Tamanho do aCols
Local nInd       := 0	// Contador
Local nDel       := 0	// Numero de elementos excluidos do aCols
Local nCampos	 := 0 	// Campos usados da tabela JBS
Local aRAs		 := {}
Local aRetRAs	 := {}
Local nPosFlag	 := aScan( aHeader, { |x| AllTrim(x[2]) == "JDC_FLGSIT" } )	// Posicao no aCols do campo de flag para legenda
Local nPosSit	 := aScan( aHeader, { |x| AllTrim(x[2]) == "JDC_SITUAC" } )	// Posicao no aCols do campo de flag para legenda

aEval( aCols, { |x| AAdd( aRAs, { x[nPosRa], x[nPosOutTur] } ) } )

aRetRAs := ExecBlock( "AC760Fil", .F. , .F., { aRAs, M->JDB_CODCUR, M->JDB_PERLET, M->JDB_HABILI, M->JDB_TURMA, M->JDB_CODDIS, M->JDB_CODAVA, M->JDB_ATIVID, M->JDB_MATPRF } )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza o ACols ao verificar se todos os RA's do aCols estao no vetor de retorno do PE AC760FIL ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nLen := Len(aCols)
nDel := nLen

For nInd := nLen To 1 Step -1
	
	If aScan(aRetRAs, aCols[nInd,nPosRA] ) == 0 .And. !Empty(aCols[nInd,nPosRA])
		ADel( aCols, nInd )
		nDel--
	EndIf
	
Next nInd

ASize( aCols, nDel )

If Len(aCols) == 0
	
	aCols := Array( 1, Len(aHeader)+1 )
	SX3->( MsSeek("JDC") )
	
	While SX3->( !Eof() .And. X3_ARQUIVO == "JDC" )
		If SX3->(X3USO(X3_USADO)) .And. cNivel >= SX3->X3_NIVEL
			nCampos ++
			If(AllTrim(SX3->X3_CAMPO)) == "JDC_FLGSIT"
				aCols[1][nCampos] := "BR_BRANCO"
			Else
				aCols[1][nCampos] := CriaVar(AllTrim(SX3->X3_CAMPO))
			EndIf
		Endif
		SX3->( dbSkip() )
	Enddo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtribui .F. para a coluna que determina se alinha do aCols esta deletada ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCols[1][nCampos+1] := .F.
	
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA760VldAva  บAutor ณCesar A. Bianchi  Data ณ  10/30/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se o apontamento das notas de atividade estao dentroบฑฑ
ฑฑบ          ณ do periodo definidas no parametro MV_ACFNOTA   	          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ X3_VALID do campo JDB_CODAVA                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function AC760VldAva()
Local lRet := .T.

if !empty(getMv('MV_ACFNOTA'))
	if (dDataBase > getMv('MV_ACFNOTA'))
	    Aviso(STR0007,STR0018+DTOC(getMV('MV_ACFNOTA')),{'OK'})
	    lRet := .F.	      
	endif
/*else      
   //Se o parametro MV_ACFNOTA estiver em branco, verifica se o apontamento
   //esta dentro do periodo definido na avaliacao do curso vigente
   //Comentado pois a maioria dos clientes nao trabalha com esta validacao dentro do ERP - Somente portal
	if (dDataBase > JBQ->JBQ_DTAPON)    
     	Aviso(STR0007,STR0018+DTOC(JBQ->JBQ_DTAPON),{'OK'})
	    lRet := .F.
	endif */
endif                 

Return(lRet)        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AjustaSX บ Autor ณ Gustavo Henrique   บ Data ณ 29/Mar/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Altera o conteudo dos campos X3_USADO e X3_RESERV para     บฑฑ
ฑฑบ          ณ nao permitir a edicao dos campos chave na alteracao. Estes บฑฑ
ฑฑบ          ณ devem ser editados apenas na inclusao.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Apontamento de Notas x Atividades                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()

Local cUsadoopc := ""
SX3->( dbSetOrder(2) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Altera o WHEN do campo JBR_HABILI para soh permitir edicao na inclusao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->( dbSeek( "JDB_HABILI" ) ) .And. ! ( "Inclui" $ SX3->X3_WHEN )
	RecLock("SX3", .F.) 
	if Empty( SX3->X3_WHEN )
		SX3->X3_WHEN := "Inclui"
	else                
		if Len( AllTrim( SX3->X3_WHEN ) + " .And. Inclui" ) <= 60
			SX3->X3_WHEN := AllTrim( SX3->X3_WHEN ) + " .And. Inclui"
		endif
	endif
	SX3->( msUnlock() )
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
// Insere a validacao AC760VldAva() no campo JDB_CODADVA
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->( dbSeek( "JDB_CODAVA" ) ) .AND. ALLTRIM(SX3->X3_VALID) <> 'GEExistCpo("JBQ",M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI+M->JDB_CODAVA,3) .and. AC760Chav() .and. AC760VldAva()'                                  
	RecLock("SX3",.F.)
	SX3->X3_VALID :=  'GEExistCpo("JBQ",M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI+M->JDB_CODAVA,3) .and. AC760Chav() .and. AC760VldAva()'
	SX3->( msUnlock() )
endif 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifico se existe o campo virtual e acrescento a clausula When para impedir a digita็ใo da nota |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If SX3->( DbSeek( "JDC_FLGSIT" ) )
	If SX3->( DbSeek( "JDC_CONCEI" ) ) .And. AllTrim(Upper(SX3->X3_WHEN)) <> "A760VerCon() .And. Aca760WLeg()"
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := "A760VerCon() .And. Aca760WLeg()"
		SX3->( msUnlock() )
	EndIf
	If SX3->( DbSeek( "JDC_NOTA  " ) ) .And. AllTrim(Upper(SX3->X3_WHEN)) <> "!A760VerCon() .And. Aca760WLeg()"
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := "!A760VerCon() .And. Aca760WLeg()"
		SX3->( msUnlock() )
	EndIf
	If SX3->( DbSeek( "JDC_COMPAR" ) ) .And. AllTrim(Upper(SX3->X3_WHEN)) <> "Aca760WLeg()"
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := "Aca760WLeg()"
		SX3->( msUnlock() )
	EndIf
	If SX3->( DbSeek( "JDC_MOTALT" ) ) .And. AllTrim(Upper(SX3->X3_WHEN)) <> "Altera .And. Aca760WLeg()"
		RecLock("SX3", .F.) 
		SX3->X3_WHEN := "Altera .And. Aca760WLeg()"
		SX3->( msUnlock() )
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Altera o X3_RELACAO do campo JDB_TIPAVA 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ                 
if SX3->( dbSeek( "JDB_TIPAVA" ) ) .And. SX3->X3_RELACAO <> 'Iif(Inclui,"",Posicione("JBQ",3,xFilial("JBQ")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI+JDB->JDB_CODAVA,"JBQ_TIPO"))'
	RecLock("SX3", .F.) 
	SX3->X3_RELACAO := 'Iif(Inclui,"",Posicione("JBQ",3,xFilial("JBQ")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI+JDB->JDB_CODAVA,"JBQ_TIPO"))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JDC_NOTA" ) )
	cUsadoopc := SX3->X3_USADO 
	if SX3->( dbSeek( "JDC_CHAMAD" ) ) .AND. SX3->X3_USADO <> cUsadoopc
		RecLock("SX3", .F.) 
   		SX3->X3_USADO := cUsadoopc
   		SX3->( msUnlock() )
	Endif
Endif



/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjuste de SX7 para incluir fun็ใo AC760SX7 que trata ณ
//ณSub - Turma no gatilho.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/
SX7->( dbSetOrder(1) )
if  SX7->(DbSeek("JDB_ATIVID" + "001") )
		SX7->( Reclock("SX7", .F.) )
		SX7->X7_REGRA   	:= 'AC760Sx7()'
		SX7->X7_TIPO    	:= 'P'
		SX7->X7_SEEK 		:= 'N'
		SX7->X7_ALIAS 		:= ''
		SX7->X7_ORDEM 		:= 0
		SX7->X7_CHAVE 		:= ''
		SX7->X7_CONDIC 		:= ''
		SX7->X7_PROPRI 		:= 'S'
		SX7->( MsUnlock())
Endif
Return .T.


/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
//ณFun็ใo que trata condi็ใo de Sub-Turma no gatilho JDB_ATIVIDณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
*/
Function AC760Sx7()
Local aArea := getArea()
Local cRet  := ""

dbSelectArea("JDA")
JDA->(DbSetOrder(1))

if JDB->(FieldPos("JDB_SUBTUR") > 0 )
	dbSeek(xFilial("JDA")+M->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID+JDB_SUBTUR))
else
	dbSeek(xFilial("JDA")+M->(JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID))
Endif
cRet := JDA->JDA_DESC

RestArea(aArea)                                        

Return cRet
                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()


Local  aRotina	  	:= 	{ 	{ STR0001, "axPesqui" 	, 0, 1},; 			 //"Pesquisar"
							{ STR0002, "ACA760Man"	, 0, 2},;		 	 //"Visualizar"
							{ STR0003, "ACA760Man"	, 0, 3, 81},; 		 //"Incluir"
							{ STR0004, "ACA760Man"	, 0, 4, 82},; 		 //"Alterar"
							{ STR0005, "ACA760Man"	, 0, 5, 3}} 		 //"Excluir"

Return aRotina