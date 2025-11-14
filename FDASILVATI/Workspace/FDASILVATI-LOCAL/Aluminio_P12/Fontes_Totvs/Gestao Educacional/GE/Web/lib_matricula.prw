#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "LIB_MATR.CH"

Static lExistJI6 := TCCanOpen(RetSqlName("JI6"))
Static lExistJI3 := TCCanOpen(RetSqlName("JI3"))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WGRAVADEP ºAutor  ³WILKER A VALLADARES º Data ³  04/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³GRAVA A MATRICULA DO ALUNO DEPENDENCIA                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cNumrRa  - Numero do RA                                     º±±
±±º          ³cCodCur  - Codigo do Curso Atual                            º±±
±±º          ³cPerlet  - Periodo Atual                                    º±±
±±º          ³cTurma   - Turma Atual                                      º±±
±±º          ³aGravaDP - Dependencia WEB                                  º±±
±±º          ³cHabili  - Codigo da habilitacao                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WGRAVADEP( cNumRA, cCodCur, cPerlet, cTurma, aGravaDP, cHabili )
Local nTam    := Len(aGravaDP)
Local aTamSXS := {}
Local aTemp   := {}
Local cSitDis := ""
Local cCrypt  := ""
Local cKeySE1 := ""
Local aRet    := {}
Local bOk     :=.T.
Local nPos    := 0
Local i, ny
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])

cNumRa   := Padr(cNumRa ,TamSx3("JC7_NUMRA")[1])
cCodCur  := Padr(cCodCur ,TamSx3("JC7_CODCUR")[1])
cPerLet  := Padr(cPerlet,TamSx3("JC7_PERLET")[1])


// Array do Post da web :
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aGravaDP[n][1] = Codigo do Curso                                   ³
//³aGravaDP[n][2] = Codigo da Disciplina a ser Matriculada/Equivalente³
//³aGravaDP[n][3] = Periodo                                           ³
//³aGravaDP[n][4] = Turma                                             ³
//³aGravaDP[n][5] = Tipo do Curso                                     ³
//³aGravaDP[n][6] = Disciplina Reprovada                              ³
//³aGravaDP[n][7] = Habilitacao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


AADD(aTamSXS,TamSx3("JC7_CODCUR")[1])
AADD(aTamSXS,TamSx3("JC7_DISCIP")[1])
AADD(aTamSXS,TamSx3("JC7_PERLET")[1])
AADD(aTamSXS,TamSx3("JC7_TURMA")[1])
AADD(aTamSXS,TamSx3("JAH_TIPO")[1])
AADD(aTamSXS,TamSx3("JC7_DISCIP")[1])
AADD(aTamSXS,TamSx3("JC7_HABILI")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   Verificação da Disponibilidade de Vagas antes de Iniciar o Processo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for i := 1 to nTam
	
	aTemp := aGravaDP[i]
	
	aTemp[1] := Padr(aTemp[1] ,aTamSXS[1])
	aTemp[2] := Padr(aTemp[2] ,aTamSXS[2])
	aTemp[3] := Padr(aTemp[3] ,aTamSXS[3])
	aTemp[4] := Padr(aTemp[4] ,aTamSXS[4])
	aTemp[5] := Padr(aTemp[5] ,aTamSXS[5])
	aTemp[6] := Padr(aTemp[6] ,aTamSXS[6])
	aTemp[7] := Padr(aTemp[7] ,aTamSXS[7])
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar disponibilidade de vaga atraves da funcao do ERP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Opcoes para a AcaVerJCE                                                                                                    ³
	//³------------------------------------------                                                                                 ³
	//³Chamada :                                                                                                                  ³
	//³AcaVerJCE(cCodCurso, cCodPerLet, cCodTurma, cCodDisciplina, cLocal, cPredio, cAndar, cSala, cDiaSem, cHora1, cHora2, nTipo)³
	//³                                                                                                                           ³
	//³                                                                                                                           ³
	//³1 - Efetiva Reserva                                                                                                        ³
	//³2 - Cancela a Reserva                                                                                                      ³
	//³3 - Efetiva Reserva, Atualizando a Qtd Ocupada                                                                             ³
	//³4 - Verifica se tem vaga                                                                                                   ³
	//³5 - Desfaz a ocupacao da vaga                                                                                              ³
	//³6 - Matricula o aluno sem passar pela reserva                                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbselectarea("JBL")
	dbsetorder(4)  // disciplina selecionada+curso+habilitacao+perlet+turma
	
	if dbseek(xFilial("JBL") +aTemp[2]+aTemp[1]+aTemp[3]+aTemp[7]+aTemp[4])
		bOK	:= AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, 4)		 	   
	else
		bOk := .F.
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao existir disponibilidade de vaga para qualquer uma das disciplinas informadas na web³
	//³O sistema deverá abortar o procedimento de gravacao da grade                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	if ! bOk
		Return {STR0001,STR0002} //"ERRO" - "Nao há vagas disponíveis para as disciplinas informadas"
	endif
