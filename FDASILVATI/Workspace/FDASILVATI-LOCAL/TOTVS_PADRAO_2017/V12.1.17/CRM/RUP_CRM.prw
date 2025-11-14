#Include 'Protheus.ch'

//------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_CRM()

Funções de compatibilização e/ou conversão de dados para as tabelas do sistema.

@sample		RUP_CRM("12", "2", "003", "005", "BRA")

@param		cVersion	- Versão do Protheus 
@param		cMode		- Modo de execução		- "1" = Por grupo de empresas / "2" =Por grupo de empresas + filial (filial completa)
@param		cRelStart	- Release de partida	- (Este seria o Release no qual o cliente está)
@param		cRelFinish	- Release de chegada	- (Este seria o Release ao final da atualização)
@param		cLocaliz	- Localização (país)	- Ex. "BRA"

@return		Nil

@author		Jonatas Martins
@since		14/04/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function RUP_CRM( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local aArea    := GetArea()
	
//-------------------------------------------------------------------------------
//	Chama subprocedimento para ajustar as informações de segmentos e subsegmentos
//-------------------------------------------------------------------------------
RUPCRMSEG( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )		

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RUPCRMSEG
Carga do novo campo de SEGMENTO nos cadastros de Prospect e de Clientes
Alimentação do novo cadastro de SEGMENTOS
Amarração dos SUBSEGMENTOS às contas de PROSPECTS e CLIENTES

@sample		RUPCRMSEG("12", "2", "003", "005", "BRA")

@param			cVersion	- Versão do Protheus 
@param			cMode		- Modo de execução		- "1" = Por grupo de empresas / "2" =Por grupo de empresas + filial (filial completa)
@param			cRelStart	- Release de partida	- (Este seria o Release no qual o cliente está)
@param			cRelFinish	- Release de chegada	- (Este seria o Release ao final da atualização)
@param			cLocaliz	- Localização (país)	- Ex. "BRA"

@return		Nenhum

@author		Norberto Frassi Junior
@since			13/04/2015
@version P12
@release 006 
/*/
//-------------------------------------------------------------------
Static Function RUPCRMSEG( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local nSubS    	:= 0
Local cEmptySg 	:= ""
Local cAliasSA1	:= "" 
Local cAliasSUS	:= ""

#IFDEFTOP //Proteção para evitar error log SIGALOJA
	cEmptySg 	:= Space(TAMSX3("AOV_PAI")[1])
	cAliasSA1	:= GetNextAlias() 
	cAliasSUS	:= GetNextAlias()
	// Checa versão, modo, release de partida e de chegada
	If ( cVersion == "12" ) .And. cMode == "2" .And. cRelStart < "006" .And. cRelFinish >= "006"
			
		SX5->( DbSetOrder( 1 ) )
		AOW->( DbSetOrder( 1 ) ) 					
		AOV->( DbSetOrder( 1 ) )
		SA1->( DbSetOrder( 1 ) )
		
		BeginSql Alias cAliasSA1
			SELECT A1_FILIAL, A1_COD, A1_LOJA, A1_SATIV1, A1_CODSEG
			FROM %Table:SA1% SA1
			WHERE	SA1.A1_FILIAL = %xFilial:SA1% AND SA1.A1_CODSEG = ' '
			AND SA1.A1_SATIV1 <> ' ' AND SA1.%NotDel%
		EndSql
		
		While (cAliasSA1)->( !Eof() )
			
			If SA1->( DBSeek( (cAliasSA1)->A1_FILIAL + (cAliasSA1)->A1_COD + (cAliasSA1)->A1_LOJA ) )
			
				RecLock("SA1",.F.)
				SA1->A1_CODSEG := (cAliasSA1)->A1_SATIV1
				SA1->( MsUnLock() )
				
				
				// Checa se ja existe o segmento no cadastro de segmentos e gera cadastro se nao existir
				If AOV->( !MsSeek( xFilial("AOV") + SA1->A1_CODSEG ) )
				
					RecLock("AOV",.T.)			//	Gera novo registro no novo cadastro de segmentos
					
					AOV->AOV_FILIAL := xFilial("AOV")
					AOV->AOV_CODSEG := SA1->A1_CODSEG
					AOV->AOV_PRINC  := "1"
					AOV->AOV_MSBLQL := "2"
					
					//	Atualiza a descricao de acordo com o localizacao
					If SX5->( MsSeek( xFilial("SX5") + "T3" + SA1->A1_CODSEG ) )
						If cLocaliz == "BRA"
							AOV->AOV_DESSEG := SX5->X5_DESCRI
						Else
							If __LANGUAGE == "SPANISH"
								AOV->AOV_DESSEG := SX5->X5_DESCSPA
							ElseIf __LANGUAGE ="ENGLISH"
								AOV->AOV_DESSEG := SX5->X5_DESCENG
							Else
								AOV->AOV_DESSEG := SX5->X5_DESCRI
							Endif
						Endif
					Endif
					
					AOV->( MsUnLock() )
					
				Else
					// Checa se já está cadastrado como FILHO, para transformar em PAI
					If AOV->( MsSeek(xFilial("AOV")+SA1->A1_CODSEG) ) .And. AOV->AOV_PRINC <> "1"
						RecLock("AOV",.F.)
						AOV->AOV_PRINC  := "1"
						AOV->AOV_MSBLQL := "2"
						AOV->AOV_PAI    := cEmptySg
						AOV->( MsUnLock() )
					EndIf
				EndIf
				
				// Checa os segmentos secundarios (de 2 a 8)
				For nSubS := 2 to 8
				
					cCpoSeg := "SA1->A1_SATIV"+AllTrim(Str(nSubS))
					
					If !Empty(&(cCpoSeg))			// checa se existe segmento secundario
						
						If AOV->( !MsSeek( xFilial("AOV") + &(cCpoSeg) ) )		// checa se o segmento secundario ja existe no novo cadastro de segmentos
							
							RecLock("AOV",.T.)
							
							AOV->AOV_FILIAL := xFilial("AOV")
							AOV->AOV_CODSEG := (&(cCpoSeg))
							AOV->AOV_MSBLQL := "2"
							
							If !Empty(SA1->A1_CODSEG)					//	cadastra como FILHO
								AOV->AOV_PRINC  := "2"
								AOV->AOV_PAI    := SA1->A1_CODSEG
							Else											//	cadastra como PAI
								AOV->AOV_PRINC  := "1"
								AOV->AOV_PAI    := cEmptySg
							EndIf
							
							If SX5->( MsSeek( xFilial("SX5") + "T3" + &(cCpoSeg) ) )
								If cLocaliz == "BRA"
									AOV->AOV_DESSEG := SX5->X5_DESCRI
								Else
									If __LANGUAGE == "SPANISH"
										AOV->AOV_DESSEG := SX5->X5_DESCSPA
									ElseIf __LANGUAGE ="ENGLISH"
										AOV->AOV_DESSEG := SX5->X5_DESCENG
									Else
										AOV->AOV_DESSEG := SX5->X5_DESCRI
									Endif
								Endif
							Endif
							
							AOV->(  MsUnLock() )
							
						Else
						
							If AOV->AOV_PRINC == "2" .AND. AOV->AOV_PAI <> SA1->A1_CODSEG		//	deixa o subsegmento como PAI caso tenha mais de um PAI
								RecLock("AOV",.F.)
								AOV->AOV_PRINC  := "1"
								AOV->AOV_PAI    := cEmptySg
								AOV->( MsUnLock() )
							EndIf
						
						EndIf
						
						// Atualiza a amarracao de conta a subsegmentos (AOW)
						If AOW->( !MsSeek( xFilial("AOW") + "SA1"+ xFilial("SA1") + SA1->A1_COD + SA1->A1_LOJA + SA1->A1_CODSEG +&( cCpoSeg ) ) ) .And. !Empty( SA1->A1_CODSEG )
							RecLock("AOW",.T.)
							AOW->AOW_FILIAL := xFilial("AOW")
							AOW->AOW_FILENT := xFilial("SA1")
							AOW->AOW_ENTIDA := "SA1"
							AOW->AOW_CODCNT := SA1->A1_COD
							AOW->AOW_LOJCNT := SA1->A1_LOJA
							AOW->AOW_CODSEG := SA1->A1_CODSEG
							AOW->AOW_SUBSEG := (&(cCpoSeg))
							AOW->( MsUnLock() )
						EndIf
						
					EndIf
					
				Next nSubS
			
			EndIf
			
			(cAliasSA1)->( DBSkip() )
		
		End
		
		BeginSql Alias cAliasSUS
			SELECT US_FILIAL, US_COD, US_LOJA, US_SATIV, US_CODSEG
			FROM %Table:SUS% SUS
			WHERE	SUS.US_FILIAL = %xFilial:SUS% AND SUS.US_CODSEG = ' '
			AND SUS.US_SATIV <> ' ' AND SUS.%NotDel%
		EndSql
		
		While (cAliasSUS)->( !Eof() )
			
			If SUS->( DBSeek( (cAliasSUS)->US_FILIAL + (cAliasSUS)->US_COD + (cAliasSUS)->US_LOJA ) )
			
				RecLock("SUS",.F.)
				SUS->US_CODSEG := (cAliasSUS)->US_SATIV
				SUS->( MsUnLock() )
				
				
				// Checa se ja existe o segmento no cadastro de segmentos e gera cadastro se nao existir
				If AOV->( !MsSeek( xFilial("AOV") + SUS->US_CODSEG) )
					RecLock("AOV",.T.)			//	Gera novo registro no novo cadastro de segmentos
					
					AOV->AOV_FILIAL := xFilial("AOV")
					AOV->AOV_CODSEG := SUS->US_CODSEG
					AOV->AOV_PRINC  := "1"
					AOV->AOV_MSBLQL := "2"
					
					//	Atualiza a descricao de acordo com o localizacao
					If SX5->( MsSeek( xFilial("SX5") + "T3" + SUS->US_CODSEG ) )
						If cLocaliz == "BRA"
							AOV->AOV_DESSEG := SX5->X5_DESCRI
						Else
							If __LANGUAGE == "SPANISH"
								AOV->AOV_DESSEG := SX5->X5_DESCSPA
							ElseIf __LANGUAGE ="ENGLISH"
								AOV->AOV_DESSEG := SX5->X5_DESCENG
							Else
								AOV->AOV_DESSEG := SX5->X5_DESCRI
							Endif
						Endif
					Endif
					
					AOV->( MsUnLock() )
					
				Else
				
					// Checa se já está cadastrado como FILHO, para transformar em PAI
					If AOV->( MsSeek(xFilial("AOV")+SUS->US_CODSEG) ) .And. AOV->AOV_PRINC <> "1"
						RecLock("AOV",.F.)
						AOV->AOV_PRINC  := "1"
						AOV->AOV_MSBLQL := "2"
						AOV->AOV_PAI    := cEmptySg
						AOV->( MsUnLock() )
					EndIf
					
				EndIf
				
				// Checa os segmentos secundarios (de 2 a 8)
				For nSubS := 2 to 8
				
					cCpoSeg := "SUS->US_SATIV"+AllTrim(Str(nSubS))
					
					If !Empty(&(cCpoSeg))			// checa se existe segmento secundario
						
						If AOV->( !MsSeek( xFilial("AOV") + &(cCpoSeg) ) )		// checa se o segmento secundario ja existe no novo cadastro de segmentos
							RecLock("AOV",.T.)
							AOV->AOV_FILIAL := xFilial("AOV")
							AOV->AOV_CODSEG := (&(cCpoSeg))
							AOV->AOV_MSBLQL := "2"
							If !Empty(SUS->US_CODSEG)					//	cadastra como FILHO
								AOV->AOV_PRINC  := "2"
								AOV->AOV_PAI    := SUS->US_CODSEG
							Else											//	cadastra como PAI
								AOV->AOV_PRINC  := "1"
								AOV->AOV_PAI    := cEmptySg
							EndIf
							
							If SX5->( MsSeek( xFilial("SX5") + "T3" + &(cCpoSeg) ) )
								If cLocaliz == "BRA"
									AOV->AOV_DESSEG := SX5->X5_DESCRI
								Else
									If __LANGUAGE == "SPANISH"
										AOV->AOV_DESSEG := SX5->X5_DESCSPA
									ElseIf __LANGUAGE ="ENGLISH"
										AOV->AOV_DESSEG := SX5->X5_DESCENG
									Else
										AOV->AOV_DESSEG := SX5->X5_DESCRI
									Endif
								Endif
							Endif
							
							AOV->(  MsUnLock() )
							
						Else
						
							If AOV->AOV_PRINC == "2" .AND. AOV->AOV_PAI <> SUS->US_CODSEG		//	deixa o subsegmento como PAI caso tenha mais de um PAI
								RecLock("AOV",.F.)
								AOV->AOV_PRINC  := "1"
								AOV->AOV_PAI    := cEmptySg
								AOV->( MsUnLock() )
							EndIf
							
						EndIf
						
						// Atualiza a amarracao de conta a subsegmentos (AOW)
						If AOW->( !MsSeek( xFilial("AOW") + "SUS"+ xFilial("SUS") + SUS->US_COD + SUS->US_LOJA + SUS->US_CODSEG +&( cCpoSeg ) ) ) .And. !Empty( SUS->US_CODSEG )
							RecLock("AOW",.T.)
							AOW->AOW_FILIAL := xFilial("AOW")
							AOW->AOW_FILENT := xFilial("SUS")
							AOW->AOW_ENTIDA := "SUS"
							AOW->AOW_CODCNT := SUS->US_COD
							AOW->AOW_LOJCNT := SUS->US_LOJA
							AOW->AOW_CODSEG := SUS->US_CODSEG
							AOW->AOW_SUBSEG := (&(cCpoSeg))
							AOW->( MsUnLock() )
						EndIf
						
					EndIf
					
				Next nSubS
			
			EndIf
			
			(cAliasSUS)->( DBSkip() )
			
		End
		
		// Complementa o cadastro de Segmentos a partir das tabelas do SX5 (T3) faltantes.     
		If SX5->( MsSeek( xFilial("SX5") + "T3" ) )
			
			While SX5->( !Eof() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == "T3"
				If AOV->( !MsSeek( xFilial("AOV") + SX5->X5_CHAVE ) )
					RecLock("AOV",.T.)
					AOV->AOV_FILIAL := xFilial("AOV")
					AOV->AOV_CODSEG := SX5->X5_CHAVE
					If __LANGUAGE == "SPANISH"
						AOV->AOV_DESSEG := SX5->X5_DESCSPA
					ElseIf __LANGUAGE ="ENGLISH"
						AOV->AOV_DESSEG := SX5->X5_DESCENG
					Else
						AOV->AOV_DESSEG := SX5->X5_DESCRI
					EndIf
					AOV->AOV_PRINC  := "1"
					AOV->AOV_PAI    := cEmptySg
					AOV->AOV_MSBLQL := "2"
					AOV->( MsUnLock() )
				EndIf
				SX5->(DbSkip())
			End
			
		EndIf
		
	EndIf
#ENDIF

Return Nil