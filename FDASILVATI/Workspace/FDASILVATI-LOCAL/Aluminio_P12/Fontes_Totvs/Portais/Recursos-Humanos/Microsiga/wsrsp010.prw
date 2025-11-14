#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "WSRSP010.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSRSP010  ³ Autor ³Emerson Grassi Rocha   ³ Data ³20/04/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela manutencao de Curriculos.	    ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH			                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service 						                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSERVICE RhCurriculum DESCRIPTION "Cadastro de Candidatos <b>(Curriculo)</b>"

	WSDATA UserCode                 AS String
	WSDATA CurricCpf				AS String 
	WSDATA CurricPass				AS String OPTIONAL
	WSDATA nTipo					AS Integer OPTIONAL
	
	WSDATA Header                   AS Array Of BrwHeader
	WSDATA HeaderName               AS String
	
	WSDATA Curric		   			AS Curriculum OPTIONAL 
	WSDATA Curric1					AS Curriculum1 OPTIONAL	                          
	WSDATA CurricNum				AS String
	
	WSDATA Personal					As Pers OPTIONAL
	
	WSDATA WsNull                 	AS String
        

    WSMETHOD GetCurriculum  	DESCRIPTION "Método de visualização do Curriculo"
    WSMETHOD SetCurriculum 		DESCRIPTION "Método de inclusão/alteração do Curriculo"
    WSMETHOD GetEmail			DESCRIPTION "Metodo para consulta de E-mail"
    WSMETHOD GetEmail2			DESCRIPTION "Metodo para envio de E-mail"
    
ENDWSSERVICE

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetCurriculum ³Autor  ³ Emerson Grassi Rocha  ³ Data ³22/04/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de Manutencao dos dados do Curriculo.		           	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     	   ³±±
±±³			 ³ExpC2: CPF	 			                                  	   ³±±
±±³			 ³ExpC3: Senha	 			                                  	   ³±±
±±³			 ³ExpN1: Tipo ( 1-Inclusao, 2-Atualizacao)                     	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo devolve a tabela de Curriculos conforme a estrutura  ³±±
±±³          ³da mesma                                                    	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH				                                  	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD GetCurriculum WSRECEIVE UserCode,CurricCpf,CurricPass,nTipo WSSEND Curric WSSERVICE RhCurriculum

Local aArea    	:= GetArea()
Local lRetorno	:= .T. 
Local cChave	:= ""
Local cChave2	:= ""
Local nx		:= 0  
Local cTipo		:= "" 
Local aCombo	:= {}     

//Variaveis de Indice Temporario
Local cArqSQM
Local nIndSQM
Local cArqSQL
Local nIndSQL
Local cIndCond

Local cQuery 	:= ""
Local aSQLFields	:= {}
Local nSQLFields	:= 0
Local cQrySQLFields	:= ""

Local aSQMFields	:= {}
Local nSQMFields	:= 0
Local cQrySQMFields	:= ""  
  