next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                           *** INICIO DA GRAVACAO ***                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

for i := 1 to nTam
	aTemp := aGravaDP[i]
	
	aTemp[1] := Padr(aTemp[1] ,aTamSXS[1])
	aTemp[2] := Padr(aTemp[2] ,aTamSXS[2])
	aTemp[3] := Padr(aTemp[3] ,aTamSXS[3])
	aTemp[4] := Padr(aTemp[4] ,aTamSXS[4])
	aTemp[5] := Padr(aTemp[5] ,aTamSXS[5])
	aTemp[6] := Padr(aTemp[6] ,aTamSXS[6])     
	aTemp[7] := Padr(aTemp[7] ,aTamSXS[7])
	
	dbSelectArea("JC7")
	dbSetOrder(4)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verificar se eh uma gravacao de DP ou para OPCIONAL³
	//³ou se eh uma ADAPTACAO, caso seja, ignorar regras  ³
	//³de alteracao da JC7                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos :=  Ascan(HttpSession->aDisBloq,{|aVal| aVal[5] == aTemp[6]})
	
	if	HttpSession->copc != "4" .AND. ; // OPTATIVA
		HttpSession->copc != "5"		// EXTERNA

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*** Pesquisar os dados do curso/turma/periodo/disciplina que originaram a DP³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if nPos > 0
			// ::: ALTERACAO DO JC7
			// numra+curso+disciplina reprovada+periodo
			if dbseek(xFilial("JC7") +HttpSession->aDisBloq[nPos][1]+HttpSession->aDisBloq[nPos][2]+aTemp[6]+HttpSession->aDisBloq[nPos][3]+HttpSession->aDisBloq[nPos][8])
						
				While JC7->JC7_FILIAL == xFilial("JC7") .and. ;
					JC7->JC7_NUMRA  == HttpSession->aDisBloq[nPos][1]     	.and. ;
					JC7->JC7_CODCUR == HttpSession->aDisBloq[nPos][2]    	.and. ;
					JC7->JC7_DISCIP == aTemp[6]					         	.and. ;
					JC7->JC7_PERLET == HttpSession->aDisBloq[nPos][3]  	.and. ;
		    		JC7->JC7_HABILI == HttpSession->aDisBloq[nPos][8]   	.and. ;
					! JC7->(EOF())
					
					// alteracao no registro
					if RecLock("JC7",.F.)
						cSitDis         := JC7->JC7_SITDIS
						JC7->JC7_CURDP  := cCodCur
						JC7->JC7_PERDP  := cPerLet
						JC7->JC7_HABDP  := cHabili
						JC7->JC7_TURDP  := cTurma
						JC7->JC7_DISDP  := aTemp[2]
						JC7->JC7_SITDP  := if(aTemp[5]=="003","006",if(HttpSession->copc=="3" .OR. HttpSession->copc=="7","001","002"))
						JC7->JC7_DPBAIX := "1"
						JC7->(MsUnlock())
					else
						Return {STR0001,STR0003} // ERRO - "Não foi possível alocar o registro para gravação"
					endif
					JC7->(dbskip())
				End
			// Adaptacao nem sempre tera um JC7 original para atualizar, entao nao retorna erro caso nao econtre.
			elseif HttpSession->copc <> "3" .AND. HttpSession->copc <> "7"
				Return {STR0001,STR0004} // ERRO - "Aluno não encontrado na grade para este curso"
			endif
			
		endif
		
	endif
	
	// pesquisa na JBL a nova grade
	dbselectarea("JBL")
	dbsetorder(4)  // disciplina selecionada+curso+perlet+turma
	
	if dbseek(xFilial("JBL") +aTemp[2]+aTemp[1]+aTemp[3]+aTemp[7]+aTemp[4])
		
		// :::: EFETIVAR A VAGA COM  A FUNCAO DO ERP
		bOk	:= AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, 6)
		
		if ! bOk
			Return {STR0001,STR0005} // ERRO - "Não foi possível efetivar a vaga ( alocação )"
		endif
		
		// navegar na grade e inserir na JC7
		While JBL->JBL_FILIAL == xFilial("JBL") .and. ;
			JBL->JBL_CODDIS == aTemp[2]  .and. ;
			JBL->JBL_CODCUR == aTemp[1]  .and. ;
			JBL->JBL_PERLET == aTemp[3]  .and. ;
			JBL->JBL_HABILI == aTemp[7]  .and. ;
			JBL->JBL_TURMA  == aTemp[4]  .and. ;
			! JBL->(EOF())
			
			// :: INCLUSAO DA JC7
			// ::::::::::::::::::::::::::::::::::::::::::::::::
			
			
			if RecLock("JC7",.T.)
				JC7->JC7_FILIAL 	:= xFilial("JC7")
				JC7->JC7_NUMRA      := cNumRa
				JC7->JC7_CODCUR     := cCodCur
				JC7->JC7_PERLET     := cPerlet
				JC7->JC7_HABILI     := cHabili
				JC7->JC7_TURMA      := cTurma
				JC7->JC7_DISCIP     := aTemp[2]
				JC7->JC7_CODLOC 	:= JBL->JBL_CODLOC
				JC7->JC7_CODPRE 	:= JBL->JBL_CODPRE
				JC7->JC7_ANDAR  	:= JBL->JBL_ANDAR
				JC7->JC7_CODSAL		:= JBL->JBL_CODSAL
				
				if HttpSession->copc == "3" .OR. HttpSession->copc == "7" // ADAPTACAO OU ADAPTCAO EAD
					JC7->JC7_SITDIS 	:= "001"
				elseif HttpSession->copc == "4" .OR. HttpSession->copc == "5" //OPCIONAL ou EXTERNA
					JC7->JC7_SITDIS 	:=  "010"
				else
					JC7->JC7_SITDIS 	:= iif(aTemp[5]=="003","006","002")
				endif
				
				JC7->JC7_SITUAC 	:= "1"
				JC7->JC7_DIASEM		:= JBL->JBL_DIASEM
				JC7->JC7_CODHOR		:= JBL->JBL_CODHOR
				JC7->JC7_HORA1		:= JBL->JBL_HORA1
				JC7->JC7_HORA2		:= JBL->JBL_HORA2
				JC7->JC7_CODPRF		:= JBL->JBL_MATPRF
				JC7->JC7_CODPR2		:= JBL->JBL_MATPR2
				JC7->JC7_CODPR3		:= JBL->JBL_MATPR3
				JC7->JC7_CODPR4		:= JBL->JBL_MATPR4
				JC7->JC7_CODPR5		:= JBL->JBL_MATPR5
				JC7->JC7_CODPR6		:= JBL->JBL_MATPR6
				JC7->JC7_CODPR7		:= JBL->JBL_MATPR7
				JC7->JC7_CODPR8		:= JBL->JBL_MATPR8
				JC7->JC7_OUTCUR 	:= aTemp[1]
				JC7->JC7_OUTPER 	:= aTemp[3]
				JC7->JC7_OUTHAB  	:= aTemp[7]
				JC7->JC7_OUTTUR 	:= aTemp[4]
				
				if HttpSession->copc $ "1236"
					JC7->JC7_CURORI 	:= HttpSession->aDisBloq[nPos][2]
					JC7->JC7_PERORI 	:= HttpSession->aDisBloq[nPos][3]
					JC7->JC7_HABORI 	:= HttpSession->aDisBloq[nPos][8]
					JC7->JC7_TURORI 	:= HttpSession->aDisBloq[nPos][4]
					JC7->JC7_DISORI 	:= aTemp[6]
					JC7->JC7_SITORI 	:= cSitDis
                    //Faz a gravação da sequencia, conforme a alocacao do aluno.
					If JC7->(FieldPos("JC7_SEQ")) > 0
						dbSelectArea("JBE")
						dbSetOrder(3)	//JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR
						JBE->(dbSeek(xFilial("JBE")+HttpSession->aDisBloq[nPos][6]+HttpSession->aDisBloq[nPos][1]+HttpSession->aDisBloq[nPos][2]))
						JC7->JC7_SEQ := JBE->JBE_SEQ
					EndIf
				endif
				
				JC7->(MsUnlock())

				if lExistJI6 .and. lExistJI3
				 						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Varre a tabela JI3 buscando todos os componentes do curso³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
					dbSelectArea("JI3")
					dbSetOrder(2) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_COMP
					JI3->(dbSeek(xFilial("JI3") + cCodCur))
					
					While !JI3->(Eof()) .And. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial("JI3")+cCodCur
	
						RecLock("JI6", .T.)			
						JI6->JI6_FILIAL := xFilial("JI6")
						JI6->JI6_NUMRA  := cNumRa
						JI6->JI6_CODCUR := cCodCur
						JI6->JI6_COMP	:= JI3->JI3_COMP
						JI6->JI6_SITUAC := "1" 	//1-Cursando
						JI6->(MsUnLock())
							
						JI3->(DbSkip())
						
					EndDo
				endif
				
			else
				Return {STR0001,STR0006} // ERRO - "Não foi possível alocar o registro para inclusão da grade"
			endif
			
			JBL->(dbskip())
		End
	else
		Return {STR0001,STR0007} // ERRO - "Grade não encontrada [JBL]"
	endif
