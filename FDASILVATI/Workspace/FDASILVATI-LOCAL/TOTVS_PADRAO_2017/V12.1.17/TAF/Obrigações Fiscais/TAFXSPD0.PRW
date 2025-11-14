#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} TafxSpd0

Realiza a Geracao do Bloco 0 do Sped Fiscal

@Param	aWizard	->	 Wizard de geracao do Arquivo
		cFilSel	->	Variavel com as Filiais escolhidas pelo Usuario
		lConv115   -> Indica se faz parte do convenio 115 do ICMS
		cPerfilSPD -> Indica qual o perfil do contribuinte
		cTabSped   -> Alias da tabela de geração das informações
		cJobAux    -> Nome da variavel responsavel pelo controle de termino do Bloco - Mult Thread

@Return ( Nil )

@Author Rodrigo Aguilar
@Since 14/02/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Function TafxSpd0( aWizard, cFilSel, lConv115, cPerfilSPD, cTabSped, cJobAux )

Local cDrive  := ""
Local cPath   := ""
Local cExt    := ""
Local cTxtBlc := ""

Local lSave  := .F.
Local lFound := .T.
Local oError := ErrorBlock( { |Obj| Conout( "Mensagem de Erro: " + Chr(10)+ Obj:Description + Chr(10)+ Obj:ErrorStack ) } )

Default cJobAux := ""

//Tratamento para que caso ocorra Erro durante o processamento não estoure na tela
//é exibida uma mensagem tratada do erro para o usuário final
Begin Sequence

	//Execucao do Bloco 0
	Bloco0( aWizard, cFilSel, lConv115, cTabSped )

Recover
	lFound := .F.

End Sequence

//Tratamento para quando ocorrer erros durante o processamento
ErrorBlock( oError )

If !lFound
	//Status 9 - Indico Que ocorreu Erro no processamento
	PutGlbValue( cJobAux , "9" )
	GlbUnlock()

Else
	//Status 1 - Indico que o bloco foi encerrado corretamente para processamento Mult Thread
	PutGlbValue( cJobAux , "1" )
	GlbUnlock()

	//Altera o Status da tabela de controle para 2, indicando que o bloco foi processado
	xTafCtlObr( "2", "0", aWizard, cFilSel, , "TAFGERCTL", "SPEDFIS" )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Bloco0

Monta a Estrutura de Geracao dos Registros referentes ao BLOCO 0

@Param	aWizard    -> Wizard Com as Parametrizacoes do usuario
		cFilSel    -> String com as Filiais selecionadas pelo usuario
		lConv115   -> Indica se faz parte do convenio 115 do ICMS
		cTabSped   -> Alias da tabela de geração das informações

@Return ( Nil )

@Author Rodrigo Aguilar
@Since 14/02/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function Bloco0( aWizard, cFilSel, lConv115, cTabSped )

Local aRet := Array( 4 )

//Array para que as contas contabeis de excecao ( Que não se enquadra nas querys ) seja gerada ( Exemplo: Registro 0300 )
Local aCtaContab := {}

//Array paa que os centro de custos de excecao ( Que nao se enquadra nas querys ) seja gerado ( Exemplo: Registro 0300 )
Local aCentroCus := {}
Local aAreaSM0	 := SM0->( getArea() )

Private aInfoGrv := {}

//No caso do Sped Fiscal apenas pode ser gerada uma filial por processamento, sendo assim, antes de iniciar a execução dos blocos
//eu seto a filial onde ocorrera o processamento
//cFilAnt := Substr( cFilSel, 2, 2 )

//Array com as informações a serem geradas na tabela compartilhada
//Filial + Data Inicio + Data Final + Bloco + Sequencializador
aInfoGrv := { cFilAnt , DToS( aWizard[1,1] ), DToS( aWizard[1,2] ), "0", 0 }

SM0->(MsSeek (cEmpAnt+cFilAnt, .T.))

//Geração do registro 0000
Reg0000( aWizard )

//Geração do registro 0001
Reg0001( aWizard )

//Geração do registro 0005
Reg0005( aWizard )

//Geração do registro 0015
Reg0015( aWizard )

//Geração do registro 0100
Reg0100( aWizard )

restArea( aAreaSM0 )

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0000

Realiza a Emissao do Registro 0000 - Abertura, Identificacao e Referencias

@Param	aWizard  -> Parametros de Geracao do Sped Fiscal
		cStrTxt  -> String para gravacao do Registro

@Return ( nContReg )

@author Rodrigo Aguilar
@since  02/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0000( aWizard )

Local cDelimit := "|"

//Posiciona na tabela C09 para pegar a descrição da UF por extenso
XFunUFID()

cStrTxt := cDelimit
cStrTxt += "0000" + cDelimit 																																					//01 - REG
cStrTxt += Alltrim( aWizard[1][5] ) + cDelimit                                                           															//02 - COD_VER
cStrTxt += SubStr( aWizard[2][1], 1, 1 ) + cDelimit  																														//03 - COD_FIN
cStrTxt += Dt2Caract( aWizard[1][1] )  + cDelimit	   																										//04 - DT_INI
cStrTxt += Dt2Caract( aWizard[1][2] ) + cDelimit				   																							//05 - DT_FIM
cStrTxt += Alltrim( SM0->M0_NOMECOM ) + cDelimit 																															//06 - NOME
cStrTxt += SpedConType( SpedVldIE( Iif( RetPessoa( SM0->M0_CGC ) == "J", SM0->M0_CGC, "") ) ) + cDelimit																//07 - CNPJ
cStrTxt += SpedConType( SpedVldIE( Iif( RetPessoa( SM0->M0_CGC ) == "F", SM0->M0_CGC, "") ) ) + cDelimit																//08 - CPF
cStrTxt += AllTrim(SM0->M0_ESTENT) + cDelimit 																																//09 - UF
cStrTxt += SpedConType( SpedVldIE( SM0->M0_INSC, .F., .F. ) ) + cDelimit																									//10 - IE
cStrTxt += AllTrim(Iif( Upper( SM0->M0_ESTENT ) == "EX", "", Iif( Len( Alltrim( SM0->M0_CODMUN ) ) <= 5, C09->C09_CODIGO, "") + SM0->M0_CODMUN )) + cDelimit 	//11 - COD_MUN
cStrTxt += SPEDConType( SM0->M0_INSCM ) + cDelimit 																															//12 - IM
cStrTxt += SPEDConType( SM0->M0_INS_SUF ) + cDelimit 																														//13 - SUFRAMA
cStrTxt += SubStr( aWizard[2][2], 1, 1 ) + cDelimit 																															//14 - IND_PERFIL
cStrTxt += SubStr( aWizard[2][3], 1, 1 ) + cDelimit 																															//15 - IND_ATIV
cStrTxt +=	CRLF

WrtStrTxt( , @cStrTxt, .T., aInfoGrv, "0000" )

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0001

Realiza a Emissao do Registro 0001 - Abertura do Bloco 0

@Param	aWizard  -> Parametros de Geracao do Sped Fiscal
		cStrTxt  -> String para gravacao do Registro

@Return ( nContReg )

@author Rodrigo Aguilar
@since  15/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0001( aWizard )

Local cDelimit := "|"

cStrTxt := cDelimit
cStrTxt += "0001" + cDelimit 		//01 - REG
cStrTxt += "0" 	  + cDelimit 		//02 - IND_MOV
cStrTxt += CRLF

WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "0001" )

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0005

Realiza a Emissao do Registro 0005 - Dados Complementares da Entidade

@Param	aWizard -> Parametros de Geracao do Sped Fiscal
		cStrTxt -> String para gravacao do Registro

@Return ( nContReg )

@author Rodrigo Aguilar
@since  03/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0005( aWizard )

Local cDelimit  := "|"
Local cEmail    := ""
Local cNomeFant := ""

Local cTel := SpedConType( SpedVldIE( SM0->M0_TEL ) )
Local cFax := SpedConType( SpedVldIE( SM0->M0_FAX ) )

//Busca pelo Email no Cadastro de complemento de Empresa
C1E->(DbSetOrder(3))
If C1E->( MsSeek( xFilial( "C1E" ) + Alltrim( SM0->M0_CODFIL ) ) )
	cEmail    := C1E->C1E_EMAIL
	cNomeFant := C1E->C1E_NOME
EndIf

//Se não estiver preenchido informação na C1E então pega inf. da SM0
If Empty(cNomeFant)
	cNomeFant := SM0->M0_NOME
EndIf

cStrTxt := cDelimit
cStrTxt += "0005" + cDelimit 																										 						//01 - REG
cStrTxt += Alltrim( cNomeFant ) + cDelimit																								 				//02 - FANTASIA
cStrTxt += SpedConType( SM0->M0_CEPENT ) + cDelimit 																				 						//03 - CEP
cStrTxt += Alltrim( SpedConType( FisGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT ) [1] ) ) + cDelimit			 									 	//04 - END
cStrTxt += Iif( !Empty( FisGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT )[2] ), FisGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT )[3], "SN" ) + cDelimit //05 - NUM
cStrTxt += SpedConType( Iif( !Empty( SM0->M0_COMPENT ), SM0->M0_COMPENT, FisGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT )[4] ) ) + cDelimit 	 	//06 - COMPL
cStrTxt += SpedConType( SM0->M0_BAIRENT ) + cDelimit																				 						//07 - BAIRRO
cStrTxt += Iif( Len( Alltrim( cTel ) ) == 10, cTel, SubStr( cTel, ( Len ( cTel ) - 9 ), Len( cTel ) ) ) + cDelimit								//08 - FONE
cStrTxt += Iif( Len( Alltrim( cFax ) ) == 10, cFax, SubStr( cFax, ( Len ( cFax ) - 9 ), Len( cFax ) ) ) + cDelimit 								//09 - FAX
cStrTxt += Alltrim( Iif( !Empty(aWizard[2][4]), aWizard[2][4], cEmail ) ) + cDelimit 														 		//10 - EMAIL
cStrTxt +=	CRLF


WrtStrTxt( , @cStrTxt, .T., @aInfoGrv, "0005" )


Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0015

Realiza a Emissao do Registro 0015 - Dados do Contribuinte Substituto

@Param	aWizard -> Parametros de Geracao do Sped Fiscal
		cStrTxt -> String para gravacao do Registro

@Return ( nContReg )

@author Rodrigo Aguilar
@since  08/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0015( aWizard )

Local cStrTxt   := ""
Local cDelimit  := "|"
Local cAliasC1E := GetNextAlias()
Local cIEST 	  := ""

A117QrySp0( cAliasC1E, aWizard, "C1E" )

While (cAliasC1E)->(!Eof())
	If (cAliasC1E)->C1F_IEST $ "."
		cIEST := StrTran( (cAliasC1E)->C1F_IEST, ".", "")
	ElseIf (cAliasC1E)->C1F_IEST $ "-"
		cIEST := StrTran( (cAliasC1E)->C1F_IEST, "-", "")
	ElseIf (cAliasC1E)->C1F_IEST $ "/"
		cIEST := StrTran( (cAliasC1E)->C1F_IEST, "/", "")
	ElseIf (cAliasC1E)->C1F_IEST $ "\"
		cIEST := StrTran( (cAliasC1E)->C1F_IEST, "\", "")
	Else
		cIEST := (cAliasC1E)->C1F_IEST
	EndIf
	cStrTxt += cDelimit
	cStrTxt += "0015" + cDelimit                      		//01 - REG
	cStrTxt += (cAliasC1E)->C09_UF + cDelimit        		//02 - UF_ST
	cStrTxt += Alltrim( cIEST ) + cDelimit  					//03 - IE_ST
	cStrTxt +=	CRLF

	(cAliasC1E)->(DbSkip())
EndDo

//Tratamento para que a informação somente seja gerada quando exista
If !Empty( cStrTxt )
	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, "0015" )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0100

Realiza a Emissao do Registro 0100 - Dados do Contabilista

@Param	aWizard -> Parametros de Geracao do Sped Fiscal
		cStrTxt -> String para gravacao do Registro

@Return ( nContReg )

@author Rodrigo Aguilar
@since 08/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0100( aWizard )

Local cStrTxt  := ""
Local cDelimit := "|"

Local cAliasC2J := "C2J"

Local cIdCont   := Alltrim( aWizard[3][1] )

C09->(DbSetOrder(3))
C07->(DbSetOrder(4))

