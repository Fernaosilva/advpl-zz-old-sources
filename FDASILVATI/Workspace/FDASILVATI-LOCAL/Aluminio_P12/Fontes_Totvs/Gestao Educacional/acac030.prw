#Include "Protheus.ch"
#Include "Acac030.ch"                                                                      




/*                                                              	
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAC030  ³ Autor ³ Marco Aurelio         ³ Data ³ 05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consulta de notas e media final por turma                   ³±±
±±³          ³                                                            ³±±
±±³          ³Possibilita a consulta das notas de cada avaliacao e das    ³±±
±±³          ³medias de todos os alunos de um turma/disciplina            ³±±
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
Function ACAC030()
           
Private lExistJI1 	:= TCCanOpen(RetSqlName("JI1"))
Private lJCHItem		:= JCH->( FieldPos( "JCH_ITEM" ) ) > 0
Private aRotina   := MenuDef()
Private cCadastro := OemtoAnsi(STR0003)		//"Consulta de Notas/Medias"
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a nova rotina de Browse para a Consulta de Notas e ³
//³Faltas.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC030Brw()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAC030Man     ³ Autor ³ Marco Aurelio   ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as notas e media dos alunos referente a disciplina e ³±±
±±³          ³ as avaliacoes                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAC030Man                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acac030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAC030Man(cAlias,nReg,nOpc,cCaracter)

Local aArea      := GetArea()	// Salva ambiente anterior
Local cArqTRB    := "" 			// Tabela temporaria com as notas dos alunos a serem exibidas na GetDados
Local cNumRa     := "" 			// Numero do RA do aluno a ser usado como chave de filtro
Local nInd       := 0			// Indexador de laco For/Next
Local nAval      := 0			// Determina a quantidade de Avaliacoes(JBQ) relacionadas ao curso 
Local aAvalia    := {}			// Armazena dados referentes as Avaliacoes(JBQ) relacionadas ao curso	
Local nElem      := 0			// Posicao referente ao Codigo da Avaliacao no array aAvalia{}
Local lAppend    := .f.			// Determina se e para incluir ou ao registro no TRB
Local aExibe     := {}			// Array com campos a serem exibidos na Encoice()
Local oDlg 						// Janela de dados
Local nFaltas	:= 0
Local nIndexJC7	:= 0
Local aButtons	:= {}
Local aNotAva	:= {}
Local aEncNot   := {}			// Vetor com a media e situacao final do aluno obtida apos o encerramento de notas automatico
Local nAbono    := 0     
Local cKey      := "" 
Local cDiscip   := ""  
Local lRet      := .f.  
Local aNumra    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do arquivo de temporario de Notas e Media ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTRB := {{ "TRB_NOME"  , "C", 40, 0 },;
					{ "TRB_RA"    , "C", 15, 0 }}

Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aHeader[0]
Private aCols := {}
Private lConceito  := .f.			// Determina se o criterio de avaliacao e conceito 
Private aSx3Box    := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )

default cCaracter := "N"

if cCaracter == "N" //Notas existem 
	jbr->( dbGoTo(nReg) )
	cAlias := "JBR"
	aExibe := {"JBR_CODCUR","JBR_DCURSO","JBR_PERLET","JBR_HABILI","JBR_DHABIL","JBR_TURMA","JBR_CODDIS","JBR_DDISCI","JBR_MATPRF","JBR_NOME"}
	cKey   := jbr->jbr_codcur+jbr->jbr_perlet+jbr->jbr_habili
	cDiscip:= oGrid:aArray[oGrid:nAt,7]
else  
	jcg->( dbGoTo(nReg) )
	cAlias := "JCG"
	aExibe := {"JCG_CODCUR","JCG_DCURSO","JCG_PERLET","JCG_HABILI","JCG_DHABIL","JCG_TURMA","JCG_DISCIP","JCG_DDISCI","JCG_MATPRF"}
	cKey   := jcg->jcg_codcur+jcg->jcg_perlet+jcg->jcg_habili
	cDiscip:= oGrid:aArray[oGrid:nAt,7]
endif
A030Concei(@lConceito)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera aHeader com base no arquivo temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aHeader,{ "R.A.","TRB_RA"  ,"",15,0,"","","C","",""} )
Aadd(aHeader,{ "Nome","TRB_NOME","",40,0,"","","C","",""} )

SX3->(dbSetOrder(2))
SX3->(dBSeek("JBS_NOTA"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona JBQ(Curso X Avaliacoes) para apurar numero de avaliacoes para o curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBQ") // Curso X Avaliacoes
dbSetOrder(1)		// Curso + Periodo Letivo + Item + Data

MsSeek(xFilial("JBQ")+cKey)

While JBQ->JBQ_FILIAL+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI == xFilial("JBQ")+cKey
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera colunas referentes as notas na GetDados usando a descricao de cada ³
	//³ Avaliacao como titulo destas.											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nAval++
	
	Aadd(aCampoTRB,{ "TRB_NOTA"+JBQ->JBQ_CODAVA, Iif(lConceito,"C","N"), Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL) })
	Aadd(aHeader,{ AllTrim(JBQ->JBQ_DESC),"TRB_NOTA"+JBQ->JBQ_CODAVA,Iif(lConceito,"!",ACPicture("JBS_NOTA")),Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL),"","","C","",""} )
	Aadd(aAvalia  ,{ JBQ->JBQ_CODAVA,AllTrim(JBQ->JBQ_DESC)})

	dbSkip()

Enddo
	
Aadd(aCampoTRB,	{ "TRB_MEDIA" , Iif(lConceito,"C","N"), Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL) }) 
Aadd(aHeader,{ "Media Final","TRB_MEDIA",Iif(lConceito,"!",ACPicture("JBS_NOTA")),Iif(lConceito,1,TamSX3("JBS_NOTA")[1]),Iif(lConceito,0,SX3->X3_DECIMAL),"","",Iif(lConceito,"C","N"),"",""} )

SX3->(dbSetOrder(2))
SX3->(dBSeek("JCH_QTD"))    

Aadd(aCampoTRB,	{ "TRB_FALTAS" , "N",  SX3->X3_TAMANHO, SX3->X3_DECIMAL })   
Aadd(aHeader,{ "Faltas","TRB_FALTAS",ACPicture("JCH_QTD"),SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","","N","",""} ) //"Faltas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciiona à Consulta de Notas e Faltas a Coluna Abono de Faltas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JCH->( FieldPos("JCH_ABNQTD") ) > 0
	SX3->(dBSeek("JCH_ABNQTD"))
	Aadd(aCampoTRB,	{ "TRB_ABNQTD" , "N", SX3->X3_TAMANHO, SX3->X3_DECIMAL }) 
	Aadd(aHeader,{ "Abono/Faltas","TRB_ABNQTD",ACPicture("JCH_ABNQTD"),SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","","N","",""} ) //"Faltas"
endif

Aadd(aCampoTRB,	{ "TRB_SITUAC", "C",  1, 0 }) 
Aadd(aHeader,{ "Situacao","TRB_SITUAC","",1,0,"","","C","",""} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo temporario de Notas e Faltas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampoTRB, .T.)

dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o arquivo JBS (Itens do Apontamento de Notas do Aluno)³
//³ para geracao do arquivo temporario                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBS")	// Itens do Apontamento de Notas do Aluno
dbSetOrder(3)		// Curso + Periodo Letivo + Turma + Disciplina + Aluno + Avaliacao

cKey := oGrid:aArray[oGrid:nAt,2]+oGrid:aArray[oGrid:nAt,4]+oGrid:aArray[oGrid:nAt,9]+oGrid:aArray[oGrid:nAt,6]+cDiscip

If MsSeek(xFilial("JBS")+cKey)    

	While 	JBS->JBS_FILIAL+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JBS->JBS_CODDIS ==;
			xFilial("JBS")+cKey
	
		lAppend := .f.	    
	    cNumRA  := JBS->JBS_NUMRA
	    aadd( aNumra, cNumRA )	
	
		AADD(aCols,Array(Len(aHeader)+1))
	
		While JBS->JBS_FILIAL+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JBS->JBS_CODDIS+JBS->JBS_NUMRA ==;
		      xFilial("JBS")+cKey+cNumRA
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Arquivo de Trabalho. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("TRB")
				
			If !lAppend
				nIndexJC7 := Iif(JBS->JBS_OUTRAT == "1", 8, 1)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inclui novo registro quando for aluno diferente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				RecLock("TRB", .T.)
				
				TRB->TRB_NOME := Posicione("JA2",1,xFilial("JA2")+JBS->JBS_NUMRA,"JA2_NOME")
				TRB->TRB_RA   := JBS->JBS_NUMRA
	
				aCols[Len(aCols)][1] := TRB->TRB_RA
				aCols[Len(aCols)][2] := TRB->TRB_NOME
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JC7 (Itens do Aluno x Grade Curricular) para pegar a media e a ³
				//³ situacao do aluno													  			  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JC7")	// Itens do Aluno x Grade Curricular
				dbSetOrder(nIndexJC7)  // RA + Curso + Periodo Letivo + Turma + Disciplina
				MsSeek(xFilial("JC7")+JBS->JBS_NUMRA+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JBS->JBS_CODDIS)

				dbSelectArea("JCH")
				JCH->(dbSetOrder(2))
				JCH->(dbSeek(xFilial("JCH")+JC7->JC7_NUMRA+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JC7->JC7_DISCIP))
		
				nFaltas := 0 
				nAbono  := 0
				While xFilial("JCH")+JC7->JC7_NUMRA+JBS->JBS_CODCUR+JBS->JBS_PERLET+JBS->JBS_HABILI+JBS->JBS_TURMA+JC7->JC7_DISCIP == JCH->JCH_FILIAL+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP .and. ! JCH->(eof())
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
				TRB->TRB_FALTAS := nFaltas
				TRB->TRB_SITUAC := aEncNot[1,3]       
				//Abono de Faltas
			    if JCH->( FieldPos("JCH_ABNQTD") ) > 0    
			        TRB->TRB_ABNQTD := nAbono                 								
					aCols[Len(aCols)][5 + nAval]        := TRB->TRB_ABNQTD
					aCols[Len(aCols)][6 + nAval]        := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
				else
					aCols[Len(aCols)][5 + nAval]        := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] )
				endif
				aCols[Len(aCols)][4 + nAval]        := TRB->TRB_FALTAS
				aCols[Len(aCols)][3 + nAval]        := TRB->TRB_MEDIA 				
				aCols[Len(aCols)][Len(aHeader) + 1] := .F.

				lAppend := .t.
			Else
				RecLock("TRB", .f.)
			EndIf
			
			nElem := aScan(aAvalia,{|X|, X[1] == JBS->JBS_CODAVA}) 
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava notas correspondentes a avaliacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if nElem > 0
	
				FieldPut( nElem+2,Iif(lConceito,JBS->JBS_CONCEI,JBS->JBS_NOTA) )
				
				aCols[Len(aCols)][nElem+2] := Iif(lConceito,JBS->JBS_CONCEI,JBS->JBS_NOTA)

			else
			
				if aScan( aNotAva, JBS->JBS_CODAVA ) == 0
					aAdd( aNotAva, JBS->JBS_CODAVA )
					Aviso( STR0005, STR0006+JBS->JBS_CODAVA+STR0007, {"Ok"} )
				endif
				
			endif
			
			MsUnLock()
			
			dbSelectArea("JBS")	// Itens do Apontamento de Notas do Aluno
		
			dbSkip()
		
		Enddo
		
	Enddo                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua consulta de Faltas independente do Aluno possuir Notas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    lRet := AC030Falta(jbr->jbr_codcur,jbr->jbr_perlet,jbr->jbr_habili,jbr->jbr_turma,cDiscip,nAval,aNumra)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua consulta de Faltas independente do Aluno possuir Notas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    lRet := AC030Falta(jcg->jcg_codcur,jcg->jcg_perlet,jcg->jcg_habili,jcg->jcg_turma,cDiscip,nAval)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera uma linha vazia no aCols quando no for encontrado nenhum registro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lRet
		aadd(aCols,Array(Len(aHeader)+1))
	
		aCols[Len(aCols)][1] := ""
		aCols[Len(aCols)][2] := ""
	
		For nInd:=1 To nAval
			aCols[Len(aCols)][nInd+2] := 0
		Next nInd	
		                                  
		aCols[Len(aCols)][nInd+2] := 0
		aCols[Len(aCols)][nInd+3] := 0
		//Abono de Faltas 
		if JCH->( FieldPos("JCH_ABNQTD") ) > 0
			aCols[Len(aCols)][nInd+4] := 0
			aCols[Len(aCols)][nInd+5] := ""
			aCols[Len(aCols)][nInd+6] := .f.				
		else                    
			aCols[Len(aCols)][nInd+5] := ""
			aCols[Len(aCols)][nInd+6] := .F. 	
		endif 
	endif
EndIf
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

if Posicione( "JAS", 2, xFilial("JAS")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI+JBR->JBR_CODDIS, "JAS_TIPNOT" ) <> "3"
	aButtons := {}
else
	aButtons := {{ 'PROJETPMS', { || ACC030Atv() }, STR0004 , STR0008 }}	// "Notas das Atividades" - "Nota At."
endif

if !GetMv("MV_ACNCHAM") // parametro quando .T. ordena o acols pelo nome do aluno.
   aCols := aSort(aCols,,,{|x,y|  x[GdFieldPos("TRB_NOME")] < y[GdFieldPos("TRB_NOME")]})
endif

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias,,nOpc,,,,aExibe, aPosObj[1], , nOpc, , , , , ,.T. )
	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,,,,.T.)    	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},, aButtons) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o Arquivo de Trabalho TRB e o Indice.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( dbCloseArea() )
dbSelectArea("JA2")
FErase(cArqTRB  + ".DBF")
RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACC030Atv      ³ Autor ³ Rafael Rodrigues³ Data ³ 02/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as notas do aluno nas atividades da avaliacao atual. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACC030Atv()
local aAtivs	:= {}
local cKey		:= JBR->( JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS )

JBQ->( dbSetOrder(1) )
JBQ->( dbSeek( xFilial("JBQ")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI ) )

while JBQ->( !eof() ) .and. JBQ->(JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI) == xFilial("JBQ")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI

	JDC->( dbSetOrder(1) )	//JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID+JDC_NUMRA
	JDC->( dbSeek( xFilial("JDC") + cKey + JBQ->JBQ_CODAVA ) )

	while !JDC->( eof() ) .and. JDC->( JDC_FILIAL+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA ) == xFilial("JDC") + cKey + JBQ->JBQ_CODAVA

		if JDC->JDC_NUMRA <> GDFieldGet("TRB_RA")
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

DEFINE MSDIALOG oDlgOpcao TITLE OemToAnsi(STR0004) FROM 00,00 TO 250,700 PIXEL  // "Notas das Atividades"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		@ 15,05 LISTBOX oListOpcao ;
					Fields HEADER STR0009,STR0010,STR0011,STR0012,STR0013 SIZE 340,100 NOSCROLL OF oDlgOpcao PIXEL //"Avaliação"###"Atividade"###"Descrição"###"Nota"###"Peso"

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
±±³Fun‡„o	 ³A030Concei³ Autor ³ Marco Aurelio         ³ Data ³ 18/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o criterio de avaliacao do curso eh conceito    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A030Concei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAC030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A030Concei(lConceito)
Local lRet	  := .T.  // Conteudo de retorno

If Posicione("JAR",1,xFilial("JAR")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI,"JAR_CRIAVA") == "2" // Se for conceito
	lConceito := .t.
Else 
	lConceito := .f.
EndIf

Return ( lRet )  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC030FaltaºAutor  ³Denis D. Almeida    º Data ³  03/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³EFetua a consulta de Faltas para os Alunos mesmo não    	  º±±
±±º          ³havendo Notas para o mesmo                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC030Falta(cCurso,cPerlet,cHabili,cTurma,cDiscip,nAval,aNumra)

local lRet 		:= .f.
local aAvalia   := {}    
local cQuery    := ""
local cAlias1   := GetNextAlias()
local cArqTRB   := ""
local nAbono
local nFaltas
local i,j        := 0

default aNumra   := {}

cQuery := " SELECT  DISTINCT "  
cQuery += " 		JCH_NUMRA, "
cQuery += " 		JCH_CODAVA, "
cQuery += " 		JCH_CODCUR, "
cQuery += " 		JCH_PERLET, "
cQuery += " 		JCH_TURMA, "
cQuery += " 		JCH_HABILI, "
cQuery += " 		JCH_DATA, "
cQuery += " 		JCH_DISCIP, "
cQuery += " 		JCH_HORA1, "
cQuery += " 		JCH_MEMO1, "
cQuery += " 		JCH_TIPO, "
cQuery += " 		JCH_QTD "         

If JCH->( FieldPos("JCH_ABNQTD") ) > 0 .and. JCH->( FieldPos("JCH_HISQTD") ) > 0
	cQuery += " 		,JCH_ABNQTD "
	cQuery += " 		,JCH_HISQTD " 
Endif

If lJCHItem
	cQuery += " 	   ,JCH_MATPRF "
	cQuery += " 	   ,JCH_ITEM "
EndIf
cQuery += "    from "+retsqlname("JCH")+" jch "
cQuery += "   where jch.jch_filial = '"+xfilial("JCH")+"' "
cQuery += "     and jch.d_e_l_e_t_ = ' ' "
cQuery += "     and jch.jch_codcur = '"+oGrid:aArray[oGrid:nAt,2]+"' "
cQuery += "     and jch.jch_perlet = '"+oGrid:aArray[oGrid:nAt,4]+"' "
cQuery += "     and jch.jch_habili = '"+oGrid:aArray[oGrid:nAt,9]+"' "
cQuery += "     and jch.jch_turma  = '"+oGrid:aArray[oGrid:nAt,6]+"' "
cQuery += "     and jch.jch_discip = '"+oGrid:aArray[oGrid:nAt,7]+"' "
cQuery := ChangeQuery(cQuery)   
if Select(cAlias1) > 0
	(cAlias1)->( dbCloseArea() )
	dbselectarea("JCH")
endif
dbUseArea( .t., "TopConn", TCGenQry(,,cQuery), cAlias1, .f., .f. )

A030Concei(@lConceito)

jch->( dbsetorder(2) )
(cAlias1)->( dbgotop() )
while (cAlias1)->( !eof() )	
	if len(aNumra) > 0       
		if Ascan( aNumra, (cAlias1)->jch_numra ) > 0			
			(cAlias1)->( dbskip() )
			loop                                    
		else
			aadd(aCols,Array(Len(aHeader)+1)) 
		endif                                 
	else
		aadd(aCols,Array(Len(aHeader)+1)) 
	endif
	//Gravando Dados no arquivo de Trabalho
	recLock("TRB", .t.)
	trb->trb_ra   := (cAlias1)->jch_numra
	trb->trb_nome := posicione("JA2",1,xfilial("JA2")+(cAlias1)->jch_numra,"JA2_NOME")
	trb->( Msunlock() )
	//Inserindo Dados no aCols
	aCols[Len(aCols)][1] := trb->trb_ra
	aCols[Len(aCols)][2] := trb->trb_nome
	//Efetuando seleção de arquivos na tabela jc7
	jc7->( dbSetOrder(1) )
	if jc7->( dbseek( xfilial("JC7")+(cAlias1)->jch_numra+(cAlias1)->jch_codcur+(cAlias1)->jch_perlet+(cAlias1)->jch_habili+(cAlias1)->jch_turma+(cAlias1)->jch_discip ) )
		while jc7->( !eof() .and. jc7_filial+jc7_numra+jc7_codcur+jc7_perlet+jc7_habili+jc7_turma+jc7_discip == xfilial("JC7")+(cAlias1)->jch_numra+(cAlias1)->jch_codcur+(cAlias1)->jch_perlet+(cAlias1)->jch_habili+(cAlias1)->jch_turma+(cAlias1)->jch_discip )
			JCH->( dbseek( xfilial("JCH")+jc7->jc7_numra+jc7->jc7_codcur+jc7->jc7_perlet+jc7->jc7_habili+jc7->jc7_turma+jc7->jc7_discip ) )
			nFaltas := 0
			nAbono  := 0
			while xfilial("JCH")+jc7->jc7_numra+jc7->jc7_codcur+jc7->jc7_perlet+jc7->jc7_habili+jc7->jc7_turma+jc7->jc7_discip == jch->jch_filial+jch->jch_numra+jch->jch_codcur+jch->jch_perlet+jch->jch_habili+jch->jch_turma+jch->jch_discip .and. ! jch->(eof())
				If !jch->jch_tipo == "2"
					nFaltas += jch->jch_qtd
					//Adiciona valor Total do Abono de Faltas para a Disciplina em questão
					if jch->( fieldpos("jch_abnqtd") ) > 0
						nAbono += jch->jch_abnqtd
					endif
				EndIf
				jch->( dbskip() )
			enddo   
			
			dbselectarea("trb")
			recLock("trb", .t.)			
			trb->trb_media  := Iif(lConceito," ",0)
			trb->trb_faltas := nFaltas
			trb->trb_situac := jc7->jc7_situac
			trb->( msunlock() )
			//Abono de Faltas
		    if jch->( fieldpos("jch_abnqtd") ) > 0
		        trb->trb_abnqtd := nAbono 
		        if nAval > 0
		        	j:=2
		        	for i := 1 to nAval
						aCols[Len(aCols)][j+i] := 0
						j++
					next i   		        	             								
					aCols[Len(aCols)][5 + nAval]  := trb->trb_abnqtd
					aCols[Len(aCols)][6 + nAval]  := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = jc7->jc7_situac } )][3] )
			    else
			    	aCols[Len(aCols)][5]  := trb->trb_abnqtd
					aCols[Len(aCols)][6]  := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = jc7->jc7_situac } )][3] )
				endif				
			else 
				if nAval > 0
					for i := 1 to nAval
						aCols[Len(aCols)][3+i] := 0 
					next i
					aCols[Len(aCols)][5 + nAval]  := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = jc7->jc7_situac } )][3] )
				else
					aCols[Len(aCols)][5]  := AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = jc7->jc7_situac } )][3] )
				endif
			endif
			aCols[Len(aCols)][4 + nAval]      := trb->trb_faltas
			aCols[Len(aCols)][3 + nAval]      := trb->trb_media 				
			aCols[Len(aCols)][Len(aHeader)+1] := .F.
			jc7->( dbskip() )
		end
	endif
	(cAlias1)->( dbskip() )
end

if len(aCols) > 0 
	lRet := .t.
endif

return lRet     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC030Brw  ºAutor  ³Denis D. Almeida    º Data ³  04/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Tela especifica para Consultas de media final   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC030Brw()
Local aSize		:= MsAdvSize()					// Array contendo Tamanho da Tela
Local aBrowse	:= {}
Local i
Local oBtnVis,oBtnSair,oBtnLeg,oBtnPes
Local nButtonTop	:= 0
Local nButtonLef	:= 0
Local nHRes			:= GetScreenRes()[1]	//Resolucao horizontal do monitor

Private Altera		:= .f.  
Private Inclui		:= .F.
Private oGrid
Private aOrder		:= {}
Private cFiltro		:= Space(TamSx3("JAH_DESC")[1])  
Private oFiltro
Private aDataGrid   := {}
Private aListCurV	:= {}
Private aCampos		:= {}
Private aSizes		:= {}
Private aSX3		:= {}

Private oBranco     := LoadBitmap( GetResources(), "BR_BRANCO"    ) //Deferido
Private oGreen 		:= LoadBitmap( GetResources(), "BR_VERDE"    ) //Deferido
Private oRed   		:= LoadBitmap( GetResources(), "BR_VERMELHO" ) //Atrasado
Private oBlue  		:= LoadBitmap( GetResources(), "BR_AZUL"     ) //Aguardando Vaga
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do browse com filtro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aCampos, "" )
aAdd( aSX3, { "Legend", "", "S", "", "C" } ) //"Legend"
aAdd( aSizes, 8+Max( TamSX3("JAH_STATUS")[1] * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

// Verifica quais campos exibir no browse
SX3->( dbSetOrder(2) )
SX3->( dbSeek("JAH_CODIGO") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JAH_DESC") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JAR_PERLET") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JAR_DPERLE") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JBO_TURMA") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JAS_CODDIS") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) ) 

SX3->( dbSeek("JAE_DESC") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JAR_HABILI") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JAR_DHABIL") )
aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
aAdd( aSX3,{ SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO })
aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada de Filtros relativos aos Cursos Vigentes que possuam³
//³Notas ou Faltas lançadas aos Alunos respectivamente.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( {|| ACAc030Fil() }, STR0014 )  //"Efetuando filtros relativo aos Cursos Vigentes relacionados..."

oDlgNew := MSDIALOG():Create()
oDlgNew:cName := "oDlgNew"
oDlgNew:cCaption := STR0015 //"Consulta Nota / Faltas - Média Final"
oDlgNew:nLeft := 0
oDlgNew:nTop  := -15
oDlgNew:nWidth := aSize[5]
oDlgNew:nHeight := if(Alltrim(GetTheme()) $ 'OCEAN|CLASSIC' .and. !SetMdiChild(), aSize[6], aSize[6]+25)
oDlgNew:lShowHint := .F.
oDlgNew:lCentered := .T.

cPerLetFil:=Space(TamSx3("JAR_PERLET")[1])

oComboIdx := TCOMBOBOX():Create(oDlgNew)
oComboIdx:cName := "oComboIdx"
oComboIdx:cCaption := ""
oComboIdx:nLeft := 2
oComboIdx:nTop := 11
oComboIdx:nWidth := 210
oComboIdx:nHeight := 19
oComboIdx:lReadOnly := .F.
oComboIdx:Align := 0
oComboIdx:cVariable := "cItem"
oComboIdx:bSetGet := {|u| If(PCount()>0,cItem:=u,cItem) }
oComboIdx:lVisibleControl := .T.
oComboIdx:aItems := {STR0016,STR0017} //"Cod. Curso Vigente"###"Descricao"
oComboIdx:nAt := 0

//Get Ano
oFiltro := TGET():Create(oDlgNew)
oFiltro:cName := "oFiltro"
oFiltro:nLeft := oComboIdx:nLeft+oComboIdx:nWidth+5
oFiltro:nTop  := 11
oFiltro:nWidth := 200
oFiltro:nHeight := 21
oFiltro:lShowHint := .F.
oFiltro:lReadOnly := .F.
oFiltro:Align := 0
oFiltro:cVariable := "cFiltro"
oFiltro:bSetGet := {|u| If(PCount()>0,cFiltro:=u,cFiltro) }
oFiltro:lVisibleControl := .T.
oFiltro:lPassword := .F.
oFiltro:lHasButton := .F.
 
oBtnPes:= TButton():Create(oDlgNew)
oBtnPes:cName := "oBtnPes"
oBtnPes:cCaption := "&Buscar"
oBtnPes:nLeft := oFiltro:nLeft+oFiltro:nWidth+5
oBtnPes:nTop := 11
oBtnPes:nHeight := 20
oBtnPes:nWidth := 60
oBtnPes:lShowHint := .F.
oBtnPes:lReadOnly := .F.
oBtnPes:Align := 0
oBtnPes:bAction := {|| Processa( {|| ACAc030Fil("B") }, STR0018 ) }  //"Efetuando Busca conforme filtro. Aguarde..."

oBtnLim:= TButton():Create(oDlgNew)
oBtnLim:cName := "oBtnLim"
oBtnLim:cCaption := "&Limpar Filtros"
oBtnLim:nLeft := oBtnPes:nLeft+oBtnPes:nWidth+5
oBtnLim:nTop := 11
oBtnLim:nHeight := 20
oBtnLim:nWidth := 90
oBtnLim:lShowHint := .F.
oBtnLim:lReadOnly := .F.
oBtnLim:Align := 0
oBtnLim:bAction := {|| Processa( {|| ACAc030Fil("L") }, STR0019 ) } //"Limpando Filtros selecionados anteriormente. Aguarde..."

oGrid := TWBrowse():New( oDlgNew:nTop+35/*<nRow>*/, 1/*<nCol>*/, (oDlgNew:nClientWidth/2)-6/*<nWidth>*/, (oDlgNew:nClientHeight/2)-50/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aCampos/*[\{<aHeaders>\}]*/, aSizes/*[\{<aColSizes>\}]*/, oDlgNew/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
oGrid:blDblClick := {|| Processa( {|| A030ListAl() },STR0020) } //"Listando Alunos e sua situação..."
oGrid:bHeaderClick := {|x,y| AC030Ord(y) }

