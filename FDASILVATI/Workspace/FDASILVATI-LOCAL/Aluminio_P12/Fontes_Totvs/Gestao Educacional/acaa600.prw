#include "PROTHEUS.CH"     
#include "ACAA600.CH"
#INCLUDE "ACADEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA600   ºAutor  ³Edney S. Souza      º Data ³  04/16/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Elimina os alunos provisórios, estorno as reservas         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAA600
Local aSays		:= {}
Local aButtons	:= {}
Local lPerg		:= .F.
Local nOpc		:= 0
Local lOk		:= .F.

// mv_par01      Processo Seletivo  ?
// mv_par02      Curso de Extensao  ?
// mv_par03      Considera  Qual    ?
// mv_par04      Inscricao Inicial  ?
// mv_par05      Inscricao Final    ?
// mv_par06		 Data Incricao De   ?
// mv_par07		 Data Inscricao Ate ?

aAdd(aSays, STR0002 ) //" Este programa tem como objetivo aliminar da base de dados "
aAdd(aSays, STR0003 ) //" os alunos provisórios que não efetivaram matrícula "
aAdd(aSays, STR0004 ) //" nos cursos a que foram aprovados. "
aAdd(aSays, ""      )
aAdd(aSays, STR0005 ) //" Selecione entre estornar alunos provenientes de um processo "
aAdd(aSays, STR0006 ) //" seletivo ou alunos inscritos diretamente em cursos. "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

// Ajusta o X3_WHEN do campo JA1_INDICA
AjustaSX()

Pergunte("ACA600",.F.)

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte("ACA600",.T.) }})
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte("ACA600",.T.), 1, 2 ), if( nOpc == 1 .and. ( Aviso( STR0007, STR0008, { STR0009, STR0010 } ) == 1 ), FechaBatch(), nil ) }}) //"Atenção"###"Confirma a operação?"###"Confirma"###"Cancela"
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( STR0001, aSays, aButtons ) //"Estorno de Alunos Provisórios"

if nOpc <> 1
	Return nil
endif

Processa( { || lOk := AC600Proc() } )

if lOk
	MsgInfo( STR0011 ) //"Processamento finalizado com sucesso!"
else
	MsgInfo( STR0012 ) //"Nenhum aluno pôde ser estornado!"
endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC600Proc ºAutor  ³Edney S. Souza      º Data ³  17/04/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusão dos alunos provisorios                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC600Proc()
Local aDiscip  := {}
Local aPrefixo := ACPrefixo()
Local cNrDoc   := ""
Local cQuery   := ""
Local dInsc    
Local lProcOk  := .F.
Local nRecno   := 0
Local lExistJBE := .F.   // verifica se ainda existe jbe referente a outro curso
Local lBaixado  := .F.   // verifica se o boleto do curso do processo seletivo esta baixado

// mv_par01      Processo Seletivo  ?
// mv_par02      Curso de Extensao  ?
// mv_par03      Considera  Qual    ?
// mv_par04      Inscricao Inicial  ?
// mv_par05      Inscricao Final    ?
// mv_par06		 Data Incricao De   ?
// mv_par07		 Data Inscricao Ate ?