DbSelectArea(cAliasC2J)
(cAliasC2J)->(DbSetOrder(5))
If (cAliasC2J)->( MsSeek( xFilial( cAliasC2J ) + cIdCont, .T. ) )

	cStrTxt += cDelimit
	cStrTxt += "0100" + cDelimit            		  			  											  //01 - REG
	cStrTxt += Alltrim( (cAliasC2J)->C2J_NOME ) + cDelimit	  	  										  //02 - NOME
	cStrTxt += Alltrim( (cAliasC2J)->C2J_CPF  ) + cDelimit 	  											  //03 - CPF
	cStrTxt += Alltrim( (cAliasC2J)->C2J_CRC  ) + cDelimit 	  											  //04 - CRC
	cStrTxt += Alltrim( (cAliasC2J)->C2J_CNPJ ) + cDelimit	  	  										  //05 - CNPJ
	cStrTxt += Alltrim( (cAliasC2J)->C2J_CEP  ) + cDelimit  	                                     //06 - CEP
	cStrTxt += Alltrim( (cAliasC2J)->C2J_END  ) + cDelimit	  	  									     //07 - ENDERECO
	cStrTxt += Alltrim( (cAliasC2J)->C2J_NUM  ) + cDelimit  	  										  //08 - NUMERO
	cStrTxt += Alltrim( (cAliasC2J)->C2J_COMPL ) + cDelimit     										  //09 - COMPLEMENTO
	cStrTxt += Alltrim( (cAliasC2J)->C2J_BAIRRO ) + cDelimit	  										  //10 - BAIRRO
	cStrTxt += Alltrim( (cAliasC2J)->C2J_DDD    ) + Alltrim( (cAliasC2J)->C2J_FONE   ) + cDelimit	  //11 - FONE
	cStrTxt += Alltrim( (cAliasC2J)->C2J_DDDFAX ) + Alltrim( (cAliasC2J)->C2J_FAX    ) + cDelimit	  //12 - FAX
	cStrTxt += Alltrim( (cAliasC2J)->C2J_EMAIL  ) + cDelimit

	If C09->(MsSeek( xFilial("C09") + (cAliasC2J)->C2J_UF ) )
		If C07->( MsSeek( xFilial("C07") + (cAliasC2J)->C2J_UF + (cAliasC2J)->C2J_CODMUN ) )
			cStrTxt += Alltrim( C09->C09_CODIGO + C07->C07_CODIGO ) + cDelimit	  						  //14 - COD_MUN
		Else
			cStrTxt += "" + cDelimit	  																		  //14 - COD_MUN
		EndIf
	Else
		cStrTxt += "" + cDelimit	  																		  //14 - COD_MUN
	EndIf
	cStrTxt	+=	CRLF

	WrtStrTxt( , @cStrTxt, .T., @aInfoGrv, "0100" )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} R0150R0175

Realiza a Emissao dos Registros 0150 - Cadastro do Participante
                    e Registros 0175 - Alteracao do Participante

Serao realizadas querys para TODAS as filiais selecionadas nos parametros de
Emissao do Sped, assim garanto que toda informacao retornada nos blocos de
movimentos estarao contidas no BLOCO 0

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro

@Return ( { nCont0150, nCont0175 } )

@author Rodrigo Aguilar
@since  03/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function R0150R0175( cFilSel, aWizard, cCodPar, aInfoGrv )

Local cDelimit  	:= "|"
Local cDataAlt  	:= ""
Local cNumCamp  	:= ""
Local cCodMun     := ""
Local cStrTxt     := ""
Local cAliasC1H 	:= "C1H"
Local cAliasC1R 	:= "C1R"
Local lInfHist 	:= .T.
Local cPerDe 		:= StrZero(Month(aWizard[1][1]),2) + StrZero(Year(aWizard[1][1]),4)		// Data De digitada na Wizard
Local cPerAte		:= StrZero(Month(aWizard[1][2]),2) + StrZero(Year(aWizard[1][2]),4)		// Data Até digitada na Wizard
Local aDadosPart	:= {}
Local aAreaC1H	:=	C1H->( GetArea() )
Local aAreaC07	:=	C07->( GetArea() )
Local cChave		:= ""																				// Chave para busca das informacoes historicas
Local cAliasTbH	:= "C1I"																			// Alias da tabela que contem historico de alterações
Local aCmpTbHist 	:= {"C1I_DTALT","C1I_NRCAMP","C1I_CTDANT"}
Local aTbCmps		:= {"C1R",3,"C1R_NOME"}
Local cIE			:= ""

// Abre tabela de historico - C1I
dbSelectArea(cAliasTbH)
(cAliasTbH)->(dbSetOrder(1))

//Abre tabela de campos do cadastro - C1R
dbSelectArea(aTbCmps[1])
(aTbCmps[1])->(dbSetOrder(aTbCmps[2])) // Order(3) -> FILIAL + ID

//Setando Indices para Seeks no Processamento
C1R->(DbSetOrder(3))
C08->(DbSetOrder(3))
C09->(DbSetOrder(3))
C07->(DbSetOrder(4))
C1H->(DbSetOrder(1))

If (cAliasC1H)->( MsSeek( xFilial("C1H") + cCodPar ) )

	cCodPar   := (cAliasC1H)->( C1H_CODPAR )
	cChave 	:= (cAliasC1H)->( C1H_FILIAL + C1H_ID )

	//Busca do Código do Municipio
	dbSelectArea("C09")
	C09->(dBSetOrder(3))
	If C09->( MsSeek( xFilial( "C09" ) + (cAliasC1H)->C1H_UF ) )
		dbSelectArea("C07")
		C07->(dBSetOrder(4))
		If C07->( MsSeek( xFilial( "C07" ) + C09->C09_ID + (cAliasC1H)->C1H_CODMUN ) )
			cCodMun := ( Alltrim(C09->C09_CODIGO) + Alltrim(C07->C07_CODIGO) )
		EndIf
	EndIf

	//Se IE for isento, usar em branco. Fonte: http://www1.receita.fazenda.gov.br/sped/faq/Perguntas_Frequentes_versao10_032013.pdf
	If AllTrim((cAliasC1H)->C1H_IE) == "ISENTO" .Or. AllTrim((cAliasC1H)->C1H_IE) == "ISENTA"
		cIE := ""
	Else
		cIE := AllTrim((cAliasC1H)->C1H_IE    )	//IE PART
	EndIf

	// -----------------------------------------------------------------------
	// aDadosPart - Array contendo informaçoes do participante.
	// Carga inicial com as informacoes corrente do cadastro de participantes
	//					[1] - Dado/informacao					[2] - token/nome do campo
	aDadosPart := {	{(cAliasC1H)->C1H_CODPAR    			,"CODPAR" 		},;		//01 - CODIGO PART
						{(cAliasC1H)->C1H_NOME					,"NOME"		},;		//02 - NOME PART
						{(cAliasC1H)->C1H_CODPAI					,"CODPAI"		},;		//03 - PAIS
						{(cAliasC1H)->C1H_CNPJ					,"CNPJ"		},;		//04 - CNPJ PART
						{(cAliasC1H)->C1H_CPF					,"CPF"			},;		//05 - CPF PART
						{ cIE 										,"IE"			},;		//06 - IE PART
						{ cCodMun									,"CODMUN"		},;		//07 - MUNICIPO PART
						{(cAliasC1H)->C1H_SUFRAM					,"SUFRAM"		},;		//08 - SUFRAMA PART
						{(cAliasC1H)->C1H_END 					,"END"			},;		//09 - ENDERECO PART
						{(cAliasC1H)->C1H_NUM 					,"NUM"			},;		//10 - NUM PART
						{(cAliasC1H)->C1H_COMPL					,"COMPL"		},;		//11 - COMPLEMENTO PART
						{(cAliasC1H)->C1H_BAIRRO					,"BAIRRO"		}} 		//12 - BAIRRO PART

	// ---------------------------------------------------------
	// Verifica se deve buscar alteracoes de historico
	If lInfHist
		TAFSpdHist(@aDadosPart,cAliasTbH,cChave,"C1I_FILIAL+C1I_ID",aCmpTbHist,aTbCmps,cPerDe,cPerAte)
	EndIf

	cStrTxt := cDelimit
	cStrTxt += "0150" + cDelimit 	               								//01 - REG

	// ----------------------------------------------------------
	// Gera as informacoes de acordo com o Array aDadosPart
	cStrTxt += Alltrim( aDadosPart[01,01] ) 	+ cDelimit   						//02 - CODIGO PART
	cStrTxt += Alltrim( aDadosPart[02,01]   ) + cDelimit 	    				//03 - NOME PART

	//Busca pelo código do País
	If C08->(MsSeek( xFilial("C08") + aDadosPart[03,01]  ) )
		cStrTxt += Alltrim( C08->C08_CODIGO ) + cDelimit 						//04 - PAIS
	Else
		cStrTxt += "" + cDelimit								 						//04 - PAIS
	EndIf

	cStrTxt += Alltrim( aDadosPart[04,01]  ) + cDelimit      					//05 - CNPJ PART
	cStrTxt += Alltrim( aDadosPart[05,01]  ) + cDelimit      					//06 - CPF PART
	cStrTxt += Alltrim( aDadosPart[06,01]  ) + cDelimit     					//07 - IE PART
	cStrTxt += Alltrim( aDadosPart[07,01]  ) + cDelimit    						//08 - MUNICIPO PART
	cStrTxt += Alltrim( aDadosPart[08,01]  ) + cDelimit    						//09 - SUFRAMA PART
	cStrTxt += Alltrim( aDadosPart[09,01]  ) + cDelimit    						//10 - ENDERECO PART
	cStrTxt += Alltrim( aDadosPart[10,01]  ) + cDelimit    						//11 - NUM PART
	cStrTxt += Alltrim( aDadosPart[11,01]  ) + cDelimit    						//12 - COMPLEMENTO PART
	cStrTxt += Alltrim( aDadosPart[12,01]  ) + cDelimit    						//13 - BAIRRO PART
	cStrTxt	+=	CRLF

	//Verifica se existem alterações para o Participant que está sendo processado
	If C1I->( MsSeek( xFilial( "C1I" ) + (cAliasC1H)->C1H_ID ) )

		//Laço para verificar todas as alterações realizadas
		While C1I->( !Eof() ) .And. C1I->C1I_ID == (cAliasC1H)->C1H_ID

			//Verifico se a alteração esta entre o período de geração do Sped
			If C1I->C1I_DTALT >= aWizard[1][1] .And. C1I->C1I_DTALT <= aWizard[1][2]

				//Busco o código do campo que foi alterado
				If C1R->( MsSeek( xFilial( "C1R" ) + C1I->C1I_NRCAMP ) )

					//Verifico se o campo alterado eh solicitado no Sped
					If C1R->C1R_CODIGO $ ( '003|004|005|006|008|009|011|012|013|015' )
					
						cNumCamp := Right(AllTrim((cAliasC1R)->C1R_CODIGO), 2)
					
						If cNumCamp $ ( '11|12|13' )
							cNumCamp := AllTrim(Str(Val(cNumCamp) - 1))						
						EndIf
						
						If cNumCamp == "15"
							cNumCamp := '13'
						EndIf
				    		    	
				    	cDataAlt := Left(DTOC((cAliasTbH)->C1I_DTALT), 2) + SubStr(DTOC((cAliasTbH)->C1I_DTALT), 4, 2 ) + Right(DTOC((cAliasTbH)->C1I_DTALT), 4 )			    	                  
				    	
				    	cStrTxt += cDelimit					    						
						cStrTxt += "0175" + cDelimit      	 							//01 - REG   
						cStrTxt += cDataAlt + cDelimit        							//02 - DT_ALT
						cStrTxt += cNumCamp + cDelimit        		   		     		//03 - NR_CAMPO
						cStrTxt += Alltrim( (cAliasTbH)->C1I_CTDANT ) + cDelimit	//04 - CONT_ANT
						cStrTxt	+=	CRLF

					EndIf
				EndIf
			EndIf
			C1I->( DbSkip() )
		EndDo
	EndIf
EndIf



If !Empty( cStrTxt )
	cCodPar := "0150" + cCodPar
	WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cCodPar )
EndIf

RestArea( aAreaC1H )
RestArea( aAreaC07 )

Return ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0190

Realiza a Emissao da Identificacao das Unidades de Medida

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro

@Return ( nContReg )

@author Rodrigo Aguilar
@since  03/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function Reg0190Spd( cFilSel, aWizard, cCodUn, aInfoGrv )

Local cStrTxt   := ""
Local cDelimit  := "|"
Local cAliasC1J := "C1J"
Local aAreaC1J  := C1J->( GetArea() )

(cAliasC1J)->( DbSetOrder( 1 ) )// FILIAL + CODIGO

If (cAliasC1J)->( MsSeek( xFilial( "C1J" ) + cCodUn ) )

	cStrTxt += cDelimit
	cStrTxt += "0190" + cDelimit                  			         						//01 - REG
	cStrTxt += Alltrim( Right( Alltrim( (cAliasC1J)->(C1J_CODIGO) ), 6 )) + cDelimit    //02 - UNID
	cStrTxt += Alltrim( StrTran( (cAliasC1J)->C1J_DESCRI, CRLF, "" ) ) + cDelimit       //03 - DESCRICAO
	cStrTxt	+=	CRLF

	(cAliasC1J)->( DbSkip() )

EndIf

If !Empty( cStrTxt )
	cCodUn := "0190" + cCodUn
	WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cCodUn )