if empty(aDataGrid[1,2])
	aAdd( aDataGrid, Array(len(aSX3)+2) ) 
	aDataGrid[1,1] := oBranco
endif
SetGrid(aDataGrid) // inicializa o array
oGrid:bWhen := {|| !Empty(oGrid:aArray[oGrid:nAt,2]) }

nButtonTop := oGrid:nTop + oGrid:nClientHeight +  5
nButtonLef := 4

oBtnVis:= TButton():Create(oDlgNew)
oBtnVis:cName := "oBtnVis"
oBtnVis:cCaption := "&Consultar"
oBtnVis:nLeft := nButtonLef
oBtnVis:nTop := nButtonTop
oBtnVis:nHeight := 20
oBtnVis:nWidth := 90
oBtnVis:lShowHint := .F.
oBtnVis:lReadOnly := .F.                                                    
oBtnVis:Align := 0
oBtnVis:bAction := {|| Processa( {|| A030ListAl() },STR0020) } //"Listando Alunos e sua situação..."
oBtnVis:bWhen := {|| !Empty(oGrid:aArray[oGrid:nAt,2]) }

//Botão Legenda
oBtnLeg:= TButton():Create(oDlgNew)
oBtnLeg:cName := "oBtnAvap"
oBtnLeg:cCaption := "Le&genda"
oBtnLeg:nLeft := oBtnVis:nLeft+oBtnVis:nWidth+5
oBtnLeg:nTop := nButtonTop
oBtnLeg:nHeight := 20
oBtnLeg:nWidth := 90
oBtnLeg:lShowHint := .F.
oBtnLeg:lReadOnly := .F.
oBtnLeg:Align := 0
oBtnLeg:bAction := {|| ACA030Leg() }