next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criptografando o numero do titulo gerado para ser passado para web³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTitulo := Ac680Bolet("      ",,cNumRa, cNumRa, cCodCur, cCodCur, 0, cPerlet, cTurma, , , ,.T., , , cHabili )

if len(aTitulo) > 0
	for nY := 1 to len(aTitulo)
		cKeySE1 := aTitulo[nY]
		cCrypt := ACAWCrip(cKeySE1)
		AADD(aRet,cCrypt)
	next nY
endif
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WCONFLIT  ºAutor  ³WILKER A VALLADARES º Data ³  10/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³VERIFICA O CONFLITO DE HORARIOS NA GRADE                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cCodDis  - Codigo da Disciplina                             º±±
±±º          ³cCodCur  - Codigo do Curso                                  º±±
±±º          ³cPerlet  - Periodo                                          º±±
±±º          ³cTurma   - Turma                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBS       ³ Esta funcao utiliza uma sessao criada no site contendo     º±±
±±º          ³ a grade que o aluno esta cursando. Procedimento adotado    º±±
±±º          ³ por performance                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WCONFLIT( cCodDis, cCodCur, cPerlet, cTurma, cHabili )

Local bRetorno := .F.
Local bPresenc := .F.
Local nTam     := Len(HttpSession->aGradeJC7) 
Local dDataI2, dDataF2
Local i
Default cHabili := ""