If mv_par03 == 1			// Processo Seletivo
	SA1->( dbSetOrder(1) )
	SE1->( dbSEtOrder(2) )
	JA2->( dbSetOrder(9) )
	JBE->( dbSetOrder(1) )
	JC7->( dbSetOrder(1) ) 
	JBM->( DbSetOrder(2) ) //JBM_FILIAL, JBM_CODIDE, JBM_TIPO, JBM_CURSO, JBM_PERLET, JBM_HABILI, JBM_TURMA, R_E_C_N_O_, D_E_L_E_T_

    cQuery += "select distinct JA2.R_E_C_N_O_ REC,  JAX_CODCUR CODCUR, JA2_CLIENT CLIENTE, JA2_LOJA LOJA "
	cQuery += "  from "
	cQuery += RetSQLName("JA1")+" JA1, "
	cQuery += RetSQLName("JA2")+" JA2, "
	cQuery += RetSQLName("JAX")+" JAX  "	
	cQuery += " where JA1_FILIAL = '"+xFilial("JA1")+"' "
	cQuery += "   and JA2_FILIAL = '"+xFilial("JA2")+"' "
	cQuery += "   and JAX_FILIAL = '"+xFilial("JAX")+"' "	
	cQuery += "   and JA1_PROSEL = '"+mv_par01+"' "
	cQuery += "   and JA1_CODINS between '"+Left(mv_par04, TamSX3("JA1_CODINS")[1])+"' and '"+Left(mv_par05, TamSX3("JA1_CODINS")[1])+"' "
	cQuery += "   and JA1_EMISSA between '"+dtos(mv_par06)+"' and '"+dtos(mv_par07)+"' "
	cQuery += "   and JA1_PROSEL = JA2_PROSEL "
	cQuery += "   and JA1_CODINS = JA2_CODINS "
	cQuery += "   AND JA1_CODINS = JAX_CODCAN "	
	cQuery += "   AND JAX_STATUS = '01' "
	cQuery += "   and JA2.D_E_L_E_T_ != '*' "
	cQuery += "   and JA1.D_E_L_E_T_ != '*' "	
	cQuery += "   and JAX.D_E_L_E_T_ != '*' "	

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
	TCSetField( "TRB", "REC", "N", 10, 0 )
	
	lProcOk := TRB->( !eof() )
	
	While TRB->( !eof() )

		JA2->( dbGoTo( TRB->REC ) )
		lExistJBE := .F.
		lBaixado  := .F.	
        
  		// verifica se o boleto de matricula referente ao curso do processo seletivo está baixado
		If SE1->( dbSeek( xFilial("SE1")+JA2->JA2_CLIENT+JA2->JA2_LOJA+aPrefixo[__MAT] ) )
			While SE1->( !Eof() ) .And. Substr( SE1->E1_NRDOC ,1, TAMSX3("JBE_CODCUR")[1] ) == TRB->CODCUR .And.;
				SE1->E1_CLIENTE == TRB->CLIENTE .And. SE1->E1_LOJA == TRB->LOJA .And. SE1->E1_PREFIXO == aPrefixo[__MAT]
				If SE1->E1_SALDO == 0
					lBaixado := .T.    
					Exit
				EndIf   
				SE1->( DBSkip() )
			EndDo
		EndIf
			
		begin transaction
		            
		If !lBaixado
			If JBE->( dbSeek( xFilial("JBE")+JA2->JA2_NUMRA + TRB->CODCUR) )
				// Desfaz uma reserva para o aluno.
				AcaVerJAR(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, 2)
		
				// Desfaz a reserva no Arquivo JBO (Itens de Curso x Salas).
				AcaVerJBO(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, 2)
		
				// Desfaz a reserva da disciplina na sala de aula.
				aDiscip := {}
				JC7->(dbSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
				WHILE JC7->JC7_FILIAL+JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA == xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA .and. ! JC7->(Eof())
					If Ascan(aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL }) = 0
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Desfaz reserva da disciplina na sala de aula para disciplina que exija ³
						//³ controle de vagas. JAE_CONVAG == "1".								   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						AcaVerJCE( JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2, 2 )
						aadd(aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL })
				
					EndIf
					JC7->( RecLock("JC7",.F.) )
					JC7->( DbDelete( ))
					JC7->( MsUnLock() )
					JC7->( dbSkip() )
				END
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui os documentos no Arquivo Alunos x Documentos (JC6).     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC6->( dbSetOrder(2) )  // Curso Vigente + RA + Documento
				JC6->( dbSeek( xFilial("JC6") + JBE->JBE_CODCUR + JA2->JA2_NUMRA ) )
				While JC6->JC6_FILIAL == xFilial("JC6") .And. JC6->JC6_CODCUR == JBE->JBE_CODCUR .And. JC6->JC6_NUMRA == JA2->JA2_NUMRA .And. JC6->(!Eof())
					JC6->( RecLock("JC6", .F.) )
					JC6->( dbDelete() )
					JC6->( MsUnLock() )
					JC6->( dbSkip() )
				EndDo

				If ExistBlock("ACAtAlu1")
					U_ACAtAlu1("JBE")
				EndIf


				//***********************************************************************************************************************
				// Elimina a registros da Tabela de Alunos x Componentes x Curso Vigente
				//***********************************************************************************************************************			
				If TCCanOpen(RetSqlName("JI6"))
					JI6->( dbSetOrder(1) )
					JI6->(dbSeek(xFilial("JI6")+JBE->JBE_NUMRA+JBE->JBE_CODCUR))
					While JI6->JI6_FILIAL+JI6->JI6_NUMRA+JI6->JI6_CODCUR == xFilial("JI6")+JBE->JBE_NUMRA+JBE->JBE_CODCUR .and. ! JI6->(Eof())
						JI6->( RecLock("JI6",.F.) )
						JI6->( DbDelete( ))
						JI6->( MsUnLock() )
						JI6->( dbSkip() )
					End
				Endif	
            
				//***********************************************************************************************************************
				// Elimina os registros da Tabela de Reservas JBM
				//***********************************************************************************************************************			

		   		JBM->( dbSeek( xFilial("JBM") + PADR(JA2->JA2_NUMRA,TAMSX3("JBM_CODIDE")[1]) + "2" + JBE->JBE_CODCUR ) )
		   		While JBM->(!Eof() ) .and. JBM->(JBM_FILIAL + JBM_CODIDE + JBM_TIPO + JBM_CURSO) == (xFilial("JC6")+ PADR(JA2->JA2_NUMRA,TAMSX3("JBM_CODIDE")[1]) + "2" + JBE->JBE_CODCUR )
					JBM->( RecLock("JBM", .F.) )
					JBM->( dbDelete() )
					JBM->( MsUnLock() )
					JBM->( dbSkip() )
				EndDo

				If JBE->( dbSeek( xFilial("JBE")+JA2->JA2_NUMRA + TRB->CODCUR) )
				JBE->( RecLock("JBE",.F.) )
				JBE->( dbDelete() )
				JBE->( MsUnLock() )
		        EndIf
		        
				If ExistBlock("ACAtAlu2")
					U_ACAtAlu2("JBE")
				EndIf
		
			EndIf

			If SE1->( dbSeek( xFilial("SE1")+JA2->JA2_CLIENT+JA2->JA2_LOJA+aPrefixo[__MAT] ) )
				While SE1->( !Eof() ) .And. Substr( SE1->E1_NRDOC ,1, TAMSX3("JBE_CODCUR")[1] ) == TRB->CODCUR .And.;
					SE1->E1_CLIENTE == TRB->CLIENTE .And. SE1->E1_LOJA == TRB->LOJA .And. SE1->E1_PREFIXO == aPrefixo[__MAT]
					SE1->( RecLock("SE1",.F.) )
					SE1->( DbDelete() )
					SE1->( MsUnLock() )
					SE1->( DBSkip() )
				EndDo
			EndIf
                                                        
			// verifica se aluno está matriculado em outro curso além do processo seletivo
			If JBE->( dbSeek( xFilial("JBE")+JA2->JA2_NUMRA ) ) 
				lExistJBE := .T.
	    	EndIf

			if !lExistJBE .and. SA1->( dbSeek( xFilial("SA1")+JA2->JA2_CLIENT+JA2->JA2_LOJA ) )
				SA1->( RecLock("SA1",.F.) )
				SA1->( DbDelete() )
				SA1->( MsUnLock() )
			EndIf                                    	

	    
			If ExistBlock("ACAtAlu1")
				U_ACAtAlu1("JA2")
			EndIf


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga o aluno provisorio gerado a partir do candidato caso nao esteja matriculado em outro curso 		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lExistJBE
				JA2->( RecLock("JA2",.F.) )
				nRecno := JA2->(Recno())
				JA2->( DbDelete() )
				JA2->( MsUnLock() )
		
				If nRecno > 0
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se o módulo Gestão de Acervos estiver sendo utilizado deleta o usuario do³
					//³Acervo. 						                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If GetNewPar("MV_GACATIV",.F.)
						GacxInteg( 5 , "JA2", nRecno )
					Endif
			
				EndIf
	    	EndIf
	    
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JA2")
			EndIf
            
        EndIf                                                   
		end transaction
		
		TRB->( dbSkip() )
	End
	
	TRB->( dbCloseArea() )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza tabela de vagas por opcao de curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT COUNT(JA2.JA2_NUMRA) TOTALU, JBE.JBE_CODCUR CODCUR "
	cQuery += "FROM "
	cQuery += RetSQLName("JA2")+" JA2, "
	cQuery += RetSQLName("JBE")+" JBE, "
	cQuery += RetSQLName("JAX")+" JAX "	
	cQuery += "WHERE  JA2.JA2_FILIAL = '" + xFilial("JA2") + "' "
	cQuery += "   and JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   and JA2.JA2_PROSEL = '" + mv_par01 + "' "
	cQuery += "   and JA2.JA2_NUMRA  = JBE.JBE_NUMRA "
	cQuery += "	  AND JA2_CODINS = JAX_CODCAN "
	cQuery += "   AND JBE_CODCUR = JAX_CODCUR "
	cQuery += "   and JBE.D_E_L_E_T_ = ' ' "
	cQuery += "   and JA2.D_E_L_E_T_ = ' ' "
	cQuery += "   and JAX.D_E_L_E_T_ = ' ' "	
 	cQuery += "GROUP BY JBE.JBE_CODCUR "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

	JA7->( dbSetOrder( 1 ) )
    
    If TRB->( ! Eof() )
	                                              
		Do While TRB->( ! EoF() )
			If JA7->( dbSeek( xFilial("JA7") + mv_par01 + TRB->CODCUR ) )
				RecLock( "JA7", .F. )
				JA7->JA7_VAGPRE := TRB->TOTALU
				JA7->JA7_VAGLIV := JA7->JA7_NUMVAG - JA7->JA7_VAGPRE
				JA7->( MsUnlock() )
            EndIf
			TRB->( dbSkip() )
		EndDo
	
	Else
	             
		JA7->( dbSeek( xFilial("JA7") + mv_par01 ) )
	
		Do While JA7->( ! EoF() .And. JA7->JA7_CODIGO == mv_par01 )
			RecLock( "JA7", .F. )                     
			JA7->JA7_VAGPRE := 0
			JA7->JA7_VAGLIV := JA7->JA7_NUMVAG
			JA7->( MsUnlock() )
			JA7->( dbSkip() )
		EndDo
	
	EndIf
		
	TRB->( dbCloseArea() )

