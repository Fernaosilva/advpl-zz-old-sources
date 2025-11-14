#Include "Protheus.ch"

#Define _nVersao 004 //Versao do fonte

Function RupMdtF9()
	NGVersao("RUP_MDT", _nVersao)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RUP_MDT 
Função exemplo de compatibilização do release incremental. Esta função é relativa ao módulo Medicina e Segurança do Trabalho. 
Serão chamadas todas as funções compiladas referentes aos módulos cadastrados do Protheus 
Será sempre considerado prefixo "RUP_" acrescido do nome padrão do módulo sem o prefixo SIGA. 
Ex: para o módulo SIGAMDT criar a função RUP_MDT   

@param  cVersion 	Caracter Versão do Protheus
@param  cMode 		Caracter Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart 	Caracter Release de partida Ex: 002  
@param  cRelFinish 	Caracter Release de chegada Ex: 005 
@param  cLocaliz 	Caracter Localização (país) Ex: BRA 

@Author Jean Pytter da Costa 
@since 03/03/2016
@version P12.1.7
/*/
//-------------------------------------------------------------------
Function RUP_MDT( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )


	//-- Regra geral : só executar atualização quando release de partida diferente do release de chegada 
	If cRelStart <> cRelFinish
		If ( cVersion == "12" )//Executa somente para versão 7
			//Alterações definidas para o Release 007 ou superiores
			If cRelFinish >= "007"
				If cMode == "1" //Executa para cada Grupo de Empresa
					//-------------------------------------------------------------------------------
					// [Início] Inicialização da tabela de Usuários
					//-------------------------------------------------------------------------------
					// Alteração de novo campo de Responsável criado na TMK, valor '1'
					cQuery := " UPDATE " + RetSqlName( "TMK" ) + " SET TMK_RESAMB = '1' WHERE TMK_INDFUN = '4' AND TMK_RESAMB = '' AND D_E_L_E_T_ <> '*' "
					TcSqlExec( cQuery )

					// Alteração de novo campo de Responsável criado na TMK, valor '2' (Nao)
					cQuery := " UPDATE " + RetSqlName( "TMK" ) + " SET TMK_RESAMB = '2' WHERE TMK_INDFUN <> '4' AND TMK_RESAMB = '' AND D_E_L_E_T_ <> '*' "
					TcSqlExec( cQuery )
									
					//-----------------------------------------------------------------------------
					// [Fim] Inicialização da tabela de Usuários
					//-----------------------------------------------------------------------------	
				ElseIf cMode == "2" //Executa para cada Grupo de Empresa + Filial em separado
					//-------------------------------------------------------------------------------
					// [Início] Inicialização da tabela de medicamentos do atendimento de Enfermagem
					//-------------------------------------------------------------------------------
					dbSelectArea( "TL5" )
					dbSetOrder( 1 )
					dbSeek( xFilial("TL5") )
					
					//Pega os valores do campo antigo e grava no campo memo.
					While TL5->( !EoF() ) .And. TL5->TL5_FILIAL == xFilial( "TL5" )
						If !Empty( TL5->TL5_OBSERV ) .And. Empty( TL5->TL5_OBSSYP )
							RecLock( "TL5", .F. )
								MSMM(,TAMSX3("TL5_OBSERV")[1],,TL5->TL5_OBSERV,1,,050,"TL5","TL5_OBSSYP")
							TL5->( MsUnLock() )
						EndIf
						If !Empty( TL5->TL5_CODMED )
							dbSelectArea( "TY3" )
							dbSetOrder( 1 )
							If dbSeek( xFilial( "TY3" ) + TL5->TL5_NUMFIC + DtoS( TL5->TL5_DTATEN ) + TL5->TL5_HRATEN + TL5->TL5_INDICA + TL5->TL5_CODMED )
								RecLock( "TY3", .T. )
									TY3->TY3_FILIAL	:= xFilial( "TY3" )
									TY3->TY3_NUMFIC	:= TL5->TL5_NUMFIC
									TY3->TY3_DTATEN	:= TL5->TL5_DTATEN
									TY3->TY3_HRATEN	:= TL5->TL5_HRATEN
									TY3->TY3_INDICA	:= TL5->TL5_INDICA
									TY3->TY3_CODMED	:= TL5->TL5_CODMED
									TY3->TY3_QUANT 	:= TL5->TL5_QTDADE
								TY3->( MsUnLock() )
							EndIf
						EndIf
						dbSelectArea( "TL5" )
						TL5->( dbSkip() )
					End
					//-----------------------------------------------------------------------------
					// [Fim] Inicialização da tabela de medicamentos do atendimento de Enfermagem
					//-----------------------------------------------------------------------------
					
					//-------------------------------------------------------------------------------
					// [Início] Inicialização da tabela de Atestado (ASO)
					//-------------------------------------------------------------------------------
					dbSelectArea("TMY")
					dbSetOrder(1)
					dbGoTop()
					While TMY->( !Eof() )
						If TMY->TMY_NATEXA == "3"
							//Verifica se tabela é exclusiva
							cFilTMY := If( FWModeAccess("TMY") == "E", TMY->TMY_FILIAL, Space(8) )
						
							If Empty( cFilTMY )
								DbSelectArea( "TM0" )
								DbSetOrder(1)
								DbGoTop()
								If dbSeek( xFilial( "TM0" ) + TMY->TMY_NUMFIC )
									If Empty( TM0->TM0_CANDID )
										cFilTMY := cFilAnt
									Else
										cFilTMY := TM0->TM0_FILFUN
									EndIf
								EndIf
							EndIf
							
							RecLock("TMY",.F.)
								TMY->TMY_EMPFUT := cEmpAnt
								TMY->TMY_FILFUT := cFilTMY
							TMY->(MsUnlock())
						EndIf
						dbSelectArea("TMY")
						TMY->( dbSkip()	)
					End
					//-------------------------------------------------------------------------------
					// [Fim] Inicialização da tabela de Atestado (ASO)
					//-------------------------------------------------------------------------------
				EndIf
			ElseIf cRelFinish >= "013"
				
				//------------------------------------------------------------
				//|Todos os Riscos receberão "*" no campo de Departamento    |
				//------------------------------------------------------------
				dbSelectArea( "TN0" )
				dbSetOrder( 1 )
				dbGotop()
				While TN0->( !Eof() ) 
					If Empty(TN0->TN0_DEPTO)
						TN0->( RecLock( "TN0" , .F. ) ) 
							TN0->TN0_DEPTO := "*"
						TN0->( MsUnLock() )
					EndIf
					TN0->( dbSkip() )
				End
				
				//--------------------------------------------
				//| Adiciona a Departamento utilizado na SRA |
				//|  para todas as ficha médicas.            |
				//--------------------------------------------
				dbSelectArea( "TM0" )
				dbSetOrder( 1 )//TM0_FILIAL+TM0_NUMFIC
				dbGoTop()
				While TM0->( !Eof() )
					dbSelectArea("SRA")
					dbSetOrder( 1 )
					If !Empty( TM0->TM0_MAT ) .And. dbSeek( TM0->TM0_FILFUN + TM0->TM0_MAT ) .And. !Empty( SRA->RA_DEPTO ) .And. Empty(TM0->TM0_DEPTO)
						TM0->( RecLock( "TM0" , .F. ) )
							TM0->TM0_DEPTO := SRA->RA_DEPTO
						TM0->( MSUnlock() )
					EndIf
					TM0->( dbSkip() )
				End
			EndIf
		EndIf
	EndIf

Return