nButtonLef := oBtnLeg:nLeft + 94
if nButtonLef + 94 > oDlgNew:nClientWidth - 10
	nButtonTop := nButtonTop + 25
	nButtonLef := 4
endif

//Botão Sair
oBtnSair := TButton():Create(oDlgNew)
oBtnSair:cName := "oBtnSair"
oBtnSair:cCaption := "&Sair " 
oBtnSair:nLeft := nButtonLef
oBtnSair:nTop := nButtonTop
oBtnSair:nHeight := 20
oBtnSair:nWidth := 90
oBtnSair:lShowHint := .F.
oBtnSair:lReadOnly := .F.
oBtnSair:Align := 0
oBtnSair:bAction := {|| oDlgNew:End() } 

oDlgNew:Activate()

Return .T.  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAc030FilºAutor  ³Denis D. Almeida    º Data ³ 04/10/07    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para preencher o browse inicial da tela de Consulta  º±±
±±º          ³de Notas Media Alunos                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAc030Fil(cFiltroInf)

local cQuery	:= ""
local i			:= 0
local aArea		:= GetArea()   
local lMSSQL	:= "MSSQL"$Upper(TCGetDB())
local lMySQL	:= "MYSQL"$Upper(TCGetDB()) 
local cString2  := ""      

