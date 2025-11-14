#Include "Acaa810.ch"
#Include "PROTHEUS.CH"
#Include "COLORS.CH"
#Include "FONT.CH"          


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Acaa810  ³ Autor ³ Marcos Cesar          ³ Data ³ 06/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Matricula por lote de alunos.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acaa810()

Local cPerg     := "ACA810"
Local cIndJA2   := ""
Local cFiltro   := "" 
Local cFilPE	:= ""
Local cArqTRB2  := ""
Local cIndTRB2  := "" 
//Campos que deverão aparecer na MarkBrowse
Local aCpos:= {	{ "JA2_OK"    , , " "      , ""   },;
				{ "JA2_NUMRA" , , "Num. RA", "@!" },; //"Numero RA"
				{ "JA2_NOME"  , , "Nome"   , "@!" } } //"Descricao"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho com os alunos selecionados.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR2 := {	{ "TRB_NUMRA" , "C", TamSX3("JA2_NUMRA")[1] , 0 },;
						{ "TRB_RESJAR", "C", 1                       , 0 },;
						{ "TRB_RESJBO", "C", 1                       , 0 } }

//Verifica se existe ou nao tabela nova na base
Private lExistJI6 := TCCanOpen(RetSqlName("JI6"))
//Verifica se existe o campo novo da implementacao de Formas de Pagamento
Private lTPParc	 := JAH->( FieldPos("JAH_TPPARC") ) > 0

Private aAlunos   := {}
Private cMarca    := GetMark()
Private cCadastro := STR0003  // "Matricula por Lote"
Private aRotina   := MenuDef() //Implementa menu funcional
//-- Indica que o conceito de sub-turma esta sendo utilizado.
Private lSubTurma := JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .And.;
                     JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .And.;
                     JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0
Private cSubTur   := ""
Private aNumRA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra as perguntas.                                         ³
//³                                                              ³
//³ mv_par01 : Aluno de                                          ³
//³ mv_par02 : Aluno ate                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Pergunte(cPerg, .T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria e indexa o Arquivo de Trabalho com os alunos selecionados.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTRB2 := CriaTrab(aCampoTR2, .T.)
	dbUseArea(.T.,,cArqTRB2,"TRB2",.F.)
	cIndTRB2 := CriaTrab(Nil, .F.)
	IndRegua("TRB2",cIndTRB2,"TRB_NUMRA",,,STR0004)  // "Selecionando Registros..."


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria e indexa o Arquivo de Trabalho com os alunos selecionados.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

     	aCampoTR1 := JBL->(dbStruct())

		Aadd(aCampoTR1, { "NUMRA" , "C", TamSX3("JA2_NUMRA")[1], 0})
		Aadd(aCampoTR1, { "RESJCE", "C", 1                     , 0})
   	   
		cArqTRB1 := CriaTrab(aCampoTR1, .T.)
	
		dbUseArea(.T.,,cArqTRB1,"TRB1",.F.)
	
		cIndTRB1 := CriaTrab(Nil, .F.)
	
		IndRegua("TRB1",cIndTRB1,"NUMRA + JBL_CODDIS + JBL_CODLOC + JBL_CODPRE + JBL_ANDAR + JBL_CODSAL",,,STR0004)  // "Selecionando Registros..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria indice temporario do Arquivo JA2 (Alunos).              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JA2")

	cIndJA2 := CriaTrab(Nil, .F.) 
	
	cFiltro := "JA2_FILIAL = '" + xFilial("JA2") + "' .and. "
	cFiltro += "JA2_NUMRA >= '" + mv_par01 + "' .and. "
	cFiltro += "JA2_NUMRA <= '" + mv_par02 + "' .And. "
	cFiltro += "JA2_ACAOJU <> '1'"   
	
	If Existblock("AC810FILB")
        cFilPE := Execblock("AC810FILB",.F.,.F.)
    Endif
    cFiltro += cFilPE

	IndRegua ("JA2",cIndJA2,"JA2_NUMRA",,cFiltro,STR0004)  // "Selecionando Registros..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra os alunos para selecao por parte do usuario.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    MarkBrow("JA2","JA2_OK",,aCpos,,cMarca,"A810MarkAll()",,,,"A810Mark()")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga o Arquivo de Trabalho com os alunos selecionados.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB2")
	dbCloseArea()

	FErase(cArqTRB2 + GetDBExtension())
	FErase(cIndTRB2 + OrdBagExt())


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga o Arquivo de Trabalho TRB1.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB1")
	dbCloseArea()

	FErase(cArqTRB1 + GetDBExtension())
	FErase(cIndTRB1 + OrdBagExt())


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna os indices do Arquivo JA2.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JA2")
	RetIndex("JA2")

	FErase(cIndJA2 + OrdBagExt())
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A810Mark ³ Autor ³ Marcos Cesar          ³ Data ³ 07/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK do Arquivo JA2                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A810Mark()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A810Mark()

Local lDesMarca := IsMark("JA2_OK", cMarca)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Arquivo de Trabalho dos alunos selecionados.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB2")
dbSeek(JA2->JA2_NUMRA)

If Found() .And. lDesmarca
	RecLock("TRB2", .F.)
	dbDelete()
	MsUnLock()
	aDel(aNumRA, aScan(aNumRA, JA2->JA2_NUMRA))
	aSize(aNumRA, Len(aNumRa)-1)   
ElseIf !Found() .And. !lDesmarca
	RecLock("TRB2", .T.)
	If aNumRA == nil
	 aNumRA := {}
	EndIf 
	TRB2->TRB_NUMRA := JA2->JA2_NUMRA
	Aadd(aNumRA, TRB2->TRB_NUMRA)
	MsUnLock()
EndIf   

If ExistBlock("ACAtAlu1")
	U_ACAtAlu1("JA2")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a marca no Arquivo JA2.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA2")
RecLock("JA2", .F.)

JA2->JA2_OK := Iif(IsMark("JA2_OK", cMarca), Space(2), cMarca)

MsUnLock()

If ExistBlock("ACAtAlu2")
	U_ACAtAlu2("JA2")
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A810MarkAll ³ Autor ³ Marcos Cesar       ³ Data ³ 07/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca em todos os registros do Arquivo JA2           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A810MarkAll()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A810MarkAll()

Local nRecno := Recno()

dbSelectarea("JA2")
dbGoTop()
aNumRA:= {}

While !Eof()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o Arquivo de Trabalho dos alunos selecionados.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB2")
	RecLock("TRB2", .T.)
	TRB2->TRB_NUMRA := JA2->JA2_NUMRA
	Aadd(aNumRA, TRB2->TRB_NUMRA)
	MsUnLock()

	dbSelectArea("JA2")        
	RecLock("JA2", .F.)

	JA2->JA2_OK := Iif(IsMark("JA2_OK", cMarca), Space(2), cMarca)
    
	If JA2->JA2_OK == Space(2)
		aDel(aNumRA, aScan(aNumRA, JA2->JA2_NUMRA))
		aSize(aNumRA, Len(aNumRa)-1)   
	Else
		Aadd(aNumRA, TRB2->TRB_NUMRA)
	EndIf	
	MsUnLock()
	dbSkip()
