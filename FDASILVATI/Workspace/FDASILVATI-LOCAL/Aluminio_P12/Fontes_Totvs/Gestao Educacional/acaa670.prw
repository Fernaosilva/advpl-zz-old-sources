#include "PROTHEUS.ch" 
#include "ACAA670.ch"
/*/   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º Wagner Manfre      º Data º 31/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Cadastro de analise de grade curricular                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º ACAA670()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º Nenhum                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º academico                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º Estrutura do Array de Folders                             º±±
±±º            º                                                           º±±
±±º            º [1] -> Tipo "N" , Numero do Folder                        º±±
±±º            º [2] -> Tipo "C" , Titulo do Folder                        º±±
±±º            º [3] -> Tipo "A" , aColsRecno ( Recno() de cada aCols )    º±±
±±º            º [4] -> Tipo "A  , aHeader   da GetDados do Folder         º±±
±±º            º [5] -> Tipo "A" , aCols     da GetDados do Folder         º±±
±±º            º [6] -> Tipo "C" , cLinhaOk  da GetDados do Folder         º±±
±±º            º [7] -> Tipo "C" , cTudoOk   da GetDados do Folder         º±±
±±º            º [8] -> Tipo "O" , oGetDados deste Folder                  º±±
±±º            º [9] -> Tipo "A" , Campos que podem ser alterados          º±±
±±º            º                                                           º±±
±±º            º Possui 2 pontos de Entrada ACAA670A e ACAA670B            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºEdu Souza   º08/08/06º104805ºAdicionado campo JD1_ITEM nos arquivos de  º±±
±±º            º        º      ºtrabalho para garantir a chave unica da    º±±
±±º            º        º      ºtabela.                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acaa670()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea    := GetArea()
Local aSavARot := Iif(Type("aRotina")   != "U", aRotina,   {})
Local cSavcCad := Iif(Type("cCadastro") != "U", cCadastro, "")

Private lJD1Faltas   := JD1->( FieldPos( "JD1_TOTFAL" ) > 0 )
Private lJD1Situac   := JD1->( FieldPos( "JD1_SITUAC" ) > 0 ) 
Private lUpdateok	 := JD1->( FieldPos( "JD1_TIPCUR" ) > 0 );
			            .AND. JD1->( FieldPos( "JD1_ANOINS" ) > 0 ) .AND. JD1->( FieldPos( "JD1_ANOMED" ) > 0 )
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
     

//Funcao de Ajuste SX5,SX2
AjustaSX()
AjustaSX3()

Private cCadastro := STR0006 //"Cadastro da analise curricular"
Private aRotina  := MenuDef() // Implementa menu funcional
Private lJD1Item := JD1->(FieldPos("JD1_ITEM") ) > 0 

RestArea(aArea)

AcMbrowse(6, 1, 22, 75, "JCS")  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura os dados de entrada.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)   

aRotina   := aSavARot
cCadastro := cSavcCad

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º Wagner Manfre      º Data º 31/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Manutencao do cadastro de analise curricular               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º  ACAA670Mnt( cAlias, nReg, nOpcx, cCursoDest)             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                           	  	            º±±
±±º         01 º cAlias     - Alias do arquivo                             º±±
±±º         02 º nReg       - Registro do Arquivo                          º±±
±±º         03 º nOpcx      - Opcao da MBrowse                             º±±
±±º         04 º cCursoDest - Define se pesquisa o Arquivo JAS para troca  º±±
±±º            º              do curso vigente.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º sistema academico                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º                                                           º±±
±±º            º                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA670Mnt(cAlias,nReg,nOpcx,cCursoDest,cTrocouCur)
LOCAL aArea      := GetArea()
LOCAL aAreaJBH   := JBH->( GetArea() )
LOCAL aInfo     := {}
LOCAL aObjects  := {}
LOCAL aSize     := MsAdvSize()
Local cCadastro := STR0006 //"Cadastro da Analise curricular
LOCAL nGd1:=nGd2:=nGd3:=nGd4:=nLoop:=0
LOCAL cCurso
Local lTudoOk := .T.
Local cNumReq := ""
LOCAL lAjuste := .F.
Local cArqTRB  := ""
Local cInd1TRB := ""
Local nOpcA    := 0
Local nLoop    := 0
Local aAltera  := {}
Local cItem    := ""
Local nTotFal  := 0
Local cSituac  := ""
Local cTipCur  := ""
Local cAnoIns  := ""
Local cAnoMed  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho das Disciplinas equivalentes de  ³
//³ outras instituicoes.                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTRB := {	{ "JD1_NUMREQ", "C", TamSX3("JD1_NUMREQ")[1], 0 },;
						{ "JD1_CODCUR", "C", TamSX3("JD1_CODCUR")[1], 0 },;
						{ "JD1_PERLET", "C", TamSX3("JD1_PERLET")[1], 0 },;
						{ "JD1_HABILI", "C", TamSX3("JD1_HABILI")[1], 0 },;
						{ "JD1_ITEM"  , "C", 2, 0 },;
						{ "JD1_DISCIP", "C", TamSX3("JD1_DISCIP")[1], 0 },;
						{ "JD1_DISEXT", "C", TamSX3("JD1_DISEXT")[1], 0 },;
						{ "JD1_CARGA" , "N", TamSX3("JD1_CARGA") [1], TamSX3("JD1_CARGA")[2] },;
						{ "JD1_NOTA"  , "N", TamSX3("JD1_NOTA")  [1], TamSX3("JD1_NOTA")[2]  },;
						{ "JD1_CONCEI", "C", TamSX3("JD1_CONCEI")[1], 0 },;
						{ "JD1_CODINS", "C", TamSX3("JD1_CODINS")[1], 0 },;
						{ "JD1_NOMINS", "C", TamSX3("JD1_NOMINS")[1], 0 } }
						



DEFAULT cCursoDest := Nil
DEFAULT cTrocouCur  := ""

PRIVATE aPosObj    := {}
PRIVATE aVisual    := {}
Private aFolder	   := {}
PRIVATE nFolder    := 1
PRIVATE nOpcao     := 0
PRIVATE aHeader    := {}
PRIVATE aCols      := {}
PRIVATE aGets      := {}
PRIVATE aColsJGX   := {}
PRIVATE aHeaderJGX := {}
PRIVATE aTela      := {}
Private aTitles    := {}
Private aPages     := {}
PRIVATE oFolder
PRIVATE oDlg,oEnchoice
Private lAltera 	:= nOpcx == 3
Private lTrocaCur 	:= nOpcx == 4


If lJD1Faltas
	aAdd(aCampoTRB, {"JD1_TOTFAL", "N", TamSX3("JD1_TOTFAL")[1],TamSX3("JD1_TOTFAL")[2]})
End If
If lJD1Situac
	aAdd(aCampoTRB, {"JD1_SITUAC", "C", TamSX3("JD1_SITUAC")[1], 0})	
End If
If lUpdateok
	aAdd(aCampoTRB, {"JD1_TIPCUR", "C", TamSX3("JD1_TIPCUR")[1], 0})	
	aAdd(aCampoTRB, {"JD1_ANOINS", "C", TamSX3("JD1_ANOINS")[1], 0})	
	aAdd(aCampoTRB, {"JD1_ANOMED", "C", TamSX3("JD1_ANOMED")[1], 0})	
End If

If !Empty(Select("TRB"))
	dbSelectArea("TRB")
	dbCloseArea()
EndIf

if nOpcx == 3 .and. Empty( JCS->JCS_CURSO )
	// Curso Vigente ### Falta informar o curso vigente. Utilize a opcao Trocar Curso.
	Aviso( STR0023, STR0024, {"Ok"} )
	Return( .T. )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho das disciplinas equivalentes de outras instituicoes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice 1 do Arquivo de Trabalho.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInd1TRB := CriaTrab(Nil, .F.)
If lJD1Item 
	IndRegua("TRB",cInd1TRB,"JD1_NUMREQ+JD1_CODCUR+JD1_PERLET+JD1_HABILI+JD1_DISCIP+JD1_ITEM",,,STR0010)  // "Criando indice do Arquivo de Trabalho"
Else
	IndRegua("TRB",cInd1TRB,"JD1_NUMREQ+JD1_CODCUR+JD1_PERLET+JD1_HABILI+JD1_DISCIP",,,STR0010)  // "Criando indice do Arquivo de Trabalho" 
Endif	
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Condicao de Alterar.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nOpcx == 3
	
	cNumReq := JCS->JCS_NUMREQ
	cCurso  := JCS->JCS_CURSO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o status do requerimento se for 1, 2, 5 ou 6 nao permite a  ³
	//³alteracao nem a exclusao                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBH->( dbSetOrder(1) )
	if JBH->( dbSeek( xFilial("JBH")+JCS->JCS_NUMREQ ) )
		If JBH->JBH_STATUS$"1256"
		HELP(" ",1,"ACAA670B") //"Bloqueado a edição por status do requerimento
	    RETURN .F.
		endif
    Else
		HELP(" ",1,"ACAA670C") //"Bloqueado a edição nao encontrado o requerimento
		RETURN .F.
	EndIf

	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³carrega o TRB com as equivalencias externas quando for alteração³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	JD1->( dbSetOrder(1) ) 
	JD1->( dbGoTop() )
	if JD1->( dbSeek(xFilial("JD1")+JCS->JCS_NUMREQ+JCS->JCS_CURSO) )
		while JD1->( !eof() ) .and. JD1->JD1_NUMREQ+JD1->JD1_CODCUR == cNumReq+cCurso
			
			if lJD1Item
				cItem 	:= JD1->JD1_ITEM
			endif
			if lJD1Faltas
				nTotFal := JD1->JD1_TOTFAL
			endif
			if lJD1Situac
				cSituac := JD1->JD1_SITUAC
			endif
			if lUpdateok
				cTipCur := JD1->JD1_TIPCUR
				cAnoIns := JD1->JD1_ANOINS
				cAnoMed := JD1->JD1_ANOMED
			endif
			
			//Inclui Disciplina no TRB de Disciplinas Externas (Tabela JD1)
			A670TRBJD1(.T., "I", cItem, JD1->JD1_NUMREQ, JD1->JD1_CODCUR, JD1->JD1_PERLET, JD1->JD1_HABILI, JD1->JD1_DISCIP, JD1->JD1_CODINS, JD1->JD1_NOTA, JD1->JD1_CONCEI, nTotFal, cSituac, cTipCur, cAnoIns, cAnoMed)
			
			JD1->( dbSkip() )
		end
	endif

ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes da Getdados a partir do folder    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aObjects := { {  60, 100, .T., .T. },;
{ 100, 100, .T., .T. } }

aInfo		:= { aSize[1], aSize[2], aSize[3], aSize[4], 3, 3 }

aPosObj	:= MsObjSize( aInfo, aObjects )

nGd1 := 2
nGd2 := 2
nGd3 := aPosObj[2,3]-aPosObj[2,1]-15
nGd4 := aPosObj[2,4]-aPosObj[2,2]-4

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Enchoice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SX3")
DbSetOrder(1)
MsSeek("JCS")
While ( !Eof() .And. (SX3->X3_ARQUIVO == "JCS") )
	If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		cCampo := SX3->X3_CAMPO
		If	( SX3->X3_CONTEXT == "V"  .Or. Inclui )
			M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
		Else
			M->&(cCampo) := JCS->(FieldGet(FieldPos(SX3->X3_CAMPO)))
		EndIf
		Aadd( aVisual, SX3->X3_CAMPO )

		//Se for ALTERACAO, nao permite a edicao dos campos para alteracao de curso. 
		//Somente permite a alteracao de curso na Opcao "Trocar Curso"
		if nOpcx <> 3 .or. !AllTrim(SX3->X3_CAMPO) $ "JCS_CURSO|JCS_CURPAD""
			aAdd( aAltera, SX3->X3_CAMPO )
		endif
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

If nOpcx == 4
	M->JCS_CURSO  := cCursoDest
	M->JCS_DCURSO := Posicione("JAH",1,xFilial("JAH") + cCursoDest,"JAH_DESC")
Else
	cCursoDest := M->JCS_CURSO
EndIf

cLinhaOk := "Ac670LinOk()"
cTudoOk  := "Ac670LinOk()"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JCT")

While SX3->X3_ARQUIVO == "JCT" .And. SX3->( !Eof() )
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		Aadd(aHeader, {	AllTrim(X3Titulo()),;
						SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT } )
	EndIf
	
	SX3->( dbSkip() )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o aCols e o aHeader das equivalencias especias caso a tabela    ³
//³ exista no dicionario de dados											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if TCCanOpen(RetSQLName("JGX"))
	ACCriaJGX( PadR( M->JCS_CODIDE, TamSX3("JA2_NUMRA")[1] ), M->JCS_CURSO )
endif

ACAA670Fol(nOpcx, cAlias, 1, cLinhaOk, cTudoOk, cCursoDest, cTrocouCur)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona Titles e Pages ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval( aFolder, { | aFolderLine | 	Aadd( aTitles, aFolderLine[2] ), Aadd( aPages,  "AHEADER" ) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Tela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha Enchoice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEnchoice := MsMGet():New(cAlias, nReg, nOpcx, , , , aVisual, aPosObj[1], aAltera, 3,,,,,, .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha Folders  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(	aPosObj[2,1],aPosObj[2,2],aTitles,aPages, oDlg,,,,.T.,.F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as GetDados na Ordem INVERSA de Apresentacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := Len(aFolder) To 1 Step - 1
	cFolder := aFolder[nLoop][1]
	aHeader := aClone( aFolder[nLoop][4] )
	aCols   := aClone( aFolder[nLoop][5] )
	
	// nT,nL,nB,nR,nOpc,cLinhaOk,cTudoOk,cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd
	aFolder[nLoop][8] := MSGetDados():New(	nGd1,nGd2,nGd3,nGd4,nOpcx,aFolder[nLoop][6],aFolder[nLoop][7],,.F.,,,,,,,,,oFolder:aDialogs[nLoop]	)
	
	aFolder[nLoop][8]:oBrowse:lDisablePaint := .T.
	
	Aeval(aCols, { |x| Iif(nOpcx == 3, AjustaFold(aFolder[nLoop][8],nOpcao,cFolder), .T.) } )
	
	aFolder[nLoop][5] := aClone(aCols)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerta OBRIGAT da MsGetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//AcaObgGetDados( aFolder[nLoop][8] )
Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita o Trocador de Folder³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder:bSetOption := { |nAtu| Acaa670Chg(nAtu, oFolder:nOption) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama Localizador de Folder Ativo ³
//³ Desenha a EnchoiceBar             ³
//³ Ativa Obrigat da Enchoice         ³
//³ Ativa Obrigat das GetDados        ³
//³ Ativa Dialog  Principal           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT ( Acaa670Loc(nOpcx, oFolder, lAjuste),;
ACAA670Bar(oDlg, { || nOpcA := 1, lTudoOk := ( Iif(nOpcx != 2, Obrigatorio(aGets,aTela) .And.;
Ac670VldPL(M->JCS_SERIE,M->JCS_HABILI,M->JCS_TURMA) .And. Acaa670Ok(oFolder:nOption, nOpcx) .AND. AC670VTSUB() .and. AC670VlHab() .and. ac670Tudok(), .T.)),;
Iif(lTudoOk, oDlg:End(), Nil) },{ || nOpcA := 0, oDlg:End() }, nOpcx, oFolder:nOption))

If lTudoOk .And. nOpcA == 1
	Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a gravacao dos arquivos de Analise da Grade Curricular. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Acaa670Grv(nOpcx)
	
	EvalTrigger()
	End Transaction
Else
	If __lSX8
		RollBackSX8()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o Arquivo de Trabalho TRB e o Indice.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

FErase(cArqTRB  + ".DBF")
FErase(cInd1TRB + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade dos dados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
msUnlockAll()
RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º        Nava        º Data º 18/10/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Troca de Folder										  	            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º  ACAA670Chg( nTargetFolder, nSourceFolder )               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                         			         º±±
±±º         01 º nTargetFolder - Folder Destino                            º±±
±±º         02 º nSourceFolder - Folder Atual                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º .T. se a Troca de Folder foi permitida                    º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º SigaAca - Gestao de Transportes                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º Checa a validacao da Getdados Atual e copia corretamente  º±±
±±º            º aHeader e Acols dos Folders Atual e Destino               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION ACAA670Chg( nTargetFolder, nSourceFolder )

LOCAL lRetorno
LOCAL lEmpty 	:= .F.
LOCAL aSavFold  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a existe Folder Ativas       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCols) >= 1 .And. Len(aFolder) >= 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a GetDados nao esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !Acols[1][Len(aHeader)+1]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se os campos obrigatorios estao vazios³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aeval( aFolder[nSourceFolder][8]:aPosCol, { |aPosCol| 	IF ( !lEmpty .AND. ;
		Empty( aCols[1][aPosCol[2]] ), ;
		lEmpty := .T.	, NIL ) } )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se TODOS estiverem vazios e nao sofre modificacao ³
		//³ deleta para passar no 'OBRIGAT'   				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		IF lEmpty .AND. ! aFolder[nSourceFolder][8]:lChgField
			aCols[1][Len(aHeader)+1] := .T.
		ENDIF
	ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a Validacao da GetDados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aSavFold := AClone(aFolder)
	
	If ( lRetorno := aFolder[nSourceFolder][8]:TudoOk() )
		
		aFolder := AClone(ASavFold)
		
		aFolder[nSourceFolder][8]:oBrowse:lDisablePaint := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava aHeader e Acols do Afolder com as mudancas     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aFolder[nSourceFolder][4] := aClone( aHeader )
		aFolder[nSourceFolder][5] := aClone( aCols )
		n := Max( aFolder[nTargetFolder][8]:oBrowse:nAt,1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava aHeader e Acols a partir do aFolder            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader := aClone( aFolder[nTargetFolder][4] )
		aCols   := aClone( aFolder[nTargetFolder][5] )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se os campos obrigatorios estao vazios³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		lEmpty := .F.
		Aeval( aFolder[nTargetFolder][8]:aPosCol, { |aPosCol| 	IF ( !lEmpty .AND. ;
		Empty( aCols[1][aPosCol[2]] ), ;
		lEmpty := .T.	, NIL ) } )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se TODOS estiverem vazios e nao sofre modificacao ³
		//³ dah RECALL porque esta funcao DELETOU !!          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		IF aCols[1][Len(aHeader)+1] .AND. lEmpty .AND. ;
			! aFolder[nTargetFolder][8]:lChgField
			aCols[1][Len(aHeader)+1] := .F.
		ENDIF
		
		aFolder[nTargetFolder][8]:oBrowse:lDisablePaint := .F.
		aFolder[nTargetFolder][8]:oBrowse:Refresh(.T.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seta Variavel Private nFolder para o Folder Target ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nFolder := nTargetFolder
		
	EndIf

Else
	lRetorno := .T.
EndIf

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao      º Acaa670Grv º Autor º Marcos Cesar       º Data º 15/06/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Gravacao da Enchoice e das GetDados dos Folders            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe     º Acaa670Grv(ExpN1)                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros  º ExpN1 : Opcao do aRotina                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno     º                                                           º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso         º Sistema Academico                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Acaa670Grv(nOpcx)

Local aArea          := GetArea()
Local cPerLet        := ""
Local cHabili        := ""
Local cRequerimento  := ""
Local cCursoJD1      := ""
Local cPerLetJD1     := ""
Local cHabiliJD1     := ""
Local cDisciplina    := ""
Local lAtuDados      := .F.		// Indicar se deve atualizar campos da tabela
Local nA             := 0
Local nInd           := 0		// Contador generico
Local nCpo           := 0		// Contador generico
Local nPosCpo        := 0
Local nPosDisciplina := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nRecnoJDI      := 0
Local nPosJustif	 := Ascan(aHeader, { |x| x[2] == "JCT_JUSTIF" })
Local nPosSituacao   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local lTemJustif     := Iif(Ascan(aHeader, { |x| x[2] == "JCT_JUSTIF" }) > 0, .T. ,.F.)       
Local nTamColsJGX	 := 0		// Indicar o tamanho do aCols da tabela JGX (equivalencias especiais)
Local nTamHeadJGX	 := 0		// Indicar o tamanho do aHeader da tabela JGX (equivalencias especiais)
Local nPosDisJGX	 := Ascan( aHeaderJGX, { |x| AllTrim(x[2]) == "JGX_CODDIS" } )	
Local cQuery 		 := ""
Local cQRY			 := GetNextAlias()
Local aAreaAnt 
Local cSituacao		 := ""  
Local aAreaTRB

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os campos genericos (Alteracao ou Inclusao)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JCS")
RecLock("JCS", .F.)

For nInd := 1 To Fcount()
	If !AllTrim(Field(nInd)) $ "JCS_FILIAL|JCS_NUMREQ"
		if Type( "M->" + Field(nInd) ) <> "U"
			FieldPut(nInd, &("M->" + Field(nInd)))
		endif
	EndIf
Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja uma Troca de curso, exclui as disciplinas.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 4
	dbSelectArea("JCT")
	dbSetOrder(1)
	MsSeek(xFilial() + M->JCS_NUMREQ)
	
	While JCT->JCT_FILIAL == xFilial()     .And.;
		JCT->JCT_NUMREQ == M->JCS_NUMREQ .And. !Eof()
		RecLock("JCT", .F.)
		dbDelete()
		MsUnLock()
		
		dbSelectArea("JCT")
		dbSkip()
	EndDo
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza dados referentes aos Periodos Letivos. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nA := 1 To Len(aFolder)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o Periodo Letivo e o conteudo do aCols de cada Folder.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols   := aClone(aFolder[nA][5])
	cPerLet := aFolder[nA][1]
	cHabili := aFolder[nA][9]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o Periodo Letivo e o conteudo do aCols de cada Folder.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JCT (Itens da Analise da Grade Curricular).            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JCT")
		dbSetOrder(1)
		MsSeek(xFilial() + M->JCS_NUMREQ + cPerLet + cHabili + aCols[nInd][nPosDisciplina])
		
		If Found()
			RecLock("JCT", .F.)
			
			lAtuDados := .T.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inclusao de registros e atualizacao de campos chaves. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JCT", .T.)
			
			JCT->JCT_FILIAL := xFilial("JCT")
			JCT->JCT_NUMREQ := M->JCS_NUMREQ
			JCT->JCT_PERLET := cPerLet
			JCT->JCT_HABILI := cHabili
			
			lAtuDados := .T.
		EndIf
		
		If lAtuDados
			For nCpo := 1 To FCount()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava somente se o campo da estrutura existe no aCols. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosCpo := GDFieldPos(Field(nCpo))
				
				If !Empty(nPosCpo)
				  If Alltrim(Field(nCpo))=="JCT_TIPCUR" 
				    FieldPut(nCpo, iif(aCols[nInd][nPosCpo]#Nil,aCols[nInd][nPosCpo],""))
				  Else
					FieldPut(nCpo, aCols[nInd][nPosCpo])
				  EndIf
				EndIf
			Next nCpo
                   
   			if lTemJustif .and. aCols[nInd][nPosSituacao] == "003" .and. ! empty( aCols[nInd][nPosJustif] )
				if Found()
					MSMM(JCT->JCT_MEMO1,TamSx3("JCT_JUSTIF")[1],,aCols[nInd][nPosJustif],1,,,"JCT","JCT_MEMO1")		// Justificativa de dispensa			
				else
					MSMM(,TamSx3("JCT_JUSTIF")[1],,aCols[nInd][nPosJustif],1,,,"JCT","JCT_MEMO1")		// Justificativa de dispensa
				endif
			endif	

			lAtuDados := .F.
		EndIf
		
		MsUnLock()
	Next nInd
Next nA

if nOpcx <> 2 //Se nao for Visualizacao
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le o Arquivo de Trabalho para gravar o Arquivo JD1.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
	
	dbSelectArea("TRB")
	TRB->( dbGoTop() )
 
	While TRB->( !Eof() )
		cRequerimento := TRB->JD1_NUMREQ
		cCursoJD1     := TRB->JD1_CODCUR
		cPerLetJD1    := TRB->JD1_PERLET
		cHabiliJD1    := TRB->JD1_HABILI
		cDisciplina   := TRB->JD1_DISCIP
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui os dados dessa disciplina do Arquivo JD1.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		JD1->( dbSetOrder(1) )  //-- JD1_FILIAL+JD1_NUMREQ+JD1_CODCUR+JD1_PERLET+JD1_HABILI+JD1_DISCIP
		JD1->( dbSeek(xFilial("JD1")+cRequerimento+cCursoJD1+cPerLetJD1+cHabiliJD1) )
		aAreaTRB:= TRB->(getarea())
		
		While JD1->JD1_FILIAL == xFilial("JD1") .and. JD1->JD1_NUMREQ == cRequerimento .and. JD1->JD1_CODCUR == cCursoJD1 .and.;
			  JD1->JD1_PERLET == cPerLetJD1 .and. JD1->JD1_HABILI == cHabiliJD1 .and. JD1->JD1_DISCIP == cDisciplina .and. JD1->( !Eof() );
			  .or. ( Alltrim(JD1->JD1_DISCIP) != "" .and. TRB->(!dbSeek(cRequerimento + cCursoJD1 + JD1->JD1_PERLET + JD1->JD1_HABILI + JD1->JD1_DISCIP+JD1->JD1_ITEM)))
			  
			  RecLock("JD1", .F.)
			  JD1->( dbDelete() )
			  JD1->( MsUnLock() )
			  JD1->( dbSkip() )
		EndDo   
		RestArea(aAreaTRB)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os dados no Arquivo JD1.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRB")	
		
		While TRB->JD1_NUMREQ == cRequerimento .And. TRB->JD1_CODCUR == cCursoJD1 .And. TRB->JD1_PERLET == cPerLetJD1 .And.;
			  TRB->JD1_HABILI == cHabiliJD1    .And. TRB->JD1_DISCIP == cDisciplina .And. TRB->( !Eof() )
			
			aAreaAnt := GetArea()
			
			//Verifica a situação da disciplina para depois verificar se grava ou não a Disc. Ext.
			DBSELECTAREA("JCT") 
			JCT->(DBSETORDER(1))
			JCT->(DBSEEK(xFilial("JCT")+cRequerimento+cPerLetJD1+cHabiliJD1+cDisciplina))
			cSituacao := JCT->JCT_SITUAC
			JCT->(dbclosearea()) 
			
			//Antes de adicionar o registro na JD1, verifica se o mesmo jah existe
			cQuery := "SELECT JD1_NUMREQ "
			cQuery += "  FROM "+RetSQLName("JD1")
			cQuery += "	WHERE JD1_FILIAL = '"+xFilial("JD1")+"'"
			cQuery += "	  AND JD1_NUMREQ = '"+cRequerimento+"'"
			cQuery += "	  AND JD1_CODCUR = '"+cCursoJD1+"'"
			cQuery += "	  AND JD1_PERLET = '"+cPerLetJD1+"'"
			cQuery += "	  AND JD1_HABILI = '"+cHabiliJD1+"'"
			cQuery += "	  AND JD1_DISCIP = '"+cDisciplina+"'"
			If lJD1Item
				cQuery += "	  AND JD1_ITEM = '"+TRB->JD1_ITEM+"'"			
			Endif

			cQuery += "	  AND D_E_L_E_T_ = ' '"
	
	        cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),cQRY, .F., .F. )
			
			if (cQRY)->( EoF() ) .and. cSituacao == "003" //Soh adiciona se ainda nao existir
				RecLock("JD1", .T.)
				JD1->JD1_FILIAL := xFilial("JD1")
				JD1->JD1_NUMREQ := cRequerimento
				JD1->JD1_CODCUR := cCursoJD1
				JD1->JD1_PERLET := cPerLetJD1
				JD1->JD1_HABILI := cHabiliJD1
				JD1->JD1_DISCIP := cDisciplina
				If lJD1Item
					JD1->JD1_ITEM   := TRB->JD1_ITEM
				Endif
				JD1->JD1_DISEXT := TRB->JD1_DISEXT
				JD1->JD1_CARGA  := TRB->JD1_CARGA
				JD1->JD1_NOTA   := TRB->JD1_NOTA
				JD1->JD1_CONCEI := TRB->JD1_CONCEI
				JD1->JD1_CODINS := TRB->JD1_CODINS
				If lJD1Faltas
					JD1->JD1_TOTFAL := TRB->JD1_TOTFAL
				EndIf
				If lJD1Situac
					JD1->JD1_SITUAC := TRB->JD1_SITUAC  
				End If
				If lUpdateok
					JD1->JD1_TIPCUR := TRB->JD1_TIPCUR  
					JD1->JD1_ANOINS := TRB->JD1_ANOINS  
					JD1->JD1_ANOMED	:= TRB->JD1_ANOMED  
				EndIf			
				JD1->( msUnlock() )	
			endif
			
			(cQRY)->( dbCloseArea() )
			 RestArea(aAreaAnt)
			
			TRB->( dbSkip() )
		EndDo
	EndDo
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao dos dados referentes a equivalencias especiais de disciplinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TCCanOpen(RetSqlName("JGX"))
	ACGrvEqvEsp( PadR( M->JCS_CODIDE, TamSX3("JA2_NUMRA")[1] ), M->JCS_CURSO )
EndIf		

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º wagner manfre      º Data º 31/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Valida Tudo antes da Gravacao                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º ACAA670Ok( nSourceFolder, nOpcx )                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º nSourceFolder - Folder Atual              			       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º .T. se a validacao foi aceita                             º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º Sistema Academico                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º - Valida Folder a Folder comecando pelo atual             º±±
±±º            º - Checa se existe PELO MENOS UM Folder preenchido         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acaa670Ok(nSourceFolder, nOpcx)

LOCAL lReturn  := .F.
LOCAL aSavHead := aClone(aHeader)
LOCAL aSavCols := aClone(aCols)
LOCAL aSavFold := {}
LOCAL nSavN    := N
LOCAL nLoop    := 0
LOCAL lEmpty   := .F.
LOCAL lOk      := .F.
LOCAL lDiscExt := .t.	// Determina se foram informadas as disciplinas de equivalencia externa 
Local aDIscExt := {}
Local nX	   := 0
Local cFol 	   := ""
Local cMsg 	   := ""  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa na Inclusao e Ajuste a chave Duplicada  		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcao == 6 .And. !ACAA670Inc()
	Return .F.
EndIf

aFolder[oFolder:nOption][5] := Aclone(aCols)
aSavFold := aClone(aFolder)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum campo obrigatorio em Branco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval( aFolder[nSourceFolder][8]:aPosCol, { |aPosCol| 	IF ( !lEmpty .AND. Empty( aCols[1][aPosCol[2]] ), lEmpty := .T.	, NIL ) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se estah vazio e nao sofreu modificacao deleta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF lEmpty .AND. ! aFolder[nSourceFolder][8]:lChgField
	aCols[1][Len(aHeader)+1] := .T.
ENDIF


lEmpty := .T.

IF  aFolder[nSourceFolder][8]:TudoOk() .and. A670DiscExt(@lDiscExt,oFolder:nOption, @aDIscExt)
	
	aFolder := AClone(aSavFold)
	aFolder[nSourceFolder][4] 	:= aClone( aHeader )
	aFolder[nSourceFolder][5] 	:= aClone( aCols )
	n := Max(aFolder[nSourceFolder][8]:oBrowse:nAt,1)
	
	lEmpty  := IF( lEmpty, Ascan( aCols, { |e| e[Len(e)] == .F. } ) = 0, lEmpty )
	
	lReturn := .T.
	
	FOR nLoop := 1 TO Len( aFolder )
		
		IF nLoop == nSourceFolder
			LOOP
		ENDIF
		aHeader := aClone( aFolder[nLoop][4] )
		aCols   := aClone( aFolder[nLoop][5] )
		n := Max(aFolder[nLoop][8]:oBrowse:nAt,1)
		lOK :=.F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe algum campo obrigatorio em Branco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aeval( aFolder[nLoop][8]:aPosCol, { |aPosCol| 	IF ( Empty( aCols[1][aPosCol[2]] ),lOK := .T.	, NIL ) } )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se estah vazio e nao sofreu modificacao deleta³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF lOK .and. !aFolder[nLoop][8]:lChgField
			aCols[1][Len(aHeader)+1] := .T.
		ENDIF
		
		lOK := .F.
		
		IF ( aFolder[nLoop][8]:TudoOk() ) .and. A670DiscExt(@lDiscExt,nLoop, @aDIscExt)
			aFolder := AClone(aSavFold)
			lEmpty  := IF( lEmpty, Ascan( aCols, { |e| e[Len(e)] == .F. }  ) = 0, lEmpty )
		ELSE
			aFolder := AClone(aSavFold)
			lReturn := .F.
			EXIT
		ENDIF
		
	NEXT nLoop
	
ENDIF

IF lReturn .AND. lEmpty
	HELP(" ",1,"ACAA670F") //"Todas as 'Pastas' estao vazias !!"
	lReturn := .F.
ENDIF

//If lDiscExt
aFolder := AClone(aSavFold)
aHeader := aClone(aSavHead)
aCols   := aClone(aSavCols)
N       := nSavN

//Else
// 	oFolder:SetOption(nLoop)
//EndIf
cFol := ""
cMsg := ""    
If !Empty(aDIscExt)
	FOR nX := 1 TO Len( aDIscExt ) 
	    If aDIscExt[nX][1] <> cFol
	    	If nX == 1
	        	cMsg += STR0059 + aDIscExt[nX][1]+ ":" + Chr(13)         //"Periodo "
	     	Else 
	     		cMsg += Chr(13) + STR0059 + aDIscExt[nX][1]+ ":" + Chr(13) 	
	     	Endif
	    Endif
	    	If nX < Len( aDIscExt )
	        	cMsg += Alltrim(aDIscExt[nX][2])+ ", "
	     	Else 
	     		cMsg += AllTrim(aDIscExt[nX][2])
	     	Endif
	        cFol := aDIscExt[nX][1] 
		lReturn := .f.
	Next nX 
 	MsgStop(STR0018 + Chr(13)+ cMsg + Chr(13)+ STR0019 ) //" A(s) Disciplina(s) dispensada(s) abaixo."  - " Deve(m) ter sua(s) disciplina(s) externa(s) informada(s)."
Endif     

RETURN( lReturn )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º Wagner Manfre      º Data º 18/10/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Enchoice bar especifica                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º ACAA670Bar( oDlg, bOk, bCancel, nOpcx )                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                         			       º±±
±±º         01 º oDlg    - Dialog da Window                                º±±
±±º         02 º bOk     - Evento Ok                                       º±±
±±º         03 º bCancel - Evento Cancel                                   º±±
±±º         04 º nOpc    - Opcao da Mbrowse                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º Objeto EnchoiceBar                                        º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º SigaAca - Gestao de Transportes                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º - Possui Ponto de Entrada para Botoes do Usuario          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACAA670Bar( oDlg, bOk, bCancel, nOpcx, nPosFolder)

Local aButtons  := {}

If nOpcx == 3 .Or. nOpcx == 4
	Aadd(aButtons, { 'NOTE', { || Ac670Disp(1) }, STR0003, STR0037 } ) 			//"Alterar dados da Dispensa" //"Alt.Disp."
EndIf
                                  
if TCCanOpen(RetSQLName("JGX"))
	Aadd(aButtons, { 'S4WB014B', { || AC670EqvEsp(nOpcx) }, STR0033, STR0034 } )	//"Equivalencias Especiais    //"Eqv.Esp."
endif	                              

Aadd(aButtons, { 'BMPTABLE', { || Ac670Grade(nOpcx) }, STR0005 , STR0038 } ) 		//"Disciplinas Externas" 	  //"Disc.Ext."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada criado por Icaro Queiroz em 31/Outubro/2006      ³
//³ Esse "PE" serve para adicionar botoes na enchoice.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "AC670But" )
	aButtons := ExecBlock( "AC670But",.F., .F., { aButtons, nOpcx } )
EndIf

Return ( EnchoiceBar( oDlg, bOK, bCancel,, aButtons ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º  Wagner manfre     º Data º 31/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Localizador de Folder Preenchido                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º ACAA670Loc( nOpcx, oFolder, lAjuste )                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                         			       º±±
±±º         01 º nOpcx   - Opcao da Mbrowse                                º±±
±±º         02 º oFolder - Objeto Folder                                   º±±
±±º         03 º lAjuste - Tabela de Ajuste (sim ou nao )                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º Sistema Academico                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º - Na Inclusao deleta TODOS os folders menos o 1           º±±
±±º            º - Caso contrario localiza o primeiro folder preenchido    º±±
±±º            º - Se o Folder 1 nao estiver preenchido :                  º±±
±±º            º   - Deleta o Folder 1      							   º±±
±±º            º   - Forca Troca do Folder para o Primeiro Preenchido      º±±
±±º            º   - Troca Folder dentro do objeto Folder      			   º±±
±±º            º   - Refresh para refletir a mudanca no Objeto Folder      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION ACAA670Loc( nOpcx, oFolder, lAjuste )

LOCAL nI
LOCAL nJ
LOCAL nFirstFolderOk := 0

FOR nI := 1 TO Len( aFolder )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Candidato a delecao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	IF Len( aFolder[nI][5] ) == 1
		lEmpty := .F.
		
		FOR nJ := 1 TO Len( aFolder[nI][8]:aPosCol ) // Valida Obrigat
			IF !lEmpty .AND. Empty( aFolder[nI][5][1][aFolder[nI][8]:aPosCol[nJ, 2]] )
				lEmpty := .T.
				EXIT
			ENDIF
		NEXT nJ
		
		IF lEmpty
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Deleta porque a FillGetDados colocou para Inclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aFolder[nI][5][1][Len( aFolder[nI][4] ) + 1] := .T.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao eh o Folder 1 e ainda nao localizou nenhum ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
		ELSEIF nFirstFolderOk == 0
			nFirstFolderOk := nI
		ENDIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se tem mais de uma linha e nao eh o Folder 1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	ELSEIF nFirstFolderOk == 0
		nFirstFolderOk := nI
	ENDIF
	
NEXT nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita Todos os Folders ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aeval( aFolder, { |aFold| 	aFold[8]:oBrowse:lDisablePaint := .F. } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Primeiro Folder Preenchido nao eh o 1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nFirstFolderOk > 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o Folder 1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aCols[1][Len(aHeader)+ 1] := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Forca Troca do Folder para o primeiro preenchido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	ACAA670Chg( nFirstFolderOk, 1 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Troca o Folder no Objeto Folder ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oFolder:nOption := nFirstFolderOk
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dah um Refresh para efetivar a mudanca ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oFolder:Refresh()
	
ELSE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Padrao - Folder 1 estah preenchido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aFolder)
		aFolder[1][8]:oBrowse:Refresh(.T.)
	EndIf
ENDIF

RETURN NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º Wagner Manfre      º Data º 31/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Carrega todos os Folder no aFolder				           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º ACAA670Fol(nOpcx, cAlias, nOrder, bSeekWhile,;  		   º±±
±±º            º			bSeekFor, cLinhaOk, ;   					   º±±
±±º            º			cTudoOk )                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                         			       º±±
±±º         01 º nOpcx      - Opcao do Mbrowse                             º±±
±±º         02 º cAlias     - Alias                                        º±±
±±º         03 º nOrder     - Ordem                                        º±±
±±º         05 º bSeekWhile - Condicao While                               º±±
±±º         06 º bSeekFor   - Condicao For                                 º±±
±±º         09 º cLinhaOk   - Valida Linha                                 º±±
±±º         10 º cTudoOk    - Valida Tudo                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º Sistema Academico                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º Possui Ponto de Entrada p/ Mudanca de Folders pelo usuarioº±±
±±º            º                                                           º±±
±±º            º Estrutura do Array de Folders                             º±±
±±º            º                                                           º±±
±±º            º [1] -> Tipo "N" , Numero do Folder ( DT3_CODPAS )         º±±
±±º            º [2] -> Tipo "C" , Titulo do Folder                        º±±
±±º            º [3] -> Tipo "A" , aColsRecno ( Recno() de cada aCols )    º±±
±±º            º [4] -> Tipo "A  , aHeader   da GetDados do Folder         º±±
±±º            º [5] -> Tipo "A" , aCols     da GetDados do Folder         º±±
±±º            º [6] -> Tipo "C" , cLinhaOk  da GetDados do Folder         º±±
±±º            º [7] -> Tipo "C" , cTudoOk   da GetDados do Folder         º±±
±±º            º [8] -> Tipo "O" , oGetDados deste Folder                  º±±
±±º            º [9] -> Tipo "A" , Campos que podem ser alterados          º±±
±±º            º                                                           º±±
±±º            º Estrutura do Array aFillGetDados                          º±±
±±º            º                                                           º±±
±±º            º [1] -> Tipo "C" , cAlias do Arquivo                       º±±
±±º            º [2] -> Tipo "N" , nOrder	do Indice                      º±±
±±º            º [4] -> Tipo "B" , bSeekWhile, Pesquisa  While             º±±
±±º            º [5] -> Tipo "B" , bSeekFor, Pesquisa  For                 º±±
±±º            º                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION ACAA670Fol( nOpcx, cAlias, nOrder, cLinhaOk, cTudoOk, cCursoDest, cTrocouCur )

Local cDescHabili := ""

DEFAULT cAlias   := "JCS"
DEFAULT nOrder   := 1
DEFAULT cLinhaOk := "Ac670LinOk()"
DEFAULT cTudoOk  := "Ac670LinOk()"

aFolder := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Cadastro de Curso Vigente x Periodo Letivo. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Inclui .or. ! Empty(cCursoDest)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Header da Analise da Grade Curricular (JCS).³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	dbSelectArea("JAR")
	dbSetOrder(1)
	dbSeek(xFilial("JAR") + M->JCS_CURSO)
	
 	While JAR->(!Eof()) .and. JAR->JAR_FILIAL + JAR->JAR_CODCUR == xFilial("JAR") + M->JCS_CURSO
		If Empty(JAR->JAR_HABILI)
			cDescHabili := ""
		Else
			cDescHabili := " / " + Left(Posicione("JDK",1,xFilial("JDK") + JAR->JAR_HABILI,"JDK_DESC"), 20)
		EndIf
	
		Aadd(aFolder, {JAR->JAR_PERLET,;
		JAR->JAR_PERLET + cDescHabili,;
		AcaFillGetDados(  "JAS",;
		1,;
		xFilial("JAS")+ M->JCS_CURSO + JAR->JAR_PERLET + JAR->JAR_HABILI,;
		{ || xFilial("JAS") + JAS_CODCUR + JAS_PERLET + JAS_HABILI}, cCursoDest, nOpcx, cTrocouCur),;
		aClone(aHeader),;
		aClone(aCols),;
		cLinhaOk,;
		cTudoOk,;
		Nil,;
		JAR->JAR_HABILI } )
		
		dbSelectArea("JAR")
		dbSkip()
	EndDo
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JAR (Curso Vigente x Periodo Letivo). ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAR")
	dbSetOrder(1)
	dbSeek(xFilial() + JCS->JCS_CURSO)
	
	While JAR->JAR_FILIAL == xFilial()      .And.;
		JAR->JAR_CODCUR == JCS->JCS_CURSO .And. !Eof()
		If Empty(JAR->JAR_HABILI)
			cDescHabili := ""
		Else
			cDescHabili := " / " + Left(Posicione("JDK",1,xFilial("JDK") + JAR->JAR_HABILI,"JDK_DESC"), 20)
		EndIf
		
		Aadd( aFolder, {  	JAR->JAR_PERLET,;
						  	JAR->JAR_PERLET + cDescHabili,;
							AcaFillGetDados(	"JCT",;
							"JCT",;
							1,;
							xFilial("JCS") + JCS->JCS_NUMREQ + JAR->JAR_PERLET + JAR->JAR_HABILI, cCursoDest, nOpcx, cTrocouCur),;
							aClone(aHeader),;
							aClone(aCols),;
							cLinhaOk,;
							cTudoOk,;
							Nil,;
							JAR->JAR_HABILI } )
							
							dbSelectArea("JAR")
							JAR->( dbSkip() )
	EndDo
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcaFillGetDadosºAutor  ³Microsiga      º Data ³  05/24/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenche as getdados para os folders                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±³Icaro Queiroz ³14/11/06³107937³Tratamento para quando for incluso novosº±±
±±³              ³        ³      ³campos na tabela JCT.                   º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AcaFillGetDados(cAlias, nOrder, cChave, bWhile, cCursoDest, nOpcx, cTrocouCur)
Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())
Local aRet      := {}
Local nX        := 0
Local nCnt      := 0
Local nPosSit   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosDisc  := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local cRA       := ""
Local cSitDis   := Space(TamSX3("JCT_SITUAC")[1])
Local nNota		:= 0
Local cConcei 	:= ""
Local cCodIns	:= GetMv( "MV_ACCODIN" )
Local nRecno    := 0
Local cAnoIns   := ""
Local cDesMCo   := ""
Local lTemGrade := .F.
Local nY        := 0
Local cQuery    := ""
Local cJustif   := ""
Local aEquiv	:= { .F., "" }
Local nMedFin	:= 0
Local cMedCon 	:= ""
Local nAcols	:= 0        
Local cDiscExt  := "" // Codigo da disciplina externa equivalente
Local cItem 	:= ""
Local nTotFal 	:= 0
Local cSituac 	:= ""
Local cTipCur 	:= ""
Local cAnoMed 	:= ""  
Local cQRY		:= GetNextAlias()
Local lMV_ACSTAG := GetNewPar('MV_ACSTAG',.F.)  
Local lMV_ACDPMX := GetNewPar('MV_ACDPMX',.F.)
Local tmpArea := {}
Local cSituacJC7 := ''

aCols := {}   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aCols.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Inclui
	dbSelectArea(cAlias)
	dbSetOrder(nOrder)
	If MsSeek(cChave)
		While !Eof() .And. Trim(Eval(bWhile)) = Trim(cChave)
			Aadd(aCols, Array(Len(aHeader) + 1))
			
			For nX := 1 To Len(aHeader)
				If     aHeader[nX][2] == "JCT_DISCIP"
					aCols[Len(aCols)][nX] := JAS->JAS_CODDIS
					
				ElseIf aHeader[nX][2] == "JCT_DDISCI"
					aCols[Len(aCols)][nX] := Posicione("JAE",1,xFilial("JAE") + JAS->JAS_CODDIS, "JAE_DESC")
					
				ElseIf aHeader[nX][2] == "JCT_SITUAC"
					aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
					
				ElseIf aHeader[nX][2] == "JCT_DSITUA"
					nElem := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
					
					aCols[Len(aCols)][nX] := Tabela("F3", aCols[Len(aCols)][nElem], .F.)

				ElseIf cAlias == "JCT" .and. aHeader[nX][2] == "JCT_JUSTIF"
					aCols[Len(aCols)][nX] := MSMM( JCT->JCT_JUSTIF )

				EndIf
			Next nX
			
			aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			
			dbSelectArea(cAlias)
			dbSkip()
		EndDo
	Else
		Aadd(aCols, Array(Len(aHeader) + 1))
		
		For nY := 1 To Len(aHeader)
			aCols[1][nY] := CriaVar(aHeader[nY][2])
		Next nY
		
		aCols[1][Len(aHeader) + 1] := .F.
	EndIf
	
ElseIf nOpcx == 4 .and. cTrocouCur == "S"  //Se for Opcao "Troca de Curso" e foi selecionado outro curso atraves do campo JCS_CURSO
	
	//Exclui todos os itens do TRB de disciplina externas, caso exista
	A670TRBJD1(.F., "E")

	JBH->( dbSetOrder( 1 ) )
	JBH->( MsSeek( xFilial( "JBH" ) + JCS->JCS_NUMREQ ) )
	
	If JBH->JBH_TIPSOL == "2"	// Aluno
		
		cRA  := PadR( JBH->JBH_CODIDE, TamSX3( "JA2_NUMRA" )[1] )
		aRet := ACScriptRet( JCS->JCS_NUMREQ )
		
		JC7->( dbSetOrder( 3 ) )
 		JCO->( dbSetOrder( 1 ) )
	EndIf

	JAS->( dbSetOrder(1) )
	JAS->( MsSeek( xFilial("JAS") + cCursoDest + JAR->JAR_PERLET + JAR->JAR_HABILI ) )
	While JAS->( !Eof() ) .and. JAS->( JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI ) == xFilial("JAS")+cCursoDest+JAR->JAR_PERLET+JAR->JAR_HABILI
		
		cSitDis := Space(TamSX3("JCT_SITUAC")[1])
		nNota   := 0
   		lTemGrade := .F.
   		cCodIns := ""
		
		Aadd(aCols, Array(Len(aHeader) + 1))
		
		//Verifica se a Disciplina possui equivalencia quando o tipo de solicitante for Aluno 
		if JBH->JBH_TIPSOL == "2"	// Aluno
			aEquiv := AC670VerEqv(cRA, JAS->JAS_CODCUR, JAS->JAS_PERLET, JAS->JAS_HABILI, JAS->JAS_CODDIS)
		endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o solicitante for um aluno e ele ja cursou ou esta cursando a disciplina, busca situacao existente ³
		//³ processa todos os registros para carregar a situacao da ultima vez que cursou                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->( dbSetOrder( 3 ) )
		If JBH->JBH_TIPSOL == "2" .and. ( JC7->( MsSeek( xFilial("JC7")+cRA+JAS->JAS_CODDIS) ) .or. aEquiv[1] )
				
			if JC7->( MsSeek( xFilial("JC7")+cRA+JAS->JAS_CODDIS) ) //Se encontar a disciplina de destino ja vinculada ao aluno no curso de origem
				aEquiv[2] := JAS->JAS_CODDIS
			else
				JC7->( MsSeek( xFilial("JC7")+cRA+aEquiv[2]) )
			endif
	 		
	 		While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_DISCIP == xFilial("JC7")+cRA+aEquiv[2] )

			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Verifica se o Curso Vigente encontrado é o curso destino do requerimento               ³
			  ³e se a nota final está zerada, nesse caso desconsidera esse registro e busca o próximo.³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	 			If JC7->JC7_CODCUR == cCursoDest .and. JC7->JC7_MEDFIM == 0 
	 		 		JC7->( dbSkip() )
	 		 		Loop
		 		Endif
	 		                                                                                 
	 		 	cDiscExt := JC7->JC7_DISCIP
	 		 	
	 			//Verifica a nota que sera carregada para as disciplinas do curso de destino se houver equivalencia 
				if aEquiv[5] == 3 //Tipo de equivalencia encontrada for (3=Soma Discip. 1 equivalente Discip. 2) 
					nMedFin := aEquiv[3] //Retorna a media final que o aluno obteve na disciplina 
					cMedCon := aEquiv[4] //Retorna a media conceito
				else	
					nMedFin	:= JC7->JC7_MEDFIM
					cMedCon := JC7->JC7_MEDCON
				endif
 				
 				If ! (JC7->JC7_SITDIS $ "004;008;009")
					If JC7->JC7_SITUAC == "2" .and. AcaCurPad(JC7->JC7_CODCUR) <> AcaCurPad(cCursoDest) 
						cSitDis := "003"
						nNota	:= nMedFin
						cConcei := cMedCon
						cCodIns := If(!Empty(JC7->JC7_CODINS),JC7->JC7_CODINS,cCodIns)
						cAnoIns := JC7->JC7_ANOINS
						cDesMCo := JC7->JC7_DESMCO
					
					ElseIf ( AcaCurPad(JC7->JC7_CODCUR) == AcaCurPad(cCursoDest) .OR. JC7->JC7_SITUAC == "8") .AND. cSitDis <> "003" .AND. cSitDis <> "011"
						cSitDis := JC7->JC7_SITDIS
						nNota	:= nMedFin
						cConcei := cMedCon
						cCodIns := If(!Empty(JC7->JC7_CODINS),JC7->JC7_CODINS,cCodIns)
						cAnoIns := JC7->JC7_ANOINS
						cDesMCo := JC7->JC7_DESMCO

					ElseIf JC7->JC7_SITUAC $ "345" .and. Empty(cSitDis)
						cSitDis := "002"
						nNota	:= nMedFin
						cConcei := cMedCon
						cCodIns := If(!Empty(JC7->JC7_CODINS),JC7->JC7_CODINS,cCodIns)
						cAnoIns := JC7->JC7_ANOINS
						cDesMCo := JC7->JC7_DESMCO
					EndIf
				EndIf
 				JC7->( dbSkip() )
 			EndDo
		EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a disciplina não foi dispensada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JBH->JBH_TIPSOL == "2"
			cQuery := "Select * "
			cQuery += "  from " + RetSqlName("JCO") 
	        cQuery += " where JCO_FILIAL = '" + xFilial("JCO") + "' "
	        cQuery += "   and JCO_NUMRA  = '" + cRA + "' "
	        cQuery += "   and JCO_DISCIP = '" + JAS->JAS_CODDIS + "' "
	        cQuery += "   and D_E_L_E_T_ <> '*' "
	        cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJCO", .F., .F. )
			If QRYJCO->( !Eof() )
				cSitDis := "003"
				nNota	:= QRYJCO->JCO_MEDFIM
				cConcei := QRYJCO->JCO_MEDCON
				cCodIns := QRYJCO->JCO_CODINS
				cAnoIns := QRYJCO->JCO_ANOINS
				cDesMCo := QRYJCO->JCO_DESMCO
				cDiscExt := QRYJCO->JCO_DISCIP
				if JCO->( FieldPos( "JCO_MEMO1" ) > 0 )
					cJustif := MSMM( QRYJCO->JCO_MEMO1 )
				endif	
			Endif
			QRYJCO->( dbCloseArea() )
			dbSelectArea("JAS")
		EndIf
				
		if Empty(cSitDis)
			cSitDis:= Posicione("JCT", 1,  xfilial("JCT")+JCS->JCS_NUMREQ+JAS->(JAS_PERLET+JAS_HABILI+JAS_CODDIS), "JCT_SITUAC")
			if !Empty(cSitDis)
				nNota := Posicione("JCT", 1,  xfilial("JCT")+JCS->JCS_NUMREQ+JAS->(JAS_PERLET+JAS_HABILI+JAS_CODDIS), "JCT_MEDFIM")
			endif
		EndIf

		lTemGrade := !Empty(cSitDis)

		if lMV_ACSTAG .and. lMV_ACDPMX
			//Caso utilize o 'modelo antigo da analise de grade', que analisa as disciplinas ja cursadas
			//pelo aluno e o classifica Dependencia/Adaptacao/Dispensado para mesmo curso padrao origem e destino 	
			For nX := 1 To Len(aHeader)
				If aHeader[nX][2] == "JCT_DISCIP"
					aCols[Len(aCols)][nX] := JAS->JAS_CODDIS
					
				ElseIf aHeader[nX][2] == "JCT_DDISCI"
					aCols[Len(aCols)][nX] := Posicione("JAE",1,xFilial("JAE") + JAS->JAS_CODDIS,"JAE_DESC")
	
				ElseIf aHeader[nX][2] == "JCT_SITUAC" 
					//Busca a situacao do curso anterior na JC7
				   	tmpArea := getArea()
				   	dbSelectArea('JBE')
				   	JBE->(dbSetOrder(1)) 
				   	if len(aRet) > 0 .and. Valtype(aRet[1]) == 'C' .and. JBE->(dbSeek(xFilial('JBE')+cRa+aRet[1]+JAS->JAS_PERLET))	//Posiciona na JBE do curso anterior, para descobrir a turma e 		   	
						JC7->( dbSetOrder( 3 ) )				   		
						JC7->( MsSeek( xFilial("JC7")+cRA+JAS->JAS_CODDIS) )
				   		While JC7->(! EOF()) .And. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_DISCIP) == xFilial("JC7")+cRA+JAS->JAS_CODDIS 
				   			cSituacJC7 := JC7->JC7_SITUAC 			
				   			JC7->(DbSkip())
				   		End
	        			Do Case 
	        				Case cSituacJC7 == '1' .or. cSituacJC7 == 'A' .or. cSituacJC7 == '7' .or. cSituacJC7 = '9'
	        					cSitDis := '010'
	        				Case cSituacJC7 == '2' .or. cSituacJC7 == '8'
	        				    cSitDis := '003'
	        				Case cSituacJC7 == '3' .or. cSituacJC7 == '4' .or. cSituacJC7 == '5' .or. cSituacJC7 == '6' 
	        				    cSitDis := '002'    				     				        						
	                	EndCase
                	endif
                	RestArea(tmpArea)
                	aCols[Len(aCols)][nX] := iif(empty(alltrim(cSitDis)),'010',  cSitDis)
				                               
				ElseIf aHeader[nX][2] == "JCT_DSITUA"
					aCols[Len(aCols)][nX] := Tabela( "F3", iif(empty(alltrim(cSitDis)),'010',  cSitDis), .F. )
	                
				ElseIf aHeader[nX][2] == "JCT_MATRIC"
					aCols[Len(aCols)][nX] := JAS->JAS_TIPO  //1=Obrigatorio;2=Optativo
					
				ElseIf aHeader[nX][2] == "JCT_MEDFIM"
					nNota := iif(cSitDis $ '001|002|006|',0,nNota)
		   			aCols[Len(aCols)][nX] := if(lTemGrade, nNota, 0 )     
			   
				ElseIf aHeader[nX][2] == "JCT_MEDCON"
					aCols[Len(aCols)][nX] := if( lTemGrade, cConcei, Space(TamSX3("JCT_MEDCON")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_DESMCO"
					aCols[Len(aCols)][nX] := if( lTemGrade, cDesMCo, Space(TamSX3("JCT_DESMCO")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_CODINS"
					aCols[Len(aCols)][nX] := if( lTemGrade, cCodIns, Space(TamSX3("JCT_CODINS")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_NOMINS"
					If lTemGrade .and. !empty(cCodIns)                 
						aCols[Len(aCols)][nX] := Posicione( "JCL", 1, xFilial("JCL") + cCodIns, "JCL_NOME" )
					Else
						aCols[Len(aCols)][nX] := Space(TamSX3("JCT_NOMINS")[1])
					EndIf	
	
				ElseIf aHeader[nX][2] == "JCT_ANOINS"
					aCols[Len(aCols)][nX] := if( lTemGrade, cAnoIns, Space(TamSX3("JCT_ANOINS")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_JUSTIF"
					aCols[Len(aCols)][nX] := cJustif
	
				Else // Caso seja incluido um novo item na tabela JCT, entrara neste ELSE
					JCT->( dbSetOrder(1) )   
					If JCT->(FieldPos(aHeader[nX][2])) > 0
					  nAcols := Len( aCols )
					  If JCT->( MsSeek(xFilial("JCT") + JCS->JCS_NUMREQ + JAR->JAR_PERLET + JAR->JAR_HABILI ) ) .And.;
						JCT->( !Eof() ) .and. JCT->( JCT_FILIAL+JCT_NUMREQ+JCT_PERLET+JCT_HABILI ) == xFilial("JCT")+JCS->JCS_NUMREQ+JAR->JAR_PERLET+JAR->JAR_HABILI
						aCols[nAcols][nX] := Ac670NewCpo( nX, nAcols )
					  Else
					  	aCols[nAcols][nX] := CriaVar(AllTrim(aHeader[nX][2]))
					  EndIf
					Endif  
				EndIf
            Next nX
		else
			For nX := 1 To Len(aHeader)
				If     aHeader[nX][2] == "JCT_DISCIP"
					aCols[Len(aCols)][nX] := JAS->JAS_CODDIS
					
				ElseIf aHeader[nX][2] == "JCT_DDISCI"
					aCols[Len(aCols)][nX] := Posicione("JAE",1,xFilial("JAE") + JAS->JAS_CODDIS,"JAE_DESC")
	
				ElseIf aHeader[nX][2] == "JCT_SITUAC"
						aCols[Len(aCols)][nX] := if( lTemGrade, cSitDis, "010" )				   	
	                                               
				ElseIf aHeader[nX][2] == "JCT_DSITUA"
					aCols[Len(aCols)][nX] := Tabela( "F3", if( lTemGrade, cSitDis , "010" ), .F. )
	                
				ElseIf aHeader[nX][2] == "JCT_MATRIC"
					aCols[Len(aCols)][nX] := JAS->JAS_TIPO  //1=Obrigatorio;2=Optativo
					
				ElseIf aHeader[nX][2] == "JCT_MEDFIM"
					aCols[Len(aCols)][nX] := if( lTemGrade, nNota, 0 )
			   
				ElseIf aHeader[nX][2] == "JCT_MEDCON"
					aCols[Len(aCols)][nX] := if( lTemGrade, cConcei, Space(TamSX3("JCT_MEDCON")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_DESMCO"
					aCols[Len(aCols)][nX] := if( lTemGrade, cDesMCo, Space(TamSX3("JCT_DESMCO")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_CODINS"
					aCols[Len(aCols)][nX] := if( lTemGrade, cCodIns, Space(TamSX3("JCT_CODINS")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_NOMINS"
					If lTemGrade .and. !empty(cCodIns)                 
						aCols[Len(aCols)][nX] := Posicione( "JCL", 1, xFilial("JCL") + cCodIns, "JCL_NOME" )
					Else
						aCols[Len(aCols)][nX] := Space(TamSX3("JCT_NOMINS")[1])
					EndIf	
	
				ElseIf aHeader[nX][2] == "JCT_ANOINS"
					aCols[Len(aCols)][nX] := if( lTemGrade, cAnoIns, Space(TamSX3("JCT_ANOINS")[1]) )
	
				ElseIf aHeader[nX][2] == "JCT_JUSTIF"
					aCols[Len(aCols)][nX] := cJustif
	
				Else // Caso seja incluido um novo item na tabela JCT, entrara neste ELSE
					JCT->( dbSetOrder(1) )   
					If JCT->(FieldPos(aHeader[nX][2])) > 0
					  nAcols := Len( aCols )
					  If JCT->( MsSeek(xFilial("JCT") + JCS->JCS_NUMREQ + JAR->JAR_PERLET + JAR->JAR_HABILI ) ) .And.;
						JCT->( !Eof() ) .and. JCT->( JCT_FILIAL+JCT_NUMREQ+JCT_PERLET+JCT_HABILI ) == xFilial("JCT")+JCS->JCS_NUMREQ+JAR->JAR_PERLET+JAR->JAR_HABILI
						aCols[nAcols][nX] := Ac670NewCpo( nX, nAcols )
					  Else
					  	aCols[nAcols][nX] := CriaVar(AllTrim(aHeader[nX][2]))
					  EndIf
					Endif  
				EndIf
			Next nX
     	endif   
	
		aCols[Len(aCols)][Len(aHeader) + 1] := .F.

		if lTemGrade .and. cSitDis == "003"		// Dispensado
            
				//Inclui Disciplina no TRB de Disciplinas Externas (Tabela JD1)
				A670TRBJD1(.T., "I", cItem, JCS->JCS_NUMREQ, JAS->JAS_CODCUR, JAS->JAS_PERLET, JAS->JAS_HABILI, JAS->JAS_CODDIS, cCodIns, nNota, cConcei, nTotFal, cSituac, cTipCur, cAnoIns, cAnoMed)
			
            
		endif
			
		JAS->( dbSkip() )
	End
Else
	JCT->( dbSetOrder(1) )
	If JCT->( MsSeek(xFilial("JCT") + JCS->JCS_NUMREQ + JAR->JAR_PERLET + JAR->JAR_HABILI ) )
		While JCT->( !Eof() ) .and. JCT->( JCT_FILIAL+JCT_NUMREQ+JCT_PERLET+JCT_HABILI ) == xFilial("JCT")+JCS->JCS_NUMREQ+JAR->JAR_PERLET+JAR->JAR_HABILI

			Aadd(aCols, Array(Len(aHeader) + 1))
			
			For nX := 1 To Len(aHeader)
				If aHeader[nX][10] <> "V"
					aCols[Len(aCols)][nX] := JCT->( FieldGet(FieldPos(aHeader[nX][2])) )
				ElseIf AllTrim(aHeader[nX][2]) == "JCT_JUSTIF"					
					aCols[Len(aCols)][nX] := MSMM( JCT->JCT_MEMO1 )
				Else
					aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
				EndIf
			Next nX
			
			aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			
			JCT->( dbSkip() )
		EndDo
	Else
		Aadd(aCols, Array(Len(aHeader) + 1))
		
		For nY := 1 To Len(aHeader)
			aCols[1][nY] := CriaVar(aHeader[nY][2])
		Next nY
		
		aCols[1][Len(aHeader) + 1] := .F.
	EndIf
EndIf

For nCnt:=1 To Len(aCols)
	                           
	If aCols[nCnt][nPosSit] == "003"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JD1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			cQuery := "SELECT JD1_FILIAL, JD1_NUMREQ, "
			If lJD1Item
		   		cQuery += "	JD1_ITEM, "
			EndIf
			cQuery += " JD1_DISCIP,JD1_CODCUR,JD1_DISEXT,JD1_PERLET, "
			cQuery += " JD1_CARGA,JD1_HABILI,JD1_NOTA,JD1_CONCEI,  "
			cQuery += " JD1_CODINS " + IIF(lJD1Faltas, ",JD1_TOTFAL "," ") + IIf(lJD1Situac, ",JD1_SITUAC ", " ")
			If lUpdateok
            	cQuery += ", JD1_TIPCUR, JD1_ANOINS, JD1_ANOMED " 
			EndIf
			cQuery += "  FROM "+RetSQLName("JD1")
			cQuery += "	WHERE JD1_FILIAL = '"+xFilial("JD1")+"'"
			cQuery += "	  AND JD1_NUMREQ = '"+M->JCS_NUMREQ+"'"
			cQuery += "	  AND JD1_DISCIP = '"+aCols[nCnt][1]+"'"
			cQuery += "	  AND D_E_L_E_T_ = ' '"      

	        cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJD1", .F., .F. )

			

			While QRYJD1->( !Eof() ) 
								
				if aCols[nCnt][nPosDisc] <> QRYJD1->JD1_DISCIP
					QRYJD1->( dbSkip() )
					loop
				endif
				
				If lJD1Item
					cItem	:= QRYJD1->JD1_ITEM
				Endif
				If lJD1Faltas
					nTotFal := QRYJD1->JD1_TOTFAL
				EndIf
				If lJD1Situac
					cSituac := QRYJD1->JD1_SITUAC
				EndIf
				If lUpdateok
					cTipCur := QRYJD1->JD1_TIPCUR
					cAnoIns := QRYJD1->JD1_ANOINS
					cAnoMed := QRYJD1->JD1_ANOMED
				EndIf	
				
				//Inclui Disciplina no TRB de Disciplinas Externas (Tabela JD1)
				A670TRBJD1(.T., "I", cItem, QRYJD1->JD1_NUMREQ, QRYJD1->JD1_CODCUR, QRYJD1->JD1_PERLET, QRYJD1->JD1_HABILI, QRYJD1->JD1_DISCIP, QRYJD1->JD1_CODINS, QRYJD1->JD1_NOTA, QRYJD1->JD1_CONCEI, nTotFal, cSituac, cTipCur, cAnoIns, cAnoMed)

				QRYJD1->( dbSkip() )
		End
		QRYJD1->(dbclosearea())	
	EndIf
//		EndIf

Next

if Empty( aCols )
	Aadd(aCols, Array(Len(aHeader) + 1))
	
	For nY := 1 To Len(aHeader)
		aCols[1][nY] := CriaVar(aHeader[nY][2])
	Next nY
	
	aCols[1][Len(aHeader) + 1] := .F.
endif

RestArea(aAreaSX3)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º Wagner Manfre      º Data º 31/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Valida Linha da GetDados								   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º  Ac670LinOk()                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º Nenhum                                   			       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º .T. se a linha eh valida                                  º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º Sistema Academico                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º Verifica se a Getdados possui INTERVALO de frete jah      º±±
±±º            º existente em outra linha, ou seja, se houve ENTRELACAMENTOº±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac670LinOk()

Local lReturn := .T.

Return lReturn

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA670   º Autor º        Nava        º Data º 18/10/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Testa Inclusao Duplicada							       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º  ACAA670Inc()                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º Nenhum                                   			       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º .T. se a chave eh valida                                  º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º SigaAca - Gestao de Transportes                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º                                                           º±±
±±º            º                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION ACAA670Inc()
Local lRet := .T.
Local aArea:= DT0->(GetArea())

RestArea(aArea)
RETURN lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaFold   ³ Autor ³Patricia A. Salomao ³ Data ³ 15/04/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera as propriedades do Folder                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaFold()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Objeto Getdados do Folder                             ³±±
±±³          ³ExpN1 - Opcao Selecionada                                     ³±±
±±³          ³ExpC1 - Folder                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA670                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaFold(aFolder,nOpcao,cFolder)

// Se Nao for Ajuste ou Alteracao de Ajuste e for elemento de uma Tabela de Tarifa de Frete.
aFolder:oBrowse:bAdd := { || .f. }        // Nao Permite a inclusao de Linhas
aFolder:oBrowse:bDelete := { || .f. }	    // Nao Permite a deletar Linhas
//	aFolder:oBrowse:AAlter := {}              // Nao Permite a alteracao de campos

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ACAA670Del() ³ Autor ³Patricia A. Salomao ³ Data ³ 02/05/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Se for Ajuste ou Alteracao de Ajuste nao permitir deletar o  ³±±
±±³          ³ ultimo item                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA670Del()
Return !(n==Len(aCols))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670IniCpo ³ Autor ³ Marcos Cesar       ³ Data ³ 14/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa os campos virtuais.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670IniCpo(ExpC1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Nome do campo que sera inicializado.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ac670IniCpo(cCampo)

Local aAreaAnt := GetArea()
Local xRetorno

If cCampo == "JCS_NOME"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JBH (Header da Solicitacao de Requerimento). ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBH")
	dbSetOrder(1)
	dbSeek(xFilial() + JCS->JCS_NUMREQ)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o Nome do Solicitante, de acordo com o Tipo.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If     JBH->JBH_TIPSOL == "1"  // Funcionario
		If TCCanOpen(RetSqlName( "JH3" ))	// Valida Existencia da Tabela JH3 - Cad. de Professores
			xRetorno := Posicione("JH3", 1, xFilial("JH3") + JBH->JBH_CODIDE, "JH3_NOME")
		Else
			xRetorno := Posicione("SRA", 1, xFilial("SRA") + JBH->JBH_CODIDE, "RA_NOME")
		EndIf
		
	ElseIf JBH->JBH_TIPSOL == "2"  // Aluno
		xRetorno := Posicione("JA2", 1, xFilial("JA2") + JBH->JBH_CODIDE, "JA2_NOME")
		
	ElseIf JBH->JBH_TIPSOL == "3"  // Candidato
		xRetorno := Posicione("JA1", 1, xFilial("JA1") + JBH->JBH_CODIDE, "JA1_NOME")
		
	ElseIf JBH->JBH_TIPSOL == "4"  // Externo
		xRetorno := Posicione("JCR", 1, xFilial("JCR") + AllTrim(JBH->JBH_CODIDE), "JCR_NOME")
	EndIf
EndIf

RestArea(aAreaAnt)

Return xRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670GatCpo ³ Autor ³ Marcos Cesar       ³ Data ³ 14/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa os campos virtuais quando o usuario informa o   ³±±
±±³          ³ codigo.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670GatCpo()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670GatCpo()

Local aAreaAnt   := GetArea()
Local cCampo     := ReadVar()
Local cCodigo    := &(ReadVar())
Local nPosNomIns := 0

If cCampo == "M->JCS_NUMREQ"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JBH (Header da Solicitacao de Requerimento). ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBH")
	dbSetOrder(1)
	dbSeek(xFilial() + cCodigo)
	
	M->JCS_TIPSOL := JBH->JBH_TIPSOL
	M->JCS_CODIDE := JBH->JBH_CODIDE
	
	If     JBH->JBH_TIPSOL == "1"  // Funcionario
		If TCCanOpen(RetSqlName( "JH3" ))	// Valida Existencia da Tabela JH3 - Cad. de Professores
			M->JCS_NOME := Posicione("JH3", 1, xFilial("JH3") + M->JCS_CODIDE, "JH3_NOME")	
		Else
			M->JCS_NOME := Posicione("SRA", 1, xFilial("SRA") + M->JCS_CODIDE, "RA_NOME")
		EndIf
		
	ElseIf JBH->JBH_TIPSOL == "2"  // Aluno
		M->JCS_NOME := Posicione("JA2", 1, xFilial("JA2") + M->JCS_CODIDE, "JA2_NOME")
		
	ElseIf JBH->JBH_TIPSOL == "3"  // Candidato
		M->JCS_NOME := Posicione("JA1", 1, xFilial("JA1") + M->JCS_CODIDE, "JA1_NOME")
		
	ElseIf JBH->JBH_TIPSOL == "4"  // Externo
		M->JCS_NOME := Posicione("JCR", 1, xFilial("JCR") + AllTrim(M->JCS_CODIDE), "JCR_NOME")
	EndIf
	
ElseIf cCampo == "M->JCS_CURSO"
	M->JCS_DCURSO := Posicione("JAH", 1, xFilial("JAH") + cCodigo, "JAH_DESC")

ElseIf cCampo == "M->JCS_CURPAD"
	M->JCS_DCURPA := Posicione("JAF", 1, xFilial("JAF") + cCodigo, "JAF_DESC")
	
ElseIf cCampo == "M->JD1_CODINS"
	nPosNomIns := Ascan(aHeader, { |x| x[2] == "JD1_NOMINS" })
	
	If !Empty(nPosNomIns)
		aCols[n][nPosNomIns] := Posicione("JCL",1,xFilial("JCL") + cCodigo,"JCL_NOME")
	EndIf
EndIf

RestArea(aAreaAnt)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670MntGra ³ Autor ³ Marcos Cesar       ³ Data ³ 14/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a Grade Curricular de cada periodo letivo do curso   ³±±
±±³          ³ selecionado.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670MntGra()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670MntGra()

Local aAreaAnt := GetArea()
Local cCurso   := &(ReadVar())
Local nOpcao   := Iif(lTrocaCur, 4, Iif(lAltera, 3, 2))
Local aSize    := MsAdvSize()
Local lRet     := .T.
Local nLoop    := 0
Local nOpcx    := 4    
Local nReg     := 5
Local cAlias   := "JCS"
Local nFirstFolderOk := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Curso Vigente esta cadastrado.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAH")
dbSetOrder(1)
dbSeek(xFilial() + cCurso)

If Found()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a Grade Curricular para todos os periodos letivos estao cadas-³
	//³ trados.                                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAR")
	dbSetOrder(1)
	dbSeek(xFilial() + cCurso)
	
	While JAR->JAR_FILIAL == xFilial() .And.;
		JAR->JAR_CODCUR == cCurso    .And. !Eof()
		dbSelectArea("JAS")
		dbSetOrder(1)
		dbSeek(xFilial() + cCurso + JAR->JAR_PERLET + JAR->JAR_HABILI)
		
		If !Found()
			lRet := .F.
			
			MsgAlert(STR0011)  // "A Grade Curricular do Curso Vigente n†o est  completa."
			
			Exit
		EndIf
		
		dbSelectArea("JAR")
		dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta os folders com os periodos letivos e a GetDados com as disciplinas. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		Acaa670Fol(nOpcao, "JCS", 1,,, cCurso, "S")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona Titles e Pages ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aTitles := {}
		Aeval( aFolder, { | aFolderLine | 	Aadd( aTitles, aFolderLine[2] ), Aadd( aPages,  "AHEADER" ) } )
		oFolder:aDialogs := {}
	         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define as posicoes da Getdados a partir do folder    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aObjects := { {  60, 100, .T., .T. },;
		{ 100, 100, .T., .T. } }		
		aInfo		:= { aSize[1], aSize[2], aSize[3], aSize[4], 3, 3 }	
		aPosObj	:= MsObjSize( aInfo, aObjects )		
		nGd1 := 2
		nGd2 := 2
		nGd3 := aPosObj[2,3]-aPosObj[2,1]-15
		nGd4 := aPosObj[2,4]-aPosObj[2,2]-4

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desenha Folders  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
		oFolder := TFolder():New(	aPosObj[2,1],aPosObj[2,2],aTitles,aPages, oDlg,,,,.T.,.F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----------------------ÄÄÄÄÄ¿
		//³ Alteracao para forcar a atualizacao do Folder ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----------------------ÄÄÄÄÄÄÙ   
		For nLoop := Len(aFolder) To 1 Step - 1
	
			aHeader := aClone( aFolder[nLoop][4] )
			aCols   := aClone( aFolder[nLoop][5] )
		
			aFolder[nLoop][8] := MSGetDados():New(	nGd1,nGd2,nGd3,nGd4,nOpcx,aFolder[nLoop][6],aFolder[nLoop][7],,.F.,,,,,,,,,oFolder:aDialogs[nLoop]	)
 		    //aFolder[nLoop][8]:oBrowse:lDisablePaint := .T.
			Aeval(aCols, { |x| Iif(nOpcx == 3, AjustaFold(aFolder[nLoop][8],nOpcao,cFolder), .T.) } )
			If !Empty(aFolder)
				aFolder[nLoop][8]:oBrowse:Refresh(.T.)
			EndIf

			aFolder[nLoop][5] := aClone(aCols)
			
		NEXT nLoop	                              

		nFirstFolderOk := Len(aFolder)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Primeiro Folder Preenchido nao eh o 1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nFirstFolderOk > 1
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Forca Troca do Folder para o primeiro preenchido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			ACAA670Chg( nFirstFolderOk, 1 )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Troca o Folder no Objeto Folder ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			oFolder:nOption := nFirstFolderOk
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dah um Refresh para efetivar a mudanca ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			oFolder:Refresh()
			
		ELSE
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Padrao - Folder 1 estah preenchido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aFolder)
				aFolder[1][8]:oBrowse:Refresh(.T.)
			EndIf
		ENDIF 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita o Trocador de Folder³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:bSetOption := { |nAtu| Acaa670Chg(nAtu, oFolder:nOption) }
								        		        
	EndIf
Else
	lRet := .F.
	
	MsgAlert(STR0012)  // "O Curso Vigente n†o est  cadastrado."
EndIf

RestArea(aAreaAnt)



Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670Disp     ³ Autor ³ Marcos Cesar     ³ Data ³ 06/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exige que o usuario informe a nota da disciplina dispensada³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670Disp(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : 1 (Funcao chanada atraves da EnchoiceBar)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670Disp(nChamada)

Local aArea        := GetArea()
Local aAreaSX3     := SX3->(GetArea())
Local cSituacao    := ""
Local cDisciplina  := ""
Local cCodIns      := Space(6)
Local cConceito    := Space( TamSX3("JCO_MEDCON")[1] )
Local cDesMCo      := Space( TamSX3("JCO_DESMCO")[1] )
Local cTipCur      := Space(3)
Local cDTipCu      := Space(30)
Local cAno         := Space(15)
Local cJustif	   := Space(80)
Local cNomIns      := ""
Local lRet         := .T.
Local lConceito    := .T.
Local lNota        := .T.
Local nNota        := 0       
Local lDispensa		:= .T.
Local nOper        := 3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza os campos na GetDados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosDisciplina := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nPosSituacao   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosMedCon     := Ascan(aHeader, { |x| x[2] == "JCT_MEDCON" })
Local nPosDesMCo     := Ascan(aHeader, { |x| x[2] == "JCT_DESMCO" })
Local nPosTipCur     := Ascan(aHeader, { |x| x[2] == "JCT_TIPCUR" })
Local nPosDTipCu     := Ascan(aHeader, { |x| x[2] == "JCT_DTIPCU" })
Local nPosMedFim     := Ascan(aHeader, { |x| x[2] == "JCT_MEDFIM" })
Local nPosCodIns     := Ascan(aHeader, { |x| x[2] == "JCT_CODINS" })
Local nPosNomeIns    := Ascan(aHeader, { |x| x[2] == "JCT_NOMINS" })
Local nPosAnoIns     := Ascan(aHeader, { |x| x[2] == "JCT_ANOINS" })
Local nPosDesc       := Ascan(aHeader, { |x| x[2] == "JCT_DSITUA" })
Local nPosJustif	 := Ascan(aHeader, { |x| x[2] == "JCT_JUSTIF"  })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui um valor default para o parametro.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nChamada := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a situacao da disciplina.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSituacao := Iif(nChamada == 0, &(ReadVar()), aCols[n][nPosSituacao])

If cSituacao == "003"
	
	nNota           := aCols[n][nPosMedFim]
	cConceito       := aCols[n][nPosMedCon]
	cDesMCo			:= aCols[n][nPosDesMCo]
	if nPosTipCur > 0
		cTipCur			:= aCols[n][nPosTipCur]
		cDTipCu			:= aCols[n][nPosDTipCu]
	endif
	if nPosJustif > 0
		cJustif		:= aCols[n][nPosJustif]
	endif
	cCodIns         := aCols[n][nPosCodIns]
	cNomIns         := aCols[n][nPosNomeIns]
	cAno            := aCols[n][nPosAnoIns]
	cDisciplina     := aCols[n][nPosDisciplina]
	cNomeDisciplina := Posicione("JAE",1,xFilial("JAE") + cDisciplina,"JAE_DESC")
	lNota           := Iif(Empty(cConceito), .T., .F.)
	lConceito       := Iif(Empty(cConceito), .F., .T.)
	nOper			:= If( !Empty(cCodIns), 2, 1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Disponibiliza dialogo de dispensa de disciplina                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACDlgDisp( @cCodIns, @cNomIns, @cConceito, @cAno, cNomeDisciplina, @nNota, lNota, lConceito, @lRet, .F., @cDesMCo, @cTipCur, @cDTipCu, ,@nOper, @cJustif )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os campos na GetDados.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		aCols[n][nPosMedFim]  := nNota
		aCols[n][nPosMedCon]  := cConceito
		aCols[n][nPosDesMCo]  := cDesMCo
		if nPosTipCur > 0
			aCols[n][nPosTipCur]  := cTipCur
			aCols[n][nPosDTipCu]  := cDTipCu
		endif
		if nPosJustif > 0
			aCols[n][nPosJustif] := cJustif
		endif
		aCols[n][nPosCodIns]  := cCodIns
		aCols[n][nPosNomeIns] := cNomIns
		aCols[n][nPosAnoIns]  := cAno
		If nOper == 3
			aCols[n][nPosSituacao] := "010"
		Endif
		aCols[n][nPosDesc] := Tabela("F3", aCols[n][nPosSituacao], .F.)
	endif
	
	RestArea(aAreaSX3)
	RestArea(aArea)
	
ElseIf !Empty(nChamada)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A disciplina nao foi dispensada.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA670_01")
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670Grade    ³ Autor ³ Marcos Cesar     ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite ao usuario informar as disciplinas de outras uni-  ³±±
±±³          ³ versidades que sao equivalentes as disciplinas dispensadas.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670Grade(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : Opcao escolhida pelo usuario na mBrowse.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670Grade(nOpc,nPosFolder)

Local aArea           := GetArea()
Local aHeaderAnt      := {}
Local aColsAnt        := {}
Local aGetsAnt        := {}
Local cSituacao       := ""
Local cDisciplina     := ""
Local cCargaH         := ""
Local cNomeDisciplina := ""
Local lExclui         := .T.
Local nOpcA           := 0
Local nA              := 0
Local nX              := 0
Local nY              := 0
Local oDlgExt
Local oGetExt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza os campos na GetDados principal.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosDisciplina := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nPosDescDisc   := Ascan(aHeader, { |x| x[2] == "JCT_DDISCI" })
Local nPosSituacao   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })

LOCAL aInfo     := {}
LOCAL aPosObj   := {}
LOCAL aObjects  := {}
LOCAL aSizeAut  := MsAdvSize()
Local lTemDEx   := .F.                                                           

Local cDisExt	:= ""
Local cDescExt  := ""
Local cCargaHExt:= ""
Local cCodIns	:= ""
Private aTelaAnt        := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a situacao da disciplina.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSituacao := aCols[n][nPosSituacao]

If cSituacao == "003"

	cDisciplina     := aCols[n][nPosDisciplina]
	cNomeDisciplina := aCols[n][nPosDescDisc]
	cCargaH         := Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_CARGA")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva a posicao do cursor no aCols anterior.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosAcols := n
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva o aHeader e o aCols.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAnt := Aclone(aHeader)
	aColsAnt   := Aclone(aCols)
	aGetsAnt   := Aclone(aGets)
	aTelaAnt   := Aclone(aTela)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o aHeader e o aCols.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := {}
	aCols   := {}
	aGets   := {}
	aTela   := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aHeader do Arquivo JD1.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aHeader)
		dbSelectArea("SX3")
		MsSeek("JD1")
		
		While !Eof() .And. SX3->X3_ARQUIVO == "JD1"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .and. alltrim(SX3->X3_CAMPO) != "JD1_FALTAS"
				Aadd(aHeader,{ alltrim( X3Titulo() ),;
				AllTrim(SX3->X3_CAMPO),;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			EndIf
			
			SX3->( dbSkip() )
		EndDo
	EndIf 
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols do Arquivo JD1.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo de Trabalho.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JD1")
	dbSelectArea("TRB")
	dbSeek(M->JCS_NUMREQ + M->JCS_CURSO + aFolder[nFolder][1] + aFolder[nFolder][9] + cDisciplina)  

	
	If Found()
		While TRB->JD1_NUMREQ == M->JCS_NUMREQ .And.;
			TRB->JD1_CODCUR == M->JCS_CURSO  .And.;
			TRB->JD1_PERLET == aFolder[nFolder][1] .And.;
			TRB->JD1_HABILI == aFolder[nFolder][9] .And.;
			TRB->JD1_DISCIP == cDisciplina   .And. !Eof()
			Aadd(aCols, Array(Len(aHeader) + 1))
			
	
   			cDisExt		:=TRB->JD1_DISCIP
   			cDescExt	:=TRB->JD1_DISEXT
   			cCargaHExt	:=TRB->JD1_CARGA
   			cCodIns		:=TRB->JD1_CODINS	   				   				   			
			
	
	 		For nX := 1 To Len(aHeader)
			    If Alltrim(aHeader[nX][2]) == "JD1_DISCIP"
			    	aCols[Len(aCols)][nX] := cDisExt
			    Elseif	Alltrim(aHeader[nX][2]) == "JD1_DISEXT"
			    	aCols[Len(aCols)][nX] := cDescExt
			    Elseif	Alltrim(aHeader[nX][2]) == "JD1_CARGA"			    	
			    	aCols[Len(aCols)][nX] := cCargaHExt
			    Elseif	Alltrim(aHeader[nX][2]) == "JD1_CODINS"
			    	aCols[Len(aCols)][nX] := cCodIns           
				Elseif	Alltrim(aHeader[nX][10]) == "V" 
	   				If Alltrim(aHeader[nX][2]) == "JD1_NOMINS"
	   					aCols[Len(aCols),nX] := Posicione("JCL",1,xFilial("JCL") + cCodIns,"JCL_NOME")
	   				Else
	   			   		aCols[Len(aCols),nX] := CriaVar( Alltrim(aHeader[nX,2]) )					
	   				Endif
			    ElseIf !Empty(FieldPos(aHeader[nX][2]))
					aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
				EndIf
			Next nX
			
			aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			
			dbSelectArea("TRB")
			dbSkip()
		EndDo
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JD1.                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JD1")
		dbSetOrder(1)	//-- JD1_FILIAL+JD1_NUMREQ+JD1_CODCUR+JD1_PERLET+JD1_HABILI+JD1_DISCIP
    	dbSeek(xFilial() + M->JCS_NUMREQ + M->JCS_CURSO + aFolder[nFolder][1] + aFolder[nFolder][9] + cDisciplina)
		
		If Found()
			While JD1->JD1_FILIAL == xFilial()     .And.;
				JD1->JD1_NUMREQ == M->JCS_NUMREQ .And.;
				JD1->JD1_CODCUR == M->JCS_CURSO  .And.;
				JD1->JD1_PERLET == aFolder[nFolder][1] .And.;
				JD1->JD1_HABILI == aFolder[nFolder][9] .And.;
				JD1->JD1_DISCIP == cDisciplina   .And. !Eof()
				Aadd(aCols, Array(Len(aHeader) + 1))
				
				For nX := 1 To Len(aHeader)
					If aHeader[nX][10] <> "V"
						aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
					Else
						aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
					EndIf
				Next nX
				
				aCols[Len(aCols)][Len(aHeader) + 1] := .F.
				
				dbSelectArea("JD1")
				dbSkip()
			EndDo
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o aCols, caso esteja em branco.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aCols)
		Aadd(aCols, Array(Len(aHeader) + 1))
		
		For nY := 1 To Len(aHeader)
			aCols[1][nY] := Iif(Alltrim(aHeader[nY][2]) == "JD1_ITEM", "01", CriaVar(aHeader[nY][2]))
		Next nY
		
		aCols[1][Len(aHeader) + 1] := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega definicoes de objetos para calculo automatico         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aObjects, { 200, 200, .T., .T. })
	Aadd(aObjects, { 130, 130, .T., .T. })
	
	aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog principal da Grade Curricular.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgExt TITLE STR0007 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL // "Disciplinas equivalentes de outras instituicoes"
		@ 15,05 TO 85,392 LABEL "" OF oDlgExt PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Codigo e Descricao do Curso.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 025,008 SAY STR0008 SIZE  50,07 OF oDlgExt PIXEL  			// "Curso"
	@ 023,050 MSGET M->JCS_CURSO     SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
	@ 023,100 MSGET M->JCS_DCURSO    SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Codigo e Descricao da Disciplina. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 040,008 SAY STR0009 SIZE  50,07 OF oDlgExt PIXEL  			// "Disciplina"
	@ 038,050 MSGET cDisciplina      SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
	@ 038,100 MSGET cNomeDisciplina  SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carga horaria da Disciplina. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 055,008 SAY "Carga Horária"    SIZE  50,07 OF oDlgExt PIXEL  			// "Carga Horaria"
	@ 053,050 MSGET cCargaH          SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ GetDados para o usuario informar as disciplinas de outras instituicoes.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetExt := MsGetDados():New(90,5,205,390,Iif(nOpc == 4,3,nOpc),"Ac670LinEx","Ac670LinEx","+JD1_ITEM",lExclui,,,,Iif(!lJD1Item, 1,99))
	
	ACTIVATE MSDIALOG oDlgExt ON INIT EnchoiceBar(oDlgExt, { || If(Obrigatorio(aGets,aTela) .And. oGetExt:TudoOk(), (nOpcA := 1, oDlgExt:End()), nOpcA := 0) }, { || oDlgExt:End() }) CENTERED
	
	If nOpcA == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo de Trabalho.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Exclui a disciplina do TRB, caso exista
		A670TRBJD1(.T., "E", "", M->JCS_NUMREQ, M->JCS_CURSO, aFolder[nFolder][1] , aFolder[nFolder][9], cDisciplina,,,,,,,,,aCols)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Arquivo de Trabalho.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nA := 1 To Len(aCols)
			If aCols[nA][Len(aHeader) + 1] .OR. GDDeleted(nA)
				Loop
			EndIf
			
			dbSelectArea("TRB")
			RecLock("TRB", .T.)
			
			TRB->JD1_NUMREQ := M->JCS_NUMREQ
			TRB->JD1_CODCUR := M->JCS_CURSO
			TRB->JD1_PERLET := aFolder[nFolder][1]
			TRB->JD1_HABILI := aFolder[nFolder][9]
			TRB->JD1_DISCIP := cDisciplina 
			TRB->JD1_CARGA  := aCols[nA][3]
			
			For nX := 1 To Len(aHeader)
				If !Empty(FieldPos(aHeader[nX][2]))
					FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX])
				EndIf
			Next nX
			
			MsUnLock()
		Next nA
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna o aHeader e o aCols anterior.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := Aclone(aHeaderAnt)
	aCols   := Aclone(aColsAnt)
	aGets   := Aclone(aGetsAnt)
	aTela   := Aclone(aTelaAnt)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna a posicao do cursor no aCols anterior.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n := nPosAcols
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a area de trabalho anterior.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aArea)
ElseIf nOpc <> 2 .and. MsgYesNo(STR0048) //"Deseja cadastrar disciplinas Extra-curriculares?"
	//-- Inclusão de Disciplinas Extra-Curriculares
	//-- Foram cursadas anteriormente pelo ano e nao estao associadas a nenhuma disciplina atual
	//-- Sair no Histórico com notas e faltas
	//-- Fabiana Leal Pereira 05/08/06
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva a posicao do cursor no aCols anterior.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosAcols := n
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva o aHeader e o aCols.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAnt := Aclone(aHeader)
	aColsAnt   := Aclone(aCols)
	aGetsAnt   := Aclone(aGets)
	aTelaAnt   := Aclone(aTela)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o aHeader e o aCols.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := {}
	aCols   := {}
	aGets   := {}
	aTela   := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aHeader do Arquivo JD1.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aHeader)
		dbSelectArea("SX3")
		MsSeek("JD1")
		
		While !Eof() .And. SX3->X3_ARQUIVO == "JD1"  .and. alltrim(SX3->X3_CAMPO) != "JD1_FALTAS"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
				Aadd(aHeader,{ alltrim( X3Titulo() ),;
				AllTrim(SX3->X3_CAMPO),;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			EndIf
			
			SX3->( dbSkip() )
		EndDo
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols do Arquivo JD1.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo de Trabalho.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB")                                       
//	aFolder[nFolder][1] -- Perlet 
//  aFolder[nFolder][9] -- Habilitacao
     
	//-- Verifica se tem alguma disciplina externa ja cadastrada
	lTemDEx := .F.
	dbSeek(M->JCS_NUMREQ + M->JCS_CURSO + aFolder[nFolder][1] + aFolder[nFolder][9])
	While TRB->JD1_NUMREQ == M->JCS_NUMREQ .And. TRB->JD1_CODCUR == M->JCS_CURSO  .And.;
	      TRB->JD1_PERLET == aFolder[nFolder][1] .And. TRB->JD1_HABILI == aFolder[nFolder][9] .And.;
	      TRB->(!Eof()) .And. !lTemDEx
	
		If Empty(TRB->JD1_DISCIP)
			lTemDEx := .T.  //-- Achou disciplina externa no TRB
		EndIF
		
		TRB->(dbSkip())
	EndDo
		
	If lTemDEx   
		DbSelectArea("TRB")
		DbGoTop()
		dbSeek(M->JCS_NUMREQ + M->JCS_CURSO + aFolder[nFolder][1] + aFolder[nFolder][9])
	
		While TRB->JD1_NUMREQ == M->JCS_NUMREQ .And. TRB->JD1_CODCUR == M->JCS_CURSO  .And.;
			TRB->JD1_PERLET == aFolder[nFolder][1] .And. TRB->JD1_HABILI == aFolder[nFolder][9] .And.;
			!Eof()
			//-- Só incluir se for Extra Curricular - Não tem disciplina associada!
			If Empty(TRB->JD1_DISCIP)
			
				Aadd(aCols, Array(Len(aHeader) + 1))
				
				For nX := 1 To Len(aHeader)
					If !Empty(FieldPos(aHeader[nX][2]))
						aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
					EndIf
				Next nX
				
				aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			EndIf
			
			dbSelectArea("TRB")
			dbSkip()
		EndDo
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JD1.                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JD1")
		dbSetOrder(1) //-- JD1_FILIAL+JD1_NUMREQ+JD1_CODCUR+JD1_PERLET+JD1_HABILI+JD1_DISCIP
		dbSeek(xFilial() + M->JCS_NUMREQ + M->JCS_CURSO + aFolder[nFolder][1] + aFolder[nFolder][9] )
		
		If Found()
			While JD1->JD1_FILIAL == xFilial()     .And.;
				JD1->JD1_NUMREQ == M->JCS_NUMREQ .And.;
				JD1->JD1_CODCUR == M->JCS_CURSO  .And.;
				JD1->JD1_PERLET == aFolder[nFolder][1] .And.;
				JD1->JD1_HABILI == aFolder[nFolder][9] .And.;
				!Eof()
				
				If Empty(JD1->JD1_DISCIP)
				
					Aadd(aCols, Array(Len(aHeader) + 1))
					
					For nX := 1 To Len(aHeader)
						If aHeader[nX][10] <> "V"
							aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
						Else
							aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
						EndIf
					Next nX
					
					aCols[Len(aCols)][Len(aHeader) + 1] := .F.
					
				EndIf
				
				dbSelectArea("JD1")
				dbSkip()
			EndDo
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o aCols, caso esteja em branco.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aCols)
		Aadd(aCols, Array(Len(aHeader) + 1))
		
		For nY := 1 To Len(aHeader)
			aCols[1][nY] := Iif(Alltrim(aHeader[nY][2]) == "JD1_ITEM", "01", CriaVar(aHeader[nY][2]))
		Next nY
		
		aCols[1][Len(aHeader) + 1] := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega definicoes de objetos para calculo automatico         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aObjects, { 200, 200, .T., .T. })
	Aadd(aObjects, { 130, 130, .T., .T. })
	
	aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog principal da Grade Curricular.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgExt TITLE STR0049 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL //"Disciplinas Extra-Curriculares"
		@ 15,05 TO 85,392 LABEL "" OF oDlgExt PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Codigo e Descricao do Curso.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 025,008 SAY STR0008 SIZE  50,07 OF oDlgExt PIXEL  			// "Curso"
	@ 023,050 MSGET M->JCS_CURSO     SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
	@ 023,100 MSGET M->JCS_DCURSO    SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ GetDados para o usuario informar as disciplinas de outras instituicoes.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lJD1Item
		oGetExt := MsGetDados():New(90,5,205,390,Iif(nOpc == 4,3,nOpc),"Ac670LinEx","Ac670LinEx","+JD1_ITEM",lExclui)
	else
		oGetExt := MsGetDados():New(90,5,205,390,Iif(nOpc == 4,3,nOpc),"Ac670LinEx","Ac670LinEx",,lExclui)
	endif
	
	ACTIVATE MSDIALOG oDlgExt ON INIT EnchoiceBar(oDlgExt, { || If(Obrigatorio(aGets,aTela) .And. oGetExt:TudoOk(), (nOpcA := 1, oDlgExt:End()), nOpcA := 0) }, { || oDlgExt:End() }) CENTERED
	
	If nOpcA == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo de Trabalho.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//Exclui a disciplina do TRB, caso exista
		A670TRBJD1(.T., "E", "", M->JCS_NUMREQ, M->JCS_CURSO, aFolder[nFolder][1] , aFolder[nFolder][9], cDisciplina,,,,,,,,,aCols)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Arquivo de Trabalho.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nA := 1 To Len(aCols)
			If aCols[nA][Len(aHeader) + 1]
				Loop
			EndIf
			
			dbSelectArea("TRB")
			RecLock("TRB", .T.)
			
			TRB->JD1_NUMREQ := M->JCS_NUMREQ
			TRB->JD1_CODCUR := M->JCS_CURSO
			TRB->JD1_PERLET := aFolder[nFolder][1]
			TRB->JD1_HABILI := aFolder[nFolder][9]
			TRB->JD1_DISCIP := " "
			
			For nX := 1 To Len(aHeader)
				If !Empty(FieldPos(aHeader[nX][2]))
					FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX])
				EndIf
			Next nX
			
			MsUnLock()
		Next nA
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna o aHeader e o aCols anterior.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := Aclone(aHeaderAnt)
	aCols   := Aclone(aColsAnt)
	aGets   := Aclone(aGetsAnt)
	aTela   := Aclone(aTelaAnt)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna a posicao do cursor no aCols anterior.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n := nPosAcols
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a area de trabalho anterior.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aArea)           
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A disciplina nao foi dispensada.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA670_01")
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670VldPL    ³ Autor ³ Marcos Cesar     ³ Data ³ 21/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o numero de adaptacoes ultrapassa o maximo per-³±±
±±³          ³ mitido para a promocao de semestre.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670VldPL(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Serie.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³05/10/06³103072³Criado o parametro MV_ACDPMX, para dispo-±±
±±³              ³        ³106146³nibilizar a melhoria, quando o parametro³±±
±±³              ³        ³      ³estiver .T., podera em periodos anterio-³±±
±±³              ³        ³      ³res informar a disciplina como DP(002), ³±±
±±³              ³        ³      ³TUT(006) e MAT(010), e a qtde de disci- ³±±
±±³              ³        ³      ³plinas para bloqueio nao considerara mais±±
±±³              ³        ³      ³o tipo ADA, somente considerando DP.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ac670VldPL(cSerie,cHabili,cTurma)

Local aAreaAnt     := GetArea()
Local aHeaderTmp   := {}
Local aColsTmp     := {}
Local aRet         := ACScriptReq( M->JCS_NUMREQ )
Local nTpTrans     := ACScriptPs( M->JCS_NUMREQ, "FL", "JC3_F3" )
Local lRet         := .T.
Local nA           := 0
Local nB           := 0
Local nPosSituacao := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosMatric   := Ascan(aHeader, { |x| x[2] == "JCT_MATRIC" })
Local nPosNota     := Ascan(aHeader, { |x| x[2] == "JCT_MEDFIM" })
Local nPosConcei   := Ascan(aHeader, { |x| x[2] == "JCT_MEDCON" })
Local nPosDiscip   := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nTotDiscip   := 0
Local lRegAntes    := .f.
Local lAdaDepois   := .f.
Local cSitDis      := Space(TamSX3("JCT_SITUAC")[1])
Local lAC670DPMX   := ExistBlock("AC670DPMX")
Local lAcDpMx	   := GetNewPar( "MV_ACDPMX", .F. ) == .T. // Considera somente DP (002) para bloquear o aluno (JAR_DPMAX), ou seja ignora ADA (001).
Local aRetEqv  	   := { .F., "" }
Local cRA          := ""
Local aDiscip      := {}    
Local cMsgSub      := "" 
Local CR 		   := Chr(13)+Chr(10)
Local lGrvFuturo   := .F.
Local lSubTur	   := .F.	
Local aArea		   := {}
Local cSitExt      := ""
Default cSerie := &(ReadVar())

If Empty(cSerie)
	Return .T.
EndIf
                         
//Verifica se possui a update de subturmas              
dbSelectArea('JCS')
lSubTur := iif(JCS->(FieldPos("JCS_SUBTUR")) > 0, .T.,.F.)


// Antes de validar, atualiza o array aFolder simulando a troca de folders
ACAA670Chg( oFolder:nOption, oFolder:nOption )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JAR (Curso Vigente x Periodo Letivo).                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAR")
dbSetOrder(1)
If !dbSeek(xFilial() + M->JCS_CURSO + cSerie + cHabili)
	MsgInfo( "Não existe o curso, período letivo ou habilitação informados." )
	lRet := .F.
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o curso estah ativo no periodo letivo informado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := .F.
	
	JBK->( dbSetOrder( 1 ) )
	JBK->( dbSeek( Rtrim( xFilial( "JBK" ) + M->JCS_CURSO + cSerie + cHabili + cTurma ) ) )
	
	Do While JBK->( ! EoF() .and. JBK_FILIAL == xFilial( "JBK" ) .and. JBK_CODCUR == M->JCS_CURSO .and. JBK->JBK_PERLET == cSerie .And. JBK->JBK_HABILI == cHabili .and. Iif( ! Empty( cTurma ), (JBK->JBK_TURMA == cTurma), .T. ) )
		
		If !ExistBlock("AC670JBK") .or. ExecBlock("AC670JBK", .F., .F., )
			If JBK->JBK_ATIVO $ "1 "
				lRet := .T.
				Exit
	   		EndIf
	   	Else
			lRet := .T.
			Exit	   		
		EndIf
		JBK->( dbSkip() )
		
	EndDo
	
	If ! lRet
		
		If ! Empty( cTurma )                           
		 // Não existe grade curricular ativa para este periodo letivo e turma informados.
			MsgInfo( STR0016 )
		Else
			// Não existe grade curricular ativa para este periodo letivo informado.
			MsgInfo( STR0015 )
		EndIf
		
	Else
		
		// Status de períodos anteriores:
		// No mesmo curso vigente: Adaptacao;Dependencia;Dispensado;Tutoria;Matriculado;Dispensado por Competencia Adquirida
		If aRet[1] == M->JCS_CURSO
    		cSitDis := "001;002;003;006;010;011"
		// Se não for transferencia externa ou aproveitamento de curso: Adaptacao;Dependencia;Dispensado;Matriculado;Dispensado por Competencia Adquirida 
		ElseIf nTpTrans == 0 .or. ! aRet[nTpTrans] $ "002/003"
			cSitDis := "001;002;003;010;011"
		// Transferencia externa: Adaptacao;Dispensado;Dispensado por Competencia Adquirida
		Else
			cSitDis := "001;003;011"
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o numero de adaptacoes excede a quantidade maxima de disciplinas do ³
		//³ Periodo Letivo.                                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nA := 1 To Len(aFolder)
			If IIf( !Empty( M->JCS_HABILI ), aFolder[nA][9] <> M->JCS_HABILI .and. !Empty(aFolder[nA][9]) , .F. )
			    Loop 
			EndIf
			
			aHeaderTmp := aClone( aFolder[nA][4] )
			aColsTmp   := aClone( aFolder[nA][5] )
			
			For nB := 1 To Len(aColsTmp)
				 
				if existBlock('AC670GrvFut')
					aArea := getArea()
					lGrvFuturo := ExecBlock( "AC670GrvFut", .F., .F.,{aColsTmp[nB],alltrim(JBH->JBH_CODIDE),alltrim(M->JCS_CURPAD),alltrim(M->JCS_CURSO),alltrim(M->JCS_SERIE),alltrim(M->JCS_HABILI),alltrim(M->JCS_TURMA),;
										alltrim(iif(lSubTur,M->JCS_SUBTUR,'')),alltrim(JCS->JCS_NUMREQ),aRet})
					restArea(aArea)
				endif
				
				If aFolder[nA][1] < cSerie .or. lGrvFuturo 
					If lAcDpMx .And. JBH->JBH_TIPSOL != "4"	//Externo
						
						If  aColsTmp[nB][nPosSituacao] $ "004;008;009" .and. !lGrvFuturo  
							lRegAntes := .t.
							lRet := .f.
							Exit
						ElseIf !aColsTmp[nB][nPosSituacao] $ "001;002;003;006;010;011" .and. aColsTmp[nB][nPosNota] == 0 .and. Empty(aColsTmp[nB][nPosConcei]) .and. If( nPosMatric > 0, aColsTmp[nB][nPosMatric] == "1"  , .T. ) .and. !lGrvFuturo
							lRegAntes := .t.
							lRet := .f.
							Exit
						ElseIf aColsTmp[nB][nPosSituacao] == '010' 
							// permite situdis = 010 para periodos anteriores, qdo aluno já cursou disciplina
							JBH->( dbSetOrder( 1 ) )
							JBH->( MsSeek( xFilial( "JBH" ) + JCS->JCS_NUMREQ ) )
	
							If JBH->JBH_TIPSOL == "2"	// Aluno
								cRA  := PadR( JBH->JBH_CODIDE, TamSX3( "JA2_NUMRA" )[1] )
								// verifica se cursou disciplina equivalente							
								aRetEqv := AC670VerEqv(cRA, M->JCS_CURSO, , , aColsTmp[nB][nPosDiscip])
	
							
								JC7->(DBSetOrder(3)) //JC7_FILIAL, JC7_NUMRA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, R_E_C_N_O_, D_E_L_E_T_
                            	If JC7->(!DBseek(xFilial("JC7") + cRa + aColsTmp[nB][nPosDiscip] )) .and. !aRetEqv[1]
							   		aAdd(aDiscip, { aColsTmp[nB][nPosDiscip] })
								EndIf
							Endif
						EndIf
					
						nTotDiscip := nTotDiscip + if(( aColsTmp[nB][nPosSituacao] == "002" .or. aColsTmp[nB][nPosSituacao] == "006" ) .and. Empty(aColsTmp[nB][nPosConcei]), 1, 0)
					Else
					
						if existBlock('AC670Ext')
							aArea := getArea()
							cSitExt := ExecBlock( "AC670Ext", .F., .F.,{aColsTmp[nB],alltrim(JBH->JBH_CODIDE),alltrim(M->JCS_CURPAD),alltrim(M->JCS_CURSO),alltrim(M->JCS_SERIE),alltrim(M->JCS_HABILI),alltrim(M->JCS_TURMA),;
										alltrim(iif(lSubTur,M->JCS_SUBTUR,'')),alltrim(JCS->JCS_NUMREQ),aRet})
							restArea(aArea)
						endif
					
						If !aColsTmp[nB][nPosSituacao] $ Iif(Empty(cSitExt),"001;003;011",cSitExt) .and. If( nPosMatric > 0, aColsTmp[nB][nPosMatric] == "1"  , .T. )  .and. !lGrvFuturo
							lRegAntes := .t.
							lRet := .f.
							Exit
						EndIf
					
						nTotDiscip := nTotDiscip + if(aColsTmp[nB][nPosSituacao] == "001" .and. aColsTmp[nB][nPosNota] == 0 .and. Empty(aColsTmp[nB][nPosConcei]), 1, 0)

					EndIf
					
				Else
					If ( aColsTmp[nB][nPosSituacao] $ "004;008;009" ) .or. ( ! aColsTmp[nB][nPosSituacao] $ "010;003;011" .and. aColsTmp[nB][nPosNota] == 0 .and. Empty(aColsTmp[nB][nPosConcei]) .and. If( nPosMatric > 0, aColsTmp[nB][nPosMatric] == "1"  , .T. )  )
						lAdaDepois := .t.
						lRet := .f.
						Exit
					EndIf
				Endif
			Next nB
			
			If !lRet
				Exit
			EndIf
			
		Next nA
		
		If Len(aDiscip) > 0
			cMsgSub := STR0054 + CR		//" As disciplinas abaixo não estão na alocação do aluno e não existe Equivalências cadastradas.  "
			For nA := 1 to Len(aDiscip)
				If !(STR0054 + aDiscip[nA,1] ) $ cMsgSub
					cMsgSub+= STR0055 + aDiscip[nA,1] + CR //"	- DISCIPlina: 
		        EndIf
			Next nA
			MsgAlert(cMsgSub)
			Return .F.
		Endif
	
		If lRegAntes
			If JBH->JBH_TIPSOL == "4"	//Externo
				MsgStop(STR0058) // "Nas séries anteriores a que o externo sera matriculado nao podem existir disciplinas com situação diferente de Adaptação e Dispensada."
			Else
				MsgStop(STR0020) // "Nas séries anteriores a que o aluno sera matriculado nao podem existir disciplinas com situação diferente de Adaptação e Dispensada."			
			EndIf
		EndIf
		
		If lAdaDepois
			MsgStop(STR0021) // "Nas séries iguais ou posteriores a que o aluno sera matriculado nao podem existir disciplinas com situção diferente de Regular e Dispensada."
		EndIf
		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adicionado PE onde eh possivel alterar o numero de adaptacoes/dependencias³
		//³que o aluno pode ter.                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If nTotDiscip > (Iif(lAC670DPMX, ExecBlock("AC670DPMX",.F.,.F.,{M->JCS_CURSO, cSerie, cHabili, JAR->JAR_DPMAX, nTotDiscip, aFolder} ), JAR->JAR_DPMAX))		
			If lAcDpMx
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O total de dependencias excede o limite maximo de disciplinas para ser promo-   ³
			//³ vido no semestre.                                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA670_03")
				IF getnewpar('MV_ACBLQAN',.F.) // SE FOR .T. BLOQUEIA SUA GRAVACAO
					lRet := .F.
				ENDIF
			Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O total de adaptacoes excede o limite maximo de disciplinas para ser promovido  ³
			//³ no semestre.                                                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA670_02")
				IF getnewpar('MV_ACBLQAN',.F.) // SE FOR .T. BLOQUEIA SUA GRAVACAO
					lRet := .F.
				ENDIF
			EndIf
		EndIf
		
	EndIf
	
EndIf

RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acaa670Trc    ³ Autor ³ Marcos Cesar     ³ Data ³ 09/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a troca do Curso Vigente.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670VldPL(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Serie.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acaa670Trc(cAlias, nReg, nOpcx)
Local oDlgTroca,oGroup,oSay1,oSay2,oCursoOri,oCursoDest,oBtnCancel,oBtnOk
Local cCursoOri  := JCS->JCS_CURSO + " - " + Posicione("JAH",1,xFilial("JAH") + JCS->JCS_CURSO,"JAH_DESC")+" - "+Alltrim(Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC"))+" ("+Tabela("F5",JAH->JAH_TURNO,.F.)+")"
Local cCursoDest
Local nOpc       := 0
Local lRegGra	 := .F.
Local aCombo := {}
Local cQuery	:= ""
Local cTrocouCur := ""                  
Local nPosCur 	:= 0
Local aScriptReq := ACScriptRet(JCS->JCS_NUMREQ)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a regra para analise da grade foi informada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBH->( dbSetOrder(1) )
if JBH->( dbSeek( xFilial("JBH")+JCS->JCS_NUMREQ ) )
	if JBH->JBH_STATUS$"1256"
		Help(" ",1,"ACAA670B") //"Bloqueado a edição por status do requerimento
		Return .F.
	endif
Else
	Help(" ",1,"ACAA670C") //"Bloqueado a edição nao encontrado o requerimento
	Return .F.
EndIf

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona cursos que possuem grades ativas, dentro da³
//³data do sistema ou superior                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cQuery := "SELECT DISTINCT JAH_CODIGO, JAH_DESC, JAH_UNIDAD, JAH_TURNO "
cQuery += " FROM " + RetSQLName("JAH") + " JAH, " + RetSQLName("JAR") + " JAR, " + RetSQLName("JBK") + " JBK "
cQuery += " WHERE JAH_FILIAL = '" + xFilial("JAH") + "' AND JAR_FILIAL = '" + xFilial("JAR") + "' AND JBK_FILIAL = '" + xFilial("JBK") + "' "
cQuery += " AND JAH_CODIGO = JAR_CODCUR "
cQuery += " AND JBK_CODCUR = JAR_CODCUR "
cQuery += " AND JBK_PERLET = JAR_PERLET "
cQuery += " AND JBK_HABILI = JAR_HABILI "
cQuery += " AND JAH_STATUS = '1' "
If !ExistBlock("AC670JBK") .or. ExecBlock("AC670JBK", .F., .F., )
	cQuery += " AND JBK_ATIVO  = '1' "
EndIf
cQuery += " AND JAH_CURSO  = '" + JCS->JCS_CURPAD + "' "
cQuery += " AND JAH_VERSAO = '" + JCS->JCS_VERSAO + "' "
cQuery += " AND ('" + dtos(dDatabase) + "' BETWEEN JAR_DATA1 AND JAR_DATA2 OR JAR_DATA1 >= '" + dtos(dDatabase) + "') "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "                                                       
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " AND JBK.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJAH", .F., .F. )

while QRYJAH->( !eof() )
	aAdd( aCombo, QRYJAH->JAH_CODIGO+" - "+Alltrim(QRYJAH->JAH_DESC)+" - "+Alltrim(Posicione("JA3",1,xFilial("JA3")+QRYJAH->JAH_UNIDAD,"JA3_DESLOC"))+" ("+Tabela("F5",QRYJAH->JAH_TURNO,.F.)+")" )
	QRYJAH->( dbSkip() )
end
QRYJAH->( dbCloseArea() )

dbSelectArea("JAH")

if empty( aCombo )
	aAdd( aCombo, "" )
endif

JBF->( dbSetOrder( 1 ) )
JBF->( dbSeek( xFilial( "JBF" ) + JBH->JBH_TIPO + JBH->JBH_VERSAO ) )

lRegGra := ! Empty( JBF->JBF_REGGRA )

oDlgTroca := MSDIALOG():Create()
oDlgTroca:cName := "oDlgTroca"
oDlgTroca:cCaption := STR0013	//"Trocar curso"
oDlgTroca:nLeft := 0
oDlgTroca:nTop := 0
oDlgTroca:nWidth := 607
oDlgTroca:nHeight := 151
oDlgTroca:lShowHint := .F.
oDlgTroca:lCentered := .T.

oGroup := TGROUP():Create(oDlgTroca)
oGroup:cName := "oGroup"
oGroup:nLeft := 8
oGroup:nTop := 7
oGroup:nWidth := 585
oGroup:nHeight := 78
oGroup:lShowHint := .F.
oGroup:lReadOnly := .F.
oGroup:Align := 0
oGroup:lVisibleControl := .T.

oSay1 := TSAY():Create(oDlgTroca)
oSay1:cName := "oSay1"
oSay1:cCaption := STR0029	//"Curso origem:"
oSay1:nLeft := 19
oSay1:nTop := 19
oSay1:nWidth := 80
oSay1:nHeight := 17
oSay1:lShowHint := .F.
oSay1:lReadOnly := .F.
oSay1:Align := 0
oSay1:lVisibleControl := .T.
oSay1:lWordWrap := .F.
oSay1:lTransparent := .F.

oSay2 := TSAY():Create(oDlgTroca)
oSay2:cName := "oSay2"
oSay2:cCaption := STR0030	//"Curso destino:"
oSay2:nLeft := 19
oSay2:nTop := 54
oSay2:nWidth := 80
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oCursoDest := TCOMBOBOX():Create(oDlgTroca)
oCursoDest:cName := "oCursoDest"
oCursoDest:nLeft := 91
oCursoDest:nTop := 53
oCursoDest:nWidth := 492
oCursoDest:nHeight := 21
oCursoDest:lShowHint := .F.
oCursoDest:lReadOnly := .F.
oCursoDest:Align := 0
oCursoDest:cVariable := "cCursoDest"
oCursoDest:aItems := aCombo
oCursoDest:bSetGet := {|u| If(PCount()>0,cCursoDest:=u,cCursoDest) }
oCursoDest:lVisibleControl := .T.
oCursoDest:nAt := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Requerimento de Aproveitamento de Estudos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Verifica se foi indicado o codigo do Requerimento de Aproveitamento de Estudos no parametro MV_ACRQAPE
//Se tiver indicado o requerimento no parametro, nao permite o usuario trocar o curso vigente pra fazer a Analise de Grade
if JBH->JBH_TIPO $ GetNewPar("MV_ACRQAPE", "")
	nPosCur := Ascan(aCombo, aScriptReq[1])
	if nPosCur > 0
		oCursoDest:nAt := nPosCur
		oCursoDest:bWhen := { || .F. }
	endif
endif

oBtnOk := SBUTTON():Create(oDlgTroca)
oBtnOk:cName := "oBtnOk"
oBtnOk:nLeft := 477
oBtnOk:nTop := 93
oBtnOk:nWidth := 52
oBtnOk:nHeight := 22
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:lVisibleControl := .T.
oBtnOk:nType := 1
oBtnOk:bAction := {|| if( !Empty( cCursoDest ) .and. ( !lRegGra .or. Eval( &( "{ || " + JBF->JBF_REGGRA + " }" ) ) ), ( nOpc := 1, oDlgTroca:End() ), nOpc := 0 ) }

oBtnCancel := SBUTTON():Create(oDlgTroca)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:nLeft := 540
oBtnCancel:nTop := 93
oBtnCancel:nWidth := 52
oBtnCancel:nHeight := 22
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:lVisibleControl := .T.
oBtnCancel:nType := 2
oBtnCancel:bAction := {|| nOpc := 2, oDlgTroca:End() }

oCursoOri := TGET():Create(oDlgTroca)
oCursoOri:cName := "oCursoOri"
oCursoOri:cVariable := "cCursoOri"
oCursoOri:nLeft := 91
oCursoOri:nTop := 16
oCursoOri:nWidth := 492
oCursoOri:nHeight := 21
oCursoOri:lShowHint := .F.
oCursoOri:lReadOnly := .T.
oCursoOri:Align := 0
oCursoOri:lVisibleControl := .T.
oCursoOri:lPassword := .F.
oCursoOri:lHasButton := .F.
oCursoOri:bSetGet := {|u| If(PCount()>0,cCursoOri:=u,cCursoOri) }
oCursoOri:Picture := "@S58"

oDlgTroca:Activate()

If nOpc == 1
	cCursoDest := Left( cCursoDest, TamSX3("JAH_CODIGO")[1] )
	if Left( cCursoOri, TamSX3("JAH_CODIGO")[1] ) <> cCursoDest
		cTrocouCur := "S"
	else
		cTrocouCur := "N"
	endif
	Acaa670Mnt(cAlias,nReg,nOpcx,cCursoDest,cTrocouCur)
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670Nome     ³ Autor ³ Marcos Cesar     ³ Data ³ 09/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a descricao do Curso Vigente.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670Nome(ExpC1,ExpC2,ExpO1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso Vigente.                           ³±±
±±³          ³ ExpC2 : Descricao do Curso Vigente.                        ³±±
±±³          ³ ExpO1 : Objeto da Descricao do Curso Vigente.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670Nome(cCursoDest, cDescDest, oDescDest)

lRet := .T.

dbSelectArea("JAH")
dbSetOrder(1)
dbSeek(xFilial() + cCursoDest)

If     Found() .And. JAH->JAH_CURSO == JCS->JCS_CURPAD
	
	JAS->( dbSetOrder( 1 ) )
	JAS->( dbSeek( xFilial( "JAS" ) + cCursoDest ) )
	
	If ! JAS->( Found() )
		// Não existe grade curricular definida para este curso vigente.
		MsgAlert(STR0017)
		lRet := .F.
	Else
		cDescDest := Posicione("JAH",1,xFilial("JAH") + cCursoDest,"JAH_DESC")
		oDescDest:Refresh(.T.)
	EndIf
	
ElseIf Found() .And. JAH->JAH_CURSO <> JCS->JCS_CURPAD
	// Esse Curso Vigente n†o est  relacionado ao Curso Padr†o dessa an lise.
	MsgAlert(STR0014)
	
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca670Filtro ³ Autor ³ Marcos Cesar      ³ Data ³ 11/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz um filtro no F3 usado no Curso Vigente da Analise da   ³±±
±±³          ³ Grade Curricular.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca670Filtro()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca670Filtro()
Local lRet   := .F.

lRet := JAH->( JAH_CURSO == JCS_CURPAD .and. JAH_VERSAO == JCS_VERSAO .and. JAH_STATUS == '1' )

//Se curso padrao satisfez as condicoes acima, verifica entao se tem grade de aulas ativa em ao menos uma turma.
If lRet
	JBK->(dbSetOrder(3))
	lRet := JBK->(dbSeek(xFilial("JBK") + "1" + JAH->JAH_CODIGO))
endIf    
   
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca670VldVig ³ Autor ³ Fernando Gomes    ³ Data ³ 11/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz uma validacao F3 usado no Curso Vigente da Analise da  ³±±
±±³          ³ Grade Curricular.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca670VldVig()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca670VldVig()

lRet := .F.

dbSelectArea("JAH")
dbSetOrder(1)
dbSeek(xFilial() + M->JCS_CURSO)

If Found() .And. JAH->JAH_CURSO == M->JCS_CURPAD
    lRet := .T.	                                
    
    //Limpa os campos abaixo caso JCS_CURSO seja alterado
    M->JCS_SERIE := space(2)
    M->JCS_HABILI := space(6)
    M->JCS_DHABIL := space(60)
    M->JCS_TURMA := space(3)
    if FieldPos("JCS_SUBTUR") > 0 
     	M->JCS_SUBTUR := space(4)
    endif
    
ElseIf Found() .And. JAH->JAH_CURSO <> M->JCS_CURPAD
	// Esse Curso Vigente n†o est  relacionado ao Curso Padr†o dessa an lise.
	MsgAlert(STR0014)
	lRet := .F.
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca670VldPad ³ Autor ³ Fernando Gomes    ³ Data ³ 12/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz uma validacao F3 usado no Curso Padrao da Analise da   ³±±
±±³          ³ Grade Curricular.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca670VldPad()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca670VldPad()

dbSelectArea("JAH")
dbSetOrder(4)
dbSeek(xFilial()+M->JCS_CURPAD+M->JCS_VERSAO)

If Found()
    M->JCS_CURSO := JAH_CODIGO	
Else
	M->JCS_CURSO := ""
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A670DiscExt  ³ Autor ³ Marco Aurelio     ³ Data ³ 10/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se foram informadas disciplinas externas quando   ³±±
±±³          ³ dispensa.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A670DiscExt()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A670DiscExt(lDiscExt,nLoop, aDIscExt)
Local lRet     := .t.	// Conteudo de retorno
Local nInd     := 0		// Indice de laco For/Next
Local nPosSit  := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosDisc := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nPosIns  := Ascan(aHeader, { |x| x[2] == "JCT_CODINS" }) 
Local lExtDisc := GetNewPar('MV_VEREXT',.F.)

Default aDIscExt := {}

For nInd:=1 To Len(aCols)
	
	If aCols[nInd][nPosSit] == "003"   .AND. lExtDisc
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo de Trabalho para saber se foi informada alguma disciplina ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		
			TRB->( dbSetOrder(1) )
			TRB->( dbGoTop() )
			if TRB->( !dbSeek(M->JCS_NUMREQ + M->JCS_CURSO + aFolder[nLoop][1] + aFolder[nLoop][9] + aCols[nInd][nPosDisc]) )
				       
				aAdd( aDIscExt, {oFolder:aPrompts[nLoop],  aCols[nInd][nPosDisc]})      
				
			endif		
	EndIf
	
Next

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670NotEx   ³ Autor ³ Marcos Cesar      ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o campo de Nota ou Conceito pode ser preenchido³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670NotEx(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Nome do campo                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670NotEx()

Local aAreaAnt   := GetArea()
Local cCampo     := ReadVar()
Local lRet       := .F.
Local nPosConcei := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_CONCEI" })
Local nPosNota   := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_NOTA" })

If (cCampo == "M->JD1_NOTA"   .And. Empty(aCols[n][nPosConcei])) .Or.;
	(cCampo == "M->JD1_CONCEI" .And. Empty(aCols[n][nPosNota]))
	lRet := .T.
EndIf

RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670LinEx   ³ Autor ³ Marcos Cesar      ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia na GetDados das Disciplinas externas quando   ³±±
±±³          ³ houver mudanca de linha.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670LinEx()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670LinEx()

Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local nPosNota   := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_NOTA" })
Local nPosConcei := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_CONCEI" })

If !GdDeleted(n) .And. Empty(aCols[n][nPosNota]) .And. Empty(aCols[n][nPosConcei])
	MsgAlert(STR0022)  // "É obrigatório informar a Nota ou Conceito da disciplina."
	
	lRet := .F.
EndIf

RestArea(aAreaAnt)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC670WMatrºAutor  ³Rafael Rodrigues    º Data ³ 21/Jul/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³X3_WHEN do campo JCT_MATRIC. O campo estara editavel quando º±±
±±º          ³a disciplina for optativa.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Analise de Grade Curricular                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC670WMatr()
Return Posicione("JAS",2,xFilial("JAS")+M->JCS_CURSO+aFolder[oFolder:nOption,1]+GDFieldGet("JCT_DISCIP"),"JAS_TIPO") == "2"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac670Habil   ³ Autor ³ Marcos Cesar      ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia na GetDados das Disciplinas externas quando   ³±±
±±³          ³ houver mudanca de linha.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670LinEx()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa670                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac670Habil()

Local cHabili := &(ReadVar())
Local lRet    := .T.

If !Empty(M->JCS_SERIE) .And. !JAR->(dbSeek(xFilial("JAR") + M->JCS_CURSO + M->JCS_SERIE + cHabili))
	MsgAlert(STR0025)  // "Não existe essa Habilitação no Período Letivo informado."
	
	lRet := .F.
	
ElseIf !Empty(M->JCS_TURMA) .And. !JBK->(dbSeek(xFilial("JBK") + M->JCS_CURSO + M->JCS_SERIE + cHabili + M->JCS_TURMA))
	MsgAlert(STR0026)  // "Não existe essa Habilitação na Turma informada."
	
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Flavia Monzano      º Data ³ 30/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que adiciona a nova situacao da disciplina		  º±±
±±º			 | "Dispensado por Competencia Adquirida" no 				  º±±
±±º			 | dicionario de dados.                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA060                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local aArea := getArea()
Local i := 0
Local aAux := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Consulta F3 na SX1                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CRIA CONSULTA SXB JBN - CLONE DA JBF                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
dbSelectArea("SXB")
dbSetOrder(1)           

IF SXB->( !dbSeek( "JDK001" ) )
	SXB->( dbSeek( "JDK" ) )
	While SXB->( !Eof() .and. Alltrim(XB_ALIAS) == "JDK" )

			nRecno := SXB->( Recno() )
			
			aAux := {}
			for i := 1 to SXB->( FCount() )
				aAdd( aAux, SXB->( FieldGet(i) ) )
			next i
									
			RecLock( "SXB", .T. )
			for i := 1 to SXB->( FCount() )
				if Alltrim( SXB->( FieldName(i) ) ) == "XB_ALIAS"
					SXB->XB_ALIAS	:= "JDK001"
				else
					SXB->( FieldPut(i, aAux[i]) )
				endif
			next i
			SXB->( MsUnlock() )
		    
			SXB->( dbGoTo( nRecno ) )
			
		SXB->( dbSkip() )
	End
	SXB->( RecLock("SXB", .T.) )
	SXB->XB_ALIAS   := "JDK001"
	SXB->XB_TIPO    := "6"
	SXB->XB_SEQ     := "01"
	SXB->XB_COLUNA  := "  "  
	SXB->XB_CONTEM  := 'Posicione("JAR",1,xFilial("JAR")+M->JCS_CURSO+M->JCS_SERIE+JDK->JDK_CODIGO,"JAR_CODCUR")==M->JCS_CURSO'
	SXB->( MsUnlock() )
Endif

// deleta o retorno da descricao da consulta padrao JDK
SXB->( dbSetOrder(1) )
if SXB->( dbSeek("JDK001502") ) .and. alltrim(SXB->XB_CONTEM) == "JDK->JDK_DESC"
    RecLock("SXB",.F.)
    	SXB->(dbDelete())
	SXB->(msUnlock())
endif

SX5->( dbSetOrder(1) )
if SX5->( !dbseek( xFilial("SX5") + "F3" +  "011" ) )
	RecLock( "SX5", .T. )
   	SX5->X5_FILIAL := xFilial("SX5")        
	SX5->X5_TABELA := "F3"
	SX5->X5_CHAVE := "011"    
	SX5->X5_DESCRI := "DISPENSADO POR COMPETENCIA ADQUIRIDA"                       	
	SX5->X5_DESCSPA := "EXIMIDO POR CONOCIMIENTO ADQUIRIDO"                       		
	SX5->X5_DESCENG := "STUDENT HOLDING EXTRA CREDITS"                       		   	
	MsUnlock()                	 
endif

SX3->( dbSetOrder(2) )
If SX3->( dbSeek("JCS_VERSAO") ) .and. SX3->X3_RESERV != "€€"
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "€€"
	SX3->( MsUnLock() )
Endif


If SX3->( dbSeek("JCS_HABILI") ) .and. Alltrim(SX3->X3_F3) != 'JDK001'
	RecLock("SX3", .F.)
	SX3->X3_F3 := 'JDK001'	
	SX3->( MsUnLock() )
Endif

If SX3->( dbSeek("JCS_DCURPA") ) .and. Alltrim(SX3->X3_RELACAO) != 'Posicione("JAF",1,xFilial("JAF")+JCS->JCS_CURPAD+Alltrim(JCS->JCS_VERSAO),"JAF_DESC")'
	RecLock("SX3", .F.)
	SX3->X3_RELACAO := 'Posicione("JAF",1,xFilial("JAF")+JCS->JCS_CURPAD+Alltrim(JCS->JCS_VERSAO),"JAF_DESC")'
	SX3->X3_INIBRW  := 'Posicione("JAF",1,xFilial("JAF")+JCS->(JCS_CURPAD+trim(JCS_VERSAO)),"JAF_DESC")'
	SX3->( MsUnLock() )
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o campo JCT_MEDFIM de Visual para  Alteravel para          ³
//³permitir que seja lancada nota com qualquer situacao da disciplina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( dbSeek("JCT_MEDFIM") ) .and. Alltrim(SX3->X3_VISUAL) != 'A'
	RecLock("SX3", .F.)
	SX3->X3_VISUAL := 'A'	
	SX3->( MsUnLock() )
Endif

If SX3->( dbSeek("JCS_SERIE") ) .and. Alltrim(SX3->X3_VALID) <> 'ExistCpo("JAR",M->JCS_CURSO+M->JCS_SERIE) .And. AC670CUR(M->JCS_SERIE)'
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'ExistCpo("JAR",M->JCS_CURSO+M->JCS_SERIE) .And. AC670CUR(M->JCS_SERIE)'
	SX3->( MsUnLock() )
Endif

If SX3->( dbSeek("JCS_TURMA") ) .and. ! ( Alltrim(SX3->X3_VALID) == 'If(!Empty(M->JCS_TURMA),ACTemTur(M->JCS_CURSO, M->JCS_SERIE, JCS_HABILI,M->JCS_TURMA,M->JCS_NUMREQ,,.F.,.T.),.T.)' )
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'If(!Empty(M->JCS_TURMA),ACTemTur(M->JCS_CURSO, M->JCS_SERIE, JCS_HABILI,M->JCS_TURMA,M->JCS_NUMREQ,,.F.,.T.),.T.)'//Anterior:If(!Empty(M->JCS_TURMA),ExistCpo("JBK",M->JCS_CURSO+M->JCS_SERIE+M->JCS_TURMA,1),.T.)
	SX3->( MsUnLock() )
Endif


SXB->( dbSetOrder(1) )
If SXB->( !dbSeek( "J79" ) )
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "DB"
	SXB->XB_DESCRI	:= "Cursos Padrao"
	SXB->XB_DESCSPA	:= "Cursos Padrao"
	SXB->XB_DESCENG	:= "Cursos Padrao"
	SXB->XB_CONTEM	:= "JAF"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Curso"
	SXB->XB_DESCSPA	:= "Curso"
	SXB->XB_DESCENG	:= "Curso"
	SXB->XB_CONTEM	:= ""
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= ""
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Curso"
	SXB->XB_DESCSPA	:= "Curso"
	SXB->XB_DESCENG	:= "Curso"
	SXB->XB_CONTEM	:= "JAF_COD"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Versao"
	SXB->XB_DESCSPA	:= "Versao"
	SXB->XB_DESCENG	:= "Versao"
	SXB->XB_CONTEM	:= "JAF_VERSAO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "03"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= "JAF_DESC"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= "JAF_DESC"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Curso"
	SXB->XB_DESCSPA	:= "Curso"
	SXB->XB_DESCENG	:= "Curso"
	SXB->XB_CONTEM	:= "JAF_COD"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "03"
	SXB->XB_DESCRI	:= "Versao"
	SXB->XB_DESCSPA	:= "Versao"
	SXB->XB_DESCENG	:= "Versao"
	SXB->XB_CONTEM	:= "JAF_VERSAO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= ""
	SXB->XB_DESCSPA	:= ""
	SXB->XB_DESCENG	:= ""
	SXB->XB_CONTEM	:= "JAF->JAF_COD"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= ""
	SXB->XB_DESCSPA	:= ""
	SXB->XB_DESCENG	:= ""
	SXB->XB_CONTEM	:= "JAF->JAF_VERSAO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= ""
	SXB->XB_DESCSPA	:= ""
	SXB->XB_DESCENG	:= ""
	SXB->XB_CONTEM	:= "JAF->JAF_DESC"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J79"
	SXB->XB_TIPO	:= "8"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= ""
	SXB->XB_DESCSPA	:= ""
	SXB->XB_DESCENG	:= ""
	SXB->XB_CONTEM	:= "ACA210SXB()"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
				
Endif              

SXB->( dbSetOrder(1))
IF !(SXB->( dbSeek("JCL001") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Instituicoes"
		SXB->XB_DESCSPA := "Instituciones"
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JCL"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo Instituicao"
		SXB->XB_DESCSPA := "Codigo Institucion"
		SXB->XB_DESCENG	:= ""
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Nome da instituicao"
		SXB->XB_DESCSPA := "Nombre Institucion"
		SXB->XB_DESCENG	:= ""
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Codigo"
		SXB->XB_DESCSPA := "Codigo"
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JCL->JCL_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Nome"
		SXB->XB_DESCSPA := "Nombre"
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JCL->JCL_NOME"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_COLUNA 	:= "01"
		SXB->XB_DESCRI	:= "Codigo"
		SXB->XB_DESCSPA := "Codigo"
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JCL->JCL_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_COLUNA 	:= "02"
		SXB->XB_DESCRI	:= "Nome"
		SXB->XB_DESCSPA := "Nombre"
		SXB->XB_CONTEM	:= "JCL->JCL_NOME"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "JCL->JCL_CODIGO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "JCL001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= "JCL->JCL_NOME"
		MsUnlock()
	End Transaction
EndIf

SX7->(DbSetOrder(1)) 
If SX7->( dbSeek("JCT_SITUAC"+"002") ) .and. Alltrim(SX7->X7_CONDIC) <> '!M->JCT_SITUAC$"003/010"'   
	RecLock("SX7", .F.)
	SX7->X7_CONDIC:= '!M->JCT_SITUAC$"003/010"'
	SX7->( MsUnLock() )		
EndIf  
       
SX7->(dbSetOrder(1))
If !(SX7->( dbSeek("JD1_CODINS") ) )
	RecLock("SX7", .T.)
	SX7->X7_CAMPO    := 'JD1_CODINS'
	SX7->X7_SEQUENCE := '001'
	SX7->X7_REGRA	 := 'JCL->JCL_NOME'
	SX7->X7_CDOMIN	 :=  'JD1_NOMINS'
	SX7->X7_TIPO	 := 'P'
	SX7->X7_SEEK	 := 'S'
	SX7->X7_ALIAS 	 := 'JCL'
	SX7->X7_ORDEM	 := 1
	SX7->X7_CHAVE	 := 'xFilial("JCL")+M->JD1_CODINS'
	SX7->X7_CONDIC	 := ''
	SX7->X7_PROPRI	 := 'S'
	MsUnlock()

Endif

SX6->(dbSetOrder(1))
if SX6->(!dbSeek(xFilial("SX6") + "MV_VEREXT"))
	RecLock("SX6", .T.)
	SX6->X6_FIL		:= xFilial("SX6")
	SX6->X6_VAR		:= "MV_VEREXT"
	SX6->X6_TIPO	:= "L"	
	SX6->X6_DESCRIC	:= "Indica se há a obrigatoriedade de informar "
	SX6->X6_DESC1	:= "a disciplina externa em uma dispensa "
	SX6->X6_DESC2	:= "no aproveitamento de estudos. "
	SX6->X6_CONTEUD	:= ".F."
	SX6->X6_PROPRI	:= "S"
	SX6->X6_PYME	:= "S"	
	SX6->(MsUnLock())
EndIf
                    

//Criacao do parametro MV_ACRQAPE
//Esse parametro foi criado para que seja informado o codigo do requerimento de Aproveitamento de Estudos, com o objetivo
//de nao permitir que o usuario altere o curso vigente do aluno na Analise de Grade Curricular
SX6->(dbSetOrder(1))
if SX6->(!dbSeek(xFilial("SX6") + "MV_ACRQAPE"))
	RecLock("SX6", .T.)
	SX6->X6_FIL		:= xFilial("SX6")
	SX6->X6_VAR		:= "MV_ACRQAPE"
	SX6->X6_TIPO	:= "C"	
	SX6->X6_DESCRIC	:= "Identifica o código do requerimento de Aproveitam."
	SX6->X6_DESC1	:= "de Estudos. Se tiver mais de 1, separar os codigos"
	SX6->X6_DESC2	:= "com ;"
	SX6->X6_CONTEUD	:= ""
	SX6->X6_PROPRI	:= "S"
	SX6->X6_PYME	:= "S"	
	SX6->(MsUnLock())
EndIf

restArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC670VMatrºAutor  ³Ivan Morelatto Tore º Data ³  10/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida alteracao do campo JCT_MATRIC. Nao eh permitido      º±±
±±º          ³alterar para nao quando a situacao for dispensado.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC670VMatr()
Local lRet := .T.

If &( ReadVar() ) == "2" .and. GDFieldGet("JCT_SITUAC") $ "003|011"
	Aviso( STR0031, STR0032, {"Ok"}) // "Problema"###"A situação de matrícula não deve estar como não quando a disciplina está dispensada. Cancele a dispensa da disciplina ou altere a situacao de matricula."
	lRet := .F.
Endif

Return lRet

      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC670EqvEsp ºAutor  ³ Gustavo Henrique º Data ³  08/07/05  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Chamada da funcao de cadastro das equivalencias especiais  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC670EqvEsp( nOpc )

local aAreaJBH := JBH->( GetArea() )
                                                 
JBH->( dbSetOrder( 1 ) )
JBH->( dbSeek( xFilial("JBH") + M->JCS_NUMREQ ) )

if JBH->JBH_TIPSOL # '2'
	// Problema ### O código de identificação deste solicitante não corresponde a um número de RA. 
	// Cadastrar as equivalências especiais para o aluno na opção Atualizações\Secretaria\Movimentação de Alunos após deferir este requerimento.
	Aviso( STR0031, STR0035 + Chr(13) + STR0036, { "Ok" } )
else
	ACEquivEsp( nOpc, .T. )
endif                       
                                   
RestArea( aAreaJBH )

Return .T.    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC670VerEqv ºAutor  ³Alberto Devicienteº Data ³  03/04/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se possui equivalencia de disciplinas             º±±
±±ºDescricao ³        com o curso de destino.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC670VerEqv(cRA, cCodCurDest, cPerLet, cHabili, cCodDis)
Local aAreaAnt 		:= GetArea()
Local aAreaJC7		:= JC7->( GetArea() )
Local lRet 			:= .F.
Local cCurPadDest 	:= ""
Local cVersaoDest 	:= ""
Local cQuery 		:= ""
Local lAchou		:= .F.
Local nCont			:= 0
Local nMedFim		:= 0
Local nMedFinal		:= 0
Local cMedConc		:= ""
Local lAchouDisc	:= .F.
Local aRetorno		:= { .F., "", 0, "", 0, "" }
//::::::Estrutura do Array aRetorno:
//aRetorno[1] Retorna .T. se encontrou alguma disciplina equivalente
//aRetorno[2] Retorna o codigo da disciplina equivalente
//aRetorno[3] Retorna a media final que o aluno obteve na disciplina
//aRetorno[4] Retorna a media conceito
//aRetorno[5] Retorna o tipo de equivalencia encontrada
//aRetorno[6] Retorna o situac de equivalencia encontrada

JAH->( dbSetOrder(1) ) //ORDEM: JAH_FILIAL+JAH_CODIGO
JC7->( dbSetOrder(3) ) //ORDEM: JC7_FILIAL, JC7_NUMRA, JC7_DISCIP
JAH->( dbSeek( xFilial("JAH")+cCodCurDest ) )
cCurPadDest := JAH->JAH_CURSO  //Curso padrao Destino
cVersaoDest := JAH->JAH_VERSAO //Versao do curso padrao Destino

//Query retorna as equivalencias existentes para disciplina do curso de destino
cQuery := "SELECT JC8_DISC1 DISC1, "
cQuery += "	JC8_DISC2 	DISC2, "
cQuery += "	JC8_CURSO  	CURSO, "
cQuery += "	JC8_VERSAO 	VERSAO, "
cQuery += " JC8_TIPO   	TIPO, "
cQuery += " JC8_DATA1 	DATA1, "
cQuery += "	JC8_DATA2 	DATA2 "
If JC8->(FieldPos("JC8_CUREQV")) > 0
	cQuery += ",	JC8_CUREQV 	CUREQV "
Else                                    
	cQuery += ",'      '	CUREQV "
EndIf	
cQuery += " FROM " + RetSqlName("JC8")
cQuery += " WHERE 	JC8_FILIAL = '"+xFilial("JC8")+"' AND D_E_L_E_T_ = ' ' "
cQuery += "	  AND	(JC8_DISC1 = '" + cCodDis + "' OR JC8_DISC2 = '" + cCodDis + "') "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYEQV", .F., .F. )

//Query retorna todas as disciplinas vinculadas ao aluno no curso de origem
cQuery := "SELECT DISTINCT JC7_DISCIP DISCIP, JC7_MEDFIM MEDFIM "
cQuery += " FROM " + RetSqlName("JC7")
cQuery += " WHERE 	JC7_FILIAL = '"+xFilial("JC7")+"' AND D_E_L_E_T_ = ' ' "
cQuery += "   AND	JC7_NUMRA  = '" + cRA + "' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYJC7", .F., .F. )

DbSelectArea("QRYEQV")

While QRYEQV->( !eof() ) .And. aRetorno[6] <> "2"
	//verifica se aluno ja cursou a disciplina, independente do periodo e curso
	IF EMPTY(ALLTRIM(QRYEQV->CURSO)) .AND. EMPTY(ALLTRIM(QRYEQV->VERSAO))
		if JC7->( dbSeek( xFilial("JC7")+cRA+QRYEQV->DISC1 ) ) .and.	QRYEQV->DISC2 == cCodDis
			lAchou 		:= .T.
			aRetorno[2] := QRYEQV->DISC1
			aRetorno[6] := Iif(JC7->JC7_SITUAC == "2", "2", "")
		elseif JC7->( dbSeek( xFilial("JC7")+cRA+QRYEQV->DISC2 ) ) .and. QRYEQV->DISC1 == cCodDis
			lAchou := .T.
			aRetorno[2] := QRYEQV->DISC2
			aRetorno[6] := Iif(JC7->JC7_SITUAC == "2", "2", "")
		else
			lAchou := .F.
			aRetorno[2] := cCodDis
			aRetorno[6] := Iif(JC7->JC7_SITUAC == "2", "2", "")
		endif
	ELSE
		//verifica se aluno ja cursou a disciplina, independente do periodo mas de acordo com o curso equivalente
		if JC7->( dbSeek( xFilial("JC7")+cRA+QRYEQV->DISC1 ) ) .and.;
			QRYEQV->DISC2 == cCodDis .and. QRYEQV->VERSAO == cVersaoDest .and. (cCurPadDest == QRYEQV->CUREQV .or. QRYEQV->CUREQV == Space( TamSX3( "JC8_CURSO" )[1] ))
			lAchou 		:= .T.
			aRetorno[2] := QRYEQV->DISC1
			aRetorno[6] := Iif(JC7->JC7_SITUAC == "2", "2", "")			
		elseif JC7->( dbSeek( xFilial("JC7")+cRA+QRYEQV->DISC2 ) ) .and.;
			QRYEQV->DISC1 == cCodDis .and. QRYEQV->VERSAO == cVersaoDest .and. (cCurPadDest == QRYEQV->CURSO .or. QRYEQV->CURSO == Space( TamSX3( "JC8_CURSO" )[1] ))
			lAchou := .T.
			aRetorno[2] := QRYEQV->DISC2
			aRetorno[6] := Iif(JC7->JC7_SITUAC == "2", "2", "")			
		else
			lAchou := .F.
			aRetorno[2] := cCodDis
			aRetorno[6] := Iif(JC7->JC7_SITUAC == "2", "2", "")			
		endif
	ENDIF	
	if lAchou //Se achou a disciplina equivalente na grade de aulas do curso de origem relacionada com o curso de destino
		
		//Verifica se esta dentro da data de vigencia da equivalencia
		if dDataBase < stod(QRYEQV->DATA1) .or. dDataBase > stod(QRYEQV->DATA2)
			QRYEQV->( dbSkip() )
			Loop
		endif
		
		if QRYEQV->TIPO == "1" //Discip. 1 igual a Discip. 2
			aRetorno[5] := 1 //Para indicar o tipo de equivalencia encontrada
			lRet := .T.
			if aRetorno[6] == "2" //2=Aprovado
				Exit
			endif
		elseif QRYEQV->TIPO == "2" //Discip. 1 equivalente Discip. 2
			if QRYEQV->DISC2 == cCodDis
				aRetorno[5] := 2 //Para indicar o tipo de equivalencia encontrada
				lRet := .T.
				if aRetorno[6] == "2" //2=Aprovado
					Exit
				endif
			else
				aRetorno[5] := 0 //Para indicar o tipo de equivalencia encontrada
				lRet := .F.
			endif
		elseif QRYEQV->TIPO == "3" //Soma Discip. 1 equivalente Discip. 2
			if QRYEQV->DISC2 == cCodDis
				aRetorno[5] := 3 //Para indicar o tipo de equivalencia encontrada
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se as disciplinas que somam a equivalencia da disciplina do curso de      ³
				//³destino foram cursadas ou estao sendo cursadas pelo aluno no curso de origem       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("QRYJC7")
				QRYJC7->( dbGoTop() )
				
				while QRYJC7->( !eof() )
					if QRYJC7->DISCIP == QRYEQV->DISC1
						nMedFim += QRYJC7->MEDFIM
						nCont++
						lRet := .T.
						lAchouDisc := .T.
						Exit
					else
						lRet := .F.
						lAchouDisc := .F.
					endif
					QRYJC7->( dbSkip() )
				end
				
				nMedFinal 	:= nMedFim/nCont //Calcula a media de acordo com a quantidade de disciplinas que somam a equivalencia
				aRetorno[3] := nMedFinal
				
				if lAchouDisc //Se encontrou a disciplina equivalennte ja cursada pelo aluno, verifica se ira calcular o conceito
					
					//Trata a Equivalencia de conceito se o curso de destino estiver configurado como nota de conceito
					JAF->( dbSetOrder(1) )//ORDEM: JAF_FILIAL+JAF_COD+JAF_VERSAO
					JAF->( dbSeek( xFilial("JAF")+cCurPadDest+cVersaoDest ) )
					if JAF->JAF_CRIAVA == "2" //2=Conceito
						
						JDF->( dbSetOrder(1) )//ORDEM: JDF_FILIAL+JDF_CODIGO+JDF_CONCEI
						JDF->( dbSeek( xFilial("JDF")+JAF->JAF_EQVCON ) )
						while JDF->( !eof() ) .and. xFilial("JDF")+JDF->JDF_EQVCON == JDF->JDF_FILIAL+JDF->JDF_CODIGO
							if nMedFinal >= JDF->JDF_NOTINI .and. nMedFinal <= JDF->JDF_NOTFIN
								cMedConc :=	JDF->JDF_CONCEI
							endif
							JDF->( dbSkip() )
						end
						aRetorno[4] := cMedConc
					endif
					
				endif
				
			endif
			
		endif
		
	endif
	
	QRYEQV->( dbSkip() )
	
End

QRYEQV->( dbCloseArea() )
QRYJC7->( dbCloseArea() )

aRetorno[1] := lRet

JC7->( RestArea( aAreaJC7 ) )

RestArea(aAreaAnt)

Return aRetorno                                                                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC670Cur    ºAutor  ³Eduardo de Souza  º Data ³17/Ago/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³A partir do periodo letivo informado, verifica se existe graº±±
±±º          ³de ativa para que a inclusao possa acontecer                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC670Cur(cSerie)
Local cQuery := ""
Local lRet	 := .T.
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona cursos que possuem grades ativas, dentro da³
//³data do sistema ou superior                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cQuery := "SELECT JAR_PERLET "
cQuery += " FROM " + RetSQLName("JAH") + " JAH, " + RetSQLName("JAR") + " JAR, " + RetSQLName("JBK") + " JBK "
cQuery += " WHERE JAH_FILIAL = '" + xFilial("JAH") + "' AND JAR_FILIAL = '" + xFilial("JAR") + "' AND JBK_FILIAL = '" + xFilial("JBK") + "' "
cQuery += " AND JAH_CODIGO = JAR_CODCUR "
cQuery += " AND JBK_CODCUR = JAR_CODCUR "
cQuery += " AND JBK_PERLET = JAR_PERLET "
cQuery += " AND JBK_HABILI = JAR_HABILI "
cQuery += " AND JAH_STATUS = '1' "
If !ExistBlock("AC670JBK") .or. ExecBlock("AC670JBK", .F., .F., )
	cQuery += " AND JBK_ATIVO  = '1' "
EndIf
cQuery += " AND JAH_CODIGO = '" + M->JCS_CURSO + "' "
cQuery += " AND JAR_PERLET = '" + cSerie + "' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "                                                       
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " AND JBK.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJAR", .F., .F. )
If QRYJAR->( eof() )
	MsgAlert(STR0047) //"Nao ha turmas ativas para a serie informada. Por favor, informe outra serie."
	lRet := .F.
end
QRYJAR->( dbCloseArea() )
DbSelectArea("JA2")

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC670SelSub³ Autor³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a selecao de sub-turmas, caso esse conceito esteja ³±±
±±³          ³em uso.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC670SelSub()
Local cRet       := ""
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local aSubTurmas := {}
Local aHList     := {}
Local oNoMarked  := LoadBitmap( GetResources(),'LBNO'			)
Local oMarked	  := LoadBitmap( GetResources(),'LBOK'			)
Local nOpca      := 0
Local nA         := 0
Local oLbxSub, oDlg
Local lClose     := .F. 
Local cFilOri    := ""
Local cNReqOri   := "" 
Local cSubTOri   := ""    
Local aRet       := ""
Local lESubIgu   := .F.  //-- Verifica se existe sub-turma igual na filial de origem e destino
Local lContinua  := .T.	 //-- Mostra a tela com as sub-turmas encontradas ou nao
Local cScrOri    := ""   

//-- Verificar se tem sub-turma no curso da filial de origem
//-- Caso tenha e coincida com uma do curso atual, ja permitir associacao
//-- Fabiana Leal Pereira 05/08/06
dbSelectArea("JBH")
JBH->( dbSetOrder(1) ) //-- JBH_FILIAL+JBH_NUM
If JBH->( dbSeek( xFilial("JBH")+M->JCS_NUMREQ ) )
	If JBH->(FieldPos("JBH_NUMANT")) > 0 .AND. !Empty(JBH->JBH_NUMANT)
		
		cFilOri := SubStr(JBH->JBH_NUMANT, 1, 2)
		cNReqOri := SubStr(JBH->JBH_NUMANT, 3, 6) 
		 
		//-- Ir para o requerimento na filial de Origem
		JBH->(dbGoTop())
		JBH->( dbSetOrder(1) )  //-- JBH_FILIAL+JBH_NUM
		if JBH->( dbSeek( cFilOri+cNReqOri ) )                    
			
			dbSelectArea("SYP")
			SYP->( dbSetOrder(1) ) //-- YP_FILIAL+YP_CHAVE+YP_SEQ
			SYP->( dbSeek( cFilOri+JBH->JBH_MEMO2 ) )
			
			While SYP->(!Eof()) .AND. SYP->YP_FILIAL+SYP->YP_CHAVE == cFilOri+JBH->JBH_MEMO2
				cScrOri := cScrOri + SYP->YP_TEXTO
				SYP->( dbSkip() )
			EndDo
			
			aRet := ACSepara(cScrOri)
			cSubTOri := aRet[7] //-- Posicao 07 do script e sub-turma de origem
		EndIf
	EndIF
EndIf

//-- Header do ListBox de Sub-Turmas.
Aadd( aHList, "" )
Aadd( aHList, Posicione('SX3', 2, 'JBL_SUBTUR', 'X3Titulo()') )

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
cQuery += " JBL_CODCUR = '" + M->JCS_CURSO + "' AND"
cQuery += " JBL_PERLET = '" + M->JCS_SERIE + "' AND"
cQuery += " JBL_HABILI = '" + M->JCS_HABILI + "' AND"
cQuery += " JBL_TURMA = '" + M->JCS_TURMA + "' AND"
cQuery += " JBL_SUBTUR <> ' ' AND"
cQuery += " D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

/*                                   
lESubIgu := .F.
While (cAlias)->( !Eof() ) .AND. !lESubIgu
	If cSubTOri == (cAlias)->JBL_SUBTUR
		lESubIgu := .T. 	
	EndIf	
	(cAlias)->( dbSkip() )
EndDo

lContinua := .T.	 
If lESubIgu
	If MsgYesNo("Curso anterior possuia sub-turma " + cSubTOri + " cadastrada. Deseja manter?" ) //-- CH 
		lContinua := .F.
		cRet := cSubTOri
	EndIf
EndIF*/
	    