Else		// Cursos de Extensao
	cNrDoc := PadR( mv_par02, TamSX3("E1_NRDOC")[1] )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Query com os alunos que nao efetuaram o pagamento da matricula do ³
	//³ curso de extensao.                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT"
	cQuery += " SE1.E1_NUMRA NUMRA, SE1.E1_CLIENTE CLIENTE, SE1.E1_LOJA LOJA, SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUM, SE1.E1_PARCELA PARCELA, SE1.E1_TIPO TIPO "
	cQuery += "From " + RetSQLName("JA2") + " JA2, " + RetSQLName("SE1") + " SE1"

	cQuery += " Where "
	cQuery += " SE1.E1_FILIAL   = '" + xFilial("SE1") + "' and"
	cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") + "' and"

	cQuery += " JA2.JA2_NUMRA Between '" + mv_par04 + "' and '" + mv_par05 + "' and "
	cQuery += " JA2.JA2_DATA  Between '" + DtoS(mv_par06) + "' and '" + DtoS(mv_par07) + "' and "
	cQuery += " SE1.E1_NUMRA  Between '" + mv_par04 + "' and '" + mv_par05 + "' and "
	cQuery += " SE1.E1_NRDOC = '" + cNrDoc + "' and"
	cQuery += " SE1.E1_NUMRA = JA2.JA2_NUMRA and "
	cQuery += " SE1.E1_VALOR = SE1.E1_SALDO"

	cQuery += " and JA2.D_E_L_E_T_ <> '*'"
	cQuery += " and SE1.D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

	lProcOk := TRB->( !eof() )
	
	While TRB->( !eof() )

		begin transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui os documentos no Arquivo Alunos x Documentos (JC6).     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC6->(dbSetOrder(2))  // Curso Vigente + RA + Documento
		JC6->(dbSeek(xFilial("JC6") + mv_par02 + TRB->NUMRA))

		While JC6->JC6_FILIAL == xFilial("JC6") .And. JC6->JC6_CODCUR == mv_par02 .And. JC6->JC6_NUMRA  == TRB->NUMRA .And. JC6->(!Eof())
			JC6->(RecLock("JC6", .F.))
			JC6->(dbDelete())
			JC6->(MsUnLock())

			JC6->(dbSkip())
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui o titulo.                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->(dbSetOrder(2))

		If SE1->(dbSeek(xFilial("SE1") + TRB->CLIENTE + TRB->LOJA + TRB->PREFIXO + TRB->NUM + TRB->PARCELA + TRB->TIPO))
			SE1->(RecLock("SE1",.F.))
			SE1->(dbDelete())
			SE1->(MsUnLock())		
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui o aluno caso ele nao esteja matriculado em nenhum curso alem do curso de extensao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBE->( dbSetOrder( 1 ) )
		
		if ! JBE->( dbSeek( xFilial( "JBE" ) + TRB->NUMRA ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui o aluno do Cadastro de Clientes ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SA1->(dbSeek(xFilial("SA1") + TRB->CLIENTE + TRB->LOJA))
				SA1->(RecLock("SA1",.F.))
				SA1->(DbDelete())
				SA1->(MsUnLock())
			EndIf

			If ExistBlock("ACAtAlu1")
				U_ACAtAlu1("JA2")
			EndIf
	
			JA2->(dbSetOrder(1)) 
			
			If JA2->(dbSeek(xFilial("JA2") + TRB->NUMRA))
				nRecno := JA2->(Recno())
				JA2->(RecLock("JA2",.F.))
				JA2->(dbDelete())
				JA2->(MsUnLock())
			EndIf 

			If nRecno > 0
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o módulo Gestão de Acervos estiver sendo utilizado deleta o usuario do³
				//³Acervo. 						                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If GetNewPar("MV_GACATIV",.F.)
					GacxInteg( 5 , "JA2", nRecno )
				Endif
				
			EndIf
					
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JA2")
			EndIf

    	endif

		end transaction
		
		TRB->(dbSkip())
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga arquivos tempor rios						             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectarea("TRB")
	dbCloseArea()
EndIf      

dbSelectArea("JA2")	// depois de um dbCloseArea, sempre ative outra area para nao gerar erros na GetArea()

Return lProcOk



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Denis Dia           º Data ³ 12/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³SX3                  										  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

Local i    := 0
Local aAux := {}
Local nTam := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CRIA CONSULTA SXB JMO002 - CLONE DA JMO001                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
dbSelectArea("SXB")
dbSetOrder(1)           

IF SXB->( !dbSeek( "JA1002" ) )
	SXB->( dbSeek( "JA1" ) )
	While SXB->( !Eof() .and. Alltrim(XB_ALIAS) == "JA1" )
		IF !(SXB->XB_TIPO == "5" .AND. SXB->XB_SEQ == "02")
			nRecno := SXB->( Recno() )
			
			aAux := {}
			for i := 1 to SXB->( FCount() )
				aAdd( aAux, SXB->( FieldGet(i) ) )
			next i
			
			RecLock( "SXB", .T. )
			for i := 1 to SXB->( FCount() )
				if Alltrim( SXB->( FieldName(i) ) ) == "XB_ALIAS"
					SXB->XB_ALIAS	:= "JA1002"
				else
					SXB->( FieldPut(i, aAux[i]) )
				endif
			next i
			SXB->( MsUnlock() )
		
			SXB->( dbGoTo( nRecno ) )
		ENDIF
		SXB->( dbSkip() )
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alunos Estornados 																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder( 1 ) )
nTam:= Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr("ACA600",nTam)+"04" ) ) .and. SX1->X1_F3 <> "JA1002"
	RecLock( "SX1", .F. )
	SX1->X1_F3 := "JA1002"
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("ACA600",nTam)+"05" ) ) .and. SX1->X1_F3 <> "JA1002"
	RecLock( "SX1", .F. )
	SX1->X1_F3 := "JA1002"
	SX1->( msUnlock() )
endif

Return