// Utilizar Usuario "ADMINISTRADOR" para teste   // Retirar do programa
If ::UserCode=="ADMINISTRADOR" .Or. PrtChkUser(::UserCode,"RhCurriculum")

	If ::nTipo == 1 //Inclusao
		
		dbSelectArea("SQG")
		dbSetOrder(3)		//CPF
		If dbSeek(xFilial("SQG")+::CurricCpf)
			SetSoapFault("GetCurriculum","Candidato ja esta cadastrado, favor escolher opcao 'Atualização'")
			Return( .F. )
	    EndIf     
	    
	Else 			//Atualizacao

		dbSelectArea("SQG")
		dbSetOrder(3)		//CPF
		If dbSeek(xFilial("SQG")+::CurricCpf)
			If 	( AllTrim(SQG->QG_SENHA) != AllTrim(::CurricPass) ) .Or.;
			 	( Len(AllTrim(SQG->QG_SENHA)) != Len(AllTrim(::CurricPass)) )
		 	
				SetSoapFault("GetCurriculum",STR0004)	//"Senha incorreta"
				Return( .F. )
			EndIf
		Else
			SetSoapFault("GetCurriculum","Candidato nao esta cadastrado, favor escolher opcao 'Inclusão'")
			Return( .F. )		
	    EndIf     
	  
	EndIf
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados do Candidato													   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric1:Curriculum 			:= SQG->QG_CURRIC			//Curriculo
	::Curric:Curric1:AreaCode				:= SQG->QG_AREA				//Area
	::Curric:Curric1:Name 					:= SQG->QG_NOME				//Nome do Candidato
	::Curric:Curric1:Address				:= SQG->QG_ENDEREC			//Endereco
	::Curric:Curric1:AddressComplement		:= SQG->QG_COMPLEM			//Complem
	::Curric:Curric1:Zone					:= SQG->QG_BAIRRO			//Bairro
	::Curric:Curric1:District				:= SQG->QG_MUNICIP			//Municip
	::Curric:Curric1:State					:= SQG->QG_ESTADO			//Estado
	::Curric:Curric1:ZipCode				:= SQG->QG_CEP				//Cep
	::Curric:Curric1:Phone					:= SQG->QG_FONE				//Fone
	::Curric:Curric1:Id						:= SQG->QG_RG				//RG
	::Curric:Curric1:Cpf					:= SQG->QG_CIC				//CPF
	::Curric:Curric1:EmployBookNr			:= SQG->QG_NUMCP			//Num CP
	::Curric:Curric1:EmployBookSr			:= SQG->QG_SERCP			//Serie CP
	::Curric:Curric1:EmployBookState		:= SQG->QG_UFCP				//UF CP
	::Curric:Curric1:DrivingLicense			:= SQG->QG_HABILIT			//Habilitacao
	::Curric:Curric1:ReservistCard			:= SQG->QG_RESERV			//Reservista
	::Curric:Curric1:VotingCard				:= SQG->QG_TITULOE			//Titulo Eleitor
	::Curric:Curric1:ElectoralDistrict		:= SQG->QG_ZONASEC			//Zona Eleitoral
	::Curric:Curric1:FathersName			:= SQG->QG_PAI				//Pai
	::Curric:Curric1:MothersName			:= SQG->QG_MAE	 			//Mae
	::Curric:Curric1:Gender					:= SQG->QG_SEXO				//Sexo
	::Curric:Curric1:MaritalStatus			:= SQG->QG_ESTCIV			//Estado Civil
	::Curric:Curric1:Origin					:= SQG->QG_NATURAL			//Naturalidade
	::Curric:Curric1:Nationality			:= SQG->QG_NACIONA			//Nacionalidade
	::Curric:Curric1:ArrivalYear			:= SQG->QG_ANOCHEG			//Ano de Chegada
	::Curric:Curric1:DateofBirth			:= SQG->QG_DTNASC			//Data de Nascimento
	::Curric:Curric1:RegisterDate			:= SQG->QG_DTCAD			//Data de Cadastro
	::Curric:Curric1:PositonAimed			:= SQG->QG_DESCFUN			//Cargo pretendido
	::Curric:Curric1:LastSalary				:= SQG->QG_ULTSAL			//Ultimo Salario
	::Curric:Curric1:ExpectedSalary			:= SQG->QG_PRETSAL			//Pretensao Salarial
	::Curric:Curric1:Analisys				:= MSMM(SQG->QG_ANALISE)	//Analise
	::Curric:Curric1:Pis					:= SQG->QG_PIS				//Pis
	::Curric:Curric1:Experience				:= MSMM(SQG->QG_EXPER)		//Experiencia
	::Curric:Curric1:Designation			:= SQG->QG_INDICAD			//Indicacao
	::Curric:Curric1:TestGrade				:= SQG->QG_NOTA				//Nota
	::Curric:Curric1:CurriculumStatus		:= SQG->QG_SITUAC			//Situac
	::Curric:Curric1:CostCenterCode			:= SQG->QG_CC				//Centro de Custos
	::Curric:Curric1:MeansSent				:= SQG->QG_MEIO_EN			//Meio Enviado
	::Curric:Curric1:TestDate				:= SQG->QG_DTTESTE			//Data de Teste
	::Curric:Curric1:WorkedTime				:= SQG->QG_TPTRAB			//Tempo de Trabalho
	::Curric:Curric1:ExperienceTime			:= SQG->QG_TPEXPER			//Tempo de Experiencia na Area
	::Curric:Curric1:ApplicantGroup			:= SQG->QG_GRUPO			//Grupo do Cargo
	::Curric:Curric1:EmployeeRegistration	:= SQG->QG_MAT				//Matricula (Quando funcionario)

	::Curric:Curric1:Email					:= SQG->QG_EMAIL			//Email
	::Curric:Curric1:MobilePhone			:= SQG->QG_FONECEL			//Celular
	::Curric:Curric1:BusinessPhone	       	:= SQG->QG_FONECOM			//Fone Comercial
	::Curric:Curric1:PassWord		       	:= SQG->QG_SENHA			//Senha

	::Curric:Curric1:JobAbroad		       	:= SQG->QG_EXTER			//Trabalhar no Exterior
	::Curric:Curric1:Partner		       	:= SQG->QG_PARCEIR			//Trabalha em Cliente/Parceiro
	::Curric:Curric1:HandCapped		       	:= SQG->QG_DFISICO			//Deficiente fisico
	If SQG->(FieldPos("QG_DESCDEF")) > 0
		::Curric:Curric1:HandCappedDesc	       	:= SQG->QG_DESCDEF			//Descricao da deficiencia fisica
	EndIf
	::Curric:Curric1:Hierarchical	       	:= SQG->QG_NIVHIER			//Nivel Hierarquico
	::Curric:Curric1:Font			       	:= SQG->QG_FONTE			//Fonte de Recrutamento
	
	UserFields("SQG",@::Curric:Curric1:UserFields)						//Campos usuario

	cChave := SQG->QG_CURRIC

   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Historico Profissional												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

   
	// Criacao de indice temporario para o SQM (Cursos)
	DbSelectArea("SQM")
	DbSetOrder(1)
	dbGoTop()
	
	#IFNDEF TOP
		cArqSQM  := CriaTrab(NIL,.F.)
		cIndCond := "QM_FILIAL+QM_CURRIC+DESCEND(DTOS(QM_DATA))"
		IndRegua("SQM",cArqSQM,cIndCond,,,,.F.) 
		nIndSQM := RetIndex("SQM")
	
		DbSelectArea("SQM")                      
		dbSetIndex(cArqSQM+OrdBagExt()) 
		dbSetOrder(nIndSQM+1)
	
	#ELSE
	
		aSQMFields := ( "SQM" )->( dbStruct() )
		nSQMFields := Len( aSQMFields )
	
		cQrySQMFields := ""
		For nX := 1 To nSQMFields
			cQrySQMFields += aSQMFields[ nX , 01 ] + If(nSQMFields != nx, ", ","")
		Next nX
		
		cQuery := "SELECT "
		cQuery += cQrySQMFields
		cQuery += " FROM "
		cQuery += InitSqlName( "SQM" )+" SQM "
		cQuery += " WHERE QM_FILIAL = '"+ xFilial("SQM")+ "' AND QM_CURRIC = '"+cChave+"' AND SQM.D_E_L_E_T_ <> '*' "
		cQuery += "ORDER BY "+SqlOrder("QM_FILIAL+QM_CURRIC+QM_DATA") + " DESC" 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reorganiza query para reconhecimento em MSSQL          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		cQuery := ChangeQuery(cQuery)
		
		dbSelectArea("SQM")
		dbCloseArea()  //Fecha o SQM para uso da Query  
		
		IF ( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQM",.T.,.T.) )
			For nX := 1 To nSQMFields
				IF ( aSQMFields[nX,2] <> "C" )
				   	TcSetField("SQM",aSQMFields[nX,1],aSQMFields[nX,2],aSQMFields[nX,3],aSQMFields[nX,4])
				EndIF
			Next nX    
		EndIf	
	#ENDIF	
		
	// Criacao de indice temporario para o SQL (Historico Profissional)	
	DbSelectArea("SQL")  
	DbSetOrder(1)
	dbGoTop()
		
	#IFNDEF TOP
		cArqSQL  := CriaTrab(NIL,.F.)
		cIndCond := "QL_FILIAL+QL_CURRIC+DESCEND(DTOS(QL_DTADMIS))"
		IndRegua("SQL",cArqSQL,cIndCond,,,,.F.)
		nIndSQL := RetIndex("SQL")  
	
		DbSelectArea("SQL")  
		dbSetIndex(cArqSQL+OrdBagExt())
		dbSetOrder(nIndSQL+1)
	
	#ELSE  
	
		aSQLFields := ( "SQL" )->( dbStruct() )
		nSQLFields := Len( aSQLFields )
	
		cQrySQLFields := ""
		For nX := 1 To nSQLFields
			cQrySQLFields += aSQLFields[ nX , 01 ] + If(nSQLFields != nx, ", ","")
		Next nX
		
		cQuery := "SELECT "
		cQuery += cQrySQLFields
		cQuery += " FROM "
		cQuery += InitSqlName( "SQL" )+" SQL "
		cQuery += " WHERE QL_FILIAL = '"+ xFilial("SQL")+ "' AND QL_CURRIC = '"+cChave+"' AND SQL.D_E_L_E_T_ <> '*' "
		cQuery += "ORDER BY "+SqlOrder("QL_FILIAL+QL_CURRIC+QL_DTADMIS") + " DESC" 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reorganiza query para reconhecimento em MSSQL          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		cQuery := ChangeQuery(cQuery)
		
		dbSelectArea("SQL")
		dbCloseArea()  //Fecha o SQL para uso da Query  
		
		IF ( lQueryOpened := MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL",.T.,.T.) )
			For nX := 1 To nSQLFields
				IF ( aSQLFields[nX,2] <> "C" )
				   	TcSetField("SQL",aSQLFields[nX,1],aSQLFields[nX,2],aSQLFields[nX,3],aSQLFields[nX,4])
				EndIF
			Next nX    
		EndIf	
	#ENDIF	
	
	cChave2 := "SQL->QL_CURRIC"

	::Curric:Curric1:ListofHistory 	:= {}
	nx 		:= 0
	
	dbSelectArea("SQL")
	
	#IFNDEF TOP
	If !Empty(cChave) .And. dbSeek(xFilial("SQL")+cChave)
	#ELSE
	dbGoTop()
	#ENDIF
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2)
			aadd(::Curric:Curric1:ListofHistory,WSClassNew("History"))
			nx++
			::Curric:Curric1:ListofHistory[nx]:AdmissionDate 	:= SQL->QL_DTADMIS			//Dt Admissao
			::Curric:Curric1:ListofHistory[nx]:DismissalDate 	:= SQL->QL_DTDEMIS			//Dt Demissao
			::Curric:Curric1:ListofHistory[nx]:Activity			:= Msmm(SQL->QL_ATIVIDA)	//Atividades
			::Curric:Curric1:ListofHistory[nx]:AreaCode			:= SQL->QL_AREA				//Area
			::Curric:Curric1:ListofHistory[nx]:Company			:= SQL->QL_EMPRESA			//Empresa
			::Curric:Curric1:ListofHistory[nx]:FunctionCode		:= SQL->QL_FUNCAO			//Funcao
			
			UserFields("SQL",@::Curric:Curric1:ListofHistory[nx]:UserFields)				// Campos usuario
			
			dbSkip()
		EndDo
	#IFNDEF TOP		
	EndIf
	#ENDIF
		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Formacao do Candidato												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	cChave2 := "SQM->QM_CURRIC"
	::Curric:Curric1:ListofGraduation := {}
	nx 		:= 0
	
	dbSelectArea("SQM")
	#IFNDEF TOP		
	If !Empty(cChave) .And. dbSeek(xFilial("SQM")+cChave)
	#ELSE
		dbGoTop()
	#ENDIF	
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2)   
			cTipo := FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1)
			If Val(cTipo) == 1
				aadd(::Curric:Curric1:ListofGraduation,WSClassNew("Graduation"))
				nx++
				::Curric:Curric1:ListofGraduation[nx]:Entity 			:= SQM->QM_ENTIDAD							//Entidade
				::Curric:Curric1:ListofGraduation[nx]:GraduationDate	:= SQM->QM_DATA								//Data conclusao
				::Curric:Curric1:ListofGraduation[nx]:CourseCode 		:= SQM->QM_CURSO							//Codigo do Curso
				::Curric:Curric1:ListofGraduation[nx]:CourseDescr		:= FDesc("SQT",SQM->QM_CURSO,"QT_DESCRIC")	//Curriculo
				::Curric:Curric1:ListofGraduation[nx]:Education 		:= SQM->QM_ESCOLAR							//Escolaridade
				::Curric:Curric1:ListofGraduation[nx]:Type		 		:= cTipo									//Tipo de Curso
				::Curric:Curric1:ListofGraduation[nx]:Grade		 		:= SQM->QM_NIVEL							//Nivel da Graduacao
				::Curric:Curric1:ListofGraduation[nx]:EmployCourse		:= SQM->QM_CDCURSO							//Curso Funcionario
				::Curric:Curric1:ListofGraduation[nx]:EmployDescCourse	:= FDesc("RA1",SQM->QM_CDCURSO,"RA1_DESC")	//Desc. Curso Funcionario
				::Curric:Curric1:ListofGraduation[nx]:EmployEntity		:= SQM->QM_CDENTID							//Entidade Funcionario
				::Curric:Curric1:ListofGraduation[nx]:EmployDescEntity	:= FDesc("RA0",SQM->QM_CDENTID,"RA0_DESC")	//Desc. Entidade Funcionario
				
				UserFields("SQM",@::Curric:Curric1:ListofGraduation[nx]:UserFields)									// Campos usuario
			EndIf
			dbSkip()
		EndDo
	#IFNDEF TOP				
	EndIf
	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Certificacoes do Candidato											   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave2 := "SQM->QM_CURRIC"
	::Curric:Curric1:ListofCertification := {}
	nx 		:= 0
	
                       
	dbSelectArea("SQM")
	#IFNDEF TOP				
	If !Empty(cChave) .And. dbSeek(xFilial("SQM")+cChave)
	#ELSE
	dbGoTop()
	#ENDIF		
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2)
			cTipo := FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1)
//			If Val(cTipo) == 2
			If Val(cTipo) == 5 //Microsiga
			
				aadd(::Curric:Curric1:ListofCertification,WSClassNew("Certification"))
				nx++
				::Curric:Curric1:ListofCertification[nx]:Entity 			:= SQM->QM_ENTIDAD							//Entidade
				::Curric:Curric1:ListofCertification[nx]:GraduationDate		:= SQM->QM_DATA								//Data conclusao
				::Curric:Curric1:ListofCertification[nx]:CourseCode 		:= SQM->QM_CURSO							//Codigo do Curso
				::Curric:Curric1:ListofCertification[nx]:CourseDescr		:= FDesc("SQT",SQM->QM_CURSO,"QT_DESCRIC")	//Curriculo
				::Curric:Curric1:ListofCertification[nx]:Education 			:= SQM->QM_ESCOLAR							//Escolaridade
				::Curric:Curric1:ListofCertification[nx]:Type		 		:= cTipo									//Tipo de Curso
				::Curric:Curric1:ListofCertification[nx]:EmployCourse		:= SQM->QM_CDCURSO							//Curso Funcionario
				::Curric:Curric1:ListofCertification[nx]:EmployDescCourse	:= FDesc("RA1",SQM->QM_CDCURSO,"RA1_DESC")	//Desc. Curso Funcionario
				::Curric:Curric1:ListofCertification[nx]:EmployEntity		:= SQM->QM_CDENTID							//Entidade Funcionario
				::Curric:Curric1:ListofCertification[nx]:EmployDescEntity	:= FDesc("RA0",SQM->QM_CDENTID,"RA0_DESC")	//Desc. Entidade Funcionario
				
				UserFields("SQM",@::Curric:Curric1:ListofCertification[nx]:UserFields)									// Campos usuario
			EndIf
			dbSkip()
		EndDo
	#IFNDEF TOP				
	EndIf
	#ENDIF
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Idiomas do Candidato												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	cChave2 := "SQM->QM_CURRIC"
	::Curric:Curric1:ListofLanguages := {}
	nx 		:= 0

	dbSelectArea("SQM")
	#IFNDEF TOP				
	If !Empty(cChave) .And. dbSeek(xFilial("SQM")+cChave)
	#ELSE
	dbGoTop()
	#ENDIF		
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2)
			cTipo := FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1)