cCodDis := Padr(cCodDis,TamSx3("JBL_CODDIS")[1])
cCodCur := Padr(cCodCur,TamSx3("JBL_CODCUR")[1])
cPerlet := Padr(cPerlet,TamSx3("JBL_PERLET")[1])
cTurma  := Padr(cTurma ,TamSx3("JBL_TURMA")[1])
cHabili := Padr(cHabili,TamSx3("JBL_HABILI")[1])

// CONTEUDO DA SESSAO
// aGradeJC7 ={JC7->JC7_DISCIP, JC7->JC7_DIASEM,JC7->JC7_HORA1,JC7->JC7_HORA2, dDataI, dDataF, JC7->JC7_SITUAC, JC7->JC7_SITDIS, JC7->JC7_CODCUR, JC7->JC7_OUTCUR }

//JC7
for i := 1 to nTam
	
	aTemp := HttpSession->aGradeJC7[i]	
	
	dbselectarea("JBL")
	dbsetorder(4)
	if dbseek( xFilial("JBL")+cCodDis+cCodCur+cPerlet+cHabili+cTurma )
		
		// ::::::::: JBL :::::::::::::
		While  ! JBL->(Eof()) .AND. xFilial("JBL") == JBL->JBL_FILIAL .AND. ;
			JBL->JBL_CODDIS == cCodDis .AND. JBL->JBL_CODCUR == cCodCur .AND.  ;
			JBL->JBL_PERLET == cPerlet .AND.  ;
			JBL->JBL_HABILI == cHabili .AND.  ;
			JBL->JBL_TURMA  == cTurma
			
			
			// :::::::::::: JBL ::::::::::::
			// pesquisar data ini e fim na JBL - REGRA JBL/JAR
			if Empty(JBL->JBL_DATA1) .AND. Empty(JBL->JBL_DATA2)
				dbselectarea("JAR")
				dbsetorder(1)
				if JAR->(dbseek(xFilial("JAR")+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI))
					dDataI2 := JAR->JAR_DATA1
					dDataF2 := JAR->JAR_DATA2
				else
					dDataI2 := JBL->JBL_DATA1
					dDataF2 := JBL->JBL_DATA2
				endif
			else
				dDataI2 := JBL->JBL_DATA1
				dDataF2 := JBL->JBL_DATA2
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³*** obs : a verificacao da data na jbl/jar para o registro da JC7 ja foi feito na w_mat_0000.apw³
			//³para otimizar o processo                                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Parametros da ACCONFLIT                                                         ³
			//³                                                                                ³
			//³cHoraI1 - Hora Inicio da primeira aula                                          ³
			//³cHoraF1 - Hora Final da primeira aula                                           ³
			//³cHoraI2 - Hora Inicio da segunda aula                                           ³
			//³cHoraF2 - Hora Final da segunda aula                                            ³
			//³cDiaSem1- Dia da semana da primeira aula                                        ³
			//³cDiaSem2- Dia da semana da segunda aula                                         ³
			//³dDataI1 - Data inicio da primeira aula                                          ³
			//³dDataF1 - Data final da primeira aula                                           ³
			//³dDataI2 - Data inicio da segunda aula                                           ³
			//³dDataF2 - Data final da segunda aula                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			bRetorno := ACConflit( aTemp[3], aTemp[4], JBL->JBL_HORA1, JBL->JBL_HORA2, aTemp[2], JBL->JBL_DIASEM, aTemp[5], aTemp[6], dDataI2, dDataF2 )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³verificar se o curso eh presencial sim ou nao, caso o JC7_OUTCUR estiver em branco³
			//³fazer a pesquisa com o JC7_CODCUR                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			if !Empty(aTemp[10]) // JC7_OUTCUR
				bPresenc := ! AC060NPres( aTemp[10], JBL->JBL_CODCUR, aTemp[1], JBL->JBL_CODDIS )
			else // JC7_CODCUR
				bPresenc := ! AC060NPres( aTemp[9], JBL->JBL_CODCUR, aTemp[1], JBL->JBL_CODDIS )
			endif
			
			// caso haja algum conflito, invalidar esta linha no aph
			if bRetorno // houve conflito, validar se o curso eh presencial ou nao
				if bRetorno .and. bPresenc
					Return bRetorno // retornar conflito pois o curso eh presencial
				else
					Return ! bRetorno
				endif
			endif
			
			JBL->(dbskip())
		End
	Endif