default cFiltroInf := ""

if cFiltroInf == "B"
	if oComboIdx:nAt == 1 //Cod.Curso Vigente
		cString2 += " and jah.jah_codigo = '"+alltrim(cFiltro)+"' " 
	else                                 
		cString2 += " and jah.jah_desc like '%"+Upper(alltrim(cFiltro))+"%'  " 
	endif 
endif

cQuery := " select  distinct "
cQuery += " 		jah.jah_codigo, "
cQuery += " 		jah.jah_curso, "
cQuery += " 		jah.jah_desc, "
cQuery += " 		jah.jah_status, "
cQuery += " 		jar.jar_perlet, "
cQuery += " 		jar.jar_dperle, "
cQuery += " 		jar.jar_habili, "
cQuery += " 		jbo.jbo_turma, "
cQuery += " 		jas.jas_coddis, "
cQuery += " 		jae.jae_desc, "
cQuery += " 		jbo.r_e_c_n_o_ as jborec, "
cQuery += " 		jar.r_e_c_n_o_ as jarrec, "
cQuery += " 		jah.r_e_c_n_o_ as jahrec "
cQuery += "   from 	"+retsqlname("JAH")+" jah,  " 
cQuery += " 		"+retsqlname("JAS")+" jas, "  
cQuery += " 		"+retsqlname("JAE")+" jae, "
cQuery += " 		"+retsqlname("JAR")+" jar "
cQuery += "        	left join "+retsqlname("JBO")+" jbo on jbo_filial = '"+xfilial("JBO")+"' "
cQuery += "    and 	jbo.d_e_l_e_t_ = ' ' "
cQuery += "    and 	jar_codcur = jbo_codcur "
cQuery += "    and 	jar_perlet = jbo_perlet "
cQuery += "    and 	jar_habili = jbo_habili "
cQuery += "  where 	jah_filial = '"+xfilial("JAH")+"'    "
cQuery += "    and 	jar_filial = '"+xfilial("JAR")+"'    "
cQuery += "    and 	jah_codigo = jar_codcur "
cQuery += "    and 	jar_codcur = jas_codcur "
cQuery += "    and 	jar_perlet = jas_perlet "
cQuery += "    and 	jar_habili = jas_habili "
cQuery += "    and 	jas_coddis = jae_codigo "
if lMSSQL //SqlServer
	cQuery += " 	   and  ( jbo_codcur+jbo_perlet+jbo_turma in "
	cQuery += " 		(select  distinct  "
	cQuery += " 			 	 jbr.jbr_codcur+jbr.jbr_perlet+jbr.jbr_turma "
	cQuery += " 		    from "+retsqlname("JBR")+" jbr "
	cQuery += " 		   where jbr.jbr_filial = '"+xfilial("JBR")+"' "
	cQuery += " 		     and jbr.d_e_l_e_t_ = ' ')  "
	cQuery += " 	   or   jbo_codcur+jbo_perlet+jbo_turma in "
	cQuery += " 		(select  distinct  "
	cQuery += " 			 	 jcg.jcg_codcur+jcg.jcg_perlet+jcg.jcg_turma "
	cQuery += " 		    from "+retsqlname("JCG")+" jcg "
	cQuery += " 		   where jcg.jcg_filial = '"+xfilial("JCG")+"' "
	cQuery += " 		     and jcg.d_e_l_e_t_ = ' ') ) "