//			If Val(cTipo) == 3
			If Val(cTipo) == 6	//Microsiga
			
				aadd(::Curric:Curric1:ListofLanguages,WSClassNew("Languages"))
				nx++
				::Curric:Curric1:ListofLanguages[nx]:Entity 			:= SQM->QM_ENTIDAD							//Entidade
				::Curric:Curric1:ListofLanguages[nx]:GraduationDate		:= SQM->QM_DATA								//Data conclusao
				::Curric:Curric1:ListofLanguages[nx]:CourseCode 		:= SQM->QM_CURSO							//Codigo do Curso
				::Curric:Curric1:ListofLanguages[nx]:CourseDescr		:= FDesc("SQT",SQM->QM_CURSO,"QT_DESCRIC")	//Curriculo
				::Curric:Curric1:ListofLanguages[nx]:Education 			:= SQM->QM_ESCOLAR							//Escolaridade
				::Curric:Curric1:ListofLanguages[nx]:Type		 		:= cTipo									//Tipo de Curso
				::Curric:Curric1:ListofLanguages[nx]:Grade		 		:= SQM->QM_NIVEL							//Nivel do Idioma				
				::Curric:Curric1:ListofLanguages[nx]:EmployCourse		:= SQM->QM_CDCURSO							//Curso Funcionario
				::Curric:Curric1:ListofLanguages[nx]:EmployDescCourse	:= FDesc("RA1",SQM->QM_CDCURSO,"RA1_DESC")	//Desc. Curso Funcionario
				::Curric:Curric1:ListofLanguages[nx]:EmployEntity		:= SQM->QM_CDENTID							//Entidade Funcionario
				::Curric:Curric1:ListofLanguages[nx]:EmployDescEntity	:= FDesc("RA0",SQM->QM_CDENTID,"RA0_DESC")	//Desc. Entidade Funcionario
				
				UserFields("SQM",@::Curric:Curric1:ListofLanguages[nx]:UserFields)									// Campos usuario
			EndIf
			dbSkip()
		EndDo
	#IFNDEF TOP				
	EndIf
	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cursos do Candidato													   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave2 := "SQM->QM_CURRIC"
	::Curric:Curric1:ListofCourses := {}
	nx 		:= 0
	
	dbSelectArea("SQM")
	#IFNDEF TOP				
	If !Empty(cChave) .And. dbSeek(xFilial("SQM")+cChave)
	#ELSE
	dbGoTop()
	#ENDIF		
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2) 
			cTipo := FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1)
