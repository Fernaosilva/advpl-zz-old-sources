#INCLUDE "Acaa630.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA630   ºAutor  ³Microsiga           º Data ³  04/20/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Limpeza de Cursos/Turmas                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAA630()

Local oDlg
Local cCurso := Space(TamSx3("JAH_CODIGO")[1])
Local cTurma := Space(TamSx3("JBO_TURMA")[1])
Local cHabil := Space(TamSx3("JBO_HABILI")[1])
Local nOpc   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


DEFINE MSDIALOG oDlg FROM  36,1 TO 172,288 TITLE "Excluir Curso / Turma" PIXEL

@  9, 8 SAY "Curso:" SIZE 35, 8 OF oDlg PIXEL
@ 10,48 MSGET cCurso SIZE 41, 7 OF oDlg PIXEL F3 "JAH" Valid !Empty(cCurso) .and. ExistCpo("JAH",cCurso)

@ 24, 8 SAY "Habil.:" SIZE 35, 8 OF oDlg PIXEL
@ 25,48 MSGET cHabil SIZE 41, 7 OF oDlg PIXEL Valid Empty(cHabil) .or. ExistCpo("JBO",cCurso+"01"+cHabil) PICTURE "@!"

@ 39, 8 SAY "Turma:" SIZE 35, 8 OF oDlg PIXEL
@ 40,48 MSGET cTurma SIZE 41, 7 OF oDlg PIXEL Valid Empty(cTurma) .or. ExistCpo("JBO",cCurso+"01"+cHabil+cTurma) PICTURE "@!"