elseif lMySQL //MySql
	cQuery += " 	   and  ( concat(jbo_codcur,jbo_perlet,jbo_turma) in "
	cQuery += " 		(select  distinct  "
	cQuery += " 			 	 concat(jbr.jbr_codcur,jbr.jbr_perlet,jbr.jbr_turma) "
	cQuery += " 		    from "+retsqlname("JBR")+" jbr "
	cQuery += " 		   where jbr.jbr_filial = '"+xfilial("JBR")+"' "
	cQuery += " 		     and jbr.d_e_l_e_t_ = ' ')  "
	cQuery += " 	   or   concat(jbo_codcur,jbo_perlet,jbo_turma) in "
	cQuery += " 		(select  distinct  "
	cQuery += " 			 	 concat(jcg.jcg_codcur,jcg.jcg_perlet,jcg.jcg_turma) "
	cQuery += " 		    from "+retsqlname("JCG")+" jcg "
	cQuery += " 		   where jcg.jcg_filial = '"+xfilial("JCG")+"' "
	cQuery += " 		     and jcg.d_e_l_e_t_ = ' ') ) "
else //Oracle - DB2
	cQuery += " 	   and  ( jbo_codcur||jbo_perlet||jbo_turma in "
	cQuery += " 		(select  distinct  "
	cQuery += " 			 	 jbr.jbr_codcur||jbr.jbr_perlet||jbr.jbr_turma "
	cQuery += " 		    from "+retsqlname("JBR")+" jbr "
	cQuery += " 		   where jbr.jbr_filial = '"+xfilial("JBR")+"' "
	cQuery += " 		     and jbr.d_e_l_e_t_ = ' ')  "
	cQuery += " 	   or   jbo_codcur||jbo_perlet||jbo_turma in "
	cQuery += " 		(select  distinct  "
	cQuery += " 			 	 jcg.jcg_codcur||jcg.jcg_perlet||jcg.jcg_turma "
	cQuery += " 		    from "+retsqlname("JCG")+" jcg "
	cQuery += " 		   where jcg.jcg_filial = '"+xfilial("JCG")+"' "
	cQuery += " 		     and jcg.d_e_l_e_t_ = ' ') ) "