EndIf

RestArea( aAreaC1J )

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} R0200R0205

Realiza a Emissao da Tabela de Identificacao do Item  / Alteracao do Item

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro
			lConv115  -> Indica se faz parte do convenio 115 do ICMS

@Return ( { nCont0200, nCont0205, nCont0206, nCont0220 } )

@author Rodrigo Aguilar
@since  04/01/2013

@Alter  Demetrio Fontes De Los Rios
@Date    16/08/2014
@version 1.1 - Em Joinville

/*/
//-------------------------------------------------------------------
Function R0200R0205( cFilSel, aWizard, cCodItem, aInfoGrv, cUnNF, cTabSpd )

Local cStrTxt   	:= ""
Local cStrTxt02 	:= ""
Local cStrTxt03 	:= ""
Local cStrTxt04 	:= ""

Local cDataIniA 	:= ""
Local cDataFimA 	:= ""
Local cDataAnt  	:= ""
Local cQuery		:= ""
local cAliasQuery   := GetNextAlias()

Local cAliasC1L 	:= "C1L"

Local cDelimit  	:= "|"

Local lFirst0205	:= .T.

Local lInfHist 	    := .T.
Local cPerDe 		:= StrZero(Month(aWizard[1][1]),2) + StrZero(Year(aWizard[1][1]),4)		// Data De digitada na Wizard
Local cPerAte		:= StrZero(Month(aWizard[1][2]),2) + StrZero(Year(aWizard[1][2]),4)		// Data Até digitada na Wizard
Local aDadosProd	:= {}																				// Array contendo os dados do produto
Local cChave		:= ""																				// Chave para busca das informacoes historicas
Local cAliasTbH	    := "C1M"																			// Alias da tabela que contem historico de alterações
Local aCmpTbHist 	:= {"C1M_DTALT","C1M_NRCAMP","C1M_CTDANT"}
Local aTbCmps		:= {"C2Q",3,"C2Q_NOMCPO"}

Local aAreaC1J 	:= {}
Local cDataDe   	:= DToS( aWizard[1][1] )
Local cDataAte  	:= DToS( aWizard[1][2] )
Local cCest		:= ''

Default cUnNF := ""

// Abre tabela de historico - C1M
dbSelectArea(cAliasTbH)
(cAliasTbH)->(dbSetOrder(1))

//Abre tabela de campos do cadastro - C1R
dbSelectArea(aTbCmps[1])
(aTbCmps[1])->(dbSetOrder(aTbCmps[2])) // Order(3) -> FILIAL + ID

C6X->(DbSetOrder(1))
C1K->(DbSetOrder(2))
C1J->(DbSetOrder(3))

C0A->(DbSetOrder(3))
C2M->(DbSetOrder(3))
C3Z->(DbSetOrder(3))
C0B->(DbSetOrder(3))
C0G->(DbSetOrder(8))



aAreaC1L := (cAliasC1L)->(getArea())
(cAliasC1L)->(DbSetOrder(1))// FILIAL + CODIGO

If (cAliasC1L)->( MsSeek( xFilial("C1L") + cCodItem  ) )

	cCodItem := (cAliasC1L)->(C1L_CODIGO)
	cChave   := (cAliasC1L)->( C1L_FILIAL + C1L_ID )

	cTpItem  := ""
	If C2M->( MsSeek( xFilial("C2M") + (cAliasC1L)->C1L_TIPITE ) )
		cTpItem := C2M->C2M_CODIGO
	EndIf

	cCodNcm  := ""
	cExNcm   := ""
	If C0A->( MsSeek( xFilial("C0A") + (cAliasC1L)->C1L_CODNCM ) )
		cCodNcm := C0A->C0A_CODIGO
		cExNcm  := C0A->C0A_EXNCM
	EndIf

	cCodGen  := ""
	If C3Z->( MsSeek( xFilial("C3Z") + (cAliasC1L)->C1L_CODGEN ) )
		cCodGen := C3Z->C3Z_CODIGO
	EndIf

	cCodSer  := ""
	If C0B->( MsSeek( xFilial("C0B") + (cAliasC1L)->C1L_CODSER ) )
		cCodSer := C0B->C0B_CODIGO
	EndIf

	cCodUn  	:= ""
	cIdUN   	:= ""
	aAreaC1J	:= C1J->(getArea())
	C1J->(DbSetOrder(3))
	If C1J->( MsSeek( xFilial("C1J") + (cAliasC1L)->C1L_UM  ) )
		cCodUn := C1J->C1J_CODIGO
		cIdUN  := 	C1J->C1J_ID
	EndIf
	RestArea( aAreaC1J )

	cCodAnp := ""
	If C0G->( MsSeek( xFilial("C0G") + (cAliasC1L)->C1L_CODANP ) )
		cCodAnp := C0G->C0G_CODIGO
	EndIf

	/*----------------------------------------------------------------
	Busca código CEST
	----------------------------------------------------------------*/
	cCest := ''

	If TAFAlsInDic('T71')

		If !Empty((cAliasC1L)->C1L_IDCEST)

			T71->(DbSetOrder(2))
			T71->(DbGoTop())

			If T71->(MsSeek( xFilial('T71') + (cAliasC1L)->C1L_IDCEST) )
				cCest	:= T71->T71_CODIGO
			EndIf
		EndIf
	EndIf

	// -----------------------------------------------------------------------
	// aDadosPart - Array contendo informaçoes do participante.
	// Carga inicial com as informacoes corrente do cadastro de participantes
	//					[1] - Dado/informacao											[2] - token/nome do campo
	aDadosProd := {	{(cAliasC1L)->C1L_CODIGO											,"CODIGO" 		},;	//01 - COD_ITEM
						{(cAliasC1L)->C1L_DESCRI											,"DESCRI"		},;	//02 - DESCR_ITEM
						{(cAliasC1L)->C1L_CODBAR 										,"CODBAR"		},;	//03 - COD_BARRA
						{"" 																,""				},;	//04 - COD_ANT_ITEM
						{Right(Alltrim( cCodUn ), 6)									,"UM"			},;	//05 - UNID_INV
						{cTpItem 															,"TIPITE"		},;	//06 - TIPO_ITEM
						{cCodNcm															,"CODNCM"		},;	//07 - COD_NCM
						{cExNcm															,""				},;	//08 - EXP_IPI
						{cCodGen 															,"CODGEN"		},;	//09 - COD_GEN
						{cCodSer															,"CODSER"		},;	//10 - COD_LST
						{Val2Str( (cAliasC1L)->C1L_ALQICM, 6, 2 )						,"C1L_ALQICM"	},;	//11 - ALIQ_ICMS	
						{cCest																,"CEST"		}}	//12 - CEST 		


	// ---------------------------------------------------------
	// Verifica se deve buscar alteracoes de historico
	If lInfHist
		TAFSpdHist(@aDadosProd,cAliasTbH,cChave,"C1M_FILIAL+C1M_ID",aCmpTbHist,aTbCmps,cPerDe,cPerAte)
	EndIf


	cStrTxt += cDelimit
	cStrTxt += "0200" + cDelimit   				  	 				//01 - REG
	cStrTxt += Alltrim( aDadosProd[01,01] )	    + cDelimit 			//02 - COD_ITEM
	cStrTxt += Alltrim( aDadosProd[02,01] ) 	+ cDelimit   		//03 - DESCR_ITEM
	cStrTxt += Alltrim( aDadosProd[03,01] ) 	+ cDelimit   		//04 - COD_BARRA
	cStrTxt += cDelimit							                  	//05 - COD_ANT_ITEM
	cStrTxt += xGerBlc0( "0190", Alltrim( aDadosProd[05,01] ), cFilSel, aWizard, cTabSpd ) 	+ cDelimit   	   	//06 - UNID_INV
	cStrTxt += Alltrim( aDadosProd[06,01] ) 	+ cDelimit   		//07 - TIPO_ITEM
	cStrTxt += Alltrim( aDadosProd[07,01] ) 	+ cDelimit   		//08 - COD_NCM
	cStrTxt += Alltrim( aDadosProd[08,01]  ) 	+ cDelimit   		//09 - EXP_IPI
	cStrTxt += Alltrim( aDadosProd[09,01] ) 	+ cDelimit   		//10 - COD_GEN

	cCod_LST := Alltrim( aDadosProd[10,01])

	If !Empty(cCod_LST)
		cCod_LST := SubStr(cCod_LST,1,2) + "." + SubStr(cCod_LST,3,2)
	EndIf

	cStrTxt += cCod_LST  	     + cDelimit   		    			//11 - COD_LST
	cStrTxt += aDadosProd[11,01] + cDelimit   					    //12 - ALIQ_ICMS
	cStrTxt += aDadosProd[12,01] + cDelimit   					    //13 - CEST	
	cStrTxt	+=	CRLF

	If 	!Empty( cCodAnp )

		cStrTxt02 += cDelimit
		cStrTxt02 += "0206" + cDelimit   			  //01 - REG
		cStrTxt02 += Alltrim( cCodAnp ) + cDelimit    //02 - COD_COMB
		cStrTxt02 +=	CRLF

	EndIf


	/*----------------------------------------------------------
			Geração do Registro 0210 - Só é gerado se
		TIPO_ITEM do Registro 0200 for igual a 03 ou 04
	----------------------------------------------------------*/
	If(aWizard[7][2] == "0 - Sim")

	If TAFAlsInDic( "T25" ) .And. TAFAlsInDic( "LEZ" ) .And. Alltrim( aDadosProd[06,01] ) $ '03|04' .And. (Stod(cDataDe) >= CTOD("01/12/2016") .OR. Stod(cDataAte) >= CTOD("01/12/2016"))

		//Query executada para pegar o ID da tabela de produto conforme a data
		cQuery += " SELECT LEZ_FILIAL, LEZ_ID "
		cQuery += " FROM " + RetSqlName('LEZ') +" LEZ "
		cQuery += " WHERE LEZ_CODPRO = '" + (cAliasC1L)->C1L_ID + "' "
		cQuery += " AND LEZ_DTINI >= '" + cDataDe + "' "
		If !Empty(cPerAte)
			cQuery += " AND LEZ_DTFIN <= '"   + cDataAte + "' "
		EndIf

		cQuery += " AND LEZ.D_E_L_E_T_ = ' ' "

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQuery, .F., .T. )

		If !Empty((cAliasQuery)->LEZ_ID)

			DbselectArea("T25")
			("T25")->( DbSetOrder( 1 ) )
			If ("T25")->( DbSeek ( xFilial("T25")+(cAliasQuery)->LEZ_ID ) )

				//Laço para geração dos registros filhos

				While T25->(!Eof()) .And. (Alltrim(xFilial("T25")+T25->T25_ID) == Alltrim((cAliasQuery)->LEZ_FILIAL+(cAliasQuery)->LEZ_ID))

					cCdItem := POSICIONE("C1L",3, xFilial("C1L")+T25->T25_IDINSU ,"C1L_CODIGO")
					cStrTxt04 += cDelimit
					cStrTxt04 += "0210"                             + cDelimit
					cStrTxt04 += AllTrim(cCdItem )                  + cDelimit
					cStrTxt04 += Val2Str(T25->T25_QTDITE, 16, 6 ) 	+ cDelimit
					cStrTxt04 += Val2Str(T25->T25_PERDA, 8, 4 ) 	+ cDelimit
					cStrTxt04 += CRLF

					T25->( dbSkip() )
				EndDo
				EndIf
			EndIf
		EndIf
	EndIf

	//A UM do Item da Nota tem que ser diferente da UM cadastrada no produto para a geração do registro 0220
	If !Empty(cUnNF) .AND. Alltrim(cUnNF) <> AllTrim(cCodUN) .And. C1K->( MsSeek( xFilial("C1K") + cIdUN ) )
	   If C6X->( MsSeek( xFilial("C6X") + C1K->C1K_ID ) )
	   		While C6X->(!Eof()) .And. C6X->( C6X_FILIAL + C6X_ID ) == xFilial("C6X") + C1K->C1K_ID

	   			cFatConv:= Posicione("C1J",3,xFilial("C1J")+C6X->C6X_UNCONV,"C1J_CODIGO")

				cStrTxt03 += cDelimit
				cStrTxt03 += "0220" + cDelimit                                  //01 - REG
				cStrTxt03 += Alltrim( cFatConv ) + cDelimit   					 //02 - UNID_CONV
				xGerBlc0( "0190", Alltrim( cFatConv ), cFilSel, aWizard, cTabSpd )
				cStrTxt03 += Val2Str( C6X->C6X_FATCON, 16, 2 ) +  cDelimit      //03 - FAT_CONV
				cStrTxt03 += CRLF
		   		C6X->(DbSkip())
	   		EndDo
	   EndIf
	EndIf

	lFirst0205 := .T.

	C1M->(DbSetOrder(1))
	C2Q->(DbSetOrder(3))
	If C1M->( MsSeek( xFilial("C1M") + (cAliasC1L)->C1L_ID ) )

		While C1M->( !Eof() ) .And. C1M->( C1M_FILIAL + C1M_ID ) == xFilial("C1M") + (cAliasC1L)->C1L_ID;
				  .And. (C1M->( C1M_DTALT ) >= aWizard[1][1] .And. C1M->( C1M_DTALT ) < aWizard[1][2])

			//Tratamento para que as Datas de Utilizacao das alteracoes sejam gravadas,
			//a Query retorna por ordem de Data de Alteracao, assim sempre se assume para o
			//primeiro registro a Data de Inclusao como Data Inicial do registro
	       If lFirst0205
		        cDataIniA  := Right( DToS( (cAliasC1L)->C1L_DTINCL ), 2 ) + SubStr( DToS( (cAliasC1L)->C1L_DTINCL ), 5, 2 ) + Left( DToS( (cAliasC1L)->C1L_DTINCL ), 4 )
		        cDataFimA  := Right( DToS( C1M->C1M_DTALT ), 2 ) + SubStr( DToS( C1M->C1M_DTALT ), 5, 2 ) + Left( DToS( C1M->C1M_DTALT ), 4 )
		        cDataAnt   := cDataFimA
		        lFirst0205 := .F.
	       Else
		        cDataIniA := cDataAnt
		        cDataFimA := Right( DToS( C1M->C1M_DTALT ), 2 ) + SubStr( DToS( C1M->C1M_DTALT ), 5, 2 ) + Left( DToS( C1M->C1M_DTALT ), 4 )
		        cDataAnt  := cDataFimA
	       EndIf

			If C2Q->( MsSeek( xFilial("C2Q") + C1M->C1M_NRCAMP ) )

				//Alteracao do Codigo
		    	If C2Q->C2Q_NUMCPO == "01"

					cStrTxt += cDelimit
					cStrTxt += "0205" + cDelimit      				    		  //01 - REG
					cStrTxt += "" + cDelimit  								//02 - DESCR_ANT_ITEM
					cStrTxt += cDataIniA + cDelimit          					 //03 - DT_INI
					cStrTxt += cDataFimA + cDelimit        						//04 - DT_FIM
					cStrTxt += Alltrim( C1M->C1M_CTDANT ) + cDelimit   //05 - COD_ANT_ITEM
					cStrTxt	+=	CRLF

				//Alteracao da Descricao
				ElseIf C2Q->C2Q_NUMCPO == "02"

					cStrTxt += cDelimit
					cStrTxt += "0205" + cDelimit    				   //01 - REG
					cStrTxt += Alltrim( C1M->C1M_CTDANT ) + cDelimit   //02 - DESCR_ANT_ITEM
					cStrTxt += cDataIniA + cDelimit         		   //03 - DT_INI
					cStrTxt += cDataFimA + cDelimit       		  	   //04 - DT_FIM
					cStrTxt += "" + cDelimit    					   //05 - COD_ANT_ITEM
					cStrTxt += CRLF

				EndIf
			EndIf
			C1M->( DbSkip() )
		EndDo
	EndIf

	If !Empty( cStrTxt )
		cStrTxt	+= ( cStrTxt02 + cStrTxt03 + cStrTxt04	)

		cCodItem := "0200" + cCodItem
		WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cCodItem )

		cStrTxt02 := ""
		cStrTxt03 := ""
		cStrTxt04 := ""
	EndIf
