#INCLUDE "Acac050.ch"
#Include "Protheus.ch"


/*                                                              	
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAC050  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 06/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consulta de notas e medias por aluno                        ³±±
±±³          ³                                                            ³±±
±±³          ³Possibilita a consulta das notas de cada avaliacao e das    ³±±
±±³          ³medias de um alunos de um curso vigente / periodo letivo /  ³±±
±±³          ³turma                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function ACAC050()

Private aRotina   := MenuDef()
Private cCadastro := STR0003		 //"Consulta de Notas/Medias por Aluno"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() //"devolve o tamanho da tela atualmente no micro do usuario"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1, 22, 75, "JBE" )

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAC050Man     ³ Autor ³ Priscila A Prado³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as notas e media dos alunos referente a disciplina e ³±±
±±³          ³ as avaliacoes                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAC050Man                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAC050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAC050Man(cAlias,nReg,nOpc)

Local aSx3Box    := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local aArea      := GetArea()	// Salva ambiente anterior
Local cArqTRB    := "" 			// Tabela temporaria com as notas dos alunos a serem exibidas na GetDados
Local cCodDis    := "" 			// Codigo da disciplina a ser usado como chave de filtro
Local nFaltas    := 0			// Contador de Faltas
Local nInd       := 0			// Indexador de laco For/Next
Local nAval      := 0			// Determina a quantidade de Avaliacoes(JBQ) relacionadas ao curso 
Local aAvalia    := {}			// Armazena dados referentes as Avaliacoes(JBQ) relacionadas ao curso	
Local nElem      := 0			// Posicao referente ao Codigo da Avaliacao no array aAvalia{}
Local lAppend    := .f.			// Determina se e para incluir ou ao registro no TRB
Local lConceito  := .f.			// Determina se o criterio de avaliacao e conceito 
Local aExibe     := {}			// Array com campos a serem exibidos na Encoice()
Local oDlg 					    // Janela de dados
local aButtons
local aNotAva	:= {}
Local aEncNot   := {}			// Vetor com a media e situacao final do aluno obtida apos o encerramento de notas automatico

Local cNumRa    :=""
Local cCodCur   :=""
Local cPerlet   :=""
Local cHabili   :="" 
Local cNumRaAnt 	:=""
Local cCodCurAnt	:=""
Local cPerletAnt	:=""
Local cHabiliAnt	:=""
Local cTurmaAnt		:=""
Local cTurma    :=""
Local nAbono    := 0 //Abono de Faltas
Local nRegJBS   := 0
Local lFrequencia
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do arquivo de temporario de Notas e Media ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTRB := {}
					
Local nDispaiPos:= 0
Local cDisPai   := ""
Local cDisPaiAnt:= ""
Local nDispai   := 0
Local nTamdisc  := 0
Local nTamddis  := 0
Local lSeq   	:= JBE->( FieldPos("JBE_SEQ") ) > 0 .and. JC7->( FieldPos("JC7_SEQ") ) > 0
Local cAliasJC7 := GetNextAlias()
dbSelectArea("JBE")

nReg := Recno()

aExibe := {"JBE_NUMRA","JBE_NOME","JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_HABILI","JBE_DHABIL","JBE_TURMA"}

Private aSize	   := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aHeader[0]
Private aCols := {}


A050Concei(@lConceito)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera aHeader com base no arquivo temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(2))
SX3->(dBSeek("JC7_DISCIP"))
nTamdisc:= SX3->X3_TAMANHO
SX3->(dBSeek("JAE_DESC"))
nTamddis:= 30

Aadd(aHeader,{ STR0039,"TRB_DISPAI","",nTamdisc,0,"","","C","",""} ) //"Disciplina Pai"
Aadd(aCampoTrb,{ "TRB_DISPAI"  , "C", nTamdisc, 0 })// Codigo da Disciplina PAI

Aadd(aHeader,{ STR0021,"TRB_DESC","", nTamddis,0,"","","C","",""} )      //Descricao da disciplina //"Descricao"
Aadd(aCampoTrb,{ "TRB_DESPAI"  , "C", nTamddis, 0 } ) //Descricao da disciplina PAI

Aadd(aHeader,{ STR0020,"TRB_DISCIP","",nTamdisc,0,"","","C","",""} ) //"Disciplina"
Aadd(aCampoTrb,{ "TRB_DISCIP"  , "C", nTamdisc, 0 } ) // Codigo da Disciplina

Aadd(aHeader,{ STR0021,"TRB_DESC","", nTamddis,0,"","","C","",""} )      //Descricao da disciplina //"Descricao"
Aadd(aCampoTrb,{ "TRB_DESC"    , "C", nTamddis, 0 } ) //Descricao da disciplina 

SX3->(dbSetOrder(2))
SX3->(dBSeek("JBS_NOTA"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona JBQ(Curso X Avaliacoes) para apurar numero de avaliacoes para o curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JCH->(DBSetOrder(2))
// Curso X Avaliacoes
JBQ->( dbSetOrder(1) )	// RA + Curso + Periodo Letivo

JBQ->( dbSeek(xFilial("JBQ")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI) )

While JBQ->JBQ_FILIAL+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI == xFilial("JBQ")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera colunas referentes as notas na GetDados usando a descricao de cada ³
	//³ Avaliacao como titulo destas.											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nAval++
	
	Aadd(aCampoTRB,{ "TRB_NOTA"+JBQ->JBQ_CODAVA, Iif(lConceito,"C","N"), Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL) })
	Aadd(aHeader,{ AllTrim(JBQ->JBQ_DESC),"TRB_NOTA"+JBQ->JBQ_CODAVA,Iif(lConceito,"!",ACPicture("JBS_NOTA")),Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL),"","","C","",""} )
	Aadd(aAvalia  ,{ JBQ->JBQ_CODAVA,AllTrim(JBQ->JBQ_DESC)})

	JBQ->( dbSkip() )

Enddo

SX3->(dbSetOrder(2))
SX3->(dBSeek("JCH_QTD"))    

Aadd(aCampoTRB,	{ "TRB_FALTAS" , "N",  SX3->X3_TAMANHO, SX3->X3_DECIMAL })   
Aadd(aHeader,{ STR0022,"TRB_FALTAS",ACPicture("JCH_QTD"),SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","","N","",""} ) //"Faltas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciiona à Consulta de Notas e Faltas a Coluna Abono de Faltas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JCH->( FieldPos("JCH_ABNQTD") ) > 0
	SX3->(dBSeek("JCH_ABNQTD"))
	Aadd(aCampoTRB,	{ "TRB_ABNQTD" , "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL }) 
	Aadd(aHeader,{ STR0040,"TRB_ABNQTD",ACPicture("JCH_ABNQTD"),SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","","N","",""} ) //"Faltas" //"Abono/Faltas"
endif
	

SX3->(dbSetOrder(2))
SX3->(dBSeek("JBS_NOTA"))

Aadd(aCampoTRB,	{ "TRB_MEDIA" , Iif(lConceito,"C","N"), Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL) }) 
Aadd(aHeader,{ STR0023,"TRB_MEDIA",Iif(lConceito,"!",ACPicture("JBS_NOTA")),Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL),"","",Iif(lConceito,"C","N"),"",""} ) //"Media Final"

Aadd(aCampoTRB,	{ "TRB_SITUAC", "C",  1, 0 }) 
Aadd(aHeader,{ STR0024,"TRB_SITUAC","",1,0,"","","C","",""} ) //"Situacao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo temporario de Notas e Faltas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampoTRB, .T.)

dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query para pegar todas as disciplinas do curso que o aluno esta cursando no periodo letivo selecionado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cQuery :=  "Select  distinct(JC7.JC7_DISCIP) , "
cQuery +=  "		JC7.JC7_NUMRA  , "
cQuery +=  "		JC7.JC7_CODCUR , "
cQuery +=  "		JC7.JC7_PERLET , "
cQuery +=  "		JC7.JC7_HABILI , "
cQuery +=  "		JC7.JC7_TURMA  , "
cQuery +=  "		JC7.JC7_OUTCUR , "
cQuery +=  "		JC7.JC7_OUTPER , "
cQuery +=  "		JC7.JC7_OUTHAB , "
cQuery +=  "		JC7.JC7_OUTTUR , "
cQuery +=  "		JC7.JC7_MEDFIM , "
cQuery +=  "		JAE.JAE_FILIAL , "
cQuery +=  "		JAE.JAE_DESC   , "
cQuery +=  "		JAE.JAE_DISPAI , "
cQuery +=  "		JAE.JAE_CODIGO "
cQuery +=  "From "
cQuery +=  "	"+RetSqlName("JC7")+" JC7 ,"
cQuery +=  "	"+RetSqlName("JAE")+" JAE "
cQuery +=  "Where "
cQuery +=  "	JC7.JC7_FILIAL = '" + xFilial("JC7")  + "' AND "
cQuery +=  "	JAE.JAE_FILIAL = '" + xFilial("JAE")  + "' AND "
cQuery +=  "    JC7.JC7_DISCIP = JAE.JAE_CODIGO AND "
cQuery +=  "	JC7.JC7_NUMRA  = '" + JBE->JBE_NUMRA + "' AND "
cQuery +=  "	JC7.JC7_CODCUR = '" + JBE->JBE_CODCUR + "' AND "
cQuery +=  "   	JC7.JC7_PERLET = '" + JBE->JBE_PERLET + "' AND "
cQuery +=  "	JC7.JC7_HABILI = '" + JBE->JBE_HABILI + "' AND "
cQuery +=  "	JC7.JC7_TURMA  = '" + JBE->JBE_TURMA  + "' AND "
cQuery +=  "	JC7.JC7_SITORI NOT IN ('001', '002') AND " //Somente disciplinas com situacao diferente de (001=Adaptacao ou 002=Dependencia)
cQuery +=  "	JC7.D_E_L_E_T_ <> '*' AND "
cQuery +=  "	JAE.D_E_L_E_T_ <> '*' "
If lSeq
	cQuery +=  " AND JC7.JC7_SEQ  = '" + JBE->JBE_SEQ  + "' "
EndIf
cQuery +=  "	ORDER BY JAE.JAE_FILIAL,JAE.JAE_DISPAI,JAE.JAE_CODIGO "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRBDIS", .F., .F. )

lFrequencia := AcaIsFreq(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI)

JBS->( dbSetOrder(2) ) //ORDEM: JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA

TRBDIS->(dbGoTop())
while TRBDIS->(!Eof())
	If lFrequencia .or. !JBS->(dbSeek(xFilial("JBS")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA+TRBDIS->JAE_CODIGO) ) .and. Empty(TRBDIS->JC7_OUTCUR)              
	    // localiza os apontamentos de faltas do aluno
		cNumRa    := JBE->JBE_NUMRA
		cCodCur   := JBE->JBE_CODCUR
		cPerlet   := JBE->JBE_PERLET
		cHabili   := JBE->JBE_HABILI
		cTurma    := JBE->JBE_TURMA

        //localiza as disciplinas         
        JCH->(DBSetOrder(2))
        If JCH->(! dbSeek(xFilial("JCH")+cNumRa+cCodCur+cPerlet+cHabili+cTurma+TRBDIS->JC7_DISCIP))                             
            // se nao localizou , tenta localizar em outro curso que esteja matriculado
			JCH->(dbSeek(xFilial("JCH")+cNumRa+TRBDIS->JC7_OUTCUR+TRBDIS->JC7_OUTPER+TRBDIS->JC7_OUTHAB+TRBDIS->JC7_OUTTUR+TRBDIS->JC7_DISCIP))		
		EndIf
		
		nFaltas := 0
		nAbono  := 0
		While xFilial("JCH")+cNumRa+cCodCur+cPerlet+cHabili+cTurma+TRBDIS->JC7_DISCIP == JCH->JCH_FILIAL+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP .and. ! JCH->(eof())
       		If ! JCH->JCH_TIPO == "2"
				nFaltas += JCH->JCH_QTD 
				//Adiciona valor Total do Abono de Faltas para a Disciplina em questão
				if JCH->( FieldPos("JCH_ABNQTD") ) > 0
					nAbono += JCH->JCH_ABNQTD                           
				endif
			EndIf
        	
			JCH->(DbSkip())
		EndDo
          
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JC7 (Itens do Aluno x Grade Curricular) para pegar a media e a ³
		//³ situacao do aluno													  			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->( DBSetOrder(1) )	                                                               
		cQuery := " SELECT R_E_C_N_O_ REC "
		cQuery += " FROM " + RetSqlName("JC7")
		cQuery += " WHERE JC7_FILIAL = '"  + xFilial("JC7") + "' "
		cQuery += " AND JC7_NUMRA  = '" + cNumRa + "' "
		cQuery += " AND JC7_CODCUR = '" + cCodCur + "' "
		cQuery += " AND JC7_PERLET = '" + cPerlet+ "' "
		cQuery += " AND JC7_HABILI = '" + cHabili + "' "
		cQuery += " AND JC7_TURMA  = '" + cTurma + "' "
		cQuery += " AND JC7_DISCIP = '" + TRBDIS->JAE_CODIGO + "' "
		If lSeq
			cQuery += " AND JC7_SEQ = '"+ JBE->JBE_SEQ + "' "										
		EndIf       
		cQuery += " AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasJC7, .F., .F. )
		If (cAliasJC7)->( !Eof() )
			JC7->( DBGoto( (cAliasJC7)->REC ) )	
		Else
			JC7->(DbSeek(xFilial("JCH")+cNumRa+cCodCur+cPerlet+cHabili+cTurma + TRBDIS->JAE_CODIGO))	
		EndIf	
		(cAliasJC7)->( DBCloseArea() )
                                                                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa o encerramento de notas para o aluno se necessario. Se nao for o caso, mantem a media e situacao ³
		//³ final. Caso contratio, processa o encerramento e atualiza a media e situacao final.                      ³  
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aEncNot := ACEncNota( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_MEDFIM, JC7->JC7_MEDCON, JC7->JC7_SITUAC )
                            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Arquivo de Trabalho. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRB")   	
            
        RecLock("TRB", .T.)
   		AADD(aCols,Array(Len(aHeader)+1))        				
		TRB->TRB_DISCIP  := TRBDIS->JAE_CODIGO			
		TRB->TRB_DESC    := TRBDIS->JAE_DESC
		TRB->TRB_DISPAI  := TRBDIS->JAE_DISPAI
		TRB->TRB_DESPAI  := Posicione("JAE",1,xFilial("JAE")+TRB->TRB_DISPAI,"JAE_DESC")
		If !lConceito
			TRB->TRB_MEDIA   := aEncNot[1,1]
        Else
			TRB->TRB_MEDIA   := aEncNot[1,2]        
        Endif
		TRB->TRB_SITUAC  := aEncNot[1,3]
		TRB->TRB_FALTAS  := nFaltas
                                                                                                  
		If !Empty(TRB->TRB_DISPAI)  .And. cDisPaiAnt <> TRB->TRB_DISPAI
			cDisPaiAnt := TRB->TRB_DISPAI
			IF ( nDispaiPos := AScan( aCols, { |x| x[1] == TRB->TRB_DISPAI } ) ) == 0
  				aCols[Len(aCols)][1] := TRB->TRB_DISPAI
				aCols[Len(aCols)][2] := TRB->TRB_DESPAI 
				If JCH->( FieldPos("JCH_ABNQTD") ) > 0                                  
  					aCols[Len(aCols)][3] := ""
					aCols[Len(aCols)][4] := ""
					aCols[Len(aCols)][5 + nAval] := 0
					aCols[Len(aCols)][6 + nAval] := 0
					aCols[Len(aCols)][7 + nAval] := 0
					aCols[Len(aCols)][8 + nAval] := ""
				else
  					aCols[Len(aCols)][3] := ""
					aCols[Len(aCols)][4] := ""
					aCols[Len(aCols)][5 + nAval] := 0
					aCols[Len(aCols)][6 + nAval] := 0
					aCols[Len(aCols)][7 + nAval] := ""
				endif									
				aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			EndIf
			AADD(aCols,Array(Len(aHeader)+1))
  			aCols[Len(aCols)][1] := ""
			aCols[Len(aCols)][2] := ""
		Else
  			aCols[Len(aCols)][1] := ""
			aCols[Len(aCols)][2] := ""
		EndIf
		aCols[Len(aCols)][3]        := TRB->TRB_DISCIP        
		aCols[Len(aCols)][4]        := TRB->TRB_DESC
			                              
	   	if JCH->( FieldPos("JCH_ABNQTD") ) > 0
	   		TRB->TRB_ABNQTD := nAbono
			aCols[Len(aCols)][5 + nAval]        := nFaltas        
			aCols[Len(aCols)][6 + nAval]        := nAbono
			aCols[Len(aCols)][7 + nAval]        := TRB->TRB_MEDIA 
			aCols[Len(aCols)][8 + nAval]        := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
		else
			aCols[Len(aCols)][5 + nAval]        := nFaltas
			aCols[Len(aCols)][6 + nAval]        := TRB->TRB_MEDIA 
			aCols[Len(aCols)][7 + nAval]        := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
		endif
		aCols[Len(aCols)][Len(aHeader) + 1] := .F.
		MsUnLock()
	    
	Else
		//Se nao encontrar apontamento de notas para o aluno no curso de origem, entao procura apontamento em outro curso que ele tenha sido matriiculado
		If JBS->(dbSeek(xFilial("JBS")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA) )
			cNumRa    := JBE->JBE_NUMRA
			cCodCur   := JBE->JBE_CODCUR
			cPerlet   := JBE->JBE_PERLET
			cHabili   := JBE->JBE_HABILI
			cTurma    := JBE->JBE_TURMA
		else
			cNumRa    := JBE->JBE_NUMRA
			cCodCur   := TRBDIS->JC7_OUTCUR
			cPerlet   := TRBDIS->JC7_OUTPER
			cHabili   := TRBDIS->JC7_OUTHAB 
			cTurma    := TRBDIS->JC7_OUTTUR
		endif  
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o arquivo JBS (Itens do Apontamento de Notas do Aluno)³
		//³ para geracao do arquivo temporario                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// Itens do Apontamento de Notas do Aluno 
			
			JBS->( dbSetOrder(2) ) //ORDEM: JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
		
		   	If JBS->(dbSeek(xFilial("JBS")+cNumRa+cCodCur+cPerlet+cHabili+cTurma+TRBDIS->JAE_CODIGO) )

				lAppend := .f.	    
		 	    cCodDis  := JBS->JBS_CODDIS
				AADD(aCols,Array(Len(aHeader)+1))
    
				lAppend := .f.	    
		 	    cCodDis  := JBS->JBS_CODDIS
	

				While JBS->JBS_FILIAL+JBS->JBS_NUMRA+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JBS->JBS_CODDIS ==;
				      xFilial("JBS")+cNumRa+cCodCur+cPerlet+cHabili+cTurma+cCodDis
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava o Arquivo de Trabalho. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("TRB")                                                           
					
					If !lAppend
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Inclui novo registro quando for aluno diferente ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		  				RecLock("TRB", .T.)

							TRB->TRB_DISCIP := JBS->JBS_CODDIS				
				 			TRB->TRB_DESC   := Posicione("JAE",1,xFilial("JAE")+JBS->JBS_CODDIS,"JAE_DESC")
							TRB->TRB_DISPAI := Posicione("JAE",1,xFilial("JAE")+JBS->JBS_CODDIS,"JAE_DISPAI")
							TRB->TRB_DESPAI := Posicione("JAE",1,xFilial("JAE")+TRB->TRB_DISPAI,"JAE_DESC")
	
							If !Empty(TRB->TRB_DISPAI) .And. cDisPaiAnt <> TRB->TRB_DISPAI
								//AADD(aCols,Array(Len(aHeader)+1)) 
								IF ( nDispaiPos := AScan( aCols, { |x| x[1] == TRB->TRB_DISPAI } ) ) == 0
	  								aCols[Len(aCols)][1] := TRB->TRB_DISPAI
									aCols[Len(aCols)][2] := TRB->TRB_DESPAI 
									if JCH->( FieldPos("JCH_ABNQTD") ) > 0                                  
		  								aCols[Len(aCols)][3] := ""
										aCols[Len(aCols)][4] := ""
										aCols[Len(aCols)][5 + nAval] := 0
										aCols[Len(aCols)][6 + nAval] := 0
										aCols[Len(aCols)][7 + nAval] := 0
										aCols[Len(aCols)][8 + nAval] := ""
									else
			  							aCols[Len(aCols)][3] := ""
										aCols[Len(aCols)][4] := ""
										aCols[Len(aCols)][5 + nAval] := 0
										aCols[Len(aCols)][6 + nAval] := 0
										aCols[Len(aCols)][7 + nAval] := ""
									endif	
									for nInd:= 1 to len(aAvalia)	
							       		aCols[Len(aCols)][4+nInd] := Iif(lConceito,Transform("",ACPicture("JBS_CONCEI")),Transform(0, ACPicture("JBS_NOTA")))
									Next nInd										
									aCols[Len(aCols)][Len(aHeader) + 1] := .F.
								EndIf
								AADD(aCols,Array(Len(aHeader)+1))
	  							aCols[Len(aCols)][1] := ""
								aCols[Len(aCols)][2] := ""
							Else
	  							aCols[Len(aCols)][1] := ""
								aCols[Len(aCols)][2] := ""
							EndIf
	  						
	  						aCols[Len(aCols)][3] := TRB->TRB_DISCIP
							aCols[Len(aCols)][4] := TRB->TRB_DESC
                                   
							nRecJBS := JBS->( Recno() )							
							for nInd:= 1 to len(aAvalia)	
								If JBS->(dbSeek(xFilial("JBS")+cNumRa+cCodCur+cPerlet+cHabili+cTurma+cCodDis+aAvalia[nInd][1]))
							       	aCols[Len(aCols)][4+nInd] := Iif(lConceito,Transform(JBS->JBS_CONCEI, ACPicture("JBS_CONCEI")),Transform(JBS->JBS_NOTA, ACPicture("JBS_NOTA")))
								Else
							       	aCols[Len(aCols)][4+nInd] := Iif(lConceito,Transform("",ACPicture("JBS_CONCEI")),Transform(0,ACPicture("JBS_NOTA")))
								Endif
							Next nInd	
		                    
							JBS->( dbGoTo( nRecJBS ) )		                          
		                                      
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Pesquisa o Arquivo JC7 (Itens do Aluno x Grade Curricular) para pegar a media e a ³
							//³ situacao do aluno													  			  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  						dbSelectArea("JC7")	// Itens do Aluno x Grade Curricular
							dbSetOrder(1)		// RA + Curso + Periodo Letivo + Turma + Disciplina
				                                                                                                         
							cQuery := " SELECT R_E_C_N_O_ REC "
							cQuery += " FROM " + RetSqlName("JC7")
							cQuery += " WHERE JC7_FILIAL = '"  + xFilial("JC7") + "' "
							cQuery += " AND JC7_NUMRA  = '" + cNumRa + "' "
							cQuery += " AND JC7_CODCUR = '" + cCodCur + "' "
							cQuery += " AND JC7_PERLET = '" + cPerlet+ "' "
							cQuery += " AND JC7_HABILI = '" + cHabili + "' "
							cQuery += " AND JC7_TURMA  = '" + cTurma + "' "
							cQuery += " AND JC7_DISCIP = '" + TRBDIS->JAE_CODIGO + "' "
							If lSeq
								cQuery += " AND JC7_SEQ = '"+ JBE->JBE_SEQ + "' "										
							EndIf       
							cQuery += " AND D_E_L_E_T_ = ' ' "
							cQuery := ChangeQuery( cQuery )
							dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasJC7, .F., .F. )
							If (cAliasJC7)->( !Eof() )
								JC7->( DBGoto( (cAliasJC7)->REC ) )	
							Else
		 						MsSeek(xFilial("JC7")+JBS->(JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS))
								
							EndIf	
							(cAliasJC7)->( DBCloseArea() )
									


							JCH->(dbSetOrder(2))
							JCH->(dbSeek(xFilial("JCH")+JBS->(JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS)))

							nFaltas := 0
							nAbono  := 0
							While JBS->(JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS) == ;
							      JCH->(JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP) .and. ! JCH->(eof())
					        	If ! JCH->JCH_TIPO == "2"
									nFaltas += JCH->JCH_QTD 
									//Adiciona valor Total do Abono de Faltas para a Disciplina em questão
									if JCH->( FieldPos("JCH_ABNQTD") ) > 0
										nAbono += JCH->JCH_ABNQTD                           
									endif
								EndIf
        	
								JCH->(DbSkip())
							EndDo
			
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Executa o encerramento de notas para o aluno se necessario. Se nao for o caso, mantem a media e situacao ³
							//³ final. Caso contratio, processa o encerramento e atualiza a media e situacao final.                      ³  
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aEncNot := ACEncNota( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_MEDFIM, JC7->JC7_MEDCON, JC7->JC7_SITUAC )

						   	dbSelectArea("TRB")
			
							TRB->TRB_MEDIA  := Iif(lConceito,aEncNot[1,2],aEncNot[1,1])
							TRB->TRB_SITUAC := aEncNot[1,3]
							TRB->TRB_FALTAS := nFaltas
							//Abono de Faltas
						    if JCH->( FieldPos("JCH_ABNQTD") ) > 0
						    	TRB->TRB_ABNQTD := nAbono			                      
								aCols[Len(aCols)][5 + nAval]        := TRB->TRB_FALTAS
								aCols[Len(aCols)][7 + nAval]        := TRB->TRB_MEDIA 
								aCols[Len(aCols)][6 + nAval]        := TRB->TRB_ABNQTD
								aCols[Len(aCols)][8 + nAval]        := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
							else
								aCols[Len(aCols)][5 + nAval]        := TRB->TRB_FALTAS
								aCols[Len(aCols)][6 + nAval]        := TRB->TRB_MEDIA 
								aCols[Len(aCols)][7 + nAval]        := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
							endif
							aCols[Len(aCols)][Len(aHeader) + 1] := .F.
		
  							lAppend := .t.
				 		Else
				 		    RecLock("TRB", .f.)
						endif  
						
						If !Empty(TRB->TRB_DISPAI)      
						    If cDisPaiAnt <> TRB->TRB_DISPAI
						    	IF !Empty(cDisPaiAnt) .and. ( nDispaiPos := AScan( aCols, { |x| x[1] == cDisPaiAnt } ) ) <> 0                           
					    			If JCH->( FieldPos("JCH_ABNQTD") ) > 0
					    				aCols[nDispaiPos][7 + nAval] := aCols[nDispaiPos][7 + nAval] / nDisPai
					    			Else
					    				aCols[nDispaiPos][6 + nAval] := aCols[nDispaiPos][6 + nAval] / nDisPai
					    			EndIf
					    		EndIf
								cDispaiAnt := TRB->TRB_DISPAI
								nDispai    := 1
							Else
								nDispai++
							EndIf
							
							IF ( nDispaiPos := AScan( aCols, { |x| x[1] == TRB->TRB_DISPAI } ) ) <> 0
							    if JCH->( FieldPos("JCH_ABNQTD") ) > 0
									aCols[nDispaiPos][5 + nAval] += TRB->TRB_FALTAS
									aCols[nDispaiPos][7 + nAval] += TRB->TRB_MEDIA 
									aCols[nDispaiPos][6 + nAval] += TRB->TRB_ABNQTD
									aCols[nDispaiPos][8 + nAval] := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
								else
									aCols[nDispaiPos][5 + nAval] += TRB->TRB_FALTAS
									aCols[nDispaiPos][6 + nAval] += TRB->TRB_MEDIA 
									aCols[nDispaiPos][7 + nAval] := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
								endif
								aCols[nDispaiPos][Len(aHeader) + 1] := .F.							
							EndIf
                        EndIf
						MsUnLock()
			
						JBS->( dbSkip() )	// Itens do Apontamento de Notas do Aluno
						
			    	IF !Empty(cDisPaiAnt) .and. ( nDispaiPos := AScan( aCols, { |x| x[1] == cDisPaiAnt } ) ) <> 0
			    		If JCH->( FieldPos("JCH_ABNQTD") ) > 0
			    			aCols[nDispaiPos][7 + nAval] := aCols[nDispaiPos][7 + nAval] / nDisPai
			    		Else
			    			aCols[nDispaiPos][6 + nAval] := aCols[nDispaiPos][6 + nAval] / nDisPai
			    		EndIf
			    	EndIf									    	
			    	If cCodDis == JBS->JBS_CODDIS
			    	   EXIT
			    	EndIf
				Enddo                    
			Else

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera uma linha vazia no aCols quando no for encontrado nenhum registro ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AADD(aCols,Array(Len(aHeader)+1))

				aCols[Len(aCols)][1] := ""
				aCols[Len(aCols)][2] := ""
				aCols[Len(aCols)][3] := ""
				aCols[Len(aCols)][4] := ""
	
				For nInd:=1 To nAval
					aCols[Len(aCols)][nInd+2] := 0
				Next nInd
	
				if JCH->( FieldPos("JCH_ABNQTD") ) > 0                                  
					aCols[Len(aCols)][nAval+5] := 0
					aCols[Len(aCols)][nAval+6] := 0
					aCols[Len(aCols)][nAval+7] := 0
					aCols[Len(aCols)][nAval+8] := ""
					aCols[Len(aCols)][nAval+9] := .f.
				else
					aCols[Len(aCols)][nAval+5] := 0
					aCols[Len(aCols)][nAval+6] := 0
					aCols[Len(aCols)][nAval+7] := ""
					aCols[Len(aCols)][nAval+8] := .f.    
				endif
			EndIf
	Endif                
    TRBDIS->( dbSkip() )
 end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 315,  60, .t., .f. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

aButtons := {{ 'PROJETPMS', { || ACC050Atv() }, STR0004, STR0016 },;	//"Notas das Atividades"###"Nota Atv."
			 { 'NOVACELULA',{ || ACC50MedDP(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA) }, STR0012  },;	// "Média DPs"
			 { 'NOVACELULA',{ || ACC50NtPrv(cNumra, cCodCur, cPerlet, cHabili, cTurma, aCols[n][3], aCols[n][6], lConceito) }, STR0032, STR0033  }} //"Nota Avaliações"###"Nota Aval."
DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	EnChoice( cAlias,,nOpc,,,,aExibe, aPosObj[1], , nOpc, , , , , ,.T. )

	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,,,,.T.)    

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons) 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o Arquivo de Trabalho TRB e o Indice.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

FErase(cArqTRB  + GetDBExtension())

TRBDIS->( dbCloseArea())

RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ C050Filtro     ³ Autor ³ Marco Aurelio   ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra o indice temporario do Arquivo JBE (Header alocacao ³±±
±±³          ³ do Aluno                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C050Filtro                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAC050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function C050Filtro()
Local lRet := .f.

If JBE->JBE_FILIAL == xFilial("JBE") 

	If aScan(aDiscJBE,JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA) == 0
	
		Aadd(aDiscJBE,JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA+"|")
	
		lRet := .t.
		
	EndIf

EndIf
		
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAC050Pes³ Autor ³ Rafael Rodrigues      ³ Data ³ 22/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa personalizada                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAC050pes(eXPc1,eXPn1,eXPn2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAC050Pes                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Function ACAC050Pes(cAlias,nReg,nOpc)
local nOpcA		:= 0
local oDlg, oOrdem, oChave, oBtOk, oBtCan, oBtPar
local cOrdem
local cChave	:= Space(255)
local aOrdens	:= {}
local aBlocks	:= {}
local nOrder	:= 1

SIX->( dbSetOrder(1) )
SIX->( dbSeek(cAlias) )

while SIX->( !eof() .and. INDICE == cAlias )

	aAdd( aOrdens, Capital( SIXDescricao() ) )
	aAdd( aBlocks, &("{ || "+cAlias+"->(dbSetOrder("+Str(nOrder,2,0)+")), "+cAlias+"->(dbSeek(xFilial('"+cAlias+"')+Rtrim(cChave))) }") )
	
	nOrder++
	
	SIX->( dbSkip() )
end

aAdd( aOrdens, Capital( STR0011 ) )	//"Nome do Aluno"
aAdd( aBlocks, &("{ || "+cAlias+"->(dbSetOrder(1)), "+cAlias+"->(dbSeek(xFilial('"+cAlias+"')+Posicione('JA2',3,xFilial('JA2')+Rtrim(cChave),'JA2_NUMRA')))}") )

aAdd( aOrdens, Capital( STR0010 ) )	//"Descrição do Curso"
aAdd( aBlocks, &("{ || ACC50Curso( Rtrim(cChave) ) }") )

define msDialog oDlg title STR0001 from 00,00 TO 100,500 pixel	//"Pesquisar"

@ 005, 005 combobox oOrdem var cOrdem items aOrdens size 210,08 of oDlg pixel
@ 020, 005 msget oChave var cChave size 210,08 of oDlg pixel

define sButton oBtOk  from 05,218 type 1 action (nOpcA := 1, oDlg:End()) enable of oDlg pixel
define sButton oBtCan from 20,218 type 2 action (nOpcA := 0, oDlg:End()) enable of oDlg pixel
define sButton oBtPar from 35,218 type 5 when .F. of oDlg pixel

activate msdialog oDlg center

if nOpcA == 1

	for nOrder := 1 to len(aOrdens)
		if Upper( Alltrim( aOrdens[ nOrder ] ) ) == Upper( Alltrim( cOrdem ) )
			Eval( aBlocks[ nOrder ] )
		endif
	next i

endif

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACC050Atv      ³ Autor ³ Rafael Rodrigues³ Data ³ 02/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as notas do aluno nas atividades da avaliacao atual. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC050Atv()

Local aAtivs	 := {}
Local cCurCons   := ""
Local cPerCons   := ""
Local cHabCons   := ""
Local cTurCons   := ""
Local cKey		 := ""

// Verifica se existem Compartilhamentos de Curso
if JBE->( FieldPos("JBE_OUTCUR") ) > 0
	cCurCons := iif(!Empty(JBE->JBE_OUTCUR),JBE->JBE_OUTCUR,JBE->JBE_CODCUR)
else
	cCurCons := JBE->JBE_CODCUR
endif
if JBE->( FieldPos("JBE_OUTPER") ) > 0
	cPerCons := iif(!Empty(JBE->JBE_OUTPER),JBE->JBE_OUTPER,JBE->JBE_PERLET)
else
	cPerCons := JBE->JBE_PERLET
endif
if JBE->( FieldPos("JBE_OUTHAB") ) > 0
	cHabCons := iif(!Empty(JBE->JBE_OUTHAB),JBE->JBE_OUTHAB,JBE->JBE_HABILI)
else
	cHabCons := JBE->JBE_HABILI
endif
if JBE->( FieldPos("JBE_OUTTUR") ) > 0
	cTurCons := iif(!Empty(JBE->JBE_OUTTUR),JBE->JBE_OUTTUR,JBE->JBE_TURMA)
else
	cTurCons := JBE->JBE_TURMA
endif

cKey := cCurCons+cPerCons+cHabCons+cTurCons + GDFieldGet( "TRB_DISCIP" )

if Posicione( "JAS", 2, xFilial("JAS")+cCurCons+cPerCons+cHabCons+GDFieldGet( "TRB_DISCIP" ), "JAS_TIPNOT" ) <> "3"
	Aviso( STR0005, STR0006, {STR0043} )
	Return
endif

JBQ->( dbSetOrder(1) )
JBQ->( dbSeek( xFilial("JBQ")+cCurCons+cPerCons+cHabCons ) )

while JBQ->( !eof() ) .and. JBQ->(JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI) == xFilial("JBQ")+cCurCons+cPerCons+cHabCons

	JDC->( dbSetOrder(1) )	//JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID+JDC_NUMRA
	JDC->( dbSeek( xFilial("JDC") + cKey + JBQ->JBQ_CODAVA ) )

	while !JDC->( eof() ) .and. JDC->( JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA ) == xFilial("JDC") + cKey + JBQ->JBQ_CODAVA

		if JDC->JDC_NUMRA <> JBE->JBE_NUMRA
			JDC->( dbSkip() )
			loop
		endif

		aAdd( aAtivs, {	JBQ->JBQ_DESC,;
						JDC->JDC_ATIVID,;
						Posicione("JDA",1,xFilial("JDA")+JDC->( JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID ), "JDA_DESC"),;
						Iif(!Empty(JDC->JDC_CONCEI),PadC(JDC->JDC_CONCEI,5),JDC->JDC_NOTA),	;
						Posicione("JDA",1,xFilial("JDA")+JDC->( JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID ), "JDA_PESO")} )

		JDC->( dbSkip() )

	end
	
	JBQ->( dbSkip() )
	
end

DEFINE MSDIALOG oDlgOpcao TITLE STR0004 FROM 00,00 TO 250,700 PIXEL  // "Notas das Atividades"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		@ 15,05 LISTBOX oListOpcao ;
					Fields HEADER STR0025,STR0026,STR0027,STR0028,STR0029 SIZE 340,100 NOSCROLL OF oDlgOpcao PIXEL //"Avaliação"###"Atividade"###"Descrição"###"Nota"###"Peso"

        if !Len(aAtivs) > 0
        	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zerando valores relativos ao array de Atividades para geração do ListBox³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	Aadd( aAtivs, { "","","","","" } )
        endif

		oListOpcao:SetArray(aAtivs)
		oListOpcao:bLine := { || {	aAtivs[oListOpcao:nAt,01],;
									aAtivs[oListOpcao:nAt,02],;
									aAtivs[oListOpcao:nAt,03],;
									aAtivs[oListOpcao:nAt,04],;
									aAtivs[oListOpcao:nAt,05] }}

ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || oDlgOpcao:End()}, { || oDlgOpcao:End() }) CENTER

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A050Concei³ Autor ³ Marco Aurelio         ³ Data ³ 18/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o criterio de avaliacao do curso eh conceito    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A050Concei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAC050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A050Concei(lConceito)
Local lRet	  := .T.  // Conteudo de retorno

If Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_CRIAVA") == "2" // Se for conceito
	lConceito := .t.
Else 
	lConceito := .f.
EndIf

Return ( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACC50Curso³ Autor ³ Rafael Rodrigues      ³ Data ³ 26/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Posiciona o JBE pela descricao do curso                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACC50Curso( cChave )                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Descricao do Curso procurado                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAC050Pes                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Function ACC50Curso( cChave )

JAH->( dbSetOrder(2) )
JAH->( dbSeek( xFilial("JAH") + cChave ) )

JBE->( dbSetOrder(2) )

while JAH->( !eof() ) .and. JAH->JAH_FILIAL+JAH->JAH_DESC = xFilial("JAH")+cChave .and. JBE->( !dbSeek( xFilial("JBE") + JAH->JAH_CODIGO ) )
	
	JAH->( dbSkip() )

end

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACC50MedDp³ Autor ³ Rodrigo Fazan         ³ Data ³ 20/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consulta Medias das disciplinas em Dependencia              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACC50MedDp( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 =                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAC050Man                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                 
Function ACC50MedDP(cNumRa, cCodCur, cPerlet, cHabili, cTurma)

Local   cQuery   := ""
Local   aButtons :={}
Local   aDiscDP  :={}
Local   cOutCur  := ""
Local   cOutPer  := ""
Private oDlg 
Private oGet

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query para pegar as disciplinas em DP do Aluno                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cQuery :=  "Select  distinct(JC7.JC7_DISCIP) , "
cQuery +=  "		JC7.JC7_NUMRA  , "
cQuery +=  "		JC7.JC7_CODCUR , "
cQuery +=  "		JC7.JC7_PERLET , "
cQuery +=  "		JC7.JC7_HABILI , "
cQuery +=  "		JC7.JC7_TURMA  , "
cQuery +=  "		JC7.JC7_OUTCUR , "
cQuery +=  "		JC7.JC7_OUTPER , "
cQuery +=  "		JC7.JC7_OUTHAB , "
cQuery +=  "		JC7.JC7_OUTTUR , "
cQuery +=  "		JC7.JC7_MEDFIM "
cQuery +=  "From "
cQuery +=  "	"+RetSqlName("JC7")+" JC7 "
cQuery +=  "Where "
cQuery +=  "	JC7.JC7_FILIAL = '" + xFilial("JC7")  + "' AND "
cQuery +=  "	JC7.JC7_NUMRA  = '" + cNumra + "' AND "
cQuery +=  "	JC7.JC7_CODCUR = '" + cCodCur + "' AND "
cQuery +=  "   	JC7.JC7_PERLET = '" + cPerlet + "' AND "
cQuery +=  "	JC7.JC7_HABILI = '" + cHabili + "' AND "
cQuery +=  "	JC7.JC7_TURMA  = '" + cTurma  + "' AND "
cQuery +=  "	(JC7.JC7_SITORI = '002' OR JC7.JC7_SITORI = '001') AND " //002=Dependencia ou 001=Adaptacao
cQuery +=  "    JC7.JC7_OUTCUR <> '"+Padr(cOutCur, TamSX3("JC7_OUTCUR")[1])+"' AND "
cQuery +=  "	JC7.JC7_OUTPER <> '"+Padr(cOutPer, TamSX3("JC7_OUTCUR")[1])+"' AND "
cQuery +=  "	JC7.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRBDP", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o aluno possui dp                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBDP->(dbGoTop())
if (TRBDP->JC7_NUMRA<>cNUMRA)
   Aviso(STR0015,STR0014, {STR0043} ) // "Aviso!"## "O aluno não possui disciplinas em Dependência." //"Ok"
   TRBDP->( dbCloseArea())	   
   Return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a Tela com                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While TRBDP->(!Eof())
	aadd(aDiscDP, { PadR(TRBDP->JC7_CODCUR,TamSX3("JC7_CODCUR")[1]),;
	                Posicione("JAH",1,xFilial("JAH")+TRBDP->JC7_CODCUR,"JAH_DESC"),;
					PadR(TRBDP->JC7_PERLET,TamSX3("JC7_PERLET")[1]),;
					PadR(TRBDP->JC7_HABILI,TamSX3("JC7_HABILI")[1]),;
					PadR(TRBDP->JC7_TURMA ,TamSX3("JC7_TURMA")[1] ),;
					PadR(TRBDP->JC7_DISCIP,TamSX3("JC7_DISCIP")[1]),;
					Posicione("JAE",1,xFilial("JAE")+TRBDP->JC7_DISCIP,"JAE_DESC"),;					
					PadR(TransForm(TRBDP->JC7_MEDFIM,ACPicture("JC7_MEDFIM")),TamSX3("JC7_MEDFIM")[1]),;
					PadR(TRBDP->JC7_OUTCUR,TamSX3("JC7_OUTCUR")[1]),;
					Posicione("JAH",1,xFilial("JAH")+TRBDP->JC7_OUTCUR,"JAH_DESC"),;
					PadR(TRBDP->JC7_OUTPER,TamSX3("JC7_OUTPER")[1]),;
					PadR(TRBDP->JC7_OUTHAB,TamSX3("JC7_OUTHAB")[1]),;
					PadR(TRBDP->JC7_OUTTUR,TamSX3("JC7_OUTTUR")[1])})

   TRBDP->(dbSkip())
Enddo					
                

DEFINE MSDIALOG oDlg TITLE STR0013 FROM 00,00 TO 250,700 PIXEL  //"Medias para disciplinas em DP"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a ListBox 						                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 15,05 LISTBOX oGet Fields HEADER AcC050TitX3("JC7_CODCUR"),AcC050TitX3("JAH_DESC")  ,AcC050TitX3("JC7_PERLET"),;
									   AcC050TitX3("JC7_HABILI"),AcC050TitX3("JC7_TURMA") ,AcC050TitX3("JC7_DISCIP"),;
									   AcC050TitX3("JAE_DESC")  ,AcC050TitX3("JC7_MEDFIM"),AcC050TitX3("JC7_OUTCUR"),;
									   AcC050TitX3("JAH_DESC")  ,AcC050TitX3("JC7_OUTPER"),AcC050TitX3("JC7_OUTHAB"),;
									   AcC050TitX3("JC7_OUTTUR") SIZE 340,100 NOSCROLL OF oDlg PIXEL	
	
	oGet:SetArray(aDiscDP)
	oGet:bLine := { || {	aDiscDP[oGet:nAt,01],;	// Codigo do Curso
							aDiscDP[oGet:nAt,02],; 	// Descricao Curso
							aDiscDP[oGet:nAt,03],; 	// Periodo Letivo
							aDiscDP[oGet:nAt,04],; 	// Habilitacao   
							aDiscDP[oGet:nAt,05],; 	// Turma      
							aDiscDP[oGet:nAt,06],; 	// Disciplina
							aDiscDP[oGet:nAt,07],; 	// Descricao Discip
							aDiscDP[oGet:nAt,08],; 	// Media Final
							aDiscDP[oGet:nAt,09],; 	// Codigo do curso origem da dp
							aDiscDP[oGet:nAt,10],;	// Descricao curso origem
							aDiscDP[oGet:nAt,11],; 	// Periodo Letivo
							aDiscDP[oGet:nAt,12],;  // Habili    
							aDiscDP[oGet:nAt,13]}} 	// Turma

								
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { || nOpca := 1, oDlg:End()},{ || oDlg:End() },,aButtons) CENTER

TRBDP->(dbCloseArea())

Return                                  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcC050TitX3    ³Autora ³Flavia Monzano   ³Data  ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o título utilizado para o campo no SX3            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo: Campo que sera retornado o Titulo.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAC050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AcC050TitX3(cCampo)
Local cTituCampo  := " "     //Armazena o titulo do campo atraves de consulta ao SX3

If !Empty(cCampo)
         SX3->( dbSetOrder(2) )
         If SX3->(dbSeek(AllTrim(cCampo)))
                   cTituCampo := X3Titulo()
         EndIf
EndIf  
Return(AllTrim(cTituCampo))  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMontDos ºAutor  ³Denis D. Almeida    º Data ³  27/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta Janela diferenciada conforme filtros enviados pelo    º±±
±±º          ³Dossie                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMontDos(cAluno, cCodCur, cPerlet, cHabili, cTurma)

Local aArea      := GetArea()	// Salva ambiente anterior
Local cArqTRB    := "" 			// Tabela temporaria com as notas dos alunos a serem exibidas na GetDados
Local cCodDis    := "" 			// Codigo da disciplina a ser usado como chave de filtro
Local nFaltas    := 0			// Contador de Faltas
Local nInd       := 0			// Indexador de laco For/Next
Local lConceito  := .f.			// Determina se o criterio de avaliacao e conceito
Local aExibe     := {"JBE_NUMRA","JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_HABILI","JBE_DHABIL","JBE_TURMA"}
Local cAlias     := "JBE"
Local _oDlg 					    // Janela de dados
Local aButtons
Local aNotAva	 := {}
Local aEncNot    := {}			// Vetor com a media e situacao final do aluno obtida apos o encerramento de notas automatico
Local nOpc       := 2
Local aPosEnch   := {}
Local lRet       := .T.
Local cCurCons   := ""
Local cPerCons   := ""
Local cHabCons   := ""
Local cTurCons   := ""
Local nAbono     := 0

Local aAvalCampos	:= {}
Local aEditCampos	:= {}
Local cLinhaOk		:= "ACAC050LOK"
Local cFindKey
Local nAvalPos, nNota
Local nC1, nC2, nC3
Local _aHeader	:= {}
Local _aCols	:= {}
Local lOk		:= .f.
Local lTemFalta := .F.
Local lTemNota  := .F.
Local lSeq 		:= JBE->( FieldPos("JBE_SEQ") ) > 0
Local nRecJBE	:= 0
Local lJBEAtivo := .F.

Private aAvaliacoes	:= {}

Private aSx3Box    := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Private cCadastro := STR0017		 //"Consulta de Notas/Médias por Aluno"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() //"devolve o tamanho da tela atualmente no micro do usuario"
Private	aRotina   := { 	{ "", "", 0, 2 }, { "", "", 0, 2 } }

if Empty(cCodCur)
	MsgAlert(STR0019)
	Return
end

Aadd( _aHeader, { STR0030, "ANO", 		"9999", 4, 0, "", "", "N", "", "", "", "", "", "", "", "" } ) //"Ano"
Aadd( _aHeader, { STR0031, "PERIODO",	"@!",2, 0, "", "", "C", "", "", "", "", "", "", "", "" } ) //"Per.Letivo"
Aadd( _aHeader, { STR0037, "TURMA",		"",3, 0, "", "", "C", "", "", "", "", "", "", "", "" } ) //"Turma"
Aadd( _aHeader, { STR0020, "DISCIPLINA",	"",	15, 0, "", "", "C", "", "", "", "", "", "", "", "" } ) //"Disciplina"
Aadd( _aHeader, { STR0021, "DESCRICAO",	"", 80, 0, "", "", "C", "", "", "", "", "", "", "", "" } ) //Descricao da disciplina 
Aadd( _aHeader, { STR0041, "JUSTIFICA","", 80, 0, "ACAC050LOK()", "", "M", "", "", "", "", "", "", "", "" } ) //"Justificativa"

if Empty(cAluno)
	Aviso(STR0015,STR0042,{STR0043}) //"Aviso!"###"Campo RA de preenchimento Obrigatório !"###"Ok"
	Return
endif

INCLUI := .F.

JBE->( dbSetOrder(1) ) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA+JBE_SEQ
JBE->( dbSeek( xFilial("JBE")+cAluno+cCodCur+cPerlet+cHabili+cTurma ) )
while JBE->( !EoF() ) .and. xFilial("JBE")+cAluno+cCodCur+cPerlet+cHabili+cTurma == JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA)
	nRecJBE := JBE->( Recno() )
	JBE->( dbSkip() )
end
JBE->( dbGoTo(nRecJBE) )

lJBEAtivo := JBE->JBE_ATIVO == "1"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe apont. de notas ou faltas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBS->( dbSetOrder(2) ) //JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
lTemNota := JBS->(dbSeek(xFilial("JBS")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA) )

if !lTemNota
	JCH->(dbSetOrder(2)) //JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP
	lTemFalta := JCH->(dbSeek(xFilial("JCH")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
endif

//Nao tem apontamento de notas ou faltas para mostrar
if !lTemFalta .and. !lTemNota
	MsgAlert(STR0048) //"Não existe apontamento de notas e faltas para este aluno."
	Return
endif

if lJBEAtivo
	// Verifica se existem Compartilhamentos de Curso
	if JBE->( FieldPos("JBE_OUTCUR") ) > 0
		cCurCons := iif(!Empty(JBE->JBE_OUTCUR),JBE->JBE_OUTCUR,JBE->JBE_CODCUR)
	else
		cCurCons := JBE->JBE_CODCUR
	endif
	if JBE->( FieldPos("JBE_OUTPER") ) > 0
		cPerCons := iif(!Empty(JBE->JBE_OUTPER),JBE->JBE_OUTPER,JBE->JBE_PERLET)
	else
		cPerCons := JBE->JBE_PERLET
	endif
	if JBE->( FieldPos("JBE_OUTHAB") ) > 0
		cHabCons := iif(!Empty(JBE->JBE_OUTHAB),JBE->JBE_OUTHAB,JBE->JBE_HABILI)
	else
		cHabCons := JBE->JBE_HABILI
	endif
	if JBE->( FieldPos("JBE_OUTTUR") ) > 0
		cTurCons := iif(!Empty(JBE->JBE_OUTTUR),JBE->JBE_OUTTUR,JBE->JBE_TURMA)
	else
		cTurCons := JBE->JBE_TURMA
	endif
else
	cCurCons := JBE->JBE_CODCUR
	cPerCons := JBE->JBE_PERLET
	cHabCons := JBE->JBE_HABILI
	cTurCons := JBE->JBE_TURMA
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe Conceito para a Avaliação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A050Concei(@lConceito)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela JAR para busca de informações relativas ao Curso que devem fazer parte - do esquema de montagem da GetDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->( dbSetOrder(1) )
JAR->( dbSeek(xFilial("JAR")+cCurCons+cPerCons+cHabCons) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona JBQ(Curso X Avaliacoes) para apurar numero de avaliacoes para o curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBQ->( dbSetOrder(1) )
JBQ->( dbSeek(xFilial("JBQ")+cCurCons+cPerCons+cHabCons) )

SX3->( dbSetOrder(2) )
SX3->( dbSeek("JBS_NOTA") )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera colunas referentes as notas na GetDados usando a descricao de cada ³
//³ Avaliacao como titulo destas.											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !JBQ->(Eof()) .and. ;
	( JBQ->JBQ_FILIAL+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI == xFilial("JBQ")+cCurCons+cPerCons+cHabCons )

	if ( nAvalPos := AScan( aAvaliacoes, { |x| Upper(x[1]) == Upper( Alltrim( JBQ->JBQ_DESC ) ) } ) ) == 0
		AAdd( aAvaliacoes,;
		{ Alltrim( Left( AllTrim(JBQ->JBQ_DESC),1) + Lower(PadR(Substr(AllTrim(JBQ->JBQ_DESC),2),TamSx3("JBQ_DESC")[1]))), { JBQ->JBQ_CODAVA } } )
		AAdd( aAvalCampos, "NOTA_" + JBQ->JBQ_CODAVA )
		
		Aadd( _aHeader, { ;
			Left( AllTrim(JBQ->JBQ_DESC),1) + Lower(PadR(Substr(AllTrim(JBQ->JBQ_DESC),2),TamSx3("JBQ_DESC")[1])),;
			"NOTA_" + JBQ->JBQ_CODAVA,;
			Iif( lConceito, "!", "99.99" ),;
			Iif( lConceito, 1, SX3->X3_TAMANHO ),;
			Iif( lConceito, 0, SX3->X3_DECIMAL ),;
			"ACAC050LOK()",;
			"",;	//X3_USADO
			Iif( lConceito, "C", "N" ),;
			"",;	//X3_F3
			"",;	//X3_CONTEXT
			"",;	//X3_CBOX
			"",;	//X3_RELACAO
			".F.",;	//X3_WHEN
			"",;	//X3_VISUAL
			"",;	//X3_VLDUSER
			"" } )  //"Abono de Faltas"
	else
		if AScan( aAvaliacoes[nAvalPos,2], JBQ->JBQ_CODAVA ) == 0
			AAdd( aAvaliacoes[nAvalPos,2], JBQ->JBQ_CODAVA )
		end
	end	
	
	JBQ->( dbSkip() )
Enddo
	
	
//Aadd( _aHeader,{ STR0022, "FALTAS", "999", 3, 0, "", "", "N", "", "", "", "", "ACAC050LOK()", "", "", "" } )  //"Faltas"
Aadd( _aHeader,{ STR0022, "FALTAS", "999", 3, 0, "", "", "N", "", "", "", "", "", "", "", "" } )  //"Faltas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciiona à Consulta de Notas e Faltas a Coluna Abono de Faltas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JCH->( FieldPos("JCH_ABNQTD") ) > 0
//	Aadd( _aHeader,{ "Abono/Faltas", "ABONO_FALTAS", "999", 3, 0, "", "", "N", "", "", "", "", "ACAC050LOK()", "", "", "" } )  //"Abono de Faltas"
	Aadd( _aHeader,{ STR0040, "ABONO_FALTAS", "999", 3, 0, "", "", "N", "", "", "", "", "", "", "", "" } )  //"Abono de Faltas" //"Abono/Faltas"
endif

Aadd( _aHeader,{ STR0023, "MEDIA", Iif( lConceito, "!", "999.99" ),	Iif( lConceito, 1, 5 ),	Iif( lConceito, 0, 2 ),	"",	"", Iif( lConceito, "C", "N" ),	"",	"", "",	"", "", "",	"", "" } )  //"Média Final"
Aadd( _aHeader,{ STR0024, "SITUACAO", "", 1, 0, "", "", "C", "", "", "", "", "", "", "", "" } )  //"Situacao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pesquisa por Notas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBS->( dbSetOrder(2) ) //JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo que o Aluno não tenha Notas apontadas, lista disciplinas baseando-se na Grade do mesmo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAS->(dbSetOrder(2))

cQuery := "select distinct "
cQuery += "       JBL_CODDIS, JAE_DESC "
cQuery += "  from "
cQuery += RetSQLName("JBL")+" JBL, "
cQuery += RetSQLName("JAE")+" JAE, "
cQuery += RetSQLName("JAS")+" JAS, "
cQuery += RetSQLName("JA3")+" JA3, "
cQuery += RetSQLName("JA4")+" JA4, "
cQuery += RetSQLName("JA5")+" JA5 "
cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JA3_FILIAL = '"+xFilial("JA3")+"' "
cQuery += "   and JA4_FILIAL = '"+xFilial("JA4")+"' "
cQuery += "   and JA5_FILIAL = '"+xFilial("JA5")+"' "
cQuery += "   and JBL_CODCUR = '"+cCurCons+"' "
cQuery += "   and JBL_PERLET = '"+cPerCons+"' "
cQuery += "   and JBL_HABILI = '"+cHabCons+"' "
cQuery += "   and JBL_TURMA  = '"+cTurCons+"' "
cQuery += "   and JAE_CODIGO = JBL_CODDIS "
cQuery += "   and JAS_CODCUR = JBL_CODCUR "
cQuery += "   and JAS_PERLET = JBL_PERLET "
cQuery += "   and JAS_HABILI = JBL_HABILI "
cQuery += "   and JAS_CODDIS = JBL_CODDIS "
cQuery += "   and JA3_CODLOC = JBL_CODLOC "
cQuery += "   and JA4_CODLOC = JBL_CODLOC "
cQuery += "   and JA4_CODPRE = JBL_CODPRE "
cQuery += "   and JA5_CODLOC = JBL_CODLOC "
cQuery += "   and JA5_CODPRE = JBL_CODPRE "
cQuery += "   and JA5_ANDAR  = JBL_ANDAR "
cQuery += "   and JA5_CODSAL = JBL_CODSAL "
cQuery += "   and JBL.D_E_L_E_T_ <> '*' "
cQuery += "   and JAE.D_E_L_E_T_ <> '*' "
cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
cQuery += "   and JA3.D_E_L_E_T_ <> '*' "
cQuery += "   and JA4.D_E_L_E_T_ <> '*' "
cQuery += "   and JA5.D_E_L_E_T_ <> '*' "

if Select("TNOT50") > 0
	TNOT50->( dbCloseArea() )
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TNOT50", .F., .F. )

dbSelectArea("JCH")
dbSelectArea("JBS")
dbSelectArea("JC7")	// Itens do Aluno x Grade Curricular

JCH->(dbSetOrder(2)) //JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP
JBS->( dbSetOrder(2) ) //JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
JC7->( dbSetOrder(1) )	// RA + Curso + Periodo Letivo + Turma + Disciplina

While TNOT50->( !eof() )
	
	cCodDis  := TNOT50->JBL_CODDIS
	
	//Verifica se existe Falta apontada para a disciplina
	lTemFalta := JCH->(dbSeek(xFilial("JCH")+cAluno+cCurCons+cPerCons+cHabCons+cTurCons+cCodDis))
	
	//Verifica se existe Nota apontada para a disciplina
	lTemNota := JBS->(dbSeek(xFilial("JBS")+cAluno+cCurCons+cPerCons+cHabCons+cTurCons+cCodDis) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JC7 (Itens do Aluno x Grade Curricular) para pegar a media e a ³
	//³ situacao do aluno													  			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JC7->( dbSeek(xFilial("JC7")+cAluno+cCurCons+cPerCons+cHabCons+cTurCons+cCodDis) )
	
	if lTemFalta .or. lTemNota
	
		AADD(_aCols,Array(Len(_aHeader)+5))
			
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "ANO"})]			:= Posicione("JAR",1,xFilial("JAR")+cCurCons+cPerCons+cHabCons,"JAR_ANOLET")
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "PERIODO"})]		:= Posicione("JAR",1,xFilial("JAR")+cCurCons+cPerCons+cHabCons,"JAR_PERLET")
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "TURMA"})]			:= cTurCons
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "DISCIPLINA"})]		:= cCodDis
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "DESCRICAO"})]		:= Posicione("JAE",1,xFilial("JAE")+cCodDis,"JAE_DESC")
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "JUSTIFICA"})]		:= ""
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "MEDIA" })] 		:= Iif(lConceito,"",0)
		
		for nC1 := 1 to Len( aAvalCampos )	
			_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == aAvalCampos[nC1] })] := Iif( lConceito, "", 0 )
		next
		
		_aCols[Len(_aCols)][Len(_aHeader) + 1] := ""
		_aCols[Len(_aCols)][Len(_aHeader) + 2] := ""
		_aCols[Len(_aCols)][Len(_aHeader) + 3] := .F.
		_aCols[Len(_aCols)][Len(_aHeader) + 5] := .F.
		
		nFaltas := 0 
		nAbono  := 0
		
		if lTemFalta
			While xFilial("JCH")+JC7->JC7_NUMRA+cCurCons+cPerCons+cHabCons+cTurCons+JC7->JC7_DISCIP == JCH->JCH_FILIAL+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP .and. ! JCH->(eof())
				If ! JCH->JCH_TIPO == "2"
					nFaltas += JCH->JCH_QTD
					//Adiciona valor Total do Abono de Faltas para a Disciplina em questão
					if JCH->( FieldPos("JCH_ABNQTD") ) > 0
						nAbono += JCH->JCH_ABNQTD                           
					endif
				EndIf
				
				JCH->(DbSkip())
			EndDo
		endif
		
		if lTemNota
			While !JBS->(Eof()) .and. ;
				( JBS->JBS_FILIAL+JBS->JBS_NUMRA+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JBS->JBS_CODDIS == ;
				xFilial("JBS")+JBE->JBE_NUMRA+cCurCons+cPerCons+cHabCons+cTurCons+cCodDis )
				
				_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "JUSTIFICA"})] 	:= if( Empty(JBS->JBS_CODMOT),"",MSMM(JBS->JBS_CODMOT))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa o encerramento de notas para o aluno se necessario. Se nao for o caso, mantem a media e situacao ³
				//³ final. Caso contratio, processa o encerramento e atualiza a media e situacao final.                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aEncNot := ACEncNota( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_MEDFIM, JC7->JC7_MEDCON, JC7->JC7_SITUAC )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava notas correspondentes a avaliacao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if ( nAvalPos := AScan( aAvaliacoes, { |x| AScan( x[2], JBS->JBS_CODAVA ) > 0 } ) ) > 0
					_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "NOTA_" + aAvaliacoes[nAvalPos,2,1] })] := Iif(lConceito,JBS->JBS_CONCEI,JBS->JBS_NOTA)
				endif
				
				_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "MEDIA" })] := Iif(lConceito,aEncNot[1,2],aEncNot[1,1])
				
				_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "SITUACAO"})] := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] == aEncNot[1,3] } )][3] )
				_aCols[Len(_aCols)][Len(_aHeader) + 1] := JBS->JBS_CODAVA
				_aCols[Len(_aCols)][Len(_aHeader) + 2] := JBS->JBS_HABILI
				_aCols[Len(_aCols)][Len(_aHeader) + 3] := .F.
				_aCols[Len(_aCols)][Len(_aHeader) + 5] := .F.
				
				JBS->(dbSkip())
			End
		else
			_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "MEDIA" })] := Iif(lConceito,JC7->JC7_MEDCON,JC7->JC7_MEDFIM)
			_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "SITUACAO"})] := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] == JC7->JC7_SITUAC } )][3] )
		endif
		
		_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "FALTAS"})] := nFaltas
		
		//Abono de Faltas
	 	if JCH->( FieldPos("JCH_ABNQTD") ) > 0
			_aCols[Len(_aCols)][AScan(_aHeader,{|x| x[2] == "ABONO_FALTAS"})] := nAbono
		endif
		
	endif
	
	TNOT50->(dbSkip())
Enddo

lRet := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 315,  60, .t., .f. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

aButtons := { { 'PROJETPMS', ;
	{ || ACAC050Faltas( ;
		JBE->JBE_NUMRA,;
		JBE->JBE_CODCUR,;
		oGetd:aCols[oGetd:nAt][AScan(oGetd:aHeader,{|x| x[2] == "PERIODO"})],;
		JBE->JBE_HABILI,;
		JBE->JBE_TURMA,;
		oGetd:aCols[oGetd:nAt][AScan(oGetd:aHeader,{|x| x[2] == "DISCIPLINA"})],;
		oGetd:aCols[oGetd:nAt][Len(oGetd:aHeader) +1] ) }, STR0044, STR0022 }} //"Faltas e abonos"###"Faltas"

DEFINE MSDIALOG _oDlg TITLE cCadastro From aSize[7],0 to aSize[6]-Iif(aSize[6]> 600, 40,10),aSize[5]-Iif(aSize[5]> 1000,370,150) of oMainWnd PIXEL
aPosEnch := {,,(_oDlg:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela

RegToMemory("JBE",.f.)

EnChoice( "JBE",, nOpc,,,,aExibe,aPosEnch,, , , , , , ,.T. )

if lJBEAtivo
	aEditCampos := AClone( aAvalCampos )
	AAdd( aEditCampos, "JUSTIFICA" )
endif

oGetd := MsNewGetDados():NEW( ;
	80,;
	aPosObj[2,2],;
	aPosObj[2,3] - iif( aSizeAut[5] > 1000,30,15 ),;
	aPosObj[2,4] - iif( aSizeAut[6] > 700,210,100 ),;
	0,;
	"if(oGetd:aCols[oGetd:nAt,Len(oGetd:aHeader)+3] .and. empty(oGetd:aCols[oGetd:nAt,AScan(oGetd:aHeader,{|x| x[2] == 'JUSTIFICA'})]),.f.,.t.)",;
	,;
	,;
	aEditCampos,;
	0,;
	99,;
	,;
	,;
	,;
	_oDlg,;
	_aHeader,;
	_aCols) 			
	
ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar( _oDlg,{|| lOk := .t., _oDlg:End() },{||_oDlg:End()},,aButtons) center

if ( lOk )
	dbSelectArea("JBS")	
	dbSetOrder(2)

	for nC1 := 1 to len( _aCols )
		for nC2 := 1 to Len( aAvaliacoes )
			if !( _aCols[nC1,AScan(_aHeader,{|x| x[2] == "NOTA_" + aAvaliacoes[nC2,2,1] })] == ;
				oGetd:aCols[nC1,AScan(_aHeader,{|x| x[2] == "NOTA_" + aAvaliacoes[nC2,2,1] })])
				
				cFindKey := xFilial("JBS") + cAluno + cCodCur
				cFindKey += _aCols[nC1,AScan(_aHeader,{|x| x[2] == "PERIODO" })]
				cFindKey += _aCols[nC1,Len(_aHeader) + 2]
				cFindKey += _aCols[nC1,AScan(_aHeader,{|x| x[2] == "TURMA" })]
				cFindKey += _aCols[nC1,AScan(_aHeader,{|x| x[2] == "DISCIPLINA" })]
				
				for nC3 := 1 to Len( aAvaliacoes[nC2,2] )
					nNota := oGetd:aCols[nC1,AScan(_aHeader,{|x| x[2] == "NOTA_" + aAvaliacoes[nC2,2,nC3] })]

					If ExistBlock("ACAA290A")
						nNota := U_ACAA290A(nNota) // Criterios de arredondamento
					EndIf

					dbSelectArea("JBS")
					
					if JBS->( dbSeek( cFindKey + aAvaliacoes[nC2,2,nC3] ) )

						RecLock("JBS",.f.)
						JBS->JBS_NOTA := nNota

						if Empty( JCH->JCH_MEMO1 )
							MSMM(, TamSX3("JBS_MOTALT")[1],, oGetd:aCols[ nC1, AScan( _aHeader,{|x| x[2] == "JUSTIFICA" } ) ], 1,,, "JBS", "JBS_CODMOT")
						else
							MSMM(JBS->JBS_CODMOT, TamSX3("JBS_MOTALT")[1],, oGetd:aCols[ nC1, AScan( _aHeader,{|x| x[2] == "JUSTIFICA" } ) ], 1,,, "JBS", "JBS_CODMOT")
						end

						JBS->(MsUnLock())
						
						Processa( { || AcaCalcMedia(JBS->JBS_CODCUR, JBS->JBS_PERLET, JBS->JBS_HABILI, JBS->JBS_TURMA, JBS->JBS_CODDIS, {{JBS->JBS_NUMRA,JBS->JBS_OUTRAT}}, Posicione("JBQ",1,xFilial("JBQ")+JBS->JBS_CODCUR+JBS->JBS_PERLET,"JBQ_TIPO"),.F.,2) }, "Calculando a média" )
						
						RecLock( "JD7", .T. )
						
						JD7->JD7_FILIAL := xFilial( "JD7" )
						JD7->JD7_CODCUR := JBS->JBS_CODCUR
						JD7->JD7_PERLET := JBS->JBS_PERLET
						JD7->JD7_HABILI := JBS->JBS_HABILI
						JD7->JD7_TURMA  := JBS->JBS_TURMA
						JD7->JD7_CODDIS := JBS->JBS_CODDIS
						JD7->JD7_CODAVA := JBS->JBS_CODAVA
						JD7->JD7_MATPRF := JBS->JBS_MATPRF
						JD7->JD7_NUMRA  := JBS->JBS_NUMRA
						JD7->JD7_DTALTE := MsDate()
						JD7->JD7_HORA   := Time()
						JD7->JD7_NOTA   := nNota
						JD7->JD7_SITUAC := JBE->JBE_SITUAC
						JD7->JD7_COMPAR := JBS->JBS_COMPAR
						JD7->JD7_DTCHAM := JBS->JBS_DTCHAM
						JD7->JD7_OUTRAT := JBS->JBS_OUTRAT
						JD7->JD7_USUA   := SubStr(cUsuario,7,15)
//						JD7->JD7_ATIVID	:= cCodAti
						
						MSMM(,TamSx3("JD7_MOTALT")[1],, oGetd:aCols[ nC1, AScan( _aHeader,{|x| x[2] == "JUSTIFICA" } ) ],1,,,"JD7","JD7_CODMOT")

						JD7->( MsUnlock() )
					end
				next
			end
		next
	next
end

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAC050LOK   ºAutor  ³Yale Amorim      º Data ³  07/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida as linhas da MSNewGetDados()                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACMontDos()                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAC050LOK()
Local lRet := .f.
Local _PERLET, _DISCIP, _CODAVA
Local lConcei := .F.

//Verifica se o criterio de avaliacao do curso eh conceito
A050Concei(@lConcei)

if ( ReadVar() == "M->JCH_QTD" ) .or. ( ReadVar() == "M->JCH_ABNQTD" )
	lRet := Positivo()
	if empty( oGetDNFalta:aCols[oGetDNFalta:nAt,AScan(oGetDNFalta:aHeader,{|x| x[2] == "JCH_JUSTIF" } )])
		MsgAlert(STR0045,STR0041) //"É obrigatório o preenchimento do campo de justificativa na alteração de faltas ou abono para o aluno."###"Justificativa"
		lRet := .f.
	endif
	if lRet
		oGetDNFalta:aCols[oGetDNFalta:nAt,Len(oGetDNFalta:aHeader) + 3] := .t.
	endif
else
	_PERLET := oGetd:aCols[oGetd:nAt][AScan(oGetd:aHeader,{|x| x[2] == "PERIODO"})]
	_DISCIP := oGetd:aCols[oGetd:nAt][AScan(oGetd:aHeader,{|x| x[2] == "DISCIPLINA"})]
	_CODAVA := oGetd:aCols[oGetd:nAt][Len(oGetd:aHeader) +1]

	if ( lRet := !( ReadVar() == "M->JUSTIFICA" ) )
		if !lConcei
			lRet := &(ReadVar()) <= 10 .and. Positivo()
		endif
	endif
		
	if empty( oGetd:aCols[oGetd:nAt,AScan(oGetd:aHeader,{|x| x[2] == "JUSTIFICA" } )])
		MsgAlert(STR0046,STR0041) //"É obrigatório o preenchimento do campo de justificativa na alteração da nota do aluno."###"Justificativa"
		lRet := .f.
	endif
	
	if lRet
		oGetd:aCols[oGetd:nAt,AScan(oGetd:aHeader,{|x| x[2] == "MEDIA"})] := 0
		oGetd:aCols[oGetd:nAt,AScan(oGetd:aHeader,{|x| x[2] == "SITUACAO"})] := Space(Len(oGetd:aCols[oGetd:nAt,AScan(oGetd:aHeader,{|x| x[2] == "SITUACAO"})]))
		oGetd:aCols[oGetd:nAt,Len(oGetd:aHeader) + 3] := .t.
	endif
endif
	
return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAC050FaltasºAutor  ³Yale Amorim      º Data ³  07/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Janela de edicao das faltas                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACMontDos()                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAC050Faltas( _NUMRA, _CODCUR, _PERLET, _HABILI, _TURMA, _DISCIP, _CODAVA )
Local oDlg2
Local lRet := .t., lOK := .f.
Local aEditCampos := {"JCH_JUSTIF", "JCH_QTD", "JCH_ABNQTD" }
Local _aHeader := {}, _aCols   := {}
Local cFindKey
Local nC, nFaltas := nAbonos := 0

Private nQtdMax := 0		// Numero maximo de faltas que pode ser apontado
Private oGetDNFalta

SX3->( dbSetOrder(2) )

SX3->( dbSeek("JCH_DATA") )
Aadd( _aHeader,{ ;
	AllTrim(X3Titulo()),;
	"JCH_DATA",;
	SX3->X3_PICTURE,;
	SX3->X3_TAMANHO,;
	SX3->X3_DECIMAL,;
	"",;
	"",;
	SX3->X3_TIPO,;
	"",;
	"",;
	"",;
	"",;
	"",;
	"",;
	"" } )  //"Data"

SX3->( dbSeek("JCH_JUSTIF") )
Aadd( _aHeader, { ;
	AllTrim(X3Titulo()),;
	"JCH_JUSTIF",;
	SX3->X3_PICTURE,;
	SX3->X3_TAMANHO,;
	SX3->X3_DECIMAL,;
	"",;
	"",;
	SX3->X3_TIPO,;
	"",;
	"",;
	"",;
	"",;
	"",;
	"",;
	"" } )  //"Data"

SX3->( dbSeek("JCH_QTD") )
Aadd( _aHeader, { ;
	AllTrim(X3Titulo()),;
	"JCH_QTD",;
	SX3->X3_PICTURE,;
	SX3->X3_TAMANHO,;
	SX3->X3_DECIMAL,;
	"ACAC050LOK() .and. AC590VlQtd()",;
	SX3->X3_USADO,;
	SX3->X3_TIPO,;
	"",;
	"",;
	"",;
	"",;
	"(nQtdMax := oGetDNFalta:aCols[oGetDNFalta:nAt,Len(oGetDNFalta:aHeader)+1])>-1000",;
	"",;
	"",;
	"" } )  //"Qtd"

if JCH->( FieldPos("JCH_ABNQTD") ) > 0
	Aadd( _aHeader, { ;
		STR0040,; //"Abono/Faltas"
		"JCH_ABNQTD",;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		"ACAC050LOK()",;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		"",;
		"",;
		"",;
		"",;
		"(nQtdMax := oGetDNFalta:aCols[oGetDNFalta:nAt,Len(oGetDNFalta:aHeader)+1])>-1000",;
		"",;
		"",;
		"" } )  //"Abono de Faltas"
endif

dbSelectArea("JCH")
JCH->( dbSetOrder(1))
JCH->( dbSeek( xFilial("JCH") + _NUMRA + _CODCUR + _PERLET + _HABILI + _TURMA  ))

While !JCH->(Eof()) .and. ;
	( JCH->JCH_FILIAL + JCH->JCH_NUMRA + JCH->JCH_CODCUR + JCH->JCH_PERLET + JCH->JCH_HABILI + JCH->JCH_TURMA == ;
	xFilial("JCH") + _NUMRA + _CODCUR + _PERLET + _HABILI + _TURMA )

	If  !(JCH->JCH_TIPO == "2") .and. (JCH->JCH_DISCIP == _DISCIP )
		AADD( _aCols, Array( Len( _aHeader ) + 5 ) )
		_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_DATA"})] := JCH->JCH_DATA
		_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_JUSTIF"})] := if( Empty(JCH->JCH_MEMO1),"",MSMM(JCH->JCH_MEMO1))
		_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_QTD"})] := JCH->JCH_QTD
		
		if JCH->( FieldPos("JCH_ABNQTD") ) > 0
			_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_ABNQTD"})] := JCH->JCH_ABNQTD
		endif

		if JCG->(dbSeek(xFilial("JCG") + _CODCUR + _PERLET + _HABILI + _TURMA + DTOS(JCH->JCH_DATA) + _DISCIP))
			// Verifica quantas faltas podem ser apontadas no maximo
			if JCG->JCG_TIPO == "1"			// Diario
				nQtdMax := Len(ACAulas( JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_TURMA, JCG->JCG_HABILI, JCG->JCG_DISCIP, JCG->JCG_DATA, JCG->JCG_DATA, if( Type( "JCG->JCG_SUBTUR" ) == "C", JCG->JCG_SUBTUR, nil ),,,,JCG->JCG_TIPO ))
			elseif JCG->JCG_TIPO == "2"		// Mensal
				nQtdMax := ACAulasMes( JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_TURMA, JCG->JCG_HABILI, JCG->JCG_DISCIP, JCG->JCG_DATA, if( Type( "JCG->JCG_SUBTUR" ) == "C", JCG->JCG_SUBTUR, nil ) )
			else							// Periodo letivo e Avaliacao
				nQtdMax := Len(ACAulas( JCG->JCG_CODCUR, JCG->JCG_PERLET, JCG->JCG_TURMA, JCG->JCG_HABILI, JCG->JCG_DISCIP,,, if( Type( "JCG->JCG_SUBTUR" ) == "C", JCG->JCG_SUBTUR, nil ),,,,JCG->JCG_TIPO))
			endif
		end
		                                               '
		_aCols[Len(_aCols)][Len(_aHeader) + 1] := nQtdMax
		_aCols[Len(_aCols)][Len(_aHeader) + 3] := .F.
		_aCols[Len(_aCols)][Len(_aHeader) + 5] := .F.
	EndIf
	
	dbSelectArea("JCH")
	JCH->(DbSkip())
EndDo

INCLUI := .F.

if Len(_aCols) > 0
	ALTERA := .T.
else
	ALTERA := .F.
	AADD( _aCols, Array( Len( _aHeader ) + 5 ) )
	_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_DATA"})] := CToD("/")
	_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_JUSTIF"})] := ""
	_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_QTD"})] := 0
	_aCols[Len(_aCols)][Len(_aHeader) + 1] := 0
	_aCols[Len(_aCols)][Len(_aHeader) + 3] := .F.
	_aCols[Len(_aCols)][Len(_aHeader) + 5] := .F.
		
	if JCH->( FieldPos("JCH_ABNQTD") ) > 0
		_aCols[Len(_aCols)][AScan( _aHeader,{|x| x[2] == "JCH_ABNQTD"})] := 0
	endif
	
	aEditCampos := {}
end

DEFINE MSDIALOG oDlg2 TITLE STR0044 FROM 00,00 TO 250,410 PIXEL  //"Faltas e abonos"

oGetDNFalta := MsNewGetDados():NEW( ;
	15,;
	5,;
	120,;
	200,;
	0,;
	"if(oGetDNFalta:aCols[oGetDNFalta:nAt,Len(oGetDNFalta:aHeader)+3] .and. empty(oGetDNFalta:aCols[oGetDNFalta:nAt,AScan(oGetDNFalta:aHeader,{|x| x[2] == 'JCH_JUSTIF' } )]),.f.,.t.)",;
	,;
	,;
	aEditCampos,;
	,;
	99,;
	,;
	,;
	,;
	oDlg2,;
	_aHeader,;
	_aCols) 			
	
ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2, { || lOk := .t., oDlg2:End() }, { || oDlg2:End() } ) CENTER

if lOk
	M->JCG_CODCUR	:= _CODCUR
	M->JCG_PERLET	:= _PERLET
	M->JCG_HABILI	:= _HABILI
	M->JCG_TURMA	:= _TURMA
	M->JCG_DISCIP	:= _DISCIP
	
	for nC := 1 to Len ( _aCols )
		cFindKey := xFilial("JCH") + _NUMRA + _CODCUR + _PERLET + _HABILI + _TURMA
		cFindKey += DtoS( _aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_DATA" } ) ] )
		cFindKey += _DISCIP
		
		nFaltas += oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_QTD" } ) ]
		
		if JCH->( FieldPos("JCH_ABNQTD") ) > 0
			nAbonos += oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_ABNQTD" } ) ]
		end
		
		if JCH->( dbSeek(  cFindKey ) )
			if !( _aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_QTD" } ) ] == oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_QTD" } ) ] ) .or. ;
				!( _aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_ABNQTD" } ) ] == oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_ABNQTD" } ) ] )
				M->JCG_DATA		:= oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_DATA" } ) ]
				RecLock("JCH",.f.)
				JCH->JCH_QTD 	:= oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_QTD" } ) ]

				if JCH->( FieldPos("JCH_ABNQTD") ) > 0
					JCH->JCH_ABNQTD	:= oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_ABNQTD" } ) ]
				end
								
				if Empty( JCH->JCH_MEMO1 )
					MSMM(, TamSX3("JCH_JUSTIF")[1],, oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_JUSTIF" } ) ], 1,,, "JCH", "JCH_MEMO1")
				else
					MSMM(JCH->JCH_MEMO1, TamSX3("JCH_JUSTIF")[1],, oGetDNFalta:aCols[ nC, AScan( _aHeader,{|x| x[2] == "JCH_JUSTIF" } ) ], 1,,, "JCH", "JCH_MEMO1")
				end
				
				MsUnLock("JCH")
				A590HisFaltas( 2, .f., "2" )
			end
		end
		
	next
	
	oGetd:aCols[oGetd:nAt][AScan(oGetd:aHeader,{|x| x[2] == "FALTAS"})] := nFaltas
	
	if JCH->( FieldPos("JCH_ABNQTD") ) > 0
		oGetd:aCols[oGetd:nAt][AScan(oGetd:aHeader,{|x| x[2] == "ABONO_FALTAS"})] := nAbonos
	end
end

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACC50NtPrv³ Autor ³ Alberto Deviciente    ³ Data ³ 24/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consulta notas das avaliacoes para a disciplina selecionada ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACC50NtPrv( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do RA do aluno                              ³±±
±±³          ³ ExpC2 = Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 = Periodo letivo do curso                            ³±±
±±³          ³ ExpC4 = Habilitacao do curso                               ³±±
±±³          ³ ExpC4 = Turma em que o aluno cursando                      ³±±
±±³          ³ ExpC5 = Disciplina                                         ³±±
±±³          ³ ExpC6 = Media final                                        ³±±
±±³          ³ ExpL6 = Indica se a nota do curso eh de conceito           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAC050Man                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                 
Function ACC50NtPrv(cNumra, cCodCur, cPerlet, cHabili, cTurma, cDiscip, cMedFin, lConceito)
Local aNtPrv := {}    
Local cDescCur := Posicione( "JAH", 1, xFilial( "JAH" ) + cCodCur, "JAH_DESC" )  
Local cDescHab := Posicione( "JDK", 1, xFilial( "JDK" ) + cHabili, "JDK_DESC" )      
Local cDescDis := Posicione( "JAE", 1, xFilial( "JAE" ) + cDiscip, "JAE_DESC" )

//Faz a validacao quando o aCols estiver em branco.
if cDiscip == ""
	Aviso( STR0015, STR0034, {STR0043}) //"Aviso!"###"Não existe lançamento de Notas para o Aluno em questão!"###"Ok"
	Return
endif

DEFINE MSDIALOG oDlg TITLE STR0035 FROM 00,00 TO 410,700 PIXEL  //"Notas das Avaliações"
@ 12,05 TO 97,348 LABEL "" OF oDlg PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo e descricao do curso no qual o aluno fez a avaliacao da disciplina selecionada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 020,008 SAY STR0036		SIZE  50,07 OF oDlg PIXEL  		//"Curso Discip."
@ 018,053 MSGET cCodCur     SIZE  35,10 OF oDlg PIXEL WHEN .F.
@ 018,090 MSGET cDescCur    SIZE 255,10 OF oDlg PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Periodo Letivo do Curso  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 035,008 SAY 	STR0031 	SIZE  50,07 OF oDlg PIXEL  			//"Per. Letivo"
@ 033,053 MSGET cPerlet     SIZE  15,10 OF oDlg PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄ¿
//³ Turma  ³
//ÀÄÄÄÄÄÄÄÄÙ
@ 035,090 SAY 	STR0037     SIZE   50,07 OF oDlg PIXEL  		//"Turma"
@ 033,110 MSGET cTurma   	SIZE   15,10 OF oDlg PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao da Habilitacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 050,008 SAY 	STR0038     SIZE   50,07 OF oDlg PIXEL //"Habilitação"
@ 048,053 MSGET cHabili   	SIZE   35,10 OF oDlg PIXEL WHEN .F.
@ 048,090 MSGET cDescHab   	SIZE  255,10 OF oDlg PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao da Disciplina.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 065,008 SAY 	STR0020     SIZE   50,07 OF oDlg PIXEL  //"Disciplina"
@ 063,053 MSGET cDiscip   	SIZE   50,10 OF oDlg PIXEL WHEN .F.
@ 063,105 MSGET cDescDis   	SIZE  240,10 OF oDlg PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Media final da disciplina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 080,008 SAY 	STR0023		SIZE   50,07 OF oDlg PIXEL  //"Media Final"
@ 078,053 MSGET Transform(cMedFin, "999.99")   SIZE   15,10 OF oDlg PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do LISTBOX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 100,05 LISTBOX oGet Fields HEADER STR0025, STR0028 SIZE 342,105 OF oDlg PIXEL //"Avaliação"###"Nota" 


JBQ->( dbSetOrder(1) )	// RA + Curso + Periodo Letivo
if JBQ->( dbSeek(xFilial("JBQ")+cCodCur+cPerlet+cHabili) )

	While JBQ->JBQ_FILIAL+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI == xFilial("JBQ")+cCodCur+cPerlet+cHabili
		   
		
		JBS->( dbSetOrder(2) ) //ORDEM: JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
		If JBS->(dbSeek(xFilial("JBS")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip+JBQ->JBQ_CODAVA) )
			aAdd( aNtPrv, { JBQ->JBQ_DESC, Iif(lConceito,JBS->JBS_CONCEI,Transform(JBS->JBS_NOTA, ACPicture("JBS_NOTA"))) } )	
		else
			aAdd( aNtPrv, { JBQ->JBQ_DESC, "" } )
		endif
		
		JBQ->( dbSkip() )
	
	Enddo
	If Len(aNtPrv) == 0
		aAdd( aNtPrv, { "", "" } ) //Adiciona um linha em branco caso nao encontre nenhuma avaliacao.
	EndIf
else
	aAdd( aNtPrv, { "", "" } ) //Adiciona um linha em branco caso nao encontre nenhuma avaliacao.
endif

oGet:SetArray(aNtPrv)
oGet:bLine := { || { 	aNtPrv[oGet:nAt,01],; //Avaliacao
						aNtPrv[oGet:nAt,02]}} //Nota

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { || nOpca := 1, oDlg:End()},{ || oDlg:End() },,) CENTER

Return
                                                                                                 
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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina := 	{ { STR0001 , "ACAC050Pes", 0, 1},; //"Pesquisar"
			  	      { STR0002 , "ACAC050Man", 0, 2}}  //"Consulta"

Return aRotina