endif  
if cFiltroInf == "B"
	cQuery += cString2   
endif
cQuery += "    and jah.d_e_l_e_t_ = ' '	"
cQuery += "    and jar.d_e_l_e_t_ = ' ' "
cQuery += "  order by  "
cQuery += " 	jah_codigo, "
cQuery += " 	jbo_turma, "
cQuery += " 	jas_coddis "
if Select("QRY") > 0
	QRY->( dbCloseArea() )
endif
CursorWait()
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "Topconn", TcGenQry(,,cQuery), "QRY", .F., .F.)

aDataGrid := {}
QRY->( dbGotop() )
while QRY->( !eof() )
	aAdd( aDataGrid, Array(len(aSX3)+2) )
	JAR->( dbGoto(QRY->JARREC))
	JAH->( dbGoto(QRY->JAHREC))
	for i := 1 to len( aSX3 )
	  	if aSX3[i,2] == "V" //visualiza
			aDataGrid[len(aDataGrid),i] := &( aSX3[i,3] )
		elseif Alltrim(aSX3[i,1]) == "Legend"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Montagem de Legenda³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case QRY->JAH_STATUS == "1"
					aDataGrid[len(aDataGrid),i] := oGreen
				Case QRY->JAH_STATUS == "2"
					aDataGrid[len(aDataGrid),i] := oRed
				Case QRY->JAH_STATUS == "3"
					aDataGrid[len(aDataGrid),i] := oBlue
			EndCase
		else
			aDataGrid[len(aDataGrid),i] := QRY->( FieldGet(FieldPos(aSX3[i,1])) )
		endif
		// Trata combobox
		if !Empty(aSX3[i,4])
			aCBox := RetSx3Box(aSX3[i,4],,,1)
			if ( nPos := aScan( aCBox, {|x| x[2] == aDataGrid[len(aDataGrid),i] } ) ) > 0
				aDataGrid[len(aDataGrid),i] := aCBox[nPos,3]
			endif
		endif
	next i
	aDataGrid[len(aDataGrid),len(aSX3)+1] := {QRY->JAHREC, QRY->JBOREC, QRY->JARREC}
	aDataGrid[len(aDataGrid),len(aSX3)+2] := QRY->JAH_CURSO // armazena o curso padrao na ultima posicao do array apenas para filtro
	QRY->( dbSkip() )