DEFINE SBUTTON FROM 09,100 TYPE 1 ACTION (nOpc := 1,if(AC630VAL(cCurso,cTurma,cHabil),oDlg:End(),nOpc := 0)) ENABLE OF oDlg
DEFINE SBUTTON FROM 25,100 TYPE 2 ACTION (nOpc := 2,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If !nOpc == 1
	Return NIL
EndIf

MsgRun(if(empty(cTurma),STR0002,STR0003),STR0004,{ || AC630DEL(cCurso,cTurma,cHabil)})

MsgInfo(STR0005)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC630VAL  ºAutor  ³Microsiga           º Data ³  04/20/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o Curso / Turma para Exclusao                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC630VAL(cCurso,cTurma,cHabil)
Local lRet    := .t.
Local cCurOri := ""
Local aRet    := {}
Local aReq    := {} 
Local cMsg    := ""
Local nA                                        
Local CR      := Chr(13)+Chr(10)
// -------------------------------------------------
// Tabelas que devem ser avaliadas antes da limpeza:

// JBS - Notas
// 1 = JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA

// JCH - Faltas alunos
// 3 = JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_TURMA

// JBE - Header da grade de alunos
// 2 = JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_TURMA

cChave := cCurso + "01" + cHabil + cTurma

JBS->(dbSetOrder(1))
JDC->(dbSetOrder(1))
JCH->(dbSetOrder(3))
JBE->(dbSetOrder(2))

If JBE->(dbSeek(xFilial("JBE")+cChave))
	MsgStop(STR0006)                                                        
	
	lRet := .F.
		
ElseIf JBS->(dbSeek(xFilial("JBS")+cChave)) .or. JCH->(dbSeek(xFilial("JCH")+cChave)) .or. JDC->(dbSeek(xFilial("JDC")+cChave))
	MsgStop(STR0001)

	lRet := .F.

EndIf

If lRet    

	dbSelectArea("JAH")
	JAH->(dbSetOrder(1)) //FILIAL+CURSO VIGENTE
	dbSeek(xFilial("JAH")+cCurso)
	dbSelectArea("JCS")                              
	JCS->(dbSetOrder(3)) //FILIAL+CURPAD+VERSAO+CURSO
	//O curso não será excluído, caso ja tenha sido feita a análise da grade curricular.
	If dbSeek(xFilial("JCS")+JAH->JAH_CURSO+JAH->JAH_VERSAO+cCurso)
		JBH->(dbSeek(xFilial("JBH") + JCS->JCS_NUMREQ ))
		If JBH->JBH_STATUS == "3"
			aAdd(aReq, {JCS->JCS_NUMREQ})
		EndIf	
	EndIf    
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa os Requerimentos.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBH->(dbSetOrder(3))  // JBH_STATUS
	JBH->(dbSeek(xFilial("JBH") + "3" ))  
		
	//Foi informado o codigo do tipo do requerimento, pois para cada requerimento a posicao do Curso Vigente de Destino
	// e diferente. Caso o cliente possua outros codigos para determinado requerimento, o mesmo deve utilizar o ponto de 
	//entrada AC630Req 
	
	While ! JBH->(Eof()) .and. JBH->(JBH_FILIAL + JBH_STATUS) == xFilial("JBH") + "3" 	
		If JBH->JBH_TIPO == "000015"  //Transferencia de Curso Calouro e Transferencia de Unidade
		   	aRet := ACScriptReq(JBH->JBH_NUM)
			cCurOri := aRet[12]
			If cCurOri == cCurso   
				aAdd(aReq, {JBH->JBH_NUM})	
			Endif                    
		ElseIf JBH->JBH_TIPO == "000025"	
		   	aRet := ACScriptReq(JBH->JBH_NUM)
			cCurOri := aRet[13]
			If cCurOri == cCurso   
				aAdd(aReq, {JBH->JBH_NUM})	
			Endif                    
		ElseIf JBH->JBH_TIPO == "000026" //Transferencia de Turma
			aRet := ACScriptReq(JBH->JBH_NUM)
			cCurOri := aRet[1]    
			cTurOri := aRet[10] 
			If cCurOri+cTurOri == cCurso+cTurma   
				aAdd(aReq, {JBH->JBH_NUM})	
			Endif       		   
		ElseIf JBH->JBH_TIPO == "000027" //Transferencia de Turno
			aRet := ACScriptReq(JBH->JBH_NUM)
			cCurOri := aRet[14]
			cTurOri := aRet[19]
			If cCurOri+cTurOri == cCurso+cTurma   
				aAdd(aReq, {JBH->JBH_NUM})	
			Endif
			
		EndIf
		
		If ExistBlock("AC630Req")
			lRet :=	ExecBlock("AC630Req", .F., .F., { JBH->JBH_TIPO, cCurso, cTurma, cHabil } )
		Endif
	JBH->(dbSkip())
	End			
EndIf

If Len(aReq) > 0
		cMsg := (STR0009) + CR //O(s) seguinte(s) requerimentos(s) esta(o) em aberto para este curso:
		For nA := 1 to Len(aReq)
			If !(STR0009) + aReq[nA,1] $ cMsg
				cMsg+= STR0010 + aReq[nA,1] + CR   //"REQ"
	        EndIf
		Next nA
		MsgStop(cMsg)
		lRet := .F.
Endif              

If Empty(cCurso) .or. Empty(cTurma) 
	MsgStop (STR0011) //"Favor informar Curso/Turma"
	lRet := .F.
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC630DEL  ºAutor  ³Microsiga           º Data ³  04/20/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui o Curso / Turma Validada                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC630DEL(cCurso,cTurma,cHabil)

Begin Transaction

// -------------------------
// Tabelas envolvendo curso:
If Empty(cTurma)

	// JAJ - Curso X Coordenadores
	// 1 = JAJ_FILIAL+JAJ_CODCUR+JAJ_ITEM
	
	JAJ->(dbSetOrder(1))
	JAJ->(dbSeek(xFilial("JAJ")+cCurso))
	WHILE JAJ->JAJ_CODCUR == cCurso .and. ! JAJ->(Eof())
		JAJ->(RecLock("JAJ",.F.))
		JAJ->(dbDelete())
		JAJ->(MsUnlock())
		JAJ->(dbSkip())
	END

	// JAS - Curso X Período X Disciplina
	// 1 = JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_ITEM
	
	JAS->(dbSetOrder(1))
	JAS->(dbSeek(xFilial("JAS")+cCurso))
	WHILE JAS->JAS_CODCUR == cCurso .and. ! JAS->(Eof())
		JAS->(RecLock("JAS",.F.))
		JAS->(dbDelete())
		JAS->(MsUnlock())
		JAS->(dbSkip())
	END

	// JB5 - Curso X Financeiro
	// 1 = JB5_FILIAL+JB5_CODCUR+JB5_PERLET
	
	JB5->(dbSetOrder(1))
	JB5->(dbSeek(xFilial("JB5")+cCurso))
	WHILE JB5->JB5_CODCUR == cCurso .and. ! JB5->(Eof())
		JB5->(RecLock("JB5",.F.))
		JB5->(dbDelete())
		JB5->(MsUnlock())
		JB5->(dbSkip())
	END
	
	// JB1 - Curso X Disciplinas X Correq
	// 1 = JB1_FILIAL+JB1_CODCUR+JB1_ANOLET+JB1_PERLET+JB1_CODDIS+JB1_CODCOR
	
	JB1->(dbSetOrder(1))
	JB1->(dbSeek(xFilial("JB1")+cCurso))
	WHILE JB1->JB1_CODCUR == cCurso .and. ! JB1->(Eof())
		JB1->(RecLock("JB1",.F.))
		JB1->(dbDelete())
		JB1->(MsUnlock())
		JB1->(dbSkip())
	END

	// JAU - Curso X Itens do Conteúdo Programático
	// 1 = JAU_FILIAL+JAU_CODCUR+JAU_PERLET+JAU_TURMA+JAU_CODDIS+JAU_MATPRF+JAU_ITEM+D
	
	JAU->(dbSetOrder(1))
	JAU->(dbSeek(xFilial("JAU")+cCurso))
	WHILE JAU->JAU_CODCUR == cCurso .and. ! JAU->(Eof())
		JAU->(RecLock("JAU",.F.))
		JAU->(dbDelete())
		JAU->(MsUnlock())
		JAU->(dbSkip())
	END
	
	// JAT - Curso X Conteúdo Programático
	// 1 = JAT_FILIAL+JAT_CODCUR+JAT_PERLET+JAT_TURMA+JAT_CODDIS+JAT_MATPRF
	
	JAT->(dbSetOrder(1))
	JAT->(dbSeek(xFilial("JAT")+cCurso))
	WHILE JAT->JAT_CODCUR == cCurso .and. ! JAT->(Eof())
		JAT->(RecLock("JAT",.F.))
		JAT->(dbDelete())
		JAT->(MsUnlock())
		JAT->(dbSkip())
	END
	
EndIf

// JC7 - Itens X Grade
// 2 = JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE

JC7->(dbSetOrder(2))
JC7->(dbSeek(xFilial("JC7")+cCurso))
WHILE JC7->JC7_CODCUR == cCurso .and. ! JC7->(Eof())
	If ( Empty(cTurma) .or. cTurma == JC7->JC7_TURMA )  .and. ( Empty(cHabil) .or. cHabil == JC7->JC7_HABILI )
		JC7->(RecLock("JC7",.F.))
		JC7->(dbDelete())
		JC7->(MsUnlock())
	EndIf
	JC7->(dbSkip())
END

// JC9 - Docto X Ocorrencias
// 2 = JC9_FILIAL+JC9_CODCUR+JC9_PERLET+JC9_TURMA+JC9_NUMRA

JC9->(dbSetOrder(2))
JC9->(dbSeek(xFilial("JC9")+cCurso))
WHILE JC9->JC9_CODCUR == cCurso .and. ! JC9->(Eof())
	If ( Empty(cTurma) .or. cTurma == JC9->JC9_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JC9->JC9_HABILI )
		JC9->(RecLock("JC9",.F.))
		JC9->(dbDelete())
		JC9->(MsUnlock())
	EndIf
	JC9->(dbSkip())
END

// JBU - Ocorrencias
// 1 = JBU_FILIAL+JBU_NUMRA+JBU_CODCUR+JBU_PERLET+JBU_TURMA+JBU_OCORR

JBU->(dbSetOrder(2))
JBU->(dbSeek(xFilial("JBU")+cCurso))
WHILE JBU->JBU_CODCUR == cCurso .and. ! JBU->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBU->JBU_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBU->JBU_HABILI )
		JBU->(RecLock("JBU",.F.))
		JBU->(dbDelete())
		JBU->(MsUnlock())
	EndIf
	JBU->(dbSkip())