EndDo

dbGoTo(nRecno)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A810Matricula ³ Autor ³ Marcos Cesar     ³ Data ³ 07/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz a matricula por lote dos alunos selecionados.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A810Matricula()                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A810Matricula()     

Local lGrava 	:= .F.
Local aAluLote 	:= {}

Private aCursos   := {}
Private nPosCurso := 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se todos os alunos podem ser matriculados.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( { |lEnd| lGrava := A810Consist() }, STR0005)  // "Consistencia das Matriculas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario deseja matricular os alunos que estao  ³
//³ Ok.                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGrava .and. !Empty( aCursos ) 
 	If MsgYesNo(STR0026) // "Deseja matricular os outros alunos que estão Ok ?"
		lGrava := .T.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui os alunos do Arquivo de Trabalho TRB1.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRB2")
		dbGoTop()

		While !Eof()
			A810ExcTRB1(aCursos[nPosCurso][1], aCursos[nPosCurso][3], aCursos[nPosCurso][12], aCursos[nPosCurso][6])

			dbSelectArea("TRB2")
			dbSkip()
		EndDo
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a matricula dos alunos.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGrava
	Processa( { |lEnd| A810Grava(@aAluLote) }, STR0006)  // "Gerando as Matriculas"
	
	//Verifica se chama rotina de Plano de Pagamento em Lote para definir as parcelas da forma de pagamento dos alunos matriculados
	if len(aAluLote) > 0 //Se foi adicionado algum aluno
		if FindFunction("AC725PROC") //Verifica se existe a rotina/funcao compilada no RPO
			if MsgYesNo(STR0028) //"O parcelamento deste curso está configurado como Formas de Pagamento. Deseja executar o Assistente de Plano de Pagamento em Lote para definir os valores das parcelas para os alunos matriculados?"
				Ac725Proc(aCursos[nPosCurso][1], aCursos[nPosCurso][3], aCursos[nPosCurso][12], aCursos[nPosCurso][6], aAluLote)
			endif
		endif
	endif
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha a MarkBrowse.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//oMBrow:=GetMBrowse()
//oMBrow:End()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A810Consist   ³ Autor ³ Marcos Cesar     ³ Data ³ 07/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os alunos podem ser matriculados.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := A810Consist()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .T. (Ok) / .F. (aluno inconsistente)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A810Consist()

Local aSx3Box      := RetSx3Box( Posicione("SX3", 2, "JBL_DIASEM", "X3CBox()" ),,, 1 )
Local cCodIdent    := ""
Local cDiaSemana   := ""
Local cCurso       := ""
Local cPerLet      := ""
Local cHabilitacao := ""
Local cTurma       := ""
Local cDisciplina  := ""
Local cLocal       := ""
Local cPredio      := ""
Local cAndar       := ""
Local cSala        := ""
Local cDiaSem      := ""
Local cHora1       := ""
Local cHora2       := ""
Local dDataIni     := Ctod("  /  /  ")
Local dDataFim     := Ctod("  /  /  ")
Local lRet         := .T.
Local lMatriculado := .F.
Local lDisciplina  := .F.
Local lVagas       := .T.
Local nOpca        := 0
Local oDlgOpcao
Local oListOpcao
Local nRegJBLAnt   := 0
Local nA           := 0
Local cTpMAT 	   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis usadas na montagem do Arquivo de inconsistencias.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPath    := GetMv('MV_RELT')
Local cArquivo := 'Ac810log'
Local cExt     := '.##R'
Local cArq     := cPath + cArquivo + cExt

Private lLog := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera array referente aos cursos disponiveis.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JBK (Header da Grade Curricular do curso).             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBK")
dbSetOrder(3)
dbSeek(xFilial("JBK") + "1")