end

if len( aDataGrid ) == 0
	aAdd( aDataGrid, Array(len(aSX3)+1) )
	for i := 1 to len( aSX3 )
		if Alltrim(aSX3[i,1]) == "Legend"
			aDataGrid[i,1] := oBranco
		else 
		if aSX3[i,5] == "D"
			aDataGrid[len(aDataGrid),i] := ctod(space(8))
		elseif aSX3[i,5] == "N"
			aDataGrid[len(aDataGrid),i] := 0
		elseif aSX3[i,5] == "L"
			aDataGrid[len(aDataGrid),i] := .F.
		else
			aDataGrid[len(aDataGrid),i] := " "
		endif
		endif
	next i
	aDataGrid[len(aDataGrid),len(aSX3)+1] := 0
endif         
if cFiltroInf$"B/L"
	SetGrid(aDataGrid)
	if cFiltroInf$"L" 
		cFiltro := Space(tamsx3("jah_desc")[1])
		oFiltro:cVariable := "cFiltro"
		oFiltro:bSetGet := {|u| If(PCount()>0,cFiltro:=u,cFiltro) }
		oFiltro:Refresh()
	endif
endif
CursorArrow()
QRY->( dbCloseArea() )
RestArea( aArea )

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SetGrid   ºAutor  ³Denis D. Almeida    º Data ³  04/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incializa o objeto oGrid TwBrowse com Cursos Vigentes       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SetGrid(aDataGrid)