//If lContinua
(cAlias)->( dbGotop() )
If (cAlias)->( !Eof() )
    //-- Avisar que tinha sub-turma anterior
	If !Empty(cSubTOri)
		Aviso(STR0040,STR0039 + cSubTOri + STR0041,{STR0046},2,"") // Aviso: ### Curso anterior possuia sub-turma  ### cadastrada. ### OK
	EndIf
	While (cAlias)->( !Eof() )
		If cSubTOri == (cAlias)->JBL_SUBTUR
			Aadd( aSubTurmas, { .T., (cAlias)->JBL_SUBTUR } ) //-- Já tras marcada, caso a anterior seja igual
		Else
			Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR } )			
		EndIf
		(cAlias)->( dbSkip() )
	EndDo
	
	DEFINE MSDIALOG oDlg TITLE "Sub-Turmas Disponiveis" FROM 132,69 TO 456,710 OF oMainWnd PIXEL //"Sub-Turmas Disponiveis"
	@ 20,010 TO 155,310  LABEL "Selecione a Sub-Turma" OF oDlg PIXEL //"Selecione a Sub-Turma"
	@ 27,015 LISTBOX oLbxSub VAR cLbx1 FIELDS HEADER aHList[1],aHList[2] SIZE 289, 123 OF oDlg PIXEL ON DBLCLICK ( AC670Mark( @aSubTurmas, oLbxSub, @lClose ) )
	oLbxSub:SetArray( aSubTurmas )
	oLbxSub:bLine := { || {	Iif(aSubTurmas[oLbxSub:nAT,1 ], oMarked, oNoMarked ),;
	aSubTurmas[oLbxSub:nAT,2 ] } }
	//aSubTurmas[oLbxSub:nAT,3 ],;
	//aSubTurmas[oLbxSub:nAT,4 ] } }
	ACTIVATE MSDIALOG oDlg  ON INIT EnchoiceBar(oDlg,{|| If( AC670Ok( aSubTurmas ), ( nOpca:=1, oDlg:End() ), nOpca:=0 ) }, {|| nOpca:=0 } ) CENTERED VALID lClose
	
	For nA := 1 To Len( aSubTurmas )
		If aSubTurmas[nA, 1]
			cRet := aSubTurmas[nA, 2]
			M->JCS_SUBTUR := aSubTurmas[nA, 2]
			Exit
		EndIf
	Next nA