EndIf

RestArea( aAreaC1L )


Return ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} R0300R0305

Realiza a Emissao do Cadastro de Bens ou Componentes do ativo Imobilizado / Informacao Sobre a Utilizacao
Do Bem

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro
			aCtaContab -> Array que sera populado com as contas contabeis dos Bens que possuem componentes no periodo
			aCentroCus -> Array que sera populado com os centro de custos dos Bens que possuem componentes no periodo

@Return ( { nContReg } )

@author Rodrigo Aguilar
@since  08/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function R0300R0305( cFilSel, aWizard, cCodBem, aInfoGrv, cUnNF, cTabSpd )

Local cCodPrc    := ""
Local cStrTxt    := ""
Local cContaCtb  := ""
Local cCusto     := ""
Local cDelimit   := "|"
Local cC2LCodPRN := ""
Local lGerBemPai := .F.

Local aAreaBem  := {}
Local aAreaC2L  := {}
Local aAreaC2La  := {}
Local aAreaC2Lb  := {}
Local aAreaC1O  := {}
Local aAreaC1P  := {}

Local cC2LCODCUS := ""
Local cC2LCODCTA := ""
Local cAliasC2L := "C2L"



aAreaC2La := C2L->(getArea())
C2L->(DbSetOrder(1))

If C2L->( MsSeek( xFilial("C2L") + cCodBem ) )
		lGerBemPai := .F.

		//A tabela C2L possui um campo que faz referencia a propria tabela, indicando
		//o Bem Principal a que deve-se amarrar o Bem/Componente cadastrado, assim a
		//query retorna o ID e nesse momento realizo a Busca do codigo do Bem para geracao
		//do registro.

       cC2LCodPRN := C2L->C2L_CODPRN
		aAreaC2Lb := C2L->(getArea())
		C2L->(DbSetOrder(3))
		If C2L->( MsSeek( xFilial("C2L") + cC2LCodPRN ) )
			cCodPrc := C2L->C2L_CODBEM
			lGerBemPai := .T.
		Else
			cCodPrc := ""
		EndIf

		//Caso seja um componente eu preciso realizar a gravacao do Bem Principal
		If lGerBemPai
			xGerBlc0( "0300", Alltrim(  cCodPrc ), cFilSel, aWizard, cTabSpd)
		EndIf

		//Volto o registro para o Seek Inicial
		RestArea( aAreaC2Lb )

		//Gero os dados do Bem/componente
		cStrTxt := cDelimit
		cStrTxt += "0300" + cDelimit                        					//01 - REG
		cStrTxt += Alltrim( (cAliasC2L)->C2L_CODBEM ) + cDelimit  			//02 - COD_IND_BEM
		cStrTxt += Alltrim( (cAliasC2L)->C2L_IDENTM ) + cDelimit      		//03 - IDENT_MERC
		cStrTxt += Alltrim( (cAliasC2L)->C2L_DESCRI ) + cDelimit     		//04 - DESCR_ITEM
		cStrTxt += Alltrim( cCodPrc ) + cDelimit                     		//05 - COD_PRNC


		cC2LCODCTA := (cAliasC2L)->C2L_CODCTA
		aAreaC1O := C1O->(getArea())
		C1O->(DbSetOrder(3))
		If C1O->( MsSeek( xFilial("C1O") + cC2LCODCTA ) )
			xGerBlc0( "0500",  Alltrim( C1O->C1O_CODIGO ), cFilSel, aWizard, cTabSpd)
			cStrTxt += Alltrim( C1O->C1O_CODIGO ) + cDelimit  							//06 - COD_CTA
		Else
			cStrTxt += "" + cDelimit 					 							//06 - COD_CTA
		EndIf
		RestArea( aAreaC1O )

		cStrTxt += Alltrim( Str( (cAliasC2L)->C2L_NRPARC ) ) + cDelimit    //07 - NR_PARC
		cStrTxt	+= CRLF

		//Apenas gero 0305 para Bens
		If Alltrim( (cAliasC2L)->C2L_IDENTM ) == "1"
			cStrTxt += cDelimit
			cStrTxt += "0305" + cDelimit               			  				  //01 - REG

			cC2LCODCUS := (cAliasC2L)->C2L_CODCUS
			aAreaC1P := C1P->(getArea())
			C1P->(DbSetOrder(3))
			If C1P->( MsSeek( xFilial("C1P") + cC2LCODCUS ) )
				xGerBlc0( "0600",  Alltrim( Left(C1P->C1P_CODCUS, 52) ), cFilSel, aWizard, cTabSpd)
				cStrTxt += Alltrim(  Left(C1P->C1P_CODCUS, 52)) + cDelimit  //02 - COD_CCUS
			Else
				cStrTxt += "" + cDelimit 										 //02 - COD_CCUS
			EndIf
			RestArea( aAreaC1P )

			cStrTxt += Alltrim( (cAliasC2L)->C2L_FUNC ) + cDelimit         	  //03 - FUNC
			cStrTxt += Alltrim( Str( (cAliasC2L)->C2L_VIDAUT ) ) + cDelimit     //04 - VIDA_UTIL
			cStrTxt += CRLF
		EndIf

		If !Empty( cStrTxt )
			cCodBem := "0300" + cCodBem
			WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cCodBem )
		EndIf
EndIf
RestArea( aAreaC2La )

Return ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0400

Realiza a Emissao da Tabela de Natureza da Operacao / Prestacao

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro
			lConv115  -> Indica se faz parte do convenio 115 do ICMS

@Return ( nTotReg )

@author Rodrigo Aguilar
@since  08/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function Reg0400Spd( cFilSel, aWizard, cNatOper, aInfoGrv )

Local cStrTxt   := ""
Local cDelimit  := "|"
Local cAliasC1N := "C1N"

C1N->( DbSetOrder( 1 ) )


If (cAliasC1N)->( MsSeek( xFilial("C1N") + cNatOper ) )

	cStrTxt += cDelimit
    cStrTxt += "0400" + cDelimit     	 		    			   							//01 - REG
	cStrTxt += Alltrim( (cAliasC1N)->C1N_CODNAT ) + cDelimit    										//02 - COD_NAT
	cStrTxt += Alltrim( StrTran( (cAliasC1N)->C1N_DESNAT, CRLF, "" ) ) + cDelimit   //03 - DESCR_NAT
	cStrTxt	+= CRLF
EndIf


If !Empty( cStrTxt )
	cNatOper := "0400" + cNatOper
	WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cNatOper )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0450

Realiza a Emissao da tabela de Informacao Complementar do Documento Fiscal

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro

@Return ( nTotReg )

@author Rodrigo Aguilar
@since  08/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function Reg0450Spd( cFilSel, aWizard, cInfComp, aInfoGrv )

Local cStrTxt   := ""
Local cDelimit  := "|"

Local nTotReg   := 0

Local cAliasC3Q := "C3Q"

(cAliasC3Q)->( dbSetOrder( 1 ) )

If (cAliasC3Q)->( MsSeek( xFilial( "C3Q") + cInfComp ) )

	cStrTxt += cDelimit
	cStrTxt += "0450" + cDelimit	    	 	   					 			 			//01 - REG
	cStrTxt += Alltrim( (cAliasC3Q)->C3Q_CODINF ) + cDelimit 	     					//02 - COD_INF
	cStrTxt += Alltrim( StrTran( (cAliasC3Q)->C3Q_TXTCOM, CRLF, "" ) ) + cDelimit   //03 - TXT
	cStrTxt	+= CRLF

EndIf

If !Empty( cStrTxt )
	cInfComp := "0450" + cInfComp
	WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cInfComp )
EndIf

Return ( nTotReg )
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0460

Realiza a Emissao da Tabela de Observacao do Lancamento Fiscal

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro

@Return ( nTotReg )

@author Rodrigo Aguilar
@since  08/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function Reg0460Spd( cFilSel, aWizard, cObserv, aInfoGrv )

Local cStrTxt   := ""
Local cDelimit  := "|"

Local cAliasC3R := "C3R"

C3R->( DbSetOrder( 1 ) )
If C3R->( MsSeek( xFilial("C3R") + cObserv ) )

	cStrTxt +=  cDelimit
	cStrTxt +=  "0460" + cDelimit                  				     			 	  //01 - REG
	cStrTxt +=	Alltrim( (cAliasC3R)->C3R_CODIGO ) + cDelimit       					  //02 - COD_OBS
	cStrTxt +=	Alltrim( StrTran( (cAliasC3R)->C3R_DESCRI, CRLF, "" ) ) + cDelimit  //03 - TXT
	cStrTxt	+= CRLF
EndIf

If !Empty( cStrTxt )
	cObserv := "0460" + cObserv
	WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cObserv )
EndIf

Return ( Nil )
*/
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0500

Realiza a Emissao do Plano de Contas Contabeis

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro
			aCtaContab -> Array com as contas contabeis de excecao para serem geradas no registro 0500

@Return ( nTotReg )

@author Rodrigo Aguilar
@since 08/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Reg0500Spd( cFilSel, aWizard, cCtaCont, aInfoGrv )

Local cDtAlt    := ""
Local cStrTxt   := ""
Local cDelimit  := "|"
Local cTpConta  := ""
Local cCodNatCC := ""

Local nlI      := 0

Local cAliasC1O     := "C1O"

//Seto a Ordem por FILIAL+ID
C1O->( DbSetOrder(1) )
C2R->( DbSetOrder(3) )