local i
local cLine

aListCurV := aClone(aDataGrid)
oGrid:SetArray(aListCurV)
// Monta dinamicamente o bLine do listbox
cLine := "{|| { "
for i := 1 to len(aCampos)
	cLine += "aDataGrid[oGrid:nAt,"+Alltrim(Str(i))+"], "
next i
cLine := Left(cLine, Len(cLine)-2)+" } }"
oGrid:bLine := &cLine
oGrid:Refresh()

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC030Ord  ºAutor  ³Denis D. Almeida    º Data ³  04/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³EFetua ordenação do Grid relativo as Vigencias              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC030Ord(nCol)

local nPos
nPos := aScan( aOrder, {|x| x[1] == nCol } )
if nPos == 1
	aOrder[nPos,2] := !aOrder[nPos,2]
else
	if nPos > 0
		aOrder := aDel(aOrder,nPos)
		aOrder := aSize(aOrder,Len(aOrder)-1)
	endif	
	aOrder := aSize(aOrder,Len(aOrder)+1)
	aOrder := aIns(aOrder,1)
	aOrder[1] := {nCol, .T.}
endif
// Limita em 3 ordenacoes encadeadas para nao prejudicar performance
aOrder := aSize(aOrder,Min(Len(aOrder),3))
AC030Sort()                               

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC030Sort ºAutor  ³Denis D. Almeida    º Data ³  04/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³EFetua ordenação do Grid relativo as Vigencias              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC030Sort()

local i
local cOrder := ""
for i := 1 to len(aOrder)
	cOrder += "x["+Alltrim(Str(aOrder[i,1]))+"] "+if(aOrder[i,2], " < ", " > ")+"y["+Alltrim(Str(aOrder[i,1]))+"] .or. ( x["+Alltrim(Str(aOrder[i,1]))+"] "+if(aOrder[i,2], " == ", " == ")+"y["+Alltrim(Str(aOrder[i,1]))+"]"
	if i < len(aOrder)
		cOrder += " .and. ( "
	endif
next i
cOrder += Repl( ")", (len(aOrder)*2)-1 )
aListCurV := aSort( aListCurV,,,&("{|x,y| "+cOrder+"}") )
SetGrid(aListCurV)
oGrid:SetFocus()
oGrid:Refresh()

Return    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA030Leg ³ Autor ³ Denis D. Almeida      ³ Data ³ 04/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA030Leg()
BrwLegenda( "Cadastro de Cursos", "Legenda",{ {'BR_BRANCO'    	, "Nenhum curso para o filtro informado"},;  							//"Cadastro de Cursos "###"Legenda"###"Curso em Aberto"
{'BR_VERDE'     	, "Curso em Aberto"},;  							//"Cadastro de Cursos "###"Legenda"###"Curso em Aberto"
{'BR_VERMELHO' 	, "Curso Encerrado"},;  							//"Curso Encerrado"
{'BR_AZUL'		, If(lExistJI1,;
"Sem Matriz Curricular",;								//"Sem Matriz Curricular"
"Sem Grade Curricular" ) }}) 							//"Sem Grade Curricular"
Return( .T. )   

  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A030ListAlºAutor  ³Denis D. Almeida    º Data ³  04/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua posicionamento no Curso Vigente selecionado a fim de º±±
±±º          ³selecionar posteriormente os respectivos Alunos matriculadosº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A030ListAl()

local nRecno                        
local cQuery   := ""
local cAlias   := GetNextAlias()
local lTemNota := .f.

nRecno := oGrid:aArray[oGrid:nAt,len(aSx3)+1,2]
JBO->( dbgoto(nRecno) )
JBR->( dbsetorder(1) )
if JBR->( dbseek( xfilial("JBR")+jbo->(jbo_codcur+jbo_perlet+jbo_habili+jbo_turma)+oGrid:aArray[oGrid:nAt,7] ) )                        
	//Posicionando registro na tabela jbr	
	ACAC030Man("JBR",jbr->( recno() ),2,"N")
	lTemNota := .t.
endif                 

if !lTemNota
	cQuery := " select   jcg.r_e_c_n_o_ recno1 "
	cQuery += "     from "+retsqlname("JCG")+" jcg "
	cQuery += "    where jcg.jcg_filial='"+xfilial("JCG")+"' "
	cQuery += "      and jcg.d_e_l_e_t_=' ' "
	cQuery += "      and jcg.jcg_codcur='"+oGrid:aArray[oGrid:nAt,2]+"' "
	cQuery += "      and jcg.jcg_perlet='"+oGrid:aArray[oGrid:nAt,4]+"' "
	cQuery += "      and jcg.jcg_habili='"+oGrid:aArray[oGrid:nAt,9]+"' "
	cQuery += "      and jcg.jcg_turma ='"+oGrid:aArray[oGrid:nAt,6]+"' "
	cQuery += "      and jcg.jcg_discip='"+oGrid:aArray[oGrid:nAt,7]+"' "
	if Select(cAlias) > 0
		(cAlias)->( dbCloseArea() )
	endif
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "Topconn", TcGenQry(,,cQuery), cAlias, .F., .F.)
	(cAlias)->( dbgotop() )
	
	if (cAlias)->( !eof() )
		nRecno := (cAlias)->recno1
		ACAC030Man("JCG",nRecno,2,"F")
	endif
	(cAlias)->( dbCloseArea() )
endif

return
                                                                 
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
PRIVATE aRotina := 	{ 	{ STR0001, "AxPesqui", 0, 1},; //"Pesquisar"
					  	{ STR0002, "ACAC030Man", 0, 2}}  //"Consulta"


Return aRotina