next i
RETURN bRetorno



/* -- VERIFICA QUAIS AS DISCIPLINAS OPCIONAIS -- */
/* AUTOR. WILKER */

FUNCTION WOPCIONAL(cNumRa,cCodCur,cPerlet,cTurma,cOpcao, cHabili)
Local aRet   := {}
Local cQuery := ""
Local aArea  := GetArea()
Default cHabili:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔ¿
//³Verificar no JBE o campo jbe_tipo e se estiver = 2 exibir uma mensagem abortando o restante dp processo                                                                                                 ³
//³Tabela JAS tipo Optativa                                                                                                                                                                                ³
//³Neste caso irá buscar as disciplinas do tipo optativa                                                                                                                                                   ³
//³Aplicar função a350prereq (fonte acaa350) este fonte voltará uma array quando não vazio a disciplina estiver ok. Só deverá considerar array vazio.                                                      ³
//³Retirar as disciplinas Optativas já cursadas utilizando a JC7 fazendo join com a JBE cinsiderando o o campo ativo (1,2,5) e situação JC7 <> de (7,8,9,A), join com a JAE com o tipo diferente de estágio³
//³                                                                                                                                                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÔÙ

dbselectarea("JBE")
dbsetorder(1)

if JBE->(dbseek(xfilial("JBE")+cNumra+cCodCur+cPerlet+cHabili+cTurma))
	// se for tipo 2... parar o processamento
	if JBE->JBE_TIPO == "2"
		Restarea(aArea)
		Return aRet
	endif