END

// JBE - Curso X Grade Aluno
// 2 = JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_TURMA

JBE->(dbSetOrder(2))
JBE->(dbSeek(xFilial("JBE")+cCurso))
WHILE JBE->JBE_CODCUR == cCurso .and. ! JBE->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBE->JBE_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBE->JBE_HABILI )

		If ExistBlock("ACAtAlu1")
			U_ACAtAlu1("JBE")
		EndIf
	
		JBE->(RecLock("JBE",.F.))
		JBE->(dbDelete())
		JBE->(MsUnlock())

		If ExistBlock("ACAtAlu2")
			U_ACAtAlu2("JBE")
		EndIf
	
	EndIf
	JBE->(dbSkip())
END

// JBS- Apontamento de notas - itens      
// 1 = JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA

JBS->(dbSetOrder(1))
JBS->(dbSeek(xFilial("JBS")+cCurso))
WHILE JBS->JBS_CODCUR == cCurso .and. ! JBS->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBS->JBS_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBS->JBS_HABILI ) 
		JBS->(RecLock("JBS",.F.))
		JBS->(dbDelete())
		JBS->(MsUnlock())
	EndIf
	JBS->(dbSkip())
END

// JBR - Apontamento de notas - header
// 1 = JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_TURMA+JBR_CODDIS+JBR_MATPRF+JBR_CODAVA