//			If Val(cTipo) == 4
			If Val(cTipo) == 3 //Microsiga             
			
				aadd(::Curric:Curric1:ListofCourses,WSClassNew("Courses"))
				nx++
				::Curric:Curric1:ListofCourses[nx]:Entity 			:= SQM->QM_ENTIDAD							//Entidade
				::Curric:Curric1:ListofCourses[nx]:GraduationDate	:= SQM->QM_DATA								//Data conclusao
				::Curric:Curric1:ListofCourses[nx]:CourseCode 		:= SQM->QM_CURSO							//Codigo do Curso
				::Curric:Curric1:ListofCourses[nx]:CourseDescr		:= FDesc("SQT",SQM->QM_CURSO,"QT_DESCRIC")	//Curriculo
				::Curric:Curric1:ListofCourses[nx]:Education 		:= SQM->QM_ESCOLAR							//Escolaridade
				::Curric:Curric1:ListofCourses[nx]:Type		 		:= cTipo									//Tipo de Curso
				::Curric:Curric1:ListofCourses[nx]:EmployCourse		:= SQM->QM_CDCURSO							//Curso Funcionario
				::Curric:Curric1:ListofCourses[nx]:EmployDescCourse	:= FDesc("RA1",SQM->QM_CDCURSO,"RA1_DESC")	//Desc. Curso Funcionario
				::Curric:Curric1:ListofCourses[nx]:EmployEntity		:= SQM->QM_CDENTID							//Entidade Funcionario
				::Curric:Curric1:ListofCourses[nx]:EmployDescEntity	:= FDesc("RA0",SQM->QM_CDENTID,"RA0_DESC")	//Desc. Entidade Funcionario
				
				UserFields("SQM",@::Curric:Curric1:ListofCourses[nx]:UserFields)									// Campos usuario
			EndIf
			dbSkip()
		EndDo
	#IFNDEF TOP				
	EndIf
	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Qualificacoes do candidato 											   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	cChave2	:= "SQI->QI_CURRIC"
	::Curric:Curric1:ListofQualification := {}
	nx 		:= 0		
	
	dbSelectArea("SQI")
	dbSetOrder(1)
	If !Empty(cChave) .And. dbSeek(xFilial("SQI")+cChave)
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2)
			aadd(::Curric:Curric1:ListofQualification,WSClassNew("Qualification"))
			nx++
			::Curric:Curric1:ListofQualification[nx]:Group 			:= SQI->QI_GRUPO							//Grupo
			::Curric:Curric1:ListofQualification[nx]:GroupDescr		:= FDesc("SQ0",SQI->QI_GRUPO,"Q0_DESCRIC")	//Descricao do Grupo
			::Curric:Curric1:ListofQualification[nx]:Factor			:= SQI->QI_FATOR							//Fator
			::Curric:Curric1:ListofQualification[nx]:FatorDescr		:= FDesc("SQ1",SQI->QI_GRUPO+SQI->QI_FATOR,"Q1_DESCSUM") //Descricao do Fator
			::Curric:Curric1:ListofQualification[nx]:Degree			:= SQI->QI_GRAU								//Grau
			::Curric:Curric1:ListofQualification[nx]:DegreeDescr	:= FDesc("SQ2",SQI->QI_GRUPO+SQI->QI_FATOR+SQI->QI_GRAU,"Q2_DESC") //Descricao do Grau
			::Curric:Curric1:ListofQualification[nx]:DateFactor		:= SQI->QI_DATA	 
			
			UserFields("SQI",@::Curric:Curric1:ListofQualification[nx]:UserFields)								// Campos usuario
			
			dbSkip()
		EndDo
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Avaliacoes do Candidato												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave2	:= "SQR->QR_CURRIC"
	::Curric:Curric1:ListofEvaluation := {}
	nx 		:= 0		
	
	dbSelectArea("SQR")
	dbSetOrder(1)
	If !Empty(cChave) .And. dbSeek(xFilial("SQR")+cChave)
		While !Eof() .And. Alltrim(cChave) == Alltrim(&cChave2)
			aadd(::Curric:Curric1:ListofEvaluation,WSClassNew("Evaluation"))
			nx++
			::Curric:Curric1:ListofEvaluation[nx]:Registration		:= SQR->QR_MAT							//Matricula func.
			::Curric:Curric1:ListofEvaluation[nx]:Evaluation		:= SQR->QR_TESTE						//Avaliacao
			::Curric:Curric1:ListofEvaluation[nx]:DescEvaluation	:= FDesc("SQQ",SQR->QR_TESTE,"QQ_DESCRIC")	//Descricao do Teste
			::Curric:Curric1:ListofEvaluation[nx]:Subject			:= SQR->QR_TOPICO						//Topico
			::Curric:Curric1:ListofEvaluation[nx]:DescSubject		:= FDesc("SX5",SQR->QR_TOPICO,"X5_DESCRI")	//Descricao do Topico
			::Curric:Curric1:ListofEvaluation[nx]:Question			:= SQR->QR_QUESTAO							//Questao
			::Curric:Curric1:ListofEvaluation[nx]:DescQuestion		:= FDesc("SQO",SQR->QR_QUESTAO,"QO_QUEST",50) //Descricao da Questao
			::Curric:Curric1:ListofEvaluation[nx]:Alternative		:= SQR->QR_ALTERNA						//Alternativa
			::Curric:Curric1:ListofEvaluation[nx]:DescAlternative	:= FDesc("SQP",SQR->QR_QUESTAO+SQR->QR_ALTERNA,"QP_DESCRIC")	//Descricao do Teste
			::Curric:Curric1:ListofEvaluation[nx]:Adjustment		:= SQR->QR_RESULTA						//Resultado %
			::Curric:Curric1:ListofEvaluation[nx]:DescAnswer		:= Msmm(SQR->QR_MRESPOS)				//Avaliacao
			::Curric:Curric1:ListofEvaluation[nx]:Duration			:= SQR->QR_DURACAO						//Duracao
			
			UserFields("SQR",@::Curric:Curric1:ListofEvaluation[nx]:UserFields)							// Campos usuario
			
			dbSkip()
		EndDo
	EndIf
   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 							Tabelas				   					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Areas							   					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::Curric:Curric2:ListOfArea := {}
	nx 			:= 0		
	cChave	:= "R1" 
	
	dbSelectArea("SX5") 
	dbSetOrder(1)
	If dbSeek(xFilial("SX5")+cChave)
		While !Eof() .And. SX5->X5_TABELA == cChave
			aadd(::Curric:Curric2:ListOfArea,WSClassNew("Area"))
			nx++ 
			
		 	::Curric:Curric2:ListOfArea[nx]:AreaCode			:= SX5->X5_CHAVE	//Codigo da Area
		 	::Curric:Curric2:ListOfArea[nx]:AreaDescription		:= SX5->X5_DESCRI	//Descricao da Area
		 	
		 	dbSkip()
		 EndDo
	EndIf
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de UF												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfFederalUnit := {}
	nx 			:= 0		
	cChave	:= "12" 
	
	dbSelectArea("SX5") 
	dbSetOrder(1)
	If dbSeek(xFilial("SX5")+cChave)
		While !Eof() .And. SX5->X5_TABELA == cChave
			aadd(::Curric:Curric2:ListOfFederalUnit,WSClassNew("FederalUnit"))
			nx++ 
			
			::Curric:Curric2:ListOfFederalUnit[nx]:FederalUnitCode			:= SX5->X5_CHAVE	//Codigo da UF
			::Curric:Curric2:ListOfFederalUnit[nx]:FederalUnitDescription 	:= SX5->X5_DESCRI	//Descricao UF
			
		 	dbSkip()
		 EndDo
	EndIf
			

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Estado Civil					   					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfMaritalStatus := {}
	nx 			:= 0		
	cChave	:= "33" 
	
	dbSelectArea("SX5") 
	dbSetOrder(1)
	If dbSeek(xFilial("SX5")+cChave)
		While !Eof() .And. SX5->X5_TABELA == cChave
			aadd(::Curric:Curric2:ListOfMaritalStatus,WSClassNew("MaritalStatus"))
			nx++ 
			
			::Curric:Curric2:ListOfMaritalStatus[nx]:MaritalStatusCode			:= SX5->X5_CHAVE	//Codigo do Estado Civil
			::Curric:Curric2:ListOfMaritalStatus[nx]:MaritalStatusDescription 	:= SX5->X5_DESCRI	//Descricao do Estado Civil
			
		 	dbSkip()
		 EndDo
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Nacionalidades				 					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfNationality := {}
	nx 			:= 0		
	cChave	:= "34" 
	
	dbSelectArea("SX5") 
	dbSetOrder(1)
	If dbSeek(xFilial("SX5")+cChave)
		While !Eof() .And. SX5->X5_TABELA == cChave
			aadd(::Curric:Curric2:ListOfNationality,WSClassNew("Nationality"))
			nx++ 
			
			::Curric:Curric2:ListOfNationality[nx]:NationalityCode			:= SX5->X5_CHAVE	//Codigo da Nacionalidade
			::Curric:Curric2:ListOfNationality[nx]:NationalityDescription 	:= SX5->X5_DESCRI	//Descricao da Nacionalidade
			
		 	dbSkip()
		 EndDo
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Grupos					   						   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfGroup := {}
	nx 	:= 0		

	dbSelectArea("SQ0")  
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
		aadd(::Curric:Curric2:ListOfGroup,WSClassNew("Group"))
		nx++ 
			
		::Curric:Curric2:ListOfGroup[nx]:GroupCode			:= SQ0->Q0_GRUPO	//Codigo do Grupo
		::Curric:Curric2:ListOfGroup[nx]:GroupDescription 	:= SQ0->Q0_DESCRIC	//Descricao do Grupo
			
	 	dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Cursos de Curriculos								   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	::Curric:Curric2:ListOfCoursesCurriculum := {}
	nx 	:= 0		

	dbSelectArea("SQT")  
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
//		If Val(SQT->QT_TIPO) == 4 //Curso
		If Val(SQT->QT_TIPO) == 3 //Curso Microsiga
			aadd(::Curric:Curric2:ListOfCoursesCurriculum,WSClassNew("CoursesCurriculum"))
			nx++ 
				
			::Curric:Curric2:ListOfCoursesCurriculum[nx]:CourseCurriculumCode			:= SQT->QT_CURSO	//Codigo do Curso do Curriculo
			::Curric:Curric2:ListOfCoursesCurriculum[nx]:CourseCurriculumDescription 	:= SQT->QT_DESCRIC	//Descricao do Curso do Curriculo
		EndIf					
	 	dbSkip()
	EndDo
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Cursos de Formacao (Graduacao)					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfGraduationCurriculum := {}
	nx 	:= 0		

	dbSelectArea("SQT")  
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
		If Val(SQT->QT_TIPO) == 1 //Formacao
			aadd(::Curric:Curric2:ListOfGraduationCurriculum,WSClassNew("GraduationCurriculum"))
			nx++ 
				
			::Curric:Curric2:ListOfGraduationCurriculum[nx]:GraduationCurriculumCode			:= SQT->QT_CURSO	//Codigo do Curso de Graduacao
			::Curric:Curric2:ListOfGraduationCurriculum[nx]:GraduationCurriculumDescription 	:= SQT->QT_DESCRIC	//Descricao do Curso de Graduacao
		EndIf					
	 	dbSkip()
	EndDo      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Certificacoes.									   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	::Curric:Curric2:ListOfCertificationCurriculum := {}
	nx 	:= 0		

	dbSelectArea("SQT")  
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
//		If Val(SQT->QT_TIPO) == 2 //Curso
		If Val(SQT->QT_TIPO) == 5 //Curso
			aadd(::Curric:Curric2:ListOfCertificationCurriculum,WSClassNew("CertificationCurriculum"))
			nx++ 
				
			::Curric:Curric2:ListOfCertificationCurriculum[nx]:CertificationCurriculumCode			:= SQT->QT_CURSO	//Codigo do Curso do Curriculo
			::Curric:Curric2:ListOfCertificationCurriculum[nx]:CertificationCurriculumDescription 	:= SQT->QT_DESCRIC	//Descricao do Curso do Curriculo
		EndIf					
	 	dbSkip()
	EndDo
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Idiomas											   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	::Curric:Curric2:ListOfLanguagesCurriculum := {}
	nx 	:= 0		

	dbSelectArea("SQT")  
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
//		If Val(SQT->QT_TIPO) == 3 //Curso
		If Val(SQT->QT_TIPO) == 6 //Curso
			aadd(::Curric:Curric2:ListOfLanguagesCurriculum,WSClassNew("LanguagesCurriculum"))
			nx++ 
				
			::Curric:Curric2:ListOfLanguagesCurriculum[nx]:LanguagesCurriculumCode			:= SQT->QT_CURSO	//Codigo do Curso do Curriculo
			::Curric:Curric2:ListOfLanguagesCurriculum[nx]:LanguagesCurriculumDescription 	:= SQT->QT_DESCRIC	//Descricao do Curso do Curriculo
		EndIf					
	 	dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Cursos de Funcionarios  							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
	::Curric:Curric2:ListOfCoursesEmployee := {}
	nx 	:= 0		

	dbSelectArea("RA1")  
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
		aadd(::Curric:Curric2:ListOfCoursesEmployee,WSClassNew("CoursesEmployee"))
		nx++ 
				
		::Curric:Curric2:ListOfCoursesEmployee[nx]:CourseEmployeeCode			:= RA1->RA1_CURSO	//Codigo do Curso do Funcionario
		::Curric:Curric2:ListOfCoursesEmployee[nx]:CourseEmployeeDescription 	:= RA1->RA1_DESC	//Descricao Curso do Funcionario
		
	 	dbSkip()
	EndDo 
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Entidades	de Treinamento		   					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	::Curric:Curric2:ListOfEntitity := {}
	nx 	:= 0		

	dbSelectArea("RA0")   
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
		aadd(::Curric:Curric2:ListOfEntitity,WSClassNew("Entitity"))
		nx++ 
				
		::Curric:Curric2:ListOfEntitity[nx]:EntitityCode			:= RA0->RA0_ENTIDA	//Codigo da Entidades de Treinamento
		::Curric:Curric2:ListOfEntitity[nx]:EntitityDescription 	:= RA0->RA0_DESC	//Descricao da Entidades de Treinamento
		
	 	dbSkip()
	EndDo 


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Fatores de Avaliacao			  					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

	::Curric:Curric2:ListOfFactor := {}
	nx 	:= 0		

	dbSelectArea("SQV")     
	dbSetOrder(2)
	dbGoTop()
	While !Eof()
		aadd(::Curric:Curric2:ListOfFactor,WSClassNew("Factor"))
		nx++ 
				
		::Curric:Curric2:ListOfFactor[nx]:FactorCode			:= SQV->QV_FATOR	//Codigo do Fator de Avaliacao
		::Curric:Curric2:ListOfFactor[nx]:FactorDescription 	:= SQV->QV_DESCFAT	//Descricao do Fator de Avaliacao
		::Curric:Curric2:ListOfFactor[nx]:DegreeCode			:= SQV->QV_GRAU		//Codigo da Graduacao do Fator
		::Curric:Curric2:ListOfFactor[nx]:DegreeDescription		:= SQV->QV_DESCGRA	//Descricao da Graduacao do Fator
		
	 	dbSkip()
	EndDo 

	  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Sexo							  					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfGender := {}
    
   	aadd(::Curric:Curric2:ListOfGender,WSClassNew("Gender"))
	::Curric:Curric2:ListOfGender[1]:GenderCode			:= "M"
	::Curric:Curric2:ListOfGender[1]:GenderDescription	:= STR0005	//Masculino		
	
	aadd(::Curric:Curric2:ListOfGender,WSClassNew("Gender"))
	::Curric:Curric2:ListOfGender[2]:GenderCode			:= "F"
	::Curric:Curric2:ListOfGender[2]:GenderDescription	:= STR0006	//Feminino
       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Itens de Tipos de Cursos (Graduacao)				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfGrdGraduate := {}
    
    aCombo := { 	{"1","Ensino Fundamental"}	,;
    				{"2","Ensino Medio"}		,;
    				{"3","Superior"} 			,;
    				{"4","Pos Graduado"}		,;    				
    				{"5","MBA"}					,;    				
    				{"6","Mestrado"}			,;
    				{"7","Doutorado"}			;
   				 }
   				 
    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfGrdGraduate,WSClassNew("GrdGraduate"))
		::Curric:Curric2:ListOfGrdGraduate[nx]:GradeCode			:= aCombo[nx][1]
		::Curric:Curric2:ListOfGrdGraduate[nx]:GradeDescription		:= aCombo[nx][2]		//	
	Next nx
	
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Itens de Tipos de Cursos (Idomas)	   				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfGrdLanguage := {}
    
    aCombo := { 	{"1","Basico"}			,;
    				{"2","Intermediario"}	,;
    				{"3","Avancado"}  		,;
    				{"4","Fluente"}			;    				
   				 }
   				 
    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfGrdLanguage,WSClassNew("GrdLanguage"))
		::Curric:Curric2:ListOfGrdLanguage[nx]:GradeCode			:= aCombo[nx][1]
		::Curric:Curric2:ListOfGrdLanguage[nx]:GradeDescription		:= aCombo[nx][2]		//	
	Next nx  


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Disponibilidade de trabalho no Exterior			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfJobAbroad := {}
    
    aCombo :=	{	{"1","Sim"}	,;
    				{"2","Nao"}	;
   				}
   				 
    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfJobAbroad,WSClassNew("JobAbroad"))
		::Curric:Curric2:ListOfJobAbroad[nx]:Code			:= aCombo[nx][1]
		::Curric:Curric2:ListOfJobAbroad[nx]:Description	:= aCombo[nx][2]		//	
	Next nx  
   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Portador de deficiencia fisica					   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfHandCapped := {}
    
    aCombo :=	{	{"1","Sim"}	,;
    				{"2","Nao"}	;
   				}
   				 
    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfHandCapped,WSClassNew("HandCapped"))
		::Curric:Curric2:ListOfHandCapped[nx]:Code			:= aCombo[nx][1]
		::Curric:Curric2:ListOfHandCapped[nx]:Description	:= aCombo[nx][2]		//	
	Next nx  
              
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Parceiros ou clientes 							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfPartner := {}
    
    aCombo :=	{	{"1","Sim"}	,;
    				{"2","Nao"}	;
   				}
   				 
    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfPartner,WSClassNew("Partner"))
		::Curric:Curric2:ListOfPartner[nx]:Code			:= aCombo[nx][1]
		::Curric:Curric2:ListOfPartner[nx]:Description	:= aCombo[nx][2]		//	
	Next nx  
                     
     
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Nivel Hierarquico									   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfHierarchical := {}

	nx 	:= 0		

	dbSelectArea("RBF")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
	   	aadd(::Curric:Curric2:ListOfHierarchical,WSClassNew("Hierarchical"))
		nx++ 
				
		::Curric:Curric2:ListOfHierarchical[nx]:Code			:= RBF->RBF_CLASSE 	//Classe salarial (Nivel hierarquico)
		::Curric:Curric2:ListOfHierarchical[nx]:Description		:= RBF->RBF_DESC   	//Descricao
		
	 	dbSkip()
	EndDo     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Fontes de Recrutamento							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

	::Curric:Curric2:ListOfFont := {}
    
    aCombo :=	{	{"1","Indicação de funcionário"}	,;
    				{"2","Indicaçãao de ex-funcionário" }	,; 
    				{"3","É ex-funcionário"  }	,; 
    				{"4","Indicação de cliente" }	,; 
    				{"5","Indicação de consultoria" }	,; 
    				{"6","Anúncio em jornal"  }	,; 
    				{"7","Anúncio em revista especializada"  }	,; 
    				{"8","Anúncio ou feira em Universidades"  }	,; 
    				{"9","Sites de recrutamento"  }	,; 
    				{"A","Espontâneo" }	,; 
    				{"B","Outro" }	; 
   				}

    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfFont,WSClassNew("Font"))
		::Curric:Curric2:ListOfFont[nx]:Code			:= aCombo[nx][1]
		::Curric:Curric2:ListOfFont[nx]:Description		:= aCombo[nx][2]		//	
	Next nx  
	 	 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Tabela de Entidades de Ensino	 							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	::Curric:Curric2:ListOfEntity := {}
   
    aCombo :=	{	"Centro de Ensino Superior de Vitória" 	,;
				    "Centro Federal de Educação Tecnológica do Espírito Santo - CEFET-ES"  	,;
					"Centro Superior de Vila Velha",; 
					"Centro Universitário Assunção – UniFAI",;
					"Centro Universitário das Faculdades Metropolitanas Unidas – UniFMU",;   
					"Centro Universitário de Belo Horizonte - UNI-BH",;
					"Centro Universitário de São José do Rio Preto - UNIRP",;
					"Centro Universitário FIEO - UNIFIEO",;
					"Centro Universitário Ibero-Americano - Unibero",;
					"Centro Universitário Monte Serrat - UniMontes",;
					"Centro Universitário Municipal de São Caetano do Sul - IMES",;
					"Centro Universitário Nove de Julho - UniNove",;
					"Centro Universitário São Camilo",;
					"Escola Estadual de Engenharia de Itajubá - EFEI",;
					"Escola Superior de Propaganda e Marketing - ESPM",;
					"Faculdade Brasília de São Paulo",;
					"Faculdade Carioca",;
					"Faculdade Carlos Drummond de Andrade",;
					"Faculdade Cásper Líbero",;
					"Faculdade de Administração e Ciências Contábeis Luzwell",;
					"Faculdade de Administração e Informática Paulista - FIAP",;
					"Faculdade de Belas Artes",;
					"Faculdade de Engenharia Industrial - FEI",;
					"Faculdade de Tecnologia - FATEC",;
					"Faculdade do Espírito Santo - FAESA",;
					"Faculdade do Oeste de Minas Gerais - FADOM",;
					"Faculdade Estácio de Sá",;
					"Faculdade IBMEC",;
					"Faculdade Oswaldo Cruz",;   
					"Faculdade Paulistana",;
					"Faculdade Politécnica de Campinas - POLICAMP",;
					"Faculdade Politécnica de Jundiaí",;
					"Faculdade Renascença",;
					"Faculdade Salesiana de Vitória",;
					"Faculdade Santa Marcelina - FASM",;
					"Faculdade Senac",;
					"Faculdade Sumaré",;
					"Faculdade Trevisan",; 
					"Faculdades Associadas de São Paulo – FASP",;
					"Faculdades Hoyler",;
					"Faculdades Integradas Campos Salles",;
					"Faculdades Integradas de São Paulo - FISP",;
					"Faculdades Integradas de Vitória",;
					"Faculdades Integradas Ipep – Fipep",;
					"Faculdades Integradas Rio Branco",;
					"Faculdades Interlagos",; 
					"Faculdades Tancredo Neves",;
					"Fundação Armando Álvares Penteado - FAAP",;
					"Fundação Escola de Comércio Álvares Penteado",;
					"Fundação Getúlio Vargas - FGV",;
					"Instituto Mauá de Tecnologia",;
					"Instituto Presbiteriano Mackenzie",;
					"Instituto Tecnológico da Aeronáutica - ITA",;
					"Pontifícia Universidade Católica de Campinas - PUCCAMP",;
					"Pontifícia Universidade Católica de Minas Gerais - PUC-MG",;
					"Pontifícia Universidade Católica de São Paulo - PUC-SP",;
					"Pontifícia Universidade Católica do Paraná - PUC-PR",;
					"Pontifícia Universidade Católica do Rio de Janeiro - PUC-RJ",;
					"Pontifícia Universidade Católica do Rio Grande do Sul - PUC-RS",;
					"União de Escolas de Ensino Superior Capixaba - UNESC",;
					"Universidade Alfenas - UNIFENAS",;
					"Universidade Anhembi Morumbi",; 
					"Universidade Bandeirantes de São Paulo",;
					"Universidade Braz Cubas",;
					"Universidade Camilo Castelo Branco – Unicastelo",;
					"Universidade Cândido Mendes",;
					"Universidade Católica de Brasília - UCB",;
					"Universidade Católica de Pelotas - UCPEL",;
					"Universidade Católica de Pernambuco - UNICAP",;
					"Universidade Católica de Petrópolis",;
					"Universidade Cidade de São Paulo - UNICID",;
					"Universidade Cruzeiro do Sul - UNICSUL",;
					"Universidade da Amazônia - UNAMA",;
					"Universidade da Rigião da Campanha - URCAMP",;
					"Universidade de Brasília - UnB",;
					"Universidade de Guarulhos - UNG",;
					"Universidade de Marília",;
					"Universidade de Passo Fundo - UPF",;
					"Universidade de Ribeirão Preto - UNAERP",;
					"Universidade de São Paulo - USP",;
					"Universidade do Amazonas - UA",;
					"Universidade do Estado de Santa Catarina - UDESC",;
					"Universidade do Estado do Rio de Janeiro - UERJ",;
					"Universidade do Extremo Sul Catarinense - UNESC",;
					"Universidade do Grande ABC - UNIABC",;
					"Universidade do Oeste Paulista - UNIOEST",;
					"Universidade do Sul de Santa Catarina - UNISUL",;
					"Universidade do Tocantins - UNITINS",;
					"Universidade Estácio de Sá",;
					"Universidade Estadual de Campinas - UNICAMP",;
					"Universidade Estadual de Feira de Santana - UEFS",;
					"Universidade Estadual de Londrina - UEL",;
					"Universidade Estadual de Maringá - UEM",;
					"Universidade Estadual de Pernambuco - UPE",;
					"Universidade Estadual do Mato Grosso do Sul - UEMS",;
					"Universidade Estadual do Norte Fluminense - UENF",;
					"Universidade Estadual Paulista - UNESP",;
					"Universidade Federal da Bahia - UFBA",;
					"Universidade Federal da Paraíba - UFPB",;
					"Universidade Federal de Alagoas - UFAL",;
					"Universidade Federal de Goiás - UFG",;
					"Universidade Federal de Juiz de Fora - UFJF",;
					"Universidade Federal de Lavras - UFLA",;
					"Universidade Federal de Minas Gerais - UFMG",;
					"Universidade Federal de Ouro Preto - UFOP",;
					"Universidade Federal de Pelotas - UFPEL",;
					"Universidade Federal de Pernambuco - UFPE",;
					"Universidade Federal de Santa Catarina - UFSC",;
					"Universidade Federal de Santa Maria - UFSM",;
					"Universidade Federal de São Carlos - UFSCar",;
					"Universidade Federal de São Paulo - UNIFESP",;
					"Universidade Federal de Sergipe - UFS ",;
					"Universidade Federal de Uberlândia - UFU",;
					"Universidade Federal de Viçosa - UFV",;
					"Universidade Federal do Acre - UFAC",;
					"Universidade Federal do Ceará - UFC",;
					"Universidade Federal do Espírito Santo - UFES",;
					"Universidade Federal do Maranhão - UFMA",;
					"Universidade Federal do Mato Grosso - UFMT",;
					"Universidade Federal do Pará - UFP",;
					"Universidade Federal do Paraná - UFPR",;
					"Universidade Federal do Rio de Janeiro - UFRJ",;
					"Universidade Federal do Rio Grande do Norte - UFRN",;
					"Universidade Federal do Rio Grande do Sul - UFRGS",;
					"Universidade Federal Fluminense - UFF",;
					"Universidade Federal Rural do Rio de Janeiro - UFRRJ",;
					"Universidade Gama Filho",;
					"Universidade Ibirapuera - UNIB",;
					"Universidade Metodista de São Paulo - UMESP",;
					"Universidade Mogi das Cruzes - UMC",;
					"Universidade Paulista - UNIP",;  
					"Universidade Prebisteriana Mackenzie",;
					"Universidade Santa Cecília - UniSanta",;
					"Universidade Santa Cecília - USC",;
					"Universidade Sant'Anna - UniSant'Anna",;
					"Universidade Santo Amaro - UNISA",;
					"Universidade São Francisco",;
					"Universidade São Judas",;
					"Universidade São Marcos - UniMarco",;
					"Outras"  ;
   				}
   				 
    For nx := 1 To Len(aCombo)
	   	aadd(::Curric:Curric2:ListOfEntity,WSClassNew("Entity"))
		::Curric:Curric2:ListOfEntity[nx]:Description	:= aCombo[nx]		//	
	Next nx  
                     
	