While JBK->JBK_FILIAL == xFilial("JBK") .And. JBK->JBK_ATIVO == "1" .And. !Eof()
	lVagas := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona JAH(Header do Curriculo) para pegar dados desta tabela.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAH")
	dbSetOrder(1)
	MsSeek(xFilial("JAH") + JBK->JBK_CODCUR)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o curso requer Processo Seletivo.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JAH->JAH_PRCSEL != "1" // Exige Processo Seletivo.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe vaga disponivel p/ o Curso/Turma.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lVagas := AcaVerJBO(JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA, 4)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha vagas, disponibiliza o curso para eventual selecao por parte do³
		//³ usuario.                                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JAR (Curso x Periodo Letivo) para verificar se a grade ³
		//³ curricular pode ser alterada.                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JAR")
		dbSetOrder(1)
		If lVagas .and. dbSeek(xFilial("JAR") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI)
			If JAR->JAR_DATA2 >= dDatabase
				if GetNewPar("MV_ACLIBMT",.T.) .or. ( JAR->JAR_DTMAT1 <= dDatabase .and. JAR->JAR_DTMAT2 >= dDatabase )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pesquisa o Arquivo JB5 (Curso Vigente x Financeiro) p/ verificar se a ma-³
					//³ tricula esta vinculada ao pagamento do titulo.                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("JB5")
					dbSetOrder(1)
					If JAH->JAH_VALOR == "2" .or. Iif(lTPParc,JAH->JAH_TPPARC == "2",.F.) .or. MsSeek(xFilial("JB5") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + "01" )
						
						//Indica se a Matricula esta vinculada ao pagamento ou nao. Se sim, gera Pre-Matricula
						if JAH->JAH_VALOR == "1" //Curso Cobra Valor
							if lTPParc
								if JAH->JAH_TPPARC == "2" //Curso Configurado com Cobranca de "Formas de Pagamento"
									cTpMAT := "PRE"
								elseif JB5->JB5_MATPAG == "1"
									cTpMAT := "PRE"
								else
									cTpMAT := "MAT"
								endif
							else
								if JB5->JB5_MATPAG == "1"
									cTpMAT := "PRE"
								else
									cTpMAT := "MAT"
								endif
							endif
						else
							cTpMAT := "MAT"
						endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza o array com os dados dos cursos disponiveis. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Aadd(aCursos, {	JBK->JBK_CODCUR                                               ,;  // Codigo do Curso
										JAH->JAH_DESC                                                 ,;  // Descricao do Curso
										JBK->JBK_PERLET                                               ,;  // Codigo do Periodo Letivo
										JAH->JAH_TURNO                                                ,;  // Codigo do Turno
										Tabela("F5", JAH->JAH_TURNO, .F.)                             ,;  // Descricao do Turno
										JBK->JBK_TURMA                                                ,;  // Turma
										JAR->JAR_ALTGRA                                               ,;  // Altera Grade (Sim ou Nao)
										JAH->JAH_UNIDAD                                               ,;  // Codigo da Unidade
										Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC"),;  // Descricao da Unidade
										JAH->JAH_VALOR                                                ,;  // Indica se o curso e pago ou nao
										cTpMAT														  ,;  // Indica como sera a matricula para o aluno. ("PRE"=Pre-Matricula; "MAT"=Matricula)
										JBK->JBK_HABILI                                               ,;  // Habilitacao
										Posicione("JDK",1,xFilial("JDK") + JBK->JBK_HABILI,"JDK_DESC") }) // Descricao da Habilitacao
					
                    aSort( aCursos,,,{ |x,y| x[1] + x[3] + x[6] < y[1] + y[3] + y[6]} )
                    
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	dbSelectArea("JBK")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog principal das opcoes de Grades Curriculares.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(nPosCurso) .And. !Empty(aCursos)
	DEFINE MSDIALOG oDlgOpcao TITLE STR0007 FROM 00,00 TO 250,700 PIXEL  // "Cursos disponiveis"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 15,05 LISTBOX oListOpcao ;
					Fields HEADER "Curso","Descricao","Periodo Letivo","Habilitacao","Descricao","Turno","Descricao","Turma","Unidade","Descricao" ;
					SIZE 340,100 ;
					NOSCROLL OF oDlgOpcao PIXEL

		oListOpcao:SetArray(aCursos)
		oListOpcao:bLine := { || {	aCursos[oListOpcao:nAt,01],; 	// Codigo do Curso
											aCursos[oListOpcao:nAt,02],; 	// Descricao 
											aCursos[oListOpcao:nAt,03],; 	// Periodo Letivo
											aCursos[oListOpcao:nAt,12],; 	// Habilitacao
											aCursos[oListOpcao:nAt,13],; 	// Descricao da Habilitacao
											aCursos[oListOpcao:nAt,04],; 	// Turno
											aCursos[oListOpcao:nAt,05],; 	// Descricao 
											aCursos[oListOpcao:nAt,06],; 	// Turma
											aCursos[oListOpcao:nAt,07],;	// Codigo da Unidade
											aCursos[oListOpcao:nAt,08] }}	// Descricao da Unidade

	ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || nOpca := 1, nPosCurso := oListOpcao:nAt, Iif(Ac810VldJB5() .AND. AC060GOk(aCursos[nPosCurso][1],aCursos[nPosCurso][3],aCursos[nPosCurso][12],aCursos[nPosCurso][6])  , oDlgOpcao:End(), nOpca := 0) }, { || nPosCurso := 0, oDlgOpcao:End() }) CENTER

	If nOpca == 1
		cCurso := aCursos[nPosCurso][1]
/*
		//Efetuado o mesmo tratamento da rotina ACAA060 com a retirada da validação da data, conforme descrição abaixo:
		//-------------------------------------------------------------------------------------------------------------
		//	25/Jan/2006 - Rafael: Esta validacao foi removida pois, com as opcoes de varias datas
		//	de prova no processo seletivo, e a possibilidade de um mesmo curso vigente estar associado
		//	a varios processos seletivos, ela deixa de ser funcional.		
        //-------------------------------------------------------------------------------------------------------------
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JA7 (P.S. x Cursos) para verificar se o curso esta vinculadao³
		//³ a um processo seletivo.                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JA7")	// P.S. x Cursos
		dbSetOrder(2)		// Codigo do Curso

		If MsSeek(xFilial("JA7") + cCurso)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JAI (P.S. x Fases) para verificar se a data do sistema eh  ³
			//³ inferior a data do P.S. nao permitindo matricula neste caso.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JAI")	// P.S. x Fases
			dbSetOrder(1)		// P.S. + Fase
				
			If MsSeek(xFilial("JAI") + JA7->JA7_CODIGO )
				If JAI->JAI_DTNOR > dDataBase
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ A data do sistema a ser considerada como data de matricula e inferior a data³
					//³ do processo seletivo referente a este curso. Matricula nao podera ser reali-³
					//³ zada.                                                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ", 1, "ACAA060_21")
							
					nOpca     := 0
					nPosCurso := 0
				EndIf
			EndIf
		EndIf
*/
	EndIf
ElseIf Empty(aCursos)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao existem cursos disponiveis para matricula.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ", 1, "ACAA060_15")

	Return Nil
EndIf