If C1O->( MsSeek( xFilial("C1O") + cCtaCont ) )
	If (cAliasC1O)->C1O_DTALT <= aWizard[1][2]
		cDtAlt   := Right( dToS( (cAliasC1O)->C1O_DTALT ), 2 ) + SubStr( dToS( (cAliasC1O)->C1O_DTALT ), 5, 2 ) + Left( dToS( (cAliasC1O)->C1O_DTALT ), 4 )
		cTpConta := ""

	 	If (AllTrim((cAliasC1O)->C1O_INDCTA) == '0')
	  		cTpConta := 'S'
	    Else
	        cTpConta := 'A'
	    EndIf

	   	If C2R->( MsSeek( xFilial("C2R") +  (cAliasC1O)->C1O_CODNAT ) )
	   		cCodNatCC := C2R->C2R_CODIGO
	   	EndIf

		cStrTxt += cDelimit
		cStrTxt += "0500" + cDelimit                              			//01 - REG
		cStrTxt += Alltrim( cDtAlt ) + cDelimit  								//02 - DT_ALT
		cStrTxt += Alltrim( cCodNatCC ) + cDelimit  							//03 - COD_NAT_CC
		cStrTxt += cTpConta + cDelimit  			   							//04 - IND_CTA
		cStrTxt += Alltrim( (cAliasC1O)->C1O_NIVEL  ) + cDelimit  			//05 - NIVEL
		cStrTxt += Alltrim( (cAliasC1O)->C1O_CODIGO ) + cDelimit  			//06 - COD_CTA
		cStrTxt += Alltrim( (cAliasC1O)->C1O_DESCRI ) + cDelimit  			//07 - NOME_CTA
		cStrTxt += CRLF

		If !Empty( cStrTxt )
			cCtaCont := "0500" + cCtaCont
			WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cCtaCont )
		EndIf
	EndIf
EndIf

Return  ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0600

Realiza a Emissao do Centro de Custo

@Param		cFilSel   -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cStrTxt   -> String para gravacao do Registro
			aCentroCus -> Array com os centros de Custo de excecao para serem gerados

@Return ( nTotReg )

@author Rodrigo Aguilar
@since 08/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Reg0600Spd( cFilSel, aWizard, cCodCC, aInfoGrv )

Local cStrTxt  := ""
Local cDtAlt   := ""
Local cDelimit := "|"
Local cNotIn   := ""
Local nlI 		 := 0
Local nTotReg  := 0

Local cAliasC1P := "C1P"

C1P->( DbSetOrder(1) )

If (cAliasC1P)->( MsSeek( xFilial("C1P") + cCodCC ) )

	cDtAlt  := Right( dTos( (cAliasC1P)->C1P_DTALT ), 2 ) + SubStr( dToS( (cAliasC1P)->C1P_DTALT ), 5, 2 ) + Left( dToS( (cAliasC1P)->C1P_DTALT ), 4 )

	cStrTxt += cDelimit
	cStrTxt += "0600" + cDelimit                          				     	//01 - REG
	cStrTxt += Alltrim( cDtAlt ) + cDelimit										//02 - DT_ALT
	cStrTxt += Alltrim(  Left((cAliasC1P)->C1P_CODCUS, 52 )) + cDelimit      //03 - COD_CCUS
	cStrTxt += Alltrim( (cAliasC1P)->C1P_CCUS ) + cDelimit	    			   //04 - CCUS
	cStrTxt += CRLF

	If !Empty( cStrTxt )
		cCodCC := "0600" + cCodCC
		WrtStrTxt( , @cStrTxt, .T., aInfoGrv, cCodCC )
	EndIf

EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} A117QrySp0
Realiza a Query Principal para a impressao do Bloco 0 do Sped Fiscal

@Param cAliasQry  -> Alias da Query
        aWizard    -> Parametros do Sped
        cAlias     -> Define Qual sera a Query que devera ser realizada
        cFilSel    -> Filiais Selecionadas pelo Usuasrio para processamento
        lTotReg    -> Informa se Deseja a quantidade de registros
        lConv115   -> Indica se faz parte do convenio 115 do ICMS
        cNotIn     -> Indica as condicoes do Not In das querys

@Return ( Nil )

@author Rodrigo Aguilar
@since  02/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A117QrySp0( cAliasQry, aWizard, cAlias )

Local   cSelect  := ""
Local   cWhere   := ""
Local   cJoin    := ""
Local 	 cOrderBy := ""

//Dados do Contribuinte Substituto
cSelect := " DISTINCT C09.C09_UF, C1F.C1F_IEST "

cJoin := RetSqlName("C1E") + " C1E "
cJoin += " JOIN " + RetSqlName("C1F") + " C1F ON ( C1F.C1F_FILIAL  = '" + xFilial("C1F") + "' AND C1F.C1F_ID = C1E.C1E_ID AND C1F.D_E_L_E_T_ = '' )
cJoin += " JOIN " + RetSqlName("C09") + " C09 ON ( C09.C09_FILIAL  = '" + xFilial("C09") + "' AND C09.C09_ID = C1F.C1F_UFST AND C09.D_E_L_E_T_ = '')

cWhere := " C1E.C1E_FILTAF = '" + cFilAnt + "' AND C1E.D_E_L_E_T_ = '' AND ( C1F.C1F_VALIDA = '' OR C1F.C1F_VALIDA > '" + DTos( dDataBase ) + "')  "

cOrderBy := " C09_UF "

//Execucao da Query
cSelect  := "%" + cSelect  + "%"
cWhere   := "%" + cWhere   + "%"
cJoin    := "%" + cJoin    + "%"
cOrderBy := "%" + cOrderBy + "%"

BeginSql Alias cAliasQry
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cJoin%
	WHERE
		%EXP:cWhere%
	ORDER BY
		%Exp:cOrderBy%
EndSql

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )


//====================================================================================================================================================================
// 																		SPED CONTRIBUICOES
//====================================================================================================================================================================