Else
	MsgStop( STR0042 ) //"Não há Sub-Turma cadastrada para os parâmetros informados."
EndIf
//EndIf

Return( cRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC670Mark ³Autor  ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca\Desmarca as sub-turmas.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC670Mark( aArrayLbx, oLbx, lClose )
Local nA    := 0
Local lMark := !aArrayLbx[oLbx:nAT, 1]

For nA := 1 To Len( aArrayLbx )
	If aArrayLbx[nA, 1]
		aArrayLbx[nA, 1] := .F.
	EndIf
Next nA

If lMark
	aArrayLbx[oLbx:nAT, 1] := .T.
EndIf

lClose := lMark

oLbx:Refresh()

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC670Ok   ³ Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao da tela de sub-turmas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC670Ok( aSubTurmas )
Local lRet    := .T.
Local nA      := 0
Local nNoMark := 0

For nA := 1 To Len( aSubTurmas )
	If !aSubTurmas[nA, 1]
		nNoMark++
	EndIf
Next nA

If nNoMark == Len( aSubTurmas )
	MsgStop( STR0043 ) //'Selecione uma Sub-Turma.'
	lRet := .F.
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC670VlSub³ Autor ³ Fabiana Leal Pereira  ³ Data ³ 05/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validação do Campo JCS_SUBTUR                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC670VlSub()
Local lRet       := .T.
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local cSubTur    :=  &(ReadVar())
      
If !Empty(cSubTur)
	cQuery := " SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
	cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
	cQuery += " JBL_CODCUR = '" + M->JCS_CURSO + "' AND"
	cQuery += " JBL_PERLET <= '" + M->JCS_SERIE + "' AND"
	cQuery += " JBL_HABILI = '" + M->JCS_HABILI + "' AND"
	cQuery += " JBL_TURMA = '" + M->JCS_TURMA + "' AND"
	cQuery += " JBL_SUBTUR = '" + cSubTur + " ' AND"
	cQuery += " D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	If (cAlias)->( Eof() )
		lRet := .F.
		MsgStop(STR0044)	//"Sub-Turma não encontrada na grade do curso em questão. Por favor verifique."
	EndIf
EndIF

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC670VTSub³ Autor ³ Fabiana Leal Pereira  ³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Caso o curso tenha sub-turma, deve ser informado obrigatori-³±±
±±³          ³amente a sub-turma desejada no momento de analise da grade  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - SigaGE                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC670VTSub()
Local lRet       := .T.
Local lTurma     := .F.
Local cQuery     := ""
Local cAlias     := GetNextAlias()
   
If JCS->( FieldPos( "JCS_SUBTUR" ) > 0 ) .AND. Empty(M->JCS_SUBTUR)
	cQuery := " SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
    cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
    cQuery += " JBL_CODCUR = '" + M->JCS_CURSO + "' AND"
    cQuery += " JBL_PERLET <= '" + M->JCS_SERIE + "' AND"
    cQuery += " JBL_HABILI = '" + M->JCS_HABILI + "' AND"
    if !Empty(M->JCS_TURMA)
    	cQuery += " JBL_TURMA = '" + M->JCS_TURMA + "' AND"
    	lTurma :=.T.
    Endif
       	cQuery += " JBL_SUBTUR <> ' ' AND"
    	cQuery += " D_E_L_E_T_ = ' '"
    	cQuery := ChangeQuery( cQuery )
            
    	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

       If (cAlias)->( !Eof() ) 
   	        if lTurma
   	    	    MsgStop(STR0045)  //"Curso possui sub-turma cadastrada. Por favor informe a sub-turma."
            Else
            	MsgStop(STR0050) //"Curso possui sub-turma cadastrada. Por favor informe a Turma e sub-turma."
       		EndIf
       		lRet := .F.
       EndIf
  	 
EndIF

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ac670NewCpo³Autor  ³ Icaro Queiroz         ³ Data ³16/Nov/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Na inclusao de um novo campo na tabela JCT, sera chamada    ³±±
±±³          ³essa funcao para retornar o conteudo do novo campo.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac670NewCpo( nX, nAcols )      							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAGE - ACAA670                    						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ac670NewCpo( nX, nAcols )
Local cQuery 	:= ""
Local xNewCpo 			//Recebera o conteudo do novo campo 

cQuery := " SELECT JCT_DISCIP DISCIP, " + aHeader[nX][2] + " NEWCPO FROM " + RetSqlName( "JCT" )
cQuery += " WHERE D_E_L_E_T_ = ' ' "
cQuery += "  AND JCT_FILIAL = '" + xFilial( "JCT" ) + "' "
cQuery += "  AND JCT_NUMREQ = '" + JCS->JCS_NUMREQ  + "' "
cQuery += "  AND JCT_PERLET = '" + JAR->JAR_PERLET  + "' "
cQuery += "  AND JCT_HABILI = '" + JAR->JAR_HABILI  + "' "
cQuery += "  AND JCT_DISCIP = '" + aCols[nAcols][1] + "' "
	
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry( ,,cQuery ), "QRYJCT", .F., .F. )

