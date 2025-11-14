#INCLUDE "QIEUPDAT.CH" 
#INCLUDE "PROTHEUS.CH"                          
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"
                                           
/*                         
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥QIEUPDAT  ≥ Autor ≥ Paulo Emidio de Barros≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Compatibiliza a versao 10								  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ STR		 ≥ Ultimo utilizado: STR0015                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥			ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.			  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data	≥ BOPS ≥  Motivo da Alteracao 					  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥            ≥        ≥      ≥ 										  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function QIEUPDAT() 
//Indica se a Atualizacao sera efetuada a partir do Migrador DOS
Local lMigrador 	:= If(Type("__UpDate101")<>"U",__UpDate101,.F.)  
Local l811			:= If (Type("_Upd101")<>"U" .And. _Upd101  , !_Upd101 ,.F.)
Local lFase3    	:= IIF(QE6->(FieldPos("QE6_SITREV"))<>0,.T.,.F.) 
Local lFase4    	:= IIF(QEL->(FieldPos("QEL_NISERI"))<>0,.T.,.F.)  
Local lNiSeri		:= .F.
Local lQIEMult		:= ( GetNewPar("MV_QIEMULT",1) > 1 )	//Processamento em Multi-Thread
Local nThreads		:= GetNewPar("MV_QIEMULT",1)			//Quantidade de Threads
Local cStartPath	:= GetSrvProfString("Startpath","")
Local cJobFile		:= ""
Local cJobAux		:= ""
Local cQuery        := ""
Local aThreads		:= {}
Local cThread		:= ""
Local nThreadsAnt	:= 0
Local lQuery		:= .F.
Local cAlias		:= ""
Local lStartJob		:= .F.
Local nX			:= 0
Local aRange		:= {}
Local aRecno		:= {}
Local nRecIni		:= 0	//Recno Inicial
Local nRecFim		:= 0	//Recno Final
Local nPosIni 		:= 0
Local nPosFim 		:= 0

If Type("_Upd101")<>"U" .And. !_Upd101 //-- Executa apenas se estiver vindo da vers„o 811

	If lFase4 .AND. ( TamSx3("QEL_NISERI")[1] == TamSx3("D1_DOC")[1]+TamSx3("D1_SERIE")[1]+TamSx3("D1_ITEM")[1] )
		lNiSeri	:= .T.
	EndIf
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Verifica se o ambiente TOP e/ou CODEBASE ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	#IFDEF TOP
		If TcSrvType() <> "AS/400"
			lQuery := .T.
		Endif
	#ENDIF  
	
	//Conout("Inicio do compatibilizador da versao 10 - QIEUPDAT")
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Tratamento de Limite de Threads          ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If nThreads > 40
		nThreads 	:= 40
		nThreadsAnt := 40
	Else
		nThreadsAnt := nThreads
	Endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Processamento em Unica Thread                                ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	If !lQIEMult
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Amostras por Lote											 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		AtuQA6(lMigrador)
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Tamanhos das Amostras										 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		AtuQA7(lMigrador)
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Registros do Plano Zero Defeito 							 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		AtuQS(lMigrador) 
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Tipos de Planos de Amostragens								 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		AtuQQB(lMigrador) 
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Registros da Estimativa do Percentual de Defeitos			 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		AtuQA1(lMigrador) 
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Historico do Plano de Amostragem por Ensaios				 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		AtuHisPAE(lMigrador) 
	
		If lFase3
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Atualiza campo metodo no QER.								 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuQER(lMigrador)   
	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥  Status da EspecificaÁ„o por Produtos 		        		 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuQE6(lMigrador)    
		EndIF	
	        
		If lFase4
		
			If lNiSeri  //Esta atualizacao so posso realizar se o tamanho dos campos estiverem OK
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Atualiza campos de Nota Fiscal na tabela de Laudos.			 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				AtuQEL(lMigrador)
	
	 		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	   		//≥ Atualiza campos de Nota Fiscal na tabela de medicoes.		 ≥
	   		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	   			AtuQERF4(lMigrador)
			EndIf
		
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Atualiza campos de Nota Fiscal na tabela Skip-Teste Individual. ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuQEYF4(lMigrador)
		
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Atualiza campos de Nota Fiscal na tabela Skip-Teste Grupo       ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuQEZF4(lMigrador)
		EndIF
		dbSelectArea("SC2")
		dbSelectArea("QPK")
		dbSelectArea("QPL")
		dbSelectArea("QPM")
		dbSelectArea("QPR")
		dbSelectArea("QP6")
		dbSelectArea("QQK")
		dbSelectArea("QP9")
		dbSelectArea("QQ1")
		dbSelectArea("QQH")
		dbSelectArea("QQ2")
		dbSelectArea("QQ4")
		dbSelectArea("QQ7")
		dbSelectArea("QQC")
		dbSelectArea("QMS")
		dbSelectArea("QMI")
		dbSelectArea("QA3")
		dbSelectArea("QK2")
		dbSelectArea("QKA")
		dbSelectArea("QKB")
		dbSelectArea("QKC")
		dbSelectArea("QKD")
		dbSelectArea("QKM")
		dbSelectArea("QKK")
		dbSelectArea("QKN")
	
	Else
		If lQuery 
		
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ QA6 - Inicio de Processamento             ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			aThreads:= {}
			nThreads:= nThreadsAnt
			cAlias 	:= GetNextAlias()
			cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
			cQuery 	+= "FROM "+RetSqlName("QA6") + " QA6 "
			cQuery 	+= "WHERE QA6_FILIAL = '" + xFilial("QA6") + "' " 
			cQuery 	+= "AND QA6.D_E_L_E_T_ = ' ' "	
	
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
			nRecIni	:= (cAlias)->RECMIN
			nRecFim := (cAlias)->RECMAX
	
			(cAlias)->(dbCloseArea())
		
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Range de Registros                            ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			cAlias := GetNextAlias()
			cQuery := "SELECT R_E_C_N_O_ RECNO "
			cQuery += "FROM "+RetSqlName("QA6") + " QA6 "
			cQuery += "WHERE QA6_FILIAL = '" + xFilial("QA6") + "' AND " 
			cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
			cQuery += "D_E_L_E_T_ = ' ' "	
	
			cQuery += "ORDER BY R_E_C_N_O_ "
				
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
			aRecno := {}
			While !Eof()
				AADD( aRecno, (cAlias)->RECNO )
				dbSkip()
			Enddo
			(cAlias)->(dbCloseArea())
	
			aRange := {}
			If Len( aRecno ) > 0
				nTotRegs   := Len( aRecno )
				nTotThread := Int( nTotRegs / nThreads )
				For nX := 1 To nTotRegs
					nPosIni := nX
					nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
					AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
					nX := nPosFim
				Next
				aRecno := {}
			Endif
	
			If Len( aRange ) > 0
				For nX := 1 To Len( aRange )
					nRecIni	:= aRange[nX][1]
					nRecFim	:= aRange[nX][2]
					cJobAux	:= "QA6"+StrZero(nX,2)//+cEmpAnt+cFilAnt
					cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	//Informacoes do semaforo
					cThread	:= "AtuQA6"
					AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
					PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
					GlbUnLock()
					//ConOut("Inicializando Job"+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
					StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
				Next
	
				CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
			Endif
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ QA7 - Inicio de Processamento             ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			aThreads:= {}
			nThreads:= nThreadsAnt
			cAlias 	:= GetNextAlias()
			cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
			cQuery 	+= "FROM "+RetSqlName("QA7") + " QA7 "
			cQuery 	+= "WHERE QA7_FILIAL = '" + xFilial("QA7") + "' " 
			cQuery 	+= "AND QA7.D_E_L_E_T_ = ' ' "
	
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
			nRecIni	:= (cAlias)->RECMIN
			nRecFim	:= (cAlias)->RECMAX
	
			(cAlias)->(dbCloseArea())
		
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Range de Registros da QA7                     ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			cAlias := GetNextAlias()
			cQuery := "SELECT R_E_C_N_O_ RECNO "
			cQuery += "FROM "+RetSqlName("QA7") + " QA7 "
			cQuery += "WHERE QA7_FILIAL = '" + xFilial("QA7") + "' AND " 
			cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
			cQuery += "D_E_L_E_T_ = ' ' "
	
			cQuery += "ORDER BY R_E_C_N_O_ "
	
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
			aRecno := {}
			While !Eof()
				AADD( aRecno, (cAlias)->RECNO )
				dbSkip()
			Enddo
			(cAlias)->(dbCloseArea())
				
			aRange := {}
			If Len( aRecno ) > 0
				nTotRegs   := Len( aRecno )
				nTotThread := Int( nTotRegs / nThreads )
				For nX := 1 To nTotRegs
					nPosIni := nX
					nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
					AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
					nX := nPosFim
				Next
				aRecno := {}
			Endif
	
			If Len( aRange ) > 0
				For nX := 1 To Len( aRange )
					nRecIni	:= aRange[nX][1]
					nRecFim	:= aRange[nX][2]
					cJobAux	:= "QA7"+StrZero(nX,2)//+cEmpAnt+cFilAnt
					cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	//Informacoes do semaforo
					cThread	:= "AtuQA7"
					AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
					PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
					GlbUnLock()
					//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
					StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
				Next
				CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
			Endif
	  			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Registros do Plano Zero Defeito 							 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuQS(lMigrador)
				
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ QQB - Inicio de Processamento             ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			aThreads:= {}
			nThreads:= nThreadsAnt
			cAlias 	:= GetNextAlias()
			cQuery	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
			cQuery	+= "FROM "+RetSqlName("QQB") + " QQB "
			cQuery	+= "WHERE QQB_FILIAL = '" + xFilial("QQB") + "' " 
			cQuery	+= "AND QQB.D_E_L_E_T_ = ' ' "
	
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
			nRecIni	:= (cAlias)->RECMIN
			nRecFim	:= (cAlias)->RECMAX
	
			(cAlias)->(dbCloseArea())
		
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Range de Registros da QQB                    ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			cAlias := GetNextAlias()
			cQuery := "SELECT R_E_C_N_O_ RECNO "
			cQuery += "FROM "+RetSqlName("QQB") + " QQB "
			cQuery += "WHERE QQB_FILIAL = '" + xFilial("QQB") + "' AND " 
			cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
			cQuery += "D_E_L_E_T_ = ' ' "		
			cQuery += "ORDER BY R_E_C_N_O_ "
				
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
			aRecno := {}
			While !Eof()
				AADD( aRecno, (cAlias)->RECNO )
				dbSkip()
			Enddo
			(cAlias)->(dbCloseArea())
				
			aRange := {}
			If Len( aRecno ) > 0
				nTotRegs   := Len( aRecno )
				nTotThread := Int( nTotRegs / nThreads )
				For nX := 1 To nTotRegs
					nPosIni := nX
					nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
					AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
					nX := nPosFim
				Next
				aRecno := {}
			Endif
	
			If Len( aRange ) > 0
				For nX := 1 To Len( aRange )
					nRecIni	:= aRange[nX][1]
					nRecFim	:= aRange[nX][2]
					cJobAux	:= "QQB"+StrZero(nX,2)//+cEmpAnt+cFilAnt
					cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	//Informacoes do semaforo
					cThread	:= "AtuQQB"
					AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
					PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
					GlbUnLock()
					//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
					StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
				Next
				CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
			Endif
				
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Registros da Estimativa do Percentual de Defeitos			 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuQA1(lMigrador)
				 
	        //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Historico do Plano de Amostragem por Ensaios				 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			AtuHisPAE(lMigrador)
				
			If lFase3
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Atualiza campo metodo no QER.								 ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	 			AtuQER(lMigrador)   
	
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥  QE6 - Inicio de Processamento (Status da Esp.por Produtos)  ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			    aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM "+RetSqlName("QE6") + " QE6 "
				cQuery 	+= "WHERE QE6_FILIAL = '" + xFilial("QE6") + "' " 
				cQuery 	+= "AND QE6.D_E_L_E_T_ = ' ' "	
	
			   	cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
				(cAlias)->(dbCloseArea())
		
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Range de Registros da QE6                     ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("QE6") + " QE6 "
				cQuery += "WHERE QE6_FILIAL = '" + xFilial("QE6") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	               
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QE6"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ATUQE6"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
						GlbUnLock()
						//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
					Next
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
				Endif
	 		Endif
	 			
			If lFase4
				If lNiSeri  //Esta atualizacao so posso realizar se o tamanho dos campos estiverem OK
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥ Atualiza campos de Nota Fiscal na tabela de Laudos.			 ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					//AtuQEL(lMigrador)
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥  QEL - Atualiza campos de Nota Fiscal na tabela de Laudos.	  ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				    aThreads:= {}
					nThreads:= nThreadsAnt
					cAlias 	:= GetNextAlias()
					cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
					cQuery 	+= "FROM "+RetSqlName("QEL") + " QEL "
					cQuery 	+= "WHERE QEL_FILIAL = '" + xFilial("QEL") + "' " 
					cQuery 	+= "AND QEL.D_E_L_E_T_ = ' ' "	
		
				   	cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		
					nRecIni	:= (cAlias)->RECMIN
					nRecFim	:= (cAlias)->RECMAX
					(cAlias)->(dbCloseArea())
			
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥ Range de Registros da QEL                     ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					cAlias := GetNextAlias()
					cQuery := "SELECT R_E_C_N_O_ RECNO "
					cQuery += "FROM "+RetSqlName("QEL") + " QEL "
					cQuery += "WHERE QEL_FILIAL = '" + xFilial("QEL") + "' AND " 
					cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
					cQuery += "D_E_L_E_T_ = ' ' "
					cQuery += "ORDER BY R_E_C_N_O_ "
					
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
					
					aRecno := {}
					While !Eof()
						AADD( aRecno, (cAlias)->RECNO )
						dbSkip()
					Enddo
					(cAlias)->(dbCloseArea())
					
					aRange := {}
					If Len( aRecno ) > 0
						nTotRegs   := Len( aRecno )
						nTotThread := Int( nTotRegs / nThreads )
						For nX := 1 To nTotRegs
							nPosIni := nX
							nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
							AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
							nX := nPosFim
						Next
						aRecno := {}
					Endif
		               
		
					If Len( aRange ) > 0
						For nX := 1 To Len( aRange )
							nRecIni	:= aRange[nX][1]
							nRecFim	:= aRange[nX][2]
							cJobAux	:= "QEL"+StrZero(nX,2)//+cEmpAnt+cFilAnt
							cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
							cThread	:= "ATUQELThr"
							AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
							PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
							GlbUnLock()
							//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
							StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
						Next
						CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
					Endif
				
	 				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	   				//≥ Atualiza campos de Nota Fiscal na tabela de medicoes.		 ≥
	   				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	//** *2			AtuQERF4(lMigrador)
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥  QER - Atualiza campos de Nota Fiscal na tabela de Laudos.	  ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				    aThreads:= {}
					nThreads:= nThreadsAnt
					cAlias 	:= GetNextAlias()
					cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
					cQuery 	+= "FROM "+RetSqlName("QER") + " QER "
					cQuery 	+= "WHERE QER_FILIAL = '" + xFilial("QER") + "' " 
					cQuery 	+= "AND QER.D_E_L_E_T_ = ' ' "	
		
				   	cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		
					nRecIni	:= (cAlias)->RECMIN
					nRecFim	:= (cAlias)->RECMAX
					(cAlias)->(dbCloseArea())
			
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥ Range de Registros da QER                     ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					cAlias := GetNextAlias()
					cQuery := "SELECT R_E_C_N_O_ RECNO "
					cQuery += "FROM "+RetSqlName("QER") + " QER "
					cQuery += "WHERE QER_FILIAL = '" + xFilial("QER") + "' AND " 
					cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
					cQuery += "D_E_L_E_T_ = ' ' "
					cQuery += "ORDER BY R_E_C_N_O_ "
					
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
					
					aRecno := {}
					While !Eof()
						AADD( aRecno, (cAlias)->RECNO )
						dbSkip()
					Enddo
					(cAlias)->(dbCloseArea())
					
					aRange := {}
					If Len( aRecno ) > 0
						nTotRegs   := Len( aRecno )
						nTotThread := Int( nTotRegs / nThreads )
						For nX := 1 To nTotRegs
							nPosIni := nX
							nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
							AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
							nX := nPosFim
						Next
						aRecno := {}
					Endif
		               
		
					If Len( aRange ) > 0
						For nX := 1 To Len( aRange )
							nRecIni	:= aRange[nX][1]
							nRecFim	:= aRange[nX][2]
							cJobAux	:= "QER"+StrZero(nX,2)//+cEmpAnt+cFilAnt
							cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
							cThread	:= "ATUQERThr"
							AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
							PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
							GlbUnLock()
							//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
							StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
						Next
						CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
					Endif
	
				EndIf
		
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Atualiza campos de Nota Fiscal na tabela Skip-Teste Individual. ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	//** *3		AtuQEYF4(lMigrador)
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥  QEY - Atualiza campos de Nota Fiscal na tabela de Laudos.	  ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			    aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM "+RetSqlName("QEY") + " QEY "
				cQuery 	+= "WHERE QEY_FILIAL = '" + xFilial("QEY") + "' " 
				cQuery 	+= "AND QEY.D_E_L_E_T_ = ' ' "	
	
			   	cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
				(cAlias)->(dbCloseArea())
		
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Range de Registros da QEY                     ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("QEY") + " QEY "
				cQuery += "WHERE QEY_FILIAL = '" + xFilial("QEY") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	               
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QEY"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ATUQEYThr"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
						GlbUnLock()
						//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
					Next
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
				Endif
	
	
		
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Atualiza campos de Nota Fiscal na tabela Skip-Teste Grupo       ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	// *4		AtuQEZF4(lMigrador)
			    aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM "+RetSqlName("QEZ") + " QEZ "
				cQuery 	+= "WHERE QEZ_FILIAL = '" + xFilial("QEZ") + "' " 
				cQuery 	+= "AND QEZ.D_E_L_E_T_ = ' ' "	
	
			   	cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
				(cAlias)->(dbCloseArea())
		
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Range de Registros da QEZ                     ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("QEZ") + " QEZ "
				cQuery += "WHERE QEZ_FILIAL = '" + xFilial("QEZ") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	               
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QEZ"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ATUQEZThr"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
						GlbUnLock()
						//ConOut("Inicializando Job "+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,nRecIni,nRecFim)
					Next
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIEMult)
				Endif
			EndIF
				
		Endif
	Endif
EndIf
//Conout ('Fim QIEUPDAT')

Return(NIL)
                      

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuQA1	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza a Estimacao da Porcentagem Defeituosa no QA1 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuQA1()													  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function AtuQA1(lMigrador)    
Local aRegQA1    := {}
Local nReg       := 0
Local aCallFuncs := {}
Local nX         := 0
Local nY         := 0

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grava a Tabela para estimacao de porcentagem defeituosa do   ≥
//≥ Lote.														 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aCallFuncs,{||aRegQA1 := AtuEPD_1()}) 
Aadd(aCallFuncs,{||aRegQA1 := AtuEPD_2()}) 
Aadd(aCallFuncs,{||aRegQA1 := AtuEPD_3()}) 
Aadd(aCallFuncs,{||aRegQA1 := AtuEPD_4()}) 
Aadd(aCallFuncs,{||aRegQA1 := AtuEPD_5()}) 
Aadd(aCallFuncs,{||aRegQA1 := AtuEPD_6()}) 

For nX := 1 to Len(aCallFuncs)                     
	Eval(aCallFuncs[nX])       
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		ProcRegua(Len(aRegQA1))
	Else	
		UpdSet01(Len(aRegQA1))
	EndIf	
	
	For nY := 1 to Len(aRegQA1)
		QA1->(dbSetOrder(1))
		If !QA1->(dbSeek(xFilial("QA1")+aRegQA1[nY,1]+aRegQA1[nY,2]+aRegQA1[nY,3]))
			RecLock("QA1",.T.)     
			QA1->QA1_FILIAL := xFilial("QA1")
			QA1->QA1_PLANO  := aRegQA1[nY,1]
			QA1->QA1_TAMAMO := aRegQA1[nY,2]
			QA1->QA1_QI_QS  := aRegQA1[nY,3]
			QA1->QA1_VLREPD := aRegQA1[nY,4]
			QA1->QA1_VLRGEN := aRegQA1[nY,5]
			MsUnLock()                      
		EndIf
		         
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0001+StrZero(nY,1)) //"Atualizando o EPD parte "
		Else	
			UpdInc01(STR0001+StrZero(nY,1),.T.) //"Atualizando o EPD parte "
		EndIf
		
	Next nY                      
Next nX

Return(NIL)


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuQQB	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza o Tipo de Plano de Amostragem 				  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuQQB()													  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function AtuQQB(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim)
Local aRegQQB := {}
Local nReg    := 0
Local cQuery  := ""
Local nHd1

Private __cInterNet

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIE")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Inicializando JOB ThreadQP7         ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Inicializando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")

Endif

Aadd(aRegQQB,{"01","PLANO DE AMOSTRAGEM QS-9000","QS9000"})
Aadd(aRegQQB,{"S1","NBR5429 - S1"               ,"NB5429"})
Aadd(aRegQQB,{"S2","NBR5429 - S2"               ,"NB5429"})
Aadd(aRegQQB,{"S3","NBR5429 - S3"               ,"NB5429"})
Aadd(aRegQQB,{"S4","NBR5429 - S4"               ,"NB5429"})
Aadd(aRegQQB,{"01","NBR5429 - I"                ,"NB5429"})
Aadd(aRegQQB,{"02","NBR5429 - II"               ,"NB5429"})
Aadd(aRegQQB,{"03","NBR5429 - III"              ,"NB5429"})

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza os tipos dos Planos de Amostragens					 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("QQB")
dbSetOrder(1)
dbGoTop()                 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(LastRec())
Else	
	UpdSet01(LastRec())
EndIf
#IFDEF TOP
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QQB")+""
	cQuery += " SET QQB_PLANO = 'NB5426'"
	cQuery += " WHERE  QQB_FILIAL  = '"+xFilial("QQB")+"'"
	cQuery += " AND QQB_PLANO = ''"
	cQuery += " AND QQB_DESCRI LIKE '%5246%'"
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"

	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QQB"))
	
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QQB")+""
	cQuery += " SET QQB_PLANO = 'INTERN'"
	cQuery += " WHERE  QQB_FILIAL  = '"+xFilial("QQB")+"'"
	cQuery += " AND QQB_PLANO = ''"
	cQuery += " AND QQB_DESCRI NOT LIKE '%5246%'"
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif 
	cQuery += " AND D_E_L_E_T_ <> '*'"
	
	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QQB"))
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0002) //"Compatibilizando os Tipos de Planos"
	Else	
		UpdInc01(STR0002,.T.) //"Compatibilizando os Tipos de Planos"
	EndIf
	
#ELSE	
	DbSeek(xFilial("QQB"))
	While !Eof() .And. QQB_FILIAL == xFilial("QQB")
		If Empty(QQB_PLANO)
			RecLock("QQB",.F.)
			If At("5426",QQB_DESCRI) > 0
				QQB->QQB_PLANO := "NB5426"
			Else
				QQB->QQB_PLANO := "INTERN"
			EndIf   
			MsUnLock()           
		EndIf              
		dbSkip()          

		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0002) //"Compatibilizando os Tipos de Planos"
		Else	
			UpdInc01(STR0002,.T.) //"Compatibilizando os Tipos de Planos"
		EndIf
	
	EndDo
#ENDIF
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grava os Tipos de Planos de Amostragens utilizados na NBR5429≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQQB))
Else	
	UpdSet01(Len(aRegQQB))
EndIf

For nReg := 1 to Len(aRegQQB) 
	QQB->(dbSetOrder(2))
	If !QQB->(dbSeek(xFilial("QQB")+aRegQQB[nReg,3]+aRegQQB[nReg,1]))
		RecLock("QQB",.T.)
		QQB->QQB_FILIAL := xFilial("QQB")
	    QQB->QQB_CODIGO := aRegQQB[nReg,1]
	    QQB->QQB_DESCRI := aRegQQB[nReg,2]
	    QQB->QQB_PLANO  := aRegQQB[nReg,3]
		MsUnLock()
	EndIf                
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0003) //"Atualizando os Tipos de Planos"
	Else	
		UpdInc01(STR0003,.T.) //"Atualizando os Tipos de Planos"
	EndIf
			
Next nReg 

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif
Return(NIL)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuQA6	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza a Tabela de Codigos das Amostras			  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuQA6()													  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function AtuQA6(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim)
Local aRegQA6 := {}
Local nReg    := 0
Local cQuery  := ""
Local nHd1,cMens

Private __cInterNet 

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

 	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIE")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Inicializando JOB ThreadSC2         ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Inicializando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")

Endif
//NBR5429
Aadd(aRegQA6,{"01",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"01",       9,       15, "B", "NB5429"})
Aadd(aRegQA6,{"01",      16,       25, "B", "NB5429"})
Aadd(aRegQA6,{"01",      26,       50, "C", "NB5429"})
Aadd(aRegQA6,{"01",      51,       90, "C", "NB5429"})
Aadd(aRegQA6,{"01",      91,      150, "D", "NB5429"})
Aadd(aRegQA6,{"01",     151,      280, "E", "NB5429"})
Aadd(aRegQA6,{"01",     281,      500, "F", "NB5429"})
Aadd(aRegQA6,{"01",     501,     1200, "G", "NB5429"})
Aadd(aRegQA6,{"01",    1201,     3200, "H", "NB5429"})
Aadd(aRegQA6,{"01",    3201,    10000, "J", "NB5429"})
Aadd(aRegQA6,{"01",   10001,    35000, "K", "NB5429"})
Aadd(aRegQA6,{"01",   35001,   150000, "L", "NB5429"})
Aadd(aRegQA6,{"01",  150001,   500000, "M", "NB5429"})
Aadd(aRegQA6,{"01",  500001, 99999999, "N", "NB5429"})
Aadd(aRegQA6,{"02",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"02",       9,       15, "B", "NB5429"})
Aadd(aRegQA6,{"02",      16,       25, "C", "NB5429"})
Aadd(aRegQA6,{"02",      26,       50, "D", "NB5429"})
Aadd(aRegQA6,{"02",      51,       90, "E", "NB5429"})
Aadd(aRegQA6,{"02",      91,      150, "F", "NB5429"})
Aadd(aRegQA6,{"02",     151,      280, "G", "NB5429"})
Aadd(aRegQA6,{"02",     281,      500, "H", "NB5429"})
Aadd(aRegQA6,{"02",     501,     1200, "J", "NB5429"})
Aadd(aRegQA6,{"02",    1201,     3200, "K", "NB5429"})
Aadd(aRegQA6,{"02",    3201,    10000, "L", "NB5429"})
Aadd(aRegQA6,{"02",   10001,    35000, "M", "NB5429"})
Aadd(aRegQA6,{"02",   35001,   150000, "N", "NB5429"})
Aadd(aRegQA6,{"02",  150001,   500000, "P", "NB5429"})
Aadd(aRegQA6,{"02",  500001, 99999999, "Q", "NB5429"})
Aadd(aRegQA6,{"03",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"03",       9,       15, "C", "NB5429"})
Aadd(aRegQA6,{"03",      16,       25, "D", "NB5429"})
Aadd(aRegQA6,{"03",      26,       50, "E", "NB5429"})
Aadd(aRegQA6,{"03",      51,       90, "F", "NB5429"})
Aadd(aRegQA6,{"03",      91,      150, "G", "NB5429"})
Aadd(aRegQA6,{"03",     151,      280, "H", "NB5429"})
Aadd(aRegQA6,{"03",     281,      500, "J", "NB5429"})
Aadd(aRegQA6,{"03",     501,     1200, "K", "NB5429"})
Aadd(aRegQA6,{"03",    1201,     3200, "L", "NB5429"})
Aadd(aRegQA6,{"03",    3201,    10000, "M", "NB5429"})
Aadd(aRegQA6,{"03",   10001,    35000, "N", "NB5429"})
Aadd(aRegQA6,{"03",   35001,   150000, "P", "NB5429"})
Aadd(aRegQA6,{"03",  150001,   500000, "Q", "NB5429"})
Aadd(aRegQA6,{"03",  500001, 99999999, "R", "NB5429"})
Aadd(aRegQA6,{"S1",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"S1",       9,       15, "B", "NB5429"})
Aadd(aRegQA6,{"S1",      16,       25, "B", "NB5429"})
Aadd(aRegQA6,{"S1",      26,       50, "B", "NB5429"})
Aadd(aRegQA6,{"S1",      51,       90, "B", "NB5429"})
Aadd(aRegQA6,{"S1",      91,      150, "B", "NB5429"})
Aadd(aRegQA6,{"S1",     151,      280, "B", "NB5429"})
Aadd(aRegQA6,{"S1",     281,      500, "B", "NB5429"})
Aadd(aRegQA6,{"S1",     501,     1200, "C", "NB5429"})
Aadd(aRegQA6,{"S1",    1201,     3200, "C", "NB5429"})
Aadd(aRegQA6,{"S1",    3201,    10000, "C", "NB5429"})
Aadd(aRegQA6,{"S1",   10001,    35000, "C", "NB5429"})
Aadd(aRegQA6,{"S1",   35001,   150000, "D", "NB5429"})
Aadd(aRegQA6,{"S1",  150001,   500000, "D", "NB5429"})
Aadd(aRegQA6,{"S1",  500001, 99999999, "D", "NB5429"})
Aadd(aRegQA6,{"S2",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"S2",       9,       15, "B", "NB5429"})
Aadd(aRegQA6,{"S2",      16,       25, "B", "NB5429"})
Aadd(aRegQA6,{"S2",      26,       50, "B", "NB5429"})
Aadd(aRegQA6,{"S2",      51,       90, "B", "NB5429"})
Aadd(aRegQA6,{"S2",      91,      150, "B", "NB5429"})
Aadd(aRegQA6,{"S2",     151,      280, "C", "NB5429"})
Aadd(aRegQA6,{"S2",     281,      500, "C", "NB5429"})
Aadd(aRegQA6,{"S2",     501,     1200, "C", "NB5429"})
Aadd(aRegQA6,{"S2",    1201,     3200, "D", "NB5429"})
Aadd(aRegQA6,{"S2",    3201,    10000, "D", "NB5429"})
Aadd(aRegQA6,{"S2",   10001,    35000, "D", "NB5429"})
Aadd(aRegQA6,{"S2",   35001,   150000, "E", "NB5429"})
Aadd(aRegQA6,{"S2",  150001,   500000, "E", "NB5429"})
Aadd(aRegQA6,{"S2",  500001, 99999999, "E", "NB5429"})
Aadd(aRegQA6,{"S3",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"S3",       9,       15, "B", "NB5429"})
Aadd(aRegQA6,{"S3",      16,       25, "B", "NB5429"})
Aadd(aRegQA6,{"S3",      26,       50, "B", "NB5429"})
Aadd(aRegQA6,{"S3",      51,       90, "C", "NB5429"})
Aadd(aRegQA6,{"S3",      91,      150, "C", "NB5429"})
Aadd(aRegQA6,{"S3",     151,      280, "D", "NB5429"})
Aadd(aRegQA6,{"S3",     281,      500, "D", "NB5429"})
Aadd(aRegQA6,{"S3",     501,     1200, "E", "NB5429"})
Aadd(aRegQA6,{"S3",    1201,     3200, "E", "NB5429"})
Aadd(aRegQA6,{"S3",   10001,    35000, "F", "NB5429"})
Aadd(aRegQA6,{"S3",   35001,   150000, "G", "NB5429"})
Aadd(aRegQA6,{"S3",  150001,   500000, "G", "NB5429"})
Aadd(aRegQA6,{"S3",  500001, 99999999, "H", "NB5429"})
Aadd(aRegQA6,{"S4",       2,        8, "B", "NB5429"})
Aadd(aRegQA6,{"S4",       9,       15, "B", "NB5429"})
Aadd(aRegQA6,{"S4",      16,       25, "B", "NB5429"})
Aadd(aRegQA6,{"S4",      26,       50, "C", "NB5429"})
Aadd(aRegQA6,{"S4",      51,       90, "C", "NB5429"})
Aadd(aRegQA6,{"S4",      91,      150, "D", "NB5429"})
Aadd(aRegQA6,{"S4",     151,      280, "E", "NB5429"})
Aadd(aRegQA6,{"S4",     281,      500, "E", "NB5429"})
Aadd(aRegQA6,{"S4",     501,     1200, "F", "NB5429"})
Aadd(aRegQA6,{"S4",    1201,     3200, "G", "NB5429"})
Aadd(aRegQA6,{"S4",    3201,    10000, "G", "NB5429"})
Aadd(aRegQA6,{"S4",   10001,    35000, "H", "NB5429"})
Aadd(aRegQA6,{"S4",   35001,   150000, "J", "NB5429"})
Aadd(aRegQA6,{"S4",  150001,   500000, "J", "NB5429"})
Aadd(aRegQA6,{"S4",  500001, 99999999, "K", "NB5429"})
Aadd(aRegQA6,{"S3",    3201,    10000, "F", "NB5429"})

//NBR5426
Aadd(aRegQA6,{"01",       2,        8, "A", "NB5426"})
Aadd(aRegQA6,{"01",       9,       15, "A", "NB5426"})
Aadd(aRegQA6,{"01",      16,       25, "B", "NB5426"})
Aadd(aRegQA6,{"01",      26,       50, "C", "NB5426"})
Aadd(aRegQA6,{"01",      51,       90, "C", "NB5426"})
Aadd(aRegQA6,{"01",      91,      150, "D", "NB5426"})
Aadd(aRegQA6,{"01",     151,      280, "E", "NB5426"})
Aadd(aRegQA6,{"01",     281,      500, "F", "NB5426"})
Aadd(aRegQA6,{"01",     501,     1200, "G", "NB5426"})
Aadd(aRegQA6,{"01",    1201,     3200, "H", "NB5426"})
Aadd(aRegQA6,{"01",    3201,    10000, "J", "NB5426"})
Aadd(aRegQA6,{"01",   10001,    35000, "K", "NB5426"})
Aadd(aRegQA6,{"01",   35001,   150000, "L", "NB5426"})
Aadd(aRegQA6,{"01",  150001,   500000, "M", "NB5426"})
Aadd(aRegQA6,{"01",  500001, 99999999, "N", "NB5426"})
Aadd(aRegQA6,{"02",       2,        8, "A", "NB5426"})
Aadd(aRegQA6,{"02",       9,       15, "B", "NB5426"})
Aadd(aRegQA6,{"02",      16,       25, "C", "NB5426"})
Aadd(aRegQA6,{"02",      26,       50, "D", "NB5426"})
Aadd(aRegQA6,{"02",      51,       90, "E", "NB5426"})
Aadd(aRegQA6,{"02",      91,      150, "F", "NB5426"})
Aadd(aRegQA6,{"02",     151,      280, "G", "NB5426"})
Aadd(aRegQA6,{"02",     281,      500, "H", "NB5426"})
Aadd(aRegQA6,{"02",     501,     1200, "J", "NB5426"})
Aadd(aRegQA6,{"02",    1201,     3200, "K", "NB5426"})
Aadd(aRegQA6,{"02",    3201,    10000, "L", "NB5426"})
Aadd(aRegQA6,{"02",   10001,    35000, "M", "NB5426"})
Aadd(aRegQA6,{"02",   35001,   150000, "N", "NB5426"})
Aadd(aRegQA6,{"02",  150001,   500000, "P", "NB5426"})
Aadd(aRegQA6,{"02",  500001, 99999999, "Q", "NB5426"})
Aadd(aRegQA6,{"03",       2,        8, "B", "NB5426"})
Aadd(aRegQA6,{"03",       9,       15, "C", "NB5426"})
Aadd(aRegQA6,{"03",      16,       25, "D", "NB5426"})
Aadd(aRegQA6,{"03",      26,       50, "E", "NB5426"})
Aadd(aRegQA6,{"03",      51,       90, "F", "NB5426"})
Aadd(aRegQA6,{"03",      91,      150, "G", "NB5426"})
Aadd(aRegQA6,{"03",     151,      280, "H", "NB5426"})
Aadd(aRegQA6,{"03",     281,      500, "J", "NB5426"})
Aadd(aRegQA6,{"03",     501,     1200, "K", "NB5426"})
Aadd(aRegQA6,{"03",    1201,     3200, "L", "NB5426"})
Aadd(aRegQA6,{"03",    3201,    10000, "M", "NB5426"})
Aadd(aRegQA6,{"03",   10001,    35000, "N", "NB5426"})
Aadd(aRegQA6,{"03",   35001,   150000, "P", "NB5426"})
Aadd(aRegQA6,{"03",  150001,   500000, "Q", "NB5426"})
Aadd(aRegQA6,{"03",  500001, 99999999, "R", "NB5426"})
Aadd(aRegQA6,{"S1",       2,        8, "A", "NB5426"})
Aadd(aRegQA6,{"S1",       9,       15, "A", "NB5426"})
Aadd(aRegQA6,{"S1",      16,       25, "A", "NB5426"})
Aadd(aRegQA6,{"S1",      26,       50, "A", "NB5426"})
Aadd(aRegQA6,{"S1",      51,       90, "B", "NB5426"})
Aadd(aRegQA6,{"S1",      91,      150, "B", "NB5426"})
Aadd(aRegQA6,{"S1",     151,      280, "B", "NB5426"})
Aadd(aRegQA6,{"S1",     281,      500, "B", "NB5426"})
Aadd(aRegQA6,{"S1",     501,     1200, "C", "NB5426"})
Aadd(aRegQA6,{"S1",    1201,     3200, "C", "NB5426"})
Aadd(aRegQA6,{"S1",    3201,    10000, "C", "NB5426"})
Aadd(aRegQA6,{"S1",   10001,    35000, "C", "NB5426"})
Aadd(aRegQA6,{"S1",   35001,   150000, "D", "NB5426"})
Aadd(aRegQA6,{"S1",  150001,   500000, "D", "NB5426"})
Aadd(aRegQA6,{"S1",  500001, 99999999, "D", "NB5426"})
Aadd(aRegQA6,{"S2",       2,        8, "A", "NB5426"})
Aadd(aRegQA6,{"S2",       9,       15, "A", "NB5426"})
Aadd(aRegQA6,{"S2",      16,       25, "A", "NB5426"})
Aadd(aRegQA6,{"S2",      26,       50, "B", "NB5426"})
Aadd(aRegQA6,{"S2",      51,       90, "B", "NB5426"})
Aadd(aRegQA6,{"S2",      91,      150, "B", "NB5426"})
Aadd(aRegQA6,{"S2",     151,      280, "C", "NB5426"})
Aadd(aRegQA6,{"S2",     281,      500, "C", "NB5426"})
Aadd(aRegQA6,{"S2",     501,     1200, "C", "NB5426"})
Aadd(aRegQA6,{"S2",    1201,     3200, "D", "NB5426"})
Aadd(aRegQA6,{"S2",    3201,    10000, "D", "NB5426"})
Aadd(aRegQA6,{"S2",   10001,    35000, "D", "NB5426"})
Aadd(aRegQA6,{"S2",   35001,   150000, "E", "NB5426"})
Aadd(aRegQA6,{"S2",  150001,   500000, "E", "NB5426"})
Aadd(aRegQA6,{"S2",  500001, 99999999, "E", "NB5426"})
Aadd(aRegQA6,{"S3",       2,        8, "A", "NB5426"})
Aadd(aRegQA6,{"S3",       9,       15, "A", "NB5426"})
Aadd(aRegQA6,{"S3",      16,       25, "B", "NB5426"})
Aadd(aRegQA6,{"S3",      26,       50, "B", "NB5426"})
Aadd(aRegQA6,{"S3",      51,       90, "C", "NB5426"})
Aadd(aRegQA6,{"S3",      91,      150, "C", "NB5426"})
Aadd(aRegQA6,{"S3",     151,      280, "D", "NB5426"})
Aadd(aRegQA6,{"S3",     281,      500, "D", "NB5426"})
Aadd(aRegQA6,{"S3",     501,     1200, "E", "NB5426"})
Aadd(aRegQA6,{"S3",    1201,     3200, "E", "NB5426"})
Aadd(aRegQA6,{"S3",    3201,    10000, "F", "NB5426"})
Aadd(aRegQA6,{"S3",   10001,    35000, "F", "NB5426"})
Aadd(aRegQA6,{"S3",   35001,   150000, "G", "NB5426"})
Aadd(aRegQA6,{"S3",  150001,   500000, "G", "NB5426"})
Aadd(aRegQA6,{"S3",  500001, 99999999, "H", "NB5426"})
Aadd(aRegQA6,{"S4",       2,        8, "A", "NB5426"})
Aadd(aRegQA6,{"S4",       9,       15, "A", "NB5426"})
Aadd(aRegQA6,{"S4",      16,       25, "B", "NB5426"})
Aadd(aRegQA6,{"S4",      26,       50, "C", "NB5426"})
Aadd(aRegQA6,{"S4",      51,       90, "C", "NB5426"})
Aadd(aRegQA6,{"S4",      91,      150, "D", "NB5426"})
Aadd(aRegQA6,{"S4",     151,      280, "E", "NB5426"})
Aadd(aRegQA6,{"S4",     281,      500, "E", "NB5426"})
Aadd(aRegQA6,{"S4",     501,     1200, "F", "NB5426"})
Aadd(aRegQA6,{"S4",    1201,     3200, "G", "NB5426"})
Aadd(aRegQA6,{"S4",    3201,    10000, "G", "NB5426"})
Aadd(aRegQA6,{"S4",   10001,    35000, "H", "NB5426"})
Aadd(aRegQA6,{"S4",   35001,   150000, "J", "NB5426"})
Aadd(aRegQA6,{"S4",  150001,   500000, "J", "NB5426"})
Aadd(aRegQA6,{"S4",  500001, 99999999, "K", "NB5426"})

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza a tabela de Codigo de Amostras						 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("QA6")
dbSetOrder(1) //Nivel
dbGoTop()

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(LastRec())
Else	
	UpdSet01(LastRec())
EndIf
#IFDEF TOP
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QA6")+" "
	cQuery += " SET QA6_PLANO = 'QS9000'"
	cQuery += " WHERE  QA6_FILIAL  = '"+xFilial("QA6")+"'"
	cQuery += " AND QA6_NIVEL = 'QS'"
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"
                    
	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QA6"))

	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QA6")+" "
	cQuery += " SET QA6_PLANO = 'NB5426'"
	cQuery += " WHERE  QA6_FILIAL  = '"+xFilial("QA6")+"'"
	cQuery += " AND QA6_NIVEL LIKE '%01ﬂ02ﬂ03ﬂS1ﬂS2ﬂS3ﬂS4%'"
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"
                    
	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QA6"))
	 
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QA6")+" "
	cQuery += " SET QA6_PLANO = 'INTERN'"
	cQuery += " WHERE  QA6_FILIAL  = '"+xFilial("QA6")+"'"
	cQuery += " AND QA6_NIVEL NOT LIKE '%01ﬂ02ﬂ03ﬂS1ﬂS2ﬂS3ﬂS4%'"
	cQuery += " AND QA6_NIVEL <> 'QS'"
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"
                    
	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QA6"))
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0004) //"Compatibilizando os Codigos das Amostras"
	Else	
		UpdInc01(STR0004,.T.) //"Compatibilizando os Codigos das Amostras"
	EndIf

#ELSE
	dbSeek(xFilial("QA6"))
	While !Eof() .And. QA6_FILIAL == xFilial("QA6")
		If Empty(QA6_PLANO) 
			RecLock("QA6",.F.)
			If QA6_NIVEL == "QS" 
				QA6->QA6_PLANO := "QS9000" //Define os registros para QS-9000
			Else
				If QA6_NIVEL $ "01ﬂ02ﬂ03ﬂS1ﬂS2ﬂS3ﬂS4"
					QA6->QA6_PLANO := "NB5426" //Define os registros para a NBR5426
				Else                                                               
					QA6->QA6_PLANO := "INTERN" //Define os registros para Plano Interno
				EndIf
			EndIf
        	MsUnLock()
		EndIf
		dbSkip()   
	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0004) //"Compatibilizando os Codigos das Amostras"
		Else	
			UpdInc01(STR0004,.T.) //"Compatibilizando os Codigos das Amostras"
		EndIf
		
	EndDo
#ENDIF
  
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grava a Tabela de Codigos das Amostras utilizadas na NBR5429 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA6))
Else	
	UpdSet01(Len(aRegQA6))
EndIf	

For nReg := 1 To Len(aRegQA6)
	QA6->(dbSetorder(2))
	If !QA6->(dbSeek(xFilial("QA6")+aRegQA6[nReg,5]+aRegQA6[nReg,1]+Str(aRegQA6[nReg,3],8)))
		RecLock("QA6",.T.)
		QA6->QA6_FILIAL := xFilial("QA6")
	    QA6->QA6_NIVEL  := aRegQA6[nReg,1]
	    QA6->QA6_LOTINF := aRegQA6[nReg,2]
	    QA6->QA6_LOTSUP := aRegQA6[nReg,3]
	    QA6->QA6_CODAMO := aRegQA6[nReg,4]
	    QA6->QA6_PLANO  := aRegQA6[nReg,5]
		MsUnLock()                  
	EndIf
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0005) //"Atualizando os Codigos das Amostras"
	Else	
		UpdInc01(STR0005,.T.) //"Atualizando os Codigos das Amostras"
	EndIf
		
Next nReg

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif 

Return(NIL)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuQA7	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza a Tabela de Tamanhos das Amostras	 		  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuQA7()													  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function AtuQA7(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim)
Local aRegQA7 := {}
Local nReg    := 0
Local cQuery  := ""
Local nHd1, cMens

Private __cInterNet

Default lQIEMult :=.F.

If lQIEMult

	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIE")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Inicializando JOB ThreadQPR         ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Inicializando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")

Endif

Aadd(aRegQA7,{"0.025", "B", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "B", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "B", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "B", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "B", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "B", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "B", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "B", "0",  0.00,  5.60,   6, 0.00,  1.84,  13, " ", 0.00,  1.58,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "B", "0",  0.00,  8.00,   4, 0.00,  3.09,   9, " ", 0.00,  1.84,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "B", "0",  0.00, 18.86,   3, 0.00,  5.60,   6, " ", 0.00,  3.09,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "B", "0",  0.00, 30.97,   3, 0.00,  8.00,   4, " ", 0.00,  5.60,   6, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "B", "0",  0.00, 39.62,   3, 0.00, 18.86,   3, " ", 0.00,  8.00,   4, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "B", "0", 18.86, 41.43,   3, 0.00, 20.30,   6, " ", 0.00, 18.86,   3, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "B", "0", 30.97, 47.24,   3, 0.00, 33.33,   4, " ", 0.00, 20.30,   6, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "C", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "C", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "C", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "C", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "C", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "C", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "C", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "C", "0",  0.00,  5.60,   6, 0.00,  1.84,  13, " ", 0.00,  1.58,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "C", "0",  0.00,  8.00,   4, 0.00,  3.09,   9, " ", 0.00,  1.84,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "C", "0",  0.00, 18.86,   3, 0.00,  5.60,   6, " ", 0.00,  3.09,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "C", "0",  0.00, 30.97,   3, 0.00,  8.00,   4, " ", 0.00,  5.60,   6, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "C", "0",  0.00, 39.62,   3, 0.00, 18.86,   3, " ", 0.00,  8.00,   4, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "C", "0", 18.86, 41.43,   3, 0.00, 20.30,   6, " ", 0.00, 11.64,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "C", "0", 30.97, 47.24,   3, 0.00, 33.33,   4, " ", 0.00, 20.30,   6, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "D", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "D", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "D", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "D", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "D", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "D", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "D", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "D", "0",  0.00,  5.60,   6, 0.00,  1.84,  13, " ", 0.00,  1.58,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "D", "0",  0.00,  8.00,   4, 0.00,  3.09,   9, " ", 0.00,  1.84,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "D", "0",  0.00, 18.86,   3, 0.00,  5.60,   6, " ", 0.00,  3.09,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "D", "0",  0.00, 30.97,   3, 0.00,  8.00,   4, " ", 0.00,  5.60,   6, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "D", "0",  8.00, 33.33,   4, 0.00, 11.64,   9, " ", 0.00,  6.94,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "D", "0", 18.86, 41.43,   3, 0.00, 20.30,   6, " ", 0.00, 11.64,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "D", "0", 41.43, 47.24,   3, 0.00, 32.01,   6, " ", 0.00, 20.30,   6, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "E", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "E", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "E", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "E", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "E", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "E", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "E", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "E", "0",  0.00,  5.60,   6, 0.00,  1.84,  13, " ", 0.00,  1.58,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "E", "0",  0.00,  8.00,   4, 0.00,  3.09,   9, " ", 0.00,  1.84,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "E", "0",  0.00, 18.86,   3, 0.00,  5.60,   6, " ", 0.00,  3.09,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "E", "0",  5.60, 20.30,   6, 0.00,  6.94,  13, " ", 0.00,  4.48,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "E", "0",  8.00, 33.33,   4, 0.00, 11.64,   9, " ", 0.00,  6.94,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "E", "0", 33.33, 40.00,   4, 0.00, 20.22,   9, " ", 0.00, 11.64,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "E", "0", 33.33, 46.67,   4, 0.00, 28.52,   9, " ", 0.00, 20.22,   9, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "F", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "F", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "F", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "F", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "F", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "F", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "F", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "F", "0",  0.00,  5.60,   6, 0.00,  1.84,  13, " ", 0.00,  1.58,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "F", "0",  0.00,  8.00,   4, 0.00,  3.09,   9, " ", 0.00,  1.84,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "F", "0",  3.09, 11.64,   9, 0.00,  4.48,  18, " ", 0.00,  2.77,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "F", "0",  5.60, 20.30,   6, 0.00,  6.94,  13, " ", 0.00,  4.48,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "F", "0", 20.30, 32.01,   6, 0.00, 12.38,  13, " ", 0.00,  6.94,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "F", "0", 20.30, 34.75,   6, 0.00, 18.52,  13, " ", 0.00, 12.38,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "F", "0", 32.01, 42.68,   6, 0.00, 27.76,  13, " ", 0.00, 18.32,  13, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "G", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "G", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "G", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "G", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "G", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "G", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "G", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "G", "0",  0.00,  5.60,   6, 0.00,  1.84,  13, " ", 0.00,  1.58,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "G", "0",  1.84,  6.94,  13, 0.00,  2.77,  25, " ", 0.00,  1.68,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "G", "0",  3.09, 11.64,   9, 0.00,  4.48,  18, " ", 0.00,  2.77,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "G", "0", 11.64, 20.22,   9, 0.00,  8.26,  18, " ", 0.00,  4.48,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "G", "0", 11.64, 27.76,   9, 0.00, 11.80,  18, " ", 0.00,  8.26,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "G", "0", 20.22, 32.94,   9, 0.00, 18.32,  18, " ", 0.00, 11.80,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "G", "0", 27.76, 44.31,   9, 0.00, 24.10,  18, " ", 0.00, 17.67,  18, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "H", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "H", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "H", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "H", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "H", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "H", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "H", "0",  0.00,  3.09,   9, 0.00,  1.58,  18, " ", 0.00,  0.76,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "H", "0",  1.58,  4.48,  18, 0.00,  1.68,  40, " ", 0.00,  0.86,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "H", "0",  1.84,  6.94,  13, 0.00,  2.77,  25, " ", 0.00,  1.68,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "H", "0",  6.94, 12.38,  13, 0.00,  4.94,  25, " ", 0.00,  2.77,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "H", "0",  6.94, 18.32,  13, 0.00,  6.81,  25, " ", 0.00,  4.94,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "H", "0", 12.38, 23.00,  13, 0.00, 11.01,  25, " ", 0.00,  6.82,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "H", "0", 18.32, 28.52,  13, 0.00, 13.98,  25, " ", 0.00, 10.69,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "H", "0", 28.52, 34.82,  13, 0.00, 21.89,  25, " ", 0.00, 16.12,  25, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "J", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "J", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "J", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "J", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "J", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "J", "0",  0.00,  1.84,  13, 0.00,  0.69,  25, " ", 0.00,  0.54,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "J", "0",  0.76,  2.77,  25, 0.00,  0.76,  60, " ", 0.00,  0.57,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "J", "0",  1.58,  4.48,  18, 0.00,  1.68,  40, " ", 0.00,  0.86,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "J", "0",  4.48,  8.26,  18, 0.00,  2.82,  40, " ", 0.00,  1.68,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "J", "0",  4.48, 11.80,  18, 0.00,  4.49,  40, " ", 0.00,  2.82,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "J", "0",  8.26, 14.20,  18, 0.00,  6.81,  40, " ", 0.00,  4.29,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "J", "0", 11.80, 18.52,  18, 0.00,  8.92,  40, " ", 0.00,  6.81,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "J", "0", 18.52, 24.10,  18, 0.00, 13.77,  40, " ", 0.00, 10.50,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "J", "0", 24.10, 30.41,  18, 0.00, 18.70,  40, " ", 0.00, 15.63,  40, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "K", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "K", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "K", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "K", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "K", "0",  0.00,  1.58,  18, 0.00,  0.47,  40, " ", 0.00,  0.24,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "K", "0",  0.54,  1.68,  40, 0.00,  0.57,  95, " ", 0.00,  0.31, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "K", "0",  0.76,  2.77,  25, 0.00,  0.76,  60, " ", 0.00,  0.57,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "K", "0",  2.77,  4.94,  25, 0.00,  1.47,  95, " ", 0.00,  0.86,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "K", "0",  2.77,  6.82,  25, 0.00,  2.69,  60, " ", 0.00,  1.47,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "K", "0",  4.94,  9.00,  25, 0.00,  4.29,  60, " ", 0.00,  2.69,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "K", "0",  6.82, 11.01,  25, 0.00,  5.90,  60, " ", 0.00,  4.29,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "K", "0", 11.01, 13.98,  25, 0.00,  8.27,  60, " ", 0.00,  6.81,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "K", "0", 13.98, 19.02,  25, 0.00, 11.65,  60, " ", 0.00,  9.78,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "K", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "L", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "L", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "L", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "L", "0",  0.00,  0.76,  25, 0.00,  0.24,  60, " ", 0.00,  0.21,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "L", "0",  0.24,  0.86,  60, 0.00,  0.31, 120, " ", 0.00,  0.22, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "L", "0",  0.54,  1.68,  40, 0.00,  0.57,  95, " ", 0.00,  0.31, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "L", "0",  1.68,  2.82,  40, 0.00,  0.54,  95, " ", 0.00,  0.57,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "L", "0",  1.68,  4.49,  40, 0.00,  1.59,  95, " ", 0.00,  0.96,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "L", "0",  2.82,  5.56,  40, 0.00,  2.80,  95, " ", 0.00,  1.59,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "L", "0",  4.49,  6.81,  40, 0.00,  3.77,  95, " ", 0.00,  2.80,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "L", "0",  6.81,  8.92,  40, 0.00,  5.31,  95, " ", 0.00,  4.39,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "L", "0",  8.92, 11.85,  40, 0.00,  7.30,  95, " ", 0.00,  6.25,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "L", "0", 13.77, 15.63,  40, 0.00, 10.72,  95, " ", 0.00,  9.14,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "L", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "M", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "M", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "M", "0",  0.00,  0.54,  40, 0.00,  0.21,  95, " ", 0.00,  0.13, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "M", "0",  0.21,  0.57,  95, 0.00,  0.22, 150, " ", 0.00,  0.14, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "M", "0",  0.24,  0.86,  60, 0.00,  0.31, 120, " ", 0.00,  0.22, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "M", "0",  0.86,  1.47,  60, 0.00,  0.57, 120, " ", 0.00,  0.31, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "M", "0",  0.86,  2.69,  60, 0.00,  0.96, 120, " ", 0.00,  0.57, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "M", "0",  1.47,  3.58,  60, 0.00,  1.59, 120, " ", 0.00,  0.96, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "M", "0",  2.69,  4.29,  60, 0.00,  2.37, 120, " ", 0.00,  1.59, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "M", "0",  4.29,  5.90,  60, 0.00,  3.29, 120, " ", 0.00,  2.80, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "M", "0",  5.90,  7.66,  60, 0.00,  4.58, 120, " ", 0.00,  3.94, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "M", "0",  8.27,  9.78,  60, 0.00,  6.76, 120, " ", 0.00,  6.25, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "M", "0", 13.77, 15.63,  40, 0.00, 10.72,  95, " ", 0.00,  9.14,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "M", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "N", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "N", "0",  0.00,  0.24,  60, 0.00,  0.13, 120, " ", 0.00,  0.06, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "N", "0",  0.13,  0.31, 120, 0.00,  0.14, 200, " ", 0.00,  0.09, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "N", "0",  0.21,  0.57,  95, 0.00,  0.22, 150, " ", 0.00,  0.14, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "N", "0",  0.57,  0.96,  95, 0.00,  0.33, 150, " ", 0.00,  0.22, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "N", "0",  0.57,  1.59,  95, 0.00,  0.59, 150, " ", 0.00,  0.33, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "N", "0",  0.96,  2.26,  95, 0.00,  0.98, 150, " ", 0.00,  0.59, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "N", "0",  1.59,  2.80,  95, 0.00,  1.50, 150, " ", 0.00,  0.98, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "N", "0",  2.80,  3.77,  95, 0.00,  2.08, 150, " ", 0.00,  1.62, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "N", "0",  3.77,  4.78,  95, 0.00,  2.90, 150, " ", 0.00,  2.52, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "N", "0",  5.31,  6.25,  95, 0.00,  4.32, 150, " ", 0.00,  3.97, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "N", "0",  8.27,  9.78,  60, 0.00,  6.76, 120, " ", 0.00,  6.25, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "N", "0", 13.77, 15.63,  40, 0.00, 10.72,  95, " ", 0.00,  9.14,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "N", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "P", "0",  0.00,  0.21,  95, 0.00,  0.06, 150, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "P", "0",  0.06,  0.22, 150, 0.00,  0.09, 250, " ", 0.00,  0.05, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "P", "0",  0.13,  0.31, 120, 0.00,  0.14, 200, " ", 0.00,  0.09, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "P", "0",  0.31,  0.57, 120, 0.00,  0.22, 200, " ", 0.00,  0.14, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "P", "0",  0.31,  0.96, 120, 0.00,  0.33, 200, " ", 0.00,  0.22, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "P", "0",  0.57,  1.40, 120, 0.00,  0.59, 200, " ", 0.00,  0.33, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "P", "0",  0.96,  1.59, 120, 0.00,  0.93, 200, " ", 0.00,  0.59, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "P", "0",  1.59,  2.37, 120, 0.00,  1.28, 200, " ", 0.00,  0.98, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "P", "0",  2.37,  3.00, 120, 0.00,  1.79, 200, " ", 0.00,  1.54, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "P", "0",  3.29,  3.94, 120, 0.00,  2.70, 200, " ", 0.00,  2.52, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "P", "0",  5.31,  6.25,  95, 0.00,  4.32, 150, " ", 0.00,  3.97, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "P", "0",  8.27,  9.78,  60, 0.00,  6.76, 120, " ", 0.00,  6.25, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "P", "0", 13.77, 15.63,  40, 0.00, 10.72,  95, " ", 0.00,  9.14,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "P", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "Q", "0",  0.03,  0.14, 200, 0.00,  0.05, 300, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "Q", "0",  0.06,  0.22, 150, 0.00,  0.09, 250, " ", 0.00,  0.05, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "Q", "0",  0.22,  0.33, 150, 0.00,  0.14, 250, " ", 0.00,  0.09, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "Q", "0",  0.22,  0.59, 150, 0.00,  0.22, 250, " ", 0.00,  0.14, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "Q", "0",  0.33,  0.91, 150, 0.00,  0.33, 250, " ", 0.00,  0.22, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "Q", "0",  0.59,  0.98, 150, 0.00,  0.59, 250, " ", 0.00,  0.33, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "Q", "0",  0.98,  1.50, 150, 0.00,  0.81, 250, " ", 0.00,  0.59, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "Q", "0",  1.50,  1.88, 150, 0.00,  1.12, 250, " ", 0.00,  0.98, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "Q", "0",  2.08,  2.52, 150, 0.00,  1.70, 250, " ", 0.00,  1.54, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "Q", "0",  3.29,  3.94, 120, 0.00,  2.70, 200, " ", 0.00,  2.52, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "Q", "0",  5.31,  6.25,  95, 0.00,  4.32, 150, " ", 0.00,  3.97, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "Q", "0",  8.27,  9.78,  60, 0.00,  6.76, 120, " ", 0.00,  6.25, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "Q", "0", 13.77, 15.63,  40, 0.00, 10.72,  95, " ", 0.00,  9.14,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "Q", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.025", "R", "0",  0.03,  0.14, 200, 0.00,  0.05, 300, " ", 0.00,  0.03, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.040", "R", "0",  0.14,  0.22, 200, 0.00,  0.09, 300, " ", 0.00,  0.05, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.065", "R", "0",  0.14,  0.33, 200, 0.00,  0.14, 300, " ", 0.00,  0.09, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.10 ", "R", "0",  0.22,  0.51, 200, 0.00,  0.22, 300, " ", 0.00,  0.14, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.15 ", "R", "0",  0.33,  0.59, 200, 0.00,  0.33, 300, " ", 0.00,  0.22, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.25 ", "R", "0",  0.59,  0.93, 200, 0.00,  0.51, 300, " ", 0.00,  0.33, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.40 ", "R", "0",  0.93,  1.19, 200, 0.00,  0.68, 300, " ", 0.00,  0.59, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"0.65 ", "R", "0",  1.28,  1.54, 200, 0.00,  1.04, 300, " ", 0.00,  0.93, 300, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.0  ", "R", "0",  2.08,  2.52, 150, 0.00,  1.70, 250, " ", 0.00,  1.54, 250, " ", 0, "NB5429"})
Aadd(aRegQA7,{"1.5  ", "R", "0",  3.29,  3.94, 120, 0.00,  2.70, 200, " ", 0.00,  2.52, 200, " ", 0, "NB5429"})
Aadd(aRegQA7,{"2.5  ", "R", "0",  5.31,  6.25,  95, 0.00,  4.32, 150, " ", 0.00,  3.97, 150, " ", 0, "NB5429"})
Aadd(aRegQA7,{"4.0  ", "R", "0",  8.27,  9.78,  60, 0.00,  6.76, 120, " ", 0.00,  6.25, 120, " ", 0, "NB5429"})
Aadd(aRegQA7,{"6.5  ", "R", "0", 13.77, 15.63,  40, 0.00, 10.72,  95, " ", 0.00,  9.14,  95, " ", 0, "NB5429"})
Aadd(aRegQA7,{"10.0 ", "R", "0", 21.89, 23.29,  25, 0.00, 17.38,  60, " ", 0.00, 14.91,  60, " ", 0, "NB5429"})

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza a tabela dos tamanhos das Amostras				     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("QA7")
dbSetOrder(2) //CodAmo+NQA
dbGoTop()               
     
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(LastRec())
Else	
	UpdSet01(LastRec())
EndIf


#IFDEF TOP
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QA7")+" "
	cQuery += " SET QA7_QS_AMO = 0"
	cQuery += " WHERE  QA7_FILIAL  = '"+xFilial("QA7")+"'"
	cQuery += " AND QA7_PLANO = ''"
	cQuery += " AND QA7_QS_AMO > 0 "
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"

	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QA7"))
	
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QA7")+" "
	cQuery += " SET QA7_PLANO = 'INTERN'"
	cQuery += " WHERE  QA7_FILIAL  = '"+xFilial("QA7")+"'"
	cQuery += " AND QA7_PLANO = ''"
	cQuery += " AND QA7_NQA LIKE '%ESP%' "
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif 
	cQuery += " AND D_E_L_E_T_ <> '*'"
	
	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QA7"))

	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QA7")+" "
	cQuery += " SET QA7_PLANO = 'NB5426'"
	cQuery += " WHERE  QA7_FILIAL  = '"+xFilial("QA7")+"'"
	cQuery += " AND QA7_PLANO = ''"
	cQuery += " AND QA7_NQA NOT LIKE '%ESP%' "
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif 
	cQuery += " AND D_E_L_E_T_ <> '*'"
	
	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QA7"))     
   
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0006) //"Compatibilizando os Tamanhos das Amostras"
	Else	
		UpdInc01(STR0006,.T.) //"Compatibilizando os Tamanhos das Amostras"
	EndIf
	
#ELSE

	DbSeek(xFilial("QA7"))	
	While !Eof() .And. QA7_FILIAL == xFilial("QA7")
		If Empty(QA7_PLANO) 
		//Zera a Amostragem da QS-9000
			If QA7_QS_AMO > 0
				RecLock("QA7",.F.)
				QA7->QA7_QS_AMO := 0 
				MsUnLock()
			EndIf
			//Verifica o tipo do Plano de Amostragem
			RecLock("QA7",.F.)
			If SubStr(QA7_NQA,1,3) == "ESP"
				QA7->QA7_PLANO := "INTERN"		
			Else
				QA7->QA7_PLANO := "NB5426"	
	    	EndIf
	    	MsUnLock()
		EndIf
		dbSkip()
	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0006) //"Compatibilizando os Tamanhos das Amostras"
		Else	
			UpdInc01(STR0006,.T.) //"Compatibilizando os Tamanhos das Amostras"
		EndIf	
	EndDo
    
#ENDIF
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grava a Tabela de Tamanhos das Amostras utilizadas na NBR5429≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA7))
Else	
	UpdSet01(Len(aRegQA7))
EndIf

For nReg := 1 To Len(aRegQA7)
	QA7->(dbSetOrder(3))
	If !QA7->(dbSeek(xFilial("QA7")+aRegQA7[nReg,16]+aRegQA7[nReg,1]+aRegQA7[nReg,2]+aRegQA7[nReg,3]))
		RecLock("QA7",.T.)
		QA7->QA7_FILIAL := xFilial("QA7")
	    QA7->QA7_NQA    := aRegQA7[nReg,1]
		QA7->QA7_CODAMO := aRegQA7[nReg,2]
		QA7->QA7_SEQUE  := aRegQA7[nReg,3]
		QA7->QA7_AT_ACE := aRegQA7[nReg,4]
		QA7->QA7_AT_REJ := aRegQA7[nReg,5]
		QA7->QA7_AT_AMO := aRegQA7[nReg,6]
		QA7->QA7_NO_ACE := aRegQA7[nReg,7]
		QA7->QA7_NO_REJ := aRegQA7[nReg,8]
		QA7->QA7_NO_AMO := aRegQA7[nReg,9]
		QA7->QA7_NO_FOR := aRegQA7[nReg,10]
		QA7->QA7_SE_ACE := aRegQA7[nReg,11]
		QA7->QA7_SE_REJ := aRegQA7[nReg,12]
		QA7->QA7_SE_AMO := aRegQA7[nReg,13]
		QA7->QA7_SE_FOR := aRegQA7[nReg,14]
		QA7->QA7_QS_AMO := aRegQA7[nReg,15]
		QA7->QA7_PLANO  := aRegQA7[nReg,16]
		MsUnLock()
	Else
	 	RecLock("QA7",.F.)
		QA7->QA7_FILIAL := xFilial("QA7")
	    QA7->QA7_NQA    := aRegQA7[nReg,1]
		QA7->QA7_CODAMO := aRegQA7[nReg,2]
		QA7->QA7_SEQUE  := aRegQA7[nReg,3]
		QA7->QA7_AT_ACE := aRegQA7[nReg,4]
		QA7->QA7_AT_REJ := aRegQA7[nReg,5]
		QA7->QA7_AT_AMO := aRegQA7[nReg,6]
		QA7->QA7_NO_ACE := aRegQA7[nReg,7]
		QA7->QA7_NO_REJ := aRegQA7[nReg,8]
		QA7->QA7_NO_AMO := aRegQA7[nReg,9]
		QA7->QA7_NO_FOR := aRegQA7[nReg,10]
		QA7->QA7_SE_ACE := aRegQA7[nReg,11]
		QA7->QA7_SE_REJ := aRegQA7[nReg,12]
		QA7->QA7_SE_AMO := aRegQA7[nReg,13]
		QA7->QA7_SE_FOR := aRegQA7[nReg,14]
		QA7->QA7_QS_AMO := aRegQA7[nReg,15]
		QA7->QA7_PLANO  := aRegQA7[nReg,16]
		MsUnLock()	
	EndIf
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0007) //"Atualizando os Tamanhos das Amostras"
	Else	
		UpdInc01(STR0007,.T.) //"Atualizando os Tamanhos das Amostras"
	EndIf
		
Next nReg  

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return(NIL)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuEPD_1	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza Tabela para estimacao de porcentagem defeituo≥±±
±±≥			 ≥ sa do Lote 												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuEPD_1()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuEPD_1()
Local aRegQA1 := {}
Aadd(aRegQA1,{"NB5429", "   3", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "   3", " 0,10", 47.24, 46.02})
Aadd(aRegQA1,{"NB5429", "   3", " 0,20", 44.46, 42.07})
Aadd(aRegQA1,{"NB5429", "   3", " 0,30", 41.43, 38.21})
Aadd(aRegQA1,{"NB5429", "   3", " 0,31", 41.35, 37.83})
Aadd(aRegQA1,{"NB5429", "   3", " 0,32", 41.06, 37.45})
Aadd(aRegQA1,{"NB5429", "   3", " 0,33", 40.77, 37.07})
Aadd(aRegQA1,{"NB5429", "   3", " 0,34", 40.49, 36.69})
Aadd(aRegQA1,{"NB5429", "   3", " 0,35", 40.20, 36.32})
Aadd(aRegQA1,{"NB5429", "   3", " 0,36", 39.91, 35.94})
Aadd(aRegQA1,{"NB5429", "   3", " 0,37", 39.62, 35.57})
Aadd(aRegQA1,{"NB5429", "   3", " 0,38", 39.33, 35.20})
Aadd(aRegQA1,{"NB5429", "   3", " 0,39", 39.03, 34.83})
Aadd(aRegQA1,{"NB5429", "   3", " 0,40", 38.74, 34.46})
Aadd(aRegQA1,{"NB5429", "   3", " 0,41", 38.45, 34.09})
Aadd(aRegQA1,{"NB5429", "   3", " 0,42", 38.15, 33.72})
Aadd(aRegQA1,{"NB5429", "   3", " 0,43", 37.85, 33.36})
Aadd(aRegQA1,{"NB5429", "   3", " 0,44", 37.56, 33.00})
Aadd(aRegQA1,{"NB5429", "   3", " 0,45", 37.24, 32.64})
Aadd(aRegQA1,{"NB5429", "   3", " 0,46", 36.96, 32.28})
Aadd(aRegQA1,{"NB5429", "   3", " 0,47", 36.66, 31.92})
Aadd(aRegQA1,{"NB5429", "   3", " 0,48", 36.35, 31.56})
Aadd(aRegQA1,{"NB5429", "   3", " 0,49", 36.05, 31.21})
Aadd(aRegQA1,{"NB5429", "   3", " 0,50", 35.75, 30.85})
Aadd(aRegQA1,{"NB5429", "   3", " 0,51", 35.44, 30.50})
Aadd(aRegQA1,{"NB5429", "   3", " 0,52", 35.13, 30.15})
Aadd(aRegQA1,{"NB5429", "   3", " 0,53", 34.82, 29.81})
Aadd(aRegQA1,{"NB5429", "   3", " 0,54", 34.31, 29.46})
Aadd(aRegQA1,{"NB5429", "   3", " 0,55", 34.20, 29.12})
Aadd(aRegQA1,{"NB5429", "   3", " 0,56", 33.84, 28.77})
Aadd(aRegQA1,{"NB5429", "   3", " 0,57", 33.57, 28.43})
Aadd(aRegQA1,{"NB5429", "   3", " 0,58", 33.25, 28.10})
Aadd(aRegQA1,{"NB5429", "   3", " 0,59", 32.90, 27.76})
Aadd(aRegQA1,{"NB5429", "   3", " 0,60", 32.61, 27.43})
Aadd(aRegQA1,{"NB5429", "   3", " 0,61", 32.28, 27.09})
Aadd(aRegQA1,{"NB5429", "   3", " 0,62", 31.96, 26.76})
Aadd(aRegQA1,{"NB5429", "   3", " 0,63", 31.63, 26.43})
Aadd(aRegQA1,{"NB5429", "   3", " 0,64", 31.30, 26.11})
Aadd(aRegQA1,{"NB5429", "   3", " 0,65", 30.97, 25.78})
Aadd(aRegQA1,{"NB5429", "   3", " 0,66", 30.63, 25.46})
Aadd(aRegQA1,{"NB5429", "   3", " 0,67", 30.30, 25.14})
Aadd(aRegQA1,{"NB5429", "   3", " 0,68", 29.96, 24.83})
Aadd(aRegQA1,{"NB5429", "   3", " 0,69", 29.63, 24.51})
Aadd(aRegQA1,{"NB5429", "   3", " 0,70", 29.27, 24.20})
Aadd(aRegQA1,{"NB5429", "   3", " 0,71", 28.92, 23.89})
Aadd(aRegQA1,{"NB5429", "   3", " 0,72", 28.57, 23.58})
Aadd(aRegQA1,{"NB5429", "   3", " 0,73", 28.22, 23.27})
Aadd(aRegQA1,{"NB5429", "   3", " 0,74", 27.86, 22.96})
Aadd(aRegQA1,{"NB5429", "   3", " 0,75", 27.50, 22.65})
Aadd(aRegQA1,{"NB5429", "   3", " 0,76", 27.13, 22.36})
Aadd(aRegQA1,{"NB5429", "   3", " 0,77", 26.71, 22.06})
Aadd(aRegQA1,{"NB5429", "   3", " 0,78", 26.39, 22.77})
Aadd(aRegQA1,{"NB5429", "   3", " 0,79", 26.02, 21.48})
Aadd(aRegQA1,{"NB5429", "   3", " 0,80", 25.64, 21.19})
Aadd(aRegQA1,{"NB5429", "   3", " 0,81", 25.85, 20.90})
Aadd(aRegQA1,{"NB5429", "   3", " 0,82", 24.86, 20.61})
Aadd(aRegQA1,{"NB5429", "   3", " 0,83", 24.47, 20.33})
Aadd(aRegQA1,{"NB5429", "   3", " 0,84", 24.07, 20.05})
Aadd(aRegQA1,{"NB5429", "   3", " 0,85", 23.67, 19.77})
Aadd(aRegQA1,{"NB5429", "   3", " 0,86", 23.26, 17.49})
Aadd(aRegQA1,{"NB5429", "   3", " 0,87", 22.84, 19.21})
Aadd(aRegQA1,{"NB5429", "   3", " 0,88", 22.42, 18.94})
Aadd(aRegQA1,{"NB5429", "   3", " 0,89", 21.99, 18.67})
Aadd(aRegQA1,{"NB5429", "   3", " 0,90", 21.55, 18.41})
Aadd(aRegQA1,{"NB5429", "   3", " 0,91", 21.11, 18.14})
Aadd(aRegQA1,{"NB5429", "   3", " 0,92", 20.65, 17.88})
Aadd(aRegQA1,{"NB5429", "   3", " 0,93", 20.20, 17.62})
Aadd(aRegQA1,{"NB5429", "   3", " 0,94", 19.74, 17.36})
Aadd(aRegQA1,{"NB5429", "   3", " 0,95", 19.25, 17.11})
Aadd(aRegQA1,{"NB5429", "   3", " 0,96", 18.76, 16.85})
Aadd(aRegQA1,{"NB5429", "   3", " 0,97", 18.25, 16.60})
Aadd(aRegQA1,{"NB5429", "   3", " 0,98", 17.74, 16.30})
Aadd(aRegQA1,{"NB5429", "   3", " 0,99", 17.21, 16.10})
Aadd(aRegQA1,{"NB5429", "   3", " 1,00", 16.67, 15.81})
Aadd(aRegQA1,{"NB5429", "   3", " 1,01", 16.11, 15.62})
Aadd(aRegQA1,{"NB5429", "   3", " 1,02", 15.53, 15.38})
Aadd(aRegQA1,{"NB5429", "   3", " 1,03", 14.93, 15.15})
Aadd(aRegQA1,{"NB5429", "   3", " 1,04", 14.31, 14.92})
Aadd(aRegQA1,{"NB5429", "   3", " 1,05", 13.66, 14.69})
Aadd(aRegQA1,{"NB5429", "   3", " 1,06", 12.98, 14.46})
Aadd(aRegQA1,{"NB5429", "   3", " 1,07", 12.27, 14.23})
Aadd(aRegQA1,{"NB5429", "   3", " 1,08", 11.51, 14.01})
Aadd(aRegQA1,{"NB5429", "   3", " 1,09", 10.71, 13.79})
Aadd(aRegQA1,{"NB5429", "   3", " 1,10",  9.84, 13.57})
Aadd(aRegQA1,{"NB5429", "   3", " 1,11",  8.69, 13.35})
Aadd(aRegQA1,{"NB5429", "   3", " 1,12",  7.82, 13.14})
Aadd(aRegQA1,{"NB5429", "   3", " 1,13",  6.60, 12.92})
Aadd(aRegQA1,{"NB5429", "   3", " 1,14",  5.08, 12.71})
Aadd(aRegQA1,{"NB5429", "   3", " 1,15",  0.29, 12.51})
Aadd(aRegQA1,{"NB5429", "   3", " 1,16",  0.00, 12.30})
Aadd(aRegQA1,{"NB5429", "   3", " 1,17",  0.00, 12.10})
Aadd(aRegQA1,{"NB5429", "   3", " 1,18",  0.00, 11.90})
Aadd(aRegQA1,{"NB5429", "   3", " 1,19",  0.00, 11.70})
Aadd(aRegQA1,{"NB5429", "   3", " 1,20",  0.00, 11.51})
Aadd(aRegQA1,{"NB5429", "   3", " 1,21",  0.00, 11.31})
Aadd(aRegQA1,{"NB5429", "   3", " 1,22",  0.00, 11.12})
Aadd(aRegQA1,{"NB5429", "   3", " 1,23",  0.00, 10.93})
Aadd(aRegQA1,{"NB5429", "   3", " 1,24",  0.00, 10.75})
Aadd(aRegQA1,{"NB5429", "   3", " 1,25",  0.00, 10.56})
Aadd(aRegQA1,{"NB5429", "   3", " 1,26",  0.00, 10.38})
Aadd(aRegQA1,{"NB5429", "   3", " 1,27",  0.00, 10.20})
Aadd(aRegQA1,{"NB5429", "   3", " 1,28",  0.00, 10.03})
Aadd(aRegQA1,{"NB5429", "   3", " 1,29",  0.00,  9.85})
Aadd(aRegQA1,{"NB5429", "   3", " 1,30",  0.00,  9.68})
Aadd(aRegQA1,{"NB5429", "   3", " 1,31",  0.00,  9.51})
Aadd(aRegQA1,{"NB5429", "   3", " 1,32",  0.00,  9.34})
Aadd(aRegQA1,{"NB5429", "   3", " 1,33",  0.00,  9.18})
Aadd(aRegQA1,{"NB5429", "   3", " 1,34",  0.00,  9.01})
Aadd(aRegQA1,{"NB5429", "   3", " 1,35",  0.00,  8.85})
Aadd(aRegQA1,{"NB5429", "   3", " 1,36",  0.00,  8.69})
Aadd(aRegQA1,{"NB5429", "   3", " 1,37",  0.00,  8.53})
Aadd(aRegQA1,{"NB5429", "   3", " 1,38",  0.00,  8.38})
Aadd(aRegQA1,{"NB5429", "   3", " 1,39",  0.00,  8.23})
Aadd(aRegQA1,{"NB5429", "   3", " 1,40",  0.00,  8.08})
Aadd(aRegQA1,{"NB5429", "   3", " 1,41",  0.00,  7.93})
Aadd(aRegQA1,{"NB5429", "   3", " 1,42",  0.00,  7.78})
Aadd(aRegQA1,{"NB5429", "   3", " 1,43",  0.00,  7.64})
Aadd(aRegQA1,{"NB5429", "   3", " 1,44",  0.00,  7.49})
Aadd(aRegQA1,{"NB5429", "   3", " 1,45",  0.00,  7.35})
Aadd(aRegQA1,{"NB5429", "   3", " 1,46",  0.00,  7.21})
Aadd(aRegQA1,{"NB5429", "   3", " 1,47",  0.00,  7.08})
Aadd(aRegQA1,{"NB5429", "   3", " 1,48",  0.00,  6.94})
Aadd(aRegQA1,{"NB5429", "   3", " 1,49",  0.00,  6.81})
Aadd(aRegQA1,{"NB5429", "   3", " 1,50",  0.00,  6.68})
Aadd(aRegQA1,{"NB5429", "   3", " 1,51",  0.00,  6.55})
Aadd(aRegQA1,{"NB5429", "   3", " 1,52",  0.00,  6.43})
Aadd(aRegQA1,{"NB5429", "   3", " 1,53",  0.00,  6.30})
Aadd(aRegQA1,{"NB5429", "   3", " 1,54",  0.00,  6.18})
Aadd(aRegQA1,{"NB5429", "   3", " 1,55",  0.00,  6.06})
Aadd(aRegQA1,{"NB5429", "   3", " 1,56",  0.00,  5.94})
Aadd(aRegQA1,{"NB5429", "   3", " 1,57",  0.00,  5.82})
Aadd(aRegQA1,{"NB5429", "   3", " 1,58",  0.00,  5.71})
Aadd(aRegQA1,{"NB5429", "   3", " 1,59",  0.00,  5.59})
Aadd(aRegQA1,{"NB5429", "   3", " 1,60",  0.00,  5.48})
Aadd(aRegQA1,{"NB5429", "   3", " 1,61",  0.00,  5.37})
Aadd(aRegQA1,{"NB5429", "   3", " 1,62",  0.00,  5.26})
Aadd(aRegQA1,{"NB5429", "   3", " 1,63",  0.00,  5.16})
Aadd(aRegQA1,{"NB5429", "   3", " 1,64",  0.00,  5.05})
Aadd(aRegQA1,{"NB5429", "   3", " 1,65",  0.00,  4.95})
Aadd(aRegQA1,{"NB5429", "   3", " 1,66",  0.00,  4.85})
Aadd(aRegQA1,{"NB5429", "   3", " 1,67",  0.00,  4.75})
Aadd(aRegQA1,{"NB5429", "   3", " 1,68",  0.00,  4.65})
Aadd(aRegQA1,{"NB5429", "   3", " 1,69",  0.00,  4.55})
Aadd(aRegQA1,{"NB5429", "   3", " 1,70",  0.00,  4.46})
Aadd(aRegQA1,{"NB5429", "   3", " 1,71",  0.00,  4.36})
Aadd(aRegQA1,{"NB5429", "   3", " 1,72",  0.00,  4.27})
Aadd(aRegQA1,{"NB5429", "   3", " 1,73",  0.00,  4.18})
Aadd(aRegQA1,{"NB5429", "   3", " 1,74",  0.00,  4.09})
Aadd(aRegQA1,{"NB5429", "   3", " 1,75",  0.00,  4.01})
Aadd(aRegQA1,{"NB5429", "   3", " 1,76",  0.00,  3.98})
Aadd(aRegQA1,{"NB5429", "   3", " 1,77",  0.00,  3.84})
Aadd(aRegQA1,{"NB5429", "   3", " 1,78",  0.00,  3.75})
Aadd(aRegQA1,{"NB5429", "   3", " 1,79",  0.00,  3.67})
Aadd(aRegQA1,{"NB5429", "   3", " 1,80",  0.00,  3.59})
Aadd(aRegQA1,{"NB5429", "   3", " 1,81",  0.00,  3.51})
Aadd(aRegQA1,{"NB5429", "   3", " 1,82",  0.00,  3.44})
Aadd(aRegQA1,{"NB5429", "   3", " 1,83",  0.00,  3.36})
Aadd(aRegQA1,{"NB5429", "   3", " 1,84",  0.00,  3.29})
Aadd(aRegQA1,{"NB5429", "   3", " 1,85",  0.00,  3.22})
Aadd(aRegQA1,{"NB5429", "   3", " 1,86",  0.00,  3.14})
Aadd(aRegQA1,{"NB5429", "   3", " 1,87",  0.00,  3.07})
Aadd(aRegQA1,{"NB5429", "   3", " 1,88",  0.00,  3.01})
Aadd(aRegQA1,{"NB5429", "   3", " 1,89",  0.00,  2.94})
Aadd(aRegQA1,{"NB5429", "   3", " 1,90",  0.00,  2.87})
Aadd(aRegQA1,{"NB5429", "   3", " 1,91",  0.00,  2.81})
Aadd(aRegQA1,{"NB5429", "   3", " 1,92",  0.00,  2.74})
Aadd(aRegQA1,{"NB5429", "   3", " 1,93",  0.00,  2.68})
Aadd(aRegQA1,{"NB5429", "   3", " 1,94",  0.00,  2.62})
Aadd(aRegQA1,{"NB5429", "   3", " 1,95",  0.00,  2.56})
Aadd(aRegQA1,{"NB5429", "   3", " 1,96",  0.00,  2.50})
Aadd(aRegQA1,{"NB5429", "   3", " 1,97",  0.00,  2.44})
Aadd(aRegQA1,{"NB5429", "   3", " 1,98",  0.00,  2.39})
Aadd(aRegQA1,{"NB5429", "   3", " 1,99",  0.00,  2.33})
Aadd(aRegQA1,{"NB5429", "   3", " 2,00",  0.00,  2.27})
Aadd(aRegQA1,{"NB5429", "   3", " 2,01",  0.00,  2.22})
Aadd(aRegQA1,{"NB5429", "   3", " 2,02",  0.00,  2.17})
Aadd(aRegQA1,{"NB5429", "   3", " 2,03",  0.00,  2.12})
Aadd(aRegQA1,{"NB5429", "   3", " 2,04",  0.00,  2.07})
Aadd(aRegQA1,{"NB5429", "   3", " 2,05",  0.00,  2.02})
Aadd(aRegQA1,{"NB5429", "   3", " 2,06",  0.00,  1.97})
Aadd(aRegQA1,{"NB5429", "   3", " 2,07",  0.00,  1.92})
Aadd(aRegQA1,{"NB5429", "   3", " 2,08",  0.00,  1.88})
Aadd(aRegQA1,{"NB5429", "   3", " 2,09",  0.00,  1.83})
Aadd(aRegQA1,{"NB5429", "   3", " 2,10",  0.00,  1.79})
Aadd(aRegQA1,{"NB5429", "   3", " 2,11",  0.00,  1.74})
Aadd(aRegQA1,{"NB5429", "   3", " 2,12",  0.00,  1.70})
Aadd(aRegQA1,{"NB5429", "   3", " 2,13",  0.00,  1.66})
Aadd(aRegQA1,{"NB5429", "   3", " 2,14",  0.00,  1.62})
Aadd(aRegQA1,{"NB5429", "   3", " 2,15",  0.00,  1.58})
Aadd(aRegQA1,{"NB5429", "   3", " 2,16",  0.00,  1.54})
Aadd(aRegQA1,{"NB5429", "   3", " 2,17",  0.00,  1.50})
Aadd(aRegQA1,{"NB5429", "   3", " 2,18",  0.00,  1.46})
Aadd(aRegQA1,{"NB5429", "   3", " 2,19",  0.00,  1.43})
Aadd(aRegQA1,{"NB5429", "   3", " 2,20",  0.00,  1.39})
Aadd(aRegQA1,{"NB5429", "   3", " 2,21",  0.00,  1.36})
Aadd(aRegQA1,{"NB5429", "   3", " 2,22",  0.00,  1.32})
Aadd(aRegQA1,{"NB5429", "   3", " 2,23",  0.00,  1.29})
Aadd(aRegQA1,{"NB5429", "   3", " 2,24",  0.00,  1.25})
Aadd(aRegQA1,{"NB5429", "   3", " 2,25",  0.00,  1.22})
Aadd(aRegQA1,{"NB5429", "   3", " 2,26",  0.00,  1.19})
Aadd(aRegQA1,{"NB5429", "   3", " 2,27",  0.00,  1.16})
Aadd(aRegQA1,{"NB5429", "   3", " 2,28",  0.00,  1.13})
Aadd(aRegQA1,{"NB5429", "   3", " 2,29",  0.00,  1.10})
Aadd(aRegQA1,{"NB5429", "   3", " 2,30",  0.00,  1.07})
Aadd(aRegQA1,{"NB5429", "   3", " 2,31",  0.00,  1.04})
Aadd(aRegQA1,{"NB5429", "   3", " 2,32",  0.00,  1.02})
Aadd(aRegQA1,{"NB5429", "   3", " 2,33",  0.00,  0.99})
Aadd(aRegQA1,{"NB5429", "   3", " 2,34",  0.00,  0.96})
Aadd(aRegQA1,{"NB5429", "   3", " 2,35",  0.00,  0.94})
Aadd(aRegQA1,{"NB5429", "   3", " 2,36",  0.00,  0.91})
Aadd(aRegQA1,{"NB5429", "   3", " 2,37",  0.00,  0.89})
Aadd(aRegQA1,{"NB5429", "   3", " 2,38",  0.00,  0.87})
Aadd(aRegQA1,{"NB5429", "   3", " 2,39",  0.00,  0.84})
Aadd(aRegQA1,{"NB5429", "   3", " 2,40",  0.00,  0.82})
Aadd(aRegQA1,{"NB5429", "   3", " 2,41",  0.00,  0.80})
Aadd(aRegQA1,{"NB5429", "   3", " 2,42",  0.00,  0.78})
Aadd(aRegQA1,{"NB5429", "   3", " 2,43",  0.00,  0.75})
Aadd(aRegQA1,{"NB5429", "   3", " 2,44",  0.00,  0.73})
Aadd(aRegQA1,{"NB5429", "   3", " 2,45",  0.00,  0.71})
Aadd(aRegQA1,{"NB5429", "   3", " 2,46",  0.00,  0.69})
Aadd(aRegQA1,{"NB5429", "   3", " 2,47",  0.00,  0.68})
Aadd(aRegQA1,{"NB5429", "   3", " 2,48",  0.00,  0.66})
Aadd(aRegQA1,{"NB5429", "   3", " 2,49",  0.00,  0.64})
Aadd(aRegQA1,{"NB5429", "   3", " 2,50",  0.00,  0.62})
Aadd(aRegQA1,{"NB5429", "   3", " 2,51",  0.00,  0.60})
Aadd(aRegQA1,{"NB5429", "   3", " 2,52",  0.00,  0.59})
Aadd(aRegQA1,{"NB5429", "   3", " 2,53",  0.00,  0.57})
Aadd(aRegQA1,{"NB5429", "   3", " 2,54",  0.00,  0.55})
Aadd(aRegQA1,{"NB5429", "   3", " 2,55",  0.00,  0.54})
Aadd(aRegQA1,{"NB5429", "   3", " 2,56",  0.00,  0.52})
Aadd(aRegQA1,{"NB5429", "   3", " 2,57",  0.00,  0.51})
Aadd(aRegQA1,{"NB5429", "   3", " 2,58",  0.00,  0.49})
Aadd(aRegQA1,{"NB5429", "   3", " 2,59",  0.00,  0.48})
Aadd(aRegQA1,{"NB5429", "   3", " 2,60",  0.00,  0.47})
Aadd(aRegQA1,{"NB5429", "   3", " 2,61",  0.00,  0.45})
Aadd(aRegQA1,{"NB5429", "   3", " 2,62",  0.00,  0.44})
Aadd(aRegQA1,{"NB5429", "   3", " 2,63",  0.00,  0.43})
Aadd(aRegQA1,{"NB5429", "   3", " 2,64",  0.00,  0.41})
Aadd(aRegQA1,{"NB5429", "   3", " 2,65",  0.00,  0.40})
Aadd(aRegQA1,{"NB5429", "   3", " 2,66",  0.00,  0.39})
Aadd(aRegQA1,{"NB5429", "   3", " 2,67",  0.00,  0.38})
Aadd(aRegQA1,{"NB5429", "   3", " 2,68",  0.00,  0.37})
Aadd(aRegQA1,{"NB5429", "   3", " 2,69",  0.00,  0.36})
Aadd(aRegQA1,{"NB5429", "   3", " 2,70",  0.00,  0.35})
Aadd(aRegQA1,{"NB5429", "   3", " 2,71",  0.00,  0.34})
Aadd(aRegQA1,{"NB5429", "   3", " 2,72",  0.00,  0.33})
Aadd(aRegQA1,{"NB5429", "   3", " 2,73",  0.00,  0.32})
Aadd(aRegQA1,{"NB5429", "   3", " 2,74",  0.00,  0.31})
Aadd(aRegQA1,{"NB5429", "   3", " 2,75",  0.00,  0.30})
Aadd(aRegQA1,{"NB5429", "   3", " 2,76",  0.00,  0.29})
Aadd(aRegQA1,{"NB5429", "   3", " 2,77",  0.00,  0.28})
Aadd(aRegQA1,{"NB5429", "   3", " 2,78",  0.00,  0.27})
Aadd(aRegQA1,{"NB5429", "   3", " 2,79",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   3", " 2,80",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   3", " 2,81",  0.00,  0.25})
Aadd(aRegQA1,{"NB5429", "   3", " 2,82",  0.00,  0.24})
Aadd(aRegQA1,{"NB5429", "   3", " 2,83",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   3", " 2,84",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   3", " 2,85",  0.00,  0.22})
Aadd(aRegQA1,{"NB5429", "   3", " 2,86",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   3", " 2,87",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   3", " 2,88",  0.00,  0.20})
Aadd(aRegQA1,{"NB5429", "   3", " 2,89",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   3", " 2,90",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   3", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "   3", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   3", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   3", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   3", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   3", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   3", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   3", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   3", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   3", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   3", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   3", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   3", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   3", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   3", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   3", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   3", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   3", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   3", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   3", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   3", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   3", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   3", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   3", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   3", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   3", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   3", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   3", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   3", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   3", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   3", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   3", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   3", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   3", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   3", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   3", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   3", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   3", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   3", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   3", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   3", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   3", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   3", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   3", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   3", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   3", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "   4", " 0,10", 46.67, 46.02})
Aadd(aRegQA1,{"NB5429", "   4", " 0,20", 43.33, 42.07})
Aadd(aRegQA1,{"NB5429", "   4", " 0,30", 40.00, 38.21})
Aadd(aRegQA1,{"NB5429", "   4", " 0,31", 39.67, 37.83})
Aadd(aRegQA1,{"NB5429", "   4", " 0,32", 39.33, 37.45})
Aadd(aRegQA1,{"NB5429", "   4", " 0,33", 39.00, 37.07})
Aadd(aRegQA1,{"NB5429", "   4", " 0,34", 38.67, 36.69})
Aadd(aRegQA1,{"NB5429", "   4", " 0,35", 38.33, 36.32})
Aadd(aRegQA1,{"NB5429", "   4", " 0,36", 38.00, 35.94})
Aadd(aRegQA1,{"NB5429", "   4", " 0,37", 37.67, 35.57})
Aadd(aRegQA1,{"NB5429", "   4", " 0,38", 37.33, 35.20})
Aadd(aRegQA1,{"NB5429", "   4", " 0,39", 37.00, 34.83})
Aadd(aRegQA1,{"NB5429", "   4", " 0,40", 36.67, 34.46})
Aadd(aRegQA1,{"NB5429", "   4", " 0,41", 36.33, 34.09})
Aadd(aRegQA1,{"NB5429", "   4", " 0,42", 36.00, 33.72})
Aadd(aRegQA1,{"NB5429", "   4", " 0,43", 35.67, 33.36})
Aadd(aRegQA1,{"NB5429", "   4", " 0,44", 35.33, 33.00})
Aadd(aRegQA1,{"NB5429", "   4", " 0,45", 35.00, 32.64})
Aadd(aRegQA1,{"NB5429", "   4", " 0,46", 34.67, 32.28})
Aadd(aRegQA1,{"NB5429", "   4", " 0,47", 34.33, 31.92})
Aadd(aRegQA1,{"NB5429", "   4", " 0,48", 34.00, 31.56})
Aadd(aRegQA1,{"NB5429", "   4", " 0,49", 33.67, 31.21})
Aadd(aRegQA1,{"NB5429", "   4", " 0,50", 33.33, 30.85})
Aadd(aRegQA1,{"NB5429", "   4", " 0,51", 33.00, 30.50})
Aadd(aRegQA1,{"NB5429", "   4", " 0,52", 32.67, 30.15})
Aadd(aRegQA1,{"NB5429", "   4", " 0,53", 32.33, 29.81})
Aadd(aRegQA1,{"NB5429", "   4", " 0,54", 32.00, 29.46})
Aadd(aRegQA1,{"NB5429", "   4", " 0,55", 31.67, 29.12})
Aadd(aRegQA1,{"NB5429", "   4", " 0,56", 31.35, 28.77})
Aadd(aRegQA1,{"NB5429", "   4", " 0,57", 31.00, 28.43})
Aadd(aRegQA1,{"NB5429", "   4", " 0,58", 30.67, 28.10})
Aadd(aRegQA1,{"NB5429", "   4", " 0,59", 30.33, 27.76})
Aadd(aRegQA1,{"NB5429", "   4", " 0,60", 30.00, 27.43})
Aadd(aRegQA1,{"NB5429", "   4", " 0,61", 29.67, 27.09})
Aadd(aRegQA1,{"NB5429", "   4", " 0,62", 29.13, 26.76})
Aadd(aRegQA1,{"NB5429", "   4", " 0,63", 29.00, 26.43})
Aadd(aRegQA1,{"NB5429", "   4", " 0,64", 28.67, 26.11})
Aadd(aRegQA1,{"NB5429", "   4", " 0,65", 28.33, 25.78})
Aadd(aRegQA1,{"NB5429", "   4", " 0,66", 28.00, 25.46})
Aadd(aRegQA1,{"NB5429", "   4", " 0,67", 27.67, 25.14})
Aadd(aRegQA1,{"NB5429", "   4", " 0,68", 27.33, 24.83})
Aadd(aRegQA1,{"NB5429", "   4", " 0,69", 27.00, 24.51})
Aadd(aRegQA1,{"NB5429", "   4", " 0,70", 26.67, 24.20})
Aadd(aRegQA1,{"NB5429", "   4", " 0,71", 26.33, 23.89})
Aadd(aRegQA1,{"NB5429", "   4", " 0,72", 26.00, 23.58})
Aadd(aRegQA1,{"NB5429", "   4", " 0,73", 25.67, 23.27})
Aadd(aRegQA1,{"NB5429", "   4", " 0,74", 25.33, 22.96})
Aadd(aRegQA1,{"NB5429", "   4", " 0,75", 25.00, 22.65})
Aadd(aRegQA1,{"NB5429", "   4", " 0,76", 24.67, 22.36})
Aadd(aRegQA1,{"NB5429", "   4", " 0,77", 24.33, 22.06})
Aadd(aRegQA1,{"NB5429", "   4", " 0,78", 24.00, 22.77})
Aadd(aRegQA1,{"NB5429", "   4", " 0,79", 23.67, 21.48})
Aadd(aRegQA1,{"NB5429", "   4", " 0,80", 23.23, 21.19})
Aadd(aRegQA1,{"NB5429", "   4", " 0,81", 23.00, 20.90})
Aadd(aRegQA1,{"NB5429", "   4", " 0,82", 22.67, 20.61})
Aadd(aRegQA1,{"NB5429", "   4", " 0,83", 22.33, 20.33})
Aadd(aRegQA1,{"NB5429", "   4", " 0,84", 22.00, 20.05})
Aadd(aRegQA1,{"NB5429", "   4", " 0,85", 21.67, 19.77})
Aadd(aRegQA1,{"NB5429", "   4", " 0,86", 21.33, 17.49})
Aadd(aRegQA1,{"NB5429", "   4", " 0,87", 21.00, 19.21})
Aadd(aRegQA1,{"NB5429", "   4", " 0,88", 20.67, 18.94})
Aadd(aRegQA1,{"NB5429", "   4", " 0,89", 21.53, 18.67})
Aadd(aRegQA1,{"NB5429", "   4", " 0,90", 20.00, 18.41})
Aadd(aRegQA1,{"NB5429", "   4", " 0,91", 19.67, 18.14})
Aadd(aRegQA1,{"NB5429", "   4", " 0,92", 19.33, 17.88})
Aadd(aRegQA1,{"NB5429", "   4", " 0,93", 19.00, 17.62})
Aadd(aRegQA1,{"NB5429", "   4", " 0,94", 18.67, 17.36})
Aadd(aRegQA1,{"NB5429", "   4", " 0,95", 18.33, 17.11})
Aadd(aRegQA1,{"NB5429", "   4", " 0,96", 18.00, 16.85})
Aadd(aRegQA1,{"NB5429", "   4", " 0,97", 17.67, 16.60})
Aadd(aRegQA1,{"NB5429", "   4", " 0,98", 17.33, 16.30})
Aadd(aRegQA1,{"NB5429", "   4", " 0,99", 17.00, 16.10})
Aadd(aRegQA1,{"NB5429", "   4", " 1,00", 16.67, 15.81})
Aadd(aRegQA1,{"NB5429", "   4", " 1,01", 16.33, 15.62})
Aadd(aRegQA1,{"NB5429", "   4", " 1,02", 16.00, 15.38})
Aadd(aRegQA1,{"NB5429", "   4", " 1,03", 15.67, 15.15})
Aadd(aRegQA1,{"NB5429", "   4", " 1,04", 15.33, 14.92})
Aadd(aRegQA1,{"NB5429", "   4", " 1,05", 15.00, 14.69})
Aadd(aRegQA1,{"NB5429", "   4", " 1,06", 14.67, 14.46})
Aadd(aRegQA1,{"NB5429", "   4", " 1,07", 14.33, 14.23})
Aadd(aRegQA1,{"NB5429", "   4", " 1,08", 14.00, 14.01})
Aadd(aRegQA1,{"NB5429", "   4", " 1,09", 13.67, 13.79})
Aadd(aRegQA1,{"NB5429", "   4", " 1,10", 13.33, 13.57})
Aadd(aRegQA1,{"NB5429", "   4", " 1,11", 13.00, 13.35})
Aadd(aRegQA1,{"NB5429", "   4", " 1,12", 12.67, 13.14})
Aadd(aRegQA1,{"NB5429", "   4", " 1,13", 12.33, 12.92})
Aadd(aRegQA1,{"NB5429", "   4", " 1,14", 12.00, 12.71})
Aadd(aRegQA1,{"NB5429", "   4", " 1,15", 11.67, 12.51})
Aadd(aRegQA1,{"NB5429", "   4", " 1,16", 11.33, 12.30})
Aadd(aRegQA1,{"NB5429", "   4", " 1,17", 11.00, 12.10})
Aadd(aRegQA1,{"NB5429", "   4", " 1,18", 10.67, 11.90})
Aadd(aRegQA1,{"NB5429", "   4", " 1,19", 10.33, 11.70})
Aadd(aRegQA1,{"NB5429", "   4", " 1,20", 10.00, 11.51})
Aadd(aRegQA1,{"NB5429", "   4", " 1,21",  9.67, 11.31})
Aadd(aRegQA1,{"NB5429", "   4", " 1,22",  9.33, 11.12})
Aadd(aRegQA1,{"NB5429", "   4", " 1,23",  9.00, 10.93})
Aadd(aRegQA1,{"NB5429", "   4", " 1,24",  8.67, 10.75})
Aadd(aRegQA1,{"NB5429", "   4", " 1,25",  8.33, 10.56})
Aadd(aRegQA1,{"NB5429", "   4", " 1,26",  8.00, 10.38})
Aadd(aRegQA1,{"NB5429", "   4", " 1,27",  7.67, 10.20})
Aadd(aRegQA1,{"NB5429", "   4", " 1,28",  7.33, 10.03})
Aadd(aRegQA1,{"NB5429", "   4", " 1,29",  7.00,  9.85})
Aadd(aRegQA1,{"NB5429", "   4", " 1,30",  6.67,  9.68})
Aadd(aRegQA1,{"NB5429", "   4", " 1,31",  6.33,  9.51})
Aadd(aRegQA1,{"NB5429", "   4", " 1,32",  6.00,  9.34})
Aadd(aRegQA1,{"NB5429", "   4", " 1,33",  5.67,  9.18})
Aadd(aRegQA1,{"NB5429", "   4", " 1,34",  5.33,  9.01})
Aadd(aRegQA1,{"NB5429", "   4", " 1,35",  5.00,  8.85})
Aadd(aRegQA1,{"NB5429", "   4", " 1,36",  4.67,  8.69})
Aadd(aRegQA1,{"NB5429", "   4", " 1,37",  4.33,  8.53})
Aadd(aRegQA1,{"NB5429", "   4", " 1,38",  4.00,  8.38})
Aadd(aRegQA1,{"NB5429", "   4", " 1,39",  3.67,  8.23})
Aadd(aRegQA1,{"NB5429", "   4", " 1,40",  3.33,  8.08})
Aadd(aRegQA1,{"NB5429", "   4", " 1,41",  3.00,  7.93})
Aadd(aRegQA1,{"NB5429", "   4", " 1,42",  2.67,  7.78})
Aadd(aRegQA1,{"NB5429", "   4", " 1,43",  2.33,  7.64})
Aadd(aRegQA1,{"NB5429", "   4", " 1,44",  2.00,  7.49})
Aadd(aRegQA1,{"NB5429", "   4", " 1,45",  1.67,  7.35})
Aadd(aRegQA1,{"NB5429", "   4", " 1,46",  1.33,  7.21})
Aadd(aRegQA1,{"NB5429", "   4", " 1,47",  1.00,  7.08})
Aadd(aRegQA1,{"NB5429", "   4", " 1,48",  0.67,  6.94})
Aadd(aRegQA1,{"NB5429", "   4", " 1,49",  0.33,  6.81})
Aadd(aRegQA1,{"NB5429", "   4", " 1,50",  0.00,  6.68})
Aadd(aRegQA1,{"NB5429", "   4", " 1,51",  0.00,  6.55})
Aadd(aRegQA1,{"NB5429", "   4", " 1,52",  0.00,  6.43})
Aadd(aRegQA1,{"NB5429", "   4", " 1,53",  0.00,  6.30})
Aadd(aRegQA1,{"NB5429", "   4", " 1,54",  0.00,  6.18})
Aadd(aRegQA1,{"NB5429", "   4", " 1,55",  0.00,  6.06})
Aadd(aRegQA1,{"NB5429", "   4", " 1,56",  0.00,  5.94})
Aadd(aRegQA1,{"NB5429", "   4", " 1,57",  0.00,  5.82})
Aadd(aRegQA1,{"NB5429", "   4", " 1,58",  0.00,  5.71})
Aadd(aRegQA1,{"NB5429", "   4", " 1,59",  0.00,  5.59})
Aadd(aRegQA1,{"NB5429", "   4", " 1,60",  0.00,  5.48})
Aadd(aRegQA1,{"NB5429", "   4", " 1,61",  0.00,  5.37})
Aadd(aRegQA1,{"NB5429", "   4", " 1,62",  0.00,  5.26})
Aadd(aRegQA1,{"NB5429", "   4", " 1,63",  0.00,  5.16})
Aadd(aRegQA1,{"NB5429", "   4", " 1,64",  0.00,  5.05})
Aadd(aRegQA1,{"NB5429", "   4", " 1,65",  0.00,  4.95})
Aadd(aRegQA1,{"NB5429", "   4", " 1,66",  0.00,  4.85})
Aadd(aRegQA1,{"NB5429", "   4", " 1,67",  0.00,  4.75})
Aadd(aRegQA1,{"NB5429", "   4", " 1,68",  0.00,  4.65})
Aadd(aRegQA1,{"NB5429", "   4", " 1,69",  0.00,  4.55})
Aadd(aRegQA1,{"NB5429", "   4", " 1,70",  0.00,  4.46})
Aadd(aRegQA1,{"NB5429", "   4", " 1,71",  0.00,  4.36})
Aadd(aRegQA1,{"NB5429", "   4", " 1,72",  0.00,  4.27})
Aadd(aRegQA1,{"NB5429", "   4", " 1,73",  0.00,  4.18})
Aadd(aRegQA1,{"NB5429", "   4", " 1,74",  0.00,  4.09})
Aadd(aRegQA1,{"NB5429", "   4", " 1,75",  0.00,  4.01})
Aadd(aRegQA1,{"NB5429", "   4", " 1,76",  0.00,  3.98})
Aadd(aRegQA1,{"NB5429", "   4", " 1,77",  0.00,  3.84})
Aadd(aRegQA1,{"NB5429", "   4", " 1,78",  0.00,  3.75})
Aadd(aRegQA1,{"NB5429", "   4", " 1,79",  0.00,  3.67})
Aadd(aRegQA1,{"NB5429", "   4", " 1,80",  0.00,  3.59})
Aadd(aRegQA1,{"NB5429", "   4", " 1,81",  0.00,  3.51})
Aadd(aRegQA1,{"NB5429", "   4", " 1,82",  0.00,  3.44})
Aadd(aRegQA1,{"NB5429", "   4", " 1,83",  0.00,  3.36})
Aadd(aRegQA1,{"NB5429", "   4", " 1,84",  0.00,  3.29})
Aadd(aRegQA1,{"NB5429", "   4", " 1,85",  0.00,  3.22})
Aadd(aRegQA1,{"NB5429", "   4", " 1,86",  0.00,  3.14})
Aadd(aRegQA1,{"NB5429", "   4", " 1,87",  0.00,  3.07})
Aadd(aRegQA1,{"NB5429", "   4", " 1,88",  0.00,  3.01})
Aadd(aRegQA1,{"NB5429", "   4", " 1,89",  0.00,  2.94})
Aadd(aRegQA1,{"NB5429", "   4", " 1,90",  0.00,  2.87})
Aadd(aRegQA1,{"NB5429", "   4", " 1,91",  0.00,  2.81})
Aadd(aRegQA1,{"NB5429", "   4", " 1,92",  0.00,  2.74})
Aadd(aRegQA1,{"NB5429", "   4", " 1,93",  0.00,  2.68})
Aadd(aRegQA1,{"NB5429", "   4", " 1,94",  0.00,  2.62})
Aadd(aRegQA1,{"NB5429", "   4", " 1,95",  0.00,  2.56})
Aadd(aRegQA1,{"NB5429", "   4", " 1,96",  0.00,  2.50})
Aadd(aRegQA1,{"NB5429", "   4", " 1,97",  0.00,  2.44})
Aadd(aRegQA1,{"NB5429", "   4", " 1,98",  0.00,  2.39})
Aadd(aRegQA1,{"NB5429", "   4", " 1,99",  0.00,  2.33})
Aadd(aRegQA1,{"NB5429", "   4", " 2,00",  0.00,  2.27})
Aadd(aRegQA1,{"NB5429", "   4", " 2,01",  0.00,  2.22})
Aadd(aRegQA1,{"NB5429", "   4", " 2,02",  0.00,  2.17})
Aadd(aRegQA1,{"NB5429", "   4", " 2,03",  0.00,  2.12})
Aadd(aRegQA1,{"NB5429", "   4", " 2,04",  0.00,  2.07})
Aadd(aRegQA1,{"NB5429", "   4", " 2,05",  0.00,  2.02})
Aadd(aRegQA1,{"NB5429", "   4", " 2,06",  0.00,  1.97})
Aadd(aRegQA1,{"NB5429", "   4", " 2,07",  0.00,  1.92})
Aadd(aRegQA1,{"NB5429", "   4", " 2,08",  0.00,  1.88})
Aadd(aRegQA1,{"NB5429", "   4", " 2,09",  0.00,  1.83})
Aadd(aRegQA1,{"NB5429", "   4", " 2,10",  0.00,  1.79})
Aadd(aRegQA1,{"NB5429", "   4", " 2,11",  0.00,  1.74})
Aadd(aRegQA1,{"NB5429", "   4", " 2,12",  0.00,  1.70})
Aadd(aRegQA1,{"NB5429", "   4", " 2,13",  0.00,  1.66})
Aadd(aRegQA1,{"NB5429", "   4", " 2,14",  0.00,  1.62})
Aadd(aRegQA1,{"NB5429", "   4", " 2,15",  0.00,  1.58})
Aadd(aRegQA1,{"NB5429", "   4", " 2,16",  0.00,  1.54})
Aadd(aRegQA1,{"NB5429", "   4", " 2,17",  0.00,  1.50})
Aadd(aRegQA1,{"NB5429", "   4", " 2,18",  0.00,  1.46})
Aadd(aRegQA1,{"NB5429", "   4", " 2,19",  0.00,  1.43})
Aadd(aRegQA1,{"NB5429", "   4", " 2,20",  0.00,  1.39})
Aadd(aRegQA1,{"NB5429", "   4", " 2,21",  0.00,  1.36})
Aadd(aRegQA1,{"NB5429", "   4", " 2,22",  0.00,  1.32})
Aadd(aRegQA1,{"NB5429", "   4", " 2,23",  0.00,  1.29})
Aadd(aRegQA1,{"NB5429", "   4", " 2,24",  0.00,  1.25})
Aadd(aRegQA1,{"NB5429", "   4", " 2,25",  0.00,  1.22})
Aadd(aRegQA1,{"NB5429", "   4", " 2,26",  0.00,  1.19})
Aadd(aRegQA1,{"NB5429", "   4", " 2,27",  0.00,  1.16})
Aadd(aRegQA1,{"NB5429", "   4", " 2,28",  0.00,  1.13})
Aadd(aRegQA1,{"NB5429", "   4", " 2,29",  0.00,  1.10})
Aadd(aRegQA1,{"NB5429", "   4", " 2,30",  0.00,  1.07})
Aadd(aRegQA1,{"NB5429", "   4", " 2,31",  0.00,  1.04})
Aadd(aRegQA1,{"NB5429", "   4", " 2,32",  0.00,  1.02})
Aadd(aRegQA1,{"NB5429", "   4", " 2,33",  0.00,  0.99})
Aadd(aRegQA1,{"NB5429", "   4", " 2,34",  0.00,  0.96})
Aadd(aRegQA1,{"NB5429", "   4", " 2,35",  0.00,  0.94})
Aadd(aRegQA1,{"NB5429", "   4", " 2,36",  0.00,  0.91})
Aadd(aRegQA1,{"NB5429", "   4", " 2,37",  0.00,  0.89})
Aadd(aRegQA1,{"NB5429", "   4", " 2,38",  0.00,  0.87})
Aadd(aRegQA1,{"NB5429", "   4", " 2,39",  0.00,  0.84})
Aadd(aRegQA1,{"NB5429", "   4", " 2,40",  0.00,  0.82})
Aadd(aRegQA1,{"NB5429", "   4", " 2,41",  0.00,  0.80})
Aadd(aRegQA1,{"NB5429", "   4", " 2,42",  0.00,  0.78})
Aadd(aRegQA1,{"NB5429", "   4", " 2,43",  0.00,  0.75})
Aadd(aRegQA1,{"NB5429", "   4", " 2,44",  0.00,  0.73})
Aadd(aRegQA1,{"NB5429", "   4", " 2,45",  0.00,  0.71})
Aadd(aRegQA1,{"NB5429", "   4", " 2,46",  0.00,  0.69})
Aadd(aRegQA1,{"NB5429", "   4", " 2,47",  0.00,  0.68})
Aadd(aRegQA1,{"NB5429", "   4", " 2,48",  0.00,  0.66})
Aadd(aRegQA1,{"NB5429", "   4", " 2,49",  0.00,  0.64})
Aadd(aRegQA1,{"NB5429", "   4", " 2,50",  0.00,  0.62})
Aadd(aRegQA1,{"NB5429", "   4", " 2,51",  0.00,  0.60})
Aadd(aRegQA1,{"NB5429", "   4", " 2,52",  0.00,  0.59})
Aadd(aRegQA1,{"NB5429", "   4", " 2,53",  0.00,  0.57})
Aadd(aRegQA1,{"NB5429", "   4", " 2,54",  0.00,  0.55})
Aadd(aRegQA1,{"NB5429", "   4", " 2,55",  0.00,  0.54})
Aadd(aRegQA1,{"NB5429", "   4", " 2,56",  0.00,  0.52})
Aadd(aRegQA1,{"NB5429", "   4", " 2,57",  0.00,  0.51})
Aadd(aRegQA1,{"NB5429", "   4", " 2,58",  0.00,  0.49})
Aadd(aRegQA1,{"NB5429", "   4", " 2,59",  0.00,  0.48})
Aadd(aRegQA1,{"NB5429", "   4", " 2,60",  0.00,  0.47})
Aadd(aRegQA1,{"NB5429", "   4", " 2,61",  0.00,  0.45})
Aadd(aRegQA1,{"NB5429", "   4", " 2,62",  0.00,  0.44})
Aadd(aRegQA1,{"NB5429", "   4", " 2,63",  0.00,  0.43})
Aadd(aRegQA1,{"NB5429", "   4", " 2,64",  0.00,  0.41})
Aadd(aRegQA1,{"NB5429", "   4", " 2,65",  0.00,  0.40})
Aadd(aRegQA1,{"NB5429", "   4", " 2,66",  0.00,  0.39})
Aadd(aRegQA1,{"NB5429", "   4", " 2,67",  0.00,  0.38})
Aadd(aRegQA1,{"NB5429", "   4", " 2,68",  0.00,  0.37})
Aadd(aRegQA1,{"NB5429", "   4", " 2,69",  0.00,  0.36})
Aadd(aRegQA1,{"NB5429", "   4", " 2,70",  0.00,  0.35})
Aadd(aRegQA1,{"NB5429", "   4", " 2,71",  0.00,  0.34})
Aadd(aRegQA1,{"NB5429", "   4", " 2,72",  0.00,  0.33})
Aadd(aRegQA1,{"NB5429", "   4", " 2,73",  0.00,  0.32})
Aadd(aRegQA1,{"NB5429", "   4", " 2,74",  0.00,  0.31})
Aadd(aRegQA1,{"NB5429", "   4", " 2,75",  0.00,  0.30})
Aadd(aRegQA1,{"NB5429", "   4", " 2,76",  0.00,  0.29})
Aadd(aRegQA1,{"NB5429", "   4", " 2,77",  0.00,  0.28})
Aadd(aRegQA1,{"NB5429", "   4", " 2,78",  0.00,  0.27})
Aadd(aRegQA1,{"NB5429", "   4", " 2,79",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   4", " 2,80",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   4", " 2,81",  0.00,  0.25})
Aadd(aRegQA1,{"NB5429", "   4", " 2,82",  0.00,  0.24})
Aadd(aRegQA1,{"NB5429", "   4", " 2,83",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   4", " 2,84",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   4", " 2,85",  0.00,  0.22})
Aadd(aRegQA1,{"NB5429", "   4", " 2,86",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   4", " 2,87",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   4", " 2,88",  0.00,  0.20})
Aadd(aRegQA1,{"NB5429", "   4", " 2,89",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   4", " 2,90",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   4", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "   4", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   4", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   4", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   4", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   4", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   4", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   4", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   4", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   4", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   4", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   4", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   4", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   4", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   4", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   4", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   4", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   4", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   4", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   4", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   4", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   4", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   4", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   4", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   4", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   4", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   4", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   4", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   4", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   4", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   4", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   4", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   4", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   4", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   4", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   4", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   4", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   4", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   4", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   4", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   4", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   4", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   4", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   4", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   4", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   4", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "   6", " 0,10", 46.33, 46.02})
Aadd(aRegQA1,{"NB5429", "   6", " 0,20", 42.68, 42.07})
Aadd(aRegQA1,{"NB5429", "   6", " 0,30", 39.06, 38.21})
Aadd(aRegQA1,{"NB5429", "   6", " 0,31", 38.70, 37.83})
Aadd(aRegQA1,{"NB5429", "   6", " 0,32", 38.36, 37.45})
Aadd(aRegQA1,{"NB5429", "   6", " 0,33", 38.00, 37.07})
Aadd(aRegQA1,{"NB5429", "   6", " 0,34", 37.64, 36.69})
Aadd(aRegQA1,{"NB5429", "   6", " 0,35", 37.28, 36.32})
Aadd(aRegQA1,{"NB5429", "   6", " 0,36", 36.92, 35.94})
Aadd(aRegQA1,{"NB5429", "   6", " 0,37", 36.57, 35.57})
Aadd(aRegQA1,{"NB5429", "   6", " 0,38", 36.18, 35.20})
Aadd(aRegQA1,{"NB5429", "   6", " 0,39", 35.86, 34.83})
Aadd(aRegQA1,{"NB5429", "   6", " 0,40", 35.50, 34.46})
Aadd(aRegQA1,{"NB5429", "   6", " 0,41", 35.15, 34.09})
Aadd(aRegQA1,{"NB5429", "   6", " 0,42", 34.75, 33.72})
Aadd(aRegQA1,{"NB5429", "   6", " 0,43", 34.44, 33.36})
Aadd(aRegQA1,{"NB5429", "   6", " 0,44", 34.15, 33.00})
Aadd(aRegQA1,{"NB5429", "   6", " 0,45", 33.75, 32.64})
Aadd(aRegQA1,{"NB5429", "   6", " 0,46", 33.40, 32.28})
Aadd(aRegQA1,{"NB5429", "   6", " 0,47", 33.05, 31.92})
Aadd(aRegQA1,{"NB5429", "   6", " 0,48", 32.70, 31.56})
Aadd(aRegQA1,{"NB5429", "   6", " 0,49", 32.36, 31.21})
Aadd(aRegQA1,{"NB5429", "   6", " 0,50", 32.01, 30.85})
Aadd(aRegQA1,{"NB5429", "   6", " 0,51", 31.66, 30.50})
Aadd(aRegQA1,{"NB5429", "   6", " 0,52", 31.32, 30.15})
Aadd(aRegQA1,{"NB5429", "   6", " 0,53", 30.98, 29.81})
Aadd(aRegQA1,{"NB5429", "   6", " 0,54", 30.61, 29.46})
Aadd(aRegQA1,{"NB5429", "   6", " 0,55", 30.29, 29.12})
Aadd(aRegQA1,{"NB5429", "   6", " 0,56", 29.95, 28.77})
Aadd(aRegQA1,{"NB5429", "   6", " 0,57", 29.61, 28.43})
Aadd(aRegQA1,{"NB5429", "   6", " 0,58", 29.28, 28.10})
Aadd(aRegQA1,{"NB5429", "   6", " 0,59", 28.94, 27.76})
Aadd(aRegQA1,{"NB5429", "   6", " 0,60", 28.60, 27.43})
Aadd(aRegQA1,{"NB5429", "   6", " 0,61", 28.27, 27.09})
Aadd(aRegQA1,{"NB5429", "   6", " 0,62", 27.94, 26.76})
Aadd(aRegQA1,{"NB5429", "   6", " 0,63", 27.60, 26.43})
Aadd(aRegQA1,{"NB5429", "   6", " 0,64", 27.27, 26.11})
Aadd(aRegQA1,{"NB5429", "   6", " 0,65", 26.94, 25.78})
Aadd(aRegQA1,{"NB5429", "   6", " 0,66", 26.61, 25.46})
Aadd(aRegQA1,{"NB5429", "   6", " 0,67", 26.28, 25.14})
Aadd(aRegQA1,{"NB5429", "   6", " 0,68", 25.96, 24.83})
Aadd(aRegQA1,{"NB5429", "   6", " 0,69", 25.63, 24.51})
Aadd(aRegQA1,{"NB5429", "   6", " 0,70", 25.30, 24.20})
Aadd(aRegQA1,{"NB5429", "   6", " 0,71", 24.98, 23.89})
Aadd(aRegQA1,{"NB5429", "   6", " 0,72", 24.66, 23.58})
Aadd(aRegQA1,{"NB5429", "   6", " 0,73", 24.34, 23.27})
Aadd(aRegQA1,{"NB5429", "   6", " 0,74", 24.02, 22.96})
Aadd(aRegQA1,{"NB5429", "   6", " 0,75", 23.70, 22.65})
Aadd(aRegQA1,{"NB5429", "   6", " 0,76", 23.38, 22.36})
Aadd(aRegQA1,{"NB5429", "   6", " 0,77", 23.06, 22.06})
Aadd(aRegQA1,{"NB5429", "   6", " 0,78", 22.75, 22.77})
Aadd(aRegQA1,{"NB5429", "   6", " 0,79", 22.43, 21.48})
Aadd(aRegQA1,{"NB5429", "   6", " 0,80", 22.12, 21.19})
Aadd(aRegQA1,{"NB5429", "   6", " 0,81", 21.82, 20.90})
Aadd(aRegQA1,{"NB5429", "   6", " 0,82", 21.50, 20.61})
Aadd(aRegQA1,{"NB5429", "   6", " 0,83", 21.20, 20.33})
Aadd(aRegQA1,{"NB5429", "   6", " 0,84", 21.90, 20.05})
Aadd(aRegQA1,{"NB5429", "   6", " 0,85", 20.60, 19.77})
Aadd(aRegQA1,{"NB5429", "   6", " 0,86", 20.30, 17.49})
Aadd(aRegQA1,{"NB5429", "   6", " 0,87", 19.99, 19.21})
Aadd(aRegQA1,{"NB5429", "   6", " 0,88", 19.69, 18.94})
Aadd(aRegQA1,{"NB5429", "   6", " 0,89", 19.28, 18.67})
Aadd(aRegQA1,{"NB5429", "   6", " 0,90", 19.08, 18.41})
Aadd(aRegQA1,{"NB5429", "   6", " 0,91", 18.79, 18.14})
Aadd(aRegQA1,{"NB5429", "   6", " 0,92", 18.50, 17.88})
Aadd(aRegQA1,{"NB5429", "   6", " 0,93", 18.20, 17.62})
Aadd(aRegQA1,{"NB5429", "   6", " 0,94", 17.91, 17.36})
Aadd(aRegQA1,{"NB5429", "   6", " 0,95", 17.62, 17.11})
Aadd(aRegQA1,{"NB5429", "   6", " 0,96", 17.33, 16.85})
Aadd(aRegQA1,{"NB5429", "   6", " 0,97", 17.04, 16.60})
Aadd(aRegQA1,{"NB5429", "   6", " 0,98", 16.74, 16.30})
Aadd(aRegQA1,{"NB5429", "   6", " 0,99", 16.45, 16.10})
Aadd(aRegQA1,{"NB5429", "   6", " 1,00", 16.19, 15.81})
Aadd(aRegQA1,{"NB5429", "   6", " 1,01", 15.92, 15.62})
Aadd(aRegQA1,{"NB5429", "   6", " 1,02", 15.64, 15.38})
Aadd(aRegQA1,{"NB5429", "   6", " 1,03", 15.36, 15.15})
Aadd(aRegQA1,{"NB5429", "   6", " 1,04", 15.09, 14.92})
Aadd(aRegQA1,{"NB5429", "   6", " 1,05", 14.81, 14.69})
Aadd(aRegQA1,{"NB5429", "   6", " 1,06", 14.54, 14.46})
Aadd(aRegQA1,{"NB5429", "   6", " 1,07", 14.27, 14.23})
Aadd(aRegQA1,{"NB5429", "   6", " 1,08", 14.00, 14.01})
Aadd(aRegQA1,{"NB5429", "   6", " 1,09", 13.72, 13.79})
Aadd(aRegQA1,{"NB5429", "   6", " 1,10", 13.47, 13.57})
Aadd(aRegQA1,{"NB5429", "   6", " 1,11", 13.22, 13.35})
Aadd(aRegQA1,{"NB5429", "   6", " 1,12", 12.97, 13.14})
Aadd(aRegQA1,{"NB5429", "   6", " 1,13", 12.71, 12.92})
Aadd(aRegQA1,{"NB5429", "   6", " 1,14", 12.46, 12.71})
Aadd(aRegQA1,{"NB5429", "   6", " 1,15", 12.21, 12.51})
Aadd(aRegQA1,{"NB5429", "   6", " 1,16", 11.96, 12.30})
Aadd(aRegQA1,{"NB5429", "   6", " 1,17", 11.71, 12.10})
Aadd(aRegQA1,{"NB5429", "   6", " 1,18", 11.45, 11.90})
Aadd(aRegQA1,{"NB5429", "   6", " 1,19", 11.20, 11.70})
Aadd(aRegQA1,{"NB5429", "   6", " 1,20", 10.95, 11.51})
Aadd(aRegQA1,{"NB5429", "   6", " 1,21", 10.72, 11.31})
Aadd(aRegQA1,{"NB5429", "   6", " 1,22", 10.42, 11.12})
Aadd(aRegQA1,{"NB5429", "   6", " 1,23", 10.25, 10.93})
Aadd(aRegQA1,{"NB5429", "   6", " 1,24", 10.02, 10.75})
Aadd(aRegQA1,{"NB5429", "   6", " 1,25",  9.79, 10.56})
Aadd(aRegQA1,{"NB5429", "   6", " 1,26",  9.56, 10.38})
Aadd(aRegQA1,{"NB5429", "   6", " 1,27",  9.33, 10.20})
Aadd(aRegQA1,{"NB5429", "   6", " 1,28",  9.09, 10.03})
Aadd(aRegQA1,{"NB5429", "   6", " 1,29",  8.86,  9.85})
Aadd(aRegQA1,{"NB5429", "   6", " 1,30",  8.63,  9.68})
Aadd(aRegQA1,{"NB5429", "   6", " 1,31",  8.42,  9.51})
Aadd(aRegQA1,{"NB5429", "   6", " 1,32",  8.21,  9.34})
Aadd(aRegQA1,{"NB5429", "   6", " 1,33",  8.00,  9.18})
Aadd(aRegQA1,{"NB5429", "   6", " 1,34",  7.79,  9.01})
Aadd(aRegQA1,{"NB5429", "   6", " 1,35",  7.58,  8.85})
Aadd(aRegQA1,{"NB5429", "   6", " 1,36",  7.37,  8.69})
Aadd(aRegQA1,{"NB5429", "   6", " 1,37",  7.16,  8.53})
Aadd(aRegQA1,{"NB5429", "   6", " 1,38",  6.95,  8.38})
Aadd(aRegQA1,{"NB5429", "   6", " 1,39",  6.74,  8.23})
Aadd(aRegQA1,{"NB5429", "   6", " 1,40",  6.53,  8.08})
Aadd(aRegQA1,{"NB5429", "   6", " 1,41",  6.34,  7.93})
Aadd(aRegQA1,{"NB5429", "   6", " 1,42",  6.16,  7.78})
Aadd(aRegQA1,{"NB5429", "   6", " 1,43",  5.98,  7.64})
Aadd(aRegQA1,{"NB5429", "   6", " 1,44",  5.79,  7.49})
Aadd(aRegQA1,{"NB5429", "   6", " 1,45",  5.60,  7.35})
Aadd(aRegQA1,{"NB5429", "   6", " 1,46",  5.42,  7.21})
Aadd(aRegQA1,{"NB5429", "   6", " 1,47",  5.24,  7.08})
Aadd(aRegQA1,{"NB5429", "   6", " 1,48",  5.05,  6.94})
Aadd(aRegQA1,{"NB5429", "   6", " 1,49",  4.86,  6.81})
Aadd(aRegQA1,{"NB5429", "   6", " 1,50",  4.68,  6.68})
Aadd(aRegQA1,{"NB5429", "   6", " 1,51",  4.55,  6.55})
Aadd(aRegQA1,{"NB5429", "   6", " 1,52",  4.43,  6.43})
Aadd(aRegQA1,{"NB5429", "   6", " 1,53",  4.30,  6.30})
Aadd(aRegQA1,{"NB5429", "   6", " 1,54",  4.17,  6.18})
Aadd(aRegQA1,{"NB5429", "   6", " 1,55",  4.04,  6.06})
Aadd(aRegQA1,{"NB5429", "   6", " 1,56",  3.92,  5.94})
Aadd(aRegQA1,{"NB5429", "   6", " 1,57",  3.79,  5.82})
Aadd(aRegQA1,{"NB5429", "   6", " 1,58",  3.66,  5.71})
Aadd(aRegQA1,{"NB5429", "   6", " 1,59",  3.54,  5.59})
Aadd(aRegQA1,{"NB5429", "   6", " 1,60",  3.41,  5.48})
Aadd(aRegQA1,{"NB5429", "   6", " 1,61",  3.28,  5.37})
Aadd(aRegQA1,{"NB5429", "   6", " 1,62",  3.16,  5.26})
Aadd(aRegQA1,{"NB5429", "   6", " 1,63",  3.03,  5.16})
Aadd(aRegQA1,{"NB5429", "   6", " 1,64",  2.90,  5.05})
Aadd(aRegQA1,{"NB5429", "   6", " 1,65",  2.78,  4.95})
Aadd(aRegQA1,{"NB5429", "   6", " 1,66",  2.65,  4.85})
Aadd(aRegQA1,{"NB5429", "   6", " 1,67",  2.52,  4.75})
Aadd(aRegQA1,{"NB5429", "   6", " 1,68",  2.39,  4.65})
Aadd(aRegQA1,{"NB5429", "   6", " 1,69",  2.27,  4.55})
Aadd(aRegQA1,{"NB5429", "   6", " 1,70",  2.14,  4.46})
Aadd(aRegQA1,{"NB5429", "   6", " 1,71",  2.04,  4.36})
Aadd(aRegQA1,{"NB5429", "   6", " 1,72",  1.94,  4.27})
Aadd(aRegQA1,{"NB5429", "   6", " 1,73",  1.84,  4.18})
Aadd(aRegQA1,{"NB5429", "   6", " 1,74",  1.74,  4.09})
Aadd(aRegQA1,{"NB5429", "   6", " 1,75",  1.64,  4.01})
Aadd(aRegQA1,{"NB5429", "   6", " 1,76",  1.53,  3.98})
Aadd(aRegQA1,{"NB5429", "   6", " 1,77",  1.43,  3.84})
Aadd(aRegQA1,{"NB5429", "   6", " 1,78",  1.33,  3.75})
Aadd(aRegQA1,{"NB5429", "   6", " 1,79",  1.23,  3.67})
Aadd(aRegQA1,{"NB5429", "   6", " 1,80",  1.13,  3.59})
Aadd(aRegQA1,{"NB5429", "   6", " 1,81",  1.06,  3.51})
Aadd(aRegQA1,{"NB5429", "   6", " 1,82",  0.94,  3.44})
Aadd(aRegQA1,{"NB5429", "   6", " 1,83",  0.85,  3.36})
Aadd(aRegQA1,{"NB5429", "   6", " 1,84",  0.78,  3.29})
Aadd(aRegQA1,{"NB5429", "   6", " 1,85",  0.72,  3.22})
Aadd(aRegQA1,{"NB5429", "   6", " 1,86",  0.65,  3.14})
Aadd(aRegQA1,{"NB5429", "   6", " 1,87",  0.58,  3.07})
Aadd(aRegQA1,{"NB5429", "   6", " 1,88",  0.51,  3.01})
Aadd(aRegQA1,{"NB5429", "   6", " 1,89",  0.45,  2.94})
Aadd(aRegQA1,{"NB5429", "   6", " 1,90",  0.42,  2.87})
Aadd(aRegQA1,{"NB5429", "   6", " 1,91",  0.39,  2.81})
Aadd(aRegQA1,{"NB5429", "   6", " 1,92",  0.35,  2.74})
Aadd(aRegQA1,{"NB5429", "   6", " 1,93",  0.30,  2.68})
Aadd(aRegQA1,{"NB5429", "   6", " 1,94",  0.25,  2.62})
Aadd(aRegQA1,{"NB5429", "   6", " 1,95",  0.20,  2.56})
Aadd(aRegQA1,{"NB5429", "   6", " 1,96",  0.15,  2.50})
Aadd(aRegQA1,{"NB5429", "   6", " 1,97",  0.11,  2.44})
Aadd(aRegQA1,{"NB5429", "   6", " 1,98",  0.08,  2.39})
Aadd(aRegQA1,{"NB5429", "   6", " 1,99",  0.05,  2.33})
Aadd(aRegQA1,{"NB5429", "   6", " 2,00",  0.03,  2.27})
Aadd(aRegQA1,{"NB5429", "   6", " 2,01",  0.02,  2.22})
Aadd(aRegQA1,{"NB5429", "   6", " 2,02",  0.01,  2.17})
Aadd(aRegQA1,{"NB5429", "   6", " 2,03",  0.01,  2.12})
Aadd(aRegQA1,{"NB5429", "   6", " 2,04",  0.00,  2.07})
Aadd(aRegQA1,{"NB5429", "   6", " 2,05",  0.00,  2.02})
Aadd(aRegQA1,{"NB5429", "   6", " 2,06",  0.00,  1.97})
Aadd(aRegQA1,{"NB5429", "   6", " 2,07",  0.00,  1.92})
Aadd(aRegQA1,{"NB5429", "   6", " 2,08",  0.00,  1.88})
Aadd(aRegQA1,{"NB5429", "   6", " 2,09",  0.00,  1.83})
Aadd(aRegQA1,{"NB5429", "   6", " 2,10",  0.00,  1.79})
Aadd(aRegQA1,{"NB5429", "   6", " 2,11",  0.00,  1.74})
Aadd(aRegQA1,{"NB5429", "   6", " 2,12",  0.00,  1.70})
Aadd(aRegQA1,{"NB5429", "   6", " 2,13",  0.00,  1.66})
Aadd(aRegQA1,{"NB5429", "   6", " 2,14",  0.00,  1.62})
Aadd(aRegQA1,{"NB5429", "   6", " 2,15",  0.00,  1.58})
Aadd(aRegQA1,{"NB5429", "   6", " 2,16",  0.00,  1.54})
Aadd(aRegQA1,{"NB5429", "   6", " 2,17",  0.00,  1.50})
Aadd(aRegQA1,{"NB5429", "   6", " 2,18",  0.00,  1.46})
Aadd(aRegQA1,{"NB5429", "   6", " 2,19",  0.00,  1.43})
Aadd(aRegQA1,{"NB5429", "   6", " 2,20",  0.00,  1.39})
Aadd(aRegQA1,{"NB5429", "   6", " 2,21",  0.00,  1.36})
Aadd(aRegQA1,{"NB5429", "   6", " 2,22",  0.00,  1.32})
Aadd(aRegQA1,{"NB5429", "   6", " 2,23",  0.00,  1.29})
Aadd(aRegQA1,{"NB5429", "   6", " 2,24",  0.00,  1.25})
Aadd(aRegQA1,{"NB5429", "   6", " 2,25",  0.00,  1.22})
Aadd(aRegQA1,{"NB5429", "   6", " 2,26",  0.00,  1.19})
Aadd(aRegQA1,{"NB5429", "   6", " 2,27",  0.00,  1.16})
Aadd(aRegQA1,{"NB5429", "   6", " 2,28",  0.00,  1.13})
Aadd(aRegQA1,{"NB5429", "   6", " 2,29",  0.00,  1.10})
Aadd(aRegQA1,{"NB5429", "   6", " 2,30",  0.00,  1.07})
Aadd(aRegQA1,{"NB5429", "   6", " 2,31",  0.00,  1.04})
Aadd(aRegQA1,{"NB5429", "   6", " 2,32",  0.00,  1.02})
Aadd(aRegQA1,{"NB5429", "   6", " 2,33",  0.00,  0.99})
Aadd(aRegQA1,{"NB5429", "   6", " 2,34",  0.00,  0.96})
Aadd(aRegQA1,{"NB5429", "   6", " 2,35",  0.00,  0.94})
Aadd(aRegQA1,{"NB5429", "   6", " 2,36",  0.00,  0.91})
Aadd(aRegQA1,{"NB5429", "   6", " 2,37",  0.00,  0.89})
Aadd(aRegQA1,{"NB5429", "   6", " 2,38",  0.00,  0.87})
Aadd(aRegQA1,{"NB5429", "   6", " 2,39",  0.00,  0.84})
Aadd(aRegQA1,{"NB5429", "   6", " 2,40",  0.00,  0.82})
Aadd(aRegQA1,{"NB5429", "   6", " 2,41",  0.00,  0.80})
Aadd(aRegQA1,{"NB5429", "   6", " 2,42",  0.00,  0.78})
Aadd(aRegQA1,{"NB5429", "   6", " 2,43",  0.00,  0.75})
Aadd(aRegQA1,{"NB5429", "   6", " 2,44",  0.00,  0.73})
Aadd(aRegQA1,{"NB5429", "   6", " 2,45",  0.00,  0.71})
Aadd(aRegQA1,{"NB5429", "   6", " 2,46",  0.00,  0.69})
Aadd(aRegQA1,{"NB5429", "   6", " 2,47",  0.00,  0.68})
Aadd(aRegQA1,{"NB5429", "   6", " 2,48",  0.00,  0.66})
Aadd(aRegQA1,{"NB5429", "   6", " 2,49",  0.00,  0.64})
Aadd(aRegQA1,{"NB5429", "   6", " 2,50",  0.00,  0.62})
Aadd(aRegQA1,{"NB5429", "   6", " 2,51",  0.00,  0.60})
Aadd(aRegQA1,{"NB5429", "   6", " 2,52",  0.00,  0.59})
Aadd(aRegQA1,{"NB5429", "   6", " 2,53",  0.00,  0.57})
Aadd(aRegQA1,{"NB5429", "   6", " 2,54",  0.00,  0.55})
Aadd(aRegQA1,{"NB5429", "   6", " 2,55",  0.00,  0.54})
Aadd(aRegQA1,{"NB5429", "   6", " 2,56",  0.00,  0.52})
Aadd(aRegQA1,{"NB5429", "   6", " 2,57",  0.00,  0.51})
Aadd(aRegQA1,{"NB5429", "   6", " 2,58",  0.00,  0.49})
Aadd(aRegQA1,{"NB5429", "   6", " 2,59",  0.00,  0.48})
Aadd(aRegQA1,{"NB5429", "   6", " 2,60",  0.00,  0.47})
Aadd(aRegQA1,{"NB5429", "   6", " 2,61",  0.00,  0.45})
Aadd(aRegQA1,{"NB5429", "   6", " 2,62",  0.00,  0.44})
Aadd(aRegQA1,{"NB5429", "   6", " 2,63",  0.00,  0.43})
Aadd(aRegQA1,{"NB5429", "   6", " 2,64",  0.00,  0.41})
Aadd(aRegQA1,{"NB5429", "   6", " 2,65",  0.00,  0.40})
Aadd(aRegQA1,{"NB5429", "   6", " 2,66",  0.00,  0.39})
Aadd(aRegQA1,{"NB5429", "   6", " 2,67",  0.00,  0.38})
Aadd(aRegQA1,{"NB5429", "   6", " 2,68",  0.00,  0.37})
Aadd(aRegQA1,{"NB5429", "   6", " 2,69",  0.00,  0.36})
Aadd(aRegQA1,{"NB5429", "   6", " 2,70",  0.00,  0.35})
Aadd(aRegQA1,{"NB5429", "   6", " 2,71",  0.00,  0.34})
Aadd(aRegQA1,{"NB5429", "   6", " 2,72",  0.00,  0.33})
Aadd(aRegQA1,{"NB5429", "   6", " 2,73",  0.00,  0.32})
Aadd(aRegQA1,{"NB5429", "   6", " 2,74",  0.00,  0.31})
Aadd(aRegQA1,{"NB5429", "   6", " 2,75",  0.00,  0.30})
Aadd(aRegQA1,{"NB5429", "   6", " 2,76",  0.00,  0.29})
Aadd(aRegQA1,{"NB5429", "   6", " 2,77",  0.00,  0.28})
Aadd(aRegQA1,{"NB5429", "   6", " 2,78",  0.00,  0.27})
Aadd(aRegQA1,{"NB5429", "   6", " 2,79",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   6", " 2,80",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   6", " 2,81",  0.00,  0.25})
Aadd(aRegQA1,{"NB5429", "   6", " 2,82",  0.00,  0.24})
Aadd(aRegQA1,{"NB5429", "   6", " 2,83",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   6", " 2,84",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   6", " 2,85",  0.00,  0.22})
Aadd(aRegQA1,{"NB5429", "   6", " 2,86",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   6", " 2,87",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   6", " 2,88",  0.00,  0.20})
Aadd(aRegQA1,{"NB5429", "   6", " 2,89",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   6", " 2,90",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   6", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "   6", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   6", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   6", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   6", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   6", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   6", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   6", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   6", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   6", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   6", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   6", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   6", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   6", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   6", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   6", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   6", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   6", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   6", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   6", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   6", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   6", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   6", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   6", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   6", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   6", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   6", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   6", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   6", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   6", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   6", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   6", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   6", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   6", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   6", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   6", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   6", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   6", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   6", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   6", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   6", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   6", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   6", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   6", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   6", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   6", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "   9", " 0,10", 46.20, 46.02})
Return(aRegQA1)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuEPD_2	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza Tabela para estimacao de porcentagem defeituo≥±±
±±≥			 ≥ sa do Lote 												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuEPD_2()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuEPD_2()
Local aRegQA1 := {}
Aadd(aRegQA1,{"NB5429", "   9", " 0,20", 42.43, 42.07})
Aadd(aRegQA1,{"NB5429", "   9", " 0,30", 38.71, 38.21})
Aadd(aRegQA1,{"NB5429", "   9", " 0,31", 38.34, 37.83})
Aadd(aRegQA1,{"NB5429", "   9", " 0,32", 37.98, 37.45})
Aadd(aRegQA1,{"NB5429", "   9", " 0,33", 37.62, 37.07})
Aadd(aRegQA1,{"NB5429", "   9", " 0,34", 37.25, 36.69})
Aadd(aRegQA1,{"NB5429", "   9", " 0,35", 36.88, 36.32})
Aadd(aRegQA1,{"NB5429", "   9", " 0,36", 36.52, 35.94})
Aadd(aRegQA1,{"NB5429", "   9", " 0,37", 36.16, 35.57})
Aadd(aRegQA1,{"NB5429", "   9", " 0,38", 35.79, 35.20})
Aadd(aRegQA1,{"NB5429", "   9", " 0,39", 35.42, 34.83})
Aadd(aRegQA1,{"NB5429", "   9", " 0,40", 35.06, 34.46})
Aadd(aRegQA1,{"NB5429", "   9", " 0,41", 34.71, 34.09})
Aadd(aRegQA1,{"NB5429", "   9", " 0,42", 34.35, 33.72})
Aadd(aRegQA1,{"NB5429", "   9", " 0,43", 34.00, 33.36})
Aadd(aRegQA1,{"NB5429", "   9", " 0,44", 33.64, 33.00})
Aadd(aRegQA1,{"NB5429", "   9", " 0,45", 33.29, 32.64})
Aadd(aRegQA1,{"NB5429", "   9", " 0,46", 32.94, 32.28})
Aadd(aRegQA1,{"NB5429", "   9", " 0,47", 32.58, 31.92})
Aadd(aRegQA1,{"NB5429", "   9", " 0,48", 32.23, 31.56})
Aadd(aRegQA1,{"NB5429", "   9", " 0,49", 31.87, 31.21})
Aadd(aRegQA1,{"NB5429", "   9", " 0,50", 31.52, 30.85})
Aadd(aRegQA1,{"NB5429", "   9", " 0,51", 31.18, 30.50})
Aadd(aRegQA1,{"NB5429", "   9", " 0,52", 30.83, 30.15})
Aadd(aRegQA1,{"NB5429", "   9", " 0,53", 30.49, 29.81})
Aadd(aRegQA1,{"NB5429", "   9", " 0,54", 30.15, 29.46})
Aadd(aRegQA1,{"NB5429", "   9", " 0,55", 29.81, 29.12})
Aadd(aRegQA1,{"NB5429", "   9", " 0,56", 29.46, 28.77})
Aadd(aRegQA1,{"NB5429", "   9", " 0,57", 29.12, 28.43})
Aadd(aRegQA1,{"NB5429", "   9", " 0,58", 23.78, 28.10})
Aadd(aRegQA1,{"NB5429", "   9", " 0,59", 28.43, 27.76})
Aadd(aRegQA1,{"NB5429", "   9", " 0,60", 28.09, 27.43})
Aadd(aRegQA1,{"NB5429", "   9", " 0,61", 27.76, 27.09})
Aadd(aRegQA1,{"NB5429", "   9", " 0,62", 27.43, 26.76})
Aadd(aRegQA1,{"NB5429", "   9", " 0,63", 27.11, 26.43})
Aadd(aRegQA1,{"NB5429", "   9", " 0,64", 26.78, 26.11})
Aadd(aRegQA1,{"NB5429", "   9", " 0,65", 26.45, 25.78})
Aadd(aRegQA1,{"NB5429", "   9", " 0,66", 26.12, 25.46})
Aadd(aRegQA1,{"NB5429", "   9", " 0,67", 25.79, 25.14})
Aadd(aRegQA1,{"NB5429", "   9", " 0,68", 25.47, 24.83})
Aadd(aRegQA1,{"NB5429", "   9", " 0,69", 25.14, 24.51})
Aadd(aRegQA1,{"NB5429", "   9", " 0,70", 24.81, 24.20})
Aadd(aRegQA1,{"NB5429", "   9", " 0,71", 24.50, 23.89})
Aadd(aRegQA1,{"NB5429", "   9", " 0,72", 24.19, 23.58})
Aadd(aRegQA1,{"NB5429", "   9", " 0,73", 23.87, 23.27})
Aadd(aRegQA1,{"NB5429", "   9", " 0,74", 23.56, 22.96})
Aadd(aRegQA1,{"NB5429", "   9", " 0,75", 23.25, 22.65})
Aadd(aRegQA1,{"NB5429", "   9", " 0,76", 22.94, 22.36})
Aadd(aRegQA1,{"NB5429", "   9", " 0,77", 22.63, 22.06})
Aadd(aRegQA1,{"NB5429", "   9", " 0,78", 22.31, 22.77})
Aadd(aRegQA1,{"NB5429", "   9", " 0,79", 22.00, 21.48})
Aadd(aRegQA1,{"NB5429", "   9", " 0,80", 21.69, 21.19})
Aadd(aRegQA1,{"NB5429", "   9", " 0,81", 21.40, 20.90})
Aadd(aRegQA1,{"NB5429", "   9", " 0,82", 21.10, 20.61})
Aadd(aRegQA1,{"NB5429", "   9", " 0,83", 20.81, 20.33})
Aadd(aRegQA1,{"NB5429", "   9", " 0,84", 20.52, 20.05})
Aadd(aRegQA1,{"NB5429", "   9", " 0,85", 20.22, 19.77})
Aadd(aRegQA1,{"NB5429", "   9", " 0,86", 19.93, 17.49})
Aadd(aRegQA1,{"NB5429", "   9", " 0,87", 19.64, 19.21})
Aadd(aRegQA1,{"NB5429", "   9", " 0,88", 19.35, 18.94})
Aadd(aRegQA1,{"NB5429", "   9", " 0,89", 19.05, 18.67})
Aadd(aRegQA1,{"NB5429", "   9", " 0,90", 18.76, 18.41})
Aadd(aRegQA1,{"NB5429", "   9", " 0,91", 18.49, 18.14})
Aadd(aRegQA1,{"NB5429", "   9", " 0,92", 18.21, 17.88})
Aadd(aRegQA1,{"NB5429", "   9", " 0,93", 17.94, 17.62})
Aadd(aRegQA1,{"NB5429", "   9", " 0,94", 17.66, 17.36})
Aadd(aRegQA1,{"NB5429", "   9", " 0,95", 17.39, 17.11})
Aadd(aRegQA1,{"NB5429", "   9", " 0,96", 17.12, 16.85})
Aadd(aRegQA1,{"NB5429", "   9", " 0,97", 16.84, 16.60})
Aadd(aRegQA1,{"NB5429", "   9", " 0,98", 16.57, 16.30})
Aadd(aRegQA1,{"NB5429", "   9", " 0,99", 16.29, 16.10})
Aadd(aRegQA1,{"NB5429", "   9", " 1,00", 16.02, 15.81})
Aadd(aRegQA1,{"NB5429", "   9", " 1,01", 15.77, 15.62})
Aadd(aRegQA1,{"NB5429", "   9", " 1,02", 15.51, 15.38})
Aadd(aRegQA1,{"NB5429", "   9", " 1,03", 15.26, 15.15})
Aadd(aRegQA1,{"NB5429", "   9", " 1,04", 15.00, 14.92})
Aadd(aRegQA1,{"NB5429", "   9", " 1,05", 14.75, 14.69})
Aadd(aRegQA1,{"NB5429", "   9", " 1,06", 14.50, 14.46})
Aadd(aRegQA1,{"NB5429", "   9", " 1,07", 14.24, 14.23})
Aadd(aRegQA1,{"NB5429", "   9", " 1,08", 13.99, 14.01})
Aadd(aRegQA1,{"NB5429", "   9", " 1,09", 13.73, 13.79})
Aadd(aRegQA1,{"NB5429", "   9", " 1,10", 13.48, 13.57})
Aadd(aRegQA1,{"NB5429", "   9", " 1,11", 13.25, 13.35})
Aadd(aRegQA1,{"NB5429", "   9", " 1,12", 13.02, 13.14})
Aadd(aRegQA1,{"NB5429", "   9", " 1,13", 12.79, 12.92})
Aadd(aRegQA1,{"NB5429", "   9", " 1,14", 12.56, 12.71})
Aadd(aRegQA1,{"NB5429", "   9", " 1,15", 12.33, 12.51})
Aadd(aRegQA1,{"NB5429", "   9", " 1,16", 12.10, 12.30})
Aadd(aRegQA1,{"NB5429", "   9", " 1,17", 11.87, 12.10})
Aadd(aRegQA1,{"NB5429", "   9", " 1,18", 11.64, 11.90})
Aadd(aRegQA1,{"NB5429", "   9", " 1,19", 11.41, 11.70})
Aadd(aRegQA1,{"NB5429", "   9", " 1,20", 11.18, 11.51})
Aadd(aRegQA1,{"NB5429", "   9", " 1,21", 10.97, 11.31})
Aadd(aRegQA1,{"NB5429", "   9", " 1,22", 10.76, 11.12})
Aadd(aRegQA1,{"NB5429", "   9", " 1,23", 10.56, 10.93})
Aadd(aRegQA1,{"NB5429", "   9", " 1,24", 10.35, 10.75})
Aadd(aRegQA1,{"NB5429", "   9", " 1,25", 10.14, 10.56})
Aadd(aRegQA1,{"NB5429", "   9", " 1,26",  9.93, 10.38})
Aadd(aRegQA1,{"NB5429", "   9", " 1,27",  9.72, 10.20})
Aadd(aRegQA1,{"NB5429", "   9", " 1,28",  9.52, 10.03})
Aadd(aRegQA1,{"NB5429", "   9", " 1,29",  9.31,  9.85})
Aadd(aRegQA1,{"NB5429", "   9", " 1,30",  9.10,  9.68})
Aadd(aRegQA1,{"NB5429", "   9", " 1,31",  8.92,  9.51})
Aadd(aRegQA1,{"NB5429", "   9", " 1,32",  8.73,  9.34})
Aadd(aRegQA1,{"NB5429", "   9", " 1,33",  8.54,  9.18})
Aadd(aRegQA1,{"NB5429", "   9", " 1,34",  8.36,  9.01})
Aadd(aRegQA1,{"NB5429", "   9", " 1,35",  8.18,  8.85})
Aadd(aRegQA1,{"NB5429", "   9", " 1,36",  7.99,  8.69})
Aadd(aRegQA1,{"NB5429", "   9", " 1,37",  7.80,  8.53})
Aadd(aRegQA1,{"NB5429", "   9", " 1,38",  7.62,  8.38})
Aadd(aRegQA1,{"NB5429", "   9", " 1,39",  7.44,  8.23})
Aadd(aRegQA1,{"NB5429", "   9", " 1,40",  7.25,  8.08})
Aadd(aRegQA1,{"NB5429", "   9", " 1,41",  7.09,  7.93})
Aadd(aRegQA1,{"NB5429", "   9", " 1,42",  6.93,  7.78})
Aadd(aRegQA1,{"NB5429", "   9", " 1,43",  6.76,  7.64})
Aadd(aRegQA1,{"NB5429", "   9", " 1,44",  6.60,  7.49})
Aadd(aRegQA1,{"NB5429", "   9", " 1,45",  6.44,  7.35})
Aadd(aRegQA1,{"NB5429", "   9", " 1,46",  6.28,  7.21})
Aadd(aRegQA1,{"NB5429", "   9", " 1,47",  6.12,  7.08})
Aadd(aRegQA1,{"NB5429", "   9", " 1,48",  5.95,  6.94})
Aadd(aRegQA1,{"NB5429", "   9", " 1,49",  5.79,  6.81})
Aadd(aRegQA1,{"NB5429", "   9", " 1,50",  5.63,  6.68})
Aadd(aRegQA1,{"NB5429", "   9", " 1,51",  5.49,  6.55})
Aadd(aRegQA1,{"NB5429", "   9", " 1,52",  5.35,  6.43})
Aadd(aRegQA1,{"NB5429", "   9", " 1,53",  5.22,  6.30})
Aadd(aRegQA1,{"NB5429", "   9", " 1,54",  5.08,  6.18})
Aadd(aRegQA1,{"NB5429", "   9", " 1,55",  4.94,  6.06})
Aadd(aRegQA1,{"NB5429", "   9", " 1,56",  4.80,  5.94})
Aadd(aRegQA1,{"NB5429", "   9", " 1,57",  4.66,  5.82})
Aadd(aRegQA1,{"NB5429", "   9", " 1,58",  4.53,  5.71})
Aadd(aRegQA1,{"NB5429", "   9", " 1,59",  4.39,  5.59})
Aadd(aRegQA1,{"NB5429", "   9", " 1,60",  4.25,  5.48})
Aadd(aRegQA1,{"NB5429", "   9", " 1,61",  4.13,  5.37})
Aadd(aRegQA1,{"NB5429", "   9", " 1,62",  4.02,  5.26})
Aadd(aRegQA1,{"NB5429", "   9", " 1,63",  3.90,  5.16})
Aadd(aRegQA1,{"NB5429", "   9", " 1,64",  3.79,  5.05})
Aadd(aRegQA1,{"NB5429", "   9", " 1,65",  3.67,  4.95})
Aadd(aRegQA1,{"NB5429", "   9", " 1,66",  3.55,  4.85})
Aadd(aRegQA1,{"NB5429", "   9", " 1,67",  3.44,  4.75})
Aadd(aRegQA1,{"NB5429", "   9", " 1,68",  3.32,  4.65})
Aadd(aRegQA1,{"NB5429", "   9", " 1,69",  3.21,  4.55})
Aadd(aRegQA1,{"NB5429", "   9", " 1,70",  3.09,  4.46})
Aadd(aRegQA1,{"NB5429", "   9", " 1,71",  3.00,  4.36})
Aadd(aRegQA1,{"NB5429", "   9", " 1,72",  2.90,  4.27})
Aadd(aRegQA1,{"NB5429", "   9", " 1,73",  2.81,  4.18})
Aadd(aRegQA1,{"NB5429", "   9", " 1,74",  2.71,  4.09})
Aadd(aRegQA1,{"NB5429", "   9", " 1,75",  2.62,  4.01})
Aadd(aRegQA1,{"NB5429", "   9", " 1,76",  2.53,  3.98})
Aadd(aRegQA1,{"NB5429", "   9", " 1,77",  2.43,  3.84})
Aadd(aRegQA1,{"NB5429", "   9", " 1,78",  2.34,  3.75})
Aadd(aRegQA1,{"NB5429", "   9", " 1,79",  2.24,  3.67})
Aadd(aRegQA1,{"NB5429", "   9", " 1,80",  2.15,  3.59})
Aadd(aRegQA1,{"NB5429", "   9", " 1,81",  2.08,  3.51})
Aadd(aRegQA1,{"NB5429", "   9", " 1,82",  2.00,  3.44})
Aadd(aRegQA1,{"NB5429", "   9", " 1,83",  1.93,  3.36})
Aadd(aRegQA1,{"NB5429", "   9", " 1,84",  1.86,  3.29})
Aadd(aRegQA1,{"NB5429", "   9", " 1,85",  1.78,  3.22})
Aadd(aRegQA1,{"NB5429", "   9", " 1,86",  1.71,  3.14})
Aadd(aRegQA1,{"NB5429", "   9", " 1,87",  1.65,  3.07})
Aadd(aRegQA1,{"NB5429", "   9", " 1,88",  1.58,  3.01})
Aadd(aRegQA1,{"NB5429", "   9", " 1,89",  1.50,  2.94})
Aadd(aRegQA1,{"NB5429", "   9", " 1,90",  1.42,  2.87})
Aadd(aRegQA1,{"NB5429", "   9", " 1,91",  1.35,  2.81})
Aadd(aRegQA1,{"NB5429", "   9", " 1,92",  1.29,  2.74})
Aadd(aRegQA1,{"NB5429", "   9", " 1,93",  1.24,  2.68})
Aadd(aRegQA1,{"NB5429", "   9", " 1,94",  1.18,  2.62})
Aadd(aRegQA1,{"NB5429", "   9", " 1,95",  1.13,  2.56})
Aadd(aRegQA1,{"NB5429", "   9", " 1,96",  1.07,  2.50})
Aadd(aRegQA1,{"NB5429", "   9", " 1,97",  1.01,  2.44})
Aadd(aRegQA1,{"NB5429", "   9", " 1,98",  0.97,  2.39})
Aadd(aRegQA1,{"NB5429", "   9", " 1,99",  0.92,  2.33})
Aadd(aRegQA1,{"NB5429", "   9", " 2,00",  0.87,  2.27})
Aadd(aRegQA1,{"NB5429", "   9", " 2,01",  0.83,  2.22})
Aadd(aRegQA1,{"NB5429", "   9", " 2,02",  0.77,  2.17})
Aadd(aRegQA1,{"NB5429", "   9", " 2,03",  0.75,  2.12})
Aadd(aRegQA1,{"NB5429", "   9", " 2,04",  0.71,  2.07})
Aadd(aRegQA1,{"NB5429", "   9", " 2,05",  0.67,  2.02})
Aadd(aRegQA1,{"NB5429", "   9", " 2,06",  0.63,  1.97})
Aadd(aRegQA1,{"NB5429", "   9", " 2,07",  0.61,  1.92})
Aadd(aRegQA1,{"NB5429", "   9", " 2,08",  0.58,  1.88})
Aadd(aRegQA1,{"NB5429", "   9", " 2,09",  0.54,  1.83})
Aadd(aRegQA1,{"NB5429", "   9", " 2,10",  0.50,  1.79})
Aadd(aRegQA1,{"NB5429", "   9", " 2,11",  0.47,  1.74})
Aadd(aRegQA1,{"NB5429", "   9", " 2,12",  0.44,  1.70})
Aadd(aRegQA1,{"NB5429", "   9", " 2,13",  0.42,  1.66})
Aadd(aRegQA1,{"NB5429", "   9", " 2,14",  0.40,  1.62})
Aadd(aRegQA1,{"NB5429", "   9", " 2,15",  0.38,  1.58})
Aadd(aRegQA1,{"NB5429", "   9", " 2,16",  0.36,  1.54})
Aadd(aRegQA1,{"NB5429", "   9", " 2,17",  0.34,  1.50})
Aadd(aRegQA1,{"NB5429", "   9", " 2,18",  0.32,  1.46})
Aadd(aRegQA1,{"NB5429", "   9", " 2,19",  0.29,  1.43})
Aadd(aRegQA1,{"NB5429", "   9", " 2,20",  0.27,  1.39})
Aadd(aRegQA1,{"NB5429", "   9", " 2,21",  0.25,  1.36})
Aadd(aRegQA1,{"NB5429", "   9", " 2,22",  0.24,  1.32})
Aadd(aRegQA1,{"NB5429", "   9", " 2,23",  0.22,  1.29})
Aadd(aRegQA1,{"NB5429", "   9", " 2,24",  0.20,  1.25})
Aadd(aRegQA1,{"NB5429", "   9", " 2,25",  0.19,  1.22})
Aadd(aRegQA1,{"NB5429", "   9", " 2,26",  0.18,  1.19})
Aadd(aRegQA1,{"NB5429", "   9", " 2,27",  0.17,  1.16})
Aadd(aRegQA1,{"NB5429", "   9", " 2,28",  0.15,  1.13})
Aadd(aRegQA1,{"NB5429", "   9", " 2,29",  0.14,  1.10})
Aadd(aRegQA1,{"NB5429", "   9", " 2,30",  0.13,  1.07})
Aadd(aRegQA1,{"NB5429", "   9", " 2,31",  0.12,  1.04})
Aadd(aRegQA1,{"NB5429", "   9", " 2,32",  0.11,  1.02})
Aadd(aRegQA1,{"NB5429", "   9", " 2,33",  0.10,  0.99})
Aadd(aRegQA1,{"NB5429", "   9", " 2,34",  0.09,  0.96})
Aadd(aRegQA1,{"NB5429", "   9", " 2,35",  0.09,  0.94})
Aadd(aRegQA1,{"NB5429", "   9", " 2,36",  0.08,  0.91})
Aadd(aRegQA1,{"NB5429", "   9", " 2,37",  0.07,  0.89})
Aadd(aRegQA1,{"NB5429", "   9", " 2,38",  0.07,  0.87})
Aadd(aRegQA1,{"NB5429", "   9", " 2,39",  0.06,  0.84})
Aadd(aRegQA1,{"NB5429", "   9", " 2,40",  0.06,  0.82})
Aadd(aRegQA1,{"NB5429", "   9", " 2,41",  0.05,  0.80})
Aadd(aRegQA1,{"NB5429", "   9", " 2,42",  0.05,  0.78})
Aadd(aRegQA1,{"NB5429", "   9", " 2,43",  0.05,  0.75})
Aadd(aRegQA1,{"NB5429", "   9", " 2,44",  0.04,  0.73})
Aadd(aRegQA1,{"NB5429", "   9", " 2,45",  0.04,  0.71})
Aadd(aRegQA1,{"NB5429", "   9", " 2,46",  0.04,  0.69})
Aadd(aRegQA1,{"NB5429", "   9", " 2,47",  0.03,  0.68})
Aadd(aRegQA1,{"NB5429", "   9", " 2,48",  0.03,  0.66})
Aadd(aRegQA1,{"NB5429", "   9", " 2,49",  0.03,  0.64})
Aadd(aRegQA1,{"NB5429", "   9", " 2,50",  0.02,  0.62})
Aadd(aRegQA1,{"NB5429", "   9", " 2,51",  0.02,  0.60})
Aadd(aRegQA1,{"NB5429", "   9", " 2,52",  0.02,  0.59})
Aadd(aRegQA1,{"NB5429", "   9", " 2,53",  0.02,  0.57})
Aadd(aRegQA1,{"NB5429", "   9", " 2,54",  0.01,  0.55})
Aadd(aRegQA1,{"NB5429", "   9", " 2,55",  0.01,  0.54})
Aadd(aRegQA1,{"NB5429", "   9", " 2,56",  0.01,  0.52})
Aadd(aRegQA1,{"NB5429", "   9", " 2,57",  0.01,  0.51})
Aadd(aRegQA1,{"NB5429", "   9", " 2,58",  0.01,  0.49})
Aadd(aRegQA1,{"NB5429", "   9", " 2,59",  0.01,  0.48})
Aadd(aRegQA1,{"NB5429", "   9", " 2,60",  0.00,  0.47})
Aadd(aRegQA1,{"NB5429", "   9", " 2,61",  0.00,  0.45})
Aadd(aRegQA1,{"NB5429", "   9", " 2,62",  0.00,  0.44})
Aadd(aRegQA1,{"NB5429", "   9", " 2,63",  0.00,  0.43})
Aadd(aRegQA1,{"NB5429", "   9", " 2,64",  0.00,  0.41})
Aadd(aRegQA1,{"NB5429", "   9", " 2,65",  0.00,  0.40})
Aadd(aRegQA1,{"NB5429", "   9", " 2,66",  0.00,  0.39})
Aadd(aRegQA1,{"NB5429", "   9", " 2,67",  0.00,  0.38})
Aadd(aRegQA1,{"NB5429", "   9", " 2,68",  0.00,  0.37})
Aadd(aRegQA1,{"NB5429", "   9", " 2,69",  0.00,  0.36})
Aadd(aRegQA1,{"NB5429", "   9", " 2,70",  0.00,  0.35})
Aadd(aRegQA1,{"NB5429", "   9", " 2,71",  0.00,  0.34})
Aadd(aRegQA1,{"NB5429", "   9", " 2,72",  0.00,  0.33})
Aadd(aRegQA1,{"NB5429", "   9", " 2,73",  0.00,  0.32})
Aadd(aRegQA1,{"NB5429", "   9", " 2,74",  0.00,  0.31})
Aadd(aRegQA1,{"NB5429", "   9", " 2,75",  0.00,  0.30})
Aadd(aRegQA1,{"NB5429", "   9", " 2,76",  0.00,  0.29})
Aadd(aRegQA1,{"NB5429", "   9", " 2,77",  0.00,  0.28})
Aadd(aRegQA1,{"NB5429", "   9", " 2,78",  0.00,  0.27})
Aadd(aRegQA1,{"NB5429", "   9", " 2,79",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   9", " 2,80",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "   9", " 2,81",  0.00,  0.25})
Aadd(aRegQA1,{"NB5429", "   9", " 2,82",  0.00,  0.24})
Aadd(aRegQA1,{"NB5429", "   9", " 2,83",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   9", " 2,84",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "   9", " 2,85",  0.00,  0.22})
Aadd(aRegQA1,{"NB5429", "   9", " 2,86",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   9", " 2,87",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "   9", " 2,88",  0.00,  0.20})
Aadd(aRegQA1,{"NB5429", "   9", " 2,89",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   9", " 2,90",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "   9", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "   9", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   9", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "   9", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   9", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "   9", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   9", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "   9", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   9", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "   9", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   9", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   9", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "   9", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   9", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "   9", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   9", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   9", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "   9", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   9", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   9", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "   9", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   9", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   9", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "   9", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   9", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   9", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   9", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "   9", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   9", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   9", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   9", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "   9", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   9", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   9", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   9", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   9", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "   9", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   9", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   9", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   9", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   9", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "   9", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "   9", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "   9", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "   9", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "   9", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  10", " 0,10", 46.20, 46.02})
Aadd(aRegQA1,{"NB5429", "  10", " 0,20", 42.43, 42.07})
Aadd(aRegQA1,{"NB5429", "  10", " 0,30", 38.71, 38.21})
Aadd(aRegQA1,{"NB5429", "  10", " 0,31", 38.34, 37.83})
Aadd(aRegQA1,{"NB5429", "  10", " 0,32", 37.98, 37.45})
Aadd(aRegQA1,{"NB5429", "  10", " 0,33", 37.62, 37.07})
Aadd(aRegQA1,{"NB5429", "  10", " 0,34", 37.25, 36.69})
Aadd(aRegQA1,{"NB5429", "  10", " 0,35", 36.88, 36.32})
Aadd(aRegQA1,{"NB5429", "  10", " 0,36", 36.52, 35.94})
Aadd(aRegQA1,{"NB5429", "  10", " 0,37", 36.16, 35.57})
Aadd(aRegQA1,{"NB5429", "  10", " 0,38", 35.79, 35.20})
Aadd(aRegQA1,{"NB5429", "  10", " 0,39", 35.42, 34.83})
Aadd(aRegQA1,{"NB5429", "  10", " 0,40", 35.06, 34.46})
Aadd(aRegQA1,{"NB5429", "  10", " 0,41", 34.71, 34.09})
Aadd(aRegQA1,{"NB5429", "  10", " 0,42", 34.35, 33.72})
Aadd(aRegQA1,{"NB5429", "  10", " 0,43", 34.00, 33.36})
Aadd(aRegQA1,{"NB5429", "  10", " 0,44", 33.64, 33.00})
Aadd(aRegQA1,{"NB5429", "  10", " 0,45", 33.29, 32.64})
Aadd(aRegQA1,{"NB5429", "  10", " 0,46", 32.94, 32.28})
Aadd(aRegQA1,{"NB5429", "  10", " 0,47", 32.58, 31.92})
Aadd(aRegQA1,{"NB5429", "  10", " 0,48", 32.23, 31.56})
Aadd(aRegQA1,{"NB5429", "  10", " 0,49", 31.87, 31.21})
Aadd(aRegQA1,{"NB5429", "  10", " 0,50", 31.52, 30.85})
Aadd(aRegQA1,{"NB5429", "  10", " 0,51", 31.18, 30.50})
Aadd(aRegQA1,{"NB5429", "  10", " 0,52", 30.83, 30.15})
Aadd(aRegQA1,{"NB5429", "  10", " 0,53", 30.49, 29.81})
Aadd(aRegQA1,{"NB5429", "  10", " 0,54", 30.15, 29.46})
Aadd(aRegQA1,{"NB5429", "  10", " 0,55", 29.81, 29.12})
Aadd(aRegQA1,{"NB5429", "  10", " 0,56", 29.46, 28.77})
Aadd(aRegQA1,{"NB5429", "  10", " 0,57", 29.12, 28.43})
Aadd(aRegQA1,{"NB5429", "  10", " 0,58", 23.78, 28.10})
Aadd(aRegQA1,{"NB5429", "  10", " 0,59", 28.43, 27.76})
Aadd(aRegQA1,{"NB5429", "  10", " 0,60", 28.09, 27.43})
Aadd(aRegQA1,{"NB5429", "  10", " 0,61", 27.76, 27.09})
Aadd(aRegQA1,{"NB5429", "  10", " 0,62", 27.43, 26.76})
Aadd(aRegQA1,{"NB5429", "  10", " 0,63", 27.11, 26.43})
Aadd(aRegQA1,{"NB5429", "  10", " 0,64", 26.78, 26.11})
Aadd(aRegQA1,{"NB5429", "  10", " 0,65", 26.45, 25.78})
Aadd(aRegQA1,{"NB5429", "  10", " 0,66", 26.12, 25.46})
Aadd(aRegQA1,{"NB5429", "  10", " 0,67", 25.79, 25.14})
Aadd(aRegQA1,{"NB5429", "  10", " 0,68", 25.47, 24.83})
Aadd(aRegQA1,{"NB5429", "  10", " 0,69", 25.14, 24.51})
Aadd(aRegQA1,{"NB5429", "  10", " 0,70", 24.81, 24.20})
Aadd(aRegQA1,{"NB5429", "  10", " 0,71", 24.50, 23.89})
Aadd(aRegQA1,{"NB5429", "  10", " 0,72", 24.19, 23.58})
Aadd(aRegQA1,{"NB5429", "  10", " 0,73", 23.87, 23.27})
Aadd(aRegQA1,{"NB5429", "  10", " 0,74", 23.56, 22.96})
Aadd(aRegQA1,{"NB5429", "  10", " 0,75", 23.25, 22.65})
Aadd(aRegQA1,{"NB5429", "  10", " 0,76", 22.94, 22.36})
Aadd(aRegQA1,{"NB5429", "  10", " 0,77", 22.63, 22.06})
Aadd(aRegQA1,{"NB5429", "  10", " 0,78", 22.31, 22.77})
Aadd(aRegQA1,{"NB5429", "  10", " 0,79", 22.00, 21.48})
Aadd(aRegQA1,{"NB5429", "  10", " 0,80", 21.69, 21.19})
Aadd(aRegQA1,{"NB5429", "  10", " 0,81", 21.40, 20.90})
Aadd(aRegQA1,{"NB5429", "  10", " 0,82", 21.10, 20.61})
Aadd(aRegQA1,{"NB5429", "  10", " 0,83", 20.81, 20.33})
Aadd(aRegQA1,{"NB5429", "  10", " 0,84", 20.52, 20.05})
Aadd(aRegQA1,{"NB5429", "  10", " 0,85", 20.22, 19.77})
Aadd(aRegQA1,{"NB5429", "  10", " 0,86", 19.93, 17.49})
Aadd(aRegQA1,{"NB5429", "  10", " 0,87", 19.64, 19.21})
Aadd(aRegQA1,{"NB5429", "  10", " 0,88", 19.35, 18.94})
Aadd(aRegQA1,{"NB5429", "  10", " 0,89", 19.05, 18.67})
Aadd(aRegQA1,{"NB5429", "  10", " 0,90", 18.76, 18.41})
Aadd(aRegQA1,{"NB5429", "  10", " 0,91", 18.49, 18.14})
Aadd(aRegQA1,{"NB5429", "  10", " 0,92", 18.21, 17.88})
Aadd(aRegQA1,{"NB5429", "  10", " 0,93", 17.94, 17.62})
Aadd(aRegQA1,{"NB5429", "  10", " 0,94", 17.66, 17.36})
Aadd(aRegQA1,{"NB5429", "  10", " 0,95", 17.39, 17.11})
Aadd(aRegQA1,{"NB5429", "  10", " 0,96", 17.12, 16.85})
Aadd(aRegQA1,{"NB5429", "  10", " 0,97", 16.84, 16.60})
Aadd(aRegQA1,{"NB5429", "  10", " 0,98", 16.57, 16.30})
Aadd(aRegQA1,{"NB5429", "  10", " 0,99", 16.29, 16.10})
Aadd(aRegQA1,{"NB5429", "  10", " 1,00", 16.02, 15.81})
Aadd(aRegQA1,{"NB5429", "  10", " 1,01", 15.77, 15.62})
Aadd(aRegQA1,{"NB5429", "  10", " 1,02", 15.51, 15.38})
Aadd(aRegQA1,{"NB5429", "  10", " 1,03", 15.26, 15.15})
Aadd(aRegQA1,{"NB5429", "  10", " 1,04", 15.00, 14.92})
Aadd(aRegQA1,{"NB5429", "  10", " 1,05", 14.75, 14.69})
Aadd(aRegQA1,{"NB5429", "  10", " 1,06", 14.50, 14.46})
Aadd(aRegQA1,{"NB5429", "  10", " 1,07", 14.24, 14.23})
Aadd(aRegQA1,{"NB5429", "  10", " 1,08", 13.99, 14.01})
Aadd(aRegQA1,{"NB5429", "  10", " 1,09", 13.73, 13.79})
Aadd(aRegQA1,{"NB5429", "  10", " 1,10", 13.48, 13.57})
Aadd(aRegQA1,{"NB5429", "  10", " 1,11", 13.25, 13.35})
Aadd(aRegQA1,{"NB5429", "  10", " 1,12", 13.02, 13.14})
Aadd(aRegQA1,{"NB5429", "  10", " 1,13", 12.79, 12.92})
Aadd(aRegQA1,{"NB5429", "  10", " 1,14", 12.56, 12.71})
Aadd(aRegQA1,{"NB5429", "  10", " 1,15", 12.33, 12.51})
Aadd(aRegQA1,{"NB5429", "  10", " 1,16", 12.10, 12.30})
Aadd(aRegQA1,{"NB5429", "  10", " 1,17", 11.87, 12.10})
Aadd(aRegQA1,{"NB5429", "  10", " 1,18", 11.64, 11.90})
Aadd(aRegQA1,{"NB5429", "  10", " 1,19", 11.41, 11.70})
Aadd(aRegQA1,{"NB5429", "  10", " 1,20", 11.18, 11.51})
Aadd(aRegQA1,{"NB5429", "  10", " 1,21", 10.97, 11.31})
Aadd(aRegQA1,{"NB5429", "  10", " 1,22", 10.76, 11.12})
Aadd(aRegQA1,{"NB5429", "  10", " 1,23", 10.56, 10.93})
Aadd(aRegQA1,{"NB5429", "  10", " 1,24", 10.35, 10.75})
Aadd(aRegQA1,{"NB5429", "  10", " 1,25", 10.14, 10.56})
Aadd(aRegQA1,{"NB5429", "  10", " 1,26",  9.93, 10.38})
Aadd(aRegQA1,{"NB5429", "  10", " 1,27",  9.72, 10.20})
Aadd(aRegQA1,{"NB5429", "  10", " 1,28",  9.52, 10.03})
Aadd(aRegQA1,{"NB5429", "  10", " 1,29",  9.31,  9.85})
Aadd(aRegQA1,{"NB5429", "  10", " 1,30",  9.10,  9.68})
Aadd(aRegQA1,{"NB5429", "  10", " 1,31",  8.92,  9.51})
Aadd(aRegQA1,{"NB5429", "  10", " 1,32",  8.73,  9.34})
Aadd(aRegQA1,{"NB5429", "  10", " 1,33",  8.54,  9.18})
Aadd(aRegQA1,{"NB5429", "  10", " 1,34",  8.36,  9.01})
Aadd(aRegQA1,{"NB5429", "  10", " 1,35",  8.18,  8.85})
Aadd(aRegQA1,{"NB5429", "  10", " 1,36",  7.99,  8.69})
Aadd(aRegQA1,{"NB5429", "  10", " 1,37",  7.80,  8.53})
Aadd(aRegQA1,{"NB5429", "  10", " 1,38",  7.62,  8.38})
Aadd(aRegQA1,{"NB5429", "  10", " 1,39",  7.44,  8.23})
Aadd(aRegQA1,{"NB5429", "  10", " 1,40",  7.25,  8.08})
Aadd(aRegQA1,{"NB5429", "  10", " 1,41",  7.09,  7.93})
Aadd(aRegQA1,{"NB5429", "  10", " 1,42",  6.93,  7.78})
Aadd(aRegQA1,{"NB5429", "  10", " 1,43",  6.76,  7.64})
Aadd(aRegQA1,{"NB5429", "  10", " 1,44",  6.60,  7.49})
Aadd(aRegQA1,{"NB5429", "  10", " 1,45",  6.44,  7.35})
Aadd(aRegQA1,{"NB5429", "  10", " 1,46",  6.28,  7.21})
Aadd(aRegQA1,{"NB5429", "  10", " 1,47",  6.12,  7.08})
Aadd(aRegQA1,{"NB5429", "  10", " 1,48",  5.95,  6.94})
Aadd(aRegQA1,{"NB5429", "  10", " 1,49",  5.79,  6.81})
Aadd(aRegQA1,{"NB5429", "  10", " 1,50",  5.63,  6.68})
Aadd(aRegQA1,{"NB5429", "  10", " 1,51",  5.49,  6.55})
Aadd(aRegQA1,{"NB5429", "  10", " 1,52",  5.35,  6.43})
Aadd(aRegQA1,{"NB5429", "  10", " 1,53",  5.22,  6.30})
Aadd(aRegQA1,{"NB5429", "  10", " 1,54",  5.08,  6.18})
Aadd(aRegQA1,{"NB5429", "  10", " 1,55",  4.94,  6.06})
Aadd(aRegQA1,{"NB5429", "  10", " 1,56",  4.80,  5.94})
Aadd(aRegQA1,{"NB5429", "  10", " 1,57",  4.66,  5.82})
Aadd(aRegQA1,{"NB5429", "  10", " 1,58",  4.53,  5.71})
Aadd(aRegQA1,{"NB5429", "  10", " 1,59",  4.39,  5.59})
Aadd(aRegQA1,{"NB5429", "  10", " 1,60",  4.25,  5.48})
Aadd(aRegQA1,{"NB5429", "  10", " 1,61",  4.13,  5.37})
Aadd(aRegQA1,{"NB5429", "  10", " 1,62",  4.02,  5.26})
Aadd(aRegQA1,{"NB5429", "  10", " 1,63",  3.90,  5.16})
Aadd(aRegQA1,{"NB5429", "  10", " 1,64",  3.79,  5.05})
Aadd(aRegQA1,{"NB5429", "  10", " 1,65",  3.67,  4.95})
Aadd(aRegQA1,{"NB5429", "  10", " 1,66",  3.55,  4.85})
Aadd(aRegQA1,{"NB5429", "  10", " 1,67",  3.44,  4.75})
Aadd(aRegQA1,{"NB5429", "  10", " 1,68",  3.32,  4.65})
Aadd(aRegQA1,{"NB5429", "  10", " 1,69",  3.21,  4.55})
Aadd(aRegQA1,{"NB5429", "  10", " 1,70",  3.09,  4.46})
Aadd(aRegQA1,{"NB5429", "  10", " 1,71",  3.00,  4.36})
Aadd(aRegQA1,{"NB5429", "  10", " 1,72",  2.90,  4.27})
Aadd(aRegQA1,{"NB5429", "  10", " 1,73",  2.81,  4.18})
Aadd(aRegQA1,{"NB5429", "  10", " 1,74",  2.71,  4.09})
Aadd(aRegQA1,{"NB5429", "  10", " 1,75",  2.62,  4.01})
Aadd(aRegQA1,{"NB5429", "  10", " 1,76",  2.53,  3.98})
Aadd(aRegQA1,{"NB5429", "  10", " 1,77",  2.43,  3.84})
Aadd(aRegQA1,{"NB5429", "  10", " 1,78",  2.34,  3.75})
Aadd(aRegQA1,{"NB5429", "  10", " 1,79",  2.24,  3.67})
Aadd(aRegQA1,{"NB5429", "  10", " 1,80",  2.15,  3.59})
Aadd(aRegQA1,{"NB5429", "  10", " 1,81",  2.08,  3.51})
Aadd(aRegQA1,{"NB5429", "  10", " 1,82",  2.00,  3.44})
Aadd(aRegQA1,{"NB5429", "  10", " 1,83",  1.93,  3.36})
Aadd(aRegQA1,{"NB5429", "  10", " 1,84",  1.86,  3.29})
Aadd(aRegQA1,{"NB5429", "  10", " 1,85",  1.78,  3.22})
Aadd(aRegQA1,{"NB5429", "  10", " 1,86",  1.71,  3.14})
Aadd(aRegQA1,{"NB5429", "  10", " 1,87",  1.65,  3.07})
Aadd(aRegQA1,{"NB5429", "  10", " 1,88",  1.58,  3.01})
Aadd(aRegQA1,{"NB5429", "  10", " 1,89",  1.50,  2.94})
Aadd(aRegQA1,{"NB5429", "  10", " 1,90",  1.42,  2.87})
Aadd(aRegQA1,{"NB5429", "  10", " 1,91",  1.35,  2.81})
Aadd(aRegQA1,{"NB5429", "  10", " 1,92",  1.29,  2.74})
Aadd(aRegQA1,{"NB5429", "  10", " 1,93",  1.24,  2.68})
Aadd(aRegQA1,{"NB5429", "  10", " 1,94",  1.18,  2.62})
Aadd(aRegQA1,{"NB5429", "  10", " 1,95",  1.13,  2.56})
Aadd(aRegQA1,{"NB5429", "  10", " 1,96",  1.07,  2.50})
Aadd(aRegQA1,{"NB5429", "  10", " 1,97",  1.01,  2.44})
Aadd(aRegQA1,{"NB5429", "  10", " 1,98",  0.97,  2.39})
Aadd(aRegQA1,{"NB5429", "  10", " 1,99",  0.92,  2.33})
Aadd(aRegQA1,{"NB5429", "  10", " 2,00",  0.87,  2.27})
Aadd(aRegQA1,{"NB5429", "  10", " 2,01",  0.83,  2.22})
Aadd(aRegQA1,{"NB5429", "  10", " 2,02",  0.77,  2.17})
Aadd(aRegQA1,{"NB5429", "  10", " 2,03",  0.75,  2.12})
Aadd(aRegQA1,{"NB5429", "  10", " 2,04",  0.71,  2.07})
Aadd(aRegQA1,{"NB5429", "  10", " 2,05",  0.67,  2.02})
Aadd(aRegQA1,{"NB5429", "  10", " 2,06",  0.63,  1.97})
Aadd(aRegQA1,{"NB5429", "  10", " 2,07",  0.61,  1.92})
Aadd(aRegQA1,{"NB5429", "  10", " 2,08",  0.58,  1.88})
Aadd(aRegQA1,{"NB5429", "  10", " 2,09",  0.54,  1.83})
Aadd(aRegQA1,{"NB5429", "  10", " 2,10",  0.50,  1.79})
Aadd(aRegQA1,{"NB5429", "  10", " 2,11",  0.47,  1.74})
Aadd(aRegQA1,{"NB5429", "  10", " 2,12",  0.44,  1.70})
Aadd(aRegQA1,{"NB5429", "  10", " 2,13",  0.42,  1.66})
Aadd(aRegQA1,{"NB5429", "  10", " 2,14",  0.40,  1.62})
Aadd(aRegQA1,{"NB5429", "  10", " 2,15",  0.38,  1.58})
Aadd(aRegQA1,{"NB5429", "  10", " 2,16",  0.36,  1.54})
Aadd(aRegQA1,{"NB5429", "  10", " 2,17",  0.34,  1.50})
Aadd(aRegQA1,{"NB5429", "  10", " 2,18",  0.32,  1.46})
Aadd(aRegQA1,{"NB5429", "  10", " 2,19",  0.29,  1.43})
Aadd(aRegQA1,{"NB5429", "  10", " 2,20",  0.27,  1.39})
Aadd(aRegQA1,{"NB5429", "  10", " 2,21",  0.25,  1.36})
Aadd(aRegQA1,{"NB5429", "  10", " 2,22",  0.24,  1.32})
Aadd(aRegQA1,{"NB5429", "  10", " 2,23",  0.22,  1.29})
Aadd(aRegQA1,{"NB5429", "  10", " 2,24",  0.20,  1.25})
Aadd(aRegQA1,{"NB5429", "  10", " 2,25",  0.19,  1.22})
Aadd(aRegQA1,{"NB5429", "  10", " 2,26",  0.18,  1.19})
Aadd(aRegQA1,{"NB5429", "  10", " 2,27",  0.17,  1.16})
Aadd(aRegQA1,{"NB5429", "  10", " 2,28",  0.15,  1.13})
Aadd(aRegQA1,{"NB5429", "  10", " 2,29",  0.14,  1.10})
Aadd(aRegQA1,{"NB5429", "  10", " 2,30",  0.13,  1.07})
Aadd(aRegQA1,{"NB5429", "  10", " 2,31",  0.12,  1.04})
Aadd(aRegQA1,{"NB5429", "  10", " 2,32",  0.11,  1.02})
Aadd(aRegQA1,{"NB5429", "  10", " 2,33",  0.10,  0.99})
Aadd(aRegQA1,{"NB5429", "  10", " 2,34",  0.09,  0.96})
Aadd(aRegQA1,{"NB5429", "  10", " 2,35",  0.09,  0.94})
Aadd(aRegQA1,{"NB5429", "  10", " 2,36",  0.08,  0.91})
Aadd(aRegQA1,{"NB5429", "  10", " 2,37",  0.07,  0.89})
Aadd(aRegQA1,{"NB5429", "  10", " 2,38",  0.07,  0.87})
Aadd(aRegQA1,{"NB5429", "  10", " 2,39",  0.06,  0.84})
Aadd(aRegQA1,{"NB5429", "  10", " 2,40",  0.06,  0.82})
Aadd(aRegQA1,{"NB5429", "  10", " 2,41",  0.05,  0.80})
Aadd(aRegQA1,{"NB5429", "  10", " 2,42",  0.05,  0.78})
Aadd(aRegQA1,{"NB5429", "  10", " 2,43",  0.05,  0.75})
Aadd(aRegQA1,{"NB5429", "  10", " 2,44",  0.04,  0.73})
Aadd(aRegQA1,{"NB5429", "  10", " 2,45",  0.04,  0.71})
Aadd(aRegQA1,{"NB5429", "  10", " 2,46",  0.04,  0.69})
Aadd(aRegQA1,{"NB5429", "  10", " 2,47",  0.03,  0.68})
Aadd(aRegQA1,{"NB5429", "  10", " 2,48",  0.03,  0.66})
Aadd(aRegQA1,{"NB5429", "  10", " 2,49",  0.03,  0.64})
Aadd(aRegQA1,{"NB5429", "  10", " 2,50",  0.02,  0.62})
Aadd(aRegQA1,{"NB5429", "  10", " 2,51",  0.02,  0.60})
Aadd(aRegQA1,{"NB5429", "  10", " 2,52",  0.02,  0.59})
Aadd(aRegQA1,{"NB5429", "  10", " 2,53",  0.02,  0.57})
Aadd(aRegQA1,{"NB5429", "  10", " 2,54",  0.01,  0.55})
Aadd(aRegQA1,{"NB5429", "  10", " 2,55",  0.01,  0.54})
Aadd(aRegQA1,{"NB5429", "  10", " 2,56",  0.01,  0.52})
Aadd(aRegQA1,{"NB5429", "  10", " 2,57",  0.01,  0.51})
Aadd(aRegQA1,{"NB5429", "  10", " 2,58",  0.01,  0.49})
Aadd(aRegQA1,{"NB5429", "  10", " 2,59",  0.01,  0.48})
Aadd(aRegQA1,{"NB5429", "  10", " 2,60",  0.00,  0.47})
Aadd(aRegQA1,{"NB5429", "  10", " 2,61",  0.00,  0.45})
Aadd(aRegQA1,{"NB5429", "  10", " 2,62",  0.00,  0.44})
Aadd(aRegQA1,{"NB5429", "  10", " 2,63",  0.00,  0.43})
Aadd(aRegQA1,{"NB5429", "  10", " 2,64",  0.00,  0.41})
Aadd(aRegQA1,{"NB5429", "  10", " 2,65",  0.00,  0.40})
Aadd(aRegQA1,{"NB5429", "  10", " 2,66",  0.00,  0.39})
Aadd(aRegQA1,{"NB5429", "  10", " 2,67",  0.00,  0.38})
Aadd(aRegQA1,{"NB5429", "  10", " 2,68",  0.00,  0.37})
Aadd(aRegQA1,{"NB5429", "  10", " 2,69",  0.00,  0.36})
Aadd(aRegQA1,{"NB5429", "  10", " 2,70",  0.00,  0.35})
Aadd(aRegQA1,{"NB5429", "  10", " 2,71",  0.00,  0.34})
Aadd(aRegQA1,{"NB5429", "  10", " 2,72",  0.00,  0.33})
Aadd(aRegQA1,{"NB5429", "  10", " 2,73",  0.00,  0.32})
Aadd(aRegQA1,{"NB5429", "  10", " 2,74",  0.00,  0.31})
Aadd(aRegQA1,{"NB5429", "  10", " 2,75",  0.00,  0.30})
Aadd(aRegQA1,{"NB5429", "  10", " 2,76",  0.00,  0.29})
Aadd(aRegQA1,{"NB5429", "  10", " 2,77",  0.00,  0.28})
Aadd(aRegQA1,{"NB5429", "  10", " 2,78",  0.00,  0.27})
Aadd(aRegQA1,{"NB5429", "  10", " 2,79",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "  10", " 2,80",  0.00,  0.26})
Aadd(aRegQA1,{"NB5429", "  10", " 2,81",  0.00,  0.25})
Aadd(aRegQA1,{"NB5429", "  10", " 2,82",  0.00,  0.24})
Aadd(aRegQA1,{"NB5429", "  10", " 2,83",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "  10", " 2,84",  0.00,  0.23})
Aadd(aRegQA1,{"NB5429", "  10", " 2,85",  0.00,  0.22})
Aadd(aRegQA1,{"NB5429", "  10", " 2,86",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "  10", " 2,87",  0.00,  0.21})
Aadd(aRegQA1,{"NB5429", "  10", " 2,88",  0.00,  0.20})
Aadd(aRegQA1,{"NB5429", "  10", " 2,89",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "  10", " 2,90",  0.00,  0.19})
Aadd(aRegQA1,{"NB5429", "  10", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "  10", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "  10", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "  10", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "  10", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "  10", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "  10", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "  10", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "  10", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "  10", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  10", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  10", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  10", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "  10", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "  10", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  10", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  10", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  10", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  10", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  10", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  10", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  10", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  10", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  10", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  10", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  10", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  10", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  10", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  10", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  10", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  10", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  10", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  10", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  10", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  10", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  10", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  10", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  10", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  10", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  10", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  10", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  10", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  10", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  10", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  10", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  10", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  13", " 0,10", 46.13, 46.02})
Aadd(aRegQA1,{"NB5429", "  13", " 0,20", 42.29, 42.07})
Aadd(aRegQA1,{"NB5429", "  13", " 0,30", 38.51, 38.21})
Aadd(aRegQA1,{"NB5429", "  13", " 0,31", 38.14, 37.83})
Aadd(aRegQA1,{"NB5429", "  13", " 0,32", 37.77, 37.45})
Aadd(aRegQA1,{"NB5429", "  13", " 0,33", 37.40, 37.07})
Aadd(aRegQA1,{"NB5429", "  13", " 0,34", 37.03, 36.69})
Aadd(aRegQA1,{"NB5429", "  13", " 0,35", 36.66, 36.32})
Aadd(aRegQA1,{"NB5429", "  13", " 0,36", 36.30, 35.94})
Aadd(aRegQA1,{"NB5429", "  13", " 0,37", 35.93, 35.57})
Aadd(aRegQA1,{"NB5429", "  13", " 0,38", 35.56, 35.20})
Aadd(aRegQA1,{"NB5429", "  13", " 0,39", 35.19, 34.83})
Aadd(aRegQA1,{"NB5429", "  13", " 0,40", 34.82, 34.46})
Aadd(aRegQA1,{"NB5429", "  13", " 0,41", 34.46, 34.09})
Aadd(aRegQA1,{"NB5429", "  13", " 0,42", 34.11, 33.72})
Aadd(aRegQA1,{"NB5429", "  13", " 0,43", 33.75, 33.36})
Aadd(aRegQA1,{"NB5429", "  13", " 0,44", 33.39, 33.00})
Aadd(aRegQA1,{"NB5429", "  13", " 0,45", 33.03, 32.64})
Aadd(aRegQA1,{"NB5429", "  13", " 0,46", 32.67, 32.28})
Aadd(aRegQA1,{"NB5429", "  13", " 0,47", 32.32, 31.92})
Aadd(aRegQA1,{"NB5429", "  13", " 0,48", 31.95, 31.56})
Aadd(aRegQA1,{"NB5429", "  13", " 0,49", 31.61, 31.21})
Aadd(aRegQA1,{"NB5429", "  13", " 0,50", 31.25, 30.85})
Aadd(aRegQA1,{"NB5429", "  13", " 0,51", 30.91, 30.50})
Aadd(aRegQA1,{"NB5429", "  13", " 0,52", 30.56, 30.15})
Aadd(aRegQA1,{"NB5429", "  13", " 0,53", 30.22, 29.81})
Aadd(aRegQA1,{"NB5429", "  13", " 0,54", 29.88, 29.46})
Aadd(aRegQA1,{"NB5429", "  13", " 0,55", 29.53, 29.12})
Aadd(aRegQA1,{"NB5429", "  13", " 0,56", 29.19, 28.77})
Aadd(aRegQA1,{"NB5429", "  13", " 0,57", 28.84, 28.43})
Aadd(aRegQA1,{"NB5429", "  13", " 0,58", 28.52, 28.10})
Aadd(aRegQA1,{"NB5429", "  13", " 0,59", 28.16, 27.76})
Aadd(aRegQA1,{"NB5429", "  13", " 0,60", 27.82, 27.43})
Aadd(aRegQA1,{"NB5429", "  13", " 0,61", 27.49, 27.09})
Aadd(aRegQA1,{"NB5429", "  13", " 0,62", 27.17, 26.76})
Aadd(aRegQA1,{"NB5429", "  13", " 0,63", 26.83, 26.43})
Aadd(aRegQA1,{"NB5429", "  13", " 0,64", 26.51, 26.11})
Aadd(aRegQA1,{"NB5429", "  13", " 0,65", 26.18, 25.78})
Aadd(aRegQA1,{"NB5429", "  13", " 0,66", 25.85, 25.46})
Aadd(aRegQA1,{"NB5429", "  13", " 0,67", 25.53, 25.14})
Aadd(aRegQA1,{"NB5429", "  13", " 0,68", 25.20, 24.83})
Aadd(aRegQA1,{"NB5429", "  13", " 0,69", 24.88, 24.51})
Aadd(aRegQA1,{"NB5429", "  13", " 0,70", 24.55, 24.20})
Aadd(aRegQA1,{"NB5429", "  13", " 0,71", 24.24, 23.89})
Aadd(aRegQA1,{"NB5429", "  13", " 0,72", 23.93, 23.58})
Aadd(aRegQA1,{"NB5429", "  13", " 0,73", 23.62, 23.27})
Aadd(aRegQA1,{"NB5429", "  13", " 0,74", 23.31, 22.96})
Aadd(aRegQA1,{"NB5429", "  13", " 0,75", 23.00, 22.65})
Aadd(aRegQA1,{"NB5429", "  13", " 0,76", 22.70, 22.36})
Aadd(aRegQA1,{"NB5429", "  13", " 0,77", 22.39, 22.06})
Aadd(aRegQA1,{"NB5429", "  13", " 0,78", 22.09, 22.77})
Aadd(aRegQA1,{"NB5429", "  13", " 0,79", 21.78, 21.48})
Aadd(aRegQA1,{"NB5429", "  13", " 0,80", 21.47, 21.19})
Aadd(aRegQA1,{"NB5429", "  13", " 0,81", 21.18, 20.90})
Aadd(aRegQA1,{"NB5429", "  13", " 0,82", 20.89, 20.61})
Aadd(aRegQA1,{"NB5429", "  13", " 0,83", 20.60, 20.33})
Aadd(aRegQA1,{"NB5429", "  13", " 0,84", 20.31, 20.05})
Aadd(aRegQA1,{"NB5429", "  13", " 0,85", 20.02, 19.77})
Aadd(aRegQA1,{"NB5429", "  13", " 0,86", 19.74, 17.49})
Aadd(aRegQA1,{"NB5429", "  13", " 0,87", 19.45, 19.21})
Aadd(aRegQA1,{"NB5429", "  13", " 0,88", 19.17, 18.94})
Aadd(aRegQA1,{"NB5429", "  13", " 0,89", 18.88, 18.67})
Aadd(aRegQA1,{"NB5429", "  13", " 0,90", 18.59, 18.41})
Aadd(aRegQA1,{"NB5429", "  13", " 0,91", 18.32, 18.14})
Aadd(aRegQA1,{"NB5429", "  13", " 0,92", 18.06, 17.88})
Aadd(aRegQA1,{"NB5429", "  13", " 0,93", 17.79, 17.62})
Aadd(aRegQA1,{"NB5429", "  13", " 0,94", 17.52, 17.36})
Aadd(aRegQA1,{"NB5429", "  13", " 0,95", 17.25, 17.11})
Aadd(aRegQA1,{"NB5429", "  13", " 0,96", 16.99, 16.85})
Aadd(aRegQA1,{"NB5429", "  13", " 0,97", 16.72, 16.60})
Aadd(aRegQA1,{"NB5429", "  13", " 0,98", 16.45, 16.30})
Aadd(aRegQA1,{"NB5429", "  13", " 0,99", 16.19, 16.10})
Aadd(aRegQA1,{"NB5429", "  13", " 1,00", 15.93, 15.81})
Aadd(aRegQA1,{"NB5429", "  13", " 1,01", 15.68, 15.62})
Aadd(aRegQA1,{"NB5429", "  13", " 1,02", 15.43, 15.38})
Aadd(aRegQA1,{"NB5429", "  13", " 1,03", 15.19, 15.15})
Aadd(aRegQA1,{"NB5429", "  13", " 1,04", 14.94, 14.92})
Aadd(aRegQA1,{"NB5429", "  13", " 1,05", 14.70, 14.69})
Aadd(aRegQA1,{"NB5429", "  13", " 1,06", 14.40, 14.46})
Aadd(aRegQA1,{"NB5429", "  13", " 1,07", 14.21, 14.23})
Aadd(aRegQA1,{"NB5429", "  13", " 1,08", 13.97, 14.01})
Aadd(aRegQA1,{"NB5429", "  13", " 1,09", 13.74, 13.79})
Aadd(aRegQA1,{"NB5429", "  13", " 1,10", 13.49, 13.57})
Aadd(aRegQA1,{"NB5429", "  13", " 1,11", 13.26, 13.35})
Aadd(aRegQA1,{"NB5429", "  13", " 1,12", 13.04, 13.14})
Aadd(aRegQA1,{"NB5429", "  13", " 1,13", 12.82, 12.92})
Aadd(aRegQA1,{"NB5429", "  13", " 1,14", 12.60, 12.71})
Aadd(aRegQA1,{"NB5429", "  13", " 1,15", 12.38, 12.51})
Aadd(aRegQA1,{"NB5429", "  13", " 1,16", 12.15, 12.30})
Aadd(aRegQA1,{"NB5429", "  13", " 1,17", 11.93, 12.10})
Aadd(aRegQA1,{"NB5429", "  13", " 1,18", 11.71, 11.90})
Aadd(aRegQA1,{"NB5429", "  13", " 1,19", 11.49, 11.70})
Aadd(aRegQA1,{"NB5429", "  13", " 1,20", 11.28, 11.51})
Aadd(aRegQA1,{"NB5429", "  13", " 1,21", 11.07, 11.31})
Aadd(aRegQA1,{"NB5429", "  13", " 1,22", 10.87, 11.12})
Aadd(aRegQA1,{"NB5429", "  13", " 1,23", 10.68, 10.93})
Aadd(aRegQA1,{"NB5429", "  13", " 1,24", 10.48, 10.75})
Aadd(aRegQA1,{"NB5429", "  13", " 1,25", 10.28, 10.56})
Aadd(aRegQA1,{"NB5429", "  13", " 1,26", 10.08, 10.38})
Aadd(aRegQA1,{"NB5429", "  13", " 1,27",  9.88, 10.20})
Aadd(aRegQA1,{"NB5429", "  13", " 1,28",  9.69, 10.03})
Aadd(aRegQA1,{"NB5429", "  13", " 1,29",  9.49,  9.85})
Aadd(aRegQA1,{"NB5429", "  13", " 1,30",  9.30,  9.68})
Aadd(aRegQA1,{"NB5429", "  13", " 1,31",  9.12,  9.51})
Aadd(aRegQA1,{"NB5429", "  13", " 1,32",  8.94,  9.34})
Aadd(aRegQA1,{"NB5429", "  13", " 1,33",  8.77,  9.18})
Aadd(aRegQA1,{"NB5429", "  13", " 1,34",  8.59,  9.01})
Aadd(aRegQA1,{"NB5429", "  13", " 1,35",  8.42,  8.85})
Aadd(aRegQA1,{"NB5429", "  13", " 1,36",  8.25,  8.69})
Aadd(aRegQA1,{"NB5429", "  13", " 1,37",  8.07,  8.53})
Aadd(aRegQA1,{"NB5429", "  13", " 1,38",  7.90,  8.38})
Aadd(aRegQA1,{"NB5429", "  13", " 1,39",  7.72,  8.23})
Aadd(aRegQA1,{"NB5429", "  13", " 1,40",  7.56,  8.08})
Aadd(aRegQA1,{"NB5429", "  13", " 1,41",  7.40,  7.93})
Aadd(aRegQA1,{"NB5429", "  13", " 1,42",  7.24,  7.78})
Aadd(aRegQA1,{"NB5429", "  13", " 1,43",  7.09,  7.64})
Aadd(aRegQA1,{"NB5429", "  13", " 1,44",  6.94,  7.49})
Aadd(aRegQA1,{"NB5429", "  13", " 1,45",  6.78,  7.35})
Aadd(aRegQA1,{"NB5429", "  13", " 1,46",  6.63,  7.21})
Aadd(aRegQA1,{"NB5429", "  13", " 1,47",  6.48,  7.08})
Aadd(aRegQA1,{"NB5429", "  13", " 1,48",  6.33,  6.94})
Aadd(aRegQA1,{"NB5429", "  13", " 1,49",  6.18,  6.81})
Aadd(aRegQA1,{"NB5429", "  13", " 1,50",  6.03,  6.68})
Aadd(aRegQA1,{"NB5429", "  13", " 1,51",  5.90,  6.55})
Aadd(aRegQA1,{"NB5429", "  13", " 1,52",  5.76,  6.43})
Aadd(aRegQA1,{"NB5429", "  13", " 1,53",  5.63,  6.30})
Aadd(aRegQA1,{"NB5429", "  13", " 1,54",  5.50,  6.18})
Aadd(aRegQA1,{"NB5429", "  13", " 1,55",  5.36,  6.06})
Aadd(aRegQA1,{"NB5429", "  13", " 1,56",  5.23,  5.94})
Aadd(aRegQA1,{"NB5429", "  13", " 1,57",  5.10,  5.82})
Aadd(aRegQA1,{"NB5429", "  13", " 1,58",  4.98,  5.71})
Aadd(aRegQA1,{"NB5429", "  13", " 1,59",  4.85,  5.59})
Aadd(aRegQA1,{"NB5429", "  13", " 1,60",  4.72,  5.48})
Aadd(aRegQA1,{"NB5429", "  13", " 1,61",  4.61,  5.37})
Aadd(aRegQA1,{"NB5429", "  13", " 1,62",  4.50,  5.26})
Aadd(aRegQA1,{"NB5429", "  13", " 1,63",  4.38,  5.16})
Aadd(aRegQA1,{"NB5429", "  13", " 1,64",  4.27,  5.05})
Aadd(aRegQA1,{"NB5429", "  13", " 1,65",  4.16,  4.95})
Aadd(aRegQA1,{"NB5429", "  13", " 1,66",  4.05,  4.85})
Aadd(aRegQA1,{"NB5429", "  13", " 1,67",  3.94,  4.75})
Aadd(aRegQA1,{"NB5429", "  13", " 1,68",  3.84,  4.65})
Aadd(aRegQA1,{"NB5429", "  13", " 1,69",  3.73,  4.55})
Aadd(aRegQA1,{"NB5429", "  13", " 1,70",  3.62,  4.46})
Aadd(aRegQA1,{"NB5429", "  13", " 1,71",  3.53,  4.36})
Aadd(aRegQA1,{"NB5429", "  13", " 1,72",  3.44,  4.27})
Aadd(aRegQA1,{"NB5429", "  13", " 1,73",  3.34,  4.18})
Aadd(aRegQA1,{"NB5429", "  13", " 1,74",  3.25,  4.09})
Aadd(aRegQA1,{"NB5429", "  13", " 1,75",  3.16,  4.01})
Aadd(aRegQA1,{"NB5429", "  13", " 1,76",  3.06,  3.98})
Aadd(aRegQA1,{"NB5429", "  13", " 1,77",  2.98,  3.84})
Aadd(aRegQA1,{"NB5429", "  13", " 1,78",  2.89,  3.75})
Aadd(aRegQA1,{"NB5429", "  13", " 1,79",  2.80,  3.67})
Aadd(aRegQA1,{"NB5429", "  13", " 1,80",  2.71,  3.59})
Aadd(aRegQA1,{"NB5429", "  13", " 1,81",  2.64,  3.51})
Aadd(aRegQA1,{"NB5429", "  13", " 1,82",  2.56,  3.44})
Aadd(aRegQA1,{"NB5429", "  13", " 1,83",  2.48,  3.36})
Aadd(aRegQA1,{"NB5429", "  13", " 1,84",  2.41,  3.29})
Aadd(aRegQA1,{"NB5429", "  13", " 1,85",  2.33,  3.22})
Aadd(aRegQA1,{"NB5429", "  13", " 1,86",  2.26,  3.14})
Aadd(aRegQA1,{"NB5429", "  13", " 1,87",  2.19,  3.07})
Aadd(aRegQA1,{"NB5429", "  13", " 1,88",  2.12,  3.01})
Aadd(aRegQA1,{"NB5429", "  13", " 1,89",  2.03,  2.94})
Aadd(aRegQA1,{"NB5429", "  13", " 1,90",  1.97,  2.87})
Aadd(aRegQA1,{"NB5429", "  13", " 1,91",  1.90,  2.81})
Aadd(aRegQA1,{"NB5429", "  13", " 1,92",  1.84,  2.74})
Aadd(aRegQA1,{"NB5429", "  13", " 1,93",  1.78,  2.68})
Aadd(aRegQA1,{"NB5429", "  13", " 1,94",  1.72,  2.62})
Aadd(aRegQA1,{"NB5429", "  13", " 1,95",  1.66,  2.56})
Aadd(aRegQA1,{"NB5429", "  13", " 1,96",  1.60,  2.50})
Aadd(aRegQA1,{"NB5429", "  13", " 1,97",  1.55,  2.44})
Aadd(aRegQA1,{"NB5429", "  13", " 1,98",  1.49,  2.39})
Aadd(aRegQA1,{"NB5429", "  13", " 1,99",  1.44,  2.33})
Aadd(aRegQA1,{"NB5429", "  13", " 2,00",  1.39,  2.27})
Aadd(aRegQA1,{"NB5429", "  13", " 2,01",  1.34,  2.22})
Aadd(aRegQA1,{"NB5429", "  13", " 2,02",  1.29,  2.17})
Aadd(aRegQA1,{"NB5429", "  13", " 2,03",  1.24,  2.12})
Aadd(aRegQA1,{"NB5429", "  13", " 2,04",  1.19,  2.07})
Aadd(aRegQA1,{"NB5429", "  13", " 2,05",  1.15,  2.02})
Aadd(aRegQA1,{"NB5429", "  13", " 2,06",  1.10,  1.97})
Aadd(aRegQA1,{"NB5429", "  13", " 2,07",  1.06,  1.92})
Aadd(aRegQA1,{"NB5429", "  13", " 2,08",  1.02,  1.88})
Aadd(aRegQA1,{"NB5429", "  13", " 2,09",  0.98,  1.83})
Aadd(aRegQA1,{"NB5429", "  13", " 2,10",  0.94,  1.79})
Aadd(aRegQA1,{"NB5429", "  13", " 2,11",  0.90,  1.74})
Aadd(aRegQA1,{"NB5429", "  13", " 2,12",  0.86,  1.70})
Aadd(aRegQA1,{"NB5429", "  13", " 2,13",  0.83,  1.66})
Aadd(aRegQA1,{"NB5429", "  13", " 2,14",  0.79,  1.62})
Aadd(aRegQA1,{"NB5429", "  13", " 2,15",  0.76,  1.58})
Aadd(aRegQA1,{"NB5429", "  13", " 2,16",  0.73,  1.54})
Aadd(aRegQA1,{"NB5429", "  13", " 2,17",  0.70,  1.50})
Aadd(aRegQA1,{"NB5429", "  13", " 2,18",  0.66,  1.46})
Aadd(aRegQA1,{"NB5429", "  13", " 2,19",  0.63,  1.43})
Aadd(aRegQA1,{"NB5429", "  13", " 2,20",  0.60,  1.39})
Aadd(aRegQA1,{"NB5429", "  13", " 2,21",  0.56,  1.36})
Aadd(aRegQA1,{"NB5429", "  13", " 2,22",  0.55,  1.32})
Aadd(aRegQA1,{"NB5429", "  13", " 2,23",  0.52,  1.29})
Aadd(aRegQA1,{"NB5429", "  13", " 2,24",  0.50,  1.25})
Aadd(aRegQA1,{"NB5429", "  13", " 2,25",  0.47,  1.22})
Aadd(aRegQA1,{"NB5429", "  13", " 2,26",  0.45,  1.19})
Aadd(aRegQA1,{"NB5429", "  13", " 2,27",  0.44,  1.16})
Aadd(aRegQA1,{"NB5429", "  13", " 2,28",  0.41,  1.13})
Aadd(aRegQA1,{"NB5429", "  13", " 2,29",  0.39,  1.10})
Aadd(aRegQA1,{"NB5429", "  13", " 2,30",  0.37,  1.07})
Aadd(aRegQA1,{"NB5429", "  13", " 2,31",  0.35,  1.04})
Aadd(aRegQA1,{"NB5429", "  13", " 2,32",  0.33,  1.02})
Aadd(aRegQA1,{"NB5429", "  13", " 2,33",  0.31,  0.99})
Aadd(aRegQA1,{"NB5429", "  13", " 2,34",  0.29,  0.96})
Aadd(aRegQA1,{"NB5429", "  13", " 2,35",  0.28,  0.94})
Aadd(aRegQA1,{"NB5429", "  13", " 2,36",  0.26,  0.91})
Aadd(aRegQA1,{"NB5429", "  13", " 2,37",  0.25,  0.89})
Aadd(aRegQA1,{"NB5429", "  13", " 2,38",  0.24,  0.87})
Aadd(aRegQA1,{"NB5429", "  13", " 2,39",  0.22,  0.84})
Aadd(aRegQA1,{"NB5429", "  13", " 2,40",  0.21,  0.82})
Aadd(aRegQA1,{"NB5429", "  13", " 2,41",  0.19,  0.80})
Aadd(aRegQA1,{"NB5429", "  13", " 2,42",  0.18,  0.78})
Aadd(aRegQA1,{"NB5429", "  13", " 2,43",  0.17,  0.75})
Aadd(aRegQA1,{"NB5429", "  13", " 2,44",  0.16,  0.73})
Aadd(aRegQA1,{"NB5429", "  13", " 2,45",  0.15,  0.71})
Aadd(aRegQA1,{"NB5429", "  13", " 2,46",  0.14,  0.69})
Aadd(aRegQA1,{"NB5429", "  13", " 2,47",  0.13,  0.68})
Aadd(aRegQA1,{"NB5429", "  13", " 2,48",  0.13,  0.66})
Aadd(aRegQA1,{"NB5429", "  13", " 2,49",  0.12,  0.64})
Aadd(aRegQA1,{"NB5429", "  13", " 2,50",  0.11,  0.62})
Aadd(aRegQA1,{"NB5429", "  13", " 2,51",  0.10,  0.60})
Aadd(aRegQA1,{"NB5429", "  13", " 2,52",  0.09,  0.59})
Aadd(aRegQA1,{"NB5429", "  13", " 2,53",  0.09,  0.57})
Aadd(aRegQA1,{"NB5429", "  13", " 2,54",  0.08,  0.55})
Aadd(aRegQA1,{"NB5429", "  13", " 2,55",  0.07,  0.54})
Aadd(aRegQA1,{"NB5429", "  13", " 2,56",  0.07,  0.52})
Aadd(aRegQA1,{"NB5429", "  13", " 2,57",  0.06,  0.51})
Aadd(aRegQA1,{"NB5429", "  13", " 2,58",  0.06,  0.49})
Aadd(aRegQA1,{"NB5429", "  13", " 2,59",  0.05,  0.48})
Aadd(aRegQA1,{"NB5429", "  13", " 2,60",  0.05,  0.47})
Aadd(aRegQA1,{"NB5429", "  13", " 2,61",  0.04,  0.45})
Aadd(aRegQA1,{"NB5429", "  13", " 2,62",  0.04,  0.44})
Aadd(aRegQA1,{"NB5429", "  13", " 2,63",  0.03,  0.43})
Aadd(aRegQA1,{"NB5429", "  13", " 2,64",  0.03,  0.41})
Aadd(aRegQA1,{"NB5429", "  13", " 2,65",  0.03,  0.40})
Aadd(aRegQA1,{"NB5429", "  13", " 2,66",  0.02,  0.39})
Aadd(aRegQA1,{"NB5429", "  13", " 2,67",  0.02,  0.38})
Aadd(aRegQA1,{"NB5429", "  13", " 2,68",  0.02,  0.37})
Aadd(aRegQA1,{"NB5429", "  13", " 2,69",  0.01,  0.36})
Aadd(aRegQA1,{"NB5429", "  13", " 2,70",  0.01,  0.35})
Aadd(aRegQA1,{"NB5429", "  13", " 2,71",  0.01,  0.34})
Aadd(aRegQA1,{"NB5429", "  13", " 2,72",  0.01,  0.33})
Aadd(aRegQA1,{"NB5429", "  13", " 2,73",  0.01,  0.32})
Aadd(aRegQA1,{"NB5429", "  13", " 2,74",  0.01,  0.31})
Aadd(aRegQA1,{"NB5429", "  13", " 2,75",  0.01,  0.30})
Aadd(aRegQA1,{"NB5429", "  13", " 2,76",  0.01,  0.29})
Aadd(aRegQA1,{"NB5429", "  13", " 2,77",  0.01,  0.28})
Aadd(aRegQA1,{"NB5429", "  13", " 2,78",  0.01,  0.27})
Aadd(aRegQA1,{"NB5429", "  13", " 2,79",  0.01,  0.26})
Aadd(aRegQA1,{"NB5429", "  13", " 2,80",  0.01,  0.26})
Aadd(aRegQA1,{"NB5429", "  13", " 2,81",  0.01,  0.25})
Aadd(aRegQA1,{"NB5429", "  13", " 2,82",  0.01,  0.24})
Aadd(aRegQA1,{"NB5429", "  13", " 2,83",  0.01,  0.23})
Aadd(aRegQA1,{"NB5429", "  13", " 2,84",  0.01,  0.23})
Aadd(aRegQA1,{"NB5429", "  13", " 2,85",  0.01,  0.22})
Aadd(aRegQA1,{"NB5429", "  13", " 2,86",  0.01,  0.21})
Aadd(aRegQA1,{"NB5429", "  13", " 2,87",  0.01,  0.21})
Aadd(aRegQA1,{"NB5429", "  13", " 2,88",  0.01,  0.20})
Aadd(aRegQA1,{"NB5429", "  13", " 2,89",  0.01,  0.19})
Aadd(aRegQA1,{"NB5429", "  13", " 2,90",  0.01,  0.19})
Aadd(aRegQA1,{"NB5429", "  13", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "  13", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "  13", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "  13", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "  13", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "  13", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "  13", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "  13", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "  13", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "  13", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  13", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  13", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  13", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "  13", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "  13", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  13", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  13", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  13", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  13", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  13", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  13", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  13", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  13", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  13", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  13", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  13", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  13", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  13", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  13", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  13", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  13", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  13", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  13", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  13", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  13", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  13", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  13", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  13", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  13", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  13", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  13", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  13", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  13", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  13", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  13", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  13", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  15", " 0,10", 46.13, 46.02})
Aadd(aRegQA1,{"NB5429", "  15", " 0,20", 42.29, 42.07})
Aadd(aRegQA1,{"NB5429", "  15", " 0,30", 38.51, 38.21})
Return(aRegQA1)
                  
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuEPD_3	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza Tabela para estimacao de porcentagem defeituo≥±±
±±≥			 ≥ sa do Lote 												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuEPD_3()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuEPD_3()
Local aRegQA1 := {}
Aadd(aRegQA1,{"NB5429", "  15", " 0,31", 38.14, 37.83})
Aadd(aRegQA1,{"NB5429", "  15", " 0,32", 37.77, 37.45})
Aadd(aRegQA1,{"NB5429", "  15", " 0,33", 37.40, 37.07})
Aadd(aRegQA1,{"NB5429", "  15", " 0,34", 37.03, 36.69})
Aadd(aRegQA1,{"NB5429", "  15", " 0,35", 36.66, 36.32})
Aadd(aRegQA1,{"NB5429", "  15", " 0,36", 36.30, 35.94})
Aadd(aRegQA1,{"NB5429", "  15", " 0,37", 35.93, 35.57})
Aadd(aRegQA1,{"NB5429", "  15", " 0,38", 35.56, 35.20})
Aadd(aRegQA1,{"NB5429", "  15", " 0,39", 35.19, 34.83})
Aadd(aRegQA1,{"NB5429", "  15", " 0,40", 34.82, 34.46})
Aadd(aRegQA1,{"NB5429", "  15", " 0,41", 34.46, 34.09})
Aadd(aRegQA1,{"NB5429", "  15", " 0,42", 34.11, 33.72})
Aadd(aRegQA1,{"NB5429", "  15", " 0,43", 33.75, 33.36})
Aadd(aRegQA1,{"NB5429", "  15", " 0,44", 33.39, 33.00})
Aadd(aRegQA1,{"NB5429", "  15", " 0,45", 33.03, 32.64})
Aadd(aRegQA1,{"NB5429", "  15", " 0,46", 32.67, 32.28})
Aadd(aRegQA1,{"NB5429", "  15", " 0,47", 32.32, 31.92})
Aadd(aRegQA1,{"NB5429", "  15", " 0,48", 31.95, 31.56})
Aadd(aRegQA1,{"NB5429", "  15", " 0,49", 31.61, 31.21})
Aadd(aRegQA1,{"NB5429", "  15", " 0,50", 31.25, 30.85})
Aadd(aRegQA1,{"NB5429", "  15", " 0,51", 30.91, 30.50})
Aadd(aRegQA1,{"NB5429", "  15", " 0,52", 30.56, 30.15})
Aadd(aRegQA1,{"NB5429", "  15", " 0,53", 30.22, 29.81})
Aadd(aRegQA1,{"NB5429", "  15", " 0,54", 29.88, 29.46})
Aadd(aRegQA1,{"NB5429", "  15", " 0,55", 29.53, 29.12})
Aadd(aRegQA1,{"NB5429", "  15", " 0,56", 29.19, 28.77})
Aadd(aRegQA1,{"NB5429", "  15", " 0,57", 28.84, 28.43})
Aadd(aRegQA1,{"NB5429", "  15", " 0,58", 28.52, 28.10})
Aadd(aRegQA1,{"NB5429", "  15", " 0,59", 28.16, 27.76})
Aadd(aRegQA1,{"NB5429", "  15", " 0,60", 27.82, 27.43})
Aadd(aRegQA1,{"NB5429", "  15", " 0,61", 27.49, 27.09})
Aadd(aRegQA1,{"NB5429", "  15", " 0,62", 27.17, 26.76})
Aadd(aRegQA1,{"NB5429", "  15", " 0,63", 26.83, 26.43})
Aadd(aRegQA1,{"NB5429", "  15", " 0,64", 26.51, 26.11})
Aadd(aRegQA1,{"NB5429", "  15", " 0,65", 26.18, 25.78})
Aadd(aRegQA1,{"NB5429", "  15", " 0,66", 25.85, 25.46})
Aadd(aRegQA1,{"NB5429", "  15", " 0,67", 25.53, 25.14})
Aadd(aRegQA1,{"NB5429", "  15", " 0,68", 25.20, 24.83})
Aadd(aRegQA1,{"NB5429", "  15", " 0,69", 24.88, 24.51})
Aadd(aRegQA1,{"NB5429", "  15", " 0,70", 24.55, 24.20})
Aadd(aRegQA1,{"NB5429", "  15", " 0,71", 24.24, 23.89})
Aadd(aRegQA1,{"NB5429", "  15", " 0,72", 23.93, 23.58})
Aadd(aRegQA1,{"NB5429", "  15", " 0,73", 23.62, 23.27})
Aadd(aRegQA1,{"NB5429", "  15", " 0,74", 23.31, 22.96})
Aadd(aRegQA1,{"NB5429", "  15", " 0,75", 23.00, 22.65})
Aadd(aRegQA1,{"NB5429", "  15", " 0,76", 22.70, 22.36})
Aadd(aRegQA1,{"NB5429", "  15", " 0,77", 22.39, 22.06})
Aadd(aRegQA1,{"NB5429", "  15", " 0,78", 22.09, 22.77})
Aadd(aRegQA1,{"NB5429", "  15", " 0,79", 21.78, 21.48})
Aadd(aRegQA1,{"NB5429", "  15", " 0,80", 21.47, 21.19})
Aadd(aRegQA1,{"NB5429", "  15", " 0,81", 21.18, 20.90})
Aadd(aRegQA1,{"NB5429", "  15", " 0,82", 20.89, 20.61})
Aadd(aRegQA1,{"NB5429", "  15", " 0,83", 20.60, 20.33})
Aadd(aRegQA1,{"NB5429", "  15", " 0,84", 20.31, 20.05})
Aadd(aRegQA1,{"NB5429", "  15", " 0,85", 20.02, 19.77})
Aadd(aRegQA1,{"NB5429", "  15", " 0,86", 19.74, 17.49})
Aadd(aRegQA1,{"NB5429", "  15", " 0,87", 19.45, 19.21})
Aadd(aRegQA1,{"NB5429", "  15", " 0,88", 19.17, 18.94})
Aadd(aRegQA1,{"NB5429", "  15", " 0,89", 18.88, 18.67})
Aadd(aRegQA1,{"NB5429", "  15", " 0,90", 18.59, 18.41})
Aadd(aRegQA1,{"NB5429", "  15", " 0,91", 18.32, 18.14})
Aadd(aRegQA1,{"NB5429", "  15", " 0,92", 18.06, 17.88})
Aadd(aRegQA1,{"NB5429", "  15", " 0,93", 17.79, 17.62})
Aadd(aRegQA1,{"NB5429", "  15", " 0,94", 17.52, 17.36})
Aadd(aRegQA1,{"NB5429", "  15", " 0,95", 17.25, 17.11})
Aadd(aRegQA1,{"NB5429", "  15", " 0,96", 16.99, 16.85})
Aadd(aRegQA1,{"NB5429", "  15", " 0,97", 16.72, 16.60})
Aadd(aRegQA1,{"NB5429", "  15", " 0,98", 16.45, 16.30})
Aadd(aRegQA1,{"NB5429", "  15", " 0,99", 16.19, 16.10})
Aadd(aRegQA1,{"NB5429", "  15", " 1,00", 15.93, 15.81})
Aadd(aRegQA1,{"NB5429", "  15", " 1,01", 15.68, 15.62})
Aadd(aRegQA1,{"NB5429", "  15", " 1,02", 15.43, 15.38})
Aadd(aRegQA1,{"NB5429", "  15", " 1,03", 15.19, 15.15})
Aadd(aRegQA1,{"NB5429", "  15", " 1,04", 14.94, 14.92})
Aadd(aRegQA1,{"NB5429", "  15", " 1,05", 14.70, 14.69})
Aadd(aRegQA1,{"NB5429", "  15", " 1,06", 14.40, 14.46})
Aadd(aRegQA1,{"NB5429", "  15", " 1,07", 14.21, 14.23})
Aadd(aRegQA1,{"NB5429", "  15", " 1,08", 13.97, 14.01})
Aadd(aRegQA1,{"NB5429", "  15", " 1,09", 13.74, 13.79})
Aadd(aRegQA1,{"NB5429", "  15", " 1,10", 13.49, 13.57})
Aadd(aRegQA1,{"NB5429", "  15", " 1,11", 13.26, 13.35})
Aadd(aRegQA1,{"NB5429", "  15", " 1,12", 13.04, 13.14})
Aadd(aRegQA1,{"NB5429", "  15", " 1,13", 12.82, 12.92})
Aadd(aRegQA1,{"NB5429", "  15", " 1,14", 12.60, 12.71})
Aadd(aRegQA1,{"NB5429", "  15", " 1,15", 12.38, 12.51})
Aadd(aRegQA1,{"NB5429", "  15", " 1,16", 12.15, 12.30})
Aadd(aRegQA1,{"NB5429", "  15", " 1,17", 11.93, 12.10})
Aadd(aRegQA1,{"NB5429", "  15", " 1,18", 11.71, 11.90})
Aadd(aRegQA1,{"NB5429", "  15", " 1,19", 11.49, 11.70})
Aadd(aRegQA1,{"NB5429", "  15", " 1,20", 11.28, 11.51})
Aadd(aRegQA1,{"NB5429", "  15", " 1,21", 11.07, 11.31})
Aadd(aRegQA1,{"NB5429", "  15", " 1,22", 10.87, 11.12})
Aadd(aRegQA1,{"NB5429", "  15", " 1,23", 10.68, 10.93})
Aadd(aRegQA1,{"NB5429", "  15", " 1,24", 10.48, 10.75})
Aadd(aRegQA1,{"NB5429", "  15", " 1,25", 10.28, 10.56})
Aadd(aRegQA1,{"NB5429", "  15", " 1,26", 10.08, 10.38})
Aadd(aRegQA1,{"NB5429", "  15", " 1,27",  9.88, 10.20})
Aadd(aRegQA1,{"NB5429", "  15", " 1,28",  9.69, 10.03})
Aadd(aRegQA1,{"NB5429", "  15", " 1,29",  9.49,  9.85})
Aadd(aRegQA1,{"NB5429", "  15", " 1,30",  9.30,  9.68})
Aadd(aRegQA1,{"NB5429", "  15", " 1,31",  9.12,  9.51})
Aadd(aRegQA1,{"NB5429", "  15", " 1,32",  8.94,  9.34})
Aadd(aRegQA1,{"NB5429", "  15", " 1,33",  8.77,  9.18})
Aadd(aRegQA1,{"NB5429", "  15", " 1,34",  8.59,  9.01})
Aadd(aRegQA1,{"NB5429", "  15", " 1,35",  8.42,  8.85})
Aadd(aRegQA1,{"NB5429", "  15", " 1,36",  8.25,  8.69})
Aadd(aRegQA1,{"NB5429", "  15", " 1,37",  8.07,  8.53})
Aadd(aRegQA1,{"NB5429", "  15", " 1,38",  7.90,  8.38})
Aadd(aRegQA1,{"NB5429", "  15", " 1,39",  7.72,  8.23})
Aadd(aRegQA1,{"NB5429", "  15", " 1,40",  7.56,  8.08})
Aadd(aRegQA1,{"NB5429", "  15", " 1,41",  7.40,  7.93})
Aadd(aRegQA1,{"NB5429", "  15", " 1,42",  7.24,  7.78})
Aadd(aRegQA1,{"NB5429", "  15", " 1,43",  7.09,  7.64})
Aadd(aRegQA1,{"NB5429", "  15", " 1,44",  6.94,  7.49})
Aadd(aRegQA1,{"NB5429", "  15", " 1,45",  6.78,  7.35})
Aadd(aRegQA1,{"NB5429", "  15", " 1,46",  6.63,  7.21})
Aadd(aRegQA1,{"NB5429", "  15", " 1,47",  6.48,  7.08})
Aadd(aRegQA1,{"NB5429", "  15", " 1,48",  6.33,  6.94})
Aadd(aRegQA1,{"NB5429", "  15", " 1,49",  6.18,  6.81})
Aadd(aRegQA1,{"NB5429", "  15", " 1,50",  6.03,  6.68})
Aadd(aRegQA1,{"NB5429", "  15", " 1,51",  5.90,  6.55})
Aadd(aRegQA1,{"NB5429", "  15", " 1,52",  5.76,  6.43})
Aadd(aRegQA1,{"NB5429", "  15", " 1,53",  5.63,  6.30})
Aadd(aRegQA1,{"NB5429", "  15", " 1,54",  5.50,  6.18})
Aadd(aRegQA1,{"NB5429", "  15", " 1,55",  5.36,  6.06})
Aadd(aRegQA1,{"NB5429", "  15", " 1,56",  5.23,  5.94})
Aadd(aRegQA1,{"NB5429", "  15", " 1,57",  5.10,  5.82})
Aadd(aRegQA1,{"NB5429", "  15", " 1,58",  4.98,  5.71})
Aadd(aRegQA1,{"NB5429", "  15", " 1,59",  4.85,  5.59})
Aadd(aRegQA1,{"NB5429", "  15", " 1,60",  4.72,  5.48})
Aadd(aRegQA1,{"NB5429", "  15", " 1,61",  4.61,  5.37})
Aadd(aRegQA1,{"NB5429", "  15", " 1,62",  4.50,  5.26})
Aadd(aRegQA1,{"NB5429", "  15", " 1,63",  4.38,  5.16})
Aadd(aRegQA1,{"NB5429", "  15", " 1,64",  4.27,  5.05})
Aadd(aRegQA1,{"NB5429", "  15", " 1,65",  4.16,  4.95})
Aadd(aRegQA1,{"NB5429", "  15", " 1,66",  4.05,  4.85})
Aadd(aRegQA1,{"NB5429", "  15", " 1,67",  3.94,  4.75})
Aadd(aRegQA1,{"NB5429", "  15", " 1,68",  3.84,  4.65})
Aadd(aRegQA1,{"NB5429", "  15", " 1,69",  3.73,  4.55})
Aadd(aRegQA1,{"NB5429", "  15", " 1,70",  3.62,  4.46})
Aadd(aRegQA1,{"NB5429", "  15", " 1,71",  3.53,  4.36})
Aadd(aRegQA1,{"NB5429", "  15", " 1,72",  3.44,  4.27})
Aadd(aRegQA1,{"NB5429", "  15", " 1,73",  3.34,  4.18})
Aadd(aRegQA1,{"NB5429", "  15", " 1,74",  3.25,  4.09})
Aadd(aRegQA1,{"NB5429", "  15", " 1,75",  3.16,  4.01})
Aadd(aRegQA1,{"NB5429", "  15", " 1,76",  3.06,  3.98})
Aadd(aRegQA1,{"NB5429", "  15", " 1,77",  2.98,  3.84})
Aadd(aRegQA1,{"NB5429", "  15", " 1,78",  2.89,  3.75})
Aadd(aRegQA1,{"NB5429", "  15", " 1,79",  2.80,  3.67})
Aadd(aRegQA1,{"NB5429", "  15", " 1,80",  2.71,  3.59})
Aadd(aRegQA1,{"NB5429", "  15", " 1,81",  2.64,  3.51})
Aadd(aRegQA1,{"NB5429", "  15", " 1,82",  2.56,  3.44})
Aadd(aRegQA1,{"NB5429", "  15", " 1,83",  2.48,  3.36})
Aadd(aRegQA1,{"NB5429", "  15", " 1,84",  2.41,  3.29})
Aadd(aRegQA1,{"NB5429", "  15", " 1,85",  2.33,  3.22})
Aadd(aRegQA1,{"NB5429", "  15", " 1,86",  2.26,  3.14})
Aadd(aRegQA1,{"NB5429", "  15", " 1,87",  2.19,  3.07})
Aadd(aRegQA1,{"NB5429", "  15", " 1,88",  2.12,  3.01})
Aadd(aRegQA1,{"NB5429", "  15", " 1,89",  2.03,  2.94})
Aadd(aRegQA1,{"NB5429", "  15", " 1,90",  1.97,  2.87})
Aadd(aRegQA1,{"NB5429", "  15", " 1,91",  1.90,  2.81})
Aadd(aRegQA1,{"NB5429", "  15", " 1,92",  1.84,  2.74})
Aadd(aRegQA1,{"NB5429", "  15", " 1,93",  1.78,  2.68})
Aadd(aRegQA1,{"NB5429", "  15", " 1,94",  1.72,  2.62})
Aadd(aRegQA1,{"NB5429", "  15", " 1,95",  1.66,  2.56})
Aadd(aRegQA1,{"NB5429", "  15", " 1,96",  1.60,  2.50})
Aadd(aRegQA1,{"NB5429", "  15", " 1,97",  1.55,  2.44})
Aadd(aRegQA1,{"NB5429", "  15", " 1,98",  1.49,  2.39})
Aadd(aRegQA1,{"NB5429", "  15", " 1,99",  1.44,  2.33})
Aadd(aRegQA1,{"NB5429", "  15", " 2,00",  1.39,  2.27})
Aadd(aRegQA1,{"NB5429", "  15", " 2,01",  1.34,  2.22})
Aadd(aRegQA1,{"NB5429", "  15", " 2,02",  1.29,  2.17})
Aadd(aRegQA1,{"NB5429", "  15", " 2,03",  1.24,  2.12})
Aadd(aRegQA1,{"NB5429", "  15", " 2,04",  1.19,  2.07})
Aadd(aRegQA1,{"NB5429", "  15", " 2,05",  1.15,  2.02})
Aadd(aRegQA1,{"NB5429", "  15", " 2,06",  1.10,  1.97})
Aadd(aRegQA1,{"NB5429", "  15", " 2,07",  1.06,  1.92})
Aadd(aRegQA1,{"NB5429", "  15", " 2,08",  1.02,  1.88})
Aadd(aRegQA1,{"NB5429", "  15", " 2,09",  0.98,  1.83})
Aadd(aRegQA1,{"NB5429", "  15", " 2,10",  0.94,  1.79})
Aadd(aRegQA1,{"NB5429", "  15", " 2,11",  0.90,  1.74})
Aadd(aRegQA1,{"NB5429", "  15", " 2,12",  0.86,  1.70})
Aadd(aRegQA1,{"NB5429", "  15", " 2,13",  0.83,  1.66})
Aadd(aRegQA1,{"NB5429", "  15", " 2,14",  0.79,  1.62})
Aadd(aRegQA1,{"NB5429", "  15", " 2,15",  0.76,  1.58})
Aadd(aRegQA1,{"NB5429", "  15", " 2,16",  0.73,  1.54})
Aadd(aRegQA1,{"NB5429", "  15", " 2,17",  0.70,  1.50})
Aadd(aRegQA1,{"NB5429", "  15", " 2,18",  0.66,  1.46})
Aadd(aRegQA1,{"NB5429", "  15", " 2,19",  0.63,  1.43})
Aadd(aRegQA1,{"NB5429", "  15", " 2,20",  0.60,  1.39})
Aadd(aRegQA1,{"NB5429", "  15", " 2,21",  0.56,  1.36})
Aadd(aRegQA1,{"NB5429", "  15", " 2,22",  0.55,  1.32})
Aadd(aRegQA1,{"NB5429", "  15", " 2,23",  0.52,  1.29})
Aadd(aRegQA1,{"NB5429", "  15", " 2,24",  0.50,  1.25})
Aadd(aRegQA1,{"NB5429", "  15", " 2,25",  0.47,  1.22})
Aadd(aRegQA1,{"NB5429", "  15", " 2,26",  0.45,  1.19})
Aadd(aRegQA1,{"NB5429", "  15", " 2,27",  0.44,  1.16})
Aadd(aRegQA1,{"NB5429", "  15", " 2,28",  0.41,  1.13})
Aadd(aRegQA1,{"NB5429", "  15", " 2,29",  0.39,  1.10})
Aadd(aRegQA1,{"NB5429", "  15", " 2,30",  0.37,  1.07})
Aadd(aRegQA1,{"NB5429", "  15", " 2,31",  0.35,  1.04})
Aadd(aRegQA1,{"NB5429", "  15", " 2,32",  0.33,  1.02})
Aadd(aRegQA1,{"NB5429", "  15", " 2,33",  0.31,  0.99})
Aadd(aRegQA1,{"NB5429", "  15", " 2,34",  0.29,  0.96})
Aadd(aRegQA1,{"NB5429", "  15", " 2,35",  0.28,  0.94})
Aadd(aRegQA1,{"NB5429", "  15", " 2,36",  0.26,  0.91})
Aadd(aRegQA1,{"NB5429", "  15", " 2,37",  0.25,  0.89})
Aadd(aRegQA1,{"NB5429", "  15", " 2,38",  0.24,  0.87})
Aadd(aRegQA1,{"NB5429", "  15", " 2,39",  0.22,  0.84})
Aadd(aRegQA1,{"NB5429", "  15", " 2,40",  0.21,  0.82})
Aadd(aRegQA1,{"NB5429", "  15", " 2,41",  0.19,  0.80})
Aadd(aRegQA1,{"NB5429", "  15", " 2,42",  0.18,  0.78})
Aadd(aRegQA1,{"NB5429", "  15", " 2,43",  0.17,  0.75})
Aadd(aRegQA1,{"NB5429", "  15", " 2,44",  0.16,  0.73})
Aadd(aRegQA1,{"NB5429", "  15", " 2,45",  0.15,  0.71})
Aadd(aRegQA1,{"NB5429", "  15", " 2,46",  0.14,  0.69})
Aadd(aRegQA1,{"NB5429", "  15", " 2,47",  0.13,  0.68})
Aadd(aRegQA1,{"NB5429", "  15", " 2,48",  0.13,  0.66})
Aadd(aRegQA1,{"NB5429", "  15", " 2,49",  0.12,  0.64})
Aadd(aRegQA1,{"NB5429", "  15", " 2,50",  0.11,  0.62})
Aadd(aRegQA1,{"NB5429", "  15", " 2,51",  0.10,  0.60})
Aadd(aRegQA1,{"NB5429", "  15", " 2,52",  0.09,  0.59})
Aadd(aRegQA1,{"NB5429", "  15", " 2,53",  0.09,  0.57})
Aadd(aRegQA1,{"NB5429", "  15", " 2,54",  0.08,  0.55})
Aadd(aRegQA1,{"NB5429", "  15", " 2,55",  0.07,  0.54})
Aadd(aRegQA1,{"NB5429", "  15", " 2,56",  0.07,  0.52})
Aadd(aRegQA1,{"NB5429", "  15", " 2,57",  0.06,  0.51})
Aadd(aRegQA1,{"NB5429", "  15", " 2,58",  0.06,  0.49})
Aadd(aRegQA1,{"NB5429", "  15", " 2,59",  0.05,  0.48})
Aadd(aRegQA1,{"NB5429", "  15", " 2,60",  0.05,  0.47})
Aadd(aRegQA1,{"NB5429", "  15", " 2,61",  0.04,  0.45})
Aadd(aRegQA1,{"NB5429", "  15", " 2,62",  0.04,  0.44})
Aadd(aRegQA1,{"NB5429", "  15", " 2,63",  0.03,  0.43})
Aadd(aRegQA1,{"NB5429", "  15", " 2,64",  0.03,  0.41})
Aadd(aRegQA1,{"NB5429", "  15", " 2,65",  0.03,  0.40})
Aadd(aRegQA1,{"NB5429", "  15", " 2,66",  0.02,  0.39})
Aadd(aRegQA1,{"NB5429", "  15", " 2,67",  0.02,  0.38})
Aadd(aRegQA1,{"NB5429", "  15", " 2,68",  0.02,  0.37})
Aadd(aRegQA1,{"NB5429", "  15", " 2,69",  0.01,  0.36})
Aadd(aRegQA1,{"NB5429", "  15", " 2,70",  0.01,  0.35})
Aadd(aRegQA1,{"NB5429", "  15", " 2,71",  0.01,  0.34})
Aadd(aRegQA1,{"NB5429", "  15", " 2,72",  0.01,  0.33})
Aadd(aRegQA1,{"NB5429", "  15", " 2,73",  0.01,  0.32})
Aadd(aRegQA1,{"NB5429", "  15", " 2,74",  0.01,  0.31})
Aadd(aRegQA1,{"NB5429", "  15", " 2,75",  0.01,  0.30})
Aadd(aRegQA1,{"NB5429", "  15", " 2,76",  0.01,  0.29})
Aadd(aRegQA1,{"NB5429", "  15", " 2,77",  0.01,  0.28})
Aadd(aRegQA1,{"NB5429", "  15", " 2,78",  0.01,  0.27})
Aadd(aRegQA1,{"NB5429", "  15", " 2,79",  0.01,  0.26})
Aadd(aRegQA1,{"NB5429", "  15", " 2,80",  0.01,  0.26})
Aadd(aRegQA1,{"NB5429", "  15", " 2,81",  0.01,  0.25})
Aadd(aRegQA1,{"NB5429", "  15", " 2,82",  0.01,  0.24})
Aadd(aRegQA1,{"NB5429", "  15", " 2,83",  0.01,  0.23})
Aadd(aRegQA1,{"NB5429", "  15", " 2,84",  0.01,  0.23})
Aadd(aRegQA1,{"NB5429", "  15", " 2,85",  0.01,  0.22})
Aadd(aRegQA1,{"NB5429", "  15", " 2,86",  0.01,  0.21})
Aadd(aRegQA1,{"NB5429", "  15", " 2,87",  0.01,  0.21})
Aadd(aRegQA1,{"NB5429", "  15", " 2,88",  0.01,  0.20})
Aadd(aRegQA1,{"NB5429", "  15", " 2,89",  0.01,  0.19})
Aadd(aRegQA1,{"NB5429", "  15", " 2,90",  0.01,  0.19})
Aadd(aRegQA1,{"NB5429", "  15", " 2,91",  0.00,  0.18})
Aadd(aRegQA1,{"NB5429", "  15", " 2,92",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "  15", " 2,93",  0.00,  0.17})
Aadd(aRegQA1,{"NB5429", "  15", " 2,94",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "  15", " 2,95",  0.00,  0.16})
Aadd(aRegQA1,{"NB5429", "  15", " 2,96",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "  15", " 2,97",  0.00,  0.15})
Aadd(aRegQA1,{"NB5429", "  15", " 2,98",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "  15", " 2,99",  0.00,  0.14})
Aadd(aRegQA1,{"NB5429", "  15", " 3,00",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  15", " 3,01",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  15", " 3,02",  0.00,  0.13})
Aadd(aRegQA1,{"NB5429", "  15", " 3,03",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "  15", " 3,04",  0.00,  0.12})
Aadd(aRegQA1,{"NB5429", "  15", " 3,05",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  15", " 3,06",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  15", " 3,07",  0.00,  0.11})
Aadd(aRegQA1,{"NB5429", "  15", " 3,08",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  15", " 3,09",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  15", " 3,10",  0.00,  0.10})
Aadd(aRegQA1,{"NB5429", "  15", " 3,11",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  15", " 3,12",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  15", " 3,13",  0.00,  0.09})
Aadd(aRegQA1,{"NB5429", "  15", " 3,14",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  15", " 3,15",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  15", " 3,16",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  15", " 3,17",  0.00,  0.08})
Aadd(aRegQA1,{"NB5429", "  15", " 3,18",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  15", " 3,19",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  15", " 3,20",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  15", " 3,21",  0.00,  0.07})
Aadd(aRegQA1,{"NB5429", "  15", " 3,22",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  15", " 3,23",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  15", " 3,24",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  15", " 3,25",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  15", " 3,26",  0.00,  0.06})
Aadd(aRegQA1,{"NB5429", "  15", " 3,27",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  15", " 3,28",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  15", " 3,29",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  15", " 3,30",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  15", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  15", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  15", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  15", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  15", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  15", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  18", " 0,10", 46.09, 46.02})
Aadd(aRegQA1,{"NB5429", "  18", " 0,20", 42.21, 42.07})
Aadd(aRegQA1,{"NB5429", "  18", " 0,30", 38.40, 38.21})
Aadd(aRegQA1,{"NB5429", "  18", " 0,31", 38.03, 37.83})
Aadd(aRegQA1,{"NB5429", "  18", " 0,32", 37.66, 37.45})
Aadd(aRegQA1,{"NB5429", "  18", " 0,33", 37.29, 37.07})
Aadd(aRegQA1,{"NB5429", "  18", " 0,34", 36.92, 36.69})
Aadd(aRegQA1,{"NB5429", "  18", " 0,35", 36.54, 36.32})
Aadd(aRegQA1,{"NB5429", "  18", " 0,36", 36.17, 35.94})
Aadd(aRegQA1,{"NB5429", "  18", " 0,37", 35.80, 35.57})
Aadd(aRegQA1,{"NB5429", "  18", " 0,38", 35.43, 35.20})
Aadd(aRegQA1,{"NB5429", "  18", " 0,39", 35.06, 34.83})
Aadd(aRegQA1,{"NB5429", "  18", " 0,40", 34.69, 34.46})
Aadd(aRegQA1,{"NB5429", "  18", " 0,41", 34.33, 34.09})
Aadd(aRegQA1,{"NB5429", "  18", " 0,42", 33.97, 33.72})
Aadd(aRegQA1,{"NB5429", "  18", " 0,43", 33.61, 33.36})
Aadd(aRegQA1,{"NB5429", "  18", " 0,44", 33.25, 33.00})
Aadd(aRegQA1,{"NB5429", "  18", " 0,45", 32.90, 32.64})
Aadd(aRegQA1,{"NB5429", "  18", " 0,46", 32.54, 32.28})
Aadd(aRegQA1,{"NB5429", "  18", " 0,47", 32.18, 31.92})
Aadd(aRegQA1,{"NB5429", "  18", " 0,48", 31.82, 31.56})
Aadd(aRegQA1,{"NB5429", "  18", " 0,49", 31.46, 31.21})
Aadd(aRegQA1,{"NB5429", "  18", " 0,50", 31.10, 30.85})
Aadd(aRegQA1,{"NB5429", "  18", " 0,51", 30.76, 30.50})
Aadd(aRegQA1,{"NB5429", "  18", " 0,52", 30.41, 30.15})
Aadd(aRegQA1,{"NB5429", "  18", " 0,53", 30.07, 29.81})
Aadd(aRegQA1,{"NB5429", "  18", " 0,54", 29.73, 29.46})
Aadd(aRegQA1,{"NB5429", "  18", " 0,55", 29.39, 29.12})
Aadd(aRegQA1,{"NB5429", "  18", " 0,56", 29.04, 28.77})
Aadd(aRegQA1,{"NB5429", "  18", " 0,57", 28.70, 28.43})
Aadd(aRegQA1,{"NB5429", "  18", " 0,58", 28.35, 28.10})
Aadd(aRegQA1,{"NB5429", "  18", " 0,59", 28.01, 27.76})
Aadd(aRegQA1,{"NB5429", "  18", " 0,60", 27.67, 27.43})
Aadd(aRegQA1,{"NB5429", "  18", " 0,61", 27.34, 27.09})
Aadd(aRegQA1,{"NB5429", "  18", " 0,62", 27.02, 26.76})
Aadd(aRegQA1,{"NB5429", "  18", " 0,63", 26.69, 26.43})
Aadd(aRegQA1,{"NB5429", "  18", " 0,64", 26.37, 26.11})
Aadd(aRegQA1,{"NB5429", "  18", " 0,65", 26.04, 25.78})
Aadd(aRegQA1,{"NB5429", "  18", " 0,66", 25.71, 25.46})
Aadd(aRegQA1,{"NB5429", "  18", " 0,67", 25.39, 25.14})
Aadd(aRegQA1,{"NB5429", "  18", " 0,68", 25.05, 24.83})
Aadd(aRegQA1,{"NB5429", "  18", " 0,69", 24.74, 24.51})
Aadd(aRegQA1,{"NB5429", "  18", " 0,70", 24.41, 24.20})
Aadd(aRegQA1,{"NB5429", "  18", " 0,71", 24.10, 23.89})
Aadd(aRegQA1,{"NB5429", "  18", " 0,72", 23.80, 23.58})
Aadd(aRegQA1,{"NB5429", "  18", " 0,73", 23.50, 23.27})
Aadd(aRegQA1,{"NB5429", "  18", " 0,74", 23.19, 22.96})
Aadd(aRegQA1,{"NB5429", "  18", " 0,75", 22.88, 22.65})
Aadd(aRegQA1,{"NB5429", "  18", " 0,76", 22.58, 22.36})
Aadd(aRegQA1,{"NB5429", "  18", " 0,77", 22.28, 22.06})
Aadd(aRegQA1,{"NB5429", "  18", " 0,78", 21.97, 22.77})
Aadd(aRegQA1,{"NB5429", "  18", " 0,79", 21.66, 21.48})
Aadd(aRegQA1,{"NB5429", "  18", " 0,80", 21.36, 21.19})
Aadd(aRegQA1,{"NB5429", "  18", " 0,81", 21.08, 20.90})
Aadd(aRegQA1,{"NB5429", "  18", " 0,82", 20.79, 20.61})
Aadd(aRegQA1,{"NB5429", "  18", " 0,83", 20.51, 20.33})
Aadd(aRegQA1,{"NB5429", "  18", " 0,84", 20.22, 20.05})
Aadd(aRegQA1,{"NB5429", "  18", " 0,85", 19.94, 19.77})
Aadd(aRegQA1,{"NB5429", "  18", " 0,86", 19.66, 17.49})
Aadd(aRegQA1,{"NB5429", "  18", " 0,87", 19.37, 19.21})
Aadd(aRegQA1,{"NB5429", "  18", " 0,88", 19.09, 18.94})
Aadd(aRegQA1,{"NB5429", "  18", " 0,89", 18.80, 18.67})
Aadd(aRegQA1,{"NB5429", "  18", " 0,90", 18.52, 18.41})
Aadd(aRegQA1,{"NB5429", "  18", " 0,91", 18.26, 18.14})
Aadd(aRegQA1,{"NB5429", "  18", " 0,92", 10.00, 17.88})
Aadd(aRegQA1,{"NB5429", "  18", " 0,93", 17.73, 17.62})
Aadd(aRegQA1,{"NB5429", "  18", " 0,94", 17.46, 17.36})
Aadd(aRegQA1,{"NB5429", "  18", " 0,95", 17.20, 17.11})
Aadd(aRegQA1,{"NB5429", "  18", " 0,96", 16.94, 16.85})
Aadd(aRegQA1,{"NB5429", "  18", " 0,97", 16.69, 16.60})
Aadd(aRegQA1,{"NB5429", "  18", " 0,98", 16.42, 16.30})
Aadd(aRegQA1,{"NB5429", "  18", " 0,99", 16.16, 16.10})
Aadd(aRegQA1,{"NB5429", "  18", " 1,00", 15.90, 15.81})
Aadd(aRegQA1,{"NB5429", "  18", " 1,01", 15.65, 15.62})
Aadd(aRegQA1,{"NB5429", "  18", " 1,02", 15.41, 15.38})
Aadd(aRegQA1,{"NB5429", "  18", " 1,03", 15.16, 15.15})
Aadd(aRegQA1,{"NB5429", "  18", " 1,04", 14.92, 14.92})
Aadd(aRegQA1,{"NB5429", "  18", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", "  18", " 1,06", 14.44, 14.46})
Aadd(aRegQA1,{"NB5429", "  18", " 1,07", 14.20, 14.23})
Aadd(aRegQA1,{"NB5429", "  18", " 1,08", 13.97, 14.01})
Aadd(aRegQA1,{"NB5429", "  18", " 1,09", 13.74, 13.79})
Aadd(aRegQA1,{"NB5429", "  18", " 1,10", 13.52, 13.57})
Aadd(aRegQA1,{"NB5429", "  18", " 1,11", 13.30, 13.35})
Aadd(aRegQA1,{"NB5429", "  18", " 1,12", 13.09, 13.14})
Aadd(aRegQA1,{"NB5429", "  18", " 1,13", 12.88, 12.92})
Aadd(aRegQA1,{"NB5429", "  18", " 1,14", 12.65, 12.71})
Aadd(aRegQA1,{"NB5429", "  18", " 1,15", 12.44, 12.51})
Aadd(aRegQA1,{"NB5429", "  18", " 1,16", 12.23, 12.30})
Aadd(aRegQA1,{"NB5429", "  18", " 1,17", 12.02, 12.10})
Aadd(aRegQA1,{"NB5429", "  18", " 1,18", 11.80, 11.90})
Aadd(aRegQA1,{"NB5429", "  18", " 1,19", 11.58, 11.70})
Aadd(aRegQA1,{"NB5429", "  18", " 1,20", 11.37, 11.51})
Aadd(aRegQA1,{"NB5429", "  18", " 1,21", 11.18, 11.31})
Aadd(aRegQA1,{"NB5429", "  18", " 1,22", 10.99, 11.12})
Aadd(aRegQA1,{"NB5429", "  18", " 1,23", 10.79, 10.93})
Aadd(aRegQA1,{"NB5429", "  18", " 1,24", 10.60, 10.75})
Aadd(aRegQA1,{"NB5429", "  18", " 1,25", 10.41, 10.56})
Aadd(aRegQA1,{"NB5429", "  18", " 1,26", 10.22, 10.38})
Aadd(aRegQA1,{"NB5429", "  18", " 1,27", 10.03, 10.20})
Aadd(aRegQA1,{"NB5429", "  18", " 1,28",  9.83, 10.03})
Aadd(aRegQA1,{"NB5429", "  18", " 1,29",  9.64,  9.85})
Aadd(aRegQA1,{"NB5429", "  18", " 1,30",  9.45,  9.68})
Aadd(aRegQA1,{"NB5429", "  18", " 1,31",  9.28,  9.51})
Aadd(aRegQA1,{"NB5429", "  18", " 1,32",  9.11,  9.34})
Aadd(aRegQA1,{"NB5429", "  18", " 1,33",  8.94,  9.18})
Aadd(aRegQA1,{"NB5429", "  18", " 1,34",  8.77,  9.01})
Aadd(aRegQA1,{"NB5429", "  18", " 1,35",  8.60,  8.85})
Aadd(aRegQA1,{"NB5429", "  18", " 1,36",  8.43,  8.69})
Aadd(aRegQA1,{"NB5429", "  18", " 1,37",  8.26,  8.53})
Aadd(aRegQA1,{"NB5429", "  18", " 1,38",  8.09,  8.38})
Aadd(aRegQA1,{"NB5429", "  18", " 1,39",  7.92,  8.23})
Aadd(aRegQA1,{"NB5429", "  18", " 1,40",  7.75,  8.08})
Aadd(aRegQA1,{"NB5429", "  18", " 1,41",  7.60,  7.93})
Aadd(aRegQA1,{"NB5429", "  18", " 1,42",  7.46,  7.78})
Aadd(aRegQA1,{"NB5429", "  18", " 1,43",  7.31,  7.64})
Aadd(aRegQA1,{"NB5429", "  18", " 1,44",  7.16,  7.49})
Aadd(aRegQA1,{"NB5429", "  18", " 1,45",  7.02,  7.35})
Aadd(aRegQA1,{"NB5429", "  18", " 1,46",  6.87,  7.21})
Aadd(aRegQA1,{"NB5429", "  18", " 1,47",  6.72,  7.08})
Aadd(aRegQA1,{"NB5429", "  18", " 1,48",  6.57,  6.94})
Aadd(aRegQA1,{"NB5429", "  18", " 1,49",  6.43,  6.81})
Aadd(aRegQA1,{"NB5429", "  18", " 1,50",  6.28,  6.68})
Aadd(aRegQA1,{"NB5429", "  18", " 1,51",  6.15,  6.55})
Aadd(aRegQA1,{"NB5429", "  18", " 1,52",  6.03,  6.43})
Aadd(aRegQA1,{"NB5429", "  18", " 1,53",  5.90,  6.30})
Aadd(aRegQA1,{"NB5429", "  18", " 1,54",  5.77,  6.18})
Aadd(aRegQA1,{"NB5429", "  18", " 1,55",  5.64,  6.06})
Aadd(aRegQA1,{"NB5429", "  18", " 1,56",  5.52,  5.94})
Aadd(aRegQA1,{"NB5429", "  18", " 1,57",  5.39,  5.82})
Aadd(aRegQA1,{"NB5429", "  18", " 1,58",  5.26,  5.71})
Aadd(aRegQA1,{"NB5429", "  18", " 1,59",  5.14,  5.59})
Aadd(aRegQA1,{"NB5429", "  18", " 1,60",  5.01,  5.48})
Aadd(aRegQA1,{"NB5429", "  18", " 1,61",  4.90,  5.37})
Aadd(aRegQA1,{"NB5429", "  18", " 1,62",  4.80,  5.26})
Aadd(aRegQA1,{"NB5429", "  18", " 1,63",  4.69,  5.16})
Aadd(aRegQA1,{"NB5429", "  18", " 1,64",  4.58,  5.05})
Aadd(aRegQA1,{"NB5429", "  18", " 1,65",  4.48,  4.95})
Aadd(aRegQA1,{"NB5429", "  18", " 1,66",  4.37,  4.85})
Aadd(aRegQA1,{"NB5429", "  18", " 1,67",  4.26,  4.75})
Aadd(aRegQA1,{"NB5429", "  18", " 1,68",  4.15,  4.65})
Aadd(aRegQA1,{"NB5429", "  18", " 1,69",  4.05,  4.55})
Aadd(aRegQA1,{"NB5429", "  18", " 1,70",  3.94,  4.46})
Aadd(aRegQA1,{"NB5429", "  18", " 1,71",  3.85,  4.36})
Aadd(aRegQA1,{"NB5429", "  18", " 1,72",  3.76,  4.27})
Aadd(aRegQA1,{"NB5429", "  18", " 1,73",  3.67,  4.18})
Aadd(aRegQA1,{"NB5429", "  18", " 1,74",  3.58,  4.09})
Aadd(aRegQA1,{"NB5429", "  18", " 1,75",  3.49,  4.01})
Aadd(aRegQA1,{"NB5429", "  18", " 1,76",  3.41,  3.98})
Aadd(aRegQA1,{"NB5429", "  18", " 1,77",  3.32,  3.84})
Aadd(aRegQA1,{"NB5429", "  18", " 1,78",  3.23,  3.75})
Aadd(aRegQA1,{"NB5429", "  18", " 1,79",  3.14,  3.67})
Aadd(aRegQA1,{"NB5429", "  18", " 1,80",  3.05,  3.59})
Aadd(aRegQA1,{"NB5429", "  18", " 1,81",  2.98,  3.51})
Aadd(aRegQA1,{"NB5429", "  18", " 1,82",  2.90,  3.44})
Aadd(aRegQA1,{"NB5429", "  18", " 1,83",  2.83,  3.36})
Aadd(aRegQA1,{"NB5429", "  18", " 1,84",  2.76,  3.29})
Aadd(aRegQA1,{"NB5429", "  18", " 1,85",  2.69,  3.22})
Aadd(aRegQA1,{"NB5429", "  18", " 1,86",  2.61,  3.14})
Aadd(aRegQA1,{"NB5429", "  18", " 1,87",  2.54,  3.07})
Aadd(aRegQA1,{"NB5429", "  18", " 1,88",  2.47,  3.01})
Aadd(aRegQA1,{"NB5429", "  18", " 1,89",  2.39,  2.94})
Aadd(aRegQA1,{"NB5429", "  18", " 1,90",  2.32,  2.87})
Aadd(aRegQA1,{"NB5429", "  18", " 1,91",  2.26,  2.81})
Aadd(aRegQA1,{"NB5429", "  18", " 1,92",  2.19,  2.74})
Aadd(aRegQA1,{"NB5429", "  18", " 1,93",  2.13,  2.68})
Aadd(aRegQA1,{"NB5429", "  18", " 1,94",  2.06,  2.62})
Aadd(aRegQA1,{"NB5429", "  18", " 1,95",  2.01,  2.56})
Aadd(aRegQA1,{"NB5429", "  18", " 1,96",  1.95,  2.50})
Aadd(aRegQA1,{"NB5429", "  18", " 1,97",  1.89,  2.44})
Aadd(aRegQA1,{"NB5429", "  18", " 1,98",  1.84,  2.39})
Aadd(aRegQA1,{"NB5429", "  18", " 1,99",  1.78,  2.33})
Aadd(aRegQA1,{"NB5429", "  18", " 2,00",  1.73,  2.27})
Aadd(aRegQA1,{"NB5429", "  18", " 2,01",  1.68,  2.22})
Aadd(aRegQA1,{"NB5429", "  18", " 2,02",  1.63,  2.17})
Aadd(aRegQA1,{"NB5429", "  18", " 2,03",  1.58,  2.12})
Aadd(aRegQA1,{"NB5429", "  18", " 2,04",  1.53,  2.07})
Aadd(aRegQA1,{"NB5429", "  18", " 2,05",  1.48,  2.02})
Aadd(aRegQA1,{"NB5429", "  18", " 2,06",  1.44,  1.97})
Aadd(aRegQA1,{"NB5429", "  18", " 2,07",  1.39,  1.92})
Aadd(aRegQA1,{"NB5429", "  18", " 2,08",  1.35,  1.88})
Aadd(aRegQA1,{"NB5429", "  18", " 2,09",  1.31,  1.83})
Aadd(aRegQA1,{"NB5429", "  18", " 2,10",  1.26,  1.79})
Aadd(aRegQA1,{"NB5429", "  18", " 2,11",  1.23,  1.74})
Aadd(aRegQA1,{"NB5429", "  18", " 2,12",  1.18,  1.70})
Aadd(aRegQA1,{"NB5429", "  18", " 2,13",  1.14,  1.66})
Aadd(aRegQA1,{"NB5429", "  18", " 2,14",  1.10,  1.62})
Aadd(aRegQA1,{"NB5429", "  18", " 2,15",  1.07,  1.58})
Aadd(aRegQA1,{"NB5429", "  18", " 2,16",  1.03,  1.54})
Aadd(aRegQA1,{"NB5429", "  18", " 2,17",  1.00,  1.50})
Aadd(aRegQA1,{"NB5429", "  18", " 2,18",  0.96,  1.46})
Aadd(aRegQA1,{"NB5429", "  18", " 2,19",  0.92,  1.43})
Aadd(aRegQA1,{"NB5429", "  18", " 2,20",  0.90,  1.39})
Aadd(aRegQA1,{"NB5429", "  18", " 2,21",  0.88,  1.36})
Aadd(aRegQA1,{"NB5429", "  18", " 2,22",  0.85,  1.32})
Aadd(aRegQA1,{"NB5429", "  18", " 2,23",  0.82,  1.29})
Aadd(aRegQA1,{"NB5429", "  18", " 2,24",  0.79,  1.25})
Aadd(aRegQA1,{"NB5429", "  18", " 2,25",  0.76,  1.22})
Aadd(aRegQA1,{"NB5429", "  18", " 2,26",  0.73,  1.19})
Aadd(aRegQA1,{"NB5429", "  18", " 2,27",  0.70,  1.16})
Aadd(aRegQA1,{"NB5429", "  18", " 2,28",  0.67,  1.13})
Aadd(aRegQA1,{"NB5429", "  18", " 2,29",  0.65,  1.10})
Aadd(aRegQA1,{"NB5429", "  18", " 2,30",  0.62,  1.07})
Aadd(aRegQA1,{"NB5429", "  18", " 2,31",  0.60,  1.04})
Aadd(aRegQA1,{"NB5429", "  18", " 2,32",  0.58,  1.02})
Aadd(aRegQA1,{"NB5429", "  18", " 2,33",  0.55,  0.99})
Aadd(aRegQA1,{"NB5429", "  18", " 2,34",  0.53,  0.96})
Aadd(aRegQA1,{"NB5429", "  18", " 2,35",  0.51,  0.94})
Aadd(aRegQA1,{"NB5429", "  18", " 2,36",  0.49,  0.91})
Aadd(aRegQA1,{"NB5429", "  18", " 2,37",  0.47,  0.89})
Aadd(aRegQA1,{"NB5429", "  18", " 2,38",  0.45,  0.87})
Aadd(aRegQA1,{"NB5429", "  18", " 2,39",  0.43,  0.84})
Aadd(aRegQA1,{"NB5429", "  18", " 2,40",  0.42,  0.82})
Aadd(aRegQA1,{"NB5429", "  18", " 2,41",  0.40,  0.80})
Aadd(aRegQA1,{"NB5429", "  18", " 2,42",  0.38,  0.78})
Aadd(aRegQA1,{"NB5429", "  18", " 2,43",  0.37,  0.75})
Aadd(aRegQA1,{"NB5429", "  18", " 2,44",  0.35,  0.73})
Aadd(aRegQA1,{"NB5429", "  18", " 2,45",  0.34,  0.71})
Aadd(aRegQA1,{"NB5429", "  18", " 2,46",  0.33,  0.69})
Aadd(aRegQA1,{"NB5429", "  18", " 2,47",  0.31,  0.68})
Aadd(aRegQA1,{"NB5429", "  18", " 2,48",  0.30,  0.66})
Aadd(aRegQA1,{"NB5429", "  18", " 2,49",  0.29,  0.64})
Aadd(aRegQA1,{"NB5429", "  18", " 2,50",  0.28,  0.62})
Aadd(aRegQA1,{"NB5429", "  18", " 2,51",  0.26,  0.60})
Aadd(aRegQA1,{"NB5429", "  18", " 2,52",  0.25,  0.59})
Aadd(aRegQA1,{"NB5429", "  18", " 2,53",  0.24,  0.57})
Aadd(aRegQA1,{"NB5429", "  18", " 2,54",  0.23,  0.55})
Aadd(aRegQA1,{"NB5429", "  18", " 2,55",  0.22,  0.54})
Aadd(aRegQA1,{"NB5429", "  18", " 2,56",  0.21,  0.52})
Aadd(aRegQA1,{"NB5429", "  18", " 2,57",  0.20,  0.51})
Aadd(aRegQA1,{"NB5429", "  18", " 2,58",  0.19,  0.49})
Aadd(aRegQA1,{"NB5429", "  18", " 2,59",  0.18,  0.48})
Aadd(aRegQA1,{"NB5429", "  18", " 2,60",  0.17,  0.47})
Aadd(aRegQA1,{"NB5429", "  18", " 2,61",  0.17,  0.45})
Aadd(aRegQA1,{"NB5429", "  18", " 2,62",  0.16,  0.44})
Aadd(aRegQA1,{"NB5429", "  18", " 2,63",  0.15,  0.43})
Aadd(aRegQA1,{"NB5429", "  18", " 2,64",  0.15,  0.41})
Aadd(aRegQA1,{"NB5429", "  18", " 2,65",  0.14,  0.40})
Aadd(aRegQA1,{"NB5429", "  18", " 2,66",  0.14,  0.39})
Aadd(aRegQA1,{"NB5429", "  18", " 2,67",  0.13,  0.38})
Aadd(aRegQA1,{"NB5429", "  18", " 2,68",  0.12,  0.37})
Aadd(aRegQA1,{"NB5429", "  18", " 2,69",  0.12,  0.36})
Aadd(aRegQA1,{"NB5429", "  18", " 2,70",  0.11,  0.35})
Aadd(aRegQA1,{"NB5429", "  18", " 2,71",  0.10,  0.34})
Aadd(aRegQA1,{"NB5429", "  18", " 2,72",  0.10,  0.33})
Aadd(aRegQA1,{"NB5429", "  18", " 2,73",  0.09,  0.32})
Aadd(aRegQA1,{"NB5429", "  18", " 2,74",  0.09,  0.31})
Aadd(aRegQA1,{"NB5429", "  18", " 2,75",  0.08,  0.30})
Aadd(aRegQA1,{"NB5429", "  18", " 2,76",  0.08,  0.29})
Aadd(aRegQA1,{"NB5429", "  18", " 2,77",  0.08,  0.28})
Aadd(aRegQA1,{"NB5429", "  18", " 2,78",  0.07,  0.27})
Aadd(aRegQA1,{"NB5429", "  18", " 2,79",  0.07,  0.26})
Aadd(aRegQA1,{"NB5429", "  18", " 2,80",  0.07,  0.26})
Aadd(aRegQA1,{"NB5429", "  18", " 2,81",  0.06,  0.25})
Aadd(aRegQA1,{"NB5429", "  18", " 2,82",  0.06,  0.24})
Aadd(aRegQA1,{"NB5429", "  18", " 2,83",  0.05,  0.23})
Aadd(aRegQA1,{"NB5429", "  18", " 2,84",  0.05,  0.23})
Aadd(aRegQA1,{"NB5429", "  18", " 2,85",  0.05,  0.22})
Aadd(aRegQA1,{"NB5429", "  18", " 2,86",  0.05,  0.21})
Aadd(aRegQA1,{"NB5429", "  18", " 2,87",  0.04,  0.21})
Aadd(aRegQA1,{"NB5429", "  18", " 2,88",  0.04,  0.20})
Aadd(aRegQA1,{"NB5429", "  18", " 2,89",  0.04,  0.19})
Aadd(aRegQA1,{"NB5429", "  18", " 2,90",  0.04,  0.19})
Aadd(aRegQA1,{"NB5429", "  18", " 2,91",  0.04,  0.18})
Aadd(aRegQA1,{"NB5429", "  18", " 2,92",  0.03,  0.17})
Aadd(aRegQA1,{"NB5429", "  18", " 2,93",  0.03,  0.17})
Aadd(aRegQA1,{"NB5429", "  18", " 2,94",  0.03,  0.16})
Aadd(aRegQA1,{"NB5429", "  18", " 2,95",  0.03,  0.16})
Aadd(aRegQA1,{"NB5429", "  18", " 2,96",  0.03,  0.15})
Aadd(aRegQA1,{"NB5429", "  18", " 2,97",  0.03,  0.15})
Aadd(aRegQA1,{"NB5429", "  18", " 2,98",  0.03,  0.14})
Aadd(aRegQA1,{"NB5429", "  18", " 2,99",  0.02,  0.14})
Aadd(aRegQA1,{"NB5429", "  18", " 3,00",  0.02,  0.13})
Aadd(aRegQA1,{"NB5429", "  18", " 3,01",  0.02,  0.13})
Aadd(aRegQA1,{"NB5429", "  18", " 3,02",  0.02,  0.13})
Aadd(aRegQA1,{"NB5429", "  18", " 3,03",  0.02,  0.12})
Aadd(aRegQA1,{"NB5429", "  18", " 3,04",  0.02,  0.12})
Aadd(aRegQA1,{"NB5429", "  18", " 3,05",  0.02,  0.11})
Aadd(aRegQA1,{"NB5429", "  18", " 3,06",  0.02,  0.11})
Aadd(aRegQA1,{"NB5429", "  18", " 3,07",  0.02,  0.11})
Aadd(aRegQA1,{"NB5429", "  18", " 3,08",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  18", " 3,09",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  18", " 3,10",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  18", " 3,11",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  18", " 3,12",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  18", " 3,13",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  18", " 3,14",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  18", " 3,15",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  18", " 3,16",  0.01,  0.08})
Aadd(aRegQA1,{"NB5429", "  18", " 3,17",  0.01,  0.08})
Aadd(aRegQA1,{"NB5429", "  18", " 3,18",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  18", " 3,19",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  18", " 3,20",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  18", " 3,21",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  18", " 3,22",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  18", " 3,23",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  18", " 3,24",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  18", " 3,25",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  18", " 3,26",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  18", " 3,27",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  18", " 3,28",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  18", " 3,29",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  18", " 3,30",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  18", " 3,31",  0.00,  0.05})
Aadd(aRegQA1,{"NB5429", "  18", " 3,32",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,33",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,34",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,35",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,36",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,37",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,38",  0.00,  0.04})
Aadd(aRegQA1,{"NB5429", "  18", " 3,39",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,40",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  18", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  18", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  18", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  25", " 0,10", 45.06, 46.02})
Aadd(aRegQA1,{"NB5429", "  25", " 0,20", 42.16, 42.07})
Aadd(aRegQA1,{"NB5429", "  25", " 0,30", 38.33, 38.21})
Aadd(aRegQA1,{"NB5429", "  25", " 0,31", 37.94, 37.83})
Aadd(aRegQA1,{"NB5429", "  25", " 0,32", 37.58, 37.45})
Aadd(aRegQA1,{"NB5429", "  25", " 0,33", 37.20, 37.07})
Aadd(aRegQA1,{"NB5429", "  25", " 0,34", 36.83, 36.69})
Aadd(aRegQA1,{"NB5429", "  25", " 0,35", 36.44, 36.32})
Aadd(aRegQA1,{"NB5429", "  25", " 0,36", 36.08, 35.94})
Aadd(aRegQA1,{"NB5429", "  25", " 0,37", 35.71, 35.57})
Aadd(aRegQA1,{"NB5429", "  25", " 0,38", 35.34, 35.20})
Aadd(aRegQA1,{"NB5429", "  25", " 0,39", 34.97, 34.83})
Aadd(aRegQA1,{"NB5429", "  25", " 0,40", 34.61, 34.46})
Aadd(aRegQA1,{"NB5429", "  25", " 0,41", 34.24, 34.09})
Aadd(aRegQA1,{"NB5429", "  25", " 0,42", 33.88, 33.72})
Aadd(aRegQA1,{"NB5429", "  25", " 0,43", 33.52, 33.36})
Aadd(aRegQA1,{"NB5429", "  25", " 0,44", 33.16, 33.00})
Aadd(aRegQA1,{"NB5429", "  25", " 0,45", 32.80, 32.64})
Aadd(aRegQA1,{"NB5429", "  25", " 0,46", 32.44, 32.28})
Aadd(aRegQA1,{"NB5429", "  25", " 0,47", 32.08, 31.92})
Aadd(aRegQA1,{"NB5429", "  25", " 0,48", 31.73, 31.56})
Aadd(aRegQA1,{"NB5429", "  25", " 0,49", 31.37, 31.21})
Aadd(aRegQA1,{"NB5429", "  25", " 0,50", 31.02, 30.85})
Aadd(aRegQA1,{"NB5429", "  25", " 0,51", 30.67, 30.50})
Aadd(aRegQA1,{"NB5429", "  25", " 0,52", 30.32, 30.15})
Aadd(aRegQA1,{"NB5429", "  25", " 0,53", 29.07, 29.81})
Aadd(aRegQA1,{"NB5429", "  25", " 0,54", 29.63, 29.46})
Aadd(aRegQA1,{"NB5429", "  25", " 0,55", 29.28, 29.12})
Aadd(aRegQA1,{"NB5429", "  25", " 0,56", 28.93, 28.77})
Aadd(aRegQA1,{"NB5429", "  25", " 0,57", 28.60, 28.43})
Aadd(aRegQA1,{"NB5429", "  25", " 0,58", 28.26, 28.10})
Aadd(aRegQA1,{"NB5429", "  25", " 0,59", 27.92, 27.76})
Aadd(aRegQA1,{"NB5429", "  25", " 0,60", 27.59, 27.43})
Aadd(aRegQA1,{"NB5429", "  25", " 0,61", 27.26, 27.09})
Aadd(aRegQA1,{"NB5429", "  25", " 0,62", 26.92, 26.76})
Aadd(aRegQA1,{"NB5429", "  25", " 0,63", 26.59, 26.43})
Aadd(aRegQA1,{"NB5429", "  25", " 0,64", 26.27, 26.11})
Aadd(aRegQA1,{"NB5429", "  25", " 0,65", 25.94, 25.78})
Aadd(aRegQA1,{"NB5429", "  25", " 0,66", 25.61, 25.46})
Aadd(aRegQA1,{"NB5429", "  25", " 0,67", 25.29, 25.14})
Aadd(aRegQA1,{"NB5429", "  25", " 0,68", 24.97, 24.83})
Aadd(aRegQA1,{"NB5429", "  25", " 0,69", 24.66, 24.51})
Aadd(aRegQA1,{"NB5429", "  25", " 0,70", 24.34, 24.20})
Aadd(aRegQA1,{"NB5429", "  25", " 0,71", 24.02, 23.89})
Aadd(aRegQA1,{"NB5429", "  25", " 0,72", 23.71, 23.58})
Aadd(aRegQA1,{"NB5429", "  25", " 0,73", 23.40, 23.27})
Aadd(aRegQA1,{"NB5429", "  25", " 0,74", 23.09, 22.96})
Aadd(aRegQA1,{"NB5429", "  25", " 0,75", 22.79, 22.65})
Aadd(aRegQA1,{"NB5429", "  25", " 0,76", 22.48, 22.36})
Aadd(aRegQA1,{"NB5429", "  25", " 0,77", 22.18, 22.06})
Aadd(aRegQA1,{"NB5429", "  25", " 0,78", 21.89, 22.77})
Aadd(aRegQA1,{"NB5429", "  25", " 0,79", 21.59, 21.48})
Aadd(aRegQA1,{"NB5429", "  25", " 0,80", 21.29, 21.19})
Aadd(aRegQA1,{"NB5429", "  25", " 0,81", 21.00, 20.90})
Aadd(aRegQA1,{"NB5429", "  25", " 0,82", 20.71, 20.61})
Aadd(aRegQA1,{"NB5429", "  25", " 0,83", 20.42, 20.33})
Aadd(aRegQA1,{"NB5429", "  25", " 0,84", 20.14, 20.05})
Aadd(aRegQA1,{"NB5429", "  25", " 0,85", 19.86, 19.77})
Aadd(aRegQA1,{"NB5429", "  25", " 0,86", 19.57, 17.49})
Aadd(aRegQA1,{"NB5429", "  25", " 0,87", 19.30, 19.21})
Aadd(aRegQA1,{"NB5429", "  25", " 0,88", 19.02, 18.94})
Aadd(aRegQA1,{"NB5429", "  25", " 0,89", 18.74, 18.67})
Aadd(aRegQA1,{"NB5429", "  25", " 0,90", 18.47, 18.41})
Aadd(aRegQA1,{"NB5429", "  25", " 0,91", 18.20, 18.14})
Aadd(aRegQA1,{"NB5429", "  25", " 0,92", 17.94, 17.88})
Aadd(aRegQA1,{"NB5429", "  25", " 0,93", 17.67, 17.62})
Aadd(aRegQA1,{"NB5429", "  25", " 0,94", 17.41, 17.36})
Aadd(aRegQA1,{"NB5429", "  25", " 0,95", 17.15, 17.11})
Aadd(aRegQA1,{"NB5429", "  25", " 0,96", 16.89, 16.85})
Aadd(aRegQA1,{"NB5429", "  25", " 0,97", 16.63, 16.60})
Aadd(aRegQA1,{"NB5429", "  25", " 0,98", 16.38, 16.30})
Aadd(aRegQA1,{"NB5429", "  25", " 0,99", 16.13, 16.10})
Aadd(aRegQA1,{"NB5429", "  25", " 1,00", 15.88, 15.81})
Aadd(aRegQA1,{"NB5429", "  25", " 1,01", 15.63, 15.62})
Aadd(aRegQA1,{"NB5429", "  25", " 1,02", 15.39, 15.38})
Aadd(aRegQA1,{"NB5429", "  25", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  25", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  25", " 1,05", 14.67, 14.69})
Aadd(aRegQA1,{"NB5429", "  25", " 1,06", 14.44, 14.46})
Aadd(aRegQA1,{"NB5429", "  25", " 1,07", 14.21, 14.23})
Aadd(aRegQA1,{"NB5429", "  25", " 1,08", 13.98, 14.01})
Aadd(aRegQA1,{"NB5429", "  25", " 1,09", 13.75, 13.79})
Aadd(aRegQA1,{"NB5429", "  25", " 1,10", 13.52, 13.57})
Aadd(aRegQA1,{"NB5429", "  25", " 1,11", 13.30, 13.35})
Aadd(aRegQA1,{"NB5429", "  25", " 1,12", 13.08, 13.14})
Aadd(aRegQA1,{"NB5429", "  25", " 1,13", 12.86, 12.92})
Aadd(aRegQA1,{"NB5429", "  25", " 1,14", 12.65, 12.71})
Aadd(aRegQA1,{"NB5429", "  25", " 1,15", 12.44, 12.51})
Aadd(aRegQA1,{"NB5429", "  25", " 1,16", 12.22, 12.30})
Aadd(aRegQA1,{"NB5429", "  25", " 1,17", 12.02, 12.10})
Aadd(aRegQA1,{"NB5429", "  25", " 1,18", 11.81, 11.90})
Aadd(aRegQA1,{"NB5429", "  25", " 1,19", 11.61, 11.70})
Aadd(aRegQA1,{"NB5429", "  25", " 1,20", 11.41, 11.51})
Aadd(aRegQA1,{"NB5429", "  25", " 1,21", 11.21, 11.31})
Aadd(aRegQA1,{"NB5429", "  25", " 1,22", 11.01, 11.12})
Aadd(aRegQA1,{"NB5429", "  25", " 1,23", 10.81, 10.93})
Aadd(aRegQA1,{"NB5429", "  25", " 1,24", 10.62, 10.75})
Aadd(aRegQA1,{"NB5429", "  25", " 1,25", 10.43, 10.56})
Aadd(aRegQA1,{"NB5429", "  25", " 1,26", 10.25, 10.38})
Aadd(aRegQA1,{"NB5429", "  25", " 1,27", 10.06, 10.20})
Aadd(aRegQA1,{"NB5429", "  25", " 1,28",  9.88, 10.03})
Aadd(aRegQA1,{"NB5429", "  25", " 1,29",  9.70,  9.85})
Aadd(aRegQA1,{"NB5429", "  25", " 1,30",  9.52,  9.68})
Aadd(aRegQA1,{"NB5429", "  25", " 1,31",  9.34,  9.51})
Aadd(aRegQA1,{"NB5429", "  25", " 1,32",  9.17,  9.34})
Aadd(aRegQA1,{"NB5429", "  25", " 1,33",  9.00,  9.18})
Aadd(aRegQA1,{"NB5429", "  25", " 1,34",  8.82,  9.01})
Aadd(aRegQA1,{"NB5429", "  25", " 1,35",  8.65,  8.85})
Aadd(aRegQA1,{"NB5429", "  25", " 1,36",  8.50,  8.69})
Aadd(aRegQA1,{"NB5429", "  25", " 1,37",  8.32,  8.53})
Aadd(aRegQA1,{"NB5429", "  25", " 1,38",  8.16,  8.38})
Aadd(aRegQA1,{"NB5429", "  25", " 1,39",  8.00,  8.23})
Aadd(aRegQA1,{"NB5429", "  25", " 1,40",  7.85,  8.08})
Aadd(aRegQA1,{"NB5429", "  25", " 1,41",  7.69,  7.93})
Aadd(aRegQA1,{"NB5429", "  25", " 1,42",  7.54,  7.78})
Aadd(aRegQA1,{"NB5429", "  25", " 1,43",  7.39,  7.64})
Aadd(aRegQA1,{"NB5429", "  25", " 1,44",  7.25,  7.49})
Aadd(aRegQA1,{"NB5429", "  25", " 1,45",  7.10,  7.35})
Aadd(aRegQA1,{"NB5429", "  25", " 1,46",  6.96,  7.21})
Aadd(aRegQA1,{"NB5429", "  25", " 1,47",  6.82,  7.08})
Aadd(aRegQA1,{"NB5429", "  25", " 1,48",  6.69,  6.94})
Aadd(aRegQA1,{"NB5429", "  25", " 1,49",  6.54,  6.81})
Aadd(aRegQA1,{"NB5429", "  25", " 1,50",  6.40,  6.68})
Aadd(aRegQA1,{"NB5429", "  25", " 1,51",  6.25,  6.55})
Aadd(aRegQA1,{"NB5429", "  25", " 1,52",  6.14,  6.43})
Aadd(aRegQA1,{"NB5429", "  25", " 1,53",  6.01,  6.30})
Aadd(aRegQA1,{"NB5429", "  25", " 1,54",  5.88,  6.18})
Aadd(aRegQA1,{"NB5429", "  25", " 1,55",  5.76,  6.06})
Aadd(aRegQA1,{"NB5429", "  25", " 1,56",  5.64,  5.94})
Aadd(aRegQA1,{"NB5429", "  25", " 1,57",  5.53,  5.82})
Aadd(aRegQA1,{"NB5429", "  25", " 1,58",  5.40,  5.71})
Aadd(aRegQA1,{"NB5429", "  25", " 1,59",  5.29,  5.59})
Aadd(aRegQA1,{"NB5429", "  25", " 1,60",  5.16,  5.48})
Aadd(aRegQA1,{"NB5429", "  25", " 1,61",  5.05,  5.37})
Aadd(aRegQA1,{"NB5429", "  25", " 1,62",  4.94,  5.26})
Aadd(aRegQA1,{"NB5429", "  25", " 1,63",  4.83,  5.16})
Aadd(aRegQA1,{"NB5429", "  25", " 1,64",  4.72,  5.05})
Aadd(aRegQA1,{"NB5429", "  25", " 1,65",  4.61,  4.95})
Aadd(aRegQA1,{"NB5429", "  25", " 1,66",  4.51,  4.85})
Aadd(aRegQA1,{"NB5429", "  25", " 1,67",  4.41,  4.75})
Aadd(aRegQA1,{"NB5429", "  25", " 1,68",  4.31,  4.65})
Aadd(aRegQA1,{"NB5429", "  25", " 1,69",  4.21,  4.55})
Aadd(aRegQA1,{"NB5429", "  25", " 1,70",  4.11,  4.46})
Aadd(aRegQA1,{"NB5429", "  25", " 1,71",  4.01,  4.36})
Aadd(aRegQA1,{"NB5429", "  25", " 1,72",  3.92,  4.27})
Aadd(aRegQA1,{"NB5429", "  25", " 1,73",  3.83,  4.18})
Aadd(aRegQA1,{"NB5429", "  25", " 1,74",  3.74,  4.09})
Aadd(aRegQA1,{"NB5429", "  25", " 1,75",  3.65,  4.01})
Aadd(aRegQA1,{"NB5429", "  25", " 1,76",  3.56,  3.98})
Aadd(aRegQA1,{"NB5429", "  25", " 1,77",  3.47,  3.84})
Aadd(aRegQA1,{"NB5429", "  25", " 1,78",  3.39,  3.75})
Aadd(aRegQA1,{"NB5429", "  25", " 1,79",  3.30,  3.67})
Aadd(aRegQA1,{"NB5429", "  25", " 1,80",  3.22,  3.59})
Aadd(aRegQA1,{"NB5429", "  25", " 1,81",  3.14,  3.51})
Aadd(aRegQA1,{"NB5429", "  25", " 1,82",  3.07,  3.44})
Aadd(aRegQA1,{"NB5429", "  25", " 1,83",  2.99,  3.36})
Aadd(aRegQA1,{"NB5429", "  25", " 1,84",  2.91,  3.29})
Aadd(aRegQA1,{"NB5429", "  25", " 1,85",  2.84,  3.22})
Aadd(aRegQA1,{"NB5429", "  25", " 1,86",  2.77,  3.14})
Aadd(aRegQA1,{"NB5429", "  25", " 1,87",  2.70,  3.07})
Aadd(aRegQA1,{"NB5429", "  25", " 1,88",  2.63,  3.01})
Aadd(aRegQA1,{"NB5429", "  25", " 1,89",  2.56,  2.94})
Aadd(aRegQA1,{"NB5429", "  25", " 1,90",  2.50,  2.87})
Aadd(aRegQA1,{"NB5429", "  25", " 1,91",  2.43,  2.81})
Aadd(aRegQA1,{"NB5429", "  25", " 1,92",  2.36,  2.74})
Aadd(aRegQA1,{"NB5429", "  25", " 1,93",  2.30,  2.68})
Aadd(aRegQA1,{"NB5429", "  25", " 1,94",  2.24,  2.62})
Aadd(aRegQA1,{"NB5429", "  25", " 1,95",  2.18,  2.56})
Aadd(aRegQA1,{"NB5429", "  25", " 1,96",  2.12,  2.50})
Aadd(aRegQA1,{"NB5429", "  25", " 1,97",  2.06,  2.44})
Aadd(aRegQA1,{"NB5429", "  25", " 1,98",  2.01,  2.39})
Aadd(aRegQA1,{"NB5429", "  25", " 1,99",  1.95,  2.33})
Aadd(aRegQA1,{"NB5429", "  25", " 2,00",  1.90,  2.27})
Aadd(aRegQA1,{"NB5429", "  25", " 2,01",  1.85,  2.22})
Aadd(aRegQA1,{"NB5429", "  25", " 2,02",  1.80,  2.17})
Aadd(aRegQA1,{"NB5429", "  25", " 2,03",  1.75,  2.12})
Aadd(aRegQA1,{"NB5429", "  25", " 2,04",  1.70,  2.07})
Aadd(aRegQA1,{"NB5429", "  25", " 2,05",  1.65,  2.02})
Aadd(aRegQA1,{"NB5429", "  25", " 2,06",  1.60,  1.97})
Aadd(aRegQA1,{"NB5429", "  25", " 2,07",  1.56,  1.92})
Aadd(aRegQA1,{"NB5429", "  25", " 2,08",  1.51,  1.88})
Aadd(aRegQA1,{"NB5429", "  25", " 2,09",  1.47,  1.83})
Aadd(aRegQA1,{"NB5429", "  25", " 2,10",  1.43,  1.79})
Aadd(aRegQA1,{"NB5429", "  25", " 2,11",  1.38,  1.74})
Aadd(aRegQA1,{"NB5429", "  25", " 2,12",  1.34,  1.70})
Aadd(aRegQA1,{"NB5429", "  25", " 2,13",  1.30,  1.66})
Aadd(aRegQA1,{"NB5429", "  25", " 2,14",  1.27,  1.62})
Aadd(aRegQA1,{"NB5429", "  25", " 2,15",  1.23,  1.58})
Aadd(aRegQA1,{"NB5429", "  25", " 2,16",  1.19,  1.54})
Aadd(aRegQA1,{"NB5429", "  25", " 2,17",  1.17,  1.50})
Aadd(aRegQA1,{"NB5429", "  25", " 2,18",  1.12,  1.46})
Aadd(aRegQA1,{"NB5429", "  25", " 2,19",  1.08,  1.43})
Aadd(aRegQA1,{"NB5429", "  25", " 2,20",  1.05,  1.39})
Aadd(aRegQA1,{"NB5429", "  25", " 2,21",  1.02,  1.36})
Aadd(aRegQA1,{"NB5429", "  25", " 2,22",  0.99,  1.32})
Aadd(aRegQA1,{"NB5429", "  25", " 2,23",  0.96,  1.29})
Aadd(aRegQA1,{"NB5429", "  25", " 2,24",  0.93,  1.25})
Aadd(aRegQA1,{"NB5429", "  25", " 2,25",  0.90,  1.22})
Aadd(aRegQA1,{"NB5429", "  25", " 2,26",  0.87,  1.19})
Aadd(aRegQA1,{"NB5429", "  25", " 2,27",  0.84,  1.16})
Aadd(aRegQA1,{"NB5429", "  25", " 2,28",  0.81,  1.13})
Aadd(aRegQA1,{"NB5429", "  25", " 2,29",  0.78,  1.10})
Aadd(aRegQA1,{"NB5429", "  25", " 2,30",  0.76,  1.07})
Aadd(aRegQA1,{"NB5429", "  25", " 2,31",  0.73,  1.04})
Aadd(aRegQA1,{"NB5429", "  25", " 2,32",  0.71,  1.02})
Aadd(aRegQA1,{"NB5429", "  25", " 2,33",  0.69,  0.99})
Aadd(aRegQA1,{"NB5429", "  25", " 2,34",  0.66,  0.96})
Aadd(aRegQA1,{"NB5429", "  25", " 2,35",  0.64,  0.94})
Aadd(aRegQA1,{"NB5429", "  25", " 2,36",  0.62,  0.91})
Aadd(aRegQA1,{"NB5429", "  25", " 2,37",  0.60,  0.89})
Aadd(aRegQA1,{"NB5429", "  25", " 2,38",  0.58,  0.87})
Aadd(aRegQA1,{"NB5429", "  25", " 2,39",  0.56,  0.84})
Aadd(aRegQA1,{"NB5429", "  25", " 2,40",  0.54,  0.82})
Aadd(aRegQA1,{"NB5429", "  25", " 2,41",  0.52,  0.80})
Aadd(aRegQA1,{"NB5429", "  25", " 2,42",  0.50,  0.78})
Aadd(aRegQA1,{"NB5429", "  25", " 2,43",  0.48,  0.75})
Aadd(aRegQA1,{"NB5429", "  25", " 2,44",  0.46,  0.73})
Aadd(aRegQA1,{"NB5429", "  25", " 2,45",  0.45,  0.71})
Aadd(aRegQA1,{"NB5429", "  25", " 2,46",  0.43,  0.69})
Aadd(aRegQA1,{"NB5429", "  25", " 2,47",  0.42,  0.68})
Aadd(aRegQA1,{"NB5429", "  25", " 2,48",  0.40,  0.66})
Aadd(aRegQA1,{"NB5429", "  25", " 2,49",  0.38,  0.64})
Aadd(aRegQA1,{"NB5429", "  25", " 2,50",  0.37,  0.62})
Aadd(aRegQA1,{"NB5429", "  25", " 2,51",  0.36,  0.60})
Aadd(aRegQA1,{"NB5429", "  25", " 2,52",  0.34,  0.59})
Aadd(aRegQA1,{"NB5429", "  25", " 2,53",  0.33,  0.57})
Aadd(aRegQA1,{"NB5429", "  25", " 2,54",  0.32,  0.55})
Aadd(aRegQA1,{"NB5429", "  25", " 2,55",  0.30,  0.54})
Aadd(aRegQA1,{"NB5429", "  25", " 2,56",  0.29,  0.52})
Aadd(aRegQA1,{"NB5429", "  25", " 2,57",  0.28,  0.51})
Aadd(aRegQA1,{"NB5429", "  25", " 2,58",  0.27,  0.49})
Aadd(aRegQA1,{"NB5429", "  25", " 2,59",  0.26,  0.48})
Aadd(aRegQA1,{"NB5429", "  25", " 2,60",  0.25,  0.47})
Aadd(aRegQA1,{"NB5429", "  25", " 2,61",  0.24,  0.45})
Aadd(aRegQA1,{"NB5429", "  25", " 2,62",  0.23,  0.44})
Aadd(aRegQA1,{"NB5429", "  25", " 2,63",  0.22,  0.43})
Aadd(aRegQA1,{"NB5429", "  25", " 2,64",  0.21,  0.41})
Aadd(aRegQA1,{"NB5429", "  25", " 2,65",  0.20,  0.40})
Aadd(aRegQA1,{"NB5429", "  25", " 2,66",  0.20,  0.39})
Aadd(aRegQA1,{"NB5429", "  25", " 2,67",  0.19,  0.38})
Aadd(aRegQA1,{"NB5429", "  25", " 2,68",  0.19,  0.37})
Aadd(aRegQA1,{"NB5429", "  25", " 2,69",  0.18,  0.36})
Aadd(aRegQA1,{"NB5429", "  25", " 2,70",  0.17,  0.35})
Aadd(aRegQA1,{"NB5429", "  25", " 2,71",  0.16,  0.34})
Aadd(aRegQA1,{"NB5429", "  25", " 2,72",  0.16,  0.33})
Aadd(aRegQA1,{"NB5429", "  25", " 2,73",  0.15,  0.32})
Aadd(aRegQA1,{"NB5429", "  25", " 2,74",  0.14,  0.31})
Aadd(aRegQA1,{"NB5429", "  25", " 2,75",  0.14,  0.30})
Aadd(aRegQA1,{"NB5429", "  25", " 2,76",  0.13,  0.29})
Aadd(aRegQA1,{"NB5429", "  25", " 2,77",  0.13,  0.28})
Aadd(aRegQA1,{"NB5429", "  25", " 2,78",  0.12,  0.27})
Aadd(aRegQA1,{"NB5429", "  25", " 2,79",  0.12,  0.26})
Aadd(aRegQA1,{"NB5429", "  25", " 2,80",  0.11,  0.26})
Aadd(aRegQA1,{"NB5429", "  25", " 2,81",  0.11,  0.25})
Aadd(aRegQA1,{"NB5429", "  25", " 2,82",  0.10,  0.24})
Aadd(aRegQA1,{"NB5429", "  25", " 2,83",  0.10,  0.23})
Aadd(aRegQA1,{"NB5429", "  25", " 2,84",  0.09,  0.23})
Aadd(aRegQA1,{"NB5429", "  25", " 2,85",  0.08,  0.22})
Aadd(aRegQA1,{"NB5429", "  25", " 2,86",  0.08,  0.21})
Aadd(aRegQA1,{"NB5429", "  25", " 2,87",  0.08,  0.21})
Aadd(aRegQA1,{"NB5429", "  25", " 2,88",  0.08,  0.20})
Aadd(aRegQA1,{"NB5429", "  25", " 2,89",  0.07,  0.19})
Aadd(aRegQA1,{"NB5429", "  25", " 2,90",  0.07,  0.19})
Aadd(aRegQA1,{"NB5429", "  25", " 2,91",  0.07,  0.18})
Aadd(aRegQA1,{"NB5429", "  25", " 2,92",  0.06,  0.17})
Aadd(aRegQA1,{"NB5429", "  25", " 2,93",  0.06,  0.17})
Aadd(aRegQA1,{"NB5429", "  25", " 2,94",  0.06,  0.16})
Aadd(aRegQA1,{"NB5429", "  25", " 2,95",  0.05,  0.16})
Aadd(aRegQA1,{"NB5429", "  25", " 2,96",  0.05,  0.15})
Aadd(aRegQA1,{"NB5429", "  25", " 2,97",  0.05,  0.15})
Aadd(aRegQA1,{"NB5429", "  25", " 2,98",  0.05,  0.14})
Aadd(aRegQA1,{"NB5429", "  25", " 2,99",  0.04,  0.14})
Aadd(aRegQA1,{"NB5429", "  25", " 3,00",  0.04,  0.13})
Aadd(aRegQA1,{"NB5429", "  25", " 3,01",  0.04,  0.13})
Aadd(aRegQA1,{"NB5429", "  25", " 3,02",  0.04,  0.13})
Aadd(aRegQA1,{"NB5429", "  25", " 3,03",  0.04,  0.12})
Aadd(aRegQA1,{"NB5429", "  25", " 3,04",  0.03,  0.12})
Aadd(aRegQA1,{"NB5429", "  25", " 3,05",  0.03,  0.11})
Aadd(aRegQA1,{"NB5429", "  25", " 3,06",  0.03,  0.11})
Aadd(aRegQA1,{"NB5429", "  25", " 3,07",  0.03,  0.11})
Aadd(aRegQA1,{"NB5429", "  25", " 3,08",  0.03,  0.10})
Aadd(aRegQA1,{"NB5429", "  25", " 3,09",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  25", " 3,10",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  25", " 3,11",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  25", " 3,12",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  25", " 3,13",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  25", " 3,14",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  25", " 3,15",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  25", " 3,16",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  25", " 3,17",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  25", " 3,18",  0.02,  0.07})
Aadd(aRegQA1,{"NB5429", "  25", " 3,19",  0.02,  0.07})
Aadd(aRegQA1,{"NB5429", "  25", " 3,20",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  25", " 3,21",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  25", " 3,22",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  25", " 3,23",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  25", " 3,24",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  25", " 3,25",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  25", " 3,26",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  25", " 3,27",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  25", " 3,28",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  25", " 3,29",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  25", " 3,30",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  25", " 3,31",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  25", " 3,32",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,33",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,34",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,35",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,36",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,37",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,38",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  25", " 3,39",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,40",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  25", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  25", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  25", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  30", " 0,10", 45.06, 46.02})
Aadd(aRegQA1,{"NB5429", "  30", " 0,20", 42.16, 42.07})
Aadd(aRegQA1,{"NB5429", "  30", " 0,30", 38.33, 38.21})
Aadd(aRegQA1,{"NB5429", "  30", " 0,31", 37.94, 37.83})
Aadd(aRegQA1,{"NB5429", "  30", " 0,32", 37.58, 37.45})
Return(aRegQA1)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuEPD_4	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza Tabela para estimacao de porcentagem defeituo≥±±
±±≥			 ≥ sa do Lote 												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuEPD_4()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuEPD_4()
Local aRegQA1 := {}
Aadd(aRegQA1,{"NB5429", "  30", " 0,33", 37.20, 37.07})
Aadd(aRegQA1,{"NB5429", "  30", " 0,34", 36.83, 36.69})
Aadd(aRegQA1,{"NB5429", "  30", " 0,35", 36.44, 36.32})
Aadd(aRegQA1,{"NB5429", "  30", " 0,36", 36.08, 35.94})
Aadd(aRegQA1,{"NB5429", "  30", " 0,37", 35.71, 35.57})
Aadd(aRegQA1,{"NB5429", "  30", " 0,38", 35.34, 35.20})
Aadd(aRegQA1,{"NB5429", "  30", " 0,39", 34.97, 34.83})
Aadd(aRegQA1,{"NB5429", "  30", " 0,40", 34.61, 34.46})
Aadd(aRegQA1,{"NB5429", "  30", " 0,41", 34.24, 34.09})
Aadd(aRegQA1,{"NB5429", "  30", " 0,42", 33.88, 33.72})
Aadd(aRegQA1,{"NB5429", "  30", " 0,43", 33.52, 33.36})
Aadd(aRegQA1,{"NB5429", "  30", " 0,44", 33.16, 33.00})
Aadd(aRegQA1,{"NB5429", "  30", " 0,45", 32.80, 32.64})
Aadd(aRegQA1,{"NB5429", "  30", " 0,46", 32.44, 32.28})
Aadd(aRegQA1,{"NB5429", "  30", " 0,47", 32.08, 31.92})
Aadd(aRegQA1,{"NB5429", "  30", " 0,48", 31.73, 31.56})
Aadd(aRegQA1,{"NB5429", "  30", " 0,49", 31.37, 31.21})
Aadd(aRegQA1,{"NB5429", "  30", " 0,50", 31.02, 30.85})
Aadd(aRegQA1,{"NB5429", "  30", " 0,51", 30.67, 30.50})
Aadd(aRegQA1,{"NB5429", "  30", " 0,52", 30.32, 30.15})
Aadd(aRegQA1,{"NB5429", "  30", " 0,53", 29.07, 29.81})
Aadd(aRegQA1,{"NB5429", "  30", " 0,54", 29.63, 29.46})
Aadd(aRegQA1,{"NB5429", "  30", " 0,55", 29.28, 29.12})
Aadd(aRegQA1,{"NB5429", "  30", " 0,56", 28.93, 28.77})
Aadd(aRegQA1,{"NB5429", "  30", " 0,57", 28.60, 28.43})
Aadd(aRegQA1,{"NB5429", "  30", " 0,58", 28.26, 28.10})
Aadd(aRegQA1,{"NB5429", "  30", " 0,59", 27.92, 27.76})
Aadd(aRegQA1,{"NB5429", "  30", " 0,60", 27.59, 27.43})
Aadd(aRegQA1,{"NB5429", "  30", " 0,61", 27.26, 27.09})
Aadd(aRegQA1,{"NB5429", "  30", " 0,62", 26.92, 26.76})
Aadd(aRegQA1,{"NB5429", "  30", " 0,63", 26.59, 26.43})
Aadd(aRegQA1,{"NB5429", "  30", " 0,64", 26.27, 26.11})
Aadd(aRegQA1,{"NB5429", "  30", " 0,65", 25.94, 25.78})
Aadd(aRegQA1,{"NB5429", "  30", " 0,66", 25.61, 25.46})
Aadd(aRegQA1,{"NB5429", "  30", " 0,67", 25.29, 25.14})
Aadd(aRegQA1,{"NB5429", "  30", " 0,68", 24.97, 24.83})
Aadd(aRegQA1,{"NB5429", "  30", " 0,69", 24.66, 24.51})
Aadd(aRegQA1,{"NB5429", "  30", " 0,70", 24.34, 24.20})
Aadd(aRegQA1,{"NB5429", "  30", " 0,71", 24.02, 23.89})
Aadd(aRegQA1,{"NB5429", "  30", " 0,72", 23.71, 23.58})
Aadd(aRegQA1,{"NB5429", "  30", " 0,73", 23.40, 23.27})
Aadd(aRegQA1,{"NB5429", "  30", " 0,74", 23.09, 22.96})
Aadd(aRegQA1,{"NB5429", "  30", " 0,75", 22.79, 22.65})
Aadd(aRegQA1,{"NB5429", "  30", " 0,76", 22.48, 22.36})
Aadd(aRegQA1,{"NB5429", "  30", " 0,77", 22.18, 22.06})
Aadd(aRegQA1,{"NB5429", "  30", " 0,78", 21.89, 22.77})
Aadd(aRegQA1,{"NB5429", "  30", " 0,79", 21.59, 21.48})
Aadd(aRegQA1,{"NB5429", "  30", " 0,80", 21.29, 21.19})
Aadd(aRegQA1,{"NB5429", "  30", " 0,81", 21.00, 20.90})
Aadd(aRegQA1,{"NB5429", "  30", " 0,82", 20.71, 20.61})
Aadd(aRegQA1,{"NB5429", "  30", " 0,83", 20.42, 20.33})
Aadd(aRegQA1,{"NB5429", "  30", " 0,84", 20.14, 20.05})
Aadd(aRegQA1,{"NB5429", "  30", " 0,85", 19.86, 19.77})
Aadd(aRegQA1,{"NB5429", "  30", " 0,86", 19.57, 17.49})
Aadd(aRegQA1,{"NB5429", "  30", " 0,87", 19.30, 19.21})
Aadd(aRegQA1,{"NB5429", "  30", " 0,88", 19.02, 18.94})
Aadd(aRegQA1,{"NB5429", "  30", " 0,89", 18.74, 18.67})
Aadd(aRegQA1,{"NB5429", "  30", " 0,90", 18.47, 18.41})
Aadd(aRegQA1,{"NB5429", "  30", " 0,91", 18.20, 18.14})
Aadd(aRegQA1,{"NB5429", "  30", " 0,92", 17.94, 17.88})
Aadd(aRegQA1,{"NB5429", "  30", " 0,93", 17.67, 17.62})
Aadd(aRegQA1,{"NB5429", "  30", " 0,94", 17.41, 17.36})
Aadd(aRegQA1,{"NB5429", "  30", " 0,95", 17.15, 17.11})
Aadd(aRegQA1,{"NB5429", "  30", " 0,96", 16.89, 16.85})
Aadd(aRegQA1,{"NB5429", "  30", " 0,97", 16.63, 16.60})
Aadd(aRegQA1,{"NB5429", "  30", " 0,98", 16.38, 16.30})
Aadd(aRegQA1,{"NB5429", "  30", " 0,99", 16.13, 16.10})
Aadd(aRegQA1,{"NB5429", "  30", " 1,00", 15.88, 15.81})
Aadd(aRegQA1,{"NB5429", "  30", " 1,01", 15.63, 15.62})
Aadd(aRegQA1,{"NB5429", "  30", " 1,02", 15.39, 15.38})
Aadd(aRegQA1,{"NB5429", "  30", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  30", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  30", " 1,05", 14.67, 14.69})
Aadd(aRegQA1,{"NB5429", "  30", " 1,06", 14.44, 14.46})
Aadd(aRegQA1,{"NB5429", "  30", " 1,07", 14.21, 14.23})
Aadd(aRegQA1,{"NB5429", "  30", " 1,08", 13.98, 14.01})
Aadd(aRegQA1,{"NB5429", "  30", " 1,09", 13.75, 13.79})
Aadd(aRegQA1,{"NB5429", "  30", " 1,10", 13.52, 13.57})
Aadd(aRegQA1,{"NB5429", "  30", " 1,11", 13.30, 13.35})
Aadd(aRegQA1,{"NB5429", "  30", " 1,12", 13.08, 13.14})
Aadd(aRegQA1,{"NB5429", "  30", " 1,13", 12.86, 12.92})
Aadd(aRegQA1,{"NB5429", "  30", " 1,14", 12.65, 12.71})
Aadd(aRegQA1,{"NB5429", "  30", " 1,15", 12.44, 12.51})
Aadd(aRegQA1,{"NB5429", "  30", " 1,16", 12.22, 12.30})
Aadd(aRegQA1,{"NB5429", "  30", " 1,17", 12.02, 12.10})
Aadd(aRegQA1,{"NB5429", "  30", " 1,18", 11.81, 11.90})
Aadd(aRegQA1,{"NB5429", "  30", " 1,19", 11.61, 11.70})
Aadd(aRegQA1,{"NB5429", "  30", " 1,20", 11.41, 11.51})
Aadd(aRegQA1,{"NB5429", "  30", " 1,21", 11.21, 11.31})
Aadd(aRegQA1,{"NB5429", "  30", " 1,22", 11.01, 11.12})
Aadd(aRegQA1,{"NB5429", "  30", " 1,23", 10.81, 10.93})
Aadd(aRegQA1,{"NB5429", "  30", " 1,24", 10.62, 10.75})
Aadd(aRegQA1,{"NB5429", "  30", " 1,25", 10.43, 10.56})
Aadd(aRegQA1,{"NB5429", "  30", " 1,26", 10.25, 10.38})
Aadd(aRegQA1,{"NB5429", "  30", " 1,27", 10.06, 10.20})
Aadd(aRegQA1,{"NB5429", "  30", " 1,28",  9.88, 10.03})
Aadd(aRegQA1,{"NB5429", "  30", " 1,29",  9.70,  9.85})
Aadd(aRegQA1,{"NB5429", "  30", " 1,30",  9.52,  9.68})
Aadd(aRegQA1,{"NB5429", "  30", " 1,31",  9.34,  9.51})
Aadd(aRegQA1,{"NB5429", "  30", " 1,32",  9.17,  9.34})
Aadd(aRegQA1,{"NB5429", "  30", " 1,33",  9.00,  9.18})
Aadd(aRegQA1,{"NB5429", "  30", " 1,34",  8.82,  9.01})
Aadd(aRegQA1,{"NB5429", "  30", " 1,35",  8.65,  8.85})
Aadd(aRegQA1,{"NB5429", "  30", " 1,36",  8.50,  8.69})
Aadd(aRegQA1,{"NB5429", "  30", " 1,37",  8.32,  8.53})
Aadd(aRegQA1,{"NB5429", "  30", " 1,38",  8.16,  8.38})
Aadd(aRegQA1,{"NB5429", "  30", " 1,39",  8.00,  8.23})
Aadd(aRegQA1,{"NB5429", "  30", " 1,40",  7.85,  8.08})
Aadd(aRegQA1,{"NB5429", "  30", " 1,41",  7.69,  7.93})
Aadd(aRegQA1,{"NB5429", "  30", " 1,42",  7.54,  7.78})
Aadd(aRegQA1,{"NB5429", "  30", " 1,43",  7.39,  7.64})
Aadd(aRegQA1,{"NB5429", "  30", " 1,44",  7.25,  7.49})
Aadd(aRegQA1,{"NB5429", "  30", " 1,45",  7.10,  7.35})
Aadd(aRegQA1,{"NB5429", "  30", " 1,46",  6.96,  7.21})
Aadd(aRegQA1,{"NB5429", "  30", " 1,47",  6.82,  7.08})
Aadd(aRegQA1,{"NB5429", "  30", " 1,48",  6.69,  6.94})
Aadd(aRegQA1,{"NB5429", "  30", " 1,49",  6.54,  6.81})
Aadd(aRegQA1,{"NB5429", "  30", " 1,50",  6.40,  6.68})
Aadd(aRegQA1,{"NB5429", "  30", " 1,51",  6.25,  6.55})
Aadd(aRegQA1,{"NB5429", "  30", " 1,52",  6.14,  6.43})
Aadd(aRegQA1,{"NB5429", "  30", " 1,53",  6.01,  6.30})
Aadd(aRegQA1,{"NB5429", "  30", " 1,54",  5.88,  6.18})
Aadd(aRegQA1,{"NB5429", "  30", " 1,55",  5.76,  6.06})
Aadd(aRegQA1,{"NB5429", "  30", " 1,56",  5.64,  5.94})
Aadd(aRegQA1,{"NB5429", "  30", " 1,57",  5.53,  5.82})
Aadd(aRegQA1,{"NB5429", "  30", " 1,58",  5.40,  5.71})
Aadd(aRegQA1,{"NB5429", "  30", " 1,59",  5.29,  5.59})
Aadd(aRegQA1,{"NB5429", "  30", " 1,60",  5.16,  5.48})
Aadd(aRegQA1,{"NB5429", "  30", " 1,61",  5.05,  5.37})
Aadd(aRegQA1,{"NB5429", "  30", " 1,62",  4.94,  5.26})
Aadd(aRegQA1,{"NB5429", "  30", " 1,63",  4.83,  5.16})
Aadd(aRegQA1,{"NB5429", "  30", " 1,64",  4.72,  5.05})
Aadd(aRegQA1,{"NB5429", "  30", " 1,65",  4.61,  4.95})
Aadd(aRegQA1,{"NB5429", "  30", " 1,66",  4.51,  4.85})
Aadd(aRegQA1,{"NB5429", "  30", " 1,67",  4.41,  4.75})
Aadd(aRegQA1,{"NB5429", "  30", " 1,68",  4.31,  4.65})
Aadd(aRegQA1,{"NB5429", "  30", " 1,69",  4.21,  4.55})
Aadd(aRegQA1,{"NB5429", "  30", " 1,70",  4.11,  4.46})
Aadd(aRegQA1,{"NB5429", "  30", " 1,71",  4.01,  4.36})
Aadd(aRegQA1,{"NB5429", "  30", " 1,72",  3.92,  4.27})
Aadd(aRegQA1,{"NB5429", "  30", " 1,73",  3.83,  4.18})
Aadd(aRegQA1,{"NB5429", "  30", " 1,74",  3.74,  4.09})
Aadd(aRegQA1,{"NB5429", "  30", " 1,75",  3.65,  4.01})
Aadd(aRegQA1,{"NB5429", "  30", " 1,76",  3.56,  3.98})
Aadd(aRegQA1,{"NB5429", "  30", " 1,77",  3.47,  3.84})
Aadd(aRegQA1,{"NB5429", "  30", " 1,78",  3.39,  3.75})
Aadd(aRegQA1,{"NB5429", "  30", " 1,79",  3.30,  3.67})
Aadd(aRegQA1,{"NB5429", "  30", " 1,80",  3.22,  3.59})
Aadd(aRegQA1,{"NB5429", "  30", " 1,81",  3.14,  3.51})
Aadd(aRegQA1,{"NB5429", "  30", " 1,82",  3.07,  3.44})
Aadd(aRegQA1,{"NB5429", "  30", " 1,83",  2.99,  3.36})
Aadd(aRegQA1,{"NB5429", "  30", " 1,84",  2.91,  3.29})
Aadd(aRegQA1,{"NB5429", "  30", " 1,85",  2.84,  3.22})
Aadd(aRegQA1,{"NB5429", "  30", " 1,86",  2.77,  3.14})
Aadd(aRegQA1,{"NB5429", "  30", " 1,87",  2.70,  3.07})
Aadd(aRegQA1,{"NB5429", "  30", " 1,88",  2.63,  3.01})
Aadd(aRegQA1,{"NB5429", "  30", " 1,89",  2.56,  2.94})
Aadd(aRegQA1,{"NB5429", "  30", " 1,90",  2.50,  2.87})
Aadd(aRegQA1,{"NB5429", "  30", " 1,91",  2.43,  2.81})
Aadd(aRegQA1,{"NB5429", "  30", " 1,92",  2.36,  2.74})
Aadd(aRegQA1,{"NB5429", "  30", " 1,93",  2.30,  2.68})
Aadd(aRegQA1,{"NB5429", "  30", " 1,94",  2.24,  2.62})
Aadd(aRegQA1,{"NB5429", "  30", " 1,95",  2.18,  2.56})
Aadd(aRegQA1,{"NB5429", "  30", " 1,96",  2.12,  2.50})
Aadd(aRegQA1,{"NB5429", "  30", " 1,97",  2.06,  2.44})
Aadd(aRegQA1,{"NB5429", "  30", " 1,98",  2.01,  2.39})
Aadd(aRegQA1,{"NB5429", "  30", " 1,99",  1.95,  2.33})
Aadd(aRegQA1,{"NB5429", "  30", " 2,00",  1.90,  2.27})
Aadd(aRegQA1,{"NB5429", "  30", " 2,01",  1.85,  2.22})
Aadd(aRegQA1,{"NB5429", "  30", " 2,02",  1.80,  2.17})
Aadd(aRegQA1,{"NB5429", "  30", " 2,03",  1.75,  2.12})
Aadd(aRegQA1,{"NB5429", "  30", " 2,04",  1.70,  2.07})
Aadd(aRegQA1,{"NB5429", "  30", " 2,05",  1.65,  2.02})
Aadd(aRegQA1,{"NB5429", "  30", " 2,06",  1.60,  1.97})
Aadd(aRegQA1,{"NB5429", "  30", " 2,07",  1.56,  1.92})
Aadd(aRegQA1,{"NB5429", "  30", " 2,08",  1.51,  1.88})
Aadd(aRegQA1,{"NB5429", "  30", " 2,09",  1.47,  1.83})
Aadd(aRegQA1,{"NB5429", "  30", " 2,10",  1.43,  1.79})
Aadd(aRegQA1,{"NB5429", "  30", " 2,11",  1.38,  1.74})
Aadd(aRegQA1,{"NB5429", "  30", " 2,12",  1.34,  1.70})
Aadd(aRegQA1,{"NB5429", "  30", " 2,13",  1.30,  1.66})
Aadd(aRegQA1,{"NB5429", "  30", " 2,14",  1.27,  1.62})
Aadd(aRegQA1,{"NB5429", "  30", " 2,15",  1.23,  1.58})
Aadd(aRegQA1,{"NB5429", "  30", " 2,16",  1.19,  1.54})
Aadd(aRegQA1,{"NB5429", "  30", " 2,17",  1.17,  1.50})
Aadd(aRegQA1,{"NB5429", "  30", " 2,18",  1.12,  1.46})
Aadd(aRegQA1,{"NB5429", "  30", " 2,19",  1.08,  1.43})
Aadd(aRegQA1,{"NB5429", "  30", " 2,20",  1.05,  1.39})
Aadd(aRegQA1,{"NB5429", "  30", " 2,21",  1.02,  1.36})
Aadd(aRegQA1,{"NB5429", "  30", " 2,22",  0.99,  1.32})
Aadd(aRegQA1,{"NB5429", "  30", " 2,23",  0.96,  1.29})
Aadd(aRegQA1,{"NB5429", "  30", " 2,24",  0.93,  1.25})
Aadd(aRegQA1,{"NB5429", "  30", " 2,25",  0.90,  1.22})
Aadd(aRegQA1,{"NB5429", "  30", " 2,26",  0.87,  1.19})
Aadd(aRegQA1,{"NB5429", "  30", " 2,27",  0.84,  1.16})
Aadd(aRegQA1,{"NB5429", "  30", " 2,28",  0.81,  1.13})
Aadd(aRegQA1,{"NB5429", "  30", " 2,29",  0.78,  1.10})
Aadd(aRegQA1,{"NB5429", "  30", " 2,30",  0.76,  1.07})
Aadd(aRegQA1,{"NB5429", "  30", " 2,31",  0.73,  1.04})
Aadd(aRegQA1,{"NB5429", "  30", " 2,32",  0.71,  1.02})
Aadd(aRegQA1,{"NB5429", "  30", " 2,33",  0.69,  0.99})
Aadd(aRegQA1,{"NB5429", "  30", " 2,34",  0.66,  0.96})
Aadd(aRegQA1,{"NB5429", "  30", " 2,35",  0.64,  0.94})
Aadd(aRegQA1,{"NB5429", "  30", " 2,36",  0.62,  0.91})
Aadd(aRegQA1,{"NB5429", "  30", " 2,37",  0.60,  0.89})
Aadd(aRegQA1,{"NB5429", "  30", " 2,38",  0.58,  0.87})
Aadd(aRegQA1,{"NB5429", "  30", " 2,39",  0.56,  0.84})
Aadd(aRegQA1,{"NB5429", "  30", " 2,40",  0.54,  0.82})
Aadd(aRegQA1,{"NB5429", "  30", " 2,41",  0.52,  0.80})
Aadd(aRegQA1,{"NB5429", "  30", " 2,42",  0.50,  0.78})
Aadd(aRegQA1,{"NB5429", "  30", " 2,43",  0.48,  0.75})
Aadd(aRegQA1,{"NB5429", "  30", " 2,44",  0.46,  0.73})
Aadd(aRegQA1,{"NB5429", "  30", " 2,45",  0.45,  0.71})
Aadd(aRegQA1,{"NB5429", "  30", " 2,46",  0.43,  0.69})
Aadd(aRegQA1,{"NB5429", "  30", " 2,47",  0.42,  0.68})
Aadd(aRegQA1,{"NB5429", "  30", " 2,48",  0.40,  0.66})
Aadd(aRegQA1,{"NB5429", "  30", " 2,49",  0.38,  0.64})
Aadd(aRegQA1,{"NB5429", "  30", " 2,50",  0.37,  0.62})
Aadd(aRegQA1,{"NB5429", "  30", " 2,51",  0.36,  0.60})
Aadd(aRegQA1,{"NB5429", "  30", " 2,52",  0.34,  0.59})
Aadd(aRegQA1,{"NB5429", "  30", " 2,53",  0.33,  0.57})
Aadd(aRegQA1,{"NB5429", "  30", " 2,54",  0.32,  0.55})
Aadd(aRegQA1,{"NB5429", "  30", " 2,55",  0.30,  0.54})
Aadd(aRegQA1,{"NB5429", "  30", " 2,56",  0.29,  0.52})
Aadd(aRegQA1,{"NB5429", "  30", " 2,57",  0.28,  0.51})
Aadd(aRegQA1,{"NB5429", "  30", " 2,58",  0.27,  0.49})
Aadd(aRegQA1,{"NB5429", "  30", " 2,59",  0.26,  0.48})
Aadd(aRegQA1,{"NB5429", "  30", " 2,60",  0.25,  0.47})
Aadd(aRegQA1,{"NB5429", "  30", " 2,61",  0.24,  0.45})
Aadd(aRegQA1,{"NB5429", "  30", " 2,62",  0.23,  0.44})
Aadd(aRegQA1,{"NB5429", "  30", " 2,63",  0.22,  0.43})
Aadd(aRegQA1,{"NB5429", "  30", " 2,64",  0.21,  0.41})
Aadd(aRegQA1,{"NB5429", "  30", " 2,65",  0.20,  0.40})
Aadd(aRegQA1,{"NB5429", "  30", " 2,66",  0.20,  0.39})
Aadd(aRegQA1,{"NB5429", "  30", " 2,67",  0.19,  0.38})
Aadd(aRegQA1,{"NB5429", "  30", " 2,68",  0.19,  0.37})
Aadd(aRegQA1,{"NB5429", "  30", " 2,69",  0.18,  0.36})
Aadd(aRegQA1,{"NB5429", "  30", " 2,70",  0.17,  0.35})
Aadd(aRegQA1,{"NB5429", "  30", " 2,71",  0.16,  0.34})
Aadd(aRegQA1,{"NB5429", "  30", " 2,72",  0.16,  0.33})
Aadd(aRegQA1,{"NB5429", "  30", " 2,73",  0.15,  0.32})
Aadd(aRegQA1,{"NB5429", "  30", " 2,74",  0.14,  0.31})
Aadd(aRegQA1,{"NB5429", "  30", " 2,75",  0.14,  0.30})
Aadd(aRegQA1,{"NB5429", "  30", " 2,76",  0.13,  0.29})
Aadd(aRegQA1,{"NB5429", "  30", " 2,77",  0.13,  0.28})
Aadd(aRegQA1,{"NB5429", "  30", " 2,78",  0.12,  0.27})
Aadd(aRegQA1,{"NB5429", "  30", " 2,79",  0.12,  0.26})
Aadd(aRegQA1,{"NB5429", "  30", " 2,80",  0.11,  0.26})
Aadd(aRegQA1,{"NB5429", "  30", " 2,81",  0.11,  0.25})
Aadd(aRegQA1,{"NB5429", "  30", " 2,82",  0.10,  0.24})
Aadd(aRegQA1,{"NB5429", "  30", " 2,83",  0.10,  0.23})
Aadd(aRegQA1,{"NB5429", "  30", " 2,84",  0.09,  0.23})
Aadd(aRegQA1,{"NB5429", "  30", " 2,85",  0.08,  0.22})
Aadd(aRegQA1,{"NB5429", "  30", " 2,86",  0.08,  0.21})
Aadd(aRegQA1,{"NB5429", "  30", " 2,87",  0.08,  0.21})
Aadd(aRegQA1,{"NB5429", "  30", " 2,88",  0.08,  0.20})
Aadd(aRegQA1,{"NB5429", "  30", " 2,89",  0.07,  0.19})
Aadd(aRegQA1,{"NB5429", "  30", " 2,90",  0.07,  0.19})
Aadd(aRegQA1,{"NB5429", "  30", " 2,91",  0.07,  0.18})
Aadd(aRegQA1,{"NB5429", "  30", " 2,92",  0.06,  0.17})
Aadd(aRegQA1,{"NB5429", "  30", " 2,93",  0.06,  0.17})
Aadd(aRegQA1,{"NB5429", "  30", " 2,94",  0.06,  0.16})
Aadd(aRegQA1,{"NB5429", "  30", " 2,95",  0.05,  0.16})
Aadd(aRegQA1,{"NB5429", "  30", " 2,96",  0.05,  0.15})
Aadd(aRegQA1,{"NB5429", "  30", " 2,97",  0.05,  0.15})
Aadd(aRegQA1,{"NB5429", "  30", " 2,98",  0.05,  0.14})
Aadd(aRegQA1,{"NB5429", "  30", " 2,99",  0.04,  0.14})
Aadd(aRegQA1,{"NB5429", "  30", " 3,00",  0.04,  0.13})
Aadd(aRegQA1,{"NB5429", "  30", " 3,01",  0.04,  0.13})
Aadd(aRegQA1,{"NB5429", "  30", " 3,02",  0.04,  0.13})
Aadd(aRegQA1,{"NB5429", "  30", " 3,03",  0.04,  0.12})
Aadd(aRegQA1,{"NB5429", "  30", " 3,04",  0.03,  0.12})
Aadd(aRegQA1,{"NB5429", "  30", " 3,05",  0.03,  0.11})
Aadd(aRegQA1,{"NB5429", "  30", " 3,06",  0.03,  0.11})
Aadd(aRegQA1,{"NB5429", "  30", " 3,07",  0.03,  0.11})
Aadd(aRegQA1,{"NB5429", "  30", " 3,08",  0.03,  0.10})
Aadd(aRegQA1,{"NB5429", "  30", " 3,09",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  30", " 3,10",  0.02,  0.10})
Aadd(aRegQA1,{"NB5429", "  30", " 3,11",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  30", " 3,12",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  30", " 3,13",  0.02,  0.09})
Aadd(aRegQA1,{"NB5429", "  30", " 3,14",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  30", " 3,15",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  30", " 3,16",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  30", " 3,17",  0.02,  0.08})
Aadd(aRegQA1,{"NB5429", "  30", " 3,18",  0.02,  0.07})
Aadd(aRegQA1,{"NB5429", "  30", " 3,19",  0.02,  0.07})
Aadd(aRegQA1,{"NB5429", "  30", " 3,20",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  30", " 3,21",  0.01,  0.07})
Aadd(aRegQA1,{"NB5429", "  30", " 3,22",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  30", " 3,23",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  30", " 3,24",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  30", " 3,25",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  30", " 3,26",  0.01,  0.06})
Aadd(aRegQA1,{"NB5429", "  30", " 3,27",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  30", " 3,28",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  30", " 3,29",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  30", " 3,30",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  30", " 3,31",  0.01,  0.05})
Aadd(aRegQA1,{"NB5429", "  30", " 3,32",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,33",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,34",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,35",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,36",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,37",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,38",  0.01,  0.04})
Aadd(aRegQA1,{"NB5429", "  30", " 3,39",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,40",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,41",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,42",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,43",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,44",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,45",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,46",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,47",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,48",  0.00,  0.03})
Aadd(aRegQA1,{"NB5429", "  30", " 3,49",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,50",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,51",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,52",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,53",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,54",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,55",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,56",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,57",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,58",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,59",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,60",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,61",  0.00,  0.02})
Aadd(aRegQA1,{"NB5429", "  30", " 3,62",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,63",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  30", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  40", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", "  40", " 0,20", 42.11, 42.07})
Aadd(aRegQA1,{"NB5429", "  40", " 0,30", 38.27, 38.21})
Aadd(aRegQA1,{"NB5429", "  40", " 0,31", 37.88, 37.83})
Aadd(aRegQA1,{"NB5429", "  40", " 0,32", 37.51, 37.45})
Aadd(aRegQA1,{"NB5429", "  40", " 0,33", 37.13, 37.07})
Aadd(aRegQA1,{"NB5429", "  40", " 0,34", 36.75, 36.69})
Aadd(aRegQA1,{"NB5429", "  40", " 0,35", 36.38, 36.32})
Aadd(aRegQA1,{"NB5429", "  40", " 0,36", 36.01, 35.94})
Aadd(aRegQA1,{"NB5429", "  40", " 0,37", 35.63, 35.57})
Aadd(aRegQA1,{"NB5429", "  40", " 0,38", 35.26, 35.20})
Aadd(aRegQA1,{"NB5429", "  40", " 0,39", 34.89, 34.83})
Aadd(aRegQA1,{"NB5429", "  40", " 0,40", 34.51, 34.46})
Aadd(aRegQA1,{"NB5429", "  40", " 0,41", 34.16, 34.09})
Aadd(aRegQA1,{"NB5429", "  40", " 0,42", 33.79, 33.72})
Aadd(aRegQA1,{"NB5429", "  40", " 0,43", 33.43, 33.36})
Aadd(aRegQA1,{"NB5429", "  40", " 0,44", 33.07, 33.00})
Aadd(aRegQA1,{"NB5429", "  40", " 0,45", 32.71, 32.64})
Aadd(aRegQA1,{"NB5429", "  40", " 0,46", 32.35, 32.28})
Aadd(aRegQA1,{"NB5429", "  40", " 0,47", 31.99, 31.92})
Aadd(aRegQA1,{"NB5429", "  40", " 0,48", 31.64, 31.56})
Aadd(aRegQA1,{"NB5429", "  40", " 0,49", 31.28, 31.21})
Aadd(aRegQA1,{"NB5429", "  40", " 0,50", 30.93, 30.85})
Aadd(aRegQA1,{"NB5429", "  40", " 0,51", 30.58, 30.50})
Aadd(aRegQA1,{"NB5429", "  40", " 0,52", 30.23, 30.15})
Aadd(aRegQA1,{"NB5429", "  40", " 0,53", 29.58, 29.81})
Aadd(aRegQA1,{"NB5429", "  40", " 0,54", 29.53, 29.46})
Aadd(aRegQA1,{"NB5429", "  40", " 0,55", 29.18, 29.12})
Aadd(aRegQA1,{"NB5429", "  40", " 0,56", 28.85, 28.77})
Aadd(aRegQA1,{"NB5429", "  40", " 0,57", 28.51, 28.43})
Aadd(aRegQA1,{"NB5429", "  40", " 0,58", 28.17, 28.10})
Aadd(aRegQA1,{"NB5429", "  40", " 0,59", 27.83, 27.76})
Aadd(aRegQA1,{"NB5429", "  40", " 0,60", 27.50, 27.43})
Aadd(aRegQA1,{"NB5429", "  40", " 0,61", 27.16, 27.09})
Aadd(aRegQA1,{"NB5429", "  40", " 0,62", 26.83, 26.76})
Aadd(aRegQA1,{"NB5429", "  40", " 0,63", 26.50, 26.43})
Aadd(aRegQA1,{"NB5429", "  40", " 0,64", 26.18, 26.11})
Aadd(aRegQA1,{"NB5429", "  40", " 0,65", 25.85, 25.78})
Aadd(aRegQA1,{"NB5429", "  40", " 0,66", 25.53, 25.46})
Aadd(aRegQA1,{"NB5429", "  40", " 0,67", 25.21, 25.14})
Aadd(aRegQA1,{"NB5429", "  40", " 0,68", 24.89, 24.83})
Aadd(aRegQA1,{"NB5429", "  40", " 0,69", 24.57, 24.51})
Aadd(aRegQA1,{"NB5429", "  40", " 0,70", 24.26, 24.20})
Aadd(aRegQA1,{"NB5429", "  40", " 0,71", 23.95, 23.89})
Aadd(aRegQA1,{"NB5429", "  40", " 0,72", 23.64, 23.58})
Aadd(aRegQA1,{"NB5429", "  40", " 0,73", 23.33, 23.27})
Aadd(aRegQA1,{"NB5429", "  40", " 0,74", 23.02, 22.96})
Aadd(aRegQA1,{"NB5429", "  40", " 0,75", 22.72, 22.65})
Aadd(aRegQA1,{"NB5429", "  40", " 0,76", 22.42, 22.36})
Aadd(aRegQA1,{"NB5429", "  40", " 0,77", 22.12, 22.06})
Aadd(aRegQA1,{"NB5429", "  40", " 0,78", 21.83, 22.77})
Aadd(aRegQA1,{"NB5429", "  40", " 0,79", 21.53, 21.48})
Aadd(aRegQA1,{"NB5429", "  40", " 0,80", 22.24, 21.19})
Aadd(aRegQA1,{"NB5429", "  40", " 0,81", 20.95, 20.90})
Aadd(aRegQA1,{"NB5429", "  40", " 0,82", 20.66, 20.61})
Aadd(aRegQA1,{"NB5429", "  40", " 0,83", 20.37, 20.33})
Aadd(aRegQA1,{"NB5429", "  40", " 0,84", 20.09, 20.05})
Aadd(aRegQA1,{"NB5429", "  40", " 0,85", 19.81, 19.77})
Aadd(aRegQA1,{"NB5429", "  40", " 0,86", 19.53, 17.49})
Aadd(aRegQA1,{"NB5429", "  40", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", "  40", " 0,88", 18.97, 18.94})
Aadd(aRegQA1,{"NB5429", "  40", " 0,89", 18.70, 18.67})
Aadd(aRegQA1,{"NB5429", "  40", " 0,90", 18.43, 18.41})
Aadd(aRegQA1,{"NB5429", "  40", " 0,91", 18.16, 18.14})
Aadd(aRegQA1,{"NB5429", "  40", " 0,92", 17.90, 17.88})
Aadd(aRegQA1,{"NB5429", "  40", " 0,93", 17.64, 17.62})
Aadd(aRegQA1,{"NB5429", "  40", " 0,94", 17.38, 17.36})
Aadd(aRegQA1,{"NB5429", "  40", " 0,95", 17.12, 17.11})
Aadd(aRegQA1,{"NB5429", "  40", " 0,96", 16.87, 16.85})
Aadd(aRegQA1,{"NB5429", "  40", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", "  40", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", "  40", " 0,99", 16.12, 16.10})
Aadd(aRegQA1,{"NB5429", "  40", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", "  40", " 1,01", 15.63, 15.62})
Aadd(aRegQA1,{"NB5429", "  40", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", "  40", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  40", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  40", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", "  40", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", "  40", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", "  40", " 1,08", 13.99, 14.01})
Aadd(aRegQA1,{"NB5429", "  40", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", "  40", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", "  40", " 1,11", 13.33, 13.35})
Aadd(aRegQA1,{"NB5429", "  40", " 1,12", 13.11, 13.14})
Aadd(aRegQA1,{"NB5429", "  40", " 1,13", 12.90, 12.92})
Aadd(aRegQA1,{"NB5429", "  40", " 1,14", 12.68, 12.71})
Aadd(aRegQA1,{"NB5429", "  40", " 1,15", 12.47, 12.51})
Aadd(aRegQA1,{"NB5429", "  40", " 1,16", 12.26, 12.30})
Aadd(aRegQA1,{"NB5429", "  40", " 1,17", 12.05, 12.10})
Aadd(aRegQA1,{"NB5429", "  40", " 1,18", 11.85, 11.90})
Aadd(aRegQA1,{"NB5429", "  40", " 1,19", 11.65, 11.70})
Aadd(aRegQA1,{"NB5429", "  40", " 1,20", 11.45, 11.51})
Aadd(aRegQA1,{"NB5429", "  40", " 1,21", 11.26, 11.31})
Aadd(aRegQA1,{"NB5429", "  40", " 1,22", 11.06, 11.12})
Aadd(aRegQA1,{"NB5429", "  40", " 1,23", 10.88, 10.93})
Aadd(aRegQA1,{"NB5429", "  40", " 1,24", 10.69, 10.75})
Aadd(aRegQA1,{"NB5429", "  40", " 1,25", 10.50, 10.56})
Aadd(aRegQA1,{"NB5429", "  40", " 1,26", 10.32, 10.38})
Aadd(aRegQA1,{"NB5429", "  40", " 1,27", 10.13, 10.20})
Aadd(aRegQA1,{"NB5429", "  40", " 1,28",  9.95, 10.03})
Aadd(aRegQA1,{"NB5429", "  40", " 1,29",  9.78,  9.85})
Aadd(aRegQA1,{"NB5429", "  40", " 1,30",  9.60,  9.68})
Aadd(aRegQA1,{"NB5429", "  40", " 1,31",  9.43,  9.51})
Aadd(aRegQA1,{"NB5429", "  40", " 1,32",  9.26,  9.34})
Aadd(aRegQA1,{"NB5429", "  40", " 1,33",  9.09,  9.18})
Aadd(aRegQA1,{"NB5429", "  40", " 1,34",  8.92,  9.01})
Aadd(aRegQA1,{"NB5429", "  40", " 1,35",  8.76,  8.85})
Aadd(aRegQA1,{"NB5429", "  40", " 1,36",  8.60,  8.69})
Aadd(aRegQA1,{"NB5429", "  40", " 1,37",  8.43,  8.53})
Aadd(aRegQA1,{"NB5429", "  40", " 1,38",  8.27,  8.38})
Aadd(aRegQA1,{"NB5429", "  40", " 1,39",  8.12,  8.23})
Aadd(aRegQA1,{"NB5429", "  40", " 1,40",  7.96,  8.08})
Aadd(aRegQA1,{"NB5429", "  40", " 1,41",  7.81,  7.93})
Aadd(aRegQA1,{"NB5429", "  40", " 1,42",  7.66,  7.78})
Aadd(aRegQA1,{"NB5429", "  40", " 1,43",  7.52,  7.64})
Aadd(aRegQA1,{"NB5429", "  40", " 1,44",  7.37,  7.49})
Aadd(aRegQA1,{"NB5429", "  40", " 1,45",  7.23,  7.35})
Aadd(aRegQA1,{"NB5429", "  40", " 1,46",  7.09,  7.21})
Aadd(aRegQA1,{"NB5429", "  40", " 1,47",  6.95,  7.08})
Aadd(aRegQA1,{"NB5429", "  40", " 1,48",  6.81,  6.94})
Aadd(aRegQA1,{"NB5429", "  40", " 1,49",  6.68,  6.81})
Aadd(aRegQA1,{"NB5429", "  40", " 1,50",  6.55,  6.68})
Aadd(aRegQA1,{"NB5429", "  40", " 1,51",  6.41,  6.55})
Aadd(aRegQA1,{"NB5429", "  40", " 1,52",  6.29,  6.43})
Aadd(aRegQA1,{"NB5429", "  40", " 1,53",  6.16,  6.30})
Aadd(aRegQA1,{"NB5429", "  40", " 1,54",  6.04,  6.18})
Aadd(aRegQA1,{"NB5429", "  40", " 1,55",  5.90,  6.06})
Aadd(aRegQA1,{"NB5429", "  40", " 1,56",  5.80,  5.94})
Aadd(aRegQA1,{"NB5429", "  40", " 1,57",  5.67,  5.82})
Aadd(aRegQA1,{"NB5429", "  40", " 1,58",  5.56,  5.71})
Aadd(aRegQA1,{"NB5429", "  40", " 1,59",  5.44,  5.59})
Aadd(aRegQA1,{"NB5429", "  40", " 1,60",  5.33,  5.48})
Aadd(aRegQA1,{"NB5429", "  40", " 1,61",  5.21,  5.37})
Aadd(aRegQA1,{"NB5429", "  40", " 1,62",  5.10,  5.26})
Aadd(aRegQA1,{"NB5429", "  40", " 1,63",  5.00,  5.16})
Aadd(aRegQA1,{"NB5429", "  40", " 1,64",  4.82,  5.05})
Aadd(aRegQA1,{"NB5429", "  40", " 1,65",  4.78,  4.95})
Aadd(aRegQA1,{"NB5429", "  40", " 1,66",  4.68,  4.85})
Aadd(aRegQA1,{"NB5429", "  40", " 1,67",  4.57,  4.75})
Aadd(aRegQA1,{"NB5429", "  40", " 1,68",  4.49,  4.65})
Aadd(aRegQA1,{"NB5429", "  40", " 1,69",  4.39,  4.55})
Aadd(aRegQA1,{"NB5429", "  40", " 1,70",  4.29,  4.46})
Aadd(aRegQA1,{"NB5429", "  40", " 1,71",  4.20,  4.36})
Aadd(aRegQA1,{"NB5429", "  40", " 1,72",  4.11,  4.27})
Aadd(aRegQA1,{"NB5429", "  40", " 1,73",  4.02,  4.18})
Aadd(aRegQA1,{"NB5429", "  40", " 1,74",  3.93,  4.09})
Aadd(aRegQA1,{"NB5429", "  40", " 1,75",  3.84,  4.01})
Aadd(aRegQA1,{"NB5429", "  40", " 1,76",  3.75,  3.98})
Aadd(aRegQA1,{"NB5429", "  40", " 1,77",  3.64,  3.84})
Aadd(aRegQA1,{"NB5429", "  40", " 1,78",  3.58,  3.75})
Aadd(aRegQA1,{"NB5429", "  40", " 1,79",  3.50,  3.67})
Aadd(aRegQA1,{"NB5429", "  40", " 1,80",  3.42,  3.59})
Aadd(aRegQA1,{"NB5429", "  40", " 1,81",  3.34,  3.51})
Aadd(aRegQA1,{"NB5429", "  40", " 1,82",  3.26,  3.44})
Aadd(aRegQA1,{"NB5429", "  40", " 1,83",  3.18,  3.36})
Aadd(aRegQA1,{"NB5429", "  40", " 1,84",  3.10,  3.29})
Aadd(aRegQA1,{"NB5429", "  40", " 1,85",  3.03,  3.22})
Aadd(aRegQA1,{"NB5429", "  40", " 1,86",  2.96,  3.14})
Aadd(aRegQA1,{"NB5429", "  40", " 1,87",  2.89,  3.07})
Aadd(aRegQA1,{"NB5429", "  40", " 1,88",  2.82,  3.01})
Aadd(aRegQA1,{"NB5429", "  40", " 1,89",  2.75,  2.94})
Aadd(aRegQA1,{"NB5429", "  40", " 1,90",  2.69,  2.87})
Aadd(aRegQA1,{"NB5429", "  40", " 1,91",  2.63,  2.81})
Aadd(aRegQA1,{"NB5429", "  40", " 1,92",  2.56,  2.74})
Aadd(aRegQA1,{"NB5429", "  40", " 1,93",  2.50,  2.68})
Aadd(aRegQA1,{"NB5429", "  40", " 1,94",  2.44,  2.62})
Aadd(aRegQA1,{"NB5429", "  40", " 1,95",  2.38,  2.56})
Aadd(aRegQA1,{"NB5429", "  40", " 1,96",  2.32,  2.50})
Aadd(aRegQA1,{"NB5429", "  40", " 1,97",  2.26,  2.44})
Aadd(aRegQA1,{"NB5429", "  40", " 1,98",  2.21,  2.39})
Aadd(aRegQA1,{"NB5429", "  40", " 1,99",  2.15,  2.33})
Aadd(aRegQA1,{"NB5429", "  40", " 2,00",  2.09,  2.27})
Aadd(aRegQA1,{"NB5429", "  40", " 2,01",  2.04,  2.22})
Aadd(aRegQA1,{"NB5429", "  40", " 2,02",  1.99,  2.17})
Aadd(aRegQA1,{"NB5429", "  40", " 2,03",  1.94,  2.12})
Aadd(aRegQA1,{"NB5429", "  40", " 2,04",  1.89,  2.07})
Aadd(aRegQA1,{"NB5429", "  40", " 2,05",  1.84,  2.02})
Aadd(aRegQA1,{"NB5429", "  40", " 2,06",  1.79,  1.97})
Aadd(aRegQA1,{"NB5429", "  40", " 2,07",  1.73,  1.92})
Aadd(aRegQA1,{"NB5429", "  40", " 2,08",  1.68,  1.88})
Aadd(aRegQA1,{"NB5429", "  40", " 2,09",  1.64,  1.83})
Aadd(aRegQA1,{"NB5429", "  40", " 2,10",  1.60,  1.79})
Aadd(aRegQA1,{"NB5429", "  40", " 2,11",  1.55,  1.74})
Aadd(aRegQA1,{"NB5429", "  40", " 2,12",  1.51,  1.70})
Aadd(aRegQA1,{"NB5429", "  40", " 2,13",  1.47,  1.66})
Aadd(aRegQA1,{"NB5429", "  40", " 2,14",  1.43,  1.62})
Aadd(aRegQA1,{"NB5429", "  40", " 2,15",  1.39,  1.58})
Aadd(aRegQA1,{"NB5429", "  40", " 2,16",  1.36,  1.54})
Aadd(aRegQA1,{"NB5429", "  40", " 2,17",  1.32,  1.50})
Aadd(aRegQA1,{"NB5429", "  40", " 2,18",  1.28,  1.46})
Aadd(aRegQA1,{"NB5429", "  40", " 2,19",  1.24,  1.43})
Aadd(aRegQA1,{"NB5429", "  40", " 2,20",  1.21,  1.39})
Aadd(aRegQA1,{"NB5429", "  40", " 2,21",  1.18,  1.36})
Aadd(aRegQA1,{"NB5429", "  40", " 2,22",  1.15,  1.32})
Aadd(aRegQA1,{"NB5429", "  40", " 2,23",  1.11,  1.29})
Aadd(aRegQA1,{"NB5429", "  40", " 2,24",  1.08,  1.25})
Aadd(aRegQA1,{"NB5429", "  40", " 2,25",  1.05,  1.22})
Aadd(aRegQA1,{"NB5429", "  40", " 2,26",  1.02,  1.19})
Aadd(aRegQA1,{"NB5429", "  40", " 2,27",  0.99,  1.16})
Aadd(aRegQA1,{"NB5429", "  40", " 2,28",  0.96,  1.13})
Aadd(aRegQA1,{"NB5429", "  40", " 2,29",  0.94,  1.10})
Aadd(aRegQA1,{"NB5429", "  40", " 2,30",  0.91,  1.07})
Aadd(aRegQA1,{"NB5429", "  40", " 2,31",  0.88,  1.04})
Aadd(aRegQA1,{"NB5429", "  40", " 2,32",  0.86,  1.02})
Aadd(aRegQA1,{"NB5429", "  40", " 2,33",  0.83,  0.99})
Aadd(aRegQA1,{"NB5429", "  40", " 2,34",  0.80,  0.96})
Aadd(aRegQA1,{"NB5429", "  40", " 2,35",  0.78,  0.94})
Aadd(aRegQA1,{"NB5429", "  40", " 2,36",  0.76,  0.91})
Aadd(aRegQA1,{"NB5429", "  40", " 2,37",  0.74,  0.89})
Aadd(aRegQA1,{"NB5429", "  40", " 2,38",  0.71,  0.87})
Aadd(aRegQA1,{"NB5429", "  40", " 2,39",  0.69,  0.84})
Aadd(aRegQA1,{"NB5429", "  40", " 2,40",  0.67,  0.82})
Aadd(aRegQA1,{"NB5429", "  40", " 2,41",  0.65,  0.80})
Aadd(aRegQA1,{"NB5429", "  40", " 2,42",  0.64,  0.78})
Aadd(aRegQA1,{"NB5429", "  40", " 2,43",  0.61,  0.75})
Aadd(aRegQA1,{"NB5429", "  40", " 2,44",  0.60,  0.73})
Aadd(aRegQA1,{"NB5429", "  40", " 2,45",  0.58,  0.71})
Aadd(aRegQA1,{"NB5429", "  40", " 2,46",  0.56,  0.69})
Aadd(aRegQA1,{"NB5429", "  40", " 2,47",  0.54,  0.68})
Aadd(aRegQA1,{"NB5429", "  40", " 2,48",  0.52,  0.66})
Aadd(aRegQA1,{"NB5429", "  40", " 2,49",  0.50,  0.64})
Aadd(aRegQA1,{"NB5429", "  40", " 2,50",  0.48,  0.62})
Aadd(aRegQA1,{"NB5429", "  40", " 2,51",  0.47,  0.60})
Aadd(aRegQA1,{"NB5429", "  40", " 2,52",  0.46,  0.59})
Aadd(aRegQA1,{"NB5429", "  40", " 2,53",  0.44,  0.57})
Aadd(aRegQA1,{"NB5429", "  40", " 2,54",  0.43,  0.55})
Aadd(aRegQA1,{"NB5429", "  40", " 2,55",  0.41,  0.54})
Aadd(aRegQA1,{"NB5429", "  40", " 2,56",  0.40,  0.52})
Aadd(aRegQA1,{"NB5429", "  40", " 2,57",  0.39,  0.51})
Aadd(aRegQA1,{"NB5429", "  40", " 2,58",  0.37,  0.49})
Aadd(aRegQA1,{"NB5429", "  40", " 2,59",  0.36,  0.48})
Aadd(aRegQA1,{"NB5429", "  40", " 2,60",  0.35,  0.47})
Aadd(aRegQA1,{"NB5429", "  40", " 2,61",  0.34,  0.45})
Aadd(aRegQA1,{"NB5429", "  40", " 2,62",  0.33,  0.44})
Aadd(aRegQA1,{"NB5429", "  40", " 2,63",  0.32,  0.43})
Aadd(aRegQA1,{"NB5429", "  40", " 2,64",  0.31,  0.41})
Aadd(aRegQA1,{"NB5429", "  40", " 2,65",  0.30,  0.40})
Aadd(aRegQA1,{"NB5429", "  40", " 2,66",  0.29,  0.39})
Aadd(aRegQA1,{"NB5429", "  40", " 2,67",  0.28,  0.38})
Aadd(aRegQA1,{"NB5429", "  40", " 2,68",  0.27,  0.37})
Aadd(aRegQA1,{"NB5429", "  40", " 2,69",  0.26,  0.36})
Aadd(aRegQA1,{"NB5429", "  40", " 2,70",  0.25,  0.35})
Aadd(aRegQA1,{"NB5429", "  40", " 2,71",  0.24,  0.34})
Aadd(aRegQA1,{"NB5429", "  40", " 2,72",  0.23,  0.33})
Aadd(aRegQA1,{"NB5429", "  40", " 2,73",  0.22,  0.32})
Aadd(aRegQA1,{"NB5429", "  40", " 2,74",  0.21,  0.31})
Aadd(aRegQA1,{"NB5429", "  40", " 2,75",  0.21,  0.30})
Aadd(aRegQA1,{"NB5429", "  40", " 2,76",  0.20,  0.29})
Aadd(aRegQA1,{"NB5429", "  40", " 2,77",  0.19,  0.28})
Aadd(aRegQA1,{"NB5429", "  40", " 2,78",  0.18,  0.27})
Aadd(aRegQA1,{"NB5429", "  40", " 2,79",  0.17,  0.26})
Aadd(aRegQA1,{"NB5429", "  40", " 2,80",  0.16,  0.26})
Aadd(aRegQA1,{"NB5429", "  40", " 2,81",  0.16,  0.25})
Aadd(aRegQA1,{"NB5429", "  40", " 2,82",  0.15,  0.24})
Aadd(aRegQA1,{"NB5429", "  40", " 2,83",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  40", " 2,84",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  40", " 2,85",  0.14,  0.22})
Aadd(aRegQA1,{"NB5429", "  40", " 2,86",  0.14,  0.21})
Aadd(aRegQA1,{"NB5429", "  40", " 2,87",  0.13,  0.21})
Aadd(aRegQA1,{"NB5429", "  40", " 2,88",  0.12,  0.20})
Aadd(aRegQA1,{"NB5429", "  40", " 2,89",  0.12,  0.19})
Aadd(aRegQA1,{"NB5429", "  40", " 2,90",  0.11,  0.19})
Aadd(aRegQA1,{"NB5429", "  40", " 2,91",  0.11,  0.18})
Aadd(aRegQA1,{"NB5429", "  40", " 2,92",  0.11,  0.17})
Aadd(aRegQA1,{"NB5429", "  40", " 2,93",  0.10,  0.17})
Aadd(aRegQA1,{"NB5429", "  40", " 2,94",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  40", " 2,95",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  40", " 2,96",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  40", " 2,97",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  40", " 2,98",  0.09,  0.14})
Aadd(aRegQA1,{"NB5429", "  40", " 2,99",  0.08,  0.14})
Aadd(aRegQA1,{"NB5429", "  40", " 3,00",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  40", " 3,01",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  40", " 3,02",  0.07,  0.13})
Aadd(aRegQA1,{"NB5429", "  40", " 3,03",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  40", " 3,04",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  40", " 3,05",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  40", " 3,06",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  40", " 3,07",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  40", " 3,08",  0.06,  0.10})
Aadd(aRegQA1,{"NB5429", "  40", " 3,09",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  40", " 3,10",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  40", " 3,11",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  40", " 3,12",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  40", " 3,13",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  40", " 3,14",  0.05,  0.08})
Aadd(aRegQA1,{"NB5429", "  40", " 3,15",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  40", " 3,16",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  40", " 3,17",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  40", " 3,18",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  40", " 3,19",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  40", " 3,20",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  40", " 3,21",  0.03,  0.07})
Aadd(aRegQA1,{"NB5429", "  40", " 3,22",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  40", " 3,23",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  40", " 3,24",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  40", " 3,25",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  40", " 3,26",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  40", " 3,27",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  40", " 3,28",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  40", " 3,29",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  40", " 3,30",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  40", " 3,31",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  40", " 3,32",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,33",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,34",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,35",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,36",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,37",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,38",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  40", " 3,39",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,40",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,41",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,44",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,45",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,46",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,47",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,48",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  40", " 3,49",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,50",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,51",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,52",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,53",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  40", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  40", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  50", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", "  50", " 0,20", 42.11, 42.07})
Aadd(aRegQA1,{"NB5429", "  50", " 0,30", 38.27, 38.21})
Aadd(aRegQA1,{"NB5429", "  50", " 0,31", 37.88, 37.83})
Aadd(aRegQA1,{"NB5429", "  50", " 0,32", 37.51, 37.45})
Aadd(aRegQA1,{"NB5429", "  50", " 0,33", 37.13, 37.07})
Aadd(aRegQA1,{"NB5429", "  50", " 0,34", 36.75, 36.69})
Aadd(aRegQA1,{"NB5429", "  50", " 0,35", 36.38, 36.32})
Aadd(aRegQA1,{"NB5429", "  50", " 0,36", 36.01, 35.94})
Aadd(aRegQA1,{"NB5429", "  50", " 0,37", 35.63, 35.57})
Aadd(aRegQA1,{"NB5429", "  50", " 0,38", 35.26, 35.20})
Aadd(aRegQA1,{"NB5429", "  50", " 0,39", 34.89, 34.83})
Aadd(aRegQA1,{"NB5429", "  50", " 0,40", 34.51, 34.46})
Aadd(aRegQA1,{"NB5429", "  50", " 0,41", 34.16, 34.09})
Aadd(aRegQA1,{"NB5429", "  50", " 0,42", 33.79, 33.72})
Aadd(aRegQA1,{"NB5429", "  50", " 0,43", 33.43, 33.36})
Aadd(aRegQA1,{"NB5429", "  50", " 0,44", 33.07, 33.00})
Aadd(aRegQA1,{"NB5429", "  50", " 0,45", 32.71, 32.64})
Aadd(aRegQA1,{"NB5429", "  50", " 0,46", 32.35, 32.28})
Aadd(aRegQA1,{"NB5429", "  50", " 0,47", 31.99, 31.92})
Aadd(aRegQA1,{"NB5429", "  50", " 0,48", 31.64, 31.56})
Aadd(aRegQA1,{"NB5429", "  50", " 0,49", 31.28, 31.21})
Aadd(aRegQA1,{"NB5429", "  50", " 0,50", 30.93, 30.85})
Aadd(aRegQA1,{"NB5429", "  50", " 0,51", 30.58, 30.50})
Aadd(aRegQA1,{"NB5429", "  50", " 0,52", 30.23, 30.15})
Aadd(aRegQA1,{"NB5429", "  50", " 0,53", 29.58, 29.81})
Aadd(aRegQA1,{"NB5429", "  50", " 0,54", 29.53, 29.46})
Aadd(aRegQA1,{"NB5429", "  50", " 0,55", 29.18, 29.12})
Aadd(aRegQA1,{"NB5429", "  50", " 0,56", 28.85, 28.77})
Aadd(aRegQA1,{"NB5429", "  50", " 0,57", 28.51, 28.43})
Aadd(aRegQA1,{"NB5429", "  50", " 0,58", 28.17, 28.10})
Aadd(aRegQA1,{"NB5429", "  50", " 0,59", 27.83, 27.76})
Aadd(aRegQA1,{"NB5429", "  50", " 0,60", 27.50, 27.43})
Aadd(aRegQA1,{"NB5429", "  50", " 0,61", 27.16, 27.09})
Aadd(aRegQA1,{"NB5429", "  50", " 0,62", 26.83, 26.76})
Aadd(aRegQA1,{"NB5429", "  50", " 0,63", 26.50, 26.43})
Aadd(aRegQA1,{"NB5429", "  50", " 0,64", 26.18, 26.11})
Aadd(aRegQA1,{"NB5429", "  50", " 0,65", 25.85, 25.78})
Aadd(aRegQA1,{"NB5429", "  50", " 0,66", 25.53, 25.46})
Aadd(aRegQA1,{"NB5429", "  50", " 0,67", 25.21, 25.14})
Aadd(aRegQA1,{"NB5429", "  50", " 0,68", 24.89, 24.83})
Aadd(aRegQA1,{"NB5429", "  50", " 0,69", 24.57, 24.51})
Aadd(aRegQA1,{"NB5429", "  50", " 0,70", 24.26, 24.20})
Aadd(aRegQA1,{"NB5429", "  50", " 0,71", 23.95, 23.89})
Aadd(aRegQA1,{"NB5429", "  50", " 0,72", 23.64, 23.58})
Aadd(aRegQA1,{"NB5429", "  50", " 0,73", 23.33, 23.27})
Aadd(aRegQA1,{"NB5429", "  50", " 0,74", 23.02, 22.96})
Aadd(aRegQA1,{"NB5429", "  50", " 0,75", 22.72, 22.65})
Aadd(aRegQA1,{"NB5429", "  50", " 0,76", 22.42, 22.36})
Aadd(aRegQA1,{"NB5429", "  50", " 0,77", 22.12, 22.06})
Aadd(aRegQA1,{"NB5429", "  50", " 0,78", 21.83, 22.77})
Aadd(aRegQA1,{"NB5429", "  50", " 0,79", 21.53, 21.48})
Aadd(aRegQA1,{"NB5429", "  50", " 0,80", 22.24, 21.19})
Aadd(aRegQA1,{"NB5429", "  50", " 0,81", 20.95, 20.90})
Aadd(aRegQA1,{"NB5429", "  50", " 0,82", 20.66, 20.61})
Aadd(aRegQA1,{"NB5429", "  50", " 0,83", 20.37, 20.33})
Aadd(aRegQA1,{"NB5429", "  50", " 0,84", 20.09, 20.05})
Aadd(aRegQA1,{"NB5429", "  50", " 0,85", 19.81, 19.77})
Aadd(aRegQA1,{"NB5429", "  50", " 0,86", 19.53, 17.49})
Aadd(aRegQA1,{"NB5429", "  50", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", "  50", " 0,88", 18.97, 18.94})
Aadd(aRegQA1,{"NB5429", "  50", " 0,89", 18.70, 18.67})
Aadd(aRegQA1,{"NB5429", "  50", " 0,90", 18.43, 18.41})
Aadd(aRegQA1,{"NB5429", "  50", " 0,91", 18.16, 18.14})
Aadd(aRegQA1,{"NB5429", "  50", " 0,92", 17.90, 17.88})
Aadd(aRegQA1,{"NB5429", "  50", " 0,93", 17.64, 17.62})
Aadd(aRegQA1,{"NB5429", "  50", " 0,94", 17.38, 17.36})
Aadd(aRegQA1,{"NB5429", "  50", " 0,95", 17.12, 17.11})
Aadd(aRegQA1,{"NB5429", "  50", " 0,96", 16.87, 16.85})
Aadd(aRegQA1,{"NB5429", "  50", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", "  50", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", "  50", " 0,99", 16.12, 16.10})
Aadd(aRegQA1,{"NB5429", "  50", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", "  50", " 1,01", 15.63, 15.62})
Aadd(aRegQA1,{"NB5429", "  50", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", "  50", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  50", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  50", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", "  50", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", "  50", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", "  50", " 1,08", 13.99, 14.01})
Aadd(aRegQA1,{"NB5429", "  50", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", "  50", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", "  50", " 1,11", 13.33, 13.35})
Aadd(aRegQA1,{"NB5429", "  50", " 1,12", 13.11, 13.14})
Aadd(aRegQA1,{"NB5429", "  50", " 1,13", 12.90, 12.92})
Aadd(aRegQA1,{"NB5429", "  50", " 1,14", 12.68, 12.71})
Aadd(aRegQA1,{"NB5429", "  50", " 1,15", 12.47, 12.51})
Aadd(aRegQA1,{"NB5429", "  50", " 1,16", 12.26, 12.30})
Aadd(aRegQA1,{"NB5429", "  50", " 1,17", 12.05, 12.10})
Aadd(aRegQA1,{"NB5429", "  50", " 1,18", 11.85, 11.90})
Aadd(aRegQA1,{"NB5429", "  50", " 1,19", 11.65, 11.70})
Aadd(aRegQA1,{"NB5429", "  50", " 1,20", 11.45, 11.51})
Aadd(aRegQA1,{"NB5429", "  50", " 1,21", 11.26, 11.31})
Aadd(aRegQA1,{"NB5429", "  50", " 1,22", 11.06, 11.12})
Aadd(aRegQA1,{"NB5429", "  50", " 1,23", 10.88, 10.93})
Aadd(aRegQA1,{"NB5429", "  50", " 1,24", 10.69, 10.75})
Aadd(aRegQA1,{"NB5429", "  50", " 1,25", 10.50, 10.56})
Aadd(aRegQA1,{"NB5429", "  50", " 1,26", 10.32, 10.38})
Aadd(aRegQA1,{"NB5429", "  50", " 1,27", 10.13, 10.20})
Aadd(aRegQA1,{"NB5429", "  50", " 1,28",  9.95, 10.03})
Aadd(aRegQA1,{"NB5429", "  50", " 1,29",  9.78,  9.85})
Aadd(aRegQA1,{"NB5429", "  50", " 1,30",  9.60,  9.68})
Aadd(aRegQA1,{"NB5429", "  50", " 1,31",  9.43,  9.51})
Aadd(aRegQA1,{"NB5429", "  50", " 1,32",  9.26,  9.34})
Aadd(aRegQA1,{"NB5429", "  50", " 1,33",  9.09,  9.18})
Aadd(aRegQA1,{"NB5429", "  50", " 1,34",  8.92,  9.01})
Aadd(aRegQA1,{"NB5429", "  50", " 1,35",  8.76,  8.85})
Aadd(aRegQA1,{"NB5429", "  50", " 1,36",  8.60,  8.69})
Aadd(aRegQA1,{"NB5429", "  50", " 1,37",  8.43,  8.53})
Aadd(aRegQA1,{"NB5429", "  50", " 1,38",  8.27,  8.38})
Aadd(aRegQA1,{"NB5429", "  50", " 1,39",  8.12,  8.23})
Aadd(aRegQA1,{"NB5429", "  50", " 1,40",  7.96,  8.08})
Aadd(aRegQA1,{"NB5429", "  50", " 1,41",  7.81,  7.93})
Aadd(aRegQA1,{"NB5429", "  50", " 1,42",  7.66,  7.78})
Aadd(aRegQA1,{"NB5429", "  50", " 1,43",  7.52,  7.64})
Aadd(aRegQA1,{"NB5429", "  50", " 1,44",  7.37,  7.49})
Aadd(aRegQA1,{"NB5429", "  50", " 1,45",  7.23,  7.35})
Aadd(aRegQA1,{"NB5429", "  50", " 1,46",  7.09,  7.21})
Aadd(aRegQA1,{"NB5429", "  50", " 1,47",  6.95,  7.08})
Aadd(aRegQA1,{"NB5429", "  50", " 1,48",  6.81,  6.94})
Aadd(aRegQA1,{"NB5429", "  50", " 1,49",  6.68,  6.81})
Aadd(aRegQA1,{"NB5429", "  50", " 1,50",  6.55,  6.68})
Aadd(aRegQA1,{"NB5429", "  50", " 1,51",  6.41,  6.55})
Aadd(aRegQA1,{"NB5429", "  50", " 1,52",  6.29,  6.43})
Aadd(aRegQA1,{"NB5429", "  50", " 1,53",  6.16,  6.30})
Aadd(aRegQA1,{"NB5429", "  50", " 1,54",  6.04,  6.18})
Aadd(aRegQA1,{"NB5429", "  50", " 1,55",  5.90,  6.06})
Aadd(aRegQA1,{"NB5429", "  50", " 1,56",  5.80,  5.94})
Aadd(aRegQA1,{"NB5429", "  50", " 1,57",  5.67,  5.82})
Aadd(aRegQA1,{"NB5429", "  50", " 1,58",  5.56,  5.71})
Aadd(aRegQA1,{"NB5429", "  50", " 1,59",  5.44,  5.59})
Aadd(aRegQA1,{"NB5429", "  50", " 1,60",  5.33,  5.48})
Aadd(aRegQA1,{"NB5429", "  50", " 1,61",  5.21,  5.37})
Aadd(aRegQA1,{"NB5429", "  50", " 1,62",  5.10,  5.26})
Aadd(aRegQA1,{"NB5429", "  50", " 1,63",  5.00,  5.16})
Aadd(aRegQA1,{"NB5429", "  50", " 1,64",  4.82,  5.05})
Aadd(aRegQA1,{"NB5429", "  50", " 1,65",  4.78,  4.95})
Aadd(aRegQA1,{"NB5429", "  50", " 1,66",  4.68,  4.85})
Aadd(aRegQA1,{"NB5429", "  50", " 1,67",  4.57,  4.75})
Aadd(aRegQA1,{"NB5429", "  50", " 1,68",  4.49,  4.65})
Aadd(aRegQA1,{"NB5429", "  50", " 1,69",  4.39,  4.55})
Aadd(aRegQA1,{"NB5429", "  50", " 1,70",  4.29,  4.46})
Aadd(aRegQA1,{"NB5429", "  50", " 1,71",  4.20,  4.36})
Aadd(aRegQA1,{"NB5429", "  50", " 1,72",  4.11,  4.27})
Aadd(aRegQA1,{"NB5429", "  50", " 1,73",  4.02,  4.18})
Aadd(aRegQA1,{"NB5429", "  50", " 1,74",  3.93,  4.09})
Aadd(aRegQA1,{"NB5429", "  50", " 1,75",  3.84,  4.01})
Aadd(aRegQA1,{"NB5429", "  50", " 1,76",  3.75,  3.98})
Aadd(aRegQA1,{"NB5429", "  50", " 1,77",  3.64,  3.84})
Aadd(aRegQA1,{"NB5429", "  50", " 1,78",  3.58,  3.75})
Aadd(aRegQA1,{"NB5429", "  50", " 1,79",  3.50,  3.67})
Aadd(aRegQA1,{"NB5429", "  50", " 1,80",  3.42,  3.59})
Aadd(aRegQA1,{"NB5429", "  50", " 1,81",  3.34,  3.51})
Aadd(aRegQA1,{"NB5429", "  50", " 1,82",  3.26,  3.44})
Aadd(aRegQA1,{"NB5429", "  50", " 1,83",  3.18,  3.36})
Aadd(aRegQA1,{"NB5429", "  50", " 1,84",  3.10,  3.29})
Aadd(aRegQA1,{"NB5429", "  50", " 1,85",  3.03,  3.22})
Aadd(aRegQA1,{"NB5429", "  50", " 1,86",  2.96,  3.14})
Aadd(aRegQA1,{"NB5429", "  50", " 1,87",  2.89,  3.07})
Aadd(aRegQA1,{"NB5429", "  50", " 1,88",  2.82,  3.01})
Aadd(aRegQA1,{"NB5429", "  50", " 1,89",  2.75,  2.94})
Aadd(aRegQA1,{"NB5429", "  50", " 1,90",  2.69,  2.87})
Aadd(aRegQA1,{"NB5429", "  50", " 1,91",  2.63,  2.81})
Aadd(aRegQA1,{"NB5429", "  50", " 1,92",  2.56,  2.74})
Aadd(aRegQA1,{"NB5429", "  50", " 1,93",  2.50,  2.68})
Aadd(aRegQA1,{"NB5429", "  50", " 1,94",  2.44,  2.62})
Aadd(aRegQA1,{"NB5429", "  50", " 1,95",  2.38,  2.56})
Aadd(aRegQA1,{"NB5429", "  50", " 1,96",  2.32,  2.50})
Aadd(aRegQA1,{"NB5429", "  50", " 1,97",  2.26,  2.44})
Aadd(aRegQA1,{"NB5429", "  50", " 1,98",  2.21,  2.39})
Aadd(aRegQA1,{"NB5429", "  50", " 1,99",  2.15,  2.33})
Aadd(aRegQA1,{"NB5429", "  50", " 2,00",  2.09,  2.27})
Aadd(aRegQA1,{"NB5429", "  50", " 2,01",  2.04,  2.22})
Aadd(aRegQA1,{"NB5429", "  50", " 2,02",  1.99,  2.17})
Aadd(aRegQA1,{"NB5429", "  50", " 2,03",  1.94,  2.12})
Aadd(aRegQA1,{"NB5429", "  50", " 2,04",  1.89,  2.07})
Aadd(aRegQA1,{"NB5429", "  50", " 2,05",  1.84,  2.02})
Aadd(aRegQA1,{"NB5429", "  50", " 2,06",  1.79,  1.97})
Aadd(aRegQA1,{"NB5429", "  50", " 2,07",  1.73,  1.92})
Aadd(aRegQA1,{"NB5429", "  50", " 2,08",  1.68,  1.88})
Aadd(aRegQA1,{"NB5429", "  50", " 2,09",  1.64,  1.83})
Aadd(aRegQA1,{"NB5429", "  50", " 2,10",  1.60,  1.79})
Aadd(aRegQA1,{"NB5429", "  50", " 2,11",  1.55,  1.74})
Aadd(aRegQA1,{"NB5429", "  50", " 2,12",  1.51,  1.70})
Aadd(aRegQA1,{"NB5429", "  50", " 2,13",  1.47,  1.66})
Aadd(aRegQA1,{"NB5429", "  50", " 2,14",  1.43,  1.62})
Aadd(aRegQA1,{"NB5429", "  50", " 2,15",  1.39,  1.58})
Aadd(aRegQA1,{"NB5429", "  50", " 2,16",  1.36,  1.54})
Aadd(aRegQA1,{"NB5429", "  50", " 2,17",  1.32,  1.50})
Aadd(aRegQA1,{"NB5429", "  50", " 2,18",  1.28,  1.46})
Aadd(aRegQA1,{"NB5429", "  50", " 2,19",  1.24,  1.43})
Aadd(aRegQA1,{"NB5429", "  50", " 2,20",  1.21,  1.39})
Aadd(aRegQA1,{"NB5429", "  50", " 2,21",  1.18,  1.36})
Aadd(aRegQA1,{"NB5429", "  50", " 2,22",  1.15,  1.32})
Aadd(aRegQA1,{"NB5429", "  50", " 2,23",  1.11,  1.29})
Aadd(aRegQA1,{"NB5429", "  50", " 2,24",  1.08,  1.25})
Aadd(aRegQA1,{"NB5429", "  50", " 2,25",  1.05,  1.22})
Aadd(aRegQA1,{"NB5429", "  50", " 2,26",  1.02,  1.19})
Aadd(aRegQA1,{"NB5429", "  50", " 2,27",  0.99,  1.16})
Aadd(aRegQA1,{"NB5429", "  50", " 2,28",  0.96,  1.13})
Aadd(aRegQA1,{"NB5429", "  50", " 2,29",  0.94,  1.10})
Aadd(aRegQA1,{"NB5429", "  50", " 2,30",  0.91,  1.07})
Aadd(aRegQA1,{"NB5429", "  50", " 2,31",  0.88,  1.04})
Aadd(aRegQA1,{"NB5429", "  50", " 2,32",  0.86,  1.02})
Aadd(aRegQA1,{"NB5429", "  50", " 2,33",  0.83,  0.99})
Aadd(aRegQA1,{"NB5429", "  50", " 2,34",  0.80,  0.96})
Aadd(aRegQA1,{"NB5429", "  50", " 2,35",  0.78,  0.94})
Aadd(aRegQA1,{"NB5429", "  50", " 2,36",  0.76,  0.91})
Aadd(aRegQA1,{"NB5429", "  50", " 2,37",  0.74,  0.89})
Aadd(aRegQA1,{"NB5429", "  50", " 2,38",  0.71,  0.87})
Aadd(aRegQA1,{"NB5429", "  50", " 2,39",  0.69,  0.84})
Aadd(aRegQA1,{"NB5429", "  50", " 2,40",  0.67,  0.82})
Aadd(aRegQA1,{"NB5429", "  50", " 2,41",  0.65,  0.80})
Aadd(aRegQA1,{"NB5429", "  50", " 2,42",  0.64,  0.78})
Aadd(aRegQA1,{"NB5429", "  50", " 2,43",  0.61,  0.75})
Aadd(aRegQA1,{"NB5429", "  50", " 2,44",  0.60,  0.73})
Aadd(aRegQA1,{"NB5429", "  50", " 2,45",  0.58,  0.71})
Aadd(aRegQA1,{"NB5429", "  50", " 2,46",  0.56,  0.69})
Aadd(aRegQA1,{"NB5429", "  50", " 2,47",  0.54,  0.68})
Aadd(aRegQA1,{"NB5429", "  50", " 2,48",  0.52,  0.66})
Aadd(aRegQA1,{"NB5429", "  50", " 2,49",  0.50,  0.64})
Aadd(aRegQA1,{"NB5429", "  50", " 2,50",  0.48,  0.62})
Aadd(aRegQA1,{"NB5429", "  50", " 2,51",  0.47,  0.60})
Aadd(aRegQA1,{"NB5429", "  50", " 2,52",  0.46,  0.59})
Aadd(aRegQA1,{"NB5429", "  50", " 2,53",  0.44,  0.57})
Aadd(aRegQA1,{"NB5429", "  50", " 2,54",  0.43,  0.55})
Aadd(aRegQA1,{"NB5429", "  50", " 2,55",  0.41,  0.54})
Aadd(aRegQA1,{"NB5429", "  50", " 2,56",  0.40,  0.52})
Aadd(aRegQA1,{"NB5429", "  50", " 2,57",  0.39,  0.51})
Aadd(aRegQA1,{"NB5429", "  50", " 2,58",  0.37,  0.49})
Aadd(aRegQA1,{"NB5429", "  50", " 2,59",  0.36,  0.48})
Aadd(aRegQA1,{"NB5429", "  50", " 2,60",  0.35,  0.47})
Aadd(aRegQA1,{"NB5429", "  50", " 2,61",  0.34,  0.45})
Aadd(aRegQA1,{"NB5429", "  50", " 2,62",  0.33,  0.44})
Aadd(aRegQA1,{"NB5429", "  50", " 2,63",  0.32,  0.43})
Aadd(aRegQA1,{"NB5429", "  50", " 2,64",  0.31,  0.41})
Aadd(aRegQA1,{"NB5429", "  50", " 2,65",  0.30,  0.40})
Aadd(aRegQA1,{"NB5429", "  50", " 2,66",  0.29,  0.39})
Aadd(aRegQA1,{"NB5429", "  50", " 2,67",  0.28,  0.38})
Aadd(aRegQA1,{"NB5429", "  50", " 2,68",  0.27,  0.37})
Aadd(aRegQA1,{"NB5429", "  50", " 2,69",  0.26,  0.36})
Aadd(aRegQA1,{"NB5429", "  50", " 2,70",  0.25,  0.35})
Aadd(aRegQA1,{"NB5429", "  50", " 2,71",  0.24,  0.34})
Aadd(aRegQA1,{"NB5429", "  50", " 2,72",  0.23,  0.33})
Aadd(aRegQA1,{"NB5429", "  50", " 2,73",  0.22,  0.32})
Aadd(aRegQA1,{"NB5429", "  50", " 2,74",  0.21,  0.31})
Aadd(aRegQA1,{"NB5429", "  50", " 2,75",  0.21,  0.30})
Aadd(aRegQA1,{"NB5429", "  50", " 2,76",  0.20,  0.29})
Aadd(aRegQA1,{"NB5429", "  50", " 2,77",  0.19,  0.28})
Aadd(aRegQA1,{"NB5429", "  50", " 2,78",  0.18,  0.27})
Aadd(aRegQA1,{"NB5429", "  50", " 2,79",  0.17,  0.26})
Aadd(aRegQA1,{"NB5429", "  50", " 2,80",  0.16,  0.26})
Aadd(aRegQA1,{"NB5429", "  50", " 2,81",  0.16,  0.25})
Aadd(aRegQA1,{"NB5429", "  50", " 2,82",  0.15,  0.24})
Aadd(aRegQA1,{"NB5429", "  50", " 2,83",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  50", " 2,84",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  50", " 2,85",  0.14,  0.22})
Aadd(aRegQA1,{"NB5429", "  50", " 2,86",  0.14,  0.21})
Aadd(aRegQA1,{"NB5429", "  50", " 2,87",  0.13,  0.21})
Aadd(aRegQA1,{"NB5429", "  50", " 2,88",  0.12,  0.20})
Aadd(aRegQA1,{"NB5429", "  50", " 2,89",  0.12,  0.19})
Aadd(aRegQA1,{"NB5429", "  50", " 2,90",  0.11,  0.19})
Aadd(aRegQA1,{"NB5429", "  50", " 2,91",  0.11,  0.18})
Aadd(aRegQA1,{"NB5429", "  50", " 2,92",  0.11,  0.17})
Aadd(aRegQA1,{"NB5429", "  50", " 2,93",  0.10,  0.17})
Aadd(aRegQA1,{"NB5429", "  50", " 2,94",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  50", " 2,95",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  50", " 2,96",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  50", " 2,97",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  50", " 2,98",  0.09,  0.14})
Aadd(aRegQA1,{"NB5429", "  50", " 2,99",  0.08,  0.14})
Aadd(aRegQA1,{"NB5429", "  50", " 3,00",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  50", " 3,01",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  50", " 3,02",  0.07,  0.13})
Aadd(aRegQA1,{"NB5429", "  50", " 3,03",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  50", " 3,04",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  50", " 3,05",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  50", " 3,06",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  50", " 3,07",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  50", " 3,08",  0.06,  0.10})
Aadd(aRegQA1,{"NB5429", "  50", " 3,09",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  50", " 3,10",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  50", " 3,11",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  50", " 3,12",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  50", " 3,13",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  50", " 3,14",  0.05,  0.08})
Aadd(aRegQA1,{"NB5429", "  50", " 3,15",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  50", " 3,16",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  50", " 3,17",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  50", " 3,18",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  50", " 3,19",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  50", " 3,20",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  50", " 3,21",  0.03,  0.07})
Aadd(aRegQA1,{"NB5429", "  50", " 3,22",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  50", " 3,23",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  50", " 3,24",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  50", " 3,25",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  50", " 3,26",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  50", " 3,27",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  50", " 3,28",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  50", " 3,29",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  50", " 3,30",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  50", " 3,31",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  50", " 3,32",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,33",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,34",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,35",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,36",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,37",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,38",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  50", " 3,39",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,40",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,41",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,44",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,45",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,46",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,47",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,48",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  50", " 3,49",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,50",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,51",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,52",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,53",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  50", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  50", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  60", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", "  60", " 0,20", 42.11, 42.07})
Aadd(aRegQA1,{"NB5429", "  60", " 0,30", 38.27, 38.21})
Aadd(aRegQA1,{"NB5429", "  60", " 0,31", 37.88, 37.83})
Aadd(aRegQA1,{"NB5429", "  60", " 0,32", 37.51, 37.45})
Aadd(aRegQA1,{"NB5429", "  60", " 0,33", 37.13, 37.07})
Aadd(aRegQA1,{"NB5429", "  60", " 0,34", 36.75, 36.69})
Return(aRegQA1)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuEPD_5	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza Tabela para estimacao de porcentagem defeituo≥±±
±±≥			 ≥ sa do Lote 												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuEPD_5()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuEPD_5()
Local aRegQA1 := {}
Aadd(aRegQA1,{"NB5429", "  60", " 0,35", 36.38, 36.32})
Aadd(aRegQA1,{"NB5429", "  60", " 0,36", 36.01, 35.94})
Aadd(aRegQA1,{"NB5429", "  60", " 0,37", 35.63, 35.57})
Aadd(aRegQA1,{"NB5429", "  60", " 0,38", 35.26, 35.20})
Aadd(aRegQA1,{"NB5429", "  60", " 0,39", 34.89, 34.83})
Aadd(aRegQA1,{"NB5429", "  60", " 0,40", 34.51, 34.46})
Aadd(aRegQA1,{"NB5429", "  60", " 0,41", 34.16, 34.09})
Aadd(aRegQA1,{"NB5429", "  60", " 0,42", 33.79, 33.72})
Aadd(aRegQA1,{"NB5429", "  60", " 0,43", 33.43, 33.36})
Aadd(aRegQA1,{"NB5429", "  60", " 0,44", 33.07, 33.00})
Aadd(aRegQA1,{"NB5429", "  60", " 0,45", 32.71, 32.64})
Aadd(aRegQA1,{"NB5429", "  60", " 0,46", 32.35, 32.28})
Aadd(aRegQA1,{"NB5429", "  60", " 0,47", 31.99, 31.92})
Aadd(aRegQA1,{"NB5429", "  60", " 0,48", 31.64, 31.56})
Aadd(aRegQA1,{"NB5429", "  60", " 0,49", 31.28, 31.21})
Aadd(aRegQA1,{"NB5429", "  60", " 0,50", 30.93, 30.85})
Aadd(aRegQA1,{"NB5429", "  60", " 0,51", 30.58, 30.50})
Aadd(aRegQA1,{"NB5429", "  60", " 0,52", 30.23, 30.15})
Aadd(aRegQA1,{"NB5429", "  60", " 0,53", 29.58, 29.81})
Aadd(aRegQA1,{"NB5429", "  60", " 0,54", 29.53, 29.46})
Aadd(aRegQA1,{"NB5429", "  60", " 0,55", 29.18, 29.12})
Aadd(aRegQA1,{"NB5429", "  60", " 0,56", 28.85, 28.77})
Aadd(aRegQA1,{"NB5429", "  60", " 0,57", 28.51, 28.43})
Aadd(aRegQA1,{"NB5429", "  60", " 0,58", 28.17, 28.10})
Aadd(aRegQA1,{"NB5429", "  60", " 0,59", 27.83, 27.76})
Aadd(aRegQA1,{"NB5429", "  60", " 0,60", 27.50, 27.43})
Aadd(aRegQA1,{"NB5429", "  60", " 0,61", 27.16, 27.09})
Aadd(aRegQA1,{"NB5429", "  60", " 0,62", 26.83, 26.76})
Aadd(aRegQA1,{"NB5429", "  60", " 0,63", 26.50, 26.43})
Aadd(aRegQA1,{"NB5429", "  60", " 0,64", 26.18, 26.11})
Aadd(aRegQA1,{"NB5429", "  60", " 0,65", 25.85, 25.78})
Aadd(aRegQA1,{"NB5429", "  60", " 0,66", 25.53, 25.46})
Aadd(aRegQA1,{"NB5429", "  60", " 0,67", 25.21, 25.14})
Aadd(aRegQA1,{"NB5429", "  60", " 0,68", 24.89, 24.83})
Aadd(aRegQA1,{"NB5429", "  60", " 0,69", 24.57, 24.51})
Aadd(aRegQA1,{"NB5429", "  60", " 0,70", 24.26, 24.20})
Aadd(aRegQA1,{"NB5429", "  60", " 0,71", 23.95, 23.89})
Aadd(aRegQA1,{"NB5429", "  60", " 0,72", 23.64, 23.58})
Aadd(aRegQA1,{"NB5429", "  60", " 0,73", 23.33, 23.27})
Aadd(aRegQA1,{"NB5429", "  60", " 0,74", 23.02, 22.96})
Aadd(aRegQA1,{"NB5429", "  60", " 0,75", 22.72, 22.65})
Aadd(aRegQA1,{"NB5429", "  60", " 0,76", 22.42, 22.36})
Aadd(aRegQA1,{"NB5429", "  60", " 0,77", 22.12, 22.06})
Aadd(aRegQA1,{"NB5429", "  60", " 0,78", 21.83, 22.77})
Aadd(aRegQA1,{"NB5429", "  60", " 0,79", 21.53, 21.48})
Aadd(aRegQA1,{"NB5429", "  60", " 0,80", 22.24, 21.19})
Aadd(aRegQA1,{"NB5429", "  60", " 0,81", 20.95, 20.90})
Aadd(aRegQA1,{"NB5429", "  60", " 0,82", 20.66, 20.61})
Aadd(aRegQA1,{"NB5429", "  60", " 0,83", 20.37, 20.33})
Aadd(aRegQA1,{"NB5429", "  60", " 0,84", 20.09, 20.05})
Aadd(aRegQA1,{"NB5429", "  60", " 0,85", 19.81, 19.77})
Aadd(aRegQA1,{"NB5429", "  60", " 0,86", 19.53, 17.49})
Aadd(aRegQA1,{"NB5429", "  60", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", "  60", " 0,88", 18.97, 18.94})
Aadd(aRegQA1,{"NB5429", "  60", " 0,89", 18.70, 18.67})
Aadd(aRegQA1,{"NB5429", "  60", " 0,90", 18.43, 18.41})
Aadd(aRegQA1,{"NB5429", "  60", " 0,91", 18.16, 18.14})
Aadd(aRegQA1,{"NB5429", "  60", " 0,92", 17.90, 17.88})
Aadd(aRegQA1,{"NB5429", "  60", " 0,93", 17.64, 17.62})
Aadd(aRegQA1,{"NB5429", "  60", " 0,94", 17.38, 17.36})
Aadd(aRegQA1,{"NB5429", "  60", " 0,95", 17.12, 17.11})
Aadd(aRegQA1,{"NB5429", "  60", " 0,96", 16.87, 16.85})
Aadd(aRegQA1,{"NB5429", "  60", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", "  60", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", "  60", " 0,99", 16.12, 16.10})
Aadd(aRegQA1,{"NB5429", "  60", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", "  60", " 1,01", 15.63, 15.62})
Aadd(aRegQA1,{"NB5429", "  60", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", "  60", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  60", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  60", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", "  60", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", "  60", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", "  60", " 1,08", 13.99, 14.01})
Aadd(aRegQA1,{"NB5429", "  60", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", "  60", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", "  60", " 1,11", 13.33, 13.35})
Aadd(aRegQA1,{"NB5429", "  60", " 1,12", 13.11, 13.14})
Aadd(aRegQA1,{"NB5429", "  60", " 1,13", 12.90, 12.92})
Aadd(aRegQA1,{"NB5429", "  60", " 1,14", 12.68, 12.71})
Aadd(aRegQA1,{"NB5429", "  60", " 1,15", 12.47, 12.51})
Aadd(aRegQA1,{"NB5429", "  60", " 1,16", 12.26, 12.30})
Aadd(aRegQA1,{"NB5429", "  60", " 1,17", 12.05, 12.10})
Aadd(aRegQA1,{"NB5429", "  60", " 1,18", 11.85, 11.90})
Aadd(aRegQA1,{"NB5429", "  60", " 1,19", 11.65, 11.70})
Aadd(aRegQA1,{"NB5429", "  60", " 1,20", 11.45, 11.51})
Aadd(aRegQA1,{"NB5429", "  60", " 1,21", 11.26, 11.31})
Aadd(aRegQA1,{"NB5429", "  60", " 1,22", 11.06, 11.12})
Aadd(aRegQA1,{"NB5429", "  60", " 1,23", 10.88, 10.93})
Aadd(aRegQA1,{"NB5429", "  60", " 1,24", 10.69, 10.75})
Aadd(aRegQA1,{"NB5429", "  60", " 1,25", 10.50, 10.56})
Aadd(aRegQA1,{"NB5429", "  60", " 1,26", 10.32, 10.38})
Aadd(aRegQA1,{"NB5429", "  60", " 1,27", 10.13, 10.20})
Aadd(aRegQA1,{"NB5429", "  60", " 1,28",  9.95, 10.03})
Aadd(aRegQA1,{"NB5429", "  60", " 1,29",  9.78,  9.85})
Aadd(aRegQA1,{"NB5429", "  60", " 1,30",  9.60,  9.68})
Aadd(aRegQA1,{"NB5429", "  60", " 1,31",  9.43,  9.51})
Aadd(aRegQA1,{"NB5429", "  60", " 1,32",  9.26,  9.34})
Aadd(aRegQA1,{"NB5429", "  60", " 1,33",  9.09,  9.18})
Aadd(aRegQA1,{"NB5429", "  60", " 1,34",  8.92,  9.01})
Aadd(aRegQA1,{"NB5429", "  60", " 1,35",  8.76,  8.85})
Aadd(aRegQA1,{"NB5429", "  60", " 1,36",  8.60,  8.69})
Aadd(aRegQA1,{"NB5429", "  60", " 1,37",  8.43,  8.53})
Aadd(aRegQA1,{"NB5429", "  60", " 1,38",  8.27,  8.38})
Aadd(aRegQA1,{"NB5429", "  60", " 1,39",  8.12,  8.23})
Aadd(aRegQA1,{"NB5429", "  60", " 1,40",  7.96,  8.08})
Aadd(aRegQA1,{"NB5429", "  60", " 1,41",  7.81,  7.93})
Aadd(aRegQA1,{"NB5429", "  60", " 1,42",  7.66,  7.78})
Aadd(aRegQA1,{"NB5429", "  60", " 1,43",  7.52,  7.64})
Aadd(aRegQA1,{"NB5429", "  60", " 1,44",  7.37,  7.49})
Aadd(aRegQA1,{"NB5429", "  60", " 1,45",  7.23,  7.35})
Aadd(aRegQA1,{"NB5429", "  60", " 1,46",  7.09,  7.21})
Aadd(aRegQA1,{"NB5429", "  60", " 1,47",  6.95,  7.08})
Aadd(aRegQA1,{"NB5429", "  60", " 1,48",  6.81,  6.94})
Aadd(aRegQA1,{"NB5429", "  60", " 1,49",  6.68,  6.81})
Aadd(aRegQA1,{"NB5429", "  60", " 1,50",  6.55,  6.68})
Aadd(aRegQA1,{"NB5429", "  60", " 1,51",  6.41,  6.55})
Aadd(aRegQA1,{"NB5429", "  60", " 1,52",  6.29,  6.43})
Aadd(aRegQA1,{"NB5429", "  60", " 1,53",  6.16,  6.30})
Aadd(aRegQA1,{"NB5429", "  60", " 1,54",  6.04,  6.18})
Aadd(aRegQA1,{"NB5429", "  60", " 1,55",  5.90,  6.06})
Aadd(aRegQA1,{"NB5429", "  60", " 1,56",  5.80,  5.94})
Aadd(aRegQA1,{"NB5429", "  60", " 1,57",  5.67,  5.82})
Aadd(aRegQA1,{"NB5429", "  60", " 1,58",  5.56,  5.71})
Aadd(aRegQA1,{"NB5429", "  60", " 1,59",  5.44,  5.59})
Aadd(aRegQA1,{"NB5429", "  60", " 1,60",  5.33,  5.48})
Aadd(aRegQA1,{"NB5429", "  60", " 1,61",  5.21,  5.37})
Aadd(aRegQA1,{"NB5429", "  60", " 1,62",  5.10,  5.26})
Aadd(aRegQA1,{"NB5429", "  60", " 1,63",  5.00,  5.16})
Aadd(aRegQA1,{"NB5429", "  60", " 1,64",  4.82,  5.05})
Aadd(aRegQA1,{"NB5429", "  60", " 1,65",  4.78,  4.95})
Aadd(aRegQA1,{"NB5429", "  60", " 1,66",  4.68,  4.85})
Aadd(aRegQA1,{"NB5429", "  60", " 1,67",  4.57,  4.75})
Aadd(aRegQA1,{"NB5429", "  60", " 1,68",  4.49,  4.65})
Aadd(aRegQA1,{"NB5429", "  60", " 1,69",  4.39,  4.55})
Aadd(aRegQA1,{"NB5429", "  60", " 1,70",  4.29,  4.46})
Aadd(aRegQA1,{"NB5429", "  60", " 1,71",  4.20,  4.36})
Aadd(aRegQA1,{"NB5429", "  60", " 1,72",  4.11,  4.27})
Aadd(aRegQA1,{"NB5429", "  60", " 1,73",  4.02,  4.18})
Aadd(aRegQA1,{"NB5429", "  60", " 1,74",  3.93,  4.09})
Aadd(aRegQA1,{"NB5429", "  60", " 1,75",  3.84,  4.01})
Aadd(aRegQA1,{"NB5429", "  60", " 1,76",  3.75,  3.98})
Aadd(aRegQA1,{"NB5429", "  60", " 1,77",  3.64,  3.84})
Aadd(aRegQA1,{"NB5429", "  60", " 1,78",  3.58,  3.75})
Aadd(aRegQA1,{"NB5429", "  60", " 1,79",  3.50,  3.67})
Aadd(aRegQA1,{"NB5429", "  60", " 1,80",  3.42,  3.59})
Aadd(aRegQA1,{"NB5429", "  60", " 1,81",  3.34,  3.51})
Aadd(aRegQA1,{"NB5429", "  60", " 1,82",  3.26,  3.44})
Aadd(aRegQA1,{"NB5429", "  60", " 1,83",  3.18,  3.36})
Aadd(aRegQA1,{"NB5429", "  60", " 1,84",  3.10,  3.29})
Aadd(aRegQA1,{"NB5429", "  60", " 1,85",  3.03,  3.22})
Aadd(aRegQA1,{"NB5429", "  60", " 1,86",  2.96,  3.14})
Aadd(aRegQA1,{"NB5429", "  60", " 1,87",  2.89,  3.07})
Aadd(aRegQA1,{"NB5429", "  60", " 1,88",  2.82,  3.01})
Aadd(aRegQA1,{"NB5429", "  60", " 1,89",  2.75,  2.94})
Aadd(aRegQA1,{"NB5429", "  60", " 1,90",  2.69,  2.87})
Aadd(aRegQA1,{"NB5429", "  60", " 1,91",  2.63,  2.81})
Aadd(aRegQA1,{"NB5429", "  60", " 1,92",  2.56,  2.74})
Aadd(aRegQA1,{"NB5429", "  60", " 1,93",  2.50,  2.68})
Aadd(aRegQA1,{"NB5429", "  60", " 1,94",  2.44,  2.62})
Aadd(aRegQA1,{"NB5429", "  60", " 1,95",  2.38,  2.56})
Aadd(aRegQA1,{"NB5429", "  60", " 1,96",  2.32,  2.50})
Aadd(aRegQA1,{"NB5429", "  60", " 1,97",  2.26,  2.44})
Aadd(aRegQA1,{"NB5429", "  60", " 1,98",  2.21,  2.39})
Aadd(aRegQA1,{"NB5429", "  60", " 1,99",  2.15,  2.33})
Aadd(aRegQA1,{"NB5429", "  60", " 2,00",  2.09,  2.27})
Aadd(aRegQA1,{"NB5429", "  60", " 2,01",  2.04,  2.22})
Aadd(aRegQA1,{"NB5429", "  60", " 2,02",  1.99,  2.17})
Aadd(aRegQA1,{"NB5429", "  60", " 2,03",  1.94,  2.12})
Aadd(aRegQA1,{"NB5429", "  60", " 2,04",  1.89,  2.07})
Aadd(aRegQA1,{"NB5429", "  60", " 2,05",  1.84,  2.02})
Aadd(aRegQA1,{"NB5429", "  60", " 2,06",  1.79,  1.97})
Aadd(aRegQA1,{"NB5429", "  60", " 2,07",  1.73,  1.92})
Aadd(aRegQA1,{"NB5429", "  60", " 2,08",  1.68,  1.88})
Aadd(aRegQA1,{"NB5429", "  60", " 2,09",  1.64,  1.83})
Aadd(aRegQA1,{"NB5429", "  60", " 2,10",  1.60,  1.79})
Aadd(aRegQA1,{"NB5429", "  60", " 2,11",  1.55,  1.74})
Aadd(aRegQA1,{"NB5429", "  60", " 2,12",  1.51,  1.70})
Aadd(aRegQA1,{"NB5429", "  60", " 2,13",  1.47,  1.66})
Aadd(aRegQA1,{"NB5429", "  60", " 2,14",  1.43,  1.62})
Aadd(aRegQA1,{"NB5429", "  60", " 2,15",  1.39,  1.58})
Aadd(aRegQA1,{"NB5429", "  60", " 2,16",  1.36,  1.54})
Aadd(aRegQA1,{"NB5429", "  60", " 2,17",  1.32,  1.50})
Aadd(aRegQA1,{"NB5429", "  60", " 2,18",  1.28,  1.46})
Aadd(aRegQA1,{"NB5429", "  60", " 2,19",  1.24,  1.43})
Aadd(aRegQA1,{"NB5429", "  60", " 2,20",  1.21,  1.39})
Aadd(aRegQA1,{"NB5429", "  60", " 2,21",  1.18,  1.36})
Aadd(aRegQA1,{"NB5429", "  60", " 2,22",  1.15,  1.32})
Aadd(aRegQA1,{"NB5429", "  60", " 2,23",  1.11,  1.29})
Aadd(aRegQA1,{"NB5429", "  60", " 2,24",  1.08,  1.25})
Aadd(aRegQA1,{"NB5429", "  60", " 2,25",  1.05,  1.22})
Aadd(aRegQA1,{"NB5429", "  60", " 2,26",  1.02,  1.19})
Aadd(aRegQA1,{"NB5429", "  60", " 2,27",  0.99,  1.16})
Aadd(aRegQA1,{"NB5429", "  60", " 2,28",  0.96,  1.13})
Aadd(aRegQA1,{"NB5429", "  60", " 2,29",  0.94,  1.10})
Aadd(aRegQA1,{"NB5429", "  60", " 2,30",  0.91,  1.07})
Aadd(aRegQA1,{"NB5429", "  60", " 2,31",  0.88,  1.04})
Aadd(aRegQA1,{"NB5429", "  60", " 2,32",  0.86,  1.02})
Aadd(aRegQA1,{"NB5429", "  60", " 2,33",  0.83,  0.99})
Aadd(aRegQA1,{"NB5429", "  60", " 2,34",  0.80,  0.96})
Aadd(aRegQA1,{"NB5429", "  60", " 2,35",  0.78,  0.94})
Aadd(aRegQA1,{"NB5429", "  60", " 2,36",  0.76,  0.91})
Aadd(aRegQA1,{"NB5429", "  60", " 2,37",  0.74,  0.89})
Aadd(aRegQA1,{"NB5429", "  60", " 2,38",  0.71,  0.87})
Aadd(aRegQA1,{"NB5429", "  60", " 2,39",  0.69,  0.84})
Aadd(aRegQA1,{"NB5429", "  60", " 2,40",  0.67,  0.82})
Aadd(aRegQA1,{"NB5429", "  60", " 2,41",  0.65,  0.80})
Aadd(aRegQA1,{"NB5429", "  60", " 2,42",  0.64,  0.78})
Aadd(aRegQA1,{"NB5429", "  60", " 2,43",  0.61,  0.75})
Aadd(aRegQA1,{"NB5429", "  60", " 2,44",  0.60,  0.73})
Aadd(aRegQA1,{"NB5429", "  60", " 2,45",  0.58,  0.71})
Aadd(aRegQA1,{"NB5429", "  60", " 2,46",  0.56,  0.69})
Aadd(aRegQA1,{"NB5429", "  60", " 2,47",  0.54,  0.68})
Aadd(aRegQA1,{"NB5429", "  60", " 2,48",  0.52,  0.66})
Aadd(aRegQA1,{"NB5429", "  60", " 2,49",  0.50,  0.64})
Aadd(aRegQA1,{"NB5429", "  60", " 2,50",  0.48,  0.62})
Aadd(aRegQA1,{"NB5429", "  60", " 2,51",  0.47,  0.60})
Aadd(aRegQA1,{"NB5429", "  60", " 2,52",  0.46,  0.59})
Aadd(aRegQA1,{"NB5429", "  60", " 2,53",  0.44,  0.57})
Aadd(aRegQA1,{"NB5429", "  60", " 2,54",  0.43,  0.55})
Aadd(aRegQA1,{"NB5429", "  60", " 2,55",  0.41,  0.54})
Aadd(aRegQA1,{"NB5429", "  60", " 2,56",  0.40,  0.52})
Aadd(aRegQA1,{"NB5429", "  60", " 2,57",  0.39,  0.51})
Aadd(aRegQA1,{"NB5429", "  60", " 2,58",  0.37,  0.49})
Aadd(aRegQA1,{"NB5429", "  60", " 2,59",  0.36,  0.48})
Aadd(aRegQA1,{"NB5429", "  60", " 2,60",  0.35,  0.47})
Aadd(aRegQA1,{"NB5429", "  60", " 2,61",  0.34,  0.45})
Aadd(aRegQA1,{"NB5429", "  60", " 2,62",  0.33,  0.44})
Aadd(aRegQA1,{"NB5429", "  60", " 2,63",  0.32,  0.43})
Aadd(aRegQA1,{"NB5429", "  60", " 2,64",  0.31,  0.41})
Aadd(aRegQA1,{"NB5429", "  60", " 2,65",  0.30,  0.40})
Aadd(aRegQA1,{"NB5429", "  60", " 2,66",  0.29,  0.39})
Aadd(aRegQA1,{"NB5429", "  60", " 2,67",  0.28,  0.38})
Aadd(aRegQA1,{"NB5429", "  60", " 2,68",  0.27,  0.37})
Aadd(aRegQA1,{"NB5429", "  60", " 2,69",  0.26,  0.36})
Aadd(aRegQA1,{"NB5429", "  60", " 2,70",  0.25,  0.35})
Aadd(aRegQA1,{"NB5429", "  60", " 2,71",  0.24,  0.34})
Aadd(aRegQA1,{"NB5429", "  60", " 2,72",  0.23,  0.33})
Aadd(aRegQA1,{"NB5429", "  60", " 2,73",  0.22,  0.32})
Aadd(aRegQA1,{"NB5429", "  60", " 2,74",  0.21,  0.31})
Aadd(aRegQA1,{"NB5429", "  60", " 2,75",  0.21,  0.30})
Aadd(aRegQA1,{"NB5429", "  60", " 2,76",  0.20,  0.29})
Aadd(aRegQA1,{"NB5429", "  60", " 2,77",  0.19,  0.28})
Aadd(aRegQA1,{"NB5429", "  60", " 2,78",  0.18,  0.27})
Aadd(aRegQA1,{"NB5429", "  60", " 2,79",  0.17,  0.26})
Aadd(aRegQA1,{"NB5429", "  60", " 2,80",  0.16,  0.26})
Aadd(aRegQA1,{"NB5429", "  60", " 2,81",  0.16,  0.25})
Aadd(aRegQA1,{"NB5429", "  60", " 2,82",  0.15,  0.24})
Aadd(aRegQA1,{"NB5429", "  60", " 2,83",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  60", " 2,84",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  60", " 2,85",  0.14,  0.22})
Aadd(aRegQA1,{"NB5429", "  60", " 2,86",  0.14,  0.21})
Aadd(aRegQA1,{"NB5429", "  60", " 2,87",  0.13,  0.21})
Aadd(aRegQA1,{"NB5429", "  60", " 2,88",  0.12,  0.20})
Aadd(aRegQA1,{"NB5429", "  60", " 2,89",  0.12,  0.19})
Aadd(aRegQA1,{"NB5429", "  60", " 2,90",  0.11,  0.19})
Aadd(aRegQA1,{"NB5429", "  60", " 2,91",  0.11,  0.18})
Aadd(aRegQA1,{"NB5429", "  60", " 2,92",  0.11,  0.17})
Aadd(aRegQA1,{"NB5429", "  60", " 2,93",  0.10,  0.17})
Aadd(aRegQA1,{"NB5429", "  60", " 2,94",  0.10,  0.16}) 
Aadd(aRegQA1,{"NB5429", "  60", " 2,95",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  60", " 2,96",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  60", " 2,97",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  60", " 2,98",  0.09,  0.14})
Aadd(aRegQA1,{"NB5429", "  60", " 2,99",  0.08,  0.14})
Aadd(aRegQA1,{"NB5429", "  60", " 3,00",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  60", " 3,01",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  60", " 3,02",  0.07,  0.13})
Aadd(aRegQA1,{"NB5429", "  60", " 3,03",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  60", " 3,04",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  60", " 3,05",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  60", " 3,06",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  60", " 3,07",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  60", " 3,08",  0.06,  0.10})
Aadd(aRegQA1,{"NB5429", "  60", " 3,09",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  60", " 3,10",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  60", " 3,11",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  60", " 3,12",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  60", " 3,13",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  60", " 3,14",  0.05,  0.08})
Aadd(aRegQA1,{"NB5429", "  60", " 3,15",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  60", " 3,16",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  60", " 3,17",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  60", " 3,18",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  60", " 3,19",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  60", " 3,20",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  60", " 3,21",  0.03,  0.07})
Aadd(aRegQA1,{"NB5429", "  60", " 3,22",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  60", " 3,23",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  60", " 3,24",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  60", " 3,25",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  60", " 3,26",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  60", " 3,27",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  60", " 3,28",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  60", " 3,29",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  60", " 3,30",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  60", " 3,31",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  60", " 3,32",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,33",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,34",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,35",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,36",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,37",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,38",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  60", " 3,39",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,40",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,41",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,44",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,45",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,46",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,47",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,48",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  60", " 3,49",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,50",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,51",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,52",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,53",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  60", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  60", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  70", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", "  70", " 0,20", 42.11, 42.07})
Aadd(aRegQA1,{"NB5429", "  70", " 0,30", 38.27, 38.21})
Aadd(aRegQA1,{"NB5429", "  70", " 0,31", 37.88, 37.83})
Aadd(aRegQA1,{"NB5429", "  70", " 0,32", 37.51, 37.45})
Aadd(aRegQA1,{"NB5429", "  70", " 0,33", 37.13, 37.07})
Aadd(aRegQA1,{"NB5429", "  70", " 0,34", 36.75, 36.69})
Aadd(aRegQA1,{"NB5429", "  70", " 0,35", 36.38, 36.32})
Aadd(aRegQA1,{"NB5429", "  70", " 0,36", 36.01, 35.94})
Aadd(aRegQA1,{"NB5429", "  70", " 0,37", 35.63, 35.57})
Aadd(aRegQA1,{"NB5429", "  70", " 0,38", 35.26, 35.20})
Aadd(aRegQA1,{"NB5429", "  70", " 0,39", 34.89, 34.83})
Aadd(aRegQA1,{"NB5429", "  70", " 0,40", 34.51, 34.46})
Aadd(aRegQA1,{"NB5429", "  70", " 0,41", 34.16, 34.09})
Aadd(aRegQA1,{"NB5429", "  70", " 0,42", 33.79, 33.72})
Aadd(aRegQA1,{"NB5429", "  70", " 0,43", 33.43, 33.36})
Aadd(aRegQA1,{"NB5429", "  70", " 0,44", 33.07, 33.00})
Aadd(aRegQA1,{"NB5429", "  70", " 0,45", 32.71, 32.64})
Aadd(aRegQA1,{"NB5429", "  70", " 0,46", 32.35, 32.28})
Aadd(aRegQA1,{"NB5429", "  70", " 0,47", 31.99, 31.92})
Aadd(aRegQA1,{"NB5429", "  70", " 0,48", 31.64, 31.56})
Aadd(aRegQA1,{"NB5429", "  70", " 0,49", 31.28, 31.21})
Aadd(aRegQA1,{"NB5429", "  70", " 0,50", 30.93, 30.85})
Aadd(aRegQA1,{"NB5429", "  70", " 0,51", 30.58, 30.50})
Aadd(aRegQA1,{"NB5429", "  70", " 0,52", 30.23, 30.15})
Aadd(aRegQA1,{"NB5429", "  70", " 0,53", 29.58, 29.81})
Aadd(aRegQA1,{"NB5429", "  70", " 0,54", 29.53, 29.46})
Aadd(aRegQA1,{"NB5429", "  70", " 0,55", 29.18, 29.12})
Aadd(aRegQA1,{"NB5429", "  70", " 0,56", 28.85, 28.77})
Aadd(aRegQA1,{"NB5429", "  70", " 0,57", 28.51, 28.43})
Aadd(aRegQA1,{"NB5429", "  70", " 0,58", 28.17, 28.10})
Aadd(aRegQA1,{"NB5429", "  70", " 0,59", 27.83, 27.76})
Aadd(aRegQA1,{"NB5429", "  70", " 0,60", 27.50, 27.43})
Aadd(aRegQA1,{"NB5429", "  70", " 0,61", 27.16, 27.09})
Aadd(aRegQA1,{"NB5429", "  70", " 0,62", 26.83, 26.76})
Aadd(aRegQA1,{"NB5429", "  70", " 0,63", 26.50, 26.43})
Aadd(aRegQA1,{"NB5429", "  70", " 0,64", 26.18, 26.11})
Aadd(aRegQA1,{"NB5429", "  70", " 0,65", 25.85, 25.78})
Aadd(aRegQA1,{"NB5429", "  70", " 0,66", 25.53, 25.46})
Aadd(aRegQA1,{"NB5429", "  70", " 0,67", 25.21, 25.14})
Aadd(aRegQA1,{"NB5429", "  70", " 0,68", 24.89, 24.83})
Aadd(aRegQA1,{"NB5429", "  70", " 0,69", 24.57, 24.51})
Aadd(aRegQA1,{"NB5429", "  70", " 0,70", 24.26, 24.20})
Aadd(aRegQA1,{"NB5429", "  70", " 0,71", 23.95, 23.89})
Aadd(aRegQA1,{"NB5429", "  70", " 0,72", 23.64, 23.58})
Aadd(aRegQA1,{"NB5429", "  70", " 0,73", 23.33, 23.27})
Aadd(aRegQA1,{"NB5429", "  70", " 0,74", 23.02, 22.96})
Aadd(aRegQA1,{"NB5429", "  70", " 0,75", 22.72, 22.65})
Aadd(aRegQA1,{"NB5429", "  70", " 0,76", 22.42, 22.36})
Aadd(aRegQA1,{"NB5429", "  70", " 0,77", 22.12, 22.06})
Aadd(aRegQA1,{"NB5429", "  70", " 0,78", 21.83, 22.77})
Aadd(aRegQA1,{"NB5429", "  70", " 0,79", 21.53, 21.48})
Aadd(aRegQA1,{"NB5429", "  70", " 0,80", 22.24, 21.19})
Aadd(aRegQA1,{"NB5429", "  70", " 0,81", 20.95, 20.90})
Aadd(aRegQA1,{"NB5429", "  70", " 0,82", 20.66, 20.61})
Aadd(aRegQA1,{"NB5429", "  70", " 0,83", 20.37, 20.33})
Aadd(aRegQA1,{"NB5429", "  70", " 0,84", 20.09, 20.05})
Aadd(aRegQA1,{"NB5429", "  70", " 0,85", 19.81, 19.77})
Aadd(aRegQA1,{"NB5429", "  70", " 0,86", 19.53, 17.49})
Aadd(aRegQA1,{"NB5429", "  70", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", "  70", " 0,88", 18.97, 18.94})
Aadd(aRegQA1,{"NB5429", "  70", " 0,89", 18.70, 18.67})
Aadd(aRegQA1,{"NB5429", "  70", " 0,90", 18.43, 18.41})
Aadd(aRegQA1,{"NB5429", "  70", " 0,91", 18.16, 18.14})
Aadd(aRegQA1,{"NB5429", "  70", " 0,92", 17.90, 17.88})
Aadd(aRegQA1,{"NB5429", "  70", " 0,93", 17.64, 17.62})
Aadd(aRegQA1,{"NB5429", "  70", " 0,94", 17.38, 17.36})
Aadd(aRegQA1,{"NB5429", "  70", " 0,95", 17.12, 17.11})
Aadd(aRegQA1,{"NB5429", "  70", " 0,96", 16.87, 16.85})
Aadd(aRegQA1,{"NB5429", "  70", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", "  70", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", "  70", " 0,99", 16.12, 16.10})
Aadd(aRegQA1,{"NB5429", "  70", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", "  70", " 1,01", 15.63, 15.62})
Aadd(aRegQA1,{"NB5429", "  70", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", "  70", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  70", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  70", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", "  70", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", "  70", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", "  70", " 1,08", 13.99, 14.01})
Aadd(aRegQA1,{"NB5429", "  70", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", "  70", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", "  70", " 1,11", 13.33, 13.35})
Aadd(aRegQA1,{"NB5429", "  70", " 1,12", 13.11, 13.14})
Aadd(aRegQA1,{"NB5429", "  70", " 1,13", 12.90, 12.92})
Aadd(aRegQA1,{"NB5429", "  70", " 1,14", 12.68, 12.71})
Aadd(aRegQA1,{"NB5429", "  70", " 1,15", 12.47, 12.51})
Aadd(aRegQA1,{"NB5429", "  70", " 1,16", 12.26, 12.30})
Aadd(aRegQA1,{"NB5429", "  70", " 1,17", 12.05, 12.10})
Aadd(aRegQA1,{"NB5429", "  70", " 1,18", 11.85, 11.90})
Aadd(aRegQA1,{"NB5429", "  70", " 1,19", 11.65, 11.70})
Aadd(aRegQA1,{"NB5429", "  70", " 1,20", 11.45, 11.51})
Aadd(aRegQA1,{"NB5429", "  70", " 1,21", 11.26, 11.31})
Aadd(aRegQA1,{"NB5429", "  70", " 1,22", 11.06, 11.12})
Aadd(aRegQA1,{"NB5429", "  70", " 1,23", 10.88, 10.93})
Aadd(aRegQA1,{"NB5429", "  70", " 1,24", 10.69, 10.75})
Aadd(aRegQA1,{"NB5429", "  70", " 1,25", 10.50, 10.56})
Aadd(aRegQA1,{"NB5429", "  70", " 1,26", 10.32, 10.38})
Aadd(aRegQA1,{"NB5429", "  70", " 1,27", 10.13, 10.20})
Aadd(aRegQA1,{"NB5429", "  70", " 1,28",  9.95, 10.03})
Aadd(aRegQA1,{"NB5429", "  70", " 1,29",  9.78,  9.85})
Aadd(aRegQA1,{"NB5429", "  70", " 1,30",  9.60,  9.68})
Aadd(aRegQA1,{"NB5429", "  70", " 1,31",  9.43,  9.51})
Aadd(aRegQA1,{"NB5429", "  70", " 1,32",  9.26,  9.34})
Aadd(aRegQA1,{"NB5429", "  70", " 1,33",  9.09,  9.18})
Aadd(aRegQA1,{"NB5429", "  70", " 1,34",  8.92,  9.01})
Aadd(aRegQA1,{"NB5429", "  70", " 1,35",  8.76,  8.85})
Aadd(aRegQA1,{"NB5429", "  70", " 1,36",  8.60,  8.69})
Aadd(aRegQA1,{"NB5429", "  70", " 1,37",  8.43,  8.53})
Aadd(aRegQA1,{"NB5429", "  70", " 1,38",  8.27,  8.38})
Aadd(aRegQA1,{"NB5429", "  70", " 1,39",  8.12,  8.23})
Aadd(aRegQA1,{"NB5429", "  70", " 1,40",  7.96,  8.08})
Aadd(aRegQA1,{"NB5429", "  70", " 1,41",  7.81,  7.93})
Aadd(aRegQA1,{"NB5429", "  70", " 1,42",  7.66,  7.78})
Aadd(aRegQA1,{"NB5429", "  70", " 1,43",  7.52,  7.64})
Aadd(aRegQA1,{"NB5429", "  70", " 1,44",  7.37,  7.49})
Aadd(aRegQA1,{"NB5429", "  70", " 1,45",  7.23,  7.35})
Aadd(aRegQA1,{"NB5429", "  70", " 1,46",  7.09,  7.21})
Aadd(aRegQA1,{"NB5429", "  70", " 1,47",  6.95,  7.08})
Aadd(aRegQA1,{"NB5429", "  70", " 1,48",  6.81,  6.94})
Aadd(aRegQA1,{"NB5429", "  70", " 1,49",  6.68,  6.81})
Aadd(aRegQA1,{"NB5429", "  70", " 1,50",  6.55,  6.68})
Aadd(aRegQA1,{"NB5429", "  70", " 1,51",  6.41,  6.55})
Aadd(aRegQA1,{"NB5429", "  70", " 1,52",  6.29,  6.43})
Aadd(aRegQA1,{"NB5429", "  70", " 1,53",  6.16,  6.30})
Aadd(aRegQA1,{"NB5429", "  70", " 1,54",  6.04,  6.18})
Aadd(aRegQA1,{"NB5429", "  70", " 1,55",  5.90,  6.06})
Aadd(aRegQA1,{"NB5429", "  70", " 1,56",  5.80,  5.94})
Aadd(aRegQA1,{"NB5429", "  70", " 1,57",  5.67,  5.82})
Aadd(aRegQA1,{"NB5429", "  70", " 1,58",  5.56,  5.71})
Aadd(aRegQA1,{"NB5429", "  70", " 1,59",  5.44,  5.59})
Aadd(aRegQA1,{"NB5429", "  70", " 1,60",  5.33,  5.48})
Aadd(aRegQA1,{"NB5429", "  70", " 1,61",  5.21,  5.37})
Aadd(aRegQA1,{"NB5429", "  70", " 1,62",  5.10,  5.26})
Aadd(aRegQA1,{"NB5429", "  70", " 1,63",  5.00,  5.16})
Aadd(aRegQA1,{"NB5429", "  70", " 1,64",  4.82,  5.05})
Aadd(aRegQA1,{"NB5429", "  70", " 1,65",  4.78,  4.95})
Aadd(aRegQA1,{"NB5429", "  70", " 1,66",  4.68,  4.85})
Aadd(aRegQA1,{"NB5429", "  70", " 1,67",  4.57,  4.75})
Aadd(aRegQA1,{"NB5429", "  70", " 1,68",  4.49,  4.65})
Aadd(aRegQA1,{"NB5429", "  70", " 1,69",  4.39,  4.55})
Aadd(aRegQA1,{"NB5429", "  70", " 1,70",  4.29,  4.46})
Aadd(aRegQA1,{"NB5429", "  70", " 1,71",  4.20,  4.36})
Aadd(aRegQA1,{"NB5429", "  70", " 1,72",  4.11,  4.27})
Aadd(aRegQA1,{"NB5429", "  70", " 1,73",  4.02,  4.18})
Aadd(aRegQA1,{"NB5429", "  70", " 1,74",  3.93,  4.09})
Aadd(aRegQA1,{"NB5429", "  70", " 1,75",  3.84,  4.01})
Aadd(aRegQA1,{"NB5429", "  70", " 1,76",  3.75,  3.98})
Aadd(aRegQA1,{"NB5429", "  70", " 1,77",  3.64,  3.84})
Aadd(aRegQA1,{"NB5429", "  70", " 1,78",  3.58,  3.75})
Aadd(aRegQA1,{"NB5429", "  70", " 1,79",  3.50,  3.67})
Aadd(aRegQA1,{"NB5429", "  70", " 1,80",  3.42,  3.59})
Aadd(aRegQA1,{"NB5429", "  70", " 1,81",  3.34,  3.51})
Aadd(aRegQA1,{"NB5429", "  70", " 1,82",  3.26,  3.44})
Aadd(aRegQA1,{"NB5429", "  70", " 1,83",  3.18,  3.36})
Aadd(aRegQA1,{"NB5429", "  70", " 1,84",  3.10,  3.29})
Aadd(aRegQA1,{"NB5429", "  70", " 1,85",  3.03,  3.22})
Aadd(aRegQA1,{"NB5429", "  70", " 1,86",  2.96,  3.14})
Aadd(aRegQA1,{"NB5429", "  70", " 1,87",  2.89,  3.07})
Aadd(aRegQA1,{"NB5429", "  70", " 1,88",  2.82,  3.01})
Aadd(aRegQA1,{"NB5429", "  70", " 1,89",  2.75,  2.94})
Aadd(aRegQA1,{"NB5429", "  70", " 1,90",  2.69,  2.87})
Aadd(aRegQA1,{"NB5429", "  70", " 1,91",  2.63,  2.81})
Aadd(aRegQA1,{"NB5429", "  70", " 1,92",  2.56,  2.74})
Aadd(aRegQA1,{"NB5429", "  70", " 1,93",  2.50,  2.68})
Aadd(aRegQA1,{"NB5429", "  70", " 1,94",  2.44,  2.62})
Aadd(aRegQA1,{"NB5429", "  70", " 1,95",  2.38,  2.56})
Aadd(aRegQA1,{"NB5429", "  70", " 1,96",  2.32,  2.50})
Aadd(aRegQA1,{"NB5429", "  70", " 1,97",  2.26,  2.44})
Aadd(aRegQA1,{"NB5429", "  70", " 1,98",  2.21,  2.39})
Aadd(aRegQA1,{"NB5429", "  70", " 1,99",  2.15,  2.33})
Aadd(aRegQA1,{"NB5429", "  70", " 2,00",  2.09,  2.27})
Aadd(aRegQA1,{"NB5429", "  70", " 2,01",  2.04,  2.22})
Aadd(aRegQA1,{"NB5429", "  70", " 2,02",  1.99,  2.17})
Aadd(aRegQA1,{"NB5429", "  70", " 2,03",  1.94,  2.12})
Aadd(aRegQA1,{"NB5429", "  70", " 2,04",  1.89,  2.07})
Aadd(aRegQA1,{"NB5429", "  70", " 2,05",  1.84,  2.02})
Aadd(aRegQA1,{"NB5429", "  70", " 2,06",  1.79,  1.97})
Aadd(aRegQA1,{"NB5429", "  70", " 2,07",  1.73,  1.92})
Aadd(aRegQA1,{"NB5429", "  70", " 2,08",  1.68,  1.88})
Aadd(aRegQA1,{"NB5429", "  70", " 2,09",  1.64,  1.83})
Aadd(aRegQA1,{"NB5429", "  70", " 2,10",  1.60,  1.79})
Aadd(aRegQA1,{"NB5429", "  70", " 2,11",  1.55,  1.74})
Aadd(aRegQA1,{"NB5429", "  70", " 2,12",  1.51,  1.70})
Aadd(aRegQA1,{"NB5429", "  70", " 2,13",  1.47,  1.66})
Aadd(aRegQA1,{"NB5429", "  70", " 2,14",  1.43,  1.62})
Aadd(aRegQA1,{"NB5429", "  70", " 2,15",  1.39,  1.58})
Aadd(aRegQA1,{"NB5429", "  70", " 2,16",  1.36,  1.54})
Aadd(aRegQA1,{"NB5429", "  70", " 2,17",  1.32,  1.50})
Aadd(aRegQA1,{"NB5429", "  70", " 2,18",  1.28,  1.46})
Aadd(aRegQA1,{"NB5429", "  70", " 2,19",  1.24,  1.43})
Aadd(aRegQA1,{"NB5429", "  70", " 2,20",  1.21,  1.39})
Aadd(aRegQA1,{"NB5429", "  70", " 2,21",  1.18,  1.36})
Aadd(aRegQA1,{"NB5429", "  70", " 2,22",  1.15,  1.32})
Aadd(aRegQA1,{"NB5429", "  70", " 2,23",  1.11,  1.29})
Aadd(aRegQA1,{"NB5429", "  70", " 2,24",  1.08,  1.25})
Aadd(aRegQA1,{"NB5429", "  70", " 2,25",  1.05,  1.22})
Aadd(aRegQA1,{"NB5429", "  70", " 2,26",  1.02,  1.19})
Aadd(aRegQA1,{"NB5429", "  70", " 2,27",  0.99,  1.16})
Aadd(aRegQA1,{"NB5429", "  70", " 2,28",  0.96,  1.13})
Aadd(aRegQA1,{"NB5429", "  70", " 2,29",  0.94,  1.10})
Aadd(aRegQA1,{"NB5429", "  70", " 2,30",  0.91,  1.07})
Aadd(aRegQA1,{"NB5429", "  70", " 2,31",  0.88,  1.04})
Aadd(aRegQA1,{"NB5429", "  70", " 2,32",  0.86,  1.02})
Aadd(aRegQA1,{"NB5429", "  70", " 2,33",  0.83,  0.99})
Aadd(aRegQA1,{"NB5429", "  70", " 2,34",  0.80,  0.96})
Aadd(aRegQA1,{"NB5429", "  70", " 2,35",  0.78,  0.94})
Aadd(aRegQA1,{"NB5429", "  70", " 2,36",  0.76,  0.91})
Aadd(aRegQA1,{"NB5429", "  70", " 2,37",  0.74,  0.89})
Aadd(aRegQA1,{"NB5429", "  70", " 2,38",  0.71,  0.87})
Aadd(aRegQA1,{"NB5429", "  70", " 2,39",  0.69,  0.84})
Aadd(aRegQA1,{"NB5429", "  70", " 2,40",  0.67,  0.82})
Aadd(aRegQA1,{"NB5429", "  70", " 2,41",  0.65,  0.80})
Aadd(aRegQA1,{"NB5429", "  70", " 2,42",  0.64,  0.78})
Aadd(aRegQA1,{"NB5429", "  70", " 2,43",  0.61,  0.75})
Aadd(aRegQA1,{"NB5429", "  70", " 2,44",  0.60,  0.73})
Aadd(aRegQA1,{"NB5429", "  70", " 2,45",  0.58,  0.71})
Aadd(aRegQA1,{"NB5429", "  70", " 2,46",  0.56,  0.69})
Aadd(aRegQA1,{"NB5429", "  70", " 2,47",  0.54,  0.68})
Aadd(aRegQA1,{"NB5429", "  70", " 2,48",  0.52,  0.66})
Aadd(aRegQA1,{"NB5429", "  70", " 2,49",  0.50,  0.64})
Aadd(aRegQA1,{"NB5429", "  70", " 2,50",  0.48,  0.62})
Aadd(aRegQA1,{"NB5429", "  70", " 2,51",  0.47,  0.60})
Aadd(aRegQA1,{"NB5429", "  70", " 2,52",  0.46,  0.59})
Aadd(aRegQA1,{"NB5429", "  70", " 2,53",  0.44,  0.57})
Aadd(aRegQA1,{"NB5429", "  70", " 2,54",  0.43,  0.55})
Aadd(aRegQA1,{"NB5429", "  70", " 2,55",  0.41,  0.54})
Aadd(aRegQA1,{"NB5429", "  70", " 2,56",  0.40,  0.52})
Aadd(aRegQA1,{"NB5429", "  70", " 2,57",  0.39,  0.51})
Aadd(aRegQA1,{"NB5429", "  70", " 2,58",  0.37,  0.49})
Aadd(aRegQA1,{"NB5429", "  70", " 2,59",  0.36,  0.48})
Aadd(aRegQA1,{"NB5429", "  70", " 2,60",  0.35,  0.47})
Aadd(aRegQA1,{"NB5429", "  70", " 2,61",  0.34,  0.45})
Aadd(aRegQA1,{"NB5429", "  70", " 2,62",  0.33,  0.44})
Aadd(aRegQA1,{"NB5429", "  70", " 2,63",  0.32,  0.43})
Aadd(aRegQA1,{"NB5429", "  70", " 2,64",  0.31,  0.41})
Aadd(aRegQA1,{"NB5429", "  70", " 2,65",  0.30,  0.40})
Aadd(aRegQA1,{"NB5429", "  70", " 2,66",  0.29,  0.39})
Aadd(aRegQA1,{"NB5429", "  70", " 2,67",  0.28,  0.38})
Aadd(aRegQA1,{"NB5429", "  70", " 2,68",  0.27,  0.37})
Aadd(aRegQA1,{"NB5429", "  70", " 2,69",  0.26,  0.36})
Aadd(aRegQA1,{"NB5429", "  70", " 2,70",  0.25,  0.35})
Aadd(aRegQA1,{"NB5429", "  70", " 2,71",  0.24,  0.34})
Aadd(aRegQA1,{"NB5429", "  70", " 2,72",  0.23,  0.33})
Aadd(aRegQA1,{"NB5429", "  70", " 2,73",  0.22,  0.32})
Aadd(aRegQA1,{"NB5429", "  70", " 2,74",  0.21,  0.31})
Aadd(aRegQA1,{"NB5429", "  70", " 2,75",  0.21,  0.30})
Aadd(aRegQA1,{"NB5429", "  70", " 2,76",  0.20,  0.29})
Aadd(aRegQA1,{"NB5429", "  70", " 2,77",  0.19,  0.28})
Aadd(aRegQA1,{"NB5429", "  70", " 2,78",  0.18,  0.27})
Aadd(aRegQA1,{"NB5429", "  70", " 2,79",  0.17,  0.26})
Aadd(aRegQA1,{"NB5429", "  70", " 2,80",  0.16,  0.26})
Aadd(aRegQA1,{"NB5429", "  70", " 2,81",  0.16,  0.25})
Aadd(aRegQA1,{"NB5429", "  70", " 2,82",  0.15,  0.24})
Aadd(aRegQA1,{"NB5429", "  70", " 2,83",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  70", " 2,84",  0.15,  0.23})
Aadd(aRegQA1,{"NB5429", "  70", " 2,85",  0.14,  0.22})
Aadd(aRegQA1,{"NB5429", "  70", " 2,86",  0.14,  0.21})
Aadd(aRegQA1,{"NB5429", "  70", " 2,87",  0.13,  0.21})
Aadd(aRegQA1,{"NB5429", "  70", " 2,88",  0.12,  0.20})
Aadd(aRegQA1,{"NB5429", "  70", " 2,89",  0.12,  0.19})
Aadd(aRegQA1,{"NB5429", "  70", " 2,90",  0.11,  0.19})
Aadd(aRegQA1,{"NB5429", "  70", " 2,91",  0.11,  0.18})
Aadd(aRegQA1,{"NB5429", "  70", " 2,92",  0.11,  0.17})
Aadd(aRegQA1,{"NB5429", "  70", " 2,93",  0.10,  0.17})
Aadd(aRegQA1,{"NB5429", "  70", " 2,94",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  70", " 2,95",  0.10,  0.16})
Aadd(aRegQA1,{"NB5429", "  70", " 2,96",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  70", " 2,97",  0.09,  0.15})
Aadd(aRegQA1,{"NB5429", "  70", " 2,98",  0.09,  0.14})
Aadd(aRegQA1,{"NB5429", "  70", " 2,99",  0.08,  0.14})
Aadd(aRegQA1,{"NB5429", "  70", " 3,00",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  70", " 3,01",  0.08,  0.13})
Aadd(aRegQA1,{"NB5429", "  70", " 3,02",  0.07,  0.13})
Aadd(aRegQA1,{"NB5429", "  70", " 3,03",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  70", " 3,04",  0.07,  0.12})
Aadd(aRegQA1,{"NB5429", "  70", " 3,05",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  70", " 3,06",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  70", " 3,07",  0.06,  0.11})
Aadd(aRegQA1,{"NB5429", "  70", " 3,08",  0.06,  0.10})
Aadd(aRegQA1,{"NB5429", "  70", " 3,09",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  70", " 3,10",  0.05,  0.10})
Aadd(aRegQA1,{"NB5429", "  70", " 3,11",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  70", " 3,12",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  70", " 3,13",  0.05,  0.09})
Aadd(aRegQA1,{"NB5429", "  70", " 3,14",  0.05,  0.08})
Aadd(aRegQA1,{"NB5429", "  70", " 3,15",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  70", " 3,16",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  70", " 3,17",  0.04,  0.08})
Aadd(aRegQA1,{"NB5429", "  70", " 3,18",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  70", " 3,19",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  70", " 3,20",  0.04,  0.07})
Aadd(aRegQA1,{"NB5429", "  70", " 3,21",  0.03,  0.07})
Aadd(aRegQA1,{"NB5429", "  70", " 3,22",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  70", " 3,23",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  70", " 3,24",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  70", " 3,25",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  70", " 3,26",  0.03,  0.06})
Aadd(aRegQA1,{"NB5429", "  70", " 3,27",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  70", " 3,28",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  70", " 3,29",  0.03,  0.05})
Aadd(aRegQA1,{"NB5429", "  70", " 3,30",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  70", " 3,31",  0.02,  0.05})
Aadd(aRegQA1,{"NB5429", "  70", " 3,32",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,33",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,34",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,35",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,36",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,37",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,38",  0.02,  0.04})
Aadd(aRegQA1,{"NB5429", "  70", " 3,39",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,40",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,41",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,44",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,45",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,46",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,47",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,48",  0.01,  0.03})
Aadd(aRegQA1,{"NB5429", "  70", " 3,49",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,50",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,51",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,52",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,53",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  70", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,64",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,65",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,66",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,67",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,68",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,69",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,70",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,71",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,72",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,73",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,74",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,75",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,76",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,77",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,78",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,79",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,80",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,81",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,82",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,83",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,84",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  70", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", "  95", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", "  95", " 0,20", 42.09, 42.07})
Aadd(aRegQA1,{"NB5429", "  95", " 0,30", 38.23, 38.21})
Aadd(aRegQA1,{"NB5429", "  95", " 0,31", 37.85, 37.83})
Aadd(aRegQA1,{"NB5429", "  95", " 0,32", 37.47, 37.45})
Aadd(aRegQA1,{"NB5429", "  95", " 0,33", 37.10, 37.07})
Aadd(aRegQA1,{"NB5429", "  95", " 0,34", 36.72, 36.69})
Aadd(aRegQA1,{"NB5429", "  95", " 0,35", 36.34, 36.32})
Aadd(aRegQA1,{"NB5429", "  95", " 0,36",  0.00, 35.94})
Aadd(aRegQA1,{"NB5429", "  95", " 0,37", 35.60, 35.57})
Aadd(aRegQA1,{"NB5429", "  95", " 0,38", 35.23, 35.20})
Aadd(aRegQA1,{"NB5429", "  95", " 0,39", 34.86, 34.83})
Aadd(aRegQA1,{"NB5429", "  95", " 0,40", 34.49, 34.46})
Aadd(aRegQA1,{"NB5429", "  95", " 0,41", 34.12, 34.09})
Aadd(aRegQA1,{"NB5429", "  95", " 0,42", 33.75, 33.72})
Aadd(aRegQA1,{"NB5429", "  95", " 0,43", 33.39, 33.36})
Aadd(aRegQA1,{"NB5429", "  95", " 0,44", 33.03, 33.00})
Aadd(aRegQA1,{"NB5429", "  95", " 0,45", 32.67, 32.64})
Aadd(aRegQA1,{"NB5429", "  95", " 0,46", 32.31, 32.28})
Aadd(aRegQA1,{"NB5429", "  95", " 0,47", 31.95, 31.92})
Aadd(aRegQA1,{"NB5429", "  95", " 0,48", 31.59, 31.56})
Aadd(aRegQA1,{"NB5429", "  95", " 0,49", 31.24, 31.21})
Aadd(aRegQA1,{"NB5429", "  95", " 0,50", 30.88, 30.85})
Aadd(aRegQA1,{"NB5429", "  95", " 0,51", 30.53, 30.50})
Aadd(aRegQA1,{"NB5429", "  95", " 0,52", 30.18, 30.15})
Aadd(aRegQA1,{"NB5429", "  95", " 0,53", 29.84, 29.81})
Aadd(aRegQA1,{"NB5429", "  95", " 0,54", 29.49, 29.46})
Aadd(aRegQA1,{"NB5429", "  95", " 0,55", 29.15, 29.12})
Aadd(aRegQA1,{"NB5429", "  95", " 0,56", 28.80, 28.77})
Aadd(aRegQA1,{"NB5429", "  95", " 0,57", 28.46, 28.43})
Aadd(aRegQA1,{"NB5429", "  95", " 0,58", 28.13, 28.10})
Aadd(aRegQA1,{"NB5429", "  95", " 0,59", 27.79, 27.76})
Aadd(aRegQA1,{"NB5429", "  95", " 0,60", 27.46, 27.43})
Aadd(aRegQA1,{"NB5429", "  95", " 0,61", 27.12, 27.09})
Aadd(aRegQA1,{"NB5429", "  95", " 0,62", 26.79, 26.76})
Aadd(aRegQA1,{"NB5429", "  95", " 0,63", 26.46, 26.43})
Aadd(aRegQA1,{"NB5429", "  95", " 0,64", 26.13, 26.11})
Aadd(aRegQA1,{"NB5429", "  95", " 0,65", 25.84, 25.78})
Aadd(aRegQA1,{"NB5429", "  95", " 0,66", 25.49, 25.46})
Aadd(aRegQA1,{"NB5429", "  95", " 0,67", 25.17, 25.14})
Aadd(aRegQA1,{"NB5429", "  95", " 0,68", 24.85, 24.83})
Aadd(aRegQA1,{"NB5429", "  95", " 0,69", 24.54, 24.51})
Aadd(aRegQA1,{"NB5429", "  95", " 0,70", 24.22, 24.20})
Aadd(aRegQA1,{"NB5429", "  95", " 0,71", 23.91, 23.89})
Aadd(aRegQA1,{"NB5429", "  95", " 0,72", 23.60, 23.58})
Aadd(aRegQA1,{"NB5429", "  95", " 0,73", 23.30, 23.27})
Aadd(aRegQA1,{"NB5429", "  95", " 0,74", 22.99, 22.96})
Aadd(aRegQA1,{"NB5429", "  95", " 0,75", 22.69, 22.65})
Aadd(aRegQA1,{"NB5429", "  95", " 0,76", 22.39, 22.36})
Aadd(aRegQA1,{"NB5429", "  95", " 0,77", 22.09, 22.06})
Aadd(aRegQA1,{"NB5429", "  95", " 0,78", 21.79, 22.77})
Aadd(aRegQA1,{"NB5429", "  95", " 0,79", 21.50, 21.48})
Aadd(aRegQA1,{"NB5429", "  95", " 0,80", 21.21, 21.19})
Aadd(aRegQA1,{"NB5429", "  95", " 0,81", 20.92, 20.90})
Aadd(aRegQA1,{"NB5429", "  95", " 0,82", 20.63, 20.61})
Aadd(aRegQA1,{"NB5429", "  95", " 0,83", 20.35, 20.33})
Aadd(aRegQA1,{"NB5429", "  95", " 0,84", 20.06, 20.05})
Aadd(aRegQA1,{"NB5429", "  95", " 0,85", 19.78, 19.77})
Aadd(aRegQA1,{"NB5429", "  95", " 0,86", 19.51, 17.49})
Aadd(aRegQA1,{"NB5429", "  95", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", "  95", " 0,88", 18.96, 18.94})
Aadd(aRegQA1,{"NB5429", "  95", " 0,89", 18.69, 18.67})
Aadd(aRegQA1,{"NB5429", "  95", " 0,90", 18.42, 18.41})
Aadd(aRegQA1,{"NB5429", "  95", " 0,91", 18.15, 18.14})
Aadd(aRegQA1,{"NB5429", "  95", " 0,92", 17.89, 17.88})
Aadd(aRegQA1,{"NB5429", "  95", " 0,93", 17.63, 17.62})
Aadd(aRegQA1,{"NB5429", "  95", " 0,94", 17.37, 17.36})
Aadd(aRegQA1,{"NB5429", "  95", " 0,95", 17.11, 17.11})
Aadd(aRegQA1,{"NB5429", "  95", " 0,96", 16.86, 16.85})
Aadd(aRegQA1,{"NB5429", "  95", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", "  95", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", "  95", " 0,99", 16.11, 16.10})
Aadd(aRegQA1,{"NB5429", "  95", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", "  95", " 1,01", 15.62, 15.62})
Aadd(aRegQA1,{"NB5429", "  95", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", "  95", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", "  95", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", "  95", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", "  95", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", "  95", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", "  95", " 1,08", 14.00, 14.01})
Aadd(aRegQA1,{"NB5429", "  95", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", "  95", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", "  95", " 1,11", 13.34, 13.35})
Aadd(aRegQA1,{"NB5429", "  95", " 1,12", 13.12, 13.14})
Aadd(aRegQA1,{"NB5429", "  95", " 1,13", 12.91, 12.92})
Aadd(aRegQA1,{"NB5429", "  95", " 1,14", 12.70, 12.71})
Aadd(aRegQA1,{"NB5429", "  95", " 1,15", 12.49, 12.51})
Aadd(aRegQA1,{"NB5429", "  95", " 1,16", 12.28, 12.30})
Aadd(aRegQA1,{"NB5429", "  95", " 1,17", 12.08, 12.10})
Aadd(aRegQA1,{"NB5429", "  95", " 1,18", 11.88, 11.90})
Aadd(aRegQA1,{"NB5429", "  95", " 1,19", 11.68, 11.70})
Aadd(aRegQA1,{"NB5429", "  95", " 1,20", 11.48, 11.51})
Aadd(aRegQA1,{"NB5429", "  95", " 1,21", 11.29, 11.31})
Aadd(aRegQA1,{"NB5429", "  95", " 1,22", 11.09, 11.12})
Aadd(aRegQA1,{"NB5429", "  95", " 1,23", 10.91, 10.93})
Aadd(aRegQA1,{"NB5429", "  95", " 1,24", 10.72, 10.75})
Aadd(aRegQA1,{"NB5429", "  95", " 1,25", 10.53, 10.56})
Aadd(aRegQA1,{"NB5429", "  95", " 1,26", 10.35, 10.38})
Aadd(aRegQA1,{"NB5429", "  95", " 1,27", 10.17, 10.20})
Aadd(aRegQA1,{"NB5429", "  95", " 1,28",  9.99, 10.03})
Aadd(aRegQA1,{"NB5429", "  95", " 1,29",  9.82,  9.85})
Aadd(aRegQA1,{"NB5429", "  95", " 1,30",  9.64,  9.68})
Aadd(aRegQA1,{"NB5429", "  95", " 1,31",  9.47,  9.51})
Aadd(aRegQA1,{"NB5429", "  95", " 1,32",  9.30,  9.34})
Aadd(aRegQA1,{"NB5429", "  95", " 1,33",  9.14,  9.18})
Aadd(aRegQA1,{"NB5429", "  95", " 1,34",  8.97,  9.01})
Aadd(aRegQA1,{"NB5429", "  95", " 1,35",  8.81,  8.85})
Aadd(aRegQA1,{"NB5429", "  95", " 1,36",  8.65,  8.69})
Aadd(aRegQA1,{"NB5429", "  95", " 1,37",  8.49,  8.53})
Aadd(aRegQA1,{"NB5429", "  95", " 1,38",  8.34,  8.38})
Aadd(aRegQA1,{"NB5429", "  95", " 1,39",  8.18,  8.23})
Aadd(aRegQA1,{"NB5429", "  95", " 1,40",  8.03,  8.08})
Aadd(aRegQA1,{"NB5429", "  95", " 1,41",  7.88,  7.93})
Aadd(aRegQA1,{"NB5429", "  95", " 1,42",  7.73,  7.78})
Aadd(aRegQA1,{"NB5429", "  95", " 1,43",  7.59,  7.64})
Aadd(aRegQA1,{"NB5429", "  95", " 1,44",  7.45,  7.49})
Aadd(aRegQA1,{"NB5429", "  95", " 1,45",  7.30,  7.35})
Aadd(aRegQA1,{"NB5429", "  95", " 1,46",  7.17,  7.21})
Aadd(aRegQA1,{"NB5429", "  95", " 1,47",  7.03,  7.08})
Aadd(aRegQA1,{"NB5429", "  95", " 1,48",  6.89,  6.94})
Aadd(aRegQA1,{"NB5429", "  95", " 1,49",  6.76,  6.81})
Aadd(aRegQA1,{"NB5429", "  95", " 1,50",  6.63,  6.68})
Aadd(aRegQA1,{"NB5429", "  95", " 1,51",  6.50,  6.55})
Aadd(aRegQA1,{"NB5429", "  95", " 1,52",  6.37,  6.43})
Aadd(aRegQA1,{"NB5429", "  95", " 1,53",  6.25,  6.30})
Aadd(aRegQA1,{"NB5429", "  95", " 1,54",  6.12,  6.18})
Aadd(aRegQA1,{"NB5429", "  95", " 1,55",  6.00,  6.06})
Aadd(aRegQA1,{"NB5429", "  95", " 1,56",  5.88,  5.94})
Aadd(aRegQA1,{"NB5429", "  95", " 1,57",  5.76,  5.82})
Aadd(aRegQA1,{"NB5429", "  95", " 1,58",  5.65,  5.71})
Aadd(aRegQA1,{"NB5429", "  95", " 1,59",  5.53,  5.59})
Aadd(aRegQA1,{"NB5429", "  95", " 1,60",  5.42,  5.48})
Aadd(aRegQA1,{"NB5429", "  95", " 1,61",  5.31,  5.37})
Aadd(aRegQA1,{"NB5429", "  95", " 1,62",  5.20,  5.26})
Aadd(aRegQA1,{"NB5429", "  95", " 1,63",  5.07,  5.16})
Aadd(aRegQA1,{"NB5429", "  95", " 1,64",  4.97,  5.05})
Aadd(aRegQA1,{"NB5429", "  95", " 1,65",  4.88,  4.95})
Aadd(aRegQA1,{"NB5429", "  95", " 1,66",  4.78,  4.85})
Aadd(aRegQA1,{"NB5429", "  95", " 1,67",  4.68,  4.75})
Aadd(aRegQA1,{"NB5429", "  95", " 1,68",  4.58,  4.65})
Aadd(aRegQA1,{"NB5429", "  95", " 1,69",  4.48,  4.55})
Aadd(aRegQA1,{"NB5429", "  95", " 1,70",  4.39,  4.46})
Aadd(aRegQA1,{"NB5429", "  95", " 1,71",  4.30,  4.36})
Aadd(aRegQA1,{"NB5429", "  95", " 1,72",  4.20,  4.27})
Aadd(aRegQA1,{"NB5429", "  95", " 1,73",  4.11,  4.18})
Aadd(aRegQA1,{"NB5429", "  95", " 1,74",  4.02,  4.09})
Aadd(aRegQA1,{"NB5429", "  95", " 1,75",  3.94,  4.01})
Aadd(aRegQA1,{"NB5429", "  95", " 1,76",  3.85,  3.98})
Aadd(aRegQA1,{"NB5429", "  95", " 1,77",  3.77,  3.84})
Aadd(aRegQA1,{"NB5429", "  95", " 1,78",  3.68,  3.75})
Aadd(aRegQA1,{"NB5429", "  95", " 1,79",  3.59,  3.67})
Aadd(aRegQA1,{"NB5429", "  95", " 1,80",  3.52,  3.59})
Aadd(aRegQA1,{"NB5429", "  95", " 1,81",  3.44,  3.51})
Aadd(aRegQA1,{"NB5429", "  95", " 1,82",  3.36,  3.44})
Aadd(aRegQA1,{"NB5429", "  95", " 1,83",  3.29,  3.36})
Aadd(aRegQA1,{"NB5429", "  95", " 1,84",  3.22,  3.29})
Aadd(aRegQA1,{"NB5429", "  95", " 1,85",  3.14,  3.22})
Aadd(aRegQA1,{"NB5429", "  95", " 1,86",  3.07,  3.14})
Aadd(aRegQA1,{"NB5429", "  95", " 1,87",  3.00,  3.07})
Aadd(aRegQA1,{"NB5429", "  95", " 1,88",  2.93,  3.01})
Aadd(aRegQA1,{"NB5429", "  95", " 1,89",  2.86,  2.94})
Aadd(aRegQA1,{"NB5429", "  95", " 1,90",  2.80,  2.87})
Aadd(aRegQA1,{"NB5429", "  95", " 1,91",  2.73,  2.81})
Aadd(aRegQA1,{"NB5429", "  95", " 1,92",  2.67,  2.74})
Aadd(aRegQA1,{"NB5429", "  95", " 1,93",  2.61,  2.68})
Aadd(aRegQA1,{"NB5429", "  95", " 1,94",  2.55,  2.62})
Aadd(aRegQA1,{"NB5429", "  95", " 1,95",  2.49,  2.56})
Aadd(aRegQA1,{"NB5429", "  95", " 1,96",  2.43,  2.50})
Aadd(aRegQA1,{"NB5429", "  95", " 1,97",  2.37,  2.44})
Aadd(aRegQA1,{"NB5429", "  95", " 1,98",  2.31,  2.39})
Aadd(aRegQA1,{"NB5429", "  95", " 1,99",  2.26,  2.33})
Aadd(aRegQA1,{"NB5429", "  95", " 2,00",  2.20,  2.27})
Aadd(aRegQA1,{"NB5429", "  95", " 2,01",  2.15,  2.22})
Aadd(aRegQA1,{"NB5429", "  95", " 2,02",  2.10,  2.17})
Aadd(aRegQA1,{"NB5429", "  95", " 2,03",  2.05,  2.12})
Aadd(aRegQA1,{"NB5429", "  95", " 2,04",  2.00,  2.07})
Aadd(aRegQA1,{"NB5429", "  95", " 2,05",  1.95,  2.02})
Aadd(aRegQA1,{"NB5429", "  95", " 2,06",  1.90,  1.97})
Aadd(aRegQA1,{"NB5429", "  95", " 2,07",  1.85,  1.92})
Aadd(aRegQA1,{"NB5429", "  95", " 2,08",  1.80,  1.88})
Aadd(aRegQA1,{"NB5429", "  95", " 2,09",  1.76,  1.83})
Aadd(aRegQA1,{"NB5429", "  95", " 2,10",  1.72,  1.79})
Aadd(aRegQA1,{"NB5429", "  95", " 2,11",  1.67,  1.74})
Aadd(aRegQA1,{"NB5429", "  95", " 2,12",  1.63,  1.70})
Aadd(aRegQA1,{"NB5429", "  95", " 2,13",  1.59,  1.66})
Aadd(aRegQA1,{"NB5429", "  95", " 2,14",  1.55,  1.62})
Aadd(aRegQA1,{"NB5429", "  95", " 2,15",  1.51,  1.58})
Aadd(aRegQA1,{"NB5429", "  95", " 2,16",  1.47,  1.54})
Aadd(aRegQA1,{"NB5429", "  95", " 2,17",  1.43,  1.50})
Aadd(aRegQA1,{"NB5429", "  95", " 2,18",  1.40,  1.46})
Aadd(aRegQA1,{"NB5429", "  95", " 2,19",  1.36,  1.43})
Aadd(aRegQA1,{"NB5429", "  95", " 2,20",  1.32,  1.39})
Aadd(aRegQA1,{"NB5429", "  95", " 2,21",  1.20,  1.36})
Aadd(aRegQA1,{"NB5429", "  95", " 2,22",  1.26,  1.32})
Aadd(aRegQA1,{"NB5429", "  95", " 2,23",  1.22,  1.29})
Aadd(aRegQA1,{"NB5429", "  95", " 2,24",  1.19,  1.25})
Aadd(aRegQA1,{"NB5429", "  95", " 2,25",  1.16,  1.22})
Aadd(aRegQA1,{"NB5429", "  95", " 2,26",  1.13,  1.19})
Aadd(aRegQA1,{"NB5429", "  95", " 2,27",  1.10,  1.16})
Aadd(aRegQA1,{"NB5429", "  95", " 2,28",  1.06,  1.13})
Aadd(aRegQA1,{"NB5429", "  95", " 2,29",  1.04,  1.10})
Aadd(aRegQA1,{"NB5429", "  95", " 2,30",  1.01,  1.07})
Aadd(aRegQA1,{"NB5429", "  95", " 2,31",  0.98,  1.04})
Aadd(aRegQA1,{"NB5429", "  95", " 2,32",  0.96,  1.02})
Aadd(aRegQA1,{"NB5429", "  95", " 2,33",  0.93,  0.99})
Aadd(aRegQA1,{"NB5429", "  95", " 2,34",  0.91,  0.96})
Aadd(aRegQA1,{"NB5429", "  95", " 2,35",  0.88,  0.94})
Aadd(aRegQA1,{"NB5429", "  95", " 2,36",  0.86,  0.91})
Aadd(aRegQA1,{"NB5429", "  95", " 2,37",  0.83,  0.89})
Aadd(aRegQA1,{"NB5429", "  95", " 2,38",  0.81,  0.87})
Aadd(aRegQA1,{"NB5429", "  95", " 2,39",  0.79,  0.84})
Aadd(aRegQA1,{"NB5429", "  95", " 2,40",  0.77,  0.82})
Aadd(aRegQA1,{"NB5429", "  95", " 2,41",  0.74,  0.80})
Aadd(aRegQA1,{"NB5429", "  95", " 2,42",  0.72,  0.78})
Aadd(aRegQA1,{"NB5429", "  95", " 2,43",  0.70,  0.75})
Aadd(aRegQA1,{"NB5429", "  95", " 2,44",  0.68,  0.73})
Aadd(aRegQA1,{"NB5429", "  95", " 2,45",  0.66,  0.71})
Aadd(aRegQA1,{"NB5429", "  95", " 2,46",  0.64,  0.69})
Aadd(aRegQA1,{"NB5429", "  95", " 2,47",  0.63,  0.68})
Aadd(aRegQA1,{"NB5429", "  95", " 2,48",  0.61,  0.66})
Aadd(aRegQA1,{"NB5429", "  95", " 2,49",  0.59,  0.64})
Aadd(aRegQA1,{"NB5429", "  95", " 2,50",  0.57,  0.62})
Aadd(aRegQA1,{"NB5429", "  95", " 2,51",  0.56,  0.60})
Aadd(aRegQA1,{"NB5429", "  95", " 2,52",  0.53,  0.59})
Aadd(aRegQA1,{"NB5429", "  95", " 2,53",  0.52,  0.57})
Aadd(aRegQA1,{"NB5429", "  95", " 2,54",  0.51,  0.55})
Aadd(aRegQA1,{"NB5429", "  95", " 2,55",  0.49,  0.54})
Aadd(aRegQA1,{"NB5429", "  95", " 2,56",  0.48,  0.52})
Aadd(aRegQA1,{"NB5429", "  95", " 2,57",  0.46,  0.51})
Aadd(aRegQA1,{"NB5429", "  95", " 2,58",  0.45,  0.49})
Aadd(aRegQA1,{"NB5429", "  95", " 2,59",  0.44,  0.48})
Aadd(aRegQA1,{"NB5429", "  95", " 2,60",  0.42,  0.47})
Aadd(aRegQA1,{"NB5429", "  95", " 2,61",  0.41,  0.45})
Aadd(aRegQA1,{"NB5429", "  95", " 2,62",  0.40,  0.44})
Aadd(aRegQA1,{"NB5429", "  95", " 2,63",  0.39,  0.43})
Aadd(aRegQA1,{"NB5429", "  95", " 2,64",  0.37,  0.41})
Aadd(aRegQA1,{"NB5429", "  95", " 2,65",  0.36,  0.40})
Aadd(aRegQA1,{"NB5429", "  95", " 2,66",  0.35,  0.39})
Aadd(aRegQA1,{"NB5429", "  95", " 2,67",  0.34,  0.38})
Aadd(aRegQA1,{"NB5429", "  95", " 2,68",  0.33,  0.37})
Aadd(aRegQA1,{"NB5429", "  95", " 2,69",  0.32,  0.36})
Aadd(aRegQA1,{"NB5429", "  95", " 2,70",  0.31,  0.35})
Aadd(aRegQA1,{"NB5429", "  95", " 2,71",  0.30,  0.34})
Aadd(aRegQA1,{"NB5429", "  95", " 2,72",  0.29,  0.33})
Aadd(aRegQA1,{"NB5429", "  95", " 2,73",  0.28,  0.32})
Aadd(aRegQA1,{"NB5429", "  95", " 2,74",  0.27,  0.31})
Aadd(aRegQA1,{"NB5429", "  95", " 2,75",  0.26,  0.30})
Aadd(aRegQA1,{"NB5429", "  95", " 2,76",  0.25,  0.29})
Aadd(aRegQA1,{"NB5429", "  95", " 2,77",  0.24,  0.28})
Aadd(aRegQA1,{"NB5429", "  95", " 2,78",  0.23,  0.27})
Aadd(aRegQA1,{"NB5429", "  95", " 2,79",  0.23,  0.26})
Aadd(aRegQA1,{"NB5429", "  95", " 2,80",  0.22,  0.26})
Aadd(aRegQA1,{"NB5429", "  95", " 2,81",  0.21,  0.25})
Aadd(aRegQA1,{"NB5429", "  95", " 2,82",  0.21,  0.24})
Aadd(aRegQA1,{"NB5429", "  95", " 2,83",  0.20,  0.23})
Aadd(aRegQA1,{"NB5429", "  95", " 2,84",  0.20,  0.23})
Aadd(aRegQA1,{"NB5429", "  95", " 2,85",  0.19,  0.22})
Aadd(aRegQA1,{"NB5429", "  95", " 2,86",  0.19,  0.21})
Aadd(aRegQA1,{"NB5429", "  95", " 2,87",  0.18,  0.21})
Aadd(aRegQA1,{"NB5429", "  95", " 2,88",  0.17,  0.20})
Aadd(aRegQA1,{"NB5429", "  95", " 2,89",  0.17,  0.19})
Aadd(aRegQA1,{"NB5429", "  95", " 2,90",  0.16,  0.19})
Aadd(aRegQA1,{"NB5429", "  95", " 2,91",  0.16,  0.18})
Aadd(aRegQA1,{"NB5429", "  95", " 2,92",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", "  95", " 2,93",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", "  95", " 2,94",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", "  95", " 2,95",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", "  95", " 2,96",  0.13,  0.15})
Aadd(aRegQA1,{"NB5429", "  95", " 2,97",  0.12,  0.15})
Aadd(aRegQA1,{"NB5429", "  95", " 2,98",  0.12,  0.14})
Aadd(aRegQA1,{"NB5429", "  95", " 2,99",  0.12,  0.14})
Aadd(aRegQA1,{"NB5429", "  95", " 3,00",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", "  95", " 3,01",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", "  95", " 3,02",  0.10,  0.13})
Aadd(aRegQA1,{"NB5429", "  95", " 3,03",  0.10,  0.12})
Aadd(aRegQA1,{"NB5429", "  95", " 3,04",  0.10,  0.12})
Aadd(aRegQA1,{"NB5429", "  95", " 3,05",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", "  95", " 3,06",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", "  95", " 3,07",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", "  95", " 3,08",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", "  95", " 3,09",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", "  95", " 3,10",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", "  95", " 3,11",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", "  95", " 3,12",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", "  95", " 3,13",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", "  95", " 3,14",  0.07,  0.08})
Aadd(aRegQA1,{"NB5429", "  95", " 3,15",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", "  95", " 3,16",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", "  95", " 3,17",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", "  95", " 3,18",  0.06,  0.07})
Aadd(aRegQA1,{"NB5429", "  95", " 3,19",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", "  95", " 3,20",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", "  95", " 3,21",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", "  95", " 3,22",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", "  95", " 3,23",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", "  95", " 3,24",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", "  95", " 3,25",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", "  95", " 3,26",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", "  95", " 3,27",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", "  95", " 3,28",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", "  95", " 3,29",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", "  95", " 3,30",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", "  95", " 3,31",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", "  95", " 3,32",  0.04,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,33",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,34",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,35",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,36",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,37",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,38",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", "  95", " 3,39",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,40",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,41",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,44",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,45",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,46",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,47",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,48",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", "  95", " 3,49",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,50",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,51",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,52",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,53",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", "  95", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,64",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,65",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,66",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,67",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,68",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,69",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,70",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,71",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,72",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,73",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,74",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,75",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,76",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,77",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,78",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,79",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,80",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,81",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,82",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,83",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,84",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", "  95", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", " 110", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", " 110", " 0,20", 42.09, 42.07})
Aadd(aRegQA1,{"NB5429", " 110", " 0,30", 38.23, 38.21})
Aadd(aRegQA1,{"NB5429", " 110", " 0,31", 37.85, 37.83})
Aadd(aRegQA1,{"NB5429", " 110", " 0,32", 37.47, 37.45})
Aadd(aRegQA1,{"NB5429", " 110", " 0,33", 37.10, 37.07})
Aadd(aRegQA1,{"NB5429", " 110", " 0,34", 36.72, 36.69})
Aadd(aRegQA1,{"NB5429", " 110", " 0,35", 36.34, 36.32})
Aadd(aRegQA1,{"NB5429", " 110", " 0,36",  0.00, 35.94})
Return(aRegQA1)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuEPD_6	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza Tabela para estimacao de porcentagem defeituo≥±±
±±≥			 ≥ sa do Lote 												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuEPD_6()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuEPD_6()
Local aRegQA1 := {}
Aadd(aRegQA1,{"NB5429", " 110", " 0,37", 35.60, 35.57})
Aadd(aRegQA1,{"NB5429", " 110", " 0,38", 35.23, 35.20})
Aadd(aRegQA1,{"NB5429", " 110", " 0,39", 34.86, 34.83})
Aadd(aRegQA1,{"NB5429", " 110", " 0,40", 34.49, 34.46})
Aadd(aRegQA1,{"NB5429", " 110", " 0,41", 34.12, 34.09})
Aadd(aRegQA1,{"NB5429", " 110", " 0,42", 33.75, 33.72})
Aadd(aRegQA1,{"NB5429", " 110", " 0,43", 33.39, 33.36})
Aadd(aRegQA1,{"NB5429", " 110", " 0,44", 33.03, 33.00})
Aadd(aRegQA1,{"NB5429", " 110", " 0,45", 32.67, 32.64})
Aadd(aRegQA1,{"NB5429", " 110", " 0,46", 32.31, 32.28})
Aadd(aRegQA1,{"NB5429", " 110", " 0,47", 31.95, 31.92})
Aadd(aRegQA1,{"NB5429", " 110", " 0,48", 31.59, 31.56})
Aadd(aRegQA1,{"NB5429", " 110", " 0,49", 31.24, 31.21})
Aadd(aRegQA1,{"NB5429", " 110", " 0,50", 30.88, 30.85})
Aadd(aRegQA1,{"NB5429", " 110", " 0,51", 30.53, 30.50})
Aadd(aRegQA1,{"NB5429", " 110", " 0,52", 30.18, 30.15})
Aadd(aRegQA1,{"NB5429", " 110", " 0,53", 29.84, 29.81})
Aadd(aRegQA1,{"NB5429", " 110", " 0,54", 29.49, 29.46})
Aadd(aRegQA1,{"NB5429", " 110", " 0,55", 29.15, 29.12})
Aadd(aRegQA1,{"NB5429", " 110", " 0,56", 28.80, 28.77})
Aadd(aRegQA1,{"NB5429", " 110", " 0,57", 28.46, 28.43})
Aadd(aRegQA1,{"NB5429", " 110", " 0,58", 28.13, 28.10})
Aadd(aRegQA1,{"NB5429", " 110", " 0,59", 27.79, 27.76})
Aadd(aRegQA1,{"NB5429", " 110", " 0,60", 27.46, 27.43})
Aadd(aRegQA1,{"NB5429", " 110", " 0,61", 27.12, 27.09})
Aadd(aRegQA1,{"NB5429", " 110", " 0,62", 26.79, 26.76})
Aadd(aRegQA1,{"NB5429", " 110", " 0,63", 26.46, 26.43})
Aadd(aRegQA1,{"NB5429", " 110", " 0,64", 26.13, 26.11})
Aadd(aRegQA1,{"NB5429", " 110", " 0,65", 25.84, 25.78})
Aadd(aRegQA1,{"NB5429", " 110", " 0,66", 25.49, 25.46})
Aadd(aRegQA1,{"NB5429", " 110", " 0,67", 25.17, 25.14})
Aadd(aRegQA1,{"NB5429", " 110", " 0,68", 24.85, 24.83})
Aadd(aRegQA1,{"NB5429", " 110", " 0,69", 24.54, 24.51})
Aadd(aRegQA1,{"NB5429", " 110", " 0,70", 24.22, 24.20})
Aadd(aRegQA1,{"NB5429", " 110", " 0,71", 23.91, 23.89})
Aadd(aRegQA1,{"NB5429", " 110", " 0,72", 23.60, 23.58})
Aadd(aRegQA1,{"NB5429", " 110", " 0,73", 23.30, 23.27})
Aadd(aRegQA1,{"NB5429", " 110", " 0,74", 22.99, 22.96})
Aadd(aRegQA1,{"NB5429", " 110", " 0,75", 22.69, 22.65})
Aadd(aRegQA1,{"NB5429", " 110", " 0,76", 22.39, 22.36})
Aadd(aRegQA1,{"NB5429", " 110", " 0,77", 22.09, 22.06})
Aadd(aRegQA1,{"NB5429", " 110", " 0,78", 21.79, 22.77})
Aadd(aRegQA1,{"NB5429", " 110", " 0,79", 21.50, 21.48})
Aadd(aRegQA1,{"NB5429", " 110", " 0,80", 21.21, 21.19})
Aadd(aRegQA1,{"NB5429", " 110", " 0,81", 20.92, 20.90})
Aadd(aRegQA1,{"NB5429", " 110", " 0,82", 20.63, 20.61})
Aadd(aRegQA1,{"NB5429", " 110", " 0,83", 20.35, 20.33})
Aadd(aRegQA1,{"NB5429", " 110", " 0,84", 20.06, 20.05})
Aadd(aRegQA1,{"NB5429", " 110", " 0,85", 19.78, 19.77})
Aadd(aRegQA1,{"NB5429", " 110", " 0,86", 19.51, 17.49})
Aadd(aRegQA1,{"NB5429", " 110", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", " 110", " 0,88", 18.96, 18.94})
Aadd(aRegQA1,{"NB5429", " 110", " 0,89", 18.69, 18.67})
Aadd(aRegQA1,{"NB5429", " 110", " 0,90", 18.42, 18.41})
Aadd(aRegQA1,{"NB5429", " 110", " 0,91", 18.15, 18.14})
Aadd(aRegQA1,{"NB5429", " 110", " 0,92", 17.89, 17.88})
Aadd(aRegQA1,{"NB5429", " 110", " 0,93", 17.63, 17.62})
Aadd(aRegQA1,{"NB5429", " 110", " 0,94", 17.37, 17.36})
Aadd(aRegQA1,{"NB5429", " 110", " 0,95", 17.11, 17.11})
Aadd(aRegQA1,{"NB5429", " 110", " 0,96", 16.86, 16.85})
Aadd(aRegQA1,{"NB5429", " 110", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", " 110", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", " 110", " 0,99", 16.11, 16.10})
Aadd(aRegQA1,{"NB5429", " 110", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", " 110", " 1,01", 15.62, 15.62})
Aadd(aRegQA1,{"NB5429", " 110", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", " 110", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", " 110", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", " 110", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", " 110", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", " 110", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", " 110", " 1,08", 14.00, 14.01})
Aadd(aRegQA1,{"NB5429", " 110", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", " 110", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", " 110", " 1,11", 13.34, 13.35})
Aadd(aRegQA1,{"NB5429", " 110", " 1,12", 13.12, 13.14})
Aadd(aRegQA1,{"NB5429", " 110", " 1,13", 12.91, 12.92})
Aadd(aRegQA1,{"NB5429", " 110", " 1,14", 12.70, 12.71})
Aadd(aRegQA1,{"NB5429", " 110", " 1,15", 12.49, 12.51})
Aadd(aRegQA1,{"NB5429", " 110", " 1,16", 12.28, 12.30})
Aadd(aRegQA1,{"NB5429", " 110", " 1,17", 12.08, 12.10})
Aadd(aRegQA1,{"NB5429", " 110", " 1,18", 11.88, 11.90})
Aadd(aRegQA1,{"NB5429", " 110", " 1,19", 11.68, 11.70})
Aadd(aRegQA1,{"NB5429", " 110", " 1,20", 11.48, 11.51})
Aadd(aRegQA1,{"NB5429", " 110", " 1,21", 11.29, 11.31})
Aadd(aRegQA1,{"NB5429", " 110", " 1,22", 11.09, 11.12})
Aadd(aRegQA1,{"NB5429", " 110", " 1,23", 10.91, 10.93})
Aadd(aRegQA1,{"NB5429", " 110", " 1,24", 10.72, 10.75})
Aadd(aRegQA1,{"NB5429", " 110", " 1,25", 10.53, 10.56})
Aadd(aRegQA1,{"NB5429", " 110", " 1,26", 10.35, 10.38})
Aadd(aRegQA1,{"NB5429", " 110", " 1,27", 10.17, 10.20})
Aadd(aRegQA1,{"NB5429", " 110", " 1,28",  9.99, 10.03})
Aadd(aRegQA1,{"NB5429", " 110", " 1,29",  9.82,  9.85})
Aadd(aRegQA1,{"NB5429", " 110", " 1,30",  9.64,  9.68})
Aadd(aRegQA1,{"NB5429", " 110", " 1,31",  9.47,  9.51})
Aadd(aRegQA1,{"NB5429", " 110", " 1,32",  9.30,  9.34})
Aadd(aRegQA1,{"NB5429", " 110", " 1,33",  9.14,  9.18})
Aadd(aRegQA1,{"NB5429", " 110", " 1,34",  8.97,  9.01})
Aadd(aRegQA1,{"NB5429", " 110", " 1,35",  8.81,  8.85})
Aadd(aRegQA1,{"NB5429", " 110", " 1,36",  8.65,  8.69})
Aadd(aRegQA1,{"NB5429", " 110", " 1,37",  8.49,  8.53})
Aadd(aRegQA1,{"NB5429", " 110", " 1,38",  8.34,  8.38})
Aadd(aRegQA1,{"NB5429", " 110", " 1,39",  8.18,  8.23})
Aadd(aRegQA1,{"NB5429", " 110", " 1,40",  8.03,  8.08})
Aadd(aRegQA1,{"NB5429", " 110", " 1,41",  7.88,  7.93})
Aadd(aRegQA1,{"NB5429", " 110", " 1,42",  7.73,  7.78})
Aadd(aRegQA1,{"NB5429", " 110", " 1,43",  7.59,  7.64})
Aadd(aRegQA1,{"NB5429", " 110", " 1,44",  7.45,  7.49})
Aadd(aRegQA1,{"NB5429", " 110", " 1,45",  7.30,  7.35})
Aadd(aRegQA1,{"NB5429", " 110", " 1,46",  7.17,  7.21})
Aadd(aRegQA1,{"NB5429", " 110", " 1,47",  7.03,  7.08})
Aadd(aRegQA1,{"NB5429", " 110", " 1,48",  6.89,  6.94})
Aadd(aRegQA1,{"NB5429", " 110", " 1,49",  6.76,  6.81})
Aadd(aRegQA1,{"NB5429", " 110", " 1,50",  6.63,  6.68})
Aadd(aRegQA1,{"NB5429", " 110", " 1,51",  6.50,  6.55})
Aadd(aRegQA1,{"NB5429", " 110", " 1,52",  6.37,  6.43})
Aadd(aRegQA1,{"NB5429", " 110", " 1,53",  6.25,  6.30})
Aadd(aRegQA1,{"NB5429", " 110", " 1,54",  6.12,  6.18})
Aadd(aRegQA1,{"NB5429", " 110", " 1,55",  6.00,  6.06})
Aadd(aRegQA1,{"NB5429", " 110", " 1,56",  5.88,  5.94})
Aadd(aRegQA1,{"NB5429", " 110", " 1,57",  5.76,  5.82})
Aadd(aRegQA1,{"NB5429", " 110", " 1,58",  5.65,  5.71})
Aadd(aRegQA1,{"NB5429", " 110", " 1,59",  5.53,  5.59})
Aadd(aRegQA1,{"NB5429", " 110", " 1,60",  5.42,  5.48})
Aadd(aRegQA1,{"NB5429", " 110", " 1,61",  5.31,  5.37})
Aadd(aRegQA1,{"NB5429", " 110", " 1,62",  5.20,  5.26})
Aadd(aRegQA1,{"NB5429", " 110", " 1,63",  5.07,  5.16})
Aadd(aRegQA1,{"NB5429", " 110", " 1,64",  4.97,  5.05})
Aadd(aRegQA1,{"NB5429", " 110", " 1,65",  4.88,  4.95})
Aadd(aRegQA1,{"NB5429", " 110", " 1,66",  4.78,  4.85})
Aadd(aRegQA1,{"NB5429", " 110", " 1,67",  4.68,  4.75})
Aadd(aRegQA1,{"NB5429", " 110", " 1,68",  4.58,  4.65})
Aadd(aRegQA1,{"NB5429", " 110", " 1,69",  4.48,  4.55})
Aadd(aRegQA1,{"NB5429", " 110", " 1,70",  4.39,  4.46})
Aadd(aRegQA1,{"NB5429", " 110", " 1,71",  4.30,  4.36})
Aadd(aRegQA1,{"NB5429", " 110", " 1,72",  4.20,  4.27})
Aadd(aRegQA1,{"NB5429", " 110", " 1,73",  4.11,  4.18})
Aadd(aRegQA1,{"NB5429", " 110", " 1,74",  4.02,  4.09})
Aadd(aRegQA1,{"NB5429", " 110", " 1,75",  3.94,  4.01})
Aadd(aRegQA1,{"NB5429", " 110", " 1,76",  3.85,  3.98})
Aadd(aRegQA1,{"NB5429", " 110", " 1,77",  3.77,  3.84})
Aadd(aRegQA1,{"NB5429", " 110", " 1,78",  3.68,  3.75})
Aadd(aRegQA1,{"NB5429", " 110", " 1,79",  3.59,  3.67})
Aadd(aRegQA1,{"NB5429", " 110", " 1,80",  3.52,  3.59})
Aadd(aRegQA1,{"NB5429", " 110", " 1,81",  3.44,  3.51})
Aadd(aRegQA1,{"NB5429", " 110", " 1,82",  3.36,  3.44})
Aadd(aRegQA1,{"NB5429", " 110", " 1,83",  3.29,  3.36})
Aadd(aRegQA1,{"NB5429", " 110", " 1,84",  3.22,  3.29})
Aadd(aRegQA1,{"NB5429", " 110", " 1,85",  3.14,  3.22})
Aadd(aRegQA1,{"NB5429", " 110", " 1,86",  3.07,  3.14})
Aadd(aRegQA1,{"NB5429", " 110", " 1,87",  3.00,  3.07})
Aadd(aRegQA1,{"NB5429", " 110", " 1,88",  2.93,  3.01})
Aadd(aRegQA1,{"NB5429", " 110", " 1,89",  2.86,  2.94})
Aadd(aRegQA1,{"NB5429", " 110", " 1,90",  2.80,  2.87})
Aadd(aRegQA1,{"NB5429", " 110", " 1,91",  2.73,  2.81})
Aadd(aRegQA1,{"NB5429", " 110", " 1,92",  2.67,  2.74})
Aadd(aRegQA1,{"NB5429", " 110", " 1,93",  2.61,  2.68})
Aadd(aRegQA1,{"NB5429", " 110", " 1,94",  2.55,  2.62})
Aadd(aRegQA1,{"NB5429", " 110", " 1,95",  2.49,  2.56})
Aadd(aRegQA1,{"NB5429", " 110", " 1,96",  2.43,  2.50})
Aadd(aRegQA1,{"NB5429", " 110", " 1,97",  2.37,  2.44})
Aadd(aRegQA1,{"NB5429", " 110", " 1,98",  2.31,  2.39})
Aadd(aRegQA1,{"NB5429", " 110", " 1,99",  2.26,  2.33})
Aadd(aRegQA1,{"NB5429", " 110", " 2,00",  2.20,  2.27})
Aadd(aRegQA1,{"NB5429", " 110", " 2,01",  2.15,  2.22})
Aadd(aRegQA1,{"NB5429", " 110", " 2,02",  2.10,  2.17})
Aadd(aRegQA1,{"NB5429", " 110", " 2,03",  2.05,  2.12})
Aadd(aRegQA1,{"NB5429", " 110", " 2,04",  2.00,  2.07})
Aadd(aRegQA1,{"NB5429", " 110", " 2,05",  1.95,  2.02})
Aadd(aRegQA1,{"NB5429", " 110", " 2,06",  1.90,  1.97})
Aadd(aRegQA1,{"NB5429", " 110", " 2,07",  1.85,  1.92})
Aadd(aRegQA1,{"NB5429", " 110", " 2,08",  1.80,  1.88})
Aadd(aRegQA1,{"NB5429", " 110", " 2,09",  1.76,  1.83})
Aadd(aRegQA1,{"NB5429", " 110", " 2,10",  1.72,  1.79})
Aadd(aRegQA1,{"NB5429", " 110", " 2,11",  1.67,  1.74})
Aadd(aRegQA1,{"NB5429", " 110", " 2,12",  1.63,  1.70})
Aadd(aRegQA1,{"NB5429", " 110", " 2,13",  1.59,  1.66})
Aadd(aRegQA1,{"NB5429", " 110", " 2,14",  1.55,  1.62})
Aadd(aRegQA1,{"NB5429", " 110", " 2,15",  1.51,  1.58})
Aadd(aRegQA1,{"NB5429", " 110", " 2,16",  1.47,  1.54})
Aadd(aRegQA1,{"NB5429", " 110", " 2,17",  1.43,  1.50})
Aadd(aRegQA1,{"NB5429", " 110", " 2,18",  1.40,  1.46})
Aadd(aRegQA1,{"NB5429", " 110", " 2,19",  1.36,  1.43})
Aadd(aRegQA1,{"NB5429", " 110", " 2,20",  1.32,  1.39})
Aadd(aRegQA1,{"NB5429", " 110", " 2,21",  1.20,  1.36})
Aadd(aRegQA1,{"NB5429", " 110", " 2,22",  1.26,  1.32})
Aadd(aRegQA1,{"NB5429", " 110", " 2,23",  1.22,  1.29})
Aadd(aRegQA1,{"NB5429", " 110", " 2,24",  1.19,  1.25})
Aadd(aRegQA1,{"NB5429", " 110", " 2,25",  1.16,  1.22})
Aadd(aRegQA1,{"NB5429", " 110", " 2,26",  1.13,  1.19})
Aadd(aRegQA1,{"NB5429", " 110", " 2,27",  1.10,  1.16})
Aadd(aRegQA1,{"NB5429", " 110", " 2,28",  1.06,  1.13})
Aadd(aRegQA1,{"NB5429", " 110", " 2,29",  1.04,  1.10})
Aadd(aRegQA1,{"NB5429", " 110", " 2,30",  1.01,  1.07})
Aadd(aRegQA1,{"NB5429", " 110", " 2,31",  0.98,  1.04})
Aadd(aRegQA1,{"NB5429", " 110", " 2,32",  0.96,  1.02})
Aadd(aRegQA1,{"NB5429", " 110", " 2,33",  0.93,  0.99})
Aadd(aRegQA1,{"NB5429", " 110", " 2,34",  0.91,  0.96})
Aadd(aRegQA1,{"NB5429", " 110", " 2,35",  0.88,  0.94})
Aadd(aRegQA1,{"NB5429", " 110", " 2,36",  0.86,  0.91})
Aadd(aRegQA1,{"NB5429", " 110", " 2,37",  0.83,  0.89})
Aadd(aRegQA1,{"NB5429", " 110", " 2,38",  0.81,  0.87})
Aadd(aRegQA1,{"NB5429", " 110", " 2,39",  0.79,  0.84})
Aadd(aRegQA1,{"NB5429", " 110", " 2,40",  0.77,  0.82})
Aadd(aRegQA1,{"NB5429", " 110", " 2,41",  0.74,  0.80})
Aadd(aRegQA1,{"NB5429", " 110", " 2,42",  0.72,  0.78})
Aadd(aRegQA1,{"NB5429", " 110", " 2,43",  0.70,  0.75})
Aadd(aRegQA1,{"NB5429", " 110", " 2,44",  0.68,  0.73})
Aadd(aRegQA1,{"NB5429", " 110", " 2,45",  0.66,  0.71})
Aadd(aRegQA1,{"NB5429", " 110", " 2,46",  0.64,  0.69})
Aadd(aRegQA1,{"NB5429", " 110", " 2,47",  0.63,  0.68})
Aadd(aRegQA1,{"NB5429", " 110", " 2,48",  0.61,  0.66})
Aadd(aRegQA1,{"NB5429", " 110", " 2,49",  0.59,  0.64})
Aadd(aRegQA1,{"NB5429", " 110", " 2,50",  0.57,  0.62})
Aadd(aRegQA1,{"NB5429", " 110", " 2,51",  0.56,  0.60})
Aadd(aRegQA1,{"NB5429", " 110", " 2,52",  0.53,  0.59})
Aadd(aRegQA1,{"NB5429", " 110", " 2,53",  0.52,  0.57})
Aadd(aRegQA1,{"NB5429", " 110", " 2,54",  0.51,  0.55})
Aadd(aRegQA1,{"NB5429", " 110", " 2,55",  0.49,  0.54})
Aadd(aRegQA1,{"NB5429", " 110", " 2,56",  0.48,  0.52})
Aadd(aRegQA1,{"NB5429", " 110", " 2,57",  0.46,  0.51})
Aadd(aRegQA1,{"NB5429", " 110", " 2,58",  0.45,  0.49})
Aadd(aRegQA1,{"NB5429", " 110", " 2,59",  0.44,  0.48})
Aadd(aRegQA1,{"NB5429", " 110", " 2,60",  0.42,  0.47})
Aadd(aRegQA1,{"NB5429", " 110", " 2,61",  0.41,  0.45})
Aadd(aRegQA1,{"NB5429", " 110", " 2,62",  0.40,  0.44})
Aadd(aRegQA1,{"NB5429", " 110", " 2,63",  0.39,  0.43})
Aadd(aRegQA1,{"NB5429", " 110", " 2,64",  0.37,  0.41})
Aadd(aRegQA1,{"NB5429", " 110", " 2,65",  0.36,  0.40})
Aadd(aRegQA1,{"NB5429", " 110", " 2,66",  0.35,  0.39})
Aadd(aRegQA1,{"NB5429", " 110", " 2,67",  0.34,  0.38})
Aadd(aRegQA1,{"NB5429", " 110", " 2,68",  0.33,  0.37})
Aadd(aRegQA1,{"NB5429", " 110", " 2,69",  0.32,  0.36})
Aadd(aRegQA1,{"NB5429", " 110", " 2,70",  0.31,  0.35})
Aadd(aRegQA1,{"NB5429", " 110", " 2,71",  0.30,  0.34})
Aadd(aRegQA1,{"NB5429", " 110", " 2,72",  0.29,  0.33})
Aadd(aRegQA1,{"NB5429", " 110", " 2,73",  0.28,  0.32})
Aadd(aRegQA1,{"NB5429", " 110", " 2,74",  0.27,  0.31})
Aadd(aRegQA1,{"NB5429", " 110", " 2,75",  0.26,  0.30})
Aadd(aRegQA1,{"NB5429", " 110", " 2,76",  0.25,  0.29})
Aadd(aRegQA1,{"NB5429", " 110", " 2,77",  0.24,  0.28})
Aadd(aRegQA1,{"NB5429", " 110", " 2,78",  0.23,  0.27})
Aadd(aRegQA1,{"NB5429", " 110", " 2,79",  0.23,  0.26})
Aadd(aRegQA1,{"NB5429", " 110", " 2,80",  0.22,  0.26})
Aadd(aRegQA1,{"NB5429", " 110", " 2,81",  0.21,  0.25})
Aadd(aRegQA1,{"NB5429", " 110", " 2,82",  0.21,  0.24})
Aadd(aRegQA1,{"NB5429", " 110", " 2,83",  0.20,  0.23})
Aadd(aRegQA1,{"NB5429", " 110", " 2,84",  0.20,  0.23})
Aadd(aRegQA1,{"NB5429", " 110", " 2,85",  0.19,  0.22})
Aadd(aRegQA1,{"NB5429", " 110", " 2,86",  0.19,  0.21})
Aadd(aRegQA1,{"NB5429", " 110", " 2,87",  0.18,  0.21})
Aadd(aRegQA1,{"NB5429", " 110", " 2,88",  0.17,  0.20})
Aadd(aRegQA1,{"NB5429", " 110", " 2,89",  0.17,  0.19})
Aadd(aRegQA1,{"NB5429", " 110", " 2,90",  0.16,  0.19})
Aadd(aRegQA1,{"NB5429", " 110", " 2,91",  0.16,  0.18})
Aadd(aRegQA1,{"NB5429", " 110", " 2,92",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", " 110", " 2,93",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", " 110", " 2,94",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", " 110", " 2,95",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", " 110", " 2,96",  0.13,  0.15})
Aadd(aRegQA1,{"NB5429", " 110", " 2,97",  0.12,  0.15})
Aadd(aRegQA1,{"NB5429", " 110", " 2,98",  0.12,  0.14})
Aadd(aRegQA1,{"NB5429", " 110", " 2,99",  0.12,  0.14})
Aadd(aRegQA1,{"NB5429", " 110", " 3,00",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", " 110", " 3,01",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", " 110", " 3,02",  0.10,  0.13})
Aadd(aRegQA1,{"NB5429", " 110", " 3,03",  0.10,  0.12})
Aadd(aRegQA1,{"NB5429", " 110", " 3,04",  0.10,  0.12})
Aadd(aRegQA1,{"NB5429", " 110", " 3,05",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", " 110", " 3,06",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", " 110", " 3,07",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", " 110", " 3,08",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", " 110", " 3,09",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", " 110", " 3,10",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", " 110", " 3,11",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", " 110", " 3,12",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", " 110", " 3,13",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", " 110", " 3,14",  0.07,  0.08})
Aadd(aRegQA1,{"NB5429", " 110", " 3,15",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", " 110", " 3,16",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", " 110", " 3,17",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", " 110", " 3,18",  0.06,  0.07})
Aadd(aRegQA1,{"NB5429", " 110", " 3,19",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", " 110", " 3,20",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", " 110", " 3,21",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", " 110", " 3,22",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", " 110", " 3,23",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 110", " 3,24",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 110", " 3,25",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 110", " 3,26",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 110", " 3,27",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 110", " 3,28",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 110", " 3,29",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 110", " 3,30",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 110", " 3,31",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 110", " 3,32",  0.04,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,33",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,34",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,35",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,36",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,37",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,38",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 110", " 3,39",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,40",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,41",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,44",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,45",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,46",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,47",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,48",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 110", " 3,49",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,50",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,51",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,52",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,53",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 110", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,64",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,65",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,66",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,67",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,68",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,69",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,70",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,71",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,72",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,73",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,74",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,75",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,76",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,77",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,78",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,79",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,80",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,81",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,82",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,83",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,84",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 110", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", " 120", " 0,10", 46.03, 46.02})
Aadd(aRegQA1,{"NB5429", " 120", " 0,20", 42.09, 42.07})
Aadd(aRegQA1,{"NB5429", " 120", " 0,30", 38.23, 38.21})
Aadd(aRegQA1,{"NB5429", " 120", " 0,31", 37.85, 37.83})
Aadd(aRegQA1,{"NB5429", " 120", " 0,32", 37.47, 37.45})
Aadd(aRegQA1,{"NB5429", " 120", " 0,33", 37.10, 37.07})
Aadd(aRegQA1,{"NB5429", " 120", " 0,34", 36.72, 36.69})
Aadd(aRegQA1,{"NB5429", " 120", " 0,35", 36.34, 36.32})
Aadd(aRegQA1,{"NB5429", " 120", " 0,36",  0.00, 35.94})
Aadd(aRegQA1,{"NB5429", " 120", " 0,37", 35.60, 35.57})
Aadd(aRegQA1,{"NB5429", " 120", " 0,38", 35.23, 35.20})
Aadd(aRegQA1,{"NB5429", " 120", " 0,39", 34.86, 34.83})
Aadd(aRegQA1,{"NB5429", " 120", " 0,40", 34.49, 34.46})
Aadd(aRegQA1,{"NB5429", " 120", " 0,41", 34.12, 34.09})
Aadd(aRegQA1,{"NB5429", " 120", " 0,42", 33.75, 33.72})
Aadd(aRegQA1,{"NB5429", " 120", " 0,43", 33.39, 33.36})
Aadd(aRegQA1,{"NB5429", " 120", " 0,44", 33.03, 33.00})
Aadd(aRegQA1,{"NB5429", " 120", " 0,45", 32.67, 32.64})
Aadd(aRegQA1,{"NB5429", " 120", " 0,46", 32.31, 32.28})
Aadd(aRegQA1,{"NB5429", " 120", " 0,47", 31.95, 31.92})
Aadd(aRegQA1,{"NB5429", " 120", " 0,48", 31.59, 31.56})
Aadd(aRegQA1,{"NB5429", " 120", " 0,49", 31.24, 31.21})
Aadd(aRegQA1,{"NB5429", " 120", " 0,50", 30.88, 30.85})
Aadd(aRegQA1,{"NB5429", " 120", " 0,51", 30.53, 30.50})
Aadd(aRegQA1,{"NB5429", " 120", " 0,52", 30.18, 30.15})
Aadd(aRegQA1,{"NB5429", " 120", " 0,53", 29.84, 29.81})
Aadd(aRegQA1,{"NB5429", " 120", " 0,54", 29.49, 29.46})
Aadd(aRegQA1,{"NB5429", " 120", " 0,55", 29.15, 29.12})
Aadd(aRegQA1,{"NB5429", " 120", " 0,56", 28.80, 28.77})
Aadd(aRegQA1,{"NB5429", " 120", " 0,57", 28.46, 28.43})
Aadd(aRegQA1,{"NB5429", " 120", " 0,58", 28.13, 28.10})
Aadd(aRegQA1,{"NB5429", " 120", " 0,59", 27.79, 27.76})
Aadd(aRegQA1,{"NB5429", " 120", " 0,60", 27.46, 27.43})
Aadd(aRegQA1,{"NB5429", " 120", " 0,61", 27.12, 27.09})
Aadd(aRegQA1,{"NB5429", " 120", " 0,62", 26.79, 26.76})
Aadd(aRegQA1,{"NB5429", " 120", " 0,63", 26.46, 26.43})
Aadd(aRegQA1,{"NB5429", " 120", " 0,64", 26.13, 26.11})
Aadd(aRegQA1,{"NB5429", " 120", " 0,65", 25.84, 25.78})
Aadd(aRegQA1,{"NB5429", " 120", " 0,66", 25.49, 25.46})
Aadd(aRegQA1,{"NB5429", " 120", " 0,67", 25.17, 25.14})
Aadd(aRegQA1,{"NB5429", " 120", " 0,68", 24.85, 24.83})
Aadd(aRegQA1,{"NB5429", " 120", " 0,69", 24.54, 24.51})
Aadd(aRegQA1,{"NB5429", " 120", " 0,70", 24.22, 24.20})
Aadd(aRegQA1,{"NB5429", " 120", " 0,71", 23.91, 23.89})
Aadd(aRegQA1,{"NB5429", " 120", " 0,72", 23.60, 23.58})
Aadd(aRegQA1,{"NB5429", " 120", " 0,73", 23.30, 23.27})
Aadd(aRegQA1,{"NB5429", " 120", " 0,74", 22.99, 22.96})
Aadd(aRegQA1,{"NB5429", " 120", " 0,75", 22.69, 22.65})
Aadd(aRegQA1,{"NB5429", " 120", " 0,76", 22.39, 22.36})
Aadd(aRegQA1,{"NB5429", " 120", " 0,77", 22.09, 22.06})
Aadd(aRegQA1,{"NB5429", " 120", " 0,78", 21.79, 22.77})
Aadd(aRegQA1,{"NB5429", " 120", " 0,79", 21.50, 21.48})
Aadd(aRegQA1,{"NB5429", " 120", " 0,80", 21.21, 21.19})
Aadd(aRegQA1,{"NB5429", " 120", " 0,81", 20.92, 20.90})
Aadd(aRegQA1,{"NB5429", " 120", " 0,82", 20.63, 20.61})
Aadd(aRegQA1,{"NB5429", " 120", " 0,83", 20.35, 20.33})
Aadd(aRegQA1,{"NB5429", " 120", " 0,84", 20.06, 20.05})
Aadd(aRegQA1,{"NB5429", " 120", " 0,85", 19.78, 19.77})
Aadd(aRegQA1,{"NB5429", " 120", " 0,86", 19.51, 17.49})
Aadd(aRegQA1,{"NB5429", " 120", " 0,87", 19.25, 19.21})
Aadd(aRegQA1,{"NB5429", " 120", " 0,88", 18.96, 18.94})
Aadd(aRegQA1,{"NB5429", " 120", " 0,89", 18.69, 18.67})
Aadd(aRegQA1,{"NB5429", " 120", " 0,90", 18.42, 18.41})
Aadd(aRegQA1,{"NB5429", " 120", " 0,91", 18.15, 18.14})
Aadd(aRegQA1,{"NB5429", " 120", " 0,92", 17.89, 17.88})
Aadd(aRegQA1,{"NB5429", " 120", " 0,93", 17.63, 17.62})
Aadd(aRegQA1,{"NB5429", " 120", " 0,94", 17.37, 17.36})
Aadd(aRegQA1,{"NB5429", " 120", " 0,95", 17.11, 17.11})
Aadd(aRegQA1,{"NB5429", " 120", " 0,96", 16.86, 16.85})
Aadd(aRegQA1,{"NB5429", " 120", " 0,97", 16.61, 16.60})
Aadd(aRegQA1,{"NB5429", " 120", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", " 120", " 0,99", 16.11, 16.10})
Aadd(aRegQA1,{"NB5429", " 120", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", " 120", " 1,01", 15.62, 15.62})
Aadd(aRegQA1,{"NB5429", " 120", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", " 120", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", " 120", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", " 120", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", " 120", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", " 120", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", " 120", " 1,08", 14.00, 14.01})
Aadd(aRegQA1,{"NB5429", " 120", " 1,09", 13.77, 13.79})
Aadd(aRegQA1,{"NB5429", " 120", " 1,10", 13.55, 13.57})
Aadd(aRegQA1,{"NB5429", " 120", " 1,11", 13.34, 13.35})
Aadd(aRegQA1,{"NB5429", " 120", " 1,12", 13.12, 13.14})
Aadd(aRegQA1,{"NB5429", " 120", " 1,13", 12.91, 12.92})
Aadd(aRegQA1,{"NB5429", " 120", " 1,14", 12.70, 12.71})
Aadd(aRegQA1,{"NB5429", " 120", " 1,15", 12.49, 12.51})
Aadd(aRegQA1,{"NB5429", " 120", " 1,16", 12.28, 12.30})
Aadd(aRegQA1,{"NB5429", " 120", " 1,17", 12.08, 12.10})
Aadd(aRegQA1,{"NB5429", " 120", " 1,18", 11.88, 11.90})
Aadd(aRegQA1,{"NB5429", " 120", " 1,19", 11.68, 11.70})
Aadd(aRegQA1,{"NB5429", " 120", " 1,20", 11.48, 11.51})
Aadd(aRegQA1,{"NB5429", " 120", " 1,21", 11.29, 11.31})
Aadd(aRegQA1,{"NB5429", " 120", " 1,22", 11.09, 11.12})
Aadd(aRegQA1,{"NB5429", " 120", " 1,23", 10.91, 10.93})
Aadd(aRegQA1,{"NB5429", " 120", " 1,24", 10.72, 10.75})
Aadd(aRegQA1,{"NB5429", " 120", " 1,25", 10.53, 10.56})
Aadd(aRegQA1,{"NB5429", " 120", " 1,26", 10.35, 10.38})
Aadd(aRegQA1,{"NB5429", " 120", " 1,27", 10.17, 10.20})
Aadd(aRegQA1,{"NB5429", " 120", " 1,28",  9.99, 10.03})
Aadd(aRegQA1,{"NB5429", " 120", " 1,29",  9.82,  9.85})
Aadd(aRegQA1,{"NB5429", " 120", " 1,30",  9.64,  9.68})
Aadd(aRegQA1,{"NB5429", " 120", " 1,31",  9.47,  9.51})
Aadd(aRegQA1,{"NB5429", " 120", " 1,32",  9.30,  9.34})
Aadd(aRegQA1,{"NB5429", " 120", " 1,33",  9.14,  9.18})
Aadd(aRegQA1,{"NB5429", " 120", " 1,34",  8.97,  9.01})
Aadd(aRegQA1,{"NB5429", " 120", " 1,35",  8.81,  8.85})
Aadd(aRegQA1,{"NB5429", " 120", " 1,36",  8.65,  8.69})
Aadd(aRegQA1,{"NB5429", " 120", " 1,37",  8.49,  8.53})
Aadd(aRegQA1,{"NB5429", " 120", " 1,38",  8.34,  8.38})
Aadd(aRegQA1,{"NB5429", " 120", " 1,39",  8.18,  8.23})
Aadd(aRegQA1,{"NB5429", " 120", " 1,40",  8.03,  8.08})
Aadd(aRegQA1,{"NB5429", " 120", " 1,41",  7.88,  7.93})
Aadd(aRegQA1,{"NB5429", " 120", " 1,42",  7.73,  7.78})
Aadd(aRegQA1,{"NB5429", " 120", " 1,43",  7.59,  7.64})
Aadd(aRegQA1,{"NB5429", " 120", " 1,44",  7.45,  7.49})
Aadd(aRegQA1,{"NB5429", " 120", " 1,45",  7.30,  7.35})
Aadd(aRegQA1,{"NB5429", " 120", " 1,46",  7.17,  7.21})
Aadd(aRegQA1,{"NB5429", " 120", " 1,47",  7.03,  7.08})
Aadd(aRegQA1,{"NB5429", " 120", " 1,48",  6.89,  6.94})
Aadd(aRegQA1,{"NB5429", " 120", " 1,49",  6.76,  6.81})
Aadd(aRegQA1,{"NB5429", " 120", " 1,50",  6.63,  6.68})
Aadd(aRegQA1,{"NB5429", " 120", " 1,51",  6.50,  6.55})
Aadd(aRegQA1,{"NB5429", " 120", " 1,52",  6.37,  6.43})
Aadd(aRegQA1,{"NB5429", " 120", " 1,53",  6.25,  6.30})
Aadd(aRegQA1,{"NB5429", " 120", " 1,54",  6.12,  6.18})
Aadd(aRegQA1,{"NB5429", " 120", " 1,55",  6.00,  6.06})
Aadd(aRegQA1,{"NB5429", " 120", " 1,56",  5.88,  5.94})
Aadd(aRegQA1,{"NB5429", " 120", " 1,57",  5.76,  5.82})
Aadd(aRegQA1,{"NB5429", " 120", " 1,58",  5.65,  5.71})
Aadd(aRegQA1,{"NB5429", " 120", " 1,59",  5.53,  5.59})
Aadd(aRegQA1,{"NB5429", " 120", " 1,60",  5.42,  5.48})
Aadd(aRegQA1,{"NB5429", " 120", " 1,61",  5.31,  5.37})
Aadd(aRegQA1,{"NB5429", " 120", " 1,62",  5.20,  5.26})
Aadd(aRegQA1,{"NB5429", " 120", " 1,63",  5.07,  5.16})
Aadd(aRegQA1,{"NB5429", " 120", " 1,64",  4.97,  5.05})
Aadd(aRegQA1,{"NB5429", " 120", " 1,65",  4.88,  4.95})
Aadd(aRegQA1,{"NB5429", " 120", " 1,66",  4.78,  4.85})
Aadd(aRegQA1,{"NB5429", " 120", " 1,67",  4.68,  4.75})
Aadd(aRegQA1,{"NB5429", " 120", " 1,68",  4.58,  4.65})
Aadd(aRegQA1,{"NB5429", " 120", " 1,69",  4.48,  4.55})
Aadd(aRegQA1,{"NB5429", " 120", " 1,70",  4.39,  4.46})
Aadd(aRegQA1,{"NB5429", " 120", " 1,71",  4.30,  4.36})
Aadd(aRegQA1,{"NB5429", " 120", " 1,72",  4.20,  4.27})
Aadd(aRegQA1,{"NB5429", " 120", " 1,73",  4.11,  4.18})
Aadd(aRegQA1,{"NB5429", " 120", " 1,74",  4.02,  4.09})
Aadd(aRegQA1,{"NB5429", " 120", " 1,75",  3.94,  4.01})
Aadd(aRegQA1,{"NB5429", " 120", " 1,76",  3.85,  3.98})
Aadd(aRegQA1,{"NB5429", " 120", " 1,77",  3.77,  3.84})
Aadd(aRegQA1,{"NB5429", " 120", " 1,78",  3.68,  3.75})
Aadd(aRegQA1,{"NB5429", " 120", " 1,79",  3.59,  3.67})
Aadd(aRegQA1,{"NB5429", " 120", " 1,80",  3.52,  3.59})
Aadd(aRegQA1,{"NB5429", " 120", " 1,81",  3.44,  3.51})
Aadd(aRegQA1,{"NB5429", " 120", " 1,82",  3.36,  3.44})
Aadd(aRegQA1,{"NB5429", " 120", " 1,83",  3.29,  3.36})
Aadd(aRegQA1,{"NB5429", " 120", " 1,84",  3.22,  3.29})
Aadd(aRegQA1,{"NB5429", " 120", " 1,85",  3.14,  3.22})
Aadd(aRegQA1,{"NB5429", " 120", " 1,86",  3.07,  3.14})
Aadd(aRegQA1,{"NB5429", " 120", " 1,87",  3.00,  3.07})
Aadd(aRegQA1,{"NB5429", " 120", " 1,88",  2.93,  3.01})
Aadd(aRegQA1,{"NB5429", " 120", " 1,89",  2.86,  2.94})
Aadd(aRegQA1,{"NB5429", " 120", " 1,90",  2.80,  2.87})
Aadd(aRegQA1,{"NB5429", " 120", " 1,91",  2.73,  2.81})
Aadd(aRegQA1,{"NB5429", " 120", " 1,92",  2.67,  2.74})
Aadd(aRegQA1,{"NB5429", " 120", " 1,93",  2.61,  2.68})
Aadd(aRegQA1,{"NB5429", " 120", " 1,94",  2.55,  2.62})
Aadd(aRegQA1,{"NB5429", " 120", " 1,95",  2.49,  2.56})
Aadd(aRegQA1,{"NB5429", " 120", " 1,96",  2.43,  2.50})
Aadd(aRegQA1,{"NB5429", " 120", " 1,97",  2.37,  2.44})
Aadd(aRegQA1,{"NB5429", " 120", " 1,98",  2.31,  2.39})
Aadd(aRegQA1,{"NB5429", " 120", " 1,99",  2.26,  2.33})
Aadd(aRegQA1,{"NB5429", " 120", " 2,00",  2.20,  2.27})
Aadd(aRegQA1,{"NB5429", " 120", " 2,01",  2.15,  2.22})
Aadd(aRegQA1,{"NB5429", " 120", " 2,02",  2.10,  2.17})
Aadd(aRegQA1,{"NB5429", " 120", " 2,03",  2.05,  2.12})
Aadd(aRegQA1,{"NB5429", " 120", " 2,04",  2.00,  2.07})
Aadd(aRegQA1,{"NB5429", " 120", " 2,05",  1.95,  2.02})
Aadd(aRegQA1,{"NB5429", " 120", " 2,06",  1.90,  1.97})
Aadd(aRegQA1,{"NB5429", " 120", " 2,07",  1.85,  1.92})
Aadd(aRegQA1,{"NB5429", " 120", " 2,08",  1.80,  1.88})
Aadd(aRegQA1,{"NB5429", " 120", " 2,09",  1.76,  1.83})
Aadd(aRegQA1,{"NB5429", " 120", " 2,10",  1.72,  1.79})
Aadd(aRegQA1,{"NB5429", " 120", " 2,11",  1.67,  1.74})
Aadd(aRegQA1,{"NB5429", " 120", " 2,12",  1.63,  1.70})
Aadd(aRegQA1,{"NB5429", " 120", " 2,13",  1.59,  1.66})
Aadd(aRegQA1,{"NB5429", " 120", " 2,14",  1.55,  1.62})
Aadd(aRegQA1,{"NB5429", " 120", " 2,15",  1.51,  1.58})
Aadd(aRegQA1,{"NB5429", " 120", " 2,16",  1.47,  1.54})
Aadd(aRegQA1,{"NB5429", " 120", " 2,17",  1.43,  1.50})
Aadd(aRegQA1,{"NB5429", " 120", " 2,18",  1.40,  1.46})
Aadd(aRegQA1,{"NB5429", " 120", " 2,19",  1.36,  1.43})
Aadd(aRegQA1,{"NB5429", " 120", " 2,20",  1.32,  1.39})
Aadd(aRegQA1,{"NB5429", " 120", " 2,21",  1.20,  1.36})
Aadd(aRegQA1,{"NB5429", " 120", " 2,22",  1.26,  1.32})
Aadd(aRegQA1,{"NB5429", " 120", " 2,23",  1.22,  1.29})
Aadd(aRegQA1,{"NB5429", " 120", " 2,24",  1.19,  1.25})
Aadd(aRegQA1,{"NB5429", " 120", " 2,25",  1.16,  1.22})
Aadd(aRegQA1,{"NB5429", " 120", " 2,26",  1.13,  1.19})
Aadd(aRegQA1,{"NB5429", " 120", " 2,27",  1.10,  1.16})
Aadd(aRegQA1,{"NB5429", " 120", " 2,28",  1.06,  1.13})
Aadd(aRegQA1,{"NB5429", " 120", " 2,29",  1.04,  1.10})
Aadd(aRegQA1,{"NB5429", " 120", " 2,30",  1.01,  1.07})
Aadd(aRegQA1,{"NB5429", " 120", " 2,31",  0.98,  1.04})
Aadd(aRegQA1,{"NB5429", " 120", " 2,32",  0.96,  1.02})
Aadd(aRegQA1,{"NB5429", " 120", " 2,33",  0.93,  0.99})
Aadd(aRegQA1,{"NB5429", " 120", " 2,34",  0.91,  0.96})
Aadd(aRegQA1,{"NB5429", " 120", " 2,35",  0.88,  0.94})
Aadd(aRegQA1,{"NB5429", " 120", " 2,36",  0.86,  0.91})
Aadd(aRegQA1,{"NB5429", " 120", " 2,37",  0.83,  0.89})
Aadd(aRegQA1,{"NB5429", " 120", " 2,38",  0.81,  0.87})
Aadd(aRegQA1,{"NB5429", " 120", " 2,39",  0.79,  0.84})
Aadd(aRegQA1,{"NB5429", " 120", " 2,40",  0.77,  0.82})
Aadd(aRegQA1,{"NB5429", " 120", " 2,41",  0.74,  0.80})
Aadd(aRegQA1,{"NB5429", " 120", " 2,42",  0.72,  0.78})
Aadd(aRegQA1,{"NB5429", " 120", " 2,43",  0.70,  0.75})
Aadd(aRegQA1,{"NB5429", " 120", " 2,44",  0.68,  0.73})
Aadd(aRegQA1,{"NB5429", " 120", " 2,45",  0.66,  0.71})
Aadd(aRegQA1,{"NB5429", " 120", " 2,46",  0.64,  0.69})
Aadd(aRegQA1,{"NB5429", " 120", " 2,47",  0.63,  0.68})
Aadd(aRegQA1,{"NB5429", " 120", " 2,48",  0.61,  0.66})
Aadd(aRegQA1,{"NB5429", " 120", " 2,49",  0.59,  0.64})
Aadd(aRegQA1,{"NB5429", " 120", " 2,50",  0.57,  0.62})
Aadd(aRegQA1,{"NB5429", " 120", " 2,51",  0.56,  0.60})
Aadd(aRegQA1,{"NB5429", " 120", " 2,52",  0.53,  0.59})
Aadd(aRegQA1,{"NB5429", " 120", " 2,53",  0.52,  0.57})
Aadd(aRegQA1,{"NB5429", " 120", " 2,54",  0.51,  0.55})
Aadd(aRegQA1,{"NB5429", " 120", " 2,55",  0.49,  0.54})
Aadd(aRegQA1,{"NB5429", " 120", " 2,56",  0.48,  0.52})
Aadd(aRegQA1,{"NB5429", " 120", " 2,57",  0.46,  0.51})
Aadd(aRegQA1,{"NB5429", " 120", " 2,58",  0.45,  0.49})
Aadd(aRegQA1,{"NB5429", " 120", " 2,59",  0.44,  0.48})
Aadd(aRegQA1,{"NB5429", " 120", " 2,60",  0.42,  0.47})
Aadd(aRegQA1,{"NB5429", " 120", " 2,61",  0.41,  0.45})
Aadd(aRegQA1,{"NB5429", " 120", " 2,62",  0.40,  0.44})
Aadd(aRegQA1,{"NB5429", " 120", " 2,63",  0.39,  0.43})
Aadd(aRegQA1,{"NB5429", " 120", " 2,64",  0.37,  0.41})
Aadd(aRegQA1,{"NB5429", " 120", " 2,65",  0.36,  0.40})
Aadd(aRegQA1,{"NB5429", " 120", " 2,66",  0.35,  0.39})
Aadd(aRegQA1,{"NB5429", " 120", " 2,67",  0.34,  0.38})
Aadd(aRegQA1,{"NB5429", " 120", " 2,68",  0.33,  0.37})
Aadd(aRegQA1,{"NB5429", " 120", " 2,69",  0.32,  0.36})
Aadd(aRegQA1,{"NB5429", " 120", " 2,70",  0.31,  0.35})
Aadd(aRegQA1,{"NB5429", " 120", " 2,71",  0.30,  0.34})
Aadd(aRegQA1,{"NB5429", " 120", " 2,72",  0.29,  0.33})
Aadd(aRegQA1,{"NB5429", " 120", " 2,73",  0.28,  0.32})
Aadd(aRegQA1,{"NB5429", " 120", " 2,74",  0.27,  0.31})
Aadd(aRegQA1,{"NB5429", " 120", " 2,75",  0.26,  0.30})
Aadd(aRegQA1,{"NB5429", " 120", " 2,76",  0.25,  0.29})
Aadd(aRegQA1,{"NB5429", " 120", " 2,77",  0.24,  0.28})
Aadd(aRegQA1,{"NB5429", " 120", " 2,78",  0.23,  0.27})
Aadd(aRegQA1,{"NB5429", " 120", " 2,79",  0.23,  0.26})
Aadd(aRegQA1,{"NB5429", " 120", " 2,80",  0.22,  0.26})
Aadd(aRegQA1,{"NB5429", " 120", " 2,81",  0.21,  0.25})
Aadd(aRegQA1,{"NB5429", " 120", " 2,82",  0.21,  0.24})
Aadd(aRegQA1,{"NB5429", " 120", " 2,83",  0.20,  0.23})
Aadd(aRegQA1,{"NB5429", " 120", " 2,84",  0.20,  0.23})
Aadd(aRegQA1,{"NB5429", " 120", " 2,85",  0.19,  0.22})
Aadd(aRegQA1,{"NB5429", " 120", " 2,86",  0.19,  0.21})
Aadd(aRegQA1,{"NB5429", " 120", " 2,87",  0.18,  0.21})
Aadd(aRegQA1,{"NB5429", " 120", " 2,88",  0.17,  0.20})
Aadd(aRegQA1,{"NB5429", " 120", " 2,89",  0.17,  0.19})
Aadd(aRegQA1,{"NB5429", " 120", " 2,90",  0.16,  0.19})
Aadd(aRegQA1,{"NB5429", " 120", " 2,91",  0.16,  0.18})
Aadd(aRegQA1,{"NB5429", " 120", " 2,92",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", " 120", " 2,93",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", " 120", " 2,94",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", " 120", " 2,95",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", " 120", " 2,96",  0.13,  0.15})
Aadd(aRegQA1,{"NB5429", " 120", " 2,97",  0.12,  0.15})
Aadd(aRegQA1,{"NB5429", " 120", " 2,98",  0.12,  0.14})
Aadd(aRegQA1,{"NB5429", " 120", " 2,99",  0.12,  0.14})
Aadd(aRegQA1,{"NB5429", " 120", " 3,00",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", " 120", " 3,01",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", " 120", " 3,02",  0.10,  0.13})
Aadd(aRegQA1,{"NB5429", " 120", " 3,03",  0.10,  0.12})
Aadd(aRegQA1,{"NB5429", " 120", " 3,04",  0.10,  0.12})
Aadd(aRegQA1,{"NB5429", " 120", " 3,05",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", " 120", " 3,06",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", " 120", " 3,07",  0.09,  0.11})
Aadd(aRegQA1,{"NB5429", " 120", " 3,08",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", " 120", " 3,09",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", " 120", " 3,10",  0.08,  0.10})
Aadd(aRegQA1,{"NB5429", " 120", " 3,11",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", " 120", " 3,12",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", " 120", " 3,13",  0.07,  0.09})
Aadd(aRegQA1,{"NB5429", " 120", " 3,14",  0.07,  0.08})
Aadd(aRegQA1,{"NB5429", " 120", " 3,15",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", " 120", " 3,16",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", " 120", " 3,17",  0.06,  0.08})
Aadd(aRegQA1,{"NB5429", " 120", " 3,18",  0.06,  0.07})
Aadd(aRegQA1,{"NB5429", " 120", " 3,19",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", " 120", " 3,20",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", " 120", " 3,21",  0.05,  0.07})
Aadd(aRegQA1,{"NB5429", " 120", " 3,22",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", " 120", " 3,23",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 120", " 3,24",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 120", " 3,25",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 120", " 3,26",  0.04,  0.06})
Aadd(aRegQA1,{"NB5429", " 120", " 3,27",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 120", " 3,28",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 120", " 3,29",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 120", " 3,30",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 120", " 3,31",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 120", " 3,32",  0.04,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,33",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,34",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,35",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,36",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,37",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,38",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 120", " 3,39",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,40",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,41",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,42",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,43",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,44",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,45",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,46",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,47",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,48",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 120", " 3,49",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,50",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,51",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,52",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,53",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,54",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,55",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,56",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 120", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,64",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,65",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,66",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,67",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,68",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,69",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,70",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,71",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,72",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,73",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,74",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,75",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,76",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,77",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,78",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,79",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,80",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,81",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,82",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,83",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,84",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 120", " 3,89",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 0,00", 50.00, 50.00})
Aadd(aRegQA1,{"NB5429", " 140", " 0,10", 46.02, 46.02})
Aadd(aRegQA1,{"NB5429", " 140", " 0,20", 42.08, 42.07})
Aadd(aRegQA1,{"NB5429", " 140", " 0,30", 38.22, 38.21})
Aadd(aRegQA1,{"NB5429", " 140", " 0,31", 37.84, 37.83})
Aadd(aRegQA1,{"NB5429", " 140", " 0,32", 37.46, 37.45})
Aadd(aRegQA1,{"NB5429", " 140", " 0,33", 37.08, 37.07})
Aadd(aRegQA1,{"NB5429", " 140", " 0,34", 36.71, 36.69})
Aadd(aRegQA1,{"NB5429", " 140", " 0,35", 36.33, 36.32})
Aadd(aRegQA1,{"NB5429", " 140", " 0,36", 35.96, 35.94})
Aadd(aRegQA1,{"NB5429", " 140", " 0,37", 35.58, 35.57})
Aadd(aRegQA1,{"NB5429", " 140", " 0,38", 35.21, 35.20})
Aadd(aRegQA1,{"NB5429", " 140", " 0,39", 34.84, 34.83})
Aadd(aRegQA1,{"NB5429", " 140", " 0,40", 34.47, 34.46})
Aadd(aRegQA1,{"NB5429", " 140", " 0,41", 34.10, 34.09})
Aadd(aRegQA1,{"NB5429", " 140", " 0,42", 33.74, 33.72})
Aadd(aRegQA1,{"NB5429", " 140", " 0,43", 33.37, 33.36})
Aadd(aRegQA1,{"NB5429", " 140", " 0,44", 33.01, 33.00})
Aadd(aRegQA1,{"NB5429", " 140", " 0,45", 32.65, 32.64})
Aadd(aRegQA1,{"NB5429", " 140", " 0,46", 32.29, 32.28})
Aadd(aRegQA1,{"NB5429", " 140", " 0,47", 31.93, 31.92})
Aadd(aRegQA1,{"NB5429", " 140", " 0,48", 31.58, 31.56})
Aadd(aRegQA1,{"NB5429", " 140", " 0,49", 31.22, 31.21})
Aadd(aRegQA1,{"NB5429", " 140", " 0,50", 30.87, 30.85})
Aadd(aRegQA1,{"NB5429", " 140", " 0,51", 30.52, 30.50})
Aadd(aRegQA1,{"NB5429", " 140", " 0,52", 30.17, 30.15})
Aadd(aRegQA1,{"NB5429", " 140", " 0,53", 29.82, 29.81})
Aadd(aRegQA1,{"NB5429", " 140", " 0,54", 29.48, 29.46})
Aadd(aRegQA1,{"NB5429", " 140", " 0,55", 29.13, 29.12})
Aadd(aRegQA1,{"NB5429", " 140", " 0,56", 28.79, 28.77})
Aadd(aRegQA1,{"NB5429", " 140", " 0,57", 28.45, 28.43})
Aadd(aRegQA1,{"NB5429", " 140", " 0,58", 28.11, 28.10})
Aadd(aRegQA1,{"NB5429", " 140", " 0,59", 27.77, 27.76})
Aadd(aRegQA1,{"NB5429", " 140", " 0,60", 27.44, 27.43})
Aadd(aRegQA1,{"NB5429", " 140", " 0,61", 27.11, 27.09})
Aadd(aRegQA1,{"NB5429", " 140", " 0,62", 26.78, 26.76})
Aadd(aRegQA1,{"NB5429", " 140", " 0,63", 26.45, 26.43})
Aadd(aRegQA1,{"NB5429", " 140", " 0,64", 26.12, 26.11})
Aadd(aRegQA1,{"NB5429", " 140", " 0,65", 25.80, 25.78})
Aadd(aRegQA1,{"NB5429", " 140", " 0,66", 25.48, 25.46})
Aadd(aRegQA1,{"NB5429", " 140", " 0,67", 25.16, 25.14})
Aadd(aRegQA1,{"NB5429", " 140", " 0,68", 24.84, 24.83})
Aadd(aRegQA1,{"NB5429", " 140", " 0,69", 24.52, 24.51})
Aadd(aRegQA1,{"NB5429", " 140", " 0,70", 24.21, 24.20})
Aadd(aRegQA1,{"NB5429", " 140", " 0,71", 23.90, 23.89})
Aadd(aRegQA1,{"NB5429", " 140", " 0,72", 23.59, 23.58})
Aadd(aRegQA1,{"NB5429", " 140", " 0,73", 23.28, 23.27})
Aadd(aRegQA1,{"NB5429", " 140", " 0,74", 22.96, 22.96})
Aadd(aRegQA1,{"NB5429", " 140", " 0,75", 22.67, 22.65})
Aadd(aRegQA1,{"NB5429", " 140", " 0,76", 22.37, 22.36})
Aadd(aRegQA1,{"NB5429", " 140", " 0,77", 22.08, 22.06})
Aadd(aRegQA1,{"NB5429", " 140", " 0,78", 21.78, 22.77})
Aadd(aRegQA1,{"NB5429", " 140", " 0,79", 21.49, 21.48})
Aadd(aRegQA1,{"NB5429", " 140", " 0,80", 21.20, 21.19})
Aadd(aRegQA1,{"NB5429", " 140", " 0,81", 20.91, 20.90})
Aadd(aRegQA1,{"NB5429", " 140", " 0,82", 20.62, 20.61})
Aadd(aRegQA1,{"NB5429", " 140", " 0,83", 20.34, 20.33})
Aadd(aRegQA1,{"NB5429", " 140", " 0,84", 20.05, 20.05})
Aadd(aRegQA1,{"NB5429", " 140", " 0,85", 19.77, 19.77})
Aadd(aRegQA1,{"NB5429", " 140", " 0,86", 19.50, 17.49})
Aadd(aRegQA1,{"NB5429", " 140", " 0,87", 19.22, 19.21})
Aadd(aRegQA1,{"NB5429", " 140", " 0,88", 18.95, 18.94})
Aadd(aRegQA1,{"NB5429", " 140", " 0,89", 18.63, 18.67})
Aadd(aRegQA1,{"NB5429", " 140", " 0,90", 18.41, 18.41})
Aadd(aRegQA1,{"NB5429", " 140", " 0,91", 18.15, 18.14})
Aadd(aRegQA1,{"NB5429", " 140", " 0,92", 17.86, 17.88})
Aadd(aRegQA1,{"NB5429", " 140", " 0,93", 17.62, 17.62})
Aadd(aRegQA1,{"NB5429", " 140", " 0,94", 17.36, 17.36})
Aadd(aRegQA1,{"NB5429", " 140", " 0,95", 17.11, 17.11})
Aadd(aRegQA1,{"NB5429", " 140", " 0,96", 16.85, 16.85})
Aadd(aRegQA1,{"NB5429", " 140", " 0,97", 16.60, 16.60})
Aadd(aRegQA1,{"NB5429", " 140", " 0,98", 16.36, 16.30})
Aadd(aRegQA1,{"NB5429", " 140", " 0,99", 16.11, 16.10})
Aadd(aRegQA1,{"NB5429", " 140", " 1,00", 15.87, 15.81})
Aadd(aRegQA1,{"NB5429", " 140", " 1,01", 15.62, 15.62})
Aadd(aRegQA1,{"NB5429", " 140", " 1,02", 15.38, 15.38})
Aadd(aRegQA1,{"NB5429", " 140", " 1,03", 15.15, 15.15})
Aadd(aRegQA1,{"NB5429", " 140", " 1,04", 14.91, 14.92})
Aadd(aRegQA1,{"NB5429", " 140", " 1,05", 14.68, 14.69})
Aadd(aRegQA1,{"NB5429", " 140", " 1,06", 14.45, 14.46})
Aadd(aRegQA1,{"NB5429", " 140", " 1,07", 14.22, 14.23})
Aadd(aRegQA1,{"NB5429", " 140", " 1,08", 14.00, 14.01})
Aadd(aRegQA1,{"NB5429", " 140", " 1,09", 13.78, 13.79})
Aadd(aRegQA1,{"NB5429", " 140", " 1,10", 13.56, 13.57})
Aadd(aRegQA1,{"NB5429", " 140", " 1,11", 13.34, 13.35})
Aadd(aRegQA1,{"NB5429", " 140", " 1,12", 13.13, 13.14})
Aadd(aRegQA1,{"NB5429", " 140", " 1,13", 12.92, 12.92})
Aadd(aRegQA1,{"NB5429", " 140", " 1,14", 12.70, 12.71})
Aadd(aRegQA1,{"NB5429", " 140", " 1,15", 12.50, 12.51})
Aadd(aRegQA1,{"NB5429", " 140", " 1,16", 12.29, 12.30})
Aadd(aRegQA1,{"NB5429", " 140", " 1,17", 12.09, 12.10})
Aadd(aRegQA1,{"NB5429", " 140", " 1,18", 11.89, 11.90})
Aadd(aRegQA1,{"NB5429", " 140", " 1,19", 11.69, 11.70})
Aadd(aRegQA1,{"NB5429", " 140", " 1,20", 11.49, 11.51})
Aadd(aRegQA1,{"NB5429", " 140", " 1,21", 11.30, 11.31})
Aadd(aRegQA1,{"NB5429", " 140", " 1,22", 11.11, 11.12})
Aadd(aRegQA1,{"NB5429", " 140", " 1,23", 10.92, 10.93})
Aadd(aRegQA1,{"NB5429", " 140", " 1,24", 10.73, 10.75})
Aadd(aRegQA1,{"NB5429", " 140", " 1,25", 10.55, 10.56})
Aadd(aRegQA1,{"NB5429", " 140", " 1,26", 10.37, 10.38})
Aadd(aRegQA1,{"NB5429", " 140", " 1,27", 10.19, 10.20})
Aadd(aRegQA1,{"NB5429", " 140", " 1,28", 10.01, 10.03})
Aadd(aRegQA1,{"NB5429", " 140", " 1,29",  9.83,  9.85})
Aadd(aRegQA1,{"NB5429", " 140", " 1,30",  9.66,  9.68})
Aadd(aRegQA1,{"NB5429", " 140", " 1,31",  9.49,  9.51})
Aadd(aRegQA1,{"NB5429", " 140", " 1,32",  9.32,  9.34})
Aadd(aRegQA1,{"NB5429", " 140", " 1,33",  9.15,  9.18})
Aadd(aRegQA1,{"NB5429", " 140", " 1,34",  8.99,  9.01})
Aadd(aRegQA1,{"NB5429", " 140", " 1,35",  8.83,  8.85})
Aadd(aRegQA1,{"NB5429", " 140", " 1,36",  8.67,  8.69})
Aadd(aRegQA1,{"NB5429", " 140", " 1,37",  8.51,  8.53})
Aadd(aRegQA1,{"NB5429", " 140", " 1,38",  8.35,  8.38})
Aadd(aRegQA1,{"NB5429", " 140", " 1,39",  8.20,  8.23})
Aadd(aRegQA1,{"NB5429", " 140", " 1,40",  8.05,  8.08})
Aadd(aRegQA1,{"NB5429", " 140", " 1,41",  7.90,  7.93})
Aadd(aRegQA1,{"NB5429", " 140", " 1,42",  7.75,  7.78})
Aadd(aRegQA1,{"NB5429", " 140", " 1,43",  7.61,  7.64})
Aadd(aRegQA1,{"NB5429", " 140", " 1,44",  7.47,  7.49})
Aadd(aRegQA1,{"NB5429", " 140", " 1,45",  7.32,  7.35})
Aadd(aRegQA1,{"NB5429", " 140", " 1,46",  7.19,  7.21})
Aadd(aRegQA1,{"NB5429", " 140", " 1,47",  7.05,  7.08})
Aadd(aRegQA1,{"NB5429", " 140", " 1,48",  6.91,  6.94})
Aadd(aRegQA1,{"NB5429", " 140", " 1,49",  6.78,  6.81})
Aadd(aRegQA1,{"NB5429", " 140", " 1,50",  6.65,  6.68})
Aadd(aRegQA1,{"NB5429", " 140", " 1,51",  6.52,  6.55})
Aadd(aRegQA1,{"NB5429", " 140", " 1,52",  6.39,  6.43})
Aadd(aRegQA1,{"NB5429", " 140", " 1,53",  6.27,  6.30})
Aadd(aRegQA1,{"NB5429", " 140", " 1,54",  6.14,  6.18})
Aadd(aRegQA1,{"NB5429", " 140", " 1,55",  6.02,  6.06})
Aadd(aRegQA1,{"NB5429", " 140", " 1,56",  5.90,  5.94})
Aadd(aRegQA1,{"NB5429", " 140", " 1,57",  5.79,  5.82})
Aadd(aRegQA1,{"NB5429", " 140", " 1,58",  5.67,  5.71})
Aadd(aRegQA1,{"NB5429", " 140", " 1,59",  5.55,  5.59})
Aadd(aRegQA1,{"NB5429", " 140", " 1,60",  5.44,  5.48})
Aadd(aRegQA1,{"NB5429", " 140", " 1,61",  5.33,  5.37})
Aadd(aRegQA1,{"NB5429", " 140", " 1,62",  5.22,  5.26})
Aadd(aRegQA1,{"NB5429", " 140", " 1,63",  5.12,  5.16})
Aadd(aRegQA1,{"NB5429", " 140", " 1,64",  5.01,  5.05})
Aadd(aRegQA1,{"NB5429", " 140", " 1,65",  4.91,  4.95})
Aadd(aRegQA1,{"NB5429", " 140", " 1,66",  4.81,  4.85})
Aadd(aRegQA1,{"NB5429", " 140", " 1,67",  4.71,  4.75})
Aadd(aRegQA1,{"NB5429", " 140", " 1,68",  4.61,  4.65})
Aadd(aRegQA1,{"NB5429", " 140", " 1,69",  4.51,  4.55})
Aadd(aRegQA1,{"NB5429", " 140", " 1,70",  4.42,  4.46})
Aadd(aRegQA1,{"NB5429", " 140", " 1,71",  4.32,  4.36})
Aadd(aRegQA1,{"NB5429", " 140", " 1,72",  4.23,  4.27})
Aadd(aRegQA1,{"NB5429", " 140", " 1,73",  4.14,  4.18})
Aadd(aRegQA1,{"NB5429", " 140", " 1,74",  4.05,  4.09})
Aadd(aRegQA1,{"NB5429", " 140", " 1,75",  3.97,  4.01})
Aadd(aRegQA1,{"NB5429", " 140", " 1,76",  3.88,  3.98})
Aadd(aRegQA1,{"NB5429", " 140", " 1,77",  3.80,  3.84})
Aadd(aRegQA1,{"NB5429", " 140", " 1,78",  3.71,  3.75})
Aadd(aRegQA1,{"NB5429", " 140", " 1,79",  3.64,  3.67})
Aadd(aRegQA1,{"NB5429", " 140", " 1,80",  3.55,  3.59})
Aadd(aRegQA1,{"NB5429", " 140", " 1,81",  3.47,  3.51})
Aadd(aRegQA1,{"NB5429", " 140", " 1,82",  3.40,  3.44})
Aadd(aRegQA1,{"NB5429", " 140", " 1,83",  3.32,  3.36})
Aadd(aRegQA1,{"NB5429", " 140", " 1,84",  3.25,  3.29})
Aadd(aRegQA1,{"NB5429", " 140", " 1,85",  3.17,  3.22})
Aadd(aRegQA1,{"NB5429", " 140", " 1,86",  3.10,  3.14})
Aadd(aRegQA1,{"NB5429", " 140", " 1,87",  3.03,  3.07})
Aadd(aRegQA1,{"NB5429", " 140", " 1,88",  2.96,  3.01})
Aadd(aRegQA1,{"NB5429", " 140", " 1,89",  2.90,  2.94})
Aadd(aRegQA1,{"NB5429", " 140", " 1,90",  2.83,  2.87})
Aadd(aRegQA1,{"NB5429", " 140", " 1,91",  2.76,  2.81})
Aadd(aRegQA1,{"NB5429", " 140", " 1,92",  2.70,  2.74})
Aadd(aRegQA1,{"NB5429", " 140", " 1,93",  2.64,  2.68})
Aadd(aRegQA1,{"NB5429", " 140", " 1,94",  2.58,  2.62})
Aadd(aRegQA1,{"NB5429", " 140", " 1,95",  2.52,  2.56})
Aadd(aRegQA1,{"NB5429", " 140", " 1,96",  2.45,  2.50})
Aadd(aRegQA1,{"NB5429", " 140", " 1,97",  2.40,  2.44})
Aadd(aRegQA1,{"NB5429", " 140", " 1,98",  2.34,  2.39})
Aadd(aRegQA1,{"NB5429", " 140", " 1,99",  2.29,  2.33})
Aadd(aRegQA1,{"NB5429", " 140", " 2,00",  2.23,  2.27})
Aadd(aRegQA1,{"NB5429", " 140", " 2,01",  2.18,  2.22})
Aadd(aRegQA1,{"NB5429", " 140", " 2,02",  2.13,  2.17})
Aadd(aRegQA1,{"NB5429", " 140", " 2,03",  2.08,  2.12})
Aadd(aRegQA1,{"NB5429", " 140", " 2,04",  2.01,  2.07})
Aadd(aRegQA1,{"NB5429", " 140", " 2,05",  1.98,  2.02})
Aadd(aRegQA1,{"NB5429", " 140", " 2,06",  1.93,  1.97})
Aadd(aRegQA1,{"NB5429", " 140", " 2,07",  1.88,  1.92})
Aadd(aRegQA1,{"NB5429", " 140", " 2,08",  1.84,  1.88})
Aadd(aRegQA1,{"NB5429", " 140", " 2,09",  1.79,  1.83})
Aadd(aRegQA1,{"NB5429", " 140", " 2,10",  1.75,  1.79})
Aadd(aRegQA1,{"NB5429", " 140", " 2,11",  1.70,  1.74})
Aadd(aRegQA1,{"NB5429", " 140", " 2,12",  1.66,  1.70})
Aadd(aRegQA1,{"NB5429", " 140", " 2,13",  1.62,  1.66})
Aadd(aRegQA1,{"NB5429", " 140", " 2,14",  1.58,  1.62})
Aadd(aRegQA1,{"NB5429", " 140", " 2,15",  1.54,  1.58})
Aadd(aRegQA1,{"NB5429", " 140", " 2,16",  1.50,  1.54})
Aadd(aRegQA1,{"NB5429", " 140", " 2,17",  1.46,  1.50})
Aadd(aRegQA1,{"NB5429", " 140", " 2,18",  1.42,  1.46})
Aadd(aRegQA1,{"NB5429", " 140", " 2,19",  1.39,  1.43})
Aadd(aRegQA1,{"NB5429", " 140", " 2,20",  1.35,  1.39})
Aadd(aRegQA1,{"NB5429", " 140", " 2,21",  1.32,  1.36})
Aadd(aRegQA1,{"NB5429", " 140", " 2,22",  1.28,  1.32})
Aadd(aRegQA1,{"NB5429", " 140", " 2,23",  1.25,  1.29})
Aadd(aRegQA1,{"NB5429", " 140", " 2,24",  1.22,  1.25})
Aadd(aRegQA1,{"NB5429", " 140", " 2,25",  1.19,  1.22})
Aadd(aRegQA1,{"NB5429", " 140", " 2,26",  1.16,  1.19})
Aadd(aRegQA1,{"NB5429", " 140", " 2,27",  1.12,  1.16})
Aadd(aRegQA1,{"NB5429", " 140", " 2,28",  1.09,  1.13})
Aadd(aRegQA1,{"NB5429", " 140", " 2,29",  1.07,  1.10})
Aadd(aRegQA1,{"NB5429", " 140", " 2,30",  1.04,  1.07})
Aadd(aRegQA1,{"NB5429", " 140", " 2,31",  1.01,  1.04})
Aadd(aRegQA1,{"NB5429", " 140", " 2,32",  0.98,  1.02})
Aadd(aRegQA1,{"NB5429", " 140", " 2,33",  0.96,  0.99})
Aadd(aRegQA1,{"NB5429", " 140", " 2,34",  0.93,  0.96})
Aadd(aRegQA1,{"NB5429", " 140", " 2,35",  0.91,  0.94})
Aadd(aRegQA1,{"NB5429", " 140", " 2,36",  0.88,  0.91})
Aadd(aRegQA1,{"NB5429", " 140", " 2,37",  0.86,  0.89})
Aadd(aRegQA1,{"NB5429", " 140", " 2,38",  0.83,  0.87})
Aadd(aRegQA1,{"NB5429", " 140", " 2,39",  0.81,  0.84})
Aadd(aRegQA1,{"NB5429", " 140", " 2,40",  0.79,  0.82})
Aadd(aRegQA1,{"NB5429", " 140", " 2,41",  0.77,  0.80})
Aadd(aRegQA1,{"NB5429", " 140", " 2,42",  0.74,  0.78})
Aadd(aRegQA1,{"NB5429", " 140", " 2,43",  0.72,  0.75})
Aadd(aRegQA1,{"NB5429", " 140", " 2,44",  0.70,  0.73})
Aadd(aRegQA1,{"NB5429", " 140", " 2,45",  0.68,  0.71})
Aadd(aRegQA1,{"NB5429", " 140", " 2,46",  0.66,  0.69})
Aadd(aRegQA1,{"NB5429", " 140", " 2,47",  0.65,  0.68})
Aadd(aRegQA1,{"NB5429", " 140", " 2,48",  0.63,  0.66})
Aadd(aRegQA1,{"NB5429", " 140", " 2,49",  0.61,  0.64})
Aadd(aRegQA1,{"NB5429", " 140", " 2,50",  0.59,  0.62})
Aadd(aRegQA1,{"NB5429", " 140", " 2,51",  0.58,  0.60})
Aadd(aRegQA1,{"NB5429", " 140", " 2,52",  0.56,  0.59})
Aadd(aRegQA1,{"NB5429", " 140", " 2,53",  0.54,  0.57})
Aadd(aRegQA1,{"NB5429", " 140", " 2,54",  0.53,  0.55})
Aadd(aRegQA1,{"NB5429", " 140", " 2,55",  0.51,  0.54})
Aadd(aRegQA1,{"NB5429", " 140", " 2,56",  0.50,  0.52})
Aadd(aRegQA1,{"NB5429", " 140", " 2,57",  0.48,  0.51})
Aadd(aRegQA1,{"NB5429", " 140", " 2,58",  0.47,  0.49})
Aadd(aRegQA1,{"NB5429", " 140", " 2,59",  0.46,  0.48})
Aadd(aRegQA1,{"NB5429", " 140", " 2,60",  0.44,  0.47})
Aadd(aRegQA1,{"NB5429", " 140", " 2,61",  0.43,  0.45})
Aadd(aRegQA1,{"NB5429", " 140", " 2,62",  0.42,  0.44})
Aadd(aRegQA1,{"NB5429", " 140", " 2,63",  0.40,  0.43})
Aadd(aRegQA1,{"NB5429", " 140", " 2,64",  0.39,  0.41})
Aadd(aRegQA1,{"NB5429", " 140", " 2,65",  0.38,  0.40})
Aadd(aRegQA1,{"NB5429", " 140", " 2,66",  0.37,  0.39})
Aadd(aRegQA1,{"NB5429", " 140", " 2,67",  0.36,  0.38})
Aadd(aRegQA1,{"NB5429", " 140", " 2,68",  0.35,  0.37})
Aadd(aRegQA1,{"NB5429", " 140", " 2,69",  0.34,  0.36})
Aadd(aRegQA1,{"NB5429", " 140", " 2,70",  0.33,  0.35})
Aadd(aRegQA1,{"NB5429", " 140", " 2,71",  0.32,  0.34})
Aadd(aRegQA1,{"NB5429", " 140", " 2,72",  0.31,  0.33})
Aadd(aRegQA1,{"NB5429", " 140", " 2,73",  0.30,  0.32})
Aadd(aRegQA1,{"NB5429", " 140", " 2,74",  0.29,  0.31})
Aadd(aRegQA1,{"NB5429", " 140", " 2,75",  0.28,  0.30})
Aadd(aRegQA1,{"NB5429", " 140", " 2,76",  0.27,  0.29})
Aadd(aRegQA1,{"NB5429", " 140", " 2,77",  0.26,  0.28})
Aadd(aRegQA1,{"NB5429", " 140", " 2,78",  0.25,  0.27})
Aadd(aRegQA1,{"NB5429", " 140", " 2,79",  0.24,  0.26})
Aadd(aRegQA1,{"NB5429", " 140", " 2,80",  0.24,  0.26})
Aadd(aRegQA1,{"NB5429", " 140", " 2,81",  0.23,  0.25})
Aadd(aRegQA1,{"NB5429", " 140", " 2,82",  0.22,  0.24})
Aadd(aRegQA1,{"NB5429", " 140", " 2,83",  0.22,  0.23})
Aadd(aRegQA1,{"NB5429", " 140", " 2,84",  0.21,  0.23})
Aadd(aRegQA1,{"NB5429", " 140", " 2,85",  0.20,  0.22})
Aadd(aRegQA1,{"NB5429", " 140", " 2,86",  0.20,  0.21})
Aadd(aRegQA1,{"NB5429", " 140", " 2,87",  0.19,  0.21})
Aadd(aRegQA1,{"NB5429", " 140", " 2,88",  0.18,  0.20})
Aadd(aRegQA1,{"NB5429", " 140", " 2,89",  0.18,  0.19})
Aadd(aRegQA1,{"NB5429", " 140", " 2,90",  0.17,  0.19})
Aadd(aRegQA1,{"NB5429", " 140", " 2,91",  0.17,  0.18})
Aadd(aRegQA1,{"NB5429", " 140", " 2,92",  0.16,  0.17})
Aadd(aRegQA1,{"NB5429", " 140", " 2,93",  0.15,  0.17})
Aadd(aRegQA1,{"NB5429", " 140", " 2,94",  0.15,  0.16})
Aadd(aRegQA1,{"NB5429", " 140", " 2,95",  0.14,  0.16})
Aadd(aRegQA1,{"NB5429", " 140", " 2,96",  0.14,  0.15})
Aadd(aRegQA1,{"NB5429", " 140", " 2,97",  0.14,  0.15})
Aadd(aRegQA1,{"NB5429", " 140", " 2,98",  0.13,  0.14})
Aadd(aRegQA1,{"NB5429", " 140", " 2,99",  0.13,  0.14})
Aadd(aRegQA1,{"NB5429", " 140", " 3,00",  0.12,  0.13})
Aadd(aRegQA1,{"NB5429", " 140", " 3,01",  0.12,  0.13})
Aadd(aRegQA1,{"NB5429", " 140", " 3,02",  0.11,  0.13})
Aadd(aRegQA1,{"NB5429", " 140", " 3,03",  0.11,  0.12})
Aadd(aRegQA1,{"NB5429", " 140", " 3,04",  0.11,  0.12})
Aadd(aRegQA1,{"NB5429", " 140", " 3,05",  0.10,  0.11})
Aadd(aRegQA1,{"NB5429", " 140", " 3,06",  0.10,  0.11})
Aadd(aRegQA1,{"NB5429", " 140", " 3,07",  0.10,  0.11})
Aadd(aRegQA1,{"NB5429", " 140", " 3,08",  0.10,  0.10})
Aadd(aRegQA1,{"NB5429", " 140", " 3,09",  0.09,  0.10})
Aadd(aRegQA1,{"NB5429", " 140", " 3,10",  0.09,  0.10})
Aadd(aRegQA1,{"NB5429", " 140", " 3,11",  0.08,  0.09})
Aadd(aRegQA1,{"NB5429", " 140", " 3,12",  0.08,  0.09})
Aadd(aRegQA1,{"NB5429", " 140", " 3,13",  0.08,  0.09})
Aadd(aRegQA1,{"NB5429", " 140", " 3,14",  0.08,  0.08})
Aadd(aRegQA1,{"NB5429", " 140", " 3,15",  0.07,  0.08})
Aadd(aRegQA1,{"NB5429", " 140", " 3,16",  0.07,  0.08})
Aadd(aRegQA1,{"NB5429", " 140", " 3,17",  0.07,  0.08})
Aadd(aRegQA1,{"NB5429", " 140", " 3,18",  0.07,  0.07})
Aadd(aRegQA1,{"NB5429", " 140", " 3,19",  0.06,  0.07})
Aadd(aRegQA1,{"NB5429", " 140", " 3,20",  0.06,  0.07})
Aadd(aRegQA1,{"NB5429", " 140", " 3,21",  0.06,  0.07})
Aadd(aRegQA1,{"NB5429", " 140", " 3,22",  0.06,  0.06})
Aadd(aRegQA1,{"NB5429", " 140", " 3,23",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", " 140", " 3,24",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", " 140", " 3,25",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", " 140", " 3,26",  0.05,  0.06})
Aadd(aRegQA1,{"NB5429", " 140", " 3,27",  0.05,  0.05})
Aadd(aRegQA1,{"NB5429", " 140", " 3,28",  0.05,  0.05})
Aadd(aRegQA1,{"NB5429", " 140", " 3,29",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 140", " 3,30",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 140", " 3,31",  0.04,  0.05})
Aadd(aRegQA1,{"NB5429", " 140", " 3,32",  0.04,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,33",  0.04,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,34",  0.04,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,35",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,36",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,37",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,38",  0.03,  0.04})
Aadd(aRegQA1,{"NB5429", " 140", " 3,39",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,40",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,41",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,42",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,43",  0.03,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,44",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,45",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,46",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,47",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,48",  0.02,  0.03})
Aadd(aRegQA1,{"NB5429", " 140", " 3,49",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,50",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,51",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,52",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,53",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,54",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,55",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,56",  0.02,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,57",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,58",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,59",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,60",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,61",  0.01,  0.02})
Aadd(aRegQA1,{"NB5429", " 140", " 3,62",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,63",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,64",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,65",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,66",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,67",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,68",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,69",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,70",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,71",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,72",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,73",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,74",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,75",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,76",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,77",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,78",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,79",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,80",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,81",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,82",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,83",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,84",  0.01,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,85",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,86",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,87",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,88",  0.00,  0.01})
Aadd(aRegQA1,{"NB5429", " 140", " 3,89",  0.00,  0.01})

Return(aRegQA1)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuQS		≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Compatibiliza a Tabela de Tamanhos das Amostras utilizadas ≥±±
±±≥			 ≥ na QS9000												  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuQS()													  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuQS(lMigrador)
Local aRegQA7 := {}
Local nReg    := 0

Aadd(aRegQA7,{"0.010", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.010", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1250, "QS9000"})
Aadd(aRegQA7,{"0.015", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  800, "QS9000"})
Aadd(aRegQA7,{"0.015", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1200, "QS9000"})
Aadd(aRegQA7,{"0.025", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  500, "QS9000"})
Aadd(aRegQA7,{"0.025", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  750, "QS9000"})
Aadd(aRegQA7,{"0.025", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ", 1112, "QS9000"})
Aadd(aRegQA7,{"0.040", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  315, "QS9000"})
Aadd(aRegQA7,{"0.040", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  490, "QS9000"})
Aadd(aRegQA7,{"0.040", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  715, "QS9000"})
Aadd(aRegQA7,{"0.040", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  715, "QS9000"})
Aadd(aRegQA7,{"0.065", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.065", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  300, "QS9000"})
Aadd(aRegQA7,{"0.065", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  476, "QS9000"})
Aadd(aRegQA7,{"0.065", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  476, "QS9000"})
Aadd(aRegQA7,{"0.065", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  556, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  125, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  192, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  294, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  294, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  345, "QS9000"})
Aadd(aRegQA7,{"0.10 ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  435, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80 , "QS9000"})
Aadd(aRegQA7,{"0.15 ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   80, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  120, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  189, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  189, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  218, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  270, "QS9000"})
Aadd(aRegQA7,{"0.15 ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  303, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   75, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  116, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  116, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  135, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  170, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  200, "QS9000"})
Aadd(aRegQA7,{"0.25 ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  244, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   32, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  	 48, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   73, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   73, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   86, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  108, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  123, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  156, "QS9000"})
Aadd(aRegQA7,{"0.40 ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  189, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   47, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   47, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   53, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   68, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   77, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   96, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  119, "QS9000"})
Aadd(aRegQA7,{"0.65 ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  143, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   20, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   29, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   34, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   42, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   50, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   60, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   74, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   90, "QS9000"})
Aadd(aRegQA7,{"1.0  ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",  102, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    8, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    8, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    8, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    8, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    8, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   12, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   19, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   21, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   27, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   35, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   38, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   46, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   56, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   64, "QS9000"})
Aadd(aRegQA7,{"1.5  ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   64, "QS9000"})
Aadd(aRegQA7,{"10   ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    2, "QS9000"})
Aadd(aRegQA7,{"10   ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  2, "QS9000"})
Aadd(aRegQA7,{"10   ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  2, "QS9000"})
Aadd(aRegQA7,{"10   ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  3, "QS9000"})
Aadd(aRegQA7,{"10   ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  4, "QS9000"})
Aadd(aRegQA7,{"10   ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  5, "QS9000"})
Aadd(aRegQA7,{"10   ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  6, "QS9000"})
Aadd(aRegQA7,{"10   ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",	  7, "QS9000"})
Aadd(aRegQA7,{"10   ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    8, "QS9000"})
Aadd(aRegQA7,{"10   ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"10   ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"10   ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"10   ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"10   ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"10   ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    7, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   11, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   16, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   19, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   23, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   29, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   35, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   40, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   40, "QS9000"})
Aadd(aRegQA7,{"2.5  ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   40, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    3, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    3, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    3, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    6, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    7, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   10, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   11, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   15, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   18, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   22, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   29, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   29, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   29, "QS9000"})
Aadd(aRegQA7,{"4.0  ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   29, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "A", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    2, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "B", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    2, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "C", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    3, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "D", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "E", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    5, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "F", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    6, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "G", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    7, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "H", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",    9, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "J", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   11, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "K", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   13, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "L", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   15, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "M", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   15, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "N", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   15, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "P", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   15, "QS9000"})
Aadd(aRegQA7,{"6.5  ", "Q", "0", 0.00, 0.00, 0, 0.00, 0.00, 0, " ", 0.00, 0.00, 0, " ",   15, "QS9000"})

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Grava a Tabela de Tamanhos das Amostras utilizadas na QS9000 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA7))
Else	
	UpdSet01(Len(aRegQA7))
EndIf

For nReg := 1 To Len(aRegQA7)
	QA7->(dbSetOrder(3))
	If !QA7->(dbSeek(xFilial("QA7")+aRegQA7[nReg,16]+aRegQA7[nReg,1]+aRegQA7[nReg,2]+aRegQA7[nReg,3]))
		RecLock("QA7",.T.)
		QA7->QA7_FILIAL := xFilial("QA7")
	    QA7->QA7_NQA    := aRegQA7[nReg,1]
		QA7->QA7_CODAMO := aRegQA7[nReg,2]
		QA7->QA7_SEQUE  := aRegQA7[nReg,3]
		QA7->QA7_AT_ACE := aRegQA7[nReg,4]
		QA7->QA7_AT_REJ := aRegQA7[nReg,5]
		QA7->QA7_AT_AMO := aRegQA7[nReg,6]
		QA7->QA7_NO_ACE := aRegQA7[nReg,7]
		QA7->QA7_NO_REJ := aRegQA7[nReg,8]
		QA7->QA7_NO_AMO := aRegQA7[nReg,9]
		QA7->QA7_NO_FOR := aRegQA7[nReg,10]
		QA7->QA7_SE_ACE := aRegQA7[nReg,11]
		QA7->QA7_SE_REJ := aRegQA7[nReg,12]
		QA7->QA7_SE_AMO := aRegQA7[nReg,13]
		QA7->QA7_SE_FOR := aRegQA7[nReg,14]
		QA7->QA7_QS_AMO := aRegQA7[nReg,15]
		QA7->QA7_PLANO  := aRegQA7[nReg,16]
		MsUnLock()
	EndIf
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0008) //"Atualizando os Registros do Plano Zero Defeito"
	Else	
		UpdInc01(STR0008,.T.) //"Atualizando os Registros do Plano Zero Defeito"
	EndIf
		
Next nReg

Return(NIL)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuHisPAE	≥ Autor ≥Paulo Emidio de Barros ≥ Data ≥30/12/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Atualiza o tipo da Nota Fiscal de Entrada no Historico do  ≥±±
±±≥			 ≥ Plano de Amostragem por Ensaios.							  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuHisPAE()												  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuHisPAE(lMigrador)
Local cTipoNF := " "
Local cChave  := " "

dbSelectArea("QF5")
dbSetOrder(1)
dbGotop()

dbSelectArea("QEK")                   
dbSetOrder(1)
dbGotop()

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS	
	ProcRegua(LastRec())
Else	
	UpdSet01(LastRec())
EndIf


#IFDEF TOP
//		cQuery := "UPDATE"
//		cQuery += " " + RetSqlName("QEK") + " QEK, " + RetSqlName("QF5")
//		cQuery += " SET QF5_TIPO = QEK_TIPONF"
//		cQuery += " WHERE QEK_FILIAL = '"+xFilial("QEK")+"'"
//		cQuery += " AND QF5_FILIAL  = '"+xFilial("QF5")+"'"
//		cQuery += " AND QF5_CHAVE = QEK_CHAVE"

		cQuery := "UPDATE " + RetSqlName("QF5") + " SET QF5_TIPO = "
		cQuery += " (SELECT QEK_TIPONF FROM " + RetSqlName("QEK") + " WHERE QEK_FILIAL = 
		cQuery += " '"+xFilial("QEK")+"' AND QEK_CHAVE = QF5_CHAVE AND QEK_PRODUT = QF5_PRODUT AND QEK_TIPONF <> '') "
		cQuery += " WHERE QF5_FILIAL  = "
		cQuery += " '"+xFilial("QF5")+"' AND QF5_TIPO = ' ' "

		TcSqlExec(cQuery)
		TcRefresh(RetSqlName("QF5"))
        
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0009) //"Atualizando o Tipo da Nota Fiscal "
		Else	
			UpdInc01(STR0009,.T.) //"Atualizando o Tipo da Nota Fiscal "
		EndIf

#ELSE
		dbSeek(xFilial("QEK"))
		While !Eof() .And. QEK->QEK_FILIAL == xFilial("QEK")
   			cTipoNF := QEK->QEK_TIPONF
			cChave  := QEK->QEK_CHAVE
	
			If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
				IncProc(STR0009) //"Atualizando o Tipo da Nota Fiscal "
			Else	
				UpdInc01(STR0009,.T.) //"Atualizando o Tipo da Nota Fiscal "
			EndIf
    		QF5->(dbSetOrder(1))
    		QF5->(dbSeek(xFilial("QF5")+cChave))
    		If QF5->(!Eof())                            
    			While QF5->(!Eof()) .And. QF5->QF5_FILIAL == xFilial("QF5") .And.;
    				QF5->QF5_CHAVE == cChave                                       
    				If Empty(QF5->QF5_TIPO)
	    				RecLock("QF5",.F.)
	    				QF5->QF5_TIPO := cTipoNF
	    				MsUnLock()               
    				EndIf
					QF5->(dbSkip())    
	    		EndDo                 
    		EndIf       
		QEK->(dbSkip())	
		EndDo                               
#ENDIF
Return(NIL)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥AtuQER 	≥ Autor ≥Cleber Souza           ≥ Data ≥27/02/2004≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Atualiza os campos de Metodo e revisao do documento no QER ≥±±
±±≥			 ≥ 															  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ AtuQER()		     										  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AtuQER(lMigrador)

Local cMetodo
Local cRevDoc 

dbSelectArea("QER") 
dbSetOrder(1)
dbGotop()          

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(LastRec())
Else		
	UpdSet01(LastRec())
EndIf

While !Eof() .And. QER->QER_FILIAL == xFilial("QER")

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0010) //"Atualizando medicoes ..." 
	Else	
		UpdInc01(STR0010,.T.) //"Atualizando medicoes ..."
	EndIf
		
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Encontra metodo para atualizacao dos campos de metodo e revisao do QPR≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMetodo := " "
	cRevDoc := " "
	dbSelectArea("QE1")
	dbSetOrder(1)
	If dbSeek(xFilial("QE1")+QER->QER_ENSAIO)
		If Alltrim(QE1->QE1_CARTA) == "TXT"
			dbSelectArea("QE8")	
		    dbSetOrder(1)
		    If dbSeek(xFilial("QE8")+QER->QER_PRODUT+QER->QER_REVI+QER->QER_ENSAIO)
		   		cMetodo  := QE8->QE8_METODO
		   		cRevDoc  := QA_UltRvDc(QE8->QE8_METODO,dDataBase,.f.)  	
			EndIf		
		Else
			dbSelectArea("QE7")	
		    dbSetOrder(1)
		    If dbSeek(xFilial("QE7")+QER->QER_PRODUT+QER->QER_REVI+QER->QER_ENSAIO)
		   		cMetodo  := QE7->QE7_METODO	
		   		cRevDoc  := QA_UltRvDc(QE7->QE7_METODO,dDataBase,.f.)  	
			EndIf		
		EndIf
	EndIf

	If !Empty(cMetodo)
		RecLock("QER",.F.) 
		QER->QER_METODO := cMetodo
		QER->QER_RVDOC  := cRevDoc 
		MsUnlock()
	EndIF
	QER->(dbSkip())
EndDo                               

Return(NIL)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQE6    ≥ Autor ≥ Cleber Souza          ≥ Data ≥11/04/2004≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza status da especificaÁ„o por produtos              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function AtuQE6(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim) 

Local cQuery := ""
Local nHd1

Private __cInterNet

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIE")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Finalizando JOB ATUQE6              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Iniciando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")
Endif

QE6->(dbSetorder(1))
QE6->(dbGoTop())

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QE6->(LastRec()))
Else		
	UpdSet01(QE6->(LastRec()))
EndIf

#IFDEF TOP
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QE6")+" "
	cQuery += " SET QE6_SITREV = '0'"
	cQuery += " WHERE  QE6_FILIAL  = '"+xFilial("QE6")+"'"
	cQuery += " AND QE6_SITREV = ''"
	If lQIEMult
		cQuery += "AND R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"

	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QE6"))
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0011) //"Atualizando Status da EspecificaÁ„o por Produto"  
	Else	
	   	UpdInc01(STR0011,.T.) //"Atualizando Status da EspecificaÁ„o por Produto" 
    EndIf

#ELSE
	While QE6->(!Eof()) .And. QE6->QE6_FILIAL==xFilial("QE6") 
		If Empty(QE6->QE6_SITREV)
    		dbSelectArea("QE6")
			RecLock("QE6",.F.) 
			QE6->QE6_SITREV := "0" 
    		MsUnlock()
    	EndIf
		QE6->(dbSkip())
	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0011) //"Atualizando Status da EspecificaÁ„o por Produto"  
		Else	
	   		UpdInc01(STR0011,.T.) //"Atualizando Status da EspecificaÁ„o por Produto" 
    	EndIf
    
	EndDo  
#ENDIF

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif
Return(NIL) 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQEL    ≥ Autor ≥ Cleber Souza          ≥ Data ≥22/08/2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal nas tabelas de Laudo.	              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function AtuQEL(lMigrador) 

QEL->(dbSetorder(1))
QEL->(dbGoTop())

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QEL->(LastRec()))
Else		
	UpdSet01(QEL->(LastRec()))
EndIf  
While QEL->(!Eof()) .And. QEL->QEL_FILIAL==xFilial("QEL") 
       
    dbSelectArea("QEK")
    dbSetOrder(1)
    If dbSeek(xFilial("QEK")+QEL->QEL_FORNEC+QEL->QEL_LOJFOR+QEL->QEL_PRODUT)
		While QEK->(!EOF()) .And.;
		      xFilial("QEK")+QEL->QEL_FORNEC+QEL->QEL_LOJFOR+QEL->QEL_PRODUT == QEK->QEK_FILIAL+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT	
		    lAtu := .T.
			If !QEK->QEK_FILIAL==xFilial("QEL") 
				lAtu := .F.				
			EndIf         
			If !QEK->QEK_LOTE==QEL->QEL_LOTE
				lAtu := .F.				
			EndIf
			If !QEK->QEK_DTENTR==QEL->QEL_DTENTR
				lAtu := .F.				
			ElseIf !QEK->QEK_HRENTR==QEL->QEL_HRENLA
				lAtu := .F.
			EndIf
			If !Empty(AllTrim(QEL->QEL_NISERI)) .AND. Right(QEL->QEL_NISERI, TamSx3("QEK_ITEMNF")[1]) <> QEK->QEK_ITEMNF
			   lAtu := .F.
			EndIf
			If lAtu
				RecLock("QEL",.F.)
				Replace QEL->QEL_NISERI With QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				Replace QEL->QEL_TIPONF With QEK->QEK_TIPONF   
				MsUnLock()
			EndIf
			QEK->(dbSkip())
		EndDo
	EndIf

	QEL->(dbSkip())
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0012  ) //""Atualizando numero das Notas Fiscal na tabela de Laudos""  
	Else	
	   	UpdInc01(STR0012,.T.) //"Atualizando numero das Notas Fiscal na tabela de Laudos"
    EndIf
EndDo  

Return(NIL)   

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQELThr ≥ Autor ≥ Totvs                 ≥ Data ≥06/12/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal nas tabelas de Laudo. (Thread)        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function AtuQELThr(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim) 

Local cQuery := ""
Local nHd1

Private __cInterNet

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QEL")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Finalizando JOB ATUQEL              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Iniciando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")
Endif

QEL->(dbSetorder(1))
QEL->(dbGoTop())

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QEL->(LastRec()))
Else		
	UpdSet01(QEL->(LastRec()))
EndIf

#IFDEF TOP

	cAlias := GetNextAlias()
	cQuery := "SELECT QEL_FILIAL, QEL_FORNEC, QEL_LOJFOR, QEL_PRODUT, QEL_NISERI, QEL_LOTE, QEL_DTENTR, QEL_HRENLA, QEL_LABOR, QEK_NTFISC, QEK_SERINF, QEK_ITEMNF, QEK_TIPONF, QEL.R_E_C_N_O_ RECNO"
	cQuery += " FROM "+RetSqlName("QEL")+" QEL,"+RetSqlName("QEK")+" " 
    cQuery += " WHERE QEL_FILIAL = '"+xFilial("QEL")+"' AND" 
    cQuery += " QEL_FILIAL = QEK_FILIAL AND QEL_FORNEC = QEK_FORNEC AND QEL_LOJFOR = QEK_LOJFOR AND QEL_PRODUT = QEK_PRODUT AND "
    cQuery += " QEL_LOTE = QEK_LOTE AND QEL_DTENTR = QEK_DTENTR AND QEL_HRENLA = QEK_HRENTR" 
   	If lQIEMult
		cQuery += " AND QEL.R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += " AND QEL.R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND QEL.D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)    

	While (cAlias)->(!Eof())
        If Empty(AllTrim((cAlias)->QEL_NISERI)) .OR. alltrim(Right((cAlias)->QEL_NISERI, TamSx3("QEK_ITEMNF")[1])) == Alltrim((cAlias)->QEK_ITEMNF)
			QEL->(dbSetorder(1))
			QEL->(dbGoTo((cAlias)->RECNO))
			RecLock("QEL",.F.)
			Replace QEL->QEL_NISERI With (cAlias)->QEK_NTFISC+(cAlias)->QEK_SERINF+(cAlias)->QEK_ITEMNF
			Replace QEL->QEL_TIPONF With (cAlias)->QEK_TIPONF   
			MsUnLock()
//			QEL->(dbGoTop())
		EndIf
		(cAlias)->(dbSkip())
	Enddo
	(cAlias)->(dbCloseArea())
    
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0011) //"Atualizando Status da EspecificaÁ„o por Produto"  
	Else	
	   	UpdInc01(STR0011,.T.) //"Atualizando Status da EspecificaÁ„o por Produto" 
    EndIf

#ELSE
	While QEL->(!Eof()) .And. QEL->QEL_FILIAL==xFilial("QEL") 
	       
	    dbSelectArea("QEK")
	    dbSetOrder(1)
	    If dbSeek(xFilial("QEK")+QEL->QEL_FORNEC+QEL->QEL_LOJFOR+QEL->QEL_PRODUT)
			While QEK->(!EOF()) .And.;
			      xFilial("QEK")+QEL->QEL_FORNEC+QEL->QEL_LOJFOR+QEL->QEL_PRODUT == QEK->QEK_FILIAL+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT	
			    lAtu := .T.
				If !QEK->QEK_FILIAL==xFilial("QEL") 
					lAtu := .F.				
				EndIf         
				If !QEK->QEK_LOTE==QEL->QEL_LOTE
					lAtu := .F.				
				EndIf
				If !QEK->QEK_DTENTR==QEL->QEL_DTENTR
					lAtu := .F.				
				ElseIf !QEK->QEK_HRENTR==QEL->QEL_HRENLA
					lAtu := .F.
				EndIf
				If !Empty(AllTrim(QEL->QEL_NISERI)) .AND. Right(QEL->QEL_NISERI, TamSx3("QEK_ITEMNF")[1]) <> QEK->QEK_ITEMNF
				   lAtu := .F.
				EndIf
				If lAtu
					RecLock("QEL",.F.)
					Replace QEL->QEL_NISERI With QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
					Replace QEL->QEL_TIPONF With QEK->QEK_TIPONF   
					MsUnLock()
				EndIf
				QEK->(dbSkip())
			EndDo
		EndIf
	
		QEL->(dbSkip())
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0012  ) //""Atualizando numero das Notas Fiscal na tabela de Laudos""  
		Else	
		   	UpdInc01(STR0012,.T.) //"Atualizando numero das Notas Fiscal na tabela de Laudos"
	    EndIf
	EndDo 
#ENDIF

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif
Return(NIL) 


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQERF4  ≥ Autor ≥ Cleber Souza          ≥ Data ≥22/08/2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal nas tabelas de Laudo.	              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function AtuQERF4(lMigrador) 

dbSelectArea("QER") 
dbSetOrder(1)
dbGotop() 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QER->(LastRec()))
Else		
	UpdSet01(QER->(LastRec()))
EndIf  

While QER->(!Eof())
	dbSelectArea("QEK")
	dbSetOrder(3)
    If DbSeek(xFilial("QEK")+QER->QER_PRODUT+Inverte(QER->QER_DTENTR)+Inverte(QER->QER_LOTE))
		While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QER->QER_PRODUT+Inverte(QER->QER_DTENTR)+Inverte(QER->QER_LOTE) 
		    lAtu := .T.
			If !QEK->QEK_FILIAL==xFilial("QER") 
				lAtu := .F.				
			EndIf    
			If !QEK->QEK_LOTE==QER->QER_LOTE
				lAtu := .F.				
			EndIf
			If !QEK->QEK_DTENTR==QER->QER_DTENTR
				lAtu := .F.				
			EndIf
			If !Empty(AllTrim(QER->QER_NISERI)) .AND. Right(QER->QER_NISERI, TamSx3("QEK_ITEMNF")[1]) <> QEK->QEK_ITEMNF
			   lAtu := .F.
			EndIf
			If lAtu
				RecLock("QER",.F.)
				Replace QER->QER_NISERI With QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				Replace QER->QER_TIPONF With QEK->QEK_TIPONF     
				MsUnLock()
			EndIf
			QEK->(dbSkip())
		Enddo
    EndIf
	    
	QER->(dbSkip())
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0010) //"Atualizando Medicoes ..."  
	Else	
	   	UpdInc01(STR0010,.T.) //"Atualizando numero das Notas Fiscal na tabela de Laudos"
   EndIf

EndDo       

Return(NIL) 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQERThr ≥ Autor ≥ Totvs                 ≥ Data ≥06/12/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal nas tabelas de Laudo. (Thread)        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function AtuQERThr(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim) 

Local cQuery := ""
Local nHd1

Private __cInterNet

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QER")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Finalizando JOB ATUQER             ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Iniciando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")
Endif

QER->(dbSetorder(1))
QER->(dbGoTop())

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QER->(LastRec()))
Else		
	UpdSet01(QER->(LastRec()))
EndIf

#IFDEF TOP
	cAlias := GetNextAlias()
	cQuery := "SELECT QER_FILIAL, QER_FORNEC, QER_LOJFOR, QER_PRODUT, QER_NISERI, QER_LOTE, QER_DTENTR, QER_LABOR, QEK_NTFISC, QEK_SERINF, QEK_ITEMNF, QEK_TIPONF, QER.R_E_C_N_O_ RECNO"
	cQuery += " FROM "+RetSqlName("QER")+" QER,"+RetSqlName("QEK")+" " 
    cQuery += " WHERE QER_FILIAL = '"+xFilial("QER")+"' AND" 
    cQuery += " QER_FILIAL = QEK_FILIAL AND QER_FORNEC = QEK_FORNEC AND QER_LOJFOR = QEK_LOJFOR AND QER_PRODUT = QEK_PRODUT AND "
    cQuery += " QER_LOTE = QEK_LOTE AND QER_DTENTR = QEK_DTENTR " 
   	If lQIEMult
		cQuery += " AND QER.R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += " AND QER.R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND QER.D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.) 
	
	
	While (cAlias)->(!Eof())
        If Empty(AllTrim((cAlias)->QER_NISERI)) .OR. alltrim(Right((cAlias)->QER_NISERI, TamSx3("QEK_ITEMNF")[1])) == Alltrim((cAlias)->QEK_ITEMNF)
			QER->(dbSetorder(1))
			QER->(dbGoTo((cAlias)->RECNO))
			RecLock("QER",.F.)
			Replace QER->QER_NISERI With (cAlias)->QEK_NTFISC+(cAlias)->QEK_SERINF+(cAlias)->QEK_ITEMNF
			Replace QER->QER_TIPONF With (cAlias)->QEK_TIPONF   
			MsUnLock()
//			QER->(dbGoTop())
		EndIf
		(cAlias)->(dbSkip())
	Enddo
	(cAlias)->(dbCloseArea())
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0011) //"Atualizando Status da EspecificaÁ„o por Produto"  
	Else	
	   	UpdInc01(STR0011,.T.) //"Atualizando Status da EspecificaÁ„o por Produto" 
    EndIf

#ELSE
	While QER->(!Eof())
		dbSelectArea("QEK")
		dbSetOrder(3)
	    If DbSeek(xFilial("QEK")+QER->QER_PRODUT+Inverte(QER->QER_DTENTR)+Inverte(QER->QER_LOTE))
			While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QER->QER_PRODUT+Inverte(QER->QER_DTENTR)+Inverte(QER->QER_LOTE) 
			    lAtu := .T.
				If !QEK->QEK_FILIAL==xFilial("QER") 
					lAtu := .F.				
				EndIf    
				If !QEK->QEK_LOTE==QER->QER_LOTE
					lAtu := .F.				
				EndIf
				If !QEK->QEK_DTENTR==QER->QER_DTENTR
					lAtu := .F.				
				EndIf
				If !Empty(AllTrim(QER->QER_NISERI)) .AND. Right(QER->QER_NISERI, TamSx3("QEK_ITEMNF")[1]) <> QEK->QEK_ITEMNF
				   lAtu := .F.
				EndIf
				If lAtu
					RecLock("QER",.F.)
					Replace QER->QER_NISERI With QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
					Replace QER->QER_TIPONF With QEK->QEK_TIPONF     
					MsUnLock()
				EndIf
				QEK->(dbSkip())
			Enddo
	    EndIf
		    
		QER->(dbSkip())
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0010) //"Atualizando Medicoes ..."  
		Else	
		   	UpdInc01(STR0010,.T.) //"Atualizando numero das Notas Fiscal na tabela de Laudos"
	   EndIf
	
	EndDo       
#ENDIF

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif
Return(NIL) 



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQEYF4  ≥ Autor ≥ Cleber Souza          ≥ Data ≥22/08/2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal na Tabela de Skip-Teste individual    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function AtuQEYF4(lMigrador) 

dbSelectArea("QEY") 
dbSetOrder(1)
dbGotop() 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QEY->(LastRec()))
Else		
	UpdSet01(QEY->(LastRec()))
EndIf  

While QEY->(!Eof())
	dbSelectArea("QEK")
	dbSetOrder(3)
	If DbSeek(xFilial("QEK")+QEY->QEY_PRODUT+Inverte(QEY->QEY_DTENTR)+Inverte(QEY->QEY_LOTE))
		While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QEY->QEY_PRODUT+Inverte(QEY->QEY_DTENTR)+Inverte(QEY->QEY_LOTE) 
		    lAtu := .T.
			If !QEK->QEK_FILIAL==xFilial("QEY") 
				lAtu := .F.				
			EndIf
			If !QEK->QEK_LOTE==QEY->QEY_LOTE
				lAtu := .F.				
			EndIf
			If !QEK->QEK_DTENTR==QEY->QEY_DTENTR
				lAtu := .F.				
			EndIf
			If !Empty(AllTrim(QEY->QEY_ITEMNF)) .AND. QEY->QEY_ITEMNF <> QEK->QEK_ITEMNF
			   lAtu := .F.
			EndIf
			If lAtu
				RecLock("QEY",.F.)
				Replace QEY->QEY_NTFISC With QEK->QEK_NTFISC
				Replace QEY->QEY_SERINF With QEK->QEK_SERINF
				Replace QEY->QEY_ITEMNF With QEK->QEK_ITEMNF
				Replace QEY->QEY_TIPONF With QEK->QEK_TIPONF
				MsUnLock()
			EndIf
			QEK->(dbSkip())
		Enddo
    EndIf
	QEY->(dbSkip())
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0013) //"Atualizando numero das Notas Fiscais na tabela de SKip-Teste Individual" 
	Else	
	   	UpdInc01(STR0013,.T.) //"Atualizando numero das Notas Fiscais na tabela de SKip-Teste Individual"
   EndIf

EndDo

Return(NIL) 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQEYThr ≥ Autor ≥ Totvs                 ≥ Data ≥06/12/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal nas tabelas de Laudo. (Thread)        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function AtuQEYThr(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim) 

Local cQuery := ""
Local nHd1

Private __cInterNet

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QEY")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Finalizando JOB ATUQEY             ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Iniciando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")
Endif

QEY->(dbSetorder(1))
QEY->(dbGoTop())

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QEY->(LastRec()))
Else		
	UpdSet01(QEY->(LastRec()))
EndIf

#IFDEF TOP

/*
UPDATE QEY
SET QEY_NTFISC = QEK_NTFISC, QEY_SERINF = QEK_SERINF, QEY_ITEMNF = QEK_ITEMNF , QEY_TIPONF = QEK_TIPONF
FROM QEYT10 AS QEY 
INNER JOIN
QEKT10 ON QEK_FILIAL = QEY_FILIAL AND QEK_PRODUT = QEY_PRODUT AND QEK_DTENTR = QEY_DTENTR AND QEK_LOTE = QEY_LOTE
AND (QEY_ITEMNF = ' ' OR QEK_ITEMNF = QEY_ITEMNF)  
WHERE QEY_FILIAL = 'D MG 01 ' 
AND QEY.R_E_C_N_O_ >= 1
AND QEY.R_E_C_N_O_ <= 9999999 
AND QEY.D_E_L_E_T_ <> '*'  

*/
	cQuery := "UPDATE" 
    cQuery += " "+RetSqlName("QEY")+" QEY,"+RetSqlName("QEK")+" "
	cQuery += " SET QEY_NTFISC = QEK_NTFISC, QEY_SERINF = QEK_SERINF, QEY_ITEMNF = QEK_ITEMNF , QEY_TIPONF = QEK_TIPONF"
    cQuery += " WHERE QEY_FILIAL = '"+xFilial("QEY")+"' AND" 
	cQuery += " QEY_FILIAL = QEK_FILIAL AND QEY_PRODUT = QEK_PRODUT AND QEY_DTENTR = QEK_DTENTR AND QEY_LOTE = QEK_LOTE AND "   
    cQuery += " (QEY_ITEMNF = ' ' OR QEY_ITEMNF = QEK_ITEMNF)  "  
	If lQIEMult
		cQuery += "AND QEY.R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND QEY.R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"

	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QEY"))
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0011) //"Atualizando Status da EspecificaÁ„o por Produto"  
	Else	
	   	UpdInc01(STR0011,.T.) //"Atualizando Status da EspecificaÁ„o por Produto" 
    EndIf

#ELSE
	While QEY->(!Eof())
		dbSelectArea("QEK")
		dbSetOrder(3)
		If DbSeek(xFilial("QEK")+QEY->QEY_PRODUT+Inverte(QEY->QEY_DTENTR)+Inverte(QEY->QEY_LOTE))
			While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QEY->QEY_PRODUT+Inverte(QEY->QEY_DTENTR)+Inverte(QEY->QEY_LOTE) 
			    lAtu := .T.
				If !QEK->QEK_FILIAL==xFilial("QEY") 
					lAtu := .F.				
				EndIf
				If !QEK->QEK_LOTE==QEY->QEY_LOTE
					lAtu := .F.				
				EndIf
				If !QEK->QEK_DTENTR==QEY->QEY_DTENTR
					lAtu := .F.				
				EndIf
				If !Empty(AllTrim(QEY->QEY_ITEMNF)) .AND. QEY->QEY_ITEMNF <> QEK->QEK_ITEMNF
				   lAtu := .F.
				EndIf
				If lAtu
					RecLock("QEY",.F.)
					Replace QEY->QEY_NTFISC With QEK->QEK_NTFISC
					Replace QEY->QEY_SERINF With QEK->QEK_SERINF
					Replace QEY->QEY_ITEMNF With QEK->QEK_ITEMNF
					Replace QEY->QEY_TIPONF With QEK->QEK_TIPONF
					MsUnLock()
				EndIf
				QEK->(dbSkip())
			Enddo
	    EndIf
		QEY->(dbSkip())
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0013) //"Atualizando numero das Notas Fiscais na tabela de SKip-Teste Individual" 
		Else	
		   	UpdInc01(STR0013,.T.) //"Atualizando numero das Notas Fiscais na tabela de SKip-Teste Individual"
	   EndIf
	
	EndDo      
#ENDIF

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif
Return(NIL) 


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQEZF4  ≥ Autor ≥ Cleber Souza          ≥ Data ≥22/08/2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal na tabela de Skip-Teste Grupo         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function AtuQEZF4(lMigrador) 

dbSelectArea("QEZ") 
dbSetOrder(1)
dbGotop() 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QEZ->(LastRec()))
Else		
	UpdSet01(QEZ->(LastRec()))
EndIf  

While QEZ->(!Eof())
	dbSelectArea("QEK")
	dbSetOrder(3)
	If DbSeek(xFilial("QEK")+QEZ->QEZ_PRODUT+Inverte(QEZ->QEZ_DTENTR)+Inverte(QEZ->QEZ_LOTE))
		While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QEZ->QEZ_PRODUT+Inverte(QEZ->QEZ_DTENTR)+Inverte(QEZ->QEZ_LOTE) 
		    lAtu := .T.
			If !QEK->QEK_FILIAL==xFilial("QEZ") 
				lAtu := .F.				
			EndIf
			If !QEK->QEK_LOTE==QEZ->QEZ_LOTE
				lAtu := .F.				
			EndIf
			If !QEK->QEK_DTENTR==QEZ->QEZ_DTENTR
				lAtu := .F.				
			EndIf
			If !Empty(AllTrim(QEZ->QEZ_ITEMNF)) .AND. QEZ->QEZ_ITEMNF <> QEK->QEK_ITEMNF
			   lAtu := .F.
			EndIf
			If lAtu
				RecLock("QEZ",.F.)
				Replace QEZ->QEZ_NTFISC With QEK->QEK_NTFISC
				Replace QEZ->QEZ_SERINF With QEK->QEK_SERINF
				Replace QEZ->QEZ_ITEMNF With QEK->QEK_ITEMNF
				Replace QEZ->QEZ_TIPONF With QEK->QEK_TIPONF
				MsUnLock()
			EndIf
			QEK->(dbSkip())
		Enddo
    EndIf
	QEZ->(dbSkip())
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0014) //"Atualizando n˙mero das Notas Fiscais na tabela de Skip-Teste Grupo"                                                                                                                                                                                                                                                                                                                                                                                                                                                
	Else	
	   	UpdInc01(STR0014,.T.) //"Atualizando n˙mero das Notas Fiscais na tabela de Skip-Teste Grupo"                                                                                                                                                                                                                                                                                                                                                                                                                                               
   EndIf

EndDo                               

//Conout("Fim do compatibilizador da versao 10 - QIEUPDAT")

Return(NIL)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥AtuQEZThr ≥ Autor ≥ Totvs                 ≥ Data ≥06/12/2012≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza nota fiscal nas tabelas de Laudo. (Thread)        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SIGAQIE                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function AtuQEZThr(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim) 

Local cQuery := ""
Local nHd1

Private __cInterNet

Default lQIEMult := .F.

If lQIEMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()

	// Seta job para nao consumir licencas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QEZ")

	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Finalizando JOB ATUQEZ             ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cMens := OemToAnsi("Iniciando Job ")+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")
Endif

QEZ->(dbSetorder(1))
QEZ->(dbGoTop())

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QEZ->(LastRec()))
Else		
	UpdSet01(QEZ->(LastRec()))
EndIf

#IFDEF TOP
	cQuery := "UPDATE" 
    cQuery += " "+RetSqlName("QEZ")+" QEZ,"+RetSqlName("QEK")+" "
	cQuery += " SET QEZ.QEZ_NTFISC = QEK_NTFISC, QEZ_SERINF = QEK_SERINF, QEZ_ITEMNF = QEK_ITEMNF , QEZ_TIPONF = QEK_TIPONF"
    cQuery += " WHERE QEZ_FILIAL = '"+xFilial("QEZ")+"' AND" 
	cQuery += " QEZ_FILIAL = QEK_FILIAL AND QEZ_PRODUT = QEK_PRODUT AND QEZ_DTENTR = QEK_DTENTR AND QEZ_LOTE = QEK_LOTE AND "   
    cQuery += " (QEZ_ITEMNF = ' ' OR QEZ_ITEMNF = QEK_ITEMNF)  "  
	If lQIEMult
		cQuery += "AND QEZ.R_E_C_N_O_ >= " + STR(nRecIni) + " "
		cQuery += "AND QEZ.R_E_C_N_O_ <= " + STR(nRecFim) + " "
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"

	TcSqlExec(cQuery)
	TcRefresh(RetSqlName("QEZ"))
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0011) //"Atualizando Status da EspecificaÁ„o por Produto"  
	Else	
	   	UpdInc01(STR0011,.T.) //"Atualizando Status da EspecificaÁ„o por Produto" 
    EndIf

#ELSE
	While QEZ->(!Eof())
		dbSelectArea("QEK")
		dbSetOrder(3)
		If DbSeek(xFilial("QEK")+QEZ->QEZ_PRODUT+Inverte(QEZ->QEZ_DTENTR)+Inverte(QEZ->QEZ_LOTE))
			While QEK->(!Eof()) .AND. QEK->QEK_FILIAL+QEK->QEK_PRODUT+QEK->QEK_ENTINV+QEK->QEK_LOTINV == xFilial("QEK")+QEZ->QEZ_PRODUT+Inverte(QEZ->QEZ_DTENTR)+Inverte(QEZ->QEZ_LOTE) 
			    lAtu := .T.
				If !QEK->QEK_FILIAL==xFilial("QEZ") 
					lAtu := .F.				
				EndIf
				If !QEK->QEK_LOTE==QEZ->QEZ_LOTE
					lAtu := .F.				
				EndIf
				If !QEK->QEK_DTENTR==QEZ->QEZ_DTENTR
					lAtu := .F.				
				EndIf
				If !Empty(AllTrim(QEZ->QEZ_ITEMNF)) .AND. QEZ->QEZ_ITEMNF <> QEK->QEK_ITEMNF
				   lAtu := .F.
				EndIf
				If lAtu
					RecLock("QEZ",.F.)
					Replace QEZ->QEZ_NTFISC With QEK->QEK_NTFISC
					Replace QEZ->QEZ_SERINF With QEK->QEK_SERINF
					Replace QEZ->QEZ_ITEMNF With QEK->QEK_ITEMNF
					Replace QEZ->QEZ_TIPONF With QEK->QEK_TIPONF
					MsUnLock()
				EndIf
				QEK->(dbSkip())
			Enddo
	    EndIf
		QEZ->(dbSkip())
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0014) //"Atualizando n˙mero das Notas Fiscais na tabela de Skip-Teste Grupo"                                                                                                                                                                                                                                                                                                                                                                                                                                                
		Else	
		   	UpdInc01(STR0014,.T.) //"Atualizando n˙mero das Notas Fiscais na tabela de Skip-Teste Grupo"                                                                                                                                                                                                                                                                                                                                                                                                                                               
	   EndIf
	
	EndDo   
#ENDIF

If lQIEMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif
Return(NIL) 


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥CtrlMThrd ≥ Autor ≥ Iolanda Vilanova      ≥ Data ≥ 28.11.08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥Controla a execucao de Multiplas Threads                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥QIEUPDAT                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function CtrlMThrd(lQuery,aThreads,lMigrador,cEmp,cFil,lQIEMult)

Local cStartPath	:= GetSrvProfString("Startpath","")
Local nX			:= 0
Local nHdl			:= 0
Local nRetry_0		:= 0
Local nRetry_1		:= 0
Local nRetry_2		:= 0
Local nRetry_3		:= 0

Local cMens			:= ""
Local cJobFile		:= ""
Local cJobAux 		:= ""
Local cThread		:= ""
Local nRecIni		:= 0
Local nRecFim		:= 0

Private __cInterNet

For nX := 1 To Len( aThreads )

	// Informacoes do semaforo
	cJobFile:= aThreads[nX][1]
	cJobAux := aThreads[nX][2]
	cThread := aThreads[nX][3]
	nRecIni := aThreads[nX][4]
	nRecFim := aThreads[nX][5]
	
	nHdl    := 0  // Endereco do arquivo de semaforo
	nRetry_0:= 0  // Numero de tentativas de execucao
	nRetry_1:= 0  // Numero de tentativas de execucao
	nRetry_2:= 0  // Numero de tentativas de execucao
	nRetry_3:= 0  // Numero de tentativas de execucao
			
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Analise das Threads em Execucao                              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	While .T.
		Do Case
			// TRATAMENTO PARA ERRO DE SUBIDA DE THREAD
			Case GetGlbValue(cJobAux) == "0"
				If nRetry_0 > 50
					// Nao foi possivel incializar a thread
					cMens := (OemToAnsi("Nao foi possivel inicializar a thread ")+cJobAux)	
					ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")

					Final(OemToAnsi("Nao foi possivel inicializar a thread ")+cJobAux)	//"Nao foi possivel incializar a thread"
				Else
	            	nRetry_0++
				EndIf
	
			// TRATAMENTO PARA ERRO DE CONEXAO
			Case GetGlbValue(cJobAux) == "1"
				If FCreate(cJobFile) # -1
					If nRetry_1 > 5
						// Erro de conexao na thread ## Numero de tentativas excedidas
						cMens := (OemToAnsi("Erro de conex„o da thread ")+cJobAux)
						ProcLogAtu("MENSAGEM",cMens,OemToAnsi("N˙mero de tentativas excedidas"),"QIEUPDAT")

						Final(OemToAnsi("Erro de conex„o da thread ")+cJobAux)	//"Erro de conexao na thread "
					Else
		    			// Inicializa variavel global de controle de Job
						PutGlbValue(cJobAux,"0")
						GlbUnLock()
	                            
						// Erro de conexao na thread ## Reiniciando a thread:
						cMens := (OemToAnsi("Erro de conex„o da thread ")+cJobAux)
						ProcLogAtu("MENSAGEM",cMens,OemToAnsi("N˙mero de tentativas excedidas")+cJobAux,"QIEUPDAT")

						// Nome do arquivo para nova thread
						cJobFile := cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	
							         	
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥ Dispara a thread novmente                   ≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						StartJob(cThread,GetEnvServer(),.F.,lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIEMult,nRecIni,nRecFim)
					EndIf
					nRetry_1++ 
				EndIf
	
			// TRATAMENTO PARA ERRO DE APLICACAO
			Case GetGlbValue(cJobAux) == "2"
				If FCreate(cJobFile) # -1
					If nRetry_2 > 5
						// Erro de conexao na thread ## Erro de aplicacao na thread
						cMens := (OemToAnsi("Erro de conex„o da thread ")+cJobAux)
						ProcLogAtu("MENSAGEM",cMens,OemToAnsi("Erro de aplicaÁ„o na thread ")+cJobAux,"QIPUPDAT")

						Final(OemToAnsi("Erro de aplicaÁ„o na thread ")+cJobAux)	//"Erro de aplicacao na thread "
					Endif
					nRetry_2++
				EndIf
	
			// THREAD PROCESSADA CORRETAMENTE
			Case GetGlbValue(cJobAux) == "3"
				If File(cJobFile) .And. ((nHdl:=FOpen(cJobFile,FO_READWRITE)) > 0)
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥ Finalizando JOB                     ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					cMens := OemToAnsi("A finalizar Job. ")+cJobAux
					ProcLogAtu("MENSAGEM",cMens,cMens,"QIEUPDAT")
					//ConOut( cMens )
					Exit
				Else
					If nRetry_3 > 5
						Final(OemToAnsi("Erro de abertura no registo. ")+cJobFile) 	//"Erro de abertura no arquivo "
					Endif
				EndIf
				nRetry_3++ 
		EndCase
		Sleep(500)
	Enddo
	
	// Fecha o arquivo da thread
	FClose(nHdl)

	// Apaga arquivo da thread
	If File(cJobFile)
		FErase(cJobFile)
	EndIf
Next 

Return 