endif

// fazer a regra de validacao
cQuery := " SELECT JAS_CODDIS, JAS_CODCUR, JAS_PERLET, JAS_HABILI  "
cQuery += " FROM "
cQuery += RetSqlName("JAS")+" JAS "
cQuery += " WHERE JAS.JAS_FILIAL = "+valtosql( xFilial("JAS") )
cQuery += "   AND JAS.JAS_CODCUR = "+valtosql( cCodCur )
cQuery += "   AND JAS.JAS_PERLET <= "+valtosql( cPerlet )
cQuery += "   AND JAS.JAS_HABILI =  "+valtosql( cHabili )
cQuery += "  AND JAS.JAS_TIPO = '2' "
cQuery += "   AND JAS.JAS_CODDIS NOT IN (SELECT JAE.JAE_CODIGO "
cQuery += "         FROM "
cQuery += RetSqlName("JC7")+" JC7, "
cQuery += RetSqlName("JAE")+" JAE "
cQuery += "         WHERE JC7.JC7_FILIAL = "+valtosql( xfilial("JC7") )
cQuery += "           AND JC7.JC7_NUMRA = "+valtosql( cNumRa )
cQuery += "           AND JC7.JC7_CODCUR = "+valtosql( cCodCur )
cQuery += "           AND JC7.JC7_SITUAC NOT IN ('7','8','9','A') "
cQuery += "           AND JC7.D_E_L_E_T_ <> '*' "
cQuery += "           AND JAE.JAE_FILIAL = "+valtosql( xFilial("JAE") )
cQuery += "           AND JAE.JAE_CODIGO = JC7.JC7_DISCIP "

// se for opcional, condicao do jae_tipo eh diferente de 03, senao, se for optativa jae_tipo eh igual de 03
//                                                            
// - retirado manutencao - 15/05/2003
/*
cOpcao := iif(cOpcao == "4"," <> '003'"," = '003'")
cQuery += "           AND JAE.JAE_TIPO "+cOpcao
*/

cQuery += "           AND JAE.D_E_L_E_T_ <> '*') "

OPEN QUERY cQuery ALIAS "OPCAO"

dbselectarea("JC7")
dbsetorder(5)

While ! OPCAO->(  Eof() )
	AADD(aRet,{OPCAO->JAS_CODDIS,OPCAO->JAS_CODCUR,OPCAO->JAS_PERLET,OPCAO->JAS_HABILI})
	
	OPCAO->(dbskip())
End

CLOSE QUERY "OPCAO"

RestArea(aArea)
Return aRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WADAPTH   ºAutor  ³WILKER              º Data ³  04/15/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ VERIFICAR SE DENTRO DO PERIODO PARA SER UTILIZADO NA       º±±
±±º          ³ REGRA DO CALCULO, RETORNA VERDADEIRO CASO ESTEJA NO        º±±
±±º          ³ MESMO PERIODO SENAO RETORNA FALSO                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WDAPTH(cCodCur,cCodDis,cPerlet,cTurma, cHabili)
Local nPos       := 0
Local aTemp      := {}
Local aSemana    := {}
Local aSemMAT    := {}
Local cMaior     := "00:00"
Local cMenor     := "99:99"
Local cCodCurATU := ""
Local cPerletATU := ""
Local cTurmaATU  := ""
Local cHabiliATU := ""
Local cQuebra    := "" // quebra por dia da semana
Local i
Default cHabili  := "" 