Else
	lRetorno := .F.
	SetSoapFault("GetCurriculum",STR0002)	//"Usuario nao autorizado"
EndIf

//Apagar arquivo temporario do SQM
dbSelectArea("SQM")
#IFNDEF TOP 
	Set Filter To
	RetIndex("SQM") 
	dbSetOrder(1)
	FErase (cArqSQM+OrdBagExt())
#ELSE		
	dbCloseArea()
	ChkFile( "SQM" )
	dbSetOrder(1)
#ENDIF          
		
//Apagar arquivo temporario do SQL
dbSelectArea("SQL")  
#IFNDEF TOP
	Set Filter To
	RetIndex("SQL")  
	dbSetOrder(1)
	FErase (cArqSQL+OrdBagExt()) 
#ELSE	
	dbCloseArea()
	ChkFile( "SQL" )
	dbSetOrder(1)
#ENDIF

RestArea(aArea)
Return(lRetorno)                            
                       
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SetCurriculum ³ Autor ³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao dos objetivos cadastrados no  ³±±
±±³          ³Curriculo.                          					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Dados do Curriculo		                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD SetCurriculum WSRECEIVE UserCode,Curric1 WSSEND WsNull WSSERVICE RhCurriculum

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {} 
Local nSaveSX8SQG	:= GetSX8Len()
Local cArea			:= ""