//-------------------------------------------------------------------
/*/{Protheus.doc} Bloco0PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function Bloco0PC( aWizard, aFilSel, nHdlTxt, lGerBlocI )

Default lGerBlocI := .F.

//Abertura do Arquivo Digital e
//Identificação da Pessoa Jurídica
Reg0000PC( aWizard, aFilSel, nHdlTxt )

//SCP
If Substr(aWizard[2][3],1,2)  $ "03|04"
	Reg0035( aWizard, aFilSel, nHdlTxt )
EndIf

//Dados do Contabilista
Reg0100PC( aWizard, aFilSel, nHdlTxt )

//Regimes de Apuração da Contribuição
//Social e de Apropriação de Crédito
Reg0110PC( aWizard, aFilSel, nHdlTxt )

//Identificação de Períodos Dispensados
//da Escrituração Digital
Reg0120PC( aWizard, aFilSel, nHdlTxt )

//Tabela de Cadastro de
//Estabelecimento
R140R145PC( aWizard, aFilSel, nHdlTxt, lGerBlocI )

//Caso tenha sigo gerado o Bloco 0 nao devem ser processados os registros abaixo
//pois nao existiram movimentos dos blocos A,C,D e F para geracao
If !lGerBlocI
	//Plano de Contas Contábeis – Contas
	//Informadas
	Reg0500PC( aWizard, aFilSel, nHdlTxt )

	//Centro de Custos
	Reg0600PC( aWizard, aFilSel, nHdlTxt )
EndIf

Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0000PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0000PC( aWizard, aFilSel,nHdlTxt )

Local cString	:= ""
Local cDelimit  := "|"
Local dDataIni	:= aWizard[01][01]
Local dDataFim	:= aWizard[01][02]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela C09 para pegar a descrição da UF por extenso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
XFUNUFID()

cString += cDelimit
cString += "0000" + cDelimit										//01 - REG
cString += AllTrim(aWizard[1][3]) + cDelimit						//02 - COD_VER
cString += AllTrim(SubStr (aWizard[2][1], 1, 1)) + cDelimit		//03 - TIPO_ESCRIT
cString += AllTrim(SubStr (aWizard[2][2], 1, 1)) + cDelimit		//04 - IND_SIT_ESP
cString += AllTrim(aWizard[2][5]) + cDelimit					   	//05 - NUM_REC_ANTERIOR
cString += AllTrim(Dt2Caract(dDataIni)) + cDelimit						//06 - DT_INI
cString += AllTrim(Dt2Caract(dDataFim)) + cDelimit						//07 - DT_FIM
cString += AllTrim(SM0->M0_NOMECOM) + cDelimit	                    //08 - NOME
cString += AllTrim(TAFConType(VldIE(Iif (RetPessoa(SM0->M0_CGC) == "J", SM0->M0_CGC, "")))) + cDelimit	//09 - CNPJ
cString += AllTrim(SM0->M0_ESTENT) + cDelimit						//10 - UF
cString += AllTrim(Iif (Upper(SM0->M0_ESTENT) == "EX","",Iif(Len(Alltrim(SM0->M0_CODMUN))<=5,C09->C09_CODIGO,"")+SM0->M0_CODMUN)) + cDelimit
cString += AllTrim(TAFConType(SM0->M0_INS_SUF)) + cDelimit			//12 - SUFRAMA
cString += AllTrim(SubStr (aWizard[2][3], 1, 2)) + cDelimit		//13 - IND_NAT_PJ
cString += AllTrim(SubStr (aWizard[2][4], 1, 1)) + cDelimit		//14 - IND_ATIV
cString += CRLF

TaFContBlc("0000",aTotReg0)

WrtStrTxt( nHdlTxt , @cString )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abertura do bloco 0³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString += cDelimit
cString += "0001" + cDelimit									//01 - REG
cString += "0" + cDelimit										//02 - IND_MOV
cString += CRLF

TaFContBlc("0001",aTotReg0)

WrtStrTxt( nHdlTxt , @cString )

Return (aTotReg0)


//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0035

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0035( aWizard, aFilSel, nHdlTxt )

Local 	nFil		:= 0
Local 	cString	:= ""
Local 	cDelimit  	:= "|"

DbSelectArea("C1E")
DbSelectArea("CUW")

C1E->(DbSetOrder(3))
CUW->(DbSetOrder(1))

For nFil := 1 To Len(aFilSel)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena Filial a ser processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := aFilSel[nFil][1]

	If C1E->(MsSeek( xFilial("C1E") + cFilAnt ) )

		If CUW->(MsSeek( xFilial("CUW") + C1E->C1E_ID ))

			While !("CUW")->(eof()) .AND. C1E->C1E_ID == CUW->CUW_ID

				cString += cDelimit
				cString += "0035" + cDelimit
				cString += Alltrim(Posicione( 'SM0', 1, cEmpAnt + xFunID2Cd( AllTrim( CUW->CUW_CODSCP ), "C1E" ), "M0_CGC")) + cDelimit
				cString += Alltrim(Posicione( 'C1E', 2, xFilial("C1E") + AllTrim( CUW->CUW_CODSCP ), "C1E_NOME")) + cDelimit
				cString += Alltrim(CUW->CUW_INFCOM) + cDelimit
				cString += CRLF

				TaFContBlc("0035",aTotReg0)
				WrtStrTxt( nHdlTxt , @cString )

				("CUW")->(dbSkip())
		    EndDo
		EndIf
	EndIf

	("CUW")->(dbCloseArea())

Next nFil
Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0100PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0100PC( aWizard, aFilSel, nHdlTxt )

Local cIdCont 	:= aWizard[3][1]
Local cString	:= ""
Local cDelimit  := "|"
Local cCodMun	:= ""

If !Empty(cIdCont)
	dbSelectArea("C2J")
	C2J->(dBSetOrder(5))
	If C2J->(MsSeek(xFilial()+cIdCont, .T.))

		cString += cDelimit
		cString += "0100" + cDelimit
		cString += AllTrim(C2J->C2J_NOME) + cDelimit
		cString += AllTrim(C2J->C2J_CPF) + cDelimit
		cString += AllTrim(C2J->C2J_CRC) + cDelimit
		cString += AllTrim(C2J->C2J_CNPJ) + cDelimit
		cString += AllTrim(C2J->C2J_CEP) + cDelimit
		cString += AllTrim(C2J->C2J_END) + cDelimit
		cString += AllTrim(C2J->C2J_NUM) + cDelimit
		cString += AllTrim(C2J->C2J_COMPL) + cDelimit
		cString += AllTrim(C2J->C2J_BAIRRO) + cDelimit
		cString += Alltrim(C2J->C2J_DDD    ) + Alltrim(C2J->C2J_FONE   ) + cDelimit	  //11 - FONE
		cString += Alltrim(C2J->C2J_DDDFAX ) + Alltrim(C2J->C2J_FAX    ) + cDelimit	  //12 - FAX
		cString += AllTrim(C2J->C2J_EMAIL) + cDelimit
		//cString += Alltrim(C2J->C2J_CODMUN) + cDelimit

		dbSelectArea("C09")
		C09->(dBSetOrder(3))
		If C09->(MsSeek(xFilial()+C2J->C2J_UF, .T.))

			cCodMun := C09->C09_CODIGO

			dbSelectArea("C07")
			C07->(dBSetOrder(4))
			If C07->(MsSeek(xFilial()+C2J->C2J_UF+C2J->C2J_CODMUN, .T.))
				cString += AllTrim(cCodMun+C07->C07_CODIGO) + cDelimit
			Else
				cString += "" + cDelimit
			EndIf

		Else
			cString += "" + cDelimit
		EndIF

		cString += CRLF

		TaFContBlc("0100",aTotReg0)
		WrtStrTxt( nHdlTxt , @cString )

	EndIf
EndIf

Return (aTotReg0)
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0110PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0110PC( aWizard, aFilSel, nHdlTxt )

Local   lApropDir	:= ( SubStr( AllTrim( aWizard[4][5] ), 1, 1) == '1' )
Local 	lGer0111	:= .F.
Local 	cString		:= ""
Local 	cDelimit  	:= "|"

If (!Empty(aWizard[4][1]) .And. !Empty(aWizard[4][2]))

	cString += cDelimit
	cString += "0110" + cDelimit									   			//01 - REG
	cString += 	AllTrim(SubStr(aWizard[4][1],1,1)) + cDelimit					//02 - COD_INC_TRIB

	If AllTrim(SubStr(aWizard[4][1],1,1)) $ ( "1|3" )
		cString += 	AllTrim(If(lApropDir,"2", "1")) + cDelimit						//03 - IND_APRO_CRED
	Else
		cString += 	"" + cDelimit													//03 - IND_APRO_CRED
	EndIf
	cString += 	AllTrim(SubStr(aWizard[4][2],1,1)) + cDelimit					//04 - COD_TIPO_CONT

	If aWizard[1][1] >= CTOD("01/07/2012")
		If SubStr(aWizard[4][1],1,1) == "2"
			cString += 	AllTrim(SubStr(aWizard[4][3],1,1)) + cDelimit			//05 - IND_REG_CUM
		Else
			cString += 	"" + cDelimit											//05 - IND_REG_CUM
		EndIF
	EndIF

	cString += CRLF

	TaFContBlc("0110",aTotReg0)
	WrtStrTxt( nHdlTxt , @cString )

	lGer0111	:= .T.

EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela de Receita Bruta Mensal para³
//³Fins de Rateio de Créditos Comuns  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGer0111 .And. lApropDir
	Reg0111PC( aWizard, aFilSel, nHdlTxt )
EndIf

Return (aTotReg0)
//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0111PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0111PC( aWizard, aFilSel, nHdlTxt )

Local   cAlias0111	:= GetNextAlias()
Local 	cString		:= ""
Local 	cDelimit  	:= "|"

T118Qry(cAlias0111,0,aWizard,"C6O")

cString += cDelimit
cString += "0111" + cDelimit
If !(cAlias0111)->(EOF())   //mauro
	cString	+= Val2Str(  (cAlias0111)->C6O_NCTRMI, 16, 2 ) + cDelimit
	cString	+= Val2Str(  (cAlias0111)->C6O_NCNTMI, 16, 2 ) + cDelimit
	cString	+= Val2Str(  (cAlias0111)->C6O_NCME, 16, 2 ) + cDelimit
	cString	+= Val2Str(  (cAlias0111)->C6O_CUMUL, 16, 2 ) + cDelimit
	cString	+= Val2Str(  (cAlias0111)->C6O_TOTAL, 16, 2 ) + cDelimit
Else
	cString	+= "0" + cDelimit + "0" + cDelimit + "0" + cDelimit + "0" + cDelimit + "0" + cDelimit
Endif
cString += CRLF

TaFContBlc("0111",aTotReg0)
WrtStrTxt( nHdlTxt , @cString )

(cAlias0111)->(dbCloseArea())

Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0120PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0120PC( aWizard, aFilSel, nHdlTxt )

Local  	cAlias0120	:= GetNextAlias()
Local 	nFil		:= 0
Local 	cString		:= ""
Local 	cDelimit  	:= "|"

For nFil := 1 To Len(aFilSel)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena Filial a ser processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := aFilSel[nFil][1]

	T118Qry(cAlias0120,0,aWizard,"C1Z")

	While !(cAlias0120)->(eof())

		cString += cDelimit
		cString += "0120" + cDelimit
		cString += AllTrim((cAlias0120)->C1Z_MESDIS) + cDelimit
		cString += AllTrim((cAlias0120)->C1Z_INFCOM) + cDelimit
		cString += CRLF

		TaFContBlc("0120",aTotReg0)
		WrtStrTxt( nHdlTxt , @cString )

		(cAlias0120)->(dbSkip())
    EndDo

	(cAlias0120)->(dbCloseArea())

Next nFil
Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0190PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0190PC( aWizard, aFilSel, nHdlTxt )

Local cAliasC1J := GetNextAlias()
Local cString	:= ""
Local cDelimit 	:= "|"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para retornar os Participantes existentes no Movimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
T118Qry( cAliasC1J, 0, aWizard, "C1J" )

While (cAliasC1J)->(!Eof())

	cString += cDelimit
	cString += "0190" + cDelimit		                          //REG
	cString += Alltrim( Right( Alltrim( (cAliasC1J)->( C1J_CODIGO) ), 6 )) + cDelimit      //UNID
	cString += AllTrim( StrTran( (cAliasC1J)->C1J_DESCRI, CRLF, "" ) ) + cDelimit      //DESCRICAO
	cString += CRLF

	TaFContBlc("0190",aTotReg0)
	WrtStrTxt( nHdlTxt , @cString )

	(cAliasC1J)->( DbSkip() )

EndDo

(cAliasC1J)->( DbCloseArea() )


Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} R0200PC

Realiza a Emissao da Tabela de Identificacao do Item  / Alteracao do Item

@Param		aFilSel    -> Filiais Selecionadas para Emissao
			aWizard   -> Parametros de Geracao do Sped Fiscal
			cString   -> String para gravacao do Registro
			nHdlTxt   -> Handle de Gravacao

@Return (aTotReg0)

@author Rodrigo Aguilar
@since  04/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function R0200PC( aWizard, aFilSel, nHdlTxt )

Local cDelimit  := "|"
Local cString	:= ""
Local cString02 := ""
Local cString03	:= ""

Local cCodItem  := ""
Local cDataIniA := ""
Local cDataFimA := ""
Local cDataAnt  := ""

Local lFirst0205:= .T.

Local cAliasC1L := GetNextAlias()

T118Qry( cAliasC1L, 0, aWizard, "C1L" )

While (cAliasC1L)->(!Eof())

	cCodItem := (cAliasC1L)->C1L_CODIGO

	cString += cDelimit
	cString += "0200" + cDelimit   				  	 			//01 - REG
	cString += Alltrim( (cAliasC1L)->C1L_CODIGO ) + cDelimit   //02 - COD_ITEM
	cString += Alltrim( (cAliasC1L)->C1L_DESCRI ) + cDelimit   //03 - DESCR_ITEM
	cString += Alltrim( (cAliasC1L)->C1L_CODBAR ) + cDelimit   //04 - COD_BARRA
	cString += "" + cDelimit                    	            //05 - COD_ANT_ITEM
	cString += Alltrim(Right(Alltrim( (cAliasC1L)->(C1J_CODIGO) ), 6)) + cDelimit   //06 - UNID_INV
	cString += Alltrim( (cAliasC1L)->C2M_CODIGO ) + cDelimit   //07 - TIPO_ITEM
	cString += Alltrim( (cAliasC1L)->C0A_CODIGO ) + cDelimit   //08 - COD_NCM
	cString += Alltrim( (cAliasC1L)->C0A_EXNCM  ) + cDelimit   //09 - EXP_IPI
	cString += Alltrim( (cAliasC1L)->C3Z_CODIGO ) + cDelimit   //10 - COD_GEN

	cCod_LST := Alltrim( (cAliasC1L)->C0B_CODIGO )

	//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)
	If TamSX3('C0B_CODIGO')[1] == 5
		//FORMATAÇÃO DO CAMPO PARA XX.XX
		IF !Empty(cCod_LST) .and. aWizard[1][1] >= Ctod("01/05/2015") //REGRA VALIDA APARTIR DE 01/05/2015
			cCod_LST := PadL( cCod_LST, 4, " " )
			cCod_LST := AllTrim( SubStr( cCod_LST, 1, 2 ) + "." + SubStr( cCod_LST, 3, 2 ) )
		EndIf
	EndIf

	cString += cCod_LST  + cDelimit   //11 - COD_LST
	cString	+= Val2Str(  (cAliasC1L)->C1L_ALQICM, 6, 2 ) + cDelimit 	//12 - ALIQ_ICMS
	cString	+=	CRLF

	TaFContBlc("0200",aTotReg0)

   	If 	!Empty( (cAliasC1L)->C0G_CODIGO )

		cString02 += cDelimit
		cString02 += "0206" + cDelimit   						       //01 - REG
		cString02 += Alltrim( (cAliasC1L)->C0G_CODIGO ) + cDelimit  //02 - COD_COMB
		cString02 += CRLF

		TaFContBlc("0206",aTotReg0)

	EndIf

   	If 	!Empty( (cAliasC1L)->C3V_CODIGO )

		cString03 += cDelimit
		cString03 += "0208" + cDelimit
		cString03 += AllTrim((cAliasC1L)->C3V_CODIGO ) + cDelimit
		cString03 += AllTrim((cAliasC1L)->C3X_CODGRU ) + cDelimit
		cString03 += AllTrim((cAliasC1L)->C3X_DESCRI ) + cDelimit
		cString03 += CRLF

		TaFContBlc("0208",aTotReg0)

	EndIf

	lFirst0205 := .T.

	While (cAliasC1L)->( !Eof() ) .And. cCodItem == (cAliasC1L)->C1L_CODIGO

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o campo que foi alterado se refere ao codigo do Participante ou a     ³
		//³sua Descricao, caso contrario o campo sera Vazio e assim nao deve ser considerado ³
		//³na geracao do registro 0205                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( (cAliasC1L)->C2Q_NUMCPO )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para que as Datas de Utilizacao das alteracoes sejam gravadas,     ³
			//³a Query retorna por ordem de Data de Alteracao, assim sempre se assume para o ³
			//³primeiro registro a Data de Inclusao como Data Inicial do registro            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If lFirst0205
		        cDataIniA  := Right( (cAliasC1L)->C1L_DTINCL, 2 ) + SubStr( (cAliasC1L)->C1L_DTINCL, 5, 2 ) + Left( (cAliasC1L)->C1L_DTINCL, 4 )
		        cDataFimA  := Right( (cAliasC1L)->C1M_DTALT, 2 ) + SubStr( (cAliasC1L)->C1M_DTALT, 5, 2 ) + Left( (cAliasC1L)->C1M_DTALT, 4 )
		        cDataAnt   := cDataFimA
		        lFirst0205 := .F.
	        Else
		        cDataIniA := cDataAnt
		        cDataFimA := Right( (cAliasC1L)->C1M_DTALT, 2 ) + SubStr( (cAliasC1L)->C1M_DTALT, 5, 2 ) + Left( (cAliasC1L)->C1M_DTALT, 4 )
		        cDataAnt  := cDataFimA
	        EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alteracao do Codigo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	If (cAliasC1L)->C2Q_NUMCPO == "01"

				cString += cDelimit
				cString += "0205" + cDelimit      				    		//01 - REG
				cString += Alltrim( (cAliasC1L)->C1L_DESCRI ) + cDelimit   //02 - DESCR_ANT_ITEM
				cString += cDataIniA + cDelimit          					//03 - DT_INI
				cString += cDataFimA + cDelimit        						//04 - DT_FIM
				cString += Alltrim( (cAliasC1L)->C1M_CTDANT ) + cDelimit   //05 - COD_ANT_ITEM
				cString	+=	CRLF

				TaFContBlc("0205",aTotReg0)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alteracao da Descricao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf (cAliasC1L)->C2Q_NUMCPO == "02"

				cString += cDelimit
				cString += "0205" + cDelimit    				    			//01 - REG
				cString += Alltrim( (cAliasC1L)->C1M_CTDANT ) + cDelimit    	//02 - DESCR_ANT_ITEM
				cString += cDataIniA + cDelimit         						//03 - DT_INI
				cString += cDataFimA + cDelimit       		  					//04 - DT_FIM
				cString += Alltrim( (cAliasC1L)->C1L_CODIGO ) + cDelimit       //05 - COD_ANT_ITEM
				cString	+= CRLF

				TaFContBlc("0205",aTotReg0)

			EndIf
		EndIf
		(cAliasC1L)->( DbSkip() )
	EndDo

	If !Empty( cString )
		cString	+= cString02 + cString03
		WrtStrTxt( nHdlTxt , @cString )
		cString02 := ""
		cString03 := ""
	EndIf

EndDo
(cAliasC1L)->( DbCloseArea() )

Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} R140R145PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function R140R145PC( aWizard, aFilSel, nHdlTxt, lGerBlocI )

Local 	nFil		:= 0
Local 	cString		:= ""
Local 	cDelimit 	:= "|"

Default lGerBlocI := .F.

For nFil := 1 To Len(aFilSel)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena Filial a ser processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := aFilSel[nFil][1]

	If SM0->(MsSeek(cEmpAnt+cFilAnt))

		aAdd (aFilSel[nFil], SM0->M0_CGC)

		cString += cDelimit
		cString += "0140" + cDelimit
		cString += AllTrim(SM0->M0_CODFIL)  + cDelimit
		cString += AllTrim(SM0->M0_NOMECOM) + cDelimit
		cString += AllTrim(SM0->M0_CGC)     + cDelimit
		cString += AllTrim(SM0->M0_ESTCOB)  + cDelimit
		cString += AllTrim(SM0->M0_INSC)    + cDelimit
		cString += AllTrim(SM0->M0_CODMUN)  + cDelimit
		cString += AllTrim(SM0->M0_INSCM)   + cDelimit
		cString += AllTrim(SM0->M0_INS_SUF) + cDelimit
		cString += CRLF

		TaFContBlc("0140",aTotReg0)

		WrtStrTxt( nHdlTxt , @cString )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Regime de Apuração da Contribuição  ³
		//³Previdenciária sobre a Receita Bruta³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reg0145PC( aWizard, aFilSel, nHdlTxt )

		If !lGerBlocI
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tabela de Cadastro do Participante³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R150R175PC( aWizard, aFilSel, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0¿
			//³Identificação das Unidades de Medida³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ0Ù
			Reg0190PC( aWizard, aFilSel, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tabela de Identificação do Item³
			//³(Produtos e Serviços)          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R0200PC( aWizard, aFilSel, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tabela de Natureza da Operação/³
			//³Prestação                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reg0400PC( aWizard, aFilSel, nHdlTxt )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tabela de Informação Complementar³
			//³do Documento Fiscal              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reg0450PC( aWizard, aFilSel, nHdlTxt )
		EndIf
	EndIf

Next nFil
Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0145

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0145PC( aWizard, aFilSel, nHdlTxt )

Local 	cAlias0145 	:= GetNextAlias()
Local 	cInfCom	 	:= ""
Local 	cString		:= ""
Local 	cDelimit 	:= "|"

T118Qry(cAlias0145,0,aWizard,"C2K")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a busca do campo MEMO atraves do retorno do RECNO ³
//³da tabela C2K na query                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInfCom  := " "
If (cAlias0145)->C2KREC > 0
	DbSelectArea("C2K")
		C2K->(MsGoto((cAlias0145)->C2KREC))
		cInfCom  := C2K->C2K_INFCOM
	DbSelectArea(cAlias0145)
EndIf

If !(cAlias0145)->(eof())

	cString += cDelimit
	cString +=	"0145"+ cDelimit
	cString += AllTrim(	(cAlias0145)->C2K_CODIGO )+ cDelimit
	cString += Val2Str(	(cAlias0145)->C2K_RECTOT, 16, 2 )+ cDelimit
	cString += Val2Str(	(cAlias0145)->C2K_RECATI, 16, 2 )+ cDelimit
	cString += Val2Str(	(cAlias0145)->C2K_OUTREC, 16, 2 )+ cDelimit
	cString += AllTrim(	cInfCom )+ cDelimit
	cString += CRLF

	TaFContBlc("0145",aTotReg0)

	WrtStrTxt( nHdlTxt , @cString )

EndIf

(cAlias0145)->(DbCloseArea())

Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0400PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0400PC( aWizard, aFilSel, nHdlTxt )

Local 	cAlias0400  := GetNextAlias()
Local 	cString		:= ""
Local 	cDelimit 	:= "|"

T118Qry(cAlias0400,0,aWizard,"C1N")

While !(cAlias0400)->(eof())

	cString += cDelimit
	cString += "0400" + cDelimit
	cString += AllTrim((cAlias0400)->C1N_CODNAT) + cDelimit
	cString += AllTrim((cAlias0400)->C1N_DESNAT) + cDelimit
	cString += CRLF

	TaFContBlc("0400",aTotReg0)

	WrtStrTxt( nHdlTxt , @cString )

	(cAlias0400)->( DbSkip() )
EndDo

(cAlias0400)->(DbCloseArea())

Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0450

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0450PC( aWizard, aFilSel, nHdlTxt )

Local 	cAlias0450  := GetNextAlias()
Local 	cString		:= ""
Local 	cDelimit 	:= "|"

T118Qry(cAlias0450,0,aWizard,"C3Q")

While !(cAlias0450)->(eof())

	cString += cDelimit
	cString += "0450" + cDelimit
	cString += AllTrim((cAlias0450)->(C3Q_CODINF)) + cDelimit
	cString += AllTrim( StrTran( (cAlias0450)->C3Q_TXTCOM, CRLF, "" ) ) + cDelimit
	cString += CRLF

	TaFContBlc("0450",aTotReg0)
	WrtStrTxt( nHdlTxt , @cString )
	(cAlias0450)->(dbSkip())

EndDo

(cAlias0450)->(DbCloseArea())

Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} R150R175

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function R150R175PC( aWizard, aFilSel, nHdlTxt )

Local 	cCodPar   	:= ""
Local 	cDataAlt  	:= ""
Local 	cNumCamp  	:= ""
Local 	cAliasC1H 	:= GetNextAlias()
Local 	cString		:= ""
Local 	cDelimit 	:= "|"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para retornar os Participantes existentes no Movimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
T118Qry( cAliasC1H, 0, aWizard, "C1H" )

C08->(DbSetOrder(3))

While (cAliasC1H)->( !Eof() )

	cCodPar   := (cAliasC1H)->C1H_CODPAR

	cString += cDelimit
	cString += "0150" + cDelimit		                			//REG
	cString += AllTrim((cAliasC1H)->C1H_CODPAR)+ cDelimit    		//CODIGO PART
	cString += AllTrim((cAliasC1H)->C1H_NOME  )+ cDelimit 			//NOME PART

	If C08->(MsSeek( xFilial("C08") + (cAliasC1H)->C1H_CODPAI ) )
		cString += Alltrim( C08->C08_CODIGO ) + cDelimit 			//04 - PAIS
	Else
		cString += "" + cDelimit								 	//04 - PAIS
	EndIf

	cString += AllTrim((cAliasC1H)->C1H_CNPJ  )+ cDelimit		   	//CNPJ PART
	cString += AllTrim((cAliasC1H)->C1H_CPF   )+ cDelimit	        //CPF PART

	//Se IE for isento, usar em branco. Fonte: http://www1.receita.fazenda.gov.br/sped/faq/Perguntas_Frequentes_versao10_032013.pdf
	If AllTrim((cAliasC1H)->C1H_IE) == "ISENTO" .Or. AllTrim((cAliasC1H)->C1H_IE) == "ISENTA"
		cString += "" + cDelimit
	Else
		cString += AllTrim((cAliasC1H)->C1H_IE    )+ cDelimit    		//IE PART
	EndIf
	cString += AllTrim((cAliasC1H)->C09_CODIGO+(cAliasC1H)->C07_CODIGO)+ cDelimit    	    //MUNICIPO PART
	cString += AllTrim((cAliasC1H)->C1H_SUFRAM)+ cDelimit   	    //SUFRAMA PART
	cString += AllTrim((cAliasC1H)->C1H_END   )+ cDelimit    	   	//ENDERECO PART
	cString += AllTrim((cAliasC1H)->C1H_NUM   )+ cDelimit    	   	//NUM PART
	cString += AllTrim((cAliasC1H)->C1H_COMPL )+ cDelimit    	   	//COMPLEMENTO PART
	cString += AllTrim((cAliasC1H)->C1H_BAIRRO)+ cDelimit   	    //BAIRRO PART
	cString += CRLF

	TaFContBlc("0150",aTotReg0)
	WrtStrTxt( nHdlTxt , @cString )

   //------------------------------------------------------------------------------------------||
	//	De acordo com o layout Versão 1.16 do Sped Contribuições, não deve gerar o registro 0175 ||
	//------------------------------------------------------------------------------------------||
	/*
	If !Empty( (cAliasC1H)->C1I_DTALT )

		While (cAliasC1H)->( !Eof() ) .And. cCodPar == (cAliasC1H)->C1H_CODPAR

	    	cDataAlt := Right( (cAliasC1H)->C1I_DTALT, 2 ) + SubStr( (cAliasC1H)->C1I_DTALT, 5, 2 ) + Left( (cAliasC1H)->C1I_DTALT, 4 )
	    	cNumCamp := Right( AllTrim( (cAliasC1H)->C1R_CODIGO ), 2 )

			cString += cDelimit
			cString += "0175" 			    + cDelimit 							 	//REG
			cString += AllTrim(cDataAlt ) 	+ cDelimit                	//DATA DE ALTERACAO
			cString += AllTrim(cNumCamp ) 	+ cDelimit         		 	//NUMERO DO CAMPO ALTERADO
			cString += AllTrim((cAliasC1H)->C1I_CTDANT ) + cDelimit 	//CONTEUDO ANTERIOR
			cString += CRLF

			TaFContBlc("0175",aTotReg0)
			WrtStrTxt( nHdlTxt , @cString )

			(cAliasC1H)->( DbSkip() )
		EndDo
	Else */

		(cAliasC1H)->( DbSkip() )
	//EndIf