If QRYJCT->DISCIP == aCols[nAcols][1]
	xNewCpo := QRYJCT->NEWCPO
EndIf
	
QRYJCT->( dbCloseArea() )
	
Return( xNewCpo )          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX3ºAutor  ³Luiz Gustavo        º Data ³  02/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para ajuste no SX3.                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA670                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX3()

Local aArea     := GetArea()
Local cUsado    := ""
Local cReserv   := ""
Local cPicture	:= "@E 999"
dbSelectArea("SX3")
SX3->(dbSetOrder(2))

IF SX3->(dbSeek("JD1_FILIAL")) 
    cUsado  := SX3->X3_USADO
    cReserv := SX3->X3_RESERV
ENDIF                                                                            
                                                                             
                                                                             
IF SX3->(dbSeek("JD1_NUMRA")) .AND. (Alltrim(SX3->X3_USADO)  !=  cUsado  .OR. Alltrim(SX3->X3_RESERV)  != cReserv)  
    RECLOCK( "SX3", .F.)
    SX3->X3_USADO   := cUsado
    SX3->X3_RESERV  :=  cReserv
    SX3->( MsUnlock() )
ENDIF                      

IF SX3->(dbSeek("JD1_SITUAC")) .AND. (Alltrim(SX3->X3_USADO)  !=  cUsado .OR. Alltrim(SX3->X3_RESERV)  !=  cReserv)
    RECLOCK( "SX3", .F.) 
    SX3->X3_USADO  :=  cUsado
    SX3->X3_RESERV :=  cReserv
    SX3->( MsUnlock() )   