// Utilizar Usuario "ADMINISTRADOR" para teste   // Retirar do programa
If ::UserCode=="ADMINISTRADOR" .Or. PrtChkUser(::UserCode,"RhCurriculum") 
    
	dbSelectArea("SQG") 
	dbSetOrder(3)			//CPF

	cSeek := xFilial("SQG")+::Curric1:Cpf	
	
	If dbSeek(cSeek)	//Alteracao
		
		Reclock("SQG",.F.)
		
		If Empty(SQG->QG_CURRIC)	//Corrigir base, caso esteja sem codigo de curriculo
		   
			::Curric1:Curriculum	:=	GetSx8Num("SQG","QG_CURRIC")		//Curriculo	
	
			If __lSX8 
				While (GetSX8Len() > nSaveSX8SQG)
					ConfirmSX8()
				End
			Else
				RollBackSX8()
			Endif                                                                      
			
			SQG->QG_CURRIC		:=	::Curric1:Curriculum					//Curriculo
			
		EndIf
		
	Else			//Inclusao   
		::Curric1:Curriculum	:=	GetSx8Num("SQG","QG_CURRIC")		//Curriculo	
	
		If __lSX8 
			While (GetSX8Len() > nSaveSX8SQG)
				ConfirmSX8()
			End
		Else
			RollBackSX8()
		Endif

		Reclock("SQG",.T.) 
		SQG->QG_CURRIC		:=	::Curric1:Curriculum					//Curriculo	 	
	EndIf 

	cArea := If(Empty(::Curric1:AreaCode),"001",::Curric1:AreaCode)
	
	SQG->QG_AREA		:=	cArea									//Area
	SQG->QG_NOME		:=	Upper(::Curric1:Name)					//Nome do Candidato
	SQG->QG_ENDEREC		:=	::Curric1:Address						//Endereco
	SQG->QG_COMPLEM		:=	::Curric1:AddressComplement				//Complem
	SQG->QG_BAIRRO		:=	::Curric1:Zone							//Bairro
	SQG->QG_MUNICIP		:=	::Curric1:District						//Municip
	SQG->QG_ESTADO		:=	::Curric1:State							//Estado
	SQG->QG_CEP			:= 	::Curric1:ZipCode						//Cep
	SQG->QG_FONE		:=	::Curric1:Phone							//Fone
	SQG->QG_RG			:=	::Curric1:Id							//RG
	SQG->QG_CIC			:=	::Curric1:Cpf							//CPF
	SQG->QG_NUMCP		:=	::Curric1:EmployBookNr					//Num CP
	SQG->QG_SERCP		:=	::Curric1:EmployBookSr					//Serie CP
	SQG->QG_UFCP		:=	::Curric1:EmployBookState				//UF CP
	SQG->QG_HABILIT		:=	::Curric1:DrivingLicense				//Habilitacao
	SQG->QG_RESERV		:=	::Curric1:ReservistCard					//Reservista
	SQG->QG_TITULOE		:=	::Curric1:VotingCard					//Titulo Eleitor
	SQG->QG_ZONASEC		:=	::Curric1:ElectoralDistrict				//Zona Eleitoral
	SQG->QG_PAI			:=	::Curric1:FathersName					//Pai
	SQG->QG_MAE	 		:=	::Curric1:MothersName					//Mae
	SQG->QG_SEXO		:=	::Curric1:Gender						//Sexo
	SQG->QG_ESTCIV		:=	::Curric1:MaritalStatus					//Estado Civil
	SQG->QG_NATURAL		:=	::Curric1:Origin						//Naturalidade
	SQG->QG_NACIONA		:=	::Curric1:Nationality					//Nacionalidade
	SQG->QG_ANOCHEG		:=	::Curric1:ArrivalYear					//Ano de Chegada
	SQG->QG_DTNASC		:=	::Curric1:DateofBirth					//Data de Nascimento
//	SQG->QG_DTCAD		:=	::Curric1:RegisterDate					//Data de Cadastro
	SQG->QG_DTCAD		:=	dDatabase								//Data de Cadastro
	SQG->QG_DESCFUN		:=	::Curric1:PositonAimed					//Cargo pretendido
	SQG->QG_ULTSAL		:=	::Curric1:LastSalary					//Ultimo Salario
	SQG->QG_PRETSAL		:=	::Curric1:ExpectedSalary				//Pretensao Salarial
	If !Empty(::Curric1:Analisys)
		MSMM(QG_ANALISE,,,::Curric1:Analisys,1,,,"SQG","QG_ANALISE")	//Analise 
	EndIf
	SQG->QG_PIS			:=	::Curric1:Pis							//Pis 

	If !Empty(::Curric1:Experience)
		MSMM(QG_EXPER,,,::Curric1:Experience,1,,,"SQG","QG_EXPER")	//Experiencia 
	EndIf
	SQG->QG_INDICAD		:=	::Curric1:Designation					//Indicacao
	SQG->QG_NOTA		:=	::Curric1:TestGrade						//Nota
	SQG->QG_SITUAC		:=	::Curric1:CurriculumStatus				//Situac
	SQG->QG_CC			:=	::Curric1:CostCenterCode				//Centro de Custos
	SQG->QG_MEIO_EN		:=	::Curric1:MeansSent					 	//Meio Enviado
	SQG->QG_DTTESTE		:=	::Curric1:TestDate						//Data de Teste
	SQG->QG_TPTRAB		:=	::Curric1:WorkedTime					//Tempo de Trabalho
	SQG->QG_TPEXPER		:=	::Curric1:ExperienceTime				//Tempo de Experiencia na Area
	SQG->QG_GRUPO		:=	::Curric1:ApplicantGroup				//Grupo do Cargo
	SQG->QG_MAT			:=	::Curric1:EmployeeRegistration			//Matricula (Quando funcionario)

	SQG->QG_EMAIL		:=	::Curric1:Email							//Email
	SQG->QG_FONECEL		:=	::Curric1:MobilePhone					//Fone Celular
	SQG->QG_FONECOM		:=	::Curric1:BusinessPhone					//Fone Comercial
	SQG->QG_SENHA		:=	::Curric1:PassWord						//Senha
	                             
	SQG->QG_EXTER		:= 	::Curric1:JobAbroad		       			//Trabalhar no Exterior
	SQG->QG_PARCEIR		:= 	::Curric1:Partner		      			//Trabalha em Cliente/Parceiro
	SQG->QG_DFISICO		:= 	::Curric1:HandCapped		      		//Deficiente fisico
	If SQG->(FieldPos("QG_DESCDEF")) > 0
		If AllTrim(::Curric1:HandCapped) == "1"
			SQG->QG_DESCDEF		:= 	::Curric1:HandCappedDesc      		//Descricao da deficiencia fisica
		Else
			SQG->QG_DESCDEF		:= 	""						      		//Descricao da deficiencia fisica	
		EndIf
	EndIf
	SQG->QG_NIVHIER		:= 	::Curric1:Hierarchical	       			//Nivel Hierarquico
	SQG->QG_FONTE		:= 	::Curric1:Font			       			//Fonte de Recrutamento
	