cCodDis := Padr(cCodDis,TamSx3("JBL_CODDIS")[1])
cCodCur := Padr(cCodCur,TamSx3("JBL_CODCUR")[1])
cPerlet := Padr(cPerlet,TamSx3("JBL_PERLET")[1])
cHabili := Padr(cHabili,TamSx3("JBL_HABILI")[1])
cTurma  := Padr(cTurma ,TamSx3("JBL_TURMA")[1])

// posicionar na atual
cCodCurATU := Padr(Httpsession->ccurso,TamSx3("JBL_CODCUR")[1])
cPerletATU := Padr(Httpsession->perlet,TamSx3("JBL_PERLET")[1])
cHabiliATU := Padr(Httpsession->habilitacao,TamSx3("JBL_HABILI")[1])
cTurmaATU  := Padr(Httpsession->turma ,TamSx3("JBL_TURMA")[1])

dbselectarea("JBL")
dbsetorder(3)       // curso+periodo+habilitacao+turma+dia da semana
if dbseek( xFilial("JBL")+cCodCurATU+cPerletATU+cHabiliATU+cTurmaATU )
	
	cQuebra := JBL->JBL_DIASEM
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³primeiro pesquisa os horarios por semana do curso atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	While  ! JBL->(Eof()) .AND. xFilial("JBL") == JBL->JBL_FILIAL .AND. ;
		JBL->JBL_CODCUR == cCodCurATU .AND.  ;
		JBL->JBL_PERLET == cPerletATU .AND.  ;
		JBL->JBL_HABILI==  cHabiliATU .AND.  ;
		JBL->JBL_TURMA == cTurmaATU
		
		if cQuebra <> JBL->JBL_DIASEM
			AADD(aSemana,{cQuebra,cMenor,cMaior}) // guarda horario inicial e final por dia de semana
			cQuebra := JBL->JBL_DIASEM
			cMenor := "99:99"
			cMaior := "00:00"
		endif
		
		if  JBL->JBL_HORA1 <= cMenor
			cMenor := JBL->JBL_HORA1
		endif
		
		if  JBL->JBL_HORA2 >= cMaior
			cMaior := JBL->JBL_HORA2
		endif
		
		cQuebra := JBL->JBL_DIASEM
		JBL->(dbskip())
	End
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³depois pesquisa a grade do curso passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBL->(dbgotop())
JBL->(dbsetorder(4)	)

if dbseek( xFilial("JBL")+cCodCurATU+cPerletATU+cTurmaATU )
	
	cQuebra := JBL->JBL_DIASEM
	cMenor := "99:99"
	cMaior := "00:00"
	
	While  ! JBL->(Eof()) .AND. xFilial("JBL") == JBL->JBL_FILIAL .AND. ;
		JBL->JBL_CODDIS == cCodDis .AND.  ;
		JBL->JBL_CODCUR == cCodCur .AND.  ;
		JBL->JBL_PERLET == cPerlet .AND.  ;
		JBL->JBL_HABILI == cHabili .AND.  ;
		JBL->JBL_TURMA == cTurma
		
		if cQuebra <> JBL->JBL_DIASEM
			AADD(aSemMAT,{cQuebra,cMenor,cMaior}) // guarda horario inicial e final por dia de semana
			cQuebra := JBL->JBL_DIASEM
			cMenor := "99:99"
			cMaior := "00:00"
		endif
		
		if  JBL->JBL_HORA1 <= cMenor
			cMenor := JBL->JBL_HORA1
		endif
		
		if  JBL->JBL_HORA2 >= cMaior
			cMaior := JBL->JBL_HORA2
		endif
		
		cQuebra := JBL->JBL_DIASEM
		
		JBL->(dbskip())
	End
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fazer a comparacao entre os 2 arrays³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTam := Len(aSemana)
for i := 1 to nTam
	aTemp := aSemana[i]
	nPos := aScan( aSemMAT, { |x| Alltrim(x[1]) == aTemp[1] } ) // se existir referencia ao dia da semana
	
	if nPos > 0 // se for maior , eh pq existe aula neste mesmo dia
		if aTemp[2] >= aSemMat[nPos][2] .AND. aTemp[3] <= aSemMat[nPos][3]
			Return .T. // esta no mesmo periodo
		endif
	endif
next i
Return .F.