ENDIF                      

IF SX3->(dbSeek("JD1_CODINS")) .AND. (Alltrim(SX3->X3_F3) != 'JCL001' .Or. AllTrim(SX3->X3_TRIGGER) != 'S')
    RECLOCK( "SX3", .F.) 
    SX3->X3_F3 := 'JCL001'
    SX3->X3_TRIGGER := 'S'
    SX3->(MsUnlock())
ENDIF                    

IF SX3->(dbSeek("JD1_NOMINS")) .AND. Alltrim(SX3->X3_RELACAO) != 'Iif(Inclui," ",Posicione("JCL",1,xFilial("JCL")+JD1->JD1_CODINS,"JCL_NOME"))'
    RECLOCK( "SX3", .F.) 
    SX3->X3_RELACAO := 'Iif(Inclui," ",Posicione("JCL",1,xFilial("JCL")+JD1->JD1_CODINS,"JCL_NOME"))'
    SX3->(MsUnlock())
ENDIF    
    
                           
If SX3->( dbSeek("JCS_CURPAD") ) .and. ((Alltrim(SX3->X3_VISUAL) == 'V' .Or. Alltrim(SX3->X3_F3) != 'J79' .Or. Alltrim(SX3->X3_VALID) != 'Ac670GatCpo() .And. Aca670VldPad()' ))
	RecLock("SX3",.F.)
	SX3->X3_VISUAL := ' ' 
	SX3->X3_F3 := 'J79'
	SX3->X3_VALID  := 'Ac670GatCpo() .And. Aca670VldPad()'  
	SX3->( msUnlock() )