EndDo
(cAliasC1H)->( DbCloseArea() )
Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0500PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0500PC( aWizard, aFilSel, nHdlTxt )

Local	cAlias0500	:= GetNextAlias()
Local 	nFil		:= 0
Local 	cContaRef   := ""
Local 	cString		:= ""
Local 	cDelimit 	:= "|"
Local   cTpConta    := ""

For nFil := 1 To Len(aFilSel)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena Filial a ser processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := aFilSel[nFil][1]

	dbSelectArea("C1O")
	queryC1O(cAlias0500,aWizard,"C1O")
	dbGotop(cAlias0500)
	While (cAlias0500)->(!eof())
        If !Empty(AllTrim(Dt2Caract((cAlias0500)->C1O_DTALT))) .And.;
      	    !Empty(AllTrim((cAlias0500)->C1O_NIVEL )) .And.;
      	    !Empty(AllTrim((cAlias0500)->C1O_CODIGO))

	        cTpConta := ""
	        If (AllTrim((cAlias0500)->C1O_INDCTA) == '0')
	            cTpConta := 'S'
	        Else
	            cTpConta := 'A'
	        EndIf

			cString += cDelimit
			cString += "0500" + cDelimit
			cString += AllTrim(Dt2Caract((cAlias0500)->C1O_DTALT)) + cDelimit
			cString += AllTrim((cAlias0500)->C2R_CODIGO) + cDelimit
			cString += cTpConta + cDelimit
			cString += AllTrim((cAlias0500)->C1O_NIVEL ) + cDelimit
			cString += AllTrim((cAlias0500)->C1O_CODIGO) + cDelimit
			cString += AllTrim( StrTran( (cAlias0500)->C1O_DESCRI, CRLF, "" ) ) + cDelimit

			C1O->(DbSetOrder(3))
			If C1O->(MsSeek(cFilAnt+(cAlias0500)->C1O_CTAREF))
				cContaRef := C1O->C1O_CODIGO
			EndIf

			cString += AllTrim(cContaRef) + cDelimit
			cString += AllTrim((cAlias0500)->C1O_CNPJ) + cDelimit
			cString += CRLF

			TaFContBlc("0500",aTotReg0)
			WrtStrTxt( nHdlTxt , @cString )
		EndIf
		(cAlias0500)->(dbSkip())
    EndDo

	(cAlias0500)->(dbCloseArea())

Next nFil
Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0600PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Reg0600PC( aWizard, aFilSel, nHdlTxt )

Local	cAlias0600	:= GetNextAlias()
Local 	nFil		:= 0
Local 	cString		:= ""
Local 	cDelimit 	:= "|"

For nFil := 1 To Len(aFilSel)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena Filial a ser processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := aFilSel[nFil][1]

	T118Qry(cAlias0600,0,aWizard,"C1P")

	While !(cAlias0600)->(eof())

		cString += cDelimit
		cString += "0600" + cDelimit
		cString += AllTrim(Dt2Caract((cAlias0600)->C1P_DTALT)) + cDelimit
		cString += Alltrim(Left((cAlias0600)->C1P_CODCUS, 60)) + cDelimit
		cString += AllTrim((cAlias0600)->C1P_CCUS)   + cDelimit


		cString += CRLF

		TaFContBlc("0600",aTotReg0)
		WrtStrTxt( nHdlTxt , @cString )

		(cAlias0600)->(dbSkip())
    EndDo

(cAlias0600)->(dbCloseArea())

Next nFil
Return (aTotReg0)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFSpdHist

...

@Return aRet = Array de retorno

@author Demetrio Fontes De Los Rios
@since  16/08/2014
@version 1.0 - Em Joinville