If nOpca == 1 .And. !Empty(nPosCurso)
	cPerLet := aCursos[nPosCurso][3]
	cHabilitacao := aCursos[nPosCurso][12]
	cTurma  := aCursos[nPosCurso][6]

	//-- Se existir o conceito de su-turmas, exibe as sub-turmas disponiveis para selecao.
	If lSubTurma
		cSubTur := AC810SelSub( cPerLet, cHabilitacao, cTurma, cCurso )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le o Arquivo de Trabalho com os alunos selecionados.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB2")
	ProcRegua(LastRec())
	dbGoTop()

	While !Eof()
		IncProc()

		lMatriculado := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a variavel com o Numero do RA de acordo com o tamanho do  ³
		//³ campo JBM_CODIDE (Codigo de Identificacao).                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodIdent := PadR(TRB2->TRB_NUMRA, TamSX3("JBM_CODIDE")[1])

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe reserva para o aluno nesse curso.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JBM")
		dbSetOrder(2)		// JBM_FILIAL+JBM_CODIDE+JBM_TIPO+JBM_CURSO+JBM_PERLET+JBM_TURMA
		if dbSeek(xFilial("JBM") + cCodIdent + "2" + cCurso + cPerLet + cHabilitacao )
			AcaLog(cArq, STR0008 + TRB2->TRB_NUMRA + STR0009)  // "O aluno " # " já tem uma reserva nesse curso vigente."
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o aluno ja esta matriculado no curso vigente selecionado.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JBE")
			dbSetOrder(1)
			dbSeek(xFilial("JBE") + TRB2->TRB_NUMRA + cCurso + cPerLet + cHabilitacao)
			
			While JBE->( JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI ) == xFilial("JBE")+TRB2->( TRB_NUMRA+cCurso+cPerLet+cHabilitacao ) .And. !Eof()

				If JBE->JBE_ATIVO == "1"
					lMatriculado := .T.
					If Len(aNumRA) > 0
						aDel(aNumRA, aScan(aNumRA, JBE->JBE_NUMRA)) 
						aSize(aNumRA, Len(aNumRa)-1)   
					EndIf
					Exit
				EndIf
				dbSkip()
			EndDo
			
			If !A810VlBls(TRB2->TRB_NUMRA)
				AcaLog(cArq, STR0008 + AllTrim(TRB2->TRB_NUMRA) + STR0027) //O aluno XXXXXX  possui bolsa do tipo 'Empresa' sem ter cliente associada a mesma.
				dbSelectArea("TRB2")
				dbSkip()
				Loop
			Endif
						
			If lMatriculado
				AcaLog(cArq, STR0008 + TRB2->TRB_NUMRA + STR0017)  // "O aluno " # " já está matriculado nesse curso vigente."
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Reserva a vaga no Arquivo JAR para o aluno.                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !AcaVerJAR(cCurso, cPerLet, cHabilitacao, 1)
					AcaLog(cArq, STR0018 + TRB2->TRB_NUMRA)  // "Não existe vaga disponível nesse curso vigente para o aluno "

					dbSelectArea("TRB2")
					dbSkip()
					Loop
				Else
					dbSelectArea("TRB2")
					RecLock("TRB2")

					TRB2->TRB_RESJAR := "S"

					MsUnLock()
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Reserva a vaga no Arquivo JBO para o aluno.                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !AcaVerJBO(cCurso, cPerLet, cHabilitacao, cTurma, 1)
					AcaLog(cArq, STR0019 + TRB2->TRB_NUMRA)  // "Não existe vaga disponível nesse curso vigente/turma para o aluno "

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Desfaz a reserva da vaga no Arquivo JAR para o aluno.        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AcaVerJAR(cCurso, cPerLet, cHabilitacao, 2)

					dbSelectArea("TRB2")
					RecLock("TRB2")

					TRB2->TRB_RESJAR := " "

					MsUnLock()

					dbSkip()

					Loop
				Else
					dbSelectArea("TRB2")
					RecLock("TRB2")

					TRB2->TRB_RESJBO := "S"

					MsUnLock()
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JBL (Itens da Grade de Aulas).                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JBL")
				dbSetOrder(7)   //-- JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
				dbSeek(xFilial("JBL") + cCurso + cPerLet + cHabilitacao + cTurma)

				While JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial("JBL")+cCurso+cPerLet+cHabilitacao+cTurma .and. !Eof()
					
					If lSubTurma .And. !Empty( JBL->JBL_SUBTUR ) .And. JBL->JBL_SUBTUR <> cSubTur
						JBL->( dbSkip() )
						Loop
					EndIf
					cDisciplina := JBL->JBL_CODDIS
					cLocal      := JBL->JBL_CODLOC
					cPredio     := JBL->JBL_CODPRE
					cAndar      := JBL->JBL_ANDAR
					cSala       := JBL->JBL_CODSAL
					cDiaSem     := JBL->JBL_DIASEM
					cHora1      := JBL->JBL_HORA1
					cHora2      := JBL->JBL_HORA2
					lDisciplina := .T.

					dDataIni := JBL->JBL_DATA1
					dDataFim := JBL->JBL_DATA2

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Quebra por Disciplina + Local + Predio + Andar + Sala.                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


					dbSelectArea("JBL")

					While JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL ) == xFilial("JBL")+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina+cLocal+cPredio+cAndar+cSala .and. !Eof()
						
							If lSubTurma .And. !Empty( JBL->JBL_SUBTUR ) .And. JBL->JBL_SUBTUR <> cSubTur
								JBL->( dbSkip() )
								Loop
							EndIf
							dbSelectArea("TRB1")
							RecLock("TRB1", .T.)

						
							TRB1->NUMRA := TRB2->TRB_NUMRA
							

							dbSelectArea("JBL")

							For nA := 1 To Fcount()
								nPosTR1   := TRB1->(FieldPos(FieldName(nA)))
								xConteudo := FieldGet(nA)
								
								If !Empty(nPosTR1)
									TRB1->(FieldPut(nPosTR1, xConteudo))
								EndIf
							Next nA
							
							dbSelectArea("TRB1")
							MsUnLock()

						dbSelectArea("JBL")
						dbSkip()
					EndDo

					
					If !AcaVerJCE(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, cLocal, cPredio, cAndar, cSala, cDiaSem, cHora1, cHora2, 1)
						AcaLog(cArq, STR0020 + cDisciplina + STR0021 + cLocal + STR0022 + cPredio + STR0023 + cAndar + STR0024 + cSala + STR0025)  // "A disciplina " # " Local " # " Predio " # " Andar " # " Sala " # " não possui vagas disponíveis."

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Exclui o aluno do Arquivo de Trabalho TRB1.                               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						A810ExcTRB1(cCurso, cPerLet, cHabilitacao, cTurma)

						Exit
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza o Arquivo de Trabalho, informando que a reserva da disciplina foi³
						//³ realizada.                                                                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("TRB1")
						dbSeek(TRB2->TRB_NUMRA + cDisciplina + cLocal + cPredio + cAndar + cSala)
							
						While TRB1->( NUMRA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL ) == TRB2->TRB_NUMRA+cDisciplina+cLocal+cPredio+cAndar+cSala .and. !Eof()
								RecLock("TRB1", .F.)
								TRB1->RESJCE := "S"
								MsUnLock()

								dbSkip()
						EndDo
					EndIf
					dbSelectArea("JBL")
				EndDo
			EndIf
		EndIf

		dbSelectArea("TRB2")
		dbSkip()
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o Arquivo de Log, caso seja necessario.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog
	If MsgYesNo(STR0016)  // "Visualiza arquivo de Log ?"
		OurSpool(cArquivo)
	EndIf

	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A810Grava     ³ Autor ³ Marcos Cesar     ³ Data ³ 08/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetiva as matriculas dos alunos.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A810Grava()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A810Grava(aAluLote)