Endif

If SX3->( dbSeek("JCS_CURSO") ) .and. ((Alltrim(SX3->X3_VISUAL) == 'V' .Or. Alltrim(SX3->X3_VALID) != 'ExistCpo("JAH",M->JCS_CURSO,1) .And. Aca670VldVig() .And. Ac670GatCpo() .And. Ac670MntGra()' ))
	RecLock("SX3",.F.)
	SX3->X3_VALID  := 'ExistCpo("JAH",M->JCS_CURSO,1) .And. Aca670VldVig() .And. Ac670GatCpo() .And. Ac670MntGra()'  
	SX3->X3_VISUAL := ' '
	SX3->( msUnlock() )
Endif

If SX3->( dbSeek("JCS_CURPAD") ) .and. ! ( Alltrim(SX3->X3_WHEN) == 'A670WhnJCS()' )
	RecLock("SX3", .F.)
	SX3->X3_WHEN := 'A670WhnJCS()'
	SX3->( MsUnLock() )
Endif

If SX3->( dbSeek("JCS_CURSO") ) .and. ! ( Alltrim(SX3->X3_WHEN) == 'A670WhnJCS()' )
	RecLock("SX3", .F.)
	SX3->X3_WHEN := 'A670WhnJCS()'
	SX3->( MsUnLock() )