/*/
//-------------------------------------------------------------------
Function TAFSpdHist(aDados,cAliasTbH,cChave,cCmpChv,aCmpTbHist,aTbCmps,cPerDe,cPerAte)

Local lRet 	:= .F.
Local nPos 	:= 0
Local cCmpDtAlt

Local cRegPer := ""

(cAliasTbH)->(dbGoTop())
If (cAliasTbH)->(MsSeek(cChave))
	While (cAliasTbH)->(!EOF()) .AND. ( (cAliasTbH)->&(cCmpChv) == cChave )

		dDtAlt := (cAliasTbH)->&(aCmpTbHist[1])
		cRegPer := StrZero(Month(dDtAlt),2) + StrZero(Year(dDtAlt),4)

		If (cRegPer <= cPerAte) .AND. (cRegPer >= cPerDe)

			cChave	:= xFilial(aTbCmps[1]) + (cAliasTbH)->&(aCmpTbHist[2])
			cCampo := AllTrim(Posicione(aTbCmps[1],aTbCmps[2],cChave,aTbCmps[3]))

			If !Empty(cCampo)
				nPos := aScan( aDados , {|x| AllTrim(x[2]) == AllTrim(cCampo)} )
				If nPos > 0
					aDados[nPos][1] :=  Iif( "Campo sem conteúdo / Vazio" == (cAliasTbH)->&(aCmpTbHist[3]), (cAliasTbH)->&(aCmpTbHist[3]), aDados[nPos][1])
					lRet := .T.
				EndIf

			EndIf

		EndIf

		(cAliasTbH)->(dbSkip())
	EndDo

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} queryC1O

@param	cAliasQry	->	Alias da query que sera executada
@param	aWizard		->	Informações da wizard da rotina

@Return nil

@author Luccas Curcio
@since  22/12/2016
@version 1.0

/*/
//-------------------------------------------------------------------
static function queryC1O( cAliasQry , aWizard )
Local 	dDataIni   := aWizard[ 1 , 1 ]
Local   dDataFim   := aWizard[ 1 , 2 ]

cSelect := 	"DISTINCT C1O.C1O_FILIAL,C1O.C1O_CODIGO,C1O.C1O_DTALT,C1O.C1O_CODNAT,C1O.C1O_INDCTA,C1O.C1O_NIVEL,C1O.C1O_DESCRI,C1O.C1O_CTAREF,C1O.C1O_CNPJ,C2R.C2R_CODIGO "

cJoin :=  RetSqlName('C20') + " C20 "
cJoin += " INNER JOIN " + RetSqlName('C30') + " C30 ON (C30.C30_FILIAL  = '" + xFilial( "C30" ) + "' AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_= ' ') "
cJoin += " INNER JOIN " + RetSqlName('C1O') + " C1O ON (C1O.C1O_FILIAL  = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_= ' ') "
cJoin += " LEFT JOIN " + RetSqlName('C2R') + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "

cWhere := " ( ( C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "' ) OR "
cWhere += "   ( C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '"+ DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "' ) ) "
cWhere += " AND C20.C20_FILIAL = '" + xFilial("C20") + "' "
cWhere += " AND C20.D_E_L_E_T_ = '' "
cWhere += " AND C20.C20_CHVNF IN ( "
cWhere += " 	SELECT DISTINCT( C2F.C2F_CHVNF ) "
cWhere += "		FROM " + RetSqlName( 'C2F' ) + " C2F "
cWhere += " 	LEFT JOIN " + RetSqlName('C3S') + " C3S ON (C3S.C3S_FILIAL  = '" + xFilial( "C3S" ) + "' AND C3S.C3S_ID = C2F.C2F_CODTRI AND C3S.D_E_L_E_T_= ' ') "
cWhere += " 	WHERE C20.C20_CHVNF = C2F.C2F_CHVNF AND C3S.C3S_CODIGO IN( '06','07','08','09','10','11','14','15' ) )"

cUnion02 := RetSqlName("C3B") + " C3B "
cUnion02 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C3B.C3B_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion02 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere02  := " C3B.C3B_DTOPER BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere02  += " C3B.C3B_FILIAL = '" + xFilial("C3B") + "' AND C3B.D_E_L_E_T_= ' '  "

cUnion03 := RetSqlName("C4I") + " C4I  "
cUnion03 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C4I.C4I_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion03 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere03  := " C4I.C4I_PERIOD BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere03  += " C4I.C4I_FILIAL = '" + xFilial("C4I") + "' AND C4I.D_E_L_E_T_= ' '  "

cUnion04 := RetSqlName("C4L") + " C4L  "
cUnion04 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C4L.C4L_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion04 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere04  := " C4L.C4L_PERIOD BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere04  += " C4L.C4L_FILIAL = '" + xFilial("C4L") + "' AND C4L.D_E_L_E_T_= ' '  "

cUnion05 := RetSqlName("C6M") + " C6M  "
cUnion05 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C6M.C6M_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion05 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere05  := " C6M.C6M_PERIOD BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere05  += " C6M.C6M_FILIAL = '" + xFilial("C6M") + "' AND C6M.D_E_L_E_T_= ' '  "

cUnion06 := RetSqlName("C82") + " C82  "
cUnion06 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C82.C82_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion06 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere06  := " C82.C82_PERIOD BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere06  += " C82.C82_FILIAL = '" + xFilial("C82") + "' AND C82.D_E_L_E_T_= ' '  "

cUnion07 := RetSqlName("C85") + " C85  "
cUnion07 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C85.C85_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion07 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere07  := " C85.C85_PERIOD BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere07  += " C85.C85_FILIAL = '" + xFilial("C85") + "' AND C85.D_E_L_E_T_= ' '  "

cUnion08 := RetSqlName("CA9") + " CA9  "
cUnion08 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = CA9.CA9_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion08 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere08  := " CA9.CA9_DTAJUS BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere08  += " CA9.CA9_FILIAL = '" + xFilial("CA9") + "' AND CA9.D_E_L_E_T_= ' '  "

cUnion09 := RetSqlName("CAA") + " CAA  "
cUnion09 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = CAA.CAA_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion09 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere09  := " CAA.CAA_DTREF BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere09  += " CAA.CAA_FILIAL = '" + xFilial("CAA") + "' AND CAA.D_E_L_E_T_= ' '  "

cUnion10 := RetSqlName("C58") + " C58  "
cUnion10 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C58.C58_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion10 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere10  := " C58.C58_PERIOD BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere10  += " C58.C58_FILIAL = '" + xFilial("C58") + "' AND C58.D_E_L_E_T_= ' '  "

cUnion11 := RetSqlName("C5M") + " C5M  "
cUnion11 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C5M.C5M_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion11 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere11  := " C5M.C5M_DTINI >= '" + DToS( dDataIni ) + "' AND C5M.C5M_DTFIM <= '" + DToS( dDataFim ) + "' AND "
cWhere11  += " C1O.C1O_FILIAL IS NOT NULL AND "
cWhere11  += " C5M.C5M_FILIAL = '" + xFilial("C5M") + "' AND C5M.D_E_L_E_T_= ' '  "

cUnion12 := RetSqlName("C5G") + " C5G  "
cUnion12 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C5G.C5G_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion12 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere12  := " C5G.C5G_DTOPER BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere12  += " C5G.C5G_FILIAL = '" + xFilial("C5G") + "' AND C5G.D_E_L_E_T_= ' '  "

cUnion13 := RetSqlName("C5K") + " C5K  "
cUnion13 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = C5K.C5K_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion13 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere13  := " C5K.C5K_DTOPER BETWEEN '" + DToS( dDataIni ) + "' AND '" + DToS( dDataFim ) + "' AND "
cWhere13  += " C5K.C5K_FILIAL = '" + xFilial("C5K") + "' AND C5K.D_E_L_E_T_= ' '  "

cUnion14 := RetSqlName("CA2") + " CA2  "
cUnion14 += " JOIN " + RetSqlName( "CA5" ) + " CA5 ON ( CA5.CA5_FILIAL = '" + xFilial( "CA5" ) + "' AND CA5.CA5_ID = CA2.CA2_ID AND CA5.D_E_L_E_T_ = '' ) "
cUnion14 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = CA5.CA5_CODCTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion14 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere14  := " SUBSTRING(CA2.CA2_PERIOD,3,4) = '" + SubStr(DTOS(dDataIni),1,4) + "' AND SUBSTRING(CA2.CA2_PERIOD,1,2) ='" + SubStr(DTOS(dDataFim),5,2) + "' AND "
cWhere14  += " CA2.CA2_FILIAL = '" + xFilial("CA2") + "' AND CA2.D_E_L_E_T_= ' '  "

cUnion15 := RetSqlName("CA2") + " CA2  "
cUnion15 += " JOIN " + RetSqlName( "CA7" ) + " CA7 ON ( CA7.CA7_FILIAL = '" + xFilial( "CA7" ) + "' AND CA7.CA7_ID = CA2.CA2_ID AND CA7.D_E_L_E_T_ = '' ) "
cUnion15 += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = '" + xFilial( "C1O" ) + "' AND C1O.C1O_ID = CA7.CA7_CONTA AND C1O.D_E_L_E_T_ = '' ) "
cUnion15 += " LEFT JOIN " + RetSqlName('C2R')   + " C2R ON (C2R.C2R_FILIAL  = '" + xFilial( "C2R" ) + "' AND C2R.C2R_ID = C1O.C1O_CODNAT AND C2R.D_E_L_E_T_= ' ') "
cWhere15  := " SUBSTRING(CA2.CA2_PERIOD,3,4) = '" + SubStr(DTOS(dDataIni),1,4) + "' AND SUBSTRING(CA2.CA2_PERIOD,1,2) ='" + SubStr(DTOS(dDataFim),5,2) + "' AND "
cWhere15  += " CA2.CA2_FILIAL = '" + xFilial("CA2") + "' AND CA2.D_E_L_E_T_= ' '  "

cOrderBy  := "C1O_FILIAL,C1O_CODIGO"

cSelect  := "%" + cSelect  + "%"
cWhere   := "%" + cWhere   + "%"
cWhere02 := "%" + cWhere02 + "%"
cWhere03 := "%" + cWhere03 + "%"
cWhere04 := "%" + cWhere04 + "%"
cWhere05 := "%" + cWhere05 + "%"
cWhere06 := "%" + cWhere06 + "%"
cWhere07 := "%" + cWhere07 + "%"
cWhere08 := "%" + cWhere08 + "%"
cWhere09 := "%" + cWhere09 + "%"
cWhere10 := "%" + cWhere10 + "%"
cWhere11 := "%" + cWhere11 + "%"
cWhere12 := "%" + cWhere12 + "%"
cWhere13 := "%" + cWhere13 + "%"
cWhere14 := "%" + cWhere14 + "%"
cWhere15 := "%" + cWhere15 + "%"

//cUnion  := "%" +cUnion + "%"
cUnion02  := "%" +cUnion02 + "%"
cUnion03  := "%" +cUnion03 + "%"
cUnion04  := "%" +cUnion04 + "%"
cUnion05  := "%" +cUnion05 + "%"
cUnion06  := "%" +cUnion06 + "%"
cUnion07  := "%" +cUnion07 + "%"
cUnion08  := "%" +cUnion08 + "%"
cUnion09  := "%" +cUnion09 + "%"
cUnion10  := "%" +cUnion10 + "%"
cUnion11  := "%" +cUnion11 + "%"
cUnion12  := "%" +cUnion12 + "%"
cUnion13  := "%" +cUnion13 + "%"
cUnion14  := "%" +cUnion14 + "%"
cUnion15  := "%" +cUnion15 + "%"

cJoin    := "%" + cJoin    + "%"

cOrderBy := "%" + cOrderBy + "%"

BeginSql Alias cAliasQry

    SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cJoin%
	WHERE
		%EXP:cWhere%
	UNION

	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cUnion02%
	WHERE
		%EXP:cWhere02%
	UNION

    SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion03%
	WHERE
		%EXP:cWhere03%
	UNION

    SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion04%
	WHERE
		%EXP:cWhere04%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion05%
	WHERE
		%EXP:cWhere05%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion06%
	WHERE
		%EXP:cWhere06%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion07%
	WHERE
		%EXP:cWhere07%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion08%
	WHERE
		%EXP:cWhere08%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion09%
	WHERE
		%EXP:cWhere09%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion10%
	WHERE
		%EXP:cWhere10%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion11%
	WHERE
		%EXP:cWhere11%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion12%
	WHERE
		%EXP:cWhere12%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion13%
	WHERE
		%EXP:cWhere13%
	UNION

	SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion14%
	WHERE
		%EXP:cWhere14%
	UNION

    SELECT
	    %Exp:cSelect%
    FROM
        %Exp:cUnion15%
	WHERE
		%EXP:cWhere15%
	ORDER BY
		%Exp:cOrderBy%
EndSql

return