Local cAluno 	:= ""
Local nSaveSX8 	:= GetSX8Len()
Local lAC810Grv	:= ExistBlock("AC810Grv") //PE para validacoes especificas do usuario.
Local lContGer  := .T.         
Local cArqTRB1  := ""
Local cIndTRB1  := "" 
Local cQuery     := ""      
Local lPrimPerL := .T.
Local cPerAnt  := ""
Local Na
Local cSeq	:= ""
Local oVerde	:= LoadBitmap( GetResources(), "BR_VERDE"    )
Local oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO"  )
Local cTipoGr   := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria e indexa o Arquivo de Trabalho TRB1.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	if 	 JAH->JAH_TIPO == "005"      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga o Arquivo de Trabalho TRB1.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
	TRB1->(dbCloseArea())

	FErase(cArqTRB1 + GetDBExtension())
	FErase(cIndTRB1 + OrdBagExt())  
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recria e Indexa arquivo de trabalho TRB1.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
     If Len(aCursos) > 0
		dbselectarea("JAH")
 	 	JAH->(dbsetorder(1))
    	JAH->(dbSeek(xfilial("JAH")+aCursos[nPosCurso][1], .T.))


	If Len(aNUmRA) >0 	
  		cQuery := " SELECT JBK.JBK_FILIAL JBL_FILIAL ,JBK.JBK_CODCUR JBL_CODCUR,JBK.JBK_PERLET JBL_PERLET,JBK.JBK_HABILI JBL_HABILI,"
		cQuery += " JBK.JBK_TURMA JBL_TURMA, JBL.JBL_ITEM,JBL.JBL_CODHOR,JBL.JBL_HORA1,"		 	
		cQuery += " JBL.JBL_HORA2,JBL.JBL_CODDIS,JBL.JBL_MATPRF,JBL.JBL_MATPR2,"		
		cQuery += " JBL.JBL_MATPR3,JBL.JBL_MATPR4,JBL.JBL_MATPR5,JBL.JBL_MATPR6,"
		cQuery += " JBL.JBL_MATPR7,JBL.JBL_MATPR8,JBL.JBL_DIASEM,JBL.JBL_MODALI,"
		cQuery += "	JBL.JBL_CODLOC,JBL.JBL_CODPRE,JBL.JBL_ANDAR,JBL.JBL_CODSAL,"
		cQuery += "	JBL.JBL_DATA1,JBL.JBL_DATA2,JBL.JBL_REMUNE,JBL.JBL_HABILI, JA2.JA2_NUMRA NUMRA, '' RESJCE"
		cQuery += " FROM "+RetSQLName("JA2")+" JA2, "+RetSQLName("JBK")+" JBK LEFT JOIN "+RetSQLName("JBL")+" JBL ON"
		cQuery += " JBK.JBK_CODCUR = JBL.JBL_CODCUR"
		cQuery += " AND JBK.JBK_PERLET = JBL.JBL_PERLET"
		cQuery += " AND JBK.JBK_HABILI = JBL.JBL_HABILI"
		cQuery += " AND JBK.JBK_TURMA  = JBL.JBL_TURMA" 
		cQuery += " AND JBL.D_E_L_E_T_ = ' '"
		cQuery += "	WHERE JBK.JBK_CODCUR = '"+ aCursos[nPosCurso][1] + "'" 
		cQuery += "	AND	JBK.JBK_PERLET = '"+ aCursos[nPosCurso][3] + "'" 			
		cQuery += "	AND	JBK.JBK_HABILI = '"+ aCursos[nPosCurso][12] + "'" 
		For nA := 1 To Len( aNumRA)
			If Len( aNumRA) == 1
				cQuery += "	AND JA2.JA2_NUMRA = '"+ aNumRA[nA]+ "'"  			
			ElseIf	nA == 1 .and.  Len( aNumRA) > 1
				cQuery += "	AND	JA2.JA2_NUMRA IN ('"+ aNumRA[nA]+ "'"  			
			Elseif nA == Len (aNumRA) 
				cQuery += "	,	  '"+ aNumRA[nA]+ "' )"
			Else
				cQuery += "	,  	  '"+ aNumRA[nA]+ "' "
			EndIf		 
    	End	
		cQuery += " AND JBK.D_E_L_E_T_ = ' '"		
	 
	  	cQuery := ChangeQuery( cQuery )

		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB1", .F., .F. )
	Else
		
	     	aCampoTR1 := JBL->(dbStruct())
	
			Aadd(aCampoTR1, { "NUMRA" , "C", TamSX3("JA2_NUMRA")[1], 0})
			Aadd(aCampoTR1, { "RESJCE", "C", 1                     , 0})
	   	   
			cArqTRB1 := CriaTrab(aCampoTR1, .T.)
		
			dbUseArea(.T.,,cArqTRB1,"TRB1",.F.)
		
			cIndTRB1 := CriaTrab(Nil, .F.)
		
			IndRegua("TRB1",cIndTRB1,"NUMRA + JBL_CODDIS + JBL_CODLOC + JBL_CODPRE + JBL_ANDAR + JBL_CODSAL",,,STR0004)  // "Selecionando Registros..."

	 EndIf
  End If
End If	 





//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis usadas na montagem do Arquivo de inconsistencias.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLog := .F. 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo de Trabalho TRB1.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB1")
ProcRegua(LastRec())
dbGoTop()