Endif

If  SX3->( dbSeek("JD1_TOTFAL") )
		RECLOCK("SX3",.F.)
		SX3->X3_PICTURE := cPicture	
		SX3->( msUnlock() )                                
end if 

RestArea(aArea)

Return                

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC670VlHab³ Autor ³ Michelle Grecco       ³ Data ³ 13/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Caso o curso tenha habilitacao,deve ser informado obrigatori³±±
±±³          ³amente a habilitacao desejada no momento de analise da grade³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - SigaGE                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC670VlHab()
Local lRet       := .T.
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local lTurma     := .F.

if Empty(M->JCS_HABILI)   
	cQuery := " SELECT DISTINCT JBK_HABILI FROM " + RetSqlName("JBK")
	cQuery += " WHERE JBK_FILIAL = '" + xFilial("JBK") + "' AND"
	cQuery += " JBK_CODCUR = '" + M->JCS_CURSO + "' AND"
	cQuery += " JBK_PERLET = '" + M->JCS_SERIE + "' AND"   
	cQuery += " JBK_HABILI <> ' ' AND"
	if !Empty(M->JCS_TURMA)
    	cQuery += " JBK_TURMA = '" + M->JCS_TURMA + "' AND"
    	lTurma :=.T.
    Endif
 	cQuery += " D_E_L_E_T_ = ' '" 
	cQuery := ChangeQuery( cQuery )
	            
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	If (cAlias)->( !Eof() ) 
		if lTurma
   	        MsgStop(STR0052)  //"Curso possui habilitacao cadastrada. Por favor informe a habilitacao."                                                                                                                                                                                                                                                                                                                                                                                                                                             
        Else
          	MsgStop(STR0051) //"Curso possui habilitacao cadastrada. Por favor informe a Habilitacao e a Turma."                                                                                                                                                                                                                                                                                                                                                                                                                                   
       	EndIf
  	lRet := .F.
 	EndIf