JBR->(dbSetOrder(1))
JBR->(dbSeek(xFilial("JBR")+cCurso))
WHILE JBR->JBR_CODCUR == cCurso .and. ! JBR->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBR->JBR_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBR->JBR_HABILI ) 
		JBR->(RecLock("JBR",.F.))
		JBR->(dbDelete())
		JBR->(MsUnlock())
	EndIf
	JBR->(dbSkip())
END

// JBM - Movimentacao
// 3 = JBM_FILIAL+JBM_CURSO+JBM_PERLET+JBM_TURMA

JBM->(dbSetOrder(3))
JBM->(dbSeek(xFilial("JBM")+cCurso))
WHILE JBM->JBM_CURSO == cCurso .and. ! JBM->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBM->JBM_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBM->JBM_HABILI )
		JBM->(RecLock("JBM",.F.))
		JBM->(dbDelete())
		JBM->(MsUnlock())
	EndIf
	JBM->(dbSkip())
END

// JBK - Header de Grade
// 1 = JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_TURMA

JBK->(dbSetOrder(1))
JBK->(dbSeek(xFilial("JBK")+cCurso))
WHILE JBK->JBK_CODCUR == cCurso .and. ! JBK->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBK->JBK_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBK->JBK_HABILI )
		JBK->(RecLock("JBK",.F.))
		JBK->(dbDelete())
		JBK->(MsUnlock())
	EndIf
	JBK->(dbSkip())
END

// JBL - Grade de aula
// 1 = JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF

JBL->(dbSetOrder(1))
JBL->(dbSeek(xFilial("JBL")+cCurso))
WHILE JBL->JBL_CODCUR == cCurso .and. ! JBL->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBL->JBL_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBL->JBL_HABILI )
		JBL->(RecLock("JBL",.F.))
		JBL->(dbDelete())
		JBL->(MsUnlock())
	EndIf
	JBL->(dbSkip())
END

If Empty(cTurma)
	
	// JBN - Turmas Header
	// 1 = JBN_FILIAL+JBN_CODCUR+JBN_PERLET
	
	JBN->(dbSetOrder(1))
	JBN->(dbSeek(xFilial("JBN")+cCurso))
	WHILE JBN->JBN_CODCUR == cCurso .and. ! JBN->(Eof())
		JBN->(RecLock("JBN",.F.))
		JBN->(dbDelete())
		JBN->(MsUnlock())
		JBN->(dbSkip())
	END
	
EndIf

// JCE - Reservas
// 1 = JCE_FILIAL+JCE_CODCUR+JCE_PERLET+JCE_TURMA+JCE_DISCIP+JCE_CODLOC+JCE_CODPRE

JCE->(dbSetOrder(1))
JCE->(dbSeek(xFilial("JCE")+cCurso))
WHILE JCE->JCE_CODCUR == cCurso .and. ! JCE->(Eof())
	If ( Empty(cTurma) .or. cTurma == JCE->JCE_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JCE->JCE_HABILI )
		JCE->(RecLock("JCE",.F.))
		JCE->(dbDelete())
		JCE->(MsUnlock())
	EndIf
	JCE->(dbSkip())
END

// JCH - Faltas alunos itens
// 3 = JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP+JCH_CODAVA+JCH_NUMRA