While !Eof()

	cAluno    := TRB1->NUMRA

	lContGer  := Iif(lAC810Grv, ExecBlock("AC810Grv", .F., .F., {cAluno, TRB1->JBL_CODCUR, TRB1->JBL_PERLET, TRB1->JBL_HABILI}), .T.)
	
	If TRB1->JBL_PERLET <> "01"                             
		//-- Verifica se é aluno novo ou não
		cPerAnt := Val(TRB1->JBL_PERLET) - 1
		cPerAnt := StrZero(cPerAnt,2)
		DbSelectArea("JBE")
		dbSetOrder(1) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
		DbGoTop()
		If JBE->(Dbseek(xFilial("JBE")+TRB1->NUMRA+TRB1->JBL_CODCUR))   //--  +cPerAnt+TRB1->JBL_HABILI
			lPrimPerL := .F.
		Else
			lPrimPerL := .T. 
		EndIf
	Else
		lPrimPerL := .T.
	EndIf
	
	If !lPrimPerL  
		MsgStop("Aluno já matriculado nesse curso. Favor realizar promoção para esse curso!")
		Return Nil
    EndIf 
	                    
	If lContGer //-- Continuar a geração?

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetiva a reserva, caso nao seja uma pre-matricula.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aCursos[nPosCurso][11] <> "PRE"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva a reserva no Arquivo JAR.                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcaVerJAR(TRB1->JBL_CODCUR, TRB1->JBL_PERLET, TRB1->JBL_HABILI, 3)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva a reserva no Arquivo JBO.                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcaVerJBO(TRB1->JBL_CODCUR, TRB1->JBL_PERLET, TRB1->JBL_HABILI, TRB1->JBL_TURMA, 3)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava uma reserva no Arquivo JBM (Movimentacao de Reservas).    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JBM")
			RecLock("JBM", .T.)
	
			JBM->JBM_FILIAL := xFilial("JBM")
			JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
			JBM->JBM_TIPO   := "2"
			JBM->JBM_CODIDE := TRB1->NUMRA
			JBM->JBM_DATA   := dDataBase
			JBM->JBM_CURSO  := TRB1->JBL_CODCUR
			JBM->JBM_PERLET := TRB1->JBL_PERLET
			JBM->JBM_HABILI := TRB1->JBL_HABILI
			JBM->JBM_TURMA  := TRB1->JBL_TURMA
	
			MsUnLock()
					
			While (GetSX8Len() > nSaveSX8)
				ConfirmSX8()
			End
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Altera o status do aluno, transformando-o de Provisorio em Efetivo.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JA2")
		dbSetOrder(1)
		dbSeek(xFilial("JA2") + TRB1->NUMRA)
	
		If Found()
	
			If ExistBlock("ACAtAlu1")
				U_ACAtAlu1("JA2")
			EndIf
			
			RecLock("JA2", .F.)
			
			if aCursos[nPosCurso][11] <> "PRE"
				JA2->JA2_STATUS := "1"  // 1=Efetivo
	    	endif
	    	
			MsUnLock()       
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os documentos no Arquivo Alunos x Documentos (JC6).      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcGeraDoc(TRB1->NUMRA, TRB1->JBL_CODCUR)
	
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JA2")
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Header da Alocacao do Aluno.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JBE")
		RecLock("JBE", .T.)
	
		JBE->JBE_FILIAL := xFilial("JBE")
		JBE->JBE_NUMRA  := TRB1->NUMRA
		JBE->JBE_CODCUR := TRB1->JBL_CODCUR
		JBE->JBE_PERLET := TRB1->JBL_PERLET
		JBE->JBE_HABILI := TRB1->JBL_HABILI
		JBE->JBE_TURMA  := TRB1->JBL_TURMA
		JBE->JBE_TIPO   := "1"  // 1=Série Normal
		//Se for Curso configurado com tipo de parcelamento (2=Forma Pagto) Ativa e Matricula o aluno direto.
		JBE->JBE_ATIVO  := Iif(aCursos[nPosCurso][11] <> "PRE", "1", "2")  // 1=Sim;2=Nao
		JBE->JBE_SITUAC := Iif(aCursos[nPosCurso][11] <> "PRE", "2", "1")  // 1=Pre-matricula;2=Matricula
		JBE->JBE_DTMATR := dDataBase
		JBE->JBE_ANOLET := Posicione("JAR",1,xFilial("JAR") + TRB1->JBL_CODCUR + TRB1->JBL_PERLET + TRB1->JBL_HABILI, "JAR_ANOLET")
		JBE->JBE_PERIOD := Posicione("JAR",1,xFilial("JAR") + TRB1->JBL_CODCUR + TRB1->JBL_PERLET + TRB1->JBL_HABILI, "JAR_PERIOD")
		JBE->JBE_KITMAT := "2"	// Pendente
	    
	    if JBE->(FieldPos("JBE_SEQ")) > 0
		    cSeq := ACSequence(TRB1->NUMRA, TRB1->JBL_CODCUR, TRB1->JBL_PERLET, TRB1->JBL_TURMA, TRB1->JBL_HABILI)
		    JBE->JBE_SEQ    := cSeq
		endif
	
		If JBE->( FieldPos( "JBE_ORIALU" ) ) > 0
			JBE->JBE_ORIALU := Posicione("JA2",1,xFilial("JA2")+TRB1->NUMRA,"JA2_ORIALU")
		Endif			
		
		If lSubTurma
			JBE->JBE_SUBTUR := cSubTur
		EndIf
	
		MsUnLock() 
		
		if JAH->JAH_VALOR == "1" //1=Sim
			//Adiciona os alunos que estao sendo matriculados para depois chamar a rotina de Plano de Pagamento em Lote
			if lTPParc .and. JAH->JAH_TPPARC == "2" //Parcelamento do Curso configurado como Formas de Pagamento
					aAdd( aAluLote, {if( JBE->JBE_SITUAC == "1", oAmarelo, oVerde ),;				//SITUAC
			 				.T.,; 																	//Flag de Marcacao (Selecao do aluno)
					 		JBE->JBE_NUMRA,;														//RA
					 		AllTrim(Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA, "JA2_NOME"))} )//NOME
			endif
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta a tabela JI6 (Alunos x Componentes)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lExistJI6
			 						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Varre a tabela JI3 buscando os componentes do curso      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			dbSelectArea("JI3")
			dbSetOrder(2) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_COMP		
			dbSeek(xFilial("JI3") + TRB1->JBL_CODCUR)
			
			While !JI3->(Eof()) .And. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial("JI3")+TRB1->JBL_CODCUR
			    JI6->(DbSetOrder(1)) 
			    		 //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
			    If JI6->(DbSeek(xFilial("JI6")+TRB1->(NUMRA+JBL_CODCUR)+JI3->JI3_COMP))
					RecLock("JI6", .F.)
			    Else
					RecLock("JI6", .T.)
				EndIf
				JI6->JI6_FILIAL := xFilial("JI6")
				JI6->JI6_NUMRA  := TRB1->NUMRA
				JI6->JI6_CODCUR := TRB1->JBL_CODCUR
				JI6->JI6_COMP	:= JI3->JI3_COMP
				If JI3->JI3_FILIAL+JI3->JI3_CODCUR+JI3->JI3_PERLET+JI3->JI3_HABILI == xFilial("JI3")+TRB1->JBL_CODCUR+TRB1->JBL_PERLET+TRB1->JBL_HABILI
					JI6->JI6_SITUAC := "1" 	//1-Cursando
				Else
					JI6->JI6_SITUAC := "A" 	//A-A Cursar
				EndIf
				JI6->(MsUnLock()) 
				
				JI3->(DbSkip())
			EndDo
		
		endif
		
	                
		If ExistBlock("ACAtAlu2")
			U_ACAtAlu2("JBE")
		EndIf
	
		cTipoGr := Posicione( "JAF",1,xFilial("JAF") + JAH->JAH_CURSO + JAH->JAH_VERSAO, "JAF_TIPGRD" )   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por Aluno.                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRB1")
	
		While TRB1->NUMRA == cAluno .And. !Eof()
			cDisciplina := TRB1->JBL_CODDIS
			cLocal      := TRB1->JBL_CODLOC
			cPredio     := TRB1->JBL_CODPRE
			cAndar      := TRB1->JBL_ANDAR
			cSala       := TRB1->JBL_CODSAL
			cReserva    := TRB1->RESJCE
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quebra por Aluno + Disciplina + Local + Predio + Andar + Sala.            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("TRB1")
	
			While TRB1->( NUMRA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL ) == cAluno+cDisciplina+cLocal+cPredio+cAndar+cSala .and. !Eof()
				IncProc()
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os Itens da Alocacao do Aluno.                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JC7")
				dbSetOrder(1)  //JC7_FILIAL, JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1
				If ( DBSeek( xFilial("JC7") +JBE->JBE_NUMRA+  JBE->JBE_CODCUR + JBE->JBE_PERLET+ JBE->JBE_HABILI + JBE->JBE_TURMA + TRB1->JBL_CODDIS + TRB1->JBL_CODLOC + TRB1->JBL_CODPRE + TRB1->JBL_ANDAR + TRB1->JBL_CODSAL + TRB1->JBL_DIASEM + TRB1->JBL_HORA1) )
                    TRB1->( dbSkip() )
                    Loop
				Else
					RecLock("JC7", .T.)
	            EndIf
				JC7->JC7_FILIAL := xFilial("JC7")
				JC7->JC7_NUMRA  := JBE->JBE_NUMRA
				JC7->JC7_CODCUR := JBE->JBE_CODCUR
				JC7->JC7_PERLET := JBE->JBE_PERLET
				JC7->JC7_HABILI := JBE->JBE_HABILI
				JC7->JC7_TURMA  := JBE->JBE_TURMA
				JC7->JC7_SITDIS := "010"
				JC7->JC7_SITUAC := "1"
				JC7->JC7_DIASEM := TRB1->JBL_DIASEM
				JC7->JC7_HORA1  := TRB1->JBL_HORA1
				JC7->JC7_HORA2  := TRB1->JBL_HORA2
				JC7->JC7_DISCIP := TRB1->JBL_CODDIS
				JC7->JC7_CODPRF := TRB1->JBL_MATPRF
				JC7->JC7_CODLOC := TRB1->JBL_CODLOC
				JC7->JC7_CODPRE := TRB1->JBL_CODPRE
				JC7->JC7_ANDAR  := TRB1->JBL_ANDAR
				JC7->JC7_CODSAL := TRB1->JBL_CODSAL
				JC7->JC7_CODHOR := TRB1->JBL_CODHOR
				JC7->JC7_CODPR2 := TRB1->JBL_MATPR2
				JC7->JC7_CODPR3 := TRB1->JBL_MATPR3
				JC7->JC7_CODPR4 := TRB1->JBL_MATPR4
				JC7->JC7_CODPR5 := TRB1->JBL_MATPR5
				JC7->JC7_CODPR6 := TRB1->JBL_MATPR6
				JC7->JC7_CODPR7 := TRB1->JBL_MATPR7
				JC7->JC7_CODPR8 := TRB1->JBL_MATPR8
	            
	        	if JC7->(FieldPos("JC7_SEQ")) > 0
				     JC7->JC7_SEQ    := cSeq
				endif
				
				If lSubTurma
					JC7->JC7_SUBTUR := cSubTur
				EndIf
	
				If cTipoGr == "2" // Diario
					If JC7->( FieldPos("JC7_AULA") ) > 0
						JC7->JC7_AULA := TRB1->JBL_ITEM
					EndIf
				EndIf
				MsUnLock()
	
				dbSelectArea("TRB1")
				dbSkip()
			EndDo
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva a reserva no Arquivo JCE.                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cReserva == "S" .And. aCursos[nPosCurso][11] <> "PRE"
				AcaVerJCE(TRB1->JBL_CODCUR, TRB1->JBL_PERLET, TRB1->JBL_HABILI, TRB1->JBL_TURMA, cDisciplina, cLocal, cPredio, cAndar, cSala, TRB1->JBL_DIASEM, TRB1->JBL_HORA1, TRB1->JBL_HORA1, 3)
			EndIf
	
			dbSelectArea("TRB1")
		EndDo
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera o titulo a receber caso o curso seja pago.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Posicione("JAH",1,xFilial("JAH") + aCursos[nPosCurso][1],"JAH_VALOR") == "1"
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Cadastro de Clientes.                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1") + JA2->JA2_CLIENT + JA2->JA2_LOJA)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera o titulo a receber caso o curso seja pago.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Ac680Bolet(JA2->JA2_PROSEL,, JA2->JA2_NUMRA, JA2->JA2_NUMRA, aCursos[nPosCurso][1], aCursos[nPosCurso][1], 1, JBE->JBE_PERLET, JBE->JBE_TURMA,,,,,,,JBE->JBE_HABILI)
			
		EndIf
	EndIf

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o cliente utilize o PE e este nao permita que o aluno seja cadastrado,³
	//³realiza um loop para ir ao proximo aluno.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If cAluno == TRB1->NUMRA
		While TRB1->NUMRA == cAluno
			TRB1->(dbSkip())
		End
	End
	dbSelectArea("TRB1")