EndIf

If !Empty(M->JCS_HABILI) .and. Empty(M->JCS_TURMA)
	MsgStop(STR0053) //"Curso possui habilitacao cadastrada. Por favor informe a Turma deste Curso/Habilitacao."                                                                                                                                                                                                                                                                                                                                                                                                                               
	lRet := .F.
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A670TRBJD1  ºAutor  ³Alberto Devicienteº Data ³ 11/Jan/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Inclui ou Exclui registros no arquivo TRB de disciplinas   º±±
±±º          ³ Externas                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A670TRBJD1(lSeek, cOperacao, cItem, cNumReq, cCodCur, cPerLet, cHabili, cDiscip, cCodIns, nNota, cConcei, nTotFal, cSituac, cTipCur, cAnoIns, cAnoMed, aColsEx)
Local aArea 	:= GetArea()
Local lAchou 	:= .F.
Local nItem 	:= 0   
Local cDiscipExt  
Local cCarga
Local nX 		:= 0 
Local nY		:= 0	
Local nDel 		:= 0  
Local lExtDisc  := GetNewPar('MV_VEREXT',.F.)

Local nPosDescDisc   := Ascan(aHeader, { |x| x[2] == "JCT_DDISCI" })

default aColsEx := {}

if cOperacao == "E" //Se for operacao [Exclusao]
	if !lSeek //Exclusao de todos os itens do TRB
		TRB->( dbGoTop() )
		while TRB->( !EoF() )
			RecLock("TRB", .F.)
			TRB->( dbDelete() )
			TRB->( MsUnLock() )
			TRB->( dbSkip() )
		end
	else    //Exclusao de um determiado item do TRB
		TRB->( dbSetOrder(1) )
		TRB->( dbGoTop() )
		while TRB->( dbSeek(cNumReq + cCodCur + cPerLet + cHabili + cDiscip + AllTrim(cItem) )) 
			RecLock("TRB", .F.)
			TRB->( dbDelete() )
			TRB->( MsUnLock() )	
		end
		nDel := 0 
	    For nY := 1 To Len(aColsEx)
			If  aColsEx[nY][len(aColsEx[nY])]
				nDel++	
			Endif 
		Next nY
		For nX := 1 To Len(aColsEx)
			If  aColsEx[nX][len(aColsEx[nX])]
				If ( Len(aColsEx) > 1 .AND. nDel < Len(aColsEx) )  .OR. !lExtDisc
					JD1->( dbSetOrder(1) )
					If JD1->( dbSeek(xfilial("JD1") + cNumReq + cCodCur + cPerLet + cHabili + cDiscip ))
					 	While JD1->( !EoF() .And. JD1_FILIAL + JD1_NUMREQ + JD1_CODCUR + JD1_PERLET + JD1_HABILI + JD1_DISCIP == xfilial("JD1") + cNumReq + cCodCur + cPerLet + cHabili + cDiscip )
							If JD1->JD1_ITEM == AllTrim(aColsEx[nX][1])
							 	RecLock("JD1", .F.)
								JD1->( dbDelete() )
								JD1->( MsUnLock() )	
							Endif
							JD1->(DbSkip())
						End
					EndIf 
				Else
		   			MsgAlert( STR0060 )    //"Não é permitida a exclusão da disciplina externa, pois a disciplina da analise está dispensada. "
		   			exit
	   			Endif
			Endif 
		Next nX
	endif
elseif cOperacao == "I" //Se for operacao [Inclusao]
	if lSeek //Verifica se jah existe o registro no TRB antes de incluir
		TRB->( dbSetOrder(1) )
		TRB->( dbGoTop() )
		lAchou := TRB->( dbSeek(cNumReq + cCodCur + cPerLet + cHabili + cDiscip+ AllTrim(cItem) ) )
	endif
	
	if !lAchou .or. !lSeek

		if lJD1Item .and. empty(cItem)
			TRB->( dbGoTop() )
			while TRB->( !EoF() )
				nItem++
				TRB->( dbSkip() )
			end
			nItem++
			cItem := StrZero(nItem,TamSX3("JD1_ITEM")[1])
		
		endif
		
		dbselectarea("JD1")
		JD1->(dbSeek(xfilial("JD1")+ cNumReq + cCodCur + cPerLet + cHabili + cDiscip))
		While JD1->(!Eof())
			If JD1->(JD1_ITEM)	== cItem
			  cDiscipExt := JD1->(JD1_DISEXT)
			  cCarga     := JD1->(JD1_CARGA)
			  Exit
			EndIf 
		  JD1->(dbSkip())	
		End	
		JD1->(dbclosearea())
		
		//Inclui o novo registro do TRB         
		
		
		RecLock("TRB", .T.)
		TRB->JD1_NUMREQ := cNumReq
		TRB->JD1_CODCUR := cCodCur
		TRB->JD1_PERLET := cPerLet
		TRB->JD1_HABILI := cHabili
		TRB->JD1_DISCIP := cDiscip
		TRB->JD1_DISEXT := cDiscipExt
		TRB->JD1_CARGA  := cCarga
		TRB->JD1_NOTA	:= nNota
		TRB->JD1_CONCEI := cConcei
		TRB->JD1_CODINS := cCodIns
		TRB->JD1_NOMINS := Posicione("JCL",1,xFilial("JCL") + cCodIns,"JCL_NOME")
		if lJD1Item
			TRB->JD1_ITEM   := cItem
		endif
		If lJD1Faltas
			TRB->JD1_TOTFAL := nTotFal
		EndIf
		If lJD1Situac
			TRB->JD1_SITUAC := cSituac
		EndIf
		If lUpdateok
			TRB->JD1_TIPCUR := cTipCur
			TRB->JD1_ANOINS := cAnoIns
			TRB->JD1_ANOMED := cAnoMed
		EndIf
		TRB->( MsUnLock() )
	endif
endif

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC670TudOkºAutor  ³Cesar A. Bianchi    º Data ³  01/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao do tipo 'Tudok' - Realiza demais validacoes antes da º±±
±±º          ³confirmacao da analise de grade cur.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE - Analise Grade Curricular                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Ac670TudOk()
Local lRet := .T.
Local lAc670Tok  := ExistBlock("Ac670Tok")
Local cNumReq	 := alltrim(M->JCS_NUMREQ)
Local aScript    := ACScriptReq(cNumReq)
Local cNumRa	 := Posicione('JBH',1,xFilial('JBH')+cNumReq,"JBH_CODIDE")
Local cCurDes    := alltrim(M->JCS_CURSO)
Local cPerLetDes := alltrim(M->JCS_SERIE)
Local cCurOri    := ''
Local cPerLetOri := ''
Local aAreaAnt   := GetArea()

//Alimenta variaveis               
if !Empty(cNumReq) .and. len(aScript) > 1
	cCurOri    := aScript[1]
	cPerLetOri := aScript[3]
endif                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso seja necessaria a implementacao de outra validacao ³
//³nesta funcao, faze-la abaixo deste                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//verifica se aluno já está ativo no curso, periodo, habilitacao informada, se sim, deve ser a mesma turma
JBE->(DBSetOrder(3))  //JBE_FILIAL, JBE_ATIVO, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, R_E_C_N_O_, D_E_L_E_T_

If JBE->( DBSeek(xFilial("JBE") + "1" +  padr(cNumRa, TamSx3("JBE_NUMRA")[1]) + M->JCS_CURSO + M->JCS_SERIE + M->JCS_HABILI )) .or.;
   JBE->( DBSeek(xFilial("JBE") + "1" +  padr(cNumRa, TamSx3("JBE_NUMRA")[1]) + M->JCS_CURSO + M->JCS_SERIE ))
   
	If JBE->JBE_HABILI <> M->JCS_HABILI
		MsgStop(STR0056) // "A habilitação informada não coincide com a habilitação em que aluno está matriculado no curso"
		lRet := .F.		
	ElseIf JBE->JBE_TURMA <> M->JCS_TURMA
		MsgStop(STR0057) //"A turma informada não coincide com a turma em que aluno está matriculado no curso"
		lRet := .F.
	EndIf
EndIf		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para validacao especifica do cliente.                  ³
//³Implementar outras validacoes do tipo 'TudoOk' sempre antes deste ponto.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAc670Tok .and. lRet
	lRet := ExecBlock("AC670Tok", .F., .F., {cNumRa, cNumReq, cCurOri, cPerLetOri, cCurDes, cPerLetDes} )
endif

RestArea(aAreaAnt)	

Return lRet
                                                       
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
Static Function MenuDef()
        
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

Local   aRotina := {{ STR0001, "AxPesqui"  , 0, 1 },;  	// "Pesquisar"  
					{ STR0002, "Acaa670Mnt", 0, 2 },;  		// "Visualizar"
					{ STR0004, "Acaa670Mnt", 0, 4, 82 },;  // "Alterar"
					{ STR0013, "Acaa670Trc", 0, 6 } }		// "Trocar Curso"


Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A670WhnJCSºAutor  ³Alberto Deviciente  º Data ³ 10/Ago/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ X3_WHEN dos Campos JCS_CURPAD e JCS_CURSO.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGE - Analise Grade Curricular                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A670WhnJCS()
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Requerimento de Aproveitamento de Estudos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Verifica se foi indicado o codigo do Requerimento de Aproveitamento de Estudos no parametro MV_ACRQAPE
//Se tiver indicado o requerimento no parametro, nao permite o usuario trocar o curso padrao e curso vigente na Analise de Grade
JBH->( dbSetOrder(1) )
if JBH->( dbSeek( xFilial("JBH")+M->JCS_NUMREQ ) ) .and. JBH->JBH_TIPO $ GetNewPar("MV_ACRQAPE", "")
	lRet := .F.
endif

Return lRet