JCH->(dbSetOrder(3))
JCH->(dbSeek(xFilial("JCH")+cCurso))
WHILE JCH->JCH_CODCUR == cCurso .and. ! JCH->(Eof())
	If ( Empty(cTurma) .or. cTurma == JCH->JCH_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JCH->JCH_HABILI )
		JCH->(RecLock("JCH",.F.))
		JCH->(dbDelete())
		JCH->(MsUnlock())
	EndIf
	JCH->(dbSkip())	
END

// JCG - Faltas alunos header
// 1 = JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_TURMA

JCG->(dbSetOrder(1))
JCG->(dbSeek(xFilial("JCG")+cCurso))
WHILE JCG->JCG_CODCUR == cCurso .and. ! JCG->(Eof())
	If ( Empty(cTurma) .or. cTurma == JCG->JCG_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JCG->JCG_HABILI )
		JCG->(RecLock("JCG",.F.))
		JCG->(dbDelete())
		JCG->(MsUnlock())
	EndIf
	JCG->(dbSkip())
END                         

// JD7 - Historico de notas alteradas
// 1 = JD7_FILIAL+JD7_CODCUR+JD7_PERLET+JD7_HABILI+JD7_TURMA+JD7_CODDIS+JD7_MATPRF+JD7_NUMRA            

JD7->(dbSetOrder(1))
JD7->(dbSeek(xFilial("JD7")+cCurso))
WHILE JD7->JD7_CODCUR == cCurso .and. ! JD7->(Eof())
	If ( Empty(cTurma) .or. cTurma == JD7->JD7_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JD7->JD7_HABILI )
		JD7->(RecLock("JD7",.F.))
		JD7->(dbDelete())
		JD7->(MsUnlock())
	EndIf
	JD7->(dbSkip())
END
          
// JBO - Turmas Salas
// 1 = JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_TURMA

JBO->(dbSetOrder(1))
JBO->(dbSeek(xFilial("JBO")+cCurso))
WHILE JBO->JBO_CODCUR == cCurso .and. ! JBO->(Eof())
	If ( Empty(cTurma) .or. cTurma == JBO->JBO_TURMA ) .and. ( Empty(cHabil) .or. cHabil == JBO->JBO_HABILI )
		JBO->(RecLock("JBO",.F.))
		JBO->(dbDelete())
		JBO->(MsUnlock())
	EndIf
	JBO->(dbSkip())
END

If Empty(cTurma)
	
	// JBQ - Avaliacao
	// 1 = JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_ITEM+DTOS(JBQ_DATA)
	
	JBQ->(dbSetOrder(1))
	JBQ->(dbSeek(xFilial("JBQ")+cCurso))
	WHILE JBQ->JBQ_CODCUR == cCurso .and. ! JBQ->(Eof())
		JBQ->(RecLock("JBQ",.F.))
		JBQ->(dbDelete())
		JBQ->(MsUnlock())
		JBQ->(dbSkip())
	END
	
	// JC6 - Alunos X Documentos
	// 2 = JC6_FILIAL+JC6_CODCUR
	
	JC6->(dbSetOrder(2))
	JC6->(dbSeek(xFilial("JC6")+cCurso))
	WHILE JC6->JC6_CODCUR == cCurso .and. ! JC6->(Eof())
		JC6->(RecLock("JC6",.F.))
		JC6->(dbDelete())
		JC6->(MsUnlock())
		JC6->(dbSkip())
	END
	
	// JAR - Curso X Períodos
	// 1 = JAR_FILIAL+JAR_CODCUR+JAR_PERLET
	
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR")+cCurso))
	WHILE JAR->JAR_CODCUR == cCurso .and. ! JAR->(Eof())
		JAR->(RecLock("JAR",.F.))
		JAR->(dbDelete())
		JAR->(MsUnlock())
		JAR->(dbSkip())
	END
	
	// JAH - Curso
	// 1 = JAH_FILIAL+JAH_CODIGO
	
	JAH->(dbSetOrder(1))
	JAH->(dbSeek(xFilial("JAH")+cCurso))
	WHILE JAH->JAH_CODIGO == cCurso .and. ! JAH->(Eof())
		JAH->(RecLock("JAH",.F.))
		JAH->(dbDelete())
		JAH->(MsUnlock())
		JAH->(dbSkip())
	END

endif

End Transaction

Return NIL