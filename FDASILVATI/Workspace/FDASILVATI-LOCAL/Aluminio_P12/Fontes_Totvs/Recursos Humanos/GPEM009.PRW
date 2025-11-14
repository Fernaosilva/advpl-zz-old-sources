#INCLUDE "TOTVS.CH"
#INCLUDE "GPEM009.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    	³ GPEM009    ³ Autor ³ Mauricio Takakura     	      ³ Data ³ 24/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Integracao do calculo de Plano de Saude com a Folha de Pagamento		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM009()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo ³28/11/2011³00000030433/2011³Replica do Fonte. Inclusao de bloqueio caso³±±
±±³Cinalli		³		   ³				³nao exista a tabela RHR - Calculo do Plano	³±±
±±³				³		   ³		 		³de Saude.									³±±
±±³				³		   ³				³Ajustes: Nao gerar verbas com valores zera-³±±
±±³				³		   ³				³dos no lancamento mensal e para gerar a	³±±
±±³			    ³		   ³				³verba da assist. med./odont. do AGREGADO.	³±±
±±³				³28/12/2011³Chamado: TEGAX2 ³Ajuste na leitura dos funcionarios conforme³±±
±±³				³		   ³				³param. Matricula De/Ate para ambientes DBF.³±±
±±³				³		   ³				³											³±±
±±³Gustavo M.   ³29/05/2013³		 THIFZO1³Criado AjustaSx1(Erro no dicionário).		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM009()
	Local aSays			:= {}
	Local aButtons		:= {}

	Local bProcesso		:= {|oSelf| GPMProcessa(oSelf)}
	
	Local cPergCal  
	Local cCadastro		:= OemToAnsi(STR0001)	//"Integração do Calculo do Plano de Saude com a Folha de Pagamento"
	Local cDescricao	:= OemToAnsi(STR0002)	//"Este Programa enviará o cálculo do Plano de Saude para a Folha de Pagamento" 
	
	Local nOpca := 0

	Private lVersao101 	:= (GetRpoRelease("R1.1"))
	Private lAbortPrint := .F.
    
	AjustaSX1()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica existencia da nova tabela Calculo do Plano de Saude - RHR.		³
	//³ Se Nao Existir apresenta mensagem informando a necessidade da execucao	³
	//³ do update para criacao e aborta o acesso ate que o update seja executado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( RetTableName( "RHR" ) )
		Aviso( STR0011, STR0012, { STR0013 } ) // "Atenção"## "Execute a opção do compatibilizador referente ao Novo Plano de Saúde. Para maiores informações, verifique respectivo Boletim Técnico." ## "OK"
		Return
	EndIf

	cPergCal 	:= "GPM009"
	Pergunte(cPergCal,.F.)
                          
	If lVersao101
		tNewProcess():New( "GPEM009", cCadastro, bProcesso, cDescricao, cPergCal, , , , , .T., .T.  )  
	Else
		aAdd(aSays, cDescricao )

		aAdd(aButtons, { 5,.T.,{|| Pergunte(cPergCal,.T. ) } } )
		aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
		aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )

		FormBatch( cCadastro, aSays, aButtons )
	
		If nOpca == 1
			Processa({|lEnd| GPMProcessa()},OemToAnsi(STR0001))
		EndIf
	EndIf

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GPMProcessa	³Autor³  Mauricio Takakura³ Data ³24/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Rotina de Processamento.                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM009                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPMProcessa(oSelf)

	Local aCodFol	:= {}
	Local aLog		:= {}
	Local aTitle	:= {}
	Local aMatPD

    Local dDataRef
    Local cMesAno
    Local cFilDe
    Local cFilAte
    Local cCcDe
    Local cCcAte
    Local cMatrDe
    Local cMatrAte
    Local cCateg
    Local cTpLan
    Local cSituacao 
    Local cSemana
    Local nSobrepor
	Local c1PdEmprTit
	Local c1PdEmprDep
	Local c1PdEmprAgr
	Local c2PdEmprTit
	Local c2PdEmprDep
	Local c2PdEmprAgr
	
	Local cPDFind
    
    Local cAcessaSRA	:= &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM009" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )

	Local cAliasSRA		:= "SRA"
	Local cFolMes 		:= GetMv( "MV_FOLMES",,Space(08) ) 
	Local cCposQuery
	Local cCatQuery
	Local cSitQuery
	
	Local lGrava
	Local lNotPDEmp

	Local nIndice
	Local nLine
	Local nI
	
	Local aTamIt	:= TamSx3("RA_ITEM")
	Local aTamClVL	:= TamSx3("RA_CLVL")
	Local lTemItem	:= !Empty( aTamIt )
	Local lTemClVl	:= !Empty( aTamClVl )

	// Carregar as variaveis do grupo de perguntas //
	dDataRef	:=	mv_par01	//	Data de Referencia - Competencia
	cAnoMes		:=	Substr(DTOS( dDataRef ), 1, 6)
	cFilDe		:=	mv_par02	//	Filial De
	cFilAte 	:=	mv_par03	//	Filial Ate
	cCcDe		:=	mv_par04	//	Centro de Custo De
	cCcAte		:=	mv_par05	//	Centro de Custo Ate
	cMatrDe 	:=	mv_par06	//	Matricula De
	cMatrAte	:=	mv_par07	//	Matricula Ate
	cCateg      :=	mv_par08	//  Categorias a serem calculadas
	cSituacao	:=	mv_par09	//  Situacoes a serem calculadas
	cSemana		:=	mv_par10	//  Semana
	nSobrepor	:=	mv_par11	//  Sobrepor Registros
	
	If Empty(cCateg)
		Help(,,'HELP',,OemToAnsi(STR0018),1,0)	//"Não foi informado nenhuma categoria."
		Return( .F. )	
	EndIf
		
	If cAnoMes < cFolMes .Or. cAnoMes > cFolMes
		Help(,,'HELP',,OemToAnsi(STR0003),1,0)	//"Informe uma data de Referência igual à Competência da Folha de Pagamento!"
		Return( .F. )
	EndIf
	
	If !FP_CODFOL(@aCodFol,xFilial("SRA"))
		Help(,,'HELP',,OemToAnsi(STR0007),1,0)	//"Nao foi possivel carregar os Identificadores de Calculo!" 
		Return( .F. )
	Endif

	// Filtrar os funcionarios que serao processados //    
	dbSelectArea( "SRA" )
	dbSetOrder( 1 )
	dbSeek( cFilDe + cMatrDe , .T. )

	#IFDEF TOP
		If !ExeInAs400()
			cAliasSRA 	:= "QSRA"
			If ( Select( cAliasSRA ) > 0 )
				( cAliasSRA )->( dbCloseArea() )
			EndIf 
			cCposQuery 	:= "%SRA.RA_FILIAL, SRA.RA_MAT%"
			cCatQuery 	:= Upper("%" + fSqlIN( cCateg, 1 ) + "%")
			cSitQuery	:= Upper("%" + fSqlIN( cSituacao, 1 ) + "%")
			
			//Sempre que alterar esta query, a query abaixo (count), tb devera ser alterada.
			BeginSql alias cAliasSRA   
				SELECT %exp:cCposQuery%
				FROM %table:SRA% SRA
				WHERE  SRA.RA_FILIAL BETWEEN %exp:cFilDe% AND %exp:cFilAte% 
					   AND SRA.RA_MAT BETWEEN %exp:cMatrDe% AND %exp:cMatrAte%
					   AND SRA.RA_CC BETWEEN %exp:cCCDe% AND %exp:cCCAte% 
					   AND SRA.RA_CATFUNC IN (%exp:cCatQuery%) 
					   AND SRA.RA_SITFOLH IN (%exp:cSitQuery%) 
	   				   AND SRA.%notDel%
	   			ORDER BY 1,2
	   		EndSql
		EndIf
	#ENDIF 

	Aadd(aTitle, OemToAnsi(STR0006))  //"Registros nao Integrados"
	Aadd( aLog,{} )
	
    If lVersao101
		oSelf:SetRegua1(SRA->(RecCount()))
		oSelf:SaveLog( STR0001 + " - " + STR0009) //"Calculo do Plano de Saude"##"Inicio do processamento"
	Else
		ProcRegua(SRA->(RecCount()))
	EndIf

	While (cAliasSRA)->( !Eof() )     

		If lVersao101
			If oSelf:lEnd 
				Break
			EndIf
		Else
			If lAbortPrint
				Break
			Endif
        EndIf

		If Eof() .Or. ( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT > cFilAte + cMatrAte )
			Exit
		Endif

		#IFNDEF TOP
		
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Consiste o De / Ate 										   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    		If ((cAliasSRA)->RA_CC < cCcDe .or. (cAliasSRA)->RA_CC > cCCAte ) .or. ; 
				((cAliasSRA)->RA_MAT < cMatrDe .or. (cAliasSRA)->RA_MAT > cMatrAte ) .or. ;  
				!( (cAliasSRA)->RA_SITFOLH $ cSituacao ) .or. !( (cAliasSRA)->RA_CATFUNC $ cCateg )
				dbSelectArea(cAliasSRA)
				dbSkip()
				Loop
			EndIf
		#ELSE
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Posiciona na tabela SRA - Fisica                    	 	   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			DbSelectArea( "SRA" )
			DbSetOrder( RetOrder( "SRA", "RA_FILIAL+RA_MAT" ))
			DbSeek( (cAliasSRA)->(RA_FILIAL+RA_MAT),.F.)
		#ENDIF
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Consiste Filiais e Acessos                                             ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF !( (cAliasSRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
			dbSelectArea(cAliasSRA)
			dbSkip()
			Loop
		EndIF
		
		If lVersao101
			oSelf:IncRegua1(OemToAnsi(STR0004) + "  " + (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME) //"Integrando o Calculo Plano de Saude de:"
		Else
			IncProc( (cAliasSRA)->RA_FILIAL + " - " + (cAliasSRA)->RA_MAT + " - " + SRA->RA_NOME )
		EndIf
		
		If !FP_CODFOL(@aCodFol,SRA->RA_FILIAL)
			Aadd(aTitle, OemToAnsi(STR0007))  //"Nao foi possivel carregar os Identificadores de Calculo!" 
			Aadd( aLog,{} )
			Exit
		Endif
		
		c1PdEmprTit := aCodFol[213,1]		//-- Base parte Empresa Assist.Medica
		c1PdEmprDep := aCodFol[725,1]		//-- Base parte Empresa Ass.Medica Dependentes
		c1PdEmprAgr := aCodFol[726,1]		//-- Base parte Empresa Ass.Medica Agregados
		c2PdEmprTit := aCodFol[717,1]		//-- Parte Empresa Assist.Odontologica Titular
		c2PdEmprDep := aCodFol[718,1]		//-- Parte Empresa Assist.Odontologica Dependente
 		c2PdEmprAgr := aCodFol[719,1]		//-- Parte Empresa Assist.Odontologica Agregado
	
		cSemana := If(SRA->RA_TIPOPGT=="S",cSemana,Space(GetSx3Cache("RC_SEMANA", "X3_TAMANHO")))

		DbSelectArea( "RHR" )
		DbSetOrder( 1 )
		DbSeek( (cAliasSRA)->(RA_FILIAL+RA_MAT) + cAnoMes, .F.)
		aMatPD	:= {}
		nLine	:= 0
		lNotPDEmp := .F.
		While !Eof() .and. RHR->(RHR_FILIAL+RHR_MAT+RHR_COMPPG) == (cAliasSRA)->(RA_FILIAL+RA_MAT) + cAnoMes
		
			If (RHR->RHR_ORIGEM == '1' .and. RHR->RHR_TPFORN == "1" .and. RHR->RHR_VLREMP > 0 .and. Empty(c1PdEmprTit)) .OR.;
				(RHR->RHR_ORIGEM == '2' .and. RHR->RHR_TPFORN == "1" .and.RHR->RHR_VLREMP > 0 .and. Empty(c1PdEmprDep)) .OR.; 
				(RHR->RHR_ORIGEM == '3' .and. RHR->RHR_TPFORN == "1" .and.RHR->RHR_VLREMP > 0 .and. Empty(c1PdEmprAgr)) .OR.;
				(RHR->RHR_ORIGEM == '1' .and. RHR->RHR_TPFORN == "2" .and. RHR->RHR_VLREMP > 0 .and. Empty(c2PdEmprTit)) .OR.;
				(RHR->RHR_ORIGEM == '2' .and. RHR->RHR_TPFORN == "2" .and.RHR->RHR_VLREMP > 0 .and. Empty(c2PdEmprDep)) .OR.; 
				(RHR->RHR_ORIGEM == '3' .and. RHR->RHR_TPFORN == "2" .and.RHR->RHR_VLREMP > 0 .and. Empty(c2PdEmprAgr))			
				lNotPDEmp := .T.
				Exit
			EndIf

			If Len( aMatPD ) > 0
				nLine := aScan( aMatPD, { |x,y| x[1] == RHR->RHR_PD } )
			EndIf
		
			cPDFind := "" 
			If RHR->RHR_ORIGEM == "1" .and. RHR->RHR_TPFORN == "1"
				cPDFind := c1PdEmprTit
			ElseIf RHR->RHR_ORIGEM == "2" .and. RHR->RHR_TPFORN == "1"
				cPDFind := c1PdEmprDep
			ElseIf RHR->RHR_ORIGEM == "3" .and. RHR->RHR_TPFORN == "1"
				cPDFind := c1PdEmprAgr
			ElseIf RHR->RHR_ORIGEM == "1" .and. RHR->RHR_TPFORN == "2"
				cPDFind := c2PdEmprTit
			ElseIf RHR->RHR_ORIGEM == "2" .and. RHR->RHR_TPFORN == "2"
				cPDFind := c2PdEmprDep
			ElseIf RHR->RHR_ORIGEM == "3" .and. RHR->RHR_TPFORN == "2"
				cPDFind := c2PdEmprAgr
			EndIf

			If nLine == 0
				aAdd( aMatPD, {	RHR->RHR_PD, RHR->RHR_VLRFUN } )
				nLine := aScan( aMatPD, { |x,y| x[1] == cPDFind } )
				If nLine == 0
					aAdd( aMatPD, {	cPDFind, RHR->RHR_VLREMP } )
				Else
					aMatPD[nLine, 2] += RHR->RHR_VLREMP
				EndIf				
			Else
				aMatPD[nLine, 2] += RHR->RHR_VLRFUN
				nLine := aScan( aMatPD, { |x,y| x[1] == cPDFind } )
				If nLine > 0
					aMatPD[nLine, 2] += RHR->RHR_VLREMP
				Else
					aAdd( aMatPD, {	cPDFind, RHR->RHR_VLREMP } )
				EndIf
			EndIf
				
			DbSelectArea( "RHR" )
			DbSkip()
		Enddo
  
		If !lNotPDEmp
		
			// Gravacao dos Registros        
			nIndice := RetOrder( "SRC", "RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ" )
			Begin Transaction 
				For nI := 1 To Len( aMatPD )
					// Somente gravar verbas com valor
					If aMatPD[nI,2] > 0.00
						lGrava := .T.
						DbSelectArea("SRC")
						DbSetOrder( nIndice )
						DbSeek( SRA->(RA_FILIAL+RA_MAT) + aMatPD[nI, 1] + SRA->RA_CC + cSemana, .F. )
						If ! Eof()
							If nSobrepor == 1
								SRC->( RecLock( "SRC" , .F. ) )
							Else
								Aadd( aLog[1], SRA->RA_FILIAL + "  " + SRA->RA_MAT + "-" + SRA->RA_NOME + "   " + aMatPD[nI, 1] + "   " + Str( aMatPD[nI, 2], 12, 2) ) 
								lGrava := .F.
							EndIf
						Else
							SRC->( RecLock( "SRC" , .T. ) )
						EndIf
						
						If lGrava
							SRC->RC_FILIAL 	:= 	SRA->RA_FILIAL
							SRC->RC_MAT 	:= 	SRA->RA_MAT
							SRC->RC_CC		:= 	SRA->RA_CC
							SRC->RC_PD		:= 	aMatPD[nI,1]
							SRC->RC_SEMANA 	:=	cSemana  //So para semanalista
							SRC->RC_DTREF	:=  dDataRef
							SRC->RC_TIPO1	:= 	"V"
							SRC->RC_TIPO2	:= 	"G"
							SRC->RC_HORAS	:= 	0
							SRC->RC_VALOR	:= 	aMatPD[nI,2]
							SRC->RC_PARCELA	:= 	0
							SRC->RC_SEQ		:= 	""
							If lTemItem
								SRC->RC_ITEM := SRA->RA_ITEM
							EndIf
							If lTemClVl
								SRC->RC_CLVL := SRA->RA_CLVL
							EndIf
	
							MsUnLock()
						EndIf
					EndIf
		        Next nI
	
	        End Transaction 
	    Else
			Help(,,'HELP',,OemToAnsi(STR0008),1,0)	//"Nao existem verbas vinculadas aos Identificadores de Bases de Assistencia Medica e Odontologica!"
	      	Exit
	    EndIf    
		DbSelectArea( cAliasSRA )
		DbSkip()
	EndDo
	
	If (Select( "QSRA" ) > 0)
		QSRA->(DbCloseArea())
	EndIf

	If lVersao101
		oSelf:SaveLog( STR0001+" - "+STR0010) //"Calculo da Folha de Pagamento"##"Termino do processamento"
	EndIf
		
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Apresenta com Log de erros                              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	fMakeLog(aLog,aTitle,,,"PS"+cAnoMes,STR0005,"M","P",,.F.)  //"LOG de Ocorrencias - Dissidio"
	
Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fSqlIN			³Autor³  Mauricio Takakura³ Data ³24/10/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Separar os itens para incluir como IN na query              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function fSqlIN( cTexto, nStep )

	Local cRet := ""
	Local i
	 
	cTexto := Rtrim( cTexto )
	
	If Len( cTexto ) > 0
	   For i := 1 To Len( cTexto ) Step nStep
	       cRet += "'" + SubStr( cTexto, i, nStep ) + "'"
	        
	       If i + nStep <= Len( cTexto )
	          cRet += ","
	       EndIf
	   Next
	EndIf
	If Empty(cRet)
		cRet := "''"
	EndIf

Return( cRet )     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Gustavo M.          º Data ³  29/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste no arquivo de grupos de perguntas.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPM009                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()

Local aRegs		:= {}
Local aHelpPor	:= {}

Local cPerg       := "GPM009    "

Aadd(aHelpPor,"Informe a Data de Referência que ")
Aadd(aHelpPor,"será utilizada como Período.")

Aadd(aRegs,{cPerg,"01", "Data de Referencia ?","¿Fecha de Referencia ?","Reference Date ?","MV_CH1","D", 8 , 0, 0 ,"G","naovazio", "mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S",aHelpPor,aHelpPor,aHelpPor})

ValidPerg(aRegs,cPerg,.F.)

Return Nil