//	// Gravacao de campos de Usuarios
//	If ExistBlock("WSUSRFIELD")
//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQG"})
//	EndIf
//    For ny := 1 To Len(aUserStru)
//    	If Len( ::Curric1:UserFields ) >= ny
//			SQG->( &(aUserStru[ny]))	:= ::Curric1:UserFields[ny]:UserTag
//		EndIf
//	Next ny
	
	aUserFields	:= {}					
	PutUserFields("SQG",::Curric1:UserFields,@aUserFields)		// Campos usuario
	For ny := 1 To Len(aUserFields)
		SQG->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
	Next ny
	
	SQG->( MsUnlock() )          
	
	SetHistory		(::UserCode, SQG->QG_CURRIC, ::Curric1) 
	SetCourses		(::UserCode, SQG->QG_CURRIC, ::Curric1)
	SetQualification(::UserCode, SQG->QG_CURRIC, ::Curric1)
	SetEvaluation	(::UserCode, SQG->QG_CURRIC, ::Curric1) 
	SetGraduation	(::UserCode, SQG->QG_CURRIC, ::Curric1)
	SetLanguages	(::UserCode, SQG->QG_CURRIC, ::Curric1)
	SetCertification(::UserCode, SQG->QG_CURRIC, ::Curric1)
	
Else
	lRetorno := .F.
	SetSoapFault("SetCurriculum",STR0002)	//"Usuario nao autorizado"
EndIf
RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SetHistory	 ³ Autor ³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Historico de candidato no  ³±±
±±³          ³Curriculo.                          					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Historico		                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetHistory(UserCode,CurricNum,Curric1)


Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}
Local cArea			:= ""


//Historico Profissional
dbSelectArea("SQL") 
dbSetOrder(1)

cSeek := xFilial("SQL")+CurricNum
dbSeek(cSeek)
While !Eof() .And. SQL->QL_CURRIC == CurricNum
	Reclock("SQL",.F.)
		dbDelete()
	MsUnlock()
	dbSkip()
EndDo

For nx := 1 To Len( Curric1:ListOfHistory )

	cArea := If(Empty(Curric1:ListOfHistory[nx]:AreaCode),"001",Curric1:ListOfHistory[nx]:AreaCode)
	
	Reclock("SQL",.T.)
		SQL->QL_FILIAL		:= xFilial("SQL")								//Filial  
		SQL->QL_CURRIC		:= CurricNum									//Curriculo
		SQL->QL_DTADMIS		:= Curric1:ListOfHistory[nx]:AdmissionDate		//Dt Admissao
		SQL->QL_DTDEMIS		:= Curric1:ListOfHistory[nx]:DismissalDate		//Dt Demissao  
		SQL->QL_AREA		:= cArea							  			//Area
		SQL->QL_EMPRESA		:= Curric1:ListOfHistory[nx]:Company   			//Empresa  
		SQL->QL_FUNCAO		:= Curric1:ListOfHistory[nx]:FunctionCode		//Funcao 
	                                              
		If !Empty(Curric1:ListOfHistory[nx]:Activity)
			MSMM(QL_ATIVIDA,,,Curric1:ListOfHistory[nx]:Activity,1,,,"SQL","QL_ATIVIDA")	//Atividades
		EndIf
	               
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQL"})
	//	EndIf
	//    For ny := 1 To Len(aUserStru)
	//    	If Len( Curric1:ListOfHistory[nx]:UserFields ) >= ny
	//			SQL->( &(aUserStru[ny]))	:= Curric1:ListOfHistory[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny

		aUserFields	:= {}							     
		PutUserFields("SQL",Curric1:ListOfHistory[nx]:UserFields,@aUserFields) // Campos usuario
		For ny := 1 To Len(aUserFields)
			SQL->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQL->( MsUnlock() )

Next nx

RestArea(aArea)
Return( lRetorno )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SetCourses	 ³ Autor ³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Cursos do candidato no     ³±±
±±³          ³Curriculo.                          					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Cursos		                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetCourses(UserCode,CurricNum,Curric1)  

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}


//Cursos do Candidato
dbSelectArea("SQM")
dbSetOrder(1)

cSeek := xFilial("SQM")+CurricNum
dbSeek(cSeek)
While !Eof() .And. SQM->QM_CURRIC == CurricNum
//	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 4
	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 3
		Reclock("SQM",.F.)
			dbDelete()
		MsUnlock() 
	EndIf
	dbSkip()
EndDo

For nx := 1 To Len( Curric1:ListOfCourses ) 

	Reclock("SQM",.T.)
		SQM->QM_FILIAL		:= xFilial("SQM")							//Filial  
		SQM->QM_CURRIC		:= CurricNum								//Curriculo 
		SQM->QM_ENTIDAD		:= Curric1:ListOfCourses[nx]:Entity			//Entidade
		SQM->QM_DATA		:= Curric1:ListOfCourses[nx]:GraduationDate	//Data conclusao  
		SQM->QM_CURSO		:= Curric1:ListOfCourses[nx]:CourseCode   	//Codigo do Curso 
		SQM->QM_ESCOLAR		:= Curric1:ListOfCourses[nx]:Education		//Escolaridade
//		SQM->QM_NIVEL		:= Curric1:ListOfCourses[nx]:Grade			//Nivel de Curso
		SQM->QM_CDCURSO		:= Curric1:ListOfCourses[nx]:EmployCourse	//Curso Funcionario
		SQM->QM_CDENTID		:= Curric1:ListOfCourses[nx]:EmployEntity 	//Entidade Funcionario			
                   
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQM"})
	//	EndIf
	//    For ny := 1 To Len(aUserStru)
	//    	If Len( Curric1:ListOfCourses[nx]:UserFields ) >= ny
	//			SQM->( &(aUserStru[ny]))	:= Curric1:ListOfCourses[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny

		aUserFields := {}
		PutUserFields("SQM",Curric1:ListOfCourses[nx]:UserFields,@aUserFields) // Campos usuario
		For ny := 1 To Len(aUserFields)
			SQM->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQM->( MsUnlock() )

Next nx

RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SetQualification³ Autor³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Qualificacoes de candidato ³±±
±±³          ³no Curriculo.                        					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Qualificacoes	                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetQualification(UserCode,CurricNum,Curric1)  

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}


// Qualificacoes do Candidato
dbSelectArea("SQI") 
dbSetOrder(1)

cSeek := xFilial("SQI")+CurricNum	
dbSeek(cSeek)
While !Eof() .And. SQI->QI_CURRIC == CurricNum	
	Reclock("SQI",.F.)
		dbDelete()
	MsUnlock()
	dbSkip()
EndDo

For nx := 1 To Len( Curric1:ListOfQualification )

	Reclock("SQI",.T.)
		SQI->QI_FILIAL		:= xFilial("SQI")								//Filial  
		SQI->QI_CURRIC		:= CurricNum									//Curriculo 
		SQI->QI_GRUPO		:= Curric1:ListOfQualification[nx]:Group   		//Grupo 
		SQI->QI_FATOR		:= Curric1:ListOfQualification[nx]:Factor		//Fator
		SQI->QI_GRAU		:= Curric1:ListOfQualification[nx]:Degree	   	//Grau 
		SQI->QI_DATA		:= Curric1:ListOfQualification[nx]:DateFactor	//Data
              
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQI"})
	//	EndIf
	//  For ny := 1 To Len(aUserStru)
	//    	If Len( Curric1:ListOfQualification[nx]:UserFields ) >= ny
	//			SQI->( &(aUserStru[ny]))	:= Curric1:ListOfQualification[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny
			
		aUserFields	:= {}
		PutUserFields("SQI",Curric1:ListOfQualification[nx]:UserFields,@aUserFields)// Campos usuario	    
		For ny := 1 To Len(aUserFields)
			SQI->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQI->( MsUnlock() )

Next nx


RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SetEvaluation   ³ Autor³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Qualificacoes de candidato ³±±
±±³          ³no Curriculo.                        					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Avaliacoes	                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetEvaluation(UserCode,CurricNum,Curric1) 

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}


// Avaliacoes do Candidato
dbSelectArea("SQR") 
dbSetOrder(1)

cSeek := xFilial("SQR")+CurricNum	
dbSeek(cSeek)
While !Eof() .And. SQR->QR_CURRIC == CurricNum	
	Reclock("SQR",.F.)
		dbDelete()
	MsUnlock()
	dbSkip()
EndDo
	
For nx := 1 To Len( Curric1:ListOfEvaluation )  

	Reclock("SQR",.T.)
		SQR->QR_FILIAL		:= xFilial("SQR")								 	//Filial  
		SQR->QR_CURRIC		:= CurricNum										//Curriculo 
		SQR->QR_MAT			:= Curric1:ListOfEvaluation[nx]:Registration		//Matricula func.
		SQR->QR_TESTE		:= Curric1:ListOfEvaluation[nx]:Evaluation      	//Teste 
		SQR->QR_TOPICO		:= Curric1:ListOfEvaluation[nx]:Subject 			//Topico
		SQR->QR_QUESTAO		:= Curric1:ListOfEvaluation[nx]:Question  	  		//Questao
		SQR->QR_ALTERNA		:= Curric1:ListOfEvaluation[nx]:Alternative			//Alternativa
		SQR->QR_RESULTA		:= Curric1:ListOfEvaluation[nx]:Adjustment   		//Resultado %
		SQR->QR_DURACAO		:= Curric1:ListOfEvaluation[nx]:Duration			//Duracao
		
		If !Empty(Curric1:ListOfEvaluation[nx]:Activity)
			MSMM(QR_MRESPOS,,,Curric1:ListOfEvaluation[nx]:Activity,1,,,"SQR","QR_MRESPOS")	//Atividades
		EndIf
                                         
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQR"})
	//	EndIf
	//    For ny := 1 To Len(aUserStru)
	//    	If Len( ::ListEvaluation:ListOfEvaluation[nx]:UserFields ) >= ny
	//			SQR->( &(aUserStru[ny]))	:= Curric:ListOfEvaluation[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny
			
		aUserFields := {}
		PutUserFields("SQR",Curric1:ListOfEvaluation[nx]:UserFields,@aUserFields)	// Campos usuario	    	    
		For ny := 1 To Len(aUserFields)
			SQR->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQR->( MsUnlock() ) 