EndDo
	                                              
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac810VldJB5    ³ Autor ³ Marcos Cesar    ³ Data ³ 08/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o curso pode ser selecionado.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac810VldJB5()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac810VldJB5()

Local cCursoMat  := aCursos[nPosCurso][1]
Local cPerLetMat := aCursos[nPosCurso][3]
Local cHabiliMat := aCursos[nPosCurso][12]
Local lRet       := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pesquisa o Arquivo JAH (Header do Curso Vigente).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAH")
dbSetOrder(1)
MsSeek(xFilial("JAH") + cCursoMat)

//Verifica se o curso tem valor e se o curso estah definido como tipo de parcelamento = 1 (1=Calend.Fin.;2=Forma Pagto)
If JAH->JAH_VALOR == "1" .and. Iif(lTPParc,JAH->JAH_TPPARC == "1",.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisa o Arquivo JB5 (Curso Vigente x Financeiro).³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JB5")
	dbSetOrder(1)
	MsSeek(xFilial("JB5") + cCursoMat + cPerLetMat + cHabiliMat + "01")

	If Empty(JB5->JB5_VALOR) .Or. Empty(JB5->JB5_CODFIN) .Or. Empty(JB5->JB5_MATPAG)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifique se o Valor e o Calendario Financeiro estao informados no Curso  ³
		//³ Vigente x Financeiro.                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA060_28")

		lRet := .F.
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A810ExcTRB1    ³ Autor ³ Marcos Cesar    ³ Data ³ 08/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui o aluno do Arquivo de Trabalho TRB1.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A810ExcTRB1(ExpC1, ExpC2, ExpC3, ExpC4)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso vigente                            ³±±
±±³          ³ ExpC2 : Periodo Letivo                                     ³±±
±±³          ³ ExpC3 : Habilitacao                                        ³±±
±±³          ³ ExpC4 : Turma                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa810                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A810ExcTRB1(cCurso, cPerLet, cHabilitacao, cTurma)

Local aAreaAnt    := GetArea()
Local cDisciplina := ""
Local cLocal      := ""
Local cPredio     := ""
Local cAndar      := ""
Local cSala       := ""
Local cReserva    := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desfaz a reserva da vaga no Arquivo JAR para o aluno.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRB2->TRB_RESJAR == "S"
	AcaVerJAR(cCurso, cPerLet, cHabilitacao, 2)

	dbSelectArea("TRB2")
	RecLock("TRB2")

	TRB2->TRB_RESJAR := " "

	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desfaz a reserva da vaga no Arquivo JBO para o aluno.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRB2->TRB_RESJBO == "S"
	AcaVerJBO(cCurso, cPerLet, cHabilitacao, cTurma, 2)

	dbSelectArea("TRB2")
	RecLock("TRB2")

	TRB2->TRB_RESJBO := " "

	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclui o aluno do Arquivo de Trabalho que sera usado para gravar o JC7.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB1")
dbSeek(TRB2->TRB_NUMRA)

While TRB1->NUMRA == TRB2->TRB_NUMRA .And. !Eof()
	cDisciplina := TRB1->JBL_CODDIS
	cLocal      := TRB1->JBL_CODLOC
	cPredio     := TRB1->JBL_CODPRE
	cAndar      := TRB1->JBL_ANDAR
	cSala       := TRB1->JBL_CODSAL
	cReserva    := TRB1->RESJCE
	cDiaSem     := TRB1->JBL_DIASEM
	cHora1      := TRB1->JBL_HORA1
	cHora2      := TRB1->JBL_HORA2


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra por Disciplina + Local + Predio + Andar + Sala.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TRB1->( NUMRA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL ) == TRB2->TRB_NUMRA+cDisciplina+cLocal+cPredio+cAndar+cSala .and. !Eof()
		RecLock("TRB1", .F.)
		dbDelete()
		MsUnLock()

		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desfaz a reserva de vaga na disciplina.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cReserva == "S"
		AcaVerJCE(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, cLocal, cPredio, cAndar, cSala, cDiaSem, cHora1, cHora2, 2)
	EndIf

	dbSelectArea("TRB1")
EndDo

RestArea(aAreaAnt)

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC810SelSu³ Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a selecao de sub-turmas, caso esse conceito esteja ³±±
±±³          ³em uso.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC810SelSub( cPerLet, cHabilitacao, cTurma, cCurso )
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
Local aArea      := GetArea()

//-- Header do ListBox de Sub-Turmas.
Aadd( aHList, "" )
Aadd( aHList, Posicione('SX3', 2, 'JBL_SUBTUR', 'X3Titulo()') )

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
cQuery += " JBL_CODCUR = '" + cCurso + "' AND"
cQuery += " JBL_PERLET = '" + cPerLet + "' AND"
cQuery += " JBL_HABILI = '" + cHabilitacao + "' AND"
cQuery += " JBL_TURMA = '" + cTurma + "' AND"
cQuery += " JBL_SUBTUR <> ' ' AND"
cQuery += " D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

If (cAlias)->( !Eof() )
	While (cAlias)->( !Eof() )
		//Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR, (cAlias)->JBL_CODDIS, JAE->( Posicione("JAE", 1, xFilial("JAE") + (cAlias)->JBL_CODDIS, "JAE_DESC" ) ) } )
		Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR } )
		(cAlias)->( dbSkip() )
	EndDo
	
	DEFINE MSDIALOG oDlg TITLE "Sub-Turmas Disponiveis" FROM 132,69 TO 456,710 OF oMainWnd PIXEL
		@ 20,010 TO 155,310 LABEL "Selecione a Sub-Turma" OF oDlg PIXEL
		@ 27,015 LISTBOX oLbxSub VAR cLbx1 FIELDS HEADER aHList[1],aHList[2] SIZE 289, 123 OF oDlg PIXEL ON DBLCLICK ( AC810Mark( @aSubTurmas, oLbxSub, @lClose ) )
		oLbxSub:SetArray( aSubTurmas )
		oLbxSub:bLine := { || {	Iif(aSubTurmas[oLbxSub:nAT,1 ], oMarked, oNoMarked ),;
			                            aSubTurmas[oLbxSub:nAT,2 ] } }
			                            //aSubTurmas[oLbxSub:nAT,3 ],;
											    //aSubTurmas[oLbxSub:nAT,4 ] } }
	ACTIVATE MSDIALOG oDlg  ON INIT EnchoiceBar(oDlg,{|| If( AC810Ok( aSubTurmas ), ( nOpca:=1, oDlg:End() ), nOpca:=0 ) }, {|| nOpca:=0 } ) CENTERED VALID lClose
	
	For nA := 1 To Len( aSubTurmas )
		If aSubTurmas[nA, 1]
			cRet := aSubTurmas[nA, 2]
			Exit
		EndIf
	Next nA
EndIf

(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return( cRet )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC810Mark  Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca\Desmarca as sub-turmas.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC810Mark( aArrayLbx, oLbx, lClose )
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
±±³Fun‡„o    ³AC810Ok     Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao da tela de sub-turmas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC810Ok( aSubTurmas )
Local lRet    := .T.
Local nA      := 0
Local nNoMark := 0

For nA := 1 To Len( aSubTurmas )
	If !aSubTurmas[nA, 1]
		nNoMark++
	EndIf
Next nA

If nNoMark == Len( aSubTurmas )
	MsgStop( 'Selecione uma Sub-Turma.' )
	lRet := .F.
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A810VlBls ºAutor  ³Eduardo de Souza    º Data ³27/Out/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o aluno possue cadastro de bolsas do tipo empre-º±±
±±º          ³sa e realiza validacoes especificas                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA810                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A810VlBls(cNumRa)
Local aArea 	:= GetArea()
Local lRet		:= .T.
Local lAchou	:= .F.

JA2->(dbSetOrder(1))
If JA2->(DbSeek(xFilial("JA2")+cNumra))
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o codigo divergir, verificar se existe bolsa empresa para ³
	//³o aluno; neste caso, atualizar com o codigo encontrado na JA2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	JC5->(dbSetOrder(1))
	If JC5->(DbSeek(xFilial("JC5")+cNumra))
		JC4->(DbSetOrder(1))
		While JC5->(!Eof()) .And. JC5->(JC5_FILIAL + JC5_NUMRA) == xFilial("JC5") + cNumra .And. !lAchou
			If JC4->(DbSeek(xFilial("JC4")+JC5->JC5_TIPBOL))
				If DtoS(dDataBase) >= DtoS(JC5->JC5_DTVAL1) .And. DtoS(dDataBase) <= DtoS(JC5->JC5_DTVAL2) .And. JC4->JC4_TPCONV == "2" //Empresa
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³O aluno realmente possui uma bolsa empresa vinculada ao codi-³
					//³go do cliente do titulo.                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					If Empty(JC5->JC5_CLIENT) //Apesar de possuir a bolsa, nao existe cliente associado.
						lAchou 	:= .T.
						lRet := .F.
						Exit
					Endif
				Endif
			Endif
			JC5->(DbSkip())
   		End
	Endif
Endif
RestArea(aArea)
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
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa                                    ³
//³ ----------- Elementos contidos por dimensao ------------                                   ³
//³ 1. Nome a aparecer no cabecalho                                                            ³
//³ 2. Nome da Rotina associada                                                                ³
//³ 3. Usado pela rotina                                                                       ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                                        ³
//³    1 - Pesquisa e Posiciona no Banco de Dados dos alunos para selecao por parte do usuario ³
//³    2 - Faz a matricula por lote dos alunos selecionados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local  aRotina   := {	{ STR0001, "AxPesqui"     , 0, 1 },;  // Pesquisar
						{ STR0002, "A810Matricula", 0, 2 }}   // Matricular


Return aRotina