Next nx

RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SetGraduation ³ Autor ³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Formacao do candidato no   ³±±
±±³          ³Curriculo.                          					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Graduacoes	                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetGraduation(UserCode,CurricNum,Curric1) 

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}

//Cursos do Candidato
dbSelectArea("SQM")
dbSetOrder(1)

cSeek := xFilial("SQM")+CurricNum
dbSeek(cSeek)
While !Eof() .And. SQM->QM_CURRIC == CurricNum
	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 1
		Reclock("SQM",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	dbSkip()
EndDo

For nx := 1 To Len( Curric1:ListOfGraduation ) 

	Reclock("SQM",.T.)
		SQM->QM_FILIAL		:= xFilial("SQM")									//Filial  
		SQM->QM_CURRIC		:= CurricNum										//Curriculo 
		SQM->QM_ENTIDAD		:= Curric1:ListOfGraduation[nx]:Entity				//Entidade
		SQM->QM_DATA		:= Curric1:ListOfGraduation[nx]:GraduationDate		//Data conclusao  
		SQM->QM_CURSO		:= Curric1:ListOfGraduation[nx]:CourseCode   		//Codigo do Curso 
		SQM->QM_ESCOLAR		:= Curric1:ListOfGraduation[nx]:Education			//Escolaridade
		SQM->QM_NIVEL		:= Curric1:ListOfGraduation[nx]:Grade				//Nivel do Curso
		SQM->QM_CDCURSO		:= Curric1:ListOfGraduation[nx]:EmployCourse		//Curso Funcionario
		SQM->QM_CDENTID		:= Curric1:ListOfGraduation[nx]:EmployEntity 		//Entidade Funcionario			
	                   
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQM"})
	//	EndIf
	//    For ny := 1 To Len(aUserStru)
	//    	If Len( Curric1:ListOfGraduation[nx]:UserFields ) >= ny
	//			SQM->( &(aUserStru[ny]))	:= Curric:ListOfGraduation[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny
	
		aUserFields := {}
		PutUserFields("SQM",Curric1:ListOfGraduation[nx]:UserFields,@aUserFields) // Campos usuario
		For ny := 1 To Len(aUserFields)
			SQM->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQM->( MsUnlock() )
	
Next nx

RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SetLanguages  ³ Autor ³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Idiomas do candidato no    ³±±
±±³          ³Curriculo.                          					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Idiomas		                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetLanguages(UserCode,CurricNum,Curric1) 

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}

// Qualificacoes do Candidato
dbSelectArea("SQM") 
dbSetOrder(1)

cSeek := xFilial("SQM")+CurricNum	
dbSeek(cSeek)
While !Eof() .And. SQM->QM_CURRIC == CurricNum	  
//	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 3
	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 6
		Reclock("SQM",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	dbSkip()
EndDo

For nx := 1 To Len( Curric1:ListOfLanguages )

	Reclock("SQM",.T.)
	
		SQM->QM_FILIAL		:= xFilial("SQM")									//Filial  
		SQM->QM_CURRIC		:= CurricNum										//Curriculo 
		SQM->QM_ENTIDAD		:= Curric1:ListOfLanguages[nx]:Entity				//Entidade
		SQM->QM_DATA		:= Curric1:ListOfLanguages[nx]:GraduationDate		//Data conclusao  
		SQM->QM_CURSO		:= Curric1:ListOfLanguages[nx]:CourseCode   		//Codigo do Curso 
		SQM->QM_ESCOLAR		:= Curric1:ListOfLanguages[nx]:Education			//Escolaridade
		SQM->QM_NIVEL		:= Curric1:ListOfLanguages[nx]:Grade				//Nivel do Curso
		SQM->QM_CDCURSO		:= Curric1:ListOfLanguages[nx]:EmployCourse			//Curso Funcionario
		SQM->QM_CDENTID		:= Curric1:ListOfLanguages[nx]:EmployEntity 		//Entidade Funcionario		
              
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQM"})
	//	EndIf
	//    For ny := 1 To Len(aUserStru)
	//    	If Len( Curric1:ListOfLanguages[nx]:UserFields ) >= ny
	//			SQM->( &(aUserStru[ny]))	:= Curric1:ListOfLanguages[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny
			
		aUserFields	:= {}
		PutUserFields("SQM",Curric1:ListOfLanguages[nx]:UserFields,@aUserFields)// Campos usuario	    
		For ny := 1 To Len(aUserFields)
			SQM->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQM->( MsUnlock() )

Next nx


RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SetCertificatio³ Autor ³Emerson Grassi Rocha³Data ³23/04/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Metodo de inclusao / alteracao de Certificac. do candidato no³±±
±±³          ³Curriculo.                          					       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo do Curriculo	                               ³±±
±±³          ³ExpC3: Lista de Cursos		                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH		                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetCertification(UserCode,CurricNum,Curric1)  

Local aArea     	:= GetArea()
Local lRetorno  	:= .T.
Local cSeek			:= "" 
Local nx			:= 0 
Local ny			:= 0
Local aUserFields	:= {}

//Cursos do Candidato
dbSelectArea("SQM")
dbSetOrder(1)

cSeek := xFilial("SQM")+CurricNum
dbSeek(cSeek)
While !Eof() .And. SQM->QM_CURRIC == CurricNum
//	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 2
	If Val( FDesc("SQT",SQM->QM_CURSO,"QT_TIPO",,,1) ) == 5
		Reclock("SQM",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	dbSkip()
EndDo

For nx := 1 To Len( Curric1:ListOfCertification ) 

	Reclock("SQM",.T.)
		SQM->QM_FILIAL		:= xFilial("SQM")							   		//Filial  
		SQM->QM_CURRIC		:= CurricNum										//Curriculo 
		SQM->QM_ENTIDAD		:= Curric1:ListOfCertification[nx]:Entity			//Entidade
		SQM->QM_DATA		:= Curric1:ListOfCertification[nx]:GraduationDate	//Data conclusao  
		SQM->QM_CURSO		:= Curric1:ListOfCertification[nx]:CourseCode   	//Codigo do Curso 
		SQM->QM_ESCOLAR		:= Curric1:ListOfCertification[nx]:Education		//Escolaridade
//		SQM->QM_NIVEL		:= Curric1:ListOfCertification[nx]:Grade			//Nivel de Curso
		SQM->QM_CDCURSO		:= Curric1:ListOfCertification[nx]:EmployCourse		//Curso Funcionario
		SQM->QM_CDENTID		:= Curric1:ListOfCertification[nx]:EmployEntity 	//Entidade Funcionario			
                   
	//	// Gravacao de campos de Usuarios
	//	If ExistBlock("WSUSRFIELD")
	//		aUserStru := ExecBlock("WSUSRFIELD",.F.,.F.,{"SQM"})
	//	EndIf
	//    For ny := 1 To Len(aUserStru)
	//    	If Len( Curric1:ListOfCertification[nx]:UserFields ) >= ny
	//			SQM->( &(aUserStru[ny]))	:= Curric1:ListOfCertification[nx]:UserFields[ny]:UserTag
	//		EndIf
	//	Next ny

		aUserFields := {}
		PutUserFields("SQM",Curric1:ListOfCertification[nx]:UserFields,@aUserFields) // Campos usuario
		For ny := 1 To Len(aUserFields)
			SQM->( &(aUserFields[ny][1]) ) := aUserFields[ny][2]                       
		Next ny		
	SQM->( MsUnlock() )

Next nx

RestArea(aArea)
Return( lRetorno )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetEmail	    ³Autor  ³ Juliana Barros		³ Data ³28/01/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina para consulta de e-mail pelo cpf			           	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     	   ³±±
±±³			 ³ExpC2: CPF	 			                                  	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: E-mail do usuario							          	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH				                                  	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD GetEmail WSRECEIVE UserCode,CurricCpf WSSEND Personal WSSERVICE RhCurriculum

Local aArea    	:= GetArea()
Local lRetorno	:= .T.

If ::UserCode=="ADMINISTRADOR" .Or. PrtChkUser(::UserCode,"RhCurriculum")  

	DbSelectArea("SQG")
	dbSetOrder(3)
	
	If dbSeek(xFilial("SQG")+::CurricCpf)
		::Personal:Email		:= SQG->QG_EMAIL	
		::Personal:Pass			:= SQG->QG_SENHA
		::Personal:EmailAccount	:= AllTrim(GetMV("MV_EMCONTA"))
		::Personal:EmailPass	:= AllTrim(GetMV("MV_EMSENHA"))
		::Personal:EmailServ	:= AllTrim(GetMV("MV_RELSERV"))
	Else
		lRetorno := .F.
		SetSoapFault("GetCurriculum",STR0007)	//"Cpf nao encontrado"	
	EndIf
	
Else
	lRetorno := .F.
	SetSoapFault("GetCurriculum",STR0002)	//"Usuario nao autorizado"
EndIf

RestArea(aArea)
Return(lRetorno)                            	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetEmail2	    ³Autor  ³ Emerson Grassi Rocha	³ Data ³24/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina para configuracao de e-mail 				           	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     	   ³±±
±±³			 ³							                                  	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Servidor / Conta / Senha							          	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal RH				                                  	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD GetEmail2 WSRECEIVE UserCode WSSEND Personal WSSERVICE RhCurriculum

Local lRetorno	:= .T.

If ::UserCode=="ADMINISTRADOR" .Or. PrtChkUser(::UserCode,"RhCurriculum")  

	::Personal:EmailAccount	:= AllTrim(GetMV("MV_EMCONTA"))
	::Personal:EmailPass	:= AllTrim(GetMV("MV_EMSENHA"))
	::Personal:EmailServ	:= AllTrim(GetMV("MV_RELSERV"))
Else
	lRetorno := .F.
	SetSoapFault("GetCurriculum",STR0002)	//"Usuario nao autorizado"
EndIf

Return(lRetorno)                            	

Function wsrsp010_xxx()
Return
